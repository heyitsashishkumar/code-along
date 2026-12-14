// Episode 5 part 1's last Try it now card, as a script: Tom adds his own unit to Brookfield Water.
// Serial PX60-0417, Model PX-60. If you did that card as Tom, you already have it: skip this script.
// It adds the unit only if no unit has that serial number yet, so running it twice is safe.
//   sf apex run --file scripts/add-tom-unit.apex
List<Account> brookfield = [SELECT Id FROM Account WHERE Name = 'Brookfield Water' ORDER BY CreatedDate LIMIT 1];
if (brookfield.isEmpty()) {
    throw new IllegalArgumentException('No account called Brookfield Water.');
}
if ([SELECT COUNT() FROM Installed_Unit__c WHERE Serial_Number__c = 'PX60-0417'] > 0) {
    System.debug('Already there, skipped: PX60-0417');
} else {
    insert new Installed_Unit__c(Account__c = brookfield[0].Id, CurrencyIsoCode = 'GBP', Model__c = 'PX-60', Serial_Number__c = 'PX60-0417', Install_Date__c = Date.newInstance(2024, 3, 4), Warranty_End__c = Date.newInstance(2027, 3, 4));
    System.debug('Added the unit PX60-0417 to Brookfield Water');
}
