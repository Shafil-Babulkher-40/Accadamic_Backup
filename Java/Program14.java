import java.lang.reflect.Array;
import java.nio.file.*;
import java.util.*;

class Student_in
{
    Path path = Paths.get("JavaFiles\\Student.txt") ;
    Student_in()
    {
        try 
        {
            Files.createDirectory(Paths.get("JavaFiles"));

            System.out.println("\n Directory Successfully.... :)");

            Files.createFile(Paths.get("JavaFiles\\Student.txt"));

            System.out.println("\n File Created Successfully.... :)");

            List<String> detailList = Arrays.asList(" | Roll N0 | \t | Name | \t | Marks 1 | \t | Marks 2 | \t | Marks 3 |") ;

            Files.write(path, detailList, StandardOpenOption.APPEND) ;
        }
        catch (Exception e) 
        {
            System.out.println("\n File And Deirectory Alredy Exist ....");
        }
    }

    void Details(List<String> details)
    {
        try 
        {
            Files.write(path, details, StandardOpenOption.APPEND) ;
            System.out.println("\n Record Inserted Into File");   
        } 
        catch (Exception e) 
        {
            System.out.println("\n Error While Creating Directory Or File ....");
        }
    }

    void Read_File()
    {
        try
        {
            System.out.println("\n File Data :- ");
            System.out.println("\n " + Files.readAllLines(path));
        }
        catch (Exception e) 
        {
            System.out.println("\n Error While reading file ....");
        }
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
        List<String> detailList ;

        while (true) 
        { 
            System.out.print("\n\n ------- Select Task ---------- ");
            System.out.print("\n -- 1. Enter Student Details ");
            System.out.print("\n -- 2. Read File ");
            System.out.print("\n -- 3. Exit ");
            System.out.print("\n ------------------------------");

            System.out.print("\n\n Enter Your Choise = ");
            int ch = sc.nextInt() ;

            switch (ch) 
            {
                case 1:
                {
                    System.out.print("\n Enter Student Roll N0 = ");
                    Roll_N0 = sc.nextInt();

                    sc.nextLine() ;
                    System.out.print("\n Enter Student Name = ");
                    St_Name = sc.nextLine() ;

                    System.out.print("\n Enter Student's Marks M1 = ");
                    m1 = sc.nextInt() ;

                    System.out.print("\n Enter Student's Marks M2 = ");
                    m2 = sc.nextInt() ;

                    System.out.print("\n Enter Student's Marks M3 = ");
                    m3 = sc.nextInt() ;

                    detailList = Arrays.asList(" |\t "+ Roll_N0 +" |\t | "+ St_Name +" |\t |\t "+ m1 +" |\t |\t "+ m2 +" |\t |\t "+ m3 +" | ") ;

                    st.Details(detailList);

                    break;
                }

                case 2:
                {
                    st.Read_File();
                    break;
                }

                case 3:
                {
                    System.out.println("\n Exiting Program ......");
                    System.exit(0);
                }

                default:
                {
                    System.out.println("\n Invalid Choice..!");
                    break; 
                }
            }
        }

    }
}