// Episode 12 part 1: the public group Manchester Service has one member, "Roles and Internal
// Subordinates: Head of Service, Manchester" (Tom's role and everyone below it). The group itself is
// metadata (a deploy brings it, force-app/main/default/groups/), but Group metadata can't hold its
// members, so this script adds the member, as the video does by clicks (Public Groups, the Search box,
// Add). A group member is a record.
// Deploy first: `sf project deploy start` brings the group and the role.
// The role's own "Role and Internal Subordinates" group is found by its role: no ID is typed in.
// Safe to run twice: if the member is already there, it says so and stops.
// Run it from the ep-12a folder:
//   sf apex run --file scripts/add-manchester-service-member.apex

List<Group> groups = [SELECT Id FROM Group WHERE DeveloperName = 'Manchester_Service' AND Type = 'Regular'];
List<UserRole> roles = [SELECT Id FROM UserRole WHERE DeveloperName = 'Head_of_Service_Manchester'];
if (groups.isEmpty() || roles.isEmpty()) {
    throw new IllegalArgumentException('The group Manchester Service or the role Head of Service, Manchester is missing. Deploy this folder first: sf project deploy start');
}
List<Group> roleAndBelow = [SELECT Id FROM Group WHERE RelatedId = :roles[0].Id AND Type = 'RoleAndSubordinatesInternal'];
if (roleAndBelow.isEmpty()) {
    throw new IllegalArgumentException('Salesforce has not made the role\'s own group yet. Wait a minute and run this again.');
}
Integer has = [SELECT COUNT() FROM GroupMember WHERE GroupId = :groups[0].Id AND UserOrGroupId = :roleAndBelow[0].Id];
if (has > 0) {
    System.debug('Already there, skipped: Roles and Internal Subordinates: Head of Service, Manchester is in Manchester Service');
    return;
}
insert new GroupMember(GroupId = groups[0].Id, UserOrGroupId = roleAndBelow[0].Id);
System.debug('Added Roles and Internal Subordinates: Head of Service, Manchester to Manchester Service');
