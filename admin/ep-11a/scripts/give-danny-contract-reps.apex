// Episode 9 part 2: Danny Reyes gets the permission set group Kestrel Contract Reps (Installed Unit
// Access inside, with the muting permission set No Pump Edits). Assignments aren't metadata, so a
// script adds the record, as the video does by clicks (Danny's user page, Permission Set Group
// Assignments, Edit Assignments). Nothing is given to the admin user, and Danny gets no Installed
// Unit Access of his own: only the group.
// Deploy first: `sf project deploy start` brings the group and the muting set.
// A group that was just deployed reads Outdated or Updating for a few seconds, and Salesforce
// refuses assignments meanwhile: the script then stops and says so. Wait a moment and run it again.
// Safe to run twice: if Danny has the group it says so and changes nothing.
// If there is no Danny (a Trailhead hands-on org has none: see the README), it changes nothing.
// Run it from the ep-09b folder:
//   sf apex run --file scripts/give-danny-contract-reps.apex

List<PermissionSetGroup> grp = [SELECT Id, Status FROM PermissionSetGroup WHERE DeveloperName = 'Kestrel_Contract_Reps'];
if (grp.isEmpty()) {
    throw new IllegalArgumentException('There is no Kestrel Contract Reps group yet. Deploy this folder first: sf project deploy start');
}
List<User> danny = [SELECT Id, Profile.Name FROM User WHERE FirstName = 'Danny' AND LastName = 'Reyes'];
if (danny.isEmpty()) {
    System.debug('There is no Danny Reyes in this org, so nobody was given the group. Run scripts/add-danny-diane.apex first (see the README).');
    return;
}
Integer has = [SELECT COUNT() FROM PermissionSetAssignment WHERE AssigneeId = :danny[0].Id AND PermissionSetGroupId = :grp[0].Id];
if (has > 0) {
    System.debug('Already there, skipped: Danny Reyes has Kestrel Contract Reps');
    return;
}
if (grp[0].Status != 'Updated') {
    System.debug('The group says ' + grp[0].Status + '. Wait a few seconds and run this script again.');
    return;
}
insert new PermissionSetAssignment(AssigneeId = danny[0].Id, PermissionSetGroupId = grp[0].Id);
System.debug('Gave Danny Reyes the permission set group Kestrel Contract Reps');
