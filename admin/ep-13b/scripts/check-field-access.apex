// Episode 13, part 1: who can read and edit the two new fields, asked of Salesforce's own field check
// (UserFieldAccess). Nobody logs in as anyone and nothing changes: it only reads.
// For you and for Danny, Diane, Tom and Lena it prints, for Max Discount (on deals) and Salary Band
// (on job grades), whether the user can read it and whether they can edit it. A person who isn't in your
// org is skipped. Nothing is looked up by ID.
// Remember: a field check is false whenever the user can't open the object at all. That is why Diane and
// Tom read "false" on Salary Band here even before the field is the reason: they have no object permission
// on Job Grades (episode 13, part 2's first lock).
// Run it from the ep-13a folder:
//   sf apex run --file scripts/check-field-access.apex
// Read the lines that say FIELD ACCESS in the log.

// A custom field is asked for by its own ID, which the script reads from the field's definition by name.
Map<String, String> fieldIds = new Map<String, String>();
for (List<String> pair : new List<List<String>>{ new List<String>{ 'Opportunity', 'Max_Discount__c' }, new List<String>{ 'Job_Grade__c', 'Salary_Band__c' } }) {
    List<FieldDefinition> d = [SELECT DurableId FROM FieldDefinition WHERE EntityDefinition.QualifiedApiName = :pair[0] AND QualifiedApiName = :pair[1]];
    if (!d.isEmpty()) {
        fieldIds.put(pair[0] + '.' + pair[1], d[0].DurableId);
    }
}
List<User> people = new List<User>();
people.add([SELECT Id, Name FROM User WHERE Id = :UserInfo.getUserId()]);
for (String first : new List<String>{ 'Danny', 'Diane', 'Tom', 'Lena' }) {
    List<User> found = [SELECT Id, Name FROM User WHERE FirstName = :first AND IsActive = true LIMIT 1];
    if (found.isEmpty()) {
        System.debug('FIELD ACCESS ' + first + ': not active in this org, skipped');
    } else {
        people.add(found[0]);
    }
}
for (User u : people) {
    List<String> lines = new List<String>();
    List<String> fieldNames = new List<String>(fieldIds.keySet());
    fieldNames.sort();
    for (String f : fieldNames) {
        List<UserFieldAccess> a = [SELECT IsAccessible, IsUpdatable FROM UserFieldAccess WHERE UserId = :u.Id AND FieldDefinitionId = :fieldIds.get(f)];
        lines.add(f + ': ' + (a.isEmpty() ? 'no answer' : ((a[0].IsUpdatable ? 'READ+EDIT' : (a[0].IsAccessible ? 'READ' : 'hidden')))));
    }
    System.debug('FIELD ACCESS ' + u.Name + ' | ' + String.join(lines, ' | '));
}
