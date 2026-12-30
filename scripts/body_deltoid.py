"""The deltoid (shoulder cap) on the body figures' zone maps — one cut for every figure: the report and the client
card (scripts/gen-card-art.py), the Auto live board (scripts/gen-body-figures.py, from the report's maps) and the
band (band-app/scripts/gen-body.py, through gen-card-art). The suit has no deltoid channel: the exercises alone
colour it (their muscles' shoulder column), so the source art has no region for it.

Map format: R = zone + 1 (1…10 the suit channels, DELTOID_R the deltoid), G = the painted light, B = coverage.
The cap: the painted deltoid's own outline (1.1.706, see add_deltoid), on body pixels no other region holds;
G the painted light as the other regions have it, B = a soft edge × the silhouette.
"""
from __future__ import annotations

import numpy as np
from scipy import ndimage
from PIL import Image

DELTOID_R = 13
ARMS_R = 5
CORE_R = (1, 6, 7)          # chest, traps, back: the inner limit


def add_deltoid(art: Image.Image, idx: Image.Image) -> Image.Image:
    """The deltoid as painted (owner, 1.1.706 — "the shoulders follow the same outlines as the other muscles"): the
    painting draws the deltoid in the suit's grey, outlined by its own creases — the silhouette outside, the arm's
    muscle below, the chest / back medially, the crease to the clavicle and the trapezius on top. Its
    outer arc is a circle fitted to the shoulder's silhouette; the other zones, the background, the neck and the armpit
    hold it; its medial edge is the painting's own dark groove (the darkest smooth path from the chest's / back's corner
    to the cap's top); its point runs down the outer arm (the insertion). Light: the painted lightness over the cap's own
    median, as every other zone."""
    a = np.asarray(art.convert("RGBA")).astype(np.float32)
    ix = np.array(idx.convert("RGB"))
    r = ix[..., 0]
    if (r == DELTOID_R).any() or not (r == ARMS_R).any():
        return Image.fromarray(ix)
    lum = a[..., :3].mean(-1) / 255.0
    body = a[..., 3] > 128
    h, w = r.shape
    yy, xx = np.mgrid[0:h, 0:w]
    mid = w / 2
    other = ndimage.binary_dilation((r > 0) & (r != DELTOID_R), iterations=1)
    core = np.nonzero(np.isin(r, CORE_R))[1]
    half = (core.max() - core.min()) / 2.0 if len(core) else w / 4
    cov = np.zeros((h, w), np.float32)
    for side in (-1, 1):
        sel_side = (xx < mid) if side < 0 else (xx >= mid)
        m = (r == ARMS_R) & sel_side
        ys, xs = np.nonzero(m)
        if not len(ys):
            continue
        aw = float(xs.max() - xs.min())
        rc = np.bincount(ys, minlength=h)
        top = int(np.nonzero(rc >= 0.25 * rc.max())[0].min())   # the arm's top at its muscle, not a stray thin strand
        band = (ys >= top) & (ys < top + 0.25 * aw)
        acx = xs[band].mean()                                   # the arm's top, its middle
        inner = xs[band].min() if side > 0 else xs[band].max()  # and its inner edge
        # the cap's outer arc is the silhouette: a circle fitted to the shoulder's outer contour (rows from the cap's
        # top to the arm's top, the outermost body pixel of each, lateral of the arm's middle)
        cy_, cx_ = [], []
        for y in range(max(0, int(top - 1.1 * aw)), int(top + 0.05 * aw)):
            row = np.nonzero(body[y] & sel_side[y])[0]
            if not len(row):
                continue
            x = row.max() if side > 0 else row.min()
            if side * (x - acx) > -0.1 * aw:
                cy_.append(y); cx_.append(x)
        if len(cy_) < 8:
            print(f"deltoid: no shoulder contour (side {side})")
            continue
        X, Y = np.array(cx_, float), np.array(cy_, float)
        A = np.c_[2 * X, 2 * Y, np.ones_like(X)]
        (c0, c1, c2), *_ = np.linalg.lstsq(A, X * X + Y * Y, rcond=None)
        R = float(np.sqrt(max(c2 + c0 * c0 + c1 * c1, 1.0)))
        disc = (xx - c0) ** 2 + (yy - c1) ** 2 < (R * 1.02) ** 2
        free = body & ~other & sel_side & (np.abs(xx - mid) > 0.30 * half)
        # its medial edge: the painted groove from the chest's (back: the back's) outer top corner up to the top of the
        # cap — medial of that line is the trapezius / the clavicle, not the deltoid
        cm = np.isin(r, CORE_R) & sel_side & (yy < top + 0.2 * aw) & (yy > c1 - R)
        reg = disc & free & (yy < top + 0.10 * aw)
        if cm.any():
            py, px = np.nonzero(cm)
            k_ = int(np.argmin((px - c0) ** 2 + (py - c1) ** 2))      # the medial zone's point nearest the cap
            P = (int(px[k_]), int(py[k_]))
            # the groove is the painting's own dark crease: the darkest smooth path from P up to the cap's top
            # (dynamic programming, row by row, ≤ 2 px sideways a row), medial of the cap's middle
            ytop = int(max(0, c1 - R))
            lo, hi = (int(c0 - 0.75 * R), int(c0)) if side > 0 else (int(c0), int(c0 + 0.75 * R))
            lo, hi = max(min(lo, P[0] - 2), 0), min(max(hi, P[0] + 2), w - 1)
            cost = ndimage.gaussian_filter(lum, 1.0)
            ys_ = list(range(P[1], ytop - 1, -1))
            if len(ys_) > 3 and lo < P[0] < hi:
                ncol = hi - lo + 1
                D = np.full((len(ys_), ncol), np.inf)
                B = np.zeros((len(ys_), ncol), np.int16)
                D[0, P[0] - lo] = 0.0
                for t in range(1, len(ys_)):
                    y = ys_[t]
                    c = np.where(body[y, lo:hi + 1], cost[y, lo:hi + 1], 0.35)
                    best = np.full(ncol, np.inf)
                    arg = np.zeros(ncol, np.int16)
                    for dx in (-2, -1, 0, 1, 2):
                        prev = np.roll(D[t - 1], dx)
                        if dx > 0:
                            prev[:dx] = np.inf
                        elif dx < 0:
                            prev[dx:] = np.inf
                        cand = prev + 0.04 * abs(dx)
                        better = cand < best
                        best[better] = cand[better]
                        arg[better] = dx
                    D[t] = best + c
                    B[t] = arg
                x_ = int(np.argmin(D[-1]))
                path = {}
                for t in range(len(ys_) - 1, -1, -1):
                    path[ys_[t]] = lo + x_
                    x_ -= int(B[t, x_])
                for y, x in path.items():
                    if side > 0:
                        reg[y, :x] = False
                    else:
                        reg[y, x + 1:] = False
                reg[:ytop, :] &= False
        # the insertion: the cap's point runs down the outer arm, between the arm's muscle and the silhouette,
        # narrowing to nothing half an arm-width below the arm's top
        armx = np.full(h, np.nan)
        for y in range(top, min(h, int(top + 0.6 * aw))):
            row = np.nonzero(m[y])[0]
            if len(row):
                armx[y] = row.max() if side > 0 else row.min()
        tipL = 0.55 * aw
        for y in range(top, min(h, int(top + tipL))):
            if np.isnan(armx[y]):
                continue
            row = np.nonzero(body[y] & sel_side[y])[0]
            if not len(row):
                continue
            edge = row.max() if side > 0 else row.min()
            room = side * (edge - armx[y])
            wdt = room * (1 - (y - top) / tipL)
            if side > 0:
                reg[y, int(edge - wdt):int(edge) + 1] |= free[y, int(edge - wdt):int(edge) + 1]
            else:
                reg[y, int(edge):int(edge + wdt) + 1] |= free[y, int(edge):int(edge + wdt) + 1]
        lb, n = ndimage.label(reg)
        if n > 1:
            sz = ndimage.sum(reg, lb, range(1, n + 1))
            reg = lb == (int(np.argmax(sz)) + 1)
        # the cap's top is round: no corner of the groove's end reaching the clavicle above it
        reg &= ~((yy < c1 - 0.75 * R) & (side * (xx - c0) < -0.20 * R))
        reg = ndimage.binary_closing(reg, iterations=3) & body & ~other
        reg = ndimage.binary_opening(reg, iterations=4)
        reg = ndimage.binary_fill_holes(reg)
        soft = ndimage.gaussian_filter(reg.astype(np.float32), 0.9)
        cov = np.maximum(cov, np.clip((soft - 0.3) / 0.4, 0, 1))
    cov *= a[..., 3] / 255.0
    cov[(r > 0) & (r != DELTOID_R)] = 0
    sel = cov * 255 > 8
    # its light as every other zone's: the painted lightness over the muscle's own median (0.5 = the colour), the
    # painting's pixel noise evened a little so the cap reads as one smooth muscle like the rest
    lm = ndimage.gaussian_filter(lum, 0.8)
    inside = cov > 0.5
    med = float(np.median(lm[inside])) if inside.any() else 0.5
    gl = np.clip(lm * 0.5 / max(med, 1e-3), 0.06, 1) * 255
    ix[..., 0][sel] = DELTOID_R
    ix[..., 1][sel] = gl[sel].astype(np.uint8)
    ix[..., 2][sel] = np.clip(cov[sel] * 255, 0, 255).astype(np.uint8)
    return Image.fromarray(ix)
