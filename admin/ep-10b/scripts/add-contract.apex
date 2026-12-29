// Episode 5 part 2's data, as a script, for the org you already have (a new org loads it with data/plan.json):
//   - price the two PX-60s, PX60-0388 and PX60-0417 (Tom's unit from part 1), at GBP 7,110 each,
//   - Tom's units PX60-0417 and PX60-0452 on Brookfield Water, if they aren't there (part 1's script adds PX60-0417),
//   - a Draft contract for Brookfield Water (start 1 Jan 2027, 12 months) covering U-00001 and the two priced PX-60s.
// Safe to run twice: it skips what is already there.
//   sf apex run --file scripts/add-contract.apex
List<Account> brookfield = [SELECT Id FROM Account WHERE Name = 'Brookfield Water' ORDER BY CreatedDate LIMIT 1];
if (brookfield.isEmpty()) {
    throw new IllegalArgumentException('No account called Brookfield Water.');
}
Id acc = brookfield[0].Id;
List<Installed_Unit__c> px = [SELECT Id, Purchase_Price__c FROM Installed_Unit__c WHERE Serial_Number__c IN ('PX60-0388', 'PX60-0417') AND Purchase_Price__c = null];
for (Installed_Unit__c u : px) { u.Purchase_Price__c = 7110; }
update px;
Set<String> have = new Set<String>();
for (Installed_Unit__c u : [SELECT Serial_Number__c FROM Installed_Unit__c]) { have.add(u.Serial_Number__c); }
List<Installed_Unit__c> add = new List<Installed_Unit__c>();
if (!have.contains('PX60-0417')) {
    add.add(new Installed_Unit__c(Account__c = acc, CurrencyIsoCode = 'GBP', Model__c = 'PX-60', Serial_Number__c = 'PX60-0417', Install_Date__c = Date.newInstance(2024, 3, 4), Warranty_End__c = Date.newInstance(2027, 3, 4), Purchase_Price__c = 7110));
}
if (!have.contains('PX60-0452')) {
    add.add(new Installed_Unit__c(Account__c = acc, CurrencyIsoCode = 'GBP', Model__c = 'PX-60', Serial_Number__c = 'PX60-0452', Install_Date__c = Date.newInstance(2025, 6, 10), Warranty_End__c = Date.newInstance(2028, 6, 10)));
}
insert add;
if ([SELECT COUNT() FROM Covered_Unit__c] > 0) {
    System.debug('Already there, skipped: the contract and its Covered Units');
} else {
    Contract c = new Contract(AccountId = acc, Status = 'Draft', StartDate = Date.newInstance(2027, 1, 1), ContractTerm = 12, CurrencyIsoCode = 'USD');
    insert c;
    List<Covered_Unit__c> cus = new List<Covered_Unit__c>();
    for (Installed_Unit__c u : [SELECT Id FROM Installed_Unit__c WHERE Serial_Number__c IN ('PX90-4471', 'PX60-0388', 'PX60-0417') ORDER BY Name]) {
        cus.add(new Covered_Unit__c(Contract__c = c.Id, Installed_Unit__c = u.Id));
    }
    insert cus;
    System.debug('Added a Draft contract covering ' + cus.size() + ' units');
}
