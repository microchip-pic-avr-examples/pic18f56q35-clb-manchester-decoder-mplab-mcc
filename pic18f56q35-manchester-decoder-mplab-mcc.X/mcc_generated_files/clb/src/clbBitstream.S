/**
 *  @file clbBitstream.s
 *
 *  @brief CLB bitstream data for the PIC18FxyQ35 device family
 *
 **/
/*
© [2026] Microchip Technology Inc. and its subsidiaries.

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

/*
    The bitstream data can be accesed from C source code by referencing the 'start_clb_config' symbol as such:

    extern uint16_t start_clb_config;
    uint16_t clbStartAddress = (uint16_t) &start_clb_config;

    IMPORTANT: You must always use the address of these symbols and not the value of the symbols themselves.
               If values instead of addresses are used, the linker will silently generate incorrect code.

    uint16_t clbStartAddress = start_clb_config; // This is incorrect!

    NOTE: This module requires C preprocessing.
          This can be enabled via the command line option: -xassembler-with-cpp
*/


#include <xc.inc>


#if !(defined (_18F26Q35) || defined (_18F46Q35) || defined (_18F56Q35) \
    || defined (_18F25Q35) || defined (_18F45Q35) || defined (_18F55Q35) \
    || defined (_18F24Q35) || defined (_18F44Q35) || defined (_18F54Q35))
	
    #error This module is only suitable for PIC18F56Q35 family devices
#endif

GLOBAL  _start_clb_config
GLOBAL  _end_clb_config

PSECT  clb_config,global,class=CONST,delta=1,noexec,keep,reloc=100h

_start_clb_config:
    DW  0x00E0
    DW  0x0040
    DW  0x0040
    DW  0x0040
    DW  0x0040
    DW  0x0040
    DW  0x0040
    DW  0x0040
    DW  0x0040
    DW  0x0040
    DW  0x0040
    DW  0x0040
    DW  0x0040
    DW  0x0040
    DW  0x0040
    DW  0x0040
    DW  0x0040
    DW  0x0040
    DW  0x0040
    DW  0x0040
    DW  0x0040
    DW  0x0040
    DW  0x0040
    DW  0x0040
    DW  0x0040
    DW  0x0040
    DW  0x0040
    DW  0x0040
    DW  0x0040
    DW  0x0040
    DW  0x0040
    DW  0x0040
    DW  0x2800
    DW  0x0060
    DW  0x0000
    DW  0x0001
    DW  0xF0F0
    DW  0x0000
    DW  0xFF00
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0100
    DW  0x0000
    DW  0x5000
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0004
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x7272
    DW  0x3333
    DW  0x005A
    DW  0xCCCC
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0261
    DW  0x0060
    DW  0x5907
    DW  0x0050
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x000A
    DW  0x0010
    DW  0x0000
    DW  0x0000
    DW  0x0002
    DW  0x0200
    DW  0x0000
    DW  0x0000
    DW  0x3030
    DW  0x9595
    DW  0x1248
    DW  0xAAAA
    DW  0xCCCC
    DW  0x0000
    DW  0x0000
    DW  0xAAAA
    DW  0x01A0
    DW  0x0334
    DW  0x5327
    DW  0x0007
    DW  0x0050
    DW  0x0000
    DW  0x0000
    DW  0x0007
    DW  0x009B
    DW  0x0000
    DW  0x0000
    DW  0x0080
    DW  0x500E
    DW  0x0005
    DW  0x0000
    DW  0x0000
    DW  0x9090
    DW  0x8000
    DW  0x5555
    DW  0x0000
    DW  0xFF00
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0957
    DW  0xA718
    DW  0x0004
    DW  0x0000
    DW  0x5000
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0013
    DW  0x2000
    DW  0x0000
    DW  0x0070
    DW  0x4600
    DW  0x0005
    DW  0x0000
    DW  0x0000
    DW  0x3A3A
    DW  0x2000
    DW  0xF0F0
    DW  0x5C5C
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0xAAAA
    DW  0x0172
    DW  0x91A8
    DW  0x0300
    DW  0x0329
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0004
    DW  0x0080
    DW  0x3040
    DW  0x0000
    DW  0x00D0
    DW  0x40D5
    DW  0x0002
    DW  0x0000
    DW  0x0000
    DW  0x3210
    DW  0x870F
    DW  0x006A
    DW  0xAAAA
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0xFF00
    DW  0x92AB
    DW  0x3874
    DW  0xAB73
    DW  0x000B
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x3000
    DW  0x008E
    DW  0x0000
    DW  0x0010
    DW  0x00C0
    DW  0x042B
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x1450
    DW  0x0033
    DW  0x005A
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0xAAAA
    DW  0x7365
    DW  0x30A0
    DW  0xA60A
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0003
    DW  0x0087
    DW  0x0008
    DW  0x0000
    DW  0x0E40
    DW  0xC100
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0xFF00
    DW  0x8800
    DW  0xAAAA
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0xAAAA
    DW  0x3000
    DW  0x3094
    DW  0x0003
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0003
    DW  0x0080
    DW  0x0000
    DW  0x000A
    DW  0x0030
    DW  0xB000
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x1320
    DW  0xCC00
    DW  0xCCCC
    DW  0xEA2A
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0xFF00
    DW  0x9458
    DW  0xA050
    DW  0x0060
    DW  0x4542
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x3000
    DW  0x0083
    DW  0x0000
    DW  0x0080
    DW  0x00E0
    DW  0x0D00
    DW  0x0400
    DW  0x0000
    DW  0x0000
    DW  0x9191
    DW  0xF870
    DW  0xCCCC
    DW  0xFF00
    DW  0xCCCC
    DW  0x0000
    DW  0x0000
    DW  0xFF00
    DW  0x0393
    DW  0x7264
    DW  0x0070
    DW  0x5000
    DW  0x0060
    DW  0x0000
    DW  0x0000
    DW  0x3000
    DW  0x0098
    DW  0x0000
    DW  0x0010
    DW  0x0020
    DW  0x20F0
    DW  0x0200
    DW  0x0000
    DW  0x0000
    DW  0x0330
    DW  0xCCCC
    DW  0xCCCC
    DW  0x0000
    DW  0xAAAA
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x7450
    DW  0x0040
    DW  0x0050
    DW  0x0000
    DW  0x0008
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0015
    DW  0x0008
    DW  0x0000
    DW  0x0010
    DW  0x8C00
    DW  0x0500
    DW  0x0000
    DW  0x0000
    DW  0xE2AA
    DW  0xF0AA
    DW  0xACCC
    DW  0xF0F0
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0xF0F0
    DW  0x7742
    DW  0xA502
    DW  0x7625
    DW  0x0600
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0600
    DW  0x0088
    DW  0x0038
    DW  0x0010
    DW  0x0900
    DW  0xD000
    DW  0x0300
    DW  0x0000
    DW  0x0000
    DW  0xCC33
    DW  0xCFC0
    DW  0xE4E4
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x9070
    DW  0x2730
    DW  0x0324
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0001
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0B50
    DW  0x0200
    DW  0x0000
    DW  0x0000
    DW  0xF0CC
    DW  0xF3C0
    DW  0xEE22
    DW  0xF3C0
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x9920
    DW  0x2490
    DW  0x4062
    DW  0x5960
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x00E0
    DW  0x0700
    DW  0x0200
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0xCFC0
    DW  0xAAAA
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0xAAAA
    DW  0x0000
    DW  0x2730
    DW  0x0004
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0004
    DW  0x0084
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0906
    DW  0x0200
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0xFF00
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x3000
    DW  0x0080
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0800
_end_clb_config:
 