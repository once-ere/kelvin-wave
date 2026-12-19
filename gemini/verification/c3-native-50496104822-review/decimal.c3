module kelvin;
import std::math, std::io;
// Fixed point for this review only. Three base-10^6 limbs to the left
// of the decimal point, fourteen to the right (84 fractional places).
// Products use twice as many limbs. 17 * (10^6-1)^2 fits in a signed long.
const long BASE=1000000;
const int SCALE=14;
const int SIZE=17;
struct Decimal { bool negative; long[SIZE] limb; }
fn Decimal integer(long v)
{
    Decimal x;
    x.negative=v<0;
    long n=math::abs(v);
    for (int i=SCALE;i<SIZE;i++) { x.limb[i]=n%BASE; n/=BASE; }
    require(n==0,string::tformat("integer overflow %d %d",v,n));
    return x;
}
fn Decimal negate(Decimal x) { x.negative=!x.negative; return x; }
fn Decimal add(Decimal a,Decimal b)
{
    for (int i=SIZE-1;i>=0;i--)
    {
        if (a.limb[i]==b.limb[i]) continue;
        if (a.limb[i]<b.limb[i]) return add(b,a);
        break;
    }
    long carry=0;
    for (int i=0;i<SIZE;i++)
    {
        long value=a.limb[i]+carry+(a.negative==b.negative ? b.limb[i] : -b.limb[i]);
        carry=value<0 ? -1 : value/BASE;
        a.limb[i]=value-carry*BASE;
    }
    require(carry==0,"addition overflow");
    return a;
}
fn Decimal mul(Decimal a,Decimal b)
{
    long[34] t;
    for (int i=0;i<SIZE;i++)
    {
        for (int j=0;j<SIZE;j++) t[i+j]+=a.limb[i]*b.limb[j];
    }
    Decimal product;
    product.negative=a.negative!=b.negative;
    for (int i=0;i<33;i++)
    {
        t[i+1]+=t[i]/BASE;
        t[i]%=BASE;
        if (i>=SCALE && i<SCALE+SIZE) product.limb[i-SCALE]=t[i];
        if (i>=SCALE+SIZE) require(t[i]==0,"product overflow");
    }
    return product;
}
fn Decimal divide_int(Decimal a,long b)
{
    require(b>0 && b<1000000000000,"small positive divisor");
    long remainder=0;
    for (int i=SIZE-1;i>=0;i--)
    {
        long u=a.limb[i]+BASE*remainder;
        a.limb[i]=u/b;
        remainder=u%b;
    }
    return a;
}
fn double approximate(Decimal a)
{
    double value=0;
    for (int i=0;i<SIZE;i++) value=value/1e6+(double)a.limb[i];
    return (a.negative ? -value : value)*1e12;
}
// Double precision supplies only the initial guess. Newton iteration
// x <- x(2-ax) squares the relative error in the reciprocal each step.
fn Decimal inverse(Decimal a)
{
    require(approximate(a)>0,"positive reciprocal argument");
    Decimal x=divide_int(integer((long)(1e11/approximate(a))),100000000000);
    for (int i=0;i<6;i++) x=mul(x,add(integer(2),negate(mul(a,x))));
    return x;
}
fn Decimal root(Decimal a)
{
    Decimal x=integer((long)math::sqrt(approximate(a)));
    for (int i=0;i<8;i++) x=divide_int(add(x,mul(a,inverse(x))),2);
    return x;
}
// All arguments in this experiment have magnitude <= 2. Bound the
// neglected series tail by twice the first omitted term, below 10^-110.
fn Decimal series(Decimal x,int kind)
{
    Decimal term=kind==1 ? x : integer(1);
    Decimal total=term;
    for (int i=1;i<=120;i++)
    {
        if (!kind) { term=divide_int(mul(term,x),i); }
        else
        {
            int k=2*i+(kind==1 ? 1 : 0);
            term=negate(divide_int(mul(mul(term,x),x),(long)(k*(k-1))));
        }
        total=add(total,term);
    }
    return total;
}
fn Decimal[13] reference(bool notebook)
{
    Decimal pi=integer(3);
    long[14] digits={141592,653589,793238,462643,383279,502884,197169,399375,105820,974944,592307,816406,286208,998628};
    for (int i=0;i<14;i++) pi.limb[13-i]=digits[i];
    int depth=notebook ? 40 : 100;
    int wavelength=notebook ? 400000 : 500000;
    Decimal a=divide_int(integer(1),notebook ? 5 : 2);
    Decimal g=divide_int(integer(981),100);
    Decimal c=root(mul(g,integer(depth)));
    Decimal k=divide_int(mul(integer(2),pi),wavelength);
    Decimal phase=mul(k,add(integer(100000),negate(mul(c,integer(3600)))));
    Decimal envelope=mul(a,series(negate(mul(integer(5),inverse(c))),0));
    Decimal height=mul(envelope,series(phase,2));
    Decimal rate=mul(mul(envelope,mul(k,c)),series(phase,1));
    Decimal gradient=negate(mul(integer(depth),mul(mul(divide_int(c,depth),envelope),mul(k,series(phase,1)))));
    // The ratio of the exact integrals of exp(-2q) is 1-exp(-2).
    return {c,mul(c,integer(10)),divide_int(mul(integer(wavelength),inverse(c)),3600),
        mul(a,series(integer(-1),0)),divide_int(mul(c,a),depth),add(integer(1),negate(series(integer(-2),0))),
        height,mul(mul(integer(1025),g),height),divide_int(mul(c,height),depth),integer(0),
        rate,gradient,add(rate,gradient)};
}
fn String decimal_text(Decimal x)
{
    DString s;
    if (x.negative) s.append_char('-');
    s.appendf("%d.",x.limb[16]*1000000000000+x.limb[15]*BASE+x.limb[14])!!;
    for (int j=SCALE-1;j>=SCALE-10;j--) s.appendf("%06d",x.limb[j])!!;
    return s.str_view();
}
