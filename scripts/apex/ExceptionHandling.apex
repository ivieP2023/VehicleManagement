try {

    Vehicle__c vehicle = new Vehicle__c(
        Vehicle_Name__c = 'Exception Test'
    );

    insert vehicle;

    System.debug('Vehicle created successfully');

} catch (DmlException e) {

    System.debug('Error: ' + e.getMessage());

} finally {

    System.debug('Execution completed');
}