#include<stdio.h>
#include<conio.h>

int pri(char c)
{
	if(c=='(' || c==')')
	{
		return 4;
	}
	else if(c=='*' || c=='/')
	{
		return 3;
	}
	else if(c=='+' || c=='-')
	{
		return 2;
	}
	return 1;
}

void push(char st[],int *tp,char ch)
{
       if(ch=='(' || ch==')' || st[*tp]=='(' || st[*tp]==')')
       {
		*tp=*tp+1;
	       st[*tp]=ch;
       }
       else
       {
	   if(*tp==-1)
	   {
		 *tp=0;
		st[*tp]=ch;
	   }
	   else if(pri(st[*tp]) >= pri(ch))
	   {
		    printf("%c",st[*tp]);
		    st[*tp]=ch;
	   }
	   else
	   {
		   *tp=*tp+1;
		    st[*tp]=ch;
	   }
       }
}
void pop(int *t)
{
	*t=*t-1;
}

void main()
{
	int i=0;
	int *top;
	char sr[24],st[5],ch;
	clrscr();
	*top=-1;
	printf("\n Enter Infix Expression (End With #) = ");
	scanf("%s",sr);
	ch=sr[i];
	printf("\n Prefix Expression = ");

	while(ch !='#')
	{
		if(ch=='+' || ch=='-' || ch=='*' || ch=='-' || ch=='(' || ch==')')
		{
			push(st,top,ch);
		}
		else
		{

			printf("%c",ch);
		}
		i++;
		ch=sr[i];
	}
	while(*top != -1)
	{
		if(st[*top] == '(' || st[*top]==')')
		{
			pop(top);
		}
		else
		{
			printf("%c",st[*top]);
			pop(top);
		}
	}
	getch();
}