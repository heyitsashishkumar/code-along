// Episode 6 part 2's data, as a script: the sales processes and the two Opportunity record types are
// metadata (a deploy carries them), but which deal wears which record type is data. This script
//   - moves "Pennine Pumps - Manchester" from Brookfield Water to Pennine Pumps and makes it a Dealer Deal
//     (its Stage stays Prospecting: Dealer Sales has that stage), and
//   - makes "Brookfield Water - pumps" a Direct Deal.
// In the video you do both with Change Record Type on each deal. Run it after the deploy and after
// scripts/set-account-types.apex (Pennine Pumps has to exist):
//   sf apex run --file scripts/set-deal-types.apex
// Safe to run twice: it changes only what differs.

List<RecordType> rts = [SELECT Id, DeveloperName FROM RecordType WHERE SObjectType = 'Opportunity' AND DeveloperName IN ('Direct_Deal', 'Dealer_Deal')];
Map<String, Id> rt = new Map<String, Id>();
for (RecordType r : rts) { rt.put(r.DeveloperName, r.Id); }
if (rt.size() != 2) {
    throw new IllegalArgumentException('Opportunity has no Direct Deal and Dealer Deal record types yet. Deploy this folder first.');
}
List<Account> pennine = [SELECT Id FROM Account WHERE Name = 'Pennine Pumps' ORDER BY CreatedDate LIMIT 1];
if (pennine.isEmpty()) {
    throw new IllegalArgumentException('There is no Pennine Pumps yet. Run scripts/set-account-types.apex first (or make it as Tom, as in episode 6 part 1).');
}

List<Opportunity> deals = [SELECT Id, Name, AccountId, RecordTypeId, StageName FROM Opportunity WHERE Name IN ('Pennine Pumps - Manchester', 'Brookfield Water - pumps')];
List<Opportunity> changed = new List<Opportunity>();
for (Opportunity o : deals) {
    if (o.Name == 'Pennine Pumps - Manchester') {
        if (o.RecordTypeId != rt.get('Dealer_Deal') || o.AccountId != pennine[0].Id) {
            o.RecordTypeId = rt.get('Dealer_Deal');
            o.AccountId = pennine[0].Id;
            changed.add(o);
        }
    } else if (o.RecordTypeId != rt.get('Direct_Deal')) {
        o.RecordTypeId = rt.get('Direct_Deal');
        changed.add(o);
    }
}
if (changed.isEmpty()) {
    System.debug('Already there, skipped: the two deals have their record types');
} else {
    update changed;
    System.debug('Changed ' + changed.size() + ' deal(s). Pennine\'s is a Dealer Deal on Pennine Pumps, and Brookfield\'s is a Direct Deal');
}
