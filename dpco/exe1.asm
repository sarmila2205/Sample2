; Addition using different addressing modes
; Works in EMU8086 / MASM / TASM

DATA SEGMENT
    num1 DB 05h        ; first number
    num2 DB 03h        ; second number
    sum1 DB ?          ; result (immediate mode)
    sum2 DB ?          ; result (direct mode)
    sum3 DB ?          ; result (register indirect mode)
    sum4 DB ?          ; result (based + index mode)
DATA ENDS

CODE SEGMENT
    ASSUME CS:CODE, DS:DATA

START:
    MOV AX, DATA       ; initialize DS
    MOV DS, AX

    ; ----------------------------
    ; Immediate Addressing Mode
    ; ----------------------------
    MOV AL, 05h        ; load immediate value
    ADD AL, 03h        ; add immediate value
    MOV sum1, AL       ; store result

    ; ----------------------------
    ; Direct Addressing Mode
    ; ----------------------------
    ;MOV AL, num1       ; load num1 directly
    ;ADD AL, num2       ; add num2 directly
    ;MOV sum2, AL       ; store result

    ; ----------------------------
    ; Register Indirect Addressing Mode
    ; ----------------------------
    ;LEA SI, num1       ; SI ? address of num1
    ;MOV AL, [SI]       ; load num1 via [SI]
    ;INC SI             ; SI ? num2
    ;ADD AL, [SI]       ; add num2 via [SI]
    ;MOV sum3, AL       ; store result

    ; ----------------------------
    ; Based + Indexed Addressing Mode
    ; ----------------------------
    ;MOV BX, OFFSET num1
    ;MOV SI, 1
    ;MOV AL, [BX]       ; num1
    ;ADD AL, [BX+SI]    ; num2 using BX+SI
    ;MOV sum4, AL       ; store result

    ; ----------------------------
    ; Exit to DOS
    ; ----------------------------
    MOV AH, 4CH
    INT 21H

CODE ENDS
END START