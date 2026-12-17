# Node class
class Node:
    def __init__(self, data):
        self.data = data
        self.next = None


# Stack
class Stack:
    def __init__(self):
        self.top = None

    def push(self, data):
        new_node = Node(data)
        new_node.next = self.top
        self.top = new_node

    def pop(self):
        if self.top is None:
            print("Stack is empty")
        else:
            print("Popped:", self.top.data)
            self.top = self.top.next

    def display(self):
        temp = self.top
        while temp:
            print(temp.data, end=" ")
            temp = temp.next


# Queue
class Queue:
    def __init__(self):
        self.front = None
        self.rear = None

    def enqueue(self, data):
        new_node = Node(data)

        if self.rear is None:
            self.front = self.rear = new_node
        else:
            self.rear.next = new_node
            self.rear = new_node

    def dequeue(self):
        if self.front is None:
            print("Queue is empty")
        else:
            print("Deleted:", self.front.data)
            self.front = self.front.next

            if self.front is None:
                self.rear = None

    def display(self):
        temp = self.front
        while temp:
            print(temp.data, end=" ")
            temp = temp.next


# Stack operations
stack = Stack()
stack.push(10)
stack.push(20)
stack.push(30)

print("Stack:")
stack.display()

stack.pop()

print("\nStack after pop:")
stack.display()


# Queue operations
queue = Queue()
queue.enqueue(10)
queue.enqueue(20)
queue.enqueue(30)

print("\n\nQueue:")
queue.display()

queue.dequeue()

print("\nQueue after dequeue:")
queue.display()
