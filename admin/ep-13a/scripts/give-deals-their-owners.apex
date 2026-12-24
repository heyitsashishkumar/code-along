// Episode 10 part 1: who owns which deal. In the video you do this by clicks (the deal's
// "Show more actions", "Change Owner"). Records aren't metadata, so a script does it here:
//   1. "Brookfield Water - pumps" is given to Danny Reyes (the admin made it, so the admin owns it).
//   2. A new deal "Brookfield Water - Lakeside plant" is added to Brookfield Water: Direct Deal,
//      Stage Prospecting, Close Date 31 March 2027, USD 400,000.00. It is given to Diane Foster.
// It finds the users and the account by NAME, never by Id, and sends no email (changing an owner in a script never does). "Pennine Pumps -
// Manchester" stays the admin's. Safe to run twice: it changes only what differs.
// Deploy this folder first (the deal's record type is metadata), and run scripts/add-danny-diane.apex
// and scripts/set-deal-types.apex before it. Run it from the ep-10a folder:
//   sf apex run --file scripts/give-deals-their-owners.apex
// WARNING for ep-12c: this copy never takes the pumps deal back from Diane. From episode 12 part 3 on,
// Diane owns it, so this script leaves its owner alone and says so.
// If there is no Danny or no Diane in your org (a Trailhead hands-on org has neither: see the
// README), it changes nothing and says so.

List<User> danny = [SELECT Id FROM User WHERE FirstName = 'Danny' AND LastName = 'Reyes'];
List<User> diane = [SELECT Id FROM User WHERE FirstName = 'Diane' AND LastName = 'Foster'];
if (danny.isEmpty() || diane.isEmpty()) {
    System.debug('There is no Danny Reyes or no Diane Foster in this org, so no deal was given to anyone. Run scripts/add-danny-diane.apex first (see the README).');
    return;
}
List<Account> brookfield = [SELECT Id FROM Account WHERE Name = 'Brookfield Water' ORDER BY CreatedDate LIMIT 1];
if (brookfield.isEmpty()) {
    throw new IllegalArgumentException('No account called Brookfield Water. Follow the new-org steps in the README first.');
}
List<RecordType> rts = [SELECT Id FROM RecordType WHERE SObjectType = 'Opportunity' AND DeveloperName = 'Direct_Deal'];
if (rts.isEmpty()) {
    throw new IllegalArgumentException('Opportunity has no Direct Deal record type yet. Deploy this folder first: sf project deploy start');
}

List<Opportunity> pumps = [SELECT Id, OwnerId FROM Opportunity WHERE Name = 'Brookfield Water - pumps' ORDER BY CreatedDate LIMIT 1];
if (pumps.isEmpty()) {
    throw new IllegalArgumentException('No deal called Brookfield Water - pumps. Run scripts/add-deals.apex first.');
}
List<Opportunity> toSave = new List<Opportunity>();
Boolean pumpsLeftWithDiane = false;
if (pumps[0].OwnerId == diane[0].Id) {
    pumpsLeftWithDiane = true;
    System.debug('Left alone: Brookfield Water - pumps is Diane Foster\'s (episode 12 part 3), so it was not given back to Danny.');
} else if (pumps[0].OwnerId != danny[0].Id) {
    pumps[0].OwnerId = danny[0].Id;
    toSave.add(pumps[0]);
}

List<Opportunity> lakeside = [SELECT Id, OwnerId FROM Opportunity WHERE Name = 'Brookfield Water - Lakeside plant' ORDER BY CreatedDate LIMIT 1];
if (lakeside.isEmpty()) {
    Opportunity o = new Opportunity(
        Name = 'Brookfield Water - Lakeside plant',
        AccountId = brookfield[0].Id,
        RecordTypeId = rts[0].Id,
        StageName = 'Prospecting',
        CloseDate = Date.newInstance(2027, 3, 31),
        Amount = 400000,
        OwnerId = diane[0].Id
    );
    o.put('CurrencyIsoCode', 'USD');
    toSave.add(o);
} else if (lakeside[0].OwnerId != diane[0].Id) {
    lakeside[0].OwnerId = diane[0].Id;
    toSave.add(lakeside[0]);
}

if (toSave.isEmpty()) {
    if (pumpsLeftWithDiane) {
        System.debug('Already there, skipped: Diane owns both Brookfield deals');
    } else {
        System.debug('Already there, skipped: Danny owns Brookfield Water - pumps and Diane owns Brookfield Water - Lakeside plant');
    }
} else {
    upsert toSave;
    System.debug('Done: ' + toSave.size() + ' change(s). Diane Foster owns Brookfield Water - Lakeside plant; ' + (pumpsLeftWithDiane ? 'the pumps deal was left with Diane.' : 'Danny Reyes owns Brookfield Water - pumps.'));
}
