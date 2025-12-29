; ------------------------------------------------------
; STUDENT RECORD SYSTEM (EMU8086)
; Takes marks of 3 subjects, calculates total and grade
; ------------------------------------------------------

.model small
.stack 100h
.data
msg1 db 'Enter Marks of Subject 1 (0-100): $'
msg2 db 0Ah,0Dh,'Enter Marks of Subject 2 (0-100): $'
msg3 db 0Ah,0Dh,'Enter Marks of Subject 3 (0-100): $'
msg_total db 0Ah,0Dh,'Total Marks = $'
msg_grade db 0Ah,0Dh,'Grade = $'

marks1 db ?
marks2 db ?
marks3 db ?
total db ?
grade db ?

.code
main proc
    mov ax, @data
    mov ds, ax

; -------- Input Marks 1 --------
    lea dx, msg1
    mov ah, 09h
    int 21h

    mov ah, 01h        ; input 1st digit
    int 21h
    sub al, 30h
    mov bl, al
    mov ah, 01h        ; input 2nd digit
    int 21h
    sub al, 30h
    mov bh, al
    mov al, bl
    mov ah, 0
    mov cx, 10
    mul cx
    add al, bh
    mov marks1, al

; -------- Input Marks 2 --------
    lea dx, msg2
    mov ah, 09h
    int 21h

    mov ah, 01h
    int 21h
    sub al, 30h
    mov bl, al
    mov ah, 01h
    int 21h
    sub al, 30h
    mov bh, al
    mov al, bl
    mov ah, 0
    mov cx, 10
    mul cx
    add al, bh
    mov marks2, al

; -------- Input Marks 3 --------
    lea dx, msg3
    mov ah, 09h
    int 21h

    mov ah, 01h
    int 21h
    sub al, 30h
    mov bl, al
    mov ah, 01h
    int 21h
    sub al, 30h
    mov bh, al
    mov al, bl
    mov ah, 0
    mov cx, 10
    mul cx
    add al, bh
    mov marks3, al

; -------- Calculate Total --------
    mov al, marks1
    add al, marks2
    add al, marks3
    mov total, al

; -------- Display Total --------
    lea dx, msg_total
    mov ah, 09h
    int 21h

    mov al, total
    aam                 ; adjust for ASCII output
    add ax, 3030h
    mov dx, ax
    mov ah, 02h
    mov dl, dh
    int 21h
    mov dl, dl
    int 21h

; -------- Determine Grade --------
    lea dx, msg_grade
    mov ah, 09h
    int 21h

    mov al, total
    cmp al, 240         ; 80 avg ? 3*80=240
    jge grade_A
    cmp al, 180         ; 60 avg
    jge grade_B
    cmp al, 150         ; 50 avg
    jge grade_C
    jmp grade_F

grade_A:
    mov dl, 'A'
    jmp print_grade
grade_B:
    mov dl, 'B'
    jmp print_grade
grade_C:
    mov dl, 'C'
    jmp print_grade
grade_F:
    mov dl, 'F'

print_grade:
    mov ah, 02h
    int 21h

; -------- Exit Program --------
    mov ah, 4Ch
    int 21h
main endp
end main