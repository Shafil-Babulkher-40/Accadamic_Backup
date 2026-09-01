#include<stdio.h>
#include<conio.h>

struct node
{
	int data;
	struct node *next;
};

void insert_sll(struct node **head, int val)
{
	struct node *new_node, *curr, *pre;

	new_node = (struct node *)malloc(sizeof(struct node *));
	new_node->data = val;
	new_node->next = NULL;

	curr = *head;
	pre = NULL;

	/* Insert in empty list */
	if(curr == NULL)
	{
		*head = new_node;
		printf("\n Element inserted (first element)");
	}
	else
	{
		/* Insert before first node */
		if(val <= curr->data)
		{
			new_node->next = curr;
			*head = new_node;
			printf("\n Element inserted (insert at beg)");
		}
		else
		{
			/* Find correct position */
			while(curr != NULL && curr->data < val)
			{
				pre = curr;
				curr = curr->next;
			}

			new_node->next = curr;
			pre->next = new_node;

			printf("\n Element inserted (in sorted order)");
		}
	}
}

void delete_sll(struct node **head, int val)
{
	struct node *curr, *pre;

	curr = *head;
	pre = NULL;

	/* Error 5: Check empty list */
	if(curr == NULL)
	{
		printf("\n List is empty");
		return;
	}

	/* Error 6 and 7: Search for element safely */
	while(curr != NULL && curr->data != val)
	{
		pre = curr;
		curr = curr->next;
	}

	/* Element not found */
	if(curr == NULL)
	{
		printf("\n Element not found");
		return;
	}

	/* Error 6: Delete first node */
	if(pre == NULL)
	{
		*head = curr->next;
	}
	else
	{
		pre->next = curr->next;
	}

	free(curr);

	printf("\n Element deleted");
}

void display(struct node **head)
{
	struct node *curr;

	curr = *head;

	printf("\n");

	while(curr != NULL)
	{
		printf("\t %d", curr->data);
		curr = curr->next;
	}

	printf("\n\n the end..");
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

				insert_sll(&head, val);
				break;
			}

			case 2:
			{
				printf("\n\n Enter an Element to remove = ");
				scanf("%d", &val);

				delete_sll(&head, val);
				break;
			}

			case 3:
			{
				display(&head);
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

