#include<stdio.h>
#include<conio.h>

struct node
{
	int row;
	int col;
	int data;
	struct node *next;
};

void insert(struct node **head, int val, int i, int j)
{
	struct node *curr, *new_node ;

	new_node = (struct node *)malloc(sizeof(struct node)) ;

	new_node -> data = val ;
	new_node -> col = i;
	new_node -> row = j;

	curr = *head ;

	if(curr == NULL)
	{
		*head = new_node ;
		new_node -> next = NULL ;
	}
	else
	{
		while(curr -> next != NULL)
		{
			curr = curr -> next ;
		}

		curr -> next = new_node ;
		new_node -> next = NULL ;
	}
}

void display(struct node **head)
{
	struct node *curr;

	curr = *head;

	if(curr == NULL)
	{
		printf("\n No Element");
	}
	else
	{
		printf("\n row\tcol\tval");

		while(curr != NULL)
		{
			printf("\n [%d]\t[%d]\t[%d]", curr -> row, curr -> col, curr -> data);
			curr = curr -> next ;
		}
	}
}

void main()
{
	struct node *head;
	int spr_mat[3][3] = {{0,0,1},{0,2,0},{3,0,0}};
	int i, j;

	clrscr();

	head = NULL ;

   /*	printf("\n Enter Matrix Elements :\n");

	for(i = 0; i < 3; i++)
	{
		for(j = 0; j < 3; j++)
		{
			printf(" spr_mat[%d][%d] = ", i, j);
			scanf("%d",&spr_mat[i][j]);
		}
	}
 */
	printf("\n Normal Matrix :\n");

	for(i = 0; i < 3; i++)
	{
		for(j = 0; j < 3; j++)
		{
			printf(" [%d] ", spr_mat[i][j]);
		}
		printf("\n");
	}

	for(i = 0; i < 3; i++)
	{
		for(j = 0; j < 3; j++)
		{
			if(spr_mat[i][j] != 0)
			{
				insert(&head, spr_mat[i][j], i, j);
			}
		}
	}

	printf("\n Sparse Matrix: \n");
	display(&head);

	getch();
}