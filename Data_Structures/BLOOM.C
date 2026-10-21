#include<stdio.h>
#include<conio.h>
#include<stdlib.h>

#define SIZE 10

int filter[SIZE] = {0};

int hash1(int key)
{
	return key % SIZE;
}

int hash2(int key)
{
	return (key / 3) % SIZE;
}

void allocate()
{
	int key, h1, h2;
	printf("\n Enter element to allocate: ");
	scanf("%d", &key);
	
	h1 = hash1(key);
	h2 = hash2(key);
	
	filter[h1]++;
	filter[h2]++;
	
	printf("\n Element %d allocated successfully.", key);
}

void deallocate()
{
	int key, h1, h2;
	printf("\n Enter element to deallocate: ");
	scanf("%d", &key);
	
	h1 = hash1(key);
	h2 = hash2(key);
	
	if(filter[h1] > 0 && filter[h2] > 0)
	{
		filter[h1]--;
		filter[h2]--;
		printf("\n Element %d deallocated successfully.", key);
	}
	else
	{
		printf("\n Element not found in the filter.");
	}
}

void main()
{
	int choice;

	clrscr();

	while(1)
	{
		printf("\n\n--- BLOOM FILTER MENU ---");
		printf("\n1. Allocation");
		printf("\n2. Deallocate");
		printf("\n3. Exit");
		printf("\nEnter your choice: ");
		scanf("%d", &choice);

		switch(choice)
		{
			case 1:
				allocate();
				break;

			case 2:
				deallocate();
				break;

			case 3:
				exit(0);

			default:
				printf("\n Invalid Choice! Please try again.");
		}
	}

	getch();
}