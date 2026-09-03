#include <stdio.h>
#include <stdlib.h>

void heapify(int a[], int n, int i)
{
	int largest, left, right, temp;

	largest = i;
	left = 2 * i + 1;
	right = 2 * i + 2;

	if (left < n && a[left] > a[largest])
	{
		largest = left;
	}

	if (right < n && a[right] > a[largest])
	{
		largest = right;
	}

	if (largest != i)
	{
		temp = a[i];
		a[i] = a[largest];
		a[largest] = temp;

		heapify(a, n, largest);
	}
}

void heapSort(int a[], int n)
{
	int i, temp;
	for (i = n / 2 - 1; i >= 0; i--)
	{
		heapify(a, n, i);
	}
	for (i = n - 1; i > 0; i--)
	{
		temp = a[0];
		a[0] = a[i];
		a[i] = temp;

		heapify(a, i, 0);
	}
}

void display(int a[], int n)
{
	int i;

	for (i = 0; i < n; i++)
	{
		printf(" [%d] ", a[i]);
	}
}

void  main()
{
	int *a, n, i;
	clrscr();

	printf("\n Enter Number Of Elements = ");
	scanf("%d", &n);

	a = (int *)malloc(n * sizeof(int));

	for (i = 0; i < n; i++)
	{
		printf("\n Enter %d/%d Elements = ", i + 1, n);
		scanf("%d", &a[i]);
	}

	printf("\n Before Heap Sort = ");
	display(a, n);
	heapSort(a, n);

	printf("\n\n After Heap Sort = ");
	display(a, n);
	free(a);

	getch();
}