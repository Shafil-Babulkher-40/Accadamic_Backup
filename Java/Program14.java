import java.nio.file.*;
import java.util.Scanner;

class Student_in
{
    Student_in()
    {
        try 
        {
            Files.createDirectory(Paths.get("D:\\Shafil_260160450040\\Java\\JavaFiles"));

            System.out.println("\n Directory Successfully.... :)");

            Files.createFile(Paths.get("D:\\Shafil_260160450040\\Java\\JavaFiles\\Student.txt"));

            System.out.println("\n File Created Successfully.... :)");
        } 
        catch (Exception e) 
        {
            System.out.println("\n Error While Creating Directory Or File ....");
        }
    }

    void Details(int Roll_N0, String St_Name, int m1, int m2, int m3)
    {
        System.out.println("\n\n Student Roll N0 :- " + Roll_N0 + ", \t Student Name :- " + St_Name + ", \t Marks 1 :- " + m1 + ", \t Marks 2 :- " + m2 + ", \t Marks 3 :- " + m3 + " .");

    }
}

class Program14
{
    public static void main(String[] args)
    {
        Scanner sc = new Scanner(System.in) ;
        Student_in st = new Student_in();
        int Roll_N0, m1, m2, m3 ;
        String St_Name;

        // while (true) 
        // { 
        //     System.out.print("\n\n ------- Select Task ---------- ");
        //     System.out.print("\n -- 1. Enter Student Details ");
        //     System.out.print("\n -- 2. Exit ");
        //     System.out.print("\n ------------------------------");

        //     System.out.print("\n\n Enter Your Choise = ");
        //     int ch = sc.nextInt() ;

        //     switch (ch) 
        //     {
        //         case 1:
        //         {
                    // System.out.println("\n Enter Student Roll N0 = ");
                    // Roll_N0 = sc.nextInt();

                    // sc.nextLine() ;
                    // System.out.println("\n Enter Student Name = ");
                    // St_Name = sc.nextLine() ;

                    // System.out.println("\n Enter Student's Marks M1 = ");
                    // m1 = sc.nextInt() ;

                    // System.out.println("\n Enter Student's Marks M2 = ");
                    // m2 = sc.nextInt() ;

                    // System.out.println("\n Enter Student's Marks M3 = ");
                    // m3 = sc.nextInt() ;

                    st.Details(40, "Shafil", 80, 85, 90) ;
                    st.Details(35, "Parth", 82, 87, 92) ;
                    st.Details(31, "Mithilesh", 75, 80, 85) ;
                    st.Details(32, "Navaz", 66, 68, 70) ;

        //             break;
        //         }

        //         case 2:
        //         {
        //             System.out.println("\n Exiting Program ......");
        //             System.exit(0);
        //         }

        //         default:
        //         {
        //             System.out.println("\n Invalid Choice..!");
        //             break; 
        //         }
        //     }
        // }

    }
}