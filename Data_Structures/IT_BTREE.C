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

void delete(struct node **root, int val)
{
	struct node *curr, *pre ;
	char der = NULL ;

	curr = *root ;
	pre = NULL ;

	if(curr == NULL)
	{
		printf("\n Tree Is Empty");
	}
	else
	{
		while(curr -> data != val)
		{
			pre = curr ;

			if(val < curr -> data)
			{
				curr = curr -> left ;
				der = 'L' ;
			}
			else
			{
				curr = curr -> right ;
				der = 'R' ;
			}
		}
		//case 1 = leaf node
		if( curr -> left == NULL && curr -> right == NULL)
		{
			if(der == 'R')
			{
				pre -> right = NULL ;
				free(curr) ;

				printf("\n [%d] Node Deleted", val);
			}
			else
			{
				pre -> left = NULL ;
				free(curr) ;

				printf("\n [%d] Node Deleted", val);
			}
		}
		// case 3 = parent has both cildren
		else if(curr -> left != NULL && curr -> right != NULL)
		{
			struct node *succ_parent = curr ;
			struct node *succ = curr -> right ;

			while(succ -> left != NULL)
			{
				succ_parent = succ ;
				succ = succ -> left ;
			}

			curr -> data = succ -> data ;

			if(succ_parent != curr)
			{
				succ_parent -> left = succ -> right ;
			}
			else
			{
				succ_parent -> right = succ -> right ;
			}

			free(succ);
			printf("\n [%d] Node Deleted ", val);
		}
		// case 2 = parent has only one child
		else
		{
			if(curr -> right != NULL)
			{
				if(der == 'L')
				{
					pre -> left = curr -> right ;
				}
				else
				{
					pre -> right = curr -> right ;
				}
				free(curr);

				printf("\n [%d] Node Deleted", val);
			}
			else
			{
				if(der == 'L')
				{
					pre -> left = curr -> left ;
				}
				else
				{
					pre -> right = curr -> left ;
				}
				free(curr);

				printf("\n [%d] Node Deleted", val);
			}

		}
	}
}

void display(struct node **root)
{
	struct node *curr ;

	curr = *root;

	if(curr != NULL)
	{
		display(&curr->left);
		printf("\t [%d]", curr->data);
		display(&curr->right);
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
		printf("\n -- 2. Delete ");
		printf("\n -- 3. Display ");
		printf("\n -- 4. Exit ");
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
				printf("\n Enter An Element To Delete = ");
				scanf("%d", &val);

				delete(&root, val);
				break ;
			}
			case 3:
			{
				printf("\n In Order Traverse = ");
				display(&root);
				break;
			}
			case 4:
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