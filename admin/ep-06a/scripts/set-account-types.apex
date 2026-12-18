// Episode 6 part 1's data, as a script: the two record types are metadata (a deploy carries them), but
// which record each account wears is data. This script
//   - makes Brookfield Water a Direct Customer with Type Customer (Setup's Change Record Type, then Type), and
//   - makes Pennine Pumps a Dealer with Type Reseller, phone 0161 496 0731, in pounds (GBP), owned by Tom
//     (what Tom does in the video: Accounts, New, Dealer, Next).
// Run it after the deploy, after scripts/add-users.apex (Tom has to exist) and, in a new org, after the load:
//   sf apex run --file scripts/set-account-types.apex
// Safe to run twice: it changes only what differs, and never makes a second Pennine Pumps.

List<RecordType> rts = [SELECT Id, DeveloperName FROM RecordType WHERE SObjectType = 'Account' AND DeveloperName IN ('Direct_Customer', 'Dealer')];
Map<String, Id> rt = new Map<String, Id>();
for (RecordType r : rts) { rt.put(r.DeveloperName, r.Id); }
if (rt.size() != 2) {
    throw new IllegalArgumentException('Account has no Direct Customer and Dealer record types yet. Deploy this folder first.');
}
List<User> toms = [SELECT Id FROM User WHERE FirstName = 'Tom' AND LastName = 'Ashworth' AND IsActive = true];
if (toms.isEmpty()) {
    throw new IllegalArgumentException('There is no Tom Ashworth yet. Run scripts/add-users.apex first (or add Tom by hand, as in episode 2).');
}

List<Account> brookfield = [SELECT Id, RecordTypeId, Type FROM Account WHERE Name = 'Brookfield Water' ORDER BY CreatedDate LIMIT 1];
if (brookfield.isEmpty()) {
    throw new IllegalArgumentException('No account called Brookfield Water.');
}
if (brookfield[0].RecordTypeId == rt.get('Direct_Customer') && brookfield[0].Type == 'Customer') {
    System.debug('Already there, skipped: Brookfield Water is a Direct Customer');
} else {
    brookfield[0].RecordTypeId = rt.get('Direct_Customer');
    brookfield[0].Type = 'Customer';
    update brookfield;
    System.debug('Made Brookfield Water a Direct Customer, Type Customer');
}

if ([SELECT COUNT() FROM Account WHERE Name = 'Pennine Pumps'] > 0) {
    System.debug('Already there, skipped: Pennine Pumps');
} else {
    insert new Account(Name = 'Pennine Pumps', RecordTypeId = rt.get('Dealer'), Type = 'Reseller', Phone = '0161 496 0731', CurrencyIsoCode = 'GBP', OwnerId = toms[0].Id);
    System.debug('Added Pennine Pumps, a Dealer owned by Tom');
}
