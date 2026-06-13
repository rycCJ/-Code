
========================================================================

** ELF Header Information

    File Name: E:\Designed\Airtouching\AT2410\at2410_sdk_v0.6.1_beta_20260320\examples\dpu\rawdata\rawdata_2SubFrame\mdk\out\rawdata_2SubFrame.axf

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
    Component: Arm Compiler for Embedded 6.24 Tool: armasm [5f371400]
    Component: Arm Compiler for Embedded 6.24 Tool: armlink [5f371500]

    Header size: 52 bytes (0x34)
    Program header entry size: 32 bytes (0x20)
    Section header entry size: 40 bytes (0x28)

    Program header entries: 1
    Section header entries: 20

    Program header offset: 351564 (0x00055d4c)
    Section header offset: 351596 (0x00055d6c)

    Section header string table index: 19

========================================================================

** Program header #0 (PT_LOAD) [PF_X + PF_W + PF_R + PF_ARM_ENTRY]
    Size : 160112 bytes (20684 bytes in file)
    Virtual address: 0x08000100 (Alignment 32)


========================================================================

** Section #1 'ER_IROM1' (SHT_PROGBITS) [SHF_ALLOC + SHF_EXECINSTR]
    Size   : 964 bytes (alignment 4)
    Address: 0x08000100

    $d.realdata
    RESET
    __Vectors
        0x08000100:    20005d98    .].     DCD    536894872
        0x08000104:    08000259    Y...    DCD    134218329
        0x08000108:    20001b03    ...     DCD    536877827
        0x0800010c:    08000265    e...    DCD    134218341
        0x08000110:    00000000    ....    DCD    0
        0x08000114:    00000000    ....    DCD    0
        0x08000118:    00000000    ....    DCD    0
        0x0800011c:    00000000    ....    DCD    0
        0x08000120:    00000000    ....    DCD    0
        0x08000124:    00000000    ....    DCD    0
        0x08000128:    00000000    ....    DCD    0
        0x0800012c:    20001b13    ...     DCD    536877843
        0x08000130:    00000000    ....    DCD    0
        0x08000134:    00000000    ....    DCD    0
        0x08000138:    20001b05    ...     DCD    536877829
        0x0800013c:    20001115    ...     DCD    536875285
        0x08000140:    20001b15    ...     DCD    536877845
        0x08000144:    20001b1f    ...     DCD    536877855
        0x08000148:    20001b29    )..     DCD    536877865
        0x0800014c:    20001b33    3..     DCD    536877875
        0x08000150:    20001a9b    ...     DCD    536877723
        0x08000154:    20001b3d    =..     DCD    536877885
        0x08000158:    20001b47    G..     DCD    536877895
        0x0800015c:    20001b51    Q..     DCD    536877905
        0x08000160:    20001b0f    ...     DCD    536877839
        0x08000164:    20001b11    ...     DCD    536877841
        0x08000168:    20001af1    ...     DCD    536877809
        0x0800016c:    20001ae9    ...     DCD    536877801
        0x08000170:    0800026d    m...    DCD    134218349
        0x08000174:    20001a99    ...     DCD    536877721
        0x08000178:    20001b07    ...     DCD    536877831
        0x0800017c:    0800026d    m...    DCD    134218349
        0x08000180:    0800026d    m...    DCD    134218349
        0x08000184:    20001af3    ...     DCD    536877811
        0x08000188:    0800026d    m...    DCD    134218349
        0x0800018c:    20001a91    ...     DCD    536877713
        0x08000190:    0800026d    m...    DCD    134218349
        0x08000194:    0800026d    m...    DCD    134218349
        0x08000198:    20001afb    ...     DCD    536877819
        0x0800019c:    0800026d    m...    DCD    134218349
        0x080001a0:    20001aa3    ...     DCD    536877731
        0x080001a4:    20001aad    ...     DCD    536877741
        0x080001a8:    20001ab7    ...     DCD    536877751
        0x080001ac:    20001ac1    ...     DCD    536877761
        0x080001b0:    20001acb    ...     DCD    536877771
        0x080001b4:    20001ad5    ...     DCD    536877781
        0x080001b8:    20001adf    ...     DCD    536877791
        0x080001bc:    20001a8f    ...     DCD    536877711
    $t
    !!!main
    __Vectors_End
    __main
        0x080001c0:    f000f802    ....    BL       __scatterload ; 0x80001c8
        0x080001c4:    f000f946    ..F.    BL       $Ven$TT$L$$__rt_entry ; 0x8000454
    !!!scatter
    __scatterload
    __scatterload_rt2
    __scatterload_rt2_thumb_only
        0x080001c8:    a012        ..      ADR      r0,{pc}+0x4c ; 0x8000214
        0x080001ca:    c830        0.      LDM      r0!,{r4,r5}
        0x080001cc:    3808        .8      SUBS     r0,r0,#8
        0x080001ce:    1824        $.      ADDS     r4,r4,r0
        0x080001d0:    182d        -.      ADDS     r5,r5,r0
    __scatterload_loop
        0x080001d2:    42ac        .B      CMP      r4,r5
        0x080001d4:    d101        ..      BNE      0x80001da ; __scatterload_loop + 8
        0x080001d6:    f000f93d    ..=.    BL       $Ven$TT$L$$__rt_entry ; 0x8000454
        0x080001da:    cc0f        ..      LDM      r4!,{r0-r3}
        0x080001dc:    46a2        .F      MOV      r10,r4
        0x080001de:    46ab        .F      MOV      r11,r5
        0x080001e0:    a70c        ..      ADR      r7,{pc}+0x34 ; 0x8000214
        0x080001e2:    cf30        0.      LDM      r7!,{r4,r5}
        0x080001e4:    1b2d        -.      SUBS     r5,r5,r4
        0x080001e6:    3f08        .?      SUBS     r7,r7,#8
        0x080001e8:    193f        ?.      ADDS     r7,r7,r4
        0x080001ea:    427c        |B      RSBS     r4,r7,#0
        0x080001ec:    1e7f        ..      SUBS     r7,r7,#1
        0x080001ee:    4454        TD      ADD      r4,r4,r10
        0x080001f0:    092d        -.      LSRS     r5,r5,#4
        0x080001f2:    2604        .&      MOVS     r6,#4
        0x080001f4:    41f4        .A      RORS     r4,r4,r6
        0x080001f6:    1e64        d.      SUBS     r4,r4,#1
        0x080001f8:    42ac        .B      CMP      r4,r5
        0x080001fa:    d301        ..      BCC      0x8000200 ; __scatterload_loop + 46
        0x080001fc:    f000f92a    ..*.    BL       $Ven$TT$L$$__rt_entry ; 0x8000454
        0x08000200:    2601        .&      MOVS     r6,#1
        0x08000202:    4233        3B      TST      r3,r6
        0x08000204:    d000        ..      BEQ      0x8000208 ; __scatterload_loop + 54
        0x08000206:    1afb        ..      SUBS     r3,r7,r3
        0x08000208:    4333        3C      ORRS     r3,r3,r6
        0x0800020a:    4798        .G      BLX      r3
        0x0800020c:    4654        TF      MOV      r4,r10
        0x0800020e:    465d        ]F      MOV      r5,r11
        0x08000210:    e7df        ..      B        __scatterload_loop ; 0x80001d2
    $d
        0x08000212:    0000        ..      DCW    0
        0x08000214:    00000270    p...    DCD    624
        0x08000218:    000002b0    ....    DCD    688
    $t
    !!handler_copy
    __scatterload_copy
        0x0800021c:    3a10        .:      SUBS     r2,r2,#0x10
        0x0800021e:    d302        ..      BCC      0x8000226 ; __scatterload_copy + 10
        0x08000220:    c878        x.      LDM      r0!,{r3-r6}
        0x08000222:    c178        x.      STM      r1!,{r3-r6}
        0x08000224:    d8fa        ..      BHI      __scatterload_copy ; 0x800021c
        0x08000226:    0752        R.      LSLS     r2,r2,#29
        0x08000228:    d301        ..      BCC      0x800022e ; __scatterload_copy + 18
        0x0800022a:    c830        0.      LDM      r0!,{r4,r5}
        0x0800022c:    c130        0.      STM      r1!,{r4,r5}
        0x0800022e:    d501        ..      BPL      0x8000234 ; __scatterload_copy + 24
        0x08000230:    6804        .h      LDR      r4,[r0,#0]
        0x08000232:    600c        .`      STR      r4,[r1,#0]
        0x08000234:    4770        pG      BX       lr
        0x08000236:    0000        ..      MOVS     r0,r0
    !!handler_null
    __scatterload_null
        0x08000238:    4770        pG      BX       lr
        0x0800023a:    0000        ..      MOVS     r0,r0
    !!handler_zi
    __scatterload_zeroinit
        0x0800023c:    2300        .#      MOVS     r3,#0
        0x0800023e:    2400        .$      MOVS     r4,#0
        0x08000240:    2500        .%      MOVS     r5,#0
        0x08000242:    2600        .&      MOVS     r6,#0
        0x08000244:    3a10        .:      SUBS     r2,r2,#0x10
        0x08000246:    d301        ..      BCC      0x800024c ; __scatterload_zeroinit + 16
        0x08000248:    c178        x.      STM      r1!,{r3-r6}
        0x0800024a:    d8fb        ..      BHI      0x8000244 ; __scatterload_zeroinit + 8
        0x0800024c:    0752        R.      LSLS     r2,r2,#29
        0x0800024e:    d300        ..      BCC      0x8000252 ; __scatterload_zeroinit + 22
        0x08000250:    c130        0.      STM      r1!,{r4,r5}
        0x08000252:    d500        ..      BPL      0x8000256 ; __scatterload_zeroinit + 26
        0x08000254:    600b        .`      STR      r3,[r1,#0]
        0x08000256:    4770        pG      BX       lr
    .text
    Reset_Handler
        0x08000258:    b672        r.      CPSID    i
        0x0800025a:    4808        .H      LDR      r0,[pc,#32] ; [0x800027c] = 0x800028d
        0x0800025c:    4780        .G      BLX      r0
        0x0800025e:    4808        .H      LDR      r0,[pc,#32] ; [0x8000280] = 0x80001c1
        0x08000260:    4700        .G      BX       r0
        0x08000262:    e7fe        ..      B        0x8000262 ; Reset_Handler + 10
    HardFault_Handler
        0x08000264:    e7fe        ..      B        HardFault_Handler ; 0x8000264
        0x08000266:    e7fe        ..      B        0x8000266 ; HardFault_Handler + 2
        0x08000268:    e7fe        ..      B        0x8000268 ; HardFault_Handler + 4
        0x0800026a:    e7fe        ..      B        0x800026a ; HardFault_Handler + 6
    AFC_PLL_Handler
    BOR_Handler
    CACHE_Handler
    EFUSE_Handler
    LIGHT_Handler
    PLL_Handler
    RC_CAL_Handler
        0x0800026c:    e7fe        ..      B        AFC_PLL_Handler ; 0x800026c
    $d
        0x0800026e:    0000        ..      DCW    0
    $t
    __user_initial_stackheap
        0x08000270:    4804        .H      LDR      r0,[pc,#16] ; [0x8000284] = 0x20005d98
        0x08000272:    4905        .I      LDR      r1,[pc,#20] ; [0x8000288] = 0x20005d98
        0x08000274:    4a03        .J      LDR      r2,[pc,#12] ; [0x8000284] = 0x20005d98
        0x08000276:    4b04        .K      LDR      r3,[pc,#16] ; [0x8000288] = 0x20005d98
        0x08000278:    4770        pG      BX       lr
    $d
        0x0800027a:    0000        ..      DCW    0
        0x0800027c:    0800028d    ....    DCD    134218381
        0x08000280:    080001c1    ....    DCD    134218177
        0x08000284:    20005d98    .].     DCD    536894872
        0x08000288:    20005d98    .].     DCD    536894872
    $t
    SystemInit
        0x0800028c:    b580        ..      PUSH     {r7,lr}
        0x0800028e:    480c        .H      LDR      r0,[pc,#48] ; [0x80002c0] = 0xe000ed08
        0x08000290:    490c        .I      LDR      r1,[pc,#48] ; [0x80002c4] = 0x8000100
        0x08000292:    6001        .`      STR      r1,[r0,#0]
        0x08000294:    f000f8d8    ....    BL       pmu_version_id_get ; 0x8000448
        0x08000298:    0901        ..      LSRS     r1,r0,#4
        0x0800029a:    0100        ..      LSLS     r0,r0,#4
        0x0800029c:    1840        @.      ADDS     r0,r0,r1
        0x0800029e:    b2c0        ..      UXTB     r0,r0
        0x080002a0:    2803        .(      CMP      r0,#3
        0x080002a2:    d801        ..      BHI      0x80002a8 ; SystemInit + 28
        0x080002a4:    f000f814    ....    BL       dcdc_vout_increase ; 0x80002d0
        0x080002a8:    4822        "H      LDR      r0,[pc,#136] ; [0x8000334] = 0xe000e180
        0x080002aa:    211f        .!      MOVS     r1,#0x1f
        0x080002ac:    6001        .`      STR      r1,[r0,#0]
        0x080002ae:    f3bf8f4f    ..O.    DSB      
        0x080002b2:    f3bf8f6f    ..o.    ISB      
        0x080002b6:    b662        b.      CPSIE    i
        0x080002b8:    4803        .H      LDR      r0,[pc,#12] ; [0x80002c8] = 0x2000589c
        0x080002ba:    4904        .I      LDR      r1,[pc,#16] ; [0x80002cc] = 0x5f5e100
        0x080002bc:    6001        .`      STR      r1,[r0,#0]
        0x080002be:    bd80        ..      POP      {r7,pc}
    $d
    __arm_cp.1_0
        0x080002c0:    e000ed08    ....    DCD    3758157064
    __arm_cp.1_1
        0x080002c4:    08000100    ....    DCD    134217984
    __arm_cp.1_3
        0x080002c8:    2000589c    .X.     DCD    536893596
    __arm_cp.1_4
        0x080002cc:    05f5e100    ....    DCD    100000000
    $t.79
    dcdc_vout_increase
        0x080002d0:    484f        OH      LDR      r0,[pc,#316] ; [0x8000410] = 0x40103456
        0x080002d2:    7801        .x      LDRB     r1,[r0,#0]
        0x080002d4:    22f0        ."      MOVS     r2,#0xf0
        0x080002d6:    400a        .@      ANDS     r2,r2,r1
        0x080002d8:    320a        .2      ADDS     r2,r2,#0xa
        0x080002da:    7002        .p      STRB     r2,[r0,#0]
        0x080002dc:    4770        pG      BX       lr
        0x080002de:    46c0        .F      MOV      r8,r8
    lbd_isr
        0x080002e0:    4d12        .M      LDR      r5,[pc,#72] ; [0x800032c] = 0x40103842
        0x080002e2:    7828        (x      LDRB     r0,[r5,#0]
        0x080002e4:    2640        @&      MOVS     r6,#0x40
        0x080002e6:    4330        0C      ORRS     r0,r0,r6
        0x080002e8:    7028        (p      STRB     r0,[r5,#0]
        0x080002ea:    7828        (x      LDRB     r0,[r5,#0]
        0x080002ec:    24bf        .$      MOVS     r4,#0xbf
        0x080002ee:    4020         @      ANDS     r0,r0,r4
        0x080002f0:    7028        (p      STRB     r0,[r5,#0]
        0x080002f2:    480f        .H      LDR      r0,[pc,#60] ; [0x8000330] = 0x20005cb8
        0x080002f4:    6800        .h      LDR      r0,[r0,#0]
        0x080002f6:    2800        .(      CMP      r0,#0
        0x080002f8:    d000        ..      BEQ      0x80002fc ; lbd_isr + 28
        0x080002fa:    4780        .G      BLX      r0
        0x080002fc:    7868        hx      LDRB     r0,[r5,#1]
        0x080002fe:    4330        0C      ORRS     r0,r0,r6
        0x08000300:    7068        hp      STRB     r0,[r5,#1]
        0x08000302:    2001        .       MOVS     r0,#1
        0x08000304:    0581        ..      LSLS     r1,r0,#22
        0x08000306:    4a0b        .J      LDR      r2,[pc,#44] ; [0x8000334] = 0xe000e180
        0x08000308:    6011        .`      STR      r1,[r2,#0]
        0x0800030a:    f3bf8f4f    ..O.    DSB      
        0x0800030e:    f3bf8f6f    ..o.    ISB      
        0x08000312:    4909        .I      LDR      r1,[pc,#36] ; [0x8000338] = 0x4010344b
        0x08000314:    780a        .x      LDRB     r2,[r1,#0]
        0x08000316:    2320         #      MOVS     r3,#0x20
        0x08000318:    4313        .C      ORRS     r3,r3,r2
        0x0800031a:    700b        .p      STRB     r3,[r1,#0]
        0x0800031c:    794a        Jy      LDRB     r2,[r1,#5]
        0x0800031e:    4022        "@      ANDS     r2,r2,r4
        0x08000320:    714a        Jq      STRB     r2,[r1,#5]
        0x08000322:    4906        .I      LDR      r1,[pc,#24] ; [0x800033c] = 0x40103406
        0x08000324:    780a        .x      LDRB     r2,[r1,#0]
        0x08000326:    4302        .C      ORRS     r2,r2,r0
        0x08000328:    700a        .p      STRB     r2,[r1,#0]
        0x0800032a:    e7fe        ..      B        0x800032a ; lbd_isr + 74
    $d.78
    __arm_cp.39_0
        0x0800032c:    40103842    B8.@    DCD    1074804802
    __arm_cp.39_1
        0x08000330:    20005cb8    .\.     DCD    536894648
    __arm_cp.39_2
        0x08000334:    e000e180    ....    DCD    3758154112
    __arm_cp.39_3
        0x08000338:    4010344b    K4.@    DCD    1074803787
    __arm_cp.39_4
        0x0800033c:    40103406    .4.@    DCD    1074803718
    $t.16
    pmu_clk_dcdc_set
        0x08000340:    b570        p.      PUSH     {r4-r6,lr}
        0x08000342:    4604        .F      MOV      r4,r0
        0x08000344:    4d15        .M      LDR      r5,[pc,#84] ; [0x800039c] = 0x40103405
        0x08000346:    1f6e        n.      SUBS     r6,r5,#5
        0x08000348:    f000f88a    ....    BL       $Ven$TT$L$$xtal_freq_get ; 0x8000460
        0x0800034c:    7831        1x      LDRB     r1,[r6,#0]
        0x0800034e:    2208        ."      MOVS     r2,#8
        0x08000350:    430a        .C      ORRS     r2,r2,r1
        0x08000352:    7032        2p      STRB     r2,[r6,#0]
        0x08000354:    1900        ..      ADDS     r0,r0,r4
        0x08000356:    0840        @.      LSRS     r0,r0,#1
        0x08000358:    4621        !F      MOV      r1,r4
        0x0800035a:    f000f887    ....    BL       $Ven$TT$L$$__aeabi_uidiv ; 0x800046c
        0x0800035e:    7829        )x      LDRB     r1,[r5,#0]
        0x08000360:    2207        ."      MOVS     r2,#7
        0x08000362:    400a        .@      ANDS     r2,r2,r1
        0x08000364:    00c0        ..      LSLS     r0,r0,#3
        0x08000366:    1880        ..      ADDS     r0,r0,r2
        0x08000368:    3808        .8      SUBS     r0,r0,#8
        0x0800036a:    7028        (p      STRB     r0,[r5,#0]
        0x0800036c:    7828        (x      LDRB     r0,[r5,#0]
        0x0800036e:    2102        .!      MOVS     r1,#2
        0x08000370:    4301        .C      ORRS     r1,r1,r0
        0x08000372:    7029        )p      STRB     r1,[r5,#0]
        0x08000374:    7828        (x      LDRB     r0,[r5,#0]
        0x08000376:    21fd        .!      MOVS     r1,#0xfd
        0x08000378:    4001        .@      ANDS     r1,r1,r0
        0x0800037a:    7029        )p      STRB     r1,[r5,#0]
        0x0800037c:    4808        .H      LDR      r0,[pc,#32] ; [0x80003a0] = 0x40103457
        0x0800037e:    78c1        .x      LDRB     r1,[r0,#3]
        0x08000380:    2218        ."      MOVS     r2,#0x18
        0x08000382:    430a        .C      ORRS     r2,r2,r1
        0x08000384:    70c2        .p      STRB     r2,[r0,#3]
        0x08000386:    78c1        .x      LDRB     r1,[r0,#3]
        0x08000388:    2220         "      MOVS     r2,#0x20
        0x0800038a:    430a        .C      ORRS     r2,r2,r1
        0x0800038c:    70c2        .p      STRB     r2,[r0,#3]
        0x0800038e:    7801        .x      LDRB     r1,[r0,#0]
        0x08000390:    22f8        ."      MOVS     r2,#0xf8
        0x08000392:    400a        .@      ANDS     r2,r2,r1
        0x08000394:    1d11        ..      ADDS     r1,r2,#4
        0x08000396:    7001        .p      STRB     r1,[r0,#0]
        0x08000398:    bd70        p.      POP      {r4-r6,pc}
        0x0800039a:    46c0        .F      MOV      r8,r8
    $d.17
    __arm_cp.8_0
        0x0800039c:    40103405    .4.@    DCD    1074803717
    __arm_cp.8_1
        0x080003a0:    40103457    W4.@    DCD    1074803799
    $t.30
    pmu_mode_get
        0x080003a4:    4819        .H      LDR      r0,[pc,#100] ; [0x800040c] = 0x200058b8
        0x080003a6:    7800        .x      LDRB     r0,[r0,#0]
        0x080003a8:    4770        pG      BX       lr
        0x080003aa:    46c0        .F      MOV      r8,r8
    pmu_mode_set
        0x080003ac:    b570        p.      PUSH     {r4-r6,lr}
        0x080003ae:    4605        .F      MOV      r5,r0
        0x080003b0:    4e16        .N      LDR      r6,[pc,#88] ; [0x800040c] = 0x200058b8
        0x080003b2:    7830        0x      LDRB     r0,[r6,#0]
        0x080003b4:    2400        .$      MOVS     r4,#0
        0x080003b6:    28ff        .(      CMP      r0,#0xff
        0x080003b8:    d126        &.      BNE      0x8000408 ; pmu_mode_set + 92
        0x080003ba:    f000f85d    ..].    BL       $Ven$TT$L$$efuse_read_pmu_mode ; 0x8000478
        0x080003be:    2d00        .-      CMP      r5,#0
        0x080003c0:    d003        ..      BEQ      0x80003ca ; pmu_mode_set + 30
        0x080003c2:    2800        .(      CMP      r0,#0
        0x080003c4:    d101        ..      BNE      0x80003ca ; pmu_mode_set + 30
        0x080003c6:    2401        .$      MOVS     r4,#1
        0x080003c8:    e01e        ..      B        0x8000408 ; pmu_mode_set + 92
        0x080003ca:    4811        .H      LDR      r0,[pc,#68] ; [0x8000410] = 0x40103456
        0x080003cc:    2d01        .-      CMP      r5,#1
        0x080003ce:    d00f        ..      BEQ      0x80003f0 ; pmu_mode_set + 68
        0x080003d0:    2d00        .-      CMP      r5,#0
        0x080003d2:    d118        ..      BNE      0x8000406 ; pmu_mode_set + 90
        0x080003d4:    7801        .x      LDRB     r1,[r0,#0]
        0x080003d6:    221f        ."      MOVS     r2,#0x1f
        0x080003d8:    400a        .@      ANDS     r2,r2,r1
        0x080003da:    7002        .p      STRB     r2,[r0,#0]
        0x080003dc:    7841        Ax      LDRB     r1,[r0,#1]
        0x080003de:    220f        ."      MOVS     r2,#0xf
        0x080003e0:    400a        .@      ANDS     r2,r2,r1
        0x080003e2:    32b0        .2      ADDS     r2,r2,#0xb0
        0x080003e4:    7042        Bp      STRB     r2,[r0,#1]
        0x080003e6:    213a        :!      MOVS     r1,#0x3a
        0x080003e8:    7081        .p      STRB     r1,[r0,#2]
        0x080003ea:    2122        "!      MOVS     r1,#0x22
        0x080003ec:    70c1        .p      STRB     r1,[r0,#3]
        0x080003ee:    e004        ..      B        0x80003fa ; pmu_mode_set + 78
        0x080003f0:    7841        Ax      LDRB     r1,[r0,#1]
        0x080003f2:    220f        ."      MOVS     r2,#0xf
        0x080003f4:    400a        .@      ANDS     r2,r2,r1
        0x080003f6:    32e0        .2      ADDS     r2,r2,#0xe0
        0x080003f8:    7042        Bp      STRB     r2,[r0,#1]
        0x080003fa:    210b        .!      MOVS     r1,#0xb
        0x080003fc:    7141        Aq      STRB     r1,[r0,#5]
        0x080003fe:    2120         !      MOVS     r1,#0x20
        0x08000400:    7181        .q      STRB     r1,[r0,#6]
        0x08000402:    216b        k!      MOVS     r1,#0x6b
        0x08000404:    71c1        .q      STRB     r1,[r0,#7]
        0x08000406:    7035        5p      STRB     r5,[r6,#0]
        0x08000408:    4620         F      MOV      r0,r4
        0x0800040a:    bd70        p.      POP      {r4-r6,pc}
    $d.29
    __arm_cp.14_0
        0x0800040c:    200058b8    .X.     DCD    536893624
    __arm_cp.14_1
        0x08000410:    40103456    V4.@    DCD    1074803798
    $t.12
    pmu_rf_pwr_off
        0x08000414:    4805        .H      LDR      r0,[pc,#20] ; [0x800042c] = 0x40103468
        0x08000416:    7801        .x      LDRB     r1,[r0,#0]
        0x08000418:    227f        ."      MOVS     r2,#0x7f
        0x0800041a:    400a        .@      ANDS     r2,r2,r1
        0x0800041c:    7002        .p      STRB     r2,[r0,#0]
        0x0800041e:    4770        pG      BX       lr
    pmu_rf_pwr_on
        0x08000420:    4802        .H      LDR      r0,[pc,#8] ; [0x800042c] = 0x40103468
        0x08000422:    7801        .x      LDRB     r1,[r0,#0]
        0x08000424:    2280        ."      MOVS     r2,#0x80
        0x08000426:    430a        .C      ORRS     r2,r2,r1
        0x08000428:    7002        .p      STRB     r2,[r0,#0]
        0x0800042a:    4770        pG      BX       lr
    $d.11
    __arm_cp.5_0
        0x0800042c:    40103468    h4.@    DCD    1074803816
    $t.67
    pmu_set_dig_vcore
        0x08000430:    2107        .!      MOVS     r1,#7
        0x08000432:    4001        .@      ANDS     r1,r1,r0
        0x08000434:    4803        .H      LDR      r0,[pc,#12] ; [0x8000444] = 0x40103450
        0x08000436:    7802        .x      LDRB     r2,[r0,#0]
        0x08000438:    23f8        .#      MOVS     r3,#0xf8
        0x0800043a:    4013        .@      ANDS     r3,r3,r2
        0x0800043c:    1859        Y.      ADDS     r1,r3,r1
        0x0800043e:    7001        .p      STRB     r1,[r0,#0]
        0x08000440:    4770        pG      BX       lr
        0x08000442:    46c0        .F      MOV      r8,r8
    $d.68
    __arm_cp.34_0
        0x08000444:    40103450    P4.@    DCD    1074803792
    $t.85
    pmu_version_id_get
        0x08000448:    4801        .H      LDR      r0,[pc,#4] ; [0x8000450] = 0x4010346d
        0x0800044a:    7800        .x      LDRB     r0,[r0,#0]
        0x0800044c:    4770        pG      BX       lr
        0x0800044e:    46c0        .F      MOV      r8,r8
    $d.86
    __arm_cp.43_0
        0x08000450:    4010346d    m4.@    DCD    1074803821
    $t
    $Ven$TT$L$$__rt_entry
        0x08000454:    b403        ..      PUSH     {r0,r1}
        0x08000456:    4801        .H      LDR      r0,[pc,#4] ; [0x800045c] = 0x20001027
        0x08000458:    9001        ..      STR      r0,[sp,#4]
        0x0800045a:    bd01        ..      POP      {r0,pc}
    $d
        0x0800045c:    20001027    '..     DCD    536875047
    $t
    $Ven$TT$L$$xtal_freq_get
        0x08000460:    b403        ..      PUSH     {r0,r1}
        0x08000462:    4801        .H      LDR      r0,[pc,#4] ; [0x8000468] = 0x20005475
        0x08000464:    9001        ..      STR      r0,[sp,#4]
        0x08000466:    bd01        ..      POP      {r0,pc}
    $d
        0x08000468:    20005475    uT.     DCD    536892533
    $t
    $Ven$TT$L$$__aeabi_uidiv
        0x0800046c:    b403        ..      PUSH     {r0,r1}
        0x0800046e:    4801        .H      LDR      r0,[pc,#4] ; [0x8000474] = 0x20001771
        0x08000470:    9001        ..      STR      r0,[sp,#4]
        0x08000472:    bd01        ..      POP      {r0,pc}
    $d
        0x08000474:    20001771    q..     DCD    536876913
    $t
    $Ven$TT$L$$efuse_read_pmu_mode
        0x08000478:    b403        ..      PUSH     {r0,r1}
        0x0800047a:    4801        .H      LDR      r0,[pc,#4] ; [0x8000480] = 0x20002935
        0x0800047c:    9001        ..      STR      r0,[sp,#4]
        0x0800047e:    bd01        ..      POP      {r0,pc}
    $d
        0x08000480:    20002935    5).     DCD    536881461
    $d.realdata
    Region$$Table$$Base
        0x08000484:    080004c8    ....    DCD    134218952
        0x08000488:    20001000    ...     DCD    536875008
        0x0800048c:    00004880    .H..    DCD    18560
        0x08000490:    0800021c    ....    DCD    134218268
        0x08000494:    08004d48    HM..    DCD    134237512
        0x08000498:    20005880    .X.     DCD    536893568
        0x0800049c:    00000068    h...    DCD    104
        0x080004a0:    0800021c    ....    DCD    134218268
        0x080004a4:    08004dc0    .M..    DCD    134237632
        0x080004a8:    20010000    ...     DCD    536936448
        0x080004ac:    00020000    ....    DCD    131072
        0x080004b0:    20001a54    T..     DCD    536877652
        0x080004b4:    08004db0    .M..    DCD    134237616
        0x080004b8:    200058e8    .X.     DCD    536893672
        0x080004bc:    000004b0    ....    DCD    1200
        0x080004c0:    0800023c    <...    DCD    134218300
    Region$$Table$$Limit

** Section #2 'ARM_LIB_STACK' (SHT_NOBITS) [SHF_ALLOC + SHF_WRITE]
    Size   : 4096 bytes (alignment 8)
    Address: 0x20000000


** Section #3 'RW_RAM' (SHT_PROGBITS) [SHF_ALLOC + SHF_EXECINSTR]
    Size   : 18560 bytes (alignment 8)
    Address: 0x20001000

    $t
    .ARM.Collect$$_printf_percent$$00000000
    _printf_percent
        0x20001000:    b510        ..      PUSH     {r4,lr}
    .ARM.Collect$$_printf_percent$$00000009
    _printf_d
        0x20001002:    2964        d)      CMP      r1,#0x64
        0x20001004:    d102        ..      BNE      _printf_s ; 0x2000100c
        0x20001006:    f000fae7    ....    BL       _printf_int_dec ; 0x200015d8
        0x2000100a:    bd10        ..      POP      {r4,pc}
    .ARM.Collect$$_printf_percent$$00000014
    _printf_s
        0x2000100c:    2973        s)      CMP      r1,#0x73
        0x2000100e:    d102        ..      BNE      _printf_percent_end ; 0x20001016
        0x20001010:    f000fcd3    ....    BL       _printf_string ; 0x200019ba
        0x20001014:    bd10        ..      POP      {r4,pc}
    .ARM.Collect$$_printf_percent$$00000017
    _printf_percent_end
        0x20001016:    2000        .       MOVS     r0,#0
        0x20001018:    bd10        ..      POP      {r4,pc}
    .ARM.Collect$$libinit$$00000000
    __rt_lib_init
        0x2000101a:    b51f        ..      PUSH     {r0-r4,lr}
    .ARM.Collect$$libinit$$00000002
    .ARM.Collect$$libinit$$00000004
    .ARM.Collect$$libinit$$00000006
    .ARM.Collect$$libinit$$0000000C
    .ARM.Collect$$libinit$$0000000E
    .ARM.Collect$$libinit$$0000000F
    __rt_lib_init_fp_1
    __rt_lib_init_heap_1
    __rt_lib_init_preinit_1
    __rt_lib_init_rand_2
    __rt_lib_init_relocate_pie_1
    __rt_lib_init_user_alloc_1
        0x2000101c:    f000fb3e    ..>.    BL       _rand_init ; 0x2000169c
    .ARM.Collect$$libinit$$00000010
    .ARM.Collect$$libinit$$00000013
    .ARM.Collect$$libinit$$00000015
    .ARM.Collect$$libinit$$00000017
    .ARM.Collect$$libinit$$00000019
    .ARM.Collect$$libinit$$0000001B
    .ARM.Collect$$libinit$$0000001D
    .ARM.Collect$$libinit$$0000001F
    .ARM.Collect$$libinit$$00000021
    .ARM.Collect$$libinit$$00000023
    .ARM.Collect$$libinit$$00000025
    .ARM.Collect$$libinit$$00000027
    .ARM.Collect$$libinit$$0000002E
    .ARM.Collect$$libinit$$00000030
    .ARM.Collect$$libinit$$00000032
    .ARM.Collect$$libinit$$00000034
    .ARM.Collect$$libinit$$00000035
    __rt_lib_init_alloca_1
    __rt_lib_init_argv_1
    __rt_lib_init_atexit_1
    __rt_lib_init_clock_1
    __rt_lib_init_cpp_1
    __rt_lib_init_exceptions_1
    __rt_lib_init_fp_trap_1
    __rt_lib_init_getenv_1
    __rt_lib_init_lc_collate_1
    __rt_lib_init_lc_ctype_1
    __rt_lib_init_lc_monetary_1
    __rt_lib_init_lc_numeric_1
    __rt_lib_init_lc_time_1
    __rt_lib_init_rand_1
    __rt_lib_init_return
    __rt_lib_init_signal_1
    __rt_lib_init_stdio_1
        0x20001020:    bd1f        ..      POP      {r0-r4,pc}
    .ARM.Collect$$libshutdown$$00000000
    __rt_lib_shutdown
        0x20001022:    b510        ..      PUSH     {r4,lr}
    .ARM.Collect$$libshutdown$$00000002
    .ARM.Collect$$libshutdown$$00000004
    .ARM.Collect$$libshutdown$$00000007
    .ARM.Collect$$libshutdown$$0000000A
    .ARM.Collect$$libshutdown$$0000000C
    .ARM.Collect$$libshutdown$$0000000F
    .ARM.Collect$$libshutdown$$00000010
    __rt_lib_shutdown_cpp_1
    __rt_lib_shutdown_fp_trap_1
    __rt_lib_shutdown_heap_1
    __rt_lib_shutdown_return
    __rt_lib_shutdown_signal_1
    __rt_lib_shutdown_stdio_1
    __rt_lib_shutdown_user_alloc_1
        0x20001024:    bd10        ..      POP      {r4,pc}
    .ARM.Collect$$rtentry$$00000000
    .ARM.Collect$$rtentry$$00000002
    .ARM.Collect$$rtentry$$00000007
    __rt_entry
    __rt_entry_presh_1
    __rt_entry_sh
        0x20001026:    4804        .H      LDR      r0,__lit__00000000 ; [0x20001038] = 0x20001000
        0x20001028:    4685        .F      MOV      sp,r0
    .ARM.Collect$$rtentry$$00000009
    .ARM.Collect$$rtentry$$0000000A
    __rt_entry_li
    __rt_entry_postsh_1
        0x2000102a:    f7fffff6    ....    BL       __rt_lib_init ; 0x2000101a
    .ARM.Collect$$rtentry$$0000000C
    .ARM.Collect$$rtentry$$0000000D
    __rt_entry_main
    __rt_entry_postli_1
        0x2000102e:    f002fe7f    ....    BL       main ; 0x20003d30
        0x20001032:    f000fd07    ....    BL       exit ; 0x20001a44
        0x20001036:    0000        ..      MOVS     r0,r0
    $d
    .ARM.Collect$$rtentry$$00002718
    __lit__00000000
        0x20001038:    20001000    ...     DCD    536875008
    $t
    .ARM.Collect$$rtexit$$00000000
    __rt_exit
        0x2000103c:    b403        ..      PUSH     {r0,r1}
    .ARM.Collect$$rtexit$$00000002
    .ARM.Collect$$rtexit$$00000003
    __rt_exit_ls
    __rt_exit_prels_1
        0x2000103e:    f7fffff0    ....    BL       __rt_lib_shutdown ; 0x20001022
    .ARM.Collect$$rtexit$$00000004
    __rt_exit_exit
        0x20001042:    bc03        ..      POP      {r0,r1}
        0x20001044:    f000fdb8    ....    BL       _sys_exit ; 0x20001bb8
    .emb_text
    __aeabi_memcpy4
    __aeabi_memcpy8
        0x20001048:    b570        p.      PUSH     {r4-r6,lr}
        0x2000104a:    4605        .F      MOV      r5,r0
        0x2000104c:    460c        .F      MOV      r4,r1
        0x2000104e:    4616        .F      MOV      r6,r2
        0x20001050:    e002        ..      B        0x20001058 ; __aeabi_memcpy4 + 16
        0x20001052:    cc0f        ..      LDM      r4!,{r0-r3}
        0x20001054:    c50f        ..      STM      r5!,{r0-r3}
        0x20001056:    3e10        .>      SUBS     r6,r6,#0x10
        0x20001058:    2e10        ..      CMP      r6,#0x10
        0x2000105a:    d2fa        ..      BCS      0x20001052 ; __aeabi_memcpy4 + 10
        0x2000105c:    2e08        ..      CMP      r6,#8
        0x2000105e:    d302        ..      BCC      0x20001066 ; __aeabi_memcpy4 + 30
        0x20001060:    cc03        ..      LDM      r4!,{r0,r1}
        0x20001062:    c503        ..      STM      r5!,{r0,r1}
        0x20001064:    3e08        .>      SUBS     r6,r6,#8
        0x20001066:    2e04        ..      CMP      r6,#4
        0x20001068:    d307        ..      BCC      0x2000107a ; __aeabi_memcpy4 + 50
        0x2000106a:    cc01        ..      LDM      r4!,{r0}
        0x2000106c:    c501        ..      STM      r5!,{r0}
        0x2000106e:    1f36        6.      SUBS     r6,r6,#4
        0x20001070:    e003        ..      B        0x2000107a ; __aeabi_memcpy4 + 50
        0x20001072:    7821        !x      LDRB     r1,[r4,#0]
        0x20001074:    7029        )p      STRB     r1,[r5,#0]
        0x20001076:    1c64        d.      ADDS     r4,r4,#1
        0x20001078:    1c6d        m.      ADDS     r5,r5,#1
        0x2000107a:    1e76        v.      SUBS     r6,r6,#1
        0x2000107c:    d2f9        ..      BCS      0x20001072 ; __aeabi_memcpy4 + 42
        0x2000107e:    bd70        p.      POP      {r4-r6,pc}
    adc_rdat_half_isr
        0x20001080:    4806        .H      LDR      r0,[pc,#24] ; [0x2000109c] = 0x40012068
        0x20001082:    6800        .h      LDR      r0,[r0,#0]
        0x20001084:    b280        ..      UXTH     r0,r0
        0x20001086:    2800        .(      CMP      r0,#0
        0x20001088:    d006        ..      BEQ      0x20001098 ; adc_rdat_half_isr + 24
        0x2000108a:    4905        .I      LDR      r1,[pc,#20] ; [0x200010a0] = 0xffff
        0x2000108c:    4288        .B      CMP      r0,r1
        0x2000108e:    d003        ..      BEQ      0x20001098 ; adc_rdat_half_isr + 24
        0x20001090:    4804        .H      LDR      r0,[pc,#16] ; [0x200010a4] = 0x20005bec
        0x20001092:    6801        .h      LDR      r1,[r0,#0]
        0x20001094:    1c49        I.      ADDS     r1,r1,#1
        0x20001096:    6001        .`      STR      r1,[r0,#0]
        0x20001098:    4770        pG      BX       lr
        0x2000109a:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.0_0
        0x2000109c:    40012068    h .@    DCD    1073815656
    __arm_cp.0_1
        0x200010a0:    0000ffff    ....    DCD    65535
    __arm_cp.0_2
        0x200010a4:    20005bec    .[.     DCD    536894444
    $t
    adc_rdat_end_isr
        0x200010a8:    4806        .H      LDR      r0,[pc,#24] ; [0x200010c4] = 0x40012068
        0x200010aa:    6800        .h      LDR      r0,[r0,#0]
        0x200010ac:    b280        ..      UXTH     r0,r0
        0x200010ae:    2800        .(      CMP      r0,#0
        0x200010b0:    d006        ..      BEQ      0x200010c0 ; adc_rdat_end_isr + 24
        0x200010b2:    4905        .I      LDR      r1,[pc,#20] ; [0x200010c8] = 0xffff
        0x200010b4:    4288        .B      CMP      r0,r1
        0x200010b6:    d003        ..      BEQ      0x200010c0 ; adc_rdat_end_isr + 24
        0x200010b8:    4804        .H      LDR      r0,[pc,#16] ; [0x200010cc] = 0x20005bec
        0x200010ba:    6801        .h      LDR      r1,[r0,#0]
        0x200010bc:    1c49        I.      ADDS     r1,r1,#1
        0x200010be:    6001        .`      STR      r1,[r0,#0]
        0x200010c0:    4770        pG      BX       lr
        0x200010c2:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.1_0
        0x200010c4:    40012068    h .@    DCD    1073815656
    __arm_cp.1_1
        0x200010c8:    0000ffff    ....    DCD    65535
    __arm_cp.1_2
        0x200010cc:    20005bec    .[.     DCD    536894444
    $t
    adc_rdat_handle
        0x200010d0:    4806        .H      LDR      r0,[pc,#24] ; [0x200010ec] = 0x40012068
        0x200010d2:    6800        .h      LDR      r0,[r0,#0]
        0x200010d4:    b280        ..      UXTH     r0,r0
        0x200010d6:    2800        .(      CMP      r0,#0
        0x200010d8:    d006        ..      BEQ      0x200010e8 ; adc_rdat_handle + 24
        0x200010da:    4905        .I      LDR      r1,[pc,#20] ; [0x200010f0] = 0xffff
        0x200010dc:    4288        .B      CMP      r0,r1
        0x200010de:    d003        ..      BEQ      0x200010e8 ; adc_rdat_handle + 24
        0x200010e0:    4804        .H      LDR      r0,[pc,#16] ; [0x200010f4] = 0x20005bec
        0x200010e2:    6801        .h      LDR      r1,[r0,#0]
        0x200010e4:    1c49        I.      ADDS     r1,r1,#1
        0x200010e6:    6001        .`      STR      r1,[r0,#0]
        0x200010e8:    4770        pG      BX       lr
        0x200010ea:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.2_0
        0x200010ec:    40012068    h .@    DCD    1073815656
    __arm_cp.2_1
        0x200010f0:    0000ffff    ....    DCD    65535
    __arm_cp.2_2
        0x200010f4:    20005bec    .[.     DCD    536894444
    $t
    rangeFftIsr
        0x200010f8:    4770        pG      BX       lr
        0x200010fa:    46c0        .F      MOV      r8,r8
    velocFftIsr
        0x200010fc:    4802        .H      LDR      r0,[pc,#8] ; [0x20001108] = 0x20005bec
        0x200010fe:    6801        .h      LDR      r1,[r0,#0]
        0x20001100:    1c49        I.      ADDS     r1,r1,#1
        0x20001102:    6001        .`      STR      r1,[r0,#0]
        0x20001104:    4770        pG      BX       lr
        0x20001106:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.4_0
        0x20001108:    20005bec    .[.     DCD    536894444
    $t
    GetTickCount
        0x2000110c:    4804        .H      LDR      r0,[pc,#16] ; [0x20001120] = 0x20005d90
        0x2000110e:    6800        .h      LDR      r0,[r0,#0]
        0x20001110:    4770        pG      BX       lr
        0x20001112:    46c0        .F      MOV      r8,r8
    SysTick_Handler
        0x20001114:    4802        .H      LDR      r0,[pc,#8] ; [0x20001120] = 0x20005d90
        0x20001116:    6801        .h      LDR      r1,[r0,#0]
        0x20001118:    1c49        I.      ADDS     r1,r1,#1
        0x2000111a:    6001        .`      STR      r1,[r0,#0]
        0x2000111c:    4770        pG      BX       lr
        0x2000111e:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.3_0
        0x20001120:    20005d90    .].     DCD    536894864
    $t
    critical_section_start
        0x20001124:    4806        .H      LDR      r0,[pc,#24] ; [0x20001140] = 0x20005ba8
        0x20001126:    6801        .h      LDR      r1,[r0,#0]
        0x20001128:    2900        .)      CMP      r1,#0
        0x2000112a:    d105        ..      BNE      0x20001138 ; critical_section_start + 20
        0x2000112c:    f3ef8110    ....    MRS      r1,PRIMASK
        0x20001130:    b672        r.      CPSID    i
        0x20001132:    4a04        .J      LDR      r2,[pc,#16] ; [0x20001144] = 0x20005bac
        0x20001134:    6011        .`      STR      r1,[r2,#0]
        0x20001136:    6801        .h      LDR      r1,[r0,#0]
        0x20001138:    1c49        I.      ADDS     r1,r1,#1
        0x2000113a:    6001        .`      STR      r1,[r0,#0]
        0x2000113c:    4770        pG      BX       lr
        0x2000113e:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.0_0
        0x20001140:    20005ba8    .[.     DCD    536894376
    __arm_cp.0_1
        0x20001144:    20005bac    .[.     DCD    536894380
    $t
    critical_section_end
        0x20001148:    4805        .H      LDR      r0,[pc,#20] ; [0x20001160] = 0x20005ba8
        0x2000114a:    6801        .h      LDR      r1,[r0,#0]
        0x2000114c:    1e49        I.      SUBS     r1,r1,#1
        0x2000114e:    6001        .`      STR      r1,[r0,#0]
        0x20001150:    d000        ..      BEQ      0x20001154 ; critical_section_end + 12
        0x20001152:    4770        pG      BX       lr
        0x20001154:    4803        .H      LDR      r0,[pc,#12] ; [0x20001164] = 0x20005bac
        0x20001156:    6800        .h      LDR      r0,[r0,#0]
        0x20001158:    f3808810    ....    MSR      PRIMASK,r0
        0x2000115c:    4770        pG      BX       lr
        0x2000115e:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.1_0
        0x20001160:    20005ba8    .[.     DCD    536894376
    __arm_cp.1_1
        0x20001164:    20005bac    .[.     DCD    536894380
    $t.6
    spifls_get_flash_uid
        0x20001168:    b510        ..      PUSH     {r4,lr}
        0x2000116a:    f7ffffdb    ....    BL       critical_section_start ; 0x20001124
        0x2000116e:    2001        .       MOVS     r0,#1
        0x20001170:    4601        .F      MOV      r1,r0
        0x20001172:    f003fee7    ....    BL       spifls_host_clear_fifo_data ; 0x20004f44
        0x20001176:    204b        K       MOVS     r0,#0x4b
        0x20001178:    2100        .!      MOVS     r1,#0
        0x2000117a:    2408        .$      MOVS     r4,#8
        0x2000117c:    460a        .F      MOV      r2,r1
        0x2000117e:    4623        #F      MOV      r3,r4
        0x20001180:    f003ff26    ..&.    BL       spifls_host_send_cmd ; 0x20004fd0
        0x20001184:    4803        .H      LDR      r0,[pc,#12] ; [0x20001194] = 0x20005cc8
        0x20001186:    1d00        ..      ADDS     r0,r0,#4
        0x20001188:    4621        !F      MOV      r1,r4
        0x2000118a:    f003fedd    ....    BL       spifls_host_get_rx_data ; 0x20004f48
        0x2000118e:    f7ffffdb    ....    BL       critical_section_end ; 0x20001148
        0x20001192:    bd10        ..      POP      {r4,pc}
    $d.7
    __arm_cp.3_0
        0x20001194:    20005cc8    .\.     DCD    536894664
    $t.10
    wait_wip_done
        0x20001198:    b5f0        ..      PUSH     {r4-r7,lr}
        0x2000119a:    b081        ..      SUB      sp,sp,#4
        0x2000119c:    4604        .F      MOV      r4,r0
        0x2000119e:    2100        .!      MOVS     r1,#0
        0x200011a0:    9100        ..      STR      r1,[sp,#0]
        0x200011a2:    480c        .H      LDR      r0,[pc,#48] ; [0x200011d4] = 0x200058dc
        0x200011a4:    7806        .x      LDRB     r6,[r0,#0]
        0x200011a6:    2001        .       MOVS     r0,#1
        0x200011a8:    f003fecc    ....    BL       spifls_host_clear_fifo_data ; 0x20004f44
        0x200011ac:    2502        .%      MOVS     r5,#2
        0x200011ae:    4035        5@      ANDS     r5,r5,r6
        0x200011b0:    2005        .       MOVS     r0,#5
        0x200011b2:    2601        .&      MOVS     r6,#1
        0x200011b4:    4621        !F      MOV      r1,r4
        0x200011b6:    462a        *F      MOV      r2,r5
        0x200011b8:    4633        3F      MOV      r3,r6
        0x200011ba:    f003ff09    ....    BL       spifls_host_send_cmd ; 0x20004fd0
        0x200011be:    466f        oF      MOV      r7,sp
        0x200011c0:    4638        8F      MOV      r0,r7
        0x200011c2:    4631        1F      MOV      r1,r6
        0x200011c4:    f003fec0    ....    BL       spifls_host_get_rx_data ; 0x20004f48
        0x200011c8:    7838        8x      LDRB     r0,[r7,#0]
        0x200011ca:    07c0        ..      LSLS     r0,r0,#31
        0x200011cc:    d1f0        ..      BNE      0x200011b0 ; wait_wip_done + 24
        0x200011ce:    b001        ..      ADD      sp,sp,#4
        0x200011d0:    bdf0        ..      POP      {r4-r7,pc}
        0x200011d2:    46c0        .F      MOV      r8,r8
    $d.11
    __arm_cp.5_0
        0x200011d4:    200058dc    .X.     DCD    536893660
    $t.16
    spifls_block_erase
        0x200011d8:    b570        p.      PUSH     {r4-r6,lr}
        0x200011da:    4604        .F      MOV      r4,r0
        0x200011dc:    f7ffffa2    ....    BL       critical_section_start ; 0x20001124
        0x200011e0:    f003feec    ....    BL       spifls_host_read_disable ; 0x20004fbc
        0x200011e4:    26ff        .&      MOVS     r6,#0xff
        0x200011e6:    2500        .%      MOVS     r5,#0
        0x200011e8:    4630        0F      MOV      r0,r6
        0x200011ea:    4621        !F      MOV      r1,r4
        0x200011ec:    462a        *F      MOV      r2,r5
        0x200011ee:    462b        +F      MOV      r3,r5
        0x200011f0:    f003feee    ....    BL       spifls_host_send_cmd ; 0x20004fd0
        0x200011f4:    0630        0.      LSLS     r0,r6,#24
        0x200011f6:    4626        &F      MOV      r6,r4
        0x200011f8:    4386        .C      BICS     r6,r6,r0
        0x200011fa:    2006        .       MOVS     r0,#6
        0x200011fc:    4631        1F      MOV      r1,r6
        0x200011fe:    462a        *F      MOV      r2,r5
        0x20001200:    462b        +F      MOV      r3,r5
        0x20001202:    f003fee5    ....    BL       spifls_host_send_cmd ; 0x20004fd0
        0x20001206:    20d8        .       MOVS     r0,#0xd8
        0x20001208:    4631        1F      MOV      r1,r6
        0x2000120a:    462a        *F      MOV      r2,r5
        0x2000120c:    462b        +F      MOV      r3,r5
        0x2000120e:    f003fedf    ....    BL       spifls_host_send_cmd ; 0x20004fd0
        0x20001212:    4630        0F      MOV      r0,r6
        0x20001214:    f7ffffc0    ....    BL       wait_wip_done ; 0x20001198
        0x20001218:    20a3        .       MOVS     r0,#0xa3
        0x2000121a:    4621        !F      MOV      r1,r4
        0x2000121c:    462a        *F      MOV      r2,r5
        0x2000121e:    462b        +F      MOV      r3,r5
        0x20001220:    f003fed6    ....    BL       spifls_host_send_cmd ; 0x20004fd0
        0x20001224:    f003fed2    ....    BL       spifls_host_read_enable ; 0x20004fcc
        0x20001228:    f7ffff8e    ....    BL       critical_section_end ; 0x20001148
        0x2000122c:    2001        .       MOVS     r0,#1
        0x2000122e:    bd70        p.      POP      {r4-r6,pc}
    spifls_sector_erase
        0x20001230:    b570        p.      PUSH     {r4-r6,lr}
        0x20001232:    4604        .F      MOV      r4,r0
        0x20001234:    f7ffff76    ..v.    BL       critical_section_start ; 0x20001124
        0x20001238:    f003fec0    ....    BL       spifls_host_read_disable ; 0x20004fbc
        0x2000123c:    26ff        .&      MOVS     r6,#0xff
        0x2000123e:    2500        .%      MOVS     r5,#0
        0x20001240:    4630        0F      MOV      r0,r6
        0x20001242:    4621        !F      MOV      r1,r4
        0x20001244:    462a        *F      MOV      r2,r5
        0x20001246:    462b        +F      MOV      r3,r5
        0x20001248:    f003fec2    ....    BL       spifls_host_send_cmd ; 0x20004fd0
        0x2000124c:    0630        0.      LSLS     r0,r6,#24
        0x2000124e:    4384        .C      BICS     r4,r4,r0
        0x20001250:    2006        .       MOVS     r0,#6
        0x20001252:    4621        !F      MOV      r1,r4
        0x20001254:    462a        *F      MOV      r2,r5
        0x20001256:    462b        +F      MOV      r3,r5
        0x20001258:    f003feba    ....    BL       spifls_host_send_cmd ; 0x20004fd0
        0x2000125c:    2020                MOVS     r0,#0x20
        0x2000125e:    4621        !F      MOV      r1,r4
        0x20001260:    462a        *F      MOV      r2,r5
        0x20001262:    462b        +F      MOV      r3,r5
        0x20001264:    f003feb4    ....    BL       spifls_host_send_cmd ; 0x20004fd0
        0x20001268:    4620         F      MOV      r0,r4
        0x2000126a:    f7ffff95    ....    BL       wait_wip_done ; 0x20001198
        0x2000126e:    f003fead    ....    BL       spifls_host_read_enable ; 0x20004fcc
        0x20001272:    f7ffff69    ..i.    BL       critical_section_end ; 0x20001148
        0x20001276:    2001        .       MOVS     r0,#1
        0x20001278:    bd70        p.      POP      {r4-r6,pc}
    spifls_chip_erase
        0x2000127a:    2001        .       MOVS     r0,#1
        0x2000127c:    4770        pG      BX       lr
        0x2000127e:    46c0        .F      MOV      r8,r8
    spifls_write
        0x20001280:    b5f0        ..      PUSH     {r4-r7,lr}
        0x20001282:    b085        ..      SUB      sp,sp,#0x14
        0x20001284:    4605        .F      MOV      r5,r0
        0x20001286:    2001        .       MOVS     r0,#1
        0x20001288:    2a00        .*      CMP      r2,#0
        0x2000128a:    d036        6.      BEQ      0x200012fa ; spifls_write + 122
        0x2000128c:    4607        .F      MOV      r7,r0
        0x2000128e:    9203        ..      STR      r2,[sp,#0xc]
        0x20001290:    9102        ..      STR      r1,[sp,#8]
        0x20001292:    f7ffff47    ..G.    BL       critical_section_start ; 0x20001124
        0x20001296:    f003fe91    ....    BL       spifls_host_read_disable ; 0x20004fbc
        0x2000129a:    20ff        .       MOVS     r0,#0xff
        0x2000129c:    9001        ..      STR      r0,[sp,#4]
        0x2000129e:    2600        .&      MOVS     r6,#0
        0x200012a0:    4629        )F      MOV      r1,r5
        0x200012a2:    4632        2F      MOV      r2,r6
        0x200012a4:    4633        3F      MOV      r3,r6
        0x200012a6:    f003fe93    ....    BL       spifls_host_send_cmd ; 0x20004fd0
        0x200012aa:    4815        .H      LDR      r0,[pc,#84] ; [0x20001300] = 0x200058dc
        0x200012ac:    7804        .x      LDRB     r4,[r0,#0]
        0x200012ae:    4630        0F      MOV      r0,r6
        0x200012b0:    9704        ..      STR      r7,[sp,#0x10]
        0x200012b2:    4639        9F      MOV      r1,r7
        0x200012b4:    f003fe46    ..F.    BL       spifls_host_clear_fifo_data ; 0x20004f44
        0x200012b8:    2702        .'      MOVS     r7,#2
        0x200012ba:    403c        <@      ANDS     r4,r4,r7
        0x200012bc:    0862        b.      LSRS     r2,r4,#1
        0x200012be:    9802        ..      LDR      r0,[sp,#8]
        0x200012c0:    9903        ..      LDR      r1,[sp,#0xc]
        0x200012c2:    f003feb5    ....    BL       spifls_host_send_tx_fifo_data ; 0x20005030
        0x200012c6:    9801        ..      LDR      r0,[sp,#4]
        0x200012c8:    0600        ..      LSLS     r0,r0,#24
        0x200012ca:    4385        .C      BICS     r5,r5,r0
        0x200012cc:    2006        .       MOVS     r0,#6
        0x200012ce:    4629        )F      MOV      r1,r5
        0x200012d0:    4632        2F      MOV      r2,r6
        0x200012d2:    4633        3F      MOV      r3,r6
        0x200012d4:    f003fe7c    ..|.    BL       spifls_host_send_cmd ; 0x20004fd0
        0x200012d8:    2c00        .,      CMP      r4,#0
        0x200012da:    d000        ..      BEQ      0x200012de ; spifls_write + 94
        0x200012dc:    2732        2'      MOVS     r7,#0x32
        0x200012de:    4638        8F      MOV      r0,r7
        0x200012e0:    4629        )F      MOV      r1,r5
        0x200012e2:    4632        2F      MOV      r2,r6
        0x200012e4:    4633        3F      MOV      r3,r6
        0x200012e6:    f003fe73    ..s.    BL       spifls_host_send_cmd ; 0x20004fd0
        0x200012ea:    4628        (F      MOV      r0,r5
        0x200012ec:    f7ffff54    ..T.    BL       wait_wip_done ; 0x20001198
        0x200012f0:    f003fe6c    ..l.    BL       spifls_host_read_enable ; 0x20004fcc
        0x200012f4:    f7ffff28    ..(.    BL       critical_section_end ; 0x20001148
        0x200012f8:    9804        ..      LDR      r0,[sp,#0x10]
        0x200012fa:    b005        ..      ADD      sp,sp,#0x14
        0x200012fc:    bdf0        ..      POP      {r4-r7,pc}
        0x200012fe:    46c0        .F      MOV      r8,r8
    $d.17
    __arm_cp.11_0
        0x20001300:    200058dc    .X.     DCD    536893660
    $t.18
    spifls_read
        0x20001304:    b570        p.      PUSH     {r4-r6,lr}
        0x20001306:    4614        .F      MOV      r4,r2
        0x20001308:    460d        .F      MOV      r5,r1
        0x2000130a:    4606        .F      MOV      r6,r0
        0x2000130c:    f7ffff0a    ....    BL       critical_section_start ; 0x20001124
        0x20001310:    4809        .H      LDR      r0,[pc,#36] ; [0x20001338] = 0x200058dc
        0x20001312:    7840        @x      LDRB     r0,[r0,#1]
        0x20001314:    2802        .(      CMP      r0,#2
        0x20001316:    d001        ..      BEQ      0x2000131c ; spifls_read + 24
        0x20001318:    203b        ;       MOVS     r0,#0x3b
        0x2000131a:    e000        ..      B        0x2000131e ; spifls_read + 26
        0x2000131c:    20eb        .       MOVS     r0,#0xeb
        0x2000131e:    b2a3        ..      UXTH     r3,r4
        0x20001320:    2200        ."      MOVS     r2,#0
        0x20001322:    4631        1F      MOV      r1,r6
        0x20001324:    f003fe54    ..T.    BL       spifls_host_send_cmd ; 0x20004fd0
        0x20001328:    4628        (F      MOV      r0,r5
        0x2000132a:    4621        !F      MOV      r1,r4
        0x2000132c:    f003fe0c    ....    BL       spifls_host_get_rx_data ; 0x20004f48
        0x20001330:    f7ffff0a    ....    BL       critical_section_end ; 0x20001148
        0x20001334:    2001        .       MOVS     r0,#1
        0x20001336:    bd70        p.      POP      {r4-r6,pc}
    $d.19
    __arm_cp.12_0
        0x20001338:    200058dc    .X.     DCD    536893660
    $t.23
    spi_flash_erase
        0x2000133c:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x2000133e:    460c        .F      MOV      r4,r1
        0x20001340:    4605        .F      MOV      r5,r0
        0x20001342:    42a5        .B      CMP      r5,r4
        0x20001344:    d207        ..      BCS      0x20001356 ; spi_flash_erase + 26
        0x20001346:    4628        (F      MOV      r0,r5
        0x20001348:    f7ffff72    ..r.    BL       spifls_sector_erase ; 0x20001230
        0x2000134c:    2001        .       MOVS     r0,#1
        0x2000134e:    0300        ..      LSLS     r0,r0,#12
        0x20001350:    182d        -.      ADDS     r5,r5,r0
        0x20001352:    0ca8        ..      LSRS     r0,r5,#18
        0x20001354:    d0f5        ..      BEQ      0x20001342 ; spi_flash_erase + 6
        0x20001356:    2000        .       MOVS     r0,#0
        0x20001358:    bdb0        ..      POP      {r4,r5,r7,pc}
    spi_flash_write
        0x2000135a:    b5f0        ..      PUSH     {r4-r7,lr}
        0x2000135c:    b087        ..      SUB      sp,sp,#0x1c
        0x2000135e:    461d        .F      MOV      r5,r3
        0x20001360:    460f        .F      MOV      r7,r1
        0x20001362:    4606        .F      MOV      r6,r0
        0x20001364:    2000        .       MOVS     r0,#0
        0x20001366:    6010        .`      STR      r0,[r2,#0]
        0x20001368:    24ff        .$      MOVS     r4,#0xff
        0x2000136a:    4630        0F      MOV      r0,r6
        0x2000136c:    43a0        .C      BICS     r0,r0,r4
        0x2000136e:    2101        .!      MOVS     r1,#1
        0x20001370:    020b        ..      LSLS     r3,r1,#8
        0x20001372:    2800        .(      CMP      r0,#0
        0x20001374:    9306        ..      STR      r3,[sp,#0x18]
        0x20001376:    d037        7.      BEQ      0x200013e8 ; spi_flash_write + 142
        0x20001378:    18c0        ..      ADDS     r0,r0,r3
        0x2000137a:    19b9        ..      ADDS     r1,r7,r6
        0x2000137c:    4281        .B      CMP      r1,r0
        0x2000137e:    d333        3.      BCC      0x200013e8 ; spi_flash_write + 142
        0x20001380:    9404        ..      STR      r4,[sp,#0x10]
        0x20001382:    9205        ..      STR      r2,[sp,#0x14]
        0x20001384:    1b81        ..      SUBS     r1,r0,r6
        0x20001386:    b28c        ..      UXTH     r4,r1
        0x20001388:    1c58        X.      ADDS     r0,r3,#1
        0x2000138a:    4284        .B      CMP      r4,r0
        0x2000138c:    d208        ..      BCS      0x200013a0 ; spi_flash_write + 70
        0x2000138e:    4630        0F      MOV      r0,r6
        0x20001390:    4629        )F      MOV      r1,r5
        0x20001392:    4622        "F      MOV      r2,r4
        0x20001394:    f7ffff74    ..t.    BL       spifls_write ; 0x20001280
        0x20001398:    4620         F      MOV      r0,r4
        0x2000139a:    4621        !F      MOV      r1,r4
        0x2000139c:    9c05        ..      LDR      r4,[sp,#0x14]
        0x2000139e:    e01b        ..      B        0x200013d8 ; spi_flash_write + 126
        0x200013a0:    4630        0F      MOV      r0,r6
        0x200013a2:    9101        ..      STR      r1,[sp,#4]
        0x200013a4:    4629        )F      MOV      r1,r5
        0x200013a6:    9402        ..      STR      r4,[sp,#8]
        0x200013a8:    461a        .F      MOV      r2,r3
        0x200013aa:    9703        ..      STR      r7,[sp,#0xc]
        0x200013ac:    461f        .F      MOV      r7,r3
        0x200013ae:    f7ffff67    ..g.    BL       spifls_write ; 0x20001280
        0x200013b2:    9c05        ..      LDR      r4,[sp,#0x14]
        0x200013b4:    6820         h      LDR      r0,[r4,#0]
        0x200013b6:    19c0        ..      ADDS     r0,r0,r7
        0x200013b8:    6020         `      STR      r0,[r4,#0]
        0x200013ba:    19f6        ..      ADDS     r6,r6,r7
        0x200013bc:    19ed        ..      ADDS     r5,r5,r7
        0x200013be:    9f03        ..      LDR      r7,[sp,#0xc]
        0x200013c0:    9804        ..      LDR      r0,[sp,#0x10]
        0x200013c2:    0200        ..      LSLS     r0,r0,#8
        0x200013c4:    9901        ..      LDR      r1,[sp,#4]
        0x200013c6:    1808        ..      ADDS     r0,r1,r0
        0x200013c8:    b282        ..      UXTH     r2,r0
        0x200013ca:    9204        ..      STR      r2,[sp,#0x10]
        0x200013cc:    4630        0F      MOV      r0,r6
        0x200013ce:    4629        )F      MOV      r1,r5
        0x200013d0:    f7ffff56    ..V.    BL       spifls_write ; 0x20001280
        0x200013d4:    9904        ..      LDR      r1,[sp,#0x10]
        0x200013d6:    9802        ..      LDR      r0,[sp,#8]
        0x200013d8:    1a3f        ?.      SUBS     r7,r7,r0
        0x200013da:    6820         h      LDR      r0,[r4,#0]
        0x200013dc:    1840        @.      ADDS     r0,r0,r1
        0x200013de:    6020         `      STR      r0,[r4,#0]
        0x200013e0:    186d        m.      ADDS     r5,r5,r1
        0x200013e2:    1876        v.      ADDS     r6,r6,r1
        0x200013e4:    4622        "F      MOV      r2,r4
        0x200013e6:    9b06        ..      LDR      r3,[sp,#0x18]
        0x200013e8:    2f00        ./      CMP      r7,#0
        0x200013ea:    d01e        ..      BEQ      0x2000142a ; spi_flash_write + 208
        0x200013ec:    b2f8        ..      UXTB     r0,r7
        0x200013ee:    9005        ..      STR      r0,[sp,#0x14]
        0x200013f0:    0a3c        <.      LSRS     r4,r7,#8
        0x200013f2:    d00e        ..      BEQ      0x20001412 ; spi_flash_write + 184
        0x200013f4:    4630        0F      MOV      r0,r6
        0x200013f6:    4629        )F      MOV      r1,r5
        0x200013f8:    4617        .F      MOV      r7,r2
        0x200013fa:    461a        .F      MOV      r2,r3
        0x200013fc:    f7ffff40    ..@.    BL       spifls_write ; 0x20001280
        0x20001400:    9b06        ..      LDR      r3,[sp,#0x18]
        0x20001402:    463a        :F      MOV      r2,r7
        0x20001404:    6838        8h      LDR      r0,[r7,#0]
        0x20001406:    18c0        ..      ADDS     r0,r0,r3
        0x20001408:    6038        8`      STR      r0,[r7,#0]
        0x2000140a:    18ed        ..      ADDS     r5,r5,r3
        0x2000140c:    18f6        ..      ADDS     r6,r6,r3
        0x2000140e:    1e64        d.      SUBS     r4,r4,#1
        0x20001410:    d1f0        ..      BNE      0x200013f4 ; spi_flash_write + 154
        0x20001412:    9f05        ..      LDR      r7,[sp,#0x14]
        0x20001414:    2f00        ./      CMP      r7,#0
        0x20001416:    d008        ..      BEQ      0x2000142a ; spi_flash_write + 208
        0x20001418:    4630        0F      MOV      r0,r6
        0x2000141a:    4629        )F      MOV      r1,r5
        0x2000141c:    4614        .F      MOV      r4,r2
        0x2000141e:    463a        :F      MOV      r2,r7
        0x20001420:    f7ffff2e    ....    BL       spifls_write ; 0x20001280
        0x20001424:    6820         h      LDR      r0,[r4,#0]
        0x20001426:    19c0        ..      ADDS     r0,r0,r7
        0x20001428:    6020         `      STR      r0,[r4,#0]
        0x2000142a:    2000        .       MOVS     r0,#0
        0x2000142c:    b007        ..      ADD      sp,sp,#0x1c
        0x2000142e:    bdf0        ..      POP      {r4-r7,pc}
    spi_flash_ll_read
        0x20001430:    b5f0        ..      PUSH     {r4-r7,lr}
        0x20001432:    b085        ..      SUB      sp,sp,#0x14
        0x20001434:    4616        .F      MOV      r6,r2
        0x20001436:    4604        .F      MOV      r4,r0
        0x20001438:    b2ca        ..      UXTB     r2,r1
        0x2000143a:    9104        ..      STR      r1,[sp,#0x10]
        0x2000143c:    0a0d        ..      LSRS     r5,r1,#8
        0x2000143e:    2001        .       MOVS     r0,#1
        0x20001440:    0207        ..      LSLS     r7,r0,#8
        0x20001442:    2000        .       MOVS     r0,#0
        0x20001444:    2d00        .-      CMP      r5,#0
        0x20001446:    d015        ..      BEQ      0x20001474 ; spi_flash_ll_read + 68
        0x20001448:    d014        ..      BEQ      0x20001474 ; spi_flash_ll_read + 68
        0x2000144a:    9202        ..      STR      r2,[sp,#8]
        0x2000144c:    9603        ..      STR      r6,[sp,#0xc]
        0x2000144e:    9301        ..      STR      r3,[sp,#4]
        0x20001450:    461e        .F      MOV      r6,r3
        0x20001452:    4620         F      MOV      r0,r4
        0x20001454:    4631        1F      MOV      r1,r6
        0x20001456:    463a        :F      MOV      r2,r7
        0x20001458:    f7ffff54    ..T.    BL       spifls_read ; 0x20001304
        0x2000145c:    19f6        ..      ADDS     r6,r6,r7
        0x2000145e:    19e4        ..      ADDS     r4,r4,r7
        0x20001460:    1e6d        m.      SUBS     r5,r5,#1
        0x20001462:    d1f6        ..      BNE      0x20001452 ; spi_flash_ll_read + 34
        0x20001464:    21ff        .!      MOVS     r1,#0xff
        0x20001466:    9d04        ..      LDR      r5,[sp,#0x10]
        0x20001468:    4628        (F      MOV      r0,r5
        0x2000146a:    4388        .C      BICS     r0,r0,r1
        0x2000146c:    9e03        ..      LDR      r6,[sp,#0xc]
        0x2000146e:    9a02        ..      LDR      r2,[sp,#8]
        0x20001470:    9b01        ..      LDR      r3,[sp,#4]
        0x20001472:    e000        ..      B        0x20001476 ; spi_flash_ll_read + 70
        0x20001474:    9d04        ..      LDR      r5,[sp,#0x10]
        0x20001476:    2a00        .*      CMP      r2,#0
        0x20001478:    d003        ..      BEQ      0x20001482 ; spi_flash_ll_read + 82
        0x2000147a:    1819        ..      ADDS     r1,r3,r0
        0x2000147c:    4620         F      MOV      r0,r4
        0x2000147e:    f7ffff41    ..A.    BL       spifls_read ; 0x20001304
        0x20001482:    6035        5`      STR      r5,[r6,#0]
        0x20001484:    2000        .       MOVS     r0,#0
        0x20001486:    b005        ..      ADD      sp,sp,#0x14
        0x20001488:    bdf0        ..      POP      {r4-r7,pc}
        0x2000148a:    46c0        .F      MOV      r8,r8
    spi_flash_cache_on
        0x2000148c:    4801        .H      LDR      r0,[pc,#4] ; [0x20001494] = 0x40107000
        0x2000148e:    4902        .I      LDR      r1,[pc,#8] ; [0x20001498] = 0x3060
        0x20001490:    6001        .`      STR      r1,[r0,#0]
        0x20001492:    4770        pG      BX       lr
    $d.27
    __arm_cp.20_0
        0x20001494:    40107000    .p.@    DCD    1074819072
    __arm_cp.20_1
        0x20001498:    00003060    `0..    DCD    12384
    $t.28
    spi_flash_cache_off
        0x2000149c:    4801        .H      LDR      r0,[pc,#4] ; [0x200014a4] = 0x40107000
        0x2000149e:    2100        .!      MOVS     r1,#0
        0x200014a0:    6001        .`      STR      r1,[r0,#0]
        0x200014a2:    4770        pG      BX       lr
    $d.29
    __arm_cp.21_0
        0x200014a4:    40107000    .p.@    DCD    1074819072
    $t.30
    spi_flash_deep_pd
        0x200014a8:    b580        ..      PUSH     {r7,lr}
        0x200014aa:    20b9        .       MOVS     r0,#0xb9
        0x200014ac:    2100        .!      MOVS     r1,#0
        0x200014ae:    460a        .F      MOV      r2,r1
        0x200014b0:    460b        .F      MOV      r3,r1
        0x200014b2:    f003fd8d    ....    BL       spifls_host_send_cmd ; 0x20004fd0
        0x200014b6:    bd80        ..      POP      {r7,pc}
    spi_flash_release_deep_pd
        0x200014b8:    b580        ..      PUSH     {r7,lr}
        0x200014ba:    20ab        .       MOVS     r0,#0xab
        0x200014bc:    2100        .!      MOVS     r1,#0
        0x200014be:    460a        .F      MOV      r2,r1
        0x200014c0:    460b        .F      MOV      r3,r1
        0x200014c2:    f003fd85    ....    BL       spifls_host_send_cmd ; 0x20004fd0
        0x200014c6:    bd80        ..      POP      {r7,pc}
    $t
    .text
    __use_no_semihosting
        0x200014c8:    4770        pG      BX       lr
    .text
    __aeabi_lmul
    _ll_mul
        0x200014ca:    4343        CC      MULS     r3,r0,r3
        0x200014cc:    4351        QC      MULS     r1,r2,r1
        0x200014ce:    b530        0.      PUSH     {r4,r5,lr}
        0x200014d0:    185c        \.      ADDS     r4,r3,r1
        0x200014d2:    0c01        ..      LSRS     r1,r0,#16
        0x200014d4:    0c13        ..      LSRS     r3,r2,#16
        0x200014d6:    460d        .F      MOV      r5,r1
        0x200014d8:    b292        ..      UXTH     r2,r2
        0x200014da:    435d        ]C      MULS     r5,r3,r5
        0x200014dc:    b280        ..      UXTH     r0,r0
        0x200014de:    4351        QC      MULS     r1,r2,r1
        0x200014e0:    192c        ,.      ADDS     r4,r5,r4
        0x200014e2:    4605        .F      MOV      r5,r0
        0x200014e4:    4355        UC      MULS     r5,r2,r5
        0x200014e6:    0c0a        ..      LSRS     r2,r1,#16
        0x200014e8:    0409        ..      LSLS     r1,r1,#16
        0x200014ea:    194d        M.      ADDS     r5,r1,r5
        0x200014ec:    4162        bA      ADCS     r2,r2,r4
        0x200014ee:    4358        XC      MULS     r0,r3,r0
        0x200014f0:    0c01        ..      LSRS     r1,r0,#16
        0x200014f2:    0400        ..      LSLS     r0,r0,#16
        0x200014f4:    1940        @.      ADDS     r0,r0,r5
        0x200014f6:    4151        QA      ADCS     r1,r1,r2
        0x200014f8:    bd30        0.      POP      {r4,r5,pc}
        0x200014fa:    0000        ..      MOVS     r0,r0
    .text
    __2printf
        0x200014fc:    b40f        ..      PUSH     {r0-r3}
        0x200014fe:    4905        .I      LDR      r1,[pc,#20] ; [0x20001514] = 0x20005ae4
        0x20001500:    b510        ..      PUSH     {r4,lr}
        0x20001502:    aa03        ..      ADD      r2,sp,#0xc
        0x20001504:    9802        ..      LDR      r0,[sp,#8]
        0x20001506:    f000fa5d    ..].    BL       _printf_char_file ; 0x200019c4
        0x2000150a:    bc10        ..      POP      {r4}
        0x2000150c:    bc08        ..      POP      {r3}
        0x2000150e:    b004        ..      ADD      sp,sp,#0x10
        0x20001510:    4718        .G      BX       r3
    $d
        0x20001512:    0000        ..      DCW    0
        0x20001514:    20005ae4    .Z.     DCD    536894180
    $t
    .text
    __printf
        0x20001518:    b5f8        ..      PUSH     {r3-r7,lr}
        0x2000151a:    460e        .F      MOV      r6,r1
        0x2000151c:    4604        .F      MOV      r4,r0
        0x2000151e:    2000        .       MOVS     r0,#0
        0x20001520:    6220         b      STR      r0,[r4,#0x20]
        0x20001522:    4620         F      MOV      r0,r4
        0x20001524:    68e1        .h      LDR      r1,[r4,#0xc]
        0x20001526:    4788        .G      BLX      r1
        0x20001528:    2800        .(      CMP      r0,#0
        0x2000152a:    d029        ).      BEQ      0x20001580 ; __printf + 104
        0x2000152c:    2825        %(      CMP      r0,#0x25
        0x2000152e:    d002        ..      BEQ      0x20001536 ; __printf + 30
        0x20001530:    6862        bh      LDR      r2,[r4,#4]
        0x20001532:    68a1        .h      LDR      r1,[r4,#8]
        0x20001534:    e020         .      B        0x20001578 ; __printf + 96
        0x20001536:    68e1        .h      LDR      r1,[r4,#0xc]
        0x20001538:    4620         F      MOV      r0,r4
        0x2000153a:    2700        .'      MOVS     r7,#0
        0x2000153c:    4788        .G      BLX      r1
        0x2000153e:    0005        ..      MOVS     r5,r0
        0x20001540:    d01e        ..      BEQ      0x20001580 ; __printf + 104
        0x20001542:    4628        (F      MOV      r0,r5
        0x20001544:    3841        A8      SUBS     r0,r0,#0x41
        0x20001546:    2819        .(      CMP      r0,#0x19
        0x20001548:    d802        ..      BHI      0x20001550 ; __printf + 56
        0x2000154a:    2701        .'      MOVS     r7,#1
        0x2000154c:    02ff        ..      LSLS     r7,r7,#11
        0x2000154e:    3520         5      ADDS     r5,r5,#0x20
        0x20001550:    4632        2F      MOV      r2,r6
        0x20001552:    4620         F      MOV      r0,r4
        0x20001554:    6027        '`      STR      r7,[r4,#0]
        0x20001556:    4629        )F      MOV      r1,r5
        0x20001558:    f7fffd52    ..R.    BL       _printf_percent ; 0x20001000
        0x2000155c:    2800        .(      CMP      r0,#0
        0x2000155e:    d008        ..      BEQ      0x20001572 ; __printf + 90
        0x20001560:    2801        .(      CMP      r0,#1
        0x20001562:    d004        ..      BEQ      0x2000156e ; __printf + 86
        0x20001564:    1df6        ..      ADDS     r6,r6,#7
        0x20001566:    08f6        ..      LSRS     r6,r6,#3
        0x20001568:    00f6        ..      LSLS     r6,r6,#3
        0x2000156a:    3608        .6      ADDS     r6,r6,#8
        0x2000156c:    e7d9        ..      B        0x20001522 ; __printf + 10
        0x2000156e:    1d36        6.      ADDS     r6,r6,#4
        0x20001570:    e7d7        ..      B        0x20001522 ; __printf + 10
        0x20001572:    6862        bh      LDR      r2,[r4,#4]
        0x20001574:    4628        (F      MOV      r0,r5
        0x20001576:    68a1        .h      LDR      r1,[r4,#8]
        0x20001578:    4790        .G      BLX      r2
        0x2000157a:    6a20         j      LDR      r0,[r4,#0x20]
        0x2000157c:    1c40        @.      ADDS     r0,r0,#1
        0x2000157e:    e7cf        ..      B        0x20001520 ; __printf + 8
        0x20001580:    6a20         j      LDR      r0,[r4,#0x20]
        0x20001582:    bdf8        ..      POP      {r3-r7,pc}
    .text
    _printf_str
        0x20001584:    b570        p.      PUSH     {r4-r6,lr}
        0x20001586:    460c        .F      MOV      r4,r1
        0x20001588:    4605        .F      MOV      r5,r0
        0x2000158a:    2a01        .*      CMP      r2,#1
        0x2000158c:    d005        ..      BEQ      0x2000159a ; _printf_str + 22
        0x2000158e:    7828        (x      LDRB     r0,[r5,#0]
        0x20001590:    0680        ..      LSLS     r0,r0,#26
        0x20001592:    d500        ..      BPL      0x20001596 ; _printf_str + 18
        0x20001594:    69ea        .i      LDR      r2,[r5,#0x1c]
        0x20001596:    2300        .#      MOVS     r3,#0
        0x20001598:    e002        ..      B        0x200015a0 ; _printf_str + 28
        0x2000159a:    2301        .#      MOVS     r3,#1
        0x2000159c:    e005        ..      B        0x200015aa ; _printf_str + 38
        0x2000159e:    1c5b        [.      ADDS     r3,r3,#1
        0x200015a0:    4293        .B      CMP      r3,r2
        0x200015a2:    d202        ..      BCS      0x200015aa ; _printf_str + 38
        0x200015a4:    5ce0        .\      LDRB     r0,[r4,r3]
        0x200015a6:    2800        .(      CMP      r0,#0
        0x200015a8:    d1f9        ..      BNE      0x2000159e ; _printf_str + 26
        0x200015aa:    69a8        .i      LDR      r0,[r5,#0x18]
        0x200015ac:    18e6        ..      ADDS     r6,r4,r3
        0x200015ae:    1ac0        ..      SUBS     r0,r0,r3
        0x200015b0:    61a8        .a      STR      r0,[r5,#0x18]
        0x200015b2:    6a28        (j      LDR      r0,[r5,#0x20]
        0x200015b4:    18c0        ..      ADDS     r0,r0,r3
        0x200015b6:    6228        (b      STR      r0,[r5,#0x20]
        0x200015b8:    4628        (F      MOV      r0,r5
        0x200015ba:    46c0        .F      MOV      r8,r8
        0x200015bc:    46c0        .F      MOV      r8,r8
        0x200015be:    e004        ..      B        0x200015ca ; _printf_str + 70
        0x200015c0:    686a        jh      LDR      r2,[r5,#4]
        0x200015c2:    7820         x      LDRB     r0,[r4,#0]
        0x200015c4:    68a9        .h      LDR      r1,[r5,#8]
        0x200015c6:    1c64        d.      ADDS     r4,r4,#1
        0x200015c8:    4790        .G      BLX      r2
        0x200015ca:    42b4        .B      CMP      r4,r6
        0x200015cc:    d3f8        ..      BCC      0x200015c0 ; _printf_str + 60
        0x200015ce:    4628        (F      MOV      r0,r5
        0x200015d0:    46c0        .F      MOV      r8,r8
        0x200015d2:    46c0        .F      MOV      r8,r8
        0x200015d4:    bd70        p.      POP      {r4-r6,pc}
        0x200015d6:    0000        ..      MOVS     r0,r0
    .text
    _printf_int_dec
        0x200015d8:    b5f7        ..      PUSH     {r0-r2,r4-r7,lr}
        0x200015da:    2500        .%      MOVS     r5,#0
        0x200015dc:    2975        u)      CMP      r1,#0x75
        0x200015de:    6810        .h      LDR      r0,[r2,#0]
        0x200015e0:    9900        ..      LDR      r1,[sp,#0]
        0x200015e2:    a614        ..      ADR      r6,{pc}+0x52 ; 0x20001634
        0x200015e4:    d011        ..      BEQ      0x2000160a ; _printf_int_dec + 50
        0x200015e6:    46c0        .F      MOV      r8,r8
        0x200015e8:    46c0        .F      MOV      r8,r8
        0x200015ea:    2800        .(      CMP      r0,#0
        0x200015ec:    da02        ..      BGE      0x200015f4 ; _printf_int_dec + 28
        0x200015ee:    4240        @B      RSBS     r0,r0,#0
        0x200015f0:    a611        ..      ADR      r6,{pc}+0x48 ; 0x20001638
        0x200015f2:    e008        ..      B        0x20001606 ; _printf_int_dec + 46
        0x200015f4:    9900        ..      LDR      r1,[sp,#0]
        0x200015f6:    6809        .h      LDR      r1,[r1,#0]
        0x200015f8:    078a        ..      LSLS     r2,r1,#30
        0x200015fa:    d501        ..      BPL      0x20001600 ; _printf_int_dec + 40
        0x200015fc:    a60f        ..      ADR      r6,{pc}+0x40 ; 0x2000163c
        0x200015fe:    e002        ..      B        0x20001606 ; _printf_int_dec + 46
        0x20001600:    0749        I.      LSLS     r1,r1,#29
        0x20001602:    d504        ..      BPL      0x2000160e ; _printf_int_dec + 54
        0x20001604:    a60e        ..      ADR      r6,{pc}+0x3c ; 0x20001640
        0x20001606:    2501        .%      MOVS     r5,#1
        0x20001608:    e001        ..      B        0x2000160e ; _printf_int_dec + 54
        0x2000160a:    46c0        .F      MOV      r8,r8
        0x2000160c:    46c0        .F      MOV      r8,r8
        0x2000160e:    9f00        ..      LDR      r7,[sp,#0]
        0x20001610:    2400        .$      MOVS     r4,#0
        0x20001612:    3724        $7      ADDS     r7,r7,#0x24
        0x20001614:    e004        ..      B        0x20001620 ; _printf_int_dec + 72
        0x20001616:    f000f9e9    ....    BL       __rt_udiv10 ; 0x200019ec
        0x2000161a:    3130        01      ADDS     r1,r1,#0x30
        0x2000161c:    5539        9U      STRB     r1,[r7,r4]
        0x2000161e:    1c64        d.      ADDS     r4,r4,#1
        0x20001620:    2800        .(      CMP      r0,#0
        0x20001622:    d1f8        ..      BNE      0x20001616 ; _printf_int_dec + 62
        0x20001624:    462b        +F      MOV      r3,r5
        0x20001626:    4632        2F      MOV      r2,r6
        0x20001628:    4621        !F      MOV      r1,r4
        0x2000162a:    9800        ..      LDR      r0,[sp,#0]
        0x2000162c:    f000f95a    ..Z.    BL       _printf_int_common ; 0x200018e4
        0x20001630:    bdfe        ..      POP      {r1-r7,pc}
    $d
        0x20001632:    0000        ..      DCW    0
        0x20001634:    00000000    ....    DCD    0
        0x20001638:    0000002d    -...    DCD    45
        0x2000163c:    0000002b    +...    DCD    43
        0x20001640:    00000020     ...    DCD    32
    $t
    .text
    puts
        0x20001644:    b510        ..      PUSH     {r4,lr}
        0x20001646:    4604        .F      MOV      r4,r0
        0x20001648:    e003        ..      B        0x20001652 ; puts + 14
        0x2000164a:    f001fc03    ....    BL       fputc ; 0x20002e54
        0x2000164e:    1c40        @.      ADDS     r0,r0,#1
        0x20001650:    d008        ..      BEQ      0x20001664 ; puts + 32
        0x20001652:    7820         x      LDRB     r0,[r4,#0]
        0x20001654:    4905        .I      LDR      r1,[pc,#20] ; [0x2000166c] = 0x20005ae4
        0x20001656:    1c64        d.      ADDS     r4,r4,#1
        0x20001658:    2800        .(      CMP      r0,#0
        0x2000165a:    d1f6        ..      BNE      0x2000164a ; puts + 6
        0x2000165c:    200a        .       MOVS     r0,#0xa
        0x2000165e:    f001fbf9    ....    BL       fputc ; 0x20002e54
        0x20001662:    bd10        ..      POP      {r4,pc}
        0x20001664:    2000        .       MOVS     r0,#0
        0x20001666:    43c0        .C      MVNS     r0,r0
        0x20001668:    bd10        ..      POP      {r4,pc}
    $d
        0x2000166a:    0000        ..      DCW    0
        0x2000166c:    20005ae4    .Z.     DCD    536894180
    $t
    .text
    srand
        0x20001670:    4a0b        .J      LDR      r2,[pc,#44] ; [0x200016a0] = 0x20005964
        0x20001672:    b530        0.      PUSH     {r4,r5,lr}
        0x20001674:    4611        .F      MOV      r1,r2
        0x20001676:    4c0b        .L      LDR      r4,[pc,#44] ; [0x200016a4] = 0x66d619e1
        0x20001678:    3160        `1      ADDS     r1,r1,#0x60
        0x2000167a:    460b        .F      MOV      r3,r1
        0x2000167c:    3bdc        .;      SUBS     r3,r3,#0xdc
        0x2000167e:    c10c        ..      STM      r1!,{r2,r3}
        0x20001680:    2137        7!      MOVS     r1,#0x37
        0x20001682:    e006        ..      B        0x20001692 ; srand + 34
        0x20001684:    0c02        ..      LSRS     r2,r0,#16
        0x20001686:    008d        ..      LSLS     r5,r1,#2
        0x20001688:    1812        ..      ADDS     r2,r2,r0
        0x2000168a:    515a        ZQ      STR      r2,[r3,r5]
        0x2000168c:    4a06        .J      LDR      r2,[pc,#24] ; [0x200016a8] = 0x10dcd
        0x2000168e:    4350        PC      MULS     r0,r2,r0
        0x20001690:    1900        ..      ADDS     r0,r0,r4
        0x20001692:    460a        .F      MOV      r2,r1
        0x20001694:    1e49        I.      SUBS     r1,r1,#1
        0x20001696:    2a00        .*      CMP      r2,#0
        0x20001698:    dcf4        ..      BGT      0x20001684 ; srand + 20
        0x2000169a:    bd30        0.      POP      {r4,r5,pc}
    _rand_init
        0x2000169c:    2001        .       MOVS     r0,#1
        0x2000169e:    e7e7        ..      B        srand ; 0x20001670
    $d
        0x200016a0:    20005964    dY.     DCD    536893796
        0x200016a4:    66d619e1    ...f    DCD    1725307361
        0x200016a8:    00010dcd    ....    DCD    69069
    $t
    .text
    __aeabi_memcpy
    __rt_memcpy
        0x200016ac:    b5f8        ..      PUSH     {r3-r7,lr}
        0x200016ae:    2a04        .*      CMP      r2,#4
        0x200016b0:    d32c        ,.      BCC      0x2000170c ; __aeabi_memcpy + 96
        0x200016b2:    0783        ..      LSLS     r3,r0,#30
        0x200016b4:    d012        ..      BEQ      0x200016dc ; __aeabi_memcpy + 48
        0x200016b6:    780b        .x      LDRB     r3,[r1,#0]
        0x200016b8:    1c49        I.      ADDS     r1,r1,#1
        0x200016ba:    7003        .p      STRB     r3,[r0,#0]
        0x200016bc:    1c40        @.      ADDS     r0,r0,#1
        0x200016be:    1e52        R.      SUBS     r2,r2,#1
        0x200016c0:    0783        ..      LSLS     r3,r0,#30
        0x200016c2:    d00b        ..      BEQ      0x200016dc ; __aeabi_memcpy + 48
        0x200016c4:    780b        .x      LDRB     r3,[r1,#0]
        0x200016c6:    1c49        I.      ADDS     r1,r1,#1
        0x200016c8:    7003        .p      STRB     r3,[r0,#0]
        0x200016ca:    1c40        @.      ADDS     r0,r0,#1
        0x200016cc:    1e52        R.      SUBS     r2,r2,#1
        0x200016ce:    0783        ..      LSLS     r3,r0,#30
        0x200016d0:    d004        ..      BEQ      0x200016dc ; __aeabi_memcpy + 48
        0x200016d2:    780b        .x      LDRB     r3,[r1,#0]
        0x200016d4:    1c49        I.      ADDS     r1,r1,#1
        0x200016d6:    7003        .p      STRB     r3,[r0,#0]
        0x200016d8:    1c40        @.      ADDS     r0,r0,#1
        0x200016da:    1e52        R.      SUBS     r2,r2,#1
        0x200016dc:    078b        ..      LSLS     r3,r1,#30
        0x200016de:    0f9b        ..      LSRS     r3,r3,#30
        0x200016e0:    d005        ..      BEQ      0x200016ee ; __aeabi_memcpy + 66
        0x200016e2:    1ac9        ..      SUBS     r1,r1,r3
        0x200016e4:    00df        ..      LSLS     r7,r3,#3
        0x200016e6:    2320         #      MOVS     r3,#0x20
        0x200016e8:    1bde        ..      SUBS     r6,r3,r7
        0x200016ea:    c908        ..      LDM      r1!,{r3}
        0x200016ec:    e00a        ..      B        0x20001704 ; __aeabi_memcpy + 88
        0x200016ee:    f7fffcab    ....    BL       __aeabi_memcpy4 ; 0x20001048
        0x200016f2:    bdf8        ..      POP      {r3-r7,pc}
        0x200016f4:    461d        .F      MOV      r5,r3
        0x200016f6:    c908        ..      LDM      r1!,{r3}
        0x200016f8:    40fd        .@      LSRS     r5,r5,r7
        0x200016fa:    461c        .F      MOV      r4,r3
        0x200016fc:    40b4        .@      LSLS     r4,r4,r6
        0x200016fe:    432c        ,C      ORRS     r4,r4,r5
        0x20001700:    c010        ..      STM      r0!,{r4}
        0x20001702:    1f12        ..      SUBS     r2,r2,#4
        0x20001704:    2a04        .*      CMP      r2,#4
        0x20001706:    d2f5        ..      BCS      0x200016f4 ; __aeabi_memcpy + 72
        0x20001708:    08f3        ..      LSRS     r3,r6,#3
        0x2000170a:    1ac9        ..      SUBS     r1,r1,r3
        0x2000170c:    1e52        R.      SUBS     r2,r2,#1
        0x2000170e:    d4f0        ..      BMI      0x200016f2 ; __aeabi_memcpy + 70
        0x20001710:    780b        .x      LDRB     r3,[r1,#0]
        0x20001712:    1c49        I.      ADDS     r1,r1,#1
        0x20001714:    7003        .p      STRB     r3,[r0,#0]
        0x20001716:    1c40        @.      ADDS     r0,r0,#1
        0x20001718:    1e52        R.      SUBS     r2,r2,#1
        0x2000171a:    d4ea        ..      BMI      0x200016f2 ; __aeabi_memcpy + 70
        0x2000171c:    780b        .x      LDRB     r3,[r1,#0]
        0x2000171e:    1c49        I.      ADDS     r1,r1,#1
        0x20001720:    7003        .p      STRB     r3,[r0,#0]
        0x20001722:    1c40        @.      ADDS     r0,r0,#1
        0x20001724:    2a01        .*      CMP      r2,#1
        0x20001726:    d4e4        ..      BMI      0x200016f2 ; __aeabi_memcpy + 70
        0x20001728:    7809        .x      LDRB     r1,[r1,#0]
        0x2000172a:    7001        .p      STRB     r1,[r0,#0]
        0x2000172c:    bdf8        ..      POP      {r3-r7,pc}
    .text
    _memset_w
        0x2000172e:    e001        ..      B        0x20001734 ; _memset_w + 6
        0x20001730:    c004        ..      STM      r0!,{r2}
        0x20001732:    1f09        ..      SUBS     r1,r1,#4
        0x20001734:    2904        .)      CMP      r1,#4
        0x20001736:    d2fb        ..      BCS      0x20001730 ; _memset_w + 2
        0x20001738:    078b        ..      LSLS     r3,r1,#30
        0x2000173a:    d501        ..      BPL      0x20001740 ; _memset_w + 18
        0x2000173c:    8002        ..      STRH     r2,[r0,#0]
        0x2000173e:    1c80        ..      ADDS     r0,r0,#2
        0x20001740:    07c9        ..      LSLS     r1,r1,#31
        0x20001742:    d000        ..      BEQ      0x20001746 ; _memset_w + 24
        0x20001744:    7002        .p      STRB     r2,[r0,#0]
        0x20001746:    4770        pG      BX       lr
    _memset
        0x20001748:    2900        .)      CMP      r1,#0
        0x2000174a:    d00b        ..      BEQ      0x20001764 ; _memset + 28
        0x2000174c:    07c3        ..      LSLS     r3,r0,#31
        0x2000174e:    d002        ..      BEQ      0x20001756 ; _memset + 14
        0x20001750:    7002        .p      STRB     r2,[r0,#0]
        0x20001752:    1c40        @.      ADDS     r0,r0,#1
        0x20001754:    1e49        I.      SUBS     r1,r1,#1
        0x20001756:    2902        .)      CMP      r1,#2
        0x20001758:    d304        ..      BCC      0x20001764 ; _memset + 28
        0x2000175a:    0783        ..      LSLS     r3,r0,#30
        0x2000175c:    d502        ..      BPL      0x20001764 ; _memset + 28
        0x2000175e:    8002        ..      STRH     r2,[r0,#0]
        0x20001760:    1c80        ..      ADDS     r0,r0,#2
        0x20001762:    1e89        ..      SUBS     r1,r1,#2
        0x20001764:    e7e3        ..      B        _memset_w ; 0x2000172e
    __aeabi_memclr
    __rt_memclr
        0x20001766:    2200        ."      MOVS     r2,#0
        0x20001768:    e7ee        ..      B        _memset ; 0x20001748
    __aeabi_memclr4
    __aeabi_memclr8
    __rt_memclr_w
        0x2000176a:    2200        ."      MOVS     r2,#0
        0x2000176c:    e7df        ..      B        _memset_w ; 0x2000172e
        0x2000176e:    0000        ..      MOVS     r0,r0
    .text
    __aeabi_uidiv
    __aeabi_uidivmod
        0x20001770:    2200        ."      MOVS     r2,#0
        0x20001772:    0903        ..      LSRS     r3,r0,#4
        0x20001774:    428b        .B      CMP      r3,r1
        0x20001776:    d32c        ,.      BCC      0x200017d2 ; __aeabi_idiv + 78
        0x20001778:    0a03        ..      LSRS     r3,r0,#8
        0x2000177a:    428b        .B      CMP      r3,r1
        0x2000177c:    d311        ..      BCC      0x200017a2 ; __aeabi_idiv + 30
        0x2000177e:    2300        .#      MOVS     r3,#0
        0x20001780:    469c        .F      MOV      r12,r3
        0x20001782:    e04e        N.      B        0x20001822 ; __aeabi_idiv + 158
    __aeabi_idiv
    __aeabi_idivmod
        0x20001784:    4603        .F      MOV      r3,r0
        0x20001786:    430b        .C      ORRS     r3,r3,r1
        0x20001788:    d43c        <.      BMI      0x20001804 ; __aeabi_idiv + 128
        0x2000178a:    2200        ."      MOVS     r2,#0
        0x2000178c:    0843        C.      LSRS     r3,r0,#1
        0x2000178e:    428b        .B      CMP      r3,r1
        0x20001790:    d331        1.      BCC      0x200017f6 ; __aeabi_idiv + 114
        0x20001792:    0903        ..      LSRS     r3,r0,#4
        0x20001794:    428b        .B      CMP      r3,r1
        0x20001796:    d31c        ..      BCC      0x200017d2 ; __aeabi_idiv + 78
        0x20001798:    0a03        ..      LSRS     r3,r0,#8
        0x2000179a:    428b        .B      CMP      r3,r1
        0x2000179c:    d301        ..      BCC      0x200017a2 ; __aeabi_idiv + 30
        0x2000179e:    4694        .F      MOV      r12,r2
        0x200017a0:    e03f        ?.      B        0x20001822 ; __aeabi_idiv + 158
        0x200017a2:    09c3        ..      LSRS     r3,r0,#7
        0x200017a4:    428b        .B      CMP      r3,r1
        0x200017a6:    d301        ..      BCC      0x200017ac ; __aeabi_idiv + 40
        0x200017a8:    01cb        ..      LSLS     r3,r1,#7
        0x200017aa:    1ac0        ..      SUBS     r0,r0,r3
        0x200017ac:    4152        RA      ADCS     r2,r2,r2
        0x200017ae:    0983        ..      LSRS     r3,r0,#6
        0x200017b0:    428b        .B      CMP      r3,r1
        0x200017b2:    d301        ..      BCC      0x200017b8 ; __aeabi_idiv + 52
        0x200017b4:    018b        ..      LSLS     r3,r1,#6
        0x200017b6:    1ac0        ..      SUBS     r0,r0,r3
        0x200017b8:    4152        RA      ADCS     r2,r2,r2
        0x200017ba:    0943        C.      LSRS     r3,r0,#5
        0x200017bc:    428b        .B      CMP      r3,r1
        0x200017be:    d301        ..      BCC      0x200017c4 ; __aeabi_idiv + 64
        0x200017c0:    014b        K.      LSLS     r3,r1,#5
        0x200017c2:    1ac0        ..      SUBS     r0,r0,r3
        0x200017c4:    4152        RA      ADCS     r2,r2,r2
        0x200017c6:    0903        ..      LSRS     r3,r0,#4
        0x200017c8:    428b        .B      CMP      r3,r1
        0x200017ca:    d301        ..      BCC      0x200017d0 ; __aeabi_idiv + 76
        0x200017cc:    010b        ..      LSLS     r3,r1,#4
        0x200017ce:    1ac0        ..      SUBS     r0,r0,r3
        0x200017d0:    4152        RA      ADCS     r2,r2,r2
        0x200017d2:    08c3        ..      LSRS     r3,r0,#3
        0x200017d4:    428b        .B      CMP      r3,r1
        0x200017d6:    d301        ..      BCC      0x200017dc ; __aeabi_idiv + 88
        0x200017d8:    00cb        ..      LSLS     r3,r1,#3
        0x200017da:    1ac0        ..      SUBS     r0,r0,r3
        0x200017dc:    4152        RA      ADCS     r2,r2,r2
        0x200017de:    0883        ..      LSRS     r3,r0,#2
        0x200017e0:    428b        .B      CMP      r3,r1
        0x200017e2:    d301        ..      BCC      0x200017e8 ; __aeabi_idiv + 100
        0x200017e4:    008b        ..      LSLS     r3,r1,#2
        0x200017e6:    1ac0        ..      SUBS     r0,r0,r3
        0x200017e8:    4152        RA      ADCS     r2,r2,r2
        0x200017ea:    0843        C.      LSRS     r3,r0,#1
        0x200017ec:    428b        .B      CMP      r3,r1
        0x200017ee:    d301        ..      BCC      0x200017f4 ; __aeabi_idiv + 112
        0x200017f0:    004b        K.      LSLS     r3,r1,#1
        0x200017f2:    1ac0        ..      SUBS     r0,r0,r3
        0x200017f4:    4152        RA      ADCS     r2,r2,r2
        0x200017f6:    1a41        A.      SUBS     r1,r0,r1
        0x200017f8:    d200        ..      BCS      0x200017fc ; __aeabi_idiv + 120
        0x200017fa:    4601        .F      MOV      r1,r0
        0x200017fc:    4152        RA      ADCS     r2,r2,r2
        0x200017fe:    4610        .F      MOV      r0,r2
        0x20001800:    4770        pG      BX       lr
        0x20001802:    e05d        ].      B        0x200018c0 ; __aeabi_idiv + 316
        0x20001804:    0fca        ..      LSRS     r2,r1,#31
        0x20001806:    d000        ..      BEQ      0x2000180a ; __aeabi_idiv + 134
        0x20001808:    4249        IB      RSBS     r1,r1,#0
        0x2000180a:    1003        ..      ASRS     r3,r0,#32
        0x2000180c:    d300        ..      BCC      0x20001810 ; __aeabi_idiv + 140
        0x2000180e:    4240        @B      RSBS     r0,r0,#0
        0x20001810:    4053        S@      EORS     r3,r3,r2
        0x20001812:    469c        .F      MOV      r12,r3
        0x20001814:    2200        ."      MOVS     r2,#0
        0x20001816:    0903        ..      LSRS     r3,r0,#4
        0x20001818:    428b        .B      CMP      r3,r1
        0x2000181a:    d32d        -.      BCC      0x20001878 ; __aeabi_idiv + 244
        0x2000181c:    0a03        ..      LSRS     r3,r0,#8
        0x2000181e:    428b        .B      CMP      r3,r1
        0x20001820:    d312        ..      BCC      0x20001848 ; __aeabi_idiv + 196
        0x20001822:    0189        ..      LSLS     r1,r1,#6
        0x20001824:    22fc        ."      MOVS     r2,#0xfc
        0x20001826:    ba12        ..      REV      r2,r2
        0x20001828:    0a03        ..      LSRS     r3,r0,#8
        0x2000182a:    428b        .B      CMP      r3,r1
        0x2000182c:    d30c        ..      BCC      0x20001848 ; __aeabi_idiv + 196
        0x2000182e:    0189        ..      LSLS     r1,r1,#6
        0x20001830:    1192        ..      ASRS     r2,r2,#6
        0x20001832:    428b        .B      CMP      r3,r1
        0x20001834:    d308        ..      BCC      0x20001848 ; __aeabi_idiv + 196
        0x20001836:    0189        ..      LSLS     r1,r1,#6
        0x20001838:    1192        ..      ASRS     r2,r2,#6
        0x2000183a:    428b        .B      CMP      r3,r1
        0x2000183c:    d304        ..      BCC      0x20001848 ; __aeabi_idiv + 196
        0x2000183e:    0189        ..      LSLS     r1,r1,#6
        0x20001840:    d03a        :.      BEQ      0x200018b8 ; __aeabi_idiv + 308
        0x20001842:    1192        ..      ASRS     r2,r2,#6
        0x20001844:    e000        ..      B        0x20001848 ; __aeabi_idiv + 196
        0x20001846:    0989        ..      LSRS     r1,r1,#6
        0x20001848:    09c3        ..      LSRS     r3,r0,#7
        0x2000184a:    428b        .B      CMP      r3,r1
        0x2000184c:    d301        ..      BCC      0x20001852 ; __aeabi_idiv + 206
        0x2000184e:    01cb        ..      LSLS     r3,r1,#7
        0x20001850:    1ac0        ..      SUBS     r0,r0,r3
        0x20001852:    4152        RA      ADCS     r2,r2,r2
        0x20001854:    0983        ..      LSRS     r3,r0,#6
        0x20001856:    428b        .B      CMP      r3,r1
        0x20001858:    d301        ..      BCC      0x2000185e ; __aeabi_idiv + 218
        0x2000185a:    018b        ..      LSLS     r3,r1,#6
        0x2000185c:    1ac0        ..      SUBS     r0,r0,r3
        0x2000185e:    4152        RA      ADCS     r2,r2,r2
        0x20001860:    0943        C.      LSRS     r3,r0,#5
        0x20001862:    428b        .B      CMP      r3,r1
        0x20001864:    d301        ..      BCC      0x2000186a ; __aeabi_idiv + 230
        0x20001866:    014b        K.      LSLS     r3,r1,#5
        0x20001868:    1ac0        ..      SUBS     r0,r0,r3
        0x2000186a:    4152        RA      ADCS     r2,r2,r2
        0x2000186c:    0903        ..      LSRS     r3,r0,#4
        0x2000186e:    428b        .B      CMP      r3,r1
        0x20001870:    d301        ..      BCC      0x20001876 ; __aeabi_idiv + 242
        0x20001872:    010b        ..      LSLS     r3,r1,#4
        0x20001874:    1ac0        ..      SUBS     r0,r0,r3
        0x20001876:    4152        RA      ADCS     r2,r2,r2
        0x20001878:    08c3        ..      LSRS     r3,r0,#3
        0x2000187a:    428b        .B      CMP      r3,r1
        0x2000187c:    d301        ..      BCC      0x20001882 ; __aeabi_idiv + 254
        0x2000187e:    00cb        ..      LSLS     r3,r1,#3
        0x20001880:    1ac0        ..      SUBS     r0,r0,r3
        0x20001882:    4152        RA      ADCS     r2,r2,r2
        0x20001884:    0883        ..      LSRS     r3,r0,#2
        0x20001886:    428b        .B      CMP      r3,r1
        0x20001888:    d301        ..      BCC      0x2000188e ; __aeabi_idiv + 266
        0x2000188a:    008b        ..      LSLS     r3,r1,#2
        0x2000188c:    1ac0        ..      SUBS     r0,r0,r3
        0x2000188e:    4152        RA      ADCS     r2,r2,r2
        0x20001890:    d2d9        ..      BCS      0x20001846 ; __aeabi_idiv + 194
        0x20001892:    0843        C.      LSRS     r3,r0,#1
        0x20001894:    428b        .B      CMP      r3,r1
        0x20001896:    d301        ..      BCC      0x2000189c ; __aeabi_idiv + 280
        0x20001898:    004b        K.      LSLS     r3,r1,#1
        0x2000189a:    1ac0        ..      SUBS     r0,r0,r3
        0x2000189c:    4152        RA      ADCS     r2,r2,r2
        0x2000189e:    1a41        A.      SUBS     r1,r0,r1
        0x200018a0:    d200        ..      BCS      0x200018a4 ; __aeabi_idiv + 288
        0x200018a2:    4601        .F      MOV      r1,r0
        0x200018a4:    4152        RA      ADCS     r2,r2,r2
        0x200018a6:    4610        .F      MOV      r0,r2
        0x200018a8:    4663        cF      MOV      r3,r12
        0x200018aa:    105b        [.      ASRS     r3,r3,#1
        0x200018ac:    d301        ..      BCC      0x200018b2 ; __aeabi_idiv + 302
        0x200018ae:    4240        @B      RSBS     r0,r0,#0
        0x200018b0:    2b00        .+      CMP      r3,#0
        0x200018b2:    d500        ..      BPL      0x200018b6 ; __aeabi_idiv + 306
        0x200018b4:    4249        IB      RSBS     r1,r1,#0
        0x200018b6:    4770        pG      BX       lr
        0x200018b8:    4663        cF      MOV      r3,r12
        0x200018ba:    105b        [.      ASRS     r3,r3,#1
        0x200018bc:    d300        ..      BCC      0x200018c0 ; __aeabi_idiv + 316
        0x200018be:    4240        @B      RSBS     r0,r0,#0
        0x200018c0:    b501        ..      PUSH     {r0,lr}
        0x200018c2:    4905        .I      LDR      r1,[pc,#20] ; [0x200018d8] = 0x7fffffff
        0x200018c4:    2800        .(      CMP      r0,#0
        0x200018c6:    dc02        ..      BGT      0x200018ce ; __aeabi_idiv + 330
        0x200018c8:    1c49        I.      ADDS     r1,r1,#1
        0x200018ca:    4008        .@      ANDS     r0,r0,r1
        0x200018cc:    e000        ..      B        0x200018d0 ; __aeabi_idiv + 332
        0x200018ce:    4608        .F      MOV      r0,r1
        0x200018d0:    46c0        .F      MOV      r8,r8
        0x200018d2:    46c0        .F      MOV      r8,r8
        0x200018d4:    bd02        ..      POP      {r1,pc}
        0x200018d6:    bf00        ..      NOP      
    $d
        0x200018d8:    7fffffff    ....    DCD    2147483647
    $t
    .text
    __use_two_region_memory
        0x200018dc:    4770        pG      BX       lr
    __rt_heap_escrow$2region
        0x200018de:    4770        pG      BX       lr
    __rt_heap_expand$2region
        0x200018e0:    4770        pG      BX       lr
    .text
    __I$use$semihosting
    __use_no_semihosting_swi
        0x200018e2:    4770        pG      BX       lr
    .text
    _printf_int_common
        0x200018e4:    b5ff        ..      PUSH     {r0-r7,lr}
        0x200018e6:    4604        .F      MOV      r4,r0
        0x200018e8:    460d        .F      MOV      r5,r1
        0x200018ea:    b081        ..      SUB      sp,sp,#4
        0x200018ec:    3024        $0      ADDS     r0,r0,#0x24
        0x200018ee:    9000        ..      STR      r0,[sp,#0]
        0x200018f0:    6821        !h      LDR      r1,[r4,#0]
        0x200018f2:    0688        ..      LSLS     r0,r1,#26
        0x200018f4:    d504        ..      BPL      0x20001900 ; _printf_int_common + 28
        0x200018f6:    2210        ."      MOVS     r2,#0x10
        0x200018f8:    69e0        .i      LDR      r0,[r4,#0x1c]
        0x200018fa:    4391        .C      BICS     r1,r1,r2
        0x200018fc:    6021        !`      STR      r1,[r4,#0]
        0x200018fe:    e000        ..      B        0x20001902 ; _printf_int_common + 30
        0x20001900:    2001        .       MOVS     r0,#1
        0x20001902:    42a8        .B      CMP      r0,r5
        0x20001904:    dd01        ..      BLE      0x2000190a ; _printf_int_common + 38
        0x20001906:    1b47        G.      SUBS     r7,r0,r5
        0x20001908:    e000        ..      B        0x2000190c ; _printf_int_common + 40
        0x2000190a:    2700        .'      MOVS     r7,#0
        0x2000190c:    9804        ..      LDR      r0,[sp,#0x10]
        0x2000190e:    69a1        .i      LDR      r1,[r4,#0x18]
        0x20001910:    197a        z.      ADDS     r2,r7,r5
        0x20001912:    1810        ..      ADDS     r0,r2,r0
        0x20001914:    1a08        ..      SUBS     r0,r1,r0
        0x20001916:    61a0        .a      STR      r0,[r4,#0x18]
        0x20001918:    7820         x      LDRB     r0,[r4,#0]
        0x2000191a:    06c0        ..      LSLS     r0,r0,#27
        0x2000191c:    d402        ..      BMI      0x20001924 ; _printf_int_common + 64
        0x2000191e:    4620         F      MOV      r0,r4
        0x20001920:    46c0        .F      MOV      r8,r8
        0x20001922:    46c0        .F      MOV      r8,r8
        0x20001924:    2600        .&      MOVS     r6,#0
        0x20001926:    e008        ..      B        0x2000193a ; _printf_int_common + 86
        0x20001928:    9803        ..      LDR      r0,[sp,#0xc]
        0x2000192a:    6862        bh      LDR      r2,[r4,#4]
        0x2000192c:    68a1        .h      LDR      r1,[r4,#8]
        0x2000192e:    5d80        .]      LDRB     r0,[r0,r6]
        0x20001930:    4790        .G      BLX      r2
        0x20001932:    6a20         j      LDR      r0,[r4,#0x20]
        0x20001934:    1c40        @.      ADDS     r0,r0,#1
        0x20001936:    1c76        v.      ADDS     r6,r6,#1
        0x20001938:    6220         b      STR      r0,[r4,#0x20]
        0x2000193a:    9804        ..      LDR      r0,[sp,#0x10]
        0x2000193c:    4286        .B      CMP      r6,r0
        0x2000193e:    dbf3        ..      BLT      0x20001928 ; _printf_int_common + 68
        0x20001940:    7820         x      LDRB     r0,[r4,#0]
        0x20001942:    06c0        ..      LSLS     r0,r0,#27
        0x20001944:    d50a        ..      BPL      0x2000195c ; _printf_int_common + 120
        0x20001946:    4620         F      MOV      r0,r4
        0x20001948:    46c0        .F      MOV      r8,r8
        0x2000194a:    46c0        .F      MOV      r8,r8
        0x2000194c:    e006        ..      B        0x2000195c ; _printf_int_common + 120
        0x2000194e:    6862        bh      LDR      r2,[r4,#4]
        0x20001950:    68a1        .h      LDR      r1,[r4,#8]
        0x20001952:    2030        0       MOVS     r0,#0x30
        0x20001954:    4790        .G      BLX      r2
        0x20001956:    6a20         j      LDR      r0,[r4,#0x20]
        0x20001958:    1c40        @.      ADDS     r0,r0,#1
        0x2000195a:    6220         b      STR      r0,[r4,#0x20]
        0x2000195c:    4638        8F      MOV      r0,r7
        0x2000195e:    1e7f        ..      SUBS     r7,r7,#1
        0x20001960:    2800        .(      CMP      r0,#0
        0x20001962:    dcf4        ..      BGT      0x2000194e ; _printf_int_common + 106
        0x20001964:    e007        ..      B        0x20001976 ; _printf_int_common + 146
        0x20001966:    9800        ..      LDR      r0,[sp,#0]
        0x20001968:    6862        bh      LDR      r2,[r4,#4]
        0x2000196a:    68a1        .h      LDR      r1,[r4,#8]
        0x2000196c:    5d40        @]      LDRB     r0,[r0,r5]
        0x2000196e:    4790        .G      BLX      r2
        0x20001970:    6a20         j      LDR      r0,[r4,#0x20]
        0x20001972:    1c40        @.      ADDS     r0,r0,#1
        0x20001974:    6220         b      STR      r0,[r4,#0x20]
        0x20001976:    4628        (F      MOV      r0,r5
        0x20001978:    1e6d        m.      SUBS     r5,r5,#1
        0x2000197a:    2800        .(      CMP      r0,#0
        0x2000197c:    dcf3        ..      BGT      0x20001966 ; _printf_int_common + 130
        0x2000197e:    4620         F      MOV      r0,r4
        0x20001980:    46c0        .F      MOV      r8,r8
        0x20001982:    46c0        .F      MOV      r8,r8
        0x20001984:    7820         x      LDRB     r0,[r4,#0]
        0x20001986:    0600        ..      LSLS     r0,r0,#24
        0x20001988:    d502        ..      BPL      0x20001990 ; _printf_int_common + 172
        0x2000198a:    2002        .       MOVS     r0,#2
        0x2000198c:    b005        ..      ADD      sp,sp,#0x14
        0x2000198e:    bdf0        ..      POP      {r4-r7,pc}
        0x20001990:    2001        .       MOVS     r0,#1
        0x20001992:    e7fb        ..      B        0x2000198c ; _printf_int_common + 168
    .text
    _printf_cs_common
        0x20001994:    b510        ..      PUSH     {r4,lr}
        0x20001996:    6943        Ci      LDR      r3,[r0,#0x14]
        0x20001998:    2b00        .+      CMP      r3,#0
        0x2000199a:    d002        ..      BEQ      0x200019a2 ; _printf_cs_common + 14
        0x2000199c:    46c0        .F      MOV      r8,r8
        0x2000199e:    46c0        .F      MOV      r8,r8
        0x200019a0:    e001        ..      B        0x200019a6 ; _printf_cs_common + 18
        0x200019a2:    f7fffdef    ....    BL       _printf_str ; 0x20001584
        0x200019a6:    2001        .       MOVS     r0,#1
        0x200019a8:    bd10        ..      POP      {r4,pc}
    _printf_char
        0x200019aa:    7812        .x      LDRB     r2,[r2,#0]
        0x200019ac:    4601        .F      MOV      r1,r0
        0x200019ae:    3124        $1      ADDS     r1,r1,#0x24
        0x200019b0:    700a        .p      STRB     r2,[r1,#0]
        0x200019b2:    2200        ."      MOVS     r2,#0
        0x200019b4:    704a        Jp      STRB     r2,[r1,#1]
        0x200019b6:    2201        ."      MOVS     r2,#1
        0x200019b8:    e7ec        ..      B        _printf_cs_common ; 0x20001994
    _printf_string
        0x200019ba:    6811        .h      LDR      r1,[r2,#0]
        0x200019bc:    2200        ."      MOVS     r2,#0
        0x200019be:    43d2        .C      MVNS     r2,r2
        0x200019c0:    e7e8        ..      B        _printf_cs_common ; 0x20001994
        0x200019c2:    0000        ..      MOVS     r0,r0
    .text
    _printf_char_file
        0x200019c4:    4b08        .K      LDR      r3,[pc,#32] ; [0x200019e8] = 0x1487
        0x200019c6:    b570        p.      PUSH     {r4-r6,lr}
        0x200019c8:    460d        .F      MOV      r5,r1
        0x200019ca:    447b        {D      ADD      r3,r3,pc
        0x200019cc:    f000f827    ..'.    BL       _printf_char_common ; 0x20001a1e
        0x200019d0:    4604        .F      MOV      r4,r0
        0x200019d2:    4628        (F      MOV      r0,r5
        0x200019d4:    f000ffd2    ....    BL       ferror ; 0x2000297c
        0x200019d8:    2800        .(      CMP      r0,#0
        0x200019da:    d002        ..      BEQ      0x200019e2 ; _printf_char_file + 30
        0x200019dc:    2000        .       MOVS     r0,#0
        0x200019de:    43c0        .C      MVNS     r0,r0
        0x200019e0:    bd70        p.      POP      {r4-r6,pc}
        0x200019e2:    4620         F      MOV      r0,r4
        0x200019e4:    bd70        p.      POP      {r4-r6,pc}
    $d
        0x200019e6:    0000        ..      DCW    0
        0x200019e8:    00001487    ....    DCD    5255
    $t
    .text
    __rt_udiv10
        0x200019ec:    4601        .F      MOV      r1,r0
        0x200019ee:    0880        ..      LSRS     r0,r0,#2
        0x200019f0:    1a08        ..      SUBS     r0,r1,r0
        0x200019f2:    0902        ..      LSRS     r2,r0,#4
        0x200019f4:    1810        ..      ADDS     r0,r2,r0
        0x200019f6:    0a02        ..      LSRS     r2,r0,#8
        0x200019f8:    1810        ..      ADDS     r0,r2,r0
        0x200019fa:    0c02        ..      LSRS     r2,r0,#16
        0x200019fc:    1810        ..      ADDS     r0,r2,r0
        0x200019fe:    08c0        ..      LSRS     r0,r0,#3
        0x20001a00:    0082        ..      LSLS     r2,r0,#2
        0x20001a02:    1812        ..      ADDS     r2,r2,r0
        0x20001a04:    0052        R.      LSLS     r2,r2,#1
        0x20001a06:    1a89        ..      SUBS     r1,r1,r2
        0x20001a08:    e001        ..      B        0x20001a0e ; __rt_udiv10 + 34
        0x20001a0a:    1c40        @.      ADDS     r0,r0,#1
        0x20001a0c:    390a        .9      SUBS     r1,r1,#0xa
        0x20001a0e:    290a        .)      CMP      r1,#0xa
        0x20001a10:    d2fb        ..      BCS      0x20001a0a ; __rt_udiv10 + 30
        0x20001a12:    4770        pG      BX       lr
    .text
    _printf_input_char
        0x20001a14:    6901        .i      LDR      r1,[r0,#0x10]
        0x20001a16:    1c4a        J.      ADDS     r2,r1,#1
        0x20001a18:    6102        .a      STR      r2,[r0,#0x10]
        0x20001a1a:    7808        .x      LDRB     r0,[r1,#0]
        0x20001a1c:    4770        pG      BX       lr
    _printf_char_common
        0x20001a1e:    b500        ..      PUSH     {lr}
        0x20001a20:    b08f        ..      SUB      sp,sp,#0x3c
        0x20001a22:    9102        ..      STR      r1,[sp,#8]
        0x20001a24:    2100        .!      MOVS     r1,#0
        0x20001a26:    9105        ..      STR      r1,[sp,#0x14]
        0x20001a28:    4905        .I      LDR      r1,[pc,#20] ; [0x20001a40] = 0xffffffe5
        0x20001a2a:    9301        ..      STR      r3,[sp,#4]
        0x20001a2c:    4479        yD      ADD      r1,r1,pc
        0x20001a2e:    9103        ..      STR      r1,[sp,#0xc]
        0x20001a30:    4611        .F      MOV      r1,r2
        0x20001a32:    9004        ..      STR      r0,[sp,#0x10]
        0x20001a34:    4668        hF      MOV      r0,sp
        0x20001a36:    f7fffd6f    ..o.    BL       __printf ; 0x20001518
        0x20001a3a:    b00f        ..      ADD      sp,sp,#0x3c
        0x20001a3c:    bd00        ..      POP      {pc}
    $d
        0x20001a3e:    0000        ..      DCW    0
        0x20001a40:    ffffffe5    ....    DCD    4294967269
    $t
    .text
    exit
        0x20001a44:    b510        ..      PUSH     {r4,lr}
        0x20001a46:    4604        .F      MOV      r4,r0
        0x20001a48:    46c0        .F      MOV      r8,r8
        0x20001a4a:    46c0        .F      MOV      r8,r8
        0x20001a4c:    4620         F      MOV      r0,r4
        0x20001a4e:    f7fffaf5    ....    BL       __rt_exit ; 0x2000103c
        0x20001a52:    bd10        ..      POP      {r4,pc}
    .text
    __decompress
    __decompress0
        0x20001a54:    b530        0.      PUSH     {r4,r5,lr}
        0x20001a56:    188c        ..      ADDS     r4,r1,r2
        0x20001a58:    7802        .x      LDRB     r2,[r0,#0]
        0x20001a5a:    1c40        @.      ADDS     r0,r0,#1
        0x20001a5c:    0713        ..      LSLS     r3,r2,#28
        0x20001a5e:    0f1b        ..      LSRS     r3,r3,#28
        0x20001a60:    d101        ..      BNE      0x20001a66 ; __decompress + 18
        0x20001a62:    7803        .x      LDRB     r3,[r0,#0]
        0x20001a64:    1c40        @.      ADDS     r0,r0,#1
        0x20001a66:    0912        ..      LSRS     r2,r2,#4
        0x20001a68:    d106        ..      BNE      0x20001a78 ; __decompress + 36
        0x20001a6a:    7802        .x      LDRB     r2,[r0,#0]
        0x20001a6c:    1c40        @.      ADDS     r0,r0,#1
        0x20001a6e:    e003        ..      B        0x20001a78 ; __decompress + 36
        0x20001a70:    7805        .x      LDRB     r5,[r0,#0]
        0x20001a72:    1c40        @.      ADDS     r0,r0,#1
        0x20001a74:    700d        .p      STRB     r5,[r1,#0]
        0x20001a76:    1c49        I.      ADDS     r1,r1,#1
        0x20001a78:    1e5b        [.      SUBS     r3,r3,#1
        0x20001a7a:    d1f9        ..      BNE      0x20001a70 ; __decompress + 28
        0x20001a7c:    e001        ..      B        0x20001a82 ; __decompress + 46
        0x20001a7e:    700b        .p      STRB     r3,[r1,#0]
        0x20001a80:    1c49        I.      ADDS     r1,r1,#1
        0x20001a82:    1e52        R.      SUBS     r2,r2,#1
        0x20001a84:    d1fb        ..      BNE      0x20001a7e ; __decompress + 42
        0x20001a86:    42a1        .B      CMP      r1,r4
        0x20001a88:    d3e6        ..      BCC      0x20001a58 ; __decompress + 4
        0x20001a8a:    2000        .       MOVS     r0,#0
        0x20001a8c:    bd30        0.      POP      {r4,r5,pc}
    AON_WDT_Handler
        0x20001a8e:    4770        pG      BX       lr
    AUX_ADC_Handler
        0x20001a90:    b580        ..      PUSH     {r7,lr}
        0x20001a92:    f000f893    ....    BL       adc_aux_isr ; 0x20001bbc
        0x20001a96:    bd80        ..      POP      {r7,pc}
    DMA_Handler
        0x20001a98:    4770        pG      BX       lr
    DUALTIMER_Handler
        0x20001a9a:    b580        ..      PUSH     {r7,lr}
        0x20001a9c:    f000ff06    ....    BL       dualtimer_hdl_proc ; 0x200028ac
        0x20001aa0:    bd80        ..      POP      {r7,pc}
    GPIO0_Handler
        0x20001aa2:    b580        ..      PUSH     {r7,lr}
        0x20001aa4:    2000        .       MOVS     r0,#0
        0x20001aa6:    f001fa3b    ..;.    BL       gpio_irq_hdl ; 0x20002f20
        0x20001aaa:    bd80        ..      POP      {r7,pc}
    GPIO1_Handler
        0x20001aac:    b580        ..      PUSH     {r7,lr}
        0x20001aae:    2001        .       MOVS     r0,#1
        0x20001ab0:    f001fa36    ..6.    BL       gpio_irq_hdl ; 0x20002f20
        0x20001ab4:    bd80        ..      POP      {r7,pc}
    GPIO2_Handler
        0x20001ab6:    b580        ..      PUSH     {r7,lr}
        0x20001ab8:    2002        .       MOVS     r0,#2
        0x20001aba:    f001fa31    ..1.    BL       gpio_irq_hdl ; 0x20002f20
        0x20001abe:    bd80        ..      POP      {r7,pc}
    GPIO3_Handler
        0x20001ac0:    b580        ..      PUSH     {r7,lr}
        0x20001ac2:    2003        .       MOVS     r0,#3
        0x20001ac4:    f001fa2c    ..,.    BL       gpio_irq_hdl ; 0x20002f20
        0x20001ac8:    bd80        ..      POP      {r7,pc}
    GPIO4_Handler
        0x20001aca:    b580        ..      PUSH     {r7,lr}
        0x20001acc:    2004        .       MOVS     r0,#4
        0x20001ace:    f001fa27    ..'.    BL       gpio_irq_hdl ; 0x20002f20
        0x20001ad2:    bd80        ..      POP      {r7,pc}
    GPIO5_Handler
        0x20001ad4:    b580        ..      PUSH     {r7,lr}
        0x20001ad6:    2005        .       MOVS     r0,#5
        0x20001ad8:    f001fa22    ..".    BL       gpio_irq_hdl ; 0x20002f20
        0x20001adc:    bd80        ..      POP      {r7,pc}
    GPIO6_Handler
        0x20001ade:    b580        ..      PUSH     {r7,lr}
        0x20001ae0:    2006        .       MOVS     r0,#6
        0x20001ae2:    f001fa1d    ....    BL       gpio_irq_hdl ; 0x20002f20
        0x20001ae6:    bd80        ..      POP      {r7,pc}
    GPIO_Handler
        0x20001ae8:    b580        ..      PUSH     {r7,lr}
        0x20001aea:    f001fa21    ..!.    BL       gpio_isr ; 0x20002f30
        0x20001aee:    bd80        ..      POP      {r7,pc}
    I2C_Handler
        0x20001af0:    4770        pG      BX       lr
    KEY_Handler
        0x20001af2:    b580        ..      PUSH     {r7,lr}
        0x20001af4:    f002f912    ....    BL       key_isr ; 0x20003d1c
        0x20001af8:    bd80        ..      POP      {r7,pc}
    LOW_BAT_Handler
        0x20001afa:    b580        ..      PUSH     {r7,lr}
        0x20001afc:    f003fcc4    ....    BL       $Ven$TT$L$$lbd_isr ; 0x20005488
        0x20001b00:    bd80        ..      POP      {r7,pc}
    NMI_Handler
        0x20001b02:    4770        pG      BX       lr
    PendSV_Handler
        0x20001b04:    4770        pG      BX       lr
    RADAR_Handler
        0x20001b06:    b580        ..      PUSH     {r7,lr}
        0x20001b08:    f002ff50    ..P.    BL       radar_isr ; 0x200049ac
        0x20001b0c:    bd80        ..      POP      {r7,pc}
    SPI0_Handler
        0x20001b0e:    4770        pG      BX       lr
    SPI1_Handler
        0x20001b10:    4770        pG      BX       lr
    SVC_Handler
        0x20001b12:    4770        pG      BX       lr
    TIMER0_Handler
        0x20001b14:    b580        ..      PUSH     {r7,lr}
        0x20001b16:    2000        .       MOVS     r0,#0
        0x20001b18:    f003fb0a    ....    BL       timer_isr ; 0x20005130
        0x20001b1c:    bd80        ..      POP      {r7,pc}
    TIMER1_Handler
        0x20001b1e:    b580        ..      PUSH     {r7,lr}
        0x20001b20:    2001        .       MOVS     r0,#1
        0x20001b22:    f003fb05    ....    BL       timer_isr ; 0x20005130
        0x20001b26:    bd80        ..      POP      {r7,pc}
    TIMER2_Handler
        0x20001b28:    b580        ..      PUSH     {r7,lr}
        0x20001b2a:    2002        .       MOVS     r0,#2
        0x20001b2c:    f003fb00    ....    BL       timer_isr ; 0x20005130
        0x20001b30:    bd80        ..      POP      {r7,pc}
    TIMER3_Handler
        0x20001b32:    b580        ..      PUSH     {r7,lr}
        0x20001b34:    2003        .       MOVS     r0,#3
        0x20001b36:    f003fafb    ....    BL       timer_isr ; 0x20005130
        0x20001b3a:    bd80        ..      POP      {r7,pc}
    UART0_Handler
        0x20001b3c:    b580        ..      PUSH     {r7,lr}
        0x20001b3e:    2000        .       MOVS     r0,#0
        0x20001b40:    f003fb5c    ..\.    BL       uart_isr ; 0x200051fc
        0x20001b44:    bd80        ..      POP      {r7,pc}
    UART1_Handler
        0x20001b46:    b580        ..      PUSH     {r7,lr}
        0x20001b48:    2001        .       MOVS     r0,#1
        0x20001b4a:    f003fb57    ..W.    BL       uart_isr ; 0x200051fc
        0x20001b4e:    bd80        ..      POP      {r7,pc}
    UART2_Handler
        0x20001b50:    b580        ..      PUSH     {r7,lr}
        0x20001b52:    2002        .       MOVS     r0,#2
        0x20001b54:    f003fb52    ..R.    BL       uart_isr ; 0x200051fc
        0x20001b58:    bd80        ..      POP      {r7,pc}
        0x20001b5a:    0000        ..      MOVS     r0,r0
    __assert_func
        0x20001b5c:    b082        ..      SUB      sp,sp,#8
        0x20001b5e:    460b        .F      MOV      r3,r1
        0x20001b60:    4604        .F      MOV      r4,r0
        0x20001b62:    9200        ..      STR      r2,[sp,#0]
        0x20001b64:    a002        ..      ADR      r0,{pc}+0xc ; 0x20001b70
        0x20001b66:    a109        ..      ADR      r1,{pc}+0x26 ; 0x20001b8c
        0x20001b68:    4622        "F      MOV      r2,r4
        0x20001b6a:    f7fffcc7    ....    BL       __2printf ; 0x200014fc
        0x20001b6e:    e7fe        ..      B        0x20001b6e ; __assert_func + 18
    $d
        0x20001b70:    3a73255b    [%s:    DCD    980624731
        0x20001b74:    5b5d6425    %d][    DCD    1532847141
        0x20001b78:    205d7325    %s]     DCD    542995237
        0x20001b7c:    65737361    asse    DCD    1702064993
        0x20001b80:    40207472    rt @    DCD    1075868786
        0x20001b84:    0d732520     %s.    DCD    225649952
        0x20001b88:    0000000a    ....    DCD    10
        0x20001b8c:    2e2f2e2e    ../.    DCD    774843950
        0x20001b90:    2e2e2f2e    ./..    DCD    774778670
        0x20001b94:    2f2e2e2f    /../    DCD    791555631
        0x20001b98:    702f2e2e    ../p    DCD    1882140206
        0x20001b9c:    6674616c    latf    DCD    1718903148
        0x20001ba0:    2f6d726f    orm/    DCD    795701871
        0x20001ba4:    2f6c6168    hal/    DCD    795631976
        0x20001ba8:    2f637273    src/    DCD    795046515
        0x20001bac:    5f6c6168    hal_    DCD    1600938344
        0x20001bb0:    2e616d64    dma.    DCD    778136932
        0x20001bb4:    00000063    c...    DCD    99
    $t
    _sys_exit
        0x20001bb8:    e7fe        ..      B        _sys_exit ; 0x20001bb8
        0x20001bba:    0000        ..      MOVS     r0,r0
    $t.14
    adc_aux_isr
        0x20001bbc:    b580        ..      PUSH     {r7,lr}
        0x20001bbe:    4807        .H      LDR      r0,[pc,#28] ; [0x20001bdc] = 0x40103834
        0x20001bc0:    7841        Ax      LDRB     r1,[r0,#1]
        0x20001bc2:    06c9        ..      LSLS     r1,r1,#27
        0x20001bc4:    d509        ..      BPL      0x20001bda ; adc_aux_isr + 30
        0x20001bc6:    7842        Bx      LDRB     r2,[r0,#1]
        0x20001bc8:    4905        .I      LDR      r1,[pc,#20] ; [0x20001be0] = 0x20005c54
        0x20001bca:    6809        .h      LDR      r1,[r1,#0]
        0x20001bcc:    7800        .x      LDRB     r0,[r0,#0]
        0x20001bce:    2900        .)      CMP      r1,#0
        0x20001bd0:    d003        ..      BEQ      0x20001bda ; adc_aux_isr + 30
        0x20001bd2:    0712        ..      LSLS     r2,r2,#28
        0x20001bd4:    0d12        ..      LSRS     r2,r2,#20
        0x20001bd6:    1810        ..      ADDS     r0,r2,r0
        0x20001bd8:    4788        .G      BLX      r1
        0x20001bda:    bd80        ..      POP      {r7,pc}
    $d.15
    __arm_cp.7_0
        0x20001bdc:    40103834    48.@    DCD    1074804788
    __arm_cp.7_1
        0x20001be0:    20005c54    T\.     DCD    536894548
    $t.2
    adc_rdat_end_isr
        0x20001be4:    4803        .H      LDR      r0,[pc,#12] ; [0x20001bf4] = 0x20005be0
        0x20001be6:    2102        .!      MOVS     r1,#2
        0x20001be8:    8001        ..      STRH     r1,[r0,#0]
        0x20001bea:    4770        pG      BX       lr
    adc_rdat_half_isr
        0x20001bec:    4801        .H      LDR      r0,[pc,#4] ; [0x20001bf4] = 0x20005be0
        0x20001bee:    2101        .!      MOVS     r1,#1
        0x20001bf0:    8001        ..      STRH     r1,[r0,#0]
        0x20001bf2:    4770        pG      BX       lr
    $d.5
    __arm_cp.2_0
        0x20001bf4:    20005be0    .[.     DCD    536894432
    $t
    appUartInit
        0x20001bf8:    b580        ..      PUSH     {r7,lr}
        0x20001bfa:    2000        .       MOVS     r0,#0
        0x20001bfc:    4904        .I      LDR      r1,[pc,#16] ; [0x20001c10] = 0x20005890
        0x20001bfe:    f001ffb7    ....    BL       hal_uart_init ; 0x20003b70
        0x20001c02:    f002f8eb    ....    BL       output_dma_config ; 0x20003ddc
        0x20001c06:    4803        .H      LDR      r0,[pc,#12] ; [0x20001c14] = 0x200059cc
        0x20001c08:    f003fbc8    ....    BL       write_data_frame_header ; 0x2000539c
        0x20001c0c:    bd80        ..      POP      {r7,pc}
        0x20001c0e:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.5_0
        0x20001c10:    20005890    .X.     DCD    536893584
    __arm_cp.5_1
        0x20001c14:    200059cc    .Y.     DCD    536893900
    $t.8
    cfar_abs_threshold_cfg
        0x20001c18:    4901        .I      LDR      r1,[pc,#4] ; [0x20001c20] = 0x40010028
        0x20001c1a:    6008        .`      STR      r0,[r1,#0]
        0x20001c1c:    4770        pG      BX       lr
        0x20001c1e:    46c0        .F      MOV      r8,r8
    $d.9
    __arm_cp.4_0
        0x20001c20:    40010028    (..@    DCD    1073807400
    $t.10
    cfar_det_bmap_addr_cfg
        0x20001c24:    b510        ..      PUSH     {r4,lr}
        0x20001c26:    2303        .#      MOVS     r3,#3
        0x20001c28:    079c        ..      LSLS     r4,r3,#30
        0x20001c2a:    0380        ..      LSLS     r0,r0,#14
        0x20001c2c:    1900        ..      ADDS     r0,r0,r4
        0x20001c2e:    4c07        .L      LDR      r4,[pc,#28] ; [0x20001c4c] = 0xffff0000
        0x20001c30:    4004        .@      ANDS     r4,r4,r0
        0x20001c32:    0418        ..      LSLS     r0,r3,#16
        0x20001c34:    1809        ..      ADDS     r1,r1,r0
        0x20001c36:    0889        ..      LSRS     r1,r1,#2
        0x20001c38:    b289        ..      UXTH     r1,r1
        0x20001c3a:    1909        ..      ADDS     r1,r1,r4
        0x20001c3c:    4b04        .K      LDR      r3,[pc,#16] ; [0x20001c50] = 0x4001002c
        0x20001c3e:    6019        .`      STR      r1,[r3,#0]
        0x20001c40:    1810        ..      ADDS     r0,r2,r0
        0x20001c42:    0880        ..      LSRS     r0,r0,#2
        0x20001c44:    b280        ..      UXTH     r0,r0
        0x20001c46:    6058        X`      STR      r0,[r3,#4]
        0x20001c48:    bd10        ..      POP      {r4,pc}
        0x20001c4a:    46c0        .F      MOV      r8,r8
    $d.11
    __arm_cp.5_0
        0x20001c4c:    ffff0000    ....    DCD    4294901760
    __arm_cp.5_1
        0x20001c50:    4001002c    ,..@    DCD    1073807404
    $t.0
    cfar_enable
        0x20001c54:    492f        /I      LDR      r1,[pc,#188] ; [0x20001d14] = 0x40010020
        0x20001c56:    680a        .h      LDR      r2,[r1,#0]
        0x20001c58:    2301        .#      MOVS     r3,#1
        0x20001c5a:    439a        .C      BICS     r2,r2,r3
        0x20001c5c:    1810        ..      ADDS     r0,r2,r0
        0x20001c5e:    6008        .`      STR      r0,[r1,#0]
        0x20001c60:    4770        pG      BX       lr
        0x20001c62:    46c0        .F      MOV      r8,r8
    cfar_irq_callback_set
        0x20001c64:    4910        .I      LDR      r1,[pc,#64] ; [0x20001ca8] = 0x20005bb8
        0x20001c66:    6008        .`      STR      r0,[r1,#0]
        0x20001c68:    4770        pG      BX       lr
        0x20001c6a:    46c0        .F      MOV      r8,r8
    cfar_irq_enable
        0x20001c6c:    1e41        A.      SUBS     r1,r0,#1
        0x20001c6e:    4188        .A      SBCS     r0,r0,r1
        0x20001c70:    0140        @.      LSLS     r0,r0,#5
        0x20001c72:    490c        .I      LDR      r1,[pc,#48] ; [0x20001ca4] = 0x40010034
        0x20001c74:    680a        .h      LDR      r2,[r1,#0]
        0x20001c76:    2320         #      MOVS     r3,#0x20
        0x20001c78:    439a        .C      BICS     r2,r2,r3
        0x20001c7a:    4302        .C      ORRS     r2,r2,r0
        0x20001c7c:    600a        .`      STR      r2,[r1,#0]
        0x20001c7e:    2001        .       MOVS     r0,#1
        0x20001c80:    0380        ..      LSLS     r0,r0,#14
        0x20001c82:    4901        .I      LDR      r1,[pc,#4] ; [0x20001c88] = 0xe000e100
        0x20001c84:    6008        .`      STR      r0,[r1,#0]
        0x20001c86:    4770        pG      BX       lr
    $d.3
    __arm_cp.1_1
        0x20001c88:    e000e100    ....    DCD    3758153984
    $t.14
    cfar_isr
        0x20001c8c:    b580        ..      PUSH     {r7,lr}
        0x20001c8e:    2001        .       MOVS     r0,#1
        0x20001c90:    0340        @.      LSLS     r0,r0,#13
        0x20001c92:    4904        .I      LDR      r1,[pc,#16] ; [0x20001ca4] = 0x40010034
        0x20001c94:    680a        .h      LDR      r2,[r1,#0]
        0x20001c96:    4302        .C      ORRS     r2,r2,r0
        0x20001c98:    600a        .`      STR      r2,[r1,#0]
        0x20001c9a:    4803        .H      LDR      r0,[pc,#12] ; [0x20001ca8] = 0x20005bb8
        0x20001c9c:    6800        .h      LDR      r0,[r0,#0]
        0x20001c9e:    4780        .G      BLX      r0
        0x20001ca0:    bd80        ..      POP      {r7,pc}
        0x20001ca2:    46c0        .F      MOV      r8,r8
    $d.15
    __arm_cp.7_0
        0x20001ca4:    40010034    4..@    DCD    1073807412
    __arm_cp.7_1
        0x20001ca8:    20005bb8    .[.     DCD    536894392
    $t.6
    cfar_range_dim_cfg
        0x20001cac:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x20001cae:    2207        ."      MOVS     r2,#7
        0x20001cb0:    4002        .@      ANDS     r2,r2,r0
        0x20001cb2:    21ff        .!      MOVS     r1,#0xff
        0x20001cb4:    01cb        ..      LSLS     r3,r1,#7
        0x20001cb6:    0a44        D.      LSRS     r4,r0,#9
        0x20001cb8:    401c        .@      ANDS     r4,r4,r3
        0x20001cba:    18a2        ..      ADDS     r2,r4,r2
        0x20001cbc:    0943        C.      LSRS     r3,r0,#5
        0x20001cbe:    2478        x$      MOVS     r4,#0x78
        0x20001cc0:    4023        #@      ANDS     r3,r3,r4
        0x20001cc2:    3378        x3      ADDS     r3,r3,#0x78
        0x20001cc4:    4023        #@      ANDS     r3,r3,r4
        0x20001cc6:    18d2        ..      ADDS     r2,r2,r3
        0x20001cc8:    4b12        .K      LDR      r3,[pc,#72] ; [0x20001d14] = 0x40010020
        0x20001cca:    685c        \h      LDR      r4,[r3,#4]
        0x20001ccc:    4d05        .M      LDR      r5,[pc,#20] ; [0x20001ce4] = 0xffff8000
        0x20001cce:    4025        %@      ANDS     r5,r5,r4
        0x20001cd0:    1952        R.      ADDS     r2,r2,r5
        0x20001cd2:    605a        Z`      STR      r2,[r3,#4]
        0x20001cd4:    0409        ..      LSLS     r1,r1,#16
        0x20001cd6:    681a        .h      LDR      r2,[r3,#0]
        0x20001cd8:    438a        .C      BICS     r2,r2,r1
        0x20001cda:    0e00        ..      LSRS     r0,r0,#24
        0x20001cdc:    0400        ..      LSLS     r0,r0,#16
        0x20001cde:    1810        ..      ADDS     r0,r2,r0
        0x20001ce0:    6018        .`      STR      r0,[r3,#0]
        0x20001ce2:    bdb0        ..      POP      {r4,r5,r7,pc}
    $d.7
    __arm_cp.3_1
        0x20001ce4:    ffff8000    ....    DCD    4294934528
    $t.4
    cfar_vel_dim_cfg
        0x20001ce8:    0981        ..      LSRS     r1,r0,#6
        0x20001cea:    220c        ."      MOVS     r2,#0xc
        0x20001cec:    400a        .@      ANDS     r2,r2,r1
        0x20001cee:    07c1        ..      LSLS     r1,r0,#31
        0x20001cf0:    0f89        ..      LSRS     r1,r1,#30
        0x20001cf2:    1889        ..      ADDS     r1,r1,r2
        0x20001cf4:    0e02        ..      LSRS     r2,r0,#24
        0x20001cf6:    0212        ..      LSLS     r2,r2,#8
        0x20001cf8:    1889        ..      ADDS     r1,r1,r2
        0x20001cfa:    0b00        ..      LSRS     r0,r0,#12
        0x20001cfc:    22f0        ."      MOVS     r2,#0xf0
        0x20001cfe:    4002        .@      ANDS     r2,r2,r0
        0x20001d00:    32f0        .2      ADDS     r2,r2,#0xf0
        0x20001d02:    b2d0        ..      UXTB     r0,r2
        0x20001d04:    1808        ..      ADDS     r0,r1,r0
        0x20001d06:    4903        .I      LDR      r1,[pc,#12] ; [0x20001d14] = 0x40010020
        0x20001d08:    680a        .h      LDR      r2,[r1,#0]
        0x20001d0a:    4b03        .K      LDR      r3,[pc,#12] ; [0x20001d18] = 0xffff0001
        0x20001d0c:    4013        .@      ANDS     r3,r3,r2
        0x20001d0e:    18c0        ..      ADDS     r0,r0,r3
        0x20001d10:    6008        .`      STR      r0,[r1,#0]
        0x20001d12:    4770        pG      BX       lr
    $d.5
    __arm_cp.2_0
        0x20001d14:    40010020     ..@    DCD    1073807392
    __arm_cp.2_1
        0x20001d18:    ffff0001    ....    DCD    4294901761
    $t
    clk_mcu_get
        0x20001d1c:    48bb        .H      LDR      r0,[pc,#748] ; [0x2000200c] = 0x20005c6c
        0x20001d1e:    6800        .h      LDR      r0,[r0,#0]
        0x20001d20:    4770        pG      BX       lr
        0x20001d22:    46c0        .F      MOV      r8,r8
    clk_mcu_set
        0x20001d24:    b5f0        ..      PUSH     {r4-r7,lr}
        0x20001d26:    b081        ..      SUB      sp,sp,#4
        0x20001d28:    2802        .(      CMP      r0,#2
        0x20001d2a:    d063        c.      BEQ      0x20001df4 ; clk_mcu_set + 208
        0x20001d2c:    2801        .(      CMP      r0,#1
        0x20001d2e:    d011        ..      BEQ      0x20001d54 ; clk_mcu_set + 48
        0x20001d30:    2800        .(      CMP      r0,#0
        0x20001d32:    d000        ..      BEQ      0x20001d36 ; clk_mcu_set + 18
        0x20001d34:    e0cf        ..      B        0x20001ed6 ; clk_mcu_set + 434
        0x20001d36:    2001        .       MOVS     r0,#1
        0x20001d38:    0701        ..      LSLS     r1,r0,#28
        0x20001d3a:    4a68        hJ      LDR      r2,[pc,#416] ; [0x20001edc] = 0x40105008
        0x20001d3c:    6813        .h      LDR      r3,[r2,#0]
        0x20001d3e:    438b        .C      BICS     r3,r3,r1
        0x20001d40:    6013        .`      STR      r3,[r2,#0]
        0x20001d42:    0740        @.      LSLS     r0,r0,#29
        0x20001d44:    6811        .h      LDR      r1,[r2,#0]
        0x20001d46:    4381        .C      BICS     r1,r1,r0
        0x20001d48:    6011        .`      STR      r1,[r2,#0]
        0x20001d4a:    207d        }       MOVS     r0,#0x7d
        0x20001d4c:    0200        ..      LSLS     r0,r0,#8
        0x20001d4e:    49af        .I      LDR      r1,[pc,#700] ; [0x2000200c] = 0x20005c6c
        0x20001d50:    6008        .`      STR      r0,[r1,#0]
        0x20001d52:    e0c0        ..      B        0x20001ed6 ; clk_mcu_set + 434
        0x20001d54:    4d61        aM      LDR      r5,[pc,#388] ; [0x20001edc] = 0x40105008
        0x20001d56:    6828        (h      LDR      r0,[r5,#0]
        0x20001d58:    2204        ."      MOVS     r2,#4
        0x20001d5a:    4310        .C      ORRS     r0,r0,r2
        0x20001d5c:    6028        (`      STR      r0,[r5,#0]
        0x20001d5e:    6868        hh      LDR      r0,[r5,#4]
        0x20001d60:    4310        .C      ORRS     r0,r0,r2
        0x20001d62:    6068        h`      STR      r0,[r5,#4]
        0x20001d64:    68a8        .h      LDR      r0,[r5,#8]
        0x20001d66:    4310        .C      ORRS     r0,r0,r2
        0x20001d68:    60a8        .`      STR      r0,[r5,#8]
        0x20001d6a:    4c98        .L      LDR      r4,[pc,#608] ; [0x20001fcc] = 0x1e84800
        0x20001d6c:    4620         F      MOV      r0,r4
        0x20001d6e:    f7fffcff    ....    BL       __aeabi_uidiv ; 0x20001770
        0x20001d72:    0401        ..      LSLS     r1,r0,#16
        0x20001d74:    0c49        I.      LSRS     r1,r1,#17
        0x20001d76:    682a        *h      LDR      r2,[r5,#0]
        0x20001d78:    d100        ..      BNE      0x20001d7c ; clk_mcu_set + 88
        0x20001d7a:    e089        ..      B        0x20001e90 ; clk_mcu_set + 364
        0x20001d7c:    b281        ..      UXTH     r1,r0
        0x20001d7e:    4b92        .K      LDR      r3,[pc,#584] ; [0x20001fc8] = 0xfffe
        0x20001d80:    1c5b        [.      ADDS     r3,r3,#1
        0x20001d82:    4299        .B      CMP      r1,r3
        0x20001d84:    d100        ..      BNE      0x20001d88 ; clk_mcu_set + 100
        0x20001d86:    e083        ..      B        0x20001e90 ; clk_mcu_set + 364
        0x20001d88:    4b91        .K      LDR      r3,[pc,#580] ; [0x20001fd0] = 0xffffc00f
        0x20001d8a:    401a        .@      ANDS     r2,r2,r3
        0x20001d8c:    0580        ..      LSLS     r0,r0,#22
        0x20001d8e:    0c87        ..      LSRS     r7,r0,#18
        0x20001d90:    19d0        ..      ADDS     r0,r2,r7
        0x20001d92:    6028        (`      STR      r0,[r5,#0]
        0x20001d94:    6828        (h      LDR      r0,[r5,#0]
        0x20001d96:    2602        .&      MOVS     r6,#2
        0x20001d98:    4330        0C      ORRS     r0,r0,r6
        0x20001d9a:    6028        (`      STR      r0,[r5,#0]
        0x20001d9c:    43f2        .C      MVNS     r2,r6
        0x20001d9e:    9200        ..      STR      r2,[sp,#0]
        0x20001da0:    6828        (h      LDR      r0,[r5,#0]
        0x20001da2:    4010        .@      ANDS     r0,r0,r2
        0x20001da4:    6028        (`      STR      r0,[r5,#0]
        0x20001da6:    2201        ."      MOVS     r2,#1
        0x20001da8:    4620         F      MOV      r0,r4
        0x20001daa:    43d4        .C      MVNS     r4,r2
        0x20001dac:    682a        *h      LDR      r2,[r5,#0]
        0x20001dae:    4022        "@      ANDS     r2,r2,r4
        0x20001db0:    602a        *`      STR      r2,[r5,#0]
        0x20001db2:    f7fffcdd    ....    BL       __aeabi_uidiv ; 0x20001770
        0x20001db6:    4995        .I      LDR      r1,[pc,#596] ; [0x2000200c] = 0x20005c6c
        0x20001db8:    6008        .`      STR      r0,[r1,#0]
        0x20001dba:    6868        hh      LDR      r0,[r5,#4]
        0x20001dbc:    4984        .I      LDR      r1,[pc,#528] ; [0x20001fd0] = 0xffffc00f
        0x20001dbe:    4008        .@      ANDS     r0,r0,r1
        0x20001dc0:    19c0        ..      ADDS     r0,r0,r7
        0x20001dc2:    6068        h`      STR      r0,[r5,#4]
        0x20001dc4:    6868        hh      LDR      r0,[r5,#4]
        0x20001dc6:    4330        0C      ORRS     r0,r0,r6
        0x20001dc8:    6068        h`      STR      r0,[r5,#4]
        0x20001dca:    6868        hh      LDR      r0,[r5,#4]
        0x20001dcc:    9a00        ..      LDR      r2,[sp,#0]
        0x20001dce:    4010        .@      ANDS     r0,r0,r2
        0x20001dd0:    6068        h`      STR      r0,[r5,#4]
        0x20001dd2:    6868        hh      LDR      r0,[r5,#4]
        0x20001dd4:    4020         @      ANDS     r0,r0,r4
        0x20001dd6:    6068        h`      STR      r0,[r5,#4]
        0x20001dd8:    68a8        .h      LDR      r0,[r5,#8]
        0x20001dda:    4008        .@      ANDS     r0,r0,r1
        0x20001ddc:    19c0        ..      ADDS     r0,r0,r7
        0x20001dde:    60a8        .`      STR      r0,[r5,#8]
        0x20001de0:    68a8        .h      LDR      r0,[r5,#8]
        0x20001de2:    4330        0C      ORRS     r0,r0,r6
        0x20001de4:    60a8        .`      STR      r0,[r5,#8]
        0x20001de6:    68a8        .h      LDR      r0,[r5,#8]
        0x20001de8:    4010        .@      ANDS     r0,r0,r2
        0x20001dea:    60a8        .`      STR      r0,[r5,#8]
        0x20001dec:    68a8        .h      LDR      r0,[r5,#8]
        0x20001dee:    4020         @      ANDS     r0,r0,r4
        0x20001df0:    60a8        .`      STR      r0,[r5,#8]
        0x20001df2:    e058        X.      B        0x20001ea6 ; clk_mcu_set + 386
        0x20001df4:    2601        .&      MOVS     r6,#1
        0x20001df6:    04b0        ..      LSLS     r0,r6,#18
        0x20001df8:    4d38        8M      LDR      r5,[pc,#224] ; [0x20001edc] = 0x40105008
        0x20001dfa:    682a        *h      LDR      r2,[r5,#0]
        0x20001dfc:    4302        .C      ORRS     r2,r2,r0
        0x20001dfe:    602a        *`      STR      r2,[r5,#0]
        0x20001e00:    686a        jh      LDR      r2,[r5,#4]
        0x20001e02:    4302        .C      ORRS     r2,r2,r0
        0x20001e04:    606a        j`      STR      r2,[r5,#4]
        0x20001e06:    68aa        .h      LDR      r2,[r5,#8]
        0x20001e08:    4302        .C      ORRS     r2,r2,r0
        0x20001e0a:    60aa        .`      STR      r2,[r5,#8]
        0x20001e0c:    4f6d        mO      LDR      r7,[pc,#436] ; [0x20001fc4] = 0x18cba800
        0x20001e0e:    4638        8F      MOV      r0,r7
        0x20001e10:    f7fffcae    ....    BL       __aeabi_uidiv ; 0x20001770
        0x20001e14:    0401        ..      LSLS     r1,r0,#16
        0x20001e16:    0c49        I.      LSRS     r1,r1,#17
        0x20001e18:    4b6b        kK      LDR      r3,[pc,#428] ; [0x20001fc8] = 0xfffe
        0x20001e1a:    682a        *h      LDR      r2,[r5,#0]
        0x20001e1c:    d04c        L.      BEQ      0x20001eb8 ; clk_mcu_set + 404
        0x20001e1e:    b281        ..      UXTH     r1,r0
        0x20001e20:    1c5c        \.      ADDS     r4,r3,#1
        0x20001e22:    42a1        .B      CMP      r1,r4
        0x20001e24:    d048        H.      BEQ      0x20001eb8 ; clk_mcu_set + 404
        0x20001e26:    4b2e        .K      LDR      r3,[pc,#184] ; [0x20001ee0] = 0xf00fffff
        0x20001e28:    401a        .@      ANDS     r2,r2,r3
        0x20001e2a:    0600        ..      LSLS     r0,r0,#24
        0x20001e2c:    0904        ..      LSRS     r4,r0,#4
        0x20001e2e:    1910        ..      ADDS     r0,r2,r4
        0x20001e30:    6028        (`      STR      r0,[r5,#0]
        0x20001e32:    4638        8F      MOV      r0,r7
        0x20001e34:    0477        w.      LSLS     r7,r6,#17
        0x20001e36:    682a        *h      LDR      r2,[r5,#0]
        0x20001e38:    433a        :C      ORRS     r2,r2,r7
        0x20001e3a:    602a        *`      STR      r2,[r5,#0]
        0x20001e3c:    682a        *h      LDR      r2,[r5,#0]
        0x20001e3e:    4b29        )K      LDR      r3,[pc,#164] ; [0x20001ee4] = 0xfffdffff
        0x20001e40:    401a        .@      ANDS     r2,r2,r3
        0x20001e42:    602a        *`      STR      r2,[r5,#0]
        0x20001e44:    682a        *h      LDR      r2,[r5,#0]
        0x20001e46:    4b28        (K      LDR      r3,[pc,#160] ; [0x20001ee8] = 0xfffeffff
        0x20001e48:    401a        .@      ANDS     r2,r2,r3
        0x20001e4a:    602a        *`      STR      r2,[r5,#0]
        0x20001e4c:    f7fffc90    ....    BL       __aeabi_uidiv ; 0x20001770
        0x20001e50:    496e        nI      LDR      r1,[pc,#440] ; [0x2000200c] = 0x20005c6c
        0x20001e52:    6008        .`      STR      r0,[r1,#0]
        0x20001e54:    6868        hh      LDR      r0,[r5,#4]
        0x20001e56:    4922        "I      LDR      r1,[pc,#136] ; [0x20001ee0] = 0xf00fffff
        0x20001e58:    4008        .@      ANDS     r0,r0,r1
        0x20001e5a:    1900        ..      ADDS     r0,r0,r4
        0x20001e5c:    6068        h`      STR      r0,[r5,#4]
        0x20001e5e:    6868        hh      LDR      r0,[r5,#4]
        0x20001e60:    4338        8C      ORRS     r0,r0,r7
        0x20001e62:    6068        h`      STR      r0,[r5,#4]
        0x20001e64:    6868        hh      LDR      r0,[r5,#4]
        0x20001e66:    4a1f        .J      LDR      r2,[pc,#124] ; [0x20001ee4] = 0xfffdffff
        0x20001e68:    4010        .@      ANDS     r0,r0,r2
        0x20001e6a:    6068        h`      STR      r0,[r5,#4]
        0x20001e6c:    6868        hh      LDR      r0,[r5,#4]
        0x20001e6e:    4b1e        .K      LDR      r3,[pc,#120] ; [0x20001ee8] = 0xfffeffff
        0x20001e70:    4018        .@      ANDS     r0,r0,r3
        0x20001e72:    6068        h`      STR      r0,[r5,#4]
        0x20001e74:    68a8        .h      LDR      r0,[r5,#8]
        0x20001e76:    4008        .@      ANDS     r0,r0,r1
        0x20001e78:    1900        ..      ADDS     r0,r0,r4
        0x20001e7a:    60a8        .`      STR      r0,[r5,#8]
        0x20001e7c:    68a8        .h      LDR      r0,[r5,#8]
        0x20001e7e:    4338        8C      ORRS     r0,r0,r7
        0x20001e80:    60a8        .`      STR      r0,[r5,#8]
        0x20001e82:    68a8        .h      LDR      r0,[r5,#8]
        0x20001e84:    4010        .@      ANDS     r0,r0,r2
        0x20001e86:    60a8        .`      STR      r0,[r5,#8]
        0x20001e88:    68a8        .h      LDR      r0,[r5,#8]
        0x20001e8a:    4018        .@      ANDS     r0,r0,r3
        0x20001e8c:    60a8        .`      STR      r0,[r5,#8]
        0x20001e8e:    e01e        ..      B        0x20001ece ; clk_mcu_set + 426
        0x20001e90:    2001        .       MOVS     r0,#1
        0x20001e92:    4302        .C      ORRS     r2,r2,r0
        0x20001e94:    602a        *`      STR      r2,[r5,#0]
        0x20001e96:    6869        ih      LDR      r1,[r5,#4]
        0x20001e98:    4301        .C      ORRS     r1,r1,r0
        0x20001e9a:    6069        i`      STR      r1,[r5,#4]
        0x20001e9c:    68a9        .h      LDR      r1,[r5,#8]
        0x20001e9e:    4301        .C      ORRS     r1,r1,r0
        0x20001ea0:    60a9        .`      STR      r1,[r5,#8]
        0x20001ea2:    485a        ZH      LDR      r0,[pc,#360] ; [0x2000200c] = 0x20005c6c
        0x20001ea4:    6004        .`      STR      r4,[r0,#0]
        0x20001ea6:    2001        .       MOVS     r0,#1
        0x20001ea8:    0701        ..      LSLS     r1,r0,#28
        0x20001eaa:    682a        *h      LDR      r2,[r5,#0]
        0x20001eac:    430a        .C      ORRS     r2,r2,r1
        0x20001eae:    602a        *`      STR      r2,[r5,#0]
        0x20001eb0:    0740        @.      LSLS     r0,r0,#29
        0x20001eb2:    6829        )h      LDR      r1,[r5,#0]
        0x20001eb4:    4381        .C      BICS     r1,r1,r0
        0x20001eb6:    e00d        ..      B        0x20001ed4 ; clk_mcu_set + 432
        0x20001eb8:    1c98        ..      ADDS     r0,r3,#2
        0x20001eba:    4302        .C      ORRS     r2,r2,r0
        0x20001ebc:    602a        *`      STR      r2,[r5,#0]
        0x20001ebe:    6869        ih      LDR      r1,[r5,#4]
        0x20001ec0:    4301        .C      ORRS     r1,r1,r0
        0x20001ec2:    6069        i`      STR      r1,[r5,#4]
        0x20001ec4:    68a9        .h      LDR      r1,[r5,#8]
        0x20001ec6:    4301        .C      ORRS     r1,r1,r0
        0x20001ec8:    60a9        .`      STR      r1,[r5,#8]
        0x20001eca:    4850        PH      LDR      r0,[pc,#320] ; [0x2000200c] = 0x20005c6c
        0x20001ecc:    6007        .`      STR      r7,[r0,#0]
        0x20001ece:    0770        p.      LSLS     r0,r6,#29
        0x20001ed0:    6829        )h      LDR      r1,[r5,#0]
        0x20001ed2:    4301        .C      ORRS     r1,r1,r0
        0x20001ed4:    6029        )`      STR      r1,[r5,#0]
        0x20001ed6:    b001        ..      ADD      sp,sp,#4
        0x20001ed8:    bdf0        ..      POP      {r4-r7,pc}
        0x20001eda:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.2_0
        0x20001edc:    40105008    .P.@    DCD    1074810888
    __arm_cp.2_3
        0x20001ee0:    f00fffff    ....    DCD    4027580415
    __arm_cp.2_4
        0x20001ee4:    fffdffff    ....    DCD    4294836223
    __arm_cp.2_5
        0x20001ee8:    fffeffff    ....    DCD    4294901759
    $t
    clk_sclk_set
        0x20001eec:    b570        p.      PUSH     {r4-r6,lr}
        0x20001eee:    2802        .(      CMP      r0,#2
        0x20001ef0:    d02c        ,.      BEQ      0x20001f4c ; clk_sclk_set + 96
        0x20001ef2:    2801        .(      CMP      r0,#1
        0x20001ef4:    d008        ..      BEQ      0x20001f08 ; clk_sclk_set + 28
        0x20001ef6:    2800        .(      CMP      r0,#0
        0x20001ef8:    d161        a.      BNE      0x20001fbe ; clk_sclk_set + 210
        0x20001efa:    2001        .       MOVS     r0,#1
        0x20001efc:    0701        ..      LSLS     r1,r0,#28
        0x20001efe:    4a30        0J      LDR      r2,[pc,#192] ; [0x20001fc0] = 0x4010500c
        0x20001f00:    1f12        ..      SUBS     r2,r2,#4
        0x20001f02:    6813        .h      LDR      r3,[r2,#0]
        0x20001f04:    438b        .C      BICS     r3,r3,r1
        0x20001f06:    e04d        M.      B        0x20001fa4 ; clk_sclk_set + 184
        0x20001f08:    4c2d        -L      LDR      r4,[pc,#180] ; [0x20001fc0] = 0x4010500c
        0x20001f0a:    6820         h      LDR      r0,[r4,#0]
        0x20001f0c:    2204        ."      MOVS     r2,#4
        0x20001f0e:    4302        .C      ORRS     r2,r2,r0
        0x20001f10:    6022        "`      STR      r2,[r4,#0]
        0x20001f12:    482e        .H      LDR      r0,[pc,#184] ; [0x20001fcc] = 0x1e84800
        0x20001f14:    f7fffc2c    ..,.    BL       __aeabi_uidiv ; 0x20001770
        0x20001f18:    0401        ..      LSLS     r1,r0,#16
        0x20001f1a:    0c49        I.      LSRS     r1,r1,#17
        0x20001f1c:    6821        !h      LDR      r1,[r4,#0]
        0x20001f1e:    d039        9.      BEQ      0x20001f94 ; clk_sclk_set + 168
        0x20001f20:    b282        ..      UXTH     r2,r0
        0x20001f22:    4b29        )K      LDR      r3,[pc,#164] ; [0x20001fc8] = 0xfffe
        0x20001f24:    1c5b        [.      ADDS     r3,r3,#1
        0x20001f26:    429a        .B      CMP      r2,r3
        0x20001f28:    d034        4.      BEQ      0x20001f94 ; clk_sclk_set + 168
        0x20001f2a:    4a29        )J      LDR      r2,[pc,#164] ; [0x20001fd0] = 0xffffc00f
        0x20001f2c:    4011        .@      ANDS     r1,r1,r2
        0x20001f2e:    0580        ..      LSLS     r0,r0,#22
        0x20001f30:    0c80        ..      LSRS     r0,r0,#18
        0x20001f32:    1808        ..      ADDS     r0,r1,r0
        0x20001f34:    6020         `      STR      r0,[r4,#0]
        0x20001f36:    6820         h      LDR      r0,[r4,#0]
        0x20001f38:    2102        .!      MOVS     r1,#2
        0x20001f3a:    4308        .C      ORRS     r0,r0,r1
        0x20001f3c:    6020         `      STR      r0,[r4,#0]
        0x20001f3e:    6820         h      LDR      r0,[r4,#0]
        0x20001f40:    4388        .C      BICS     r0,r0,r1
        0x20001f42:    6020         `      STR      r0,[r4,#0]
        0x20001f44:    6821        !h      LDR      r1,[r4,#0]
        0x20001f46:    2001        .       MOVS     r0,#1
        0x20001f48:    4381        .C      BICS     r1,r1,r0
        0x20001f4a:    e025        %.      B        0x20001f98 ; clk_sclk_set + 172
        0x20001f4c:    2501        .%      MOVS     r5,#1
        0x20001f4e:    04a8        ..      LSLS     r0,r5,#18
        0x20001f50:    4c1b        .L      LDR      r4,[pc,#108] ; [0x20001fc0] = 0x4010500c
        0x20001f52:    6822        "h      LDR      r2,[r4,#0]
        0x20001f54:    4302        .C      ORRS     r2,r2,r0
        0x20001f56:    6022        "`      STR      r2,[r4,#0]
        0x20001f58:    481a        .H      LDR      r0,[pc,#104] ; [0x20001fc4] = 0x18cba800
        0x20001f5a:    f7fffc09    ....    BL       __aeabi_uidiv ; 0x20001770
        0x20001f5e:    0401        ..      LSLS     r1,r0,#16
        0x20001f60:    0c49        I.      LSRS     r1,r1,#17
        0x20001f62:    4a19        .J      LDR      r2,[pc,#100] ; [0x20001fc8] = 0xfffe
        0x20001f64:    6821        !h      LDR      r1,[r4,#0]
        0x20001f66:    d023        #.      BEQ      0x20001fb0 ; clk_sclk_set + 196
        0x20001f68:    b283        ..      UXTH     r3,r0
        0x20001f6a:    1c56        V.      ADDS     r6,r2,#1
        0x20001f6c:    42b3        .B      CMP      r3,r6
        0x20001f6e:    d01f        ..      BEQ      0x20001fb0 ; clk_sclk_set + 196
        0x20001f70:    22ff        ."      MOVS     r2,#0xff
        0x20001f72:    0512        ..      LSLS     r2,r2,#20
        0x20001f74:    4391        .C      BICS     r1,r1,r2
        0x20001f76:    0600        ..      LSLS     r0,r0,#24
        0x20001f78:    0900        ..      LSRS     r0,r0,#4
        0x20001f7a:    1808        ..      ADDS     r0,r1,r0
        0x20001f7c:    6020         `      STR      r0,[r4,#0]
        0x20001f7e:    0468        h.      LSLS     r0,r5,#17
        0x20001f80:    6821        !h      LDR      r1,[r4,#0]
        0x20001f82:    4301        .C      ORRS     r1,r1,r0
        0x20001f84:    6021        !`      STR      r1,[r4,#0]
        0x20001f86:    6821        !h      LDR      r1,[r4,#0]
        0x20001f88:    4381        .C      BICS     r1,r1,r0
        0x20001f8a:    6021        !`      STR      r1,[r4,#0]
        0x20001f8c:    0428        (.      LSLS     r0,r5,#16
        0x20001f8e:    6821        !h      LDR      r1,[r4,#0]
        0x20001f90:    4381        .C      BICS     r1,r1,r0
        0x20001f92:    e00f        ..      B        0x20001fb4 ; clk_sclk_set + 200
        0x20001f94:    2001        .       MOVS     r0,#1
        0x20001f96:    4301        .C      ORRS     r1,r1,r0
        0x20001f98:    6021        !`      STR      r1,[r4,#0]
        0x20001f9a:    2001        .       MOVS     r0,#1
        0x20001f9c:    0701        ..      LSLS     r1,r0,#28
        0x20001f9e:    1f22        ".      SUBS     r2,r4,#4
        0x20001fa0:    6813        .h      LDR      r3,[r2,#0]
        0x20001fa2:    430b        .C      ORRS     r3,r3,r1
        0x20001fa4:    6013        .`      STR      r3,[r2,#0]
        0x20001fa6:    0740        @.      LSLS     r0,r0,#29
        0x20001fa8:    6811        .h      LDR      r1,[r2,#0]
        0x20001faa:    4381        .C      BICS     r1,r1,r0
        0x20001fac:    6011        .`      STR      r1,[r2,#0]
        0x20001fae:    bd70        p.      POP      {r4-r6,pc}
        0x20001fb0:    1c90        ..      ADDS     r0,r2,#2
        0x20001fb2:    4301        .C      ORRS     r1,r1,r0
        0x20001fb4:    6021        !`      STR      r1,[r4,#0]
        0x20001fb6:    0768        h.      LSLS     r0,r5,#29
        0x20001fb8:    6821        !h      LDR      r1,[r4,#0]
        0x20001fba:    4301        .C      ORRS     r1,r1,r0
        0x20001fbc:    6021        !`      STR      r1,[r4,#0]
        0x20001fbe:    bd70        p.      POP      {r4-r6,pc}
    $d
    __arm_cp.9_0
        0x20001fc0:    4010500c    .P.@    DCD    1074810892
    __arm_cp.9_1
        0x20001fc4:    18cba800    ....    DCD    416000000
    __arm_cp.9_2
        0x20001fc8:    0000fffe    ....    DCD    65534
    __arm_cp.9_3
        0x20001fcc:    01e84800    .H..    DCD    32000000
    __arm_cp.9_4
        0x20001fd0:    ffffc00f    ....    DCD    4294950927
    $t
    clockInit
        0x20001fd4:    b580        ..      PUSH     {r7,lr}
        0x20001fd6:    f003f853    ..S.    BL       sys_clk_disable_radar ; 0x20005080
        0x20001fda:    f003f871    ..q.    BL       sys_clk_enable_radar ; 0x200050c0
        0x20001fde:    f003f85b    ..[.    BL       sys_clk_enable_dma ; 0x20005098
        0x20001fe2:    2000        .       MOVS     r0,#0
        0x20001fe4:    f000ffba    ....    BL       hal_clk_init ; 0x20002f5c
        0x20001fe8:    bd80        ..      POP      {r7,pc}
        0x20001fea:    0000        ..      MOVS     r0,r0
    clock_init
        0x20001fec:    b580        ..      PUSH     {r7,lr}
        0x20001fee:    f000fcb1    ....    BL       efuse_read_xtal_freq ; 0x20002954
        0x20001ff2:    1e41        A.      SUBS     r1,r0,#1
        0x20001ff4:    4188        .A      SBCS     r0,r0,r1
        0x20001ff6:    4908        .I      LDR      r1,[pc,#32] ; [0x20002018] = 0x20005d25
        0x20001ff8:    7008        .p      STRB     r0,[r1,#0]
        0x20001ffa:    0080        ..      LSLS     r0,r0,#2
        0x20001ffc:    4902        .I      LDR      r1,[pc,#8] ; [0x20002008] = 0x200056a4
        0x20001ffe:    5808        .X      LDR      r0,[r1,r0]
        0x20002000:    4902        .I      LDR      r1,[pc,#8] ; [0x2000200c] = 0x20005c6c
        0x20002002:    6008        .`      STR      r0,[r1,#0]
        0x20002004:    bd80        ..      POP      {r7,pc}
        0x20002006:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.0_1
        0x20002008:    200056a4    .V.     DCD    536893092
    __arm_cp.0_2
        0x2000200c:    20005c6c    l\.     DCD    536894572
    $t
    clock_xtal_type_get
        0x20002010:    4801        .H      LDR      r0,[pc,#4] ; [0x20002018] = 0x20005d25
        0x20002012:    7800        .x      LDRB     r0,[r0,#0]
        0x20002014:    4770        pG      BX       lr
        0x20002016:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.4_0
        0x20002018:    20005d25    %].     DCD    536894757
    $t.6
    dc_cal
        0x2000201c:    b5f0        ..      PUSH     {r4-r7,lr}
        0x2000201e:    b08b        ..      SUB      sp,sp,#0x2c
        0x20002020:    2400        .$      MOVS     r4,#0
        0x20002022:    9409        ..      STR      r4,[sp,#0x24]
        0x20002024:    9408        ..      STR      r4,[sp,#0x20]
        0x20002026:    9407        ..      STR      r4,[sp,#0x1c]
        0x20002028:    9406        ..      STR      r4,[sp,#0x18]
        0x2000202a:    221f        ."      MOVS     r2,#0x1f
        0x2000202c:    2002        .       MOVS     r0,#2
        0x2000202e:    9000        ..      STR      r0,[sp,#0]
        0x20002030:    2107        .!      MOVS     r1,#7
        0x20002032:    4f65        eO      LDR      r7,[pc,#404] ; [0x200021c8] = 0x20005be0
        0x20002034:    4615        .F      MOV      r5,r2
        0x20002036:    4616        .F      MOV      r6,r2
        0x20002038:    9104        ..      STR      r1,[sp,#0x10]
        0x2000203a:    b2e8        ..      UXTB     r0,r5
        0x2000203c:    9205        ..      STR      r2,[sp,#0x14]
        0x2000203e:    b2d1        ..      UXTB     r1,r2
        0x20002040:    f001ffd0    ....    BL       radar_dcoc_set ; 0x20003fe4
        0x20002044:    489b        .H      LDR      r0,[pc,#620] ; [0x200022b4] = 0x20005be4
        0x20002046:    6800        .h      LDR      r0,[r0,#0]
        0x20002048:    f000f94c    ..L.    BL       delay_us ; 0x200022e4
        0x2000204c:    f002fd08    ....    BL       radar_rf_pwr_on ; 0x20004a60
        0x20002050:    4897        .H      LDR      r0,[pc,#604] ; [0x200022b0] = 0x20005d26
        0x20002052:    7800        .x      LDRB     r0,[r0,#0]
        0x20002054:    2801        .(      CMP      r0,#1
        0x20002056:    d001        ..      BEQ      0x2000205c ; dc_cal + 64
        0x20002058:    f002fde8    ....    BL       radar_rx_mxbuf_off ; 0x20004c2c
        0x2000205c:    4897        .H      LDR      r0,[pc,#604] ; [0x200022bc] = 0x20005d27
        0x2000205e:    7800        .x      LDRB     r0,[r0,#0]
        0x20002060:    2801        .(      CMP      r0,#1
        0x20002062:    d001        ..      BEQ      0x20002068 ; dc_cal + 76
        0x20002064:    f002fed6    ....    BL       radar_tx_pa_off ; 0x20004e14
        0x20002068:    f002f952    ..R.    BL       radar_frame_start ; 0x20004310
        0x2000206c:    8838        8.      LDRH     r0,[r7,#0]
        0x2000206e:    2800        .(      CMP      r0,#0
        0x20002070:    d101        ..      BNE      0x20002076 ; dc_cal + 90
        0x20002072:    bf00        ..      NOP      
        0x20002074:    e7fa        ..      B        0x2000206c ; dc_cal + 80
        0x20002076:    b2f0        ..      UXTB     r0,r6
        0x20002078:    0846        F.      LSRS     r6,r0,#1
        0x2000207a:    f002fceb    ....    BL       radar_rf_pwr_off ; 0x20004a54
        0x2000207e:    f7fff851    ..Q.    BL       critical_section_start ; 0x20001124
        0x20002082:    8838        8.      LDRH     r0,[r7,#0]
        0x20002084:    2801        .(      CMP      r0,#1
        0x20002086:    d002        ..      BEQ      0x2000208e ; dc_cal + 114
        0x20002088:    8838        8.      LDRH     r0,[r7,#0]
        0x2000208a:    2802        .(      CMP      r0,#2
        0x2000208c:    d13b        ;.      BNE      0x20002106 ; dc_cal + 234
        0x2000208e:    9602        ..      STR      r6,[sp,#8]
        0x20002090:    9503        ..      STR      r5,[sp,#0xc]
        0x20002092:    2600        .&      MOVS     r6,#0
        0x20002094:    803e        >.      STRH     r6,[r7,#0]
        0x20002096:    4888        .H      LDR      r0,[pc,#544] ; [0x200022b8] = 0x20005bb4
        0x20002098:    6805        .h      LDR      r5,[r0,#0]
        0x2000209a:    f7fff855    ..U.    BL       critical_section_end ; 0x20001148
        0x2000209e:    2d00        .-      CMP      r5,#0
        0x200020a0:    d02c        ,.      BEQ      0x200020fc ; dc_cal + 224
        0x200020a2:    960a        ..      STR      r6,[sp,#0x28]
        0x200020a4:    488c        .H      LDR      r0,[pc,#560] ; [0x200022d8] = 0x20005bb0
        0x200020a6:    6800        .h      LDR      r0,[r0,#0]
        0x200020a8:    9001        ..      STR      r0,[sp,#4]
        0x200020aa:    0840        @.      LSRS     r0,r0,#1
        0x200020ac:    d009        ..      BEQ      0x200020c2 ; dc_cal + 166
        0x200020ae:    4629        )F      MOV      r1,r5
        0x200020b0:    880b        ..      LDRH     r3,[r1,#0]
        0x200020b2:    b21b        ..      SXTH     r3,r3
        0x200020b4:    9a0a        ..      LDR      r2,[sp,#0x28]
        0x200020b6:    18d2        ..      ADDS     r2,r2,r3
        0x200020b8:    920a        ..      STR      r2,[sp,#0x28]
        0x200020ba:    1d09        ..      ADDS     r1,r1,#4
        0x200020bc:    1cb6        ..      ADDS     r6,r6,#2
        0x200020be:    4286        .B      CMP      r6,r0
        0x200020c0:    d3f6        ..      BCC      0x200020b0 ; dc_cal + 148
        0x200020c2:    990a        ..      LDR      r1,[sp,#0x28]
        0x200020c4:    2200        ."      MOVS     r2,#0
        0x200020c6:    9200        ..      STR      r2,[sp,#0]
        0x200020c8:    920a        ..      STR      r2,[sp,#0x28]
        0x200020ca:    9a01        ..      LDR      r2,[sp,#4]
        0x200020cc:    2a04        .*      CMP      r2,#4
        0x200020ce:    d30a        ..      BCC      0x200020e6 ; dc_cal + 202
        0x200020d0:    1caa        ..      ADDS     r2,r5,#2
        0x200020d2:    2301        .#      MOVS     r3,#1
        0x200020d4:    8815        ..      LDRH     r5,[r2,#0]
        0x200020d6:    b22d        -.      SXTH     r5,r5
        0x200020d8:    9e0a        ..      LDR      r6,[sp,#0x28]
        0x200020da:    1975        u.      ADDS     r5,r6,r5
        0x200020dc:    950a        ..      STR      r5,[sp,#0x28]
        0x200020de:    1d12        ..      ADDS     r2,r2,#4
        0x200020e0:    1c9b        ..      ADDS     r3,r3,#2
        0x200020e2:    4283        .B      CMP      r3,r0
        0x200020e4:    d3f6        ..      BCC      0x200020d4 ; dc_cal + 184
        0x200020e6:    980a        ..      LDR      r0,[sp,#0x28]
        0x200020e8:    9d03        ..      LDR      r5,[sp,#0xc]
        0x200020ea:    1e6a        j.      SUBS     r2,r5,#1
        0x200020ec:    b2d2        ..      UXTB     r2,r2
        0x200020ee:    2a3d        =*      CMP      r2,#0x3d
        0x200020f0:    d80e        ..      BHI      0x20002110 ; dc_cal + 244
        0x200020f2:    2900        .)      CMP      r1,#0
        0x200020f4:    d40f        ..      BMI      0x20002116 ; dc_cal + 250
        0x200020f6:    9e02        ..      LDR      r6,[sp,#8]
        0x200020f8:    43f1        .C      MVNS     r1,r6
        0x200020fa:    e00e        ..      B        0x2000211a ; dc_cal + 254
        0x200020fc:    9a05        ..      LDR      r2,[sp,#0x14]
        0x200020fe:    9904        ..      LDR      r1,[sp,#0x10]
        0x20002100:    9d03        ..      LDR      r5,[sp,#0xc]
        0x20002102:    9e02        ..      LDR      r6,[sp,#8]
        0x20002104:    e018        ..      B        0x20002138 ; dc_cal + 284
        0x20002106:    803c        <.      STRH     r4,[r7,#0]
        0x20002108:    f7fff81e    ....    BL       critical_section_end ; 0x20001148
        0x2000210c:    9a05        ..      LDR      r2,[sp,#0x14]
        0x2000210e:    e00e        ..      B        0x2000212e ; dc_cal + 274
        0x20002110:    9a05        ..      LDR      r2,[sp,#0x14]
        0x20002112:    9e02        ..      LDR      r6,[sp,#8]
        0x20002114:    e003        ..      B        0x2000211e ; dc_cal + 258
        0x20002116:    9e02        ..      LDR      r6,[sp,#8]
        0x20002118:    1c71        q.      ADDS     r1,r6,#1
        0x2000211a:    9a05        ..      LDR      r2,[sp,#0x14]
        0x2000211c:    194d        M.      ADDS     r5,r1,r5
        0x2000211e:    1e51        Q.      SUBS     r1,r2,#1
        0x20002120:    b2c9        ..      UXTB     r1,r1
        0x20002122:    293d        =)      CMP      r1,#0x3d
        0x20002124:    d803        ..      BHI      0x2000212e ; dc_cal + 274
        0x20002126:    2800        .(      CMP      r0,#0
        0x20002128:    d403        ..      BMI      0x20002132 ; dc_cal + 278
        0x2000212a:    43f0        .C      MVNS     r0,r6
        0x2000212c:    e002        ..      B        0x20002134 ; dc_cal + 280
        0x2000212e:    9904        ..      LDR      r1,[sp,#0x10]
        0x20002130:    e002        ..      B        0x20002138 ; dc_cal + 284
        0x20002132:    1c70        p.      ADDS     r0,r6,#1
        0x20002134:    9904        ..      LDR      r1,[sp,#0x10]
        0x20002136:    1882        ..      ADDS     r2,r0,r2
        0x20002138:    1e49        I.      SUBS     r1,r1,#1
        0x2000213a:    0608        ..      LSLS     r0,r1,#24
        0x2000213c:    d000        ..      BEQ      0x20002140 ; dc_cal + 292
        0x2000213e:    e77b        {.      B        0x20002038 ; dc_cal + 28
        0x20002140:    b2e8        ..      UXTB     r0,r5
        0x20002142:    b2d1        ..      UXTB     r1,r2
        0x20002144:    f001ff4e    ..N.    BL       radar_dcoc_set ; 0x20003fe4
        0x20002148:    a906        ..      ADD      r1,sp,#0x18
        0x2000214a:    4620         F      MOV      r0,r4
        0x2000214c:    f001fa20    .. .    BL       hal_fft_set_config ; 0x20003590
        0x20002150:    4d5b        [M      LDR      r5,[pc,#364] ; [0x200022c0] = 0x20005d28
        0x20002152:    cd02        ..      LDM      r5!,{r1}
        0x20002154:    b2e0        ..      UXTB     r0,r4
        0x20002156:    f000fd07    ....    BL       fft_adc_rdat_reg_set ; 0x20002b68
        0x2000215a:    1c64        d.      ADDS     r4,r4,#1
        0x2000215c:    2c03        .,      CMP      r4,#3
        0x2000215e:    d1f8        ..      BNE      0x20002152 ; dc_cal + 310
        0x20002160:    2400        .$      MOVS     r4,#0
        0x20002162:    4d58        XM      LDR      r5,[pc,#352] ; [0x200022c4] = 0x20005bbc
        0x20002164:    cd02        ..      LDM      r5!,{r1}
        0x20002166:    b2e0        ..      UXTB     r0,r4
        0x20002168:    f001fea0    ....    BL       radar_chirp_num_set ; 0x20003eac
        0x2000216c:    1c64        d.      ADDS     r4,r4,#1
        0x2000216e:    2c08        .,      CMP      r4,#8
        0x20002170:    d1f8        ..      BNE      0x20002164 ; dc_cal + 328
        0x20002172:    2400        .$      MOVS     r4,#0
        0x20002174:    4d54        TM      LDR      r5,[pc,#336] ; [0x200022c8] = 0x20005d58
        0x20002176:    cd02        ..      LDM      r5!,{r1}
        0x20002178:    b2e0        ..      UXTB     r0,r4
        0x2000217a:    f002fe3d    ..=.    BL       radar_tx_bpm_ctrl_set ; 0x20004df8
        0x2000217e:    1c64        d.      ADDS     r4,r4,#1
        0x20002180:    2c08        .,      CMP      r4,#8
        0x20002182:    d1f8        ..      BNE      0x20002176 ; dc_cal + 346
        0x20002184:    2400        .$      MOVS     r4,#0
        0x20002186:    4d51        QM      LDR      r5,[pc,#324] ; [0x200022cc] = 0x20005d38
        0x20002188:    cd02        ..      LDM      r5!,{r1}
        0x2000218a:    b2e0        ..      UXTB     r0,r4
        0x2000218c:    f002fe18    ....    BL       radar_subframe_repeat_times_set ; 0x20004dc0
        0x20002190:    1c64        d.      ADDS     r4,r4,#1
        0x20002192:    2c08        .,      CMP      r4,#8
        0x20002194:    d1f8        ..      BNE      0x20002188 ; dc_cal + 364
        0x20002196:    484e        NH      LDR      r0,[pc,#312] ; [0x200022d0] = 0x20005d34
        0x20002198:    7800        .x      LDRB     r0,[r0,#0]
        0x2000219a:    f002fdb5    ....    BL       radar_subframe_num_set ; 0x20004d08
        0x2000219e:    484d        MH      LDR      r0,[pc,#308] ; [0x200022d4] = 0x20005be8
        0x200021a0:    6800        .h      LDR      r0,[r0,#0]
        0x200021a2:    f002f8a7    ....    BL       radar_frame_repeat_times_set ; 0x200042f4
        0x200021a6:    4842        BH      LDR      r0,[pc,#264] ; [0x200022b0] = 0x20005d26
        0x200021a8:    7800        .x      LDRB     r0,[r0,#0]
        0x200021aa:    2801        .(      CMP      r0,#1
        0x200021ac:    d001        ..      BEQ      0x200021b2 ; dc_cal + 406
        0x200021ae:    f002fd47    ..G.    BL       radar_rx_mxbuf_on ; 0x20004c40
        0x200021b2:    4842        BH      LDR      r0,[pc,#264] ; [0x200022bc] = 0x20005d27
        0x200021b4:    7800        .x      LDRB     r0,[r0,#0]
        0x200021b6:    2801        .(      CMP      r0,#1
        0x200021b8:    d001        ..      BEQ      0x200021be ; dc_cal + 418
        0x200021ba:    f002fe4f    ..O.    BL       radar_tx_pa_on ; 0x20004e5c
        0x200021be:    9800        ..      LDR      r0,[sp,#0]
        0x200021c0:    b2c0        ..      UXTB     r0,r0
        0x200021c2:    b00b        ..      ADD      sp,sp,#0x2c
        0x200021c4:    bdf0        ..      POP      {r4-r7,pc}
        0x200021c6:    46c0        .F      MOV      r8,r8
    $d.7
    __arm_cp.3_3
        0x200021c8:    20005be0    .[.     DCD    536894432
    $t.0
    dc_cal_init
        0x200021cc:    b570        p.      PUSH     {r4-r6,lr}
        0x200021ce:    b084        ..      SUB      sp,sp,#0x10
        0x200021d0:    7841        Ax      LDRB     r1,[r0,#1]
        0x200021d2:    4a37        7J      LDR      r2,[pc,#220] ; [0x200022b0] = 0x20005d26
        0x200021d4:    7011        .p      STRB     r1,[r2,#0]
        0x200021d6:    6841        Ah      LDR      r1,[r0,#4]
        0x200021d8:    6882        .h      LDR      r2,[r0,#8]
        0x200021da:    4b36        6K      LDR      r3,[pc,#216] ; [0x200022b4] = 0x20005be4
        0x200021dc:    601a        .`      STR      r2,[r3,#0]
        0x200021de:    4c36        6L      LDR      r4,[pc,#216] ; [0x200022b8] = 0x20005bb4
        0x200021e0:    6021        !`      STR      r1,[r4,#0]
        0x200021e2:    7800        .x      LDRB     r0,[r0,#0]
        0x200021e4:    4935        5I      LDR      r1,[pc,#212] ; [0x200022bc] = 0x20005d27
        0x200021e6:    7008        .p      STRB     r0,[r1,#0]
        0x200021e8:    2500        .%      MOVS     r5,#0
        0x200021ea:    4e35        5N      LDR      r6,[pc,#212] ; [0x200022c0] = 0x20005d28
        0x200021ec:    b2e8        ..      UXTB     r0,r5
        0x200021ee:    f000fcb5    ....    BL       fft_adc_rdat_reg_get ; 0x20002b5c
        0x200021f2:    c601        ..      STM      r6!,{r0}
        0x200021f4:    1c6d        m.      ADDS     r5,r5,#1
        0x200021f6:    2d03        .-      CMP      r5,#3
        0x200021f8:    d1f8        ..      BNE      0x200021ec ; dc_cal_init + 32
        0x200021fa:    2500        .%      MOVS     r5,#0
        0x200021fc:    4e31        1N      LDR      r6,[pc,#196] ; [0x200022c4] = 0x20005bbc
        0x200021fe:    b2e8        ..      UXTB     r0,r5
        0x20002200:    f001fe4e    ..N.    BL       radar_chirp_num_get ; 0x20003ea0
        0x20002204:    c601        ..      STM      r6!,{r0}
        0x20002206:    1c6d        m.      ADDS     r5,r5,#1
        0x20002208:    2d08        .-      CMP      r5,#8
        0x2000220a:    d1f8        ..      BNE      0x200021fe ; dc_cal_init + 50
        0x2000220c:    2500        .%      MOVS     r5,#0
        0x2000220e:    4e2e        .N      LDR      r6,[pc,#184] ; [0x200022c8] = 0x20005d58
        0x20002210:    b2e8        ..      UXTB     r0,r5
        0x20002212:    f002fdeb    ....    BL       radar_tx_bpm_ctrl_get ; 0x20004dec
        0x20002216:    c601        ..      STM      r6!,{r0}
        0x20002218:    1c6d        m.      ADDS     r5,r5,#1
        0x2000221a:    2d08        .-      CMP      r5,#8
        0x2000221c:    d1f8        ..      BNE      0x20002210 ; dc_cal_init + 68
        0x2000221e:    2500        .%      MOVS     r5,#0
        0x20002220:    4e2a        *N      LDR      r6,[pc,#168] ; [0x200022cc] = 0x20005d38
        0x20002222:    b2e8        ..      UXTB     r0,r5
        0x20002224:    f002fdc4    ....    BL       radar_subframe_repeat_times_get ; 0x20004db0
        0x20002228:    c601        ..      STM      r6!,{r0}
        0x2000222a:    1c6d        m.      ADDS     r5,r5,#1
        0x2000222c:    2d08        .-      CMP      r5,#8
        0x2000222e:    d1f8        ..      BNE      0x20002222 ; dc_cal_init + 86
        0x20002230:    f002fd64    ..d.    BL       radar_subframe_num_get ; 0x20004cfc
        0x20002234:    4926        &I      LDR      r1,[pc,#152] ; [0x200022d0] = 0x20005d34
        0x20002236:    7008        .p      STRB     r0,[r1,#0]
        0x20002238:    f002f856    ..V.    BL       radar_frame_repeat_times_get ; 0x200042e8
        0x2000223c:    4925        %I      LDR      r1,[pc,#148] ; [0x200022d4] = 0x20005be8
        0x2000223e:    6008        .`      STR      r0,[r1,#0]
        0x20002240:    f001ffb0    ....    BL       radar_filter_chirp_size_get ; 0x200041a4
        0x20002244:    4669        iF      MOV      r1,sp
        0x20002246:    2201        ."      MOVS     r2,#1
        0x20002248:    804a        J.      STRH     r2,[r1,#2]
        0x2000224a:    0082        ..      LSLS     r2,r0,#2
        0x2000224c:    4b22        "K      LDR      r3,[pc,#136] ; [0x200022d8] = 0x20005bb0
        0x2000224e:    601a        .`      STR      r2,[r3,#0]
        0x20002250:    00c0        ..      LSLS     r0,r0,#3
        0x20002252:    1cc0        ..      ADDS     r0,r0,#3
        0x20002254:    8008        ..      STRH     r0,[r1,#0]
        0x20002256:    4821        !H      LDR      r0,[pc,#132] ; [0x200022dc] = 0x20001be5
        0x20002258:    9003        ..      STR      r0,[sp,#0xc]
        0x2000225a:    4821        !H      LDR      r0,[pc,#132] ; [0x200022e0] = 0x20001bed
        0x2000225c:    9002        ..      STR      r0,[sp,#8]
        0x2000225e:    6820         h      LDR      r0,[r4,#0]
        0x20002260:    9001        ..      STR      r0,[sp,#4]
        0x20002262:    2400        .$      MOVS     r4,#0
        0x20002264:    4620         F      MOV      r0,r4
        0x20002266:    f001f993    ....    BL       hal_fft_set_config ; 0x20003590
        0x2000226a:    b2e5        ..      UXTB     r5,r4
        0x2000226c:    2101        .!      MOVS     r1,#1
        0x2000226e:    4628        (F      MOV      r0,r5
        0x20002270:    f001fe1c    ....    BL       radar_chirp_num_set ; 0x20003eac
        0x20002274:    1c64        d.      ADDS     r4,r4,#1
        0x20002276:    2d07        .-      CMP      r5,#7
        0x20002278:    d3f7        ..      BCC      0x2000226a ; dc_cal_init + 158
        0x2000227a:    2500        .%      MOVS     r5,#0
        0x2000227c:    b2ec        ..      UXTB     r4,r5
        0x2000227e:    2102        .!      MOVS     r1,#2
        0x20002280:    4620         F      MOV      r0,r4
        0x20002282:    f002fdb9    ....    BL       radar_tx_bpm_ctrl_set ; 0x20004df8
        0x20002286:    1c6d        m.      ADDS     r5,r5,#1
        0x20002288:    2c07        .,      CMP      r4,#7
        0x2000228a:    d3f7        ..      BCC      0x2000227c ; dc_cal_init + 176
        0x2000228c:    2500        .%      MOVS     r5,#0
        0x2000228e:    b2ec        ..      UXTB     r4,r5
        0x20002290:    2101        .!      MOVS     r1,#1
        0x20002292:    4620         F      MOV      r0,r4
        0x20002294:    f002fd94    ....    BL       radar_subframe_repeat_times_set ; 0x20004dc0
        0x20002298:    1c6d        m.      ADDS     r5,r5,#1
        0x2000229a:    2c07        .,      CMP      r4,#7
        0x2000229c:    d3f7        ..      BCC      0x2000228e ; dc_cal_init + 194
        0x2000229e:    2401        .$      MOVS     r4,#1
        0x200022a0:    4620         F      MOV      r0,r4
        0x200022a2:    f002fd31    ..1.    BL       radar_subframe_num_set ; 0x20004d08
        0x200022a6:    4620         F      MOV      r0,r4
        0x200022a8:    f002f824    ..$.    BL       radar_frame_repeat_times_set ; 0x200042f4
        0x200022ac:    b004        ..      ADD      sp,sp,#0x10
        0x200022ae:    bd70        p.      POP      {r4-r6,pc}
    $d.1
    __arm_cp.0_0
        0x200022b0:    20005d26    &].     DCD    536894758
    __arm_cp.0_1
        0x200022b4:    20005be4    .[.     DCD    536894436
    __arm_cp.0_2
        0x200022b8:    20005bb4    .[.     DCD    536894388
    __arm_cp.0_3
        0x200022bc:    20005d27    '].     DCD    536894759
    __arm_cp.0_4
        0x200022c0:    20005d28    (].     DCD    536894760
    __arm_cp.0_5
        0x200022c4:    20005bbc    .[.     DCD    536894396
    __arm_cp.0_6
        0x200022c8:    20005d58    X].     DCD    536894808
    __arm_cp.0_7
        0x200022cc:    20005d38    8].     DCD    536894776
    __arm_cp.0_8
        0x200022d0:    20005d34    4].     DCD    536894772
    __arm_cp.0_9
        0x200022d4:    20005be8    .[.     DCD    536894440
    __arm_cp.0_10
        0x200022d8:    20005bb0    .[.     DCD    536894384
    __arm_cp.0_11
        0x200022dc:    20001be5    ...     DCD    536878053
    __arm_cp.0_12
        0x200022e0:    20001bed    ...     DCD    536878061
    $t
    delay_us
        0x200022e4:    b580        ..      PUSH     {r7,lr}
        0x200022e6:    f001f903    ....    BL       hal_dualtimer_delay_us ; 0x200034f0
        0x200022ea:    bd80        ..      POP      {r7,pc}
    $t.20
    dma_clear_block_done_flag
        0x200022ec:    0049        I.      LSLS     r1,r1,#1
        0x200022ee:    4ad8        .J      LDR      r2,[pc,#864] ; [0x20002650] = 0x200056b4
        0x200022f0:    5a51        QZ      LDRH     r1,[r2,r1]
        0x200022f2:    1808        ..      ADDS     r0,r1,r0
        0x200022f4:    69c1        .i      LDR      r1,[r0,#0x1c]
        0x200022f6:    6982        .i      LDR      r2,[r0,#0x18]
        0x200022f8:    6182        .a      STR      r2,[r0,#0x18]
        0x200022fa:    2201        ."      MOVS     r2,#1
        0x200022fc:    0312        ..      LSLS     r2,r2,#12
        0x200022fe:    4391        .C      BICS     r1,r1,r2
        0x20002300:    61c1        .a      STR      r1,[r0,#0x1c]
        0x20002302:    4770        pG      BX       lr
    dma_clear_it_block
        0x20002304:    4a4e        NJ      LDR      r2,[pc,#312] ; [0x20002440] = 0x200056a0
        0x20002306:    5c51        Q\      LDRB     r1,[r2,r1]
        0x20002308:    220d        ."      MOVS     r2,#0xd
        0x2000230a:    0192        ..      LSLS     r2,r2,#6
        0x2000230c:    5081        .P      STR      r1,[r0,r2]
        0x2000230e:    1880        ..      ADDS     r0,r0,r2
        0x20002310:    2100        .!      MOVS     r1,#0
        0x20002312:    6041        A`      STR      r1,[r0,#4]
        0x20002314:    4770        pG      BX       lr
        0x20002316:    46c0        .F      MOV      r8,r8
    dma_clear_it_dst_tran
        0x20002318:    4a49        IJ      LDR      r2,[pc,#292] ; [0x20002440] = 0x200056a0
        0x2000231a:    5c51        Q\      LDRB     r1,[r2,r1]
        0x2000231c:    2235        5"      MOVS     r2,#0x35
        0x2000231e:    0112        ..      LSLS     r2,r2,#4
        0x20002320:    5081        .P      STR      r1,[r0,r2]
        0x20002322:    1880        ..      ADDS     r0,r0,r2
        0x20002324:    2100        .!      MOVS     r1,#0
        0x20002326:    6041        A`      STR      r1,[r0,#4]
        0x20002328:    4770        pG      BX       lr
        0x2000232a:    46c0        .F      MOV      r8,r8
    dma_clear_it_error
        0x2000232c:    4a44        DJ      LDR      r2,[pc,#272] ; [0x20002440] = 0x200056a0
        0x2000232e:    5c51        Q\      LDRB     r1,[r2,r1]
        0x20002330:    226b        k"      MOVS     r2,#0x6b
        0x20002332:    00d2        ..      LSLS     r2,r2,#3
        0x20002334:    5081        .P      STR      r1,[r0,r2]
        0x20002336:    1880        ..      ADDS     r0,r0,r2
        0x20002338:    2100        .!      MOVS     r1,#0
        0x2000233a:    6041        A`      STR      r1,[r0,#4]
        0x2000233c:    4770        pG      BX       lr
        0x2000233e:    46c0        .F      MOV      r8,r8
    dma_clear_it_src_tran
        0x20002340:    4a3f        ?J      LDR      r2,[pc,#252] ; [0x20002440] = 0x200056a0
        0x20002342:    5c51        Q\      LDRB     r1,[r2,r1]
        0x20002344:    2269        i"      MOVS     r2,#0x69
        0x20002346:    00d2        ..      LSLS     r2,r2,#3
        0x20002348:    5081        .P      STR      r1,[r0,r2]
        0x2000234a:    1880        ..      ADDS     r0,r0,r2
        0x2000234c:    2100        .!      MOVS     r1,#0
        0x2000234e:    6041        A`      STR      r1,[r0,#4]
        0x20002350:    4770        pG      BX       lr
        0x20002352:    46c0        .F      MOV      r8,r8
    dma_clear_it_tfr
        0x20002354:    4a3a        :J      LDR      r2,[pc,#232] ; [0x20002440] = 0x200056a0
        0x20002356:    5c51        Q\      LDRB     r1,[r2,r1]
        0x20002358:    2267        g"      MOVS     r2,#0x67
        0x2000235a:    00d2        ..      LSLS     r2,r2,#3
        0x2000235c:    5081        .P      STR      r1,[r0,r2]
        0x2000235e:    1880        ..      ADDS     r0,r0,r2
        0x20002360:    2100        .!      MOVS     r1,#0
        0x20002362:    6041        A`      STR      r1,[r0,#4]
        0x20002364:    4770        pG      BX       lr
        0x20002366:    46c0        .F      MOV      r8,r8
    dma_disable_channel
        0x20002368:    4a35        5J      LDR      r2,[pc,#212] ; [0x20002440] = 0x200056a0
        0x2000236a:    5c51        Q\      LDRB     r1,[r2,r1]
        0x2000236c:    0209        ..      LSLS     r1,r1,#8
        0x2000236e:    221d        ."      MOVS     r2,#0x1d
        0x20002370:    0152        R.      LSLS     r2,r2,#5
        0x20002372:    5081        .P      STR      r1,[r0,r2]
        0x20002374:    1880        ..      ADDS     r0,r0,r2
        0x20002376:    2100        .!      MOVS     r1,#0
        0x20002378:    6041        A`      STR      r1,[r0,#4]
        0x2000237a:    4770        pG      BX       lr
    dma_disable_it_block
        0x2000237c:    4a30        0J      LDR      r2,[pc,#192] ; [0x20002440] = 0x200056a0
        0x2000237e:    5c51        Q\      LDRB     r1,[r2,r1]
        0x20002380:    0209        ..      LSLS     r1,r1,#8
        0x20002382:    2263        c"      MOVS     r2,#0x63
        0x20002384:    00d2        ..      LSLS     r2,r2,#3
        0x20002386:    5081        .P      STR      r1,[r0,r2]
        0x20002388:    1880        ..      ADDS     r0,r0,r2
        0x2000238a:    2100        .!      MOVS     r1,#0
        0x2000238c:    6041        A`      STR      r1,[r0,#4]
        0x2000238e:    4770        pG      BX       lr
    dma_disable_it_dst_tran
        0x20002390:    4a2b        +J      LDR      r2,[pc,#172] ; [0x20002440] = 0x200056a0
        0x20002392:    5c51        Q\      LDRB     r1,[r2,r1]
        0x20002394:    0209        ..      LSLS     r1,r1,#8
        0x20002396:    2265        e"      MOVS     r2,#0x65
        0x20002398:    00d2        ..      LSLS     r2,r2,#3
        0x2000239a:    5081        .P      STR      r1,[r0,r2]
        0x2000239c:    1880        ..      ADDS     r0,r0,r2
        0x2000239e:    2100        .!      MOVS     r1,#0
        0x200023a0:    6041        A`      STR      r1,[r0,#4]
        0x200023a2:    4770        pG      BX       lr
    dma_disable_it_error
        0x200023a4:    4a26        &J      LDR      r2,[pc,#152] ; [0x20002440] = 0x200056a0
        0x200023a6:    5c51        Q\      LDRB     r1,[r2,r1]
        0x200023a8:    0209        ..      LSLS     r1,r1,#8
        0x200023aa:    2233        3"      MOVS     r2,#0x33
        0x200023ac:    0112        ..      LSLS     r2,r2,#4
        0x200023ae:    5081        .P      STR      r1,[r0,r2]
        0x200023b0:    1880        ..      ADDS     r0,r0,r2
        0x200023b2:    2100        .!      MOVS     r1,#0
        0x200023b4:    6041        A`      STR      r1,[r0,#4]
        0x200023b6:    4770        pG      BX       lr
    dma_disable_it_src_tran
        0x200023b8:    4a21        !J      LDR      r2,[pc,#132] ; [0x20002440] = 0x200056a0
        0x200023ba:    5c51        Q\      LDRB     r1,[r2,r1]
        0x200023bc:    0209        ..      LSLS     r1,r1,#8
        0x200023be:    2219        ."      MOVS     r2,#0x19
        0x200023c0:    0152        R.      LSLS     r2,r2,#5
        0x200023c2:    5081        .P      STR      r1,[r0,r2]
        0x200023c4:    1880        ..      ADDS     r0,r0,r2
        0x200023c6:    2100        .!      MOVS     r1,#0
        0x200023c8:    6041        A`      STR      r1,[r0,#4]
        0x200023ca:    4770        pG      BX       lr
    dma_disable_it_tfr
        0x200023cc:    4a1c        .J      LDR      r2,[pc,#112] ; [0x20002440] = 0x200056a0
        0x200023ce:    5c51        Q\      LDRB     r1,[r2,r1]
        0x200023d0:    0209        ..      LSLS     r1,r1,#8
        0x200023d2:    2231        1"      MOVS     r2,#0x31
        0x200023d4:    0112        ..      LSLS     r2,r2,#4
        0x200023d6:    5081        .P      STR      r1,[r0,r2]
        0x200023d8:    1880        ..      ADDS     r0,r0,r2
        0x200023da:    2100        .!      MOVS     r1,#0
        0x200023dc:    6041        A`      STR      r1,[r0,#4]
        0x200023de:    4770        pG      BX       lr
    dma_enable_channel
        0x200023e0:    4a17        .J      LDR      r2,[pc,#92] ; [0x20002440] = 0x200056a0
        0x200023e2:    5c51        Q\      LDRB     r1,[r2,r1]
        0x200023e4:    020a        ..      LSLS     r2,r1,#8
        0x200023e6:    1851        Q.      ADDS     r1,r2,r1
        0x200023e8:    221d        ."      MOVS     r2,#0x1d
        0x200023ea:    0152        R.      LSLS     r2,r2,#5
        0x200023ec:    5081        .P      STR      r1,[r0,r2]
        0x200023ee:    1880        ..      ADDS     r0,r0,r2
        0x200023f0:    2100        .!      MOVS     r1,#0
        0x200023f2:    6041        A`      STR      r1,[r0,#4]
        0x200023f4:    4770        pG      BX       lr
        0x200023f6:    46c0        .F      MOV      r8,r8
    dma_enable_global
        0x200023f8:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x200023fa:    2173        s!      MOVS     r1,#0x73
        0x200023fc:    00c9        ..      LSLS     r1,r1,#3
        0x200023fe:    1842        B.      ADDS     r2,r0,r1
        0x20002400:    6853        Sh      LDR      r3,[r2,#4]
        0x20002402:    5844        DX      LDR      r4,[r0,r1]
        0x20002404:    2501        .%      MOVS     r5,#1
        0x20002406:    4325        %C      ORRS     r5,r5,r4
        0x20002408:    5045        EP      STR      r5,[r0,r1]
        0x2000240a:    6053        S`      STR      r3,[r2,#4]
        0x2000240c:    bdb0        ..      POP      {r4,r5,r7,pc}
        0x2000240e:    0000        ..      MOVS     r0,r0
    dma_get_raw_tfr
        0x20002410:    220b        ."      MOVS     r2,#0xb
        0x20002412:    0192        ..      LSLS     r2,r2,#6
        0x20002414:    1883        ..      ADDS     r3,r0,r2
        0x20002416:    685b        [h      LDR      r3,[r3,#4]
        0x20002418:    4b09        .K      LDR      r3,[pc,#36] ; [0x20002440] = 0x200056a0
        0x2000241a:    5c59        Y\      LDRB     r1,[r3,r1]
        0x2000241c:    5880        .X      LDR      r0,[r0,r2]
        0x2000241e:    4008        .@      ANDS     r0,r0,r1
        0x20002420:    1e41        A.      SUBS     r1,r0,#1
        0x20002422:    4188        .A      SBCS     r0,r0,r1
        0x20002424:    4770        pG      BX       lr
        0x20002426:    46c0        .F      MOV      r8,r8
    dma_is_active_channel
        0x20002428:    221d        ."      MOVS     r2,#0x1d
        0x2000242a:    0152        R.      LSLS     r2,r2,#5
        0x2000242c:    1883        ..      ADDS     r3,r0,r2
        0x2000242e:    685b        [h      LDR      r3,[r3,#4]
        0x20002430:    4b03        .K      LDR      r3,[pc,#12] ; [0x20002440] = 0x200056a0
        0x20002432:    5c59        Y\      LDRB     r1,[r3,r1]
        0x20002434:    5880        .X      LDR      r0,[r0,r2]
        0x20002436:    4008        .@      ANDS     r0,r0,r1
        0x20002438:    1e41        A.      SUBS     r1,r0,#1
        0x2000243a:    4188        .A      SBCS     r0,r0,r1
        0x2000243c:    4770        pG      BX       lr
        0x2000243e:    46c0        .F      MOV      r8,r8
    $d.255
    __arm_cp.129_0
        0x20002440:    200056a0    .V.     DCD    536893088
    $t.24
    dma_set_block_transfer_size
        0x20002444:    0049        I.      LSLS     r1,r1,#1
        0x20002446:    4bde        .K      LDR      r3,[pc,#888] ; [0x200027c0] = 0x200056b4
        0x20002448:    5a59        YZ      LDRH     r1,[r3,r1]
        0x2000244a:    1808        ..      ADDS     r0,r1,r0
        0x2000244c:    69c1        .i      LDR      r1,[r0,#0x1c]
        0x2000244e:    6983        .i      LDR      r3,[r0,#0x18]
        0x20002450:    6183        .a      STR      r3,[r0,#0x18]
        0x20002452:    4b03        .K      LDR      r3,[pc,#12] ; [0x20002460] = 0xfff
        0x20002454:    4013        .@      ANDS     r3,r3,r2
        0x20002456:    4a03        .J      LDR      r2,[pc,#12] ; [0x20002464] = 0xfffff000
        0x20002458:    400a        .@      ANDS     r2,r2,r1
        0x2000245a:    18d1        ..      ADDS     r1,r2,r3
        0x2000245c:    61c1        .a      STR      r1,[r0,#0x1c]
        0x2000245e:    4770        pG      BX       lr
    $d.25
    __arm_cp.12_1
        0x20002460:    00000fff    ....    DCD    4095
    __arm_cp.12_2
        0x20002464:    fffff000    ....    DCD    4294963200
    $t.170
    dma_set_channel_priority
        0x20002468:    0049        I.      LSLS     r1,r1,#1
        0x2000246a:    4bde        .K      LDR      r3,[pc,#888] ; [0x200027e4] = 0x200056b4
        0x2000246c:    5a59        YZ      LDRH     r1,[r3,r1]
        0x2000246e:    1808        ..      ADDS     r0,r1,r0
        0x20002470:    6c01        .l      LDR      r1,[r0,#0x40]
        0x20002472:    6c43        Cl      LDR      r3,[r0,#0x44]
        0x20002474:    6443        Cd      STR      r3,[r0,#0x44]
        0x20002476:    23e0        .#      MOVS     r3,#0xe0
        0x20002478:    4399        .C      BICS     r1,r1,r3
        0x2000247a:    0752        R.      LSLS     r2,r2,#29
        0x2000247c:    0e12        ..      LSRS     r2,r2,#24
        0x2000247e:    1889        ..      ADDS     r1,r1,r2
        0x20002480:    6401        .d      STR      r1,[r0,#0x40]
        0x20002482:    4770        pG      BX       lr
    dma_set_dst_addr
        0x20002484:    0049        I.      LSLS     r1,r1,#1
        0x20002486:    4be0        .K      LDR      r3,[pc,#896] ; [0x20002808] = 0x200056b4
        0x20002488:    5a59        YZ      LDRH     r1,[r3,r1]
        0x2000248a:    1808        ..      ADDS     r0,r1,r0
        0x2000248c:    6881        .h      LDR      r1,[r0,#8]
        0x2000248e:    68c1        .h      LDR      r1,[r0,#0xc]
        0x20002490:    60c1        .`      STR      r1,[r0,#0xc]
        0x20002492:    6082        .`      STR      r2,[r0,#8]
        0x20002494:    4770        pG      BX       lr
        0x20002496:    46c0        .F      MOV      r8,r8
    dma_set_dst_addr_inc
        0x20002498:    0049        I.      LSLS     r1,r1,#1
        0x2000249a:    4be1        .K      LDR      r3,[pc,#900] ; [0x20002820] = 0x200056b4
        0x2000249c:    5a59        YZ      LDRH     r1,[r3,r1]
        0x2000249e:    1808        ..      ADDS     r0,r1,r0
        0x200024a0:    6981        .i      LDR      r1,[r0,#0x18]
        0x200024a2:    69c3        .i      LDR      r3,[r0,#0x1c]
        0x200024a4:    61c3        .a      STR      r3,[r0,#0x1c]
        0x200024a6:    2303        .#      MOVS     r3,#3
        0x200024a8:    01db        ..      LSLS     r3,r3,#7
        0x200024aa:    4399        .C      BICS     r1,r1,r3
        0x200024ac:    0792        ..      LSLS     r2,r2,#30
        0x200024ae:    0dd2        ..      LSRS     r2,r2,#23
        0x200024b0:    1889        ..      ADDS     r1,r1,r2
        0x200024b2:    6181        .a      STR      r1,[r0,#0x18]
        0x200024b4:    4770        pG      BX       lr
        0x200024b6:    46c0        .F      MOV      r8,r8
    dma_set_dst_burst_length
        0x200024b8:    0049        I.      LSLS     r1,r1,#1
        0x200024ba:    4be1        .K      LDR      r3,[pc,#900] ; [0x20002840] = 0x200056b4
        0x200024bc:    5a59        YZ      LDRH     r1,[r3,r1]
        0x200024be:    1808        ..      ADDS     r0,r1,r0
        0x200024c0:    6981        .i      LDR      r1,[r0,#0x18]
        0x200024c2:    69c3        .i      LDR      r3,[r0,#0x1c]
        0x200024c4:    61c3        .a      STR      r3,[r0,#0x1c]
        0x200024c6:    2307        .#      MOVS     r3,#7
        0x200024c8:    02db        ..      LSLS     r3,r3,#11
        0x200024ca:    4399        .C      BICS     r1,r1,r3
        0x200024cc:    0752        R.      LSLS     r2,r2,#29
        0x200024ce:    0c92        ..      LSRS     r2,r2,#18
        0x200024d0:    1889        ..      ADDS     r1,r1,r2
        0x200024d2:    6181        .a      STR      r1,[r0,#0x18]
        0x200024d4:    4770        pG      BX       lr
        0x200024d6:    46c0        .F      MOV      r8,r8
    dma_set_dst_handshake_if
        0x200024d8:    0049        I.      LSLS     r1,r1,#1
        0x200024da:    4be1        .K      LDR      r3,[pc,#900] ; [0x20002860] = 0x200056b4
        0x200024dc:    5a59        YZ      LDRH     r1,[r3,r1]
        0x200024de:    1808        ..      ADDS     r0,r1,r0
        0x200024e0:    6c41        Al      LDR      r1,[r0,#0x44]
        0x200024e2:    6c03        .l      LDR      r3,[r0,#0x40]
        0x200024e4:    6403        .d      STR      r3,[r0,#0x40]
        0x200024e6:    230f        .#      MOVS     r3,#0xf
        0x200024e8:    02db        ..      LSLS     r3,r3,#11
        0x200024ea:    4399        .C      BICS     r1,r1,r3
        0x200024ec:    0712        ..      LSLS     r2,r2,#28
        0x200024ee:    0c52        R.      LSRS     r2,r2,#17
        0x200024f0:    1889        ..      ADDS     r1,r1,r2
        0x200024f2:    6441        Ad      STR      r1,[r0,#0x44]
        0x200024f4:    4770        pG      BX       lr
        0x200024f6:    46c0        .F      MOV      r8,r8
    dma_set_dst_handshake_polarity
        0x200024f8:    0049        I.      LSLS     r1,r1,#1
        0x200024fa:    4bd9        .K      LDR      r3,[pc,#868] ; [0x20002860] = 0x200056b4
        0x200024fc:    5a59        YZ      LDRH     r1,[r3,r1]
        0x200024fe:    1808        ..      ADDS     r0,r1,r0
        0x20002500:    6c01        .l      LDR      r1,[r0,#0x40]
        0x20002502:    6c43        Cl      LDR      r3,[r0,#0x44]
        0x20002504:    6443        Cd      STR      r3,[r0,#0x44]
        0x20002506:    2301        .#      MOVS     r3,#1
        0x20002508:    049b        ..      LSLS     r3,r3,#18
        0x2000250a:    4399        .C      BICS     r1,r1,r3
        0x2000250c:    07d2        ..      LSLS     r2,r2,#31
        0x2000250e:    0b52        R.      LSRS     r2,r2,#13
        0x20002510:    1889        ..      ADDS     r1,r1,r2
        0x20002512:    6401        .d      STR      r1,[r0,#0x40]
        0x20002514:    4770        pG      BX       lr
        0x20002516:    46c0        .F      MOV      r8,r8
    dma_set_dst_handshake_type
        0x20002518:    0049        I.      LSLS     r1,r1,#1
        0x2000251a:    4bd1        .K      LDR      r3,[pc,#836] ; [0x20002860] = 0x200056b4
        0x2000251c:    5a59        YZ      LDRH     r1,[r3,r1]
        0x2000251e:    1808        ..      ADDS     r0,r1,r0
        0x20002520:    6c01        .l      LDR      r1,[r0,#0x40]
        0x20002522:    6c43        Cl      LDR      r3,[r0,#0x44]
        0x20002524:    6443        Cd      STR      r3,[r0,#0x44]
        0x20002526:    2301        .#      MOVS     r3,#1
        0x20002528:    029b        ..      LSLS     r3,r3,#10
        0x2000252a:    4399        .C      BICS     r1,r1,r3
        0x2000252c:    07d2        ..      LSLS     r2,r2,#31
        0x2000252e:    0d52        R.      LSRS     r2,r2,#21
        0x20002530:    1889        ..      ADDS     r1,r1,r2
        0x20002532:    6401        .d      STR      r1,[r0,#0x40]
        0x20002534:    4770        pG      BX       lr
        0x20002536:    46c0        .F      MOV      r8,r8
    dma_set_dst_linked_list_en
        0x20002538:    0049        I.      LSLS     r1,r1,#1
        0x2000253a:    4bc9        .K      LDR      r3,[pc,#804] ; [0x20002860] = 0x200056b4
        0x2000253c:    5a59        YZ      LDRH     r1,[r3,r1]
        0x2000253e:    1808        ..      ADDS     r0,r1,r0
        0x20002540:    6981        .i      LDR      r1,[r0,#0x18]
        0x20002542:    69c3        .i      LDR      r3,[r0,#0x1c]
        0x20002544:    61c3        .a      STR      r3,[r0,#0x1c]
        0x20002546:    2301        .#      MOVS     r3,#1
        0x20002548:    06db        ..      LSLS     r3,r3,#27
        0x2000254a:    4399        .C      BICS     r1,r1,r3
        0x2000254c:    07d2        ..      LSLS     r2,r2,#31
        0x2000254e:    0912        ..      LSRS     r2,r2,#4
        0x20002550:    1889        ..      ADDS     r1,r1,r2
        0x20002552:    6181        .a      STR      r1,[r0,#0x18]
        0x20002554:    4770        pG      BX       lr
        0x20002556:    46c0        .F      MOV      r8,r8
    dma_set_dst_reload_en
        0x20002558:    0049        I.      LSLS     r1,r1,#1
        0x2000255a:    4bc1        .K      LDR      r3,[pc,#772] ; [0x20002860] = 0x200056b4
        0x2000255c:    5a59        YZ      LDRH     r1,[r3,r1]
        0x2000255e:    1808        ..      ADDS     r0,r1,r0
        0x20002560:    6c01        .l      LDR      r1,[r0,#0x40]
        0x20002562:    6c43        Cl      LDR      r3,[r0,#0x44]
        0x20002564:    6443        Cd      STR      r3,[r0,#0x44]
        0x20002566:    2301        .#      MOVS     r3,#1
        0x20002568:    07db        ..      LSLS     r3,r3,#31
        0x2000256a:    4399        .C      BICS     r1,r1,r3
        0x2000256c:    07d2        ..      LSLS     r2,r2,#31
        0x2000256e:    1889        ..      ADDS     r1,r1,r2
        0x20002570:    6401        .d      STR      r1,[r0,#0x40]
        0x20002572:    4770        pG      BX       lr
    dma_set_dst_scatter_cnt
        0x20002574:    0049        I.      LSLS     r1,r1,#1
        0x20002576:    4bba        .K      LDR      r3,[pc,#744] ; [0x20002860] = 0x200056b4
        0x20002578:    5a59        YZ      LDRH     r1,[r3,r1]
        0x2000257a:    1808        ..      ADDS     r0,r1,r0
        0x2000257c:    6d01        .m      LDR      r1,[r0,#0x50]
        0x2000257e:    6d43        Cm      LDR      r3,[r0,#0x54]
        0x20002580:    6543        Ce      STR      r3,[r0,#0x54]
        0x20002582:    4b75        uK      LDR      r3,[pc,#468] ; [0x20002758] = 0xfffff
        0x20002584:    400b        .@      ANDS     r3,r3,r1
        0x20002586:    0511        ..      LSLS     r1,r2,#20
        0x20002588:    1859        Y.      ADDS     r1,r3,r1
        0x2000258a:    6501        .e      STR      r1,[r0,#0x50]
        0x2000258c:    4770        pG      BX       lr
        0x2000258e:    46c0        .F      MOV      r8,r8
    dma_set_dst_scatter_en
        0x20002590:    0049        I.      LSLS     r1,r1,#1
        0x20002592:    4bb3        .K      LDR      r3,[pc,#716] ; [0x20002860] = 0x200056b4
        0x20002594:    5a59        YZ      LDRH     r1,[r3,r1]
        0x20002596:    1808        ..      ADDS     r0,r1,r0
        0x20002598:    6981        .i      LDR      r1,[r0,#0x18]
        0x2000259a:    69c3        .i      LDR      r3,[r0,#0x1c]
        0x2000259c:    61c3        .a      STR      r3,[r0,#0x1c]
        0x2000259e:    2301        .#      MOVS     r3,#1
        0x200025a0:    049b        ..      LSLS     r3,r3,#18
        0x200025a2:    4399        .C      BICS     r1,r1,r3
        0x200025a4:    07d2        ..      LSLS     r2,r2,#31
        0x200025a6:    0b52        R.      LSRS     r2,r2,#13
        0x200025a8:    1889        ..      ADDS     r1,r1,r2
        0x200025aa:    6181        .a      STR      r1,[r0,#0x18]
        0x200025ac:    4770        pG      BX       lr
        0x200025ae:    46c0        .F      MOV      r8,r8
    dma_set_dst_scatter_interval
        0x200025b0:    0049        I.      LSLS     r1,r1,#1
        0x200025b2:    4bab        .K      LDR      r3,[pc,#684] ; [0x20002860] = 0x200056b4
        0x200025b4:    5a59        YZ      LDRH     r1,[r3,r1]
        0x200025b6:    1808        ..      ADDS     r0,r1,r0
        0x200025b8:    6d01        .m      LDR      r1,[r0,#0x50]
        0x200025ba:    6d43        Cm      LDR      r3,[r0,#0x54]
        0x200025bc:    6543        Ce      STR      r3,[r0,#0x54]
        0x200025be:    4b66        fK      LDR      r3,[pc,#408] ; [0x20002758] = 0xfffff
        0x200025c0:    4013        .@      ANDS     r3,r3,r2
        0x200025c2:    4a66        fJ      LDR      r2,[pc,#408] ; [0x2000275c] = 0xfff00000
        0x200025c4:    400a        .@      ANDS     r2,r2,r1
        0x200025c6:    18d1        ..      ADDS     r1,r2,r3
        0x200025c8:    6501        .e      STR      r1,[r0,#0x50]
        0x200025ca:    4770        pG      BX       lr
    dma_set_dst_status_addr
        0x200025cc:    0049        I.      LSLS     r1,r1,#1
        0x200025ce:    4ba4        .K      LDR      r3,[pc,#656] ; [0x20002860] = 0x200056b4
        0x200025d0:    5a59        YZ      LDRH     r1,[r3,r1]
        0x200025d2:    1808        ..      ADDS     r0,r1,r0
        0x200025d4:    6b81        .k      LDR      r1,[r0,#0x38]
        0x200025d6:    6bc1        .k      LDR      r1,[r0,#0x3c]
        0x200025d8:    63c1        .c      STR      r1,[r0,#0x3c]
        0x200025da:    6382        .c      STR      r2,[r0,#0x38]
        0x200025dc:    4770        pG      BX       lr
        0x200025de:    46c0        .F      MOV      r8,r8
    dma_set_dst_status_update_en
        0x200025e0:    0049        I.      LSLS     r1,r1,#1
        0x200025e2:    4b9f        .K      LDR      r3,[pc,#636] ; [0x20002860] = 0x200056b4
        0x200025e4:    5a59        YZ      LDRH     r1,[r3,r1]
        0x200025e6:    1808        ..      ADDS     r0,r1,r0
        0x200025e8:    6c41        Al      LDR      r1,[r0,#0x44]
        0x200025ea:    6c03        .l      LDR      r3,[r0,#0x40]
        0x200025ec:    6403        .d      STR      r3,[r0,#0x40]
        0x200025ee:    2320         #      MOVS     r3,#0x20
        0x200025f0:    4399        .C      BICS     r1,r1,r3
        0x200025f2:    07d2        ..      LSLS     r2,r2,#31
        0x200025f4:    0e92        ..      LSRS     r2,r2,#26
        0x200025f6:    1889        ..      ADDS     r1,r1,r2
        0x200025f8:    6441        Ad      STR      r1,[r0,#0x44]
        0x200025fa:    4770        pG      BX       lr
    dma_set_dst_tr_width
        0x200025fc:    0049        I.      LSLS     r1,r1,#1
        0x200025fe:    4b98        .K      LDR      r3,[pc,#608] ; [0x20002860] = 0x200056b4
        0x20002600:    5a59        YZ      LDRH     r1,[r3,r1]
        0x20002602:    1808        ..      ADDS     r0,r1,r0
        0x20002604:    6981        .i      LDR      r1,[r0,#0x18]
        0x20002606:    69c3        .i      LDR      r3,[r0,#0x1c]
        0x20002608:    61c3        .a      STR      r3,[r0,#0x1c]
        0x2000260a:    230e        .#      MOVS     r3,#0xe
        0x2000260c:    4399        .C      BICS     r1,r1,r3
        0x2000260e:    0752        R.      LSLS     r2,r2,#29
        0x20002610:    0f12        ..      LSRS     r2,r2,#28
        0x20002612:    1889        ..      ADDS     r1,r1,r2
        0x20002614:    6181        .a      STR      r1,[r0,#0x18]
        0x20002616:    4770        pG      BX       lr
    dma_set_fifo_mode
        0x20002618:    0049        I.      LSLS     r1,r1,#1
        0x2000261a:    4b91        .K      LDR      r3,[pc,#580] ; [0x20002860] = 0x200056b4
        0x2000261c:    5a59        YZ      LDRH     r1,[r3,r1]
        0x2000261e:    1808        ..      ADDS     r0,r1,r0
        0x20002620:    6c41        Al      LDR      r1,[r0,#0x44]
        0x20002622:    6c03        .l      LDR      r3,[r0,#0x40]
        0x20002624:    6403        .d      STR      r3,[r0,#0x40]
        0x20002626:    2302        .#      MOVS     r3,#2
        0x20002628:    4399        .C      BICS     r1,r1,r3
        0x2000262a:    07d2        ..      LSLS     r2,r2,#31
        0x2000262c:    0f92        ..      LSRS     r2,r2,#30
        0x2000262e:    1889        ..      ADDS     r1,r1,r2
        0x20002630:    6441        Ad      STR      r1,[r0,#0x44]
        0x20002632:    4770        pG      BX       lr
    dma_set_flow_control_mode
        0x20002634:    0049        I.      LSLS     r1,r1,#1
        0x20002636:    4b8a        .K      LDR      r3,[pc,#552] ; [0x20002860] = 0x200056b4
        0x20002638:    5a59        YZ      LDRH     r1,[r3,r1]
        0x2000263a:    1808        ..      ADDS     r0,r1,r0
        0x2000263c:    6c41        Al      LDR      r1,[r0,#0x44]
        0x2000263e:    6c03        .l      LDR      r3,[r0,#0x40]
        0x20002640:    6403        .d      STR      r3,[r0,#0x40]
        0x20002642:    2301        .#      MOVS     r3,#1
        0x20002644:    401a        .@      ANDS     r2,r2,r3
        0x20002646:    4399        .C      BICS     r1,r1,r3
        0x20002648:    1889        ..      ADDS     r1,r1,r2
        0x2000264a:    6441        Ad      STR      r1,[r0,#0x44]
        0x2000264c:    4770        pG      BX       lr
        0x2000264e:    46c0        .F      MOV      r8,r8
    $d.137
    __arm_cp.68_0
        0x20002650:    200056b4    .V.     DCD    536893108
    $t.28
    dma_set_flowctrl
        0x20002654:    0049        I.      LSLS     r1,r1,#1
        0x20002656:    4b82        .K      LDR      r3,[pc,#520] ; [0x20002860] = 0x200056b4
        0x20002658:    5a59        YZ      LDRH     r1,[r3,r1]
        0x2000265a:    1808        ..      ADDS     r0,r1,r0
        0x2000265c:    6981        .i      LDR      r1,[r0,#0x18]
        0x2000265e:    69c3        .i      LDR      r3,[r0,#0x1c]
        0x20002660:    61c3        .a      STR      r3,[r0,#0x1c]
        0x20002662:    2307        .#      MOVS     r3,#7
        0x20002664:    051b        ..      LSLS     r3,r3,#20
        0x20002666:    4399        .C      BICS     r1,r1,r3
        0x20002668:    0752        R.      LSLS     r2,r2,#29
        0x2000266a:    0a52        R.      LSRS     r2,r2,#9
        0x2000266c:    1889        ..      ADDS     r1,r1,r2
        0x2000266e:    6181        .a      STR      r1,[r0,#0x18]
        0x20002670:    4770        pG      BX       lr
        0x20002672:    46c0        .F      MOV      r8,r8
    dma_set_int_en
        0x20002674:    0049        I.      LSLS     r1,r1,#1
        0x20002676:    4b7a        zK      LDR      r3,[pc,#488] ; [0x20002860] = 0x200056b4
        0x20002678:    5a59        YZ      LDRH     r1,[r3,r1]
        0x2000267a:    1808        ..      ADDS     r0,r1,r0
        0x2000267c:    6981        .i      LDR      r1,[r0,#0x18]
        0x2000267e:    69c3        .i      LDR      r3,[r0,#0x1c]
        0x20002680:    61c3        .a      STR      r3,[r0,#0x1c]
        0x20002682:    2301        .#      MOVS     r3,#1
        0x20002684:    401a        .@      ANDS     r2,r2,r3
        0x20002686:    4399        .C      BICS     r1,r1,r3
        0x20002688:    1889        ..      ADDS     r1,r1,r2
        0x2000268a:    6181        .a      STR      r1,[r0,#0x18]
        0x2000268c:    4770        pG      BX       lr
        0x2000268e:    46c0        .F      MOV      r8,r8
    dma_set_linked_list_loc
        0x20002690:    0049        I.      LSLS     r1,r1,#1
        0x20002692:    4b73        sK      LDR      r3,[pc,#460] ; [0x20002860] = 0x200056b4
        0x20002694:    5a59        YZ      LDRH     r1,[r3,r1]
        0x20002696:    1808        ..      ADDS     r0,r1,r0
        0x20002698:    6901        .i      LDR      r1,[r0,#0x10]
        0x2000269a:    6943        Ci      LDR      r3,[r0,#0x14]
        0x2000269c:    6143        Ca      STR      r3,[r0,#0x14]
        0x2000269e:    2303        .#      MOVS     r3,#3
        0x200026a0:    439a        .C      BICS     r2,r2,r3
        0x200026a2:    4019        .@      ANDS     r1,r1,r3
        0x200026a4:    1889        ..      ADDS     r1,r1,r2
        0x200026a6:    6101        .a      STR      r1,[r0,#0x10]
        0x200026a8:    4770        pG      BX       lr
        0x200026aa:    46c0        .F      MOV      r8,r8
    dma_set_src_addr
        0x200026ac:    b510        ..      PUSH     {r4,lr}
        0x200026ae:    0049        I.      LSLS     r1,r1,#1
        0x200026b0:    4b6b        kK      LDR      r3,[pc,#428] ; [0x20002860] = 0x200056b4
        0x200026b2:    5a59        YZ      LDRH     r1,[r3,r1]
        0x200026b4:    580b        .X      LDR      r3,[r1,r0]
        0x200026b6:    180b        ..      ADDS     r3,r1,r0
        0x200026b8:    685c        \h      LDR      r4,[r3,#4]
        0x200026ba:    500a        .P      STR      r2,[r1,r0]
        0x200026bc:    605c        \`      STR      r4,[r3,#4]
        0x200026be:    bd10        ..      POP      {r4,pc}
    dma_set_src_addr_inc
        0x200026c0:    0049        I.      LSLS     r1,r1,#1
        0x200026c2:    4b67        gK      LDR      r3,[pc,#412] ; [0x20002860] = 0x200056b4
        0x200026c4:    5a59        YZ      LDRH     r1,[r3,r1]
        0x200026c6:    1808        ..      ADDS     r0,r1,r0
        0x200026c8:    6981        .i      LDR      r1,[r0,#0x18]
        0x200026ca:    69c3        .i      LDR      r3,[r0,#0x1c]
        0x200026cc:    61c3        .a      STR      r3,[r0,#0x1c]
        0x200026ce:    2303        .#      MOVS     r3,#3
        0x200026d0:    025b        [.      LSLS     r3,r3,#9
        0x200026d2:    4399        .C      BICS     r1,r1,r3
        0x200026d4:    0792        ..      LSLS     r2,r2,#30
        0x200026d6:    0d52        R.      LSRS     r2,r2,#21
        0x200026d8:    1889        ..      ADDS     r1,r1,r2
        0x200026da:    6181        .a      STR      r1,[r0,#0x18]
        0x200026dc:    4770        pG      BX       lr
        0x200026de:    46c0        .F      MOV      r8,r8
    dma_set_src_burst_length
        0x200026e0:    0049        I.      LSLS     r1,r1,#1
        0x200026e2:    4b5f        _K      LDR      r3,[pc,#380] ; [0x20002860] = 0x200056b4
        0x200026e4:    5a59        YZ      LDRH     r1,[r3,r1]
        0x200026e6:    1808        ..      ADDS     r0,r1,r0
        0x200026e8:    6981        .i      LDR      r1,[r0,#0x18]
        0x200026ea:    69c3        .i      LDR      r3,[r0,#0x1c]
        0x200026ec:    61c3        .a      STR      r3,[r0,#0x1c]
        0x200026ee:    2307        .#      MOVS     r3,#7
        0x200026f0:    039b        ..      LSLS     r3,r3,#14
        0x200026f2:    4399        .C      BICS     r1,r1,r3
        0x200026f4:    0752        R.      LSLS     r2,r2,#29
        0x200026f6:    0bd2        ..      LSRS     r2,r2,#15
        0x200026f8:    1889        ..      ADDS     r1,r1,r2
        0x200026fa:    6181        .a      STR      r1,[r0,#0x18]
        0x200026fc:    4770        pG      BX       lr
        0x200026fe:    46c0        .F      MOV      r8,r8
    dma_set_src_gather_cnt
        0x20002700:    0049        I.      LSLS     r1,r1,#1
        0x20002702:    4b57        WK      LDR      r3,[pc,#348] ; [0x20002860] = 0x200056b4
        0x20002704:    5a59        YZ      LDRH     r1,[r3,r1]
        0x20002706:    1808        ..      ADDS     r0,r1,r0
        0x20002708:    6c81        .l      LDR      r1,[r0,#0x48]
        0x2000270a:    6cc3        .l      LDR      r3,[r0,#0x4c]
        0x2000270c:    64c3        .d      STR      r3,[r0,#0x4c]
        0x2000270e:    4b12        .K      LDR      r3,[pc,#72] ; [0x20002758] = 0xfffff
        0x20002710:    400b        .@      ANDS     r3,r3,r1
        0x20002712:    0511        ..      LSLS     r1,r2,#20
        0x20002714:    1859        Y.      ADDS     r1,r3,r1
        0x20002716:    6481        .d      STR      r1,[r0,#0x48]
        0x20002718:    4770        pG      BX       lr
        0x2000271a:    46c0        .F      MOV      r8,r8
    dma_set_src_gather_en
        0x2000271c:    0049        I.      LSLS     r1,r1,#1
        0x2000271e:    4b50        PK      LDR      r3,[pc,#320] ; [0x20002860] = 0x200056b4
        0x20002720:    5a59        YZ      LDRH     r1,[r3,r1]
        0x20002722:    1808        ..      ADDS     r0,r1,r0
        0x20002724:    6981        .i      LDR      r1,[r0,#0x18]
        0x20002726:    69c3        .i      LDR      r3,[r0,#0x1c]
        0x20002728:    61c3        .a      STR      r3,[r0,#0x1c]
        0x2000272a:    2301        .#      MOVS     r3,#1
        0x2000272c:    045b        [.      LSLS     r3,r3,#17
        0x2000272e:    4399        .C      BICS     r1,r1,r3
        0x20002730:    07d2        ..      LSLS     r2,r2,#31
        0x20002732:    0b92        ..      LSRS     r2,r2,#14
        0x20002734:    1889        ..      ADDS     r1,r1,r2
        0x20002736:    6181        .a      STR      r1,[r0,#0x18]
        0x20002738:    4770        pG      BX       lr
        0x2000273a:    46c0        .F      MOV      r8,r8
    dma_set_src_gather_interval
        0x2000273c:    0049        I.      LSLS     r1,r1,#1
        0x2000273e:    4b48        HK      LDR      r3,[pc,#288] ; [0x20002860] = 0x200056b4
        0x20002740:    5a59        YZ      LDRH     r1,[r3,r1]
        0x20002742:    1808        ..      ADDS     r0,r1,r0
        0x20002744:    6c81        .l      LDR      r1,[r0,#0x48]
        0x20002746:    6cc3        .l      LDR      r3,[r0,#0x4c]
        0x20002748:    64c3        .d      STR      r3,[r0,#0x4c]
        0x2000274a:    4b03        .K      LDR      r3,[pc,#12] ; [0x20002758] = 0xfffff
        0x2000274c:    4013        .@      ANDS     r3,r3,r2
        0x2000274e:    4a03        .J      LDR      r2,[pc,#12] ; [0x2000275c] = 0xfff00000
        0x20002750:    400a        .@      ANDS     r2,r2,r1
        0x20002752:    18d1        ..      ADDS     r1,r2,r3
        0x20002754:    6481        .d      STR      r1,[r0,#0x48]
        0x20002756:    4770        pG      BX       lr
    $d.69
    __arm_cp.34_1
        0x20002758:    000fffff    ....    DCD    1048575
    __arm_cp.34_2
        0x2000275c:    fff00000    ....    DCD    4293918720
    $t.112
    dma_set_src_handshake_if
        0x20002760:    0049        I.      LSLS     r1,r1,#1
        0x20002762:    4b3f        ?K      LDR      r3,[pc,#252] ; [0x20002860] = 0x200056b4
        0x20002764:    5a59        YZ      LDRH     r1,[r3,r1]
        0x20002766:    1808        ..      ADDS     r0,r1,r0
        0x20002768:    6c41        Al      LDR      r1,[r0,#0x44]
        0x2000276a:    6c03        .l      LDR      r3,[r0,#0x40]
        0x2000276c:    6403        .d      STR      r3,[r0,#0x40]
        0x2000276e:    230f        .#      MOVS     r3,#0xf
        0x20002770:    01db        ..      LSLS     r3,r3,#7
        0x20002772:    4399        .C      BICS     r1,r1,r3
        0x20002774:    0712        ..      LSLS     r2,r2,#28
        0x20002776:    0d52        R.      LSRS     r2,r2,#21
        0x20002778:    1889        ..      ADDS     r1,r1,r2
        0x2000277a:    6441        Ad      STR      r1,[r0,#0x44]
        0x2000277c:    4770        pG      BX       lr
        0x2000277e:    46c0        .F      MOV      r8,r8
    dma_set_src_handshake_polarity
        0x20002780:    0049        I.      LSLS     r1,r1,#1
        0x20002782:    4b37        7K      LDR      r3,[pc,#220] ; [0x20002860] = 0x200056b4
        0x20002784:    5a59        YZ      LDRH     r1,[r3,r1]
        0x20002786:    1808        ..      ADDS     r0,r1,r0
        0x20002788:    6c01        .l      LDR      r1,[r0,#0x40]
        0x2000278a:    6c43        Cl      LDR      r3,[r0,#0x44]
        0x2000278c:    6443        Cd      STR      r3,[r0,#0x44]
        0x2000278e:    2301        .#      MOVS     r3,#1
        0x20002790:    04db        ..      LSLS     r3,r3,#19
        0x20002792:    4399        .C      BICS     r1,r1,r3
        0x20002794:    07d2        ..      LSLS     r2,r2,#31
        0x20002796:    0b12        ..      LSRS     r2,r2,#12
        0x20002798:    1889        ..      ADDS     r1,r1,r2
        0x2000279a:    6401        .d      STR      r1,[r0,#0x40]
        0x2000279c:    4770        pG      BX       lr
        0x2000279e:    46c0        .F      MOV      r8,r8
    dma_set_src_handshake_type
        0x200027a0:    0049        I.      LSLS     r1,r1,#1
        0x200027a2:    4b2f        /K      LDR      r3,[pc,#188] ; [0x20002860] = 0x200056b4
        0x200027a4:    5a59        YZ      LDRH     r1,[r3,r1]
        0x200027a6:    1808        ..      ADDS     r0,r1,r0
        0x200027a8:    6c01        .l      LDR      r1,[r0,#0x40]
        0x200027aa:    6c43        Cl      LDR      r3,[r0,#0x44]
        0x200027ac:    6443        Cd      STR      r3,[r0,#0x44]
        0x200027ae:    2301        .#      MOVS     r3,#1
        0x200027b0:    02db        ..      LSLS     r3,r3,#11
        0x200027b2:    4399        .C      BICS     r1,r1,r3
        0x200027b4:    07d2        ..      LSLS     r2,r2,#31
        0x200027b6:    0d12        ..      LSRS     r2,r2,#20
        0x200027b8:    1889        ..      ADDS     r1,r1,r2
        0x200027ba:    6401        .d      STR      r1,[r0,#0x40]
        0x200027bc:    4770        pG      BX       lr
        0x200027be:    46c0        .F      MOV      r8,r8
    $d.105
    __arm_cp.52_0
        0x200027c0:    200056b4    .V.     DCD    536893108
    $t.12
    dma_set_src_linked_list_en
        0x200027c4:    0049        I.      LSLS     r1,r1,#1
        0x200027c6:    4b26        &K      LDR      r3,[pc,#152] ; [0x20002860] = 0x200056b4
        0x200027c8:    5a59        YZ      LDRH     r1,[r3,r1]
        0x200027ca:    1808        ..      ADDS     r0,r1,r0
        0x200027cc:    6981        .i      LDR      r1,[r0,#0x18]
        0x200027ce:    69c3        .i      LDR      r3,[r0,#0x1c]
        0x200027d0:    61c3        .a      STR      r3,[r0,#0x1c]
        0x200027d2:    2301        .#      MOVS     r3,#1
        0x200027d4:    071b        ..      LSLS     r3,r3,#28
        0x200027d6:    4399        .C      BICS     r1,r1,r3
        0x200027d8:    07d2        ..      LSLS     r2,r2,#31
        0x200027da:    08d2        ..      LSRS     r2,r2,#3
        0x200027dc:    1889        ..      ADDS     r1,r1,r2
        0x200027de:    6181        .a      STR      r1,[r0,#0x18]
        0x200027e0:    4770        pG      BX       lr
        0x200027e2:    46c0        .F      MOV      r8,r8
    $d.13
    __arm_cp.6_0
        0x200027e4:    200056b4    .V.     DCD    536893108
    $t.144
    dma_set_src_realod_en
        0x200027e8:    0049        I.      LSLS     r1,r1,#1
        0x200027ea:    4b1d        .K      LDR      r3,[pc,#116] ; [0x20002860] = 0x200056b4
        0x200027ec:    5a59        YZ      LDRH     r1,[r3,r1]
        0x200027ee:    1808        ..      ADDS     r0,r1,r0
        0x200027f0:    6c01        .l      LDR      r1,[r0,#0x40]
        0x200027f2:    6c43        Cl      LDR      r3,[r0,#0x44]
        0x200027f4:    6443        Cd      STR      r3,[r0,#0x44]
        0x200027f6:    2301        .#      MOVS     r3,#1
        0x200027f8:    079b        ..      LSLS     r3,r3,#30
        0x200027fa:    4399        .C      BICS     r1,r1,r3
        0x200027fc:    07d2        ..      LSLS     r2,r2,#31
        0x200027fe:    0852        R.      LSRS     r2,r2,#1
        0x20002800:    1889        ..      ADDS     r1,r1,r2
        0x20002802:    6401        .d      STR      r1,[r0,#0x40]
        0x20002804:    4770        pG      BX       lr
        0x20002806:    46c0        .F      MOV      r8,r8
    $d.145
    __arm_cp.72_0
        0x20002808:    200056b4    .V.     DCD    536893108
    $t.88
    dma_set_src_status_addr
        0x2000280c:    0049        I.      LSLS     r1,r1,#1
        0x2000280e:    4b14        .K      LDR      r3,[pc,#80] ; [0x20002860] = 0x200056b4
        0x20002810:    5a59        YZ      LDRH     r1,[r3,r1]
        0x20002812:    1808        ..      ADDS     r0,r1,r0
        0x20002814:    6b01        .k      LDR      r1,[r0,#0x30]
        0x20002816:    6b41        Ak      LDR      r1,[r0,#0x34]
        0x20002818:    6341        Ac      STR      r1,[r0,#0x34]
        0x2000281a:    6302        .c      STR      r2,[r0,#0x30]
        0x2000281c:    4770        pG      BX       lr
        0x2000281e:    46c0        .F      MOV      r8,r8
    $d.89
    __arm_cp.44_0
        0x20002820:    200056b4    .V.     DCD    536893108
    $t.84
    dma_set_src_status_update_en
        0x20002824:    0049        I.      LSLS     r1,r1,#1
        0x20002826:    4b0e        .K      LDR      r3,[pc,#56] ; [0x20002860] = 0x200056b4
        0x20002828:    5a59        YZ      LDRH     r1,[r3,r1]
        0x2000282a:    1808        ..      ADDS     r0,r1,r0
        0x2000282c:    6c41        Al      LDR      r1,[r0,#0x44]
        0x2000282e:    6c03        .l      LDR      r3,[r0,#0x40]
        0x20002830:    6403        .d      STR      r3,[r0,#0x40]
        0x20002832:    2340        @#      MOVS     r3,#0x40
        0x20002834:    4399        .C      BICS     r1,r1,r3
        0x20002836:    07d2        ..      LSLS     r2,r2,#31
        0x20002838:    0e52        R.      LSRS     r2,r2,#25
        0x2000283a:    1889        ..      ADDS     r1,r1,r2
        0x2000283c:    6441        Ad      STR      r1,[r0,#0x44]
        0x2000283e:    4770        pG      BX       lr
    $d.85
    __arm_cp.42_0
        0x20002840:    200056b4    .V.     DCD    536893108
    $t.48
    dma_set_src_tr_width
        0x20002844:    0049        I.      LSLS     r1,r1,#1
        0x20002846:    4b06        .K      LDR      r3,[pc,#24] ; [0x20002860] = 0x200056b4
        0x20002848:    5a59        YZ      LDRH     r1,[r3,r1]
        0x2000284a:    1808        ..      ADDS     r0,r1,r0
        0x2000284c:    6981        .i      LDR      r1,[r0,#0x18]
        0x2000284e:    69c3        .i      LDR      r3,[r0,#0x1c]
        0x20002850:    61c3        .a      STR      r3,[r0,#0x1c]
        0x20002852:    2370        p#      MOVS     r3,#0x70
        0x20002854:    4399        .C      BICS     r1,r1,r3
        0x20002856:    0752        R.      LSLS     r2,r2,#29
        0x20002858:    0e52        R.      LSRS     r2,r2,#25
        0x2000285a:    1889        ..      ADDS     r1,r1,r2
        0x2000285c:    6181        .a      STR      r1,[r0,#0x18]
        0x2000285e:    4770        pG      BX       lr
    $d.49
    __arm_cp.24_0
        0x20002860:    200056b4    .V.     DCD    536893108
    $t
    dma_setconfig
        0x20002864:    b5f0        ..      PUSH     {r4-r7,lr}
        0x20002866:    b081        ..      SUB      sp,sp,#4
        0x20002868:    461c        .F      MOV      r4,r3
        0x2000286a:    4615        .F      MOV      r5,r2
        0x2000286c:    460a        .F      MOV      r2,r1
        0x2000286e:    c8c0        ..      LDM      r0!,{r6,r7}
        0x20002870:    4630        0F      MOV      r0,r6
        0x20002872:    4639        9F      MOV      r1,r7
        0x20002874:    f7ffff1a    ....    BL       dma_set_src_addr ; 0x200026ac
        0x20002878:    4630        0F      MOV      r0,r6
        0x2000287a:    4639        9F      MOV      r1,r7
        0x2000287c:    462a        *F      MOV      r2,r5
        0x2000287e:    f7fffe01    ....    BL       dma_set_dst_addr ; 0x20002484
        0x20002882:    4630        0F      MOV      r0,r6
        0x20002884:    4639        9F      MOV      r1,r7
        0x20002886:    4622        "F      MOV      r2,r4
        0x20002888:    f7fffddc    ....    BL       dma_set_block_transfer_size ; 0x20002444
        0x2000288c:    b001        ..      ADD      sp,sp,#4
        0x2000288e:    bdf0        ..      POP      {r4-r7,pc}
    dualtimer_get_default_config
        0x20002890:    2100        .!      MOVS     r1,#0
        0x20002892:    4a02        .J      LDR      r2,[pc,#8] ; [0x2000289c] = 0x1000102
        0x20002894:    6002        .`      STR      r2,[r0,#0]
        0x20002896:    6041        A`      STR      r1,[r0,#4]
        0x20002898:    4770        pG      BX       lr
        0x2000289a:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.2_0
        0x2000289c:    01000102    ....    DCD    16777474
    $t
    dualtimer_get_value
        0x200028a0:    00c0        ..      LSLS     r0,r0,#3
        0x200028a2:    4923        #I      LDR      r1,[pc,#140] ; [0x20002930] = 0x200058a8
        0x200028a4:    1808        ..      ADDS     r0,r1,r0
        0x200028a6:    6840        @h      LDR      r0,[r0,#4]
        0x200028a8:    6840        @h      LDR      r0,[r0,#4]
        0x200028aa:    4770        pG      BX       lr
    dualtimer_hdl_proc
        0x200028ac:    b510        ..      PUSH     {r4,lr}
        0x200028ae:    4c20         L      LDR      r4,[pc,#128] ; [0x20002930] = 0x200058a8
        0x200028b0:    6860        `h      LDR      r0,[r4,#4]
        0x200028b2:    6941        Ai      LDR      r1,[r0,#0x14]
        0x200028b4:    2900        .)      CMP      r1,#0
        0x200028b6:    d005        ..      BEQ      0x200028c4 ; dualtimer_hdl_proc + 24
        0x200028b8:    2101        .!      MOVS     r1,#1
        0x200028ba:    60c1        .`      STR      r1,[r0,#0xc]
        0x200028bc:    6820         h      LDR      r0,[r4,#0]
        0x200028be:    2800        .(      CMP      r0,#0
        0x200028c0:    d000        ..      BEQ      0x200028c4 ; dualtimer_hdl_proc + 24
        0x200028c2:    4780        .G      BLX      r0
        0x200028c4:    68e0        .h      LDR      r0,[r4,#0xc]
        0x200028c6:    6941        Ai      LDR      r1,[r0,#0x14]
        0x200028c8:    2900        .)      CMP      r1,#0
        0x200028ca:    d005        ..      BEQ      0x200028d8 ; dualtimer_hdl_proc + 44
        0x200028cc:    2101        .!      MOVS     r1,#1
        0x200028ce:    60c1        .`      STR      r1,[r0,#0xc]
        0x200028d0:    68a0        .h      LDR      r0,[r4,#8]
        0x200028d2:    2800        .(      CMP      r0,#0
        0x200028d4:    d000        ..      BEQ      0x200028d8 ; dualtimer_hdl_proc + 44
        0x200028d6:    4780        .G      BLX      r0
        0x200028d8:    bd10        ..      POP      {r4,pc}
        0x200028da:    46c0        .F      MOV      r8,r8
    dualtimer_init
        0x200028dc:    b580        ..      PUSH     {r7,lr}
        0x200028de:    f002fbe5    ....    BL       sys_clk_enable_dualtimer ; 0x200050ac
        0x200028e2:    bd80        ..      POP      {r7,pc}
    dualtimer_set_config
        0x200028e4:    b510        ..      PUSH     {r4,lr}
        0x200028e6:    00c9        ..      LSLS     r1,r1,#3
        0x200028e8:    4a11        .J      LDR      r2,[pc,#68] ; [0x20002930] = 0x200058a8
        0x200028ea:    1851        Q.      ADDS     r1,r2,r1
        0x200028ec:    6849        Ih      LDR      r1,[r1,#4]
        0x200028ee:    6842        Bh      LDR      r2,[r0,#4]
        0x200028f0:    600a        .`      STR      r2,[r1,#0]
        0x200028f2:    7803        .x      LDRB     r3,[r0,#0]
        0x200028f4:    1e9c        ..      SUBS     r4,r3,#2
        0x200028f6:    4262        bB      RSBS     r2,r4,#0
        0x200028f8:    4162        bA      ADCS     r2,r2,r4
        0x200028fa:    2b00        .+      CMP      r3,#0
        0x200028fc:    d001        ..      BEQ      0x20002902 ; dualtimer_set_config + 30
        0x200028fe:    0192        ..      LSLS     r2,r2,#6
        0x20002900:    e000        ..      B        0x20002904 ; dualtimer_set_config + 32
        0x20002902:    2241        A"      MOVS     r2,#0x41
        0x20002904:    7883        .x      LDRB     r3,[r0,#2]
        0x20002906:    009b        ..      LSLS     r3,r3,#2
        0x20002908:    4313        .C      ORRS     r3,r3,r2
        0x2000290a:    78c2        .x      LDRB     r2,[r0,#3]
        0x2000290c:    07d2        ..      LSLS     r2,r2,#31
        0x2000290e:    0e92        ..      LSRS     r2,r2,#26
        0x20002910:    431a        .C      ORRS     r2,r2,r3
        0x20002912:    7840        @x      LDRB     r0,[r0,#1]
        0x20002914:    0040        @.      LSLS     r0,r0,#1
        0x20002916:    4310        .C      ORRS     r0,r0,r2
        0x20002918:    6088        .`      STR      r0,[r1,#8]
        0x2000291a:    bd10        ..      POP      {r4,pc}
    dualtimer_start
        0x2000291c:    00c0        ..      LSLS     r0,r0,#3
        0x2000291e:    4904        .I      LDR      r1,[pc,#16] ; [0x20002930] = 0x200058a8
        0x20002920:    1808        ..      ADDS     r0,r1,r0
        0x20002922:    6840        @h      LDR      r0,[r0,#4]
        0x20002924:    6881        .h      LDR      r1,[r0,#8]
        0x20002926:    2280        ."      MOVS     r2,#0x80
        0x20002928:    430a        .C      ORRS     r2,r2,r1
        0x2000292a:    6082        .`      STR      r2,[r0,#8]
        0x2000292c:    4770        pG      BX       lr
        0x2000292e:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.5_0
        0x20002930:    200058a8    .X.     DCD    536893608
    $t.6
    efuse_read_pmu_mode
        0x20002934:    480f        .H      LDR      r0,[pc,#60] ; [0x20002974] = 0x40103826
        0x20002936:    7f01        ..      LDRB     r1,[r0,#0x1c]
        0x20002938:    22fd        ."      MOVS     r2,#0xfd
        0x2000293a:    400a        .@      ANDS     r2,r2,r1
        0x2000293c:    7702        .w      STRB     r2,[r0,#0x1c]
        0x2000293e:    490e        .I      LDR      r1,[pc,#56] ; [0x20002978] = 0x40103801
        0x20002940:    2251        Q"      MOVS     r2,#0x51
        0x20002942:    700a        .p      STRB     r2,[r1,#0]
        0x20002944:    7802        .x      LDRB     r2,[r0,#0]
        0x20002946:    0792        ..      LSLS     r2,r2,#30
        0x20002948:    d5fc        ..      BPL      0x20002944 ; efuse_read_pmu_mode + 16
        0x2000294a:    7d48        H}      LDRB     r0,[r1,#0x15]
        0x2000294c:    0780        ..      LSLS     r0,r0,#30
        0x2000294e:    0fc0        ..      LSRS     r0,r0,#31
        0x20002950:    4770        pG      BX       lr
        0x20002952:    46c0        .F      MOV      r8,r8
    efuse_read_xtal_freq
        0x20002954:    4807        .H      LDR      r0,[pc,#28] ; [0x20002974] = 0x40103826
        0x20002956:    7f01        ..      LDRB     r1,[r0,#0x1c]
        0x20002958:    22fd        ."      MOVS     r2,#0xfd
        0x2000295a:    400a        .@      ANDS     r2,r2,r1
        0x2000295c:    7702        .w      STRB     r2,[r0,#0x1c]
        0x2000295e:    4906        .I      LDR      r1,[pc,#24] ; [0x20002978] = 0x40103801
        0x20002960:    2251        Q"      MOVS     r2,#0x51
        0x20002962:    700a        .p      STRB     r2,[r1,#0]
        0x20002964:    7802        .x      LDRB     r2,[r0,#0]
        0x20002966:    0792        ..      LSLS     r2,r2,#30
        0x20002968:    d5fc        ..      BPL      0x20002964 ; efuse_read_xtal_freq + 16
        0x2000296a:    7d49        I}      LDRB     r1,[r1,#0x15]
        0x2000296c:    2001        .       MOVS     r0,#1
        0x2000296e:    4008        .@      ANDS     r0,r0,r1
        0x20002970:    4770        pG      BX       lr
        0x20002972:    46c0        .F      MOV      r8,r8
    $d.5
    __arm_cp.2_0
        0x20002974:    40103826    &8.@    DCD    1074804774
    __arm_cp.2_1
        0x20002978:    40103801    .8.@    DCD    1074804737
    $t
    ferror
        0x2000297c:    2000        .       MOVS     r0,#0
        0x2000297e:    43c0        .C      MVNS     r0,r0
        0x20002980:    4770        pG      BX       lr
        0x20002982:    0000        ..      MOVS     r0,r0
    $t.34
    fft_adc_1d_fft_cfg
        0x20002984:    b5f0        ..      PUSH     {r4-r7,lr}
        0x20002986:    4c8e        .L      LDR      r4,[pc,#568] ; [0x20002bc0] = 0x40010000
        0x20002988:    6825        %h      LDR      r5,[r4,#0]
        0x2000298a:    2602        .&      MOVS     r6,#2
        0x2000298c:    43b5        .C      BICS     r5,r5,r6
        0x2000298e:    6025        %`      STR      r5,[r4,#0]
        0x20002990:    0405        ..      LSLS     r5,r0,#16
        0x20002992:    4e17        .N      LDR      r6,[pc,#92] ; [0x200029f0] = 0x7fe00000
        0x20002994:    402e        .@      ANDS     r6,r6,r5
        0x20002996:    251e        .%      MOVS     r5,#0x1e
        0x20002998:    4005        .@      ANDS     r5,r5,r0
        0x2000299a:    070f        ..      LSLS     r7,r1,#28
        0x2000299c:    0aff        ..      LSRS     r7,r7,#11
        0x2000299e:    197d        }.      ADDS     r5,r7,r5
        0x200029a0:    19ad        ..      ADDS     r5,r5,r6
        0x200029a2:    6866        fh      LDR      r6,[r4,#4]
        0x200029a4:    4f13        .O      LDR      r7,[pc,#76] ; [0x200029f4] = 0x1ffe1
        0x200029a6:    4037        7@      ANDS     r7,r7,r6
        0x200029a8:    19ed        ..      ADDS     r5,r5,r7
        0x200029aa:    6065        e`      STR      r5,[r4,#4]
        0x200029ac:    0c05        ..      LSRS     r5,r0,#16
        0x200029ae:    1e6d        m.      SUBS     r5,r5,#1
        0x200029b0:    4e62        bN      LDR      r6,[pc,#392] ; [0x20002b3c] = 0x3ff
        0x200029b2:    402e        .@      ANDS     r6,r6,r5
        0x200029b4:    0292        ..      LSLS     r2,r2,#10
        0x200029b6:    4d39        9M      LDR      r5,[pc,#228] ; [0x20002a9c] = 0xffc00
        0x200029b8:    1952        R.      ADDS     r2,r2,r5
        0x200029ba:    402a        *@      ANDS     r2,r2,r5
        0x200029bc:    1992        ..      ADDS     r2,r2,r6
        0x200029be:    60e2        .`      STR      r2,[r4,#0xc]
        0x200029c0:    0189        ..      LSLS     r1,r1,#6
        0x200029c2:    4a5f        _J      LDR      r2,[pc,#380] ; [0x20002b40] = 0xffc00000
        0x200029c4:    1889        ..      ADDS     r1,r1,r2
        0x200029c6:    4011        .@      ANDS     r1,r1,r2
        0x200029c8:    60a1        .`      STR      r1,[r4,#8]
        0x200029ca:    2103        .!      MOVS     r1,#3
        0x200029cc:    078a        ..      LSLS     r2,r1,#30
        0x200029ce:    9d05        ..      LDR      r5,[sp,#0x14]
        0x200029d0:    03ad        ..      LSLS     r5,r5,#14
        0x200029d2:    18aa        ..      ADDS     r2,r5,r2
        0x200029d4:    4dea        .M      LDR      r5,[pc,#936] ; [0x20002d80] = 0xffff0000
        0x200029d6:    4015        .@      ANDS     r5,r5,r2
        0x200029d8:    0409        ..      LSLS     r1,r1,#16
        0x200029da:    1859        Y.      ADDS     r1,r3,r1
        0x200029dc:    0889        ..      LSRS     r1,r1,#2
        0x200029de:    b289        ..      UXTH     r1,r1
        0x200029e0:    1949        I.      ADDS     r1,r1,r5
        0x200029e2:    6121        !a      STR      r1,[r4,#0x10]
        0x200029e4:    07c0        ..      LSLS     r0,r0,#31
        0x200029e6:    0f80        ..      LSRS     r0,r0,#30
        0x200029e8:    6821        !h      LDR      r1,[r4,#0]
        0x200029ea:    4301        .C      ORRS     r1,r1,r0
        0x200029ec:    6021        !`      STR      r1,[r4,#0]
        0x200029ee:    bdf0        ..      POP      {r4-r7,pc}
    $d.35
    __arm_cp.17_1
        0x200029f0:    7fe00000    ....    DCD    2145386496
    __arm_cp.17_2
        0x200029f4:    0001ffe1    ....    DCD    131041
    $t.32
    fft_adc_1d_fft_enable
        0x200029f8:    4903        .I      LDR      r1,[pc,#12] ; [0x20002a08] = 0x40010004
        0x200029fa:    680a        .h      LDR      r2,[r1,#0]
        0x200029fc:    2301        .#      MOVS     r3,#1
        0x200029fe:    439a        .C      BICS     r2,r2,r3
        0x20002a00:    1810        ..      ADDS     r0,r2,r0
        0x20002a02:    6008        .`      STR      r0,[r1,#0]
        0x20002a04:    4770        pG      BX       lr
        0x20002a06:    46c0        .F      MOV      r8,r8
    $d.33
    __arm_cp.16_0
        0x20002a08:    40010004    ...@    DCD    1073807364
    $t.38
    fft_adc_2d_fft_cfg
        0x20002a0c:    b5f0        ..      PUSH     {r4-r7,lr}
        0x20002a0e:    b081        ..      SUB      sp,sp,#4
        0x20002a10:    9300        ..      STR      r3,[sp,#0]
        0x20002a12:    4613        .F      MOV      r3,r2
        0x20002a14:    460a        .F      MOV      r2,r1
        0x20002a16:    4601        .F      MOV      r1,r0
        0x20002a18:    240f        .$      MOVS     r4,#0xf
        0x20002a1a:    0466        f.      LSLS     r6,r4,#17
        0x20002a1c:    03c4        ..      LSLS     r4,r0,#15
        0x20002a1e:    4034        4@      ANDS     r4,r4,r6
        0x20002a20:    0bc5        ..      LSRS     r5,r0,#15
        0x20002a22:    271e        .'      MOVS     r7,#0x1e
        0x20002a24:    402f        /@      ANDS     r7,r7,r5
        0x20002a26:    193f        ?.      ADDS     r7,r7,r4
        0x20002a28:    4c65        eL      LDR      r4,[pc,#404] ; [0x20002bc0] = 0x40010000
        0x20002a2a:    6860        `h      LDR      r0,[r4,#4]
        0x20002a2c:    4d1a        .M      LDR      r5,[pc,#104] ; [0x20002a98] = 0x1ffe0
        0x20002a2e:    4028        (@      ANDS     r0,r0,r5
        0x20002a30:    1838        8.      ADDS     r0,r7,r0
        0x20002a32:    1c40        @.      ADDS     r0,r0,#1
        0x20002a34:    6060        ``      STR      r0,[r4,#4]
        0x20002a36:    0208        ..      LSLS     r0,r1,#8
        0x20002a38:    4030        0@      ANDS     r0,r0,r6
        0x20002a3a:    07ce        ..      LSLS     r6,r1,#31
        0x20002a3c:    0ab6        ..      LSRS     r6,r6,#10
        0x20002a3e:    0717        ..      LSLS     r7,r2,#28
        0x20002a40:    0eff        ..      LSRS     r7,r7,#27
        0x20002a42:    19be        ..      ADDS     r6,r7,r6
        0x20002a44:    1830        0.      ADDS     r0,r6,r0
        0x20002a46:    0192        ..      LSLS     r2,r2,#6
        0x20002a48:    4e3d        =N      LDR      r6,[pc,#244] ; [0x20002b40] = 0xffc00000
        0x20002a4a:    1992        ..      ADDS     r2,r2,r6
        0x20002a4c:    4032        2@      ANDS     r2,r2,r6
        0x20002a4e:    1880        ..      ADDS     r0,r0,r2
        0x20002a50:    1c6a        j.      ADDS     r2,r5,#1
        0x20002a52:    68a5        .h      LDR      r5,[r4,#8]
        0x20002a54:    4015        .@      ANDS     r5,r5,r2
        0x20002a56:    1940        @.      ADDS     r0,r0,r5
        0x20002a58:    60a0        .`      STR      r0,[r4,#8]
        0x20002a5a:    0c18        ..      LSRS     r0,r3,#16
        0x20002a5c:    1e40        @.      SUBS     r0,r0,#1
        0x20002a5e:    4ac5        .J      LDR      r2,[pc,#788] ; [0x20002d74] = 0x3ff
        0x20002a60:    4002        .@      ANDS     r2,r2,r0
        0x20002a62:    0298        ..      LSLS     r0,r3,#10
        0x20002a64:    4bc5        .K      LDR      r3,[pc,#788] ; [0x20002d7c] = 0xffc00
        0x20002a66:    18c0        ..      ADDS     r0,r0,r3
        0x20002a68:    4018        .@      ANDS     r0,r0,r3
        0x20002a6a:    1880        ..      ADDS     r0,r0,r2
        0x20002a6c:    60e0        .`      STR      r0,[r4,#0xc]
        0x20002a6e:    2003        .       MOVS     r0,#3
        0x20002a70:    0782        ..      LSLS     r2,r0,#30
        0x20002a72:    9b06        ..      LDR      r3,[sp,#0x18]
        0x20002a74:    039b        ..      LSLS     r3,r3,#14
        0x20002a76:    189a        ..      ADDS     r2,r3,r2
        0x20002a78:    4bd8        .K      LDR      r3,[pc,#864] ; [0x20002ddc] = 0xffff0000
        0x20002a7a:    4013        .@      ANDS     r3,r3,r2
        0x20002a7c:    0400        ..      LSLS     r0,r0,#16
        0x20002a7e:    9a00        ..      LDR      r2,[sp,#0]
        0x20002a80:    1810        ..      ADDS     r0,r2,r0
        0x20002a82:    0880        ..      LSRS     r0,r0,#2
        0x20002a84:    b280        ..      UXTH     r0,r0
        0x20002a86:    18c0        ..      ADDS     r0,r0,r3
        0x20002a88:    6120         a      STR      r0,[r4,#0x10]
        0x20002a8a:    2002        .       MOVS     r0,#2
        0x20002a8c:    4008        .@      ANDS     r0,r0,r1
        0x20002a8e:    6821        !h      LDR      r1,[r4,#0]
        0x20002a90:    4301        .C      ORRS     r1,r1,r0
        0x20002a92:    6021        !`      STR      r1,[r4,#0]
        0x20002a94:    b001        ..      ADD      sp,sp,#4
        0x20002a96:    bdf0        ..      POP      {r4-r7,pc}
    $d.39
    __arm_cp.19_1
        0x20002a98:    0001ffe0    ....    DCD    131040
    __arm_cp.19_4
        0x20002a9c:    000ffc00    ....    DCD    1047552
    $t.36
    fft_adc_2d_fft_enable
        0x20002aa0:    4903        .I      LDR      r1,[pc,#12] ; [0x20002ab0] = 0x40010008
        0x20002aa2:    680a        .h      LDR      r2,[r1,#0]
        0x20002aa4:    2301        .#      MOVS     r3,#1
        0x20002aa6:    439a        .C      BICS     r2,r2,r3
        0x20002aa8:    1810        ..      ADDS     r0,r2,r0
        0x20002aaa:    6008        .`      STR      r0,[r1,#0]
        0x20002aac:    4770        pG      BX       lr
        0x20002aae:    46c0        .F      MOV      r8,r8
    $d.37
    __arm_cp.18_0
        0x20002ab0:    40010008    ...@    DCD    1073807368
    $t.30
    fft_adc_fft_addr_set
        0x20002ab4:    b510        ..      PUSH     {r4,lr}
        0x20002ab6:    4a07        .J      LDR      r2,[pc,#28] ; [0x20002ad4] = 0x40010010
        0x20002ab8:    6813        .h      LDR      r3,[r2,#0]
        0x20002aba:    2303        .#      MOVS     r3,#3
        0x20002abc:    079c        ..      LSLS     r4,r3,#30
        0x20002abe:    0389        ..      LSLS     r1,r1,#14
        0x20002ac0:    1909        ..      ADDS     r1,r1,r4
        0x20002ac2:    4cc6        .L      LDR      r4,[pc,#792] ; [0x20002ddc] = 0xffff0000
        0x20002ac4:    400c        .@      ANDS     r4,r4,r1
        0x20002ac6:    0419        ..      LSLS     r1,r3,#16
        0x20002ac8:    1840        @.      ADDS     r0,r0,r1
        0x20002aca:    0880        ..      LSRS     r0,r0,#2
        0x20002acc:    b280        ..      UXTH     r0,r0
        0x20002ace:    1820         .      ADDS     r0,r4,r0
        0x20002ad0:    6010        .`      STR      r0,[r2,#0]
        0x20002ad2:    bd10        ..      POP      {r4,pc}
    $d.31
    __arm_cp.15_0
        0x20002ad4:    40010010    ...@    DCD    1073807376
    $t.24
    fft_adc_rdat_addr_set
        0x20002ad8:    4939        9I      LDR      r1,[pc,#228] ; [0x20002bc0] = 0x40010000
        0x20002ada:    680a        .h      LDR      r2,[r1,#0]
        0x20002adc:    4b16        .K      LDR      r3,[pc,#88] ; [0x20002b38] = 0xfff0000f
        0x20002ade:    4013        .@      ANDS     r3,r3,r2
        0x20002ae0:    2203        ."      MOVS     r2,#3
        0x20002ae2:    0492        ..      LSLS     r2,r2,#18
        0x20002ae4:    0080        ..      LSLS     r0,r0,#2
        0x20002ae6:    1880        ..      ADDS     r0,r0,r2
        0x20002ae8:    4a16        .J      LDR      r2,[pc,#88] ; [0x20002b44] = 0xffff0
        0x20002aea:    4002        .@      ANDS     r2,r2,r0
        0x20002aec:    1898        ..      ADDS     r0,r3,r2
        0x20002aee:    6008        .`      STR      r0,[r1,#0]
        0x20002af0:    4770        pG      BX       lr
        0x20002af2:    46c0        .F      MOV      r8,r8
    fft_adc_rdat_cfg
        0x20002af4:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x20002af6:    4b32        2K      LDR      r3,[pc,#200] ; [0x20002bc0] = 0x40010000
        0x20002af8:    681c        .h      LDR      r4,[r3,#0]
        0x20002afa:    2502        .%      MOVS     r5,#2
        0x20002afc:    43ac        .C      BICS     r4,r4,r5
        0x20002afe:    601c        .`      STR      r4,[r3,#0]
        0x20002b00:    681c        .h      LDR      r4,[r3,#0]
        0x20002b02:    4d0d        .M      LDR      r5,[pc,#52] ; [0x20002b38] = 0xfff0000f
        0x20002b04:    4025        %@      ANDS     r5,r5,r4
        0x20002b06:    601d        .`      STR      r5,[r3,#0]
        0x20002b08:    0c04        ..      LSRS     r4,r0,#16
        0x20002b0a:    1e64        d.      SUBS     r4,r4,#1
        0x20002b0c:    4d99        .M      LDR      r5,[pc,#612] ; [0x20002d74] = 0x3ff
        0x20002b0e:    4025        %@      ANDS     r5,r5,r4
        0x20002b10:    60dd        .`      STR      r5,[r3,#0xc]
        0x20002b12:    0589        ..      LSLS     r1,r1,#22
        0x20002b14:    4c0a        .L      LDR      r4,[pc,#40] ; [0x20002b40] = 0xffc00000
        0x20002b16:    1909        ..      ADDS     r1,r1,r4
        0x20002b18:    6099        .`      STR      r1,[r3,#8]
        0x20002b1a:    07c0        ..      LSLS     r0,r0,#31
        0x20002b1c:    0f80        ..      LSRS     r0,r0,#30
        0x20002b1e:    6819        .h      LDR      r1,[r3,#0]
        0x20002b20:    4301        .C      ORRS     r1,r1,r0
        0x20002b22:    6019        .`      STR      r1,[r3,#0]
        0x20002b24:    2003        .       MOVS     r0,#3
        0x20002b26:    0480        ..      LSLS     r0,r0,#18
        0x20002b28:    0091        ..      LSLS     r1,r2,#2
        0x20002b2a:    1808        ..      ADDS     r0,r1,r0
        0x20002b2c:    4905        .I      LDR      r1,[pc,#20] ; [0x20002b44] = 0xffff0
        0x20002b2e:    4001        .@      ANDS     r1,r1,r0
        0x20002b30:    6818        .h      LDR      r0,[r3,#0]
        0x20002b32:    4308        .C      ORRS     r0,r0,r1
        0x20002b34:    6018        .`      STR      r0,[r3,#0]
        0x20002b36:    bdb0        ..      POP      {r4,r5,r7,pc}
    $d.23
    __arm_cp.11_1
        0x20002b38:    fff0000f    ....    DCD    4293918735
    __arm_cp.11_2
        0x20002b3c:    000003ff    ....    DCD    1023
    __arm_cp.11_3
        0x20002b40:    ffc00000    ....    DCD    4290772992
    __arm_cp.11_4
        0x20002b44:    000ffff0    ....    DCD    1048560
    $t.20
    fft_adc_rdat_enable
        0x20002b48:    1e41        A.      SUBS     r1,r0,#1
        0x20002b4a:    4188        .A      SBCS     r0,r0,r1
        0x20002b4c:    0080        ..      LSLS     r0,r0,#2
        0x20002b4e:    491c        .I      LDR      r1,[pc,#112] ; [0x20002bc0] = 0x40010000
        0x20002b50:    680a        .h      LDR      r2,[r1,#0]
        0x20002b52:    2304        .#      MOVS     r3,#4
        0x20002b54:    439a        .C      BICS     r2,r2,r3
        0x20002b56:    4302        .C      ORRS     r2,r2,r0
        0x20002b58:    600a        .`      STR      r2,[r1,#0]
        0x20002b5a:    4770        pG      BX       lr
    fft_adc_rdat_reg_get
        0x20002b5c:    0080        ..      LSLS     r0,r0,#2
        0x20002b5e:    4905        .I      LDR      r1,[pc,#20] ; [0x20002b74] = 0x200054e8
        0x20002b60:    5808        .X      LDR      r0,[r1,r0]
        0x20002b62:    6800        .h      LDR      r0,[r0,#0]
        0x20002b64:    4770        pG      BX       lr
        0x20002b66:    46c0        .F      MOV      r8,r8
    fft_adc_rdat_reg_set
        0x20002b68:    0080        ..      LSLS     r0,r0,#2
        0x20002b6a:    4a02        .J      LDR      r2,[pc,#8] ; [0x20002b74] = 0x200054e8
        0x20002b6c:    5810        .X      LDR      r0,[r2,r0]
        0x20002b6e:    6001        .`      STR      r1,[r0,#0]
        0x20002b70:    4770        pG      BX       lr
        0x20002b72:    46c0        .F      MOV      r8,r8
    $d.29
    __arm_cp.14_0
        0x20002b74:    200054e8    .T.     DCD    536892648
    $t.14
    fft_dc_cut_enable
        0x20002b78:    1e41        A.      SUBS     r1,r0,#1
        0x20002b7a:    4188        .A      SBCS     r0,r0,r1
        0x20002b7c:    00c0        ..      LSLS     r0,r0,#3
        0x20002b7e:    4910        .I      LDR      r1,[pc,#64] ; [0x20002bc0] = 0x40010000
        0x20002b80:    680a        .h      LDR      r2,[r1,#0]
        0x20002b82:    2308        .#      MOVS     r3,#8
        0x20002b84:    439a        .C      BICS     r2,r2,r3
        0x20002b86:    4302        .C      ORRS     r2,r2,r0
        0x20002b88:    600a        .`      STR      r2,[r1,#0]
        0x20002b8a:    4770        pG      BX       lr
    fft_dev_init
        0x20002b8c:    480c        .H      LDR      r0,[pc,#48] ; [0x20002bc0] = 0x40010000
        0x20002b8e:    6802        .h      LDR      r2,[r0,#0]
        0x20002b90:    2101        .!      MOVS     r1,#1
        0x20002b92:    438a        .C      BICS     r2,r2,r1
        0x20002b94:    6002        .`      STR      r2,[r0,#0]
        0x20002b96:    6802        .h      LDR      r2,[r0,#0]
        0x20002b98:    430a        .C      ORRS     r2,r2,r1
        0x20002b9a:    6002        .`      STR      r2,[r0,#0]
        0x20002b9c:    22ff        ."      MOVS     r2,#0xff
        0x20002b9e:    0212        ..      LSLS     r2,r2,#8
        0x20002ba0:    6b43        Ck      LDR      r3,[r0,#0x34]
        0x20002ba2:    4313        .C      ORRS     r3,r3,r2
        0x20002ba4:    6343        Cc      STR      r3,[r0,#0x34]
        0x20002ba6:    6b43        Ck      LDR      r3,[r0,#0x34]
        0x20002ba8:    4393        .C      BICS     r3,r3,r2
        0x20002baa:    6343        Cc      STR      r3,[r0,#0x34]
        0x20002bac:    6b42        Bk      LDR      r2,[r0,#0x34]
        0x20002bae:    2380        .#      MOVS     r3,#0x80
        0x20002bb0:    4313        .C      ORRS     r3,r3,r2
        0x20002bb2:    220e        ."      MOVS     r2,#0xe
        0x20002bb4:    4393        .C      BICS     r3,r3,r2
        0x20002bb6:    6343        Cc      STR      r3,[r0,#0x34]
        0x20002bb8:    0388        ..      LSLS     r0,r1,#14
        0x20002bba:    492b        +I      LDR      r1,[pc,#172] ; [0x20002c68] = 0xe000e100
        0x20002bbc:    6008        .`      STR      r0,[r1,#0]
        0x20002bbe:    4770        pG      BX       lr
    $d.1
    __arm_cp.0_0
        0x20002bc0:    40010000    ...@    DCD    1073807360
    $t
    fft_fill_this_buffer
        0x20002bc4:    b580        ..      PUSH     {r7,lr}
        0x20002bc6:    2900        .)      CMP      r1,#0
        0x20002bc8:    d00b        ..      BEQ      0x20002be2 ; fft_fill_this_buffer + 30
        0x20002bca:    2902        .)      CMP      r1,#2
        0x20002bcc:    d808        ..      BHI      0x20002be0 ; fft_fill_this_buffer + 28
        0x20002bce:    221c        ."      MOVS     r2,#0x1c
        0x20002bd0:    434a        JC      MULS     r2,r1,r2
        0x20002bd2:    4905        .I      LDR      r1,[pc,#20] ; [0x20002be8] = 0x20005b38
        0x20002bd4:    1889        ..      ADDS     r1,r1,r2
        0x20002bd6:    68c9        .h      LDR      r1,[r1,#0xc]
        0x20002bd8:    0849        I.      LSRS     r1,r1,#1
        0x20002bda:    1809        ..      ADDS     r1,r1,r0
        0x20002bdc:    f7ffff6a    ..j.    BL       fft_adc_fft_addr_set ; 0x20002ab4
        0x20002be0:    bd80        ..      POP      {r7,pc}
        0x20002be2:    f7ffff79    ..y.    BL       fft_adc_rdat_addr_set ; 0x20002ad8
        0x20002be6:    bd80        ..      POP      {r7,pc}
    $d
    __arm_cp.4_0
        0x20002be8:    20005b38    8[.     DCD    536894264
    $t.16
    fft_input_data_type_set
        0x20002bec:    495f        _I      LDR      r1,[pc,#380] ; [0x20002d6c] = 0x40010014
        0x20002bee:    680a        .h      LDR      r2,[r1,#0]
        0x20002bf0:    2304        .#      MOVS     r3,#4
        0x20002bf2:    439a        .C      BICS     r2,r2,r3
        0x20002bf4:    07c0        ..      LSLS     r0,r0,#31
        0x20002bf6:    0f40        @.      LSRS     r0,r0,#29
        0x20002bf8:    1810        ..      ADDS     r0,r2,r0
        0x20002bfa:    6008        .`      STR      r0,[r1,#0]
        0x20002bfc:    4770        pG      BX       lr
        0x20002bfe:    46c0        .F      MOV      r8,r8
    fft_irq_callback_set
        0x20002c00:    4927        'I      LDR      r1,[pc,#156] ; [0x20002ca0] = 0x20005bdc
        0x20002c02:    6008        .`      STR      r0,[r1,#0]
        0x20002c04:    4770        pG      BX       lr
        0x20002c06:    46c0        .F      MOV      r8,r8
    fft_irq_enable
        0x20002c08:    4a13        .J      LDR      r2,[pc,#76] ; [0x20002c58] = 0x40010034
        0x20002c0a:    2800        .(      CMP      r0,#0
        0x20002c0c:    d010        ..      BEQ      0x20002c30 ; fft_irq_enable + 40
        0x20002c0e:    1e4b        K.      SUBS     r3,r1,#1
        0x20002c10:    b2d9        ..      UXTB     r1,r3
        0x20002c12:    2001        .       MOVS     r0,#1
        0x20002c14:    2902        .)      CMP      r1,#2
        0x20002c16:    4601        .F      MOV      r1,r0
        0x20002c18:    d803        ..      BHI      0x20002c22 ; fft_irq_enable + 26
        0x20002c1a:    b259        Y.      SXTB     r1,r3
        0x20002c1c:    0089        ..      LSLS     r1,r1,#2
        0x20002c1e:    a30f        ..      ADR      r3,{pc}+0x3e ; 0x20002c5c
        0x20002c20:    5859        YX      LDR      r1,[r3,r1]
        0x20002c22:    6813        .h      LDR      r3,[r2,#0]
        0x20002c24:    430b        .C      ORRS     r3,r3,r1
        0x20002c26:    6013        .`      STR      r3,[r2,#0]
        0x20002c28:    0380        ..      LSLS     r0,r0,#14
        0x20002c2a:    490f        .I      LDR      r1,[pc,#60] ; [0x20002c68] = 0xe000e100
        0x20002c2c:    6008        .`      STR      r0,[r1,#0]
        0x20002c2e:    4770        pG      BX       lr
        0x20002c30:    2903        .)      CMP      r1,#3
        0x20002c32:    d006        ..      BEQ      0x20002c42 ; fft_irq_enable + 58
        0x20002c34:    2902        .)      CMP      r1,#2
        0x20002c36:    d007        ..      BEQ      0x20002c48 ; fft_irq_enable + 64
        0x20002c38:    2901        .)      CMP      r1,#1
        0x20002c3a:    d108        ..      BNE      0x20002c4e ; fft_irq_enable + 70
        0x20002c3c:    6810        .h      LDR      r0,[r2,#0]
        0x20002c3e:    2102        .!      MOVS     r1,#2
        0x20002c40:    e007        ..      B        0x20002c52 ; fft_irq_enable + 74
        0x20002c42:    6810        .h      LDR      r0,[r2,#0]
        0x20002c44:    2108        .!      MOVS     r1,#8
        0x20002c46:    e004        ..      B        0x20002c52 ; fft_irq_enable + 74
        0x20002c48:    6810        .h      LDR      r0,[r2,#0]
        0x20002c4a:    2104        .!      MOVS     r1,#4
        0x20002c4c:    e001        ..      B        0x20002c52 ; fft_irq_enable + 74
        0x20002c4e:    6810        .h      LDR      r0,[r2,#0]
        0x20002c50:    2101        .!      MOVS     r1,#1
        0x20002c52:    4388        .C      BICS     r0,r0,r1
        0x20002c54:    6010        .`      STR      r0,[r2,#0]
        0x20002c56:    4770        pG      BX       lr
    $d.3
    __arm_cp.1_0
        0x20002c58:    40010034    4..@    DCD    1073807412
        0x20002c5c:    00000002    ....    DCD    2
        0x20002c60:    00000004    ....    DCD    4
        0x20002c64:    00000008    ....    DCD    8
    __arm_cp.1_2
        0x20002c68:    e000e100    ....    DCD    3758153984
    $t.50
    fft_isr
        0x20002c6c:    b5f0        ..      PUSH     {r4-r7,lr}
        0x20002c6e:    b081        ..      SUB      sp,sp,#4
        0x20002c70:    4604        .F      MOV      r4,r0
        0x20002c72:    2500        .%      MOVS     r5,#0
        0x20002c74:    4e09        .N      LDR      r6,[pc,#36] ; [0x20002c9c] = 0x40010034
        0x20002c76:    4f0a        .O      LDR      r7,[pc,#40] ; [0x20002ca0] = 0x20005bdc
        0x20002c78:    4620         F      MOV      r0,r4
        0x20002c7a:    40e8        .@      LSRS     r0,r0,r5
        0x20002c7c:    07c0        ..      LSLS     r0,r0,#31
        0x20002c7e:    d008        ..      BEQ      0x20002c92 ; fft_isr + 38
        0x20002c80:    2001        .       MOVS     r0,#1
        0x20002c82:    0200        ..      LSLS     r0,r0,#8
        0x20002c84:    40a8        .@      LSLS     r0,r0,r5
        0x20002c86:    6831        1h      LDR      r1,[r6,#0]
        0x20002c88:    4301        .C      ORRS     r1,r1,r0
        0x20002c8a:    6031        1`      STR      r1,[r6,#0]
        0x20002c8c:    6839        9h      LDR      r1,[r7,#0]
        0x20002c8e:    b2e8        ..      UXTB     r0,r5
        0x20002c90:    4788        .G      BLX      r1
        0x20002c92:    1c6d        m.      ADDS     r5,r5,#1
        0x20002c94:    2d04        .-      CMP      r5,#4
        0x20002c96:    d1ef        ..      BNE      0x20002c78 ; fft_isr + 12
        0x20002c98:    b001        ..      ADD      sp,sp,#4
        0x20002c9a:    bdf0        ..      POP      {r4-r7,pc}
    $d.51
    __arm_cp.25_0
        0x20002c9c:    40010034    4..@    DCD    1073807412
    __arm_cp.25_1
        0x20002ca0:    20005bdc    .[.     DCD    536894428
    $t
    fft_rank_id_get
        0x20002ca4:    283f        ?(      CMP      r0,#0x3f
        0x20002ca6:    dc09        ..      BGT      0x20002cbc ; fft_rank_id_get + 24
        0x20002ca8:    2807        .(      CMP      r0,#7
        0x20002caa:    dd15        ..      BLE      0x20002cd8 ; fft_rank_id_get + 52
        0x20002cac:    2808        .(      CMP      r0,#8
        0x20002cae:    d023        #.      BEQ      0x20002cf8 ; fft_rank_id_get + 84
        0x20002cb0:    2810        .(      CMP      r0,#0x10
        0x20002cb2:    d025        %.      BEQ      0x20002d00 ; fft_rank_id_get + 92
        0x20002cb4:    2820         (      CMP      r0,#0x20
        0x20002cb6:    d127        '.      BNE      0x20002d08 ; fft_rank_id_get + 100
        0x20002cb8:    2005        .       MOVS     r0,#5
        0x20002cba:    4770        pG      BX       lr
        0x20002cbc:    28ff        .(      CMP      r0,#0xff
        0x20002cbe:    dd11        ..      BLE      0x20002ce4 ; fft_rank_id_get + 64
        0x20002cc0:    2101        .!      MOVS     r1,#1
        0x20002cc2:    020a        ..      LSLS     r2,r1,#8
        0x20002cc4:    4290        .B      CMP      r0,r2
        0x20002cc6:    d019        ..      BEQ      0x20002cfc ; fft_rank_id_get + 88
        0x20002cc8:    028a        ..      LSLS     r2,r1,#10
        0x20002cca:    4290        .B      CMP      r0,r2
        0x20002ccc:    d01a        ..      BEQ      0x20002d04 ; fft_rank_id_get + 96
        0x20002cce:    0249        I.      LSLS     r1,r1,#9
        0x20002cd0:    4288        .B      CMP      r0,r1
        0x20002cd2:    d119        ..      BNE      0x20002d08 ; fft_rank_id_get + 100
        0x20002cd4:    2009        .       MOVS     r0,#9
        0x20002cd6:    4770        pG      BX       lr
        0x20002cd8:    2802        .(      CMP      r0,#2
        0x20002cda:    d009        ..      BEQ      0x20002cf0 ; fft_rank_id_get + 76
        0x20002cdc:    2804        .(      CMP      r0,#4
        0x20002cde:    d113        ..      BNE      0x20002d08 ; fft_rank_id_get + 100
        0x20002ce0:    2002        .       MOVS     r0,#2
        0x20002ce2:    4770        pG      BX       lr
        0x20002ce4:    2840        @(      CMP      r0,#0x40
        0x20002ce6:    d005        ..      BEQ      0x20002cf4 ; fft_rank_id_get + 80
        0x20002ce8:    2880        .(      CMP      r0,#0x80
        0x20002cea:    d10d        ..      BNE      0x20002d08 ; fft_rank_id_get + 100
        0x20002cec:    2007        .       MOVS     r0,#7
        0x20002cee:    4770        pG      BX       lr
        0x20002cf0:    2001        .       MOVS     r0,#1
        0x20002cf2:    4770        pG      BX       lr
        0x20002cf4:    2006        .       MOVS     r0,#6
        0x20002cf6:    4770        pG      BX       lr
        0x20002cf8:    2003        .       MOVS     r0,#3
        0x20002cfa:    4770        pG      BX       lr
        0x20002cfc:    2008        .       MOVS     r0,#8
        0x20002cfe:    4770        pG      BX       lr
        0x20002d00:    2004        .       MOVS     r0,#4
        0x20002d02:    4770        pG      BX       lr
        0x20002d04:    200a        .       MOVS     r0,#0xa
        0x20002d06:    4770        pG      BX       lr
        0x20002d08:    2000        .       MOVS     r0,#0
        0x20002d0a:    43c0        .C      MVNS     r0,r0
        0x20002d0c:    4770        pG      BX       lr
        0x20002d0e:    0000        ..      MOVS     r0,r0
    $t.46
    fft_user_fft_cfg
        0x20002d10:    b5f0        ..      PUSH     {r4-r7,lr}
        0x20002d12:    0884        ..      LSRS     r4,r0,#2
        0x20002d14:    2508        .%      MOVS     r5,#8
        0x20002d16:    4025        %@      ANDS     r5,r5,r4
        0x20002d18:    070c        ..      LSLS     r4,r1,#28
        0x20002d1a:    0a24        $.      LSRS     r4,r4,#8
        0x20002d1c:    0106        ..      LSLS     r6,r0,#4
        0x20002d1e:    b2f6        ..      UXTB     r6,r6
        0x20002d20:    1934        4.      ADDS     r4,r6,r4
        0x20002d22:    1965        e.      ADDS     r5,r4,r5
        0x20002d24:    4c11        .L      LDR      r4,[pc,#68] ; [0x20002d6c] = 0x40010014
        0x20002d26:    6826        &h      LDR      r6,[r4,#0]
        0x20002d28:    4f11        .O      LDR      r7,[pc,#68] ; [0x20002d70] = 0xff0fff07
        0x20002d2a:    4037        7@      ANDS     r7,r7,r6
        0x20002d2c:    19ed        ..      ADDS     r5,r5,r7
        0x20002d2e:    6025        %`      STR      r5,[r4,#0]
        0x20002d30:    0c09        ..      LSRS     r1,r1,#16
        0x20002d32:    1e49        I.      SUBS     r1,r1,#1
        0x20002d34:    4d0f        .M      LDR      r5,[pc,#60] ; [0x20002d74] = 0x3ff
        0x20002d36:    400d        .@      ANDS     r5,r5,r1
        0x20002d38:    0511        ..      LSLS     r1,r2,#20
        0x20002d3a:    4a0f        .J      LDR      r2,[pc,#60] ; [0x20002d78] = 0x3ff00000
        0x20002d3c:    1889        ..      ADDS     r1,r1,r2
        0x20002d3e:    4011        .@      ANDS     r1,r1,r2
        0x20002d40:    1949        I.      ADDS     r1,r1,r5
        0x20002d42:    0980        ..      LSRS     r0,r0,#6
        0x20002d44:    4a0d        .J      LDR      r2,[pc,#52] ; [0x20002d7c] = 0xffc00
        0x20002d46:    4010        .@      ANDS     r0,r0,r2
        0x20002d48:    1880        ..      ADDS     r0,r0,r2
        0x20002d4a:    4010        .@      ANDS     r0,r0,r2
        0x20002d4c:    1808        ..      ADDS     r0,r1,r0
        0x20002d4e:    6060        ``      STR      r0,[r4,#4]
        0x20002d50:    2003        .       MOVS     r0,#3
        0x20002d52:    0781        ..      LSLS     r1,r0,#30
        0x20002d54:    9a05        ..      LDR      r2,[sp,#0x14]
        0x20002d56:    0392        ..      LSLS     r2,r2,#14
        0x20002d58:    1851        Q.      ADDS     r1,r2,r1
        0x20002d5a:    4a20         J      LDR      r2,[pc,#128] ; [0x20002ddc] = 0xffff0000
        0x20002d5c:    400a        .@      ANDS     r2,r2,r1
        0x20002d5e:    0400        ..      LSLS     r0,r0,#16
        0x20002d60:    1818        ..      ADDS     r0,r3,r0
        0x20002d62:    0880        ..      LSRS     r0,r0,#2
        0x20002d64:    b280        ..      UXTH     r0,r0
        0x20002d66:    1880        ..      ADDS     r0,r0,r2
        0x20002d68:    60a0        .`      STR      r0,[r4,#8]
        0x20002d6a:    bdf0        ..      POP      {r4-r7,pc}
    $d.47
    __arm_cp.23_0
        0x20002d6c:    40010014    ...@    DCD    1073807380
    __arm_cp.23_1
        0x20002d70:    ff0fff07    ....    DCD    4279238407
    __arm_cp.23_2
        0x20002d74:    000003ff    ....    DCD    1023
    __arm_cp.23_3
        0x20002d78:    3ff00000    ...?    DCD    1072693248
    __arm_cp.23_4
        0x20002d7c:    000ffc00    ....    DCD    1047552
    __arm_cp.23_5
        0x20002d80:    ffff0000    ....    DCD    4294901760
    $t.44
    fft_user_fft_frm_cfg
        0x20002d84:    b510        ..      PUSH     {r4,lr}
        0x20002d86:    4a07        .J      LDR      r2,[pc,#28] ; [0x20002da4] = 0x40010018
        0x20002d88:    6813        .h      LDR      r3,[r2,#0]
        0x20002d8a:    4c07        .L      LDR      r4,[pc,#28] ; [0x20002da8] = 0xc00003ff
        0x20002d8c:    401c        .@      ANDS     r4,r4,r3
        0x20002d8e:    1e40        @.      SUBS     r0,r0,#1
        0x20002d90:    0580        ..      LSLS     r0,r0,#22
        0x20002d92:    0b00        ..      LSRS     r0,r0,#12
        0x20002d94:    1e49        I.      SUBS     r1,r1,#1
        0x20002d96:    0589        ..      LSLS     r1,r1,#22
        0x20002d98:    0889        ..      LSRS     r1,r1,#2
        0x20002d9a:    1808        ..      ADDS     r0,r1,r0
        0x20002d9c:    1900        ..      ADDS     r0,r0,r4
        0x20002d9e:    6010        .`      STR      r0,[r2,#0]
        0x20002da0:    bd10        ..      POP      {r4,pc}
        0x20002da2:    46c0        .F      MOV      r8,r8
    $d.45
    __arm_cp.22_0
        0x20002da4:    40010018    ...@    DCD    1073807384
    __arm_cp.22_1
        0x20002da8:    c00003ff    ....    DCD    3221226495
    $t.42
    fft_user_fft_inbuf_set
        0x20002dac:    490c        .I      LDR      r1,[pc,#48] ; [0x20002de0] = 0x4001001c
        0x20002dae:    680a        .h      LDR      r2,[r1,#0]
        0x20002db0:    4b0a        .K      LDR      r3,[pc,#40] ; [0x20002ddc] = 0xffff0000
        0x20002db2:    4013        .@      ANDS     r3,r3,r2
        0x20002db4:    2203        ."      MOVS     r2,#3
        0x20002db6:    0412        ..      LSLS     r2,r2,#16
        0x20002db8:    1880        ..      ADDS     r0,r0,r2
        0x20002dba:    0880        ..      LSRS     r0,r0,#2
        0x20002dbc:    b280        ..      UXTH     r0,r0
        0x20002dbe:    1818        ..      ADDS     r0,r3,r0
        0x20002dc0:    6008        .`      STR      r0,[r1,#0]
        0x20002dc2:    4770        pG      BX       lr
    fft_user_fft_outbuf_set
        0x20002dc4:    2103        .!      MOVS     r1,#3
        0x20002dc6:    0789        ..      LSLS     r1,r1,#30
        0x20002dc8:    0380        ..      LSLS     r0,r0,#14
        0x20002dca:    1840        @.      ADDS     r0,r0,r1
        0x20002dcc:    4903        .I      LDR      r1,[pc,#12] ; [0x20002ddc] = 0xffff0000
        0x20002dce:    4001        .@      ANDS     r1,r1,r0
        0x20002dd0:    4803        .H      LDR      r0,[pc,#12] ; [0x20002de0] = 0x4001001c
        0x20002dd2:    6802        .h      LDR      r2,[r0,#0]
        0x20002dd4:    b292        ..      UXTH     r2,r2
        0x20002dd6:    1851        Q.      ADDS     r1,r2,r1
        0x20002dd8:    6001        .`      STR      r1,[r0,#0]
        0x20002dda:    4770        pG      BX       lr
    $d.41
    __arm_cp.20_0
        0x20002ddc:    ffff0000    ....    DCD    4294901760
    __arm_cp.20_1
        0x20002de0:    4001001c    ...@    DCD    1073807388
    $t.86
    fmcw_afc_freq_set
        0x20002de4:    b570        p.      PUSH     {r4-r6,lr}
        0x20002de6:    4605        .F      MOV      r5,r0
        0x20002de8:    4e14        .N      LDR      r6,[pc,#80] ; [0x20002e3c] = 0x4010303d
        0x20002dea:    7830        0x      LDRB     r0,[r6,#0]
        0x20002dec:    247f        .$      MOVS     r4,#0x7f
        0x20002dee:    4020         @      ANDS     r0,r0,r4
        0x20002df0:    7030        0p      STRB     r0,[r6,#0]
        0x20002df2:    f7fff90d    ....    BL       clock_xtal_type_get ; 0x20002010
        0x20002df6:    00c0        ..      LSLS     r0,r0,#3
        0x20002df8:    a111        ..      ADR      r1,{pc}+0x48 ; 0x20002e40
        0x20002dfa:    1808        ..      ADDS     r0,r1,r0
        0x20002dfc:    00a9        ..      LSLS     r1,r5,#2
        0x20002dfe:    5841        AX      LDR      r1,[r0,r1]
        0x20002e00:    4813        .H      LDR      r0,[pc,#76] ; [0x20002e50] = 0x40103061
        0x20002e02:    7041        Ap      STRB     r1,[r0,#1]
        0x20002e04:    0a0a        ..      LSRS     r2,r1,#8
        0x20002e06:    7082        .p      STRB     r2,[r0,#2]
        0x20002e08:    03c9        ..      LSLS     r1,r1,#15
        0x20002e0a:    0fc9        ..      LSRS     r1,r1,#31
        0x20002e0c:    70c1        .p      STRB     r1,[r0,#3]
        0x20002e0e:    21aa        .!      MOVS     r1,#0xaa
        0x20002e10:    7101        .q      STRB     r1,[r0,#4]
        0x20002e12:    2110        .!      MOVS     r1,#0x10
        0x20002e14:    7141        Aq      STRB     r1,[r0,#5]
        0x20002e16:    7801        .x      LDRB     r1,[r0,#0]
        0x20002e18:    2201        ."      MOVS     r2,#1
        0x20002e1a:    430a        .C      ORRS     r2,r2,r1
        0x20002e1c:    7002        .p      STRB     r2,[r0,#0]
        0x20002e1e:    7981        .y      LDRB     r1,[r0,#6]
        0x20002e20:    07c9        ..      LSLS     r1,r1,#31
        0x20002e22:    d0fc        ..      BEQ      0x20002e1e ; fmcw_afc_freq_set + 58
        0x20002e24:    7801        .x      LDRB     r1,[r0,#0]
        0x20002e26:    22fe        ."      MOVS     r2,#0xfe
        0x20002e28:    400a        .@      ANDS     r2,r2,r1
        0x20002e2a:    7002        .p      STRB     r2,[r0,#0]
        0x20002e2c:    79c0        .y      LDRB     r0,[r0,#7]
        0x20002e2e:    2180        .!      MOVS     r1,#0x80
        0x20002e30:    4301        .C      ORRS     r1,r1,r0
        0x20002e32:    7031        1p      STRB     r1,[r6,#0]
        0x20002e34:    4004        .@      ANDS     r4,r4,r0
        0x20002e36:    4620         F      MOV      r0,r4
        0x20002e38:    bd70        p.      POP      {r4-r6,pc}
        0x20002e3a:    46c0        .F      MOV      r8,r8
    $d.87
    __arm_cp.43_0
        0x20002e3c:    4010303d    =0.@    DCD    1074802749
    fmcw_afc_freq_set.cfg_Ntarget
        0x20002e40:    00002562    b%..    DCD    9570
        0x20002e44:    000026e9    .&..    DCD    9961
        0x20002e48:    00002e03    ....    DCD    11779
        0x20002e4c:    00002fe4    ./..    DCD    12260
    __arm_cp.43_2
        0x20002e50:    40103061    a0.@    DCD    1074802785
    $t
    fputc
        0x20002e54:    b580        ..      PUSH     {r7,lr}
        0x20002e56:    b2c1        ..      UXTB     r1,r0
        0x20002e58:    2000        .       MOVS     r0,#0
        0x20002e5a:    f002fa2f    ../.    BL       uart_send_byte ; 0x200052bc
        0x20002e5e:    bd80        ..      POP      {r7,pc}
    gpio_init
        0x20002e60:    b5f0        ..      PUSH     {r4-r7,lr}
        0x20002e62:    780b        .x      LDRB     r3,[r1,#0]
        0x20002e64:    2b03        .+      CMP      r3,#3
        0x20002e66:    d001        ..      BEQ      0x20002e6c ; gpio_init + 12
        0x20002e68:    224f        O"      MOVS     r2,#0x4f
        0x20002e6a:    e000        ..      B        0x20002e6e ; gpio_init + 14
        0x20002e6c:    220f        ."      MOVS     r2,#0xf
        0x20002e6e:    43d2        .C      MVNS     r2,r2
        0x20002e70:    1e5c        \.      SUBS     r4,r3,#1
        0x20002e72:    1e65        e.      SUBS     r5,r4,#1
        0x20002e74:    41ac        .A      SBCS     r4,r4,r5
        0x20002e76:    0064        d.      LSLS     r4,r4,#1
        0x20002e78:    1912        ..      ADDS     r2,r2,r4
        0x20002e7a:    784c        Lx      LDRB     r4,[r1,#1]
        0x20002e7c:    1e65        e.      SUBS     r5,r4,#1
        0x20002e7e:    426e        nB      RSBS     r6,r5,#0
        0x20002e80:    416e        nA      ADCS     r6,r6,r5
        0x20002e82:    00b5        ..      LSLS     r5,r6,#2
        0x20002e84:    1952        R.      ADDS     r2,r2,r5
        0x20002e86:    1ea4        ..      SUBS     r4,r4,#2
        0x20002e88:    4265        eB      RSBS     r5,r4,#0
        0x20002e8a:    4165        eA      ADCS     r5,r5,r4
        0x20002e8c:    00ec        ..      LSLS     r4,r5,#3
        0x20002e8e:    1912        ..      ADDS     r2,r2,r4
        0x20002e90:    2809        .(      CMP      r0,#9
        0x20002e92:    d807        ..      BHI      0x20002ea4 ; gpio_init + 68
        0x20002e94:    2501        .%      MOVS     r5,#1
        0x20002e96:    4085        .@      LSLS     r5,r5,r0
        0x20002e98:    4c20         L      LDR      r4,[pc,#128] ; [0x20002f1c] = 0x40105030
        0x20002e9a:    2b02        .+      CMP      r3,#2
        0x20002e9c:    d10f        ..      BNE      0x20002ebe ; gpio_init + 94
        0x20002e9e:    6866        fh      LDR      r6,[r4,#4]
        0x20002ea0:    43ae        .C      BICS     r6,r6,r5
        0x20002ea2:    e00e        ..      B        0x20002ec2 ; gpio_init + 98
        0x20002ea4:    2810        .(      CMP      r0,#0x10
        0x20002ea6:    d81b        ..      BHI      0x20002ee0 ; gpio_init + 128
        0x20002ea8:    4604        .F      MOV      r4,r0
        0x20002eaa:    34f6        .4      ADDS     r4,r4,#0xf6
        0x20002eac:    b2e4        ..      UXTB     r4,r4
        0x20002eae:    2601        .&      MOVS     r6,#1
        0x20002eb0:    40a6        .@      LSLS     r6,r6,r4
        0x20002eb2:    4c19        .L      LDR      r4,[pc,#100] ; [0x20002f18] = 0x40103844
        0x20002eb4:    79a5        .y      LDRB     r5,[r4,#6]
        0x20002eb6:    2b02        .+      CMP      r3,#2
        0x20002eb8:    d014        ..      BEQ      0x20002ee4 ; gpio_init + 132
        0x20002eba:    4335        5C      ORRS     r5,r5,r6
        0x20002ebc:    e013        ..      B        0x20002ee6 ; gpio_init + 134
        0x20002ebe:    6866        fh      LDR      r6,[r4,#4]
        0x20002ec0:    432e        .C      ORRS     r6,r6,r5
        0x20002ec2:    6066        f`      STR      r6,[r4,#4]
        0x20002ec4:    0785        ..      LSLS     r5,r0,#30
        0x20002ec6:    0eed        ..      LSRS     r5,r5,#27
        0x20002ec8:    26ff        .&      MOVS     r6,#0xff
        0x20002eca:    40ae        .@      LSLS     r6,r6,r5
        0x20002ecc:    270c        .'      MOVS     r7,#0xc
        0x20002ece:    4007        .@      ANDS     r7,r7,r0
        0x20002ed0:    19e4        ..      ADDS     r4,r4,r7
        0x20002ed2:    68e7        .h      LDR      r7,[r4,#0xc]
        0x20002ed4:    43b7        .C      BICS     r7,r7,r6
        0x20002ed6:    b2d2        ..      UXTB     r2,r2
        0x20002ed8:    40aa        .@      LSLS     r2,r2,r5
        0x20002eda:    433a        :C      ORRS     r2,r2,r7
        0x20002edc:    60e2        .`      STR      r2,[r4,#0xc]
        0x20002ede:    e006        ..      B        0x20002eee ; gpio_init + 142
        0x20002ee0:    2201        ."      MOVS     r2,#1
        0x20002ee2:    e017        ..      B        0x20002f14 ; gpio_init + 180
        0x20002ee4:    43b5        .C      BICS     r5,r5,r6
        0x20002ee6:    71a5        .q      STRB     r5,[r4,#6]
        0x20002ee8:    5d03        .]      LDRB     r3,[r0,r4]
        0x20002eea:    5502        .U      STRB     r2,[r0,r4]
        0x20002eec:    780b        .x      LDRB     r3,[r1,#0]
        0x20002eee:    2200        ."      MOVS     r2,#0
        0x20002ef0:    280c        .(      CMP      r0,#0xc
        0x20002ef2:    d00f        ..      BEQ      0x20002f14 ; gpio_init + 180
        0x20002ef4:    2b02        .+      CMP      r3,#2
        0x20002ef6:    d10d        ..      BNE      0x20002f14 ; gpio_init + 180
        0x20002ef8:    280c        .(      CMP      r0,#0xc
        0x20002efa:    d900        ..      BLS      0x20002efe ; gpio_init + 158
        0x20002efc:    1e40        @.      SUBS     r0,r0,#1
        0x20002efe:    0640        @.      LSLS     r0,r0,#25
        0x20002f00:    0e00        ..      LSRS     r0,r0,#24
        0x20002f02:    7889        .x      LDRB     r1,[r1,#2]
        0x20002f04:    4081        .@      LSLS     r1,r1,r0
        0x20002f06:    2303        .#      MOVS     r3,#3
        0x20002f08:    4083        .@      LSLS     r3,r3,r0
        0x20002f0a:    4804        .H      LDR      r0,[pc,#16] ; [0x20002f1c] = 0x40105030
        0x20002f0c:    6804        .h      LDR      r4,[r0,#0]
        0x20002f0e:    439c        .C      BICS     r4,r4,r3
        0x20002f10:    430c        .C      ORRS     r4,r4,r1
        0x20002f12:    6004        .`      STR      r4,[r0,#0]
        0x20002f14:    4610        .F      MOV      r0,r2
        0x20002f16:    bdf0        ..      POP      {r4-r7,pc}
    $d
    __arm_cp.12_0
        0x20002f18:    40103844    D8.@    DCD    1074804804
    __arm_cp.12_1
        0x20002f1c:    40105030    0P.@    DCD    1074810928
    $t
    gpio_irq_hdl
        0x20002f20:    b580        ..      PUSH     {r7,lr}
        0x20002f22:    0080        ..      LSLS     r0,r0,#2
        0x20002f24:    490c        .I      LDR      r1,[pc,#48] ; [0x20002f58] = 0x20005c74
        0x20002f26:    5808        .X      LDR      r0,[r1,r0]
        0x20002f28:    2800        .(      CMP      r0,#0
        0x20002f2a:    d000        ..      BEQ      0x20002f2e ; gpio_irq_hdl + 14
        0x20002f2c:    4780        .G      BLX      r0
        0x20002f2e:    bd80        ..      POP      {r7,pc}
    gpio_isr
        0x20002f30:    b570        p.      PUSH     {r4-r6,lr}
        0x20002f32:    4808        .H      LDR      r0,[pc,#32] ; [0x20002f54] = 0x40104038
        0x20002f34:    6805        .h      LDR      r5,[r0,#0]
        0x20002f36:    2400        .$      MOVS     r4,#0
        0x20002f38:    4e07        .N      LDR      r6,[pc,#28] ; [0x20002f58] = 0x20005c74
        0x20002f3a:    07e8        ..      LSLS     r0,r5,#31
        0x20002f3c:    d003        ..      BEQ      0x20002f46 ; gpio_isr + 22
        0x20002f3e:    5930        0Y      LDR      r0,[r6,r4]
        0x20002f40:    2800        .(      CMP      r0,#0
        0x20002f42:    d000        ..      BEQ      0x20002f46 ; gpio_isr + 22
        0x20002f44:    4780        .G      BLX      r0
        0x20002f46:    1d24        $.      ADDS     r4,r4,#4
        0x20002f48:    0428        (.      LSLS     r0,r5,#16
        0x20002f4a:    0c45        E.      LSRS     r5,r0,#17
        0x20002f4c:    2c40        @,      CMP      r4,#0x40
        0x20002f4e:    d1f4        ..      BNE      0x20002f3a ; gpio_isr + 10
        0x20002f50:    bd70        p.      POP      {r4-r6,pc}
        0x20002f52:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.15_0
        0x20002f54:    40104038    8@.@    DCD    1074806840
    __arm_cp.15_1
        0x20002f58:    20005c74    t\.     DCD    536894580
    $t
    hal_clk_init
        0x20002f5c:    b510        ..      PUSH     {r4,lr}
        0x20002f5e:    4604        .F      MOV      r4,r0
        0x20002f60:    f7fff844    ..D.    BL       clock_init ; 0x20001fec
        0x20002f64:    f7fff854    ..T.    BL       clock_xtal_type_get ; 0x20002010
        0x20002f68:    1e41        A.      SUBS     r1,r0,#1
        0x20002f6a:    4188        .A      SBCS     r0,r0,r1
        0x20002f6c:    4903        .I      LDR      r1,[pc,#12] ; [0x20002f7c] = 0x20005c68
        0x20002f6e:    7008        .p      STRB     r0,[r1,#0]
        0x20002f70:    f000ff94    ....    BL       pll_ana_clk_config ; 0x20003e9c
        0x20002f74:    4620         F      MOV      r0,r4
        0x20002f76:    f000fdbf    ....    BL       hal_setup_clk ; 0x20003af8
        0x20002f7a:    bd10        ..      POP      {r4,pc}
    $d
    __arm_cp.0_0
        0x20002f7c:    20005c68    h\.     DCD    536894568
    $t
    hal_dma_get_state
        0x20002f80:    2141        A!      MOVS     r1,#0x41
        0x20002f82:    5c40        @\      LDRB     r0,[r0,r1]
        0x20002f84:    4770        pG      BX       lr
        0x20002f86:    0000        ..      MOVS     r0,r0
    hal_dma_init
        0x20002f88:    b5f0        ..      PUSH     {r4-r7,lr}
        0x20002f8a:    b085        ..      SUB      sp,sp,#0x14
        0x20002f8c:    2800        .(      CMP      r0,#0
        0x20002f8e:    d100        ..      BNE      0x20002f92 ; hal_dma_init + 10
        0x20002f90:    e08f        ..      B        0x200030b2 ; hal_dma_init + 298
        0x20002f92:    4605        .F      MOV      r5,r0
        0x20002f94:    6800        .h      LDR      r0,[r0,#0]
        0x20002f96:    4cf2        .L      LDR      r4,[pc,#968] ; [0x20003360] = 0x40100000
        0x20002f98:    42a0        .B      CMP      r0,r4
        0x20002f9a:    d000        ..      BEQ      0x20002f9e ; hal_dma_init + 22
        0x20002f9c:    e1a8        ..      B        0x200032f0 ; hal_dma_init + 872
        0x20002f9e:    686e        nh      LDR      r6,[r5,#4]
        0x20002fa0:    2e04        ..      CMP      r6,#4
        0x20002fa2:    d300        ..      BCC      0x20002fa6 ; hal_dma_init + 30
        0x20002fa4:    e1a9        ..      B        0x200032fa ; hal_dma_init + 882
        0x20002fa6:    68e8        .h      LDR      r0,[r5,#0xc]
        0x20002fa8:    210c        .!      MOVS     r1,#0xc
        0x20002faa:    4001        .@      ANDS     r1,r1,r0
        0x20002fac:    290c        .)      CMP      r1,#0xc
        0x20002fae:    d100        ..      BNE      0x20002fb2 ; hal_dma_init + 42
        0x20002fb0:    e1a8        ..      B        0x20003304 ; hal_dma_init + 892
        0x20002fb2:    2160        `!      MOVS     r1,#0x60
        0x20002fb4:    4001        .@      ANDS     r1,r1,r0
        0x20002fb6:    2960        `)      CMP      r1,#0x60
        0x20002fb8:    d100        ..      BNE      0x20002fbc ; hal_dma_init + 52
        0x20002fba:    e1a8        ..      B        0x2000330e ; hal_dma_init + 902
        0x20002fbc:    2103        .!      MOVS     r1,#3
        0x20002fbe:    01ca        ..      LSLS     r2,r1,#7
        0x20002fc0:    4603        .F      MOV      r3,r0
        0x20002fc2:    4013        .@      ANDS     r3,r3,r2
        0x20002fc4:    4293        .B      CMP      r3,r2
        0x20002fc6:    d100        ..      BNE      0x20002fca ; hal_dma_init + 66
        0x20002fc8:    e1a6        ..      B        0x20003318 ; hal_dma_init + 912
        0x20002fca:    0249        I.      LSLS     r1,r1,#9
        0x20002fcc:    4008        .@      ANDS     r0,r0,r1
        0x20002fce:    4288        .B      CMP      r0,r1
        0x20002fd0:    d100        ..      BNE      0x20002fd4 ; hal_dma_init + 76
        0x20002fd2:    e1a6        ..      B        0x20003322 ; hal_dma_init + 922
        0x20002fd4:    4629        )F      MOV      r1,r5
        0x20002fd6:    3140        @1      ADDS     r1,r1,#0x40
        0x20002fd8:    2000        .       MOVS     r0,#0
        0x20002fda:    7008        .p      STRB     r0,[r1,#0]
        0x20002fdc:    2002        .       MOVS     r0,#2
        0x20002fde:    9102        ..      STR      r1,[sp,#8]
        0x20002fe0:    7048        Hp      STRB     r0,[r1,#1]
        0x20002fe2:    4620         F      MOV      r0,r4
        0x20002fe4:    4631        1F      MOV      r1,r6
        0x20002fe6:    f7fff9bf    ....    BL       dma_disable_channel ; 0x20002368
        0x20002fea:    4620         F      MOV      r0,r4
        0x20002fec:    4631        1F      MOV      r1,r6
        0x20002fee:    f7fffa1b    ....    BL       dma_is_active_channel ; 0x20002428
        0x20002ff2:    2800        .(      CMP      r0,#0
        0x20002ff4:    d1f9        ..      BNE      0x20002fea ; hal_dma_init + 98
        0x20002ff6:    2200        ."      MOVS     r2,#0
        0x20002ff8:    4620         F      MOV      r0,r4
        0x20002ffa:    4631        1F      MOV      r1,r6
        0x20002ffc:    9203        ..      STR      r2,[sp,#0xc]
        0x20002ffe:    f7fffb39    ..9.    BL       dma_set_int_en ; 0x20002674
        0x20003002:    4620         F      MOV      r0,r4
        0x20003004:    4631        1F      MOV      r1,r6
        0x20003006:    f7fff9e1    ....    BL       dma_disable_it_tfr ; 0x200023cc
        0x2000300a:    4620         F      MOV      r0,r4
        0x2000300c:    4631        1F      MOV      r1,r6
        0x2000300e:    f7fff9b5    ....    BL       dma_disable_it_block ; 0x2000237c
        0x20003012:    4620         F      MOV      r0,r4
        0x20003014:    4631        1F      MOV      r1,r6
        0x20003016:    f7fff9c5    ....    BL       dma_disable_it_error ; 0x200023a4
        0x2000301a:    4620         F      MOV      r0,r4
        0x2000301c:    4631        1F      MOV      r1,r6
        0x2000301e:    f7fff9cb    ....    BL       dma_disable_it_src_tran ; 0x200023b8
        0x20003022:    4620         F      MOV      r0,r4
        0x20003024:    4631        1F      MOV      r1,r6
        0x20003026:    f7fff9b3    ....    BL       dma_disable_it_dst_tran ; 0x20002390
        0x2000302a:    4620         F      MOV      r0,r4
        0x2000302c:    4631        1F      MOV      r1,r6
        0x2000302e:    f7fff991    ....    BL       dma_clear_it_tfr ; 0x20002354
        0x20003032:    4620         F      MOV      r0,r4
        0x20003034:    4631        1F      MOV      r1,r6
        0x20003036:    f7fff965    ..e.    BL       dma_clear_it_block ; 0x20002304
        0x2000303a:    4620         F      MOV      r0,r4
        0x2000303c:    4631        1F      MOV      r1,r6
        0x2000303e:    f7fff975    ..u.    BL       dma_clear_it_error ; 0x2000232c
        0x20003042:    4620         F      MOV      r0,r4
        0x20003044:    4631        1F      MOV      r1,r6
        0x20003046:    f7fff97b    ..{.    BL       dma_clear_it_src_tran ; 0x20002340
        0x2000304a:    4620         F      MOV      r0,r4
        0x2000304c:    4631        1F      MOV      r1,r6
        0x2000304e:    f7fff963    ..c.    BL       dma_clear_it_dst_tran ; 0x20002318
        0x20003052:    68a8        .h      LDR      r0,[r5,#8]
        0x20003054:    1e47        G.      SUBS     r7,r0,#1
        0x20003056:    2f0a        ./      CMP      r7,#0xa
        0x20003058:    d300        ..      BCC      0x2000305c ; hal_dma_init + 212
        0x2000305a:    e167        g.      B        0x2000332c ; hal_dma_init + 932
        0x2000305c:    4620         F      MOV      r0,r4
        0x2000305e:    4631        1F      MOV      r1,r6
        0x20003060:    f7fff9e2    ....    BL       dma_is_active_channel ; 0x20002428
        0x20003064:    2800        .(      CMP      r0,#0
        0x20003066:    d16d        m.      BNE      0x20003144 ; hal_dma_init + 444
        0x20003068:    2300        .#      MOVS     r3,#0
        0x2000306a:    00b8        ..      LSLS     r0,r7,#2
        0x2000306c:    a102        ..      ADR      r1,{pc}+0xc ; 0x20003078
        0x2000306e:    5808        .X      LDR      r0,[r1,r0]
        0x20003070:    461a        .F      MOV      r2,r3
        0x20003072:    4619        .F      MOV      r1,r3
        0x20003074:    461f        .F      MOV      r7,r3
        0x20003076:    4687        .F      MOV      pc,r0
    $d
        0x20003078:    200030a1    .0.     DCD    536883361
        0x2000307c:    200030d3    .0.     DCD    536883411
        0x20003080:    200030e7    .0.     DCD    536883431
        0x20003084:    200030b7    .0.     DCD    536883383
        0x20003088:    20003119    .1.     DCD    536883481
        0x2000308c:    20003101    .1.     DCD    536883457
        0x20003090:    20003109    .1.     DCD    536883465
        0x20003094:    200030fb    .0.     DCD    536883451
        0x20003098:    20003111    .1.     DCD    536883473
        0x2000309c:    200030cd    .0.     DCD    536883405
    $t
        0x200030a0:    2700        .'      MOVS     r7,#0
        0x200030a2:    4620         F      MOV      r0,r4
        0x200030a4:    4631        1F      MOV      r1,r6
        0x200030a6:    463a        :F      MOV      r2,r7
        0x200030a8:    f7fffaf2    ....    BL       dma_set_linked_list_loc ; 0x20002690
        0x200030ac:    463a        :F      MOV      r2,r7
        0x200030ae:    4639        9F      MOV      r1,r7
        0x200030b0:    e00a        ..      B        0x200030c8 ; hal_dma_init + 320
        0x200030b2:    2701        .'      MOVS     r7,#1
        0x200030b4:    e119        ..      B        0x200032ea ; hal_dma_init + 866
        0x200030b6:    2700        .'      MOVS     r7,#0
        0x200030b8:    4620         F      MOV      r0,r4
        0x200030ba:    4631        1F      MOV      r1,r6
        0x200030bc:    463a        :F      MOV      r2,r7
        0x200030be:    f7fffae7    ....    BL       dma_set_linked_list_loc ; 0x20002690
        0x200030c2:    463a        :F      MOV      r2,r7
        0x200030c4:    2701        .'      MOVS     r7,#1
        0x200030c6:    4611        .F      MOV      r1,r2
        0x200030c8:    463b        ;F      MOV      r3,r7
        0x200030ca:    e025        %.      B        0x20003118 ; hal_dma_init + 400
        0x200030cc:    2201        ."      MOVS     r2,#1
        0x200030ce:    4611        .F      MOV      r1,r2
        0x200030d0:    e018        ..      B        0x20003104 ; hal_dma_init + 380
        0x200030d2:    2700        .'      MOVS     r7,#0
        0x200030d4:    4620         F      MOV      r0,r4
        0x200030d6:    4631        1F      MOV      r1,r6
        0x200030d8:    463a        :F      MOV      r2,r7
        0x200030da:    f7fffad9    ....    BL       dma_set_linked_list_loc ; 0x20002690
        0x200030de:    463a        :F      MOV      r2,r7
        0x200030e0:    2301        .#      MOVS     r3,#1
        0x200030e2:    4639        9F      MOV      r1,r7
        0x200030e4:    e018        ..      B        0x20003118 ; hal_dma_init + 400
        0x200030e6:    2700        .'      MOVS     r7,#0
        0x200030e8:    4620         F      MOV      r0,r4
        0x200030ea:    4631        1F      MOV      r1,r6
        0x200030ec:    463a        :F      MOV      r2,r7
        0x200030ee:    f7fffacf    ....    BL       dma_set_linked_list_loc ; 0x20002690
        0x200030f2:    463a        :F      MOV      r2,r7
        0x200030f4:    2701        .'      MOVS     r7,#1
        0x200030f6:    4611        .F      MOV      r1,r2
        0x200030f8:    e00d        ..      B        0x20003116 ; hal_dma_init + 398
        0x200030fa:    2201        ."      MOVS     r2,#1
        0x200030fc:    4619        .F      MOV      r1,r3
        0x200030fe:    e001        ..      B        0x20003104 ; hal_dma_init + 380
        0x20003100:    2101        .!      MOVS     r1,#1
        0x20003102:    461a        .F      MOV      r2,r3
        0x20003104:    461f        .F      MOV      r7,r3
        0x20003106:    e007        ..      B        0x20003118 ; hal_dma_init + 400
        0x20003108:    2101        .!      MOVS     r1,#1
        0x2000310a:    461a        .F      MOV      r2,r3
        0x2000310c:    460f        .F      MOV      r7,r1
        0x2000310e:    e003        ..      B        0x20003118 ; hal_dma_init + 400
        0x20003110:    2201        ."      MOVS     r2,#1
        0x20003112:    4619        .F      MOV      r1,r3
        0x20003114:    461f        .F      MOV      r7,r3
        0x20003116:    4613        .F      MOV      r3,r2
        0x20003118:    9701        ..      STR      r7,[sp,#4]
        0x2000311a:    9304        ..      STR      r3,[sp,#0x10]
        0x2000311c:    4620         F      MOV      r0,r4
        0x2000311e:    460f        .F      MOV      r7,r1
        0x20003120:    4631        1F      MOV      r1,r6
        0x20003122:    f7fffb4f    ..O.    BL       dma_set_src_linked_list_en ; 0x200027c4
        0x20003126:    4620         F      MOV      r0,r4
        0x20003128:    4631        1F      MOV      r1,r6
        0x2000312a:    463a        :F      MOV      r2,r7
        0x2000312c:    f7fffa04    ....    BL       dma_set_dst_linked_list_en ; 0x20002538
        0x20003130:    4620         F      MOV      r0,r4
        0x20003132:    4631        1F      MOV      r1,r6
        0x20003134:    9a01        ..      LDR      r2,[sp,#4]
        0x20003136:    f7fffb57    ..W.    BL       dma_set_src_realod_en ; 0x200027e8
        0x2000313a:    4620         F      MOV      r0,r4
        0x2000313c:    4631        1F      MOV      r1,r6
        0x2000313e:    9a04        ..      LDR      r2,[sp,#0x10]
        0x20003140:    f7fffa0a    ....    BL       dma_set_dst_reload_en ; 0x20002558
        0x20003144:    69ea        .i      LDR      r2,[r5,#0x1c]
        0x20003146:    4620         F      MOV      r0,r4
        0x20003148:    4631        1F      MOV      r1,r6
        0x2000314a:    f7fffaa1    ....    BL       dma_set_linked_list_loc ; 0x20002690
        0x2000314e:    68e8        .h      LDR      r0,[r5,#0xc]
        0x20003150:    0640        @.      LSLS     r0,r0,#25
        0x20003152:    0f42        B.      LSRS     r2,r0,#29
        0x20003154:    4620         F      MOV      r0,r4
        0x20003156:    4631        1F      MOV      r1,r6
        0x20003158:    f7fffb74    ..t.    BL       dma_set_src_tr_width ; 0x20002844
        0x2000315c:    68e8        .h      LDR      r0,[r5,#0xc]
        0x2000315e:    0700        ..      LSLS     r0,r0,#28
        0x20003160:    0f42        B.      LSRS     r2,r0,#29
        0x20003162:    4620         F      MOV      r0,r4
        0x20003164:    4631        1F      MOV      r1,r6
        0x20003166:    f7fffa49    ..I.    BL       dma_set_dst_tr_width ; 0x200025fc
        0x2000316a:    68e8        .h      LDR      r0,[r5,#0xc]
        0x2000316c:    0540        @.      LSLS     r0,r0,#21
        0x2000316e:    0f82        ..      LSRS     r2,r0,#30
        0x20003170:    4620         F      MOV      r0,r4
        0x20003172:    4631        1F      MOV      r1,r6
        0x20003174:    f7fffaa4    ....    BL       dma_set_src_addr_inc ; 0x200026c0
        0x20003178:    68e8        .h      LDR      r0,[r5,#0xc]
        0x2000317a:    05c0        ..      LSLS     r0,r0,#23
        0x2000317c:    0f82        ..      LSRS     r2,r0,#30
        0x2000317e:    4620         F      MOV      r0,r4
        0x20003180:    4631        1F      MOV      r1,r6
        0x20003182:    f7fff989    ....    BL       dma_set_dst_addr_inc ; 0x20002498
        0x20003186:    68e8        .h      LDR      r0,[r5,#0xc]
        0x20003188:    03c0        ..      LSLS     r0,r0,#15
        0x2000318a:    0f42        B.      LSRS     r2,r0,#29
        0x2000318c:    4620         F      MOV      r0,r4
        0x2000318e:    4631        1F      MOV      r1,r6
        0x20003190:    f7fffaa6    ....    BL       dma_set_src_burst_length ; 0x200026e0
        0x20003194:    68e8        .h      LDR      r0,[r5,#0xc]
        0x20003196:    0480        ..      LSLS     r0,r0,#18
        0x20003198:    0f42        B.      LSRS     r2,r0,#29
        0x2000319a:    4620         F      MOV      r0,r4
        0x2000319c:    4631        1F      MOV      r1,r6
        0x2000319e:    f7fff98b    ....    BL       dma_set_dst_burst_length ; 0x200024b8
        0x200031a2:    68e8        .h      LDR      r0,[r5,#0xc]
        0x200031a4:    0380        ..      LSLS     r0,r0,#14
        0x200031a6:    0fc2        ..      LSRS     r2,r0,#31
        0x200031a8:    4620         F      MOV      r0,r4
        0x200031aa:    4631        1F      MOV      r1,r6
        0x200031ac:    f7fffab6    ....    BL       dma_set_src_gather_en ; 0x2000271c
        0x200031b0:    6a2a        *j      LDR      r2,[r5,#0x20]
        0x200031b2:    0b10        ..      LSRS     r0,r2,#12
        0x200031b4:    d000        ..      BEQ      0x200031b8 ; hal_dma_init + 560
        0x200031b6:    e0be        ..      B        0x20003336 ; hal_dma_init + 942
        0x200031b8:    6a68        hj      LDR      r0,[r5,#0x24]
        0x200031ba:    0d00        ..      LSRS     r0,r0,#20
        0x200031bc:    d000        ..      BEQ      0x200031c0 ; hal_dma_init + 568
        0x200031be:    e0bf        ..      B        0x20003340 ; hal_dma_init + 952
        0x200031c0:    2701        .'      MOVS     r7,#1
        0x200031c2:    0338        8.      LSLS     r0,r7,#12
        0x200031c4:    9004        ..      STR      r0,[sp,#0x10]
        0x200031c6:    4620         F      MOV      r0,r4
        0x200031c8:    4631        1F      MOV      r1,r6
        0x200031ca:    f7fffa99    ....    BL       dma_set_src_gather_cnt ; 0x20002700
        0x200031ce:    6a6a        jj      LDR      r2,[r5,#0x24]
        0x200031d0:    4620         F      MOV      r0,r4
        0x200031d2:    4631        1F      MOV      r1,r6
        0x200031d4:    f7fffab2    ....    BL       dma_set_src_gather_interval ; 0x2000273c
        0x200031d8:    68e8        .h      LDR      r0,[r5,#0xc]
        0x200031da:    0340        @.      LSLS     r0,r0,#13
        0x200031dc:    0fc2        ..      LSRS     r2,r0,#31
        0x200031de:    4620         F      MOV      r0,r4
        0x200031e0:    4631        1F      MOV      r1,r6
        0x200031e2:    f7fff9d5    ....    BL       dma_set_dst_scatter_en ; 0x20002590
        0x200031e6:    6aaa        .j      LDR      r2,[r5,#0x28]
        0x200031e8:    9804        ..      LDR      r0,[sp,#0x10]
        0x200031ea:    4282        .B      CMP      r2,r0
        0x200031ec:    d300        ..      BCC      0x200031f0 ; hal_dma_init + 616
        0x200031ee:    e0ac        ..      B        0x2000334a ; hal_dma_init + 962
        0x200031f0:    9704        ..      STR      r7,[sp,#0x10]
        0x200031f2:    0538        8.      LSLS     r0,r7,#20
        0x200031f4:    6ae9        .j      LDR      r1,[r5,#0x2c]
        0x200031f6:    4281        .B      CMP      r1,r0
        0x200031f8:    9f03        ..      LDR      r7,[sp,#0xc]
        0x200031fa:    d300        ..      BCC      0x200031fe ; hal_dma_init + 630
        0x200031fc:    e0aa        ..      B        0x20003354 ; hal_dma_init + 972
        0x200031fe:    4620         F      MOV      r0,r4
        0x20003200:    4631        1F      MOV      r1,r6
        0x20003202:    f7fff9b7    ....    BL       dma_set_dst_scatter_cnt ; 0x20002574
        0x20003206:    6aea        .j      LDR      r2,[r5,#0x2c]
        0x20003208:    4620         F      MOV      r0,r4
        0x2000320a:    4631        1F      MOV      r1,r6
        0x2000320c:    f7fff9d0    ....    BL       dma_set_dst_scatter_interval ; 0x200025b0
        0x20003210:    68e8        .h      LDR      r0,[r5,#0xc]
        0x20003212:    0240        @.      LSLS     r0,r0,#9
        0x20003214:    0f42        B.      LSRS     r2,r0,#29
        0x20003216:    4620         F      MOV      r0,r4
        0x20003218:    4631        1F      MOV      r1,r6
        0x2000321a:    f7fffa1b    ....    BL       dma_set_flowctrl ; 0x20002654
        0x2000321e:    8aa8        ..      LDRH     r0,[r5,#0x14]
        0x20003220:    2207        ."      MOVS     r2,#7
        0x20003222:    4002        .@      ANDS     r2,r2,r0
        0x20003224:    4620         F      MOV      r0,r4
        0x20003226:    4631        1F      MOV      r1,r6
        0x20003228:    f7fff91e    ....    BL       dma_set_channel_priority ; 0x20002468
        0x2000322c:    8aa8        ..      LDRH     r0,[r5,#0x14]
        0x2000322e:    0700        ..      LSLS     r0,r0,#28
        0x20003230:    0fc2        ..      LSRS     r2,r0,#31
        0x20003232:    4620         F      MOV      r0,r4
        0x20003234:    4631        1F      MOV      r1,r6
        0x20003236:    f7fffab3    ....    BL       dma_set_src_handshake_type ; 0x200027a0
        0x2000323a:    8aa8        ..      LDRH     r0,[r5,#0x14]
        0x2000323c:    06c0        ..      LSLS     r0,r0,#27
        0x2000323e:    0fc2        ..      LSRS     r2,r0,#31
        0x20003240:    4620         F      MOV      r0,r4
        0x20003242:    4631        1F      MOV      r1,r6
        0x20003244:    f7fff968    ..h.    BL       dma_set_dst_handshake_type ; 0x20002518
        0x20003248:    8aa8        ..      LDRH     r0,[r5,#0x14]
        0x2000324a:    0701        ..      LSLS     r1,r0,#28
        0x2000324c:    d40c        ..      BMI      0x20003268 ; hal_dma_init + 736
        0x2000324e:    8aea        ..      LDRH     r2,[r5,#0x16]
        0x20003250:    4620         F      MOV      r0,r4
        0x20003252:    4631        1F      MOV      r1,r6
        0x20003254:    f7fffa84    ....    BL       dma_set_src_handshake_if ; 0x20002760
        0x20003258:    7eaa        .~      LDRB     r2,[r5,#0x1a]
        0x2000325a:    9804        ..      LDR      r0,[sp,#0x10]
        0x2000325c:    4002        .@      ANDS     r2,r2,r0
        0x2000325e:    4620         F      MOV      r0,r4
        0x20003260:    4631        1F      MOV      r1,r6
        0x20003262:    f7fffa8d    ....    BL       dma_set_src_handshake_polarity ; 0x20002780
        0x20003266:    8aa8        ..      LDRH     r0,[r5,#0x14]
        0x20003268:    06c0        ..      LSLS     r0,r0,#27
        0x2000326a:    d40b        ..      BMI      0x20003284 ; hal_dma_init + 764
        0x2000326c:    8b2a        *.      LDRH     r2,[r5,#0x18]
        0x2000326e:    4620         F      MOV      r0,r4
        0x20003270:    4631        1F      MOV      r1,r6
        0x20003272:    f7fff931    ..1.    BL       dma_set_dst_handshake_if ; 0x200024d8
        0x20003276:    7ea8        .~      LDRB     r0,[r5,#0x1a]
        0x20003278:    0780        ..      LSLS     r0,r0,#30
        0x2000327a:    0fc2        ..      LSRS     r2,r0,#31
        0x2000327c:    4620         F      MOV      r0,r4
        0x2000327e:    4631        1F      MOV      r1,r6
        0x20003280:    f7fff93a    ..:.    BL       dma_set_dst_handshake_polarity ; 0x200024f8
        0x20003284:    7ea8        .~      LDRB     r0,[r5,#0x1a]
        0x20003286:    06c0        ..      LSLS     r0,r0,#27
        0x20003288:    0fc2        ..      LSRS     r2,r0,#31
        0x2000328a:    4620         F      MOV      r0,r4
        0x2000328c:    4631        1F      MOV      r1,r6
        0x2000328e:    f7fffac9    ....    BL       dma_set_src_status_update_en ; 0x20002824
        0x20003292:    7ea8        .~      LDRB     r0,[r5,#0x1a]
        0x20003294:    0680        ..      LSLS     r0,r0,#26
        0x20003296:    0fc2        ..      LSRS     r2,r0,#31
        0x20003298:    4620         F      MOV      r0,r4
        0x2000329a:    4631        1F      MOV      r1,r6
        0x2000329c:    f7fff9a0    ....    BL       dma_set_dst_status_update_en ; 0x200025e0
        0x200032a0:    7ea8        .~      LDRB     r0,[r5,#0x1a]
        0x200032a2:    06c0        ..      LSLS     r0,r0,#27
        0x200032a4:    463a        :F      MOV      r2,r7
        0x200032a6:    d500        ..      BPL      0x200032aa ; hal_dma_init + 802
        0x200032a8:    6b2a        *k      LDR      r2,[r5,#0x30]
        0x200032aa:    4620         F      MOV      r0,r4
        0x200032ac:    4631        1F      MOV      r1,r6
        0x200032ae:    f7fffaad    ....    BL       dma_set_src_status_addr ; 0x2000280c
        0x200032b2:    7ea8        .~      LDRB     r0,[r5,#0x1a]
        0x200032b4:    0680        ..      LSLS     r0,r0,#26
        0x200032b6:    463a        :F      MOV      r2,r7
        0x200032b8:    d500        ..      BPL      0x200032bc ; hal_dma_init + 820
        0x200032ba:    6b6a        jk      LDR      r2,[r5,#0x34]
        0x200032bc:    4620         F      MOV      r0,r4
        0x200032be:    4631        1F      MOV      r1,r6
        0x200032c0:    f7fff984    ....    BL       dma_set_dst_status_addr ; 0x200025cc
        0x200032c4:    7ea8        .~      LDRB     r0,[r5,#0x1a]
        0x200032c6:    0640        @.      LSLS     r0,r0,#25
        0x200032c8:    0fc2        ..      LSRS     r2,r0,#31
        0x200032ca:    4620         F      MOV      r0,r4
        0x200032cc:    4631        1F      MOV      r1,r6
        0x200032ce:    f7fff9a3    ....    BL       dma_set_fifo_mode ; 0x20002618
        0x200032d2:    7ea8        .~      LDRB     r0,[r5,#0x1a]
        0x200032d4:    09c2        ..      LSRS     r2,r0,#7
        0x200032d6:    4620         F      MOV      r0,r4
        0x200032d8:    4631        1F      MOV      r1,r6
        0x200032da:    f7fff9ab    ....    BL       dma_set_flow_control_mode ; 0x20002634
        0x200032de:    4620         F      MOV      r0,r4
        0x200032e0:    f7fff88a    ....    BL       dma_enable_global ; 0x200023f8
        0x200032e4:    9802        ..      LDR      r0,[sp,#8]
        0x200032e6:    9904        ..      LDR      r1,[sp,#0x10]
        0x200032e8:    7041        Ap      STRB     r1,[r0,#1]
        0x200032ea:    4638        8F      MOV      r0,r7
        0x200032ec:    b005        ..      ADD      sp,sp,#0x14
        0x200032ee:    bdf0        ..      POP      {r4-r7,pc}
        0x200032f0:    206d        m       MOVS     r0,#0x6d
        0x200032f2:    491c        .I      LDR      r1,[pc,#112] ; [0x20003364] = 0x20005872
        0x200032f4:    a21c        ..      ADR      r2,{pc}+0x74 ; 0x20003368
        0x200032f6:    f7fefc31    ..1.    BL       __assert_func ; 0x20001b5c
        0x200032fa:    206e        n       MOVS     r0,#0x6e
        0x200032fc:    4919        .I      LDR      r1,[pc,#100] ; [0x20003364] = 0x20005872
        0x200032fe:    a220         .      ADR      r2,{pc}+0x82 ; 0x20003380
        0x20003300:    f7fefc2c    ..,.    BL       __assert_func ; 0x20001b5c
        0x20003304:    2070        p       MOVS     r0,#0x70
        0x20003306:    4917        .I      LDR      r1,[pc,#92] ; [0x20003364] = 0x20005872
        0x20003308:    4a36        6J      LDR      r2,[pc,#216] ; [0x200033e4] = 0x20005765
        0x2000330a:    f7fefc27    ..'.    BL       __assert_func ; 0x20001b5c
        0x2000330e:    2071        q       MOVS     r0,#0x71
        0x20003310:    4914        .I      LDR      r1,[pc,#80] ; [0x20003364] = 0x20005872
        0x20003312:    4a33        3J      LDR      r2,[pc,#204] ; [0x200033e0] = 0x20005734
        0x20003314:    f7fefc22    ..".    BL       __assert_func ; 0x20001b5c
        0x20003318:    2072        r       MOVS     r0,#0x72
        0x2000331a:    4912        .I      LDR      r1,[pc,#72] ; [0x20003364] = 0x20005872
        0x2000331c:    4a2f        /J      LDR      r2,[pc,#188] ; [0x200033dc] = 0x200056fe
        0x2000331e:    f7fefc1d    ....    BL       __assert_func ; 0x20001b5c
        0x20003322:    2073        s       MOVS     r0,#0x73
        0x20003324:    490f        .I      LDR      r1,[pc,#60] ; [0x20003364] = 0x20005872
        0x20003326:    4a2c        ,J      LDR      r2,[pc,#176] ; [0x200033d8] = 0x200056c8
        0x20003328:    f7fefc18    ....    BL       __assert_func ; 0x20001b5c
        0x2000332c:    2098        .       MOVS     r0,#0x98
        0x2000332e:    490d        .I      LDR      r1,[pc,#52] ; [0x20003364] = 0x20005872
        0x20003330:    a219        ..      ADR      r2,{pc}+0x68 ; 0x20003398
        0x20003332:    f7fefc13    ....    BL       __assert_func ; 0x20001b5c
        0x20003336:    20a6        .       MOVS     r0,#0xa6
        0x20003338:    490a        .I      LDR      r1,[pc,#40] ; [0x20003364] = 0x20005872
        0x2000333a:    4a23        #J      LDR      r2,[pc,#140] ; [0x200033c8] = 0x2000580e
        0x2000333c:    f7fefc0e    ....    BL       __assert_func ; 0x20001b5c
        0x20003340:    20a7        .       MOVS     r0,#0xa7
        0x20003342:    4908        .I      LDR      r1,[pc,#32] ; [0x20003364] = 0x20005872
        0x20003344:    4a21        !J      LDR      r2,[pc,#132] ; [0x200033cc] = 0x20005796
        0x20003346:    f7fefc09    ....    BL       __assert_func ; 0x20001b5c
        0x2000334a:    20ac        .       MOVS     r0,#0xac
        0x2000334c:    4905        .I      LDR      r1,[pc,#20] ; [0x20003364] = 0x20005872
        0x2000334e:    4a20         J      LDR      r2,[pc,#128] ; [0x200033d0] = 0x2000583f
        0x20003350:    f7fefc04    ....    BL       __assert_func ; 0x20001b5c
        0x20003354:    20ad        .       MOVS     r0,#0xad
        0x20003356:    4903        .I      LDR      r1,[pc,#12] ; [0x20003364] = 0x20005872
        0x20003358:    4a1e        .J      LDR      r2,[pc,#120] ; [0x200033d4] = 0x200057d1
        0x2000335a:    f7fefbff    ....    BL       __assert_func ; 0x20001b5c
        0x2000335e:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.0_0
        0x20003360:    40100000    ...@    DCD    1074790400
    __arm_cp.0_1
        0x20003364:    20005872    rX.     DCD    536893554
        0x20003368:    445f5349    IS_D    DCD    1147097929
        0x2000336c:    495f414d    MA_I    DCD    1230979405
        0x20003370:    4154534e    NSTA    DCD    1096045390
        0x20003374:    2845434e    NCE(    DCD    675627854
        0x20003378:    78616d64    dmax    DCD    2019650916
        0x2000337c:    00000029    )...    DCD    41
        0x20003380:    445f5349    IS_D    DCD    1147097929
        0x20003384:    435f414d    MA_C    DCD    1130316109
        0x20003388:    4e4e4148    HANN    DCD    1313751368
        0x2000338c:    63284c45    EL(c    DCD    1663585349
        0x20003390:    786e6168    hanx    DCD    2020499816
        0x20003394:    00000029    )...    DCD    41
        0x20003398:    445f5349    IS_D    DCD    1147097929
        0x2000339c:    545f414d    MA_T    DCD    1415528781
        0x200033a0:    534e4152    RANS    DCD    1397637458
        0x200033a4:    5f524546    FER_    DCD    1599227206
        0x200033a8:    45505954    TYPE    DCD    1162893652
        0x200033ac:    6d646828    (hdm    DCD    1835296808
        0x200033b0:    693e2d61    a->i    DCD    1765682529
        0x200033b4:    2e74696e    nit.    DCD    779381102
        0x200033b8:    6e617274    tran    DCD    1851880052
        0x200033bc:    72656673    sfer    DCD    1919247987
        0x200033c0:    7079745f    _typ    DCD    1887007839
        0x200033c4:    00002965    e)..    DCD    10597
    __arm_cp.0_5
        0x200033c8:    2000580e    .X.     DCD    536893454
    __arm_cp.0_6
        0x200033cc:    20005796    .W.     DCD    536893334
    __arm_cp.0_7
        0x200033d0:    2000583f    ?X.     DCD    536893503
    __arm_cp.0_8
        0x200033d4:    200057d1    .W.     DCD    536893393
    __arm_cp.0_9
        0x200033d8:    200056c8    .V.     DCD    536893128
    __arm_cp.0_10
        0x200033dc:    200056fe    .V.     DCD    536893182
    __arm_cp.0_11
        0x200033e0:    20005734    4W.     DCD    536893236
    __arm_cp.0_12
        0x200033e4:    20005765    eW.     DCD    536893285
    $t
    hal_dma_init_struct_init
        0x200033e8:    b510        ..      PUSH     {r4,lr}
        0x200033ea:    2800        .(      CMP      r0,#0
        0x200033ec:    d025        %.      BEQ      0x2000343a ; hal_dma_init_struct_init + 82
        0x200033ee:    2400        .$      MOVS     r4,#0
        0x200033f0:    6004        .`      STR      r4,[r0,#0]
        0x200033f2:    2109        .!      MOVS     r1,#9
        0x200033f4:    8281        ..      STRH     r1,[r0,#0x14]
        0x200033f6:    2108        .!      MOVS     r1,#8
        0x200033f8:    8241        A.      STRH     r1,[r0,#0x12]
        0x200033fa:    2101        .!      MOVS     r1,#1
        0x200033fc:    6041        A`      STR      r1,[r0,#4]
        0x200033fe:    68c1        .h      LDR      r1,[r0,#0xc]
        0x20003400:    4a0f        .J      LDR      r2,[pc,#60] ; [0x20003440] = 0xffffe000
        0x20003402:    400a        .@      ANDS     r2,r2,r1
        0x20003404:    60c2        .`      STR      r2,[r0,#0xc]
        0x20003406:    7d81        .}      LDRB     r1,[r0,#0x16]
        0x20003408:    2203        ."      MOVS     r2,#3
        0x2000340a:    400a        .@      ANDS     r2,r2,r1
        0x2000340c:    7582        .u      STRB     r2,[r0,#0x16]
        0x2000340e:    7dc1        .}      LDRB     r1,[r0,#0x17]
        0x20003410:    22c0        ."      MOVS     r2,#0xc0
        0x20003412:    400a        .@      ANDS     r2,r2,r1
        0x20003414:    75c2        .u      STRB     r2,[r0,#0x17]
        0x20003416:    6881        .h      LDR      r1,[r0,#8]
        0x20003418:    4a0a        .J      LDR      r2,[pc,#40] ; [0x20003444] = 0xe7880000
        0x2000341a:    400a        .@      ANDS     r2,r2,r1
        0x2000341c:    2105        .!      MOVS     r1,#5
        0x2000341e:    0209        ..      LSLS     r1,r1,#8
        0x20003420:    1851        Q.      ADDS     r1,r2,r1
        0x20003422:    6081        .`      STR      r1,[r0,#8]
        0x20003424:    8a01        ..      LDRH     r1,[r0,#0x10]
        0x20003426:    2218        ."      MOVS     r2,#0x18
        0x20003428:    430a        .C      ORRS     r2,r2,r1
        0x2000342a:    2107        .!      MOVS     r1,#7
        0x2000342c:    438a        .C      BICS     r2,r2,r1
        0x2000342e:    8202        ..      STRH     r2,[r0,#0x10]
        0x20003430:    3018        .0      ADDS     r0,r0,#0x18
        0x20003432:    211c        .!      MOVS     r1,#0x1c
        0x20003434:    f7fef999    ....    BL       __aeabi_memclr4 ; 0x2000176a
        0x20003438:    e000        ..      B        0x2000343c ; hal_dma_init_struct_init + 84
        0x2000343a:    2401        .$      MOVS     r4,#1
        0x2000343c:    4620         F      MOV      r0,r4
        0x2000343e:    bd10        ..      POP      {r4,pc}
    $d
    __arm_cp.3_0
        0x20003440:    ffffe000    ....    DCD    4294959104
    __arm_cp.3_1
        0x20003444:    e7880000    ....    DCD    3884449792
    $t
    hal_dma_poll_transfer
        0x20003448:    b5f0        ..      PUSH     {r4-r7,lr}
        0x2000344a:    b081        ..      SUB      sp,sp,#4
        0x2000344c:    4604        .F      MOV      r4,r0
        0x2000344e:    c860        `.      LDM      r0!,{r5,r6}
        0x20003450:    3808        .8      SUBS     r0,r0,#8
        0x20003452:    4607        .F      MOV      r7,r0
        0x20003454:    3740        @7      ADDS     r7,r7,#0x40
        0x20003456:    4628        (F      MOV      r0,r5
        0x20003458:    4631        1F      MOV      r1,r6
        0x2000345a:    f7feffe5    ....    BL       dma_is_active_channel ; 0x20002428
        0x2000345e:    2800        .(      CMP      r0,#0
        0x20003460:    d1f9        ..      BNE      0x20003456 ; hal_dma_poll_transfer + 14
        0x20003462:    7b20         {      LDRB     r0,[r4,#0xc]
        0x20003464:    07c0        ..      LSLS     r0,r0,#31
        0x20003466:    d005        ..      BEQ      0x20003474 ; hal_dma_poll_transfer + 44
        0x20003468:    4628        (F      MOV      r0,r5
        0x2000346a:    4631        1F      MOV      r1,r6
        0x2000346c:    f7feffd0    ....    BL       dma_get_raw_tfr ; 0x20002410
        0x20003470:    2800        .(      CMP      r0,#0
        0x20003472:    d007        ..      BEQ      0x20003484 ; hal_dma_poll_transfer + 60
        0x20003474:    2001        .       MOVS     r0,#1
        0x20003476:    7078        xp      STRB     r0,[r7,#1]
        0x20003478:    2000        .       MOVS     r0,#0
        0x2000347a:    6620         f      STR      r0,[r4,#0x60]
        0x2000347c:    2100        .!      MOVS     r1,#0
        0x2000347e:    7039        9p      STRB     r1,[r7,#0]
        0x20003480:    b001        ..      ADD      sp,sp,#4
        0x20003482:    bdf0        ..      POP      {r4-r7,pc}
        0x20003484:    2004        .       MOVS     r0,#4
        0x20003486:    7078        xp      STRB     r0,[r7,#1]
        0x20003488:    2001        .       MOVS     r0,#1
        0x2000348a:    e7f6        ..      B        0x2000347a ; hal_dma_poll_transfer + 50
    hal_dma_start
        0x2000348c:    b5f0        ..      PUSH     {r4-r7,lr}
        0x2000348e:    b083        ..      SUB      sp,sp,#0xc
        0x20003490:    4607        .F      MOV      r7,r0
        0x20003492:    2040        @       MOVS     r0,#0x40
        0x20003494:    5c38        8\      LDRB     r0,[r7,r0]
        0x20003496:    2402        .$      MOVS     r4,#2
        0x20003498:    2801        .(      CMP      r0,#1
        0x2000349a:    d026        &.      BEQ      0x200034ea ; hal_dma_start + 94
        0x2000349c:    6838        8h      LDR      r0,[r7,#0]
        0x2000349e:    9002        ..      STR      r0,[sp,#8]
        0x200034a0:    687e        ~h      LDR      r6,[r7,#4]
        0x200034a2:    4638        8F      MOV      r0,r7
        0x200034a4:    3040        @0      ADDS     r0,r0,#0x40
        0x200034a6:    2501        .%      MOVS     r5,#1
        0x200034a8:    7005        .p      STRB     r5,[r0,#0]
        0x200034aa:    7845        Ex      LDRB     r5,[r0,#1]
        0x200034ac:    2d01        .-      CMP      r5,#1
        0x200034ae:    d11a        ..      BNE      0x200034e6 ; hal_dma_start + 90
        0x200034b0:    9c08        ..      LDR      r4,[sp,#0x20]
        0x200034b2:    9401        ..      STR      r4,[sp,#4]
        0x200034b4:    2402        .$      MOVS     r4,#2
        0x200034b6:    7044        Dp      STRB     r4,[r0,#1]
        0x200034b8:    2400        .$      MOVS     r4,#0
        0x200034ba:    663c        <f      STR      r4,[r7,#0x60]
        0x200034bc:    4638        8F      MOV      r0,r7
        0x200034be:    f7fff9d1    ....    BL       dma_setconfig ; 0x20002864
        0x200034c2:    9d02        ..      LDR      r5,[sp,#8]
        0x200034c4:    4628        (F      MOV      r0,r5
        0x200034c6:    4631        1F      MOV      r1,r6
        0x200034c8:    f7feff10    ....    BL       dma_clear_block_done_flag ; 0x200022ec
        0x200034cc:    9801        ..      LDR      r0,[sp,#4]
        0x200034ce:    63b8        .c      STR      r0,[r7,#0x38]
        0x200034d0:    63fc        .c      STR      r4,[r7,#0x3c]
        0x200034d2:    4628        (F      MOV      r0,r5
        0x200034d4:    4631        1F      MOV      r1,r6
        0x200034d6:    4622        "F      MOV      r2,r4
        0x200034d8:    f7fff8cc    ....    BL       dma_set_int_en ; 0x20002674
        0x200034dc:    4628        (F      MOV      r0,r5
        0x200034de:    4631        1F      MOV      r1,r6
        0x200034e0:    f7feff7e    ..~.    BL       dma_enable_channel ; 0x200023e0
        0x200034e4:    e001        ..      B        0x200034ea ; hal_dma_start + 94
        0x200034e6:    2100        .!      MOVS     r1,#0
        0x200034e8:    7001        .p      STRB     r1,[r0,#0]
        0x200034ea:    4620         F      MOV      r0,r4
        0x200034ec:    b003        ..      ADD      sp,sp,#0xc
        0x200034ee:    bdf0        ..      POP      {r4-r7,pc}
    hal_dualtimer_delay_us
        0x200034f0:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x200034f2:    b082        ..      SUB      sp,sp,#8
        0x200034f4:    4605        .F      MOV      r5,r0
        0x200034f6:    f7fefc11    ....    BL       clk_mcu_get ; 0x20001d1c
        0x200034fa:    490a        .I      LDR      r1,[pc,#40] ; [0x20003524] = 0xf4240
        0x200034fc:    f7fef938    ..8.    BL       __aeabi_uidiv ; 0x20001770
        0x20003500:    4604        .F      MOV      r4,r0
        0x20003502:    436c        lC      MULS     r4,r5,r4
        0x20003504:    d00b        ..      BEQ      0x2000351e ; hal_dualtimer_delay_us + 46
        0x20003506:    2001        .       MOVS     r0,#1
        0x20003508:    f7fff9ca    ....    BL       dualtimer_get_value ; 0x200028a0
        0x2000350c:    4605        .F      MOV      r5,r0
        0x2000350e:    2001        .       MOVS     r0,#1
        0x20003510:    f7fff9c6    ....    BL       dualtimer_get_value ; 0x200028a0
        0x20003514:    9001        ..      STR      r0,[sp,#4]
        0x20003516:    9801        ..      LDR      r0,[sp,#4]
        0x20003518:    1a28        (.      SUBS     r0,r5,r0
        0x2000351a:    42a0        .B      CMP      r0,r4
        0x2000351c:    d3f7        ..      BCC      0x2000350e ; hal_dualtimer_delay_us + 30
        0x2000351e:    b002        ..      ADD      sp,sp,#8
        0x20003520:    bdb0        ..      POP      {r4,r5,r7,pc}
        0x20003522:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.5_0
        0x20003524:    000f4240    @B..    DCD    1000000
    $t
    hal_dualtimer_init
        0x20003528:    b570        p.      PUSH     {r4-r6,lr}
        0x2000352a:    b082        ..      SUB      sp,sp,#8
        0x2000352c:    f7fff9d6    ....    BL       dualtimer_init ; 0x200028dc
        0x20003530:    466d        mF      MOV      r5,sp
        0x20003532:    4628        (F      MOV      r0,r5
        0x20003534:    f7fff9ac    ....    BL       dualtimer_get_default_config ; 0x20002890
        0x20003538:    2401        .$      MOVS     r4,#1
        0x2000353a:    702c        ,p      STRB     r4,[r5,#0]
        0x2000353c:    806c        l.      STRH     r4,[r5,#2]
        0x2000353e:    2600        .&      MOVS     r6,#0
        0x20003540:    4628        (F      MOV      r0,r5
        0x20003542:    4631        1F      MOV      r1,r6
        0x20003544:    f7fff9ce    ....    BL       dualtimer_set_config ; 0x200028e4
        0x20003548:    4628        (F      MOV      r0,r5
        0x2000354a:    f7fff9a1    ....    BL       dualtimer_get_default_config ; 0x20002890
        0x2000354e:    70ee        .p      STRB     r6,[r5,#3]
        0x20003550:    702c        ,p      STRB     r4,[r5,#0]
        0x20003552:    4628        (F      MOV      r0,r5
        0x20003554:    4621        !F      MOV      r1,r4
        0x20003556:    f7fff9c5    ....    BL       dualtimer_set_config ; 0x200028e4
        0x2000355a:    4630        0F      MOV      r0,r6
        0x2000355c:    f7fff9de    ....    BL       dualtimer_start ; 0x2000291c
        0x20003560:    4620         F      MOV      r0,r4
        0x20003562:    f7fff9db    ....    BL       dualtimer_start ; 0x2000291c
        0x20003566:    4803        .H      LDR      r0,[pc,#12] ; [0x20003574] = 0xe000e280
        0x20003568:    2110        .!      MOVS     r1,#0x10
        0x2000356a:    6001        .`      STR      r1,[r0,#0]
        0x2000356c:    4802        .H      LDR      r0,[pc,#8] ; [0x20003578] = 0xe000e100
        0x2000356e:    6001        .`      STR      r1,[r0,#0]
        0x20003570:    b002        ..      ADD      sp,sp,#8
        0x20003572:    bd70        p.      POP      {r4-r6,pc}
    $d
    __arm_cp.0_0
        0x20003574:    e000e280    ....    DCD    3758154368
    __arm_cp.0_1
        0x20003578:    e000e100    ....    DCD    3758153984
    $t
    hal_fft_init
        0x2000357c:    b580        ..      PUSH     {r7,lr}
        0x2000357e:    f7fffb05    ....    BL       fft_dev_init ; 0x20002b8c
        0x20003582:    4802        .H      LDR      r0,[pc,#8] ; [0x2000358c] = 0x20003cd5
        0x20003584:    f7fffb3c    ..<.    BL       fft_irq_callback_set ; 0x20002c00
        0x20003588:    bd80        ..      POP      {r7,pc}
        0x2000358a:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.1_0
        0x2000358c:    20003cd5    .<.     DCD    536886485
    $t
    hal_fft_set_config
        0x20003590:    b5f0        ..      PUSH     {r4-r7,lr}
        0x20003592:    b089        ..      SUB      sp,sp,#0x24
        0x20003594:    2807        .(      CMP      r0,#7
        0x20003596:    d900        ..      BLS      0x2000359a ; hal_fft_set_config + 10
        0x20003598:    e14b        K.      B        0x20003832 ; hal_fft_set_config + 674
        0x2000359a:    460c        .F      MOV      r4,r1
        0x2000359c:    4478        xD      ADD      r0,r0,pc
        0x2000359e:    7900        .y      LDRB     r0,[r0,#4]
        0x200035a0:    0040        @.      LSLS     r0,r0,#1
        0x200035a2:    4487        .D      ADD      pc,pc,r0
    $d
        0x200035a4:    0313030d    ....    DCD    51577613
        0x200035a8:    3f914a07    .J.?    DCD    1066486279
    $t
        0x200035ac:    4620         F      MOV      r0,r4
        0x200035ae:    f001fec1    ....    BL       winCfgInit ; 0x20005334
        0x200035b2:    e13e        >.      B        0x20003832 ; hal_fft_set_config + 674
        0x200035b4:    8825        %.      LDRH     r5,[r4,#0]
        0x200035b6:    07e8        ..      LSLS     r0,r5,#31
        0x200035b8:    d000        ..      BEQ      0x200035bc ; hal_fft_set_config + 44
        0x200035ba:    e094        ..      B        0x200036e6 ; hal_fft_set_config + 342
        0x200035bc:    2000        .       MOVS     r0,#0
        0x200035be:    e0f8        ..      B        0x200037b2 ; hal_fft_set_config + 546
        0x200035c0:    8825        %.      LDRH     r5,[r4,#0]
        0x200035c2:    07e8        ..      LSLS     r0,r5,#31
        0x200035c4:    d000        ..      BEQ      0x200035c8 ; hal_fft_set_config + 56
        0x200035c6:    e0b8        ..      B        0x2000373a ; hal_fft_set_config + 426
        0x200035c8:    2000        .       MOVS     r0,#0
        0x200035ca:    e0d3        ..      B        0x20003774 ; hal_fft_set_config + 484
        0x200035cc:    8860        `.      LDRH     r0,[r4,#2]
        0x200035ce:    f7fffb69    ..i.    BL       fft_rank_id_get ; 0x20002ca4
        0x200035d2:    9005        ..      STR      r0,[sp,#0x14]
        0x200035d4:    88a0        ..      LDRH     r0,[r4,#4]
        0x200035d6:    9008        ..      STR      r0,[sp,#0x20]
        0x200035d8:    8827        '.      LDRH     r7,[r4,#0]
        0x200035da:    6960        `i      LDR      r0,[r4,#0x14]
        0x200035dc:    4996        .I      LDR      r1,[pc,#600] ; [0x20003838] = 0x20005b38
        0x200035de:    6688        .f      STR      r0,[r1,#0x68]
        0x200035e0:    2501        .%      MOVS     r5,#1
        0x200035e2:    4638        8F      MOV      r0,r7
        0x200035e4:    4028        (@      ANDS     r0,r0,r5
        0x200035e6:    8921        !.      LDRH     r1,[r4,#8]
        0x200035e8:    9107        ..      STR      r1,[sp,#0x1c]
        0x200035ea:    68e1        .h      LDR      r1,[r4,#0xc]
        0x200035ec:    9106        ..      STR      r1,[sp,#0x18]
        0x200035ee:    88e6        ..      LDRH     r6,[r4,#6]
        0x200035f0:    6924        $i      LDR      r4,[r4,#0x10]
        0x200035f2:    f7fffafb    ....    BL       fft_input_data_type_set ; 0x20002bec
        0x200035f6:    9400        ..      STR      r4,[sp,#0]
        0x200035f8:    201f        .       MOVS     r0,#0x1f
        0x200035fa:    9905        ..      LDR      r1,[sp,#0x14]
        0x200035fc:    4008        .@      ANDS     r0,r0,r1
        0x200035fe:    0139        9.      LSLS     r1,r7,#4
        0x20003600:    2220         "      MOVS     r2,#0x20
        0x20003602:    400a        .@      ANDS     r2,r2,r1
        0x20003604:    1880        ..      ADDS     r0,r0,r2
        0x20003606:    9908        ..      LDR      r1,[sp,#0x20]
        0x20003608:    0409        ..      LSLS     r1,r1,#16
        0x2000360a:    1840        @.      ADDS     r0,r0,r1
        0x2000360c:    08b9        ..      LSRS     r1,r7,#2
        0x2000360e:    0432        2.      LSLS     r2,r6,#16
        0x20003610:    1851        Q.      ADDS     r1,r2,r1
        0x20003612:    9a07        ..      LDR      r2,[sp,#0x1c]
        0x20003614:    9b06        ..      LDR      r3,[sp,#0x18]
        0x20003616:    f7fffb7b    ..{.    BL       fft_user_fft_cfg ; 0x20002d10
        0x2000361a:    2103        .!      MOVS     r1,#3
        0x2000361c:    4628        (F      MOV      r0,r5
        0x2000361e:    f7fffaf3    ....    BL       fft_irq_enable ; 0x20002c08
        0x20003622:    e106        ..      B        0x20003832 ; hal_fft_set_config + 674
        0x20003624:    6860        `h      LDR      r0,[r4,#4]
        0x20003626:    f7fffbcd    ....    BL       fft_user_fft_outbuf_set ; 0x20002dc4
        0x2000362a:    6820         h      LDR      r0,[r4,#0]
        0x2000362c:    f7fffbbe    ....    BL       fft_user_fft_inbuf_set ; 0x20002dac
        0x20003630:    8961        a.      LDRH     r1,[r4,#0xa]
        0x20003632:    8920         .      LDRH     r0,[r4,#8]
        0x20003634:    f7fffba6    ....    BL       fft_user_fft_frm_cfg ; 0x20002d84
        0x20003638:    e0fb        ..      B        0x20003832 ; hal_fft_set_config + 674
        0x2000363a:    7827        'x      LDRB     r7,[r4,#0]
        0x2000363c:    07f8        ..      LSLS     r0,r7,#31
        0x2000363e:    d100        ..      BNE      0x20003642 ; hal_fft_set_config + 178
        0x20003640:    e0f2        ..      B        0x20003828 ; hal_fft_set_config + 664
        0x20003642:    88a0        ..      LDRH     r0,[r4,#4]
        0x20003644:    f7fffb2e    ....    BL       fft_rank_id_get ; 0x20002ca4
        0x20003648:    9007        ..      STR      r0,[sp,#0x1c]
        0x2000364a:    88e0        ..      LDRH     r0,[r4,#6]
        0x2000364c:    f7fffb2a    ..*.    BL       fft_rank_id_get ; 0x20002ca4
        0x20003650:    9008        ..      STR      r0,[sp,#0x20]
        0x20003652:    78a0        .x      LDRB     r0,[r4,#2]
        0x20003654:    9006        ..      STR      r0,[sp,#0x18]
        0x20003656:    78e0        .x      LDRB     r0,[r4,#3]
        0x20003658:    9005        ..      STR      r0,[sp,#0x14]
        0x2000365a:    7860        `x      LDRB     r0,[r4,#1]
        0x2000365c:    9002        ..      STR      r0,[sp,#8]
        0x2000365e:    6925        %i      LDR      r5,[r4,#0x10]
        0x20003660:    4975        uI      LDR      r1,[pc,#468] ; [0x20003838] = 0x20005b38
        0x20003662:    638d        .c      STR      r5,[r1,#0x38]
        0x20003664:    640d        .d      STR      r5,[r1,#0x40]
        0x20003666:    4875        uH      LDR      r0,[pc,#468] ; [0x2000383c] = 0x20002bc5
        0x20003668:    6508        .e      STR      r0,[r1,#0x50]
        0x2000366a:    89a0        ..      LDRH     r0,[r4,#0xc]
        0x2000366c:    8963        c.      LDRH     r3,[r4,#0xa]
        0x2000366e:    9304        ..      STR      r3,[sp,#0x10]
        0x20003670:    4602        .F      MOV      r2,r0
        0x20003672:    435a        ZC      MULS     r2,r3,r2
        0x20003674:    0093        ..      LSLS     r3,r2,#2
        0x20003676:    9303        ..      STR      r3,[sp,#0xc]
        0x20003678:    073e        >.      LSLS     r6,r7,#28
        0x2000367a:    0ff2        ..      LSRS     r2,r6,#31
        0x2000367c:    1c52        R.      ADDS     r2,r2,#1
        0x2000367e:    435a        ZC      MULS     r2,r3,r2
        0x20003680:    644a        Jd      STR      r2,[r1,#0x44]
        0x20003682:    0fb6        ..      LSRS     r6,r6,#30
        0x20003684:    9907        ..      LDR      r1,[sp,#0x1c]
        0x20003686:    040b        ..      LSLS     r3,r1,#16
        0x20003688:    199b        ..      ADDS     r3,r3,r6
        0x2000368a:    9902        ..      LDR      r1,[sp,#8]
        0x2000368c:    064e        N.      LSLS     r6,r1,#25
        0x2000368e:    0df6        ..      LSRS     r6,r6,#23
        0x20003690:    18f3        ..      ADDS     r3,r6,r3
        0x20003692:    9905        ..      LDR      r1,[sp,#0x14]
        0x20003694:    040e        ..      LSLS     r6,r1,#16
        0x20003696:    9906        ..      LDR      r1,[sp,#0x18]
        0x20003698:    0209        ..      LSLS     r1,r1,#8
        0x2000369a:    1989        ..      ADDS     r1,r1,r6
        0x2000369c:    08c9        ..      LSRS     r1,r1,#3
        0x2000369e:    267f        .&      MOVS     r6,#0x7f
        0x200036a0:    0276        v.      LSLS     r6,r6,#9
        0x200036a2:    400e        .@      ANDS     r6,r6,r1
        0x200036a4:    199b        ..      ADDS     r3,r3,r6
        0x200036a6:    0400        ..      LSLS     r0,r0,#16
        0x200036a8:    9904        ..      LDR      r1,[sp,#0x10]
        0x200036aa:    1846        F.      ADDS     r6,r0,r1
        0x200036ac:    9808        ..      LDR      r0,[sp,#0x20]
        0x200036ae:    b280        ..      UXTH     r0,r0
        0x200036b0:    8921        !.      LDRH     r1,[r4,#8]
        0x200036b2:    0409        ..      LSLS     r1,r1,#16
        0x200036b4:    1808        ..      ADDS     r0,r1,r0
        0x200036b6:    9008        ..      STR      r0,[sp,#0x20]
        0x200036b8:    9803        ..      LDR      r0,[sp,#0xc]
        0x200036ba:    1940        @.      ADDS     r0,r0,r5
        0x200036bc:    9006        ..      STR      r0,[sp,#0x18]
        0x200036be:    2f20         /      CMP      r7,#0x20
        0x200036c0:    9307        ..      STR      r3,[sp,#0x1c]
        0x200036c2:    d27f        ..      BCS      0x200037c4 ; hal_fft_set_config + 564
        0x200036c4:    495c        \I      LDR      r1,[pc,#368] ; [0x20003838] = 0x20005b38
        0x200036c6:    e081        ..      B        0x200037cc ; hal_fft_set_config + 572
        0x200036c8:    6860        `h      LDR      r0,[r4,#4]
        0x200036ca:    f7fefb0d    ....    BL       cfar_vel_dim_cfg ; 0x20001ce8
        0x200036ce:    6820         h      LDR      r0,[r4,#0]
        0x200036d0:    f7fefaec    ....    BL       cfar_range_dim_cfg ; 0x20001cac
        0x200036d4:    68a0        .h      LDR      r0,[r4,#8]
        0x200036d6:    f7fefa9f    ....    BL       cfar_abs_threshold_cfg ; 0x20001c18
        0x200036da:    4622        "F      MOV      r2,r4
        0x200036dc:    320c        .2      ADDS     r2,r2,#0xc
        0x200036de:    ca07        ..      LDM      r2,{r0-r2}
        0x200036e0:    f7fefaa0    ....    BL       cfar_det_bmap_addr_cfg ; 0x20001c24
        0x200036e4:    e0a5        ..      B        0x20003832 ; hal_fft_set_config + 674
        0x200036e6:    0928        (.      LSRS     r0,r5,#4
        0x200036e8:    f7fffadc    ....    BL       fft_rank_id_get ; 0x20002ca4
        0x200036ec:    9005        ..      STR      r0,[sp,#0x14]
        0x200036ee:    8860        `.      LDRH     r0,[r4,#2]
        0x200036f0:    9006        ..      STR      r0,[sp,#0x18]
        0x200036f2:    88a7        ..      LDRH     r7,[r4,#4]
        0x200036f4:    88e0        ..      LDRH     r0,[r4,#6]
        0x200036f6:    4b50        PK      LDR      r3,[pc,#320] ; [0x20003838] = 0x20005b38
        0x200036f8:    4a50        PJ      LDR      r2,[pc,#320] ; [0x2000383c] = 0x20002bc5
        0x200036fa:    635a        Zc      STR      r2,[r3,#0x34]
        0x200036fc:    68a6        .h      LDR      r6,[r4,#8]
        0x200036fe:    61de        .a      STR      r6,[r3,#0x1c]
        0x20003700:    9008        ..      STR      r0,[sp,#0x20]
        0x20003702:    4602        .F      MOV      r2,r0
        0x20003704:    437a        zC      MULS     r2,r7,r2
        0x20003706:    0091        ..      LSLS     r1,r2,#2
        0x20003708:    076a        j.      LSLS     r2,r5,#29
        0x2000370a:    0fd0        ..      LSRS     r0,r2,#31
        0x2000370c:    1c42        B.      ADDS     r2,r0,#1
        0x2000370e:    434a        JC      MULS     r2,r1,r2
        0x20003710:    625e        ^b      STR      r6,[r3,#0x24]
        0x20003712:    629a        .b      STR      r2,[r3,#0x28]
        0x20003714:    1989        ..      ADDS     r1,r1,r6
        0x20003716:    9107        ..      STR      r1,[sp,#0x1c]
        0x20003718:    9905        ..      LDR      r1,[sp,#0x14]
        0x2000371a:    0709        ..      LSLS     r1,r1,#28
        0x2000371c:    0ec9        ..      LSRS     r1,r1,#27
        0x2000371e:    1808        ..      ADDS     r0,r1,r0
        0x20003720:    0439        9.      LSLS     r1,r7,#16
        0x20003722:    180f        ..      ADDS     r7,r1,r0
        0x20003724:    200f        .       MOVS     r0,#0xf
        0x20003726:    9906        ..      LDR      r1,[sp,#0x18]
        0x20003728:    4008        .@      ANDS     r0,r0,r1
        0x2000372a:    0909        ..      LSRS     r1,r1,#4
        0x2000372c:    0409        ..      LSLS     r1,r1,#16
        0x2000372e:    1809        ..      ADDS     r1,r1,r0
        0x20003730:    0728        (.      LSLS     r0,r5,#28
        0x20003732:    9106        ..      STR      r1,[sp,#0x18]
        0x20003734:    d427        '.      BMI      0x20003786 ; hal_fft_set_config + 502
        0x20003736:    4940        @I      LDR      r1,[pc,#256] ; [0x20003838] = 0x20005b38
        0x20003738:    e029        ).      B        0x2000378e ; hal_fft_set_config + 510
        0x2000373a:    8860        `.      LDRH     r0,[r4,#2]
        0x2000373c:    4b3e        >K      LDR      r3,[pc,#248] ; [0x20003838] = 0x20005b38
        0x2000373e:    493f        ?I      LDR      r1,[pc,#252] ; [0x2000383c] = 0x20002bc5
        0x20003740:    6199        .a      STR      r1,[r3,#0x18]
        0x20003742:    6862        bh      LDR      r2,[r4,#4]
        0x20003744:    609a        .`      STR      r2,[r3,#8]
        0x20003746:    601a        .`      STR      r2,[r3,#0]
        0x20003748:    08e9        ..      LSRS     r1,r5,#3
        0x2000374a:    07ae        ..      LSLS     r6,r5,#30
        0x2000374c:    0ff7        ..      LSRS     r7,r6,#31
        0x2000374e:    1c7e        ~.      ADDS     r6,r7,#1
        0x20003750:    434e        NC      MULS     r6,r1,r6
        0x20003752:    4346        FC      MULS     r6,r0,r6
        0x20003754:    0076        v.      LSLS     r6,r6,#1
        0x20003756:    60de        .`      STR      r6,[r3,#0xc]
        0x20003758:    0400        ..      LSLS     r0,r0,#16
        0x2000375a:    19c0        ..      ADDS     r0,r0,r7
        0x2000375c:    076d        m.      LSLS     r5,r5,#29
        0x2000375e:    d502        ..      BPL      0x20003766 ; hal_fft_set_config + 470
        0x20003760:    68a5        .h      LDR      r5,[r4,#8]
        0x20003762:    611d        .a      STR      r5,[r3,#0x10]
        0x20003764:    0076        v.      LSLS     r6,r6,#1
        0x20003766:    18b5        ..      ADDS     r5,r6,r2
        0x20003768:    605d        ]`      STR      r5,[r3,#4]
        0x2000376a:    68e5        .h      LDR      r5,[r4,#0xc]
        0x2000376c:    615d        ]a      STR      r5,[r3,#0x14]
        0x2000376e:    f7fff9c1    ....    BL       fft_adc_rdat_cfg ; 0x20002af4
        0x20003772:    2001        .       MOVS     r0,#1
        0x20003774:    2100        .!      MOVS     r1,#0
        0x20003776:    f7fffa47    ..G.    BL       fft_irq_enable ; 0x20002c08
        0x2000377a:    8821        !.      LDRH     r1,[r4,#0]
        0x2000377c:    2001        .       MOVS     r0,#1
        0x2000377e:    4008        .@      ANDS     r0,r0,r1
        0x20003780:    f7fff9e2    ....    BL       fft_adc_rdat_enable ; 0x20002b48
        0x20003784:    e055        U.      B        0x20003832 ; hal_fft_set_config + 674
        0x20003786:    68e0        .h      LDR      r0,[r4,#0xc]
        0x20003788:    492b        +I      LDR      r1,[pc,#172] ; [0x20003838] = 0x20005b38
        0x2000378a:    62c8        .b      STR      r0,[r1,#0x2c]
        0x2000378c:    0052        R.      LSLS     r2,r2,#1
        0x2000378e:    1990        ..      ADDS     r0,r2,r6
        0x20003790:    6208        .b      STR      r0,[r1,#0x20]
        0x20003792:    6920         i      LDR      r0,[r4,#0x10]
        0x20003794:    6308        .c      STR      r0,[r1,#0x30]
        0x20003796:    2002        .       MOVS     r0,#2
        0x20003798:    4005        .@      ANDS     r5,r5,r0
        0x2000379a:    0868        h.      LSRS     r0,r5,#1
        0x2000379c:    f7fff9ec    ....    BL       fft_dc_cut_enable ; 0x20002b78
        0x200037a0:    9807        ..      LDR      r0,[sp,#0x1c]
        0x200037a2:    9000        ..      STR      r0,[sp,#0]
        0x200037a4:    4638        8F      MOV      r0,r7
        0x200037a6:    9906        ..      LDR      r1,[sp,#0x18]
        0x200037a8:    9a08        ..      LDR      r2,[sp,#0x20]
        0x200037aa:    4633        3F      MOV      r3,r6
        0x200037ac:    f7fff8ea    ....    BL       fft_adc_1d_fft_cfg ; 0x20002984
        0x200037b0:    2001        .       MOVS     r0,#1
        0x200037b2:    2501        .%      MOVS     r5,#1
        0x200037b4:    4629        )F      MOV      r1,r5
        0x200037b6:    f7fffa27    ..'.    BL       fft_irq_enable ; 0x20002c08
        0x200037ba:    8820         .      LDRH     r0,[r4,#0]
        0x200037bc:    4028        (@      ANDS     r0,r0,r5
        0x200037be:    f7fff91b    ....    BL       fft_adc_1d_fft_enable ; 0x200029f8
        0x200037c2:    e036        6.      B        0x20003832 ; hal_fft_set_config + 674
        0x200037c4:    6960        `i      LDR      r0,[r4,#0x14]
        0x200037c6:    491c        .I      LDR      r1,[pc,#112] ; [0x20003838] = 0x20005b38
        0x200037c8:    6488        .d      STR      r0,[r1,#0x48]
        0x200037ca:    0052        R.      LSLS     r2,r2,#1
        0x200037cc:    1950        P.      ADDS     r0,r2,r5
        0x200037ce:    63c8        .c      STR      r0,[r1,#0x3c]
        0x200037d0:    69a0        .i      LDR      r0,[r4,#0x18]
        0x200037d2:    64c8        .d      STR      r0,[r1,#0x4c]
        0x200037d4:    2002        .       MOVS     r0,#2
        0x200037d6:    4007        .@      ANDS     r7,r7,r0
        0x200037d8:    0878        x.      LSRS     r0,r7,#1
        0x200037da:    f7fff9cd    ....    BL       fft_dc_cut_enable ; 0x20002b78
        0x200037de:    9806        ..      LDR      r0,[sp,#0x18]
        0x200037e0:    9000        ..      STR      r0,[sp,#0]
        0x200037e2:    9807        ..      LDR      r0,[sp,#0x1c]
        0x200037e4:    9908        ..      LDR      r1,[sp,#0x20]
        0x200037e6:    4632        2F      MOV      r2,r6
        0x200037e8:    462b        +F      MOV      r3,r5
        0x200037ea:    f7fff90f    ....    BL       fft_adc_2d_fft_cfg ; 0x20002a0c
        0x200037ee:    7820         x      LDRB     r0,[r4,#0]
        0x200037f0:    06c0        ..      LSLS     r0,r0,#27
        0x200037f2:    d40b        ..      BMI      0x2000380c ; hal_fft_set_config + 636
        0x200037f4:    2500        .%      MOVS     r5,#0
        0x200037f6:    4628        (F      MOV      r0,r5
        0x200037f8:    f7fefa2c    ..,.    BL       cfar_enable ; 0x20001c54
        0x200037fc:    4628        (F      MOV      r0,r5
        0x200037fe:    f7fefa35    ..5.    BL       cfar_irq_enable ; 0x20001c6c
        0x20003802:    2001        .       MOVS     r0,#1
        0x20003804:    2102        .!      MOVS     r1,#2
        0x20003806:    f7fff9ff    ....    BL       fft_irq_enable ; 0x20002c08
        0x2000380a:    e00d        ..      B        0x20003828 ; hal_fft_set_config + 664
        0x2000380c:    2000        .       MOVS     r0,#0
        0x2000380e:    2102        .!      MOVS     r1,#2
        0x20003810:    f7fff9fa    ....    BL       fft_irq_enable ; 0x20002c08
        0x20003814:    480a        .H      LDR      r0,[pc,#40] ; [0x20003840] = 0x20003ca9
        0x20003816:    f7fefa25    ..%.    BL       cfar_irq_callback_set ; 0x20001c64
        0x2000381a:    2501        .%      MOVS     r5,#1
        0x2000381c:    4628        (F      MOV      r0,r5
        0x2000381e:    f7fefa19    ....    BL       cfar_enable ; 0x20001c54
        0x20003822:    4628        (F      MOV      r0,r5
        0x20003824:    f7fefa22    ..".    BL       cfar_irq_enable ; 0x20001c6c
        0x20003828:    7821        !x      LDRB     r1,[r4,#0]
        0x2000382a:    2001        .       MOVS     r0,#1
        0x2000382c:    4008        .@      ANDS     r0,r0,r1
        0x2000382e:    f7fff937    ..7.    BL       fft_adc_2d_fft_enable ; 0x20002aa0
        0x20003832:    b009        ..      ADD      sp,sp,#0x24
        0x20003834:    bdf0        ..      POP      {r4-r7,pc}
        0x20003836:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.6_0
        0x20003838:    20005b38    8[.     DCD    536894264
    __arm_cp.6_1
        0x2000383c:    20002bc5    .+.     DCD    536882117
    __arm_cp.6_2
        0x20003840:    20003ca9    .<.     DCD    536886441
    $t
    hal_radar_init
        0x20003844:    b5f0        ..      PUSH     {r4-r7,lr}
        0x20003846:    b0ad        ..      SUB      sp,sp,#0xb4
        0x20003848:    9104        ..      STR      r1,[sp,#0x10]
        0x2000384a:    4605        .F      MOV      r5,r0
        0x2000384c:    a80b        ..      ADD      r0,sp,#0x2c
        0x2000384e:    2400        .$      MOVS     r4,#0
        0x20003850:    7084        .p      STRB     r4,[r0,#2]
        0x20003852:    8004        ..      STRH     r4,[r0,#0]
        0x20003854:    2701        .'      MOVS     r7,#1
        0x20003856:    4638        8F      MOV      r0,r7
        0x20003858:    f7fefd44    ..D.    BL       delay_us ; 0x200022e4
        0x2000385c:    9417        ..      STR      r4,[sp,#0x5c]
        0x2000385e:    9416        ..      STR      r4,[sp,#0x58]
        0x20003860:    f001fb66    ..f.    BL       spi_flash_init ; 0x20004f30
        0x20003864:    a816        ..      ADD      r0,sp,#0x58
        0x20003866:    f000fc47    ..G.    BL       radar_drv_get_uuid ; 0x200040f8
        0x2000386a:    499b        .I      LDR      r1,[pc,#620] ; [0x20003ad8] = 0x20005d20
        0x2000386c:    9816        ..      LDR      r0,[sp,#0x58]
        0x2000386e:    6008        .`      STR      r0,[r1,#0]
        0x20003870:    f7fdfefe    ....    BL       srand ; 0x20001670
        0x20003874:    2031        1       MOVS     r0,#0x31
        0x20003876:    00c0        ..      LSLS     r0,r0,#3
        0x20003878:    1828        (.      ADDS     r0,r5,r0
        0x2000387a:    9002        ..      STR      r0,[sp,#8]
        0x2000387c:    f001fc20    .. .    BL       sys_clk_enable_radar ; 0x200050c0
        0x20003880:    9508        ..      STR      r5,[sp,#0x20]
        0x20003882:    35cd        .5      ADDS     r5,r5,#0xcd
        0x20003884:    4620         F      MOV      r0,r4
        0x20003886:    f001fe05    ....    BL       $Ven$TT$L$$pmu_mode_set ; 0x20005494
        0x2000388a:    9003        ..      STR      r0,[sp,#0xc]
        0x2000388c:    1e68        h.      SUBS     r0,r5,#1
        0x2000388e:    8800        ..      LDRH     r0,[r0,#0]
        0x20003890:    a925        %.      ADD      r1,sp,#0x94
        0x20003892:    8088        ..      STRH     r0,[r1,#4]
        0x20003894:    1f68        h.      SUBS     r0,r5,#5
        0x20003896:    6800        .h      LDR      r0,[r0,#0]
        0x20003898:    9025        %.      STR      r0,[sp,#0x94]
        0x2000389a:    b2e0        ..      UXTB     r0,r4
        0x2000389c:    f001faf6    ....    BL       radar_tx_profile_config ; 0x20004e8c
        0x200038a0:    3508        .5      ADDS     r5,r5,#8
        0x200038a2:    1c64        d.      ADDS     r4,r4,#1
        0x200038a4:    2c08        .,      CMP      r4,#8
        0x200038a6:    d1f1        ..      BNE      0x2000388c ; hal_radar_init + 72
        0x200038a8:    2019        .       MOVS     r0,#0x19
        0x200038aa:    0100        ..      LSLS     r0,r0,#4
        0x200038ac:    9005        ..      STR      r0,[sp,#0x14]
        0x200038ae:    20ff        .       MOVS     r0,#0xff
        0x200038b0:    9001        ..      STR      r0,[sp,#4]
        0x200038b2:    00c0        ..      LSLS     r0,r0,#3
        0x200038b4:    9007        ..      STR      r0,[sp,#0x1c]
        0x200038b6:    20bf        .       MOVS     r0,#0xbf
        0x200038b8:    43c4        .C      MVNS     r4,r0
        0x200038ba:    4622        "F      MOV      r2,r4
        0x200038bc:    32bf        .2      ADDS     r2,r2,#0xbf
        0x200038be:    2600        .&      MOVS     r6,#0
        0x200038c0:    9606        ..      STR      r6,[sp,#0x18]
        0x200038c2:    9709        ..      STR      r7,[sp,#0x24]
        0x200038c4:    920a        ..      STR      r2,[sp,#0x28]
        0x200038c6:    a816        ..      ADD      r0,sp,#0x58
        0x200038c8:    7507        .u      STRB     r7,[r0,#0x14]
        0x200038ca:    9806        ..      LDR      r0,[sp,#0x18]
        0x200038cc:    901d        ..      STR      r0,[sp,#0x74]
        0x200038ce:    9021        !.      STR      r0,[sp,#0x84]
        0x200038d0:    9020         .      STR      r0,[sp,#0x80]
        0x200038d2:    2550        P%      MOVS     r5,#0x50
        0x200038d4:    951c        ..      STR      r5,[sp,#0x70]
        0x200038d6:    9808        ..      LDR      r0,[sp,#0x20]
        0x200038d8:    1901        ..      ADDS     r1,r0,r4
        0x200038da:    20c8        .       MOVS     r0,#0xc8
        0x200038dc:    5808        .X      LDR      r0,[r1,r0]
        0x200038de:    9016        ..      STR      r0,[sp,#0x58]
        0x200038e0:    20cc        .       MOVS     r0,#0xcc
        0x200038e2:    5808        .X      LDR      r0,[r1,r0]
        0x200038e4:    9017        ..      STR      r0,[sp,#0x5c]
        0x200038e6:    20d0        .       MOVS     r0,#0xd0
        0x200038e8:    5808        .X      LDR      r0,[r1,r0]
        0x200038ea:    9018        ..      STR      r0,[sp,#0x60]
        0x200038ec:    20d4        .       MOVS     r0,#0xd4
        0x200038ee:    5808        .X      LDR      r0,[r1,r0]
        0x200038f0:    9019        ..      STR      r0,[sp,#0x64]
        0x200038f2:    22d8        ."      MOVS     r2,#0xd8
        0x200038f4:    588a        .X      LDR      r2,[r1,r2]
        0x200038f6:    921a        ..      STR      r2,[sp,#0x68]
        0x200038f8:    4350        PC      MULS     r0,r2,r0
        0x200038fa:    4a78        xJ      LDR      r2,[pc,#480] ; [0x20003adc] = 0x1e8480
        0x200038fc:    4290        .B      CMP      r0,r2
        0x200038fe:    d801        ..      BHI      0x20003904 ; hal_radar_init + 192
        0x20003900:    2007        .       MOVS     r0,#7
        0x20003902:    e000        ..      B        0x20003906 ; hal_radar_init + 194
        0x20003904:    2009        .       MOVS     r0,#9
        0x20003906:    901e        ..      STR      r0,[sp,#0x78]
        0x20003908:    22dc        ."      MOVS     r2,#0xdc
        0x2000390a:    588f        .X      LDR      r7,[r1,r2]
        0x2000390c:    9907        ..      LDR      r1,[sp,#0x1c]
        0x2000390e:    428f        .B      CMP      r7,r1
        0x20003910:    d90b        ..      BLS      0x2000392a ; hal_radar_init + 230
        0x20003912:    4973        sI      LDR      r1,[pc,#460] ; [0x20003ae0] = 0xfffff808
        0x20003914:    187a        z.      ADDS     r2,r7,r1
        0x20003916:    4629        )F      MOV      r1,r5
        0x20003918:    4341        AC      MULS     r1,r0,r1
        0x2000391a:    428a        .B      CMP      r2,r1
        0x2000391c:    d907        ..      BLS      0x2000392e ; hal_radar_init + 234
        0x2000391e:    2150        P!      MOVS     r1,#0x50
        0x20003920:    4610        .F      MOV      r0,r2
        0x20003922:    f7fdff25    ..%.    BL       __aeabi_uidiv ; 0x20001770
        0x20003926:    901e        ..      STR      r0,[sp,#0x78]
        0x20003928:    e001        ..      B        0x2000392e ; hal_radar_init + 234
        0x2000392a:    2f00        ./      CMP      r7,#0
        0x2000392c:    d008        ..      BEQ      0x20003940 ; hal_radar_init + 252
        0x2000392e:    4345        EC      MULS     r5,r0,r5
        0x20003930:    9905        ..      LDR      r1,[sp,#0x14]
        0x20003932:    1868        h.      ADDS     r0,r5,r1
        0x20003934:    4287        .B      CMP      r7,r0
        0x20003936:    d801        ..      BHI      0x2000393c ; hal_radar_init + 248
        0x20003938:    4608        .F      MOV      r0,r1
        0x2000393a:    e002        ..      B        0x20003942 ; hal_radar_init + 254
        0x2000393c:    1b78        x.      SUBS     r0,r7,r5
        0x2000393e:    e000        ..      B        0x20003942 ; hal_radar_init + 254
        0x20003940:    2000        .       MOVS     r0,#0
        0x20003942:    9f09        ..      LDR      r7,[sp,#0x24]
        0x20003944:    901f        ..      STR      r0,[sp,#0x7c]
        0x20003946:    b2f0        ..      UXTB     r0,r6
        0x20003948:    a916        ..      ADD      r1,sp,#0x58
        0x2000394a:    f000fabd    ....    BL       radar_chirp_profile_config ; 0x20003ec8
        0x2000394e:    991f        ..      LDR      r1,[sp,#0x7c]
        0x20003950:    9a0a        ..      LDR      r2,[sp,#0x28]
        0x20003952:    4291        .B      CMP      r1,r2
        0x20003954:    4608        .F      MOV      r0,r1
        0x20003956:    d300        ..      BCC      0x2000395a ; hal_radar_init + 278
        0x20003958:    4610        .F      MOV      r0,r2
        0x2000395a:    2900        .)      CMP      r1,#0
        0x2000395c:    4b5e        ^K      LDR      r3,[pc,#376] ; [0x20003ad8] = 0x20005d20
        0x2000395e:    d000        ..      BEQ      0x20003962 ; hal_radar_init + 286
        0x20003960:    4602        .F      MOV      r2,r0
        0x20003962:    3418        .4      ADDS     r4,r4,#0x18
        0x20003964:    1c76        v.      ADDS     r6,r6,#1
        0x20003966:    2c00        .,      CMP      r4,#0
        0x20003968:    d1ac        ..      BNE      0x200038c4 ; hal_radar_init + 128
        0x2000396a:    920a        ..      STR      r2,[sp,#0x28]
        0x2000396c:    2011        .       MOVS     r0,#0x11
        0x2000396e:    0100        ..      LSLS     r0,r0,#4
        0x20003970:    9908        ..      LDR      r1,[sp,#0x20]
        0x20003972:    180c        ..      ADDS     r4,r1,r0
        0x20003974:    2500        .%      MOVS     r5,#0
        0x20003976:    462e        .F      MOV      r6,r5
        0x20003978:    a912        ..      ADD      r1,sp,#0x48
        0x2000397a:    71cf        .q      STRB     r7,[r1,#7]
        0x2000397c:    1960        `.      ADDS     r0,r4,r5
        0x2000397e:    7902        .y      LDRB     r2,[r0,#4]
        0x20003980:    718a        .q      STRB     r2,[r1,#6]
        0x20003982:    4602        .F      MOV      r2,r0
        0x20003984:    3a08        .:      SUBS     r2,r2,#8
        0x20003986:    7812        .x      LDRB     r2,[r2,#0]
        0x20003988:    700a        .p      STRB     r2,[r1,#0]
        0x2000398a:    1fc2        ..      SUBS     r2,r0,#7
        0x2000398c:    7812        .x      LDRB     r2,[r2,#0]
        0x2000398e:    704a        Jp      STRB     r2,[r1,#1]
        0x20003990:    1f82        ..      SUBS     r2,r0,#6
        0x20003992:    7812        .x      LDRB     r2,[r2,#0]
        0x20003994:    708a        .p      STRB     r2,[r1,#2]
        0x20003996:    1f42        B.      SUBS     r2,r0,#5
        0x20003998:    7812        .x      LDRB     r2,[r2,#0]
        0x2000399a:    70ca        .p      STRB     r2,[r1,#3]
        0x2000399c:    1f00        ..      SUBS     r0,r0,#4
        0x2000399e:    8800        ..      LDRH     r0,[r0,#0]
        0x200039a0:    8088        ..      STRH     r0,[r1,#4]
        0x200039a2:    5960        `Y      LDR      r0,[r4,r5]
        0x200039a4:    9015        ..      STR      r0,[sp,#0x54]
        0x200039a6:    6818        .h      LDR      r0,[r3,#0]
        0x200039a8:    9014        ..      STR      r0,[sp,#0x50]
        0x200039aa:    b2f0        ..      UXTB     r0,r6
        0x200039ac:    f001f9ba    ....    BL       radar_subframe_profile_config ; 0x20004d24
        0x200039b0:    4b49        IK      LDR      r3,[pc,#292] ; [0x20003ad8] = 0x20005d20
        0x200039b2:    3510        .5      ADDS     r5,r5,#0x10
        0x200039b4:    1c76        v.      ADDS     r6,r6,#1
        0x200039b6:    2e08        ..      CMP      r6,#8
        0x200039b8:    d1de        ..      BNE      0x20003978 ; hal_radar_init + 308
        0x200039ba:    9e02        ..      LDR      r6,[sp,#8]
        0x200039bc:    7c31        1|      LDRB     r1,[r6,#0x10]
        0x200039be:    a80c        ..      ADD      r0,sp,#0x30
        0x200039c0:    7501        .u      STRB     r1,[r0,#0x14]
        0x200039c2:    ce06        ..      LDM      r6!,{r1,r2}
        0x200039c4:    910c        ..      STR      r1,[sp,#0x30]
        0x200039c6:    920d        ..      STR      r2,[sp,#0x34]
        0x200039c8:    6819        .h      LDR      r1,[r3,#0]
        0x200039ca:    910e        ..      STR      r1,[sp,#0x38]
        0x200039cc:    7931        1y      LDRB     r1,[r6,#4]
        0x200039ce:    7972        ry      LDRB     r2,[r6,#5]
        0x200039d0:    0212        ..      LSLS     r2,r2,#8
        0x200039d2:    1851        Q.      ADDS     r1,r2,r1
        0x200039d4:    79b2        .y      LDRB     r2,[r6,#6]
        0x200039d6:    0412        ..      LSLS     r2,r2,#16
        0x200039d8:    79f3        .y      LDRB     r3,[r6,#7]
        0x200039da:    061b        ..      LSLS     r3,r3,#24
        0x200039dc:    189a        ..      ADDS     r2,r3,r2
        0x200039de:    1851        Q.      ADDS     r1,r2,r1
        0x200039e0:    9110        ..      STR      r1,[sp,#0x40]
        0x200039e2:    7831        1x      LDRB     r1,[r6,#0]
        0x200039e4:    7872        rx      LDRB     r2,[r6,#1]
        0x200039e6:    0212        ..      LSLS     r2,r2,#8
        0x200039e8:    1851        Q.      ADDS     r1,r2,r1
        0x200039ea:    78b2        .x      LDRB     r2,[r6,#2]
        0x200039ec:    0412        ..      LSLS     r2,r2,#16
        0x200039ee:    78f3        .x      LDRB     r3,[r6,#3]
        0x200039f0:    061b        ..      LSLS     r3,r3,#24
        0x200039f2:    189a        ..      ADDS     r2,r3,r2
        0x200039f4:    1851        Q.      ADDS     r1,r2,r1
        0x200039f6:    910f        ..      STR      r1,[sp,#0x3c]
        0x200039f8:    3e08        .>      SUBS     r6,r6,#8
        0x200039fa:    f000fc21    ..!.    BL       radar_frame_config ; 0x20004240
        0x200039fe:    9805        ..      LDR      r0,[sp,#0x14]
        0x20003a00:    3008        .0      ADDS     r0,r0,#8
        0x20003a02:    990a        ..      LDR      r1,[sp,#0x28]
        0x20003a04:    4281        .B      CMP      r1,r0
        0x20003a06:    d201        ..      BCS      0x20003a0c ; hal_radar_init + 456
        0x20003a08:    2014        .       MOVS     r0,#0x14
        0x20003a0a:    e006        ..      B        0x20003a1a ; hal_radar_init + 470
        0x20003a0c:    9807        ..      LDR      r0,[sp,#0x1c]
        0x20003a0e:    30f7        .0      ADDS     r0,r0,#0xf7
        0x20003a10:    4281        .B      CMP      r1,r0
        0x20003a12:    9801        ..      LDR      r0,[sp,#4]
        0x20003a14:    d801        ..      BHI      0x20003a1a ; hal_radar_init + 470
        0x20003a16:    08c8        ..      LSRS     r0,r1,#3
        0x20003a18:    381e        .8      SUBS     r0,r0,#0x1e
        0x20003a1a:    b2c0        ..      UXTB     r0,r0
        0x20003a1c:    f000fb8a    ....    BL       radar_faston_time_set ; 0x20004134
        0x20003a20:    a823        #.      ADD      r0,sp,#0x8c
        0x20003a22:    2400        .$      MOVS     r4,#0
        0x20003a24:    80c4        ..      STRH     r4,[r0,#6]
        0x20003a26:    7d31        1}      LDRB     r1,[r6,#0x14]
        0x20003a28:    7041        Ap      STRB     r1,[r0,#1]
        0x20003a2a:    9d08        ..      LDR      r5,[sp,#0x20]
        0x20003a2c:    7869        ix      LDRB     r1,[r5,#1]
        0x20003a2e:    7001        .p      STRB     r1,[r0,#0]
        0x20003a30:    8af1        ..      LDRH     r1,[r6,#0x16]
        0x20003a32:    8081        ..      STRH     r1,[r0,#4]
        0x20003a34:    8b31        1.      LDRH     r1,[r6,#0x18]
        0x20003a36:    8041        A.      STRH     r1,[r0,#2]
        0x20003a38:    f000fb88    ....    BL       radar_filter_cfg ; 0x2000414c
        0x20003a3c:    a80b        ..      ADD      r0,sp,#0x2c
        0x20003a3e:    7004        .p      STRB     r4,[r0,#0]
        0x20003a40:    f000fbb8    ....    BL       radar_filter_dma_cfg ; 0x200041b4
        0x20003a44:    462a        *F      MOV      r2,r5
        0x20003a46:    3218        .2      ADDS     r2,r2,#0x18
        0x20003a48:    1c68        h.      ADDS     r0,r5,#1
        0x20003a4a:    900a        ..      STR      r0,[sp,#0x28]
        0x20003a4c:    4b25        %K      LDR      r3,[pc,#148] ; [0x20003ae4] = 0x5dc0
        0x20003a4e:    4926        &I      LDR      r1,[pc,#152] ; [0x20003ae8] = 0x18cba80
        0x20003a50:    463e        >F      MOV      r6,r7
        0x20003a52:    4620         F      MOV      r0,r4
        0x20003a54:    4617        .F      MOV      r7,r2
        0x20003a56:    3f10        .?      SUBS     r7,r7,#0x10
        0x20003a58:    683f        ?h      LDR      r7,[r7,#0]
        0x20003a5a:    2f00        ./      CMP      r7,#0
        0x20003a5c:    d00e        ..      BEQ      0x20003a7c ; hal_radar_init + 568
        0x20003a5e:    429f        .B      CMP      r7,r3
        0x20003a60:    d315        ..      BCC      0x20003a8e ; hal_radar_init + 586
        0x20003a62:    267d        }&      MOVS     r6,#0x7d
        0x20003a64:    00f6        ..      LSLS     r6,r6,#3
        0x20003a66:    437e        ~C      MULS     r6,r7,r6
        0x20003a68:    6817        .h      LDR      r7,[r2,#0]
        0x20003a6a:    1f15        ..      SUBS     r5,r2,#4
        0x20003a6c:    682d        -h      LDR      r5,[r5,#0]
        0x20003a6e:    437d        }C      MULS     r5,r7,r5
        0x20003a70:    19ad        ..      ADDS     r5,r5,r6
        0x20003a72:    428d        .B      CMP      r5,r1
        0x20003a74:    9e09        ..      LDR      r6,[sp,#0x24]
        0x20003a76:    d800        ..      BHI      0x20003a7a ; hal_radar_init + 566
        0x20003a78:    4606        .F      MOV      r6,r0
        0x20003a7a:    4630        0F      MOV      r0,r6
        0x20003a7c:    2c07        .,      CMP      r4,#7
        0x20003a7e:    d301        ..      BCC      0x20003a84 ; hal_radar_init + 576
        0x20003a80:    2600        .&      MOVS     r6,#0
        0x20003a82:    e000        ..      B        0x20003a86 ; hal_radar_init + 578
        0x20003a84:    2601        .&      MOVS     r6,#1
        0x20003a86:    3218        .2      ADDS     r2,r2,#0x18
        0x20003a88:    1c64        d.      ADDS     r4,r4,#1
        0x20003a8a:    2c08        .,      CMP      r4,#8
        0x20003a8c:    d1e2        ..      BNE      0x20003a54 ; hal_radar_init + 528
        0x20003a8e:    9908        ..      LDR      r1,[sp,#0x20]
        0x20003a90:    7809        .x      LDRB     r1,[r1,#0]
        0x20003a92:    aa27        '.      ADD      r2,sp,#0x9c
        0x20003a94:    7051        Qp      STRB     r1,[r2,#1]
        0x20003a96:    43b0        .C      BICS     r0,r0,r6
        0x20003a98:    2101        .!      MOVS     r1,#1
        0x20003a9a:    4001        .@      ANDS     r1,r1,r0
        0x20003a9c:    7011        .p      STRB     r1,[r2,#0]
        0x20003a9e:    1c90        ..      ADDS     r0,r2,#2
        0x20003aa0:    2207        ."      MOVS     r2,#7
        0x20003aa2:    990a        ..      LDR      r1,[sp,#0x28]
        0x20003aa4:    f7fdfe02    ....    BL       __aeabi_memcpy ; 0x200016ac
        0x20003aa8:    9804        ..      LDR      r0,[sp,#0x10]
        0x20003aaa:    2800        .(      CMP      r0,#0
        0x20003aac:    d003        ..      BEQ      0x20003ab6 ; hal_radar_init + 626
        0x20003aae:    a827        '.      ADD      r0,sp,#0x9c
        0x20003ab0:    f000fdc8    ....    BL       radar_init_afc ; 0x20004644
        0x20003ab4:    e002        ..      B        0x20003abc ; hal_radar_init + 632
        0x20003ab6:    a827        '.      ADD      r0,sp,#0x9c
        0x20003ab8:    f000fc3c    ..<.    BL       radar_init ; 0x20004334
        0x20003abc:    a10b        ..      ADR      r1,{pc}+0x30 ; 0x20003aec
        0x20003abe:    a82a        *.      ADD      r0,sp,#0xa8
        0x20003ac0:    4602        .F      MOV      r2,r0
        0x20003ac2:    c938        8.      LDM      r1!,{r3-r5}
        0x20003ac4:    c238        8.      STM      r2!,{r3-r5}
        0x20003ac6:    f7fefb81    ....    BL       dc_cal_init ; 0x200021cc
        0x20003aca:    f7fefaa7    ....    BL       dc_cal ; 0x2000201c
        0x20003ace:    9903        ..      LDR      r1,[sp,#0xc]
        0x20003ad0:    4308        .C      ORRS     r0,r0,r1
        0x20003ad2:    b02d        -.      ADD      sp,sp,#0xb4
        0x20003ad4:    bdf0        ..      POP      {r4-r7,pc}
        0x20003ad6:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.1_0
        0x20003ad8:    20005d20     ].     DCD    536894752
    __arm_cp.1_1
        0x20003adc:    001e8480    ....    DCD    2000000
    __arm_cp.1_2
        0x20003ae0:    fffff808    ....    DCD    4294965256
    __arm_cp.1_3
        0x20003ae4:    00005dc0    .]..    DCD    24000
    __arm_cp.1_4
        0x20003ae8:    018cba80    ....    DCD    26000000
        0x20003aec:    00000101    ....    DCD    257
        0x20003af0:    20020000    ...     DCD    537001984
        0x20003af4:    0000000a    ....    DCD    10
    $t
    hal_setup_clk
        0x20003af8:    b5f0        ..      PUSH     {r4-r7,lr}
        0x20003afa:    b081        ..      SUB      sp,sp,#4
        0x20003afc:    4601        .F      MOV      r1,r0
        0x20003afe:    2300        .#      MOVS     r3,#0
        0x20003b00:    43d8        .C      MVNS     r0,r3
        0x20003b02:    2905        .)      CMP      r1,#5
        0x20003b04:    d826        &.      BHI      0x20003b54 ; hal_setup_clk + 92
        0x20003b06:    4e14        .N      LDR      r6,[pc,#80] ; [0x20003b58] = 0x1e84800
        0x20003b08:    4c14        .L      LDR      r4,[pc,#80] ; [0x20003b5c] = 0x632ea00
        0x20003b0a:    4625        %F      MOV      r5,r4
        0x20003b0c:    4637        7F      MOV      r7,r6
        0x20003b0e:    9300        ..      STR      r3,[sp,#0]
        0x20003b10:    4479        yD      ADD      r1,r1,pc
        0x20003b12:    7909        .y      LDRB     r1,[r1,#4]
        0x20003b14:    0049        I.      LSLS     r1,r1,#1
        0x20003b16:    448f        .D      ADD      pc,pc,r1
    $d
        0x20003b18:    0d040206    ....    DCD    218366470
        0x20003b1c:    0c1d        ..      DCW    3101
    $t
        0x20003b1e:    4d11        .M      LDR      r5,[pc,#68] ; [0x20003b64] = 0x3197500
        0x20003b20:    e001        ..      B        0x20003b26 ; hal_setup_clk + 46
        0x20003b22:    4c10        .L      LDR      r4,[pc,#64] ; [0x20003b64] = 0x3197500
        0x20003b24:    4625        %F      MOV      r5,r4
        0x20003b26:    2602        .&      MOVS     r6,#2
        0x20003b28:    4630        0F      MOV      r0,r6
        0x20003b2a:    4621        !F      MOV      r1,r4
        0x20003b2c:    f7fef8fa    ....    BL       clk_mcu_set ; 0x20001d24
        0x20003b30:    e007        ..      B        0x20003b42 ; hal_setup_clk + 74
        0x20003b32:    4f0b        .O      LDR      r7,[pc,#44] ; [0x20003b60] = 0xf42400
        0x20003b34:    4634        4F      MOV      r4,r6
        0x20003b36:    2601        .&      MOVS     r6,#1
        0x20003b38:    4630        0F      MOV      r0,r6
        0x20003b3a:    4621        !F      MOV      r1,r4
        0x20003b3c:    f7fef8f2    ....    BL       clk_mcu_set ; 0x20001d24
        0x20003b40:    463d        =F      MOV      r5,r7
        0x20003b42:    4809        .H      LDR      r0,[pc,#36] ; [0x20003b68] = 0x200058a0
        0x20003b44:    6004        .`      STR      r4,[r0,#0]
        0x20003b46:    4630        0F      MOV      r0,r6
        0x20003b48:    4629        )F      MOV      r1,r5
        0x20003b4a:    f7fef9cf    ....    BL       clk_sclk_set ; 0x20001eec
        0x20003b4e:    4807        .H      LDR      r0,[pc,#28] ; [0x20003b6c] = 0x200058a4
        0x20003b50:    6005        .`      STR      r5,[r0,#0]
        0x20003b52:    9800        ..      LDR      r0,[sp,#0]
        0x20003b54:    b001        ..      ADD      sp,sp,#4
        0x20003b56:    bdf0        ..      POP      {r4-r7,pc}
    $d
    __arm_cp.1_0
        0x20003b58:    01e84800    .H..    DCD    32000000
    __arm_cp.1_1
        0x20003b5c:    0632ea00    ..2.    DCD    104000000
    __arm_cp.1_2
        0x20003b60:    00f42400    .$..    DCD    16000000
    __arm_cp.1_3
        0x20003b64:    03197500    .u..    DCD    52000000
    __arm_cp.1_4
        0x20003b68:    200058a0    .X.     DCD    536893600
    __arm_cp.1_5
        0x20003b6c:    200058a4    .X.     DCD    536893604
    $t
    hal_uart_init
        0x20003b70:    b5f0        ..      PUSH     {r4-r7,lr}
        0x20003b72:    b083        ..      SUB      sp,sp,#0xc
        0x20003b74:    2802        .(      CMP      r0,#2
        0x20003b76:    d901        ..      BLS      0x20003b7c ; hal_uart_init + 12
        0x20003b78:    2002        .       MOVS     r0,#2
        0x20003b7a:    e06a        j.      B        0x20003c52 ; hal_uart_init + 226
        0x20003b7c:    4604        .F      MOV      r4,r0
        0x20003b7e:    9101        ..      STR      r1,[sp,#4]
        0x20003b80:    a902        ..      ADD      r1,sp,#8
        0x20003b82:    2601        .&      MOVS     r6,#1
        0x20003b84:    704e        Np      STRB     r6,[r1,#1]
        0x20003b86:    2502        .%      MOVS     r5,#2
        0x20003b88:    700d        .p      STRB     r5,[r1,#0]
        0x20003b8a:    2000        .       MOVS     r0,#0
        0x20003b8c:    7088        .p      STRB     r0,[r1,#2]
        0x20003b8e:    2c00        .,      CMP      r4,#0
        0x20003b90:    d00d        ..      BEQ      0x20003bae ; hal_uart_init + 62
        0x20003b92:    2c02        .,      CMP      r4,#2
        0x20003b94:    d007        ..      BEQ      0x20003ba6 ; hal_uart_init + 54
        0x20003b96:    a902        ..      ADD      r1,sp,#8
        0x20003b98:    2001        .       MOVS     r0,#1
        0x20003b9a:    7088        .p      STRB     r0,[r1,#2]
        0x20003b9c:    2009        .       MOVS     r0,#9
        0x20003b9e:    f7fff95f    .._.    BL       gpio_init ; 0x20002e60
        0x20003ba2:    2603        .&      MOVS     r6,#3
        0x20003ba4:    4628        (F      MOV      r0,r5
        0x20003ba6:    a902        ..      ADD      r1,sp,#8
        0x20003ba8:    708e        .p      STRB     r6,[r1,#2]
        0x20003baa:    4635        5F      MOV      r5,r6
        0x20003bac:    e002        ..      B        0x20003bb4 ; hal_uart_init + 68
        0x20003bae:    2507        .%      MOVS     r5,#7
        0x20003bb0:    2006        .       MOVS     r0,#6
        0x20003bb2:    4626        &F      MOV      r6,r4
        0x20003bb4:    af02        ..      ADD      r7,sp,#8
        0x20003bb6:    4639        9F      MOV      r1,r7
        0x20003bb8:    f7fff952    ..R.    BL       gpio_init ; 0x20002e60
        0x20003bbc:    70be        .p      STRB     r6,[r7,#2]
        0x20003bbe:    4628        (F      MOV      r0,r5
        0x20003bc0:    4639        9F      MOV      r1,r7
        0x20003bc2:    f7fff94d    ..M.    BL       gpio_init ; 0x20002e60
        0x20003bc6:    00a0        ..      LSLS     r0,r4,#2
        0x20003bc8:    a123        #.      ADR      r1,{pc}+0x90 ; 0x20003c58
        0x20003bca:    5808        .X      LDR      r0,[r1,r0]
        0x20003bcc:    4780        .G      BLX      r0
        0x20003bce:    4620         F      MOV      r0,r4
        0x20003bd0:    f001fb6a    ..j.    BL       uart_rx_fifo_clr ; 0x200052a8
        0x20003bd4:    4620         F      MOV      r0,r4
        0x20003bd6:    f001fb8d    ....    BL       uart_tx_fifo_clr ; 0x200052f4
        0x20003bda:    9e01        ..      LDR      r6,[sp,#4]
        0x20003bdc:    6835        5h      LDR      r5,[r6,#0]
        0x20003bde:    f7fef89d    ....    BL       clk_mcu_get ; 0x20001d1c
        0x20003be2:    0900        ..      LSRS     r0,r0,#4
        0x20003be4:    4285        .B      CMP      r5,r0
        0x20003be6:    d901        ..      BLS      0x20003bec ; hal_uart_init + 124
        0x20003be8:    2001        .       MOVS     r0,#1
        0x20003bea:    e032        2.      B        0x20003c52 ; hal_uart_init + 226
        0x20003bec:    6831        1h      LDR      r1,[r6,#0]
        0x20003bee:    4620         F      MOV      r0,r4
        0x20003bf0:    f001fac8    ....    BL       uart_baudrate_set ; 0x20005184
        0x20003bf4:    7931        1y      LDRB     r1,[r6,#4]
        0x20003bf6:    4620         F      MOV      r0,r4
        0x20003bf8:    f001fae6    ....    BL       uart_data_width_set ; 0x200051c8
        0x20003bfc:    7971        qy      LDRB     r1,[r6,#5]
        0x20003bfe:    4620         F      MOV      r0,r4
        0x20003c00:    f001fb3e    ..>.    BL       uart_parity_set ; 0x20005280
        0x20003c04:    79b1        .y      LDRB     r1,[r6,#6]
        0x20003c06:    4620         F      MOV      r0,r4
        0x20003c08:    f001fb68    ..h.    BL       uart_stop_bits_set ; 0x200052dc
        0x20003c0c:    4631        1F      MOV      r1,r6
        0x20003c0e:    310b        .1      ADDS     r1,r1,#0xb
        0x20003c10:    4620         F      MOV      r0,r4
        0x20003c12:    f001fae3    ....    BL       uart_fifo_init ; 0x200051dc
        0x20003c16:    79f1        .y      LDRB     r1,[r6,#7]
        0x20003c18:    4620         F      MOV      r0,r4
        0x20003c1a:    f001fb59    ..Y.    BL       uart_set_dma_mode ; 0x200052d0
        0x20003c1e:    a011        ..      ADR      r0,{pc}+0x46 ; 0x20003c64
        0x20003c20:    5d00        .]      LDRB     r0,[r0,r4]
        0x20003c22:    7a31        1z      LDRB     r1,[r6,#8]
        0x20003c24:    2900        .)      CMP      r1,#0
        0x20003c26:    d006        ..      BEQ      0x20003c36 ; hal_uart_init + 198
        0x20003c28:    211f        .!      MOVS     r1,#0x1f
        0x20003c2a:    4008        .@      ANDS     r0,r0,r1
        0x20003c2c:    2101        .!      MOVS     r1,#1
        0x20003c2e:    4081        .@      LSLS     r1,r1,r0
        0x20003c30:    480d        .H      LDR      r0,[pc,#52] ; [0x20003c68] = 0xe000e100
        0x20003c32:    6001        .`      STR      r1,[r0,#0]
        0x20003c34:    e009        ..      B        0x20003c4a ; hal_uart_init + 218
        0x20003c36:    211f        .!      MOVS     r1,#0x1f
        0x20003c38:    4008        .@      ANDS     r0,r0,r1
        0x20003c3a:    2101        .!      MOVS     r1,#1
        0x20003c3c:    4081        .@      LSLS     r1,r1,r0
        0x20003c3e:    480b        .H      LDR      r0,[pc,#44] ; [0x20003c6c] = 0xe000e180
        0x20003c40:    6001        .`      STR      r1,[r0,#0]
        0x20003c42:    f3bf8f4f    ..O.    DSB      
        0x20003c46:    f3bf8f6f    ..o.    ISB      
        0x20003c4a:    4809        .H      LDR      r0,[pc,#36] ; [0x20003c70] = 0x20005d1c
        0x20003c4c:    2120         !      MOVS     r1,#0x20
        0x20003c4e:    5501        .U      STRB     r1,[r0,r4]
        0x20003c50:    2000        .       MOVS     r0,#0
        0x20003c52:    b003        ..      ADD      sp,sp,#0xc
        0x20003c54:    bdf0        ..      POP      {r4-r7,pc}
        0x20003c56:    46c0        .F      MOV      r8,r8
    $d
    m_uart_enable
        0x20003c58:    200050d9    .P.     DCD    536891609
        0x20003c5c:    200050ed    .P.     DCD    536891629
        0x20003c60:    20005101    .Q.     DCD    536891649
    m_uart_nvic
        0x20003c64:    00070605    ....    DCD    460293
    __arm_cp.0_2
        0x20003c68:    e000e100    ....    DCD    3758153984
    __arm_cp.0_3
        0x20003c6c:    e000e180    ....    DCD    3758154112
    __arm_cp.0_4
        0x20003c70:    20005d1c    .].     DCD    536894748
    $t
    hal_uart_transmit_dma
        0x20003c74:    b570        p.      PUSH     {r4-r6,lr}
        0x20003c76:    b082        ..      SUB      sp,sp,#8
        0x20003c78:    460d        .F      MOV      r5,r1
        0x20003c7a:    4601        .F      MOV      r1,r0
        0x20003c7c:    7800        .x      LDRB     r0,[r0,#0]
        0x20003c7e:    2802        .(      CMP      r0,#2
        0x20003c80:    d901        ..      BLS      0x20003c86 ; hal_uart_transmit_dma + 18
        0x20003c82:    2002        .       MOVS     r0,#2
        0x20003c84:    e00e        ..      B        0x20003ca4 ; hal_uart_transmit_dma + 48
        0x20003c86:    4614        .F      MOV      r4,r2
        0x20003c88:    690e        .i      LDR      r6,[r1,#0x10]
        0x20003c8a:    f001fab3    ....    BL       uart_get_dr_addr ; 0x200051f4
        0x20003c8e:    4602        .F      MOV      r2,r0
        0x20003c90:    2001        .       MOVS     r0,#1
        0x20003c92:    9000        ..      STR      r0,[sp,#0]
        0x20003c94:    4630        0F      MOV      r0,r6
        0x20003c96:    4629        )F      MOV      r1,r5
        0x20003c98:    4623        #F      MOV      r3,r4
        0x20003c9a:    f7fffbf7    ....    BL       hal_dma_start ; 0x2000348c
        0x20003c9e:    2800        .(      CMP      r0,#0
        0x20003ca0:    d000        ..      BEQ      0x20003ca4 ; hal_uart_transmit_dma + 48
        0x20003ca2:    200a        .       MOVS     r0,#0xa
        0x20003ca4:    b002        ..      ADD      sp,sp,#8
        0x20003ca6:    bd70        p.      POP      {r4-r6,pc}
    invoke_cfar_callback
        0x20003ca8:    b510        ..      PUSH     {r4,lr}
        0x20003caa:    4c1b        .L      LDR      r4,[pc,#108] ; [0x20003d18] = 0x20005b38
        0x20003cac:    6c60        `l      LDR      r0,[r4,#0x44]
        0x20003cae:    6c21        !l      LDR      r1,[r4,#0x40]
        0x20003cb0:    1808        ..      ADDS     r0,r1,r0
        0x20003cb2:    6420         d      STR      r0,[r4,#0x40]
        0x20003cb4:    6be1        .k      LDR      r1,[r4,#0x3c]
        0x20003cb6:    4288        .B      CMP      r0,r1
        0x20003cb8:    d104        ..      BNE      0x20003cc4 ; invoke_cfar_callback + 28
        0x20003cba:    6ce0        .l      LDR      r0,[r4,#0x4c]
        0x20003cbc:    4780        .G      BLX      r0
        0x20003cbe:    6ba0        .k      LDR      r0,[r4,#0x38]
        0x20003cc0:    6420         d      STR      r0,[r4,#0x40]
        0x20003cc2:    e002        ..      B        0x20003cca ; invoke_cfar_callback + 34
        0x20003cc4:    6ca0        .l      LDR      r0,[r4,#0x48]
        0x20003cc6:    4780        .G      BLX      r0
        0x20003cc8:    6c20         l      LDR      r0,[r4,#0x40]
        0x20003cca:    6d22        "m      LDR      r2,[r4,#0x50]
        0x20003ccc:    2102        .!      MOVS     r1,#2
        0x20003cce:    4790        .G      BLX      r2
        0x20003cd0:    bd10        ..      POP      {r4,pc}
        0x20003cd2:    46c0        .F      MOV      r8,r8
    invoke_fft_callback
        0x20003cd4:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x20003cd6:    4604        .F      MOV      r4,r0
        0x20003cd8:    2803        .(      CMP      r0,#3
        0x20003cda:    d306        ..      BCC      0x20003cea ; invoke_fft_callback + 22
        0x20003cdc:    201c        .       MOVS     r0,#0x1c
        0x20003cde:    4360        `C      MULS     r0,r4,r0
        0x20003ce0:    490d        .I      LDR      r1,[pc,#52] ; [0x20003d18] = 0x20005b38
        0x20003ce2:    1808        ..      ADDS     r0,r1,r0
        0x20003ce4:    6940        @i      LDR      r0,[r0,#0x14]
        0x20003ce6:    4780        .G      BLX      r0
        0x20003ce8:    bdb0        ..      POP      {r4,r5,r7,pc}
        0x20003cea:    201c        .       MOVS     r0,#0x1c
        0x20003cec:    4360        `C      MULS     r0,r4,r0
        0x20003cee:    490a        .I      LDR      r1,[pc,#40] ; [0x20003d18] = 0x20005b38
        0x20003cf0:    180d        ..      ADDS     r5,r1,r0
        0x20003cf2:    68e8        .h      LDR      r0,[r5,#0xc]
        0x20003cf4:    68a9        .h      LDR      r1,[r5,#8]
        0x20003cf6:    1808        ..      ADDS     r0,r1,r0
        0x20003cf8:    60a8        .`      STR      r0,[r5,#8]
        0x20003cfa:    6869        ih      LDR      r1,[r5,#4]
        0x20003cfc:    4288        .B      CMP      r0,r1
        0x20003cfe:    d104        ..      BNE      0x20003d0a ; invoke_fft_callback + 54
        0x20003d00:    6968        hi      LDR      r0,[r5,#0x14]
        0x20003d02:    4780        .G      BLX      r0
        0x20003d04:    6828        (h      LDR      r0,[r5,#0]
        0x20003d06:    60a8        .`      STR      r0,[r5,#8]
        0x20003d08:    e002        ..      B        0x20003d10 ; invoke_fft_callback + 60
        0x20003d0a:    6928        (i      LDR      r0,[r5,#0x10]
        0x20003d0c:    4780        .G      BLX      r0
        0x20003d0e:    68a8        .h      LDR      r0,[r5,#8]
        0x20003d10:    69aa        .i      LDR      r2,[r5,#0x18]
        0x20003d12:    4621        !F      MOV      r1,r4
        0x20003d14:    4790        .G      BLX      r2
        0x20003d16:    bdb0        ..      POP      {r4,r5,r7,pc}
    $d
    __arm_cp.2_0
        0x20003d18:    20005b38    8[.     DCD    536894264
    $t.22
    key_isr
        0x20003d1c:    b580        ..      PUSH     {r7,lr}
        0x20003d1e:    4803        .H      LDR      r0,[pc,#12] ; [0x20003d2c] = 0x20005cb4
        0x20003d20:    6800        .h      LDR      r0,[r0,#0]
        0x20003d22:    2800        .(      CMP      r0,#0
        0x20003d24:    d000        ..      BEQ      0x20003d28 ; key_isr + 12
        0x20003d26:    4780        .G      BLX      r0
        0x20003d28:    bd80        ..      POP      {r7,pc}
        0x20003d2a:    46c0        .F      MOV      r8,r8
    $d.23
    __arm_cp.11_0
        0x20003d2c:    20005cb4    .\.     DCD    536894644
    $t
    main
        0x20003d30:    f7fef950    ..P.    BL       clockInit ; 0x20001fd4
        0x20003d34:    f7fffbf8    ....    BL       hal_dualtimer_init ; 0x20003528
        0x20003d38:    f7fdfff0    ....    BL       clk_mcu_get ; 0x20001d1c
        0x20003d3c:    217d        }!      MOVS     r1,#0x7d
        0x20003d3e:    00c9        ..      LSLS     r1,r1,#3
        0x20003d40:    f7fdfd16    ....    BL       __aeabi_uidiv ; 0x20001770
        0x20003d44:    1e40        @.      SUBS     r0,r0,#1
        0x20003d46:    0e01        ..      LSRS     r1,r0,#24
        0x20003d48:    d10d        ..      BNE      0x20003d66 ; main + 54
        0x20003d4a:    491d        .I      LDR      r1,[pc,#116] ; [0x20003dc0] = 0xffffff
        0x20003d4c:    4a1d        .J      LDR      r2,[pc,#116] ; [0x20003dc4] = 0xe000e010
        0x20003d4e:    6050        P`      STR      r0,[r2,#4]
        0x20003d50:    481d        .H      LDR      r0,[pc,#116] ; [0x20003dc8] = 0xe000ed20
        0x20003d52:    6803        .h      LDR      r3,[r0,#0]
        0x20003d54:    400b        .@      ANDS     r3,r3,r1
        0x20003d56:    2103        .!      MOVS     r1,#3
        0x20003d58:    0789        ..      LSLS     r1,r1,#30
        0x20003d5a:    1859        Y.      ADDS     r1,r3,r1
        0x20003d5c:    6001        .`      STR      r1,[r0,#0]
        0x20003d5e:    2000        .       MOVS     r0,#0
        0x20003d60:    6090        .`      STR      r0,[r2,#8]
        0x20003d62:    2007        .       MOVS     r0,#7
        0x20003d64:    6010        .`      STR      r0,[r2,#0]
        0x20003d66:    f7fdff47    ..G.    BL       appUartInit ; 0x20001bf8
        0x20003d6a:    f7fffc07    ....    BL       hal_fft_init ; 0x2000357c
        0x20003d6e:    f000fa3f    ..?.    BL       radar_fmcw_cfg ; 0x200041f0
        0x20003d72:    2400        .$      MOVS     r4,#0
        0x20003d74:    4915        .I      LDR      r1,[pc,#84] ; [0x20003dcc] = 0x20005880
        0x20003d76:    4620         F      MOV      r0,r4
        0x20003d78:    f7fffc0a    ....    BL       hal_fft_set_config ; 0x20003590
        0x20003d7c:    4620         F      MOV      r0,r4
        0x20003d7e:    f000facd    ....    BL       radar_frame_trigger_mode_set ; 0x2000431c
        0x20003d82:    f000fe6d    ..m.    BL       radar_rf_pwr_on ; 0x20004a60
        0x20003d86:    f001f869    ..i.    BL       radar_tx_pa_on ; 0x20004e5c
        0x20003d8a:    f000fac1    ....    BL       radar_frame_start ; 0x20004310
        0x20003d8e:    4f10        .O      LDR      r7,[pc,#64] ; [0x20003dd0] = 0x20005bec
        0x20003d90:    4d10        .M      LDR      r5,[pc,#64] ; [0x20003dd4] = 0x200059cc
        0x20003d92:    4e11        .N      LDR      r6,[pc,#68] ; [0x20003dd8] = 0x20010000
        0x20003d94:    6838        8h      LDR      r0,[r7,#0]
        0x20003d96:    4284        .B      CMP      r4,r0
        0x20003d98:    d0fc        ..      BEQ      0x20003d94 ; main + 100
        0x20003d9a:    722c        ,r      STRB     r4,[r5,#8]
        0x20003d9c:    0e20         .      LSRS     r0,r4,#24
        0x20003d9e:    72e8        .r      STRB     r0,[r5,#0xb]
        0x20003da0:    0c20         .      LSRS     r0,r4,#16
        0x20003da2:    72a8        .r      STRB     r0,[r5,#0xa]
        0x20003da4:    0a20         .      LSRS     r0,r4,#8
        0x20003da6:    7268        hr      STRB     r0,[r5,#9]
        0x20003da8:    2023        #       MOVS     r0,#0x23
        0x20003daa:    00c1        ..      LSLS     r1,r0,#3
        0x20003dac:    4628        (F      MOV      r0,r5
        0x20003dae:    f000f84b    ..K.    BL       output_port_send_data ; 0x20003e48
        0x20003db2:    2001        .       MOVS     r0,#1
        0x20003db4:    0441        A.      LSLS     r1,r0,#17
        0x20003db6:    4630        0F      MOV      r0,r6
        0x20003db8:    f000f846    ..F.    BL       output_port_send_data ; 0x20003e48
        0x20003dbc:    683c        <h      LDR      r4,[r7,#0]
        0x20003dbe:    e7e9        ..      B        0x20003d94 ; main + 100
    $d
    __arm_cp.9_0
        0x20003dc0:    00ffffff    ....    DCD    16777215
    __arm_cp.9_1
        0x20003dc4:    e000e010    ....    DCD    3758153744
    __arm_cp.9_2
        0x20003dc8:    e000ed20     ...    DCD    3758157088
    __arm_cp.9_3
        0x20003dcc:    20005880    .X.     DCD    536893568
    __arm_cp.9_4
        0x20003dd0:    20005bec    .[.     DCD    536894444
    __arm_cp.9_5
        0x20003dd4:    200059cc    .Y.     DCD    536893900
    __arm_cp.9_6
        0x20003dd8:    20010000    ...     DCD    536936448
    $t
    output_dma_config
        0x20003ddc:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x20003dde:    482e        .H      LDR      r0,[pc,#184] ; [0x20003e98] = 0x20005d78
        0x20003de0:    4913        .I      LDR      r1,[pc,#76] ; [0x20003e30] = 0x1000203
        0x20003de2:    4a14        .J      LDR      r2,[pc,#80] ; [0x20003e34] = 0x319750
        0x20003de4:    6042        B`      STR      r2,[r0,#4]
        0x20003de6:    6081        .`      STR      r1,[r0,#8]
        0x20003de8:    2500        .%      MOVS     r5,#0
        0x20003dea:    7005        .p      STRB     r5,[r0,#0]
        0x20003dec:    4c12        .L      LDR      r4,[pc,#72] ; [0x20003e38] = 0x20005bf0
        0x20003dee:    6104        .a      STR      r4,[r0,#0x10]
        0x20003df0:    6460        `d      STR      r0,[r4,#0x44]
        0x20003df2:    7bc1        .{      LDRB     r1,[r0,#0xf]
        0x20003df4:    2207        ."      MOVS     r2,#7
        0x20003df6:    430a        .C      ORRS     r2,r2,r1
        0x20003df8:    73c2        .s      STRB     r2,[r0,#0xf]
        0x20003dfa:    1d20         .      ADDS     r0,r4,#4
        0x20003dfc:    f7fffaf4    ....    BL       hal_dma_init_struct_init ; 0x200033e8
        0x20003e00:    2001        .       MOVS     r0,#1
        0x20003e02:    60a0        .`      STR      r0,[r4,#8]
        0x20003e04:    6065        e`      STR      r5,[r4,#4]
        0x20003e06:    480d        .H      LDR      r0,[pc,#52] ; [0x20003e3c] = 0x40100000
        0x20003e08:    6020         `      STR      r0,[r4,#0]
        0x20003e0a:    8325        %.      STRH     r5,[r4,#0x18]
        0x20003e0c:    8aa0        ..      LDRH     r0,[r4,#0x14]
        0x20003e0e:    2117        .!      MOVS     r1,#0x17
        0x20003e10:    4388        .C      BICS     r0,r0,r1
        0x20003e12:    82a0        ..      STRH     r0,[r4,#0x14]
        0x20003e14:    68e0        .h      LDR      r0,[r4,#0xc]
        0x20003e16:    490a        .I      LDR      r1,[pc,#40] ; [0x20003e40] = 0xff8e0000
        0x20003e18:    4001        .@      ANDS     r1,r1,r0
        0x20003e1a:    480a        .H      LDR      r0,[pc,#40] ; [0x20003e44] = 0x100100
        0x20003e1c:    1808        ..      ADDS     r0,r1,r0
        0x20003e1e:    60e0        .`      STR      r0,[r4,#0xc]
        0x20003e20:    f001f924    ..$.    BL       sys_clk_disable_dma ; 0x2000506c
        0x20003e24:    f001f938    ..8.    BL       sys_clk_enable_dma ; 0x20005098
        0x20003e28:    4620         F      MOV      r0,r4
        0x20003e2a:    f7fff8ad    ....    BL       hal_dma_init ; 0x20002f88
        0x20003e2e:    bdb0        ..      POP      {r4,r5,r7,pc}
    $d
    __arm_cp.0_1
        0x20003e30:    01000203    ....    DCD    16777731
    __arm_cp.0_2
        0x20003e34:    00319750    P.1.    DCD    3250000
    __arm_cp.0_3
        0x20003e38:    20005bf0    .[.     DCD    536894448
    __arm_cp.0_4
        0x20003e3c:    40100000    ...@    DCD    1074790400
    __arm_cp.0_5
        0x20003e40:    ff8e0000    ....    DCD    4287496192
    __arm_cp.0_6
        0x20003e44:    00100100    ....    DCD    1048832
    $t
    output_port_send_data
        0x20003e48:    b5f0        ..      PUSH     {r4-r7,lr}
        0x20003e4a:    b081        ..      SUB      sp,sp,#4
        0x20003e4c:    460e        .F      MOV      r6,r1
        0x20003e4e:    4604        .F      MOV      r4,r0
        0x20003e50:    0b08        ..      LSRS     r0,r1,#12
        0x20003e52:    d013        ..      BEQ      0x20003e7c ; output_port_send_data + 52
        0x20003e54:    4f0f        .O      LDR      r7,[pc,#60] ; [0x20003e94] = 0x7ff
        0x20003e56:    0af5        ..      LSRS     r5,r6,#11
        0x20003e58:    403e        >@      ANDS     r6,r6,r7
        0x20003e5a:    9600        ..      STR      r6,[sp,#0]
        0x20003e5c:    4e0e        .N      LDR      r6,[pc,#56] ; [0x20003e98] = 0x20005d78
        0x20003e5e:    f001fa55    ..U.    BL       wait_output_dma_done ; 0x2000530c
        0x20003e62:    2001        .       MOVS     r0,#1
        0x20003e64:    02c2        ..      LSLS     r2,r0,#11
        0x20003e66:    4630        0F      MOV      r0,r6
        0x20003e68:    4621        !F      MOV      r1,r4
        0x20003e6a:    f7ffff03    ....    BL       hal_uart_transmit_dma ; 0x20003c74
        0x20003e6e:    1938        8.      ADDS     r0,r7,r4
        0x20003e70:    1c44        D.      ADDS     r4,r0,#1
        0x20003e72:    1e6d        m.      SUBS     r5,r5,#1
        0x20003e74:    d1f3        ..      BNE      0x20003e5e ; output_port_send_data + 22
        0x20003e76:    9e00        ..      LDR      r6,[sp,#0]
        0x20003e78:    2e00        ..      CMP      r6,#0
        0x20003e7a:    d006        ..      BEQ      0x20003e8a ; output_port_send_data + 66
        0x20003e7c:    f001fa46    ..F.    BL       wait_output_dma_done ; 0x2000530c
        0x20003e80:    b2b2        ..      UXTH     r2,r6
        0x20003e82:    4805        .H      LDR      r0,[pc,#20] ; [0x20003e98] = 0x20005d78
        0x20003e84:    4621        !F      MOV      r1,r4
        0x20003e86:    f7fffef5    ....    BL       hal_uart_transmit_dma ; 0x20003c74
        0x20003e8a:    f001fa3f    ..?.    BL       wait_output_dma_done ; 0x2000530c
        0x20003e8e:    b001        ..      ADD      sp,sp,#4
        0x20003e90:    bdf0        ..      POP      {r4-r7,pc}
        0x20003e92:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.3_0
        0x20003e94:    000007ff    ....    DCD    2047
    __arm_cp.3_1
        0x20003e98:    20005d78    x].     DCD    536894840
    $t
    pll_ana_clk_config
        0x20003e9c:    4770        pG      BX       lr
        0x20003e9e:    0000        ..      MOVS     r0,r0
    $t.56
    radar_chirp_num_get
        0x20003ea0:    0140        @.      LSLS     r0,r0,#5
        0x20003ea2:    4908        .I      LDR      r1,[pc,#32] ; [0x20003ec4] = 0x40012804
        0x20003ea4:    5840        @X      LDR      r0,[r0,r1]
        0x20003ea6:    b280        ..      UXTH     r0,r0
        0x20003ea8:    1c40        @.      ADDS     r0,r0,#1
        0x20003eaa:    4770        pG      BX       lr
    radar_chirp_num_set
        0x20003eac:    b510        ..      PUSH     {r4,lr}
        0x20003eae:    0140        @.      LSLS     r0,r0,#5
        0x20003eb0:    4a04        .J      LDR      r2,[pc,#16] ; [0x20003ec4] = 0x40012804
        0x20003eb2:    5883        .X      LDR      r3,[r0,r2]
        0x20003eb4:    4c46        FL      LDR      r4,[pc,#280] ; [0x20003fd0] = 0xffff0000
        0x20003eb6:    401c        .@      ANDS     r4,r4,r3
        0x20003eb8:    1e49        I.      SUBS     r1,r1,#1
        0x20003eba:    b289        ..      UXTH     r1,r1
        0x20003ebc:    1861        a.      ADDS     r1,r4,r1
        0x20003ebe:    5081        .P      STR      r1,[r0,r2]
        0x20003ec0:    bd10        ..      POP      {r4,pc}
        0x20003ec2:    46c0        .F      MOV      r8,r8
    $d.59
    __arm_cp.29_0
        0x20003ec4:    40012804    .(.@    DCD    1073817604
    $t.0
    radar_chirp_profile_config
        0x20003ec8:    b5f0        ..      PUSH     {r4-r7,lr}
        0x20003eca:    b08b        ..      SUB      sp,sp,#0x2c
        0x20003ecc:    460e        .F      MOV      r6,r1
        0x20003ece:    9001        ..      STR      r0,[sp,#4]
        0x20003ed0:    680c        .h      LDR      r4,[r1,#0]
        0x20003ed2:    6848        Hh      LDR      r0,[r1,#4]
        0x20003ed4:    9005        ..      STR      r0,[sp,#0x14]
        0x20003ed6:    6888        .h      LDR      r0,[r1,#8]
        0x20003ed8:    9002        ..      STR      r0,[sp,#8]
        0x20003eda:    68cd        .h      LDR      r5,[r1,#0xc]
        0x20003edc:    6908        .i      LDR      r0,[r1,#0x10]
        0x20003ede:    9503        ..      STR      r5,[sp,#0xc]
        0x20003ee0:    9004        ..      STR      r0,[sp,#0x10]
        0x20003ee2:    4345        EC      MULS     r5,r0,r5
        0x20003ee4:    6a09        .j      LDR      r1,[r1,#0x20]
        0x20003ee6:    6a70        pj      LDR      r0,[r6,#0x24]
        0x20003ee8:    6ab7        .j      LDR      r7,[r6,#0x28]
        0x20003eea:    69b2        .i      LDR      r2,[r6,#0x18]
        0x20003eec:    2300        .#      MOVS     r3,#0
        0x20003eee:    42a7        .B      CMP      r7,r4
        0x20003ef0:    9009        ..      STR      r0,[sp,#0x24]
        0x20003ef2:    9108        ..      STR      r1,[sp,#0x20]
        0x20003ef4:    9207        ..      STR      r2,[sp,#0x1c]
        0x20003ef6:    d916        ..      BLS      0x20003f26 ; radar_chirp_profile_config + 94
        0x20003ef8:    6af0        .j      LDR      r0,[r6,#0x2c]
        0x20003efa:    9006        ..      STR      r0,[sp,#0x18]
        0x20003efc:    207d        }       MOVS     r0,#0x7d
        0x20003efe:    00c1        ..      LSLS     r1,r0,#3
        0x20003f00:    4628        (F      MOV      r0,r5
        0x20003f02:    930a        ..      STR      r3,[sp,#0x28]
        0x20003f04:    f7fdfc34    ..4.    BL       __aeabi_uidiv ; 0x20001770
        0x20003f08:    9b0a        ..      LDR      r3,[sp,#0x28]
        0x20003f0a:    1900        ..      ADDS     r0,r0,r4
        0x20003f0c:    4287        .B      CMP      r7,r0
        0x20003f0e:    4619        .F      MOV      r1,r3
        0x20003f10:    463a        :F      MOV      r2,r7
        0x20003f12:    d80a        ..      BHI      0x20003f2a ; radar_chirp_profile_config + 98
        0x20003f14:    9906        ..      LDR      r1,[sp,#0x18]
        0x20003f16:    2900        .)      CMP      r1,#0
        0x20003f18:    d002        ..      BEQ      0x20003f20 ; radar_chirp_profile_config + 88
        0x20003f1a:    0408        ..      LSLS     r0,r1,#16
        0x20003f1c:    49fb        .I      LDR      r1,[pc,#1004] ; [0x2000430c] = 0xffff0000
        0x20003f1e:    1841        A.      ADDS     r1,r0,r1
        0x20003f20:    0090        ..      LSLS     r0,r2,#2
        0x20003f22:    1c43        C.      ADDS     r3,r0,#1
        0x20003f24:    e001        ..      B        0x20003f2a ; radar_chirp_profile_config + 98
        0x20003f26:    4619        .F      MOV      r1,r3
        0x20003f28:    463a        :F      MOV      r2,r7
        0x20003f2a:    7d30        0}      LDRB     r0,[r6,#0x14]
        0x20003f2c:    4f29        )O      LDR      r7,[pc,#164] ; [0x20003fd4] = 0x1388
        0x20003f2e:    2800        .(      CMP      r0,#0
        0x20003f30:    930a        ..      STR      r3,[sp,#0x28]
        0x20003f32:    9106        ..      STR      r1,[sp,#0x18]
        0x20003f34:    d00d        ..      BEQ      0x20003f52 ; radar_chirp_profile_config + 138
        0x20003f36:    207d        }       MOVS     r0,#0x7d
        0x20003f38:    00c1        ..      LSLS     r1,r0,#3
        0x20003f3a:    2b00        .+      CMP      r3,#0
        0x20003f3c:    d001        ..      BEQ      0x20003f42 ; radar_chirp_profile_config + 122
        0x20003f3e:    1b15        ..      SUBS     r5,r2,r4
        0x20003f40:    434d        MC      MULS     r5,r1,r5
        0x20003f42:    006a        j.      LSLS     r2,r5,#1
        0x20003f44:    0080        ..      LSLS     r0,r0,#2
        0x20003f46:    1810        ..      ADDS     r0,r2,r0
        0x20003f48:    f7fdfc12    ....    BL       __aeabi_uidiv ; 0x20001770
        0x20003f4c:    0040        @.      LSLS     r0,r0,#1
        0x20003f4e:    1c45        E.      ADDS     r5,r0,#1
        0x20003f50:    e009        ..      B        0x20003f66 ; radar_chirp_profile_config + 158
        0x20003f52:    200d        .       MOVS     r0,#0xd
        0x20003f54:    0200        ..      LSLS     r0,r0,#8
        0x20003f56:    69f1        .i      LDR      r1,[r6,#0x1c]
        0x20003f58:    4341        AC      MULS     r1,r0,r1
        0x20003f5a:    19c8        ..      ADDS     r0,r1,r7
        0x20003f5c:    491e        .I      LDR      r1,[pc,#120] ; [0x20003fd8] = 0x2710
        0x20003f5e:    f7fdfc07    ....    BL       __aeabi_uidiv ; 0x20001770
        0x20003f62:    4d1e        .M      LDR      r5,[pc,#120] ; [0x20003fdc] = 0x7fffe
        0x20003f64:    4005        .@      ANDS     r5,r5,r0
        0x20003f66:    9b03        ..      LDR      r3,[sp,#0xc]
        0x20003f68:    9e02        ..      LDR      r6,[sp,#8]
        0x20003f6a:    9801        ..      LDR      r0,[sp,#4]
        0x20003f6c:    0140        @.      LSLS     r0,r0,#5
        0x20003f6e:    0421        !.      LSLS     r1,r4,#16
        0x20003f70:    4a1b        .J      LDR      r2,[pc,#108] ; [0x20003fe0] = 0x40012800
        0x20003f72:    5081        .P      STR      r1,[r0,r2]
        0x20003f74:    1884        ..      ADDS     r4,r0,r2
        0x20003f76:    0430        0.      LSLS     r0,r6,#16
        0x20003f78:    4ee4        .N      LDR      r6,[pc,#912] ; [0x2000430c] = 0xffff0000
        0x20003f7a:    1980        ..      ADDS     r0,r0,r6
        0x20003f7c:    9905        ..      LDR      r1,[sp,#0x14]
        0x20003f7e:    1e49        I.      SUBS     r1,r1,#1
        0x20003f80:    b289        ..      UXTH     r1,r1
        0x20003f82:    4301        .C      ORRS     r1,r1,r0
        0x20003f84:    6061        a`      STR      r1,[r4,#4]
        0x20003f86:    200d        .       MOVS     r0,#0xd
        0x20003f88:    0300        ..      LSLS     r0,r0,#12
        0x20003f8a:    4358        XC      MULS     r0,r3,r0
        0x20003f8c:    19c0        ..      ADDS     r0,r0,r7
        0x20003f8e:    4912        .I      LDR      r1,[pc,#72] ; [0x20003fd8] = 0x2710
        0x20003f90:    f7fdfbee    ....    BL       __aeabi_uidiv ; 0x20001770
        0x20003f94:    9904        ..      LDR      r1,[sp,#0x10]
        0x20003f96:    0409        ..      LSLS     r1,r1,#16
        0x20003f98:    1989        ..      ADDS     r1,r1,r6
        0x20003f9a:    b280        ..      UXTH     r0,r0
        0x20003f9c:    4308        .C      ORRS     r0,r0,r1
        0x20003f9e:    60a0        .`      STR      r0,[r4,#8]
        0x20003fa0:    0428        (.      LSLS     r0,r5,#16
        0x20003fa2:    9907        ..      LDR      r1,[sp,#0x1c]
        0x20003fa4:    1e49        I.      SUBS     r1,r1,#1
        0x20003fa6:    b289        ..      UXTH     r1,r1
        0x20003fa8:    1840        @.      ADDS     r0,r0,r1
        0x20003faa:    60e0        .`      STR      r0,[r4,#0xc]
        0x20003fac:    9808        ..      LDR      r0,[sp,#0x20]
        0x20003fae:    1e40        @.      SUBS     r0,r0,#1
        0x20003fb0:    b280        ..      UXTH     r0,r0
        0x20003fb2:    6120         a      STR      r0,[r4,#0x10]
        0x20003fb4:    20ff        .       MOVS     r0,#0xff
        0x20003fb6:    0600        ..      LSLS     r0,r0,#24
        0x20003fb8:    9909        ..      LDR      r1,[sp,#0x24]
        0x20003fba:    4381        .C      BICS     r1,r1,r0
        0x20003fbc:    6161        aa      STR      r1,[r4,#0x14]
        0x20003fbe:    2000        .       MOVS     r0,#0
        0x20003fc0:    61a0        .a      STR      r0,[r4,#0x18]
        0x20003fc2:    980a        ..      LDR      r0,[sp,#0x28]
        0x20003fc4:    b280        ..      UXTH     r0,r0
        0x20003fc6:    9906        ..      LDR      r1,[sp,#0x18]
        0x20003fc8:    4308        .C      ORRS     r0,r0,r1
        0x20003fca:    61e0        .a      STR      r0,[r4,#0x1c]
        0x20003fcc:    b00b        ..      ADD      sp,sp,#0x2c
        0x20003fce:    bdf0        ..      POP      {r4-r7,pc}
    $d.1
    __arm_cp.0_0
        0x20003fd0:    ffff0000    ....    DCD    4294901760
    __arm_cp.0_1
        0x20003fd4:    00001388    ....    DCD    5000
    __arm_cp.0_2
        0x20003fd8:    00002710    .'..    DCD    10000
    __arm_cp.0_3
        0x20003fdc:    0007fffe    ....    DCD    524286
    __arm_cp.0_4
        0x20003fe0:    40012800    .(.@    DCD    1073817600
    $t.68
    radar_dcoc_set
        0x20003fe4:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x20003fe6:    4a0b        .J      LDR      r2,[pc,#44] ; [0x20004014] = 0x40103048
        0x20003fe8:    7813        .x      LDRB     r3,[r2,#0]
        0x20003fea:    2408        .$      MOVS     r4,#8
        0x20003fec:    431c        .C      ORRS     r4,r4,r3
        0x20003fee:    7014        .p      STRB     r4,[r2,#0]
        0x20003ff0:    233f        ?#      MOVS     r3,#0x3f
        0x20003ff2:    4018        .@      ANDS     r0,r0,r3
        0x20003ff4:    7854        Tx      LDRB     r4,[r2,#1]
        0x20003ff6:    25c0        .%      MOVS     r5,#0xc0
        0x20003ff8:    402c        ,@      ANDS     r4,r4,r5
        0x20003ffa:    1820         .      ADDS     r0,r4,r0
        0x20003ffc:    7050        Pp      STRB     r0,[r2,#1]
        0x20003ffe:    7850        Px      LDRB     r0,[r2,#1]
        0x20004000:    2440        @$      MOVS     r4,#0x40
        0x20004002:    4304        .C      ORRS     r4,r4,r0
        0x20004004:    7054        Tp      STRB     r4,[r2,#1]
        0x20004006:    4019        .@      ANDS     r1,r1,r3
        0x20004008:    7890        .x      LDRB     r0,[r2,#2]
        0x2000400a:    4028        (@      ANDS     r0,r0,r5
        0x2000400c:    1840        @.      ADDS     r0,r0,r1
        0x2000400e:    7090        .p      STRB     r0,[r2,#2]
        0x20004010:    bdb0        ..      POP      {r4,r5,r7,pc}
        0x20004012:    46c0        .F      MOV      r8,r8
    $d.69
    __arm_cp.34_0
        0x20004014:    40103048    H0.@    DCD    1074802760
    $t.52
    radar_deinit
        0x20004018:    b5f0        ..      PUSH     {r4-r7,lr}
        0x2000401a:    b083        ..      SUB      sp,sp,#0xc
        0x2000401c:    9002        ..      STR      r0,[sp,#8]
        0x2000401e:    f000fef9    ....    BL       radar_tx_pa_off ; 0x20004e14
        0x20004022:    4d32        2M      LDR      r5,[pc,#200] ; [0x200040ec] = 0x40103020
        0x20004024:    7ae8        .z      LDRB     r0,[r5,#0xb]
        0x20004026:    21bb        .!      MOVS     r1,#0xbb
        0x20004028:    4001        .@      ANDS     r1,r1,r0
        0x2000402a:    72e9        .r      STRB     r1,[r5,#0xb]
        0x2000402c:    7c68        h|      LDRB     r0,[r5,#0x11]
        0x2000402e:    21ef        .!      MOVS     r1,#0xef
        0x20004030:    4001        .@      ANDS     r1,r1,r0
        0x20004032:    7469        it      STRB     r1,[r5,#0x11]
        0x20004034:    7f28        (.      LDRB     r0,[r5,#0x1c]
        0x20004036:    21de        .!      MOVS     r1,#0xde
        0x20004038:    9101        ..      STR      r1,[sp,#4]
        0x2000403a:    4008        .@      ANDS     r0,r0,r1
        0x2000403c:    7728        (w      STRB     r0,[r5,#0x1c]
        0x2000403e:    7fa8        ..      LDRB     r0,[r5,#0x1e]
        0x20004040:    26fe        .&      MOVS     r6,#0xfe
        0x20004042:    4030        0@      ANDS     r0,r0,r6
        0x20004044:    77a8        .w      STRB     r0,[r5,#0x1e]
        0x20004046:    482a        *H      LDR      r0,[pc,#168] ; [0x200040f0] = 0x40103041
        0x20004048:    7801        .x      LDRB     r1,[r0,#0]
        0x2000404a:    227f        ."      MOVS     r2,#0x7f
        0x2000404c:    400a        .@      ANDS     r2,r2,r1
        0x2000404e:    7002        .p      STRB     r2,[r0,#0]
        0x20004050:    7841        Ax      LDRB     r1,[r0,#1]
        0x20004052:    4031        1@      ANDS     r1,r1,r6
        0x20004054:    7041        Ap      STRB     r1,[r0,#1]
        0x20004056:    4c27        'L      LDR      r4,[pc,#156] ; [0x200040f4] = 0x40103000
        0x20004058:    7f20         .      LDRB     r0,[r4,#0x1c]
        0x2000405a:    4030        0@      ANDS     r0,r0,r6
        0x2000405c:    7720         w      STRB     r0,[r4,#0x1c]
        0x2000405e:    7f60        `.      LDRB     r0,[r4,#0x1d]
        0x20004060:    21df        .!      MOVS     r1,#0xdf
        0x20004062:    4001        .@      ANDS     r1,r1,r0
        0x20004064:    7761        aw      STRB     r1,[r4,#0x1d]
        0x20004066:    7fa0        ..      LDRB     r0,[r4,#0x1e]
        0x20004068:    27bf        .'      MOVS     r7,#0xbf
        0x2000406a:    4038        8@      ANDS     r0,r0,r7
        0x2000406c:    77a0        .w      STRB     r0,[r4,#0x1e]
        0x2000406e:    7f20         .      LDRB     r0,[r4,#0x1c]
        0x20004070:    218f        .!      MOVS     r1,#0x8f
        0x20004072:    4001        .@      ANDS     r1,r1,r0
        0x20004074:    3120         1      ADDS     r1,r1,#0x20
        0x20004076:    7721        !w      STRB     r1,[r4,#0x1c]
        0x20004078:    7f28        (.      LDRB     r0,[r5,#0x1c]
        0x2000407a:    4038        8@      ANDS     r0,r0,r7
        0x2000407c:    7728        (w      STRB     r0,[r5,#0x1c]
        0x2000407e:    7921        !y      LDRB     r1,[r4,#4]
        0x20004080:    20f8        .       MOVS     r0,#0xf8
        0x20004082:    4001        .@      ANDS     r1,r1,r0
        0x20004084:    7121        !q      STRB     r1,[r4,#4]
        0x20004086:    7b21        !{      LDRB     r1,[r4,#0xc]
        0x20004088:    4031        1@      ANDS     r1,r1,r6
        0x2000408a:    7321        !s      STRB     r1,[r4,#0xc]
        0x2000408c:    9902        ..      LDR      r1,[sp,#8]
        0x2000408e:    2901        .)      CMP      r1,#1
        0x20004090:    d105        ..      BNE      0x2000409e ; radar_deinit + 134
        0x20004092:    7821        !x      LDRB     r1,[r4,#0]
        0x20004094:    4001        .@      ANDS     r1,r1,r0
        0x20004096:    7021        !p      STRB     r1,[r4,#0]
        0x20004098:    7a20         z      LDRB     r0,[r4,#8]
        0x2000409a:    4030        0@      ANDS     r0,r0,r6
        0x2000409c:    7220         r      STRB     r0,[r4,#8]
        0x2000409e:    f001f9ff    ....    BL       $Ven$TT$L$$pmu_rf_pwr_off ; 0x200054a0
        0x200040a2:    7ba8        .{      LDRB     r0,[r5,#0xe]
        0x200040a4:    4038        8@      ANDS     r0,r0,r7
        0x200040a6:    73a8        .s      STRB     r0,[r5,#0xe]
        0x200040a8:    7be8        .{      LDRB     r0,[r5,#0xf]
        0x200040aa:    21f7        .!      MOVS     r1,#0xf7
        0x200040ac:    4008        .@      ANDS     r0,r0,r1
        0x200040ae:    73e8        .s      STRB     r0,[r5,#0xf]
        0x200040b0:    7c28        (|      LDRB     r0,[r5,#0x10]
        0x200040b2:    9a01        ..      LDR      r2,[sp,#4]
        0x200040b4:    4010        .@      ANDS     r0,r0,r2
        0x200040b6:    7428        (t      STRB     r0,[r5,#0x10]
        0x200040b8:    7c68        h|      LDRB     r0,[r5,#0x11]
        0x200040ba:    4008        .@      ANDS     r0,r0,r1
        0x200040bc:    7468        ht      STRB     r0,[r5,#0x11]
        0x200040be:    7fe0        ..      LDRB     r0,[r4,#0x1f]
        0x200040c0:    211f        .!      MOVS     r1,#0x1f
        0x200040c2:    4001        .@      ANDS     r1,r1,r0
        0x200040c4:    77e1        .w      STRB     r1,[r4,#0x1f]
        0x200040c6:    7928        (y      LDRB     r0,[r5,#4]
        0x200040c8:    21fd        .!      MOVS     r1,#0xfd
        0x200040ca:    4001        .@      ANDS     r1,r1,r0
        0x200040cc:    7129        )q      STRB     r1,[r5,#4]
        0x200040ce:    9802        ..      LDR      r0,[sp,#8]
        0x200040d0:    f000feee    ....    BL       rf_ldo_sdm_en_clear ; 0x20004eb0
        0x200040d4:    7828        (x      LDRB     r0,[r5,#0]
        0x200040d6:    4030        0@      ANDS     r0,r0,r6
        0x200040d8:    7028        (p      STRB     r0,[r5,#0]
        0x200040da:    78a8        .x      LDRB     r0,[r5,#2]
        0x200040dc:    4030        0@      ANDS     r0,r0,r6
        0x200040de:    70a8        .p      STRB     r0,[r5,#2]
        0x200040e0:    7928        (y      LDRB     r0,[r5,#4]
        0x200040e2:    4030        0@      ANDS     r0,r0,r6
        0x200040e4:    7128        (q      STRB     r0,[r5,#4]
        0x200040e6:    b003        ..      ADD      sp,sp,#0xc
        0x200040e8:    bdf0        ..      POP      {r4-r7,pc}
        0x200040ea:    46c0        .F      MOV      r8,r8
    $d.53
    __arm_cp.26_0
        0x200040ec:    40103020     0.@    DCD    1074802720
    __arm_cp.26_1
        0x200040f0:    40103041    A0.@    DCD    1074802753
    __arm_cp.26_2
        0x200040f4:    40103000    .0.@    DCD    1074802688
    $t.4
    radar_drv_get_uuid
        0x200040f8:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x200040fa:    2800        .(      CMP      r0,#0
        0x200040fc:    d017        ..      BEQ      0x2000412e ; radar_drv_get_uuid + 54
        0x200040fe:    4604        .F      MOV      r4,r0
        0x20004100:    4d0b        .M      LDR      r5,[pc,#44] ; [0x20004130] = 0x20005cc8
        0x20004102:    6868        hh      LDR      r0,[r5,#4]
        0x20004104:    68a9        .h      LDR      r1,[r5,#8]
        0x20004106:    4301        .C      ORRS     r1,r1,r0
        0x20004108:    d101        ..      BNE      0x2000410e ; radar_drv_get_uuid + 22
        0x2000410a:    f7fdf82d    ..-.    BL       spifls_get_flash_uid ; 0x20001168
        0x2000410e:    6868        hh      LDR      r0,[r5,#4]
        0x20004110:    68a9        .h      LDR      r1,[r5,#8]
        0x20004112:    7121        !q      STRB     r1,[r4,#4]
        0x20004114:    7020         p      STRB     r0,[r4,#0]
        0x20004116:    0e0a        ..      LSRS     r2,r1,#24
        0x20004118:    71e2        .q      STRB     r2,[r4,#7]
        0x2000411a:    0c0a        ..      LSRS     r2,r1,#16
        0x2000411c:    71a2        .q      STRB     r2,[r4,#6]
        0x2000411e:    0a09        ..      LSRS     r1,r1,#8
        0x20004120:    7161        aq      STRB     r1,[r4,#5]
        0x20004122:    0e01        ..      LSRS     r1,r0,#24
        0x20004124:    70e1        .p      STRB     r1,[r4,#3]
        0x20004126:    0c01        ..      LSRS     r1,r0,#16
        0x20004128:    70a1        .p      STRB     r1,[r4,#2]
        0x2000412a:    0a00        ..      LSRS     r0,r0,#8
        0x2000412c:    7060        `p      STRB     r0,[r4,#1]
        0x2000412e:    bdb0        ..      POP      {r4,r5,r7,pc}
    $d.5
    __arm_cp.2_0
        0x20004130:    20005cc8    .\.     DCD    536894664
    $t.44
    radar_faston_time_set
        0x20004134:    21ff        .!      MOVS     r1,#0xff
        0x20004136:    0409        ..      LSLS     r1,r1,#16
        0x20004138:    4a03        .J      LDR      r2,[pc,#12] ; [0x20004148] = 0x40012060
        0x2000413a:    6813        .h      LDR      r3,[r2,#0]
        0x2000413c:    438b        .C      BICS     r3,r3,r1
        0x2000413e:    0400        ..      LSLS     r0,r0,#16
        0x20004140:    1818        ..      ADDS     r0,r3,r0
        0x20004142:    6010        .`      STR      r0,[r2,#0]
        0x20004144:    4770        pG      BX       lr
        0x20004146:    46c0        .F      MOV      r8,r8
    $d.45
    __arm_cp.22_0
        0x20004148:    40012060    ` .@    DCD    1073815648
    $t.0
    radar_filter_cfg
        0x2000414c:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x2000414e:    4604        .F      MOV      r4,r0
        0x20004150:    7800        .x      LDRB     r0,[r0,#0]
        0x20004152:    2501        .%      MOVS     r5,#1
        0x20004154:    2800        .(      CMP      r0,#0
        0x20004156:    4628        (F      MOV      r0,r5
        0x20004158:    d103        ..      BNE      0x20004162 ; radar_filter_cfg + 22
        0x2000415a:    f000fd65    ..e.    BL       radar_rx_ch_get ; 0x20004c28
        0x2000415e:    1e41        A.      SUBS     r1,r0,#1
        0x20004160:    4188        .A      SBCS     r0,r0,r1
        0x20004162:    4913        .I      LDR      r1,[pc,#76] ; [0x200041b0] = 0x40013000
        0x20004164:    680a        .h      LDR      r2,[r1,#0]
        0x20004166:    230c        .#      MOVS     r3,#0xc
        0x20004168:    4013        .@      ANDS     r3,r3,r2
        0x2000416a:    1818        ..      ADDS     r0,r3,r0
        0x2000416c:    7862        bx      LDRB     r2,[r4,#1]
        0x2000416e:    07d2        ..      LSLS     r2,r2,#31
        0x20004170:    0f92        ..      LSRS     r2,r2,#30
        0x20004172:    1880        ..      ADDS     r0,r0,r2
        0x20004174:    78a2        .x      LDRB     r2,[r4,#2]
        0x20004176:    0112        ..      LSLS     r2,r2,#4
        0x20004178:    1880        ..      ADDS     r0,r0,r2
        0x2000417a:    78e2        .x      LDRB     r2,[r4,#3]
        0x2000417c:    0312        ..      LSLS     r2,r2,#12
        0x2000417e:    1880        ..      ADDS     r0,r0,r2
        0x20004180:    88a2        ..      LDRH     r2,[r4,#4]
        0x20004182:    1e52        R.      SUBS     r2,r2,#1
        0x20004184:    0592        ..      LSLS     r2,r2,#22
        0x20004186:    0892        ..      LSRS     r2,r2,#2
        0x20004188:    1880        ..      ADDS     r0,r0,r2
        0x2000418a:    79a2        .y      LDRB     r2,[r4,#6]
        0x2000418c:    07d2        ..      LSLS     r2,r2,#31
        0x2000418e:    0852        R.      LSRS     r2,r2,#1
        0x20004190:    1880        ..      ADDS     r0,r0,r2
        0x20004192:    79e2        .y      LDRB     r2,[r4,#7]
        0x20004194:    07d2        ..      LSLS     r2,r2,#31
        0x20004196:    4302        .C      ORRS     r2,r2,r0
        0x20004198:    600a        .`      STR      r2,[r1,#0]
        0x2000419a:    04e8        ..      LSLS     r0,r5,#19
        0x2000419c:    690a        .i      LDR      r2,[r1,#0x10]
        0x2000419e:    4302        .C      ORRS     r2,r2,r0
        0x200041a0:    610a        .a      STR      r2,[r1,#0x10]
        0x200041a2:    bdb0        ..      POP      {r4,r5,r7,pc}
    radar_filter_chirp_size_get
        0x200041a4:    4802        .H      LDR      r0,[pc,#8] ; [0x200041b0] = 0x40013000
        0x200041a6:    6800        .h      LDR      r0,[r0,#0]
        0x200041a8:    0080        ..      LSLS     r0,r0,#2
        0x200041aa:    0d80        ..      LSRS     r0,r0,#22
        0x200041ac:    1c40        @.      ADDS     r0,r0,#1
        0x200041ae:    4770        pG      BX       lr
    $d.3
    __arm_cp.1_0
        0x200041b0:    40013000    .0.@    DCD    1073819648
    $t.10
    radar_filter_dma_cfg
        0x200041b4:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x200041b6:    4604        .F      MOV      r4,r0
        0x200041b8:    2001        .       MOVS     r0,#1
        0x200041ba:    0485        ..      LSLS     r5,r0,#18
        0x200041bc:    78a0        .x      LDRB     r0,[r4,#2]
        0x200041be:    2800        .(      CMP      r0,#0
        0x200041c0:    d104        ..      BNE      0x200041cc ; radar_filter_dma_cfg + 24
        0x200041c2:    f000fd31    ..1.    BL       radar_rx_ch_get ; 0x20004c28
        0x200041c6:    2800        .(      CMP      r0,#0
        0x200041c8:    d100        ..      BNE      0x200041cc ; radar_filter_dma_cfg + 24
        0x200041ca:    4605        .F      MOV      r5,r0
        0x200041cc:    2007        .       MOVS     r0,#7
        0x200041ce:    0400        ..      LSLS     r0,r0,#16
        0x200041d0:    4906        .I      LDR      r1,[pc,#24] ; [0x200041ec] = 0x40013010
        0x200041d2:    680a        .h      LDR      r2,[r1,#0]
        0x200041d4:    4382        .C      BICS     r2,r2,r0
        0x200041d6:    432a        *C      ORRS     r2,r2,r5
        0x200041d8:    7820         x      LDRB     r0,[r4,#0]
        0x200041da:    07c0        ..      LSLS     r0,r0,#31
        0x200041dc:    0bc0        ..      LSRS     r0,r0,#15
        0x200041de:    4310        .C      ORRS     r0,r0,r2
        0x200041e0:    7862        bx      LDRB     r2,[r4,#1]
        0x200041e2:    07d2        ..      LSLS     r2,r2,#31
        0x200041e4:    0b92        ..      LSRS     r2,r2,#14
        0x200041e6:    4302        .C      ORRS     r2,r2,r0
        0x200041e8:    600a        .`      STR      r2,[r1,#0]
        0x200041ea:    bdb0        ..      POP      {r4,r5,r7,pc}
    $d.11
    __arm_cp.5_0
        0x200041ec:    40013010    .0.@    DCD    1073819664
    $t
    radar_fmcw_cfg
        0x200041f0:    b510        ..      PUSH     {r4,lr}
        0x200041f2:    b0ec        ..      SUB      sp,sp,#0x1b0
        0x200041f4:    206b        k       MOVS     r0,#0x6b
        0x200041f6:    0082        ..      LSLS     r2,r0,#2
        0x200041f8:    ac01        ..      ADD      r4,sp,#4
        0x200041fa:    4909        .I      LDR      r1,[pc,#36] ; [0x20004220] = 0x200054f4
        0x200041fc:    4620         F      MOV      r0,r4
        0x200041fe:    f7fcff23    ..#.    BL       __aeabi_memcpy4 ; 0x20001048
        0x20004202:    2100        .!      MOVS     r1,#0
        0x20004204:    4620         F      MOV      r0,r4
        0x20004206:    f7fffb1d    ....    BL       hal_radar_init ; 0x20003844
        0x2000420a:    2800        .(      CMP      r0,#0
        0x2000420c:    d002        ..      BEQ      0x20004214 ; radar_fmcw_cfg + 36
        0x2000420e:    a005        ..      ADR      r0,{pc}+0x16 ; 0x20004224
        0x20004210:    f7fdfa18    ....    BL       puts ; 0x20001644
        0x20004214:    2000        .       MOVS     r0,#0
        0x20004216:    2140        @!      MOVS     r1,#0x40
        0x20004218:    f000fbbe    ....    BL       radar_irq_enable ; 0x20004998
        0x2000421c:    b06c        l.      ADD      sp,sp,#0x1b0
        0x2000421e:    bd10        ..      POP      {r4,pc}
    $d
    __arm_cp.0_0
        0x20004220:    200054f4    .T.     DCD    536892660
        0x20004224:    4f525245    ERRO    DCD    1330795077
        0x20004228:    72203a52    R: r    DCD    1914714706
        0x2000422c:    72616461    adar    DCD    1918985313
        0x20004230:    696e6920     ini    DCD    1768843552
        0x20004234:    61662074    t fa    DCD    1634082932
        0x20004238:    0d216c69    il!.    DCD    220294249
        0x2000423c:    00000000    ....    DCD    0
    $t.24
    radar_frame_config
        0x20004240:    b570        p.      PUSH     {r4-r6,lr}
        0x20004242:    4604        .F      MOV      r4,r0
        0x20004244:    6845        Eh      LDR      r5,[r0,#4]
        0x20004246:    f000f849    ..I.    BL       radar_frame_interval_random_ctrl_flag_get ; 0x200042dc
        0x2000424a:    2801        .(      CMP      r0,#1
        0x2000424c:    d101        ..      BNE      0x20004252 ; radar_frame_config + 18
        0x2000424e:    2600        .&      MOVS     r6,#0
        0x20004250:    e002        ..      B        0x20004258 ; radar_frame_config + 24
        0x20004252:    6820         h      LDR      r0,[r4,#0]
        0x20004254:    1e40        @.      SUBS     r0,r0,#1
        0x20004256:    b286        ..      UXTH     r6,r0
        0x20004258:    481f        .H      LDR      r0,[pc,#124] ; [0x200042d8] = 0x20005cbc
        0x2000425a:    6801        .h      LDR      r1,[r0,#0]
        0x2000425c:    2900        .)      CMP      r1,#0
        0x2000425e:    d101        ..      BNE      0x20004264 ; radar_frame_config + 36
        0x20004260:    6861        ah      LDR      r1,[r4,#4]
        0x20004262:    6001        .`      STR      r1,[r0,#0]
        0x20004264:    220d        ."      MOVS     r2,#0xd
        0x20004266:    2100        .!      MOVS     r1,#0
        0x20004268:    4628        (F      MOV      r0,r5
        0x2000426a:    460b        .F      MOV      r3,r1
        0x2000426c:    f7fdf92d    ..-.    BL       __aeabi_lmul ; 0x200014ca
        0x20004270:    0609        ..      LSLS     r1,r1,#24
        0x20004272:    0a00        ..      LSRS     r0,r0,#8
        0x20004274:    1840        @.      ADDS     r0,r0,r1
        0x20004276:    1d40        @.      ADDS     r0,r0,#5
        0x20004278:    210a        .!      MOVS     r1,#0xa
        0x2000427a:    f7fdfa79    ..y.    BL       __aeabi_uidiv ; 0x20001770
        0x2000427e:    0400        ..      LSLS     r0,r0,#16
        0x20004280:    1831        1.      ADDS     r1,r6,r0
        0x20004282:    4821        !H      LDR      r0,[pc,#132] ; [0x20004308] = 0x40012000
        0x20004284:    6001        .`      STR      r1,[r0,#0]
        0x20004286:    7b21        !{      LDRB     r1,[r4,#0xc]
        0x20004288:    2207        ."      MOVS     r2,#7
        0x2000428a:    400a        .@      ANDS     r2,r2,r1
        0x2000428c:    7b61        a{      LDRB     r1,[r4,#0xd]
        0x2000428e:    0749        I.      LSLS     r1,r1,#29
        0x20004290:    0e89        ..      LSRS     r1,r1,#26
        0x20004292:    1889        ..      ADDS     r1,r1,r2
        0x20004294:    7ba2        .{      LDRB     r2,[r4,#0xe]
        0x20004296:    0752        R.      LSLS     r2,r2,#29
        0x20004298:    0dd2        ..      LSRS     r2,r2,#23
        0x2000429a:    1851        Q.      ADDS     r1,r2,r1
        0x2000429c:    7be2        .{      LDRB     r2,[r4,#0xf]
        0x2000429e:    0752        R.      LSLS     r2,r2,#29
        0x200042a0:    0d12        ..      LSRS     r2,r2,#20
        0x200042a2:    1889        ..      ADDS     r1,r1,r2
        0x200042a4:    7c22        "|      LDRB     r2,[r4,#0x10]
        0x200042a6:    0752        R.      LSLS     r2,r2,#29
        0x200042a8:    0c52        R.      LSRS     r2,r2,#17
        0x200042aa:    1889        ..      ADDS     r1,r1,r2
        0x200042ac:    7c62        b|      LDRB     r2,[r4,#0x11]
        0x200042ae:    0752        R.      LSLS     r2,r2,#29
        0x200042b0:    0b92        ..      LSRS     r2,r2,#14
        0x200042b2:    1889        ..      ADDS     r1,r1,r2
        0x200042b4:    7ca2        .|      LDRB     r2,[r4,#0x12]
        0x200042b6:    0752        R.      LSLS     r2,r2,#29
        0x200042b8:    0ad2        ..      LSRS     r2,r2,#11
        0x200042ba:    1889        ..      ADDS     r1,r1,r2
        0x200042bc:    7ce2        .|      LDRB     r2,[r4,#0x13]
        0x200042be:    0752        R.      LSLS     r2,r2,#29
        0x200042c0:    0a12        ..      LSRS     r2,r2,#8
        0x200042c2:    430a        .C      ORRS     r2,r2,r1
        0x200042c4:    7d21        !}      LDRB     r1,[r4,#0x14]
        0x200042c6:    1e49        I.      SUBS     r1,r1,#1
        0x200042c8:    0689        ..      LSLS     r1,r1,#26
        0x200042ca:    0889        ..      LSRS     r1,r1,#2
        0x200042cc:    4311        .C      ORRS     r1,r1,r2
        0x200042ce:    6081        .`      STR      r1,[r0,#8]
        0x200042d0:    68a1        .h      LDR      r1,[r4,#8]
        0x200042d2:    60c1        .`      STR      r1,[r0,#0xc]
        0x200042d4:    bd70        p.      POP      {r4-r6,pc}
        0x200042d6:    46c0        .F      MOV      r8,r8
    $d.25
    __arm_cp.12_0
        0x200042d8:    20005cbc    .\.     DCD    536894652
    $t.56
    radar_frame_interval_random_ctrl_flag_get
        0x200042dc:    4801        .H      LDR      r0,[pc,#4] ; [0x200042e4] = 0x20005c70
        0x200042de:    7800        .x      LDRB     r0,[r0,#0]
        0x200042e0:    4770        pG      BX       lr
        0x200042e2:    46c0        .F      MOV      r8,r8
    $d.57
    __arm_cp.28_0
        0x200042e4:    20005c70    p\.     DCD    536894576
    $t.54
    radar_frame_repeat_times_get
        0x200042e8:    4807        .H      LDR      r0,[pc,#28] ; [0x20004308] = 0x40012000
        0x200042ea:    6800        .h      LDR      r0,[r0,#0]
        0x200042ec:    b280        ..      UXTH     r0,r0
        0x200042ee:    1c40        @.      ADDS     r0,r0,#1
        0x200042f0:    4770        pG      BX       lr
        0x200042f2:    46c0        .F      MOV      r8,r8
    radar_frame_repeat_times_set
        0x200042f4:    4904        .I      LDR      r1,[pc,#16] ; [0x20004308] = 0x40012000
        0x200042f6:    680a        .h      LDR      r2,[r1,#0]
        0x200042f8:    4b04        .K      LDR      r3,[pc,#16] ; [0x2000430c] = 0xffff0000
        0x200042fa:    4013        .@      ANDS     r3,r3,r2
        0x200042fc:    1e40        @.      SUBS     r0,r0,#1
        0x200042fe:    b280        ..      UXTH     r0,r0
        0x20004300:    1818        ..      ADDS     r0,r3,r0
        0x20004302:    6008        .`      STR      r0,[r1,#0]
        0x20004304:    4770        pG      BX       lr
        0x20004306:    46c0        .F      MOV      r8,r8
    $d.53
    __arm_cp.26_0
        0x20004308:    40012000    . .@    DCD    1073815552
    __arm_cp.26_1
        0x2000430c:    ffff0000    ....    DCD    4294901760
    $t.38
    radar_frame_start
        0x20004310:    4807        .H      LDR      r0,[pc,#28] ; [0x20004330] = 0x40012004
        0x20004312:    6801        .h      LDR      r1,[r0,#0]
        0x20004314:    2205        ."      MOVS     r2,#5
        0x20004316:    430a        .C      ORRS     r2,r2,r1
        0x20004318:    6002        .`      STR      r2,[r0,#0]
        0x2000431a:    4770        pG      BX       lr
    radar_frame_trigger_mode_set
        0x2000431c:    4904        .I      LDR      r1,[pc,#16] ; [0x20004330] = 0x40012004
        0x2000431e:    680a        .h      LDR      r2,[r1,#0]
        0x20004320:    2302        .#      MOVS     r3,#2
        0x20004322:    439a        .C      BICS     r2,r2,r3
        0x20004324:    07c0        ..      LSLS     r0,r0,#31
        0x20004326:    0f80        ..      LSRS     r0,r0,#30
        0x20004328:    1810        ..      ADDS     r0,r2,r0
        0x2000432a:    6008        .`      STR      r0,[r1,#0]
        0x2000432c:    4770        pG      BX       lr
        0x2000432e:    46c0        .F      MOV      r8,r8
    $d.37
    __arm_cp.18_0
        0x20004330:    40012004    . .@    DCD    1073815556
    $t.66
    radar_init
        0x20004334:    b5f0        ..      PUSH     {r4-r7,lr}
        0x20004336:    b08b        ..      SUB      sp,sp,#0x2c
        0x20004338:    900a        ..      STR      r0,[sp,#0x28]
        0x2000433a:    f001f8b7    ....    BL       $Ven$TT$L$$pmu_version_id_get ; 0x200054ac
        0x2000433e:    4605        .F      MOV      r5,r0
        0x20004340:    2601        .&      MOVS     r6,#1
        0x20004342:    4630        0F      MOV      r0,r6
        0x20004344:    f000fee8    ....    BL       sys_clk_sdm_inv_set ; 0x20005118
        0x20004348:    f001f8b6    ....    BL       $Ven$TT$L$$pmu_rf_pwr_on ; 0x200054b8
        0x2000434c:    48b5        .H      LDR      r0,[pc,#724] ; [0x20004624] = 0x27ac40
        0x2000434e:    f001f8b9    ....    BL       $Ven$TT$L$$pmu_clk_dcdc_set ; 0x200054c4
        0x20004352:    0928        (.      LSRS     r0,r5,#4
        0x20004354:    0129        ).      LSLS     r1,r5,#4
        0x20004356:    1808        ..      ADDS     r0,r1,r0
        0x20004358:    b2c7        ..      UXTB     r7,r0
        0x2000435a:    f7fcfee3    ....    BL       critical_section_start ; 0x20001124
        0x2000435e:    48b2        .H      LDR      r0,[pc,#712] ; [0x20004628] = 0x40103450
        0x20004360:    2f03        ./      CMP      r7,#3
        0x20004362:    d805        ..      BHI      0x20004370 ; radar_init + 60
        0x20004364:    7800        .x      LDRB     r0,[r0,#0]
        0x20004366:    9009        ..      STR      r0,[sp,#0x24]
        0x20004368:    2007        .       MOVS     r0,#7
        0x2000436a:    f001f8b1    ....    BL       $Ven$TT$L$$pmu_set_dig_vcore ; 0x200054d0
        0x2000436e:    e001        ..      B        0x20004374 ; radar_init + 64
        0x20004370:    2000        .       MOVS     r0,#0
        0x20004372:    9009        ..      STR      r0,[sp,#0x24]
        0x20004374:    4630        0F      MOV      r0,r6
        0x20004376:    f7fdffb5    ....    BL       delay_us ; 0x200022e4
        0x2000437a:    4cac        .L      LDR      r4,[pc,#688] ; [0x2000462c] = 0x40103020
        0x2000437c:    7820         x      LDRB     r0,[r4,#0]
        0x2000437e:    4330        0C      ORRS     r0,r0,r6
        0x20004380:    7020         p      STRB     r0,[r4,#0]
        0x20004382:    78a0        .x      LDRB     r0,[r4,#2]
        0x20004384:    4330        0C      ORRS     r0,r0,r6
        0x20004386:    70a0        .p      STRB     r0,[r4,#2]
        0x20004388:    7920         y      LDRB     r0,[r4,#4]
        0x2000438a:    9604        ..      STR      r6,[sp,#0x10]
        0x2000438c:    4330        0C      ORRS     r0,r0,r6
        0x2000438e:    7120         q      STRB     r0,[r4,#4]
        0x20004390:    2002        .       MOVS     r0,#2
        0x20004392:    4605        .F      MOV      r5,r0
        0x20004394:    f7fdffa6    ....    BL       delay_us ; 0x200022e4
        0x20004398:    2f03        ./      CMP      r7,#3
        0x2000439a:    d802        ..      BHI      0x200043a2 ; radar_init + 110
        0x2000439c:    48a2        .H      LDR      r0,[pc,#648] ; [0x20004628] = 0x40103450
        0x2000439e:    9909        ..      LDR      r1,[sp,#0x24]
        0x200043a0:    7001        .p      STRB     r1,[r0,#0]
        0x200043a2:    f7fcfed1    ....    BL       critical_section_end ; 0x20001148
        0x200043a6:    7ba0        .{      LDRB     r0,[r4,#0xe]
        0x200043a8:    2140        @!      MOVS     r1,#0x40
        0x200043aa:    9107        ..      STR      r1,[sp,#0x1c]
        0x200043ac:    4308        .C      ORRS     r0,r0,r1
        0x200043ae:    73a0        .s      STRB     r0,[r4,#0xe]
        0x200043b0:    7be0        .{      LDRB     r0,[r4,#0xf]
        0x200043b2:    2108        .!      MOVS     r1,#8
        0x200043b4:    4308        .C      ORRS     r0,r0,r1
        0x200043b6:    73e0        .s      STRB     r0,[r4,#0xf]
        0x200043b8:    7c20         |      LDRB     r0,[r4,#0x10]
        0x200043ba:    2221        !"      MOVS     r2,#0x21
        0x200043bc:    9209        ..      STR      r2,[sp,#0x24]
        0x200043be:    4310        .C      ORRS     r0,r0,r2
        0x200043c0:    7420         t      STRB     r0,[r4,#0x10]
        0x200043c2:    7c60        `|      LDRB     r0,[r4,#0x11]
        0x200043c4:    4308        .C      ORRS     r0,r0,r1
        0x200043c6:    7460        `t      STRB     r0,[r4,#0x11]
        0x200043c8:    4f99        .O      LDR      r7,[pc,#612] ; [0x20004630] = 0x40103000
        0x200043ca:    7ff8        ..      LDRB     r0,[r7,#0x1f]
        0x200043cc:    26e0        .&      MOVS     r6,#0xe0
        0x200043ce:    4330        0C      ORRS     r0,r0,r6
        0x200043d0:    77f8        .w      STRB     r0,[r7,#0x1f]
        0x200043d2:    7920         y      LDRB     r0,[r4,#4]
        0x200043d4:    9503        ..      STR      r5,[sp,#0xc]
        0x200043d6:    4328        (C      ORRS     r0,r0,r5
        0x200043d8:    7120         q      STRB     r0,[r4,#4]
        0x200043da:    7ba0        .{      LDRB     r0,[r4,#0xe]
        0x200043dc:    2180        .!      MOVS     r1,#0x80
        0x200043de:    9102        ..      STR      r1,[sp,#8]
        0x200043e0:    4308        .C      ORRS     r0,r0,r1
        0x200043e2:    73a0        .s      STRB     r0,[r4,#0xe]
        0x200043e4:    7be0        .{      LDRB     r0,[r4,#0xf]
        0x200043e6:    2510        .%      MOVS     r5,#0x10
        0x200043e8:    4328        (C      ORRS     r0,r0,r5
        0x200043ea:    73e0        .s      STRB     r0,[r4,#0xf]
        0x200043ec:    7c20         |      LDRB     r0,[r4,#0x10]
        0x200043ee:    2142        B!      MOVS     r1,#0x42
        0x200043f0:    4301        .C      ORRS     r1,r1,r0
        0x200043f2:    7421        !t      STRB     r1,[r4,#0x10]
        0x200043f4:    2005        .       MOVS     r0,#5
        0x200043f6:    9006        ..      STR      r0,[sp,#0x18]
        0x200043f8:    f7fdff74    ..t.    BL       delay_us ; 0x200022e4
        0x200043fc:    7ba0        .{      LDRB     r0,[r4,#0xe]
        0x200043fe:    217f        .!      MOVS     r1,#0x7f
        0x20004400:    9105        ..      STR      r1,[sp,#0x14]
        0x20004402:    4008        .@      ANDS     r0,r0,r1
        0x20004404:    73a0        .s      STRB     r0,[r4,#0xe]
        0x20004406:    7be0        .{      LDRB     r0,[r4,#0xf]
        0x20004408:    21ef        .!      MOVS     r1,#0xef
        0x2000440a:    9108        ..      STR      r1,[sp,#0x20]
        0x2000440c:    4008        .@      ANDS     r0,r0,r1
        0x2000440e:    73e0        .s      STRB     r0,[r4,#0xf]
        0x20004410:    7c20         |      LDRB     r0,[r4,#0x10]
        0x20004412:    21bd        .!      MOVS     r1,#0xbd
        0x20004414:    4001        .@      ANDS     r1,r1,r0
        0x20004416:    7421        !t      STRB     r1,[r4,#0x10]
        0x20004418:    7ae0        .z      LDRB     r0,[r4,#0xb]
        0x2000441a:    2144        D!      MOVS     r1,#0x44
        0x2000441c:    4301        .C      ORRS     r1,r1,r0
        0x2000441e:    72e1        .r      STRB     r1,[r4,#0xb]
        0x20004420:    7c60        `|      LDRB     r0,[r4,#0x11]
        0x20004422:    4328        (C      ORRS     r0,r0,r5
        0x20004424:    7460        `t      STRB     r0,[r4,#0x11]
        0x20004426:    7f20         .      LDRB     r0,[r4,#0x1c]
        0x20004428:    9909        ..      LDR      r1,[sp,#0x24]
        0x2000442a:    4308        .C      ORRS     r0,r0,r1
        0x2000442c:    7720         w      STRB     r0,[r4,#0x1c]
        0x2000442e:    7fa0        ..      LDRB     r0,[r4,#0x1e]
        0x20004430:    9a04        ..      LDR      r2,[sp,#0x10]
        0x20004432:    4310        .C      ORRS     r0,r0,r2
        0x20004434:    77a0        .w      STRB     r0,[r4,#0x1e]
        0x20004436:    4d7f        .M      LDR      r5,[pc,#508] ; [0x20004634] = 0x40103040
        0x20004438:    7868        hx      LDRB     r0,[r5,#1]
        0x2000443a:    9902        ..      LDR      r1,[sp,#8]
        0x2000443c:    4308        .C      ORRS     r0,r0,r1
        0x2000443e:    7068        hp      STRB     r0,[r5,#1]
        0x20004440:    78a8        .x      LDRB     r0,[r5,#2]
        0x20004442:    21fe        .!      MOVS     r1,#0xfe
        0x20004444:    9109        ..      STR      r1,[sp,#0x24]
        0x20004446:    4008        .@      ANDS     r0,r0,r1
        0x20004448:    70a8        .p      STRB     r0,[r5,#2]
        0x2000444a:    7f38        8.      LDRB     r0,[r7,#0x1c]
        0x2000444c:    4310        .C      ORRS     r0,r0,r2
        0x2000444e:    7738        8w      STRB     r0,[r7,#0x1c]
        0x20004450:    7f78        x.      LDRB     r0,[r7,#0x1d]
        0x20004452:    2120         !      MOVS     r1,#0x20
        0x20004454:    9102        ..      STR      r1,[sp,#8]
        0x20004456:    4308        .C      ORRS     r0,r0,r1
        0x20004458:    7778        xw      STRB     r0,[r7,#0x1d]
        0x2000445a:    7fb8        ..      LDRB     r0,[r7,#0x1e]
        0x2000445c:    9907        ..      LDR      r1,[sp,#0x1c]
        0x2000445e:    4308        .C      ORRS     r0,r0,r1
        0x20004460:    77b8        .w      STRB     r0,[r7,#0x1e]
        0x20004462:    7f38        8.      LDRB     r0,[r7,#0x1c]
        0x20004464:    218f        .!      MOVS     r1,#0x8f
        0x20004466:    4001        .@      ANDS     r1,r1,r0
        0x20004468:    7739        9w      STRB     r1,[r7,#0x1c]
        0x2000446a:    7fa0        ..      LDRB     r0,[r4,#0x1e]
        0x2000446c:    9903        ..      LDR      r1,[sp,#0xc]
        0x2000446e:    4308        .C      ORRS     r0,r0,r1
        0x20004470:    77a0        .w      STRB     r0,[r4,#0x1e]
        0x20004472:    79a8        .y      LDRB     r0,[r5,#6]
        0x20004474:    4308        .C      ORRS     r0,r0,r1
        0x20004476:    71a8        .q      STRB     r0,[r5,#6]
        0x20004478:    9806        ..      LDR      r0,[sp,#0x18]
        0x2000447a:    f7fdff33    ..3.    BL       delay_us ; 0x200022e4
        0x2000447e:    7fa0        ..      LDRB     r0,[r4,#0x1e]
        0x20004480:    21fd        .!      MOVS     r1,#0xfd
        0x20004482:    4008        .@      ANDS     r0,r0,r1
        0x20004484:    77a0        .w      STRB     r0,[r4,#0x1e]
        0x20004486:    79a8        .y      LDRB     r0,[r5,#6]
        0x20004488:    9103        ..      STR      r1,[sp,#0xc]
        0x2000448a:    4008        .@      ANDS     r0,r0,r1
        0x2000448c:    71a8        .q      STRB     r0,[r5,#6]
        0x2000448e:    7b60        `{      LDRB     r0,[r4,#0xd]
        0x20004490:    2103        .!      MOVS     r1,#3
        0x20004492:    9101        ..      STR      r1,[sp,#4]
        0x20004494:    4008        .@      ANDS     r0,r0,r1
        0x20004496:    300c        .0      ADDS     r0,r0,#0xc
        0x20004498:    7360        `s      STRB     r0,[r4,#0xd]
        0x2000449a:    7ba0        .{      LDRB     r0,[r4,#0xe]
        0x2000449c:    21c0        .!      MOVS     r1,#0xc0
        0x2000449e:    4001        .@      ANDS     r1,r1,r0
        0x200044a0:    1d88        ..      ADDS     r0,r1,#6
        0x200044a2:    73a0        .s      STRB     r0,[r4,#0xe]
        0x200044a4:    7ca0        .|      LDRB     r0,[r4,#0x12]
        0x200044a6:    4030        0@      ANDS     r0,r0,r6
        0x200044a8:    301e        .0      ADDS     r0,r0,#0x1e
        0x200044aa:    74a0        .t      STRB     r0,[r4,#0x12]
        0x200044ac:    7ce0        .|      LDRB     r0,[r4,#0x13]
        0x200044ae:    4030        0@      ANDS     r0,r0,r6
        0x200044b0:    300e        .0      ADDS     r0,r0,#0xe
        0x200044b2:    74e0        .t      STRB     r0,[r4,#0x13]
        0x200044b4:    7d20         }      LDRB     r0,[r4,#0x14]
        0x200044b6:    4030        0@      ANDS     r0,r0,r6
        0x200044b8:    300f        .0      ADDS     r0,r0,#0xf
        0x200044ba:    7520         u      STRB     r0,[r4,#0x14]
        0x200044bc:    7d60        `}      LDRB     r0,[r4,#0x15]
        0x200044be:    4030        0@      ANDS     r0,r0,r6
        0x200044c0:    300e        .0      ADDS     r0,r0,#0xe
        0x200044c2:    7560        `u      STRB     r0,[r4,#0x15]
        0x200044c4:    7da0        .}      LDRB     r0,[r4,#0x16]
        0x200044c6:    4030        0@      ANDS     r0,r0,r6
        0x200044c8:    300b        .0      ADDS     r0,r0,#0xb
        0x200044ca:    75a0        .u      STRB     r0,[r4,#0x16]
        0x200044cc:    7de0        .}      LDRB     r0,[r4,#0x17]
        0x200044ce:    9604        ..      STR      r6,[sp,#0x10]
        0x200044d0:    4030        0@      ANDS     r0,r0,r6
        0x200044d2:    300e        .0      ADDS     r0,r0,#0xe
        0x200044d4:    75e0        .u      STRB     r0,[r4,#0x17]
        0x200044d6:    7e20         ~      LDRB     r0,[r4,#0x18]
        0x200044d8:    2066        f       MOVS     r0,#0x66
        0x200044da:    7620         v      STRB     r0,[r4,#0x18]
        0x200044dc:    7e61        a~      LDRB     r1,[r4,#0x19]
        0x200044de:    7660        `v      STRB     r0,[r4,#0x19]
        0x200044e0:    7ea0        .~      LDRB     r0,[r4,#0x1a]
        0x200044e2:    2016        .       MOVS     r0,#0x16
        0x200044e4:    76a0        .v      STRB     r0,[r4,#0x1a]
        0x200044e6:    7ee1        .~      LDRB     r1,[r4,#0x1b]
        0x200044e8:    76e0        .v      STRB     r0,[r4,#0x1b]
        0x200044ea:    7828        (x      LDRB     r0,[r5,#0]
        0x200044ec:    21fc        .!      MOVS     r1,#0xfc
        0x200044ee:    4001        .@      ANDS     r1,r1,r0
        0x200044f0:    1c48        H.      ADDS     r0,r1,#1
        0x200044f2:    7028        (p      STRB     r0,[r5,#0]
        0x200044f4:    9d06        ..      LDR      r5,[sp,#0x18]
        0x200044f6:    4628        (F      MOV      r0,r5
        0x200044f8:    f7fdfef4    ....    BL       delay_us ; 0x200022e4
        0x200044fc:    9e0a        ..      LDR      r6,[sp,#0x28]
        0x200044fe:    7830        0x      LDRB     r0,[r6,#0]
        0x20004500:    f7fefc70    ..p.    BL       fmcw_afc_freq_set ; 0x20002de4
        0x20004504:    494c        LI      LDR      r1,[pc,#304] ; [0x20004638] = 0x20005d24
        0x20004506:    7008        .p      STRB     r0,[r1,#0]
        0x20004508:    7f20         .      LDRB     r0,[r4,#0x1c]
        0x2000450a:    9907        ..      LDR      r1,[sp,#0x1c]
        0x2000450c:    4308        .C      ORRS     r0,r0,r1
        0x2000450e:    7720         w      STRB     r0,[r4,#0x1c]
        0x20004510:    2032        2       MOVS     r0,#0x32
        0x20004512:    f7fdfee7    ....    BL       delay_us ; 0x200022e4
        0x20004516:    78b0        .x      LDRB     r0,[r6,#2]
        0x20004518:    f000fce2    ....    BL       rf_ldo_sdm_en_set ; 0x20004ee0
        0x2000451c:    4628        (F      MOV      r0,r5
        0x2000451e:    f7fdfee1    ....    BL       delay_us ; 0x200022e4
        0x20004522:    1cb5        ..      ADDS     r5,r6,#2
        0x20004524:    78b0        .x      LDRB     r0,[r6,#2]
        0x20004526:    2801        .(      CMP      r0,#1
        0x20004528:    d103        ..      BNE      0x20004532 ; radar_init + 510
        0x2000452a:    7cf8        .|      LDRB     r0,[r7,#0x13]
        0x2000452c:    9905        ..      LDR      r1,[sp,#0x14]
        0x2000452e:    4008        .@      ANDS     r0,r0,r1
        0x20004530:    74f8        .t      STRB     r0,[r7,#0x13]
        0x20004532:    7d38        8}      LDRB     r0,[r7,#0x14]
        0x20004534:    9908        ..      LDR      r1,[sp,#0x20]
        0x20004536:    4008        .@      ANDS     r0,r0,r1
        0x20004538:    7538        8u      STRB     r0,[r7,#0x14]
        0x2000453a:    7db8        .}      LDRB     r0,[r7,#0x16]
        0x2000453c:    9909        ..      LDR      r1,[sp,#0x24]
        0x2000453e:    4008        .@      ANDS     r0,r0,r1
        0x20004540:    75b8        .u      STRB     r0,[r7,#0x16]
        0x20004542:    4628        (F      MOV      r0,r5
        0x20004544:    f000fb88    ....    BL       radar_rx_pf_cfg ; 0x20004c58
        0x20004548:    7939        9y      LDRB     r1,[r7,#4]
        0x2000454a:    2017        .       MOVS     r0,#0x17
        0x2000454c:    4301        .C      ORRS     r1,r1,r0
        0x2000454e:    7139        9q      STRB     r1,[r7,#4]
        0x20004550:    7b39        9{      LDRB     r1,[r7,#0xc]
        0x20004552:    9a01        ..      LDR      r2,[sp,#4]
        0x20004554:    4311        .C      ORRS     r1,r1,r2
        0x20004556:    7339        9s      STRB     r1,[r7,#0xc]
        0x20004558:    7829        )x      LDRB     r1,[r5,#0]
        0x2000455a:    2901        .)      CMP      r1,#1
        0x2000455c:    d105        ..      BNE      0x2000456a ; radar_init + 566
        0x2000455e:    7839        9x      LDRB     r1,[r7,#0]
        0x20004560:    4301        .C      ORRS     r1,r1,r0
        0x20004562:    7039        9p      STRB     r1,[r7,#0]
        0x20004564:    7a38        8z      LDRB     r0,[r7,#8]
        0x20004566:    4310        .C      ORRS     r0,r0,r2
        0x20004568:    7238        8r      STRB     r0,[r7,#8]
        0x2000456a:    7d78        x}      LDRB     r0,[r7,#0x15]
        0x2000456c:    9902        ..      LDR      r1,[sp,#8]
        0x2000456e:    4308        .C      ORRS     r0,r0,r1
        0x20004570:    7578        xu      STRB     r0,[r7,#0x15]
        0x20004572:    7db8        .}      LDRB     r0,[r7,#0x16]
        0x20004574:    21f1        .!      MOVS     r1,#0xf1
        0x20004576:    4001        .@      ANDS     r1,r1,r0
        0x20004578:    310a        .1      ADDS     r1,r1,#0xa
        0x2000457a:    75b9        .u      STRB     r1,[r7,#0x16]
        0x2000457c:    980a        ..      LDR      r0,[sp,#0x28]
        0x2000457e:    7840        @x      LDRB     r0,[r0,#1]
        0x20004580:    0041        A.      LSLS     r1,r0,#1
        0x20004582:    4a2e        .J      LDR      r2,[pc,#184] ; [0x2000463c] = 0x200056ac
        0x20004584:    5c53        S\      LDRB     r3,[r2,r1]
        0x20004586:    251f        .%      MOVS     r5,#0x1f
        0x20004588:    402b        +@      ANDS     r3,r3,r5
        0x2000458a:    7dfe        .}      LDRB     r6,[r7,#0x17]
        0x2000458c:    9a04        ..      LDR      r2,[sp,#0x10]
        0x2000458e:    4016        .@      ANDS     r6,r6,r2
        0x20004590:    199b        ..      ADDS     r3,r3,r6
        0x20004592:    75fb        .u      STRB     r3,[r7,#0x17]
        0x20004594:    4b2a        *K      LDR      r3,[pc,#168] ; [0x20004640] = 0x200058e4
        0x20004596:    6018        .`      STR      r0,[r3,#0]
        0x20004598:    48fc        .H      LDR      r0,[pc,#1008] ; [0x2000498c] = 0x200056ac
        0x2000459a:    1840        @.      ADDS     r0,r0,r1
        0x2000459c:    7840        @x      LDRB     r0,[r0,#1]
        0x2000459e:    4028        (@      ANDS     r0,r0,r5
        0x200045a0:    7e39        9~      LDRB     r1,[r7,#0x18]
        0x200045a2:    4011        .@      ANDS     r1,r1,r2
        0x200045a4:    1840        @.      ADDS     r0,r0,r1
        0x200045a6:    7638        8v      STRB     r0,[r7,#0x18]
        0x200045a8:    2505        .%      MOVS     r5,#5
        0x200045aa:    4628        (F      MOV      r0,r5
        0x200045ac:    f7fdfe9a    ....    BL       delay_us ; 0x200022e4
        0x200045b0:    7c78        x|      LDRB     r0,[r7,#0x11]
        0x200045b2:    9908        ..      LDR      r1,[sp,#0x20]
        0x200045b4:    4008        .@      ANDS     r0,r0,r1
        0x200045b6:    7478        xt      STRB     r0,[r7,#0x11]
        0x200045b8:    7838        8x      LDRB     r0,[r7,#0]
        0x200045ba:    4008        .@      ANDS     r0,r0,r1
        0x200045bc:    7038        8p      STRB     r0,[r7,#0]
        0x200045be:    7a38        8z      LDRB     r0,[r7,#8]
        0x200045c0:    9a03        ..      LDR      r2,[sp,#0xc]
        0x200045c2:    4010        .@      ANDS     r0,r0,r2
        0x200045c4:    7238        8r      STRB     r0,[r7,#8]
        0x200045c6:    7cf8        .|      LDRB     r0,[r7,#0x13]
        0x200045c8:    4008        .@      ANDS     r0,r0,r1
        0x200045ca:    74f8        .t      STRB     r0,[r7,#0x13]
        0x200045cc:    7938        8y      LDRB     r0,[r7,#4]
        0x200045ce:    4008        .@      ANDS     r0,r0,r1
        0x200045d0:    7138        8q      STRB     r0,[r7,#4]
        0x200045d2:    7b38        8{      LDRB     r0,[r7,#0xc]
        0x200045d4:    4010        .@      ANDS     r0,r0,r2
        0x200045d6:    7338        8s      STRB     r0,[r7,#0xc]
        0x200045d8:    7d78        x}      LDRB     r0,[r7,#0x15]
        0x200045da:    21df        .!      MOVS     r1,#0xdf
        0x200045dc:    4001        .@      ANDS     r1,r1,r0
        0x200045de:    7579        yu      STRB     r1,[r7,#0x15]
        0x200045e0:    4628        (F      MOV      r0,r5
        0x200045e2:    f7fdfe7f    ....    BL       delay_us ; 0x200022e4
        0x200045e6:    7b38        8{      LDRB     r0,[r7,#0xc]
        0x200045e8:    21fb        .!      MOVS     r1,#0xfb
        0x200045ea:    4008        .@      ANDS     r0,r0,r1
        0x200045ec:    7338        8s      STRB     r0,[r7,#0xc]
        0x200045ee:    980a        ..      LDR      r0,[sp,#0x28]
        0x200045f0:    7880        .x      LDRB     r0,[r0,#2]
        0x200045f2:    2801        .(      CMP      r0,#1
        0x200045f4:    d102        ..      BNE      0x200045fc ; radar_init + 712
        0x200045f6:    7a3a        :z      LDRB     r2,[r7,#8]
        0x200045f8:    400a        .@      ANDS     r2,r2,r1
        0x200045fa:    723a        :r      STRB     r2,[r7,#8]
        0x200045fc:    7d79        y}      LDRB     r1,[r7,#0x15]
        0x200045fe:    22bf        ."      MOVS     r2,#0xbf
        0x20004600:    400a        .@      ANDS     r2,r2,r1
        0x20004602:    757a        zu      STRB     r2,[r7,#0x15]
        0x20004604:    4ade        .J      LDR      r2,[pc,#888] ; [0x20004980] = 0x40103040
        0x20004606:    7951        Qy      LDRB     r1,[r2,#5]
        0x20004608:    9b09        ..      LDR      r3,[sp,#0x24]
        0x2000460a:    4019        .@      ANDS     r1,r1,r3
        0x2000460c:    7151        Qq      STRB     r1,[r2,#5]
        0x2000460e:    7b21        !{      LDRB     r1,[r4,#0xc]
        0x20004610:    4019        .@      ANDS     r1,r1,r3
        0x20004612:    7321        !s      STRB     r1,[r4,#0xc]
        0x20004614:    7e79        y~      LDRB     r1,[r7,#0x19]
        0x20004616:    9a05        ..      LDR      r2,[sp,#0x14]
        0x20004618:    4011        .@      ANDS     r1,r1,r2
        0x2000461a:    7679        yv      STRB     r1,[r7,#0x19]
        0x2000461c:    49dd        .I      LDR      r1,[pc,#884] ; [0x20004994] = 0x20005cc4
        0x2000461e:    7008        .p      STRB     r0,[r1,#0]
        0x20004620:    b00b        ..      ADD      sp,sp,#0x2c
        0x20004622:    bdf0        ..      POP      {r4-r7,pc}
    $d.67
    __arm_cp.33_0
        0x20004624:    0027ac40    @.'.    DCD    2600000
    __arm_cp.33_1
        0x20004628:    40103450    P4.@    DCD    1074803792
    __arm_cp.33_2
        0x2000462c:    40103020     0.@    DCD    1074802720
    __arm_cp.33_3
        0x20004630:    40103000    .0.@    DCD    1074802688
    __arm_cp.33_4
        0x20004634:    40103040    @0.@    DCD    1074802752
    __arm_cp.33_5
        0x20004638:    20005d24    $].     DCD    536894756
    __arm_cp.33_6
        0x2000463c:    200056ac    .V.     DCD    536893100
    __arm_cp.33_7
        0x20004640:    200058e4    .X.     DCD    536893668
    $t.74
    radar_init_afc
        0x20004644:    b5f0        ..      PUSH     {r4-r7,lr}
        0x20004646:    b089        ..      SUB      sp,sp,#0x24
        0x20004648:    4604        .F      MOV      r4,r0
        0x2000464a:    f000ff2f    ../.    BL       $Ven$TT$L$$pmu_version_id_get ; 0x200054ac
        0x2000464e:    4606        .F      MOV      r6,r0
        0x20004650:    2001        .       MOVS     r0,#1
        0x20004652:    9008        ..      STR      r0,[sp,#0x20]
        0x20004654:    f000fd60    ..`.    BL       sys_clk_sdm_inv_set ; 0x20005118
        0x20004658:    f000ff2e    ....    BL       $Ven$TT$L$$pmu_rf_pwr_on ; 0x200054b8
        0x2000465c:    48c5        .H      LDR      r0,[pc,#788] ; [0x20004974] = 0x27ac40
        0x2000465e:    f000ff31    ..1.    BL       $Ven$TT$L$$pmu_clk_dcdc_set ; 0x200054c4
        0x20004662:    0930        0.      LSRS     r0,r6,#4
        0x20004664:    0131        1.      LSLS     r1,r6,#4
        0x20004666:    1808        ..      ADDS     r0,r1,r0
        0x20004668:    b2c5        ..      UXTB     r5,r0
        0x2000466a:    f7fcfd5b    ..[.    BL       critical_section_start ; 0x20001124
        0x2000466e:    48c2        .H      LDR      r0,[pc,#776] ; [0x20004978] = 0x40103450
        0x20004670:    2d03        .-      CMP      r5,#3
        0x20004672:    9406        ..      STR      r4,[sp,#0x18]
        0x20004674:    d804        ..      BHI      0x20004680 ; radar_init_afc + 60
        0x20004676:    7804        .x      LDRB     r4,[r0,#0]
        0x20004678:    2007        .       MOVS     r0,#7
        0x2000467a:    f000ff29    ..).    BL       $Ven$TT$L$$pmu_set_dig_vcore ; 0x200054d0
        0x2000467e:    e000        ..      B        0x20004682 ; radar_init_afc + 62
        0x20004680:    2400        .$      MOVS     r4,#0
        0x20004682:    9e08        ..      LDR      r6,[sp,#0x20]
        0x20004684:    4630        0F      MOV      r0,r6
        0x20004686:    f7fdfe2d    ..-.    BL       delay_us ; 0x200022e4
        0x2000468a:    4fbc        .O      LDR      r7,[pc,#752] ; [0x2000497c] = 0x40103020
        0x2000468c:    7838        8x      LDRB     r0,[r7,#0]
        0x2000468e:    4330        0C      ORRS     r0,r0,r6
        0x20004690:    7038        8p      STRB     r0,[r7,#0]
        0x20004692:    78b8        .x      LDRB     r0,[r7,#2]
        0x20004694:    4330        0C      ORRS     r0,r0,r6
        0x20004696:    70b8        .p      STRB     r0,[r7,#2]
        0x20004698:    7938        8y      LDRB     r0,[r7,#4]
        0x2000469a:    4330        0C      ORRS     r0,r0,r6
        0x2000469c:    7138        8q      STRB     r0,[r7,#4]
        0x2000469e:    2602        .&      MOVS     r6,#2
        0x200046a0:    4630        0F      MOV      r0,r6
        0x200046a2:    f7fdfe1f    ....    BL       delay_us ; 0x200022e4
        0x200046a6:    f000ff19    ....    BL       $Ven$TT$L$$pmu_mode_get ; 0x200054dc
        0x200046aa:    2800        .(      CMP      r0,#0
        0x200046ac:    4ab2        .J      LDR      r2,[pc,#712] ; [0x20004978] = 0x40103450
        0x200046ae:    d103        ..      BNE      0x200046b8 ; radar_init_afc + 116
        0x200046b0:    79d0        .y      LDRB     r0,[r2,#7]
        0x200046b2:    2120         !      MOVS     r1,#0x20
        0x200046b4:    4301        .C      ORRS     r1,r1,r0
        0x200046b6:    71d1        .q      STRB     r1,[r2,#7]
        0x200046b8:    2d03        .-      CMP      r5,#3
        0x200046ba:    d800        ..      BHI      0x200046be ; radar_init_afc + 122
        0x200046bc:    7014        .p      STRB     r4,[r2,#0]
        0x200046be:    f7fcfd43    ..C.    BL       critical_section_end ; 0x20001148
        0x200046c2:    7bb9        .{      LDRB     r1,[r7,#0xe]
        0x200046c4:    2080        .       MOVS     r0,#0x80
        0x200046c6:    4301        .C      ORRS     r1,r1,r0
        0x200046c8:    73b9        .s      STRB     r1,[r7,#0xe]
        0x200046ca:    7bfa        .{      LDRB     r2,[r7,#0xf]
        0x200046cc:    2110        .!      MOVS     r1,#0x10
        0x200046ce:    430a        .C      ORRS     r2,r2,r1
        0x200046d0:    73fa        .s      STRB     r2,[r7,#0xf]
        0x200046d2:    7c3a        :|      LDRB     r2,[r7,#0x10]
        0x200046d4:    2342        B#      MOVS     r3,#0x42
        0x200046d6:    4313        .C      ORRS     r3,r3,r2
        0x200046d8:    743b        ;t      STRB     r3,[r7,#0x10]
        0x200046da:    7fba        ..      LDRB     r2,[r7,#0x1e]
        0x200046dc:    4332        2C      ORRS     r2,r2,r6
        0x200046de:    77ba        .w      STRB     r2,[r7,#0x1e]
        0x200046e0:    4ba7        .K      LDR      r3,[pc,#668] ; [0x20004980] = 0x40103040
        0x200046e2:    799a        .y      LDRB     r2,[r3,#6]
        0x200046e4:    4332        2C      ORRS     r2,r2,r6
        0x200046e6:    719a        .q      STRB     r2,[r3,#6]
        0x200046e8:    7bba        .{      LDRB     r2,[r7,#0xe]
        0x200046ea:    2340        @#      MOVS     r3,#0x40
        0x200046ec:    9304        ..      STR      r3,[sp,#0x10]
        0x200046ee:    431a        .C      ORRS     r2,r2,r3
        0x200046f0:    73ba        .s      STRB     r2,[r7,#0xe]
        0x200046f2:    7bfa        .{      LDRB     r2,[r7,#0xf]
        0x200046f4:    2308        .#      MOVS     r3,#8
        0x200046f6:    431a        .C      ORRS     r2,r2,r3
        0x200046f8:    73fa        .s      STRB     r2,[r7,#0xf]
        0x200046fa:    7c3c        <|      LDRB     r4,[r7,#0x10]
        0x200046fc:    2221        !"      MOVS     r2,#0x21
        0x200046fe:    4314        .C      ORRS     r4,r4,r2
        0x20004700:    743c        <t      STRB     r4,[r7,#0x10]
        0x20004702:    7c7c        ||      LDRB     r4,[r7,#0x11]
        0x20004704:    431c        .C      ORRS     r4,r4,r3
        0x20004706:    747c        |t      STRB     r4,[r7,#0x11]
        0x20004708:    4c9e        .L      LDR      r4,[pc,#632] ; [0x20004984] = 0x40103000
        0x2000470a:    7fe3        ..      LDRB     r3,[r4,#0x1f]
        0x2000470c:    25e0        .%      MOVS     r5,#0xe0
        0x2000470e:    432b        +C      ORRS     r3,r3,r5
        0x20004710:    77e3        .w      STRB     r3,[r4,#0x1f]
        0x20004712:    793b        ;y      LDRB     r3,[r7,#4]
        0x20004714:    4333        3C      ORRS     r3,r3,r6
        0x20004716:    713b        ;q      STRB     r3,[r7,#4]
        0x20004718:    7afb        .z      LDRB     r3,[r7,#0xb]
        0x2000471a:    2644        D&      MOVS     r6,#0x44
        0x2000471c:    431e        .C      ORRS     r6,r6,r3
        0x2000471e:    72fe        .r      STRB     r6,[r7,#0xb]
        0x20004720:    7c7b        {|      LDRB     r3,[r7,#0x11]
        0x20004722:    430b        .C      ORRS     r3,r3,r1
        0x20004724:    747b        {t      STRB     r3,[r7,#0x11]
        0x20004726:    7f39        9.      LDRB     r1,[r7,#0x1c]
        0x20004728:    4311        .C      ORRS     r1,r1,r2
        0x2000472a:    7739        9w      STRB     r1,[r7,#0x1c]
        0x2000472c:    7fb9        ..      LDRB     r1,[r7,#0x1e]
        0x2000472e:    9a08        ..      LDR      r2,[sp,#0x20]
        0x20004730:    4311        .C      ORRS     r1,r1,r2
        0x20004732:    4613        .F      MOV      r3,r2
        0x20004734:    77b9        .w      STRB     r1,[r7,#0x1e]
        0x20004736:    4a92        .J      LDR      r2,[pc,#584] ; [0x20004980] = 0x40103040
        0x20004738:    7851        Qx      LDRB     r1,[r2,#1]
        0x2000473a:    4301        .C      ORRS     r1,r1,r0
        0x2000473c:    7051        Qp      STRB     r1,[r2,#1]
        0x2000473e:    7890        .x      LDRB     r0,[r2,#2]
        0x20004740:    21fe        .!      MOVS     r1,#0xfe
        0x20004742:    9107        ..      STR      r1,[sp,#0x1c]
        0x20004744:    4008        .@      ANDS     r0,r0,r1
        0x20004746:    7090        .p      STRB     r0,[r2,#2]
        0x20004748:    7f20         .      LDRB     r0,[r4,#0x1c]
        0x2000474a:    4318        .C      ORRS     r0,r0,r3
        0x2000474c:    7720         w      STRB     r0,[r4,#0x1c]
        0x2000474e:    7f60        `.      LDRB     r0,[r4,#0x1d]
        0x20004750:    2120         !      MOVS     r1,#0x20
        0x20004752:    4301        .C      ORRS     r1,r1,r0
        0x20004754:    7761        aw      STRB     r1,[r4,#0x1d]
        0x20004756:    7fa0        ..      LDRB     r0,[r4,#0x1e]
        0x20004758:    9e04        ..      LDR      r6,[sp,#0x10]
        0x2000475a:    4330        0C      ORRS     r0,r0,r6
        0x2000475c:    77a0        .w      STRB     r0,[r4,#0x1e]
        0x2000475e:    7f20         .      LDRB     r0,[r4,#0x1c]
        0x20004760:    218f        .!      MOVS     r1,#0x8f
        0x20004762:    9105        ..      STR      r1,[sp,#0x14]
        0x20004764:    4008        .@      ANDS     r0,r0,r1
        0x20004766:    7720         w      STRB     r0,[r4,#0x1c]
        0x20004768:    7b78        x{      LDRB     r0,[r7,#0xd]
        0x2000476a:    2103        .!      MOVS     r1,#3
        0x2000476c:    4001        .@      ANDS     r1,r1,r0
        0x2000476e:    310c        .1      ADDS     r1,r1,#0xc
        0x20004770:    7379        ys      STRB     r1,[r7,#0xd]
        0x20004772:    7bb8        .{      LDRB     r0,[r7,#0xe]
        0x20004774:    21c0        .!      MOVS     r1,#0xc0
        0x20004776:    4001        .@      ANDS     r1,r1,r0
        0x20004778:    1d88        ..      ADDS     r0,r1,#6
        0x2000477a:    73b8        .s      STRB     r0,[r7,#0xe]
        0x2000477c:    7cb8        .|      LDRB     r0,[r7,#0x12]
        0x2000477e:    9502        ..      STR      r5,[sp,#8]
        0x20004780:    4028        (@      ANDS     r0,r0,r5
        0x20004782:    301e        .0      ADDS     r0,r0,#0x1e
        0x20004784:    74b8        .t      STRB     r0,[r7,#0x12]
        0x20004786:    7cf8        .|      LDRB     r0,[r7,#0x13]
        0x20004788:    4028        (@      ANDS     r0,r0,r5
        0x2000478a:    300e        .0      ADDS     r0,r0,#0xe
        0x2000478c:    74f8        .t      STRB     r0,[r7,#0x13]
        0x2000478e:    7d38        8}      LDRB     r0,[r7,#0x14]
        0x20004790:    4028        (@      ANDS     r0,r0,r5
        0x20004792:    300f        .0      ADDS     r0,r0,#0xf
        0x20004794:    7538        8u      STRB     r0,[r7,#0x14]
        0x20004796:    7d78        x}      LDRB     r0,[r7,#0x15]
        0x20004798:    4028        (@      ANDS     r0,r0,r5
        0x2000479a:    300e        .0      ADDS     r0,r0,#0xe
        0x2000479c:    7578        xu      STRB     r0,[r7,#0x15]
        0x2000479e:    7db8        .}      LDRB     r0,[r7,#0x16]
        0x200047a0:    4028        (@      ANDS     r0,r0,r5
        0x200047a2:    300b        .0      ADDS     r0,r0,#0xb
        0x200047a4:    75b8        .u      STRB     r0,[r7,#0x16]
        0x200047a6:    7df8        .}      LDRB     r0,[r7,#0x17]
        0x200047a8:    4028        (@      ANDS     r0,r0,r5
        0x200047aa:    300e        .0      ADDS     r0,r0,#0xe
        0x200047ac:    75f8        .u      STRB     r0,[r7,#0x17]
        0x200047ae:    7e38        8~      LDRB     r0,[r7,#0x18]
        0x200047b0:    2066        f       MOVS     r0,#0x66
        0x200047b2:    7638        8v      STRB     r0,[r7,#0x18]
        0x200047b4:    7e79        y~      LDRB     r1,[r7,#0x19]
        0x200047b6:    7678        xv      STRB     r0,[r7,#0x19]
        0x200047b8:    7eb8        .~      LDRB     r0,[r7,#0x1a]
        0x200047ba:    2016        .       MOVS     r0,#0x16
        0x200047bc:    76b8        .v      STRB     r0,[r7,#0x1a]
        0x200047be:    7ef9        .~      LDRB     r1,[r7,#0x1b]
        0x200047c0:    76f8        .v      STRB     r0,[r7,#0x1b]
        0x200047c2:    7810        .x      LDRB     r0,[r2,#0]
        0x200047c4:    21fc        .!      MOVS     r1,#0xfc
        0x200047c6:    4001        .@      ANDS     r1,r1,r0
        0x200047c8:    1c48        H.      ADDS     r0,r1,#1
        0x200047ca:    7010        .p      STRB     r0,[r2,#0]
        0x200047cc:    2005        .       MOVS     r0,#5
        0x200047ce:    f7fdfd89    ....    BL       delay_us ; 0x200022e4
        0x200047d2:    9906        ..      LDR      r1,[sp,#0x18]
        0x200047d4:    7808        .x      LDRB     r0,[r1,#0]
        0x200047d6:    460c        .F      MOV      r4,r1
        0x200047d8:    f7fefb04    ....    BL       fmcw_afc_freq_set ; 0x20002de4
        0x200047dc:    496a        jI      LDR      r1,[pc,#424] ; [0x20004988] = 0x20005d24
        0x200047de:    7008        .p      STRB     r0,[r1,#0]
        0x200047e0:    7f38        8.      LDRB     r0,[r7,#0x1c]
        0x200047e2:    4330        0C      ORRS     r0,r0,r6
        0x200047e4:    7738        8w      STRB     r0,[r7,#0x1c]
        0x200047e6:    1ca0        ..      ADDS     r0,r4,#2
        0x200047e8:    9004        ..      STR      r0,[sp,#0x10]
        0x200047ea:    f000fa35    ..5.    BL       radar_rx_pf_cfg ; 0x20004c58
        0x200047ee:    4d65        eM      LDR      r5,[pc,#404] ; [0x20004984] = 0x40103000
        0x200047f0:    7da8        .}      LDRB     r0,[r5,#0x16]
        0x200047f2:    21f1        .!      MOVS     r1,#0xf1
        0x200047f4:    4001        .@      ANDS     r1,r1,r0
        0x200047f6:    310a        .1      ADDS     r1,r1,#0xa
        0x200047f8:    75a9        .u      STRB     r1,[r5,#0x16]
        0x200047fa:    7860        `x      LDRB     r0,[r4,#1]
        0x200047fc:    0044        D.      LSLS     r4,r0,#1
        0x200047fe:    4963        cI      LDR      r1,[pc,#396] ; [0x2000498c] = 0x200056ac
        0x20004800:    5d0b        .]      LDRB     r3,[r1,r4]
        0x20004802:    211f        .!      MOVS     r1,#0x1f
        0x20004804:    400b        .@      ANDS     r3,r3,r1
        0x20004806:    7dee        .}      LDRB     r6,[r5,#0x17]
        0x20004808:    9a02        ..      LDR      r2,[sp,#8]
        0x2000480a:    4016        .@      ANDS     r6,r6,r2
        0x2000480c:    199b        ..      ADDS     r3,r3,r6
        0x2000480e:    75eb        .u      STRB     r3,[r5,#0x17]
        0x20004810:    4b5f        _K      LDR      r3,[pc,#380] ; [0x20004990] = 0x200058e4
        0x20004812:    6018        .`      STR      r0,[r3,#0]
        0x20004814:    485d        ]H      LDR      r0,[pc,#372] ; [0x2000498c] = 0x200056ac
        0x20004816:    1900        ..      ADDS     r0,r0,r4
        0x20004818:    7840        @x      LDRB     r0,[r0,#1]
        0x2000481a:    9103        ..      STR      r1,[sp,#0xc]
        0x2000481c:    4008        .@      ANDS     r0,r0,r1
        0x2000481e:    7e29        )~      LDRB     r1,[r5,#0x18]
        0x20004820:    4011        .@      ANDS     r1,r1,r2
        0x20004822:    1840        @.      ADDS     r0,r0,r1
        0x20004824:    7628        (v      STRB     r0,[r5,#0x18]
        0x20004826:    9808        ..      LDR      r0,[sp,#0x20]
        0x20004828:    f7fdfd5c    ..\.    BL       delay_us ; 0x200022e4
        0x2000482c:    7bb9        .{      LDRB     r1,[r7,#0xe]
        0x2000482e:    207f        .       MOVS     r0,#0x7f
        0x20004830:    4001        .@      ANDS     r1,r1,r0
        0x20004832:    73b9        .s      STRB     r1,[r7,#0xe]
        0x20004834:    7bfa        .{      LDRB     r2,[r7,#0xf]
        0x20004836:    21ef        .!      MOVS     r1,#0xef
        0x20004838:    400a        .@      ANDS     r2,r2,r1
        0x2000483a:    73fa        .s      STRB     r2,[r7,#0xf]
        0x2000483c:    7c3a        :|      LDRB     r2,[r7,#0x10]
        0x2000483e:    23bd        .#      MOVS     r3,#0xbd
        0x20004840:    4013        .@      ANDS     r3,r3,r2
        0x20004842:    743b        ;t      STRB     r3,[r7,#0x10]
        0x20004844:    7fba        ..      LDRB     r2,[r7,#0x1e]
        0x20004846:    26fd        .&      MOVS     r6,#0xfd
        0x20004848:    4032        2@      ANDS     r2,r2,r6
        0x2000484a:    77ba        .w      STRB     r2,[r7,#0x1e]
        0x2000484c:    4b4c        LK      LDR      r3,[pc,#304] ; [0x20004980] = 0x40103040
        0x2000484e:    799a        .y      LDRB     r2,[r3,#6]
        0x20004850:    4032        2@      ANDS     r2,r2,r6
        0x20004852:    719a        .q      STRB     r2,[r3,#6]
        0x20004854:    9a06        ..      LDR      r2,[sp,#0x18]
        0x20004856:    7893        .x      LDRB     r3,[r2,#2]
        0x20004858:    2b01        .+      CMP      r3,#1
        0x2000485a:    d102        ..      BNE      0x20004862 ; radar_init_afc + 542
        0x2000485c:    7cea        .|      LDRB     r2,[r5,#0x13]
        0x2000485e:    4002        .@      ANDS     r2,r2,r0
        0x20004860:    74ea        .t      STRB     r2,[r5,#0x13]
        0x20004862:    7d2a        *}      LDRB     r2,[r5,#0x14]
        0x20004864:    400a        .@      ANDS     r2,r2,r1
        0x20004866:    752a        *u      STRB     r2,[r5,#0x14]
        0x20004868:    7daa        .}      LDRB     r2,[r5,#0x16]
        0x2000486a:    9c07        ..      LDR      r4,[sp,#0x1c]
        0x2000486c:    4022        "@      ANDS     r2,r2,r4
        0x2000486e:    462c        ,F      MOV      r4,r5
        0x20004870:    75aa        .u      STRB     r2,[r5,#0x16]
        0x20004872:    7c6a        j|      LDRB     r2,[r5,#0x11]
        0x20004874:    400a        .@      ANDS     r2,r2,r1
        0x20004876:    746a        jt      STRB     r2,[r5,#0x11]
        0x20004878:    782a        *x      LDRB     r2,[r5,#0]
        0x2000487a:    400a        .@      ANDS     r2,r2,r1
        0x2000487c:    702a        *p      STRB     r2,[r5,#0]
        0x2000487e:    7a2a        *z      LDRB     r2,[r5,#8]
        0x20004880:    4032        2@      ANDS     r2,r2,r6
        0x20004882:    722a        *r      STRB     r2,[r5,#8]
        0x20004884:    7cea        .|      LDRB     r2,[r5,#0x13]
        0x20004886:    400a        .@      ANDS     r2,r2,r1
        0x20004888:    74ea        .t      STRB     r2,[r5,#0x13]
        0x2000488a:    792a        *y      LDRB     r2,[r5,#4]
        0x2000488c:    400a        .@      ANDS     r2,r2,r1
        0x2000488e:    712a        *q      STRB     r2,[r5,#4]
        0x20004890:    7b2a        *{      LDRB     r2,[r5,#0xc]
        0x20004892:    4032        2@      ANDS     r2,r2,r6
        0x20004894:    732a        *s      STRB     r2,[r5,#0xc]
        0x20004896:    7d6d        m}      LDRB     r5,[r5,#0x15]
        0x20004898:    22df        ."      MOVS     r2,#0xdf
        0x2000489a:    9206        ..      STR      r2,[sp,#0x18]
        0x2000489c:    4015        .@      ANDS     r5,r5,r2
        0x2000489e:    7565        eu      STRB     r5,[r4,#0x15]
        0x200048a0:    9608        ..      STR      r6,[sp,#0x20]
        0x200048a2:    7b26        &{      LDRB     r6,[r4,#0xc]
        0x200048a4:    25fb        .%      MOVS     r5,#0xfb
        0x200048a6:    402e        .@      ANDS     r6,r6,r5
        0x200048a8:    7326        &s      STRB     r6,[r4,#0xc]
        0x200048aa:    2b01        .+      CMP      r3,#1
        0x200048ac:    d102        ..      BNE      0x200048b4 ; radar_init_afc + 624
        0x200048ae:    7a23        #z      LDRB     r3,[r4,#8]
        0x200048b0:    402b        +@      ANDS     r3,r3,r5
        0x200048b2:    7223        #r      STRB     r3,[r4,#8]
        0x200048b4:    7d63        c}      LDRB     r3,[r4,#0x15]
        0x200048b6:    22bf        ."      MOVS     r2,#0xbf
        0x200048b8:    9201        ..      STR      r2,[sp,#4]
        0x200048ba:    4013        .@      ANDS     r3,r3,r2
        0x200048bc:    7563        cu      STRB     r3,[r4,#0x15]
        0x200048be:    4a30        0J      LDR      r2,[pc,#192] ; [0x20004980] = 0x40103040
        0x200048c0:    7953        Sy      LDRB     r3,[r2,#5]
        0x200048c2:    4626        &F      MOV      r6,r4
        0x200048c4:    9c07        ..      LDR      r4,[sp,#0x1c]
        0x200048c6:    4023        #@      ANDS     r3,r3,r4
        0x200048c8:    7153        Sq      STRB     r3,[r2,#5]
        0x200048ca:    7b3b        ;{      LDRB     r3,[r7,#0xc]
        0x200048cc:    4023        #@      ANDS     r3,r3,r4
        0x200048ce:    733b        ;s      STRB     r3,[r7,#0xc]
        0x200048d0:    7e73        s~      LDRB     r3,[r6,#0x19]
        0x200048d2:    4003        .@      ANDS     r3,r3,r0
        0x200048d4:    7673        sv      STRB     r3,[r6,#0x19]
        0x200048d6:    7afb        .z      LDRB     r3,[r7,#0xb]
        0x200048d8:    25bb        .%      MOVS     r5,#0xbb
        0x200048da:    401d        .@      ANDS     r5,r5,r3
        0x200048dc:    72fd        .r      STRB     r5,[r7,#0xb]
        0x200048de:    7c7b        {|      LDRB     r3,[r7,#0x11]
        0x200048e0:    400b        .@      ANDS     r3,r3,r1
        0x200048e2:    747b        {t      STRB     r3,[r7,#0x11]
        0x200048e4:    7f39        9.      LDRB     r1,[r7,#0x1c]
        0x200048e6:    23de        .#      MOVS     r3,#0xde
        0x200048e8:    9302        ..      STR      r3,[sp,#8]
        0x200048ea:    4019        .@      ANDS     r1,r1,r3
        0x200048ec:    7739        9w      STRB     r1,[r7,#0x1c]
        0x200048ee:    7fb9        ..      LDRB     r1,[r7,#0x1e]
        0x200048f0:    4021        !@      ANDS     r1,r1,r4
        0x200048f2:    77b9        .w      STRB     r1,[r7,#0x1e]
        0x200048f4:    7851        Qx      LDRB     r1,[r2,#1]
        0x200048f6:    4001        .@      ANDS     r1,r1,r0
        0x200048f8:    7051        Qp      STRB     r1,[r2,#1]
        0x200048fa:    7890        .x      LDRB     r0,[r2,#2]
        0x200048fc:    4020         @      ANDS     r0,r0,r4
        0x200048fe:    7090        .p      STRB     r0,[r2,#2]
        0x20004900:    7f30        0.      LDRB     r0,[r6,#0x1c]
        0x20004902:    4020         @      ANDS     r0,r0,r4
        0x20004904:    7730        0w      STRB     r0,[r6,#0x1c]
        0x20004906:    7f70        p.      LDRB     r0,[r6,#0x1d]
        0x20004908:    9906        ..      LDR      r1,[sp,#0x18]
        0x2000490a:    4008        .@      ANDS     r0,r0,r1
        0x2000490c:    7770        pw      STRB     r0,[r6,#0x1d]
        0x2000490e:    7fb0        ..      LDRB     r0,[r6,#0x1e]
        0x20004910:    9d01        ..      LDR      r5,[sp,#4]
        0x20004912:    4028        (@      ANDS     r0,r0,r5
        0x20004914:    77b0        .w      STRB     r0,[r6,#0x1e]
        0x20004916:    7f30        0.      LDRB     r0,[r6,#0x1c]
        0x20004918:    9905        ..      LDR      r1,[sp,#0x14]
        0x2000491a:    4008        .@      ANDS     r0,r0,r1
        0x2000491c:    3020         0      ADDS     r0,r0,#0x20
        0x2000491e:    7730        0w      STRB     r0,[r6,#0x1c]
        0x20004920:    7f38        8.      LDRB     r0,[r7,#0x1c]
        0x20004922:    4028        (@      ANDS     r0,r0,r5
        0x20004924:    7738        8w      STRB     r0,[r7,#0x1c]
        0x20004926:    f000fdbb    ....    BL       $Ven$TT$L$$pmu_rf_pwr_off ; 0x200054a0
        0x2000492a:    7bb8        .{      LDRB     r0,[r7,#0xe]
        0x2000492c:    4028        (@      ANDS     r0,r0,r5
        0x2000492e:    73b8        .s      STRB     r0,[r7,#0xe]
        0x20004930:    7bf8        .{      LDRB     r0,[r7,#0xf]
        0x20004932:    21f7        .!      MOVS     r1,#0xf7
        0x20004934:    4008        .@      ANDS     r0,r0,r1
        0x20004936:    73f8        .s      STRB     r0,[r7,#0xf]
        0x20004938:    7c38        8|      LDRB     r0,[r7,#0x10]
        0x2000493a:    9a02        ..      LDR      r2,[sp,#8]
        0x2000493c:    4010        .@      ANDS     r0,r0,r2
        0x2000493e:    7438        8t      STRB     r0,[r7,#0x10]
        0x20004940:    7c78        x|      LDRB     r0,[r7,#0x11]
        0x20004942:    4008        .@      ANDS     r0,r0,r1
        0x20004944:    7478        xt      STRB     r0,[r7,#0x11]
        0x20004946:    7ff0        ..      LDRB     r0,[r6,#0x1f]
        0x20004948:    9903        ..      LDR      r1,[sp,#0xc]
        0x2000494a:    4008        .@      ANDS     r0,r0,r1
        0x2000494c:    77f0        .w      STRB     r0,[r6,#0x1f]
        0x2000494e:    7938        8y      LDRB     r0,[r7,#4]
        0x20004950:    9908        ..      LDR      r1,[sp,#0x20]
        0x20004952:    4008        .@      ANDS     r0,r0,r1
        0x20004954:    7138        8q      STRB     r0,[r7,#4]
        0x20004956:    7838        8x      LDRB     r0,[r7,#0]
        0x20004958:    4020         @      ANDS     r0,r0,r4
        0x2000495a:    7038        8p      STRB     r0,[r7,#0]
        0x2000495c:    78b8        .x      LDRB     r0,[r7,#2]
        0x2000495e:    4020         @      ANDS     r0,r0,r4
        0x20004960:    70b8        .p      STRB     r0,[r7,#2]
        0x20004962:    7938        8y      LDRB     r0,[r7,#4]
        0x20004964:    4020         @      ANDS     r0,r0,r4
        0x20004966:    7138        8q      STRB     r0,[r7,#4]
        0x20004968:    9804        ..      LDR      r0,[sp,#0x10]
        0x2000496a:    7800        .x      LDRB     r0,[r0,#0]
        0x2000496c:    49aa        .I      LDR      r1,[pc,#680] ; [0x20004c18] = 0x20005cc4
        0x2000496e:    7008        .p      STRB     r0,[r1,#0]
        0x20004970:    b009        ..      ADD      sp,sp,#0x24
        0x20004972:    bdf0        ..      POP      {r4-r7,pc}
    $d.75
    __arm_cp.37_0
        0x20004974:    0027ac40    @.'.    DCD    2600000
    __arm_cp.37_1
        0x20004978:    40103450    P4.@    DCD    1074803792
    __arm_cp.37_2
        0x2000497c:    40103020     0.@    DCD    1074802720
    __arm_cp.37_3
        0x20004980:    40103040    @0.@    DCD    1074802752
    __arm_cp.37_4
        0x20004984:    40103000    .0.@    DCD    1074802688
    __arm_cp.37_5
        0x20004988:    20005d24    $].     DCD    536894756
    __arm_cp.37_6
        0x2000498c:    200056ac    .V.     DCD    536893100
    __arm_cp.37_7
        0x20004990:    200058e4    .X.     DCD    536893668
    __arm_cp.37_8
        0x20004994:    20005cc4    .\.     DCD    536894660
    $t.16
    radar_irq_enable
        0x20004998:    4a29        )J      LDR      r2,[pc,#164] ; [0x20004a40] = 0x40010034
        0x2000499a:    2800        .(      CMP      r0,#0
        0x2000499c:    d002        ..      BEQ      0x200049a4 ; radar_irq_enable + 12
        0x2000499e:    6810        .h      LDR      r0,[r2,#0]
        0x200049a0:    4308        .C      ORRS     r0,r0,r1
        0x200049a2:    e001        ..      B        0x200049a8 ; radar_irq_enable + 16
        0x200049a4:    6810        .h      LDR      r0,[r2,#0]
        0x200049a6:    4388        .C      BICS     r0,r0,r1
        0x200049a8:    6010        .`      STR      r0,[r2,#0]
        0x200049aa:    4770        pG      BX       lr
    radar_isr
        0x200049ac:    b5f0        ..      PUSH     {r4-r7,lr}
        0x200049ae:    b081        ..      SUB      sp,sp,#4
        0x200049b0:    4821        !H      LDR      r0,[pc,#132] ; [0x20004a38] = 0x20005c64
        0x200049b2:    7805        .x      LDRB     r5,[r0,#0]
        0x200049b4:    4821        !H      LDR      r0,[pc,#132] ; [0x20004a3c] = 0x20005c5c
        0x200049b6:    7806        .x      LDRB     r6,[r0,#0]
        0x200049b8:    4f21        !O      LDR      r7,[pc,#132] ; [0x20004a40] = 0x40010034
        0x200049ba:    687c        |h      LDR      r4,[r7,#4]
        0x200049bc:    0620         .      LSLS     r0,r4,#24
        0x200049be:    d41b        ..      BMI      0x200049f8 ; radar_isr + 76
        0x200049c0:    0660        `.      LSLS     r0,r4,#25
        0x200049c2:    d52d        -.      BPL      0x20004a20 ; radar_isr + 116
        0x200049c4:    481f        .H      LDR      r0,[pc,#124] ; [0x20004a44] = 0x20005c65
        0x200049c6:    7800        .x      LDRB     r0,[r0,#0]
        0x200049c8:    2800        .(      CMP      r0,#0
        0x200049ca:    d00f        ..      BEQ      0x200049ec ; radar_isr + 64
        0x200049cc:    4630        0F      MOV      r0,r6
        0x200049ce:    f000fbbd    ....    BL       timer_start ; 0x2000514c
        0x200049d2:    4628        (F      MOV      r0,r5
        0x200049d4:    f000fbba    ....    BL       timer_start ; 0x2000514c
        0x200049d8:    481c        .H      LDR      r0,[pc,#112] ; [0x20004a4c] = 0x20005c58
        0x200049da:    6801        .h      LDR      r1,[r0,#0]
        0x200049dc:    4630        0F      MOV      r0,r6
        0x200049de:    f000fbc9    ....    BL       timer_value_set ; 0x20005174
        0x200049e2:    481b        .H      LDR      r0,[pc,#108] ; [0x20004a50] = 0x20005c60
        0x200049e4:    6801        .h      LDR      r1,[r0,#0]
        0x200049e6:    4628        (F      MOV      r0,r5
        0x200049e8:    f000fbc4    ....    BL       timer_value_set ; 0x20005174
        0x200049ec:    2001        .       MOVS     r0,#1
        0x200049ee:    0380        ..      LSLS     r0,r0,#14
        0x200049f0:    6839        9h      LDR      r1,[r7,#0]
        0x200049f2:    4301        .C      ORRS     r1,r1,r0
        0x200049f4:    6039        9`      STR      r1,[r7,#0]
        0x200049f6:    e013        ..      B        0x20004a20 ; radar_isr + 116
        0x200049f8:    4812        .H      LDR      r0,[pc,#72] ; [0x20004a44] = 0x20005c65
        0x200049fa:    7800        .x      LDRB     r0,[r0,#0]
        0x200049fc:    2800        .(      CMP      r0,#0
        0x200049fe:    d005        ..      BEQ      0x20004a0c ; radar_isr + 96
        0x20004a00:    4630        0F      MOV      r0,r6
        0x20004a02:    f000fbad    ....    BL       timer_stop ; 0x20005160
        0x20004a06:    4628        (F      MOV      r0,r5
        0x20004a08:    f000fbaa    ....    BL       timer_stop ; 0x20005160
        0x20004a0c:    2001        .       MOVS     r0,#1
        0x20004a0e:    03c0        ..      LSLS     r0,r0,#15
        0x20004a10:    6839        9h      LDR      r1,[r7,#0]
        0x20004a12:    4301        .C      ORRS     r1,r1,r0
        0x20004a14:    6039        9`      STR      r1,[r7,#0]
        0x20004a16:    480c        .H      LDR      r0,[pc,#48] ; [0x20004a48] = 0x20005cc0
        0x20004a18:    6800        .h      LDR      r0,[r0,#0]
        0x20004a1a:    2800        .(      CMP      r0,#0
        0x20004a1c:    d000        ..      BEQ      0x20004a20 ; radar_isr + 116
        0x20004a1e:    4780        .G      BLX      r0
        0x20004a20:    0720         .      LSLS     r0,r4,#28
        0x20004a22:    d003        ..      BEQ      0x20004a2c ; radar_isr + 128
        0x20004a24:    4620         F      MOV      r0,r4
        0x20004a26:    f7fef921    ..!.    BL       fft_isr ; 0x20002c6c
        0x20004a2a:    e003        ..      B        0x20004a34 ; radar_isr + 136
        0x20004a2c:    06a0        ..      LSLS     r0,r4,#26
        0x20004a2e:    d501        ..      BPL      0x20004a34 ; radar_isr + 136
        0x20004a30:    f7fdf92c    ..,.    BL       cfar_isr ; 0x20001c8c
        0x20004a34:    b001        ..      ADD      sp,sp,#4
        0x20004a36:    bdf0        ..      POP      {r4-r7,pc}
    $d.19
    __arm_cp.9_0
        0x20004a38:    20005c64    d\.     DCD    536894564
    __arm_cp.9_1
        0x20004a3c:    20005c5c    \\.     DCD    536894556
    __arm_cp.9_2
        0x20004a40:    40010034    4..@    DCD    1073807412
    __arm_cp.9_3
        0x20004a44:    20005c65    e\.     DCD    536894565
    __arm_cp.9_4
        0x20004a48:    20005cc0    .\.     DCD    536894656
    __arm_cp.9_5
        0x20004a4c:    20005c58    X\.     DCD    536894552
    __arm_cp.9_6
        0x20004a50:    20005c60    `\.     DCD    536894560
    $t.50
    radar_rf_pwr_off
        0x20004a54:    b580        ..      PUSH     {r7,lr}
        0x20004a56:    4870        pH      LDR      r0,[pc,#448] ; [0x20004c18] = 0x20005cc4
        0x20004a58:    7800        .x      LDRB     r0,[r0,#0]
        0x20004a5a:    f7fffadd    ....    BL       radar_deinit ; 0x20004018
        0x20004a5e:    bd80        ..      POP      {r7,pc}
    radar_rf_pwr_on
        0x20004a60:    b5f0        ..      PUSH     {r4-r7,lr}
        0x20004a62:    b085        ..      SUB      sp,sp,#0x14
        0x20004a64:    486c        lH      LDR      r0,[pc,#432] ; [0x20004c18] = 0x20005cc4
        0x20004a66:    7800        .x      LDRB     r0,[r0,#0]
        0x20004a68:    9004        ..      STR      r0,[sp,#0x10]
        0x20004a6a:    f000fd1f    ....    BL       $Ven$TT$L$$pmu_version_id_get ; 0x200054ac
        0x20004a6e:    0901        ..      LSRS     r1,r0,#4
        0x20004a70:    0100        ..      LSLS     r0,r0,#4
        0x20004a72:    1840        @.      ADDS     r0,r0,r1
        0x20004a74:    b2c4        ..      UXTB     r4,r0
        0x20004a76:    f7fcfb55    ..U.    BL       critical_section_start ; 0x20001124
        0x20004a7a:    f000fd1d    ....    BL       $Ven$TT$L$$pmu_rf_pwr_on ; 0x200054b8
        0x20004a7e:    4867        gH      LDR      r0,[pc,#412] ; [0x20004c1c] = 0x40103450
        0x20004a80:    2c03        .,      CMP      r4,#3
        0x20004a82:    d805        ..      BHI      0x20004a90 ; radar_rf_pwr_on + 48
        0x20004a84:    7800        .x      LDRB     r0,[r0,#0]
        0x20004a86:    9003        ..      STR      r0,[sp,#0xc]
        0x20004a88:    2007        .       MOVS     r0,#7
        0x20004a8a:    f000fd21    ..!.    BL       $Ven$TT$L$$pmu_set_dig_vcore ; 0x200054d0
        0x20004a8e:    e001        ..      B        0x20004a94 ; radar_rf_pwr_on + 52
        0x20004a90:    2000        .       MOVS     r0,#0
        0x20004a92:    9003        ..      STR      r0,[sp,#0xc]
        0x20004a94:    2501        .%      MOVS     r5,#1
        0x20004a96:    4628        (F      MOV      r0,r5
        0x20004a98:    f7fdfc24    ..$.    BL       delay_us ; 0x200022e4
        0x20004a9c:    4f60        `O      LDR      r7,[pc,#384] ; [0x20004c20] = 0x40103020
        0x20004a9e:    7838        8x      LDRB     r0,[r7,#0]
        0x20004aa0:    4328        (C      ORRS     r0,r0,r5
        0x20004aa2:    7038        8p      STRB     r0,[r7,#0]
        0x20004aa4:    78b8        .x      LDRB     r0,[r7,#2]
        0x20004aa6:    4328        (C      ORRS     r0,r0,r5
        0x20004aa8:    70b8        .p      STRB     r0,[r7,#2]
        0x20004aaa:    7938        8y      LDRB     r0,[r7,#4]
        0x20004aac:    4328        (C      ORRS     r0,r0,r5
        0x20004aae:    7138        8q      STRB     r0,[r7,#4]
        0x20004ab0:    2602        .&      MOVS     r6,#2
        0x20004ab2:    4630        0F      MOV      r0,r6
        0x20004ab4:    f7fdfc16    ....    BL       delay_us ; 0x200022e4
        0x20004ab8:    2c03        .,      CMP      r4,#3
        0x20004aba:    d802        ..      BHI      0x20004ac2 ; radar_rf_pwr_on + 98
        0x20004abc:    4857        WH      LDR      r0,[pc,#348] ; [0x20004c1c] = 0x40103450
        0x20004abe:    9903        ..      LDR      r1,[sp,#0xc]
        0x20004ac0:    7001        .p      STRB     r1,[r0,#0]
        0x20004ac2:    f7fcfb41    ..A.    BL       critical_section_end ; 0x20001148
        0x20004ac6:    7bb8        .{      LDRB     r0,[r7,#0xe]
        0x20004ac8:    2180        .!      MOVS     r1,#0x80
        0x20004aca:    9103        ..      STR      r1,[sp,#0xc]
        0x20004acc:    4308        .C      ORRS     r0,r0,r1
        0x20004ace:    73b8        .s      STRB     r0,[r7,#0xe]
        0x20004ad0:    7bf8        .{      LDRB     r0,[r7,#0xf]
        0x20004ad2:    2110        .!      MOVS     r1,#0x10
        0x20004ad4:    9101        ..      STR      r1,[sp,#4]
        0x20004ad6:    4308        .C      ORRS     r0,r0,r1
        0x20004ad8:    73f8        .s      STRB     r0,[r7,#0xf]
        0x20004ada:    7c38        8|      LDRB     r0,[r7,#0x10]
        0x20004adc:    2342        B#      MOVS     r3,#0x42
        0x20004ade:    4303        .C      ORRS     r3,r3,r0
        0x20004ae0:    743b        ;t      STRB     r3,[r7,#0x10]
        0x20004ae2:    7fb8        ..      LDRB     r0,[r7,#0x1e]
        0x20004ae4:    4330        0C      ORRS     r0,r0,r6
        0x20004ae6:    77b8        .w      STRB     r0,[r7,#0x1e]
        0x20004ae8:    494e        NI      LDR      r1,[pc,#312] ; [0x20004c24] = 0x40103041
        0x20004aea:    7948        Hy      LDRB     r0,[r1,#5]
        0x20004aec:    4330        0C      ORRS     r0,r0,r6
        0x20004aee:    7148        Hq      STRB     r0,[r1,#5]
        0x20004af0:    7bbb        .{      LDRB     r3,[r7,#0xe]
        0x20004af2:    2040        @       MOVS     r0,#0x40
        0x20004af4:    9002        ..      STR      r0,[sp,#8]
        0x20004af6:    4303        .C      ORRS     r3,r3,r0
        0x20004af8:    73bb        .s      STRB     r3,[r7,#0xe]
        0x20004afa:    7bfb        .{      LDRB     r3,[r7,#0xf]
        0x20004afc:    2408        .$      MOVS     r4,#8
        0x20004afe:    4323        #C      ORRS     r3,r3,r4
        0x20004b00:    73fb        .s      STRB     r3,[r7,#0xf]
        0x20004b02:    7c38        8|      LDRB     r0,[r7,#0x10]
        0x20004b04:    2321        !#      MOVS     r3,#0x21
        0x20004b06:    4318        .C      ORRS     r0,r0,r3
        0x20004b08:    7438        8t      STRB     r0,[r7,#0x10]
        0x20004b0a:    7c78        x|      LDRB     r0,[r7,#0x11]
        0x20004b0c:    4320         C      ORRS     r0,r0,r4
        0x20004b0e:    7478        xt      STRB     r0,[r7,#0x11]
        0x20004b10:    4c50        PL      LDR      r4,[pc,#320] ; [0x20004c54] = 0x40103000
        0x20004b12:    7fe0        ..      LDRB     r0,[r4,#0x1f]
        0x20004b14:    22e0        ."      MOVS     r2,#0xe0
        0x20004b16:    4302        .C      ORRS     r2,r2,r0
        0x20004b18:    77e2        .w      STRB     r2,[r4,#0x1f]
        0x20004b1a:    7938        8y      LDRB     r0,[r7,#4]
        0x20004b1c:    4330        0C      ORRS     r0,r0,r6
        0x20004b1e:    7138        8q      STRB     r0,[r7,#4]
        0x20004b20:    7af8        .z      LDRB     r0,[r7,#0xb]
        0x20004b22:    2244        D"      MOVS     r2,#0x44
        0x20004b24:    4302        .C      ORRS     r2,r2,r0
        0x20004b26:    72fa        .r      STRB     r2,[r7,#0xb]
        0x20004b28:    7c78        x|      LDRB     r0,[r7,#0x11]
        0x20004b2a:    9a01        ..      LDR      r2,[sp,#4]
        0x20004b2c:    4310        .C      ORRS     r0,r0,r2
        0x20004b2e:    7478        xt      STRB     r0,[r7,#0x11]
        0x20004b30:    7f38        8.      LDRB     r0,[r7,#0x1c]
        0x20004b32:    4318        .C      ORRS     r0,r0,r3
        0x20004b34:    7738        8w      STRB     r0,[r7,#0x1c]
        0x20004b36:    7fb8        ..      LDRB     r0,[r7,#0x1e]
        0x20004b38:    4328        (C      ORRS     r0,r0,r5
        0x20004b3a:    77b8        .w      STRB     r0,[r7,#0x1e]
        0x20004b3c:    7808        .x      LDRB     r0,[r1,#0]
        0x20004b3e:    9a03        ..      LDR      r2,[sp,#0xc]
        0x20004b40:    4310        .C      ORRS     r0,r0,r2
        0x20004b42:    7008        .p      STRB     r0,[r1,#0]
        0x20004b44:    7848        Hx      LDRB     r0,[r1,#1]
        0x20004b46:    22fe        ."      MOVS     r2,#0xfe
        0x20004b48:    9203        ..      STR      r2,[sp,#0xc]
        0x20004b4a:    4010        .@      ANDS     r0,r0,r2
        0x20004b4c:    7048        Hp      STRB     r0,[r1,#1]
        0x20004b4e:    7f20         .      LDRB     r0,[r4,#0x1c]
        0x20004b50:    4328        (C      ORRS     r0,r0,r5
        0x20004b52:    7720         w      STRB     r0,[r4,#0x1c]
        0x20004b54:    7f60        `.      LDRB     r0,[r4,#0x1d]
        0x20004b56:    2520         %      MOVS     r5,#0x20
        0x20004b58:    4328        (C      ORRS     r0,r0,r5
        0x20004b5a:    7760        `w      STRB     r0,[r4,#0x1d]
        0x20004b5c:    7fa0        ..      LDRB     r0,[r4,#0x1e]
        0x20004b5e:    9902        ..      LDR      r1,[sp,#8]
        0x20004b60:    4308        .C      ORRS     r0,r0,r1
        0x20004b62:    77a0        .w      STRB     r0,[r4,#0x1e]
        0x20004b64:    7f20         .      LDRB     r0,[r4,#0x1c]
        0x20004b66:    228f        ."      MOVS     r2,#0x8f
        0x20004b68:    4002        .@      ANDS     r2,r2,r0
        0x20004b6a:    7722        "w      STRB     r2,[r4,#0x1c]
        0x20004b6c:    7f38        8.      LDRB     r0,[r7,#0x1c]
        0x20004b6e:    4308        .C      ORRS     r0,r0,r1
        0x20004b70:    7738        8w      STRB     r0,[r7,#0x1c]
        0x20004b72:    9e04        ..      LDR      r6,[sp,#0x10]
        0x20004b74:    4630        0F      MOV      r0,r6
        0x20004b76:    f000f9b3    ....    BL       rf_ldo_sdm_en_set ; 0x20004ee0
        0x20004b7a:    7921        !y      LDRB     r1,[r4,#4]
        0x20004b7c:    2017        .       MOVS     r0,#0x17
        0x20004b7e:    4301        .C      ORRS     r1,r1,r0
        0x20004b80:    7121        !q      STRB     r1,[r4,#4]
        0x20004b82:    7b22        "{      LDRB     r2,[r4,#0xc]
        0x20004b84:    2103        .!      MOVS     r1,#3
        0x20004b86:    430a        .C      ORRS     r2,r2,r1
        0x20004b88:    7322        "s      STRB     r2,[r4,#0xc]
        0x20004b8a:    2e01        ..      CMP      r6,#1
        0x20004b8c:    d105        ..      BNE      0x20004b9a ; radar_rf_pwr_on + 314
        0x20004b8e:    7822        "x      LDRB     r2,[r4,#0]
        0x20004b90:    4302        .C      ORRS     r2,r2,r0
        0x20004b92:    7022        "p      STRB     r2,[r4,#0]
        0x20004b94:    7a20         z      LDRB     r0,[r4,#8]
        0x20004b96:    4308        .C      ORRS     r0,r0,r1
        0x20004b98:    7220         r      STRB     r0,[r4,#8]
        0x20004b9a:    7d60        `}      LDRB     r0,[r4,#0x15]
        0x20004b9c:    4328        (C      ORRS     r0,r0,r5
        0x20004b9e:    7560        `u      STRB     r0,[r4,#0x15]
        0x20004ba0:    2001        .       MOVS     r0,#1
        0x20004ba2:    f7fdfb9f    ....    BL       delay_us ; 0x200022e4
        0x20004ba6:    7bb8        .{      LDRB     r0,[r7,#0xe]
        0x20004ba8:    227f        ."      MOVS     r2,#0x7f
        0x20004baa:    4010        .@      ANDS     r0,r0,r2
        0x20004bac:    73b8        .s      STRB     r0,[r7,#0xe]
        0x20004bae:    7bf9        .{      LDRB     r1,[r7,#0xf]
        0x20004bb0:    20ef        .       MOVS     r0,#0xef
        0x20004bb2:    4001        .@      ANDS     r1,r1,r0
        0x20004bb4:    73f9        .s      STRB     r1,[r7,#0xf]
        0x20004bb6:    7c39        9|      LDRB     r1,[r7,#0x10]
        0x20004bb8:    23bd        .#      MOVS     r3,#0xbd
        0x20004bba:    400b        .@      ANDS     r3,r3,r1
        0x20004bbc:    743b        ;t      STRB     r3,[r7,#0x10]
        0x20004bbe:    7fbb        ..      LDRB     r3,[r7,#0x1e]
        0x20004bc0:    21fd        .!      MOVS     r1,#0xfd
        0x20004bc2:    400b        .@      ANDS     r3,r3,r1
        0x20004bc4:    77bb        .w      STRB     r3,[r7,#0x1e]
        0x20004bc6:    4d17        .M      LDR      r5,[pc,#92] ; [0x20004c24] = 0x40103041
        0x20004bc8:    796b        ky      LDRB     r3,[r5,#5]
        0x20004bca:    400b        .@      ANDS     r3,r3,r1
        0x20004bcc:    716b        kq      STRB     r3,[r5,#5]
        0x20004bce:    9b04        ..      LDR      r3,[sp,#0x10]
        0x20004bd0:    2b01        .+      CMP      r3,#1
        0x20004bd2:    d102        ..      BNE      0x20004bda ; radar_rf_pwr_on + 378
        0x20004bd4:    7ce3        .|      LDRB     r3,[r4,#0x13]
        0x20004bd6:    4013        .@      ANDS     r3,r3,r2
        0x20004bd8:    74e3        .t      STRB     r3,[r4,#0x13]
        0x20004bda:    7d22        "}      LDRB     r2,[r4,#0x14]
        0x20004bdc:    4002        .@      ANDS     r2,r2,r0
        0x20004bde:    7522        "u      STRB     r2,[r4,#0x14]
        0x20004be0:    7da2        .}      LDRB     r2,[r4,#0x16]
        0x20004be2:    9b03        ..      LDR      r3,[sp,#0xc]
        0x20004be4:    401a        .@      ANDS     r2,r2,r3
        0x20004be6:    75a2        .u      STRB     r2,[r4,#0x16]
        0x20004be8:    7c62        b|      LDRB     r2,[r4,#0x11]
        0x20004bea:    4002        .@      ANDS     r2,r2,r0
        0x20004bec:    7462        bt      STRB     r2,[r4,#0x11]
        0x20004bee:    7822        "x      LDRB     r2,[r4,#0]
        0x20004bf0:    4002        .@      ANDS     r2,r2,r0
        0x20004bf2:    7022        "p      STRB     r2,[r4,#0]
        0x20004bf4:    7a22        "z      LDRB     r2,[r4,#8]
        0x20004bf6:    400a        .@      ANDS     r2,r2,r1
        0x20004bf8:    7222        "r      STRB     r2,[r4,#8]
        0x20004bfa:    7ce2        .|      LDRB     r2,[r4,#0x13]
        0x20004bfc:    4002        .@      ANDS     r2,r2,r0
        0x20004bfe:    74e2        .t      STRB     r2,[r4,#0x13]
        0x20004c00:    7922        "y      LDRB     r2,[r4,#4]
        0x20004c02:    4002        .@      ANDS     r2,r2,r0
        0x20004c04:    7122        "q      STRB     r2,[r4,#4]
        0x20004c06:    7b20         {      LDRB     r0,[r4,#0xc]
        0x20004c08:    4008        .@      ANDS     r0,r0,r1
        0x20004c0a:    7320         s      STRB     r0,[r4,#0xc]
        0x20004c0c:    7d60        `}      LDRB     r0,[r4,#0x15]
        0x20004c0e:    21df        .!      MOVS     r1,#0xdf
        0x20004c10:    4001        .@      ANDS     r1,r1,r0
        0x20004c12:    7561        au      STRB     r1,[r4,#0x15]
        0x20004c14:    b005        ..      ADD      sp,sp,#0x14
        0x20004c16:    bdf0        ..      POP      {r4-r7,pc}
    $d.49
    __arm_cp.24_0
        0x20004c18:    20005cc4    .\.     DCD    536894660
    __arm_cp.24_1
        0x20004c1c:    40103450    P4.@    DCD    1074803792
    __arm_cp.24_2
        0x20004c20:    40103020     0.@    DCD    1074802720
    __arm_cp.24_3
        0x20004c24:    40103041    A0.@    DCD    1074802753
    $t.100
    radar_rx_ch_get
        0x20004c28:    2001        .       MOVS     r0,#1
        0x20004c2a:    4770        pG      BX       lr
    radar_rx_mxbuf_off
        0x20004c2c:    4809        .H      LDR      r0,[pc,#36] ; [0x20004c54] = 0x40103000
        0x20004c2e:    7801        .x      LDRB     r1,[r0,#0]
        0x20004c30:    22fd        ."      MOVS     r2,#0xfd
        0x20004c32:    4011        .@      ANDS     r1,r1,r2
        0x20004c34:    7001        .p      STRB     r1,[r0,#0]
        0x20004c36:    7901        .y      LDRB     r1,[r0,#4]
        0x20004c38:    4011        .@      ANDS     r1,r1,r2
        0x20004c3a:    7101        .q      STRB     r1,[r0,#4]
        0x20004c3c:    4770        pG      BX       lr
        0x20004c3e:    46c0        .F      MOV      r8,r8
    radar_rx_mxbuf_on
        0x20004c40:    4804        .H      LDR      r0,[pc,#16] ; [0x20004c54] = 0x40103000
        0x20004c42:    7801        .x      LDRB     r1,[r0,#0]
        0x20004c44:    2202        ."      MOVS     r2,#2
        0x20004c46:    4311        .C      ORRS     r1,r1,r2
        0x20004c48:    7001        .p      STRB     r1,[r0,#0]
        0x20004c4a:    7901        .y      LDRB     r1,[r0,#4]
        0x20004c4c:    4311        .C      ORRS     r1,r1,r2
        0x20004c4e:    7101        .q      STRB     r1,[r0,#4]
        0x20004c50:    4770        pG      BX       lr
        0x20004c52:    46c0        .F      MOV      r8,r8
    $d.15
    __arm_cp.7_0
        0x20004c54:    40103000    .0.@    DCD    1074802688
    $t.76
    radar_rx_pf_cfg
        0x20004c58:    b5f0        ..      PUSH     {r4-r7,lr}
        0x20004c5a:    b083        ..      SUB      sp,sp,#0xc
        0x20004c5c:    4926        &I      LDR      r1,[pc,#152] ; [0x20004cf8] = 0x40103002
        0x20004c5e:    2284        ."      MOVS     r2,#0x84
        0x20004c60:    9201        ..      STR      r2,[sp,#4]
        0x20004c62:    70ca        .p      STRB     r2,[r1,#3]
        0x20004c64:    7842        Bx      LDRB     r2,[r0,#1]
        0x20004c66:    2707        .'      MOVS     r7,#7
        0x20004c68:    403a        :@      ANDS     r2,r2,r7
        0x20004c6a:    7883        .x      LDRB     r3,[r0,#2]
        0x20004c6c:    075c        \.      LSLS     r4,r3,#29
        0x20004c6e:    0ea4        ..      LSRS     r4,r4,#26
        0x20004c70:    18a2        ..      ADDS     r2,r4,r2
        0x20004c72:    9200        ..      STR      r2,[sp,#0]
        0x20004c74:    710a        .q      STRB     r2,[r1,#4]
        0x20004c76:    2610        .&      MOVS     r6,#0x10
        0x20004c78:    714e        Nq      STRB     r6,[r1,#5]
        0x20004c7a:    7902        .y      LDRB     r2,[r0,#4]
        0x20004c7c:    9202        ..      STR      r2,[sp,#8]
        0x20004c7e:    403a        :@      ANDS     r2,r2,r7
        0x20004c80:    78c4        .x      LDRB     r4,[r0,#3]
        0x20004c82:    0764        d.      LSLS     r4,r4,#29
        0x20004c84:    0ea4        ..      LSRS     r4,r4,#26
        0x20004c86:    18a2        ..      ADDS     r2,r4,r2
        0x20004c88:    72ca        .r      STRB     r2,[r1,#0xb]
        0x20004c8a:    7984        .y      LDRB     r4,[r0,#6]
        0x20004c8c:    07e4        ..      LSLS     r4,r4,#31
        0x20004c8e:    0ea4        ..      LSRS     r4,r4,#26
        0x20004c90:    3410        .4      ADDS     r4,r4,#0x10
        0x20004c92:    730c        .s      STRB     r4,[r1,#0xc]
        0x20004c94:    7945        Ey      LDRB     r5,[r0,#5]
        0x20004c96:    403d        =@      ANDS     r5,r5,r7
        0x20004c98:    734d        Ms      STRB     r5,[r1,#0xd]
        0x20004c9a:    7800        .x      LDRB     r0,[r0,#0]
        0x20004c9c:    2801        .(      CMP      r0,#1
        0x20004c9e:    d108        ..      BNE      0x20004cb2 ; radar_rx_pf_cfg + 90
        0x20004ca0:    1e48        H.      SUBS     r0,r1,#1
        0x20004ca2:    9f01        ..      LDR      r7,[sp,#4]
        0x20004ca4:    7007        .p      STRB     r7,[r0,#0]
        0x20004ca6:    9800        ..      LDR      r0,[sp,#0]
        0x20004ca8:    7008        .p      STRB     r0,[r1,#0]
        0x20004caa:    704e        Np      STRB     r6,[r1,#1]
        0x20004cac:    71ca        .q      STRB     r2,[r1,#7]
        0x20004cae:    720c        .r      STRB     r4,[r1,#8]
        0x20004cb0:    724d        Mr      STRB     r5,[r1,#9]
        0x20004cb2:    2b05        .+      CMP      r3,#5
        0x20004cb4:    d10d        ..      BNE      0x20004cd2 ; radar_rx_pf_cfg + 122
        0x20004cb6:    7848        Hx      LDRB     r0,[r1,#1]
        0x20004cb8:    221f        ."      MOVS     r2,#0x1f
        0x20004cba:    4310        .C      ORRS     r0,r0,r2
        0x20004cbc:    7048        Hp      STRB     r0,[r1,#1]
        0x20004cbe:    7948        Hy      LDRB     r0,[r1,#5]
        0x20004cc0:    4310        .C      ORRS     r0,r0,r2
        0x20004cc2:    7148        Hq      STRB     r0,[r1,#5]
        0x20004cc4:    7808        .x      LDRB     r0,[r1,#0]
        0x20004cc6:    22c7        ."      MOVS     r2,#0xc7
        0x20004cc8:    4010        .@      ANDS     r0,r0,r2
        0x20004cca:    7008        .p      STRB     r0,[r1,#0]
        0x20004ccc:    7908        .y      LDRB     r0,[r1,#4]
        0x20004cce:    4010        .@      ANDS     r0,r0,r2
        0x20004cd0:    7108        .q      STRB     r0,[r1,#4]
        0x20004cd2:    9802        ..      LDR      r0,[sp,#8]
        0x20004cd4:    2805        .(      CMP      r0,#5
        0x20004cd6:    d10c        ..      BNE      0x20004cf2 ; radar_rx_pf_cfg + 154
        0x20004cd8:    7988        .y      LDRB     r0,[r1,#6]
        0x20004cda:    22f8        ."      MOVS     r2,#0xf8
        0x20004cdc:    4310        .C      ORRS     r0,r0,r2
        0x20004cde:    7188        .q      STRB     r0,[r1,#6]
        0x20004ce0:    7a88        .z      LDRB     r0,[r1,#0xa]
        0x20004ce2:    4310        .C      ORRS     r0,r0,r2
        0x20004ce4:    7288        .r      STRB     r0,[r1,#0xa]
        0x20004ce6:    79c8        .y      LDRB     r0,[r1,#7]
        0x20004ce8:    4010        .@      ANDS     r0,r0,r2
        0x20004cea:    71c8        .q      STRB     r0,[r1,#7]
        0x20004cec:    7ac8        .z      LDRB     r0,[r1,#0xb]
        0x20004cee:    4010        .@      ANDS     r0,r0,r2
        0x20004cf0:    72c8        .r      STRB     r0,[r1,#0xb]
        0x20004cf2:    b003        ..      ADD      sp,sp,#0xc
        0x20004cf4:    bdf0        ..      POP      {r4-r7,pc}
        0x20004cf6:    46c0        .F      MOV      r8,r8
    $d.77
    __arm_cp.38_0
        0x20004cf8:    40103002    .0.@    DCD    1074802690
    $t.18
    radar_subframe_num_get
        0x20004cfc:    4808        .H      LDR      r0,[pc,#32] ; [0x20004d20] = 0x40012008
        0x20004cfe:    6800        .h      LDR      r0,[r0,#0]
        0x20004d00:    0080        ..      LSLS     r0,r0,#2
        0x20004d02:    0e80        ..      LSRS     r0,r0,#26
        0x20004d04:    1c40        @.      ADDS     r0,r0,#1
        0x20004d06:    4770        pG      BX       lr
    radar_subframe_num_set
        0x20004d08:    213f        ?!      MOVS     r1,#0x3f
        0x20004d0a:    0609        ..      LSLS     r1,r1,#24
        0x20004d0c:    4a04        .J      LDR      r2,[pc,#16] ; [0x20004d20] = 0x40012008
        0x20004d0e:    6813        .h      LDR      r3,[r2,#0]
        0x20004d10:    438b        .C      BICS     r3,r3,r1
        0x20004d12:    1e40        @.      SUBS     r0,r0,#1
        0x20004d14:    0680        ..      LSLS     r0,r0,#26
        0x20004d16:    0880        ..      LSRS     r0,r0,#2
        0x20004d18:    1818        ..      ADDS     r0,r3,r0
        0x20004d1a:    6010        .`      STR      r0,[r2,#0]
        0x20004d1c:    4770        pG      BX       lr
        0x20004d1e:    46c0        .F      MOV      r8,r8
    $d.21
    __arm_cp.10_0
        0x20004d20:    40012008    . .@    DCD    1073815560
    $t.16
    radar_subframe_profile_config
        0x20004d24:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x20004d26:    4604        .F      MOV      r4,r0
        0x20004d28:    7808        .x      LDRB     r0,[r1,#0]
        0x20004d2a:    221f        ."      MOVS     r2,#0x1f
        0x20004d2c:    4002        .@      ANDS     r2,r2,r0
        0x20004d2e:    7848        Hx      LDRB     r0,[r1,#1]
        0x20004d30:    06c0        ..      LSLS     r0,r0,#27
        0x20004d32:    0d80        ..      LSRS     r0,r0,#22
        0x20004d34:    1880        ..      ADDS     r0,r0,r2
        0x20004d36:    788a        .x      LDRB     r2,[r1,#2]
        0x20004d38:    06d2        ..      LSLS     r2,r2,#27
        0x20004d3a:    0c52        R.      LSRS     r2,r2,#17
        0x20004d3c:    1880        ..      ADDS     r0,r0,r2
        0x20004d3e:    78ca        .x      LDRB     r2,[r1,#3]
        0x20004d40:    06d2        ..      LSLS     r2,r2,#27
        0x20004d42:    0b12        ..      LSRS     r2,r2,#12
        0x20004d44:    1880        ..      ADDS     r0,r0,r2
        0x20004d46:    888a        ..      LDRH     r2,[r1,#4]
        0x20004d48:    1e52        R.      SUBS     r2,r2,#1
        0x20004d4a:    0592        ..      LSLS     r2,r2,#22
        0x20004d4c:    0892        ..      LSRS     r2,r2,#2
        0x20004d4e:    1880        ..      ADDS     r0,r0,r2
        0x20004d50:    798a        .y      LDRB     r2,[r1,#6]
        0x20004d52:    07d2        ..      LSLS     r2,r2,#31
        0x20004d54:    0852        R.      LSRS     r2,r2,#1
        0x20004d56:    1880        ..      ADDS     r0,r0,r2
        0x20004d58:    79ca        .y      LDRB     r2,[r1,#7]
        0x20004d5a:    07d2        ..      LSLS     r2,r2,#31
        0x20004d5c:    1880        ..      ADDS     r0,r0,r2
        0x20004d5e:    00e2        ..      LSLS     r2,r4,#3
        0x20004d60:    4d1f        .M      LDR      r5,[pc,#124] ; [0x20004de0] = 0x40012010
        0x20004d62:    5150        PQ      STR      r0,[r2,r5]
        0x20004d64:    1950        P.      ADDS     r0,r2,r5
        0x20004d66:    688a        .h      LDR      r2,[r1,#8]
        0x20004d68:    6042        B`      STR      r2,[r0,#4]
        0x20004d6a:    68c8        .h      LDR      r0,[r1,#0xc]
        0x20004d6c:    220d        ."      MOVS     r2,#0xd
        0x20004d6e:    2100        .!      MOVS     r1,#0
        0x20004d70:    460b        .F      MOV      r3,r1
        0x20004d72:    f7fcfbaa    ....    BL       __aeabi_lmul ; 0x200014ca
        0x20004d76:    06c9        ..      LSLS     r1,r1,#27
        0x20004d78:    0940        @.      LSRS     r0,r0,#5
        0x20004d7a:    1840        @.      ADDS     r0,r0,r1
        0x20004d7c:    1d40        @.      ADDS     r0,r0,#5
        0x20004d7e:    210a        .!      MOVS     r1,#0xa
        0x20004d80:    f7fcfcf6    ....    BL       __aeabi_uidiv ; 0x20001770
        0x20004d84:    2101        .!      MOVS     r1,#1
        0x20004d86:    4021        !@      ANDS     r1,r1,r4
        0x20004d88:    d000        ..      BEQ      0x20004d8c ; radar_subframe_profile_config + 104
        0x20004d8a:    0400        ..      LSLS     r0,r0,#16
        0x20004d8c:    2900        .)      CMP      r1,#0
        0x20004d8e:    d001        ..      BEQ      0x20004d94 ; radar_subframe_profile_config + 112
        0x20004d90:    4906        .I      LDR      r1,[pc,#24] ; [0x20004dac] = 0xffff
        0x20004d92:    e000        ..      B        0x20004d96 ; radar_subframe_profile_config + 114
        0x20004d94:    4904        .I      LDR      r1,[pc,#16] ; [0x20004da8] = 0xffff0000
        0x20004d96:    0862        b.      LSRS     r2,r4,#1
        0x20004d98:    0092        ..      LSLS     r2,r2,#2
        0x20004d9a:    1952        R.      ADDS     r2,r2,r5
        0x20004d9c:    6c13        .l      LDR      r3,[r2,#0x40]
        0x20004d9e:    400b        .@      ANDS     r3,r3,r1
        0x20004da0:    4303        .C      ORRS     r3,r3,r0
        0x20004da2:    6413        .d      STR      r3,[r2,#0x40]
        0x20004da4:    bdb0        ..      POP      {r4,r5,r7,pc}
        0x20004da6:    46c0        .F      MOV      r8,r8
    $d.17
    __arm_cp.8_1
        0x20004da8:    ffff0000    ....    DCD    4294901760
    __arm_cp.8_2
        0x20004dac:    0000ffff    ....    DCD    65535
    $t.14
    radar_subframe_repeat_times_get
        0x20004db0:    00c0        ..      LSLS     r0,r0,#3
        0x20004db2:    490b        .I      LDR      r1,[pc,#44] ; [0x20004de0] = 0x40012010
        0x20004db4:    5840        @X      LDR      r0,[r0,r1]
        0x20004db6:    0080        ..      LSLS     r0,r0,#2
        0x20004db8:    0d80        ..      LSRS     r0,r0,#22
        0x20004dba:    1c40        @.      ADDS     r0,r0,#1
        0x20004dbc:    4770        pG      BX       lr
        0x20004dbe:    46c0        .F      MOV      r8,r8
    radar_subframe_repeat_times_set
        0x20004dc0:    b510        ..      PUSH     {r4,lr}
        0x20004dc2:    00c0        ..      LSLS     r0,r0,#3
        0x20004dc4:    4a06        .J      LDR      r2,[pc,#24] ; [0x20004de0] = 0x40012010
        0x20004dc6:    5883        .X      LDR      r3,[r0,r2]
        0x20004dc8:    4c06        .L      LDR      r4,[pc,#24] ; [0x20004de4] = 0xc00fffff
        0x20004dca:    401c        .@      ANDS     r4,r4,r3
        0x20004dcc:    5084        .P      STR      r4,[r0,r2]
        0x20004dce:    0509        ..      LSLS     r1,r1,#20
        0x20004dd0:    4b05        .K      LDR      r3,[pc,#20] ; [0x20004de8] = 0x3ff00000
        0x20004dd2:    18c9        ..      ADDS     r1,r1,r3
        0x20004dd4:    4019        .@      ANDS     r1,r1,r3
        0x20004dd6:    5883        .X      LDR      r3,[r0,r2]
        0x20004dd8:    430b        .C      ORRS     r3,r3,r1
        0x20004dda:    5083        .P      STR      r3,[r0,r2]
        0x20004ddc:    bd10        ..      POP      {r4,pc}
        0x20004dde:    46c0        .F      MOV      r8,r8
    $d.13
    __arm_cp.6_0
        0x20004de0:    40012010    . .@    DCD    1073815568
    __arm_cp.6_1
        0x20004de4:    c00fffff    ....    DCD    3222274047
    __arm_cp.6_2
        0x20004de8:    3ff00000    ...?    DCD    1072693248
    $t.4
    radar_tx_bpm_ctrl_get
        0x20004dec:    0080        ..      LSLS     r0,r0,#2
        0x20004dee:    492f        /I      LDR      r1,[pc,#188] ; [0x20004eac] = 0x40012900
        0x20004df0:    5840        @X      LDR      r0,[r0,r1]
        0x20004df2:    0380        ..      LSLS     r0,r0,#14
        0x20004df4:    0f80        ..      LSRS     r0,r0,#30
        0x20004df6:    4770        pG      BX       lr
    radar_tx_bpm_ctrl_set
        0x20004df8:    b510        ..      PUSH     {r4,lr}
        0x20004dfa:    0080        ..      LSLS     r0,r0,#2
        0x20004dfc:    4a2b        +J      LDR      r2,[pc,#172] ; [0x20004eac] = 0x40012900
        0x20004dfe:    5883        .X      LDR      r3,[r0,r2]
        0x20004e00:    2403        .$      MOVS     r4,#3
        0x20004e02:    0424        $.      LSLS     r4,r4,#16
        0x20004e04:    43a3        .C      BICS     r3,r3,r4
        0x20004e06:    5083        .P      STR      r3,[r0,r2]
        0x20004e08:    5883        .X      LDR      r3,[r0,r2]
        0x20004e0a:    0789        ..      LSLS     r1,r1,#30
        0x20004e0c:    0b89        ..      LSRS     r1,r1,#14
        0x20004e0e:    4319        .C      ORRS     r1,r1,r3
        0x20004e10:    5081        .P      STR      r1,[r0,r2]
        0x20004e12:    bd10        ..      POP      {r4,pc}
    radar_tx_pa_off
        0x20004e14:    4810        .H      LDR      r0,[pc,#64] ; [0x20004e58] = 0x40103016
        0x20004e16:    7801        .x      LDRB     r1,[r0,#0]
        0x20004e18:    22ef        ."      MOVS     r2,#0xef
        0x20004e1a:    400a        .@      ANDS     r2,r2,r1
        0x20004e1c:    7002        .p      STRB     r2,[r0,#0]
        0x20004e1e:    7841        Ax      LDRB     r1,[r0,#1]
        0x20004e20:    22df        ."      MOVS     r2,#0xdf
        0x20004e22:    4011        .@      ANDS     r1,r1,r2
        0x20004e24:    7041        Ap      STRB     r1,[r0,#1]
        0x20004e26:    7881        .x      LDRB     r1,[r0,#2]
        0x20004e28:    4011        .@      ANDS     r1,r1,r2
        0x20004e2a:    7081        .p      STRB     r1,[r0,#2]
        0x20004e2c:    7801        .x      LDRB     r1,[r0,#0]
        0x20004e2e:    2220         "      MOVS     r2,#0x20
        0x20004e30:    430a        .C      ORRS     r2,r2,r1
        0x20004e32:    7002        .p      STRB     r2,[r0,#0]
        0x20004e34:    7841        Ax      LDRB     r1,[r0,#1]
        0x20004e36:    2240        @"      MOVS     r2,#0x40
        0x20004e38:    4311        .C      ORRS     r1,r1,r2
        0x20004e3a:    7041        Ap      STRB     r1,[r0,#1]
        0x20004e3c:    7881        .x      LDRB     r1,[r0,#2]
        0x20004e3e:    4311        .C      ORRS     r1,r1,r2
        0x20004e40:    7081        .p      STRB     r1,[r0,#2]
        0x20004e42:    1e41        A.      SUBS     r1,r0,#1
        0x20004e44:    780a        .x      LDRB     r2,[r1,#0]
        0x20004e46:    237f        .#      MOVS     r3,#0x7f
        0x20004e48:    4013        .@      ANDS     r3,r3,r2
        0x20004e4a:    700b        .p      STRB     r3,[r1,#0]
        0x20004e4c:    7801        .x      LDRB     r1,[r0,#0]
        0x20004e4e:    22fe        ."      MOVS     r2,#0xfe
        0x20004e50:    400a        .@      ANDS     r2,r2,r1
        0x20004e52:    7002        .p      STRB     r2,[r0,#0]
        0x20004e54:    4770        pG      BX       lr
        0x20004e56:    46c0        .F      MOV      r8,r8
    $d.9
    __arm_cp.4_0
        0x20004e58:    40103016    .0.@    DCD    1074802710
    $t.6
    radar_tx_pa_on
        0x20004e5c:    480a        .H      LDR      r0,[pc,#40] ; [0x20004e88] = 0x40103015
        0x20004e5e:    7841        Ax      LDRB     r1,[r0,#1]
        0x20004e60:    22df        ."      MOVS     r2,#0xdf
        0x20004e62:    400a        .@      ANDS     r2,r2,r1
        0x20004e64:    7042        Bp      STRB     r2,[r0,#1]
        0x20004e66:    7881        .x      LDRB     r1,[r0,#2]
        0x20004e68:    22bf        ."      MOVS     r2,#0xbf
        0x20004e6a:    4011        .@      ANDS     r1,r1,r2
        0x20004e6c:    7081        .p      STRB     r1,[r0,#2]
        0x20004e6e:    78c1        .x      LDRB     r1,[r0,#3]
        0x20004e70:    4011        .@      ANDS     r1,r1,r2
        0x20004e72:    70c1        .p      STRB     r1,[r0,#3]
        0x20004e74:    7801        .x      LDRB     r1,[r0,#0]
        0x20004e76:    2280        ."      MOVS     r2,#0x80
        0x20004e78:    430a        .C      ORRS     r2,r2,r1
        0x20004e7a:    7002        .p      STRB     r2,[r0,#0]
        0x20004e7c:    7841        Ax      LDRB     r1,[r0,#1]
        0x20004e7e:    2201        ."      MOVS     r2,#1
        0x20004e80:    430a        .C      ORRS     r2,r2,r1
        0x20004e82:    7042        Bp      STRB     r2,[r0,#1]
        0x20004e84:    4770        pG      BX       lr
        0x20004e86:    46c0        .F      MOV      r8,r8
    $d.7
    __arm_cp.3_0
        0x20004e88:    40103015    .0.@    DCD    1074802709
    $t.2
    radar_tx_profile_config
        0x20004e8c:    680a        .h      LDR      r2,[r1,#0]
        0x20004e8e:    1e52        R.      SUBS     r2,r2,#1
        0x20004e90:    b292        ..      UXTH     r2,r2
        0x20004e92:    794b        Ky      LDRB     r3,[r1,#5]
        0x20004e94:    07db        ..      LSLS     r3,r3,#31
        0x20004e96:    0b5b        [.      LSRS     r3,r3,#13
        0x20004e98:    189a        ..      ADDS     r2,r3,r2
        0x20004e9a:    7909        .y      LDRB     r1,[r1,#4]
        0x20004e9c:    0789        ..      LSLS     r1,r1,#30
        0x20004e9e:    0b89        ..      LSRS     r1,r1,#14
        0x20004ea0:    1851        Q.      ADDS     r1,r2,r1
        0x20004ea2:    0080        ..      LSLS     r0,r0,#2
        0x20004ea4:    4a01        .J      LDR      r2,[pc,#4] ; [0x20004eac] = 0x40012900
        0x20004ea6:    5081        .P      STR      r1,[r0,r2]
        0x20004ea8:    4770        pG      BX       lr
        0x20004eaa:    46c0        .F      MOV      r8,r8
    $d.3
    __arm_cp.1_0
        0x20004eac:    40012900    .).@    DCD    1073817856
    $t.64
    rf_ldo_sdm_en_clear
        0x20004eb0:    491e        .I      LDR      r1,[pc,#120] ; [0x20004f2c] = 0x40103010
        0x20004eb2:    2800        .(      CMP      r0,#0
        0x20004eb4:    d007        ..      BEQ      0x20004ec6 ; rf_ldo_sdm_en_clear + 22
        0x20004eb6:    78c8        .x      LDRB     r0,[r1,#3]
        0x20004eb8:    22bf        ."      MOVS     r2,#0xbf
        0x20004eba:    4002        .@      ANDS     r2,r2,r0
        0x20004ebc:    70ca        .p      STRB     r2,[r1,#3]
        0x20004ebe:    7808        .x      LDRB     r0,[r1,#0]
        0x20004ec0:    22ef        ."      MOVS     r2,#0xef
        0x20004ec2:    4002        .@      ANDS     r2,r2,r0
        0x20004ec4:    700a        .p      STRB     r2,[r1,#0]
        0x20004ec6:    7908        .y      LDRB     r0,[r1,#4]
        0x20004ec8:    22f7        ."      MOVS     r2,#0xf7
        0x20004eca:    4002        .@      ANDS     r2,r2,r0
        0x20004ecc:    710a        .q      STRB     r2,[r1,#4]
        0x20004ece:    7888        .x      LDRB     r0,[r1,#2]
        0x20004ed0:    22ef        ."      MOVS     r2,#0xef
        0x20004ed2:    4002        .@      ANDS     r2,r2,r0
        0x20004ed4:    708a        .p      STRB     r2,[r1,#2]
        0x20004ed6:    7948        Hy      LDRB     r0,[r1,#5]
        0x20004ed8:    227f        ."      MOVS     r2,#0x7f
        0x20004eda:    4002        .@      ANDS     r2,r2,r0
        0x20004edc:    714a        Jq      STRB     r2,[r1,#5]
        0x20004ede:    4770        pG      BX       lr
    rf_ldo_sdm_en_set
        0x20004ee0:    4912        .I      LDR      r1,[pc,#72] ; [0x20004f2c] = 0x40103010
        0x20004ee2:    78ca        .x      LDRB     r2,[r1,#3]
        0x20004ee4:    2800        .(      CMP      r0,#0
        0x20004ee6:    d009        ..      BEQ      0x20004efc ; rf_ldo_sdm_en_set + 28
        0x20004ee8:    20c0        .       MOVS     r0,#0xc0
        0x20004eea:    4302        .C      ORRS     r2,r2,r0
        0x20004eec:    70ca        .p      STRB     r2,[r1,#3]
        0x20004eee:    7808        .x      LDRB     r0,[r1,#0]
        0x20004ef0:    2210        ."      MOVS     r2,#0x10
        0x20004ef2:    4310        .C      ORRS     r0,r0,r2
        0x20004ef4:    7008        .p      STRB     r0,[r1,#0]
        0x20004ef6:    7848        Hx      LDRB     r0,[r1,#1]
        0x20004ef8:    4310        .C      ORRS     r0,r0,r2
        0x20004efa:    e009        ..      B        0x20004f10 ; rf_ldo_sdm_en_set + 48
        0x20004efc:    203f        ?       MOVS     r0,#0x3f
        0x20004efe:    4002        .@      ANDS     r2,r2,r0
        0x20004f00:    70ca        .p      STRB     r2,[r1,#3]
        0x20004f02:    7808        .x      LDRB     r0,[r1,#0]
        0x20004f04:    22ef        ."      MOVS     r2,#0xef
        0x20004f06:    4002        .@      ANDS     r2,r2,r0
        0x20004f08:    700a        .p      STRB     r2,[r1,#0]
        0x20004f0a:    7848        Hx      LDRB     r0,[r1,#1]
        0x20004f0c:    2210        ."      MOVS     r2,#0x10
        0x20004f0e:    4390        .C      BICS     r0,r0,r2
        0x20004f10:    7048        Hp      STRB     r0,[r1,#1]
        0x20004f12:    7908        .y      LDRB     r0,[r1,#4]
        0x20004f14:    2218        ."      MOVS     r2,#0x18
        0x20004f16:    4302        .C      ORRS     r2,r2,r0
        0x20004f18:    710a        .q      STRB     r2,[r1,#4]
        0x20004f1a:    7888        .x      LDRB     r0,[r1,#2]
        0x20004f1c:    2210        ."      MOVS     r2,#0x10
        0x20004f1e:    4310        .C      ORRS     r0,r0,r2
        0x20004f20:    7088        .p      STRB     r0,[r1,#2]
        0x20004f22:    78c8        .x      LDRB     r0,[r1,#3]
        0x20004f24:    4310        .C      ORRS     r0,r0,r2
        0x20004f26:    70c8        .p      STRB     r0,[r1,#3]
        0x20004f28:    4770        pG      BX       lr
        0x20004f2a:    46c0        .F      MOV      r8,r8
    $d.63
    __arm_cp.31_0
        0x20004f2c:    40103010    .0.@    DCD    1074802704
    $t.20
    spi_flash_init
        0x20004f30:    b580        ..      PUSH     {r7,lr}
        0x20004f32:    4803        .H      LDR      r0,[pc,#12] ; [0x20004f40] = 0x200058dc
        0x20004f34:    f000f818    ....    BL       spifls_host_init ; 0x20004f68
        0x20004f38:    f7fcf916    ....    BL       spifls_get_flash_uid ; 0x20001168
        0x20004f3c:    2000        .       MOVS     r0,#0
        0x20004f3e:    bd80        ..      POP      {r7,pc}
    $d.21
    __arm_cp.13_0
        0x20004f40:    200058dc    .X.     DCD    536893660
    $t.11
    spifls_host_clear_fifo_data
        0x20004f44:    2001        .       MOVS     r0,#1
        0x20004f46:    4770        pG      BX       lr
    spifls_host_get_rx_data
        0x20004f48:    b510        ..      PUSH     {r4,lr}
        0x20004f4a:    2900        .)      CMP      r1,#0
        0x20004f4c:    d009        ..      BEQ      0x20004f62 ; spifls_host_get_rx_data + 26
        0x20004f4e:    2200        ."      MOVS     r2,#0
        0x20004f50:    4b1d        .K      LDR      r3,[pc,#116] ; [0x20004fc8] = 0x4010800c
        0x20004f52:    681c        .h      LDR      r4,[r3,#0]
        0x20004f54:    0724        $.      LSLS     r4,r4,#28
        0x20004f56:    d4fc        ..      BMI      0x20004f52 ; spifls_host_get_rx_data + 10
        0x20004f58:    685c        \h      LDR      r4,[r3,#4]
        0x20004f5a:    5484        .T      STRB     r4,[r0,r2]
        0x20004f5c:    1c52        R.      ADDS     r2,r2,#1
        0x20004f5e:    428a        .B      CMP      r2,r1
        0x20004f60:    d1f7        ..      BNE      0x20004f52 ; spifls_host_get_rx_data + 10
        0x20004f62:    4608        .F      MOV      r0,r1
        0x20004f64:    bd10        ..      POP      {r4,pc}
        0x20004f66:    46c0        .F      MOV      r8,r8
    spifls_host_init
        0x20004f68:    b510        ..      PUSH     {r4,lr}
        0x20004f6a:    7842        Bx      LDRB     r2,[r0,#1]
        0x20004f6c:    1e93        ..      SUBS     r3,r2,#2
        0x20004f6e:    4259        YB      RSBS     r1,r3,#0
        0x20004f70:    4159        YA      ADCS     r1,r1,r3
        0x20004f72:    2a01        .*      CMP      r2,#1
        0x20004f74:    d100        ..      BNE      0x20004f78 ; spifls_host_init + 16
        0x20004f76:    2108        .!      MOVS     r1,#8
        0x20004f78:    7802        .x      LDRB     r2,[r0,#0]
        0x20004f7a:    2a02        .*      CMP      r2,#2
        0x20004f7c:    d102        ..      BNE      0x20004f84 ; spifls_host_init + 28
        0x20004f7e:    2201        ."      MOVS     r2,#1
        0x20004f80:    0412        ..      LSLS     r2,r2,#16
        0x20004f82:    1889        ..      ADDS     r1,r1,r2
        0x20004f84:    7882        .x      LDRB     r2,[r0,#2]
        0x20004f86:    0212        ..      LSLS     r2,r2,#8
        0x20004f88:    1889        ..      ADDS     r1,r1,r2
        0x20004f8a:    78c2        .x      LDRB     r2,[r0,#3]
        0x20004f8c:    0752        R.      LSLS     r2,r2,#29
        0x20004f8e:    0e52        R.      LSRS     r2,r2,#25
        0x20004f90:    1889        ..      ADDS     r1,r1,r2
        0x20004f92:    7902        .y      LDRB     r2,[r0,#4]
        0x20004f94:    2a00        .*      CMP      r2,#0
        0x20004f96:    d000        ..      BEQ      0x20004f9a ; spifls_host_init + 50
        0x20004f98:    3180        .1      ADDS     r1,r1,#0x80
        0x20004f9a:    7982        .y      LDRB     r2,[r0,#6]
        0x20004f9c:    7943        Cy      LDRB     r3,[r0,#5]
        0x20004f9e:    480a        .H      LDR      r0,[pc,#40] ; [0x20004fc8] = 0x4010800c
        0x20004fa0:    6804        .h      LDR      r4,[r0,#0]
        0x20004fa2:    07e4        ..      LSLS     r4,r4,#31
        0x20004fa4:    d1fc        ..      BNE      0x20004fa0 ; spifls_host_init + 56
        0x20004fa6:    2b00        .+      CMP      r3,#0
        0x20004fa8:    d001        ..      BEQ      0x20004fae ; spifls_host_init + 70
        0x20004faa:    2304        .#      MOVS     r3,#4
        0x20004fac:    4319        .C      ORRS     r1,r1,r3
        0x20004fae:    2a00        .*      CMP      r2,#0
        0x20004fb0:    d001        ..      BEQ      0x20004fb6 ; spifls_host_init + 78
        0x20004fb2:    2202        ."      MOVS     r2,#2
        0x20004fb4:    4311        .C      ORRS     r1,r1,r2
        0x20004fb6:    6081        .`      STR      r1,[r0,#8]
        0x20004fb8:    2001        .       MOVS     r0,#1
        0x20004fba:    bd10        ..      POP      {r4,pc}
    spifls_host_read_disable
        0x20004fbc:    4802        .H      LDR      r0,[pc,#8] ; [0x20004fc8] = 0x4010800c
        0x20004fbe:    6801        .h      LDR      r1,[r0,#0]
        0x20004fc0:    0709        ..      LSLS     r1,r1,#28
        0x20004fc2:    d5fc        ..      BPL      0x20004fbe ; spifls_host_read_disable + 2
        0x20004fc4:    4770        pG      BX       lr
        0x20004fc6:    46c0        .F      MOV      r8,r8
    $d.5
    __arm_cp.2_0
        0x20004fc8:    4010800c    ...@    DCD    1074823180
    $t.6
    spifls_host_read_enable
        0x20004fcc:    4770        pG      BX       lr
        0x20004fce:    0000        ..      MOVS     r0,r0
    spifls_host_send_cmd
        0x20004fd0:    b570        p.      PUSH     {r4-r6,lr}
        0x20004fd2:    4c15        .L      LDR      r4,[pc,#84] ; [0x20005028] = 0x40108000
        0x20004fd4:    2b00        .+      CMP      r3,#0
        0x20004fd6:    d009        ..      BEQ      0x20004fec ; spifls_host_send_cmd + 28
        0x20004fd8:    68e5        .h      LDR      r5,[r4,#0xc]
        0x20004fda:    07ed        ..      LSLS     r5,r5,#31
        0x20004fdc:    d1fc        ..      BNE      0x20004fd8 ; spifls_host_send_cmd + 8
        0x20004fde:    6865        eh      LDR      r5,[r4,#4]
        0x20004fe0:    4e12        .N      LDR      r6,[pc,#72] ; [0x2000502c] = 0xfffe00ff
        0x20004fe2:    402e        .@      ANDS     r6,r6,r5
        0x20004fe4:    05db        ..      LSLS     r3,r3,#23
        0x20004fe6:    0bdb        ..      LSRS     r3,r3,#15
        0x20004fe8:    18f3        ..      ADDS     r3,r6,r3
        0x20004fea:    6063        c`      STR      r3,[r4,#4]
        0x20004fec:    2a03        .*      CMP      r2,#3
        0x20004fee:    d80e        ..      BHI      0x2000500e ; spifls_host_send_cmd + 62
        0x20004ff0:    0092        ..      LSLS     r2,r2,#2
        0x20004ff2:    a301        ..      ADR      r3,{pc}+6 ; 0x20004ff8
        0x20004ff4:    589a        .X      LDR      r2,[r3,r2]
        0x20004ff6:    4697        .F      MOV      pc,r2
    $d.13
        0x20004ff8:    20005009    .P.     DCD    536891401
        0x20004ffc:    20005013    .P.     DCD    536891411
        0x20005000:    20005017    .P.     DCD    536891415
        0x20005004:    2000500f    .P.     DCD    536891407
    $t.14
        0x20005008:    0209        ..      LSLS     r1,r1,#8
        0x2000500a:    1808        ..      ADDS     r0,r1,r0
        0x2000500c:    e007        ..      B        0x2000501e ; spifls_host_send_cmd + 78
        0x2000500e:    0200        ..      LSLS     r0,r0,#8
        0x20005010:    e005        ..      B        0x2000501e ; spifls_host_send_cmd + 78
        0x20005012:    2101        .!      MOVS     r1,#1
        0x20005014:    e000        ..      B        0x20005018 ; spifls_host_send_cmd + 72
        0x20005016:    2103        .!      MOVS     r1,#3
        0x20005018:    0409        ..      LSLS     r1,r1,#16
        0x2000501a:    0200        ..      LSLS     r0,r0,#8
        0x2000501c:    1840        @.      ADDS     r0,r0,r1
        0x2000501e:    68e1        .h      LDR      r1,[r4,#0xc]
        0x20005020:    07c9        ..      LSLS     r1,r1,#31
        0x20005022:    d1fc        ..      BNE      0x2000501e ; spifls_host_send_cmd + 78
        0x20005024:    6020         `      STR      r0,[r4,#0]
        0x20005026:    bd70        p.      POP      {r4-r6,pc}
    $d.15
    __arm_cp.7_0
        0x20005028:    40108000    ...@    DCD    1074823168
    __arm_cp.7_1
        0x2000502c:    fffe00ff    ....    DCD    4294836479
    $t.7
    spifls_host_send_tx_fifo_data
        0x20005030:    b5f0        ..      PUSH     {r4-r7,lr}
        0x20005032:    4c0d        .L      LDR      r4,[pc,#52] ; [0x20005068] = 0x40108008
        0x20005034:    6863        ch      LDR      r3,[r4,#4]
        0x20005036:    07db        ..      LSLS     r3,r3,#31
        0x20005038:    d1fc        ..      BNE      0x20005034 ; spifls_host_send_tx_fifo_data + 4
        0x2000503a:    2501        .%      MOVS     r5,#1
        0x2000503c:    2900        .)      CMP      r1,#0
        0x2000503e:    462b        +F      MOV      r3,r5
        0x20005040:    d00f        ..      BEQ      0x20005062 ; spifls_host_send_tx_fifo_data + 50
        0x20005042:    462b        +F      MOV      r3,r5
        0x20005044:    7806        .x      LDRB     r6,[r0,#0]
        0x20005046:    6867        gh      LDR      r7,[r4,#4]
        0x20005048:    077f        ..      LSLS     r7,r7,#29
        0x2000504a:    d406        ..      BMI      0x2000505a ; spifls_host_send_tx_fifo_data + 42
        0x2000504c:    2a00        .*      CMP      r2,#0
        0x2000504e:    d002        ..      BEQ      0x20005056 ; spifls_host_send_tx_fifo_data + 38
        0x20005050:    2701        .'      MOVS     r7,#1
        0x20005052:    023f        ?.      LSLS     r7,r7,#8
        0x20005054:    19f6        ..      ADDS     r6,r6,r7
        0x20005056:    6026        &`      STR      r6,[r4,#0]
        0x20005058:    e000        ..      B        0x2000505c ; spifls_host_send_tx_fifo_data + 44
        0x2000505a:    2300        .#      MOVS     r3,#0
        0x2000505c:    1c40        @.      ADDS     r0,r0,#1
        0x2000505e:    1e49        I.      SUBS     r1,r1,#1
        0x20005060:    d1f0        ..      BNE      0x20005044 ; spifls_host_send_tx_fifo_data + 20
        0x20005062:    402b        +@      ANDS     r3,r3,r5
        0x20005064:    4618        .F      MOV      r0,r3
        0x20005066:    bdf0        ..      POP      {r4-r7,pc}
    $d.8
    __arm_cp.4_0
        0x20005068:    40108008    ...@    DCD    1074823176
    $t
    sys_clk_disable_dma
        0x2000506c:    2001        .       MOVS     r0,#1
        0x2000506e:    43c0        .C      MVNS     r0,r0
        0x20005070:    4918        .I      LDR      r1,[pc,#96] ; [0x200050d4] = 0x4010501c
        0x20005072:    680a        .h      LDR      r2,[r1,#0]
        0x20005074:    4002        .@      ANDS     r2,r2,r0
        0x20005076:    600a        .`      STR      r2,[r1,#0]
        0x20005078:    688a        .h      LDR      r2,[r1,#8]
        0x2000507a:    4002        .@      ANDS     r2,r2,r0
        0x2000507c:    608a        .`      STR      r2,[r1,#8]
        0x2000507e:    4770        pG      BX       lr
    sys_clk_disable_radar
        0x20005080:    4814        .H      LDR      r0,[pc,#80] ; [0x200050d4] = 0x4010501c
        0x20005082:    6801        .h      LDR      r1,[r0,#0]
        0x20005084:    4a03        .J      LDR      r2,[pc,#12] ; [0x20005094] = 0xfffffeff
        0x20005086:    4011        .@      ANDS     r1,r1,r2
        0x20005088:    6001        .`      STR      r1,[r0,#0]
        0x2000508a:    6881        .h      LDR      r1,[r0,#8]
        0x2000508c:    4011        .@      ANDS     r1,r1,r2
        0x2000508e:    6081        .`      STR      r1,[r0,#8]
        0x20005090:    4770        pG      BX       lr
        0x20005092:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.14_1
        0x20005094:    fffffeff    ....    DCD    4294967039
    $t
    sys_clk_enable_dma
        0x20005098:    480e        .H      LDR      r0,[pc,#56] ; [0x200050d4] = 0x4010501c
        0x2000509a:    6801        .h      LDR      r1,[r0,#0]
        0x2000509c:    2201        ."      MOVS     r2,#1
        0x2000509e:    4311        .C      ORRS     r1,r1,r2
        0x200050a0:    6001        .`      STR      r1,[r0,#0]
        0x200050a2:    6881        .h      LDR      r1,[r0,#8]
        0x200050a4:    4311        .C      ORRS     r1,r1,r2
        0x200050a6:    6081        .`      STR      r1,[r0,#8]
        0x200050a8:    4770        pG      BX       lr
        0x200050aa:    46c0        .F      MOV      r8,r8
    sys_clk_enable_dualtimer
        0x200050ac:    4819        .H      LDR      r0,[pc,#100] ; [0x20005114] = 0x40105020
        0x200050ae:    6801        .h      LDR      r1,[r0,#0]
        0x200050b0:    2220         "      MOVS     r2,#0x20
        0x200050b2:    4311        .C      ORRS     r1,r1,r2
        0x200050b4:    6001        .`      STR      r1,[r0,#0]
        0x200050b6:    6881        .h      LDR      r1,[r0,#8]
        0x200050b8:    4311        .C      ORRS     r1,r1,r2
        0x200050ba:    6081        .`      STR      r1,[r0,#8]
        0x200050bc:    4770        pG      BX       lr
        0x200050be:    46c0        .F      MOV      r8,r8
    sys_clk_enable_radar
        0x200050c0:    2001        .       MOVS     r0,#1
        0x200050c2:    0200        ..      LSLS     r0,r0,#8
        0x200050c4:    4903        .I      LDR      r1,[pc,#12] ; [0x200050d4] = 0x4010501c
        0x200050c6:    680a        .h      LDR      r2,[r1,#0]
        0x200050c8:    4302        .C      ORRS     r2,r2,r0
        0x200050ca:    600a        .`      STR      r2,[r1,#0]
        0x200050cc:    688a        .h      LDR      r2,[r1,#8]
        0x200050ce:    4302        .C      ORRS     r2,r2,r0
        0x200050d0:    608a        .`      STR      r2,[r1,#8]
        0x200050d2:    4770        pG      BX       lr
    $d
    __arm_cp.13_0
        0x200050d4:    4010501c    .P.@    DCD    1074810908
    $t
    sys_clk_enable_uart0
        0x200050d8:    480e        .H      LDR      r0,[pc,#56] ; [0x20005114] = 0x40105020
        0x200050da:    6801        .h      LDR      r1,[r0,#0]
        0x200050dc:    2240        @"      MOVS     r2,#0x40
        0x200050de:    4311        .C      ORRS     r1,r1,r2
        0x200050e0:    6001        .`      STR      r1,[r0,#0]
        0x200050e2:    6881        .h      LDR      r1,[r0,#8]
        0x200050e4:    4311        .C      ORRS     r1,r1,r2
        0x200050e6:    6081        .`      STR      r1,[r0,#8]
        0x200050e8:    4770        pG      BX       lr
        0x200050ea:    46c0        .F      MOV      r8,r8
    sys_clk_enable_uart1
        0x200050ec:    4809        .H      LDR      r0,[pc,#36] ; [0x20005114] = 0x40105020
        0x200050ee:    6801        .h      LDR      r1,[r0,#0]
        0x200050f0:    2280        ."      MOVS     r2,#0x80
        0x200050f2:    4311        .C      ORRS     r1,r1,r2
        0x200050f4:    6001        .`      STR      r1,[r0,#0]
        0x200050f6:    6881        .h      LDR      r1,[r0,#8]
        0x200050f8:    4311        .C      ORRS     r1,r1,r2
        0x200050fa:    6081        .`      STR      r1,[r0,#8]
        0x200050fc:    4770        pG      BX       lr
        0x200050fe:    46c0        .F      MOV      r8,r8
    sys_clk_enable_uart2
        0x20005100:    2001        .       MOVS     r0,#1
        0x20005102:    0200        ..      LSLS     r0,r0,#8
        0x20005104:    4903        .I      LDR      r1,[pc,#12] ; [0x20005114] = 0x40105020
        0x20005106:    680a        .h      LDR      r2,[r1,#0]
        0x20005108:    4302        .C      ORRS     r2,r2,r0
        0x2000510a:    600a        .`      STR      r2,[r1,#0]
        0x2000510c:    688a        .h      LDR      r2,[r1,#8]
        0x2000510e:    4302        .C      ORRS     r2,r2,r0
        0x20005110:    608a        .`      STR      r2,[r1,#8]
        0x20005112:    4770        pG      BX       lr
    $d
    __arm_cp.33_0
        0x20005114:    40105020     P.@    DCD    1074810912
    $t
    sys_clk_sdm_inv_set
        0x20005118:    4904        .I      LDR      r1,[pc,#16] ; [0x2000512c] = 0x40105004
        0x2000511a:    680a        .h      LDR      r2,[r1,#0]
        0x2000511c:    2308        .#      MOVS     r3,#8
        0x2000511e:    439a        .C      BICS     r2,r2,r3
        0x20005120:    07c0        ..      LSLS     r0,r0,#31
        0x20005122:    0f00        ..      LSRS     r0,r0,#28
        0x20005124:    1810        ..      ADDS     r0,r2,r0
        0x20005126:    6008        .`      STR      r0,[r1,#0]
        0x20005128:    4770        pG      BX       lr
        0x2000512a:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.11_0
        0x2000512c:    40105004    .P.@    DCD    1074810884
    $t
    timer_isr
        0x20005130:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x20005132:    00c4        ..      LSLS     r4,r0,#3
        0x20005134:    4d12        .M      LDR      r5,[pc,#72] ; [0x20005180] = 0x200058bc
        0x20005136:    5929        )Y      LDR      r1,[r5,r4]
        0x20005138:    2900        .)      CMP      r1,#0
        0x2000513a:    d001        ..      BEQ      0x20005140 ; timer_isr + 16
        0x2000513c:    2000        .       MOVS     r0,#0
        0x2000513e:    4788        .G      BLX      r1
        0x20005140:    1928        (.      ADDS     r0,r5,r4
        0x20005142:    6840        @h      LDR      r0,[r0,#4]
        0x20005144:    2101        .!      MOVS     r1,#1
        0x20005146:    60c1        .`      STR      r1,[r0,#0xc]
        0x20005148:    bdb0        ..      POP      {r4,r5,r7,pc}
        0x2000514a:    46c0        .F      MOV      r8,r8
    timer_start
        0x2000514c:    00c0        ..      LSLS     r0,r0,#3
        0x2000514e:    490c        .I      LDR      r1,[pc,#48] ; [0x20005180] = 0x200058bc
        0x20005150:    1808        ..      ADDS     r0,r1,r0
        0x20005152:    6840        @h      LDR      r0,[r0,#4]
        0x20005154:    6801        .h      LDR      r1,[r0,#0]
        0x20005156:    2201        ."      MOVS     r2,#1
        0x20005158:    430a        .C      ORRS     r2,r2,r1
        0x2000515a:    6002        .`      STR      r2,[r0,#0]
        0x2000515c:    4770        pG      BX       lr
        0x2000515e:    46c0        .F      MOV      r8,r8
    timer_stop
        0x20005160:    00c0        ..      LSLS     r0,r0,#3
        0x20005162:    4907        .I      LDR      r1,[pc,#28] ; [0x20005180] = 0x200058bc
        0x20005164:    1808        ..      ADDS     r0,r1,r0
        0x20005166:    6840        @h      LDR      r0,[r0,#4]
        0x20005168:    6801        .h      LDR      r1,[r0,#0]
        0x2000516a:    2201        ."      MOVS     r2,#1
        0x2000516c:    4391        .C      BICS     r1,r1,r2
        0x2000516e:    6001        .`      STR      r1,[r0,#0]
        0x20005170:    4770        pG      BX       lr
        0x20005172:    46c0        .F      MOV      r8,r8
    timer_value_set
        0x20005174:    00c0        ..      LSLS     r0,r0,#3
        0x20005176:    4a02        .J      LDR      r2,[pc,#8] ; [0x20005180] = 0x200058bc
        0x20005178:    1810        ..      ADDS     r0,r2,r0
        0x2000517a:    6840        @h      LDR      r0,[r0,#4]
        0x2000517c:    6041        A`      STR      r1,[r0,#4]
        0x2000517e:    4770        pG      BX       lr
    $d
    __arm_cp.6_0
        0x20005180:    200058bc    .X.     DCD    536893628
    $t
    uart_baudrate_set
        0x20005184:    b5f0        ..      PUSH     {r4-r7,lr}
        0x20005186:    b081        ..      SUB      sp,sp,#4
        0x20005188:    460c        .F      MOV      r4,r1
        0x2000518a:    0080        ..      LSLS     r0,r0,#2
        0x2000518c:    495e        ^I      LDR      r1,[pc,#376] ; [0x20005308] = 0x200056bc
        0x2000518e:    580e        .X      LDR      r6,[r1,r0]
        0x20005190:    f7fcfdc4    ....    BL       clk_mcu_get ; 0x20001d1c
        0x20005194:    68f1        .h      LDR      r1,[r6,#0xc]
        0x20005196:    2780        .'      MOVS     r7,#0x80
        0x20005198:    4339        9C      ORRS     r1,r1,r7
        0x2000519a:    60f1        .`      STR      r1,[r6,#0xc]
        0x2000519c:    0905        ..      LSRS     r5,r0,#4
        0x2000519e:    4628        (F      MOV      r0,r5
        0x200051a0:    4621        !F      MOV      r1,r4
        0x200051a2:    f7fcfae5    ....    BL       __aeabi_uidiv ; 0x20001770
        0x200051a6:    b2c1        ..      UXTB     r1,r0
        0x200051a8:    6031        1`      STR      r1,[r6,#0]
        0x200051aa:    0a01        ..      LSRS     r1,r0,#8
        0x200051ac:    6071        q`      STR      r1,[r6,#4]
        0x200051ae:    4360        `C      MULS     r0,r4,r0
        0x200051b0:    1a28        (.      SUBS     r0,r5,r0
        0x200051b2:    0180        ..      LSLS     r0,r0,#6
        0x200051b4:    4621        !F      MOV      r1,r4
        0x200051b6:    f7fcfadb    ....    BL       __aeabi_uidiv ; 0x20001770
        0x200051ba:    21c0        .!      MOVS     r1,#0xc0
        0x200051bc:    5070        pP      STR      r0,[r6,r1]
        0x200051be:    68f0        .h      LDR      r0,[r6,#0xc]
        0x200051c0:    43b8        .C      BICS     r0,r0,r7
        0x200051c2:    60f0        .`      STR      r0,[r6,#0xc]
        0x200051c4:    b001        ..      ADD      sp,sp,#4
        0x200051c6:    bdf0        ..      POP      {r4-r7,pc}
    uart_data_width_set
        0x200051c8:    2203        ."      MOVS     r2,#3
        0x200051ca:    4011        .@      ANDS     r1,r1,r2
        0x200051cc:    0080        ..      LSLS     r0,r0,#2
        0x200051ce:    4b4e        NK      LDR      r3,[pc,#312] ; [0x20005308] = 0x200056bc
        0x200051d0:    5818        .X      LDR      r0,[r3,r0]
        0x200051d2:    68c3        .h      LDR      r3,[r0,#0xc]
        0x200051d4:    4393        .C      BICS     r3,r3,r2
        0x200051d6:    1859        Y.      ADDS     r1,r3,r1
        0x200051d8:    60c1        .`      STR      r1,[r0,#0xc]
        0x200051da:    4770        pG      BX       lr
    uart_fifo_init
        0x200051dc:    0080        ..      LSLS     r0,r0,#2
        0x200051de:    4a4a        JJ      LDR      r2,[pc,#296] ; [0x20005308] = 0x200056bc
        0x200051e0:    5810        .X      LDR      r0,[r2,r0]
        0x200051e2:    7809        .x      LDRB     r1,[r1,#0]
        0x200051e4:    2201        ."      MOVS     r2,#1
        0x200051e6:    400a        .@      ANDS     r2,r2,r1
        0x200051e8:    00c9        ..      LSLS     r1,r1,#3
        0x200051ea:    1889        ..      ADDS     r1,r1,r2
        0x200051ec:    22f1        ."      MOVS     r2,#0xf1
        0x200051ee:    400a        .@      ANDS     r2,r2,r1
        0x200051f0:    6082        .`      STR      r2,[r0,#8]
        0x200051f2:    4770        pG      BX       lr
    uart_get_dr_addr
        0x200051f4:    0080        ..      LSLS     r0,r0,#2
        0x200051f6:    4944        DI      LDR      r1,[pc,#272] ; [0x20005308] = 0x200056bc
        0x200051f8:    5808        .X      LDR      r0,[r1,r0]
        0x200051fa:    4770        pG      BX       lr
    uart_isr
        0x200051fc:    b580        ..      PUSH     {r7,lr}
        0x200051fe:    b082        ..      SUB      sp,sp,#8
        0x20005200:    0081        ..      LSLS     r1,r0,#2
        0x20005202:    4a41        AJ      LDR      r2,[pc,#260] ; [0x20005308] = 0x200056bc
        0x20005204:    5851        QX      LDR      r1,[r2,r1]
        0x20005206:    688b        .h      LDR      r3,[r1,#8]
        0x20005208:    2200        ."      MOVS     r2,#0
        0x2000520a:    9201        ..      STR      r2,[sp,#4]
        0x2000520c:    220f        ."      MOVS     r2,#0xf
        0x2000520e:    401a        .@      ANDS     r2,r2,r3
        0x20005210:    2a0c        .*      CMP      r2,#0xc
        0x20005212:    d831        1.      BHI      0x20005278 ; uart_isr + 124
        0x20005214:    447a        zD      ADD      r2,r2,pc
        0x20005216:    7912        .y      LDRB     r2,[r2,#4]
        0x20005218:    0052        R.      LSLS     r2,r2,#1
        0x2000521a:    4497        .D      ADD      pc,pc,r2
    $d
        0x2000521c:    2d182d06    .-.-    DCD    756559110
        0x20005220:    231d2d0c    .-.#    DCD    589114636
        0x20005224:    2d2d2d2d    ----    DCD    757935405
        0x20005228:    0012        ..      DCW    18
    $t
        0x2000522a:    2118        .!      MOVS     r1,#0x18
        0x2000522c:    4341        AC      MULS     r1,r0,r1
        0x2000522e:    4813        .H      LDR      r0,[pc,#76] ; [0x2000527c] = 0x20005cd4
        0x20005230:    1840        @.      ADDS     r0,r0,r1
        0x20005232:    6900        .i      LDR      r0,[r0,#0x10]
        0x20005234:    e01d        ..      B        0x20005272 ; uart_isr + 118
        0x20005236:    2118        .!      MOVS     r1,#0x18
        0x20005238:    4341        AC      MULS     r1,r0,r1
        0x2000523a:    4810        .H      LDR      r0,[pc,#64] ; [0x2000527c] = 0x20005cd4
        0x2000523c:    1840        @.      ADDS     r0,r0,r1
        0x2000523e:    6840        @h      LDR      r0,[r0,#4]
        0x20005240:    e017        ..      B        0x20005272 ; uart_isr + 118
        0x20005242:    2118        .!      MOVS     r1,#0x18
        0x20005244:    4341        AC      MULS     r1,r0,r1
        0x20005246:    480d        .H      LDR      r0,[pc,#52] ; [0x2000527c] = 0x20005cd4
        0x20005248:    1840        @.      ADDS     r0,r0,r1
        0x2000524a:    6880        .h      LDR      r0,[r0,#8]
        0x2000524c:    e011        ..      B        0x20005272 ; uart_isr + 118
        0x2000524e:    2118        .!      MOVS     r1,#0x18
        0x20005250:    4341        AC      MULS     r1,r0,r1
        0x20005252:    480a        .H      LDR      r0,[pc,#40] ; [0x2000527c] = 0x20005cd4
        0x20005254:    5840        @X      LDR      r0,[r0,r1]
        0x20005256:    e00c        ..      B        0x20005272 ; uart_isr + 118
        0x20005258:    2118        .!      MOVS     r1,#0x18
        0x2000525a:    4341        AC      MULS     r1,r0,r1
        0x2000525c:    4807        .H      LDR      r0,[pc,#28] ; [0x2000527c] = 0x20005cd4
        0x2000525e:    1840        @.      ADDS     r0,r0,r1
        0x20005260:    68c0        .h      LDR      r0,[r0,#0xc]
        0x20005262:    e006        ..      B        0x20005272 ; uart_isr + 118
        0x20005264:    6fc9        .o      LDR      r1,[r1,#0x7c]
        0x20005266:    9101        ..      STR      r1,[sp,#4]
        0x20005268:    2118        .!      MOVS     r1,#0x18
        0x2000526a:    4341        AC      MULS     r1,r0,r1
        0x2000526c:    4803        .H      LDR      r0,[pc,#12] ; [0x2000527c] = 0x20005cd4
        0x2000526e:    1840        @.      ADDS     r0,r0,r1
        0x20005270:    6940        @i      LDR      r0,[r0,#0x14]
        0x20005272:    2800        .(      CMP      r0,#0
        0x20005274:    d000        ..      BEQ      0x20005278 ; uart_isr + 124
        0x20005276:    4780        .G      BLX      r0
        0x20005278:    b002        ..      ADD      sp,sp,#8
        0x2000527a:    bd80        ..      POP      {r7,pc}
    $d
    __arm_cp.14_1
        0x2000527c:    20005cd4    .\.     DCD    536894676
    $t
    uart_parity_set
        0x20005280:    0080        ..      LSLS     r0,r0,#2
        0x20005282:    4a21        !J      LDR      r2,[pc,#132] ; [0x20005308] = 0x200056bc
        0x20005284:    5810        .X      LDR      r0,[r2,r0]
        0x20005286:    68c2        .h      LDR      r2,[r0,#0xc]
        0x20005288:    2900        .)      CMP      r1,#0
        0x2000528a:    d003        ..      BEQ      0x20005294 ; uart_parity_set + 20
        0x2000528c:    2902        .)      CMP      r1,#2
        0x2000528e:    d106        ..      BNE      0x2000529e ; uart_parity_set + 30
        0x20005290:    2108        .!      MOVS     r1,#8
        0x20005292:    e002        ..      B        0x2000529a ; uart_parity_set + 26
        0x20005294:    2108        .!      MOVS     r1,#8
        0x20005296:    430a        .C      ORRS     r2,r2,r1
        0x20005298:    2110        .!      MOVS     r1,#0x10
        0x2000529a:    438a        .C      BICS     r2,r2,r1
        0x2000529c:    e001        ..      B        0x200052a2 ; uart_parity_set + 34
        0x2000529e:    2118        .!      MOVS     r1,#0x18
        0x200052a0:    430a        .C      ORRS     r2,r2,r1
        0x200052a2:    60c2        .`      STR      r2,[r0,#0xc]
        0x200052a4:    4770        pG      BX       lr
        0x200052a6:    46c0        .F      MOV      r8,r8
    uart_rx_fifo_clr
        0x200052a8:    0080        ..      LSLS     r0,r0,#2
        0x200052aa:    4917        .I      LDR      r1,[pc,#92] ; [0x20005308] = 0x200056bc
        0x200052ac:    5808        .X      LDR      r0,[r1,r0]
        0x200052ae:    2188        .!      MOVS     r1,#0x88
        0x200052b0:    5842        BX      LDR      r2,[r0,r1]
        0x200052b2:    2302        .#      MOVS     r3,#2
        0x200052b4:    4313        .C      ORRS     r3,r3,r2
        0x200052b6:    5043        CP      STR      r3,[r0,r1]
        0x200052b8:    4770        pG      BX       lr
        0x200052ba:    46c0        .F      MOV      r8,r8
    uart_send_byte
        0x200052bc:    0080        ..      LSLS     r0,r0,#2
        0x200052be:    4a12        .J      LDR      r2,[pc,#72] ; [0x20005308] = 0x200056bc
        0x200052c0:    5810        .X      LDR      r0,[r2,r0]
        0x200052c2:    6fc2        .o      LDR      r2,[r0,#0x7c]
        0x200052c4:    0792        ..      LSLS     r2,r2,#30
        0x200052c6:    d5fc        ..      BPL      0x200052c2 ; uart_send_byte + 6
        0x200052c8:    6001        .`      STR      r1,[r0,#0]
        0x200052ca:    4608        .F      MOV      r0,r1
        0x200052cc:    4770        pG      BX       lr
        0x200052ce:    46c0        .F      MOV      r8,r8
    uart_set_dma_mode
        0x200052d0:    0080        ..      LSLS     r0,r0,#2
        0x200052d2:    4a0d        .J      LDR      r2,[pc,#52] ; [0x20005308] = 0x200056bc
        0x200052d4:    5810        .X      LDR      r0,[r2,r0]
        0x200052d6:    2294        ."      MOVS     r2,#0x94
        0x200052d8:    5081        .P      STR      r1,[r0,r2]
        0x200052da:    4770        pG      BX       lr
    uart_stop_bits_set
        0x200052dc:    1e4a        J.      SUBS     r2,r1,#1
        0x200052de:    4191        .A      SBCS     r1,r1,r2
        0x200052e0:    0089        ..      LSLS     r1,r1,#2
        0x200052e2:    0080        ..      LSLS     r0,r0,#2
        0x200052e4:    4a08        .J      LDR      r2,[pc,#32] ; [0x20005308] = 0x200056bc
        0x200052e6:    5810        .X      LDR      r0,[r2,r0]
        0x200052e8:    68c2        .h      LDR      r2,[r0,#0xc]
        0x200052ea:    2304        .#      MOVS     r3,#4
        0x200052ec:    439a        .C      BICS     r2,r2,r3
        0x200052ee:    1851        Q.      ADDS     r1,r2,r1
        0x200052f0:    60c1        .`      STR      r1,[r0,#0xc]
        0x200052f2:    4770        pG      BX       lr
    uart_tx_fifo_clr
        0x200052f4:    0080        ..      LSLS     r0,r0,#2
        0x200052f6:    4904        .I      LDR      r1,[pc,#16] ; [0x20005308] = 0x200056bc
        0x200052f8:    5808        .X      LDR      r0,[r1,r0]
        0x200052fa:    2188        .!      MOVS     r1,#0x88
        0x200052fc:    5842        BX      LDR      r2,[r0,r1]
        0x200052fe:    2304        .#      MOVS     r3,#4
        0x20005300:    4313        .C      ORRS     r3,r3,r2
        0x20005302:    5043        CP      STR      r3,[r0,r1]
        0x20005304:    4770        pG      BX       lr
        0x20005306:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.16_0
        0x20005308:    200056bc    .V.     DCD    536893116
    $t
    wait_output_dma_done
        0x2000530c:    b510        ..      PUSH     {r4,lr}
        0x2000530e:    4c08        .L      LDR      r4,[pc,#32] ; [0x20005330] = 0x20005d78
        0x20005310:    6920         i      LDR      r0,[r4,#0x10]
        0x20005312:    f7fdfe35    ..5.    BL       hal_dma_get_state ; 0x20002f80
        0x20005316:    2802        .(      CMP      r0,#2
        0x20005318:    d103        ..      BNE      0x20005322 ; wait_output_dma_done + 22
        0x2000531a:    6920         i      LDR      r0,[r4,#0x10]
        0x2000531c:    2164        d!      MOVS     r1,#0x64
        0x2000531e:    f7fef893    ....    BL       hal_dma_poll_transfer ; 0x20003448
        0x20005322:    6920         i      LDR      r0,[r4,#0x10]
        0x20005324:    f7fdfe2c    ..,.    BL       hal_dma_get_state ; 0x20002f80
        0x20005328:    2801        .(      CMP      r0,#1
        0x2000532a:    d1fa        ..      BNE      0x20005322 ; wait_output_dma_done + 22
        0x2000532c:    bd10        ..      POP      {r4,pc}
        0x2000532e:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.1_0
        0x20005330:    20005d78    x].     DCD    536894840
    $t
    winCfgInit
        0x20005334:    b5f0        ..      PUSH     {r4-r7,lr}
        0x20005336:    2200        ."      MOVS     r2,#0
        0x20005338:    43d1        .C      MVNS     r1,r2
        0x2000533a:    2800        .(      CMP      r0,#0
        0x2000533c:    d024        $.      BEQ      0x20005388 ; winCfgInit + 84
        0x2000533e:    6846        Fh      LDR      r6,[r0,#4]
        0x20005340:    0b33        3.      LSRS     r3,r6,#12
        0x20005342:    4c12        .L      LDR      r4,[pc,#72] ; [0x2000538c] = 0x40011
        0x20005344:    42a3        .B      CMP      r3,r4
        0x20005346:    d11f        ..      BNE      0x20005388 ; winCfgInit + 84
        0x20005348:    7844        Dx      LDRB     r4,[r0,#1]
        0x2000534a:    2706        .'      MOVS     r7,#6
        0x2000534c:    2520         %      MOVS     r5,#0x20
        0x2000534e:    4b10        .K      LDR      r3,[pc,#64] ; [0x20005390] = 0x40010004
        0x20005350:    2c01        .,      CMP      r4,#1
        0x20005352:    d004        ..      BEQ      0x2000535e ; winCfgInit + 42
        0x20005354:    2c03        .,      CMP      r4,#3
        0x20005356:    d005        ..      BEQ      0x20005364 ; winCfgInit + 48
        0x20005358:    2c02        .,      CMP      r4,#2
        0x2000535a:    d115        ..      BNE      0x20005388 ; winCfgInit + 84
        0x2000535c:    1d1b        ..      ADDS     r3,r3,#4
        0x2000535e:    463c        <F      MOV      r4,r7
        0x20005360:    4f0c        .O      LDR      r7,[pc,#48] ; [0x20005394] = 0xfffe001f
        0x20005362:    e004        ..      B        0x2000536e ; winCfgInit + 58
        0x20005364:    2101        .!      MOVS     r1,#1
        0x20005366:    020d        ..      LSLS     r5,r1,#8
        0x20005368:    3310        .3      ADDS     r3,r3,#0x10
        0x2000536a:    2409        .$      MOVS     r4,#9
        0x2000536c:    4f0a        .O      LDR      r7,[pc,#40] ; [0x20005398] = 0xfff000ff
        0x2000536e:    0531        1.      LSLS     r1,r6,#20
        0x20005370:    0d49        I.      LSRS     r1,r1,#21
        0x20005372:    7800        .x      LDRB     r0,[r0,#0]
        0x20005374:    2800        .(      CMP      r0,#0
        0x20005376:    d100        ..      BNE      0x2000537a ; winCfgInit + 70
        0x20005378:    4605        .F      MOV      r5,r0
        0x2000537a:    6818        .h      LDR      r0,[r3,#0]
        0x2000537c:    4038        8@      ANDS     r0,r0,r7
        0x2000537e:    4328        (C      ORRS     r0,r0,r5
        0x20005380:    40a1        .@      LSLS     r1,r1,r4
        0x20005382:    4301        .C      ORRS     r1,r1,r0
        0x20005384:    6019        .`      STR      r1,[r3,#0]
        0x20005386:    4611        .F      MOV      r1,r2
        0x20005388:    4608        .F      MOV      r0,r1
        0x2000538a:    bdf0        ..      POP      {r4-r7,pc}
    $d
    __arm_cp.0_0
        0x2000538c:    00040011    ....    DCD    262161
    __arm_cp.0_1
        0x20005390:    40010004    ...@    DCD    1073807364
    __arm_cp.0_2
        0x20005394:    fffe001f    ....    DCD    4294836255
    __arm_cp.0_3
        0x20005398:    fff000ff    ....    DCD    4293918975
    $t
    write_data_frame_header
        0x2000539c:    b5f0        ..      PUSH     {r4-r7,lr}
        0x2000539e:    b083        ..      SUB      sp,sp,#0xc
        0x200053a0:    4604        .F      MOV      r4,r0
        0x200053a2:    2500        .%      MOVS     r5,#0
        0x200053a4:    72c5        .r      STRB     r5,[r0,#0xb]
        0x200053a6:    7285        .r      STRB     r5,[r0,#0xa]
        0x200053a8:    7245        Er      STRB     r5,[r0,#9]
        0x200053aa:    7205        .r      STRB     r5,[r0,#8]
        0x200053ac:    2008        .       MOVS     r0,#8
        0x200053ae:    71e0        .q      STRB     r0,[r4,#7]
        0x200053b0:    2046        F       MOVS     r0,#0x46
        0x200053b2:    71a0        .q      STRB     r0,[r4,#6]
        0x200053b4:    7165        eq      STRB     r5,[r4,#5]
        0x200053b6:    263c        <&      MOVS     r6,#0x3c
        0x200053b8:    7126        &q      STRB     r6,[r4,#4]
        0x200053ba:    9602        ..      STR      r6,[sp,#8]
        0x200053bc:    207f        .       MOVS     r0,#0x7f
        0x200053be:    7060        `p      STRB     r0,[r4,#1]
        0x200053c0:    20ff        .       MOVS     r0,#0xff
        0x200053c2:    7020         p      STRB     r0,[r4,#0]
        0x200053c4:    2119        .!      MOVS     r1,#0x19
        0x200053c6:    74a1        .t      STRB     r1,[r4,#0x12]
        0x200053c8:    7465        et      STRB     r5,[r4,#0x11]
        0x200053ca:    7420         t      STRB     r0,[r4,#0x10]
        0x200053cc:    2001        .       MOVS     r0,#1
        0x200053ce:    9001        ..      STR      r0,[sp,#4]
        0x200053d0:    73e0        .s      STRB     r0,[r4,#0xf]
        0x200053d2:    2702        .'      MOVS     r7,#2
        0x200053d4:    73a7        .s      STRB     r7,[r4,#0xe]
        0x200053d6:    7367        gs      STRB     r7,[r4,#0xd]
        0x200053d8:    7320         s      STRB     r0,[r4,#0xc]
        0x200053da:    2020                MOVS     r0,#0x20
        0x200053dc:    70e0        .p      STRB     r0,[r4,#3]
        0x200053de:    70a7        .p      STRB     r7,[r4,#2]
        0x200053e0:    4620         F      MOV      r0,r4
        0x200053e2:    3013        .0      ADDS     r0,r0,#0x13
        0x200053e4:    2121        !!      MOVS     r1,#0x21
        0x200053e6:    f7fcf9be    ....    BL       __aeabi_memclr ; 0x20001766
        0x200053ea:    2040        @       MOVS     r0,#0x40
        0x200053ec:    2180        .!      MOVS     r1,#0x80
        0x200053ee:    5421        !T      STRB     r1,[r4,r0]
        0x200053f0:    213e        >!      MOVS     r1,#0x3e
        0x200053f2:    5465        eT      STRB     r5,[r4,r1]
        0x200053f4:    55a5        .U      STRB     r5,[r4,r6]
        0x200053f6:    213a        :!      MOVS     r1,#0x3a
        0x200053f8:    5465        eT      STRB     r5,[r4,r1]
        0x200053fa:    2138        8!      MOVS     r1,#0x38
        0x200053fc:    5460        `T      STRB     r0,[r4,r1]
        0x200053fe:    2134        4!      MOVS     r1,#0x34
        0x20005400:    20c4        .       MOVS     r0,#0xc4
        0x20005402:    5460        `T      STRB     r0,[r4,r1]
        0x20005404:    4621        !F      MOV      r1,r4
        0x20005406:    3134        41      ADDS     r1,r1,#0x34
        0x20005408:    77cd        .w      STRB     r5,[r1,#0x1f]
        0x2000540a:    778d        .w      STRB     r5,[r1,#0x1e]
        0x2000540c:    774d        Mw      STRB     r5,[r1,#0x1d]
        0x2000540e:    2264        d"      MOVS     r2,#0x64
        0x20005410:    770a        .w      STRB     r2,[r1,#0x1c]
        0x20005412:    227d        }"      MOVS     r2,#0x7d
        0x20005414:    00d2        ..      LSLS     r2,r2,#3
        0x20005416:    0a13        ..      LSRS     r3,r2,#8
        0x20005418:    76cb        .v      STRB     r3,[r1,#0x1b]
        0x2000541a:    768a        .v      STRB     r2,[r1,#0x1a]
        0x2000541c:    764b        Kv      STRB     r3,[r1,#0x19]
        0x2000541e:    760a        .v      STRB     r2,[r1,#0x18]
        0x20005420:    2227        '"      MOVS     r2,#0x27
        0x20005422:    0192        ..      LSLS     r2,r2,#6
        0x20005424:    0a13        ..      LSRS     r3,r2,#8
        0x20005426:    75cb        .u      STRB     r3,[r1,#0x17]
        0x20005428:    758a        .u      STRB     r2,[r1,#0x16]
        0x2000542a:    754d        Mu      STRB     r5,[r1,#0x15]
        0x2000542c:    9e01        ..      LDR      r6,[sp,#4]
        0x2000542e:    750e        .u      STRB     r6,[r1,#0x14]
        0x20005430:    74cb        .t      STRB     r3,[r1,#0x13]
        0x20005432:    1d12        ..      ADDS     r2,r2,#4
        0x20005434:    748a        .t      STRB     r2,[r1,#0x12]
        0x20005436:    2255        U"      MOVS     r2,#0x55
        0x20005438:    744a        Jt      STRB     r2,[r1,#0x11]
        0x2000543a:    22f0        ."      MOVS     r2,#0xf0
        0x2000543c:    740a        .t      STRB     r2,[r1,#0x10]
        0x2000543e:    4622        "F      MOV      r2,r4
        0x20005440:    3240        @2      ADDS     r2,r2,#0x40
        0x20005442:    70d5        .p      STRB     r5,[r2,#3]
        0x20005444:    2398        .#      MOVS     r3,#0x98
        0x20005446:    7093        .p      STRB     r3,[r2,#2]
        0x20005448:    2396        .#      MOVS     r3,#0x96
        0x2000544a:    7053        Sp      STRB     r3,[r2,#1]
        0x2000544c:    4622        "F      MOV      r2,r4
        0x2000544e:    323e        >2      ADDS     r2,r2,#0x3e
        0x20005450:    7055        Up      STRB     r5,[r2,#1]
        0x20005452:    4622        "F      MOV      r2,r4
        0x20005454:    323c        <2      ADDS     r2,r2,#0x3c
        0x20005456:    7055        Up      STRB     r5,[r2,#1]
        0x20005458:    4622        "F      MOV      r2,r4
        0x2000545a:    323a        :2      ADDS     r2,r2,#0x3a
        0x2000545c:    7057        Wp      STRB     r7,[r2,#1]
        0x2000545e:    4622        "F      MOV      r2,r4
        0x20005460:    3238        82      ADDS     r2,r2,#0x38
        0x20005462:    7055        Up      STRB     r5,[r2,#1]
        0x20005464:    9a02        ..      LDR      r2,[sp,#8]
        0x20005466:    70ca        .p      STRB     r2,[r1,#3]
        0x20005468:    7088        .p      STRB     r0,[r1,#2]
        0x2000546a:    704a        Jp      STRB     r2,[r1,#1]
        0x2000546c:    7566        fu      STRB     r6,[r4,#0x15]
        0x2000546e:    b003        ..      ADD      sp,sp,#0xc
        0x20005470:    bdf0        ..      POP      {r4-r7,pc}
        0x20005472:    0000        ..      MOVS     r0,r0
    xtal_freq_get
        0x20005474:    4802        .H      LDR      r0,[pc,#8] ; [0x20005480] = 0x20005d25
        0x20005476:    7800        .x      LDRB     r0,[r0,#0]
        0x20005478:    0080        ..      LSLS     r0,r0,#2
        0x2000547a:    4902        .I      LDR      r1,[pc,#8] ; [0x20005484] = 0x200056a4
        0x2000547c:    5808        .X      LDR      r0,[r1,r0]
        0x2000547e:    4770        pG      BX       lr
    $d
    __arm_cp.3_0
        0x20005480:    20005d25    %].     DCD    536894757
    __arm_cp.3_1
        0x20005484:    200056a4    .V.     DCD    536893092
    $t
    $Ven$TT$L$$lbd_isr
        0x20005488:    b403        ..      PUSH     {r0,r1}
        0x2000548a:    4801        .H      LDR      r0,[pc,#4] ; [0x20005490] = 0x80002e1
        0x2000548c:    9001        ..      STR      r0,[sp,#4]
        0x2000548e:    bd01        ..      POP      {r0,pc}
    $d
        0x20005490:    080002e1    ....    DCD    134218465
    $t
    $Ven$TT$L$$pmu_mode_set
        0x20005494:    b403        ..      PUSH     {r0,r1}
        0x20005496:    4801        .H      LDR      r0,[pc,#4] ; [0x2000549c] = 0x80003ad
        0x20005498:    9001        ..      STR      r0,[sp,#4]
        0x2000549a:    bd01        ..      POP      {r0,pc}
    $d
        0x2000549c:    080003ad    ....    DCD    134218669
    $t
    $Ven$TT$L$$pmu_rf_pwr_off
        0x200054a0:    b403        ..      PUSH     {r0,r1}
        0x200054a2:    4801        .H      LDR      r0,[pc,#4] ; [0x200054a8] = 0x8000415
        0x200054a4:    9001        ..      STR      r0,[sp,#4]
        0x200054a6:    bd01        ..      POP      {r0,pc}
    $d
        0x200054a8:    08000415    ....    DCD    134218773
    $t
    $Ven$TT$L$$pmu_version_id_get
        0x200054ac:    b403        ..      PUSH     {r0,r1}
        0x200054ae:    4801        .H      LDR      r0,[pc,#4] ; [0x200054b4] = 0x8000449
        0x200054b0:    9001        ..      STR      r0,[sp,#4]
        0x200054b2:    bd01        ..      POP      {r0,pc}
    $d
        0x200054b4:    08000449    I...    DCD    134218825
    $t
    $Ven$TT$L$$pmu_rf_pwr_on
        0x200054b8:    b403        ..      PUSH     {r0,r1}
        0x200054ba:    4801        .H      LDR      r0,[pc,#4] ; [0x200054c0] = 0x8000421
        0x200054bc:    9001        ..      STR      r0,[sp,#4]
        0x200054be:    bd01        ..      POP      {r0,pc}
    $d
        0x200054c0:    08000421    !...    DCD    134218785
    $t
    $Ven$TT$L$$pmu_clk_dcdc_set
        0x200054c4:    b403        ..      PUSH     {r0,r1}
        0x200054c6:    4801        .H      LDR      r0,[pc,#4] ; [0x200054cc] = 0x8000341
        0x200054c8:    9001        ..      STR      r0,[sp,#4]
        0x200054ca:    bd01        ..      POP      {r0,pc}
    $d
        0x200054cc:    08000341    A...    DCD    134218561
    $t
    $Ven$TT$L$$pmu_set_dig_vcore
        0x200054d0:    b403        ..      PUSH     {r0,r1}
        0x200054d2:    4801        .H      LDR      r0,[pc,#4] ; [0x200054d8] = 0x8000431
        0x200054d4:    9001        ..      STR      r0,[sp,#4]
        0x200054d6:    bd01        ..      POP      {r0,pc}
    $d
        0x200054d8:    08000431    1...    DCD    134218801
    $t
    $Ven$TT$L$$pmu_mode_get
        0x200054dc:    b403        ..      PUSH     {r0,r1}
        0x200054de:    4801        .H      LDR      r0,[pc,#4] ; [0x200054e4] = 0x80003a5
        0x200054e0:    9001        ..      STR      r0,[sp,#4]
        0x200054e2:    bd01        ..      POP      {r0,pc}
    $d
        0x200054e4:    080003a5    ....    DCD    134218661
    $d.realdata
        0x200054e8:    40010000    ...@    DCD    1073807360
        0x200054ec:    40010008    ...@    DCD    1073807368
        0x200054f0:    4001000c    ...@    DCD    1073807372
        0x200054f4:    00070100    ....    DCD    459008
        0x200054f8:    00070007    ....    DCD    458759
        0x200054fc:    00000000    ....    DCD    0
        0x20005500:    00000000    ....    DCD    0
        0x20005504:    00000000    ....    DCD    0
        0x20005508:    00000000    ....    DCD    0
        0x2000550c:    00000000    ....    DCD    0
        0x20005510:    00000000    ....    DCD    0
        0x20005514:    00000000    ....    DCD    0
        0x20005518:    00000000    ....    DCD    0
        0x2000551c:    00000000    ....    DCD    0
        0x20005520:    00000000    ....    DCD    0
        0x20005524:    00000000    ....    DCD    0
        0x20005528:    00000000    ....    DCD    0
        0x2000552c:    00000000    ....    DCD    0
        0x20005530:    00000000    ....    DCD    0
        0x20005534:    00000000    ....    DCD    0
        0x20005538:    00000000    ....    DCD    0
        0x2000553c:    00000000    ....    DCD    0
        0x20005540:    00000000    ....    DCD    0
        0x20005544:    00000000    ....    DCD    0
        0x20005548:    00000000    ....    DCD    0
        0x2000554c:    00000000    ....    DCD    0
        0x20005550:    00000000    ....    DCD    0
        0x20005554:    00000000    ....    DCD    0
        0x20005558:    00000000    ....    DCD    0
        0x2000555c:    00000000    ....    DCD    0
        0x20005560:    00000000    ....    DCD    0
        0x20005564:    00000000    ....    DCD    0
        0x20005568:    00000000    ....    DCD    0
        0x2000556c:    00000000    ....    DCD    0
        0x20005570:    00000000    ....    DCD    0
        0x20005574:    00000000    ....    DCD    0
        0x20005578:    00000000    ....    DCD    0
        0x2000557c:    00000000    ....    DCD    0
        0x20005580:    00000000    ....    DCD    0
        0x20005584:    00000000    ....    DCD    0
        0x20005588:    00000000    ....    DCD    0
        0x2000558c:    00005dc8    .]..    DCD    24008
        0x20005590:    00000040    @...    DCD    64
        0x20005594:    00000004    ....    DCD    4
        0x20005598:    00000064    d...    DCD    100
        0x2000559c:    00000834    4...    DCD    2100
        0x200055a0:    0000048b    ....    DCD    1163
        0x200055a4:    00005dc8    .]..    DCD    24008
        0x200055a8:    00000040    @...    DCD    64
        0x200055ac:    00000004    ....    DCD    4
        0x200055b0:    000000c8    ....    DCD    200
        0x200055b4:    00000834    4...    DCD    2100
        0x200055b8:    000007a4    ....    DCD    1956
        0x200055bc:    00000000    ....    DCD    0
        0x200055c0:    00000000    ....    DCD    0
        0x200055c4:    00000000    ....    DCD    0
        0x200055c8:    00000000    ....    DCD    0
        0x200055cc:    00000001    ....    DCD    1
        0x200055d0:    00000002    ....    DCD    2
        0x200055d4:    00000000    ....    DCD    0
        0x200055d8:    00000000    ....    DCD    0
        0x200055dc:    00000000    ....    DCD    0
        0x200055e0:    00000000    ....    DCD    0
        0x200055e4:    00000000    ....    DCD    0
        0x200055e8:    00000000    ....    DCD    0
        0x200055ec:    00000000    ....    DCD    0
        0x200055f0:    00000000    ....    DCD    0
        0x200055f4:    00000000    ....    DCD    0
        0x200055f8:    00000000    ....    DCD    0
        0x200055fc:    00000000    ....    DCD    0
        0x20005600:    00000000    ....    DCD    0
        0x20005604:    00000000    ....    DCD    0
        0x20005608:    00000000    ....    DCD    0
        0x2000560c:    02020707    ....    DCD    33687303
        0x20005610:    00000001    ....    DCD    1
        0x20005614:    000c3500    .5..    DCD    800000
        0x20005618:    00000000    ....    DCD    0
        0x2000561c:    02020606    ....    DCD    33687046
        0x20005620:    00000001    ....    DCD    1
        0x20005624:    000c3500    .5..    DCD    800000
        0x20005628:    00000000    ....    DCD    0
        0x2000562c:    00000000    ....    DCD    0
        0x20005630:    00000000    ....    DCD    0
        0x20005634:    00000000    ....    DCD    0
        0x20005638:    00000000    ....    DCD    0
        0x2000563c:    00000000    ....    DCD    0
        0x20005640:    00000000    ....    DCD    0
        0x20005644:    00000000    ....    DCD    0
        0x20005648:    00000000    ....    DCD    0
        0x2000564c:    00000000    ....    DCD    0
        0x20005650:    00000000    ....    DCD    0
        0x20005654:    00000000    ....    DCD    0
        0x20005658:    00000000    ....    DCD    0
        0x2000565c:    00000000    ....    DCD    0
        0x20005660:    00000000    ....    DCD    0
        0x20005664:    00000000    ....    DCD    0
        0x20005668:    00000000    ....    DCD    0
        0x2000566c:    00000000    ....    DCD    0
        0x20005670:    00000000    ....    DCD    0
        0x20005674:    00000000    ....    DCD    0
        0x20005678:    00000000    ....    DCD    0
        0x2000567c:    00010000    ....    DCD    65536
        0x20005680:    000c3500    .5..    DCD    800000
        0x20005684:    00000201    ....    DCD    513
        0x20005688:    00000000    ....    DCD    0
        0x2000568c:    00000002    ....    DCD    2
        0x20005690:    02000000    ....    DCD    33554432
        0x20005694:    0000fa03    ....    DCD    64003
        0x20005698:    00000000    ....    DCD    0
        0x2000569c:    00000000    ....    DCD    0
    M_CHANNEL_BIT_SHIFT
        0x200056a0:    08040201    ....    DCD    134480385
    m_xtal_freq
        0x200056a4:    01e84800    .H..    DCD    32000000
        0x200056a8:    018cba80    ....    DCD    26000000
    stg_trim
        0x200056ac:    00101f08    ....    DCD    1056520
        0x200056b0:    00030006    ....    DCD    196614
    CHANNEL_OFFSET_TAB
        0x200056b4:    00580000    ..X.    DCD    5767168
        0x200056b8:    010800b0    ....    DCD    17301680
    m_uart_hwd
        0x200056bc:    40006000    .`.@    DCD    1073766400
        0x200056c0:    40007000    .p.@    DCD    1073770496
        0x200056c4:    40008000    ...@    DCD    1073774592
        0x200056c8:    445f5349    IS_D    DCD    1147097929
        0x200056cc:    415f414d    MA_A    DCD    1096761677
        0x200056d0:    5f524444    DDR_    DCD    1599226948
        0x200056d4:    5f434e49    INC_    DCD    1598246473
        0x200056d8:    45505954    TYPE    DCD    1162893652
        0x200056dc:    6d646828    (hdm    DCD    1835296808
        0x200056e0:    693e2d61    a->i    DCD    1765682529
        0x200056e4:    2e74696e    nit.    DCD    779381102
        0x200056e8:    746e6f63    cont    DCD    1953394531
        0x200056ec:    2e6c6f72    rol.    DCD    778858354
        0x200056f0:    5f637273    src_    DCD    1600352883
        0x200056f4:    72646461    addr    DCD    1919181921
        0x200056f8:    636e695f    _inc    DCD    1668180319
        0x200056fc:    53490029    ).IS    DCD    1397293097
        0x20005700:    414d445f    _DMA    DCD    1095582815
        0x20005704:    4444415f    _ADD    DCD    1145323871
        0x20005708:    4e495f52    R_IN    DCD    1313431378
        0x2000570c:    59545f43    C_TY    DCD    1498701635
        0x20005710:    68284550    PE(h    DCD    1747469648
        0x20005714:    2d616d64    dma-    DCD    761359716
        0x20005718:    696e693e    >ini    DCD    1768843582
        0x2000571c:    6f632e74    t.co    DCD    1868770932
        0x20005720:    6f72746e    ntro    DCD    1869771886
        0x20005724:    73642e6c    l.ds    DCD    1935945324
        0x20005728:    64615f74    t_ad    DCD    1684103028
        0x2000572c:    695f7264    dr_i    DCD    1767862884
        0x20005730:    0029636e    nc).    DCD    2712430
        0x20005734:    445f5349    IS_D    DCD    1147097929
        0x20005738:    545f414d    MA_T    DCD    1415528781
        0x2000573c:    49575f52    R_WI    DCD    1230462802
        0x20005740:    28485444    DTH(    DCD    675828804
        0x20005744:    616d6468    hdma    DCD    1634559080
        0x20005748:    6e693e2d    ->in    DCD    1852390957
        0x2000574c:    632e7469    it.c    DCD    1663988841
        0x20005750:    72746e6f    ontr    DCD    1920233071
        0x20005754:    732e6c6f    ol.s    DCD    1932422255
        0x20005758:    745f6372    rc_t    DCD    1952408434
        0x2000575c:    69775f72    r_wi    DCD    1769430898
        0x20005760:    29687464    dth)    DCD    694711396
        0x20005764:    5f534900    .IS_    DCD    1599293696
        0x20005768:    5f414d44    DMA_    DCD    1598115140
        0x2000576c:    575f5254    TR_W    DCD    1465864788
        0x20005770:    48544449    IDTH    DCD    1213482057
        0x20005774:    6d646828    (hdm    DCD    1835296808
        0x20005778:    693e2d61    a->i    DCD    1765682529
        0x2000577c:    2e74696e    nit.    DCD    779381102
        0x20005780:    746e6f63    cont    DCD    1953394531
        0x20005784:    2e6c6f72    rol.    DCD    778858354
        0x20005788:    5f747364    dst_    DCD    1601467236
        0x2000578c:    775f7274    tr_w    DCD    2002743924
        0x20005790:    68746469    idth    DCD    1752458345
        0x20005794:    53490029    ).IS    DCD    1397293097
        0x20005798:    414d445f    _DMA    DCD    1095582815
        0x2000579c:    4352535f    _SRC    DCD    1129468767
        0x200057a0:    5441475f    _GAT    DCD    1413564255
        0x200057a4:    5f524548    HER_    DCD    1599227208
        0x200057a8:    45544e49    INTE    DCD    1163152969
        0x200057ac:    4c415652    RVAL    DCD    1279350354
        0x200057b0:    6d646828    (hdm    DCD    1835296808
        0x200057b4:    693e2d61    a->i    DCD    1765682529
        0x200057b8:    2e74696e    nit.    DCD    779381102
        0x200057bc:    5f637273    src_    DCD    1600352883
        0x200057c0:    68746167    gath    DCD    1752457575
        0x200057c4:    695f7265    er_i    DCD    1767862885
        0x200057c8:    7265746e    nter    DCD    1919251566
        0x200057cc:    296c6176    val)    DCD    694968694
        0x200057d0:    5f534900    .IS_    DCD    1599293696
        0x200057d4:    5f414d44    DMA_    DCD    1598115140
        0x200057d8:    5f545344    DST_    DCD    1599361860
        0x200057dc:    54414353    SCAT    DCD    1413563219
        0x200057e0:    5f524554    TER_    DCD    1599227220
        0x200057e4:    45544e49    INTE    DCD    1163152969
        0x200057e8:    4c415652    RVAL    DCD    1279350354
        0x200057ec:    6d646828    (hdm    DCD    1835296808
        0x200057f0:    693e2d61    a->i    DCD    1765682529
        0x200057f4:    2e74696e    nit.    DCD    779381102
        0x200057f8:    5f747364    dst_    DCD    1601467236
        0x200057fc:    74616373    scat    DCD    1952539507
        0x20005800:    5f726574    ter_    DCD    1601332596
        0x20005804:    65746e69    inte    DCD    1702129257
        0x20005808:    6c617672    rval    DCD    1818326642
        0x2000580c:    53490029    ).IS    DCD    1397293097
        0x20005810:    414d445f    _DMA    DCD    1095582815
        0x20005814:    4352535f    _SRC    DCD    1129468767
        0x20005818:    5441475f    _GAT    DCD    1413564255
        0x2000581c:    5f524548    HER_    DCD    1599227208
        0x20005820:    28544e43    CNT(    DCD    676613699
        0x20005824:    616d6468    hdma    DCD    1634559080
        0x20005828:    6e693e2d    ->in    DCD    1852390957
        0x2000582c:    732e7469    it.s    DCD    1932424297
        0x20005830:    675f6372    rc_g    DCD    1734304626
        0x20005834:    65687461    athe    DCD    1701344353
        0x20005838:    6e635f72    r_cn    DCD    1852006258
        0x2000583c:    49002974    t).I    DCD    1224747380
        0x20005840:    4d445f53    S_DM    DCD    1296326483
        0x20005844:    53445f41    A_DS    DCD    1396989761
        0x20005848:    43535f54    T_SC    DCD    1129537364
        0x2000584c:    45545441    ATTE    DCD    1163154497
        0x20005850:    4e435f52    R_CN    DCD    1313038162
        0x20005854:    64682854    T(hd    DCD    1684547668
        0x20005858:    3e2d616d    ma->    DCD    1043161453
        0x2000585c:    74696e69    init    DCD    1953066601
        0x20005860:    7473642e    .dst    DCD    1953719342
        0x20005864:    6163735f    _sca    DCD    1633907551
        0x20005868:    72657474    tter    DCD    1919251572
        0x2000586c:    746e635f    _cnt    DCD    1953391455
        0x20005870:    61680029    ).ha    DCD    1634205737
        0x20005874:    6d645f6c    l_dm    DCD    1835294572
        0x20005878:    6e695f61    a_in    DCD    1852399457
        0x2000587c:    00007469    it..    DCD    29801

** Section #4 'RW_RAM' (SHT_PROGBITS) [SHF_ALLOC + SHF_WRITE]
    Size   : 104 bytes (alignment 4)
    Address: 0x20005880


** Section #5 'RW_RAM' (SHT_NOBITS) [SHF_ALLOC + SHF_WRITE]
    Size   : 1200 bytes (alignment 8)
    Address: 0x200058e8


** Section #6 'ARM_LIB_HEAP' (SHT_NOBITS) [SHF_ALLOC + SHF_WRITE]
    Size   : 4096 bytes (alignment 8)
    Address: 0x2000f000


** Section #7 'RADAR_RAM' (SHT_PROGBITS) [SHF_ALLOC + SHF_WRITE]
    Size   : 1036 bytes (alignment 32)
    Address: 0x20010000


** Section #8 '.debug_abbrev' (SHT_PROGBITS)
    Size   : 14491 bytes


** Section #9 '.debug_frame' (SHT_PROGBITS)
    Size   : 13868 bytes


** Section #10 '.debug_info' (SHT_PROGBITS)
    Size   : 90785 bytes


** Section #11 '.debug_line' (SHT_PROGBITS)
    Size   : 45194 bytes


** Section #12 '.debug_loc' (SHT_PROGBITS)
    Size   : 46416 bytes


** Section #13 '.debug_ranges' (SHT_PROGBITS)
    Size   : 6000 bytes


** Section #14 '.debug_str' (SHT_PROGBITS)
    Size   : 78919 bytes


** Section #15 '.symtab' (SHT_SYMTAB)
    Size   : 19824 bytes (alignment 4)
    String table #16 '.strtab'
    Last local symbol no. 845


** Section #16 '.strtab' (SHT_STRTAB)
    Size   : 13364 bytes


** Section #17 '.note' (SHT_NOTE)
    Size   : 44 bytes (alignment 4)


** Section #18 '.comment' (SHT_PROGBITS)
    Size   : 1712 bytes


** Section #19 '.shstrtab' (SHT_STRTAB)
    Size   : 196 bytes


