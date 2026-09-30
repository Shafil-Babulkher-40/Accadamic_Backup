#include<stdio.h>
#include<conio.h>

struct node
{
	struct node *left ;
	int data ;
	struct node *right ;
};

int balance_factor(struct node **root)
{
	int hl = 0, hr = 0 ;
	struct node *curr;

	curr = *root ;

	hl = height(curr -> left) ;
	hr = height(curr -> right) ;

	return hl - hr;
}

int height(struct node **root)
{
	int hl , hr ;
	struct node *curr;

	curr = *root ;

	if(curr == NULL)
	{
		return 0 ;
	}
	else
	{
		hl = height(&curr -> left) ;
		hr = height(&curr -> right) ;

		if(hr > hl)
		{
			return hr + 1;
		}
		else
		{
			return hl + 1;
		}
	}
}

void LL_Rotation(struct node **root)
{
	struct node *curr, *pre ;

	pre = *root ;
	curr = pre -> left ;

	if(curr -> right == NULL)
	{
		curr -> right = pre ;
		pre -> left = NULL ;
	}
	else
	{
		pre -> left = curr -> right ;
		curr -> right = pre ;
	}
}

void RR_Rotation(struct node **root)
{
	struct node *curr, *pre ;

	pre = *root ;
	curr = pre -> right ;

	if(curr -> left == NULL)
	{
		curr -> left = pre ;
		pre -> right = NULL ;
	}
	else
	{
		pre -> right = curr -> left ;
		curr -> left = pre ;
	}
}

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
		printf("\n Root Node [%d] Inserted ", val);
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
			printf("\n New Node [%d] Inserted In Left Side Of %d", val, pre -> data);
		}
		else
		{
			pre -> right = new_node ;
			printf("\n New Node [%d] Inserted In Right Side Of %d", val, pre -> data);
		}
	}
}

void main()
{
	struct node *root ;
	int hl = 0, hr = 0, bf = 0;

	clrscr();

	root = NULL ;

	insert(&root, 15);
	insert(&root, 10);
	insert(&root, 5);
	insert(&root, 20);
	insert(&root, 7);

	hl = height(&root -> left);
	hr = height(&root -> right);
	bf = balance_factor(&root);

	printf("\n Height Of Left Tree = %d ", hl);
	printf("\n Height Of Right Tree = %d ", hr);
	printf("\n Balance Factor Of Root = %d ", bf);

	getch();
}