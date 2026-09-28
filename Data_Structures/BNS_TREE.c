#include<stdio.h>
#include<conio.h>

struct node
{
	struct node *left ;
	int data ;
	struct node *right ;
};

void insert(struct node **root, int val)
{
	struct node *new_node, *curr, *pre ;

	new_node = (struct node *)malloc(sizeof(struct node));

	curr = *root;
	pre = NULL ;

	new_node -> right = NULL ;
	new_node -> left = NULL ;
	new_node -> data = val ;

	if(curr == NULL)
	{
		*root = new_node ;
		printf("\n Root Node Inserted ");
	}
	else
	{
		while(curr != NULL)
		{
			pre = curr ;

			if(val <= curr -> data)
			{
				curr = curr -> left ;
			}
			else
			{
				curr = curr -> right ;
			}
		}

		if(val <= pre -> data)
		{
			pre -> left = new_node ;
			printf("\n New Node Inserted In Left Side Of %d", pre -> data );
		}
		else
		{
			pre -> right = new_node ;
			printf("\n New Node Inserted In Right Side Of %d", pre -> data );
		}
	}
}

void search(struct node **root, int val)
{
	struct node *curr ;
	int found ;

	curr = *root;

	if(curr == NULL )
	{
		printf("\n Tree Is Empty");
	}
	else
	{
		while(curr != NULL)
		{
			if(val == curr -> data)
			{
				found = 1;
				break ;
			}
			else if(val < curr -> data)
			{
				curr = curr -> left ;
			}
			else
			{
				curr = curr -> right ;
			}
		}

		if(found > 0)
		{
			printf("\n %d Element Found In The Tree", val);
		}
		else
		{
			printf("\n %d Element Not Found In The Tree", val);
		}
	}
}

void in_order_traverse(struct node **root)
{
	struct node *curr ;

	curr = *root;

	if(curr != NULL)
	{
		in_order_traverse(&curr->left);
		printf("\t [%d]", curr->data);
		in_order_traverse(&curr->right);
	}
}

void pre_order_traverse(struct node **root)
{
	struct node *curr ;

	curr = *root;

	if(curr != NULL)
	{
		printf("\t [%d]", curr->data);
		pre_order_traverse(&curr->left);
		pre_order_traverse(&curr->right);
	}
}

void post_order_traverse(struct node **root)
{
	struct node *curr ;

	curr = *root;

	if(curr != NULL)
	{
		post_order_traverse(&curr->left);
		post_order_traverse(&curr->right);
		printf("\t [%d]", curr->data);
	}
}

void main()
{
	int choice, val;
	struct node *root;
	root = NULL ;

	clrscr();

	while(1)
	{
		printf("\n\n ---------- Tree Menu ---------- ");
		printf("\n -- 1. Insert ");
		printf("\n -- 2. Search ");
		printf("\n -- 3. InOrder Traverse ");
		printf("\n -- 4. PreOrder Traverse ");
		printf("\n -- 5. PostOrder Traverse ");
		printf("\n -- 6. Exit ");
		printf("\n ------------------------------- \n");

		printf("\n Enter Your Operation = ");
		scanf("%d", &choice);

		switch(choice)
		{
			case 1:
			{
				printf("\n Enter An Element To Insert = ");
				scanf("%d", &val);

				insert(&root, val);
				break ;
			}
			case 2:
			{
				printf("\n Enter An Element To Search = ");
				scanf("%d", &val);

				search(&root, val);
				break ;
			}
			case 3:
			{
				printf("\n In Order Traverse = ");
				in_order_traverse(&root);
				break;
			}
			case 4:
			{
				printf("\n Pre Order Traverse = ");
				pre_order_traverse(&root);
				break;
			}
			case 5:
			{
				printf("\n Post Order Traverse = ");
				post_order_traverse(&root);
				break;
			}
			case 6:
			{
				exit(0);
			}
			default:
			{
				printf("\n You Choose Invalid Operation");
				break;
			}
		}
	}
}