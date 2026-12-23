#!/usr/bin/env python3
"""Build OGA.md from the LaTeX source. Run latexmk first: numbers come from OGA.aux/.bbl."""
import re, subprocess, sys, pathlib
P = pathlib.Path(__file__).resolve().parent.parent / "paper"
aux = (P/"OGA.aux").read_text()
def group(s, i):                      # content of the brace group that opens at s[i]
    d = 0
    for j in range(i, len(s)):
        d += (s[j] == '{') - (s[j] == '}')
        if d == 0: return s[i+1:j]
num = {}
for m in re.finditer(r'\\newlabel\{([^}]+)\}\{', aux):
    num[m[1]] = re.sub(r'\\textup|[{}\s]', '', group(aux, m.end()))
cite = dict(re.findall(r'\\bibcite\{([^}]+)\}\{([^}]+)\}', aux))

def load(name):
    s = (P/(name if name.endswith(".tex") else name+".tex")).read_text()
    s = re.sub(r'(?<!\\)%.*', '', s)
    s = s.replace(r'\protect', '')
    return re.sub(r'\\input\{([^}]+)\}', lambda m: load(m[1]), s)
src = load("OGA")
title = "The General Arithmetic Operator $\\mathrm{M}(b,n)$: commutative operations at every integer level and for every positive real base"
date = re.search(r'\\date\{([^}]*)\}', src)[1]
body = src[src.index(r'\maketitle')+10: src.index(r'\bibliographystyle')]
body = body.replace(r'\tableofcontents', '').replace(r'\medskip', '')
body = body.replace('domains.pdf', 'domains.png')
body = re.sub(r'\\texorpdfstring\{((?:[^{}]|\{[^{}]*\})*)\}\s*\{((?:[^{}]|\{[^{}]*\})*)\}', r'\1', body)
body = body.replace(r'\begin{abstract}', r'\section*{Abstract}').replace(r'\end{abstract}', '')
# numbered sections
cnt = [0, 0]
def sec(m):
    if m[1] == 'section': cnt[0] += 1; cnt[1] = 0; n = f"{cnt[0]}. "
    else: cnt[1] += 1; n = f"{cnt[0]}.{cnt[1]}. "
    return f"\\{m[1]}{{{n}"
body = re.sub(r'\\(section|subsection)\{', sec, body)
# equations: labels become tags
def eq(m):
    t = m[2]
    lab = re.findall(r'\\label\{([^}]+)\}', t)
    if m[1] == 'equation':
        t = re.sub(r'\\label\{[^}]+\}', '', t).strip()
        return "\\[\n" + t + f"\n\\tag{{{num[lab[0]]}}}\n\\]"
    t = re.sub(r'\\label\{([^}]+)\}', lambda k: f"\\tag{{{num[k[1]]}}}", t)
    return "\\[\n\\begin{align}" + t + "\\end{align}\n\\]"
body = re.sub(r'\\begin\{(equation|align)\}(.*?)\\end\{\1\}', eq, body, flags=re.S)
body = re.sub(r'\\begin\{gather\*\}(.*?)\\end\{gather\*\}', r'\\[\n\\begin{gathered}\1\\end{gathered}\n\\]', body, flags=re.S)
# lists with letters or roman numerals
def enum(m):
    st = 'roman' if 'roman' in m[1] else 'alph'
    names = ['i','ii','iii','iv','v','vi'] if st == 'roman' else list('abcdefgh')
    names = [f"({x})" for x in names]
    if 'arabic' in m[1]:
        start = int((re.search(r'start=(\d+)', m[1]) or [0, 1])[1]); names = [f"({x})" for x in range(start, start+20)]
    it = iter(names)
    b = re.sub(r'\\item\s*(\\label\{[^}]+\})?', lambda k: f"\\item {next(it)} ", m[2])
    return r'\begin{itemize}' + b + r'\end{itemize}'
body = re.sub(r'\\begin\{enumerate\}\[(.*?)\]\s*?\n(.*?)\\end\{enumerate\}', enum, body, flags=re.S)
body = body.replace(r'\begin{itemize}[nosep]', r'\begin{itemize}')
# theorem-like environments
names = dict(theorem='Theorem', proposition='Proposition', corollary='Corollary', lemma='Lemma',
             maintheorem='Theorem', definition='Definition', example='Example', remark='Remark')
c = {'s': 0, 'n': 0, 'M': 0}
def walk(s):
    out = []
    for part in re.split(r'(\\section\{|\\begin\{(?:%s)\}(?:\[[^\]]*\])?)' % '|'.join(names), s):
        if part == r'\section{': c['s'] += 1; c['n'] = 0; out.append(part); continue
        m = re.match(r'\\begin\{(\w+)\}(?:\[([^\]]*)\])?$', part)
        if m and m[1] in names:
            if m[1] == 'maintheorem': c['M'] += 1; n = chr(64+c['M'])
            else: c['n'] += 1; n = f"{c['s']}.{c['n']}"
            out.append(f"\n\n\\textbf{{{names[m[1]]} {n}}}" + (f" ({m[2]})" if m[2] else "") + r"\textbf{.} ")
        else: out.append(part)
    return ''.join(out)
