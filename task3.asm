.model small
 .data
 .code
 t1 macro count
     LOCAL while
     mov cx, count
     while:
         mov dl, '*'
         mov ah, 2
         int 21h
     loop while
     
     mov dl, 10
     mov ah, 2
     int 21h
     mov dl, 13
     int 21h
 endM

 s:
     mov ax, @data
     mov ds, ax
     
     mov bx, 1
     mov cx, 5
 l1:
     mov si, cx     
     t1 bx           
     inc bx          
     mov cx, si      
 loop l1

     mov ah, 4ch
     int 21h
 end
