.model small
 .data
 .code
 t1 macro num
     LOCAL while, finish
     mov bx, 0
     mov cx, 3
     
     while:
         mov ah, 1
         int 21h
         cmp al, 13
         je finish
         
         sub al, 48
         mov ah, 0
         mov si, ax
         
         mov ax, bx
         mov dx, 10
         mul dx
         mov bx, ax
         
         add bx, si
     loop while

     finish:
         mov num, bx
 endM

 s:
     mov ax, @data
     mov ds, ax
     
     t1 bx
     
     cmp bx, 0
     je e

     mov dl, 10
     mov ah, 2
     int 21h
     mov dl, 13
     int 21h

     cmp bx, 9
     jle 1dig

 2dig:
     mov ax, bx
     mov dx, 0
     mov cx, 100
     div cx
     
     mov si, dx
     
     cmp al, 0
     je skip100
     
     mov dl, al
     add dl, 48
     mov ah, 2
     int 21h

 skip100:
     mov ax, si
     mov dx, 0
     mov cx, 10
     div cx
     
     mov si, dx
     mov dl, al
     add dl, 48
     mov ah, 2
     int 21h
     
     mov ax, si
     mov dl, al
     add dl, 48
     mov ah, 2
     int 21h
     
     mov dl, 10
     mov ah, 2
     int 21h
     mov dl, 13
     int 21h
     jmp s

 1dig:
     mov dl, bl
     add dl, 48
     mov ah, 2
     int 21h
     
     mov dl, 10
     mov ah, 2
     int 21h
     mov dl, 13
     int 21h
     jmp s

 e:
     mov ah, 4ch
     int 21h
 end