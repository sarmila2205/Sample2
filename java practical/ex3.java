abstract class Animal{
    abstract void sound();
    void eat(){
        System.out.println("Animal eats food");
    }
    }
    class Dog extends Animal {
        void sound(){
            System.out.println("dog barks");
        }
    }
    class Puppy extends Dog{
        void play(){
            System.out.println("puppy plays");
        }
    }
    class Cat extends Animal{
        void sound(){
            System.out.println("cat meows");
        }
    }
public class ex3 {
    public static void main(String [] args){
        Dog d = new Dog();
        d.eat();
        d.sound();
        Puppy p = new Puppy();
        p.eat();
        p.sound();
        p.play();
        Cat c = new Cat();
        c.eat();
        c.sound();
    }
}
