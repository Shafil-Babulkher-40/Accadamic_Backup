import java.util.Scanner;

class Matrix 
{
    private double[][] a;
    private int rows;
    private int columns;

    // Constructor
    Matrix(int rows, int columns) 
    {
        this.rows = rows;
        this.columns = columns;
        a = new double[rows][columns];
    }

    // Constructor using array
    Matrix(double[][] a) 
    {
        this.rows = a.length;
        this.columns = a[0].length;
        this.a = new double[rows][columns];

        for (int i = 0; i < rows; i++)
        {
            for (int j = 0; j < columns; j++) 
            {
                this.a[i][j] = a[i][j];
            }
        }
    }

    // Transpose
    public Matrix transpose() 
    {
        Matrix result = new Matrix(columns, rows);

        for (int i = 0; i < rows; i++) 
        {
            for (int j = 0; j < columns; j++)
            {
                result.a[j][i] = a[i][j];
            }
        }
        return result;
    }

    // Addition (Single parameter)
    public Matrix addition(Matrix m1) 
    {
        Matrix result = new Matrix(rows, columns);

        for (int i = 0; i < rows; i++) 
        {
            for (int j = 0; j < columns; j++) 
            {
                result.a[i][j] = a[i][j] + m1.a[i][j];
            }
        }
        return result;
    }

    // Addition of two matrices (Two parameters)
    public Matrix addition(Matrix m1, Matrix m2) 
    {
        Matrix result = new Matrix(m1.rows, m1.columns);

        for (int i = 0; i < m1.rows; i++) 
        {
            for (int j = 0; j < m1.columns; j++) 
            {
                result.a[i][j] = m1.a[i][j] + m2.a[i][j];
            }
        }
        return result;
    }

    // Subtraction (Single parameter)
    public Matrix subtraction(Matrix m1) 
    {
        Matrix result = new Matrix(rows, columns);

        for (int i = 0; i < rows; i++) 
        {
            for (int j = 0; j < columns; j++) 
            {
                result.a[i][j] = a[i][j] - m1.a[i][j];
            }
        }
        return result;
    }

    // Subtraction of two matrices (Two parameters)
    public Matrix subtraction(Matrix m1, Matrix m2) 
    {
        Matrix result = new Matrix(m1.rows, m1.columns);

        for (int i = 0; i < m1.rows; i++) 
        {
            for (int j = 0; j < m1.columns; j++) 
            {
                result.a[i][j] = m1.a[i][j] - m2.a[i][j];
            }
        }

        return result;
    }

    // Multiplication (Single parameter)
    public Matrix multiplication(Matrix m1) 
    {
        Matrix result = new Matrix(rows, m1.columns);

        for (int i = 0; i < rows; i++) 
        {
            for (int j = 0; j < m1.columns; j++) 
            {
                for (int k = 0; k < columns; k++) 
                {
                    result.a[i][j] = result.a[i][j] + a[i][k] * m1.a[k][j];
                }
            }
        }

        return result;
    }

    // Multiplication of two matrices (Two parameters)
    public Matrix multiplication(Matrix m1, Matrix m2) 
    {
        Matrix result = new Matrix(m1.rows, m2.columns);

        for (int i = 0; i < m1.rows; i++) 
        {
            for (int j = 0; j < m2.columns; j++) 
            {
                for (int k = 0; k < m1.columns; k++) 
                {
                    result.a[i][j] = result.a[i][j] + m1.a[i][k] * m2.a[k][j];
                }
            }
        }
        return result;
    }

    // Inverse - only for 2 x 2 matrix
    public Matrix inverse() 
    {
        if (rows != 2 || columns != 2) 
        {
            System.out.println("   [!] Inverse is only available for 2x2 matrices.");
            return null;
        }
        double determinant = (a[0][0] * a[1][1]) - (a[0][1] * a[1][0]);

        if (determinant == 0) 
        {
            System.out.println("   [!] Determinant is zero; inverse does not exist.");
            return null;
        }

        Matrix result = new Matrix(2, 2);
        result.a[0][0] = a[1][1] / determinant;
        result.a[0][1] = -a[0][1] / determinant;
        result.a[1][0] = -a[1][0] / determinant;
        result.a[1][1] = a[0][0] / determinant;

        return result;
    }

    // Display matrix with clean column formatting
    @Override
    public String toString() 
    {
        String result = "";

        for (int i = 0; i < rows; i++) 
        {
            for (int j = 0; j < columns; j++) 
            {
                result = result + a[i][j] + " ";
            }
            result = result + "\n";
        }
        return result;
    }
}

class MatrixInverse
{
    public static void main(String[] args) 
    {
        Scanner scanner = new Scanner(System.in);

        System.out.println("\n === MATRIX OPERATIONS ===");
        System.out.print("\n Enter Rows: ");
        int rows = scanner.nextInt();
        System.out.print("\n Enter Columns: ");
        int columns = scanner.nextInt();

        double[][] a = new double[rows][columns];
        double[][] b = new double[rows][columns];

        // Matrix A
        System.out.println("\n Enter Elements For Matrix A:");
        for (int i = 0; i < rows; i++) 
        {
            for (int j = 0; j < columns; j++) 
            {
                System.out.printf("  A[%d][%d]: ", i, j);
                a[i][j] = scanner.nextDouble();
            }
        }

        // Matrix B
        System.out.println("\n Enter elements for Matrix B:");

        for (int i = 0; i < rows; i++) 
        {
            for (int j = 0; j < columns; j++) 
            {
                System.out.printf("  B[%d][%d]: ", i, j);
                b[i][j] = scanner.nextDouble();
            }
        }

        // Create objects
        Matrix A = new Matrix(a);
        Matrix B = new Matrix(b);
        Matrix C = new Matrix(rows, columns); 

        // Display Inputs
        System.out.println("\n --- INPUTS ---");
        System.out.println("\n Matrix A:");
        System.out.print(A);

        System.out.println("\n Matrix B:");
        System.out.print(B);

        // Operations
        System.out.println("\n --- RESULTS ---");

        System.out.println("\n A + B (Single-parameter method):");
        System.out.println(A.addition(B));

        System.out.println("\n A + B (Two-parameter method):");
        System.out.println(C.addition(A, B));

        System.out.println("\n A - B (Single-parameter method):");
        System.out.print(A.subtraction(B));

        System.out.println("\n A - B (Two-parameter method):");
        System.out.print(C.subtraction(A, B));

        System.out.println("\n Transpose of A:");
        System.out.print(A.transpose());

        // Multiplication
        System.out.println("\n A * B:");
        if (columns == rows) 
        {
            System.out.println("Using single-parameter method:");
            System.out.print(A.multiplication(B));
            
            System.out.println("Using two-parameter method:");
            System.out.print(C.multiplication(A, B));
        } 
        else 
        {
            System.out.println("   [!] Multiplication not possible for these dimensions.\n");
        }

        // Inverse
        if (rows == 2 && columns == 2) 
        {
            System.out.println("\n Inverse of A:");
            Matrix inverse = A.inverse();
            if (inverse != null) 
            {
                System.out.print(inverse);
            }
        }

        System.out.println("=========================");
        scanner.close();
    }
}