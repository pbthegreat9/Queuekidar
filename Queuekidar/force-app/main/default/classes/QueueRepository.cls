
public with sharing class QueueRepository {

    /**
     * Retrieves waiting tickets for a specific branch and service.
     * Results are ordered by queue position, then creation time.
     */
    public static List<Queue_Ticket__c> getWaitingTickets(
        Id branchId,
        Id serviceId
    ) {
        if (branchId == null || serviceId == null) {
            return new List<Queue_Ticket__c>();
        }

        return [
            SELECT Id,
                   Name,
                   Branch__c,
                   Service__c,
                   Doctor__c,
                   Visitor__c,
                   Queue_Position__c,
                   Queue_Status__c,
                   Priority__c,
                   Estimated_Wait_Minutes__c,
                   CreatedDate
            FROM Queue_Ticket__c
            WHERE Branch__c = :branchId
              AND Service__c = :serviceId
              AND Queue_Status__c = 'Waiting'
            WITH USER_MODE
            ORDER BY Priority__c ASC,
                Queue_Position__c ASC NULLS LAST,
                CreatedDate ASC
            LIMIT 200
        ];
    }
}
