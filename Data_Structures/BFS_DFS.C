 #include<stdio.h>
#include<conio.h>
#include<stdlib.h>

#define MAX 10

struct node
{
	int vertex;
	struct node *next;
};

struct node *adj[MAX];
int n; // Number of vertices

void create_graph()
{
	int i, j, k, dest;
	struct node *new_node, *curr;

	printf("\n Enter total number of vertices: ");
	scanf("%d", &n);

	for(i = 0; i < n; i++)
	{
		adj[i] = NULL;
		printf("\n Enter number of neighbors for vertex [%d]: ", i);
		scanf("%d", &k);

		for(j = 0; j < k; j++)
		{
			printf(" Enter neighbor %d for vertex [%d]: ", j + 1, i);
			scanf("%d", &dest);

			new_node = (struct node *)malloc(sizeof(struct node));
			new_node->vertex = dest;
			new_node->next = NULL;

			if(adj[i] == NULL)
			{
				adj[i] = new_node;
			}
			else
			{
				curr = adj[i];
				while(curr->next != NULL)
				{
					curr = curr->next;
				}
				curr->next = new_node;
			}
		}
	}
}

void display_graph()
{
	int i;
	struct node *curr;

	printf("\n Adjacency List Representation:\n");

	for(i = 0; i < n; i++)
	{
		printf("\n Vertex [%d] -> ", i);
		curr = adj[i];
		
		if(curr == NULL)
		{
			printf("NULL");
		}
		else
		{
			while(curr != NULL)
			{
				printf("[%d] ", curr->vertex);
				curr = curr->next;
			}
		}
	}
	printf("\n");
}

void bfs()
{
	int visited[MAX] = {0};
	int queue[MAX], front = 0, rear = -1;
	int start, current, i;
	struct node *curr;

	if(n == 0)
	{
		printf("\n Graph is empty! Please create the graph first.");
		return;
	}

	printf("\n Enter starting vertex for BFS (0 to %d): ", n - 1);
	scanf("%d", &start);

	if(start < 0 || start >= n)
	{
		printf("\n Invalid starting vertex!");
		return;
	}

	printf("\n BFS Traversal: ");
	
	rear++;
	queue[rear] = start;
	visited[start] = 1;

	while(front <= rear)
	{
		current = queue[front];
		front++;
		
		printf("[%d] ", current);

		curr = adj[current];
		while(curr != NULL)
		{
			int adj_vertex = curr->vertex;
			if(!visited[adj_vertex])
			{
				rear++;
				queue[rear] = adj_vertex;
				visited[adj_vertex] = 1;
			}
			curr = curr->next;
		}
	}
	printf("\n");
}

void dfs_util(int vertex, int visited[])
{
	struct node *curr;

	visited[vertex] = 1;
	printf("[%d] ", vertex);

	curr = adj[vertex];
	while(curr != NULL)
	{
		int adj_vertex = curr->vertex;
		if(!visited[adj_vertex])
		{
			dfs_util(adj_vertex, visited);
		}
		curr = curr->next;
	}
}

void dfs()
{
	int visited[MAX] = {0};
	int start;

	if(n == 0)
	{
		printf("\n Graph is empty! Please create the graph first.");
		return;
	}

	printf("\n Enter starting vertex for DFS (0 to %d): ", n - 1);
	scanf("%d", &start);

	if(start < 0 || start >= n)
	{
		printf("\n Invalid starting vertex!");
		return;
	}

	printf("\n DFS Traversal: ");
	dfs_util(start, visited);
	printf("\n");
}

void main()
{
	int choice;

	clrscr();
	n = 0;

	do
	{
		printf("\n\n--- GRAPH MENU DRIVEN PROGRAM ---");
		printf("\n1. Create Graph (Adjacency List)");
		printf("\n2. Breadth First Search (BFS)");
		printf("\n3. Depth First Search (DFS)");
		printf("\n4. Exit");
		printf("\nEnter your choice: ");
		scanf("%d", &choice);

		switch(choice)
		{
			case 1:
				create_graph();
				display_graph();
				break;

			case 2:
				bfs();
				break;

			case 3:
				dfs();
				break;

			case 4:
				printf("\n Exiting Program...");
				break;

			default:
				printf("\n Invalid Choice! Please try again.");
		}
	} while(choice != 4);

	getch();
}