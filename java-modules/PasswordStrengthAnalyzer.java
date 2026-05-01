import java.util.*;
import java.util.regex.*;

public class PasswordStrengthAnalyzer {
    
    public static class PasswordScore {
        String password;
        int length;
        boolean hasUpper;
        boolean hasLower;
        boolean hasDigit;
        boolean hasSpecial;
        int score;
        String strength;
        
        public PasswordScore(String password) {
            this.password = password;
            this.length = password.length();
            this.hasUpper = password.matches(".*[A-Z].*");
            this.hasLower = password.matches(".*[a-z].*");
            this.hasDigit = password.matches(".*\\d.*");
            this.hasSpecial = password.matches(".*[^a-zA-Z0-9].*");
            calculateScore();
        }
        
        private void calculateScore() {
            score = 0;
            
            if (length >= 8) score += 20;
            if (length >= 12) score += 20;
            if (length >= 16) score += 10;
            
            if (hasUpper) score += 15;
            if (hasLower) score += 15;
            if (hasDigit) score += 10;
            if (hasSpecial) score += 10;
            
            if (score >= 90) strength = "Very Strong";
            else if (score >= 70) strength = "Strong";
            else if (score >= 50) strength = "Moderate";
            else if (score >= 30) strength = "Weak";
            else strength = "Very Weak";
        }
        
        public void display() {
            System.out.println("Password: " + maskPassword(password));
            System.out.println("Score: " + score + "/100");
            System.out.println("Strength: " + strength);
            System.out.println("Characteristics:");
            System.out.println("  • Length: " + length + (length >= 12 ? " ✓" : " ✗"));
            System.out.println("  • Uppercase: " + (hasUpper ? "✓" : "✗"));
            System.out.println("  • Lowercase: " + (hasLower ? "✓" : "✗"));
            System.out.println("  • Numbers: " + (hasDigit ? "✓" : "✗"));
            System.out.println("  • Special chars: " + (hasSpecial ? "✓" : "✗"));
            System.out.println();
        }
        
        private String maskPassword(String pwd) {
            if (pwd.length() <= 4) return "*".repeat(pwd.length());
            return pwd.substring(0, 2) + "*".repeat(pwd.length() - 4) + pwd.substring(pwd.length() - 2);
        }
    }
    
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        
        System.out.println("╔════════════════════════════════════════╗");
        System.out.println("║  WiFi Security - Password Analyzer    ║");
        System.out.println("╚════════════════════════════════════════╝");
        System.out.println();
        
        System.out.print("Enter WiFi password to analyze: ");
        String password = scanner.nextLine();
        
        PasswordScore score = new PasswordScore(password);
        score.display();
        
        System.out.println("🔒 Security Recommendations:");
        if (score.length < 12) System.out.println("  • Use at least 12 characters");
        if (!score.hasUpper) System.out.println("  • Add uppercase letters");
        if (!score.hasDigit) System.out.println("  • Add numbers");
        if (!score.hasSpecial) System.out.println("  • Add special characters (!@#$%^&)");
        
        scanner.close();
    }
}
