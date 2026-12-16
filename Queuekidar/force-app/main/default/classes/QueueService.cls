
public with sharing class QueueService {

    @AuraEnabled
    public static List<Queue_Ticket__c> getWaitingQueue(
        Id branchId,
        Id serviceId
    ) {
        if (branchId == null || serviceId == null) {
            return new List<Queue_Ticket__c>();
        }

        return QueueRepository.getWaitingTickets(
            branchId,
            serviceId
        );
    }
}
