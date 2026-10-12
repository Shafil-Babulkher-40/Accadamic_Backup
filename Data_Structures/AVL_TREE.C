#include <stdio.h>
#include <conio.h>

struct node
{
	struct node *left;
	int data;
	struct node *right;
};

int height(struct node *root)
{
	int hl, hr;

	if (root == NULL)
	{
		return 0;
	}

	hl = height(root->left);
	hr = height(root->right);

	if(hr > hl)
	{
		return hr + 1;
	}
	else
	{
		return hl + 1;
	}
}

int balance_factor(struct node *root)
{
	if (root == NULL)
	{
		return 0;
	}

	return height(root->left) - height(root->right);
}

void LL_Rotation(struct node **root)
{
	struct node *pre, *curr;

	pre = *root ;
	curr = pre -> left ;

	printf("\n LL Rotaion performed on node %d", pre->data);

	pre -> left = curr -> right;
	curr -> right = pre;

	*root = curr;
}

void RR_Rotation(struct node **root)
{
	struct node *pre, *curr ;

	pre = *root ;
	curr = pre -> right ;

	printf("\n RR Rotation performed on node %d", pre->data);

	pre -> right = curr -> left;
	curr -> left = pre;

	*root = curr;
}

void LR_Rotation(struct node **root)
{
	struct node *pre = *root;
	printf("\n LR Double Rotation Performed On Node %d", pre->data);

	RR_Rotation(&(pre->left));
	LL_Rotation(root);
}

void RL_Rotation(struct node **root)
{
	struct node *pre = *root;
	printf("\n RL Double Rotation Performed On Node %d", pre->data);

	LL_Rotation(&(pre->right));
	RR_Rotation(root);
}

void balance_node(struct node **node_ref)
{
	int bf;

	if (*node_ref == NULL)
	{
		return;
	}
	else
	{
		bf = balance_factor(*node_ref);

		if (bf > 1)
		{
			if (balance_factor((*node_ref)->left) >= 0)
			{
				LL_Rotation(node_ref);
			}
			else
			{
				LR_Rotation(node_ref);
			}
		}
		else if (bf < -1)
		{
			if (balance_factor((*node_ref)->right) <= 0)
			{
				RR_Rotation(node_ref);
			}
			else
			{
				RL_Rotation(node_ref);
			}
		}
	}
}

void insert(struct node **root, int val)
{
	struct node *new_node, *curr, *pre;
	struct node **path[100];
	int top = -1;

	new_node = (struct node *)malloc(sizeof(struct node));
	new_node->left = NULL;
	new_node->right = NULL;
	new_node->data = val;

	curr = *root;

	if (curr == NULL)
	{
		*root = new_node;
		printf("\n Root Node [%d] Inserted successfully.", val);
	}
	else
	{
		path[++top] = root;
		while (curr != NULL)
		{
			pre = curr;
			if (val < curr->data)
			{
				curr = curr->left;
				path[++top] = &(pre->left);
			}
			else if (val > curr->data)
			{
				curr = curr->right;
				path[++top] = &(pre->right);
			}
			else
			{
				printf("\n Duplicate key [%d] ignored.", val);
				free(new_node);
			}
		}

		*(path[top]) = new_node;
		printf("\n Node [%d] Inserted successfully.", val);

		while (top >= 0)
		{
			struct node **node_ptr = path[top--];
			balance_node(node_ptr);
		}
	}
}

void delete_node(struct node **root, int val)
{
	struct node **path[100];
	int top = -1;
	struct node **curr_ref = root;
	struct node *curr = *root;

	while (curr != NULL && curr->data != val)
	{
		path[++top] = curr_ref;
		if (val < curr->data)
		{
			curr_ref = &(curr->left);
		}
		else
		{
			curr_ref = &(curr->right);
		}
		curr = *curr_ref;
	}

	if (curr == NULL)
	{
		printf("\n Node [%d] Not Found in Tree!", val);
		return;
	}
	else
	{
		path[++top] = curr_ref;

		if (curr->left == NULL || curr->right == NULL)
		{
			struct node *temp = curr->left ? curr->left : curr->right;
			*curr_ref = temp;
			free(curr);
			top--;
		}
		else
		{
			struct node **succ_ref = &(curr->right);
			struct node *succ = curr->right;
			int succ_top = top;

			path[++succ_top] = succ_ref;

			while (succ->left != NULL)
			{
				succ_ref = &(succ->left);
				succ = succ->left;
				path[++succ_top] = succ_ref;
			}

			curr->data = succ->data;
			*succ_ref = succ->right;
			free(succ);

			top = succ_top - 1;
		}

		printf("\n Node [%d] Deleted Successfully.", val);

		while (top >= 0)
		{
			struct node **node_ptr = path[top--];
			balance_node(node_ptr);
		}
	}
}

void inorder(struct node *root)
{
	if (root != NULL)
	{
		inorder(root->left);
		printf("%d ", root->data);
		inorder(root->right);
	}
}

void preorder(struct node *root)
{
	if (root != NULL)
	{
		printf("%d ", root->data);
		preorder(root->left);
		preorder(root->right);
	}
}

void main()
{
	struct node *root = NULL;
	int choice, val;

	clrscr();

	while (1)
	{
		printf("\n ---------------------------");
		printf("\n AVL TREE OPERATIONS ");
		printf("\n ---------------------------");
		printf("\n 1. Insert Node");
		printf("\n 2. Delete Node");
		printf("\n 3. Display Inorder");
		printf("\n 4. Display Preorder");
		printf("\n 5. Root Details & Balance Factor");
		printf("\n 6. Exit");
		printf("\n ---------------------------");
		printf("\n Enter your choice: ");
		scanf("%d", &choice);

		switch (choice)
		{
			case 1:
			{
				printf("\n Enter value to insert: ");
				scanf("%d", &val);
				insert(&root, val);
				break;
			}

			case 2:
			{
				if (root == NULL)
				{
					printf("\n Tree is empty! Nothing to delete.");
				}
				else
				{
					printf("\n Enter value to delete: ");
					scanf("%d", &val);
					delete_node(&root, val);
				}
				break;
			}

			case 3:
			{
				if (root == NULL)
				{
					printf("\n Tree is empty!");
				}
				else
				{
					printf("\n Inorder Traversal: ");
					inorder(root);
				}
				break;
			}

			case 4:
			{
				if (root == NULL)
				{
					printf("\n Tree is empty!");
				}
				else
				{
					printf("\n Preorder Traversal: ");
					preorder(root);
				}
				break;
			}

			case 5:
			{
				if (root == NULL)
				{
					printf("\n Tree is empty!");
				}
				else
				{
					printf("\n Root Node Data = %d", root->data);
					printf("\n Height Of Left Subtree = %d", height(root->left));
					printf("\n Height Of Right Subtree = %d", height(root->right));
					printf("\n Balance Factor Of Root = %d", balance_factor(root));
				}
				break;
			}

			case 6:
			{
				printf("\n Exiting program...");
				exit(0);
			}

			default:
			{
				printf("\n Invalid Choice ");
			}
		}
	}
}