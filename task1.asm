.model small
 .data
 .code
 t1 macro
     LOCAL while, 2dig, 1dig, e
     mov bl, 0
     mov cl, 5
     while:
         mov ah, 1
         int 21h
         sub al, 48
         add bl, al
     loop while

     mov dl, 10
     mov ah, 2
     int 21h
     mov dl, 13
     int 21h

     cmp bl, 9
     jle 1dig
 2dig:
     mov ax, bx
     mov dl, 10
     div dl
     mov bx, ax
     mov dl, bl
     add dl, 48
     mov ah, 2
     int 21h
     mov dl, bh
     add dl, 48
     int 21h
     jmp e
 1dig:
     mov dl, bl
     add dl, 48
     mov ah, 2
     int 21h
 e:
 endM

 s:
     mov ax, @data
     mov ds, ax
     mov cx, 5
 l1:
     t1
 loop l1

     mov ah, 4ch
     int 21h
 end

