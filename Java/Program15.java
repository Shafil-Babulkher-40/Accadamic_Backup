
import java.io.BufferedReader;
import java.io.File;
import java.io.FileReader;
import java.nio.Buffer;
import java.util.Scanner;

class Program15
{
    public static void main(String[] args)
    {
        File fl = new File("JavaFiles\\Student.txt") ;
        Scanner sc = new Scanner(System.in) ;
        
        int Roll_N0, M1, M2, M3 ;
        String Name ;
        double per, total ;

        try 
        {
            BufferedReader bfr = new BufferedReader(new FileReader(fl)) ;
            String[] data_arr ;
            String data, lines ;

            lines = bfr.readLine() ;

            while((data = bfr.readLine()) != null)
            {
                data_arr = data.split(",") ;

                Roll_N0 = Integer.parseInt(data_arr[0]) ;
                Name = data_arr[1] ;
                M1 = Integer.parseInt(data_arr[2]) ;
                M2 = Integer.parseInt(data_arr[3]) ;
                M3 = Integer.parseInt(data_arr[4]) ;

                total = M1 + M2 + M3 ;
                per = total / 3 ;

                System.out.println("\n Roll N0 :- " + Roll_N0 + ",\n Name :- " + Name + ",\n Marks 1 :- " + M1 + ",\n Marks 2 :- " + M2 + ",\n Marks 3 :- " + M3 + ",\n Total Marks :- " + total + ",\n Percentage :- " + per + ".");
            }
        }
        catch (Exception e) 
        {
            System.out.println(" Error While Reading File ");
        }
    }
}