extrn GetStdHandle: proc
extrn WriteConsoleA: proc

.data
    arreglo     DQ 5, 10, 15, 20, 25, 30, 35, 40, 45, 50
    hex_chars   DB '0123456789ABCDEF'
    linea_out   DB 'Direccion: 0000000000000000 Valor: 0000000000000000', 13, 10, 0
    escritos    DQ 0

.code
print_hex_qword proc
    push rbx
    push rcx
    push rdx
    push rsi

    mov rax, rcx
    mov rsi, rdx
    add rsi, 15
    mov rcx, 16
    lea r8, hex_chars

ciclo_hex:
    mov rbx, rax
    and rbx, 0Fh
    mov dl, byte ptr [r8 + rbx]
    mov byte ptr [rsi], dl
    dec rsi
    shr rax, 4
    loop ciclo_hex

    pop rsi
    pop rdx
    pop rcx
    pop rbx
    ret
print_hex_qword endp

main proc
    sub rsp, 38h

    mov rcx, -11
    call GetStdHandle
    mov rdi, rax

    lea rbx, arreglo
    mov rcx, 10

recorrer_arreglo:
    push rcx

    mov rcx, rbx
    lea rdx, [linea_out + 11]
    call print_hex_qword

    mov rcx, [rbx]
    lea rdx, [linea_out + 35]
    call print_hex_qword

    mov rcx, rdi
    lea rdx, linea_out
    mov r8, 53
    lea r9, escritos
    mov qword ptr [rsp + 20h], 0
    call WriteConsoleA

    add rbx, 8
    pop rcx
    loop recorrer_arreglo

    xor eax, eax
    add rsp, 38h
    ret
main endp

end