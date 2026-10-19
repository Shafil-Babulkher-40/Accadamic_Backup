import java.util.Scanner;
import org.gvp.dcs.ds.Stack;

class Program16
{
    public static void main(String[] args)
    {
        Scanner sc = new Scanner(System.in);

        int ch_pckg = 1 ;

        while (ch_pckg != 5) 
        { 
            System.out.println("\n ---------- Choose Package ---------- ");
            System.out.println("\n 1. Stack");
            System.out.println("\n 2. Queue");
            System.out.println("\n 3. Sphere");
            System.out.println("\n 4. Cube");
            System.out.println("\n 5. Exit");
            System.out.println("\n -------------------------------------- ");

            System.out.print("\n\n Enter Your Choice = ");
            ch_pckg = sc.nextInt() ;

            switch (ch_pckg) 
            {
                case 1:
                {
                    Stack stck = new Stack();
                    stck.Stack();

                    stck.push(2);
                    stck.push(4);
                    stck.push(6);
                    stck.push(8);
                    stck.push(10);
                    stck.pop();
                    stck.traverse();
                    stck.push(12);
                    stck.traverse();

                    break;
                }

                case 5:
                {
                    System.exit(ch_pckg);
                }

                default:
                {
                    throw new AssertionError();
                }
            }

            
        }
    }
}