INCLUDE Irvine32.inc

.data

; Matrices
A DWORD 9 DUP(?)
B DWORD 9 DUP(?)
ResultMatrix DWORD 9 DUP(?)

scalarValue DWORD ?

; Variables for loops
i DWORD ?
j DWORD ?
k DWORD ?
total DWORD ?
index DWORD ?

; Menu messages
menuText BYTE "===== MATRIX ARITHMETIC TOOLKIT =====",0
msg1 BYTE "1. Addition",0
msg2 BYTE "2. Subtraction",0
msg3 BYTE "3. Multiplication",0
msg4 BYTE "4. Scalar Multiplication",0
msg5 BYTE "5. Exit",0

choiceMsg BYTE "Enter your choice: ",0
matrixAMsg BYTE "Enter 9 elements of Matrix A:",0
matrixBMsg BYTE "Enter 9 elements of Matrix B:",0
scalarMsg BYTE "Enter scalar value: ",0
resultMsg BYTE "Result Matrix:",0
invalidMsg BYTE "Invalid choice!",0
space BYTE " ",0


.code

; =====================================
; PROCEDURE 1: INPUT MATRIX
; =====================================

InputMatrix PROC

    push ebp
    mov ebp, esp

    push esi
    push ecx

    mov esi, [ebp+8]
    mov ecx, 0

InputLoop:

    cmp ecx, 9
    jge InputDone

    call ReadInt

    mov [esi+ecx*4], eax

    inc ecx
    jmp InputLoop

InputDone:

    pop ecx
    pop esi

    pop ebp
    ret 4

InputMatrix ENDP


; =====================================
; PROCEDURE 2: DISPLAY MATRIX
; =====================================

DisplayMatrix PROC

    push ebp
    mov ebp, esp

    push esi

    mov esi, [ebp+8]

    mov index, 0

DisplayLoop:

    cmp index, 9
    jge DisplayDone

    mov eax, index
    mov eax, [esi+eax*4]

    call WriteInt

    mov edx, OFFSET space
    call WriteString

    inc index

    mov eax, index
    mov edx, 0
    mov ebx, 3
    div ebx

    cmp edx, 0
    je NextLine

    jmp DisplayLoop

NextLine:

    call Crlf
    jmp DisplayLoop

DisplayDone:

    pop esi
    pop ebp

    ret 4

DisplayMatrix ENDP


; =====================================
; PROCEDURE 3: ADDITION
; C = A + B
; =====================================

Addition PROC

    push ebp
    mov ebp, esp

    push esi
    push edi
    push ebx

    mov esi, [ebp+8]
    mov edi, [ebp+12]
    mov ebx, [ebp+16]

    mov ecx, 0

AddLoop:

    cmp ecx, 9
    jge AddDone

    mov eax, [esi+ecx*4]
    add eax, [edi+ecx*4]

    mov [ebx+ecx*4], eax

    inc ecx
    jmp AddLoop

AddDone:

    pop ebx
    pop edi
    pop esi

    pop ebp
    ret 12

Addition ENDP


; =====================================
; PROCEDURE 4: SUBTRACTION
; C = A - B
; =====================================

Subtraction PROC

    push ebp
    mov ebp, esp

    push esi
    push edi
    push ebx

    mov esi, [ebp+8]
    mov edi, [ebp+12]
    mov ebx, [ebp+16]

    mov ecx, 0

SubLoop:

    cmp ecx, 9
    jge SubDone

    mov eax, [esi+ecx*4]
    sub eax, [edi+ecx*4]

    mov [ebx+ecx*4], eax

    inc ecx
    jmp SubLoop

SubDone:

    pop ebx
    pop edi
    pop esi

    pop ebp
    ret 12

Subtraction ENDP


; =====================================
; PROCEDURE 5: MULTIPLICATION
; C = A x B
; THREE NESTED LOOPS
; =====================================

Multiplication PROC

    push ebp
    mov ebp, esp

    push esi
    push edi
    push ebx

    mov esi, [ebp+8]
    mov edi, [ebp+12]
    mov ebx, [ebp+16]

    mov i, 0

OuterLoop:

    cmp i, 3
    jge MultiplyDone

    mov j, 0

MiddleLoop:

    cmp j, 3
    jge NextRow

    mov total, 0
    mov k, 0

InnerLoop:

    cmp k, 3
    jge StoreAnswer

    ; Find A[i][k]

    mov eax, i
    imul eax, 3
    add eax, k

    mov eax, [esi+eax*4]

    ; Find B[k][j]

    mov edx, k
    imul edx, 3
    add edx, j

    ; Multiply both elements

    imul eax, DWORD PTR [edi+edx*4]

    ; Add answer to total

    add total, eax

    inc k
    jmp InnerLoop


