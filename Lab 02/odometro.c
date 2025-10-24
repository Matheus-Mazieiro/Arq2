#include <stdio.h>
int main()
{
    float metros = 0;
    int iterations = 100000000;
    for (int i = 0; i < iterations; i++)
    {
        metros += 0.01;
    }
    printf("Esperado: %f km\n", 0.01 * iterations / 1000);
    printf("Got: %f km \n", metros / 1000);
}