class OddThread extends Thread
{
    int odd ;
    void OddThread()
    {
        odd = 0 ;
    }

    public void run()     
    {
        try 
        {

            while(odd <= 10)
            {
                if(odd % 2 != 0)
                {
                    System.out.println("\n Odd Number = " + odd);
                    Thread.sleep(500);
            
                }
                odd++ ;
            }
        } 
        catch (Exception e) 
        {
            System.out.println("\n Thread Sleep Fails");
        }
    }
}
class PrimeTread implements Runnable
{
    int value = 0 ;
    int found = 0;

    public void run() 
    {
        try 
        {
            while (value <= 50) 
            {
                Thread.sleep(500);

                if (value > 1) 
                {
                    boolean isPrime = true;

                    // Check divisibility from 2 up to value / 2
                    for (int i = 2; i <= value / 2; i++) 
                    {
                        if (value % i == 0) 
                        {
                            isPrime = false;
                            break; // Found a divisor, stop checking
                        }
                    }

                    if (isPrime) 
                    {
                        System.out.println("\n Prime Number = " + value);
                    }
                }

                value++; 
            }
        } 
        catch (InterruptedException e)
        {
            System.out.println("\nThread Sleep Fails");
            Thread.currentThread().interrupt(); 
        }
    }
}

class Program13
{
    public static void main(String[] args)
    {
        PrimeTread pt = new PrimeTread();
        OddThread ot = new OddThread() ;
        Thread t1 = new Thread(pt);

        ot.start();
        t1.start();
       
    }
}