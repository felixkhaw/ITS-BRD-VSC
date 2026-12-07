; Define address of selected GPIO and Timer registers
PERIPH_BASE     	equ	0x40000000
AHB1PERIPH_BASE 	equ	(PERIPH_BASE + 0x00020000)
APB1PERIPH_BASE     equ PERIPH_BASE
GPIOF_BASE			equ	(AHB1PERIPH_BASE + 0x1400)
GPIO_F_PIN        	equ	(GPIOF_BASE + 0x10)

    EXTERN initITSboard
	EXTERN lcdGotoXY
    EXTERN lcdPrintS           ;Display ausgabe
	EXTERN lcdPrintC
	EXTERN lcdSetFont
    EXTERN GUI_init
;	EXTERN TP_Init

;********************************************
; Data section, aligned on 4-byte boundery
;********************************************
	
	AREA MyData, DATA, align = 2
	
	    GLOBAL text
DEFAULT_BRIGHTNESS DCW  800
	
text	DCB	"00 + 00 = 00",0

;********************************************
; Code section, aligned on 8-byte boundery
;********************************************

	AREA |.text|, CODE, READONLY, ALIGN = 3

;--------------------------------------------
; main subroutine
;--------------------------------------------
	EXPORT main [CODE]
	
main	PROC
        BL initITSboard
		ldr r1, =DEFAULT_BRIGHTNESS
		ldrh r0, [r1]
		bl GUI_init
		mov r0, #0x00
;		bl TP_Init
		MOV 	R0, #24					
		BL  	lcdSetFont
		MOV 	R0, #8
		MOV 	R1, #6
        BL      lcdGotoXY
		LDR	r0,=text
        BL  lcdPrintS

forever	b	forever		; nowhere to retun if main ends		
		ENDP
	
		ALIGN
       
		END