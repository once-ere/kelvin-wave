# Hypothesis

If the solution satisfies all three linear equations, the errors left by approximating each derivative with two symmetric samples should fall by a factor approaching four when spacing halves. The leading derivative error is proportional to spacing squared by Taylor expansion. The Rust test checks each ratio between 3.99 and 4.01 at 128 and 256 samples per wavelength.
