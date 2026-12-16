#include <stdio.h>
 int main (){
int a,b,c;

printf("First No ");
scanf("%d",&a);

printf("Second No");
scanf("%d",&b);

printf("Third No");
scanf("%d",&c);

 if (c > b && b > a)
        printf("TRUE");
    else
        printf("FALSE");
    return 0;
}
