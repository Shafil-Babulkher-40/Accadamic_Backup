
import java.util.Scanner;

abstract class Shape
{
    public abstract double area();

    public abstract double perimeter();
}

class Rectangel extends Shape
{

    int len, wid ;

    public Rectangel() 
    {
        len = 10 ;
        wid = 20 ;
    }

    public Rectangel(int len, int wid)
    {
        this.len = len ;
        this.wid = wid ;
    }

    public double area()
    {
        return len * wid ;
    }

    public double perimeter()
    {
        return 2 * (len + wid) ;
    }
}

class Triangle extends Shape
{

    int base, hig, a, c ;

    public Triangle() 
    {
        base = 10 ;
        hig = 20 ;
        a = 5 ;
        c = 15 ;
    }

    public Triangle(int base, int hig, int a, int c) 
    {
        this.base = base ;
        this.hig = hig;
        this.a = a ;
        this.c = c ;
    }

    public double area()
    {
        return 0.5 * (base * hig) ;
    }

    public double perimeter()
    {
        return base + a + c ;
    }
}

class Circle extends Shape
{

    int r ;

    public Circle() 
    {
        r = 10;
    }

    public Circle(int r) 
    {
        this.r = r;
    }

    public double area()
    {
        return Math.PI * r * r ;
    }

    public double perimeter()
    {
        return 2 * Math.PI * r ;
    }
}

class Program10
{
    public static void main(String[] args)
    {

        Scanner sc = new Scanner(System.in) ;

        System.out.println("\n ---------- Rectangle Class -------------");
        System.out.println("\n Select Perameters For Rectangle");
        System.out.println(" 1. Default Perameters");
        System.out.println(" 2. User Entered Perameters");
        System.out.println(" ---------------------------------------- ");

        System.out.print("\n\n Enter Your Choice = ");
        int ch = sc.nextInt() ;

        Rectangel rec = new Rectangel(); 

        switch (ch) 
        {
            case 1:
            {
                System.out.println("\n Selecting Default Values.....");
                break;
            }

            case 2:
            {
                System.out.print("\n\n Enter Rectangle Length = ");
                int len = sc.nextInt() ;
                System.out.print("\n\n Enter Rectangle Width = ");
                int wid = sc.nextInt() ;
                rec = new Rectangel(len, wid);
                break;
            }

            default:
            {
                System.out.println("\n Invalid Choice!! \n Selecting Default Values.....");
            }
        }

        System.out.println("\n ---------- Rectangle Class Output -------------");
        System.out.println("\n Length Of Rectangle = " + rec.len);
        System.out.println("\n Width Of Rectangle = " + rec.wid);
        System.out.println("\n Area Of Rectangle = " + rec.area());
        System.out.println("\n Perimeter Of Rectangle = " + rec.perimeter());
        System.out.println("\n ----------------------------------------");

        Triangle tri = new Triangle();
        System.out.println("\n ---------- Triangle Class -------------");
        System.out.println("\n Select Perameters For Triangle");
        System.out.println(" 1. Default Perameters");
        System.out.println(" 2. User Entered Perameters");
        System.out.println(" ---------------------------------------- ");

        System.out.print("\n\n Enter Your Choice = ");
        ch = sc.nextInt() ;

        switch (ch) 
        {
            case 1:
            {
                System.out.println("\n Selecting Default Values.....");
                break;
            }

            case 2:
            {
                System.out.print("\n\n Enter Triangle Base = ");
                int base = sc.nextInt() ;
                System.out.print("\n\n Enter Triangle Hight = ");
                int hig = sc.nextInt() ;
                System.out.print("\n\n Enter Triangle's another Line's Length = ");
                int a = sc.nextInt() ;
                System.out.print("\n\n Enter Triangle's another Line's Length = ");
                int c = sc.nextInt() ;
                tri = new Triangle(base, hig, a, c);
                break;
            }

            default:
            {
                System.out.println("\n Invalid Choice!! \n Selecting Default Values.....");
            }
        }

        System.out.println("\n ---------- Triangle Class Output -------------");
        System.out.println("\n Base Of Triangle = " + tri.base);
        System.out.println("\n Hight Of Triangle = " + tri.hig);
        System.out.println("\n Lenght Of Another 2 Lines Of Triangle Are = " + tri.a + ", " + tri.c);
        System.out.println("\n Area Of Triangle = " + tri.area());
        System.out.println("\n Perimeter Of Triangle = " + tri.perimeter());
        System.out.println("\n ----------------------------------------");

        Circle cir = new Circle() ;
        System.out.println("\n ---------- Circle Class -------------");
        System.out.println("\n Select Perameters For Triangle");
        System.out.println(" 1. Default Perameters");
        System.out.println(" 2. User Entered Perameters");
        System.out.println(" ---------------------------------------- ");

        System.out.print("\n\n Enter Your Choice = ");
        ch = sc.nextInt() ;

        switch (ch) 
        {
            case 1:
            {
                System.out.println("\n Selecting Default Values.....");
                break;
            }

            case 2:
            {
                System.out.print("\n\n Enter Circle Radius = ");
                int r = sc.nextInt() ;
                cir = new Circle(r);
                break;
            }

            default:
            {
                System.out.println("\n Invalid Choice!! \n Selecting Default Values.....");
            }
        }

        System.out.println("\n ---------- Circle Class Output -------------");
        System.out.println("\n Radius Of Circle = " + cir.r);
        System.out.println("\n Area Of Circle = " + cir.area());
        System.out.println("\n Perimeter Of Circle = " + cir.perimeter());
        System.out.println("\n ----------------------------------------");
    }
}