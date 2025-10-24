// FP-Compara.cpp 
// Programa para mostrar erros devido a arredondamentos em FP
// Conversor FP:  https://www.h-schmidt.net/FloatConverter/IEEE754.html

#include <stdio.h>

#define EPSILON 0.00001   // Defina sua própria tolerancia
#define FLOAT_EQ(x,v) (((v - EPSILON) < x) && (x <( v + EPSILON)))

int main()
{
    float a, b, c;

    a = 1.345f;
    b = 1.123f;
    c = a + b;
    printf(" Resultado: \n  c= %f  ou..\n  c=%13.10f  \n \n", c, c);
   
    if (FLOAT_EQ(c, 2.468)) // Teste correto
  //  if (c == 2.468)            // Teste errado
        printf("Nros Iguais!.\n");
    else
        printf("Nros Diferentes! \n");

}

