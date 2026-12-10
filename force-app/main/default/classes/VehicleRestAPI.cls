@RestResource(urlMapping='/vehicles/*')
global with sharing class VehicleRestAPI {

    // Retrieve vehicles
    @HttpGet
    global static List<Vehicle__c> getVehicles() {

        String brand = RestContext.request.params.get('brand');
        String status = RestContext.request.params.get('status');
        String minPrice = RestContext.request.params.get('minPrice');

        String query = 'SELECT Id, Vehicle_Name__c, Brand__c, ' +
                       'Model__c, Purchase_Price__c, Status__c ' +
                       'FROM Vehicle__c';

        List<String> conditions = new List<String>();
        Map<String, Object> bindVariables = new Map<String, Object>();

        if (String.isNotBlank(brand)) {
            conditions.add('Brand__c = :brand');
            bindVariables.put('brand', brand);
        }

        if (String.isNotBlank(status)) {
            conditions.add('Status__c = :status');
            bindVariables.put('status', status);
        }
        if (String.isNotBlank(minPrice)) {
            conditions.add('Purchase_Price__c >= :minPrice');
            bindVariables.put('minPrice', Decimal.valueOf(minPrice));
        }

        if (!conditions.isEmpty()) {
            query += ' WHERE ' + String.join(conditions, ' AND ');
        }

        return Database.queryWithBinds(
            query,
            bindVariables,
            AccessLevel.USER_MODE
        );
    }

    // Create a new vehicle
    @HttpPost
    global static Id createVehicle() {

        String requestBody = RestContext.request.requestBody.toString();

        Vehicle__c vehicle = (Vehicle__c) JSON.deserialize(
            requestBody,
            Vehicle__c.class
        );

        insert as user vehicle;

        RestContext.response.statusCode = 201;

        return vehicle.Id;
    }

    // Update an existing vehicle
    @HttpPatch
    global static Id updateVehicle() {

        String requestURI = RestContext.request.requestURI;

        Id vehicleId = requestURI.substring(
            requestURI.lastIndexOf('/') + 1
        );

        String requestBody = RestContext.request.requestBody.toString();

        Vehicle__c vehicle = (Vehicle__c) JSON.deserialize(
            requestBody,
            Vehicle__c.class
        );

        vehicle.Id = vehicleId;

        update as user vehicle;

        return vehicle.Id;
    }

    // Delete an existing vehicle with error handling
    @HttpDelete
    global static void deleteVehicle() {

        String requestURI = RestContext.request.requestURI;

        Id vehicleId = requestURI.substring(
            requestURI.lastIndexOf('/') + 1
        );

        List<Vehicle__c> vehicles = [
            SELECT Id
            FROM Vehicle__c
            WHERE Id = :vehicleId
            WITH USER_MODE
            LIMIT 1
        ];

        if (vehicles.isEmpty()) {

            RestContext.response.statusCode = 404;

            RestContext.response.addHeader(
                'Content-Type', 'application/json'
            );

            RestContext.response.responseBody = Blob.valueOf(
                '{"message":"Vehicle not found"}'
            );

            return;
        }

        delete as user vehicles[0];

        RestContext.response.statusCode = 204;
    }
}