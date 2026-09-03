#include<stdio.h>
#include<stdlib.h>

void merge(int a[], int low, int mid, int high)
{
	int i = low;
	int j = mid + 1;
	int k = 0;

	int *temp = (int *)malloc((high - low + 1) * sizeof(int));

	while (i <= mid && j <= high)
	{
		if (a[i] < a[j])
		{
			temp[k] = a[i];
			i++;
		}
		else
		{
			temp[k] = a[j];
			j++;
		}
		k++;
	}

	while (i <= mid)
	{
		temp[k] = a[i];
		i++;
		k++;
	}

	while (j <= high)
	{
		temp[k] = a[j];
		j++;
		k++;
	}

	for (i = low, k = 0; i <= high; i++, k++)
	{
		a[i] = temp[k];
	}

	free(temp);
}

void merge_sort(int a[], int low, int high)
{
	if (low < high)
	{
		int mid = (low + high) / 2;

		merge_sort(a, low, mid);
		merge_sort(a, mid + 1, high);

		merge(a, low, mid, high);
	}
}

void main()
{
	int n, i;
	int *a = (int *)malloc(n * sizeof(int));

	clrscr();

	printf("\n Enter Number Of Elements = ");
	scanf("%d", &n);

	for (i = 0; i < n; i++)
	{
		printf("\n Enter %d/%d Elements Of The Array = ", i+1,n);
		scanf("  %d", &a[i]);
	}

	printf("\n Array Before Sorting = ");

	for (i = 0; i < n; i++)
	{
		printf(" [%d] ", a[i]);
	}

	merge_sort(a, 0, n - 1);

	printf("\n\n Sorted Array = ");

	for (i = 0; i < n; i++)
	{
		printf(" [%d] ", a[i]);
	}

	free(a);

	getch();
}