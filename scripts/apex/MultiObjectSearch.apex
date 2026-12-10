String keyword = 'BMW';

List<List<SObject>> searchResults = [
    FIND :keyword IN ALL FIELDS
    RETURNING
        Account(Id, Name),
        Contact(Id, Name, Email),
        Vehicle__c(Id, Vehicle_Name__c, Brand__c)
];

List<Account> accounts =
    (List<Account>) searchResults[0];

List<Contact> contacts =
    (List<Contact>) searchResults[1];

List<Vehicle__c> vehicles =
    (List<Vehicle__c>) searchResults[2];

System.debug('Accounts found: ' + accounts.size());
System.debug('Contacts found: ' + contacts.size());
System.debug('Vehicles found: ' + vehicles.size());