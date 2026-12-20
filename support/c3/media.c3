module kelvin;
import std::io, std::io::file, std::math;

// A decoded frame has three bytes (red, green, blue) per pixel, top row first.
// Static storage avoids putting several megabytes on a Windows thread stack.
const int BYTES=1000*560*3;
char[BYTES] pixels;
char[BYTES] previous_frame;
char[BYTES] background;
char[16767*3] samples;
char[16767*3] previous_sites;
const int[2] PANELS={133,341};
fn int offset(int x,int y) => (y*1000+x)*3;
fn int rounded(double x) => (int)math::floor(x+0.5);
fn double coordinate(double[2] range,int i,int n) => axis(range[0],range[1],i,n);
fn double ordinate(double[2] range,double v)
{
    double q=(v-range[0])/(range[1]-range[0]);
    require(q>=-1e-12 && q<=1.000000000001,"trace outside axes");
    return 1-q;
}
fn char[3] colour(double q)
{
    require(math::abs(q)<=1.0000001,"field exceeds legend");
    double a=math::abs(q);
    return {(char)rounded(248-(q<0 ? 238 : 59)*a),(char)rounded(246-(q<0 ? 171 : 192)*a),
            (char)rounded(230-(q<0 ? 107 : 211)*a)};
}
fn void decode(String name,String tmp)
{
    String shape=capture({"ffprobe","-v","error","-select_streams","v:0","-show_entries","stream=width,height","-of","csv=p=0",name});
    require(shape.trim()=="1000,560",name);
    require(run({"ffmpeg","-v","error","-y","-xerror","-i",name,"-map","0:v:0","-fps_mode","passthrough",
        "-pix_fmt","rgb24","-f","rawvideo",tmp})==0,name);
}
fn void load_image(String name)
{
    String tmp=output("still.rgb");
    decode(name,tmp);
    defer file::delete(tmp)!!;
    char[] data=file::load_temp(tmp)!!;
    require(data.len==BYTES,name);
    pixels[..]=data[..];
}
// The dashed line has gaps. Search both sides of a sample to allow for
// dashes, finite line width, crossings and the loss of colour resolution.
fn bool trace_hit(int cx,int cy,int panel,bool profile)
{
    int dx=profile ? 3 : 5;
    int dy=profile ? 4 : 5;
    for (int y=cy-dy;y<=cy+dy;y++) for (int x=cx-dx;x<=cx+dx;x++)
    {
        int n=offset(x,y);
        int r=pixels[n]; int g=pixels[n+1]; int b=pixels[n+2];
        if (profile)
        {
            if (panel ? r>g+48 && r>b+48 : g>r+40 && b>r+40) return true;
        }
        else if (panel ? r>155 && g<100 && b<85 : r<45 && g>85 && b>95) { return true; }
    }
    return false;
}
fn int[2] traces(int frame,bool profile)
{
    int[2] hits;
    for (int i=0;i<(profile ? 480 : 481);i++)
    {
        double f=(i+(profile ? 0.5 : 0.0))/480;
        int x=profile ? 122+rounded(816*f) : 112+rounded(832*f);
        double[2] values=profile ? profiles(PX[0]+(PX[1]-PX[0])*f,duration()*frame/95) : curves(coordinate(GX,i,480));
        for (int k=0;k<2;k++)
        {
            int y=profile ? PANELS[k]+rounded(134*ordinate(PY,values[k])) : 145+rounded(328*ordinate(GY,values[k]));
            if (trace_hit(x,y,k,profile)) hits[k]++;
        }
    }
    require(hits[0]>=475 && hits[1]>=475,string::tformat("trace %d: %d, %d",frame,hits[0],hits[1]));
    return hits;
}
fn double map_error(int frame,bool still)
{
    int total=0; int n=0;
    for (int row=2;row<326;row+=4)
    {
        double y=MY[0]+(MY[1]-MY[0])*(1-row/327.0);
        for (int col=2;col<830;col+=4)
        {
            double x=coordinate(MX,col,831);
            char[3] expected=colour(field(x,y,map_duration()*frame/95)/LIMIT);
            int at=offset(112+col,145+row);
            for (int j=0;j<3;j++)
            {
                samples[n++]=pixels[at+j];
                total+=math::abs((int)pixels[at+j]-(int)expected[j]);
            }
        }
    }
    require(n==samples.len,"sample count");
    if (still) { require(!total,"initial field pixels"); }
    else
    {
        if (frame) require(samples[..]!=previous_sites[..],"stationary field");
        previous_sites=samples;
    }
    return (double)total/n;
}
fn void movie(String name,bool profile)
{
    String tmp=output("decoded.rgb");
    decode(name,tmp);
    defer file::delete(tmp)!!;
    File input=file::open(tmp,"rb")!!;
    defer input.close()!!;
    int[2] minimum={480,480};
    double worst=0;
    for (int i=0;i<96;i++)
    {
        require(input.read(pixels[..])!! ==BYTES,"short video");
        if (profile)
        {
            int[2] counts=traces(i,true);
            foreach (k,top : PANELS)
            {
                minimum[k]=math::min(minimum[k],counts[k]);
                int start=top*3000;
                if (i) require(pixels[start:402000]!=previous_frame[start:402000],"stationary panel");
            }
            previous_frame=pixels;
        }
        else { worst=math::max(worst,map_error(i,false)); }
    }
    sz extra=input.read(pixels[..1]) ?? 0;
    require(!extra,"extra frame");
    if (profile) { io::printfn("96 frames, minimum hits %d %d / 480",minimum[0],minimum[1]); }
    else
    {
        io::printfn("96 frames, 16767 sites each, worst mean error %.5f / 255",worst);
        require(worst<5,"channel error");
    }
}
fn void audit_media(String folder)
{
    String base=folder.tconcat("/");
    load_image(base.tconcat(MEDIA[3]));
    int[2] graph=traces(0,false);
    load_image(base.tconcat(MEDIA[4]));
    int[2] still=traces(38,true);
    io::printfn("Comparison %d %d / 481. Profiles %d %d / 480",graph[0],graph[1],still[0],still[1]);
    load_image(base.tconcat(MEDIA[2]));
    (void)map_error(0,true);
    movie(base.tconcat(MEDIA[5]),false);
    movie(base.tconcat(MEDIA[6]),true);
}

