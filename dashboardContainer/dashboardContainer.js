import { LightningElement, wire } from 'lwc';
import getDashboardMetrics from '@salesforce/apex/DashboardController.getDashboardMetrics';

export default class DashboardContainer extends LightningElement {

    metrics;
    selectedStage = '';

    @wire(getDashboardMetrics, {
        stageName: '$selectedStage'
    })
    wiredMetrics({ data, error }) {

        if (data) {
            this.metrics = data;
        } else if (error) {
            console.error(error);
        }
    }

    handleStageChange(event) {

        // If filter returns "All", convert it to blank
        this.selectedStage =
            event.detail === 'All'
                ? ''
                : event.detail;

        console.log('Selected Stage:', this.selectedStage);

    }
}