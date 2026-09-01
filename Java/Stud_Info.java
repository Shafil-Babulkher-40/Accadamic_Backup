import java.util.*;

class Student
{
	String name;
	int rollno;
	float marks;
	
	void displaydetails()
    {
        
		System.out.println();
        System.out.println(" ----- Student Details -----");

		System.out.println();
		System.out.println(" Student Roll N0 = " + rollno);

		System.out.println();
		System.out.println(" Student Name = " + name);


		System.out.println();
		System.out.println(" Student Marks = " + marks);
	}
}

public class Stud_Info
{
	public static void main(String[] args)
    {
        Scanner sc = new Scanner(System.in);

		System.out.println();
        System.out.print(" Enter Student Name = ");
        String name = sc.nextLine();
        
		System.out.println();
        System.out.print(" Enter Student Roll N0 = ");
        int rollno = sc.nextInt();
        
		System.out.println();
        System.out.print(" Enter Student Marks = ");
        float marks = sc.nextFloat();

		Student stu = new Student();
		stu.name = name;
		stu.rollno = rollno;
		stu.marks = marks;
	
		stu.displaydetails();
	}
}