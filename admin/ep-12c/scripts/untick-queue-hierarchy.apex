// Episode 12 part 2: the queue Manchester Cases has "Grant Access Using Hierarchies" left unticked, as
// the video's Queue Edit page leaves it (this org's own default for new queues is unticked). A deploy
// of the queue says so (doesIncludeBosses false in queues/Manchester_Cases.queue-meta.xml), so a deploy leaves it unticked.
// This script is a safety net for a queue that came out ticked anyway (made by hand, or an older copy of the file).
// It unticks it (the queue's DoesIncludeBosses). Nobody sits above Tom's role, so nothing
// else changes today; it keeps the folder as the video shows it.
// Deploy first: `sf project deploy start` brings the queue. The queue is found by name.
// Safe to run twice: if it is already unticked, it says so. Run it from the ep-12c folder:
//   sf apex run --file scripts/untick-queue-hierarchy.apex

List<Group> queues = [SELECT Id, DoesIncludeBosses FROM Group WHERE Type = 'Queue' AND DeveloperName = 'Manchester_Cases'];
if (queues.isEmpty()) {
    throw new IllegalArgumentException('The queue Manchester Cases is missing. Deploy this folder first: sf project deploy start');
}
if (!queues[0].DoesIncludeBosses) {
    System.debug('Already there, skipped: Grant Access Using Hierarchies is unticked on Manchester Cases');
    return;
}
queues[0].DoesIncludeBosses = false;
update queues;
System.debug('Unticked Grant Access Using Hierarchies on Manchester Cases');
