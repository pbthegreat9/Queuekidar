
@IsTest
private class QueueRepositoryTest {

    @TestSetup
    static void createTestData() {
        Branch__c branch = new Branch__c(
            Name = 'Test Branch',
            Branch_Code__c = 'TEST001',
            City__c = 'Bhubaneswar',
            State__c = 'Odisha',
            Is_Active__c = true
        );
        insert branch;

        Service__c service = new Service__c(
            Name = 'Test Service',
            Branch__c = branch.Id,
            Service_Code__c = 'TEST-SVC',
            Is_Active__c = true
        );
        insert service;
    }

    @IsTest
    static void testNullInputs() {
        Test.startTest();
        List<Queue_Ticket__c> result =
            QueueRepository.getWaitingTickets(null, null);
        Test.stopTest();

        System.assertEquals(0, result.size());
    }

    @IsTest
    static void testNoWaitingTickets() {
        Branch__c branch = [
            SELECT Id FROM Branch__c LIMIT 1
        ];

        Service__c service = [
            SELECT Id FROM Service__c LIMIT 1
        ];

        Test.startTest();
        List<Queue_Ticket__c> result =
            QueueRepository.getWaitingTickets(
                branch.Id,
                service.Id
            );
        Test.stopTest();

        System.assertEquals(0, result.size());
    }

    @IsTest
static void testLockService() {
    Service__c service = [
        SELECT Id
        FROM Service__c
        LIMIT 1
    ];

    Test.startTest();

    Service__c lockedService =
        QueueRepository.lockService(service.Id);

    Test.stopTest();

    System.assertNotEquals(
        null,
        lockedService,
        'The service should be retrieved and locked.'
    );

    System.assertEquals(
        service.Id,
        lockedService.Id
    );
}


    @IsTest
static void testCalculateEstimatedWait() {
    List<Queue_Ticket__c> tickets =
        new List<Queue_Ticket__c>{
            new Queue_Ticket__c(
                Priority__c = 'Emergency',
                Queue_Status__c = 'Waiting'
            ),
            new Queue_Ticket__c(
                Priority__c = 'High',
                Queue_Status__c = 'Waiting'
            ),
            new Queue_Ticket__c(
                Priority__c = 'Normal',
                Queue_Status__c = 'Serving'
            ),
            new Queue_Ticket__c(
                Priority__c = 'Normal',
                Queue_Status__c = 'Waiting'
            )
        };

    Decimal result =
        QueueRepository.calculateEstimatedWait(
            tickets,
            'Normal',
            15
        );

    System.assertEquals(
        45,
        result,
        'Two higher-priority tickets and one serving ticket should count.'
    );
}
}
