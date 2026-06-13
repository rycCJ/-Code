
========================================================================

** ELF Header Information

    File Name: E:\Designed\Airtouching\AT2410\at2410_sdk_v0.6.1_beta_20260320\examples\dpu\rawdata\cw_rf_test\mdk\out\cw_rf_test.axf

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
    Section header entries: 20

    Program header offset: 276476 (0x000437fc)
    Section header offset: 276508 (0x0004381c)

    Section header string table index: 19

========================================================================

** Program header #0 (PT_LOAD) [PF_X + PF_W + PF_R + PF_ARM_ENTRY]
    Size : 44056 bytes (18820 bytes in file)
    Virtual address: 0x08000100 (Alignment 32)


========================================================================

** Section #1 'ER_IROM1' (SHT_PROGBITS) [SHF_ALLOC + SHF_EXECINSTR]
    Size   : 17172 bytes (alignment 4)
    Address: 0x08000100

    $d.realdata
    RESET
    __Vectors
        0x08000100:    200018e8    ...     DCD    536877288
        0x08000104:    080002bd    ....    DCD    134218429
        0x08000108:    08001373    s...    DCD    134222707
        0x0800010c:    080002c9    ....    DCD    134218441
        0x08000110:    00000000    ....    DCD    0
        0x08000114:    00000000    ....    DCD    0
        0x08000118:    00000000    ....    DCD    0
        0x0800011c:    00000000    ....    DCD    0
        0x08000120:    00000000    ....    DCD    0
        0x08000124:    00000000    ....    DCD    0
        0x08000128:    00000000    ....    DCD    0
        0x0800012c:    08001383    ....    DCD    134222723
        0x08000130:    00000000    ....    DCD    0
        0x08000134:    00000000    ....    DCD    0
        0x08000138:    08001375    u...    DCD    134222709
        0x0800013c:    20001039    9..     DCD    536875065
        0x08000140:    080013cd    ....    DCD    134222797
        0x08000144:    080013d7    ....    DCD    134222807
        0x08000148:    080013e1    ....    DCD    134222817
        0x0800014c:    080013eb    ....    DCD    134222827
        0x08000150:    0800130b    ....    DCD    134222603
        0x08000154:    080013f5    ....    DCD    134222837
        0x08000158:    080013ff    ....    DCD    134222847
        0x0800015c:    08001409    ....    DCD    134222857
        0x08000160:    0800137f    ....    DCD    134222719
        0x08000164:    08001381    ....    DCD    134222721
        0x08000168:    08001361    a...    DCD    134222689
        0x0800016c:    08001359    Y...    DCD    134222681
        0x08000170:    080002d1    ....    DCD    134218449
        0x08000174:    08001309    ....    DCD    134222601
        0x08000178:    08001377    w...    DCD    134222711
        0x0800017c:    080002d1    ....    DCD    134218449
        0x08000180:    080002d1    ....    DCD    134218449
        0x08000184:    08001363    c...    DCD    134222691
        0x08000188:    080002d1    ....    DCD    134218449
        0x0800018c:    08001301    ....    DCD    134222593
        0x08000190:    080002d1    ....    DCD    134218449
        0x08000194:    080002d1    ....    DCD    134218449
        0x08000198:    0800136b    k...    DCD    134222699
        0x0800019c:    080002d1    ....    DCD    134218449
        0x080001a0:    08001313    ....    DCD    134222611
        0x080001a4:    0800131d    ....    DCD    134222621
        0x080001a8:    08001327    '...    DCD    134222631
        0x080001ac:    08001331    1...    DCD    134222641
        0x080001b0:    0800133b    ;...    DCD    134222651
        0x080001b4:    08001345    E...    DCD    134222661
        0x080001b8:    0800134f    O...    DCD    134222671
        0x080001bc:    080012ff    ....    DCD    134222591
    $t
    !!!main
    __Vectors_End
    __main
        0x080001c0:    f000f802    ....    BL       __scatterload ; 0x80001c8
        0x080001c4:    f000f84d    ..M.    BL       __rt_entry ; 0x8000262
    !!!scatter
    __scatterload
    __scatterload_rt2
    __scatterload_rt2_thumb_only
        0x080001c8:    a00c        ..      ADR      r0,{pc}+0x34 ; 0x80001fc
        0x080001ca:    c830        0.      LDM      r0!,{r4,r5}
        0x080001cc:    3808        .8      SUBS     r0,r0,#8
        0x080001ce:    1824        $.      ADDS     r4,r4,r0
        0x080001d0:    182d        -.      ADDS     r5,r5,r0
        0x080001d2:    1e67        g.      SUBS     r7,r4,#1
        0x080001d4:    46a2        .F      MOV      r10,r4
        0x080001d6:    46ab        .F      MOV      r11,r5
    __scatterload_null
        0x080001d8:    4654        TF      MOV      r4,r10
        0x080001da:    465d        ]F      MOV      r5,r11
        0x080001dc:    42ac        .B      CMP      r4,r5
        0x080001de:    d101        ..      BNE      0x80001e4 ; __scatterload_null + 12
        0x080001e0:    f000f83f    ..?.    BL       __rt_entry ; 0x8000262
        0x080001e4:    467e        ~F      MOV      r6,pc
        0x080001e6:    3e0f        .>      SUBS     r6,r6,#0xf
        0x080001e8:    46b6        .F      MOV      lr,r6
        0x080001ea:    cc0f        ..      LDM      r4!,{r0-r3}
        0x080001ec:    2601        .&      MOVS     r6,#1
        0x080001ee:    4233        3B      TST      r3,r6
        0x080001f0:    d000        ..      BEQ      0x80001f4 ; __scatterload_null + 28
        0x080001f2:    1afb        ..      SUBS     r3,r7,r3
        0x080001f4:    4333        3C      ORRS     r3,r3,r6
        0x080001f6:    46a2        .F      MOV      r10,r4
        0x080001f8:    46ab        .F      MOV      r11,r5
        0x080001fa:    4718        .G      BX       r3
    $d
        0x080001fc:    000041d8    .A..    DCD    16856
        0x08000200:    00004218    .B..    DCD    16920
    $t
    !!handler_copy
    __scatterload_copy
        0x08000204:    3a10        .:      SUBS     r2,r2,#0x10
        0x08000206:    d302        ..      BCC      0x800020e ; __scatterload_copy + 10
        0x08000208:    c878        x.      LDM      r0!,{r3-r6}
        0x0800020a:    c178        x.      STM      r1!,{r3-r6}
        0x0800020c:    d8fa        ..      BHI      __scatterload_copy ; 0x8000204
        0x0800020e:    0752        R.      LSLS     r2,r2,#29
        0x08000210:    d301        ..      BCC      0x8000216 ; __scatterload_copy + 18
        0x08000212:    c830        0.      LDM      r0!,{r4,r5}
        0x08000214:    c130        0.      STM      r1!,{r4,r5}
        0x08000216:    d501        ..      BPL      0x800021c ; __scatterload_copy + 24
        0x08000218:    6804        .h      LDR      r4,[r0,#0]
        0x0800021a:    600c        .`      STR      r4,[r1,#0]
        0x0800021c:    4770        pG      BX       lr
        0x0800021e:    0000        ..      MOVS     r0,r0
    !!handler_zi
    __scatterload_zeroinit
        0x08000220:    2300        .#      MOVS     r3,#0
        0x08000222:    2400        .$      MOVS     r4,#0
        0x08000224:    2500        .%      MOVS     r5,#0
        0x08000226:    2600        .&      MOVS     r6,#0
        0x08000228:    3a10        .:      SUBS     r2,r2,#0x10
        0x0800022a:    d301        ..      BCC      0x8000230 ; __scatterload_zeroinit + 16
        0x0800022c:    c178        x.      STM      r1!,{r3-r6}
        0x0800022e:    d8fb        ..      BHI      0x8000228 ; __scatterload_zeroinit + 8
        0x08000230:    0752        R.      LSLS     r2,r2,#29
        0x08000232:    d300        ..      BCC      0x8000236 ; __scatterload_zeroinit + 22
        0x08000234:    c130        0.      STM      r1!,{r4,r5}
        0x08000236:    d500        ..      BPL      0x800023a ; __scatterload_zeroinit + 26
        0x08000238:    600b        .`      STR      r3,[r1,#0]
        0x0800023a:    4770        pG      BX       lr
    .ARM.Collect$$_printf_percent$$00000000
    _printf_percent
        0x0800023c:    b510        ..      PUSH     {r4,lr}
    .ARM.Collect$$_printf_percent$$00000009
    _printf_d
        0x0800023e:    2964        d)      CMP      r1,#0x64
        0x08000240:    d102        ..      BNE      _printf_s ; 0x8000248
        0x08000242:    f000f8dd    ....    BL       _printf_int_dec ; 0x8000400
        0x08000246:    bd10        ..      POP      {r4,pc}
    .ARM.Collect$$_printf_percent$$00000014
    _printf_s
        0x08000248:    2973        s)      CMP      r1,#0x73
        0x0800024a:    d102        ..      BNE      _printf_percent_end ; 0x8000252
        0x0800024c:    f000ffee    ....    BL       _printf_string ; 0x800122c
        0x08000250:    bd10        ..      POP      {r4,pc}
    .ARM.Collect$$_printf_percent$$00000017
    _printf_percent_end
        0x08000252:    2000        .       MOVS     r0,#0
        0x08000254:    bd10        ..      POP      {r4,pc}
    .ARM.Collect$$libinit$$00000000
    __rt_lib_init
        0x08000256:    b51f        ..      PUSH     {r0-r4,lr}
    .ARM.Collect$$libinit$$00000002
    .ARM.Collect$$libinit$$00000004
    .ARM.Collect$$libinit$$0000000A
    .ARM.Collect$$libinit$$0000000C
    .ARM.Collect$$libinit$$0000000D
    __rt_lib_init_fp_1
    __rt_lib_init_heap_1
    __rt_lib_init_preinit_1
    __rt_lib_init_rand_2
    __rt_lib_init_user_alloc_1
        0x08000258:    f000f934    ..4.    BL       _rand_init ; 0x80004c4
    .ARM.Collect$$libinit$$0000000E
    .ARM.Collect$$libinit$$00000011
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
    .ARM.Collect$$libinit$$0000002C
    .ARM.Collect$$libinit$$0000002E
    .ARM.Collect$$libinit$$00000030
    .ARM.Collect$$libinit$$00000032
    .ARM.Collect$$libinit$$00000033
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
        0x0800025c:    bd1f        ..      POP      {r0-r4,pc}
    .ARM.Collect$$libshutdown$$00000000
    __rt_lib_shutdown
        0x0800025e:    b510        ..      PUSH     {r4,lr}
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
        0x08000260:    bd10        ..      POP      {r4,pc}
    .ARM.Collect$$rtentry$$00000000
    .ARM.Collect$$rtentry$$00000002
    .ARM.Collect$$rtentry$$00000007
    __rt_entry
    __rt_entry_presh_1
    __rt_entry_sh
        0x08000262:    4804        .H      LDR      r0,__lit__00000000 ; [0x8000274] = 0x20001000
        0x08000264:    4685        .F      MOV      sp,r0
    .ARM.Collect$$rtentry$$00000009
    .ARM.Collect$$rtentry$$0000000A
    __rt_entry_li
    __rt_entry_postsh_1
        0x08000266:    f7fffff6    ....    BL       __rt_lib_init ; 0x8000256
    .ARM.Collect$$rtentry$$0000000C
    .ARM.Collect$$rtentry$$0000000D
    __rt_entry_main
    __rt_entry_postli_1
        0x0800026a:    f002fcb7    ....    BL       main ; 0x8002bdc
        0x0800026e:    f001f821    ..!.    BL       exit ; 0x80012b4
        0x08000272:    0000        ..      MOVS     r0,r0
    $d
    .ARM.Collect$$rtentry$$00002718
    __lit__00000000
        0x08000274:    20001000    ...     DCD    536875008
    $t
    .ARM.Collect$$rtexit$$00000000
    __rt_exit
        0x08000278:    b403        ..      PUSH     {r0,r1}
    .ARM.Collect$$rtexit$$00000002
    .ARM.Collect$$rtexit$$00000003
    __rt_exit_ls
    __rt_exit_prels_1
        0x0800027a:    f7fffff0    ....    BL       __rt_lib_shutdown ; 0x800025e
    .ARM.Collect$$rtexit$$00000004
    __rt_exit_exit
        0x0800027e:    bc03        ..      POP      {r0,r1}
        0x08000280:    f001f8c7    ....    BL       _sys_exit ; 0x8001412
    .emb_text
    __aeabi_memcpy4
    __aeabi_memcpy8
        0x08000284:    b570        p.      PUSH     {r4-r6,lr}
        0x08000286:    4605        .F      MOV      r5,r0
        0x08000288:    460c        .F      MOV      r4,r1
        0x0800028a:    4616        .F      MOV      r6,r2
        0x0800028c:    e002        ..      B        0x8000294 ; __aeabi_memcpy4 + 16
        0x0800028e:    cc0f        ..      LDM      r4!,{r0-r3}
        0x08000290:    c50f        ..      STM      r5!,{r0-r3}
        0x08000292:    3e10        .>      SUBS     r6,r6,#0x10
        0x08000294:    2e10        ..      CMP      r6,#0x10
        0x08000296:    d2fa        ..      BCS      0x800028e ; __aeabi_memcpy4 + 10
        0x08000298:    2e08        ..      CMP      r6,#8
        0x0800029a:    d302        ..      BCC      0x80002a2 ; __aeabi_memcpy4 + 30
        0x0800029c:    cc03        ..      LDM      r4!,{r0,r1}
        0x0800029e:    c503        ..      STM      r5!,{r0,r1}
        0x080002a0:    3e08        .>      SUBS     r6,r6,#8
        0x080002a2:    2e04        ..      CMP      r6,#4
        0x080002a4:    d307        ..      BCC      0x80002b6 ; __aeabi_memcpy4 + 50
        0x080002a6:    cc01        ..      LDM      r4!,{r0}
        0x080002a8:    c501        ..      STM      r5!,{r0}
        0x080002aa:    1f36        6.      SUBS     r6,r6,#4
        0x080002ac:    e003        ..      B        0x80002b6 ; __aeabi_memcpy4 + 50
        0x080002ae:    7821        !x      LDRB     r1,[r4,#0]
        0x080002b0:    7029        )p      STRB     r1,[r5,#0]
        0x080002b2:    1c64        d.      ADDS     r4,r4,#1
        0x080002b4:    1c6d        m.      ADDS     r5,r5,#1
        0x080002b6:    1e76        v.      SUBS     r6,r6,#1
        0x080002b8:    d2f9        ..      BCS      0x80002ae ; __aeabi_memcpy4 + 42
        0x080002ba:    bd70        p.      POP      {r4-r6,pc}
    .text
    Reset_Handler
        0x080002bc:    b672        r.      CPSID    i
        0x080002be:    4808        .H      LDR      r0,[pc,#32] ; [0x80002e0] = 0x8001385
        0x080002c0:    4780        .G      BLX      r0
        0x080002c2:    4808        .H      LDR      r0,[pc,#32] ; [0x80002e4] = 0x80001c1
        0x080002c4:    4700        .G      BX       r0
        0x080002c6:    e7fe        ..      B        0x80002c6 ; Reset_Handler + 10
    HardFault_Handler
        0x080002c8:    e7fe        ..      B        HardFault_Handler ; 0x80002c8
        0x080002ca:    e7fe        ..      B        0x80002ca ; HardFault_Handler + 2
        0x080002cc:    e7fe        ..      B        0x80002cc ; HardFault_Handler + 4
        0x080002ce:    e7fe        ..      B        0x80002ce ; HardFault_Handler + 6
    AFC_PLL_Handler
    BOR_Handler
    CACHE_Handler
    EFUSE_Handler
    LIGHT_Handler
    PLL_Handler
    RC_CAL_Handler
        0x080002d0:    e7fe        ..      B        AFC_PLL_Handler ; 0x80002d0
    $d
        0x080002d2:    0000        ..      DCW    0
    $t
    __user_initial_stackheap
        0x080002d4:    4804        .H      LDR      r0,[pc,#16] ; [0x80002e8] = 0x200018e8
        0x080002d6:    4905        .I      LDR      r1,[pc,#20] ; [0x80002ec] = 0x200018e8
        0x080002d8:    4a03        .J      LDR      r2,[pc,#12] ; [0x80002e8] = 0x200018e8
        0x080002da:    4b04        .K      LDR      r3,[pc,#16] ; [0x80002ec] = 0x200018e8
        0x080002dc:    4770        pG      BX       lr
    $d
        0x080002de:    0000        ..      DCW    0
        0x080002e0:    08001385    ....    DCD    134222725
        0x080002e4:    080001c1    ....    DCD    134218177
        0x080002e8:    200018e8    ...     DCD    536877288
        0x080002ec:    200018e8    ...     DCD    536877288
    $t
    .text
    __use_no_semihosting
        0x080002f0:    4770        pG      BX       lr
    .text
    __aeabi_lmul
    _ll_mul
        0x080002f2:    4343        CC      MULS     r3,r0,r3
        0x080002f4:    4351        QC      MULS     r1,r2,r1
        0x080002f6:    b530        0.      PUSH     {r4,r5,lr}
        0x080002f8:    185c        \.      ADDS     r4,r3,r1
        0x080002fa:    0c01        ..      LSRS     r1,r0,#16
        0x080002fc:    0c13        ..      LSRS     r3,r2,#16
        0x080002fe:    460d        .F      MOV      r5,r1
        0x08000300:    b292        ..      UXTH     r2,r2
        0x08000302:    435d        ]C      MULS     r5,r3,r5
        0x08000304:    b280        ..      UXTH     r0,r0
        0x08000306:    4351        QC      MULS     r1,r2,r1
        0x08000308:    192c        ,.      ADDS     r4,r5,r4
        0x0800030a:    4605        .F      MOV      r5,r0
        0x0800030c:    4355        UC      MULS     r5,r2,r5
        0x0800030e:    0c0a        ..      LSRS     r2,r1,#16
        0x08000310:    0409        ..      LSLS     r1,r1,#16
        0x08000312:    194d        M.      ADDS     r5,r1,r5
        0x08000314:    4162        bA      ADCS     r2,r2,r4
        0x08000316:    4358        XC      MULS     r0,r3,r0
        0x08000318:    0c01        ..      LSRS     r1,r0,#16
        0x0800031a:    0400        ..      LSLS     r0,r0,#16
        0x0800031c:    1940        @.      ADDS     r0,r0,r5
        0x0800031e:    4151        QA      ADCS     r1,r1,r2
        0x08000320:    bd30        0.      POP      {r4,r5,pc}
        0x08000322:    0000        ..      MOVS     r0,r0
    .text
    __2printf
        0x08000324:    b40f        ..      PUSH     {r0-r3}
        0x08000326:    4905        .I      LDR      r1,[pc,#20] ; [0x800033c] = 0x200016b4
        0x08000328:    b510        ..      PUSH     {r4,lr}
        0x0800032a:    aa03        ..      ADD      r2,sp,#0xc
        0x0800032c:    9802        ..      LDR      r0,[sp,#8]
        0x0800032e:    f000ff81    ....    BL       _printf_char_file ; 0x8001234
        0x08000332:    bc10        ..      POP      {r4}
        0x08000334:    bc08        ..      POP      {r3}
        0x08000336:    b004        ..      ADD      sp,sp,#0x10
        0x08000338:    4718        .G      BX       r3
    $d
        0x0800033a:    0000        ..      DCW    0
        0x0800033c:    200016b4    ...     DCD    536876724
    $t
    .text
    __printf
        0x08000340:    b5f8        ..      PUSH     {r3-r7,lr}
        0x08000342:    460e        .F      MOV      r6,r1
        0x08000344:    4604        .F      MOV      r4,r0
        0x08000346:    2000        .       MOVS     r0,#0
        0x08000348:    6220         b      STR      r0,[r4,#0x20]
        0x0800034a:    4620         F      MOV      r0,r4
        0x0800034c:    68e1        .h      LDR      r1,[r4,#0xc]
        0x0800034e:    4788        .G      BLX      r1
        0x08000350:    2800        .(      CMP      r0,#0
        0x08000352:    d029        ).      BEQ      0x80003a8 ; __printf + 104
        0x08000354:    2825        %(      CMP      r0,#0x25
        0x08000356:    d002        ..      BEQ      0x800035e ; __printf + 30
        0x08000358:    6862        bh      LDR      r2,[r4,#4]
        0x0800035a:    68a1        .h      LDR      r1,[r4,#8]
        0x0800035c:    e020         .      B        0x80003a0 ; __printf + 96
        0x0800035e:    68e1        .h      LDR      r1,[r4,#0xc]
        0x08000360:    4620         F      MOV      r0,r4
        0x08000362:    2700        .'      MOVS     r7,#0
        0x08000364:    4788        .G      BLX      r1
        0x08000366:    0005        ..      MOVS     r5,r0
        0x08000368:    d01e        ..      BEQ      0x80003a8 ; __printf + 104
        0x0800036a:    4628        (F      MOV      r0,r5
        0x0800036c:    3841        A8      SUBS     r0,r0,#0x41
        0x0800036e:    2819        .(      CMP      r0,#0x19
        0x08000370:    d802        ..      BHI      0x8000378 ; __printf + 56
        0x08000372:    2701        .'      MOVS     r7,#1
        0x08000374:    02ff        ..      LSLS     r7,r7,#11
        0x08000376:    3520         5      ADDS     r5,r5,#0x20
        0x08000378:    4632        2F      MOV      r2,r6
        0x0800037a:    4620         F      MOV      r0,r4
        0x0800037c:    6027        '`      STR      r7,[r4,#0]
        0x0800037e:    4629        )F      MOV      r1,r5
        0x08000380:    f7ffff5c    ..\.    BL       _printf_percent ; 0x800023c
        0x08000384:    2800        .(      CMP      r0,#0
        0x08000386:    d008        ..      BEQ      0x800039a ; __printf + 90
        0x08000388:    2801        .(      CMP      r0,#1
        0x0800038a:    d004        ..      BEQ      0x8000396 ; __printf + 86
        0x0800038c:    1df6        ..      ADDS     r6,r6,#7
        0x0800038e:    08f6        ..      LSRS     r6,r6,#3
        0x08000390:    00f6        ..      LSLS     r6,r6,#3
        0x08000392:    3608        .6      ADDS     r6,r6,#8
        0x08000394:    e7d9        ..      B        0x800034a ; __printf + 10
        0x08000396:    1d36        6.      ADDS     r6,r6,#4
        0x08000398:    e7d7        ..      B        0x800034a ; __printf + 10
        0x0800039a:    6862        bh      LDR      r2,[r4,#4]
        0x0800039c:    4628        (F      MOV      r0,r5
        0x0800039e:    68a1        .h      LDR      r1,[r4,#8]
        0x080003a0:    4790        .G      BLX      r2
        0x080003a2:    6a20         j      LDR      r0,[r4,#0x20]
        0x080003a4:    1c40        @.      ADDS     r0,r0,#1
        0x080003a6:    e7cf        ..      B        0x8000348 ; __printf + 8
        0x080003a8:    6a20         j      LDR      r0,[r4,#0x20]
        0x080003aa:    bdf8        ..      POP      {r3-r7,pc}
    .text
    _printf_str
        0x080003ac:    b570        p.      PUSH     {r4-r6,lr}
        0x080003ae:    460c        .F      MOV      r4,r1
        0x080003b0:    4605        .F      MOV      r5,r0
        0x080003b2:    2a01        .*      CMP      r2,#1
        0x080003b4:    d005        ..      BEQ      0x80003c2 ; _printf_str + 22
        0x080003b6:    7828        (x      LDRB     r0,[r5,#0]
        0x080003b8:    0680        ..      LSLS     r0,r0,#26
        0x080003ba:    d500        ..      BPL      0x80003be ; _printf_str + 18
        0x080003bc:    69ea        .i      LDR      r2,[r5,#0x1c]
        0x080003be:    2300        .#      MOVS     r3,#0
        0x080003c0:    e002        ..      B        0x80003c8 ; _printf_str + 28
        0x080003c2:    2301        .#      MOVS     r3,#1
        0x080003c4:    e005        ..      B        0x80003d2 ; _printf_str + 38
        0x080003c6:    1c5b        [.      ADDS     r3,r3,#1
        0x080003c8:    4293        .B      CMP      r3,r2
        0x080003ca:    d202        ..      BCS      0x80003d2 ; _printf_str + 38
        0x080003cc:    5ce0        .\      LDRB     r0,[r4,r3]
        0x080003ce:    2800        .(      CMP      r0,#0
        0x080003d0:    d1f9        ..      BNE      0x80003c6 ; _printf_str + 26
        0x080003d2:    69a8        .i      LDR      r0,[r5,#0x18]
        0x080003d4:    18e6        ..      ADDS     r6,r4,r3
        0x080003d6:    1ac0        ..      SUBS     r0,r0,r3
        0x080003d8:    61a8        .a      STR      r0,[r5,#0x18]
        0x080003da:    6a28        (j      LDR      r0,[r5,#0x20]
        0x080003dc:    18c0        ..      ADDS     r0,r0,r3
        0x080003de:    6228        (b      STR      r0,[r5,#0x20]
        0x080003e0:    4628        (F      MOV      r0,r5
        0x080003e2:    46c0        .F      MOV      r8,r8
        0x080003e4:    46c0        .F      MOV      r8,r8
        0x080003e6:    e004        ..      B        0x80003f2 ; _printf_str + 70
        0x080003e8:    686a        jh      LDR      r2,[r5,#4]
        0x080003ea:    7820         x      LDRB     r0,[r4,#0]
        0x080003ec:    68a9        .h      LDR      r1,[r5,#8]
        0x080003ee:    1c64        d.      ADDS     r4,r4,#1
        0x080003f0:    4790        .G      BLX      r2
        0x080003f2:    42b4        .B      CMP      r4,r6
        0x080003f4:    d3f8        ..      BCC      0x80003e8 ; _printf_str + 60
        0x080003f6:    4628        (F      MOV      r0,r5
        0x080003f8:    46c0        .F      MOV      r8,r8
        0x080003fa:    46c0        .F      MOV      r8,r8
        0x080003fc:    bd70        p.      POP      {r4-r6,pc}
        0x080003fe:    0000        ..      MOVS     r0,r0
    .text
    _printf_int_dec
        0x08000400:    b5f7        ..      PUSH     {r0-r2,r4-r7,lr}
        0x08000402:    2500        .%      MOVS     r5,#0
        0x08000404:    2975        u)      CMP      r1,#0x75
        0x08000406:    6810        .h      LDR      r0,[r2,#0]
        0x08000408:    9900        ..      LDR      r1,[sp,#0]
        0x0800040a:    a614        ..      ADR      r6,{pc}+0x52 ; 0x800045c
        0x0800040c:    d011        ..      BEQ      0x8000432 ; _printf_int_dec + 50
        0x0800040e:    46c0        .F      MOV      r8,r8
        0x08000410:    46c0        .F      MOV      r8,r8
        0x08000412:    2800        .(      CMP      r0,#0
        0x08000414:    da02        ..      BGE      0x800041c ; _printf_int_dec + 28
        0x08000416:    4240        @B      RSBS     r0,r0,#0
        0x08000418:    a611        ..      ADR      r6,{pc}+0x48 ; 0x8000460
        0x0800041a:    e008        ..      B        0x800042e ; _printf_int_dec + 46
        0x0800041c:    9900        ..      LDR      r1,[sp,#0]
        0x0800041e:    6809        .h      LDR      r1,[r1,#0]
        0x08000420:    078a        ..      LSLS     r2,r1,#30
        0x08000422:    d501        ..      BPL      0x8000428 ; _printf_int_dec + 40
        0x08000424:    a60f        ..      ADR      r6,{pc}+0x40 ; 0x8000464
        0x08000426:    e002        ..      B        0x800042e ; _printf_int_dec + 46
        0x08000428:    0749        I.      LSLS     r1,r1,#29
        0x0800042a:    d504        ..      BPL      0x8000436 ; _printf_int_dec + 54
        0x0800042c:    a60e        ..      ADR      r6,{pc}+0x3c ; 0x8000468
        0x0800042e:    2501        .%      MOVS     r5,#1
        0x08000430:    e001        ..      B        0x8000436 ; _printf_int_dec + 54
        0x08000432:    46c0        .F      MOV      r8,r8
        0x08000434:    46c0        .F      MOV      r8,r8
        0x08000436:    9f00        ..      LDR      r7,[sp,#0]
        0x08000438:    2400        .$      MOVS     r4,#0
        0x0800043a:    3724        $7      ADDS     r7,r7,#0x24
        0x0800043c:    e004        ..      B        0x8000448 ; _printf_int_dec + 72
        0x0800043e:    f000ff0d    ....    BL       __rt_udiv10 ; 0x800125c
        0x08000442:    3130        01      ADDS     r1,r1,#0x30
        0x08000444:    5539        9U      STRB     r1,[r7,r4]
        0x08000446:    1c64        d.      ADDS     r4,r4,#1
        0x08000448:    2800        .(      CMP      r0,#0
        0x0800044a:    d1f8        ..      BNE      0x800043e ; _printf_int_dec + 62
        0x0800044c:    462b        +F      MOV      r3,r5
        0x0800044e:    4632        2F      MOV      r2,r6
        0x08000450:    4621        !F      MOV      r1,r4
        0x08000452:    9800        ..      LDR      r0,[sp,#0]
        0x08000454:    f000fe7f    ....    BL       _printf_int_common ; 0x8001156
        0x08000458:    bdfe        ..      POP      {r1-r7,pc}
    $d
        0x0800045a:    0000        ..      DCW    0
        0x0800045c:    00000000    ....    DCD    0
        0x08000460:    0000002d    -...    DCD    45
        0x08000464:    0000002b    +...    DCD    43
        0x08000468:    00000020     ...    DCD    32
    $t
    .text
    puts
        0x0800046c:    b510        ..      PUSH     {r4,lr}
        0x0800046e:    4604        .F      MOV      r4,r0
        0x08000470:    e003        ..      B        0x800047a ; puts + 14
        0x08000472:    f001fe93    ....    BL       fputc ; 0x800219c
        0x08000476:    1c40        @.      ADDS     r0,r0,#1
        0x08000478:    d008        ..      BEQ      0x800048c ; puts + 32
        0x0800047a:    7820         x      LDRB     r0,[r4,#0]
        0x0800047c:    4905        .I      LDR      r1,[pc,#20] ; [0x8000494] = 0x200016b4
        0x0800047e:    1c64        d.      ADDS     r4,r4,#1
        0x08000480:    2800        .(      CMP      r0,#0
        0x08000482:    d1f6        ..      BNE      0x8000472 ; puts + 6
        0x08000484:    200a        .       MOVS     r0,#0xa
        0x08000486:    f001fe89    ....    BL       fputc ; 0x800219c
        0x0800048a:    bd10        ..      POP      {r4,pc}
        0x0800048c:    2000        .       MOVS     r0,#0
        0x0800048e:    43c0        .C      MVNS     r0,r0
        0x08000490:    bd10        ..      POP      {r4,pc}
    $d
        0x08000492:    0000        ..      DCW    0
        0x08000494:    200016b4    ...     DCD    536876724
    $t
    .text
    srand
        0x08000498:    4a0b        .J      LDR      r2,[pc,#44] ; [0x80004c8] = 0x2000164c
        0x0800049a:    b530        0.      PUSH     {r4,r5,lr}
        0x0800049c:    4611        .F      MOV      r1,r2
        0x0800049e:    4c0b        .L      LDR      r4,[pc,#44] ; [0x80004cc] = 0x66d619e1
        0x080004a0:    3160        `1      ADDS     r1,r1,#0x60
        0x080004a2:    460b        .F      MOV      r3,r1
        0x080004a4:    3bdc        .;      SUBS     r3,r3,#0xdc
        0x080004a6:    c10c        ..      STM      r1!,{r2,r3}
        0x080004a8:    2137        7!      MOVS     r1,#0x37
        0x080004aa:    e006        ..      B        0x80004ba ; srand + 34
        0x080004ac:    0c02        ..      LSRS     r2,r0,#16
        0x080004ae:    008d        ..      LSLS     r5,r1,#2
        0x080004b0:    1812        ..      ADDS     r2,r2,r0
        0x080004b2:    515a        ZQ      STR      r2,[r3,r5]
        0x080004b4:    4a06        .J      LDR      r2,[pc,#24] ; [0x80004d0] = 0x10dcd
        0x080004b6:    4350        PC      MULS     r0,r2,r0
        0x080004b8:    1900        ..      ADDS     r0,r0,r4
        0x080004ba:    460a        .F      MOV      r2,r1
        0x080004bc:    1e49        I.      SUBS     r1,r1,#1
        0x080004be:    2a00        .*      CMP      r2,#0
        0x080004c0:    dcf4        ..      BGT      0x80004ac ; srand + 20
        0x080004c2:    bd30        0.      POP      {r4,r5,pc}
    _rand_init
        0x080004c4:    2001        .       MOVS     r0,#1
        0x080004c6:    e7e7        ..      B        srand ; 0x8000498
    $d
        0x080004c8:    2000164c    L..     DCD    536876620
        0x080004cc:    66d619e1    ...f    DCD    1725307361
        0x080004d0:    00010dcd    ....    DCD    69069
    $t
    .text
    __aeabi_memcpy
    __rt_memcpy
        0x080004d4:    b5f8        ..      PUSH     {r3-r7,lr}
        0x080004d6:    2a04        .*      CMP      r2,#4
        0x080004d8:    d32c        ,.      BCC      0x8000534 ; __aeabi_memcpy + 96
        0x080004da:    0783        ..      LSLS     r3,r0,#30
        0x080004dc:    d012        ..      BEQ      0x8000504 ; __aeabi_memcpy + 48
        0x080004de:    780b        .x      LDRB     r3,[r1,#0]
        0x080004e0:    1c49        I.      ADDS     r1,r1,#1
        0x080004e2:    7003        .p      STRB     r3,[r0,#0]
        0x080004e4:    1c40        @.      ADDS     r0,r0,#1
        0x080004e6:    1e52        R.      SUBS     r2,r2,#1
        0x080004e8:    0783        ..      LSLS     r3,r0,#30
        0x080004ea:    d00b        ..      BEQ      0x8000504 ; __aeabi_memcpy + 48
        0x080004ec:    780b        .x      LDRB     r3,[r1,#0]
        0x080004ee:    1c49        I.      ADDS     r1,r1,#1
        0x080004f0:    7003        .p      STRB     r3,[r0,#0]
        0x080004f2:    1c40        @.      ADDS     r0,r0,#1
        0x080004f4:    1e52        R.      SUBS     r2,r2,#1
        0x080004f6:    0783        ..      LSLS     r3,r0,#30
        0x080004f8:    d004        ..      BEQ      0x8000504 ; __aeabi_memcpy + 48
        0x080004fa:    780b        .x      LDRB     r3,[r1,#0]
        0x080004fc:    1c49        I.      ADDS     r1,r1,#1
        0x080004fe:    7003        .p      STRB     r3,[r0,#0]
        0x08000500:    1c40        @.      ADDS     r0,r0,#1
        0x08000502:    1e52        R.      SUBS     r2,r2,#1
        0x08000504:    078b        ..      LSLS     r3,r1,#30
        0x08000506:    0f9b        ..      LSRS     r3,r3,#30
        0x08000508:    d005        ..      BEQ      0x8000516 ; __aeabi_memcpy + 66
        0x0800050a:    1ac9        ..      SUBS     r1,r1,r3
        0x0800050c:    00df        ..      LSLS     r7,r3,#3
        0x0800050e:    2320         #      MOVS     r3,#0x20
        0x08000510:    1bde        ..      SUBS     r6,r3,r7
        0x08000512:    c908        ..      LDM      r1!,{r3}
        0x08000514:    e00a        ..      B        0x800052c ; __aeabi_memcpy + 88
        0x08000516:    f7fffeb5    ....    BL       __aeabi_memcpy4 ; 0x8000284
        0x0800051a:    bdf8        ..      POP      {r3-r7,pc}
        0x0800051c:    461d        .F      MOV      r5,r3
        0x0800051e:    c908        ..      LDM      r1!,{r3}
        0x08000520:    40fd        .@      LSRS     r5,r5,r7
        0x08000522:    461c        .F      MOV      r4,r3
        0x08000524:    40b4        .@      LSLS     r4,r4,r6
        0x08000526:    432c        ,C      ORRS     r4,r4,r5
        0x08000528:    c010        ..      STM      r0!,{r4}
        0x0800052a:    1f12        ..      SUBS     r2,r2,#4
        0x0800052c:    2a04        .*      CMP      r2,#4
        0x0800052e:    d2f5        ..      BCS      0x800051c ; __aeabi_memcpy + 72
        0x08000530:    08f3        ..      LSRS     r3,r6,#3
        0x08000532:    1ac9        ..      SUBS     r1,r1,r3
        0x08000534:    1e52        R.      SUBS     r2,r2,#1
        0x08000536:    d4f0        ..      BMI      0x800051a ; __aeabi_memcpy + 70
        0x08000538:    780b        .x      LDRB     r3,[r1,#0]
        0x0800053a:    1c49        I.      ADDS     r1,r1,#1
        0x0800053c:    7003        .p      STRB     r3,[r0,#0]
        0x0800053e:    1c40        @.      ADDS     r0,r0,#1
        0x08000540:    1e52        R.      SUBS     r2,r2,#1
        0x08000542:    d4ea        ..      BMI      0x800051a ; __aeabi_memcpy + 70
        0x08000544:    780b        .x      LDRB     r3,[r1,#0]
        0x08000546:    1c49        I.      ADDS     r1,r1,#1
        0x08000548:    7003        .p      STRB     r3,[r0,#0]
        0x0800054a:    1c40        @.      ADDS     r0,r0,#1
        0x0800054c:    2a01        .*      CMP      r2,#1
        0x0800054e:    d4e4        ..      BMI      0x800051a ; __aeabi_memcpy + 70
        0x08000550:    7809        .x      LDRB     r1,[r1,#0]
        0x08000552:    7001        .p      STRB     r1,[r0,#0]
        0x08000554:    bdf8        ..      POP      {r3-r7,pc}
        0x08000556:    0000        ..      MOVS     r0,r0
    .text
    __aeabi_uidiv
    __aeabi_uidivmod
        0x08000558:    2200        ."      MOVS     r2,#0
        0x0800055a:    0903        ..      LSRS     r3,r0,#4
        0x0800055c:    428b        .B      CMP      r3,r1
        0x0800055e:    d32c        ,.      BCC      0x80005ba ; __aeabi_idiv + 78
        0x08000560:    0a03        ..      LSRS     r3,r0,#8
        0x08000562:    428b        .B      CMP      r3,r1
        0x08000564:    d311        ..      BCC      0x800058a ; __aeabi_idiv + 30
        0x08000566:    2300        .#      MOVS     r3,#0
        0x08000568:    469c        .F      MOV      r12,r3
        0x0800056a:    e04e        N.      B        0x800060a ; __aeabi_idiv + 158
    __aeabi_idiv
    __aeabi_idivmod
        0x0800056c:    4603        .F      MOV      r3,r0
        0x0800056e:    430b        .C      ORRS     r3,r3,r1
        0x08000570:    d43c        <.      BMI      0x80005ec ; __aeabi_idiv + 128
        0x08000572:    2200        ."      MOVS     r2,#0
        0x08000574:    0843        C.      LSRS     r3,r0,#1
        0x08000576:    428b        .B      CMP      r3,r1
        0x08000578:    d331        1.      BCC      0x80005de ; __aeabi_idiv + 114
        0x0800057a:    0903        ..      LSRS     r3,r0,#4
        0x0800057c:    428b        .B      CMP      r3,r1
        0x0800057e:    d31c        ..      BCC      0x80005ba ; __aeabi_idiv + 78
        0x08000580:    0a03        ..      LSRS     r3,r0,#8
        0x08000582:    428b        .B      CMP      r3,r1
        0x08000584:    d301        ..      BCC      0x800058a ; __aeabi_idiv + 30
        0x08000586:    4694        .F      MOV      r12,r2
        0x08000588:    e03f        ?.      B        0x800060a ; __aeabi_idiv + 158
        0x0800058a:    09c3        ..      LSRS     r3,r0,#7
        0x0800058c:    428b        .B      CMP      r3,r1
        0x0800058e:    d301        ..      BCC      0x8000594 ; __aeabi_idiv + 40
        0x08000590:    01cb        ..      LSLS     r3,r1,#7
        0x08000592:    1ac0        ..      SUBS     r0,r0,r3
        0x08000594:    4152        RA      ADCS     r2,r2,r2
        0x08000596:    0983        ..      LSRS     r3,r0,#6
        0x08000598:    428b        .B      CMP      r3,r1
        0x0800059a:    d301        ..      BCC      0x80005a0 ; __aeabi_idiv + 52
        0x0800059c:    018b        ..      LSLS     r3,r1,#6
        0x0800059e:    1ac0        ..      SUBS     r0,r0,r3
        0x080005a0:    4152        RA      ADCS     r2,r2,r2
        0x080005a2:    0943        C.      LSRS     r3,r0,#5
        0x080005a4:    428b        .B      CMP      r3,r1
        0x080005a6:    d301        ..      BCC      0x80005ac ; __aeabi_idiv + 64
        0x080005a8:    014b        K.      LSLS     r3,r1,#5
        0x080005aa:    1ac0        ..      SUBS     r0,r0,r3
        0x080005ac:    4152        RA      ADCS     r2,r2,r2
        0x080005ae:    0903        ..      LSRS     r3,r0,#4
        0x080005b0:    428b        .B      CMP      r3,r1
        0x080005b2:    d301        ..      BCC      0x80005b8 ; __aeabi_idiv + 76
        0x080005b4:    010b        ..      LSLS     r3,r1,#4
        0x080005b6:    1ac0        ..      SUBS     r0,r0,r3
        0x080005b8:    4152        RA      ADCS     r2,r2,r2
        0x080005ba:    08c3        ..      LSRS     r3,r0,#3
        0x080005bc:    428b        .B      CMP      r3,r1
        0x080005be:    d301        ..      BCC      0x80005c4 ; __aeabi_idiv + 88
        0x080005c0:    00cb        ..      LSLS     r3,r1,#3
        0x080005c2:    1ac0        ..      SUBS     r0,r0,r3
        0x080005c4:    4152        RA      ADCS     r2,r2,r2
        0x080005c6:    0883        ..      LSRS     r3,r0,#2
        0x080005c8:    428b        .B      CMP      r3,r1
        0x080005ca:    d301        ..      BCC      0x80005d0 ; __aeabi_idiv + 100
        0x080005cc:    008b        ..      LSLS     r3,r1,#2
        0x080005ce:    1ac0        ..      SUBS     r0,r0,r3
        0x080005d0:    4152        RA      ADCS     r2,r2,r2
        0x080005d2:    0843        C.      LSRS     r3,r0,#1
        0x080005d4:    428b        .B      CMP      r3,r1
        0x080005d6:    d301        ..      BCC      0x80005dc ; __aeabi_idiv + 112
        0x080005d8:    004b        K.      LSLS     r3,r1,#1
        0x080005da:    1ac0        ..      SUBS     r0,r0,r3
        0x080005dc:    4152        RA      ADCS     r2,r2,r2
        0x080005de:    1a41        A.      SUBS     r1,r0,r1
        0x080005e0:    d200        ..      BCS      0x80005e4 ; __aeabi_idiv + 120
        0x080005e2:    4601        .F      MOV      r1,r0
        0x080005e4:    4152        RA      ADCS     r2,r2,r2
        0x080005e6:    4610        .F      MOV      r0,r2
        0x080005e8:    4770        pG      BX       lr
        0x080005ea:    e05d        ].      B        0x80006a8 ; __aeabi_idiv + 316
        0x080005ec:    0fca        ..      LSRS     r2,r1,#31
        0x080005ee:    d000        ..      BEQ      0x80005f2 ; __aeabi_idiv + 134
        0x080005f0:    4249        IB      RSBS     r1,r1,#0
        0x080005f2:    1003        ..      ASRS     r3,r0,#32
        0x080005f4:    d300        ..      BCC      0x80005f8 ; __aeabi_idiv + 140
        0x080005f6:    4240        @B      RSBS     r0,r0,#0
        0x080005f8:    4053        S@      EORS     r3,r3,r2
        0x080005fa:    469c        .F      MOV      r12,r3
        0x080005fc:    2200        ."      MOVS     r2,#0
        0x080005fe:    0903        ..      LSRS     r3,r0,#4
        0x08000600:    428b        .B      CMP      r3,r1
        0x08000602:    d32d        -.      BCC      0x8000660 ; __aeabi_idiv + 244
        0x08000604:    0a03        ..      LSRS     r3,r0,#8
        0x08000606:    428b        .B      CMP      r3,r1
        0x08000608:    d312        ..      BCC      0x8000630 ; __aeabi_idiv + 196
        0x0800060a:    0189        ..      LSLS     r1,r1,#6
        0x0800060c:    22fc        ."      MOVS     r2,#0xfc
        0x0800060e:    ba12        ..      REV      r2,r2
        0x08000610:    0a03        ..      LSRS     r3,r0,#8
        0x08000612:    428b        .B      CMP      r3,r1
        0x08000614:    d30c        ..      BCC      0x8000630 ; __aeabi_idiv + 196
        0x08000616:    0189        ..      LSLS     r1,r1,#6
        0x08000618:    1192        ..      ASRS     r2,r2,#6
        0x0800061a:    428b        .B      CMP      r3,r1
        0x0800061c:    d308        ..      BCC      0x8000630 ; __aeabi_idiv + 196
        0x0800061e:    0189        ..      LSLS     r1,r1,#6
        0x08000620:    1192        ..      ASRS     r2,r2,#6
        0x08000622:    428b        .B      CMP      r3,r1
        0x08000624:    d304        ..      BCC      0x8000630 ; __aeabi_idiv + 196
        0x08000626:    0189        ..      LSLS     r1,r1,#6
        0x08000628:    d03a        :.      BEQ      0x80006a0 ; __aeabi_idiv + 308
        0x0800062a:    1192        ..      ASRS     r2,r2,#6
        0x0800062c:    e000        ..      B        0x8000630 ; __aeabi_idiv + 196
        0x0800062e:    0989        ..      LSRS     r1,r1,#6
        0x08000630:    09c3        ..      LSRS     r3,r0,#7
        0x08000632:    428b        .B      CMP      r3,r1
        0x08000634:    d301        ..      BCC      0x800063a ; __aeabi_idiv + 206
        0x08000636:    01cb        ..      LSLS     r3,r1,#7
        0x08000638:    1ac0        ..      SUBS     r0,r0,r3
        0x0800063a:    4152        RA      ADCS     r2,r2,r2
        0x0800063c:    0983        ..      LSRS     r3,r0,#6
        0x0800063e:    428b        .B      CMP      r3,r1
        0x08000640:    d301        ..      BCC      0x8000646 ; __aeabi_idiv + 218
        0x08000642:    018b        ..      LSLS     r3,r1,#6
        0x08000644:    1ac0        ..      SUBS     r0,r0,r3
        0x08000646:    4152        RA      ADCS     r2,r2,r2
        0x08000648:    0943        C.      LSRS     r3,r0,#5
        0x0800064a:    428b        .B      CMP      r3,r1
        0x0800064c:    d301        ..      BCC      0x8000652 ; __aeabi_idiv + 230
        0x0800064e:    014b        K.      LSLS     r3,r1,#5
        0x08000650:    1ac0        ..      SUBS     r0,r0,r3
        0x08000652:    4152        RA      ADCS     r2,r2,r2
        0x08000654:    0903        ..      LSRS     r3,r0,#4
        0x08000656:    428b        .B      CMP      r3,r1
        0x08000658:    d301        ..      BCC      0x800065e ; __aeabi_idiv + 242
        0x0800065a:    010b        ..      LSLS     r3,r1,#4
        0x0800065c:    1ac0        ..      SUBS     r0,r0,r3
        0x0800065e:    4152        RA      ADCS     r2,r2,r2
        0x08000660:    08c3        ..      LSRS     r3,r0,#3
        0x08000662:    428b        .B      CMP      r3,r1
        0x08000664:    d301        ..      BCC      0x800066a ; __aeabi_idiv + 254
        0x08000666:    00cb        ..      LSLS     r3,r1,#3
        0x08000668:    1ac0        ..      SUBS     r0,r0,r3
        0x0800066a:    4152        RA      ADCS     r2,r2,r2
        0x0800066c:    0883        ..      LSRS     r3,r0,#2
        0x0800066e:    428b        .B      CMP      r3,r1
        0x08000670:    d301        ..      BCC      0x8000676 ; __aeabi_idiv + 266
        0x08000672:    008b        ..      LSLS     r3,r1,#2
        0x08000674:    1ac0        ..      SUBS     r0,r0,r3
        0x08000676:    4152        RA      ADCS     r2,r2,r2
        0x08000678:    d2d9        ..      BCS      0x800062e ; __aeabi_idiv + 194
        0x0800067a:    0843        C.      LSRS     r3,r0,#1
        0x0800067c:    428b        .B      CMP      r3,r1
        0x0800067e:    d301        ..      BCC      0x8000684 ; __aeabi_idiv + 280
        0x08000680:    004b        K.      LSLS     r3,r1,#1
        0x08000682:    1ac0        ..      SUBS     r0,r0,r3
        0x08000684:    4152        RA      ADCS     r2,r2,r2
        0x08000686:    1a41        A.      SUBS     r1,r0,r1
        0x08000688:    d200        ..      BCS      0x800068c ; __aeabi_idiv + 288
        0x0800068a:    4601        .F      MOV      r1,r0
        0x0800068c:    4152        RA      ADCS     r2,r2,r2
        0x0800068e:    4610        .F      MOV      r0,r2
        0x08000690:    4663        cF      MOV      r3,r12
        0x08000692:    105b        [.      ASRS     r3,r3,#1
        0x08000694:    d301        ..      BCC      0x800069a ; __aeabi_idiv + 302
        0x08000696:    4240        @B      RSBS     r0,r0,#0
        0x08000698:    2b00        .+      CMP      r3,#0
        0x0800069a:    d500        ..      BPL      0x800069e ; __aeabi_idiv + 306
        0x0800069c:    4249        IB      RSBS     r1,r1,#0
        0x0800069e:    4770        pG      BX       lr
        0x080006a0:    4663        cF      MOV      r3,r12
        0x080006a2:    105b        [.      ASRS     r3,r3,#1
        0x080006a4:    d300        ..      BCC      0x80006a8 ; __aeabi_idiv + 316
        0x080006a6:    4240        @B      RSBS     r0,r0,#0
        0x080006a8:    b501        ..      PUSH     {r0,lr}
        0x080006aa:    4905        .I      LDR      r1,[pc,#20] ; [0x80006c0] = 0x7fffffff
        0x080006ac:    2800        .(      CMP      r0,#0
        0x080006ae:    dc02        ..      BGT      0x80006b6 ; __aeabi_idiv + 330
        0x080006b0:    1c49        I.      ADDS     r1,r1,#1
        0x080006b2:    4008        .@      ANDS     r0,r0,r1
        0x080006b4:    e000        ..      B        0x80006b8 ; __aeabi_idiv + 332
        0x080006b6:    4608        .F      MOV      r0,r1
        0x080006b8:    46c0        .F      MOV      r8,r8
        0x080006ba:    46c0        .F      MOV      r8,r8
        0x080006bc:    bd02        ..      POP      {r1,pc}
        0x080006be:    bf00        ..      NOP      
    $d
        0x080006c0:    7fffffff    ....    DCD    2147483647
    $t
    .text
    __use_two_region_memory
        0x080006c4:    4770        pG      BX       lr
    __rt_heap_escrow$2region
        0x080006c6:    4770        pG      BX       lr
    __rt_heap_expand$2region
        0x080006c8:    4770        pG      BX       lr
        0x080006ca:    0000        ..      MOVS     r0,r0
    .text
    _dadd1
        0x080006cc:    b5f0        ..      PUSH     {r4-r7,lr}
        0x080006ce:    460c        .F      MOV      r4,r1
        0x080006d0:    1a87        ..      SUBS     r7,r0,r2
        0x080006d2:    419c        .A      SBCS     r4,r4,r3
        0x080006d4:    460d        .F      MOV      r5,r1
        0x080006d6:    1a86        ..      SUBS     r6,r0,r2
        0x080006d8:    419d        .A      SBCS     r5,r5,r3
        0x080006da:    d203        ..      BCS      0x80006e4 ; _dadd1 + 24
        0x080006dc:    1bc0        ..      SUBS     r0,r0,r7
        0x080006de:    41a1        .A      SBCS     r1,r1,r4
        0x080006e0:    19d2        ..      ADDS     r2,r2,r7
        0x080006e2:    4163        cA      ADCS     r3,r3,r4
        0x080006e4:    0d0d        ..      LSRS     r5,r1,#20
        0x080006e6:    0d1f        ..      LSRS     r7,r3,#20
        0x080006e8:    4ec9        .N      LDR      r6,[pc,#804] ; [0x8000a10] = 0x7ff
        0x080006ea:    1bec        ..      SUBS     r4,r5,r7
        0x080006ec:    43ae        .C      BICS     r6,r6,r5
        0x080006ee:    d05c        \.      BEQ      0x80007aa ; _dadd1 + 222
        0x080006f0:    057f        ..      LSLS     r7,r7,#21
        0x080006f2:    0d7f        ..      LSRS     r7,r7,#21
        0x080006f4:    2600        .&      MOVS     r6,#0
        0x080006f6:    2f00        ./      CMP      r7,#0
        0x080006f8:    d051        Q.      BEQ      0x800079e ; _dadd1 + 210
        0x080006fa:    052d        -.      LSLS     r5,r5,#20
        0x080006fc:    46ac        .F      MOV      r12,r5
        0x080006fe:    43a9        .C      BICS     r1,r1,r5
        0x08000700:    02dd        ..      LSLS     r5,r3,#11
        0x08000702:    2301        .#      MOVS     r3,#1
        0x08000704:    0aed        ..      LSRS     r5,r5,#11
        0x08000706:    051b        ..      LSLS     r3,r3,#20
        0x08000708:    431d        .C      ORRS     r5,r5,r3
        0x0800070a:    2320         #      MOVS     r3,#0x20
        0x0800070c:    1b1b        ..      SUBS     r3,r3,r4
        0x0800070e:    d424        $.      BMI      0x800075a ; _dadd1 + 142
        0x08000710:    4617        .F      MOV      r7,r2
        0x08000712:    40e7        .@      LSRS     r7,r7,r4
        0x08000714:    1838        8.      ADDS     r0,r7,r0
        0x08000716:    4171        qA      ADCS     r1,r1,r6
        0x08000718:    462f        /F      MOV      r7,r5
        0x0800071a:    40e7        .@      LSRS     r7,r7,r4
        0x0800071c:    19cc        ..      ADDS     r4,r1,r7
        0x0800071e:    409d        .@      LSLS     r5,r5,r3
        0x08000720:    1828        (.      ADDS     r0,r5,r0
        0x08000722:    4631        1F      MOV      r1,r6
        0x08000724:    4161        aA      ADCS     r1,r1,r4
        0x08000726:    0d0c        ..      LSRS     r4,r1,#20
        0x08000728:    d127        '.      BNE      0x800077a ; _dadd1 + 174
        0x0800072a:    4461        aD      ADD      r1,r1,r12
        0x0800072c:    409a        .@      LSLS     r2,r2,r3
        0x0800072e:    d513        ..      BPL      0x8000758 ; _dadd1 + 140
        0x08000730:    2300        .#      MOVS     r3,#0
        0x08000732:    1c40        @.      ADDS     r0,r0,#1
        0x08000734:    4159        YA      ADCS     r1,r1,r3
        0x08000736:    0052        R.      LSLS     r2,r2,#1
        0x08000738:    d10e        ..      BNE      0x8000758 ; _dadd1 + 140
        0x0800073a:    0840        @.      LSRS     r0,r0,#1
        0x0800073c:    0040        @.      LSLS     r0,r0,#1
        0x0800073e:    2201        ."      MOVS     r2,#1
        0x08000740:    004b        K.      LSLS     r3,r1,#1
        0x08000742:    0552        R.      LSLS     r2,r2,#21
        0x08000744:    42d3        .B      CMN      r3,r2
        0x08000746:    d307        ..      BCC      0x8000758 ; _dadd1 + 140
        0x08000748:    2005        .       MOVS     r0,#5
        0x0800074a:    0740        @.      LSLS     r0,r0,#29
        0x0800074c:    42c1        .B      CMN      r1,r0
        0x0800074e:    d501        ..      BPL      0x8000754 ; _dadd1 + 136
        0x08000750:    49b0        .I      LDR      r1,[pc,#704] ; [0x8000a14] = 0xfff00000
        0x08000752:    e000        ..      B        0x8000756 ; _dadd1 + 138
        0x08000754:    49b0        .I      LDR      r1,[pc,#704] ; [0x8000a18] = 0x7ff00000
        0x08000756:    4630        0F      MOV      r0,r6
        0x08000758:    bdf0        ..      POP      {r4-r7,pc}
        0x0800075a:    006b        k.      LSLS     r3,r5,#1
        0x0800075c:    2a00        .*      CMP      r2,#0
        0x0800075e:    d000        ..      BEQ      0x8000762 ; _dadd1 + 150
        0x08000760:    2201        ."      MOVS     r2,#1
        0x08000762:    189a        ..      ADDS     r2,r3,r2
        0x08000764:    231f        .#      MOVS     r3,#0x1f
        0x08000766:    3c20         <      SUBS     r4,r4,#0x20
        0x08000768:    1b1b        ..      SUBS     r3,r3,r4
        0x0800076a:    d501        ..      BPL      0x8000770 ; _dadd1 + 164
        0x0800076c:    2300        .#      MOVS     r3,#0
        0x0800076e:    e002        ..      B        0x8000776 ; _dadd1 + 170
        0x08000770:    40e5        .@      LSRS     r5,r5,r4
        0x08000772:    1828        (.      ADDS     r0,r5,r0
        0x08000774:    4171        qA      ADCS     r1,r1,r6
        0x08000776:    0d0c        ..      LSRS     r4,r1,#20
        0x08000778:    d0d7        ..      BEQ      0x800072a ; _dadd1 + 94
        0x0800077a:    2401        .$      MOVS     r4,#1
        0x0800077c:    0524        $.      LSLS     r4,r4,#20
        0x0800077e:    1909        ..      ADDS     r1,r1,r4
        0x08000780:    07c4        ..      LSLS     r4,r0,#31
        0x08000782:    07cd        ..      LSLS     r5,r1,#31
        0x08000784:    0840        @.      LSRS     r0,r0,#1
        0x08000786:    0849        I.      LSRS     r1,r1,#1
        0x08000788:    0fe4        ..      LSRS     r4,r4,#31
        0x0800078a:    4328        (C      ORRS     r0,r0,r5
        0x0800078c:    4461        aD      ADD      r1,r1,r12
        0x0800078e:    2c00        .,      CMP      r4,#0
        0x08000790:    d0d5        ..      BEQ      0x800073e ; _dadd1 + 114
        0x08000792:    2400        .$      MOVS     r4,#0
        0x08000794:    1c40        @.      ADDS     r0,r0,#1
        0x08000796:    4161        aA      ADCS     r1,r1,r4
        0x08000798:    409a        .@      LSLS     r2,r2,r3
        0x0800079a:    d1d0        ..      BNE      0x800073e ; _dadd1 + 114
        0x0800079c:    e7cd        ..      B        0x800073a ; _dadd1 + 110
        0x0800079e:    056a        j.      LSLS     r2,r5,#21
        0x080007a0:    0d52        R.      LSRS     r2,r2,#21
        0x080007a2:    d1d9        ..      BNE      0x8000758 ; _dadd1 + 140
        0x080007a4:    0fc9        ..      LSRS     r1,r1,#31
        0x080007a6:    07c9        ..      LSLS     r1,r1,#31
        0x080007a8:    e7d5        ..      B        0x8000756 ; _dadd1 + 138
        0x080007aa:    4d9c        .M      LDR      r5,[pc,#624] ; [0x8000a1c] = 0xffe00000
        0x080007ac:    004e        N.      LSLS     r6,r1,#1
        0x080007ae:    2800        .(      CMP      r0,#0
        0x080007b0:    d001        ..      BEQ      0x80007b6 ; _dadd1 + 234
        0x080007b2:    2401        .$      MOVS     r4,#1
        0x080007b4:    e000        ..      B        0x80007b8 ; _dadd1 + 236
        0x080007b6:    2400        .$      MOVS     r4,#0
        0x080007b8:    1934        4.      ADDS     r4,r6,r4
        0x080007ba:    005f        _.      LSLS     r7,r3,#1
        0x080007bc:    2a00        .*      CMP      r2,#0
        0x080007be:    d001        ..      BEQ      0x80007c4 ; _dadd1 + 248
        0x080007c0:    2601        .&      MOVS     r6,#1
        0x080007c2:    e000        ..      B        0x80007c6 ; _dadd1 + 250
        0x080007c4:    2600        .&      MOVS     r6,#0
        0x080007c6:    19be        ..      ADDS     r6,r7,r6
        0x080007c8:    4f95        .O      LDR      r7,[pc,#596] ; [0x8000a20] = 0x7ff80000
        0x080007ca:    42ac        .B      CMP      r4,r5
        0x080007cc:    d80c        ..      BHI      0x80007e8 ; _dadd1 + 284
        0x080007ce:    42ae        .B      CMP      r6,r5
        0x080007d0:    d80a        ..      BHI      0x80007e8 ; _dadd1 + 284
        0x080007d2:    42b4        .B      CMP      r4,r6
        0x080007d4:    d006        ..      BEQ      0x80007e4 ; _dadd1 + 280
        0x080007d6:    2501        .%      MOVS     r5,#1
        0x080007d8:    056d        m.      LSLS     r5,r5,#21
        0x080007da:    42ec        .B      CMN      r4,r5
        0x080007dc:    d0bc        ..      BEQ      0x8000758 ; _dadd1 + 140
        0x080007de:    4610        .F      MOV      r0,r2
        0x080007e0:    4619        .F      MOV      r1,r3
        0x080007e2:    bdf0        ..      POP      {r4-r7,pc}
        0x080007e4:    4299        .B      CMP      r1,r3
        0x080007e6:    d0fc        ..      BEQ      0x80007e2 ; _dadd1 + 278
        0x080007e8:    2000        .       MOVS     r0,#0
        0x080007ea:    4639        9F      MOV      r1,r7
        0x080007ec:    bdf0        ..      POP      {r4-r7,pc}
    _dsub1
        0x080007ee:    b5f0        ..      PUSH     {r4-r7,lr}
        0x080007f0:    b41f        ..      PUSH     {r0-r4}
        0x080007f2:    460c        .F      MOV      r4,r1
        0x080007f4:    460f        .F      MOV      r7,r1
        0x080007f6:    1a81        ..      SUBS     r1,r0,r2
        0x080007f8:    419f        .A      SBCS     r7,r7,r3
        0x080007fa:    4625        %F      MOV      r5,r4
        0x080007fc:    1a86        ..      SUBS     r6,r0,r2
        0x080007fe:    419d        .A      SBCS     r5,r5,r3
        0x08000800:    d206        ..      BCS      0x8000810 ; _dsub1 + 34
        0x08000802:    2501        .%      MOVS     r5,#1
        0x08000804:    07ed        ..      LSLS     r5,r5,#31
        0x08000806:    406f        o@      EORS     r7,r7,r5
        0x08000808:    1a40        @.      SUBS     r0,r0,r1
        0x0800080a:    41bc        .A      SBCS     r4,r4,r7
        0x0800080c:    1852        R.      ADDS     r2,r2,r1
        0x0800080e:    417b        {A      ADCS     r3,r3,r7
        0x08000810:    0d21        !.      LSRS     r1,r4,#20
        0x08000812:    0d1e        ..      LSRS     r6,r3,#20
        0x08000814:    1b8d        ..      SUBS     r5,r1,r6
        0x08000816:    46ac        .F      MOV      r12,r5
        0x08000818:    4d7d        }M      LDR      r5,[pc,#500] ; [0x8000a10] = 0x7ff
        0x0800081a:    438d        .C      BICS     r5,r5,r1
        0x0800081c:    d07e        ~.      BEQ      0x800091c ; _dsub1 + 302
        0x0800081e:    0575        u.      LSLS     r5,r6,#21
        0x08000820:    0d6d        m.      LSRS     r5,r5,#21
        0x08000822:    d07c        |.      BEQ      0x800091e ; _dsub1 + 304
        0x08000824:    050d        ..      LSLS     r5,r1,#20
        0x08000826:    46ae        .F      MOV      lr,r5
        0x08000828:    43ac        .C      BICS     r4,r4,r5
        0x0800082a:    031b        ..      LSLS     r3,r3,#12
        0x0800082c:    0b1b        ..      LSRS     r3,r3,#12
        0x0800082e:    4d79        yM      LDR      r5,[pc,#484] ; [0x8000a14] = 0xfff00000
        0x08000830:    4252        RB      RSBS     r2,r2,#0
        0x08000832:    419d        .A      SBCS     r5,r5,r3
        0x08000834:    2320         #      MOVS     r3,#0x20
        0x08000836:    4666        fF      MOV      r6,r12
        0x08000838:    1b9b        ..      SUBS     r3,r3,r6
        0x0800083a:    d314        ..      BCC      0x8000866 ; _dsub1 + 120
        0x0800083c:    4617        .F      MOV      r7,r2
        0x0800083e:    40f7        .@      LSRS     r7,r7,r6
        0x08000840:    1838        8.      ADDS     r0,r7,r0
        0x08000842:    2600        .&      MOVS     r6,#0
        0x08000844:    9000        ..      STR      r0,[sp,#0]
        0x08000846:    4174        tA      ADCS     r4,r4,r6
        0x08000848:    4660        `F      MOV      r0,r12
        0x0800084a:    462f        /F      MOV      r7,r5
        0x0800084c:    4107        .A      ASRS     r7,r7,r0
        0x0800084e:    19e4        ..      ADDS     r4,r4,r7
        0x08000850:    9800        ..      LDR      r0,[sp,#0]
        0x08000852:    409d        .@      LSLS     r5,r5,r3
        0x08000854:    1828        (.      ADDS     r0,r5,r0
        0x08000856:    4166        fA      ADCS     r6,r6,r4
        0x08000858:    d416        ..      BMI      0x8000888 ; _dsub1 + 154
        0x0800085a:    4671        qF      MOV      r1,lr
        0x0800085c:    1871        q.      ADDS     r1,r6,r1
        0x0800085e:    409a        .@      LSLS     r2,r2,r3
        0x08000860:    d525        %.      BPL      0x80008ae ; _dsub1 + 192
        0x08000862:    2301        .#      MOVS     r3,#1
        0x08000864:    e020         .      B        0x80008a8 ; _dsub1 + 186
        0x08000866:    1893        ..      ADDS     r3,r2,r2
        0x08000868:    462a        *F      MOV      r2,r5
        0x0800086a:    416a        jA      ADCS     r2,r2,r5
        0x0800086c:    0052        R.      LSLS     r2,r2,#1
        0x0800086e:    2b00        .+      CMP      r3,#0
        0x08000870:    d000        ..      BEQ      0x8000874 ; _dsub1 + 134
        0x08000872:    1c52        R.      ADDS     r2,r2,#1
        0x08000874:    231e        .#      MOVS     r3,#0x1e
        0x08000876:    3e20         >      SUBS     r6,r6,#0x20
        0x08000878:    1b9b        ..      SUBS     r3,r3,r6
        0x0800087a:    2b00        .+      CMP      r3,#0
        0x0800087c:    dd61        a.      BLE      0x8000942 ; _dsub1 + 340
        0x0800087e:    4135        5A      ASRS     r5,r5,r6
        0x08000880:    17ee        ..      ASRS     r6,r5,#31
        0x08000882:    1828        (.      ADDS     r0,r5,r0
        0x08000884:    4166        fA      ADCS     r6,r6,r4
        0x08000886:    d5e8        ..      BPL      0x800085a ; _dsub1 + 108
        0x08000888:    1800        ..      ADDS     r0,r0,r0
        0x0800088a:    4176        vA      ADCS     r6,r6,r6
        0x0800088c:    1c5b        [.      ADDS     r3,r3,#1
        0x0800088e:    409a        .@      LSLS     r2,r2,r3
        0x08000890:    d300        ..      BCC      0x8000894 ; _dsub1 + 166
        0x08000892:    1c40        @.      ADDS     r0,r0,#1
        0x08000894:    054b        K.      LSLS     r3,r1,#21
        0x08000896:    18f3        ..      ADDS     r3,r6,r3
        0x08000898:    2415        .$      MOVS     r4,#0x15
        0x0800089a:    40e3        .@      LSRS     r3,r3,r4
        0x0800089c:    d310        ..      BCC      0x80008c0 ; _dsub1 + 210
        0x0800089e:    2b00        .+      CMP      r3,#0
        0x080008a0:    d052        R.      BEQ      0x8000948 ; _dsub1 + 346
        0x080008a2:    4671        qF      MOV      r1,lr
        0x080008a4:    1871        q.      ADDS     r1,r6,r1
        0x080008a6:    0fd3        ..      LSRS     r3,r2,#31
        0x080008a8:    18c0        ..      ADDS     r0,r0,r3
        0x080008aa:    d302        ..      BCC      0x80008b2 ; _dsub1 + 196
        0x080008ac:    1c49        I.      ADDS     r1,r1,#1
        0x080008ae:    b005        ..      ADD      sp,sp,#0x14
        0x080008b0:    bdf0        ..      POP      {r4-r7,pc}
        0x080008b2:    2301        .#      MOVS     r3,#1
        0x080008b4:    07db        ..      LSLS     r3,r3,#31
        0x080008b6:    429a        .B      CMP      r2,r3
        0x080008b8:    d1f9        ..      BNE      0x80008ae ; _dsub1 + 192
        0x080008ba:    0840        @.      LSRS     r0,r0,#1
        0x080008bc:    0040        @.      LSLS     r0,r0,#1
        0x080008be:    e7f6        ..      B        0x80008ae ; _dsub1 + 192
        0x080008c0:    2201        ."      MOVS     r2,#1
        0x080008c2:    0552        R.      LSLS     r2,r2,#21
        0x080008c4:    18b2        ..      ADDS     r2,r6,r2
        0x080008c6:    d101        ..      BNE      0x80008cc ; _dsub1 + 222
        0x080008c8:    2800        .(      CMP      r0,#0
        0x080008ca:    d053        S.      BEQ      0x8000974 ; _dsub1 + 390
        0x080008cc:    2301        .#      MOVS     r3,#1
        0x080008ce:    0acc        ..      LSRS     r4,r1,#11
        0x080008d0:    02db        ..      LSLS     r3,r3,#11
        0x080008d2:    4399        .C      BICS     r1,r1,r3
        0x080008d4:    1e89        ..      SUBS     r1,r1,#2
        0x080008d6:    2a00        .*      CMP      r2,#0
        0x080008d8:    d108        ..      BNE      0x80008ec ; _dsub1 + 254
        0x080008da:    0c02        ..      LSRS     r2,r0,#16
        0x080008dc:    d003        ..      BEQ      0x80008e6 ; _dsub1 + 248
        0x080008de:    0c02        ..      LSRS     r2,r0,#16
        0x080008e0:    0400        ..      LSLS     r0,r0,#16
        0x080008e2:    3910        .9      SUBS     r1,r1,#0x10
        0x080008e4:    e002        ..      B        0x80008ec ; _dsub1 + 254
        0x080008e6:    4602        .F      MOV      r2,r0
        0x080008e8:    2000        .       MOVS     r0,#0
        0x080008ea:    3920         9      SUBS     r1,r1,#0x20
        0x080008ec:    2300        .#      MOVS     r3,#0
        0x080008ee:    0b55        U.      LSRS     r5,r2,#13
        0x080008f0:    d105        ..      BNE      0x80008fe ; _dsub1 + 272
        0x080008f2:    0212        ..      LSLS     r2,r2,#8
        0x080008f4:    2308        .#      MOVS     r3,#8
        0x080008f6:    0b55        U.      LSRS     r5,r2,#13
        0x080008f8:    d101        ..      BNE      0x80008fe ; _dsub1 + 272
        0x080008fa:    0152        R.      LSLS     r2,r2,#5
        0x080008fc:    230d        .#      MOVS     r3,#0xd
        0x080008fe:    0c55        U.      LSRS     r5,r2,#17
        0x08000900:    d101        ..      BNE      0x8000906 ; _dsub1 + 280
        0x08000902:    0112        ..      LSLS     r2,r2,#4
        0x08000904:    1d1b        ..      ADDS     r3,r3,#4
        0x08000906:    0cd5        ..      LSRS     r5,r2,#19
        0x08000908:    d101        ..      BNE      0x800090e ; _dsub1 + 288
        0x0800090a:    0092        ..      LSLS     r2,r2,#2
        0x0800090c:    1c9b        ..      ADDS     r3,r3,#2
        0x0800090e:    0d15        ..      LSRS     r5,r2,#20
        0x08000910:    d101        ..      BNE      0x8000916 ; _dsub1 + 296
        0x08000912:    0052        R.      LSLS     r2,r2,#1
        0x08000914:    1c5b        [.      ADDS     r3,r3,#1
        0x08000916:    2520         %      MOVS     r5,#0x20
        0x08000918:    1aee        ..      SUBS     r6,r5,r3
        0x0800091a:    e001        ..      B        0x8000920 ; _dsub1 + 306
        0x0800091c:    e02c        ,.      B        0x8000978 ; _dsub1 + 394
        0x0800091e:    e022        ".      B        0x8000966 ; _dsub1 + 376
        0x08000920:    4605        .F      MOV      r5,r0
        0x08000922:    40f5        .@      LSRS     r5,r5,r6
        0x08000924:    4315        .C      ORRS     r5,r5,r2
        0x08000926:    4098        .@      LSLS     r0,r0,r3
        0x08000928:    1aca        ..      SUBS     r2,r1,r3
        0x0800092a:    07e1        ..      LSLS     r1,r4,#31
        0x0800092c:    1869        i.      ADDS     r1,r5,r1
        0x0800092e:    0513        ..      LSLS     r3,r2,#20
        0x08000930:    18c9        ..      ADDS     r1,r1,r3
        0x08000932:    2a00        .*      CMP      r2,#0
        0x08000934:    dabb        ..      BGE      0x80008ae ; _dsub1 + 192
        0x08000936:    2003        .       MOVS     r0,#3
        0x08000938:    0740        @.      LSLS     r0,r0,#29
        0x0800093a:    1808        ..      ADDS     r0,r1,r0
        0x0800093c:    0fc1        ..      LSRS     r1,r0,#31
        0x0800093e:    07c9        ..      LSLS     r1,r1,#31
        0x08000940:    e00f        ..      B        0x8000962 ; _dsub1 + 372
        0x08000942:    4671        qF      MOV      r1,lr
        0x08000944:    1861        a.      ADDS     r1,r4,r1
        0x08000946:    e7b2        ..      B        0x80008ae ; _dsub1 + 192
        0x08000948:    07f1        ..      LSLS     r1,r6,#31
        0x0800094a:    0840        @.      LSRS     r0,r0,#1
        0x0800094c:    4308        .C      ORRS     r0,r0,r1
        0x0800094e:    1071        q.      ASRS     r1,r6,#1
        0x08000950:    4471        qD      ADD      r1,r1,lr
        0x08000952:    004a        J.      LSLS     r2,r1,#1
        0x08000954:    d00c        ..      BEQ      0x8000970 ; _dsub1 + 386
        0x08000956:    2301        .#      MOVS     r3,#1
        0x08000958:    055b        [.      LSLS     r3,r3,#21
        0x0800095a:    429a        .B      CMP      r2,r3
        0x0800095c:    d2a7        ..      BCS      0x80008ae ; _dsub1 + 192
        0x0800095e:    0fc9        ..      LSRS     r1,r1,#31
        0x08000960:    07c9        ..      LSLS     r1,r1,#31
        0x08000962:    2000        .       MOVS     r0,#0
        0x08000964:    e7a3        ..      B        0x80008ae ; _dsub1 + 192
        0x08000966:    0549        I.      LSLS     r1,r1,#21
        0x08000968:    0d49        I.      LSRS     r1,r1,#21
        0x0800096a:    d126        &.      BNE      0x80009ba ; _dsub1 + 460
        0x0800096c:    2000        .       MOVS     r0,#0
        0x0800096e:    e001        ..      B        0x8000974 ; _dsub1 + 390
        0x08000970:    2800        .(      CMP      r0,#0
        0x08000972:    d1f4        ..      BNE      0x800095e ; _dsub1 + 368
        0x08000974:    2100        .!      MOVS     r1,#0
        0x08000976:    e79a        ..      B        0x80008ae ; _dsub1 + 192
        0x08000978:    4d28        (M      LDR      r5,[pc,#160] ; [0x8000a1c] = 0xffe00000
        0x0800097a:    0066        f.      LSLS     r6,r4,#1
        0x0800097c:    2800        .(      CMP      r0,#0
        0x0800097e:    d001        ..      BEQ      0x8000984 ; _dsub1 + 406
        0x08000980:    2101        .!      MOVS     r1,#1
        0x08000982:    e000        ..      B        0x8000986 ; _dsub1 + 408
        0x08000984:    2100        .!      MOVS     r1,#0
        0x08000986:    1871        q.      ADDS     r1,r6,r1
        0x08000988:    005f        _.      LSLS     r7,r3,#1
        0x0800098a:    2a00        .*      CMP      r2,#0
        0x0800098c:    d001        ..      BEQ      0x8000992 ; _dsub1 + 420
        0x0800098e:    2601        .&      MOVS     r6,#1
        0x08000990:    e000        ..      B        0x8000994 ; _dsub1 + 422
        0x08000992:    2600        .&      MOVS     r6,#0
        0x08000994:    19be        ..      ADDS     r6,r7,r6
        0x08000996:    4f22        "O      LDR      r7,[pc,#136] ; [0x8000a20] = 0x7ff80000
        0x08000998:    42a9        .B      CMP      r1,r5
        0x0800099a:    d810        ..      BHI      0x80009be ; _dsub1 + 464
        0x0800099c:    42ae        .B      CMP      r6,r5
        0x0800099e:    d80e        ..      BHI      0x80009be ; _dsub1 + 464
        0x080009a0:    42b1        .B      CMP      r1,r6
        0x080009a2:    d008        ..      BEQ      0x80009b6 ; _dsub1 + 456
        0x080009a4:    2501        .%      MOVS     r5,#1
        0x080009a6:    056d        m.      LSLS     r5,r5,#21
        0x080009a8:    42e9        .B      CMN      r1,r5
        0x080009aa:    d006        ..      BEQ      0x80009ba ; _dsub1 + 460
        0x080009ac:    4619        .F      MOV      r1,r3
        0x080009ae:    02a8        ..      LSLS     r0,r5,#10
        0x080009b0:    4041        A@      EORS     r1,r1,r0
        0x080009b2:    4610        .F      MOV      r0,r2
        0x080009b4:    e77b        {.      B        0x80008ae ; _dsub1 + 192
        0x080009b6:    429c        .B      CMP      r4,r3
        0x080009b8:    d001        ..      BEQ      0x80009be ; _dsub1 + 464
        0x080009ba:    4621        !F      MOV      r1,r4
        0x080009bc:    e777        w.      B        0x80008ae ; _dsub1 + 192
        0x080009be:    2000        .       MOVS     r0,#0
        0x080009c0:    4639        9F      MOV      r1,r7
        0x080009c2:    e774        t.      B        0x80008ae ; _dsub1 + 192
    __aeabi_dadd
    _dadd
        0x080009c4:    b510        ..      PUSH     {r4,lr}
        0x080009c6:    460c        .F      MOV      r4,r1
        0x080009c8:    405c        \@      EORS     r4,r4,r3
        0x080009ca:    d505        ..      BPL      0x80009d8 ; __aeabi_dadd + 20
        0x080009cc:    2401        .$      MOVS     r4,#1
        0x080009ce:    07e4        ..      LSLS     r4,r4,#31
        0x080009d0:    4063        c@      EORS     r3,r3,r4
        0x080009d2:    f7ffff0c    ....    BL       _dsub1 ; 0x80007ee
        0x080009d6:    bd10        ..      POP      {r4,pc}
        0x080009d8:    f7fffe78    ..x.    BL       _dadd1 ; 0x80006cc
        0x080009dc:    bd10        ..      POP      {r4,pc}
    __aeabi_dsub
    _dsub
        0x080009de:    b430        0.      PUSH     {r4,r5}
        0x080009e0:    460c        .F      MOV      r4,r1
        0x080009e2:    405c        \@      EORS     r4,r4,r3
        0x080009e4:    d504        ..      BPL      0x80009f0 ; __aeabi_dsub + 18
        0x080009e6:    2401        .$      MOVS     r4,#1
        0x080009e8:    07e4        ..      LSLS     r4,r4,#31
        0x080009ea:    4063        c@      EORS     r3,r3,r4
        0x080009ec:    bc30        0.      POP      {r4,r5}
        0x080009ee:    e66d        m.      B        _dadd1 ; 0x80006cc
        0x080009f0:    bc30        0.      POP      {r4,r5}
        0x080009f2:    e6fc        ..      B        _dsub1 ; 0x80007ee
    __aeabi_drsub
    _drsb
        0x080009f4:    b570        p.      PUSH     {r4-r6,lr}
        0x080009f6:    2401        .$      MOVS     r4,#1
        0x080009f8:    07e4        ..      LSLS     r4,r4,#31
        0x080009fa:    4061        a@      EORS     r1,r1,r4
        0x080009fc:    460d        .F      MOV      r5,r1
        0x080009fe:    405d        ]@      EORS     r5,r5,r3
        0x08000a00:    d402        ..      BMI      0x8000a08 ; __aeabi_drsub + 20
        0x08000a02:    f7fffe63    ..c.    BL       _dadd1 ; 0x80006cc
        0x08000a06:    bd70        p.      POP      {r4-r6,pc}
        0x08000a08:    4063        c@      EORS     r3,r3,r4
        0x08000a0a:    f7fffef0    ....    BL       _dsub1 ; 0x80007ee
        0x08000a0e:    bd70        p.      POP      {r4-r6,pc}
    $d
        0x08000a10:    000007ff    ....    DCD    2047
        0x08000a14:    fff00000    ....    DCD    4293918720
        0x08000a18:    7ff00000    ....    DCD    2146435072
        0x08000a1c:    ffe00000    ....    DCD    4292870144
        0x08000a20:    7ff80000    ....    DCD    2146959360
    $t
    .text
    __aeabi_ddiv
    _ddiv
        0x08000a24:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08000a26:    4df9        .M      LDR      r5,[pc,#996] ; [0x8000e0c] = 0x7ff0000
        0x08000a28:    090c        ..      LSRS     r4,r1,#4
        0x08000a2a:    091e        ..      LSRS     r6,r3,#4
        0x08000a2c:    402c        ,@      ANDS     r4,r4,r5
        0x08000a2e:    402e        .@      ANDS     r6,r6,r5
        0x08000a30:    462f        /F      MOV      r7,r5
        0x08000a32:    b08b        ..      SUB      sp,sp,#0x2c
        0x08000a34:    43a7        .C      BICS     r7,r7,r4
        0x08000a36:    d07d        }.      BEQ      0x8000b34 ; __aeabi_ddiv + 272
        0x08000a38:    43b5        .C      BICS     r5,r5,r6
        0x08000a3a:    d0fc        ..      BEQ      0x8000a36 ; __aeabi_ddiv + 18
        0x08000a3c:    2e00        ..      CMP      r6,#0
        0x08000a3e:    d07a        z.      BEQ      0x8000b36 ; __aeabi_ddiv + 274
        0x08000a40:    2c00        .,      CMP      r4,#0
        0x08000a42:    d0fc        ..      BEQ      0x8000a3e ; __aeabi_ddiv + 26
        0x08000a44:    460d        .F      MOV      r5,r1
        0x08000a46:    405d        ]@      EORS     r5,r5,r3
        0x08000a48:    0fed        ..      LSRS     r5,r5,#31
        0x08000a4a:    4325        %C      ORRS     r5,r5,r4
        0x08000a4c:    1bac        ..      SUBS     r4,r5,r6
        0x08000a4e:    25ff        .%      MOVS     r5,#0xff
        0x08000a50:    04ad        ..      LSLS     r5,r5,#18
        0x08000a52:    1964        d.      ADDS     r4,r4,r5
        0x08000a54:    9408        ..      STR      r4,[sp,#0x20]
        0x08000a56:    02c5        ..      LSLS     r5,r0,#11
        0x08000a58:    0d44        D.      LSRS     r4,r0,#21
        0x08000a5a:    02c9        ..      LSLS     r1,r1,#11
        0x08000a5c:    4321        !C      ORRS     r1,r1,r4
        0x08000a5e:    0d50        P.      LSRS     r0,r2,#21
        0x08000a60:    02dc        ..      LSLS     r4,r3,#11
        0x08000a62:    4304        .C      ORRS     r4,r4,r0
        0x08000a64:    2001        .       MOVS     r0,#1
        0x08000a66:    07c0        ..      LSLS     r0,r0,#31
        0x08000a68:    4301        .C      ORRS     r1,r1,r0
        0x08000a6a:    4304        .C      ORRS     r4,r4,r0
        0x08000a6c:    02d2        ..      LSLS     r2,r2,#11
        0x08000a6e:    9101        ..      STR      r1,[sp,#4]
        0x08000a70:    0c20         .      LSRS     r0,r4,#16
        0x08000a72:    0c11        ..      LSRS     r1,r2,#16
        0x08000a74:    9500        ..      STR      r5,[sp,#0]
        0x08000a76:    468c        .F      MOV      r12,r1
        0x08000a78:    0401        ..      LSLS     r1,r0,#16
        0x08000a7a:    4623        #F      MOV      r3,r4
        0x08000a7c:    438b        .C      BICS     r3,r3,r1
        0x08000a7e:    910a        ..      STR      r1,[sp,#0x28]
        0x08000a80:    4661        aF      MOV      r1,r12
        0x08000a82:    0409        ..      LSLS     r1,r1,#16
        0x08000a84:    4de2        .M      LDR      r5,[pc,#904] ; [0x8000e10] = 0x36f0
        0x08000a86:    438a        .C      BICS     r2,r2,r1
        0x08000a88:    9109        ..      STR      r1,[sp,#0x24]
        0x08000a8a:    0a01        ..      LSRS     r1,r0,#8
        0x08000a8c:    447d        }D      ADD      r5,r5,pc
        0x08000a8e:    1949        I.      ADDS     r1,r1,r5
        0x08000a90:    3980        .9      SUBS     r1,r1,#0x80
        0x08000a92:    7809        .x      LDRB     r1,[r1,#0]
        0x08000a94:    4605        .F      MOV      r5,r0
        0x08000a96:    434d        MC      MULS     r5,r1,r5
        0x08000a98:    2601        .&      MOVS     r6,#1
        0x08000a9a:    186d        m.      ADDS     r5,r5,r1
        0x08000a9c:    05f6        ..      LSLS     r6,r6,#23
        0x08000a9e:    1b75        u.      SUBS     r5,r6,r5
        0x08000aa0:    4369        iC      MULS     r1,r5,r1
        0x08000aa2:    0cc9        ..      LSRS     r1,r1,#19
        0x08000aa4:    0b64        d.      LSRS     r4,r4,#13
        0x08000aa6:    1c89        ..      ADDS     r1,r1,#2
        0x08000aa8:    434c        LC      MULS     r4,r1,r4
        0x08000aaa:    1864        d.      ADDS     r4,r4,r1
        0x08000aac:    01b5        ..      LSLS     r5,r6,#6
        0x08000aae:    1b2c        ,.      SUBS     r4,r5,r4
        0x08000ab0:    0c25        %.      LSRS     r5,r4,#16
        0x08000ab2:    042e        ..      LSLS     r6,r5,#16
        0x08000ab4:    43b4        .C      BICS     r4,r4,r6
        0x08000ab6:    434c        LC      MULS     r4,r1,r4
        0x08000ab8:    434d        MC      MULS     r5,r1,r5
        0x08000aba:    0c21        !.      LSRS     r1,r4,#16
        0x08000abc:    1869        i.      ADDS     r1,r5,r1
        0x08000abe:    0989        ..      LSRS     r1,r1,#6
        0x08000ac0:    9105        ..      STR      r1,[sp,#0x14]
        0x08000ac2:    9d00        ..      LDR      r5,[sp,#0]
        0x08000ac4:    07e9        ..      LSLS     r1,r5,#31
        0x08000ac6:    d001        ..      BEQ      0x8000acc ; __aeabi_ddiv + 168
        0x08000ac8:    2101        .!      MOVS     r1,#1
        0x08000aca:    07c9        ..      LSLS     r1,r1,#31
        0x08000acc:    9104        ..      STR      r1,[sp,#0x10]
        0x08000ace:    462c        ,F      MOV      r4,r5
        0x08000ad0:    9901        ..      LDR      r1,[sp,#4]
        0x08000ad2:    0867        g.      LSRS     r7,r4,#1
        0x08000ad4:    07cd        ..      LSLS     r5,r1,#31
        0x08000ad6:    432f        /C      ORRS     r7,r7,r5
        0x08000ad8:    084c        L.      LSRS     r4,r1,#1
        0x08000ada:    9d05        ..      LDR      r5,[sp,#0x14]
        0x08000adc:    0be1        ..      LSRS     r1,r4,#15
        0x08000ade:    434d        MC      MULS     r5,r1,r5
        0x08000ae0:    0c2d        -.      LSRS     r5,r5,#16
        0x08000ae2:    4629        )F      MOV      r1,r5
        0x08000ae4:    4666        fF      MOV      r6,r12
        0x08000ae6:    4375        uC      MULS     r5,r6,r5
        0x08000ae8:    9502        ..      STR      r5,[sp,#8]
        0x08000aea:    460d        .F      MOV      r5,r1
        0x08000aec:    4345        EC      MULS     r5,r0,r5
        0x08000aee:    462e        .F      MOV      r6,r5
        0x08000af0:    9d02        ..      LDR      r5,[sp,#8]
        0x08000af2:    1b7d        }.      SUBS     r5,r7,r5
        0x08000af4:    41b4        .A      SBCS     r4,r4,r6
        0x08000af6:    9500        ..      STR      r5,[sp,#0]
        0x08000af8:    460d        .F      MOV      r5,r1
        0x08000afa:    435d        ]C      MULS     r5,r3,r5
        0x08000afc:    9401        ..      STR      r4,[sp,#4]
        0x08000afe:    0c2c        ,.      LSRS     r4,r5,#16
        0x08000b00:    042f        /.      LSLS     r7,r5,#16
        0x08000b02:    460d        .F      MOV      r5,r1
        0x08000b04:    4355        UC      MULS     r5,r2,r5
        0x08000b06:    46ae        .F      MOV      lr,r5
        0x08000b08:    0c2d        -.      LSRS     r5,r5,#16
        0x08000b0a:    433d        =C      ORRS     r5,r5,r7
        0x08000b0c:    9502        ..      STR      r5,[sp,#8]
        0x08000b0e:    9403        ..      STR      r4,[sp,#0xc]
        0x08000b10:    4675        uF      MOV      r5,lr
        0x08000b12:    9c04        ..      LDR      r4,[sp,#0x10]
        0x08000b14:    042d        -.      LSLS     r5,r5,#16
        0x08000b16:    1b64        d.      SUBS     r4,r4,r5
        0x08000b18:    9404        ..      STR      r4,[sp,#0x10]
        0x08000b1a:    d206        ..      BCS      0x8000b2a ; __aeabi_ddiv + 262
        0x08000b1c:    9c02        ..      LDR      r4,[sp,#8]
        0x08000b1e:    9d03        ..      LDR      r5,[sp,#0xc]
        0x08000b20:    1c64        d.      ADDS     r4,r4,#1
        0x08000b22:    2600        .&      MOVS     r6,#0
        0x08000b24:    4175        uA      ADCS     r5,r5,r6
        0x08000b26:    9503        ..      STR      r5,[sp,#0xc]
        0x08000b28:    9402        ..      STR      r4,[sp,#8]
        0x08000b2a:    ac01        ..      ADD      r4,sp,#4
        0x08000b2c:    cc70        p.      LDM      r4,{r4-r6}
        0x08000b2e:    9f00        ..      LDR      r7,[sp,#0]
        0x08000b30:    1b7d        }.      SUBS     r5,r7,r5
        0x08000b32:    e001        ..      B        0x8000b38 ; __aeabi_ddiv + 276
        0x08000b34:    e13e        >.      B        0x8000db4 ; __aeabi_ddiv + 912
        0x08000b36:    e162        b.      B        0x8000dfe ; __aeabi_ddiv + 986
        0x08000b38:    41b4        .A      SBCS     r4,r4,r6
        0x08000b3a:    0409        ..      LSLS     r1,r1,#16
        0x08000b3c:    9500        ..      STR      r5,[sp,#0]
        0x08000b3e:    9107        ..      STR      r1,[sp,#0x1c]
        0x08000b40:    9401        ..      STR      r4,[sp,#4]
        0x08000b42:    9905        ..      LDR      r1,[sp,#0x14]
        0x08000b44:    08a4        ..      LSRS     r4,r4,#2
        0x08000b46:    4361        aC      MULS     r1,r4,r1
        0x08000b48:    0c09        ..      LSRS     r1,r1,#16
        0x08000b4a:    460c        .F      MOV      r4,r1
        0x08000b4c:    4344        DC      MULS     r4,r0,r4
        0x08000b4e:    0b65        e.      LSRS     r5,r4,#13
        0x08000b50:    04e7        ..      LSLS     r7,r4,#19
        0x08000b52:    460c        .F      MOV      r4,r1
        0x08000b54:    4666        fF      MOV      r6,r12
        0x08000b56:    4374        tC      MULS     r4,r6,r4
        0x08000b58:    46a6        .F      MOV      lr,r4
        0x08000b5a:    0b64        d.      LSRS     r4,r4,#13
        0x08000b5c:    433c        <C      ORRS     r4,r4,r7
        0x08000b5e:    9503        ..      STR      r5,[sp,#0xc]
        0x08000b60:    9402        ..      STR      r4,[sp,#8]
        0x08000b62:    4674        tF      MOV      r4,lr
        0x08000b64:    9d04        ..      LDR      r5,[sp,#0x10]
        0x08000b66:    04e4        ..      LSLS     r4,r4,#19
        0x08000b68:    1b2c        ,.      SUBS     r4,r5,r4
        0x08000b6a:    9404        ..      STR      r4,[sp,#0x10]
        0x08000b6c:    d206        ..      BCS      0x8000b7c ; __aeabi_ddiv + 344
        0x08000b6e:    9c02        ..      LDR      r4,[sp,#8]
        0x08000b70:    9d03        ..      LDR      r5,[sp,#0xc]
        0x08000b72:    1c64        d.      ADDS     r4,r4,#1
        0x08000b74:    2600        .&      MOVS     r6,#0
        0x08000b76:    4175        uA      ADCS     r5,r5,r6
        0x08000b78:    9503        ..      STR      r5,[sp,#0xc]
        0x08000b7a:    9402        ..      STR      r4,[sp,#8]
        0x08000b7c:    ac01        ..      ADD      r4,sp,#4
        0x08000b7e:    cc70        p.      LDM      r4,{r4-r6}
        0x08000b80:    9f00        ..      LDR      r7,[sp,#0]
        0x08000b82:    1b7d        }.      SUBS     r5,r7,r5
        0x08000b84:    41b4        .A      SBCS     r4,r4,r6
        0x08000b86:    9401        ..      STR      r4,[sp,#4]
        0x08000b88:    460c        .F      MOV      r4,r1
        0x08000b8a:    435c        \C      MULS     r4,r3,r4
        0x08000b8c:    9500        ..      STR      r5,[sp,#0]
        0x08000b8e:    0f65        e.      LSRS     r5,r4,#29
        0x08000b90:    00e7        ..      LSLS     r7,r4,#3
        0x08000b92:    460c        .F      MOV      r4,r1
        0x08000b94:    4354        TC      MULS     r4,r2,r4
        0x08000b96:    46a6        .F      MOV      lr,r4
        0x08000b98:    0f64        d.      LSRS     r4,r4,#29
        0x08000b9a:    433c        <C      ORRS     r4,r4,r7
        0x08000b9c:    9503        ..      STR      r5,[sp,#0xc]
        0x08000b9e:    9402        ..      STR      r4,[sp,#8]
        0x08000ba0:    4674        tF      MOV      r4,lr
        0x08000ba2:    9d04        ..      LDR      r5,[sp,#0x10]
        0x08000ba4:    00e4        ..      LSLS     r4,r4,#3
        0x08000ba6:    1b2c        ,.      SUBS     r4,r5,r4
        0x08000ba8:    9404        ..      STR      r4,[sp,#0x10]
        0x08000baa:    d206        ..      BCS      0x8000bba ; __aeabi_ddiv + 406
        0x08000bac:    9c02        ..      LDR      r4,[sp,#8]
        0x08000bae:    9d03        ..      LDR      r5,[sp,#0xc]
        0x08000bb0:    1c64        d.      ADDS     r4,r4,#1
        0x08000bb2:    2600        .&      MOVS     r6,#0
        0x08000bb4:    4175        uA      ADCS     r5,r5,r6
        0x08000bb6:    9503        ..      STR      r5,[sp,#0xc]
        0x08000bb8:    9402        ..      STR      r4,[sp,#8]
        0x08000bba:    ac01        ..      ADD      r4,sp,#4
        0x08000bbc:    cc70        p.      LDM      r4,{r4-r6}
        0x08000bbe:    9f00        ..      LDR      r7,[sp,#0]
        0x08000bc0:    1b7d        }.      SUBS     r5,r7,r5
        0x08000bc2:    41b4        .A      SBCS     r4,r4,r6
        0x08000bc4:    09ae        ..      LSRS     r6,r5,#6
        0x08000bc6:    06af        ..      LSLS     r7,r5,#26
        0x08000bc8:    9d04        ..      LDR      r5,[sp,#0x10]
        0x08000bca:    00c9        ..      LSLS     r1,r1,#3
        0x08000bcc:    09ad        ..      LSRS     r5,r5,#6
        0x08000bce:    432f        /C      ORRS     r7,r7,r5
        0x08000bd0:    9d04        ..      LDR      r5,[sp,#0x10]
        0x08000bd2:    06a4        ..      LSLS     r4,r4,#26
        0x08000bd4:    06ad        ..      LSLS     r5,r5,#26
        0x08000bd6:    9504        ..      STR      r5,[sp,#0x10]
        0x08000bd8:    9d07        ..      LDR      r5,[sp,#0x1c]
        0x08000bda:    4334        4C      ORRS     r4,r4,r6
        0x08000bdc:    1869        i.      ADDS     r1,r5,r1
        0x08000bde:    9107        ..      STR      r1,[sp,#0x1c]
        0x08000be0:    9d05        ..      LDR      r5,[sp,#0x14]
        0x08000be2:    0be1        ..      LSRS     r1,r4,#15
        0x08000be4:    434d        MC      MULS     r5,r1,r5
        0x08000be6:    0c2d        -.      LSRS     r5,r5,#16
        0x08000be8:    4629        )F      MOV      r1,r5
        0x08000bea:    4666        fF      MOV      r6,r12
        0x08000bec:    4375        uC      MULS     r5,r6,r5
        0x08000bee:    9502        ..      STR      r5,[sp,#8]
        0x08000bf0:    460d        .F      MOV      r5,r1
        0x08000bf2:    4345        EC      MULS     r5,r0,r5
        0x08000bf4:    462e        .F      MOV      r6,r5
        0x08000bf6:    9d02        ..      LDR      r5,[sp,#8]
        0x08000bf8:    1b7d        }.      SUBS     r5,r7,r5
        0x08000bfa:    41b4        .A      SBCS     r4,r4,r6
        0x08000bfc:    9500        ..      STR      r5,[sp,#0]
        0x08000bfe:    460d        .F      MOV      r5,r1
        0x08000c00:    435d        ]C      MULS     r5,r3,r5
        0x08000c02:    9401        ..      STR      r4,[sp,#4]
        0x08000c04:    0c2c        ,.      LSRS     r4,r5,#16
        0x08000c06:    042f        /.      LSLS     r7,r5,#16
        0x08000c08:    460d        .F      MOV      r5,r1
        0x08000c0a:    4355        UC      MULS     r5,r2,r5
        0x08000c0c:    46ae        .F      MOV      lr,r5
        0x08000c0e:    0c2d        -.      LSRS     r5,r5,#16
        0x08000c10:    433d        =C      ORRS     r5,r5,r7
        0x08000c12:    9502        ..      STR      r5,[sp,#8]
        0x08000c14:    9403        ..      STR      r4,[sp,#0xc]
        0x08000c16:    4675        uF      MOV      r5,lr
        0x08000c18:    9c04        ..      LDR      r4,[sp,#0x10]
        0x08000c1a:    042d        -.      LSLS     r5,r5,#16
        0x08000c1c:    1b64        d.      SUBS     r4,r4,r5
        0x08000c1e:    9404        ..      STR      r4,[sp,#0x10]
        0x08000c20:    d206        ..      BCS      0x8000c30 ; __aeabi_ddiv + 524
        0x08000c22:    9c02        ..      LDR      r4,[sp,#8]
        0x08000c24:    9d03        ..      LDR      r5,[sp,#0xc]
        0x08000c26:    1c64        d.      ADDS     r4,r4,#1
        0x08000c28:    2600        .&      MOVS     r6,#0
        0x08000c2a:    4175        uA      ADCS     r5,r5,r6
        0x08000c2c:    9503        ..      STR      r5,[sp,#0xc]
        0x08000c2e:    9402        ..      STR      r4,[sp,#8]
        0x08000c30:    ac01        ..      ADD      r4,sp,#4
        0x08000c32:    cc70        p.      LDM      r4,{r4-r6}
        0x08000c34:    9f00        ..      LDR      r7,[sp,#0]
        0x08000c36:    1b7d        }.      SUBS     r5,r7,r5
        0x08000c38:    41b4        .A      SBCS     r4,r4,r6
        0x08000c3a:    9401        ..      STR      r4,[sp,#4]
        0x08000c3c:    058c        ..      LSLS     r4,r1,#22
        0x08000c3e:    9406        ..      STR      r4,[sp,#0x18]
        0x08000c40:    9c07        ..      LDR      r4,[sp,#0x1c]
        0x08000c42:    0a89        ..      LSRS     r1,r1,#10
        0x08000c44:    1861        a.      ADDS     r1,r4,r1
        0x08000c46:    9500        ..      STR      r5,[sp,#0]
        0x08000c48:    9107        ..      STR      r1,[sp,#0x1c]
        0x08000c4a:    9c01        ..      LDR      r4,[sp,#4]
        0x08000c4c:    9905        ..      LDR      r1,[sp,#0x14]
        0x08000c4e:    08a4        ..      LSRS     r4,r4,#2
        0x08000c50:    4361        aC      MULS     r1,r4,r1
        0x08000c52:    0c09        ..      LSRS     r1,r1,#16
        0x08000c54:    460d        .F      MOV      r5,r1
        0x08000c56:    4345        EC      MULS     r5,r0,r5
        0x08000c58:    0b68        h.      LSRS     r0,r5,#13
        0x08000c5a:    04ef        ..      LSLS     r7,r5,#19
        0x08000c5c:    460d        .F      MOV      r5,r1
        0x08000c5e:    4664        dF      MOV      r4,r12
        0x08000c60:    4365        eC      MULS     r5,r4,r5
        0x08000c62:    0b6c        l.      LSRS     r4,r5,#13
        0x08000c64:    433c        <C      ORRS     r4,r4,r7
        0x08000c66:    9f04        ..      LDR      r7,[sp,#0x10]
        0x08000c68:    04ed        ..      LSLS     r5,r5,#19
        0x08000c6a:    1b7d        }.      SUBS     r5,r7,r5
        0x08000c6c:    46ac        .F      MOV      r12,r5
        0x08000c6e:    d202        ..      BCS      0x8000c76 ; __aeabi_ddiv + 594
        0x08000c70:    2500        .%      MOVS     r5,#0
        0x08000c72:    1c64        d.      ADDS     r4,r4,#1
        0x08000c74:    4168        hA      ADCS     r0,r0,r5
        0x08000c76:    9e00        ..      LDR      r6,[sp,#0]
        0x08000c78:    9d01        ..      LDR      r5,[sp,#4]
        0x08000c7a:    1b37        7.      SUBS     r7,r6,r4
        0x08000c7c:    4185        .A      SBCS     r5,r5,r0
        0x08000c7e:    4608        .F      MOV      r0,r1
        0x08000c80:    4358        XC      MULS     r0,r3,r0
        0x08000c82:    9501        ..      STR      r5,[sp,#4]
        0x08000c84:    460c        .F      MOV      r4,r1
        0x08000c86:    0f46        F.      LSRS     r6,r0,#29
        0x08000c88:    00c5        ..      LSLS     r5,r0,#3
        0x08000c8a:    4354        TC      MULS     r4,r2,r4
        0x08000c8c:    0f60        `.      LSRS     r0,r4,#29
        0x08000c8e:    4328        (C      ORRS     r0,r0,r5
        0x08000c90:    4665        eF      MOV      r5,r12
        0x08000c92:    00e4        ..      LSLS     r4,r4,#3
        0x08000c94:    1b2c        ,.      SUBS     r4,r5,r4
        0x08000c96:    d202        ..      BCS      0x8000c9e ; __aeabi_ddiv + 634
        0x08000c98:    2500        .%      MOVS     r5,#0
        0x08000c9a:    1c40        @.      ADDS     r0,r0,#1
        0x08000c9c:    416e        nA      ADCS     r6,r6,r5
        0x08000c9e:    9d01        ..      LDR      r5,[sp,#4]
        0x08000ca0:    1a3f        ?.      SUBS     r7,r7,r0
        0x08000ca2:    41b5        .A      SBCS     r5,r5,r6
        0x08000ca4:    4628        (F      MOV      r0,r5
        0x08000ca6:    09bd        ..      LSRS     r5,r7,#6
        0x08000ca8:    0680        ..      LSLS     r0,r0,#26
        0x08000caa:    4328        (C      ORRS     r0,r0,r5
        0x08000cac:    4684        .F      MOV      r12,r0
        0x08000cae:    09a0        ..      LSRS     r0,r4,#6
        0x08000cb0:    06bf        ..      LSLS     r7,r7,#26
        0x08000cb2:    024e        N.      LSLS     r6,r1,#9
        0x08000cb4:    9906        ..      LDR      r1,[sp,#0x18]
        0x08000cb6:    06a4        ..      LSLS     r4,r4,#26
        0x08000cb8:    1876        v.      ADDS     r6,r6,r1
        0x08000cba:    4307        .C      ORRS     r7,r7,r0
        0x08000cbc:    9d07        ..      LDR      r5,[sp,#0x1c]
        0x08000cbe:    2000        .       MOVS     r0,#0
        0x08000cc0:    4168        hA      ADCS     r0,r0,r5
        0x08000cc2:    990a        ..      LDR      r1,[sp,#0x28]
        0x08000cc4:    9007        ..      STR      r0,[sp,#0x1c]
        0x08000cc6:    4319        .C      ORRS     r1,r1,r3
        0x08000cc8:    2000        .       MOVS     r0,#0
        0x08000cca:    9b09        ..      LDR      r3,[sp,#0x24]
        0x08000ccc:    9000        ..      STR      r0,[sp,#0]
        0x08000cce:    4660        `F      MOV      r0,r12
        0x08000cd0:    19ff        ..      ADDS     r7,r7,r7
        0x08000cd2:    4313        .C      ORRS     r3,r3,r2
        0x08000cd4:    4140        @A      ADCS     r0,r0,r0
        0x08000cd6:    0fe2        ..      LSRS     r2,r4,#31
        0x08000cd8:    0064        d.      LSLS     r4,r4,#1
        0x08000cda:    433a        :C      ORRS     r2,r2,r7
        0x08000cdc:    46a4        .F      MOV      r12,r4
        0x08000cde:    4604        .F      MOV      r4,r0
        0x08000ce0:    1ad7        ..      SUBS     r7,r2,r3
        0x08000ce2:    418c        .A      SBCS     r4,r4,r1
        0x08000ce4:    42a0        .B      CMP      r0,r4
        0x08000ce6:    d903        ..      BLS      0x8000cf0 ; __aeabi_ddiv + 716
        0x08000ce8:    2001        .       MOVS     r0,#1
        0x08000cea:    9000        ..      STR      r0,[sp,#0]
        0x08000cec:    4620         F      MOV      r0,r4
        0x08000cee:    463a        :F      MOV      r2,r7
        0x08000cf0:    0fc7        ..      LSRS     r7,r0,#31
        0x08000cf2:    1894        ..      ADDS     r4,r2,r2
        0x08000cf4:    4140        @A      ADCS     r0,r0,r0
        0x08000cf6:    4662        bF      MOV      r2,r12
        0x08000cf8:    0fd2        ..      LSRS     r2,r2,#31
        0x08000cfa:    4322        "C      ORRS     r2,r2,r4
        0x08000cfc:    4664        dF      MOV      r4,r12
        0x08000cfe:    0064        d.      LSLS     r4,r4,#1
        0x08000d00:    9404        ..      STR      r4,[sp,#0x10]
        0x08000d02:    9c00        ..      LDR      r4,[sp,#0]
        0x08000d04:    46be        .F      MOV      lr,r7
        0x08000d06:    0064        d.      LSLS     r4,r4,#1
        0x08000d08:    1ad7        ..      SUBS     r7,r2,r3
        0x08000d0a:    46a4        .F      MOV      r12,r4
        0x08000d0c:    4604        .F      MOV      r4,r0
        0x08000d0e:    9702        ..      STR      r7,[sp,#8]
        0x08000d10:    418c        .A      SBCS     r4,r4,r1
        0x08000d12:    4677        wF      MOV      r7,lr
        0x08000d14:    2f00        ./      CMP      r7,#0
        0x08000d16:    d101        ..      BNE      0x8000d1c ; __aeabi_ddiv + 760
        0x08000d18:    42a0        .B      CMP      r0,r4
        0x08000d1a:    d904        ..      BLS      0x8000d26 ; __aeabi_ddiv + 770
        0x08000d1c:    4660        `F      MOV      r0,r12
        0x08000d1e:    1c40        @.      ADDS     r0,r0,#1
        0x08000d20:    4684        .F      MOV      r12,r0
        0x08000d22:    9a02        ..      LDR      r2,[sp,#8]
        0x08000d24:    4620         F      MOV      r0,r4
        0x08000d26:    0fc4        ..      LSRS     r4,r0,#31
        0x08000d28:    46a6        .F      MOV      lr,r4
        0x08000d2a:    1894        ..      ADDS     r4,r2,r2
        0x08000d2c:    4140        @A      ADCS     r0,r0,r0
        0x08000d2e:    9a04        ..      LDR      r2,[sp,#0x10]
        0x08000d30:    4605        .F      MOV      r5,r0
        0x08000d32:    0fd2        ..      LSRS     r2,r2,#31
        0x08000d34:    4322        "C      ORRS     r2,r2,r4
        0x08000d36:    4664        dF      MOV      r4,r12
        0x08000d38:    0064        d.      LSLS     r4,r4,#1
        0x08000d3a:    1ad3        ..      SUBS     r3,r2,r3
        0x08000d3c:    418d        .A      SBCS     r5,r5,r1
        0x08000d3e:    4671        qF      MOV      r1,lr
        0x08000d40:    2900        .)      CMP      r1,#0
        0x08000d42:    d101        ..      BNE      0x8000d48 ; __aeabi_ddiv + 804
        0x08000d44:    42a8        .B      CMP      r0,r5
        0x08000d46:    d902        ..      BLS      0x8000d4e ; __aeabi_ddiv + 810
        0x08000d48:    4628        (F      MOV      r0,r5
        0x08000d4a:    461a        .F      MOV      r2,r3
        0x08000d4c:    1c64        d.      ADDS     r4,r4,#1
        0x08000d4e:    4310        .C      ORRS     r0,r0,r2
        0x08000d50:    2201        ."      MOVS     r2,#1
        0x08000d52:    2800        .(      CMP      r0,#0
        0x08000d54:    d000        ..      BEQ      0x8000d58 ; __aeabi_ddiv + 820
        0x08000d56:    4316        .C      ORRS     r6,r6,r2
        0x08000d58:    0261        a.      LSLS     r1,r4,#9
        0x08000d5a:    2000        .       MOVS     r0,#0
        0x08000d5c:    9b07        ..      LDR      r3,[sp,#0x1c]
        0x08000d5e:    1989        ..      ADDS     r1,r1,r6
        0x08000d60:    4604        .F      MOV      r4,r0
        0x08000d62:    415c        \A      ADCS     r4,r4,r3
        0x08000d64:    2302        .#      MOVS     r3,#2
        0x08000d66:    2c00        .,      CMP      r4,#0
        0x08000d68:    db02        ..      BLT      0x8000d70 ; __aeabi_ddiv + 844
        0x08000d6a:    1849        I.      ADDS     r1,r1,r1
        0x08000d6c:    4613        .F      MOV      r3,r2
        0x08000d6e:    4164        dA      ADCS     r4,r4,r4
        0x08000d70:    9d08        ..      LDR      r5,[sp,#0x20]
        0x08000d72:    0ace        ..      LSRS     r6,r1,#11
        0x08000d74:    142d        -.      ASRS     r5,r5,#16
        0x08000d76:    195d        ].      ADDS     r5,r3,r5
        0x08000d78:    054b        K.      LSLS     r3,r1,#21
        0x08000d7a:    0567        g.      LSLS     r7,r4,#21
        0x08000d7c:    0ae1        ..      LSRS     r1,r4,#11
        0x08000d7e:    052c        ,.      LSLS     r4,r5,#20
        0x08000d80:    190d        ..      ADDS     r5,r1,r4
        0x08000d82:    9908        ..      LDR      r1,[sp,#0x20]
        0x08000d84:    433e        >C      ORRS     r6,r6,r7
        0x08000d86:    07c9        ..      LSLS     r1,r1,#31
        0x08000d88:    4069        i@      EORS     r1,r1,r5
        0x08000d8a:    2b00        .+      CMP      r3,#0
        0x08000d8c:    d008        ..      BEQ      0x8000da0 ; __aeabi_ddiv + 892
        0x08000d8e:    4093        .@      LSLS     r3,r3,r2
        0x08000d90:    d306        ..      BCC      0x8000da0 ; __aeabi_ddiv + 892
        0x08000d92:    2200        ."      MOVS     r2,#0
        0x08000d94:    1c76        v.      ADDS     r6,r6,#1
        0x08000d96:    4151        QA      ADCS     r1,r1,r2
        0x08000d98:    2b00        .+      CMP      r3,#0
        0x08000d9a:    d101        ..      BNE      0x8000da0 ; __aeabi_ddiv + 892
        0x08000d9c:    0876        v.      LSRS     r6,r6,#1
        0x08000d9e:    0076        v.      LSLS     r6,r6,#1
        0x08000da0:    4a1c        .J      LDR      r2,[pc,#112] ; [0x8000e14] = 0x7ff00000
        0x08000da2:    2d00        .-      CMP      r5,#0
        0x08000da4:    db43        C.      BLT      0x8000e2e ; __aeabi_ddiv + 1034
        0x08000da6:    4215        .B      TST      r5,r2
        0x08000da8:    d041        A.      BEQ      0x8000e2e ; __aeabi_ddiv + 1034
        0x08000daa:    43aa        .C      BICS     r2,r2,r5
        0x08000dac:    d03f        ?.      BEQ      0x8000e2e ; __aeabi_ddiv + 1034
        0x08000dae:    4630        0F      MOV      r0,r6
        0x08000db0:    b00b        ..      ADD      sp,sp,#0x2c
        0x08000db2:    bdf0        ..      POP      {r4-r7,pc}
        0x08000db4:    1806        ..      ADDS     r6,r0,r0
        0x08000db6:    460d        .F      MOV      r5,r1
        0x08000db8:    414d        MA      ADCS     r5,r5,r1
        0x08000dba:    4c17        .L      LDR      r4,[pc,#92] ; [0x8000e18] = 0xffe00000
        0x08000dbc:    4276        vB      RSBS     r6,r6,#0
        0x08000dbe:    41ac        .A      SBCS     r4,r4,r5
        0x08000dc0:    d31a        ..      BCC      0x8000df8 ; __aeabi_ddiv + 980
        0x08000dc2:    1895        ..      ADDS     r5,r2,r2
        0x08000dc4:    461c        .F      MOV      r4,r3
        0x08000dc6:    415c        \A      ADCS     r4,r4,r3
        0x08000dc8:    4a13        .J      LDR      r2,[pc,#76] ; [0x8000e18] = 0xffe00000
        0x08000dca:    426d        mB      RSBS     r5,r5,#0
        0x08000dcc:    41a2        .A      SBCS     r2,r2,r4
        0x08000dce:    d313        ..      BCC      0x8000df8 ; __aeabi_ddiv + 980
        0x08000dd0:    2201        ."      MOVS     r2,#1
        0x08000dd2:    0552        R.      LSLS     r2,r2,#21
        0x08000dd4:    004c        L.      LSLS     r4,r1,#1
        0x08000dd6:    42d4        .B      CMN      r4,r2
        0x08000dd8:    d10a        ..      BNE      0x8000df0 ; __aeabi_ddiv + 972
        0x08000dda:    005c        \.      LSLS     r4,r3,#1
        0x08000ddc:    42d4        .B      CMN      r4,r2
        0x08000dde:    d00b        ..      BEQ      0x8000df8 ; __aeabi_ddiv + 980
        0x08000de0:    404b        K@      EORS     r3,r3,r1
        0x08000de2:    d502        ..      BPL      0x8000dea ; __aeabi_ddiv + 966
        0x08000de4:    0292        ..      LSLS     r2,r2,#10
        0x08000de6:    4311        .C      ORRS     r1,r1,r2
        0x08000de8:    e7e2        ..      B        0x8000db0 ; __aeabi_ddiv + 908
        0x08000dea:    0049        I.      LSLS     r1,r1,#1
        0x08000dec:    0849        I.      LSRS     r1,r1,#1
        0x08000dee:    e7df        ..      B        0x8000db0 ; __aeabi_ddiv + 908
        0x08000df0:    4059        Y@      EORS     r1,r1,r3
        0x08000df2:    0fc9        ..      LSRS     r1,r1,#31
        0x08000df4:    07c9        ..      LSLS     r1,r1,#31
        0x08000df6:    e018        ..      B        0x8000e2a ; __aeabi_ddiv + 1030
        0x08000df8:    2000        .       MOVS     r0,#0
        0x08000dfa:    4908        .I      LDR      r1,[pc,#32] ; [0x8000e1c] = 0x7ff80000
        0x08000dfc:    e7d8        ..      B        0x8000db0 ; __aeabi_ddiv + 908
        0x08000dfe:    4805        .H      LDR      r0,[pc,#20] ; [0x8000e14] = 0x7ff00000
        0x08000e00:    4201        .B      TST      r1,r0
        0x08000e02:    d10d        ..      BNE      0x8000e20 ; __aeabi_ddiv + 1020
        0x08000e04:    4203        .B      TST      r3,r0
        0x08000e06:    d0f7        ..      BEQ      0x8000df8 ; __aeabi_ddiv + 980
        0x08000e08:    e7f2        ..      B        0x8000df0 ; __aeabi_ddiv + 972
    $d
        0x08000e0a:    0000        ..      DCW    0
        0x08000e0c:    07ff0000    ....    DCD    134152192
        0x08000e10:    000036f0    .6..    DCD    14064
        0x08000e14:    7ff00000    ....    DCD    2146435072
        0x08000e18:    ffe00000    ....    DCD    4292870144
        0x08000e1c:    7ff80000    ....    DCD    2146959360
    $t
        0x08000e20:    4811        .H      LDR      r0,[pc,#68] ; [0x8000e68] = 0x7fffffff
        0x08000e22:    4059        Y@      EORS     r1,r1,r3
        0x08000e24:    4301        .C      ORRS     r1,r1,r0
        0x08000e26:    12c0        ..      ASRS     r0,r0,#11
        0x08000e28:    4041        A@      EORS     r1,r1,r0
        0x08000e2a:    2000        .       MOVS     r0,#0
        0x08000e2c:    e7c0        ..      B        0x8000db0 ; __aeabi_ddiv + 908
        0x08000e2e:    2301        .#      MOVS     r3,#1
        0x08000e30:    9a08        ..      LDR      r2,[sp,#0x20]
        0x08000e32:    069b        ..      LSLS     r3,r3,#26
        0x08000e34:    429a        .B      CMP      r2,r3
        0x08000e36:    dc05        ..      BGT      0x8000e44 ; __aeabi_ddiv + 1056
        0x08000e38:    2203        ."      MOVS     r2,#3
        0x08000e3a:    0752        R.      LSLS     r2,r2,#29
        0x08000e3c:    1889        ..      ADDS     r1,r1,r2
        0x08000e3e:    0fc9        ..      LSRS     r1,r1,#31
        0x08000e40:    07c9        ..      LSLS     r1,r1,#31
        0x08000e42:    e7b5        ..      B        0x8000db0 ; __aeabi_ddiv + 908
        0x08000e44:    2205        ."      MOVS     r2,#5
        0x08000e46:    0752        R.      LSLS     r2,r2,#29
        0x08000e48:    1889        ..      ADDS     r1,r1,r2
        0x08000e4a:    4a07        .J      LDR      r2,[pc,#28] ; [0x8000e68] = 0x7fffffff
        0x08000e4c:    4311        .C      ORRS     r1,r1,r2
        0x08000e4e:    12d2        ..      ASRS     r2,r2,#11
        0x08000e50:    4051        Q@      EORS     r1,r1,r2
        0x08000e52:    e7ad        ..      B        0x8000db0 ; __aeabi_ddiv + 908
    _drdiv
        0x08000e54:    b570        p.      PUSH     {r4-r6,lr}
        0x08000e56:    4615        .F      MOV      r5,r2
        0x08000e58:    461c        .F      MOV      r4,r3
        0x08000e5a:    4602        .F      MOV      r2,r0
        0x08000e5c:    460b        .F      MOV      r3,r1
        0x08000e5e:    4628        (F      MOV      r0,r5
        0x08000e60:    4621        !F      MOV      r1,r4
        0x08000e62:    f7fffddf    ....    BL       __aeabi_ddiv ; 0x8000a24
        0x08000e66:    bd70        p.      POP      {r4-r6,pc}
    $d
        0x08000e68:    7fffffff    ....    DCD    2147483647
    $t
    .text
    __aeabi_d2uiz
    _dfixu
        0x08000e6c:    4603        .F      MOV      r3,r0
        0x08000e6e:    02ca        ..      LSLS     r2,r1,#11
        0x08000e70:    0d40        @.      LSRS     r0,r0,#21
        0x08000e72:    b510        ..      PUSH     {r4,lr}
        0x08000e74:    4310        .C      ORRS     r0,r0,r2
        0x08000e76:    150a        ..      ASRS     r2,r1,#20
        0x08000e78:    d004        ..      BEQ      0x8000e84 ; __aeabi_d2uiz + 24
        0x08000e7a:    2401        .$      MOVS     r4,#1
        0x08000e7c:    07e4        ..      LSLS     r4,r4,#31
        0x08000e7e:    4320         C      ORRS     r0,r0,r4
        0x08000e80:    2a00        .*      CMP      r2,#0
        0x08000e82:    db05        ..      BLT      0x8000e90 ; __aeabi_d2uiz + 36
        0x08000e84:    4c0a        .L      LDR      r4,[pc,#40] ; [0x8000eb0] = 0x41e
        0x08000e86:    1aa2        ..      SUBS     r2,r4,r2
        0x08000e88:    d404        ..      BMI      0x8000e94 ; __aeabi_d2uiz + 40
        0x08000e8a:    40d0        .@      LSRS     r0,r0,r2
        0x08000e8c:    2aff        .*      CMP      r2,#0xff
        0x08000e8e:    dd00        ..      BLE      0x8000e92 ; __aeabi_d2uiz + 38
        0x08000e90:    2000        .       MOVS     r0,#0
        0x08000e92:    bd10        ..      POP      {r4,pc}
        0x08000e94:    004a        J.      LSLS     r2,r1,#1
        0x08000e96:    2b00        .+      CMP      r3,#0
        0x08000e98:    d001        ..      BEQ      0x8000e9e ; __aeabi_d2uiz + 50
        0x08000e9a:    2001        .       MOVS     r0,#1
        0x08000e9c:    e000        ..      B        0x8000ea0 ; __aeabi_d2uiz + 52
        0x08000e9e:    2000        .       MOVS     r0,#0
        0x08000ea0:    1810        ..      ADDS     r0,r2,r0
        0x08000ea2:    2201        ."      MOVS     r2,#1
        0x08000ea4:    0552        R.      LSLS     r2,r2,#21
        0x08000ea6:    42d0        .B      CMN      r0,r2
        0x08000ea8:    d8f2        ..      BHI      0x8000e90 ; __aeabi_d2uiz + 36
        0x08000eaa:    17c8        ..      ASRS     r0,r1,#31
        0x08000eac:    43c0        .C      MVNS     r0,r0
        0x08000eae:    bd10        ..      POP      {r4,pc}
    $d
        0x08000eb0:    0000041e    ....    DCD    1054
    $t
    .text
    __aeabi_i2d_normalise
        0x08000eb4:    221f        ."      MOVS     r2,#0x1f
        0x08000eb6:    0c03        ..      LSRS     r3,r0,#16
        0x08000eb8:    d102        ..      BNE      0x8000ec0 ; __aeabi_i2d_normalise + 12
        0x08000eba:    220f        ."      MOVS     r2,#0xf
        0x08000ebc:    0400        ..      LSLS     r0,r0,#16
        0x08000ebe:    d002        ..      BEQ      0x8000ec6 ; __aeabi_i2d_normalise + 18
        0x08000ec0:    0e03        ..      LSRS     r3,r0,#24
        0x08000ec2:    d003        ..      BEQ      0x8000ecc ; __aeabi_i2d_normalise + 24
        0x08000ec4:    e004        ..      B        0x8000ed0 ; __aeabi_i2d_normalise + 28
        0x08000ec6:    2000        .       MOVS     r0,#0
        0x08000ec8:    4601        .F      MOV      r1,r0
        0x08000eca:    4770        pG      BX       lr
        0x08000ecc:    0200        ..      LSLS     r0,r0,#8
        0x08000ece:    3a08        .:      SUBS     r2,r2,#8
        0x08000ed0:    0f03        ..      LSRS     r3,r0,#28
        0x08000ed2:    d101        ..      BNE      0x8000ed8 ; __aeabi_i2d_normalise + 36
        0x08000ed4:    0100        ..      LSLS     r0,r0,#4
        0x08000ed6:    1f12        ..      SUBS     r2,r2,#4
        0x08000ed8:    0f83        ..      LSRS     r3,r0,#30
        0x08000eda:    d101        ..      BNE      0x8000ee0 ; __aeabi_i2d_normalise + 44
        0x08000edc:    0080        ..      LSLS     r0,r0,#2
        0x08000ede:    1e92        ..      SUBS     r2,r2,#2
        0x08000ee0:    2800        .(      CMP      r0,#0
        0x08000ee2:    db01        ..      BLT      0x8000ee8 ; __aeabi_i2d_normalise + 52
        0x08000ee4:    0040        @.      LSLS     r0,r0,#1
        0x08000ee6:    1e52        R.      SUBS     r2,r2,#1
        0x08000ee8:    0512        ..      LSLS     r2,r2,#20
        0x08000eea:    1851        Q.      ADDS     r1,r2,r1
        0x08000eec:    0542        B.      LSLS     r2,r0,#21
        0x08000eee:    12c0        ..      ASRS     r0,r0,#11
        0x08000ef0:    1841        A.      ADDS     r1,r0,r1
        0x08000ef2:    4610        .F      MOV      r0,r2
        0x08000ef4:    4770        pG      BX       lr
    __aeabi_i2d
    _dflt
        0x08000ef6:    0fc1        ..      LSRS     r1,r0,#31
        0x08000ef8:    07c9        ..      LSLS     r1,r1,#31
        0x08000efa:    d000        ..      BEQ      0x8000efe ; __aeabi_i2d + 8
        0x08000efc:    4240        @B      RSBS     r0,r0,#0
        0x08000efe:    2201        ."      MOVS     r2,#1
        0x08000f00:    0792        ..      LSLS     r2,r2,#30
        0x08000f02:    4311        .C      ORRS     r1,r1,r2
        0x08000f04:    e7d6        ..      B        __aeabi_i2d_normalise ; 0x8000eb4
    __aeabi_ui2d
    _dfltu
        0x08000f06:    2101        .!      MOVS     r1,#1
        0x08000f08:    0789        ..      LSLS     r1,r1,#30
        0x08000f0a:    e7d3        ..      B        __aeabi_i2d_normalise ; 0x8000eb4
    .text
    __aeabi_dmul
    _dmul
        0x08000f0c:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08000f0e:    4c8b        .L      LDR      r4,[pc,#556] ; [0x800113c] = 0x7ff0000
        0x08000f10:    090f        ..      LSRS     r7,r1,#4
        0x08000f12:    4625        %F      MOV      r5,r4
        0x08000f14:    b089        ..      SUB      sp,sp,#0x24
        0x08000f16:    43bd        .C      BICS     r5,r5,r7
        0x08000f18:    d07b        {.      BEQ      0x8001012 ; __aeabi_dmul + 262
        0x08000f1a:    091d        ..      LSRS     r5,r3,#4
        0x08000f1c:    4626        &F      MOV      r6,r4
        0x08000f1e:    43ae        .C      BICS     r6,r6,r5
        0x08000f20:    d0fa        ..      BEQ      0x8000f18 ; __aeabi_dmul + 12
        0x08000f22:    460e        .F      MOV      r6,r1
        0x08000f24:    405e        ^@      EORS     r6,r6,r3
        0x08000f26:    4027        '@      ANDS     r7,r7,r4
        0x08000f28:    0ff6        ..      LSRS     r6,r6,#31
        0x08000f2a:    433e        >C      ORRS     r6,r6,r7
        0x08000f2c:    4025        %@      ANDS     r5,r5,r4
        0x08000f2e:    d071        q.      BEQ      0x8001014 ; __aeabi_dmul + 264
        0x08000f30:    0124        $.      LSLS     r4,r4,#4
        0x08000f32:    4221        !B      TST      r1,r4
        0x08000f34:    d0fb        ..      BEQ      0x8000f2e ; __aeabi_dmul + 34
        0x08000f36:    24ff        .$      MOVS     r4,#0xff
        0x08000f38:    19ad        ..      ADDS     r5,r5,r6
        0x08000f3a:    04a4        ..      LSLS     r4,r4,#18
        0x08000f3c:    1b2d        -.      SUBS     r5,r5,r4
        0x08000f3e:    9503        ..      STR      r5,[sp,#0xc]
        0x08000f40:    2501        .%      MOVS     r5,#1
        0x08000f42:    052d        -.      LSLS     r5,r5,#20
        0x08000f44:    02db        ..      LSLS     r3,r3,#11
        0x08000f46:    0adb        ..      LSRS     r3,r3,#11
        0x08000f48:    02c9        ..      LSLS     r1,r1,#11
        0x08000f4a:    432b        +C      ORRS     r3,r3,r5
        0x08000f4c:    0ac9        ..      LSRS     r1,r1,#11
        0x08000f4e:    4329        )C      ORRS     r1,r1,r5
        0x08000f50:    011e        ..      LSLS     r6,r3,#4
        0x08000f52:    0109        ..      LSLS     r1,r1,#4
        0x08000f54:    0f04        ..      LSRS     r4,r0,#28
        0x08000f56:    0f13        ..      LSRS     r3,r2,#28
        0x08000f58:    0105        ..      LSLS     r5,r0,#4
        0x08000f5a:    4321        !C      ORRS     r1,r1,r4
        0x08000f5c:    0117        ..      LSLS     r7,r2,#4
        0x08000f5e:    0b88        ..      LSRS     r0,r1,#14
        0x08000f60:    0382        ..      LSLS     r2,r0,#14
        0x08000f62:    4391        .C      BICS     r1,r1,r2
        0x08000f64:    092d        -.      LSRS     r5,r5,#4
        0x08000f66:    468c        .F      MOV      r12,r1
        0x08000f68:    0ba9        ..      LSRS     r1,r5,#14
        0x08000f6a:    431e        .C      ORRS     r6,r6,r3
        0x08000f6c:    038a        ..      LSLS     r2,r1,#14
        0x08000f6e:    4395        .C      BICS     r5,r5,r2
        0x08000f70:    0bb3        ..      LSRS     r3,r6,#14
        0x08000f72:    039a        ..      LSLS     r2,r3,#14
        0x08000f74:    4396        .C      BICS     r6,r6,r2
        0x08000f76:    093f        ?.      LSRS     r7,r7,#4
        0x08000f78:    0bba        ..      LSRS     r2,r7,#14
        0x08000f7a:    0394        ..      LSLS     r4,r2,#14
        0x08000f7c:    43a7        .C      BICS     r7,r7,r4
        0x08000f7e:    9602        ..      STR      r6,[sp,#8]
        0x08000f80:    462e        .F      MOV      r6,r5
        0x08000f82:    437e        ~C      MULS     r6,r7,r6
        0x08000f84:    9704        ..      STR      r7,[sp,#0x10]
        0x08000f86:    46b6        .F      MOV      lr,r6
        0x08000f88:    194e        N.      ADDS     r6,r1,r5
        0x08000f8a:    19d7        ..      ADDS     r7,r2,r7
        0x08000f8c:    460c        .F      MOV      r4,r1
        0x08000f8e:    9601        ..      STR      r6,[sp,#4]
        0x08000f90:    4354        TC      MULS     r4,r2,r4
        0x08000f92:    9705        ..      STR      r7,[sp,#0x14]
        0x08000f94:    437e        ~C      MULS     r6,r7,r6
        0x08000f96:    1b37        7.      SUBS     r7,r6,r4
        0x08000f98:    4676        vF      MOV      r6,lr
        0x08000f9a:    1bbf        ..      SUBS     r7,r7,r6
        0x08000f9c:    0136        6.      LSLS     r6,r6,#4
        0x08000f9e:    46b6        .F      MOV      lr,r6
        0x08000fa0:    0bbe        ..      LSRS     r6,r7,#14
        0x08000fa2:    1936        6.      ADDS     r6,r6,r4
        0x08000fa4:    9600        ..      STR      r6,[sp,#0]
        0x08000fa6:    4676        vF      MOV      r6,lr
        0x08000fa8:    04bc        ..      LSLS     r4,r7,#18
        0x08000faa:    1937        7.      ADDS     r7,r6,r4
        0x08000fac:    9c00        ..      LDR      r4,[sp,#0]
        0x08000fae:    d301        ..      BCC      0x8000fb4 ; __aeabi_dmul + 168
        0x08000fb0:    1c64        d.      ADDS     r4,r4,#1
        0x08000fb2:    9400        ..      STR      r4,[sp,#0]
        0x08000fb4:    0064        d.      LSLS     r4,r4,#1
        0x08000fb6:    2f00        ./      CMP      r7,#0
        0x08000fb8:    d001        ..      BEQ      0x8000fbe ; __aeabi_dmul + 178
        0x08000fba:    2601        .&      MOVS     r6,#1
        0x08000fbc:    4334        4C      ORRS     r4,r4,r6
        0x08000fbe:    9e02        ..      LDR      r6,[sp,#8]
        0x08000fc0:    9f04        ..      LDR      r7,[sp,#0x10]
        0x08000fc2:    4375        uC      MULS     r5,r6,r5
        0x08000fc4:    4666        fF      MOV      r6,r12
        0x08000fc6:    437e        ~C      MULS     r6,r7,r6
        0x08000fc8:    9604        ..      STR      r6,[sp,#0x10]
        0x08000fca:    0076        v.      LSLS     r6,r6,#1
        0x08000fcc:    1934        4.      ADDS     r4,r6,r4
        0x08000fce:    006e        n.      LSLS     r6,r5,#1
        0x08000fd0:    1934        4.      ADDS     r4,r6,r4
        0x08000fd2:    9400        ..      STR      r4,[sp,#0]
        0x08000fd4:    9c02        ..      LDR      r4,[sp,#8]
        0x08000fd6:    9e01        ..      LDR      r6,[sp,#4]
        0x08000fd8:    191c        ..      ADDS     r4,r3,r4
        0x08000fda:    4366        fC      MULS     r6,r4,r6
        0x08000fdc:    1b75        u.      SUBS     r5,r6,r5
        0x08000fde:    46ae        .F      MOV      lr,r5
        0x08000fe0:    9406        ..      STR      r4,[sp,#0x18]
        0x08000fe2:    4665        eF      MOV      r5,r12
        0x08000fe4:    1945        E.      ADDS     r5,r0,r5
        0x08000fe6:    9c05        ..      LDR      r4,[sp,#0x14]
        0x08000fe8:    9505        ..      STR      r5,[sp,#0x14]
        0x08000fea:    436c        lC      MULS     r4,r5,r4
        0x08000fec:    4359        YC      MULS     r1,r3,r1
        0x08000fee:    4675        uF      MOV      r5,lr
        0x08000ff0:    9108        ..      STR      r1,[sp,#0x20]
        0x08000ff2:    1a69        i.      SUBS     r1,r5,r1
        0x08000ff4:    9101        ..      STR      r1,[sp,#4]
        0x08000ff6:    9e04        ..      LDR      r6,[sp,#0x10]
        0x08000ff8:    4601        .F      MOV      r1,r0
        0x08000ffa:    4351        QC      MULS     r1,r2,r1
        0x08000ffc:    1ba4        ..      SUBS     r4,r4,r6
        0x08000ffe:    9104        ..      STR      r1,[sp,#0x10]
        0x08001000:    1a61        a.      SUBS     r1,r4,r1
        0x08001002:    9c00        ..      LDR      r4,[sp,#0]
        0x08001004:    9107        ..      STR      r1,[sp,#0x1c]
        0x08001006:    06e1        ..      LSLS     r1,r4,#27
        0x08001008:    d005        ..      BEQ      0x8001016 ; __aeabi_dmul + 266
        0x0800100a:    0961        a.      LSRS     r1,r4,#5
        0x0800100c:    2201        ."      MOVS     r2,#1
        0x0800100e:    4311        .C      ORRS     r1,r1,r2
        0x08001010:    e002        ..      B        0x8001018 ; __aeabi_dmul + 268
        0x08001012:    e072        r.      B        0x80010fa ; __aeabi_dmul + 494
        0x08001014:    e06e        n.      B        0x80010f4 ; __aeabi_dmul + 488
        0x08001016:    0961        a.      LSRS     r1,r4,#5
        0x08001018:    9d08        ..      LDR      r5,[sp,#0x20]
        0x0800101a:    2700        .'      MOVS     r7,#0
        0x0800101c:    0a2c        ,.      LSRS     r4,r5,#8
        0x0800101e:    062d        -.      LSLS     r5,r5,#24
        0x08001020:    1869        i.      ADDS     r1,r5,r1
        0x08001022:    9d04        ..      LDR      r5,[sp,#0x10]
        0x08001024:    417c        |A      ADCS     r4,r4,r7
        0x08001026:    0a2a        *.      LSRS     r2,r5,#8
        0x08001028:    062d        -.      LSLS     r5,r5,#24
        0x0800102a:    1869        i.      ADDS     r1,r5,r1
        0x0800102c:    9d01        ..      LDR      r5,[sp,#4]
        0x0800102e:    4162        bA      ADCS     r2,r2,r4
        0x08001030:    0dac        ..      LSRS     r4,r5,#22
        0x08001032:    02ad        ..      LSLS     r5,r5,#10
        0x08001034:    186d        m.      ADDS     r5,r5,r1
        0x08001036:    4154        TA      ADCS     r4,r4,r2
        0x08001038:    9a07        ..      LDR      r2,[sp,#0x1c]
        0x0800103a:    0d91        ..      LSRS     r1,r2,#22
        0x0800103c:    0292        ..      LSLS     r2,r2,#10
        0x0800103e:    1955        U.      ADDS     r5,r2,r5
        0x08001040:    4161        aA      ADCS     r1,r1,r4
        0x08001042:    9a02        ..      LDR      r2,[sp,#8]
        0x08001044:    4664        dF      MOV      r4,r12
        0x08001046:    4358        XC      MULS     r0,r3,r0
        0x08001048:    4354        TC      MULS     r4,r2,r4
        0x0800104a:    9b06        ..      LDR      r3,[sp,#0x18]
        0x0800104c:    9a05        ..      LDR      r2,[sp,#0x14]
        0x0800104e:    435a        ZC      MULS     r2,r3,r2
        0x08001050:    1a12        ..      SUBS     r2,r2,r0
        0x08001052:    1b13        ..      SUBS     r3,r2,r4
        0x08001054:    0e9a        ..      LSRS     r2,r3,#26
        0x08001056:    019b        ..      LSLS     r3,r3,#6
        0x08001058:    185b        [.      ADDS     r3,r3,r1
        0x0800105a:    417a        zA      ADCS     r2,r2,r7
        0x0800105c:    0b01        ..      LSRS     r1,r0,#12
        0x0800105e:    0500        ..      LSLS     r0,r0,#20
        0x08001060:    18c3        ..      ADDS     r3,r0,r3
        0x08001062:    4151        QA      ADCS     r1,r1,r2
        0x08001064:    0a22        ".      LSRS     r2,r4,#8
        0x08001066:    0620         .      LSLS     r0,r4,#24
        0x08001068:    1944        D.      ADDS     r4,r0,r5
        0x0800106a:    415a        ZA      ADCS     r2,r2,r3
        0x0800106c:    429a        .B      CMP      r2,r3
        0x0800106e:    d200        ..      BCS      0x8001072 ; __aeabi_dmul + 358
        0x08001070:    1c49        I.      ADDS     r1,r1,#1
        0x08001072:    2001        .       MOVS     r0,#1
        0x08001074:    0240        @.      LSLS     r0,r0,#9
        0x08001076:    4281        .B      CMP      r1,r0
        0x08001078:    d303        ..      BCC      0x8001082 ; __aeabi_dmul + 374
        0x0800107a:    2315        .#      MOVS     r3,#0x15
        0x0800107c:    2602        .&      MOVS     r6,#2
        0x0800107e:    43f6        .C      MVNS     r6,r6
        0x08001080:    e002        ..      B        0x8001088 ; __aeabi_dmul + 380
        0x08001082:    2314        .#      MOVS     r3,#0x14
        0x08001084:    2603        .&      MOVS     r6,#3
        0x08001086:    43f6        .C      MVNS     r6,r6
        0x08001088:    2020                MOVS     r0,#0x20
        0x0800108a:    1ac5        ..      SUBS     r5,r0,r3
        0x0800108c:    40a9        .@      LSLS     r1,r1,r5
        0x0800108e:    4617        .F      MOV      r7,r2
        0x08001090:    40af        .@      LSLS     r7,r7,r5
        0x08001092:    40da        .@      LSRS     r2,r2,r3
        0x08001094:    430a        .C      ORRS     r2,r2,r1
        0x08001096:    4620         F      MOV      r0,r4
        0x08001098:    9903        ..      LDR      r1,[sp,#0xc]
        0x0800109a:    40d8        .@      LSRS     r0,r0,r3
        0x0800109c:    1409        ..      ASRS     r1,r1,#16
        0x0800109e:    1873        s.      ADDS     r3,r6,r1
        0x080010a0:    0519        ..      LSLS     r1,r3,#20
        0x080010a2:    1851        Q.      ADDS     r1,r2,r1
        0x080010a4:    9a03        ..      LDR      r2,[sp,#0xc]
        0x080010a6:    4338        8C      ORRS     r0,r0,r7
        0x080010a8:    07d2        ..      LSLS     r2,r2,#31
        0x080010aa:    4051        Q@      EORS     r1,r1,r2
        0x080010ac:    40ac        .@      LSLS     r4,r4,r5
        0x080010ae:    d009        ..      BEQ      0x80010c4 ; __aeabi_dmul + 440
        0x080010b0:    2201        ."      MOVS     r2,#1
        0x080010b2:    4094        .@      LSLS     r4,r4,r2
        0x080010b4:    d306        ..      BCC      0x80010c4 ; __aeabi_dmul + 440
        0x080010b6:    2200        ."      MOVS     r2,#0
        0x080010b8:    1c40        @.      ADDS     r0,r0,#1
        0x080010ba:    4151        QA      ADCS     r1,r1,r2
        0x080010bc:    2c00        .,      CMP      r4,#0
        0x080010be:    d101        ..      BNE      0x80010c4 ; __aeabi_dmul + 440
        0x080010c0:    0840        @.      LSRS     r0,r0,#1
        0x080010c2:    0040        @.      LSLS     r0,r0,#1
        0x080010c4:    4a1e        .J      LDR      r2,[pc,#120] ; [0x8001140] = 0x7fe
        0x080010c6:    4293        .B      CMP      r3,r2
        0x080010c8:    d312        ..      BCC      0x80010f0 ; __aeabi_dmul + 484
        0x080010ca:    2201        ."      MOVS     r2,#1
        0x080010cc:    9803        ..      LDR      r0,[sp,#0xc]
        0x080010ce:    0692        ..      LSLS     r2,r2,#26
        0x080010d0:    4290        .B      CMP      r0,r2
        0x080010d2:    db07        ..      BLT      0x80010e4 ; __aeabi_dmul + 472
        0x080010d4:    2005        .       MOVS     r0,#5
        0x080010d6:    0740        @.      LSLS     r0,r0,#29
        0x080010d8:    1809        ..      ADDS     r1,r1,r0
        0x080010da:    481a        .H      LDR      r0,[pc,#104] ; [0x8001144] = 0x7fffffff
        0x080010dc:    4301        .C      ORRS     r1,r1,r0
        0x080010de:    12c0        ..      ASRS     r0,r0,#11
        0x080010e0:    4041        A@      EORS     r1,r1,r0
        0x080010e2:    e004        ..      B        0x80010ee ; __aeabi_dmul + 482
        0x080010e4:    2003        .       MOVS     r0,#3
        0x080010e6:    0740        @.      LSLS     r0,r0,#29
        0x080010e8:    1808        ..      ADDS     r0,r1,r0
        0x080010ea:    0fc1        ..      LSRS     r1,r0,#31
        0x080010ec:    07c9        ..      LSLS     r1,r1,#31
        0x080010ee:    2000        .       MOVS     r0,#0
        0x080010f0:    b009        ..      ADD      sp,sp,#0x24
        0x080010f2:    bdf0        ..      POP      {r4-r7,pc}
        0x080010f4:    2000        .       MOVS     r0,#0
        0x080010f6:    07f1        ..      LSLS     r1,r6,#31
        0x080010f8:    e7fa        ..      B        0x80010f0 ; __aeabi_dmul + 484
        0x080010fa:    1805        ..      ADDS     r5,r0,r0
        0x080010fc:    460c        .F      MOV      r4,r1
        0x080010fe:    414c        LA      ADCS     r4,r4,r1
        0x08001100:    4811        .H      LDR      r0,[pc,#68] ; [0x8001148] = 0xffe00000
        0x08001102:    426d        mB      RSBS     r5,r5,#0
        0x08001104:    41a0        .A      SBCS     r0,r0,r4
        0x08001106:    d315        ..      BCC      0x8001134 ; __aeabi_dmul + 552
        0x08001108:    1894        ..      ADDS     r4,r2,r2
        0x0800110a:    461a        .F      MOV      r2,r3
        0x0800110c:    415a        ZA      ADCS     r2,r2,r3
        0x0800110e:    480e        .H      LDR      r0,[pc,#56] ; [0x8001148] = 0xffe00000
        0x08001110:    4264        dB      RSBS     r4,r4,#0
        0x08001112:    4190        .A      SBCS     r0,r0,r2
        0x08001114:    d30e        ..      BCC      0x8001134 ; __aeabi_dmul + 552
        0x08001116:    2001        .       MOVS     r0,#1
        0x08001118:    004a        J.      LSLS     r2,r1,#1
        0x0800111a:    0540        @.      LSLS     r0,r0,#21
        0x0800111c:    4282        .B      CMP      r2,r0
        0x0800111e:    d309        ..      BCC      0x8001134 ; __aeabi_dmul + 552
        0x08001120:    005a        Z.      LSLS     r2,r3,#1
        0x08001122:    4282        .B      CMP      r2,r0
        0x08001124:    d306        ..      BCC      0x8001134 ; __aeabi_dmul + 552
        0x08001126:    4059        Y@      EORS     r1,r1,r3
        0x08001128:    0fc9        ..      LSRS     r1,r1,#31
        0x0800112a:    4a08        .J      LDR      r2,[pc,#32] ; [0x800114c] = 0x7ff00000
        0x0800112c:    07c9        ..      LSLS     r1,r1,#31
        0x0800112e:    2000        .       MOVS     r0,#0
        0x08001130:    4311        .C      ORRS     r1,r1,r2
        0x08001132:    e7dd        ..      B        0x80010f0 ; __aeabi_dmul + 484
        0x08001134:    2000        .       MOVS     r0,#0
        0x08001136:    4906        .I      LDR      r1,[pc,#24] ; [0x8001150] = 0x7ff80000
        0x08001138:    e7da        ..      B        0x80010f0 ; __aeabi_dmul + 484
    $d
        0x0800113a:    0000        ..      DCW    0
        0x0800113c:    07ff0000    ....    DCD    134152192
        0x08001140:    000007fe    ....    DCD    2046
        0x08001144:    7fffffff    ....    DCD    2147483647
        0x08001148:    ffe00000    ....    DCD    4292870144
        0x0800114c:    7ff00000    ....    DCD    2146435072
        0x08001150:    7ff80000    ....    DCD    2146959360
    $t
    .text
    __I$use$semihosting
    __use_no_semihosting_swi
        0x08001154:    4770        pG      BX       lr
    .text
    _printf_int_common
        0x08001156:    b5ff        ..      PUSH     {r0-r7,lr}
        0x08001158:    4604        .F      MOV      r4,r0
        0x0800115a:    460d        .F      MOV      r5,r1
        0x0800115c:    b081        ..      SUB      sp,sp,#4
        0x0800115e:    3024        $0      ADDS     r0,r0,#0x24
        0x08001160:    9000        ..      STR      r0,[sp,#0]
        0x08001162:    6821        !h      LDR      r1,[r4,#0]
        0x08001164:    0688        ..      LSLS     r0,r1,#26
        0x08001166:    d504        ..      BPL      0x8001172 ; _printf_int_common + 28
        0x08001168:    2210        ."      MOVS     r2,#0x10
        0x0800116a:    69e0        .i      LDR      r0,[r4,#0x1c]
        0x0800116c:    4391        .C      BICS     r1,r1,r2
        0x0800116e:    6021        !`      STR      r1,[r4,#0]
        0x08001170:    e000        ..      B        0x8001174 ; _printf_int_common + 30
        0x08001172:    2001        .       MOVS     r0,#1
        0x08001174:    42a8        .B      CMP      r0,r5
        0x08001176:    dd01        ..      BLE      0x800117c ; _printf_int_common + 38
        0x08001178:    1b47        G.      SUBS     r7,r0,r5
        0x0800117a:    e000        ..      B        0x800117e ; _printf_int_common + 40
        0x0800117c:    2700        .'      MOVS     r7,#0
        0x0800117e:    9804        ..      LDR      r0,[sp,#0x10]
        0x08001180:    69a1        .i      LDR      r1,[r4,#0x18]
        0x08001182:    197a        z.      ADDS     r2,r7,r5
        0x08001184:    1810        ..      ADDS     r0,r2,r0
        0x08001186:    1a08        ..      SUBS     r0,r1,r0
        0x08001188:    61a0        .a      STR      r0,[r4,#0x18]
        0x0800118a:    7820         x      LDRB     r0,[r4,#0]
        0x0800118c:    06c0        ..      LSLS     r0,r0,#27
        0x0800118e:    d402        ..      BMI      0x8001196 ; _printf_int_common + 64
        0x08001190:    4620         F      MOV      r0,r4
        0x08001192:    46c0        .F      MOV      r8,r8
        0x08001194:    46c0        .F      MOV      r8,r8
        0x08001196:    2600        .&      MOVS     r6,#0
        0x08001198:    e008        ..      B        0x80011ac ; _printf_int_common + 86
        0x0800119a:    9803        ..      LDR      r0,[sp,#0xc]
        0x0800119c:    6862        bh      LDR      r2,[r4,#4]
        0x0800119e:    68a1        .h      LDR      r1,[r4,#8]
        0x080011a0:    5d80        .]      LDRB     r0,[r0,r6]
        0x080011a2:    4790        .G      BLX      r2
        0x080011a4:    6a20         j      LDR      r0,[r4,#0x20]
        0x080011a6:    1c40        @.      ADDS     r0,r0,#1
        0x080011a8:    1c76        v.      ADDS     r6,r6,#1
        0x080011aa:    6220         b      STR      r0,[r4,#0x20]
        0x080011ac:    9804        ..      LDR      r0,[sp,#0x10]
        0x080011ae:    4286        .B      CMP      r6,r0
        0x080011b0:    dbf3        ..      BLT      0x800119a ; _printf_int_common + 68
        0x080011b2:    7820         x      LDRB     r0,[r4,#0]
        0x080011b4:    06c0        ..      LSLS     r0,r0,#27
        0x080011b6:    d50a        ..      BPL      0x80011ce ; _printf_int_common + 120
        0x080011b8:    4620         F      MOV      r0,r4
        0x080011ba:    46c0        .F      MOV      r8,r8
        0x080011bc:    46c0        .F      MOV      r8,r8
        0x080011be:    e006        ..      B        0x80011ce ; _printf_int_common + 120
        0x080011c0:    6862        bh      LDR      r2,[r4,#4]
        0x080011c2:    68a1        .h      LDR      r1,[r4,#8]
        0x080011c4:    2030        0       MOVS     r0,#0x30
        0x080011c6:    4790        .G      BLX      r2
        0x080011c8:    6a20         j      LDR      r0,[r4,#0x20]
        0x080011ca:    1c40        @.      ADDS     r0,r0,#1
        0x080011cc:    6220         b      STR      r0,[r4,#0x20]
        0x080011ce:    4638        8F      MOV      r0,r7
        0x080011d0:    1e7f        ..      SUBS     r7,r7,#1
        0x080011d2:    2800        .(      CMP      r0,#0
        0x080011d4:    dcf4        ..      BGT      0x80011c0 ; _printf_int_common + 106
        0x080011d6:    e007        ..      B        0x80011e8 ; _printf_int_common + 146
        0x080011d8:    9800        ..      LDR      r0,[sp,#0]
        0x080011da:    6862        bh      LDR      r2,[r4,#4]
        0x080011dc:    68a1        .h      LDR      r1,[r4,#8]
        0x080011de:    5d40        @]      LDRB     r0,[r0,r5]
        0x080011e0:    4790        .G      BLX      r2
        0x080011e2:    6a20         j      LDR      r0,[r4,#0x20]
        0x080011e4:    1c40        @.      ADDS     r0,r0,#1
        0x080011e6:    6220         b      STR      r0,[r4,#0x20]
        0x080011e8:    4628        (F      MOV      r0,r5
        0x080011ea:    1e6d        m.      SUBS     r5,r5,#1
        0x080011ec:    2800        .(      CMP      r0,#0
        0x080011ee:    dcf3        ..      BGT      0x80011d8 ; _printf_int_common + 130
        0x080011f0:    4620         F      MOV      r0,r4
        0x080011f2:    46c0        .F      MOV      r8,r8
        0x080011f4:    46c0        .F      MOV      r8,r8
        0x080011f6:    7820         x      LDRB     r0,[r4,#0]
        0x080011f8:    0600        ..      LSLS     r0,r0,#24
        0x080011fa:    d502        ..      BPL      0x8001202 ; _printf_int_common + 172
        0x080011fc:    2002        .       MOVS     r0,#2
        0x080011fe:    b005        ..      ADD      sp,sp,#0x14
        0x08001200:    bdf0        ..      POP      {r4-r7,pc}
        0x08001202:    2001        .       MOVS     r0,#1
        0x08001204:    e7fb        ..      B        0x80011fe ; _printf_int_common + 168
    .text
    _printf_cs_common
        0x08001206:    b510        ..      PUSH     {r4,lr}
        0x08001208:    6943        Ci      LDR      r3,[r0,#0x14]
        0x0800120a:    2b00        .+      CMP      r3,#0
        0x0800120c:    d002        ..      BEQ      0x8001214 ; _printf_cs_common + 14
        0x0800120e:    46c0        .F      MOV      r8,r8
        0x08001210:    46c0        .F      MOV      r8,r8
        0x08001212:    e001        ..      B        0x8001218 ; _printf_cs_common + 18
        0x08001214:    f7fff8ca    ....    BL       _printf_str ; 0x80003ac
        0x08001218:    2001        .       MOVS     r0,#1
        0x0800121a:    bd10        ..      POP      {r4,pc}
    _printf_char
        0x0800121c:    7812        .x      LDRB     r2,[r2,#0]
        0x0800121e:    4601        .F      MOV      r1,r0
        0x08001220:    3124        $1      ADDS     r1,r1,#0x24
        0x08001222:    700a        .p      STRB     r2,[r1,#0]
        0x08001224:    2200        ."      MOVS     r2,#0
        0x08001226:    704a        Jp      STRB     r2,[r1,#1]
        0x08001228:    2201        ."      MOVS     r2,#1
        0x0800122a:    e7ec        ..      B        _printf_cs_common ; 0x8001206
    _printf_string
        0x0800122c:    6811        .h      LDR      r1,[r2,#0]
        0x0800122e:    2200        ."      MOVS     r2,#0
        0x08001230:    43d2        .C      MVNS     r2,r2
        0x08001232:    e7e8        ..      B        _printf_cs_common ; 0x8001206
    .text
    _printf_char_file
        0x08001234:    4b08        .K      LDR      r3,[pc,#32] ; [0x8001258] = 0xf5f
        0x08001236:    b570        p.      PUSH     {r4-r6,lr}
        0x08001238:    460d        .F      MOV      r5,r1
        0x0800123a:    447b        {D      ADD      r3,r3,pc
        0x0800123c:    f000f827    ..'.    BL       _printf_char_common ; 0x800128e
        0x08001240:    4604        .F      MOV      r4,r0
        0x08001242:    4628        (F      MOV      r0,r5
        0x08001244:    f000fcf4    ....    BL       ferror ; 0x8001c30
        0x08001248:    2800        .(      CMP      r0,#0
        0x0800124a:    d002        ..      BEQ      0x8001252 ; _printf_char_file + 30
        0x0800124c:    2000        .       MOVS     r0,#0
        0x0800124e:    43c0        .C      MVNS     r0,r0
        0x08001250:    bd70        p.      POP      {r4-r6,pc}
        0x08001252:    4620         F      MOV      r0,r4
        0x08001254:    bd70        p.      POP      {r4-r6,pc}
    $d
        0x08001256:    0000        ..      DCW    0
        0x08001258:    00000f5f    _...    DCD    3935
    $t
    .text
    __rt_udiv10
        0x0800125c:    4601        .F      MOV      r1,r0
        0x0800125e:    0880        ..      LSRS     r0,r0,#2
        0x08001260:    1a08        ..      SUBS     r0,r1,r0
        0x08001262:    0902        ..      LSRS     r2,r0,#4
        0x08001264:    1810        ..      ADDS     r0,r2,r0
        0x08001266:    0a02        ..      LSRS     r2,r0,#8
        0x08001268:    1810        ..      ADDS     r0,r2,r0
        0x0800126a:    0c02        ..      LSRS     r2,r0,#16
        0x0800126c:    1810        ..      ADDS     r0,r2,r0
        0x0800126e:    08c0        ..      LSRS     r0,r0,#3
        0x08001270:    0082        ..      LSLS     r2,r0,#2
        0x08001272:    1812        ..      ADDS     r2,r2,r0
        0x08001274:    0052        R.      LSLS     r2,r2,#1
        0x08001276:    1a89        ..      SUBS     r1,r1,r2
        0x08001278:    e001        ..      B        0x800127e ; __rt_udiv10 + 34
        0x0800127a:    1c40        @.      ADDS     r0,r0,#1
        0x0800127c:    390a        .9      SUBS     r1,r1,#0xa
        0x0800127e:    290a        .)      CMP      r1,#0xa
        0x08001280:    d2fb        ..      BCS      0x800127a ; __rt_udiv10 + 30
        0x08001282:    4770        pG      BX       lr
    .text
    _printf_input_char
        0x08001284:    6901        .i      LDR      r1,[r0,#0x10]
        0x08001286:    1c4a        J.      ADDS     r2,r1,#1
        0x08001288:    6102        .a      STR      r2,[r0,#0x10]
        0x0800128a:    7808        .x      LDRB     r0,[r1,#0]
        0x0800128c:    4770        pG      BX       lr
    _printf_char_common
        0x0800128e:    b500        ..      PUSH     {lr}
        0x08001290:    b08f        ..      SUB      sp,sp,#0x3c
        0x08001292:    9102        ..      STR      r1,[sp,#8]
        0x08001294:    2100        .!      MOVS     r1,#0
        0x08001296:    9105        ..      STR      r1,[sp,#0x14]
        0x08001298:    4905        .I      LDR      r1,[pc,#20] ; [0x80012b0] = 0xffffffe5
        0x0800129a:    9301        ..      STR      r3,[sp,#4]
        0x0800129c:    4479        yD      ADD      r1,r1,pc
        0x0800129e:    9103        ..      STR      r1,[sp,#0xc]
        0x080012a0:    4611        .F      MOV      r1,r2
        0x080012a2:    9004        ..      STR      r0,[sp,#0x10]
        0x080012a4:    4668        hF      MOV      r0,sp
        0x080012a6:    f7fff84b    ..K.    BL       __printf ; 0x8000340
        0x080012aa:    b00f        ..      ADD      sp,sp,#0x3c
        0x080012ac:    bd00        ..      POP      {pc}
    $d
        0x080012ae:    0000        ..      DCW    0
        0x080012b0:    ffffffe5    ....    DCD    4294967269
    $t
    .text
    exit
        0x080012b4:    b510        ..      PUSH     {r4,lr}
        0x080012b6:    4604        .F      MOV      r4,r0
        0x080012b8:    46c0        .F      MOV      r8,r8
        0x080012ba:    46c0        .F      MOV      r8,r8
        0x080012bc:    4620         F      MOV      r0,r4
        0x080012be:    f7feffdb    ....    BL       __rt_exit ; 0x8000278
        0x080012c2:    bd10        ..      POP      {r4,pc}
    .text
    __decompress
    __decompress0
        0x080012c4:    b530        0.      PUSH     {r4,r5,lr}
        0x080012c6:    188c        ..      ADDS     r4,r1,r2
        0x080012c8:    7802        .x      LDRB     r2,[r0,#0]
        0x080012ca:    1c40        @.      ADDS     r0,r0,#1
        0x080012cc:    0713        ..      LSLS     r3,r2,#28
        0x080012ce:    0f1b        ..      LSRS     r3,r3,#28
        0x080012d0:    d101        ..      BNE      0x80012d6 ; __decompress + 18
        0x080012d2:    7803        .x      LDRB     r3,[r0,#0]
        0x080012d4:    1c40        @.      ADDS     r0,r0,#1
        0x080012d6:    0912        ..      LSRS     r2,r2,#4
        0x080012d8:    d106        ..      BNE      0x80012e8 ; __decompress + 36
        0x080012da:    7802        .x      LDRB     r2,[r0,#0]
        0x080012dc:    1c40        @.      ADDS     r0,r0,#1
        0x080012de:    e003        ..      B        0x80012e8 ; __decompress + 36
        0x080012e0:    7805        .x      LDRB     r5,[r0,#0]
        0x080012e2:    1c40        @.      ADDS     r0,r0,#1
        0x080012e4:    700d        .p      STRB     r5,[r1,#0]
        0x080012e6:    1c49        I.      ADDS     r1,r1,#1
        0x080012e8:    1e5b        [.      SUBS     r3,r3,#1
        0x080012ea:    d1f9        ..      BNE      0x80012e0 ; __decompress + 28
        0x080012ec:    e001        ..      B        0x80012f2 ; __decompress + 46
        0x080012ee:    700b        .p      STRB     r3,[r1,#0]
        0x080012f0:    1c49        I.      ADDS     r1,r1,#1
        0x080012f2:    1e52        R.      SUBS     r2,r2,#1
        0x080012f4:    d1fb        ..      BNE      0x80012ee ; __decompress + 42
        0x080012f6:    42a1        .B      CMP      r1,r4
        0x080012f8:    d3e6        ..      BCC      0x80012c8 ; __decompress + 4
        0x080012fa:    2000        .       MOVS     r0,#0
        0x080012fc:    bd30        0.      POP      {r4,r5,pc}
    $t.28
    AON_WDT_Handler
        0x080012fe:    4770        pG      BX       lr
    AUX_ADC_Handler
        0x08001300:    b580        ..      PUSH     {r7,lr}
        0x08001302:    f000f887    ....    BL       adc_aux_isr ; 0x8001414
        0x08001306:    bd80        ..      POP      {r7,pc}
    DMA_Handler
        0x08001308:    4770        pG      BX       lr
    DUALTIMER_Handler
        0x0800130a:    b580        ..      PUSH     {r7,lr}
        0x0800130c:    f000fc28    ..(.    BL       dualtimer_hdl_proc ; 0x8001b60
        0x08001310:    bd80        ..      POP      {r7,pc}
    GPIO0_Handler
        0x08001312:    b580        ..      PUSH     {r7,lr}
        0x08001314:    2000        .       MOVS     r0,#0
        0x08001316:    f000ffa7    ....    BL       gpio_irq_hdl ; 0x8002268
        0x0800131a:    bd80        ..      POP      {r7,pc}
    GPIO1_Handler
        0x0800131c:    b580        ..      PUSH     {r7,lr}
        0x0800131e:    2001        .       MOVS     r0,#1
        0x08001320:    f000ffa2    ....    BL       gpio_irq_hdl ; 0x8002268
        0x08001324:    bd80        ..      POP      {r7,pc}
    GPIO2_Handler
        0x08001326:    b580        ..      PUSH     {r7,lr}
        0x08001328:    2002        .       MOVS     r0,#2
        0x0800132a:    f000ff9d    ....    BL       gpio_irq_hdl ; 0x8002268
        0x0800132e:    bd80        ..      POP      {r7,pc}
    GPIO3_Handler
        0x08001330:    b580        ..      PUSH     {r7,lr}
        0x08001332:    2003        .       MOVS     r0,#3
        0x08001334:    f000ff98    ....    BL       gpio_irq_hdl ; 0x8002268
        0x08001338:    bd80        ..      POP      {r7,pc}
    GPIO4_Handler
        0x0800133a:    b580        ..      PUSH     {r7,lr}
        0x0800133c:    2004        .       MOVS     r0,#4
        0x0800133e:    f000ff93    ....    BL       gpio_irq_hdl ; 0x8002268
        0x08001342:    bd80        ..      POP      {r7,pc}
    GPIO5_Handler
        0x08001344:    b580        ..      PUSH     {r7,lr}
        0x08001346:    2005        .       MOVS     r0,#5
        0x08001348:    f000ff8e    ....    BL       gpio_irq_hdl ; 0x8002268
        0x0800134c:    bd80        ..      POP      {r7,pc}
    GPIO6_Handler
        0x0800134e:    b580        ..      PUSH     {r7,lr}
        0x08001350:    2006        .       MOVS     r0,#6
        0x08001352:    f000ff89    ....    BL       gpio_irq_hdl ; 0x8002268
        0x08001356:    bd80        ..      POP      {r7,pc}
    GPIO_Handler
        0x08001358:    b580        ..      PUSH     {r7,lr}
        0x0800135a:    f000ff8d    ....    BL       gpio_isr ; 0x8002278
        0x0800135e:    bd80        ..      POP      {r7,pc}
    I2C_Handler
        0x08001360:    4770        pG      BX       lr
    KEY_Handler
        0x08001362:    b580        ..      PUSH     {r7,lr}
        0x08001364:    f001fc00    ....    BL       key_isr ; 0x8002b68
        0x08001368:    bd80        ..      POP      {r7,pc}
    LOW_BAT_Handler
        0x0800136a:    b580        ..      PUSH     {r7,lr}
        0x0800136c:    f001fc06    ....    BL       lbd_isr ; 0x8002b7c
        0x08001370:    bd80        ..      POP      {r7,pc}
    NMI_Handler
        0x08001372:    4770        pG      BX       lr
    PendSV_Handler
        0x08001374:    4770        pG      BX       lr
    RADAR_Handler
        0x08001376:    b580        ..      PUSH     {r7,lr}
        0x08001378:    f002faa8    ....    BL       radar_isr ; 0x80038cc
        0x0800137c:    bd80        ..      POP      {r7,pc}
    SPI0_Handler
        0x0800137e:    4770        pG      BX       lr
    SPI1_Handler
        0x08001380:    4770        pG      BX       lr
    SVC_Handler
        0x08001382:    4770        pG      BX       lr
    SystemInit
        0x08001384:    b580        ..      PUSH     {r7,lr}
        0x08001386:    480c        .H      LDR      r0,[pc,#48] ; [0x80013b8] = 0xe000ed08
        0x08001388:    490c        .I      LDR      r1,[pc,#48] ; [0x80013bc] = 0x8000100
        0x0800138a:    6001        .`      STR      r1,[r0,#0]
        0x0800138c:    f001fd18    ....    BL       pmu_version_id_get ; 0x8002dc0
        0x08001390:    0901        ..      LSRS     r1,r0,#4
        0x08001392:    0100        ..      LSLS     r0,r0,#4
        0x08001394:    1840        @.      ADDS     r0,r0,r1
        0x08001396:    b2c0        ..      UXTB     r0,r0
        0x08001398:    2803        .(      CMP      r0,#3
        0x0800139a:    d801        ..      BHI      0x80013a0 ; SystemInit + 28
        0x0800139c:    f000fbc4    ....    BL       dcdc_vout_increase ; 0x8001b28
        0x080013a0:    4807        .H      LDR      r0,[pc,#28] ; [0x80013c0] = 0xe000e180
        0x080013a2:    211f        .!      MOVS     r1,#0x1f
        0x080013a4:    6001        .`      STR      r1,[r0,#0]
        0x080013a6:    f3bf8f4f    ..O.    DSB      
        0x080013aa:    f3bf8f6f    ..o.    ISB      
        0x080013ae:    b662        b.      CPSIE    i
        0x080013b0:    4804        .H      LDR      r0,[pc,#16] ; [0x80013c4] = 0x20001580
        0x080013b2:    4905        .I      LDR      r1,[pc,#20] ; [0x80013c8] = 0x5f5e100
        0x080013b4:    6001        .`      STR      r1,[r0,#0]
        0x080013b6:    bd80        ..      POP      {r7,pc}
    $d.3
    __arm_cp.1_0
        0x080013b8:    e000ed08    ....    DCD    3758157064
    __arm_cp.1_1
        0x080013bc:    08000100    ....    DCD    134217984
    __arm_cp.1_2
        0x080013c0:    e000e180    ....    DCD    3758154112
    __arm_cp.1_3
        0x080013c4:    20001580    ...     DCD    536876416
    __arm_cp.1_4
        0x080013c8:    05f5e100    ....    DCD    100000000
    $t.5
    TIMER0_Handler
        0x080013cc:    b580        ..      PUSH     {r7,lr}
        0x080013ce:    2000        .       MOVS     r0,#0
        0x080013d0:    f002fdc6    ....    BL       timer_isr ; 0x8003f60
        0x080013d4:    bd80        ..      POP      {r7,pc}
    TIMER1_Handler
        0x080013d6:    b580        ..      PUSH     {r7,lr}
        0x080013d8:    2001        .       MOVS     r0,#1
        0x080013da:    f002fdc1    ....    BL       timer_isr ; 0x8003f60
        0x080013de:    bd80        ..      POP      {r7,pc}
    TIMER2_Handler
        0x080013e0:    b580        ..      PUSH     {r7,lr}
        0x080013e2:    2002        .       MOVS     r0,#2
        0x080013e4:    f002fdbc    ....    BL       timer_isr ; 0x8003f60
        0x080013e8:    bd80        ..      POP      {r7,pc}
    TIMER3_Handler
        0x080013ea:    b580        ..      PUSH     {r7,lr}
        0x080013ec:    2003        .       MOVS     r0,#3
        0x080013ee:    f002fdb7    ....    BL       timer_isr ; 0x8003f60
        0x080013f2:    bd80        ..      POP      {r7,pc}
    UART0_Handler
        0x080013f4:    b580        ..      PUSH     {r7,lr}
        0x080013f6:    2000        .       MOVS     r0,#0
        0x080013f8:    f002fe18    ....    BL       uart_isr ; 0x800402c
        0x080013fc:    bd80        ..      POP      {r7,pc}
    UART1_Handler
        0x080013fe:    b580        ..      PUSH     {r7,lr}
        0x08001400:    2001        .       MOVS     r0,#1
        0x08001402:    f002fe13    ....    BL       uart_isr ; 0x800402c
        0x08001406:    bd80        ..      POP      {r7,pc}
    UART2_Handler
        0x08001408:    b580        ..      PUSH     {r7,lr}
        0x0800140a:    2002        .       MOVS     r0,#2
        0x0800140c:    f002fe0e    ....    BL       uart_isr ; 0x800402c
        0x08001410:    bd80        ..      POP      {r7,pc}
    _sys_exit
        0x08001412:    e7fe        ..      B        _sys_exit ; 0x8001412
    adc_aux_isr
        0x08001414:    b580        ..      PUSH     {r7,lr}
        0x08001416:    4807        .H      LDR      r0,[pc,#28] ; [0x8001434] = 0x40103834
        0x08001418:    7841        Ax      LDRB     r1,[r0,#1]
        0x0800141a:    06c9        ..      LSLS     r1,r1,#27
        0x0800141c:    d509        ..      BPL      0x8001432 ; adc_aux_isr + 30
        0x0800141e:    7842        Bx      LDRB     r2,[r0,#1]
        0x08001420:    4905        .I      LDR      r1,[pc,#20] ; [0x8001438] = 0x200017c0
        0x08001422:    6809        .h      LDR      r1,[r1,#0]
        0x08001424:    7800        .x      LDRB     r0,[r0,#0]
        0x08001426:    2900        .)      CMP      r1,#0
        0x08001428:    d003        ..      BEQ      0x8001432 ; adc_aux_isr + 30
        0x0800142a:    0712        ..      LSLS     r2,r2,#28
        0x0800142c:    0d12        ..      LSRS     r2,r2,#20
        0x0800142e:    1810        ..      ADDS     r0,r2,r0
        0x08001430:    4788        .G      BLX      r1
        0x08001432:    bd80        ..      POP      {r7,pc}
    $d.15
    __arm_cp.7_0
        0x08001434:    40103834    48.@    DCD    1074804788
    __arm_cp.7_1
        0x08001438:    200017c0    ...     DCD    536876992
    $t.2
    adc_rdat_end_isr
        0x0800143c:    4803        .H      LDR      r0,[pc,#12] ; [0x800144c] = 0x200017b0
        0x0800143e:    2102        .!      MOVS     r1,#2
        0x08001440:    8001        ..      STRH     r1,[r0,#0]
        0x08001442:    4770        pG      BX       lr
    adc_rdat_half_isr
        0x08001444:    4801        .H      LDR      r0,[pc,#4] ; [0x800144c] = 0x200017b0
        0x08001446:    2101        .!      MOVS     r1,#1
        0x08001448:    8001        ..      STRH     r1,[r0,#0]
        0x0800144a:    4770        pG      BX       lr
    $d.5
    __arm_cp.2_0
        0x0800144c:    200017b0    ...     DCD    536876976
    $t.8
    cfar_abs_threshold_cfg
        0x08001450:    4901        .I      LDR      r1,[pc,#4] ; [0x8001458] = 0x40010028
        0x08001452:    6008        .`      STR      r0,[r1,#0]
        0x08001454:    4770        pG      BX       lr
        0x08001456:    46c0        .F      MOV      r8,r8
    $d.9
    __arm_cp.4_0
        0x08001458:    40010028    (..@    DCD    1073807400
    $t.10
    cfar_det_bmap_addr_cfg
        0x0800145c:    b510        ..      PUSH     {r4,lr}
        0x0800145e:    2303        .#      MOVS     r3,#3
        0x08001460:    079c        ..      LSLS     r4,r3,#30
        0x08001462:    0380        ..      LSLS     r0,r0,#14
        0x08001464:    1900        ..      ADDS     r0,r0,r4
        0x08001466:    4c07        .L      LDR      r4,[pc,#28] ; [0x8001484] = 0xffff0000
        0x08001468:    4004        .@      ANDS     r4,r4,r0
        0x0800146a:    0418        ..      LSLS     r0,r3,#16
        0x0800146c:    1809        ..      ADDS     r1,r1,r0
        0x0800146e:    0889        ..      LSRS     r1,r1,#2
        0x08001470:    b289        ..      UXTH     r1,r1
        0x08001472:    1909        ..      ADDS     r1,r1,r4
        0x08001474:    4b04        .K      LDR      r3,[pc,#16] ; [0x8001488] = 0x4001002c
        0x08001476:    6019        .`      STR      r1,[r3,#0]
        0x08001478:    1810        ..      ADDS     r0,r2,r0
        0x0800147a:    0880        ..      LSRS     r0,r0,#2
        0x0800147c:    b280        ..      UXTH     r0,r0
        0x0800147e:    6058        X`      STR      r0,[r3,#4]
        0x08001480:    bd10        ..      POP      {r4,pc}
        0x08001482:    46c0        .F      MOV      r8,r8
    $d.11
    __arm_cp.5_0
        0x08001484:    ffff0000    ....    DCD    4294901760
    __arm_cp.5_1
        0x08001488:    4001002c    ,..@    DCD    1073807404
    $t.0
    cfar_enable
        0x0800148c:    494c        LI      LDR      r1,[pc,#304] ; [0x80015c0] = 0x40010020
        0x0800148e:    680a        .h      LDR      r2,[r1,#0]
        0x08001490:    2301        .#      MOVS     r3,#1
        0x08001492:    439a        .C      BICS     r2,r2,r3
        0x08001494:    1810        ..      ADDS     r0,r2,r0
        0x08001496:    6008        .`      STR      r0,[r1,#0]
        0x08001498:    4770        pG      BX       lr
        0x0800149a:    46c0        .F      MOV      r8,r8
    cfar_irq_callback_set
        0x0800149c:    4910        .I      LDR      r1,[pc,#64] ; [0x80014e0] = 0x20001788
        0x0800149e:    6008        .`      STR      r0,[r1,#0]
        0x080014a0:    4770        pG      BX       lr
        0x080014a2:    46c0        .F      MOV      r8,r8
    cfar_irq_enable
        0x080014a4:    1e41        A.      SUBS     r1,r0,#1
        0x080014a6:    4188        .A      SBCS     r0,r0,r1
        0x080014a8:    0140        @.      LSLS     r0,r0,#5
        0x080014aa:    490c        .I      LDR      r1,[pc,#48] ; [0x80014dc] = 0x40010034
        0x080014ac:    680a        .h      LDR      r2,[r1,#0]
        0x080014ae:    2320         #      MOVS     r3,#0x20
        0x080014b0:    439a        .C      BICS     r2,r2,r3
        0x080014b2:    4302        .C      ORRS     r2,r2,r0
        0x080014b4:    600a        .`      STR      r2,[r1,#0]
        0x080014b6:    2001        .       MOVS     r0,#1
        0x080014b8:    0380        ..      LSLS     r0,r0,#14
        0x080014ba:    4901        .I      LDR      r1,[pc,#4] ; [0x80014c0] = 0xe000e100
        0x080014bc:    6008        .`      STR      r0,[r1,#0]
        0x080014be:    4770        pG      BX       lr
    $d.3
    __arm_cp.1_1
        0x080014c0:    e000e100    ....    DCD    3758153984
    $t.14
    cfar_isr
        0x080014c4:    b580        ..      PUSH     {r7,lr}
        0x080014c6:    2001        .       MOVS     r0,#1
        0x080014c8:    0340        @.      LSLS     r0,r0,#13
        0x080014ca:    4904        .I      LDR      r1,[pc,#16] ; [0x80014dc] = 0x40010034
        0x080014cc:    680a        .h      LDR      r2,[r1,#0]
        0x080014ce:    4302        .C      ORRS     r2,r2,r0
        0x080014d0:    600a        .`      STR      r2,[r1,#0]
        0x080014d2:    4803        .H      LDR      r0,[pc,#12] ; [0x80014e0] = 0x20001788
        0x080014d4:    6800        .h      LDR      r0,[r0,#0]
        0x080014d6:    4780        .G      BLX      r0
        0x080014d8:    bd80        ..      POP      {r7,pc}
        0x080014da:    46c0        .F      MOV      r8,r8
    $d.15
    __arm_cp.7_0
        0x080014dc:    40010034    4..@    DCD    1073807412
    __arm_cp.7_1
        0x080014e0:    20001788    ...     DCD    536876936
    $t.6
    cfar_range_dim_cfg
        0x080014e4:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x080014e6:    2207        ."      MOVS     r2,#7
        0x080014e8:    4002        .@      ANDS     r2,r2,r0
        0x080014ea:    21ff        .!      MOVS     r1,#0xff
        0x080014ec:    01cb        ..      LSLS     r3,r1,#7
        0x080014ee:    0a44        D.      LSRS     r4,r0,#9
        0x080014f0:    401c        .@      ANDS     r4,r4,r3
        0x080014f2:    18a2        ..      ADDS     r2,r4,r2
        0x080014f4:    0943        C.      LSRS     r3,r0,#5
        0x080014f6:    2478        x$      MOVS     r4,#0x78
        0x080014f8:    4023        #@      ANDS     r3,r3,r4
        0x080014fa:    3378        x3      ADDS     r3,r3,#0x78
        0x080014fc:    4023        #@      ANDS     r3,r3,r4
        0x080014fe:    18d2        ..      ADDS     r2,r2,r3
        0x08001500:    4b2f        /K      LDR      r3,[pc,#188] ; [0x80015c0] = 0x40010020
        0x08001502:    685c        \h      LDR      r4,[r3,#4]
        0x08001504:    4d05        .M      LDR      r5,[pc,#20] ; [0x800151c] = 0xffff8000
        0x08001506:    4025        %@      ANDS     r5,r5,r4
        0x08001508:    1952        R.      ADDS     r2,r2,r5
        0x0800150a:    605a        Z`      STR      r2,[r3,#4]
        0x0800150c:    0409        ..      LSLS     r1,r1,#16
        0x0800150e:    681a        .h      LDR      r2,[r3,#0]
        0x08001510:    438a        .C      BICS     r2,r2,r1
        0x08001512:    0e00        ..      LSRS     r0,r0,#24
        0x08001514:    0400        ..      LSLS     r0,r0,#16
        0x08001516:    1810        ..      ADDS     r0,r2,r0
        0x08001518:    6018        .`      STR      r0,[r3,#0]
        0x0800151a:    bdb0        ..      POP      {r4,r5,r7,pc}
    $d.7
    __arm_cp.3_1
        0x0800151c:    ffff8000    ....    DCD    4294934528
    $t.21
    cfar_thr_hw_adapt
        0x08001520:    b570        p.      PUSH     {r4-r6,lr}
        0x08001522:    1a44        D.      SUBS     r4,r0,r1
        0x08001524:    2500        .%      MOVS     r5,#0
        0x08001526:    2c01        .,      CMP      r4,#1
        0x08001528:    d004        ..      BEQ      0x8001534 ; cfar_thr_hw_adapt + 20
        0x0800152a:    2c02        .,      CMP      r4,#2
        0x0800152c:    d104        ..      BNE      0x8001538 ; cfar_thr_hw_adapt + 24
        0x0800152e:    2001        .       MOVS     r0,#1
        0x08001530:    0786        ..      LSLS     r6,r0,#30
        0x08001532:    e00b        ..      B        0x800154c ; cfar_thr_hw_adapt + 44
        0x08001534:    4e13        .N      LDR      r6,[pc,#76] ; [0x8001584] = 0x3ff00000
        0x08001536:    e009        ..      B        0x800154c ; cfar_thr_hw_adapt + 44
        0x08001538:    2c06        .,      CMP      r4,#6
        0x0800153a:    d201        ..      BCS      0x8001540 ; cfar_thr_hw_adapt + 32
        0x0800153c:    4e12        .N      LDR      r6,[pc,#72] ; [0x8001588] = 0x40100000
        0x0800153e:    e005        ..      B        0x800154c ; cfar_thr_hw_adapt + 44
        0x08001540:    2500        .%      MOVS     r5,#0
        0x08001542:    2c09        .,      CMP      r4,#9
        0x08001544:    d301        ..      BCC      0x800154a ; cfar_thr_hw_adapt + 42
        0x08001546:    462e        .F      MOV      r6,r5
        0x08001548:    e000        ..      B        0x800154c ; cfar_thr_hw_adapt + 44
        0x0800154a:    4e10        .N      LDR      r6,[pc,#64] ; [0x800158c] = 0x40200000
        0x0800154c:    4610        .F      MOV      r0,r2
        0x0800154e:    f7fffcda    ....    BL       __aeabi_ui2d ; 0x8000f06
        0x08001552:    4602        .F      MOV      r2,r0
        0x08001554:    460b        .F      MOV      r3,r1
        0x08001556:    4628        (F      MOV      r0,r5
        0x08001558:    4631        1F      MOV      r1,r6
        0x0800155a:    f7fffcd7    ....    BL       __aeabi_dmul ; 0x8000f0c
        0x0800155e:    4605        .F      MOV      r5,r0
        0x08001560:    460e        .F      MOV      r6,r1
        0x08001562:    4620         F      MOV      r0,r4
        0x08001564:    f7fffccf    ....    BL       __aeabi_ui2d ; 0x8000f06
        0x08001568:    4602        .F      MOV      r2,r0
        0x0800156a:    460b        .F      MOV      r3,r1
        0x0800156c:    4628        (F      MOV      r0,r5
        0x0800156e:    4631        1F      MOV      r1,r6
        0x08001570:    f7fffa58    ..X.    BL       __aeabi_ddiv ; 0x8000a24
        0x08001574:    2200        ."      MOVS     r2,#0
        0x08001576:    4b06        .K      LDR      r3,[pc,#24] ; [0x8001590] = 0x3fe00000
        0x08001578:    f7fffa24    ..$.    BL       __aeabi_dadd ; 0x80009c4
        0x0800157c:    f7fffc76    ..v.    BL       __aeabi_d2uiz ; 0x8000e6c
        0x08001580:    b280        ..      UXTH     r0,r0
        0x08001582:    bd70        p.      POP      {r4-r6,pc}
    $d.22
    __arm_cp.13_0
        0x08001584:    3ff00000    ...?    DCD    1072693248
    __arm_cp.13_1
        0x08001588:    40100000    ...@    DCD    1074790400
    __arm_cp.13_2
        0x0800158c:    40200000    .. @    DCD    1075838976
    __arm_cp.13_3
        0x08001590:    3fe00000    ...?    DCD    1071644672
    $t.4
    cfar_vel_dim_cfg
        0x08001594:    0981        ..      LSRS     r1,r0,#6
        0x08001596:    220c        ."      MOVS     r2,#0xc
        0x08001598:    400a        .@      ANDS     r2,r2,r1
        0x0800159a:    07c1        ..      LSLS     r1,r0,#31
        0x0800159c:    0f89        ..      LSRS     r1,r1,#30
        0x0800159e:    1889        ..      ADDS     r1,r1,r2
        0x080015a0:    0e02        ..      LSRS     r2,r0,#24
        0x080015a2:    0212        ..      LSLS     r2,r2,#8
        0x080015a4:    1889        ..      ADDS     r1,r1,r2
        0x080015a6:    0b00        ..      LSRS     r0,r0,#12
        0x080015a8:    22f0        ."      MOVS     r2,#0xf0
        0x080015aa:    4002        .@      ANDS     r2,r2,r0
        0x080015ac:    32f0        .2      ADDS     r2,r2,#0xf0
        0x080015ae:    b2d0        ..      UXTB     r0,r2
        0x080015b0:    1808        ..      ADDS     r0,r1,r0
        0x080015b2:    4903        .I      LDR      r1,[pc,#12] ; [0x80015c0] = 0x40010020
        0x080015b4:    680a        .h      LDR      r2,[r1,#0]
        0x080015b6:    4b03        .K      LDR      r3,[pc,#12] ; [0x80015c4] = 0xffff0001
        0x080015b8:    4013        .@      ANDS     r3,r3,r2
        0x080015ba:    18c0        ..      ADDS     r0,r0,r3
        0x080015bc:    6008        .`      STR      r0,[r1,#0]
        0x080015be:    4770        pG      BX       lr
    $d.5
    __arm_cp.2_0
        0x080015c0:    40010020     ..@    DCD    1073807392
    __arm_cp.2_1
        0x080015c4:    ffff0001    ....    DCD    4294901761
    $t.14
    clk_mcu_get
        0x080015c8:    48a1        .H      LDR      r0,[pc,#644] ; [0x8001850] = 0x200017d8
        0x080015ca:    6800        .h      LDR      r0,[r0,#0]
        0x080015cc:    4770        pG      BX       lr
        0x080015ce:    46c0        .F      MOV      r8,r8
    clk_mcu_set
        0x080015d0:    b5f0        ..      PUSH     {r4-r7,lr}
        0x080015d2:    b083        ..      SUB      sp,sp,#0xc
        0x080015d4:    4e50        PN      LDR      r6,[pc,#320] ; [0x8001718] = 0x40105008
        0x080015d6:    2800        .(      CMP      r0,#0
        0x080015d8:    d005        ..      BEQ      0x80015e6 ; clk_mcu_set + 22
        0x080015da:    4604        .F      MOV      r4,r0
        0x080015dc:    2701        .'      MOVS     r7,#1
        0x080015de:    2802        .(      CMP      r0,#2
        0x080015e0:    d00b        ..      BEQ      0x80015fa ; clk_mcu_set + 42
        0x080015e2:    2004        .       MOVS     r0,#4
        0x080015e4:    e00a        ..      B        0x80015fc ; clk_mcu_set + 44
        0x080015e6:    2003        .       MOVS     r0,#3
        0x080015e8:    0700        ..      LSLS     r0,r0,#28
        0x080015ea:    6831        1h      LDR      r1,[r6,#0]
        0x080015ec:    4381        .C      BICS     r1,r1,r0
        0x080015ee:    6031        1`      STR      r1,[r6,#0]
        0x080015f0:    207d        }       MOVS     r0,#0x7d
        0x080015f2:    0200        ..      LSLS     r0,r0,#8
        0x080015f4:    4996        .I      LDR      r1,[pc,#600] ; [0x8001850] = 0x200017d8
        0x080015f6:    6008        .`      STR      r0,[r1,#0]
        0x080015f8:    e08b        ..      B        0x8001712 ; clk_mcu_set + 322
        0x080015fa:    04b8        ..      LSLS     r0,r7,#18
        0x080015fc:    6832        2h      LDR      r2,[r6,#0]
        0x080015fe:    4302        .C      ORRS     r2,r2,r0
        0x08001600:    6032        2`      STR      r2,[r6,#0]
        0x08001602:    68b2        .h      LDR      r2,[r6,#8]
        0x08001604:    4302        .C      ORRS     r2,r2,r0
        0x08001606:    60b2        .`      STR      r2,[r6,#8]
        0x08001608:    68f2        .h      LDR      r2,[r6,#0xc]
        0x0800160a:    4302        .C      ORRS     r2,r2,r0
        0x0800160c:    60f2        .`      STR      r2,[r6,#0xc]
        0x0800160e:    2c02        .,      CMP      r4,#2
        0x08001610:    d101        ..      BNE      0x8001616 ; clk_mcu_set + 70
        0x08001612:    487e        ~H      LDR      r0,[pc,#504] ; [0x800180c] = 0xfffe
        0x08001614:    1c87        ..      ADDS     r7,r0,#2
        0x08001616:    2c02        .,      CMP      r4,#2
        0x08001618:    d001        ..      BEQ      0x800161e ; clk_mcu_set + 78
        0x0800161a:    4d7d        }M      LDR      r5,[pc,#500] ; [0x8001810] = 0x1e84800
        0x0800161c:    e000        ..      B        0x8001620 ; clk_mcu_set + 80
        0x0800161e:    4d79        yM      LDR      r5,[pc,#484] ; [0x8001804] = 0x18cba800
        0x08001620:    4628        (F      MOV      r0,r5
        0x08001622:    f7feff99    ....    BL       __aeabi_uidiv ; 0x8000558
        0x08001626:    0401        ..      LSLS     r1,r0,#16
        0x08001628:    0c49        I.      LSRS     r1,r1,#17
        0x0800162a:    d007        ..      BEQ      0x800163c ; clk_mcu_set + 108
        0x0800162c:    b282        ..      UXTH     r2,r0
        0x0800162e:    4976        vI      LDR      r1,[pc,#472] ; [0x8001808] = 0xffff
        0x08001630:    428a        .B      CMP      r2,r1
        0x08001632:    d003        ..      BEQ      0x800163c ; clk_mcu_set + 108
        0x08001634:    2c02        .,      CMP      r4,#2
        0x08001636:    d00b        ..      BEQ      0x8001650 ; clk_mcu_set + 128
        0x08001638:    4938        8I      LDR      r1,[pc,#224] ; [0x800171c] = 0x3ff0
        0x0800163a:    e00b        ..      B        0x8001654 ; clk_mcu_set + 132
        0x0800163c:    6830        0h      LDR      r0,[r6,#0]
        0x0800163e:    4338        8C      ORRS     r0,r0,r7
        0x08001640:    6030        0`      STR      r0,[r6,#0]
        0x08001642:    68b0        .h      LDR      r0,[r6,#8]
        0x08001644:    4338        8C      ORRS     r0,r0,r7
        0x08001646:    60b0        .`      STR      r0,[r6,#8]
        0x08001648:    68f0        .h      LDR      r0,[r6,#0xc]
        0x0800164a:    4338        8C      ORRS     r0,r0,r7
        0x0800164c:    60f0        .`      STR      r0,[r6,#0xc]
        0x0800164e:    e04f        O.      B        0x80016f0 ; clk_mcu_set + 288
        0x08001650:    21ff        .!      MOVS     r1,#0xff
        0x08001652:    0509        ..      LSLS     r1,r1,#20
        0x08001654:    9202        ..      STR      r2,[sp,#8]
        0x08001656:    2c02        .,      CMP      r4,#2
        0x08001658:    d001        ..      BEQ      0x800165e ; clk_mcu_set + 142
        0x0800165a:    2204        ."      MOVS     r2,#4
        0x0800165c:    e000        ..      B        0x8001660 ; clk_mcu_set + 144
        0x0800165e:    2214        ."      MOVS     r2,#0x14
        0x08001660:    4090        .@      LSLS     r0,r0,r2
        0x08001662:    4008        .@      ANDS     r0,r0,r1
        0x08001664:    2c02        .,      CMP      r4,#2
        0x08001666:    d001        ..      BEQ      0x800166c ; clk_mcu_set + 156
        0x08001668:    496a        jI      LDR      r1,[pc,#424] ; [0x8001814] = 0xffffc00f
        0x0800166a:    e000        ..      B        0x800166e ; clk_mcu_set + 158
        0x0800166c:    492c        ,I      LDR      r1,[pc,#176] ; [0x8001720] = 0xf00fffff
        0x0800166e:    6832        2h      LDR      r2,[r6,#0]
        0x08001670:    400a        .@      ANDS     r2,r2,r1
        0x08001672:    4302        .C      ORRS     r2,r2,r0
        0x08001674:    6032        2`      STR      r2,[r6,#0]
        0x08001676:    2202        ."      MOVS     r2,#2
        0x08001678:    2c02        .,      CMP      r4,#2
        0x0800167a:    d001        ..      BEQ      0x8001680 ; clk_mcu_set + 176
        0x0800167c:    4613        .F      MOV      r3,r2
        0x0800167e:    e001        ..      B        0x8001684 ; clk_mcu_set + 180
        0x08001680:    2301        .#      MOVS     r3,#1
        0x08001682:    045b        [.      LSLS     r3,r3,#17
        0x08001684:    6837        7h      LDR      r7,[r6,#0]
        0x08001686:    431f        .C      ORRS     r7,r7,r3
        0x08001688:    6037        7`      STR      r7,[r6,#0]
        0x0800168a:    43d2        .C      MVNS     r2,r2
        0x0800168c:    2c02        .,      CMP      r4,#2
        0x0800168e:    9101        ..      STR      r1,[sp,#4]
        0x08001690:    d001        ..      BEQ      0x8001696 ; clk_mcu_set + 198
        0x08001692:    4617        .F      MOV      r7,r2
        0x08001694:    e000        ..      B        0x8001698 ; clk_mcu_set + 200
        0x08001696:    4f23        #O      LDR      r7,[pc,#140] ; [0x8001724] = 0xfffdffff
        0x08001698:    6831        1h      LDR      r1,[r6,#0]
        0x0800169a:    4039        9@      ANDS     r1,r1,r7
        0x0800169c:    6031        1`      STR      r1,[r6,#0]
        0x0800169e:    2c02        .,      CMP      r4,#2
        0x080016a0:    9500        ..      STR      r5,[sp,#0]
        0x080016a2:    d001        ..      BEQ      0x80016a8 ; clk_mcu_set + 216
        0x080016a4:    1c52        R.      ADDS     r2,r2,#1
        0x080016a6:    e000        ..      B        0x80016aa ; clk_mcu_set + 218
        0x080016a8:    4a1f        .J      LDR      r2,[pc,#124] ; [0x8001728] = 0xfffeffff
        0x080016aa:    6831        1h      LDR      r1,[r6,#0]
        0x080016ac:    4011        .@      ANDS     r1,r1,r2
        0x080016ae:    6031        1`      STR      r1,[r6,#0]
        0x080016b0:    68b1        .h      LDR      r1,[r6,#8]
        0x080016b2:    9d01        ..      LDR      r5,[sp,#4]
        0x080016b4:    4029        )@      ANDS     r1,r1,r5
        0x080016b6:    4301        .C      ORRS     r1,r1,r0
        0x080016b8:    60b1        .`      STR      r1,[r6,#8]
        0x080016ba:    68b1        .h      LDR      r1,[r6,#8]
        0x080016bc:    4319        .C      ORRS     r1,r1,r3
        0x080016be:    60b1        .`      STR      r1,[r6,#8]
        0x080016c0:    68b1        .h      LDR      r1,[r6,#8]
        0x080016c2:    4039        9@      ANDS     r1,r1,r7
        0x080016c4:    60b1        .`      STR      r1,[r6,#8]
        0x080016c6:    68b1        .h      LDR      r1,[r6,#8]
        0x080016c8:    4011        .@      ANDS     r1,r1,r2
        0x080016ca:    60b1        .`      STR      r1,[r6,#8]
        0x080016cc:    68f1        .h      LDR      r1,[r6,#0xc]
        0x080016ce:    4029        )@      ANDS     r1,r1,r5
        0x080016d0:    4301        .C      ORRS     r1,r1,r0
        0x080016d2:    60f1        .`      STR      r1,[r6,#0xc]
        0x080016d4:    68f0        .h      LDR      r0,[r6,#0xc]
        0x080016d6:    4318        .C      ORRS     r0,r0,r3
        0x080016d8:    60f0        .`      STR      r0,[r6,#0xc]
        0x080016da:    68f0        .h      LDR      r0,[r6,#0xc]
        0x080016dc:    4038        8@      ANDS     r0,r0,r7
        0x080016de:    60f0        .`      STR      r0,[r6,#0xc]
        0x080016e0:    68f0        .h      LDR      r0,[r6,#0xc]
        0x080016e2:    4010        .@      ANDS     r0,r0,r2
        0x080016e4:    60f0        .`      STR      r0,[r6,#0xc]
        0x080016e6:    9800        ..      LDR      r0,[sp,#0]
        0x080016e8:    9902        ..      LDR      r1,[sp,#8]
        0x080016ea:    f7feff35    ..5.    BL       __aeabi_uidiv ; 0x8000558
        0x080016ee:    4605        .F      MOV      r5,r0
        0x080016f0:    4857        WH      LDR      r0,[pc,#348] ; [0x8001850] = 0x200017d8
        0x080016f2:    6005        .`      STR      r5,[r0,#0]
        0x080016f4:    6830        0h      LDR      r0,[r6,#0]
        0x080016f6:    2101        .!      MOVS     r1,#1
        0x080016f8:    2c02        .,      CMP      r4,#2
        0x080016fa:    d103        ..      BNE      0x8001704 ; clk_mcu_set + 308
        0x080016fc:    0749        I.      LSLS     r1,r1,#29
        0x080016fe:    4308        .C      ORRS     r0,r0,r1
        0x08001700:    6030        0`      STR      r0,[r6,#0]
        0x08001702:    e006        ..      B        0x8001712 ; clk_mcu_set + 322
        0x08001704:    070a        ..      LSLS     r2,r1,#28
        0x08001706:    4310        .C      ORRS     r0,r0,r2
        0x08001708:    6030        0`      STR      r0,[r6,#0]
        0x0800170a:    0748        H.      LSLS     r0,r1,#29
        0x0800170c:    6831        1h      LDR      r1,[r6,#0]
        0x0800170e:    4381        .C      BICS     r1,r1,r0
        0x08001710:    6031        1`      STR      r1,[r6,#0]
        0x08001712:    b003        ..      ADD      sp,sp,#0xc
        0x08001714:    bdf0        ..      POP      {r4-r7,pc}
        0x08001716:    46c0        .F      MOV      r8,r8
    $d.5
    __arm_cp.2_0
        0x08001718:    40105008    .P.@    DCD    1074810888
    __arm_cp.2_5
        0x0800171c:    00003ff0    .?..    DCD    16368
    __arm_cp.2_6
        0x08001720:    f00fffff    ....    DCD    4027580415
    __arm_cp.2_8
        0x08001724:    fffdffff    ....    DCD    4294836223
    __arm_cp.2_9
        0x08001728:    fffeffff    ....    DCD    4294901759
    $t.16
    clk_sclk_set
        0x0800172c:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x0800172e:    2802        .(      CMP      r0,#2
        0x08001730:    d00a        ..      BEQ      0x8001748 ; clk_sclk_set + 28
        0x08001732:    2801        .(      CMP      r0,#1
        0x08001734:    d02b        +.      BEQ      0x800178e ; clk_sclk_set + 98
        0x08001736:    2800        .(      CMP      r0,#0
        0x08001738:    d152        R.      BNE      0x80017e0 ; clk_sclk_set + 180
        0x0800173a:    2001        .       MOVS     r0,#1
        0x0800173c:    0701        ..      LSLS     r1,r0,#28
        0x0800173e:    4a30        0J      LDR      r2,[pc,#192] ; [0x8001800] = 0x4010500c
        0x08001740:    1f12        ..      SUBS     r2,r2,#4
        0x08001742:    6813        .h      LDR      r3,[r2,#0]
        0x08001744:    438b        .C      BICS     r3,r3,r1
        0x08001746:    e054        T.      B        0x80017f2 ; clk_sclk_set + 198
        0x08001748:    2501        .%      MOVS     r5,#1
        0x0800174a:    04a8        ..      LSLS     r0,r5,#18
        0x0800174c:    4c2c        ,L      LDR      r4,[pc,#176] ; [0x8001800] = 0x4010500c
        0x0800174e:    6822        "h      LDR      r2,[r4,#0]
        0x08001750:    4302        .C      ORRS     r2,r2,r0
        0x08001752:    6022        "`      STR      r2,[r4,#0]
        0x08001754:    482b        +H      LDR      r0,[pc,#172] ; [0x8001804] = 0x18cba800
        0x08001756:    f7fefeff    ....    BL       __aeabi_uidiv ; 0x8000558
        0x0800175a:    0401        ..      LSLS     r1,r0,#16
        0x0800175c:    0c49        I.      LSRS     r1,r1,#17
        0x0800175e:    6821        !h      LDR      r1,[r4,#0]
        0x08001760:    d036        6.      BEQ      0x80017d0 ; clk_sclk_set + 164
        0x08001762:    4a29        )J      LDR      r2,[pc,#164] ; [0x8001808] = 0xffff
        0x08001764:    b283        ..      UXTH     r3,r0
        0x08001766:    4293        .B      CMP      r3,r2
        0x08001768:    d032        2.      BEQ      0x80017d0 ; clk_sclk_set + 164
        0x0800176a:    22ff        ."      MOVS     r2,#0xff
        0x0800176c:    0512        ..      LSLS     r2,r2,#20
        0x0800176e:    4391        .C      BICS     r1,r1,r2
        0x08001770:    0600        ..      LSLS     r0,r0,#24
        0x08001772:    0900        ..      LSRS     r0,r0,#4
        0x08001774:    1808        ..      ADDS     r0,r1,r0
        0x08001776:    6020         `      STR      r0,[r4,#0]
        0x08001778:    0468        h.      LSLS     r0,r5,#17
        0x0800177a:    6821        !h      LDR      r1,[r4,#0]
        0x0800177c:    4301        .C      ORRS     r1,r1,r0
        0x0800177e:    6021        !`      STR      r1,[r4,#0]
        0x08001780:    6821        !h      LDR      r1,[r4,#0]
        0x08001782:    4381        .C      BICS     r1,r1,r0
        0x08001784:    6021        !`      STR      r1,[r4,#0]
        0x08001786:    0428        (.      LSLS     r0,r5,#16
        0x08001788:    6821        !h      LDR      r1,[r4,#0]
        0x0800178a:    4381        .C      BICS     r1,r1,r0
        0x0800178c:    e023        #.      B        0x80017d6 ; clk_sclk_set + 170
        0x0800178e:    4c1c        .L      LDR      r4,[pc,#112] ; [0x8001800] = 0x4010500c
        0x08001790:    6820         h      LDR      r0,[r4,#0]
        0x08001792:    2204        ."      MOVS     r2,#4
        0x08001794:    4302        .C      ORRS     r2,r2,r0
        0x08001796:    6022        "`      STR      r2,[r4,#0]
        0x08001798:    481d        .H      LDR      r0,[pc,#116] ; [0x8001810] = 0x1e84800
        0x0800179a:    f7fefedd    ....    BL       __aeabi_uidiv ; 0x8000558
        0x0800179e:    0401        ..      LSLS     r1,r0,#16
        0x080017a0:    0c49        I.      LSRS     r1,r1,#17
        0x080017a2:    6821        !h      LDR      r1,[r4,#0]
        0x080017a4:    d01d        ..      BEQ      0x80017e2 ; clk_sclk_set + 182
        0x080017a6:    4a18        .J      LDR      r2,[pc,#96] ; [0x8001808] = 0xffff
        0x080017a8:    b283        ..      UXTH     r3,r0
        0x080017aa:    4293        .B      CMP      r3,r2
        0x080017ac:    d019        ..      BEQ      0x80017e2 ; clk_sclk_set + 182
        0x080017ae:    4a19        .J      LDR      r2,[pc,#100] ; [0x8001814] = 0xffffc00f
        0x080017b0:    4011        .@      ANDS     r1,r1,r2
        0x080017b2:    0580        ..      LSLS     r0,r0,#22
        0x080017b4:    0c80        ..      LSRS     r0,r0,#18
        0x080017b6:    1808        ..      ADDS     r0,r1,r0
        0x080017b8:    6020         `      STR      r0,[r4,#0]
        0x080017ba:    6820         h      LDR      r0,[r4,#0]
        0x080017bc:    2102        .!      MOVS     r1,#2
        0x080017be:    4308        .C      ORRS     r0,r0,r1
        0x080017c0:    6020         `      STR      r0,[r4,#0]
        0x080017c2:    6820         h      LDR      r0,[r4,#0]
        0x080017c4:    4388        .C      BICS     r0,r0,r1
        0x080017c6:    6020         `      STR      r0,[r4,#0]
        0x080017c8:    6821        !h      LDR      r1,[r4,#0]
        0x080017ca:    2001        .       MOVS     r0,#1
        0x080017cc:    4381        .C      BICS     r1,r1,r0
        0x080017ce:    e00a        ..      B        0x80017e6 ; clk_sclk_set + 186
        0x080017d0:    480e        .H      LDR      r0,[pc,#56] ; [0x800180c] = 0xfffe
        0x080017d2:    1c80        ..      ADDS     r0,r0,#2
        0x080017d4:    4301        .C      ORRS     r1,r1,r0
        0x080017d6:    6021        !`      STR      r1,[r4,#0]
        0x080017d8:    0768        h.      LSLS     r0,r5,#29
        0x080017da:    6821        !h      LDR      r1,[r4,#0]
        0x080017dc:    4301        .C      ORRS     r1,r1,r0
        0x080017de:    6021        !`      STR      r1,[r4,#0]
        0x080017e0:    bdb0        ..      POP      {r4,r5,r7,pc}
        0x080017e2:    2001        .       MOVS     r0,#1
        0x080017e4:    4301        .C      ORRS     r1,r1,r0
        0x080017e6:    6021        !`      STR      r1,[r4,#0]
        0x080017e8:    2001        .       MOVS     r0,#1
        0x080017ea:    0701        ..      LSLS     r1,r0,#28
        0x080017ec:    1f22        ".      SUBS     r2,r4,#4
        0x080017ee:    6813        .h      LDR      r3,[r2,#0]
        0x080017f0:    430b        .C      ORRS     r3,r3,r1
        0x080017f2:    6013        .`      STR      r3,[r2,#0]
        0x080017f4:    0740        @.      LSLS     r0,r0,#29
        0x080017f6:    6811        .h      LDR      r1,[r2,#0]
        0x080017f8:    4381        .C      BICS     r1,r1,r0
        0x080017fa:    6011        .`      STR      r1,[r2,#0]
        0x080017fc:    bdb0        ..      POP      {r4,r5,r7,pc}
        0x080017fe:    46c0        .F      MOV      r8,r8
    $d.17
    __arm_cp.9_0
        0x08001800:    4010500c    .P.@    DCD    1074810892
    __arm_cp.9_1
        0x08001804:    18cba800    ....    DCD    416000000
    __arm_cp.9_2
        0x08001808:    0000ffff    ....    DCD    65535
    __arm_cp.9_3
        0x0800180c:    0000fffe    ....    DCD    65534
    __arm_cp.9_4
        0x08001810:    01e84800    .H..    DCD    32000000
    __arm_cp.9_5
        0x08001814:    ffffc00f    ....    DCD    4294950927
    $t.8
    clockInit
        0x08001818:    b580        ..      PUSH     {r7,lr}
        0x0800181a:    f002fb49    ..I.    BL       sys_clk_disable_radar ; 0x8003eb0
        0x0800181e:    f002fb67    ..g.    BL       sys_clk_enable_radar ; 0x8003ef0
        0x08001822:    f002fb51    ..Q.    BL       sys_clk_enable_dma ; 0x8003ec8
        0x08001826:    2000        .       MOVS     r0,#0
        0x08001828:    f000fd3c    ..<.    BL       hal_clk_init ; 0x80022a4
        0x0800182c:    bd80        ..      POP      {r7,pc}
        0x0800182e:    0000        ..      MOVS     r0,r0
    clock_init
        0x08001830:    b580        ..      PUSH     {r7,lr}
        0x08001832:    f000f9e9    ....    BL       efuse_read_xtal_freq ; 0x8001c08
        0x08001836:    1e41        A.      SUBS     r1,r0,#1
        0x08001838:    4188        .A      SBCS     r0,r0,r1
        0x0800183a:    4908        .I      LDR      r1,[pc,#32] ; [0x800185c] = 0x20001891
        0x0800183c:    7008        .p      STRB     r0,[r1,#0]
        0x0800183e:    0080        ..      LSLS     r0,r0,#2
        0x08001840:    4902        .I      LDR      r1,[pc,#8] ; [0x800184c] = 0x80043b8
        0x08001842:    5808        .X      LDR      r0,[r1,r0]
        0x08001844:    4902        .I      LDR      r1,[pc,#8] ; [0x8001850] = 0x200017d8
        0x08001846:    6008        .`      STR      r0,[r1,#0]
        0x08001848:    bd80        ..      POP      {r7,pc}
        0x0800184a:    46c0        .F      MOV      r8,r8
    $d.1
    __arm_cp.0_1
        0x0800184c:    080043b8    .C..    DCD    134235064
    __arm_cp.0_2
        0x08001850:    200017d8    ...     DCD    536877016
    $t.8
    clock_xtal_type_get
        0x08001854:    4801        .H      LDR      r0,[pc,#4] ; [0x800185c] = 0x20001891
        0x08001856:    7800        .x      LDRB     r0,[r0,#0]
        0x08001858:    4770        pG      BX       lr
        0x0800185a:    46c0        .F      MOV      r8,r8
    $d.9
    __arm_cp.4_0
        0x0800185c:    20001891    ...     DCD    536877201
    $t.6
    dc_cal
        0x08001860:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08001862:    b08b        ..      SUB      sp,sp,#0x2c
        0x08001864:    2400        .$      MOVS     r4,#0
        0x08001866:    9409        ..      STR      r4,[sp,#0x24]
        0x08001868:    9408        ..      STR      r4,[sp,#0x20]
        0x0800186a:    9407        ..      STR      r4,[sp,#0x1c]
        0x0800186c:    9406        ..      STR      r4,[sp,#0x18]
        0x0800186e:    221f        ."      MOVS     r2,#0x1f
        0x08001870:    2002        .       MOVS     r0,#2
        0x08001872:    9000        ..      STR      r0,[sp,#0]
        0x08001874:    2107        .!      MOVS     r1,#7
        0x08001876:    4f65        eO      LDR      r7,[pc,#404] ; [0x8001a0c] = 0x200017b0
        0x08001878:    4615        .F      MOV      r5,r2
        0x0800187a:    4616        .F      MOV      r6,r2
        0x0800187c:    9104        ..      STR      r1,[sp,#0x10]
        0x0800187e:    b2e8        ..      UXTB     r0,r5
        0x08001880:    9205        ..      STR      r2,[sp,#0x14]
        0x08001882:    b2d1        ..      UXTB     r1,r2
        0x08001884:    f001fb5c    ..\.    BL       radar_dcoc_set ; 0x8002f40
        0x08001888:    489b        .H      LDR      r0,[pc,#620] ; [0x8001af8] = 0x200017b4
        0x0800188a:    6800        .h      LDR      r0,[r0,#0]
        0x0800188c:    f000f956    ..V.    BL       delay_us ; 0x8001b3c
        0x08001890:    f002f876    ..v.    BL       radar_rf_pwr_on ; 0x8003980
        0x08001894:    4897        .H      LDR      r0,[pc,#604] ; [0x8001af4] = 0x20001892
        0x08001896:    7800        .x      LDRB     r0,[r0,#0]
        0x08001898:    2801        .(      CMP      r0,#1
        0x0800189a:    d001        ..      BEQ      0x80018a0 ; dc_cal + 64
        0x0800189c:    f002f956    ..V.    BL       radar_rx_mxbuf_off ; 0x8003b4c
        0x080018a0:    4897        .H      LDR      r0,[pc,#604] ; [0x8001b00] = 0x20001893
        0x080018a2:    7800        .x      LDRB     r0,[r0,#0]
        0x080018a4:    2801        .(      CMP      r0,#1
        0x080018a6:    d001        ..      BEQ      0x80018ac ; dc_cal + 76
        0x080018a8:    f002fa74    ..t.    BL       radar_tx_pa_off ; 0x8003d94
        0x080018ac:    f001fcc0    ....    BL       radar_frame_start ; 0x8003230
        0x080018b0:    8838        8.      LDRH     r0,[r7,#0]
        0x080018b2:    2800        .(      CMP      r0,#0
        0x080018b4:    d101        ..      BNE      0x80018ba ; dc_cal + 90
        0x080018b6:    bf00        ..      NOP      
        0x080018b8:    e7fa        ..      B        0x80018b0 ; dc_cal + 80
        0x080018ba:    b2f0        ..      UXTB     r0,r6
        0x080018bc:    0846        F.      LSRS     r6,r0,#1
        0x080018be:    f002f859    ..Y.    BL       radar_rf_pwr_off ; 0x8003974
        0x080018c2:    f002fc45    ..E.    BL       $Ven$TT$L$$critical_section_start ; 0x8004150
        0x080018c6:    8838        8.      LDRH     r0,[r7,#0]
        0x080018c8:    2801        .(      CMP      r0,#1
        0x080018ca:    d002        ..      BEQ      0x80018d2 ; dc_cal + 114
        0x080018cc:    8838        8.      LDRH     r0,[r7,#0]
        0x080018ce:    2802        .(      CMP      r0,#2
        0x080018d0:    d13b        ;.      BNE      0x800194a ; dc_cal + 234
        0x080018d2:    9602        ..      STR      r6,[sp,#8]
        0x080018d4:    9503        ..      STR      r5,[sp,#0xc]
        0x080018d6:    2600        .&      MOVS     r6,#0
        0x080018d8:    803e        >.      STRH     r6,[r7,#0]
        0x080018da:    4888        .H      LDR      r0,[pc,#544] ; [0x8001afc] = 0x20001784
        0x080018dc:    6805        .h      LDR      r5,[r0,#0]
        0x080018de:    f002fc3d    ..=.    BL       $Ven$TT$L$$critical_section_end ; 0x800415c
        0x080018e2:    2d00        .-      CMP      r5,#0
        0x080018e4:    d02c        ,.      BEQ      0x8001940 ; dc_cal + 224
        0x080018e6:    960a        ..      STR      r6,[sp,#0x28]
        0x080018e8:    488c        .H      LDR      r0,[pc,#560] ; [0x8001b1c] = 0x20001780
        0x080018ea:    6800        .h      LDR      r0,[r0,#0]
        0x080018ec:    9001        ..      STR      r0,[sp,#4]
        0x080018ee:    0840        @.      LSRS     r0,r0,#1
        0x080018f0:    d009        ..      BEQ      0x8001906 ; dc_cal + 166
        0x080018f2:    4629        )F      MOV      r1,r5
        0x080018f4:    880b        ..      LDRH     r3,[r1,#0]
        0x080018f6:    b21b        ..      SXTH     r3,r3
        0x080018f8:    9a0a        ..      LDR      r2,[sp,#0x28]
        0x080018fa:    18d2        ..      ADDS     r2,r2,r3
        0x080018fc:    920a        ..      STR      r2,[sp,#0x28]
        0x080018fe:    1d09        ..      ADDS     r1,r1,#4
        0x08001900:    1cb6        ..      ADDS     r6,r6,#2
        0x08001902:    4286        .B      CMP      r6,r0
        0x08001904:    d3f6        ..      BCC      0x80018f4 ; dc_cal + 148
        0x08001906:    990a        ..      LDR      r1,[sp,#0x28]
        0x08001908:    2200        ."      MOVS     r2,#0
        0x0800190a:    9200        ..      STR      r2,[sp,#0]
        0x0800190c:    920a        ..      STR      r2,[sp,#0x28]
        0x0800190e:    9a01        ..      LDR      r2,[sp,#4]
        0x08001910:    2a04        .*      CMP      r2,#4
        0x08001912:    d30a        ..      BCC      0x800192a ; dc_cal + 202
        0x08001914:    1caa        ..      ADDS     r2,r5,#2
        0x08001916:    2301        .#      MOVS     r3,#1
        0x08001918:    8815        ..      LDRH     r5,[r2,#0]
        0x0800191a:    b22d        -.      SXTH     r5,r5
        0x0800191c:    9e0a        ..      LDR      r6,[sp,#0x28]
        0x0800191e:    1975        u.      ADDS     r5,r6,r5
        0x08001920:    950a        ..      STR      r5,[sp,#0x28]
        0x08001922:    1d12        ..      ADDS     r2,r2,#4
        0x08001924:    1c9b        ..      ADDS     r3,r3,#2
        0x08001926:    4283        .B      CMP      r3,r0
        0x08001928:    d3f6        ..      BCC      0x8001918 ; dc_cal + 184
        0x0800192a:    980a        ..      LDR      r0,[sp,#0x28]
        0x0800192c:    9d03        ..      LDR      r5,[sp,#0xc]
        0x0800192e:    1e6a        j.      SUBS     r2,r5,#1
        0x08001930:    b2d2        ..      UXTB     r2,r2
        0x08001932:    2a3d        =*      CMP      r2,#0x3d
        0x08001934:    d80e        ..      BHI      0x8001954 ; dc_cal + 244
        0x08001936:    2900        .)      CMP      r1,#0
        0x08001938:    d40f        ..      BMI      0x800195a ; dc_cal + 250
        0x0800193a:    9e02        ..      LDR      r6,[sp,#8]
        0x0800193c:    43f1        .C      MVNS     r1,r6
        0x0800193e:    e00e        ..      B        0x800195e ; dc_cal + 254
        0x08001940:    9a05        ..      LDR      r2,[sp,#0x14]
        0x08001942:    9904        ..      LDR      r1,[sp,#0x10]
        0x08001944:    9d03        ..      LDR      r5,[sp,#0xc]
        0x08001946:    9e02        ..      LDR      r6,[sp,#8]
        0x08001948:    e018        ..      B        0x800197c ; dc_cal + 284
        0x0800194a:    803c        <.      STRH     r4,[r7,#0]
        0x0800194c:    f002fc06    ....    BL       $Ven$TT$L$$critical_section_end ; 0x800415c
        0x08001950:    9a05        ..      LDR      r2,[sp,#0x14]
        0x08001952:    e00e        ..      B        0x8001972 ; dc_cal + 274
        0x08001954:    9a05        ..      LDR      r2,[sp,#0x14]
        0x08001956:    9e02        ..      LDR      r6,[sp,#8]
        0x08001958:    e003        ..      B        0x8001962 ; dc_cal + 258
        0x0800195a:    9e02        ..      LDR      r6,[sp,#8]
        0x0800195c:    1c71        q.      ADDS     r1,r6,#1
        0x0800195e:    9a05        ..      LDR      r2,[sp,#0x14]
        0x08001960:    194d        M.      ADDS     r5,r1,r5
        0x08001962:    1e51        Q.      SUBS     r1,r2,#1
        0x08001964:    b2c9        ..      UXTB     r1,r1
        0x08001966:    293d        =)      CMP      r1,#0x3d
        0x08001968:    d803        ..      BHI      0x8001972 ; dc_cal + 274
        0x0800196a:    2800        .(      CMP      r0,#0
        0x0800196c:    d403        ..      BMI      0x8001976 ; dc_cal + 278
        0x0800196e:    43f0        .C      MVNS     r0,r6
        0x08001970:    e002        ..      B        0x8001978 ; dc_cal + 280
        0x08001972:    9904        ..      LDR      r1,[sp,#0x10]
        0x08001974:    e002        ..      B        0x800197c ; dc_cal + 284
        0x08001976:    1c70        p.      ADDS     r0,r6,#1
        0x08001978:    9904        ..      LDR      r1,[sp,#0x10]
        0x0800197a:    1882        ..      ADDS     r2,r0,r2
        0x0800197c:    1e49        I.      SUBS     r1,r1,#1
        0x0800197e:    0608        ..      LSLS     r0,r1,#24
        0x08001980:    d000        ..      BEQ      0x8001984 ; dc_cal + 292
        0x08001982:    e77b        {.      B        0x800187c ; dc_cal + 28
        0x08001984:    b2e8        ..      UXTB     r0,r5
        0x08001986:    b2d1        ..      UXTB     r1,r2
        0x08001988:    f001fada    ....    BL       radar_dcoc_set ; 0x8002f40
        0x0800198c:    a906        ..      ADD      r1,sp,#0x18
        0x0800198e:    4620         F      MOV      r0,r4
        0x08001990:    f000fcea    ....    BL       hal_fft_set_config ; 0x8002368
        0x08001994:    4d5b        [M      LDR      r5,[pc,#364] ; [0x8001b04] = 0x20001894
        0x08001996:    cd02        ..      LDM      r5!,{r1}
        0x08001998:    b2e0        ..      UXTB     r0,r4
        0x0800199a:    f000fa3f    ..?.    BL       fft_adc_rdat_reg_set ; 0x8001e1c
        0x0800199e:    1c64        d.      ADDS     r4,r4,#1
        0x080019a0:    2c03        .,      CMP      r4,#3
        0x080019a2:    d1f8        ..      BNE      0x8001996 ; dc_cal + 310
        0x080019a4:    2400        .$      MOVS     r4,#0
        0x080019a6:    4d58        XM      LDR      r5,[pc,#352] ; [0x8001b08] = 0x2000178c
        0x080019a8:    cd02        ..      LDM      r5!,{r1}
        0x080019aa:    b2e0        ..      UXTB     r0,r4
        0x080019ac:    f001fa14    ....    BL       radar_chirp_num_set ; 0x8002dd8
        0x080019b0:    1c64        d.      ADDS     r4,r4,#1
        0x080019b2:    2c08        .,      CMP      r4,#8
        0x080019b4:    d1f8        ..      BNE      0x80019a8 ; dc_cal + 328
        0x080019b6:    2400        .$      MOVS     r4,#0
        0x080019b8:    4d54        TM      LDR      r5,[pc,#336] ; [0x8001b0c] = 0x200018c4
        0x080019ba:    cd02        ..      LDM      r5!,{r1}
        0x080019bc:    b2e0        ..      UXTB     r0,r4
        0x080019be:    f002f9ab    ....    BL       radar_tx_bpm_ctrl_set ; 0x8003d18
        0x080019c2:    1c64        d.      ADDS     r4,r4,#1
        0x080019c4:    2c08        .,      CMP      r4,#8
        0x080019c6:    d1f8        ..      BNE      0x80019ba ; dc_cal + 346
        0x080019c8:    2400        .$      MOVS     r4,#0
        0x080019ca:    4d51        QM      LDR      r5,[pc,#324] ; [0x8001b10] = 0x200018a4
        0x080019cc:    cd02        ..      LDM      r5!,{r1}
        0x080019ce:    b2e0        ..      UXTB     r0,r4
        0x080019d0:    f002f986    ....    BL       radar_subframe_repeat_times_set ; 0x8003ce0
        0x080019d4:    1c64        d.      ADDS     r4,r4,#1
        0x080019d6:    2c08        .,      CMP      r4,#8
        0x080019d8:    d1f8        ..      BNE      0x80019cc ; dc_cal + 364
        0x080019da:    484e        NH      LDR      r0,[pc,#312] ; [0x8001b14] = 0x200018a0
        0x080019dc:    7800        .x      LDRB     r0,[r0,#0]
        0x080019de:    f002f923    ..#.    BL       radar_subframe_num_set ; 0x8003c28
        0x080019e2:    484d        MH      LDR      r0,[pc,#308] ; [0x8001b18] = 0x200017b8
        0x080019e4:    6800        .h      LDR      r0,[r0,#0]
        0x080019e6:    f001fc15    ....    BL       radar_frame_repeat_times_set ; 0x8003214
        0x080019ea:    4842        BH      LDR      r0,[pc,#264] ; [0x8001af4] = 0x20001892
        0x080019ec:    7800        .x      LDRB     r0,[r0,#0]
        0x080019ee:    2801        .(      CMP      r0,#1
        0x080019f0:    d001        ..      BEQ      0x80019f6 ; dc_cal + 406
        0x080019f2:    f002f8b5    ....    BL       radar_rx_mxbuf_on ; 0x8003b60
        0x080019f6:    4842        BH      LDR      r0,[pc,#264] ; [0x8001b00] = 0x20001893
        0x080019f8:    7800        .x      LDRB     r0,[r0,#0]
        0x080019fa:    2801        .(      CMP      r0,#1
        0x080019fc:    d001        ..      BEQ      0x8001a02 ; dc_cal + 418
        0x080019fe:    f002f9ed    ....    BL       radar_tx_pa_on ; 0x8003ddc
        0x08001a02:    9800        ..      LDR      r0,[sp,#0]
        0x08001a04:    b2c0        ..      UXTB     r0,r0
        0x08001a06:    b00b        ..      ADD      sp,sp,#0x2c
        0x08001a08:    bdf0        ..      POP      {r4-r7,pc}
        0x08001a0a:    46c0        .F      MOV      r8,r8
    $d.7
    __arm_cp.3_3
        0x08001a0c:    200017b0    ...     DCD    536876976
    $t.0
    dc_cal_init
        0x08001a10:    b570        p.      PUSH     {r4-r6,lr}
        0x08001a12:    b084        ..      SUB      sp,sp,#0x10
        0x08001a14:    7841        Ax      LDRB     r1,[r0,#1]
        0x08001a16:    4a37        7J      LDR      r2,[pc,#220] ; [0x8001af4] = 0x20001892
        0x08001a18:    7011        .p      STRB     r1,[r2,#0]
        0x08001a1a:    6841        Ah      LDR      r1,[r0,#4]
        0x08001a1c:    6882        .h      LDR      r2,[r0,#8]
        0x08001a1e:    4b36        6K      LDR      r3,[pc,#216] ; [0x8001af8] = 0x200017b4
        0x08001a20:    601a        .`      STR      r2,[r3,#0]
        0x08001a22:    4c36        6L      LDR      r4,[pc,#216] ; [0x8001afc] = 0x20001784
        0x08001a24:    6021        !`      STR      r1,[r4,#0]
        0x08001a26:    7800        .x      LDRB     r0,[r0,#0]
        0x08001a28:    4935        5I      LDR      r1,[pc,#212] ; [0x8001b00] = 0x20001893
        0x08001a2a:    7008        .p      STRB     r0,[r1,#0]
        0x08001a2c:    2500        .%      MOVS     r5,#0
        0x08001a2e:    4e35        5N      LDR      r6,[pc,#212] ; [0x8001b04] = 0x20001894
        0x08001a30:    b2e8        ..      UXTB     r0,r5
        0x08001a32:    f000f9ed    ....    BL       fft_adc_rdat_reg_get ; 0x8001e10
        0x08001a36:    c601        ..      STM      r6!,{r0}
        0x08001a38:    1c6d        m.      ADDS     r5,r5,#1
        0x08001a3a:    2d03        .-      CMP      r5,#3
        0x08001a3c:    d1f8        ..      BNE      0x8001a30 ; dc_cal_init + 32
        0x08001a3e:    2500        .%      MOVS     r5,#0
        0x08001a40:    4e31        1N      LDR      r6,[pc,#196] ; [0x8001b08] = 0x2000178c
        0x08001a42:    b2e8        ..      UXTB     r0,r5
        0x08001a44:    f001f9c2    ....    BL       radar_chirp_num_get ; 0x8002dcc
        0x08001a48:    c601        ..      STM      r6!,{r0}
        0x08001a4a:    1c6d        m.      ADDS     r5,r5,#1
        0x08001a4c:    2d08        .-      CMP      r5,#8
        0x08001a4e:    d1f8        ..      BNE      0x8001a42 ; dc_cal_init + 50
        0x08001a50:    2500        .%      MOVS     r5,#0
        0x08001a52:    4e2e        .N      LDR      r6,[pc,#184] ; [0x8001b0c] = 0x200018c4
        0x08001a54:    b2e8        ..      UXTB     r0,r5
        0x08001a56:    f002f959    ..Y.    BL       radar_tx_bpm_ctrl_get ; 0x8003d0c
        0x08001a5a:    c601        ..      STM      r6!,{r0}
        0x08001a5c:    1c6d        m.      ADDS     r5,r5,#1
        0x08001a5e:    2d08        .-      CMP      r5,#8
        0x08001a60:    d1f8        ..      BNE      0x8001a54 ; dc_cal_init + 68
        0x08001a62:    2500        .%      MOVS     r5,#0
        0x08001a64:    4e2a        *N      LDR      r6,[pc,#168] ; [0x8001b10] = 0x200018a4
        0x08001a66:    b2e8        ..      UXTB     r0,r5
        0x08001a68:    f002f932    ..2.    BL       radar_subframe_repeat_times_get ; 0x8003cd0
        0x08001a6c:    c601        ..      STM      r6!,{r0}
        0x08001a6e:    1c6d        m.      ADDS     r5,r5,#1
        0x08001a70:    2d08        .-      CMP      r5,#8
        0x08001a72:    d1f8        ..      BNE      0x8001a66 ; dc_cal_init + 86
        0x08001a74:    f002f8d2    ....    BL       radar_subframe_num_get ; 0x8003c1c
        0x08001a78:    4926        &I      LDR      r1,[pc,#152] ; [0x8001b14] = 0x200018a0
        0x08001a7a:    7008        .p      STRB     r0,[r1,#0]
        0x08001a7c:    f001fbc4    ....    BL       radar_frame_repeat_times_get ; 0x8003208
        0x08001a80:    4925        %I      LDR      r1,[pc,#148] ; [0x8001b18] = 0x200017b8
        0x08001a82:    6008        .`      STR      r0,[r1,#0]
        0x08001a84:    f001fb1e    ....    BL       radar_filter_chirp_size_get ; 0x80030c4
        0x08001a88:    4669        iF      MOV      r1,sp
        0x08001a8a:    2201        ."      MOVS     r2,#1
        0x08001a8c:    804a        J.      STRH     r2,[r1,#2]
        0x08001a8e:    0082        ..      LSLS     r2,r0,#2
        0x08001a90:    4b22        "K      LDR      r3,[pc,#136] ; [0x8001b1c] = 0x20001780
        0x08001a92:    601a        .`      STR      r2,[r3,#0]
        0x08001a94:    00c0        ..      LSLS     r0,r0,#3
        0x08001a96:    1cc0        ..      ADDS     r0,r0,#3
        0x08001a98:    8008        ..      STRH     r0,[r1,#0]
        0x08001a9a:    4821        !H      LDR      r0,[pc,#132] ; [0x8001b20] = 0x800143d
        0x08001a9c:    9003        ..      STR      r0,[sp,#0xc]
        0x08001a9e:    4821        !H      LDR      r0,[pc,#132] ; [0x8001b24] = 0x8001445
        0x08001aa0:    9002        ..      STR      r0,[sp,#8]
        0x08001aa2:    6820         h      LDR      r0,[r4,#0]
        0x08001aa4:    9001        ..      STR      r0,[sp,#4]
        0x08001aa6:    2400        .$      MOVS     r4,#0
        0x08001aa8:    4620         F      MOV      r0,r4
        0x08001aaa:    f000fc5d    ..].    BL       hal_fft_set_config ; 0x8002368
        0x08001aae:    b2e5        ..      UXTB     r5,r4
        0x08001ab0:    2101        .!      MOVS     r1,#1
        0x08001ab2:    4628        (F      MOV      r0,r5
        0x08001ab4:    f001f990    ....    BL       radar_chirp_num_set ; 0x8002dd8
        0x08001ab8:    1c64        d.      ADDS     r4,r4,#1
        0x08001aba:    2d07        .-      CMP      r5,#7
        0x08001abc:    d3f7        ..      BCC      0x8001aae ; dc_cal_init + 158
        0x08001abe:    2500        .%      MOVS     r5,#0
        0x08001ac0:    b2ec        ..      UXTB     r4,r5
        0x08001ac2:    2102        .!      MOVS     r1,#2
        0x08001ac4:    4620         F      MOV      r0,r4
        0x08001ac6:    f002f927    ..'.    BL       radar_tx_bpm_ctrl_set ; 0x8003d18
        0x08001aca:    1c6d        m.      ADDS     r5,r5,#1
        0x08001acc:    2c07        .,      CMP      r4,#7
        0x08001ace:    d3f7        ..      BCC      0x8001ac0 ; dc_cal_init + 176
        0x08001ad0:    2500        .%      MOVS     r5,#0
        0x08001ad2:    b2ec        ..      UXTB     r4,r5
        0x08001ad4:    2101        .!      MOVS     r1,#1
        0x08001ad6:    4620         F      MOV      r0,r4
        0x08001ad8:    f002f902    ....    BL       radar_subframe_repeat_times_set ; 0x8003ce0
        0x08001adc:    1c6d        m.      ADDS     r5,r5,#1
        0x08001ade:    2c07        .,      CMP      r4,#7
        0x08001ae0:    d3f7        ..      BCC      0x8001ad2 ; dc_cal_init + 194
        0x08001ae2:    2401        .$      MOVS     r4,#1
        0x08001ae4:    4620         F      MOV      r0,r4
        0x08001ae6:    f002f89f    ....    BL       radar_subframe_num_set ; 0x8003c28
        0x08001aea:    4620         F      MOV      r0,r4
        0x08001aec:    f001fb92    ....    BL       radar_frame_repeat_times_set ; 0x8003214
        0x08001af0:    b004        ..      ADD      sp,sp,#0x10
        0x08001af2:    bd70        p.      POP      {r4-r6,pc}
    $d.1
    __arm_cp.0_0
        0x08001af4:    20001892    ...     DCD    536877202
    __arm_cp.0_1
        0x08001af8:    200017b4    ...     DCD    536876980
    __arm_cp.0_2
        0x08001afc:    20001784    ...     DCD    536876932
    __arm_cp.0_3
        0x08001b00:    20001893    ...     DCD    536877203
    __arm_cp.0_4
        0x08001b04:    20001894    ...     DCD    536877204
    __arm_cp.0_5
        0x08001b08:    2000178c    ...     DCD    536876940
    __arm_cp.0_6
        0x08001b0c:    200018c4    ...     DCD    536877252
    __arm_cp.0_7
        0x08001b10:    200018a4    ...     DCD    536877220
    __arm_cp.0_8
        0x08001b14:    200018a0    ...     DCD    536877216
    __arm_cp.0_9
        0x08001b18:    200017b8    ...     DCD    536876984
    __arm_cp.0_10
        0x08001b1c:    20001780    ...     DCD    536876928
    __arm_cp.0_11
        0x08001b20:    0800143d    =...    DCD    134222909
    __arm_cp.0_12
        0x08001b24:    08001445    E...    DCD    134222917
    $t.79
    dcdc_vout_increase
        0x08001b28:    4803        .H      LDR      r0,[pc,#12] ; [0x8001b38] = 0x40103456
        0x08001b2a:    7801        .x      LDRB     r1,[r0,#0]
        0x08001b2c:    22f0        ."      MOVS     r2,#0xf0
        0x08001b2e:    400a        .@      ANDS     r2,r2,r1
        0x08001b30:    320a        .2      ADDS     r2,r2,#0xa
        0x08001b32:    7002        .p      STRB     r2,[r0,#0]
        0x08001b34:    4770        pG      BX       lr
        0x08001b36:    46c0        .F      MOV      r8,r8
    $d.80
    __arm_cp.40_0
        0x08001b38:    40103456    V4.@    DCD    1074803798
    $t.14
    delay_us
        0x08001b3c:    b580        ..      PUSH     {r7,lr}
        0x08001b3e:    f000fbc3    ....    BL       hal_dualtimer_delay_us ; 0x80022c8
        0x08001b42:    bd80        ..      POP      {r7,pc}
    dualtimer_get_default_config
        0x08001b44:    2100        .!      MOVS     r1,#0
        0x08001b46:    4a02        .J      LDR      r2,[pc,#8] ; [0x8001b50] = 0x1000102
        0x08001b48:    6002        .`      STR      r2,[r0,#0]
        0x08001b4a:    6041        A`      STR      r1,[r0,#4]
        0x08001b4c:    4770        pG      BX       lr
        0x08001b4e:    46c0        .F      MOV      r8,r8
    $d.4
    __arm_cp.2_0
        0x08001b50:    01000102    ....    DCD    16777474
    $t.15
    dualtimer_get_value
        0x08001b54:    00c0        ..      LSLS     r0,r0,#3
        0x08001b56:    4923        #I      LDR      r1,[pc,#140] ; [0x8001be4] = 0x2000158c
        0x08001b58:    1808        ..      ADDS     r0,r1,r0
        0x08001b5a:    6840        @h      LDR      r0,[r0,#4]
        0x08001b5c:    6840        @h      LDR      r0,[r0,#4]
        0x08001b5e:    4770        pG      BX       lr
    dualtimer_hdl_proc
        0x08001b60:    b510        ..      PUSH     {r4,lr}
        0x08001b62:    4c20         L      LDR      r4,[pc,#128] ; [0x8001be4] = 0x2000158c
        0x08001b64:    6860        `h      LDR      r0,[r4,#4]
        0x08001b66:    6941        Ai      LDR      r1,[r0,#0x14]
        0x08001b68:    2900        .)      CMP      r1,#0
        0x08001b6a:    d005        ..      BEQ      0x8001b78 ; dualtimer_hdl_proc + 24
        0x08001b6c:    2101        .!      MOVS     r1,#1
        0x08001b6e:    60c1        .`      STR      r1,[r0,#0xc]
        0x08001b70:    6820         h      LDR      r0,[r4,#0]
        0x08001b72:    2800        .(      CMP      r0,#0
        0x08001b74:    d000        ..      BEQ      0x8001b78 ; dualtimer_hdl_proc + 24
        0x08001b76:    4780        .G      BLX      r0
        0x08001b78:    68e0        .h      LDR      r0,[r4,#0xc]
        0x08001b7a:    6941        Ai      LDR      r1,[r0,#0x14]
        0x08001b7c:    2900        .)      CMP      r1,#0
        0x08001b7e:    d005        ..      BEQ      0x8001b8c ; dualtimer_hdl_proc + 44
        0x08001b80:    2101        .!      MOVS     r1,#1
        0x08001b82:    60c1        .`      STR      r1,[r0,#0xc]
        0x08001b84:    68a0        .h      LDR      r0,[r4,#8]
        0x08001b86:    2800        .(      CMP      r0,#0
        0x08001b88:    d000        ..      BEQ      0x8001b8c ; dualtimer_hdl_proc + 44
        0x08001b8a:    4780        .G      BLX      r0
        0x08001b8c:    bd10        ..      POP      {r4,pc}
        0x08001b8e:    46c0        .F      MOV      r8,r8
    dualtimer_init
        0x08001b90:    b580        ..      PUSH     {r7,lr}
        0x08001b92:    f002f9a3    ....    BL       sys_clk_enable_dualtimer ; 0x8003edc
        0x08001b96:    bd80        ..      POP      {r7,pc}
    dualtimer_set_config
        0x08001b98:    b510        ..      PUSH     {r4,lr}
        0x08001b9a:    00c9        ..      LSLS     r1,r1,#3
        0x08001b9c:    4a11        .J      LDR      r2,[pc,#68] ; [0x8001be4] = 0x2000158c
        0x08001b9e:    1851        Q.      ADDS     r1,r2,r1
        0x08001ba0:    6849        Ih      LDR      r1,[r1,#4]
        0x08001ba2:    6842        Bh      LDR      r2,[r0,#4]
        0x08001ba4:    600a        .`      STR      r2,[r1,#0]
        0x08001ba6:    7803        .x      LDRB     r3,[r0,#0]
        0x08001ba8:    1e9c        ..      SUBS     r4,r3,#2
        0x08001baa:    4262        bB      RSBS     r2,r4,#0
        0x08001bac:    4162        bA      ADCS     r2,r2,r4
        0x08001bae:    2b00        .+      CMP      r3,#0
        0x08001bb0:    d001        ..      BEQ      0x8001bb6 ; dualtimer_set_config + 30
        0x08001bb2:    0192        ..      LSLS     r2,r2,#6
        0x08001bb4:    e000        ..      B        0x8001bb8 ; dualtimer_set_config + 32
        0x08001bb6:    2241        A"      MOVS     r2,#0x41
        0x08001bb8:    7883        .x      LDRB     r3,[r0,#2]
        0x08001bba:    009b        ..      LSLS     r3,r3,#2
        0x08001bbc:    4313        .C      ORRS     r3,r3,r2
        0x08001bbe:    78c2        .x      LDRB     r2,[r0,#3]
        0x08001bc0:    0752        R.      LSLS     r2,r2,#29
        0x08001bc2:    0e12        ..      LSRS     r2,r2,#24
        0x08001bc4:    431a        .C      ORRS     r2,r2,r3
        0x08001bc6:    7840        @x      LDRB     r0,[r0,#1]
        0x08001bc8:    0040        @.      LSLS     r0,r0,#1
        0x08001bca:    4310        .C      ORRS     r0,r0,r2
        0x08001bcc:    6088        .`      STR      r0,[r1,#8]
        0x08001bce:    bd10        ..      POP      {r4,pc}
    dualtimer_start
        0x08001bd0:    00c0        ..      LSLS     r0,r0,#3
        0x08001bd2:    4904        .I      LDR      r1,[pc,#16] ; [0x8001be4] = 0x2000158c
        0x08001bd4:    1808        ..      ADDS     r0,r1,r0
        0x08001bd6:    6840        @h      LDR      r0,[r0,#4]
        0x08001bd8:    6881        .h      LDR      r1,[r0,#8]
        0x08001bda:    2280        ."      MOVS     r2,#0x80
        0x08001bdc:    430a        .C      ORRS     r2,r2,r1
        0x08001bde:    6082        .`      STR      r2,[r0,#8]
        0x08001be0:    4770        pG      BX       lr
        0x08001be2:    46c0        .F      MOV      r8,r8
    $d.10
    __arm_cp.5_0
        0x08001be4:    2000158c    ...     DCD    536876428
    $t.6
    efuse_read_pmu_mode
        0x08001be8:    480f        .H      LDR      r0,[pc,#60] ; [0x8001c28] = 0x40103826
        0x08001bea:    7f01        ..      LDRB     r1,[r0,#0x1c]
        0x08001bec:    22fd        ."      MOVS     r2,#0xfd
        0x08001bee:    400a        .@      ANDS     r2,r2,r1
        0x08001bf0:    7702        .w      STRB     r2,[r0,#0x1c]
        0x08001bf2:    490e        .I      LDR      r1,[pc,#56] ; [0x8001c2c] = 0x40103801
        0x08001bf4:    2251        Q"      MOVS     r2,#0x51
        0x08001bf6:    700a        .p      STRB     r2,[r1,#0]
        0x08001bf8:    7802        .x      LDRB     r2,[r0,#0]
        0x08001bfa:    0792        ..      LSLS     r2,r2,#30
        0x08001bfc:    d5fc        ..      BPL      0x8001bf8 ; efuse_read_pmu_mode + 16
        0x08001bfe:    7d48        H}      LDRB     r0,[r1,#0x15]
        0x08001c00:    0780        ..      LSLS     r0,r0,#30
        0x08001c02:    0fc0        ..      LSRS     r0,r0,#31
        0x08001c04:    4770        pG      BX       lr
        0x08001c06:    46c0        .F      MOV      r8,r8
    efuse_read_xtal_freq
        0x08001c08:    4807        .H      LDR      r0,[pc,#28] ; [0x8001c28] = 0x40103826
        0x08001c0a:    7f01        ..      LDRB     r1,[r0,#0x1c]
        0x08001c0c:    22fd        ."      MOVS     r2,#0xfd
        0x08001c0e:    400a        .@      ANDS     r2,r2,r1
        0x08001c10:    7702        .w      STRB     r2,[r0,#0x1c]
        0x08001c12:    4906        .I      LDR      r1,[pc,#24] ; [0x8001c2c] = 0x40103801
        0x08001c14:    2251        Q"      MOVS     r2,#0x51
        0x08001c16:    700a        .p      STRB     r2,[r1,#0]
        0x08001c18:    7802        .x      LDRB     r2,[r0,#0]
        0x08001c1a:    0792        ..      LSLS     r2,r2,#30
        0x08001c1c:    d5fc        ..      BPL      0x8001c18 ; efuse_read_xtal_freq + 16
        0x08001c1e:    7d49        I}      LDRB     r1,[r1,#0x15]
        0x08001c20:    2001        .       MOVS     r0,#1
        0x08001c22:    4008        .@      ANDS     r0,r0,r1
        0x08001c24:    4770        pG      BX       lr
        0x08001c26:    46c0        .F      MOV      r8,r8
    $d.5
    __arm_cp.2_0
        0x08001c28:    40103826    &8.@    DCD    1074804774
    __arm_cp.2_1
        0x08001c2c:    40103801    .8.@    DCD    1074804737
    $t.2
    ferror
        0x08001c30:    2000        .       MOVS     r0,#0
        0x08001c32:    43c0        .C      MVNS     r0,r0
        0x08001c34:    4770        pG      BX       lr
        0x08001c36:    0000        ..      MOVS     r0,r0
    fft_adc_1d_fft_cfg
        0x08001c38:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08001c3a:    4ca5        .L      LDR      r4,[pc,#660] ; [0x8001ed0] = 0x40010000
        0x08001c3c:    6825        %h      LDR      r5,[r4,#0]
        0x08001c3e:    2602        .&      MOVS     r6,#2
        0x08001c40:    43b5        .C      BICS     r5,r5,r6
        0x08001c42:    6025        %`      STR      r5,[r4,#0]
        0x08001c44:    0405        ..      LSLS     r5,r0,#16
        0x08001c46:    4e17        .N      LDR      r6,[pc,#92] ; [0x8001ca4] = 0x7fe00000
        0x08001c48:    402e        .@      ANDS     r6,r6,r5
        0x08001c4a:    251e        .%      MOVS     r5,#0x1e
        0x08001c4c:    4005        .@      ANDS     r5,r5,r0
        0x08001c4e:    070f        ..      LSLS     r7,r1,#28
        0x08001c50:    0aff        ..      LSRS     r7,r7,#11
        0x08001c52:    197d        }.      ADDS     r5,r7,r5
        0x08001c54:    19ad        ..      ADDS     r5,r5,r6
        0x08001c56:    6866        fh      LDR      r6,[r4,#4]
        0x08001c58:    4f13        .O      LDR      r7,[pc,#76] ; [0x8001ca8] = 0x1ffe1
        0x08001c5a:    4037        7@      ANDS     r7,r7,r6
        0x08001c5c:    19ed        ..      ADDS     r5,r5,r7
        0x08001c5e:    6065        e`      STR      r5,[r4,#4]
        0x08001c60:    0c05        ..      LSRS     r5,r0,#16
        0x08001c62:    1e6d        m.      SUBS     r5,r5,#1
        0x08001c64:    4e62        bN      LDR      r6,[pc,#392] ; [0x8001df0] = 0x3ff
        0x08001c66:    402e        .@      ANDS     r6,r6,r5
        0x08001c68:    0292        ..      LSLS     r2,r2,#10
        0x08001c6a:    4d38        8M      LDR      r5,[pc,#224] ; [0x8001d4c] = 0xffc00
        0x08001c6c:    1952        R.      ADDS     r2,r2,r5
        0x08001c6e:    402a        *@      ANDS     r2,r2,r5
        0x08001c70:    1992        ..      ADDS     r2,r2,r6
        0x08001c72:    60e2        .`      STR      r2,[r4,#0xc]
        0x08001c74:    0189        ..      LSLS     r1,r1,#6
        0x08001c76:    4a5f        _J      LDR      r2,[pc,#380] ; [0x8001df4] = 0xffc00000
        0x08001c78:    1889        ..      ADDS     r1,r1,r2
        0x08001c7a:    4011        .@      ANDS     r1,r1,r2
        0x08001c7c:    60a1        .`      STR      r1,[r4,#8]
        0x08001c7e:    2103        .!      MOVS     r1,#3
        0x08001c80:    078a        ..      LSLS     r2,r1,#30
        0x08001c82:    9d05        ..      LDR      r5,[sp,#0x14]
        0x08001c84:    03ad        ..      LSLS     r5,r5,#14
        0x08001c86:    18aa        ..      ADDS     r2,r5,r2
        0x08001c88:    4d3f        ?M      LDR      r5,[pc,#252] ; [0x8001d88] = 0xffff0000
        0x08001c8a:    4015        .@      ANDS     r5,r5,r2
        0x08001c8c:    0409        ..      LSLS     r1,r1,#16
        0x08001c8e:    1859        Y.      ADDS     r1,r3,r1
        0x08001c90:    0889        ..      LSRS     r1,r1,#2
        0x08001c92:    b289        ..      UXTH     r1,r1
        0x08001c94:    1949        I.      ADDS     r1,r1,r5
        0x08001c96:    6121        !a      STR      r1,[r4,#0x10]
        0x08001c98:    07c0        ..      LSLS     r0,r0,#31
        0x08001c9a:    0f80        ..      LSRS     r0,r0,#30
        0x08001c9c:    6821        !h      LDR      r1,[r4,#0]
        0x08001c9e:    4301        .C      ORRS     r1,r1,r0
        0x08001ca0:    6021        !`      STR      r1,[r4,#0]
        0x08001ca2:    bdf0        ..      POP      {r4-r7,pc}
    $d.35
    __arm_cp.17_1
        0x08001ca4:    7fe00000    ....    DCD    2145386496
    __arm_cp.17_2
        0x08001ca8:    0001ffe1    ....    DCD    131041
    $t.32
    fft_adc_1d_fft_enable
        0x08001cac:    4975        uI      LDR      r1,[pc,#468] ; [0x8001e84] = 0x40010004
        0x08001cae:    680a        .h      LDR      r2,[r1,#0]
        0x08001cb0:    2301        .#      MOVS     r3,#1
        0x08001cb2:    439a        .C      BICS     r2,r2,r3
        0x08001cb4:    1810        ..      ADDS     r0,r2,r0
        0x08001cb6:    6008        .`      STR      r0,[r1,#0]
        0x08001cb8:    4770        pG      BX       lr
        0x08001cba:    46c0        .F      MOV      r8,r8
    fft_adc_2d_fft_cfg
        0x08001cbc:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08001cbe:    b081        ..      SUB      sp,sp,#4
        0x08001cc0:    9300        ..      STR      r3,[sp,#0]
        0x08001cc2:    4613        .F      MOV      r3,r2
        0x08001cc4:    460a        .F      MOV      r2,r1
        0x08001cc6:    4601        .F      MOV      r1,r0
        0x08001cc8:    240f        .$      MOVS     r4,#0xf
        0x08001cca:    0466        f.      LSLS     r6,r4,#17
        0x08001ccc:    03c4        ..      LSLS     r4,r0,#15
        0x08001cce:    4034        4@      ANDS     r4,r4,r6
        0x08001cd0:    0bc5        ..      LSRS     r5,r0,#15
        0x08001cd2:    271e        .'      MOVS     r7,#0x1e
        0x08001cd4:    402f        /@      ANDS     r7,r7,r5
        0x08001cd6:    193f        ?.      ADDS     r7,r7,r4
        0x08001cd8:    4c7d        }L      LDR      r4,[pc,#500] ; [0x8001ed0] = 0x40010000
        0x08001cda:    6860        `h      LDR      r0,[r4,#4]
        0x08001cdc:    4d1a        .M      LDR      r5,[pc,#104] ; [0x8001d48] = 0x1ffe0
        0x08001cde:    4028        (@      ANDS     r0,r0,r5
        0x08001ce0:    1838        8.      ADDS     r0,r7,r0
        0x08001ce2:    1c40        @.      ADDS     r0,r0,#1
        0x08001ce4:    6060        ``      STR      r0,[r4,#4]
        0x08001ce6:    0208        ..      LSLS     r0,r1,#8
        0x08001ce8:    4030        0@      ANDS     r0,r0,r6
        0x08001cea:    07ce        ..      LSLS     r6,r1,#31
        0x08001cec:    0ab6        ..      LSRS     r6,r6,#10
        0x08001cee:    0717        ..      LSLS     r7,r2,#28
        0x08001cf0:    0eff        ..      LSRS     r7,r7,#27
        0x08001cf2:    19be        ..      ADDS     r6,r7,r6
        0x08001cf4:    1830        0.      ADDS     r0,r6,r0
        0x08001cf6:    0192        ..      LSLS     r2,r2,#6
        0x08001cf8:    4e3e        >N      LDR      r6,[pc,#248] ; [0x8001df4] = 0xffc00000
        0x08001cfa:    1992        ..      ADDS     r2,r2,r6
        0x08001cfc:    4032        2@      ANDS     r2,r2,r6
        0x08001cfe:    1880        ..      ADDS     r0,r0,r2
        0x08001d00:    1c6a        j.      ADDS     r2,r5,#1
        0x08001d02:    68a5        .h      LDR      r5,[r4,#8]
        0x08001d04:    4015        .@      ANDS     r5,r5,r2
        0x08001d06:    1940        @.      ADDS     r0,r0,r5
        0x08001d08:    60a0        .`      STR      r0,[r4,#8]
        0x08001d0a:    0c18        ..      LSRS     r0,r3,#16
        0x08001d0c:    1e40        @.      SUBS     r0,r0,#1
        0x08001d0e:    4add        .J      LDR      r2,[pc,#884] ; [0x8002084] = 0x3ff
        0x08001d10:    4002        .@      ANDS     r2,r2,r0
        0x08001d12:    0298        ..      LSLS     r0,r3,#10
        0x08001d14:    4bdd        .K      LDR      r3,[pc,#884] ; [0x800208c] = 0xffc00
        0x08001d16:    18c0        ..      ADDS     r0,r0,r3
        0x08001d18:    4018        .@      ANDS     r0,r0,r3
        0x08001d1a:    1880        ..      ADDS     r0,r0,r2
        0x08001d1c:    60e0        .`      STR      r0,[r4,#0xc]
        0x08001d1e:    2003        .       MOVS     r0,#3
        0x08001d20:    0782        ..      LSLS     r2,r0,#30
        0x08001d22:    9b06        ..      LDR      r3,[sp,#0x18]
        0x08001d24:    039b        ..      LSLS     r3,r3,#14
        0x08001d26:    189a        ..      ADDS     r2,r3,r2
        0x08001d28:    4be9        .K      LDR      r3,[pc,#932] ; [0x80020d0] = 0xffff0000
        0x08001d2a:    4013        .@      ANDS     r3,r3,r2
        0x08001d2c:    0400        ..      LSLS     r0,r0,#16
        0x08001d2e:    9a00        ..      LDR      r2,[sp,#0]
        0x08001d30:    1810        ..      ADDS     r0,r2,r0
        0x08001d32:    0880        ..      LSRS     r0,r0,#2
        0x08001d34:    b280        ..      UXTH     r0,r0
        0x08001d36:    18c0        ..      ADDS     r0,r0,r3
        0x08001d38:    6120         a      STR      r0,[r4,#0x10]
        0x08001d3a:    2002        .       MOVS     r0,#2
        0x08001d3c:    4008        .@      ANDS     r0,r0,r1
        0x08001d3e:    6821        !h      LDR      r1,[r4,#0]
        0x08001d40:    4301        .C      ORRS     r1,r1,r0
        0x08001d42:    6021        !`      STR      r1,[r4,#0]
        0x08001d44:    b001        ..      ADD      sp,sp,#4
        0x08001d46:    bdf0        ..      POP      {r4-r7,pc}
    $d.39
    __arm_cp.19_1
        0x08001d48:    0001ffe0    ....    DCD    131040
    __arm_cp.19_4
        0x08001d4c:    000ffc00    ....    DCD    1047552
    $t.36
    fft_adc_2d_fft_enable
        0x08001d50:    4903        .I      LDR      r1,[pc,#12] ; [0x8001d60] = 0x40010008
        0x08001d52:    680a        .h      LDR      r2,[r1,#0]
        0x08001d54:    2301        .#      MOVS     r3,#1
        0x08001d56:    439a        .C      BICS     r2,r2,r3
        0x08001d58:    1810        ..      ADDS     r0,r2,r0
        0x08001d5a:    6008        .`      STR      r0,[r1,#0]
        0x08001d5c:    4770        pG      BX       lr
        0x08001d5e:    46c0        .F      MOV      r8,r8
    $d.37
    __arm_cp.18_0
        0x08001d60:    40010008    ...@    DCD    1073807368
    $t.30
    fft_adc_fft_addr_set
        0x08001d64:    b510        ..      PUSH     {r4,lr}
        0x08001d66:    4a07        .J      LDR      r2,[pc,#28] ; [0x8001d84] = 0x40010010
        0x08001d68:    6813        .h      LDR      r3,[r2,#0]
        0x08001d6a:    2303        .#      MOVS     r3,#3
        0x08001d6c:    079c        ..      LSLS     r4,r3,#30
        0x08001d6e:    0389        ..      LSLS     r1,r1,#14
        0x08001d70:    1909        ..      ADDS     r1,r1,r4
        0x08001d72:    4cde        .L      LDR      r4,[pc,#888] ; [0x80020ec] = 0xffff0000
        0x08001d74:    400c        .@      ANDS     r4,r4,r1
        0x08001d76:    0419        ..      LSLS     r1,r3,#16
        0x08001d78:    1840        @.      ADDS     r0,r0,r1
        0x08001d7a:    0880        ..      LSRS     r0,r0,#2
        0x08001d7c:    b280        ..      UXTH     r0,r0
        0x08001d7e:    1820         .      ADDS     r0,r4,r0
        0x08001d80:    6010        .`      STR      r0,[r2,#0]
        0x08001d82:    bd10        ..      POP      {r4,pc}
    $d.31
    __arm_cp.15_0
        0x08001d84:    40010010    ...@    DCD    1073807376
    __arm_cp.15_1
        0x08001d88:    ffff0000    ....    DCD    4294901760
    $t.24
    fft_adc_rdat_addr_set
        0x08001d8c:    4950        PI      LDR      r1,[pc,#320] ; [0x8001ed0] = 0x40010000
        0x08001d8e:    680a        .h      LDR      r2,[r1,#0]
        0x08001d90:    4b16        .K      LDR      r3,[pc,#88] ; [0x8001dec] = 0xfff0000f
        0x08001d92:    4013        .@      ANDS     r3,r3,r2
        0x08001d94:    2203        ."      MOVS     r2,#3
        0x08001d96:    0492        ..      LSLS     r2,r2,#18
        0x08001d98:    0080        ..      LSLS     r0,r0,#2
        0x08001d9a:    1880        ..      ADDS     r0,r0,r2
        0x08001d9c:    4a16        .J      LDR      r2,[pc,#88] ; [0x8001df8] = 0xffff0
        0x08001d9e:    4002        .@      ANDS     r2,r2,r0
        0x08001da0:    1898        ..      ADDS     r0,r3,r2
        0x08001da2:    6008        .`      STR      r0,[r1,#0]
        0x08001da4:    4770        pG      BX       lr
        0x08001da6:    46c0        .F      MOV      r8,r8
    fft_adc_rdat_cfg
        0x08001da8:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x08001daa:    4b49        IK      LDR      r3,[pc,#292] ; [0x8001ed0] = 0x40010000
        0x08001dac:    681c        .h      LDR      r4,[r3,#0]
        0x08001dae:    2502        .%      MOVS     r5,#2
        0x08001db0:    43ac        .C      BICS     r4,r4,r5
        0x08001db2:    601c        .`      STR      r4,[r3,#0]
        0x08001db4:    681c        .h      LDR      r4,[r3,#0]
        0x08001db6:    4d0d        .M      LDR      r5,[pc,#52] ; [0x8001dec] = 0xfff0000f
        0x08001db8:    4025        %@      ANDS     r5,r5,r4
        0x08001dba:    601d        .`      STR      r5,[r3,#0]
        0x08001dbc:    0c04        ..      LSRS     r4,r0,#16
        0x08001dbe:    1e64        d.      SUBS     r4,r4,#1
        0x08001dc0:    4db0        .M      LDR      r5,[pc,#704] ; [0x8002084] = 0x3ff
        0x08001dc2:    4025        %@      ANDS     r5,r5,r4
        0x08001dc4:    60dd        .`      STR      r5,[r3,#0xc]
        0x08001dc6:    0589        ..      LSLS     r1,r1,#22
        0x08001dc8:    4c0a        .L      LDR      r4,[pc,#40] ; [0x8001df4] = 0xffc00000
        0x08001dca:    1909        ..      ADDS     r1,r1,r4
        0x08001dcc:    6099        .`      STR      r1,[r3,#8]
        0x08001dce:    07c0        ..      LSLS     r0,r0,#31
        0x08001dd0:    0f80        ..      LSRS     r0,r0,#30
        0x08001dd2:    6819        .h      LDR      r1,[r3,#0]
        0x08001dd4:    4301        .C      ORRS     r1,r1,r0
        0x08001dd6:    6019        .`      STR      r1,[r3,#0]
        0x08001dd8:    2003        .       MOVS     r0,#3
        0x08001dda:    0480        ..      LSLS     r0,r0,#18
        0x08001ddc:    0091        ..      LSLS     r1,r2,#2
        0x08001dde:    1808        ..      ADDS     r0,r1,r0
        0x08001de0:    4905        .I      LDR      r1,[pc,#20] ; [0x8001df8] = 0xffff0
        0x08001de2:    4001        .@      ANDS     r1,r1,r0
        0x08001de4:    6818        .h      LDR      r0,[r3,#0]
        0x08001de6:    4308        .C      ORRS     r0,r0,r1
        0x08001de8:    6018        .`      STR      r0,[r3,#0]
        0x08001dea:    bdb0        ..      POP      {r4,r5,r7,pc}
    $d.23
    __arm_cp.11_1
        0x08001dec:    fff0000f    ....    DCD    4293918735
    __arm_cp.11_2
        0x08001df0:    000003ff    ....    DCD    1023
    __arm_cp.11_3
        0x08001df4:    ffc00000    ....    DCD    4290772992
    __arm_cp.11_4
        0x08001df8:    000ffff0    ....    DCD    1048560
    $t.20
    fft_adc_rdat_enable
        0x08001dfc:    1e41        A.      SUBS     r1,r0,#1
        0x08001dfe:    4188        .A      SBCS     r0,r0,r1
        0x08001e00:    0080        ..      LSLS     r0,r0,#2
        0x08001e02:    4933        3I      LDR      r1,[pc,#204] ; [0x8001ed0] = 0x40010000
        0x08001e04:    680a        .h      LDR      r2,[r1,#0]
        0x08001e06:    2304        .#      MOVS     r3,#4
        0x08001e08:    439a        .C      BICS     r2,r2,r3
        0x08001e0a:    4302        .C      ORRS     r2,r2,r0
        0x08001e0c:    600a        .`      STR      r2,[r1,#0]
        0x08001e0e:    4770        pG      BX       lr
    fft_adc_rdat_reg_get
        0x08001e10:    0080        ..      LSLS     r0,r0,#2
        0x08001e12:    4905        .I      LDR      r1,[pc,#20] ; [0x8001e28] = 0x8004200
        0x08001e14:    5808        .X      LDR      r0,[r1,r0]
        0x08001e16:    6800        .h      LDR      r0,[r0,#0]
        0x08001e18:    4770        pG      BX       lr
        0x08001e1a:    46c0        .F      MOV      r8,r8
    fft_adc_rdat_reg_set
        0x08001e1c:    0080        ..      LSLS     r0,r0,#2
        0x08001e1e:    4a02        .J      LDR      r2,[pc,#8] ; [0x8001e28] = 0x8004200
        0x08001e20:    5810        .X      LDR      r0,[r2,r0]
        0x08001e22:    6001        .`      STR      r1,[r0,#0]
        0x08001e24:    4770        pG      BX       lr
        0x08001e26:    46c0        .F      MOV      r8,r8
    $d.29
    __arm_cp.14_0
        0x08001e28:    08004200    .B..    DCD    134234624
    $t.12
    fft_adc_win_cfg
        0x08001e2c:    b510        ..      PUSH     {r4,lr}
        0x08001e2e:    4c08        .L      LDR      r4,[pc,#32] ; [0x8001e50] = 0x1ffc0
        0x08001e30:    4a14        .J      LDR      r2,[pc,#80] ; [0x8001e84] = 0x40010004
        0x08001e32:    4b08        .K      LDR      r3,[pc,#32] ; [0x8001e54] = 0xfffe003f
        0x08001e34:    0140        @.      LSLS     r0,r0,#5
        0x08001e36:    4020         @      ANDS     r0,r0,r4
        0x08001e38:    2901        .)      CMP      r1,#1
        0x08001e3a:    d104        ..      BNE      0x8001e46 ; fft_adc_win_cfg + 26
        0x08001e3c:    6811        .h      LDR      r1,[r2,#0]
        0x08001e3e:    4019        .@      ANDS     r1,r1,r3
        0x08001e40:    4301        .C      ORRS     r1,r1,r0
        0x08001e42:    6011        .`      STR      r1,[r2,#0]
        0x08001e44:    bd10        ..      POP      {r4,pc}
        0x08001e46:    6851        Qh      LDR      r1,[r2,#4]
        0x08001e48:    4019        .@      ANDS     r1,r1,r3
        0x08001e4a:    4301        .C      ORRS     r1,r1,r0
        0x08001e4c:    6051        Q`      STR      r1,[r2,#4]
        0x08001e4e:    bd10        ..      POP      {r4,pc}
    $d.13
    __arm_cp.6_0
        0x08001e50:    0001ffc0    ....    DCD    131008
    __arm_cp.6_2
        0x08001e54:    fffe003f    ?...    DCD    4294836287
    $t.10
    fft_adc_win_enable
        0x08001e58:    4a0a        .J      LDR      r2,[pc,#40] ; [0x8001e84] = 0x40010004
        0x08001e5a:    2901        .)      CMP      r1,#1
        0x08001e5c:    d108        ..      BNE      0x8001e70 ; fft_adc_win_enable + 24
        0x08001e5e:    1e41        A.      SUBS     r1,r0,#1
        0x08001e60:    4188        .A      SBCS     r0,r0,r1
        0x08001e62:    0140        @.      LSLS     r0,r0,#5
        0x08001e64:    6811        .h      LDR      r1,[r2,#0]
        0x08001e66:    2320         #      MOVS     r3,#0x20
        0x08001e68:    4399        .C      BICS     r1,r1,r3
        0x08001e6a:    4301        .C      ORRS     r1,r1,r0
        0x08001e6c:    6011        .`      STR      r1,[r2,#0]
        0x08001e6e:    4770        pG      BX       lr
        0x08001e70:    1e41        A.      SUBS     r1,r0,#1
        0x08001e72:    4188        .A      SBCS     r0,r0,r1
        0x08001e74:    0140        @.      LSLS     r0,r0,#5
        0x08001e76:    6851        Qh      LDR      r1,[r2,#4]
        0x08001e78:    2320         #      MOVS     r3,#0x20
        0x08001e7a:    4399        .C      BICS     r1,r1,r3
        0x08001e7c:    4301        .C      ORRS     r1,r1,r0
        0x08001e7e:    6051        Q`      STR      r1,[r2,#4]
        0x08001e80:    4770        pG      BX       lr
        0x08001e82:    46c0        .F      MOV      r8,r8
    $d.11
    __arm_cp.5_0
        0x08001e84:    40010004    ...@    DCD    1073807364
    $t.14
    fft_dc_cut_enable
        0x08001e88:    1e41        A.      SUBS     r1,r0,#1
        0x08001e8a:    4188        .A      SBCS     r0,r0,r1
        0x08001e8c:    00c0        ..      LSLS     r0,r0,#3
        0x08001e8e:    4910        .I      LDR      r1,[pc,#64] ; [0x8001ed0] = 0x40010000
        0x08001e90:    680a        .h      LDR      r2,[r1,#0]
        0x08001e92:    2308        .#      MOVS     r3,#8
        0x08001e94:    439a        .C      BICS     r2,r2,r3
        0x08001e96:    4302        .C      ORRS     r2,r2,r0
        0x08001e98:    600a        .`      STR      r2,[r1,#0]
        0x08001e9a:    4770        pG      BX       lr
    fft_dev_init
        0x08001e9c:    480c        .H      LDR      r0,[pc,#48] ; [0x8001ed0] = 0x40010000
        0x08001e9e:    6802        .h      LDR      r2,[r0,#0]
        0x08001ea0:    2101        .!      MOVS     r1,#1
        0x08001ea2:    438a        .C      BICS     r2,r2,r1
        0x08001ea4:    6002        .`      STR      r2,[r0,#0]
        0x08001ea6:    6802        .h      LDR      r2,[r0,#0]
        0x08001ea8:    430a        .C      ORRS     r2,r2,r1
        0x08001eaa:    6002        .`      STR      r2,[r0,#0]
        0x08001eac:    22ff        ."      MOVS     r2,#0xff
        0x08001eae:    0212        ..      LSLS     r2,r2,#8
        0x08001eb0:    6b43        Ck      LDR      r3,[r0,#0x34]
        0x08001eb2:    4313        .C      ORRS     r3,r3,r2
        0x08001eb4:    6343        Cc      STR      r3,[r0,#0x34]
        0x08001eb6:    6b43        Ck      LDR      r3,[r0,#0x34]
        0x08001eb8:    4393        .C      BICS     r3,r3,r2
        0x08001eba:    6343        Cc      STR      r3,[r0,#0x34]
        0x08001ebc:    6b42        Bk      LDR      r2,[r0,#0x34]
        0x08001ebe:    2380        .#      MOVS     r3,#0x80
        0x08001ec0:    4313        .C      ORRS     r3,r3,r2
        0x08001ec2:    220e        ."      MOVS     r2,#0xe
        0x08001ec4:    4393        .C      BICS     r3,r3,r2
        0x08001ec6:    6343        Cc      STR      r3,[r0,#0x34]
        0x08001ec8:    0388        ..      LSLS     r0,r1,#14
        0x08001eca:    492c        ,I      LDR      r1,[pc,#176] ; [0x8001f7c] = 0xe000e100
        0x08001ecc:    6008        .`      STR      r0,[r1,#0]
        0x08001ece:    4770        pG      BX       lr
    $d.1
    __arm_cp.0_0
        0x08001ed0:    40010000    ...@    DCD    1073807360
    $t.6
    fft_fill_this_buffer
        0x08001ed4:    b580        ..      PUSH     {r7,lr}
        0x08001ed6:    1e4a        J.      SUBS     r2,r1,#1
        0x08001ed8:    2a02        .*      CMP      r2,#2
        0x08001eda:    d209        ..      BCS      0x8001ef0 ; fft_fill_this_buffer + 28
        0x08001edc:    221c        ."      MOVS     r2,#0x1c
        0x08001ede:    434a        JC      MULS     r2,r1,r2
        0x08001ee0:    4906        .I      LDR      r1,[pc,#24] ; [0x8001efc] = 0x20001708
        0x08001ee2:    1889        ..      ADDS     r1,r1,r2
        0x08001ee4:    68c9        .h      LDR      r1,[r1,#0xc]
        0x08001ee6:    0849        I.      LSRS     r1,r1,#1
        0x08001ee8:    1809        ..      ADDS     r1,r1,r0
        0x08001eea:    f7ffff3b    ..;.    BL       fft_adc_fft_addr_set ; 0x8001d64
        0x08001eee:    bd80        ..      POP      {r7,pc}
        0x08001ef0:    2900        .)      CMP      r1,#0
        0x08001ef2:    d1fc        ..      BNE      0x8001eee ; fft_fill_this_buffer + 26
        0x08001ef4:    f7ffff4a    ..J.    BL       fft_adc_rdat_addr_set ; 0x8001d8c
        0x08001ef8:    bd80        ..      POP      {r7,pc}
        0x08001efa:    46c0        .F      MOV      r8,r8
    $d.7
    __arm_cp.3_0
        0x08001efc:    20001708    ...     DCD    536876808
    $t.16
    fft_input_data_type_set
        0x08001f00:    4989        .I      LDR      r1,[pc,#548] ; [0x8002128] = 0x40010014
        0x08001f02:    680a        .h      LDR      r2,[r1,#0]
        0x08001f04:    2304        .#      MOVS     r3,#4
        0x08001f06:    439a        .C      BICS     r2,r2,r3
        0x08001f08:    07c0        ..      LSLS     r0,r0,#31
        0x08001f0a:    0f40        @.      LSRS     r0,r0,#29
        0x08001f0c:    1810        ..      ADDS     r0,r2,r0
        0x08001f0e:    6008        .`      STR      r0,[r1,#0]
        0x08001f10:    4770        pG      BX       lr
        0x08001f12:    46c0        .F      MOV      r8,r8
    fft_irq_callback_set
        0x08001f14:    4927        'I      LDR      r1,[pc,#156] ; [0x8001fb4] = 0x200017ac
        0x08001f16:    6008        .`      STR      r0,[r1,#0]
        0x08001f18:    4770        pG      BX       lr
        0x08001f1a:    46c0        .F      MOV      r8,r8
    fft_irq_enable
        0x08001f1c:    4a13        .J      LDR      r2,[pc,#76] ; [0x8001f6c] = 0x40010034
        0x08001f1e:    2800        .(      CMP      r0,#0
        0x08001f20:    d010        ..      BEQ      0x8001f44 ; fft_irq_enable + 40
        0x08001f22:    1e4b        K.      SUBS     r3,r1,#1
        0x08001f24:    b2d9        ..      UXTB     r1,r3
        0x08001f26:    2001        .       MOVS     r0,#1
        0x08001f28:    2902        .)      CMP      r1,#2
        0x08001f2a:    4601        .F      MOV      r1,r0
        0x08001f2c:    d803        ..      BHI      0x8001f36 ; fft_irq_enable + 26
        0x08001f2e:    b259        Y.      SXTB     r1,r3
        0x08001f30:    0089        ..      LSLS     r1,r1,#2
        0x08001f32:    a30f        ..      ADR      r3,{pc}+0x3e ; 0x8001f70
        0x08001f34:    5859        YX      LDR      r1,[r3,r1]
        0x08001f36:    6813        .h      LDR      r3,[r2,#0]
        0x08001f38:    430b        .C      ORRS     r3,r3,r1
        0x08001f3a:    6013        .`      STR      r3,[r2,#0]
        0x08001f3c:    0380        ..      LSLS     r0,r0,#14
        0x08001f3e:    490f        .I      LDR      r1,[pc,#60] ; [0x8001f7c] = 0xe000e100
        0x08001f40:    6008        .`      STR      r0,[r1,#0]
        0x08001f42:    4770        pG      BX       lr
        0x08001f44:    2903        .)      CMP      r1,#3
        0x08001f46:    d006        ..      BEQ      0x8001f56 ; fft_irq_enable + 58
        0x08001f48:    2902        .)      CMP      r1,#2
        0x08001f4a:    d007        ..      BEQ      0x8001f5c ; fft_irq_enable + 64
        0x08001f4c:    2901        .)      CMP      r1,#1
        0x08001f4e:    d108        ..      BNE      0x8001f62 ; fft_irq_enable + 70
        0x08001f50:    6810        .h      LDR      r0,[r2,#0]
        0x08001f52:    2102        .!      MOVS     r1,#2
        0x08001f54:    e007        ..      B        0x8001f66 ; fft_irq_enable + 74
        0x08001f56:    6810        .h      LDR      r0,[r2,#0]
        0x08001f58:    2108        .!      MOVS     r1,#8
        0x08001f5a:    e004        ..      B        0x8001f66 ; fft_irq_enable + 74
        0x08001f5c:    6810        .h      LDR      r0,[r2,#0]
        0x08001f5e:    2104        .!      MOVS     r1,#4
        0x08001f60:    e001        ..      B        0x8001f66 ; fft_irq_enable + 74
        0x08001f62:    6810        .h      LDR      r0,[r2,#0]
        0x08001f64:    2101        .!      MOVS     r1,#1
        0x08001f66:    4388        .C      BICS     r0,r0,r1
        0x08001f68:    6010        .`      STR      r0,[r2,#0]
        0x08001f6a:    4770        pG      BX       lr
    $d.3
    __arm_cp.1_0
        0x08001f6c:    40010034    4..@    DCD    1073807412
        0x08001f70:    00000002    ....    DCD    2
        0x08001f74:    00000004    ....    DCD    4
        0x08001f78:    00000008    ....    DCD    8
    __arm_cp.1_2
        0x08001f7c:    e000e100    ....    DCD    3758153984
    $t.50
    fft_isr
        0x08001f80:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08001f82:    b081        ..      SUB      sp,sp,#4
        0x08001f84:    4604        .F      MOV      r4,r0
        0x08001f86:    2500        .%      MOVS     r5,#0
        0x08001f88:    4e09        .N      LDR      r6,[pc,#36] ; [0x8001fb0] = 0x40010034
        0x08001f8a:    4f0a        .O      LDR      r7,[pc,#40] ; [0x8001fb4] = 0x200017ac
        0x08001f8c:    4620         F      MOV      r0,r4
        0x08001f8e:    40e8        .@      LSRS     r0,r0,r5
        0x08001f90:    07c0        ..      LSLS     r0,r0,#31
        0x08001f92:    d008        ..      BEQ      0x8001fa6 ; fft_isr + 38
        0x08001f94:    2001        .       MOVS     r0,#1
        0x08001f96:    0200        ..      LSLS     r0,r0,#8
        0x08001f98:    40a8        .@      LSLS     r0,r0,r5
        0x08001f9a:    6831        1h      LDR      r1,[r6,#0]
        0x08001f9c:    4301        .C      ORRS     r1,r1,r0
        0x08001f9e:    6031        1`      STR      r1,[r6,#0]
        0x08001fa0:    6839        9h      LDR      r1,[r7,#0]
        0x08001fa2:    b2e8        ..      UXTB     r0,r5
        0x08001fa4:    4788        .G      BLX      r1
        0x08001fa6:    1c6d        m.      ADDS     r5,r5,#1
        0x08001fa8:    2d04        .-      CMP      r5,#4
        0x08001faa:    d1ef        ..      BNE      0x8001f8c ; fft_isr + 12
        0x08001fac:    b001        ..      ADD      sp,sp,#4
        0x08001fae:    bdf0        ..      POP      {r4-r7,pc}
    $d.51
    __arm_cp.25_0
        0x08001fb0:    40010034    4..@    DCD    1073807412
    __arm_cp.25_1
        0x08001fb4:    200017ac    ...     DCD    536876972
    $t.13
    fft_rank_id_get
        0x08001fb8:    283f        ?(      CMP      r0,#0x3f
        0x08001fba:    dc09        ..      BGT      0x8001fd0 ; fft_rank_id_get + 24
        0x08001fbc:    2807        .(      CMP      r0,#7
        0x08001fbe:    dd15        ..      BLE      0x8001fec ; fft_rank_id_get + 52
        0x08001fc0:    2808        .(      CMP      r0,#8
        0x08001fc2:    d01f        ..      BEQ      0x8002004 ; fft_rank_id_get + 76
        0x08001fc4:    2810        .(      CMP      r0,#0x10
        0x08001fc6:    d01f        ..      BEQ      0x8002008 ; fft_rank_id_get + 80
        0x08001fc8:    2820         (      CMP      r0,#0x20
        0x08001fca:    d127        '.      BNE      0x800201c ; fft_rank_id_get + 100
        0x08001fcc:    2005        .       MOVS     r0,#5
        0x08001fce:    4770        pG      BX       lr
        0x08001fd0:    28ff        .(      CMP      r0,#0xff
        0x08001fd2:    dd11        ..      BLE      0x8001ff8 ; fft_rank_id_get + 64
        0x08001fd4:    2101        .!      MOVS     r1,#1
        0x08001fd6:    020a        ..      LSLS     r2,r1,#8
        0x08001fd8:    4290        .B      CMP      r0,r2
        0x08001fda:    d017        ..      BEQ      0x800200c ; fft_rank_id_get + 84
        0x08001fdc:    028a        ..      LSLS     r2,r1,#10
        0x08001fde:    4290        .B      CMP      r0,r2
        0x08001fe0:    d016        ..      BEQ      0x8002010 ; fft_rank_id_get + 88
        0x08001fe2:    0249        I.      LSLS     r1,r1,#9
        0x08001fe4:    4288        .B      CMP      r0,r1
        0x08001fe6:    d119        ..      BNE      0x800201c ; fft_rank_id_get + 100
        0x08001fe8:    2009        .       MOVS     r0,#9
        0x08001fea:    4770        pG      BX       lr
        0x08001fec:    2802        .(      CMP      r0,#2
        0x08001fee:    d011        ..      BEQ      0x8002014 ; fft_rank_id_get + 92
        0x08001ff0:    2804        .(      CMP      r0,#4
        0x08001ff2:    d113        ..      BNE      0x800201c ; fft_rank_id_get + 100
        0x08001ff4:    2002        .       MOVS     r0,#2
        0x08001ff6:    4770        pG      BX       lr
        0x08001ff8:    2840        @(      CMP      r0,#0x40
        0x08001ffa:    d00d        ..      BEQ      0x8002018 ; fft_rank_id_get + 96
        0x08001ffc:    2880        .(      CMP      r0,#0x80
        0x08001ffe:    d10d        ..      BNE      0x800201c ; fft_rank_id_get + 100
        0x08002000:    2007        .       MOVS     r0,#7
        0x08002002:    4770        pG      BX       lr
        0x08002004:    2003        .       MOVS     r0,#3
        0x08002006:    4770        pG      BX       lr
        0x08002008:    2004        .       MOVS     r0,#4
        0x0800200a:    4770        pG      BX       lr
        0x0800200c:    2008        .       MOVS     r0,#8
        0x0800200e:    4770        pG      BX       lr
        0x08002010:    200a        .       MOVS     r0,#0xa
        0x08002012:    4770        pG      BX       lr
        0x08002014:    2001        .       MOVS     r0,#1
        0x08002016:    4770        pG      BX       lr
        0x08002018:    2006        .       MOVS     r0,#6
        0x0800201a:    4770        pG      BX       lr
        0x0800201c:    2000        .       MOVS     r0,#0
        0x0800201e:    43c0        .C      MVNS     r0,r0
        0x08002020:    4770        pG      BX       lr
        0x08002022:    0000        ..      MOVS     r0,r0
    fft_user_fft_cfg
        0x08002024:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08002026:    0884        ..      LSRS     r4,r0,#2
        0x08002028:    2508        .%      MOVS     r5,#8
        0x0800202a:    4025        %@      ANDS     r5,r5,r4
        0x0800202c:    070c        ..      LSLS     r4,r1,#28
        0x0800202e:    0a24        $.      LSRS     r4,r4,#8
        0x08002030:    0106        ..      LSLS     r6,r0,#4
        0x08002032:    b2f6        ..      UXTB     r6,r6
        0x08002034:    1934        4.      ADDS     r4,r6,r4
        0x08002036:    1965        e.      ADDS     r5,r4,r5
        0x08002038:    4c3b        ;L      LDR      r4,[pc,#236] ; [0x8002128] = 0x40010014
        0x0800203a:    6826        &h      LDR      r6,[r4,#0]
        0x0800203c:    4f10        .O      LDR      r7,[pc,#64] ; [0x8002080] = 0xff0fff07
        0x0800203e:    4037        7@      ANDS     r7,r7,r6
        0x08002040:    19ed        ..      ADDS     r5,r5,r7
        0x08002042:    6025        %`      STR      r5,[r4,#0]
        0x08002044:    0c09        ..      LSRS     r1,r1,#16
        0x08002046:    1e49        I.      SUBS     r1,r1,#1
        0x08002048:    4d0e        .M      LDR      r5,[pc,#56] ; [0x8002084] = 0x3ff
        0x0800204a:    400d        .@      ANDS     r5,r5,r1
        0x0800204c:    0511        ..      LSLS     r1,r2,#20
        0x0800204e:    4a0e        .J      LDR      r2,[pc,#56] ; [0x8002088] = 0x3ff00000
        0x08002050:    1889        ..      ADDS     r1,r1,r2
        0x08002052:    4011        .@      ANDS     r1,r1,r2
        0x08002054:    1949        I.      ADDS     r1,r1,r5
        0x08002056:    0980        ..      LSRS     r0,r0,#6
        0x08002058:    4a0c        .J      LDR      r2,[pc,#48] ; [0x800208c] = 0xffc00
        0x0800205a:    4010        .@      ANDS     r0,r0,r2
        0x0800205c:    1880        ..      ADDS     r0,r0,r2
        0x0800205e:    4010        .@      ANDS     r0,r0,r2
        0x08002060:    1808        ..      ADDS     r0,r1,r0
        0x08002062:    6060        ``      STR      r0,[r4,#4]
        0x08002064:    2003        .       MOVS     r0,#3
        0x08002066:    0781        ..      LSLS     r1,r0,#30
        0x08002068:    9a05        ..      LDR      r2,[sp,#0x14]
        0x0800206a:    0392        ..      LSLS     r2,r2,#14
        0x0800206c:    1851        Q.      ADDS     r1,r2,r1
        0x0800206e:    4a1f        .J      LDR      r2,[pc,#124] ; [0x80020ec] = 0xffff0000
        0x08002070:    400a        .@      ANDS     r2,r2,r1
        0x08002072:    0400        ..      LSLS     r0,r0,#16
        0x08002074:    1818        ..      ADDS     r0,r3,r0
        0x08002076:    0880        ..      LSRS     r0,r0,#2
        0x08002078:    b280        ..      UXTH     r0,r0
        0x0800207a:    1880        ..      ADDS     r0,r0,r2
        0x0800207c:    60a0        .`      STR      r0,[r4,#8]
        0x0800207e:    bdf0        ..      POP      {r4-r7,pc}
    $d.47
    __arm_cp.23_1
        0x08002080:    ff0fff07    ....    DCD    4279238407
    __arm_cp.23_2
        0x08002084:    000003ff    ....    DCD    1023
    __arm_cp.23_3
        0x08002088:    3ff00000    ...?    DCD    1072693248
    __arm_cp.23_4
        0x0800208c:    000ffc00    ....    DCD    1047552
    $t.44
    fft_user_fft_frm_cfg
        0x08002090:    b510        ..      PUSH     {r4,lr}
        0x08002092:    4a07        .J      LDR      r2,[pc,#28] ; [0x80020b0] = 0x40010018
        0x08002094:    6813        .h      LDR      r3,[r2,#0]
        0x08002096:    4c07        .L      LDR      r4,[pc,#28] ; [0x80020b4] = 0xc00003ff
        0x08002098:    401c        .@      ANDS     r4,r4,r3
        0x0800209a:    1e40        @.      SUBS     r0,r0,#1
        0x0800209c:    0580        ..      LSLS     r0,r0,#22
        0x0800209e:    0b00        ..      LSRS     r0,r0,#12
        0x080020a0:    1e49        I.      SUBS     r1,r1,#1
        0x080020a2:    0589        ..      LSLS     r1,r1,#22
        0x080020a4:    0889        ..      LSRS     r1,r1,#2
        0x080020a6:    1808        ..      ADDS     r0,r1,r0
        0x080020a8:    1900        ..      ADDS     r0,r0,r4
        0x080020aa:    6010        .`      STR      r0,[r2,#0]
        0x080020ac:    bd10        ..      POP      {r4,pc}
        0x080020ae:    46c0        .F      MOV      r8,r8
    $d.45
    __arm_cp.22_0
        0x080020b0:    40010018    ...@    DCD    1073807384
    __arm_cp.22_1
        0x080020b4:    c00003ff    ....    DCD    3221226495
    $t.42
    fft_user_fft_inbuf_set
        0x080020b8:    490d        .I      LDR      r1,[pc,#52] ; [0x80020f0] = 0x4001001c
        0x080020ba:    680a        .h      LDR      r2,[r1,#0]
        0x080020bc:    4b0b        .K      LDR      r3,[pc,#44] ; [0x80020ec] = 0xffff0000
        0x080020be:    4013        .@      ANDS     r3,r3,r2
        0x080020c0:    2203        ."      MOVS     r2,#3
        0x080020c2:    0412        ..      LSLS     r2,r2,#16
        0x080020c4:    1880        ..      ADDS     r0,r0,r2
        0x080020c6:    0880        ..      LSRS     r0,r0,#2
        0x080020c8:    b280        ..      UXTH     r0,r0
        0x080020ca:    1818        ..      ADDS     r0,r3,r0
        0x080020cc:    6008        .`      STR      r0,[r1,#0]
        0x080020ce:    4770        pG      BX       lr
    $d.43
    __arm_cp.21_1
        0x080020d0:    ffff0000    ....    DCD    4294901760
    $t.40
    fft_user_fft_outbuf_set
        0x080020d4:    2103        .!      MOVS     r1,#3
        0x080020d6:    0789        ..      LSLS     r1,r1,#30
        0x080020d8:    0380        ..      LSLS     r0,r0,#14
        0x080020da:    1840        @.      ADDS     r0,r0,r1
        0x080020dc:    4903        .I      LDR      r1,[pc,#12] ; [0x80020ec] = 0xffff0000
        0x080020de:    4001        .@      ANDS     r1,r1,r0
        0x080020e0:    4803        .H      LDR      r0,[pc,#12] ; [0x80020f0] = 0x4001001c
        0x080020e2:    6802        .h      LDR      r2,[r0,#0]
        0x080020e4:    b292        ..      UXTH     r2,r2
        0x080020e6:    1851        Q.      ADDS     r1,r2,r1
        0x080020e8:    6001        .`      STR      r1,[r0,#0]
        0x080020ea:    4770        pG      BX       lr
    $d.41
    __arm_cp.20_0
        0x080020ec:    ffff0000    ....    DCD    4294901760
    __arm_cp.20_1
        0x080020f0:    4001001c    ...@    DCD    1073807388
    $t.8
    fft_user_win_cfg
        0x080020f4:    0200        ..      LSLS     r0,r0,#8
        0x080020f6:    4904        .I      LDR      r1,[pc,#16] ; [0x8002108] = 0xffe00
        0x080020f8:    4001        .@      ANDS     r1,r1,r0
        0x080020fa:    480b        .H      LDR      r0,[pc,#44] ; [0x8002128] = 0x40010014
        0x080020fc:    6802        .h      LDR      r2,[r0,#0]
        0x080020fe:    4b03        .K      LDR      r3,[pc,#12] ; [0x800210c] = 0xfff001ff
        0x08002100:    4013        .@      ANDS     r3,r3,r2
        0x08002102:    1859        Y.      ADDS     r1,r3,r1
        0x08002104:    6001        .`      STR      r1,[r0,#0]
        0x08002106:    4770        pG      BX       lr
    $d.9
    __arm_cp.4_0
        0x08002108:    000ffe00    ....    DCD    1048064
    __arm_cp.4_2
        0x0800210c:    fff001ff    ....    DCD    4293919231
    $t.6
    fft_user_win_enable
        0x08002110:    1e41        A.      SUBS     r1,r0,#1
        0x08002112:    4188        .A      SBCS     r0,r0,r1
        0x08002114:    0200        ..      LSLS     r0,r0,#8
        0x08002116:    2101        .!      MOVS     r1,#1
        0x08002118:    0209        ..      LSLS     r1,r1,#8
        0x0800211a:    4a03        .J      LDR      r2,[pc,#12] ; [0x8002128] = 0x40010014
        0x0800211c:    6813        .h      LDR      r3,[r2,#0]
        0x0800211e:    438b        .C      BICS     r3,r3,r1
        0x08002120:    4303        .C      ORRS     r3,r3,r0
        0x08002122:    6013        .`      STR      r3,[r2,#0]
        0x08002124:    4770        pG      BX       lr
        0x08002126:    46c0        .F      MOV      r8,r8
    $d.7
    __arm_cp.3_0
        0x08002128:    40010014    ...@    DCD    1073807380
    $t.86
    fmcw_afc_freq_set
        0x0800212c:    b570        p.      PUSH     {r4-r6,lr}
        0x0800212e:    4605        .F      MOV      r5,r0
        0x08002130:    4e14        .N      LDR      r6,[pc,#80] ; [0x8002184] = 0x4010303d
        0x08002132:    7830        0x      LDRB     r0,[r6,#0]
        0x08002134:    247f        .$      MOVS     r4,#0x7f
        0x08002136:    4020         @      ANDS     r0,r0,r4
        0x08002138:    7030        0p      STRB     r0,[r6,#0]
        0x0800213a:    f7fffb8b    ....    BL       clock_xtal_type_get ; 0x8001854
        0x0800213e:    00c0        ..      LSLS     r0,r0,#3
        0x08002140:    a111        ..      ADR      r1,{pc}+0x48 ; 0x8002188
        0x08002142:    1808        ..      ADDS     r0,r1,r0
        0x08002144:    00a9        ..      LSLS     r1,r5,#2
        0x08002146:    5841        AX      LDR      r1,[r0,r1]
        0x08002148:    4813        .H      LDR      r0,[pc,#76] ; [0x8002198] = 0x40103061
        0x0800214a:    7041        Ap      STRB     r1,[r0,#1]
        0x0800214c:    0a0a        ..      LSRS     r2,r1,#8
        0x0800214e:    7082        .p      STRB     r2,[r0,#2]
        0x08002150:    03c9        ..      LSLS     r1,r1,#15
        0x08002152:    0fc9        ..      LSRS     r1,r1,#31
        0x08002154:    70c1        .p      STRB     r1,[r0,#3]
        0x08002156:    21aa        .!      MOVS     r1,#0xaa
        0x08002158:    7101        .q      STRB     r1,[r0,#4]
        0x0800215a:    2110        .!      MOVS     r1,#0x10
        0x0800215c:    7141        Aq      STRB     r1,[r0,#5]
        0x0800215e:    7801        .x      LDRB     r1,[r0,#0]
        0x08002160:    2201        ."      MOVS     r2,#1
        0x08002162:    430a        .C      ORRS     r2,r2,r1
        0x08002164:    7002        .p      STRB     r2,[r0,#0]
        0x08002166:    7981        .y      LDRB     r1,[r0,#6]
        0x08002168:    07c9        ..      LSLS     r1,r1,#31
        0x0800216a:    d0fc        ..      BEQ      0x8002166 ; fmcw_afc_freq_set + 58
        0x0800216c:    7801        .x      LDRB     r1,[r0,#0]
        0x0800216e:    22fe        ."      MOVS     r2,#0xfe
        0x08002170:    400a        .@      ANDS     r2,r2,r1
        0x08002172:    7002        .p      STRB     r2,[r0,#0]
        0x08002174:    79c0        .y      LDRB     r0,[r0,#7]
        0x08002176:    2180        .!      MOVS     r1,#0x80
        0x08002178:    4301        .C      ORRS     r1,r1,r0
        0x0800217a:    7031        1p      STRB     r1,[r6,#0]
        0x0800217c:    4004        .@      ANDS     r4,r4,r0
        0x0800217e:    4620         F      MOV      r0,r4
        0x08002180:    bd70        p.      POP      {r4-r6,pc}
        0x08002182:    46c0        .F      MOV      r8,r8
    $d.87
    __arm_cp.43_0
        0x08002184:    4010303d    =0.@    DCD    1074802749
    fmcw_afc_freq_set.cfg_Ntarget
        0x08002188:    00002562    b%..    DCD    9570
        0x0800218c:    000026e9    .&..    DCD    9961
        0x08002190:    00002e03    ....    DCD    11779
        0x08002194:    00002fe4    ./..    DCD    12260
    __arm_cp.43_2
        0x08002198:    40103061    a0.@    DCD    1074802785
    $t.0
    fputc
        0x0800219c:    b580        ..      PUSH     {r7,lr}
        0x0800219e:    b2c1        ..      UXTB     r1,r0
        0x080021a0:    2000        .       MOVS     r0,#0
        0x080021a2:    f001ffa3    ....    BL       uart_send_byte ; 0x80040ec
        0x080021a6:    bd80        ..      POP      {r7,pc}
    gpio_init
        0x080021a8:    b5f0        ..      PUSH     {r4-r7,lr}
        0x080021aa:    780b        .x      LDRB     r3,[r1,#0]
        0x080021ac:    2b03        .+      CMP      r3,#3
        0x080021ae:    d001        ..      BEQ      0x80021b4 ; gpio_init + 12
        0x080021b0:    224f        O"      MOVS     r2,#0x4f
        0x080021b2:    e000        ..      B        0x80021b6 ; gpio_init + 14
        0x080021b4:    220f        ."      MOVS     r2,#0xf
        0x080021b6:    43d2        .C      MVNS     r2,r2
        0x080021b8:    1e5c        \.      SUBS     r4,r3,#1
        0x080021ba:    1e65        e.      SUBS     r5,r4,#1
        0x080021bc:    41ac        .A      SBCS     r4,r4,r5
        0x080021be:    0064        d.      LSLS     r4,r4,#1
        0x080021c0:    1912        ..      ADDS     r2,r2,r4
        0x080021c2:    784c        Lx      LDRB     r4,[r1,#1]
        0x080021c4:    1e65        e.      SUBS     r5,r4,#1
        0x080021c6:    426e        nB      RSBS     r6,r5,#0
        0x080021c8:    416e        nA      ADCS     r6,r6,r5
        0x080021ca:    00b5        ..      LSLS     r5,r6,#2
        0x080021cc:    1952        R.      ADDS     r2,r2,r5
        0x080021ce:    1ea4        ..      SUBS     r4,r4,#2
        0x080021d0:    4265        eB      RSBS     r5,r4,#0
        0x080021d2:    4165        eA      ADCS     r5,r5,r4
        0x080021d4:    00ec        ..      LSLS     r4,r5,#3
        0x080021d6:    1912        ..      ADDS     r2,r2,r4
        0x080021d8:    2809        .(      CMP      r0,#9
        0x080021da:    d807        ..      BHI      0x80021ec ; gpio_init + 68
        0x080021dc:    2501        .%      MOVS     r5,#1
        0x080021de:    4085        .@      LSLS     r5,r5,r0
        0x080021e0:    4c20         L      LDR      r4,[pc,#128] ; [0x8002264] = 0x40105030
        0x080021e2:    2b02        .+      CMP      r3,#2
        0x080021e4:    d10f        ..      BNE      0x8002206 ; gpio_init + 94
        0x080021e6:    6866        fh      LDR      r6,[r4,#4]
        0x080021e8:    43ae        .C      BICS     r6,r6,r5
        0x080021ea:    e00e        ..      B        0x800220a ; gpio_init + 98
        0x080021ec:    2810        .(      CMP      r0,#0x10
        0x080021ee:    d81b        ..      BHI      0x8002228 ; gpio_init + 128
        0x080021f0:    4604        .F      MOV      r4,r0
        0x080021f2:    3c0a        .<      SUBS     r4,r4,#0xa
        0x080021f4:    b2e4        ..      UXTB     r4,r4
        0x080021f6:    2601        .&      MOVS     r6,#1
        0x080021f8:    40a6        .@      LSLS     r6,r6,r4
        0x080021fa:    4c19        .L      LDR      r4,[pc,#100] ; [0x8002260] = 0x40103844
        0x080021fc:    79a5        .y      LDRB     r5,[r4,#6]
        0x080021fe:    2b02        .+      CMP      r3,#2
        0x08002200:    d014        ..      BEQ      0x800222c ; gpio_init + 132
        0x08002202:    4335        5C      ORRS     r5,r5,r6
        0x08002204:    e013        ..      B        0x800222e ; gpio_init + 134
        0x08002206:    6866        fh      LDR      r6,[r4,#4]
        0x08002208:    432e        .C      ORRS     r6,r6,r5
        0x0800220a:    6066        f`      STR      r6,[r4,#4]
        0x0800220c:    0785        ..      LSLS     r5,r0,#30
        0x0800220e:    0eed        ..      LSRS     r5,r5,#27
        0x08002210:    26ff        .&      MOVS     r6,#0xff
        0x08002212:    40ae        .@      LSLS     r6,r6,r5
        0x08002214:    27fc        .'      MOVS     r7,#0xfc
        0x08002216:    4007        .@      ANDS     r7,r7,r0
        0x08002218:    19e4        ..      ADDS     r4,r4,r7
        0x0800221a:    68e7        .h      LDR      r7,[r4,#0xc]
        0x0800221c:    43b7        .C      BICS     r7,r7,r6
        0x0800221e:    b2d2        ..      UXTB     r2,r2
        0x08002220:    40aa        .@      LSLS     r2,r2,r5
        0x08002222:    433a        :C      ORRS     r2,r2,r7
        0x08002224:    60e2        .`      STR      r2,[r4,#0xc]
        0x08002226:    e006        ..      B        0x8002236 ; gpio_init + 142
        0x08002228:    2201        ."      MOVS     r2,#1
        0x0800222a:    e017        ..      B        0x800225c ; gpio_init + 180
        0x0800222c:    43b5        .C      BICS     r5,r5,r6
        0x0800222e:    71a5        .q      STRB     r5,[r4,#6]
        0x08002230:    5d03        .]      LDRB     r3,[r0,r4]
        0x08002232:    5502        .U      STRB     r2,[r0,r4]
        0x08002234:    780b        .x      LDRB     r3,[r1,#0]
        0x08002236:    2200        ."      MOVS     r2,#0
        0x08002238:    280c        .(      CMP      r0,#0xc
        0x0800223a:    d00f        ..      BEQ      0x800225c ; gpio_init + 180
        0x0800223c:    2b02        .+      CMP      r3,#2
        0x0800223e:    d10d        ..      BNE      0x800225c ; gpio_init + 180
        0x08002240:    280c        .(      CMP      r0,#0xc
        0x08002242:    d900        ..      BLS      0x8002246 ; gpio_init + 158
        0x08002244:    1e40        @.      SUBS     r0,r0,#1
        0x08002246:    0640        @.      LSLS     r0,r0,#25
        0x08002248:    0e00        ..      LSRS     r0,r0,#24
        0x0800224a:    7889        .x      LDRB     r1,[r1,#2]
        0x0800224c:    4081        .@      LSLS     r1,r1,r0
        0x0800224e:    2303        .#      MOVS     r3,#3
        0x08002250:    4083        .@      LSLS     r3,r3,r0
        0x08002252:    4804        .H      LDR      r0,[pc,#16] ; [0x8002264] = 0x40105030
        0x08002254:    6804        .h      LDR      r4,[r0,#0]
        0x08002256:    439c        .C      BICS     r4,r4,r3
        0x08002258:    430c        .C      ORRS     r4,r4,r1
        0x0800225a:    6004        .`      STR      r4,[r0,#0]
        0x0800225c:    4610        .F      MOV      r0,r2
        0x0800225e:    bdf0        ..      POP      {r4-r7,pc}
    $d.23
    __arm_cp.12_0
        0x08002260:    40103844    D8.@    DCD    1074804804
    __arm_cp.12_1
        0x08002264:    40105030    0P.@    DCD    1074810928
    $t.28
    gpio_irq_hdl
        0x08002268:    b580        ..      PUSH     {r7,lr}
        0x0800226a:    0080        ..      LSLS     r0,r0,#2
        0x0800226c:    490c        .I      LDR      r1,[pc,#48] ; [0x80022a0] = 0x200017e0
        0x0800226e:    5808        .X      LDR      r0,[r1,r0]
        0x08002270:    2800        .(      CMP      r0,#0
        0x08002272:    d000        ..      BEQ      0x8002276 ; gpio_irq_hdl + 14
        0x08002274:    4780        .G      BLX      r0
        0x08002276:    bd80        ..      POP      {r7,pc}
    gpio_isr
        0x08002278:    b570        p.      PUSH     {r4-r6,lr}
        0x0800227a:    4808        .H      LDR      r0,[pc,#32] ; [0x800229c] = 0x40104038
        0x0800227c:    6805        .h      LDR      r5,[r0,#0]
        0x0800227e:    2400        .$      MOVS     r4,#0
        0x08002280:    4e07        .N      LDR      r6,[pc,#28] ; [0x80022a0] = 0x200017e0
        0x08002282:    07e8        ..      LSLS     r0,r5,#31
        0x08002284:    d003        ..      BEQ      0x800228e ; gpio_isr + 22
        0x08002286:    5930        0Y      LDR      r0,[r6,r4]
        0x08002288:    2800        .(      CMP      r0,#0
        0x0800228a:    d000        ..      BEQ      0x800228e ; gpio_isr + 22
        0x0800228c:    4780        .G      BLX      r0
        0x0800228e:    1d24        $.      ADDS     r4,r4,#4
        0x08002290:    0428        (.      LSLS     r0,r5,#16
        0x08002292:    0c45        E.      LSRS     r5,r0,#17
        0x08002294:    2c40        @,      CMP      r4,#0x40
        0x08002296:    d1f4        ..      BNE      0x8002282 ; gpio_isr + 10
        0x08002298:    bd70        p.      POP      {r4-r6,pc}
        0x0800229a:    46c0        .F      MOV      r8,r8
    $d.31
    __arm_cp.15_0
        0x0800229c:    40104038    8@.@    DCD    1074806840
    __arm_cp.15_1
        0x080022a0:    200017e0    ...     DCD    536877024
    $t.0
    hal_clk_init
        0x080022a4:    b510        ..      PUSH     {r4,lr}
        0x080022a6:    4604        .F      MOV      r4,r0
        0x080022a8:    f7fffac2    ....    BL       clock_init ; 0x8001830
        0x080022ac:    f7fffad2    ....    BL       clock_xtal_type_get ; 0x8001854
        0x080022b0:    1e41        A.      SUBS     r1,r0,#1
        0x080022b2:    4188        .A      SBCS     r0,r0,r1
        0x080022b4:    4903        .I      LDR      r1,[pc,#12] ; [0x80022c4] = 0x200017d4
        0x080022b6:    7008        .p      STRB     r0,[r1,#0]
        0x080022b8:    f000fcfc    ....    BL       pll_ana_clk_config ; 0x8002cb4
        0x080022bc:    4620         F      MOV      r0,r4
        0x080022be:    f000fb4f    ..O.    BL       hal_setup_clk ; 0x8002960
        0x080022c2:    bd10        ..      POP      {r4,pc}
    $d.1
    __arm_cp.0_0
        0x080022c4:    200017d4    ...     DCD    536877012
    $t.8
    hal_dualtimer_delay_us
        0x080022c8:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x080022ca:    b082        ..      SUB      sp,sp,#8
        0x080022cc:    4605        .F      MOV      r5,r0
        0x080022ce:    f7fff97b    ..{.    BL       clk_mcu_get ; 0x80015c8
        0x080022d2:    490a        .I      LDR      r1,[pc,#40] ; [0x80022fc] = 0xf4240
        0x080022d4:    f7fef940    ..@.    BL       __aeabi_uidiv ; 0x8000558
        0x080022d8:    4604        .F      MOV      r4,r0
        0x080022da:    436c        lC      MULS     r4,r5,r4
        0x080022dc:    d00b        ..      BEQ      0x80022f6 ; hal_dualtimer_delay_us + 46
        0x080022de:    2001        .       MOVS     r0,#1
        0x080022e0:    f7fffc38    ..8.    BL       dualtimer_get_value ; 0x8001b54
        0x080022e4:    4605        .F      MOV      r5,r0
        0x080022e6:    2001        .       MOVS     r0,#1
        0x080022e8:    f7fffc34    ..4.    BL       dualtimer_get_value ; 0x8001b54
        0x080022ec:    9001        ..      STR      r0,[sp,#4]
        0x080022ee:    9801        ..      LDR      r0,[sp,#4]
        0x080022f0:    1a28        (.      SUBS     r0,r5,r0
        0x080022f2:    42a0        .B      CMP      r0,r4
        0x080022f4:    d3f7        ..      BCC      0x80022e6 ; hal_dualtimer_delay_us + 30
        0x080022f6:    b002        ..      ADD      sp,sp,#8
        0x080022f8:    bdb0        ..      POP      {r4,r5,r7,pc}
        0x080022fa:    46c0        .F      MOV      r8,r8
    $d.9
    __arm_cp.5_0
        0x080022fc:    000f4240    @B..    DCD    1000000
    $t.0
    hal_dualtimer_init
        0x08002300:    b570        p.      PUSH     {r4-r6,lr}
        0x08002302:    b082        ..      SUB      sp,sp,#8
        0x08002304:    f7fffc44    ..D.    BL       dualtimer_init ; 0x8001b90
        0x08002308:    466d        mF      MOV      r5,sp
        0x0800230a:    4628        (F      MOV      r0,r5
        0x0800230c:    f7fffc1a    ....    BL       dualtimer_get_default_config ; 0x8001b44
        0x08002310:    2401        .$      MOVS     r4,#1
        0x08002312:    702c        ,p      STRB     r4,[r5,#0]
        0x08002314:    806c        l.      STRH     r4,[r5,#2]
        0x08002316:    2600        .&      MOVS     r6,#0
        0x08002318:    4628        (F      MOV      r0,r5
        0x0800231a:    4631        1F      MOV      r1,r6
        0x0800231c:    f7fffc3c    ..<.    BL       dualtimer_set_config ; 0x8001b98
        0x08002320:    4628        (F      MOV      r0,r5
        0x08002322:    f7fffc0f    ....    BL       dualtimer_get_default_config ; 0x8001b44
        0x08002326:    70ee        .p      STRB     r6,[r5,#3]
        0x08002328:    702c        ,p      STRB     r4,[r5,#0]
        0x0800232a:    4628        (F      MOV      r0,r5
        0x0800232c:    4621        !F      MOV      r1,r4
        0x0800232e:    f7fffc33    ..3.    BL       dualtimer_set_config ; 0x8001b98
        0x08002332:    4630        0F      MOV      r0,r6
        0x08002334:    f7fffc4c    ..L.    BL       dualtimer_start ; 0x8001bd0
        0x08002338:    4620         F      MOV      r0,r4
        0x0800233a:    f7fffc49    ..I.    BL       dualtimer_start ; 0x8001bd0
        0x0800233e:    4803        .H      LDR      r0,[pc,#12] ; [0x800234c] = 0xe000e280
        0x08002340:    2110        .!      MOVS     r1,#0x10
        0x08002342:    6001        .`      STR      r1,[r0,#0]
        0x08002344:    4802        .H      LDR      r0,[pc,#8] ; [0x8002350] = 0xe000e100
        0x08002346:    6001        .`      STR      r1,[r0,#0]
        0x08002348:    b002        ..      ADD      sp,sp,#8
        0x0800234a:    bd70        p.      POP      {r4-r6,pc}
    $d.1
    __arm_cp.0_0
        0x0800234c:    e000e280    ....    DCD    3758154368
    __arm_cp.0_1
        0x08002350:    e000e100    ....    DCD    3758153984
    $t.0
    hal_fft_init
        0x08002354:    b580        ..      PUSH     {r7,lr}
        0x08002356:    f7fffda1    ....    BL       fft_dev_init ; 0x8001e9c
        0x0800235a:    4802        .H      LDR      r0,[pc,#8] ; [0x8002364] = 0x8002b15
        0x0800235c:    f7fffdda    ....    BL       fft_irq_callback_set ; 0x8001f14
        0x08002360:    bd80        ..      POP      {r7,pc}
        0x08002362:    46c0        .F      MOV      r8,r8
    $d.1
    __arm_cp.0_0
        0x08002364:    08002b15    .+..    DCD    134228757
    $t.9
    hal_fft_set_config
        0x08002368:    b5f0        ..      PUSH     {r4-r7,lr}
        0x0800236a:    b08b        ..      SUB      sp,sp,#0x2c
        0x0800236c:    2807        .(      CMP      r0,#7
        0x0800236e:    d900        ..      BLS      0x8002372 ; hal_fft_set_config + 10
        0x08002370:    e198        ..      B        0x80026a4 ; hal_fft_set_config + 828
        0x08002372:    460c        .F      MOV      r4,r1
        0x08002374:    0080        ..      LSLS     r0,r0,#2
        0x08002376:    a101        ..      ADR      r1,{pc}+6 ; 0x800237c
        0x08002378:    5808        .X      LDR      r0,[r1,r0]
        0x0800237a:    4687        .F      MOV      pc,r0
    $d.10
        0x0800237c:    0800239d    .#..    DCD    134226845
        0x08002380:    080023a9    .#..    DCD    134226857
        0x08002384:    080023c7    .#..    DCD    134226887
        0x08002388:    0800241f    .$..    DCD    134226975
        0x0800238c:    0800243d    =$..    DCD    134227005
        0x08002390:    08002449    I$..    DCD    134227017
        0x08002394:    080024e5    .$..    DCD    134227173
        0x08002398:    080024cf    .$..    DCD    134227151
    $t.11
        0x0800239c:    8826        &.      LDRH     r6,[r4,#0]
        0x0800239e:    07f0        ..      LSLS     r0,r6,#31
        0x080023a0:    d000        ..      BEQ      0x80023a4 ; hal_fft_set_config + 60
        0x080023a2:    e0c3        ..      B        0x800252c ; hal_fft_set_config + 452
        0x080023a4:    2000        .       MOVS     r0,#0
        0x080023a6:    e0e1        ..      B        0x800256c ; hal_fft_set_config + 516
        0x080023a8:    7820         x      LDRB     r0,[r4,#0]
        0x080023aa:    1e41        A.      SUBS     r1,r0,#1
        0x080023ac:    4188        .A      SBCS     r0,r0,r1
        0x080023ae:    7861        ax      LDRB     r1,[r4,#1]
        0x080023b0:    f7fffeae    ....    BL       fft_user_win_enable ; 0x8002110
        0x080023b4:    7820         x      LDRB     r0,[r4,#0]
        0x080023b6:    2800        .(      CMP      r0,#0
        0x080023b8:    d100        ..      BNE      0x80023bc ; hal_fft_set_config + 84
        0x080023ba:    e173        s.      B        0x80026a4 ; hal_fft_set_config + 828
        0x080023bc:    7861        ax      LDRB     r1,[r4,#1]
        0x080023be:    6860        `h      LDR      r0,[r4,#4]
        0x080023c0:    f7fffe98    ....    BL       fft_user_win_cfg ; 0x80020f4
        0x080023c4:    e16e        n.      B        0x80026a4 ; hal_fft_set_config + 828
        0x080023c6:    8860        `.      LDRH     r0,[r4,#2]
        0x080023c8:    f7fffdf6    ....    BL       fft_rank_id_get ; 0x8001fb8
        0x080023cc:    9007        ..      STR      r0,[sp,#0x1c]
        0x080023ce:    88a0        ..      LDRH     r0,[r4,#4]
        0x080023d0:    900a        ..      STR      r0,[sp,#0x28]
        0x080023d2:    8827        '.      LDRH     r7,[r4,#0]
        0x080023d4:    6960        `i      LDR      r0,[r4,#0x14]
        0x080023d6:    49b4        .I      LDR      r1,[pc,#720] ; [0x80026a8] = 0x20001708
        0x080023d8:    6688        .f      STR      r0,[r1,#0x68]
        0x080023da:    2501        .%      MOVS     r5,#1
        0x080023dc:    4638        8F      MOV      r0,r7
        0x080023de:    4028        (@      ANDS     r0,r0,r5
        0x080023e0:    68e1        .h      LDR      r1,[r4,#0xc]
        0x080023e2:    9109        ..      STR      r1,[sp,#0x24]
        0x080023e4:    8921        !.      LDRH     r1,[r4,#8]
        0x080023e6:    9108        ..      STR      r1,[sp,#0x20]
        0x080023e8:    88e6        ..      LDRH     r6,[r4,#6]
        0x080023ea:    6924        $i      LDR      r4,[r4,#0x10]
        0x080023ec:    f7fffd88    ....    BL       fft_input_data_type_set ; 0x8001f00
        0x080023f0:    9400        ..      STR      r4,[sp,#0]
        0x080023f2:    201f        .       MOVS     r0,#0x1f
        0x080023f4:    9907        ..      LDR      r1,[sp,#0x1c]
        0x080023f6:    4008        .@      ANDS     r0,r0,r1
        0x080023f8:    0139        9.      LSLS     r1,r7,#4
        0x080023fa:    2220         "      MOVS     r2,#0x20
        0x080023fc:    400a        .@      ANDS     r2,r2,r1
        0x080023fe:    1810        ..      ADDS     r0,r2,r0
        0x08002400:    990a        ..      LDR      r1,[sp,#0x28]
        0x08002402:    0409        ..      LSLS     r1,r1,#16
        0x08002404:    1840        @.      ADDS     r0,r0,r1
        0x08002406:    08b9        ..      LSRS     r1,r7,#2
        0x08002408:    0432        2.      LSLS     r2,r6,#16
        0x0800240a:    1851        Q.      ADDS     r1,r2,r1
        0x0800240c:    9a08        ..      LDR      r2,[sp,#0x20]
        0x0800240e:    9b09        ..      LDR      r3,[sp,#0x24]
        0x08002410:    f7fffe08    ....    BL       fft_user_fft_cfg ; 0x8002024
        0x08002414:    2103        .!      MOVS     r1,#3
        0x08002416:    4628        (F      MOV      r0,r5
        0x08002418:    f7fffd80    ....    BL       fft_irq_enable ; 0x8001f1c
        0x0800241c:    e142        B.      B        0x80026a4 ; hal_fft_set_config + 828
        0x0800241e:    7820         x      LDRB     r0,[r4,#0]
        0x08002420:    1e41        A.      SUBS     r1,r0,#1
        0x08002422:    4188        .A      SBCS     r0,r0,r1
        0x08002424:    7861        ax      LDRB     r1,[r4,#1]
        0x08002426:    f7fffd17    ....    BL       fft_adc_win_enable ; 0x8001e58
        0x0800242a:    7820         x      LDRB     r0,[r4,#0]
        0x0800242c:    2800        .(      CMP      r0,#0
        0x0800242e:    d100        ..      BNE      0x8002432 ; hal_fft_set_config + 202
        0x08002430:    e138        8.      B        0x80026a4 ; hal_fft_set_config + 828
        0x08002432:    7861        ax      LDRB     r1,[r4,#1]
        0x08002434:    6860        `h      LDR      r0,[r4,#4]
        0x08002436:    f7fffcf9    ....    BL       fft_adc_win_cfg ; 0x8001e2c
        0x0800243a:    e133        3.      B        0x80026a4 ; hal_fft_set_config + 828
        0x0800243c:    8827        '.      LDRH     r7,[r4,#0]
        0x0800243e:    07f8        ..      LSLS     r0,r7,#31
        0x08002440:    d000        ..      BEQ      0x8002444 ; hal_fft_set_config + 220
        0x08002442:    e09c        ..      B        0x800257e ; hal_fft_set_config + 534
        0x08002444:    2000        .       MOVS     r0,#0
        0x08002446:    e111        ..      B        0x800266c ; hal_fft_set_config + 772
        0x08002448:    7825        %x      LDRB     r5,[r4,#0]
        0x0800244a:    07e8        ..      LSLS     r0,r5,#31
        0x0800244c:    d100        ..      BNE      0x8002450 ; hal_fft_set_config + 232
        0x0800244e:    e124        $.      B        0x800269a ; hal_fft_set_config + 818
        0x08002450:    7860        `x      LDRB     r0,[r4,#1]
        0x08002452:    78a1        .x      LDRB     r1,[r4,#2]
        0x08002454:    0209        ..      LSLS     r1,r1,#8
        0x08002456:    1808        ..      ADDS     r0,r1,r0
        0x08002458:    78e1        .x      LDRB     r1,[r4,#3]
        0x0800245a:    7922        "y      LDRB     r2,[r4,#4]
        0x0800245c:    0212        ..      LSLS     r2,r2,#8
        0x0800245e:    1851        Q.      ADDS     r1,r2,r1
        0x08002460:    0409        ..      LSLS     r1,r1,#16
        0x08002462:    180f        ..      ADDS     r7,r1,r0
        0x08002464:    0e38        8.      LSRS     r0,r7,#24
        0x08002466:    7961        ay      LDRB     r1,[r4,#5]
        0x08002468:    79a2        .y      LDRB     r2,[r4,#6]
        0x0800246a:    0212        ..      LSLS     r2,r2,#8
        0x0800246c:    1851        Q.      ADDS     r1,r2,r1
        0x0800246e:    79e2        .y      LDRB     r2,[r4,#7]
        0x08002470:    0412        ..      LSLS     r2,r2,#16
        0x08002472:    188e        ..      ADDS     r6,r1,r2
        0x08002474:    0231        1.      LSLS     r1,r6,#8
        0x08002476:    1840        @.      ADDS     r0,r0,r1
        0x08002478:    b280        ..      UXTH     r0,r0
        0x0800247a:    f7fffd9d    ....    BL       fft_rank_id_get ; 0x8001fb8
        0x0800247e:    900a        ..      STR      r0,[sp,#0x28]
        0x08002480:    0a30        0.      LSRS     r0,r6,#8
        0x08002482:    f7fffd99    ....    BL       fft_rank_id_get ; 0x8001fb8
        0x08002486:    9009        ..      STR      r0,[sp,#0x24]
        0x08002488:    4b87        .K      LDR      r3,[pc,#540] ; [0x80026a8] = 0x20001708
        0x0800248a:    4988        .I      LDR      r1,[pc,#544] ; [0x80026ac] = 0x8001ed5
        0x0800248c:    6519        .e      STR      r1,[r3,#0x50]
        0x0800248e:    6926        &i      LDR      r6,[r4,#0x10]
        0x08002490:    641e        .d      STR      r6,[r3,#0x40]
        0x08002492:    639e        .c      STR      r6,[r3,#0x38]
        0x08002494:    89a1        ..      LDRH     r1,[r4,#0xc]
        0x08002496:    8960        `.      LDRH     r0,[r4,#0xa]
        0x08002498:    9107        ..      STR      r1,[sp,#0x1c]
        0x0800249a:    9008        ..      STR      r0,[sp,#0x20]
        0x0800249c:    4341        AC      MULS     r1,r0,r1
        0x0800249e:    008a        ..      LSLS     r2,r1,#2
        0x080024a0:    0729        ).      LSLS     r1,r5,#28
        0x080024a2:    0fc9        ..      LSRS     r1,r1,#31
        0x080024a4:    4351        QC      MULS     r1,r2,r1
        0x080024a6:    1889        ..      ADDS     r1,r1,r2
        0x080024a8:    6459        Yd      STR      r1,[r3,#0x44]
        0x080024aa:    08fb        ..      LSRS     r3,r7,#3
        0x080024ac:    207f        .       MOVS     r0,#0x7f
        0x080024ae:    0240        @.      LSLS     r0,r0,#9
        0x080024b0:    4018        .@      ANDS     r0,r0,r3
        0x080024b2:    9006        ..      STR      r0,[sp,#0x18]
        0x080024b4:    0678        x.      LSLS     r0,r7,#25
        0x080024b6:    0dc0        ..      LSRS     r0,r0,#23
        0x080024b8:    9005        ..      STR      r0,[sp,#0x14]
        0x080024ba:    1990        ..      ADDS     r0,r2,r6
        0x080024bc:    9003        ..      STR      r0,[sp,#0xc]
        0x080024be:    08af        ..      LSRS     r7,r5,#2
        0x080024c0:    8920         .      LDRH     r0,[r4,#8]
        0x080024c2:    9004        ..      STR      r0,[sp,#0x10]
        0x080024c4:    2d20         -      CMP      r5,#0x20
        0x080024c6:    d300        ..      BCC      0x80024ca ; hal_fft_set_config + 354
        0x080024c8:    e081        ..      B        0x80025ce ; hal_fft_set_config + 614
        0x080024ca:    4a77        wJ      LDR      r2,[pc,#476] ; [0x80026a8] = 0x20001708
        0x080024cc:    e083        ..      B        0x80025d6 ; hal_fft_set_config + 622
        0x080024ce:    6860        `h      LDR      r0,[r4,#4]
        0x080024d0:    f7fffe00    ....    BL       fft_user_fft_outbuf_set ; 0x80020d4
        0x080024d4:    6820         h      LDR      r0,[r4,#0]
        0x080024d6:    f7fffdef    ....    BL       fft_user_fft_inbuf_set ; 0x80020b8
        0x080024da:    8961        a.      LDRH     r1,[r4,#0xa]
        0x080024dc:    8920         .      LDRH     r0,[r4,#8]
        0x080024de:    f7fffdd7    ....    BL       fft_user_fft_frm_cfg ; 0x8002090
        0x080024e2:    e0df        ..      B        0x80026a4 ; hal_fft_set_config + 828
        0x080024e4:    78a2        .x      LDRB     r2,[r4,#2]
        0x080024e6:    7865        ex      LDRB     r5,[r4,#1]
        0x080024e8:    7820         x      LDRB     r0,[r4,#0]
        0x080024ea:    0846        F.      LSRS     r6,r0,#1
        0x080024ec:    4628        (F      MOV      r0,r5
        0x080024ee:    4631        1F      MOV      r1,r6
        0x080024f0:    f7fff816    ....    BL       cfar_thr_hw_adapt ; 0x8001520
        0x080024f4:    70a0        .p      STRB     r0,[r4,#2]
        0x080024f6:    78e2        .x      LDRB     r2,[r4,#3]
        0x080024f8:    4628        (F      MOV      r0,r5
        0x080024fa:    4631        1F      MOV      r1,r6
        0x080024fc:    f7fff810    ....    BL       cfar_thr_hw_adapt ; 0x8001520
        0x08002500:    70e0        .p      STRB     r0,[r4,#3]
        0x08002502:    79e2        .y      LDRB     r2,[r4,#7]
        0x08002504:    7961        ay      LDRB     r1,[r4,#5]
        0x08002506:    79a0        .y      LDRB     r0,[r4,#6]
        0x08002508:    f7fff80a    ....    BL       cfar_thr_hw_adapt ; 0x8001520
        0x0800250c:    71e0        .q      STRB     r0,[r4,#7]
        0x0800250e:    6860        `h      LDR      r0,[r4,#4]
        0x08002510:    f7fff840    ..@.    BL       cfar_vel_dim_cfg ; 0x8001594
        0x08002514:    6820         h      LDR      r0,[r4,#0]
        0x08002516:    f7feffe5    ....    BL       cfar_range_dim_cfg ; 0x80014e4
        0x0800251a:    68a0        .h      LDR      r0,[r4,#8]
        0x0800251c:    f7feff98    ....    BL       cfar_abs_threshold_cfg ; 0x8001450
        0x08002520:    4622        "F      MOV      r2,r4
        0x08002522:    320c        .2      ADDS     r2,r2,#0xc
        0x08002524:    ca07        ..      LDM      r2,{r0-r2}
        0x08002526:    f7feff99    ....    BL       cfar_det_bmap_addr_cfg ; 0x800145c
        0x0800252a:    e0bb        ..      B        0x80026a4 ; hal_fft_set_config + 828
        0x0800252c:    8865        e.      LDRH     r5,[r4,#2]
        0x0800252e:    4b5e        ^K      LDR      r3,[pc,#376] ; [0x80026a8] = 0x20001708
        0x08002530:    495e        ^I      LDR      r1,[pc,#376] ; [0x80026ac] = 0x8001ed5
        0x08002532:    6199        .a      STR      r1,[r3,#0x18]
        0x08002534:    6862        bh      LDR      r2,[r4,#4]
        0x08002536:    609a        .`      STR      r2,[r3,#8]
        0x08002538:    601a        .`      STR      r2,[r3,#0]
        0x0800253a:    08f1        ..      LSRS     r1,r6,#3
        0x0800253c:    950a        ..      STR      r5,[sp,#0x28]
        0x0800253e:    434d        MC      MULS     r5,r1,r5
        0x08002540:    006f        o.      LSLS     r7,r5,#1
        0x08002542:    07b5        ..      LSLS     r5,r6,#30
        0x08002544:    0fe8        ..      LSRS     r0,r5,#31
        0x08002546:    4605        .F      MOV      r5,r0
        0x08002548:    437d        }C      MULS     r5,r7,r5
        0x0800254a:    19ef        ..      ADDS     r7,r5,r7
        0x0800254c:    60df        .`      STR      r7,[r3,#0xc]
        0x0800254e:    0775        u.      LSLS     r5,r6,#29
        0x08002550:    d502        ..      BPL      0x8002558 ; hal_fft_set_config + 496
        0x08002552:    68a5        .h      LDR      r5,[r4,#8]
        0x08002554:    611d        .a      STR      r5,[r3,#0x10]
        0x08002556:    007f        ..      LSLS     r7,r7,#1
        0x08002558:    18bd        ..      ADDS     r5,r7,r2
        0x0800255a:    605d        ]`      STR      r5,[r3,#4]
        0x0800255c:    68e5        .h      LDR      r5,[r4,#0xc]
        0x0800255e:    615d        ]a      STR      r5,[r3,#0x14]
        0x08002560:    9b0a        ..      LDR      r3,[sp,#0x28]
        0x08002562:    041b        ..      LSLS     r3,r3,#16
        0x08002564:    1818        ..      ADDS     r0,r3,r0
        0x08002566:    f7fffc1f    ....    BL       fft_adc_rdat_cfg ; 0x8001da8
        0x0800256a:    2001        .       MOVS     r0,#1
        0x0800256c:    2100        .!      MOVS     r1,#0
        0x0800256e:    f7fffcd5    ....    BL       fft_irq_enable ; 0x8001f1c
        0x08002572:    8821        !.      LDRH     r1,[r4,#0]
        0x08002574:    2001        .       MOVS     r0,#1
        0x08002576:    4008        .@      ANDS     r0,r0,r1
        0x08002578:    f7fffc40    ..@.    BL       fft_adc_rdat_enable ; 0x8001dfc
        0x0800257c:    e092        ..      B        0x80026a4 ; hal_fft_set_config + 828
        0x0800257e:    0938        8.      LSRS     r0,r7,#4
        0x08002580:    f7fffd1a    ....    BL       fft_rank_id_get ; 0x8001fb8
        0x08002584:    9008        ..      STR      r0,[sp,#0x20]
        0x08002586:    8865        e.      LDRH     r5,[r4,#2]
        0x08002588:    88a1        ..      LDRH     r1,[r4,#4]
        0x0800258a:    88e0        ..      LDRH     r0,[r4,#6]
        0x0800258c:    4a46        FJ      LDR      r2,[pc,#280] ; [0x80026a8] = 0x20001708
        0x0800258e:    4b47        GK      LDR      r3,[pc,#284] ; [0x80026ac] = 0x8001ed5
        0x08002590:    6353        Sc      STR      r3,[r2,#0x34]
        0x08002592:    68a6        .h      LDR      r6,[r4,#8]
        0x08002594:    61d6        .a      STR      r6,[r2,#0x1c]
        0x08002596:    900a        ..      STR      r0,[sp,#0x28]
        0x08002598:    4603        .F      MOV      r3,r0
        0x0800259a:    9109        ..      STR      r1,[sp,#0x24]
        0x0800259c:    434b        KC      MULS     r3,r1,r3
        0x0800259e:    0099        ..      LSLS     r1,r3,#2
        0x080025a0:    077b        {.      LSLS     r3,r7,#29
        0x080025a2:    0fd8        ..      LSRS     r0,r3,#31
        0x080025a4:    4603        .F      MOV      r3,r0
        0x080025a6:    434b        KC      MULS     r3,r1,r3
        0x080025a8:    185b        [.      ADDS     r3,r3,r1
        0x080025aa:    6256        Vb      STR      r6,[r2,#0x24]
        0x080025ac:    6293        .b      STR      r3,[r2,#0x28]
        0x080025ae:    220f        ."      MOVS     r2,#0xf
        0x080025b0:    402a        *@      ANDS     r2,r2,r5
        0x080025b2:    9205        ..      STR      r2,[sp,#0x14]
        0x080025b4:    9a08        ..      LDR      r2,[sp,#0x20]
        0x080025b6:    0712        ..      LSLS     r2,r2,#28
        0x080025b8:    0ed2        ..      LSRS     r2,r2,#27
        0x080025ba:    1810        ..      ADDS     r0,r2,r0
        0x080025bc:    9008        ..      STR      r0,[sp,#0x20]
        0x080025be:    1988        ..      ADDS     r0,r1,r6
        0x080025c0:    9006        ..      STR      r0,[sp,#0x18]
        0x080025c2:    0928        (.      LSRS     r0,r5,#4
        0x080025c4:    9007        ..      STR      r0,[sp,#0x1c]
        0x080025c6:    0738        8.      LSLS     r0,r7,#28
        0x080025c8:    d434        4.      BMI      0x8002634 ; hal_fft_set_config + 716
        0x080025ca:    4937        7I      LDR      r1,[pc,#220] ; [0x80026a8] = 0x20001708
        0x080025cc:    e036        6.      B        0x800263c ; hal_fft_set_config + 724
        0x080025ce:    6960        `i      LDR      r0,[r4,#0x14]
        0x080025d0:    4a35        5J      LDR      r2,[pc,#212] ; [0x80026a8] = 0x20001708
        0x080025d2:    6490        .d      STR      r0,[r2,#0x48]
        0x080025d4:    0049        I.      LSLS     r1,r1,#1
        0x080025d6:    1988        ..      ADDS     r0,r1,r6
        0x080025d8:    63d0        .c      STR      r0,[r2,#0x3c]
        0x080025da:    69a0        .i      LDR      r0,[r4,#0x18]
        0x080025dc:    64d0        .d      STR      r0,[r2,#0x4c]
        0x080025de:    2002        .       MOVS     r0,#2
        0x080025e0:    4005        .@      ANDS     r5,r5,r0
        0x080025e2:    0868        h.      LSRS     r0,r5,#1
        0x080025e4:    f7fffc50    ..P.    BL       fft_dc_cut_enable ; 0x8001e88
        0x080025e8:    9803        ..      LDR      r0,[sp,#0xc]
        0x080025ea:    9000        ..      STR      r0,[sp,#0]
        0x080025ec:    9809        ..      LDR      r0,[sp,#0x24]
        0x080025ee:    b280        ..      UXTH     r0,r0
        0x080025f0:    9904        ..      LDR      r1,[sp,#0x10]
        0x080025f2:    0409        ..      LSLS     r1,r1,#16
        0x080025f4:    1809        ..      ADDS     r1,r1,r0
        0x080025f6:    9807        ..      LDR      r0,[sp,#0x1c]
        0x080025f8:    0400        ..      LSLS     r0,r0,#16
        0x080025fa:    9a08        ..      LDR      r2,[sp,#0x20]
        0x080025fc:    1882        ..      ADDS     r2,r0,r2
        0x080025fe:    2003        .       MOVS     r0,#3
        0x08002600:    4007        .@      ANDS     r7,r7,r0
        0x08002602:    980a        ..      LDR      r0,[sp,#0x28]
        0x08002604:    0400        ..      LSLS     r0,r0,#16
        0x08002606:    19c0        ..      ADDS     r0,r0,r7
        0x08002608:    9b05        ..      LDR      r3,[sp,#0x14]
        0x0800260a:    4318        .C      ORRS     r0,r0,r3
        0x0800260c:    9b06        ..      LDR      r3,[sp,#0x18]
        0x0800260e:    4318        .C      ORRS     r0,r0,r3
        0x08002610:    4633        3F      MOV      r3,r6
        0x08002612:    f7fffb53    ..S.    BL       fft_adc_2d_fft_cfg ; 0x8001cbc
        0x08002616:    7820         x      LDRB     r0,[r4,#0]
        0x08002618:    06c0        ..      LSLS     r0,r0,#27
        0x0800261a:    d430        0.      BMI      0x800267e ; hal_fft_set_config + 790
        0x0800261c:    2500        .%      MOVS     r5,#0
        0x0800261e:    4628        (F      MOV      r0,r5
        0x08002620:    f7feff34    ..4.    BL       cfar_enable ; 0x800148c
        0x08002624:    4628        (F      MOV      r0,r5
        0x08002626:    f7feff3d    ..=.    BL       cfar_irq_enable ; 0x80014a4
        0x0800262a:    2001        .       MOVS     r0,#1
        0x0800262c:    2102        .!      MOVS     r1,#2
        0x0800262e:    f7fffc75    ..u.    BL       fft_irq_enable ; 0x8001f1c
        0x08002632:    e032        2.      B        0x800269a ; hal_fft_set_config + 818
        0x08002634:    68e0        .h      LDR      r0,[r4,#0xc]
        0x08002636:    491c        .I      LDR      r1,[pc,#112] ; [0x80026a8] = 0x20001708
        0x08002638:    62c8        .b      STR      r0,[r1,#0x2c]
        0x0800263a:    005b        [.      LSLS     r3,r3,#1
        0x0800263c:    1998        ..      ADDS     r0,r3,r6
        0x0800263e:    6208        .b      STR      r0,[r1,#0x20]
        0x08002640:    6920         i      LDR      r0,[r4,#0x10]
        0x08002642:    6308        .c      STR      r0,[r1,#0x30]
        0x08002644:    2002        .       MOVS     r0,#2
        0x08002646:    4007        .@      ANDS     r7,r7,r0
        0x08002648:    0878        x.      LSRS     r0,r7,#1
        0x0800264a:    f7fffc1d    ....    BL       fft_dc_cut_enable ; 0x8001e88
        0x0800264e:    9806        ..      LDR      r0,[sp,#0x18]
        0x08002650:    9000        ..      STR      r0,[sp,#0]
        0x08002652:    9809        ..      LDR      r0,[sp,#0x24]
        0x08002654:    0400        ..      LSLS     r0,r0,#16
        0x08002656:    9908        ..      LDR      r1,[sp,#0x20]
        0x08002658:    1840        @.      ADDS     r0,r0,r1
        0x0800265a:    9907        ..      LDR      r1,[sp,#0x1c]
        0x0800265c:    0409        ..      LSLS     r1,r1,#16
        0x0800265e:    9a05        ..      LDR      r2,[sp,#0x14]
        0x08002660:    1889        ..      ADDS     r1,r1,r2
        0x08002662:    9a0a        ..      LDR      r2,[sp,#0x28]
        0x08002664:    4633        3F      MOV      r3,r6
        0x08002666:    f7fffae7    ....    BL       fft_adc_1d_fft_cfg ; 0x8001c38
        0x0800266a:    2001        .       MOVS     r0,#1
        0x0800266c:    2501        .%      MOVS     r5,#1
        0x0800266e:    4629        )F      MOV      r1,r5
        0x08002670:    f7fffc54    ..T.    BL       fft_irq_enable ; 0x8001f1c
        0x08002674:    8820         .      LDRH     r0,[r4,#0]
        0x08002676:    4028        (@      ANDS     r0,r0,r5
        0x08002678:    f7fffb18    ....    BL       fft_adc_1d_fft_enable ; 0x8001cac
        0x0800267c:    e012        ..      B        0x80026a4 ; hal_fft_set_config + 828
        0x0800267e:    2000        .       MOVS     r0,#0
        0x08002680:    2102        .!      MOVS     r1,#2
        0x08002682:    f7fffc4b    ..K.    BL       fft_irq_enable ; 0x8001f1c
        0x08002686:    480a        .H      LDR      r0,[pc,#40] ; [0x80026b0] = 0x8002ae9
        0x08002688:    f7feff08    ....    BL       cfar_irq_callback_set ; 0x800149c
        0x0800268c:    2501        .%      MOVS     r5,#1
        0x0800268e:    4628        (F      MOV      r0,r5
        0x08002690:    f7fefefc    ....    BL       cfar_enable ; 0x800148c
        0x08002694:    4628        (F      MOV      r0,r5
        0x08002696:    f7feff05    ....    BL       cfar_irq_enable ; 0x80014a4
        0x0800269a:    7821        !x      LDRB     r1,[r4,#0]
        0x0800269c:    2001        .       MOVS     r0,#1
        0x0800269e:    4008        .@      ANDS     r0,r0,r1
        0x080026a0:    f7fffb56    ..V.    BL       fft_adc_2d_fft_enable ; 0x8001d50
        0x080026a4:    b00b        ..      ADD      sp,sp,#0x2c
        0x080026a6:    bdf0        ..      POP      {r4-r7,pc}
    $d.12
    __arm_cp.5_0
        0x080026a8:    20001708    ...     DCD    536876808
    __arm_cp.5_1
        0x080026ac:    08001ed5    ....    DCD    134225621
    __arm_cp.5_2
        0x080026b0:    08002ae9    .*..    DCD    134228713
    $t.2
    hal_radar_init
        0x080026b4:    b5f0        ..      PUSH     {r4-r7,lr}
        0x080026b6:    b0af        ..      SUB      sp,sp,#0xbc
        0x080026b8:    9103        ..      STR      r1,[sp,#0xc]
        0x080026ba:    4605        .F      MOV      r5,r0
        0x080026bc:    a80d        ..      ADD      r0,sp,#0x34
        0x080026be:    2400        .$      MOVS     r4,#0
        0x080026c0:    7084        .p      STRB     r4,[r0,#2]
        0x080026c2:    8004        ..      STRH     r4,[r0,#0]
        0x080026c4:    2701        .'      MOVS     r7,#1
        0x080026c6:    4638        8F      MOV      r0,r7
        0x080026c8:    f7fffa38    ..8.    BL       delay_us ; 0x8001b3c
        0x080026cc:    9419        ..      STR      r4,[sp,#0x64]
        0x080026ce:    9418        ..      STR      r4,[sp,#0x60]
        0x080026d0:    f001fd4a    ..J.    BL       $Ven$TT$L$$spi_flash_init ; 0x8004168
        0x080026d4:    a818        ..      ADD      r0,sp,#0x60
        0x080026d6:    f001fd4d    ..M.    BL       $Ven$TT$L$$radar_drv_get_uuid ; 0x8004174
        0x080026da:    4995        .I      LDR      r1,[pc,#596] ; [0x8002930] = 0x2000188c
        0x080026dc:    9818        ..      LDR      r0,[sp,#0x60]
        0x080026de:    6008        .`      STR      r0,[r1,#0]
        0x080026e0:    f7fdfeda    ....    BL       srand ; 0x8000498
        0x080026e4:    2031        1       MOVS     r0,#0x31
        0x080026e6:    00c0        ..      LSLS     r0,r0,#3
        0x080026e8:    182e        ..      ADDS     r6,r5,r0
        0x080026ea:    f001fc01    ....    BL       sys_clk_enable_radar ; 0x8003ef0
        0x080026ee:    4620         F      MOV      r0,r4
        0x080026f0:    f000fb18    ....    BL       pmu_mode_set ; 0x8002d24
        0x080026f4:    9002        ..      STR      r0,[sp,#8]
        0x080026f6:    950a        ..      STR      r5,[sp,#0x28]
        0x080026f8:    35c8        .5      ADDS     r5,r5,#0xc8
        0x080026fa:    88a8        ..      LDRH     r0,[r5,#4]
        0x080026fc:    a927        '.      ADD      r1,sp,#0x9c
        0x080026fe:    8088        ..      STRH     r0,[r1,#4]
        0x08002700:    6828        (h      LDR      r0,[r5,#0]
        0x08002702:    9027        '.      STR      r0,[sp,#0x9c]
        0x08002704:    b2e0        ..      UXTB     r0,r4
        0x08002706:    f001fb81    ....    BL       radar_tx_profile_config ; 0x8003e0c
        0x0800270a:    3508        .5      ADDS     r5,r5,#8
        0x0800270c:    1c64        d.      ADDS     r4,r4,#1
        0x0800270e:    2c08        .,      CMP      r4,#8
        0x08002710:    d1f3        ..      BNE      0x80026fa ; hal_radar_init + 70
        0x08002712:    9601        ..      STR      r6,[sp,#4]
        0x08002714:    2019        .       MOVS     r0,#0x19
        0x08002716:    0100        ..      LSLS     r0,r0,#4
        0x08002718:    9009        ..      STR      r0,[sp,#0x24]
        0x0800271a:    20ff        .       MOVS     r0,#0xff
        0x0800271c:    9000        ..      STR      r0,[sp,#0]
        0x0800271e:    00c0        ..      LSLS     r0,r0,#3
        0x08002720:    9008        ..      STR      r0,[sp,#0x20]
        0x08002722:    2003        .       MOVS     r0,#3
        0x08002724:    43c0        .C      MVNS     r0,r0
        0x08002726:    9005        ..      STR      r0,[sp,#0x14]
        0x08002728:    1cc1        ..      ADDS     r1,r0,#3
        0x0800272a:    2000        .       MOVS     r0,#0
        0x0800272c:    4605        .F      MOV      r5,r0
        0x0800272e:    9007        ..      STR      r0,[sp,#0x1c]
        0x08002730:    4606        .F      MOV      r6,r0
        0x08002732:    9706        ..      STR      r7,[sp,#0x18]
        0x08002734:    910c        ..      STR      r1,[sp,#0x30]
        0x08002736:    960b        ..      STR      r6,[sp,#0x2c]
        0x08002738:    a818        ..      ADD      r0,sp,#0x60
        0x0800273a:    7507        .u      STRB     r7,[r0,#0x14]
        0x0800273c:    9807        ..      LDR      r0,[sp,#0x1c]
        0x0800273e:    901f        ..      STR      r0,[sp,#0x7c]
        0x08002740:    9023        #.      STR      r0,[sp,#0x8c]
        0x08002742:    9022        ".      STR      r0,[sp,#0x88]
        0x08002744:    2750        P'      MOVS     r7,#0x50
        0x08002746:    971e        ..      STR      r7,[sp,#0x78]
        0x08002748:    980a        ..      LDR      r0,[sp,#0x28]
        0x0800274a:    1941        A.      ADDS     r1,r0,r5
        0x0800274c:    460e        .F      MOV      r6,r1
        0x0800274e:    3608        .6      ADDS     r6,r6,#8
        0x08002750:    ce5d        ].      LDM      r6,{r0,r2-r4,r6}
        0x08002752:    9018        ..      STR      r0,[sp,#0x60]
        0x08002754:    9219        ..      STR      r2,[sp,#0x64]
        0x08002756:    931a        ..      STR      r3,[sp,#0x68]
        0x08002758:    941b        ..      STR      r4,[sp,#0x6c]
        0x0800275a:    961c        ..      STR      r6,[sp,#0x70]
        0x0800275c:    4374        tC      MULS     r4,r6,r4
        0x0800275e:    4875        uH      LDR      r0,[pc,#468] ; [0x8002934] = 0x1e8480
        0x08002760:    4284        .B      CMP      r4,r0
        0x08002762:    d801        ..      BHI      0x8002768 ; hal_radar_init + 180
        0x08002764:    2007        .       MOVS     r0,#7
        0x08002766:    e000        ..      B        0x800276a ; hal_radar_init + 182
        0x08002768:    2009        .       MOVS     r0,#9
        0x0800276a:    9e09        ..      LDR      r6,[sp,#0x24]
        0x0800276c:    9020         .      STR      r0,[sp,#0x80]
        0x0800276e:    69cc        .i      LDR      r4,[r1,#0x1c]
        0x08002770:    9908        ..      LDR      r1,[sp,#0x20]
        0x08002772:    428c        .B      CMP      r4,r1
        0x08002774:    d912        ..      BLS      0x800279c ; hal_radar_init + 232
        0x08002776:    4970        pI      LDR      r1,[pc,#448] ; [0x8002938] = 0xfffff808
        0x08002778:    1862        b.      ADDS     r2,r4,r1
        0x0800277a:    4639        9F      MOV      r1,r7
        0x0800277c:    4341        AC      MULS     r1,r0,r1
        0x0800277e:    428a        .B      CMP      r2,r1
        0x08002780:    d90e        ..      BLS      0x80027a0 ; hal_radar_init + 236
        0x08002782:    2150        P!      MOVS     r1,#0x50
        0x08002784:    4610        .F      MOV      r0,r2
        0x08002786:    9204        ..      STR      r2,[sp,#0x10]
        0x08002788:    f7fdfee6    ....    BL       __aeabi_uidiv ; 0x8000558
        0x0800278c:    4631        1F      MOV      r1,r6
        0x0800278e:    31a0        .1      ADDS     r1,r1,#0xa0
        0x08002790:    9a04        ..      LDR      r2,[sp,#0x10]
        0x08002792:    428a        .B      CMP      r2,r1
        0x08002794:    d200        ..      BCS      0x8002798 ; hal_radar_init + 228
        0x08002796:    2007        .       MOVS     r0,#7
        0x08002798:    9020         .      STR      r0,[sp,#0x80]
        0x0800279a:    e001        ..      B        0x80027a0 ; hal_radar_init + 236
        0x0800279c:    2c00        .,      CMP      r4,#0
        0x0800279e:    d007        ..      BEQ      0x80027b0 ; hal_radar_init + 252
        0x080027a0:    4347        GC      MULS     r7,r0,r7
        0x080027a2:    19b8        ..      ADDS     r0,r7,r6
        0x080027a4:    4284        .B      CMP      r4,r0
        0x080027a6:    d801        ..      BHI      0x80027ac ; hal_radar_init + 248
        0x080027a8:    4630        0F      MOV      r0,r6
        0x080027aa:    e002        ..      B        0x80027b2 ; hal_radar_init + 254
        0x080027ac:    1be0        ..      SUBS     r0,r4,r7
        0x080027ae:    e000        ..      B        0x80027b2 ; hal_radar_init + 254
        0x080027b0:    2000        .       MOVS     r0,#0
        0x080027b2:    9f06        ..      LDR      r7,[sp,#0x18]
        0x080027b4:    9e0b        ..      LDR      r6,[sp,#0x2c]
        0x080027b6:    9021        !.      STR      r0,[sp,#0x84]
        0x080027b8:    b2f0        ..      UXTB     r0,r6
        0x080027ba:    a918        ..      ADD      r1,sp,#0x60
        0x080027bc:    f000fb1a    ....    BL       radar_chirp_profile_config ; 0x8002df4
        0x080027c0:    9821        !.      LDR      r0,[sp,#0x84]
        0x080027c2:    990c        ..      LDR      r1,[sp,#0x30]
        0x080027c4:    4288        .B      CMP      r0,r1
        0x080027c6:    4604        .F      MOV      r4,r0
        0x080027c8:    d300        ..      BCC      0x80027cc ; hal_radar_init + 280
        0x080027ca:    460c        .F      MOV      r4,r1
        0x080027cc:    2800        .(      CMP      r0,#0
        0x080027ce:    4b58        XK      LDR      r3,[pc,#352] ; [0x8002930] = 0x2000188c
        0x080027d0:    d100        ..      BNE      0x80027d4 ; hal_radar_init + 288
        0x080027d2:    460c        .F      MOV      r4,r1
        0x080027d4:    3518        .5      ADDS     r5,r5,#0x18
        0x080027d6:    1c76        v.      ADDS     r6,r6,#1
        0x080027d8:    2dc0        .-      CMP      r5,#0xc0
        0x080027da:    4621        !F      MOV      r1,r4
        0x080027dc:    d1aa        ..      BNE      0x8002734 ; hal_radar_init + 128
        0x080027de:    2021        !       MOVS     r0,#0x21
        0x080027e0:    00c0        ..      LSLS     r0,r0,#3
        0x080027e2:    990a        ..      LDR      r1,[sp,#0x28]
        0x080027e4:    180d        ..      ADDS     r5,r1,r0
        0x080027e6:    2600        .&      MOVS     r6,#0
        0x080027e8:    a914        ..      ADD      r1,sp,#0x50
        0x080027ea:    71cf        .q      STRB     r7,[r1,#7]
        0x080027ec:    88a8        ..      LDRH     r0,[r5,#4]
        0x080027ee:    8088        ..      STRH     r0,[r1,#4]
        0x080027f0:    7b28        ({      LDRB     r0,[r5,#0xc]
        0x080027f2:    7188        .q      STRB     r0,[r1,#6]
        0x080027f4:    6828        (h      LDR      r0,[r5,#0]
        0x080027f6:    9014        ..      STR      r0,[sp,#0x50]
        0x080027f8:    68a8        .h      LDR      r0,[r5,#8]
        0x080027fa:    9017        ..      STR      r0,[sp,#0x5c]
        0x080027fc:    6818        .h      LDR      r0,[r3,#0]
        0x080027fe:    9016        ..      STR      r0,[sp,#0x58]
        0x08002800:    b2f0        ..      UXTB     r0,r6
        0x08002802:    f001fa1f    ....    BL       radar_subframe_profile_config ; 0x8003c44
        0x08002806:    4b4a        JK      LDR      r3,[pc,#296] ; [0x8002930] = 0x2000188c
        0x08002808:    3510        .5      ADDS     r5,r5,#0x10
        0x0800280a:    1c76        v.      ADDS     r6,r6,#1
        0x0800280c:    2e08        ..      CMP      r6,#8
        0x0800280e:    d1eb        ..      BNE      0x80027e8 ; hal_radar_init + 308
        0x08002810:    9e01        ..      LDR      r6,[sp,#4]
        0x08002812:    7c31        1|      LDRB     r1,[r6,#0x10]
        0x08002814:    a80e        ..      ADD      r0,sp,#0x38
        0x08002816:    7501        .u      STRB     r1,[r0,#0x14]
        0x08002818:    ce06        ..      LDM      r6!,{r1,r2}
        0x0800281a:    910e        ..      STR      r1,[sp,#0x38]
        0x0800281c:    920f        ..      STR      r2,[sp,#0x3c]
        0x0800281e:    6819        .h      LDR      r1,[r3,#0]
        0x08002820:    9110        ..      STR      r1,[sp,#0x40]
        0x08002822:    7931        1y      LDRB     r1,[r6,#4]
        0x08002824:    7972        ry      LDRB     r2,[r6,#5]
        0x08002826:    0212        ..      LSLS     r2,r2,#8
        0x08002828:    1851        Q.      ADDS     r1,r2,r1
        0x0800282a:    79b2        .y      LDRB     r2,[r6,#6]
        0x0800282c:    79f3        .y      LDRB     r3,[r6,#7]
        0x0800282e:    021b        ..      LSLS     r3,r3,#8
        0x08002830:    189a        ..      ADDS     r2,r3,r2
        0x08002832:    0412        ..      LSLS     r2,r2,#16
        0x08002834:    1851        Q.      ADDS     r1,r2,r1
        0x08002836:    9112        ..      STR      r1,[sp,#0x48]
        0x08002838:    7831        1x      LDRB     r1,[r6,#0]
        0x0800283a:    7872        rx      LDRB     r2,[r6,#1]
        0x0800283c:    0212        ..      LSLS     r2,r2,#8
        0x0800283e:    1851        Q.      ADDS     r1,r2,r1
        0x08002840:    78b2        .x      LDRB     r2,[r6,#2]
        0x08002842:    78f3        .x      LDRB     r3,[r6,#3]
        0x08002844:    021b        ..      LSLS     r3,r3,#8
        0x08002846:    189a        ..      ADDS     r2,r3,r2
        0x08002848:    0412        ..      LSLS     r2,r2,#16
        0x0800284a:    1851        Q.      ADDS     r1,r2,r1
        0x0800284c:    9111        ..      STR      r1,[sp,#0x44]
        0x0800284e:    3e08        .>      SUBS     r6,r6,#8
        0x08002850:    f000fc86    ....    BL       radar_frame_config ; 0x8003160
        0x08002854:    9809        ..      LDR      r0,[sp,#0x24]
        0x08002856:    3008        .0      ADDS     r0,r0,#8
        0x08002858:    4284        .B      CMP      r4,r0
        0x0800285a:    d201        ..      BCS      0x8002860 ; hal_radar_init + 428
        0x0800285c:    2014        .       MOVS     r0,#0x14
        0x0800285e:    e006        ..      B        0x800286e ; hal_radar_init + 442
        0x08002860:    9808        ..      LDR      r0,[sp,#0x20]
        0x08002862:    30f7        .0      ADDS     r0,r0,#0xf7
        0x08002864:    4284        .B      CMP      r4,r0
        0x08002866:    9800        ..      LDR      r0,[sp,#0]
        0x08002868:    d801        ..      BHI      0x800286e ; hal_radar_init + 442
        0x0800286a:    08e0        ..      LSRS     r0,r4,#3
        0x0800286c:    381e        .8      SUBS     r0,r0,#0x1e
        0x0800286e:    b2c0        ..      UXTB     r0,r0
        0x08002870:    f000fbf0    ....    BL       radar_faston_time_set ; 0x8003054
        0x08002874:    a825        %.      ADD      r0,sp,#0x94
        0x08002876:    2400        .$      MOVS     r4,#0
        0x08002878:    80c4        ..      STRH     r4,[r0,#6]
        0x0800287a:    7d31        1}      LDRB     r1,[r6,#0x14]
        0x0800287c:    7041        Ap      STRB     r1,[r0,#1]
        0x0800287e:    9d0a        ..      LDR      r5,[sp,#0x28]
        0x08002880:    7869        ix      LDRB     r1,[r5,#1]
        0x08002882:    7001        .p      STRB     r1,[r0,#0]
        0x08002884:    8af1        ..      LDRH     r1,[r6,#0x16]
        0x08002886:    8081        ..      STRH     r1,[r0,#4]
        0x08002888:    8b31        1.      LDRH     r1,[r6,#0x18]
        0x0800288a:    8041        A.      STRH     r1,[r0,#2]
        0x0800288c:    f000fbee    ....    BL       radar_filter_cfg ; 0x800306c
        0x08002890:    a80d        ..      ADD      r0,sp,#0x34
        0x08002892:    7004        .p      STRB     r4,[r0,#0]
        0x08002894:    f000fc1e    ....    BL       radar_filter_dma_cfg ; 0x80030d4
        0x08002898:    462a        *F      MOV      r2,r5
        0x0800289a:    3218        .2      ADDS     r2,r2,#0x18
        0x0800289c:    1c68        h.      ADDS     r0,r5,#1
        0x0800289e:    900c        ..      STR      r0,[sp,#0x30]
        0x080028a0:    4b26        &K      LDR      r3,[pc,#152] ; [0x800293c] = 0x5dc0
        0x080028a2:    4927        'I      LDR      r1,[pc,#156] ; [0x8002940] = 0x18cba80
        0x080028a4:    4620         F      MOV      r0,r4
        0x080028a6:    463d        =F      MOV      r5,r7
        0x080028a8:    9e05        ..      LDR      r6,[sp,#0x14]
        0x080028aa:    00b6        ..      LSLS     r6,r6,#2
        0x080028ac:    5997        .Y      LDR      r7,[r2,r6]
        0x080028ae:    2f00        ./      CMP      r7,#0
        0x080028b0:    d00f        ..      BEQ      0x80028d2 ; hal_radar_init + 542
        0x080028b2:    429f        .B      CMP      r7,r3
        0x080028b4:    d317        ..      BCC      0x80028e6 ; hal_radar_init + 562
        0x080028b6:    257d        }%      MOVS     r5,#0x7d
        0x080028b8:    00ed        ..      LSLS     r5,r5,#3
        0x080028ba:    437d        }C      MULS     r5,r7,r5
        0x080028bc:    18b6        ..      ADDS     r6,r6,r2
        0x080028be:    68f6        .h      LDR      r6,[r6,#0xc]
        0x080028c0:    6817        .h      LDR      r7,[r2,#0]
        0x080028c2:    4377        wC      MULS     r7,r6,r7
        0x080028c4:    197d        }.      ADDS     r5,r7,r5
        0x080028c6:    428d        .B      CMP      r5,r1
        0x080028c8:    d801        ..      BHI      0x80028ce ; hal_radar_init + 538
        0x080028ca:    2600        .&      MOVS     r6,#0
        0x080028cc:    e000        ..      B        0x80028d0 ; hal_radar_init + 540
        0x080028ce:    2601        .&      MOVS     r6,#1
        0x080028d0:    4330        0C      ORRS     r0,r0,r6
        0x080028d2:    2c07        .,      CMP      r4,#7
        0x080028d4:    d301        ..      BCC      0x80028da ; hal_radar_init + 550
        0x080028d6:    2700        .'      MOVS     r7,#0
        0x080028d8:    e000        ..      B        0x80028dc ; hal_radar_init + 552
        0x080028da:    2701        .'      MOVS     r7,#1
        0x080028dc:    3218        .2      ADDS     r2,r2,#0x18
        0x080028de:    1c64        d.      ADDS     r4,r4,#1
        0x080028e0:    2c08        .,      CMP      r4,#8
        0x080028e2:    d1e0        ..      BNE      0x80028a6 ; hal_radar_init + 498
        0x080028e4:    e000        ..      B        0x80028e8 ; hal_radar_init + 564
        0x080028e6:    462f        /F      MOV      r7,r5
        0x080028e8:    990a        ..      LDR      r1,[sp,#0x28]
        0x080028ea:    7809        .x      LDRB     r1,[r1,#0]
        0x080028ec:    aa29        ).      ADD      r2,sp,#0xa4
        0x080028ee:    7051        Qp      STRB     r1,[r2,#1]
        0x080028f0:    43b8        .C      BICS     r0,r0,r7
        0x080028f2:    2101        .!      MOVS     r1,#1
        0x080028f4:    4001        .@      ANDS     r1,r1,r0
        0x080028f6:    7011        .p      STRB     r1,[r2,#0]
        0x080028f8:    1c90        ..      ADDS     r0,r2,#2
        0x080028fa:    2207        ."      MOVS     r2,#7
        0x080028fc:    990c        ..      LDR      r1,[sp,#0x30]
        0x080028fe:    f7fdfde9    ....    BL       __aeabi_memcpy ; 0x80004d4
        0x08002902:    9803        ..      LDR      r0,[sp,#0xc]
        0x08002904:    2800        .(      CMP      r0,#0
        0x08002906:    d003        ..      BEQ      0x8002910 ; hal_radar_init + 604
        0x08002908:    a829        ).      ADD      r0,sp,#0xa4
        0x0800290a:    f000fe2b    ..+.    BL       radar_init_afc ; 0x8003564
        0x0800290e:    e002        ..      B        0x8002916 ; hal_radar_init + 610
        0x08002910:    a829        ).      ADD      r0,sp,#0xa4
        0x08002912:    f000fc9f    ....    BL       radar_init ; 0x8003254
        0x08002916:    a10b        ..      ADR      r1,{pc}+0x2e ; 0x8002944
        0x08002918:    a82c        ,.      ADD      r0,sp,#0xb0
        0x0800291a:    4602        .F      MOV      r2,r0
        0x0800291c:    c938        8.      LDM      r1!,{r3-r5}
        0x0800291e:    c238        8.      STM      r2!,{r3-r5}
        0x08002920:    f7fff876    ..v.    BL       dc_cal_init ; 0x8001a10
        0x08002924:    f7feff9c    ....    BL       dc_cal ; 0x8001860
        0x08002928:    9902        ..      LDR      r1,[sp,#8]
        0x0800292a:    4308        .C      ORRS     r0,r0,r1
        0x0800292c:    b02f        /.      ADD      sp,sp,#0xbc
        0x0800292e:    bdf0        ..      POP      {r4-r7,pc}
    $d.3
    __arm_cp.1_0
        0x08002930:    2000188c    ...     DCD    536877196
    __arm_cp.1_1
        0x08002934:    001e8480    ....    DCD    2000000
    __arm_cp.1_2
        0x08002938:    fffff808    ....    DCD    4294965256
    __arm_cp.1_3
        0x0800293c:    00005dc0    .]..    DCD    24000
    __arm_cp.1_4
        0x08002940:    018cba80    ....    DCD    26000000
        0x08002944:    00000101    ....    DCD    257
        0x08002948:    20020000    ...     DCD    537001984
        0x0800294c:    0000000a    ....    DCD    10
    $t.6
    hal_radar_start
        0x08002950:    b580        ..      PUSH     {r7,lr}
        0x08002952:    f001f815    ....    BL       radar_rf_pwr_on ; 0x8003980
        0x08002956:    f001fa41    ..A.    BL       radar_tx_pa_on ; 0x8003ddc
        0x0800295a:    f000fc69    ..i.    BL       radar_frame_start ; 0x8003230
        0x0800295e:    bd80        ..      POP      {r7,pc}
    hal_setup_clk
        0x08002960:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08002962:    b081        ..      SUB      sp,sp,#4
        0x08002964:    4601        .F      MOV      r1,r0
        0x08002966:    2300        .#      MOVS     r3,#0
        0x08002968:    43d8        .C      MVNS     r0,r3
        0x0800296a:    2905        .)      CMP      r1,#5
        0x0800296c:    d828        (.      BHI      0x80029c0 ; hal_setup_clk + 96
        0x0800296e:    4e15        .N      LDR      r6,[pc,#84] ; [0x80029c4] = 0x1e84800
        0x08002970:    4c15        .L      LDR      r4,[pc,#84] ; [0x80029c8] = 0x632ea00
        0x08002972:    4625        %F      MOV      r5,r4
        0x08002974:    4637        7F      MOV      r7,r6
        0x08002976:    46c0        .F      MOV      r8,r8
        0x08002978:    4479        yD      ADD      r1,r1,pc
        0x0800297a:    7909        .y      LDRB     r1,[r1,#4]
        0x0800297c:    0049        I.      LSLS     r1,r1,#1
        0x0800297e:    448f        .D      ADD      pc,pc,r1
    $d.3
        0x08002980:    0e040206    ....    DCD    235143686
        0x08002984:    0d1f        ..      DCW    3359
    $t.4
        0x08002986:    4d12        .M      LDR      r5,[pc,#72] ; [0x80029d0] = 0x3197500
        0x08002988:    e001        ..      B        0x800298e ; hal_setup_clk + 46
        0x0800298a:    4c11        .L      LDR      r4,[pc,#68] ; [0x80029d0] = 0x3197500
        0x0800298c:    4625        %F      MOV      r5,r4
        0x0800298e:    9300        ..      STR      r3,[sp,#0]
        0x08002990:    2602        .&      MOVS     r6,#2
        0x08002992:    4630        0F      MOV      r0,r6
        0x08002994:    4621        !F      MOV      r1,r4
        0x08002996:    f7fefe1b    ....    BL       clk_mcu_set ; 0x80015d0
        0x0800299a:    e008        ..      B        0x80029ae ; hal_setup_clk + 78
        0x0800299c:    4f0b        .O      LDR      r7,[pc,#44] ; [0x80029cc] = 0xf42400
        0x0800299e:    9300        ..      STR      r3,[sp,#0]
        0x080029a0:    4634        4F      MOV      r4,r6
        0x080029a2:    2601        .&      MOVS     r6,#1
        0x080029a4:    4630        0F      MOV      r0,r6
        0x080029a6:    4621        !F      MOV      r1,r4
        0x080029a8:    f7fefe12    ....    BL       clk_mcu_set ; 0x80015d0
        0x080029ac:    463d        =F      MOV      r5,r7
        0x080029ae:    4809        .H      LDR      r0,[pc,#36] ; [0x80029d4] = 0x20001584
        0x080029b0:    6004        .`      STR      r4,[r0,#0]
        0x080029b2:    4630        0F      MOV      r0,r6
        0x080029b4:    4629        )F      MOV      r1,r5
        0x080029b6:    f7fefeb9    ....    BL       clk_sclk_set ; 0x800172c
        0x080029ba:    4807        .H      LDR      r0,[pc,#28] ; [0x80029d8] = 0x20001588
        0x080029bc:    6005        .`      STR      r5,[r0,#0]
        0x080029be:    9800        ..      LDR      r0,[sp,#0]
        0x080029c0:    b001        ..      ADD      sp,sp,#4
        0x080029c2:    bdf0        ..      POP      {r4-r7,pc}
    $d.5
    __arm_cp.1_0
        0x080029c4:    01e84800    .H..    DCD    32000000
    __arm_cp.1_1
        0x080029c8:    0632ea00    ..2.    DCD    104000000
    __arm_cp.1_2
        0x080029cc:    00f42400    .$..    DCD    16000000
    __arm_cp.1_3
        0x080029d0:    03197500    .u..    DCD    52000000
    __arm_cp.1_4
        0x080029d4:    20001584    ...     DCD    536876420
    __arm_cp.1_5
        0x080029d8:    20001588    ...     DCD    536876424
    $t.0
    hal_uart_init
        0x080029dc:    b5f0        ..      PUSH     {r4-r7,lr}
        0x080029de:    b081        ..      SUB      sp,sp,#4
        0x080029e0:    2802        .(      CMP      r0,#2
        0x080029e2:    d901        ..      BLS      0x80029e8 ; hal_uart_init + 12
        0x080029e4:    2002        .       MOVS     r0,#2
        0x080029e6:    e071        q.      B        0x8002acc ; hal_uart_init + 240
        0x080029e8:    460d        .F      MOV      r5,r1
        0x080029ea:    4604        .F      MOV      r4,r0
        0x080029ec:    2081        .       MOVS     r0,#0x81
        0x080029ee:    0040        @.      LSLS     r0,r0,#1
        0x080029f0:    4669        iF      MOV      r1,sp
        0x080029f2:    8008        ..      STRH     r0,[r1,#0]
        0x080029f4:    2c02        .,      CMP      r4,#2
        0x080029f6:    d00d        ..      BEQ      0x8002a14 ; hal_uart_init + 56
        0x080029f8:    2c01        .,      CMP      r4,#1
        0x080029fa:    d010        ..      BEQ      0x8002a1e ; hal_uart_init + 66
        0x080029fc:    2c00        .,      CMP      r4,#0
        0x080029fe:    d120         .      BNE      0x8002a42 ; hal_uart_init + 102
        0x08002a00:    466e        nF      MOV      r6,sp
        0x08002a02:    2700        .'      MOVS     r7,#0
        0x08002a04:    70b7        .p      STRB     r7,[r6,#2]
        0x08002a06:    2006        .       MOVS     r0,#6
        0x08002a08:    4631        1F      MOV      r1,r6
        0x08002a0a:    f7fffbcd    ....    BL       gpio_init ; 0x80021a8
        0x08002a0e:    70b7        .p      STRB     r7,[r6,#2]
        0x08002a10:    2607        .&      MOVS     r6,#7
        0x08002a12:    e012        ..      B        0x8002a3a ; hal_uart_init + 94
        0x08002a14:    466f        oF      MOV      r7,sp
        0x08002a16:    2601        .&      MOVS     r6,#1
        0x08002a18:    70be        .p      STRB     r6,[r7,#2]
        0x08002a1a:    2000        .       MOVS     r0,#0
        0x08002a1c:    e009        ..      B        0x8002a32 ; hal_uart_init + 86
        0x08002a1e:    466f        oF      MOV      r7,sp
        0x08002a20:    2001        .       MOVS     r0,#1
        0x08002a22:    70b8        .p      STRB     r0,[r7,#2]
        0x08002a24:    2009        .       MOVS     r0,#9
        0x08002a26:    4639        9F      MOV      r1,r7
        0x08002a28:    f7fffbbe    ....    BL       gpio_init ; 0x80021a8
        0x08002a2c:    2603        .&      MOVS     r6,#3
        0x08002a2e:    70be        .p      STRB     r6,[r7,#2]
        0x08002a30:    2002        .       MOVS     r0,#2
        0x08002a32:    4639        9F      MOV      r1,r7
        0x08002a34:    f7fffbb8    ....    BL       gpio_init ; 0x80021a8
        0x08002a38:    70be        .p      STRB     r6,[r7,#2]
        0x08002a3a:    4669        iF      MOV      r1,sp
        0x08002a3c:    4630        0F      MOV      r0,r6
        0x08002a3e:    f7fffbb3    ....    BL       gpio_init ; 0x80021a8
        0x08002a42:    00a0        ..      LSLS     r0,r4,#2
        0x08002a44:    a122        ".      ADR      r1,{pc}+0x8c ; 0x8002ad0
        0x08002a46:    5808        .X      LDR      r0,[r1,r0]
        0x08002a48:    4780        .G      BLX      r0
        0x08002a4a:    4620         F      MOV      r0,r4
        0x08002a4c:    f001fb44    ..D.    BL       uart_rx_fifo_clr ; 0x80040d8
        0x08002a50:    4620         F      MOV      r0,r4
        0x08002a52:    f001fb67    ..g.    BL       uart_tx_fifo_clr ; 0x8004124
        0x08002a56:    682e        .h      LDR      r6,[r5,#0]
        0x08002a58:    f7fefdb6    ....    BL       clk_mcu_get ; 0x80015c8
        0x08002a5c:    0900        ..      LSRS     r0,r0,#4
        0x08002a5e:    4286        .B      CMP      r6,r0
        0x08002a60:    d901        ..      BLS      0x8002a66 ; hal_uart_init + 138
        0x08002a62:    2001        .       MOVS     r0,#1
        0x08002a64:    e032        2.      B        0x8002acc ; hal_uart_init + 240
        0x08002a66:    6829        )h      LDR      r1,[r5,#0]
        0x08002a68:    4620         F      MOV      r0,r4
        0x08002a6a:    f001faa3    ....    BL       uart_baudrate_set ; 0x8003fb4
        0x08002a6e:    7929        )y      LDRB     r1,[r5,#4]
        0x08002a70:    4620         F      MOV      r0,r4
        0x08002a72:    f001fac1    ....    BL       uart_data_width_set ; 0x8003ff8
        0x08002a76:    7969        iy      LDRB     r1,[r5,#5]
        0x08002a78:    4620         F      MOV      r0,r4
        0x08002a7a:    f001fb19    ....    BL       uart_parity_set ; 0x80040b0
        0x08002a7e:    79a9        .y      LDRB     r1,[r5,#6]
        0x08002a80:    4620         F      MOV      r0,r4
        0x08002a82:    f001fb43    ..C.    BL       uart_stop_bits_set ; 0x800410c
        0x08002a86:    4629        )F      MOV      r1,r5
        0x08002a88:    310b        .1      ADDS     r1,r1,#0xb
        0x08002a8a:    4620         F      MOV      r0,r4
        0x08002a8c:    f001fabe    ....    BL       uart_fifo_init ; 0x800400c
        0x08002a90:    79e9        .y      LDRB     r1,[r5,#7]
        0x08002a92:    4620         F      MOV      r0,r4
        0x08002a94:    f001fb34    ..4.    BL       uart_set_dma_mode ; 0x8004100
        0x08002a98:    a010        ..      ADR      r0,{pc}+0x44 ; 0x8002adc
        0x08002a9a:    5d00        .]      LDRB     r0,[r0,r4]
        0x08002a9c:    7a29        )z      LDRB     r1,[r5,#8]
        0x08002a9e:    2900        .)      CMP      r1,#0
        0x08002aa0:    d006        ..      BEQ      0x8002ab0 ; hal_uart_init + 212
        0x08002aa2:    211f        .!      MOVS     r1,#0x1f
        0x08002aa4:    4008        .@      ANDS     r0,r0,r1
        0x08002aa6:    2101        .!      MOVS     r1,#1
        0x08002aa8:    4081        .@      LSLS     r1,r1,r0
        0x08002aaa:    480d        .H      LDR      r0,[pc,#52] ; [0x8002ae0] = 0xe000e100
        0x08002aac:    6001        .`      STR      r1,[r0,#0]
        0x08002aae:    e009        ..      B        0x8002ac4 ; hal_uart_init + 232
        0x08002ab0:    211f        .!      MOVS     r1,#0x1f
        0x08002ab2:    4008        .@      ANDS     r0,r0,r1
        0x08002ab4:    2101        .!      MOVS     r1,#1
        0x08002ab6:    4081        .@      LSLS     r1,r1,r0
        0x08002ab8:    4845        EH      LDR      r0,[pc,#276] ; [0x8002bd0] = 0xe000e180
        0x08002aba:    6001        .`      STR      r1,[r0,#0]
        0x08002abc:    f3bf8f4f    ..O.    DSB      
        0x08002ac0:    f3bf8f6f    ..o.    ISB      
        0x08002ac4:    4807        .H      LDR      r0,[pc,#28] ; [0x8002ae4] = 0x20001888
        0x08002ac6:    2120         !      MOVS     r1,#0x20
        0x08002ac8:    5501        .U      STRB     r1,[r0,r4]
        0x08002aca:    2000        .       MOVS     r0,#0
        0x08002acc:    b001        ..      ADD      sp,sp,#4
        0x08002ace:    bdf0        ..      POP      {r4-r7,pc}
    $d.1
    m_uart_enable
        0x08002ad0:    08003f09    .?..    DCD    134233865
        0x08002ad4:    08003f1d    .?..    DCD    134233885
        0x08002ad8:    08003f31    1?..    DCD    134233905
    m_uart_nvic
        0x08002adc:    00070605    ....    DCD    460293
    __arm_cp.0_2
        0x08002ae0:    e000e100    ....    DCD    3758153984
    __arm_cp.0_4
        0x08002ae4:    20001888    ...     DCD    536877192
    $t.19
    invoke_cfar_callback
        0x08002ae8:    b510        ..      PUSH     {r4,lr}
        0x08002aea:    4c1e        .L      LDR      r4,[pc,#120] ; [0x8002b64] = 0x20001708
        0x08002aec:    6c60        `l      LDR      r0,[r4,#0x44]
        0x08002aee:    6c21        !l      LDR      r1,[r4,#0x40]
        0x08002af0:    1808        ..      ADDS     r0,r1,r0
        0x08002af2:    6420         d      STR      r0,[r4,#0x40]
        0x08002af4:    6be1        .k      LDR      r1,[r4,#0x3c]
        0x08002af6:    4288        .B      CMP      r0,r1
        0x08002af8:    d104        ..      BNE      0x8002b04 ; invoke_cfar_callback + 28
        0x08002afa:    6ce0        .l      LDR      r0,[r4,#0x4c]
        0x08002afc:    4780        .G      BLX      r0
        0x08002afe:    6ba0        .k      LDR      r0,[r4,#0x38]
        0x08002b00:    6420         d      STR      r0,[r4,#0x40]
        0x08002b02:    e002        ..      B        0x8002b0a ; invoke_cfar_callback + 34
        0x08002b04:    6ca0        .l      LDR      r0,[r4,#0x48]
        0x08002b06:    4780        .G      BLX      r0
        0x08002b08:    6c20         l      LDR      r0,[r4,#0x40]
        0x08002b0a:    6d22        "m      LDR      r2,[r4,#0x50]
        0x08002b0c:    2102        .!      MOVS     r1,#2
        0x08002b0e:    4790        .G      BLX      r2
        0x08002b10:    bd10        ..      POP      {r4,pc}
        0x08002b12:    46c0        .F      MOV      r8,r8
    invoke_fft_callback
        0x08002b14:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08002b16:    b081        ..      SUB      sp,sp,#4
        0x08002b18:    4604        .F      MOV      r4,r0
        0x08002b1a:    2803        .(      CMP      r0,#3
        0x08002b1c:    d306        ..      BCC      0x8002b2c ; invoke_fft_callback + 24
        0x08002b1e:    201c        .       MOVS     r0,#0x1c
        0x08002b20:    4360        `C      MULS     r0,r4,r0
        0x08002b22:    4910        .I      LDR      r1,[pc,#64] ; [0x8002b64] = 0x20001708
        0x08002b24:    1808        ..      ADDS     r0,r1,r0
        0x08002b26:    6940        @i      LDR      r0,[r0,#0x14]
        0x08002b28:    4780        .G      BLX      r0
        0x08002b2a:    e018        ..      B        0x8002b5e ; invoke_fft_callback + 74
        0x08002b2c:    261c        .&      MOVS     r6,#0x1c
        0x08002b2e:    4366        fC      MULS     r6,r4,r6
        0x08002b30:    480c        .H      LDR      r0,[pc,#48] ; [0x8002b64] = 0x20001708
        0x08002b32:    1985        ..      ADDS     r5,r0,r6
        0x08002b34:    68e8        .h      LDR      r0,[r5,#0xc]
        0x08002b36:    68a9        .h      LDR      r1,[r5,#8]
        0x08002b38:    1808        ..      ADDS     r0,r1,r0
        0x08002b3a:    60a8        .`      STR      r0,[r5,#8]
        0x08002b3c:    462f        /F      MOV      r7,r5
        0x08002b3e:    3708        .7      ADDS     r7,r7,#8
        0x08002b40:    6869        ih      LDR      r1,[r5,#4]
        0x08002b42:    4288        .B      CMP      r0,r1
        0x08002b44:    d105        ..      BNE      0x8002b52 ; invoke_fft_callback + 62
        0x08002b46:    6968        hi      LDR      r0,[r5,#0x14]
        0x08002b48:    4780        .G      BLX      r0
        0x08002b4a:    4806        .H      LDR      r0,[pc,#24] ; [0x8002b64] = 0x20001708
        0x08002b4c:    5980        .Y      LDR      r0,[r0,r6]
        0x08002b4e:    6038        8`      STR      r0,[r7,#0]
        0x08002b50:    e002        ..      B        0x8002b58 ; invoke_fft_callback + 68
        0x08002b52:    6928        (i      LDR      r0,[r5,#0x10]
        0x08002b54:    4780        .G      BLX      r0
        0x08002b56:    6838        8h      LDR      r0,[r7,#0]
        0x08002b58:    69aa        .i      LDR      r2,[r5,#0x18]
        0x08002b5a:    4621        !F      MOV      r1,r4
        0x08002b5c:    4790        .G      BLX      r2
        0x08002b5e:    b001        ..      ADD      sp,sp,#4
        0x08002b60:    bdf0        ..      POP      {r4-r7,pc}
        0x08002b62:    46c0        .F      MOV      r8,r8
    $d.3
    __arm_cp.1_0
        0x08002b64:    20001708    ...     DCD    536876808
    $t.22
    key_isr
        0x08002b68:    b580        ..      PUSH     {r7,lr}
        0x08002b6a:    4803        .H      LDR      r0,[pc,#12] ; [0x8002b78] = 0x20001820
        0x08002b6c:    6800        .h      LDR      r0,[r0,#0]
        0x08002b6e:    2800        .(      CMP      r0,#0
        0x08002b70:    d000        ..      BEQ      0x8002b74 ; key_isr + 12
        0x08002b72:    4780        .G      BLX      r0
        0x08002b74:    bd80        ..      POP      {r7,pc}
        0x08002b76:    46c0        .F      MOV      r8,r8
    $d.23
    __arm_cp.11_0
        0x08002b78:    20001820     ..     DCD    536877088
    $t.77
    lbd_isr
        0x08002b7c:    4d12        .M      LDR      r5,[pc,#72] ; [0x8002bc8] = 0x40103842
        0x08002b7e:    7828        (x      LDRB     r0,[r5,#0]
        0x08002b80:    2640        @&      MOVS     r6,#0x40
        0x08002b82:    4330        0C      ORRS     r0,r0,r6
        0x08002b84:    7028        (p      STRB     r0,[r5,#0]
        0x08002b86:    7828        (x      LDRB     r0,[r5,#0]
        0x08002b88:    24bf        .$      MOVS     r4,#0xbf
        0x08002b8a:    4020         @      ANDS     r0,r0,r4
        0x08002b8c:    7028        (p      STRB     r0,[r5,#0]
        0x08002b8e:    480f        .H      LDR      r0,[pc,#60] ; [0x8002bcc] = 0x20001824
        0x08002b90:    6800        .h      LDR      r0,[r0,#0]
        0x08002b92:    2800        .(      CMP      r0,#0
        0x08002b94:    d000        ..      BEQ      0x8002b98 ; lbd_isr + 28
        0x08002b96:    4780        .G      BLX      r0
        0x08002b98:    7868        hx      LDRB     r0,[r5,#1]
        0x08002b9a:    4330        0C      ORRS     r0,r0,r6
        0x08002b9c:    7068        hp      STRB     r0,[r5,#1]
        0x08002b9e:    2001        .       MOVS     r0,#1
        0x08002ba0:    0581        ..      LSLS     r1,r0,#22
        0x08002ba2:    4a0b        .J      LDR      r2,[pc,#44] ; [0x8002bd0] = 0xe000e180
        0x08002ba4:    6011        .`      STR      r1,[r2,#0]
        0x08002ba6:    f3bf8f4f    ..O.    DSB      
        0x08002baa:    f3bf8f6f    ..o.    ISB      
        0x08002bae:    4909        .I      LDR      r1,[pc,#36] ; [0x8002bd4] = 0x4010344b
        0x08002bb0:    780a        .x      LDRB     r2,[r1,#0]
        0x08002bb2:    2320         #      MOVS     r3,#0x20
        0x08002bb4:    4313        .C      ORRS     r3,r3,r2
        0x08002bb6:    700b        .p      STRB     r3,[r1,#0]
        0x08002bb8:    794a        Jy      LDRB     r2,[r1,#5]
        0x08002bba:    4022        "@      ANDS     r2,r2,r4
        0x08002bbc:    714a        Jq      STRB     r2,[r1,#5]
        0x08002bbe:    4906        .I      LDR      r1,[pc,#24] ; [0x8002bd8] = 0x40103406
        0x08002bc0:    780a        .x      LDRB     r2,[r1,#0]
        0x08002bc2:    4302        .C      ORRS     r2,r2,r0
        0x08002bc4:    700a        .p      STRB     r2,[r1,#0]
        0x08002bc6:    e7fe        ..      B        0x8002bc6 ; lbd_isr + 74
    $d.78
    __arm_cp.39_0
        0x08002bc8:    40103842    B8.@    DCD    1074804802
    __arm_cp.39_1
        0x08002bcc:    20001824    $..     DCD    536877092
    __arm_cp.39_2
        0x08002bd0:    e000e180    ....    DCD    3758154112
    __arm_cp.39_3
        0x08002bd4:    4010344b    K4.@    DCD    1074803787
    __arm_cp.39_4
        0x08002bd8:    40103406    .4.@    DCD    1074803718
    $t.11
    main
        0x08002bdc:    f7fefe1c    ....    BL       clockInit ; 0x8001818
        0x08002be0:    f7fffb8e    ....    BL       hal_dualtimer_init ; 0x8002300
        0x08002be4:    f7fefcf0    ....    BL       clk_mcu_get ; 0x80015c8
        0x08002be8:    217d        }!      MOVS     r1,#0x7d
        0x08002bea:    00c9        ..      LSLS     r1,r1,#3
        0x08002bec:    f7fdfcb4    ....    BL       __aeabi_uidiv ; 0x8000558
        0x08002bf0:    1e40        @.      SUBS     r0,r0,#1
        0x08002bf2:    0e01        ..      LSRS     r1,r0,#24
        0x08002bf4:    d10d        ..      BNE      0x8002c12 ; main + 54
        0x08002bf6:    4917        .I      LDR      r1,[pc,#92] ; [0x8002c54] = 0xffffff
        0x08002bf8:    4a17        .J      LDR      r2,[pc,#92] ; [0x8002c58] = 0xe000e010
        0x08002bfa:    6050        P`      STR      r0,[r2,#4]
        0x08002bfc:    4817        .H      LDR      r0,[pc,#92] ; [0x8002c5c] = 0xe000ed20
        0x08002bfe:    6803        .h      LDR      r3,[r0,#0]
        0x08002c00:    400b        .@      ANDS     r3,r3,r1
        0x08002c02:    2103        .!      MOVS     r1,#3
        0x08002c04:    0789        ..      LSLS     r1,r1,#30
        0x08002c06:    1859        Y.      ADDS     r1,r3,r1
        0x08002c08:    6001        .`      STR      r1,[r0,#0]
        0x08002c0a:    2000        .       MOVS     r0,#0
        0x08002c0c:    6090        .`      STR      r0,[r2,#8]
        0x08002c0e:    2007        .       MOVS     r0,#7
        0x08002c10:    6010        .`      STR      r0,[r2,#0]
        0x08002c12:    2400        .$      MOVS     r4,#0
        0x08002c14:    4912        .I      LDR      r1,[pc,#72] ; [0x8002c60] = 0x20001574
        0x08002c16:    4620         F      MOV      r0,r4
        0x08002c18:    f7fffee0    ....    BL       hal_uart_init ; 0x80029dc
        0x08002c1c:    f7fffb9a    ....    BL       hal_fft_init ; 0x8002354
        0x08002c20:    f000fa76    ..v.    BL       radar_fmcw_cfg ; 0x8003110
        0x08002c24:    490f        .I      LDR      r1,[pc,#60] ; [0x8002c64] = 0x20001564
        0x08002c26:    4620         F      MOV      r0,r4
        0x08002c28:    f7fffb9e    ....    BL       hal_fft_set_config ; 0x8002368
        0x08002c2c:    4620         F      MOV      r0,r4
        0x08002c2e:    f000fb05    ....    BL       radar_frame_trigger_mode_set ; 0x800323c
        0x08002c32:    f7fffe8d    ....    BL       hal_radar_start ; 0x8002950
        0x08002c36:    480c        .H      LDR      r0,[pc,#48] ; [0x8002c68] = 0x5e38
        0x08002c38:    f000f96a    ..j.    BL       radar_cw_init ; 0x8002f10
        0x08002c3c:    a00b        ..      ADR      r0,{pc}+0x30 ; 0x8002c6c
        0x08002c3e:    a116        ..      ADR      r1,{pc}+0x5a ; 0x8002c98
        0x08002c40:    a218        ..      ADR      r2,{pc}+0x64 ; 0x8002ca4
        0x08002c42:    f7fdfb6f    ..o.    BL       __2printf ; 0x8000324
        0x08002c46:    481a        .H      LDR      r0,[pc,#104] ; [0x8002cb0] = 0x200017bc
        0x08002c48:    6801        .h      LDR      r1,[r0,#0]
        0x08002c4a:    428c        .B      CMP      r4,r1
        0x08002c4c:    d0fc        ..      BEQ      0x8002c48 ; main + 108
        0x08002c4e:    6804        .h      LDR      r4,[r0,#0]
        0x08002c50:    e7fa        ..      B        0x8002c48 ; main + 108
        0x08002c52:    46c0        .F      MOV      r8,r8
    $d.12
    __arm_cp.6_0
        0x08002c54:    00ffffff    ....    DCD    16777215
    __arm_cp.6_1
        0x08002c58:    e000e010    ....    DCD    3758153744
    __arm_cp.6_2
        0x08002c5c:    e000ed20     ...    DCD    3758157088
    __arm_cp.6_3
        0x08002c60:    20001574    t..     DCD    536876404
    __arm_cp.6_4
        0x08002c64:    20001564    d..     DCD    536876388
    __arm_cp.6_5
        0x08002c68:    00005e38    8^..    DCD    24120
        0x08002c6c:    74610a0d    ..at    DCD    1952516621
        0x08002c70:    30313432    2410    DCD    808530994
        0x08002c74:    5f776320     cw_    DCD    1601659680
        0x08002c78:    745f6672    rf_t    DCD    1952409202
        0x08002c7c:    20747365    est     DCD    544502629
        0x08002c80:    6f6d6564    demo    DCD    1869440356
        0x08002c84:    75622021    ! bu    DCD    1969365025
        0x08002c88:    20646c69    ild     DCD    543452265
        0x08002c8c:    253a7461    at:%    DCD    624587873
        0x08002c90:    73252073    s %s    DCD    1931812979
        0x08002c94:    00000a0d    ....    DCD    2573
        0x08002c98:    2072614d    Mar     DCD    544366925
        0x08002c9c:    32203732    27 2    DCD    840972082
        0x08002ca0:    00363230    026.    DCD    3551792
        0x08002ca4:    303a3131    11:0    DCD    809120049
        0x08002ca8:    32313a31    1:12    DCD    842086961
        0x08002cac:    00000000    ....    DCD    0
    __arm_cp.6_9
        0x08002cb0:    200017bc    ...     DCD    536876988
    $t.10
    pll_ana_clk_config
        0x08002cb4:    4770        pG      BX       lr
        0x08002cb6:    0000        ..      MOVS     r0,r0
    pmu_clk_dcdc_set
        0x08002cb8:    b570        p.      PUSH     {r4-r6,lr}
        0x08002cba:    4604        .F      MOV      r4,r0
        0x08002cbc:    4d15        .M      LDR      r5,[pc,#84] ; [0x8002d14] = 0x40103405
        0x08002cbe:    1f6e        n.      SUBS     r6,r5,#5
        0x08002cc0:    f001fa3c    ..<.    BL       xtal_freq_get ; 0x800413c
        0x08002cc4:    7831        1x      LDRB     r1,[r6,#0]
        0x08002cc6:    2208        ."      MOVS     r2,#8
        0x08002cc8:    430a        .C      ORRS     r2,r2,r1
        0x08002cca:    7032        2p      STRB     r2,[r6,#0]
        0x08002ccc:    1900        ..      ADDS     r0,r0,r4
        0x08002cce:    0840        @.      LSRS     r0,r0,#1
        0x08002cd0:    4621        !F      MOV      r1,r4
        0x08002cd2:    f7fdfc41    ..A.    BL       __aeabi_uidiv ; 0x8000558
        0x08002cd6:    7829        )x      LDRB     r1,[r5,#0]
        0x08002cd8:    2207        ."      MOVS     r2,#7
        0x08002cda:    400a        .@      ANDS     r2,r2,r1
        0x08002cdc:    00c0        ..      LSLS     r0,r0,#3
        0x08002cde:    1880        ..      ADDS     r0,r0,r2
        0x08002ce0:    3808        .8      SUBS     r0,r0,#8
        0x08002ce2:    7028        (p      STRB     r0,[r5,#0]
        0x08002ce4:    7828        (x      LDRB     r0,[r5,#0]
        0x08002ce6:    2102        .!      MOVS     r1,#2
        0x08002ce8:    4301        .C      ORRS     r1,r1,r0
        0x08002cea:    7029        )p      STRB     r1,[r5,#0]
        0x08002cec:    7828        (x      LDRB     r0,[r5,#0]
        0x08002cee:    21fd        .!      MOVS     r1,#0xfd
        0x08002cf0:    4001        .@      ANDS     r1,r1,r0
        0x08002cf2:    7029        )p      STRB     r1,[r5,#0]
        0x08002cf4:    4808        .H      LDR      r0,[pc,#32] ; [0x8002d18] = 0x40103457
        0x08002cf6:    78c1        .x      LDRB     r1,[r0,#3]
        0x08002cf8:    2218        ."      MOVS     r2,#0x18
        0x08002cfa:    430a        .C      ORRS     r2,r2,r1
        0x08002cfc:    70c2        .p      STRB     r2,[r0,#3]
        0x08002cfe:    78c1        .x      LDRB     r1,[r0,#3]
        0x08002d00:    2220         "      MOVS     r2,#0x20
        0x08002d02:    430a        .C      ORRS     r2,r2,r1
        0x08002d04:    70c2        .p      STRB     r2,[r0,#3]
        0x08002d06:    7801        .x      LDRB     r1,[r0,#0]
        0x08002d08:    22f8        ."      MOVS     r2,#0xf8
        0x08002d0a:    400a        .@      ANDS     r2,r2,r1
        0x08002d0c:    1d11        ..      ADDS     r1,r2,#4
        0x08002d0e:    7001        .p      STRB     r1,[r0,#0]
        0x08002d10:    bd70        p.      POP      {r4-r6,pc}
        0x08002d12:    46c0        .F      MOV      r8,r8
    $d.17
    __arm_cp.8_0
        0x08002d14:    40103405    .4.@    DCD    1074803717
    __arm_cp.8_1
        0x08002d18:    40103457    W4.@    DCD    1074803799
    $t.30
    pmu_mode_get
        0x08002d1c:    4819        .H      LDR      r0,[pc,#100] ; [0x8002d84] = 0x2000159c
        0x08002d1e:    7800        .x      LDRB     r0,[r0,#0]
        0x08002d20:    4770        pG      BX       lr
        0x08002d22:    46c0        .F      MOV      r8,r8
    pmu_mode_set
        0x08002d24:    b570        p.      PUSH     {r4-r6,lr}
        0x08002d26:    4605        .F      MOV      r5,r0
        0x08002d28:    4e16        .N      LDR      r6,[pc,#88] ; [0x8002d84] = 0x2000159c
        0x08002d2a:    7830        0x      LDRB     r0,[r6,#0]
        0x08002d2c:    2400        .$      MOVS     r4,#0
        0x08002d2e:    28ff        .(      CMP      r0,#0xff
        0x08002d30:    d126        &.      BNE      0x8002d80 ; pmu_mode_set + 92
        0x08002d32:    f7feff59    ..Y.    BL       efuse_read_pmu_mode ; 0x8001be8
        0x08002d36:    2d00        .-      CMP      r5,#0
        0x08002d38:    d003        ..      BEQ      0x8002d42 ; pmu_mode_set + 30
        0x08002d3a:    2800        .(      CMP      r0,#0
        0x08002d3c:    d101        ..      BNE      0x8002d42 ; pmu_mode_set + 30
        0x08002d3e:    2401        .$      MOVS     r4,#1
        0x08002d40:    e01e        ..      B        0x8002d80 ; pmu_mode_set + 92
        0x08002d42:    4811        .H      LDR      r0,[pc,#68] ; [0x8002d88] = 0x40103456
        0x08002d44:    2d01        .-      CMP      r5,#1
        0x08002d46:    d00f        ..      BEQ      0x8002d68 ; pmu_mode_set + 68
        0x08002d48:    2d00        .-      CMP      r5,#0
        0x08002d4a:    d118        ..      BNE      0x8002d7e ; pmu_mode_set + 90
        0x08002d4c:    7801        .x      LDRB     r1,[r0,#0]
        0x08002d4e:    221f        ."      MOVS     r2,#0x1f
        0x08002d50:    400a        .@      ANDS     r2,r2,r1
        0x08002d52:    7002        .p      STRB     r2,[r0,#0]
        0x08002d54:    7841        Ax      LDRB     r1,[r0,#1]
        0x08002d56:    220f        ."      MOVS     r2,#0xf
        0x08002d58:    400a        .@      ANDS     r2,r2,r1
        0x08002d5a:    32b0        .2      ADDS     r2,r2,#0xb0
        0x08002d5c:    7042        Bp      STRB     r2,[r0,#1]
        0x08002d5e:    213a        :!      MOVS     r1,#0x3a
        0x08002d60:    7081        .p      STRB     r1,[r0,#2]
        0x08002d62:    2122        "!      MOVS     r1,#0x22
        0x08002d64:    70c1        .p      STRB     r1,[r0,#3]
        0x08002d66:    e004        ..      B        0x8002d72 ; pmu_mode_set + 78
        0x08002d68:    7841        Ax      LDRB     r1,[r0,#1]
        0x08002d6a:    220f        ."      MOVS     r2,#0xf
        0x08002d6c:    400a        .@      ANDS     r2,r2,r1
        0x08002d6e:    32e0        .2      ADDS     r2,r2,#0xe0
        0x08002d70:    7042        Bp      STRB     r2,[r0,#1]
        0x08002d72:    210b        .!      MOVS     r1,#0xb
        0x08002d74:    7141        Aq      STRB     r1,[r0,#5]
        0x08002d76:    2120         !      MOVS     r1,#0x20
        0x08002d78:    7181        .q      STRB     r1,[r0,#6]
        0x08002d7a:    216b        k!      MOVS     r1,#0x6b
        0x08002d7c:    71c1        .q      STRB     r1,[r0,#7]
        0x08002d7e:    7035        5p      STRB     r5,[r6,#0]
        0x08002d80:    4620         F      MOV      r0,r4
        0x08002d82:    bd70        p.      POP      {r4-r6,pc}
    $d.29
    __arm_cp.14_0
        0x08002d84:    2000159c    ...     DCD    536876444
    __arm_cp.14_1
        0x08002d88:    40103456    V4.@    DCD    1074803798
    $t.12
    pmu_rf_pwr_off
        0x08002d8c:    4805        .H      LDR      r0,[pc,#20] ; [0x8002da4] = 0x40103468
        0x08002d8e:    7801        .x      LDRB     r1,[r0,#0]
        0x08002d90:    227f        ."      MOVS     r2,#0x7f
        0x08002d92:    400a        .@      ANDS     r2,r2,r1
        0x08002d94:    7002        .p      STRB     r2,[r0,#0]
        0x08002d96:    4770        pG      BX       lr
    pmu_rf_pwr_on
        0x08002d98:    4802        .H      LDR      r0,[pc,#8] ; [0x8002da4] = 0x40103468
        0x08002d9a:    7801        .x      LDRB     r1,[r0,#0]
        0x08002d9c:    2280        ."      MOVS     r2,#0x80
        0x08002d9e:    430a        .C      ORRS     r2,r2,r1
        0x08002da0:    7002        .p      STRB     r2,[r0,#0]
        0x08002da2:    4770        pG      BX       lr
    $d.11
    __arm_cp.5_0
        0x08002da4:    40103468    h4.@    DCD    1074803816
    $t.67
    pmu_set_dig_vcore
        0x08002da8:    2107        .!      MOVS     r1,#7
        0x08002daa:    4001        .@      ANDS     r1,r1,r0
        0x08002dac:    4803        .H      LDR      r0,[pc,#12] ; [0x8002dbc] = 0x40103450
        0x08002dae:    7802        .x      LDRB     r2,[r0,#0]
        0x08002db0:    23f8        .#      MOVS     r3,#0xf8
        0x08002db2:    4013        .@      ANDS     r3,r3,r2
        0x08002db4:    1859        Y.      ADDS     r1,r3,r1
        0x08002db6:    7001        .p      STRB     r1,[r0,#0]
        0x08002db8:    4770        pG      BX       lr
        0x08002dba:    46c0        .F      MOV      r8,r8
    $d.68
    __arm_cp.34_0
        0x08002dbc:    40103450    P4.@    DCD    1074803792
    $t.85
    pmu_version_id_get
        0x08002dc0:    4801        .H      LDR      r0,[pc,#4] ; [0x8002dc8] = 0x4010346d
        0x08002dc2:    7800        .x      LDRB     r0,[r0,#0]
        0x08002dc4:    4770        pG      BX       lr
        0x08002dc6:    46c0        .F      MOV      r8,r8
    $d.86
    __arm_cp.43_0
        0x08002dc8:    4010346d    m4.@    DCD    1074803821
    $t.56
    radar_chirp_num_get
        0x08002dcc:    0140        @.      LSLS     r0,r0,#5
        0x08002dce:    4908        .I      LDR      r1,[pc,#32] ; [0x8002df0] = 0x40012804
        0x08002dd0:    5840        @X      LDR      r0,[r0,r1]
        0x08002dd2:    b280        ..      UXTH     r0,r0
        0x08002dd4:    1c40        @.      ADDS     r0,r0,#1
        0x08002dd6:    4770        pG      BX       lr
    radar_chirp_num_set
        0x08002dd8:    b510        ..      PUSH     {r4,lr}
        0x08002dda:    0140        @.      LSLS     r0,r0,#5
        0x08002ddc:    4a04        .J      LDR      r2,[pc,#16] ; [0x8002df0] = 0x40012804
        0x08002dde:    5883        .X      LDR      r3,[r0,r2]
        0x08002de0:    4c46        FL      LDR      r4,[pc,#280] ; [0x8002efc] = 0xffff0000
        0x08002de2:    401c        .@      ANDS     r4,r4,r3
        0x08002de4:    1e49        I.      SUBS     r1,r1,#1
        0x08002de6:    b289        ..      UXTH     r1,r1
        0x08002de8:    1861        a.      ADDS     r1,r4,r1
        0x08002dea:    5081        .P      STR      r1,[r0,r2]
        0x08002dec:    bd10        ..      POP      {r4,pc}
        0x08002dee:    46c0        .F      MOV      r8,r8
    $d.59
    __arm_cp.29_0
        0x08002df0:    40012804    .(.@    DCD    1073817604
    $t.0
    radar_chirp_profile_config
        0x08002df4:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08002df6:    b08b        ..      SUB      sp,sp,#0x2c
        0x08002df8:    460e        .F      MOV      r6,r1
        0x08002dfa:    9001        ..      STR      r0,[sp,#4]
        0x08002dfc:    680c        .h      LDR      r4,[r1,#0]
        0x08002dfe:    6848        Hh      LDR      r0,[r1,#4]
        0x08002e00:    9005        ..      STR      r0,[sp,#0x14]
        0x08002e02:    6888        .h      LDR      r0,[r1,#8]
        0x08002e04:    9002        ..      STR      r0,[sp,#8]
        0x08002e06:    68cd        .h      LDR      r5,[r1,#0xc]
        0x08002e08:    6908        .i      LDR      r0,[r1,#0x10]
        0x08002e0a:    9503        ..      STR      r5,[sp,#0xc]
        0x08002e0c:    9004        ..      STR      r0,[sp,#0x10]
        0x08002e0e:    4345        EC      MULS     r5,r0,r5
        0x08002e10:    6a09        .j      LDR      r1,[r1,#0x20]
        0x08002e12:    6a70        pj      LDR      r0,[r6,#0x24]
        0x08002e14:    6ab7        .j      LDR      r7,[r6,#0x28]
        0x08002e16:    69b2        .i      LDR      r2,[r6,#0x18]
        0x08002e18:    2300        .#      MOVS     r3,#0
        0x08002e1a:    42a7        .B      CMP      r7,r4
        0x08002e1c:    9009        ..      STR      r0,[sp,#0x24]
        0x08002e1e:    9108        ..      STR      r1,[sp,#0x20]
        0x08002e20:    9207        ..      STR      r2,[sp,#0x1c]
        0x08002e22:    d916        ..      BLS      0x8002e52 ; radar_chirp_profile_config + 94
        0x08002e24:    6af0        .j      LDR      r0,[r6,#0x2c]
        0x08002e26:    9006        ..      STR      r0,[sp,#0x18]
        0x08002e28:    207d        }       MOVS     r0,#0x7d
        0x08002e2a:    00c1        ..      LSLS     r1,r0,#3
        0x08002e2c:    4628        (F      MOV      r0,r5
        0x08002e2e:    930a        ..      STR      r3,[sp,#0x28]
        0x08002e30:    f7fdfb92    ....    BL       __aeabi_uidiv ; 0x8000558
        0x08002e34:    9b0a        ..      LDR      r3,[sp,#0x28]
        0x08002e36:    1900        ..      ADDS     r0,r0,r4
        0x08002e38:    4287        .B      CMP      r7,r0
        0x08002e3a:    4619        .F      MOV      r1,r3
        0x08002e3c:    463a        :F      MOV      r2,r7
        0x08002e3e:    d80a        ..      BHI      0x8002e56 ; radar_chirp_profile_config + 98
        0x08002e40:    9906        ..      LDR      r1,[sp,#0x18]
        0x08002e42:    2900        .)      CMP      r1,#0
        0x08002e44:    d002        ..      BEQ      0x8002e4c ; radar_chirp_profile_config + 88
        0x08002e46:    0408        ..      LSLS     r0,r1,#16
        0x08002e48:    49f8        .I      LDR      r1,[pc,#992] ; [0x800322c] = 0xffff0000
        0x08002e4a:    1841        A.      ADDS     r1,r0,r1
        0x08002e4c:    0090        ..      LSLS     r0,r2,#2
        0x08002e4e:    1c43        C.      ADDS     r3,r0,#1
        0x08002e50:    e001        ..      B        0x8002e56 ; radar_chirp_profile_config + 98
        0x08002e52:    4619        .F      MOV      r1,r3
        0x08002e54:    463a        :F      MOV      r2,r7
        0x08002e56:    7d30        0}      LDRB     r0,[r6,#0x14]
        0x08002e58:    4f29        )O      LDR      r7,[pc,#164] ; [0x8002f00] = 0x1388
        0x08002e5a:    2800        .(      CMP      r0,#0
        0x08002e5c:    930a        ..      STR      r3,[sp,#0x28]
        0x08002e5e:    9106        ..      STR      r1,[sp,#0x18]
        0x08002e60:    d00d        ..      BEQ      0x8002e7e ; radar_chirp_profile_config + 138
        0x08002e62:    207d        }       MOVS     r0,#0x7d
        0x08002e64:    00c1        ..      LSLS     r1,r0,#3
        0x08002e66:    2b00        .+      CMP      r3,#0
        0x08002e68:    d001        ..      BEQ      0x8002e6e ; radar_chirp_profile_config + 122
        0x08002e6a:    1b15        ..      SUBS     r5,r2,r4
        0x08002e6c:    434d        MC      MULS     r5,r1,r5
        0x08002e6e:    006a        j.      LSLS     r2,r5,#1
        0x08002e70:    0080        ..      LSLS     r0,r0,#2
        0x08002e72:    1810        ..      ADDS     r0,r2,r0
        0x08002e74:    f7fdfb70    ..p.    BL       __aeabi_uidiv ; 0x8000558
        0x08002e78:    0040        @.      LSLS     r0,r0,#1
        0x08002e7a:    1c45        E.      ADDS     r5,r0,#1
        0x08002e7c:    e009        ..      B        0x8002e92 ; radar_chirp_profile_config + 158
        0x08002e7e:    200d        .       MOVS     r0,#0xd
        0x08002e80:    0200        ..      LSLS     r0,r0,#8
        0x08002e82:    69f1        .i      LDR      r1,[r6,#0x1c]
        0x08002e84:    4341        AC      MULS     r1,r0,r1
        0x08002e86:    19c8        ..      ADDS     r0,r1,r7
        0x08002e88:    491e        .I      LDR      r1,[pc,#120] ; [0x8002f04] = 0x2710
        0x08002e8a:    f7fdfb65    ..e.    BL       __aeabi_uidiv ; 0x8000558
        0x08002e8e:    4d1e        .M      LDR      r5,[pc,#120] ; [0x8002f08] = 0x7fffe
        0x08002e90:    4005        .@      ANDS     r5,r5,r0
        0x08002e92:    9b03        ..      LDR      r3,[sp,#0xc]
        0x08002e94:    9e02        ..      LDR      r6,[sp,#8]
        0x08002e96:    9801        ..      LDR      r0,[sp,#4]
        0x08002e98:    0140        @.      LSLS     r0,r0,#5
        0x08002e9a:    0421        !.      LSLS     r1,r4,#16
        0x08002e9c:    4a1b        .J      LDR      r2,[pc,#108] ; [0x8002f0c] = 0x40012800
        0x08002e9e:    5081        .P      STR      r1,[r0,r2]
        0x08002ea0:    1884        ..      ADDS     r4,r0,r2
        0x08002ea2:    0430        0.      LSLS     r0,r6,#16
        0x08002ea4:    4ee1        .N      LDR      r6,[pc,#900] ; [0x800322c] = 0xffff0000
        0x08002ea6:    1980        ..      ADDS     r0,r0,r6
        0x08002ea8:    9905        ..      LDR      r1,[sp,#0x14]
        0x08002eaa:    1e49        I.      SUBS     r1,r1,#1
        0x08002eac:    b289        ..      UXTH     r1,r1
        0x08002eae:    4301        .C      ORRS     r1,r1,r0
        0x08002eb0:    6061        a`      STR      r1,[r4,#4]
        0x08002eb2:    200d        .       MOVS     r0,#0xd
        0x08002eb4:    0300        ..      LSLS     r0,r0,#12
        0x08002eb6:    4358        XC      MULS     r0,r3,r0
        0x08002eb8:    19c0        ..      ADDS     r0,r0,r7
        0x08002eba:    4912        .I      LDR      r1,[pc,#72] ; [0x8002f04] = 0x2710
        0x08002ebc:    f7fdfb4c    ..L.    BL       __aeabi_uidiv ; 0x8000558
        0x08002ec0:    9904        ..      LDR      r1,[sp,#0x10]
        0x08002ec2:    0409        ..      LSLS     r1,r1,#16
        0x08002ec4:    1989        ..      ADDS     r1,r1,r6
        0x08002ec6:    b280        ..      UXTH     r0,r0
        0x08002ec8:    4308        .C      ORRS     r0,r0,r1
        0x08002eca:    60a0        .`      STR      r0,[r4,#8]
        0x08002ecc:    0428        (.      LSLS     r0,r5,#16
        0x08002ece:    9907        ..      LDR      r1,[sp,#0x1c]
        0x08002ed0:    1e49        I.      SUBS     r1,r1,#1
        0x08002ed2:    b289        ..      UXTH     r1,r1
        0x08002ed4:    1840        @.      ADDS     r0,r0,r1
        0x08002ed6:    60e0        .`      STR      r0,[r4,#0xc]
        0x08002ed8:    9808        ..      LDR      r0,[sp,#0x20]
        0x08002eda:    1e40        @.      SUBS     r0,r0,#1
        0x08002edc:    b280        ..      UXTH     r0,r0
        0x08002ede:    6120         a      STR      r0,[r4,#0x10]
        0x08002ee0:    20ff        .       MOVS     r0,#0xff
        0x08002ee2:    0600        ..      LSLS     r0,r0,#24
        0x08002ee4:    9909        ..      LDR      r1,[sp,#0x24]
        0x08002ee6:    4381        .C      BICS     r1,r1,r0
        0x08002ee8:    6161        aa      STR      r1,[r4,#0x14]
        0x08002eea:    2000        .       MOVS     r0,#0
        0x08002eec:    61a0        .a      STR      r0,[r4,#0x18]
        0x08002eee:    980a        ..      LDR      r0,[sp,#0x28]
        0x08002ef0:    b280        ..      UXTH     r0,r0
        0x08002ef2:    9906        ..      LDR      r1,[sp,#0x18]
        0x08002ef4:    4308        .C      ORRS     r0,r0,r1
        0x08002ef6:    61e0        .a      STR      r0,[r4,#0x1c]
        0x08002ef8:    b00b        ..      ADD      sp,sp,#0x2c
        0x08002efa:    bdf0        ..      POP      {r4-r7,pc}
    $d.1
    __arm_cp.0_0
        0x08002efc:    ffff0000    ....    DCD    4294901760
    __arm_cp.0_1
        0x08002f00:    00001388    ....    DCD    5000
    __arm_cp.0_2
        0x08002f04:    00002710    .'..    DCD    10000
    __arm_cp.0_3
        0x08002f08:    0007fffe    ....    DCD    524286
    __arm_cp.0_4
        0x08002f0c:    40012800    .(.@    DCD    1073817600
    $t.60
    radar_cw_init
        0x08002f10:    b580        ..      PUSH     {r7,lr}
        0x08002f12:    490a        .I      LDR      r1,[pc,#40] ; [0x8002f3c] = 0x40012088
        0x08002f14:    680a        .h      LDR      r2,[r1,#0]
        0x08002f16:    0400        ..      LSLS     r0,r0,#16
        0x08002f18:    6008        .`      STR      r0,[r1,#0]
        0x08002f1a:    48cd        .H      LDR      r0,[pc,#820] ; [0x8003250] = 0x40012004
        0x08002f1c:    6801        .h      LDR      r1,[r0,#0]
        0x08002f1e:    2220         "      MOVS     r2,#0x20
        0x08002f20:    4391        .C      BICS     r1,r1,r2
        0x08002f22:    6001        .`      STR      r1,[r0,#0]
        0x08002f24:    6801        .h      LDR      r1,[r0,#0]
        0x08002f26:    2240        @"      MOVS     r2,#0x40
        0x08002f28:    4391        .C      BICS     r1,r1,r2
        0x08002f2a:    6001        .`      STR      r1,[r0,#0]
        0x08002f2c:    6801        .h      LDR      r1,[r0,#0]
        0x08002f2e:    4311        .C      ORRS     r1,r1,r2
        0x08002f30:    6001        .`      STR      r1,[r0,#0]
        0x08002f32:    f000feff    ....    BL       radar_tx_pa_force_on ; 0x8003d34
        0x08002f36:    2000        .       MOVS     r0,#0
        0x08002f38:    bd80        ..      POP      {r7,pc}
        0x08002f3a:    46c0        .F      MOV      r8,r8
    $d.61
    __arm_cp.30_0
        0x08002f3c:    40012088    . .@    DCD    1073815688
    $t.68
    radar_dcoc_set
        0x08002f40:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x08002f42:    4a0b        .J      LDR      r2,[pc,#44] ; [0x8002f70] = 0x40103048
        0x08002f44:    7813        .x      LDRB     r3,[r2,#0]
        0x08002f46:    2408        .$      MOVS     r4,#8
        0x08002f48:    431c        .C      ORRS     r4,r4,r3
        0x08002f4a:    7014        .p      STRB     r4,[r2,#0]
        0x08002f4c:    233f        ?#      MOVS     r3,#0x3f
        0x08002f4e:    4018        .@      ANDS     r0,r0,r3
        0x08002f50:    7854        Tx      LDRB     r4,[r2,#1]
        0x08002f52:    25c0        .%      MOVS     r5,#0xc0
        0x08002f54:    402c        ,@      ANDS     r4,r4,r5
        0x08002f56:    1820         .      ADDS     r0,r4,r0
        0x08002f58:    7050        Pp      STRB     r0,[r2,#1]
        0x08002f5a:    7850        Px      LDRB     r0,[r2,#1]
        0x08002f5c:    2440        @$      MOVS     r4,#0x40
        0x08002f5e:    4304        .C      ORRS     r4,r4,r0
        0x08002f60:    7054        Tp      STRB     r4,[r2,#1]
        0x08002f62:    4019        .@      ANDS     r1,r1,r3
        0x08002f64:    7890        .x      LDRB     r0,[r2,#2]
        0x08002f66:    4028        (@      ANDS     r0,r0,r5
        0x08002f68:    1840        @.      ADDS     r0,r0,r1
        0x08002f6a:    7090        .p      STRB     r0,[r2,#2]
        0x08002f6c:    bdb0        ..      POP      {r4,r5,r7,pc}
        0x08002f6e:    46c0        .F      MOV      r8,r8
    $d.69
    __arm_cp.34_0
        0x08002f70:    40103048    H0.@    DCD    1074802760
    $t.52
    radar_deinit
        0x08002f74:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08002f76:    b083        ..      SUB      sp,sp,#0xc
        0x08002f78:    9002        ..      STR      r0,[sp,#8]
        0x08002f7a:    f000ff0b    ....    BL       radar_tx_pa_off ; 0x8003d94
        0x08002f7e:    4d32        2M      LDR      r5,[pc,#200] ; [0x8003048] = 0x40103020
        0x08002f80:    7ae8        .z      LDRB     r0,[r5,#0xb]
        0x08002f82:    21bb        .!      MOVS     r1,#0xbb
        0x08002f84:    4001        .@      ANDS     r1,r1,r0
        0x08002f86:    72e9        .r      STRB     r1,[r5,#0xb]
        0x08002f88:    7c68        h|      LDRB     r0,[r5,#0x11]
        0x08002f8a:    21ef        .!      MOVS     r1,#0xef
        0x08002f8c:    4001        .@      ANDS     r1,r1,r0
        0x08002f8e:    7469        it      STRB     r1,[r5,#0x11]
        0x08002f90:    7f28        (.      LDRB     r0,[r5,#0x1c]
        0x08002f92:    21de        .!      MOVS     r1,#0xde
        0x08002f94:    9101        ..      STR      r1,[sp,#4]
        0x08002f96:    4008        .@      ANDS     r0,r0,r1
        0x08002f98:    7728        (w      STRB     r0,[r5,#0x1c]
        0x08002f9a:    7fa8        ..      LDRB     r0,[r5,#0x1e]
        0x08002f9c:    26fe        .&      MOVS     r6,#0xfe
        0x08002f9e:    4030        0@      ANDS     r0,r0,r6
        0x08002fa0:    77a8        .w      STRB     r0,[r5,#0x1e]
        0x08002fa2:    482a        *H      LDR      r0,[pc,#168] ; [0x800304c] = 0x40103041
        0x08002fa4:    7801        .x      LDRB     r1,[r0,#0]
        0x08002fa6:    227f        ."      MOVS     r2,#0x7f
        0x08002fa8:    400a        .@      ANDS     r2,r2,r1
        0x08002faa:    7002        .p      STRB     r2,[r0,#0]
        0x08002fac:    7841        Ax      LDRB     r1,[r0,#1]
        0x08002fae:    4031        1@      ANDS     r1,r1,r6
        0x08002fb0:    7041        Ap      STRB     r1,[r0,#1]
        0x08002fb2:    4c27        'L      LDR      r4,[pc,#156] ; [0x8003050] = 0x40103000
        0x08002fb4:    7f20         .      LDRB     r0,[r4,#0x1c]
        0x08002fb6:    4030        0@      ANDS     r0,r0,r6
        0x08002fb8:    7720         w      STRB     r0,[r4,#0x1c]
        0x08002fba:    7f60        `.      LDRB     r0,[r4,#0x1d]
        0x08002fbc:    21df        .!      MOVS     r1,#0xdf
        0x08002fbe:    4001        .@      ANDS     r1,r1,r0
        0x08002fc0:    7761        aw      STRB     r1,[r4,#0x1d]
        0x08002fc2:    7fa0        ..      LDRB     r0,[r4,#0x1e]
        0x08002fc4:    27bf        .'      MOVS     r7,#0xbf
        0x08002fc6:    4038        8@      ANDS     r0,r0,r7
        0x08002fc8:    77a0        .w      STRB     r0,[r4,#0x1e]
        0x08002fca:    7f20         .      LDRB     r0,[r4,#0x1c]
        0x08002fcc:    218f        .!      MOVS     r1,#0x8f
        0x08002fce:    4001        .@      ANDS     r1,r1,r0
        0x08002fd0:    3120         1      ADDS     r1,r1,#0x20
        0x08002fd2:    7721        !w      STRB     r1,[r4,#0x1c]
        0x08002fd4:    7f28        (.      LDRB     r0,[r5,#0x1c]
        0x08002fd6:    4038        8@      ANDS     r0,r0,r7
        0x08002fd8:    7728        (w      STRB     r0,[r5,#0x1c]
        0x08002fda:    7921        !y      LDRB     r1,[r4,#4]
        0x08002fdc:    20f8        .       MOVS     r0,#0xf8
        0x08002fde:    4001        .@      ANDS     r1,r1,r0
        0x08002fe0:    7121        !q      STRB     r1,[r4,#4]
        0x08002fe2:    7b21        !{      LDRB     r1,[r4,#0xc]
        0x08002fe4:    4031        1@      ANDS     r1,r1,r6
        0x08002fe6:    7321        !s      STRB     r1,[r4,#0xc]
        0x08002fe8:    9902        ..      LDR      r1,[sp,#8]
        0x08002fea:    2901        .)      CMP      r1,#1
        0x08002fec:    d105        ..      BNE      0x8002ffa ; radar_deinit + 134
        0x08002fee:    7821        !x      LDRB     r1,[r4,#0]
        0x08002ff0:    4001        .@      ANDS     r1,r1,r0
        0x08002ff2:    7021        !p      STRB     r1,[r4,#0]
        0x08002ff4:    7a20         z      LDRB     r0,[r4,#8]
        0x08002ff6:    4030        0@      ANDS     r0,r0,r6
        0x08002ff8:    7220         r      STRB     r0,[r4,#8]
        0x08002ffa:    f7fffec7    ....    BL       pmu_rf_pwr_off ; 0x8002d8c
        0x08002ffe:    7ba8        .{      LDRB     r0,[r5,#0xe]
        0x08003000:    4038        8@      ANDS     r0,r0,r7
        0x08003002:    73a8        .s      STRB     r0,[r5,#0xe]
        0x08003004:    7be8        .{      LDRB     r0,[r5,#0xf]
        0x08003006:    21f7        .!      MOVS     r1,#0xf7
        0x08003008:    4008        .@      ANDS     r0,r0,r1
        0x0800300a:    73e8        .s      STRB     r0,[r5,#0xf]
        0x0800300c:    7c28        (|      LDRB     r0,[r5,#0x10]
        0x0800300e:    9a01        ..      LDR      r2,[sp,#4]
        0x08003010:    4010        .@      ANDS     r0,r0,r2
        0x08003012:    7428        (t      STRB     r0,[r5,#0x10]
        0x08003014:    7c68        h|      LDRB     r0,[r5,#0x11]
        0x08003016:    4008        .@      ANDS     r0,r0,r1
        0x08003018:    7468        ht      STRB     r0,[r5,#0x11]
        0x0800301a:    7fe0        ..      LDRB     r0,[r4,#0x1f]
        0x0800301c:    211f        .!      MOVS     r1,#0x1f
        0x0800301e:    4001        .@      ANDS     r1,r1,r0
        0x08003020:    77e1        .w      STRB     r1,[r4,#0x1f]
        0x08003022:    7928        (y      LDRB     r0,[r5,#4]
        0x08003024:    21fd        .!      MOVS     r1,#0xfd
        0x08003026:    4001        .@      ANDS     r1,r1,r0
        0x08003028:    7129        )q      STRB     r1,[r5,#4]
        0x0800302a:    9802        ..      LDR      r0,[sp,#8]
        0x0800302c:    f000ff00    ....    BL       rf_ldo_sdm_en_clear ; 0x8003e30
        0x08003030:    7828        (x      LDRB     r0,[r5,#0]
        0x08003032:    4030        0@      ANDS     r0,r0,r6
        0x08003034:    7028        (p      STRB     r0,[r5,#0]
        0x08003036:    78a8        .x      LDRB     r0,[r5,#2]
        0x08003038:    4030        0@      ANDS     r0,r0,r6
        0x0800303a:    70a8        .p      STRB     r0,[r5,#2]
        0x0800303c:    7928        (y      LDRB     r0,[r5,#4]
        0x0800303e:    4030        0@      ANDS     r0,r0,r6
        0x08003040:    7128        (q      STRB     r0,[r5,#4]
        0x08003042:    b003        ..      ADD      sp,sp,#0xc
        0x08003044:    bdf0        ..      POP      {r4-r7,pc}
        0x08003046:    46c0        .F      MOV      r8,r8
    $d.53
    __arm_cp.26_0
        0x08003048:    40103020     0.@    DCD    1074802720
    __arm_cp.26_1
        0x0800304c:    40103041    A0.@    DCD    1074802753
    __arm_cp.26_2
        0x08003050:    40103000    .0.@    DCD    1074802688
    $t.44
    radar_faston_time_set
        0x08003054:    21ff        .!      MOVS     r1,#0xff
        0x08003056:    0409        ..      LSLS     r1,r1,#16
        0x08003058:    4a03        .J      LDR      r2,[pc,#12] ; [0x8003068] = 0x40012060
        0x0800305a:    6813        .h      LDR      r3,[r2,#0]
        0x0800305c:    438b        .C      BICS     r3,r3,r1
        0x0800305e:    0400        ..      LSLS     r0,r0,#16
        0x08003060:    1818        ..      ADDS     r0,r3,r0
        0x08003062:    6010        .`      STR      r0,[r2,#0]
        0x08003064:    4770        pG      BX       lr
        0x08003066:    46c0        .F      MOV      r8,r8
    $d.45
    __arm_cp.22_0
        0x08003068:    40012060    ` .@    DCD    1073815648
    $t.0
    radar_filter_cfg
        0x0800306c:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x0800306e:    4604        .F      MOV      r4,r0
        0x08003070:    7800        .x      LDRB     r0,[r0,#0]
        0x08003072:    2501        .%      MOVS     r5,#1
        0x08003074:    2800        .(      CMP      r0,#0
        0x08003076:    4628        (F      MOV      r0,r5
        0x08003078:    d103        ..      BNE      0x8003082 ; radar_filter_cfg + 22
        0x0800307a:    f000fd65    ..e.    BL       radar_rx_ch_get ; 0x8003b48
        0x0800307e:    1e41        A.      SUBS     r1,r0,#1
        0x08003080:    4188        .A      SBCS     r0,r0,r1
        0x08003082:    4913        .I      LDR      r1,[pc,#76] ; [0x80030d0] = 0x40013000
        0x08003084:    680a        .h      LDR      r2,[r1,#0]
        0x08003086:    230c        .#      MOVS     r3,#0xc
        0x08003088:    4013        .@      ANDS     r3,r3,r2
        0x0800308a:    1818        ..      ADDS     r0,r3,r0
        0x0800308c:    7862        bx      LDRB     r2,[r4,#1]
        0x0800308e:    07d2        ..      LSLS     r2,r2,#31
        0x08003090:    0f92        ..      LSRS     r2,r2,#30
        0x08003092:    1880        ..      ADDS     r0,r0,r2
        0x08003094:    78a2        .x      LDRB     r2,[r4,#2]
        0x08003096:    0112        ..      LSLS     r2,r2,#4
        0x08003098:    1880        ..      ADDS     r0,r0,r2
        0x0800309a:    78e2        .x      LDRB     r2,[r4,#3]
        0x0800309c:    0312        ..      LSLS     r2,r2,#12
        0x0800309e:    1880        ..      ADDS     r0,r0,r2
        0x080030a0:    88a2        ..      LDRH     r2,[r4,#4]
        0x080030a2:    1e52        R.      SUBS     r2,r2,#1
        0x080030a4:    0592        ..      LSLS     r2,r2,#22
        0x080030a6:    0892        ..      LSRS     r2,r2,#2
        0x080030a8:    1880        ..      ADDS     r0,r0,r2
        0x080030aa:    79a2        .y      LDRB     r2,[r4,#6]
        0x080030ac:    07d2        ..      LSLS     r2,r2,#31
        0x080030ae:    0852        R.      LSRS     r2,r2,#1
        0x080030b0:    1880        ..      ADDS     r0,r0,r2
        0x080030b2:    79e2        .y      LDRB     r2,[r4,#7]
        0x080030b4:    07d2        ..      LSLS     r2,r2,#31
        0x080030b6:    4302        .C      ORRS     r2,r2,r0
        0x080030b8:    600a        .`      STR      r2,[r1,#0]
        0x080030ba:    04e8        ..      LSLS     r0,r5,#19
        0x080030bc:    690a        .i      LDR      r2,[r1,#0x10]
        0x080030be:    4302        .C      ORRS     r2,r2,r0
        0x080030c0:    610a        .a      STR      r2,[r1,#0x10]
        0x080030c2:    bdb0        ..      POP      {r4,r5,r7,pc}
    radar_filter_chirp_size_get
        0x080030c4:    4802        .H      LDR      r0,[pc,#8] ; [0x80030d0] = 0x40013000
        0x080030c6:    6800        .h      LDR      r0,[r0,#0]
        0x080030c8:    0080        ..      LSLS     r0,r0,#2
        0x080030ca:    0d80        ..      LSRS     r0,r0,#22
        0x080030cc:    1c40        @.      ADDS     r0,r0,#1
        0x080030ce:    4770        pG      BX       lr
    $d.3
    __arm_cp.1_0
        0x080030d0:    40013000    .0.@    DCD    1073819648
    $t.10
    radar_filter_dma_cfg
        0x080030d4:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x080030d6:    4604        .F      MOV      r4,r0
        0x080030d8:    2001        .       MOVS     r0,#1
        0x080030da:    0485        ..      LSLS     r5,r0,#18
        0x080030dc:    78a0        .x      LDRB     r0,[r4,#2]
        0x080030de:    2800        .(      CMP      r0,#0
        0x080030e0:    d104        ..      BNE      0x80030ec ; radar_filter_dma_cfg + 24
        0x080030e2:    f000fd31    ..1.    BL       radar_rx_ch_get ; 0x8003b48
        0x080030e6:    2800        .(      CMP      r0,#0
        0x080030e8:    d100        ..      BNE      0x80030ec ; radar_filter_dma_cfg + 24
        0x080030ea:    4605        .F      MOV      r5,r0
        0x080030ec:    2007        .       MOVS     r0,#7
        0x080030ee:    0400        ..      LSLS     r0,r0,#16
        0x080030f0:    4906        .I      LDR      r1,[pc,#24] ; [0x800310c] = 0x40013010
        0x080030f2:    680a        .h      LDR      r2,[r1,#0]
        0x080030f4:    4382        .C      BICS     r2,r2,r0
        0x080030f6:    432a        *C      ORRS     r2,r2,r5
        0x080030f8:    7820         x      LDRB     r0,[r4,#0]
        0x080030fa:    07c0        ..      LSLS     r0,r0,#31
        0x080030fc:    0bc0        ..      LSRS     r0,r0,#15
        0x080030fe:    4310        .C      ORRS     r0,r0,r2
        0x08003100:    7862        bx      LDRB     r2,[r4,#1]
        0x08003102:    07d2        ..      LSLS     r2,r2,#31
        0x08003104:    0b92        ..      LSRS     r2,r2,#14
        0x08003106:    4302        .C      ORRS     r2,r2,r0
        0x08003108:    600a        .`      STR      r2,[r1,#0]
        0x0800310a:    bdb0        ..      POP      {r4,r5,r7,pc}
    $d.11
    __arm_cp.5_0
        0x0800310c:    40013010    .0.@    DCD    1073819664
    $t.0
    radar_fmcw_cfg
        0x08003110:    b510        ..      PUSH     {r4,lr}
        0x08003112:    b0ec        ..      SUB      sp,sp,#0x1b0
        0x08003114:    206b        k       MOVS     r0,#0x6b
        0x08003116:    0082        ..      LSLS     r2,r0,#2
        0x08003118:    ac01        ..      ADD      r4,sp,#4
        0x0800311a:    4909        .I      LDR      r1,[pc,#36] ; [0x8003140] = 0x800420c
        0x0800311c:    4620         F      MOV      r0,r4
        0x0800311e:    f7fdf8b1    ....    BL       __aeabi_memcpy4 ; 0x8000284
        0x08003122:    2100        .!      MOVS     r1,#0
        0x08003124:    4620         F      MOV      r0,r4
        0x08003126:    f7fffac5    ....    BL       hal_radar_init ; 0x80026b4
        0x0800312a:    2800        .(      CMP      r0,#0
        0x0800312c:    d002        ..      BEQ      0x8003134 ; radar_fmcw_cfg + 36
        0x0800312e:    a005        ..      ADR      r0,{pc}+0x16 ; 0x8003144
        0x08003130:    f7fdf99c    ....    BL       puts ; 0x800046c
        0x08003134:    2000        .       MOVS     r0,#0
        0x08003136:    2140        @!      MOVS     r1,#0x40
        0x08003138:    f000fbbe    ....    BL       radar_irq_enable ; 0x80038b8
        0x0800313c:    b06c        l.      ADD      sp,sp,#0x1b0
        0x0800313e:    bd10        ..      POP      {r4,pc}
    $d.1
    __arm_cp.0_0
        0x08003140:    0800420c    .B..    DCD    134234636
        0x08003144:    4f525245    ERRO    DCD    1330795077
        0x08003148:    72203a52    R: r    DCD    1914714706
        0x0800314c:    72616461    adar    DCD    1918985313
        0x08003150:    696e6920     ini    DCD    1768843552
        0x08003154:    61662074    t fa    DCD    1634082932
        0x08003158:    0d216c69    il!.    DCD    220294249
        0x0800315c:    00000000    ....    DCD    0
    $t.24
    radar_frame_config
        0x08003160:    b570        p.      PUSH     {r4-r6,lr}
        0x08003162:    4604        .F      MOV      r4,r0
        0x08003164:    6845        Eh      LDR      r5,[r0,#4]
        0x08003166:    f000f849    ..I.    BL       radar_frame_interval_random_ctrl_flag_get ; 0x80031fc
        0x0800316a:    2801        .(      CMP      r0,#1
        0x0800316c:    d101        ..      BNE      0x8003172 ; radar_frame_config + 18
        0x0800316e:    2600        .&      MOVS     r6,#0
        0x08003170:    e002        ..      B        0x8003178 ; radar_frame_config + 24
        0x08003172:    6820         h      LDR      r0,[r4,#0]
        0x08003174:    1e40        @.      SUBS     r0,r0,#1
        0x08003176:    b286        ..      UXTH     r6,r0
        0x08003178:    481f        .H      LDR      r0,[pc,#124] ; [0x80031f8] = 0x20001828
        0x0800317a:    6801        .h      LDR      r1,[r0,#0]
        0x0800317c:    2900        .)      CMP      r1,#0
        0x0800317e:    d101        ..      BNE      0x8003184 ; radar_frame_config + 36
        0x08003180:    6861        ah      LDR      r1,[r4,#4]
        0x08003182:    6001        .`      STR      r1,[r0,#0]
        0x08003184:    220d        ."      MOVS     r2,#0xd
        0x08003186:    2100        .!      MOVS     r1,#0
        0x08003188:    4628        (F      MOV      r0,r5
        0x0800318a:    460b        .F      MOV      r3,r1
        0x0800318c:    f7fdf8b1    ....    BL       __aeabi_lmul ; 0x80002f2
        0x08003190:    0609        ..      LSLS     r1,r1,#24
        0x08003192:    0a00        ..      LSRS     r0,r0,#8
        0x08003194:    1840        @.      ADDS     r0,r0,r1
        0x08003196:    1d40        @.      ADDS     r0,r0,#5
        0x08003198:    210a        .!      MOVS     r1,#0xa
        0x0800319a:    f7fdf9dd    ....    BL       __aeabi_uidiv ; 0x8000558
        0x0800319e:    0400        ..      LSLS     r0,r0,#16
        0x080031a0:    1831        1.      ADDS     r1,r6,r0
        0x080031a2:    4821        !H      LDR      r0,[pc,#132] ; [0x8003228] = 0x40012000
        0x080031a4:    6001        .`      STR      r1,[r0,#0]
        0x080031a6:    7b21        !{      LDRB     r1,[r4,#0xc]
        0x080031a8:    2207        ."      MOVS     r2,#7
        0x080031aa:    400a        .@      ANDS     r2,r2,r1
        0x080031ac:    7b61        a{      LDRB     r1,[r4,#0xd]
        0x080031ae:    0749        I.      LSLS     r1,r1,#29
        0x080031b0:    0e89        ..      LSRS     r1,r1,#26
        0x080031b2:    1889        ..      ADDS     r1,r1,r2
        0x080031b4:    7ba2        .{      LDRB     r2,[r4,#0xe]
        0x080031b6:    0752        R.      LSLS     r2,r2,#29
        0x080031b8:    0dd2        ..      LSRS     r2,r2,#23
        0x080031ba:    1851        Q.      ADDS     r1,r2,r1
        0x080031bc:    7be2        .{      LDRB     r2,[r4,#0xf]
        0x080031be:    0752        R.      LSLS     r2,r2,#29
        0x080031c0:    0d12        ..      LSRS     r2,r2,#20
        0x080031c2:    1889        ..      ADDS     r1,r1,r2
        0x080031c4:    7c22        "|      LDRB     r2,[r4,#0x10]
        0x080031c6:    0752        R.      LSLS     r2,r2,#29
        0x080031c8:    0c52        R.      LSRS     r2,r2,#17
        0x080031ca:    1889        ..      ADDS     r1,r1,r2
        0x080031cc:    7c62        b|      LDRB     r2,[r4,#0x11]
        0x080031ce:    0752        R.      LSLS     r2,r2,#29
        0x080031d0:    0b92        ..      LSRS     r2,r2,#14
        0x080031d2:    1889        ..      ADDS     r1,r1,r2
        0x080031d4:    7ca2        .|      LDRB     r2,[r4,#0x12]
        0x080031d6:    0752        R.      LSLS     r2,r2,#29
        0x080031d8:    0ad2        ..      LSRS     r2,r2,#11
        0x080031da:    1889        ..      ADDS     r1,r1,r2
        0x080031dc:    7ce2        .|      LDRB     r2,[r4,#0x13]
        0x080031de:    0752        R.      LSLS     r2,r2,#29
        0x080031e0:    0a12        ..      LSRS     r2,r2,#8
        0x080031e2:    430a        .C      ORRS     r2,r2,r1
        0x080031e4:    7d21        !}      LDRB     r1,[r4,#0x14]
        0x080031e6:    1e49        I.      SUBS     r1,r1,#1
        0x080031e8:    0689        ..      LSLS     r1,r1,#26
        0x080031ea:    0889        ..      LSRS     r1,r1,#2
        0x080031ec:    4311        .C      ORRS     r1,r1,r2
        0x080031ee:    6081        .`      STR      r1,[r0,#8]
        0x080031f0:    68a1        .h      LDR      r1,[r4,#8]
        0x080031f2:    60c1        .`      STR      r1,[r0,#0xc]
        0x080031f4:    bd70        p.      POP      {r4-r6,pc}
        0x080031f6:    46c0        .F      MOV      r8,r8
    $d.25
    __arm_cp.12_0
        0x080031f8:    20001828    (..     DCD    536877096
    $t.56
    radar_frame_interval_random_ctrl_flag_get
        0x080031fc:    4801        .H      LDR      r0,[pc,#4] ; [0x8003204] = 0x200017dc
        0x080031fe:    7800        .x      LDRB     r0,[r0,#0]
        0x08003200:    4770        pG      BX       lr
        0x08003202:    46c0        .F      MOV      r8,r8
    $d.57
    __arm_cp.28_0
        0x08003204:    200017dc    ...     DCD    536877020
    $t.54
    radar_frame_repeat_times_get
        0x08003208:    4807        .H      LDR      r0,[pc,#28] ; [0x8003228] = 0x40012000
        0x0800320a:    6800        .h      LDR      r0,[r0,#0]
        0x0800320c:    b280        ..      UXTH     r0,r0
        0x0800320e:    1c40        @.      ADDS     r0,r0,#1
        0x08003210:    4770        pG      BX       lr
        0x08003212:    46c0        .F      MOV      r8,r8
    radar_frame_repeat_times_set
        0x08003214:    4904        .I      LDR      r1,[pc,#16] ; [0x8003228] = 0x40012000
        0x08003216:    680a        .h      LDR      r2,[r1,#0]
        0x08003218:    4b04        .K      LDR      r3,[pc,#16] ; [0x800322c] = 0xffff0000
        0x0800321a:    4013        .@      ANDS     r3,r3,r2
        0x0800321c:    1e40        @.      SUBS     r0,r0,#1
        0x0800321e:    b280        ..      UXTH     r0,r0
        0x08003220:    1818        ..      ADDS     r0,r3,r0
        0x08003222:    6008        .`      STR      r0,[r1,#0]
        0x08003224:    4770        pG      BX       lr
        0x08003226:    46c0        .F      MOV      r8,r8
    $d.53
    __arm_cp.26_0
        0x08003228:    40012000    . .@    DCD    1073815552
    __arm_cp.26_1
        0x0800322c:    ffff0000    ....    DCD    4294901760
    $t.38
    radar_frame_start
        0x08003230:    4807        .H      LDR      r0,[pc,#28] ; [0x8003250] = 0x40012004
        0x08003232:    6801        .h      LDR      r1,[r0,#0]
        0x08003234:    2205        ."      MOVS     r2,#5
        0x08003236:    430a        .C      ORRS     r2,r2,r1
        0x08003238:    6002        .`      STR      r2,[r0,#0]
        0x0800323a:    4770        pG      BX       lr
    radar_frame_trigger_mode_set
        0x0800323c:    4904        .I      LDR      r1,[pc,#16] ; [0x8003250] = 0x40012004
        0x0800323e:    680a        .h      LDR      r2,[r1,#0]
        0x08003240:    2302        .#      MOVS     r3,#2
        0x08003242:    439a        .C      BICS     r2,r2,r3
        0x08003244:    07c0        ..      LSLS     r0,r0,#31
        0x08003246:    0f80        ..      LSRS     r0,r0,#30
        0x08003248:    1810        ..      ADDS     r0,r2,r0
        0x0800324a:    6008        .`      STR      r0,[r1,#0]
        0x0800324c:    4770        pG      BX       lr
        0x0800324e:    46c0        .F      MOV      r8,r8
    $d.37
    __arm_cp.18_0
        0x08003250:    40012004    . .@    DCD    1073815556
    $t.66
    radar_init
        0x08003254:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08003256:    b08b        ..      SUB      sp,sp,#0x2c
        0x08003258:    900a        ..      STR      r0,[sp,#0x28]
        0x0800325a:    f7fffdb1    ....    BL       pmu_version_id_get ; 0x8002dc0
        0x0800325e:    4605        .F      MOV      r5,r0
        0x08003260:    2601        .&      MOVS     r6,#1
        0x08003262:    4630        0F      MOV      r0,r6
        0x08003264:    f000fe70    ..p.    BL       sys_clk_sdm_inv_set ; 0x8003f48
        0x08003268:    f7fffd96    ....    BL       pmu_rf_pwr_on ; 0x8002d98
        0x0800326c:    48b5        .H      LDR      r0,[pc,#724] ; [0x8003544] = 0x27ac40
        0x0800326e:    f7fffd23    ..#.    BL       pmu_clk_dcdc_set ; 0x8002cb8
        0x08003272:    0928        (.      LSRS     r0,r5,#4
        0x08003274:    0129        ).      LSLS     r1,r5,#4
        0x08003276:    1808        ..      ADDS     r0,r1,r0
        0x08003278:    b2c7        ..      UXTB     r7,r0
        0x0800327a:    f000ff69    ..i.    BL       $Ven$TT$L$$critical_section_start ; 0x8004150
        0x0800327e:    48b2        .H      LDR      r0,[pc,#712] ; [0x8003548] = 0x40103450
        0x08003280:    2f03        ./      CMP      r7,#3
        0x08003282:    d805        ..      BHI      0x8003290 ; radar_init + 60
        0x08003284:    7800        .x      LDRB     r0,[r0,#0]
        0x08003286:    9009        ..      STR      r0,[sp,#0x24]
        0x08003288:    2007        .       MOVS     r0,#7
        0x0800328a:    f7fffd8d    ....    BL       pmu_set_dig_vcore ; 0x8002da8
        0x0800328e:    e001        ..      B        0x8003294 ; radar_init + 64
        0x08003290:    2000        .       MOVS     r0,#0
        0x08003292:    9009        ..      STR      r0,[sp,#0x24]
        0x08003294:    4630        0F      MOV      r0,r6
        0x08003296:    f7fefc51    ..Q.    BL       delay_us ; 0x8001b3c
        0x0800329a:    4cac        .L      LDR      r4,[pc,#688] ; [0x800354c] = 0x40103020
        0x0800329c:    7820         x      LDRB     r0,[r4,#0]
        0x0800329e:    4330        0C      ORRS     r0,r0,r6
        0x080032a0:    7020         p      STRB     r0,[r4,#0]
        0x080032a2:    78a0        .x      LDRB     r0,[r4,#2]
        0x080032a4:    4330        0C      ORRS     r0,r0,r6
        0x080032a6:    70a0        .p      STRB     r0,[r4,#2]
        0x080032a8:    7920         y      LDRB     r0,[r4,#4]
        0x080032aa:    9604        ..      STR      r6,[sp,#0x10]
        0x080032ac:    4330        0C      ORRS     r0,r0,r6
        0x080032ae:    7120         q      STRB     r0,[r4,#4]
        0x080032b0:    2002        .       MOVS     r0,#2
        0x080032b2:    4605        .F      MOV      r5,r0
        0x080032b4:    f7fefc42    ..B.    BL       delay_us ; 0x8001b3c
        0x080032b8:    2f03        ./      CMP      r7,#3
        0x080032ba:    d802        ..      BHI      0x80032c2 ; radar_init + 110
        0x080032bc:    48a2        .H      LDR      r0,[pc,#648] ; [0x8003548] = 0x40103450
        0x080032be:    9909        ..      LDR      r1,[sp,#0x24]
        0x080032c0:    7001        .p      STRB     r1,[r0,#0]
        0x080032c2:    f000ff4b    ..K.    BL       $Ven$TT$L$$critical_section_end ; 0x800415c
        0x080032c6:    7ba0        .{      LDRB     r0,[r4,#0xe]
        0x080032c8:    2140        @!      MOVS     r1,#0x40
        0x080032ca:    9107        ..      STR      r1,[sp,#0x1c]
        0x080032cc:    4308        .C      ORRS     r0,r0,r1
        0x080032ce:    73a0        .s      STRB     r0,[r4,#0xe]
        0x080032d0:    7be0        .{      LDRB     r0,[r4,#0xf]
        0x080032d2:    2108        .!      MOVS     r1,#8
        0x080032d4:    4308        .C      ORRS     r0,r0,r1
        0x080032d6:    73e0        .s      STRB     r0,[r4,#0xf]
        0x080032d8:    7c20         |      LDRB     r0,[r4,#0x10]
        0x080032da:    2221        !"      MOVS     r2,#0x21
        0x080032dc:    9209        ..      STR      r2,[sp,#0x24]
        0x080032de:    4310        .C      ORRS     r0,r0,r2
        0x080032e0:    7420         t      STRB     r0,[r4,#0x10]
        0x080032e2:    7c60        `|      LDRB     r0,[r4,#0x11]
        0x080032e4:    4308        .C      ORRS     r0,r0,r1
        0x080032e6:    7460        `t      STRB     r0,[r4,#0x11]
        0x080032e8:    4f99        .O      LDR      r7,[pc,#612] ; [0x8003550] = 0x40103000
        0x080032ea:    7ff8        ..      LDRB     r0,[r7,#0x1f]
        0x080032ec:    26e0        .&      MOVS     r6,#0xe0
        0x080032ee:    4330        0C      ORRS     r0,r0,r6
        0x080032f0:    77f8        .w      STRB     r0,[r7,#0x1f]
        0x080032f2:    7920         y      LDRB     r0,[r4,#4]
        0x080032f4:    9503        ..      STR      r5,[sp,#0xc]
        0x080032f6:    4328        (C      ORRS     r0,r0,r5
        0x080032f8:    7120         q      STRB     r0,[r4,#4]
        0x080032fa:    7ba0        .{      LDRB     r0,[r4,#0xe]
        0x080032fc:    2180        .!      MOVS     r1,#0x80
        0x080032fe:    9102        ..      STR      r1,[sp,#8]
        0x08003300:    4308        .C      ORRS     r0,r0,r1
        0x08003302:    73a0        .s      STRB     r0,[r4,#0xe]
        0x08003304:    7be0        .{      LDRB     r0,[r4,#0xf]
        0x08003306:    2510        .%      MOVS     r5,#0x10
        0x08003308:    4328        (C      ORRS     r0,r0,r5
        0x0800330a:    73e0        .s      STRB     r0,[r4,#0xf]
        0x0800330c:    7c20         |      LDRB     r0,[r4,#0x10]
        0x0800330e:    2142        B!      MOVS     r1,#0x42
        0x08003310:    4301        .C      ORRS     r1,r1,r0
        0x08003312:    7421        !t      STRB     r1,[r4,#0x10]
        0x08003314:    2005        .       MOVS     r0,#5
        0x08003316:    9006        ..      STR      r0,[sp,#0x18]
        0x08003318:    f7fefc10    ....    BL       delay_us ; 0x8001b3c
        0x0800331c:    7ba0        .{      LDRB     r0,[r4,#0xe]
        0x0800331e:    217f        .!      MOVS     r1,#0x7f
        0x08003320:    9105        ..      STR      r1,[sp,#0x14]
        0x08003322:    4008        .@      ANDS     r0,r0,r1
        0x08003324:    73a0        .s      STRB     r0,[r4,#0xe]
        0x08003326:    7be0        .{      LDRB     r0,[r4,#0xf]
        0x08003328:    21ef        .!      MOVS     r1,#0xef
        0x0800332a:    9108        ..      STR      r1,[sp,#0x20]
        0x0800332c:    4008        .@      ANDS     r0,r0,r1
        0x0800332e:    73e0        .s      STRB     r0,[r4,#0xf]
        0x08003330:    7c20         |      LDRB     r0,[r4,#0x10]
        0x08003332:    21bd        .!      MOVS     r1,#0xbd
        0x08003334:    4001        .@      ANDS     r1,r1,r0
        0x08003336:    7421        !t      STRB     r1,[r4,#0x10]
        0x08003338:    7ae0        .z      LDRB     r0,[r4,#0xb]
        0x0800333a:    2144        D!      MOVS     r1,#0x44
        0x0800333c:    4301        .C      ORRS     r1,r1,r0
        0x0800333e:    72e1        .r      STRB     r1,[r4,#0xb]
        0x08003340:    7c60        `|      LDRB     r0,[r4,#0x11]
        0x08003342:    4328        (C      ORRS     r0,r0,r5
        0x08003344:    7460        `t      STRB     r0,[r4,#0x11]
        0x08003346:    7f20         .      LDRB     r0,[r4,#0x1c]
        0x08003348:    9909        ..      LDR      r1,[sp,#0x24]
        0x0800334a:    4308        .C      ORRS     r0,r0,r1
        0x0800334c:    7720         w      STRB     r0,[r4,#0x1c]
        0x0800334e:    7fa0        ..      LDRB     r0,[r4,#0x1e]
        0x08003350:    9a04        ..      LDR      r2,[sp,#0x10]
        0x08003352:    4310        .C      ORRS     r0,r0,r2
        0x08003354:    77a0        .w      STRB     r0,[r4,#0x1e]
        0x08003356:    4d7f        .M      LDR      r5,[pc,#508] ; [0x8003554] = 0x40103040
        0x08003358:    7868        hx      LDRB     r0,[r5,#1]
        0x0800335a:    9902        ..      LDR      r1,[sp,#8]
        0x0800335c:    4308        .C      ORRS     r0,r0,r1
        0x0800335e:    7068        hp      STRB     r0,[r5,#1]
        0x08003360:    78a8        .x      LDRB     r0,[r5,#2]
        0x08003362:    21fe        .!      MOVS     r1,#0xfe
        0x08003364:    9109        ..      STR      r1,[sp,#0x24]
        0x08003366:    4008        .@      ANDS     r0,r0,r1
        0x08003368:    70a8        .p      STRB     r0,[r5,#2]
        0x0800336a:    7f38        8.      LDRB     r0,[r7,#0x1c]
        0x0800336c:    4310        .C      ORRS     r0,r0,r2
        0x0800336e:    7738        8w      STRB     r0,[r7,#0x1c]
        0x08003370:    7f78        x.      LDRB     r0,[r7,#0x1d]
        0x08003372:    2120         !      MOVS     r1,#0x20
        0x08003374:    9102        ..      STR      r1,[sp,#8]
        0x08003376:    4308        .C      ORRS     r0,r0,r1
        0x08003378:    7778        xw      STRB     r0,[r7,#0x1d]
        0x0800337a:    7fb8        ..      LDRB     r0,[r7,#0x1e]
        0x0800337c:    9907        ..      LDR      r1,[sp,#0x1c]
        0x0800337e:    4308        .C      ORRS     r0,r0,r1
        0x08003380:    77b8        .w      STRB     r0,[r7,#0x1e]
        0x08003382:    7f38        8.      LDRB     r0,[r7,#0x1c]
        0x08003384:    218f        .!      MOVS     r1,#0x8f
        0x08003386:    4001        .@      ANDS     r1,r1,r0
        0x08003388:    7739        9w      STRB     r1,[r7,#0x1c]
        0x0800338a:    7fa0        ..      LDRB     r0,[r4,#0x1e]
        0x0800338c:    9903        ..      LDR      r1,[sp,#0xc]
        0x0800338e:    4308        .C      ORRS     r0,r0,r1
        0x08003390:    77a0        .w      STRB     r0,[r4,#0x1e]
        0x08003392:    79a8        .y      LDRB     r0,[r5,#6]
        0x08003394:    4308        .C      ORRS     r0,r0,r1
        0x08003396:    71a8        .q      STRB     r0,[r5,#6]
        0x08003398:    9806        ..      LDR      r0,[sp,#0x18]
        0x0800339a:    f7fefbcf    ....    BL       delay_us ; 0x8001b3c
        0x0800339e:    7fa0        ..      LDRB     r0,[r4,#0x1e]
        0x080033a0:    21fd        .!      MOVS     r1,#0xfd
        0x080033a2:    4008        .@      ANDS     r0,r0,r1
        0x080033a4:    77a0        .w      STRB     r0,[r4,#0x1e]
        0x080033a6:    79a8        .y      LDRB     r0,[r5,#6]
        0x080033a8:    9103        ..      STR      r1,[sp,#0xc]
        0x080033aa:    4008        .@      ANDS     r0,r0,r1
        0x080033ac:    71a8        .q      STRB     r0,[r5,#6]
        0x080033ae:    7b60        `{      LDRB     r0,[r4,#0xd]
        0x080033b0:    2103        .!      MOVS     r1,#3
        0x080033b2:    9101        ..      STR      r1,[sp,#4]
        0x080033b4:    4008        .@      ANDS     r0,r0,r1
        0x080033b6:    300c        .0      ADDS     r0,r0,#0xc
        0x080033b8:    7360        `s      STRB     r0,[r4,#0xd]
        0x080033ba:    7ba0        .{      LDRB     r0,[r4,#0xe]
        0x080033bc:    21c0        .!      MOVS     r1,#0xc0
        0x080033be:    4001        .@      ANDS     r1,r1,r0
        0x080033c0:    1d88        ..      ADDS     r0,r1,#6
        0x080033c2:    73a0        .s      STRB     r0,[r4,#0xe]
        0x080033c4:    7ca0        .|      LDRB     r0,[r4,#0x12]
        0x080033c6:    4030        0@      ANDS     r0,r0,r6
        0x080033c8:    301e        .0      ADDS     r0,r0,#0x1e
        0x080033ca:    74a0        .t      STRB     r0,[r4,#0x12]
        0x080033cc:    7ce0        .|      LDRB     r0,[r4,#0x13]
        0x080033ce:    4030        0@      ANDS     r0,r0,r6
        0x080033d0:    300e        .0      ADDS     r0,r0,#0xe
        0x080033d2:    74e0        .t      STRB     r0,[r4,#0x13]
        0x080033d4:    7d20         }      LDRB     r0,[r4,#0x14]
        0x080033d6:    4030        0@      ANDS     r0,r0,r6
        0x080033d8:    300f        .0      ADDS     r0,r0,#0xf
        0x080033da:    7520         u      STRB     r0,[r4,#0x14]
        0x080033dc:    7d60        `}      LDRB     r0,[r4,#0x15]
        0x080033de:    4030        0@      ANDS     r0,r0,r6
        0x080033e0:    300e        .0      ADDS     r0,r0,#0xe
        0x080033e2:    7560        `u      STRB     r0,[r4,#0x15]
        0x080033e4:    7da0        .}      LDRB     r0,[r4,#0x16]
        0x080033e6:    4030        0@      ANDS     r0,r0,r6
        0x080033e8:    300b        .0      ADDS     r0,r0,#0xb
        0x080033ea:    75a0        .u      STRB     r0,[r4,#0x16]
        0x080033ec:    7de0        .}      LDRB     r0,[r4,#0x17]
        0x080033ee:    9604        ..      STR      r6,[sp,#0x10]
        0x080033f0:    4030        0@      ANDS     r0,r0,r6
        0x080033f2:    300e        .0      ADDS     r0,r0,#0xe
        0x080033f4:    75e0        .u      STRB     r0,[r4,#0x17]
        0x080033f6:    7e20         ~      LDRB     r0,[r4,#0x18]
        0x080033f8:    2066        f       MOVS     r0,#0x66
        0x080033fa:    7620         v      STRB     r0,[r4,#0x18]
        0x080033fc:    7e61        a~      LDRB     r1,[r4,#0x19]
        0x080033fe:    7660        `v      STRB     r0,[r4,#0x19]
        0x08003400:    7ea0        .~      LDRB     r0,[r4,#0x1a]
        0x08003402:    2016        .       MOVS     r0,#0x16
        0x08003404:    76a0        .v      STRB     r0,[r4,#0x1a]
        0x08003406:    7ee1        .~      LDRB     r1,[r4,#0x1b]
        0x08003408:    76e0        .v      STRB     r0,[r4,#0x1b]
        0x0800340a:    7828        (x      LDRB     r0,[r5,#0]
        0x0800340c:    21fc        .!      MOVS     r1,#0xfc
        0x0800340e:    4001        .@      ANDS     r1,r1,r0
        0x08003410:    1c48        H.      ADDS     r0,r1,#1
        0x08003412:    7028        (p      STRB     r0,[r5,#0]
        0x08003414:    9d06        ..      LDR      r5,[sp,#0x18]
        0x08003416:    4628        (F      MOV      r0,r5
        0x08003418:    f7fefb90    ....    BL       delay_us ; 0x8001b3c
        0x0800341c:    9e0a        ..      LDR      r6,[sp,#0x28]
        0x0800341e:    7830        0x      LDRB     r0,[r6,#0]
        0x08003420:    f7fefe84    ....    BL       fmcw_afc_freq_set ; 0x800212c
        0x08003424:    494c        LI      LDR      r1,[pc,#304] ; [0x8003558] = 0x20001890
        0x08003426:    7008        .p      STRB     r0,[r1,#0]
        0x08003428:    7f20         .      LDRB     r0,[r4,#0x1c]
        0x0800342a:    9907        ..      LDR      r1,[sp,#0x1c]
        0x0800342c:    4308        .C      ORRS     r0,r0,r1
        0x0800342e:    7720         w      STRB     r0,[r4,#0x1c]
        0x08003430:    2032        2       MOVS     r0,#0x32
        0x08003432:    f7fefb83    ....    BL       delay_us ; 0x8001b3c
        0x08003436:    78b0        .x      LDRB     r0,[r6,#2]
        0x08003438:    f000fd12    ....    BL       rf_ldo_sdm_en_set ; 0x8003e60
        0x0800343c:    4628        (F      MOV      r0,r5
        0x0800343e:    f7fefb7d    ..}.    BL       delay_us ; 0x8001b3c
        0x08003442:    1cb5        ..      ADDS     r5,r6,#2
        0x08003444:    78b0        .x      LDRB     r0,[r6,#2]
        0x08003446:    2801        .(      CMP      r0,#1
        0x08003448:    d103        ..      BNE      0x8003452 ; radar_init + 510
        0x0800344a:    7cf8        .|      LDRB     r0,[r7,#0x13]
        0x0800344c:    9905        ..      LDR      r1,[sp,#0x14]
        0x0800344e:    4008        .@      ANDS     r0,r0,r1
        0x08003450:    74f8        .t      STRB     r0,[r7,#0x13]
        0x08003452:    7d38        8}      LDRB     r0,[r7,#0x14]
        0x08003454:    9908        ..      LDR      r1,[sp,#0x20]
        0x08003456:    4008        .@      ANDS     r0,r0,r1
        0x08003458:    7538        8u      STRB     r0,[r7,#0x14]
        0x0800345a:    7db8        .}      LDRB     r0,[r7,#0x16]
        0x0800345c:    9909        ..      LDR      r1,[sp,#0x24]
        0x0800345e:    4008        .@      ANDS     r0,r0,r1
        0x08003460:    75b8        .u      STRB     r0,[r7,#0x16]
        0x08003462:    4628        (F      MOV      r0,r5
        0x08003464:    f000fb88    ....    BL       radar_rx_pf_cfg ; 0x8003b78
        0x08003468:    7939        9y      LDRB     r1,[r7,#4]
        0x0800346a:    2017        .       MOVS     r0,#0x17
        0x0800346c:    4301        .C      ORRS     r1,r1,r0
        0x0800346e:    7139        9q      STRB     r1,[r7,#4]
        0x08003470:    7b39        9{      LDRB     r1,[r7,#0xc]
        0x08003472:    9a01        ..      LDR      r2,[sp,#4]
        0x08003474:    4311        .C      ORRS     r1,r1,r2
        0x08003476:    7339        9s      STRB     r1,[r7,#0xc]
        0x08003478:    7829        )x      LDRB     r1,[r5,#0]
        0x0800347a:    2901        .)      CMP      r1,#1
        0x0800347c:    d105        ..      BNE      0x800348a ; radar_init + 566
        0x0800347e:    7839        9x      LDRB     r1,[r7,#0]
        0x08003480:    4301        .C      ORRS     r1,r1,r0
        0x08003482:    7039        9p      STRB     r1,[r7,#0]
        0x08003484:    7a38        8z      LDRB     r0,[r7,#8]
        0x08003486:    4310        .C      ORRS     r0,r0,r2
        0x08003488:    7238        8r      STRB     r0,[r7,#8]
        0x0800348a:    7d78        x}      LDRB     r0,[r7,#0x15]
        0x0800348c:    9902        ..      LDR      r1,[sp,#8]
        0x0800348e:    4308        .C      ORRS     r0,r0,r1
        0x08003490:    7578        xu      STRB     r0,[r7,#0x15]
        0x08003492:    7db8        .}      LDRB     r0,[r7,#0x16]
        0x08003494:    21f1        .!      MOVS     r1,#0xf1
        0x08003496:    4001        .@      ANDS     r1,r1,r0
        0x08003498:    310a        .1      ADDS     r1,r1,#0xa
        0x0800349a:    75b9        .u      STRB     r1,[r7,#0x16]
        0x0800349c:    980a        ..      LDR      r0,[sp,#0x28]
        0x0800349e:    7840        @x      LDRB     r0,[r0,#1]
        0x080034a0:    0041        A.      LSLS     r1,r0,#1
        0x080034a2:    4a2e        .J      LDR      r2,[pc,#184] ; [0x800355c] = 0x80043c0
        0x080034a4:    5c53        S\      LDRB     r3,[r2,r1]
        0x080034a6:    251f        .%      MOVS     r5,#0x1f
        0x080034a8:    402b        +@      ANDS     r3,r3,r5
        0x080034aa:    7dfe        .}      LDRB     r6,[r7,#0x17]
        0x080034ac:    9a04        ..      LDR      r2,[sp,#0x10]
        0x080034ae:    4016        .@      ANDS     r6,r6,r2
        0x080034b0:    199b        ..      ADDS     r3,r3,r6
        0x080034b2:    75fb        .u      STRB     r3,[r7,#0x17]
        0x080034b4:    4b2a        *K      LDR      r3,[pc,#168] ; [0x8003560] = 0x200015c8
        0x080034b6:    6018        .`      STR      r0,[r3,#0]
        0x080034b8:    48fc        .H      LDR      r0,[pc,#1008] ; [0x80038ac] = 0x80043c0
        0x080034ba:    1840        @.      ADDS     r0,r0,r1
        0x080034bc:    7840        @x      LDRB     r0,[r0,#1]
        0x080034be:    4028        (@      ANDS     r0,r0,r5
        0x080034c0:    7e39        9~      LDRB     r1,[r7,#0x18]
        0x080034c2:    4011        .@      ANDS     r1,r1,r2
        0x080034c4:    1840        @.      ADDS     r0,r0,r1
        0x080034c6:    7638        8v      STRB     r0,[r7,#0x18]
        0x080034c8:    2505        .%      MOVS     r5,#5
        0x080034ca:    4628        (F      MOV      r0,r5
        0x080034cc:    f7fefb36    ..6.    BL       delay_us ; 0x8001b3c
        0x080034d0:    7c78        x|      LDRB     r0,[r7,#0x11]
        0x080034d2:    9908        ..      LDR      r1,[sp,#0x20]
        0x080034d4:    4008        .@      ANDS     r0,r0,r1
        0x080034d6:    7478        xt      STRB     r0,[r7,#0x11]
        0x080034d8:    7838        8x      LDRB     r0,[r7,#0]
        0x080034da:    4008        .@      ANDS     r0,r0,r1
        0x080034dc:    7038        8p      STRB     r0,[r7,#0]
        0x080034de:    7a38        8z      LDRB     r0,[r7,#8]
        0x080034e0:    9a03        ..      LDR      r2,[sp,#0xc]
        0x080034e2:    4010        .@      ANDS     r0,r0,r2
        0x080034e4:    7238        8r      STRB     r0,[r7,#8]
        0x080034e6:    7cf8        .|      LDRB     r0,[r7,#0x13]
        0x080034e8:    4008        .@      ANDS     r0,r0,r1
        0x080034ea:    74f8        .t      STRB     r0,[r7,#0x13]
        0x080034ec:    7938        8y      LDRB     r0,[r7,#4]
        0x080034ee:    4008        .@      ANDS     r0,r0,r1
        0x080034f0:    7138        8q      STRB     r0,[r7,#4]
        0x080034f2:    7b38        8{      LDRB     r0,[r7,#0xc]
        0x080034f4:    4010        .@      ANDS     r0,r0,r2
        0x080034f6:    7338        8s      STRB     r0,[r7,#0xc]
        0x080034f8:    7d78        x}      LDRB     r0,[r7,#0x15]
        0x080034fa:    21df        .!      MOVS     r1,#0xdf
        0x080034fc:    4001        .@      ANDS     r1,r1,r0
        0x080034fe:    7579        yu      STRB     r1,[r7,#0x15]
        0x08003500:    4628        (F      MOV      r0,r5
        0x08003502:    f7fefb1b    ....    BL       delay_us ; 0x8001b3c
        0x08003506:    7b38        8{      LDRB     r0,[r7,#0xc]
        0x08003508:    21fb        .!      MOVS     r1,#0xfb
        0x0800350a:    4008        .@      ANDS     r0,r0,r1
        0x0800350c:    7338        8s      STRB     r0,[r7,#0xc]
        0x0800350e:    980a        ..      LDR      r0,[sp,#0x28]
        0x08003510:    7880        .x      LDRB     r0,[r0,#2]
        0x08003512:    2801        .(      CMP      r0,#1
        0x08003514:    d102        ..      BNE      0x800351c ; radar_init + 712
        0x08003516:    7a3a        :z      LDRB     r2,[r7,#8]
        0x08003518:    400a        .@      ANDS     r2,r2,r1
        0x0800351a:    723a        :r      STRB     r2,[r7,#8]
        0x0800351c:    7d79        y}      LDRB     r1,[r7,#0x15]
        0x0800351e:    22bf        ."      MOVS     r2,#0xbf
        0x08003520:    400a        .@      ANDS     r2,r2,r1
        0x08003522:    757a        zu      STRB     r2,[r7,#0x15]
        0x08003524:    4ade        .J      LDR      r2,[pc,#888] ; [0x80038a0] = 0x40103040
        0x08003526:    7951        Qy      LDRB     r1,[r2,#5]
        0x08003528:    9b09        ..      LDR      r3,[sp,#0x24]
        0x0800352a:    4019        .@      ANDS     r1,r1,r3
        0x0800352c:    7151        Qq      STRB     r1,[r2,#5]
        0x0800352e:    7b21        !{      LDRB     r1,[r4,#0xc]
        0x08003530:    4019        .@      ANDS     r1,r1,r3
        0x08003532:    7321        !s      STRB     r1,[r4,#0xc]
        0x08003534:    7e79        y~      LDRB     r1,[r7,#0x19]
        0x08003536:    9a05        ..      LDR      r2,[sp,#0x14]
        0x08003538:    4011        .@      ANDS     r1,r1,r2
        0x0800353a:    7679        yv      STRB     r1,[r7,#0x19]
        0x0800353c:    49dd        .I      LDR      r1,[pc,#884] ; [0x80038b4] = 0x20001830
        0x0800353e:    7008        .p      STRB     r0,[r1,#0]
        0x08003540:    b00b        ..      ADD      sp,sp,#0x2c
        0x08003542:    bdf0        ..      POP      {r4-r7,pc}
    $d.67
    __arm_cp.33_0
        0x08003544:    0027ac40    @.'.    DCD    2600000
    __arm_cp.33_1
        0x08003548:    40103450    P4.@    DCD    1074803792
    __arm_cp.33_2
        0x0800354c:    40103020     0.@    DCD    1074802720
    __arm_cp.33_3
        0x08003550:    40103000    .0.@    DCD    1074802688
    __arm_cp.33_4
        0x08003554:    40103040    @0.@    DCD    1074802752
    __arm_cp.33_5
        0x08003558:    20001890    ...     DCD    536877200
    __arm_cp.33_6
        0x0800355c:    080043c0    .C..    DCD    134235072
    __arm_cp.33_7
        0x08003560:    200015c8    ...     DCD    536876488
    $t.74
    radar_init_afc
        0x08003564:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08003566:    b089        ..      SUB      sp,sp,#0x24
        0x08003568:    4604        .F      MOV      r4,r0
        0x0800356a:    f7fffc29    ..).    BL       pmu_version_id_get ; 0x8002dc0
        0x0800356e:    4606        .F      MOV      r6,r0
        0x08003570:    2001        .       MOVS     r0,#1
        0x08003572:    9008        ..      STR      r0,[sp,#0x20]
        0x08003574:    f000fce8    ....    BL       sys_clk_sdm_inv_set ; 0x8003f48
        0x08003578:    f7fffc0e    ....    BL       pmu_rf_pwr_on ; 0x8002d98
        0x0800357c:    48c5        .H      LDR      r0,[pc,#788] ; [0x8003894] = 0x27ac40
        0x0800357e:    f7fffb9b    ....    BL       pmu_clk_dcdc_set ; 0x8002cb8
        0x08003582:    0930        0.      LSRS     r0,r6,#4
        0x08003584:    0131        1.      LSLS     r1,r6,#4
        0x08003586:    1808        ..      ADDS     r0,r1,r0
        0x08003588:    b2c5        ..      UXTB     r5,r0
        0x0800358a:    f000fde1    ....    BL       $Ven$TT$L$$critical_section_start ; 0x8004150
        0x0800358e:    48c2        .H      LDR      r0,[pc,#776] ; [0x8003898] = 0x40103450
        0x08003590:    2d03        .-      CMP      r5,#3
        0x08003592:    9406        ..      STR      r4,[sp,#0x18]
        0x08003594:    d804        ..      BHI      0x80035a0 ; radar_init_afc + 60
        0x08003596:    7804        .x      LDRB     r4,[r0,#0]
        0x08003598:    2007        .       MOVS     r0,#7
        0x0800359a:    f7fffc05    ....    BL       pmu_set_dig_vcore ; 0x8002da8
        0x0800359e:    e000        ..      B        0x80035a2 ; radar_init_afc + 62
        0x080035a0:    2400        .$      MOVS     r4,#0
        0x080035a2:    9e08        ..      LDR      r6,[sp,#0x20]
        0x080035a4:    4630        0F      MOV      r0,r6
        0x080035a6:    f7fefac9    ....    BL       delay_us ; 0x8001b3c
        0x080035aa:    4fbc        .O      LDR      r7,[pc,#752] ; [0x800389c] = 0x40103020
        0x080035ac:    7838        8x      LDRB     r0,[r7,#0]
        0x080035ae:    4330        0C      ORRS     r0,r0,r6
        0x080035b0:    7038        8p      STRB     r0,[r7,#0]
        0x080035b2:    78b8        .x      LDRB     r0,[r7,#2]
        0x080035b4:    4330        0C      ORRS     r0,r0,r6
        0x080035b6:    70b8        .p      STRB     r0,[r7,#2]
        0x080035b8:    7938        8y      LDRB     r0,[r7,#4]
        0x080035ba:    4330        0C      ORRS     r0,r0,r6
        0x080035bc:    7138        8q      STRB     r0,[r7,#4]
        0x080035be:    2602        .&      MOVS     r6,#2
        0x080035c0:    4630        0F      MOV      r0,r6
        0x080035c2:    f7fefabb    ....    BL       delay_us ; 0x8001b3c
        0x080035c6:    f7fffba9    ....    BL       pmu_mode_get ; 0x8002d1c
        0x080035ca:    2800        .(      CMP      r0,#0
        0x080035cc:    4ab2        .J      LDR      r2,[pc,#712] ; [0x8003898] = 0x40103450
        0x080035ce:    d103        ..      BNE      0x80035d8 ; radar_init_afc + 116
        0x080035d0:    79d0        .y      LDRB     r0,[r2,#7]
        0x080035d2:    2120         !      MOVS     r1,#0x20
        0x080035d4:    4301        .C      ORRS     r1,r1,r0
        0x080035d6:    71d1        .q      STRB     r1,[r2,#7]
        0x080035d8:    2d03        .-      CMP      r5,#3
        0x080035da:    d800        ..      BHI      0x80035de ; radar_init_afc + 122
        0x080035dc:    7014        .p      STRB     r4,[r2,#0]
        0x080035de:    f000fdbd    ....    BL       $Ven$TT$L$$critical_section_end ; 0x800415c
        0x080035e2:    7bb9        .{      LDRB     r1,[r7,#0xe]
        0x080035e4:    2080        .       MOVS     r0,#0x80
        0x080035e6:    4301        .C      ORRS     r1,r1,r0
        0x080035e8:    73b9        .s      STRB     r1,[r7,#0xe]
        0x080035ea:    7bfa        .{      LDRB     r2,[r7,#0xf]
        0x080035ec:    2110        .!      MOVS     r1,#0x10
        0x080035ee:    430a        .C      ORRS     r2,r2,r1
        0x080035f0:    73fa        .s      STRB     r2,[r7,#0xf]
        0x080035f2:    7c3a        :|      LDRB     r2,[r7,#0x10]
        0x080035f4:    2342        B#      MOVS     r3,#0x42
        0x080035f6:    4313        .C      ORRS     r3,r3,r2
        0x080035f8:    743b        ;t      STRB     r3,[r7,#0x10]
        0x080035fa:    7fba        ..      LDRB     r2,[r7,#0x1e]
        0x080035fc:    4332        2C      ORRS     r2,r2,r6
        0x080035fe:    77ba        .w      STRB     r2,[r7,#0x1e]
        0x08003600:    4ba7        .K      LDR      r3,[pc,#668] ; [0x80038a0] = 0x40103040
        0x08003602:    799a        .y      LDRB     r2,[r3,#6]
        0x08003604:    4332        2C      ORRS     r2,r2,r6
        0x08003606:    719a        .q      STRB     r2,[r3,#6]
        0x08003608:    7bba        .{      LDRB     r2,[r7,#0xe]
        0x0800360a:    2340        @#      MOVS     r3,#0x40
        0x0800360c:    9304        ..      STR      r3,[sp,#0x10]
        0x0800360e:    431a        .C      ORRS     r2,r2,r3
        0x08003610:    73ba        .s      STRB     r2,[r7,#0xe]
        0x08003612:    7bfa        .{      LDRB     r2,[r7,#0xf]
        0x08003614:    2308        .#      MOVS     r3,#8
        0x08003616:    431a        .C      ORRS     r2,r2,r3
        0x08003618:    73fa        .s      STRB     r2,[r7,#0xf]
        0x0800361a:    7c3c        <|      LDRB     r4,[r7,#0x10]
        0x0800361c:    2221        !"      MOVS     r2,#0x21
        0x0800361e:    4314        .C      ORRS     r4,r4,r2
        0x08003620:    743c        <t      STRB     r4,[r7,#0x10]
        0x08003622:    7c7c        ||      LDRB     r4,[r7,#0x11]
        0x08003624:    431c        .C      ORRS     r4,r4,r3
        0x08003626:    747c        |t      STRB     r4,[r7,#0x11]
        0x08003628:    4c9e        .L      LDR      r4,[pc,#632] ; [0x80038a4] = 0x40103000
        0x0800362a:    7fe3        ..      LDRB     r3,[r4,#0x1f]
        0x0800362c:    25e0        .%      MOVS     r5,#0xe0
        0x0800362e:    432b        +C      ORRS     r3,r3,r5
        0x08003630:    77e3        .w      STRB     r3,[r4,#0x1f]
        0x08003632:    793b        ;y      LDRB     r3,[r7,#4]
        0x08003634:    4333        3C      ORRS     r3,r3,r6
        0x08003636:    713b        ;q      STRB     r3,[r7,#4]
        0x08003638:    7afb        .z      LDRB     r3,[r7,#0xb]
        0x0800363a:    2644        D&      MOVS     r6,#0x44
        0x0800363c:    431e        .C      ORRS     r6,r6,r3
        0x0800363e:    72fe        .r      STRB     r6,[r7,#0xb]
        0x08003640:    7c7b        {|      LDRB     r3,[r7,#0x11]
        0x08003642:    430b        .C      ORRS     r3,r3,r1
        0x08003644:    747b        {t      STRB     r3,[r7,#0x11]
        0x08003646:    7f39        9.      LDRB     r1,[r7,#0x1c]
        0x08003648:    4311        .C      ORRS     r1,r1,r2
        0x0800364a:    7739        9w      STRB     r1,[r7,#0x1c]
        0x0800364c:    7fb9        ..      LDRB     r1,[r7,#0x1e]
        0x0800364e:    9a08        ..      LDR      r2,[sp,#0x20]
        0x08003650:    4311        .C      ORRS     r1,r1,r2
        0x08003652:    4613        .F      MOV      r3,r2
        0x08003654:    77b9        .w      STRB     r1,[r7,#0x1e]
        0x08003656:    4a92        .J      LDR      r2,[pc,#584] ; [0x80038a0] = 0x40103040
        0x08003658:    7851        Qx      LDRB     r1,[r2,#1]
        0x0800365a:    4301        .C      ORRS     r1,r1,r0
        0x0800365c:    7051        Qp      STRB     r1,[r2,#1]
        0x0800365e:    7890        .x      LDRB     r0,[r2,#2]
        0x08003660:    21fe        .!      MOVS     r1,#0xfe
        0x08003662:    9107        ..      STR      r1,[sp,#0x1c]
        0x08003664:    4008        .@      ANDS     r0,r0,r1
        0x08003666:    7090        .p      STRB     r0,[r2,#2]
        0x08003668:    7f20         .      LDRB     r0,[r4,#0x1c]
        0x0800366a:    4318        .C      ORRS     r0,r0,r3
        0x0800366c:    7720         w      STRB     r0,[r4,#0x1c]
        0x0800366e:    7f60        `.      LDRB     r0,[r4,#0x1d]
        0x08003670:    2120         !      MOVS     r1,#0x20
        0x08003672:    4301        .C      ORRS     r1,r1,r0
        0x08003674:    7761        aw      STRB     r1,[r4,#0x1d]
        0x08003676:    7fa0        ..      LDRB     r0,[r4,#0x1e]
        0x08003678:    9e04        ..      LDR      r6,[sp,#0x10]
        0x0800367a:    4330        0C      ORRS     r0,r0,r6
        0x0800367c:    77a0        .w      STRB     r0,[r4,#0x1e]
        0x0800367e:    7f20         .      LDRB     r0,[r4,#0x1c]
        0x08003680:    218f        .!      MOVS     r1,#0x8f
        0x08003682:    9105        ..      STR      r1,[sp,#0x14]
        0x08003684:    4008        .@      ANDS     r0,r0,r1
        0x08003686:    7720         w      STRB     r0,[r4,#0x1c]
        0x08003688:    7b78        x{      LDRB     r0,[r7,#0xd]
        0x0800368a:    2103        .!      MOVS     r1,#3
        0x0800368c:    4001        .@      ANDS     r1,r1,r0
        0x0800368e:    310c        .1      ADDS     r1,r1,#0xc
        0x08003690:    7379        ys      STRB     r1,[r7,#0xd]
        0x08003692:    7bb8        .{      LDRB     r0,[r7,#0xe]
        0x08003694:    21c0        .!      MOVS     r1,#0xc0
        0x08003696:    4001        .@      ANDS     r1,r1,r0
        0x08003698:    1d88        ..      ADDS     r0,r1,#6
        0x0800369a:    73b8        .s      STRB     r0,[r7,#0xe]
        0x0800369c:    7cb8        .|      LDRB     r0,[r7,#0x12]
        0x0800369e:    9502        ..      STR      r5,[sp,#8]
        0x080036a0:    4028        (@      ANDS     r0,r0,r5
        0x080036a2:    301e        .0      ADDS     r0,r0,#0x1e
        0x080036a4:    74b8        .t      STRB     r0,[r7,#0x12]
        0x080036a6:    7cf8        .|      LDRB     r0,[r7,#0x13]
        0x080036a8:    4028        (@      ANDS     r0,r0,r5
        0x080036aa:    300e        .0      ADDS     r0,r0,#0xe
        0x080036ac:    74f8        .t      STRB     r0,[r7,#0x13]
        0x080036ae:    7d38        8}      LDRB     r0,[r7,#0x14]
        0x080036b0:    4028        (@      ANDS     r0,r0,r5
        0x080036b2:    300f        .0      ADDS     r0,r0,#0xf
        0x080036b4:    7538        8u      STRB     r0,[r7,#0x14]
        0x080036b6:    7d78        x}      LDRB     r0,[r7,#0x15]
        0x080036b8:    4028        (@      ANDS     r0,r0,r5
        0x080036ba:    300e        .0      ADDS     r0,r0,#0xe
        0x080036bc:    7578        xu      STRB     r0,[r7,#0x15]
        0x080036be:    7db8        .}      LDRB     r0,[r7,#0x16]
        0x080036c0:    4028        (@      ANDS     r0,r0,r5
        0x080036c2:    300b        .0      ADDS     r0,r0,#0xb
        0x080036c4:    75b8        .u      STRB     r0,[r7,#0x16]
        0x080036c6:    7df8        .}      LDRB     r0,[r7,#0x17]
        0x080036c8:    4028        (@      ANDS     r0,r0,r5
        0x080036ca:    300e        .0      ADDS     r0,r0,#0xe
        0x080036cc:    75f8        .u      STRB     r0,[r7,#0x17]
        0x080036ce:    7e38        8~      LDRB     r0,[r7,#0x18]
        0x080036d0:    2066        f       MOVS     r0,#0x66
        0x080036d2:    7638        8v      STRB     r0,[r7,#0x18]
        0x080036d4:    7e79        y~      LDRB     r1,[r7,#0x19]
        0x080036d6:    7678        xv      STRB     r0,[r7,#0x19]
        0x080036d8:    7eb8        .~      LDRB     r0,[r7,#0x1a]
        0x080036da:    2016        .       MOVS     r0,#0x16
        0x080036dc:    76b8        .v      STRB     r0,[r7,#0x1a]
        0x080036de:    7ef9        .~      LDRB     r1,[r7,#0x1b]
        0x080036e0:    76f8        .v      STRB     r0,[r7,#0x1b]
        0x080036e2:    7810        .x      LDRB     r0,[r2,#0]
        0x080036e4:    21fc        .!      MOVS     r1,#0xfc
        0x080036e6:    4001        .@      ANDS     r1,r1,r0
        0x080036e8:    1c48        H.      ADDS     r0,r1,#1
        0x080036ea:    7010        .p      STRB     r0,[r2,#0]
        0x080036ec:    2005        .       MOVS     r0,#5
        0x080036ee:    f7fefa25    ..%.    BL       delay_us ; 0x8001b3c
        0x080036f2:    9906        ..      LDR      r1,[sp,#0x18]
        0x080036f4:    7808        .x      LDRB     r0,[r1,#0]
        0x080036f6:    460c        .F      MOV      r4,r1
        0x080036f8:    f7fefd18    ....    BL       fmcw_afc_freq_set ; 0x800212c
        0x080036fc:    496a        jI      LDR      r1,[pc,#424] ; [0x80038a8] = 0x20001890
        0x080036fe:    7008        .p      STRB     r0,[r1,#0]
        0x08003700:    7f38        8.      LDRB     r0,[r7,#0x1c]
        0x08003702:    4330        0C      ORRS     r0,r0,r6
        0x08003704:    7738        8w      STRB     r0,[r7,#0x1c]
        0x08003706:    1ca0        ..      ADDS     r0,r4,#2
        0x08003708:    9004        ..      STR      r0,[sp,#0x10]
        0x0800370a:    f000fa35    ..5.    BL       radar_rx_pf_cfg ; 0x8003b78
        0x0800370e:    4d65        eM      LDR      r5,[pc,#404] ; [0x80038a4] = 0x40103000
        0x08003710:    7da8        .}      LDRB     r0,[r5,#0x16]
        0x08003712:    21f1        .!      MOVS     r1,#0xf1
        0x08003714:    4001        .@      ANDS     r1,r1,r0
        0x08003716:    310a        .1      ADDS     r1,r1,#0xa
        0x08003718:    75a9        .u      STRB     r1,[r5,#0x16]
        0x0800371a:    7860        `x      LDRB     r0,[r4,#1]
        0x0800371c:    0044        D.      LSLS     r4,r0,#1
        0x0800371e:    4963        cI      LDR      r1,[pc,#396] ; [0x80038ac] = 0x80043c0
        0x08003720:    5d0b        .]      LDRB     r3,[r1,r4]
        0x08003722:    211f        .!      MOVS     r1,#0x1f
        0x08003724:    400b        .@      ANDS     r3,r3,r1
        0x08003726:    7dee        .}      LDRB     r6,[r5,#0x17]
        0x08003728:    9a02        ..      LDR      r2,[sp,#8]
        0x0800372a:    4016        .@      ANDS     r6,r6,r2
        0x0800372c:    199b        ..      ADDS     r3,r3,r6
        0x0800372e:    75eb        .u      STRB     r3,[r5,#0x17]
        0x08003730:    4b5f        _K      LDR      r3,[pc,#380] ; [0x80038b0] = 0x200015c8
        0x08003732:    6018        .`      STR      r0,[r3,#0]
        0x08003734:    485d        ]H      LDR      r0,[pc,#372] ; [0x80038ac] = 0x80043c0
        0x08003736:    1900        ..      ADDS     r0,r0,r4
        0x08003738:    7840        @x      LDRB     r0,[r0,#1]
        0x0800373a:    9103        ..      STR      r1,[sp,#0xc]
        0x0800373c:    4008        .@      ANDS     r0,r0,r1
        0x0800373e:    7e29        )~      LDRB     r1,[r5,#0x18]
        0x08003740:    4011        .@      ANDS     r1,r1,r2
        0x08003742:    1840        @.      ADDS     r0,r0,r1
        0x08003744:    7628        (v      STRB     r0,[r5,#0x18]
        0x08003746:    9808        ..      LDR      r0,[sp,#0x20]
        0x08003748:    f7fef9f8    ....    BL       delay_us ; 0x8001b3c
        0x0800374c:    7bb9        .{      LDRB     r1,[r7,#0xe]
        0x0800374e:    207f        .       MOVS     r0,#0x7f
        0x08003750:    4001        .@      ANDS     r1,r1,r0
        0x08003752:    73b9        .s      STRB     r1,[r7,#0xe]
        0x08003754:    7bfa        .{      LDRB     r2,[r7,#0xf]
        0x08003756:    21ef        .!      MOVS     r1,#0xef
        0x08003758:    400a        .@      ANDS     r2,r2,r1
        0x0800375a:    73fa        .s      STRB     r2,[r7,#0xf]
        0x0800375c:    7c3a        :|      LDRB     r2,[r7,#0x10]
        0x0800375e:    23bd        .#      MOVS     r3,#0xbd
        0x08003760:    4013        .@      ANDS     r3,r3,r2
        0x08003762:    743b        ;t      STRB     r3,[r7,#0x10]
        0x08003764:    7fba        ..      LDRB     r2,[r7,#0x1e]
        0x08003766:    26fd        .&      MOVS     r6,#0xfd
        0x08003768:    4032        2@      ANDS     r2,r2,r6
        0x0800376a:    77ba        .w      STRB     r2,[r7,#0x1e]
        0x0800376c:    4b4c        LK      LDR      r3,[pc,#304] ; [0x80038a0] = 0x40103040
        0x0800376e:    799a        .y      LDRB     r2,[r3,#6]
        0x08003770:    4032        2@      ANDS     r2,r2,r6
        0x08003772:    719a        .q      STRB     r2,[r3,#6]
        0x08003774:    9a06        ..      LDR      r2,[sp,#0x18]
        0x08003776:    7893        .x      LDRB     r3,[r2,#2]
        0x08003778:    2b01        .+      CMP      r3,#1
        0x0800377a:    d102        ..      BNE      0x8003782 ; radar_init_afc + 542
        0x0800377c:    7cea        .|      LDRB     r2,[r5,#0x13]
        0x0800377e:    4002        .@      ANDS     r2,r2,r0
        0x08003780:    74ea        .t      STRB     r2,[r5,#0x13]
        0x08003782:    7d2a        *}      LDRB     r2,[r5,#0x14]
        0x08003784:    400a        .@      ANDS     r2,r2,r1
        0x08003786:    752a        *u      STRB     r2,[r5,#0x14]
        0x08003788:    7daa        .}      LDRB     r2,[r5,#0x16]
        0x0800378a:    9c07        ..      LDR      r4,[sp,#0x1c]
        0x0800378c:    4022        "@      ANDS     r2,r2,r4
        0x0800378e:    462c        ,F      MOV      r4,r5
        0x08003790:    75aa        .u      STRB     r2,[r5,#0x16]
        0x08003792:    7c6a        j|      LDRB     r2,[r5,#0x11]
        0x08003794:    400a        .@      ANDS     r2,r2,r1
        0x08003796:    746a        jt      STRB     r2,[r5,#0x11]
        0x08003798:    782a        *x      LDRB     r2,[r5,#0]
        0x0800379a:    400a        .@      ANDS     r2,r2,r1
        0x0800379c:    702a        *p      STRB     r2,[r5,#0]
        0x0800379e:    7a2a        *z      LDRB     r2,[r5,#8]
        0x080037a0:    4032        2@      ANDS     r2,r2,r6
        0x080037a2:    722a        *r      STRB     r2,[r5,#8]
        0x080037a4:    7cea        .|      LDRB     r2,[r5,#0x13]
        0x080037a6:    400a        .@      ANDS     r2,r2,r1
        0x080037a8:    74ea        .t      STRB     r2,[r5,#0x13]
        0x080037aa:    792a        *y      LDRB     r2,[r5,#4]
        0x080037ac:    400a        .@      ANDS     r2,r2,r1
        0x080037ae:    712a        *q      STRB     r2,[r5,#4]
        0x080037b0:    7b2a        *{      LDRB     r2,[r5,#0xc]
        0x080037b2:    4032        2@      ANDS     r2,r2,r6
        0x080037b4:    732a        *s      STRB     r2,[r5,#0xc]
        0x080037b6:    7d6d        m}      LDRB     r5,[r5,#0x15]
        0x080037b8:    22df        ."      MOVS     r2,#0xdf
        0x080037ba:    9206        ..      STR      r2,[sp,#0x18]
        0x080037bc:    4015        .@      ANDS     r5,r5,r2
        0x080037be:    7565        eu      STRB     r5,[r4,#0x15]
        0x080037c0:    9608        ..      STR      r6,[sp,#0x20]
        0x080037c2:    7b26        &{      LDRB     r6,[r4,#0xc]
        0x080037c4:    25fb        .%      MOVS     r5,#0xfb
        0x080037c6:    402e        .@      ANDS     r6,r6,r5
        0x080037c8:    7326        &s      STRB     r6,[r4,#0xc]
        0x080037ca:    2b01        .+      CMP      r3,#1
        0x080037cc:    d102        ..      BNE      0x80037d4 ; radar_init_afc + 624
        0x080037ce:    7a23        #z      LDRB     r3,[r4,#8]
        0x080037d0:    402b        +@      ANDS     r3,r3,r5
        0x080037d2:    7223        #r      STRB     r3,[r4,#8]
        0x080037d4:    7d63        c}      LDRB     r3,[r4,#0x15]
        0x080037d6:    22bf        ."      MOVS     r2,#0xbf
        0x080037d8:    9201        ..      STR      r2,[sp,#4]
        0x080037da:    4013        .@      ANDS     r3,r3,r2
        0x080037dc:    7563        cu      STRB     r3,[r4,#0x15]
        0x080037de:    4a30        0J      LDR      r2,[pc,#192] ; [0x80038a0] = 0x40103040
        0x080037e0:    7953        Sy      LDRB     r3,[r2,#5]
        0x080037e2:    4626        &F      MOV      r6,r4
        0x080037e4:    9c07        ..      LDR      r4,[sp,#0x1c]
        0x080037e6:    4023        #@      ANDS     r3,r3,r4
        0x080037e8:    7153        Sq      STRB     r3,[r2,#5]
        0x080037ea:    7b3b        ;{      LDRB     r3,[r7,#0xc]
        0x080037ec:    4023        #@      ANDS     r3,r3,r4
        0x080037ee:    733b        ;s      STRB     r3,[r7,#0xc]
        0x080037f0:    7e73        s~      LDRB     r3,[r6,#0x19]
        0x080037f2:    4003        .@      ANDS     r3,r3,r0
        0x080037f4:    7673        sv      STRB     r3,[r6,#0x19]
        0x080037f6:    7afb        .z      LDRB     r3,[r7,#0xb]
        0x080037f8:    25bb        .%      MOVS     r5,#0xbb
        0x080037fa:    401d        .@      ANDS     r5,r5,r3
        0x080037fc:    72fd        .r      STRB     r5,[r7,#0xb]
        0x080037fe:    7c7b        {|      LDRB     r3,[r7,#0x11]
        0x08003800:    400b        .@      ANDS     r3,r3,r1
        0x08003802:    747b        {t      STRB     r3,[r7,#0x11]
        0x08003804:    7f39        9.      LDRB     r1,[r7,#0x1c]
        0x08003806:    23de        .#      MOVS     r3,#0xde
        0x08003808:    9302        ..      STR      r3,[sp,#8]
        0x0800380a:    4019        .@      ANDS     r1,r1,r3
        0x0800380c:    7739        9w      STRB     r1,[r7,#0x1c]
        0x0800380e:    7fb9        ..      LDRB     r1,[r7,#0x1e]
        0x08003810:    4021        !@      ANDS     r1,r1,r4
        0x08003812:    77b9        .w      STRB     r1,[r7,#0x1e]
        0x08003814:    7851        Qx      LDRB     r1,[r2,#1]
        0x08003816:    4001        .@      ANDS     r1,r1,r0
        0x08003818:    7051        Qp      STRB     r1,[r2,#1]
        0x0800381a:    7890        .x      LDRB     r0,[r2,#2]
        0x0800381c:    4020         @      ANDS     r0,r0,r4
        0x0800381e:    7090        .p      STRB     r0,[r2,#2]
        0x08003820:    7f30        0.      LDRB     r0,[r6,#0x1c]
        0x08003822:    4020         @      ANDS     r0,r0,r4
        0x08003824:    7730        0w      STRB     r0,[r6,#0x1c]
        0x08003826:    7f70        p.      LDRB     r0,[r6,#0x1d]
        0x08003828:    9906        ..      LDR      r1,[sp,#0x18]
        0x0800382a:    4008        .@      ANDS     r0,r0,r1
        0x0800382c:    7770        pw      STRB     r0,[r6,#0x1d]
        0x0800382e:    7fb0        ..      LDRB     r0,[r6,#0x1e]
        0x08003830:    9d01        ..      LDR      r5,[sp,#4]
        0x08003832:    4028        (@      ANDS     r0,r0,r5
        0x08003834:    77b0        .w      STRB     r0,[r6,#0x1e]
        0x08003836:    7f30        0.      LDRB     r0,[r6,#0x1c]
        0x08003838:    9905        ..      LDR      r1,[sp,#0x14]
        0x0800383a:    4008        .@      ANDS     r0,r0,r1
        0x0800383c:    3020         0      ADDS     r0,r0,#0x20
        0x0800383e:    7730        0w      STRB     r0,[r6,#0x1c]
        0x08003840:    7f38        8.      LDRB     r0,[r7,#0x1c]
        0x08003842:    4028        (@      ANDS     r0,r0,r5
        0x08003844:    7738        8w      STRB     r0,[r7,#0x1c]
        0x08003846:    f7fffaa1    ....    BL       pmu_rf_pwr_off ; 0x8002d8c
        0x0800384a:    7bb8        .{      LDRB     r0,[r7,#0xe]
        0x0800384c:    4028        (@      ANDS     r0,r0,r5
        0x0800384e:    73b8        .s      STRB     r0,[r7,#0xe]
        0x08003850:    7bf8        .{      LDRB     r0,[r7,#0xf]
        0x08003852:    21f7        .!      MOVS     r1,#0xf7
        0x08003854:    4008        .@      ANDS     r0,r0,r1
        0x08003856:    73f8        .s      STRB     r0,[r7,#0xf]
        0x08003858:    7c38        8|      LDRB     r0,[r7,#0x10]
        0x0800385a:    9a02        ..      LDR      r2,[sp,#8]
        0x0800385c:    4010        .@      ANDS     r0,r0,r2
        0x0800385e:    7438        8t      STRB     r0,[r7,#0x10]
        0x08003860:    7c78        x|      LDRB     r0,[r7,#0x11]
        0x08003862:    4008        .@      ANDS     r0,r0,r1
        0x08003864:    7478        xt      STRB     r0,[r7,#0x11]
        0x08003866:    7ff0        ..      LDRB     r0,[r6,#0x1f]
        0x08003868:    9903        ..      LDR      r1,[sp,#0xc]
        0x0800386a:    4008        .@      ANDS     r0,r0,r1
        0x0800386c:    77f0        .w      STRB     r0,[r6,#0x1f]
        0x0800386e:    7938        8y      LDRB     r0,[r7,#4]
        0x08003870:    9908        ..      LDR      r1,[sp,#0x20]
        0x08003872:    4008        .@      ANDS     r0,r0,r1
        0x08003874:    7138        8q      STRB     r0,[r7,#4]
        0x08003876:    7838        8x      LDRB     r0,[r7,#0]
        0x08003878:    4020         @      ANDS     r0,r0,r4
        0x0800387a:    7038        8p      STRB     r0,[r7,#0]
        0x0800387c:    78b8        .x      LDRB     r0,[r7,#2]
        0x0800387e:    4020         @      ANDS     r0,r0,r4
        0x08003880:    70b8        .p      STRB     r0,[r7,#2]
        0x08003882:    7938        8y      LDRB     r0,[r7,#4]
        0x08003884:    4020         @      ANDS     r0,r0,r4
        0x08003886:    7138        8q      STRB     r0,[r7,#4]
        0x08003888:    9804        ..      LDR      r0,[sp,#0x10]
        0x0800388a:    7800        .x      LDRB     r0,[r0,#0]
        0x0800388c:    49aa        .I      LDR      r1,[pc,#680] ; [0x8003b38] = 0x20001830
        0x0800388e:    7008        .p      STRB     r0,[r1,#0]
        0x08003890:    b009        ..      ADD      sp,sp,#0x24
        0x08003892:    bdf0        ..      POP      {r4-r7,pc}
    $d.75
    __arm_cp.37_0
        0x08003894:    0027ac40    @.'.    DCD    2600000
    __arm_cp.37_1
        0x08003898:    40103450    P4.@    DCD    1074803792
    __arm_cp.37_2
        0x0800389c:    40103020     0.@    DCD    1074802720
    __arm_cp.37_3
        0x080038a0:    40103040    @0.@    DCD    1074802752
    __arm_cp.37_4
        0x080038a4:    40103000    .0.@    DCD    1074802688
    __arm_cp.37_5
        0x080038a8:    20001890    ...     DCD    536877200
    __arm_cp.37_6
        0x080038ac:    080043c0    .C..    DCD    134235072
    __arm_cp.37_7
        0x080038b0:    200015c8    ...     DCD    536876488
    __arm_cp.37_8
        0x080038b4:    20001830    0..     DCD    536877104
    $t.16
    radar_irq_enable
        0x080038b8:    4a29        )J      LDR      r2,[pc,#164] ; [0x8003960] = 0x40010034
        0x080038ba:    2800        .(      CMP      r0,#0
        0x080038bc:    d002        ..      BEQ      0x80038c4 ; radar_irq_enable + 12
        0x080038be:    6810        .h      LDR      r0,[r2,#0]
        0x080038c0:    4308        .C      ORRS     r0,r0,r1
        0x080038c2:    e001        ..      B        0x80038c8 ; radar_irq_enable + 16
        0x080038c4:    6810        .h      LDR      r0,[r2,#0]
        0x080038c6:    4388        .C      BICS     r0,r0,r1
        0x080038c8:    6010        .`      STR      r0,[r2,#0]
        0x080038ca:    4770        pG      BX       lr
    radar_isr
        0x080038cc:    b5f0        ..      PUSH     {r4-r7,lr}
        0x080038ce:    b081        ..      SUB      sp,sp,#4
        0x080038d0:    4821        !H      LDR      r0,[pc,#132] ; [0x8003958] = 0x200017d0
        0x080038d2:    7805        .x      LDRB     r5,[r0,#0]
        0x080038d4:    4821        !H      LDR      r0,[pc,#132] ; [0x800395c] = 0x200017c8
        0x080038d6:    7806        .x      LDRB     r6,[r0,#0]
        0x080038d8:    4f21        !O      LDR      r7,[pc,#132] ; [0x8003960] = 0x40010034
        0x080038da:    687c        |h      LDR      r4,[r7,#4]
        0x080038dc:    0620         .      LSLS     r0,r4,#24
        0x080038de:    d41b        ..      BMI      0x8003918 ; radar_isr + 76
        0x080038e0:    0660        `.      LSLS     r0,r4,#25
        0x080038e2:    d52d        -.      BPL      0x8003940 ; radar_isr + 116
        0x080038e4:    481f        .H      LDR      r0,[pc,#124] ; [0x8003964] = 0x200017d1
        0x080038e6:    7800        .x      LDRB     r0,[r0,#0]
        0x080038e8:    2800        .(      CMP      r0,#0
        0x080038ea:    d00f        ..      BEQ      0x800390c ; radar_isr + 64
        0x080038ec:    4630        0F      MOV      r0,r6
        0x080038ee:    f000fb45    ..E.    BL       timer_start ; 0x8003f7c
        0x080038f2:    4628        (F      MOV      r0,r5
        0x080038f4:    f000fb42    ..B.    BL       timer_start ; 0x8003f7c
        0x080038f8:    481c        .H      LDR      r0,[pc,#112] ; [0x800396c] = 0x200017c4
        0x080038fa:    6801        .h      LDR      r1,[r0,#0]
        0x080038fc:    4630        0F      MOV      r0,r6
        0x080038fe:    f000fb51    ..Q.    BL       timer_value_set ; 0x8003fa4
        0x08003902:    481b        .H      LDR      r0,[pc,#108] ; [0x8003970] = 0x200017cc
        0x08003904:    6801        .h      LDR      r1,[r0,#0]
        0x08003906:    4628        (F      MOV      r0,r5
        0x08003908:    f000fb4c    ..L.    BL       timer_value_set ; 0x8003fa4
        0x0800390c:    2001        .       MOVS     r0,#1
        0x0800390e:    0380        ..      LSLS     r0,r0,#14
        0x08003910:    6839        9h      LDR      r1,[r7,#0]
        0x08003912:    4301        .C      ORRS     r1,r1,r0
        0x08003914:    6039        9`      STR      r1,[r7,#0]
        0x08003916:    e013        ..      B        0x8003940 ; radar_isr + 116
        0x08003918:    4812        .H      LDR      r0,[pc,#72] ; [0x8003964] = 0x200017d1
        0x0800391a:    7800        .x      LDRB     r0,[r0,#0]
        0x0800391c:    2800        .(      CMP      r0,#0
        0x0800391e:    d005        ..      BEQ      0x800392c ; radar_isr + 96
        0x08003920:    4630        0F      MOV      r0,r6
        0x08003922:    f000fb35    ..5.    BL       timer_stop ; 0x8003f90
        0x08003926:    4628        (F      MOV      r0,r5
        0x08003928:    f000fb32    ..2.    BL       timer_stop ; 0x8003f90
        0x0800392c:    2001        .       MOVS     r0,#1
        0x0800392e:    03c0        ..      LSLS     r0,r0,#15
        0x08003930:    6839        9h      LDR      r1,[r7,#0]
        0x08003932:    4301        .C      ORRS     r1,r1,r0
        0x08003934:    6039        9`      STR      r1,[r7,#0]
        0x08003936:    480c        .H      LDR      r0,[pc,#48] ; [0x8003968] = 0x2000182c
        0x08003938:    6800        .h      LDR      r0,[r0,#0]
        0x0800393a:    2800        .(      CMP      r0,#0
        0x0800393c:    d000        ..      BEQ      0x8003940 ; radar_isr + 116
        0x0800393e:    4780        .G      BLX      r0
        0x08003940:    0720         .      LSLS     r0,r4,#28
        0x08003942:    d003        ..      BEQ      0x800394c ; radar_isr + 128
        0x08003944:    4620         F      MOV      r0,r4
        0x08003946:    f7fefb1b    ....    BL       fft_isr ; 0x8001f80
        0x0800394a:    e003        ..      B        0x8003954 ; radar_isr + 136
        0x0800394c:    06a0        ..      LSLS     r0,r4,#26
        0x0800394e:    d501        ..      BPL      0x8003954 ; radar_isr + 136
        0x08003950:    f7fdfdb8    ....    BL       cfar_isr ; 0x80014c4
        0x08003954:    b001        ..      ADD      sp,sp,#4
        0x08003956:    bdf0        ..      POP      {r4-r7,pc}
    $d.19
    __arm_cp.9_0
        0x08003958:    200017d0    ...     DCD    536877008
    __arm_cp.9_1
        0x0800395c:    200017c8    ...     DCD    536877000
    __arm_cp.9_2
        0x08003960:    40010034    4..@    DCD    1073807412
    __arm_cp.9_3
        0x08003964:    200017d1    ...     DCD    536877009
    __arm_cp.9_4
        0x08003968:    2000182c    ,..     DCD    536877100
    __arm_cp.9_5
        0x0800396c:    200017c4    ...     DCD    536876996
    __arm_cp.9_6
        0x08003970:    200017cc    ...     DCD    536877004
    $t.50
    radar_rf_pwr_off
        0x08003974:    b580        ..      PUSH     {r7,lr}
        0x08003976:    4870        pH      LDR      r0,[pc,#448] ; [0x8003b38] = 0x20001830
        0x08003978:    7800        .x      LDRB     r0,[r0,#0]
        0x0800397a:    f7fffafb    ....    BL       radar_deinit ; 0x8002f74
        0x0800397e:    bd80        ..      POP      {r7,pc}
    radar_rf_pwr_on
        0x08003980:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08003982:    b085        ..      SUB      sp,sp,#0x14
        0x08003984:    486c        lH      LDR      r0,[pc,#432] ; [0x8003b38] = 0x20001830
        0x08003986:    7800        .x      LDRB     r0,[r0,#0]
        0x08003988:    9004        ..      STR      r0,[sp,#0x10]
        0x0800398a:    f7fffa19    ....    BL       pmu_version_id_get ; 0x8002dc0
        0x0800398e:    0901        ..      LSRS     r1,r0,#4
        0x08003990:    0100        ..      LSLS     r0,r0,#4
        0x08003992:    1840        @.      ADDS     r0,r0,r1
        0x08003994:    b2c4        ..      UXTB     r4,r0
        0x08003996:    f000fbdb    ....    BL       $Ven$TT$L$$critical_section_start ; 0x8004150
        0x0800399a:    f7fff9fd    ....    BL       pmu_rf_pwr_on ; 0x8002d98
        0x0800399e:    4867        gH      LDR      r0,[pc,#412] ; [0x8003b3c] = 0x40103450
        0x080039a0:    2c03        .,      CMP      r4,#3
        0x080039a2:    d805        ..      BHI      0x80039b0 ; radar_rf_pwr_on + 48
        0x080039a4:    7800        .x      LDRB     r0,[r0,#0]
        0x080039a6:    9003        ..      STR      r0,[sp,#0xc]
        0x080039a8:    2007        .       MOVS     r0,#7
        0x080039aa:    f7fff9fd    ....    BL       pmu_set_dig_vcore ; 0x8002da8
        0x080039ae:    e001        ..      B        0x80039b4 ; radar_rf_pwr_on + 52
        0x080039b0:    2000        .       MOVS     r0,#0
        0x080039b2:    9003        ..      STR      r0,[sp,#0xc]
        0x080039b4:    2501        .%      MOVS     r5,#1
        0x080039b6:    4628        (F      MOV      r0,r5
        0x080039b8:    f7fef8c0    ....    BL       delay_us ; 0x8001b3c
        0x080039bc:    4f60        `O      LDR      r7,[pc,#384] ; [0x8003b40] = 0x40103020
        0x080039be:    7838        8x      LDRB     r0,[r7,#0]
        0x080039c0:    4328        (C      ORRS     r0,r0,r5
        0x080039c2:    7038        8p      STRB     r0,[r7,#0]
        0x080039c4:    78b8        .x      LDRB     r0,[r7,#2]
        0x080039c6:    4328        (C      ORRS     r0,r0,r5
        0x080039c8:    70b8        .p      STRB     r0,[r7,#2]
        0x080039ca:    7938        8y      LDRB     r0,[r7,#4]
        0x080039cc:    4328        (C      ORRS     r0,r0,r5
        0x080039ce:    7138        8q      STRB     r0,[r7,#4]
        0x080039d0:    2602        .&      MOVS     r6,#2
        0x080039d2:    4630        0F      MOV      r0,r6
        0x080039d4:    f7fef8b2    ....    BL       delay_us ; 0x8001b3c
        0x080039d8:    2c03        .,      CMP      r4,#3
        0x080039da:    d802        ..      BHI      0x80039e2 ; radar_rf_pwr_on + 98
        0x080039dc:    4857        WH      LDR      r0,[pc,#348] ; [0x8003b3c] = 0x40103450
        0x080039de:    9903        ..      LDR      r1,[sp,#0xc]
        0x080039e0:    7001        .p      STRB     r1,[r0,#0]
        0x080039e2:    f000fbbb    ....    BL       $Ven$TT$L$$critical_section_end ; 0x800415c
        0x080039e6:    7bb8        .{      LDRB     r0,[r7,#0xe]
        0x080039e8:    2180        .!      MOVS     r1,#0x80
        0x080039ea:    9103        ..      STR      r1,[sp,#0xc]
        0x080039ec:    4308        .C      ORRS     r0,r0,r1
        0x080039ee:    73b8        .s      STRB     r0,[r7,#0xe]
        0x080039f0:    7bf8        .{      LDRB     r0,[r7,#0xf]
        0x080039f2:    2110        .!      MOVS     r1,#0x10
        0x080039f4:    9101        ..      STR      r1,[sp,#4]
        0x080039f6:    4308        .C      ORRS     r0,r0,r1
        0x080039f8:    73f8        .s      STRB     r0,[r7,#0xf]
        0x080039fa:    7c38        8|      LDRB     r0,[r7,#0x10]
        0x080039fc:    2342        B#      MOVS     r3,#0x42
        0x080039fe:    4303        .C      ORRS     r3,r3,r0
        0x08003a00:    743b        ;t      STRB     r3,[r7,#0x10]
        0x08003a02:    7fb8        ..      LDRB     r0,[r7,#0x1e]
        0x08003a04:    4330        0C      ORRS     r0,r0,r6
        0x08003a06:    77b8        .w      STRB     r0,[r7,#0x1e]
        0x08003a08:    494e        NI      LDR      r1,[pc,#312] ; [0x8003b44] = 0x40103041
        0x08003a0a:    7948        Hy      LDRB     r0,[r1,#5]
        0x08003a0c:    4330        0C      ORRS     r0,r0,r6
        0x08003a0e:    7148        Hq      STRB     r0,[r1,#5]
        0x08003a10:    7bbb        .{      LDRB     r3,[r7,#0xe]
        0x08003a12:    2040        @       MOVS     r0,#0x40
        0x08003a14:    9002        ..      STR      r0,[sp,#8]
        0x08003a16:    4303        .C      ORRS     r3,r3,r0
        0x08003a18:    73bb        .s      STRB     r3,[r7,#0xe]
        0x08003a1a:    7bfb        .{      LDRB     r3,[r7,#0xf]
        0x08003a1c:    2408        .$      MOVS     r4,#8
        0x08003a1e:    4323        #C      ORRS     r3,r3,r4
        0x08003a20:    73fb        .s      STRB     r3,[r7,#0xf]
        0x08003a22:    7c38        8|      LDRB     r0,[r7,#0x10]
        0x08003a24:    2321        !#      MOVS     r3,#0x21
        0x08003a26:    4318        .C      ORRS     r0,r0,r3
        0x08003a28:    7438        8t      STRB     r0,[r7,#0x10]
        0x08003a2a:    7c78        x|      LDRB     r0,[r7,#0x11]
        0x08003a2c:    4320         C      ORRS     r0,r0,r4
        0x08003a2e:    7478        xt      STRB     r0,[r7,#0x11]
        0x08003a30:    4c50        PL      LDR      r4,[pc,#320] ; [0x8003b74] = 0x40103000
        0x08003a32:    7fe0        ..      LDRB     r0,[r4,#0x1f]
        0x08003a34:    22e0        ."      MOVS     r2,#0xe0
        0x08003a36:    4302        .C      ORRS     r2,r2,r0
        0x08003a38:    77e2        .w      STRB     r2,[r4,#0x1f]
        0x08003a3a:    7938        8y      LDRB     r0,[r7,#4]
        0x08003a3c:    4330        0C      ORRS     r0,r0,r6
        0x08003a3e:    7138        8q      STRB     r0,[r7,#4]
        0x08003a40:    7af8        .z      LDRB     r0,[r7,#0xb]
        0x08003a42:    2244        D"      MOVS     r2,#0x44
        0x08003a44:    4302        .C      ORRS     r2,r2,r0
        0x08003a46:    72fa        .r      STRB     r2,[r7,#0xb]
        0x08003a48:    7c78        x|      LDRB     r0,[r7,#0x11]
        0x08003a4a:    9a01        ..      LDR      r2,[sp,#4]
        0x08003a4c:    4310        .C      ORRS     r0,r0,r2
        0x08003a4e:    7478        xt      STRB     r0,[r7,#0x11]
        0x08003a50:    7f38        8.      LDRB     r0,[r7,#0x1c]
        0x08003a52:    4318        .C      ORRS     r0,r0,r3
        0x08003a54:    7738        8w      STRB     r0,[r7,#0x1c]
        0x08003a56:    7fb8        ..      LDRB     r0,[r7,#0x1e]
        0x08003a58:    4328        (C      ORRS     r0,r0,r5
        0x08003a5a:    77b8        .w      STRB     r0,[r7,#0x1e]
        0x08003a5c:    7808        .x      LDRB     r0,[r1,#0]
        0x08003a5e:    9a03        ..      LDR      r2,[sp,#0xc]
        0x08003a60:    4310        .C      ORRS     r0,r0,r2
        0x08003a62:    7008        .p      STRB     r0,[r1,#0]
        0x08003a64:    7848        Hx      LDRB     r0,[r1,#1]
        0x08003a66:    22fe        ."      MOVS     r2,#0xfe
        0x08003a68:    9203        ..      STR      r2,[sp,#0xc]
        0x08003a6a:    4010        .@      ANDS     r0,r0,r2
        0x08003a6c:    7048        Hp      STRB     r0,[r1,#1]
        0x08003a6e:    7f20         .      LDRB     r0,[r4,#0x1c]
        0x08003a70:    4328        (C      ORRS     r0,r0,r5
        0x08003a72:    7720         w      STRB     r0,[r4,#0x1c]
        0x08003a74:    7f60        `.      LDRB     r0,[r4,#0x1d]
        0x08003a76:    2520         %      MOVS     r5,#0x20
        0x08003a78:    4328        (C      ORRS     r0,r0,r5
        0x08003a7a:    7760        `w      STRB     r0,[r4,#0x1d]
        0x08003a7c:    7fa0        ..      LDRB     r0,[r4,#0x1e]
        0x08003a7e:    9902        ..      LDR      r1,[sp,#8]
        0x08003a80:    4308        .C      ORRS     r0,r0,r1
        0x08003a82:    77a0        .w      STRB     r0,[r4,#0x1e]
        0x08003a84:    7f20         .      LDRB     r0,[r4,#0x1c]
        0x08003a86:    228f        ."      MOVS     r2,#0x8f
        0x08003a88:    4002        .@      ANDS     r2,r2,r0
        0x08003a8a:    7722        "w      STRB     r2,[r4,#0x1c]
        0x08003a8c:    7f38        8.      LDRB     r0,[r7,#0x1c]
        0x08003a8e:    4308        .C      ORRS     r0,r0,r1
        0x08003a90:    7738        8w      STRB     r0,[r7,#0x1c]
        0x08003a92:    9e04        ..      LDR      r6,[sp,#0x10]
        0x08003a94:    4630        0F      MOV      r0,r6
        0x08003a96:    f000f9e3    ....    BL       rf_ldo_sdm_en_set ; 0x8003e60
        0x08003a9a:    7921        !y      LDRB     r1,[r4,#4]
        0x08003a9c:    2017        .       MOVS     r0,#0x17
        0x08003a9e:    4301        .C      ORRS     r1,r1,r0
        0x08003aa0:    7121        !q      STRB     r1,[r4,#4]
        0x08003aa2:    7b22        "{      LDRB     r2,[r4,#0xc]
        0x08003aa4:    2103        .!      MOVS     r1,#3
        0x08003aa6:    430a        .C      ORRS     r2,r2,r1
        0x08003aa8:    7322        "s      STRB     r2,[r4,#0xc]
        0x08003aaa:    2e01        ..      CMP      r6,#1
        0x08003aac:    d105        ..      BNE      0x8003aba ; radar_rf_pwr_on + 314
        0x08003aae:    7822        "x      LDRB     r2,[r4,#0]
        0x08003ab0:    4302        .C      ORRS     r2,r2,r0
        0x08003ab2:    7022        "p      STRB     r2,[r4,#0]
        0x08003ab4:    7a20         z      LDRB     r0,[r4,#8]
        0x08003ab6:    4308        .C      ORRS     r0,r0,r1
        0x08003ab8:    7220         r      STRB     r0,[r4,#8]
        0x08003aba:    7d60        `}      LDRB     r0,[r4,#0x15]
        0x08003abc:    4328        (C      ORRS     r0,r0,r5
        0x08003abe:    7560        `u      STRB     r0,[r4,#0x15]
        0x08003ac0:    2001        .       MOVS     r0,#1
        0x08003ac2:    f7fef83b    ..;.    BL       delay_us ; 0x8001b3c
        0x08003ac6:    7bb8        .{      LDRB     r0,[r7,#0xe]
        0x08003ac8:    227f        ."      MOVS     r2,#0x7f
        0x08003aca:    4010        .@      ANDS     r0,r0,r2
        0x08003acc:    73b8        .s      STRB     r0,[r7,#0xe]
        0x08003ace:    7bf9        .{      LDRB     r1,[r7,#0xf]
        0x08003ad0:    20ef        .       MOVS     r0,#0xef
        0x08003ad2:    4001        .@      ANDS     r1,r1,r0
        0x08003ad4:    73f9        .s      STRB     r1,[r7,#0xf]
        0x08003ad6:    7c39        9|      LDRB     r1,[r7,#0x10]
        0x08003ad8:    23bd        .#      MOVS     r3,#0xbd
        0x08003ada:    400b        .@      ANDS     r3,r3,r1
        0x08003adc:    743b        ;t      STRB     r3,[r7,#0x10]
        0x08003ade:    7fbb        ..      LDRB     r3,[r7,#0x1e]
        0x08003ae0:    21fd        .!      MOVS     r1,#0xfd
        0x08003ae2:    400b        .@      ANDS     r3,r3,r1
        0x08003ae4:    77bb        .w      STRB     r3,[r7,#0x1e]
        0x08003ae6:    4d17        .M      LDR      r5,[pc,#92] ; [0x8003b44] = 0x40103041
        0x08003ae8:    796b        ky      LDRB     r3,[r5,#5]
        0x08003aea:    400b        .@      ANDS     r3,r3,r1
        0x08003aec:    716b        kq      STRB     r3,[r5,#5]
        0x08003aee:    9b04        ..      LDR      r3,[sp,#0x10]
        0x08003af0:    2b01        .+      CMP      r3,#1
        0x08003af2:    d102        ..      BNE      0x8003afa ; radar_rf_pwr_on + 378
        0x08003af4:    7ce3        .|      LDRB     r3,[r4,#0x13]
        0x08003af6:    4013        .@      ANDS     r3,r3,r2
        0x08003af8:    74e3        .t      STRB     r3,[r4,#0x13]
        0x08003afa:    7d22        "}      LDRB     r2,[r4,#0x14]
        0x08003afc:    4002        .@      ANDS     r2,r2,r0
        0x08003afe:    7522        "u      STRB     r2,[r4,#0x14]
        0x08003b00:    7da2        .}      LDRB     r2,[r4,#0x16]
        0x08003b02:    9b03        ..      LDR      r3,[sp,#0xc]
        0x08003b04:    401a        .@      ANDS     r2,r2,r3
        0x08003b06:    75a2        .u      STRB     r2,[r4,#0x16]
        0x08003b08:    7c62        b|      LDRB     r2,[r4,#0x11]
        0x08003b0a:    4002        .@      ANDS     r2,r2,r0
        0x08003b0c:    7462        bt      STRB     r2,[r4,#0x11]
        0x08003b0e:    7822        "x      LDRB     r2,[r4,#0]
        0x08003b10:    4002        .@      ANDS     r2,r2,r0
        0x08003b12:    7022        "p      STRB     r2,[r4,#0]
        0x08003b14:    7a22        "z      LDRB     r2,[r4,#8]
        0x08003b16:    400a        .@      ANDS     r2,r2,r1
        0x08003b18:    7222        "r      STRB     r2,[r4,#8]
        0x08003b1a:    7ce2        .|      LDRB     r2,[r4,#0x13]
        0x08003b1c:    4002        .@      ANDS     r2,r2,r0
        0x08003b1e:    74e2        .t      STRB     r2,[r4,#0x13]
        0x08003b20:    7922        "y      LDRB     r2,[r4,#4]
        0x08003b22:    4002        .@      ANDS     r2,r2,r0
        0x08003b24:    7122        "q      STRB     r2,[r4,#4]
        0x08003b26:    7b20         {      LDRB     r0,[r4,#0xc]
        0x08003b28:    4008        .@      ANDS     r0,r0,r1
        0x08003b2a:    7320         s      STRB     r0,[r4,#0xc]
        0x08003b2c:    7d60        `}      LDRB     r0,[r4,#0x15]
        0x08003b2e:    21df        .!      MOVS     r1,#0xdf
        0x08003b30:    4001        .@      ANDS     r1,r1,r0
        0x08003b32:    7561        au      STRB     r1,[r4,#0x15]
        0x08003b34:    b005        ..      ADD      sp,sp,#0x14
        0x08003b36:    bdf0        ..      POP      {r4-r7,pc}
    $d.49
    __arm_cp.24_0
        0x08003b38:    20001830    0..     DCD    536877104
    __arm_cp.24_1
        0x08003b3c:    40103450    P4.@    DCD    1074803792
    __arm_cp.24_2
        0x08003b40:    40103020     0.@    DCD    1074802720
    __arm_cp.24_3
        0x08003b44:    40103041    A0.@    DCD    1074802753
    $t.100
    radar_rx_ch_get
        0x08003b48:    2001        .       MOVS     r0,#1
        0x08003b4a:    4770        pG      BX       lr
    radar_rx_mxbuf_off
        0x08003b4c:    4809        .H      LDR      r0,[pc,#36] ; [0x8003b74] = 0x40103000
        0x08003b4e:    7801        .x      LDRB     r1,[r0,#0]
        0x08003b50:    22fd        ."      MOVS     r2,#0xfd
        0x08003b52:    4011        .@      ANDS     r1,r1,r2
        0x08003b54:    7001        .p      STRB     r1,[r0,#0]
        0x08003b56:    7901        .y      LDRB     r1,[r0,#4]
        0x08003b58:    4011        .@      ANDS     r1,r1,r2
        0x08003b5a:    7101        .q      STRB     r1,[r0,#4]
        0x08003b5c:    4770        pG      BX       lr
        0x08003b5e:    46c0        .F      MOV      r8,r8
    radar_rx_mxbuf_on
        0x08003b60:    4804        .H      LDR      r0,[pc,#16] ; [0x8003b74] = 0x40103000
        0x08003b62:    7801        .x      LDRB     r1,[r0,#0]
        0x08003b64:    2202        ."      MOVS     r2,#2
        0x08003b66:    4311        .C      ORRS     r1,r1,r2
        0x08003b68:    7001        .p      STRB     r1,[r0,#0]
        0x08003b6a:    7901        .y      LDRB     r1,[r0,#4]
        0x08003b6c:    4311        .C      ORRS     r1,r1,r2
        0x08003b6e:    7101        .q      STRB     r1,[r0,#4]
        0x08003b70:    4770        pG      BX       lr
        0x08003b72:    46c0        .F      MOV      r8,r8
    $d.15
    __arm_cp.7_0
        0x08003b74:    40103000    .0.@    DCD    1074802688
    $t.76
    radar_rx_pf_cfg
        0x08003b78:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08003b7a:    b083        ..      SUB      sp,sp,#0xc
        0x08003b7c:    4926        &I      LDR      r1,[pc,#152] ; [0x8003c18] = 0x40103002
        0x08003b7e:    2284        ."      MOVS     r2,#0x84
        0x08003b80:    9201        ..      STR      r2,[sp,#4]
        0x08003b82:    70ca        .p      STRB     r2,[r1,#3]
        0x08003b84:    7842        Bx      LDRB     r2,[r0,#1]
        0x08003b86:    2707        .'      MOVS     r7,#7
        0x08003b88:    403a        :@      ANDS     r2,r2,r7
        0x08003b8a:    7883        .x      LDRB     r3,[r0,#2]
        0x08003b8c:    075c        \.      LSLS     r4,r3,#29
        0x08003b8e:    0ea4        ..      LSRS     r4,r4,#26
        0x08003b90:    18a2        ..      ADDS     r2,r4,r2
        0x08003b92:    9200        ..      STR      r2,[sp,#0]
        0x08003b94:    710a        .q      STRB     r2,[r1,#4]
        0x08003b96:    2610        .&      MOVS     r6,#0x10
        0x08003b98:    714e        Nq      STRB     r6,[r1,#5]
        0x08003b9a:    7902        .y      LDRB     r2,[r0,#4]
        0x08003b9c:    9202        ..      STR      r2,[sp,#8]
        0x08003b9e:    403a        :@      ANDS     r2,r2,r7
        0x08003ba0:    78c4        .x      LDRB     r4,[r0,#3]
        0x08003ba2:    0764        d.      LSLS     r4,r4,#29
        0x08003ba4:    0ea4        ..      LSRS     r4,r4,#26
        0x08003ba6:    18a2        ..      ADDS     r2,r4,r2
        0x08003ba8:    72ca        .r      STRB     r2,[r1,#0xb]
        0x08003baa:    7984        .y      LDRB     r4,[r0,#6]
        0x08003bac:    07e4        ..      LSLS     r4,r4,#31
        0x08003bae:    0ea4        ..      LSRS     r4,r4,#26
        0x08003bb0:    3410        .4      ADDS     r4,r4,#0x10
        0x08003bb2:    730c        .s      STRB     r4,[r1,#0xc]
        0x08003bb4:    7945        Ey      LDRB     r5,[r0,#5]
        0x08003bb6:    403d        =@      ANDS     r5,r5,r7
        0x08003bb8:    734d        Ms      STRB     r5,[r1,#0xd]
        0x08003bba:    7800        .x      LDRB     r0,[r0,#0]
        0x08003bbc:    2801        .(      CMP      r0,#1
        0x08003bbe:    d108        ..      BNE      0x8003bd2 ; radar_rx_pf_cfg + 90
        0x08003bc0:    1e48        H.      SUBS     r0,r1,#1
        0x08003bc2:    9f01        ..      LDR      r7,[sp,#4]
        0x08003bc4:    7007        .p      STRB     r7,[r0,#0]
        0x08003bc6:    9800        ..      LDR      r0,[sp,#0]
        0x08003bc8:    7008        .p      STRB     r0,[r1,#0]
        0x08003bca:    704e        Np      STRB     r6,[r1,#1]
        0x08003bcc:    71ca        .q      STRB     r2,[r1,#7]
        0x08003bce:    720c        .r      STRB     r4,[r1,#8]
        0x08003bd0:    724d        Mr      STRB     r5,[r1,#9]
        0x08003bd2:    2b05        .+      CMP      r3,#5
        0x08003bd4:    d10d        ..      BNE      0x8003bf2 ; radar_rx_pf_cfg + 122
        0x08003bd6:    7848        Hx      LDRB     r0,[r1,#1]
        0x08003bd8:    221f        ."      MOVS     r2,#0x1f
        0x08003bda:    4310        .C      ORRS     r0,r0,r2
        0x08003bdc:    7048        Hp      STRB     r0,[r1,#1]
        0x08003bde:    7948        Hy      LDRB     r0,[r1,#5]
        0x08003be0:    4310        .C      ORRS     r0,r0,r2
        0x08003be2:    7148        Hq      STRB     r0,[r1,#5]
        0x08003be4:    7808        .x      LDRB     r0,[r1,#0]
        0x08003be6:    22c7        ."      MOVS     r2,#0xc7
        0x08003be8:    4010        .@      ANDS     r0,r0,r2
        0x08003bea:    7008        .p      STRB     r0,[r1,#0]
        0x08003bec:    7908        .y      LDRB     r0,[r1,#4]
        0x08003bee:    4010        .@      ANDS     r0,r0,r2
        0x08003bf0:    7108        .q      STRB     r0,[r1,#4]
        0x08003bf2:    9802        ..      LDR      r0,[sp,#8]
        0x08003bf4:    2805        .(      CMP      r0,#5
        0x08003bf6:    d10c        ..      BNE      0x8003c12 ; radar_rx_pf_cfg + 154
        0x08003bf8:    7988        .y      LDRB     r0,[r1,#6]
        0x08003bfa:    22f8        ."      MOVS     r2,#0xf8
        0x08003bfc:    4310        .C      ORRS     r0,r0,r2
        0x08003bfe:    7188        .q      STRB     r0,[r1,#6]
        0x08003c00:    7a88        .z      LDRB     r0,[r1,#0xa]
        0x08003c02:    4310        .C      ORRS     r0,r0,r2
        0x08003c04:    7288        .r      STRB     r0,[r1,#0xa]
        0x08003c06:    79c8        .y      LDRB     r0,[r1,#7]
        0x08003c08:    4010        .@      ANDS     r0,r0,r2
        0x08003c0a:    71c8        .q      STRB     r0,[r1,#7]
        0x08003c0c:    7ac8        .z      LDRB     r0,[r1,#0xb]
        0x08003c0e:    4010        .@      ANDS     r0,r0,r2
        0x08003c10:    72c8        .r      STRB     r0,[r1,#0xb]
        0x08003c12:    b003        ..      ADD      sp,sp,#0xc
        0x08003c14:    bdf0        ..      POP      {r4-r7,pc}
        0x08003c16:    46c0        .F      MOV      r8,r8
    $d.77
    __arm_cp.38_0
        0x08003c18:    40103002    .0.@    DCD    1074802690
    $t.18
    radar_subframe_num_get
        0x08003c1c:    4808        .H      LDR      r0,[pc,#32] ; [0x8003c40] = 0x40012008
        0x08003c1e:    6800        .h      LDR      r0,[r0,#0]
        0x08003c20:    0080        ..      LSLS     r0,r0,#2
        0x08003c22:    0e80        ..      LSRS     r0,r0,#26
        0x08003c24:    1c40        @.      ADDS     r0,r0,#1
        0x08003c26:    4770        pG      BX       lr
    radar_subframe_num_set
        0x08003c28:    213f        ?!      MOVS     r1,#0x3f
        0x08003c2a:    0609        ..      LSLS     r1,r1,#24
        0x08003c2c:    4a04        .J      LDR      r2,[pc,#16] ; [0x8003c40] = 0x40012008
        0x08003c2e:    6813        .h      LDR      r3,[r2,#0]
        0x08003c30:    438b        .C      BICS     r3,r3,r1
        0x08003c32:    1e40        @.      SUBS     r0,r0,#1
        0x08003c34:    0680        ..      LSLS     r0,r0,#26
        0x08003c36:    0880        ..      LSRS     r0,r0,#2
        0x08003c38:    1818        ..      ADDS     r0,r3,r0
        0x08003c3a:    6010        .`      STR      r0,[r2,#0]
        0x08003c3c:    4770        pG      BX       lr
        0x08003c3e:    46c0        .F      MOV      r8,r8
    $d.21
    __arm_cp.10_0
        0x08003c40:    40012008    . .@    DCD    1073815560
    $t.16
    radar_subframe_profile_config
        0x08003c44:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x08003c46:    4604        .F      MOV      r4,r0
        0x08003c48:    7808        .x      LDRB     r0,[r1,#0]
        0x08003c4a:    221f        ."      MOVS     r2,#0x1f
        0x08003c4c:    4002        .@      ANDS     r2,r2,r0
        0x08003c4e:    7848        Hx      LDRB     r0,[r1,#1]
        0x08003c50:    06c0        ..      LSLS     r0,r0,#27
        0x08003c52:    0d80        ..      LSRS     r0,r0,#22
        0x08003c54:    1880        ..      ADDS     r0,r0,r2
        0x08003c56:    788a        .x      LDRB     r2,[r1,#2]
        0x08003c58:    06d2        ..      LSLS     r2,r2,#27
        0x08003c5a:    0c52        R.      LSRS     r2,r2,#17
        0x08003c5c:    1880        ..      ADDS     r0,r0,r2
        0x08003c5e:    78ca        .x      LDRB     r2,[r1,#3]
        0x08003c60:    06d2        ..      LSLS     r2,r2,#27
        0x08003c62:    0b12        ..      LSRS     r2,r2,#12
        0x08003c64:    1880        ..      ADDS     r0,r0,r2
        0x08003c66:    888a        ..      LDRH     r2,[r1,#4]
        0x08003c68:    1e52        R.      SUBS     r2,r2,#1
        0x08003c6a:    0592        ..      LSLS     r2,r2,#22
        0x08003c6c:    0892        ..      LSRS     r2,r2,#2
        0x08003c6e:    1880        ..      ADDS     r0,r0,r2
        0x08003c70:    798a        .y      LDRB     r2,[r1,#6]
        0x08003c72:    07d2        ..      LSLS     r2,r2,#31
        0x08003c74:    0852        R.      LSRS     r2,r2,#1
        0x08003c76:    1880        ..      ADDS     r0,r0,r2
        0x08003c78:    79ca        .y      LDRB     r2,[r1,#7]
        0x08003c7a:    07d2        ..      LSLS     r2,r2,#31
        0x08003c7c:    1880        ..      ADDS     r0,r0,r2
        0x08003c7e:    00e2        ..      LSLS     r2,r4,#3
        0x08003c80:    4d1f        .M      LDR      r5,[pc,#124] ; [0x8003d00] = 0x40012010
        0x08003c82:    5150        PQ      STR      r0,[r2,r5]
        0x08003c84:    1950        P.      ADDS     r0,r2,r5
        0x08003c86:    688a        .h      LDR      r2,[r1,#8]
        0x08003c88:    6042        B`      STR      r2,[r0,#4]
        0x08003c8a:    68c8        .h      LDR      r0,[r1,#0xc]
        0x08003c8c:    220d        ."      MOVS     r2,#0xd
        0x08003c8e:    2100        .!      MOVS     r1,#0
        0x08003c90:    460b        .F      MOV      r3,r1
        0x08003c92:    f7fcfb2e    ....    BL       __aeabi_lmul ; 0x80002f2
        0x08003c96:    06c9        ..      LSLS     r1,r1,#27
        0x08003c98:    0940        @.      LSRS     r0,r0,#5
        0x08003c9a:    1840        @.      ADDS     r0,r0,r1
        0x08003c9c:    1d40        @.      ADDS     r0,r0,#5
        0x08003c9e:    210a        .!      MOVS     r1,#0xa
        0x08003ca0:    f7fcfc5a    ..Z.    BL       __aeabi_uidiv ; 0x8000558
        0x08003ca4:    2101        .!      MOVS     r1,#1
        0x08003ca6:    4021        !@      ANDS     r1,r1,r4
        0x08003ca8:    d000        ..      BEQ      0x8003cac ; radar_subframe_profile_config + 104
        0x08003caa:    0400        ..      LSLS     r0,r0,#16
        0x08003cac:    2900        .)      CMP      r1,#0
        0x08003cae:    d001        ..      BEQ      0x8003cb4 ; radar_subframe_profile_config + 112
        0x08003cb0:    4906        .I      LDR      r1,[pc,#24] ; [0x8003ccc] = 0xffff
        0x08003cb2:    e000        ..      B        0x8003cb6 ; radar_subframe_profile_config + 114
        0x08003cb4:    4904        .I      LDR      r1,[pc,#16] ; [0x8003cc8] = 0xffff0000
        0x08003cb6:    0862        b.      LSRS     r2,r4,#1
        0x08003cb8:    0092        ..      LSLS     r2,r2,#2
        0x08003cba:    1952        R.      ADDS     r2,r2,r5
        0x08003cbc:    6c13        .l      LDR      r3,[r2,#0x40]
        0x08003cbe:    400b        .@      ANDS     r3,r3,r1
        0x08003cc0:    4303        .C      ORRS     r3,r3,r0
        0x08003cc2:    6413        .d      STR      r3,[r2,#0x40]
        0x08003cc4:    bdb0        ..      POP      {r4,r5,r7,pc}
        0x08003cc6:    46c0        .F      MOV      r8,r8
    $d.17
    __arm_cp.8_1
        0x08003cc8:    ffff0000    ....    DCD    4294901760
    __arm_cp.8_2
        0x08003ccc:    0000ffff    ....    DCD    65535
    $t.14
    radar_subframe_repeat_times_get
        0x08003cd0:    00c0        ..      LSLS     r0,r0,#3
        0x08003cd2:    490b        .I      LDR      r1,[pc,#44] ; [0x8003d00] = 0x40012010
        0x08003cd4:    5840        @X      LDR      r0,[r0,r1]
        0x08003cd6:    0080        ..      LSLS     r0,r0,#2
        0x08003cd8:    0d80        ..      LSRS     r0,r0,#22
        0x08003cda:    1c40        @.      ADDS     r0,r0,#1
        0x08003cdc:    4770        pG      BX       lr
        0x08003cde:    46c0        .F      MOV      r8,r8
    radar_subframe_repeat_times_set
        0x08003ce0:    b510        ..      PUSH     {r4,lr}
        0x08003ce2:    00c0        ..      LSLS     r0,r0,#3
        0x08003ce4:    4a06        .J      LDR      r2,[pc,#24] ; [0x8003d00] = 0x40012010
        0x08003ce6:    5883        .X      LDR      r3,[r0,r2]
        0x08003ce8:    4c06        .L      LDR      r4,[pc,#24] ; [0x8003d04] = 0xc00fffff
        0x08003cea:    401c        .@      ANDS     r4,r4,r3
        0x08003cec:    5084        .P      STR      r4,[r0,r2]
        0x08003cee:    0509        ..      LSLS     r1,r1,#20
        0x08003cf0:    4b05        .K      LDR      r3,[pc,#20] ; [0x8003d08] = 0x3ff00000
        0x08003cf2:    18c9        ..      ADDS     r1,r1,r3
        0x08003cf4:    4019        .@      ANDS     r1,r1,r3
        0x08003cf6:    5883        .X      LDR      r3,[r0,r2]
        0x08003cf8:    430b        .C      ORRS     r3,r3,r1
        0x08003cfa:    5083        .P      STR      r3,[r0,r2]
        0x08003cfc:    bd10        ..      POP      {r4,pc}
        0x08003cfe:    46c0        .F      MOV      r8,r8
    $d.13
    __arm_cp.6_0
        0x08003d00:    40012010    . .@    DCD    1073815568
    __arm_cp.6_1
        0x08003d04:    c00fffff    ....    DCD    3222274047
    __arm_cp.6_2
        0x08003d08:    3ff00000    ...?    DCD    1072693248
    $t.4
    radar_tx_bpm_ctrl_get
        0x08003d0c:    0080        ..      LSLS     r0,r0,#2
        0x08003d0e:    4947        GI      LDR      r1,[pc,#284] ; [0x8003e2c] = 0x40012900
        0x08003d10:    5840        @X      LDR      r0,[r0,r1]
        0x08003d12:    0380        ..      LSLS     r0,r0,#14
        0x08003d14:    0f80        ..      LSRS     r0,r0,#30
        0x08003d16:    4770        pG      BX       lr
    radar_tx_bpm_ctrl_set
        0x08003d18:    b510        ..      PUSH     {r4,lr}
        0x08003d1a:    0080        ..      LSLS     r0,r0,#2
        0x08003d1c:    4a43        CJ      LDR      r2,[pc,#268] ; [0x8003e2c] = 0x40012900
        0x08003d1e:    5883        .X      LDR      r3,[r0,r2]
        0x08003d20:    2403        .$      MOVS     r4,#3
        0x08003d22:    0424        $.      LSLS     r4,r4,#16
        0x08003d24:    43a3        .C      BICS     r3,r3,r4
        0x08003d26:    5083        .P      STR      r3,[r0,r2]
        0x08003d28:    5883        .X      LDR      r3,[r0,r2]
        0x08003d2a:    0789        ..      LSLS     r1,r1,#30
        0x08003d2c:    0b89        ..      LSRS     r1,r1,#14
        0x08003d2e:    4319        .C      ORRS     r1,r1,r3
        0x08003d30:    5081        .P      STR      r1,[r0,r2]
        0x08003d32:    bd10        ..      POP      {r4,pc}
    radar_tx_pa_force_on
        0x08003d34:    b510        ..      PUSH     {r4,lr}
        0x08003d36:    4828        (H      LDR      r0,[pc,#160] ; [0x8003dd8] = 0x40103016
        0x08003d38:    1e41        A.      SUBS     r1,r0,#1
        0x08003d3a:    780b        .x      LDRB     r3,[r1,#0]
        0x08003d3c:    2280        ."      MOVS     r2,#0x80
        0x08003d3e:    4313        .C      ORRS     r3,r3,r2
        0x08003d40:    700b        .p      STRB     r3,[r1,#0]
        0x08003d42:    7803        .x      LDRB     r3,[r0,#0]
        0x08003d44:    2101        .!      MOVS     r1,#1
        0x08003d46:    430b        .C      ORRS     r3,r3,r1
        0x08003d48:    7003        .p      STRB     r3,[r0,#0]
        0x08003d4a:    7803        .x      LDRB     r3,[r0,#0]
        0x08003d4c:    2410        .$      MOVS     r4,#0x10
        0x08003d4e:    431c        .C      ORRS     r4,r4,r3
        0x08003d50:    7004        .p      STRB     r4,[r0,#0]
        0x08003d52:    7843        Cx      LDRB     r3,[r0,#1]
        0x08003d54:    2420         $      MOVS     r4,#0x20
        0x08003d56:    4323        #C      ORRS     r3,r3,r4
        0x08003d58:    7043        Cp      STRB     r3,[r0,#1]
        0x08003d5a:    7883        .x      LDRB     r3,[r0,#2]
        0x08003d5c:    4323        #C      ORRS     r3,r3,r4
        0x08003d5e:    7083        .p      STRB     r3,[r0,#2]
        0x08003d60:    7803        .x      LDRB     r3,[r0,#0]
        0x08003d62:    4323        #C      ORRS     r3,r3,r4
        0x08003d64:    7003        .p      STRB     r3,[r0,#0]
        0x08003d66:    7843        Cx      LDRB     r3,[r0,#1]
        0x08003d68:    2440        @$      MOVS     r4,#0x40
        0x08003d6a:    4323        #C      ORRS     r3,r3,r4
        0x08003d6c:    7043        Cp      STRB     r3,[r0,#1]
        0x08003d6e:    7883        .x      LDRB     r3,[r0,#2]
        0x08003d70:    4323        #C      ORRS     r3,r3,r4
        0x08003d72:    7083        .p      STRB     r3,[r0,#2]
        0x08003d74:    78c3        .x      LDRB     r3,[r0,#3]
        0x08003d76:    4313        .C      ORRS     r3,r3,r2
        0x08003d78:    70c3        .p      STRB     r3,[r0,#3]
        0x08003d7a:    78c2        .x      LDRB     r2,[r0,#3]
        0x08003d7c:    239f        .#      MOVS     r3,#0x9f
        0x08003d7e:    4013        .@      ANDS     r3,r3,r2
        0x08003d80:    3340        @3      ADDS     r3,r3,#0x40
        0x08003d82:    70c3        .p      STRB     r3,[r0,#3]
        0x08003d84:    7d82        .}      LDRB     r2,[r0,#0x16]
        0x08003d86:    430a        .C      ORRS     r2,r2,r1
        0x08003d88:    7582        .u      STRB     r2,[r0,#0x16]
        0x08003d8a:    7d41        A}      LDRB     r1,[r0,#0x15]
        0x08003d8c:    227f        ."      MOVS     r2,#0x7f
        0x08003d8e:    400a        .@      ANDS     r2,r2,r1
        0x08003d90:    7542        Bu      STRB     r2,[r0,#0x15]
        0x08003d92:    bd10        ..      POP      {r4,pc}
    radar_tx_pa_off
        0x08003d94:    4810        .H      LDR      r0,[pc,#64] ; [0x8003dd8] = 0x40103016
        0x08003d96:    7801        .x      LDRB     r1,[r0,#0]
        0x08003d98:    22ef        ."      MOVS     r2,#0xef
        0x08003d9a:    400a        .@      ANDS     r2,r2,r1
        0x08003d9c:    7002        .p      STRB     r2,[r0,#0]
        0x08003d9e:    7841        Ax      LDRB     r1,[r0,#1]
        0x08003da0:    22df        ."      MOVS     r2,#0xdf
        0x08003da2:    4011        .@      ANDS     r1,r1,r2
        0x08003da4:    7041        Ap      STRB     r1,[r0,#1]
        0x08003da6:    7881        .x      LDRB     r1,[r0,#2]
        0x08003da8:    4011        .@      ANDS     r1,r1,r2
        0x08003daa:    7081        .p      STRB     r1,[r0,#2]
        0x08003dac:    7801        .x      LDRB     r1,[r0,#0]
        0x08003dae:    2220         "      MOVS     r2,#0x20
        0x08003db0:    430a        .C      ORRS     r2,r2,r1
        0x08003db2:    7002        .p      STRB     r2,[r0,#0]
        0x08003db4:    7841        Ax      LDRB     r1,[r0,#1]
        0x08003db6:    2240        @"      MOVS     r2,#0x40
        0x08003db8:    4311        .C      ORRS     r1,r1,r2
        0x08003dba:    7041        Ap      STRB     r1,[r0,#1]
        0x08003dbc:    7881        .x      LDRB     r1,[r0,#2]
        0x08003dbe:    4311        .C      ORRS     r1,r1,r2
        0x08003dc0:    7081        .p      STRB     r1,[r0,#2]
        0x08003dc2:    1e41        A.      SUBS     r1,r0,#1
        0x08003dc4:    780a        .x      LDRB     r2,[r1,#0]
        0x08003dc6:    237f        .#      MOVS     r3,#0x7f
        0x08003dc8:    4013        .@      ANDS     r3,r3,r2
        0x08003dca:    700b        .p      STRB     r3,[r1,#0]
        0x08003dcc:    7801        .x      LDRB     r1,[r0,#0]
        0x08003dce:    22fe        ."      MOVS     r2,#0xfe
        0x08003dd0:    400a        .@      ANDS     r2,r2,r1
        0x08003dd2:    7002        .p      STRB     r2,[r0,#0]
        0x08003dd4:    4770        pG      BX       lr
        0x08003dd6:    46c0        .F      MOV      r8,r8
    $d.9
    __arm_cp.4_0
        0x08003dd8:    40103016    .0.@    DCD    1074802710
    $t.6
    radar_tx_pa_on
        0x08003ddc:    480a        .H      LDR      r0,[pc,#40] ; [0x8003e08] = 0x40103015
        0x08003dde:    7841        Ax      LDRB     r1,[r0,#1]
        0x08003de0:    22df        ."      MOVS     r2,#0xdf
        0x08003de2:    400a        .@      ANDS     r2,r2,r1
        0x08003de4:    7042        Bp      STRB     r2,[r0,#1]
        0x08003de6:    7881        .x      LDRB     r1,[r0,#2]
        0x08003de8:    22bf        ."      MOVS     r2,#0xbf
        0x08003dea:    4011        .@      ANDS     r1,r1,r2
        0x08003dec:    7081        .p      STRB     r1,[r0,#2]
        0x08003dee:    78c1        .x      LDRB     r1,[r0,#3]
        0x08003df0:    4011        .@      ANDS     r1,r1,r2
        0x08003df2:    70c1        .p      STRB     r1,[r0,#3]
        0x08003df4:    7801        .x      LDRB     r1,[r0,#0]
        0x08003df6:    2280        ."      MOVS     r2,#0x80
        0x08003df8:    430a        .C      ORRS     r2,r2,r1
        0x08003dfa:    7002        .p      STRB     r2,[r0,#0]
        0x08003dfc:    7841        Ax      LDRB     r1,[r0,#1]
        0x08003dfe:    2201        ."      MOVS     r2,#1
        0x08003e00:    430a        .C      ORRS     r2,r2,r1
        0x08003e02:    7042        Bp      STRB     r2,[r0,#1]
        0x08003e04:    4770        pG      BX       lr
        0x08003e06:    46c0        .F      MOV      r8,r8
    $d.7
    __arm_cp.3_0
        0x08003e08:    40103015    .0.@    DCD    1074802709
    $t.2
    radar_tx_profile_config
        0x08003e0c:    680a        .h      LDR      r2,[r1,#0]
        0x08003e0e:    1e52        R.      SUBS     r2,r2,#1
        0x08003e10:    b292        ..      UXTH     r2,r2
        0x08003e12:    794b        Ky      LDRB     r3,[r1,#5]
        0x08003e14:    07db        ..      LSLS     r3,r3,#31
        0x08003e16:    0b5b        [.      LSRS     r3,r3,#13
        0x08003e18:    189a        ..      ADDS     r2,r3,r2
        0x08003e1a:    7909        .y      LDRB     r1,[r1,#4]
        0x08003e1c:    0789        ..      LSLS     r1,r1,#30
        0x08003e1e:    0b89        ..      LSRS     r1,r1,#14
        0x08003e20:    1851        Q.      ADDS     r1,r2,r1
        0x08003e22:    0080        ..      LSLS     r0,r0,#2
        0x08003e24:    4a01        .J      LDR      r2,[pc,#4] ; [0x8003e2c] = 0x40012900
        0x08003e26:    5081        .P      STR      r1,[r0,r2]
        0x08003e28:    4770        pG      BX       lr
        0x08003e2a:    46c0        .F      MOV      r8,r8
    $d.3
    __arm_cp.1_0
        0x08003e2c:    40012900    .).@    DCD    1073817856
    $t.64
    rf_ldo_sdm_en_clear
        0x08003e30:    491e        .I      LDR      r1,[pc,#120] ; [0x8003eac] = 0x40103010
        0x08003e32:    2800        .(      CMP      r0,#0
        0x08003e34:    d007        ..      BEQ      0x8003e46 ; rf_ldo_sdm_en_clear + 22
        0x08003e36:    78c8        .x      LDRB     r0,[r1,#3]
        0x08003e38:    22bf        ."      MOVS     r2,#0xbf
        0x08003e3a:    4002        .@      ANDS     r2,r2,r0
        0x08003e3c:    70ca        .p      STRB     r2,[r1,#3]
        0x08003e3e:    7808        .x      LDRB     r0,[r1,#0]
        0x08003e40:    22ef        ."      MOVS     r2,#0xef
        0x08003e42:    4002        .@      ANDS     r2,r2,r0
        0x08003e44:    700a        .p      STRB     r2,[r1,#0]
        0x08003e46:    7908        .y      LDRB     r0,[r1,#4]
        0x08003e48:    22f7        ."      MOVS     r2,#0xf7
        0x08003e4a:    4002        .@      ANDS     r2,r2,r0
        0x08003e4c:    710a        .q      STRB     r2,[r1,#4]
        0x08003e4e:    7888        .x      LDRB     r0,[r1,#2]
        0x08003e50:    22ef        ."      MOVS     r2,#0xef
        0x08003e52:    4002        .@      ANDS     r2,r2,r0
        0x08003e54:    708a        .p      STRB     r2,[r1,#2]
        0x08003e56:    7948        Hy      LDRB     r0,[r1,#5]
        0x08003e58:    227f        ."      MOVS     r2,#0x7f
        0x08003e5a:    4002        .@      ANDS     r2,r2,r0
        0x08003e5c:    714a        Jq      STRB     r2,[r1,#5]
        0x08003e5e:    4770        pG      BX       lr
    rf_ldo_sdm_en_set
        0x08003e60:    4912        .I      LDR      r1,[pc,#72] ; [0x8003eac] = 0x40103010
        0x08003e62:    78ca        .x      LDRB     r2,[r1,#3]
        0x08003e64:    2800        .(      CMP      r0,#0
        0x08003e66:    d009        ..      BEQ      0x8003e7c ; rf_ldo_sdm_en_set + 28
        0x08003e68:    20c0        .       MOVS     r0,#0xc0
        0x08003e6a:    4302        .C      ORRS     r2,r2,r0
        0x08003e6c:    70ca        .p      STRB     r2,[r1,#3]
        0x08003e6e:    7808        .x      LDRB     r0,[r1,#0]
        0x08003e70:    2210        ."      MOVS     r2,#0x10
        0x08003e72:    4310        .C      ORRS     r0,r0,r2
        0x08003e74:    7008        .p      STRB     r0,[r1,#0]
        0x08003e76:    7848        Hx      LDRB     r0,[r1,#1]
        0x08003e78:    4310        .C      ORRS     r0,r0,r2
        0x08003e7a:    e009        ..      B        0x8003e90 ; rf_ldo_sdm_en_set + 48
        0x08003e7c:    203f        ?       MOVS     r0,#0x3f
        0x08003e7e:    4002        .@      ANDS     r2,r2,r0
        0x08003e80:    70ca        .p      STRB     r2,[r1,#3]
        0x08003e82:    7808        .x      LDRB     r0,[r1,#0]
        0x08003e84:    22ef        ."      MOVS     r2,#0xef
        0x08003e86:    4002        .@      ANDS     r2,r2,r0
        0x08003e88:    700a        .p      STRB     r2,[r1,#0]
        0x08003e8a:    7848        Hx      LDRB     r0,[r1,#1]
        0x08003e8c:    2210        ."      MOVS     r2,#0x10
        0x08003e8e:    4390        .C      BICS     r0,r0,r2
        0x08003e90:    7048        Hp      STRB     r0,[r1,#1]
        0x08003e92:    7908        .y      LDRB     r0,[r1,#4]
        0x08003e94:    2218        ."      MOVS     r2,#0x18
        0x08003e96:    4302        .C      ORRS     r2,r2,r0
        0x08003e98:    710a        .q      STRB     r2,[r1,#4]
        0x08003e9a:    7888        .x      LDRB     r0,[r1,#2]
        0x08003e9c:    2210        ."      MOVS     r2,#0x10
        0x08003e9e:    4310        .C      ORRS     r0,r0,r2
        0x08003ea0:    7088        .p      STRB     r0,[r1,#2]
        0x08003ea2:    78c8        .x      LDRB     r0,[r1,#3]
        0x08003ea4:    4310        .C      ORRS     r0,r0,r2
        0x08003ea6:    70c8        .p      STRB     r0,[r1,#3]
        0x08003ea8:    4770        pG      BX       lr
        0x08003eaa:    46c0        .F      MOV      r8,r8
    $d.63
    __arm_cp.31_0
        0x08003eac:    40103010    .0.@    DCD    1074802704
    $t.26
    sys_clk_disable_radar
        0x08003eb0:    4814        .H      LDR      r0,[pc,#80] ; [0x8003f04] = 0x4010501c
        0x08003eb2:    6801        .h      LDR      r1,[r0,#0]
        0x08003eb4:    4a03        .J      LDR      r2,[pc,#12] ; [0x8003ec4] = 0xfffffeff
        0x08003eb6:    4011        .@      ANDS     r1,r1,r2
        0x08003eb8:    6001        .`      STR      r1,[r0,#0]
        0x08003eba:    6881        .h      LDR      r1,[r0,#8]
        0x08003ebc:    4011        .@      ANDS     r1,r1,r2
        0x08003ebe:    6081        .`      STR      r1,[r0,#8]
        0x08003ec0:    4770        pG      BX       lr
        0x08003ec2:    46c0        .F      MOV      r8,r8
    $d.27
    __arm_cp.14_1
        0x08003ec4:    fffffeff    ....    DCD    4294967039
    $t.44
    sys_clk_enable_dma
        0x08003ec8:    480e        .H      LDR      r0,[pc,#56] ; [0x8003f04] = 0x4010501c
        0x08003eca:    6801        .h      LDR      r1,[r0,#0]
        0x08003ecc:    2201        ."      MOVS     r2,#1
        0x08003ece:    4311        .C      ORRS     r1,r1,r2
        0x08003ed0:    6001        .`      STR      r1,[r0,#0]
        0x08003ed2:    6881        .h      LDR      r1,[r0,#8]
        0x08003ed4:    4311        .C      ORRS     r1,r1,r2
        0x08003ed6:    6081        .`      STR      r1,[r0,#8]
        0x08003ed8:    4770        pG      BX       lr
        0x08003eda:    46c0        .F      MOV      r8,r8
    sys_clk_enable_dualtimer
        0x08003edc:    4819        .H      LDR      r0,[pc,#100] ; [0x8003f44] = 0x40105020
        0x08003ede:    6801        .h      LDR      r1,[r0,#0]
        0x08003ee0:    2220         "      MOVS     r2,#0x20
        0x08003ee2:    4311        .C      ORRS     r1,r1,r2
        0x08003ee4:    6001        .`      STR      r1,[r0,#0]
        0x08003ee6:    6881        .h      LDR      r1,[r0,#8]
        0x08003ee8:    4311        .C      ORRS     r1,r1,r2
        0x08003eea:    6081        .`      STR      r1,[r0,#8]
        0x08003eec:    4770        pG      BX       lr
        0x08003eee:    46c0        .F      MOV      r8,r8
    sys_clk_enable_radar
        0x08003ef0:    2001        .       MOVS     r0,#1
        0x08003ef2:    0200        ..      LSLS     r0,r0,#8
        0x08003ef4:    4903        .I      LDR      r1,[pc,#12] ; [0x8003f04] = 0x4010501c
        0x08003ef6:    680a        .h      LDR      r2,[r1,#0]
        0x08003ef8:    4302        .C      ORRS     r2,r2,r0
        0x08003efa:    600a        .`      STR      r2,[r1,#0]
        0x08003efc:    688a        .h      LDR      r2,[r1,#8]
        0x08003efe:    4302        .C      ORRS     r2,r2,r0
        0x08003f00:    608a        .`      STR      r2,[r1,#8]
        0x08003f02:    4770        pG      BX       lr
    $d.25
    __arm_cp.13_0
        0x08003f04:    4010501c    .P.@    DCD    1074810908
    $t.56
    sys_clk_enable_uart0
        0x08003f08:    480e        .H      LDR      r0,[pc,#56] ; [0x8003f44] = 0x40105020
        0x08003f0a:    6801        .h      LDR      r1,[r0,#0]
        0x08003f0c:    2240        @"      MOVS     r2,#0x40
        0x08003f0e:    4311        .C      ORRS     r1,r1,r2
        0x08003f10:    6001        .`      STR      r1,[r0,#0]
        0x08003f12:    6881        .h      LDR      r1,[r0,#8]
        0x08003f14:    4311        .C      ORRS     r1,r1,r2
        0x08003f16:    6081        .`      STR      r1,[r0,#8]
        0x08003f18:    4770        pG      BX       lr
        0x08003f1a:    46c0        .F      MOV      r8,r8
    sys_clk_enable_uart1
        0x08003f1c:    4809        .H      LDR      r0,[pc,#36] ; [0x8003f44] = 0x40105020
        0x08003f1e:    6801        .h      LDR      r1,[r0,#0]
        0x08003f20:    2280        ."      MOVS     r2,#0x80
        0x08003f22:    4311        .C      ORRS     r1,r1,r2
        0x08003f24:    6001        .`      STR      r1,[r0,#0]
        0x08003f26:    6881        .h      LDR      r1,[r0,#8]
        0x08003f28:    4311        .C      ORRS     r1,r1,r2
        0x08003f2a:    6081        .`      STR      r1,[r0,#8]
        0x08003f2c:    4770        pG      BX       lr
        0x08003f2e:    46c0        .F      MOV      r8,r8
    sys_clk_enable_uart2
        0x08003f30:    2001        .       MOVS     r0,#1
        0x08003f32:    0200        ..      LSLS     r0,r0,#8
        0x08003f34:    4903        .I      LDR      r1,[pc,#12] ; [0x8003f44] = 0x40105020
        0x08003f36:    680a        .h      LDR      r2,[r1,#0]
        0x08003f38:    4302        .C      ORRS     r2,r2,r0
        0x08003f3a:    600a        .`      STR      r2,[r1,#0]
        0x08003f3c:    688a        .h      LDR      r2,[r1,#8]
        0x08003f3e:    4302        .C      ORRS     r2,r2,r0
        0x08003f40:    608a        .`      STR      r2,[r1,#8]
        0x08003f42:    4770        pG      BX       lr
    $d.65
    __arm_cp.33_0
        0x08003f44:    40105020     P.@    DCD    1074810912
    $t.20
    sys_clk_sdm_inv_set
        0x08003f48:    4904        .I      LDR      r1,[pc,#16] ; [0x8003f5c] = 0x40105004
        0x08003f4a:    680a        .h      LDR      r2,[r1,#0]
        0x08003f4c:    2308        .#      MOVS     r3,#8
        0x08003f4e:    439a        .C      BICS     r2,r2,r3
        0x08003f50:    07c0        ..      LSLS     r0,r0,#31
        0x08003f52:    0f00        ..      LSRS     r0,r0,#28
        0x08003f54:    1810        ..      ADDS     r0,r2,r0
        0x08003f56:    6008        .`      STR      r0,[r1,#0]
        0x08003f58:    4770        pG      BX       lr
        0x08003f5a:    46c0        .F      MOV      r8,r8
    $d.21
    __arm_cp.11_0
        0x08003f5c:    40105004    .P.@    DCD    1074810884
    $t.24
    timer_isr
        0x08003f60:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x08003f62:    00c4        ..      LSLS     r4,r0,#3
        0x08003f64:    4d12        .M      LDR      r5,[pc,#72] ; [0x8003fb0] = 0x200015a0
        0x08003f66:    5929        )Y      LDR      r1,[r5,r4]
        0x08003f68:    2900        .)      CMP      r1,#0
        0x08003f6a:    d001        ..      BEQ      0x8003f70 ; timer_isr + 16
        0x08003f6c:    2000        .       MOVS     r0,#0
        0x08003f6e:    4788        .G      BLX      r1
        0x08003f70:    1928        (.      ADDS     r0,r5,r4
        0x08003f72:    6840        @h      LDR      r0,[r0,#4]
        0x08003f74:    2101        .!      MOVS     r1,#1
        0x08003f76:    60c1        .`      STR      r1,[r0,#0xc]
        0x08003f78:    bdb0        ..      POP      {r4,r5,r7,pc}
        0x08003f7a:    46c0        .F      MOV      r8,r8
    timer_start
        0x08003f7c:    00c0        ..      LSLS     r0,r0,#3
        0x08003f7e:    490c        .I      LDR      r1,[pc,#48] ; [0x8003fb0] = 0x200015a0
        0x08003f80:    1808        ..      ADDS     r0,r1,r0
        0x08003f82:    6840        @h      LDR      r0,[r0,#4]
        0x08003f84:    6801        .h      LDR      r1,[r0,#0]
        0x08003f86:    2201        ."      MOVS     r2,#1
        0x08003f88:    430a        .C      ORRS     r2,r2,r1
        0x08003f8a:    6002        .`      STR      r2,[r0,#0]
        0x08003f8c:    4770        pG      BX       lr
        0x08003f8e:    46c0        .F      MOV      r8,r8
    timer_stop
        0x08003f90:    00c0        ..      LSLS     r0,r0,#3
        0x08003f92:    4907        .I      LDR      r1,[pc,#28] ; [0x8003fb0] = 0x200015a0
        0x08003f94:    1808        ..      ADDS     r0,r1,r0
        0x08003f96:    6840        @h      LDR      r0,[r0,#4]
        0x08003f98:    6801        .h      LDR      r1,[r0,#0]
        0x08003f9a:    2201        ."      MOVS     r2,#1
        0x08003f9c:    4391        .C      BICS     r1,r1,r2
        0x08003f9e:    6001        .`      STR      r1,[r0,#0]
        0x08003fa0:    4770        pG      BX       lr
        0x08003fa2:    46c0        .F      MOV      r8,r8
    timer_value_set
        0x08003fa4:    00c0        ..      LSLS     r0,r0,#3
        0x08003fa6:    4a02        .J      LDR      r2,[pc,#8] ; [0x8003fb0] = 0x200015a0
        0x08003fa8:    1810        ..      ADDS     r0,r2,r0
        0x08003faa:    6840        @h      LDR      r0,[r0,#4]
        0x08003fac:    6041        A`      STR      r1,[r0,#4]
        0x08003fae:    4770        pG      BX       lr
    $d.13
    __arm_cp.6_0
        0x08003fb0:    200015a0    ...     DCD    536876448
    $t.0
    uart_baudrate_set
        0x08003fb4:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08003fb6:    b081        ..      SUB      sp,sp,#4
        0x08003fb8:    460c        .F      MOV      r4,r1
        0x08003fba:    0080        ..      LSLS     r0,r0,#2
        0x08003fbc:    495e        ^I      LDR      r1,[pc,#376] ; [0x8004138] = 0x80043c8
        0x08003fbe:    580e        .X      LDR      r6,[r1,r0]
        0x08003fc0:    f7fdfb02    ....    BL       clk_mcu_get ; 0x80015c8
        0x08003fc4:    68f1        .h      LDR      r1,[r6,#0xc]
        0x08003fc6:    2780        .'      MOVS     r7,#0x80
        0x08003fc8:    4339        9C      ORRS     r1,r1,r7
        0x08003fca:    60f1        .`      STR      r1,[r6,#0xc]
        0x08003fcc:    0905        ..      LSRS     r5,r0,#4
        0x08003fce:    4628        (F      MOV      r0,r5
        0x08003fd0:    4621        !F      MOV      r1,r4
        0x08003fd2:    f7fcfac1    ....    BL       __aeabi_uidiv ; 0x8000558
        0x08003fd6:    b2c1        ..      UXTB     r1,r0
        0x08003fd8:    6031        1`      STR      r1,[r6,#0]
        0x08003fda:    0a01        ..      LSRS     r1,r0,#8
        0x08003fdc:    6071        q`      STR      r1,[r6,#4]
        0x08003fde:    4360        `C      MULS     r0,r4,r0
        0x08003fe0:    1a28        (.      SUBS     r0,r5,r0
        0x08003fe2:    0180        ..      LSLS     r0,r0,#6
        0x08003fe4:    4621        !F      MOV      r1,r4
        0x08003fe6:    f7fcfab7    ....    BL       __aeabi_uidiv ; 0x8000558
        0x08003fea:    21c0        .!      MOVS     r1,#0xc0
        0x08003fec:    5070        pP      STR      r0,[r6,r1]
        0x08003fee:    68f0        .h      LDR      r0,[r6,#0xc]
        0x08003ff0:    43b8        .C      BICS     r0,r0,r7
        0x08003ff2:    60f0        .`      STR      r0,[r6,#0xc]
        0x08003ff4:    b001        ..      ADD      sp,sp,#4
        0x08003ff6:    bdf0        ..      POP      {r4-r7,pc}
    uart_data_width_set
        0x08003ff8:    2203        ."      MOVS     r2,#3
        0x08003ffa:    4011        .@      ANDS     r1,r1,r2
        0x08003ffc:    0080        ..      LSLS     r0,r0,#2
        0x08003ffe:    4b4e        NK      LDR      r3,[pc,#312] ; [0x8004138] = 0x80043c8
        0x08004000:    5818        .X      LDR      r0,[r3,r0]
        0x08004002:    68c3        .h      LDR      r3,[r0,#0xc]
        0x08004004:    4393        .C      BICS     r3,r3,r2
        0x08004006:    1859        Y.      ADDS     r1,r3,r1
        0x08004008:    60c1        .`      STR      r1,[r0,#0xc]
        0x0800400a:    4770        pG      BX       lr
    uart_fifo_init
        0x0800400c:    7809        .x      LDRB     r1,[r1,#0]
        0x0800400e:    2201        ."      MOVS     r2,#1
        0x08004010:    400a        .@      ANDS     r2,r2,r1
        0x08004012:    00c9        ..      LSLS     r1,r1,#3
        0x08004014:    2330        0#      MOVS     r3,#0x30
        0x08004016:    400b        .@      ANDS     r3,r3,r1
        0x08004018:    189a        ..      ADDS     r2,r3,r2
        0x0800401a:    23c0        .#      MOVS     r3,#0xc0
        0x0800401c:    400b        .@      ANDS     r3,r3,r1
        0x0800401e:    18d1        ..      ADDS     r1,r2,r3
        0x08004020:    0080        ..      LSLS     r0,r0,#2
        0x08004022:    4a45        EJ      LDR      r2,[pc,#276] ; [0x8004138] = 0x80043c8
        0x08004024:    5810        .X      LDR      r0,[r2,r0]
        0x08004026:    6081        .`      STR      r1,[r0,#8]
        0x08004028:    4770        pG      BX       lr
        0x0800402a:    46c0        .F      MOV      r8,r8
    uart_isr
        0x0800402c:    b580        ..      PUSH     {r7,lr}
        0x0800402e:    b082        ..      SUB      sp,sp,#8
        0x08004030:    0081        ..      LSLS     r1,r0,#2
        0x08004032:    4a41        AJ      LDR      r2,[pc,#260] ; [0x8004138] = 0x80043c8
        0x08004034:    5851        QX      LDR      r1,[r2,r1]
        0x08004036:    688b        .h      LDR      r3,[r1,#8]
        0x08004038:    2200        ."      MOVS     r2,#0
        0x0800403a:    9201        ..      STR      r2,[sp,#4]
        0x0800403c:    220f        ."      MOVS     r2,#0xf
        0x0800403e:    401a        .@      ANDS     r2,r2,r3
        0x08004040:    2a0c        .*      CMP      r2,#0xc
        0x08004042:    d831        1.      BHI      0x80040a8 ; uart_isr + 124
        0x08004044:    447a        zD      ADD      r2,r2,pc
        0x08004046:    7912        .y      LDRB     r2,[r2,#4]
        0x08004048:    0052        R.      LSLS     r2,r2,#1
        0x0800404a:    4497        .D      ADD      pc,pc,r2
    $d.31
        0x0800404c:    2d0c2d06    .-.-    DCD    755772678
        0x08004050:    1d172d11    .-..    DCD    488058129
        0x08004054:    2d2d2d2d    ----    DCD    757935405
        0x08004058:    0025        %.      DCW    37
    $t.32
        0x0800405a:    2118        .!      MOVS     r1,#0x18
        0x0800405c:    4341        AC      MULS     r1,r0,r1
        0x0800405e:    4813        .H      LDR      r0,[pc,#76] ; [0x80040ac] = 0x20001840
        0x08004060:    1840        @.      ADDS     r0,r0,r1
        0x08004062:    6900        .i      LDR      r0,[r0,#0x10]
        0x08004064:    e01d        ..      B        0x80040a2 ; uart_isr + 118
        0x08004066:    2118        .!      MOVS     r1,#0x18
        0x08004068:    4341        AC      MULS     r1,r0,r1
        0x0800406a:    4810        .H      LDR      r0,[pc,#64] ; [0x80040ac] = 0x20001840
        0x0800406c:    5840        @X      LDR      r0,[r0,r1]
        0x0800406e:    e018        ..      B        0x80040a2 ; uart_isr + 118
        0x08004070:    2118        .!      MOVS     r1,#0x18
        0x08004072:    4341        AC      MULS     r1,r0,r1
        0x08004074:    480d        .H      LDR      r0,[pc,#52] ; [0x80040ac] = 0x20001840
        0x08004076:    1840        @.      ADDS     r0,r0,r1
        0x08004078:    6840        @h      LDR      r0,[r0,#4]
        0x0800407a:    e012        ..      B        0x80040a2 ; uart_isr + 118
        0x0800407c:    2118        .!      MOVS     r1,#0x18
        0x0800407e:    4341        AC      MULS     r1,r0,r1
        0x08004080:    480a        .H      LDR      r0,[pc,#40] ; [0x80040ac] = 0x20001840
        0x08004082:    1840        @.      ADDS     r0,r0,r1
        0x08004084:    68c0        .h      LDR      r0,[r0,#0xc]
        0x08004086:    e00c        ..      B        0x80040a2 ; uart_isr + 118
        0x08004088:    6fc9        .o      LDR      r1,[r1,#0x7c]
        0x0800408a:    9101        ..      STR      r1,[sp,#4]
        0x0800408c:    2118        .!      MOVS     r1,#0x18
        0x0800408e:    4341        AC      MULS     r1,r0,r1
        0x08004090:    4806        .H      LDR      r0,[pc,#24] ; [0x80040ac] = 0x20001840
        0x08004092:    1840        @.      ADDS     r0,r0,r1
        0x08004094:    6940        @i      LDR      r0,[r0,#0x14]
        0x08004096:    e004        ..      B        0x80040a2 ; uart_isr + 118
        0x08004098:    2118        .!      MOVS     r1,#0x18
        0x0800409a:    4341        AC      MULS     r1,r0,r1
        0x0800409c:    4803        .H      LDR      r0,[pc,#12] ; [0x80040ac] = 0x20001840
        0x0800409e:    1840        @.      ADDS     r0,r0,r1
        0x080040a0:    6880        .h      LDR      r0,[r0,#8]
        0x080040a2:    2800        .(      CMP      r0,#0
        0x080040a4:    d000        ..      BEQ      0x80040a8 ; uart_isr + 124
        0x080040a6:    4780        .G      BLX      r0
        0x080040a8:    b002        ..      ADD      sp,sp,#8
        0x080040aa:    bd80        ..      POP      {r7,pc}
    $d.33
    __arm_cp.14_1
        0x080040ac:    20001840    @..     DCD    536877120
    $t.6
    uart_parity_set
        0x080040b0:    0080        ..      LSLS     r0,r0,#2
        0x080040b2:    4a21        !J      LDR      r2,[pc,#132] ; [0x8004138] = 0x80043c8
        0x080040b4:    5810        .X      LDR      r0,[r2,r0]
        0x080040b6:    68c2        .h      LDR      r2,[r0,#0xc]
        0x080040b8:    2900        .)      CMP      r1,#0
        0x080040ba:    d003        ..      BEQ      0x80040c4 ; uart_parity_set + 20
        0x080040bc:    2902        .)      CMP      r1,#2
        0x080040be:    d106        ..      BNE      0x80040ce ; uart_parity_set + 30
        0x080040c0:    2108        .!      MOVS     r1,#8
        0x080040c2:    e002        ..      B        0x80040ca ; uart_parity_set + 26
        0x080040c4:    2108        .!      MOVS     r1,#8
        0x080040c6:    430a        .C      ORRS     r2,r2,r1
        0x080040c8:    2110        .!      MOVS     r1,#0x10
        0x080040ca:    438a        .C      BICS     r2,r2,r1
        0x080040cc:    e001        ..      B        0x80040d2 ; uart_parity_set + 34
        0x080040ce:    2118        .!      MOVS     r1,#0x18
        0x080040d0:    430a        .C      ORRS     r2,r2,r1
        0x080040d2:    60c2        .`      STR      r2,[r0,#0xc]
        0x080040d4:    4770        pG      BX       lr
        0x080040d6:    46c0        .F      MOV      r8,r8
    uart_rx_fifo_clr
        0x080040d8:    0080        ..      LSLS     r0,r0,#2
        0x080040da:    4917        .I      LDR      r1,[pc,#92] ; [0x8004138] = 0x80043c8
        0x080040dc:    5808        .X      LDR      r0,[r1,r0]
        0x080040de:    2188        .!      MOVS     r1,#0x88
        0x080040e0:    5842        BX      LDR      r2,[r0,r1]
        0x080040e2:    2302        .#      MOVS     r3,#2
        0x080040e4:    4313        .C      ORRS     r3,r3,r2
        0x080040e6:    5043        CP      STR      r3,[r0,r1]
        0x080040e8:    4770        pG      BX       lr
        0x080040ea:    46c0        .F      MOV      r8,r8
    uart_send_byte
        0x080040ec:    0080        ..      LSLS     r0,r0,#2
        0x080040ee:    4a12        .J      LDR      r2,[pc,#72] ; [0x8004138] = 0x80043c8
        0x080040f0:    5810        .X      LDR      r0,[r2,r0]
        0x080040f2:    6fc2        .o      LDR      r2,[r0,#0x7c]
        0x080040f4:    0792        ..      LSLS     r2,r2,#30
        0x080040f6:    d5fc        ..      BPL      0x80040f2 ; uart_send_byte + 6
        0x080040f8:    6001        .`      STR      r1,[r0,#0]
        0x080040fa:    4608        .F      MOV      r0,r1
        0x080040fc:    4770        pG      BX       lr
        0x080040fe:    46c0        .F      MOV      r8,r8
    uart_set_dma_mode
        0x08004100:    0080        ..      LSLS     r0,r0,#2
        0x08004102:    4a0d        .J      LDR      r2,[pc,#52] ; [0x8004138] = 0x80043c8
        0x08004104:    5810        .X      LDR      r0,[r2,r0]
        0x08004106:    2294        ."      MOVS     r2,#0x94
        0x08004108:    5081        .P      STR      r1,[r0,r2]
        0x0800410a:    4770        pG      BX       lr
    uart_stop_bits_set
        0x0800410c:    1e4a        J.      SUBS     r2,r1,#1
        0x0800410e:    4191        .A      SBCS     r1,r1,r2
        0x08004110:    0089        ..      LSLS     r1,r1,#2
        0x08004112:    0080        ..      LSLS     r0,r0,#2
        0x08004114:    4a08        .J      LDR      r2,[pc,#32] ; [0x8004138] = 0x80043c8
        0x08004116:    5810        .X      LDR      r0,[r2,r0]
        0x08004118:    68c2        .h      LDR      r2,[r0,#0xc]
        0x0800411a:    2304        .#      MOVS     r3,#4
        0x0800411c:    439a        .C      BICS     r2,r2,r3
        0x0800411e:    1851        Q.      ADDS     r1,r2,r1
        0x08004120:    60c1        .`      STR      r1,[r0,#0xc]
        0x08004122:    4770        pG      BX       lr
    uart_tx_fifo_clr
        0x08004124:    0080        ..      LSLS     r0,r0,#2
        0x08004126:    4904        .I      LDR      r1,[pc,#16] ; [0x8004138] = 0x80043c8
        0x08004128:    5808        .X      LDR      r0,[r1,r0]
        0x0800412a:    2188        .!      MOVS     r1,#0x88
        0x0800412c:    5842        BX      LDR      r2,[r0,r1]
        0x0800412e:    2304        .#      MOVS     r3,#4
        0x08004130:    4313        .C      ORRS     r3,r3,r2
        0x08004132:    5043        CP      STR      r3,[r0,r1]
        0x08004134:    4770        pG      BX       lr
        0x08004136:    46c0        .F      MOV      r8,r8
    $d.37
    __arm_cp.16_0
        0x08004138:    080043c8    .C..    DCD    134235080
    $t.6
    xtal_freq_get
        0x0800413c:    4802        .H      LDR      r0,[pc,#8] ; [0x8004148] = 0x20001891
        0x0800413e:    7800        .x      LDRB     r0,[r0,#0]
        0x08004140:    0080        ..      LSLS     r0,r0,#2
        0x08004142:    4902        .I      LDR      r1,[pc,#8] ; [0x800414c] = 0x80043b8
        0x08004144:    5808        .X      LDR      r0,[r1,r0]
        0x08004146:    4770        pG      BX       lr
    $d.7
    __arm_cp.3_0
        0x08004148:    20001891    ...     DCD    536877201
    __arm_cp.3_1
        0x0800414c:    080043b8    .C..    DCD    134235064
    $t
    $Ven$TT$L$$critical_section_start
        0x08004150:    b403        ..      PUSH     {r0,r1}
        0x08004152:    4801        .H      LDR      r0,[pc,#4] ; [0x8004158] = 0x20001049
        0x08004154:    9001        ..      STR      r0,[sp,#4]
        0x08004156:    bd01        ..      POP      {r0,pc}
    $d
        0x08004158:    20001049    I..     DCD    536875081
    $t
    $Ven$TT$L$$critical_section_end
        0x0800415c:    b403        ..      PUSH     {r0,r1}
        0x0800415e:    4801        .H      LDR      r0,[pc,#4] ; [0x8004164] = 0x2000106d
        0x08004160:    9001        ..      STR      r0,[sp,#4]
        0x08004162:    bd01        ..      POP      {r0,pc}
    $d
        0x08004164:    2000106d    m..     DCD    536875117
    $t
    $Ven$TT$L$$spi_flash_init
        0x08004168:    b403        ..      PUSH     {r0,r1}
        0x0800416a:    4801        .H      LDR      r0,[pc,#4] ; [0x8004170] = 0x20001429
        0x0800416c:    9001        ..      STR      r0,[sp,#4]
        0x0800416e:    bd01        ..      POP      {r0,pc}
    $d
        0x08004170:    20001429    )..     DCD    536876073
    $t
    $Ven$TT$L$$radar_drv_get_uuid
        0x08004174:    b403        ..      PUSH     {r0,r1}
        0x08004176:    4801        .H      LDR      r0,[pc,#4] ; [0x800417c] = 0x200013ed
        0x08004178:    9001        ..      STR      r0,[sp,#4]
        0x0800417a:    bd01        ..      POP      {r0,pc}
    $d
        0x0800417c:    200013ed    ...     DCD    536876013
    $d.realdata
    .constdata
    ddiv_reciptbl
    x$fpl$usenofp
    __I$use$fp
        0x08004180:    7e7f8080    ...~    DCD    2122285184
        0x08004184:    7a7b7c7d    }|{z    DCD    2054913149
        0x08004188:    76777879    yxwv    DCD    1987541113
        0x0800418c:    73747576    vuts    DCD    1937012086
        0x08004190:    70717172    rqqp    DCD    1886482802
        0x08004194:    6d6e6e6f    onnm    DCD    1835953775
        0x08004198:    6a6b6c6c    llkj    DCD    1785425004
        0x0800419c:    6868696a    jihh    DCD    1751673194
        0x080041a0:    65666667    gffe    DCD    1701209703
        0x080041a4:    63636464    ddcc    DCD    1667458148
        0x080041a8:    60616162    baa`    DCD    1616994658
        0x080041ac:    5e5f5f60    `__^    DCD    1583308640
        0x080041b0:    5c5d5d5e    ^]]\    DCD    1549622622
        0x080041b4:    5a5b5b5c    \[[Z    DCD    1515936604
        0x080041b8:    5859595a    ZYYX    DCD    1482250586
        0x080041bc:    56575758    XWWV    DCD    1448564568
        0x080041c0:    55555556    VUUU    DCD    1431655766
        0x080041c4:    53535454    TTSS    DCD    1397970004
        0x080041c8:    51525252    RRRQ    DCD    1364349522
        0x080041cc:    50505051    QPPP    DCD    1347440721
        0x080041d0:    4e4f4f4f    OOON    DCD    1313820495
        0x080041d4:    4d4d4d4e    NMMM    DCD    1296911694
        0x080041d8:    4b4c4c4c    LLLK    DCD    1263291468
        0x080041dc:    4a4a4b4b    KKJJ    DCD    1246382923
        0x080041e0:    4949494a    JIII    DCD    1229539658
        0x080041e4:    47484848    HHHG    DCD    1195919432
        0x080041e8:    46474747    GGGF    DCD    1179076423
        0x080041ec:    45454646    FFEE    DCD    1162167878
        0x080041f0:    44444445    EDDD    DCD    1145324613
        0x080041f4:    43434344    DCCC    DCD    1128481604
        0x080041f8:    42424243    CBBB    DCD    1111638595
        0x080041fc:    41414142    BAAA    DCD    1094795586
        0x08004200:    40010000    ...@    DCD    1073807360
        0x08004204:    40010008    ...@    DCD    1073807368
        0x08004208:    4001000c    ...@    DCD    1073807372
        0x0800420c:    02070100    ....    DCD    34013440
        0x08004210:    00070204    ....    DCD    459268
        0x08004214:    00000000    ....    DCD    0
        0x08004218:    00000000    ....    DCD    0
        0x0800421c:    00000000    ....    DCD    0
        0x08004220:    00000000    ....    DCD    0
        0x08004224:    00000000    ....    DCD    0
        0x08004228:    00000000    ....    DCD    0
        0x0800422c:    00000000    ....    DCD    0
        0x08004230:    00000000    ....    DCD    0
        0x08004234:    00000000    ....    DCD    0
        0x08004238:    00000000    ....    DCD    0
        0x0800423c:    00000000    ....    DCD    0
        0x08004240:    00000000    ....    DCD    0
        0x08004244:    00000000    ....    DCD    0
        0x08004248:    00000000    ....    DCD    0
        0x0800424c:    00000000    ....    DCD    0
        0x08004250:    00000000    ....    DCD    0
        0x08004254:    00000000    ....    DCD    0
        0x08004258:    00000000    ....    DCD    0
        0x0800425c:    00000000    ....    DCD    0
        0x08004260:    00000000    ....    DCD    0
        0x08004264:    00000000    ....    DCD    0
        0x08004268:    00000000    ....    DCD    0
        0x0800426c:    00000000    ....    DCD    0
        0x08004270:    00000000    ....    DCD    0
        0x08004274:    00000000    ....    DCD    0
        0x08004278:    00000000    ....    DCD    0
        0x0800427c:    00000000    ....    DCD    0
        0x08004280:    00000000    ....    DCD    0
        0x08004284:    00000000    ....    DCD    0
        0x08004288:    00000000    ....    DCD    0
        0x0800428c:    00000000    ....    DCD    0
        0x08004290:    00000000    ....    DCD    0
        0x08004294:    00000000    ....    DCD    0
        0x08004298:    00000000    ....    DCD    0
        0x0800429c:    00000000    ....    DCD    0
        0x080042a0:    00000000    ....    DCD    0
        0x080042a4:    00000000    ....    DCD    0
        0x080042a8:    00000000    ....    DCD    0
        0x080042ac:    00000000    ....    DCD    0
        0x080042b0:    00000000    ....    DCD    0
        0x080042b4:    00000000    ....    DCD    0
        0x080042b8:    00000000    ....    DCD    0
        0x080042bc:    00005dc8    .]..    DCD    24008
        0x080042c0:    00000010    ....    DCD    16
        0x080042c4:    00000001    ....    DCD    1
        0x080042c8:    0000006c    l...    DCD    108
        0x080042cc:    00000873    s...    DCD    2163
        0x080042d0:    000003d2    ....    DCD    978
        0x080042d4:    00000000    ....    DCD    0
        0x080042d8:    00000000    ....    DCD    0
        0x080042dc:    00000000    ....    DCD    0
        0x080042e0:    00000000    ....    DCD    0
        0x080042e4:    00000001    ....    DCD    1
        0x080042e8:    00000002    ....    DCD    2
        0x080042ec:    00000000    ....    DCD    0
        0x080042f0:    00000000    ....    DCD    0
        0x080042f4:    00000000    ....    DCD    0
        0x080042f8:    00000000    ....    DCD    0
        0x080042fc:    00000000    ....    DCD    0
        0x08004300:    00000000    ....    DCD    0
        0x08004304:    00000000    ....    DCD    0
        0x08004308:    00000000    ....    DCD    0
        0x0800430c:    00000000    ....    DCD    0
        0x08004310:    00000000    ....    DCD    0
        0x08004314:    00000000    ....    DCD    0
        0x08004318:    00000000    ....    DCD    0
        0x0800431c:    00000000    ....    DCD    0
        0x08004320:    00000000    ....    DCD    0
        0x08004324:    02020707    ....    DCD    33687303
        0x08004328:    00000001    ....    DCD    1
        0x0800432c:    00000064    d...    DCD    100
        0x08004330:    00000000    ....    DCD    0
        0x08004334:    00000000    ....    DCD    0
        0x08004338:    00000000    ....    DCD    0
        0x0800433c:    00000000    ....    DCD    0
        0x08004340:    00000000    ....    DCD    0
        0x08004344:    00000000    ....    DCD    0
        0x08004348:    00000000    ....    DCD    0
        0x0800434c:    00000000    ....    DCD    0
        0x08004350:    00000000    ....    DCD    0
        0x08004354:    00000000    ....    DCD    0
        0x08004358:    00000000    ....    DCD    0
        0x0800435c:    00000000    ....    DCD    0
        0x08004360:    00000000    ....    DCD    0
        0x08004364:    00000000    ....    DCD    0
        0x08004368:    00000000    ....    DCD    0
        0x0800436c:    00000000    ....    DCD    0
        0x08004370:    00000000    ....    DCD    0
        0x08004374:    00000000    ....    DCD    0
        0x08004378:    00000000    ....    DCD    0
        0x0800437c:    00000000    ....    DCD    0
        0x08004380:    00000000    ....    DCD    0
        0x08004384:    00000000    ....    DCD    0
        0x08004388:    00000000    ....    DCD    0
        0x0800438c:    00000000    ....    DCD    0
        0x08004390:    00000000    ....    DCD    0
        0x08004394:    00010000    ....    DCD    65536
        0x08004398:    00030d40    @...    DCD    200000
        0x0800439c:    00000001    ....    DCD    1
        0x080043a0:    00000000    ....    DCD    0
        0x080043a4:    00000001    ....    DCD    1
        0x080043a8:    01000001    ....    DCD    16777217
        0x080043ac:    00002304    .#..    DCD    8964
        0x080043b0:    00000000    ....    DCD    0
        0x080043b4:    00000000    ....    DCD    0
    m_xtal_freq
        0x080043b8:    01e84800    .H..    DCD    32000000
        0x080043bc:    018cba80    ....    DCD    26000000
    stg_trim
        0x080043c0:    00101f08    ....    DCD    1056520
        0x080043c4:    00030006    ....    DCD    196614
    m_uart_hwd
        0x080043c8:    40006000    .`.@    DCD    1073766400
        0x080043cc:    40007000    .p.@    DCD    1073770496
        0x080043d0:    40008000    ...@    DCD    1073774592
    Region$$Table$$Base
        0x080043d4:    08004418    .D..    DCD    134235160
        0x080043d8:    20001000    ...     DCD    536875008
        0x080043dc:    00000564    d...    DCD    1380
        0x080043e0:    08000204    ....    DCD    134218244
        0x080043e4:    0800497c    |I..    DCD    134236540
        0x080043e8:    20001564    d..     DCD    536876388
        0x080043ec:    0000006c    l...    DCD    108
        0x080043f0:    08000204    ....    DCD    134218244
        0x080043f4:    08004a00    .J..    DCD    134236672
        0x080043f8:    20010000    ...     DCD    536936448
        0x080043fc:    00004000    .@..    DCD    16384
        0x08004400:    080012c4    ....    DCD    134222532
        0x08004404:    080049e8    .I..    DCD    134236648
        0x08004408:    200015d0    ...     DCD    536876496
        0x0800440c:    00000318    ....    DCD    792
        0x08004410:    08000220     ...    DCD    134218272
    Region$$Table$$Limit

** Section #2 'ARM_LIB_STACK' (SHT_NOBITS) [SHF_ALLOC + SHF_WRITE]
    Size   : 4096 bytes (alignment 8)
    Address: 0x20000000


** Section #3 'RW_RAM' (SHT_PROGBITS) [SHF_ALLOC + SHF_EXECINSTR]
    Size   : 1380 bytes (alignment 8)
    Address: 0x20001000

    $t.0
    adc_rdat_half_isr
        0x20001000:    4802        .H      LDR      r0,[pc,#8] ; [0x2000100c] = 0x200017bc
        0x20001002:    6801        .h      LDR      r1,[r0,#0]
        0x20001004:    1c49        I.      ADDS     r1,r1,#1
        0x20001006:    6001        .`      STR      r1,[r0,#0]
        0x20001008:    4770        pG      BX       lr
        0x2000100a:    46c0        .F      MOV      r8,r8
    $d.1
    __arm_cp.0_0
        0x2000100c:    200017bc    ...     DCD    536876988
    $t.2
    adc_rdat_end_isr
        0x20001010:    4802        .H      LDR      r0,[pc,#8] ; [0x2000101c] = 0x200017bc
        0x20001012:    6801        .h      LDR      r1,[r0,#0]
        0x20001014:    1c49        I.      ADDS     r1,r1,#1
        0x20001016:    6001        .`      STR      r1,[r0,#0]
        0x20001018:    4770        pG      BX       lr
        0x2000101a:    46c0        .F      MOV      r8,r8
    $d.3
    __arm_cp.1_0
        0x2000101c:    200017bc    ...     DCD    536876988
    $t.4
    adc_rdat_handle
        0x20001020:    4802        .H      LDR      r0,[pc,#8] ; [0x2000102c] = 0x200017bc
        0x20001022:    6801        .h      LDR      r1,[r0,#0]
        0x20001024:    1c49        I.      ADDS     r1,r1,#1
        0x20001026:    6001        .`      STR      r1,[r0,#0]
        0x20001028:    4770        pG      BX       lr
        0x2000102a:    46c0        .F      MOV      r8,r8
    $d.5
    __arm_cp.2_0
        0x2000102c:    200017bc    ...     DCD    536876988
    $t.9
    GetTickCount
        0x20001030:    4804        .H      LDR      r0,[pc,#16] ; [0x20001044] = 0x200018e4
        0x20001032:    6800        .h      LDR      r0,[r0,#0]
        0x20001034:    4770        pG      BX       lr
        0x20001036:    46c0        .F      MOV      r8,r8
    SysTick_Handler
        0x20001038:    4802        .H      LDR      r0,[pc,#8] ; [0x20001044] = 0x200018e4
        0x2000103a:    6801        .h      LDR      r1,[r0,#0]
        0x2000103c:    1c49        I.      ADDS     r1,r1,#1
        0x2000103e:    6001        .`      STR      r1,[r0,#0]
        0x20001040:    4770        pG      BX       lr
        0x20001042:    46c0        .F      MOV      r8,r8
    $d.4
    __arm_cp.3_0
        0x20001044:    200018e4    ...     DCD    536877284
    $t.0
    critical_section_start
        0x20001048:    4806        .H      LDR      r0,[pc,#24] ; [0x20001064] = 0x20001778
        0x2000104a:    6801        .h      LDR      r1,[r0,#0]
        0x2000104c:    2900        .)      CMP      r1,#0
        0x2000104e:    d105        ..      BNE      0x2000105c ; critical_section_start + 20
        0x20001050:    f3ef8110    ....    MRS      r1,PRIMASK
        0x20001054:    b672        r.      CPSID    i
        0x20001056:    4a04        .J      LDR      r2,[pc,#16] ; [0x20001068] = 0x2000177c
        0x20001058:    6011        .`      STR      r1,[r2,#0]
        0x2000105a:    6801        .h      LDR      r1,[r0,#0]
        0x2000105c:    1c49        I.      ADDS     r1,r1,#1
        0x2000105e:    6001        .`      STR      r1,[r0,#0]
        0x20001060:    4770        pG      BX       lr
        0x20001062:    46c0        .F      MOV      r8,r8
    $d.1
    __arm_cp.0_0
        0x20001064:    20001778    x..     DCD    536876920
    __arm_cp.0_1
        0x20001068:    2000177c    |..     DCD    536876924
    $t.2
    critical_section_end
        0x2000106c:    4805        .H      LDR      r0,[pc,#20] ; [0x20001084] = 0x20001778
        0x2000106e:    6801        .h      LDR      r1,[r0,#0]
        0x20001070:    1e49        I.      SUBS     r1,r1,#1
        0x20001072:    6001        .`      STR      r1,[r0,#0]
        0x20001074:    d000        ..      BEQ      0x20001078 ; critical_section_end + 12
        0x20001076:    4770        pG      BX       lr
        0x20001078:    4803        .H      LDR      r0,[pc,#12] ; [0x20001088] = 0x2000177c
        0x2000107a:    6800        .h      LDR      r0,[r0,#0]
        0x2000107c:    f3808810    ....    MSR      PRIMASK,r0
        0x20001080:    4770        pG      BX       lr
        0x20001082:    46c0        .F      MOV      r8,r8
    $d.3
    __arm_cp.1_0
        0x20001084:    20001778    x..     DCD    536876920
    __arm_cp.1_1
        0x20001088:    2000177c    |..     DCD    536876924
    $t.6
    spifls_get_flash_uid
        0x2000108c:    b510        ..      PUSH     {r4,lr}
        0x2000108e:    f7ffffdb    ....    BL       critical_section_start ; 0x20001048
        0x20001092:    2001        .       MOVS     r0,#1
        0x20001094:    4601        .F      MOV      r1,r0
        0x20001096:    f000f9d1    ....    BL       spifls_host_clear_fifo_data ; 0x2000143c
        0x2000109a:    204b        K       MOVS     r0,#0x4b
        0x2000109c:    2100        .!      MOVS     r1,#0
        0x2000109e:    2408        .$      MOVS     r4,#8
        0x200010a0:    460a        .F      MOV      r2,r1
        0x200010a2:    4623        #F      MOV      r3,r4
        0x200010a4:    f000fa10    ....    BL       spifls_host_send_cmd ; 0x200014c8
        0x200010a8:    4803        .H      LDR      r0,[pc,#12] ; [0x200010b8] = 0x20001834
        0x200010aa:    1d00        ..      ADDS     r0,r0,#4
        0x200010ac:    4621        !F      MOV      r1,r4
        0x200010ae:    f000f9c7    ....    BL       spifls_host_get_rx_data ; 0x20001440
        0x200010b2:    f7ffffdb    ....    BL       critical_section_end ; 0x2000106c
        0x200010b6:    bd10        ..      POP      {r4,pc}
    $d.7
    __arm_cp.3_0
        0x200010b8:    20001834    4..     DCD    536877108
    $t.10
    wait_wip_done
        0x200010bc:    b5f0        ..      PUSH     {r4-r7,lr}
        0x200010be:    b081        ..      SUB      sp,sp,#4
        0x200010c0:    4604        .F      MOV      r4,r0
        0x200010c2:    2100        .!      MOVS     r1,#0
        0x200010c4:    9100        ..      STR      r1,[sp,#0]
        0x200010c6:    480c        .H      LDR      r0,[pc,#48] ; [0x200010f8] = 0x200015c0
        0x200010c8:    7806        .x      LDRB     r6,[r0,#0]
        0x200010ca:    2001        .       MOVS     r0,#1
        0x200010cc:    f000f9b6    ....    BL       spifls_host_clear_fifo_data ; 0x2000143c
        0x200010d0:    2502        .%      MOVS     r5,#2
        0x200010d2:    4035        5@      ANDS     r5,r5,r6
        0x200010d4:    2005        .       MOVS     r0,#5
        0x200010d6:    2601        .&      MOVS     r6,#1
        0x200010d8:    4621        !F      MOV      r1,r4
        0x200010da:    462a        *F      MOV      r2,r5
        0x200010dc:    4633        3F      MOV      r3,r6
        0x200010de:    f000f9f3    ....    BL       spifls_host_send_cmd ; 0x200014c8
        0x200010e2:    466f        oF      MOV      r7,sp
        0x200010e4:    4638        8F      MOV      r0,r7
        0x200010e6:    4631        1F      MOV      r1,r6
        0x200010e8:    f000f9aa    ....    BL       spifls_host_get_rx_data ; 0x20001440
        0x200010ec:    7838        8x      LDRB     r0,[r7,#0]
        0x200010ee:    07c0        ..      LSLS     r0,r0,#31
        0x200010f0:    d1f0        ..      BNE      0x200010d4 ; wait_wip_done + 24
        0x200010f2:    b001        ..      ADD      sp,sp,#4
        0x200010f4:    bdf0        ..      POP      {r4-r7,pc}
        0x200010f6:    46c0        .F      MOV      r8,r8
    $d.11
    __arm_cp.5_0
        0x200010f8:    200015c0    ...     DCD    536876480
    $t.16
    spifls_block_erase
        0x200010fc:    b570        p.      PUSH     {r4-r6,lr}
        0x200010fe:    4604        .F      MOV      r4,r0
        0x20001100:    f7ffffa2    ....    BL       critical_section_start ; 0x20001048
        0x20001104:    f000f9d6    ....    BL       spifls_host_read_disable ; 0x200014b4
        0x20001108:    26ff        .&      MOVS     r6,#0xff
        0x2000110a:    2500        .%      MOVS     r5,#0
        0x2000110c:    4630        0F      MOV      r0,r6
        0x2000110e:    4621        !F      MOV      r1,r4
        0x20001110:    462a        *F      MOV      r2,r5
        0x20001112:    462b        +F      MOV      r3,r5
        0x20001114:    f000f9d8    ....    BL       spifls_host_send_cmd ; 0x200014c8
        0x20001118:    0630        0.      LSLS     r0,r6,#24
        0x2000111a:    4626        &F      MOV      r6,r4
        0x2000111c:    4386        .C      BICS     r6,r6,r0
        0x2000111e:    2006        .       MOVS     r0,#6
        0x20001120:    4631        1F      MOV      r1,r6
        0x20001122:    462a        *F      MOV      r2,r5
        0x20001124:    462b        +F      MOV      r3,r5
        0x20001126:    f000f9cf    ....    BL       spifls_host_send_cmd ; 0x200014c8
        0x2000112a:    20d8        .       MOVS     r0,#0xd8
        0x2000112c:    4631        1F      MOV      r1,r6
        0x2000112e:    462a        *F      MOV      r2,r5
        0x20001130:    462b        +F      MOV      r3,r5
        0x20001132:    f000f9c9    ....    BL       spifls_host_send_cmd ; 0x200014c8
        0x20001136:    4630        0F      MOV      r0,r6
        0x20001138:    f7ffffc0    ....    BL       wait_wip_done ; 0x200010bc
        0x2000113c:    20a3        .       MOVS     r0,#0xa3
        0x2000113e:    4621        !F      MOV      r1,r4
        0x20001140:    462a        *F      MOV      r2,r5
        0x20001142:    462b        +F      MOV      r3,r5
        0x20001144:    f000f9c0    ....    BL       spifls_host_send_cmd ; 0x200014c8
        0x20001148:    f000f9bc    ....    BL       spifls_host_read_enable ; 0x200014c4
        0x2000114c:    f7ffff8e    ....    BL       critical_section_end ; 0x2000106c
        0x20001150:    2001        .       MOVS     r0,#1
        0x20001152:    bd70        p.      POP      {r4-r6,pc}
    spifls_sector_erase
        0x20001154:    b570        p.      PUSH     {r4-r6,lr}
        0x20001156:    4604        .F      MOV      r4,r0
        0x20001158:    f7ffff76    ..v.    BL       critical_section_start ; 0x20001048
        0x2000115c:    f000f9aa    ....    BL       spifls_host_read_disable ; 0x200014b4
        0x20001160:    26ff        .&      MOVS     r6,#0xff
        0x20001162:    2500        .%      MOVS     r5,#0
        0x20001164:    4630        0F      MOV      r0,r6
        0x20001166:    4621        !F      MOV      r1,r4
        0x20001168:    462a        *F      MOV      r2,r5
        0x2000116a:    462b        +F      MOV      r3,r5
        0x2000116c:    f000f9ac    ....    BL       spifls_host_send_cmd ; 0x200014c8
        0x20001170:    0630        0.      LSLS     r0,r6,#24
        0x20001172:    4384        .C      BICS     r4,r4,r0
        0x20001174:    2006        .       MOVS     r0,#6
        0x20001176:    4621        !F      MOV      r1,r4
        0x20001178:    462a        *F      MOV      r2,r5
        0x2000117a:    462b        +F      MOV      r3,r5
        0x2000117c:    f000f9a4    ....    BL       spifls_host_send_cmd ; 0x200014c8
        0x20001180:    2020                MOVS     r0,#0x20
        0x20001182:    4621        !F      MOV      r1,r4
        0x20001184:    462a        *F      MOV      r2,r5
        0x20001186:    462b        +F      MOV      r3,r5
        0x20001188:    f000f99e    ....    BL       spifls_host_send_cmd ; 0x200014c8
        0x2000118c:    4620         F      MOV      r0,r4
        0x2000118e:    f7ffff95    ....    BL       wait_wip_done ; 0x200010bc
        0x20001192:    f000f997    ....    BL       spifls_host_read_enable ; 0x200014c4
        0x20001196:    f7ffff69    ..i.    BL       critical_section_end ; 0x2000106c
        0x2000119a:    2001        .       MOVS     r0,#1
        0x2000119c:    bd70        p.      POP      {r4-r6,pc}
    spifls_chip_erase
        0x2000119e:    2001        .       MOVS     r0,#1
        0x200011a0:    4770        pG      BX       lr
        0x200011a2:    46c0        .F      MOV      r8,r8
    spifls_write
        0x200011a4:    b5f0        ..      PUSH     {r4-r7,lr}
        0x200011a6:    b085        ..      SUB      sp,sp,#0x14
        0x200011a8:    4605        .F      MOV      r5,r0
        0x200011aa:    2001        .       MOVS     r0,#1
        0x200011ac:    2a00        .*      CMP      r2,#0
        0x200011ae:    d036        6.      BEQ      0x2000121e ; spifls_write + 122
        0x200011b0:    4607        .F      MOV      r7,r0
        0x200011b2:    9203        ..      STR      r2,[sp,#0xc]
        0x200011b4:    9102        ..      STR      r1,[sp,#8]
        0x200011b6:    f7ffff47    ..G.    BL       critical_section_start ; 0x20001048
        0x200011ba:    f000f97b    ..{.    BL       spifls_host_read_disable ; 0x200014b4
        0x200011be:    20ff        .       MOVS     r0,#0xff
        0x200011c0:    9001        ..      STR      r0,[sp,#4]
        0x200011c2:    2600        .&      MOVS     r6,#0
        0x200011c4:    4629        )F      MOV      r1,r5
        0x200011c6:    4632        2F      MOV      r2,r6
        0x200011c8:    4633        3F      MOV      r3,r6
        0x200011ca:    f000f97d    ..}.    BL       spifls_host_send_cmd ; 0x200014c8
        0x200011ce:    4815        .H      LDR      r0,[pc,#84] ; [0x20001224] = 0x200015c0
        0x200011d0:    7804        .x      LDRB     r4,[r0,#0]
        0x200011d2:    4630        0F      MOV      r0,r6
        0x200011d4:    9704        ..      STR      r7,[sp,#0x10]
        0x200011d6:    4639        9F      MOV      r1,r7
        0x200011d8:    f000f930    ..0.    BL       spifls_host_clear_fifo_data ; 0x2000143c
        0x200011dc:    2702        .'      MOVS     r7,#2
        0x200011de:    403c        <@      ANDS     r4,r4,r7
        0x200011e0:    0862        b.      LSRS     r2,r4,#1
        0x200011e2:    9802        ..      LDR      r0,[sp,#8]
        0x200011e4:    9903        ..      LDR      r1,[sp,#0xc]
        0x200011e6:    f000f99f    ....    BL       spifls_host_send_tx_fifo_data ; 0x20001528
        0x200011ea:    9801        ..      LDR      r0,[sp,#4]
        0x200011ec:    0600        ..      LSLS     r0,r0,#24
        0x200011ee:    4385        .C      BICS     r5,r5,r0
        0x200011f0:    2006        .       MOVS     r0,#6
        0x200011f2:    4629        )F      MOV      r1,r5
        0x200011f4:    4632        2F      MOV      r2,r6
        0x200011f6:    4633        3F      MOV      r3,r6
        0x200011f8:    f000f966    ..f.    BL       spifls_host_send_cmd ; 0x200014c8
        0x200011fc:    2c00        .,      CMP      r4,#0
        0x200011fe:    d000        ..      BEQ      0x20001202 ; spifls_write + 94
        0x20001200:    2732        2'      MOVS     r7,#0x32
        0x20001202:    4638        8F      MOV      r0,r7
        0x20001204:    4629        )F      MOV      r1,r5
        0x20001206:    4632        2F      MOV      r2,r6
        0x20001208:    4633        3F      MOV      r3,r6
        0x2000120a:    f000f95d    ..].    BL       spifls_host_send_cmd ; 0x200014c8
        0x2000120e:    4628        (F      MOV      r0,r5
        0x20001210:    f7ffff54    ..T.    BL       wait_wip_done ; 0x200010bc
        0x20001214:    f000f956    ..V.    BL       spifls_host_read_enable ; 0x200014c4
        0x20001218:    f7ffff28    ..(.    BL       critical_section_end ; 0x2000106c
        0x2000121c:    9804        ..      LDR      r0,[sp,#0x10]
        0x2000121e:    b005        ..      ADD      sp,sp,#0x14
        0x20001220:    bdf0        ..      POP      {r4-r7,pc}
        0x20001222:    46c0        .F      MOV      r8,r8
    $d.17
    __arm_cp.11_0
        0x20001224:    200015c0    ...     DCD    536876480
    $t.18
    spifls_read
        0x20001228:    b570        p.      PUSH     {r4-r6,lr}
        0x2000122a:    4614        .F      MOV      r4,r2
        0x2000122c:    460d        .F      MOV      r5,r1
        0x2000122e:    4606        .F      MOV      r6,r0
        0x20001230:    f7ffff0a    ....    BL       critical_section_start ; 0x20001048
        0x20001234:    4809        .H      LDR      r0,[pc,#36] ; [0x2000125c] = 0x200015c0
        0x20001236:    7840        @x      LDRB     r0,[r0,#1]
        0x20001238:    2802        .(      CMP      r0,#2
        0x2000123a:    d001        ..      BEQ      0x20001240 ; spifls_read + 24
        0x2000123c:    203b        ;       MOVS     r0,#0x3b
        0x2000123e:    e000        ..      B        0x20001242 ; spifls_read + 26
        0x20001240:    20eb        .       MOVS     r0,#0xeb
        0x20001242:    b2a3        ..      UXTH     r3,r4
        0x20001244:    2200        ."      MOVS     r2,#0
        0x20001246:    4631        1F      MOV      r1,r6
        0x20001248:    f000f93e    ..>.    BL       spifls_host_send_cmd ; 0x200014c8
        0x2000124c:    4628        (F      MOV      r0,r5
        0x2000124e:    4621        !F      MOV      r1,r4
        0x20001250:    f000f8f6    ....    BL       spifls_host_get_rx_data ; 0x20001440
        0x20001254:    f7ffff0a    ....    BL       critical_section_end ; 0x2000106c
        0x20001258:    2001        .       MOVS     r0,#1
        0x2000125a:    bd70        p.      POP      {r4-r6,pc}
    $d.19
    __arm_cp.12_0
        0x2000125c:    200015c0    ...     DCD    536876480
    $t.23
    spi_flash_erase
        0x20001260:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x20001262:    460c        .F      MOV      r4,r1
        0x20001264:    4605        .F      MOV      r5,r0
        0x20001266:    42a5        .B      CMP      r5,r4
        0x20001268:    d207        ..      BCS      0x2000127a ; spi_flash_erase + 26
        0x2000126a:    4628        (F      MOV      r0,r5
        0x2000126c:    f7ffff72    ..r.    BL       spifls_sector_erase ; 0x20001154
        0x20001270:    2001        .       MOVS     r0,#1
        0x20001272:    0300        ..      LSLS     r0,r0,#12
        0x20001274:    182d        -.      ADDS     r5,r5,r0
        0x20001276:    0ca8        ..      LSRS     r0,r5,#18
        0x20001278:    d0f5        ..      BEQ      0x20001266 ; spi_flash_erase + 6
        0x2000127a:    2000        .       MOVS     r0,#0
        0x2000127c:    bdb0        ..      POP      {r4,r5,r7,pc}
    spi_flash_write
        0x2000127e:    b5f0        ..      PUSH     {r4-r7,lr}
        0x20001280:    b087        ..      SUB      sp,sp,#0x1c
        0x20001282:    461d        .F      MOV      r5,r3
        0x20001284:    460f        .F      MOV      r7,r1
        0x20001286:    4606        .F      MOV      r6,r0
        0x20001288:    2000        .       MOVS     r0,#0
        0x2000128a:    6010        .`      STR      r0,[r2,#0]
        0x2000128c:    24ff        .$      MOVS     r4,#0xff
        0x2000128e:    4630        0F      MOV      r0,r6
        0x20001290:    43a0        .C      BICS     r0,r0,r4
        0x20001292:    2101        .!      MOVS     r1,#1
        0x20001294:    020b        ..      LSLS     r3,r1,#8
        0x20001296:    2800        .(      CMP      r0,#0
        0x20001298:    9306        ..      STR      r3,[sp,#0x18]
        0x2000129a:    d037        7.      BEQ      0x2000130c ; spi_flash_write + 142
        0x2000129c:    18c0        ..      ADDS     r0,r0,r3
        0x2000129e:    19b9        ..      ADDS     r1,r7,r6
        0x200012a0:    4281        .B      CMP      r1,r0
        0x200012a2:    d333        3.      BCC      0x2000130c ; spi_flash_write + 142
        0x200012a4:    9404        ..      STR      r4,[sp,#0x10]
        0x200012a6:    9205        ..      STR      r2,[sp,#0x14]
        0x200012a8:    1b81        ..      SUBS     r1,r0,r6
        0x200012aa:    b28c        ..      UXTH     r4,r1
        0x200012ac:    1c58        X.      ADDS     r0,r3,#1
        0x200012ae:    4284        .B      CMP      r4,r0
        0x200012b0:    d208        ..      BCS      0x200012c4 ; spi_flash_write + 70
        0x200012b2:    4630        0F      MOV      r0,r6
        0x200012b4:    4629        )F      MOV      r1,r5
        0x200012b6:    4622        "F      MOV      r2,r4
        0x200012b8:    f7ffff74    ..t.    BL       spifls_write ; 0x200011a4
        0x200012bc:    4620         F      MOV      r0,r4
        0x200012be:    4621        !F      MOV      r1,r4
        0x200012c0:    9c05        ..      LDR      r4,[sp,#0x14]
        0x200012c2:    e01b        ..      B        0x200012fc ; spi_flash_write + 126
        0x200012c4:    4630        0F      MOV      r0,r6
        0x200012c6:    9101        ..      STR      r1,[sp,#4]
        0x200012c8:    4629        )F      MOV      r1,r5
        0x200012ca:    9402        ..      STR      r4,[sp,#8]
        0x200012cc:    461a        .F      MOV      r2,r3
        0x200012ce:    9703        ..      STR      r7,[sp,#0xc]
        0x200012d0:    461f        .F      MOV      r7,r3
        0x200012d2:    f7ffff67    ..g.    BL       spifls_write ; 0x200011a4
        0x200012d6:    9c05        ..      LDR      r4,[sp,#0x14]
        0x200012d8:    6820         h      LDR      r0,[r4,#0]
        0x200012da:    19c0        ..      ADDS     r0,r0,r7
        0x200012dc:    6020         `      STR      r0,[r4,#0]
        0x200012de:    19f6        ..      ADDS     r6,r6,r7
        0x200012e0:    19ed        ..      ADDS     r5,r5,r7
        0x200012e2:    9f03        ..      LDR      r7,[sp,#0xc]
        0x200012e4:    9804        ..      LDR      r0,[sp,#0x10]
        0x200012e6:    0200        ..      LSLS     r0,r0,#8
        0x200012e8:    9901        ..      LDR      r1,[sp,#4]
        0x200012ea:    1808        ..      ADDS     r0,r1,r0
        0x200012ec:    b282        ..      UXTH     r2,r0
        0x200012ee:    9204        ..      STR      r2,[sp,#0x10]
        0x200012f0:    4630        0F      MOV      r0,r6
        0x200012f2:    4629        )F      MOV      r1,r5
        0x200012f4:    f7ffff56    ..V.    BL       spifls_write ; 0x200011a4
        0x200012f8:    9904        ..      LDR      r1,[sp,#0x10]
        0x200012fa:    9802        ..      LDR      r0,[sp,#8]
        0x200012fc:    1a3f        ?.      SUBS     r7,r7,r0
        0x200012fe:    6820         h      LDR      r0,[r4,#0]
        0x20001300:    1840        @.      ADDS     r0,r0,r1
        0x20001302:    6020         `      STR      r0,[r4,#0]
        0x20001304:    186d        m.      ADDS     r5,r5,r1
        0x20001306:    1876        v.      ADDS     r6,r6,r1
        0x20001308:    4622        "F      MOV      r2,r4
        0x2000130a:    9b06        ..      LDR      r3,[sp,#0x18]
        0x2000130c:    2f00        ./      CMP      r7,#0
        0x2000130e:    d01e        ..      BEQ      0x2000134e ; spi_flash_write + 208
        0x20001310:    b2f8        ..      UXTB     r0,r7
        0x20001312:    9005        ..      STR      r0,[sp,#0x14]
        0x20001314:    0a3c        <.      LSRS     r4,r7,#8
        0x20001316:    d00e        ..      BEQ      0x20001336 ; spi_flash_write + 184
        0x20001318:    4630        0F      MOV      r0,r6
        0x2000131a:    4629        )F      MOV      r1,r5
        0x2000131c:    4617        .F      MOV      r7,r2
        0x2000131e:    461a        .F      MOV      r2,r3
        0x20001320:    f7ffff40    ..@.    BL       spifls_write ; 0x200011a4
        0x20001324:    9b06        ..      LDR      r3,[sp,#0x18]
        0x20001326:    463a        :F      MOV      r2,r7
        0x20001328:    6838        8h      LDR      r0,[r7,#0]
        0x2000132a:    18c0        ..      ADDS     r0,r0,r3
        0x2000132c:    6038        8`      STR      r0,[r7,#0]
        0x2000132e:    18ed        ..      ADDS     r5,r5,r3
        0x20001330:    18f6        ..      ADDS     r6,r6,r3
        0x20001332:    1e64        d.      SUBS     r4,r4,#1
        0x20001334:    d1f0        ..      BNE      0x20001318 ; spi_flash_write + 154
        0x20001336:    9f05        ..      LDR      r7,[sp,#0x14]
        0x20001338:    2f00        ./      CMP      r7,#0
        0x2000133a:    d008        ..      BEQ      0x2000134e ; spi_flash_write + 208
        0x2000133c:    4630        0F      MOV      r0,r6
        0x2000133e:    4629        )F      MOV      r1,r5
        0x20001340:    4614        .F      MOV      r4,r2
        0x20001342:    463a        :F      MOV      r2,r7
        0x20001344:    f7ffff2e    ....    BL       spifls_write ; 0x200011a4
        0x20001348:    6820         h      LDR      r0,[r4,#0]
        0x2000134a:    19c0        ..      ADDS     r0,r0,r7
        0x2000134c:    6020         `      STR      r0,[r4,#0]
        0x2000134e:    2000        .       MOVS     r0,#0
        0x20001350:    b007        ..      ADD      sp,sp,#0x1c
        0x20001352:    bdf0        ..      POP      {r4-r7,pc}
    spi_flash_ll_read
        0x20001354:    b5f0        ..      PUSH     {r4-r7,lr}
        0x20001356:    b085        ..      SUB      sp,sp,#0x14
        0x20001358:    4616        .F      MOV      r6,r2
        0x2000135a:    4604        .F      MOV      r4,r0
        0x2000135c:    b2ca        ..      UXTB     r2,r1
        0x2000135e:    9104        ..      STR      r1,[sp,#0x10]
        0x20001360:    0a0d        ..      LSRS     r5,r1,#8
        0x20001362:    2001        .       MOVS     r0,#1
        0x20001364:    0207        ..      LSLS     r7,r0,#8
        0x20001366:    2000        .       MOVS     r0,#0
        0x20001368:    2d00        .-      CMP      r5,#0
        0x2000136a:    d015        ..      BEQ      0x20001398 ; spi_flash_ll_read + 68
        0x2000136c:    d014        ..      BEQ      0x20001398 ; spi_flash_ll_read + 68
        0x2000136e:    9202        ..      STR      r2,[sp,#8]
        0x20001370:    9603        ..      STR      r6,[sp,#0xc]
        0x20001372:    9301        ..      STR      r3,[sp,#4]
        0x20001374:    461e        .F      MOV      r6,r3
        0x20001376:    4620         F      MOV      r0,r4
        0x20001378:    4631        1F      MOV      r1,r6
        0x2000137a:    463a        :F      MOV      r2,r7
        0x2000137c:    f7ffff54    ..T.    BL       spifls_read ; 0x20001228
        0x20001380:    19f6        ..      ADDS     r6,r6,r7
        0x20001382:    19e4        ..      ADDS     r4,r4,r7
        0x20001384:    1e6d        m.      SUBS     r5,r5,#1
        0x20001386:    d1f6        ..      BNE      0x20001376 ; spi_flash_ll_read + 34
        0x20001388:    21ff        .!      MOVS     r1,#0xff
        0x2000138a:    9d04        ..      LDR      r5,[sp,#0x10]
        0x2000138c:    4628        (F      MOV      r0,r5
        0x2000138e:    4388        .C      BICS     r0,r0,r1
        0x20001390:    9e03        ..      LDR      r6,[sp,#0xc]
        0x20001392:    9a02        ..      LDR      r2,[sp,#8]
        0x20001394:    9b01        ..      LDR      r3,[sp,#4]
        0x20001396:    e000        ..      B        0x2000139a ; spi_flash_ll_read + 70
        0x20001398:    9d04        ..      LDR      r5,[sp,#0x10]
        0x2000139a:    2a00        .*      CMP      r2,#0
        0x2000139c:    d003        ..      BEQ      0x200013a6 ; spi_flash_ll_read + 82
        0x2000139e:    1819        ..      ADDS     r1,r3,r0
        0x200013a0:    4620         F      MOV      r0,r4
        0x200013a2:    f7ffff41    ..A.    BL       spifls_read ; 0x20001228
        0x200013a6:    6035        5`      STR      r5,[r6,#0]
        0x200013a8:    2000        .       MOVS     r0,#0
        0x200013aa:    b005        ..      ADD      sp,sp,#0x14
        0x200013ac:    bdf0        ..      POP      {r4-r7,pc}
        0x200013ae:    46c0        .F      MOV      r8,r8
    spi_flash_cache_on
        0x200013b0:    4801        .H      LDR      r0,[pc,#4] ; [0x200013b8] = 0x40107000
        0x200013b2:    4902        .I      LDR      r1,[pc,#8] ; [0x200013bc] = 0x3060
        0x200013b4:    6001        .`      STR      r1,[r0,#0]
        0x200013b6:    4770        pG      BX       lr
    $d.27
    __arm_cp.20_0
        0x200013b8:    40107000    .p.@    DCD    1074819072
    __arm_cp.20_1
        0x200013bc:    00003060    `0..    DCD    12384
    $t.28
    spi_flash_cache_off
        0x200013c0:    4801        .H      LDR      r0,[pc,#4] ; [0x200013c8] = 0x40107000
        0x200013c2:    2100        .!      MOVS     r1,#0
        0x200013c4:    6001        .`      STR      r1,[r0,#0]
        0x200013c6:    4770        pG      BX       lr
    $d.29
    __arm_cp.21_0
        0x200013c8:    40107000    .p.@    DCD    1074819072
    $t.30
    spi_flash_deep_pd
        0x200013cc:    b580        ..      PUSH     {r7,lr}
        0x200013ce:    20b9        .       MOVS     r0,#0xb9
        0x200013d0:    2100        .!      MOVS     r1,#0
        0x200013d2:    460a        .F      MOV      r2,r1
        0x200013d4:    460b        .F      MOV      r3,r1
        0x200013d6:    f000f877    ..w.    BL       spifls_host_send_cmd ; 0x200014c8
        0x200013da:    bd80        ..      POP      {r7,pc}
    spi_flash_release_deep_pd
        0x200013dc:    b580        ..      PUSH     {r7,lr}
        0x200013de:    20ab        .       MOVS     r0,#0xab
        0x200013e0:    2100        .!      MOVS     r1,#0
        0x200013e2:    460a        .F      MOV      r2,r1
        0x200013e4:    460b        .F      MOV      r3,r1
        0x200013e6:    f000f86f    ..o.    BL       spifls_host_send_cmd ; 0x200014c8
        0x200013ea:    bd80        ..      POP      {r7,pc}
    radar_drv_get_uuid
        0x200013ec:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x200013ee:    2800        .(      CMP      r0,#0
        0x200013f0:    d017        ..      BEQ      0x20001422 ; radar_drv_get_uuid + 54
        0x200013f2:    4604        .F      MOV      r4,r0
        0x200013f4:    4d0b        .M      LDR      r5,[pc,#44] ; [0x20001424] = 0x20001834
        0x200013f6:    6868        hh      LDR      r0,[r5,#4]
        0x200013f8:    68a9        .h      LDR      r1,[r5,#8]
        0x200013fa:    4301        .C      ORRS     r1,r1,r0
        0x200013fc:    d101        ..      BNE      0x20001402 ; radar_drv_get_uuid + 22
        0x200013fe:    f7fffe45    ..E.    BL       spifls_get_flash_uid ; 0x2000108c
        0x20001402:    6868        hh      LDR      r0,[r5,#4]
        0x20001404:    68a9        .h      LDR      r1,[r5,#8]
        0x20001406:    7121        !q      STRB     r1,[r4,#4]
        0x20001408:    7020         p      STRB     r0,[r4,#0]
        0x2000140a:    0e0a        ..      LSRS     r2,r1,#24
        0x2000140c:    71e2        .q      STRB     r2,[r4,#7]
        0x2000140e:    0c0a        ..      LSRS     r2,r1,#16
        0x20001410:    71a2        .q      STRB     r2,[r4,#6]
        0x20001412:    0a09        ..      LSRS     r1,r1,#8
        0x20001414:    7161        aq      STRB     r1,[r4,#5]
        0x20001416:    0e01        ..      LSRS     r1,r0,#24
        0x20001418:    70e1        .p      STRB     r1,[r4,#3]
        0x2000141a:    0c01        ..      LSRS     r1,r0,#16
        0x2000141c:    70a1        .p      STRB     r1,[r4,#2]
        0x2000141e:    0a00        ..      LSRS     r0,r0,#8
        0x20001420:    7060        `p      STRB     r0,[r4,#1]
        0x20001422:    bdb0        ..      POP      {r4,r5,r7,pc}
    $d.5
    __arm_cp.2_0
        0x20001424:    20001834    4..     DCD    536877108
    $t.20
    spi_flash_init
        0x20001428:    b580        ..      PUSH     {r7,lr}
        0x2000142a:    4803        .H      LDR      r0,[pc,#12] ; [0x20001438] = 0x200015c0
        0x2000142c:    f000f818    ....    BL       spifls_host_init ; 0x20001460
        0x20001430:    f7fffe2c    ..,.    BL       spifls_get_flash_uid ; 0x2000108c
        0x20001434:    2000        .       MOVS     r0,#0
        0x20001436:    bd80        ..      POP      {r7,pc}
    $d.21
    __arm_cp.13_0
        0x20001438:    200015c0    ...     DCD    536876480
    $t.11
    spifls_host_clear_fifo_data
        0x2000143c:    2001        .       MOVS     r0,#1
        0x2000143e:    4770        pG      BX       lr
    spifls_host_get_rx_data
        0x20001440:    b510        ..      PUSH     {r4,lr}
        0x20001442:    2900        .)      CMP      r1,#0
        0x20001444:    d009        ..      BEQ      0x2000145a ; spifls_host_get_rx_data + 26
        0x20001446:    2200        ."      MOVS     r2,#0
        0x20001448:    4b1d        .K      LDR      r3,[pc,#116] ; [0x200014c0] = 0x4010800c
        0x2000144a:    681c        .h      LDR      r4,[r3,#0]
        0x2000144c:    0724        $.      LSLS     r4,r4,#28
        0x2000144e:    d4fc        ..      BMI      0x2000144a ; spifls_host_get_rx_data + 10
        0x20001450:    685c        \h      LDR      r4,[r3,#4]
        0x20001452:    5484        .T      STRB     r4,[r0,r2]
        0x20001454:    1c52        R.      ADDS     r2,r2,#1
        0x20001456:    428a        .B      CMP      r2,r1
        0x20001458:    d1f7        ..      BNE      0x2000144a ; spifls_host_get_rx_data + 10
        0x2000145a:    4608        .F      MOV      r0,r1
        0x2000145c:    bd10        ..      POP      {r4,pc}
        0x2000145e:    46c0        .F      MOV      r8,r8
    spifls_host_init
        0x20001460:    b510        ..      PUSH     {r4,lr}
        0x20001462:    7842        Bx      LDRB     r2,[r0,#1]
        0x20001464:    1e93        ..      SUBS     r3,r2,#2
        0x20001466:    4259        YB      RSBS     r1,r3,#0
        0x20001468:    4159        YA      ADCS     r1,r1,r3
        0x2000146a:    2a01        .*      CMP      r2,#1
        0x2000146c:    d100        ..      BNE      0x20001470 ; spifls_host_init + 16
        0x2000146e:    2108        .!      MOVS     r1,#8
        0x20001470:    7802        .x      LDRB     r2,[r0,#0]
        0x20001472:    2a02        .*      CMP      r2,#2
        0x20001474:    d102        ..      BNE      0x2000147c ; spifls_host_init + 28
        0x20001476:    2201        ."      MOVS     r2,#1
        0x20001478:    0412        ..      LSLS     r2,r2,#16
        0x2000147a:    1889        ..      ADDS     r1,r1,r2
        0x2000147c:    7882        .x      LDRB     r2,[r0,#2]
        0x2000147e:    0212        ..      LSLS     r2,r2,#8
        0x20001480:    1889        ..      ADDS     r1,r1,r2
        0x20001482:    78c2        .x      LDRB     r2,[r0,#3]
        0x20001484:    0752        R.      LSLS     r2,r2,#29
        0x20001486:    0e52        R.      LSRS     r2,r2,#25
        0x20001488:    1889        ..      ADDS     r1,r1,r2
        0x2000148a:    7902        .y      LDRB     r2,[r0,#4]
        0x2000148c:    2a00        .*      CMP      r2,#0
        0x2000148e:    d000        ..      BEQ      0x20001492 ; spifls_host_init + 50
        0x20001490:    3180        .1      ADDS     r1,r1,#0x80
        0x20001492:    7982        .y      LDRB     r2,[r0,#6]
        0x20001494:    7943        Cy      LDRB     r3,[r0,#5]
        0x20001496:    480a        .H      LDR      r0,[pc,#40] ; [0x200014c0] = 0x4010800c
        0x20001498:    6804        .h      LDR      r4,[r0,#0]
        0x2000149a:    07e4        ..      LSLS     r4,r4,#31
        0x2000149c:    d1fc        ..      BNE      0x20001498 ; spifls_host_init + 56
        0x2000149e:    2b00        .+      CMP      r3,#0
        0x200014a0:    d001        ..      BEQ      0x200014a6 ; spifls_host_init + 70
        0x200014a2:    2304        .#      MOVS     r3,#4
        0x200014a4:    4319        .C      ORRS     r1,r1,r3
        0x200014a6:    2a00        .*      CMP      r2,#0
        0x200014a8:    d001        ..      BEQ      0x200014ae ; spifls_host_init + 78
        0x200014aa:    2202        ."      MOVS     r2,#2
        0x200014ac:    4311        .C      ORRS     r1,r1,r2
        0x200014ae:    6081        .`      STR      r1,[r0,#8]
        0x200014b0:    2001        .       MOVS     r0,#1
        0x200014b2:    bd10        ..      POP      {r4,pc}
    spifls_host_read_disable
        0x200014b4:    4802        .H      LDR      r0,[pc,#8] ; [0x200014c0] = 0x4010800c
        0x200014b6:    6801        .h      LDR      r1,[r0,#0]
        0x200014b8:    0709        ..      LSLS     r1,r1,#28
        0x200014ba:    d5fc        ..      BPL      0x200014b6 ; spifls_host_read_disable + 2
        0x200014bc:    4770        pG      BX       lr
        0x200014be:    46c0        .F      MOV      r8,r8
    $d.5
    __arm_cp.2_0
        0x200014c0:    4010800c    ...@    DCD    1074823180
    $t.6
    spifls_host_read_enable
        0x200014c4:    4770        pG      BX       lr
        0x200014c6:    0000        ..      MOVS     r0,r0
    spifls_host_send_cmd
        0x200014c8:    b570        p.      PUSH     {r4-r6,lr}
        0x200014ca:    4c15        .L      LDR      r4,[pc,#84] ; [0x20001520] = 0x40108000
        0x200014cc:    2b00        .+      CMP      r3,#0
        0x200014ce:    d009        ..      BEQ      0x200014e4 ; spifls_host_send_cmd + 28
        0x200014d0:    68e5        .h      LDR      r5,[r4,#0xc]
        0x200014d2:    07ed        ..      LSLS     r5,r5,#31
        0x200014d4:    d1fc        ..      BNE      0x200014d0 ; spifls_host_send_cmd + 8
        0x200014d6:    6865        eh      LDR      r5,[r4,#4]
        0x200014d8:    4e12        .N      LDR      r6,[pc,#72] ; [0x20001524] = 0xfffe00ff
        0x200014da:    402e        .@      ANDS     r6,r6,r5
        0x200014dc:    05db        ..      LSLS     r3,r3,#23
        0x200014de:    0bdb        ..      LSRS     r3,r3,#15
        0x200014e0:    18f3        ..      ADDS     r3,r6,r3
        0x200014e2:    6063        c`      STR      r3,[r4,#4]
        0x200014e4:    2a03        .*      CMP      r2,#3
        0x200014e6:    d80e        ..      BHI      0x20001506 ; spifls_host_send_cmd + 62
        0x200014e8:    0092        ..      LSLS     r2,r2,#2
        0x200014ea:    a301        ..      ADR      r3,{pc}+6 ; 0x200014f0
        0x200014ec:    589a        .X      LDR      r2,[r3,r2]
        0x200014ee:    4697        .F      MOV      pc,r2
    $d.13
        0x200014f0:    20001501    ...     DCD    536876289
        0x200014f4:    2000150b    ...     DCD    536876299
        0x200014f8:    2000150f    ...     DCD    536876303
        0x200014fc:    20001507    ...     DCD    536876295
    $t.14
        0x20001500:    0209        ..      LSLS     r1,r1,#8
        0x20001502:    1808        ..      ADDS     r0,r1,r0
        0x20001504:    e007        ..      B        0x20001516 ; spifls_host_send_cmd + 78
        0x20001506:    0200        ..      LSLS     r0,r0,#8
        0x20001508:    e005        ..      B        0x20001516 ; spifls_host_send_cmd + 78
        0x2000150a:    2101        .!      MOVS     r1,#1
        0x2000150c:    e000        ..      B        0x20001510 ; spifls_host_send_cmd + 72
        0x2000150e:    2103        .!      MOVS     r1,#3
        0x20001510:    0409        ..      LSLS     r1,r1,#16
        0x20001512:    0200        ..      LSLS     r0,r0,#8
        0x20001514:    1840        @.      ADDS     r0,r0,r1
        0x20001516:    68e1        .h      LDR      r1,[r4,#0xc]
        0x20001518:    07c9        ..      LSLS     r1,r1,#31
        0x2000151a:    d1fc        ..      BNE      0x20001516 ; spifls_host_send_cmd + 78
        0x2000151c:    6020         `      STR      r0,[r4,#0]
        0x2000151e:    bd70        p.      POP      {r4-r6,pc}
    $d.15
    __arm_cp.7_0
        0x20001520:    40108000    ...@    DCD    1074823168
    __arm_cp.7_1
        0x20001524:    fffe00ff    ....    DCD    4294836479
    $t.7
    spifls_host_send_tx_fifo_data
        0x20001528:    b5f0        ..      PUSH     {r4-r7,lr}
        0x2000152a:    4c0d        .L      LDR      r4,[pc,#52] ; [0x20001560] = 0x40108008
        0x2000152c:    6863        ch      LDR      r3,[r4,#4]
        0x2000152e:    07db        ..      LSLS     r3,r3,#31
        0x20001530:    d1fc        ..      BNE      0x2000152c ; spifls_host_send_tx_fifo_data + 4
        0x20001532:    2501        .%      MOVS     r5,#1
        0x20001534:    2900        .)      CMP      r1,#0
        0x20001536:    462b        +F      MOV      r3,r5
        0x20001538:    d00f        ..      BEQ      0x2000155a ; spifls_host_send_tx_fifo_data + 50
        0x2000153a:    462b        +F      MOV      r3,r5
        0x2000153c:    7806        .x      LDRB     r6,[r0,#0]
        0x2000153e:    6867        gh      LDR      r7,[r4,#4]
        0x20001540:    077f        ..      LSLS     r7,r7,#29
        0x20001542:    d406        ..      BMI      0x20001552 ; spifls_host_send_tx_fifo_data + 42
        0x20001544:    2a00        .*      CMP      r2,#0
        0x20001546:    d002        ..      BEQ      0x2000154e ; spifls_host_send_tx_fifo_data + 38
        0x20001548:    2701        .'      MOVS     r7,#1
        0x2000154a:    023f        ?.      LSLS     r7,r7,#8
        0x2000154c:    19f6        ..      ADDS     r6,r6,r7
        0x2000154e:    6026        &`      STR      r6,[r4,#0]
        0x20001550:    e000        ..      B        0x20001554 ; spifls_host_send_tx_fifo_data + 44
        0x20001552:    2300        .#      MOVS     r3,#0
        0x20001554:    1c40        @.      ADDS     r0,r0,#1
        0x20001556:    1e49        I.      SUBS     r1,r1,#1
        0x20001558:    d1f0        ..      BNE      0x2000153c ; spifls_host_send_tx_fifo_data + 20
        0x2000155a:    402b        +@      ANDS     r3,r3,r5
        0x2000155c:    4618        .F      MOV      r0,r3
        0x2000155e:    bdf0        ..      POP      {r4-r7,pc}
    $d.8
    __arm_cp.4_0
        0x20001560:    40108008    ...@    DCD    1074823176

** Section #4 'RW_RAM' (SHT_PROGBITS) [SHF_ALLOC + SHF_WRITE]
    Size   : 108 bytes (alignment 4)
    Address: 0x20001564


** Section #5 'RW_RAM' (SHT_NOBITS) [SHF_ALLOC + SHF_WRITE]
    Size   : 792 bytes (alignment 8)
    Address: 0x200015d0


** Section #6 'ARM_LIB_HEAP' (SHT_NOBITS) [SHF_ALLOC + SHF_WRITE]
    Size   : 4096 bytes (alignment 8)
    Address: 0x2000f000


** Section #7 'RADAR_RAM' (SHT_PROGBITS) [SHF_ALLOC + SHF_WRITE]
    Size   : 132 bytes (alignment 32)
    Address: 0x20010000


** Section #8 '.debug_abbrev' (SHT_PROGBITS)
    Size   : 12537 bytes


** Section #9 '.debug_frame' (SHT_PROGBITS)
    Size   : 11072 bytes


** Section #10 '.debug_info' (SHT_PROGBITS)
    Size   : 70962 bytes


** Section #11 '.debug_line' (SHT_PROGBITS)
    Size   : 35107 bytes


** Section #12 '.debug_loc' (SHT_PROGBITS)
    Size   : 28788 bytes


** Section #13 '.debug_str' (SHT_PROGBITS)
    Size   : 62830 bytes


** Section #14 '.debug_ranges' (SHT_PROGBITS)
    Size   : 4600 bytes


** Section #15 '.symtab' (SHT_SYMTAB)
    Size   : 17872 bytes (alignment 4)
    String table #16 '.strtab'
    Last local symbol no. 782


** Section #16 '.strtab' (SHT_STRTAB)
    Size   : 11992 bytes


** Section #17 '.note' (SHT_NOTE)
    Size   : 44 bytes (alignment 4)


** Section #18 '.comment' (SHT_PROGBITS)
    Size   : 1592 bytes


** Section #19 '.shstrtab' (SHT_STRTAB)
    Size   : 196 bytes


