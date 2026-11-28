class SumOfMultiples {

    private int sum;

    SumOfMultiples(int number, int[] set) {
        sum = 0;

        for (int i = 1; i < number; ++i) {
            if (isMultipleOfAny(i, set)) {
                sum += i;
            }
        }
    }

    private boolean isMultipleOfAny(int i, int[] set) {
        for (int elem : set) {
            if (i % elem == 0) {
                return true;
            }
        }
        return false;
    }

    int getSum() {
        return sum;
    }

}