// Episode 12 part 1: the Service Hub picklist's values on the accounts the episode uses:
//   Brookfield Water      Manchester   (the video: Brookfield, Edit, Service Hub, Save)
//   Pennine Pumps         Manchester   (this folder only; the video never shows it)
//   Midway Cold Storage   Chicago      (scripts/add-midway.apex already sets it; this keeps it right)
// Deploy first: the Service Hub field comes with `sf project deploy start`.
// Accounts are found by name. Safe to run twice: it changes only what differs. An account that isn't
// in your org is skipped and the script says so.
// Run it from the ep-12a folder:
//   sf apex run --file scripts/set-service-hub.apex

Map<String, String> wanted = new Map<String, String>{
    'Brookfield Water' => 'Manchester',
    'Pennine Pumps' => 'Manchester',
    'Midway Cold Storage' => 'Chicago'
};
List<Account> toUpdate = new List<Account>();
Set<String> found = new Set<String>();
for (Account a : [SELECT Id, Name, Service_Hub__c FROM Account WHERE Name IN :wanted.keySet() ORDER BY CreatedDate]) {
    if (found.contains(a.Name)) {
        continue; // only the first account of each name
    }
    found.add(a.Name);
    if (a.Service_Hub__c == wanted.get(a.Name)) {
        System.debug('Already there, skipped: ' + a.Name + ' is ' + wanted.get(a.Name));
    } else {
        a.Service_Hub__c = wanted.get(a.Name);
        toUpdate.add(a);
        System.debug('Set Service Hub ' + wanted.get(a.Name) + ' on ' + a.Name);
    }
}
for (String name : wanted.keySet()) {
    if (!found.contains(name)) {
        System.debug('No account called ' + name + ' in this org, so it was skipped.');
    }
}
if (!toUpdate.isEmpty()) {
    update toUpdate;
}
