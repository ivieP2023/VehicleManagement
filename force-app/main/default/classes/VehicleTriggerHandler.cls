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
    public static void validateMileage(
    List<Vehicle__c> newVehicles,
    Map<Id, Vehicle__c> oldMap
) {
    for (Vehicle__c v : newVehicles) {

        Vehicle__c oldVehicle = oldMap.get(v.Id);

        if (v.Mileage__c != null &&
            oldVehicle.Mileage__c != null &&
            v.Mileage__c < oldVehicle.Mileage__c) {

            v.Mileage__c.addError(
                'Mileage cannot be less than the previous mileage.'
            );
        }
    }
}
}