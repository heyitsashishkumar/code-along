// Episode 8 part 1's wrong first idea, as a record: the shared login "New Reps", made, then frozen and
// deactivated, so your Users list looks like the video's. OPTIONAL: nothing later needs it.
// Never share one login between people (Salesforce's agreements say so): this user exists only to be
// switched off. It is Standard User on a Salesforce license, but inactive, so it takes no license.
// Its email, new.reps@example.com, is made up (example.com is reserved for examples) and no welcome email
// is sent. Its username is new.reps.<a random number>@kestrel.example, unique across Salesforce.
// A user called New Reps who already exists is skipped, so running it twice is safe.
// Run it from the ep-08a folder:
//   sf apex run --file scripts/add-new-reps-inactive.apex

if ([SELECT COUNT() FROM User WHERE FirstName = 'New' AND LastName = 'Reps'] > 0) {
    System.debug('Already there, skipped: New Reps');
    return;
}
Id standardUser = [SELECT Id FROM Profile WHERE Name = 'Standard User'].Id;
Database.DMLOptions noEmail = new Database.DMLOptions();
noEmail.EmailHeader.triggerUserEmail = false;

User created;
for (Integer attempt = 1; attempt <= 3 && created == null; attempt++) {
    String n = String.valueOf(Math.abs(Crypto.getRandomLong())).left(8);
    User u = new User(
        FirstName = 'New',
        LastName = 'Reps',
        Email = 'new.reps@example.com',
        Username = 'new.reps.' + n + '@kestrel.example',
        Alias = 'nreps',
        CommunityNickname = 'new.reps.' + n,
        ProfileId = standardUser,
        TimeZoneSidKey = 'America/Chicago',
        LocaleSidKey = 'en_US',
        LanguageLocaleKey = 'en_US',
        EmailEncodingKey = 'UTF-8',
        IsActive = false
    );
    u.put('DefaultCurrencyIsoCode', 'USD');
    u.put('CurrencyIsoCode', 'USD');
    u.setOptions(noEmail);
    try {
        insert u;
        created = u;
    } catch (DmlException e) {
        if (e.getDmlType(0) != StatusCode.DUPLICATE_USERNAME || attempt == 3) {
            throw e;
        }
        System.debug('Username taken, trying another number');
    }
}
// Freeze: the login record's IsFrozen box (the Freeze button on the user's page).
List<UserLogin> logins = [SELECT Id, IsFrozen FROM UserLogin WHERE UserId = :created.Id];
for (UserLogin l : logins) { l.IsFrozen = true; }
update logins;
System.debug('Added New Reps: frozen and inactive (' + logins.size() + ' login record frozen)');
