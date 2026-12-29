public class CommissionCalculator {

    public static Decimal calculateCommission(
        Decimal dealValue,
        String agentTier
    ) {

        if (
            dealValue == null ||
            dealValue <= 0
        ) {
            return 0;
        }

        Decimal rate = 0;

        if (agentTier == 'Junior') {
            rate = 0.01;
        }
        else if (agentTier == 'Senior') {
            rate = 0.015;
        }
        else if (agentTier == 'Top') {
            rate = 0.02;
        }

        Decimal commission =
            dealValue * rate;

        Decimal maximumCommission =
            dealValue * 0.02;

        if (commission > maximumCommission) {
            commission = maximumCommission;
        }

        return commission.setScale(2);
    }
}