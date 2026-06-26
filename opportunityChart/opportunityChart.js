import { LightningElement, api, wire } from 'lwc';

import getOpportunityStageData
from '@salesforce/apex/OpportunityChartController.getOpportunityStageData';

export default class OpportunityChart extends LightningElement {

    @api stageName;

    chartData=[];

    columns=[

        {
            label:'Stage',
            fieldName:'stage',
            type:'text'
        },
        {
            label:'Opportunity Count',
            fieldName:'count',
            type:'number'
        }
    ];

    @wire(getOpportunityStageData,
    {
        stageName:'$stageName'
    })
    wiredData({data,error}){

        if(data){

            this.chartData=data;
        }

        if(error){

            console.error(error);
        }
    }
}