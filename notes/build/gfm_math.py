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


def command(tex, old, name):
    """Replace the text old by the command \name; a space follows only if a letter comes next."""
    return re.sub(re.escape(old) + r"(?=([A-Za-z])?)", lambda m: "\\" + name + (" " if m.group(1) else ""), tex)


def no_lt_gt(tex):
    """GitHub escapes <, > and & twice inside $`...`$, so MathJax would read "&gt;": use \\lt and \\gt."""
    return command(command(tex, "<", "lt"), ">", "gt")


def github_safe(tex):
    """For the few inline formulas that must stay $...$ (they contain the column separator &):
    replace backslash + punctuation, which GitHub's Markdown would eat, by equivalent named commands."""
    for old, name in (("\\\\", "cr"), ("\\,", "thinspace"), ("\\{", "lbrace"), ("\\}", "rbrace"),
                      ("\\!", "negthinspace"), ("\\;", "thickspace"), ("\\:", "medspace")):
        tex = command(tex, old, name)
    return no_lt_gt(tex)


def inline_formula(tex):
    if "&" in tex:                          # matrix written inline: $`...`$ would double-escape the &
        return "$" + github_safe(tex) + "$"
    return "$`" + no_lt_gt(tex) + "`$"


def inline_to_gfm(line):
    """$x$ -> $`x`$ outside code spans; already converted formulas are normalised, not converted twice."""
    saved = []

    def keep(text):
        saved.append(text)
        return f"\x00{len(saved) - 1}\x00"

    line = GFM_INLINE.sub(lambda m: keep(inline_formula(m.group(1))), line)
    line = CODE_SPAN.sub(lambda m: keep(m.group(0)), line)        # code spans: leave untouched
    line = PANDOC_INLINE.sub(lambda m: inline_formula(m.group(1)), line)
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
    dedent = 0
    for i, line in enumerate(lines):
        if in_fence:
            out.append(line[dedent:] if line[:dedent].strip() == "" else line)
            if FENCE_CLOSE.match(line):
                in_fence = False
            continue
        if line.lstrip(" >").startswith("```"):
            in_fence = True                 # any fenced block (```math, ```bash, ...): copied unchanged,
            m = FENCE_OPEN.match(line)      # except a ```math block indented inside a list item:
            dedent = len(m.group(1)) if m and not m.group(1).strip() else 0
            out.append(line[dedent:])       # GitHub shows those as code, so move it to the margin
            continue
        if not line.strip():
            lazy_prefix = None
            out.append(line)
            continue
        m = DISPLAY_LINE.match(line)
        if m:
            prefix, content = m.group(1), m.group(2).strip()
            if not prefix:
                prefix = container_prefix(lines, i)
            if prefix.strip().startswith(">"):
                prefix = prefix.rstrip() + " "
            else:
                prefix = ""                 # list item or plain paragraph: fence at the margin (see above)
            out += [f"{prefix}```math", f"{prefix}{content}", f"{prefix}```"]
            lazy_prefix = prefix
            continue
        if lazy_prefix and not line.startswith((" ", ">")) and not LIST_ITEM.match(line):
            line = lazy_prefix + line       # keep the line inside the same blockquote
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
