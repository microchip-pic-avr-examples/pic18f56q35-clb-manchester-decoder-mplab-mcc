 /*
 * MAIN Generated Driver File
 * 
 * @file main.c
 * 
 * @defgroup main MAIN
 * 
 * @brief This is the generated driver implementation file for the MAIN driver.
 *
 * @version MAIN Driver Version 1.0.2
 *
 * @version Package Version: 3.1.2
*/

/*
� [2026] Microchip Technology Inc. and its subsidiaries.

    Subject to your compliance with these terms, you may use Microchip 
    software and any derivatives exclusively with Microchip products. 
    You are responsible for complying with 3rd party license terms  
    applicable to your use of 3rd party software (including open source  
    software) that may accompany Microchip software. SOFTWARE IS ?AS IS.? 
    NO WARRANTIES, WHETHER EXPRESS, IMPLIED OR STATUTORY, APPLY TO THIS 
    SOFTWARE, INCLUDING ANY IMPLIED WARRANTIES OF NON-INFRINGEMENT,  
    MERCHANTABILITY, OR FITNESS FOR A PARTICULAR PURPOSE. IN NO EVENT 
    WILL MICROCHIP BE LIABLE FOR ANY INDIRECT, SPECIAL, PUNITIVE, 
    INCIDENTAL OR CONSEQUENTIAL LOSS, DAMAGE, COST OR EXPENSE OF ANY 
    KIND WHATSOEVER RELATED TO THE SOFTWARE, HOWEVER CAUSED, EVEN IF 
    MICROCHIP HAS BEEN ADVISED OF THE POSSIBILITY OR THE DAMAGES ARE 
    FORESEEABLE. TO THE FULLEST EXTENT ALLOWED BY LAW, MICROCHIP?S 
    TOTAL LIABILITY ON ALL CLAIMS RELATED TO THE SOFTWARE WILL NOT 
    EXCEED AMOUNT OF FEES, IF ANY, YOU PAID DIRECTLY TO MICROCHIP FOR 
    THIS SOFTWARE.
*/
#include "mcc_generated_files/system/system.h"
   
#define START_BYTE              0x0F    
#define STOP_BYTE               0xF0 

#define TRANSFER_POL            0x00
#define TRANSFER_DMA            0x01

#define TRANSFER_MODE           TRANSFER_DMA


/*
    Main application
*/

#define RX_BUFFER_SIZE      128
#define RX_BUFFER_MASK      (RX_BUFFER_SIZE - 1)

#define WAIT_FOR_RX         0x01
#define DMA_RECEIVE         0x02


uint8_t DecoderState = WAIT_FOR_RX;
uint8_t rx_buffer[RX_BUFFER_SIZE];

/****************************************************
 *  CLB Manchester Decoder - support DMA and poling mode
 * 
 *   - TMR0 configured as periodic timer @ 8x baud rate
 *   - CLBIN0PPS (RD1) - encoder input 
 *   - CLBSWOUTL1 = 1 - decoder active/ receive in progress
 *   - CLB_IRQ1 - RX data available
 *   - CLB_IRQ2 - Start/Stop decoding of data 
 *   - CLBSWOUTH[7:0] - Received data * 
 * **************************************************/

uint8_t byte_reverse(uint8_t input_byte)
{
    uint8_t reversed_byte;
    reversed_byte = input_byte;
    reversed_byte = (reversed_byte & 0xF0) >> 4 | (reversed_byte & 0x0F) << 4;
    reversed_byte = (reversed_byte & 0xCC) >> 2 | (reversed_byte & 0x33) << 2;
    reversed_byte = (reversed_byte & 0xAA) >> 1 | (reversed_byte & 0x55) << 1;
    return reversed_byte;
}

