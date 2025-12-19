#include "stm32f10x.h"
#include "delay.h"

#define GPIOB_CRL_MODE2    (3 << 8)  // Modo Salida 50MHz
#define GPIOB_CRL_CNF2     (0 << 10) // Push-Pull

int main(void) {
    // Inicialización
    SystemInit(); 
    SysTick_Init();

    // Reloj Puerto B
    RCC->APB2ENR |= RCC_APB2ENR_IOPBEN;

    // Configurar PB2
    GPIOB->CRL &= ~(0xF << 8);     // Limpiar
    GPIOB->CRL |= GPIOB_CRL_MODE2; // Configurar

    while(1) {
        // Blink
        GPIOB->BRR = (1 << 2);   // ON (GND)
        delay_ms(500); 

        GPIOB->BSRR = (1 << 2);  // OFF (3.3V)
        delay_ms(500);
    }
    return 0;
}