// Single-line comment at the top
public class Calculator {
    
    /**
     * This is a documentation comment
     * It describes the sum method
     * @param a first number
     * @param b second number
     * @return sum of a and b
     */
    public int sum(int a, int b) {
        // Calculate the sum
        int result = a + b; /* inline comment here */
        return result;
    }
    
    /* Multi-line comment
       spanning multiple lines
       to test comment removal */
    public int multiply(int x, int y) {
        return x * y; // Returns product
    }
    
    /**
     * Divides two numbers
     * @param numerator the top number
     * @param denominator the bottom number
     * @return result of division
     */
    public double divide(double numerator, double denominator) {
        /* Check for zero division */
        if (denominator == 0) {
            // Cannot divide by zero
            throw new ArithmeticException("Division by zero");
        }
        return numerator / denominator;
    }
    
    // Main method
    public static void main(String[] args) {
        Calculator calc = new Calculator();
        
        /* Testing sum method */
        int sum = calc.sum(10, 20);
        System.out.println("Sum: " + sum); // Print result
        
        /**
         * This is another documentation block
         * Testing multiply operation
         */
        int product = calc.multiply(5, 6);
        System.out.println("Product: " + product);
    }
}
