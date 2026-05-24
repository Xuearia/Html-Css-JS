#include <stdio.h>
#include <stdlib.h>

// 定义链表节点结构体
typedef struct Node {
    int data;
    struct Node* next;
} Node;

// 创建新节点
Node* createNode(int value) {
    Node* newNode = (Node*)malloc(sizeof(Node));
    newNode->data = value;
    newNode->next = NULL;
    return newNode;
}

// 头插法：插到链表最前面
void insertHead(Node** head, int value) {
    Node* newNode = createNode(value);
    newNode->next = *head;  // 新节点指向原来的头
    *head = newNode;        // 新节点成为新的头
}

// 尾插法：插到链表最后面
void insertTail(Node** head, int value) {
    Node* newNode = createNode(value);
    if (*head == NULL) {    // 空链表
        *head = newNode;
        return;
    }
    Node* temp = *head;
    while (temp->next != NULL) temp = temp->next;
    temp->next = newNode;
}

// 指定位置插入（位置从1开始）
void insertAt(Node** head, int pos, int value) {
    if (pos <= 1 || *head == NULL) {
        insertHead(head, value);
        return;
    }
    Node* temp = *head;
    for (int i = 1; i < pos - 1 && temp->next != NULL; i++)
        temp = temp->next;
    Node* newNode = createNode(value);
    newNode->next = temp->next;
    temp->next = newNode;
}

// 按位置删除
void deleteAt(Node** head, int pos) {
    if (*head == NULL) return;

    Node* temp = *head;

    if (pos == 1) {
        *head = temp->next;
        free(temp);
        return;
    }

    for (int i = 1; i < pos - 1 && temp->next != NULL; i++)
        temp = temp->next;

    if (temp->next == NULL) return;

    Node* toDelete = temp->next;
    temp->next = toDelete->next;
    free(toDelete);
}

// 按值删除（只删第一个匹配值）
void deleteValue(Node** head, int value) {
    Node* temp = *head, *prev = NULL;

    while (temp != NULL && temp->data != value) {
        prev = temp;
        temp = temp->next;
    }
    if (temp == NULL) return; // 没找到

    if (prev == NULL) // 删除头节点
        *head = temp->next;
    else
        prev->next = temp->next;

    free(temp);
}

// 查找节点
Node* findNode(Node* head, int value) {
    Node* temp = head;
    while (temp != NULL) {
        if (temp->data == value) return temp;
        temp = temp->next;
    }
    return NULL;
}

// 遍历显示链表
void printList(Node* head) {
    Node* temp = head;
    while (temp != NULL) {
        printf("%d -> ", temp->data);
        temp = temp->next;
    }
    printf("NULL\n");
}

// 释放链表
void freeList(Node* head) {
    Node* temp;
    while (head != NULL) {
        temp = head;
        head = head->next;
        free(temp);
    }
}

// 测试主函数
int main() {
    Node* head = NULL; // 空链表

    printf("=== 创建链表 ===\n");
    insertTail(&head, 10);
    insertTail(&head, 20);
    insertTail(&head, 30);
    printList(head);

    printf("\n=== 头插法插入 5 ===\n");
    insertHead(&head, 5);
    printList(head);

    printf("\n=== 指定位置插入 (在第3个位置插入15) ===\n");
    insertAt(&head, 3, 15);
    printList(head);

    printf("\n=== 删除第2个节点 ===\n");
    deleteAt(&head, 2);
    printList(head);

    printf("\n=== 删除值为20的节点 ===\n");
    deleteValue(&head, 20);
    printList(head);

    printf("\n=== 查找节点值为15 ===\n");
    Node* found = findNode(head, 15);
    if (found)
        printf("找到节点: %d\n", found->data);
    else
        printf("未找到该值\n");

    printf("\n=== 释放链表 ===\n");
    freeList(head);

    return 0;
}
