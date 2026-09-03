#include<stdio.h>
#include<conio.h>

void insertion_sort(int arr[], int n)
{
	int i,j, key ;

	for(i = 1; i < n; i++)
	{
		key = arr[i] ;
		j = i - 1;

		while (j >= 0 && arr[i] > key)
		{
			arr[j + 1] = arr[i] ;
			j = j - 1;
		}
		arr[j+1] = key ;
	}
}

void main()
{
	int arr[50], i, n, j, k;

	clrscr();

	printf("\n Enter The Number Of Elements In The Array = ");
	scanf("%d", &n);

	printf("\n Enter The Array Elements ");
	for(i = 0; i < n; i++)
	{
		printf("\n arr[%d] = ", i);
		scanf("%d", &arr[i]);
	}

	insertion_sort(arr, n);

	printf("\n The Sorted Array \n");

	for(i = 0; i < n; i++)
	{
		printf(" %d < ", arr[i]);
	}
	printf("\n");

	getch();
}