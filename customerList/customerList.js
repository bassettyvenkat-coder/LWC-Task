import { LightningElement, wire } from 'lwc';

import getTopAccounts
from '@salesforce/apex/DashboardController.getTopAccounts';

export default class CustomerList extends LightningElement {

    accounts = [];

    @wire(getTopAccounts)
    wiredAccounts({ data, error }) {

        if (data) {

            this.accounts = data;

        }

        if (error) {

            console.error(error);

        }

    }

}