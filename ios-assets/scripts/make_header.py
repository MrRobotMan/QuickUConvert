import sys
from PIL import Image, ImageDraw, ImageFont

WIDTH, HEIGHT = int(sys.argv[1]), int(sys.argv[2])
OUT = sys.argv[3]
ICON_PATH = "/Users/Shared/projects/QuickUConvert/ios-assets/icon/AppIcon-1024.png"

BRAND = (0x3D, 0x5A, 0x99)
DARK = (0x1C, 0x1C, 0x1E)
WHITE = (255, 255, 255)
MUTED = (0xD0, 0xD8, 0xEE)


def lerp(a, b, t):
    return tuple(int(a[i] + (b[i] - a[i]) * t) for i in range(3))


def diagonal_gradient(w, h, c1, c2):
    # Render a tiny version (cheap, pure-Python pixel loop) and let PIL's C
    # resizer scale it up smoothly — avoids a w*h Python loop entirely.
    small_w, small_h = 64, 64
    small = Image.new("RGB", (small_w, small_h))
    px = small.load()
    max_d = (small_w - 1) + (small_h - 1)
    for y in range(small_h):
        for x in range(small_w):
            t = (x + y) / max_d
            px[x, y] = lerp(c1, c2, t)
    return small.resize((w, h), Image.BILINEAR)


def rounded_mask(size, radius):
    mask = Image.new("L", size, 0)
    d = ImageDraw.Draw(mask)
    d.rounded_rectangle([(0, 0), (size[0] - 1, size[1] - 1)], radius=radius, fill=255)
    return mask


def main():
    bg = diagonal_gradient(WIDTH, HEIGHT, BRAND, DARK)
    draw = ImageDraw.Draw(bg)

    scale = HEIGHT / 1646.0  # reference design at the smaller (search-results) size

    icon_size = int(900 * scale)
    icon = Image.open(ICON_PATH).convert("RGBA").resize((icon_size, icon_size), Image.LANCZOS)
    mask = rounded_mask((icon_size, icon_size), int(icon_size * 0.225))
    icon.putalpha(mask)

    margin = int(180 * scale)
    icon_x = margin
    icon_y = (HEIGHT - icon_size) // 2
    bg.paste(icon, (icon_x, icon_y), icon)

    text_x = icon_x + icon_size + int(140 * scale)
    right_margin = int(100 * scale)
    available_width = WIDTH - text_x - right_margin

    title_size = int(260 * scale)
    title_text = "Quick UConvert"
    bold_path = "/System/Library/Fonts/Supplemental/Arial Bold.ttf"
    title_font = ImageFont.truetype(bold_path, title_size)
    # Different aspect ratios mean a height-relative font size can overflow a
    # wider canvas; shrink to fit the available width instead of clipping.
    while title_font.getlength(title_text) > available_width and title_size > 10:
        title_size -= 4
        title_font = ImageFont.truetype(bold_path, title_size)

    subtitle_size = int(110 * scale * (title_size / int(260 * scale)))
    subtitle_font = ImageFont.truetype("/System/Library/Fonts/Supplemental/Arial.ttf", subtitle_size)

    gap = int(40 * scale)
    text_block_height = title_size + gap + subtitle_size
    text_y = (HEIGHT - text_block_height) // 2

    draw.text((text_x, text_y), title_text, font=title_font, fill=WHITE)
    draw.text((text_x, text_y + title_size + gap), "Fast Unit Converter", font=subtitle_font, fill=MUTED)

    bg.save(OUT, "PNG")
    print(f"wrote {OUT} {bg.size}")


if __name__ == "__main__":
    main()
