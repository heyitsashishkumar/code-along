// Episode 13, part 2: Anita gets the permission set Salary Bands Read (Salary Band, read only, and Read on
// Job Grades with its tab). She has no other way to the bands: her profile, Minimum Access - Salesforce, gives
// no object, no record and no field.
// It finds her and the set by name (never by ID) and skips an assignment that already exists, so running it
// twice is safe. Run it from the ep-13b folder, after add-anita.apex and the deploy:
//   sf apex run --file scripts/give-anita-salary-bands.apex

List<User> anita = [SELECT Id FROM User WHERE FirstName = 'Anita' AND LastName = 'Rao' AND IsActive = true];
if (anita.isEmpty()) {
    throw new IllegalArgumentException('No active user called Anita Rao. Run scripts/add-anita.apex first.');
}
List<PermissionSet> sets = [SELECT Id FROM PermissionSet WHERE Name = 'Salary_Bands_Read'];
if (sets.isEmpty()) {
    throw new IllegalArgumentException('No permission set Salary Bands Read. Deploy this folder first (sf project deploy start --ignore-conflicts).');
}
Integer already = [SELECT COUNT() FROM PermissionSetAssignment WHERE AssigneeId = :anita[0].Id AND PermissionSetId = :sets[0].Id];
if (already > 0) {
    System.debug('Already there, skipped: Anita has Salary Bands Read');
} else {
    insert new PermissionSetAssignment(AssigneeId = anita[0].Id, PermissionSetId = sets[0].Id);
    System.debug('Gave Anita the permission set Salary Bands Read');
}
