import java.util.Arrays;

class ArrayListJava {
    private int[] arr;
    private int size;
    private int capacity;
    
    public ArrayListJava(int capacity) {
        this.capacity = capacity;
        this.arr = new int[capacity];
        this.size = 0;
    }
    
    public void create(int[] elements) {
        for (int elem : elements) {
            if (size < capacity) {
                arr[size++] = elem;
            }
        }
    }
    
    public void traverse() {
        System.out.print("Array List: ");
        for (int i = 0; i < size; i++) {
            System.out.print(arr[i] + " ");
        }
        System.out.println();
    }
    
    public void insert(int index, int value) {
        if (index < 0 || index > size) {
            System.out.println("Invalid index");
            return;
        }
        
        if (size == capacity) {
            resize();
        }
        
        for (int i = size; i > index; i--) {
            arr[i] = arr[i - 1];
        }
        
        arr[index] = value;
        size++;
    }
    
    public void add(int value) {
        insert(size, value);
    }
    
    public void delete(int index) {
        if (index < 0 || index >= size) {
            System.out.println("Invalid index");
            return;
        }
        
        for (int i = index; i < size - 1; i++) {
            arr[i] = arr[i + 1];
        }
        size--;
    }
    
    private void resize() {
        capacity *= 2;
        arr = Arrays.copyOf(arr, capacity);
    }
}




class NodeJava {
    int data;
    NodeJava next;
    
    public NodeJava(int data) {
        this.data = data;
        this.next = null;
    }
}

class LinkedListJava {
    private NodeJava head;
    
    public void create(int[] elements) {
        if (elements.length == 0) return;
        
        head = new NodeJava(elements[0]);
        NodeJava current = head;
        
        for (int i = 1; i < elements.length; i++) {
            current.next = new NodeJava(elements[i]);
            current = current.next;
        }
    }
    
    public void traverse() {
        System.out.print("Linked List: ");
        NodeJava current = head;
        while (current != null) {
            System.out.print(current.data + " ");
            current = current.next;
        }
        System.out.println();
    }
    
    public void insert(int index, int value) {
        NodeJava newNode = new NodeJava(value);
        
        if (index == 0) {
            newNode.next = head;
            head = newNode;
            return;
        }
        
        NodeJava current = head;
        for (int i = 0; current != null && i < index - 1; i++) {
            current = current.next;
        }
        
        if (current == null) {
            System.out.println("Invalid index");
            return;
        }
        
        newNode.next = current.next;
        current.next = newNode;
    }
    
    public void add(int value) {
        NodeJava newNode = new NodeJava(value);
        
        if (head == null) {
            head = newNode;
            return;
        }
        
        NodeJava current = head;
        while (current.next != null) {
            current = current.next;
        }
        current.next = newNode;
    }
    
    public void delete(int index) {
        if (head == null) return;
        
        if (index == 0) {
            head = head.next;
            return;
        }
        
        NodeJava current = head;
        for (int i = 0; current != null && i < index - 1; i++) {
            current = current.next;
        }
        
        if (current == null || current.next == null) {
            System.out.println("Invalid index");
            return;
        }
        
        current.next = current.next.next;
    }
}




public class MainJava {
    public static void main(String[] args) {
        System.out.println("=== Java Implementation ===");
        
        
        ArrayListJava arrList = new ArrayListJava(5);
        arrList.create(new int[]{1, 2, 3});
        arrList.traverse();
        arrList.insert(1, 99);
        arrList.add(100);
        arrList.delete(2);
        arrList.traverse();
        
        
        LinkedListJava linkedList = new LinkedListJava();
        linkedList.create(new int[]{10, 20, 30});
        linkedList.traverse();
        linkedList.insert(1, 99);
        linkedList.add(100);
        linkedList.delete(2);
        linkedList.traverse();
    }
}