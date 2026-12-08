/*File .S -- will be first preprocesed before the ensambler.
processor 16f877a is the reference for pic16f877a
*/
PROCESSOR 16F877A

/*For read directives  "pic-as" is the ensambler lead definitions such as:
PORTB, TRISB STATUS, INTCON, TMR0.. etc
*/
#include <xc.inc>

/* PSECT--Program section, "resetVec"--is the name for use in this section.
 Properties Project define "linker-pic-as"-- -presetVec=0h for set 0x0000 position after the reset
*/
PSECT resetVec,class=CODE,delta=2
             goto main             //here the first instruction after the "reset"

main: 
    movlw 0b1111 //0FH //0x0F //15 -- move literal to "w" work register costant "k"
    movwf 0x20   ;20h //move w to f register; is a address in "file registers" -- "register_file_map" pdf
    addlw 0F0H   ;add "240" value to "W" register the total = "255" in W
    movwf 0x21   ;now move the value complete "W = 255" to the next address 21h -- register file_map pdf
    //! Data memory in RAM is organized byte by byte
loop:
   
    goto loop
//! additional_information

//  RESET
//    ↓
// PC = 0x0000  //pc=program counter
   
; PIC16F877A: Its program memory uses a 14-bit word width, while its registers and ALU operate on 8 bits (Harvard/RISC architecture).
    
; Traditional comment in assembly
// Single-line comment, C/C++ style.
/*
   Multi-line comment, C style.
*/

/*
 main.S
  ↓
preprocessor
  ↓
pic-as
  ↓
object
  ↓
linker
  ↓
.hex
*/
  
END

