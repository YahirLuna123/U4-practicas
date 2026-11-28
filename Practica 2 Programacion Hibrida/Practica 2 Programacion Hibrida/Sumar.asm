INCLUDE Irvine32.inc

.data
option casemap:none

.code
Sumar PROC PUBLIC primero: SDWORD, segundo: SDWORD
	mov eax, primero 
	add eax, segundo
	
	ret 8

Sumar ENDP


END