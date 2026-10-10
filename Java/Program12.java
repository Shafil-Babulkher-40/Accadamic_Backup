class UserDefineException 
{
    void checkVal(int val) throws NegativeValueException
    {
        if(val < 0)    
        {
            throw new NegativeValueException("\n ["+ val +"] Is Negative !! ") ;
        }
        System.out.println("\n ["+ val +"] Is Positive = " + val);
    }
}

class NegativeValueException extends Exception
{
    public NegativeValueException(String msg)
    {
        super(msg);
    }
}

class Program12
{
    public static void main(String[] args)
    {
        UserDefineException ude = new UserDefineException() ;
        int[] num = new int[args.length] ;
        
        for (int i = 0; i < args.length; i++) 
        {
            num[i] = Integer.parseInt(args[i]) ;
        }

        try
        {
            if (args.length == 0)
            {
                throw new Exception("\n Please Enter A Number Through Command Line");
            }
            else
            {
                for (int i = 0; i < args.length; i++) 
                {       
                    ude.checkVal(num[i]);
                }
            }
        }
        catch(NegativeValueException nve)
        {
            System.out.println(nve.getMessage());
        }
        catch(Exception e)
        {
            System.out.println(e.getMessage());
        }
        finally
        {
            System.out.print("\n\n Array Elements :- ");
            for (int i = 0; i < args.length; i++) 
            {
                System.out.print(" [" + num[i] + "] ");
            }
            System.out.println();
        }
    }
}