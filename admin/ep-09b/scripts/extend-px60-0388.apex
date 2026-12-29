// Episode 7 part 2's data, as a script: Brookfield bought two more years of warranty on unit PX60-0388.
// The new field Extended Until is metadata (a deploy carries it); which unit is extended, and to when, is data.
// This script ticks Extended Warranty on PX60-0388 and sets Extended Until to 26 December 2028.
// In the video you do both by clicking Edit on the unit. Run it after the deploy:
//   sf apex run --file scripts/extend-px60-0388.apex
// Safe to run twice: it changes the unit only if it differs.

List<Installed_Unit__c> units = [SELECT Id, Name, Extended_Warranty__c, Extended_Until__c FROM Installed_Unit__c WHERE Serial_Number__c = 'PX60-0388' LIMIT 1];
if (units.isEmpty()) {
    throw new IllegalArgumentException('There is no unit with serial number PX60-0388. Load data/ first (a new org), or use any unit you have and tick Extended Warranty on it by hand.');
}
Installed_Unit__c u = units[0];
Date until = Date.newInstance(2028, 12, 26);
if (u.Extended_Warranty__c == true && u.Extended_Until__c == until) {
    System.debug('Already there, skipped');
} else {
    u.Extended_Warranty__c = true;
    u.Extended_Until__c = until;
    update u;
    System.debug('Extended PX60-0388 (' + u.Name + ') until 2028-12-26');
}
