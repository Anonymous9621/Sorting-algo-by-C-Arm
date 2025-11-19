#include <stdio.h>
//insertion sortเริ่มจากตัวแรกเป็นkey 
void insertionSort(int arr[], int n) {
    for (int i = 1; i < n; i++) {  //ตัวแรกไม่ต้องจัด
        int key = arr[i];          // ค่าที่ต้องนำไปแทรก
        int j = i - 1;             //arr[j]ต้องน้อยกว่าkey
        
        while (j >= 0 && arr[j] > key) { 
            arr[j + 1] = arr[j];
            j--;
        }
        arr[j + 1] = key;   //ขยับมาตำแหน่งนึง แปลว่าarr[j]sortแล้ว
    }
}

int main() {
    int arr[] = {10, 12, 8, 1, 5, 7, 11, 6, 8};
    int n = sizeof(arr) / sizeof(arr[0]);
    insertionSort(arr, n);
    for (int i = 0; i < n; i++) {
        printf("%d ", arr[i]);
    }
    return 0;
}
