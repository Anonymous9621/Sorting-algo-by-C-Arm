Data        DCD     10, 12, 8, 1, 5, 7, 11, 6, 8
Size        DCD     9 ; ขนาด

ENTRY       

            LDR     R4, =Data ; โหลดที่อยู่ Data
            LDR     R5, =Size ; โหลดที่อยู่ Size
            LDR     R5, [R5] ; ดึงค่าขนาดของอาร์เรย์ (n)
            ;       ใช้ MOV R5, #9 ได้ แต่โหลดจากเมมโมรี่เลยใช้สองบรรทัด

            MOV     R6, #1 ; i = 1
SORT_LOOP   
            CMP     R6, R5 ; i กับ n
            BGE     END_SORT ; ถ้า i greater or equal to n จะ branch ไปที่ end sort

            LDR     R7, [R4, R6, LSL #2] ; key = arr[i] เพราะ R4 เก็บที่อยู่data R6 เก็บ i LSL #2คือคูณ i ด้วย4
            ;ใช้แทนสี่บรรทัดนี้
            ;MOV    R9, R6
            ;MUL    R9, R9, #4
            ;ADD    R9, R4, R9
            ;LDR    R7, [R9]
            MOV     R8, R6 ; j = i

SHIFT_LOOP  
            SUB     R9, R8, #1 ; j - 1
            CMP     R9, #0 ; ตรวจสอบว่า j >= 0 หรือไม่
            BLT     INSERT_KEY ; ถ้า j < 0 ให้ใส่ key ลงในอาร์เรย์

            LDR     R10, [R4, R9, LSL #2] ; โหลดค่า arr[j]
            CMP     R10, R7 ; เปรียบเทียบ arr[j] กับ key
            BGT     SHIFT_RIGHT ; ถ้า arr[j] > key ให้เลื่อนค่าไปทางขวา

            B       INSERT_KEY ; ถ้า arr[j] <= key ให้แทรก key ได้เลย

SHIFT_RIGHT 
            STR     R10, [R4, R8, LSL #2] ; arr[j+1] = arr[j]
            SUB     R8, R8, #1 ; j--
            B       SHIFT_LOOP ; กลับไปเช็คตัวก่อนหน้า

INSERT_KEY  
            STR     R7, [R4, R8, LSL #2] ; ใส่ key ลงที่ตำแหน่งที่ถูกต้อง
            ADD     R6, R6, #1 ; i++
            B       SORT_LOOP ; วนลูปต่อ

END_SORT    
            END

            ;0x200  0x1 ค่าแรกของอาร์เรย์ (arr[0] = 1)
            ;0x204  0x5 arr[1] = 5
            ;0x208  0x6 arr[2] = 6
            ;0x20C  0x7 arr[3] = 7
            ;0x210  0x8 arr[4] = 8
            ;0x214  0x8 arr[5] = 8
            ;0x218  0xA arr[6] = 10
            ;0x21C  0xB arr[7] = 11
            ;0x220  0xC arr[8] = 12
            ;0x224  0x9 ขนาดของอาร์เรย์ (Size = 9)
