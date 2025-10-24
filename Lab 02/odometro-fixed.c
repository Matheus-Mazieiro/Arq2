#include <stdio.h>
int main()
{
    double metros = 0; // Alteração de float para double
    int iterations = 100000000;
    for (int i = 0; i < iterations; i++)
    {
        metros += 0.01;
    }
    printf("Esperado: %.2f km\n", 0.01 * iterations / 1000);
    printf("Got: %.2f km \n", metros / 1000);
}