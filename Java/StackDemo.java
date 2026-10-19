import java.util.Scanner;

class Stack
{
    int top ;
    int[] stack ;

    public void Stack()
    {
        top = -1 ;
        stack = new int[5] ;
    }

    public void Stack(int num)
    {
        top = -1 ;
        stack = new int[num] ;
    }

	public void push(int val)
    {
        ++top ;
        if(top >= stack.length)
        {
            System.out.println(" Stack Is Full (Overflow)");
            --top;
        }
        else
        {
            stack[top] = val ;
            System.out.println(" Element " + val + " Inserted On Position " + top);
        }
    }

    public int pop()
    {
        int val = stack[top];
        --top;
        return val ;
    }

    public void traverse()
    {
        if ( top < 0)
        {
            System.out.println(" Stack Is Empty (Underflow)");
        }
        else
        {
            for(int i = top; i > -1 ; i--)
            {
                System.out.println(" " + stack[i] + " \n");
            }
        }
    }
}

class StackDemo
{
    public static void main(String[] args) 
    {
        Scanner sc = new Scanner(System.in);
        Stack stck = new Stack();

        System.out.println("\n --------- Choose Stack Size ---------- ");
        System.out.println("\n 1. Default Size (5)");
        System.out.println("\n 2. Custom Size ");
        System.out.println("\n -------------------------------------- ");
        System.out.print("\n ");
        int st_size = sc.nextInt();

        switch(st_size)
        {
            case 1 :
            {
                stck.Stack();
                break ;
            }

            case 2 :
            {
                System.out.print("\n Enter Stack Size = ");
                st_size = sc.nextInt();
                stck.Stack(st_size);
                break ;
            }

            default :
            {
                System.out.println(" Invalid Choice");
            }
        }

        int choice, val ;

        while(true) 
        { 
            System.out.println("\n --------------- Stack Menu -------------- ");
            System.out.println(" 1. Insert In Stack (push)");
            System.out.println(" 2. Delete From Stack (pop)");
            System.out.println(" 3. Display Stack Element (travers)");
            System.out.println(" 4. Exit");
            System.out.println("\n ----------------------------------------- ");
            
            System.out.print("\n Select operation = ");
            choice = sc.nextInt();
            System.out.println();

            switch (choice) 
            {
                case 1:
                    System.out.print("\n Enter an Element to Insert = ");
                    val = sc.nextInt();
                    System.out.println();
                    stck.push(val);
                    break;
                    
                case 2:
                    
                    if(stck.top < 0)
                    {
                        System.out.println(" Stack Is Empty (Underflow)");
                    }
                    else
                    {
                        System.out.print("\n Removed Element = " + stck.pop());
                    }
                    break;
                case 3:
                    stck.traverse();
                    break;
                case 4:
                    System.exit(0);
                default:
                    System.out.println("\n Invalid Choice");
                    break;
            }
        }
    }
}