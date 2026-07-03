format PE GUI 4.0
entry start

include 'INCLUDE/win32a.inc'

section '.data' data readable writeable

    msg   db 'Hello World!',0
    title db 'FASM Program',0

section '.text' code readable executable

start:

    invoke MessageBox,0,msg,title,0
    invoke ExitProcess,0

section '.idata' import data readable

    library kernel32,'KERNEL32.DLL',\
            user32,'USER32.DLL'

    import kernel32,\
           ExitProcess,'ExitProcess'

    import user32,\
           MessageBox,'MessageBoxA'