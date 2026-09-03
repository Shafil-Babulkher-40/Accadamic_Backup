#include<stdio.h>
#include<conio.h>
#define si 5
int ar[si];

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

void lean(int n)
{
	int i, r = 0;
	for(i = 0; i < si; i++)
	{
		if(ar[i] == n)
		{
			printf("\n %d is Found On Index %d ", n, i);
			r = 1;
			break;
		}
	}
	if(r == 0)
	{
		printf("\n Number %d Is Not Found ", n);
	}
}
void bin(int n)
{
	int md, mi, mx, f = 0;
	mi = 0;
	mx = si - 1;
	while(mi <= mx)
	{
		md = (mi + mx) / 2;
		if(ar[md] == n)
		{
			printf("\n %d is Found On Index %d ", n, md);
			f = 1;
			break;
		}
		else
		{
			if(ar[md] > n)
			{
				mx = md - 1;
			}
			else
			{
				mi = md + 1;
			}
		}
	}
	if(f == 0)
	{
		printf("\n Number %d Is Not Found ", n);
	}
}
void main()
{
	int ch, i;
	clrscr();

	for(i = 0; i < si; i++)
	{
		printf("\n Enter Array Element In Index %d : ",i);
		scanf("%d",&ar[i]);
	}

	printf("\n Enter A Number You Want To Search = ");
	scanf("%d", &i);

	printf("\n Search Operation .... \n 1.Leanear Seacrh \n 2.Binary Search \n\n Select Search Options = ");
	scanf("%d",&ch);
	switch(ch)
	{
		case 1:
			lean(i);
			break;
		case 2:
			quick_sort(ar, 0, si - 1);

			bin(i);
			break;
		default:
			printf("\n Invalid Choice");
	}
	getch();
}