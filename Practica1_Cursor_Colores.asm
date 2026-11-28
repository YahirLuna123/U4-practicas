; =====================================================================
; Practica 1 - Posicionamiento del cursor y cambio de colores en consola
; Lenguajes de Interfaz - Unidad 4 (4.1 El buffer de video en modo texto)
; MASM x86 (32 bits) + Irvine32
; ---------------------------------------------------------------------
;   Gotoxy       : DL = columna, DH = fila. La proxima escritura empieza ahi.
;   SetTextColor : EAX = atributo = letra + (fondo * 16)
; Ejemplo de las diapositivas:
;   1) escribir ABCD desde (4,2)
;   2) mover el cursor a (5,2) y escribir XY  ->  la fila queda  AXYD
;   3) volver a escribir A en (4,2) con otro color (blanco sobre azul)
; =====================================================================
INCLUDE Irvine32.inc

.data
titulo  BYTE "Practica 1: cursor y colores en consola", 0
abcd    BYTE "ABCD", 0
xy      BYTE "XY", 0
letraA  BYTE "A", 0
fin     BYTE "Fin de la practica.", 0

.code
main PROC
    call Clrscr

    ; ---- titulo en (0,0) ----
    mov  dl, 0
    mov  dh, 0
    call Gotoxy
    mov  edx, OFFSET titulo
    call WriteString

    ; ---- 1) ABCD desde la celda (4,2) ----
    mov  dl, 4                   ; columna
    mov  dh, 2                   ; fila
    call Gotoxy
    mov  edx, OFFSET abcd
    call WriteString

    ; ---- 2) mover el cursor a (5,2) y escribir XY: queda AXYD ----
    mov  dl, 5
    mov  dh, 2
    call Gotoxy
    mov  edx, OFFSET xy
    call WriteString

    ; ---- 3) cambiar el color de la celda (4,2): blanco sobre azul ----
    mov  eax, white + (blue * 16)    ; atributo = 15 + (1 * 16) = 31
    call SetTextColor
    mov  dl, 4
    mov  dh, 2
    call Gotoxy
    mov  edx, OFFSET letraA
    call WriteString

    ; ---- restaurar el color (gris claro sobre negro) y despedirse ----
    mov  eax, lightGray + (black * 16)
    call SetTextColor
    mov  dl, 0
    mov  dh, 5
    call Gotoxy
    mov  edx, OFFSET fin
    call WriteString
    call Crlf
    call WaitMsg                     ; "Press any key to continue..."
    exit
main ENDP

END main
