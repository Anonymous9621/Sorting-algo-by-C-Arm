        AREA    RESET, CODE, READONLY
        ENTRY

        LDR     R4, =Data        ; โหลดที่อยู่ของอาร์เรย์ Data
        LDR     R5, =Size        ; โหลดที่อยู่ของตัวแปร Size
        LDR     R5, [R5]         ; ดึงค่าขนาดของอาร์เรย์ (n)

        MOV     R6, #0           ; i = 0
OUTER_LOOP  
        CMP     R6, R5           ; ตรวจสอบว่า i < n หรือไม่
        BGE     END_SORT         ; ถ้า i >= n ให้ออกจากลูป

        MOV     R7, R6           ; minIndex = i
        ADD     R8, R6, #1       ; j = i + 1

INNER_LOOP  
        CMP     R8, R5           ; ตรวจสอบว่า j < n หรือไม่
        BGE     SWAP_CHECK       ; ถ้า j >= n ให้ไปตรวจสอบการสลับค่า

        LDR     R9, [R4, R7, LSL #2] ; โหลดค่า arr[minIndex]
        LDR     R10, [R4, R8, LSL #2]; โหลดค่า arr[j]

        CMP     R10, R9          ; เปรียบเทียบ arr[j] กับ arr[minIndex]
        BGE     NEXT_J           ; ถ้า arr[j] >= arr[minIndex] ให้ข้ามไปตัวถัดไป
        MOV     R7, R8           ; อัปเดต minIndex = j

NEXT_J  
        ADD     R8, R8, #1       ; j++
        B       INNER_LOOP       ; กลับไปวนลูปหาค่าที่เล็กที่สุด

SWAP_CHECK  
        CMP     R7, R6           ; ถ้า minIndex == i ไม่ต้องสลับ
        BEQ     NEXT_I

        LDR     R9, [R4, R6, LSL #2] ; โหลดค่า arr[i]
        LDR     R10, [R4, R7, LSL #2]; โหลดค่า arr[minIndex]

        STR     R10, [R4, R6, LSL #2] ; arr[i] = arr[minIndex]
        STR     R9, [R4, R7, LSL #2] ; arr[minIndex] = arr[i]

NEXT_I  
        ADD     R6, R6, #1       ; i++
        B       OUTER_LOOP       ; วนลูปต่อ

END_SORT  
        END

Data    DCD     10, 12, 8, 1, 5, 7, 11, 6, 8  ; อาร์เรย์ข้อมูล
Size    DCD     9                             ; ขนาดของอาร์เรย์
