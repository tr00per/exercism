class LuhnValidator {

    boolean isValid(String candidate) {
        if (candidate == null) {
            return false;
        }

        String normalized = candidate.replaceAll("\\s+", "");
        if (normalized.length() <= 1) {
            return false;
        }

        if (!normalized.matches("\\d+")) {
            return false;
        }

        int sum = 0;
        int[] numbers = new StringBuffer(normalized).reverse().chars().map(ch -> ch - '0').toArray();
        for (int i = 0; i < numbers.length; ++i) {
            int summand = numbers[i];
            if (i % 2 == 1) {
                summand *= 2;
                if (summand > 9) {
                    summand -= 9;
                }
            }
            sum += summand;
        }

        return sum % 10 == 0;
    }

}