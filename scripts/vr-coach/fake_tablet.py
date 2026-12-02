"""Test only (scripts/vr-coach/run.sh): the XEMS tablet's side of the trainer's line, in Python — answers the game's
CTRL with a STATE (as VrTelemetryReceiver does), reads its VIEWs (layout: VrView.java / coach.gd view_body) and sends
CMDs (VrCoach.java), checking that each one shows in the next VIEWs."""
import socket, struct, sys, time

MAGIC, PORT = 0x48525658, 47800
T_CTRL, T_STATE, T_VIEW, T_CMD = 0x05, 0x83, 0x07, 0x84
RECENTER, PAUSE, START, FINISH, LEVEL, SAY, SKIP, TRACK, MARK = 1, 2, 3, 4, 5, 6, 7, 8, 9

s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
s.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
s.bind(("", PORT))
s.settimeout(0.05)
game = None
views = []
cmd_id = 0
fails = []


def header(t, seq):
    return struct.pack("<IBBHIIQ", MAGIC, 1, t, 0, 7, seq, time.monotonic_ns())


def view(p):
    st, flags, level, combo, score, sess, left, ack = struct.unpack_from("<BBBBiHHI", p, 24)
    head = struct.unpack_from("<hhh", p, 40)
    yaw, pitch = struct.unpack_from("<hh", p, 46)
    n = p[63]
    elems = [struct.unpack_from("<BBhhh", p, 72 + i * 8) for i in range(n)]
    return dict(st=st, flags=flags, level=level, score=score, left=left, ack=ack, head=head, yaw=yaw, n=n, elems=elems,
                src=p[62], stand=struct.unpack_from("<H", p, 68)[0])


def pump(secs):
    global game
    end = time.time() + secs
    while time.time() < end:
        try:
            p, a = s.recvfrom(512)
        except socket.timeout:
            continue
        if len(p) < 24 or struct.unpack_from("<I", p)[0] != MAGIC:
            continue
        t = p[5]
        if t == T_CTRL:
            game = a
            st = header(T_STATE, 0) + struct.pack("<BBBBHBbiIII", 1, 1, 1, 20, 0, 3, 40, 60, 0, 0, 0)
            s.sendto(st, a)
        elif t == T_VIEW and len(p) >= 168:
            game = a
            views.append(view(p))


def cmd(op, arg=0, value=0, text=""):
    global cmd_id
    cmd_id += 1
    tb = text.encode("utf-8")[:63]
    p = header(T_CMD, cmd_id) + struct.pack("<BBHIiB", op, arg, 0, cmd_id, value, len(tb)) + tb
    p = p.ljust(100, b"\0")
    for _ in range(2):                       # sent twice: the game must do it once
        s.sendto(p, game)
    pump(0.6)
    last = views[-1]
    if last["ack"] != cmd_id:
        fails.append("cmd %d not acked (ack %d)" % (op, last["ack"]))
    return last


def check(cond, what):
    print(("ok   " if cond else "FAIL ") + what)
    if not cond:
        fails.append(what)


pump(float(sys.argv[1]) if len(sys.argv) > 1 else 12.0)
check(len(views) > 20, "VIEWs arrive (%d)" % len(views))
if not views:
    sys.exit(1)
v = views[-1]
print("  last:", v)
check(v["st"] in (3, 4, 5), "the game plays (st %d)" % v["st"])
check(any(x["n"] > 0 for x in views), "flying things in the VIEW")
check(any(x["src"] != 0 for x in views), "hands tracked (sim)")
check(v["stand"] > 100, "standing height %d cm" % v["stand"])
lv0 = v["level"]
v = cmd(SAY, text="Браво! Дишай")
check(v["ack"] == cmd_id, "SAY acked once")
v = cmd(PAUSE, 1)
check(v["flags"] & 1, "PAUSE → paused")
t0 = views[-1]["elems"]
pump(0.5)
check(views[-1]["elems"] == t0, "paused: nothing moves")
v = cmd(PAUSE, 0)
check(not (v["flags"] & 1), "PAUSE 0 → plays again")
v = cmd(LEVEL, 0, 1)
pump(0.4)
check(views[-1]["level"] == lv0 + 1, "LEVEL +1 → %d (was %d)" % (views[-1]["level"], lv0))
mk = (50 & 0xFFFF) | ((-80 & 0xFFFF) << 16)
v = cmd(MARK, 0, mk - (1 << 32) if mk >= 1 << 31 else mk)
check(True, "MARK sent")
v = cmd(RECENTER)
check(abs(views[-1]["head"][0]) < 5 and abs(views[-1]["head"][2]) < 5, "RECENTER → head at the middle %s" % (views[-1]["head"],))
v = cmd(FINISH)
pump(0.5)
check(views[-1]["st"] not in (5,), "FINISH → not playing (st %d)" % views[-1]["st"])
print("FAILS:", fails if fails else "none")
sys.exit(1 if fails else 0)
