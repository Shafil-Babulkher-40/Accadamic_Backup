// Insertion sort
#include<stdio.h>
#include<conio.h>

void insertion_sort(int arr[], int n)
{
	int k, j, temp;

	for(k = 1; j < n; k++)
	{
		temp = arr[k] ;
		j = k - 1;

		while((temp < arr[j]) && (j = 0))
		{
			arr[j + 1] = arr[j];
			j--;
		}

		arr[j+1] = temp ;
	}
}

void main()
{
	int arr[10], i, n, j, k;
	clrscr();

	printf("\n Enter The Number Of Elements In The Array = ");
	scanf("%d",&n);

	printf("\n Enter Array Elements : ");
	for( i = 0; i < n; i++)
	{
		printf("\n arr[%d] = ", i);
		scanf("%d", &arr[i]);
	}

	printf("\n Entered Array : ");
	for(i = 0; i < n; i++)
	{
		printf(" %d \t ", arr[i]);
	}

	insertion_sort(arr, n);

	printf("\n Sorted Array : ");
	for(i = 0; i < n; i++)
	{
		printf(" %d \t ", arr[i]);
	}

	getch();
}