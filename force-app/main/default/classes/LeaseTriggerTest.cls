

@isTest
private class LeaseTriggerTest {

    @isTest
    static void testLeaseTrigger() {

        Lease_Agreement_Management__c lease = new Lease_Agreement_Management__c(
            Name = 'Test Lease'
        );

        Test.startTest();

        insert lease;

        Test.stopTest();

        Lease_Agreement_Management__c insertedLease = [
            SELECT Id, Name, Status__c
            FROM Lease_Agreement_Management__c
            WHERE Id = :lease.Id
        ];

        System.assertEquals(
            'Draft',
            insertedLease.Status__c,
            'Trigger should set default status'
        );
    }
}