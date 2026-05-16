.model small
 .data
 .code
 t1 macro n1, n2
     LOCAL while, 2dig, 1dig, e
     mov al, n1
     sub al, 48
     mov bl, n2
     sub bl, 48
     
     mul bl
     mov bl, al

     mov dl, 10
     mov ah, 2
     int 21h
     mov dl, 13
     int 21h

     cmp bl, 9
     jle 1dig

 2dig:
     mov ax, bx
     mov ah, 0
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
     
     mov ah, 1
     int 21h
     mov bh, al
     
     mov ah, 1
     int 21h
     mov bl, al
     
     cmp bh, 48
     jne run
     cmp bl, 48
     je finish

 run:
     t1 bh, bl
     
     mov dl, 10
     mov ah, 2
     int 21h
     mov dl, 13
     int 21h
 jmp s

 finish:
     mov ah, 4ch
     int 21h
 end
