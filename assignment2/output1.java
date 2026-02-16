
public class Calculator {
    
    
    public int sum(int a, int b) {
        
        int result = a + b; 
        return result;
    }
    
    
    public int multiply(int x, int y) {
        return x * y; 
    }
    
    
    public double divide(double numerator, double denominator) {
        
        if (denominator == 0) {
            
            throw new ArithmeticException("Division by zero");
        }
        return numerator / denominator;
    }
    
    
    public static void main(String[] args) {
        Calculator calc = new Calculator();
        
        
        int sum = calc.sum(10, 20);
        System.out.println("Sum: " + sum); 
        
        
        int product = calc.multiply(5, 6);
        System.out.println("Product: " + product);
    }
}
