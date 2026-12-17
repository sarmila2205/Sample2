class Node:
    def __init__(self, data):
        self.data = data
        self.next = None


class LinkedList:
    def __init__(self):
        self.head = None

    
    def insert(self, data):
        new = Node(data)
        new.next = self.head
        self.head = new

    
    def delete(self):
        if self.head is not None:
            self.head = self.head.next

    
    def display(self):
        temp = self.head
        while temp:
            print(temp.data, end=" -> ")
            temp = temp.next
        print("None")



l = LinkedList()

l.insert(10)
l.insert(20)
l.insert(30)

print("Before deletion:")
l.display()

l.delete()

print("After deletion:")
l.display()
