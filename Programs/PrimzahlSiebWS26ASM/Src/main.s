;******************** (C) COPYRIGHT HAW-Hamburg ********************************
;* File Name          : main.s
;* Author             : Felix Knupper
;* Version            : V1.0
;* Date               : 08.12.2026
;* Description        : Sieb des Eratosthenes: markiert alle Primzahlen
;*                    : von 0 bis MAX_INDEX im Byte-Feld primzahlen
;*                    : (1 = prim, 0 = nicht prim).
;*******************************************************************************

        EXTERN  initITSboard

;********************************************
; Konstanten
;********************************************

MAX_INDEX   EQU     1000                ; Sieb bis einschliesslich 1000
                                        ; (muss als cmp-Immediate codierbar sein)

;********************************************
; Data section, aligned on 4-byte boundary
;********************************************

        AREA    MyData, DATA, ALIGN = 2

primzahlen  FILL    MAX_INDEX+1, 1, 1   ; Index i <-> Zahl i, 1 = prim, 0 = nicht prim

;********************************************
; Code section, aligned on 8-byte boundary
;********************************************

        AREA    |.text|, CODE, READONLY, ALIGN = 3

;--------------------------------------------
; main
;--------------------------------------------
        EXPORT  main [CODE]

main    PROC
        bl      initITSboard
        bl      sieb
forever b       forever                 ; nowhere to return if main ends
        ENDP

;--------------------------------------------
; sieb: setzt alle Nicht-Primzahlen in primzahlen auf 0
; Input Parameter  : -
; Output Parameter : -
; Register         : R4 = Laufvariable i (Zahl)
;--------------------------------------------
sieb    PROC
        push    {r4, lr}                ; R4 muss den bl-Aufruf ueberleben
        ldr     r0, =primzahlen
        mov     r1, #0
        strb    r1, [r0]                ; primzahlen[0] = 0
        strb    r1, [r0, #1]            ; primzahlen[1] = 0

        mov     r4, #2                  ; i = 2
while_01
        cmp     r4, #MAX_INDEX
        bhi     endwhile_01             ; Abbruch, wenn i > MAX_INDEX (unsigned)
do_01
        mov     r0, r4                  ; Parameter: Zahl i
        bl      deleteVielfache
        add     r4, #1                  ; i = i + 1
        b       while_01
endwhile_01
        pop     {r4, lr}
        bx      lr
        ENDP

;--------------------------------------------
; deleteVielfache: setzt die Vielfachen 2n, 3n, ... <= MAX_INDEX
;                  in primzahlen auf 0
; Input Parameter  : R0 = Zahl n
; Output Parameter : -
; Register         : R4 = Startadresse primzahlen
;                    R5 = Faktor (startet bei 2)
;                    R6 = Vielfaches n * Faktor
;                    R7 = 0 (Wert fuer "nicht prim")
;--------------------------------------------
deleteVielfache PROC
        push    {r4-r7}                 ; kein bl -> LR muss nicht gesichert werden
        ldr     r4, =primzahlen
        mov     r5, #2                  ; Faktor = 2
        mov     r7, #0
while_02
        mul     r6, r0, r5              ; Vielfaches = n * Faktor
        cmp     r6, #MAX_INDEX
        bhi     endwhile_02             ; Abbruch, wenn Vielfaches > MAX_INDEX (unsigned)
do_02
        strb    r7, [r4, r6]            ; primzahlen[Vielfaches] = 0
        add     r5, #1                  ; Faktor = Faktor + 1
        b       while_02
endwhile_02
        pop     {r4-r7}
        bx      lr
        ENDP

        ALIGN
        END