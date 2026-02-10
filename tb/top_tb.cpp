#include <cstdio>
#include <cstdlib>
#include <vector>

extern "C" void top(const int *a, const int *b, int *c, int n);

int main() {
    const int n = 16;
    std::vector<int> a(n);
    std::vector<int> b(n);
    std::vector<int> c(n, 0);

    for (int i = 0; i < n; ++i) {
        a[i] = i;
        b[i] = n - i;
    }

    top(a.data(), b.data(), c.data(), n);

    for (int i = 0; i < n; ++i) {
        int expected = a[i] + b[i];
        if (c[i] != expected) {
            std::printf("Mismatch at %d: got %d, expected %d\n", i, c[i], expected);
            return 1;
        }
    }

    std::printf("PASS\n");
    return 0;
}
