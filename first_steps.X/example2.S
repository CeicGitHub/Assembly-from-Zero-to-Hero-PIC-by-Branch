//we set here the pic-as linker as p

PROCESSOR 16F877A
#include<xc.inc>

PSECT resetVec, class=CODE, delta=2




//adcon0
resetVec
//! main for use ADCON0 in bank0
loop:
     movlw 0AH 
     


endloop

goto endloop


//extra information for choose the bank we use:

//!RPO & RP1 combination for select the bank
//00--bank0; 01--bank1; 10--bank2; 11--bank3

END