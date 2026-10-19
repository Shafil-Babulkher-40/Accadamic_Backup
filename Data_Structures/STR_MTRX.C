#include <stdio.h>
#include <conio.h>
#include <stdlib.h>

/* Edge node structure for non-zero graph adjacencies */
struct EdgeNode
{
	int src;
	int dest;
	int weight;
	struct EdgeNode *next_out; /* Pointer to next outgoing edge from same source vertex */
	struct EdgeNode *next_in;  /* Pointer to next incoming edge to same destination vertex */
};

/* Global pointers for source and destination vertex headers */
struct EdgeNode **out_head = NULL;
struct EdgeNode **in_head = NULL;
int num_vertices = 0;

/* Function Prototypes */
void createGraphMatrix();
void displayGraphMatrix();
void freeGraphMatrix();

void main()
{
	int choice;
	clrscr();

	while (1)
	{
		printf("\n=================================");
		printf("\n GRAPH MULTI-LINKED MATRIX MENU");
		printf("\n=================================");
		printf("\n1. Create Graph Matrix");
		printf("\n2. Display Graph Matrix");
		printf("\n3. Exit");
		printf("\nEnter your choice (1-3): ");
		scanf("%d", &choice);

		switch (choice)
		{
			case 1:
			{
				createGraphMatrix();
				break;
			}

			case 2:
			{
				displayGraphMatrix();
				break;
			}

			case 3:
			{
				freeGraphMatrix();
				printf("\nExiting program...\n");
				getch();
				exit(0);
			}

			default:
			{
				printf("\nInvalid choice! Please enter 1, 2, or 3.\n");
			}
		}
	}
}

/* Function to create the graph adjacency matrix in multi-linked format */
void createGraphMatrix()
{
	int i, j, weight;
	struct EdgeNode *newNode, *tempOut, *tempIn;

	/* Free existing graph memory if re-creating */
	freeGraphMatrix();

	printf("\nEnter total number of vertices: ");
	scanf("%d", &num_vertices);

	if (num_vertices <= 0)
	{
		printf("Invalid number of vertices!\n");
		return;
	}

	/* Allocate memory for outgoing and incoming vertex header arrays */
	out_head = (struct EdgeNode **)malloc(num_vertices * sizeof(struct EdgeNode *));
	in_head = (struct EdgeNode **)malloc(num_vertices * sizeof(struct EdgeNode *));

	for (i = 0; i < num_vertices; i++)
	{
		out_head[i] = NULL;
		in_head[i] = NULL;
	}

	printf("\nEnter Adjacency Matrix (0 for no edge, or weight > 0 for edge):\n");
	for (i = 0; i < num_vertices; i++)
	{
		for (j = 0; j < num_vertices; j++)
		{
			printf("Edge from V%d to V%d: ", i, j);
			scanf("%d", &weight);

			/* Store only existing edges (non-zero weights) in multi-linked list */
			if (weight != 0)
			{
				newNode = (struct EdgeNode *)malloc(sizeof(struct EdgeNode));
				newNode->src = i;
				newNode->dest = j;
				newNode->weight = weight;
				newNode->next_out = NULL;
				newNode->next_in = NULL;

				/* Link into Outgoing List (Row list) */
				if (out_head[i] == NULL)
				{
					out_head[i] = newNode;
				}
				else
				{
					tempOut = out_head[i];
					while (tempOut->next_out != NULL)
					{
						tempOut = tempOut->next_out;
					}
					tempOut->next_out = newNode;
				}

				/* Link into Incoming List (Column list) */
				if (in_head[j] == NULL)
				{
					in_head[j] = newNode;
				}
				else
				{
					tempIn = in_head[j];
					while (tempIn->next_in != NULL)
					{
						tempIn = tempIn->next_in;
					}

					tempIn->next_in = newNode;
				}
			}
		}
	}
	printf("\nGraph Adjacency Matrix successfully created in multi-linked format!\n");
}

/* Function to display the graph matrix */
void displayGraphMatrix()
{
	int i, j;
	struct EdgeNode *curr;

	if (out_head == NULL || num_vertices == 0)
	{
		printf("\nGraph Matrix has not been created yet!\n");
		return;
	}

	printf("\n--- Graph Multi-Linked Adjacency Matrix (%d x %d) ---\n\n", num_vertices, num_vertices);

	/* Print column header labels */
	printf("      ");
	for (j = 0; j < num_vertices; j++)
	{
		printf(" V%-3d", j);
	}
	printf("\n");

	for (i = 0; i < num_vertices; i++)
	{
		printf("V%-3d ", i);
		curr = out_head[i];
		for (j = 0; j < num_vertices; j++)
		{
			if (curr != NULL && curr->dest == j)
			{
				printf("%5d ", curr->weight);
				curr = curr->next_out;
			}
			else
			{
				printf("%5d ", 0);
			}
		}
		printf("\n");
	}
}

/* Helper function to free allocated memory */
void freeGraphMatrix()
{
	int i;
	struct EdgeNode *curr, *temp;

	if (out_head != NULL)
	{
		for (i = 0; i < num_vertices; i++)
		{
			curr = out_head[i];
			while (curr != NULL)
			{
				temp = curr;
				curr = curr->next_out;
				free(temp);
			}
		}
		free(out_head);
		free(in_head);
		out_head = NULL;
		in_head = NULL;
		num_vertices = 0;
	}
}