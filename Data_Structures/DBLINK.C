#include<stdio.h>
#include<conio.h>

struct std
{
	int ro;
	struct std *prv,*nxt;
};
void ins(struct std **head,int no)
{
	struct std *ne,*tmp;
	if(*head==NULL)
	{
		*head=(struct std*) malloc(sizeof(struct std));
		(*head)->ro=no;
		(*head)->nxt=*head;
		(*head)->prv=*head;

		printf("\n Element Inserted \n");
	}
	else
	{
		tmp=*head;
		ne=(struct std*)malloc(sizeof(struct std));
		while(tmp->nxt != *head)
		{
			tmp=tmp->nxt;
		}
		ne->ro=no;
		ne->prv=tmp;
		tmp->nxt=ne;
		ne->nxt=*head;
		(*head)->prv=ne;

		printf("\n Element Inserted \n");
	}
}
void dis(struct std **head)
{
	struct std * tmp,*n;
	tmp=*head;
	if(*head==NULL)
	{
		printf("\n Link list is Empty ");
	}
	else
	{
		printf("\n");
		do
		{
			printf(" %d ",tmp->ro);
			tmp=tmp->nxt;
		}while(tmp != *head);
		printf("\n");
	}
}
void del(struct std **head,int no)
{
	struct std *n,*tmp;
	if(*head==NULL)
	{
		printf("\n Link list is Empty ");
	}
	else
	{
		tmp=*head;
		while(tmp-> nxt != *head)
		{
			if(tmp->ro == no)
			{
				n->nxt=tmp->nxt;
				tmp->nxt->prv=n;
				free(tmp);

				printf("\n Element Removed \n");
			}
			n=tmp;
			tmp=tmp->nxt;
		}
	}
}

void main()
{
	int ch,n;
	struct std *head=NULL;
	clrscr();

	while(1)
	{
		printf("\n ===== List Menu ===== \n\n 1. Insert  \n 2. Delete \n 3. Display \n 4. Exit ");
		printf("\n ===================== \n");
		printf("\n Select Operation = ");
		scanf("%d",&ch);
		switch(ch)
		{
			case 1:
				printf("\n Enter Element To Insert In List = ");
				scanf("%d",&n);
				ins(&head,n);
				break;
			case 2:
				printf("\n Enter Element To Delete = ");
				scanf("%d", &n);
				del(&head,n);
				break;
			case 3:
				dis(&head);
				break;
			case 4:
				exit(0);
			default:
				printf("\n Invalid Choice ");
				break;
		}
	}
}