"""Regenerate the Git submission figures with Python and fontTools."""

from functools import lru_cache
from pathlib import Path
from xml.etree.ElementTree import Element, ElementTree, SubElement

from fontTools.pens.boundsPen import BoundsPen
from fontTools.pens.svgPathPen import SVGPathPen
from fontTools.pens.transformPen import TransformPen
from fontTools.ttLib import TTFont


OUTPUT = Path(__file__).resolve().parent
FONTS = OUTPUT.parents[1] / ".shared" / "assets" / "fonts"
WIDTH = 1200

WHITE = "#FFFFFF"
INK = "#18324A"
MUTED = "#445969"
RULE = "#B7C7D0"
BLUE = "#235B83"
TEAL = "#126457"
PALE_BLUE = "#F2F7FA"
PALE_TEAL = "#ECF6F3"

REGULAR = "SourceSans3-Regular"
BOLD = "SourceSans3-Semibold"

ICONS = {
    "folder": (
        ((-27, -13), (-10, -13), (-3, -6), (27, -6), (27, 18), (-27, 18), (-27, -13)),
        ((-27, 0), (27, 0)),
    ),
    "stage": (
        ((-20, -24), (12, -24), (20, -16), (20, 24), (-20, 24), (-20, -24)),
        ((-11, 0), (-3, 8), (11, -5)),
    ),
    "commit": (
        ((-27, 0), (-12, 0)),
        ((12, 0), (27, 0)),
    ),
    "server": (
        ((-25, -19), (25, -19), (25, -4), (-25, -4), (-25, -19)),
        ((-25, 4), (25, 4), (25, 19), (-25, 19), (-25, 4)),
        ((13, -11), (18, -11)),
        ((13, 12), (18, 12)),
    ),
    "document": (
        ((-20, -24), (9, -24), (20, -13), (20, 24), (-20, 24), (-20, -24)),
        ((9, -24), (9, -13), (20, -13)),
        ((-10, -2), (10, -2)),
        ((-10, 8), (8, 8)),
    ),
}


@lru_cache(maxsize=None)
def font(face):
    with TTFont(FONTS / f"{face}.otf") as source:
        glyphs = source.getGlyphSet()
        return glyphs, source.getBestCmap(), source["head"].unitsPerEm


class Figure:
    def __init__(self, height):
        self.svg = Element("svg", xmlns="http://www.w3.org/2000/svg",
                           viewBox=f"0 0 {WIDTH} {height}", width=str(WIDTH), height=str(height))
        SubElement(self.svg, "rect", width=str(WIDTH), height=str(height), fill=WHITE)

    def text(self, x, y, label, size=29, color=INK, face=REGULAR, *, left=False):
        # Outline the bundled font so an image viewer needs no local font files.
        glyphs, mapping, units = font(face)
        outline = SVGPathPen(glyphs)
        bounds = BoundsPen(glyphs)
        advance = 0
        for character in label:
            glyph = glyphs[mapping[ord(character)]]
            offset = (1, 0, 0, 1, advance, 0)
            glyph.draw(TransformPen(outline, offset))
            glyph.draw(TransformPen(bounds, offset))
            advance += glyph.width
        scale = size / units
        start = x if left else x - advance * scale / 2
        baseline = y + bounds.bounds[3] * scale
        transform = f"translate({start:.3f} {baseline:.3f}) scale({scale:g} {-scale:g})"
        SubElement(self.svg, "path", d=outline.getCommands(), fill=color, transform=transform)

    def line(self, points, color=RULE, width=2):
        coordinates = " ".join(f"{x},{y}" for x, y in points)
        SubElement(self.svg, "polyline", {
            "points": coordinates, "fill": "none", "stroke": color,
            "stroke-width": str(width), "stroke-linejoin": "round", "stroke-linecap": "round",
        })

    def circle(self, x, y, radius, fill, outline, width=2):
        SubElement(self.svg, "circle", {
            "cx": str(x), "cy": str(y), "r": str(radius), "fill": fill,
            "stroke": outline, "stroke-width": str(width),
        })

    def arrow(self, start, end, y, color=BLUE):
        self.line(((start, y), (end - 10, y)), color, 3)
        SubElement(self.svg, "polygon", fill=color,
                   points=f"{end},{y} {end - 12},{y - 7} {end - 12},{y + 7}")

    def symbol(self, x, y, icon, *, remote=False):
        stroke, fill = (TEAL, PALE_TEAL) if remote else (BLUE, PALE_BLUE)
        self.circle(x, y, 38, fill, stroke)
        for path in ICONS[icon]:
            self.line([(x + dx, y + dy) for dx, dy in path], stroke, 3)
        if icon == "commit":
            self.circle(x, y, 11, WHITE, stroke, 3)


