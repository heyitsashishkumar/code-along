// Episode 12 part 1: Tom Ashworth gets the role Head of Service, Manchester, a top role beside
// Chief Revenue Officer (the video does it by clicks: Roles, Assign Users to Role). Users aren't
// metadata, so this is a record update.
// Deploy first: `sf project deploy start` brings the role (force-app/main/default/roles/).
// Nothing is looked up by ID or typed in by hand: the script finds Tom by name and the role by its
// Role Name (the developer name).
// Safe to run twice: if Tom is already in it, it says so and stops. A user who already sits in some
// other role is left alone and the script says so.
// It sends no email and doesn't touch a password: only the Role field changes. Nobody logs in as anyone.
// Run it from the ep-12a folder:
//   sf apex run --file scripts/put-tom-in-his-role.apex

List<UserRole> roles = [SELECT Id FROM UserRole WHERE DeveloperName = 'Head_of_Service_Manchester'];
if (roles.isEmpty()) {
    throw new IllegalArgumentException('The role Head of Service, Manchester is missing. Deploy this folder first: sf project deploy start');
}
List<User> toms = [SELECT Id, UserRoleId FROM User WHERE FirstName = 'Tom' AND LastName = 'Ashworth' AND IsActive = true];
if (toms.isEmpty()) {
    System.debug('There is no Tom Ashworth in this org, so nobody was changed (a Trailhead hands-on org has none: see the README).');
    return;
}
if (toms[0].UserRoleId == roles[0].Id) {
    System.debug('Already there, skipped: Tom Ashworth is in Head of Service, Manchester');
    return;
}
if (toms[0].UserRoleId != null) {
    System.debug('Tom Ashworth is already in another role, so his role was left alone.');
    return;
}
Database.DMLOptions noEmail = new Database.DMLOptions();
noEmail.EmailHeader.triggerUserEmail = false;
toms[0].UserRoleId = roles[0].Id;
toms[0].setOptions(noEmail);
update toms;
System.debug('Put Tom Ashworth in Head of Service, Manchester');
