/* Linker script para STM32F103C8T6 */
ENTRY(Reset_Handler)

MEMORY
{
    FLASH (rx) : ORIGIN = 0x08000000, LENGTH = 64K
    RAM (xrw)  : ORIGIN = 0x20000000, LENGTH = 20K
}

_estack = ORIGIN(RAM) + LENGTH(RAM);

SECTIONS
{
    /* Código en Flash (.text) */
    .text :
    {
        KEEP(*(.isr_vector))
        *(.text*)
        *(.rodata*)
        . = ALIGN(4);
        _etext = .;
    } > FLASH

    /* Datos Inicializados (.data) */
    /* _sidata es la dirección en FLASH donde están los datos guardados */
    _sidata = LOADADDR(.data);

    .data :
    {
        . = ALIGN(4);
        _sdata = .;        /* Inicio en RAM */
        *(.data*)
        . = ALIGN(4);
        _edata = .;        /* Fin en RAM */
    } > RAM AT > FLASH

    .bss :
    {
        . = ALIGN(4);
        _sbss = .;        
        __bss_start__ = .; 
        *(.bss*)
        *(COMMON)
        . = ALIGN(4);
        _ebss = .;        
        __bss_end__ = .;  
    } > RAM
}