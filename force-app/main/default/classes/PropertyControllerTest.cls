
@isTest
private class PropertyControllerTest {

    @isTest
    static void testGetProperties() {

        // Step 1: Create Test Data
        Property_Management__c p = new Property_Management__c(
            Name = 'Test Property',
            City__c = 'Chennai',
            Status__c = 'Available',
            Rent__c = 15000
        );
        insert p;

        // Step 2: Call Actual Method
        Test.startTest();

        List<Property_Management__c> result = PropertyController.getProperties();

        Test.stopTest();

        // Step 3: Verify Result
        System.assert(result.size() > 0, 'Properties should be returned');
        System.assertEquals('Test Property', result[0].Name);
    }
}