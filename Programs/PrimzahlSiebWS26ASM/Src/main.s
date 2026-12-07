;******************** (C) COPYRIGHT HAW-Hamburg ********************************
;* File Name          : main.s
;* Author             : Silke Behn	
;* Version            : V1.0
;* Date               : 01.06.2021
;* Description        : This is a simple main.
;					  :
;					  : Replace this main with yours.
;
;*******************************************************************************
    EXTERN initITSboard
;   EXTERN lcdPrintS            ;Display ausgabe
;   EXTERN GUI_init
;	EXTERN TP_Init

;********************************************
; Data section, aligned on 4-byte boundery
;********************************************
	
	AREA MyData, DATA, align = 2
	
;	    GLOBAL text

; DEFAULT_BRIGHTNESS DCW  800
	
; text	DCB	"Hallo liebes TI-Labor (asm-project)",0

primzahlen	FILL 1001, 1	; 1001 boolean Werte [0-1000] = |1001|


;********************************************
; Code section, aligned on 8-byte boundery
;********************************************

	AREA |.text|, CODE, READONLY, ALIGN = 3

;--------------------------------------------
; main subroutine
;--------------------------------------------
	EXPORT 	main [CODE]
	
main	PROC
        BL 		initITSboard
		ldr		r4, =primzahlen
		mov		r0, #0x0
		strb	r0, [r4]		; primzahlen[0] = false
		strb	r0, [r4, #0x1]	; primzahlen[1] = false
		bl		sieb
forever	b	forever		; nowhere to retun if main ends		
		ENDP

; @param:
; @return:
sieb PROC
		push	{ r4-r12, LR }
		; r5 = Schleifenvariable
		; r6 = Schleifenende
		mov		r5, #0x2
		mov		r6, #0x3E9
while_02
		cmp		r5, r6
		ble 	do_02
		b		endwhile_02
do_02
		mov		r1, r5
		bl		deleteVielfache
		add		r5, #0x1
		b		while_02
endwhile_02
		pop 	{ r4-r12, LR }
		bx		LR

; @param: int: index auf r1
; @return:
deleteVielfache PROC
		; r1 = index
		; r4 = Startadresse von primzahlen
		; r5 = Schleifenende
		; r6 = Faktor // Starte bei 2
		; r7 = Vielfaches
		; r8 = false
		push 	{ r4-r12, LR }
		ldr		r4, =primzahlen
		mov		r5, #0x3E9	; 1001:dez = 3E9:hex
		mov		r6, #0x2
		mov		r8, #0x0
while_01
		cmp		r7, r5
		ble 	do_01
		b		endwhile_01
do_01
		mul		r7, r1, r6
		strb	r8, [r4, r7]
		add		r6, #0x1		; Faktor erhöhen
		b		while_01
endwhile_01
		pop 	{ r4-r12, LR }
		bx		LR
		ENDP

		ALIGN
		END