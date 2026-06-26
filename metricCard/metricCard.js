import { LightningElement, api } from 'lwc';

export default class MetricCard extends LightningElement {

    @api title;

    @api value;

    @api iconName;

    @api color = 'blue';

    @api trend = 12;

    get formattedValue() {

        if (this.title === 'Revenue') {

            return '$' + Number(this.value || 0).toLocaleString();

        }

        return this.value;

    }

    get cardClass() {

        return 'metricCard ' + this.color;

    }

}