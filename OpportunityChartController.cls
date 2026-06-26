public with sharing class OpportunityChartController {

    @AuraEnabled(cacheable=true)
    public static List<StageWrapper> getOpportunityStageData(String stageName){

        String query =
            'SELECT StageName, Count(Id) total ' +
            'FROM Opportunity';

        if(String.isNotBlank(stageName)){
            query += ' WHERE StageName = :stageName';
        }

        query +=
            ' GROUP BY StageName';

        AggregateResult[] results =
            Database.query(query);

        List<StageWrapper> wrappers =
            new List<StageWrapper>();

        for(AggregateResult ar : results){

            StageWrapper sw =
                new StageWrapper();

            sw.stage =
                String.valueOf(ar.get('StageName'));

            sw.count =
                Integer.valueOf(ar.get('total'));

            wrappers.add(sw);
        }

        return wrappers;
    }

    public class StageWrapper{

        @AuraEnabled
        public String stage;

        @AuraEnabled
        public Integer count;
    }
}