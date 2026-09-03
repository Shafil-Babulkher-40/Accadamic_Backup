#include <stdio.h>
#include <stdlib.h>

int partition(int arr[], int low, int high)
{
	int key, i, j, temp;

	key = arr[low];
	i = low + 1;
	j = high;

	while (i <= j)
	{
		while (i <= high && arr[i] <= key)
		{
			i++;
		}

		while (arr[j] > key)
		{
			j--;
		}

		if (i < j)
		{
			temp = arr[i];
			arr[i] = arr[j];
			arr[j] = temp;
		}
	}

	arr[low] = arr[j];
	arr[j] = key;

	return j;
}

void quick_sort(int arr[], int low, int high)
{
	int j;

	if (low < high)
	{
		j = partition(arr, low, high);

		quick_sort(arr, low, j - 1);
		quick_sort(arr, j + 1, high);
	}
}

void main()
{
	int *arr;
	int n, i;

	clrscr();

	printf("\n Enter Number Of Elements = ");
	scanf("%d", &n);

	arr = (int *)malloc(n * sizeof(int));

	for (i = 0; i < n; i++)
	{
		printf("\n Enter %d/%d Elements = ", i+1,n);
		scanf("%d", &arr[i]);
	}

	printf("\n Before Sorting = ");

	for (i = 0; i < n; i++)
	{
		printf(" [%d] ", arr[i]);
	}

	quick_sort(arr, 0, n - 1);

	printf("\n\n After Sorting = ");

	for (i = 0; i < n; i++)
	{
		printf(" [%d] ", arr[i]);
	}

	free(arr);

	getch();
}