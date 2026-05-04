

trigger LeaseTrigger on Lease_Agreement_Management__c (before insert) {

    for(Lease_Agreement_Management__c lease : Trigger.new) {

        if(lease.Status__c == null) {
            lease.Status__c = 'Draft';
        }
    }
}