StoreAnswer:

    ; Find C[i][j]

    mov eax, i
    imul eax, 3
    add eax, j

    mov edx, total

    mov [ebx+eax*4], edx

    inc j
    jmp MiddleLoop


NextRow:

    inc i
    jmp OuterLoop


MultiplyDone:

    pop ebx
    pop edi
    pop esi

    pop ebp
    ret 12

Multiplication ENDP


; =====================================
; PROCEDURE 6: SCALAR MULTIPLICATION
; C = k x A
; =====================================

Scalar PROC

    push ebp
    mov ebp, esp

    push esi
    push edi
    push ebx

    mov esi, [ebp+8]
    mov ebx, [ebp+12]
    mov edi, [ebp+16]

    mov ecx, 0

ScalarLoop:

    cmp ecx, 9
    jge ScalarDone

    mov eax, [esi+ecx*4]

    imul eax, ebx

    mov [edi+ecx*4], eax

    inc ecx
    jmp ScalarLoop

ScalarDone:

    pop ebx
    pop edi
    pop esi

    pop ebp
    ret 12

Scalar ENDP


; =====================================
; MAIN PROGRAM
; =====================================

main PROC

Menu:

    call Crlf

    mov edx, OFFSET menuText
    call WriteString
    call Crlf

    mov edx, OFFSET msg1
    call WriteString
    call Crlf

    mov edx, OFFSET msg2
    call WriteString
    call Crlf

    mov edx, OFFSET msg3
    call WriteString
    call Crlf

    mov edx, OFFSET msg4
    call WriteString
    call Crlf

    mov edx, OFFSET msg5
    call WriteString
    call Crlf

    mov edx, OFFSET choiceMsg
    call WriteString

    call ReadInt

    cmp eax, 1
    je DoAddition

    cmp eax, 2
    je DoSubtraction

    cmp eax, 3
    je DoMultiplication

    cmp eax, 4
    je DoScalar

    cmp eax, 5
    je ExitProgram

    mov edx, OFFSET invalidMsg
    call WriteString

    jmp Menu


; =====================================
; ADDITION
; =====================================

DoAddition:

    call Crlf

    mov edx, OFFSET matrixAMsg
    call WriteString
    call Crlf

    push OFFSET A
    call InputMatrix

    mov edx, OFFSET matrixBMsg
    call WriteString
    call Crlf

    push OFFSET B
    call InputMatrix

    push OFFSET ResultMatrix
    push OFFSET B
    push OFFSET A

    call Addition

    jmp ShowResult


; =====================================
; SUBTRACTION
; =====================================

DoSubtraction:

    call Crlf

    mov edx, OFFSET matrixAMsg
    call WriteString
    call Crlf

    push OFFSET A
    call InputMatrix

    mov edx, OFFSET matrixBMsg
    call WriteString
    call Crlf

    push OFFSET B
    call InputMatrix

    push OFFSET ResultMatrix
    push OFFSET B
    push OFFSET A

    call Subtraction

    jmp ShowResult


; =====================================
; MULTIPLICATION
; =====================================

DoMultiplication:

    call Crlf

    mov edx, OFFSET matrixAMsg
    call WriteString
    call Crlf

    push OFFSET A
    call InputMatrix

    mov edx, OFFSET matrixBMsg
    call WriteString
    call Crlf

    push OFFSET B
    call InputMatrix

    push OFFSET ResultMatrix
    push OFFSET B
    push OFFSET A

    call Multiplication

    jmp ShowResult


; =====================================
; SCALAR MULTIPLICATION
; =====================================

DoScalar:

    call Crlf

    mov edx, OFFSET matrixAMsg
    call WriteString
    call Crlf

    push OFFSET A
    call InputMatrix

    mov edx, OFFSET scalarMsg
    call WriteString

    call ReadInt

    mov scalarValue, eax

    push OFFSET ResultMatrix
    push scalarValue
    push OFFSET A

    call Scalar

    jmp ShowResult


; =====================================
; DISPLAY RESULT
; =====================================

ShowResult:

    call Crlf

    mov edx, OFFSET resultMsg
    call WriteString
    call Crlf

    push OFFSET ResultMatrix
    call DisplayMatrix

    jmp Menu


; =====================================
; EXIT
; =====================================

ExitProgram:

    exit

main ENDP

END main