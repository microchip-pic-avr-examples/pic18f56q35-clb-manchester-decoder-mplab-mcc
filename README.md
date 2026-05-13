<!-- Please do not change this html logo with link -->

<a target="_blank" href="https://www.microchip.com/" id="top-of-page">
   <picture>
      <source media="(prefers-color-scheme: light)" srcset="images/mchp_logo_light.png" width="350">
      <source media="(prefers-color-scheme: dark)" srcset="images/mchp_logo_dark.png" width="350">
      <img alt="Microchip Technologies Inc." src="https://www.microchip.com/content/experience-fragments/mchp/en_us/site/header/master/_jcr_content/root/responsivegrid/header/logo.coreimg.100.300.png/1605828081463/microchip.png">
   </picture>
</a>

# Manchester Decoder With Configurable Bitrate Based on CLB and DMA Using the PIC18F56Q35 Microcontroller With MCC Melody

The repository contains the Manchester Decoder, an MPLAB® X project which uses Core Independent Peripherals (CIPs) by following the interaction between the Custom Logic Block (CLB), Direct Memory Access Controller (DMA) and Timer0 (TMR0) to achieve a CPU-less data processing architecture. The Universal Asynchronous Receiver-Transmitter (UART) is used for debugging and run-time verification via serial console.

The CLB peripheral is a collection of logic elements that can be programmed to perform a wide variety of digital logic functions. The logic function may be completely combinatorial, sequential or a combination of the two, enabling users to incorporate hardware-based custom logic into their applications.

The Manchester code combines data and clock into a single signal, where one clock cycle is a Manchester bit period with a transition always occurring in the middle of it. Logic ‘`0`’ is represented by a falling edge (High to Low transition) in the middle of the bit period, while logic ‘`1`’ is represented by a rising edge (Low to High transition) in the middle of the bit period.

<br><img src="images/manchester_waveform.png" width="600">

## Related Documentation

More details and code examples on the PIC18F56Q35 can be found at the following links:

