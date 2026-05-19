.model small
.stack 100h
.data
    msg1 db 'Simple Bubble Shooter Simulation$',0
    msg2 db 0Ah,0Dh,'Press any key to shoot...$'
    msg3 db 0Ah,0Dh,'Target Hit! Game Over.$'
.code
main proc
    mov ax, @data
    mov ds, ax

    mov ah, 09h
    lea dx, msg1
    int 21h

    mov ah, 02h
    mov dl, 'O'     ; bubble symbol
    mov cx, 5       ; print 5 bubbles
print_bubbles:
    int 21h
    mov dl, ' '
    int 21h
    loop print_bubbles

    mov ah, 09h
    lea dx, msg2
    int 21h

    mov ah, 1
    int 21h

    mov cx, 5        
    mov ah, 02h
shoot_loop:
    mov dl, '*'
    int 21h          
    mov dl, 08h
    int 21h          
    loop shoot_loop

    mov ah, 09h
    lea dx, msg3
    int 21h

    mov ah, 4Ch
    int 21h
main endp
end main
