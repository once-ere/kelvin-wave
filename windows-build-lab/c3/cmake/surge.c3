module surge;
import std::io;

// A straight trend has zero second difference. An isolated positive spike
// contributes twice its height at the centre and a negative value on each side.
fn int main()
{
    int[9] gauge = { 10, 12, 14, 16, 33, 20, 22, 24, 26 };
    int largest = 0;
    int at = -1;
    int detections = 0;
    for (int i = 1; i < 8; i++)
    {
        int twice = 2 * gauge[i] - gauge[i-1] - gauge[i+1];
        if (twice > 10) detections++;
        if (twice > largest)
        {
            largest = twice;
            at = i;
        }
    }
    if (at != 4 || largest != 30 || detections != 1) return 1;
    gauge[at] -= largest / 2;
    for (int i = 0; i < 9; i++)
    {
        if (gauge[i] != 10 + 2*i) return 2;
    }
    io::printfn("surge: index %d, excess %d cm, repaired %d cm", at, largest/2, gauge[at]);
    return 0;
}
