
class Message {
    synchronized void sendMessage(String msg) {
        System.out.println("Sending: " + msg);

        try {
            Thread.sleep(500);
        } catch (InterruptedException e) {
            System.out.println(e);
        }

        System.out.println("Message sent: " + msg);
    }
}

class User extends Thread {
    Message m;
    String msg;

    User(Message m, String msg) {
        this.m = m;
        this.msg = msg;
    }

    @Override
    public void run() {
        m.sendMessage(msg);
    }
}

public class Main {
    public static void main(String[] args) {
        Message m = new Message();

        User u1 = new User(m, "Hello");
        User u2 = new User(m, "How are you?");
        User u3 = new User(m, "Good Morning");

        u1.start();
        u2.start();
        u3.start();
    }
}
