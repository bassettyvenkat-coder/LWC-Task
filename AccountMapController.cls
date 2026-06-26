public with sharing class AccountMapController {

    @AuraEnabled(cacheable=true)
    public static List<Account> getAccountLocations() {

        return [

            SELECT Id,
                   Name,
                   BillingStreet,
                   BillingCity,
                   BillingState,
                   BillingCountry
            FROM Account
            WHERE BillingCity != null
            LIMIT 100
        ];
    }
}