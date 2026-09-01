import java.util.*;

public class Matrix_ops
{
	public static void main(String args[])
	{
		Scanner scanner = new Scanner(System.in);

		int[][] a = new int[3][3];

        System.out.println();
		System.out.println(" ---Two Dimensional Array---");
        System.out.println();
		System.out.println(" Enter Elements For Matrix A :");

		for (int i = 0; i < 3; i++)
		{
			for (int j = 0; j < 3; j++)
			{
				System.out.print(" ");
				a[i][j] = scanner.nextInt();
			}
		}
		
		int[][] b = new int[3][3];

        System.out.println();
		System.out.println(" Enter Elements For Matrix B:");
        System.out.println();

		for (int i = 0; i < 3; i++)
		{
			for (int j = 0; j < 3; j++)
			{
				System.out.print(" ");
				b[i][j] = scanner.nextInt();
			}
		}
		
		int[][] c = new int[3][3];
		
        System.out.println();
		System.out.println(" Addition Of Matrix A & B:");
        System.out.println();

		for (int i = 0; i < 3; i++)
		{
			for (int j = 0; j < 3; j++)
			{
				
				c[i][j] += a[i][j] + b[i][j];
				System.out.print(" " + c[i][j]);
			}
			System.out.println();
		}
		
        System.out.println();
		System.out.println(" Subtraction Of Matrix A & B:");

		for (int i = 0; i < 3; i++)
		{
			for (int j = 0; j < 3; j++)
			{
				c[i][j] = a[i][j] - b[i][j];
				System.out.print(" " + c[i][j]);
			}
			System.out.println();
		}
		
        System.out.println();
		System.out.println(" Multiplication Of Matrix A & B:");

		for (int i = 0; i < 3; i++)
		{
			for (int j = 0; j < 3; j++)
			{
				c[i][j] = 0;
				for (int k = 0; k < 3; k++)
				{
					c[i][j] += a[i][k] * b[k][j];
				}
				System.out.print(" " + c[i][j]);
			}
			System.out.println();
		}
	}
}