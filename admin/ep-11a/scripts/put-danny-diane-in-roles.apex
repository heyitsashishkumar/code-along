// Episode 11 part 1: Diane Foster gets the role Chief Revenue Officer, Danny Reyes gets Sales Rep, Chicago,
// and Danny's Manager field is Diane Foster (the video sets the Manager field first, then the roles).
// Users aren't metadata, so these are record updates, as the video does by clicks.
// Deploy first: `sf project deploy start` brings the three roles (force-app/main/default/roles/).
// Nothing is looked up by ID or typed in by hand: the script finds the users by name and the roles
// by their Role Name (the developer name), so it works in any org that has this folder's roles.
// Safe to run twice: what is already set is skipped. A user who already sits in some other role is
// left alone and the script says so.
// It sends no email and doesn't touch a password: only the Role and Manager fields change.
// If there is no Danny or no Diane (a Trailhead hands-on org has neither: see the README), it stops
// and says so. Nobody logs in as anyone.
// Run it from the ep-11a folder:
//   sf apex run --file scripts/put-danny-diane-in-roles.apex

List<UserRole> cro = [SELECT Id FROM UserRole WHERE DeveloperName = 'Chief_Revenue_Officer'];
List<UserRole> rep = [SELECT Id FROM UserRole WHERE DeveloperName = 'Sales_Rep_Chicago'];
if (cro.isEmpty() || rep.isEmpty()) {
    throw new IllegalArgumentException('The roles are missing. Deploy this folder first: sf project deploy start');
}
List<User> diane = [SELECT Id, UserRoleId FROM User WHERE FirstName = 'Diane' AND LastName = 'Foster'];
List<User> danny = [SELECT Id, UserRoleId, ManagerId FROM User WHERE FirstName = 'Danny' AND LastName = 'Reyes'];
if (diane.isEmpty() || danny.isEmpty()) {
    System.debug('There is no Danny Reyes or no Diane Foster in this org, so nobody was changed. Run ep-08a\'s scripts/add-danny-diane.apex first (see the README).');
    return;
}

Database.DMLOptions noEmail = new Database.DMLOptions();
noEmail.EmailHeader.triggerUserEmail = false;

List<User> changed = new List<User>();
Boolean dannyChanged = false;
if (danny[0].ManagerId == diane[0].Id) {
    System.debug('Already there, skipped: Danny\'s Manager is Diane Foster');
} else {
    danny[0].ManagerId = diane[0].Id;
    dannyChanged = true;
    System.debug('Danny\'s Manager set to Diane Foster');
}
if (diane[0].UserRoleId == cro[0].Id) {
    System.debug('Already there, skipped: Diane Foster is in Chief Revenue Officer');
} else if (diane[0].UserRoleId != null) {
    System.debug('Diane Foster is already in another role, so her role was left alone.');
} else {
    diane[0].UserRoleId = cro[0].Id;
    changed.add(diane[0]);
    System.debug('Put Diane Foster in Chief Revenue Officer');
}
if (danny[0].UserRoleId == rep[0].Id) {
    System.debug('Already there, skipped: Danny Reyes is in Sales Rep, Chicago');
} else if (danny[0].UserRoleId != null) {
    System.debug('Danny Reyes is already in another role, so his role was left alone.');
} else {
    danny[0].UserRoleId = rep[0].Id;
    dannyChanged = true;
    System.debug('Put Danny Reyes in Sales Rep, Chicago');
}
if (dannyChanged) {
    changed.add(danny[0]);
}
if (changed.isEmpty()) {
    return;
}
for (User u : changed) {
    u.setOptions(noEmail);
}
update changed;
