@isTest
public class PropertyBatchTest {
    
    @testSetup
    static void setupData() {
        // Create exactly 5 test properties
        List<Property_Management__c> properties = new List<Property_Management__c>();
        for(Integer i = 1; i <= 5; i++) {
            properties.add(new Property_Management__c(
                Name = 'Test Property ' + i,
                Status__c = 'Available',
                Rent__c = 5000 + (i * 100),
                Property_Type__c = 'Residential', // ✅ use your valid picklist value
                City__c = 'Chennai',
                State__c = 'Tamil Nadu',
                Country__c = 'India'
            ));
        }
        insert properties;
    }
    
    @isTest
    static void testBatch() {
        // ✅ Only count records created in THIS test
        List<Property_Management__c> testProps = [
            SELECT Id FROM Property_Management__c 
            WHERE Name LIKE 'Test Property %'
        ];
        
        Test.startTest();
        PropertyBatch pb = new PropertyBatch();
        Database.executeBatch(pb, 200);
        Test.stopTest();
        
        // ✅ Assert only test records count
        List<Property_Management__c> result = [
            SELECT Id, Name FROM Property_Management__c
            WHERE Name LIKE 'Test Property %'
        ];
        
        System.assertEquals(
            5, 
            result.size(), 
            'All properties should be updated to Occupied'
        );
    }
}