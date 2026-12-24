// Episode 12: who can read and edit what, asked of Salesforce's own access check (UserRecordAccess).
// Nobody logs in as anyone and nothing changes: it only reads. For Tom, Danny, Diane and Lena, it prints
// what each can do on the accounts Brookfield Water, Pennine Pumps and Midway Cold Storage, on every
// deal and on every case: none, READ, or EDIT (the access level in brackets, like Read or All).
// It also prints the org-wide defaults for accounts and deals. Nothing is looked up by ID.
// Run it from the ep-12a folder (after the recalculation has finished, a minute after the Private change):
//   sf apex run --file scripts/check-access.apex
// Read the lines that say ACCESS in the log. A person who isn't in your org is skipped.

Map<Id, String> records = new Map<Id, String>();
for (Account a : [SELECT Id, Name FROM Account WHERE Name IN ('Brookfield Water', 'Pennine Pumps', 'Midway Cold Storage')]) {
    records.put(a.Id, 'Account ' + a.Name);
}
for (Opportunity o : [SELECT Id, Name FROM Opportunity]) {
    records.put(o.Id, 'Deal ' + o.Name);
}
for (Case c : [SELECT Id, Subject FROM Case]) {
    records.put(c.Id, 'Case ' + c.Subject);
}
for (String first : new List<String>{ 'Tom', 'Danny', 'Diane', 'Lena' }) {
    List<User> found = [SELECT Id, Name FROM User WHERE FirstName = :first AND IsActive = true LIMIT 1];
    if (found.isEmpty()) {
        System.debug('ACCESS ' + first + ': not active in this org, skipped');
        continue;
    }
    List<String> lines = new List<String>();
    for (UserRecordAccess r : [SELECT RecordId, HasReadAccess, HasEditAccess, MaxAccessLevel FROM UserRecordAccess WHERE UserId = :found[0].Id AND RecordId IN :records.keySet()]) {
        lines.add(records.get(r.RecordId) + ': ' + (r.HasEditAccess ? 'EDIT' : (r.HasReadAccess ? 'READ' : 'none')) + ' (' + r.MaxAccessLevel + ')');
    }
    lines.sort();
    System.debug('ACCESS ' + found[0].Name + ' | ' + String.join(lines, ' | '));
}
Organization org = [SELECT DefaultAccountAccess, DefaultOpportunityAccess, DefaultCaseAccess FROM Organization];
System.debug('DEFAULTS accounts ' + org.DefaultAccountAccess + ', deals ' + org.DefaultOpportunityAccess + ', cases ' + org.DefaultCaseAccess);
