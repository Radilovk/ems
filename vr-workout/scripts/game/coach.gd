## The trainer's line into the game (owner, 2026-12: "the trainer sees what the client does and guides them from the
## tablet"). Two directions over the tablet link (TabletLink, UDP 47800, the same socket as the impulse dock):
##   game → tablet  VIEW, 15× a second while the tablet answers: the head (where it is, where it looks), the hands and
##                  what tracks them, the next things flying at the player, the game's state, level, score, time —
##                  the tablet draws the client from above with it (wearable/vr/VrTwinView) instead of a video stream.
##   tablet → game  CMD: centre here / pause / go on / start / finish / level ± / skip the explanation / the next
##                  song / the next room / a message from the trainer / "come here" (a spot on the floor).
## Coordinates: the game's frame (the spot the player was centred on, floor = 0, −Z ahead), centimetres.
## Mirror: branding/…/wearable/vr/VrWire.java (T_VIEW, T_CMD) + VrView.java.
class_name Coach
extends Node

enum Cmd { NONE, RECENTER, PAUSE, START, FINISH, LEVEL, SAY, SKIP, TRACK, MARK, ROOM, TUTORIAL }

const MAX_ELEMS := 12
const VIEW_LEN := 168
const MSG_SECS := 6.0
const MARK_SECS := 12.0
const GOLD := Color(1.0, 0.8, 0.3)

var game: Game
var _msg: Label3D
var _msg_left := 0.0
var _mark: Node3D
var _mark_left := 0.0
var _mark_label: Label3D


func setup(g: Game) -> void:
	game = g
	game.tablet.command.connect(_on_command)
	if g.args.has("say"):                         # desktop preview: --say=<text> a trainer's message
		_say.call_deferred(String(g.args.say), 999.0)
	if g.args.has("mark"):                        # desktop preview: --mark=<x cm>,<z cm> the gold "come here" ring
		var xz: PackedStringArray = String(g.args.mark).split(",")
		var v := (int(xz[0]) & 0xFFFF) | ((int(xz[1]) & 0xFFFF) << 16)
		_mark_at.call_deferred(v, 0)
		_hold_mark.call_deferred()


func _process(delta: float) -> void:
	if _msg and _msg.visible:
		_msg_left -= delta
		_follow(_msg, 1.6, 0.05)
		_msg.visible = _msg_left > 0.0
	if _mark and _mark.visible:
		_mark_left -= delta
		var here := Vector2(game.body.head.x - game.position.x, game.body.head.z - game.position.z)
		var there := Vector2(_mark.position.x, _mark.position.z)
		if here.distance_to(there) < 0.25:              # arrived: the marker says so and goes
			_mark_left = minf(_mark_left, 0.6)
			_mark_label.text = "✓"
		_mark.visible = _mark_left > 0.0


## Keep a heads-up text in front of the eyes (slightly below), turning with the head but not with its tilt.
func _follow(n: Node3D, dist: float, drop: float) -> void:
	var cam: Node3D = game.stage.cam
	var f := -cam.global_basis.z
	f.y = 0.0
	f = f.normalized() if f.length() > 0.01 else Vector3(0, 0, -1)
	var at := cam.global_position + f * dist + Vector3(0, -drop, 0)
	n.global_position = n.global_position.lerp(at, 0.2) if n.visible else at
	n.look_at(n.global_position + f, Vector3.UP)


# ---------------------------------------------------------------- commands from the tablet

