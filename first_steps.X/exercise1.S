//! In introducction set the pic-as linker as: -presetVec=0h
//! In this example aint use pic-as linker, in this case "abs" and "ovrld" was set in the "LINE CODE"
//! What happend if a value in "W" register overpass the "b11111111" value?

PROCESSOR 16F877A
#include <xc.inc>
 
CONFIG WDTE=OFF //Watchdog_Timer Disable -- "Configuration_Bits" Windows we can observe the behavior
PSECT resetVec, class=CODE, delta=2, abs, ovrld

loop:
    movlw 38h     //Value is "56" //other forms to write: //movlw 56, movlw 0x38, movlw 038H
    movwf 022H    //Load "W" in RAM address [0x22]
    addlw 0C8H    //Value is "200"
    //!overflow for "w" register
    //! ADCON_0 is set in the bank0, is  SFR, register with 1 byte
    movwf 01FH    //value is 31, but this is ADCON0 (AnalogDigitalConverter)
    
endloop:

goto endloop

//todo: before implemente this ADCON0 we need understand how works the behavior for each bit
//banksel0
//and then after acces to the bank... we can manipulate the bits
//! RAM address indirection are 9bits
END


