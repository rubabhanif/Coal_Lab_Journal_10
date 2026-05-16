.model small
 .data
 .code
 t1 macro rows
     LOCAL w1, w2, e
     mov cx, rows
     mov bx, 1
     w1:
         mov si, cx      
         mov cx, bx
     w2:
         mov dl, '*'
         mov ah, 2
         int 21h
     loop w2
         mov dl, 10
         mov ah, 2
         int 21h
         mov dl, 13
         int 21h
         inc bx
         mov cx, si      
     loop w1
 endM

 s:
     mov ah, 1
     int 21h
     cmp al, 13
     je e
     sub al, 48
     mov ah, 0
     mov bx, ax
     mov dl, 10
     mov ah, 2
     int 21h
     mov dl, 13
     int 21h
     t1 bx
 jmp s

 e:
     mov ah, 4ch
     int 21h
 end





