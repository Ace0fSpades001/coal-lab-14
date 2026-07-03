format PE GUI 4.0
entry start

include 'INCLUDE\WIN32AX.INC'

section '.data' data readable writeable

    num1    dd 5
    num2    dd 7
    result  dd ?

    buffer  db 'Result: 00',0
    title   db 'Addition Result',0

section '.code' code readable executable

start:

    ; Perform addition
    mov eax,[num1]
    add eax,[num2]
    mov [result],eax

    ; Convert result (0-99) to ASCII
    xor edx,edx
    mov ebx,10
    div ebx

    add al,'0'
    mov [buffer+8],al

    add dl,'0'
    mov [buffer+9],dl

    ; Show message box
    invoke MessageBox,0,buffer,title,MB_OK

    ; Exit
    invoke ExitProcess,0

section '.idata' import data readable writeable

library kernel32,'KERNEL32.DLL',\
        user32,'USER32.DLL'

import kernel32,\
       ExitProcess,'ExitProcess'

import user32,\
       MessageBox,'MessageBoxA'