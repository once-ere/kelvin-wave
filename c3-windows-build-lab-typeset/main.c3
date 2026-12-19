module kelvin;
import std::math, std::io;
// The guide uses a deliberately small subset of Markdown. Escape text once,
// leaving displayed equations and verbatim command blocks untouched.
fn String escape_tex(String s)
{
    DString buf;
    foreach (c : s)
    {
        switch (c)
        {
            case '\\': buf.append_string("\\textbackslash{}");
            case '~': buf.append_string("\\textasciitilde{}");
            case '^': buf.append_string("\\textasciicircum{}");
            case '&': case '%': case '$': case '#': case '_': case '{': case '}':
                buf.append_char('\\'); buf.append_char(c);
            default: buf.append_char(c);
        }
    }
    return buf.str_view().treplace("’","'").treplace("“","``").treplace("”","''")
        .treplace("–","--").treplace("×","\\(\\times\\)").treplace("−","\\(-\\)")
        .treplace("²","\\textsuperscript{2}").treplace("³","\\textsuperscript{3}");
}
fn String inline_tex(String s)
{
    DString buf;
    sz start=0;
    for (sz i=0;i<s.len;i++)
    {
        String remaining=s[i..];
        bool bold=remaining.starts_with("**");
        bool code=s[i]=='`';
        if (!bold && !code && s[i]!='[') continue;
        sz a=i+(bold ? 2 : 1);
        String end=bold ? "**" : (code ? "`" : "](");
        sz n=s[a..].index_of(end) ?? -1;
        if (n<=0) continue;
        String token=s[a:n];
        sz after=a+n+end.len;
        String url="";
        if (!bold && !code)
        {
            String tail=s[after..];
            if (!tail.starts_with("https://") && !tail.starts_with("http://")) continue;
            sz count=tail.index_of(")") ?? -1;
            if (count<0) continue;
            url=tail[:count];
            after+=count+1;
        }
        buf.append_string(escape_tex(s[start:i-start]));
        if (bold) { buf.appendf("\\textbf{%s}",inline_tex(token))!!; }
        else if (code) { buf.appendf("{\\small\\ttfamily %s}",escape_tex(token).treplace("\\_","\\_\\allowbreak{}"))!!; }
        else { buf.appendf("\\href{%s}{%s}",url.treplace("#","\\#"),escape_tex(token))!!; }
        start=after;
        i=after-1;
    }
    buf.append_string(escape_tex(s[start..]));
    return buf.str_view();
}
fn void render(DString* out,String b)
{
    if (b.starts_with("### ")) { out.appendfn("\\subtopic{%s}",inline_tex(b[4..]))!!; }
    else if (b.starts_with("```"))
    {
        String[] lines=b.tsplit("\n");
        require(lines[lines.len-1]=="```","unclosed fence");
        out.append_string("{\\color{muted}\\fontsize{9.7}{12}\\selectfont\\begin{verbatim}\n");
        for (sz j=1;j<lines.len-1;j++)
        {
            require(lines[j].len<=86,"overlong command");
            out.appendfn("%s",lines[j])!!;
        }
        out.append_string("\\end{verbatim}\n}\n");
    }
    else if (b.starts_with("> ")) { out.appendfn("\\note{%s}",inline_tex(b[2..]))!!; }
    else if (b.starts_with("|"))
    {
        out.append_string("{\\small\\renewcommand{\\arraystretch}{1.33}\\begin{tabular*}{\\linewidth}{@{\\extracolsep{\\fill}}llll@{}}\n");
        foreach (j,line : b.tsplit("\n"))
        {
            if (j==1) { out.append_string("\\hline\n"); continue; }
            foreach (k,cell : line.trim("|").tsplit("|"))
            {
                if (k>0) out.append_string(" & ");
                if (j==0) { out.appendf("\\textcolor{sea}{\\textbf{%s}}",inline_tex(cell.trim()))!!; }
                else { out.append_string(inline_tex(cell.trim())); }
            }
            out.append_string(" \\\\\n");
        }
        out.append_string("\\end{tabular*}\\par}\n");
    }
    else if (b.starts_with("$"))
    {
        require(b.starts_with("$$") && b.ends_with("$$"),"unclosed math");
        out.appendfn("\\[%s\\]",b[2:b.len-4].trim())!!;
    }
    else { out.appendfn("%s\\par",inline_tex(b))!!; }
}
fn int main(String[] args)
{
    String md=read_text(args.len>1 ? args[1] : "windows-build-lab/README.md");
    String[] pages=("\n".tconcat(md)).treplace("\n## ","\n# ").tsplit("\n# ");
    DString out;
    out.appendfn("%s\n",read_text("c3-windows-build-lab-typeset/preamble.tex").trim_right())!!;
    for (sz i=1;i<pages.len;i++)
    {
        String[] parts=pages[i].tsplit("\n",2);
        String group=i<=4 ? "FOUNDATIONS" : (i<=7 ? "SETUP" : (i<=13 ? "EXPERIMENTS" : "VERIFICATION"));
        out.appendfn("\\lesson{%02d}{%s}{%s}",i,escape_tex(parts[0]),group)!!;
        foreach (b : parts[1].trim().tsplit("\n\n")) render(&out,b);
        out.appendfn("\\finish{%02d}{%d}",i,pages.len-1)!!;
        if (i<pages.len-1) out.append_string("\\clearpage\n");
    }
    out.append_string("\\end{document}\n");
    save_text("c3-windows-build-lab-typeset/build/Guide.tex",out.str_view());
    if (args.len==1) require(out.str_view()==read_text("windows-build-lab/Guide.tex"),"different TeX output");
    io::printfn("Guide.tex: %d pages",pages.len-1);
    return 0;
}
