module kelvin;
import std::math, std::io;
import std::os::win32, std::io::path;
alias FitFunction = fn int(double*,double*,usz,double*);
excuse { BAD_DATA, FIT_FAILED }
// Independent centred least squares. The original DLL is tested against
// this calculation, including its documented return codes.
fn double[2]? fit(double[] x,double[] y)
{
    if (x.len!=y.len || x.len<2) return BAD_DATA~;
    double mx=0;
    double my=0;
    foreach (i,t : x)
    {
        if (!math::is_finite(t)||!math::is_finite(y[i])) return BAD_DATA~;
        mx+=t/(double)x.len;
        my+=y[i]/(double)y.len;
    }
    double xx=0;
    double xy=0;
    foreach (i,t : x)
    {
        xx+=square(t-mx);
        xy+=(t-mx)*(y[i]-my);
    }
    if (xx==0 || !math::is_finite(xx)) return FIT_FAILED~;
    double slope=xy/xx;
    double intercept=my-slope*mx;
    if (!math::is_finite(slope)||!math::is_finite(intercept)) return FIT_FAILED~;
    return (double[2]){intercept,slope};
}
fn void compare_fit(FitFunction native_fit,double[] t,double[] y,int expected)
{
    if (t.len!=y.len)
    {
        require(!@ok(fit(t,y)),"one level per time");
        return;
    }
    double[2] output;
    int code=native_fit(t.ptr,y.ptr,(usz)t.len,&output[0]);
    require(code==expected,"unexpected fit.dll return code");
    if (code!=0)
    {
        require(!@ok(fit(t,y)),"invalid samples");
        return;
    }
    double[2] computed=fit(t,y)!!;
    require(close_to(output[0],computed[0]) && close_to(output[1],computed[1]),"DLL mismatch");
    if (t.len==4) require(computed[0]==2 && computed[1]==3,"line");
    if (t.len==5) io::printfn("fit: intercept %.6f cm, slope %.6f cm/min",output[0],output[1]);
}
fn int main()
{
    String dll=((String)path::tcwd()!!).tconcat("\\windows-build-lab\\build\\python\\fit.dll");
    Win32_HMODULE handle=win32::loadLibraryW(dll.to_temp_wstring()!!);
    require(handle!=null,"build the lab's fit.dll first");
    defer (void)win32::freeLibrary(handle);
    FitFunction native_fit=(FitFunction)win32::getProcAddress(handle,"fit");
    require(native_fit!=null,"missing fit export");
    Char16[32768] name;
    Win32_HMODULE runtime=win32::getModuleHandleA("vcruntime140.dll");
    require(runtime!=null,"missing runtime");
    uint n=win32::getModuleFileNameW(runtime,&name[0],32768);
    require(n>0 && n<32768,"runtime path");
    io::printfn("Loaded runtime: %s",string::tfrom_utf16(name[:n])!!);
    compare_fit(native_fit,{0,1,2,3},{2,5,8,11},0);
    compare_fit(native_fit,{0,1,3,4,7},{2,6,10,14,23},0);
    compare_fit(native_fit,{0},{1},1);
    compare_fit(native_fit,{0,1},{2},1);
    compare_fit(native_fit,{1,1},{1,2},3);
    compare_fit(native_fit,{0,1},{double::nan,3},2);
    return 0;
}
