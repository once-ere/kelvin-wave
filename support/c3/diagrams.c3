module kelvin;
import std::math, std::io;

// The twelve drawings use absolute SVG commands, unrotated ellipses,
// solid fills and round line caps. This reader deliberately rejects other
// path operators. Each vertex is in the original 1000 by 560 coordinate system.
struct Vertex { double x,y; }
struct Outline { Vertex[640] points; int count; }
fn void Outline.push(Outline* self,Vertex v)
{
    require(self.count<640,"drawing is too long");
    self.points[self.count++]=v;
}
fn String attribute(String line,String name,String fallback="")
{
    String[] parts=line.tsplit(string::tformat(" %s=\"",name),2);
    if (parts.len!=2) return fallback;
    return parts[1].tsplit("\"",2)[0];
}
fn double measure(String line,String name) => attribute(line,name,"0").to_double()!!;
fn char[3] pigment(String code)
{
    require(code.len==7 && code[0]=='#',"RGB colour");
    return {(char)code[1:2].to_uint(16)!!,(char)code[3:2].to_uint(16)!!,(char)code[5:2].to_uint(16)!!};
}
fn void elliptic(Outline* p,Vertex c,double rx,double ry,double start,double sweep)
{
    int n=1+(int)(math::abs(sweep)*36);
    for (int j=1;j<=n;j++)
    {
        double t=start+sweep*j/n;
        p.push({c.x+rx*math::cos(t),c.y+ry*math::sin(t)});
    }
}
// Scale the ellipse to a unit circle. The two centres lie on opposite
// sides of the chord. The large-arc and sweep flags select one of them.
fn void arc(Outline* p,Vertex a,Vertex b,double rx,double ry,bool large,bool clockwise)
{
    double u=(a.x-b.x)/(2*rx);
    double v=(a.y-b.y)/(2*ry);
    double d=u*u+v*v;
    require(d>0 && d<=1.0000001,"unsupported arc");
    double h=(large==clockwise ? -1.0 : 1.0)*math::sqrt(math::max(0.0,1.0/d-1));
    Vertex c={(a.x+b.x)*0.5+h*rx*v,(a.y+b.y)*0.5-h*ry*u};
    double start=math::atan2((a.y-c.y)/ry,(a.x-c.x)/rx);
    double delta=math::atan2((b.y-c.y)/ry,(b.x-c.x)/rx)-start;
    if (clockwise && delta<0) delta+=TAU;
    if (!clockwise && delta>0) delta-=TAU;
    elliptic(p,c,rx,ry,start,delta);
}
fn Vertex pair_at(double[7] args,int i) => {args[i],args[i+1]};
fn void follow(Outline* p,String path)
{
    Vertex last_control;
    sz at=0;
    while (at<path.len)
    {
        char cmd=path[at++];
        if (cmd==' ') continue;
        double[7] args;
        int n=0;
        while (at<path.len && (path[at]<'A'||path[at]>'Z'))
        {
            if (path[at]==' ') { at++; continue; }
            sz start=at;
            while (at<path.len && path[at]!=' ' && (path[at]<'A'||path[at]>'Z')) at++;
            require(n<7,"too many coordinates");
            args[n++]=path[start..at-1].to_double()!!;
        }
        Vertex a=p.count ? p.points[p.count-1] : (Vertex){};
        switch (cmd)
        {
            case 'M':
            case 'L': p.push(pair_at(args,0));
            case 'Z': p.push(p.points[0]);
            case 'H': p.push({args[0],a.y});
            case 'V': p.push({a.x,args[0]});
            case 'A':
                require(args[2]==0,"rotated ellipse");
                arc(p,a,pair_at(args,5),args[0],args[1],args[3]!=0,args[4]!=0);
            case 'Q':
            case 'C':
            case 'S':
                Vertex c=cmd=='S' ? (Vertex){2*a.x-last_control.x,2*a.y-last_control.y} : pair_at(args,0);
                Vertex d=pair_at(args,n-4);
                Vertex b=pair_at(args,n-2);
                last_control=d;
                for (int j=1;j<=64;j++)
                {
                    double t=j/64.0;
                    double u=1-t;
                    if (cmd=='Q') { p.push({u*u*a.x+2*u*t*c.x+t*t*b.x,u*u*a.y+2*u*t*c.y+t*t*b.y}); }
                    else { p.push({u*u*u*a.x+3*u*u*t*c.x+3*u*t*t*d.x+t*t*t*b.x,
                                   u*u*u*a.y+3*u*u*t*c.y+3*u*t*t*d.y+t*t*t*b.y}); }
                }
            default: require(false,"unsupported SVG command");
        }
    }
}
fn void paint(int x,int y,char[3] colour,double alpha)
{
    if (x<0 || y<0 || x>=1000 || y>=560 || alpha<=0) return;
    int n=offset(x,y);
    for (int k=0;k<3;k++) pixels[n+k]=(char)rounded(pixels[n+k]+math::min(1.0,alpha)*(double)(colour[k]-(int)pixels[n+k]));
}
// Scan each horizontal line at the pixel centres. Crossing an edge switches
// between outside and inside. Sort intersections to handle concave polygons.
fn void fill_path(Outline* p,char[3] rgb)
{
    for (int j=0;j<560;j++)
    {
        double[640] cross;
        int n=0;
        double y=j+0.5;
        for (int i=0;i<p.count;i++)
        {
            Vertex a=p.points[i];
            Vertex b=p.points[(i+1)%p.count];
            if ((a.y>y)==(b.y>y)) continue;
            double x=a.x+(y-a.y)*(b.x-a.x)/(b.y-a.y);
            int k=n++;
            while (k && cross[k-1]>x) { cross[k]=cross[k-1]; k--; }
            cross[k]=x;
        }
        for (int i=0;i<n;i+=2)
        {
            for (int x=rounded(cross[i]);x<rounded(cross[i+1]);x++) paint(x,j,rgb,1.0);
        }
    }
}
fn void stroke_path(Outline* p,char[3] rgb,double radius,String pattern)
{
    double length=0;
    double dash=0;
    double gap=0;
    if (pattern.len)
    {
        String[] parts=pattern.tsplit(" ");
        dash=parts[0].to_double()!!;
        gap=parts[1].to_double()!!;
    }
    for (int i=1;i<p.count;i++)
    {
        Vertex a=p.points[i-1];
        Vertex b=p.points[i];
        double dx=b.x-a.x;
        double dy=b.y-a.y;
        double d=math::sqrt(dx*dx+dy*dy);
        if (d<1e-9) continue;
        for (int y=(int)(math::min(a.y,b.y)-radius-1);y<=math::max(a.y,b.y)+radius;y++)
        {
        for (int x=(int)(math::min(a.x,b.x)-radius-1);x<=math::max(a.x,b.x)+radius;x++)
        {
            double u=x+0.5-a.x;
            double v=y+0.5-a.y;
            double r=math::max(0.0,math::min(1.0,(u*dx+v*dy)/(d*d)));
            double position=length+r*d;
            if (dash>0 && position-math::floor(position/(dash+gap))*(dash+gap)>dash) continue;
            paint(x,y,rgb,radius+0.5-math::sqrt(square(u-r*dx)+square(v-r*dy)));
        }
        }
        length+=d;
    }
}
fn void draw_shape(String line)
{
    Outline p;
    if (line.starts_with("<path")) { follow(&p,attribute(line,"d")); }
    else if (line.starts_with("<rect"))
    {
        double x=measure(line,"x");
        double y=measure(line,"y");
        double w=measure(line,"width");
        double h=measure(line,"height");
        double r=measure(line,"rx");
        p.push({x+r,y});
        p.push({x+w-r,y});
        if (r) elliptic(&p,{x+w-r,y+r},r,r,-TAU/4,TAU/4);
        p.push({x+w,y+h-r});
        if (r) elliptic(&p,{x+w-r,y+h-r},r,r,0,TAU/4);
        p.push({x+r,y+h});
        if (r) elliptic(&p,{x+r,y+h-r},r,r,TAU/4,TAU/4);
        p.push({x,y+r});
        if (r) elliptic(&p,{x+r,y+r},r,r,TAU/2,TAU/4);
        p.push(p.points[0]);
    }
    else
    {
        require(line.starts_with("<circle"),"unexpected drawing element");
        double r=measure(line,"r");
        elliptic(&p,{measure(line,"cx"),measure(line,"cy")},r,r,0,TAU);
    }
    String fill=attribute(line,"fill","none");
    String stroke=attribute(line,"stroke","none");
    if (fill!="none") fill_path(&p,pigment(fill));
    if (stroke!="none") stroke_path(&p,pigment(stroke),measure(line,"stroke-width")/2,attribute(line,"stroke-dasharray"));
}
fn void caption(DString* labels,String line)
{
    String anchor=attribute(line,"text-anchor");
    String label=line.tsplit(">",2)[1].tsplit("<",2)[0];
    require(!label.contains("'") && !label.contains(":"),"unsupported character in SVG label");
    String font=attribute(line,"font-weight")=="bold" ? "arialbd" : "arial";
    String suffix=anchor=="middle" ? "-tw/2" : (anchor=="end" ? "-tw" : "");
    double x=measure(line,"x");
    double y=measure(line,"y");
    String colour=attribute(line,"fill")[1..];
    bool subscript=line.contains("<tspan");
    if (subscript) x-=5;
    if (labels.len()) labels.append_string(",\n");
    labels.appendf("drawtext=fontfile='C\\:/Windows/Fonts/%s.ttf':expansion=none:fontsize=%s:fontcolor=0x%s:x=%.1f%s:y=%.1f-ascent:text='%s'",
        font,attribute(line,"font-size"),colour,x,suffix,y,label)!!;
    if (subscript)
    {
        String span=line.tsplit("<tspan",2)[1];
        String sub=span.tsplit(">",2)[1].tsplit("<",2)[0];
        require(sub=="A" || sub=="B","unexpected subscript");
        labels.appendf(",\ndrawtext=fontfile='C\\:/Windows/Fonts/arial.ttf':fontsize=%s:fontcolor=0x%s:x=%.1f:y=%.1f-ascent:text='%s'",
            attribute(span,"font-size"),colour,x+6,y+measure(span,"dy"),sub)!!;
    }
}
fn void diagrams()
{
    String[2] names={"geometry","balance"};
    foreach (i,name : names)
    {
        DString labels;
        String doc=read_text(source(string::tformat("src/%s.svg",name)));
        require(doc.trim_right().ends_with("</svg>"),"incomplete drawing");
        foreach (raw : doc.tsplit("\n"))
        {
            String line=raw.trim();
            if (!line.len || line.starts_with("<svg") || line=="</svg>") continue;
            if (line.starts_with("<text")) { caption(&labels,line); }
            else { draw_shape(line); }
        }
        String tmp=output("diagram.rgb");
        String filter=output(name.tconcat(".txt"));
        save_text(filter,caption_filter(labels.str_view()));
        file::save(tmp,pixels[..])!!;
        require(run({"ffmpeg","-v","error","-y","-f","rawvideo","-pixel_format","rgb24","-video_size","1000x560",
            "-i",tmp,"-/vf",filter,"-frames:v","1",output(MEDIA[i])})==0,name);
        file::delete(tmp)!!;
    }
}
