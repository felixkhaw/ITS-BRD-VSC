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

primzahlen	FILL 1000, 1	; Tausend boolean werden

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
;		ldr 	r1, =DEFAULT_BRIGHTNESS
;		ldrh 	r0, [r1]
;		bl 		GUI_init
;		mov 	r0, #0x00
;		bl 		TP_Init
		ldr		r4, =primzahlen
		mov		r0, #0x0
		strb	r0, [r4]
		bl		sieb
;		LDR	r0,=text
;       BL  lcdPrintS

forever	b	forever		; nowhere to retun if main ends		
		ENDP
	
; @param: int: index auf r1
; @return: boolean:true auf r0
deleteVielfache PROC
		; r1 = index+1
		; r4 = Startadresse von primzahlen
		; r5 = Schleifenende
		; r6 = Faktor // Starte bei 2
		; r7 = Vielfaches
		; r8 = index von Vielfachen -> r1 - 1
		push 	{ r4-r12, LR }
		add		r1, #0x1
		ldr		r4, =primzahlen
		mov		r5, #0x3E8	; 1000:dez = 3E8:hex
		mov		r6, #0x2
		mul		r7, r1, r6
while_01
		cmp		r7, r5
		ble 	do_01
		b		endwhile_01
do_01
		mul		r7, r1, r6
		sub		r8, r7, #0x1
		mov		r3, #0x0
		strb	r3, [r4, r8]
		add		r6, #0x1		; Faktor erhöhen
		b		while_01
endwhile_01
		mov		r0, #0x1
		pop 	{ r4-r12, LR }
		bx		LR
		ENDP

; @param:
; @return:
sieb PROC
		push	{ r4-r12, LR }
		; r5 = Schleifenvariable
		; r6 = Schleifenende
		mov		r5, #0x1
		mov		r6, #0x3E8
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

	pop		{ r4-r12, LR }
	bx		LR
		ALIGN
		END