import { LightningElement } from 'lwc';

export default class DashboardFilters extends LightningElement {

    selectedStage='';

    stageOptions=[

        {label:'All',value:''},
        {label:'Prospecting',value:'Prospecting'},
        {label:'Qualification',value:'Qualification'},
        {label:'Needs Analysis',value:'Needs Analysis'},
        {label:'Value Proposition',value:'Value Proposition'},
        {label:'Negotiation/Review',value:'Negotiation/Review'},
        {label:'Closed Won',value:'Closed Won'}
    ];

    handleChange(event){

        this.selectedStage = event.target.value;

        this.dispatchEvent(
            new CustomEvent(
                'stagechange',
                {
                    detail:this.selectedStage
                }
            )
        );
    }
}