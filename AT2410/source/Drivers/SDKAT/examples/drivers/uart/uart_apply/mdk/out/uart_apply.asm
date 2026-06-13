
========================================================================

** ELF Header Information

    File Name: E:\Designed\Airtouching\AT2410\at2410_sdk_v0.6.1_beta_20260320\examples\drivers\uart\uart_apply\mdk\out\uart_apply.axf

    Machine class: ELFCLASS32 (32-bit)
    Data encoding: ELFDATA2LSB (Little endian)
    Header version: EV_CURRENT (Current version)
    Operating System ABI: none
    ABI Version: 0
    File Type: ET_EXEC (Executable) (2)
    Machine: EM_ARM (ARM)

    Image Entry point: 0x080001c1
    Flags: EF_ARM_HASENTRY + EF_ARM_ABI_FLOAT_SOFT (0x05000202)

    ARM ELF revision: 5 (ABI version 2)

    Conforms to Soft float procedure-call standard

    Built with
    Component: ARM Compiler 6.16 Tool: armasm [5dfea300]
    Component: ARM Compiler 6.16 Tool: armlink [5dfeaa00]

    Header size: 52 bytes (0x34)
    Program header entry size: 32 bytes (0x20)
    Section header entry size: 40 bytes (0x28)

    Program header entries: 1
    Section header entries: 19

    Program header offset: 109792 (0x0001ace0)
    Section header offset: 109824 (0x0001ad00)

    Section header string table index: 18

========================================================================

** Program header #0 (PT_LOAD) [PF_X + PF_W + PF_R + PF_ARM_ENTRY]
    Size : 16848 bytes (6952 bytes in file)
    Virtual address: 0x08000100 (Alignment 8)


========================================================================

