"""Use only Python's standard library. Run after building fit.dll."""
import ctypes as ct
import math
from pathlib import Path
import statistics
import sys
import unittest


# Load the exact file we built. Double precision arrays must stay alive
# throughout the call. size_t is the C type for a count in memory.
HERE = Path(__file__).resolve().parent
native = ct.CDLL(str(HERE.parent / "build" / "python" / "fit.dll"))
pointer = ct.POINTER(ct.c_double)
native.fit.argtypes = (pointer, pointer, ct.c_size_t, pointer)
native.fit.restype = ct.c_int


def fit(times, levels):
    """Return the intercept in cm and slope in cm per minute."""
    if len(times) != len(levels):
        raise ValueError("one level per time is required")
    array = ct.c_double * len(times)
    result = (ct.c_double * 2)()
    code = native.fit(array(*times), array(*levels), len(times), result)
    if code:
        raise ValueError(f"fit rejected the data with code {code}")
    return tuple(result)


class FitTests(unittest.TestCase):
    def test_exact_line(self):
        self.assertEqual(fit([0, 1, 2, 3], [2, 5, 8, 11]), (2.0, 3.0))

    def test_noisy_gauge(self):
        t = [0, 1, 3, 4, 7]
        y = [2, 6, 10, 14, 23]
        intercept, slope = fit(t, y)
        reference = statistics.linear_regression(t, y)
        self.assertAlmostEqual(intercept, reference.intercept, places=12)
        self.assertAlmostEqual(slope, reference.slope, places=12)
        print(f"fit: intercept {intercept:.6f} cm, slope {slope:.6f} cm/min")

    def test_invalid_data(self):
        for times, levels in [([0], [1]), ([0, 1], [2]), ([1, 1], [1, 2]),
                              ([0, 1], [math.nan, 3])]:
            with self.subTest(times=times, levels=levels):
                with self.assertRaises(ValueError):
                    fit(times, levels)


def show_runtime():
    """Ask Windows which Visual C++ runtime this process already loaded."""
    kernel = ct.WinDLL("kernel32", use_last_error=True)
    kernel.GetModuleHandleW.argtypes = [ct.c_wchar_p]
    kernel.GetModuleHandleW.restype = ct.c_void_p
    kernel.GetModuleFileNameW.argtypes = [ct.c_void_p, ct.c_wchar_p, ct.c_uint]
    kernel.GetModuleFileNameW.restype = ct.c_uint
    handle = kernel.GetModuleHandleW("vcruntime140.dll")
    if not handle:
        raise ct.WinError(ct.get_last_error())
    path = ct.create_unicode_buffer(32768)
    length = kernel.GetModuleFileNameW(handle, path, len(path))
    if not 0 < length < len(path):
        raise ct.WinError(ct.get_last_error())
    print("Loaded runtime:", path.value)


if __name__ == "__main__":
    show_runtime()
    print("Interpreter:", sys.version.splitlines()[0])
    unittest.main(verbosity=2)
