// Episode 3's last click, as a script: give Tom Ashworth the Installed Unit Access permission set
// (Setup, Users, Tom Ashworth, Permission Set Assignments, Edit Assignments). An assignment is a
// record, not metadata, so a deploy can't carry it.
// Run it after the deploy and after scripts/add-users.apex (Tom has to exist):
//   sf apex run --file scripts/give-tom-access.apex
// Safe to run twice: it skips Tom if he already has it.

List<User> toms = [SELECT Id FROM User WHERE FirstName = 'Tom' AND LastName = 'Ashworth' AND IsActive = true];
if (toms.isEmpty()) {
    throw new IllegalArgumentException('There is no Tom Ashworth yet. Run scripts/add-users.apex first (or add Tom by hand, as in episode 2).');
}
Id ps = [SELECT Id FROM PermissionSet WHERE Name = 'Installed_Unit_Access'].Id;
Integer has = [SELECT COUNT() FROM PermissionSetAssignment WHERE AssigneeId = :toms[0].Id AND PermissionSetId = :ps];
if (has > 0) {
    System.debug('Already there, skipped: Tom Ashworth has Installed Unit Access');
} else {
    insert new PermissionSetAssignment(AssigneeId = toms[0].Id, PermissionSetId = ps);
    System.debug('Gave Tom Ashworth the Installed Unit Access permission set');
}
