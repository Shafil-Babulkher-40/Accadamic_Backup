#include <stdio.h>
#include <conio.h>

struct node
{
	struct node *prev;
	int data;
	struct node *next;
};

void insert_dcll(struct node **head, int val)
{
	struct node *new_node, *curr, *pre ;

	new_node = (struct node *)malloc(sizeof(struct node));
	curr = *head;
	pre = NULL;
	new_node -> data = val;

	if (curr == NULL)
	{
		*head = new_node ;
		new_node -> next = new_node ;
		new_node -> prev = new_node ;

		printf("\n New Node Inserted ");
	}
	else
	{
		while(curr -> data < val)
		{
			pre = curr ;
			curr = curr -> next ;
			if(curr == *head)
			{
				break;
			}
		}

		if(pre == NULL)
		{
			pre = curr -> prev ;
			pre -> next = new_node ;
			new_node -> next = curr ;
			curr -> prev = new_node ;
			new_node -> prev = pre ;
			*head = new_node ;

			printf("\n New Node Inserted ");
		}
		else
		{
			pre -> next = new_node ;
			new_node -> next = curr ;
			curr -> prev = new_node ;
			new_node -> prev = pre ;

			printf("\n New Node Inserted ");
		}
	}
}

void delete_dcll(struct node **head, int val)
{
	int found = 1;
	struct node *curr, *pre ;

	curr = *head;
	pre = NULL ;

	if(curr == NULL)
	{
		printf("\n List Empty");
	}
	else
	{
		while(curr -> data != val)
		{
			pre = curr ;
			curr = curr -> next ;

			if(curr == *head)
			{
				found = 0;
				printf("\n Element Not Found");
				break;
			}
		}

		if(found)
		{
			if(pre == NULL)
			{
				if(curr -> next == curr -> prev)
				{
					*head = NULL ;
					free(curr);

					printf("\n Node %d Deleted ", val);
				}
				else
				{
					pre = curr -> prev ;

					pre -> next = curr -> next ;
					curr -> next -> prev = pre ;
					*head = curr -> next ;
					free(curr);

					printf("\n Node %d Deleted ", val);
				}
			}
			else
			{
				pre -> next = curr -> next;
				curr -> next -> prev = pre ;
				free(curr);

				printf("\n Node %d Deleted ", val);
			}
		}
	}
}

void display_dcll(struct node **head)
{
	struct node *curr ;
	curr = *head;

	if(curr == NULL)
	{
		printf(" List Empty ..........");
	}
	else
	{
		printf("\n Forward Traversal:");
		while(curr -> next != *head)
		{
			printf("\t %d", curr -> data);
			curr = curr -> next ;
		}
		printf("\t %d", curr -> data);
		printf("\t End Of List ......");
	}
}

void main()
{
	struct node *head;
	int choice, val;
	clrscr();

	head = NULL;

	while(1)
	{
		printf("\n\n ***** MAIN MENU *****");
		printf("\n 1: Insert ");
		printf("\n 2: Delete ");
		printf("\n 3: Display ");
		printf("\n 4: Exit ");
		printf("\n *********************");

		printf("\n\n Enter an Operation to perform = ");
		scanf("%d", &choice);

		switch(choice)
		{
			case 1:
			{
				printf("\n\n Enter an Element = ");
				scanf("%d", &val);

				insert_dcll(&head, val);
				break;
			}

			case 2:
			{
				printf("\n\n Enter an Element to remove = ");
				scanf("%d", &val);

				delete_dcll(&head, val);
				break;
			}

			case 3:
			{
				display_dcll(&head);
				break;
			}

			case 4:
			{
				exit(0);
			}

			default:
			{
				printf("\n\n Invalid Choice");
				break;
			}
		}
	}
}