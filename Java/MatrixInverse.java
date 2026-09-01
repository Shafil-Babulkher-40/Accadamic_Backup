import java.util.Scanner;

class Matrix
{
    private double[][] arr ;
    private int rows, columns ;

    // Default Constructor
    Matrix()
    {
        this.rows = 2 ;
        this.columns = 2 ;

        this.arr = new double[rows][columns];
    }

    // Constructor 1
    Matrix(int x, int y)
    {
        this.rows = x ;
        this.columns = y ;

        this.arr = new double[rows][columns];
    }

    public int getRow()
    {
        return this.rows ;
    }

    public int getCol()
    {
        return this.columns ;
    }

    // 1. public matrix transpose
    public void Matrix_transpose()
    {

    }

    // 2. public matrix addtion(matrix m1)
    public void Matrix_Addition(double[][] mtr)
    {
        for (int i = 0; i < rows; i++)
		{
			for (int j = 0; j < columns; j++)
			{
				arr[i][j] = mtr[i][j] + mtr[i][j];
				System.out.print(" " + arr[i][j]);
			}
			System.out.println();
		}
    }

    // 3. public matrix addtion(matrix m1, matrix m2)
    public void Matrix_Addition(double[][] arr1, double[][] arr2)
    {
        for (int i = 0; i < rows; i++)
		{
			for (int j = 0; j < columns; j++)
			{
				arr[i][j] = arr1[i][j] + arr2[i][j];
				System.out.print(" " + arr[i][j]);
			}
			System.out.println();
		}
    }

    // 4. public matrix subtraction(matrix m1)
    public void Matrix_Subtraction(double[][]  arr1)
    {
        for (int i = 0; i < rows; i++)
		{
			for (int j = 0; j < columns; j++)
			{
				arr[i][j] = arr1[i][j] - arr1[i][j];
				System.out.print(" " + arr[i][j]);
			}
			System.out.println();
		}
    }

    // 5. public matrix subtraction(matrix m1, matrix m2)
    public void Matrix_Subtraction(double[][]  arr1, double[][]  arr2)
    {
        for (int i = 0; i < rows; i++)
		{
			for (int j = 0; j < columns; j++)
			{
				arr[i][j] = arr1[i][j] - arr2[i][j];
				System.out.print(" " + arr[i][j]);
			}
			System.out.println();
		}
    }

    // 6. public matrix multiplication(matrix m1)
    public void Matrix_Multiplication(double[][]  arr1)
    {
        for (int i = 0; i < rows; i++)
		{
			for (int j = 0; j < columns; j++)
			{
				arr[i][j] = 0;
				for (int k = 0; k < columns; k++)
				{
					arr[i][j] += arr1[i][k] * arr1[k][j];
				}
				System.out.print(" " + arr[i][j]);
			}
			System.out.println();
		}
    }

    // 7. public matrix multiplication(matrix m1, matrix m2)
    public void Matrix_Multiplication(double[][]  arr1, double[][]  arr2)
    {
        for (int i = 0; i < rows; i++)
		{
			for (int j = 0; j < columns; j++)
			{
				arr[i][j] = 0;
				for (int k = 0; k < columns; k++)
				{
					arr[i][j] += arr1[i][k] * arr2[k][j];
				}
				System.out.print(" " + arr[i][j]);
			}
			System.out.println();
		}
    }

    // 8.  public string toString()
    //public  
    
}

class MatrixInverse
{
    public static void main(String[] args) 
    {
        Scanner sc = new Scanner(System.in);
        Matrix mtrx = new Matrix();

        // System.out.println("\n Enter rows of matrix = ");
        int rw = mtrx.getRow();
        
        // System.out.println("\n Enter columns of matrix = ");
        int clm = mtrx.getCol();

        // mtrx.Matrix(rw, clm);

        double[][] arr1, arr2 ;
        arr1 = new double[rw][clm];
        arr2 = new double[rw][clm];

        System.out.println();
		System.out.println(" ---Two Dimensional Array---");
        System.out.println();
		System.out.println(" Enter Elements For Matrix A :");

		for (int i = 0; i < rw; i++)
		{
			for (int j = 0; j < clm; j++)
			{
				System.out.print(" ");
				arr1[i][j] = sc.nextInt();
			}
		}

        System.out.println();
		System.out.println(" Enter Elements For Matrix B:");
        System.out.println();

		for (int i = 0; i < rw; i++)
		{
			for (int j = 0; j < clm; j++)
			{
				System.out.print(" ");
				arr2[i][j] = sc.nextInt();
			}
		}

        System.out.println("\n Matrx 1 :");
        for (int i = 0; i < rw; i++)
		{
			for (int j = 0; j < clm; j++)
			{
				System.out.print(" " + arr1[i][j]);
			}
            System.out.println();
		}

        System.out.println("\n Matrx 2 :");
        System.out.println();

        for (int i = 0; i < rw; i++)
		{
			for (int j = 0; j < clm; j++)
			{
				System.out.print(" " + arr2[i][j]);
			}
            System.out.println();
		}

        System.out.println(" Addition Of Matrix (with only one matrix):");
        mtrx.Matrix_Addition(arr1) ;

        System.out.println(" Addition Of Matrix (with both matrix):");
        mtrx.Matrix_Addition(arr1, arr2) ;

        System.out.println(" Subtraction Of Matrix (with only one matrix):");
        mtrx.Matrix_Subtraction(arr1) ;

        System.out.println(" Subtraction Of Matrix (with both matrix):");
        mtrx.Matrix_Subtraction(arr1, arr2) ;

        System.out.println(" Multiplication Of Matrix (with only one matrix):");
        mtrx.Matrix_Multiplication(arr1) ;

        System.out.println(" Multiplication Of Matrix (with both matrix):");
        mtrx.Matrix_Multiplication(arr1, arr2) ;


    }
}