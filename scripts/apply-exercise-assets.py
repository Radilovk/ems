#!/usr/bin/env python3
"""Ship the exercise figures: branding/exercises/exercises.json → assets/xems/exercises.json, and the program
pictures: branding/programs/*.webp → assets/xems/programs/ (ai/ProgramArt), and the Bluetens library:
branding/bluetens/programs.json → assets/xems/bluetens.json (wearable/bluetens/BluetensLibrary).
ai/ExerciseFigure reads it (paths already normalized to absolute M/L/C/Z by scripts/exercise-paths.py);
ai/AutoTemplateData holds the names and program stations (scripts/gen-exercises.py). docs/xems-exercise-templates.md
"""

from __future__ import annotations

import json
import re
import shutil
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SRC = ROOT / "branding" / "exercises" / "exercises.json"
DEST = ROOT / "build" / "decompiled" / "assets" / "xems" / "exercises.json"
JAVA = ROOT / "branding" / "java" / "src" / "com" / "isaigu" / "gymapp" / "ai" / "AutoTemplateData.java"


def main() -> int:
    data = json.loads(SRC.read_text(encoding="utf-8"))
    exs = data["exercises"]
    java = JAVA.read_text(encoding="utf-8")
    for e in exs:
        if not e.get("paths") or len(e.get("vb", [])) != 4:
            raise SystemExit(f"exercises.json: {e.get('id')} has no frames / viewBox")
        bad = set("".join(e["paths"])) & set("aAhHvVqQtTsSmlcz")
        if bad:
            raise SystemExit(f"exercises.json: {e['id']} not normalized ({''.join(sorted(bad))}) — run scripts/exercise-paths.py")
        if f'"{e["id"]}"' not in java:
            raise SystemExit(f"AutoTemplateData.java is stale ({e['id']} missing) — run scripts/gen-exercises.py")
    DEST.parent.mkdir(parents=True, exist_ok=True)
    shutil.copy2(SRC, DEST)
    lib = SRC.parent / "library.json"
    libd = json.loads(lib.read_text(encoding="utf-8"))
    if len(libd["exercises"]) < 300 or "{id}" not in libd["frames"]:
        raise SystemExit("library.json: incomplete — run scripts/gen-exercise-library.py")
    shutil.copy2(lib, DEST.parent / "library.json")
    fixes = {}                                    # redrawn bolder frames (scripts/exercise-line-width.py)
    for f in sorted((SRC.parent / "fixed").glob("*.svg")):
        d = re.search(r' d="([^"]+)"', f.read_text(encoding="utf-8")).group(1)
        i, n = f.stem.rsplit("-", 1)
        fixes[f"{i}/{n}"] = d
    if sorted(fixes) != sorted(libd.get("fixed", [])):
        raise SystemExit("library.json 'fixed' is stale — run scripts/gen-exercise-library.py")
    (DEST.parent / "frames-fix.json").write_text(json.dumps(fixes, separators=(",", ":")), encoding="utf-8")
    print(f"assets/xems/frames-fix.json ({len(fixes)} frames)")
    print(f"assets/xems/library.json ({len(libd['exercises'])} exercises)")
    print(f"assets/xems/exercises.json ({len(exs)} exercises, {DEST.stat().st_size} B)")
    art = ROOT / "branding" / "programs"
    java_art = (ROOT / "branding" / "java" / "src" / "com" / "isaigu" / "gymapp" / "ai" / "ProgramArt.java").read_text(encoding="utf-8")
    keys = set(re.findall(r'"((?:f|m|passive|active)-[a-z-]+)"', java_art))
    have = {p.stem.split("@")[0] for p in art.glob("*@*.webp")}
    if keys - have:
        raise SystemExit(f"branding/programs: missing {sorted(keys - have)} (ProgramArt uses them)")
    out = DEST.parent / "programs"
    out.mkdir(parents=True, exist_ok=True)
    size = 0
    for p in sorted(art.glob("*@*.webp")):
        shutil.copy2(p, out / p.name)
        size += p.stat().st_size
    print(f"assets/xems/programs/ ({len(have)} pictures, {size} B)")
    body = ROOT / "branding" / "body"                # Auto live board figures (scripts/gen-body-figures.py)
    figs = sorted(p for p in body.glob("*.webp") if not p.name.endswith("-glass.webp"))
    if len(figs) != 8:    # 4 × art + idx (gen-body-figures.py); the glass look is gone (owner, 1.1.703)
        raise SystemExit("branding/body: expected 8 figures — run scripts/gen-body-figures.py")
    bout = DEST.parent / "body"
    bout.mkdir(parents=True, exist_ok=True)
    for p in figs:
        shutil.copy2(p, bout / p.name)
    print(f"assets/xems/body/ ({len(figs)} files, {sum(p.stat().st_size for p in figs)} B)")
    scale = sorted((body / "scale").glob("*.webp"))   # the scale page's figures (scripts/gen-scale-figures.py)
    if len(scale) != 8:
        raise SystemExit("branding/body/scale: expected 8 figures — run scripts/gen-scale-figures.py")
    sout = bout / "scale"
    sout.mkdir(parents=True, exist_ok=True)
    for p in scale:
        shutil.copy2(p, sout / p.name)
    print(f"assets/xems/body/scale/ ({len(scale)} files, {sum(p.stat().st_size for p in scale)} B)")
    blt = ROOT / "branding" / "bluetens" / "programs.json"   # the Bluetens library (scripts/bluetens/import-vendor.py)
    bltd = json.loads(blt.read_text(encoding="utf-8"))
    if len(bltd.get("programs", [])) < 200 or not bltd.get("parts"):
        raise SystemExit("branding/bluetens/programs.json: incomplete — run scripts/bluetens/import-vendor.py")
    shutil.copy2(blt, DEST.parent / "bluetens.json")
    print(f"assets/xems/bluetens.json ({len(bltd['programs'])} Bluetens programs, {blt.stat().st_size} B)")
    # the measuring stage: the client on the scale (by sex), a still picture (ScaleStage; no video)
    measure = sorted((body / "scale" / "measure").glob("*.*"))
    want = {"female-hero.webp", "male-hero.webp"}
    if {p.name for p in measure} != want:
        raise SystemExit("branding/body/scale/measure: expected " + ", ".join(sorted(want)))
    mout = sout / "measure"
    mout.mkdir(parents=True, exist_ok=True)
    for p in measure:
        shutil.copy2(p, mout / p.name)
    print(f"assets/xems/body/scale/measure/ ({len(measure)} files, {sum(p.stat().st_size for p in measure)} B)")
    # the face studio's picture (owner's image; the anatomy is drawn over it by wearable/face/FaceArt)
    face = ROOT / "branding" / "face" / "face.webp"
    if not face.is_file():
        raise SystemExit("branding/face/face.webp missing (the face studio's picture)")
    fout = DEST.parent / "face"
    fout.mkdir(parents=True, exist_ok=True)
    shutil.copy2(face, fout / face.name)
    print(f"assets/xems/face/face.webp ({face.stat().st_size} B)")
    # Deep Wave: the vector logo and the body figures — glass art, classic art, idx (scripts/gen-deepwave-assets.py)
    dw = ROOT / "branding" / "deepwave"
    dfiles = sorted(p for p in dw.glob("*.webp") if not p.name.endswith("-art.webp")) + [dw / "logo.txt"]
    if len(dfiles) != 9 or not (dw / "logo.txt").is_file():   # classic + idx × 4; no glass (owner, 1.1.703)
        raise SystemExit("branding/deepwave: expected logo.txt + 8 figures — run scripts/gen-deepwave-assets.py")
    dout = DEST.parent / "deepwave"
    dout.mkdir(parents=True, exist_ok=True)
    for p in dfiles:
        shutil.copy2(p, dout / p.name)
    print(f"assets/xems/deepwave/ ({len(dfiles)} files, {sum(p.stat().st_size for p in dfiles)} B)")
    # the figures' material sources: the tablet renders the owner's own look from them (Settings → "Вид на фигурите",
    # bodytech/FigureMaterial — scripts/gen-card-art.py writes them)
    fm = sorted((ROOT / "branding" / "figmat").glob("*.webp"))
    if len(fm) != 8:
        raise SystemExit("branding/figmat: expected 8 files — run scripts/gen-card-art.py")
    mout = DEST.parent / "figmat"
    mout.mkdir(parents=True, exist_ok=True)
    for p in fm:
        shutil.copy2(p, mout / p.name)
    print(f"assets/xems/figmat/ ({len(fm)} files, {sum(p.stat().st_size for p in fm)} B)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