func _on_command(op: int, arg: int, value: int, text: String) -> void:
	match op:
		Cmd.RECENTER:
			game.recalibrate()
		Cmd.PAUSE:
			if arg != 0:
				if game.st in [Game.St.PLAY, Game.St.PRACTICE, Game.St.COUNTDOWN, Game.St.TUTORIAL] and not game.paused:
					game._pause("coach")
					game._title("Пауза")
					game.stage.cue.text = "Треньорът спря за малко."
				_say("Пауза", 2.5)
			elif game.paused:
				game._resume()
		Cmd.START:
			if game.paused:
				game._resume()
			elif game.st in [Game.St.IDLE, Game.St.MENU, Game.St.SUMMARY] or game.session_over:
				game._on_menu("start")
		Cmd.FINISH:
			if game.st in [Game.St.PLAY, Game.St.COUNTDOWN, Game.St.PRACTICE, Game.St.TUTORIAL] or game.paused:
				game._on_menu("finish")
		Cmd.LEVEL:
			_level(value)
		Cmd.SAY:
			_say(text, MSG_SECS)
		Cmd.SKIP:
			game.skip_stage()
		Cmd.TRACK:
			game.next_track(1 if value >= 0 else -1)
		Cmd.MARK:
			_mark_at(value, arg)
		Cmd.ROOM:
			game.stage._next_room()
		Cmd.TUTORIAL:
			if not game.paused and game.st != Game.St.PLAY:
				game._on_menu("tutorial")


func _level(step: int) -> void:
	var n: int = game._levels().size()
	var to := clampi(game.level + signi(step), 0, n - 1)
	if to == game.level:
		_say("Най-високото ниво" if step > 0 else "Най-лесното ниво", 2.0)
		return
	game.level = to
	if game.st == Game.St.PLAY and not game.paused:
		game._clear()
		game._start_level()                 # it says "Ниво N" itself
	else:
		_say("Ниво %d" % (to + 1), 2.0)


## A message from the trainer: big, gold, in front of the eyes, with a soft tick.
func _say(text: String, secs: float) -> void:
	if text.strip_edges() == "":
		return
	if _msg == null:
		_msg = Label3D.new()
		_msg.font = preload("res://assets/fonts/Inter-SemiBold.otf")
		_msg.font_size = 64
		_msg.pixel_size = 0.0016
		_msg.modulate = GOLD
		_msg.outline_size = 14
		_msg.outline_modulate = Color(0.05, 0.03, 0.0, 0.8)
		_msg.width = 900
		_msg.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		_msg.no_depth_test = true
		_msg.render_priority = 10
		_msg.fixed_size = false
		game.stage.add_child(_msg)
		_msg.visible = false
	_msg.text = text
	_msg_left = secs
	_follow(_msg, 1.6, 0.05)
	_msg.visible = true
	game.sfx.play("tick")


## "Come here": a glowing ring and a light pillar on the floor. value = x (low 16 bits) and z (high 16 bits), cm in
## the game's frame; arg 1 = the middle (where the player was centred).
func _mark_at(value: int, arg: int) -> void:
	var x := 0.0
	var z := 0.0
	if arg != 1:
		x = float(_s16(value & 0xFFFF)) / 100.0
		z = float(_s16((value >> 16) & 0xFFFF)) / 100.0
	if _mark == null:
		_mark = Node3D.new()
		var ring := MeshInstance3D.new()
		var tm := TorusMesh.new()
		tm.inner_radius = 0.26
		tm.outer_radius = 0.32
		ring.mesh = tm
		var pillar := MeshInstance3D.new()
		var cm := CylinderMesh.new()
		cm.top_radius = 0.03                       # a thin beam of light: seen from afar, hides nothing
		cm.bottom_radius = 0.06
		cm.height = 2.0
		pillar.mesh = cm
		pillar.position.y = 1.0
		var mat := StandardMaterial3D.new()
		mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		mat.albedo_color = Color(GOLD, 0.9)
		mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		ring.material_override = mat
		var pm := mat.duplicate() as StandardMaterial3D
		pm.albedo_color = Color(GOLD, 0.45)
		pm.cull_mode = BaseMaterial3D.CULL_DISABLED
		pillar.material_override = pm
		_mark.add_child(ring)
		_mark.add_child(pillar)
		_mark_label = Label3D.new()
		_mark_label.font_size = 64
		_mark_label.pixel_size = 0.002
		_mark_label.outline_size = 12
		_mark_label.modulate = GOLD
		_mark_label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
		_mark_label.position.y = 1.45
		_mark.add_child(_mark_label)
		game.add_child(_mark)              # the game's frame: the same numbers the tablet drew
	_mark.position = Vector3(x, 0.02, z)
	_mark_label.text = "Ела тук"
	_mark_left = MARK_SECS
	_mark.visible = true
	_say(_direction(Vector2(x, z)), 3.0)


