// Episode 12 part 1: Midway Cold Storage, a Chicago customer to test with. In the video Owen adds it
// (Accounts, New, Direct Customer) and gives it to Danny (Change Owner). It is a Direct Customer, owned
// by Danny Reyes, with Service Hub Chicago, and nothing else: no deal, no case, no contact.
// Deploy first: the Direct Customer record type and the Service Hub field come with `sf project deploy start`.
// Danny is found by name, the record type by its developer name: no ID is typed in.
// Safe to run twice: if there is already an account called Midway Cold Storage, it is skipped.
// If there is no Danny Reyes (a Trailhead hands-on org has none: see the README) the account is made
// and stays yours. No email is sent. Run it from the ep-12a folder:
//   sf apex run --file scripts/add-midway.apex

if ([SELECT COUNT() FROM Account WHERE Name = 'Midway Cold Storage'] > 0) {
    System.debug('Already there, skipped: Midway Cold Storage');
    return;
}
List<RecordType> rt = [SELECT Id FROM RecordType WHERE SObjectType = 'Account' AND DeveloperName = 'Direct_Customer'];
if (rt.isEmpty()) {
    throw new IllegalArgumentException('Account has no Direct Customer record type yet. Deploy this folder first.');
}
Account midway = new Account(Name = 'Midway Cold Storage', RecordTypeId = rt[0].Id, Service_Hub__c = 'Chicago');
List<User> dannys = [SELECT Id FROM User WHERE FirstName = 'Danny' AND LastName = 'Reyes' AND IsActive = true];
if (dannys.isEmpty()) {
    insert midway;
    System.debug('Added Midway Cold Storage (there is no Danny Reyes, so it stays with whoever ran this)');
} else {
    midway.OwnerId = dannys[0].Id;
    insert midway;
    System.debug('Added Midway Cold Storage, a Direct Customer owned by Danny Reyes');
}
