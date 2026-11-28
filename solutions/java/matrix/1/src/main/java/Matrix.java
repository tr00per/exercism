import java.util.Arrays;

public class Matrix {
    private int[][] mat;

    public Matrix(String matrixAsString) {
        if (matrixAsString == null || matrixAsString.isEmpty()) {
            throw new IllegalArgumentException("Representation must be defined");
        }

        String[] lines = matrixAsString.split("\n");
        mat = new int[lines.length][];
        for (int i = 0; i < lines.length; ++i) {
            String[] row = lines[i].split(" ");
            mat[i] = Arrays.stream(row).mapToInt(Integer::parseInt).toArray();
        }
    }

    public int getRowsCount() {
        return mat.length;
    }

    public int getColumnsCount() {
        return mat.length == 0 ? 0 : mat[0].length;
    }

    public int[] getRow(int rowIndex) {
        return mat[rowIndex];
    }

    public int[] getColumn(int columnIndex) {
        int[] column = new int[mat.length];
        for (int r = 0; r < mat.length; ++r) {
            column[r] = mat[r][columnIndex];
        }
        return column;
    }
}