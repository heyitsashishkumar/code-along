// Episode 13, part 1: HR's four job grades and their salary bands (made up: Kestrel is a made-up company).
// A job grade that already exists (same name) is skipped, and its band is set if it is empty, so
// running it twice is safe. Nothing is looked up by ID.
// In the video Owen types the first grade and a script loads the other three; here one script does all four.
// Run it from the ep-13a folder, after the deploy (the object and its Salary Band field come with it):
//   sf apex run --file scripts/add-job-grades.apex

Map<String, String> bands = new Map<String, String>{
    'Field Engineer, Manchester' => 'GBP 36,000-44,000',
    'Field Service Lead, Manchester' => 'GBP 46,000-55,000',
    'Account Executive, Chicago' => 'USD 58,000-72,000',
    'Senior Account Executive, Chicago' => 'USD 92,000-118,000'
};
Map<String, Job_Grade__c> existing = new Map<String, Job_Grade__c>();
for (Job_Grade__c g : [SELECT Id, Name, Salary_Band__c FROM Job_Grade__c WHERE Name IN :bands.keySet()]) {
    existing.put(g.Name, g);
}
List<Job_Grade__c> toSave = new List<Job_Grade__c>();
for (String name : bands.keySet()) {
    Job_Grade__c g = existing.get(name);
    if (g == null) {
        toSave.add(new Job_Grade__c(Name = name, Salary_Band__c = bands.get(name)));
        System.debug('Added job grade: ' + name);
    } else if (String.isBlank(g.Salary_Band__c)) {
        g.Salary_Band__c = bands.get(name);
        toSave.add(g);
        System.debug('Filled the band of: ' + name);
    } else {
        System.debug('Already there, skipped: ' + name);
    }
}
upsert toSave;
