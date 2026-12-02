"""Convert math between GitHub's protected syntax and pandoc's dollar syntax.

Why: GitHub runs its Markdown parser on $...$ formulas, so `\\,` becomes ",", `\\{` loses
its backslash, `\\\\` (matrix row break) collapses, and underscores in two different
formulas pair up as italics and break both. GitHub's protected syntax avoids all of this:
inline  $`...`$  and display  ```math  fenced blocks (content passed verbatim to MathJax).
pandoc 3.1 does not read that syntax, so the PDF build converts it back.

usage:
  gfm_math.py to-gfm FILE...         rewrite FILEs in place: $...$ -> $`...`$, $$...$$ -> ```math (idempotent)
  gfm_math.py to-pandoc IN OUT       write OUT with $...$ / $$...$$ for pandoc
"""
import re
import sys

CODE_SPAN = re.compile(r"(`+)(.+?)\1")
GFM_INLINE = re.compile(r"\$`(.+?)`\$")
# pandoc inline math: opening $ followed by non-space, closing $ preceded by non-space, not followed by a digit
PANDOC_INLINE = re.compile(r"(?<![\$\\])\$(?![\s\$])((?:[^\$\\]|\\.)+?)(?<![\s\\])\$(?![\d\$])")
DISPLAY_LINE = re.compile(r"^((?:\s*>)*\s*)\$\$(.+)\$\$\s*$")
LIST_ITEM = re.compile(r"^(\s*)([-*+]|\d+[.)])(\s+)")
FENCE_OPEN = re.compile(r"^((?:\s*>)*\s*)```math\s*$")
FENCE_CLOSE = re.compile(r"^((?:\s*>)*\s*)```\s*$")


def inline_to_gfm(line):
    """$x$ -> $`x`$ outside code spans and outside formulas already converted."""
    saved = []

    def keep(m):
        saved.append(m.group(0))
        return f"\x00{len(saved) - 1}\x00"

    line = GFM_INLINE.sub(keep, line)       # already converted formulas
    line = CODE_SPAN.sub(keep, line)        # code spans: leave untouched
    line = PANDOC_INLINE.sub(lambda m: "$`" + m.group(1) + "`$", line)
    return re.sub(r"\x00(\d+)\x00", lambda m: saved[int(m.group(1))], line)


def container_prefix(lines, i):
    """Prefix needed for a block-level element at line i so it stays inside its blockquote or list item."""
    j = i
    while j > 0 and lines[j - 1].strip():
        j -= 1                              # j = first line of the current block
    if lines[j].lstrip().startswith(">"):
        return "> "
    for k in range(i - 1, j - 1, -1):
        m = LIST_ITEM.match(lines[k])
        if m:
            return " " * (len(m.group(1)) + len(m.group(2)) + len(m.group(3)))
    return ""


def to_gfm(text):
    lines = text.split("\n")
    out = []
    in_fence = False
    lazy_prefix = None                      # prefix to add to lazy lines that follow a converted display
    for i, line in enumerate(lines):
        if in_fence:
            out.append(line)
            if FENCE_CLOSE.match(line):
                in_fence = False
            continue
        if line.lstrip(" >").startswith("```"):
            in_fence = True                 # any fenced block (```math, ```bash, ...): copy it unchanged
            out.append(line)
            continue
        if not line.strip():
            lazy_prefix = None
            out.append(line)
            continue
        m = DISPLAY_LINE.match(line)
        if m:
            prefix, content = m.group(1), m.group(2).strip()
            if not prefix.strip() and not prefix:
                prefix = container_prefix(lines, i)
            elif prefix.strip().startswith(">"):
                prefix = prefix.rstrip() + " "
            out += [f"{prefix}```math", f"{prefix}{content}", f"{prefix}```"]
            lazy_prefix = prefix
            continue
        if lazy_prefix and not line.startswith((" ", ">")) and not LIST_ITEM.match(line):
            line = lazy_prefix + line       # keep the line inside the same blockquote / list item
        out.append(inline_to_gfm(line))
    return "\n".join(out)


def to_pandoc(text):
    lines = text.split("\n")
    out = []
    i = 0
    while i < len(lines):
        m = FENCE_OPEN.match(lines[i])
        if m:
            prefix = m.group(1)
            body = []
            i += 1
            while i < len(lines) and not FENCE_CLOSE.match(lines[i]):
                body.append(lines[i][len(prefix):] if lines[i].startswith(prefix) else lines[i].lstrip(" >"))
                i += 1
            out.append(prefix + "$$" + "\n".join(body).strip() + "$$")
            i += 1                          # skip the closing fence
            continue
        out.append(GFM_INLINE.sub(lambda mm: "$" + mm.group(1) + "$", lines[i]))
        i += 1
    return "\n".join(out)


if __name__ == "__main__":
    mode = sys.argv[1]
    if mode == "to-gfm":
        for path in sys.argv[2:]:
            src = open(path, encoding="utf-8").read()
            open(path, "w", encoding="utf-8").write(to_gfm(src))
    elif mode == "to-pandoc":
        src = open(sys.argv[2], encoding="utf-8").read()
        open(sys.argv[3], "w", encoding="utf-8").write(to_pandoc(src))
    else:
        raise SystemExit(__doc__)
