
@IsTest
private class QueueServiceTest {

    @IsTest
    static void testNullInputs() {
        Test.startTest();

        List<Queue_Ticket__c> result =
            QueueService.getWaitingQueue(null, null);

        Test.stopTest();

        System.assertEquals(
            0,
            result.size(),
            'Null inputs should return an empty queue.'
        );
    }
}
