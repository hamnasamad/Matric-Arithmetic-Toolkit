INCLUDE Irvine32.inc

.data

; =====================================
; MATRICES
; =====================================

A DWORD 9 DUP(?)
B DWORD 9 DUP(?)
ResultMatrix DWORD 9 DUP(?)

scalarValue DWORD ?

; =====================================
; LOOP VARIABLES
; =====================================

i DWORD ?
j DWORD ?
k DWORD ?
total DWORD ?
tempValue DWORD ?

; =====================================
; MENU MESSAGES
; =====================================

menuText BYTE "===== MATRIX ARITHMETIC TOOLKIT =====",0

msg1 BYTE "1. Addition C=A+B",0
msg2 BYTE "2. Subtraction C=A-B",0
msg3 BYTE "3. Multiplication C=A*B",0
msg4 BYTE "4. Scalar Multiplication C=K*A",0
msg5 BYTE "5. Exit",0

; =====================================
; INPUT AND OUTPUT MESSAGES
; =====================================

matrixMsgA BYTE "Enter elements of Matrix A:",0
matrixMsgB BYTE "Enter elements of Matrix B:",0

rowMsg BYTE "Enter elements of Row ",0
columnMsg BYTE "Column ",0
colonMsg BYTE ": ",0

scalarMsg BYTE "Enter scalar value: ",0
resultMsg BYTE "Result Matrix:",0
spaceMsg BYTE "   ",0

invalidMsg BYTE "Invalid choice. Try again.",0


.code

; =====================================
; MAIN PROCEDURE
; =====================================

main PROC

MenuLoop:

    ; Display menu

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

    ; Take user's choice

    call Crlf
    call ReadInt

    ; Check selected operation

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

    ; Invalid choice

    mov edx, OFFSET invalidMsg
    call WriteString
    call Crlf

    jmp MenuLoop


; =====================================
; ADDITION OPTION
; =====================================

DoAddition:

    push OFFSET matrixMsgA
    push OFFSET A
    call InputMatrix

    push OFFSET matrixMsgB
    push OFFSET B
    call InputMatrix

    call Addition

    jmp ShowResult


; =====================================
; SUBTRACTION OPTION
; =====================================

DoSubtraction:

    push OFFSET matrixMsgA
    push OFFSET A
    call InputMatrix

    push OFFSET matrixMsgB
    push OFFSET B
    call InputMatrix

    call Subtraction

    jmp ShowResult


; =====================================
; MULTIPLICATION OPTION
; =====================================

DoMultiplication:

    push OFFSET matrixMsgA
    push OFFSET A
    call InputMatrix

    push OFFSET matrixMsgB
    push OFFSET B
    call InputMatrix

    call Multiplication

    jmp ShowResult


; =====================================
; SCALAR MULTIPLICATION OPTION
; =====================================

DoScalar:

    push OFFSET matrixMsgA
    push OFFSET A
    call InputMatrix

    mov edx, OFFSET scalarMsg
    call WriteString
    call ReadInt

    mov scalarValue, eax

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

    call Crlf

    jmp MenuLoop


; =====================================
; EXIT PROGRAM
; =====================================

ExitProgram:

    exit

main ENDP


; =====================================
; INPUT MATRIX PROCEDURE
; Takes 9 elements from user
; =====================================

InputMatrix PROC

    push ebp
    mov ebp, esp

    push esi
    push edi
    push ebx

    ; Get matrix and message addresses

    mov esi, [ebp+8]
    mov edi, [ebp+12]

    ; Display matrix name

    mov edx, edi
    call WriteString
    call Crlf

    mov i, 0


InputRow:

    cmp i, 3
    jge InputDone

    ; Display row number

    mov edx, OFFSET rowMsg
    call WriteString

    mov eax, i
    inc eax
    call WriteDec
    call Crlf

    mov j, 0


