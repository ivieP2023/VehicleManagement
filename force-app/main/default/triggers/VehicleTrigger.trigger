trigger VehicleTrigger on Vehicle__c (before insert, before update) {

    VehicleTriggerHandler.populateDescription(
        Trigger.new,
        Trigger.oldMap
    );

    if (Trigger.isUpdate) {
        VehicleTriggerHandler.validateMileage(
            Trigger.new,
            Trigger.oldMap
        );
    }
}