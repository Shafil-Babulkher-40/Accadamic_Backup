import java.util.*;

class Circle_I
{
    private int x;
    private int y;

    private double r;

    public Circle_I()
    {
        this.x = 10;
        this.y = 10;
        this.r = 10;

        System.out.println("\n Default Constructor Called ");
    }

    public Circle_I(int a, int b, double c)
    {
        this.x = a;
        this.y = b;
        this.r = c;

        System.out.println("\n Parameterized Constructor Called ");
    }

    public double area()
    {
        return Math.PI * this.r * this.r ;
    }

    public double circumference()
    {
        return 2 * Math.PI * this.r ;
    }

    public void position()
    {
        System.out.println("\n Current Posiotion Of Circle (" + this.x +","+ this.y +")");
    }
}
class Clac_Circle
{
    public static void main(String[] args)
    {
        Scanner sc = new Scanner(System.in);

        Circle_I d_con = new Circle_I();

        System.out.println("\n Area Of Circle With Default Constructor = " + d_con.area());

        System.out.println("\n Circumference Of Circle With Default Constructor = " + d_con.circumference());

        d_con.position();

        System.out.print("\n Enter X Position Of Circle = ");
        int x = sc.nextInt() ;

        System.out.print("\n Enter Y Position Of Circle = ");
        int y = sc.nextInt();

        System.out.print("\n Enter Radius Of Circle = ");
        double r = sc.nextDouble();

        Circle_I p_con = new Circle_I(x, y, r);
        
        System.out.println("\n Area Of Circle With Parameterized Constructor = " + p_con.area());

        System.out.println("\n Circumference Of Circle With Parameterized Constructor = " + p_con.circumference());

        p_con.position();
    }
}