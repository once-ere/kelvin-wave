module packet;
import std::io;

// The zlib header uses a 32-bit unsigned long on Windows x64. In C3 this
// is uint. A pointer, by contrast, is 64 bits on this target.
extern fn uint crc32(uint previous, char* bytes, uint count);

fn int main()
{
    // The ASCII bytes for 123456789 are a standard check for this CRC.
    char[9] data = { '1', '2', '3', '4', '5', '6', '7', '8', '9' };
    uint whole = crc32(0, &data[0], 9);
    uint part = crc32(0, &data[0], 4);
    uint joined = crc32(part, &data[4], 5);
    if (whole != 0xcbf43926 || whole != joined) return 1;

    // Flip each bit in turn, then undo it. Every trial starts with the
    // original message so a failure is attributable to a single bit.
    int detected = 0;
    for (int bit = 0; bit < 72; bit++)
    {
        char mask = (char)(1 << (bit % 8));
        data[bit / 8] ^= mask;
        if (crc32(0, &data[0], 9) != whole) detected++;
        data[bit / 8] ^= mask;
    }
    if (detected != 72) return 2;
    io::printfn("packet: CRC %x, detected %d of 72 single-bit changes", whole, detected);
    return 0;
}
