// Episode 12 part 3: the opportunity team on Brookfield Water - pumps (the video: Opportunity Team,
// Add Opportunity Team Members):
//   Danny Reyes   Team Role Sales Rep             Opportunity Access Read/Write
//   Tom Ashworth  Team Role Pre-Sales Consultant  Opportunity Access Read Only
// A team member is a record, not metadata. Deploy first: it switches Team Selling on.
// People and the deal are found by name. Safe to run twice: a member who is already on the team with
// the right role and access is skipped; one whose role or access differs (for example Danny at Read
// after the old give-deals-their-owners.apex gave the deal back to him) is updated to match. No email is sent. Run it from the ep-12c folder, after scripts/give-pumps-deal-to-diane.apex:
//   sf apex run --file scripts/add-pumps-deal-team.apex

List<Opportunity> deals = [SELECT Id FROM Opportunity WHERE Name = 'Brookfield Water - pumps' ORDER BY CreatedDate LIMIT 1];
if (deals.isEmpty()) {
    throw new IllegalArgumentException('No deal called Brookfield Water - pumps.');
}
Map<String, String[]> wanted = new Map<String, String[]>{
    'Danny' => new String[]{ 'Reyes', 'Sales Rep', 'Edit' },
    'Tom' => new String[]{ 'Ashworth', 'Pre-Sales Consultant', 'Read' }
};
Set<Id> already = new Set<Id>();
Map<Id, OpportunityTeamMember> current = new Map<Id, OpportunityTeamMember>();
for (OpportunityTeamMember m : [SELECT Id, UserId, TeamMemberRole, OpportunityAccessLevel FROM OpportunityTeamMember WHERE OpportunityId = :deals[0].Id]) {
    already.add(m.UserId);
    current.put(m.UserId, m);
}
List<OpportunityTeamMember> toFix = new List<OpportunityTeamMember>();
List<OpportunityTeamMember> toAdd = new List<OpportunityTeamMember>();
for (String first : wanted.keySet()) {
    List<User> found = [SELECT Id FROM User WHERE FirstName = :first AND LastName = :wanted.get(first)[0] AND IsActive = true];
    if (found.isEmpty()) {
        System.debug('There is no ' + first + ' ' + wanted.get(first)[0] + ' in this org, so he was skipped.');
        continue;
    }
    if (already.contains(found[0].Id)) {
        OpportunityTeamMember have = current.get(found[0].Id);
        if (have.TeamMemberRole == wanted.get(first)[1] && have.OpportunityAccessLevel == wanted.get(first)[2]) {
            System.debug('Already there, skipped: ' + first + ' ' + wanted.get(first)[0] + ' is on the deal\'s team');
        } else {
            have.TeamMemberRole = wanted.get(first)[1];
            have.OpportunityAccessLevel = wanted.get(first)[2];
            toFix.add(have);
            System.debug('Put right: ' + first + ' ' + wanted.get(first)[0] + ' is now ' + wanted.get(first)[1] + ' with ' + wanted.get(first)[2] + ' access');
        }
        continue;
    }
    toAdd.add(new OpportunityTeamMember(OpportunityId = deals[0].Id, UserId = found[0].Id,
        TeamMemberRole = wanted.get(first)[1], OpportunityAccessLevel = wanted.get(first)[2]));
    System.debug('Added ' + first + ' ' + wanted.get(first)[0] + ' to the deal\'s team as ' + wanted.get(first)[1]);
}
if (!toAdd.isEmpty()) {
    insert toAdd;
}
if (!toFix.isEmpty()) {
    update toFix;
}
