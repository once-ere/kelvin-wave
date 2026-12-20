module kelvin;
import std::math, std::io;
// The lesson projects link this same library with their physical models.
// Its standalone test checks all files and exports normalized notebooks.
fn int main(String[] args)
{
    // Print the digest of a Jupyter save without rewriting it. The verifier
    // compares this to the digest published before the student opened Lab.
    if (args.len==3 && args[1]=="--saved-digest")
    {
        io::printn(digest((char[])canonical_saved(args[2])));
        return 0;
    }
    require(args.len==1,"expected --saved-digest FILE or no arguments");
    String[6] studies={"01-shallow-water","02-baroclinic-ocean","03-rotating-channel","04-equatorial-topology","05-warming-climate","06-fjords-lakes"};
    foreach (study : studies)
    {
        String book=source_book(study);
        String name=string::tformat("support/c3/build/%s.ipynb",study);
        save_text(name,canonical_saved(book));
        verify_inventory(study.tconcat("/rust"),book);
        require(canonical_saved(name)==read_text(name),"normalization changed a second time");
        io::printfn("PASS %s inventory and notebook",study);
    }
    return 0;
}
