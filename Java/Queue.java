package org.gvp.dcs.ds;

public class Queue 
{
    private int[] array;
    private int front;
    private int rear;
    private int capacity;
    private int count;

    // Constructor to initialize the queue
    public Queue(int capacity) 
    {
        this.capacity = capacity;
        this.array = new int[capacity];
        this.front = 0;
        this.rear = -1;
        this.count = 0;
    }

    // Enqueue method to add an element
    public void enqueue(int value) 
    {
        if (count == capacity) 
        {
            System.out.println(" Queue Overflow! Cannot enqueue " + value);
            return;
        }
        rear = (rear + 1) % capacity;
        array[rear] = value;
        count++;
        System.out.println(" Enqueued " + value + " to Queue.");
    }

    // Dequeue method to remove and return front element
    public int dequeue() 
    {
        if (isEmpty()) 
        {
            System.out.println(" Queue Underflow! Cannot dequeue from empty queue.");
            return -1;
        }
        int value = array[front];
        front = (front + 1) % capacity;
        count--;
        return value;
    }

    // Peek method to view front element
    public int peek() 
    {
        if (isEmpty()) 
        {
            System.out.println(" Queue is empty!");
            return -1;
        }
        return array[front];
    }

    // Helper method to check if queue is empty
    public boolean isEmpty() 
    {
        return count == 0;
    }
}