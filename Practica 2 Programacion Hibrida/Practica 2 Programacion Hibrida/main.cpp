#include <stdio.h>

/*llamado del procedimineto de ensamblador*/
int _stdcall Sumar(int primero, int segundo);

int main(void) {
	int primero = 40;
	int segundo = 20;

	int resultado = Sumar(primero, segundo);

		printf("Resultado: %d", resultado);
	return 0
}