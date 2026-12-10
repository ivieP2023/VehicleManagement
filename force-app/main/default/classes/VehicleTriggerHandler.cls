public class VehicleTriggerHandler {

    public static void populateDescription(
        List<Vehicle__c> vehicles
    ) {

        for (Vehicle__c v : vehicles) {

            v.Description__c = v.Year__c + ' ' +
                              v.Brand__c + ' ' +
                              v.Model__c;
        }
    }
}