func _hold_mark() -> void:
	_mark_left = 999.0


## Where the spot is from the player's eyes, in words.
func _direction(spot: Vector2) -> String:
	var head := Vector2(game.body.head.x - game.position.x, game.body.head.z - game.position.z)
	var d := spot - head
	if d.length() < 0.25:
		return "Стоиш точно тук ✓"
	var cam: Node3D = game.stage.cam
	var f := -cam.global_basis.z
	var fw := Vector2(f.x, f.z).normalized()
	var right := Vector2(-fw.y, fw.x)
	var a := rad_to_deg(atan2(d.dot(right), d.dot(fw)))
	var way := "напред"
	if absf(a) > 135.0:
		way = "назад"
	elif a > 45.0:
		way = "надясно →"
	elif a < -45.0:
		way = "← наляво"
	return "Отиди %s · %.1f м\nдо златния кръг" % [way, d.length()]


static func _s16(v: int) -> int:
	return v - 0x10000 if v >= 0x8000 else v


# ---------------------------------------------------------------- the view for the tablet

## One VIEW body (after the 24-byte header the link writes). Layout in VrView.java.
func view_body(b: PackedByteArray, ack: int) -> void:
	var g := game
	var body := g.body
	var flags := 0
	if g.paused:
		flags |= 1
	if g.settings.chef():
		flags |= 2
	if g.menu.visible:
		flags |= 4
	if body.has_legs:
		flags |= 8
	if g.stage.xr:
		flags |= 16
	b[24] = g.st
	b[25] = flags
	b[26] = clampi(g.level + 1, 0, 255)
	b[27] = clampi(g.combo, 0, 255)
	b.encode_s32(28, g.score)
	b.encode_u16(32, clampi(int(g.session_t), 0, 65534))
	var left := 0xFFFF
	if g.settings.minutes > 0:
		left = clampi(int(g.settings.minutes * 60.0 - g.session_t), 0, 65534)
	b.encode_u16(34, left)
	b.encode_u32(36, ack)
	var head := body.head - g.position
	_v3(b, 40, head)
	var f: Vector3 = -g.stage.cam.global_basis.z
	b.encode_s16(46, int(round(rad_to_deg(atan2(f.x, -f.z)) * 10.0)))        # 0 = ahead, + = to the right
	b.encode_s16(48, int(round(rad_to_deg(asin(clampf(f.y, -1.0, 1.0))) * 10.0)))
	_v3(b, 50, body.pos.get("hand_l", Vector3.ZERO) if body.valid.get("hand_l", false) else Vector3.ZERO)
	_v3(b, 56, body.pos.get("hand_r", Vector3.ZERO) if body.valid.get("hand_r", false) else Vector3.ZERO)
	b[62] = _src(body.src.left) | (_src(body.src.right) << 4)
	b.encode_s16(64, 0)
	b.encode_s16(66, 0)
	b.encode_u16(68, clampi(int(round(body.stand_h * 100.0)), 0, 65535))
	b.encode_u16(70, 0)
	var list: Array = []
	for e in g.elems:
		if is_instance_valid(e) and not e.done:
			list.append(e)
	list.sort_custom(func(p, q): return p.arrival < q.arrival)
	var n: int = mini(list.size(), MAX_ELEMS)
	b[63] = n
	for i in n:
		var e: Elem = list[i]
		var o := 72 + i * 8
		b[o] = e.kind
		b[o + 1] = (1 if e.bonus else 0) | ((1 if e.side < 0 else (2 if e.side > 0 else 0)) << 1)
		_v3(b, o + 2, e.position)


static func _src(s: String) -> int:
	return 1 if s == "controller" else (2 if s == "hand" else 0)


static func _v3(b: PackedByteArray, o: int, v: Vector3) -> void:
	b.encode_s16(o, clampi(int(round(v.x * 100.0)), -32000, 32000))
	b.encode_s16(o + 2, clampi(int(round(v.y * 100.0)), -32000, 32000))
	b.encode_s16(o + 4, clampi(int(round(v.z * 100.0)), -32000, 32000))
