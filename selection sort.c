#include <stdio.h>
//selection sort จะเอาตัวซ้ายสุดเป็นcurr ถ้าเจอตัวที่น้อยกว่าก็จะสลับ
void selectionSort(int arr[], int n) {
    for (int i = 0; i < n - 1; i++) { 
        int min = i;  

        for (int j = i + 1; j < n; j++) { 
            if (arr[j] < arr[min]) {
                min = j;
            }
        }
        int temp = arr[min];
        arr[min] = arr[i];
        arr[i] = temp;
    }
}


int main() {
    int arr[] = {10, 12, 8, 1, 5, 7, 11, 6, 8};
    int n = sizeof(arr) / sizeof(arr[0]);
   selectionSort(arr, n); 
    for (int i = 0; i < n; i++) {
        printf("%d ", arr[i]);
    }
    return 0;
}
