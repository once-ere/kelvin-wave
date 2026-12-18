module lag;
import std::io;

// Compare only the six samples that both gauges have at every trial delay.
// A smaller sum of squared differences is a better match.
fn int main()
{
    int[6] first = { 1, 3, 7, 4, 2, 1 };
    int[10] second = { 0, 0, 1, 3, 6, 4, 2, 1, 0, 0 };
    int best = -1;
    int minimum = 1000000;
    for (int delay = 0; delay <= 4; delay++)
    {
        int cost = 0;
        for (int i = 0; i < 6; i++)
        {
            int difference = first[i] - second[i + delay];
            cost += difference * difference;
        }
        if (cost < minimum)
        {
            best = delay;
            minimum = cost;
        }
    }
    // Each sample is five seconds apart. The distance is 80 metres.
    if (best != 2 || minimum != 1) return 1;
    io::printfn("lag: %d samples, error %d, speed %d m/s", best, minimum, 80 / (5 * best));
    return 0;
}
