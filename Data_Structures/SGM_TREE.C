#include<stdio.h>
#include<stdlib.h>
#include<conio.h>

struct SegmentTree
{
	int *tree;
	int *arr;
	int n;
};

struct SegmentTree* createSegmentTree(int *inputArr, int n)
{
	int i;
	struct SegmentTree *st = (struct SegmentTree*)malloc(sizeof(struct SegmentTree));
	st->n = n;
	st->arr = (int*)malloc(sizeof(int) * n);
	st->tree = (int*)malloc(sizeof(int) * (4 * n));

	for (i = 0; i < n; i++)
	{
		st->arr[i] = inputArr[i];
	}

	printf("\n [SYSTEM] Segment Tree initialized with size N = %d.\n", n);
	return st;
}

void buildTree(struct SegmentTree *st, int node, int start, int end)
{
	int mid ;
	if (start == end)
	{
		st->tree[node] = st->arr[start];
		return;
	}

	mid = start + (end - start) / 2;
	buildTree(st, 2 * node + 1, start, mid);
	buildTree(st, 2 * node + 2, mid + 1, end);

	st->tree[node] = st->tree[2 * node + 1] + st->tree[2 * node + 2];
}

void updateValue(struct SegmentTree *st, int node, int start, int end, int idx, int val)
{
	int mid ;
	if (start == end)
	{
		st->arr[idx] = val;
		st->tree[node] = val;
		printf("  [UPDATE] Index %d updated to value [%d].\n", idx, val);
		return;
	}

	mid = start + (end - start) / 2;

	if (start <= idx && idx <= mid)
	{
		updateValue(st, 2 * node + 1, start, mid, idx, val);
	}
	else
	{
		updateValue(st, 2 * node + 2, mid + 1, end, idx, val);
	}

	st->tree[node] = st->tree[2 * node + 1] + st->tree[2 * node + 2];
}

int queryRange(struct SegmentTree *st, int node, int start, int end, int l, int r)
{
	int mid, leftSum, rightSum ;
	if (r < start || end < l)
	{
		return 0;
	}

	if (l <= start && end <= r)
	{
		return st->tree[node];
	}

	mid = start + (end - start) / 2;
	leftSum = queryRange(st, 2 * node + 1, start, mid, l, r);
	rightSum = queryRange(st, 2 * node + 2, mid + 1, end, l, r);

	return leftSum + rightSum;
}

void displayArray(struct SegmentTree *st)
{
	int i;
	printf("\n Base Array: ");
	for (i = 0; i < st->n; i++)
	{
		printf("[%d] ", st->arr[i]);
	}
	printf("\n");
}

void displayTreeNodes(struct SegmentTree *st, int node, int start, int end)
{
	if (start > end) return;

	printf("Range [%d-%d] : Sum = %d\n", start, end, st->tree[node]);

	if (start != end)
	{
		int mid = start + (end - start) / 2;
		displayTreeNodes(st, 2 * node + 1, start, mid);
		displayTreeNodes(st, 2 * node + 2, mid + 1, end);
	}
}

void displayFlatTree(struct SegmentTree *st)
{
	int i;
	printf("\n Segment Tree Array representation: ");
	for (i = 0; i < 4 * st->n; i++)
	{
		if (st->tree[i] != 0)
		{
			printf("[%d] ", st->tree[i]);
		}
	}
	printf("\n");
}

void freeSegmentTree(struct SegmentTree *st)
{
	if (st)
	{
		free(st->arr);
		free(st->tree);
		free(st);
	}
}

void main()
{
	struct SegmentTree *st = NULL;
	int choice, n, i;
	int *tempArr;

	clrscr();

	printf("==========================================\n");
	printf("     INTERACTIVE SEGMENT TREE MANAGER     \n");
	printf("==========================================\n");
	printf("Enter size of initial array: ");
	scanf("%d", &n);

	while (n <= 0)
	{
		printf("Invalid size! Enter N > 0: ");
		scanf("%d", &n);
	}

	tempArr = (int*)malloc(sizeof(int) * n);
	printf("Enter %d elements:\n", n);
	for (i = 0; i < n; i++)
	{
		printf("Element [%d]: ", i);
		scanf("%d", &tempArr[i]);
	}

	st = createSegmentTree(tempArr, n);
	buildTree(st, 0, 0, n - 1);
	free(tempArr);

	while (1)
	{
		printf("\n-----------------------------\n");
		printf("Select an Option:\n");
		printf("1. Update Value at Index\n");
		printf("2. Range Sum Query\n");
		printf("3. Display Tree Nodes\n");
		printf("4. Display Flat Tree Array\n");
		printf("5. Exit\n");
		printf("-----------------------------\n");
		printf("Choice: ");
		scanf("%d", &choice);

		switch (choice)
		{
			case 1:
			{
				int idx, val;
				printf("Enter index to update (0 to %d): ", st->n - 1);
				scanf("%d", &idx);
				if (idx < 0 || idx >= st->n)
				{
					printf(" Invalid index!\n");
					break;
				}
				printf("Enter new value: ");
				scanf("%d", &val);
				printf("\n --- UPDATE OPERATION ---\n");
				updateValue(st, 0, 0, st->n - 1, idx, val);
				break;
			}

			case 2:
			{
				int l, r, sum;
				printf("Enter left index (L): ");
				scanf("%d", &l);
				printf("Enter right index (R): ");
				scanf("%d", &r);

				if (l < 0 || r >= st->n || l > r)
				{
					printf(" Invalid range!\n");
					break;
				}

				printf("\n --- RANGE QUERY ---\n");
				sum = queryRange(st, 0, 0, st->n - 1, l, r);
				printf("  [QUERY] Sum of range [%d to %d] = %d\n", l, r, sum);
				break;
			}

			case 3:
			{
				displayArray(st);
				printf("\nSegment Tree Node Listing:\n");
				displayTreeNodes(st, 0, 0, st->n - 1);
				break;
			}

			case 4:
			{
				displayArray(st);
				displayFlatTree(st);
				break;
			}

			case 5:
			{
				printf("\nExiting application.\n");
				freeSegmentTree(st);
				exit(0);
			}

			default:
			{
				printf("Invalid choice! Please select between 1 and 5.\n");
				break;
			}
		}
	}
}