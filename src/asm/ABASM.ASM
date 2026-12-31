; Assembly support for the Arrow Bridge doors:
;   DVPause          give the rest of our time slice back to DESQview
;   StdOut   (a$)    write a$ and a tab to the DOS standard output
;   StdOutLn (a$)    write a$ and a new line to the DOS standard output
;
DGROUP  GROUP   _DATA
_DATA   SEGMENT WORD PUBLIC 'DATA'
NewLine DB      13,10
Tab1    DB      9
_DATA   ENDS

        PUBLIC  DVPAUSE, STDOUT, STDOUTLN

DVPAUSE_TEXT SEGMENT PARA PUBLIC 'CODE'
        ASSUME  CS:DVPAUSE_TEXT, DS:DGROUP
InDV    DB      1               ; 1 = make the DESQview calls

DVCall  PROC    NEAR            ; BX = DESQview function
        push    ax
        mov     ax,101Ah        ; switch to DESQview's stack
        int     15h
        mov     ax,bx
        int     15h
        mov     ax,1025h        ; and back to our own
        int     15h
        pop     ax
        ret
DVCall  ENDP

DVPAUSE PROC    FAR
        cmp     cs:InDV,1
        jne     dvx
        push    bx
        mov     bx,1000h        ; DV_PAUSE
        call    DVCall
        pop     bx
dvx:    ret
DVPAUSE ENDP
DVPAUSE_TEXT ENDS

STDOUT_TEXT SEGMENT WORD PUBLIC 'CODE'
        ASSUME  CS:STDOUT_TEXT, DS:DGROUP
STDOUT  PROC    FAR
        mov     dx,OFFSET DGROUP:Tab1
        mov     cx,1
        jmp     SHORT write
STDOUT  ENDP

STDOUTLN PROC   FAR
        mov     dx,OFFSET DGROUP:NewLine
        mov     cx,2
write:  push    bp
        mov     bp,sp
        push    cx
        push    dx
        mov     bx,[bp+6]       ; string descriptor
        mov     cx,[bx]
        mov     dx,[bx+2]
        mov     bx,1
        jcxz    empty
        mov     ah,40h
        int     21h
empty:  pop     dx
        pop     cx
        mov     ah,40h
        int     21h
        pop     bp
        ret     2
STDOUTLN ENDP
STDOUT_TEXT ENDS
        END
