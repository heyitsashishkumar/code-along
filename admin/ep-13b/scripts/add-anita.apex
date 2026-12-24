// Episode 13, part 2: Anita Rao, as a record (users aren't metadata).
//   Anita Rao   Minimum Access - Salesforce, no role, America/Chicago, English (United States), USD
// She takes one Salesforce license. In the practice org all 5 are used until deactivate-lena.apex has
// run, so run that first: the script stops with a clear message if no license is free.
// (A Trailhead hands-on org has Salesforce licenses to spare: see the README.)
// A username must be unique across every Salesforce org in the world, so the script makes one up:
// anita.rao.<a random number>@kestrel.example. It tries a new number if one is taken. Her email,
// anita.rao@example.com, is made up: example.com is reserved for examples, so no mail reaches a real
// person, and the script sends no welcome email and sets no password.
// Not `sf org create user`: it signs the CLI in as the new user and copies your own email address.
// A user who already exists (same first and last name) is skipped, so running it twice is safe.
// Run it from the ep-13b folder, after deactivate-lena.apex:
//   sf apex run --file scripts/add-anita.apex

Integer found = [SELECT COUNT() FROM User WHERE FirstName = 'Anita' AND LastName = 'Rao'];
if (found > 0) {
    System.debug('Already there, skipped: Anita Rao');
    return;
}
UserLicense sf = [SELECT TotalLicenses, UsedLicenses FROM UserLicense WHERE Name = 'Salesforce'];
if (sf.TotalLicenses - sf.UsedLicenses < 1) {
    throw new IllegalArgumentException('No Salesforce license is free (' + sf.UsedLicenses + ' of ' + sf.TotalLicenses
        + ' used). Run scripts/deactivate-lena.apex first. Setup, Company Information, User Licenses shows them.');
}
Id minimumAccess = [SELECT Id FROM Profile WHERE Name = 'Minimum Access - Salesforce'].Id;

Database.DMLOptions noEmail = new Database.DMLOptions();
noEmail.EmailHeader.triggerUserEmail = false;

for (Integer attempt = 1; attempt <= 3; attempt++) {
    String n = String.valueOf(Math.abs(Crypto.getRandomLong())).left(8);
    User u = new User(
        FirstName = 'Anita',
        LastName = 'Rao',
        Email = 'anita.rao@example.com',
        Username = 'anita.rao.' + n + '@kestrel.example',
        Alias = 'arao',
        CommunityNickname = 'anita.rao.' + n,
        ProfileId = minimumAccess,
        TimeZoneSidKey = 'America/Chicago',
        LocaleSidKey = 'en_US',
        LanguageLocaleKey = 'en_US',
        EmailEncodingKey = 'UTF-8'
    );
    // Multiple currencies are on since episode 2 part 1: the user's own currency, and the user record's.
    u.put('DefaultCurrencyIsoCode', 'USD');
    u.put('CurrencyIsoCode', 'USD');
    u.setOptions(noEmail);
    try {
        insert u;
        System.debug('Added Anita Rao');
        return;
    } catch (DmlException e) {
        if (e.getDmlType(0) != StatusCode.DUPLICATE_USERNAME || attempt == 3) {
            throw e;
        }
        System.debug('Username taken, trying another number');
    }
}
