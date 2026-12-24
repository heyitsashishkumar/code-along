// Episode 13, part 1: the pumps deal's Max Discount is 30 percent.
// It finds the deal by name (never by ID) and sets the field once; a deal that already says 30
// is skipped, so running it twice is safe.
// Run it from the ep-13a folder, after the deploy (the field comes with it):
//   sf apex run --file scripts/set-max-discount.apex

List<Opportunity> deals = [SELECT Id, Max_Discount__c FROM Opportunity WHERE Name = 'Brookfield Water - pumps'];
if (deals.isEmpty()) {
    throw new IllegalArgumentException('No deal called Brookfield Water - pumps. Run add-deals.apex (and the scripts after it) first.');
}
if (deals[0].Max_Discount__c == 30) {
    System.debug('Already there, skipped: Max Discount is 30 percent');
} else {
    deals[0].Max_Discount__c = 30;
    update deals[0];
    System.debug('Brookfield Water - pumps: Max Discount set to 30 percent');
}
