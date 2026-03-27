public class InterestCalculationBatch implements Database.Batchable<sObject>{
    @InvocableMethod(label='Run Daily Interest Batch' description='Executes the daily interest calculation batch job')
    public static void runmyapex(){
        InterestCalculationBatch batch=new InterestCalculationBatch();
        Database.executeBatch(batch,200);
    }
    public Database.QueryLocator start(Database.BatchableContext jobid){
        return Database.getQueryLocator([select id, Current_Balance__c,Total_Interest__c,Interest_Rate__c from Financial_Account__c where Current_Balance__c > 0
                                         and Interest_Rate__c > 0]);
    }
    public void execute(Database.BatchableContext jobid,list<Financial_Account__c> findata){
        list<Financial_Account__c> updatefindata=new list<Financial_Account__c>();
        for(Financial_Account__c iteratefin:findata){
            iteratefin.Total_Interest__c+= ((iteratefin.Current_Balance__c) * (iteratefin.Interest_Rate__c/100)) / 365;
			updatefindata.add(iteratefin);
        }
        if(!updatefindata.isEmpty())
        update updatefindata;
    }
    public void finish(Database.BatchableContext jobid){
        System.debug('executed succesfully');
    }
    
}