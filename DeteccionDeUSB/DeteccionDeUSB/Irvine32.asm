INCLUDE Irvine32.inc
GetLogicalDrives PROTO STDCALL
.data
titulo BYTE "Unidadaes disponibles", 0 
aviso BYTE "Conecta o quita la usb y preciona una tecla", 0
salir BYTE "Precione ESC para terminar el programa", 0
error BYTE "No se encontro ningun dispositivo", 0
unidad BYTE "A:\", 0
mascara DWORD ?

.code
main PROC
Actualizar:
	call Clrscr

	mov edx, OFFSET titulo
	call writeString
	call Crlf

	INVOKE GetLogicalDrives
	cmp eax, 0
	je ErrorLectura

	mov mascara, eax
	mov unidad, ´A´
	
Revisar: 
	teste mascara, 1
	jz Siguiente

	mov edx, OFFSET unidad
	call WriteString
	call Crlf

Siguiente:
	shr mascara, 1
	inc unidad

	cmp unidad, ´Z´
	jbe Revisar

	jmp Esperar

Esperar:
	mov edx, OFFSET aviso
	call WriteString
	call Crlf

	mov edx, OFFSET salir
	call WriteString
	call Crlf

	call ReadChar

	cmp al, 27
	jne Actualizar

	exit

main ENDP

END main