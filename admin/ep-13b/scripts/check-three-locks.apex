// Episode 13, part 2: "why can't she see it?", in order: the object, then the record, then the field.
// Asked of Salesforce's own checks (UserEntityAccess, UserRecordAccess, UserFieldAccess). Nobody logs in as
// anyone and nothing changes: it only reads. It prints one line for each of four people:
//   Anita  a job grade: the object, the record and the field Salary Band       (all three open: she reads it)
//   Diane  a job grade                                                           (stopped by the object)
//   Tom    the deal Brookfield Water - Lakeside plant                           (stopped by the record)
//   Danny  the deal Brookfield Water - pumps, and its field Max Discount        (stopped by the field)
// Every lock reads open or SHUT. A person who isn't in your org (or isn't active) is skipped. Nothing is
// looked up by ID: everything is found by name.
// Run it from the ep-13b folder:
//   sf apex run --file scripts/check-three-locks.apex
// Read the lines that say LOCKS in the log.

// The checks read each lock from Salesforce's own tables; a custom object or field is asked for by its own
// ID, which the script reads from the object's or the field's definition by name.
String jobGradeEntity = [SELECT DurableId FROM EntityDefinition WHERE QualifiedApiName = 'Job_Grade__c'].DurableId;
String oppEntity = 'Opportunity';
String salaryBandField = [SELECT DurableId FROM FieldDefinition WHERE EntityDefinition.QualifiedApiName = 'Job_Grade__c' AND QualifiedApiName = 'Salary_Band__c'].DurableId;
String maxDiscountField = [SELECT DurableId FROM FieldDefinition WHERE EntityDefinition.QualifiedApiName = 'Opportunity' AND QualifiedApiName = 'Max_Discount__c'].DurableId;

List<Job_Grade__c> grades = [SELECT Id FROM Job_Grade__c WHERE Name = 'Field Engineer, Manchester'];
List<Opportunity> lakeside = [SELECT Id FROM Opportunity WHERE Name = 'Brookfield Water - Lakeside plant'];
List<Opportunity> pumps = [SELECT Id FROM Opportunity WHERE Name = 'Brookfield Water - pumps'];

for (String first : new List<String>{ 'Anita', 'Diane', 'Tom', 'Danny' }) {
    List<User> f = [SELECT Id, Name FROM User WHERE FirstName = :first AND IsActive = true LIMIT 1];
    if (f.isEmpty()) {
        System.debug('LOCKS ' + first + ': not active in this org, skipped');
        continue;
    }
    Id uid = f[0].Id;
    String line = 'LOCKS ' + f[0].Name + ' | ';
    if (first == 'Anita' || first == 'Diane') {
        List<UserEntityAccess> oa = [SELECT IsReadable FROM UserEntityAccess WHERE UserId = :uid AND EntityDefinitionId = :jobGradeEntity];
        line += 'job grade: object ' + ((!oa.isEmpty() && oa[0].IsReadable) ? 'open' : 'SHUT');
        if (grades.isEmpty()) {
            line += ' | record: no job grade (run add-job-grades.apex)';
        } else {
            Id gradeId = grades[0].Id;
            List<UserRecordAccess> ra = [SELECT RecordId, HasReadAccess, HasEditAccess FROM UserRecordAccess WHERE UserId = :uid AND RecordId = :gradeId];
            line += ' | record ' + ((!ra.isEmpty() && ra[0].HasEditAccess) ? 'open (read and edit)' : ((!ra.isEmpty() && ra[0].HasReadAccess) ? 'open (read)' : 'SHUT'));
        }
        List<UserFieldAccess> fa = [SELECT IsAccessible, IsUpdatable FROM UserFieldAccess WHERE UserId = :uid AND FieldDefinitionId = :salaryBandField];
        line += ' | field Salary Band ' + ((fa.isEmpty() || !fa[0].IsAccessible) ? 'SHUT' : (fa[0].IsUpdatable ? 'open (read and edit)' : 'open (read only)'));
    } else {
        List<UserEntityAccess> oa = [SELECT IsReadable FROM UserEntityAccess WHERE UserId = :uid AND EntityDefinitionId = :oppEntity];
        Opportunity deal = (first == 'Tom') ? (lakeside.isEmpty() ? null : lakeside[0]) : (pumps.isEmpty() ? null : pumps[0]);
        line += (first == 'Tom' ? 'Lakeside plant deal' : 'pumps deal') + ': object ' + ((!oa.isEmpty() && oa[0].IsReadable) ? 'open' : 'SHUT');
        if (deal == null) {
            line += ' | record: no such deal';
        } else {
            Id dealId = deal.Id;
            List<UserRecordAccess> ra = [SELECT RecordId, HasReadAccess, HasEditAccess FROM UserRecordAccess WHERE UserId = :uid AND RecordId = :dealId];
            line += ' | record ' + ((!ra.isEmpty() && ra[0].HasEditAccess) ? 'open (read and edit)' : ((!ra.isEmpty() && ra[0].HasReadAccess) ? 'open (read)' : 'SHUT'));
        }
        if (first == 'Danny') {
            List<UserFieldAccess> fa = [SELECT IsAccessible, IsUpdatable FROM UserFieldAccess WHERE UserId = :uid AND FieldDefinitionId = :maxDiscountField];
            line += ' | field Max Discount ' + ((fa.isEmpty() || !fa[0].IsAccessible) ? 'SHUT' : (fa[0].IsUpdatable ? 'open (read and edit)' : 'open (read only)'));
        }
    }
    System.debug(line);
}
