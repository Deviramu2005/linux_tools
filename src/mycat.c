#include<stdio.h>
#include "../include/utils.h"

int main(int argc,char *argv[])
{
    if(argc!=2)
    {
        printf("Usage: ./mycat filename\n");
        return 1;
    }

    displayFile(argv[1]);

    return 0;
}
