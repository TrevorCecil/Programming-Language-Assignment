#include <stdio.h>
#include <stdlib.h>




typedef struct {
    int* arr;
    int size;
    int capacity;
} ArrayListC;

ArrayListC* createArrayListC(int capacity) {
    ArrayListC* list = (ArrayListC*)malloc(sizeof(ArrayListC));
    list->capacity = capacity;
    list->size = 0;
    list->arr = (int*)malloc(capacity * sizeof(int));
    return list;
}

void createC(ArrayListC* list, int elements[], int n) {
    for (int i = 0; i < n && list->size < list->capacity; i++) {
        list->arr[list->size++] = elements[i];
    }
}

void traverseC(ArrayListC* list) {
    printf("Array List: ");
    for (int i = 0; i < list->size; i++) {
        printf("%d ", list->arr[i]);
    }
    printf("\n");
}

void insertC(ArrayListC* list, int index, int value) {
    if (index < 0 || index > list->size) {
        printf("Invalid index\n");
        return;
    }
    
    if (list->size == list->capacity) {
        list->capacity *= 2;
        list->arr = (int*)realloc(list->arr, list->capacity * sizeof(int));
    }
    
    for (int i = list->size; i > index; i--) {
        list->arr[i] = list->arr[i - 1];
    }
    
    list->arr[index] = value;
    list->size++;
}

void addC(ArrayListC* list, int value) {
    insertC(list, list->size, value);
}

void deleteC(ArrayListC* list, int index) {
    if (index < 0 || index >= list->size) {
        printf("Invalid index\n");
        return;
    }
    
    for (int i = index; i < list->size - 1; i++) {
        list->arr[i] = list->arr[i + 1];
    }
    list->size--;
}




typedef struct NodeC {
    int data;
    struct NodeC* next;
} NodeC;

typedef struct {
    NodeC* head;
} LinkedListC;

LinkedListC* createLinkedListC() {
    LinkedListC* list = (LinkedListC*)malloc(sizeof(LinkedListC));
    list->head = NULL;
    return list;
}

void createLinkedList(LinkedListC* list, int elements[], int n) {
    if (n == 0) return;
    
    list->head = (NodeC*)malloc(sizeof(NodeC));
    list->head->data = elements[0];
    list->head->next = NULL;
    
    NodeC* current = list->head;
    
    for (int i = 1; i < n; i++) {
        current->next = (NodeC*)malloc(sizeof(NodeC));
        current = current->next;
        current->data = elements[i];
        current->next = NULL;
    }
}

void traverseLinkedList(LinkedListC* list) {
    printf("Linked List: ");
    NodeC* current = list->head;
    while (current != NULL) {
        printf("%d ", current->data);
        current = current->next;
    }
    printf("\n");
}

void insertLinkedList(LinkedListC* list, int index, int value) {
    NodeC* newNode = (NodeC*)malloc(sizeof(NodeC));
    newNode->data = value;
    
    if (index == 0) {
        newNode->next = list->head;
        list->head = newNode;
        return;
    }
    
    NodeC* current = list->head;
    for (int i = 0; current != NULL && i < index - 1; i++) {
        current = current->next;
    }
    
    if (current == NULL) {
        printf("Invalid index\n");
        free(newNode);
        return;
    }
    
    newNode->next = current->next;
    current->next = newNode;
}

void addLinkedList(LinkedListC* list, int value) {
    NodeC* newNode = (NodeC*)malloc(sizeof(NodeC));
    newNode->data = value;
    newNode->next = NULL;
    
    if (list->head == NULL) {
        list->head = newNode;
        return;
    }
    
    NodeC* current = list->head;
    while (current->next != NULL) {
        current = current->next;
    }
    current->next = newNode;
}

void deleteLinkedList(LinkedListC* list, int index) {
    if (list->head == NULL) return;
    
    if (index == 0) {
        NodeC* temp = list->head;
        list->head = list->head->next;
        free(temp);
        return;
    }
    
    NodeC* current = list->head;
    for (int i = 0; current != NULL && i < index - 1; i++) {
        current = current->next;
    }
    
    if (current == NULL || current->next == NULL) {
        printf("Invalid index\n");
        return;
    }
    
    NodeC* temp = current->next;
    current->next = current->next->next;
    free(temp);
}


int main() {
    printf("=== C Implementation ===\n");
    
   
    ArrayListC* arrList = createArrayListC(5);
    int elements[] = {1, 2, 3};
    createC(arrList, elements, 3);
    traverseC(arrList);
    insertC(arrList, 1, 99);
    addC(arrList, 100);
    deleteC(arrList, 2);
    traverseC(arrList);
    
    
    LinkedListC* linkedList = createLinkedListC();
    createLinkedList(linkedList, elements, 3);
    traverseLinkedList(linkedList);
    insertLinkedList(linkedList, 1, 99);
    addLinkedList(linkedList, 100);
    deleteLinkedList(linkedList, 2);
    traverseLinkedList(linkedList);
    
    
    free(arrList->arr);
    free(arrList);
    
    
    NodeC* current = linkedList->head;
    while (current != NULL) {
        NodeC* temp = current;
        current = current->next;
        free(temp);
    }
    free(linkedList);
    
    return 0;
}