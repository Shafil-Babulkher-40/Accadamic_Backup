package org.gvp.dcs.ds;

public class Stack 
{
    private int[] array;
    private int top;
    private int capacity;

    // Constructor to initialize the stack
    public Stack(int capacity) 
    {
        this.capacity = capacity;
        this.array = new int[capacity];
        this.top = -1;
    }

    // Push method to add an element
    public void push(int value) 
    {
        if (top == capacity - 1) 
        {
            System.out.println("Stack Overflow! Cannot push " + value);
            return;
        }
        array[++top] = value;
        System.out.println(" Pushed " + value + " onto Stack.");
    }

    // Pop method to remove and return the top element
    public int pop() 
    {
        if (isEmpty()) 
        {
            System.out.println(" Stack Underflow! Cannot pop from empty stack.");
            return -1;
        }
        return array[top--];
    }

    // Peek method to view the top element
    public int peek() 
    {
        if (isEmpty())
        {
            System.out.println(" Stack is empty!");
            return -1;
        }
        return array[top];
    }

    // Helper method to check if stack is empty
    public boolean isEmpty() 
    {
        return top == -1;
    }
}