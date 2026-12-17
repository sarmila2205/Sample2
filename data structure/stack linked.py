# Node class
class Node:
    def __init__(self, data):
        self.data = data
        self.next = None


# Stack class
class Stack:
    def __init__(self):
        self.top = None

    # Check if stack is empty
    def is_empty(self):
        return self.top is None

    # Push operation
    def push(self, data):
        new_node = Node(data)
        new_node.next = self.top
        self.top = new_node
        print(data, "pushed")

    # Pop operation
    def pop(self):
        if self.is_empty():
            print("Stack is Empty")
            return
        print(self.top.data, "popped")
        self.top = self.top.next

    # Peek operation
    def peek(self):
        if self.is_empty():
            print("Stack is Empty")
        else:
            print("Top element:", self.top.data)

    # Display stack
    def display(self):
        if self.is_empty():
            print("Stack is Empty")
            return

        temp = self.top
        print("Stack elements:")
        while temp:
            print(temp.data)
            temp = temp.next


# Main Program
s = Stack()

s.push(10)
s.push(20)
s.push(30)

s.display()

s.peek()

s.pop()

s.display()

print("Is Stack Empty?", s.is_empty())