** Section #1 'ER_IROM1' (SHT_PROGBITS) [SHF_ALLOC + SHF_EXECINSTR]
    Size   : 6588 bytes (alignment 4)
    Address: 0x08000100

    $d.realdata
    RESET
    __Vectors
        0x08000100:    20001810    ...     DCD    536877072
        0x08000104:    080001d5    ....    DCD    134218197
        0x08000108:    080002b1    ....    DCD    134218417
        0x0800010c:    080002b3    ....    DCD    134218419
        0x08000110:    00000000    ....    DCD    0
        0x08000114:    00000000    ....    DCD    0
        0x08000118:    00000000    ....    DCD    0
        0x0800011c:    00000000    ....    DCD    0
        0x08000120:    00000000    ....    DCD    0
        0x08000124:    00000000    ....    DCD    0
        0x08000128:    00000000    ....    DCD    0
        0x0800012c:    080002b5    ....    DCD    134218421
        0x08000130:    00000000    ....    DCD    0
        0x08000134:    00000000    ....    DCD    0
        0x08000138:    080002b7    ....    DCD    134218423
        0x0800013c:    080002b9    ....    DCD    134218425
        0x08000140:    080002bb    ....    DCD    134218427
        0x08000144:    080002bd    ....    DCD    134218429
        0x08000148:    080002bf    ....    DCD    134218431
        0x0800014c:    080002c1    ....    DCD    134218433
        0x08000150:    080002c3    ....    DCD    134218435
        0x08000154:    080002c5    ....    DCD    134218437
        0x08000158:    080002cf    ....    DCD    134218447
        0x0800015c:    080002d9    ....    DCD    134218457
        0x08000160:    080002e3    ....    DCD    134218467
        0x08000164:    080002e5    ....    DCD    134218469
        0x08000168:    080002e7    ....    DCD    134218471
        0x0800016c:    080002e9    ....    DCD    134218473
        0x08000170:    080001e7    ....    DCD    134218215
        0x08000174:    080002eb    ....    DCD    134218475
        0x08000178:    080002ed    ....    DCD    134218477
        0x0800017c:    080001e7    ....    DCD    134218215
        0x08000180:    080001e7    ....    DCD    134218215
        0x08000184:    080002ef    ....    DCD    134218479
        0x08000188:    080001e7    ....    DCD    134218215
        0x0800018c:    080001e7    ....    DCD    134218215
        0x08000190:    080001e7    ....    DCD    134218215
        0x08000194:    080001e7    ....    DCD    134218215
        0x08000198:    080001e7    ....    DCD    134218215
        0x0800019c:    080001e7    ....    DCD    134218215
        0x080001a0:    080002f1    ....    DCD    134218481
        0x080001a4:    080002f3    ....    DCD    134218483
        0x080001a8:    080002f5    ....    DCD    134218485
        0x080001ac:    080002f7    ....    DCD    134218487
        0x080001b0:    080002f9    ....    DCD    134218489
        0x080001b4:    080002fb    ....    DCD    134218491
        0x080001b8:    080002fd    ....    DCD    134218493
        0x080001bc:    080002ff    ....    DCD    134218495
    $t
    .ARM.Collect$$$$00000000
    .ARM.Collect$$$$00000003
    __Vectors_End
    __main
    _main_stk
        0x080001c0:    4803        .H      LDR      r0,__lit__00000000 ; [0x80001d0] = 0x20001000
        0x080001c2:    4685        .F      MOV      sp,r0
    .ARM.Collect$$$$00000004
    _main_scatterload
        0x080001c4:    f001f970    ..p.    BL       __scatterload ; 0x80014a8
    .ARM.Collect$$$$00000008
    .ARM.Collect$$$$0000000A
    .ARM.Collect$$$$0000000B
    __main_after_scatterload
    _main_clock
    _main_cpp_init
    _main_init
        0x080001c8:    4800        .H      LDR      r0,[pc,#0] ; [0x80001cc] = 0x80001f1
        0x080001ca:    4700        .G      BX       r0
    $d
        0x080001cc:    080001f1    ....    DCD    134218225
    .ARM.Collect$$$$00002714
    __lit__00000000
    .ARM.Collect$$$$0000000D
    .ARM.Collect$$$$0000000F
    __rt_final_cpp
    __rt_final_exit
        0x080001d0:    20001000    ...     DCD    536875008
    $t
    .text
    Reset_Handler
        0x080001d4:    4804        .H      LDR      r0,[pc,#16] ; [0x80001e8] = 0x8000311
        0x080001d6:    4780        .G      BLX      r0
        0x080001d8:    4804        .H      LDR      r0,[pc,#16] ; [0x80001ec] = 0x80001c1
        0x080001da:    4700        .G      BX       r0
        0x080001dc:    e7fe        ..      B        0x80001dc ; Reset_Handler + 8
        0x080001de:    e7fe        ..      B        0x80001de ; Reset_Handler + 10
        0x080001e0:    e7fe        ..      B        0x80001e0 ; Reset_Handler + 12
        0x080001e2:    e7fe        ..      B        0x80001e2 ; Reset_Handler + 14
        0x080001e4:    e7fe        ..      B        0x80001e4 ; Reset_Handler + 16
    AFC_PLL_Handler
    AUX_ADC_Handler
    BOR_Handler
    CACHE_Handler
    EFUSE_Handler
    LIGHT_Handler
    LOW_BAT_Handler
    PLL_Handler
    RC_CAL_Handler
        0x080001e6:    e7fe        ..      B        AFC_PLL_Handler ; 0x80001e6
    $d
        0x080001e8:    08000311    ....    DCD    134218513
        0x080001ec:    080001c1    ....    DCD    134218177
    $t.2
    main
        0x080001f0:    b086        ..      SUB      sp,sp,#0x18
        0x080001f2:    481f        .H      LDR      r0,[pc,#124] ; [0x8000270] = 0x8001a18
        0x080001f4:    c806        ..      LDM      r0!,{r1,r2}
        0x080001f6:    6800        .h      LDR      r0,[r0,#0]
        0x080001f8:    9005        ..      STR      r0,[sp,#0x14]
        0x080001fa:    9204        ..      STR      r2,[sp,#0x10]
        0x080001fc:    9103        ..      STR      r1,[sp,#0xc]
        0x080001fe:    f000fc3f    ..?.    BL       clock_init ; 0x8000a80
        0x08000202:    2402        .$      MOVS     r4,#2
        0x08000204:    4620         F      MOV      r0,r4
        0x08000206:    f000f8a9    ....    BL       hal_clk_init ; 0x800035c
        0x0800020a:    f000fe23    ..#.    BL       sys_clk_enable_gpio ; 0x8000e54
        0x0800020e:    2500        .%      MOVS     r5,#0
        0x08000210:    a903        ..      ADD      r1,sp,#0xc
        0x08000212:    4628        (F      MOV      r0,r5
        0x08000214:    f000f96e    ..n.    BL       hal_uart_init ; 0x80004f4
        0x08000218:    2601        .&      MOVS     r6,#1
        0x0800021a:    4f16        .O      LDR      r7,[pc,#88] ; [0x8000274] = 0x20001049
        0x0800021c:    4628        (F      MOV      r0,r5
        0x0800021e:    4631        1F      MOV      r1,r6
        0x08000220:    463a        :F      MOV      r2,r7
        0x08000222:    f000fb71    ..q.    BL       uart_set_hdl ; 0x8000908
        0x08000226:    4628        (F      MOV      r0,r5
        0x08000228:    4621        !F      MOV      r1,r4
        0x0800022a:    463a        :F      MOV      r2,r7
        0x0800022c:    f000fb6c    ..l.    BL       uart_set_hdl ; 0x8000908
        0x08000230:    4628        (F      MOV      r0,r5
        0x08000232:    4631        1F      MOV      r1,r6
        0x08000234:    f000fb72    ..r.    BL       uart_irq_enable ; 0x800091c
        0x08000238:    f001f98e    ....    BL       $Ven$TT$L$$getUuid64 ; 0x8001558
        0x0800023c:    9000        ..      STR      r0,[sp,#0]
        0x0800023e:    9101        ..      STR      r1,[sp,#4]
        0x08000240:    a00d        ..      ADR      r0,{pc}+0x38 ; 0x8000278
        0x08000242:    4914        .I      LDR      r1,[pc,#80] ; [0x8000294] = 0x8001a59
        0x08000244:    4a14        .J      LDR      r2,[pc,#80] ; [0x8000298] = 0x8001a4d
        0x08000246:    4b15        .K      LDR      r3,[pc,#84] ; [0x800029c] = 0x8001a44
        0x08000248:    f001f98c    ....    BL       __0printf$8 ; 0x8001564
        0x0800024c:    4c14        .L      LDR      r4,[pc,#80] ; [0x80002a0] = 0x20001568
        0x0800024e:    4d15        .M      LDR      r5,[pc,#84] ; [0x80002a4] = 0x2000156c
        0x08000250:    4e15        .N      LDR      r6,[pc,#84] ; [0x80002a8] = 0x20001168
        0x08000252:    4f16        .O      LDR      r7,[pc,#88] ; [0x80002ac] = 0x3ff
        0x08000254:    6820         h      LDR      r0,[r4,#0]
        0x08000256:    6829        )h      LDR      r1,[r5,#0]
        0x08000258:    4288        .B      CMP      r0,r1
        0x0800025a:    d0fb        ..      BEQ      0x8000254 ; main + 100
        0x0800025c:    1c41        A.      ADDS     r1,r0,#1
        0x0800025e:    6021        !`      STR      r1,[r4,#0]
        0x08000260:    5c31        1\      LDRB     r1,[r6,r0]
        0x08000262:    2000        .       MOVS     r0,#0
        0x08000264:    f000fad8    ....    BL       uart_send_byte ; 0x8000818
        0x08000268:    6820         h      LDR      r0,[r4,#0]
        0x0800026a:    4038        8@      ANDS     r0,r0,r7
        0x0800026c:    6020         `      STR      r0,[r4,#0]
        0x0800026e:    e7f1        ..      B        0x8000254 ; main + 100
    $d.3
    __arm_cp.3_0
        0x08000270:    08001a18    ....    DCD    134224408
    __arm_cp.3_1
        0x08000274:    20001049    I..     DCD    536875081
        0x08000278:    73250a0d    ..%s    DCD    1931807245
        0x0800027c:    20732520     %s     DCD    544417056
        0x08000280:    0a0d7325    %s..    DCD    168653605
        0x08000284:    44495555    UUID    DCD    1145656661
        0x08000288:    3130253a    :%01    DCD    825238842
        0x0800028c:    586c6c36    6llX    DCD    1483500598
        0x08000290:    00000a0d    ....    DCD    2573
    __arm_cp.3_3
        0x08000294:    08001a59    Y...    DCD    134224473
    __arm_cp.3_4
        0x08000298:    08001a4d    M...    DCD    134224461
    __arm_cp.3_5
        0x0800029c:    08001a44    D...    DCD    134224452
    __arm_cp.3_6
        0x080002a0:    20001568    h..     DCD    536876392
    __arm_cp.3_7
        0x080002a4:    2000156c    l..     DCD    536876396
    __arm_cp.3_8
        0x080002a8:    20001168    h..     DCD    536875368
    __arm_cp.3_9
        0x080002ac:    000003ff    ....    DCD    1023
    $t.0
    NMI_Handler
        0x080002b0:    4770        pG      BX       lr
    HardFault_Handler
        0x080002b2:    4770        pG      BX       lr
    SVC_Handler
        0x080002b4:    4770        pG      BX       lr
    PendSV_Handler
        0x080002b6:    4770        pG      BX       lr
    SysTick_Handler
        0x080002b8:    4770        pG      BX       lr
    TIMER0_Handler
        0x080002ba:    4770        pG      BX       lr
    TIMER1_Handler
        0x080002bc:    4770        pG      BX       lr
    TIMER2_Handler
        0x080002be:    4770        pG      BX       lr
    TIMER3_Handler
        0x080002c0:    4770        pG      BX       lr
    DUALTIMER_Handler
        0x080002c2:    4770        pG      BX       lr
    UART0_Handler
        0x080002c4:    b580        ..      PUSH     {r7,lr}
        0x080002c6:    2000        .       MOVS     r0,#0
        0x080002c8:    f000fb5c    ..\.    BL       uart_isr ; 0x8000984
        0x080002cc:    bd80        ..      POP      {r7,pc}
    UART1_Handler
        0x080002ce:    b580        ..      PUSH     {r7,lr}
        0x080002d0:    2001        .       MOVS     r0,#1
        0x080002d2:    f000fb57    ..W.    BL       uart_isr ; 0x8000984
        0x080002d6:    bd80        ..      POP      {r7,pc}
    UART2_Handler
        0x080002d8:    b580        ..      PUSH     {r7,lr}
        0x080002da:    2002        .       MOVS     r0,#2
        0x080002dc:    f000fb52    ..R.    BL       uart_isr ; 0x8000984
        0x080002e0:    bd80        ..      POP      {r7,pc}
    SPI0_Handler
        0x080002e2:    4770        pG      BX       lr
    SPI1_Handler
        0x080002e4:    4770        pG      BX       lr
    I2C_Handler
        0x080002e6:    4770        pG      BX       lr
    GPIO_Handler
        0x080002e8:    4770        pG      BX       lr
    DMA_Handler
        0x080002ea:    4770        pG      BX       lr
    RADAR_Handler
        0x080002ec:    4770        pG      BX       lr
    KEY_Handler
        0x080002ee:    4770        pG      BX       lr
    GPIO0_Handler
        0x080002f0:    4770        pG      BX       lr
    GPIO1_Handler
        0x080002f2:    4770        pG      BX       lr
    GPIO2_Handler
        0x080002f4:    4770        pG      BX       lr
    GPIO3_Handler
        0x080002f6:    4770        pG      BX       lr
    GPIO4_Handler
        0x080002f8:    4770        pG      BX       lr
    GPIO5_Handler
        0x080002fa:    4770        pG      BX       lr
    GPIO6_Handler
        0x080002fc:    4770        pG      BX       lr
    AON_WDT_Handler
        0x080002fe:    4770        pG      BX       lr
    SystemCoreClockUpdate
        0x08000300:    4801        .H      LDR      r0,[pc,#4] ; [0x8000308] = 0x2000115c
        0x08000302:    4902        .I      LDR      r1,[pc,#8] ; [0x800030c] = 0x5f5e100
        0x08000304:    6001        .`      STR      r1,[r0,#0]
        0x08000306:    4770        pG      BX       lr
    $d.1
    __arm_cp.0_0
        0x08000308:    2000115c    \..     DCD    536875356
    __arm_cp.0_1
        0x0800030c:    05f5e100    ....    DCD    100000000
    $t.2
    SystemInit
        0x08000310:    b580        ..      PUSH     {r7,lr}
        0x08000312:    480a        .H      LDR      r0,[pc,#40] ; [0x800033c] = 0xe000ed08
        0x08000314:    490a        .I      LDR      r1,[pc,#40] ; [0x8000340] = 0x8000100
        0x08000316:    6001        .`      STR      r1,[r0,#0]
        0x08000318:    f001f918    ....    BL       pmu_version_id_get ; 0x800154c
        0x0800031c:    0901        ..      LSRS     r1,r0,#4
        0x0800031e:    0100        ..      LSLS     r0,r0,#4
        0x08000320:    1840        @.      ADDS     r0,r0,r1
        0x08000322:    b2c0        ..      UXTB     r0,r0
        0x08000324:    2803        .(      CMP      r0,#3
        0x08000326:    d801        ..      BHI      0x800032c ; SystemInit + 28
        0x08000328:    f001f8f2    ....    BL       dcdc_vout_increase ; 0x8001510
        0x0800032c:    f000f80e    ....    BL       __NVIC_DisableIRQ ; 0x800034c
        0x08000330:    b662        b.      CPSIE    i
        0x08000332:    4804        .H      LDR      r0,[pc,#16] ; [0x8000344] = 0x2000115c
        0x08000334:    4904        .I      LDR      r1,[pc,#16] ; [0x8000348] = 0x5f5e100
        0x08000336:    6001        .`      STR      r1,[r0,#0]
        0x08000338:    bd80        ..      POP      {r7,pc}
        0x0800033a:    46c0        .F      MOV      r8,r8
    $d.3
    __arm_cp.1_0
        0x0800033c:    e000ed08    ....    DCD    3758157064
    __arm_cp.1_1
        0x08000340:    08000100    ....    DCD    134217984
    __arm_cp.1_2
        0x08000344:    2000115c    \..     DCD    536875356
    __arm_cp.1_3
        0x08000348:    05f5e100    ....    DCD    100000000
    $t.4
    __NVIC_DisableIRQ
        0x0800034c:    48de        .H      LDR      r0,[pc,#888] ; [0x80006c8] = 0xe000e180
        0x0800034e:    2120         !      MOVS     r1,#0x20
        0x08000350:    6001        .`      STR      r1,[r0,#0]
        0x08000352:    f3bf8f4f    ..O.    DSB      
        0x08000356:    f3bf8f6f    ..o.    ISB      
        0x0800035a:    4770        pG      BX       lr
    hal_clk_init
        0x0800035c:    b510        ..      PUSH     {r4,lr}
        0x0800035e:    4604        .F      MOV      r4,r0
        0x08000360:    f000fb8e    ....    BL       clock_init ; 0x8000a80
        0x08000364:    f000fc18    ....    BL       clock_xtal_type_get ; 0x8000b98
        0x08000368:    1e41        A.      SUBS     r1,r0,#1
        0x0800036a:    4188        .A      SBCS     r0,r0,r1
        0x0800036c:    4903        .I      LDR      r1,[pc,#12] ; [0x800037c] = 0x20001578
        0x0800036e:    7008        .p      STRB     r0,[r1,#0]
        0x08000370:    f000fc18    ....    BL       pll_ana_clk_config ; 0x8000ba4
        0x08000374:    4620         F      MOV      r0,r4
        0x08000376:    f000f803    ....    BL       hal_setup_clk ; 0x8000380
        0x0800037a:    bd10        ..      POP      {r4,pc}
    $d.1
    __arm_cp.0_0
        0x0800037c:    20001578    x..     DCD    536876408
    $t.2
    hal_setup_clk
        0x08000380:    b510        ..      PUSH     {r4,lr}
        0x08000382:    2805        .(      CMP      r0,#5
        0x08000384:    d81c        ..      BHI      0x80003c0 ; hal_setup_clk + 64
        0x08000386:    4601        .F      MOV      r1,r0
        0x08000388:    2400        .$      MOVS     r4,#0
        0x0800038a:    2201        ."      MOVS     r2,#1
        0x0800038c:    4811        .H      LDR      r0,[pc,#68] ; [0x80003d4] = 0x632ea00
        0x0800038e:    0089        ..      LSLS     r1,r1,#2
        0x08000390:    a301        ..      ADR      r3,{pc}+8 ; 0x8000398
        0x08000392:    585b        [X      LDR      r3,[r3,r1]
        0x08000394:    4601        .F      MOV      r1,r0
        0x08000396:    469f        .F      MOV      pc,r3
    $d.3
        0x08000398:    080003c9    ....    DCD    134218697
        0x0800039c:    080003b1    ....    DCD    134218673
        0x080003a0:    080003b5    ....    DCD    134218677
        0x080003a4:    080003bb    ....    DCD    134218683
        0x080003a8:    080003c1    ....    DCD    134218689
        0x080003ac:    080003c5    ....    DCD    134218693
    $t.4
        0x080003b0:    490b        .I      LDR      r1,[pc,#44] ; [0x80003e0] = 0x3197500
        0x080003b2:    e009        ..      B        0x80003c8 ; hal_setup_clk + 72
        0x080003b4:    490a        .I      LDR      r1,[pc,#40] ; [0x80003e0] = 0x3197500
        0x080003b6:    4608        .F      MOV      r0,r1
        0x080003b8:    e006        ..      B        0x80003c8 ; hal_setup_clk + 72
        0x080003ba:    4908        .I      LDR      r1,[pc,#32] ; [0x80003dc] = 0x1e84800
        0x080003bc:    4608        .F      MOV      r0,r1
        0x080003be:    e003        ..      B        0x80003c8 ; hal_setup_clk + 72
        0x080003c0:    2200        ."      MOVS     r2,#0
        0x080003c2:    43d4        .C      MVNS     r4,r2
        0x080003c4:    4904        .I      LDR      r1,[pc,#16] ; [0x80003d8] = 0xf42400
        0x080003c6:    4805        .H      LDR      r0,[pc,#20] ; [0x80003dc] = 0x1e84800
        0x080003c8:    2a00        .*      CMP      r2,#0
        0x080003ca:    d001        ..      BEQ      0x80003d0 ; hal_setup_clk + 80
        0x080003cc:    f000f824    ..$.    BL       sys_flash_clk_config ; 0x8000418
        0x080003d0:    4620         F      MOV      r0,r4
        0x080003d2:    bd10        ..      POP      {r4,pc}
    $d.5
    __arm_cp.1_0
        0x080003d4:    0632ea00    ..2.    DCD    104000000
    __arm_cp.1_1
        0x080003d8:    00f42400    .$..    DCD    16000000
    __arm_cp.1_2
        0x080003dc:    01e84800    .H..    DCD    32000000
    __arm_cp.1_3
        0x080003e0:    03197500    .u..    DCD    52000000
    $t.6
    hal_get_spi_flash_clk
        0x080003e4:    4801        .H      LDR      r0,[pc,#4] ; [0x80003ec] = 0x20001164
        0x080003e6:    6800        .h      LDR      r0,[r0,#0]
        0x080003e8:    4770        pG      BX       lr
        0x080003ea:    46c0        .F      MOV      r8,r8
    $d.7
    __arm_cp.2_0
        0x080003ec:    20001164    d..     DCD    536875364
    $t.8
    hal_get_system_clk
        0x080003f0:    4801        .H      LDR      r0,[pc,#4] ; [0x80003f8] = 0x20001160
        0x080003f2:    6800        .h      LDR      r0,[r0,#0]
        0x080003f4:    4770        pG      BX       lr
        0x080003f6:    46c0        .F      MOV      r8,r8
    $d.9
    __arm_cp.3_0
        0x080003f8:    20001160    `..     DCD    536875360
    $t.10
    hal_get_xtal_type
        0x080003fc:    4801        .H      LDR      r0,[pc,#4] ; [0x8000404] = 0x20001578
        0x080003fe:    7800        .x      LDRB     r0,[r0,#0]
        0x08000400:    4770        pG      BX       lr
        0x08000402:    46c0        .F      MOV      r8,r8
    $d.11
    __arm_cp.4_0
        0x08000404:    20001578    x..     DCD    536876408
    $t.12
    hal_setup_adc_clk
        0x08000408:    b580        ..      PUSH     {r7,lr}
        0x0800040a:    4802        .H      LDR      r0,[pc,#8] ; [0x8000414] = 0x20001578
        0x0800040c:    7800        .x      LDRB     r0,[r0,#0]
        0x0800040e:    f000fbe5    ....    BL       sys_clk_set_adc_clk ; 0x8000bdc
        0x08000412:    bd80        ..      POP      {r7,pc}
    $d.13
    __arm_cp.5_0
        0x08000414:    20001578    x..     DCD    536876408
    $t.14
    sys_flash_clk_config
        0x08000418:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x0800041a:    460c        .F      MOV      r4,r1
        0x0800041c:    4605        .F      MOV      r5,r0
        0x0800041e:    f000f81d    ....    BL       sys_clk_set ; 0x800045c
        0x08000422:    2800        .(      CMP      r0,#0
        0x08000424:    d101        ..      BNE      0x800042a ; sys_flash_clk_config + 18
        0x08000426:    4805        .H      LDR      r0,[pc,#20] ; [0x800043c] = 0x20001160
        0x08000428:    6005        .`      STR      r5,[r0,#0]
        0x0800042a:    4620         F      MOV      r0,r4
        0x0800042c:    f000f838    ..8.    BL       spi_flash_clk_set ; 0x80004a0
        0x08000430:    2800        .(      CMP      r0,#0
        0x08000432:    d000        ..      BEQ      0x8000436 ; sys_flash_clk_config + 30
        0x08000434:    bdb0        ..      POP      {r4,r5,r7,pc}
        0x08000436:    4802        .H      LDR      r0,[pc,#8] ; [0x8000440] = 0x20001164
        0x08000438:    6004        .`      STR      r4,[r0,#0]
        0x0800043a:    bdb0        ..      POP      {r4,r5,r7,pc}
    $d.15
    __arm_cp.6_0
        0x0800043c:    20001160    `..     DCD    536875360
    __arm_cp.6_1
        0x08000440:    20001164    d..     DCD    536875364
    $t.16
    hal_ms_to_ticks
        0x08000444:    b510        ..      PUSH     {r4,lr}
        0x08000446:    4604        .F      MOV      r4,r0
        0x08000448:    4803        .H      LDR      r0,[pc,#12] ; [0x8000458] = 0x20001160
        0x0800044a:    6800        .h      LDR      r0,[r0,#0]
        0x0800044c:    217d        }!      MOVS     r1,#0x7d
        0x0800044e:    00c9        ..      LSLS     r1,r1,#3
        0x08000450:    f000ffda    ....    BL       __aeabi_uidiv ; 0x8001408
        0x08000454:    4360        `C      MULS     r0,r4,r0
        0x08000456:    bd10        ..      POP      {r4,pc}
    $d.17
    __arm_cp.7_0
        0x08000458:    20001160    `..     DCD    536875360
    $t.18
    sys_clk_set
        0x0800045c:    b510        ..      PUSH     {r4,lr}
        0x0800045e:    4601        .F      MOV      r1,r0
        0x08000460:    2002        .       MOVS     r0,#2
        0x08000462:    2400        .$      MOVS     r4,#0
        0x08000464:    2201        ."      MOVS     r2,#1
        0x08000466:    4b0b        .K      LDR      r3,[pc,#44] ; [0x8000494] = 0x632ea00
        0x08000468:    4299        .B      CMP      r1,r3
        0x0800046a:    d006        ..      BEQ      0x800047a ; sys_clk_set + 30
        0x0800046c:    4b0a        .K      LDR      r3,[pc,#40] ; [0x8000498] = 0x3197500
        0x0800046e:    4299        .B      CMP      r1,r3
        0x08000470:    d003        ..      BEQ      0x800047a ; sys_clk_set + 30
        0x08000472:    480a        .H      LDR      r0,[pc,#40] ; [0x800049c] = 0x1e84800
        0x08000474:    4281        .B      CMP      r1,r0
        0x08000476:    d106        ..      BNE      0x8000486 ; sys_clk_set + 42
        0x08000478:    2001        .       MOVS     r0,#1
        0x0800047a:    2a00        .*      CMP      r2,#0
        0x0800047c:    d001        ..      BEQ      0x8000482 ; sys_clk_set + 38
        0x0800047e:    f000fb1b    ....    BL       clk_mcu_set ; 0x8000ab8
        0x08000482:    b260        `.      SXTB     r0,r4
        0x08000484:    bd10        ..      POP      {r4,pc}
        0x08000486:    2001        .       MOVS     r0,#1
        0x08000488:    24ff        .$      MOVS     r4,#0xff
        0x0800048a:    2200        ."      MOVS     r2,#0
        0x0800048c:    2a00        .*      CMP      r2,#0
        0x0800048e:    d0f8        ..      BEQ      0x8000482 ; sys_clk_set + 38
        0x08000490:    e7f5        ..      B        0x800047e ; sys_clk_set + 34
        0x08000492:    46c0        .F      MOV      r8,r8
    $d.19
    __arm_cp.8_0
        0x08000494:    0632ea00    ..2.    DCD    104000000
    __arm_cp.8_1
        0x08000498:    03197500    .u..    DCD    52000000
    __arm_cp.8_2
        0x0800049c:    01e84800    .H..    DCD    32000000
    $t.20
    spi_flash_clk_set
        0x080004a0:    b510        ..      PUSH     {r4,lr}
        0x080004a2:    4601        .F      MOV      r1,r0
        0x080004a4:    2400        .$      MOVS     r4,#0
        0x080004a6:    2201        ."      MOVS     r2,#1
        0x080004a8:    480d        .H      LDR      r0,[pc,#52] ; [0x80004e0] = 0x31974ff
        0x080004aa:    4281        .B      CMP      r1,r0
        0x080004ac:    dc07        ..      BGT      0x80004be ; spi_flash_clk_set + 30
        0x080004ae:    480f        .H      LDR      r0,[pc,#60] ; [0x80004ec] = 0xf42400
        0x080004b0:    4281        .B      CMP      r1,r0
        0x080004b2:    d002        ..      BEQ      0x80004ba ; spi_flash_clk_set + 26
        0x080004b4:    480e        .H      LDR      r0,[pc,#56] ; [0x80004f0] = 0x1e84800
        0x080004b6:    4281        .B      CMP      r1,r0
        0x080004b8:    d108        ..      BNE      0x80004cc ; spi_flash_clk_set + 44
        0x080004ba:    2001        .       MOVS     r0,#1
        0x080004bc:    e009        ..      B        0x80004d2 ; spi_flash_clk_set + 50
        0x080004be:    2002        .       MOVS     r0,#2
        0x080004c0:    4b08        .K      LDR      r3,[pc,#32] ; [0x80004e4] = 0x3197500
        0x080004c2:    4299        .B      CMP      r1,r3
        0x080004c4:    d005        ..      BEQ      0x80004d2 ; spi_flash_clk_set + 50
        0x080004c6:    4b08        .K      LDR      r3,[pc,#32] ; [0x80004e8] = 0x632ea00
        0x080004c8:    4299        .B      CMP      r1,r3
        0x080004ca:    d002        ..      BEQ      0x80004d2 ; spi_flash_clk_set + 50
        0x080004cc:    2001        .       MOVS     r0,#1
        0x080004ce:    24ff        .$      MOVS     r4,#0xff
        0x080004d0:    2200        ."      MOVS     r2,#0
        0x080004d2:    2a00        .*      CMP      r2,#0
        0x080004d4:    d001        ..      BEQ      0x80004da ; spi_flash_clk_set + 58
        0x080004d6:    f000fbe3    ....    BL       clk_sclk_set ; 0x8000ca0
        0x080004da:    b260        `.      SXTB     r0,r4
        0x080004dc:    bd10        ..      POP      {r4,pc}
        0x080004de:    46c0        .F      MOV      r8,r8
    $d.21
    __arm_cp.9_0
        0x080004e0:    031974ff    .t..    DCD    51999999
    __arm_cp.9_1
        0x080004e4:    03197500    .u..    DCD    52000000
    __arm_cp.9_2
        0x080004e8:    0632ea00    ..2.    DCD    104000000
    __arm_cp.9_3
        0x080004ec:    00f42400    .$..    DCD    16000000
    __arm_cp.9_4
        0x080004f0:    01e84800    .H..    DCD    32000000
    $t.0
    hal_uart_init
        0x080004f4:    b570        p.      PUSH     {r4-r6,lr}
        0x080004f6:    2802        .(      CMP      r0,#2
        0x080004f8:    d901        ..      BLS      0x80004fe ; hal_uart_init + 10
        0x080004fa:    2002        .       MOVS     r0,#2
        0x080004fc:    bd70        p.      POP      {r4-r6,pc}
        0x080004fe:    460d        .F      MOV      r5,r1
        0x08000500:    4604        .F      MOV      r4,r0
        0x08000502:    f000f835    ..5.    BL       uart_pinmux_init ; 0x8000570
        0x08000506:    4620         F      MOV      r0,r4
        0x08000508:    f000f860    ..`.    BL       uart_clk_init ; 0x80005cc
        0x0800050c:    4620         F      MOV      r0,r4
        0x0800050e:    f000faa5    ....    BL       uart_rx_fifo_clr ; 0x8000a5c
        0x08000512:    4620         F      MOV      r0,r4
        0x08000514:    f000fa96    ....    BL       uart_tx_fifo_clr ; 0x8000a44
        0x08000518:    682e        .h      LDR      r6,[r5,#0]
        0x0800051a:    f000fbbb    ....    BL       clk_mcu_get ; 0x8000c94
        0x0800051e:    0900        ..      LSRS     r0,r0,#4
        0x08000520:    4286        .B      CMP      r6,r0
        0x08000522:    d901        ..      BLS      0x8000528 ; hal_uart_init + 52
        0x08000524:    2001        .       MOVS     r0,#1
        0x08000526:    bd70        p.      POP      {r4-r6,pc}
        0x08000528:    6829        )h      LDR      r1,[r5,#0]
        0x0800052a:    4620         F      MOV      r0,r4
        0x0800052c:    f000f8d8    ....    BL       uart_baudrate_set ; 0x80006e0
        0x08000530:    7929        )y      LDRB     r1,[r5,#4]
        0x08000532:    4620         F      MOV      r0,r4
        0x08000534:    f000f938    ..8.    BL       uart_data_width_set ; 0x80007a8
        0x08000538:    7969        iy      LDRB     r1,[r5,#5]
        0x0800053a:    4620         F      MOV      r0,r4
        0x0800053c:    f000f940    ..@.    BL       uart_parity_set ; 0x80007c0
        0x08000540:    79a9        .y      LDRB     r1,[r5,#6]
        0x08000542:    4620         F      MOV      r0,r4
        0x08000544:    f000f952    ..R.    BL       uart_stop_bits_set ; 0x80007ec
        0x08000548:    4629        )F      MOV      r1,r5
        0x0800054a:    310b        .1      ADDS     r1,r1,#0xb
        0x0800054c:    4620         F      MOV      r0,r4
        0x0800054e:    f000fa67    ..g.    BL       uart_fifo_init ; 0x8000a20
        0x08000552:    79e9        .y      LDRB     r1,[r5,#7]
        0x08000554:    4620         F      MOV      r0,r4
        0x08000556:    f000f957    ..W.    BL       uart_set_dma_mode ; 0x8000808
        0x0800055a:    7a29        )z      LDRB     r1,[r5,#8]
        0x0800055c:    4620         F      MOV      r0,r4
        0x0800055e:    f000f841    ..A.    BL       uart_nvic_init ; 0x80005e4
        0x08000562:    4802        .H      LDR      r0,[pc,#8] ; [0x800056c] = 0x20001608
        0x08000564:    2120         !      MOVS     r1,#0x20
        0x08000566:    5501        .U      STRB     r1,[r0,r4]
        0x08000568:    2000        .       MOVS     r0,#0
        0x0800056a:    bd70        p.      POP      {r4-r6,pc}
    $d.1
    __arm_cp.0_0
        0x0800056c:    20001608    ...     DCD    536876552
    $t.2
    uart_pinmux_init
        0x08000570:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x08000572:    b082        ..      SUB      sp,sp,#8
        0x08000574:    a901        ..      ADD      r1,sp,#4
        0x08000576:    2500        .%      MOVS     r5,#0
        0x08000578:    708d        .p      STRB     r5,[r1,#2]
        0x0800057a:    2281        ."      MOVS     r2,#0x81
        0x0800057c:    0052        R.      LSLS     r2,r2,#1
        0x0800057e:    800a        ..      STRH     r2,[r1,#0]
        0x08000580:    2802        .(      CMP      r0,#2
        0x08000582:    d00c        ..      BEQ      0x800059e ; uart_pinmux_init + 46
        0x08000584:    2801        .(      CMP      r0,#1
        0x08000586:    d014        ..      BEQ      0x80005b2 ; uart_pinmux_init + 66
        0x08000588:    2800        .(      CMP      r0,#0
        0x0800058a:    d11d        ..      BNE      0x80005c8 ; uart_pinmux_init + 88
        0x0800058c:    ac01        ..      ADD      r4,sp,#4
        0x0800058e:    70a5        .p      STRB     r5,[r4,#2]
        0x08000590:    2006        .       MOVS     r0,#6
        0x08000592:    4621        !F      MOV      r1,r4
        0x08000594:    f000fe24    ..$.    BL       gpio_init ; 0x80011e0
        0x08000598:    70a5        .p      STRB     r5,[r4,#2]
        0x0800059a:    2007        .       MOVS     r0,#7
        0x0800059c:    e011        ..      B        0x80005c2 ; uart_pinmux_init + 82
        0x0800059e:    ac01        ..      ADD      r4,sp,#4
        0x080005a0:    2502        .%      MOVS     r5,#2
        0x080005a2:    70a5        .p      STRB     r5,[r4,#2]
        0x080005a4:    200f        .       MOVS     r0,#0xf
        0x080005a6:    4621        !F      MOV      r1,r4
        0x080005a8:    f000fe1a    ....    BL       gpio_init ; 0x80011e0
        0x080005ac:    70a5        .p      STRB     r5,[r4,#2]
        0x080005ae:    2010        .       MOVS     r0,#0x10
        0x080005b0:    e007        ..      B        0x80005c2 ; uart_pinmux_init + 82
        0x080005b2:    ac01        ..      ADD      r4,sp,#4
        0x080005b4:    70a5        .p      STRB     r5,[r4,#2]
        0x080005b6:    2008        .       MOVS     r0,#8
        0x080005b8:    4621        !F      MOV      r1,r4
        0x080005ba:    f000fe11    ....    BL       gpio_init ; 0x80011e0
        0x080005be:    70a5        .p      STRB     r5,[r4,#2]
        0x080005c0:    2009        .       MOVS     r0,#9
        0x080005c2:    a901        ..      ADD      r1,sp,#4
        0x080005c4:    f000fe0c    ....    BL       gpio_init ; 0x80011e0
        0x080005c8:    b002        ..      ADD      sp,sp,#8
        0x080005ca:    bdb0        ..      POP      {r4,r5,r7,pc}
    uart_clk_init
        0x080005cc:    b580        ..      PUSH     {r7,lr}
        0x080005ce:    0080        ..      LSLS     r0,r0,#2
        0x080005d0:    a101        ..      ADR      r1,{pc}+8 ; 0x80005d8
        0x080005d2:    5808        .X      LDR      r0,[r1,r0]
        0x080005d4:    4780        .G      BLX      r0
        0x080005d6:    bd80        ..      POP      {r7,pc}
    $d.3
    m_uart_enable
        0x080005d8:    08000ef9    ....    DCD    134221561
        0x080005dc:    08000f11    ....    DCD    134221585
        0x080005e0:    08000f29    )...    DCD    134221609
    $t.4
    uart_nvic_init
        0x080005e4:    b580        ..      PUSH     {r7,lr}
        0x080005e6:    a205        ..      ADR      r2,{pc}+0x16 ; 0x80005fc
        0x080005e8:    5c10        .\      LDRB     r0,[r2,r0]
        0x080005ea:    b240        @.      SXTB     r0,r0
        0x080005ec:    2900        .)      CMP      r1,#0
        0x080005ee:    d002        ..      BEQ      0x80005f6 ; uart_nvic_init + 18
        0x080005f0:    f000f86c    ..l.    BL       __NVIC_EnableIRQ ; 0x80006cc
        0x080005f4:    bd80        ..      POP      {r7,pc}
        0x080005f6:    f000f859    ..Y.    BL       __NVIC_DisableIRQ ; 0x80006ac
        0x080005fa:    bd80        ..      POP      {r7,pc}
    $d.5
    m_uart_nvic
        0x080005fc:    00070605    ....    DCD    460293
    $t.6
    hal_uart_deinit
        0x08000600:    b510        ..      PUSH     {r4,lr}
        0x08000602:    4604        .F      MOV      r4,r0
        0x08000604:    f000f806    ....    BL       uart_clk_deinit ; 0x8000614
        0x08000608:    4801        .H      LDR      r0,[pc,#4] ; [0x8000610] = 0x20001608
        0x0800060a:    2100        .!      MOVS     r1,#0
        0x0800060c:    5501        .U      STRB     r1,[r0,r4]
        0x0800060e:    bd10        ..      POP      {r4,pc}
    $d.7
    __arm_cp.4_0
        0x08000610:    20001608    ...     DCD    536876552
    $t.8
    uart_clk_deinit
        0x08000614:    b580        ..      PUSH     {r7,lr}
        0x08000616:    0080        ..      LSLS     r0,r0,#2
        0x08000618:    a101        ..      ADR      r1,{pc}+8 ; 0x8000620
        0x0800061a:    5808        .X      LDR      r0,[r1,r0]
        0x0800061c:    4780        .G      BLX      r0
        0x0800061e:    bd80        ..      POP      {r7,pc}
    $d.9
    m_uart_disable
        0x08000620:    08000f05    ....    DCD    134221573
        0x08000624:    08000f1d    ....    DCD    134221597
        0x08000628:    08000f37    7...    DCD    134221623
    $t.10
    hal_uart_state_get
        0x0800062c:    4901        .I      LDR      r1,[pc,#4] ; [0x8000634] = 0x20001608
        0x0800062e:    5c08        .\      LDRB     r0,[r1,r0]
        0x08000630:    4770        pG      BX       lr
        0x08000632:    46c0        .F      MOV      r8,r8
    $d.11
    __arm_cp.6_0
        0x08000634:    20001608    ...     DCD    536876552
    $t.12
    hal_uart_send_wait
        0x08000638:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x0800063a:    4604        .F      MOV      r4,r0
        0x0800063c:    4d07        .M      LDR      r5,[pc,#28] ; [0x800065c] = 0x20001608
        0x0800063e:    2021        !       MOVS     r0,#0x21
        0x08000640:    5528        (U      STRB     r0,[r5,r4]
        0x08000642:    4620         F      MOV      r0,r4
        0x08000644:    f000f8f4    ....    BL       uart_send_bs ; 0x8000830
        0x08000648:    2100        .!      MOVS     r1,#0
        0x0800064a:    4620         F      MOV      r0,r4
        0x0800064c:    f000f91c    ....    BL       uart_get_status ; 0x8000888
        0x08000650:    2800        .(      CMP      r0,#0
        0x08000652:    d0f9        ..      BEQ      0x8000648 ; hal_uart_send_wait + 16
        0x08000654:    2020                MOVS     r0,#0x20
        0x08000656:    5528        (U      STRB     r0,[r5,r4]
        0x08000658:    2000        .       MOVS     r0,#0
        0x0800065a:    bdb0        ..      POP      {r4,r5,r7,pc}
    $d.13
    __arm_cp.7_0
        0x0800065c:    20001608    ...     DCD    536876552
    $t.14
    hal_uart_recv_wait
        0x08000660:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08000662:    b081        ..      SUB      sp,sp,#4
        0x08000664:    2802        .(      CMP      r0,#2
        0x08000666:    d902        ..      BLS      0x800066e ; hal_uart_recv_wait + 14
        0x08000668:    2002        .       MOVS     r0,#2
        0x0800066a:    b001        ..      ADD      sp,sp,#4
        0x0800066c:    bdf0        ..      POP      {r4-r7,pc}
        0x0800066e:    4615        .F      MOV      r5,r2
        0x08000670:    460e        .F      MOV      r6,r1
        0x08000672:    4604        .F      MOV      r4,r0
        0x08000674:    f7ffffda    ....    BL       hal_uart_state_get ; 0x800062c
        0x08000678:    2820         (      CMP      r0,#0x20
        0x0800067a:    d111        ..      BNE      0x80006a0 ; hal_uart_recv_wait + 64
        0x0800067c:    4f0a        .O      LDR      r7,[pc,#40] ; [0x80006a8] = 0x20001608
        0x0800067e:    2022        "       MOVS     r0,#0x22
        0x08000680:    5538        8U      STRB     r0,[r7,r4]
        0x08000682:    2d00        .-      CMP      r5,#0
        0x08000684:    d007        ..      BEQ      0x8000696 ; hal_uart_recv_wait + 54
        0x08000686:    4620         F      MOV      r0,r4
        0x08000688:    f000f8f2    ....    BL       uart_recv_byte ; 0x8000870
        0x0800068c:    7030        0p      STRB     r0,[r6,#0]
        0x0800068e:    1e6d        m.      SUBS     r5,r5,#1
        0x08000690:    1c76        v.      ADDS     r6,r6,#1
        0x08000692:    2d00        .-      CMP      r5,#0
        0x08000694:    d1f7        ..      BNE      0x8000686 ; hal_uart_recv_wait + 38
        0x08000696:    2020                MOVS     r0,#0x20
        0x08000698:    5538        8U      STRB     r0,[r7,r4]
        0x0800069a:    2000        .       MOVS     r0,#0
        0x0800069c:    b001        ..      ADD      sp,sp,#4
        0x0800069e:    bdf0        ..      POP      {r4-r7,pc}
        0x080006a0:    200a        .       MOVS     r0,#0xa
        0x080006a2:    b001        ..      ADD      sp,sp,#4
        0x080006a4:    bdf0        ..      POP      {r4-r7,pc}
        0x080006a6:    46c0        .F      MOV      r8,r8
    $d.15
    __arm_cp.8_0
        0x080006a8:    20001608    ...     DCD    536876552
    $t.16
    __NVIC_DisableIRQ
        0x080006ac:    2800        .(      CMP      r0,#0
        0x080006ae:    d409        ..      BMI      0x80006c4 ; __NVIC_DisableIRQ + 24
        0x080006b0:    211f        .!      MOVS     r1,#0x1f
        0x080006b2:    4008        .@      ANDS     r0,r0,r1
        0x080006b4:    2101        .!      MOVS     r1,#1
        0x080006b6:    4081        .@      LSLS     r1,r1,r0
        0x080006b8:    4803        .H      LDR      r0,[pc,#12] ; [0x80006c8] = 0xe000e180
        0x080006ba:    6001        .`      STR      r1,[r0,#0]
        0x080006bc:    f3bf8f4f    ..O.    DSB      
        0x080006c0:    f3bf8f6f    ..o.    ISB      
        0x080006c4:    4770        pG      BX       lr
        0x080006c6:    46c0        .F      MOV      r8,r8
    $d.17
    __arm_cp.9_0
        0x080006c8:    e000e180    ....    DCD    3758154112
    $t.18
    __NVIC_EnableIRQ
        0x080006cc:    2800        .(      CMP      r0,#0
        0x080006ce:    d405        ..      BMI      0x80006dc ; __NVIC_EnableIRQ + 16
        0x080006d0:    211f        .!      MOVS     r1,#0x1f
        0x080006d2:    4008        .@      ANDS     r0,r0,r1
        0x080006d4:    2101        .!      MOVS     r1,#1
        0x080006d6:    4081        .@      LSLS     r1,r1,r0
        0x080006d8:    4832        2H      LDR      r0,[pc,#200] ; [0x80007a4] = 0xe000e100
        0x080006da:    6001        .`      STR      r1,[r0,#0]
        0x080006dc:    4770        pG      BX       lr
        0x080006de:    46c0        .F      MOV      r8,r8
    uart_baudrate_set
        0x080006e0:    b5f0        ..      PUSH     {r4-r7,lr}
        0x080006e2:    b081        ..      SUB      sp,sp,#4
        0x080006e4:    460d        .F      MOV      r5,r1
        0x080006e6:    4604        .F      MOV      r4,r0
        0x080006e8:    f000fad4    ....    BL       clk_mcu_get ; 0x8000c94
        0x080006ec:    0906        ..      LSRS     r6,r0,#4
        0x080006ee:    4630        0F      MOV      r0,r6
        0x080006f0:    4629        )F      MOV      r1,r5
        0x080006f2:    f000fe89    ....    BL       __aeabi_uidiv ; 0x8001408
        0x080006f6:    4607        .F      MOV      r7,r0
        0x080006f8:    4628        (F      MOV      r0,r5
        0x080006fa:    4378        xC      MULS     r0,r7,r0
        0x080006fc:    1a30        0.      SUBS     r0,r6,r0
        0x080006fe:    0180        ..      LSLS     r0,r0,#6
        0x08000700:    4629        )F      MOV      r1,r5
        0x08000702:    f000fe81    ....    BL       __aeabi_uidiv ; 0x8001408
        0x08000706:    4602        .F      MOV      r2,r0
        0x08000708:    4620         F      MOV      r0,r4
        0x0800070a:    4639        9F      MOV      r1,r7
        0x0800070c:    f000f802    ....    BL       uart_bauddiv_set ; 0x8000714
        0x08000710:    b001        ..      ADD      sp,sp,#4
        0x08000712:    bdf0        ..      POP      {r4-r7,pc}
    uart_bauddiv_set
        0x08000714:    b510        ..      PUSH     {r4,lr}
        0x08000716:    0080        ..      LSLS     r0,r0,#2
        0x08000718:    4b07        .K      LDR      r3,[pc,#28] ; [0x8000738] = 0x8001a38
        0x0800071a:    5818        .X      LDR      r0,[r3,r0]
        0x0800071c:    68c3        .h      LDR      r3,[r0,#0xc]
        0x0800071e:    2480        .$      MOVS     r4,#0x80
        0x08000720:    4323        #C      ORRS     r3,r3,r4
        0x08000722:    60c3        .`      STR      r3,[r0,#0xc]
        0x08000724:    b2cb        ..      UXTB     r3,r1
        0x08000726:    6003        .`      STR      r3,[r0,#0]
        0x08000728:    0a09        ..      LSRS     r1,r1,#8
        0x0800072a:    6041        A`      STR      r1,[r0,#4]
        0x0800072c:    21c0        .!      MOVS     r1,#0xc0
        0x0800072e:    5042        BP      STR      r2,[r0,r1]
        0x08000730:    68c1        .h      LDR      r1,[r0,#0xc]
        0x08000732:    43a1        .C      BICS     r1,r1,r4
        0x08000734:    60c1        .`      STR      r1,[r0,#0xc]
        0x08000736:    bd10        ..      POP      {r4,pc}
    $d.1
    __arm_cp.1_0
        0x08000738:    08001a38    8...    DCD    134224440
    $t.2
    uart_baudrate_reset
        0x0800073c:    b5f0        ..      PUSH     {r4-r7,lr}
        0x0800073e:    b081        ..      SUB      sp,sp,#4
        0x08000740:    460c        .F      MOV      r4,r1
        0x08000742:    4605        .F      MOV      r5,r0
        0x08000744:    0080        ..      LSLS     r0,r0,#2
        0x08000746:    490c        .I      LDR      r1,[pc,#48] ; [0x8000778] = 0x8001a38
        0x08000748:    580e        .X      LDR      r6,[r1,r0]
        0x0800074a:    6ff0        .o      LDR      r0,[r6,#0x7c]
        0x0800074c:    0740        @.      LSLS     r0,r0,#29
        0x0800074e:    d5fc        ..      BPL      0x800074a ; uart_baudrate_reset + 14
        0x08000750:    6ff0        .o      LDR      r0,[r6,#0x7c]
        0x08000752:    07c0        ..      LSLS     r0,r0,#31
        0x08000754:    d1fc        ..      BNE      0x8000750 ; uart_baudrate_reset + 20
        0x08000756:    f000f811    ....    BL       __NVIC_DisableIRQ ; 0x800077c
        0x0800075a:    f000f819    ....    BL       __NVIC_ClearPendingIRQ ; 0x8000790
        0x0800075e:    6877        wh      LDR      r7,[r6,#4]
        0x08000760:    2000        .       MOVS     r0,#0
        0x08000762:    6070        p`      STR      r0,[r6,#4]
        0x08000764:    f000f81a    ....    BL       __NVIC_EnableIRQ ; 0x800079c
        0x08000768:    4628        (F      MOV      r0,r5
        0x0800076a:    4621        !F      MOV      r1,r4
        0x0800076c:    f7ffffb8    ....    BL       uart_baudrate_set ; 0x80006e0
        0x08000770:    6077        w`      STR      r7,[r6,#4]
        0x08000772:    b001        ..      ADD      sp,sp,#4
        0x08000774:    bdf0        ..      POP      {r4-r7,pc}
        0x08000776:    46c0        .F      MOV      r8,r8
    $d.3
    __arm_cp.2_0
        0x08000778:    08001a38    8...    DCD    134224440
    $t.4
    __NVIC_DisableIRQ
        0x0800077c:    4803        .H      LDR      r0,[pc,#12] ; [0x800078c] = 0xe000e180
        0x0800077e:    2120         !      MOVS     r1,#0x20
        0x08000780:    6001        .`      STR      r1,[r0,#0]
        0x08000782:    f3bf8f4f    ..O.    DSB      
        0x08000786:    f3bf8f6f    ..o.    ISB      
        0x0800078a:    4770        pG      BX       lr
    $d.5
    __arm_cp.3_0
        0x0800078c:    e000e180    ....    DCD    3758154112
    $t.6
    __NVIC_ClearPendingIRQ
        0x08000790:    4801        .H      LDR      r0,[pc,#4] ; [0x8000798] = 0xe000e280
        0x08000792:    2120         !      MOVS     r1,#0x20
        0x08000794:    6001        .`      STR      r1,[r0,#0]
        0x08000796:    4770        pG      BX       lr
    $d.7
    __arm_cp.4_0
        0x08000798:    e000e280    ....    DCD    3758154368
    $t.8
    __NVIC_EnableIRQ
        0x0800079c:    4801        .H      LDR      r0,[pc,#4] ; [0x80007a4] = 0xe000e100
        0x0800079e:    2120         !      MOVS     r1,#0x20
        0x080007a0:    6001        .`      STR      r1,[r0,#0]
        0x080007a2:    4770        pG      BX       lr
    $d.9
    __arm_cp.5_0
        0x080007a4:    e000e100    ....    DCD    3758153984
    $t.10
    uart_data_width_set
        0x080007a8:    2203        ."      MOVS     r2,#3
        0x080007aa:    4011        .@      ANDS     r1,r1,r2
        0x080007ac:    0080        ..      LSLS     r0,r0,#2
        0x080007ae:    4b03        .K      LDR      r3,[pc,#12] ; [0x80007bc] = 0x8001a38
        0x080007b0:    5818        .X      LDR      r0,[r3,r0]
        0x080007b2:    68c3        .h      LDR      r3,[r0,#0xc]
        0x080007b4:    4393        .C      BICS     r3,r3,r2
        0x080007b6:    1859        Y.      ADDS     r1,r3,r1
        0x080007b8:    60c1        .`      STR      r1,[r0,#0xc]
        0x080007ba:    4770        pG      BX       lr
    $d.11
    __arm_cp.6_0
        0x080007bc:    08001a38    8...    DCD    134224440
    $t.12
    uart_parity_set
        0x080007c0:    0080        ..      LSLS     r0,r0,#2
        0x080007c2:    4a09        .J      LDR      r2,[pc,#36] ; [0x80007e8] = 0x8001a38
        0x080007c4:    5810        .X      LDR      r0,[r2,r0]
        0x080007c6:    68c2        .h      LDR      r2,[r0,#0xc]
        0x080007c8:    2900        .)      CMP      r1,#0
        0x080007ca:    d003        ..      BEQ      0x80007d4 ; uart_parity_set + 20
        0x080007cc:    2902        .)      CMP      r1,#2
        0x080007ce:    d107        ..      BNE      0x80007e0 ; uart_parity_set + 32
        0x080007d0:    2108        .!      MOVS     r1,#8
        0x080007d2:    e002        ..      B        0x80007da ; uart_parity_set + 26
        0x080007d4:    2108        .!      MOVS     r1,#8
        0x080007d6:    430a        .C      ORRS     r2,r2,r1
        0x080007d8:    2110        .!      MOVS     r1,#0x10
        0x080007da:    438a        .C      BICS     r2,r2,r1
        0x080007dc:    60c2        .`      STR      r2,[r0,#0xc]
        0x080007de:    4770        pG      BX       lr
        0x080007e0:    2118        .!      MOVS     r1,#0x18
        0x080007e2:    430a        .C      ORRS     r2,r2,r1
        0x080007e4:    60c2        .`      STR      r2,[r0,#0xc]
        0x080007e6:    4770        pG      BX       lr
    $d.13
    __arm_cp.7_0
        0x080007e8:    08001a38    8...    DCD    134224440
    $t.14
    uart_stop_bits_set
        0x080007ec:    1e4a        J.      SUBS     r2,r1,#1
        0x080007ee:    4191        .A      SBCS     r1,r1,r2
        0x080007f0:    0089        ..      LSLS     r1,r1,#2
        0x080007f2:    0080        ..      LSLS     r0,r0,#2
        0x080007f4:    4a03        .J      LDR      r2,[pc,#12] ; [0x8000804] = 0x8001a38
        0x080007f6:    5810        .X      LDR      r0,[r2,r0]
        0x080007f8:    68c2        .h      LDR      r2,[r0,#0xc]
        0x080007fa:    2304        .#      MOVS     r3,#4
        0x080007fc:    439a        .C      BICS     r2,r2,r3
        0x080007fe:    1851        Q.      ADDS     r1,r2,r1
        0x08000800:    60c1        .`      STR      r1,[r0,#0xc]
        0x08000802:    4770        pG      BX       lr
    $d.15
    __arm_cp.8_0
        0x08000804:    08001a38    8...    DCD    134224440
    $t.16
    uart_set_dma_mode
        0x08000808:    0080        ..      LSLS     r0,r0,#2
        0x0800080a:    4a02        .J      LDR      r2,[pc,#8] ; [0x8000814] = 0x8001a38
        0x0800080c:    5810        .X      LDR      r0,[r2,r0]
        0x0800080e:    2294        ."      MOVS     r2,#0x94
        0x08000810:    5081        .P      STR      r1,[r0,r2]
        0x08000812:    4770        pG      BX       lr
    $d.17
    __arm_cp.9_0
        0x08000814:    08001a38    8...    DCD    134224440
    $t.18
    uart_send_byte
        0x08000818:    0080        ..      LSLS     r0,r0,#2
        0x0800081a:    4a04        .J      LDR      r2,[pc,#16] ; [0x800082c] = 0x8001a38
        0x0800081c:    5810        .X      LDR      r0,[r2,r0]
        0x0800081e:    6fc2        .o      LDR      r2,[r0,#0x7c]
        0x08000820:    0792        ..      LSLS     r2,r2,#30
        0x08000822:    d5fc        ..      BPL      0x800081e ; uart_send_byte + 6
        0x08000824:    6001        .`      STR      r1,[r0,#0]
        0x08000826:    4608        .F      MOV      r0,r1
        0x08000828:    4770        pG      BX       lr
        0x0800082a:    46c0        .F      MOV      r8,r8
    $d.19
    __arm_cp.10_0
        0x0800082c:    08001a38    8...    DCD    134224440
    $t.20
    uart_send_bs
        0x08000830:    b570        p.      PUSH     {r4-r6,lr}
        0x08000832:    2a00        .*      CMP      r2,#0
        0x08000834:    d00a        ..      BEQ      0x800084c ; uart_send_bs + 28
        0x08000836:    4614        .F      MOV      r4,r2
        0x08000838:    460d        .F      MOV      r5,r1
        0x0800083a:    4606        .F      MOV      r6,r0
        0x0800083c:    7829        )x      LDRB     r1,[r5,#0]
        0x0800083e:    4630        0F      MOV      r0,r6
        0x08000840:    f7ffffea    ....    BL       uart_send_byte ; 0x8000818
        0x08000844:    1e64        d.      SUBS     r4,r4,#1
        0x08000846:    1c6d        m.      ADDS     r5,r5,#1
        0x08000848:    2c00        .,      CMP      r4,#0
        0x0800084a:    d1f7        ..      BNE      0x800083c ; uart_send_bs + 12
        0x0800084c:    bd70        p.      POP      {r4-r6,pc}
    uart_send_str
        0x0800084e:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x08000850:    4604        .F      MOV      r4,r0
        0x08000852:    7808        .x      LDRB     r0,[r1,#0]
        0x08000854:    2800        .(      CMP      r0,#0
        0x08000856:    d009        ..      BEQ      0x800086c ; uart_send_str + 30
        0x08000858:    1c4d        M.      ADDS     r5,r1,#1
        0x0800085a:    b2c1        ..      UXTB     r1,r0
        0x0800085c:    4620         F      MOV      r0,r4
        0x0800085e:    f7ffffdb    ....    BL       uart_send_byte ; 0x8000818
        0x08000862:    1c69        i.      ADDS     r1,r5,#1
        0x08000864:    7828        (x      LDRB     r0,[r5,#0]
        0x08000866:    2800        .(      CMP      r0,#0
        0x08000868:    460d        .F      MOV      r5,r1
        0x0800086a:    d1f6        ..      BNE      0x800085a ; uart_send_str + 12
        0x0800086c:    bdb0        ..      POP      {r4,r5,r7,pc}
        0x0800086e:    46c0        .F      MOV      r8,r8
    uart_recv_byte
        0x08000870:    0080        ..      LSLS     r0,r0,#2
        0x08000872:    4904        .I      LDR      r1,[pc,#16] ; [0x8000884] = 0x8001a38
        0x08000874:    5808        .X      LDR      r0,[r1,r0]
        0x08000876:    6fc1        .o      LDR      r1,[r0,#0x7c]
        0x08000878:    0709        ..      LSLS     r1,r1,#28
        0x0800087a:    d5fc        ..      BPL      0x8000876 ; uart_recv_byte + 6
        0x0800087c:    6800        .h      LDR      r0,[r0,#0]
        0x0800087e:    b2c0        ..      UXTB     r0,r0
        0x08000880:    4770        pG      BX       lr
        0x08000882:    46c0        .F      MOV      r8,r8
    $d.21
    __arm_cp.13_0
        0x08000884:    08001a38    8...    DCD    134224440
    $t.22
    uart_get_status
        0x08000888:    2905        .)      CMP      r1,#5
        0x0800088a:    d816        ..      BHI      0x80008ba ; uart_get_status + 50
        0x0800088c:    0089        ..      LSLS     r1,r1,#2
        0x0800088e:    a201        ..      ADR      r2,{pc}+6 ; 0x8000894
        0x08000890:    5851        QX      LDR      r1,[r2,r1]
        0x08000892:    468f        .F      MOV      pc,r1
    $d.23
        0x08000894:    080008ad    ....    DCD    134219949
        0x08000898:    080008bf    ....    DCD    134219967
        0x0800089c:    080008c9    ....    DCD    134219977
        0x080008a0:    080008d7    ....    DCD    134219991
        0x080008a4:    080008e7    ....    DCD    134220007
        0x080008a8:    080008f5    ....    DCD    134220021
    $t.24
        0x080008ac:    0080        ..      LSLS     r0,r0,#2
        0x080008ae:    4915        .I      LDR      r1,[pc,#84] ; [0x8000904] = 0x8001a38
        0x080008b0:    5808        .X      LDR      r0,[r1,r0]
        0x080008b2:    6940        @i      LDR      r0,[r0,#0x14]
        0x080008b4:    0640        @.      LSLS     r0,r0,#25
        0x080008b6:    0fc0        ..      LSRS     r0,r0,#31
        0x080008b8:    4770        pG      BX       lr
        0x080008ba:    2000        .       MOVS     r0,#0
        0x080008bc:    4770        pG      BX       lr
        0x080008be:    0080        ..      LSLS     r0,r0,#2
        0x080008c0:    4910        .I      LDR      r1,[pc,#64] ; [0x8000904] = 0x8001a38
        0x080008c2:    5808        .X      LDR      r0,[r1,r0]
        0x080008c4:    6941        Ai      LDR      r1,[r0,#0x14]
        0x080008c6:    e00b        ..      B        0x80008e0 ; uart_get_status + 88
        0x080008c8:    0080        ..      LSLS     r0,r0,#2
        0x080008ca:    490e        .I      LDR      r1,[pc,#56] ; [0x8000904] = 0x8001a38
        0x080008cc:    5808        .X      LDR      r0,[r1,r0]
        0x080008ce:    6940        @i      LDR      r0,[r0,#0x14]
        0x080008d0:    0780        ..      LSLS     r0,r0,#30
        0x080008d2:    0fc0        ..      LSRS     r0,r0,#31
        0x080008d4:    4770        pG      BX       lr
        0x080008d6:    0080        ..      LSLS     r0,r0,#2
        0x080008d8:    490a        .I      LDR      r1,[pc,#40] ; [0x8000904] = 0x8001a38
        0x080008da:    5808        .X      LDR      r0,[r1,r0]
        0x080008dc:    6fc0        .o      LDR      r0,[r0,#0x7c]
        0x080008de:    0841        A.      LSRS     r1,r0,#1
        0x080008e0:    2001        .       MOVS     r0,#1
        0x080008e2:    4388        .C      BICS     r0,r0,r1
        0x080008e4:    4770        pG      BX       lr
        0x080008e6:    0080        ..      LSLS     r0,r0,#2
        0x080008e8:    4906        .I      LDR      r1,[pc,#24] ; [0x8000904] = 0x8001a38
        0x080008ea:    5808        .X      LDR      r0,[r1,r0]
        0x080008ec:    6fc0        .o      LDR      r0,[r0,#0x7c]
        0x080008ee:    06c0        ..      LSLS     r0,r0,#27
        0x080008f0:    0fc0        ..      LSRS     r0,r0,#31
        0x080008f2:    4770        pG      BX       lr
        0x080008f4:    0080        ..      LSLS     r0,r0,#2
        0x080008f6:    4903        .I      LDR      r1,[pc,#12] ; [0x8000904] = 0x8001a38
        0x080008f8:    5808        .X      LDR      r0,[r1,r0]
        0x080008fa:    6fc1        .o      LDR      r1,[r0,#0x7c]
        0x080008fc:    2001        .       MOVS     r0,#1
        0x080008fe:    4008        .@      ANDS     r0,r0,r1
        0x08000900:    4770        pG      BX       lr
        0x08000902:    46c0        .F      MOV      r8,r8
    $d.25
    __arm_cp.14_0
        0x08000904:    08001a38    8...    DCD    134224440
    $t.26
    uart_set_hdl
        0x08000908:    2318        .#      MOVS     r3,#0x18
        0x0800090a:    4343        CC      MULS     r3,r0,r3
        0x0800090c:    4802        .H      LDR      r0,[pc,#8] ; [0x8000918] = 0x200015c0
        0x0800090e:    18c0        ..      ADDS     r0,r0,r3
        0x08000910:    0089        ..      LSLS     r1,r1,#2
        0x08000912:    5042        BP      STR      r2,[r0,r1]
        0x08000914:    4770        pG      BX       lr
        0x08000916:    46c0        .F      MOV      r8,r8
    $d.27
    __arm_cp.15_0
        0x08000918:    200015c0    ...     DCD    536876480
    $t.28
    uart_irq_enable
        0x0800091c:    2904        .)      CMP      r1,#4
        0x0800091e:    d809        ..      BHI      0x8000934 ; uart_irq_enable + 24
        0x08000920:    b249        I.      SXTB     r1,r1
        0x08000922:    0089        ..      LSLS     r1,r1,#2
        0x08000924:    a204        ..      ADR      r2,{pc}+0x14 ; 0x8000938
        0x08000926:    5851        QX      LDR      r1,[r2,r1]
        0x08000928:    0080        ..      LSLS     r0,r0,#2
        0x0800092a:    4a08        .J      LDR      r2,[pc,#32] ; [0x800094c] = 0x8001a38
        0x0800092c:    5810        .X      LDR      r0,[r2,r0]
        0x0800092e:    6842        Bh      LDR      r2,[r0,#4]
        0x08000930:    430a        .C      ORRS     r2,r2,r1
        0x08000932:    6042        B`      STR      r2,[r0,#4]
        0x08000934:    4770        pG      BX       lr
        0x08000936:    46c0        .F      MOV      r8,r8
    $d.29
        0x08000938:    00000002    ....    DCD    2
        0x0800093c:    00000001    ....    DCD    1
        0x08000940:    00000001    ....    DCD    1
        0x08000944:    00000004    ....    DCD    4
        0x08000948:    00000008    ....    DCD    8
    __arm_cp.16_1
        0x0800094c:    08001a38    8...    DCD    134224440
    $t.30
    uart_irq_disable
        0x08000950:    2904        .)      CMP      r1,#4
        0x08000952:    d809        ..      BHI      0x8000968 ; uart_irq_disable + 24
        0x08000954:    b249        I.      SXTB     r1,r1
        0x08000956:    0089        ..      LSLS     r1,r1,#2
        0x08000958:    a204        ..      ADR      r2,{pc}+0x14 ; 0x800096c
        0x0800095a:    5851        QX      LDR      r1,[r2,r1]
        0x0800095c:    0080        ..      LSLS     r0,r0,#2
        0x0800095e:    4a08        .J      LDR      r2,[pc,#32] ; [0x8000980] = 0x8001a38
        0x08000960:    5810        .X      LDR      r0,[r2,r0]
        0x08000962:    6842        Bh      LDR      r2,[r0,#4]
        0x08000964:    400a        .@      ANDS     r2,r2,r1
        0x08000966:    6042        B`      STR      r2,[r0,#4]
        0x08000968:    4770        pG      BX       lr
        0x0800096a:    46c0        .F      MOV      r8,r8
    $d.31
        0x0800096c:    fffffffd    ....    DCD    4294967293
        0x08000970:    fffffffe    ....    DCD    4294967294
        0x08000974:    fffffffe    ....    DCD    4294967294
        0x08000978:    fffffffb    ....    DCD    4294967291
        0x0800097c:    fffffff7    ....    DCD    4294967287
    __arm_cp.17_1
        0x08000980:    08001a38    8...    DCD    134224440
    $t.32
    uart_isr
        0x08000984:    b510        ..      PUSH     {r4,lr}
        0x08000986:    b082        ..      SUB      sp,sp,#8
        0x08000988:    0081        ..      LSLS     r1,r0,#2
        0x0800098a:    4a23        #J      LDR      r2,[pc,#140] ; [0x8000a18] = 0x8001a38
        0x0800098c:    5852        RX      LDR      r2,[r2,r1]
        0x0800098e:    6894        .h      LDR      r4,[r2,#8]
        0x08000990:    2100        .!      MOVS     r1,#0
        0x08000992:    9101        ..      STR      r1,[sp,#4]
        0x08000994:    230f        .#      MOVS     r3,#0xf
        0x08000996:    4023        #@      ANDS     r3,r3,r4
        0x08000998:    2b0c        .+      CMP      r3,#0xc
        0x0800099a:    d830        0.      BHI      0x80009fe ; uart_isr + 122
        0x0800099c:    447b        {D      ADD      r3,r3,pc
        0x0800099e:    791b        .y      LDRB     r3,[r3,#4]
        0x080009a0:    005b        [.      LSLS     r3,r3,#1
        0x080009a2:    449f        .D      ADD      pc,pc,r3
    $d.33
        0x080009a4:    2c0e2c06    .,.,    DCD    739126278
        0x080009a8:    251d2c15    .,.%    DCD    622668821
        0x080009ac:    2c2c2c2c    ,,,,    DCD    741092396
        0x080009b0:    0031        1.      DCW    49
    $t.34
        0x080009b2:    2118        .!      MOVS     r1,#0x18
        0x080009b4:    4341        AC      MULS     r1,r0,r1
        0x080009b6:    4819        .H      LDR      r0,[pc,#100] ; [0x8000a1c] = 0x200015c0
        0x080009b8:    1840        @.      ADDS     r0,r0,r1
        0x080009ba:    6901        .i      LDR      r1,[r0,#0x10]
        0x080009bc:    2900        .)      CMP      r1,#0
        0x080009be:    d120         .      BNE      0x8000a02 ; uart_isr + 126
        0x080009c0:    e020         .      B        0x8000a04 ; uart_isr + 128
        0x080009c2:    2118        .!      MOVS     r1,#0x18
        0x080009c4:    4341        AC      MULS     r1,r0,r1
        0x080009c6:    4815        .H      LDR      r0,[pc,#84] ; [0x8000a1c] = 0x200015c0
        0x080009c8:    5841        AX      LDR      r1,[r0,r1]
        0x080009ca:    2900        .)      CMP      r1,#0
        0x080009cc:    d119        ..      BNE      0x8000a02 ; uart_isr + 126
        0x080009ce:    e019        ..      B        0x8000a04 ; uart_isr + 128
        0x080009d0:    2118        .!      MOVS     r1,#0x18
        0x080009d2:    4341        AC      MULS     r1,r0,r1
        0x080009d4:    4811        .H      LDR      r0,[pc,#68] ; [0x8000a1c] = 0x200015c0
        0x080009d6:    1840        @.      ADDS     r0,r0,r1
        0x080009d8:    6841        Ah      LDR      r1,[r0,#4]
        0x080009da:    2900        .)      CMP      r1,#0
        0x080009dc:    d111        ..      BNE      0x8000a02 ; uart_isr + 126
        0x080009de:    e011        ..      B        0x8000a04 ; uart_isr + 128
        0x080009e0:    2118        .!      MOVS     r1,#0x18
        0x080009e2:    4341        AC      MULS     r1,r0,r1
        0x080009e4:    480d        .H      LDR      r0,[pc,#52] ; [0x8000a1c] = 0x200015c0
        0x080009e6:    1840        @.      ADDS     r0,r0,r1
        0x080009e8:    68c1        .h      LDR      r1,[r0,#0xc]
        0x080009ea:    2900        .)      CMP      r1,#0
        0x080009ec:    d109        ..      BNE      0x8000a02 ; uart_isr + 126
        0x080009ee:    e009        ..      B        0x8000a04 ; uart_isr + 128
        0x080009f0:    6fd1        .o      LDR      r1,[r2,#0x7c]
        0x080009f2:    9101        ..      STR      r1,[sp,#4]
        0x080009f4:    2118        .!      MOVS     r1,#0x18
        0x080009f6:    4341        AC      MULS     r1,r0,r1
        0x080009f8:    4808        .H      LDR      r0,[pc,#32] ; [0x8000a1c] = 0x200015c0
        0x080009fa:    1840        @.      ADDS     r0,r0,r1
        0x080009fc:    6941        Ai      LDR      r1,[r0,#0x14]
        0x080009fe:    2900        .)      CMP      r1,#0
        0x08000a00:    d000        ..      BEQ      0x8000a04 ; uart_isr + 128
        0x08000a02:    4788        .G      BLX      r1
        0x08000a04:    b002        ..      ADD      sp,sp,#8
        0x08000a06:    bd10        ..      POP      {r4,pc}
        0x08000a08:    2118        .!      MOVS     r1,#0x18
        0x08000a0a:    4341        AC      MULS     r1,r0,r1
        0x08000a0c:    4803        .H      LDR      r0,[pc,#12] ; [0x8000a1c] = 0x200015c0
        0x08000a0e:    1840        @.      ADDS     r0,r0,r1
        0x08000a10:    6881        .h      LDR      r1,[r0,#8]
        0x08000a12:    2900        .)      CMP      r1,#0
        0x08000a14:    d1f5        ..      BNE      0x8000a02 ; uart_isr + 126
        0x08000a16:    e7f5        ..      B        0x8000a04 ; uart_isr + 128
    $d.35
    __arm_cp.18_0
        0x08000a18:    08001a38    8...    DCD    134224440
    __arm_cp.18_1
        0x08000a1c:    200015c0    ...     DCD    536876480
    $t.36
    uart_fifo_init
        0x08000a20:    7809        .x      LDRB     r1,[r1,#0]
        0x08000a22:    2201        ."      MOVS     r2,#1
        0x08000a24:    400a        .@      ANDS     r2,r2,r1
        0x08000a26:    00c9        ..      LSLS     r1,r1,#3
        0x08000a28:    2330        0#      MOVS     r3,#0x30
        0x08000a2a:    400b        .@      ANDS     r3,r3,r1
        0x08000a2c:    189a        ..      ADDS     r2,r3,r2
        0x08000a2e:    23c0        .#      MOVS     r3,#0xc0
        0x08000a30:    400b        .@      ANDS     r3,r3,r1
        0x08000a32:    18d1        ..      ADDS     r1,r2,r3
        0x08000a34:    0080        ..      LSLS     r0,r0,#2
        0x08000a36:    4a02        .J      LDR      r2,[pc,#8] ; [0x8000a40] = 0x8001a38
        0x08000a38:    5810        .X      LDR      r0,[r2,r0]
        0x08000a3a:    6081        .`      STR      r1,[r0,#8]
        0x08000a3c:    4770        pG      BX       lr
        0x08000a3e:    46c0        .F      MOV      r8,r8
    $d.37
    __arm_cp.19_0
        0x08000a40:    08001a38    8...    DCD    134224440
    $t.38
    uart_tx_fifo_clr
        0x08000a44:    0080        ..      LSLS     r0,r0,#2
        0x08000a46:    4904        .I      LDR      r1,[pc,#16] ; [0x8000a58] = 0x8001a38
        0x08000a48:    5808        .X      LDR      r0,[r1,r0]
        0x08000a4a:    2188        .!      MOVS     r1,#0x88
        0x08000a4c:    5842        BX      LDR      r2,[r0,r1]
        0x08000a4e:    2304        .#      MOVS     r3,#4
        0x08000a50:    4313        .C      ORRS     r3,r3,r2
        0x08000a52:    5043        CP      STR      r3,[r0,r1]
        0x08000a54:    4770        pG      BX       lr
        0x08000a56:    46c0        .F      MOV      r8,r8
    $d.39
    __arm_cp.20_0
        0x08000a58:    08001a38    8...    DCD    134224440
    $t.40
    uart_rx_fifo_clr
        0x08000a5c:    0080        ..      LSLS     r0,r0,#2
        0x08000a5e:    4904        .I      LDR      r1,[pc,#16] ; [0x8000a70] = 0x8001a38
        0x08000a60:    5808        .X      LDR      r0,[r1,r0]
        0x08000a62:    2188        .!      MOVS     r1,#0x88
        0x08000a64:    5842        BX      LDR      r2,[r0,r1]
        0x08000a66:    2302        .#      MOVS     r3,#2
        0x08000a68:    4313        .C      ORRS     r3,r3,r2
        0x08000a6a:    5043        CP      STR      r3,[r0,r1]
        0x08000a6c:    4770        pG      BX       lr
        0x08000a6e:    46c0        .F      MOV      r8,r8
    $d.41
    __arm_cp.21_0
        0x08000a70:    08001a38    8...    DCD    134224440
    $t.42
    uart_get_dr_addr
        0x08000a74:    0080        ..      LSLS     r0,r0,#2
        0x08000a76:    4901        .I      LDR      r1,[pc,#4] ; [0x8000a7c] = 0x8001a38
        0x08000a78:    5808        .X      LDR      r0,[r1,r0]
        0x08000a7a:    4770        pG      BX       lr
    $d.43
    __arm_cp.22_0
        0x08000a7c:    08001a38    8...    DCD    134224440
    $t.0
    clock_init
        0x08000a80:    b580        ..      PUSH     {r7,lr}
        0x08000a82:    f000fd4f    ..O.    BL       efuse_read_xtal_freq ; 0x8001524
        0x08000a86:    1e41        A.      SUBS     r1,r0,#1
        0x08000a88:    4188        .A      SBCS     r0,r0,r1
        0x08000a8a:    4904        .I      LDR      r1,[pc,#16] ; [0x8000a9c] = 0x2000160b
        0x08000a8c:    7008        .p      STRB     r0,[r1,#0]
        0x08000a8e:    0080        ..      LSLS     r0,r0,#2
        0x08000a90:    4903        .I      LDR      r1,[pc,#12] ; [0x8000aa0] = 0x8001a30
        0x08000a92:    5808        .X      LDR      r0,[r1,r0]
        0x08000a94:    4903        .I      LDR      r1,[pc,#12] ; [0x8000aa4] = 0x2000157c
        0x08000a96:    6008        .`      STR      r0,[r1,#0]
        0x08000a98:    bd80        ..      POP      {r7,pc}
        0x08000a9a:    46c0        .F      MOV      r8,r8
    $d.1
    __arm_cp.0_0
        0x08000a9c:    2000160b    ...     DCD    536876555
    __arm_cp.0_1
        0x08000aa0:    08001a30    0...    DCD    134224432
    __arm_cp.0_2
        0x08000aa4:    2000157c    |..     DCD    536876412
    $t.2
    clock_deinit
        0x08000aa8:    b580        ..      PUSH     {r7,lr}
        0x08000aaa:    f000f86b    ..k.    BL       xtal_freq_get ; 0x8000b84
        0x08000aae:    4601        .F      MOV      r1,r0
        0x08000ab0:    2001        .       MOVS     r0,#1
        0x08000ab2:    f000f801    ....    BL       clk_mcu_set ; 0x8000ab8
        0x08000ab6:    bd80        ..      POP      {r7,pc}
    clk_mcu_set
        0x08000ab8:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08000aba:    b081        ..      SUB      sp,sp,#4
        0x08000abc:    2800        .(      CMP      r0,#0
        0x08000abe:    d005        ..      BEQ      0x8000acc ; clk_mcu_set + 20
        0x08000ac0:    4604        .F      MOV      r4,r0
        0x08000ac2:    2301        .#      MOVS     r3,#1
        0x08000ac4:    2802        .(      CMP      r0,#2
        0x08000ac6:    d00d        ..      BEQ      0x8000ae4 ; clk_mcu_set + 44
        0x08000ac8:    2004        .       MOVS     r0,#4
        0x08000aca:    e00c        ..      B        0x8000ae6 ; clk_mcu_set + 46
        0x08000acc:    2003        .       MOVS     r0,#3
        0x08000ace:    0700        ..      LSLS     r0,r0,#28
        0x08000ad0:    4927        'I      LDR      r1,[pc,#156] ; [0x8000b70] = 0x40105008
        0x08000ad2:    680a        .h      LDR      r2,[r1,#0]
        0x08000ad4:    4382        .C      BICS     r2,r2,r0
        0x08000ad6:    600a        .`      STR      r2,[r1,#0]
        0x08000ad8:    207d        }       MOVS     r0,#0x7d
        0x08000ada:    0200        ..      LSLS     r0,r0,#8
        0x08000adc:    4928        (I      LDR      r1,[pc,#160] ; [0x8000b80] = 0x2000157c
        0x08000ade:    6008        .`      STR      r0,[r1,#0]
        0x08000ae0:    b001        ..      ADD      sp,sp,#4
        0x08000ae2:    bdf0        ..      POP      {r4-r7,pc}
        0x08000ae4:    0498        ..      LSLS     r0,r3,#18
        0x08000ae6:    4f22        "O      LDR      r7,[pc,#136] ; [0x8000b70] = 0x40105008
        0x08000ae8:    683a        :h      LDR      r2,[r7,#0]
        0x08000aea:    4302        .C      ORRS     r2,r2,r0
        0x08000aec:    603a        :`      STR      r2,[r7,#0]
        0x08000aee:    68ba        .h      LDR      r2,[r7,#8]
        0x08000af0:    4302        .C      ORRS     r2,r2,r0
        0x08000af2:    60ba        .`      STR      r2,[r7,#8]
        0x08000af4:    68fa        .h      LDR      r2,[r7,#0xc]
        0x08000af6:    4302        .C      ORRS     r2,r2,r0
        0x08000af8:    60fa        .`      STR      r2,[r7,#0xc]
        0x08000afa:    2c02        .,      CMP      r4,#2
        0x08000afc:    d100        ..      BNE      0x8000b00 ; clk_mcu_set + 72
        0x08000afe:    041b        ..      LSLS     r3,r3,#16
        0x08000b00:    2c02        .,      CMP      r4,#2
        0x08000b02:    9300        ..      STR      r3,[sp,#0]
        0x08000b04:    d001        ..      BEQ      0x8000b0a ; clk_mcu_set + 82
        0x08000b06:    4d1c        .M      LDR      r5,[pc,#112] ; [0x8000b78] = 0x1e84800
        0x08000b08:    e000        ..      B        0x8000b0c ; clk_mcu_set + 84
        0x08000b0a:    4d1a        .M      LDR      r5,[pc,#104] ; [0x8000b74] = 0x18cba800
        0x08000b0c:    4608        .F      MOV      r0,r1
        0x08000b0e:    4629        )F      MOV      r1,r5
        0x08000b10:    f000f865    ..e.    BL       get_clk_div ; 0x8000bde
        0x08000b14:    4606        .F      MOV      r6,r0
        0x08000b16:    4819        .H      LDR      r0,[pc,#100] ; [0x8000b7c] = 0xffff
        0x08000b18:    4286        .B      CMP      r6,r0
        0x08000b1a:    d00b        ..      BEQ      0x8000b34 ; clk_mcu_set + 124
        0x08000b1c:    1ea0        ..      SUBS     r0,r4,#2
        0x08000b1e:    4241        AB      RSBS     r1,r0,#0
        0x08000b20:    4141        AA      ADCS     r1,r1,r0
        0x08000b22:    4630        0F      MOV      r0,r6
        0x08000b24:    f000f868    ..h.    BL       update_periph_div ; 0x8000bf8
        0x08000b28:    4628        (F      MOV      r0,r5
        0x08000b2a:    4631        1F      MOV      r1,r6
        0x08000b2c:    f000f8ae    ....    BL       get_dest_freq ; 0x8000c8c
        0x08000b30:    4605        .F      MOV      r5,r0
        0x08000b32:    e009        ..      B        0x8000b48 ; clk_mcu_set + 144
        0x08000b34:    6838        8h      LDR      r0,[r7,#0]
        0x08000b36:    9900        ..      LDR      r1,[sp,#0]
        0x08000b38:    4308        .C      ORRS     r0,r0,r1
        0x08000b3a:    6038        8`      STR      r0,[r7,#0]
        0x08000b3c:    68b8        .h      LDR      r0,[r7,#8]
        0x08000b3e:    4308        .C      ORRS     r0,r0,r1
        0x08000b40:    60b8        .`      STR      r0,[r7,#8]
        0x08000b42:    68f8        .h      LDR      r0,[r7,#0xc]
        0x08000b44:    4308        .C      ORRS     r0,r0,r1
        0x08000b46:    60f8        .`      STR      r0,[r7,#0xc]
        0x08000b48:    480d        .H      LDR      r0,[pc,#52] ; [0x8000b80] = 0x2000157c
        0x08000b4a:    6005        .`      STR      r5,[r0,#0]
        0x08000b4c:    6838        8h      LDR      r0,[r7,#0]
        0x08000b4e:    2101        .!      MOVS     r1,#1
        0x08000b50:    2c02        .,      CMP      r4,#2
        0x08000b52:    d104        ..      BNE      0x8000b5e ; clk_mcu_set + 166
        0x08000b54:    0749        I.      LSLS     r1,r1,#29
        0x08000b56:    4308        .C      ORRS     r0,r0,r1
        0x08000b58:    6038        8`      STR      r0,[r7,#0]
        0x08000b5a:    b001        ..      ADD      sp,sp,#4
        0x08000b5c:    bdf0        ..      POP      {r4-r7,pc}
        0x08000b5e:    070a        ..      LSLS     r2,r1,#28
        0x08000b60:    4310        .C      ORRS     r0,r0,r2
        0x08000b62:    6038        8`      STR      r0,[r7,#0]
        0x08000b64:    0748        H.      LSLS     r0,r1,#29
        0x08000b66:    6839        9h      LDR      r1,[r7,#0]
        0x08000b68:    4381        .C      BICS     r1,r1,r0
        0x08000b6a:    6039        9`      STR      r1,[r7,#0]
        0x08000b6c:    b001        ..      ADD      sp,sp,#4
        0x08000b6e:    bdf0        ..      POP      {r4-r7,pc}
    $d.3
    __arm_cp.2_0
        0x08000b70:    40105008    .P.@    DCD    1074810888
    __arm_cp.2_1
        0x08000b74:    18cba800    ....    DCD    416000000
    __arm_cp.2_2
        0x08000b78:    01e84800    .H..    DCD    32000000
    __arm_cp.2_3
        0x08000b7c:    0000ffff    ....    DCD    65535
    __arm_cp.2_4
        0x08000b80:    2000157c    |..     DCD    536876412
    $t.4
    xtal_freq_get
        0x08000b84:    4802        .H      LDR      r0,[pc,#8] ; [0x8000b90] = 0x2000160b
        0x08000b86:    7800        .x      LDRB     r0,[r0,#0]
        0x08000b88:    0080        ..      LSLS     r0,r0,#2
        0x08000b8a:    4902        .I      LDR      r1,[pc,#8] ; [0x8000b94] = 0x8001a30
        0x08000b8c:    5808        .X      LDR      r0,[r1,r0]
        0x08000b8e:    4770        pG      BX       lr
    $d.5
    __arm_cp.3_0
        0x08000b90:    2000160b    ...     DCD    536876555
    __arm_cp.3_1
        0x08000b94:    08001a30    0...    DCD    134224432
    $t.6
    clock_xtal_type_get
        0x08000b98:    4801        .H      LDR      r0,[pc,#4] ; [0x8000ba0] = 0x2000160b
        0x08000b9a:    7800        .x      LDRB     r0,[r0,#0]
        0x08000b9c:    4770        pG      BX       lr
        0x08000b9e:    46c0        .F      MOV      r8,r8
    $d.7
    __arm_cp.4_0
        0x08000ba0:    2000160b    ...     DCD    536876555
    $t.8
    pll_ana_clk_config
        0x08000ba4:    4770        pG      BX       lr
        0x08000ba6:    46c0        .F      MOV      r8,r8
    clk_mcu_src_set
        0x08000ba8:    490b        .I      LDR      r1,[pc,#44] ; [0x8000bd8] = 0x40105008
        0x08000baa:    2802        .(      CMP      r0,#2
        0x08000bac:    d006        ..      BEQ      0x8000bbc ; clk_mcu_src_set + 20
        0x08000bae:    2801        .(      CMP      r0,#1
        0x08000bb0:    d009        ..      BEQ      0x8000bc6 ; clk_mcu_src_set + 30
        0x08000bb2:    2800        .(      CMP      r0,#0
        0x08000bb4:    d10e        ..      BNE      0x8000bd4 ; clk_mcu_src_set + 44
        0x08000bb6:    6808        .h      LDR      r0,[r1,#0]
        0x08000bb8:    6008        .`      STR      r0,[r1,#0]
        0x08000bba:    e009        ..      B        0x8000bd0 ; clk_mcu_src_set + 40
        0x08000bbc:    2001        .       MOVS     r0,#1
        0x08000bbe:    0742        B.      LSLS     r2,r0,#29
        0x08000bc0:    6808        .h      LDR      r0,[r1,#0]
        0x08000bc2:    4310        .C      ORRS     r0,r0,r2
        0x08000bc4:    e005        ..      B        0x8000bd2 ; clk_mcu_src_set + 42
        0x08000bc6:    2001        .       MOVS     r0,#1
        0x08000bc8:    0700        ..      LSLS     r0,r0,#28
        0x08000bca:    680a        .h      LDR      r2,[r1,#0]
        0x08000bcc:    4302        .C      ORRS     r2,r2,r0
        0x08000bce:    600a        .`      STR      r2,[r1,#0]
        0x08000bd0:    6808        .h      LDR      r0,[r1,#0]
        0x08000bd2:    6008        .`      STR      r0,[r1,#0]
        0x08000bd4:    4770        pG      BX       lr
        0x08000bd6:    46c0        .F      MOV      r8,r8
    $d.9
    __arm_cp.6_0
        0x08000bd8:    40105008    .P.@    DCD    1074810888
    $t.10
    sys_clk_set_adc_clk
        0x08000bdc:    4770        pG      BX       lr
    get_clk_div
        0x08000bde:    b580        ..      PUSH     {r7,lr}
        0x08000be0:    4602        .F      MOV      r2,r0
        0x08000be2:    4608        .F      MOV      r0,r1
        0x08000be4:    4611        .F      MOV      r1,r2
        0x08000be6:    f000fc0f    ....    BL       __aeabi_uidiv ; 0x8001408
        0x08000bea:    0401        ..      LSLS     r1,r0,#16
        0x08000bec:    0c49        I.      LSRS     r1,r1,#17
        0x08000bee:    d101        ..      BNE      0x8000bf4 ; get_clk_div + 22
        0x08000bf0:    2000        .       MOVS     r0,#0
        0x08000bf2:    43c0        .C      MVNS     r0,r0
        0x08000bf4:    b280        ..      UXTH     r0,r0
        0x08000bf6:    bd80        ..      POP      {r7,pc}
    update_periph_div
        0x08000bf8:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08000bfa:    b083        ..      SUB      sp,sp,#0xc
        0x08000bfc:    4c21        !L      LDR      r4,[pc,#132] ; [0x8000c84] = 0x40105008
        0x08000bfe:    2900        .)      CMP      r1,#0
        0x08000c00:    d022        ".      BEQ      0x8000c48 ; update_periph_div + 80
        0x08000c02:    2301        .#      MOVS     r3,#1
        0x08000c04:    0419        ..      LSLS     r1,r3,#16
        0x08000c06:    9102        ..      STR      r1,[sp,#8]
        0x08000c08:    9100        ..      STR      r1,[sp,#0]
        0x08000c0a:    22ff        ."      MOVS     r2,#0xff
        0x08000c0c:    0515        ..      LSLS     r5,r2,#20
        0x08000c0e:    045e        ^.      LSLS     r6,r3,#17
        0x08000c10:    b2c0        ..      UXTB     r0,r0
        0x08000c12:    0507        ..      LSLS     r7,r0,#20
        0x08000c14:    4620         F      MOV      r0,r4
        0x08000c16:    4629        )F      MOV      r1,r5
        0x08000c18:    463a        :F      MOV      r2,r7
        0x08000c1a:    4633        3F      MOV      r3,r6
        0x08000c1c:    f000f9c2    ....    BL       reg_div_set ; 0x8000fa4
        0x08000c20:    9802        ..      LDR      r0,[sp,#8]
        0x08000c22:    9000        ..      STR      r0,[sp,#0]
        0x08000c24:    4620         F      MOV      r0,r4
        0x08000c26:    3008        .0      ADDS     r0,r0,#8
        0x08000c28:    4629        )F      MOV      r1,r5
        0x08000c2a:    463a        :F      MOV      r2,r7
        0x08000c2c:    4633        3F      MOV      r3,r6
        0x08000c2e:    f000f9b9    ....    BL       reg_div_set ; 0x8000fa4
        0x08000c32:    9802        ..      LDR      r0,[sp,#8]
        0x08000c34:    9000        ..      STR      r0,[sp,#0]
        0x08000c36:    340c        .4      ADDS     r4,r4,#0xc
        0x08000c38:    4620         F      MOV      r0,r4
        0x08000c3a:    4629        )F      MOV      r1,r5
        0x08000c3c:    463a        :F      MOV      r2,r7
        0x08000c3e:    4633        3F      MOV      r3,r6
        0x08000c40:    f000f9b0    ....    BL       reg_div_set ; 0x8000fa4
        0x08000c44:    b003        ..      ADD      sp,sp,#0xc
        0x08000c46:    bdf0        ..      POP      {r4-r7,pc}
        0x08000c48:    2701        .'      MOVS     r7,#1
        0x08000c4a:    9700        ..      STR      r7,[sp,#0]
        0x08000c4c:    0580        ..      LSLS     r0,r0,#22
        0x08000c4e:    0c85        ..      LSRS     r5,r0,#18
        0x08000c50:    490d        .I      LDR      r1,[pc,#52] ; [0x8000c88] = 0x3ff0
        0x08000c52:    2602        .&      MOVS     r6,#2
        0x08000c54:    4620         F      MOV      r0,r4
        0x08000c56:    462a        *F      MOV      r2,r5
        0x08000c58:    4633        3F      MOV      r3,r6
        0x08000c5a:    f000f9a3    ....    BL       reg_div_set ; 0x8000fa4
        0x08000c5e:    9700        ..      STR      r7,[sp,#0]
        0x08000c60:    4620         F      MOV      r0,r4
        0x08000c62:    3008        .0      ADDS     r0,r0,#8
        0x08000c64:    4908        .I      LDR      r1,[pc,#32] ; [0x8000c88] = 0x3ff0
        0x08000c66:    462a        *F      MOV      r2,r5
        0x08000c68:    4633        3F      MOV      r3,r6
        0x08000c6a:    f000f99b    ....    BL       reg_div_set ; 0x8000fa4
        0x08000c6e:    9700        ..      STR      r7,[sp,#0]
        0x08000c70:    340c        .4      ADDS     r4,r4,#0xc
        0x08000c72:    4620         F      MOV      r0,r4
        0x08000c74:    4904        .I      LDR      r1,[pc,#16] ; [0x8000c88] = 0x3ff0
        0x08000c76:    462a        *F      MOV      r2,r5
        0x08000c78:    4633        3F      MOV      r3,r6
        0x08000c7a:    f000f993    ....    BL       reg_div_set ; 0x8000fa4
        0x08000c7e:    b003        ..      ADD      sp,sp,#0xc
        0x08000c80:    bdf0        ..      POP      {r4-r7,pc}
        0x08000c82:    46c0        .F      MOV      r8,r8
    $d.11
    __arm_cp.9_0
        0x08000c84:    40105008    .P.@    DCD    1074810888
    __arm_cp.9_1
        0x08000c88:    00003ff0    .?..    DCD    16368
    $t.12
    get_dest_freq
        0x08000c8c:    b580        ..      PUSH     {r7,lr}
        0x08000c8e:    f000fbbb    ....    BL       __aeabi_uidiv ; 0x8001408
        0x08000c92:    bd80        ..      POP      {r7,pc}
    clk_mcu_get
        0x08000c94:    4801        .H      LDR      r0,[pc,#4] ; [0x8000c9c] = 0x2000157c
        0x08000c96:    6800        .h      LDR      r0,[r0,#0]
        0x08000c98:    4770        pG      BX       lr
        0x08000c9a:    46c0        .F      MOV      r8,r8
    $d.13
    __arm_cp.11_0
        0x08000c9c:    2000157c    |..     DCD    536876412
    $t.14
    clk_sclk_set
        0x08000ca0:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x08000ca2:    2802        .(      CMP      r0,#2
        0x08000ca4:    d00a        ..      BEQ      0x8000cbc ; clk_sclk_set + 28
        0x08000ca6:    2801        .(      CMP      r0,#1
        0x08000ca8:    d029        ).      BEQ      0x8000cfe ; clk_sclk_set + 94
        0x08000caa:    2800        .(      CMP      r0,#0
        0x08000cac:    d14d        M.      BNE      0x8000d4a ; clk_sclk_set + 170
        0x08000cae:    2001        .       MOVS     r0,#1
        0x08000cb0:    0701        ..      LSLS     r1,r0,#28
        0x08000cb2:    4a2d        -J      LDR      r2,[pc,#180] ; [0x8000d68] = 0x4010500c
        0x08000cb4:    1f12        ..      SUBS     r2,r2,#4
        0x08000cb6:    6813        .h      LDR      r3,[r2,#0]
        0x08000cb8:    438b        .C      BICS     r3,r3,r1
        0x08000cba:    e04f        O.      B        0x8000d5c ; clk_sclk_set + 188
        0x08000cbc:    2501        .%      MOVS     r5,#1
        0x08000cbe:    04a8        ..      LSLS     r0,r5,#18
        0x08000cc0:    4c29        )L      LDR      r4,[pc,#164] ; [0x8000d68] = 0x4010500c
        0x08000cc2:    6822        "h      LDR      r2,[r4,#0]
        0x08000cc4:    4302        .C      ORRS     r2,r2,r0
        0x08000cc6:    6022        "`      STR      r2,[r4,#0]
        0x08000cc8:    4a28        (J      LDR      r2,[pc,#160] ; [0x8000d6c] = 0x18cba800
        0x08000cca:    4608        .F      MOV      r0,r1
        0x08000ccc:    4611        .F      MOV      r1,r2
        0x08000cce:    f7ffff86    ....    BL       get_clk_div ; 0x8000bde
        0x08000cd2:    6821        !h      LDR      r1,[r4,#0]
        0x08000cd4:    4a26        &J      LDR      r2,[pc,#152] ; [0x8000d70] = 0xffff
        0x08000cd6:    4290        .B      CMP      r0,r2
        0x08000cd8:    d030        0.      BEQ      0x8000d3c ; clk_sclk_set + 156
        0x08000cda:    22ff        ."      MOVS     r2,#0xff
        0x08000cdc:    0512        ..      LSLS     r2,r2,#20
        0x08000cde:    4391        .C      BICS     r1,r1,r2
        0x08000ce0:    b2c0        ..      UXTB     r0,r0
        0x08000ce2:    0500        ..      LSLS     r0,r0,#20
        0x08000ce4:    1808        ..      ADDS     r0,r1,r0
        0x08000ce6:    6020         `      STR      r0,[r4,#0]
        0x08000ce8:    0468        h.      LSLS     r0,r5,#17
        0x08000cea:    6821        !h      LDR      r1,[r4,#0]
        0x08000cec:    4301        .C      ORRS     r1,r1,r0
        0x08000cee:    6021        !`      STR      r1,[r4,#0]
        0x08000cf0:    6821        !h      LDR      r1,[r4,#0]
        0x08000cf2:    4381        .C      BICS     r1,r1,r0
        0x08000cf4:    6021        !`      STR      r1,[r4,#0]
        0x08000cf6:    0428        (.      LSLS     r0,r5,#16
        0x08000cf8:    6821        !h      LDR      r1,[r4,#0]
        0x08000cfa:    4381        .C      BICS     r1,r1,r0
        0x08000cfc:    e020         .      B        0x8000d40 ; clk_sclk_set + 160
        0x08000cfe:    4c1a        .L      LDR      r4,[pc,#104] ; [0x8000d68] = 0x4010500c
        0x08000d00:    6820         h      LDR      r0,[r4,#0]
        0x08000d02:    2204        ."      MOVS     r2,#4
        0x08000d04:    4302        .C      ORRS     r2,r2,r0
        0x08000d06:    6022        "`      STR      r2,[r4,#0]
        0x08000d08:    4a1a        .J      LDR      r2,[pc,#104] ; [0x8000d74] = 0x1e84800
        0x08000d0a:    4608        .F      MOV      r0,r1
        0x08000d0c:    4611        .F      MOV      r1,r2
        0x08000d0e:    f7ffff66    ..f.    BL       get_clk_div ; 0x8000bde
        0x08000d12:    6821        !h      LDR      r1,[r4,#0]
        0x08000d14:    4a16        .J      LDR      r2,[pc,#88] ; [0x8000d70] = 0xffff
        0x08000d16:    4290        .B      CMP      r0,r2
        0x08000d18:    d018        ..      BEQ      0x8000d4c ; clk_sclk_set + 172
        0x08000d1a:    4a17        .J      LDR      r2,[pc,#92] ; [0x8000d78] = 0xffffc00f
        0x08000d1c:    4011        .@      ANDS     r1,r1,r2
        0x08000d1e:    0580        ..      LSLS     r0,r0,#22
        0x08000d20:    0c80        ..      LSRS     r0,r0,#18
        0x08000d22:    1808        ..      ADDS     r0,r1,r0
        0x08000d24:    6020         `      STR      r0,[r4,#0]
        0x08000d26:    6820         h      LDR      r0,[r4,#0]
        0x08000d28:    2102        .!      MOVS     r1,#2
        0x08000d2a:    4308        .C      ORRS     r0,r0,r1
        0x08000d2c:    6020         `      STR      r0,[r4,#0]
        0x08000d2e:    6820         h      LDR      r0,[r4,#0]
        0x08000d30:    4388        .C      BICS     r0,r0,r1
        0x08000d32:    6020         `      STR      r0,[r4,#0]
        0x08000d34:    6821        !h      LDR      r1,[r4,#0]
        0x08000d36:    2001        .       MOVS     r0,#1
        0x08000d38:    4381        .C      BICS     r1,r1,r0
        0x08000d3a:    e009        ..      B        0x8000d50 ; clk_sclk_set + 176
        0x08000d3c:    0428        (.      LSLS     r0,r5,#16
        0x08000d3e:    4301        .C      ORRS     r1,r1,r0
        0x08000d40:    6021        !`      STR      r1,[r4,#0]
        0x08000d42:    0768        h.      LSLS     r0,r5,#29
        0x08000d44:    6821        !h      LDR      r1,[r4,#0]
        0x08000d46:    4301        .C      ORRS     r1,r1,r0
        0x08000d48:    6021        !`      STR      r1,[r4,#0]
        0x08000d4a:    bdb0        ..      POP      {r4,r5,r7,pc}
        0x08000d4c:    2001        .       MOVS     r0,#1
        0x08000d4e:    4301        .C      ORRS     r1,r1,r0
        0x08000d50:    6021        !`      STR      r1,[r4,#0]
        0x08000d52:    2001        .       MOVS     r0,#1
        0x08000d54:    0701        ..      LSLS     r1,r0,#28
        0x08000d56:    1f22        ".      SUBS     r2,r4,#4
        0x08000d58:    6813        .h      LDR      r3,[r2,#0]
        0x08000d5a:    430b        .C      ORRS     r3,r3,r1
        0x08000d5c:    6013        .`      STR      r3,[r2,#0]
        0x08000d5e:    0740        @.      LSLS     r0,r0,#29
        0x08000d60:    6811        .h      LDR      r1,[r2,#0]
        0x08000d62:    4381        .C      BICS     r1,r1,r0
        0x08000d64:    6011        .`      STR      r1,[r2,#0]
        0x08000d66:    bdb0        ..      POP      {r4,r5,r7,pc}
    $d.15
    __arm_cp.12_0
        0x08000d68:    4010500c    .P.@    DCD    1074810892
    __arm_cp.12_1
        0x08000d6c:    18cba800    ....    DCD    416000000
    __arm_cp.12_2
        0x08000d70:    0000ffff    ....    DCD    65535
    __arm_cp.12_3
        0x08000d74:    01e84800    .H..    DCD    32000000
    __arm_cp.12_4
        0x08000d78:    ffffc00f    ....    DCD    4294950927
    $t.16
    sys_clk_adc_inv_set
        0x08000d7c:    4904        .I      LDR      r1,[pc,#16] ; [0x8000d90] = 0x40105004
        0x08000d7e:    680a        .h      LDR      r2,[r1,#0]
        0x08000d80:    2304        .#      MOVS     r3,#4
        0x08000d82:    439a        .C      BICS     r2,r2,r3
        0x08000d84:    07c0        ..      LSLS     r0,r0,#31
        0x08000d86:    0f40        @.      LSRS     r0,r0,#29
        0x08000d88:    1810        ..      ADDS     r0,r2,r0
        0x08000d8a:    6008        .`      STR      r0,[r1,#0]
        0x08000d8c:    4770        pG      BX       lr
        0x08000d8e:    46c0        .F      MOV      r8,r8
    $d.17
    __arm_cp.13_0
        0x08000d90:    40105004    .P.@    DCD    1074810884
    $t.18
    sys_clk_sdm_inv_set
        0x08000d94:    4904        .I      LDR      r1,[pc,#16] ; [0x8000da8] = 0x40105004
        0x08000d96:    680a        .h      LDR      r2,[r1,#0]
        0x08000d98:    2308        .#      MOVS     r3,#8
        0x08000d9a:    439a        .C      BICS     r2,r2,r3
        0x08000d9c:    07c0        ..      LSLS     r0,r0,#31
        0x08000d9e:    0f00        ..      LSRS     r0,r0,#28
        0x08000da0:    1810        ..      ADDS     r0,r2,r0
        0x08000da2:    6008        .`      STR      r0,[r1,#0]
        0x08000da4:    4770        pG      BX       lr
        0x08000da6:    46c0        .F      MOV      r8,r8
    $d.19
    __arm_cp.14_0
        0x08000da8:    40105004    .P.@    DCD    1074810884
    $t.20
    sys_clk_adc_sdm_inv_set
        0x08000dac:    b510        ..      PUSH     {r4,lr}
        0x08000dae:    4a06        .J      LDR      r2,[pc,#24] ; [0x8000dc8] = 0x40105004
        0x08000db0:    6813        .h      LDR      r3,[r2,#0]
        0x08000db2:    240c        .$      MOVS     r4,#0xc
        0x08000db4:    43a3        .C      BICS     r3,r3,r4
        0x08000db6:    07c0        ..      LSLS     r0,r0,#31
        0x08000db8:    0f40        @.      LSRS     r0,r0,#29
        0x08000dba:    07c9        ..      LSLS     r1,r1,#31
        0x08000dbc:    0f09        ..      LSRS     r1,r1,#28
        0x08000dbe:    1808        ..      ADDS     r0,r1,r0
        0x08000dc0:    1818        ..      ADDS     r0,r3,r0
        0x08000dc2:    6010        .`      STR      r0,[r2,#0]
        0x08000dc4:    bd10        ..      POP      {r4,pc}
        0x08000dc6:    46c0        .F      MOV      r8,r8
    $d.21
    __arm_cp.15_0
        0x08000dc8:    40105004    .P.@    DCD    1074810884
    $t.22
    sys_clk_enable_radar
        0x08000dcc:    b580        ..      PUSH     {r7,lr}
        0x08000dce:    2001        .       MOVS     r0,#1
        0x08000dd0:    0200        ..      LSLS     r0,r0,#8
        0x08000dd2:    4601        .F      MOV      r1,r0
        0x08000dd4:    f000f802    ....    BL       sys_clk_ahb_enable ; 0x8000ddc
        0x08000dd8:    bd80        ..      POP      {r7,pc}
        0x08000dda:    46c0        .F      MOV      r8,r8
    sys_clk_ahb_enable
        0x08000ddc:    4a03        .J      LDR      r2,[pc,#12] ; [0x8000dec] = 0x4010501c
        0x08000dde:    6813        .h      LDR      r3,[r2,#0]
        0x08000de0:    4303        .C      ORRS     r3,r3,r0
        0x08000de2:    6013        .`      STR      r3,[r2,#0]
        0x08000de4:    6890        .h      LDR      r0,[r2,#8]
        0x08000de6:    4308        .C      ORRS     r0,r0,r1
        0x08000de8:    6090        .`      STR      r0,[r2,#8]
        0x08000dea:    4770        pG      BX       lr
    $d.23
    __arm_cp.17_0
        0x08000dec:    4010501c    .P.@    DCD    1074810908
    $t.24
    sys_clk_disable_radar
        0x08000df0:    b580        ..      PUSH     {r7,lr}
        0x08000df2:    2001        .       MOVS     r0,#1
        0x08000df4:    0200        ..      LSLS     r0,r0,#8
        0x08000df6:    4601        .F      MOV      r1,r0
        0x08000df8:    f000f802    ....    BL       sys_clk_ahb_disable ; 0x8000e00
        0x08000dfc:    bd80        ..      POP      {r7,pc}
        0x08000dfe:    46c0        .F      MOV      r8,r8
    sys_clk_ahb_disable
        0x08000e00:    4a03        .J      LDR      r2,[pc,#12] ; [0x8000e10] = 0x4010501c
        0x08000e02:    6813        .h      LDR      r3,[r2,#0]
        0x08000e04:    4383        .C      BICS     r3,r3,r0
        0x08000e06:    6013        .`      STR      r3,[r2,#0]
        0x08000e08:    6890        .h      LDR      r0,[r2,#8]
        0x08000e0a:    4388        .C      BICS     r0,r0,r1
        0x08000e0c:    6090        .`      STR      r0,[r2,#8]
        0x08000e0e:    4770        pG      BX       lr
    $d.25
    __arm_cp.19_0
        0x08000e10:    4010501c    .P.@    DCD    1074810908
    $t.26
    sys_clk_enable_dualtimer
        0x08000e14:    b580        ..      PUSH     {r7,lr}
        0x08000e16:    2020                MOVS     r0,#0x20
        0x08000e18:    4601        .F      MOV      r1,r0
        0x08000e1a:    f000f801    ....    BL       sys_clk_apb_enable ; 0x8000e20
        0x08000e1e:    bd80        ..      POP      {r7,pc}
    sys_clk_apb_enable
        0x08000e20:    4a03        .J      LDR      r2,[pc,#12] ; [0x8000e30] = 0x40105020
        0x08000e22:    6813        .h      LDR      r3,[r2,#0]
        0x08000e24:    4303        .C      ORRS     r3,r3,r0
        0x08000e26:    6013        .`      STR      r3,[r2,#0]
        0x08000e28:    6890        .h      LDR      r0,[r2,#8]
        0x08000e2a:    4308        .C      ORRS     r0,r0,r1
        0x08000e2c:    6090        .`      STR      r0,[r2,#8]
        0x08000e2e:    4770        pG      BX       lr
    $d.27
    __arm_cp.21_0
        0x08000e30:    40105020     P.@    DCD    1074810912
    $t.28
    sys_clk_disable_dualtimer
        0x08000e34:    b580        ..      PUSH     {r7,lr}
        0x08000e36:    2020                MOVS     r0,#0x20
        0x08000e38:    4601        .F      MOV      r1,r0
        0x08000e3a:    f000f801    ....    BL       sys_clk_apb_disable ; 0x8000e40
        0x08000e3e:    bd80        ..      POP      {r7,pc}
    sys_clk_apb_disable
        0x08000e40:    4a03        .J      LDR      r2,[pc,#12] ; [0x8000e50] = 0x40105020
        0x08000e42:    6813        .h      LDR      r3,[r2,#0]
        0x08000e44:    4383        .C      BICS     r3,r3,r0
        0x08000e46:    6013        .`      STR      r3,[r2,#0]
        0x08000e48:    6890        .h      LDR      r0,[r2,#8]
        0x08000e4a:    4388        .C      BICS     r0,r0,r1
        0x08000e4c:    6090        .`      STR      r0,[r2,#8]
        0x08000e4e:    4770        pG      BX       lr
    $d.29
    __arm_cp.23_0
        0x08000e50:    40105020     P.@    DCD    1074810912
    $t.30
    sys_clk_enable_gpio
        0x08000e54:    b580        ..      PUSH     {r7,lr}
        0x08000e56:    2001        .       MOVS     r0,#1
        0x08000e58:    0340        @.      LSLS     r0,r0,#13
        0x08000e5a:    4601        .F      MOV      r1,r0
        0x08000e5c:    f7ffffbe    ....    BL       sys_clk_ahb_enable ; 0x8000ddc
        0x08000e60:    bd80        ..      POP      {r7,pc}
    sys_clk_disable_gpio
        0x08000e62:    b580        ..      PUSH     {r7,lr}
        0x08000e64:    2001        .       MOVS     r0,#1
        0x08000e66:    0340        @.      LSLS     r0,r0,#13
        0x08000e68:    4601        .F      MOV      r1,r0
        0x08000e6a:    f7ffffc9    ....    BL       sys_clk_ahb_disable ; 0x8000e00
        0x08000e6e:    bd80        ..      POP      {r7,pc}
    sys_clk_enable_spi0
        0x08000e70:    b580        ..      PUSH     {r7,lr}
        0x08000e72:    2001        .       MOVS     r0,#1
        0x08000e74:    0240        @.      LSLS     r0,r0,#9
        0x08000e76:    4601        .F      MOV      r1,r0
        0x08000e78:    f7ffffb0    ....    BL       sys_clk_ahb_enable ; 0x8000ddc
        0x08000e7c:    bd80        ..      POP      {r7,pc}
    sys_clk_enable_spi1
        0x08000e7e:    b580        ..      PUSH     {r7,lr}
        0x08000e80:    2001        .       MOVS     r0,#1
        0x08000e82:    0280        ..      LSLS     r0,r0,#10
        0x08000e84:    4601        .F      MOV      r1,r0
        0x08000e86:    f7ffffa9    ....    BL       sys_clk_ahb_enable ; 0x8000ddc
        0x08000e8a:    bd80        ..      POP      {r7,pc}
    sys_clk_disable_spi0
        0x08000e8c:    b580        ..      PUSH     {r7,lr}
        0x08000e8e:    2001        .       MOVS     r0,#1
        0x08000e90:    0240        @.      LSLS     r0,r0,#9
        0x08000e92:    4601        .F      MOV      r1,r0
        0x08000e94:    f7ffffb4    ....    BL       sys_clk_ahb_disable ; 0x8000e00
        0x08000e98:    bd80        ..      POP      {r7,pc}
    sys_clk_disable_spi1
        0x08000e9a:    b580        ..      PUSH     {r7,lr}
        0x08000e9c:    2001        .       MOVS     r0,#1
        0x08000e9e:    0280        ..      LSLS     r0,r0,#10
        0x08000ea0:    4601        .F      MOV      r1,r0
        0x08000ea2:    f7ffffad    ....    BL       sys_clk_ahb_disable ; 0x8000e00
        0x08000ea6:    bd80        ..      POP      {r7,pc}
    sys_clk_enable_dma
        0x08000ea8:    b580        ..      PUSH     {r7,lr}
        0x08000eaa:    2001        .       MOVS     r0,#1
        0x08000eac:    4601        .F      MOV      r1,r0
        0x08000eae:    f7ffff95    ....    BL       sys_clk_ahb_enable ; 0x8000ddc
        0x08000eb2:    bd80        ..      POP      {r7,pc}
    sys_clk_disable_dma
        0x08000eb4:    b580        ..      PUSH     {r7,lr}
        0x08000eb6:    2001        .       MOVS     r0,#1
        0x08000eb8:    4601        .F      MOV      r1,r0
        0x08000eba:    f7ffffa1    ....    BL       sys_clk_ahb_disable ; 0x8000e00
        0x08000ebe:    bd80        ..      POP      {r7,pc}
    sys_clk_enable_pwm
        0x08000ec0:    b580        ..      PUSH     {r7,lr}
        0x08000ec2:    2001        .       MOVS     r0,#1
        0x08000ec4:    0280        ..      LSLS     r0,r0,#10
        0x08000ec6:    4601        .F      MOV      r1,r0
        0x08000ec8:    f7ffffaa    ....    BL       sys_clk_apb_enable ; 0x8000e20
        0x08000ecc:    bd80        ..      POP      {r7,pc}
    sys_clk_disable_pwm
        0x08000ece:    b580        ..      PUSH     {r7,lr}
        0x08000ed0:    2001        .       MOVS     r0,#1
        0x08000ed2:    0280        ..      LSLS     r0,r0,#10
        0x08000ed4:    4601        .F      MOV      r1,r0
        0x08000ed6:    f7ffffb3    ....    BL       sys_clk_apb_disable ; 0x8000e40
        0x08000eda:    bd80        ..      POP      {r7,pc}
    sys_clk_enable_i2c
        0x08000edc:    b580        ..      PUSH     {r7,lr}
        0x08000ede:    2001        .       MOVS     r0,#1
        0x08000ee0:    0240        @.      LSLS     r0,r0,#9
        0x08000ee2:    4601        .F      MOV      r1,r0
        0x08000ee4:    f7ffff9c    ....    BL       sys_clk_apb_enable ; 0x8000e20
        0x08000ee8:    bd80        ..      POP      {r7,pc}
    sys_clk_disable_i2c
        0x08000eea:    b580        ..      PUSH     {r7,lr}
        0x08000eec:    2001        .       MOVS     r0,#1
        0x08000eee:    0240        @.      LSLS     r0,r0,#9
        0x08000ef0:    4601        .F      MOV      r1,r0
        0x08000ef2:    f7ffffa5    ....    BL       sys_clk_apb_disable ; 0x8000e40
        0x08000ef6:    bd80        ..      POP      {r7,pc}
    sys_clk_enable_uart0
        0x08000ef8:    b580        ..      PUSH     {r7,lr}
        0x08000efa:    2040        @       MOVS     r0,#0x40
        0x08000efc:    4601        .F      MOV      r1,r0
        0x08000efe:    f7ffff8f    ....    BL       sys_clk_apb_enable ; 0x8000e20
        0x08000f02:    bd80        ..      POP      {r7,pc}
    sys_clk_disable_uart0
        0x08000f04:    b580        ..      PUSH     {r7,lr}
        0x08000f06:    2040        @       MOVS     r0,#0x40
        0x08000f08:    4601        .F      MOV      r1,r0
        0x08000f0a:    f7ffff99    ....    BL       sys_clk_apb_disable ; 0x8000e40
        0x08000f0e:    bd80        ..      POP      {r7,pc}
    sys_clk_enable_uart1
        0x08000f10:    b580        ..      PUSH     {r7,lr}
        0x08000f12:    2080        .       MOVS     r0,#0x80
        0x08000f14:    4601        .F      MOV      r1,r0
        0x08000f16:    f7ffff83    ....    BL       sys_clk_apb_enable ; 0x8000e20
        0x08000f1a:    bd80        ..      POP      {r7,pc}
    sys_clk_disable_uart1
        0x08000f1c:    b580        ..      PUSH     {r7,lr}
        0x08000f1e:    2080        .       MOVS     r0,#0x80
        0x08000f20:    4601        .F      MOV      r1,r0
        0x08000f22:    f7ffff8d    ....    BL       sys_clk_apb_disable ; 0x8000e40
        0x08000f26:    bd80        ..      POP      {r7,pc}
    sys_clk_enable_uart2
        0x08000f28:    b580        ..      PUSH     {r7,lr}
        0x08000f2a:    2001        .       MOVS     r0,#1
        0x08000f2c:    0200        ..      LSLS     r0,r0,#8
        0x08000f2e:    4601        .F      MOV      r1,r0
        0x08000f30:    f7ffff76    ..v.    BL       sys_clk_apb_enable ; 0x8000e20
        0x08000f34:    bd80        ..      POP      {r7,pc}
    sys_clk_disable_uart2
        0x08000f36:    b580        ..      PUSH     {r7,lr}
        0x08000f38:    2001        .       MOVS     r0,#1
        0x08000f3a:    0200        ..      LSLS     r0,r0,#8
        0x08000f3c:    4601        .F      MOV      r1,r0
        0x08000f3e:    f7ffff7f    ....    BL       sys_clk_apb_disable ; 0x8000e40
        0x08000f42:    bd80        ..      POP      {r7,pc}
    sys_clk_enable_timer0
        0x08000f44:    b580        ..      PUSH     {r7,lr}
        0x08000f46:    2002        .       MOVS     r0,#2
        0x08000f48:    4601        .F      MOV      r1,r0
        0x08000f4a:    f7ffff69    ..i.    BL       sys_clk_apb_enable ; 0x8000e20
        0x08000f4e:    bd80        ..      POP      {r7,pc}
    sys_clk_enable_timer1
        0x08000f50:    b580        ..      PUSH     {r7,lr}
        0x08000f52:    2004        .       MOVS     r0,#4
        0x08000f54:    4601        .F      MOV      r1,r0
        0x08000f56:    f7ffff63    ..c.    BL       sys_clk_apb_enable ; 0x8000e20
        0x08000f5a:    bd80        ..      POP      {r7,pc}
    sys_clk_enable_timer2
        0x08000f5c:    b580        ..      PUSH     {r7,lr}
        0x08000f5e:    2008        .       MOVS     r0,#8
        0x08000f60:    4601        .F      MOV      r1,r0
        0x08000f62:    f7ffff5d    ..].    BL       sys_clk_apb_enable ; 0x8000e20
        0x08000f66:    bd80        ..      POP      {r7,pc}
    sys_clk_enable_timer3
        0x08000f68:    b580        ..      PUSH     {r7,lr}
        0x08000f6a:    2010        .       MOVS     r0,#0x10
        0x08000f6c:    4601        .F      MOV      r1,r0
        0x08000f6e:    f7ffff57    ..W.    BL       sys_clk_apb_enable ; 0x8000e20
        0x08000f72:    bd80        ..      POP      {r7,pc}
    sys_clk_disable_timer0
        0x08000f74:    b580        ..      PUSH     {r7,lr}
        0x08000f76:    2002        .       MOVS     r0,#2
        0x08000f78:    4601        .F      MOV      r1,r0
        0x08000f7a:    f7ffff61    ..a.    BL       sys_clk_apb_disable ; 0x8000e40
        0x08000f7e:    bd80        ..      POP      {r7,pc}
    sys_clk_disable_timer1
        0x08000f80:    b580        ..      PUSH     {r7,lr}
        0x08000f82:    2004        .       MOVS     r0,#4
        0x08000f84:    4601        .F      MOV      r1,r0
        0x08000f86:    f7ffff5b    ..[.    BL       sys_clk_apb_disable ; 0x8000e40
        0x08000f8a:    bd80        ..      POP      {r7,pc}
    sys_clk_disable_timer2
        0x08000f8c:    b580        ..      PUSH     {r7,lr}
        0x08000f8e:    2008        .       MOVS     r0,#8
        0x08000f90:    4601        .F      MOV      r1,r0
        0x08000f92:    f7ffff55    ..U.    BL       sys_clk_apb_disable ; 0x8000e40
        0x08000f96:    bd80        ..      POP      {r7,pc}
    sys_clk_disable_timer3
        0x08000f98:    b580        ..      PUSH     {r7,lr}
        0x08000f9a:    2010        .       MOVS     r0,#0x10
        0x08000f9c:    4601        .F      MOV      r1,r0
        0x08000f9e:    f7ffff4f    ..O.    BL       sys_clk_apb_disable ; 0x8000e40
        0x08000fa2:    bd80        ..      POP      {r7,pc}
    reg_div_set
        0x08000fa4:    b510        ..      PUSH     {r4,lr}
        0x08000fa6:    6804        .h      LDR      r4,[r0,#0]
        0x08000fa8:    438c        .C      BICS     r4,r4,r1
        0x08000faa:    4314        .C      ORRS     r4,r4,r2
        0x08000fac:    6004        .`      STR      r4,[r0,#0]
        0x08000fae:    6801        .h      LDR      r1,[r0,#0]
        0x08000fb0:    4319        .C      ORRS     r1,r1,r3
        0x08000fb2:    6001        .`      STR      r1,[r0,#0]
        0x08000fb4:    6801        .h      LDR      r1,[r0,#0]
        0x08000fb6:    4399        .C      BICS     r1,r1,r3
        0x08000fb8:    6001        .`      STR      r1,[r0,#0]
        0x08000fba:    6801        .h      LDR      r1,[r0,#0]
        0x08000fbc:    9a02        ..      LDR      r2,[sp,#8]
        0x08000fbe:    4391        .C      BICS     r1,r1,r2
        0x08000fc0:    6001        .`      STR      r1,[r0,#0]
        0x08000fc2:    bd10        ..      POP      {r4,pc}
    gpio_get_direction
        0x08000fc4:    b580        ..      PUSH     {r7,lr}
        0x08000fc6:    f000f804    ....    BL       get_gpio_data ; 0x8000fd2
        0x08000fca:    0841        A.      LSRS     r1,r0,#1
        0x08000fcc:    2001        .       MOVS     r0,#1
        0x08000fce:    4388        .C      BICS     r0,r0,r1
        0x08000fd0:    bd80        ..      POP      {r7,pc}
    get_gpio_data
        0x08000fd2:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x08000fd4:    4604        .F      MOV      r4,r0
        0x08000fd6:    2809        .(      CMP      r0,#9
        0x08000fd8:    d80a        ..      BHI      0x8000ff0 ; get_gpio_data + 30
        0x08000fda:    4620         F      MOV      r0,r4
        0x08000fdc:    f000fa02    ....    BL       get_gpio_mcu_data_addr ; 0x80013e4
        0x08000fe0:    6805        .h      LDR      r5,[r0,#0]
        0x08000fe2:    4620         F      MOV      r0,r4
        0x08000fe4:    f000fa06    ....    BL       get_gpio_mcu_data_pos ; 0x80013f4
        0x08000fe8:    40c5        .@      LSRS     r5,r5,r0
        0x08000fea:    200f        .       MOVS     r0,#0xf
        0x08000fec:    4028        (@      ANDS     r0,r0,r5
        0x08000fee:    bdb0        ..      POP      {r4,r5,r7,pc}
        0x08000ff0:    2c10        .,      CMP      r4,#0x10
        0x08000ff2:    d804        ..      BHI      0x8000ffe ; get_gpio_data + 44
        0x08000ff4:    4620         F      MOV      r0,r4
        0x08000ff6:    f000fa01    ....    BL       get_gpio_aon_data_addr ; 0x80013fc
        0x08000ffa:    7800        .x      LDRB     r0,[r0,#0]
        0x08000ffc:    bdb0        ..      POP      {r4,r5,r7,pc}
        0x08000ffe:    2000        .       MOVS     r0,#0
        0x08001000:    bdb0        ..      POP      {r4,r5,r7,pc}
    gpio_set_direction
        0x08001002:    b580        ..      PUSH     {r7,lr}
        0x08001004:    2809        .(      CMP      r0,#9
        0x08001006:    d806        ..      BHI      0x8001016 ; gpio_set_direction + 20
        0x08001008:    004b        K.      LSLS     r3,r1,#1
        0x0800100a:    2102        .!      MOVS     r1,#2
        0x0800100c:    460a        .F      MOV      r2,r1
        0x0800100e:    439a        .C      BICS     r2,r2,r3
        0x08001010:    f000f80a    ....    BL       set_gpio_mcu_data ; 0x8001028
        0x08001014:    bd80        ..      POP      {r7,pc}
        0x08001016:    2810        .(      CMP      r0,#0x10
        0x08001018:    d805        ..      BHI      0x8001026 ; gpio_set_direction + 36
        0x0800101a:    004b        K.      LSLS     r3,r1,#1
        0x0800101c:    2102        .!      MOVS     r1,#2
        0x0800101e:    460a        .F      MOV      r2,r1
        0x08001020:    439a        .C      BICS     r2,r2,r3
        0x08001022:    f000f814    ....    BL       set_gpio_aon_data ; 0x800104e
        0x08001026:    bd80        ..      POP      {r7,pc}
    set_gpio_mcu_data
        0x08001028:    b5f0        ..      PUSH     {r4-r7,lr}
        0x0800102a:    b081        ..      SUB      sp,sp,#4
        0x0800102c:    4614        .F      MOV      r4,r2
        0x0800102e:    460d        .F      MOV      r5,r1
        0x08001030:    4606        .F      MOV      r6,r0
        0x08001032:    f000f9d7    ....    BL       get_gpio_mcu_data_addr ; 0x80013e4
        0x08001036:    4607        .F      MOV      r7,r0
        0x08001038:    4630        0F      MOV      r0,r6
        0x0800103a:    f000f9db    ....    BL       get_gpio_mcu_data_pos ; 0x80013f4
        0x0800103e:    4084        .@      LSLS     r4,r4,r0
        0x08001040:    4085        .@      LSLS     r5,r5,r0
        0x08001042:    6838        8h      LDR      r0,[r7,#0]
        0x08001044:    43a8        .C      BICS     r0,r0,r5
        0x08001046:    4320         C      ORRS     r0,r0,r4
        0x08001048:    6038        8`      STR      r0,[r7,#0]
        0x0800104a:    b001        ..      ADD      sp,sp,#4
        0x0800104c:    bdf0        ..      POP      {r4-r7,pc}
    set_gpio_aon_data
        0x0800104e:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x08001050:    4614        .F      MOV      r4,r2
        0x08001052:    460d        .F      MOV      r5,r1
        0x08001054:    f000f9d2    ....    BL       get_gpio_aon_data_addr ; 0x80013fc
        0x08001058:    7801        .x      LDRB     r1,[r0,#0]
        0x0800105a:    43a9        .C      BICS     r1,r1,r5
        0x0800105c:    4321        !C      ORRS     r1,r1,r4
        0x0800105e:    7001        .p      STRB     r1,[r0,#0]
        0x08001060:    bdb0        ..      POP      {r4,r5,r7,pc}
        0x08001062:    46c0        .F      MOV      r8,r8
    gpio_get_value
        0x08001064:    280c        .(      CMP      r0,#0xc
        0x08001066:    d201        ..      BCS      0x800106c ; gpio_get_value + 8
        0x08001068:    4601        .F      MOV      r1,r0
        0x0800106a:    e006        ..      B        0x800107a ; gpio_get_value + 22
        0x0800106c:    2110        .!      MOVS     r1,#0x10
        0x0800106e:    280c        .(      CMP      r0,#0xc
        0x08001070:    d003        ..      BEQ      0x800107a ; gpio_get_value + 22
        0x08001072:    2810        .(      CMP      r0,#0x10
        0x08001074:    d801        ..      BHI      0x800107a ; gpio_get_value + 22
        0x08001076:    b2c0        ..      UXTB     r0,r0
        0x08001078:    1e41        A.      SUBS     r1,r0,#1
        0x0800107a:    b2c8        ..      UXTB     r0,r1
        0x0800107c:    4902        .I      LDR      r1,[pc,#8] ; [0x8001088] = 0x40104000
        0x0800107e:    6809        .h      LDR      r1,[r1,#0]
        0x08001080:    40c1        .@      LSRS     r1,r1,r0
        0x08001082:    2001        .       MOVS     r0,#1
        0x08001084:    4008        .@      ANDS     r0,r0,r1
        0x08001086:    4770        pG      BX       lr
    $d.1
    __arm_cp.5_0
        0x08001088:    40104000    .@.@    DCD    1074806784
    $t.2
    gpio_set_value
        0x0800108c:    b580        ..      PUSH     {r7,lr}
        0x0800108e:    460a        .F      MOV      r2,r1
        0x08001090:    2809        .(      CMP      r0,#9
        0x08001092:    d804        ..      BHI      0x800109e ; gpio_set_value + 18
        0x08001094:    2101        .!      MOVS     r1,#1
        0x08001096:    400a        .@      ANDS     r2,r2,r1
        0x08001098:    f7ffffc6    ....    BL       set_gpio_mcu_data ; 0x8001028
        0x0800109c:    bd80        ..      POP      {r7,pc}
        0x0800109e:    2810        .(      CMP      r0,#0x10
        0x080010a0:    d803        ..      BHI      0x80010aa ; gpio_set_value + 30
        0x080010a2:    2101        .!      MOVS     r1,#1
        0x080010a4:    400a        .@      ANDS     r2,r2,r1
        0x080010a6:    f7ffffd2    ....    BL       set_gpio_aon_data ; 0x800104e
        0x080010aa:    bd80        ..      POP      {r7,pc}
    gpio_direction_input
        0x080010ac:    b510        ..      PUSH     {r4,lr}
        0x080010ae:    2400        .$      MOVS     r4,#0
        0x080010b0:    4621        !F      MOV      r1,r4
        0x080010b2:    f7ffffa6    ....    BL       gpio_set_direction ; 0x8001002
        0x080010b6:    4620         F      MOV      r0,r4
        0x080010b8:    bd10        ..      POP      {r4,pc}
    gpio_direction_output
        0x080010ba:    b510        ..      PUSH     {r4,lr}
        0x080010bc:    4604        .F      MOV      r4,r0
        0x080010be:    b2c9        ..      UXTB     r1,r1
        0x080010c0:    f7ffffe4    ....    BL       gpio_set_value ; 0x800108c
        0x080010c4:    2101        .!      MOVS     r1,#1
        0x080010c6:    4620         F      MOV      r0,r4
        0x080010c8:    f7ffff9b    ....    BL       gpio_set_direction ; 0x8001002
        0x080010cc:    2000        .       MOVS     r0,#0
        0x080010ce:    bd10        ..      POP      {r4,pc}
    gpio_set_pinmux
        0x080010d0:    b580        ..      PUSH     {r7,lr}
        0x080010d2:    2809        .(      CMP      r0,#9
        0x080010d4:    d802        ..      BHI      0x80010dc ; gpio_set_pinmux + 12
        0x080010d6:    f000f807    ....    BL       set_gpio_mcu_sel ; 0x80010e8
        0x080010da:    bd80        ..      POP      {r7,pc}
        0x080010dc:    2810        .(      CMP      r0,#0x10
        0x080010de:    d801        ..      BHI      0x80010e4 ; gpio_set_pinmux + 20
        0x080010e0:    f000f812    ....    BL       set_gpio_aon_sel ; 0x8001108
        0x080010e4:    bd80        ..      POP      {r7,pc}
        0x080010e6:    46c0        .F      MOV      r8,r8
    set_gpio_mcu_sel
        0x080010e8:    b2c0        ..      UXTB     r0,r0
        0x080010ea:    2201        ."      MOVS     r2,#1
        0x080010ec:    4082        .@      LSLS     r2,r2,r0
        0x080010ee:    4805        .H      LDR      r0,[pc,#20] ; [0x8001104] = 0x40105034
        0x080010f0:    2901        .)      CMP      r1,#1
        0x080010f2:    d103        ..      BNE      0x80010fc ; set_gpio_mcu_sel + 20
        0x080010f4:    6801        .h      LDR      r1,[r0,#0]
        0x080010f6:    4311        .C      ORRS     r1,r1,r2
        0x080010f8:    6001        .`      STR      r1,[r0,#0]
        0x080010fa:    4770        pG      BX       lr
        0x080010fc:    6801        .h      LDR      r1,[r0,#0]
        0x080010fe:    4391        .C      BICS     r1,r1,r2
        0x08001100:    6001        .`      STR      r1,[r0,#0]
        0x08001102:    4770        pG      BX       lr
    $d.3
    __arm_cp.10_0
        0x08001104:    40105034    4P.@    DCD    1074810932
    $t.4
    set_gpio_aon_sel
        0x08001108:    30f6        .0      ADDS     r0,r0,#0xf6
        0x0800110a:    b2c0        ..      UXTB     r0,r0
        0x0800110c:    2301        .#      MOVS     r3,#1
        0x0800110e:    4083        .@      LSLS     r3,r3,r0
        0x08001110:    4804        .H      LDR      r0,[pc,#16] ; [0x8001124] = 0x4010384a
        0x08001112:    7802        .x      LDRB     r2,[r0,#0]
        0x08001114:    2901        .)      CMP      r1,#1
        0x08001116:    d002        ..      BEQ      0x800111e ; set_gpio_aon_sel + 22
        0x08001118:    439a        .C      BICS     r2,r2,r3
        0x0800111a:    7002        .p      STRB     r2,[r0,#0]
        0x0800111c:    4770        pG      BX       lr
        0x0800111e:    431a        .C      ORRS     r2,r2,r3
        0x08001120:    7002        .p      STRB     r2,[r0,#0]
        0x08001122:    4770        pG      BX       lr
    $d.5
    __arm_cp.11_0
        0x08001124:    4010384a    J8.@    DCD    1074804810
    $t.6
    gpio_set_alternate_function
        0x08001128:    b510        ..      PUSH     {r4,lr}
        0x0800112a:    2810        .(      CMP      r0,#0x10
        0x0800112c:    d80c        ..      BHI      0x8001148 ; gpio_set_alternate_function + 32
        0x0800112e:    280c        .(      CMP      r0,#0xc
        0x08001130:    d00a        ..      BEQ      0x8001148 ; gpio_set_alternate_function + 32
        0x08001132:    460c        .F      MOV      r4,r1
        0x08001134:    f000f80c    ....    BL       get_iomux_sel_pos ; 0x8001150
        0x08001138:    4084        .@      LSLS     r4,r4,r0
        0x0800113a:    2103        .!      MOVS     r1,#3
        0x0800113c:    4081        .@      LSLS     r1,r1,r0
        0x0800113e:    4803        .H      LDR      r0,[pc,#12] ; [0x800114c] = 0x40105030
        0x08001140:    6802        .h      LDR      r2,[r0,#0]
        0x08001142:    438a        .C      BICS     r2,r2,r1
        0x08001144:    4322        "C      ORRS     r2,r2,r4
        0x08001146:    6002        .`      STR      r2,[r0,#0]
        0x08001148:    bd10        ..      POP      {r4,pc}
        0x0800114a:    46c0        .F      MOV      r8,r8
    $d.7
    __arm_cp.12_0
        0x0800114c:    40105030    0P.@    DCD    1074810928
    $t.8
    get_iomux_sel_pos
        0x08001150:    280c        .(      CMP      r0,#0xc
        0x08001152:    d900        ..      BLS      0x8001156 ; get_iomux_sel_pos + 6
        0x08001154:    1e40        @.      SUBS     r0,r0,#1
        0x08001156:    0640        @.      LSLS     r0,r0,#25
        0x08001158:    0e00        ..      LSRS     r0,r0,#24
        0x0800115a:    4770        pG      BX       lr
    gpio_set_analog_en
        0x0800115c:    b580        ..      PUSH     {r7,lr}
        0x0800115e:    2809        .(      CMP      r0,#9
        0x08001160:    d805        ..      BHI      0x800116e ; gpio_set_analog_en + 18
        0x08001162:    07c9        ..      LSLS     r1,r1,#31
        0x08001164:    0e4a        J.      LSRS     r2,r1,#25
        0x08001166:    2140        @!      MOVS     r1,#0x40
        0x08001168:    f7ffff5e    ..^.    BL       set_gpio_mcu_data ; 0x8001028
        0x0800116c:    bd80        ..      POP      {r7,pc}
        0x0800116e:    2810        .(      CMP      r0,#0x10
        0x08001170:    d804        ..      BHI      0x800117c ; gpio_set_analog_en + 32
        0x08001172:    07c9        ..      LSLS     r1,r1,#31
        0x08001174:    0e4a        J.      LSRS     r2,r1,#25
        0x08001176:    2140        @!      MOVS     r1,#0x40
        0x08001178:    f7ffff69    ..i.    BL       set_gpio_aon_data ; 0x800104e
        0x0800117c:    bd80        ..      POP      {r7,pc}
        0x0800117e:    46c0        .F      MOV      r8,r8
    gpio_set_rd_en
        0x08001180:    2301        .#      MOVS     r3,#1
        0x08001182:    4083        .@      LSLS     r3,r3,r0
        0x08001184:    4804        .H      LDR      r0,[pc,#16] ; [0x8001198] = 0x40104008
        0x08001186:    6802        .h      LDR      r2,[r0,#0]
        0x08001188:    2900        .)      CMP      r1,#0
        0x0800118a:    d002        ..      BEQ      0x8001192 ; gpio_set_rd_en + 18
        0x0800118c:    431a        .C      ORRS     r2,r2,r3
        0x0800118e:    6002        .`      STR      r2,[r0,#0]
        0x08001190:    4770        pG      BX       lr
        0x08001192:    439a        .C      BICS     r2,r2,r3
        0x08001194:    6002        .`      STR      r2,[r0,#0]
        0x08001196:    4770        pG      BX       lr
    $d.9
    __arm_cp.15_0
        0x08001198:    40104008    .@.@    DCD    1074806792
    $t.10
    gpio_set_pull_up
        0x0800119c:    b580        ..      PUSH     {r7,lr}
        0x0800119e:    2809        .(      CMP      r0,#9
        0x080011a0:    d805        ..      BHI      0x80011ae ; gpio_set_pull_up + 18
        0x080011a2:    07c9        ..      LSLS     r1,r1,#31
        0x080011a4:    0f4a        J.      LSRS     r2,r1,#29
        0x080011a6:    2104        .!      MOVS     r1,#4
        0x080011a8:    f7ffff3e    ..>.    BL       set_gpio_mcu_data ; 0x8001028
        0x080011ac:    bd80        ..      POP      {r7,pc}
        0x080011ae:    2810        .(      CMP      r0,#0x10
        0x080011b0:    d804        ..      BHI      0x80011bc ; gpio_set_pull_up + 32
        0x080011b2:    07c9        ..      LSLS     r1,r1,#31
        0x080011b4:    0f4a        J.      LSRS     r2,r1,#29
        0x080011b6:    2104        .!      MOVS     r1,#4
        0x080011b8:    f7ffff49    ..I.    BL       set_gpio_aon_data ; 0x800104e
        0x080011bc:    bd80        ..      POP      {r7,pc}
    gpio_set_pull_down
        0x080011be:    b580        ..      PUSH     {r7,lr}
        0x080011c0:    2809        .(      CMP      r0,#9
        0x080011c2:    d805        ..      BHI      0x80011d0 ; gpio_set_pull_down + 18
        0x080011c4:    07c9        ..      LSLS     r1,r1,#31
        0x080011c6:    0f0a        ..      LSRS     r2,r1,#28
        0x080011c8:    2108        .!      MOVS     r1,#8
        0x080011ca:    f7ffff2d    ..-.    BL       set_gpio_mcu_data ; 0x8001028
        0x080011ce:    bd80        ..      POP      {r7,pc}
        0x080011d0:    2810        .(      CMP      r0,#0x10
        0x080011d2:    d804        ..      BHI      0x80011de ; gpio_set_pull_down + 32
        0x080011d4:    07c9        ..      LSLS     r1,r1,#31
        0x080011d6:    0f0a        ..      LSRS     r2,r1,#28
        0x080011d8:    2108        .!      MOVS     r1,#8
        0x080011da:    f7ffff38    ..8.    BL       set_gpio_aon_data ; 0x800104e
        0x080011de:    bd80        ..      POP      {r7,pc}
    gpio_init
        0x080011e0:    b570        p.      PUSH     {r4-r6,lr}
        0x080011e2:    460d        .F      MOV      r5,r1
        0x080011e4:    4604        .F      MOV      r4,r0
        0x080011e6:    7808        .x      LDRB     r0,[r1,#0]
        0x080011e8:    2803        .(      CMP      r0,#3
        0x080011ea:    d001        ..      BEQ      0x80011f0 ; gpio_init + 16
        0x080011ec:    214f        O!      MOVS     r1,#0x4f
        0x080011ee:    e000        ..      B        0x80011f2 ; gpio_init + 18
        0x080011f0:    210f        .!      MOVS     r1,#0xf
        0x080011f2:    43c9        .C      MVNS     r1,r1
        0x080011f4:    1e42        B.      SUBS     r2,r0,#1
        0x080011f6:    1e53        S.      SUBS     r3,r2,#1
        0x080011f8:    419a        .A      SBCS     r2,r2,r3
        0x080011fa:    0052        R.      LSLS     r2,r2,#1
        0x080011fc:    1889        ..      ADDS     r1,r1,r2
        0x080011fe:    786a        jx      LDRB     r2,[r5,#1]
        0x08001200:    1e53        S.      SUBS     r3,r2,#1
        0x08001202:    425e        ^B      RSBS     r6,r3,#0
        0x08001204:    415e        ^A      ADCS     r6,r6,r3
        0x08001206:    00b3        ..      LSLS     r3,r6,#2
        0x08001208:    18c9        ..      ADDS     r1,r1,r3
        0x0800120a:    1e92        ..      SUBS     r2,r2,#2
        0x0800120c:    4253        SB      RSBS     r3,r2,#0
        0x0800120e:    4153        SA      ADCS     r3,r3,r2
        0x08001210:    00da        ..      LSLS     r2,r3,#3
        0x08001212:    188e        ..      ADDS     r6,r1,r2
        0x08001214:    2c09        .,      CMP      r4,#9
        0x08001216:    d80b        ..      BHI      0x8001230 ; gpio_init + 80
        0x08001218:    1e81        ..      SUBS     r1,r0,#2
        0x0800121a:    1e48        H.      SUBS     r0,r1,#1
        0x0800121c:    4181        .A      SBCS     r1,r1,r0
        0x0800121e:    4620         F      MOV      r0,r4
        0x08001220:    f7ffff62    ..b.    BL       set_gpio_mcu_sel ; 0x80010e8
        0x08001224:    b2f2        ..      UXTB     r2,r6
        0x08001226:    21ff        .!      MOVS     r1,#0xff
        0x08001228:    4620         F      MOV      r0,r4
        0x0800122a:    f7fffefd    ....    BL       set_gpio_mcu_data ; 0x8001028
        0x0800122e:    e00c        ..      B        0x800124a ; gpio_init + 106
        0x08001230:    2c10        .,      CMP      r4,#0x10
        0x08001232:    d814        ..      BHI      0x800125e ; gpio_init + 126
        0x08001234:    1e81        ..      SUBS     r1,r0,#2
        0x08001236:    1e48        H.      SUBS     r0,r1,#1
        0x08001238:    4181        .A      SBCS     r1,r1,r0
        0x0800123a:    4620         F      MOV      r0,r4
        0x0800123c:    f7ffff64    ..d.    BL       set_gpio_aon_sel ; 0x8001108
        0x08001240:    b2f2        ..      UXTB     r2,r6
        0x08001242:    21ff        .!      MOVS     r1,#0xff
        0x08001244:    4620         F      MOV      r0,r4
        0x08001246:    f7ffff02    ....    BL       set_gpio_aon_data ; 0x800104e
        0x0800124a:    7828        (x      LDRB     r0,[r5,#0]
        0x0800124c:    2600        .&      MOVS     r6,#0
        0x0800124e:    2802        .(      CMP      r0,#2
        0x08001250:    d103        ..      BNE      0x800125a ; gpio_init + 122
        0x08001252:    78a9        .x      LDRB     r1,[r5,#2]
        0x08001254:    4620         F      MOV      r0,r4
        0x08001256:    f7ffff67    ..g.    BL       gpio_set_alternate_function ; 0x8001128
        0x0800125a:    4630        0F      MOV      r0,r6
        0x0800125c:    bd70        p.      POP      {r4-r6,pc}
        0x0800125e:    2001        .       MOVS     r0,#1
        0x08001260:    bd70        p.      POP      {r4-r6,pc}
        0x08001262:    46c0        .F      MOV      r8,r8
    gpio_set_irq_type
        0x08001264:    b510        ..      PUSH     {r4,lr}
        0x08001266:    460c        .F      MOV      r4,r1
        0x08001268:    f000f83a    ..:.    BL       gpio_pin_to_num ; 0x80012e0
        0x0800126c:    1e61        a.      SUBS     r1,r4,#1
        0x0800126e:    2904        .)      CMP      r1,#4
        0x08001270:    d832        2.      BHI      0x80012d8 ; gpio_set_irq_type + 116
        0x08001272:    46c0        .F      MOV      r8,r8
        0x08001274:    4479        yD      ADD      r1,r1,pc
        0x08001276:    7909        .y      LDRB     r1,[r1,#4]
        0x08001278:    0049        I.      LSLS     r1,r1,#1
        0x0800127a:    448f        .D      ADD      pc,pc,r1
    $d.11
        0x0800127c:    19100802    ....    DCD    420481026
        0x08001280:    0024        $.      DCW    36
    $t.12
        0x08001282:    2101        .!      MOVS     r1,#1
        0x08001284:    4081        .@      LSLS     r1,r1,r0
        0x08001286:    4815        .H      LDR      r0,[pc,#84] ; [0x80012dc] = 0x40104034
        0x08001288:    4602        .F      MOV      r2,r0
        0x0800128a:    3a0c        .:      SUBS     r2,r2,#0xc
        0x0800128c:    e015        ..      B        0x80012ba ; gpio_set_irq_type + 86
        0x0800128e:    2101        .!      MOVS     r1,#1
        0x08001290:    4081        .@      LSLS     r1,r1,r0
        0x08001292:    4812        .H      LDR      r0,[pc,#72] ; [0x80012dc] = 0x40104034
        0x08001294:    4602        .F      MOV      r2,r0
        0x08001296:    3a0c        .:      SUBS     r2,r2,#0xc
        0x08001298:    6011        .`      STR      r1,[r2,#0]
        0x0800129a:    6001        .`      STR      r1,[r0,#0]
        0x0800129c:    e010        ..      B        0x80012c0 ; gpio_set_irq_type + 92
        0x0800129e:    2101        .!      MOVS     r1,#1
        0x080012a0:    4081        .@      LSLS     r1,r1,r0
        0x080012a2:    480e        .H      LDR      r0,[pc,#56] ; [0x80012dc] = 0x40104034
        0x080012a4:    1f02        ..      SUBS     r2,r0,#4
        0x080012a6:    380c        .8      SUBS     r0,r0,#0xc
        0x080012a8:    6001        .`      STR      r1,[r0,#0]
        0x080012aa:    0408        ..      LSLS     r0,r1,#16
        0x080012ac:    6010        .`      STR      r0,[r2,#0]
        0x080012ae:    bd10        ..      POP      {r4,pc}
        0x080012b0:    2101        .!      MOVS     r1,#1
        0x080012b2:    4081        .@      LSLS     r1,r1,r0
        0x080012b4:    4809        .H      LDR      r0,[pc,#36] ; [0x80012dc] = 0x40104034
        0x080012b6:    4602        .F      MOV      r2,r0
        0x080012b8:    3a08        .:      SUBS     r2,r2,#8
        0x080012ba:    6011        .`      STR      r1,[r2,#0]
        0x080012bc:    1f02        ..      SUBS     r2,r0,#4
        0x080012be:    6011        .`      STR      r1,[r2,#0]
        0x080012c0:    0409        ..      LSLS     r1,r1,#16
        0x080012c2:    6001        .`      STR      r1,[r0,#0]
        0x080012c4:    bd10        ..      POP      {r4,pc}
        0x080012c6:    2101        .!      MOVS     r1,#1
        0x080012c8:    4081        .@      LSLS     r1,r1,r0
        0x080012ca:    4804        .H      LDR      r0,[pc,#16] ; [0x80012dc] = 0x40104034
        0x080012cc:    4602        .F      MOV      r2,r0
        0x080012ce:    3a08        .:      SUBS     r2,r2,#8
        0x080012d0:    6011        .`      STR      r1,[r2,#0]
        0x080012d2:    6001        .`      STR      r1,[r0,#0]
        0x080012d4:    0409        ..      LSLS     r1,r1,#16
        0x080012d6:    6001        .`      STR      r1,[r0,#0]
        0x080012d8:    bd10        ..      POP      {r4,pc}
        0x080012da:    46c0        .F      MOV      r8,r8
    $d.13
    __arm_cp.19_0
        0x080012dc:    40104034    4@.@    DCD    1074806836
    $t.14
    gpio_pin_to_num
        0x080012e0:    280b        .(      CMP      r0,#0xb
        0x080012e2:    d900        ..      BLS      0x80012e6 ; gpio_pin_to_num + 6
        0x080012e4:    1e40        @.      SUBS     r0,r0,#1
        0x080012e6:    4770        pG      BX       lr
    gpio_irq_hdl
        0x080012e8:    b580        ..      PUSH     {r7,lr}
        0x080012ea:    0080        ..      LSLS     r0,r0,#2
        0x080012ec:    4902        .I      LDR      r1,[pc,#8] ; [0x80012f8] = 0x20001580
        0x080012ee:    5808        .X      LDR      r0,[r1,r0]
        0x080012f0:    2800        .(      CMP      r0,#0
        0x080012f2:    d000        ..      BEQ      0x80012f6 ; gpio_irq_hdl + 14
        0x080012f4:    4780        .G      BLX      r0
        0x080012f6:    bd80        ..      POP      {r7,pc}
    $d.15
    __arm_cp.21_0
        0x080012f8:    20001580    ...     DCD    536876416
    $t.16
    gpio_isr
        0x080012fc:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x080012fe:    4808        .H      LDR      r0,[pc,#32] ; [0x8001320] = 0x40104038
        0x08001300:    6805        .h      LDR      r5,[r0,#0]
        0x08001302:    2400        .$      MOVS     r4,#0
        0x08001304:    e004        ..      B        0x8001310 ; gpio_isr + 20
        0x08001306:    1c64        d.      ADDS     r4,r4,#1
        0x08001308:    0428        (.      LSLS     r0,r5,#16
        0x0800130a:    0c45        E.      LSRS     r5,r0,#17
        0x0800130c:    2c10        .,      CMP      r4,#0x10
        0x0800130e:    d005        ..      BEQ      0x800131c ; gpio_isr + 32
        0x08001310:    07e8        ..      LSLS     r0,r5,#31
        0x08001312:    d0f8        ..      BEQ      0x8001306 ; gpio_isr + 10
        0x08001314:    4620         F      MOV      r0,r4
        0x08001316:    f7ffffe7    ....    BL       gpio_irq_hdl ; 0x80012e8
        0x0800131a:    e7f4        ..      B        0x8001306 ; gpio_isr + 10
        0x0800131c:    bdb0        ..      POP      {r4,r5,r7,pc}
        0x0800131e:    46c0        .F      MOV      r8,r8
    $d.17
    __arm_cp.22_0
        0x08001320:    40104038    8@.@    DCD    1074806840
    $t.18
    gpio_irq_set_hdl
        0x08001324:    b510        ..      PUSH     {r4,lr}
        0x08001326:    460c        .F      MOV      r4,r1
        0x08001328:    f7ffffda    ....    BL       gpio_pin_to_num ; 0x80012e0
        0x0800132c:    0080        ..      LSLS     r0,r0,#2
        0x0800132e:    4901        .I      LDR      r1,[pc,#4] ; [0x8001334] = 0x20001580
        0x08001330:    500c        .P      STR      r4,[r1,r0]
        0x08001332:    bd10        ..      POP      {r4,pc}
    $d.19
    __arm_cp.23_0
        0x08001334:    20001580    ...     DCD    536876416
    $t.20
    gpio_irq_enable
        0x08001338:    b580        ..      PUSH     {r7,lr}
        0x0800133a:    f7ffffd1    ....    BL       gpio_pin_to_num ; 0x80012e0
        0x0800133e:    2101        .!      MOVS     r1,#1
        0x08001340:    4081        .@      LSLS     r1,r1,r0
        0x08001342:    4801        .H      LDR      r0,[pc,#4] ; [0x8001348] = 0x40104020
        0x08001344:    6001        .`      STR      r1,[r0,#0]
        0x08001346:    bd80        ..      POP      {r7,pc}
    $d.21
    __arm_cp.24_0
        0x08001348:    40104020     @.@    DCD    1074806816
    $t.22
    gpio_irq_disable
        0x0800134c:    b580        ..      PUSH     {r7,lr}
        0x0800134e:    f7ffffc7    ....    BL       gpio_pin_to_num ; 0x80012e0
        0x08001352:    2101        .!      MOVS     r1,#1
        0x08001354:    4081        .@      LSLS     r1,r1,r0
        0x08001356:    4801        .H      LDR      r0,[pc,#4] ; [0x800135c] = 0x40104024
        0x08001358:    6001        .`      STR      r1,[r0,#0]
        0x0800135a:    bd80        ..      POP      {r7,pc}
    $d.23
    __arm_cp.25_0
        0x0800135c:    40104024    $@.@    DCD    1074806820
    $t.24
    gpio_irq_clr_flag
        0x08001360:    b580        ..      PUSH     {r7,lr}
        0x08001362:    f7ffffbd    ....    BL       gpio_pin_to_num ; 0x80012e0
        0x08001366:    2101        .!      MOVS     r1,#1
        0x08001368:    4081        .@      LSLS     r1,r1,r0
        0x0800136a:    4801        .H      LDR      r0,[pc,#4] ; [0x8001370] = 0x40104038
        0x0800136c:    6001        .`      STR      r1,[r0,#0]
        0x0800136e:    bd80        ..      POP      {r7,pc}
    $d.25
    __arm_cp.26_0
        0x08001370:    40104038    8@.@    DCD    1074806840
    $t.26
    gpio_irq_get_status
        0x08001374:    b510        ..      PUSH     {r4,lr}
        0x08001376:    4904        .I      LDR      r1,[pc,#16] ; [0x8001388] = 0x40104038
        0x08001378:    680c        .h      LDR      r4,[r1,#0]
        0x0800137a:    f7ffffb1    ....    BL       gpio_pin_to_num ; 0x80012e0
        0x0800137e:    40c4        .@      LSRS     r4,r4,r0
        0x08001380:    2001        .       MOVS     r0,#1
        0x08001382:    4020         @      ANDS     r0,r0,r4
        0x08001384:    bd10        ..      POP      {r4,pc}
        0x08001386:    46c0        .F      MOV      r8,r8
    $d.27
    __arm_cp.27_0
        0x08001388:    40104038    8@.@    DCD    1074806840
    $t.28
    gpio_irq_rise_get_status
        0x0800138c:    b510        ..      PUSH     {r4,lr}
        0x0800138e:    4904        .I      LDR      r1,[pc,#16] ; [0x80013a0] = 0x40104038
        0x08001390:    680c        .h      LDR      r4,[r1,#0]
        0x08001392:    f7ffffa5    ....    BL       gpio_pin_to_num ; 0x80012e0
        0x08001396:    40c4        .@      LSRS     r4,r4,r0
        0x08001398:    03e0        ..      LSLS     r0,r4,#15
        0x0800139a:    0fc0        ..      LSRS     r0,r0,#31
        0x0800139c:    bd10        ..      POP      {r4,pc}
        0x0800139e:    46c0        .F      MOV      r8,r8
    $d.29
    __arm_cp.28_0
        0x080013a0:    40104038    8@.@    DCD    1074806840
    $t.30
    gpio_toggle_init
        0x080013a4:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x080013a6:    2810        .(      CMP      r0,#0x10
        0x080013a8:    d808        ..      BHI      0x80013bc ; gpio_toggle_init + 24
        0x080013aa:    4604        .F      MOV      r4,r0
        0x080013ac:    2501        .%      MOVS     r5,#1
        0x080013ae:    4629        )F      MOV      r1,r5
        0x080013b0:    f7fffe8e    ....    BL       gpio_set_pinmux ; 0x80010d0
        0x080013b4:    4620         F      MOV      r0,r4
        0x080013b6:    4629        )F      MOV      r1,r5
        0x080013b8:    f7fffe23    ..#.    BL       gpio_set_direction ; 0x8001002
        0x080013bc:    bdb0        ..      POP      {r4,r5,r7,pc}
    gpio_toggle
        0x080013be:    b510        ..      PUSH     {r4,lr}
        0x080013c0:    2810        .(      CMP      r0,#0x10
        0x080013c2:    d807        ..      BHI      0x80013d4 ; gpio_toggle + 22
        0x080013c4:    4604        .F      MOV      r4,r0
        0x080013c6:    f000f806    ....    BL       gpio_get_output_value ; 0x80013d6
        0x080013ca:    2101        .!      MOVS     r1,#1
        0x080013cc:    4041        A@      EORS     r1,r1,r0
        0x080013ce:    4620         F      MOV      r0,r4
        0x080013d0:    f7fffe5c    ..\.    BL       gpio_set_value ; 0x800108c
        0x080013d4:    bd10        ..      POP      {r4,pc}
    gpio_get_output_value
        0x080013d6:    b580        ..      PUSH     {r7,lr}
        0x080013d8:    f7fffdfb    ....    BL       get_gpio_data ; 0x8000fd2
        0x080013dc:    2101        .!      MOVS     r1,#1
        0x080013de:    4008        .@      ANDS     r0,r0,r1
        0x080013e0:    bd80        ..      POP      {r7,pc}
        0x080013e2:    46c0        .F      MOV      r8,r8
    get_gpio_mcu_data_addr
        0x080013e4:    21fc        .!      MOVS     r1,#0xfc
        0x080013e6:    4001        .@      ANDS     r1,r1,r0
        0x080013e8:    4801        .H      LDR      r0,[pc,#4] ; [0x80013f0] = 0x4010503c
        0x080013ea:    1808        ..      ADDS     r0,r1,r0
        0x080013ec:    4770        pG      BX       lr
        0x080013ee:    46c0        .F      MOV      r8,r8
    $d.31
    __arm_cp.32_0
        0x080013f0:    4010503c    <P.@    DCD    1074810940
    $t.32
    get_gpio_mcu_data_pos
        0x080013f4:    0780        ..      LSLS     r0,r0,#30
        0x080013f6:    0ec0        ..      LSRS     r0,r0,#27
        0x080013f8:    4770        pG      BX       lr
        0x080013fa:    46c0        .F      MOV      r8,r8
    get_gpio_aon_data_addr
        0x080013fc:    4901        .I      LDR      r1,[pc,#4] ; [0x8001404] = 0x40103844
        0x080013fe:    1840        @.      ADDS     r0,r0,r1
        0x08001400:    4770        pG      BX       lr
        0x08001402:    46c0        .F      MOV      r8,r8
    $d.33
    __arm_cp.34_0
        0x08001404:    40103844    D8.@    DCD    1074804804
    $t
    .text
    __aeabi_uidiv
    __aeabi_uidivmod
        0x08001408:    b570        p.      PUSH     {r4-r6,lr}
        0x0800140a:    4604        .F      MOV      r4,r0
        0x0800140c:    2900        .)      CMP      r1,#0
        0x0800140e:    d003        ..      BEQ      0x8001418 ; __aeabi_uidiv + 16
        0x08001410:    2000        .       MOVS     r0,#0
        0x08001412:    2220         "      MOVS     r2,#0x20
        0x08001414:    2301        .#      MOVS     r3,#1
        0x08001416:    e010        ..      B        0x800143a ; __aeabi_uidiv + 50
        0x08001418:    2800        .(      CMP      r0,#0
        0x0800141a:    d001        ..      BEQ      0x8001420 ; __aeabi_uidiv + 24
        0x0800141c:    2000        .       MOVS     r0,#0
        0x0800141e:    43c0        .C      MVNS     r0,r0
        0x08001420:    46c0        .F      MOV      r8,r8
        0x08001422:    46c0        .F      MOV      r8,r8
        0x08001424:    e00d        ..      B        0x8001442 ; __aeabi_uidiv + 58
        0x08001426:    4625        %F      MOV      r5,r4
        0x08001428:    40d5        .@      LSRS     r5,r5,r2
        0x0800142a:    428d        .B      CMP      r5,r1
        0x0800142c:    d305        ..      BCC      0x800143a ; __aeabi_uidiv + 50
        0x0800142e:    460d        .F      MOV      r5,r1
        0x08001430:    4095        .@      LSLS     r5,r5,r2
        0x08001432:    1b64        d.      SUBS     r4,r4,r5
        0x08001434:    461d        .F      MOV      r5,r3
        0x08001436:    4095        .@      LSLS     r5,r5,r2
        0x08001438:    1940        @.      ADDS     r0,r0,r5
        0x0800143a:    4615        .F      MOV      r5,r2
        0x0800143c:    1e52        R.      SUBS     r2,r2,#1
        0x0800143e:    2d00        .-      CMP      r5,#0
        0x08001440:    dcf1        ..      BGT      0x8001426 ; __aeabi_uidiv + 30
        0x08001442:    4621        !F      MOV      r1,r4
        0x08001444:    bd70        p.      POP      {r4-r6,pc}
    .text
    __aeabi_uldivmod
        0x08001446:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08001448:    b41f        ..      PUSH     {r0-r4}
        0x0800144a:    4606        .F      MOV      r6,r0
        0x0800144c:    2000        .       MOVS     r0,#0
        0x0800144e:    b082        ..      SUB      sp,sp,#8
        0x08001450:    4605        .F      MOV      r5,r0
        0x08001452:    2440        @$      MOVS     r4,#0x40
        0x08001454:    9101        ..      STR      r1,[sp,#4]
        0x08001456:    9000        ..      STR      r0,[sp,#0]
        0x08001458:    e01b        ..      B        0x8001492 ; __aeabi_uldivmod + 76
        0x0800145a:    9901        ..      LDR      r1,[sp,#4]
        0x0800145c:    4622        "F      MOV      r2,r4
        0x0800145e:    460f        .F      MOV      r7,r1
        0x08001460:    4630        0F      MOV      r0,r6
        0x08001462:    f000f843    ..C.    BL       __aeabi_llsr ; 0x80014ec
        0x08001466:    9a04        ..      LDR      r2,[sp,#0x10]
        0x08001468:    9b05        ..      LDR      r3,[sp,#0x14]
        0x0800146a:    1a80        ..      SUBS     r0,r0,r2
        0x0800146c:    4199        .A      SBCS     r1,r1,r3
        0x0800146e:    d310        ..      BCC      0x8001492 ; __aeabi_uldivmod + 76
        0x08001470:    4610        .F      MOV      r0,r2
        0x08001472:    4619        .F      MOV      r1,r3
        0x08001474:    4622        "F      MOV      r2,r4
        0x08001476:    f000f829    ..).    BL       __aeabi_llsl ; 0x80014cc
        0x0800147a:    1a36        6.      SUBS     r6,r6,r0
        0x0800147c:    418f        .A      SBCS     r7,r7,r1
        0x0800147e:    9701        ..      STR      r7,[sp,#4]
        0x08001480:    4622        "F      MOV      r2,r4
        0x08001482:    2001        .       MOVS     r0,#1
        0x08001484:    2100        .!      MOVS     r1,#0
        0x08001486:    9f00        ..      LDR      r7,[sp,#0]
        0x08001488:    f000f820    .. .    BL       __aeabi_llsl ; 0x80014cc
        0x0800148c:    1838        8.      ADDS     r0,r7,r0
        0x0800148e:    414d        MA      ADCS     r5,r5,r1
        0x08001490:    9000        ..      STR      r0,[sp,#0]
        0x08001492:    4620         F      MOV      r0,r4
        0x08001494:    1e64        d.      SUBS     r4,r4,#1
        0x08001496:    2800        .(      CMP      r0,#0
        0x08001498:    dcdf        ..      BGT      0x800145a ; __aeabi_uldivmod + 20
        0x0800149a:    9b01        ..      LDR      r3,[sp,#4]
        0x0800149c:    9800        ..      LDR      r0,[sp,#0]
        0x0800149e:    4629        )F      MOV      r1,r5
        0x080014a0:    4632        2F      MOV      r2,r6
        0x080014a2:    b007        ..      ADD      sp,sp,#0x1c
        0x080014a4:    bdf0        ..      POP      {r4-r7,pc}
        0x080014a6:    0000        ..      MOVS     r0,r0
    .text
    __scatterload
    __scatterload_rt2
        0x080014a8:    4c06        .L      LDR      r4,[pc,#24] ; [0x80014c4] = 0x8001a8c
        0x080014aa:    2501        .%      MOVS     r5,#1
        0x080014ac:    4e06        .N      LDR      r6,[pc,#24] ; [0x80014c8] = 0x8001abc
        0x080014ae:    e005        ..      B        0x80014bc ; __scatterload + 20
        0x080014b0:    68e3        .h      LDR      r3,[r4,#0xc]
        0x080014b2:    cc07        ..      LDM      r4!,{r0-r2}
        0x080014b4:    432b        +C      ORRS     r3,r3,r5
        0x080014b6:    3c0c        .<      SUBS     r4,r4,#0xc
        0x080014b8:    4798        .G      BLX      r3
        0x080014ba:    3410        .4      ADDS     r4,r4,#0x10
        0x080014bc:    42b4        .B      CMP      r4,r6
        0x080014be:    d3f7        ..      BCC      0x80014b0 ; __scatterload + 8
        0x080014c0:    f7fefe82    ....    BL       __main_after_scatterload ; 0x80001c8
    $d
        0x080014c4:    08001a8c    ....    DCD    134224524
        0x080014c8:    08001abc    ....    DCD    134224572
    $t
    .text
    __aeabi_llsl
    _ll_shift_l
        0x080014cc:    b510        ..      PUSH     {r4,lr}
        0x080014ce:    2a20         *      CMP      r2,#0x20
        0x080014d0:    db04        ..      BLT      0x80014dc ; __aeabi_llsl + 16
        0x080014d2:    4601        .F      MOV      r1,r0
        0x080014d4:    3a20         :      SUBS     r2,r2,#0x20
        0x080014d6:    4091        .@      LSLS     r1,r1,r2
        0x080014d8:    2000        .       MOVS     r0,#0
        0x080014da:    bd10        ..      POP      {r4,pc}
        0x080014dc:    4091        .@      LSLS     r1,r1,r2
        0x080014de:    2320         #      MOVS     r3,#0x20
        0x080014e0:    1a9c        ..      SUBS     r4,r3,r2
        0x080014e2:    4603        .F      MOV      r3,r0
        0x080014e4:    40e3        .@      LSRS     r3,r3,r4
        0x080014e6:    4319        .C      ORRS     r1,r1,r3
        0x080014e8:    4090        .@      LSLS     r0,r0,r2
        0x080014ea:    bd10        ..      POP      {r4,pc}
    .text
    __aeabi_llsr
    _ll_ushift_r
        0x080014ec:    b510        ..      PUSH     {r4,lr}
        0x080014ee:    2a20         *      CMP      r2,#0x20
        0x080014f0:    db04        ..      BLT      0x80014fc ; __aeabi_llsr + 16
        0x080014f2:    4608        .F      MOV      r0,r1
        0x080014f4:    3a20         :      SUBS     r2,r2,#0x20
        0x080014f6:    40d0        .@      LSRS     r0,r0,r2
        0x080014f8:    2100        .!      MOVS     r1,#0
        0x080014fa:    bd10        ..      POP      {r4,pc}
        0x080014fc:    460b        .F      MOV      r3,r1
        0x080014fe:    40d3        .@      LSRS     r3,r3,r2
        0x08001500:    40d0        .@      LSRS     r0,r0,r2
        0x08001502:    2420         $      MOVS     r4,#0x20
        0x08001504:    1aa2        ..      SUBS     r2,r4,r2
        0x08001506:    4091        .@      LSLS     r1,r1,r2
        0x08001508:    4308        .C      ORRS     r0,r0,r1
        0x0800150a:    4619        .F      MOV      r1,r3
        0x0800150c:    bd10        ..      POP      {r4,pc}
        0x0800150e:    0000        ..      MOVS     r0,r0
    $t.79
    dcdc_vout_increase
        0x08001510:    4803        .H      LDR      r0,[pc,#12] ; [0x8001520] = 0x40103456
        0x08001512:    7801        .x      LDRB     r1,[r0,#0]
        0x08001514:    22f0        ."      MOVS     r2,#0xf0
        0x08001516:    400a        .@      ANDS     r2,r2,r1
        0x08001518:    320a        .2      ADDS     r2,r2,#0xa
        0x0800151a:    7002        .p      STRB     r2,[r0,#0]
        0x0800151c:    4770        pG      BX       lr
        0x0800151e:    46c0        .F      MOV      r8,r8
    $d.80
    __arm_cp.40_0
        0x08001520:    40103456    V4.@    DCD    1074803798
    $t.4
    efuse_read_xtal_freq
        0x08001524:    4807        .H      LDR      r0,[pc,#28] ; [0x8001544] = 0x40103826
        0x08001526:    7f01        ..      LDRB     r1,[r0,#0x1c]
        0x08001528:    22fd        ."      MOVS     r2,#0xfd
        0x0800152a:    400a        .@      ANDS     r2,r2,r1
        0x0800152c:    7702        .w      STRB     r2,[r0,#0x1c]
        0x0800152e:    4906        .I      LDR      r1,[pc,#24] ; [0x8001548] = 0x40103801
        0x08001530:    2251        Q"      MOVS     r2,#0x51
        0x08001532:    700a        .p      STRB     r2,[r1,#0]
        0x08001534:    7802        .x      LDRB     r2,[r0,#0]
        0x08001536:    0792        ..      LSLS     r2,r2,#30
        0x08001538:    d5fc        ..      BPL      0x8001534 ; efuse_read_xtal_freq + 16
        0x0800153a:    7d49        I}      LDRB     r1,[r1,#0x15]
        0x0800153c:    2001        .       MOVS     r0,#1
        0x0800153e:    4008        .@      ANDS     r0,r0,r1
        0x08001540:    4770        pG      BX       lr
        0x08001542:    46c0        .F      MOV      r8,r8
    $d.5
    __arm_cp.2_0
        0x08001544:    40103826    &8.@    DCD    1074804774
    __arm_cp.2_1
        0x08001548:    40103801    .8.@    DCD    1074804737
    $t.85
    pmu_version_id_get
        0x0800154c:    4801        .H      LDR      r0,[pc,#4] ; [0x8001554] = 0x4010346d
        0x0800154e:    7800        .x      LDRB     r0,[r0,#0]
        0x08001550:    4770        pG      BX       lr
        0x08001552:    46c0        .F      MOV      r8,r8
    $d.86
    __arm_cp.43_0
        0x08001554:    4010346d    m4.@    DCD    1074803821
    $t
    $Ven$TT$L$$getUuid64
        0x08001558:    b403        ..      PUSH     {r0,r1}
        0x0800155a:    4801        .H      LDR      r0,[pc,#4] ; [0x8001560] = 0x20001011
        0x0800155c:    9001        ..      STR      r0,[sp,#4]
        0x0800155e:    bd01        ..      POP      {r0,pc}
    $d
        0x08001560:    20001011    ...     DCD    536875025
    $t
    i.__0printf$8
    __0printf$8
    __1printf$8
    __2printf
        0x08001564:    b40f        ..      PUSH     {r0-r3}
        0x08001566:    b510        ..      PUSH     {r4,lr}
        0x08001568:    a903        ..      ADD      r1,sp,#0xc
        0x0800156a:    4b04        .K      LDR      r3,[pc,#16] ; [0x800157c] = 0x20001001
        0x0800156c:    4a04        .J      LDR      r2,[pc,#16] ; [0x8001580] = 0x20001158
        0x0800156e:    9802        ..      LDR      r0,[sp,#8]
        0x08001570:    f000f818    ....    BL       _printf_core ; 0x80015a4
        0x08001574:    bc10        ..      POP      {r4}
        0x08001576:    bc08        ..      POP      {r3}
        0x08001578:    b004        ..      ADD      sp,sp,#0x10
        0x0800157a:    4718        .G      BX       r3
    $d
        0x0800157c:    20001001    ...     DCD    536875009
        0x08001580:    20001158    X..     DCD    536875352
    $t
    i.__scatterload_copy
    __scatterload_copy
        0x08001584:    e002        ..      B        0x800158c ; __scatterload_copy + 8
        0x08001586:    c808        ..      LDM      r0!,{r3}
        0x08001588:    1f12        ..      SUBS     r2,r2,#4
        0x0800158a:    c108        ..      STM      r1!,{r3}
        0x0800158c:    2a00        .*      CMP      r2,#0
        0x0800158e:    d1fa        ..      BNE      0x8001586 ; __scatterload_copy + 2
        0x08001590:    4770        pG      BX       lr
    i.__scatterload_null
    __scatterload_null
        0x08001592:    4770        pG      BX       lr
    i.__scatterload_zeroinit
    __scatterload_zeroinit
        0x08001594:    2000        .       MOVS     r0,#0
        0x08001596:    e001        ..      B        0x800159c ; __scatterload_zeroinit + 8
        0x08001598:    c101        ..      STM      r1!,{r0}
        0x0800159a:    1f12        ..      SUBS     r2,r2,#4
        0x0800159c:    2a00        .*      CMP      r2,#0
        0x0800159e:    d1fb        ..      BNE      0x8001598 ; __scatterload_zeroinit + 4
        0x080015a0:    4770        pG      BX       lr
        0x080015a2:    0000        ..      MOVS     r0,r0
    i._printf_core
    _printf_core
        0x080015a4:    b5ff        ..      PUSH     {r0-r7,lr}
        0x080015a6:    b091        ..      SUB      sp,sp,#0x44
        0x080015a8:    460f        .F      MOV      r7,r1
        0x080015aa:    4605        .F      MOV      r5,r0
        0x080015ac:    2600        .&      MOVS     r6,#0
        0x080015ae:    e006        ..      B        0x80015be ; _printf_core + 26
        0x080015b0:    2825        %(      CMP      r0,#0x25
        0x080015b2:    d00a        ..      BEQ      0x80015ca ; _printf_core + 38
        0x080015b4:    9a14        ..      LDR      r2,[sp,#0x50]
        0x080015b6:    9913        ..      LDR      r1,[sp,#0x4c]
        0x080015b8:    4790        .G      BLX      r2
        0x080015ba:    1c6d        m.      ADDS     r5,r5,#1
        0x080015bc:    1c76        v.      ADDS     r6,r6,#1
        0x080015be:    7828        (x      LDRB     r0,[r5,#0]
        0x080015c0:    2800        .(      CMP      r0,#0
        0x080015c2:    d1f5        ..      BNE      0x80015b0 ; _printf_core + 12
        0x080015c4:    4630        0F      MOV      r0,r6
        0x080015c6:    b015        ..      ADD      sp,sp,#0x54
        0x080015c8:    bdf0        ..      POP      {r4-r7,pc}
        0x080015ca:    2400        .$      MOVS     r4,#0
        0x080015cc:    9400        ..      STR      r4,[sp,#0]
        0x080015ce:    2101        .!      MOVS     r1,#1
        0x080015d0:    4af3        .J      LDR      r2,[pc,#972] ; [0x80019a0] = 0x12809
        0x080015d2:    9402        ..      STR      r4,[sp,#8]
        0x080015d4:    e000        ..      B        0x80015d8 ; _printf_core + 52
        0x080015d6:    4304        .C      ORRS     r4,r4,r0
        0x080015d8:    1c6d        m.      ADDS     r5,r5,#1
        0x080015da:    782b        +x      LDRB     r3,[r5,#0]
        0x080015dc:    4608        .F      MOV      r0,r1
        0x080015de:    3b20         ;      SUBS     r3,r3,#0x20
        0x080015e0:    4098        .@      LSLS     r0,r0,r3
        0x080015e2:    4210        .B      TST      r0,r2
        0x080015e4:    d1f7        ..      BNE      0x80015d6 ; _printf_core + 50
        0x080015e6:    7828        (x      LDRB     r0,[r5,#0]
        0x080015e8:    282a        *(      CMP      r0,#0x2a
        0x080015ea:    d00e        ..      BEQ      0x800160a ; _printf_core + 102
        0x080015ec:    2102        .!      MOVS     r1,#2
        0x080015ee:    7828        (x      LDRB     r0,[r5,#0]
        0x080015f0:    4602        .F      MOV      r2,r0
        0x080015f2:    3a30        0:      SUBS     r2,r2,#0x30
        0x080015f4:    2a09        .*      CMP      r2,#9
        0x080015f6:    d815        ..      BHI      0x8001624 ; _printf_core + 128
        0x080015f8:    9a00        ..      LDR      r2,[sp,#0]
        0x080015fa:    230a        .#      MOVS     r3,#0xa
        0x080015fc:    435a        ZC      MULS     r2,r3,r2
        0x080015fe:    3a30        0:      SUBS     r2,r2,#0x30
        0x08001600:    1880        ..      ADDS     r0,r0,r2
        0x08001602:    430c        .C      ORRS     r4,r4,r1
        0x08001604:    1c6d        m.      ADDS     r5,r5,#1
        0x08001606:    9000        ..      STR      r0,[sp,#0]
        0x08001608:    e7f1        ..      B        0x80015ee ; _printf_core + 74
        0x0800160a:    cf01        ..      LDM      r7!,{r0}
        0x0800160c:    9000        ..      STR      r0,[sp,#0]
        0x0800160e:    2800        .(      CMP      r0,#0
        0x08001610:    da05        ..      BGE      0x800161e ; _printf_core + 122
        0x08001612:    2001        .       MOVS     r0,#1
        0x08001614:    0340        @.      LSLS     r0,r0,#13
        0x08001616:    4304        .C      ORRS     r4,r4,r0
        0x08001618:    9800        ..      LDR      r0,[sp,#0]
        0x0800161a:    4240        @B      RSBS     r0,r0,#0
        0x0800161c:    9000        ..      STR      r0,[sp,#0]
        0x0800161e:    2002        .       MOVS     r0,#2
        0x08001620:    4304        .C      ORRS     r4,r4,r0
        0x08001622:    1c6d        m.      ADDS     r5,r5,#1
        0x08001624:    7828        (x      LDRB     r0,[r5,#0]
        0x08001626:    282e        .(      CMP      r0,#0x2e
        0x08001628:    d115        ..      BNE      0x8001656 ; _printf_core + 178
        0x0800162a:    2004        .       MOVS     r0,#4
        0x0800162c:    4304        .C      ORRS     r4,r4,r0
        0x0800162e:    7868        hx      LDRB     r0,[r5,#1]
        0x08001630:    1c6d        m.      ADDS     r5,r5,#1
        0x08001632:    282a        *(      CMP      r0,#0x2a
        0x08001634:    d10a        ..      BNE      0x800164c ; _printf_core + 168
        0x08001636:    cf01        ..      LDM      r7!,{r0}
        0x08001638:    1c6d        m.      ADDS     r5,r5,#1
        0x0800163a:    9002        ..      STR      r0,[sp,#8]
        0x0800163c:    e00b        ..      B        0x8001656 ; _printf_core + 178
        0x0800163e:    9902        ..      LDR      r1,[sp,#8]
        0x08001640:    220a        ."      MOVS     r2,#0xa
        0x08001642:    4351        QC      MULS     r1,r2,r1
        0x08001644:    3930        09      SUBS     r1,r1,#0x30
        0x08001646:    1840        @.      ADDS     r0,r0,r1
        0x08001648:    1c6d        m.      ADDS     r5,r5,#1
        0x0800164a:    9002        ..      STR      r0,[sp,#8]
        0x0800164c:    7828        (x      LDRB     r0,[r5,#0]
        0x0800164e:    4601        .F      MOV      r1,r0
        0x08001650:    3930        09      SUBS     r1,r1,#0x30
        0x08001652:    2909        .)      CMP      r1,#9
        0x08001654:    d9f3        ..      BLS      0x800163e ; _printf_core + 154
        0x08001656:    7828        (x      LDRB     r0,[r5,#0]
        0x08001658:    286c        l(      CMP      r0,#0x6c
        0x0800165a:    d010        ..      BEQ      0x800167e ; _printf_core + 218
        0x0800165c:    dc06        ..      BGT      0x800166c ; _printf_core + 200
        0x0800165e:    284c        L(      CMP      r0,#0x4c
        0x08001660:    d01a        ..      BEQ      0x8001698 ; _printf_core + 244
        0x08001662:    2868        h(      CMP      r0,#0x68
        0x08001664:    d00e        ..      BEQ      0x8001684 ; _printf_core + 224
        0x08001666:    286a        j(      CMP      r0,#0x6a
        0x08001668:    d117        ..      BNE      0x800169a ; _printf_core + 246
        0x0800166a:    e004        ..      B        0x8001676 ; _printf_core + 210
        0x0800166c:    2874        t(      CMP      r0,#0x74
        0x0800166e:    d013        ..      BEQ      0x8001698 ; _printf_core + 244
        0x08001670:    287a        z(      CMP      r0,#0x7a
        0x08001672:    d112        ..      BNE      0x800169a ; _printf_core + 246
        0x08001674:    e010        ..      B        0x8001698 ; _printf_core + 244
        0x08001676:    2001        .       MOVS     r0,#1
        0x08001678:    0540        @.      LSLS     r0,r0,#21
        0x0800167a:    4304        .C      ORRS     r4,r4,r0
        0x0800167c:    e00c        ..      B        0x8001698 ; _printf_core + 244
        0x0800167e:    2101        .!      MOVS     r1,#1
        0x08001680:    0509        ..      LSLS     r1,r1,#20
        0x08001682:    e001        ..      B        0x8001688 ; _printf_core + 228
        0x08001684:    2103        .!      MOVS     r1,#3
        0x08001686:    0509        ..      LSLS     r1,r1,#20
        0x08001688:    430c        .C      ORRS     r4,r4,r1
        0x0800168a:    7869        ix      LDRB     r1,[r5,#1]
        0x0800168c:    4281        .B      CMP      r1,r0
        0x0800168e:    d103        ..      BNE      0x8001698 ; _printf_core + 244
        0x08001690:    2001        .       MOVS     r0,#1
        0x08001692:    0500        ..      LSLS     r0,r0,#20
        0x08001694:    1824        $.      ADDS     r4,r4,r0
        0x08001696:    1c6d        m.      ADDS     r5,r5,#1
        0x08001698:    1c6d        m.      ADDS     r5,r5,#1
        0x0800169a:    7828        (x      LDRB     r0,[r5,#0]
        0x0800169c:    9003        ..      STR      r0,[sp,#0xc]
        0x0800169e:    286e        n(      CMP      r0,#0x6e
        0x080016a0:    d01e        ..      BEQ      0x80016e0 ; _printf_core + 316
        0x080016a2:    dc0c        ..      BGT      0x80016be ; _printf_core + 282
        0x080016a4:    2863        c(      CMP      r0,#0x63
        0x080016a6:    d031        1.      BEQ      0x800170c ; _printf_core + 360
        0x080016a8:    dc04        ..      BGT      0x80016b4 ; _printf_core + 272
        0x080016aa:    2800        .(      CMP      r0,#0
        0x080016ac:    d08a        ..      BEQ      0x80015c4 ; _printf_core + 32
        0x080016ae:    2858        X(      CMP      r0,#0x58
        0x080016b0:    d111        ..      BNE      0x80016d6 ; _printf_core + 306
        0x080016b2:    e0b2        ..      B        0x800181a ; _printf_core + 630
        0x080016b4:    2864        d(      CMP      r0,#0x64
        0x080016b6:    d07b        {.      BEQ      0x80017b0 ; _printf_core + 524
        0x080016b8:    2869        i(      CMP      r0,#0x69
        0x080016ba:    d10c        ..      BNE      0x80016d6 ; _printf_core + 306
        0x080016bc:    e078        x.      B        0x80017b0 ; _printf_core + 524
        0x080016be:    2873        s(      CMP      r0,#0x73
        0x080016c0:    d02d        -.      BEQ      0x800171e ; _printf_core + 378
        0x080016c2:    dc04        ..      BGT      0x80016ce ; _printf_core + 298
        0x080016c4:    286f        o(      CMP      r0,#0x6f
        0x080016c6:    d070        p.      BEQ      0x80017aa ; _printf_core + 518
        0x080016c8:    2870        p(      CMP      r0,#0x70
        0x080016ca:    d104        ..      BNE      0x80016d6 ; _printf_core + 306
        0x080016cc:    e0a7        ..      B        0x800181e ; _printf_core + 634
        0x080016ce:    2875        u(      CMP      r0,#0x75
        0x080016d0:    d06c        l.      BEQ      0x80017ac ; _printf_core + 520
        0x080016d2:    2878        x(      CMP      r0,#0x78
        0x080016d4:    d06b        k.      BEQ      0x80017ae ; _printf_core + 522
        0x080016d6:    9a14        ..      LDR      r2,[sp,#0x50]
        0x080016d8:    9913        ..      LDR      r1,[sp,#0x4c]
        0x080016da:    4790        .G      BLX      r2
        0x080016dc:    1c76        v.      ADDS     r6,r6,#1
        0x080016de:    e062        b.      B        0x80017a6 ; _printf_core + 514
        0x080016e0:    0260        `.      LSLS     r0,r4,#9
        0x080016e2:    0f40        @.      LSRS     r0,r0,#29
        0x080016e4:    2802        .(      CMP      r0,#2
        0x080016e6:    d007        ..      BEQ      0x80016f8 ; _printf_core + 340
        0x080016e8:    2803        .(      CMP      r0,#3
        0x080016ea:    d00a        ..      BEQ      0x8001702 ; _printf_core + 350
        0x080016ec:    2804        .(      CMP      r0,#4
        0x080016ee:    6838        8h      LDR      r0,[r7,#0]
        0x080016f0:    d00a        ..      BEQ      0x8001708 ; _printf_core + 356
        0x080016f2:    6006        .`      STR      r6,[r0,#0]
        0x080016f4:    1d3f        ?.      ADDS     r7,r7,#4
        0x080016f6:    e056        V.      B        0x80017a6 ; _printf_core + 514
        0x080016f8:    6838        8h      LDR      r0,[r7,#0]
        0x080016fa:    17f1        ..      ASRS     r1,r6,#31
        0x080016fc:    6006        .`      STR      r6,[r0,#0]
        0x080016fe:    6041        A`      STR      r1,[r0,#4]
        0x08001700:    e7f8        ..      B        0x80016f4 ; _printf_core + 336
        0x08001702:    6838        8h      LDR      r0,[r7,#0]
        0x08001704:    8006        ..      STRH     r6,[r0,#0]
        0x08001706:    e7f5        ..      B        0x80016f4 ; _printf_core + 336
        0x08001708:    7006        .p      STRB     r6,[r0,#0]
        0x0800170a:    e7f3        ..      B        0x80016f4 ; _printf_core + 336
        0x0800170c:    7838        8x      LDRB     r0,[r7,#0]
        0x0800170e:    4669        iF      MOV      r1,sp
        0x08001710:    7408        .t      STRB     r0,[r1,#0x10]
        0x08001712:    2000        .       MOVS     r0,#0
        0x08001714:    7448        Ht      STRB     r0,[r1,#0x11]
        0x08001716:    a804        ..      ADD      r0,sp,#0x10
        0x08001718:    9003        ..      STR      r0,[sp,#0xc]
        0x0800171a:    2001        .       MOVS     r0,#1
        0x0800171c:    e003        ..      B        0x8001726 ; _printf_core + 386
        0x0800171e:    6838        8h      LDR      r0,[r7,#0]
        0x08001720:    9003        ..      STR      r0,[sp,#0xc]
        0x08001722:    2000        .       MOVS     r0,#0
        0x08001724:    43c0        .C      MVNS     r0,r0
        0x08001726:    1d3f        ?.      ADDS     r7,r7,#4
        0x08001728:    0761        a.      LSLS     r1,r4,#29
        0x0800172a:    d50f        ..      BPL      0x800174c ; _printf_core + 424
        0x0800172c:    2100        .!      MOVS     r1,#0
        0x0800172e:    e001        ..      B        0x8001734 ; _printf_core + 400
        0x08001730:    9901        ..      LDR      r1,[sp,#4]
        0x08001732:    1c49        I.      ADDS     r1,r1,#1
        0x08001734:    9a02        ..      LDR      r2,[sp,#8]
        0x08001736:    9101        ..      STR      r1,[sp,#4]
        0x08001738:    4291        .B      CMP      r1,r2
        0x0800173a:    da13        ..      BGE      0x8001764 ; _printf_core + 448
        0x0800173c:    4281        .B      CMP      r1,r0
        0x0800173e:    dbf7        ..      BLT      0x8001730 ; _printf_core + 396
        0x08001740:    9a01        ..      LDR      r2,[sp,#4]
        0x08001742:    9903        ..      LDR      r1,[sp,#0xc]
        0x08001744:    5c89        .\      LDRB     r1,[r1,r2]
        0x08001746:    2900        .)      CMP      r1,#0
        0x08001748:    d1f2        ..      BNE      0x8001730 ; _printf_core + 396
        0x0800174a:    e00b        ..      B        0x8001764 ; _printf_core + 448
        0x0800174c:    2100        .!      MOVS     r1,#0
        0x0800174e:    e001        ..      B        0x8001754 ; _printf_core + 432
        0x08001750:    9901        ..      LDR      r1,[sp,#4]
        0x08001752:    1c49        I.      ADDS     r1,r1,#1
        0x08001754:    9101        ..      STR      r1,[sp,#4]
        0x08001756:    4281        .B      CMP      r1,r0
        0x08001758:    dbfa        ..      BLT      0x8001750 ; _printf_core + 428
        0x0800175a:    9a01        ..      LDR      r2,[sp,#4]
        0x0800175c:    9903        ..      LDR      r1,[sp,#0xc]
        0x0800175e:    5c89        .\      LDRB     r1,[r1,r2]
        0x08001760:    2900        .)      CMP      r1,#0
        0x08001762:    d1f5        ..      BNE      0x8001750 ; _printf_core + 428
        0x08001764:    9901        ..      LDR      r1,[sp,#4]
        0x08001766:    9800        ..      LDR      r0,[sp,#0]
        0x08001768:    9a13        ..      LDR      r2,[sp,#0x4c]
        0x0800176a:    1a40        @.      SUBS     r0,r0,r1
        0x0800176c:    9000        ..      STR      r0,[sp,#0]
        0x0800176e:    4621        !F      MOV      r1,r4
        0x08001770:    9b14        ..      LDR      r3,[sp,#0x50]
        0x08001772:    f000f93b    ..;.    BL       _printf_pre_padding ; 0x80019ec
        0x08001776:    9901        ..      LDR      r1,[sp,#4]
        0x08001778:    1980        ..      ADDS     r0,r0,r6
        0x0800177a:    1846        F.      ADDS     r6,r0,r1
        0x0800177c:    e007        ..      B        0x800178e ; _printf_core + 490
        0x0800177e:    9803        ..      LDR      r0,[sp,#0xc]
        0x08001780:    9903        ..      LDR      r1,[sp,#0xc]
        0x08001782:    7800        .x      LDRB     r0,[r0,#0]
        0x08001784:    1c49        I.      ADDS     r1,r1,#1
        0x08001786:    9103        ..      STR      r1,[sp,#0xc]
        0x08001788:    9a14        ..      LDR      r2,[sp,#0x50]
        0x0800178a:    9913        ..      LDR      r1,[sp,#0x4c]
        0x0800178c:    4790        .G      BLX      r2
        0x0800178e:    9801        ..      LDR      r0,[sp,#4]
        0x08001790:    1e40        @.      SUBS     r0,r0,#1
        0x08001792:    9001        ..      STR      r0,[sp,#4]
        0x08001794:    1c40        @.      ADDS     r0,r0,#1
        0x08001796:    d1f2        ..      BNE      0x800177e ; _printf_core + 474
        0x08001798:    4621        !F      MOV      r1,r4
        0x0800179a:    9b14        ..      LDR      r3,[sp,#0x50]
        0x0800179c:    9a13        ..      LDR      r2,[sp,#0x4c]
        0x0800179e:    9800        ..      LDR      r0,[sp,#0]
        0x080017a0:    f000f914    ....    BL       _printf_post_padding ; 0x80019cc
        0x080017a4:    1986        ..      ADDS     r6,r0,r6
        0x080017a6:    1c6d        m.      ADDS     r5,r5,#1
        0x080017a8:    e709        ..      B        0x80015be ; _printf_core + 26
        0x080017aa:    e041        A.      B        0x8001830 ; _printf_core + 652
        0x080017ac:    e033        3.      B        0x8001816 ; _printf_core + 626
        0x080017ae:    e034        4.      B        0x800181a ; _printf_core + 630
        0x080017b0:    200a        .       MOVS     r0,#0xa
        0x080017b2:    2100        .!      MOVS     r1,#0
        0x080017b4:    9004        ..      STR      r0,[sp,#0x10]
        0x080017b6:    9105        ..      STR      r1,[sp,#0x14]
        0x080017b8:    0260        `.      LSLS     r0,r4,#9
        0x080017ba:    0f41        A.      LSRS     r1,r0,#29
        0x080017bc:    2902        .)      CMP      r1,#2
        0x080017be:    d005        ..      BEQ      0x80017cc ; _printf_core + 552
        0x080017c0:    cf01        ..      LDM      r7!,{r0}
        0x080017c2:    17c2        ..      ASRS     r2,r0,#31
        0x080017c4:    4694        .F      MOV      r12,r2
        0x080017c6:    2903        .)      CMP      r1,#3
        0x080017c8:    d005        ..      BEQ      0x80017d6 ; _printf_core + 562
        0x080017ca:    e007        ..      B        0x80017dc ; _printf_core + 568
        0x080017cc:    1dff        ..      ADDS     r7,r7,#7
        0x080017ce:    08ff        ..      LSRS     r7,r7,#3
        0x080017d0:    00ff        ..      LSLS     r7,r7,#3
        0x080017d2:    cf03        ..      LDM      r7!,{r0,r1}
        0x080017d4:    e006        ..      B        0x80017e4 ; _printf_core + 576
        0x080017d6:    b200        ..      SXTH     r0,r0
        0x080017d8:    17c2        ..      ASRS     r2,r0,#31
        0x080017da:    4694        .F      MOV      r12,r2
        0x080017dc:    2904        .)      CMP      r1,#4
        0x080017de:    d102        ..      BNE      0x80017e6 ; _printf_core + 578
        0x080017e0:    b240        @.      SXTB     r0,r0
        0x080017e2:    17c1        ..      ASRS     r1,r0,#31
        0x080017e4:    468c        .F      MOV      r12,r1
        0x080017e6:    2200        ."      MOVS     r2,#0
        0x080017e8:    4661        aF      MOV      r1,r12
        0x080017ea:    4594        .E      CMP      r12,r2
        0x080017ec:    da06        ..      BGE      0x80017fc ; _printf_core + 600
        0x080017ee:    460a        .F      MOV      r2,r1
        0x080017f0:    2100        .!      MOVS     r1,#0
        0x080017f2:    4240        @B      RSBS     r0,r0,#0
        0x080017f4:    4191        .A      SBCS     r1,r1,r2
        0x080017f6:    468c        .F      MOV      r12,r1
        0x080017f8:    212d        -!      MOVS     r1,#0x2d
        0x080017fa:    e002        ..      B        0x8001802 ; _printf_core + 606
        0x080017fc:    0521        !.      LSLS     r1,r4,#20
        0x080017fe:    d504        ..      BPL      0x800180a ; _printf_core + 614
        0x08001800:    212b        +!      MOVS     r1,#0x2b
        0x08001802:    466a        jF      MOV      r2,sp
        0x08001804:    7611        .v      STRB     r1,[r2,#0x18]
        0x08001806:    2101        .!      MOVS     r1,#1
        0x08001808:    e003        ..      B        0x8001812 ; _printf_core + 622
        0x0800180a:    07e1        ..      LSLS     r1,r4,#31
        0x0800180c:    d001        ..      BEQ      0x8001812 ; _printf_core + 622
        0x0800180e:    2120         !      MOVS     r1,#0x20
        0x08001810:    e7f7        ..      B        0x8001802 ; _printf_core + 606
        0x08001812:    9101        ..      STR      r1,[sp,#4]
        0x08001814:    e054        T.      B        0x80018c0 ; _printf_core + 796
        0x08001816:    200a        .       MOVS     r0,#0xa
        0x08001818:    e00b        ..      B        0x8001832 ; _printf_core + 654
        0x0800181a:    2010        .       MOVS     r0,#0x10
        0x0800181c:    e009        ..      B        0x8001832 ; _printf_core + 654
        0x0800181e:    2010        .       MOVS     r0,#0x10
        0x08001820:    9004        ..      STR      r0,[sp,#0x10]
        0x08001822:    2100        .!      MOVS     r1,#0
        0x08001824:    2004        .       MOVS     r0,#4
        0x08001826:    4304        .C      ORRS     r4,r4,r0
        0x08001828:    2008        .       MOVS     r0,#8
        0x0800182a:    9105        ..      STR      r1,[sp,#0x14]
        0x0800182c:    9002        ..      STR      r0,[sp,#8]
        0x0800182e:    e003        ..      B        0x8001838 ; _printf_core + 660
        0x08001830:    2008        .       MOVS     r0,#8
        0x08001832:    2100        .!      MOVS     r1,#0
        0x08001834:    9105        ..      STR      r1,[sp,#0x14]
        0x08001836:    9004        ..      STR      r0,[sp,#0x10]
        0x08001838:    0260        `.      LSLS     r0,r4,#9
        0x0800183a:    0f41        A.      LSRS     r1,r0,#29
        0x0800183c:    2902        .)      CMP      r1,#2
        0x0800183e:    d005        ..      BEQ      0x800184c ; _printf_core + 680
        0x08001840:    cf01        ..      LDM      r7!,{r0}
        0x08001842:    2200        ."      MOVS     r2,#0
        0x08001844:    4694        .F      MOV      r12,r2
        0x08001846:    2903        .)      CMP      r1,#3
        0x08001848:    d006        ..      BEQ      0x8001858 ; _printf_core + 692
        0x0800184a:    e006        ..      B        0x800185a ; _printf_core + 694
        0x0800184c:    1dff        ..      ADDS     r7,r7,#7
        0x0800184e:    08ff        ..      LSRS     r7,r7,#3
        0x08001850:    00ff        ..      LSLS     r7,r7,#3
        0x08001852:    cf03        ..      LDM      r7!,{r0,r1}
        0x08001854:    468c        .F      MOV      r12,r1
        0x08001856:    e003        ..      B        0x8001860 ; _printf_core + 700
        0x08001858:    b280        ..      UXTH     r0,r0
        0x0800185a:    2904        .)      CMP      r1,#4
        0x0800185c:    d100        ..      BNE      0x8001860 ; _printf_core + 700
        0x0800185e:    b2c0        ..      UXTB     r0,r0
        0x08001860:    2100        .!      MOVS     r1,#0
        0x08001862:    9101        ..      STR      r1,[sp,#4]
        0x08001864:    0721        !.      LSLS     r1,r4,#28
        0x08001866:    d52b        +.      BPL      0x80018c0 ; _printf_core + 796
        0x08001868:    9903        ..      LDR      r1,[sp,#0xc]
        0x0800186a:    2970        p)      CMP      r1,#0x70
        0x0800186c:    d006        ..      BEQ      0x800187c ; _printf_core + 728
        0x0800186e:    9a04        ..      LDR      r2,[sp,#0x10]
        0x08001870:    2110        .!      MOVS     r1,#0x10
        0x08001872:    9b05        ..      LDR      r3,[sp,#0x14]
        0x08001874:    404a        J@      EORS     r2,r2,r1
        0x08001876:    431a        .C      ORRS     r2,r2,r3
        0x08001878:    d005        ..      BEQ      0x8001886 ; _printf_core + 738
        0x0800187a:    e00e        ..      B        0x800189a ; _printf_core + 758
        0x0800187c:    2140        @!      MOVS     r1,#0x40
        0x0800187e:    466a        jF      MOV      r2,sp
        0x08001880:    7611        .v      STRB     r1,[r2,#0x18]
        0x08001882:    2101        .!      MOVS     r1,#1
        0x08001884:    e008        ..      B        0x8001898 ; _printf_core + 756
        0x08001886:    4661        aF      MOV      r1,r12
        0x08001888:    4301        .C      ORRS     r1,r1,r0
        0x0800188a:    d006        ..      BEQ      0x800189a ; _printf_core + 758
        0x0800188c:    2130        0!      MOVS     r1,#0x30
        0x0800188e:    466a        jF      MOV      r2,sp
        0x08001890:    7611        .v      STRB     r1,[r2,#0x18]
        0x08001892:    9903        ..      LDR      r1,[sp,#0xc]
        0x08001894:    7651        Qv      STRB     r1,[r2,#0x19]
        0x08001896:    2102        .!      MOVS     r1,#2
        0x08001898:    9101        ..      STR      r1,[sp,#4]
        0x0800189a:    9a04        ..      LDR      r2,[sp,#0x10]
        0x0800189c:    2108        .!      MOVS     r1,#8
        0x0800189e:    9b05        ..      LDR      r3,[sp,#0x14]
        0x080018a0:    404a        J@      EORS     r2,r2,r1
        0x080018a2:    431a        .C      ORRS     r2,r2,r3
        0x080018a4:    d10c        ..      BNE      0x80018c0 ; _printf_core + 796
        0x080018a6:    4661        aF      MOV      r1,r12
        0x080018a8:    4301        .C      ORRS     r1,r1,r0
        0x080018aa:    d101        ..      BNE      0x80018b0 ; _printf_core + 780
        0x080018ac:    0761        a.      LSLS     r1,r4,#29
        0x080018ae:    d507        ..      BPL      0x80018c0 ; _printf_core + 796
        0x080018b0:    2130        0!      MOVS     r1,#0x30
        0x080018b2:    466a        jF      MOV      r2,sp
        0x080018b4:    7611        .v      STRB     r1,[r2,#0x18]
        0x080018b6:    2101        .!      MOVS     r1,#1
        0x080018b8:    9101        ..      STR      r1,[sp,#4]
        0x080018ba:    9902        ..      LDR      r1,[sp,#8]
        0x080018bc:    1e49        I.      SUBS     r1,r1,#1
        0x080018be:    9102        ..      STR      r1,[sp,#8]
        0x080018c0:    9903        ..      LDR      r1,[sp,#0xc]
        0x080018c2:    2958        X)      CMP      r1,#0x58
        0x080018c4:    d004        ..      BEQ      0x80018d0 ; _printf_core + 812
        0x080018c6:    a137        7.      ADR      r1,{pc}+0xde ; 0x80019a4
        0x080018c8:    9103        ..      STR      r1,[sp,#0xc]
        0x080018ca:    a90f        ..      ADD      r1,sp,#0x3c
        0x080018cc:    910f        ..      STR      r1,[sp,#0x3c]
        0x080018ce:    e00d        ..      B        0x80018ec ; _printf_core + 840
        0x080018d0:    a139        9.      ADR      r1,{pc}+0xe8 ; 0x80019b8
        0x080018d2:    e7f9        ..      B        0x80018c8 ; _printf_core + 804
        0x080018d4:    4661        aF      MOV      r1,r12
        0x080018d6:    9b05        ..      LDR      r3,[sp,#0x14]
        0x080018d8:    9a04        ..      LDR      r2,[sp,#0x10]
        0x080018da:    f7fffdb4    ....    BL       __aeabi_uldivmod ; 0x8001446
        0x080018de:    9b03        ..      LDR      r3,[sp,#0xc]
        0x080018e0:    468c        .F      MOV      r12,r1
        0x080018e2:    5c9b        .\      LDRB     r3,[r3,r2]
        0x080018e4:    9a0f        ..      LDR      r2,[sp,#0x3c]
        0x080018e6:    1e52        R.      SUBS     r2,r2,#1
        0x080018e8:    920f        ..      STR      r2,[sp,#0x3c]
        0x080018ea:    7013        .p      STRB     r3,[r2,#0]
        0x080018ec:    4661        aF      MOV      r1,r12
        0x080018ee:    4301        .C      ORRS     r1,r1,r0
        0x080018f0:    d1f0        ..      BNE      0x80018d4 ; _printf_core + 816
        0x080018f2:    980f        ..      LDR      r0,[sp,#0x3c]
        0x080018f4:    a907        ..      ADD      r1,sp,#0x1c
        0x080018f6:    1a08        ..      SUBS     r0,r1,r0
        0x080018f8:    3020         0      ADDS     r0,r0,#0x20
        0x080018fa:    9003        ..      STR      r0,[sp,#0xc]
        0x080018fc:    0760        `.      LSLS     r0,r4,#29
        0x080018fe:    d504        ..      BPL      0x800190a ; _printf_core + 870
        0x08001900:    2001        .       MOVS     r0,#1
        0x08001902:    0400        ..      LSLS     r0,r0,#16
        0x08001904:    4384        .C      BICS     r4,r4,r0
        0x08001906:    9802        ..      LDR      r0,[sp,#8]
        0x08001908:    e001        ..      B        0x800190e ; _printf_core + 874
        0x0800190a:    2001        .       MOVS     r0,#1
        0x0800190c:    9002        ..      STR      r0,[sp,#8]
        0x0800190e:    9903        ..      LDR      r1,[sp,#0xc]
        0x08001910:    4288        .B      CMP      r0,r1
        0x08001912:    dd01        ..      BLE      0x8001918 ; _printf_core + 884
        0x08001914:    1a40        @.      SUBS     r0,r0,r1
        0x08001916:    e000        ..      B        0x800191a ; _printf_core + 886
        0x08001918:    2000        .       MOVS     r0,#0
        0x0800191a:    1841        A.      ADDS     r1,r0,r1
        0x0800191c:    9002        ..      STR      r0,[sp,#8]
        0x0800191e:    9801        ..      LDR      r0,[sp,#4]
        0x08001920:    1809        ..      ADDS     r1,r1,r0
        0x08001922:    9800        ..      LDR      r0,[sp,#0]
        0x08001924:    1a40        @.      SUBS     r0,r0,r1
        0x08001926:    9000        ..      STR      r0,[sp,#0]
        0x08001928:    03e0        ..      LSLS     r0,r4,#15
        0x0800192a:    d406        ..      BMI      0x800193a ; _printf_core + 918
        0x0800192c:    4621        !F      MOV      r1,r4
        0x0800192e:    9b14        ..      LDR      r3,[sp,#0x50]
        0x08001930:    9a13        ..      LDR      r2,[sp,#0x4c]
        0x08001932:    9800        ..      LDR      r0,[sp,#0]
        0x08001934:    f000f85a    ..Z.    BL       _printf_pre_padding ; 0x80019ec
        0x08001938:    1986        ..      ADDS     r6,r0,r6
        0x0800193a:    2000        .       MOVS     r0,#0
        0x0800193c:    9004        ..      STR      r0,[sp,#0x10]
        0x0800193e:    e008        ..      B        0x8001952 ; _printf_core + 942
        0x08001940:    a906        ..      ADD      r1,sp,#0x18
        0x08001942:    5c08        .\      LDRB     r0,[r1,r0]
        0x08001944:    9a14        ..      LDR      r2,[sp,#0x50]
        0x08001946:    9913        ..      LDR      r1,[sp,#0x4c]
        0x08001948:    4790        .G      BLX      r2
        0x0800194a:    9804        ..      LDR      r0,[sp,#0x10]
        0x0800194c:    1c40        @.      ADDS     r0,r0,#1
        0x0800194e:    1c76        v.      ADDS     r6,r6,#1
        0x08001950:    9004        ..      STR      r0,[sp,#0x10]
        0x08001952:    9901        ..      LDR      r1,[sp,#4]
        0x08001954:    4288        .B      CMP      r0,r1
        0x08001956:    dbf3        ..      BLT      0x8001940 ; _printf_core + 924
        0x08001958:    03e0        ..      LSLS     r0,r4,#15
        0x0800195a:    d50c        ..      BPL      0x8001976 ; _printf_core + 978
        0x0800195c:    4621        !F      MOV      r1,r4
        0x0800195e:    9b14        ..      LDR      r3,[sp,#0x50]
        0x08001960:    9a13        ..      LDR      r2,[sp,#0x4c]
        0x08001962:    9800        ..      LDR      r0,[sp,#0]
        0x08001964:    f000f842    ..B.    BL       _printf_pre_padding ; 0x80019ec
        0x08001968:    1986        ..      ADDS     r6,r0,r6
        0x0800196a:    e004        ..      B        0x8001976 ; _printf_core + 978
        0x0800196c:    9a14        ..      LDR      r2,[sp,#0x50]
        0x0800196e:    2030        0       MOVS     r0,#0x30
        0x08001970:    9913        ..      LDR      r1,[sp,#0x4c]
        0x08001972:    4790        .G      BLX      r2
        0x08001974:    1c76        v.      ADDS     r6,r6,#1
        0x08001976:    9902        ..      LDR      r1,[sp,#8]
        0x08001978:    1e48        H.      SUBS     r0,r1,#1
        0x0800197a:    9002        ..      STR      r0,[sp,#8]
        0x0800197c:    2900        .)      CMP      r1,#0
        0x0800197e:    dcf5        ..      BGT      0x800196c ; _printf_core + 968
        0x08001980:    e008        ..      B        0x8001994 ; _printf_core + 1008
        0x08001982:    980f        ..      LDR      r0,[sp,#0x3c]
        0x08001984:    990f        ..      LDR      r1,[sp,#0x3c]
        0x08001986:    7800        .x      LDRB     r0,[r0,#0]
        0x08001988:    1c49        I.      ADDS     r1,r1,#1
        0x0800198a:    910f        ..      STR      r1,[sp,#0x3c]
        0x0800198c:    9a14        ..      LDR      r2,[sp,#0x50]
        0x0800198e:    9913        ..      LDR      r1,[sp,#0x4c]
        0x08001990:    4790        .G      BLX      r2
        0x08001992:    1c76        v.      ADDS     r6,r6,#1
        0x08001994:    9903        ..      LDR      r1,[sp,#0xc]
        0x08001996:    1e48        H.      SUBS     r0,r1,#1
        0x08001998:    9003        ..      STR      r0,[sp,#0xc]
        0x0800199a:    2900        .)      CMP      r1,#0
        0x0800199c:    dcf1        ..      BGT      0x8001982 ; _printf_core + 990
        0x0800199e:    e6fb        ..      B        0x8001798 ; _printf_core + 500
    $d
        0x080019a0:    00012809    .(..    DCD    75785
        0x080019a4:    33323130    0123    DCD    858927408
        0x080019a8:    37363534    4567    DCD    926299444
        0x080019ac:    62613938    89ab    DCD    1650538808
        0x080019b0:    66656463    cdef    DCD    1717920867
        0x080019b4:    00000000    ....    DCD    0
        0x080019b8:    33323130    0123    DCD    858927408
        0x080019bc:    37363534    4567    DCD    926299444
        0x080019c0:    42413938    89AB    DCD    1111570744
        0x080019c4:    46454443    CDEF    DCD    1178944579
        0x080019c8:    00000000    ....    DCD    0
    $t
    i._printf_post_padding
    _printf_post_padding
        0x080019cc:    b5f8        ..      PUSH     {r3-r7,lr}
        0x080019ce:    4604        .F      MOV      r4,r0
        0x080019d0:    2500        .%      MOVS     r5,#0
        0x080019d2:    461e        .F      MOV      r6,r3
        0x080019d4:    4617        .F      MOV      r7,r2
        0x080019d6:    0488        ..      LSLS     r0,r1,#18
        0x080019d8:    d404        ..      BMI      0x80019e4 ; _printf_post_padding + 24
        0x080019da:    e005        ..      B        0x80019e8 ; _printf_post_padding + 28
        0x080019dc:    4639        9F      MOV      r1,r7
        0x080019de:    2020                MOVS     r0,#0x20
        0x080019e0:    47b0        .G      BLX      r6
        0x080019e2:    1c6d        m.      ADDS     r5,r5,#1
        0x080019e4:    1e64        d.      SUBS     r4,r4,#1
        0x080019e6:    d5f9        ..      BPL      0x80019dc ; _printf_post_padding + 16
        0x080019e8:    4628        (F      MOV      r0,r5
        0x080019ea:    bdf8        ..      POP      {r3-r7,pc}
    i._printf_pre_padding
    _printf_pre_padding
        0x080019ec:    b5ff        ..      PUSH     {r0-r7,lr}
        0x080019ee:    4604        .F      MOV      r4,r0
        0x080019f0:    2500        .%      MOVS     r5,#0
        0x080019f2:    b081        ..      SUB      sp,sp,#4
        0x080019f4:    461e        .F      MOV      r6,r3
        0x080019f6:    03c8        ..      LSLS     r0,r1,#15
        0x080019f8:    d501        ..      BPL      0x80019fe ; _printf_pre_padding + 18
        0x080019fa:    2730        0'      MOVS     r7,#0x30
        0x080019fc:    e000        ..      B        0x8001a00 ; _printf_pre_padding + 20
        0x080019fe:    2720         '      MOVS     r7,#0x20
        0x08001a00:    0488        ..      LSLS     r0,r1,#18
        0x08001a02:    d504        ..      BPL      0x8001a0e ; _printf_pre_padding + 34
        0x08001a04:    e005        ..      B        0x8001a12 ; _printf_pre_padding + 38
        0x08001a06:    4638        8F      MOV      r0,r7
        0x08001a08:    9903        ..      LDR      r1,[sp,#0xc]
        0x08001a0a:    47b0        .G      BLX      r6
        0x08001a0c:    1c6d        m.      ADDS     r5,r5,#1
        0x08001a0e:    1e64        d.      SUBS     r4,r4,#1
        0x08001a10:    d5f9        ..      BPL      0x8001a06 ; _printf_pre_padding + 26
        0x08001a12:    4628        (F      MOV      r0,r5
        0x08001a14:    b005        ..      ADD      sp,sp,#0x14
        0x08001a16:    bdf0        ..      POP      {r4-r7,pc}
    $d.realdata
        0x08001a18:    000e1000    ....    DCD    921600
        0x08001a1c:    00000203    ....    DCD    515
        0x08001a20:    09000001    ....    DCD    150994945
    __tagsym$$used.0
    GtVerInfo
        0x08001a24:    08001a59    Y...    DCD    134224473
        0x08001a28:    08001a4d    M...    DCD    134224461
        0x08001a2c:    08001a44    D...    DCD    134224452
    m_xtal_freq
        0x08001a30:    01e84800    .H..    DCD    32000000
        0x08001a34:    018cba80    ....    DCD    26000000
    m_uart_hwd
        0x08001a38:    40006000    .`.@    DCD    1073766400
        0x08001a3c:    40007000    .p.@    DCD    1073770496
        0x08001a40:    40008000    ...@    DCD    1073774592
        0x08001a44:    313a3031    10:1    DCD    825897009
        0x08001a48:    33313a39    9:13    DCD    858864185
        0x08001a4c:    72614d00    .Mar    DCD    1918979328
        0x08001a50:    20363220     26     DCD    540422688
        0x08001a54:    36323032    2026    DCD    909258802
        0x08001a58:    64615200    .Rad    DCD    1684099584
        0x08001a5c:    53207261    ar S    DCD    1394635361
        0x08001a60:    69767265    ervi    DCD    1769370213
        0x08001a64:    52206563    ce R    DCD    1377854819
        0x08001a68:    6974756f    outi    DCD    1769239919
        0x08001a6c:    4620656e    ne F    DCD    1176528238
        0x08001a70:    5520726f    or U    DCD    1428189807
        0x08001a74:    20747261    art     DCD    544502369
        0x08001a78:    74736554    Test    DCD    1953719636
        0x08001a7c:    2c676e69    ing,    DCD    744975977
        0x08001a80:    69754220     Bui    DCD    1769292320
        0x08001a84:    6120646c    ld a    DCD    1629512812
        0x08001a88:    00003a74    t:..    DCD    14964
    Region$$Table$$Base
        0x08001a8c:    08001ac0    ....    DCD    134224576
        0x08001a90:    20001000    ...     DCD    536875008
        0x08001a94:    00000158    X...    DCD    344
        0x08001a98:    08001584    ....    DCD    134223236
        0x08001a9c:    08001c18    ....    DCD    134224920
        0x08001aa0:    20001158    X..     DCD    536875352
        0x08001aa4:    00000010    ....    DCD    16
        0x08001aa8:    08001584    ....    DCD    134223236
        0x08001aac:    08001c28    (...    DCD    134224936
        0x08001ab0:    20001168    h..     DCD    536875368
        0x08001ab4:    000006a8    ....    DCD    1704
        0x08001ab8:    08001594    ....    DCD    134223252
    Region$$Table$$Limit

** Section #2 'ARM_LIB_STACK' (SHT_NOBITS) [SHF_ALLOC + SHF_WRITE]
    Size   : 4096 bytes (alignment 8)
    Address: 0x20000000


** Section #3 'RW_RAM' (SHT_PROGBITS) [SHF_ALLOC + SHF_EXECINSTR]
    Size   : 344 bytes (alignment 8)
    Address: 0x20001000

    $t.0
    fputc
        0x20001000:    b510        ..      PUSH     {r4,lr}
        0x20001002:    4604        .F      MOV      r4,r0
        0x20001004:    b2c1        ..      UXTB     r1,r0
        0x20001006:    2000        .       MOVS     r0,#0
        0x20001008:    f000f8a0    ....    BL       $Ven$TT$L$$uart_send_byte ; 0x2000114c
        0x2000100c:    4620         F      MOV      r0,r4
        0x2000100e:    bd10        ..      POP      {r4,pc}
    getUuid64
        0x20001010:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x20001012:    b082        ..      SUB      sp,sp,#8
        0x20001014:    2400        .$      MOVS     r4,#0
        0x20001016:    9401        ..      STR      r4,[sp,#4]
        0x20001018:    9400        ..      STR      r4,[sp,#0]
        0x2000101a:    f000f831    ..1.    BL       critical_section_start ; 0x20001080
        0x2000101e:    2001        .       MOVS     r0,#1
        0x20001020:    4601        .F      MOV      r1,r0
        0x20001022:    f000f84f    ..O.    BL       spifls_host_clear_fifo_data ; 0x200010c4
        0x20001026:    204b        K       MOVS     r0,#0x4b
        0x20001028:    2508        .%      MOVS     r5,#8
        0x2000102a:    4621        !F      MOV      r1,r4
        0x2000102c:    4622        "F      MOV      r2,r4
        0x2000102e:    462b        +F      MOV      r3,r5
        0x20001030:    f000f85c    ..\.    BL       spifls_host_send_cmd ; 0x200010ec
        0x20001034:    4668        hF      MOV      r0,sp
        0x20001036:    4629        )F      MOV      r1,r5
        0x20001038:    f000f846    ..F.    BL       spifls_host_get_rx_data ; 0x200010c8
        0x2000103c:    f000f832    ..2.    BL       critical_section_end ; 0x200010a4
        0x20001040:    9901        ..      LDR      r1,[sp,#4]
        0x20001042:    9800        ..      LDR      r0,[sp,#0]
        0x20001044:    b002        ..      ADD      sp,sp,#8
        0x20001046:    bdb0        ..      POP      {r4,r5,r7,pc}
    uart_rx_hdl
        0x20001048:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x2000104a:    4809        .H      LDR      r0,[pc,#36] ; [0x20001070] = 0x4000607c
        0x2000104c:    6801        .h      LDR      r1,[r0,#0]
        0x2000104e:    0709        ..      LSLS     r1,r1,#28
        0x20001050:    d50d        ..      BPL      0x2000106e ; uart_rx_hdl + 38
        0x20001052:    4908        .I      LDR      r1,[pc,#32] ; [0x20001074] = 0x2000156c
        0x20001054:    680a        .h      LDR      r2,[r1,#0]
        0x20001056:    4b08        .K      LDR      r3,[pc,#32] ; [0x20001078] = 0x20001168
        0x20001058:    4c08        .L      LDR      r4,[pc,#32] ; [0x2000107c] = 0x3ff
        0x2000105a:    4605        .F      MOV      r5,r0
        0x2000105c:    3d7c        |=      SUBS     r5,r5,#0x7c
        0x2000105e:    682d        -h      LDR      r5,[r5,#0]
        0x20001060:    549d        .T      STRB     r5,[r3,r2]
        0x20001062:    1c52        R.      ADDS     r2,r2,#1
        0x20001064:    4022        "@      ANDS     r2,r2,r4
        0x20001066:    6805        .h      LDR      r5,[r0,#0]
        0x20001068:    072d        -.      LSLS     r5,r5,#28
        0x2000106a:    d4f6        ..      BMI      0x2000105a ; uart_rx_hdl + 18
        0x2000106c:    600a        .`      STR      r2,[r1,#0]
        0x2000106e:    bdb0        ..      POP      {r4,r5,r7,pc}
    $d.1
    __arm_cp.2_0
        0x20001070:    4000607c    |`.@    DCD    1073766524
    __arm_cp.2_1
        0x20001074:    2000156c    l..     DCD    536876396
    __arm_cp.2_2
        0x20001078:    20001168    h..     DCD    536875368
    __arm_cp.2_3
        0x2000107c:    000003ff    ....    DCD    1023
    $t.0
    critical_section_start
        0x20001080:    4806        .H      LDR      r0,[pc,#24] ; [0x2000109c] = 0x20001570
        0x20001082:    6801        .h      LDR      r1,[r0,#0]
        0x20001084:    2900        .)      CMP      r1,#0
        0x20001086:    d104        ..      BNE      0x20001092 ; critical_section_start + 18
        0x20001088:    f3ef8110    ....    MRS      r1,PRIMASK
        0x2000108c:    b672        r.      CPSID    i
        0x2000108e:    4a04        .J      LDR      r2,[pc,#16] ; [0x200010a0] = 0x20001574
        0x20001090:    6011        .`      STR      r1,[r2,#0]
        0x20001092:    6801        .h      LDR      r1,[r0,#0]
        0x20001094:    1c49        I.      ADDS     r1,r1,#1
        0x20001096:    6001        .`      STR      r1,[r0,#0]
        0x20001098:    4770        pG      BX       lr
        0x2000109a:    46c0        .F      MOV      r8,r8
    $d.1
    __arm_cp.0_0
        0x2000109c:    20001570    p..     DCD    536876400
    __arm_cp.0_1
        0x200010a0:    20001574    t..     DCD    536876404
    $t.2
    critical_section_end
        0x200010a4:    4805        .H      LDR      r0,[pc,#20] ; [0x200010bc] = 0x20001570
        0x200010a6:    6801        .h      LDR      r1,[r0,#0]
        0x200010a8:    1e49        I.      SUBS     r1,r1,#1
        0x200010aa:    6001        .`      STR      r1,[r0,#0]
        0x200010ac:    d000        ..      BEQ      0x200010b0 ; critical_section_end + 12
        0x200010ae:    4770        pG      BX       lr
        0x200010b0:    4803        .H      LDR      r0,[pc,#12] ; [0x200010c0] = 0x20001574
        0x200010b2:    6800        .h      LDR      r0,[r0,#0]
        0x200010b4:    f3808810    ....    MSR      PRIMASK,r0
        0x200010b8:    4770        pG      BX       lr
        0x200010ba:    46c0        .F      MOV      r8,r8
    $d.3
    __arm_cp.1_0
        0x200010bc:    20001570    p..     DCD    536876400
    __arm_cp.1_1
        0x200010c0:    20001574    t..     DCD    536876404
    $t.11
    spifls_host_clear_fifo_data
        0x200010c4:    2001        .       MOVS     r0,#1
        0x200010c6:    4770        pG      BX       lr
    spifls_host_get_rx_data
        0x200010c8:    b510        ..      PUSH     {r4,lr}
        0x200010ca:    2900        .)      CMP      r1,#0
        0x200010cc:    d009        ..      BEQ      0x200010e2 ; spifls_host_get_rx_data + 26
        0x200010ce:    2200        ."      MOVS     r2,#0
        0x200010d0:    4b05        .K      LDR      r3,[pc,#20] ; [0x200010e8] = 0x4010800c
        0x200010d2:    681c        .h      LDR      r4,[r3,#0]
        0x200010d4:    0724        $.      LSLS     r4,r4,#28
        0x200010d6:    d4fc        ..      BMI      0x200010d2 ; spifls_host_get_rx_data + 10
        0x200010d8:    685c        \h      LDR      r4,[r3,#4]
        0x200010da:    5484        .T      STRB     r4,[r0,r2]
        0x200010dc:    1c52        R.      ADDS     r2,r2,#1
        0x200010de:    428a        .B      CMP      r2,r1
        0x200010e0:    d1f7        ..      BNE      0x200010d2 ; spifls_host_get_rx_data + 10
        0x200010e2:    4608        .F      MOV      r0,r1
        0x200010e4:    bd10        ..      POP      {r4,pc}
        0x200010e6:    46c0        .F      MOV      r8,r8
    $d.10
    __arm_cp.5_0
        0x200010e8:    4010800c    ...@    DCD    1074823180
    $t.12
    spifls_host_send_cmd
        0x200010ec:    b570        p.      PUSH     {r4-r6,lr}
        0x200010ee:    4c15        .L      LDR      r4,[pc,#84] ; [0x20001144] = 0x40108000
        0x200010f0:    2b00        .+      CMP      r3,#0
        0x200010f2:    d009        ..      BEQ      0x20001108 ; spifls_host_send_cmd + 28
        0x200010f4:    68e5        .h      LDR      r5,[r4,#0xc]
        0x200010f6:    07ed        ..      LSLS     r5,r5,#31
        0x200010f8:    d1fc        ..      BNE      0x200010f4 ; spifls_host_send_cmd + 8
        0x200010fa:    6865        eh      LDR      r5,[r4,#4]
        0x200010fc:    4e12        .N      LDR      r6,[pc,#72] ; [0x20001148] = 0xfffe00ff
        0x200010fe:    402e        .@      ANDS     r6,r6,r5
        0x20001100:    05db        ..      LSLS     r3,r3,#23
        0x20001102:    0bdb        ..      LSRS     r3,r3,#15
        0x20001104:    18f3        ..      ADDS     r3,r6,r3
        0x20001106:    6063        c`      STR      r3,[r4,#4]
        0x20001108:    2a03        .*      CMP      r2,#3
        0x2000110a:    d80e        ..      BHI      0x2000112a ; spifls_host_send_cmd + 62
        0x2000110c:    0092        ..      LSLS     r2,r2,#2
        0x2000110e:    a301        ..      ADR      r3,{pc}+6 ; 0x20001114
        0x20001110:    589a        .X      LDR      r2,[r3,r2]
        0x20001112:    4697        .F      MOV      pc,r2
    $d.13
        0x20001114:    20001125    %..     DCD    536875301
        0x20001118:    2000112f    /..     DCD    536875311
        0x2000111c:    20001133    3..     DCD    536875315
        0x20001120:    2000112b    +..     DCD    536875307
    $t.14
        0x20001124:    0209        ..      LSLS     r1,r1,#8
        0x20001126:    1808        ..      ADDS     r0,r1,r0
        0x20001128:    e007        ..      B        0x2000113a ; spifls_host_send_cmd + 78
        0x2000112a:    0200        ..      LSLS     r0,r0,#8
        0x2000112c:    e005        ..      B        0x2000113a ; spifls_host_send_cmd + 78
        0x2000112e:    2101        .!      MOVS     r1,#1
        0x20001130:    e000        ..      B        0x20001134 ; spifls_host_send_cmd + 72
        0x20001132:    2103        .!      MOVS     r1,#3
        0x20001134:    0409        ..      LSLS     r1,r1,#16
        0x20001136:    0200        ..      LSLS     r0,r0,#8
        0x20001138:    1840        @.      ADDS     r0,r0,r1
        0x2000113a:    68e1        .h      LDR      r1,[r4,#0xc]
        0x2000113c:    07c9        ..      LSLS     r1,r1,#31
        0x2000113e:    d1fc        ..      BNE      0x2000113a ; spifls_host_send_cmd + 78
        0x20001140:    6020         `      STR      r0,[r4,#0]
        0x20001142:    bd70        p.      POP      {r4-r6,pc}
    $d.15
    __arm_cp.7_0
        0x20001144:    40108000    ...@    DCD    1074823168
    __arm_cp.7_1
        0x20001148:    fffe00ff    ....    DCD    4294836479
    $t
    $Ven$TT$L$$uart_send_byte
        0x2000114c:    b403        ..      PUSH     {r0,r1}
        0x2000114e:    4801        .H      LDR      r0,[pc,#4] ; [0x20001154] = 0x8000819
        0x20001150:    9001        ..      STR      r0,[sp,#4]
        0x20001152:    bd01        ..      POP      {r0,pc}
    $d
        0x20001154:    08000819    ....    DCD    134219801

** Section #4 'RW_RAM' (SHT_PROGBITS) [SHF_ALLOC + SHF_WRITE]
    Size   : 16 bytes (alignment 4)
    Address: 0x20001158


** Section #5 'RW_RAM' (SHT_NOBITS) [SHF_ALLOC + SHF_WRITE]
    Size   : 1704 bytes (alignment 8)
    Address: 0x20001168


** Section #6 'ARM_LIB_HEAP' (SHT_NOBITS) [SHF_ALLOC + SHF_WRITE]
    Size   : 4096 bytes (alignment 8)
    Address: 0x2000f000


** Section #7 '.debug_abbrev' (SHT_PROGBITS)
    Size   : 4560 bytes


** Section #8 '.debug_frame' (SHT_PROGBITS)
    Size   : 5340 bytes


** Section #9 '.debug_info' (SHT_PROGBITS)
    Size   : 25071 bytes


** Section #10 '.debug_line' (SHT_PROGBITS)
    Size   : 11725 bytes


** Section #11 '.debug_loc' (SHT_PROGBITS)
    Size   : 9926 bytes


** Section #12 '.debug_str' (SHT_PROGBITS)
    Size   : 26197 bytes


** Section #13 '.debug_ranges' (SHT_PROGBITS)
    Size   : 520 bytes


** Section #14 '.symtab' (SHT_SYMTAB)
    Size   : 10944 bytes (alignment 4)
    String table #15 '.strtab'
    Last local symbol no. 452


** Section #15 '.strtab' (SHT_STRTAB)
    Size   : 6928 bytes


** Section #16 '.note' (SHT_NOTE)
    Size   : 40 bytes (alignment 4)


** Section #17 '.comment' (SHT_PROGBITS)
    Size   : 1336 bytes


** Section #18 '.shstrtab' (SHT_STRTAB)
    Size   : 196 bytes