def clone_figure():
    figure = Figure(252)
    figure.symbol(253, 60, "server", remote=True)
    figure.symbol(947, 60, "folder")
    figure.text(600, 22, "git clone", 28, BLUE, BOLD)
    figure.arrow(305, 895, 60)
    figure.text(600, 80, "Copies files and history", 27, MUTED)

    figure.text(253, 128, "GitHub repository", 34, TEAL, BOLD)
    figure.text(253, 177, "USERNAME/ASSIGNMENT", 26, INK, BOLD)
    figure.text(947, 128, "Local clone", 34, INK, BOLD)
    figure.text(947, 177, "ASSIGNMENT/", 26, INK, BOLD)
    figure.text(947, 212, "origin points to GitHub", 26, MUTED)
    return figure.svg


def workflow_figure():
    figure = Figure(278)
    figure.text(32, 17, "ON YOUR COMPUTER", 24, MUTED, BOLD, left=True)
    figure.text(938, 17, "ON GITHUB", 24, TEAL, BOLD, left=True)
    figure.line(((32, 54), (878, 54)))
    figure.line(((938, 54), (1168, 54)), TEAL)

    nodes = (
        (134, "folder", "Working folder", "Edited files", False),
        (445, "stage", "Staging area", "Selected changes", False),
        (756, "commit", "Local history", "Saved commits", False),
        (1053, "server", "GitHub repo", "Published commits", True),
    )
    for x, icon, title, detail, remote in nodes:
        figure.symbol(x, 141, icon, remote=remote)
        figure.text(x, 204, title, 34, TEAL if remote else INK, BOLD)
        figure.text(x, 246, detail, 27, MUTED)

    for (start, *_), (end, *_), command in zip(nodes, nodes[1:], ("git add", "git commit", "git push")):
        figure.text((start + end) // 2, 98, command, 28, BLUE, BOLD)
        figure.arrow(start + 46, end - 47, 141)
    return figure.svg


def verify_figure():
    figure = Figure(251)
    figure.symbol(193, 68, "commit")
    figure.symbol(600, 68, "server", remote=True)
    figure.symbol(1007, 68, "document")
    figure.text(397, 20, "Match commit IDs", 27, BLUE, BOLD)
    figure.line(((242, 68), (374, 68)))
    figure.line(((420, 68), (551, 68)))
    figure.line(((387, 64), (407, 64)), BLUE, 2)
    figure.line(((387, 72), (407, 72)), BLUE, 2)
    figure.text(803, 20, "Copy the requested link", 27, BLUE, BOLD)
    figure.arrow(649, 958, 68)
    figure.text(193, 130, "Latest local commit", 32, INK, BOLD)
    figure.text(600, 130, "GitHub branch", 32, TEAL, BOLD)
    figure.text(1007, 130, "Assignment hand-in", 32, INK, BOLD)
    figure.text(193, 176, "a1b2c3d", 28, BLUE, BOLD)
    figure.text(600, 176, "a1b2c3d", 28, TEAL, BOLD)
    figure.text(600, 214, "main / lab01/README.md", 24, MUTED, BOLD)
    figure.text(1007, 178, "Repo or commit URL", 27, MUTED)
    return figure.svg


def correction_figure():
    figure = Figure(269)
    figure.text(600, 21, "Edit, stage, commit and push", 31, BLUE, BOLD)
    figure.arrow(274, 926, 74)
    figure.circle(255, 74, 11, WHITE, BLUE, 3)
    figure.circle(945, 74, 11, TEAL, TEAL, 3)
    figure.line(((255, 86), (255, 112)))
    figure.line(((945, 86), (945, 112)), TEAL)

    figure.text(255, 129, "Original submission", 35, INK, BOLD)
    figure.text(945, 129, "Latest on GitHub", 35, TEAL, BOLD)
    figure.text(255, 178, "a1b2c3d", 28, BLUE, BOLD)
    figure.text(945, 178, "d4e5f6a", 28, TEAL, BOLD)
    figure.text(255, 222, "Add lab 01 work", 28, MUTED)
    figure.text(945, 222, "Clarify lab 01 results", 28, MUTED)
    return figure.svg


def main():
    diagrams = {
        "01-clone.svg": clone_figure,
        "02-stage-commit-push.svg": workflow_figure,
        "03-verify-submit.svg": verify_figure,
        "04-push-a-fix.svg": correction_figure,
    }
    for name, render in diagrams.items():
        svg = ElementTree(render())
        svg.write(OUTPUT / name, encoding="utf-8")


if __name__ == "__main__":
    main()
