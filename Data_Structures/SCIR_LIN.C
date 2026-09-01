#include<stdio.h>
#include<conio.h>

struct node
{
	int data;
	struct node *next;
};

void insert_scll(struct node **head, int val)
{
	struct node *new_node, *curr, *pre;

	new_node = (struct node *)malloc(sizeof(struct node *));
	new_node->data = val;

	curr = *head;
	pre = NULL;

	while(curr->data < val)
	{
		pre = curr;
		curr = curr -> next ;

		if(curr -> next == *head)
		{
			break;
		}
	}

	if(curr == NULL)
	{
		*head = new_node ;
		new_node -> next = new_node;
	}
	else
	{
		if(pre == NULL)
		{
			while(curr -> next !=  *head)
			{
				curr = curr -> next ;
			}

			curr -> next = new_node;
			new_node -> next = *head;
			*head = new_node;
		}
		else
		{
			pre -> next = new_node;
			new_node -> next = curr ;
		}
	}
}

void delete_scll(struct node **head, int val)
{
	struct node *curr, *pre;

	curr = *head;
	pre = NULL;

	while(curr -> data != val || curr -> next != *head)
	{
		pre = curr ;
		curr = curr -> next ;
	}

	if(curr == NULL)
	{
		printf("\n List is empty");
		return;
	}
	else
	{
		if(pre == NULL)
		{
			while(pre -> next != *head)
			{
				pre = pre -> next ;
			}

			pre -> next = curr -> next ;
			*head = curr -> next;
			free(curr);
		}
		else
		{
			pre -> next = curr -> next ;
			free(curr);
		}
	}
}
void display(struct node **head)
{
	struct node *curr;

	curr = *head;

	printf("\n");

	if(curr == NULL)
	{
		printf(" List Is Empty");
	}
	else
	{
		while(curr -> next != *head)
		{
			printf("\t %d", curr->data);
			curr = curr->next;
		}
		printf("\t %d", curr->data);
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

				insert_scll(&head, val);
				break;
			}

			case 2:
			{
				printf("\n\n Enter an Element to remove = ");
				scanf("%d", &val);

				delete_scll(&head, val);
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