@IsTest
private class CommissionCalculatorTest {

    @IsTest
    static void testJuniorCommission() {

        Decimal result =
            CommissionCalculator.calculateCommission(
                5000000,
                'Junior'
            );

        System.assertEquals(
            50000,
            result
        );
    }

    @IsTest
    static void testSeniorCommission() {

        Decimal result =
            CommissionCalculator.calculateCommission(
                5000000,
                'Senior'
            );

        System.assertEquals(
            75000,
            result
        );
    }

    @IsTest
    static void testTopCommission() {

        Decimal result =
            CommissionCalculator.calculateCommission(
                5000000,
                'Top'
            );

        System.assertEquals(
            100000,
            result
        );
    }

    @IsTest
    static void testZeroValue() {

        System.assertEquals(
            0,
            CommissionCalculator.calculateCommission(
                0,
                'Junior'
            )
        );
    }

    @IsTest
    static void testMaximumCap() {

        System.assertEquals(
            100000,
            CommissionCalculator.calculateCommission(
                5000000,
                'Top'
            )
        );
    }
}