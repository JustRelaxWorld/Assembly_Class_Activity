#include <stdio.h>
//169649 KIMATHI AUSTIN MUTHOMI

// Declaration of the assembly function
extern int factorial(int n);

int main() {
    int n;
    printf("Enter a number: ");
    scanf("%d", &n);
    int result = factorial(n);
    printf("Factorial of %d = %d\n", n, result);
    return 0;
}
