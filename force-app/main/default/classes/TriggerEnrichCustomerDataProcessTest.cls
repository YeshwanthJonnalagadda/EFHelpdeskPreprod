@isTest
public class TriggerEnrichCustomerDataProcessTest {

    @isTest
    public static void test1(){
        TriggerEnrichCustomerDataProcess t1 = new TriggerEnrichCustomerDataProcess();
        String cronExp = '0 0 12 1 * ?';

        test.StartTest();
        String jobID = system.schedule('Testing TriggerEnrichCustomerDataProcess', cronExp, t1);
        test.StopTest();

        System.assert(jobID <> Null, 'The scheduled job ID is null.  No scheduled Job was created.');

    }
}