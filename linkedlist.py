class ArrayListPython:
    def __init__(self, capacity=10):
        self.capacity = capacity
        self.size = 0
        self.arr = [0] * capacity
    
    def create(self, elements):
        for elem in elements:
            if self.size < self.capacity:
                self.arr[self.size] = elem
                self.size += 1
            else:
                self._resize()
                self.arr[self.size] = elem
                self.size += 1
    
    def traverse(self):
        print("Array List:", self.arr[:self.size])
    
    def insert(self, index, value):
        if index < 0 or index > self.size:
            print("Invalid index")
            return
        
        if self.size == self.capacity:
            self._resize()
        
        for i in range(self.size, index, -1):
            self.arr[i] = self.arr[i-1]
        
        self.arr[index] = value
        self.size += 1
    
    def add(self, value):
        self.insert(self.size, value)
    
    def delete(self, index):
        if index < 0 or index >= self.size:
            print("Invalid index")
            return
        
        for i in range(index, self.size - 1):
            self.arr[i] = self.arr[i+1]
        self.size -= 1
    
    def _resize(self):
        self.capacity *= 2
        new_arr = [0] * self.capacity
        for i in range(self.size):
            new_arr[i] = self.arr[i]
        self.arr = new_arr



class NodePython:
    def __init__(self, data):
        self.data = data
        self.next = None

class LinkedListPython:
    def __init__(self):
        self.head = None
    
    def create(self, elements):
        if not elements:
            return
        
        self.head = NodePython(elements[0])
        current = self.head
        
        for elem in elements[1:]:
            current.next = NodePython(elem)
            current = current.next
    
    def traverse(self):
        print("Linked List:", end=" ")
        current = self.head
        while current:
            print(current.data, end=" ")
            current = current.next
        print()
    
    def insert(self, index, value):
        new_node = NodePython(value)
        
        if index == 0:
            new_node.next = self.head
            self.head = new_node
            return
        
        current = self.head
        for _ in range(index - 1):
            if current is None:
                print("Invalid index")
                return
            current = current.next
        
        if current is None:
            print("Invalid index")
            return
        
        new_node.next = current.next
        current.next = new_node
    
    def add(self, value):
        new_node = NodePython(value)
        
        if self.head is None:
            self.head = new_node
            return
        
        current = self.head
        while current.next:
            current = current.next
        current.next = new_node
    
    def delete(self, index):
        if self.head is None:
            return
        
        if index == 0:
            self.head = self.head.next
            return
        
        current = self.head
        for _ in range(index - 1):
            if current is None:
                print("Invalid index")
                return
            current = current.next
        
        if current is None or current.next is None:
            print("Invalid index")
            return
        
        current.next = current.next.next




if __name__ == "__main__":
    print("Python Implementation")
    
   
    arr_list = ArrayListPython(5)
    arr_list.create([1, 2, 3])
    arr_list.traverse()
    arr_list.insert(1, 99)
    arr_list.add(100)
    arr_list.delete(2)
    arr_list.traverse()
    
    
    linked_list = LinkedListPython()
    linked_list.create([10, 20, 30])
    linked_list.traverse()
    linked_list.insert(1, 99)
    linked_list.add(100)
    linked_list.delete(2)
    linked_list.traverse()