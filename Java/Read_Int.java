class Read_Int
{
    public int[] sort(int[] num)
    {
        System.out.println();
        
        for (int i = 0; i < num.length - 1; i++) 
        {
            for (int j = 0; j < num.length - 1; j++) 
            {
                if (num[j] > num[j + 1]) 
                {
                    int temp = num[j];
                    num[j] = num[j + 1];
                    num[j + 1] = temp;
                }
            }
        }
        return num ;
    }

    public static void main(String[] args) 
    {

        int n = args.length ;

        if(n == 0)
        {
            System.out.println(" Please Enter Values From Command Line");
        }
        else
        {

            System.out.println();
            int[] arr_num = new int[n] ;

            for (int i = 0; i < n; i++) 
            {
                int num = Integer.parseInt(args[i]);

                arr_num[i] = num ;
            }

            System.out.println(" Array Elements");

            for (int i = 0; i < n; i++) 
            {
                System.out.print(" " + arr_num[i] + " ");
            }
            
            Read_Int arr_sort = new Read_Int();
            arr_sort.sort(arr_num);

            System.out.println();
            System.out.println();
            System.out.println(" Shorted Array Elements");
            
            for (int i = 0; i < n; i++) 
            {
                System.out.print(" " + arr_num[i] + " ");
            }


            System.out.println();
            System.out.println();
            System.out.println(" Minimum Number = " + arr_num[0]);
            System.out.println();
            System.out.println(" Minimum Number = " + arr_num[n - 1 ]);
        }
    }
}