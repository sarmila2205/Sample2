import java.util.Scanner;
public class ex1{
    public static void main(String[] args){
        Scanner sc = new Scanner(System.in);
        String name;
        int mark1, mark2, mark3;
        int total; 
        double average;
        System.out.println("Enter student name:" );
        name = sc.nextLine();
        System.out.println("Enter mark1:");
        mark1 = sc.nextInt();
        System.out.println("Enter mark2:");
        mark2 = sc.nextInt();
        System.out.println("Enter mark3:");
        mark3 = sc.nextInt();
        total = mark1+mark2+mark3;
        average = total/3.0;
        System.out.println("Student name:"+ name);
        System.out.println("total mark:"+ total);
        System.out.println("average mark:"+ average);
        if(average>=50){
            System.out.println("pass");
        }else{
                System.out.println("fail");
            }
            sc.close();
        }
    }

