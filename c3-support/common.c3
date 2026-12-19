module kelvin;
import std::io, std::io::file, std::math, std::os;

// Report malformed input even in optimized builds.
fn void require(bool ok, String detail)
{
    if (!ok)
    {
        io::eprintfn("FAIL %s", detail);
        os::exit(1);
    }
}

fn String read_text(String path)
{
    char[] bytes = file::load_temp(path)!!;
    return ((String)bytes).treplace("\r\n", "\n");
}

fn void save_text(String path, String body)
{
    file::save(path, (char[])body)!!;
}

fn bool close_to(double x, double y, double atol = 1e-15, double rtol = 1e-12)
{
    return math::is_finite(x) && math::is_finite(y) && math::abs(x-y) <= atol + rtol * math::abs(y);
}

const double TAU = 6.283185307179586476925286766559;
fn double square(double x) => x*x;
