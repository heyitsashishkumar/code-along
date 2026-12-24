// Episode 12 part 3: Tom Ashworth on Brookfield Water's account team (the video: Brookfield Water,
// Account Team, Add Team Members):
//   Team Role Pre-Sales Consultant · Account Access Read/Write · Case Access Read Only · Opportunity Access Private
// A team member is a record, not metadata. Deploy first: it switches Account Teams on.
// The account and Tom are found by name. Safe to run twice: if Tom is already on the team, it says so.
// No email is sent. Run it from the ep-12c folder:
//   sf apex run --file scripts/add-tom-to-brookfield-team.apex

List<Account> brookfield = [SELECT Id FROM Account WHERE Name = 'Brookfield Water' ORDER BY CreatedDate LIMIT 1];
List<User> toms = [SELECT Id FROM User WHERE FirstName = 'Tom' AND LastName = 'Ashworth' AND IsActive = true];
if (brookfield.isEmpty() || toms.isEmpty()) {
    System.debug('There is no Brookfield Water or no Tom Ashworth in this org, so nobody was added.');
    return;
}
Integer has = [SELECT COUNT() FROM AccountTeamMember WHERE AccountId = :brookfield[0].Id AND UserId = :toms[0].Id];
if (has > 0) {
    System.debug('Already there, skipped: Tom Ashworth is on Brookfield Water\'s account team');
    return;
}
insert new AccountTeamMember(AccountId = brookfield[0].Id, UserId = toms[0].Id, TeamMemberRole = 'Pre-Sales Consultant',
    AccountAccessLevel = 'Edit', CaseAccessLevel = 'Read', OpportunityAccessLevel = 'None');
System.debug('Added Tom Ashworth to Brookfield Water\'s account team as Pre-Sales Consultant');
