public class TriggerEnrichCustomerDataProcess implements System.Schedulable {
    public void execute(System.SchedulableContext sc){
        Map<String, Object> inputs = new Map<String, Object>();
        Flow.Interview.Ticket_Trigger_Enrich_Customer_Data_Process myFlow = new Flow.Interview.Ticket_Trigger_Enrich_Customer_Data_Process(inputs);
        myFlow.start();

        // Find and delete the previous scheduled job
        List<CronTrigger> cronJobs = [SELECT Id, CronJobDetail.Name FROM CronTrigger WHERE CronJobDetail.Name = 'TriggerEnrichCustomerDataProcessScheduler' OR CronJobDetail.Name = 'TriggerEnrichCustomerDataProcessScheduler - next run'];
        for (CronTrigger cronJob : cronJobs) {
            System.abortJob(cronJob.Id);
        }

        String cronExpression = System.now().addMinutes(15).format('ss mm HH dd MM ? yyyy');
        system.debug('Expression :' +cronExpression);
        system.schedule('TriggerEnrichCustomerDataProcessScheduler - next run', cronExpression, new TriggerEnrichCustomerDataProcess());
    }
}