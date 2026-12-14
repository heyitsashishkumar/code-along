// Episode 5 part 1's second Try it now card, as a script: give every Installed Unit its customer.
// Salesforce refuses to turn Account into a master-detail field while a single unit has no Account
// ("Cannot add master-detail relationship due to existing data rows"), so run this first.
// It sets Account to Brookfield Water on every unit that has none, and skips the rest, so running it twice is safe.
//   sf apex run --file scripts/fill-accounts.apex
List<Account> brookfield = [SELECT Id FROM Account WHERE Name = 'Brookfield Water' ORDER BY CreatedDate LIMIT 1];
if (brookfield.isEmpty()) {
    throw new IllegalArgumentException('No account called Brookfield Water. Make it first (episode 2) or run sf data import tree --plan data/plan.json in a new org.');
}
List<Installed_Unit__c> empty = [SELECT Id FROM Installed_Unit__c WHERE Account__c = null];
for (Installed_Unit__c u : empty) {
    u.Account__c = brookfield[0].Id;
}
update empty;
System.debug('Gave ' + empty.size() + ' unit(s) the account Brookfield Water');
