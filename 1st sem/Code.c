#include <stdio.h>

int main(void) {
    int a, b, c;

    printf("First No: ");
    if (scanf("%d", &a) != 1) {
        fprintf(stderr, "Invalid first number.\n");
        return 1;
    }

    printf("Second No: ");
    if (scanf("%d", &b) != 1) {
        fprintf(stderr, "Invalid second number.\n");
        return 1;
    }

    printf("Third No: ");
    if (scanf("%d", &c) != 1) {
        fprintf(stderr, "Invalid third number.\n");
        return 1;
    }

    if (c > b && b > a) {
        printf("TRUE\n");
    } else {
        printf("FALSE\n");
    }

    return 0;
}
