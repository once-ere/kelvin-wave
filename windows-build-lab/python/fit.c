/* This small Microsoft C library is the native part of the Python example.
   Fit y = intercept + slope * t using ordinary least squares. Both arrays and
   the two result slots belong to the caller. Never free Python's memory. */
#include <math.h>
#include <stddef.h>
#include <string.h>

__declspec(dllexport) int fit(const double *t, const double *y,
                              size_t n, double *result) {
    if (!t || !y || !result || n < 2) return 1;
    double mt = 0.0, my = 0.0;
    for (size_t i = 0; i < n; ++i) {
        if (!isfinite(t[i]) || !isfinite(y[i])) return 2;
        mt += t[i] / (double)n;
        my += y[i] / (double)n;
    }
    /* Subtract the means before multiplying to avoid subtracting two
       large, nearly equal sums in the slope formula. */
    double xx = 0.0, xy = 0.0;
    for (size_t i = 0; i < n; ++i) {
        xx += (t[i] - mt) * (t[i] - mt);
        xy += (t[i] - mt) * (y[i] - my);
    }
    if (xx == 0.0) return 3;
    double slope = xy / xx;
    double answer[2] = { my - slope * mt, slope };
    if (!isfinite(answer[0]) || !isfinite(slope) || !isfinite(xx)) return 4;
    memcpy(result, answer, sizeof answer);
    return 0;
}
