import java.util.*;
class Student{
    int id;
    string name;
    int mark;
    Student(int id,String name,int mark){
        this.id = id;
        this.name = name;
        this.mark = mark;
    }
    public String toString(){
        return id + "-" + name + "-" + mark;
    }
}
public class ex6 {
    public static void main(tring[] args){
        List<Student>students =  new Arraylist<>();
        students.add(new Student(101,"Sarmila",95));
        students.add(new Student(102, "Priya", 90));
        students.add(new Student(103, "Arun", 78));

        System.out.println("Student List:");
        for (Student s : students) {
            System.out.println(s);
        }

        // 2. Set - stores unique student names
        Set<String> names = new HashSet<>();

        names.add("Ravi");
        names.add("Priya");
        names.add("Arun");
        names.add("Ravi");       // Duplicate is ignored

        System.out.println("\nUnique Names:");
        System.out.println(names);

        // 3. Map - stores ID and student name
        Map<Integer, String> studentMap = new HashMap<>();

        studentMap.put(101, "Ravi");
        studentMap.put(102, "Priya");
        studentMap.put(103, "Arun");

        System.out.println("\nStudent Map:");
        for (Map.Entry<Integer, String> entry : studentMap.entrySet()) {
            System.out.println(entry.getKey() + " : " + entry.getValue());
        }

        // 4. Queue - manages students waiting for service
        Queue<String> queue = new LinkedList<>();

        queue.add("Ravi");
        queue.add("Priya");
        queue.add("Arun");

        System.out.println("\nQueue:");
        while (!queue.isEmpty()) {
            System.out.println("Serving: " + queue.poll());
        }
    }
}
