public class PropertyBatch implements Database.Batchable<sObject> {

    public Database.QueryLocator start(Database.BatchableContext bc) {
        return Database.getQueryLocator('SELECT Id, Name, Status__c FROM Property_Management__c');
    }

    public void execute(Database.BatchableContext bc, List<Property_Management__c> scope) {
        for(Property_Management__c prop : scope) {
            // Example: Update status or perform logic
            if(prop.Status__c == 'Available') {
                prop.Status__c = 'Occupied';
            }
        }
        update scope;
    }

    public void finish(Database.BatchableContext bc) {
        // Optional finish logic
    }
}