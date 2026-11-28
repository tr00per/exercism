class Triangle {

    private static final double PRECISION = 0.00001;

    private final TriangleKind kind;

    Triangle(double side1, double side2, double side3) throws TriangleException {
        if (!isTriangle(side1, side2, side3)) {
            throw new TriangleException();
        }

        if (doublesEqual(side1, side2) && doublesEqual(side1, side3) && doublesEqual(side2, side3)) {
            kind = TriangleKind.EQUILATERAL;
        } else if (doublesEqual(side1, side2) || doublesEqual(side1, side3) || doublesEqual(side2, side3)) {
            kind = TriangleKind.ISOSCELES;
        } else {
            kind = TriangleKind.SCALENE;
        }
    }

    private boolean isTriangle(double s1, double s2, double s3) {
        return s1 + s2 > s3 && s1 + s3 > s2 && s2 + s3 > s1;
    }

    private boolean doublesEqual(double d1, double d2) {
        return Math.abs(d1 - d2) < PRECISION;
    }

    TriangleKind getKind() {
        return kind;
    }

}