// Render the chart data directly in RGB. Only labels and font placement
// come from the text files. No data pixels are read from the published plots.
const char[3] TEAL={0,111,119};
const char[3] RED={182,64,39};
const char[3] GRID={211,223,223};
fn void dot(int x,int y,char[3] rgb)
{
    int p=offset(x,y);
    pixels[p:3]=rgb[..];
}
fn void rectangle(int x,int y,int w,int h,char[3] rgb)
{
    for (int j=y;j<y+h;j++) for (int i=x;i<x+w;i++) dot(i,j,rgb);
}
// Adapt all explicit font paths in the drawing and clock filters. The
// Windows templates stay unchanged on disk. Spaces remain inside quotes.
fn String caption_filter(String text)
{
    $if $feat(DARWIN):
        return text.treplace("C\\:/Windows/Fonts/arial.ttf","/System/Library/Fonts/Supplemental/Arial.ttf")
                   .treplace("C\\:/Windows/Fonts/arialbd.ttf","/System/Library/Fonts/Supplemental/Arial Bold.ttf");
    $else
        $if $feat(POSIX):
            // Ubuntu packages can place Liberation Sans in different folders.
            // Resolve both faces through Fontconfig, without shell expansion.
            String regular=capture({"fc-match","-f","%{file}","Liberation Sans:style=Regular"});
            String bold=capture({"fc-match","-f","%{file}","Liberation Sans:style=Bold"});
            require(regular.ends_with("/LiberationSans-Regular.ttf") && bold.ends_with("/LiberationSans-Bold.ttf"),
                "install fonts-liberation and fontconfig");
            return text.treplace("C\\:/Windows/Fonts/arial.ttf",regular)
                       .treplace("C\\:/Windows/Fonts/arialbd.ttf",bold);
        $else
            return text;
        $endif
    $endif
}
fn void labelled_axes(int kind)
{
    String[3] labels={"comparison","field","profiles"};
    String f=string::tformat("support/plot-labels/%s/%s.txt",STUDY,labels[kind]);
    $if $feat(POSIX):
        save_text(output("axes.txt"),caption_filter(read_text(f)));
        f=output("axes.txt");
    $endif
    String tmp=output("labels.rgb");
    require(run({"ffmpeg","-y","-v","error","-f","lavfi","-i","color=c=0xfaf9f4:s=1000x560,format=rgb24",
        "-frames:v","1","-/vf",f,"-pix_fmt","rgb24","-f","rawvideo",tmp})==0,f);
    defer file::delete(tmp)!!;
    char[] data=file::load_temp(tmp)!!;
    require(data.len==BYTES,"caption size");
    pixels[..]=data[..];
    rectangle(35,25,6,54,TEAL);
    if (kind==0)
    {
        for (int i=0;i<=8;i++) rectangle(112+104*i,145,1,329,GRID);
        for (int i=0;i<=4;i++) rectangle(112,145+82*i,833,1,GRID);
        rectangle(112,110,50,4,TEAL);
        for (int i=0;i<3;i++) rectangle(522+17*i,110,11,4,RED);
    }
    if (kind==1)
    {
        for (int i=0;i<210;i++) rectangle(490+i,102,1,16,colour(i/209.0*2-1));
    }
    if (kind==2)
    {
        foreach (top : PANELS)
        {
            rectangle(122,top,817,135,{255,255,255});
            for (int i=0;i<=6;i++) rectangle(122+136*i,top,1,135,GRID);
            for (int i=0;i<=2;i++) rectangle(122,top+67*i,817,1,GRID);
        }
    }
    background=pixels;
}
// Interpolate between adjacent vertices at half-pixel intervals. Dash
// length is measured along the line, so steep segments retain visible gaps.
fn void draw_curves(bool profile,double t)
{
    double[2] prev;
    double[2] distance;
    double x0=0;
    for (int i=0;i<=480;i++)
    {
        double x=profile ? 122+816.0*i/480.0 : 112+832.0*i/480.0;
        double[2] values=profile ? profiles(coordinate(PX,i,480),t) : curves(coordinate(GX,i,480));
        for (int k=0;k<2;k++)
        {
            double y=profile ? PANELS[k]+134*ordinate(PY,values[k]) : 145+328*ordinate(GY,values[k]);
            if (i)
            {
                double d=math::sqrt(square(x-x0)+square(y-prev[k]));
                int steps=1+(int)(2*d);
                for (int j=1;j<=steps;j++)
                {
                    double f=(double)j/steps;
                    if (!profile && k && (int)(distance[k]+f*d)%17>=11) continue;
                    rectangle(rounded(x0+(x-x0)*f)-2,rounded(prev[k]+(y-prev[k])*f)-2,4,4,k ? RED : TEAL);
                }
                distance[k]+=d;
            }
            prev[k]=y;
        }
        x0=x;
    }
}
fn void draw_map(double t)
{
    for (int j=0;j<328;j++)
    {
        double y=coordinate(MY,j,327);
        for (int i=0;i<832;i++) dot(112+i,472-j,colour(field(coordinate(MX,i,831),y,t)/LIMIT));
    }
}
fn String clock_label(bool profile,double t)
{
    String[6] units={"hours","days","seconds","time units","days","hours"};
    String[6] short_units={"h","days","s","time units","days","h"};
    int i=STUDY[1]-'1';
    return string::tformat("drawtext=fontfile='C\\:/Windows/Fonts/arial.ttf':fontsize=19:fontcolor=0x123449:x=944-tw:y=%d:text='t = %.3f %s'",
        profile ? 24 : 103,t,profile ? short_units[i] : units[i]);
}
fn void still_image(String rel,String filter)
{
    String tmp=output("image.rgb");
    file::save(tmp,pixels[..])!!;
    defer file::delete(tmp)!!;
    require(run({"ffmpeg","-v","error","-y","-f","rawvideo","-pixel_format","rgb24","-video_size","1000x560",
        "-i",tmp,"-vf",filter,"-frames:v","1",output(rel)})==0,rel);
}
fn void animate(bool profile)
{
    labelled_axes(profile ? 2 : 1);
    String raw=output("frames.rgb");
    File stream=file::open(raw,"wb")!!;
    defer file::delete(raw)!!;
    DString labels;
    for (int i=0;i<96;i++)
    {
        double t=(profile ? duration() : map_duration())*i/95;
        pixels=background;
        if (profile) { draw_curves(true,t); }
        else { draw_map(t); }
        require(stream.write(pixels[..])!! ==BYTES,"write frame");
        String clock=caption_filter(clock_label(profile,t));
        if (i==(profile ? 38 : 0)) still_image(MEDIA[profile ? 4 : 2],clock);
        if (i) labels.append_string(",\n");
        labels.appendf("%s:enable='eq(n,%d)'",clock,i)!!;
    }
    stream.close()!!;
    String filter=output("timestamps.txt");
    save_text(filter,labels.str_view());
    require(run({"ffmpeg","-v","error","-y","-f","rawvideo","-pixel_format","rgb24","-video_size","1000x560",
        "-framerate","12","-i",raw,"-/vf",filter,"-an","-c:v","librav1e","-speed","10","-qp","65",
        "-threads","2","-pix_fmt","yuv420p",output(MEDIA[profile ? 6 : 5])})==0,"AV1 encoding");
}
fn void render_media()
{
    labelled_axes(0);
    draw_curves(false,0);
    still_image(MEDIA[3],"null");
    animate(false);
    animate(true);
    audit_media(output("").trim_right("/"));
}
