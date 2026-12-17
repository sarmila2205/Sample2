class Student {
    int id;
    String name;
    double mark;
    static String college = "KGISL College";
    Student() {
        id = 0;
        name = "Unknown";
        mark = 0;
    }
    Student(int id, String name, double mark) {
        this.id = id;
        this.name = name;
        this.mark = mark;
    }
  
    void display() {
        System.out.println("Student ID   : " + id);
        System.out.println("Student Name : " + name);
        System.out.println("Mark         : " + mark);
        System.out.println("College      : " + college);
        System.out.println();
    }
}

public class ex2 {
    public static void main(String[] args) {
        Student s1 = new Student();
        Student s2 = new Student(101, "Sarmila", 85.5);
        s1.display();
        s2.display();
    }
}