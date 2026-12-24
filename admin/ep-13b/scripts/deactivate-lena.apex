// Episode 13, part 2: Lena Vogel's login is deactivated in the practice org, to free one Salesforce license.
// The practice org has 5 Salesforce licenses, all 5 used (you, Tom, Lena, Danny and Diane); a new user
// fails with "License Limit Exceeded" at 5 of 5. In the story, Lena keeps her login at Kestrel: only this
// practice org's copy goes. It is the same step as episode 8 part 1's "Deactivate to free the license".
// Deactivating sends no email and changes no password. A deactivated user can't be deleted, and nothing
// about her is lost: tick Active again and the seat is hers once more (if one is free).
// The script finds her by name (never by ID), skips her if she is already inactive, and never touches
// the user that runs it (you).
// Run it from the ep-13b folder, before add-anita.apex:
//   sf apex run --file scripts/deactivate-lena.apex

List<User> found = [SELECT Id, IsActive FROM User WHERE FirstName = 'Lena' AND LastName = 'Vogel'];
if (found.isEmpty()) {
    System.debug('No user called Lena Vogel in this org, skipped (part 2 only needs a free Salesforce license)');
    return;
}
if (!found[0].IsActive) {
    System.debug('Already there, skipped: Lena Vogel is inactive');
    return;
}
if (found[0].Id == UserInfo.getUserId()) {
    throw new IllegalArgumentException('The user running this script is Lena Vogel: refusing to deactivate your own login.');
}
Integer owned = [SELECT COUNT() FROM Opportunity WHERE OwnerId = :found[0].Id]
    + [SELECT COUNT() FROM Account WHERE OwnerId = :found[0].Id]
    + [SELECT COUNT() FROM Case WHERE OwnerId = :found[0].Id];
if (owned > 0) {
    System.debug('Heads up: Lena owns ' + owned + ' records. Deactivating keeps them, but nobody is working them.');
}
found[0].IsActive = false;
update found[0];
System.debug('Deactivated: Lena Vogel (a Salesforce license is free now)');
