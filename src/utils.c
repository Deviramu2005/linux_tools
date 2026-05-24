#include<stdio.h>
#include<stdlib.h>
#include<dirent.h>
#include<string.h>
#include "../include/utils.h"

void listFiles()
{
    struct dirent *d;

    DIR *dir=opendir(".");

    if(dir==NULL)
    {
        printf("Cannot open directory\n");
        return;
    }

    while((d=readdir(dir))!=NULL)
    {
        printf("%s\n",d->d_name);
    }

    closedir(dir);
}

void displayFile(char *filename)
{
    char ch;

    FILE *fp=fopen(filename,"r");

    if(fp==NULL)
    {
        printf("File not found\n");
        return;
    }

    while((ch=fgetc(fp))!=EOF)
    {
        putchar(ch);
    }

    fclose(fp);
}

void copyFile(char *source,char *destination)
{
    FILE *fp1,*fp2;

    char ch;

    fp1=fopen(source,"r");

    if(fp1==NULL)
    {
        printf("Source file not found\n");
        return;
    }

    fp2=fopen(destination,"w");

    while((ch=fgetc(fp1))!=EOF)
    {
        fputc(ch,fp2);
    }

    fclose(fp1);
    fclose(fp2);

    printf("File copied successfully\n");
}