InputColumn:

    cmp j, 3
    jge NextRow

    ; Display column number

    mov edx, OFFSET columnMsg
    call WriteString

    mov eax, j
    inc eax
    call WriteDec

    mov edx, OFFSET colonMsg
    call WriteString

    ; Take input

    call ReadInt
    mov tempValue, eax

    ; Calculate array position

    mov eax, i
    imul eax, 3
    add eax, j

    ; Store input in matrix

    mov ebx, tempValue
    mov [esi+eax*4], ebx

    inc j
    jmp InputColumn


NextRow:

    call Crlf
    inc i

    jmp InputRow


InputDone:

    pop ebx
    pop edi
    pop esi

    pop ebp

    ret 8

InputMatrix ENDP


; =====================================
; DISPLAY MATRIX PROCEDURE
; Displays matrix in 3x3 format
; =====================================

DisplayMatrix PROC

    push ebp
    mov ebp, esp

    push esi

    ; Get matrix address

    mov esi, [ebp+8]

    mov i, 0


DisplayRow:

    cmp i, 3
    jge DisplayDone

    mov j, 0


DisplayColumn:

    cmp j, 3
    jge NextDisplayRow

    ; Calculate array position

    mov eax, i
    imul eax, 3
    add eax, j

    ; Display matrix element

    mov eax, [esi+eax*4]
    call WriteInt

    mov edx, OFFSET spaceMsg
    call WriteString

    inc j
    jmp DisplayColumn


NextDisplayRow:

    call Crlf
    inc i

    jmp DisplayRow


DisplayDone:

    pop esi
    pop ebp

    ret 4

DisplayMatrix ENDP


; =====================================
; ADDITION PROCEDURE
; C = A + B
; =====================================

Addition PROC

    mov ecx, 0


AddLoop:

    cmp ecx, 9
    jge AddDone

    ; Get element from A

    mov eax, A[ecx*4]

    ; Add element from B

    add eax, B[ecx*4]

    ; Store result

    mov ResultMatrix[ecx*4], eax

    inc ecx
    jmp AddLoop


AddDone:

    ret

Addition ENDP


; =====================================
; SUBTRACTION PROCEDURE
; C = A - B
; =====================================

Subtraction PROC

    mov ecx, 0


SubLoop:

    cmp ecx, 9
    jge SubDone

    ; Get element from A

    mov eax, A[ecx*4]

    ; Subtract element from B

    sub eax, B[ecx*4]

    ; Store result

    mov ResultMatrix[ecx*4], eax

    inc ecx
    jmp SubLoop


SubDone:

    ret

Subtraction ENDP


; =====================================
; MULTIPLICATION PROCEDURE
; C = A * B
; =====================================

Multiplication PROC

    mov i, 0


OuterLoop:

    cmp i, 3
    jge MultiplyDone

    mov j, 0


MiddleLoop:

    cmp j, 3
    jge NextOuter

    mov total, 0
    mov k, 0


InnerLoop:

    cmp k, 3
    jge StoreResult

    ; Get A[i][k]

    mov eax, i
    imul eax, 3
    add eax, k

    mov edx, A[eax*4]

    ; Get B[k][j]

    mov eax, k
    imul eax, 3
    add eax, j

    ; Multiply elements

    imul edx, B[eax*4]

    ; Add to total

    add total, edx

    inc k
    jmp InnerLoop


StoreResult:

    ; Calculate result position

    mov eax, i
    imul eax, 3
    add eax, j

    ; Store final answer

    mov edx, total
    mov ResultMatrix[eax*4], edx

    inc j
    jmp MiddleLoop


NextOuter:

    inc i
    jmp OuterLoop


MultiplyDone:

    ret

Multiplication ENDP


; =====================================
; SCALAR MULTIPLICATION PROCEDURE
; C = K * A
; =====================================

Scalar PROC

    mov ecx, 0

    ; Store scalar in EBX

    mov ebx, scalarValue


ScalarLoop:

    cmp ecx, 9
    jge ScalarDone

    ; Get element from A

    mov eax, A[ecx*4]

    ; Multiply by scalar

    imul eax, ebx

    ; Store result

    mov ResultMatrix[ecx*4], eax

    inc ecx
    jmp ScalarLoop


ScalarDone:

    ret

Scalar ENDP


; =====================================
; END OF PROGRAM
; =====================================

END main
