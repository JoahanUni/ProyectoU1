# Proyecto Unidad 1: Visor de Memoria en Ensamblador x86-64

---

## Descripción del Proyecto

Programa desarrollado en lenguaje ensamblador (`UASM`) para Windows de 64 bits que recorre un arreglo de 10 números de 64 bits (`DQ`) almacenados en la sección `.data` e imprime en consola la dirección de memoria y el contenido de cada elemento en formato hexadecimal de 16 dígitos en mayúsculas.

---

## Estructura del Código

- **`.data`**:
  - `arreglo`: 10 elementos de 64 bits (`5, 10, 15, 20, 25, 30, 35, 40, 45, 50`).
  - `hex_chars`: Tabla ASCII `'0123456789ABCDEF'` para conversión a hexadecimal.
  - `linea_out`: Plantilla del mensaje de salida (`Direccion: 0000000000000000 Valor: 0000000000000000`).
- **`.code`**:
  - `convertir_hex64`: Extrae nibbles de 4 bits usando máscara `0Fh` y desplazamiento `shr rax, 4`, llenando el búfer de derecha a izquierda hasta completar 16 dígitos.
  - `imprimir_consola`: Obtiene el *handle* de salida estándar desde el PEB y escribe en consola mediante `syscall` (`NtWriteFile`).
  - `main`: Inicializa `RBX` en la dirección base del arreglo y `RCX` en `10`, iterando con `LOOP` y avanzando `add rbx, 8` en cada vuelta.

---

## Desarrollo
Se abrió Visual Studio Code en la carpeta del proyecto y se creó el archivo visor_memoria.asm tomando como base el código de referencia.

En la sección .data se definió el arreglo de 10 elementos de 64 bits (DQ), junto con la tabla hex_chars ('0123456789ABCDEF') y el búfer linea_out para armar las cadenas de dirección y valor.

Se implementó el procedimiento convertir_hex64 para convertir los valores de 64 bits a 16 dígitos hexadecimales en mayúsculas rellenando con ceros a la izquierda, y se conectó la salida estándar en consola mediante imprimir_consola.

Desde CMD, ubicado en el directorio del proyecto, se ensambló con uasm64 -win64 visor_memoria.asm, se enlazó con link.exe visor_memoria.obj /OUT:visor_memoria.exe /SUBSYSTEM:CONSOLE /ENTRY:main y se ejecutó visor_memoria.exe verificando la impresión de las 10 líneas.

Se cargó visor_memoria.exe en x64dbg, se colocó un breakpoint con F2 al inicio del ciclo recorrer_arreglo y se ejecutó hasta ese punto con F9.

Avanzando paso a paso con F8:

RBX toma la dirección base del arreglo y RCX se inicia en 10 como contador.

En cada iteración, RAX carga el valor actual apuntado mediante direccionamiento indirecto ([rbx]).

Al entrar a convertir_hex64, RCX se establece en 16 y se va aplicando la máscara 0Fh con and y desplazando 4 bits a la derecha (shr rax, 4) para sacar cada dígito hexadecimal desde el final del búfer hacia adelante.

En la ventana de Dump de memoria se verificó que el búfer se iba llenando con los caracteres ASCII en hexadecimal en mayúsculas.

Después se imprime la línea en consola y se ejecuta add rbx, 8 para avanzar al siguiente elemento de 8 bytes del arreglo hasta que RCX llega a 0.

Por último, se limpia EAX con xor eax, eax, se restaura la pila y el programa termina limpiamente con ret.

--
# Consola
<img width="419" height="204" alt="captura consola" src="https://github.com/user-attachments/assets/cde6a27d-073f-4331-b7a2-907582cbf4ca" />

