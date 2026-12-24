// Episode 9 part 1: Danny Reyes moves from Standard User to Kestrel Sales Rep, for good (REQ-013).
// A user isn't metadata, so the profile is changed by a record update, as the video does by clicks
// (Users, Edit next to Reyes, Danny, Profile, Save). Nobody logs in as Danny.
// Deploy first: `sf project deploy start` brings the Kestrel Sales Rep profile.
// Safe to run twice: if Danny is already on Kestrel Sales Rep it says so and changes nothing.
// If there is no Danny (a Trailhead hands-on org has none: see the README), it stops and says so.
// Run it from the ep-09a folder:
//   sf apex run --file scripts/move-danny-to-sales-rep.apex

List<Profile> rep = [SELECT Id FROM Profile WHERE Name = 'Kestrel Sales Rep'];
if (rep.isEmpty()) {
    throw new IllegalArgumentException('There is no Kestrel Sales Rep profile yet. Deploy this folder first: sf project deploy start');
}
List<User> danny = [SELECT Id, ProfileId, Profile.Name FROM User WHERE FirstName = 'Danny' AND LastName = 'Reyes'];
if (danny.isEmpty()) {
    System.debug('There is no Danny Reyes in this org, so nobody was moved. Run scripts/add-danny-diane.apex first (see the README).');
    return;
}
if (danny[0].ProfileId == rep[0].Id) {
    System.debug('Already there, skipped: Danny Reyes is on Kestrel Sales Rep');
    return;
}
if (danny[0].Profile.Name != 'Standard User') {
    System.debug('Danny Reyes is on ' + danny[0].Profile.Name + ', not Standard User, so nobody was moved.');
    return;
}
danny[0].ProfileId = rep[0].Id;
update danny[0];
System.debug('Moved Danny Reyes from Standard User to Kestrel Sales Rep');
