#include <stdio.h>
#include <conio.h>

#define max 50

void main()
{
	int pop(int *, char []);
	void push(int *, char [], char);
	void InfixToPrefix(char [], int *);
	int priority(char);
	void str_reverse(char []);

	char s[max];
	int top;
	clrscr();

	top = -1;

	printf("\n Enter Your Infix Expression (it should be ending with '#')=");
	scanf("%s", s);

	printf("Your PreFix Expression is = ");
	InfixToPrefix(s, &top);

	getch();
}

void push(int *t, char s[], char ch)
{
	if(*t < (max - 1))
	{
		*t = *t + 1;
		s[*t] = ch;
	}
	else
	{
		printf("\n Stack is over flow \n");
	}
}

int pop(int *t, char s[])
{
	 if(*t == -1)
	 {
		return 0;
	 }
	 else
	 {
		int rmele;
		rmele = s[*t];
		*t = *t - 1;
		return(rmele);
	 }
}

void str_reverse(char str[])
{
	int length = 0;
	int i, j;
	char temp;

	while (str[length] != '#' && str[length] != '\0')
	{
		length++;
	}

	for (i = 0, j = length - 1; i < j; i++, j--)
	{
		temp = str[i];
		str[i] = str[j];
		str[j] = temp;
	}

	for (i = 0; i < length; i++)
	{
		if (str[i] == '(')
		{
			str[i] = ')';
		}
		else if (str[i] == ')')
		{
			str[i] = '(';
		}
	}
}

void InfixToPrefix(char s[], int *top)
{
	int i = 0;
	char ch, popch;
	char stack[max];
	char prefix_result[max];
	int res_idx = 0;
	int result_length = 0;

	str_reverse(s);

	ch = s[i];

	while(ch != '#')
	{
		if(ch == '+' || ch == '-' || ch == '*' || ch == '/')
		{
			if(*top == -1)
			{
				push(top, stack, ch);
			}
			else
			{
				while(*top != -1 && priority(stack[*top]) >= priority(ch))
				{
					popch = pop(top, stack);
					prefix_result[res_idx++] = popch;
				}
				push(top, stack, ch);
			}
		}
		else if(ch == '(')
		{
			push(top, stack, ch);
		}
		else if(ch == ')')
		{
			char popele;

			popele = pop(top, stack);

			while(popele != '(' && *top >= -1)
			{
				prefix_result[res_idx++] = popele;
				popele = pop(top, stack);
			}
		}
		else
		{
			prefix_result[res_idx++] = ch;
		}

		i = i + 1;
		ch = s[i];
	}

	while(*top != -1)
	{
		prefix_result[res_idx++] = pop(top, stack);
	}

	prefix_result[res_idx] = '\0';

	while (prefix_result[result_length] != '\0')
	{
		result_length++;
	}

	for (i = result_length - 1; i >= 0; i--)
	{
		printf("%c", prefix_result[i]);
	}
}

int priority(char ch)
{
	if(ch == '/' || ch == '*')
	{
		return 2;
	}
	else if(ch == '+' || ch == '-')
	{
		return 1;
	}
	else
	{
		return 0;
	}
}