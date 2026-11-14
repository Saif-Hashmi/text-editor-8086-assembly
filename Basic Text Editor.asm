
;   Project 4 (Basic Text Editor)

;   M.Tayab Yahya     (F2024266554)
;   Saif Hashmi       (F2024266593)
;   Rohan Khalid Awan (F2024266587)
;   Naseem Khan       (F2024266573)
;   M.Waqas           (F20242661173)



.model small
.stack 100h
.data

    msg db 0ah,0dh,"Text saved successfully!$"
    buffer db 500 dup('$')
    filename db "text.txt",0
    
.code
main proc
    mov ax, @data
    mov ds, ax
    
    lea si, buffer
    
input:
    mov ah, 01h
    int 21h
    cmp al, 0dh
    je save_file
    
    mov [si], al
    inc si
    jmp input
    
save_file:
    mov di, si
    lea si, buffer
    sub di, si   ;di=number of characters
    
    ;create a file
    mov ah, 3Ch
    mov cx, 0
    lea dx, filename
    int 21h
    mov bx, ax   ;storing our file handle (identifier of that created file)
    
    ;enter text into that file
    mov ah, 40h
    mov cx, di
    lea dx, buffer
    int 21h
    
    ;close that file
    mov ah, 3Eh
    int 21h
    
    ;successmsg
    mov ah, 09h
    lea dx, msg 
    int 21h
    
    mov ah, 08h
    int 21h
    
    mov ah, 4Ch
    int 21h
    
main endp  
end main