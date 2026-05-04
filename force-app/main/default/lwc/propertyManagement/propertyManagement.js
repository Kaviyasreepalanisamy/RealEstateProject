import { LightningElement, wire } from 'lwc';
import { NavigationMixin } from 'lightning/navigation';
import getProperties from '@salesforce/apex/PropertyManagementController.getProperties';

export default class PropertyManagement extends NavigationMixin(LightningElement) {
    properties = [];
    error;

    @wire(getProperties)
    wiredProperties({ data, error }) {
        if (data) {
            this.properties = data;
            this.error = undefined;
        } else if (error) {
            this.error = error;
            this.properties = [];
        }
    }

    viewProperty(event) {
        const recordId = event.target.dataset.id;
        this[NavigationMixin.Navigate]({
            type: 'standard__recordPage',
            attributes: {
                recordId: recordId,
                objectApiName: 'Property_Management__c',
                actionName: 'view'
            }
        });
    }
}