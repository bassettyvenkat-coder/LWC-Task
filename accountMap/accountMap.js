import { LightningElement, wire } from 'lwc';
import getAccountLocations from '@salesforce/apex/AccountMapController.getAccountLocations';

export default class AccountMap extends LightningElement {

    mapMarkers = [];

    @wire(getAccountLocations)
    wiredAccounts({ data, error }) {

        if (data) {

            this.mapMarkers = data.map(acc => ({
                location: {
                    Street: acc.BillingStreet,
                    City: acc.BillingCity,
                    State: acc.BillingState,
                    Country: acc.BillingCountry
                },

                title: acc.Name,

                description:
                    '<b>Account:</b> ' + acc.Name +
                    '<br/><b>City:</b> ' + (acc.BillingCity || '') +
                    '<br/><b>State:</b> ' + (acc.BillingState || ''),

                icon: 'standard:account'
            }));
        }
        else if (error) {
            console.error(error);
        }
    }
}