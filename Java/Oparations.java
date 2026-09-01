import java.util.*;

class Utility{
	
	public static long fectorial(long value)
	{
		long fact = 1;
		for(long i=1; i <= value; i++){
				fact = fact * i;
		}
		return fact;
	}
	
	public static boolean isPrime(int value)
	{
		if(value <= 1){
			return false;
		}
		
		for(int i = 2; i <= value/2; i++){
			if(value % 2 == 0){
				return false;
			}
		}
		return true;
	}
	
	public static boolean isEven(long value)
	{
		return value % 2 == 0;
	}
	
	public static boolean isOdd(long value)
	{
		return value % 2 != 0;
	}
}

public class Oparations
{
	public static void main(String[] args)
	{

		Scanner sc = new Scanner(System.in);

		System.out.println();
		System.out.print("Enter A Number To Find Factorial = ");
		long fact = sc.nextLong();

		System.out.println();
		System.out.print("Enter A Number To Check Prime Number = ");
		int prime = sc.nextInt();

		System.out.println();
		System.out.print("Enter A Number To Check Even Number = ");
		long even = sc.nextLong();

		System.out.println();
		System.out.print("Enter A Number To Check Odd Number = ");
		long odd = sc.nextLong();

		Utility ut = new Utility();

		System.out.println();
		System.out.println(" Factorial Of " + fact + " = " + Utility.fectorial(fact));
		
		System.out.println();
		System.out.println(" Is Your Number Prime ? Ans :- " + Utility.isPrime(prime));
		
		System.out.println();
		System.out.println(" Is Your Number Even ? Ans :- " + Utility.isEven(even));
		
		System.out.println();
		System.out.println(" Is Your Number Odd ? Ans :- " + Utility.isOdd(odd));
	}
}