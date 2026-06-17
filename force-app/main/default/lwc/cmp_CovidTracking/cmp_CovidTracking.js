import { LightningElement, wire } from 'lwc';
import getCovidTrackingData from '@salesforce/apex/CovidTracking_Handler.getCovidTrackingData';
import deleteRowRecord from '@salesforce/apex/CovidTracking_Handler.deleteRowRecord';
import {refreshApex} from '@salesforce/apex';

const actions = [
    { label: 'Delete', name: 'delete' }
];

const columns = [
    { label: 'dateChecked', fieldName: 'dateChecked__c' },
    { label: 'positive', fieldName: 'positive__c' },
    { label: 'negative', fieldName: 'negative__c' },
    { label: 'hospitalizedCurrently', fieldName: 'hospitalizedCurrently__c' },
    {
        type: 'action',
        typeAttributes: { rowActions: actions },
    }
]

export default class Cmp_CovidTracking extends LightningElement {
    columns = columns;
    data;
    response;

    @wire(getCovidTrackingData)
    wiredList(response){
        this.response = response;
        const {data, error} = response;
        if (data) {
            this.data = data;
            console.log('wire data: ', data);
        } else if(error){
            console.log('wire error: ', error)
        }
    }

    handleRowAction(e){
        const actionName = event.detail.action.name;
        const row = event.detail.row;

        if (actionName === 'delete') {
            deleteRowRecord({rowItem: row.Id})
            .then(() => {
                refreshApex(this.response);
                console.log('deleted row');
            })
            .catch(error => {
                console.log(error);
            });
        }
    }
}