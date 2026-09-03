#include<stdio.h>
#include<conio.h>

#define MAX 100

int getMax(int a[], int n)
{
	int max = a[0];
	int i ;

	for (i = 1; i < n; i++)
	{
		if (a[i] > max)
		{
			max = a[i];
		}
	}

	return max;
}

void counting_sort(int a[], int n, int place)
{
	int output[MAX];
	int count[10] = {0};
	int i;

	for (i = 0; i < n; i++)
	{
		int digit = (a[i] / place) % 10;
		count[digit]++;
	}

	for (i = 1; i < 10; i++)
	{
		count[i] = count[i] + count[i - 1];
	}

	for (i = n - 1; i >= 0; i--)
	{
		int digit = (a[i] / place) % 10;

		output[count[digit] - 1] = a[i];
		count[digit]--;
	}

	for (i = 0; i < n; i++)
	{
		a[i] = output[i];
	}
}

void radix_sort(int a[], int n)
{
	int max = getMax(a, n);
	int place ;

	for (place = 1; max / place > 0; place *= 10)
	{
		counting_sort(a, n, place);
	}
}

void main()
{
	int n, i;
	int a[MAX];

	clrscr() ;

	printf("\n Enter Number Of Elements = ");
	scanf("%d", &n);

	for (i = 0; i < n; i++)
	{
		printf("\n Enter %d/%d Elements = ", i + 1, n);
		scanf("%d", &a[i]);
	}

	printf("\n Before Sorting : ");

	for (i = 0; i < n; i++)
	{
		printf(" [%d] ", a[i]);
	}

	radix_sort(a, n);

	printf("\n\n After Radix Sort : ");

	for (i = 0; i < n; i++)
	{
		printf(" [%d] ", a[i]);
	}

	getch();
}