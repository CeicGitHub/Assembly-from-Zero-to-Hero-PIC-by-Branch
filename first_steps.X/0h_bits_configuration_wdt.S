PROCESSOR 16F877A
#include <xc.inc>

PSECT resetVec,class=CODE,delta=2

    GOTO main

main:
    MOVLW 0x0F
    MOVWF 0x20
    ADDLW 0x05
    MOVWF 0x21

loop:
    GOTO loop

END