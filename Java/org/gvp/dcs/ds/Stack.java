package org.gvp.dcs.ds ;

public class Stack
{
    int top ;
    int[] stack ;

    public void Stack()
    {
        top = -1 ;
        stack = new int[5] ;

        System.out.println("\n top = " + top + " and stack size = " + stack.length + ".");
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
            System.out.println(" Element " + val + " Inserted Into Stack " + top);
        }
    }

    public void pop()
    {
        int val = stack[top];
        --top;
        System.out.println("\n Element " + val + " Removed From The Stack");
    }

    public void traverse()
    {
        if ( top < 0)
        {
            System.out.println(" Stack Is Empty (Underflow)");
        }
        else
        {
            soup
            for(int i = top; i > -1 ; i--)
            {
                System.out.println(" " + stack[i] + " \n");
            }
        }
    }
}