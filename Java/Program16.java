import org.gvp.dcs.ds.Queue;
import org.gvp.dcs.ds.Stack;
import org.gvp.dcs.shapes.Cube;
import org.gvp.dcs.shapes.Sphere;

public class Program16 
{
    public static void main(String[] args) 
    {
        System.out.println("\n === Stack Demonstration ===");
        Stack stack = new Stack(3);
        stack.push(10);
        stack.push(20);
        stack.push(30);
        System.out.println(" Top element (peek): " + stack.peek());
        System.out.println(" Popped element: " + stack.pop());
        System.out.println(" Top element after pop: " + stack.peek());

        System.out.println("\n === Queue Demonstration ===");
        Queue queue = new Queue(3);
        queue.enqueue(100);
        queue.enqueue(200);
        queue.enqueue(300);
        System.out.println(" Front element (peek): " + queue.peek());
        System.out.println(" Dequeued element: " + queue.dequeue());
        System.out.println(" Front element after dequeue: " + queue.peek());

        System.out.println("\n === Sphere Demonstration ===");
        Sphere sphere = new Sphere(5.0);
        System.out.println(" Sphere Radius: 5.0");
        System.out.printf(" Sphere Volume: %.2f\n", sphere.volume());
        System.out.printf(" Sphere Surface Area: %.2f\n", sphere.surfaceArea());

        System.out.println("\n === Cube Demonstration ===");
        Cube cube = new Cube(4.0);
        System.out.println(" Cube Side: 4.0");
        System.out.printf(" Cube Volume: %.2f\n", cube.volume());
        System.out.printf(" Cube Surface Area: %.2f\n", cube.calculateSurfaceArea());
    }
}