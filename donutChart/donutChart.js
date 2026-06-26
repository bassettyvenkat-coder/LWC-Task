import { LightningElement, api, wire } from 'lwc';
import getStageSummary from '@salesforce/apex/DashboardController.getStageSummary';

export default class DonutChart extends LightningElement {

    @api stageName;

    segments = [];
    total = 0;

    @wire(getStageSummary, {
        stageName: '$stageName'
    })
    wiredData({ data, error }) {

        if (data) {
            this.prepareChart(data);
        } else if (error) {
            console.error(error);
        }
    }

    prepareChart(data) {

        this.total = 0;

        data.forEach(item => {
            this.total += Number(item.count);
        });

        if (this.total === 0) {
            this.segments = [];
            return;
        }

        let cumulative = 0;

        const colors = [
            '#4CAF50',
            '#4A86E8',
            '#FF9800',
            '#9C27B0',
            '#E91E63',
            '#29B6F6',
            '#795548',
            '#607D8B',
            '#3F51B5',
            '#8BC34A'
        ];

        this.segments = data.map((item, index) => {

            const count = Number(item.count);

            const percent = (count / this.total) * 100;

            const dashArray = `${percent} ${100 - percent}`;

            const dashOffset = 25 - cumulative;

            cumulative += percent;

            return {

                stage: item.stage,

                count: count,

                percent: percent.toFixed(1),

                color: colors[index % colors.length],

                dashArray: dashArray,

                offset: dashOffset,

                dotStyle: `background-color:${colors[index % colors.length]};`

            };

        });

    }

}