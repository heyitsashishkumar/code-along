// Episode 12 part 3: the deal Brookfield Water - pumps moves from Danny Reyes to Diane Foster, for good
// (the video: the deal's Change Owner, Diane Foster, Submit). It is a record update.
// Run it BEFORE the two team scripts and the share script: changing a deal's owner by default deletes
// its manual shares, which is part of what the episode teaches (a team can stay with the record).
// NEVER run an older folder's give-deals-their-owners.apex after this one: it gives the deal back to Danny.
// The deal and the person are found by name: no ID is typed in. Safe to run twice: if Diane already
// owns it, it says so. No email is sent. Run it from the ep-12c folder:
//   sf apex run --file scripts/give-pumps-deal-to-diane.apex

List<Opportunity> deals = [SELECT Id, OwnerId FROM Opportunity WHERE Name = 'Brookfield Water - pumps' ORDER BY CreatedDate LIMIT 1];
if (deals.isEmpty()) {
    throw new IllegalArgumentException('No deal called Brookfield Water - pumps. Run the earlier scripts first (see the README).');
}
List<User> dianes = [SELECT Id FROM User WHERE FirstName = 'Diane' AND LastName = 'Foster' AND IsActive = true];
if (dianes.isEmpty()) {
    System.debug('There is no Diane Foster in this org, so the deal was left alone (a Trailhead hands-on org has none: see the README).');
    return;
}
if (deals[0].OwnerId == dianes[0].Id) {
    System.debug('Already there, skipped: Diane Foster owns Brookfield Water - pumps');
    return;
}
deals[0].OwnerId = dianes[0].Id;
update deals;
System.debug('Gave Brookfield Water - pumps to Diane Foster');
