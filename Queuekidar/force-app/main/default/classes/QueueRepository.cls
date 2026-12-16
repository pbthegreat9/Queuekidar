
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

    public static Service__c lockService(Id serviceId) {
    if (serviceId == null) {
        return null;
    }

    List<Service__c> services = [
        SELECT Id, Name, Branch__c, Average_Duration__c, Is_Active__c
        FROM Service__c
        WHERE Id = :serviceId
        WITH USER_MODE
        LIMIT 1
        FOR UPDATE
    ];

    return services.isEmpty() ? null : services[0];
    }

    public static void insertTicket(Queue_Ticket__c ticket) {
    if (ticket == null) {
        throw new IllegalArgumentException(
            'Queue ticket cannot be null.'
        );
    }

    insert as user ticket;
}

    public static Decimal getNextQueuePosition(
    Id serviceId,
    String priority
) {
    AggregateResult[] results = [
        SELECT MAX(Queue_Position__c) maxPosition
        FROM Queue_Ticket__c
        WHERE Service__c = :serviceId
          AND Priority__c = :priority
          AND Queue_Status__c IN ('Waiting', 'Called', 'Serving')
        WITH USER_MODE
    ];

    Decimal lastPosition = (Decimal) results[0].get('maxPosition');

    return lastPosition == null ? 1 : lastPosition + 1;
}

    public static List<Queue_Ticket__c> getActiveTickets(
    Id branchId,
    Id serviceId
) {
    if (branchId == null || serviceId == null) {
        return new List<Queue_Ticket__c>();
    }

    return [
        SELECT Id,
               Branch__c,
               Service__c,
               Queue_Position__c,
               Queue_Status__c,
               Priority__c,
               CreatedDate
        FROM Queue_Ticket__c
        WHERE Branch__c = :branchId
          AND Service__c = :serviceId
          AND Queue_Status__c IN ('Waiting', 'Called', 'Serving')
        WITH USER_MODE
        ORDER BY Priority__c ASC,
                 Queue_Position__c ASC NULLS LAST,
                 CreatedDate ASC
        LIMIT 200
    ];
}

    public static Decimal calculateEstimatedWait(
    List<Queue_Ticket__c> activeTickets,
    String newPriority,
    Decimal averageDuration
) {
    if (activeTickets == null ||
        averageDuration == null ||
        averageDuration <= 0) {
        return 0;
    }

    Integer ticketsAhead = 0;

    for (Queue_Ticket__c ticket : activeTickets) {
        if (ticket.Queue_Status__c == 'Serving') {
            ticketsAhead++;
            continue;
        }

        if (newPriority == 'High' &&
            ticket.Priority__c == 'Emergency') {
            ticketsAhead++;
        } else if (
            newPriority == 'Normal' &&
            (ticket.Priority__c == 'Emergency' ||
             ticket.Priority__c == 'High')
        ) {
            ticketsAhead++;
        }
    }

    return ticketsAhead * averageDuration;
}
}
