public with sharing class DashboardController {

    //===========================================================
    // Dashboard Wrapper
    //===========================================================

    public class DashboardWrapper {

        @AuraEnabled
        public Integer totalAccounts;

        @AuraEnabled
        public Integer totalOpportunities;

        @AuraEnabled
        public Integer openOpportunities;

        @AuraEnabled
        public Decimal totalRevenue;
    }

    //===========================================================
    // Stage Summary
    //===========================================================

    public class StageSummary {

        @AuraEnabled
        public String stage;

        @AuraEnabled
        public Integer count;
    }

    //===========================================================
    // Account Wrapper
    //===========================================================

    public class AccountWrapper {

        @AuraEnabled
        public String accountName;

        @AuraEnabled
        public String city;

        @AuraEnabled
        public String state;

        @AuraEnabled
        public String type;
    }

    //===========================================================
    // Dashboard Metrics
    //===========================================================

    @AuraEnabled(cacheable=true)
    public static DashboardWrapper getDashboardMetrics(String stageName){

        DashboardWrapper wrapper = new DashboardWrapper();

        wrapper.totalAccounts =
            [SELECT COUNT() FROM Account];

        if(String.isBlank(stageName)){

            wrapper.totalOpportunities =
                [SELECT COUNT()
                 FROM Opportunity];

            wrapper.openOpportunities =
                [SELECT COUNT()
                 FROM Opportunity
                 WHERE IsClosed = FALSE];

            AggregateResult ar =
                [SELECT SUM(Amount) total
                 FROM Opportunity];

            wrapper.totalRevenue =
                (Decimal)ar.get('total');

        }
        else{

            wrapper.totalOpportunities =
                [SELECT COUNT()
                 FROM Opportunity
                 WHERE StageName = :stageName];

            wrapper.openOpportunities =
                [SELECT COUNT()
                 FROM Opportunity
                 WHERE IsClosed = FALSE
                 AND StageName = :stageName];

            AggregateResult ar =
                [SELECT SUM(Amount) total
                 FROM Opportunity
                 WHERE StageName = :stageName];

            wrapper.totalRevenue =
                (Decimal)ar.get('total');
        }

        return wrapper;
    }

    //===========================================================
    // Donut & Horizontal Chart
    //===========================================================

    @AuraEnabled(cacheable=true)
    public static List<StageSummary> getStageSummary(String stageName){

        List<AggregateResult> ars;

        if(String.isBlank(stageName)){

            ars = [

                SELECT StageName,
                       COUNT(Id) cnt
                FROM Opportunity
                WHERE StageName != NULL
                GROUP BY StageName
                ORDER BY COUNT(Id) DESC

            ];

        }
        else{

            ars = [

                SELECT StageName,
                       COUNT(Id) cnt
                FROM Opportunity
                WHERE StageName = :stageName
                GROUP BY StageName

            ];

        }

        List<StageSummary> result =
            new List<StageSummary>();

        for(AggregateResult ar : ars){

            StageSummary s = new StageSummary();

            s.stage = (String)ar.get('StageName');
            s.count = (Integer)ar.get('cnt');

            result.add(s);
        }

        return result;
    }

    //===========================================================
    // Opportunity Summary
    //===========================================================

    @AuraEnabled(cacheable=true)
    public static List<Map<String,Object>> getOpportunitySummary(String stageName){

        List<Map<String,Object>> chartData =
            new List<Map<String,Object>>();

        List<AggregateResult> results;

        if(String.isBlank(stageName)){

            results = [

                SELECT StageName,
                       COUNT(Id) cnt
                FROM Opportunity
                GROUP BY StageName

            ];

        }
        else{

            results = [

                SELECT StageName,
                       COUNT(Id) cnt
                FROM Opportunity
                WHERE StageName = :stageName
                GROUP BY StageName

            ];

        }

        for(AggregateResult ar : results){

            chartData.add(

                new Map<String,Object>{

                    'label' => (String)ar.get('StageName'),
                    'value' => (Integer)ar.get('cnt')

                }

            );
        }

        return chartData;
    }

    //===========================================================
    // Top Accounts
    //===========================================================

    @AuraEnabled(cacheable=true)
    public static List<AccountWrapper> getTopAccounts(){

        List<AccountWrapper> accountList =
            new List<AccountWrapper>();

        for(Account acc : [

            SELECT Id,
                   Name,
                   BillingCity,
                   BillingState,
                   Type
            FROM Account
            ORDER BY CreatedDate DESC
            LIMIT 10

        ]){

            AccountWrapper wrapper =
                new AccountWrapper();

            wrapper.accountName = acc.Name;
            wrapper.city = acc.BillingCity;
            wrapper.state = acc.BillingState;
            wrapper.type = acc.Type;

            accountList.add(wrapper);
        }

        return accountList;
    }

    //===========================================================
    // Opportunity Chart Data
    //===========================================================

    @AuraEnabled(cacheable=true)
    public static List<AggregateResult> getOpportunityChartData(String stageName){

        if(String.isBlank(stageName)){

            return [

                SELECT StageName,
                       COUNT(Id) total
                FROM Opportunity
                GROUP BY StageName

            ];

        }

        return [

            SELECT StageName,
                   COUNT(Id) total
            FROM Opportunity
            WHERE StageName = :stageName
            GROUP BY StageName

        ];
    }
}