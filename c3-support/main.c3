module kelvin;
import std::math, std::io;
// The lesson projects link this same library with their physical models.
// Its standalone test checks all files and exports normalized notebooks.
fn int main()
{
    String[6] studies={"01-shallow-water","02-baroclinic-ocean","03-rotating-channel","04-equatorial-topology","05-warming-climate","06-fjords-lakes"};
    foreach (study : studies)
    {
        String book=source_book(study);
        String name=string::tformat("c3-support/build/%s.ipynb",study);
        save_text(name,canonical_saved(book));
        verify_inventory(study,book);
        require(canonical_saved(name)==read_text(name),"normalization changed a second time");
        io::printfn("PASS %s inventory and notebook",study);
    }
    return 0;
}
