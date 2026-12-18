module buoy;
import std::io;

// zlib receives the capacity through a pointer, then writes back how many
// bytes it used. Always reset that number before reusing the buffer.
extern fn int compress2(char* dst, uint* capacity, char* src, uint count, int level);
extern fn int uncompress(char* dst, uint* capacity, char* src, uint count);

fn int main()
{
    char[256] samples;
    char[512] packed;
    char[256] restored;
    for (int i = 0; i < 256; i++)
    {
        // A repeating triangular signal with period 32 samples.
        int phase = i % 32;
        samples[i] = (char)(phase <= 16 ? phase : 32 - phase);
    }
    uint used = 512;
    if (compress2(&packed[0], &used, &samples[0], 256, 6) != 0) return 1;
    if (used < 2 || used >= 256) return 2;
    uint count = 256;
    if (uncompress(&restored[0], &count, &packed[0], used) != 0 || count != 256) return 3;
    for (int i = 0; i < 256; i++)
    {
        if (samples[i] != restored[i]) return 4;
    }
    // Damage the last checksum byte. zlib must return Z_DATA_ERROR (-3).
    packed[used-1] ^= 1;
    count = 256;
    if (uncompress(&restored[0], &count, &packed[0], used) != -3) return 5;
    io::printfn("buoy: 256 to %d bytes, restored 256, bad checksum rejected", used);
    return 0;
}
