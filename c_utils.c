#include <stdio.h>

void c_init_(double* a, double a0, int n);
void c_print_(double* a, int n);
void multiply(double* a, double a0, int n);

void c_init_(double* a, double a0, int n)
{
    printf("%.e\n", a0);
    for (int i = 0; i < n; i++) {
        a[i] = a0;
    }

    multiply(a, a0, n);
}

void c_print_(double* a, int n)
{
    for (int i = 0; i < n; i++) {
        printf("a[%3d] = %.8e\n", i, a[i]);
    }
}