body = walk(body)
body = re.sub(r'\\end\{(%s)\}' % '|'.join(names), '\n\n', body)
body = re.sub(r'\\begin\{proof\}\[([^\]]*)\]', lambda m: f"\n\n\\emph{{{m[1]}.}} ", body)
body = body.replace(r'\begin{proof}', '\n\n\\emph{Proof.} ').replace(r'\end{proof}', ' $\\square$\n\n')
# table caption, references, citations
body = re.sub(r'\\caption\{((?:[^{}]|\{[^{}]*\})*)\}\\label\{(tab:[^}]+)\}', lambda m: f"\\caption{{Table {num[m[2]]}. {m[1]}}}", body, flags=re.S)
body = re.sub(r'\\caption\{((?:[^{}]|\{[^{}]*\})*)\}\\label\{(fig:[^}]+)\}', lambda m: f"\\caption{{Figure {num[m[2]]}. {m[1]}}}", body, flags=re.S)
body = re.sub(r'\\eqref\{([^}]+)\}', lambda m: f"({num[m[1]]})", body)
body = re.sub(r'\\ref\{([^}]+)\}', lambda m: num[m[1]], body)
body = re.sub(r'\\label\{[^}]+\}', '', body)
body = re.sub(r'\\cite(?:\[([^\]]*)\])?\{([^}]+)\}', lambda m: '[' + ', '.join(sorted((cite[k.strip()] for k in m[2].split(',')), key=int)) + (', ' + m[1] if m[1] else '') + ']', body)
# macros
for a, b in {r'\RR': r'\mathbb{R}', r'\ZZ': r'\mathbb{Z}', r'\CC': r'\mathbb{C}', r'\Dom': r'\operatorname{Dom}', r'\Pp': r'\mathrm{P}', r'\Ll': r'\mathrm{L}', r'\hR': r'{}^{*}\mathbb{R}', r'\hZ': r'{}^{*}\mathbb{Z}', r'\hC': r'{}^{*}\mathbb{C}', r'\MMs': r'\mathbb{M}^{*}', r'\MM': r'\mathbb{M}', r'\Lls': r'\mathrm{L}^{*}'}.items():
    body = re.sub(re.escape(a) + r'(?![A-Za-z])', lambda m: b, body)
def expand(s, name, n, out):          # \name{..}{..} with nested braces
    while (i := s.find(name + '{')) >= 0:
        j, a = i + len(name), []
        for _ in range(n):
            a.append(group(s, j)); j += len(a[-1]) + 2
        s = s[:i] + out.format(*a) + s[j:]
    return s
body = expand(body, r'\W', 2, r'\mathbin{{\mathrm{{W}}({},{})}}')
body = expand(body, r'\Ms', 2, r'\mathbin{{\mathrm{{M}}^{{*}}({},{})}}')
body = expand(body, r'\V', 3, r'\mathrm{{V}}({},{};{})')
body = re.sub(r'\\M\{([^{}]*(?:\{[^{}]*\})?)\}\{([^{}]*)\}', r'\\mathbin{\\mathrm{M}(\1,\2)}', body)
body = re.sub(r'\\Big([MPL])\{([^}]*)\}\{([^}]*)\}', r'\\underset{\2}{\\overset{\3}{\\mathbf{\1}}}\\,', body)
bbl = (P/"OGA.bbl").read_text()
items = re.split(r'\\bibitem\{[^}]+\}', bbl)[1:]
refs = "\\section*{References}\n" + "\n\n".join(
    f"[{i}] " + it.replace(r'\newblock', '').replace(r'\end{thebibliography}', '').strip() for i, it in enumerate(items, 1))
tex = "\\documentclass{article}\\begin{document}\n" + body + "\n" + refs + "\n\\end{document}"
r = subprocess.run(["pandoc", "-f", "latex", "-t", "gfm+tex_math_gfm" if "--gfm" in sys.argv else "gfm",
                    "--wrap=none"], input=tex, text=True, capture_output=True)
if r.stderr: print(r.stderr, file=sys.stderr)
md = r.stdout
# figures as plain Markdown images
def fig(m):
    src = re.search(r'src="([^"]+)"', m[0])[1]
    cap = re.search(r'<figcaption[^>]*>(.*?)</figcaption>', m[0], re.S)[1]
    cap = re.sub(r'</?(p|span|em|strong)[^>]*>', '', cap)
    return f"![{cap.split('.')[0]}]({src})\n\n{cap}"
md = re.sub(r'</?div[^>]*>', '', md)
md = re.sub(r'<figure.*?</figure>', fig, md, flags=re.S)
# GitHub math syntax that Markdown escapes cannot damage
hold = []
def keep(t): hold.append(t); return f"\x00{len(hold)-1}\x00"
md = re.sub(r'(?:\s*)\$\$(.+?)\$\$[ ]*', lambda m: keep("\n\n```math\n" + m[1].strip() + "\n```\n\n"), md, flags=re.S)
md = re.sub(r'(?<!\\)\$(?!`)(.+?)(?<!\\)\$', lambda m: keep("$`" + m[1].strip() + "`$"), md, flags=re.S)
md = re.sub(r'\x00(\d+)\x00', lambda m: hold[int(m[1])], md)
md = md.replace(r'\[', '[').replace(r'\]', ']')
md = re.sub(r'\n{3,}', '\n\n', md)
head = f"# {title}\n\n**Clayton Ramos Pereira**\n\n{date}. The PDF and LaTeX versions are in `paper/`.\n\n".replace(
    r"$\mathrm{M}(b,n)$", r"$`\mathrm{M}(b,n)`$")
(P/"OGA.md").write_text(head + md)