- [PIC18F56Q35 Product Page](https://www.microchip.com/en-us/product/PIC18F56Q35?utm_source=GitHub&utm_medium=TextLink&utm_campaign=MCU8_PIC18-Q35&utm_content=pic18f56q35-clb-manchester-decoder-mplab-mcc-github&utm_bu=MCU08)
- [PIC18F56Q35 Code Examples on Discover](https://mplab-discover.microchip.com/v2?dsl=PIC18F56Q35)
- [PIC18F56Q35 Code Examples on GitHub](https://github.com/microchip-pic-avr-examples/?q=PIC18F56Q35)
- [Manchester Encoder With Configurable Bitrate Based on CLB and DMA Using the PIC18F56Q35 Microcontroller With MCC Melody](https://github.com/microchip-pic-avr-examples/pic18f56q35-clb-manchester-encoder-mplab-mcc)

## Software Used

- [MPLAB® X IDE v6.30 or newer](https://www.microchip.com/en-us/tools-resources/develop/mplab-x-ide?utm_source=GitHub&utm_medium=TextLink&utm_campaign=MCU8_PIC18-Q35&utm_content=pic18f56q35-clb-manchester-decoder-mplab-mcc-github&utm_bu=MCU08) or [MPLAB® Tools for VS Code®](https://www.microchip.com/en-us/tools-resources/develop/mplab-tools-vs-code?utm_source=GitHub&utm_medium=TextLink&utm_campaign=MCU8_PIC18-Q35&utm_content=pic18f56q35-clb-manchester-decoder-mplab-mcc-github&utm_bu=MCU08)
- [MPLAB® XC8 v3.10 or newer](https://www.microchip.com/en-us/tools-resources/develop/mplab-xc-compilers?utm_source=GitHub&utm_medium=TextLink&utm_campaign=MCU8_PIC18-Q35&utm_content=pic18f56q35-clb-manchester-decoder-mplab-mcc-github&utm_bu=MCU08)
- [PIC18F-Q_DFP v1.30.487 or newer](https://packs.download.microchip.com/)

## Hardware Used

- The [PIC18F56Q35 Curiosity Nano Development board](https://www.microchip.com/en-us/development-tool/EV55P36A?utm_source=GitHub&utm_medium=TextLink&utm_campaign=MCU8_PIC18-Q35&utm_content=pic18f56q35-clb-manchester-decoder-mplab-mcc-github&utm_bu=MCU08) is used as a test platform:
  <br><img src="images/pic18f56q35-cnano.png" width="600">


## Operation

To program the Curiosity Nano board with this MPLAB X project, follow the steps provided in the [How to Program the Curiosity Nano Board](#how-to-program-the-curiosity-nano-board) section.<br>

## Concept

This project is an implementation of a Manchester decoder using CIPs by following the interaction between CLB, DMA and TMR0 to achieve a CPU-less operation. The main code provides two alternative implementations for handling the received data, allowing the user to select between a CPU‑driven or a hardware‑accelerated transfer method at compile time. 

The selection is performed using the `TRANSFER_MODE` macro, which can enable either Polling mode or DMA-based mode.

```c
#define TRANSFER_POL            0x00
#define TRANSFER_DMA            0x01

#define TRANSFER_MODE           TRANSFER_DMA
```
In the polling implementation, the firmware continuously monitors the CLB interrupt flags (CLB_IRQx) and reads the decoded bytes directly from the `CLBSWOUTH` register when the RX Data Ready event occurs. The received bytes are then stored sequentially in a RAM buffer by the CPU.

In the DMA-based implementation, the data transfer is handled entirely by hardware. The CLB_IRQ1 signal, generated when a byte is available in the SIPO CLB module, is used as a DMA trigger source, initiating the transfer of the decoded byte from the `CLBSWOUTH` register to a destination buffer. The CLB_IRQ2 signal is used as an abort trigger, indicating the start or end of a reception frame and allowing the firmware to control the DMA transfer sequence.

The Manchester-encoded signal is applied to the CLB, where a hardware‑defined logic circuit performs the decoding process and recovers the serial Non-Return-to-Zero (NRZ) data stream. The timing reference required for proper sampling is provided by TMR0, which operates at a multiple of the bit rate. The decoded data is then assembled into bytes inside the CLB and made available to the system. The UART peripheral is used for debugging purposes, allowing visualization of the transmitted data in the serial console. The CLB circuit is captured in the figure below:
<br><img src="images/clb_circuit.png" width="1000">


The Manchester-encoded data is received on the `CLBIN0PPS` input and processed by the Manchester decoder block. The decoder oversamples the input with the clock provided by TMR0 to recover the NRZ data stream. The implementation of the logic circuit used in the Manchester decoder module is illustrated in the figure below:
<br><img src="images/clb_manchester_circuit.png" width="900">

The design includes a Serial-In Parallel-Out (SIPO) shift register used to assemble the decoded data into a byte. This block receives the serial data stream together with the associated Clock Enable (CKE) and Enable (EN) control signals produced by the decoder.
<br><img src="images/clb_sipo_circuit.png" width="900">




After initializing all the peripherals, the reception begins when a Manchester-coded frame appears on the input pin routed to `CLBIN0PPS`. While the decoding is in progress, `CLBSWOUTL1` is asserted to indicate an ongoing reception in order to recover the NRZ bits and assemble them into bytes using the SIPO. Each time `SCK_EN` indicates a valid bit decision point, the SIPO shifts in one NRZ bit. Once eight bits have been collected, the SIPO presents a complete received byte on its parallel outputs, which are mapped to `CLBSWOUTH[7:0]`. The RX Data Ready signal is then asserted and routed to CLB_IRQ1, generating an interrupt that indicates the new data is available for retrieval. The RX Data Ready signal is connected to CLB_IRQ1, used as a trigger source for the DMA controller, initiating the transfer of the received byte from the CLB output register to the memory buffer. The CLB_IRQ2 signal is used as an abort trigger, indicating the start or end of a reception frame and allowing the firmware to control the DMA transfer sequence.

**Note:** This implementation transmits and receives data using the Least Significant Bit (LSb) first convention. If Most Significant Bit (MSb) first operation is required, the connections between the SIPO outputs and the corresponding bits of the `CLBSWOUTH` register must be reversed in order. Specifically, the SIPO output mapped to bit 0 needs to be connected to bit 7 of `CLBSWOUTH`, bit 1 to bit 6, and so on, effectively reversing the bit order of the assembled byte.


The Manchester bit rate in this implementation is determined by the TMR0 period, which provides the timing reference used by the CLB decoding logic. By adjusting the TMR0 period, different reception bit rates can be supported, allowing the decoder to operate at several typical frequencies such as 31.25 kHz, 62.5 kHz, 125 kHz, 250 kHz, 500 kHz, or 1 MHz.

**Note**: The timer frequency must be configured as a multiple of eight of the Manchester bit rate (8x) to ensure correct sampling of the encoded signal during the decoding process. For example, if the Manchester bit rate is 125 kHz, the TMR0 clock frequency must be eight times higher to provide the required oversampling for the decoding logic. Thus, the timer frequency will be 8 × 125 kHz = 1 MHz, which corresponds to a TMR0 period of 1 µs.
## Setup 

The following peripheral and clock configurations are set up using the MPLAB Code Configurator (MCC) Melody for PIC18F56Q35:

1. Configuration Bits:
    - CPU Halt bit: CPU operates normally after loading the Configurable Logic Block (CLB)/Special Function Register (SFR) image
    - CLB Configuration on Start-Up: The CLB will not be automatically configured during device configuration
    - WDT operating mode: WDT Disabled; SEN is ignored
    <br><img src="images/mcc_config_bits.PNG" width="400">

2. Clock Control:
    - Clock Source: HFINTOSC
    - HF Internal Clock: 64_MHz
    - Clock Divider: 1
    <br><img src="images/mcc_clock_control.PNG" width="400">

3. CLB Synthesizer Library:
    - Clock Divider: 8
    - Clock Selection: HFINTOSC
    - CLB Configuration Options: CLB configured after reset
    <br><img src="images/mcc_clb_synthesizer.PNG" width="400"> 

4. CLB:
    - Enable CLB: Enabled
    <br><img src="images/mcc_clb.PNG" width="400"> 

5. CRC:
    - Auto-configured by CLB

6.  TMR0:
    - Timer Enable: Enabled
    - Timer Mode: 8-bit
    - Clock Source: HFINTOSC
    - Prescaler: 1:8
    - Requested Period: 1 μs
    <br><img src="images/mcc_tmr0.jpg" width="400">

**Note:** The TMR0 period is configured to 1 µs meaning the corresponding timer frequency is 1 MHz. Since the decoding logic requires a sampling clock that is eight times the Manchester bit rate, the resulting Manchester bit rate is 125 kHz.

7. UART2:
    - Baud Rate: 115200
    - Data Size: 8
    - Redirect STDIO to UART: Enabled
    - Enable Receive: Enabled
    - Enable Transmit: Enabled
    - Enable UART: Enabled
    <br><img src="images/mcc_uart2.png" width="400">

8. DMA2:
    - DMA Enable: Disabled
    - DMA instance select bits: 0x1
    - Start Trigger: CLB1
    - Abort Trigger: CLB2
    - Abort Trigger Enable: Disabled
    - Source Region: SFR
    - Source Module: CLB1
    - Source SFR: CLBSWOUTH
    - Source Mode: unchanged
    - Source Message Size: 1
    - Destination Region: GPR
    - Destination Variable: dstAddress2
    - Destination Size: 64
    - Destination Mode: incremented
    - Destination Message Size: 32
    <br><img src="images/mcc_dma_1.png" width="400">
    <br><img src="images/mcc_dma_2.png" width="400">

9. Pin Grid View and Pins:
    - CLBIN0PPS - RD1
    - UART2 RX - RB5
    - UART2 TX - RB4
    - LED0 - RC2
    <br><img src="images/mcc_pin_grid_view.png" width="600">



## Demo
The figure below illustrates the operation of the Manchester communication system used in this demo. The upper waveform shows the Manchester‑encoded signal generated by the encoder, where the transmitted data is highlighted and decoded by the logic analyzer. The transmitted message is framed by a Start byte and a Stop byte, which are used to delimit the data frame and to allow the receiver to identify the beginning and the end of the message. The lower waveform shows the data recovered by the CLB‑based decoder and displayed through the UART interface. By comparing the transmitted bytes with the received data, the correct operation of the decoding process can be verified.
<br><img src="images/demo_decoder_1.png" width="1000">

The following analyzer settings must be applied in order to use the embedded decoder from the Logic software.
<br><img src="images/encoder_logic_settings.PNG" width="300">

**Note:** This implementation transmits and receives data using the Least Significant bit (LSb) first convention. If the Most Significant bit (MSb) first operation is required, the connections between the SIPO outputs and the corresponding bits of the CLBSWOUTH register must be reversed in order.

The GIF below demonstrates the complete Manchester communication demo. In this setup, two development boards are used. The encoded signal generated by PIC16F13276 is transmitted to the decoder input of the PIC18F56Q35 device, illustrating the end‑to‑end encoder–decoder connection. The transmitted and received messages are monitored using the MPLAB Data Visualizer tool. For the next demo, a byte_reverse function is applied to each received byte before it is transmitted through the UART2 interface, allowing the decoded data to be displayed as ASCII characters, despite the LSb‑first hardware implementation.
<br><img src="images/demo_decoder.gif" width="800">

## Summary

This example demonstrates the capabilities of the CLB to implement a hardware‑based Manchester decoder. The design uses CLB logic to decode the incoming Manchester signal and reconstruct the serial NRZ data stream, while a SIPO logic module assembles the received bits into bytes. The decoded data is then transferred to the memory using DMA, and minimizing CPU involvement in the reception process, while ensuring efficient and deterministic data recovery.

##  How to Program the Curiosity Nano Board 

This chapter demonstrates how to use MPLAB X IDE to program a PIC® device with an `Example_Project.X`. This is applicable to other projects, too.

1.  Connect the board to the PC.

2.  Open the `Example_Project.X` project in MPLAB X IDE.

3.  Set the `Example_Project.X` project as main project.
    <br>Right click the project under the **Projects** tab and click **Set as Main Project**.
    <br><img src="images/Program_Set_as_Main_Project.png" width="600">

4.  Clean and build the `Example_Project.X` project.
    <br>Right click the `Example_Project.X` project and select **Clean and Build**.
    <br><img src="images/Program_Clean_and_Build.png" width="600">

5.  Select PICxxxxx Curiosity Nano in the Connected Hardware Tool section of the project settings:
    <br>Right click the project and click **Properties**.
    <br>Click the arrow under the Connected Hardware Tool.
    <br>Select PICxxxxx Curiosity Nano (click the SN), click **Apply** and then click **OK**:
    <br><img src="images/Program_Tool_Selection.png" width="600">

6.  Program the project to the board.
    <br>Right click the project and click **Make and Program Device** or directly press the specific button.
    <br><img src="images/Program_Make_and_Program_Device.png" width="600">

<br>

- - - 
## Menu
- [Back to Top](#manchester-decoder-with-configurable-bitrate-based-on-clb-and-dma-using-the-pic18f56q35-microcontroller-with-mcc-melody)
- [Back to Related Documentation](#related-documentation)
- [Back to Software Used](#software-used)
- [Back to Hardware Used](#hardware-used)
- [Back to Operation](#operation)
- [Back to Concept](#concept)
- [Back to Setup](#setup)
- [Back to Demo](#demo)
- [Back to Summary](#summary)
- [Back to How to Program the Curiosity Nano Board](#how-to-program-the-curiosity-nano-board)