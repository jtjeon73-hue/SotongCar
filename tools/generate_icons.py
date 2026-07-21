#!/usr/bin/env python3
"""Generate SotongCar brand PNG icons for web / PWA."""

from __future__ import annotations

import math
from pathlib import Path

from PIL import Image, ImageDraw

ROOT = Path(__file__).resolve().parents[1]
WEB = ROOT / "web"
ICONS = WEB / "icons"

NAVY = (11, 31, 58, 255)  # #0B1F3A
TEAL = (0, 137, 123, 255)  # #00897B
BLUE = (30, 90, 168, 255)  # #1E5AA8
GREEN = (46, 125, 50, 255)  # #2E7D32
ORANGE = (230, 81, 0, 255)  # #E65100
CAR = (232, 244, 242, 255)  # #E8F4F2
TRANSPARENT = (0, 0, 0, 0)


def _scale_pts(pts: list[tuple[float, float]], s: float, ox: float, oy: float):
    return [(ox + x * s, oy + y * s) for x, y in pts]


def draw_brand_mark(size: int, *, circle: bool = True, pad_ratio: float = 0.0) -> Image.Image:
    """Draw navy badge with car, leaf, and wrench. pad_ratio shrinks mark for maskable."""
    img = Image.new("RGBA", (size, size), TRANSPARENT)
    draw = ImageDraw.Draw(img)

    pad = size * pad_ratio
    inner = size - 2 * pad
    cx = cy = size / 2
    radius = inner / 2

    # Background badge
    if circle:
        draw.ellipse(
            [cx - radius, cy - radius, cx + radius, cy + radius],
            fill=NAVY,
        )
        # Teal ring
        ring = radius * 0.90
        stroke = max(1, int(size * 0.02))
        draw.ellipse(
            [cx - ring, cy - ring, cx + ring, cy + ring],
            outline=(*TEAL[:3], 140),
            width=stroke,
        )
    else:
        corner = inner * 0.22
        box = [pad, pad, size - pad, size - pad]
        draw.rounded_rectangle(box, radius=corner, fill=NAVY)

    # Coordinate system: design space 0..100 mapped into badge
    s = radius * 1.55 / 100.0
    ox = cx - 50 * s
    oy = cy - 50 * s

    def P(x: float, y: float) -> tuple[float, float]:
        return (ox + x * s, oy + y * s)

    # Car body
    body = [
        P(18, 58),
        P(24, 42),
        P(32, 34),
        P(42, 32),
        P(68, 32),
        P(78, 34),
        P(86, 42),
        P(92, 58),
        P(96, 58),
        P(98, 62),
        P(98, 70),
        P(94, 72),
        P(88, 72),
        P(86, 68),
        P(86, 64),
        P(24, 64),
        P(24, 68),
        P(22, 72),
        P(16, 72),
        P(12, 70),
        P(12, 62),
        P(14, 58),
    ]
    draw.polygon(body, fill=CAR)

    # Cabin / windows (teal)
    cabin = [P(34, 42), P(40, 34), P(66, 34), P(74, 42), P(68, 46), P(38, 46)]
    draw.polygon(cabin, fill=TEAL)

    # Headlight
    hx0, hy0 = P(88, 52)
    hx1, hy1 = P(94, 56)
    draw.rounded_rectangle([hx0, hy0, hx1, hy1], radius=max(1, size // 64), fill=BLUE)

    # Wheels
    for wx, wy in [(30, 70), (78, 70)]:
        wcx, wcy = P(wx, wy)
        wr = max(2, int(8 * s))
        draw.ellipse([wcx - wr, wcy - wr, wcx + wr, wcy + wr], fill=NAVY, outline=CAR, width=max(1, int(2.2 * s)))
        ir = max(1, int(3 * s))
        draw.ellipse([wcx - ir, wcy - ir, wcx + ir, wcy + ir], fill=TEAL)

    # Leaf (top-right)
    leaf = [P(72, 14), P(88, 16), P(90, 30), P(78, 28), P(70, 22)]
    draw.polygon(leaf, fill=GREEN)
    # Vein
    draw.line([P(74, 18), P(84, 28)], fill=(27, 94, 32, 255), width=max(1, int(1.2 * s)))

    # Orange wrench accent (bottom-left), rotated approx -35°
    wrench_pts = [
        (-6, -1),
        (6, -1),
        (6, 1.5),
        (10, 1.5),
        (10, 4),
        (6, 4),
        (6, 6.5),
        (-6, 6.5),
    ]
    angle = math.radians(-35)
    cos_a, sin_a = math.cos(angle), math.sin(angle)
    base_x, base_y = P(22, 78)

    def rot(x: float, y: float) -> tuple[float, float]:
        return (base_x + (x * cos_a - y * sin_a) * s * 0.9, base_y + (x * sin_a + y * cos_a) * s * 0.9)

    draw.polygon([rot(x, y) for x, y in wrench_pts], fill=ORANGE)
    # Jaw rings
    for jx, jy in [(-7, -2), (-7, 7.5)]:
        jcx, jcy = rot(jx, jy)
        jr = max(1, int(2.8 * s))
        draw.ellipse(
            [jcx - jr, jcy - jr, jcx + jr, jcy + jr],
            outline=ORANGE,
            width=max(1, int(1.6 * s)),
        )

    return img


def save(img: Image.Image, path: Path) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    img.save(path, format="PNG", optimize=True)
    print(f"  wrote {path.relative_to(ROOT)} ({img.size[0]}x{img.size[1]})")


def main() -> None:
    print("Generating SotongCar icons…")

    sizes = {
        WEB / "sotong-car-favicon.png": 32,
        ICONS / "sotong-car-32.png": 32,
        ICONS / "sotong-car-48.png": 48,
        ICONS / "sotong-car-64.png": 64,
        ICONS / "sotong-car-apple-180.png": 180,
        ICONS / "sotong-car-192.png": 192,
        ICONS / "sotong-car-512.png": 512,
    }

    for path, size in sizes.items():
        # Render larger then downscale for cleaner small icons
        render = max(size * 4, 256)
        mark = draw_brand_mark(render, circle=True)
        out = mark.resize((size, size), Image.Resampling.LANCZOS)
        save(out, path)

    # Maskable: ~20% safe-zone padding
    for path, size in [
        (ICONS / "sotong-car-maskable-192.png", 192),
        (ICONS / "sotong-car-maskable-512.png", 512),
    ]:
        render = max(size * 4, 256)
        mark = draw_brand_mark(render, circle=True, pad_ratio=0.20)
        # Full-bleed navy for maskable safe area outside circle
        canvas = Image.new("RGBA", (render, render), NAVY)
        canvas.alpha_composite(mark)
        out = canvas.resize((size, size), Image.Resampling.LANCZOS)
        save(out, path)

    print("Done.")


if __name__ == "__main__":
    main()
