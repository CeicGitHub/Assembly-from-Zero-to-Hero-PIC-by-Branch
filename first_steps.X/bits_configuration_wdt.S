; W working register (registro de trabajo de 8 bits de la cpu)
PROCESSOR 16F877A
#include  <xc.inc>

; configuracion_bits para el "watchdog timer", es decir TO=1
CONFIG WDTE=OFF

; define el vector de reinicio "reset vector" del microcontrolador
; indica al "compilador" exactamente en que parte de la memoria fisica del pic debe colocarse la 1era instrucción del programa
; para que al encender el chip sepa donde empezar.
PSECT resetVec,class=CODE,delta=2 

resetVec:
    goto    main
    
PSECT code
 
main: 
    movlw 0x0F

loop:
    goto loop
