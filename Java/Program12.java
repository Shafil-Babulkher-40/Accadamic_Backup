class UserDefineException 
{
    void checkVal(int val) throws NegativeValueException
    {
        if(val < 0)    
        {
            throw new NegativeValueException("\n Value Is Negative !! ") ;
        }
        System.out.println("\n Value Is Valid = " + val);
        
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
        int num = Integer.parseInt(args[0]) ;

        try
        {
            ude.checkVal(num);
        }
        catch(NegativeValueException nve)
        {
            System.out.println(nve.getMessage());
        }
        finally
        {
            System.out.println("\n Program Terminated......");
        }
    }
}