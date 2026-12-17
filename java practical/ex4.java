interface Payment{
    void pay(double amount);
}
class CreditCard implements Payment{
    public void pay(double amount){
        System.out.println("Payment of Rs."+amount+"using Credit Card");
    }
}
    class UPI implements Payment{
    public void pay(double amount){
    System.out.println("Payment of Rs."+amount+"using Credit Card");
    }
    }
    class UPI implements Payment{
    public void pay(double amount){
    System.out.println("Payment of Rs."+amount+"using UPI");
    }
    }
public class Main{
    public static void main(String[] args){
    Payment p;
    p = new CreditCard();
    p.pay(5000);
    }
}
