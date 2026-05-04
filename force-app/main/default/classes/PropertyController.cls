public class PropertyController {

    @AuraEnabled(cacheable=true)
    public static List<Property_Management__c> getProperties() {
        return [
            SELECT Id, Name, City__c, Status__c, Rent__c, Image__c
            FROM Property_Management__c
        ];
    }
}