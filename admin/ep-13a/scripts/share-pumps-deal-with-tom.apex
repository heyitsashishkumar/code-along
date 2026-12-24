// Episode 12 part 3: a manual share of Brookfield Water - pumps with Tom Ashworth, Read Only (the
// video: the deal's Sharing, User, Tom Ashworth, Read Only, Save), made again after the owner change,
// because the owner change deleted Danny's first one. A manual share is a record (OpportunityShare
// with the row cause Manual).
// Run it AFTER scripts/give-pumps-deal-to-diane.apex: a later owner change deletes it again, by default.
// The deal and Tom are found by name. Salesforce lets a deal be shared only with someone who already
// reads its account: Tom does, through part 1's rule. Safe to run twice: an existing share is skipped.
// Run it from the ep-12c folder:
//   sf apex run --file scripts/share-pumps-deal-with-tom.apex

List<Opportunity> deals = [SELECT Id FROM Opportunity WHERE Name = 'Brookfield Water - pumps' ORDER BY CreatedDate LIMIT 1];
List<User> toms = [SELECT Id FROM User WHERE FirstName = 'Tom' AND LastName = 'Ashworth' AND IsActive = true];
if (deals.isEmpty() || toms.isEmpty()) {
    System.debug('There is no Brookfield Water - pumps deal or no Tom Ashworth in this org, so nothing was shared.');
    return;
}
Integer has = [SELECT COUNT() FROM OpportunityShare WHERE OpportunityId = :deals[0].Id AND UserOrGroupId = :toms[0].Id AND RowCause = 'Manual'];
if (has > 0) {
    System.debug('Already there, skipped: Brookfield Water - pumps is shared with Tom Ashworth by hand');
    return;
}
insert new OpportunityShare(OpportunityId = deals[0].Id, UserOrGroupId = toms[0].Id, OpportunityAccessLevel = 'Read', RowCause = 'Manual');
System.debug('Shared Brookfield Water - pumps with Tom Ashworth, Read Only');
