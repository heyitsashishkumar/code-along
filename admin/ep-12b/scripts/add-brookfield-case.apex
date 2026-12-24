// Episode 12 part 2: one case on Brookfield Water, owned by the queue Manchester Cases.
//   Subject PX-60 bearing noise, Status New, Case Origin Phone
// In the video Owen makes it by clicks (Cases, New) and gives it to the queue (Change Owner, Queues).
// Deploy first: `sf project deploy start` brings the queue (force-app/main/default/queues/).
// The account and the queue are found by name: no ID is typed in.
// Safe to run twice: a case with that subject on Brookfield Water is skipped. It sends no email.
// Run it from the ep-12b folder:
//   sf apex run --file scripts/add-brookfield-case.apex

List<Account> brookfield = [SELECT Id FROM Account WHERE Name = 'Brookfield Water' ORDER BY CreatedDate LIMIT 1];
if (brookfield.isEmpty()) {
    throw new IllegalArgumentException('No account called Brookfield Water.');
}
List<Group> queues = [SELECT Id FROM Group WHERE Type = 'Queue' AND DeveloperName = 'Manchester_Cases'];
if (queues.isEmpty()) {
    throw new IllegalArgumentException('The queue Manchester Cases is missing. Deploy this folder first: sf project deploy start');
}
if ([SELECT COUNT() FROM Case WHERE Subject = 'PX-60 bearing noise' AND AccountId = :brookfield[0].Id] > 0) {
    System.debug('Already there, skipped: the case PX-60 bearing noise');
    return;
}
Database.DMLOptions noEmail = new Database.DMLOptions();
noEmail.EmailHeader.triggerAutoResponseEmail = false;
noEmail.EmailHeader.triggerUserEmail = false;
Case c = new Case(AccountId = brookfield[0].Id, Subject = 'PX-60 bearing noise', Status = 'New', Origin = 'Phone', OwnerId = queues[0].Id);
c.setOptions(noEmail);
insert c;
System.debug('Added the case PX-60 bearing noise on Brookfield Water, owned by the queue Manchester Cases');
