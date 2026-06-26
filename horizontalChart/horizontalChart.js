import { LightningElement, api, wire } from 'lwc';

import getStageSummary
from '@salesforce/apex/DashboardController.getStageSummary';

export default class HorizontalChart extends LightningElement {

    @api stageName;

    chartData = [];

    @wire(getStageSummary, {
        stageName: '$stageName'
    })
    wiredData({ data, error }) {

        if (data) {

            let total = 0;

            data.forEach(item => {
                total += item.count;
            });

            const colors = [
                '#4CAF50',
                '#2196F3',
                '#FF9800',
                '#9C27B0',
                '#E91E63',
                '#00BCD4',
                '#795548',
                '#607D8B'
            ];

            this.chartData = data.map((item, index) => {

                const percent =
                    total > 0
                        ? Math.round((item.count / total) * 100)
                        : 0;

                return {

                    stage: item.stage,

                    count: item.count,

                    percent: percent,

                    style:
                        `width:${percent}%;background:${colors[index]};`

                };

            });

        }

        if (error) {

            console.error(error);

        }

    }

}