uint8_t DecoderReceive_BlockingMode(void)
{
    uint8_t rx_index;  
    uint8_t rx_length;  
    while ((CLBSWOUTLbits.CLBSWOUTL1 != 1));
    rx_index = 0;  
    rx_length = 0;
    __delay_us(25);
    /* Receive in progress */
    if (CLBSWOUTLbits.CLBSWOUTL1 == 1)
    {
        PIR1bits.CLB1IF = 0; 
        PIR1bits.CLB2IF = 0;
        
        while ((CLBSWOUTLbits.CLBSWOUTL1 == 1) ||  (PIR1bits.CLB1IF == 1))
            {
                 if (PIR1bits.CLB1IF == 1)
                 {
                    LED0_Toggle();   
                    rx_buffer[rx_index++] = CLBSWOUTH;
                    PIR1bits.CLB1IF = 0; 
                    rx_index &= RX_BUFFER_MASK;
                    rx_length++;
                    LED0_Toggle();   
                 }
                __delay_us(3);
            };
    }
         
    LED0_Toggle();
    if (rx_length <= RX_BUFFER_SIZE) return rx_index;
    else return 0x00;
}

void StartDecoder_DMAMode(void)
{
    DMA2_Disable();
    
    DMA2_DestinationAddressSet((uint16_t) (&rx_buffer[0]));
    DMA2_DestinationSizeSet(RX_BUFFER_SIZE);
    
    DMAnCON0bits.AIRQEN = 1;    
    PIR1bits.CLB1IF = 0; 
    PIR1bits.CLB2IF = 0;
    
    DMA2_Enable();
    DMA2_TransferWithTriggerStart();
    
}



int main(void)
{
    uint8_t rxLength = 0;
    
    SYSTEM_Initialize();
    // If using interrupts in PIC18 High/Low Priority Mode you need to enable the Global High and Low Interrupts 
    // If using interrupts in PIC Mid-Range Compatibility Mode you need to enable the Global Interrupts 
    // Use the following macros to: 

    // Enable the Global Interrupts 
    //INTERRUPT_GlobalInterruptEnable(); 

#if (TRANSFER_MODE == TRANSFER_DMA)
    printf("\n\r***************************************\n\r");
    printf("PIC18FQ56F35 Manchester Decoder using DMA\n\r");
    printf("\n\r***************************************\n\r");
#elif (TRANSFER_MODE == TRANSFER_POL)
    printf("\n\r***************************************\n\r");
    printf("PIC18FQ56F35 Manchester Decoder using blocking mode\n\r");
    printf("\n\r***************************************\n\r");
#endif        
    // Disable the Global Interrupts 
    //INTERRUPT_GlobalInterruptDisable(); 
    CLBSWINHbits.CLBSWINH0 = 0;
    //CLBSWINHbits.CLBSWINH7 = 1;
    __delay_ms(10);

    while(1)
    {

        LED0_Toggle();        
#if (TRANSFER_MODE == TRANSFER_DMA)
        if (PIR1bits.CLB2IF == 1)
        {
            //Start Decoder in DMA mode - not blocking
            if ((CLBSWOUTLbits.CLBSWOUTL1 == 1) && (DecoderState != DMA_RECEIVE))
            {
                StartDecoder_DMAMode();
                DecoderState = DMA_RECEIVE;
            }
            
            else if (DecoderState == DMA_RECEIVE)
            {
                DMASELECT = 0x1;
                while ((DMAnCON0bits.AIRQEN == 1) || (CLBSWOUTLbits.CLBSWOUTL1 == 1)) 
                {       
                    __delay_us(2);
                }
                
                rxLength = (RX_BUFFER_SIZE - DMA2_DestinationCountGet());  
                DecoderState = WAIT_FOR_RX;
            }
            PIR1bits.CLB2IF = 0;
        }
        __delay_us(5);

#elif (TRANSFER_MODE == TRANSFER_POL)
        
        // Start Decoder in blocking mode  
      rxLength = DecoderReceive_BlockingMode();
        
#endif        
     

        
        if (rxLength != 0)
        {
           for (uint8_t i = 0; i < rxLength; i++) 
           {
               printf("%c", byte_reverse(rx_buffer[i]));
           }
            printf("\n\r");
        }
        rxLength = 0;
        //__delay_ms(120);
  
    }
    
}