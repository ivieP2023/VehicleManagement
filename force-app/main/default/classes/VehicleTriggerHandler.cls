public class VehicleTriggerHandler {

    public static void populateDescription(
        List<Vehicle__c> vehicles,
        Map<Id, Vehicle__c> oldMap
    ) {
        for (Vehicle__c v : vehicles) {

            Vehicle__c oldVehicle = oldMap == null
                ? null
                : oldMap.get(v.Id);

            if (oldVehicle == null ||
                v.Year__c != oldVehicle.Year__c ||
                v.Brand__c != oldVehicle.Brand__c ||
                v.Model__c != oldVehicle.Model__c) {

                v.Description__c = v.Year__c + ' ' +
                                   v.Brand__c + ' ' +
                                   v.Model__c;
            }
        }
    }
}