
========================================================================

** ELF Header Information

    File Name: E:\Designed\Airtouching\AT2410\at2410_sdk_v0.6.1_beta_20260320\examples\dpu\range_fft\range_fft_ulp\mdk\out_flashrun\flashrun.axf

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
    Section header entries: 24

    Program header offset: 355964 (0x00056e7c)
    Section header offset: 355996 (0x00056e9c)

    Section header string table index: 23

========================================================================

** Program header #0 (PT_LOAD) [PF_X + PF_W + PF_R + PF_ARM_ENTRY]
    Size : 51456 bytes (31852 bytes in file)
    Virtual address: 0x08000100 (Alignment 32)


========================================================================

** Section #1 'ER_IROM1' (SHT_PROGBITS) [SHF_ALLOC + SHF_EXECINSTR]
    Size   : 29576 bytes (alignment 8)
    Address: 0x08000100

    $d.realdata
    RESET
    __Vectors
        0x08000100:    20010cf8    ...     DCD    536939768
        0x08000104:    080002bd    ....    DCD    134218429
        0x08000108:    080015b5    ....    DCD    134223285
        0x0800010c:    080002c7    ....    DCD    134218439
        0x08000110:    00000000    ....    DCD    0
        0x08000114:    00000000    ....    DCD    0
        0x08000118:    00000000    ....    DCD    0
        0x0800011c:    00000000    ....    DCD    0
        0x08000120:    00000000    ....    DCD    0
        0x08000124:    00000000    ....    DCD    0
        0x08000128:    00000000    ....    DCD    0
        0x0800012c:    080015c5    ....    DCD    134223301
        0x08000130:    00000000    ....    DCD    0
        0x08000134:    00000000    ....    DCD    0
        0x08000138:    080015b7    ....    DCD    134223287
        0x0800013c:    080015c7    ....    DCD    134223303
        0x08000140:    08001611    ....    DCD    134223377
        0x08000144:    0800161b    ....    DCD    134223387
        0x08000148:    08001625    %...    DCD    134223397
        0x0800014c:    0800162f    /...    DCD    134223407
        0x08000150:    08001547    G...    DCD    134223175
        0x08000154:    08001639    9...    DCD    134223417
        0x08000158:    08001643    C...    DCD    134223427
        0x0800015c:    0800164d    M...    DCD    134223437
        0x08000160:    080015c1    ....    DCD    134223297
        0x08000164:    080015c3    ....    DCD    134223299
        0x08000168:    0800159d    ....    DCD    134223261
        0x0800016c:    08001595    ....    DCD    134223253
        0x08000170:    080002cf    ....    DCD    134218447
        0x08000174:    08001545    E...    DCD    134223173
        0x08000178:    080015b9    ....    DCD    134223289
        0x0800017c:    080002cf    ....    DCD    134218447
        0x08000180:    080002cf    ....    DCD    134218447
        0x08000184:    080015a5    ....    DCD    134223269
        0x08000188:    080002cf    ....    DCD    134218447
        0x0800018c:    0800153d    =...    DCD    134223165
        0x08000190:    080002cf    ....    DCD    134218447
        0x08000194:    080002cf    ....    DCD    134218447
        0x08000198:    080015ad    ....    DCD    134223277
        0x0800019c:    080002cf    ....    DCD    134218447
        0x080001a0:    0800154f    O...    DCD    134223183
        0x080001a4:    08001559    Y...    DCD    134223193
        0x080001a8:    08001563    c...    DCD    134223203
        0x080001ac:    0800156d    m...    DCD    134223213
        0x080001b0:    08001577    w...    DCD    134223223
        0x080001b4:    08001581    ....    DCD    134223233
        0x080001b8:    0800158b    ....    DCD    134223243
        0x080001bc:    0800153b    ;...    DCD    134223163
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
        0x080001fc:    0000722c    ,r..    DCD    29228
        0x08000200:    0000728c    .r..    DCD    29324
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
        0x08000242:    f000f987    ....    BL       _printf_int_dec ; 0x8000554
        0x08000246:    bd10        ..      POP      {r4,pc}
    .ARM.Collect$$_printf_percent$$00000014
    _printf_s
        0x08000248:    2973        s)      CMP      r1,#0x73
        0x0800024a:    d102        ..      BNE      _printf_percent_end ; 0x8000252
        0x0800024c:    f001f90c    ....    BL       _printf_string ; 0x8001468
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
        0x08000258:    f000f9de    ....    BL       _rand_init ; 0x8000618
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
        0x08000262:    4804        .H      LDR      r0,__lit__00000000 ; [0x8000274] = 0x20020000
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
        0x0800026a:    f003f961    ..a.    BL       main ; 0x8003530
        0x0800026e:    f001f93f    ..?.    BL       exit ; 0x80014f0
        0x08000272:    0000        ..      MOVS     r0,r0
    $d
    .ARM.Collect$$rtentry$$00002718
    __lit__00000000
        0x08000274:    20020000    ...     DCD    537001984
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
        0x08000280:    f001f9e9    ....    BL       _sys_exit ; 0x8001656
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
        0x080002bc:    4807        .H      LDR      r0,[pc,#28] ; [0x80002dc] = 0x80015c9
        0x080002be:    4780        .G      BLX      r0
        0x080002c0:    4807        .H      LDR      r0,[pc,#28] ; [0x80002e0] = 0x80001c1
        0x080002c2:    4700        .G      BX       r0
        0x080002c4:    e7fe        ..      B        0x80002c4 ; Reset_Handler + 8
    HardFault_Handler
        0x080002c6:    e7fe        ..      B        HardFault_Handler ; 0x80002c6
        0x080002c8:    e7fe        ..      B        0x80002c8 ; HardFault_Handler + 2
        0x080002ca:    e7fe        ..      B        0x80002ca ; HardFault_Handler + 4
        0x080002cc:    e7fe        ..      B        0x80002cc ; HardFault_Handler + 6
    AFC_PLL_Handler
    BOR_Handler
    CACHE_Handler
    EFUSE_Handler
    LIGHT_Handler
    PLL_Handler
    RC_CAL_Handler
        0x080002ce:    e7fe        ..      B        AFC_PLL_Handler ; 0x80002ce
    __user_initial_stackheap
        0x080002d0:    4804        .H      LDR      r0,[pc,#16] ; [0x80002e4] = 0x200109f8
        0x080002d2:    4905        .I      LDR      r1,[pc,#20] ; [0x80002e8] = 0x20010cf8
        0x080002d4:    4a05        .J      LDR      r2,[pc,#20] ; [0x80002ec] = 0x20010af8
        0x080002d6:    4b06        .K      LDR      r3,[pc,#24] ; [0x80002f0] = 0x20010af8
        0x080002d8:    4770        pG      BX       lr
    $d
        0x080002da:    0000        ..      DCW    0
        0x080002dc:    080015c9    ....    DCD    134223305
        0x080002e0:    080001c1    ....    DCD    134218177
        0x080002e4:    200109f8    ...     DCD    536939000
        0x080002e8:    20010cf8    ...     DCD    536939768
        0x080002ec:    20010af8    ...     DCD    536939256
        0x080002f0:    20010af8    ...     DCD    536939256
    $t
    .text
    __use_no_semihosting
        0x080002f4:    4770        pG      BX       lr
    .text
    __aeabi_llsl
    _ll_shift_l
        0x080002f6:    b510        ..      PUSH     {r4,lr}
        0x080002f8:    2a20         *      CMP      r2,#0x20
        0x080002fa:    db04        ..      BLT      0x8000306 ; __aeabi_llsl + 16
        0x080002fc:    4601        .F      MOV      r1,r0
        0x080002fe:    3a20         :      SUBS     r2,r2,#0x20
        0x08000300:    4091        .@      LSLS     r1,r1,r2
        0x08000302:    2000        .       MOVS     r0,#0
        0x08000304:    bd10        ..      POP      {r4,pc}
        0x08000306:    4091        .@      LSLS     r1,r1,r2
        0x08000308:    2320         #      MOVS     r3,#0x20
        0x0800030a:    1a9c        ..      SUBS     r4,r3,r2
        0x0800030c:    4603        .F      MOV      r3,r0
        0x0800030e:    40e3        .@      LSRS     r3,r3,r4
        0x08000310:    4319        .C      ORRS     r1,r1,r3
        0x08000312:    4090        .@      LSLS     r0,r0,r2
        0x08000314:    bd10        ..      POP      {r4,pc}
    .text
    __aeabi_llsr
    _ll_ushift_r
        0x08000316:    b510        ..      PUSH     {r4,lr}
        0x08000318:    2a20         *      CMP      r2,#0x20
        0x0800031a:    db04        ..      BLT      0x8000326 ; __aeabi_llsr + 16
        0x0800031c:    4608        .F      MOV      r0,r1
        0x0800031e:    3a20         :      SUBS     r2,r2,#0x20
        0x08000320:    40d0        .@      LSRS     r0,r0,r2
        0x08000322:    2100        .!      MOVS     r1,#0
        0x08000324:    bd10        ..      POP      {r4,pc}
        0x08000326:    460b        .F      MOV      r3,r1
        0x08000328:    2420         $      MOVS     r4,#0x20
        0x0800032a:    40d3        .@      LSRS     r3,r3,r2
        0x0800032c:    40d0        .@      LSRS     r0,r0,r2
        0x0800032e:    1aa2        ..      SUBS     r2,r4,r2
        0x08000330:    4091        .@      LSLS     r1,r1,r2
        0x08000332:    4308        .C      ORRS     r0,r0,r1
        0x08000334:    4619        .F      MOV      r1,r3
        0x08000336:    bd10        ..      POP      {r4,pc}
    .text
    __aeabi_lmul
    _ll_mul
        0x08000338:    4343        CC      MULS     r3,r0,r3
        0x0800033a:    4351        QC      MULS     r1,r2,r1
        0x0800033c:    b530        0.      PUSH     {r4,r5,lr}
        0x0800033e:    185c        \.      ADDS     r4,r3,r1
        0x08000340:    0c01        ..      LSRS     r1,r0,#16
        0x08000342:    0c13        ..      LSRS     r3,r2,#16
        0x08000344:    460d        .F      MOV      r5,r1
        0x08000346:    b292        ..      UXTH     r2,r2
        0x08000348:    435d        ]C      MULS     r5,r3,r5
        0x0800034a:    b280        ..      UXTH     r0,r0
        0x0800034c:    4351        QC      MULS     r1,r2,r1
        0x0800034e:    192c        ,.      ADDS     r4,r5,r4
        0x08000350:    4605        .F      MOV      r5,r0
        0x08000352:    4355        UC      MULS     r5,r2,r5
        0x08000354:    0c0a        ..      LSRS     r2,r1,#16
        0x08000356:    0409        ..      LSLS     r1,r1,#16
        0x08000358:    194d        M.      ADDS     r5,r1,r5
        0x0800035a:    4162        bA      ADCS     r2,r2,r4
        0x0800035c:    4358        XC      MULS     r0,r3,r0
        0x0800035e:    0c01        ..      LSRS     r1,r0,#16
        0x08000360:    0400        ..      LSLS     r0,r0,#16
        0x08000362:    1940        @.      ADDS     r0,r0,r5
        0x08000364:    4151        QA      ADCS     r1,r1,r2
        0x08000366:    bd30        0.      POP      {r4,r5,pc}
    .text
    __aeabi_uldivmod
    _ll_udiv
        0x08000368:    b5fe        ..      PUSH     {r1-r7,lr}
        0x0800036a:    4604        .F      MOV      r4,r0
        0x0800036c:    4610        .F      MOV      r0,r2
        0x0800036e:    460d        .F      MOV      r5,r1
        0x08000370:    4318        .C      ORRS     r0,r0,r3
        0x08000372:    d073        s.      BEQ      0x800045c ; __aeabi_uldivmod + 244
        0x08000374:    46a6        .F      MOV      lr,r4
        0x08000376:    468c        .F      MOV      r12,r1
        0x08000378:    2000        .       MOVS     r0,#0
        0x0800037a:    1aa4        ..      SUBS     r4,r4,r2
        0x0800037c:    4601        .F      MOV      r1,r0
        0x0800037e:    419d        .A      SBCS     r5,r5,r3
        0x08000380:    d367        g.      BCC      0x8000452 ; __aeabi_uldivmod + 234
        0x08000382:    4666        fF      MOV      r6,r12
        0x08000384:    2700        .'      MOVS     r7,#0
        0x08000386:    2401        .$      MOVS     r4,#1
        0x08000388:    463d        =F      MOV      r5,r7
        0x0800038a:    1ab6        ..      SUBS     r6,r6,r2
        0x0800038c:    419d        .A      SBCS     r5,r5,r3
        0x0800038e:    d302        ..      BCC      0x8000396 ; __aeabi_uldivmod + 46
        0x08000390:    4613        .F      MOV      r3,r2
        0x08000392:    463a        :F      MOV      r2,r7
        0x08000394:    2421        !$      MOVS     r4,#0x21
        0x08000396:    4665        eF      MOV      r5,r12
        0x08000398:    4676        vF      MOV      r6,lr
        0x0800039a:    042f        /.      LSLS     r7,r5,#16
        0x0800039c:    0c36        6.      LSRS     r6,r6,#16
        0x0800039e:    433e        >C      ORRS     r6,r6,r7
        0x080003a0:    0c2d        -.      LSRS     r5,r5,#16
        0x080003a2:    1ab6        ..      SUBS     r6,r6,r2
        0x080003a4:    419d        .A      SBCS     r5,r5,r3
        0x080003a6:    d304        ..      BCC      0x80003b2 ; __aeabi_uldivmod + 74
        0x080003a8:    0c15        ..      LSRS     r5,r2,#16
        0x080003aa:    041b        ..      LSLS     r3,r3,#16
        0x080003ac:    432b        +C      ORRS     r3,r3,r5
        0x080003ae:    0412        ..      LSLS     r2,r2,#16
        0x080003b0:    3410        .4      ADDS     r4,r4,#0x10
        0x080003b2:    4665        eF      MOV      r5,r12
        0x080003b4:    4676        vF      MOV      r6,lr
        0x080003b6:    062f        /.      LSLS     r7,r5,#24
        0x080003b8:    0a36        6.      LSRS     r6,r6,#8
        0x080003ba:    433e        >C      ORRS     r6,r6,r7
        0x080003bc:    0a2d        -.      LSRS     r5,r5,#8
        0x080003be:    1ab6        ..      SUBS     r6,r6,r2
        0x080003c0:    419d        .A      SBCS     r5,r5,r3
        0x080003c2:    d304        ..      BCC      0x80003ce ; __aeabi_uldivmod + 102
        0x080003c4:    0e15        ..      LSRS     r5,r2,#24
        0x080003c6:    021b        ..      LSLS     r3,r3,#8
        0x080003c8:    432b        +C      ORRS     r3,r3,r5
        0x080003ca:    0212        ..      LSLS     r2,r2,#8
        0x080003cc:    3408        .4      ADDS     r4,r4,#8
        0x080003ce:    4665        eF      MOV      r5,r12
        0x080003d0:    4676        vF      MOV      r6,lr
        0x080003d2:    072f        /.      LSLS     r7,r5,#28
        0x080003d4:    0936        6.      LSRS     r6,r6,#4
        0x080003d6:    433e        >C      ORRS     r6,r6,r7
        0x080003d8:    092d        -.      LSRS     r5,r5,#4
        0x080003da:    1ab6        ..      SUBS     r6,r6,r2
        0x080003dc:    419d        .A      SBCS     r5,r5,r3
        0x080003de:    d304        ..      BCC      0x80003ea ; __aeabi_uldivmod + 130
        0x080003e0:    0f15        ..      LSRS     r5,r2,#28
        0x080003e2:    011b        ..      LSLS     r3,r3,#4
        0x080003e4:    432b        +C      ORRS     r3,r3,r5
        0x080003e6:    0112        ..      LSLS     r2,r2,#4
        0x080003e8:    1d24        $.      ADDS     r4,r4,#4
        0x080003ea:    4665        eF      MOV      r5,r12
        0x080003ec:    4676        vF      MOV      r6,lr
        0x080003ee:    07af        ..      LSLS     r7,r5,#30
        0x080003f0:    08b6        ..      LSRS     r6,r6,#2
        0x080003f2:    433e        >C      ORRS     r6,r6,r7
        0x080003f4:    08ad        ..      LSRS     r5,r5,#2
        0x080003f6:    1ab6        ..      SUBS     r6,r6,r2
        0x080003f8:    419d        .A      SBCS     r5,r5,r3
        0x080003fa:    d304        ..      BCC      0x8000406 ; __aeabi_uldivmod + 158
        0x080003fc:    0f95        ..      LSRS     r5,r2,#30
        0x080003fe:    009b        ..      LSLS     r3,r3,#2
        0x08000400:    432b        +C      ORRS     r3,r3,r5
        0x08000402:    0092        ..      LSLS     r2,r2,#2
        0x08000404:    1ca4        ..      ADDS     r4,r4,#2
        0x08000406:    4665        eF      MOV      r5,r12
        0x08000408:    4676        vF      MOV      r6,lr
        0x0800040a:    07ef        ..      LSLS     r7,r5,#31
        0x0800040c:    0876        v.      LSRS     r6,r6,#1
        0x0800040e:    433e        >C      ORRS     r6,r6,r7
        0x08000410:    086d        m.      LSRS     r5,r5,#1
        0x08000412:    1ab6        ..      SUBS     r6,r6,r2
        0x08000414:    419d        .A      SBCS     r5,r5,r3
        0x08000416:    d31a        ..      BCC      0x800044e ; __aeabi_uldivmod + 230
        0x08000418:    1892        ..      ADDS     r2,r2,r2
        0x0800041a:    415b        [A      ADCS     r3,r3,r3
        0x0800041c:    1c64        d.      ADDS     r4,r4,#1
        0x0800041e:    e016        ..      B        0x800044e ; __aeabi_uldivmod + 230
        0x08000420:    1800        ..      ADDS     r0,r0,r0
        0x08000422:    4676        vF      MOV      r6,lr
        0x08000424:    4665        eF      MOV      r5,r12
        0x08000426:    4149        IA      ADCS     r1,r1,r1
        0x08000428:    1ab7        ..      SUBS     r7,r6,r2
        0x0800042a:    419d        .A      SBCS     r5,r5,r3
        0x0800042c:    9101        ..      STR      r1,[sp,#4]
        0x0800042e:    9000        ..      STR      r0,[sp,#0]
        0x08000430:    d309        ..      BCC      0x8000446 ; __aeabi_uldivmod + 222
        0x08000432:    4660        `F      MOV      r0,r12
        0x08000434:    1ab1        ..      SUBS     r1,r6,r2
        0x08000436:    4198        .A      SBCS     r0,r0,r3
        0x08000438:    468e        .F      MOV      lr,r1
        0x0800043a:    4684        .F      MOV      r12,r0
        0x0800043c:    9800        ..      LDR      r0,[sp,#0]
        0x0800043e:    9901        ..      LDR      r1,[sp,#4]
        0x08000440:    2500        .%      MOVS     r5,#0
        0x08000442:    1c40        @.      ADDS     r0,r0,#1
        0x08000444:    4169        iA      ADCS     r1,r1,r5
        0x08000446:    07dd        ..      LSLS     r5,r3,#31
        0x08000448:    0852        R.      LSRS     r2,r2,#1
        0x0800044a:    432a        *C      ORRS     r2,r2,r5
        0x0800044c:    085b        [.      LSRS     r3,r3,#1
        0x0800044e:    1e64        d.      SUBS     r4,r4,#1
        0x08000450:    d5e6        ..      BPL      0x8000420 ; __aeabi_uldivmod + 184
        0x08000452:    4672        rF      MOV      r2,lr
        0x08000454:    4663        cF      MOV      r3,r12
        0x08000456:    b003        ..      ADD      sp,sp,#0xc
        0x08000458:    bdf0        ..      POP      {r4-r7,pc}
        0x0800045a:    e7ff        ..      B        0x800045c ; __aeabi_uldivmod + 244
        0x0800045c:    4620         F      MOV      r0,r4
        0x0800045e:    4328        (C      ORRS     r0,r0,r5
        0x08000460:    d007        ..      BEQ      0x8000472 ; __aeabi_uldivmod + 266
        0x08000462:    2000        .       MOVS     r0,#0
        0x08000464:    43c0        .C      MVNS     r0,r0
        0x08000466:    4601        .F      MOV      r1,r0
        0x08000468:    46c0        .F      MOV      r8,r8
        0x0800046a:    46c0        .F      MOV      r8,r8
        0x0800046c:    4622        "F      MOV      r2,r4
        0x0800046e:    462b        +F      MOV      r3,r5
        0x08000470:    e7f1        ..      B        0x8000456 ; __aeabi_uldivmod + 238
        0x08000472:    2000        .       MOVS     r0,#0
        0x08000474:    4601        .F      MOV      r1,r0
        0x08000476:    e7f7        ..      B        0x8000468 ; __aeabi_uldivmod + 256
    .text
    __2printf
        0x08000478:    b40f        ..      PUSH     {r0-r3}
        0x0800047a:    4905        .I      LDR      r1,[pc,#20] ; [0x8000490] = 0x2001073c
        0x0800047c:    b510        ..      PUSH     {r4,lr}
        0x0800047e:    aa03        ..      ADD      r2,sp,#0xc
        0x08000480:    9802        ..      LDR      r0,[sp,#8]
        0x08000482:    f000fff5    ....    BL       _printf_char_file ; 0x8001470
        0x08000486:    bc10        ..      POP      {r4}
        0x08000488:    bc08        ..      POP      {r3}
        0x0800048a:    b004        ..      ADD      sp,sp,#0x10
        0x0800048c:    4718        .G      BX       r3
    $d
        0x0800048e:    0000        ..      DCW    0
        0x08000490:    2001073c    <..     DCD    536938300
    $t
    .text
    __printf
        0x08000494:    b5f8        ..      PUSH     {r3-r7,lr}
        0x08000496:    460e        .F      MOV      r6,r1
        0x08000498:    4604        .F      MOV      r4,r0
        0x0800049a:    2000        .       MOVS     r0,#0
        0x0800049c:    6220         b      STR      r0,[r4,#0x20]
        0x0800049e:    4620         F      MOV      r0,r4
        0x080004a0:    68e1        .h      LDR      r1,[r4,#0xc]
        0x080004a2:    4788        .G      BLX      r1
        0x080004a4:    2800        .(      CMP      r0,#0
        0x080004a6:    d029        ).      BEQ      0x80004fc ; __printf + 104
        0x080004a8:    2825        %(      CMP      r0,#0x25
        0x080004aa:    d002        ..      BEQ      0x80004b2 ; __printf + 30
        0x080004ac:    6862        bh      LDR      r2,[r4,#4]
        0x080004ae:    68a1        .h      LDR      r1,[r4,#8]
        0x080004b0:    e020         .      B        0x80004f4 ; __printf + 96
        0x080004b2:    68e1        .h      LDR      r1,[r4,#0xc]
        0x080004b4:    4620         F      MOV      r0,r4
        0x080004b6:    2700        .'      MOVS     r7,#0
        0x080004b8:    4788        .G      BLX      r1
        0x080004ba:    0005        ..      MOVS     r5,r0
        0x080004bc:    d01e        ..      BEQ      0x80004fc ; __printf + 104
        0x080004be:    4628        (F      MOV      r0,r5
        0x080004c0:    3841        A8      SUBS     r0,r0,#0x41
        0x080004c2:    2819        .(      CMP      r0,#0x19
        0x080004c4:    d802        ..      BHI      0x80004cc ; __printf + 56
        0x080004c6:    2701        .'      MOVS     r7,#1
        0x080004c8:    02ff        ..      LSLS     r7,r7,#11
        0x080004ca:    3520         5      ADDS     r5,r5,#0x20
        0x080004cc:    4632        2F      MOV      r2,r6
        0x080004ce:    4620         F      MOV      r0,r4
        0x080004d0:    6027        '`      STR      r7,[r4,#0]
        0x080004d2:    4629        )F      MOV      r1,r5
        0x080004d4:    f7fffeb2    ....    BL       _printf_percent ; 0x800023c
        0x080004d8:    2800        .(      CMP      r0,#0
        0x080004da:    d008        ..      BEQ      0x80004ee ; __printf + 90
        0x080004dc:    2801        .(      CMP      r0,#1
        0x080004de:    d004        ..      BEQ      0x80004ea ; __printf + 86
        0x080004e0:    1df6        ..      ADDS     r6,r6,#7
        0x080004e2:    08f6        ..      LSRS     r6,r6,#3
        0x080004e4:    00f6        ..      LSLS     r6,r6,#3
        0x080004e6:    3608        .6      ADDS     r6,r6,#8
        0x080004e8:    e7d9        ..      B        0x800049e ; __printf + 10
        0x080004ea:    1d36        6.      ADDS     r6,r6,#4
        0x080004ec:    e7d7        ..      B        0x800049e ; __printf + 10
        0x080004ee:    6862        bh      LDR      r2,[r4,#4]
        0x080004f0:    4628        (F      MOV      r0,r5
        0x080004f2:    68a1        .h      LDR      r1,[r4,#8]
        0x080004f4:    4790        .G      BLX      r2
        0x080004f6:    6a20         j      LDR      r0,[r4,#0x20]
        0x080004f8:    1c40        @.      ADDS     r0,r0,#1
        0x080004fa:    e7cf        ..      B        0x800049c ; __printf + 8
        0x080004fc:    6a20         j      LDR      r0,[r4,#0x20]
        0x080004fe:    bdf8        ..      POP      {r3-r7,pc}
    .text
    _printf_str
        0x08000500:    b570        p.      PUSH     {r4-r6,lr}
        0x08000502:    460c        .F      MOV      r4,r1
        0x08000504:    4605        .F      MOV      r5,r0
        0x08000506:    2a01        .*      CMP      r2,#1
        0x08000508:    d005        ..      BEQ      0x8000516 ; _printf_str + 22
        0x0800050a:    7828        (x      LDRB     r0,[r5,#0]
        0x0800050c:    0680        ..      LSLS     r0,r0,#26
        0x0800050e:    d500        ..      BPL      0x8000512 ; _printf_str + 18
        0x08000510:    69ea        .i      LDR      r2,[r5,#0x1c]
        0x08000512:    2300        .#      MOVS     r3,#0
        0x08000514:    e002        ..      B        0x800051c ; _printf_str + 28
        0x08000516:    2301        .#      MOVS     r3,#1
        0x08000518:    e005        ..      B        0x8000526 ; _printf_str + 38
        0x0800051a:    1c5b        [.      ADDS     r3,r3,#1
        0x0800051c:    4293        .B      CMP      r3,r2
        0x0800051e:    d202        ..      BCS      0x8000526 ; _printf_str + 38
        0x08000520:    5ce0        .\      LDRB     r0,[r4,r3]
        0x08000522:    2800        .(      CMP      r0,#0
        0x08000524:    d1f9        ..      BNE      0x800051a ; _printf_str + 26
        0x08000526:    69a8        .i      LDR      r0,[r5,#0x18]
        0x08000528:    18e6        ..      ADDS     r6,r4,r3
        0x0800052a:    1ac0        ..      SUBS     r0,r0,r3
        0x0800052c:    61a8        .a      STR      r0,[r5,#0x18]
        0x0800052e:    6a28        (j      LDR      r0,[r5,#0x20]
        0x08000530:    18c0        ..      ADDS     r0,r0,r3
        0x08000532:    6228        (b      STR      r0,[r5,#0x20]
        0x08000534:    4628        (F      MOV      r0,r5
        0x08000536:    46c0        .F      MOV      r8,r8
        0x08000538:    46c0        .F      MOV      r8,r8
        0x0800053a:    e004        ..      B        0x8000546 ; _printf_str + 70
        0x0800053c:    686a        jh      LDR      r2,[r5,#4]
        0x0800053e:    7820         x      LDRB     r0,[r4,#0]
        0x08000540:    68a9        .h      LDR      r1,[r5,#8]
        0x08000542:    1c64        d.      ADDS     r4,r4,#1
        0x08000544:    4790        .G      BLX      r2
        0x08000546:    42b4        .B      CMP      r4,r6
        0x08000548:    d3f8        ..      BCC      0x800053c ; _printf_str + 60
        0x0800054a:    4628        (F      MOV      r0,r5
        0x0800054c:    46c0        .F      MOV      r8,r8
        0x0800054e:    46c0        .F      MOV      r8,r8
        0x08000550:    bd70        p.      POP      {r4-r6,pc}
        0x08000552:    0000        ..      MOVS     r0,r0
    .text
    _printf_int_dec
        0x08000554:    b5f7        ..      PUSH     {r0-r2,r4-r7,lr}
        0x08000556:    2500        .%      MOVS     r5,#0
        0x08000558:    2975        u)      CMP      r1,#0x75
        0x0800055a:    6810        .h      LDR      r0,[r2,#0]
        0x0800055c:    9900        ..      LDR      r1,[sp,#0]
        0x0800055e:    a614        ..      ADR      r6,{pc}+0x52 ; 0x80005b0
        0x08000560:    d011        ..      BEQ      0x8000586 ; _printf_int_dec + 50
        0x08000562:    46c0        .F      MOV      r8,r8
        0x08000564:    46c0        .F      MOV      r8,r8
        0x08000566:    2800        .(      CMP      r0,#0
        0x08000568:    da02        ..      BGE      0x8000570 ; _printf_int_dec + 28
        0x0800056a:    4240        @B      RSBS     r0,r0,#0
        0x0800056c:    a611        ..      ADR      r6,{pc}+0x48 ; 0x80005b4
        0x0800056e:    e008        ..      B        0x8000582 ; _printf_int_dec + 46
        0x08000570:    9900        ..      LDR      r1,[sp,#0]
        0x08000572:    6809        .h      LDR      r1,[r1,#0]
        0x08000574:    078a        ..      LSLS     r2,r1,#30
        0x08000576:    d501        ..      BPL      0x800057c ; _printf_int_dec + 40
        0x08000578:    a60f        ..      ADR      r6,{pc}+0x40 ; 0x80005b8
        0x0800057a:    e002        ..      B        0x8000582 ; _printf_int_dec + 46
        0x0800057c:    0749        I.      LSLS     r1,r1,#29
        0x0800057e:    d504        ..      BPL      0x800058a ; _printf_int_dec + 54
        0x08000580:    a60e        ..      ADR      r6,{pc}+0x3c ; 0x80005bc
        0x08000582:    2501        .%      MOVS     r5,#1
        0x08000584:    e001        ..      B        0x800058a ; _printf_int_dec + 54
        0x08000586:    46c0        .F      MOV      r8,r8
        0x08000588:    46c0        .F      MOV      r8,r8
        0x0800058a:    9f00        ..      LDR      r7,[sp,#0]
        0x0800058c:    2400        .$      MOVS     r4,#0
        0x0800058e:    3724        $7      ADDS     r7,r7,#0x24
        0x08000590:    e004        ..      B        0x800059c ; _printf_int_dec + 72
        0x08000592:    f000ff81    ....    BL       __rt_udiv10 ; 0x8001498
        0x08000596:    3130        01      ADDS     r1,r1,#0x30
        0x08000598:    5539        9U      STRB     r1,[r7,r4]
        0x0800059a:    1c64        d.      ADDS     r4,r4,#1
        0x0800059c:    2800        .(      CMP      r0,#0
        0x0800059e:    d1f8        ..      BNE      0x8000592 ; _printf_int_dec + 62
        0x080005a0:    462b        +F      MOV      r3,r5
        0x080005a2:    4632        2F      MOV      r2,r6
        0x080005a4:    4621        !F      MOV      r1,r4
        0x080005a6:    9800        ..      LDR      r0,[sp,#0]
        0x080005a8:    f000fef3    ....    BL       _printf_int_common ; 0x8001392
        0x080005ac:    bdfe        ..      POP      {r1-r7,pc}
    $d
        0x080005ae:    0000        ..      DCW    0
        0x080005b0:    00000000    ....    DCD    0
        0x080005b4:    0000002d    -...    DCD    45
        0x080005b8:    0000002b    +...    DCD    43
        0x080005bc:    00000020     ...    DCD    32
    $t
    .text
    puts
        0x080005c0:    b510        ..      PUSH     {r4,lr}
        0x080005c2:    4604        .F      MOV      r4,r0
        0x080005c4:    e003        ..      B        0x80005ce ; puts + 14
        0x080005c6:    f002fa35    ..5.    BL       fputc ; 0x8002a34
        0x080005ca:    1c40        @.      ADDS     r0,r0,#1
        0x080005cc:    d008        ..      BEQ      0x80005e0 ; puts + 32
        0x080005ce:    7820         x      LDRB     r0,[r4,#0]
        0x080005d0:    4905        .I      LDR      r1,[pc,#20] ; [0x80005e8] = 0x2001073c
        0x080005d2:    1c64        d.      ADDS     r4,r4,#1
        0x080005d4:    2800        .(      CMP      r0,#0
        0x080005d6:    d1f6        ..      BNE      0x80005c6 ; puts + 6
        0x080005d8:    200a        .       MOVS     r0,#0xa
        0x080005da:    f002fa2b    ..+.    BL       fputc ; 0x8002a34
        0x080005de:    bd10        ..      POP      {r4,pc}
        0x080005e0:    2000        .       MOVS     r0,#0
        0x080005e2:    43c0        .C      MVNS     r0,r0
        0x080005e4:    bd10        ..      POP      {r4,pc}
    $d
        0x080005e6:    0000        ..      DCW    0
        0x080005e8:    2001073c    <..     DCD    536938300
    $t
    .text
    srand
        0x080005ec:    4a0b        .J      LDR      r2,[pc,#44] ; [0x800061c] = 0x200106d4
        0x080005ee:    b530        0.      PUSH     {r4,r5,lr}
        0x080005f0:    4611        .F      MOV      r1,r2
        0x080005f2:    4c0b        .L      LDR      r4,[pc,#44] ; [0x8000620] = 0x66d619e1
        0x080005f4:    3160        `1      ADDS     r1,r1,#0x60
        0x080005f6:    460b        .F      MOV      r3,r1
        0x080005f8:    3bdc        .;      SUBS     r3,r3,#0xdc
        0x080005fa:    c10c        ..      STM      r1!,{r2,r3}
        0x080005fc:    2137        7!      MOVS     r1,#0x37
        0x080005fe:    e006        ..      B        0x800060e ; srand + 34
        0x08000600:    0c02        ..      LSRS     r2,r0,#16
        0x08000602:    008d        ..      LSLS     r5,r1,#2
        0x08000604:    1812        ..      ADDS     r2,r2,r0
        0x08000606:    515a        ZQ      STR      r2,[r3,r5]
        0x08000608:    4a06        .J      LDR      r2,[pc,#24] ; [0x8000624] = 0x10dcd
        0x0800060a:    4350        PC      MULS     r0,r2,r0
        0x0800060c:    1900        ..      ADDS     r0,r0,r4
        0x0800060e:    460a        .F      MOV      r2,r1
        0x08000610:    1e49        I.      SUBS     r1,r1,#1
        0x08000612:    2a00        .*      CMP      r2,#0
        0x08000614:    dcf4        ..      BGT      0x8000600 ; srand + 20
        0x08000616:    bd30        0.      POP      {r4,r5,pc}
    _rand_init
        0x08000618:    2001        .       MOVS     r0,#1
        0x0800061a:    e7e7        ..      B        srand ; 0x80005ec
    $d
        0x0800061c:    200106d4    ...     DCD    536938196
        0x08000620:    66d619e1    ...f    DCD    1725307361
        0x08000624:    00010dcd    ....    DCD    69069
    $t
    .text
    __aeabi_memcpy
    __rt_memcpy
        0x08000628:    b5f8        ..      PUSH     {r3-r7,lr}
        0x0800062a:    2a04        .*      CMP      r2,#4
        0x0800062c:    d32c        ,.      BCC      0x8000688 ; __aeabi_memcpy + 96
        0x0800062e:    0783        ..      LSLS     r3,r0,#30
        0x08000630:    d012        ..      BEQ      0x8000658 ; __aeabi_memcpy + 48
        0x08000632:    780b        .x      LDRB     r3,[r1,#0]
        0x08000634:    1c49        I.      ADDS     r1,r1,#1
        0x08000636:    7003        .p      STRB     r3,[r0,#0]
        0x08000638:    1c40        @.      ADDS     r0,r0,#1
        0x0800063a:    1e52        R.      SUBS     r2,r2,#1
        0x0800063c:    0783        ..      LSLS     r3,r0,#30
        0x0800063e:    d00b        ..      BEQ      0x8000658 ; __aeabi_memcpy + 48
        0x08000640:    780b        .x      LDRB     r3,[r1,#0]
        0x08000642:    1c49        I.      ADDS     r1,r1,#1
        0x08000644:    7003        .p      STRB     r3,[r0,#0]
        0x08000646:    1c40        @.      ADDS     r0,r0,#1
        0x08000648:    1e52        R.      SUBS     r2,r2,#1
        0x0800064a:    0783        ..      LSLS     r3,r0,#30
        0x0800064c:    d004        ..      BEQ      0x8000658 ; __aeabi_memcpy + 48
        0x0800064e:    780b        .x      LDRB     r3,[r1,#0]
        0x08000650:    1c49        I.      ADDS     r1,r1,#1
        0x08000652:    7003        .p      STRB     r3,[r0,#0]
        0x08000654:    1c40        @.      ADDS     r0,r0,#1
        0x08000656:    1e52        R.      SUBS     r2,r2,#1
        0x08000658:    078b        ..      LSLS     r3,r1,#30
        0x0800065a:    0f9b        ..      LSRS     r3,r3,#30
        0x0800065c:    d005        ..      BEQ      0x800066a ; __aeabi_memcpy + 66
        0x0800065e:    1ac9        ..      SUBS     r1,r1,r3
        0x08000660:    00df        ..      LSLS     r7,r3,#3
        0x08000662:    2320         #      MOVS     r3,#0x20
        0x08000664:    1bde        ..      SUBS     r6,r3,r7
        0x08000666:    c908        ..      LDM      r1!,{r3}
        0x08000668:    e00a        ..      B        0x8000680 ; __aeabi_memcpy + 88
        0x0800066a:    f7fffe0b    ....    BL       __aeabi_memcpy4 ; 0x8000284
        0x0800066e:    bdf8        ..      POP      {r3-r7,pc}
        0x08000670:    461d        .F      MOV      r5,r3
        0x08000672:    c908        ..      LDM      r1!,{r3}
        0x08000674:    40fd        .@      LSRS     r5,r5,r7
        0x08000676:    461c        .F      MOV      r4,r3
        0x08000678:    40b4        .@      LSLS     r4,r4,r6
        0x0800067a:    432c        ,C      ORRS     r4,r4,r5
        0x0800067c:    c010        ..      STM      r0!,{r4}
        0x0800067e:    1f12        ..      SUBS     r2,r2,#4
        0x08000680:    2a04        .*      CMP      r2,#4
        0x08000682:    d2f5        ..      BCS      0x8000670 ; __aeabi_memcpy + 72
        0x08000684:    08f3        ..      LSRS     r3,r6,#3
        0x08000686:    1ac9        ..      SUBS     r1,r1,r3
        0x08000688:    1e52        R.      SUBS     r2,r2,#1
        0x0800068a:    d4f0        ..      BMI      0x800066e ; __aeabi_memcpy + 70
        0x0800068c:    780b        .x      LDRB     r3,[r1,#0]
        0x0800068e:    1c49        I.      ADDS     r1,r1,#1
        0x08000690:    7003        .p      STRB     r3,[r0,#0]
        0x08000692:    1c40        @.      ADDS     r0,r0,#1
        0x08000694:    1e52        R.      SUBS     r2,r2,#1
        0x08000696:    d4ea        ..      BMI      0x800066e ; __aeabi_memcpy + 70
        0x08000698:    780b        .x      LDRB     r3,[r1,#0]
        0x0800069a:    1c49        I.      ADDS     r1,r1,#1
        0x0800069c:    7003        .p      STRB     r3,[r0,#0]
        0x0800069e:    1c40        @.      ADDS     r0,r0,#1
        0x080006a0:    2a01        .*      CMP      r2,#1
        0x080006a2:    d4e4        ..      BMI      0x800066e ; __aeabi_memcpy + 70
        0x080006a4:    7809        .x      LDRB     r1,[r1,#0]
        0x080006a6:    7001        .p      STRB     r1,[r0,#0]
        0x080006a8:    bdf8        ..      POP      {r3-r7,pc}
    .text
    __aeabi_memmove4
    __aeabi_memmove8
        0x080006aa:    1a43        C.      SUBS     r3,r0,r1
        0x080006ac:    b570        p.      PUSH     {r4-r6,lr}
        0x080006ae:    4293        .B      CMP      r3,r2
        0x080006b0:    d21b        ..      BCS      0x80006ea ; __aeabi_memmove4 + 64
        0x080006b2:    1889        ..      ADDS     r1,r1,r2
        0x080006b4:    1880        ..      ADDS     r0,r0,r2
        0x080006b6:    e004        ..      B        0x80006c2 ; __aeabi_memmove4 + 24
        0x080006b8:    1e49        I.      SUBS     r1,r1,#1
        0x080006ba:    1e40        @.      SUBS     r0,r0,#1
        0x080006bc:    780b        .x      LDRB     r3,[r1,#0]
        0x080006be:    1e52        R.      SUBS     r2,r2,#1
        0x080006c0:    7003        .p      STRB     r3,[r0,#0]
        0x080006c2:    0793        ..      LSLS     r3,r2,#30
        0x080006c4:    d1f8        ..      BNE      0x80006b8 ; __aeabi_memmove4 + 14
        0x080006c6:    e006        ..      B        0x80006d6 ; __aeabi_memmove4 + 44
        0x080006c8:    3910        .9      SUBS     r1,r1,#0x10
        0x080006ca:    3810        .8      SUBS     r0,r0,#0x10
        0x080006cc:    c978        x.      LDM      r1!,{r3-r6}
        0x080006ce:    3910        .9      SUBS     r1,r1,#0x10
        0x080006d0:    c078        x.      STM      r0!,{r3-r6}
        0x080006d2:    3810        .8      SUBS     r0,r0,#0x10
        0x080006d4:    3a10        .:      SUBS     r2,r2,#0x10
        0x080006d6:    2a10        .*      CMP      r2,#0x10
        0x080006d8:    d2f6        ..      BCS      0x80006c8 ; __aeabi_memmove4 + 30
        0x080006da:    e003        ..      B        0x80006e4 ; __aeabi_memmove4 + 58
        0x080006dc:    1f09        ..      SUBS     r1,r1,#4
        0x080006de:    1f00        ..      SUBS     r0,r0,#4
        0x080006e0:    680b        .h      LDR      r3,[r1,#0]
        0x080006e2:    6003        .`      STR      r3,[r0,#0]
        0x080006e4:    1f12        ..      SUBS     r2,r2,#4
        0x080006e6:    d5f9        ..      BPL      0x80006dc ; __aeabi_memmove4 + 50
        0x080006e8:    bd70        p.      POP      {r4-r6,pc}
        0x080006ea:    f7fffdcb    ....    BL       __aeabi_memcpy4 ; 0x8000284
        0x080006ee:    bd70        p.      POP      {r4-r6,pc}
    __aeabi_memmove
    __rt_memmove
        0x080006f0:    b5f8        ..      PUSH     {r3-r7,lr}
        0x080006f2:    4606        .F      MOV      r6,r0
        0x080006f4:    4614        .F      MOV      r4,r2
        0x080006f6:    4308        .C      ORRS     r0,r0,r1
        0x080006f8:    0780        ..      LSLS     r0,r0,#30
        0x080006fa:    d007        ..      BEQ      0x800070c ; __aeabi_memmove + 28
        0x080006fc:    1a75        u.      SUBS     r5,r6,r1
        0x080006fe:    42a5        .B      CMP      r5,r4
        0x08000700:    d219        ..      BCS      0x8000736 ; __aeabi_memmove + 70
        0x08000702:    1908        ..      ADDS     r0,r1,r4
        0x08000704:    2d10        .-      CMP      r5,#0x10
        0x08000706:    d213        ..      BCS      0x8000730 ; __aeabi_memmove + 64
        0x08000708:    1931        1.      ADDS     r1,r6,r4
        0x0800070a:    e007        ..      B        0x800071c ; __aeabi_memmove + 44
        0x0800070c:    4630        0F      MOV      r0,r6
        0x0800070e:    f7ffffcc    ....    BL       __aeabi_memmove4 ; 0x80006aa
        0x08000712:    bdf8        ..      POP      {r3-r7,pc}
        0x08000714:    1e40        @.      SUBS     r0,r0,#1
        0x08000716:    1e49        I.      SUBS     r1,r1,#1
        0x08000718:    7802        .x      LDRB     r2,[r0,#0]
        0x0800071a:    700a        .p      STRB     r2,[r1,#0]
        0x0800071c:    1e64        d.      SUBS     r4,r4,#1
        0x0800071e:    d2f9        ..      BCS      0x8000714 ; __aeabi_memmove + 36
        0x08000720:    bdf8        ..      POP      {r3-r7,pc}
        0x08000722:    1b47        G.      SUBS     r7,r0,r5
        0x08000724:    462a        *F      MOV      r2,r5
        0x08000726:    4639        9F      MOV      r1,r7
        0x08000728:    f7ffff7e    ..~.    BL       __aeabi_memcpy ; 0x8000628
        0x0800072c:    1b64        d.      SUBS     r4,r4,r5
        0x0800072e:    4638        8F      MOV      r0,r7
        0x08000730:    42a5        .B      CMP      r5,r4
        0x08000732:    d3f6        ..      BCC      0x8000722 ; __aeabi_memmove + 50
        0x08000734:    1b01        ..      SUBS     r1,r0,r4
        0x08000736:    4622        "F      MOV      r2,r4
        0x08000738:    4630        0F      MOV      r0,r6
        0x0800073a:    f7ffff75    ..u.    BL       __aeabi_memcpy ; 0x8000628
        0x0800073e:    bdf8        ..      POP      {r3-r7,pc}
    .text
    __aeabi_memset
        0x08000740:    b2d2        ..      UXTB     r2,r2
        0x08000742:    b510        ..      PUSH     {r4,lr}
        0x08000744:    0213        ..      LSLS     r3,r2,#8
        0x08000746:    189a        ..      ADDS     r2,r3,r2
        0x08000748:    0413        ..      LSLS     r3,r2,#16
        0x0800074a:    189a        ..      ADDS     r2,r3,r2
        0x0800074c:    f000f80e    ....    BL       _memset ; 0x800076c
        0x08000750:    bd10        ..      POP      {r4,pc}
    .text
    _memset_w
        0x08000752:    e001        ..      B        0x8000758 ; _memset_w + 6
        0x08000754:    c004        ..      STM      r0!,{r2}
        0x08000756:    1f09        ..      SUBS     r1,r1,#4
        0x08000758:    2904        .)      CMP      r1,#4
        0x0800075a:    d2fb        ..      BCS      0x8000754 ; _memset_w + 2
        0x0800075c:    078b        ..      LSLS     r3,r1,#30
        0x0800075e:    d501        ..      BPL      0x8000764 ; _memset_w + 18
        0x08000760:    8002        ..      STRH     r2,[r0,#0]
        0x08000762:    1c80        ..      ADDS     r0,r0,#2
        0x08000764:    07c9        ..      LSLS     r1,r1,#31
        0x08000766:    d000        ..      BEQ      0x800076a ; _memset_w + 24
        0x08000768:    7002        .p      STRB     r2,[r0,#0]
        0x0800076a:    4770        pG      BX       lr
    _memset
        0x0800076c:    2900        .)      CMP      r1,#0
        0x0800076e:    d00b        ..      BEQ      0x8000788 ; _memset + 28
        0x08000770:    07c3        ..      LSLS     r3,r0,#31
        0x08000772:    d002        ..      BEQ      0x800077a ; _memset + 14
        0x08000774:    7002        .p      STRB     r2,[r0,#0]
        0x08000776:    1c40        @.      ADDS     r0,r0,#1
        0x08000778:    1e49        I.      SUBS     r1,r1,#1
        0x0800077a:    2902        .)      CMP      r1,#2
        0x0800077c:    d304        ..      BCC      0x8000788 ; _memset + 28
        0x0800077e:    0783        ..      LSLS     r3,r0,#30
        0x08000780:    d502        ..      BPL      0x8000788 ; _memset + 28
        0x08000782:    8002        ..      STRH     r2,[r0,#0]
        0x08000784:    1c80        ..      ADDS     r0,r0,#2
        0x08000786:    1e89        ..      SUBS     r1,r1,#2
        0x08000788:    e7e3        ..      B        _memset_w ; 0x8000752
    __aeabi_memclr
    __rt_memclr
        0x0800078a:    2200        ."      MOVS     r2,#0
        0x0800078c:    e7ee        ..      B        _memset ; 0x800076c
    __aeabi_memclr4
    __aeabi_memclr8
    __rt_memclr_w
        0x0800078e:    2200        ."      MOVS     r2,#0
        0x08000790:    e7df        ..      B        _memset_w ; 0x8000752
        0x08000792:    0000        ..      MOVS     r0,r0
    .text
    __aeabi_uidiv
    __aeabi_uidivmod
        0x08000794:    2200        ."      MOVS     r2,#0
        0x08000796:    0903        ..      LSRS     r3,r0,#4
        0x08000798:    428b        .B      CMP      r3,r1
        0x0800079a:    d32c        ,.      BCC      0x80007f6 ; __aeabi_idiv + 78
        0x0800079c:    0a03        ..      LSRS     r3,r0,#8
        0x0800079e:    428b        .B      CMP      r3,r1
        0x080007a0:    d311        ..      BCC      0x80007c6 ; __aeabi_idiv + 30
        0x080007a2:    2300        .#      MOVS     r3,#0
        0x080007a4:    469c        .F      MOV      r12,r3
        0x080007a6:    e04e        N.      B        0x8000846 ; __aeabi_idiv + 158
    __aeabi_idiv
    __aeabi_idivmod
        0x080007a8:    4603        .F      MOV      r3,r0
        0x080007aa:    430b        .C      ORRS     r3,r3,r1
        0x080007ac:    d43c        <.      BMI      0x8000828 ; __aeabi_idiv + 128
        0x080007ae:    2200        ."      MOVS     r2,#0
        0x080007b0:    0843        C.      LSRS     r3,r0,#1
        0x080007b2:    428b        .B      CMP      r3,r1
        0x080007b4:    d331        1.      BCC      0x800081a ; __aeabi_idiv + 114
        0x080007b6:    0903        ..      LSRS     r3,r0,#4
        0x080007b8:    428b        .B      CMP      r3,r1
        0x080007ba:    d31c        ..      BCC      0x80007f6 ; __aeabi_idiv + 78
        0x080007bc:    0a03        ..      LSRS     r3,r0,#8
        0x080007be:    428b        .B      CMP      r3,r1
        0x080007c0:    d301        ..      BCC      0x80007c6 ; __aeabi_idiv + 30
        0x080007c2:    4694        .F      MOV      r12,r2
        0x080007c4:    e03f        ?.      B        0x8000846 ; __aeabi_idiv + 158
        0x080007c6:    09c3        ..      LSRS     r3,r0,#7
        0x080007c8:    428b        .B      CMP      r3,r1
        0x080007ca:    d301        ..      BCC      0x80007d0 ; __aeabi_idiv + 40
        0x080007cc:    01cb        ..      LSLS     r3,r1,#7
        0x080007ce:    1ac0        ..      SUBS     r0,r0,r3
        0x080007d0:    4152        RA      ADCS     r2,r2,r2
        0x080007d2:    0983        ..      LSRS     r3,r0,#6
        0x080007d4:    428b        .B      CMP      r3,r1
        0x080007d6:    d301        ..      BCC      0x80007dc ; __aeabi_idiv + 52
        0x080007d8:    018b        ..      LSLS     r3,r1,#6
        0x080007da:    1ac0        ..      SUBS     r0,r0,r3
        0x080007dc:    4152        RA      ADCS     r2,r2,r2
        0x080007de:    0943        C.      LSRS     r3,r0,#5
        0x080007e0:    428b        .B      CMP      r3,r1
        0x080007e2:    d301        ..      BCC      0x80007e8 ; __aeabi_idiv + 64
        0x080007e4:    014b        K.      LSLS     r3,r1,#5
        0x080007e6:    1ac0        ..      SUBS     r0,r0,r3
        0x080007e8:    4152        RA      ADCS     r2,r2,r2
        0x080007ea:    0903        ..      LSRS     r3,r0,#4
        0x080007ec:    428b        .B      CMP      r3,r1
        0x080007ee:    d301        ..      BCC      0x80007f4 ; __aeabi_idiv + 76
        0x080007f0:    010b        ..      LSLS     r3,r1,#4
        0x080007f2:    1ac0        ..      SUBS     r0,r0,r3
        0x080007f4:    4152        RA      ADCS     r2,r2,r2
        0x080007f6:    08c3        ..      LSRS     r3,r0,#3
        0x080007f8:    428b        .B      CMP      r3,r1
        0x080007fa:    d301        ..      BCC      0x8000800 ; __aeabi_idiv + 88
        0x080007fc:    00cb        ..      LSLS     r3,r1,#3
        0x080007fe:    1ac0        ..      SUBS     r0,r0,r3
        0x08000800:    4152        RA      ADCS     r2,r2,r2
        0x08000802:    0883        ..      LSRS     r3,r0,#2
        0x08000804:    428b        .B      CMP      r3,r1
        0x08000806:    d301        ..      BCC      0x800080c ; __aeabi_idiv + 100
        0x08000808:    008b        ..      LSLS     r3,r1,#2
        0x0800080a:    1ac0        ..      SUBS     r0,r0,r3
        0x0800080c:    4152        RA      ADCS     r2,r2,r2
        0x0800080e:    0843        C.      LSRS     r3,r0,#1
        0x08000810:    428b        .B      CMP      r3,r1
        0x08000812:    d301        ..      BCC      0x8000818 ; __aeabi_idiv + 112
        0x08000814:    004b        K.      LSLS     r3,r1,#1
        0x08000816:    1ac0        ..      SUBS     r0,r0,r3
        0x08000818:    4152        RA      ADCS     r2,r2,r2
        0x0800081a:    1a41        A.      SUBS     r1,r0,r1
        0x0800081c:    d200        ..      BCS      0x8000820 ; __aeabi_idiv + 120
        0x0800081e:    4601        .F      MOV      r1,r0
        0x08000820:    4152        RA      ADCS     r2,r2,r2
        0x08000822:    4610        .F      MOV      r0,r2
        0x08000824:    4770        pG      BX       lr
        0x08000826:    e05d        ].      B        0x80008e4 ; __aeabi_idiv + 316
        0x08000828:    0fca        ..      LSRS     r2,r1,#31
        0x0800082a:    d000        ..      BEQ      0x800082e ; __aeabi_idiv + 134
        0x0800082c:    4249        IB      RSBS     r1,r1,#0
        0x0800082e:    1003        ..      ASRS     r3,r0,#32
        0x08000830:    d300        ..      BCC      0x8000834 ; __aeabi_idiv + 140
        0x08000832:    4240        @B      RSBS     r0,r0,#0
        0x08000834:    4053        S@      EORS     r3,r3,r2
        0x08000836:    469c        .F      MOV      r12,r3
        0x08000838:    2200        ."      MOVS     r2,#0
        0x0800083a:    0903        ..      LSRS     r3,r0,#4
        0x0800083c:    428b        .B      CMP      r3,r1
        0x0800083e:    d32d        -.      BCC      0x800089c ; __aeabi_idiv + 244
        0x08000840:    0a03        ..      LSRS     r3,r0,#8
        0x08000842:    428b        .B      CMP      r3,r1
        0x08000844:    d312        ..      BCC      0x800086c ; __aeabi_idiv + 196
        0x08000846:    0189        ..      LSLS     r1,r1,#6
        0x08000848:    22fc        ."      MOVS     r2,#0xfc
        0x0800084a:    ba12        ..      REV      r2,r2
        0x0800084c:    0a03        ..      LSRS     r3,r0,#8
        0x0800084e:    428b        .B      CMP      r3,r1
        0x08000850:    d30c        ..      BCC      0x800086c ; __aeabi_idiv + 196
        0x08000852:    0189        ..      LSLS     r1,r1,#6
        0x08000854:    1192        ..      ASRS     r2,r2,#6
        0x08000856:    428b        .B      CMP      r3,r1
        0x08000858:    d308        ..      BCC      0x800086c ; __aeabi_idiv + 196
        0x0800085a:    0189        ..      LSLS     r1,r1,#6
        0x0800085c:    1192        ..      ASRS     r2,r2,#6
        0x0800085e:    428b        .B      CMP      r3,r1
        0x08000860:    d304        ..      BCC      0x800086c ; __aeabi_idiv + 196
        0x08000862:    0189        ..      LSLS     r1,r1,#6
        0x08000864:    d03a        :.      BEQ      0x80008dc ; __aeabi_idiv + 308
        0x08000866:    1192        ..      ASRS     r2,r2,#6
        0x08000868:    e000        ..      B        0x800086c ; __aeabi_idiv + 196
        0x0800086a:    0989        ..      LSRS     r1,r1,#6
        0x0800086c:    09c3        ..      LSRS     r3,r0,#7
        0x0800086e:    428b        .B      CMP      r3,r1
        0x08000870:    d301        ..      BCC      0x8000876 ; __aeabi_idiv + 206
        0x08000872:    01cb        ..      LSLS     r3,r1,#7
        0x08000874:    1ac0        ..      SUBS     r0,r0,r3
        0x08000876:    4152        RA      ADCS     r2,r2,r2
        0x08000878:    0983        ..      LSRS     r3,r0,#6
        0x0800087a:    428b        .B      CMP      r3,r1
        0x0800087c:    d301        ..      BCC      0x8000882 ; __aeabi_idiv + 218
        0x0800087e:    018b        ..      LSLS     r3,r1,#6
        0x08000880:    1ac0        ..      SUBS     r0,r0,r3
        0x08000882:    4152        RA      ADCS     r2,r2,r2
        0x08000884:    0943        C.      LSRS     r3,r0,#5
        0x08000886:    428b        .B      CMP      r3,r1
        0x08000888:    d301        ..      BCC      0x800088e ; __aeabi_idiv + 230
        0x0800088a:    014b        K.      LSLS     r3,r1,#5
        0x0800088c:    1ac0        ..      SUBS     r0,r0,r3
        0x0800088e:    4152        RA      ADCS     r2,r2,r2
        0x08000890:    0903        ..      LSRS     r3,r0,#4
        0x08000892:    428b        .B      CMP      r3,r1
        0x08000894:    d301        ..      BCC      0x800089a ; __aeabi_idiv + 242
        0x08000896:    010b        ..      LSLS     r3,r1,#4
        0x08000898:    1ac0        ..      SUBS     r0,r0,r3
        0x0800089a:    4152        RA      ADCS     r2,r2,r2
        0x0800089c:    08c3        ..      LSRS     r3,r0,#3
        0x0800089e:    428b        .B      CMP      r3,r1
        0x080008a0:    d301        ..      BCC      0x80008a6 ; __aeabi_idiv + 254
        0x080008a2:    00cb        ..      LSLS     r3,r1,#3
        0x080008a4:    1ac0        ..      SUBS     r0,r0,r3
        0x080008a6:    4152        RA      ADCS     r2,r2,r2
        0x080008a8:    0883        ..      LSRS     r3,r0,#2
        0x080008aa:    428b        .B      CMP      r3,r1
        0x080008ac:    d301        ..      BCC      0x80008b2 ; __aeabi_idiv + 266
        0x080008ae:    008b        ..      LSLS     r3,r1,#2
        0x080008b0:    1ac0        ..      SUBS     r0,r0,r3
        0x080008b2:    4152        RA      ADCS     r2,r2,r2
        0x080008b4:    d2d9        ..      BCS      0x800086a ; __aeabi_idiv + 194
        0x080008b6:    0843        C.      LSRS     r3,r0,#1
        0x080008b8:    428b        .B      CMP      r3,r1
        0x080008ba:    d301        ..      BCC      0x80008c0 ; __aeabi_idiv + 280
        0x080008bc:    004b        K.      LSLS     r3,r1,#1
        0x080008be:    1ac0        ..      SUBS     r0,r0,r3
        0x080008c0:    4152        RA      ADCS     r2,r2,r2
        0x080008c2:    1a41        A.      SUBS     r1,r0,r1
        0x080008c4:    d200        ..      BCS      0x80008c8 ; __aeabi_idiv + 288
        0x080008c6:    4601        .F      MOV      r1,r0
        0x080008c8:    4152        RA      ADCS     r2,r2,r2
        0x080008ca:    4610        .F      MOV      r0,r2
        0x080008cc:    4663        cF      MOV      r3,r12
        0x080008ce:    105b        [.      ASRS     r3,r3,#1
        0x080008d0:    d301        ..      BCC      0x80008d6 ; __aeabi_idiv + 302
        0x080008d2:    4240        @B      RSBS     r0,r0,#0
        0x080008d4:    2b00        .+      CMP      r3,#0
        0x080008d6:    d500        ..      BPL      0x80008da ; __aeabi_idiv + 306
        0x080008d8:    4249        IB      RSBS     r1,r1,#0
        0x080008da:    4770        pG      BX       lr
        0x080008dc:    4663        cF      MOV      r3,r12
        0x080008de:    105b        [.      ASRS     r3,r3,#1
        0x080008e0:    d300        ..      BCC      0x80008e4 ; __aeabi_idiv + 316
        0x080008e2:    4240        @B      RSBS     r0,r0,#0
        0x080008e4:    b501        ..      PUSH     {r0,lr}
        0x080008e6:    4905        .I      LDR      r1,[pc,#20] ; [0x80008fc] = 0x7fffffff
        0x080008e8:    2800        .(      CMP      r0,#0
        0x080008ea:    dc02        ..      BGT      0x80008f2 ; __aeabi_idiv + 330
        0x080008ec:    1c49        I.      ADDS     r1,r1,#1
        0x080008ee:    4008        .@      ANDS     r0,r0,r1
        0x080008f0:    e000        ..      B        0x80008f4 ; __aeabi_idiv + 332
        0x080008f2:    4608        .F      MOV      r0,r1
        0x080008f4:    46c0        .F      MOV      r8,r8
        0x080008f6:    46c0        .F      MOV      r8,r8
        0x080008f8:    bd02        ..      POP      {r1,pc}
        0x080008fa:    bf00        ..      NOP      
    $d
        0x080008fc:    7fffffff    ....    DCD    2147483647
    $t
    .text
    __use_two_region_memory
        0x08000900:    4770        pG      BX       lr
    __rt_heap_escrow$2region
        0x08000902:    4770        pG      BX       lr
    __rt_heap_expand$2region
        0x08000904:    4770        pG      BX       lr
        0x08000906:    0000        ..      MOVS     r0,r0
    .text
    _dadd1
        0x08000908:    b5f0        ..      PUSH     {r4-r7,lr}
        0x0800090a:    460c        .F      MOV      r4,r1
        0x0800090c:    1a87        ..      SUBS     r7,r0,r2
        0x0800090e:    419c        .A      SBCS     r4,r4,r3
        0x08000910:    460d        .F      MOV      r5,r1
        0x08000912:    1a86        ..      SUBS     r6,r0,r2
        0x08000914:    419d        .A      SBCS     r5,r5,r3
        0x08000916:    d203        ..      BCS      0x8000920 ; _dadd1 + 24
        0x08000918:    1bc0        ..      SUBS     r0,r0,r7
        0x0800091a:    41a1        .A      SBCS     r1,r1,r4
        0x0800091c:    19d2        ..      ADDS     r2,r2,r7
        0x0800091e:    4163        cA      ADCS     r3,r3,r4
        0x08000920:    0d0d        ..      LSRS     r5,r1,#20
        0x08000922:    0d1f        ..      LSRS     r7,r3,#20
        0x08000924:    4ec9        .N      LDR      r6,[pc,#804] ; [0x8000c4c] = 0x7ff
        0x08000926:    1bec        ..      SUBS     r4,r5,r7
        0x08000928:    43ae        .C      BICS     r6,r6,r5
        0x0800092a:    d05c        \.      BEQ      0x80009e6 ; _dadd1 + 222
        0x0800092c:    057f        ..      LSLS     r7,r7,#21
        0x0800092e:    0d7f        ..      LSRS     r7,r7,#21
        0x08000930:    2600        .&      MOVS     r6,#0
        0x08000932:    2f00        ./      CMP      r7,#0
        0x08000934:    d051        Q.      BEQ      0x80009da ; _dadd1 + 210
        0x08000936:    052d        -.      LSLS     r5,r5,#20
        0x08000938:    46ac        .F      MOV      r12,r5
        0x0800093a:    43a9        .C      BICS     r1,r1,r5
        0x0800093c:    02dd        ..      LSLS     r5,r3,#11
        0x0800093e:    2301        .#      MOVS     r3,#1
        0x08000940:    0aed        ..      LSRS     r5,r5,#11
        0x08000942:    051b        ..      LSLS     r3,r3,#20
        0x08000944:    431d        .C      ORRS     r5,r5,r3
        0x08000946:    2320         #      MOVS     r3,#0x20
        0x08000948:    1b1b        ..      SUBS     r3,r3,r4
        0x0800094a:    d424        $.      BMI      0x8000996 ; _dadd1 + 142
        0x0800094c:    4617        .F      MOV      r7,r2
        0x0800094e:    40e7        .@      LSRS     r7,r7,r4
        0x08000950:    1838        8.      ADDS     r0,r7,r0
        0x08000952:    4171        qA      ADCS     r1,r1,r6
        0x08000954:    462f        /F      MOV      r7,r5
        0x08000956:    40e7        .@      LSRS     r7,r7,r4
        0x08000958:    19cc        ..      ADDS     r4,r1,r7
        0x0800095a:    409d        .@      LSLS     r5,r5,r3
        0x0800095c:    1828        (.      ADDS     r0,r5,r0
        0x0800095e:    4631        1F      MOV      r1,r6
        0x08000960:    4161        aA      ADCS     r1,r1,r4
        0x08000962:    0d0c        ..      LSRS     r4,r1,#20
        0x08000964:    d127        '.      BNE      0x80009b6 ; _dadd1 + 174
        0x08000966:    4461        aD      ADD      r1,r1,r12
        0x08000968:    409a        .@      LSLS     r2,r2,r3
        0x0800096a:    d513        ..      BPL      0x8000994 ; _dadd1 + 140
        0x0800096c:    2300        .#      MOVS     r3,#0
        0x0800096e:    1c40        @.      ADDS     r0,r0,#1
        0x08000970:    4159        YA      ADCS     r1,r1,r3
        0x08000972:    0052        R.      LSLS     r2,r2,#1
        0x08000974:    d10e        ..      BNE      0x8000994 ; _dadd1 + 140
        0x08000976:    0840        @.      LSRS     r0,r0,#1
        0x08000978:    0040        @.      LSLS     r0,r0,#1
        0x0800097a:    2201        ."      MOVS     r2,#1
        0x0800097c:    004b        K.      LSLS     r3,r1,#1
        0x0800097e:    0552        R.      LSLS     r2,r2,#21
        0x08000980:    42d3        .B      CMN      r3,r2
        0x08000982:    d307        ..      BCC      0x8000994 ; _dadd1 + 140
        0x08000984:    2005        .       MOVS     r0,#5
        0x08000986:    0740        @.      LSLS     r0,r0,#29
        0x08000988:    42c1        .B      CMN      r1,r0
        0x0800098a:    d501        ..      BPL      0x8000990 ; _dadd1 + 136
        0x0800098c:    49b0        .I      LDR      r1,[pc,#704] ; [0x8000c50] = 0xfff00000
        0x0800098e:    e000        ..      B        0x8000992 ; _dadd1 + 138
        0x08000990:    49b0        .I      LDR      r1,[pc,#704] ; [0x8000c54] = 0x7ff00000
        0x08000992:    4630        0F      MOV      r0,r6
        0x08000994:    bdf0        ..      POP      {r4-r7,pc}
        0x08000996:    006b        k.      LSLS     r3,r5,#1
        0x08000998:    2a00        .*      CMP      r2,#0
        0x0800099a:    d000        ..      BEQ      0x800099e ; _dadd1 + 150
        0x0800099c:    2201        ."      MOVS     r2,#1
        0x0800099e:    189a        ..      ADDS     r2,r3,r2
        0x080009a0:    231f        .#      MOVS     r3,#0x1f
        0x080009a2:    3c20         <      SUBS     r4,r4,#0x20
        0x080009a4:    1b1b        ..      SUBS     r3,r3,r4
        0x080009a6:    d501        ..      BPL      0x80009ac ; _dadd1 + 164
        0x080009a8:    2300        .#      MOVS     r3,#0
        0x080009aa:    e002        ..      B        0x80009b2 ; _dadd1 + 170
        0x080009ac:    40e5        .@      LSRS     r5,r5,r4
        0x080009ae:    1828        (.      ADDS     r0,r5,r0
        0x080009b0:    4171        qA      ADCS     r1,r1,r6
        0x080009b2:    0d0c        ..      LSRS     r4,r1,#20
        0x080009b4:    d0d7        ..      BEQ      0x8000966 ; _dadd1 + 94
        0x080009b6:    2401        .$      MOVS     r4,#1
        0x080009b8:    0524        $.      LSLS     r4,r4,#20
        0x080009ba:    1909        ..      ADDS     r1,r1,r4
        0x080009bc:    07c4        ..      LSLS     r4,r0,#31
        0x080009be:    07cd        ..      LSLS     r5,r1,#31
        0x080009c0:    0840        @.      LSRS     r0,r0,#1
        0x080009c2:    0849        I.      LSRS     r1,r1,#1
        0x080009c4:    0fe4        ..      LSRS     r4,r4,#31
        0x080009c6:    4328        (C      ORRS     r0,r0,r5
        0x080009c8:    4461        aD      ADD      r1,r1,r12
        0x080009ca:    2c00        .,      CMP      r4,#0
        0x080009cc:    d0d5        ..      BEQ      0x800097a ; _dadd1 + 114
        0x080009ce:    2400        .$      MOVS     r4,#0
        0x080009d0:    1c40        @.      ADDS     r0,r0,#1
        0x080009d2:    4161        aA      ADCS     r1,r1,r4
        0x080009d4:    409a        .@      LSLS     r2,r2,r3
        0x080009d6:    d1d0        ..      BNE      0x800097a ; _dadd1 + 114
        0x080009d8:    e7cd        ..      B        0x8000976 ; _dadd1 + 110
        0x080009da:    056a        j.      LSLS     r2,r5,#21
        0x080009dc:    0d52        R.      LSRS     r2,r2,#21
        0x080009de:    d1d9        ..      BNE      0x8000994 ; _dadd1 + 140
        0x080009e0:    0fc9        ..      LSRS     r1,r1,#31
        0x080009e2:    07c9        ..      LSLS     r1,r1,#31
        0x080009e4:    e7d5        ..      B        0x8000992 ; _dadd1 + 138
        0x080009e6:    4d9c        .M      LDR      r5,[pc,#624] ; [0x8000c58] = 0xffe00000
        0x080009e8:    004e        N.      LSLS     r6,r1,#1
        0x080009ea:    2800        .(      CMP      r0,#0
        0x080009ec:    d001        ..      BEQ      0x80009f2 ; _dadd1 + 234
        0x080009ee:    2401        .$      MOVS     r4,#1
        0x080009f0:    e000        ..      B        0x80009f4 ; _dadd1 + 236
        0x080009f2:    2400        .$      MOVS     r4,#0
        0x080009f4:    1934        4.      ADDS     r4,r6,r4
        0x080009f6:    005f        _.      LSLS     r7,r3,#1
        0x080009f8:    2a00        .*      CMP      r2,#0
        0x080009fa:    d001        ..      BEQ      0x8000a00 ; _dadd1 + 248
        0x080009fc:    2601        .&      MOVS     r6,#1
        0x080009fe:    e000        ..      B        0x8000a02 ; _dadd1 + 250
        0x08000a00:    2600        .&      MOVS     r6,#0
        0x08000a02:    19be        ..      ADDS     r6,r7,r6
        0x08000a04:    4f95        .O      LDR      r7,[pc,#596] ; [0x8000c5c] = 0x7ff80000
        0x08000a06:    42ac        .B      CMP      r4,r5
        0x08000a08:    d80c        ..      BHI      0x8000a24 ; _dadd1 + 284
        0x08000a0a:    42ae        .B      CMP      r6,r5
        0x08000a0c:    d80a        ..      BHI      0x8000a24 ; _dadd1 + 284
        0x08000a0e:    42b4        .B      CMP      r4,r6
        0x08000a10:    d006        ..      BEQ      0x8000a20 ; _dadd1 + 280
        0x08000a12:    2501        .%      MOVS     r5,#1
        0x08000a14:    056d        m.      LSLS     r5,r5,#21
        0x08000a16:    42ec        .B      CMN      r4,r5
        0x08000a18:    d0bc        ..      BEQ      0x8000994 ; _dadd1 + 140
        0x08000a1a:    4610        .F      MOV      r0,r2
        0x08000a1c:    4619        .F      MOV      r1,r3
        0x08000a1e:    bdf0        ..      POP      {r4-r7,pc}
        0x08000a20:    4299        .B      CMP      r1,r3
        0x08000a22:    d0fc        ..      BEQ      0x8000a1e ; _dadd1 + 278
        0x08000a24:    2000        .       MOVS     r0,#0
        0x08000a26:    4639        9F      MOV      r1,r7
        0x08000a28:    bdf0        ..      POP      {r4-r7,pc}
    _dsub1
        0x08000a2a:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08000a2c:    b41f        ..      PUSH     {r0-r4}
        0x08000a2e:    460c        .F      MOV      r4,r1
        0x08000a30:    460f        .F      MOV      r7,r1
        0x08000a32:    1a81        ..      SUBS     r1,r0,r2
        0x08000a34:    419f        .A      SBCS     r7,r7,r3
        0x08000a36:    4625        %F      MOV      r5,r4
        0x08000a38:    1a86        ..      SUBS     r6,r0,r2
        0x08000a3a:    419d        .A      SBCS     r5,r5,r3
        0x08000a3c:    d206        ..      BCS      0x8000a4c ; _dsub1 + 34
        0x08000a3e:    2501        .%      MOVS     r5,#1
        0x08000a40:    07ed        ..      LSLS     r5,r5,#31
        0x08000a42:    406f        o@      EORS     r7,r7,r5
        0x08000a44:    1a40        @.      SUBS     r0,r0,r1
        0x08000a46:    41bc        .A      SBCS     r4,r4,r7
        0x08000a48:    1852        R.      ADDS     r2,r2,r1
        0x08000a4a:    417b        {A      ADCS     r3,r3,r7
        0x08000a4c:    0d21        !.      LSRS     r1,r4,#20
        0x08000a4e:    0d1e        ..      LSRS     r6,r3,#20
        0x08000a50:    1b8d        ..      SUBS     r5,r1,r6
        0x08000a52:    46ac        .F      MOV      r12,r5
        0x08000a54:    4d7d        }M      LDR      r5,[pc,#500] ; [0x8000c4c] = 0x7ff
        0x08000a56:    438d        .C      BICS     r5,r5,r1
        0x08000a58:    d07e        ~.      BEQ      0x8000b58 ; _dsub1 + 302
        0x08000a5a:    0575        u.      LSLS     r5,r6,#21
        0x08000a5c:    0d6d        m.      LSRS     r5,r5,#21
        0x08000a5e:    d07c        |.      BEQ      0x8000b5a ; _dsub1 + 304
        0x08000a60:    050d        ..      LSLS     r5,r1,#20
        0x08000a62:    46ae        .F      MOV      lr,r5
        0x08000a64:    43ac        .C      BICS     r4,r4,r5
        0x08000a66:    031b        ..      LSLS     r3,r3,#12
        0x08000a68:    0b1b        ..      LSRS     r3,r3,#12
        0x08000a6a:    4d79        yM      LDR      r5,[pc,#484] ; [0x8000c50] = 0xfff00000
        0x08000a6c:    4252        RB      RSBS     r2,r2,#0
        0x08000a6e:    419d        .A      SBCS     r5,r5,r3
        0x08000a70:    2320         #      MOVS     r3,#0x20
        0x08000a72:    4666        fF      MOV      r6,r12
        0x08000a74:    1b9b        ..      SUBS     r3,r3,r6
        0x08000a76:    d314        ..      BCC      0x8000aa2 ; _dsub1 + 120
        0x08000a78:    4617        .F      MOV      r7,r2
        0x08000a7a:    40f7        .@      LSRS     r7,r7,r6
        0x08000a7c:    1838        8.      ADDS     r0,r7,r0
        0x08000a7e:    2600        .&      MOVS     r6,#0
        0x08000a80:    9000        ..      STR      r0,[sp,#0]
        0x08000a82:    4174        tA      ADCS     r4,r4,r6
        0x08000a84:    4660        `F      MOV      r0,r12
        0x08000a86:    462f        /F      MOV      r7,r5
        0x08000a88:    4107        .A      ASRS     r7,r7,r0
        0x08000a8a:    19e4        ..      ADDS     r4,r4,r7
        0x08000a8c:    9800        ..      LDR      r0,[sp,#0]
        0x08000a8e:    409d        .@      LSLS     r5,r5,r3
        0x08000a90:    1828        (.      ADDS     r0,r5,r0
        0x08000a92:    4166        fA      ADCS     r6,r6,r4
        0x08000a94:    d416        ..      BMI      0x8000ac4 ; _dsub1 + 154
        0x08000a96:    4671        qF      MOV      r1,lr
        0x08000a98:    1871        q.      ADDS     r1,r6,r1
        0x08000a9a:    409a        .@      LSLS     r2,r2,r3
        0x08000a9c:    d525        %.      BPL      0x8000aea ; _dsub1 + 192
        0x08000a9e:    2301        .#      MOVS     r3,#1
        0x08000aa0:    e020         .      B        0x8000ae4 ; _dsub1 + 186
        0x08000aa2:    1893        ..      ADDS     r3,r2,r2
        0x08000aa4:    462a        *F      MOV      r2,r5
        0x08000aa6:    416a        jA      ADCS     r2,r2,r5
        0x08000aa8:    0052        R.      LSLS     r2,r2,#1
        0x08000aaa:    2b00        .+      CMP      r3,#0
        0x08000aac:    d000        ..      BEQ      0x8000ab0 ; _dsub1 + 134
        0x08000aae:    1c52        R.      ADDS     r2,r2,#1
        0x08000ab0:    231e        .#      MOVS     r3,#0x1e
        0x08000ab2:    3e20         >      SUBS     r6,r6,#0x20
        0x08000ab4:    1b9b        ..      SUBS     r3,r3,r6
        0x08000ab6:    2b00        .+      CMP      r3,#0
        0x08000ab8:    dd61        a.      BLE      0x8000b7e ; _dsub1 + 340
        0x08000aba:    4135        5A      ASRS     r5,r5,r6
        0x08000abc:    17ee        ..      ASRS     r6,r5,#31
        0x08000abe:    1828        (.      ADDS     r0,r5,r0
        0x08000ac0:    4166        fA      ADCS     r6,r6,r4
        0x08000ac2:    d5e8        ..      BPL      0x8000a96 ; _dsub1 + 108
        0x08000ac4:    1800        ..      ADDS     r0,r0,r0
        0x08000ac6:    4176        vA      ADCS     r6,r6,r6
        0x08000ac8:    1c5b        [.      ADDS     r3,r3,#1
        0x08000aca:    409a        .@      LSLS     r2,r2,r3
        0x08000acc:    d300        ..      BCC      0x8000ad0 ; _dsub1 + 166
        0x08000ace:    1c40        @.      ADDS     r0,r0,#1
        0x08000ad0:    054b        K.      LSLS     r3,r1,#21
        0x08000ad2:    18f3        ..      ADDS     r3,r6,r3
        0x08000ad4:    2415        .$      MOVS     r4,#0x15
        0x08000ad6:    40e3        .@      LSRS     r3,r3,r4
        0x08000ad8:    d310        ..      BCC      0x8000afc ; _dsub1 + 210
        0x08000ada:    2b00        .+      CMP      r3,#0
        0x08000adc:    d052        R.      BEQ      0x8000b84 ; _dsub1 + 346
        0x08000ade:    4671        qF      MOV      r1,lr
        0x08000ae0:    1871        q.      ADDS     r1,r6,r1
        0x08000ae2:    0fd3        ..      LSRS     r3,r2,#31
        0x08000ae4:    18c0        ..      ADDS     r0,r0,r3
        0x08000ae6:    d302        ..      BCC      0x8000aee ; _dsub1 + 196
        0x08000ae8:    1c49        I.      ADDS     r1,r1,#1
        0x08000aea:    b005        ..      ADD      sp,sp,#0x14
        0x08000aec:    bdf0        ..      POP      {r4-r7,pc}
        0x08000aee:    2301        .#      MOVS     r3,#1
        0x08000af0:    07db        ..      LSLS     r3,r3,#31
        0x08000af2:    429a        .B      CMP      r2,r3
        0x08000af4:    d1f9        ..      BNE      0x8000aea ; _dsub1 + 192
        0x08000af6:    0840        @.      LSRS     r0,r0,#1
        0x08000af8:    0040        @.      LSLS     r0,r0,#1
        0x08000afa:    e7f6        ..      B        0x8000aea ; _dsub1 + 192
        0x08000afc:    2201        ."      MOVS     r2,#1
        0x08000afe:    0552        R.      LSLS     r2,r2,#21
        0x08000b00:    18b2        ..      ADDS     r2,r6,r2
        0x08000b02:    d101        ..      BNE      0x8000b08 ; _dsub1 + 222
        0x08000b04:    2800        .(      CMP      r0,#0
        0x08000b06:    d053        S.      BEQ      0x8000bb0 ; _dsub1 + 390
        0x08000b08:    2301        .#      MOVS     r3,#1
        0x08000b0a:    0acc        ..      LSRS     r4,r1,#11
        0x08000b0c:    02db        ..      LSLS     r3,r3,#11
        0x08000b0e:    4399        .C      BICS     r1,r1,r3
        0x08000b10:    1e89        ..      SUBS     r1,r1,#2
        0x08000b12:    2a00        .*      CMP      r2,#0
        0x08000b14:    d108        ..      BNE      0x8000b28 ; _dsub1 + 254
        0x08000b16:    0c02        ..      LSRS     r2,r0,#16
        0x08000b18:    d003        ..      BEQ      0x8000b22 ; _dsub1 + 248
        0x08000b1a:    0c02        ..      LSRS     r2,r0,#16
        0x08000b1c:    0400        ..      LSLS     r0,r0,#16
        0x08000b1e:    3910        .9      SUBS     r1,r1,#0x10
        0x08000b20:    e002        ..      B        0x8000b28 ; _dsub1 + 254
        0x08000b22:    4602        .F      MOV      r2,r0
        0x08000b24:    2000        .       MOVS     r0,#0
        0x08000b26:    3920         9      SUBS     r1,r1,#0x20
        0x08000b28:    2300        .#      MOVS     r3,#0
        0x08000b2a:    0b55        U.      LSRS     r5,r2,#13
        0x08000b2c:    d105        ..      BNE      0x8000b3a ; _dsub1 + 272
        0x08000b2e:    0212        ..      LSLS     r2,r2,#8
        0x08000b30:    2308        .#      MOVS     r3,#8
        0x08000b32:    0b55        U.      LSRS     r5,r2,#13
        0x08000b34:    d101        ..      BNE      0x8000b3a ; _dsub1 + 272
        0x08000b36:    0152        R.      LSLS     r2,r2,#5
        0x08000b38:    230d        .#      MOVS     r3,#0xd
        0x08000b3a:    0c55        U.      LSRS     r5,r2,#17
        0x08000b3c:    d101        ..      BNE      0x8000b42 ; _dsub1 + 280
        0x08000b3e:    0112        ..      LSLS     r2,r2,#4
        0x08000b40:    1d1b        ..      ADDS     r3,r3,#4
        0x08000b42:    0cd5        ..      LSRS     r5,r2,#19
        0x08000b44:    d101        ..      BNE      0x8000b4a ; _dsub1 + 288
        0x08000b46:    0092        ..      LSLS     r2,r2,#2
        0x08000b48:    1c9b        ..      ADDS     r3,r3,#2
        0x08000b4a:    0d15        ..      LSRS     r5,r2,#20
        0x08000b4c:    d101        ..      BNE      0x8000b52 ; _dsub1 + 296
        0x08000b4e:    0052        R.      LSLS     r2,r2,#1
        0x08000b50:    1c5b        [.      ADDS     r3,r3,#1
        0x08000b52:    2520         %      MOVS     r5,#0x20
        0x08000b54:    1aee        ..      SUBS     r6,r5,r3
        0x08000b56:    e001        ..      B        0x8000b5c ; _dsub1 + 306
        0x08000b58:    e02c        ,.      B        0x8000bb4 ; _dsub1 + 394
        0x08000b5a:    e022        ".      B        0x8000ba2 ; _dsub1 + 376
        0x08000b5c:    4605        .F      MOV      r5,r0
        0x08000b5e:    40f5        .@      LSRS     r5,r5,r6
        0x08000b60:    4315        .C      ORRS     r5,r5,r2
        0x08000b62:    4098        .@      LSLS     r0,r0,r3
        0x08000b64:    1aca        ..      SUBS     r2,r1,r3
        0x08000b66:    07e1        ..      LSLS     r1,r4,#31
        0x08000b68:    1869        i.      ADDS     r1,r5,r1
        0x08000b6a:    0513        ..      LSLS     r3,r2,#20
        0x08000b6c:    18c9        ..      ADDS     r1,r1,r3
        0x08000b6e:    2a00        .*      CMP      r2,#0
        0x08000b70:    dabb        ..      BGE      0x8000aea ; _dsub1 + 192
        0x08000b72:    2003        .       MOVS     r0,#3
        0x08000b74:    0740        @.      LSLS     r0,r0,#29
        0x08000b76:    1808        ..      ADDS     r0,r1,r0
        0x08000b78:    0fc1        ..      LSRS     r1,r0,#31
        0x08000b7a:    07c9        ..      LSLS     r1,r1,#31
        0x08000b7c:    e00f        ..      B        0x8000b9e ; _dsub1 + 372
        0x08000b7e:    4671        qF      MOV      r1,lr
        0x08000b80:    1861        a.      ADDS     r1,r4,r1
        0x08000b82:    e7b2        ..      B        0x8000aea ; _dsub1 + 192
        0x08000b84:    07f1        ..      LSLS     r1,r6,#31
        0x08000b86:    0840        @.      LSRS     r0,r0,#1
        0x08000b88:    4308        .C      ORRS     r0,r0,r1
        0x08000b8a:    1071        q.      ASRS     r1,r6,#1
        0x08000b8c:    4471        qD      ADD      r1,r1,lr
        0x08000b8e:    004a        J.      LSLS     r2,r1,#1
        0x08000b90:    d00c        ..      BEQ      0x8000bac ; _dsub1 + 386
        0x08000b92:    2301        .#      MOVS     r3,#1
        0x08000b94:    055b        [.      LSLS     r3,r3,#21
        0x08000b96:    429a        .B      CMP      r2,r3
        0x08000b98:    d2a7        ..      BCS      0x8000aea ; _dsub1 + 192
        0x08000b9a:    0fc9        ..      LSRS     r1,r1,#31
        0x08000b9c:    07c9        ..      LSLS     r1,r1,#31
        0x08000b9e:    2000        .       MOVS     r0,#0
        0x08000ba0:    e7a3        ..      B        0x8000aea ; _dsub1 + 192
        0x08000ba2:    0549        I.      LSLS     r1,r1,#21
        0x08000ba4:    0d49        I.      LSRS     r1,r1,#21
        0x08000ba6:    d126        &.      BNE      0x8000bf6 ; _dsub1 + 460
        0x08000ba8:    2000        .       MOVS     r0,#0
        0x08000baa:    e001        ..      B        0x8000bb0 ; _dsub1 + 390
        0x08000bac:    2800        .(      CMP      r0,#0
        0x08000bae:    d1f4        ..      BNE      0x8000b9a ; _dsub1 + 368
        0x08000bb0:    2100        .!      MOVS     r1,#0
        0x08000bb2:    e79a        ..      B        0x8000aea ; _dsub1 + 192
        0x08000bb4:    4d28        (M      LDR      r5,[pc,#160] ; [0x8000c58] = 0xffe00000
        0x08000bb6:    0066        f.      LSLS     r6,r4,#1
        0x08000bb8:    2800        .(      CMP      r0,#0
        0x08000bba:    d001        ..      BEQ      0x8000bc0 ; _dsub1 + 406
        0x08000bbc:    2101        .!      MOVS     r1,#1
        0x08000bbe:    e000        ..      B        0x8000bc2 ; _dsub1 + 408
        0x08000bc0:    2100        .!      MOVS     r1,#0
        0x08000bc2:    1871        q.      ADDS     r1,r6,r1
        0x08000bc4:    005f        _.      LSLS     r7,r3,#1
        0x08000bc6:    2a00        .*      CMP      r2,#0
        0x08000bc8:    d001        ..      BEQ      0x8000bce ; _dsub1 + 420
        0x08000bca:    2601        .&      MOVS     r6,#1
        0x08000bcc:    e000        ..      B        0x8000bd0 ; _dsub1 + 422
        0x08000bce:    2600        .&      MOVS     r6,#0
        0x08000bd0:    19be        ..      ADDS     r6,r7,r6
        0x08000bd2:    4f22        "O      LDR      r7,[pc,#136] ; [0x8000c5c] = 0x7ff80000
        0x08000bd4:    42a9        .B      CMP      r1,r5
        0x08000bd6:    d810        ..      BHI      0x8000bfa ; _dsub1 + 464
        0x08000bd8:    42ae        .B      CMP      r6,r5
        0x08000bda:    d80e        ..      BHI      0x8000bfa ; _dsub1 + 464
        0x08000bdc:    42b1        .B      CMP      r1,r6
        0x08000bde:    d008        ..      BEQ      0x8000bf2 ; _dsub1 + 456
        0x08000be0:    2501        .%      MOVS     r5,#1
        0x08000be2:    056d        m.      LSLS     r5,r5,#21
        0x08000be4:    42e9        .B      CMN      r1,r5
        0x08000be6:    d006        ..      BEQ      0x8000bf6 ; _dsub1 + 460
        0x08000be8:    4619        .F      MOV      r1,r3
        0x08000bea:    02a8        ..      LSLS     r0,r5,#10
        0x08000bec:    4041        A@      EORS     r1,r1,r0
        0x08000bee:    4610        .F      MOV      r0,r2
        0x08000bf0:    e77b        {.      B        0x8000aea ; _dsub1 + 192
        0x08000bf2:    429c        .B      CMP      r4,r3
        0x08000bf4:    d001        ..      BEQ      0x8000bfa ; _dsub1 + 464
        0x08000bf6:    4621        !F      MOV      r1,r4
        0x08000bf8:    e777        w.      B        0x8000aea ; _dsub1 + 192
        0x08000bfa:    2000        .       MOVS     r0,#0
        0x08000bfc:    4639        9F      MOV      r1,r7
        0x08000bfe:    e774        t.      B        0x8000aea ; _dsub1 + 192
    __aeabi_dadd
    _dadd
        0x08000c00:    b510        ..      PUSH     {r4,lr}
        0x08000c02:    460c        .F      MOV      r4,r1
        0x08000c04:    405c        \@      EORS     r4,r4,r3
        0x08000c06:    d505        ..      BPL      0x8000c14 ; __aeabi_dadd + 20
        0x08000c08:    2401        .$      MOVS     r4,#1
        0x08000c0a:    07e4        ..      LSLS     r4,r4,#31
        0x08000c0c:    4063        c@      EORS     r3,r3,r4
        0x08000c0e:    f7ffff0c    ....    BL       _dsub1 ; 0x8000a2a
        0x08000c12:    bd10        ..      POP      {r4,pc}
        0x08000c14:    f7fffe78    ..x.    BL       _dadd1 ; 0x8000908
        0x08000c18:    bd10        ..      POP      {r4,pc}
    __aeabi_dsub
    _dsub
        0x08000c1a:    b430        0.      PUSH     {r4,r5}
        0x08000c1c:    460c        .F      MOV      r4,r1
        0x08000c1e:    405c        \@      EORS     r4,r4,r3
        0x08000c20:    d504        ..      BPL      0x8000c2c ; __aeabi_dsub + 18
        0x08000c22:    2401        .$      MOVS     r4,#1
        0x08000c24:    07e4        ..      LSLS     r4,r4,#31
        0x08000c26:    4063        c@      EORS     r3,r3,r4
        0x08000c28:    bc30        0.      POP      {r4,r5}
        0x08000c2a:    e66d        m.      B        _dadd1 ; 0x8000908
        0x08000c2c:    bc30        0.      POP      {r4,r5}
        0x08000c2e:    e6fc        ..      B        _dsub1 ; 0x8000a2a
    __aeabi_drsub
    _drsb
        0x08000c30:    b570        p.      PUSH     {r4-r6,lr}
        0x08000c32:    2401        .$      MOVS     r4,#1
        0x08000c34:    07e4        ..      LSLS     r4,r4,#31
        0x08000c36:    4061        a@      EORS     r1,r1,r4
        0x08000c38:    460d        .F      MOV      r5,r1
        0x08000c3a:    405d        ]@      EORS     r5,r5,r3
        0x08000c3c:    d402        ..      BMI      0x8000c44 ; __aeabi_drsub + 20
        0x08000c3e:    f7fffe63    ..c.    BL       _dadd1 ; 0x8000908
        0x08000c42:    bd70        p.      POP      {r4-r6,pc}
        0x08000c44:    4063        c@      EORS     r3,r3,r4
        0x08000c46:    f7fffef0    ....    BL       _dsub1 ; 0x8000a2a
        0x08000c4a:    bd70        p.      POP      {r4-r6,pc}
    $d
        0x08000c4c:    000007ff    ....    DCD    2047
        0x08000c50:    fff00000    ....    DCD    4293918720
        0x08000c54:    7ff00000    ....    DCD    2146435072
        0x08000c58:    ffe00000    ....    DCD    4292870144
        0x08000c5c:    7ff80000    ....    DCD    2146959360
    $t
    .text
    __aeabi_ddiv
    _ddiv
        0x08000c60:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08000c62:    4df9        .M      LDR      r5,[pc,#996] ; [0x8001048] = 0x7ff0000
        0x08000c64:    090c        ..      LSRS     r4,r1,#4
        0x08000c66:    091e        ..      LSRS     r6,r3,#4
        0x08000c68:    402c        ,@      ANDS     r4,r4,r5
        0x08000c6a:    402e        .@      ANDS     r6,r6,r5
        0x08000c6c:    462f        /F      MOV      r7,r5
        0x08000c6e:    b08b        ..      SUB      sp,sp,#0x2c
        0x08000c70:    43a7        .C      BICS     r7,r7,r4
        0x08000c72:    d07d        }.      BEQ      0x8000d70 ; __aeabi_ddiv + 272
        0x08000c74:    43b5        .C      BICS     r5,r5,r6
        0x08000c76:    d0fc        ..      BEQ      0x8000c72 ; __aeabi_ddiv + 18
        0x08000c78:    2e00        ..      CMP      r6,#0
        0x08000c7a:    d07a        z.      BEQ      0x8000d72 ; __aeabi_ddiv + 274
        0x08000c7c:    2c00        .,      CMP      r4,#0
        0x08000c7e:    d0fc        ..      BEQ      0x8000c7a ; __aeabi_ddiv + 26
        0x08000c80:    460d        .F      MOV      r5,r1
        0x08000c82:    405d        ]@      EORS     r5,r5,r3
        0x08000c84:    0fed        ..      LSRS     r5,r5,#31
        0x08000c86:    4325        %C      ORRS     r5,r5,r4
        0x08000c88:    1bac        ..      SUBS     r4,r5,r6
        0x08000c8a:    25ff        .%      MOVS     r5,#0xff
        0x08000c8c:    04ad        ..      LSLS     r5,r5,#18
        0x08000c8e:    1964        d.      ADDS     r4,r4,r5
        0x08000c90:    9408        ..      STR      r4,[sp,#0x20]
        0x08000c92:    02c5        ..      LSLS     r5,r0,#11
        0x08000c94:    0d44        D.      LSRS     r4,r0,#21
        0x08000c96:    02c9        ..      LSLS     r1,r1,#11
        0x08000c98:    4321        !C      ORRS     r1,r1,r4
        0x08000c9a:    0d50        P.      LSRS     r0,r2,#21
        0x08000c9c:    02dc        ..      LSLS     r4,r3,#11
        0x08000c9e:    4304        .C      ORRS     r4,r4,r0
        0x08000ca0:    2001        .       MOVS     r0,#1
        0x08000ca2:    07c0        ..      LSLS     r0,r0,#31
        0x08000ca4:    4301        .C      ORRS     r1,r1,r0
        0x08000ca6:    4304        .C      ORRS     r4,r4,r0
        0x08000ca8:    02d2        ..      LSLS     r2,r2,#11
        0x08000caa:    9101        ..      STR      r1,[sp,#4]
        0x08000cac:    0c20         .      LSRS     r0,r4,#16
        0x08000cae:    0c11        ..      LSRS     r1,r2,#16
        0x08000cb0:    9500        ..      STR      r5,[sp,#0]
        0x08000cb2:    468c        .F      MOV      r12,r1
        0x08000cb4:    0401        ..      LSLS     r1,r0,#16
        0x08000cb6:    4623        #F      MOV      r3,r4
        0x08000cb8:    438b        .C      BICS     r3,r3,r1
        0x08000cba:    910a        ..      STR      r1,[sp,#0x28]
        0x08000cbc:    4661        aF      MOV      r1,r12
        0x08000cbe:    0409        ..      LSLS     r1,r1,#16
        0x08000cc0:    4de2        .M      LDR      r5,[pc,#904] ; [0x800104c] = 0x47d8
        0x08000cc2:    438a        .C      BICS     r2,r2,r1
        0x08000cc4:    9109        ..      STR      r1,[sp,#0x24]
        0x08000cc6:    0a01        ..      LSRS     r1,r0,#8
        0x08000cc8:    447d        }D      ADD      r5,r5,pc
        0x08000cca:    1949        I.      ADDS     r1,r1,r5
        0x08000ccc:    3980        .9      SUBS     r1,r1,#0x80
        0x08000cce:    7809        .x      LDRB     r1,[r1,#0]
        0x08000cd0:    4605        .F      MOV      r5,r0
        0x08000cd2:    434d        MC      MULS     r5,r1,r5
        0x08000cd4:    2601        .&      MOVS     r6,#1
        0x08000cd6:    186d        m.      ADDS     r5,r5,r1
        0x08000cd8:    05f6        ..      LSLS     r6,r6,#23
        0x08000cda:    1b75        u.      SUBS     r5,r6,r5
        0x08000cdc:    4369        iC      MULS     r1,r5,r1
        0x08000cde:    0cc9        ..      LSRS     r1,r1,#19
        0x08000ce0:    0b64        d.      LSRS     r4,r4,#13
        0x08000ce2:    1c89        ..      ADDS     r1,r1,#2
        0x08000ce4:    434c        LC      MULS     r4,r1,r4
        0x08000ce6:    1864        d.      ADDS     r4,r4,r1
        0x08000ce8:    01b5        ..      LSLS     r5,r6,#6
        0x08000cea:    1b2c        ,.      SUBS     r4,r5,r4
        0x08000cec:    0c25        %.      LSRS     r5,r4,#16
        0x08000cee:    042e        ..      LSLS     r6,r5,#16
        0x08000cf0:    43b4        .C      BICS     r4,r4,r6
        0x08000cf2:    434c        LC      MULS     r4,r1,r4
        0x08000cf4:    434d        MC      MULS     r5,r1,r5
        0x08000cf6:    0c21        !.      LSRS     r1,r4,#16
        0x08000cf8:    1869        i.      ADDS     r1,r5,r1
        0x08000cfa:    0989        ..      LSRS     r1,r1,#6
        0x08000cfc:    9105        ..      STR      r1,[sp,#0x14]
        0x08000cfe:    9d00        ..      LDR      r5,[sp,#0]
        0x08000d00:    07e9        ..      LSLS     r1,r5,#31
        0x08000d02:    d001        ..      BEQ      0x8000d08 ; __aeabi_ddiv + 168
        0x08000d04:    2101        .!      MOVS     r1,#1
        0x08000d06:    07c9        ..      LSLS     r1,r1,#31
        0x08000d08:    9104        ..      STR      r1,[sp,#0x10]
        0x08000d0a:    462c        ,F      MOV      r4,r5
        0x08000d0c:    9901        ..      LDR      r1,[sp,#4]
        0x08000d0e:    0867        g.      LSRS     r7,r4,#1
        0x08000d10:    07cd        ..      LSLS     r5,r1,#31
        0x08000d12:    432f        /C      ORRS     r7,r7,r5
        0x08000d14:    084c        L.      LSRS     r4,r1,#1
        0x08000d16:    9d05        ..      LDR      r5,[sp,#0x14]
        0x08000d18:    0be1        ..      LSRS     r1,r4,#15
        0x08000d1a:    434d        MC      MULS     r5,r1,r5
        0x08000d1c:    0c2d        -.      LSRS     r5,r5,#16
        0x08000d1e:    4629        )F      MOV      r1,r5
        0x08000d20:    4666        fF      MOV      r6,r12
        0x08000d22:    4375        uC      MULS     r5,r6,r5
        0x08000d24:    9502        ..      STR      r5,[sp,#8]
        0x08000d26:    460d        .F      MOV      r5,r1
        0x08000d28:    4345        EC      MULS     r5,r0,r5
        0x08000d2a:    462e        .F      MOV      r6,r5
        0x08000d2c:    9d02        ..      LDR      r5,[sp,#8]
        0x08000d2e:    1b7d        }.      SUBS     r5,r7,r5
        0x08000d30:    41b4        .A      SBCS     r4,r4,r6
        0x08000d32:    9500        ..      STR      r5,[sp,#0]
        0x08000d34:    460d        .F      MOV      r5,r1
        0x08000d36:    435d        ]C      MULS     r5,r3,r5
        0x08000d38:    9401        ..      STR      r4,[sp,#4]
        0x08000d3a:    0c2c        ,.      LSRS     r4,r5,#16
        0x08000d3c:    042f        /.      LSLS     r7,r5,#16
        0x08000d3e:    460d        .F      MOV      r5,r1
        0x08000d40:    4355        UC      MULS     r5,r2,r5
        0x08000d42:    46ae        .F      MOV      lr,r5
        0x08000d44:    0c2d        -.      LSRS     r5,r5,#16
        0x08000d46:    433d        =C      ORRS     r5,r5,r7
        0x08000d48:    9502        ..      STR      r5,[sp,#8]
        0x08000d4a:    9403        ..      STR      r4,[sp,#0xc]
        0x08000d4c:    4675        uF      MOV      r5,lr
        0x08000d4e:    9c04        ..      LDR      r4,[sp,#0x10]
        0x08000d50:    042d        -.      LSLS     r5,r5,#16
        0x08000d52:    1b64        d.      SUBS     r4,r4,r5
        0x08000d54:    9404        ..      STR      r4,[sp,#0x10]
        0x08000d56:    d206        ..      BCS      0x8000d66 ; __aeabi_ddiv + 262
        0x08000d58:    9c02        ..      LDR      r4,[sp,#8]
        0x08000d5a:    9d03        ..      LDR      r5,[sp,#0xc]
        0x08000d5c:    1c64        d.      ADDS     r4,r4,#1
        0x08000d5e:    2600        .&      MOVS     r6,#0
        0x08000d60:    4175        uA      ADCS     r5,r5,r6
        0x08000d62:    9503        ..      STR      r5,[sp,#0xc]
        0x08000d64:    9402        ..      STR      r4,[sp,#8]
        0x08000d66:    ac01        ..      ADD      r4,sp,#4
        0x08000d68:    cc70        p.      LDM      r4,{r4-r6}
        0x08000d6a:    9f00        ..      LDR      r7,[sp,#0]
        0x08000d6c:    1b7d        }.      SUBS     r5,r7,r5
        0x08000d6e:    e001        ..      B        0x8000d74 ; __aeabi_ddiv + 276
        0x08000d70:    e13e        >.      B        0x8000ff0 ; __aeabi_ddiv + 912
        0x08000d72:    e162        b.      B        0x800103a ; __aeabi_ddiv + 986
        0x08000d74:    41b4        .A      SBCS     r4,r4,r6
        0x08000d76:    0409        ..      LSLS     r1,r1,#16
        0x08000d78:    9500        ..      STR      r5,[sp,#0]
        0x08000d7a:    9107        ..      STR      r1,[sp,#0x1c]
        0x08000d7c:    9401        ..      STR      r4,[sp,#4]
        0x08000d7e:    9905        ..      LDR      r1,[sp,#0x14]
        0x08000d80:    08a4        ..      LSRS     r4,r4,#2
        0x08000d82:    4361        aC      MULS     r1,r4,r1
        0x08000d84:    0c09        ..      LSRS     r1,r1,#16
        0x08000d86:    460c        .F      MOV      r4,r1
        0x08000d88:    4344        DC      MULS     r4,r0,r4
        0x08000d8a:    0b65        e.      LSRS     r5,r4,#13
        0x08000d8c:    04e7        ..      LSLS     r7,r4,#19
        0x08000d8e:    460c        .F      MOV      r4,r1
        0x08000d90:    4666        fF      MOV      r6,r12
        0x08000d92:    4374        tC      MULS     r4,r6,r4
        0x08000d94:    46a6        .F      MOV      lr,r4
        0x08000d96:    0b64        d.      LSRS     r4,r4,#13
        0x08000d98:    433c        <C      ORRS     r4,r4,r7
        0x08000d9a:    9503        ..      STR      r5,[sp,#0xc]
        0x08000d9c:    9402        ..      STR      r4,[sp,#8]
        0x08000d9e:    4674        tF      MOV      r4,lr
        0x08000da0:    9d04        ..      LDR      r5,[sp,#0x10]
        0x08000da2:    04e4        ..      LSLS     r4,r4,#19
        0x08000da4:    1b2c        ,.      SUBS     r4,r5,r4
        0x08000da6:    9404        ..      STR      r4,[sp,#0x10]
        0x08000da8:    d206        ..      BCS      0x8000db8 ; __aeabi_ddiv + 344
        0x08000daa:    9c02        ..      LDR      r4,[sp,#8]
        0x08000dac:    9d03        ..      LDR      r5,[sp,#0xc]
        0x08000dae:    1c64        d.      ADDS     r4,r4,#1
        0x08000db0:    2600        .&      MOVS     r6,#0
        0x08000db2:    4175        uA      ADCS     r5,r5,r6
        0x08000db4:    9503        ..      STR      r5,[sp,#0xc]
        0x08000db6:    9402        ..      STR      r4,[sp,#8]
        0x08000db8:    ac01        ..      ADD      r4,sp,#4
        0x08000dba:    cc70        p.      LDM      r4,{r4-r6}
        0x08000dbc:    9f00        ..      LDR      r7,[sp,#0]
        0x08000dbe:    1b7d        }.      SUBS     r5,r7,r5
        0x08000dc0:    41b4        .A      SBCS     r4,r4,r6
        0x08000dc2:    9401        ..      STR      r4,[sp,#4]
        0x08000dc4:    460c        .F      MOV      r4,r1
        0x08000dc6:    435c        \C      MULS     r4,r3,r4
        0x08000dc8:    9500        ..      STR      r5,[sp,#0]
        0x08000dca:    0f65        e.      LSRS     r5,r4,#29
        0x08000dcc:    00e7        ..      LSLS     r7,r4,#3
        0x08000dce:    460c        .F      MOV      r4,r1
        0x08000dd0:    4354        TC      MULS     r4,r2,r4
        0x08000dd2:    46a6        .F      MOV      lr,r4
        0x08000dd4:    0f64        d.      LSRS     r4,r4,#29
        0x08000dd6:    433c        <C      ORRS     r4,r4,r7
        0x08000dd8:    9503        ..      STR      r5,[sp,#0xc]
        0x08000dda:    9402        ..      STR      r4,[sp,#8]
        0x08000ddc:    4674        tF      MOV      r4,lr
        0x08000dde:    9d04        ..      LDR      r5,[sp,#0x10]
        0x08000de0:    00e4        ..      LSLS     r4,r4,#3
        0x08000de2:    1b2c        ,.      SUBS     r4,r5,r4
        0x08000de4:    9404        ..      STR      r4,[sp,#0x10]
        0x08000de6:    d206        ..      BCS      0x8000df6 ; __aeabi_ddiv + 406
        0x08000de8:    9c02        ..      LDR      r4,[sp,#8]
        0x08000dea:    9d03        ..      LDR      r5,[sp,#0xc]
        0x08000dec:    1c64        d.      ADDS     r4,r4,#1
        0x08000dee:    2600        .&      MOVS     r6,#0
        0x08000df0:    4175        uA      ADCS     r5,r5,r6
        0x08000df2:    9503        ..      STR      r5,[sp,#0xc]
        0x08000df4:    9402        ..      STR      r4,[sp,#8]
        0x08000df6:    ac01        ..      ADD      r4,sp,#4
        0x08000df8:    cc70        p.      LDM      r4,{r4-r6}
        0x08000dfa:    9f00        ..      LDR      r7,[sp,#0]
        0x08000dfc:    1b7d        }.      SUBS     r5,r7,r5
        0x08000dfe:    41b4        .A      SBCS     r4,r4,r6
        0x08000e00:    09ae        ..      LSRS     r6,r5,#6
        0x08000e02:    06af        ..      LSLS     r7,r5,#26
        0x08000e04:    9d04        ..      LDR      r5,[sp,#0x10]
        0x08000e06:    00c9        ..      LSLS     r1,r1,#3
        0x08000e08:    09ad        ..      LSRS     r5,r5,#6
        0x08000e0a:    432f        /C      ORRS     r7,r7,r5
        0x08000e0c:    9d04        ..      LDR      r5,[sp,#0x10]
        0x08000e0e:    06a4        ..      LSLS     r4,r4,#26
        0x08000e10:    06ad        ..      LSLS     r5,r5,#26
        0x08000e12:    9504        ..      STR      r5,[sp,#0x10]
        0x08000e14:    9d07        ..      LDR      r5,[sp,#0x1c]
        0x08000e16:    4334        4C      ORRS     r4,r4,r6
        0x08000e18:    1869        i.      ADDS     r1,r5,r1
        0x08000e1a:    9107        ..      STR      r1,[sp,#0x1c]
        0x08000e1c:    9d05        ..      LDR      r5,[sp,#0x14]
        0x08000e1e:    0be1        ..      LSRS     r1,r4,#15
        0x08000e20:    434d        MC      MULS     r5,r1,r5
        0x08000e22:    0c2d        -.      LSRS     r5,r5,#16
        0x08000e24:    4629        )F      MOV      r1,r5
        0x08000e26:    4666        fF      MOV      r6,r12
        0x08000e28:    4375        uC      MULS     r5,r6,r5
        0x08000e2a:    9502        ..      STR      r5,[sp,#8]
        0x08000e2c:    460d        .F      MOV      r5,r1
        0x08000e2e:    4345        EC      MULS     r5,r0,r5
        0x08000e30:    462e        .F      MOV      r6,r5
        0x08000e32:    9d02        ..      LDR      r5,[sp,#8]
        0x08000e34:    1b7d        }.      SUBS     r5,r7,r5
        0x08000e36:    41b4        .A      SBCS     r4,r4,r6
        0x08000e38:    9500        ..      STR      r5,[sp,#0]
        0x08000e3a:    460d        .F      MOV      r5,r1
        0x08000e3c:    435d        ]C      MULS     r5,r3,r5
        0x08000e3e:    9401        ..      STR      r4,[sp,#4]
        0x08000e40:    0c2c        ,.      LSRS     r4,r5,#16
        0x08000e42:    042f        /.      LSLS     r7,r5,#16
        0x08000e44:    460d        .F      MOV      r5,r1
        0x08000e46:    4355        UC      MULS     r5,r2,r5
        0x08000e48:    46ae        .F      MOV      lr,r5
        0x08000e4a:    0c2d        -.      LSRS     r5,r5,#16
        0x08000e4c:    433d        =C      ORRS     r5,r5,r7
        0x08000e4e:    9502        ..      STR      r5,[sp,#8]
        0x08000e50:    9403        ..      STR      r4,[sp,#0xc]
        0x08000e52:    4675        uF      MOV      r5,lr
        0x08000e54:    9c04        ..      LDR      r4,[sp,#0x10]
        0x08000e56:    042d        -.      LSLS     r5,r5,#16
        0x08000e58:    1b64        d.      SUBS     r4,r4,r5
        0x08000e5a:    9404        ..      STR      r4,[sp,#0x10]
        0x08000e5c:    d206        ..      BCS      0x8000e6c ; __aeabi_ddiv + 524
        0x08000e5e:    9c02        ..      LDR      r4,[sp,#8]
        0x08000e60:    9d03        ..      LDR      r5,[sp,#0xc]
        0x08000e62:    1c64        d.      ADDS     r4,r4,#1
        0x08000e64:    2600        .&      MOVS     r6,#0
        0x08000e66:    4175        uA      ADCS     r5,r5,r6
        0x08000e68:    9503        ..      STR      r5,[sp,#0xc]
        0x08000e6a:    9402        ..      STR      r4,[sp,#8]
        0x08000e6c:    ac01        ..      ADD      r4,sp,#4
        0x08000e6e:    cc70        p.      LDM      r4,{r4-r6}
        0x08000e70:    9f00        ..      LDR      r7,[sp,#0]
        0x08000e72:    1b7d        }.      SUBS     r5,r7,r5
        0x08000e74:    41b4        .A      SBCS     r4,r4,r6
        0x08000e76:    9401        ..      STR      r4,[sp,#4]
        0x08000e78:    058c        ..      LSLS     r4,r1,#22
        0x08000e7a:    9406        ..      STR      r4,[sp,#0x18]
        0x08000e7c:    9c07        ..      LDR      r4,[sp,#0x1c]
        0x08000e7e:    0a89        ..      LSRS     r1,r1,#10
        0x08000e80:    1861        a.      ADDS     r1,r4,r1
        0x08000e82:    9500        ..      STR      r5,[sp,#0]
        0x08000e84:    9107        ..      STR      r1,[sp,#0x1c]
        0x08000e86:    9c01        ..      LDR      r4,[sp,#4]
        0x08000e88:    9905        ..      LDR      r1,[sp,#0x14]
        0x08000e8a:    08a4        ..      LSRS     r4,r4,#2
        0x08000e8c:    4361        aC      MULS     r1,r4,r1
        0x08000e8e:    0c09        ..      LSRS     r1,r1,#16
        0x08000e90:    460d        .F      MOV      r5,r1
        0x08000e92:    4345        EC      MULS     r5,r0,r5
        0x08000e94:    0b68        h.      LSRS     r0,r5,#13
        0x08000e96:    04ef        ..      LSLS     r7,r5,#19
        0x08000e98:    460d        .F      MOV      r5,r1
        0x08000e9a:    4664        dF      MOV      r4,r12
        0x08000e9c:    4365        eC      MULS     r5,r4,r5
        0x08000e9e:    0b6c        l.      LSRS     r4,r5,#13
        0x08000ea0:    433c        <C      ORRS     r4,r4,r7
        0x08000ea2:    9f04        ..      LDR      r7,[sp,#0x10]
        0x08000ea4:    04ed        ..      LSLS     r5,r5,#19
        0x08000ea6:    1b7d        }.      SUBS     r5,r7,r5
        0x08000ea8:    46ac        .F      MOV      r12,r5
        0x08000eaa:    d202        ..      BCS      0x8000eb2 ; __aeabi_ddiv + 594
        0x08000eac:    2500        .%      MOVS     r5,#0
        0x08000eae:    1c64        d.      ADDS     r4,r4,#1
        0x08000eb0:    4168        hA      ADCS     r0,r0,r5
        0x08000eb2:    9e00        ..      LDR      r6,[sp,#0]
        0x08000eb4:    9d01        ..      LDR      r5,[sp,#4]
        0x08000eb6:    1b37        7.      SUBS     r7,r6,r4
        0x08000eb8:    4185        .A      SBCS     r5,r5,r0
        0x08000eba:    4608        .F      MOV      r0,r1
        0x08000ebc:    4358        XC      MULS     r0,r3,r0
        0x08000ebe:    9501        ..      STR      r5,[sp,#4]
        0x08000ec0:    460c        .F      MOV      r4,r1
        0x08000ec2:    0f46        F.      LSRS     r6,r0,#29
        0x08000ec4:    00c5        ..      LSLS     r5,r0,#3
        0x08000ec6:    4354        TC      MULS     r4,r2,r4
        0x08000ec8:    0f60        `.      LSRS     r0,r4,#29
        0x08000eca:    4328        (C      ORRS     r0,r0,r5
        0x08000ecc:    4665        eF      MOV      r5,r12
        0x08000ece:    00e4        ..      LSLS     r4,r4,#3
        0x08000ed0:    1b2c        ,.      SUBS     r4,r5,r4
        0x08000ed2:    d202        ..      BCS      0x8000eda ; __aeabi_ddiv + 634
        0x08000ed4:    2500        .%      MOVS     r5,#0
        0x08000ed6:    1c40        @.      ADDS     r0,r0,#1
        0x08000ed8:    416e        nA      ADCS     r6,r6,r5
        0x08000eda:    9d01        ..      LDR      r5,[sp,#4]
        0x08000edc:    1a3f        ?.      SUBS     r7,r7,r0
        0x08000ede:    41b5        .A      SBCS     r5,r5,r6
        0x08000ee0:    4628        (F      MOV      r0,r5
        0x08000ee2:    09bd        ..      LSRS     r5,r7,#6
        0x08000ee4:    0680        ..      LSLS     r0,r0,#26
        0x08000ee6:    4328        (C      ORRS     r0,r0,r5
        0x08000ee8:    4684        .F      MOV      r12,r0
        0x08000eea:    09a0        ..      LSRS     r0,r4,#6
        0x08000eec:    06bf        ..      LSLS     r7,r7,#26
        0x08000eee:    024e        N.      LSLS     r6,r1,#9
        0x08000ef0:    9906        ..      LDR      r1,[sp,#0x18]
        0x08000ef2:    06a4        ..      LSLS     r4,r4,#26
        0x08000ef4:    1876        v.      ADDS     r6,r6,r1
        0x08000ef6:    4307        .C      ORRS     r7,r7,r0
        0x08000ef8:    9d07        ..      LDR      r5,[sp,#0x1c]
        0x08000efa:    2000        .       MOVS     r0,#0
        0x08000efc:    4168        hA      ADCS     r0,r0,r5
        0x08000efe:    990a        ..      LDR      r1,[sp,#0x28]
        0x08000f00:    9007        ..      STR      r0,[sp,#0x1c]
        0x08000f02:    4319        .C      ORRS     r1,r1,r3
        0x08000f04:    2000        .       MOVS     r0,#0
        0x08000f06:    9b09        ..      LDR      r3,[sp,#0x24]
        0x08000f08:    9000        ..      STR      r0,[sp,#0]
        0x08000f0a:    4660        `F      MOV      r0,r12
        0x08000f0c:    19ff        ..      ADDS     r7,r7,r7
        0x08000f0e:    4313        .C      ORRS     r3,r3,r2
        0x08000f10:    4140        @A      ADCS     r0,r0,r0
        0x08000f12:    0fe2        ..      LSRS     r2,r4,#31
        0x08000f14:    0064        d.      LSLS     r4,r4,#1
        0x08000f16:    433a        :C      ORRS     r2,r2,r7
        0x08000f18:    46a4        .F      MOV      r12,r4
        0x08000f1a:    4604        .F      MOV      r4,r0
        0x08000f1c:    1ad7        ..      SUBS     r7,r2,r3
        0x08000f1e:    418c        .A      SBCS     r4,r4,r1
        0x08000f20:    42a0        .B      CMP      r0,r4
        0x08000f22:    d903        ..      BLS      0x8000f2c ; __aeabi_ddiv + 716
        0x08000f24:    2001        .       MOVS     r0,#1
        0x08000f26:    9000        ..      STR      r0,[sp,#0]
        0x08000f28:    4620         F      MOV      r0,r4
        0x08000f2a:    463a        :F      MOV      r2,r7
        0x08000f2c:    0fc7        ..      LSRS     r7,r0,#31
        0x08000f2e:    1894        ..      ADDS     r4,r2,r2
        0x08000f30:    4140        @A      ADCS     r0,r0,r0
        0x08000f32:    4662        bF      MOV      r2,r12
        0x08000f34:    0fd2        ..      LSRS     r2,r2,#31
        0x08000f36:    4322        "C      ORRS     r2,r2,r4
        0x08000f38:    4664        dF      MOV      r4,r12
        0x08000f3a:    0064        d.      LSLS     r4,r4,#1
        0x08000f3c:    9404        ..      STR      r4,[sp,#0x10]
        0x08000f3e:    9c00        ..      LDR      r4,[sp,#0]
        0x08000f40:    46be        .F      MOV      lr,r7
        0x08000f42:    0064        d.      LSLS     r4,r4,#1
        0x08000f44:    1ad7        ..      SUBS     r7,r2,r3
        0x08000f46:    46a4        .F      MOV      r12,r4
        0x08000f48:    4604        .F      MOV      r4,r0
        0x08000f4a:    9702        ..      STR      r7,[sp,#8]
        0x08000f4c:    418c        .A      SBCS     r4,r4,r1
        0x08000f4e:    4677        wF      MOV      r7,lr
        0x08000f50:    2f00        ./      CMP      r7,#0
        0x08000f52:    d101        ..      BNE      0x8000f58 ; __aeabi_ddiv + 760
        0x08000f54:    42a0        .B      CMP      r0,r4
        0x08000f56:    d904        ..      BLS      0x8000f62 ; __aeabi_ddiv + 770
        0x08000f58:    4660        `F      MOV      r0,r12
        0x08000f5a:    1c40        @.      ADDS     r0,r0,#1
        0x08000f5c:    4684        .F      MOV      r12,r0
        0x08000f5e:    9a02        ..      LDR      r2,[sp,#8]
        0x08000f60:    4620         F      MOV      r0,r4
        0x08000f62:    0fc4        ..      LSRS     r4,r0,#31
        0x08000f64:    46a6        .F      MOV      lr,r4
        0x08000f66:    1894        ..      ADDS     r4,r2,r2
        0x08000f68:    4140        @A      ADCS     r0,r0,r0
        0x08000f6a:    9a04        ..      LDR      r2,[sp,#0x10]
        0x08000f6c:    4605        .F      MOV      r5,r0
        0x08000f6e:    0fd2        ..      LSRS     r2,r2,#31
        0x08000f70:    4322        "C      ORRS     r2,r2,r4
        0x08000f72:    4664        dF      MOV      r4,r12
        0x08000f74:    0064        d.      LSLS     r4,r4,#1
        0x08000f76:    1ad3        ..      SUBS     r3,r2,r3
        0x08000f78:    418d        .A      SBCS     r5,r5,r1
        0x08000f7a:    4671        qF      MOV      r1,lr
        0x08000f7c:    2900        .)      CMP      r1,#0
        0x08000f7e:    d101        ..      BNE      0x8000f84 ; __aeabi_ddiv + 804
        0x08000f80:    42a8        .B      CMP      r0,r5
        0x08000f82:    d902        ..      BLS      0x8000f8a ; __aeabi_ddiv + 810
        0x08000f84:    4628        (F      MOV      r0,r5
        0x08000f86:    461a        .F      MOV      r2,r3
        0x08000f88:    1c64        d.      ADDS     r4,r4,#1
        0x08000f8a:    4310        .C      ORRS     r0,r0,r2
        0x08000f8c:    2201        ."      MOVS     r2,#1
        0x08000f8e:    2800        .(      CMP      r0,#0
        0x08000f90:    d000        ..      BEQ      0x8000f94 ; __aeabi_ddiv + 820
        0x08000f92:    4316        .C      ORRS     r6,r6,r2
        0x08000f94:    0261        a.      LSLS     r1,r4,#9
        0x08000f96:    2000        .       MOVS     r0,#0
        0x08000f98:    9b07        ..      LDR      r3,[sp,#0x1c]
        0x08000f9a:    1989        ..      ADDS     r1,r1,r6
        0x08000f9c:    4604        .F      MOV      r4,r0
        0x08000f9e:    415c        \A      ADCS     r4,r4,r3
        0x08000fa0:    2302        .#      MOVS     r3,#2
        0x08000fa2:    2c00        .,      CMP      r4,#0
        0x08000fa4:    db02        ..      BLT      0x8000fac ; __aeabi_ddiv + 844
        0x08000fa6:    1849        I.      ADDS     r1,r1,r1
        0x08000fa8:    4613        .F      MOV      r3,r2
        0x08000faa:    4164        dA      ADCS     r4,r4,r4
        0x08000fac:    9d08        ..      LDR      r5,[sp,#0x20]
        0x08000fae:    0ace        ..      LSRS     r6,r1,#11
        0x08000fb0:    142d        -.      ASRS     r5,r5,#16
        0x08000fb2:    195d        ].      ADDS     r5,r3,r5
        0x08000fb4:    054b        K.      LSLS     r3,r1,#21
        0x08000fb6:    0567        g.      LSLS     r7,r4,#21
        0x08000fb8:    0ae1        ..      LSRS     r1,r4,#11
        0x08000fba:    052c        ,.      LSLS     r4,r5,#20
        0x08000fbc:    190d        ..      ADDS     r5,r1,r4
        0x08000fbe:    9908        ..      LDR      r1,[sp,#0x20]
        0x08000fc0:    433e        >C      ORRS     r6,r6,r7
        0x08000fc2:    07c9        ..      LSLS     r1,r1,#31
        0x08000fc4:    4069        i@      EORS     r1,r1,r5
        0x08000fc6:    2b00        .+      CMP      r3,#0
        0x08000fc8:    d008        ..      BEQ      0x8000fdc ; __aeabi_ddiv + 892
        0x08000fca:    4093        .@      LSLS     r3,r3,r2
        0x08000fcc:    d306        ..      BCC      0x8000fdc ; __aeabi_ddiv + 892
        0x08000fce:    2200        ."      MOVS     r2,#0
        0x08000fd0:    1c76        v.      ADDS     r6,r6,#1
        0x08000fd2:    4151        QA      ADCS     r1,r1,r2
        0x08000fd4:    2b00        .+      CMP      r3,#0
        0x08000fd6:    d101        ..      BNE      0x8000fdc ; __aeabi_ddiv + 892
        0x08000fd8:    0876        v.      LSRS     r6,r6,#1
        0x08000fda:    0076        v.      LSLS     r6,r6,#1
        0x08000fdc:    4a1c        .J      LDR      r2,[pc,#112] ; [0x8001050] = 0x7ff00000
        0x08000fde:    2d00        .-      CMP      r5,#0
        0x08000fe0:    db43        C.      BLT      0x800106a ; __aeabi_ddiv + 1034
        0x08000fe2:    4215        .B      TST      r5,r2
        0x08000fe4:    d041        A.      BEQ      0x800106a ; __aeabi_ddiv + 1034
        0x08000fe6:    43aa        .C      BICS     r2,r2,r5
        0x08000fe8:    d03f        ?.      BEQ      0x800106a ; __aeabi_ddiv + 1034
        0x08000fea:    4630        0F      MOV      r0,r6
        0x08000fec:    b00b        ..      ADD      sp,sp,#0x2c
        0x08000fee:    bdf0        ..      POP      {r4-r7,pc}
        0x08000ff0:    1806        ..      ADDS     r6,r0,r0
        0x08000ff2:    460d        .F      MOV      r5,r1
        0x08000ff4:    414d        MA      ADCS     r5,r5,r1
        0x08000ff6:    4c17        .L      LDR      r4,[pc,#92] ; [0x8001054] = 0xffe00000
        0x08000ff8:    4276        vB      RSBS     r6,r6,#0
        0x08000ffa:    41ac        .A      SBCS     r4,r4,r5
        0x08000ffc:    d31a        ..      BCC      0x8001034 ; __aeabi_ddiv + 980
        0x08000ffe:    1895        ..      ADDS     r5,r2,r2
        0x08001000:    461c        .F      MOV      r4,r3
        0x08001002:    415c        \A      ADCS     r4,r4,r3
        0x08001004:    4a13        .J      LDR      r2,[pc,#76] ; [0x8001054] = 0xffe00000
        0x08001006:    426d        mB      RSBS     r5,r5,#0
        0x08001008:    41a2        .A      SBCS     r2,r2,r4
        0x0800100a:    d313        ..      BCC      0x8001034 ; __aeabi_ddiv + 980
        0x0800100c:    2201        ."      MOVS     r2,#1
        0x0800100e:    0552        R.      LSLS     r2,r2,#21
        0x08001010:    004c        L.      LSLS     r4,r1,#1
        0x08001012:    42d4        .B      CMN      r4,r2
        0x08001014:    d10a        ..      BNE      0x800102c ; __aeabi_ddiv + 972
        0x08001016:    005c        \.      LSLS     r4,r3,#1
        0x08001018:    42d4        .B      CMN      r4,r2
        0x0800101a:    d00b        ..      BEQ      0x8001034 ; __aeabi_ddiv + 980
        0x0800101c:    404b        K@      EORS     r3,r3,r1
        0x0800101e:    d502        ..      BPL      0x8001026 ; __aeabi_ddiv + 966
        0x08001020:    0292        ..      LSLS     r2,r2,#10
        0x08001022:    4311        .C      ORRS     r1,r1,r2
        0x08001024:    e7e2        ..      B        0x8000fec ; __aeabi_ddiv + 908
        0x08001026:    0049        I.      LSLS     r1,r1,#1
        0x08001028:    0849        I.      LSRS     r1,r1,#1
        0x0800102a:    e7df        ..      B        0x8000fec ; __aeabi_ddiv + 908
        0x0800102c:    4059        Y@      EORS     r1,r1,r3
        0x0800102e:    0fc9        ..      LSRS     r1,r1,#31
        0x08001030:    07c9        ..      LSLS     r1,r1,#31
        0x08001032:    e018        ..      B        0x8001066 ; __aeabi_ddiv + 1030
        0x08001034:    2000        .       MOVS     r0,#0
        0x08001036:    4908        .I      LDR      r1,[pc,#32] ; [0x8001058] = 0x7ff80000
        0x08001038:    e7d8        ..      B        0x8000fec ; __aeabi_ddiv + 908
        0x0800103a:    4805        .H      LDR      r0,[pc,#20] ; [0x8001050] = 0x7ff00000
        0x0800103c:    4201        .B      TST      r1,r0
        0x0800103e:    d10d        ..      BNE      0x800105c ; __aeabi_ddiv + 1020
        0x08001040:    4203        .B      TST      r3,r0
        0x08001042:    d0f7        ..      BEQ      0x8001034 ; __aeabi_ddiv + 980
        0x08001044:    e7f2        ..      B        0x800102c ; __aeabi_ddiv + 972
    $d
        0x08001046:    0000        ..      DCW    0
        0x08001048:    07ff0000    ....    DCD    134152192
        0x0800104c:    000047d8    .G..    DCD    18392
        0x08001050:    7ff00000    ....    DCD    2146435072
        0x08001054:    ffe00000    ....    DCD    4292870144
        0x08001058:    7ff80000    ....    DCD    2146959360
    $t
        0x0800105c:    4811        .H      LDR      r0,[pc,#68] ; [0x80010a4] = 0x7fffffff
        0x0800105e:    4059        Y@      EORS     r1,r1,r3
        0x08001060:    4301        .C      ORRS     r1,r1,r0
        0x08001062:    12c0        ..      ASRS     r0,r0,#11
        0x08001064:    4041        A@      EORS     r1,r1,r0
        0x08001066:    2000        .       MOVS     r0,#0
        0x08001068:    e7c0        ..      B        0x8000fec ; __aeabi_ddiv + 908
        0x0800106a:    2301        .#      MOVS     r3,#1
        0x0800106c:    9a08        ..      LDR      r2,[sp,#0x20]
        0x0800106e:    069b        ..      LSLS     r3,r3,#26
        0x08001070:    429a        .B      CMP      r2,r3
        0x08001072:    dc05        ..      BGT      0x8001080 ; __aeabi_ddiv + 1056
        0x08001074:    2203        ."      MOVS     r2,#3
        0x08001076:    0752        R.      LSLS     r2,r2,#29
        0x08001078:    1889        ..      ADDS     r1,r1,r2
        0x0800107a:    0fc9        ..      LSRS     r1,r1,#31
        0x0800107c:    07c9        ..      LSLS     r1,r1,#31
        0x0800107e:    e7b5        ..      B        0x8000fec ; __aeabi_ddiv + 908
        0x08001080:    2205        ."      MOVS     r2,#5
        0x08001082:    0752        R.      LSLS     r2,r2,#29
        0x08001084:    1889        ..      ADDS     r1,r1,r2
        0x08001086:    4a07        .J      LDR      r2,[pc,#28] ; [0x80010a4] = 0x7fffffff
        0x08001088:    4311        .C      ORRS     r1,r1,r2
        0x0800108a:    12d2        ..      ASRS     r2,r2,#11
        0x0800108c:    4051        Q@      EORS     r1,r1,r2
        0x0800108e:    e7ad        ..      B        0x8000fec ; __aeabi_ddiv + 908
    _drdiv
        0x08001090:    b570        p.      PUSH     {r4-r6,lr}
        0x08001092:    4615        .F      MOV      r5,r2
        0x08001094:    461c        .F      MOV      r4,r3
        0x08001096:    4602        .F      MOV      r2,r0
        0x08001098:    460b        .F      MOV      r3,r1
        0x0800109a:    4628        (F      MOV      r0,r5
        0x0800109c:    4621        !F      MOV      r1,r4
        0x0800109e:    f7fffddf    ....    BL       __aeabi_ddiv ; 0x8000c60
        0x080010a2:    bd70        p.      POP      {r4-r6,pc}
    $d
        0x080010a4:    7fffffff    ....    DCD    2147483647
    $t
    .text
    __aeabi_d2uiz
    _dfixu
        0x080010a8:    4603        .F      MOV      r3,r0
        0x080010aa:    02ca        ..      LSLS     r2,r1,#11
        0x080010ac:    0d40        @.      LSRS     r0,r0,#21
        0x080010ae:    b510        ..      PUSH     {r4,lr}
        0x080010b0:    4310        .C      ORRS     r0,r0,r2
        0x080010b2:    150a        ..      ASRS     r2,r1,#20
        0x080010b4:    d004        ..      BEQ      0x80010c0 ; __aeabi_d2uiz + 24
        0x080010b6:    2401        .$      MOVS     r4,#1
        0x080010b8:    07e4        ..      LSLS     r4,r4,#31
        0x080010ba:    4320         C      ORRS     r0,r0,r4
        0x080010bc:    2a00        .*      CMP      r2,#0
        0x080010be:    db05        ..      BLT      0x80010cc ; __aeabi_d2uiz + 36
        0x080010c0:    4c0a        .L      LDR      r4,[pc,#40] ; [0x80010ec] = 0x41e
        0x080010c2:    1aa2        ..      SUBS     r2,r4,r2
        0x080010c4:    d404        ..      BMI      0x80010d0 ; __aeabi_d2uiz + 40
        0x080010c6:    40d0        .@      LSRS     r0,r0,r2
        0x080010c8:    2aff        .*      CMP      r2,#0xff
        0x080010ca:    dd00        ..      BLE      0x80010ce ; __aeabi_d2uiz + 38
        0x080010cc:    2000        .       MOVS     r0,#0
        0x080010ce:    bd10        ..      POP      {r4,pc}
        0x080010d0:    004a        J.      LSLS     r2,r1,#1
        0x080010d2:    2b00        .+      CMP      r3,#0
        0x080010d4:    d001        ..      BEQ      0x80010da ; __aeabi_d2uiz + 50
        0x080010d6:    2001        .       MOVS     r0,#1
        0x080010d8:    e000        ..      B        0x80010dc ; __aeabi_d2uiz + 52
        0x080010da:    2000        .       MOVS     r0,#0
        0x080010dc:    1810        ..      ADDS     r0,r2,r0
        0x080010de:    2201        ."      MOVS     r2,#1
        0x080010e0:    0552        R.      LSLS     r2,r2,#21
        0x080010e2:    42d0        .B      CMN      r0,r2
        0x080010e4:    d8f2        ..      BHI      0x80010cc ; __aeabi_d2uiz + 36
        0x080010e6:    17c8        ..      ASRS     r0,r1,#31
        0x080010e8:    43c0        .C      MVNS     r0,r0
        0x080010ea:    bd10        ..      POP      {r4,pc}
    $d
        0x080010ec:    0000041e    ....    DCD    1054
    $t
    .text
    __aeabi_i2d_normalise
        0x080010f0:    221f        ."      MOVS     r2,#0x1f
        0x080010f2:    0c03        ..      LSRS     r3,r0,#16
        0x080010f4:    d102        ..      BNE      0x80010fc ; __aeabi_i2d_normalise + 12
        0x080010f6:    220f        ."      MOVS     r2,#0xf
        0x080010f8:    0400        ..      LSLS     r0,r0,#16
        0x080010fa:    d002        ..      BEQ      0x8001102 ; __aeabi_i2d_normalise + 18
        0x080010fc:    0e03        ..      LSRS     r3,r0,#24
        0x080010fe:    d003        ..      BEQ      0x8001108 ; __aeabi_i2d_normalise + 24
        0x08001100:    e004        ..      B        0x800110c ; __aeabi_i2d_normalise + 28
        0x08001102:    2000        .       MOVS     r0,#0
        0x08001104:    4601        .F      MOV      r1,r0
        0x08001106:    4770        pG      BX       lr
        0x08001108:    0200        ..      LSLS     r0,r0,#8
        0x0800110a:    3a08        .:      SUBS     r2,r2,#8
        0x0800110c:    0f03        ..      LSRS     r3,r0,#28
        0x0800110e:    d101        ..      BNE      0x8001114 ; __aeabi_i2d_normalise + 36
        0x08001110:    0100        ..      LSLS     r0,r0,#4
        0x08001112:    1f12        ..      SUBS     r2,r2,#4
        0x08001114:    0f83        ..      LSRS     r3,r0,#30
        0x08001116:    d101        ..      BNE      0x800111c ; __aeabi_i2d_normalise + 44
        0x08001118:    0080        ..      LSLS     r0,r0,#2
        0x0800111a:    1e92        ..      SUBS     r2,r2,#2
        0x0800111c:    2800        .(      CMP      r0,#0
        0x0800111e:    db01        ..      BLT      0x8001124 ; __aeabi_i2d_normalise + 52
        0x08001120:    0040        @.      LSLS     r0,r0,#1
        0x08001122:    1e52        R.      SUBS     r2,r2,#1
        0x08001124:    0512        ..      LSLS     r2,r2,#20
        0x08001126:    1851        Q.      ADDS     r1,r2,r1
        0x08001128:    0542        B.      LSLS     r2,r0,#21
        0x0800112a:    12c0        ..      ASRS     r0,r0,#11
        0x0800112c:    1841        A.      ADDS     r1,r0,r1
        0x0800112e:    4610        .F      MOV      r0,r2
        0x08001130:    4770        pG      BX       lr
    __aeabi_i2d
    _dflt
        0x08001132:    0fc1        ..      LSRS     r1,r0,#31
        0x08001134:    07c9        ..      LSLS     r1,r1,#31
        0x08001136:    d000        ..      BEQ      0x800113a ; __aeabi_i2d + 8
        0x08001138:    4240        @B      RSBS     r0,r0,#0
        0x0800113a:    2201        ."      MOVS     r2,#1
        0x0800113c:    0792        ..      LSLS     r2,r2,#30
        0x0800113e:    4311        .C      ORRS     r1,r1,r2
        0x08001140:    e7d6        ..      B        __aeabi_i2d_normalise ; 0x80010f0
    __aeabi_ui2d
    _dfltu
        0x08001142:    2101        .!      MOVS     r1,#1
        0x08001144:    0789        ..      LSLS     r1,r1,#30
        0x08001146:    e7d3        ..      B        __aeabi_i2d_normalise ; 0x80010f0
    .text
    __aeabi_dmul
    _dmul
        0x08001148:    b5f0        ..      PUSH     {r4-r7,lr}
        0x0800114a:    4c8b        .L      LDR      r4,[pc,#556] ; [0x8001378] = 0x7ff0000
        0x0800114c:    090f        ..      LSRS     r7,r1,#4
        0x0800114e:    4625        %F      MOV      r5,r4
        0x08001150:    b089        ..      SUB      sp,sp,#0x24
        0x08001152:    43bd        .C      BICS     r5,r5,r7
        0x08001154:    d07b        {.      BEQ      0x800124e ; __aeabi_dmul + 262
        0x08001156:    091d        ..      LSRS     r5,r3,#4
        0x08001158:    4626        &F      MOV      r6,r4
        0x0800115a:    43ae        .C      BICS     r6,r6,r5
        0x0800115c:    d0fa        ..      BEQ      0x8001154 ; __aeabi_dmul + 12
        0x0800115e:    460e        .F      MOV      r6,r1
        0x08001160:    405e        ^@      EORS     r6,r6,r3
        0x08001162:    4027        '@      ANDS     r7,r7,r4
        0x08001164:    0ff6        ..      LSRS     r6,r6,#31
        0x08001166:    433e        >C      ORRS     r6,r6,r7
        0x08001168:    4025        %@      ANDS     r5,r5,r4
        0x0800116a:    d071        q.      BEQ      0x8001250 ; __aeabi_dmul + 264
        0x0800116c:    0124        $.      LSLS     r4,r4,#4
        0x0800116e:    4221        !B      TST      r1,r4
        0x08001170:    d0fb        ..      BEQ      0x800116a ; __aeabi_dmul + 34
        0x08001172:    24ff        .$      MOVS     r4,#0xff
        0x08001174:    19ad        ..      ADDS     r5,r5,r6
        0x08001176:    04a4        ..      LSLS     r4,r4,#18
        0x08001178:    1b2d        -.      SUBS     r5,r5,r4
        0x0800117a:    9503        ..      STR      r5,[sp,#0xc]
        0x0800117c:    2501        .%      MOVS     r5,#1
        0x0800117e:    052d        -.      LSLS     r5,r5,#20
        0x08001180:    02db        ..      LSLS     r3,r3,#11
        0x08001182:    0adb        ..      LSRS     r3,r3,#11
        0x08001184:    02c9        ..      LSLS     r1,r1,#11
        0x08001186:    432b        +C      ORRS     r3,r3,r5
        0x08001188:    0ac9        ..      LSRS     r1,r1,#11
        0x0800118a:    4329        )C      ORRS     r1,r1,r5
        0x0800118c:    011e        ..      LSLS     r6,r3,#4
        0x0800118e:    0109        ..      LSLS     r1,r1,#4
        0x08001190:    0f04        ..      LSRS     r4,r0,#28
        0x08001192:    0f13        ..      LSRS     r3,r2,#28
        0x08001194:    0105        ..      LSLS     r5,r0,#4
        0x08001196:    4321        !C      ORRS     r1,r1,r4
        0x08001198:    0117        ..      LSLS     r7,r2,#4
        0x0800119a:    0b88        ..      LSRS     r0,r1,#14
        0x0800119c:    0382        ..      LSLS     r2,r0,#14
        0x0800119e:    4391        .C      BICS     r1,r1,r2
        0x080011a0:    092d        -.      LSRS     r5,r5,#4
        0x080011a2:    468c        .F      MOV      r12,r1
        0x080011a4:    0ba9        ..      LSRS     r1,r5,#14
        0x080011a6:    431e        .C      ORRS     r6,r6,r3
        0x080011a8:    038a        ..      LSLS     r2,r1,#14
        0x080011aa:    4395        .C      BICS     r5,r5,r2
        0x080011ac:    0bb3        ..      LSRS     r3,r6,#14
        0x080011ae:    039a        ..      LSLS     r2,r3,#14
        0x080011b0:    4396        .C      BICS     r6,r6,r2
        0x080011b2:    093f        ?.      LSRS     r7,r7,#4
        0x080011b4:    0bba        ..      LSRS     r2,r7,#14
        0x080011b6:    0394        ..      LSLS     r4,r2,#14
        0x080011b8:    43a7        .C      BICS     r7,r7,r4
        0x080011ba:    9602        ..      STR      r6,[sp,#8]
        0x080011bc:    462e        .F      MOV      r6,r5
        0x080011be:    437e        ~C      MULS     r6,r7,r6
        0x080011c0:    9704        ..      STR      r7,[sp,#0x10]
        0x080011c2:    46b6        .F      MOV      lr,r6
        0x080011c4:    194e        N.      ADDS     r6,r1,r5
        0x080011c6:    19d7        ..      ADDS     r7,r2,r7
        0x080011c8:    460c        .F      MOV      r4,r1
        0x080011ca:    9601        ..      STR      r6,[sp,#4]
        0x080011cc:    4354        TC      MULS     r4,r2,r4
        0x080011ce:    9705        ..      STR      r7,[sp,#0x14]
        0x080011d0:    437e        ~C      MULS     r6,r7,r6
        0x080011d2:    1b37        7.      SUBS     r7,r6,r4
        0x080011d4:    4676        vF      MOV      r6,lr
        0x080011d6:    1bbf        ..      SUBS     r7,r7,r6
        0x080011d8:    0136        6.      LSLS     r6,r6,#4
        0x080011da:    46b6        .F      MOV      lr,r6
        0x080011dc:    0bbe        ..      LSRS     r6,r7,#14
        0x080011de:    1936        6.      ADDS     r6,r6,r4
        0x080011e0:    9600        ..      STR      r6,[sp,#0]
        0x080011e2:    4676        vF      MOV      r6,lr
        0x080011e4:    04bc        ..      LSLS     r4,r7,#18
        0x080011e6:    1937        7.      ADDS     r7,r6,r4
        0x080011e8:    9c00        ..      LDR      r4,[sp,#0]
        0x080011ea:    d301        ..      BCC      0x80011f0 ; __aeabi_dmul + 168
        0x080011ec:    1c64        d.      ADDS     r4,r4,#1
        0x080011ee:    9400        ..      STR      r4,[sp,#0]
        0x080011f0:    0064        d.      LSLS     r4,r4,#1
        0x080011f2:    2f00        ./      CMP      r7,#0
        0x080011f4:    d001        ..      BEQ      0x80011fa ; __aeabi_dmul + 178
        0x080011f6:    2601        .&      MOVS     r6,#1
        0x080011f8:    4334        4C      ORRS     r4,r4,r6
        0x080011fa:    9e02        ..      LDR      r6,[sp,#8]
        0x080011fc:    9f04        ..      LDR      r7,[sp,#0x10]
        0x080011fe:    4375        uC      MULS     r5,r6,r5
        0x08001200:    4666        fF      MOV      r6,r12
        0x08001202:    437e        ~C      MULS     r6,r7,r6
        0x08001204:    9604        ..      STR      r6,[sp,#0x10]
        0x08001206:    0076        v.      LSLS     r6,r6,#1
        0x08001208:    1934        4.      ADDS     r4,r6,r4
        0x0800120a:    006e        n.      LSLS     r6,r5,#1
        0x0800120c:    1934        4.      ADDS     r4,r6,r4
        0x0800120e:    9400        ..      STR      r4,[sp,#0]
        0x08001210:    9c02        ..      LDR      r4,[sp,#8]
        0x08001212:    9e01        ..      LDR      r6,[sp,#4]
        0x08001214:    191c        ..      ADDS     r4,r3,r4
        0x08001216:    4366        fC      MULS     r6,r4,r6
        0x08001218:    1b75        u.      SUBS     r5,r6,r5
        0x0800121a:    46ae        .F      MOV      lr,r5
        0x0800121c:    9406        ..      STR      r4,[sp,#0x18]
        0x0800121e:    4665        eF      MOV      r5,r12
        0x08001220:    1945        E.      ADDS     r5,r0,r5
        0x08001222:    9c05        ..      LDR      r4,[sp,#0x14]
        0x08001224:    9505        ..      STR      r5,[sp,#0x14]
        0x08001226:    436c        lC      MULS     r4,r5,r4
        0x08001228:    4359        YC      MULS     r1,r3,r1
        0x0800122a:    4675        uF      MOV      r5,lr
        0x0800122c:    9108        ..      STR      r1,[sp,#0x20]
        0x0800122e:    1a69        i.      SUBS     r1,r5,r1
        0x08001230:    9101        ..      STR      r1,[sp,#4]
        0x08001232:    9e04        ..      LDR      r6,[sp,#0x10]
        0x08001234:    4601        .F      MOV      r1,r0
        0x08001236:    4351        QC      MULS     r1,r2,r1
        0x08001238:    1ba4        ..      SUBS     r4,r4,r6
        0x0800123a:    9104        ..      STR      r1,[sp,#0x10]
        0x0800123c:    1a61        a.      SUBS     r1,r4,r1
        0x0800123e:    9c00        ..      LDR      r4,[sp,#0]
        0x08001240:    9107        ..      STR      r1,[sp,#0x1c]
        0x08001242:    06e1        ..      LSLS     r1,r4,#27
        0x08001244:    d005        ..      BEQ      0x8001252 ; __aeabi_dmul + 266
        0x08001246:    0961        a.      LSRS     r1,r4,#5
        0x08001248:    2201        ."      MOVS     r2,#1
        0x0800124a:    4311        .C      ORRS     r1,r1,r2
        0x0800124c:    e002        ..      B        0x8001254 ; __aeabi_dmul + 268
        0x0800124e:    e072        r.      B        0x8001336 ; __aeabi_dmul + 494
        0x08001250:    e06e        n.      B        0x8001330 ; __aeabi_dmul + 488
        0x08001252:    0961        a.      LSRS     r1,r4,#5
        0x08001254:    9d08        ..      LDR      r5,[sp,#0x20]
        0x08001256:    2700        .'      MOVS     r7,#0
        0x08001258:    0a2c        ,.      LSRS     r4,r5,#8
        0x0800125a:    062d        -.      LSLS     r5,r5,#24
        0x0800125c:    1869        i.      ADDS     r1,r5,r1
        0x0800125e:    9d04        ..      LDR      r5,[sp,#0x10]
        0x08001260:    417c        |A      ADCS     r4,r4,r7
        0x08001262:    0a2a        *.      LSRS     r2,r5,#8
        0x08001264:    062d        -.      LSLS     r5,r5,#24
        0x08001266:    1869        i.      ADDS     r1,r5,r1
        0x08001268:    9d01        ..      LDR      r5,[sp,#4]
        0x0800126a:    4162        bA      ADCS     r2,r2,r4
        0x0800126c:    0dac        ..      LSRS     r4,r5,#22
        0x0800126e:    02ad        ..      LSLS     r5,r5,#10
        0x08001270:    186d        m.      ADDS     r5,r5,r1
        0x08001272:    4154        TA      ADCS     r4,r4,r2
        0x08001274:    9a07        ..      LDR      r2,[sp,#0x1c]
        0x08001276:    0d91        ..      LSRS     r1,r2,#22
        0x08001278:    0292        ..      LSLS     r2,r2,#10
        0x0800127a:    1955        U.      ADDS     r5,r2,r5
        0x0800127c:    4161        aA      ADCS     r1,r1,r4
        0x0800127e:    9a02        ..      LDR      r2,[sp,#8]
        0x08001280:    4664        dF      MOV      r4,r12
        0x08001282:    4358        XC      MULS     r0,r3,r0
        0x08001284:    4354        TC      MULS     r4,r2,r4
        0x08001286:    9b06        ..      LDR      r3,[sp,#0x18]
        0x08001288:    9a05        ..      LDR      r2,[sp,#0x14]
        0x0800128a:    435a        ZC      MULS     r2,r3,r2
        0x0800128c:    1a12        ..      SUBS     r2,r2,r0
        0x0800128e:    1b13        ..      SUBS     r3,r2,r4
        0x08001290:    0e9a        ..      LSRS     r2,r3,#26
        0x08001292:    019b        ..      LSLS     r3,r3,#6
        0x08001294:    185b        [.      ADDS     r3,r3,r1
        0x08001296:    417a        zA      ADCS     r2,r2,r7
        0x08001298:    0b01        ..      LSRS     r1,r0,#12
        0x0800129a:    0500        ..      LSLS     r0,r0,#20
        0x0800129c:    18c3        ..      ADDS     r3,r0,r3
        0x0800129e:    4151        QA      ADCS     r1,r1,r2
        0x080012a0:    0a22        ".      LSRS     r2,r4,#8
        0x080012a2:    0620         .      LSLS     r0,r4,#24
        0x080012a4:    1944        D.      ADDS     r4,r0,r5
        0x080012a6:    415a        ZA      ADCS     r2,r2,r3
        0x080012a8:    429a        .B      CMP      r2,r3
        0x080012aa:    d200        ..      BCS      0x80012ae ; __aeabi_dmul + 358
        0x080012ac:    1c49        I.      ADDS     r1,r1,#1
        0x080012ae:    2001        .       MOVS     r0,#1
        0x080012b0:    0240        @.      LSLS     r0,r0,#9
        0x080012b2:    4281        .B      CMP      r1,r0
        0x080012b4:    d303        ..      BCC      0x80012be ; __aeabi_dmul + 374
        0x080012b6:    2315        .#      MOVS     r3,#0x15
        0x080012b8:    2602        .&      MOVS     r6,#2
        0x080012ba:    43f6        .C      MVNS     r6,r6
        0x080012bc:    e002        ..      B        0x80012c4 ; __aeabi_dmul + 380
        0x080012be:    2314        .#      MOVS     r3,#0x14
        0x080012c0:    2603        .&      MOVS     r6,#3
        0x080012c2:    43f6        .C      MVNS     r6,r6
        0x080012c4:    2020                MOVS     r0,#0x20
        0x080012c6:    1ac5        ..      SUBS     r5,r0,r3
        0x080012c8:    40a9        .@      LSLS     r1,r1,r5
        0x080012ca:    4617        .F      MOV      r7,r2
        0x080012cc:    40af        .@      LSLS     r7,r7,r5
        0x080012ce:    40da        .@      LSRS     r2,r2,r3
        0x080012d0:    430a        .C      ORRS     r2,r2,r1
        0x080012d2:    4620         F      MOV      r0,r4
        0x080012d4:    9903        ..      LDR      r1,[sp,#0xc]
        0x080012d6:    40d8        .@      LSRS     r0,r0,r3
        0x080012d8:    1409        ..      ASRS     r1,r1,#16
        0x080012da:    1873        s.      ADDS     r3,r6,r1
        0x080012dc:    0519        ..      LSLS     r1,r3,#20
        0x080012de:    1851        Q.      ADDS     r1,r2,r1
        0x080012e0:    9a03        ..      LDR      r2,[sp,#0xc]
        0x080012e2:    4338        8C      ORRS     r0,r0,r7
        0x080012e4:    07d2        ..      LSLS     r2,r2,#31
        0x080012e6:    4051        Q@      EORS     r1,r1,r2
        0x080012e8:    40ac        .@      LSLS     r4,r4,r5
        0x080012ea:    d009        ..      BEQ      0x8001300 ; __aeabi_dmul + 440
        0x080012ec:    2201        ."      MOVS     r2,#1
        0x080012ee:    4094        .@      LSLS     r4,r4,r2
        0x080012f0:    d306        ..      BCC      0x8001300 ; __aeabi_dmul + 440
        0x080012f2:    2200        ."      MOVS     r2,#0
        0x080012f4:    1c40        @.      ADDS     r0,r0,#1
        0x080012f6:    4151        QA      ADCS     r1,r1,r2
        0x080012f8:    2c00        .,      CMP      r4,#0
        0x080012fa:    d101        ..      BNE      0x8001300 ; __aeabi_dmul + 440
        0x080012fc:    0840        @.      LSRS     r0,r0,#1
        0x080012fe:    0040        @.      LSLS     r0,r0,#1
        0x08001300:    4a1e        .J      LDR      r2,[pc,#120] ; [0x800137c] = 0x7fe
        0x08001302:    4293        .B      CMP      r3,r2
        0x08001304:    d312        ..      BCC      0x800132c ; __aeabi_dmul + 484
        0x08001306:    2201        ."      MOVS     r2,#1
        0x08001308:    9803        ..      LDR      r0,[sp,#0xc]
        0x0800130a:    0692        ..      LSLS     r2,r2,#26
        0x0800130c:    4290        .B      CMP      r0,r2
        0x0800130e:    db07        ..      BLT      0x8001320 ; __aeabi_dmul + 472
        0x08001310:    2005        .       MOVS     r0,#5
        0x08001312:    0740        @.      LSLS     r0,r0,#29
        0x08001314:    1809        ..      ADDS     r1,r1,r0
        0x08001316:    481a        .H      LDR      r0,[pc,#104] ; [0x8001380] = 0x7fffffff
        0x08001318:    4301        .C      ORRS     r1,r1,r0
        0x0800131a:    12c0        ..      ASRS     r0,r0,#11
        0x0800131c:    4041        A@      EORS     r1,r1,r0
        0x0800131e:    e004        ..      B        0x800132a ; __aeabi_dmul + 482
        0x08001320:    2003        .       MOVS     r0,#3
        0x08001322:    0740        @.      LSLS     r0,r0,#29
        0x08001324:    1808        ..      ADDS     r0,r1,r0
        0x08001326:    0fc1        ..      LSRS     r1,r0,#31
        0x08001328:    07c9        ..      LSLS     r1,r1,#31
        0x0800132a:    2000        .       MOVS     r0,#0
        0x0800132c:    b009        ..      ADD      sp,sp,#0x24
        0x0800132e:    bdf0        ..      POP      {r4-r7,pc}
        0x08001330:    2000        .       MOVS     r0,#0
        0x08001332:    07f1        ..      LSLS     r1,r6,#31
        0x08001334:    e7fa        ..      B        0x800132c ; __aeabi_dmul + 484
        0x08001336:    1805        ..      ADDS     r5,r0,r0
        0x08001338:    460c        .F      MOV      r4,r1
        0x0800133a:    414c        LA      ADCS     r4,r4,r1
        0x0800133c:    4811        .H      LDR      r0,[pc,#68] ; [0x8001384] = 0xffe00000
        0x0800133e:    426d        mB      RSBS     r5,r5,#0
        0x08001340:    41a0        .A      SBCS     r0,r0,r4
        0x08001342:    d315        ..      BCC      0x8001370 ; __aeabi_dmul + 552
        0x08001344:    1894        ..      ADDS     r4,r2,r2
        0x08001346:    461a        .F      MOV      r2,r3
        0x08001348:    415a        ZA      ADCS     r2,r2,r3
        0x0800134a:    480e        .H      LDR      r0,[pc,#56] ; [0x8001384] = 0xffe00000
        0x0800134c:    4264        dB      RSBS     r4,r4,#0
        0x0800134e:    4190        .A      SBCS     r0,r0,r2
        0x08001350:    d30e        ..      BCC      0x8001370 ; __aeabi_dmul + 552
        0x08001352:    2001        .       MOVS     r0,#1
        0x08001354:    004a        J.      LSLS     r2,r1,#1
        0x08001356:    0540        @.      LSLS     r0,r0,#21
        0x08001358:    4282        .B      CMP      r2,r0
        0x0800135a:    d309        ..      BCC      0x8001370 ; __aeabi_dmul + 552
        0x0800135c:    005a        Z.      LSLS     r2,r3,#1
        0x0800135e:    4282        .B      CMP      r2,r0
        0x08001360:    d306        ..      BCC      0x8001370 ; __aeabi_dmul + 552
        0x08001362:    4059        Y@      EORS     r1,r1,r3
        0x08001364:    0fc9        ..      LSRS     r1,r1,#31
        0x08001366:    4a08        .J      LDR      r2,[pc,#32] ; [0x8001388] = 0x7ff00000
        0x08001368:    07c9        ..      LSLS     r1,r1,#31
        0x0800136a:    2000        .       MOVS     r0,#0
        0x0800136c:    4311        .C      ORRS     r1,r1,r2
        0x0800136e:    e7dd        ..      B        0x800132c ; __aeabi_dmul + 484
        0x08001370:    2000        .       MOVS     r0,#0
        0x08001372:    4906        .I      LDR      r1,[pc,#24] ; [0x800138c] = 0x7ff80000
        0x08001374:    e7da        ..      B        0x800132c ; __aeabi_dmul + 484
    $d
        0x08001376:    0000        ..      DCW    0
        0x08001378:    07ff0000    ....    DCD    134152192
        0x0800137c:    000007fe    ....    DCD    2046
        0x08001380:    7fffffff    ....    DCD    2147483647
        0x08001384:    ffe00000    ....    DCD    4292870144
        0x08001388:    7ff00000    ....    DCD    2146435072
        0x0800138c:    7ff80000    ....    DCD    2146959360
    $t
    .text
    __I$use$semihosting
    __use_no_semihosting_swi
        0x08001390:    4770        pG      BX       lr
    .text
    _printf_int_common
        0x08001392:    b5ff        ..      PUSH     {r0-r7,lr}
        0x08001394:    4604        .F      MOV      r4,r0
        0x08001396:    460d        .F      MOV      r5,r1
        0x08001398:    b081        ..      SUB      sp,sp,#4
        0x0800139a:    3024        $0      ADDS     r0,r0,#0x24
        0x0800139c:    9000        ..      STR      r0,[sp,#0]
        0x0800139e:    6821        !h      LDR      r1,[r4,#0]
        0x080013a0:    0688        ..      LSLS     r0,r1,#26
        0x080013a2:    d504        ..      BPL      0x80013ae ; _printf_int_common + 28
        0x080013a4:    2210        ."      MOVS     r2,#0x10
        0x080013a6:    69e0        .i      LDR      r0,[r4,#0x1c]
        0x080013a8:    4391        .C      BICS     r1,r1,r2
        0x080013aa:    6021        !`      STR      r1,[r4,#0]
        0x080013ac:    e000        ..      B        0x80013b0 ; _printf_int_common + 30
        0x080013ae:    2001        .       MOVS     r0,#1
        0x080013b0:    42a8        .B      CMP      r0,r5
        0x080013b2:    dd01        ..      BLE      0x80013b8 ; _printf_int_common + 38
        0x080013b4:    1b47        G.      SUBS     r7,r0,r5
        0x080013b6:    e000        ..      B        0x80013ba ; _printf_int_common + 40
        0x080013b8:    2700        .'      MOVS     r7,#0
        0x080013ba:    9804        ..      LDR      r0,[sp,#0x10]
        0x080013bc:    69a1        .i      LDR      r1,[r4,#0x18]
        0x080013be:    197a        z.      ADDS     r2,r7,r5
        0x080013c0:    1810        ..      ADDS     r0,r2,r0
        0x080013c2:    1a08        ..      SUBS     r0,r1,r0
        0x080013c4:    61a0        .a      STR      r0,[r4,#0x18]
        0x080013c6:    7820         x      LDRB     r0,[r4,#0]
        0x080013c8:    06c0        ..      LSLS     r0,r0,#27
        0x080013ca:    d402        ..      BMI      0x80013d2 ; _printf_int_common + 64
        0x080013cc:    4620         F      MOV      r0,r4
        0x080013ce:    46c0        .F      MOV      r8,r8
        0x080013d0:    46c0        .F      MOV      r8,r8
        0x080013d2:    2600        .&      MOVS     r6,#0
        0x080013d4:    e008        ..      B        0x80013e8 ; _printf_int_common + 86
        0x080013d6:    9803        ..      LDR      r0,[sp,#0xc]
        0x080013d8:    6862        bh      LDR      r2,[r4,#4]
        0x080013da:    68a1        .h      LDR      r1,[r4,#8]
        0x080013dc:    5d80        .]      LDRB     r0,[r0,r6]
        0x080013de:    4790        .G      BLX      r2
        0x080013e0:    6a20         j      LDR      r0,[r4,#0x20]
        0x080013e2:    1c40        @.      ADDS     r0,r0,#1
        0x080013e4:    1c76        v.      ADDS     r6,r6,#1
        0x080013e6:    6220         b      STR      r0,[r4,#0x20]
        0x080013e8:    9804        ..      LDR      r0,[sp,#0x10]
        0x080013ea:    4286        .B      CMP      r6,r0
        0x080013ec:    dbf3        ..      BLT      0x80013d6 ; _printf_int_common + 68
        0x080013ee:    7820         x      LDRB     r0,[r4,#0]
        0x080013f0:    06c0        ..      LSLS     r0,r0,#27
        0x080013f2:    d50a        ..      BPL      0x800140a ; _printf_int_common + 120
        0x080013f4:    4620         F      MOV      r0,r4
        0x080013f6:    46c0        .F      MOV      r8,r8
        0x080013f8:    46c0        .F      MOV      r8,r8
        0x080013fa:    e006        ..      B        0x800140a ; _printf_int_common + 120
        0x080013fc:    6862        bh      LDR      r2,[r4,#4]
        0x080013fe:    68a1        .h      LDR      r1,[r4,#8]
        0x08001400:    2030        0       MOVS     r0,#0x30
        0x08001402:    4790        .G      BLX      r2
        0x08001404:    6a20         j      LDR      r0,[r4,#0x20]
        0x08001406:    1c40        @.      ADDS     r0,r0,#1
        0x08001408:    6220         b      STR      r0,[r4,#0x20]
        0x0800140a:    4638        8F      MOV      r0,r7
        0x0800140c:    1e7f        ..      SUBS     r7,r7,#1
        0x0800140e:    2800        .(      CMP      r0,#0
        0x08001410:    dcf4        ..      BGT      0x80013fc ; _printf_int_common + 106
        0x08001412:    e007        ..      B        0x8001424 ; _printf_int_common + 146
        0x08001414:    9800        ..      LDR      r0,[sp,#0]
        0x08001416:    6862        bh      LDR      r2,[r4,#4]
        0x08001418:    68a1        .h      LDR      r1,[r4,#8]
        0x0800141a:    5d40        @]      LDRB     r0,[r0,r5]
        0x0800141c:    4790        .G      BLX      r2
        0x0800141e:    6a20         j      LDR      r0,[r4,#0x20]
        0x08001420:    1c40        @.      ADDS     r0,r0,#1
        0x08001422:    6220         b      STR      r0,[r4,#0x20]
        0x08001424:    4628        (F      MOV      r0,r5
        0x08001426:    1e6d        m.      SUBS     r5,r5,#1
        0x08001428:    2800        .(      CMP      r0,#0
        0x0800142a:    dcf3        ..      BGT      0x8001414 ; _printf_int_common + 130
        0x0800142c:    4620         F      MOV      r0,r4
        0x0800142e:    46c0        .F      MOV      r8,r8
        0x08001430:    46c0        .F      MOV      r8,r8
        0x08001432:    7820         x      LDRB     r0,[r4,#0]
        0x08001434:    0600        ..      LSLS     r0,r0,#24
        0x08001436:    d502        ..      BPL      0x800143e ; _printf_int_common + 172
        0x08001438:    2002        .       MOVS     r0,#2
        0x0800143a:    b005        ..      ADD      sp,sp,#0x14
        0x0800143c:    bdf0        ..      POP      {r4-r7,pc}
        0x0800143e:    2001        .       MOVS     r0,#1
        0x08001440:    e7fb        ..      B        0x800143a ; _printf_int_common + 168
    .text
    _printf_cs_common
        0x08001442:    b510        ..      PUSH     {r4,lr}
        0x08001444:    6943        Ci      LDR      r3,[r0,#0x14]
        0x08001446:    2b00        .+      CMP      r3,#0
        0x08001448:    d002        ..      BEQ      0x8001450 ; _printf_cs_common + 14
        0x0800144a:    46c0        .F      MOV      r8,r8
        0x0800144c:    46c0        .F      MOV      r8,r8
        0x0800144e:    e001        ..      B        0x8001454 ; _printf_cs_common + 18
        0x08001450:    f7fff856    ..V.    BL       _printf_str ; 0x8000500
        0x08001454:    2001        .       MOVS     r0,#1
        0x08001456:    bd10        ..      POP      {r4,pc}
    _printf_char
        0x08001458:    7812        .x      LDRB     r2,[r2,#0]
        0x0800145a:    4601        .F      MOV      r1,r0
        0x0800145c:    3124        $1      ADDS     r1,r1,#0x24
        0x0800145e:    700a        .p      STRB     r2,[r1,#0]
        0x08001460:    2200        ."      MOVS     r2,#0
        0x08001462:    704a        Jp      STRB     r2,[r1,#1]
        0x08001464:    2201        ."      MOVS     r2,#1
        0x08001466:    e7ec        ..      B        _printf_cs_common ; 0x8001442
    _printf_string
        0x08001468:    6811        .h      LDR      r1,[r2,#0]
        0x0800146a:    2200        ."      MOVS     r2,#0
        0x0800146c:    43d2        .C      MVNS     r2,r2
        0x0800146e:    e7e8        ..      B        _printf_cs_common ; 0x8001442
    .text
    _printf_char_file
        0x08001470:    4b08        .K      LDR      r3,[pc,#32] ; [0x8001494] = 0x15bb
        0x08001472:    b570        p.      PUSH     {r4-r6,lr}
        0x08001474:    460d        .F      MOV      r5,r1
        0x08001476:    447b        {D      ADD      r3,r3,pc
        0x08001478:    f000f827    ..'.    BL       _printf_char_common ; 0x80014ca
        0x0800147c:    4604        .F      MOV      r4,r0
        0x0800147e:    4628        (F      MOV      r0,r5
        0x08001480:    f001f812    ....    BL       ferror ; 0x80024a8
        0x08001484:    2800        .(      CMP      r0,#0
        0x08001486:    d002        ..      BEQ      0x800148e ; _printf_char_file + 30
        0x08001488:    2000        .       MOVS     r0,#0
        0x0800148a:    43c0        .C      MVNS     r0,r0
        0x0800148c:    bd70        p.      POP      {r4-r6,pc}
        0x0800148e:    4620         F      MOV      r0,r4
        0x08001490:    bd70        p.      POP      {r4-r6,pc}
    $d
        0x08001492:    0000        ..      DCW    0
        0x08001494:    000015bb    ....    DCD    5563
    $t
    .text
    __rt_udiv10
        0x08001498:    4601        .F      MOV      r1,r0
        0x0800149a:    0880        ..      LSRS     r0,r0,#2
        0x0800149c:    1a08        ..      SUBS     r0,r1,r0
        0x0800149e:    0902        ..      LSRS     r2,r0,#4
        0x080014a0:    1810        ..      ADDS     r0,r2,r0
        0x080014a2:    0a02        ..      LSRS     r2,r0,#8
        0x080014a4:    1810        ..      ADDS     r0,r2,r0
        0x080014a6:    0c02        ..      LSRS     r2,r0,#16
        0x080014a8:    1810        ..      ADDS     r0,r2,r0
        0x080014aa:    08c0        ..      LSRS     r0,r0,#3
        0x080014ac:    0082        ..      LSLS     r2,r0,#2
        0x080014ae:    1812        ..      ADDS     r2,r2,r0
        0x080014b0:    0052        R.      LSLS     r2,r2,#1
        0x080014b2:    1a89        ..      SUBS     r1,r1,r2
        0x080014b4:    e001        ..      B        0x80014ba ; __rt_udiv10 + 34
        0x080014b6:    1c40        @.      ADDS     r0,r0,#1
        0x080014b8:    390a        .9      SUBS     r1,r1,#0xa
        0x080014ba:    290a        .)      CMP      r1,#0xa
        0x080014bc:    d2fb        ..      BCS      0x80014b6 ; __rt_udiv10 + 30
        0x080014be:    4770        pG      BX       lr
    .text
    _printf_input_char
        0x080014c0:    6901        .i      LDR      r1,[r0,#0x10]
        0x080014c2:    1c4a        J.      ADDS     r2,r1,#1
        0x080014c4:    6102        .a      STR      r2,[r0,#0x10]
        0x080014c6:    7808        .x      LDRB     r0,[r1,#0]
        0x080014c8:    4770        pG      BX       lr
    _printf_char_common
        0x080014ca:    b500        ..      PUSH     {lr}
        0x080014cc:    b08f        ..      SUB      sp,sp,#0x3c
        0x080014ce:    9102        ..      STR      r1,[sp,#8]
        0x080014d0:    2100        .!      MOVS     r1,#0
        0x080014d2:    9105        ..      STR      r1,[sp,#0x14]
        0x080014d4:    4905        .I      LDR      r1,[pc,#20] ; [0x80014ec] = 0xffffffe5
        0x080014d6:    9301        ..      STR      r3,[sp,#4]
        0x080014d8:    4479        yD      ADD      r1,r1,pc
        0x080014da:    9103        ..      STR      r1,[sp,#0xc]
        0x080014dc:    4611        .F      MOV      r1,r2
        0x080014de:    9004        ..      STR      r0,[sp,#0x10]
        0x080014e0:    4668        hF      MOV      r0,sp
        0x080014e2:    f7feffd7    ....    BL       __printf ; 0x8000494
        0x080014e6:    b00f        ..      ADD      sp,sp,#0x3c
        0x080014e8:    bd00        ..      POP      {pc}
    $d
        0x080014ea:    0000        ..      DCW    0
        0x080014ec:    ffffffe5    ....    DCD    4294967269
    $t
    .text
    exit
        0x080014f0:    b510        ..      PUSH     {r4,lr}
        0x080014f2:    4604        .F      MOV      r4,r0
        0x080014f4:    46c0        .F      MOV      r8,r8
        0x080014f6:    46c0        .F      MOV      r8,r8
        0x080014f8:    4620         F      MOV      r0,r4
        0x080014fa:    f7fefebd    ....    BL       __rt_exit ; 0x8000278
        0x080014fe:    bd10        ..      POP      {r4,pc}
    .text
    __decompress
    __decompress0
        0x08001500:    b530        0.      PUSH     {r4,r5,lr}
        0x08001502:    188c        ..      ADDS     r4,r1,r2
        0x08001504:    7802        .x      LDRB     r2,[r0,#0]
        0x08001506:    1c40        @.      ADDS     r0,r0,#1
        0x08001508:    0713        ..      LSLS     r3,r2,#28
        0x0800150a:    0f1b        ..      LSRS     r3,r3,#28
        0x0800150c:    d101        ..      BNE      0x8001512 ; __decompress + 18
        0x0800150e:    7803        .x      LDRB     r3,[r0,#0]
        0x08001510:    1c40        @.      ADDS     r0,r0,#1
        0x08001512:    0912        ..      LSRS     r2,r2,#4
        0x08001514:    d106        ..      BNE      0x8001524 ; __decompress + 36
        0x08001516:    7802        .x      LDRB     r2,[r0,#0]
        0x08001518:    1c40        @.      ADDS     r0,r0,#1
        0x0800151a:    e003        ..      B        0x8001524 ; __decompress + 36
        0x0800151c:    7805        .x      LDRB     r5,[r0,#0]
        0x0800151e:    1c40        @.      ADDS     r0,r0,#1
        0x08001520:    700d        .p      STRB     r5,[r1,#0]
        0x08001522:    1c49        I.      ADDS     r1,r1,#1
        0x08001524:    1e5b        [.      SUBS     r3,r3,#1
        0x08001526:    d1f9        ..      BNE      0x800151c ; __decompress + 28
        0x08001528:    e001        ..      B        0x800152e ; __decompress + 46
        0x0800152a:    700b        .p      STRB     r3,[r1,#0]
        0x0800152c:    1c49        I.      ADDS     r1,r1,#1
        0x0800152e:    1e52        R.      SUBS     r2,r2,#1
        0x08001530:    d1fb        ..      BNE      0x800152a ; __decompress + 42
        0x08001532:    42a1        .B      CMP      r1,r4
        0x08001534:    d3e6        ..      BCC      0x8001504 ; __decompress + 4
        0x08001536:    2000        .       MOVS     r0,#0
        0x08001538:    bd30        0.      POP      {r4,r5,pc}
    $t.27
    AON_WDT_Handler
        0x0800153a:    4770        pG      BX       lr
    AUX_ADC_Handler
        0x0800153c:    b580        ..      PUSH     {r7,lr}
        0x0800153e:    f000fb51    ..Q.    BL       adc_aux_isr ; 0x8001be4
        0x08001542:    bd80        ..      POP      {r7,pc}
    DMA_Handler
        0x08001544:    4770        pG      BX       lr
    DUALTIMER_Handler
        0x08001546:    b580        ..      PUSH     {r7,lr}
        0x08001548:    f000ff46    ..F.    BL       dualtimer_hdl_proc ; 0x80023d8
        0x0800154c:    bd80        ..      POP      {r7,pc}
    GPIO0_Handler
        0x0800154e:    b580        ..      PUSH     {r7,lr}
        0x08001550:    2000        .       MOVS     r0,#0
        0x08001552:    f001fad5    ....    BL       gpio_irq_hdl ; 0x8002b00
        0x08001556:    bd80        ..      POP      {r7,pc}
    GPIO1_Handler
        0x08001558:    b580        ..      PUSH     {r7,lr}
        0x0800155a:    2001        .       MOVS     r0,#1
        0x0800155c:    f001fad0    ....    BL       gpio_irq_hdl ; 0x8002b00
        0x08001560:    bd80        ..      POP      {r7,pc}
    GPIO2_Handler
        0x08001562:    b580        ..      PUSH     {r7,lr}
        0x08001564:    2002        .       MOVS     r0,#2
        0x08001566:    f001facb    ....    BL       gpio_irq_hdl ; 0x8002b00
        0x0800156a:    bd80        ..      POP      {r7,pc}
    GPIO3_Handler
        0x0800156c:    b580        ..      PUSH     {r7,lr}
        0x0800156e:    2003        .       MOVS     r0,#3
        0x08001570:    f001fac6    ....    BL       gpio_irq_hdl ; 0x8002b00
        0x08001574:    bd80        ..      POP      {r7,pc}
    GPIO4_Handler
        0x08001576:    b580        ..      PUSH     {r7,lr}
        0x08001578:    2004        .       MOVS     r0,#4
        0x0800157a:    f001fac1    ....    BL       gpio_irq_hdl ; 0x8002b00
        0x0800157e:    bd80        ..      POP      {r7,pc}
    GPIO5_Handler
        0x08001580:    b580        ..      PUSH     {r7,lr}
        0x08001582:    2005        .       MOVS     r0,#5
        0x08001584:    f001fabc    ....    BL       gpio_irq_hdl ; 0x8002b00
        0x08001588:    bd80        ..      POP      {r7,pc}
    GPIO6_Handler
        0x0800158a:    b580        ..      PUSH     {r7,lr}
        0x0800158c:    2006        .       MOVS     r0,#6
        0x0800158e:    f001fab7    ....    BL       gpio_irq_hdl ; 0x8002b00
        0x08001592:    bd80        ..      POP      {r7,pc}
    GPIO_Handler
        0x08001594:    b580        ..      PUSH     {r7,lr}
        0x08001596:    f001fabb    ....    BL       gpio_isr ; 0x8002b10
        0x0800159a:    bd80        ..      POP      {r7,pc}
    I2C_Handler
        0x0800159c:    b580        ..      PUSH     {r7,lr}
        0x0800159e:    f003ff69    ..i.    BL       $Ven$TT$L$$i2c_isr ; 0x8005474
        0x080015a2:    bd80        ..      POP      {r7,pc}
    KEY_Handler
        0x080015a4:    b580        ..      PUSH     {r7,lr}
        0x080015a6:    f001ff57    ..W.    BL       key_isr ; 0x8003458
        0x080015aa:    bd80        ..      POP      {r7,pc}
    LOW_BAT_Handler
        0x080015ac:    b580        ..      PUSH     {r7,lr}
        0x080015ae:    f001ff5d    ..].    BL       lbd_isr ; 0x800346c
        0x080015b2:    bd80        ..      POP      {r7,pc}
    NMI_Handler
        0x080015b4:    4770        pG      BX       lr
    PendSV_Handler
        0x080015b6:    4770        pG      BX       lr
    RADAR_Handler
        0x080015b8:    b580        ..      PUSH     {r7,lr}
        0x080015ba:    f002ff45    ..E.    BL       radar_isr ; 0x8004448
        0x080015be:    bd80        ..      POP      {r7,pc}
    SPI0_Handler
        0x080015c0:    4770        pG      BX       lr
    SPI1_Handler
        0x080015c2:    4770        pG      BX       lr
    SVC_Handler
        0x080015c4:    4770        pG      BX       lr
    SysTick_Handler
        0x080015c6:    4770        pG      BX       lr
    SystemInit
        0x080015c8:    b580        ..      PUSH     {r7,lr}
        0x080015ca:    480c        .H      LDR      r0,[pc,#48] ; [0x80015fc] = 0xe000ed08
        0x080015cc:    490c        .I      LDR      r1,[pc,#48] ; [0x8001600] = 0x8000100
        0x080015ce:    6001        .`      STR      r1,[r0,#0]
        0x080015d0:    f002f9b2    ....    BL       pmu_version_id_get ; 0x8003938
        0x080015d4:    0901        ..      LSRS     r1,r0,#4
        0x080015d6:    0100        ..      LSLS     r0,r0,#4
        0x080015d8:    1840        @.      ADDS     r0,r0,r1
        0x080015da:    b2c0        ..      UXTB     r0,r0
        0x080015dc:    2803        .(      CMP      r0,#3
        0x080015de:    d801        ..      BHI      0x80015e4 ; SystemInit + 28
        0x080015e0:    f000feda    ....    BL       dcdc_vout_increase ; 0x8002398
        0x080015e4:    4807        .H      LDR      r0,[pc,#28] ; [0x8001604] = 0xe000e180
        0x080015e6:    211f        .!      MOVS     r1,#0x1f
        0x080015e8:    6001        .`      STR      r1,[r0,#0]
        0x080015ea:    f3bf8f4f    ..O.    DSB      
        0x080015ee:    f3bf8f6f    ..o.    ISB      
        0x080015f2:    b662        b.      CPSIE    i
        0x080015f4:    4804        .H      LDR      r0,[pc,#16] ; [0x8001608] = 0x20010608
        0x080015f6:    4905        .I      LDR      r1,[pc,#20] ; [0x800160c] = 0x5f5e100
        0x080015f8:    6001        .`      STR      r1,[r0,#0]
        0x080015fa:    bd80        ..      POP      {r7,pc}
    $d.3
    __arm_cp.1_0
        0x080015fc:    e000ed08    ....    DCD    3758157064
    __arm_cp.1_1
        0x08001600:    08000100    ....    DCD    134217984
    __arm_cp.1_2
        0x08001604:    e000e180    ....    DCD    3758154112
    __arm_cp.1_3
        0x08001608:    20010608    ...     DCD    536937992
    __arm_cp.1_4
        0x0800160c:    05f5e100    ....    DCD    100000000
    $t.4
    TIMER0_Handler
        0x08001610:    b580        ..      PUSH     {r7,lr}
        0x08001612:    2000        .       MOVS     r0,#0
        0x08001614:    f003fae0    ....    BL       timer_isr ; 0x8004bd8
        0x08001618:    bd80        ..      POP      {r7,pc}
    TIMER1_Handler
        0x0800161a:    b580        ..      PUSH     {r7,lr}
        0x0800161c:    2001        .       MOVS     r0,#1
        0x0800161e:    f003fadb    ....    BL       timer_isr ; 0x8004bd8
        0x08001622:    bd80        ..      POP      {r7,pc}
    TIMER2_Handler
        0x08001624:    b580        ..      PUSH     {r7,lr}
        0x08001626:    2002        .       MOVS     r0,#2
        0x08001628:    f003fad6    ....    BL       timer_isr ; 0x8004bd8
        0x0800162c:    bd80        ..      POP      {r7,pc}
    TIMER3_Handler
        0x0800162e:    b580        ..      PUSH     {r7,lr}
        0x08001630:    2003        .       MOVS     r0,#3
        0x08001632:    f003fad1    ....    BL       timer_isr ; 0x8004bd8
        0x08001636:    bd80        ..      POP      {r7,pc}
    UART0_Handler
        0x08001638:    b580        ..      PUSH     {r7,lr}
        0x0800163a:    2000        .       MOVS     r0,#0
        0x0800163c:    f003fb32    ..2.    BL       uart_isr ; 0x8004ca4
        0x08001640:    bd80        ..      POP      {r7,pc}
    UART1_Handler
        0x08001642:    b580        ..      PUSH     {r7,lr}
        0x08001644:    2001        .       MOVS     r0,#1
        0x08001646:    f003fb2d    ..-.    BL       uart_isr ; 0x8004ca4
        0x0800164a:    bd80        ..      POP      {r7,pc}
    UART2_Handler
        0x0800164c:    b580        ..      PUSH     {r7,lr}
        0x0800164e:    2002        .       MOVS     r0,#2
        0x08001650:    f003fb28    ..(.    BL       uart_isr ; 0x8004ca4
        0x08001654:    bd80        ..      POP      {r7,pc}
    _sys_exit
        0x08001656:    e7fe        ..      B        _sys_exit ; 0x8001656
    _to_float
        0x08001658:    b5f0        ..      PUSH     {r4-r7,lr}
        0x0800165a:    b093        ..      SUB      sp,sp,#0x4c
        0x0800165c:    0d54        T.      LSRS     r4,r2,#21
        0x0800165e:    02d9        ..      LSLS     r1,r3,#11
        0x08001660:    1909        ..      ADDS     r1,r1,r4
        0x08001662:    2401        .$      MOVS     r4,#1
        0x08001664:    940a        ..      STR      r4,[sp,#0x28]
        0x08001666:    07e6        ..      LSLS     r6,r4,#31
        0x08001668:    910f        ..      STR      r1,[sp,#0x3c]
        0x0800166a:    43b1        .C      BICS     r1,r1,r6
        0x0800166c:    02d2        ..      LSLS     r2,r2,#11
        0x0800166e:    9207        ..      STR      r2,[sp,#0x1c]
        0x08001670:    005a        Z.      LSLS     r2,r3,#1
        0x08001672:    0d55        U.      LSRS     r5,r2,#21
        0x08001674:    9c18        ..      LDR      r4,[sp,#0x60]
        0x08001676:    4af9        .J      LDR      r2,[pc,#996] ; [0x8001a5c] = 0x7ff
        0x08001678:    4295        .B      CMP      r5,r2
        0x0800167a:    d10e        ..      BNE      0x800169a ; _to_float + 66
        0x0800167c:    2b00        .+      CMP      r3,#0
        0x0800167e:    4605        .F      MOV      r5,r0
        0x08001680:    d502        ..      BPL      0x8001688 ; _to_float + 48
        0x08001682:    222d        -"      MOVS     r2,#0x2d
        0x08001684:    7002        .p      STRB     r2,[r0,#0]
        0x08001686:    1c45        E.      ADDS     r5,r0,#1
        0x08001688:    9a07        ..      LDR      r2,[sp,#0x1c]
        0x0800168a:    430a        .C      ORRS     r2,r2,r1
        0x0800168c:    3c41        A<      SUBS     r4,r4,#0x41
        0x0800168e:    2a00        .*      CMP      r2,#0
        0x08001690:    d016        ..      BEQ      0x80016c0 ; _to_float + 104
        0x08001692:    2c19        .,      CMP      r4,#0x19
        0x08001694:    d821        !.      BHI      0x80016da ; _to_float + 130
        0x08001696:    2141        A!      MOVS     r1,#0x41
        0x08001698:    e020         .      B        0x80016dc ; _to_float + 132
        0x0800169a:    462f        /F      MOV      r7,r5
        0x0800169c:    9408        ..      STR      r4,[sp,#0x20]
        0x0800169e:    2c46        F,      CMP      r4,#0x46
        0x080016a0:    d101        ..      BNE      0x80016a6 ; _to_float + 78
        0x080016a2:    2266        f"      MOVS     r2,#0x66
        0x080016a4:    9208        ..      STR      r2,[sp,#0x20]
        0x080016a6:    9a07        ..      LDR      r2,[sp,#0x1c]
        0x080016a8:    433a        :C      ORRS     r2,r2,r7
        0x080016aa:    430a        .C      ORRS     r2,r2,r1
        0x080016ac:    d00d        ..      BEQ      0x80016ca ; _to_float + 114
        0x080016ae:    49ec        .I      LDR      r1,[pc,#944] ; [0x8001a60] = 0xfffffc02
        0x080016b0:    187f        ..      ADDS     r7,r7,r1
        0x080016b2:    990f        ..      LDR      r1,[sp,#0x3c]
        0x080016b4:    4331        1C      ORRS     r1,r1,r6
        0x080016b6:    910f        ..      STR      r1,[sp,#0x3c]
        0x080016b8:    2b00        .+      CMP      r3,#0
        0x080016ba:    d41c        ..      BMI      0x80016f6 ; _to_float + 158
        0x080016bc:    9b0f        ..      LDR      r3,[sp,#0x3c]
        0x080016be:    e005        ..      B        0x80016cc ; _to_float + 116
        0x080016c0:    2c19        .,      CMP      r4,#0x19
        0x080016c2:    d900        ..      BLS      0x80016c6 ; _to_float + 110
        0x080016c4:    e1c4        ..      B        0x8001a50 ; _to_float + 1016
        0x080016c6:    2246        F"      MOVS     r2,#0x46
        0x080016c8:    e1c3        ..      B        0x8001a52 ; _to_float + 1018
        0x080016ca:    460b        .F      MOV      r3,r1
        0x080016cc:    463e        >F      MOV      r6,r7
        0x080016ce:    9a08        ..      LDR      r2,[sp,#0x20]
        0x080016d0:    991a        ..      LDR      r1,[sp,#0x68]
        0x080016d2:    2900        .)      CMP      r1,#0
        0x080016d4:    d009        ..      BEQ      0x80016ea ; _to_float + 146
        0x080016d6:    212b        +!      MOVS     r1,#0x2b
        0x080016d8:    e011        ..      B        0x80016fe ; _to_float + 166
        0x080016da:    2161        a!      MOVS     r1,#0x61
        0x080016dc:    2c19        .,      CMP      r4,#0x19
        0x080016de:    d801        ..      BHI      0x80016e4 ; _to_float + 140
        0x080016e0:    234e        N#      MOVS     r3,#0x4e
        0x080016e2:    e000        ..      B        0x80016e6 ; _to_float + 142
        0x080016e4:    236e        n#      MOVS     r3,#0x6e
        0x080016e6:    461a        .F      MOV      r2,r3
        0x080016e8:    e223        #.      B        0x8001b32 ; 0x8001b32
        0x080016ea:    991b        ..      LDR      r1,[sp,#0x6c]
        0x080016ec:    2900        .)      CMP      r1,#0
        0x080016ee:    d100        ..      BNE      0x80016f2 ; _to_float + 154
        0x080016f0:    e228        (.      B        0x8001b44 ; 0x8001b44
        0x080016f2:    2120         !      MOVS     r1,#0x20
        0x080016f4:    e003        ..      B        0x80016fe ; _to_float + 166
        0x080016f6:    212d        -!      MOVS     r1,#0x2d
        0x080016f8:    9b0f        ..      LDR      r3,[sp,#0x3c]
        0x080016fa:    463e        >F      MOV      r6,r7
        0x080016fc:    9a08        ..      LDR      r2,[sp,#0x20]
        0x080016fe:    7001        .p      STRB     r1,[r0,#0]
        0x08001700:    1c41        A.      ADDS     r1,r0,#1
        0x08001702:    9103        ..      STR      r1,[sp,#0xc]
        0x08001704:    9208        ..      STR      r2,[sp,#0x20]
        0x08001706:    9004        ..      STR      r0,[sp,#0x10]
        0x08001708:    2100        .!      MOVS     r1,#0
        0x0800170a:    43c8        .C      MVNS     r0,r1
        0x0800170c:    9011        ..      STR      r0,[sp,#0x44]
        0x0800170e:    2004        .       MOVS     r0,#4
        0x08001710:    43c0        .C      MVNS     r0,r0
        0x08001712:    9012        ..      STR      r0,[sp,#0x48]
        0x08001714:    2002        .       MOVS     r0,#2
        0x08001716:    43c0        .C      MVNS     r0,r0
        0x08001718:    9009        ..      STR      r0,[sp,#0x24]
        0x0800171a:    4286        .B      CMP      r6,r0
        0x0800171c:    dc3a        :.      BGT      0x8001794 ; _to_float + 316
        0x0800171e:    2100        .!      MOVS     r1,#0
        0x08001720:    43cc        .C      MVNS     r4,r1
        0x08001722:    4dd0        .M      LDR      r5,[pc,#832] ; [0x8001a64] = 0x33333332
        0x08001724:    9f07        ..      LDR      r7,[sp,#0x1c]
        0x08001726:    9410        ..      STR      r4,[sp,#0x40]
        0x08001728:    910c        ..      STR      r1,[sp,#0x30]
        0x0800172a:    1be0        ..      SUBS     r0,r4,r7
        0x0800172c:    4628        (F      MOV      r0,r5
        0x0800172e:    4198        .A      SBCS     r0,r0,r3
        0x08001730:    d20a        ..      BCS      0x8001748 ; _to_float + 240
        0x08001732:    2001        .       MOVS     r0,#1
        0x08001734:    4038        8@      ANDS     r0,r0,r7
        0x08001736:    0879        y.      LSRS     r1,r7,#1
        0x08001738:    07da        ..      LSLS     r2,r3,#31
        0x0800173a:    1889        ..      ADDS     r1,r1,r2
        0x0800173c:    085a        Z.      LSRS     r2,r3,#1
        0x0800173e:    2300        .#      MOVS     r3,#0
        0x08001740:    1847        G.      ADDS     r7,r0,r1
        0x08001742:    4153        SA      ADCS     r3,r3,r2
        0x08001744:    1c76        v.      ADDS     r6,r6,#1
        0x08001746:    e7f0        ..      B        0x800172a ; _to_float + 210
        0x08001748:    2205        ."      MOVS     r2,#5
        0x0800174a:    2400        .$      MOVS     r4,#0
        0x0800174c:    4638        8F      MOV      r0,r7
        0x0800174e:    4619        .F      MOV      r1,r3
        0x08001750:    4623        #F      MOV      r3,r4
        0x08001752:    f7fefdf1    ....    BL       __aeabi_lmul ; 0x8000338
        0x08001756:    460b        .F      MOV      r3,r1
        0x08001758:    9a12        ..      LDR      r2,[sp,#0x48]
        0x0800175a:    1d15        ..      ADDS     r5,r2,#4
        0x0800175c:    9911        ..      LDR      r1,[sp,#0x44]
        0x0800175e:    4161        aA      ADCS     r1,r1,r4
        0x08001760:    1c76        v.      ADDS     r6,r6,#1
        0x08001762:    4607        .F      MOV      r7,r0
        0x08001764:    1a28        (.      SUBS     r0,r5,r0
        0x08001766:    4199        .A      SBCS     r1,r1,r3
        0x08001768:    da0c        ..      BGE      0x8001784 ; _to_float + 300
        0x0800176a:    9d11        ..      LDR      r5,[sp,#0x44]
        0x0800176c:    1d10        ..      ADDS     r0,r2,#4
        0x0800176e:    4629        )F      MOV      r1,r5
        0x08001770:    4161        aA      ADCS     r1,r1,r4
        0x08001772:    0ffa        ..      LSRS     r2,r7,#31
        0x08001774:    005b        [.      LSLS     r3,r3,#1
        0x08001776:    189b        ..      ADDS     r3,r3,r2
        0x08001778:    9a12        ..      LDR      r2,[sp,#0x48]
        0x0800177a:    1e76        v.      SUBS     r6,r6,#1
        0x0800177c:    007f        ..      LSLS     r7,r7,#1
        0x0800177e:    1bc0        ..      SUBS     r0,r0,r7
        0x08001780:    4199        .A      SBCS     r1,r1,r3
        0x08001782:    dbf3        ..      BLT      0x800176c ; _to_float + 276
        0x08001784:    990c        ..      LDR      r1,[sp,#0x30]
        0x08001786:    1e49        I.      SUBS     r1,r1,#1
        0x08001788:    9809        ..      LDR      r0,[sp,#0x24]
        0x0800178a:    4286        .B      CMP      r6,r0
        0x0800178c:    9c10        ..      LDR      r4,[sp,#0x40]
        0x0800178e:    4dee        .M      LDR      r5,[pc,#952] ; [0x8001b48] = 0x33333332
        0x08001790:    ddca        ..      BLE      0x8001728 ; _to_float + 208
        0x08001792:    e000        ..      B        0x8001796 ; _to_float + 318
        0x08001794:    9f07        ..      LDR      r7,[sp,#0x1c]
        0x08001796:    2e01        ..      CMP      r6,#1
        0x08001798:    db40        @.      BLT      0x800181c ; _to_float + 452
        0x0800179a:    48ec        .H      LDR      r0,[pc,#944] ; [0x8001b4c] = 0x800741f
        0x0800179c:    960d        ..      STR      r6,[sp,#0x34]
        0x0800179e:    910c        ..      STR      r1,[sp,#0x30]
        0x080017a0:    2500        .%      MOVS     r5,#0
        0x080017a2:    1cbe        ..      ADDS     r6,r7,#2
        0x080017a4:    416b        kA      ADCS     r3,r3,r5
        0x080017a6:    462f        /F      MOV      r7,r5
        0x080017a8:    462c        ,F      MOV      r4,r5
        0x080017aa:    930f        ..      STR      r3,[sp,#0x3c]
        0x080017ac:    5d42        B]      LDRB     r2,[r0,r5]
        0x080017ae:    920e        ..      STR      r2,[sp,#0x38]
        0x080017b0:    4630        0F      MOV      r0,r6
        0x080017b2:    4619        .F      MOV      r1,r3
        0x080017b4:    f7fefdaf    ....    BL       __aeabi_llsr ; 0x8000316
        0x080017b8:    2105        .!      MOVS     r1,#5
        0x080017ba:    f7feffeb    ....    BL       __aeabi_uidiv ; 0x8000794
        0x080017be:    2100        .!      MOVS     r1,#0
        0x080017c0:    9110        ..      STR      r1,[sp,#0x40]
        0x080017c2:    9a0e        ..      LDR      r2,[sp,#0x38]
        0x080017c4:    f7fefd97    ....    BL       __aeabi_llsl ; 0x80002f6
        0x080017c8:    19c7        ..      ADDS     r7,r0,r7
        0x080017ca:    414c        LA      ADCS     r4,r4,r1
        0x080017cc:    9a12        ..      LDR      r2,[sp,#0x48]
        0x080017ce:    9b11        ..      LDR      r3,[sp,#0x44]
        0x080017d0:    f7fefdb2    ....    BL       __aeabi_lmul ; 0x8000338
        0x080017d4:    9b0f        ..      LDR      r3,[sp,#0x3c]
        0x080017d6:    1986        ..      ADDS     r6,r0,r6
        0x080017d8:    48dc        .H      LDR      r0,[pc,#880] ; [0x8001b4c] = 0x800741f
        0x080017da:    414b        KA      ADCS     r3,r3,r1
        0x080017dc:    1c6d        m.      ADDS     r5,r5,#1
        0x080017de:    2d03        .-      CMP      r5,#3
        0x080017e0:    d1e3        ..      BNE      0x80017aa ; _to_float + 338
        0x080017e2:    9a11        ..      LDR      r2,[sp,#0x44]
        0x080017e4:    9e0d        ..      LDR      r6,[sp,#0x34]
        0x080017e6:    4620         F      MOV      r0,r4
        0x080017e8:    463d        =F      MOV      r5,r7
        0x080017ea:    9912        ..      LDR      r1,[sp,#0x48]
        0x080017ec:    1d09        ..      ADDS     r1,r1,#4
        0x080017ee:    910f        ..      STR      r1,[sp,#0x3c]
        0x080017f0:    4611        .F      MOV      r1,r2
        0x080017f2:    4617        .F      MOV      r7,r2
        0x080017f4:    9a10        ..      LDR      r2,[sp,#0x40]
        0x080017f6:    4151        QA      ADCS     r1,r1,r2
        0x080017f8:    0fea        ..      LSRS     r2,r5,#31
        0x080017fa:    0063        c.      LSLS     r3,r4,#1
        0x080017fc:    189c        ..      ADDS     r4,r3,r2
        0x080017fe:    463a        :F      MOV      r2,r7
        0x08001800:    4603        .F      MOV      r3,r0
        0x08001802:    006f        o.      LSLS     r7,r5,#1
        0x08001804:    1e76        v.      SUBS     r6,r6,#1
        0x08001806:    980f        ..      LDR      r0,[sp,#0x3c]
        0x08001808:    1b40        @.      SUBS     r0,r0,r5
        0x0800180a:    4199        .A      SBCS     r1,r1,r3
        0x0800180c:    dbeb        ..      BLT      0x80017e6 ; _to_float + 398
        0x0800180e:    990c        ..      LDR      r1,[sp,#0x30]
        0x08001810:    1c49        I.      ADDS     r1,r1,#1
        0x08001812:    1c70        p.      ADDS     r0,r6,#1
        0x08001814:    2801        .(      CMP      r0,#1
        0x08001816:    462f        /F      MOV      r7,r5
        0x08001818:    48cc        .H      LDR      r0,[pc,#816] ; [0x8001b4c] = 0x800741f
        0x0800181a:    dcbf        ..      BGT      0x800179c ; _to_float + 324
        0x0800181c:    910c        ..      STR      r1,[sp,#0x30]
        0x0800181e:    9d1c        ..      LDR      r5,[sp,#0x70]
        0x08001820:    9819        ..      LDR      r0,[sp,#0x64]
        0x08001822:    9006        ..      STR      r0,[sp,#0x18]
        0x08001824:    1f30        0.      SUBS     r0,r6,#4
        0x08001826:    461e        .F      MOV      r6,r3
        0x08001828:    9b0a        ..      LDR      r3,[sp,#0x28]
        0x0800182a:    0879        y.      LSRS     r1,r7,#1
        0x0800182c:    401f        .@      ANDS     r7,r7,r3
        0x0800182e:    07f2        ..      LSLS     r2,r6,#31
        0x08001830:    1889        ..      ADDS     r1,r1,r2
        0x08001832:    0876        v.      LSRS     r6,r6,#1
        0x08001834:    2400        .$      MOVS     r4,#0
        0x08001836:    187f        ..      ADDS     r7,r7,r1
        0x08001838:    4166        fA      ADCS     r6,r6,r4
        0x0800183a:    1c40        @.      ADDS     r0,r0,#1
        0x0800183c:    d3f5        ..      BCC      0x800182a ; _to_float + 466
        0x0800183e:    960f        ..      STR      r6,[sp,#0x3c]
        0x08001840:    2d00        .-      CMP      r5,#0
        0x08001842:    9908        ..      LDR      r1,[sp,#0x20]
        0x08001844:    d500        ..      BPL      0x8001848 ; _to_float + 496
        0x08001846:    2506        .%      MOVS     r5,#6
        0x08001848:    2220         "      MOVS     r2,#0x20
        0x0800184a:    4608        .F      MOV      r0,r1
        0x0800184c:    4390        .C      BICS     r0,r0,r2
        0x0800184e:    2847        G(      CMP      r0,#0x47
        0x08001850:    d103        ..      BNE      0x800185a ; _to_float + 514
        0x08001852:    2967        g)      CMP      r1,#0x67
        0x08001854:    d003        ..      BEQ      0x800185e ; _to_float + 518
        0x08001856:    2145        E!      MOVS     r1,#0x45
        0x08001858:    e002        ..      B        0x8001860 ; _to_float + 520
        0x0800185a:    1c68        h.      ADDS     r0,r5,#1
        0x0800185c:    e014        ..      B        0x8001888 ; _to_float + 560
        0x0800185e:    2165        e!      MOVS     r1,#0x65
        0x08001860:    9e0c        ..      LDR      r6,[sp,#0x30]
        0x08001862:    1c68        h.      ADDS     r0,r5,#1
        0x08001864:    900b        ..      STR      r0,[sp,#0x2c]
        0x08001866:    4286        .B      CMP      r6,r0
        0x08001868:    4608        .F      MOV      r0,r1
        0x0800186a:    dc00        ..      BGT      0x800186e ; _to_float + 534
        0x0800186c:    2066        f       MOVS     r0,#0x66
        0x0800186e:    9c09        ..      LDR      r4,[sp,#0x24]
        0x08001870:    42a6        .B      CMP      r6,r4
        0x08001872:    db00        ..      BLT      0x8001876 ; _to_float + 542
        0x08001874:    4601        .F      MOV      r1,r0
        0x08001876:    2d00        .-      CMP      r5,#0
        0x08001878:    4618        .F      MOV      r0,r3
        0x0800187a:    dc00        ..      BGT      0x800187e ; _to_float + 550
        0x0800187c:    2000        .       MOVS     r0,#0
        0x0800187e:    9e06        ..      LDR      r6,[sp,#0x18]
        0x08001880:    4274        tB      RSBS     r4,r6,#0
        0x08001882:    4174        tA      ADCS     r4,r4,r6
        0x08001884:    4004        .@      ANDS     r4,r4,r0
        0x08001886:    980b        ..      LDR      r0,[sp,#0x2c]
        0x08001888:    2966        f)      CMP      r1,#0x66
        0x0800188a:    d104        ..      BNE      0x8001896 ; _to_float + 574
        0x0800188c:    980c        ..      LDR      r0,[sp,#0x30]
        0x0800188e:    1946        F.      ADDS     r6,r0,r5
        0x08001890:    17f0        ..      ASRS     r0,r6,#31
        0x08001892:    4386        .C      BICS     r6,r6,r0
        0x08001894:    4630        0F      MOV      r0,r6
        0x08001896:    462e        .F      MOV      r6,r5
        0x08001898:    9707        ..      STR      r7,[sp,#0x1c]
        0x0800189a:    2810        .(      CMP      r0,#0x10
        0x0800189c:    db00        ..      BLT      0x80018a0 ; _to_float + 584
        0x0800189e:    2010        .       MOVS     r0,#0x10
        0x080018a0:    06dd        ..      LSLS     r5,r3,#27
        0x080018a2:    2700        .'      MOVS     r7,#0
        0x080018a4:    2800        .(      CMP      r0,#0
        0x080018a6:    9709        ..      STR      r7,[sp,#0x24]
        0x080018a8:    9108        ..      STR      r1,[sp,#0x20]
        0x080018aa:    9201        ..      STR      r2,[sp,#4]
        0x080018ac:    9402        ..      STR      r4,[sp,#8]
        0x080018ae:    9605        ..      STR      r6,[sp,#0x14]
        0x080018b0:    d033        3.      BEQ      0x800191a ; _to_float + 706
        0x080018b2:    900b        ..      STR      r0,[sp,#0x2c]
        0x080018b4:    4aa5        .J      LDR      r2,[pc,#660] ; [0x8001b4c] = 0x800741f
        0x080018b6:    4638        8F      MOV      r0,r7
        0x080018b8:    1c87        ..      ADDS     r7,r0,#2
        0x080018ba:    9809        ..      LDR      r0,[sp,#0x24]
        0x080018bc:    4145        EA      ADCS     r5,r5,r0
        0x080018be:    4604        .F      MOV      r4,r0
        0x080018c0:    4606        .F      MOV      r6,r0
        0x080018c2:    9010        ..      STR      r0,[sp,#0x40]
        0x080018c4:    5d12        .]      LDRB     r2,[r2,r4]
        0x080018c6:    920e        ..      STR      r2,[sp,#0x38]
        0x080018c8:    4638        8F      MOV      r0,r7
        0x080018ca:    4629        )F      MOV      r1,r5
        0x080018cc:    f7fefd23    ..#.    BL       __aeabi_llsr ; 0x8000316
        0x080018d0:    2105        .!      MOVS     r1,#5
        0x080018d2:    f7feff5f    .._.    BL       __aeabi_uidiv ; 0x8000794
        0x080018d6:    2100        .!      MOVS     r1,#0
        0x080018d8:    910d        ..      STR      r1,[sp,#0x34]
        0x080018da:    9a0e        ..      LDR      r2,[sp,#0x38]
        0x080018dc:    f7fefd0b    ....    BL       __aeabi_llsl ; 0x80002f6
        0x080018e0:    1986        ..      ADDS     r6,r0,r6
        0x080018e2:    9a10        ..      LDR      r2,[sp,#0x40]
        0x080018e4:    414a        JA      ADCS     r2,r2,r1
        0x080018e6:    9210        ..      STR      r2,[sp,#0x40]
        0x080018e8:    9a12        ..      LDR      r2,[sp,#0x48]
        0x080018ea:    9b11        ..      LDR      r3,[sp,#0x44]
        0x080018ec:    f7fefd24    ..$.    BL       __aeabi_lmul ; 0x8000338
        0x080018f0:    4a96        .J      LDR      r2,[pc,#600] ; [0x8001b4c] = 0x800741f
        0x080018f2:    19c7        ..      ADDS     r7,r0,r7
        0x080018f4:    414d        MA      ADCS     r5,r5,r1
        0x080018f6:    1c64        d.      ADDS     r4,r4,#1
        0x080018f8:    2c03        .,      CMP      r4,#3
        0x080018fa:    d1e3        ..      BNE      0x80018c4 ; _to_float + 620
        0x080018fc:    0870        p.      LSRS     r0,r6,#1
        0x080018fe:    9b0a        ..      LDR      r3,[sp,#0x28]
        0x08001900:    401e        .@      ANDS     r6,r6,r3
        0x08001902:    9c10        ..      LDR      r4,[sp,#0x40]
        0x08001904:    07e1        ..      LSLS     r1,r4,#31
        0x08001906:    1840        @.      ADDS     r0,r0,r1
        0x08001908:    0865        e.      LSRS     r5,r4,#1
        0x0800190a:    1830        0.      ADDS     r0,r6,r0
        0x0800190c:    990d        ..      LDR      r1,[sp,#0x34]
        0x0800190e:    414d        MA      ADCS     r5,r5,r1
        0x08001910:    990b        ..      LDR      r1,[sp,#0x2c]
        0x08001912:    1e49        I.      SUBS     r1,r1,#1
        0x08001914:    910b        ..      STR      r1,[sp,#0x2c]
        0x08001916:    d1cf        ..      BNE      0x80018b8 ; _to_float + 608
        0x08001918:    e000        ..      B        0x800191c ; _to_float + 708
        0x0800191a:    4638        8F      MOV      r0,r7
        0x0800191c:    43d9        .C      MVNS     r1,r3
        0x0800191e:    4a8c        .J      LDR      r2,[pc,#560] ; [0x8001b50] = 0xfffffff
        0x08001920:    910e        ..      STR      r1,[sp,#0x38]
        0x08001922:    1c89        ..      ADDS     r1,r1,#2
        0x08001924:    9b09        ..      LDR      r3,[sp,#0x24]
        0x08001926:    4153        SA      ADCS     r3,r3,r2
        0x08001928:    9a07        ..      LDR      r2,[sp,#0x1c]
        0x0800192a:    1880        ..      ADDS     r0,r0,r2
        0x0800192c:    9a0f        ..      LDR      r2,[sp,#0x3c]
        0x0800192e:    4155        UA      ADCS     r5,r5,r2
        0x08001930:    1a41        A.      SUBS     r1,r0,r1
        0x08001932:    4629        )F      MOV      r1,r5
        0x08001934:    4199        .A      SBCS     r1,r1,r3
        0x08001936:    d202        ..      BCS      0x800193e ; _to_float + 742
        0x08001938:    9512        ..      STR      r5,[sp,#0x48]
        0x0800193a:    9e0c        ..      LDR      r6,[sp,#0x30]
        0x0800193c:    e02d        -.      B        0x800199a ; _to_float + 834
        0x0800193e:    2700        .'      MOVS     r7,#0
        0x08001940:    1c84        ..      ADDS     r4,r0,#2
        0x08001942:    417d        }A      ADCS     r5,r5,r7
        0x08001944:    463e        >F      MOV      r6,r7
        0x08001946:    9710        ..      STR      r7,[sp,#0x40]
        0x08001948:    4880        .H      LDR      r0,[pc,#512] ; [0x8001b4c] = 0x800741f
        0x0800194a:    5dc2        .]      LDRB     r2,[r0,r7]
        0x0800194c:    920f        ..      STR      r2,[sp,#0x3c]
        0x0800194e:    4620         F      MOV      r0,r4
        0x08001950:    4629        )F      MOV      r1,r5
        0x08001952:    f7fefce0    ....    BL       __aeabi_llsr ; 0x8000316
        0x08001956:    2105        .!      MOVS     r1,#5
        0x08001958:    f7feff1c    ....    BL       __aeabi_uidiv ; 0x8000794
        0x0800195c:    2100        .!      MOVS     r1,#0
        0x0800195e:    910d        ..      STR      r1,[sp,#0x34]
        0x08001960:    9a0f        ..      LDR      r2,[sp,#0x3c]
        0x08001962:    f7fefcc8    ....    BL       __aeabi_llsl ; 0x80002f6
        0x08001966:    1986        ..      ADDS     r6,r0,r6
        0x08001968:    9a10        ..      LDR      r2,[sp,#0x40]
        0x0800196a:    414a        JA      ADCS     r2,r2,r1
        0x0800196c:    9210        ..      STR      r2,[sp,#0x40]
        0x0800196e:    9a12        ..      LDR      r2,[sp,#0x48]
        0x08001970:    9b11        ..      LDR      r3,[sp,#0x44]
        0x08001972:    f7fefce1    ....    BL       __aeabi_lmul ; 0x8000338
        0x08001976:    1904        ..      ADDS     r4,r0,r4
        0x08001978:    414d        MA      ADCS     r5,r5,r1
        0x0800197a:    1c7f        ..      ADDS     r7,r7,#1
        0x0800197c:    2f03        ./      CMP      r7,#3
        0x0800197e:    d1e3        ..      BNE      0x8001948 ; _to_float + 752
        0x08001980:    9a0a        ..      LDR      r2,[sp,#0x28]
        0x08001982:    4032        2@      ANDS     r2,r2,r6
        0x08001984:    0870        p.      LSRS     r0,r6,#1
        0x08001986:    9e10        ..      LDR      r6,[sp,#0x40]
        0x08001988:    07f1        ..      LSLS     r1,r6,#31
        0x0800198a:    1840        @.      ADDS     r0,r0,r1
        0x0800198c:    0871        q.      LSRS     r1,r6,#1
        0x0800198e:    1810        ..      ADDS     r0,r2,r0
        0x08001990:    9a0d        ..      LDR      r2,[sp,#0x34]
        0x08001992:    4151        QA      ADCS     r1,r1,r2
        0x08001994:    9112        ..      STR      r1,[sp,#0x48]
        0x08001996:    9e0c        ..      LDR      r6,[sp,#0x30]
        0x08001998:    1c76        v.      ADDS     r6,r6,#1
        0x0800199a:    9c08        ..      LDR      r4,[sp,#0x20]
        0x0800199c:    2c66        f,      CMP      r4,#0x66
        0x0800199e:    9d05        ..      LDR      r5,[sp,#0x14]
        0x080019a0:    d121        !.      BNE      0x80019e6 ; _to_float + 910
        0x080019a2:    2e01        ..      CMP      r6,#1
        0x080019a4:    9b03        ..      LDR      r3,[sp,#0xc]
        0x080019a6:    db5f        _.      BLT      0x8001a68 ; 0x8001a68
        0x080019a8:    1c75        u.      ADDS     r5,r6,#1
        0x080019aa:    2410        .$      MOVS     r4,#0x10
        0x080019ac:    9e12        ..      LDR      r6,[sp,#0x48]
        0x080019ae:    2c01        .,      CMP      r4,#1
        0x080019b0:    db0f        ..      BLT      0x80019d2 ; _to_float + 890
        0x080019b2:    220a        ."      MOVS     r2,#0xa
        0x080019b4:    461f        .F      MOV      r7,r3
        0x080019b6:    2300        .#      MOVS     r3,#0
        0x080019b8:    4631        1F      MOV      r1,r6
        0x080019ba:    f7fefcbd    ....    BL       __aeabi_lmul ; 0x8000338
        0x080019be:    463b        ;F      MOV      r3,r7
        0x080019c0:    460e        .F      MOV      r6,r1
        0x080019c2:    990e        ..      LDR      r1,[sp,#0x38]
        0x080019c4:    4008        .@      ANDS     r0,r0,r1
        0x080019c6:    0f31        1.      LSRS     r1,r6,#28
        0x080019c8:    4a61        aJ      LDR      r2,[pc,#388] ; [0x8001b50] = 0xfffffff
        0x080019ca:    4016        .@      ANDS     r6,r6,r2
        0x080019cc:    3130        01      ADDS     r1,r1,#0x30
        0x080019ce:    1e64        d.      SUBS     r4,r4,#1
        0x080019d0:    e000        ..      B        0x80019d4 ; _to_float + 892
        0x080019d2:    2130        0!      MOVS     r1,#0x30
        0x080019d4:    7019        .p      STRB     r1,[r3,#0]
        0x080019d6:    1e6d        m.      SUBS     r5,r5,#1
        0x080019d8:    1c5b        [.      ADDS     r3,r3,#1
        0x080019da:    2d01        .-      CMP      r5,#1
        0x080019dc:    dce7        ..      BGT      0x80019ae ; _to_float + 854
        0x080019de:    9612        ..      STR      r6,[sp,#0x48]
        0x080019e0:    2600        .&      MOVS     r6,#0
        0x080019e2:    9d05        ..      LDR      r5,[sp,#0x14]
        0x080019e4:    e044        D.      B        0x8001a70 ; 0x8001a70
        0x080019e6:    220a        ."      MOVS     r2,#0xa
        0x080019e8:    2300        .#      MOVS     r3,#0
        0x080019ea:    9912        ..      LDR      r1,[sp,#0x48]
        0x080019ec:    f7fefca4    ....    BL       __aeabi_lmul ; 0x8000338
        0x080019f0:    0f0a        ..      LSRS     r2,r1,#28
        0x080019f2:    3230        02      ADDS     r2,r2,#0x30
        0x080019f4:    9b03        ..      LDR      r3,[sp,#0xc]
        0x080019f6:    701a        .p      STRB     r2,[r3,#0]
        0x080019f8:    2a30        0*      CMP      r2,#0x30
        0x080019fa:    d000        ..      BEQ      0x80019fe ; _to_float + 934
        0x080019fc:    1e76        v.      SUBS     r6,r6,#1
        0x080019fe:    9a06        ..      LDR      r2,[sp,#0x18]
        0x08001a00:    2a00        .*      CMP      r2,#0
        0x08001a02:    d103        ..      BNE      0x8001a0c ; _to_float + 948
        0x08001a04:    2d01        .-      CMP      r5,#1
        0x08001a06:    da01        ..      BGE      0x8001a0c ; _to_float + 948
        0x08001a08:    1c5b        [.      ADDS     r3,r3,#1
        0x08001a0a:    e002        ..      B        0x8001a12 ; _to_float + 954
        0x08001a0c:    222e        ."      MOVS     r2,#0x2e
        0x08001a0e:    705a        Zp      STRB     r2,[r3,#1]
        0x08001a10:    1c9b        ..      ADDS     r3,r3,#2
        0x08001a12:    2d01        .-      CMP      r5,#1
        0x08001a14:    db57        W.      BLT      0x8001ac6 ; 0x8001ac6
        0x08001a16:    4a4e        NJ      LDR      r2,[pc,#312] ; [0x8001b50] = 0xfffffff
        0x08001a18:    4011        .@      ANDS     r1,r1,r2
        0x08001a1a:    9a0e        ..      LDR      r2,[sp,#0x38]
        0x08001a1c:    4010        .@      ANDS     r0,r0,r2
        0x08001a1e:    1c6c        l.      ADDS     r4,r5,#1
        0x08001a20:    250f        .%      MOVS     r5,#0xf
        0x08001a22:    2d01        .-      CMP      r5,#1
        0x08001a24:    db0d        ..      BLT      0x8001a42 ; _to_float + 1002
        0x08001a26:    220a        ."      MOVS     r2,#0xa
        0x08001a28:    461f        .F      MOV      r7,r3
        0x08001a2a:    2300        .#      MOVS     r3,#0
        0x08001a2c:    f7fefc84    ....    BL       __aeabi_lmul ; 0x8000338
        0x08001a30:    463b        ;F      MOV      r3,r7
        0x08001a32:    9a0e        ..      LDR      r2,[sp,#0x38]
        0x08001a34:    4010        .@      ANDS     r0,r0,r2
        0x08001a36:    0f0a        ..      LSRS     r2,r1,#28
        0x08001a38:    4f45        EO      LDR      r7,[pc,#276] ; [0x8001b50] = 0xfffffff
        0x08001a3a:    4039        9@      ANDS     r1,r1,r7
        0x08001a3c:    3230        02      ADDS     r2,r2,#0x30
        0x08001a3e:    1e6d        m.      SUBS     r5,r5,#1
        0x08001a40:    e000        ..      B        0x8001a44 ; _to_float + 1004
        0x08001a42:    2230        0"      MOVS     r2,#0x30
        0x08001a44:    701a        .p      STRB     r2,[r3,#0]
        0x08001a46:    1e64        d.      SUBS     r4,r4,#1
        0x08001a48:    1c5b        [.      ADDS     r3,r3,#1
        0x08001a4a:    2c01        .,      CMP      r4,#1
        0x08001a4c:    dce9        ..      BGT      0x8001a22 ; _to_float + 970
        0x08001a4e:    e03a        :.      B        0x8001ac6 ; 0x8001ac6
        0x08001a50:    2266        f"      MOVS     r2,#0x66
        0x08001a52:    2c19        .,      CMP      r4,#0x19
        0x08001a54:    d867        g.      BHI      0x8001b26 ; 0x8001b26
        0x08001a56:    214e        N!      MOVS     r1,#0x4e
        0x08001a58:    e066        f.      B        0x8001b28 ; 0x8001b28
        0x08001a5a:    46c0        .F      MOV      r8,r8
    $d.1
    __arm_cp.0_5
        0x08001a5c:    000007ff    ....    DCD    2047
    __arm_cp.0_6
        0x08001a60:    fffffc02    ....    DCD    4294966274
        0x08001a64:    33333332    2333    DCD    858993458
    $t.2
        0x08001a68:    2130        0!      MOVS     r1,#0x30
        0x08001a6a:    7019        .p      STRB     r1,[r3,#0]
        0x08001a6c:    1c5b        [.      ADDS     r3,r3,#1
        0x08001a6e:    2410        .$      MOVS     r4,#0x10
        0x08001a70:    9906        ..      LDR      r1,[sp,#0x18]
        0x08001a72:    2900        .)      CMP      r1,#0
        0x08001a74:    d101        ..      BNE      0x8001a7a ; 0x8001a7a
        0x08001a76:    2d01        .-      CMP      r5,#1
        0x08001a78:    db02        ..      BLT      0x8001a80 ; 0x8001a80
        0x08001a7a:    212e        .!      MOVS     r1,#0x2e
        0x08001a7c:    7019        .p      STRB     r1,[r3,#0]
        0x08001a7e:    1c5b        [.      ADDS     r3,r3,#1
        0x08001a80:    2d01        .-      CMP      r5,#1
        0x08001a82:    db20         .      BLT      0x8001ac6 ; 0x8001ac6
        0x08001a84:    1c6d        m.      ADDS     r5,r5,#1
        0x08001a86:    2e00        ..      CMP      r6,#0
        0x08001a88:    d412        ..      BMI      0x8001ab0 ; 0x8001ab0
        0x08001a8a:    2c01        .,      CMP      r4,#1
        0x08001a8c:    db14        ..      BLT      0x8001ab8 ; 0x8001ab8
        0x08001a8e:    220a        ."      MOVS     r2,#0xa
        0x08001a90:    461f        .F      MOV      r7,r3
        0x08001a92:    2300        .#      MOVS     r3,#0
        0x08001a94:    9912        ..      LDR      r1,[sp,#0x48]
        0x08001a96:    f7fefc4f    ..O.    BL       __aeabi_lmul ; 0x8000338
        0x08001a9a:    463b        ;F      MOV      r3,r7
        0x08001a9c:    460e        .F      MOV      r6,r1
        0x08001a9e:    990e        ..      LDR      r1,[sp,#0x38]
        0x08001aa0:    4008        .@      ANDS     r0,r0,r1
        0x08001aa2:    0f31        1.      LSRS     r1,r6,#28
        0x08001aa4:    4a2a        *J      LDR      r2,[pc,#168] ; [0x8001b50] = 0xfffffff
        0x08001aa6:    4016        .@      ANDS     r6,r6,r2
        0x08001aa8:    9612        ..      STR      r6,[sp,#0x48]
        0x08001aaa:    3130        01      ADDS     r1,r1,#0x30
        0x08001aac:    1e64        d.      SUBS     r4,r4,#1
        0x08001aae:    e004        ..      B        0x8001aba ; 0x8001aba
        0x08001ab0:    2130        0!      MOVS     r1,#0x30
        0x08001ab2:    7019        .p      STRB     r1,[r3,#0]
        0x08001ab4:    1c76        v.      ADDS     r6,r6,#1
        0x08001ab6:    e002        ..      B        0x8001abe ; 0x8001abe
        0x08001ab8:    2130        0!      MOVS     r1,#0x30
        0x08001aba:    7019        .p      STRB     r1,[r3,#0]
        0x08001abc:    2600        .&      MOVS     r6,#0
        0x08001abe:    1e6d        m.      SUBS     r5,r5,#1
        0x08001ac0:    1c5b        [.      ADDS     r3,r3,#1
        0x08001ac2:    2d01        .-      CMP      r5,#1
        0x08001ac4:    dcdf        ..      BGT      0x8001a86 ; 0x8001a86
        0x08001ac6:    9802        ..      LDR      r0,[sp,#8]
        0x08001ac8:    2800        .(      CMP      r0,#0
        0x08001aca:    d00b        ..      BEQ      0x8001ae4 ; 0x8001ae4
        0x08001acc:    2000        .       MOVS     r0,#0
        0x08001ace:    43c0        .C      MVNS     r0,r0
        0x08001ad0:    5c19        .\      LDRB     r1,[r3,r0]
        0x08001ad2:    181b        ..      ADDS     r3,r3,r0
        0x08001ad4:    2930        0)      CMP      r1,#0x30
        0x08001ad6:    d0fb        ..      BEQ      0x8001ad0 ; 0x8001ad0
        0x08001ad8:    292e        .)      CMP      r1,#0x2e
        0x08001ada:    9901        ..      LDR      r1,[sp,#4]
        0x08001adc:    9a08        ..      LDR      r2,[sp,#0x20]
        0x08001ade:    d003        ..      BEQ      0x8001ae8 ; 0x8001ae8
        0x08001ae0:    1c5b        [.      ADDS     r3,r3,#1
        0x08001ae2:    e001        ..      B        0x8001ae8 ; 0x8001ae8
        0x08001ae4:    9901        ..      LDR      r1,[sp,#4]
        0x08001ae6:    9a08        ..      LDR      r2,[sp,#0x20]
        0x08001ae8:    4610        .F      MOV      r0,r2
        0x08001aea:    4388        .C      BICS     r0,r0,r1
        0x08001aec:    2845        E(      CMP      r0,#0x45
        0x08001aee:    d118        ..      BNE      0x8001b22 ; 0x8001b22
        0x08001af0:    701a        .p      STRB     r2,[r3,#0]
        0x08001af2:    2e00        ..      CMP      r6,#0
        0x08001af4:    d401        ..      BMI      0x8001afa ; 0x8001afa
        0x08001af6:    202b        +       MOVS     r0,#0x2b
        0x08001af8:    e000        ..      B        0x8001afc ; 0x8001afc
        0x08001afa:    202d        -       MOVS     r0,#0x2d
        0x08001afc:    7058        Xp      STRB     r0,[r3,#1]
        0x08001afe:    17f0        ..      ASRS     r0,r6,#31
        0x08001b00:    1834        4.      ADDS     r4,r6,r0
        0x08001b02:    4044        D@      EORS     r4,r4,r0
        0x08001b04:    250a        .%      MOVS     r5,#0xa
        0x08001b06:    4620         F      MOV      r0,r4
        0x08001b08:    4629        )F      MOV      r1,r5
        0x08001b0a:    461f        .F      MOV      r7,r3
        0x08001b0c:    f7fefe42    ..B.    BL       __aeabi_uidiv ; 0x8000794
        0x08001b10:    463b        ;F      MOV      r3,r7
        0x08001b12:    4345        EC      MULS     r5,r0,r5
        0x08001b14:    3030        00      ADDS     r0,r0,#0x30
        0x08001b16:    70b8        .p      STRB     r0,[r7,#2]
        0x08001b18:    1b60        `.      SUBS     r0,r4,r5
        0x08001b1a:    2130        0!      MOVS     r1,#0x30
        0x08001b1c:    4301        .C      ORRS     r1,r1,r0
        0x08001b1e:    70f9        .p      STRB     r1,[r7,#3]
        0x08001b20:    1d3b        ;.      ADDS     r3,r7,#4
        0x08001b22:    9804        ..      LDR      r0,[sp,#0x10]
        0x08001b24:    e009        ..      B        0x8001b3a ; 0x8001b3a
        0x08001b26:    216e        n!      MOVS     r1,#0x6e
        0x08001b28:    2c19        .,      CMP      r4,#0x19
        0x08001b2a:    d801        ..      BHI      0x8001b30 ; 0x8001b30
        0x08001b2c:    2349        I#      MOVS     r3,#0x49
        0x08001b2e:    e000        ..      B        0x8001b32 ; 0x8001b32
        0x08001b30:    2369        i#      MOVS     r3,#0x69
        0x08001b32:    70aa        .p      STRB     r2,[r5,#2]
        0x08001b34:    7069        ip      STRB     r1,[r5,#1]
        0x08001b36:    702b        +p      STRB     r3,[r5,#0]
        0x08001b38:    1ceb        ..      ADDS     r3,r5,#3
        0x08001b3a:    2100        .!      MOVS     r1,#0
        0x08001b3c:    7019        .p      STRB     r1,[r3,#0]
        0x08001b3e:    1a18        ..      SUBS     r0,r3,r0
        0x08001b40:    b013        ..      ADD      sp,sp,#0x4c
        0x08001b42:    bdf0        ..      POP      {r4-r7,pc}
        0x08001b44:    4601        .F      MOV      r1,r0
        0x08001b46:    e5dc        ..      B        0x8001702 ; _to_float + 170
    $d.3
    __arm_cp.0_2
        0x08001b48:    33333332    2333    DCD    858993458
    __arm_cp.0_3
        0x08001b4c:    0800741f    .t..    DCD    134247455
    __arm_cp.0_4
        0x08001b50:    0fffffff    ....    DCD    268435455
    $t.19
    _to_x
        0x08001b54:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08001b56:    b087        ..      SUB      sp,sp,#0x1c
        0x08001b58:    461e        .F      MOV      r6,r3
        0x08001b5a:    9003        ..      STR      r0,[sp,#0xc]
        0x08001b5c:    2700        .'      MOVS     r7,#0
        0x08001b5e:    980d        ..      LDR      r0,[sp,#0x34]
        0x08001b60:    9000        ..      STR      r0,[sp,#0]
        0x08001b62:    9d0c        ..      LDR      r5,[sp,#0x30]
        0x08001b64:    463c        <F      MOV      r4,r7
        0x08001b66:    9702        ..      STR      r7,[sp,#8]
        0x08001b68:    9501        ..      STR      r5,[sp,#4]
        0x08001b6a:    9206        ..      STR      r2,[sp,#0x18]
        0x08001b6c:    4610        .F      MOV      r0,r2
        0x08001b6e:    4631        1F      MOV      r1,r6
        0x08001b70:    462a        *F      MOV      r2,r5
        0x08001b72:    463b        ;F      MOV      r3,r7
        0x08001b74:    f7fefbf8    ....    BL       __aeabi_uldivmod ; 0x8000368
        0x08001b78:    9004        ..      STR      r0,[sp,#0x10]
        0x08001b7a:    9105        ..      STR      r1,[sp,#0x14]
        0x08001b7c:    462a        *F      MOV      r2,r5
        0x08001b7e:    463b        ;F      MOV      r3,r7
        0x08001b80:    f7fefbda    ....    BL       __aeabi_lmul ; 0x8000338
        0x08001b84:    9a06        ..      LDR      r2,[sp,#0x18]
        0x08001b86:    1a10        ..      SUBS     r0,r2,r0
        0x08001b88:    2809        .(      CMP      r0,#9
        0x08001b8a:    dd00        ..      BLE      0x8001b8e ; _to_x + 58
        0x08001b8c:    3027        '0      ADDS     r0,r0,#0x27
        0x08001b8e:    9f02        ..      LDR      r7,[sp,#8]
        0x08001b90:    9d01        ..      LDR      r5,[sp,#4]
        0x08001b92:    9b04        ..      LDR      r3,[sp,#0x10]
        0x08001b94:    3030        00      ADDS     r0,r0,#0x30
        0x08001b96:    9903        ..      LDR      r1,[sp,#0xc]
        0x08001b98:    5508        .U      STRB     r0,[r1,r4]
        0x08001b9a:    1c64        d.      ADDS     r4,r4,#1
        0x08001b9c:    1b50        P.      SUBS     r0,r2,r5
        0x08001b9e:    41be        .A      SBCS     r6,r6,r7
        0x08001ba0:    461a        .F      MOV      r2,r3
        0x08001ba2:    9e05        ..      LDR      r6,[sp,#0x14]
        0x08001ba4:    d2e1        ..      BCS      0x8001b6a ; _to_x + 22
        0x08001ba6:    9f03        ..      LDR      r7,[sp,#0xc]
        0x08001ba8:    193e        >.      ADDS     r6,r7,r4
        0x08001baa:    9800        ..      LDR      r0,[sp,#0]
        0x08001bac:    4284        .B      CMP      r4,r0
        0x08001bae:    da08        ..      BGE      0x8001bc2 ; _to_x + 110
        0x08001bb0:    9800        ..      LDR      r0,[sp,#0]
        0x08001bb2:    1b05        ..      SUBS     r5,r0,r4
        0x08001bb4:    2230        0"      MOVS     r2,#0x30
        0x08001bb6:    4630        0F      MOV      r0,r6
        0x08001bb8:    4629        )F      MOV      r1,r5
        0x08001bba:    f7fefdc1    ....    BL       __aeabi_memset ; 0x8000740
        0x08001bbe:    1976        v.      ADDS     r6,r6,r5
        0x08001bc0:    9c00        ..      LDR      r4,[sp,#0]
        0x08001bc2:    2100        .!      MOVS     r1,#0
        0x08001bc4:    7031        1p      STRB     r1,[r6,#0]
        0x08001bc6:    1e70        p.      SUBS     r0,r6,#1
        0x08001bc8:    42b8        .B      CMP      r0,r7
        0x08001bca:    d908        ..      BLS      0x8001bde ; _to_x + 138
        0x08001bcc:    43c9        .C      MVNS     r1,r1
        0x08001bce:    7802        .x      LDRB     r2,[r0,#0]
        0x08001bd0:    783b        ;x      LDRB     r3,[r7,#0]
        0x08001bd2:    7003        .p      STRB     r3,[r0,#0]
        0x08001bd4:    703a        :p      STRB     r2,[r7,#0]
        0x08001bd6:    1840        @.      ADDS     r0,r0,r1
        0x08001bd8:    1c7f        ..      ADDS     r7,r7,#1
        0x08001bda:    42b8        .B      CMP      r0,r7
        0x08001bdc:    d8f7        ..      BHI      0x8001bce ; _to_x + 122
        0x08001bde:    4620         F      MOV      r0,r4
        0x08001be0:    b007        ..      ADD      sp,sp,#0x1c
        0x08001be2:    bdf0        ..      POP      {r4-r7,pc}
    adc_aux_isr
        0x08001be4:    b580        ..      PUSH     {r7,lr}
        0x08001be6:    4807        .H      LDR      r0,[pc,#28] ; [0x8001c04] = 0x40103834
        0x08001be8:    7841        Ax      LDRB     r1,[r0,#1]
        0x08001bea:    06c9        ..      LSLS     r1,r1,#27
        0x08001bec:    d509        ..      BPL      0x8001c02 ; adc_aux_isr + 30
        0x08001bee:    7842        Bx      LDRB     r2,[r0,#1]
        0x08001bf0:    4905        .I      LDR      r1,[pc,#20] ; [0x8001c08] = 0x200107e0
        0x08001bf2:    6809        .h      LDR      r1,[r1,#0]
        0x08001bf4:    7800        .x      LDRB     r0,[r0,#0]
        0x08001bf6:    2900        .)      CMP      r1,#0
        0x08001bf8:    d003        ..      BEQ      0x8001c02 ; adc_aux_isr + 30
        0x08001bfa:    0712        ..      LSLS     r2,r2,#28
        0x08001bfc:    0d12        ..      LSRS     r2,r2,#20
        0x08001bfe:    1810        ..      ADDS     r0,r2,r0
        0x08001c00:    4788        .G      BLX      r1
        0x08001c02:    bd80        ..      POP      {r7,pc}
    $d.15
    __arm_cp.7_0
        0x08001c04:    40103834    48.@    DCD    1074804788
    __arm_cp.7_1
        0x08001c08:    200107e0    ...     DCD    536938464
    $t.2
    adc_rdat_end_isr
        0x08001c0c:    4803        .H      LDR      r0,[pc,#12] ; [0x8001c1c] = 0x200107d6
        0x08001c0e:    2102        .!      MOVS     r1,#2
        0x08001c10:    8001        ..      STRH     r1,[r0,#0]
        0x08001c12:    4770        pG      BX       lr
    adc_rdat_half_isr
        0x08001c14:    4801        .H      LDR      r0,[pc,#4] ; [0x8001c1c] = 0x200107d6
        0x08001c16:    2101        .!      MOVS     r1,#1
        0x08001c18:    8001        ..      STRH     r1,[r0,#0]
        0x08001c1a:    4770        pG      BX       lr
    $d.5
    __arm_cp.2_0
        0x08001c1c:    200107d6    ...     DCD    536938454
    $t.0
    at_malloc_init_pool
        0x08001c20:    b570        p.      PUSH     {r4-r6,lr}
        0x08001c22:    4604        .F      MOV      r4,r0
        0x08001c24:    2000        .       MOVS     r0,#0
        0x08001c26:    2c07        .,      CMP      r4,#7
        0x08001c28:    d901        ..      BLS      0x8001c2e ; at_malloc_init_pool + 14
        0x08001c2a:    43c0        .C      MVNS     r0,r0
        0x08001c2c:    bd70        p.      POP      {r4-r6,pc}
        0x08001c2e:    9d04        ..      LDR      r5,[sp,#0x10]
        0x08001c30:    2614        .&      MOVS     r6,#0x14
        0x08001c32:    4366        fC      MULS     r6,r4,r6
        0x08001c34:    4c25        %L      LDR      r4,[pc,#148] ; [0x8001ccc] = 0x20010900
        0x08001c36:    51a2        .Q      STR      r2,[r4,r6]
        0x08001c38:    18ca        ..      ADDS     r2,r1,r3
        0x08001c3a:    19a4        ..      ADDS     r4,r4,r6
        0x08001c3c:    6061        a`      STR      r1,[r4,#4]
        0x08001c3e:    60a2        .`      STR      r2,[r4,#8]
        0x08001c40:    60e1        .`      STR      r1,[r4,#0xc]
        0x08001c42:    6123        #a      STR      r3,[r4,#0x10]
        0x08001c44:    2d00        .-      CMP      r5,#0
        0x08001c46:    d009        ..      BEQ      0x8001c5c ; at_malloc_init_pool + 60
        0x08001c48:    220c        ."      MOVS     r2,#0xc
        0x08001c4a:    2000        .       MOVS     r0,#0
        0x08001c4c:    4c20         L      LDR      r4,[pc,#128] ; [0x8001cd0] = 0xf0f0
        0x08001c4e:    3b18        .;      SUBS     r3,r3,#0x18
        0x08001c50:    c111        ..      STM      r1!,{r0,r4}
        0x08001c52:    3908        .9      SUBS     r1,r1,#8
        0x08001c54:    460d        .F      MOV      r5,r1
        0x08001c56:    3508        .5      ADDS     r5,r5,#8
        0x08001c58:    c51c        ..      STM      r5!,{r2-r4}
        0x08001c5a:    6148        Ha      STR      r0,[r1,#0x14]
        0x08001c5c:    bd70        p.      POP      {r4-r6,pc}
        0x08001c5e:    46c0        .F      MOV      r8,r8
    at_malloc_pool
        0x08001c60:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x08001c62:    2400        .$      MOVS     r4,#0
        0x08001c64:    2807        .(      CMP      r0,#7
        0x08001c66:    d828        (.      BHI      0x8001cba ; at_malloc_pool + 90
        0x08001c68:    2214        ."      MOVS     r2,#0x14
        0x08001c6a:    4342        BC      MULS     r2,r0,r2
        0x08001c6c:    4817        .H      LDR      r0,[pc,#92] ; [0x8001ccc] = 0x20010900
        0x08001c6e:    1880        ..      ADDS     r0,r0,r2
        0x08001c70:    68c2        .h      LDR      r2,[r0,#0xc]
        0x08001c72:    2a00        .*      CMP      r2,#0
        0x08001c74:    d021        !.      BEQ      0x8001cba ; at_malloc_pool + 90
        0x08001c76:    290c        .)      CMP      r1,#0xc
        0x08001c78:    dc00        ..      BGT      0x8001c7c ; at_malloc_pool + 28
        0x08001c7a:    210c        .!      MOVS     r1,#0xc
        0x08001c7c:    1ccb        ..      ADDS     r3,r1,#3
        0x08001c7e:    2003        .       MOVS     r0,#3
        0x08001c80:    4383        .C      BICS     r3,r3,r0
        0x08001c82:    6815        .h      LDR      r5,[r2,#0]
        0x08001c84:    429d        .B      CMP      r5,r3
        0x08001c86:    4611        .F      MOV      r1,r2
        0x08001c88:    4610        .F      MOV      r0,r2
        0x08001c8a:    da08        ..      BGE      0x8001c9e ; at_malloc_pool + 62
        0x08001c8c:    4610        .F      MOV      r0,r2
        0x08001c8e:    4601        .F      MOV      r1,r0
        0x08001c90:    6880        .h      LDR      r0,[r0,#8]
        0x08001c92:    2800        .(      CMP      r0,#0
        0x08001c94:    d011        ..      BEQ      0x8001cba ; at_malloc_pool + 90
        0x08001c96:    5885        .X      LDR      r5,[r0,r2]
        0x08001c98:    1880        ..      ADDS     r0,r0,r2
        0x08001c9a:    429d        .B      CMP      r5,r3
        0x08001c9c:    dbf7        ..      BLT      0x8001c8e ; at_malloc_pool + 46
        0x08001c9e:    461c        .F      MOV      r4,r3
        0x08001ca0:    340c        .4      ADDS     r4,r4,#0xc
        0x08001ca2:    42a5        .B      CMP      r5,r4
        0x08001ca4:    dd0b        ..      BLE      0x8001cbe ; at_malloc_pool + 94
        0x08001ca6:    1b2d        -.      SUBS     r5,r5,r4
        0x08001ca8:    5025        %P      STR      r5,[r4,r0]
        0x08001caa:    1824        $.      ADDS     r4,r4,r0
        0x08001cac:    4d08        .M      LDR      r5,[pc,#32] ; [0x8001cd0] = 0xf0f0
        0x08001cae:    6065        e`      STR      r5,[r4,#4]
        0x08001cb0:    6885        .h      LDR      r5,[r0,#8]
        0x08001cb2:    60a5        .`      STR      r5,[r4,#8]
        0x08001cb4:    6003        .`      STR      r3,[r0,#0]
        0x08001cb6:    1aa2        ..      SUBS     r2,r4,r2
        0x08001cb8:    e002        ..      B        0x8001cc0 ; at_malloc_pool + 96
        0x08001cba:    4620         F      MOV      r0,r4
        0x08001cbc:    bdb0        ..      POP      {r4,r5,r7,pc}
        0x08001cbe:    6882        .h      LDR      r2,[r0,#8]
        0x08001cc0:    608a        .`      STR      r2,[r1,#8]
        0x08001cc2:    4904        .I      LDR      r1,[pc,#16] ; [0x8001cd4] = 0xf1f1
        0x08001cc4:    6041        A`      STR      r1,[r0,#4]
        0x08001cc6:    300c        .0      ADDS     r0,r0,#0xc
        0x08001cc8:    bdb0        ..      POP      {r4,r5,r7,pc}
        0x08001cca:    46c0        .F      MOV      r8,r8
    $d.3
    __arm_cp.1_0
        0x08001ccc:    20010900    ...     DCD    536938752
    __arm_cp.1_1
        0x08001cd0:    0000f0f0    ....    DCD    61680
    __arm_cp.1_2
        0x08001cd4:    0000f1f1    ....    DCD    61937
    $t.8
    cfar_abs_threshold_cfg
        0x08001cd8:    4901        .I      LDR      r1,[pc,#4] ; [0x8001ce0] = 0x40010028
        0x08001cda:    6008        .`      STR      r0,[r1,#0]
        0x08001cdc:    4770        pG      BX       lr
        0x08001cde:    46c0        .F      MOV      r8,r8
    $d.9
    __arm_cp.4_0
        0x08001ce0:    40010028    (..@    DCD    1073807400
    $t.10
    cfar_det_bmap_addr_cfg
        0x08001ce4:    b510        ..      PUSH     {r4,lr}
        0x08001ce6:    2303        .#      MOVS     r3,#3
        0x08001ce8:    079c        ..      LSLS     r4,r3,#30
        0x08001cea:    0380        ..      LSLS     r0,r0,#14
        0x08001cec:    1900        ..      ADDS     r0,r0,r4
        0x08001cee:    4c07        .L      LDR      r4,[pc,#28] ; [0x8001d0c] = 0xffff0000
        0x08001cf0:    4004        .@      ANDS     r4,r4,r0
        0x08001cf2:    0418        ..      LSLS     r0,r3,#16
        0x08001cf4:    1809        ..      ADDS     r1,r1,r0
        0x08001cf6:    0889        ..      LSRS     r1,r1,#2
        0x08001cf8:    b289        ..      UXTH     r1,r1
        0x08001cfa:    1909        ..      ADDS     r1,r1,r4
        0x08001cfc:    4b04        .K      LDR      r3,[pc,#16] ; [0x8001d10] = 0x4001002c
        0x08001cfe:    6019        .`      STR      r1,[r3,#0]
        0x08001d00:    1810        ..      ADDS     r0,r2,r0
        0x08001d02:    0880        ..      LSRS     r0,r0,#2
        0x08001d04:    b280        ..      UXTH     r0,r0
        0x08001d06:    6058        X`      STR      r0,[r3,#4]
        0x08001d08:    bd10        ..      POP      {r4,pc}
        0x08001d0a:    46c0        .F      MOV      r8,r8
    $d.11
    __arm_cp.5_0
        0x08001d0c:    ffff0000    ....    DCD    4294901760
    __arm_cp.5_1
        0x08001d10:    4001002c    ,..@    DCD    1073807404
    $t.0
    cfar_enable
        0x08001d14:    494c        LI      LDR      r1,[pc,#304] ; [0x8001e48] = 0x40010020
        0x08001d16:    680a        .h      LDR      r2,[r1,#0]
        0x08001d18:    2301        .#      MOVS     r3,#1
        0x08001d1a:    439a        .C      BICS     r2,r2,r3
        0x08001d1c:    1810        ..      ADDS     r0,r2,r0
        0x08001d1e:    6008        .`      STR      r0,[r1,#0]
        0x08001d20:    4770        pG      BX       lr
        0x08001d22:    46c0        .F      MOV      r8,r8
    cfar_irq_callback_set
        0x08001d24:    4910        .I      LDR      r1,[pc,#64] ; [0x8001d68] = 0x200107a4
        0x08001d26:    6008        .`      STR      r0,[r1,#0]
        0x08001d28:    4770        pG      BX       lr
        0x08001d2a:    46c0        .F      MOV      r8,r8
    cfar_irq_enable
        0x08001d2c:    1e41        A.      SUBS     r1,r0,#1
        0x08001d2e:    4188        .A      SBCS     r0,r0,r1
        0x08001d30:    0140        @.      LSLS     r0,r0,#5
        0x08001d32:    490c        .I      LDR      r1,[pc,#48] ; [0x8001d64] = 0x40010034
        0x08001d34:    680a        .h      LDR      r2,[r1,#0]
        0x08001d36:    2320         #      MOVS     r3,#0x20
        0x08001d38:    439a        .C      BICS     r2,r2,r3
        0x08001d3a:    4302        .C      ORRS     r2,r2,r0
        0x08001d3c:    600a        .`      STR      r2,[r1,#0]
        0x08001d3e:    2001        .       MOVS     r0,#1
        0x08001d40:    0380        ..      LSLS     r0,r0,#14
        0x08001d42:    4901        .I      LDR      r1,[pc,#4] ; [0x8001d48] = 0xe000e100
        0x08001d44:    6008        .`      STR      r0,[r1,#0]
        0x08001d46:    4770        pG      BX       lr
    $d.3
    __arm_cp.1_1
        0x08001d48:    e000e100    ....    DCD    3758153984
    $t.14
    cfar_isr
        0x08001d4c:    b580        ..      PUSH     {r7,lr}
        0x08001d4e:    2001        .       MOVS     r0,#1
        0x08001d50:    0340        @.      LSLS     r0,r0,#13
        0x08001d52:    4904        .I      LDR      r1,[pc,#16] ; [0x8001d64] = 0x40010034
        0x08001d54:    680a        .h      LDR      r2,[r1,#0]
        0x08001d56:    4302        .C      ORRS     r2,r2,r0
        0x08001d58:    600a        .`      STR      r2,[r1,#0]
        0x08001d5a:    4803        .H      LDR      r0,[pc,#12] ; [0x8001d68] = 0x200107a4
        0x08001d5c:    6800        .h      LDR      r0,[r0,#0]
        0x08001d5e:    4780        .G      BLX      r0
        0x08001d60:    bd80        ..      POP      {r7,pc}
        0x08001d62:    46c0        .F      MOV      r8,r8
    $d.15
    __arm_cp.7_0
        0x08001d64:    40010034    4..@    DCD    1073807412
    __arm_cp.7_1
        0x08001d68:    200107a4    ...     DCD    536938404
    $t.6
    cfar_range_dim_cfg
        0x08001d6c:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x08001d6e:    2207        ."      MOVS     r2,#7
        0x08001d70:    4002        .@      ANDS     r2,r2,r0
        0x08001d72:    21ff        .!      MOVS     r1,#0xff
        0x08001d74:    01cb        ..      LSLS     r3,r1,#7
        0x08001d76:    0a44        D.      LSRS     r4,r0,#9
        0x08001d78:    401c        .@      ANDS     r4,r4,r3
        0x08001d7a:    18a2        ..      ADDS     r2,r4,r2
        0x08001d7c:    0943        C.      LSRS     r3,r0,#5
        0x08001d7e:    2478        x$      MOVS     r4,#0x78
        0x08001d80:    4023        #@      ANDS     r3,r3,r4
        0x08001d82:    3378        x3      ADDS     r3,r3,#0x78
        0x08001d84:    4023        #@      ANDS     r3,r3,r4
        0x08001d86:    18d2        ..      ADDS     r2,r2,r3
        0x08001d88:    4b2f        /K      LDR      r3,[pc,#188] ; [0x8001e48] = 0x40010020
        0x08001d8a:    685c        \h      LDR      r4,[r3,#4]
        0x08001d8c:    4d05        .M      LDR      r5,[pc,#20] ; [0x8001da4] = 0xffff8000
        0x08001d8e:    4025        %@      ANDS     r5,r5,r4
        0x08001d90:    1952        R.      ADDS     r2,r2,r5
        0x08001d92:    605a        Z`      STR      r2,[r3,#4]
        0x08001d94:    0409        ..      LSLS     r1,r1,#16
        0x08001d96:    681a        .h      LDR      r2,[r3,#0]
        0x08001d98:    438a        .C      BICS     r2,r2,r1
        0x08001d9a:    0e00        ..      LSRS     r0,r0,#24
        0x08001d9c:    0400        ..      LSLS     r0,r0,#16
        0x08001d9e:    1810        ..      ADDS     r0,r2,r0
        0x08001da0:    6018        .`      STR      r0,[r3,#0]
        0x08001da2:    bdb0        ..      POP      {r4,r5,r7,pc}
    $d.7
    __arm_cp.3_1
        0x08001da4:    ffff8000    ....    DCD    4294934528
    $t.21
    cfar_thr_hw_adapt
        0x08001da8:    b570        p.      PUSH     {r4-r6,lr}
        0x08001daa:    1a44        D.      SUBS     r4,r0,r1
        0x08001dac:    2500        .%      MOVS     r5,#0
        0x08001dae:    2c01        .,      CMP      r4,#1
        0x08001db0:    d004        ..      BEQ      0x8001dbc ; cfar_thr_hw_adapt + 20
        0x08001db2:    2c02        .,      CMP      r4,#2
        0x08001db4:    d104        ..      BNE      0x8001dc0 ; cfar_thr_hw_adapt + 24
        0x08001db6:    2001        .       MOVS     r0,#1
        0x08001db8:    0786        ..      LSLS     r6,r0,#30
        0x08001dba:    e00b        ..      B        0x8001dd4 ; cfar_thr_hw_adapt + 44
        0x08001dbc:    4e13        .N      LDR      r6,[pc,#76] ; [0x8001e0c] = 0x3ff00000
        0x08001dbe:    e009        ..      B        0x8001dd4 ; cfar_thr_hw_adapt + 44
        0x08001dc0:    2c06        .,      CMP      r4,#6
        0x08001dc2:    d201        ..      BCS      0x8001dc8 ; cfar_thr_hw_adapt + 32
        0x08001dc4:    4e12        .N      LDR      r6,[pc,#72] ; [0x8001e10] = 0x40100000
        0x08001dc6:    e005        ..      B        0x8001dd4 ; cfar_thr_hw_adapt + 44
        0x08001dc8:    2500        .%      MOVS     r5,#0
        0x08001dca:    2c09        .,      CMP      r4,#9
        0x08001dcc:    d301        ..      BCC      0x8001dd2 ; cfar_thr_hw_adapt + 42
        0x08001dce:    462e        .F      MOV      r6,r5
        0x08001dd0:    e000        ..      B        0x8001dd4 ; cfar_thr_hw_adapt + 44
        0x08001dd2:    4e10        .N      LDR      r6,[pc,#64] ; [0x8001e14] = 0x40200000
        0x08001dd4:    4610        .F      MOV      r0,r2
        0x08001dd6:    f7fff9b4    ....    BL       __aeabi_ui2d ; 0x8001142
        0x08001dda:    4602        .F      MOV      r2,r0
        0x08001ddc:    460b        .F      MOV      r3,r1
        0x08001dde:    4628        (F      MOV      r0,r5
        0x08001de0:    4631        1F      MOV      r1,r6
        0x08001de2:    f7fff9b1    ....    BL       __aeabi_dmul ; 0x8001148
        0x08001de6:    4605        .F      MOV      r5,r0
        0x08001de8:    460e        .F      MOV      r6,r1
        0x08001dea:    4620         F      MOV      r0,r4
        0x08001dec:    f7fff9a9    ....    BL       __aeabi_ui2d ; 0x8001142
        0x08001df0:    4602        .F      MOV      r2,r0
        0x08001df2:    460b        .F      MOV      r3,r1
        0x08001df4:    4628        (F      MOV      r0,r5
        0x08001df6:    4631        1F      MOV      r1,r6
        0x08001df8:    f7feff32    ..2.    BL       __aeabi_ddiv ; 0x8000c60
        0x08001dfc:    2200        ."      MOVS     r2,#0
        0x08001dfe:    4b06        .K      LDR      r3,[pc,#24] ; [0x8001e18] = 0x3fe00000
        0x08001e00:    f7fefefe    ....    BL       __aeabi_dadd ; 0x8000c00
        0x08001e04:    f7fff950    ..P.    BL       __aeabi_d2uiz ; 0x80010a8
        0x08001e08:    b280        ..      UXTH     r0,r0
        0x08001e0a:    bd70        p.      POP      {r4-r6,pc}
    $d.22
    __arm_cp.13_0
        0x08001e0c:    3ff00000    ...?    DCD    1072693248
    __arm_cp.13_1
        0x08001e10:    40100000    ...@    DCD    1074790400
    __arm_cp.13_2
        0x08001e14:    40200000    .. @    DCD    1075838976
    __arm_cp.13_3
        0x08001e18:    3fe00000    ...?    DCD    1071644672
    $t.4
    cfar_vel_dim_cfg
        0x08001e1c:    0981        ..      LSRS     r1,r0,#6
        0x08001e1e:    220c        ."      MOVS     r2,#0xc
        0x08001e20:    400a        .@      ANDS     r2,r2,r1
        0x08001e22:    07c1        ..      LSLS     r1,r0,#31
        0x08001e24:    0f89        ..      LSRS     r1,r1,#30
        0x08001e26:    1889        ..      ADDS     r1,r1,r2
        0x08001e28:    0e02        ..      LSRS     r2,r0,#24
        0x08001e2a:    0212        ..      LSLS     r2,r2,#8
        0x08001e2c:    1889        ..      ADDS     r1,r1,r2
        0x08001e2e:    0b00        ..      LSRS     r0,r0,#12
        0x08001e30:    22f0        ."      MOVS     r2,#0xf0
        0x08001e32:    4002        .@      ANDS     r2,r2,r0
        0x08001e34:    32f0        .2      ADDS     r2,r2,#0xf0
        0x08001e36:    b2d0        ..      UXTB     r0,r2
        0x08001e38:    1808        ..      ADDS     r0,r1,r0
        0x08001e3a:    4903        .I      LDR      r1,[pc,#12] ; [0x8001e48] = 0x40010020
        0x08001e3c:    680a        .h      LDR      r2,[r1,#0]
        0x08001e3e:    4b03        .K      LDR      r3,[pc,#12] ; [0x8001e4c] = 0xffff0001
        0x08001e40:    4013        .@      ANDS     r3,r3,r2
        0x08001e42:    18c0        ..      ADDS     r0,r0,r3
        0x08001e44:    6008        .`      STR      r0,[r1,#0]
        0x08001e46:    4770        pG      BX       lr
    $d.5
    __arm_cp.2_0
        0x08001e48:    40010020     ..@    DCD    1073807392
    __arm_cp.2_1
        0x08001e4c:    ffff0001    ....    DCD    4294901761
    $t.14
    clk_mcu_get
        0x08001e50:    489b        .H      LDR      r0,[pc,#620] ; [0x80020c0] = 0x200107f8
        0x08001e52:    6800        .h      LDR      r0,[r0,#0]
        0x08001e54:    4770        pG      BX       lr
        0x08001e56:    46c0        .F      MOV      r8,r8
    clk_mcu_set
        0x08001e58:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08001e5a:    b083        ..      SUB      sp,sp,#0xc
        0x08001e5c:    4e50        PN      LDR      r6,[pc,#320] ; [0x8001fa0] = 0x40105008
        0x08001e5e:    2800        .(      CMP      r0,#0
        0x08001e60:    d005        ..      BEQ      0x8001e6e ; clk_mcu_set + 22
        0x08001e62:    4604        .F      MOV      r4,r0
        0x08001e64:    2701        .'      MOVS     r7,#1
        0x08001e66:    2802        .(      CMP      r0,#2
        0x08001e68:    d00b        ..      BEQ      0x8001e82 ; clk_mcu_set + 42
        0x08001e6a:    2004        .       MOVS     r0,#4
        0x08001e6c:    e00a        ..      B        0x8001e84 ; clk_mcu_set + 44
        0x08001e6e:    2003        .       MOVS     r0,#3
        0x08001e70:    0700        ..      LSLS     r0,r0,#28
        0x08001e72:    6831        1h      LDR      r1,[r6,#0]
        0x08001e74:    4381        .C      BICS     r1,r1,r0
        0x08001e76:    6031        1`      STR      r1,[r6,#0]
        0x08001e78:    207d        }       MOVS     r0,#0x7d
        0x08001e7a:    0200        ..      LSLS     r0,r0,#8
        0x08001e7c:    4990        .I      LDR      r1,[pc,#576] ; [0x80020c0] = 0x200107f8
        0x08001e7e:    6008        .`      STR      r0,[r1,#0]
        0x08001e80:    e08b        ..      B        0x8001f9a ; clk_mcu_set + 322
        0x08001e82:    04b8        ..      LSLS     r0,r7,#18
        0x08001e84:    6832        2h      LDR      r2,[r6,#0]
        0x08001e86:    4302        .C      ORRS     r2,r2,r0
        0x08001e88:    6032        2`      STR      r2,[r6,#0]
        0x08001e8a:    68b2        .h      LDR      r2,[r6,#8]
        0x08001e8c:    4302        .C      ORRS     r2,r2,r0
        0x08001e8e:    60b2        .`      STR      r2,[r6,#8]
        0x08001e90:    68f2        .h      LDR      r2,[r6,#0xc]
        0x08001e92:    4302        .C      ORRS     r2,r2,r0
        0x08001e94:    60f2        .`      STR      r2,[r6,#0xc]
        0x08001e96:    2c02        .,      CMP      r4,#2
        0x08001e98:    d101        ..      BNE      0x8001e9e ; clk_mcu_set + 70
        0x08001e9a:    487e        ~H      LDR      r0,[pc,#504] ; [0x8002094] = 0xfffe
        0x08001e9c:    1c87        ..      ADDS     r7,r0,#2
        0x08001e9e:    2c02        .,      CMP      r4,#2
        0x08001ea0:    d001        ..      BEQ      0x8001ea6 ; clk_mcu_set + 78
        0x08001ea2:    4d7d        }M      LDR      r5,[pc,#500] ; [0x8002098] = 0x1e84800
        0x08001ea4:    e000        ..      B        0x8001ea8 ; clk_mcu_set + 80
        0x08001ea6:    4d79        yM      LDR      r5,[pc,#484] ; [0x800208c] = 0x18cba800
        0x08001ea8:    4628        (F      MOV      r0,r5
        0x08001eaa:    f7fefc73    ..s.    BL       __aeabi_uidiv ; 0x8000794
        0x08001eae:    0401        ..      LSLS     r1,r0,#16
        0x08001eb0:    0c49        I.      LSRS     r1,r1,#17
        0x08001eb2:    d007        ..      BEQ      0x8001ec4 ; clk_mcu_set + 108
        0x08001eb4:    b282        ..      UXTH     r2,r0
        0x08001eb6:    4976        vI      LDR      r1,[pc,#472] ; [0x8002090] = 0xffff
        0x08001eb8:    428a        .B      CMP      r2,r1
        0x08001eba:    d003        ..      BEQ      0x8001ec4 ; clk_mcu_set + 108
        0x08001ebc:    2c02        .,      CMP      r4,#2
        0x08001ebe:    d00b        ..      BEQ      0x8001ed8 ; clk_mcu_set + 128
        0x08001ec0:    4938        8I      LDR      r1,[pc,#224] ; [0x8001fa4] = 0x3ff0
        0x08001ec2:    e00b        ..      B        0x8001edc ; clk_mcu_set + 132
        0x08001ec4:    6830        0h      LDR      r0,[r6,#0]
        0x08001ec6:    4338        8C      ORRS     r0,r0,r7
        0x08001ec8:    6030        0`      STR      r0,[r6,#0]
        0x08001eca:    68b0        .h      LDR      r0,[r6,#8]
        0x08001ecc:    4338        8C      ORRS     r0,r0,r7
        0x08001ece:    60b0        .`      STR      r0,[r6,#8]
        0x08001ed0:    68f0        .h      LDR      r0,[r6,#0xc]
        0x08001ed2:    4338        8C      ORRS     r0,r0,r7
        0x08001ed4:    60f0        .`      STR      r0,[r6,#0xc]
        0x08001ed6:    e04f        O.      B        0x8001f78 ; clk_mcu_set + 288
        0x08001ed8:    21ff        .!      MOVS     r1,#0xff
        0x08001eda:    0509        ..      LSLS     r1,r1,#20
        0x08001edc:    9202        ..      STR      r2,[sp,#8]
        0x08001ede:    2c02        .,      CMP      r4,#2
        0x08001ee0:    d001        ..      BEQ      0x8001ee6 ; clk_mcu_set + 142
        0x08001ee2:    2204        ."      MOVS     r2,#4
        0x08001ee4:    e000        ..      B        0x8001ee8 ; clk_mcu_set + 144
        0x08001ee6:    2214        ."      MOVS     r2,#0x14
        0x08001ee8:    4090        .@      LSLS     r0,r0,r2
        0x08001eea:    4008        .@      ANDS     r0,r0,r1
        0x08001eec:    2c02        .,      CMP      r4,#2
        0x08001eee:    d001        ..      BEQ      0x8001ef4 ; clk_mcu_set + 156
        0x08001ef0:    496a        jI      LDR      r1,[pc,#424] ; [0x800209c] = 0xffffc00f
        0x08001ef2:    e000        ..      B        0x8001ef6 ; clk_mcu_set + 158
        0x08001ef4:    492c        ,I      LDR      r1,[pc,#176] ; [0x8001fa8] = 0xf00fffff
        0x08001ef6:    6832        2h      LDR      r2,[r6,#0]
        0x08001ef8:    400a        .@      ANDS     r2,r2,r1
        0x08001efa:    4302        .C      ORRS     r2,r2,r0
        0x08001efc:    6032        2`      STR      r2,[r6,#0]
        0x08001efe:    2202        ."      MOVS     r2,#2
        0x08001f00:    2c02        .,      CMP      r4,#2
        0x08001f02:    d001        ..      BEQ      0x8001f08 ; clk_mcu_set + 176
        0x08001f04:    4613        .F      MOV      r3,r2
        0x08001f06:    e001        ..      B        0x8001f0c ; clk_mcu_set + 180
        0x08001f08:    2301        .#      MOVS     r3,#1
        0x08001f0a:    045b        [.      LSLS     r3,r3,#17
        0x08001f0c:    6837        7h      LDR      r7,[r6,#0]
        0x08001f0e:    431f        .C      ORRS     r7,r7,r3
        0x08001f10:    6037        7`      STR      r7,[r6,#0]
        0x08001f12:    43d2        .C      MVNS     r2,r2
        0x08001f14:    2c02        .,      CMP      r4,#2
        0x08001f16:    9101        ..      STR      r1,[sp,#4]
        0x08001f18:    d001        ..      BEQ      0x8001f1e ; clk_mcu_set + 198
        0x08001f1a:    4617        .F      MOV      r7,r2
        0x08001f1c:    e000        ..      B        0x8001f20 ; clk_mcu_set + 200
        0x08001f1e:    4f23        #O      LDR      r7,[pc,#140] ; [0x8001fac] = 0xfffdffff
        0x08001f20:    6831        1h      LDR      r1,[r6,#0]
        0x08001f22:    4039        9@      ANDS     r1,r1,r7
        0x08001f24:    6031        1`      STR      r1,[r6,#0]
        0x08001f26:    2c02        .,      CMP      r4,#2
        0x08001f28:    9500        ..      STR      r5,[sp,#0]
        0x08001f2a:    d001        ..      BEQ      0x8001f30 ; clk_mcu_set + 216
        0x08001f2c:    1c52        R.      ADDS     r2,r2,#1
        0x08001f2e:    e000        ..      B        0x8001f32 ; clk_mcu_set + 218
        0x08001f30:    4a1f        .J      LDR      r2,[pc,#124] ; [0x8001fb0] = 0xfffeffff
        0x08001f32:    6831        1h      LDR      r1,[r6,#0]
        0x08001f34:    4011        .@      ANDS     r1,r1,r2
        0x08001f36:    6031        1`      STR      r1,[r6,#0]
        0x08001f38:    68b1        .h      LDR      r1,[r6,#8]
        0x08001f3a:    9d01        ..      LDR      r5,[sp,#4]
        0x08001f3c:    4029        )@      ANDS     r1,r1,r5
        0x08001f3e:    4301        .C      ORRS     r1,r1,r0
        0x08001f40:    60b1        .`      STR      r1,[r6,#8]
        0x08001f42:    68b1        .h      LDR      r1,[r6,#8]
        0x08001f44:    4319        .C      ORRS     r1,r1,r3
        0x08001f46:    60b1        .`      STR      r1,[r6,#8]
        0x08001f48:    68b1        .h      LDR      r1,[r6,#8]
        0x08001f4a:    4039        9@      ANDS     r1,r1,r7
        0x08001f4c:    60b1        .`      STR      r1,[r6,#8]
        0x08001f4e:    68b1        .h      LDR      r1,[r6,#8]
        0x08001f50:    4011        .@      ANDS     r1,r1,r2
        0x08001f52:    60b1        .`      STR      r1,[r6,#8]
        0x08001f54:    68f1        .h      LDR      r1,[r6,#0xc]
        0x08001f56:    4029        )@      ANDS     r1,r1,r5
        0x08001f58:    4301        .C      ORRS     r1,r1,r0
        0x08001f5a:    60f1        .`      STR      r1,[r6,#0xc]
        0x08001f5c:    68f0        .h      LDR      r0,[r6,#0xc]
        0x08001f5e:    4318        .C      ORRS     r0,r0,r3
        0x08001f60:    60f0        .`      STR      r0,[r6,#0xc]
        0x08001f62:    68f0        .h      LDR      r0,[r6,#0xc]
        0x08001f64:    4038        8@      ANDS     r0,r0,r7
        0x08001f66:    60f0        .`      STR      r0,[r6,#0xc]
        0x08001f68:    68f0        .h      LDR      r0,[r6,#0xc]
        0x08001f6a:    4010        .@      ANDS     r0,r0,r2
        0x08001f6c:    60f0        .`      STR      r0,[r6,#0xc]
        0x08001f6e:    9800        ..      LDR      r0,[sp,#0]
        0x08001f70:    9902        ..      LDR      r1,[sp,#8]
        0x08001f72:    f7fefc0f    ....    BL       __aeabi_uidiv ; 0x8000794
        0x08001f76:    4605        .F      MOV      r5,r0
        0x08001f78:    4851        QH      LDR      r0,[pc,#324] ; [0x80020c0] = 0x200107f8
        0x08001f7a:    6005        .`      STR      r5,[r0,#0]
        0x08001f7c:    6830        0h      LDR      r0,[r6,#0]
        0x08001f7e:    2101        .!      MOVS     r1,#1
        0x08001f80:    2c02        .,      CMP      r4,#2
        0x08001f82:    d103        ..      BNE      0x8001f8c ; clk_mcu_set + 308
        0x08001f84:    0749        I.      LSLS     r1,r1,#29
        0x08001f86:    4308        .C      ORRS     r0,r0,r1
        0x08001f88:    6030        0`      STR      r0,[r6,#0]
        0x08001f8a:    e006        ..      B        0x8001f9a ; clk_mcu_set + 322
        0x08001f8c:    070a        ..      LSLS     r2,r1,#28
        0x08001f8e:    4310        .C      ORRS     r0,r0,r2
        0x08001f90:    6030        0`      STR      r0,[r6,#0]
        0x08001f92:    0748        H.      LSLS     r0,r1,#29
        0x08001f94:    6831        1h      LDR      r1,[r6,#0]
        0x08001f96:    4381        .C      BICS     r1,r1,r0
        0x08001f98:    6031        1`      STR      r1,[r6,#0]
        0x08001f9a:    b003        ..      ADD      sp,sp,#0xc
        0x08001f9c:    bdf0        ..      POP      {r4-r7,pc}
        0x08001f9e:    46c0        .F      MOV      r8,r8
    $d.5
    __arm_cp.2_0
        0x08001fa0:    40105008    .P.@    DCD    1074810888
    __arm_cp.2_5
        0x08001fa4:    00003ff0    .?..    DCD    16368
    __arm_cp.2_6
        0x08001fa8:    f00fffff    ....    DCD    4027580415
    __arm_cp.2_8
        0x08001fac:    fffdffff    ....    DCD    4294836223
    __arm_cp.2_9
        0x08001fb0:    fffeffff    ....    DCD    4294901759
    $t.16
    clk_sclk_set
        0x08001fb4:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x08001fb6:    2802        .(      CMP      r0,#2
        0x08001fb8:    d00a        ..      BEQ      0x8001fd0 ; clk_sclk_set + 28
        0x08001fba:    2801        .(      CMP      r0,#1
        0x08001fbc:    d02b        +.      BEQ      0x8002016 ; clk_sclk_set + 98
        0x08001fbe:    2800        .(      CMP      r0,#0
        0x08001fc0:    d152        R.      BNE      0x8002068 ; clk_sclk_set + 180
        0x08001fc2:    2001        .       MOVS     r0,#1
        0x08001fc4:    0701        ..      LSLS     r1,r0,#28
        0x08001fc6:    4a30        0J      LDR      r2,[pc,#192] ; [0x8002088] = 0x4010500c
        0x08001fc8:    1f12        ..      SUBS     r2,r2,#4
        0x08001fca:    6813        .h      LDR      r3,[r2,#0]
        0x08001fcc:    438b        .C      BICS     r3,r3,r1
        0x08001fce:    e054        T.      B        0x800207a ; clk_sclk_set + 198
        0x08001fd0:    2501        .%      MOVS     r5,#1
        0x08001fd2:    04a8        ..      LSLS     r0,r5,#18
        0x08001fd4:    4c2c        ,L      LDR      r4,[pc,#176] ; [0x8002088] = 0x4010500c
        0x08001fd6:    6822        "h      LDR      r2,[r4,#0]
        0x08001fd8:    4302        .C      ORRS     r2,r2,r0
        0x08001fda:    6022        "`      STR      r2,[r4,#0]
        0x08001fdc:    482b        +H      LDR      r0,[pc,#172] ; [0x800208c] = 0x18cba800
        0x08001fde:    f7fefbd9    ....    BL       __aeabi_uidiv ; 0x8000794
        0x08001fe2:    0401        ..      LSLS     r1,r0,#16
        0x08001fe4:    0c49        I.      LSRS     r1,r1,#17
        0x08001fe6:    6821        !h      LDR      r1,[r4,#0]
        0x08001fe8:    d036        6.      BEQ      0x8002058 ; clk_sclk_set + 164
        0x08001fea:    4a29        )J      LDR      r2,[pc,#164] ; [0x8002090] = 0xffff
        0x08001fec:    b283        ..      UXTH     r3,r0
        0x08001fee:    4293        .B      CMP      r3,r2
        0x08001ff0:    d032        2.      BEQ      0x8002058 ; clk_sclk_set + 164
        0x08001ff2:    22ff        ."      MOVS     r2,#0xff
        0x08001ff4:    0512        ..      LSLS     r2,r2,#20
        0x08001ff6:    4391        .C      BICS     r1,r1,r2
        0x08001ff8:    0600        ..      LSLS     r0,r0,#24
        0x08001ffa:    0900        ..      LSRS     r0,r0,#4
        0x08001ffc:    1808        ..      ADDS     r0,r1,r0
        0x08001ffe:    6020         `      STR      r0,[r4,#0]
        0x08002000:    0468        h.      LSLS     r0,r5,#17
        0x08002002:    6821        !h      LDR      r1,[r4,#0]
        0x08002004:    4301        .C      ORRS     r1,r1,r0
        0x08002006:    6021        !`      STR      r1,[r4,#0]
        0x08002008:    6821        !h      LDR      r1,[r4,#0]
        0x0800200a:    4381        .C      BICS     r1,r1,r0
        0x0800200c:    6021        !`      STR      r1,[r4,#0]
        0x0800200e:    0428        (.      LSLS     r0,r5,#16
        0x08002010:    6821        !h      LDR      r1,[r4,#0]
        0x08002012:    4381        .C      BICS     r1,r1,r0
        0x08002014:    e023        #.      B        0x800205e ; clk_sclk_set + 170
        0x08002016:    4c1c        .L      LDR      r4,[pc,#112] ; [0x8002088] = 0x4010500c
        0x08002018:    6820         h      LDR      r0,[r4,#0]
        0x0800201a:    2204        ."      MOVS     r2,#4
        0x0800201c:    4302        .C      ORRS     r2,r2,r0
        0x0800201e:    6022        "`      STR      r2,[r4,#0]
        0x08002020:    481d        .H      LDR      r0,[pc,#116] ; [0x8002098] = 0x1e84800
        0x08002022:    f7fefbb7    ....    BL       __aeabi_uidiv ; 0x8000794
        0x08002026:    0401        ..      LSLS     r1,r0,#16
        0x08002028:    0c49        I.      LSRS     r1,r1,#17
        0x0800202a:    6821        !h      LDR      r1,[r4,#0]
        0x0800202c:    d01d        ..      BEQ      0x800206a ; clk_sclk_set + 182
        0x0800202e:    4a18        .J      LDR      r2,[pc,#96] ; [0x8002090] = 0xffff
        0x08002030:    b283        ..      UXTH     r3,r0
        0x08002032:    4293        .B      CMP      r3,r2
        0x08002034:    d019        ..      BEQ      0x800206a ; clk_sclk_set + 182
        0x08002036:    4a19        .J      LDR      r2,[pc,#100] ; [0x800209c] = 0xffffc00f
        0x08002038:    4011        .@      ANDS     r1,r1,r2
        0x0800203a:    0580        ..      LSLS     r0,r0,#22
        0x0800203c:    0c80        ..      LSRS     r0,r0,#18
        0x0800203e:    1808        ..      ADDS     r0,r1,r0
        0x08002040:    6020         `      STR      r0,[r4,#0]
        0x08002042:    6820         h      LDR      r0,[r4,#0]
        0x08002044:    2102        .!      MOVS     r1,#2
        0x08002046:    4308        .C      ORRS     r0,r0,r1
        0x08002048:    6020         `      STR      r0,[r4,#0]
        0x0800204a:    6820         h      LDR      r0,[r4,#0]
        0x0800204c:    4388        .C      BICS     r0,r0,r1
        0x0800204e:    6020         `      STR      r0,[r4,#0]
        0x08002050:    6821        !h      LDR      r1,[r4,#0]
        0x08002052:    2001        .       MOVS     r0,#1
        0x08002054:    4381        .C      BICS     r1,r1,r0
        0x08002056:    e00a        ..      B        0x800206e ; clk_sclk_set + 186
        0x08002058:    480e        .H      LDR      r0,[pc,#56] ; [0x8002094] = 0xfffe
        0x0800205a:    1c80        ..      ADDS     r0,r0,#2
        0x0800205c:    4301        .C      ORRS     r1,r1,r0
        0x0800205e:    6021        !`      STR      r1,[r4,#0]
        0x08002060:    0768        h.      LSLS     r0,r5,#29
        0x08002062:    6821        !h      LDR      r1,[r4,#0]
        0x08002064:    4301        .C      ORRS     r1,r1,r0
        0x08002066:    6021        !`      STR      r1,[r4,#0]
        0x08002068:    bdb0        ..      POP      {r4,r5,r7,pc}
        0x0800206a:    2001        .       MOVS     r0,#1
        0x0800206c:    4301        .C      ORRS     r1,r1,r0
        0x0800206e:    6021        !`      STR      r1,[r4,#0]
        0x08002070:    2001        .       MOVS     r0,#1
        0x08002072:    0701        ..      LSLS     r1,r0,#28
        0x08002074:    1f22        ".      SUBS     r2,r4,#4
        0x08002076:    6813        .h      LDR      r3,[r2,#0]
        0x08002078:    430b        .C      ORRS     r3,r3,r1
        0x0800207a:    6013        .`      STR      r3,[r2,#0]
        0x0800207c:    0740        @.      LSLS     r0,r0,#29
        0x0800207e:    6811        .h      LDR      r1,[r2,#0]
        0x08002080:    4381        .C      BICS     r1,r1,r0
        0x08002082:    6011        .`      STR      r1,[r2,#0]
        0x08002084:    bdb0        ..      POP      {r4,r5,r7,pc}
        0x08002086:    46c0        .F      MOV      r8,r8
    $d.17
    __arm_cp.9_0
        0x08002088:    4010500c    .P.@    DCD    1074810892
    __arm_cp.9_1
        0x0800208c:    18cba800    ....    DCD    416000000
    __arm_cp.9_2
        0x08002090:    0000ffff    ....    DCD    65535
    __arm_cp.9_3
        0x08002094:    0000fffe    ....    DCD    65534
    __arm_cp.9_4
        0x08002098:    01e84800    .H..    DCD    32000000
    __arm_cp.9_5
        0x0800209c:    ffffc00f    ....    DCD    4294950927
    $t.0
    clock_init
        0x080020a0:    b580        ..      PUSH     {r7,lr}
        0x080020a2:    f000f9ed    ....    BL       efuse_read_xtal_freq ; 0x8002480
        0x080020a6:    1e41        A.      SUBS     r1,r0,#1
        0x080020a8:    4188        .A      SBCS     r0,r0,r1
        0x080020aa:    4908        .I      LDR      r1,[pc,#32] ; [0x80020cc] = 0x200108fd
        0x080020ac:    7008        .p      STRB     r0,[r1,#0]
        0x080020ae:    0080        ..      LSLS     r0,r0,#2
        0x080020b0:    4902        .I      LDR      r1,[pc,#8] ; [0x80020bc] = 0x80056e8
        0x080020b2:    5808        .X      LDR      r0,[r1,r0]
        0x080020b4:    4902        .I      LDR      r1,[pc,#8] ; [0x80020c0] = 0x200107f8
        0x080020b6:    6008        .`      STR      r0,[r1,#0]
        0x080020b8:    bd80        ..      POP      {r7,pc}
        0x080020ba:    46c0        .F      MOV      r8,r8
    $d.1
    __arm_cp.0_1
        0x080020bc:    080056e8    .V..    DCD    134239976
    __arm_cp.0_2
        0x080020c0:    200107f8    ...     DCD    536938488
    $t.8
    clock_xtal_type_get
        0x080020c4:    4801        .H      LDR      r0,[pc,#4] ; [0x80020cc] = 0x200108fd
        0x080020c6:    7800        .x      LDRB     r0,[r0,#0]
        0x080020c8:    4770        pG      BX       lr
        0x080020ca:    46c0        .F      MOV      r8,r8
    $d.9
    __arm_cp.4_0
        0x080020cc:    200108fd    ...     DCD    536938749
    $t.6
    dc_cal
        0x080020d0:    b5f0        ..      PUSH     {r4-r7,lr}
        0x080020d2:    b08b        ..      SUB      sp,sp,#0x2c
        0x080020d4:    2400        .$      MOVS     r4,#0
        0x080020d6:    9409        ..      STR      r4,[sp,#0x24]
        0x080020d8:    9408        ..      STR      r4,[sp,#0x20]
        0x080020da:    9407        ..      STR      r4,[sp,#0x1c]
        0x080020dc:    9406        ..      STR      r4,[sp,#0x18]
        0x080020de:    221f        ."      MOVS     r2,#0x1f
        0x080020e0:    2002        .       MOVS     r0,#2
        0x080020e2:    9000        ..      STR      r0,[sp,#0]
        0x080020e4:    2107        .!      MOVS     r1,#7
        0x080020e6:    4f65        eO      LDR      r7,[pc,#404] ; [0x800227c] = 0x200107d6
        0x080020e8:    4615        .F      MOV      r5,r2
        0x080020ea:    4616        .F      MOV      r6,r2
        0x080020ec:    9104        ..      STR      r1,[sp,#0x10]
        0x080020ee:    b2e8        ..      UXTB     r0,r5
        0x080020f0:    9205        ..      STR      r2,[sp,#0x14]
        0x080020f2:    b2d1        ..      UXTB     r1,r2
        0x080020f4:    f001fcc8    ....    BL       radar_dcoc_set ; 0x8003a88
        0x080020f8:    489b        .H      LDR      r0,[pc,#620] ; [0x8002368] = 0x200107d8
        0x080020fa:    6800        .h      LDR      r0,[r0,#0]
        0x080020fc:    f000f95a    ..Z.    BL       delay_us ; 0x80023b4
        0x08002100:    f002f9fc    ....    BL       radar_rf_pwr_on ; 0x80044fc
        0x08002104:    4897        .H      LDR      r0,[pc,#604] ; [0x8002364] = 0x200109a0
        0x08002106:    7800        .x      LDRB     r0,[r0,#0]
        0x08002108:    2801        .(      CMP      r0,#1
        0x0800210a:    d001        ..      BEQ      0x8002110 ; dc_cal + 64
        0x0800210c:    f002fadc    ....    BL       radar_rx_mxbuf_off ; 0x80046c8
        0x08002110:    4897        .H      LDR      r0,[pc,#604] ; [0x8002370] = 0x200109a1
        0x08002112:    7800        .x      LDRB     r0,[r0,#0]
        0x08002114:    2801        .(      CMP      r0,#1
        0x08002116:    d001        ..      BEQ      0x800211c ; dc_cal + 76
        0x08002118:    f002fbca    ....    BL       radar_tx_pa_off ; 0x80048b0
        0x0800211c:    f001fe4a    ..J.    BL       radar_frame_start ; 0x8003db4
        0x08002120:    8838        8.      LDRH     r0,[r7,#0]
        0x08002122:    2800        .(      CMP      r0,#0
        0x08002124:    d101        ..      BNE      0x800212a ; dc_cal + 90
        0x08002126:    bf00        ..      NOP      
        0x08002128:    e7fa        ..      B        0x8002120 ; dc_cal + 80
        0x0800212a:    b2f0        ..      UXTB     r0,r6
        0x0800212c:    0846        F.      LSRS     r6,r0,#1
        0x0800212e:    f002f9df    ....    BL       radar_rf_pwr_off ; 0x80044f0
        0x08002132:    f003f9a5    ....    BL       $Ven$TT$L$$critical_section_start ; 0x8005480
        0x08002136:    8838        8.      LDRH     r0,[r7,#0]
        0x08002138:    2801        .(      CMP      r0,#1
        0x0800213a:    d002        ..      BEQ      0x8002142 ; dc_cal + 114
        0x0800213c:    8838        8.      LDRH     r0,[r7,#0]
        0x0800213e:    2802        .(      CMP      r0,#2
        0x08002140:    d13b        ;.      BNE      0x80021ba ; dc_cal + 234
        0x08002142:    9602        ..      STR      r6,[sp,#8]
        0x08002144:    9503        ..      STR      r5,[sp,#0xc]
        0x08002146:    2600        .&      MOVS     r6,#0
        0x08002148:    803e        >.      STRH     r6,[r7,#0]
        0x0800214a:    4888        .H      LDR      r0,[pc,#544] ; [0x800236c] = 0x2001079c
        0x0800214c:    6805        .h      LDR      r5,[r0,#0]
        0x0800214e:    f003f99d    ....    BL       $Ven$TT$L$$critical_section_end ; 0x800548c
        0x08002152:    2d00        .-      CMP      r5,#0
        0x08002154:    d02c        ,.      BEQ      0x80021b0 ; dc_cal + 224
        0x08002156:    960a        ..      STR      r6,[sp,#0x28]
        0x08002158:    488c        .H      LDR      r0,[pc,#560] ; [0x800238c] = 0x20010798
        0x0800215a:    6800        .h      LDR      r0,[r0,#0]
        0x0800215c:    9001        ..      STR      r0,[sp,#4]
        0x0800215e:    0840        @.      LSRS     r0,r0,#1
        0x08002160:    d009        ..      BEQ      0x8002176 ; dc_cal + 166
        0x08002162:    4629        )F      MOV      r1,r5
        0x08002164:    880b        ..      LDRH     r3,[r1,#0]
        0x08002166:    b21b        ..      SXTH     r3,r3
        0x08002168:    9a0a        ..      LDR      r2,[sp,#0x28]
        0x0800216a:    18d2        ..      ADDS     r2,r2,r3
        0x0800216c:    920a        ..      STR      r2,[sp,#0x28]
        0x0800216e:    1d09        ..      ADDS     r1,r1,#4
        0x08002170:    1cb6        ..      ADDS     r6,r6,#2
        0x08002172:    4286        .B      CMP      r6,r0
        0x08002174:    d3f6        ..      BCC      0x8002164 ; dc_cal + 148
        0x08002176:    990a        ..      LDR      r1,[sp,#0x28]
        0x08002178:    2200        ."      MOVS     r2,#0
        0x0800217a:    9200        ..      STR      r2,[sp,#0]
        0x0800217c:    920a        ..      STR      r2,[sp,#0x28]
        0x0800217e:    9a01        ..      LDR      r2,[sp,#4]
        0x08002180:    2a04        .*      CMP      r2,#4
        0x08002182:    d30a        ..      BCC      0x800219a ; dc_cal + 202
        0x08002184:    1caa        ..      ADDS     r2,r5,#2
        0x08002186:    2301        .#      MOVS     r3,#1
        0x08002188:    8815        ..      LDRH     r5,[r2,#0]
        0x0800218a:    b22d        -.      SXTH     r5,r5
        0x0800218c:    9e0a        ..      LDR      r6,[sp,#0x28]
        0x0800218e:    1975        u.      ADDS     r5,r6,r5
        0x08002190:    950a        ..      STR      r5,[sp,#0x28]
        0x08002192:    1d12        ..      ADDS     r2,r2,#4
        0x08002194:    1c9b        ..      ADDS     r3,r3,#2
        0x08002196:    4283        .B      CMP      r3,r0
        0x08002198:    d3f6        ..      BCC      0x8002188 ; dc_cal + 184
        0x0800219a:    980a        ..      LDR      r0,[sp,#0x28]
        0x0800219c:    9d03        ..      LDR      r5,[sp,#0xc]
        0x0800219e:    1e6a        j.      SUBS     r2,r5,#1
        0x080021a0:    b2d2        ..      UXTB     r2,r2
        0x080021a2:    2a3d        =*      CMP      r2,#0x3d
        0x080021a4:    d80e        ..      BHI      0x80021c4 ; dc_cal + 244
        0x080021a6:    2900        .)      CMP      r1,#0
        0x080021a8:    d40f        ..      BMI      0x80021ca ; dc_cal + 250
        0x080021aa:    9e02        ..      LDR      r6,[sp,#8]
        0x080021ac:    43f1        .C      MVNS     r1,r6
        0x080021ae:    e00e        ..      B        0x80021ce ; dc_cal + 254
        0x080021b0:    9a05        ..      LDR      r2,[sp,#0x14]
        0x080021b2:    9904        ..      LDR      r1,[sp,#0x10]
        0x080021b4:    9d03        ..      LDR      r5,[sp,#0xc]
        0x080021b6:    9e02        ..      LDR      r6,[sp,#8]
        0x080021b8:    e018        ..      B        0x80021ec ; dc_cal + 284
        0x080021ba:    803c        <.      STRH     r4,[r7,#0]
        0x080021bc:    f003f966    ..f.    BL       $Ven$TT$L$$critical_section_end ; 0x800548c
        0x080021c0:    9a05        ..      LDR      r2,[sp,#0x14]
        0x080021c2:    e00e        ..      B        0x80021e2 ; dc_cal + 274
        0x080021c4:    9a05        ..      LDR      r2,[sp,#0x14]
        0x080021c6:    9e02        ..      LDR      r6,[sp,#8]
        0x080021c8:    e003        ..      B        0x80021d2 ; dc_cal + 258
        0x080021ca:    9e02        ..      LDR      r6,[sp,#8]
        0x080021cc:    1c71        q.      ADDS     r1,r6,#1
        0x080021ce:    9a05        ..      LDR      r2,[sp,#0x14]
        0x080021d0:    194d        M.      ADDS     r5,r1,r5
        0x080021d2:    1e51        Q.      SUBS     r1,r2,#1
        0x080021d4:    b2c9        ..      UXTB     r1,r1
        0x080021d6:    293d        =)      CMP      r1,#0x3d
        0x080021d8:    d803        ..      BHI      0x80021e2 ; dc_cal + 274
        0x080021da:    2800        .(      CMP      r0,#0
        0x080021dc:    d403        ..      BMI      0x80021e6 ; dc_cal + 278
        0x080021de:    43f0        .C      MVNS     r0,r6
        0x080021e0:    e002        ..      B        0x80021e8 ; dc_cal + 280
        0x080021e2:    9904        ..      LDR      r1,[sp,#0x10]
        0x080021e4:    e002        ..      B        0x80021ec ; dc_cal + 284
        0x080021e6:    1c70        p.      ADDS     r0,r6,#1
        0x080021e8:    9904        ..      LDR      r1,[sp,#0x10]
        0x080021ea:    1882        ..      ADDS     r2,r0,r2
        0x080021ec:    1e49        I.      SUBS     r1,r1,#1
        0x080021ee:    0608        ..      LSLS     r0,r1,#24
        0x080021f0:    d000        ..      BEQ      0x80021f4 ; dc_cal + 292
        0x080021f2:    e77b        {.      B        0x80020ec ; dc_cal + 28
        0x080021f4:    b2e8        ..      UXTB     r0,r5
        0x080021f6:    b2d1        ..      UXTB     r1,r2
        0x080021f8:    f001fc46    ..F.    BL       radar_dcoc_set ; 0x8003a88
        0x080021fc:    a906        ..      ADD      r1,sp,#0x18
        0x080021fe:    4620         F      MOV      r0,r4
        0x08002200:    f000fd10    ....    BL       hal_fft_set_config ; 0x8002c24
        0x08002204:    4d5b        [M      LDR      r5,[pc,#364] ; [0x8002374] = 0x200109a4
        0x08002206:    cd02        ..      LDM      r5!,{r1}
        0x08002208:    b2e0        ..      UXTB     r0,r4
        0x0800220a:    f000fa43    ..C.    BL       fft_adc_rdat_reg_set ; 0x8002694
        0x0800220e:    1c64        d.      ADDS     r4,r4,#1
        0x08002210:    2c03        .,      CMP      r4,#3
        0x08002212:    d1f8        ..      BNE      0x8002206 ; dc_cal + 310
        0x08002214:    2400        .$      MOVS     r4,#0
        0x08002216:    4d58        XM      LDR      r5,[pc,#352] ; [0x8002378] = 0x200107a8
        0x08002218:    cd02        ..      LDM      r5!,{r1}
        0x0800221a:    b2e0        ..      UXTB     r0,r4
        0x0800221c:    f001fb98    ....    BL       radar_chirp_num_set ; 0x8003950
        0x08002220:    1c64        d.      ADDS     r4,r4,#1
        0x08002222:    2c08        .,      CMP      r4,#8
        0x08002224:    d1f8        ..      BNE      0x8002218 ; dc_cal + 328
        0x08002226:    2400        .$      MOVS     r4,#0
        0x08002228:    4d54        TM      LDR      r5,[pc,#336] ; [0x800237c] = 0x200109d4
        0x0800222a:    cd02        ..      LDM      r5!,{r1}
        0x0800222c:    b2e0        ..      UXTB     r0,r4
        0x0800222e:    f002fb31    ..1.    BL       radar_tx_bpm_ctrl_set ; 0x8004894
        0x08002232:    1c64        d.      ADDS     r4,r4,#1
        0x08002234:    2c08        .,      CMP      r4,#8
        0x08002236:    d1f8        ..      BNE      0x800222a ; dc_cal + 346
        0x08002238:    2400        .$      MOVS     r4,#0
        0x0800223a:    4d51        QM      LDR      r5,[pc,#324] ; [0x8002380] = 0x200109b4
        0x0800223c:    cd02        ..      LDM      r5!,{r1}
        0x0800223e:    b2e0        ..      UXTB     r0,r4
        0x08002240:    f002fb0c    ....    BL       radar_subframe_repeat_times_set ; 0x800485c
        0x08002244:    1c64        d.      ADDS     r4,r4,#1
        0x08002246:    2c08        .,      CMP      r4,#8
        0x08002248:    d1f8        ..      BNE      0x800223c ; dc_cal + 364
        0x0800224a:    484e        NH      LDR      r0,[pc,#312] ; [0x8002384] = 0x200109b0
        0x0800224c:    7800        .x      LDRB     r0,[r0,#0]
        0x0800224e:    f002faa9    ....    BL       radar_subframe_num_set ; 0x80047a4
        0x08002252:    484d        MH      LDR      r0,[pc,#308] ; [0x8002388] = 0x200107dc
        0x08002254:    6800        .h      LDR      r0,[r0,#0]
        0x08002256:    f001fd9f    ....    BL       radar_frame_repeat_times_set ; 0x8003d98
        0x0800225a:    4842        BH      LDR      r0,[pc,#264] ; [0x8002364] = 0x200109a0
        0x0800225c:    7800        .x      LDRB     r0,[r0,#0]
        0x0800225e:    2801        .(      CMP      r0,#1
        0x08002260:    d001        ..      BEQ      0x8002266 ; dc_cal + 406
        0x08002262:    f002fa3b    ..;.    BL       radar_rx_mxbuf_on ; 0x80046dc
        0x08002266:    4842        BH      LDR      r0,[pc,#264] ; [0x8002370] = 0x200109a1
        0x08002268:    7800        .x      LDRB     r0,[r0,#0]
        0x0800226a:    2801        .(      CMP      r0,#1
        0x0800226c:    d001        ..      BEQ      0x8002272 ; dc_cal + 418
        0x0800226e:    f002fb43    ..C.    BL       radar_tx_pa_on ; 0x80048f8
        0x08002272:    9800        ..      LDR      r0,[sp,#0]
        0x08002274:    b2c0        ..      UXTB     r0,r0
        0x08002276:    b00b        ..      ADD      sp,sp,#0x2c
        0x08002278:    bdf0        ..      POP      {r4-r7,pc}
        0x0800227a:    46c0        .F      MOV      r8,r8
    $d.7
    __arm_cp.3_3
        0x0800227c:    200107d6    ...     DCD    536938454
    $t.0
    dc_cal_init
        0x08002280:    b570        p.      PUSH     {r4-r6,lr}
        0x08002282:    b084        ..      SUB      sp,sp,#0x10
        0x08002284:    7841        Ax      LDRB     r1,[r0,#1]
        0x08002286:    4a37        7J      LDR      r2,[pc,#220] ; [0x8002364] = 0x200109a0
        0x08002288:    7011        .p      STRB     r1,[r2,#0]
        0x0800228a:    6841        Ah      LDR      r1,[r0,#4]
        0x0800228c:    6882        .h      LDR      r2,[r0,#8]
        0x0800228e:    4b36        6K      LDR      r3,[pc,#216] ; [0x8002368] = 0x200107d8
        0x08002290:    601a        .`      STR      r2,[r3,#0]
        0x08002292:    4c36        6L      LDR      r4,[pc,#216] ; [0x800236c] = 0x2001079c
        0x08002294:    6021        !`      STR      r1,[r4,#0]
        0x08002296:    7800        .x      LDRB     r0,[r0,#0]
        0x08002298:    4935        5I      LDR      r1,[pc,#212] ; [0x8002370] = 0x200109a1
        0x0800229a:    7008        .p      STRB     r0,[r1,#0]
        0x0800229c:    2500        .%      MOVS     r5,#0
        0x0800229e:    4e35        5N      LDR      r6,[pc,#212] ; [0x8002374] = 0x200109a4
        0x080022a0:    b2e8        ..      UXTB     r0,r5
        0x080022a2:    f000f9f1    ....    BL       fft_adc_rdat_reg_get ; 0x8002688
        0x080022a6:    c601        ..      STM      r6!,{r0}
        0x080022a8:    1c6d        m.      ADDS     r5,r5,#1
        0x080022aa:    2d03        .-      CMP      r5,#3
        0x080022ac:    d1f8        ..      BNE      0x80022a0 ; dc_cal_init + 32
        0x080022ae:    2500        .%      MOVS     r5,#0
        0x080022b0:    4e31        1N      LDR      r6,[pc,#196] ; [0x8002378] = 0x200107a8
        0x080022b2:    b2e8        ..      UXTB     r0,r5
        0x080022b4:    f001fb46    ..F.    BL       radar_chirp_num_get ; 0x8003944
        0x080022b8:    c601        ..      STM      r6!,{r0}
        0x080022ba:    1c6d        m.      ADDS     r5,r5,#1
        0x080022bc:    2d08        .-      CMP      r5,#8
        0x080022be:    d1f8        ..      BNE      0x80022b2 ; dc_cal_init + 50
        0x080022c0:    2500        .%      MOVS     r5,#0
        0x080022c2:    4e2e        .N      LDR      r6,[pc,#184] ; [0x800237c] = 0x200109d4
        0x080022c4:    b2e8        ..      UXTB     r0,r5
        0x080022c6:    f002fadf    ....    BL       radar_tx_bpm_ctrl_get ; 0x8004888
        0x080022ca:    c601        ..      STM      r6!,{r0}
        0x080022cc:    1c6d        m.      ADDS     r5,r5,#1
        0x080022ce:    2d08        .-      CMP      r5,#8
        0x080022d0:    d1f8        ..      BNE      0x80022c4 ; dc_cal_init + 68
        0x080022d2:    2500        .%      MOVS     r5,#0
        0x080022d4:    4e2a        *N      LDR      r6,[pc,#168] ; [0x8002380] = 0x200109b4
        0x080022d6:    b2e8        ..      UXTB     r0,r5
        0x080022d8:    f002fab8    ....    BL       radar_subframe_repeat_times_get ; 0x800484c
        0x080022dc:    c601        ..      STM      r6!,{r0}
        0x080022de:    1c6d        m.      ADDS     r5,r5,#1
        0x080022e0:    2d08        .-      CMP      r5,#8
        0x080022e2:    d1f8        ..      BNE      0x80022d6 ; dc_cal_init + 86
        0x080022e4:    f002fa58    ..X.    BL       radar_subframe_num_get ; 0x8004798
        0x080022e8:    4926        &I      LDR      r1,[pc,#152] ; [0x8002384] = 0x200109b0
        0x080022ea:    7008        .p      STRB     r0,[r1,#0]
        0x080022ec:    f001fd4e    ..N.    BL       radar_frame_repeat_times_get ; 0x8003d8c
        0x080022f0:    4925        %I      LDR      r1,[pc,#148] ; [0x8002388] = 0x200107dc
        0x080022f2:    6008        .`      STR      r0,[r1,#0]
        0x080022f4:    f001fca8    ....    BL       radar_filter_chirp_size_get ; 0x8003c48
        0x080022f8:    4669        iF      MOV      r1,sp
        0x080022fa:    2201        ."      MOVS     r2,#1
        0x080022fc:    804a        J.      STRH     r2,[r1,#2]
        0x080022fe:    0082        ..      LSLS     r2,r0,#2
        0x08002300:    4b22        "K      LDR      r3,[pc,#136] ; [0x800238c] = 0x20010798
        0x08002302:    601a        .`      STR      r2,[r3,#0]
        0x08002304:    00c0        ..      LSLS     r0,r0,#3
        0x08002306:    1cc0        ..      ADDS     r0,r0,#3
        0x08002308:    8008        ..      STRH     r0,[r1,#0]
        0x0800230a:    4821        !H      LDR      r0,[pc,#132] ; [0x8002390] = 0x8001c0d
        0x0800230c:    9003        ..      STR      r0,[sp,#0xc]
        0x0800230e:    4821        !H      LDR      r0,[pc,#132] ; [0x8002394] = 0x8001c15
        0x08002310:    9002        ..      STR      r0,[sp,#8]
        0x08002312:    6820         h      LDR      r0,[r4,#0]
        0x08002314:    9001        ..      STR      r0,[sp,#4]
        0x08002316:    2400        .$      MOVS     r4,#0
        0x08002318:    4620         F      MOV      r0,r4
        0x0800231a:    f000fc83    ....    BL       hal_fft_set_config ; 0x8002c24
        0x0800231e:    b2e5        ..      UXTB     r5,r4
        0x08002320:    2101        .!      MOVS     r1,#1
        0x08002322:    4628        (F      MOV      r0,r5
        0x08002324:    f001fb14    ....    BL       radar_chirp_num_set ; 0x8003950
        0x08002328:    1c64        d.      ADDS     r4,r4,#1
        0x0800232a:    2d07        .-      CMP      r5,#7
        0x0800232c:    d3f7        ..      BCC      0x800231e ; dc_cal_init + 158
        0x0800232e:    2500        .%      MOVS     r5,#0
        0x08002330:    b2ec        ..      UXTB     r4,r5
        0x08002332:    2102        .!      MOVS     r1,#2
        0x08002334:    4620         F      MOV      r0,r4
        0x08002336:    f002faad    ....    BL       radar_tx_bpm_ctrl_set ; 0x8004894
        0x0800233a:    1c6d        m.      ADDS     r5,r5,#1
        0x0800233c:    2c07        .,      CMP      r4,#7
        0x0800233e:    d3f7        ..      BCC      0x8002330 ; dc_cal_init + 176
        0x08002340:    2500        .%      MOVS     r5,#0
        0x08002342:    b2ec        ..      UXTB     r4,r5
        0x08002344:    2101        .!      MOVS     r1,#1
        0x08002346:    4620         F      MOV      r0,r4
        0x08002348:    f002fa88    ....    BL       radar_subframe_repeat_times_set ; 0x800485c
        0x0800234c:    1c6d        m.      ADDS     r5,r5,#1
        0x0800234e:    2c07        .,      CMP      r4,#7
        0x08002350:    d3f7        ..      BCC      0x8002342 ; dc_cal_init + 194
        0x08002352:    2401        .$      MOVS     r4,#1
        0x08002354:    4620         F      MOV      r0,r4
        0x08002356:    f002fa25    ..%.    BL       radar_subframe_num_set ; 0x80047a4
        0x0800235a:    4620         F      MOV      r0,r4
        0x0800235c:    f001fd1c    ....    BL       radar_frame_repeat_times_set ; 0x8003d98
        0x08002360:    b004        ..      ADD      sp,sp,#0x10
        0x08002362:    bd70        p.      POP      {r4-r6,pc}
    $d.1
    __arm_cp.0_0
        0x08002364:    200109a0    ...     DCD    536938912
    __arm_cp.0_1
        0x08002368:    200107d8    ...     DCD    536938456
    __arm_cp.0_2
        0x0800236c:    2001079c    ...     DCD    536938396
    __arm_cp.0_3
        0x08002370:    200109a1    ...     DCD    536938913
    __arm_cp.0_4
        0x08002374:    200109a4    ...     DCD    536938916
    __arm_cp.0_5
        0x08002378:    200107a8    ...     DCD    536938408
    __arm_cp.0_6
        0x0800237c:    200109d4    ...     DCD    536938964
    __arm_cp.0_7
        0x08002380:    200109b4    ...     DCD    536938932
    __arm_cp.0_8
        0x08002384:    200109b0    ...     DCD    536938928
    __arm_cp.0_9
        0x08002388:    200107dc    ...     DCD    536938460
    __arm_cp.0_10
        0x0800238c:    20010798    ...     DCD    536938392
    __arm_cp.0_11
        0x08002390:    08001c0d    ....    DCD    134224909
    __arm_cp.0_12
        0x08002394:    08001c15    ....    DCD    134224917
    $t.79
    dcdc_vout_increase
        0x08002398:    4803        .H      LDR      r0,[pc,#12] ; [0x80023a8] = 0x40103456
        0x0800239a:    7801        .x      LDRB     r1,[r0,#0]
        0x0800239c:    22f0        ."      MOVS     r2,#0xf0
        0x0800239e:    400a        .@      ANDS     r2,r2,r1
        0x080023a0:    320a        .2      ADDS     r2,r2,#0xa
        0x080023a2:    7002        .p      STRB     r2,[r0,#0]
        0x080023a4:    4770        pG      BX       lr
        0x080023a6:    46c0        .F      MOV      r8,r8
    $d.80
    __arm_cp.40_0
        0x080023a8:    40103456    V4.@    DCD    1074803798
    $t.15
    delay_ms
        0x080023ac:    b580        ..      PUSH     {r7,lr}
        0x080023ae:    f000fbd7    ....    BL       hal_dualtimer_delay_ms ; 0x8002b60
        0x080023b2:    bd80        ..      POP      {r7,pc}
    delay_us
        0x080023b4:    b580        ..      PUSH     {r7,lr}
        0x080023b6:    f000fbdb    ....    BL       hal_dualtimer_delay_us ; 0x8002b70
        0x080023ba:    bd80        ..      POP      {r7,pc}
    dualtimer_get_default_config
        0x080023bc:    2100        .!      MOVS     r1,#0
        0x080023be:    4a02        .J      LDR      r2,[pc,#8] ; [0x80023c8] = 0x1000102
        0x080023c0:    6002        .`      STR      r2,[r0,#0]
        0x080023c2:    6041        A`      STR      r1,[r0,#4]
        0x080023c4:    4770        pG      BX       lr
        0x080023c6:    46c0        .F      MOV      r8,r8
    $d.4
    __arm_cp.2_0
        0x080023c8:    01000102    ....    DCD    16777474
    $t.15
    dualtimer_get_value
        0x080023cc:    00c0        ..      LSLS     r0,r0,#3
        0x080023ce:    4923        #I      LDR      r1,[pc,#140] ; [0x800245c] = 0x20010614
        0x080023d0:    1808        ..      ADDS     r0,r1,r0
        0x080023d2:    6840        @h      LDR      r0,[r0,#4]
        0x080023d4:    6840        @h      LDR      r0,[r0,#4]
        0x080023d6:    4770        pG      BX       lr
    dualtimer_hdl_proc
        0x080023d8:    b510        ..      PUSH     {r4,lr}
        0x080023da:    4c20         L      LDR      r4,[pc,#128] ; [0x800245c] = 0x20010614
        0x080023dc:    6860        `h      LDR      r0,[r4,#4]
        0x080023de:    6941        Ai      LDR      r1,[r0,#0x14]
        0x080023e0:    2900        .)      CMP      r1,#0
        0x080023e2:    d005        ..      BEQ      0x80023f0 ; dualtimer_hdl_proc + 24
        0x080023e4:    2101        .!      MOVS     r1,#1
        0x080023e6:    60c1        .`      STR      r1,[r0,#0xc]
        0x080023e8:    6820         h      LDR      r0,[r4,#0]
        0x080023ea:    2800        .(      CMP      r0,#0
        0x080023ec:    d000        ..      BEQ      0x80023f0 ; dualtimer_hdl_proc + 24
        0x080023ee:    4780        .G      BLX      r0
        0x080023f0:    68e0        .h      LDR      r0,[r4,#0xc]
        0x080023f2:    6941        Ai      LDR      r1,[r0,#0x14]
        0x080023f4:    2900        .)      CMP      r1,#0
        0x080023f6:    d005        ..      BEQ      0x8002404 ; dualtimer_hdl_proc + 44
        0x080023f8:    2101        .!      MOVS     r1,#1
        0x080023fa:    60c1        .`      STR      r1,[r0,#0xc]
        0x080023fc:    68a0        .h      LDR      r0,[r4,#8]
        0x080023fe:    2800        .(      CMP      r0,#0
        0x08002400:    d000        ..      BEQ      0x8002404 ; dualtimer_hdl_proc + 44
        0x08002402:    4780        .G      BLX      r0
        0x08002404:    bd10        ..      POP      {r4,pc}
        0x08002406:    46c0        .F      MOV      r8,r8
    dualtimer_init
        0x08002408:    b580        ..      PUSH     {r7,lr}
        0x0800240a:    f002fba3    ....    BL       sys_clk_enable_dualtimer ; 0x8004b54
        0x0800240e:    bd80        ..      POP      {r7,pc}
    dualtimer_set_config
        0x08002410:    b510        ..      PUSH     {r4,lr}
        0x08002412:    00c9        ..      LSLS     r1,r1,#3
        0x08002414:    4a11        .J      LDR      r2,[pc,#68] ; [0x800245c] = 0x20010614
        0x08002416:    1851        Q.      ADDS     r1,r2,r1
        0x08002418:    6849        Ih      LDR      r1,[r1,#4]
        0x0800241a:    6842        Bh      LDR      r2,[r0,#4]
        0x0800241c:    600a        .`      STR      r2,[r1,#0]
        0x0800241e:    7803        .x      LDRB     r3,[r0,#0]
        0x08002420:    1e9c        ..      SUBS     r4,r3,#2
        0x08002422:    4262        bB      RSBS     r2,r4,#0
        0x08002424:    4162        bA      ADCS     r2,r2,r4
        0x08002426:    2b00        .+      CMP      r3,#0
        0x08002428:    d001        ..      BEQ      0x800242e ; dualtimer_set_config + 30
        0x0800242a:    0192        ..      LSLS     r2,r2,#6
        0x0800242c:    e000        ..      B        0x8002430 ; dualtimer_set_config + 32
        0x0800242e:    2241        A"      MOVS     r2,#0x41
        0x08002430:    7883        .x      LDRB     r3,[r0,#2]
        0x08002432:    009b        ..      LSLS     r3,r3,#2
        0x08002434:    4313        .C      ORRS     r3,r3,r2
        0x08002436:    78c2        .x      LDRB     r2,[r0,#3]
        0x08002438:    0752        R.      LSLS     r2,r2,#29
        0x0800243a:    0e12        ..      LSRS     r2,r2,#24
        0x0800243c:    431a        .C      ORRS     r2,r2,r3
        0x0800243e:    7840        @x      LDRB     r0,[r0,#1]
        0x08002440:    0040        @.      LSLS     r0,r0,#1
        0x08002442:    4310        .C      ORRS     r0,r0,r2
        0x08002444:    6088        .`      STR      r0,[r1,#8]
        0x08002446:    bd10        ..      POP      {r4,pc}
    dualtimer_start
        0x08002448:    00c0        ..      LSLS     r0,r0,#3
        0x0800244a:    4904        .I      LDR      r1,[pc,#16] ; [0x800245c] = 0x20010614
        0x0800244c:    1808        ..      ADDS     r0,r1,r0
        0x0800244e:    6840        @h      LDR      r0,[r0,#4]
        0x08002450:    6881        .h      LDR      r1,[r0,#8]
        0x08002452:    2280        ."      MOVS     r2,#0x80
        0x08002454:    430a        .C      ORRS     r2,r2,r1
        0x08002456:    6082        .`      STR      r2,[r0,#8]
        0x08002458:    4770        pG      BX       lr
        0x0800245a:    46c0        .F      MOV      r8,r8
    $d.10
    __arm_cp.5_0
        0x0800245c:    20010614    ...     DCD    536938004
    $t.6
    efuse_read_pmu_mode
        0x08002460:    480f        .H      LDR      r0,[pc,#60] ; [0x80024a0] = 0x40103826
        0x08002462:    7f01        ..      LDRB     r1,[r0,#0x1c]
        0x08002464:    22fd        ."      MOVS     r2,#0xfd
        0x08002466:    400a        .@      ANDS     r2,r2,r1
        0x08002468:    7702        .w      STRB     r2,[r0,#0x1c]
        0x0800246a:    490e        .I      LDR      r1,[pc,#56] ; [0x80024a4] = 0x40103801
        0x0800246c:    2251        Q"      MOVS     r2,#0x51
        0x0800246e:    700a        .p      STRB     r2,[r1,#0]
        0x08002470:    7802        .x      LDRB     r2,[r0,#0]
        0x08002472:    0792        ..      LSLS     r2,r2,#30
        0x08002474:    d5fc        ..      BPL      0x8002470 ; efuse_read_pmu_mode + 16
        0x08002476:    7d48        H}      LDRB     r0,[r1,#0x15]
        0x08002478:    0780        ..      LSLS     r0,r0,#30
        0x0800247a:    0fc0        ..      LSRS     r0,r0,#31
        0x0800247c:    4770        pG      BX       lr
        0x0800247e:    46c0        .F      MOV      r8,r8
    efuse_read_xtal_freq
        0x08002480:    4807        .H      LDR      r0,[pc,#28] ; [0x80024a0] = 0x40103826
        0x08002482:    7f01        ..      LDRB     r1,[r0,#0x1c]
        0x08002484:    22fd        ."      MOVS     r2,#0xfd
        0x08002486:    400a        .@      ANDS     r2,r2,r1
        0x08002488:    7702        .w      STRB     r2,[r0,#0x1c]
        0x0800248a:    4906        .I      LDR      r1,[pc,#24] ; [0x80024a4] = 0x40103801
        0x0800248c:    2251        Q"      MOVS     r2,#0x51
        0x0800248e:    700a        .p      STRB     r2,[r1,#0]
        0x08002490:    7802        .x      LDRB     r2,[r0,#0]
        0x08002492:    0792        ..      LSLS     r2,r2,#30
        0x08002494:    d5fc        ..      BPL      0x8002490 ; efuse_read_xtal_freq + 16
        0x08002496:    7d49        I}      LDRB     r1,[r1,#0x15]
        0x08002498:    2001        .       MOVS     r0,#1
        0x0800249a:    4008        .@      ANDS     r0,r0,r1
        0x0800249c:    4770        pG      BX       lr
        0x0800249e:    46c0        .F      MOV      r8,r8
    $d.5
    __arm_cp.2_0
        0x080024a0:    40103826    &8.@    DCD    1074804774
    __arm_cp.2_1
        0x080024a4:    40103801    .8.@    DCD    1074804737
    $t.2
    ferror
        0x080024a8:    2000        .       MOVS     r0,#0
        0x080024aa:    43c0        .C      MVNS     r0,r0
        0x080024ac:    4770        pG      BX       lr
        0x080024ae:    0000        ..      MOVS     r0,r0
    fft_adc_1d_fft_cfg
        0x080024b0:    b5f0        ..      PUSH     {r4-r7,lr}
        0x080024b2:    4ca5        .L      LDR      r4,[pc,#660] ; [0x8002748] = 0x40010000
        0x080024b4:    6825        %h      LDR      r5,[r4,#0]
        0x080024b6:    2602        .&      MOVS     r6,#2
        0x080024b8:    43b5        .C      BICS     r5,r5,r6
        0x080024ba:    6025        %`      STR      r5,[r4,#0]
        0x080024bc:    0405        ..      LSLS     r5,r0,#16
        0x080024be:    4e17        .N      LDR      r6,[pc,#92] ; [0x800251c] = 0x7fe00000
        0x080024c0:    402e        .@      ANDS     r6,r6,r5
        0x080024c2:    251e        .%      MOVS     r5,#0x1e
        0x080024c4:    4005        .@      ANDS     r5,r5,r0
        0x080024c6:    070f        ..      LSLS     r7,r1,#28
        0x080024c8:    0aff        ..      LSRS     r7,r7,#11
        0x080024ca:    197d        }.      ADDS     r5,r7,r5
        0x080024cc:    19ad        ..      ADDS     r5,r5,r6
        0x080024ce:    6866        fh      LDR      r6,[r4,#4]
        0x080024d0:    4f13        .O      LDR      r7,[pc,#76] ; [0x8002520] = 0x1ffe1
        0x080024d2:    4037        7@      ANDS     r7,r7,r6
        0x080024d4:    19ed        ..      ADDS     r5,r5,r7
        0x080024d6:    6065        e`      STR      r5,[r4,#4]
        0x080024d8:    0c05        ..      LSRS     r5,r0,#16
        0x080024da:    1e6d        m.      SUBS     r5,r5,#1
        0x080024dc:    4e62        bN      LDR      r6,[pc,#392] ; [0x8002668] = 0x3ff
        0x080024de:    402e        .@      ANDS     r6,r6,r5
        0x080024e0:    0292        ..      LSLS     r2,r2,#10
        0x080024e2:    4d38        8M      LDR      r5,[pc,#224] ; [0x80025c4] = 0xffc00
        0x080024e4:    1952        R.      ADDS     r2,r2,r5
        0x080024e6:    402a        *@      ANDS     r2,r2,r5
        0x080024e8:    1992        ..      ADDS     r2,r2,r6
        0x080024ea:    60e2        .`      STR      r2,[r4,#0xc]
        0x080024ec:    0189        ..      LSLS     r1,r1,#6
        0x080024ee:    4a5f        _J      LDR      r2,[pc,#380] ; [0x800266c] = 0xffc00000
        0x080024f0:    1889        ..      ADDS     r1,r1,r2
        0x080024f2:    4011        .@      ANDS     r1,r1,r2
        0x080024f4:    60a1        .`      STR      r1,[r4,#8]
        0x080024f6:    2103        .!      MOVS     r1,#3
        0x080024f8:    078a        ..      LSLS     r2,r1,#30
        0x080024fa:    9d05        ..      LDR      r5,[sp,#0x14]
        0x080024fc:    03ad        ..      LSLS     r5,r5,#14
        0x080024fe:    18aa        ..      ADDS     r2,r5,r2
        0x08002500:    4d3f        ?M      LDR      r5,[pc,#252] ; [0x8002600] = 0xffff0000
        0x08002502:    4015        .@      ANDS     r5,r5,r2
        0x08002504:    0409        ..      LSLS     r1,r1,#16
        0x08002506:    1859        Y.      ADDS     r1,r3,r1
        0x08002508:    0889        ..      LSRS     r1,r1,#2
        0x0800250a:    b289        ..      UXTH     r1,r1
        0x0800250c:    1949        I.      ADDS     r1,r1,r5
        0x0800250e:    6121        !a      STR      r1,[r4,#0x10]
        0x08002510:    07c0        ..      LSLS     r0,r0,#31
        0x08002512:    0f80        ..      LSRS     r0,r0,#30
        0x08002514:    6821        !h      LDR      r1,[r4,#0]
        0x08002516:    4301        .C      ORRS     r1,r1,r0
        0x08002518:    6021        !`      STR      r1,[r4,#0]
        0x0800251a:    bdf0        ..      POP      {r4-r7,pc}
    $d.35
    __arm_cp.17_1
        0x0800251c:    7fe00000    ....    DCD    2145386496
    __arm_cp.17_2
        0x08002520:    0001ffe1    ....    DCD    131041
    $t.32
    fft_adc_1d_fft_enable
        0x08002524:    4975        uI      LDR      r1,[pc,#468] ; [0x80026fc] = 0x40010004
        0x08002526:    680a        .h      LDR      r2,[r1,#0]
        0x08002528:    2301        .#      MOVS     r3,#1
        0x0800252a:    439a        .C      BICS     r2,r2,r3
        0x0800252c:    1810        ..      ADDS     r0,r2,r0
        0x0800252e:    6008        .`      STR      r0,[r1,#0]
        0x08002530:    4770        pG      BX       lr
        0x08002532:    46c0        .F      MOV      r8,r8
    fft_adc_2d_fft_cfg
        0x08002534:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08002536:    b081        ..      SUB      sp,sp,#4
        0x08002538:    9300        ..      STR      r3,[sp,#0]
        0x0800253a:    4613        .F      MOV      r3,r2
        0x0800253c:    460a        .F      MOV      r2,r1
        0x0800253e:    4601        .F      MOV      r1,r0
        0x08002540:    240f        .$      MOVS     r4,#0xf
        0x08002542:    0466        f.      LSLS     r6,r4,#17
        0x08002544:    03c4        ..      LSLS     r4,r0,#15
        0x08002546:    4034        4@      ANDS     r4,r4,r6
        0x08002548:    0bc5        ..      LSRS     r5,r0,#15
        0x0800254a:    271e        .'      MOVS     r7,#0x1e
        0x0800254c:    402f        /@      ANDS     r7,r7,r5
        0x0800254e:    193f        ?.      ADDS     r7,r7,r4
        0x08002550:    4c7d        }L      LDR      r4,[pc,#500] ; [0x8002748] = 0x40010000
        0x08002552:    6860        `h      LDR      r0,[r4,#4]
        0x08002554:    4d1a        .M      LDR      r5,[pc,#104] ; [0x80025c0] = 0x1ffe0
        0x08002556:    4028        (@      ANDS     r0,r0,r5
        0x08002558:    1838        8.      ADDS     r0,r7,r0
        0x0800255a:    1c40        @.      ADDS     r0,r0,#1
        0x0800255c:    6060        ``      STR      r0,[r4,#4]
        0x0800255e:    0208        ..      LSLS     r0,r1,#8
        0x08002560:    4030        0@      ANDS     r0,r0,r6
        0x08002562:    07ce        ..      LSLS     r6,r1,#31
        0x08002564:    0ab6        ..      LSRS     r6,r6,#10
        0x08002566:    0717        ..      LSLS     r7,r2,#28
        0x08002568:    0eff        ..      LSRS     r7,r7,#27
        0x0800256a:    19be        ..      ADDS     r6,r7,r6
        0x0800256c:    1830        0.      ADDS     r0,r6,r0
        0x0800256e:    0192        ..      LSLS     r2,r2,#6
        0x08002570:    4e3e        >N      LDR      r6,[pc,#248] ; [0x800266c] = 0xffc00000
        0x08002572:    1992        ..      ADDS     r2,r2,r6
        0x08002574:    4032        2@      ANDS     r2,r2,r6
        0x08002576:    1880        ..      ADDS     r0,r0,r2
        0x08002578:    1c6a        j.      ADDS     r2,r5,#1
        0x0800257a:    68a5        .h      LDR      r5,[r4,#8]
        0x0800257c:    4015        .@      ANDS     r5,r5,r2
        0x0800257e:    1940        @.      ADDS     r0,r0,r5
        0x08002580:    60a0        .`      STR      r0,[r4,#8]
        0x08002582:    0c18        ..      LSRS     r0,r3,#16
        0x08002584:    1e40        @.      SUBS     r0,r0,#1
        0x08002586:    4ae5        .J      LDR      r2,[pc,#916] ; [0x800291c] = 0x3ff
        0x08002588:    4002        .@      ANDS     r2,r2,r0
        0x0800258a:    0298        ..      LSLS     r0,r3,#10
        0x0800258c:    4be5        .K      LDR      r3,[pc,#916] ; [0x8002924] = 0xffc00
        0x0800258e:    18c0        ..      ADDS     r0,r0,r3
        0x08002590:    4018        .@      ANDS     r0,r0,r3
        0x08002592:    1880        ..      ADDS     r0,r0,r2
        0x08002594:    60e0        .`      STR      r0,[r4,#0xc]
        0x08002596:    2003        .       MOVS     r0,#3
        0x08002598:    0782        ..      LSLS     r2,r0,#30
        0x0800259a:    9b06        ..      LDR      r3,[sp,#0x18]
        0x0800259c:    039b        ..      LSLS     r3,r3,#14
        0x0800259e:    189a        ..      ADDS     r2,r3,r2
        0x080025a0:    4be1        .K      LDR      r3,[pc,#900] ; [0x8002928] = 0xffff0000
        0x080025a2:    4013        .@      ANDS     r3,r3,r2
        0x080025a4:    0400        ..      LSLS     r0,r0,#16
        0x080025a6:    9a00        ..      LDR      r2,[sp,#0]
        0x080025a8:    1810        ..      ADDS     r0,r2,r0
        0x080025aa:    0880        ..      LSRS     r0,r0,#2
        0x080025ac:    b280        ..      UXTH     r0,r0
        0x080025ae:    18c0        ..      ADDS     r0,r0,r3
        0x080025b0:    6120         a      STR      r0,[r4,#0x10]
        0x080025b2:    2002        .       MOVS     r0,#2
        0x080025b4:    4008        .@      ANDS     r0,r0,r1
        0x080025b6:    6821        !h      LDR      r1,[r4,#0]
        0x080025b8:    4301        .C      ORRS     r1,r1,r0
        0x080025ba:    6021        !`      STR      r1,[r4,#0]
        0x080025bc:    b001        ..      ADD      sp,sp,#4
        0x080025be:    bdf0        ..      POP      {r4-r7,pc}
    $d.39
    __arm_cp.19_1
        0x080025c0:    0001ffe0    ....    DCD    131040
    __arm_cp.19_4
        0x080025c4:    000ffc00    ....    DCD    1047552
    $t.36
    fft_adc_2d_fft_enable
        0x080025c8:    4903        .I      LDR      r1,[pc,#12] ; [0x80025d8] = 0x40010008
        0x080025ca:    680a        .h      LDR      r2,[r1,#0]
        0x080025cc:    2301        .#      MOVS     r3,#1
        0x080025ce:    439a        .C      BICS     r2,r2,r3
        0x080025d0:    1810        ..      ADDS     r0,r2,r0
        0x080025d2:    6008        .`      STR      r0,[r1,#0]
        0x080025d4:    4770        pG      BX       lr
        0x080025d6:    46c0        .F      MOV      r8,r8
    $d.37
    __arm_cp.18_0
        0x080025d8:    40010008    ...@    DCD    1073807368
    $t.30
    fft_adc_fft_addr_set
        0x080025dc:    b510        ..      PUSH     {r4,lr}
        0x080025de:    4a07        .J      LDR      r2,[pc,#28] ; [0x80025fc] = 0x40010010
        0x080025e0:    6813        .h      LDR      r3,[r2,#0]
        0x080025e2:    2303        .#      MOVS     r3,#3
        0x080025e4:    079c        ..      LSLS     r4,r3,#30
        0x080025e6:    0389        ..      LSLS     r1,r1,#14
        0x080025e8:    1909        ..      ADDS     r1,r1,r4
        0x080025ea:    4ce6        .L      LDR      r4,[pc,#920] ; [0x8002984] = 0xffff0000
        0x080025ec:    400c        .@      ANDS     r4,r4,r1
        0x080025ee:    0419        ..      LSLS     r1,r3,#16
        0x080025f0:    1840        @.      ADDS     r0,r0,r1
        0x080025f2:    0880        ..      LSRS     r0,r0,#2
        0x080025f4:    b280        ..      UXTH     r0,r0
        0x080025f6:    1820         .      ADDS     r0,r4,r0
        0x080025f8:    6010        .`      STR      r0,[r2,#0]
        0x080025fa:    bd10        ..      POP      {r4,pc}
    $d.31
    __arm_cp.15_0
        0x080025fc:    40010010    ...@    DCD    1073807376
    __arm_cp.15_1
        0x08002600:    ffff0000    ....    DCD    4294901760
    $t.24
    fft_adc_rdat_addr_set
        0x08002604:    4950        PI      LDR      r1,[pc,#320] ; [0x8002748] = 0x40010000
        0x08002606:    680a        .h      LDR      r2,[r1,#0]
        0x08002608:    4b16        .K      LDR      r3,[pc,#88] ; [0x8002664] = 0xfff0000f
        0x0800260a:    4013        .@      ANDS     r3,r3,r2
        0x0800260c:    2203        ."      MOVS     r2,#3
        0x0800260e:    0492        ..      LSLS     r2,r2,#18
        0x08002610:    0080        ..      LSLS     r0,r0,#2
        0x08002612:    1880        ..      ADDS     r0,r0,r2
        0x08002614:    4a16        .J      LDR      r2,[pc,#88] ; [0x8002670] = 0xffff0
        0x08002616:    4002        .@      ANDS     r2,r2,r0
        0x08002618:    1898        ..      ADDS     r0,r3,r2
        0x0800261a:    6008        .`      STR      r0,[r1,#0]
        0x0800261c:    4770        pG      BX       lr
        0x0800261e:    46c0        .F      MOV      r8,r8
    fft_adc_rdat_cfg
        0x08002620:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x08002622:    4b49        IK      LDR      r3,[pc,#292] ; [0x8002748] = 0x40010000
        0x08002624:    681c        .h      LDR      r4,[r3,#0]
        0x08002626:    2502        .%      MOVS     r5,#2
        0x08002628:    43ac        .C      BICS     r4,r4,r5
        0x0800262a:    601c        .`      STR      r4,[r3,#0]
        0x0800262c:    681c        .h      LDR      r4,[r3,#0]
        0x0800262e:    4d0d        .M      LDR      r5,[pc,#52] ; [0x8002664] = 0xfff0000f
        0x08002630:    4025        %@      ANDS     r5,r5,r4
        0x08002632:    601d        .`      STR      r5,[r3,#0]
        0x08002634:    0c04        ..      LSRS     r4,r0,#16
        0x08002636:    1e64        d.      SUBS     r4,r4,#1
        0x08002638:    4db8        .M      LDR      r5,[pc,#736] ; [0x800291c] = 0x3ff
        0x0800263a:    4025        %@      ANDS     r5,r5,r4
        0x0800263c:    60dd        .`      STR      r5,[r3,#0xc]
        0x0800263e:    0589        ..      LSLS     r1,r1,#22
        0x08002640:    4c0a        .L      LDR      r4,[pc,#40] ; [0x800266c] = 0xffc00000
        0x08002642:    1909        ..      ADDS     r1,r1,r4
        0x08002644:    6099        .`      STR      r1,[r3,#8]
        0x08002646:    07c0        ..      LSLS     r0,r0,#31
        0x08002648:    0f80        ..      LSRS     r0,r0,#30
        0x0800264a:    6819        .h      LDR      r1,[r3,#0]
        0x0800264c:    4301        .C      ORRS     r1,r1,r0
        0x0800264e:    6019        .`      STR      r1,[r3,#0]
        0x08002650:    2003        .       MOVS     r0,#3
        0x08002652:    0480        ..      LSLS     r0,r0,#18
        0x08002654:    0091        ..      LSLS     r1,r2,#2
        0x08002656:    1808        ..      ADDS     r0,r1,r0
        0x08002658:    4905        .I      LDR      r1,[pc,#20] ; [0x8002670] = 0xffff0
        0x0800265a:    4001        .@      ANDS     r1,r1,r0
        0x0800265c:    6818        .h      LDR      r0,[r3,#0]
        0x0800265e:    4308        .C      ORRS     r0,r0,r1
        0x08002660:    6018        .`      STR      r0,[r3,#0]
        0x08002662:    bdb0        ..      POP      {r4,r5,r7,pc}
    $d.23
    __arm_cp.11_1
        0x08002664:    fff0000f    ....    DCD    4293918735
    __arm_cp.11_2
        0x08002668:    000003ff    ....    DCD    1023
    __arm_cp.11_3
        0x0800266c:    ffc00000    ....    DCD    4290772992
    __arm_cp.11_4
        0x08002670:    000ffff0    ....    DCD    1048560
    $t.20
    fft_adc_rdat_enable
        0x08002674:    1e41        A.      SUBS     r1,r0,#1
        0x08002676:    4188        .A      SBCS     r0,r0,r1
        0x08002678:    0080        ..      LSLS     r0,r0,#2
        0x0800267a:    4933        3I      LDR      r1,[pc,#204] ; [0x8002748] = 0x40010000
        0x0800267c:    680a        .h      LDR      r2,[r1,#0]
        0x0800267e:    2304        .#      MOVS     r3,#4
        0x08002680:    439a        .C      BICS     r2,r2,r3
        0x08002682:    4302        .C      ORRS     r2,r2,r0
        0x08002684:    600a        .`      STR      r2,[r1,#0]
        0x08002686:    4770        pG      BX       lr
    fft_adc_rdat_reg_get
        0x08002688:    0080        ..      LSLS     r0,r0,#2
        0x0800268a:    4905        .I      LDR      r1,[pc,#20] ; [0x80026a0] = 0x8005530
        0x0800268c:    5808        .X      LDR      r0,[r1,r0]
        0x0800268e:    6800        .h      LDR      r0,[r0,#0]
        0x08002690:    4770        pG      BX       lr
        0x08002692:    46c0        .F      MOV      r8,r8
    fft_adc_rdat_reg_set
        0x08002694:    0080        ..      LSLS     r0,r0,#2
        0x08002696:    4a02        .J      LDR      r2,[pc,#8] ; [0x80026a0] = 0x8005530
        0x08002698:    5810        .X      LDR      r0,[r2,r0]
        0x0800269a:    6001        .`      STR      r1,[r0,#0]
        0x0800269c:    4770        pG      BX       lr
        0x0800269e:    46c0        .F      MOV      r8,r8
    $d.29
    __arm_cp.14_0
        0x080026a0:    08005530    0U..    DCD    134239536
    $t.12
    fft_adc_win_cfg
        0x080026a4:    b510        ..      PUSH     {r4,lr}
        0x080026a6:    4c08        .L      LDR      r4,[pc,#32] ; [0x80026c8] = 0x1ffc0
        0x080026a8:    4a14        .J      LDR      r2,[pc,#80] ; [0x80026fc] = 0x40010004
        0x080026aa:    4b08        .K      LDR      r3,[pc,#32] ; [0x80026cc] = 0xfffe003f
        0x080026ac:    0140        @.      LSLS     r0,r0,#5
        0x080026ae:    4020         @      ANDS     r0,r0,r4
        0x080026b0:    2901        .)      CMP      r1,#1
        0x080026b2:    d104        ..      BNE      0x80026be ; fft_adc_win_cfg + 26
        0x080026b4:    6811        .h      LDR      r1,[r2,#0]
        0x080026b6:    4019        .@      ANDS     r1,r1,r3
        0x080026b8:    4301        .C      ORRS     r1,r1,r0
        0x080026ba:    6011        .`      STR      r1,[r2,#0]
        0x080026bc:    bd10        ..      POP      {r4,pc}
        0x080026be:    6851        Qh      LDR      r1,[r2,#4]
        0x080026c0:    4019        .@      ANDS     r1,r1,r3
        0x080026c2:    4301        .C      ORRS     r1,r1,r0
        0x080026c4:    6051        Q`      STR      r1,[r2,#4]
        0x080026c6:    bd10        ..      POP      {r4,pc}
    $d.13
    __arm_cp.6_0
        0x080026c8:    0001ffc0    ....    DCD    131008
    __arm_cp.6_2
        0x080026cc:    fffe003f    ?...    DCD    4294836287
    $t.10
    fft_adc_win_enable
        0x080026d0:    4a0a        .J      LDR      r2,[pc,#40] ; [0x80026fc] = 0x40010004
        0x080026d2:    2901        .)      CMP      r1,#1
        0x080026d4:    d108        ..      BNE      0x80026e8 ; fft_adc_win_enable + 24
        0x080026d6:    1e41        A.      SUBS     r1,r0,#1
        0x080026d8:    4188        .A      SBCS     r0,r0,r1
        0x080026da:    0140        @.      LSLS     r0,r0,#5
        0x080026dc:    6811        .h      LDR      r1,[r2,#0]
        0x080026de:    2320         #      MOVS     r3,#0x20
        0x080026e0:    4399        .C      BICS     r1,r1,r3
        0x080026e2:    4301        .C      ORRS     r1,r1,r0
        0x080026e4:    6011        .`      STR      r1,[r2,#0]
        0x080026e6:    4770        pG      BX       lr
        0x080026e8:    1e41        A.      SUBS     r1,r0,#1
        0x080026ea:    4188        .A      SBCS     r0,r0,r1
        0x080026ec:    0140        @.      LSLS     r0,r0,#5
        0x080026ee:    6851        Qh      LDR      r1,[r2,#4]
        0x080026f0:    2320         #      MOVS     r3,#0x20
        0x080026f2:    4399        .C      BICS     r1,r1,r3
        0x080026f4:    4301        .C      ORRS     r1,r1,r0
        0x080026f6:    6051        Q`      STR      r1,[r2,#4]
        0x080026f8:    4770        pG      BX       lr
        0x080026fa:    46c0        .F      MOV      r8,r8
    $d.11
    __arm_cp.5_0
        0x080026fc:    40010004    ...@    DCD    1073807364
    $t.14
    fft_dc_cut_enable
        0x08002700:    1e41        A.      SUBS     r1,r0,#1
        0x08002702:    4188        .A      SBCS     r0,r0,r1
        0x08002704:    00c0        ..      LSLS     r0,r0,#3
        0x08002706:    4910        .I      LDR      r1,[pc,#64] ; [0x8002748] = 0x40010000
        0x08002708:    680a        .h      LDR      r2,[r1,#0]
        0x0800270a:    2308        .#      MOVS     r3,#8
        0x0800270c:    439a        .C      BICS     r2,r2,r3
        0x0800270e:    4302        .C      ORRS     r2,r2,r0
        0x08002710:    600a        .`      STR      r2,[r1,#0]
        0x08002712:    4770        pG      BX       lr
    fft_dev_init
        0x08002714:    480c        .H      LDR      r0,[pc,#48] ; [0x8002748] = 0x40010000
        0x08002716:    6802        .h      LDR      r2,[r0,#0]
        0x08002718:    2101        .!      MOVS     r1,#1
        0x0800271a:    438a        .C      BICS     r2,r2,r1
        0x0800271c:    6002        .`      STR      r2,[r0,#0]
        0x0800271e:    6802        .h      LDR      r2,[r0,#0]
        0x08002720:    430a        .C      ORRS     r2,r2,r1
        0x08002722:    6002        .`      STR      r2,[r0,#0]
        0x08002724:    22ff        ."      MOVS     r2,#0xff
        0x08002726:    0212        ..      LSLS     r2,r2,#8
        0x08002728:    6b43        Ck      LDR      r3,[r0,#0x34]
        0x0800272a:    4313        .C      ORRS     r3,r3,r2
        0x0800272c:    6343        Cc      STR      r3,[r0,#0x34]
        0x0800272e:    6b43        Ck      LDR      r3,[r0,#0x34]
        0x08002730:    4393        .C      BICS     r3,r3,r2
        0x08002732:    6343        Cc      STR      r3,[r0,#0x34]
        0x08002734:    6b42        Bk      LDR      r2,[r0,#0x34]
        0x08002736:    2380        .#      MOVS     r3,#0x80
        0x08002738:    4313        .C      ORRS     r3,r3,r2
        0x0800273a:    220e        ."      MOVS     r2,#0xe
        0x0800273c:    4393        .C      BICS     r3,r3,r2
        0x0800273e:    6343        Cc      STR      r3,[r0,#0x34]
        0x08002740:    0388        ..      LSLS     r0,r1,#14
        0x08002742:    4934        4I      LDR      r1,[pc,#208] ; [0x8002814] = 0xe000e100
        0x08002744:    6008        .`      STR      r0,[r1,#0]
        0x08002746:    4770        pG      BX       lr
    $d.1
    __arm_cp.0_0
        0x08002748:    40010000    ...@    DCD    1073807360
    $t.2
    fft_end_isr
        0x0800274c:    4811        .H      LDR      r0,[pc,#68] ; [0x8002794] = 0x200107d4
        0x0800274e:    2102        .!      MOVS     r1,#2
        0x08002750:    7001        .p      STRB     r1,[r0,#0]
        0x08002752:    4802        .H      LDR      r0,[pc,#8] ; [0x800275c] = 0x20020000
        0x08002754:    6881        .h      LDR      r1,[r0,#8]
        0x08002756:    1c49        I.      ADDS     r1,r1,#1
        0x08002758:    6081        .`      STR      r1,[r0,#8]
        0x0800275a:    4770        pG      BX       lr
    $d.3
    __arm_cp.1_1
        0x0800275c:    20020000    ...     DCD    537001984
    $t.6
    fft_fill_this_buffer
        0x08002760:    b580        ..      PUSH     {r7,lr}
        0x08002762:    1e4a        J.      SUBS     r2,r1,#1
        0x08002764:    2a02        .*      CMP      r2,#2
        0x08002766:    d20a        ..      BCS      0x800277e ; fft_fill_this_buffer + 30
        0x08002768:    221c        ."      MOVS     r2,#0x1c
        0x0800276a:    434a        JC      MULS     r2,r1,r2
        0x0800276c:    4906        .I      LDR      r1,[pc,#24] ; [0x8002788] = 0x200107cc
        0x0800276e:    6809        .h      LDR      r1,[r1,#0]
        0x08002770:    1889        ..      ADDS     r1,r1,r2
        0x08002772:    68c9        .h      LDR      r1,[r1,#0xc]
        0x08002774:    0849        I.      LSRS     r1,r1,#1
        0x08002776:    1809        ..      ADDS     r1,r1,r0
        0x08002778:    f7ffff30    ..0.    BL       fft_adc_fft_addr_set ; 0x80025dc
        0x0800277c:    bd80        ..      POP      {r7,pc}
        0x0800277e:    2900        .)      CMP      r1,#0
        0x08002780:    d1fc        ..      BNE      0x800277c ; fft_fill_this_buffer + 28
        0x08002782:    f7ffff3f    ..?.    BL       fft_adc_rdat_addr_set ; 0x8002604
        0x08002786:    bd80        ..      POP      {r7,pc}
    $d.7
    __arm_cp.3_0
        0x08002788:    200107cc    ...     DCD    536938444
    $t.4
    fft_half_isr
        0x0800278c:    4801        .H      LDR      r0,[pc,#4] ; [0x8002794] = 0x200107d4
        0x0800278e:    2101        .!      MOVS     r1,#1
        0x08002790:    7001        .p      STRB     r1,[r0,#0]
        0x08002792:    4770        pG      BX       lr
    $d.5
    __arm_cp.2_0
        0x08002794:    200107d4    ...     DCD    536938452
    $t.16
    fft_input_data_type_set
        0x08002798:    4989        .I      LDR      r1,[pc,#548] ; [0x80029c0] = 0x40010014
        0x0800279a:    680a        .h      LDR      r2,[r1,#0]
        0x0800279c:    2304        .#      MOVS     r3,#4
        0x0800279e:    439a        .C      BICS     r2,r2,r3
        0x080027a0:    07c0        ..      LSLS     r0,r0,#31
        0x080027a2:    0f40        @.      LSRS     r0,r0,#29
        0x080027a4:    1810        ..      ADDS     r0,r2,r0
        0x080027a6:    6008        .`      STR      r0,[r1,#0]
        0x080027a8:    4770        pG      BX       lr
        0x080027aa:    46c0        .F      MOV      r8,r8
    fft_irq_callback_set
        0x080027ac:    4927        'I      LDR      r1,[pc,#156] ; [0x800284c] = 0x200107c8
        0x080027ae:    6008        .`      STR      r0,[r1,#0]
        0x080027b0:    4770        pG      BX       lr
        0x080027b2:    46c0        .F      MOV      r8,r8
    fft_irq_enable
        0x080027b4:    4a13        .J      LDR      r2,[pc,#76] ; [0x8002804] = 0x40010034
        0x080027b6:    2800        .(      CMP      r0,#0
        0x080027b8:    d010        ..      BEQ      0x80027dc ; fft_irq_enable + 40
        0x080027ba:    1e4b        K.      SUBS     r3,r1,#1
        0x080027bc:    b2d9        ..      UXTB     r1,r3
        0x080027be:    2001        .       MOVS     r0,#1
        0x080027c0:    2902        .)      CMP      r1,#2
        0x080027c2:    4601        .F      MOV      r1,r0
        0x080027c4:    d803        ..      BHI      0x80027ce ; fft_irq_enable + 26
        0x080027c6:    b259        Y.      SXTB     r1,r3
        0x080027c8:    0089        ..      LSLS     r1,r1,#2
        0x080027ca:    a30f        ..      ADR      r3,{pc}+0x3e ; 0x8002808
        0x080027cc:    5859        YX      LDR      r1,[r3,r1]
        0x080027ce:    6813        .h      LDR      r3,[r2,#0]
        0x080027d0:    430b        .C      ORRS     r3,r3,r1
        0x080027d2:    6013        .`      STR      r3,[r2,#0]
        0x080027d4:    0380        ..      LSLS     r0,r0,#14
        0x080027d6:    490f        .I      LDR      r1,[pc,#60] ; [0x8002814] = 0xe000e100
        0x080027d8:    6008        .`      STR      r0,[r1,#0]
        0x080027da:    4770        pG      BX       lr
        0x080027dc:    2903        .)      CMP      r1,#3
        0x080027de:    d006        ..      BEQ      0x80027ee ; fft_irq_enable + 58
        0x080027e0:    2902        .)      CMP      r1,#2
        0x080027e2:    d007        ..      BEQ      0x80027f4 ; fft_irq_enable + 64
        0x080027e4:    2901        .)      CMP      r1,#1
        0x080027e6:    d108        ..      BNE      0x80027fa ; fft_irq_enable + 70
        0x080027e8:    6810        .h      LDR      r0,[r2,#0]
        0x080027ea:    2102        .!      MOVS     r1,#2
        0x080027ec:    e007        ..      B        0x80027fe ; fft_irq_enable + 74
        0x080027ee:    6810        .h      LDR      r0,[r2,#0]
        0x080027f0:    2108        .!      MOVS     r1,#8
        0x080027f2:    e004        ..      B        0x80027fe ; fft_irq_enable + 74
        0x080027f4:    6810        .h      LDR      r0,[r2,#0]
        0x080027f6:    2104        .!      MOVS     r1,#4
        0x080027f8:    e001        ..      B        0x80027fe ; fft_irq_enable + 74
        0x080027fa:    6810        .h      LDR      r0,[r2,#0]
        0x080027fc:    2101        .!      MOVS     r1,#1
        0x080027fe:    4388        .C      BICS     r0,r0,r1
        0x08002800:    6010        .`      STR      r0,[r2,#0]
        0x08002802:    4770        pG      BX       lr
    $d.3
    __arm_cp.1_0
        0x08002804:    40010034    4..@    DCD    1073807412
        0x08002808:    00000002    ....    DCD    2
        0x0800280c:    00000004    ....    DCD    4
        0x08002810:    00000008    ....    DCD    8
    __arm_cp.1_2
        0x08002814:    e000e100    ....    DCD    3758153984
    $t.50
    fft_isr
        0x08002818:    b5f0        ..      PUSH     {r4-r7,lr}
        0x0800281a:    b081        ..      SUB      sp,sp,#4
        0x0800281c:    4604        .F      MOV      r4,r0
        0x0800281e:    2500        .%      MOVS     r5,#0
        0x08002820:    4e09        .N      LDR      r6,[pc,#36] ; [0x8002848] = 0x40010034
        0x08002822:    4f0a        .O      LDR      r7,[pc,#40] ; [0x800284c] = 0x200107c8
        0x08002824:    4620         F      MOV      r0,r4
        0x08002826:    40e8        .@      LSRS     r0,r0,r5
        0x08002828:    07c0        ..      LSLS     r0,r0,#31
        0x0800282a:    d008        ..      BEQ      0x800283e ; fft_isr + 38
        0x0800282c:    2001        .       MOVS     r0,#1
        0x0800282e:    0200        ..      LSLS     r0,r0,#8
        0x08002830:    40a8        .@      LSLS     r0,r0,r5
        0x08002832:    6831        1h      LDR      r1,[r6,#0]
        0x08002834:    4301        .C      ORRS     r1,r1,r0
        0x08002836:    6031        1`      STR      r1,[r6,#0]
        0x08002838:    6839        9h      LDR      r1,[r7,#0]
        0x0800283a:    b2e8        ..      UXTB     r0,r5
        0x0800283c:    4788        .G      BLX      r1
        0x0800283e:    1c6d        m.      ADDS     r5,r5,#1
        0x08002840:    2d04        .-      CMP      r5,#4
        0x08002842:    d1ef        ..      BNE      0x8002824 ; fft_isr + 12
        0x08002844:    b001        ..      ADD      sp,sp,#4
        0x08002846:    bdf0        ..      POP      {r4-r7,pc}
    $d.51
    __arm_cp.25_0
        0x08002848:    40010034    4..@    DCD    1073807412
    __arm_cp.25_1
        0x0800284c:    200107c8    ...     DCD    536938440
    $t.13
    fft_rank_id_get
        0x08002850:    283f        ?(      CMP      r0,#0x3f
        0x08002852:    dc09        ..      BGT      0x8002868 ; fft_rank_id_get + 24
        0x08002854:    2807        .(      CMP      r0,#7
        0x08002856:    dd15        ..      BLE      0x8002884 ; fft_rank_id_get + 52
        0x08002858:    2808        .(      CMP      r0,#8
        0x0800285a:    d01f        ..      BEQ      0x800289c ; fft_rank_id_get + 76
        0x0800285c:    2810        .(      CMP      r0,#0x10
        0x0800285e:    d01f        ..      BEQ      0x80028a0 ; fft_rank_id_get + 80
        0x08002860:    2820         (      CMP      r0,#0x20
        0x08002862:    d127        '.      BNE      0x80028b4 ; fft_rank_id_get + 100
        0x08002864:    2005        .       MOVS     r0,#5
        0x08002866:    4770        pG      BX       lr
        0x08002868:    28ff        .(      CMP      r0,#0xff
        0x0800286a:    dd11        ..      BLE      0x8002890 ; fft_rank_id_get + 64
        0x0800286c:    2101        .!      MOVS     r1,#1
        0x0800286e:    020a        ..      LSLS     r2,r1,#8
        0x08002870:    4290        .B      CMP      r0,r2
        0x08002872:    d017        ..      BEQ      0x80028a4 ; fft_rank_id_get + 84
        0x08002874:    028a        ..      LSLS     r2,r1,#10
        0x08002876:    4290        .B      CMP      r0,r2
        0x08002878:    d016        ..      BEQ      0x80028a8 ; fft_rank_id_get + 88
        0x0800287a:    0249        I.      LSLS     r1,r1,#9
        0x0800287c:    4288        .B      CMP      r0,r1
        0x0800287e:    d119        ..      BNE      0x80028b4 ; fft_rank_id_get + 100
        0x08002880:    2009        .       MOVS     r0,#9
        0x08002882:    4770        pG      BX       lr
        0x08002884:    2802        .(      CMP      r0,#2
        0x08002886:    d011        ..      BEQ      0x80028ac ; fft_rank_id_get + 92
        0x08002888:    2804        .(      CMP      r0,#4
        0x0800288a:    d113        ..      BNE      0x80028b4 ; fft_rank_id_get + 100
        0x0800288c:    2002        .       MOVS     r0,#2
        0x0800288e:    4770        pG      BX       lr
        0x08002890:    2840        @(      CMP      r0,#0x40
        0x08002892:    d00d        ..      BEQ      0x80028b0 ; fft_rank_id_get + 96
        0x08002894:    2880        .(      CMP      r0,#0x80
        0x08002896:    d10d        ..      BNE      0x80028b4 ; fft_rank_id_get + 100
        0x08002898:    2007        .       MOVS     r0,#7
        0x0800289a:    4770        pG      BX       lr
        0x0800289c:    2003        .       MOVS     r0,#3
        0x0800289e:    4770        pG      BX       lr
        0x080028a0:    2004        .       MOVS     r0,#4
        0x080028a2:    4770        pG      BX       lr
        0x080028a4:    2008        .       MOVS     r0,#8
        0x080028a6:    4770        pG      BX       lr
        0x080028a8:    200a        .       MOVS     r0,#0xa
        0x080028aa:    4770        pG      BX       lr
        0x080028ac:    2001        .       MOVS     r0,#1
        0x080028ae:    4770        pG      BX       lr
        0x080028b0:    2006        .       MOVS     r0,#6
        0x080028b2:    4770        pG      BX       lr
        0x080028b4:    2000        .       MOVS     r0,#0
        0x080028b6:    43c0        .C      MVNS     r0,r0
        0x080028b8:    4770        pG      BX       lr
        0x080028ba:    0000        ..      MOVS     r0,r0
    fft_user_fft_cfg
        0x080028bc:    b5f0        ..      PUSH     {r4-r7,lr}
        0x080028be:    0884        ..      LSRS     r4,r0,#2
        0x080028c0:    2508        .%      MOVS     r5,#8
        0x080028c2:    4025        %@      ANDS     r5,r5,r4
        0x080028c4:    070c        ..      LSLS     r4,r1,#28
        0x080028c6:    0a24        $.      LSRS     r4,r4,#8
        0x080028c8:    0106        ..      LSLS     r6,r0,#4
        0x080028ca:    b2f6        ..      UXTB     r6,r6
        0x080028cc:    1934        4.      ADDS     r4,r6,r4
        0x080028ce:    1965        e.      ADDS     r5,r4,r5
        0x080028d0:    4c3b        ;L      LDR      r4,[pc,#236] ; [0x80029c0] = 0x40010014
        0x080028d2:    6826        &h      LDR      r6,[r4,#0]
        0x080028d4:    4f10        .O      LDR      r7,[pc,#64] ; [0x8002918] = 0xff0fff07
        0x080028d6:    4037        7@      ANDS     r7,r7,r6
        0x080028d8:    19ed        ..      ADDS     r5,r5,r7
        0x080028da:    6025        %`      STR      r5,[r4,#0]
        0x080028dc:    0c09        ..      LSRS     r1,r1,#16
        0x080028de:    1e49        I.      SUBS     r1,r1,#1
        0x080028e0:    4d0e        .M      LDR      r5,[pc,#56] ; [0x800291c] = 0x3ff
        0x080028e2:    400d        .@      ANDS     r5,r5,r1
        0x080028e4:    0511        ..      LSLS     r1,r2,#20
        0x080028e6:    4a0e        .J      LDR      r2,[pc,#56] ; [0x8002920] = 0x3ff00000
        0x080028e8:    1889        ..      ADDS     r1,r1,r2
        0x080028ea:    4011        .@      ANDS     r1,r1,r2
        0x080028ec:    1949        I.      ADDS     r1,r1,r5
        0x080028ee:    0980        ..      LSRS     r0,r0,#6
        0x080028f0:    4a0c        .J      LDR      r2,[pc,#48] ; [0x8002924] = 0xffc00
        0x080028f2:    4010        .@      ANDS     r0,r0,r2
        0x080028f4:    1880        ..      ADDS     r0,r0,r2
        0x080028f6:    4010        .@      ANDS     r0,r0,r2
        0x080028f8:    1808        ..      ADDS     r0,r1,r0
        0x080028fa:    6060        ``      STR      r0,[r4,#4]
        0x080028fc:    2003        .       MOVS     r0,#3
        0x080028fe:    0781        ..      LSLS     r1,r0,#30
        0x08002900:    9a05        ..      LDR      r2,[sp,#0x14]
        0x08002902:    0392        ..      LSLS     r2,r2,#14
        0x08002904:    1851        Q.      ADDS     r1,r2,r1
        0x08002906:    4a1f        .J      LDR      r2,[pc,#124] ; [0x8002984] = 0xffff0000
        0x08002908:    400a        .@      ANDS     r2,r2,r1
        0x0800290a:    0400        ..      LSLS     r0,r0,#16
        0x0800290c:    1818        ..      ADDS     r0,r3,r0
        0x0800290e:    0880        ..      LSRS     r0,r0,#2
        0x08002910:    b280        ..      UXTH     r0,r0
        0x08002912:    1880        ..      ADDS     r0,r0,r2
        0x08002914:    60a0        .`      STR      r0,[r4,#8]
        0x08002916:    bdf0        ..      POP      {r4-r7,pc}
    $d.47
    __arm_cp.23_1
        0x08002918:    ff0fff07    ....    DCD    4279238407
    __arm_cp.23_2
        0x0800291c:    000003ff    ....    DCD    1023
    __arm_cp.23_3
        0x08002920:    3ff00000    ...?    DCD    1072693248
    __arm_cp.23_4
        0x08002924:    000ffc00    ....    DCD    1047552
    __arm_cp.23_5
        0x08002928:    ffff0000    ....    DCD    4294901760
    $t.44
    fft_user_fft_frm_cfg
        0x0800292c:    b510        ..      PUSH     {r4,lr}
        0x0800292e:    4a07        .J      LDR      r2,[pc,#28] ; [0x800294c] = 0x40010018
        0x08002930:    6813        .h      LDR      r3,[r2,#0]
        0x08002932:    4c07        .L      LDR      r4,[pc,#28] ; [0x8002950] = 0xc00003ff
        0x08002934:    401c        .@      ANDS     r4,r4,r3
        0x08002936:    1e40        @.      SUBS     r0,r0,#1
        0x08002938:    0580        ..      LSLS     r0,r0,#22
        0x0800293a:    0b00        ..      LSRS     r0,r0,#12
        0x0800293c:    1e49        I.      SUBS     r1,r1,#1
        0x0800293e:    0589        ..      LSLS     r1,r1,#22
        0x08002940:    0889        ..      LSRS     r1,r1,#2
        0x08002942:    1808        ..      ADDS     r0,r1,r0
        0x08002944:    1900        ..      ADDS     r0,r0,r4
        0x08002946:    6010        .`      STR      r0,[r2,#0]
        0x08002948:    bd10        ..      POP      {r4,pc}
        0x0800294a:    46c0        .F      MOV      r8,r8
    $d.45
    __arm_cp.22_0
        0x0800294c:    40010018    ...@    DCD    1073807384
    __arm_cp.22_1
        0x08002950:    c00003ff    ....    DCD    3221226495
    $t.42
    fft_user_fft_inbuf_set
        0x08002954:    490c        .I      LDR      r1,[pc,#48] ; [0x8002988] = 0x4001001c
        0x08002956:    680a        .h      LDR      r2,[r1,#0]
        0x08002958:    4b0a        .K      LDR      r3,[pc,#40] ; [0x8002984] = 0xffff0000
        0x0800295a:    4013        .@      ANDS     r3,r3,r2
        0x0800295c:    2203        ."      MOVS     r2,#3
        0x0800295e:    0412        ..      LSLS     r2,r2,#16
        0x08002960:    1880        ..      ADDS     r0,r0,r2
        0x08002962:    0880        ..      LSRS     r0,r0,#2
        0x08002964:    b280        ..      UXTH     r0,r0
        0x08002966:    1818        ..      ADDS     r0,r3,r0
        0x08002968:    6008        .`      STR      r0,[r1,#0]
        0x0800296a:    4770        pG      BX       lr
    fft_user_fft_outbuf_set
        0x0800296c:    2103        .!      MOVS     r1,#3
        0x0800296e:    0789        ..      LSLS     r1,r1,#30
        0x08002970:    0380        ..      LSLS     r0,r0,#14
        0x08002972:    1840        @.      ADDS     r0,r0,r1
        0x08002974:    4903        .I      LDR      r1,[pc,#12] ; [0x8002984] = 0xffff0000
        0x08002976:    4001        .@      ANDS     r1,r1,r0
        0x08002978:    4803        .H      LDR      r0,[pc,#12] ; [0x8002988] = 0x4001001c
        0x0800297a:    6802        .h      LDR      r2,[r0,#0]
        0x0800297c:    b292        ..      UXTH     r2,r2
        0x0800297e:    1851        Q.      ADDS     r1,r2,r1
        0x08002980:    6001        .`      STR      r1,[r0,#0]
        0x08002982:    4770        pG      BX       lr
    $d.41
    __arm_cp.20_0
        0x08002984:    ffff0000    ....    DCD    4294901760
    __arm_cp.20_1
        0x08002988:    4001001c    ...@    DCD    1073807388
    $t.8
    fft_user_win_cfg
        0x0800298c:    0200        ..      LSLS     r0,r0,#8
        0x0800298e:    4904        .I      LDR      r1,[pc,#16] ; [0x80029a0] = 0xffe00
        0x08002990:    4001        .@      ANDS     r1,r1,r0
        0x08002992:    480b        .H      LDR      r0,[pc,#44] ; [0x80029c0] = 0x40010014
        0x08002994:    6802        .h      LDR      r2,[r0,#0]
        0x08002996:    4b03        .K      LDR      r3,[pc,#12] ; [0x80029a4] = 0xfff001ff
        0x08002998:    4013        .@      ANDS     r3,r3,r2
        0x0800299a:    1859        Y.      ADDS     r1,r3,r1
        0x0800299c:    6001        .`      STR      r1,[r0,#0]
        0x0800299e:    4770        pG      BX       lr
    $d.9
    __arm_cp.4_0
        0x080029a0:    000ffe00    ....    DCD    1048064
    __arm_cp.4_2
        0x080029a4:    fff001ff    ....    DCD    4293919231
    $t.6
    fft_user_win_enable
        0x080029a8:    1e41        A.      SUBS     r1,r0,#1
        0x080029aa:    4188        .A      SBCS     r0,r0,r1
        0x080029ac:    0200        ..      LSLS     r0,r0,#8
        0x080029ae:    2101        .!      MOVS     r1,#1
        0x080029b0:    0209        ..      LSLS     r1,r1,#8
        0x080029b2:    4a03        .J      LDR      r2,[pc,#12] ; [0x80029c0] = 0x40010014
        0x080029b4:    6813        .h      LDR      r3,[r2,#0]
        0x080029b6:    438b        .C      BICS     r3,r3,r1
        0x080029b8:    4303        .C      ORRS     r3,r3,r0
        0x080029ba:    6013        .`      STR      r3,[r2,#0]
        0x080029bc:    4770        pG      BX       lr
        0x080029be:    46c0        .F      MOV      r8,r8
    $d.7
    __arm_cp.3_0
        0x080029c0:    40010014    ...@    DCD    1073807380
    $t.86
    fmcw_afc_freq_set
        0x080029c4:    b570        p.      PUSH     {r4-r6,lr}
        0x080029c6:    4605        .F      MOV      r5,r0
        0x080029c8:    4e14        .N      LDR      r6,[pc,#80] ; [0x8002a1c] = 0x4010303d
        0x080029ca:    7830        0x      LDRB     r0,[r6,#0]
        0x080029cc:    247f        .$      MOVS     r4,#0x7f
        0x080029ce:    4020         @      ANDS     r0,r0,r4
        0x080029d0:    7030        0p      STRB     r0,[r6,#0]
        0x080029d2:    f7fffb77    ..w.    BL       clock_xtal_type_get ; 0x80020c4
        0x080029d6:    00c0        ..      LSLS     r0,r0,#3
        0x080029d8:    a111        ..      ADR      r1,{pc}+0x48 ; 0x8002a20
        0x080029da:    1808        ..      ADDS     r0,r1,r0
        0x080029dc:    00a9        ..      LSLS     r1,r5,#2
        0x080029de:    5841        AX      LDR      r1,[r0,r1]
        0x080029e0:    4813        .H      LDR      r0,[pc,#76] ; [0x8002a30] = 0x40103061
        0x080029e2:    7041        Ap      STRB     r1,[r0,#1]
        0x080029e4:    0a0a        ..      LSRS     r2,r1,#8
        0x080029e6:    7082        .p      STRB     r2,[r0,#2]
        0x080029e8:    03c9        ..      LSLS     r1,r1,#15
        0x080029ea:    0fc9        ..      LSRS     r1,r1,#31
        0x080029ec:    70c1        .p      STRB     r1,[r0,#3]
        0x080029ee:    21aa        .!      MOVS     r1,#0xaa
        0x080029f0:    7101        .q      STRB     r1,[r0,#4]
        0x080029f2:    2110        .!      MOVS     r1,#0x10
        0x080029f4:    7141        Aq      STRB     r1,[r0,#5]
        0x080029f6:    7801        .x      LDRB     r1,[r0,#0]
        0x080029f8:    2201        ."      MOVS     r2,#1
        0x080029fa:    430a        .C      ORRS     r2,r2,r1
        0x080029fc:    7002        .p      STRB     r2,[r0,#0]
        0x080029fe:    7981        .y      LDRB     r1,[r0,#6]
        0x08002a00:    07c9        ..      LSLS     r1,r1,#31
        0x08002a02:    d0fc        ..      BEQ      0x80029fe ; fmcw_afc_freq_set + 58
        0x08002a04:    7801        .x      LDRB     r1,[r0,#0]
        0x08002a06:    22fe        ."      MOVS     r2,#0xfe
        0x08002a08:    400a        .@      ANDS     r2,r2,r1
        0x08002a0a:    7002        .p      STRB     r2,[r0,#0]
        0x08002a0c:    79c0        .y      LDRB     r0,[r0,#7]
        0x08002a0e:    2180        .!      MOVS     r1,#0x80
        0x08002a10:    4301        .C      ORRS     r1,r1,r0
        0x08002a12:    7031        1p      STRB     r1,[r6,#0]
        0x08002a14:    4004        .@      ANDS     r4,r4,r0
        0x08002a16:    4620         F      MOV      r0,r4
        0x08002a18:    bd70        p.      POP      {r4-r6,pc}
        0x08002a1a:    46c0        .F      MOV      r8,r8
    $d.87
    __arm_cp.43_0
        0x08002a1c:    4010303d    =0.@    DCD    1074802749
    fmcw_afc_freq_set.cfg_Ntarget
        0x08002a20:    00002562    b%..    DCD    9570
        0x08002a24:    000026e9    .&..    DCD    9961
        0x08002a28:    00002e03    ....    DCD    11779
        0x08002a2c:    00002fe4    ./..    DCD    12260
    __arm_cp.43_2
        0x08002a30:    40103061    a0.@    DCD    1074802785
    $t.0
    fputc
        0x08002a34:    b580        ..      PUSH     {r7,lr}
        0x08002a36:    b2c1        ..      UXTB     r1,r0
        0x08002a38:    2000        .       MOVS     r0,#0
        0x08002a3a:    f002f993    ....    BL       uart_send_byte ; 0x8004d64
        0x08002a3e:    bd80        ..      POP      {r7,pc}
    gpio_init
        0x08002a40:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08002a42:    780b        .x      LDRB     r3,[r1,#0]
        0x08002a44:    2b03        .+      CMP      r3,#3
        0x08002a46:    d001        ..      BEQ      0x8002a4c ; gpio_init + 12
        0x08002a48:    224f        O"      MOVS     r2,#0x4f
        0x08002a4a:    e000        ..      B        0x8002a4e ; gpio_init + 14
        0x08002a4c:    220f        ."      MOVS     r2,#0xf
        0x08002a4e:    43d2        .C      MVNS     r2,r2
        0x08002a50:    1e5c        \.      SUBS     r4,r3,#1
        0x08002a52:    1e65        e.      SUBS     r5,r4,#1
        0x08002a54:    41ac        .A      SBCS     r4,r4,r5
        0x08002a56:    0064        d.      LSLS     r4,r4,#1
        0x08002a58:    1912        ..      ADDS     r2,r2,r4
        0x08002a5a:    784c        Lx      LDRB     r4,[r1,#1]
        0x08002a5c:    1e65        e.      SUBS     r5,r4,#1
        0x08002a5e:    426e        nB      RSBS     r6,r5,#0
        0x08002a60:    416e        nA      ADCS     r6,r6,r5
        0x08002a62:    00b5        ..      LSLS     r5,r6,#2
        0x08002a64:    1952        R.      ADDS     r2,r2,r5
        0x08002a66:    1ea4        ..      SUBS     r4,r4,#2
        0x08002a68:    4265        eB      RSBS     r5,r4,#0
        0x08002a6a:    4165        eA      ADCS     r5,r5,r4
        0x08002a6c:    00ec        ..      LSLS     r4,r5,#3
        0x08002a6e:    1912        ..      ADDS     r2,r2,r4
        0x08002a70:    2809        .(      CMP      r0,#9
        0x08002a72:    d807        ..      BHI      0x8002a84 ; gpio_init + 68
        0x08002a74:    2501        .%      MOVS     r5,#1
        0x08002a76:    4085        .@      LSLS     r5,r5,r0
        0x08002a78:    4c20         L      LDR      r4,[pc,#128] ; [0x8002afc] = 0x40105030
        0x08002a7a:    2b02        .+      CMP      r3,#2
        0x08002a7c:    d10f        ..      BNE      0x8002a9e ; gpio_init + 94
        0x08002a7e:    6866        fh      LDR      r6,[r4,#4]
        0x08002a80:    43ae        .C      BICS     r6,r6,r5
        0x08002a82:    e00e        ..      B        0x8002aa2 ; gpio_init + 98
        0x08002a84:    2810        .(      CMP      r0,#0x10
        0x08002a86:    d81b        ..      BHI      0x8002ac0 ; gpio_init + 128
        0x08002a88:    4604        .F      MOV      r4,r0
        0x08002a8a:    3c0a        .<      SUBS     r4,r4,#0xa
        0x08002a8c:    b2e4        ..      UXTB     r4,r4
        0x08002a8e:    2601        .&      MOVS     r6,#1
        0x08002a90:    40a6        .@      LSLS     r6,r6,r4
        0x08002a92:    4c19        .L      LDR      r4,[pc,#100] ; [0x8002af8] = 0x40103844
        0x08002a94:    79a5        .y      LDRB     r5,[r4,#6]
        0x08002a96:    2b02        .+      CMP      r3,#2
        0x08002a98:    d014        ..      BEQ      0x8002ac4 ; gpio_init + 132
        0x08002a9a:    4335        5C      ORRS     r5,r5,r6
        0x08002a9c:    e013        ..      B        0x8002ac6 ; gpio_init + 134
        0x08002a9e:    6866        fh      LDR      r6,[r4,#4]
        0x08002aa0:    432e        .C      ORRS     r6,r6,r5
        0x08002aa2:    6066        f`      STR      r6,[r4,#4]
        0x08002aa4:    0785        ..      LSLS     r5,r0,#30
        0x08002aa6:    0eed        ..      LSRS     r5,r5,#27
        0x08002aa8:    26ff        .&      MOVS     r6,#0xff
        0x08002aaa:    40ae        .@      LSLS     r6,r6,r5
        0x08002aac:    27fc        .'      MOVS     r7,#0xfc
        0x08002aae:    4007        .@      ANDS     r7,r7,r0
        0x08002ab0:    19e4        ..      ADDS     r4,r4,r7
        0x08002ab2:    68e7        .h      LDR      r7,[r4,#0xc]
        0x08002ab4:    43b7        .C      BICS     r7,r7,r6
        0x08002ab6:    b2d2        ..      UXTB     r2,r2
        0x08002ab8:    40aa        .@      LSLS     r2,r2,r5
        0x08002aba:    433a        :C      ORRS     r2,r2,r7
        0x08002abc:    60e2        .`      STR      r2,[r4,#0xc]
        0x08002abe:    e006        ..      B        0x8002ace ; gpio_init + 142
        0x08002ac0:    2201        ."      MOVS     r2,#1
        0x08002ac2:    e017        ..      B        0x8002af4 ; gpio_init + 180
        0x08002ac4:    43b5        .C      BICS     r5,r5,r6
        0x08002ac6:    71a5        .q      STRB     r5,[r4,#6]
        0x08002ac8:    5d03        .]      LDRB     r3,[r0,r4]
        0x08002aca:    5502        .U      STRB     r2,[r0,r4]
        0x08002acc:    780b        .x      LDRB     r3,[r1,#0]
        0x08002ace:    2200        ."      MOVS     r2,#0
        0x08002ad0:    280c        .(      CMP      r0,#0xc
        0x08002ad2:    d00f        ..      BEQ      0x8002af4 ; gpio_init + 180
        0x08002ad4:    2b02        .+      CMP      r3,#2
        0x08002ad6:    d10d        ..      BNE      0x8002af4 ; gpio_init + 180
        0x08002ad8:    280c        .(      CMP      r0,#0xc
        0x08002ada:    d900        ..      BLS      0x8002ade ; gpio_init + 158
        0x08002adc:    1e40        @.      SUBS     r0,r0,#1
        0x08002ade:    0640        @.      LSLS     r0,r0,#25
        0x08002ae0:    0e00        ..      LSRS     r0,r0,#24
        0x08002ae2:    7889        .x      LDRB     r1,[r1,#2]
        0x08002ae4:    4081        .@      LSLS     r1,r1,r0
        0x08002ae6:    2303        .#      MOVS     r3,#3
        0x08002ae8:    4083        .@      LSLS     r3,r3,r0
        0x08002aea:    4804        .H      LDR      r0,[pc,#16] ; [0x8002afc] = 0x40105030
        0x08002aec:    6804        .h      LDR      r4,[r0,#0]
        0x08002aee:    439c        .C      BICS     r4,r4,r3
        0x08002af0:    430c        .C      ORRS     r4,r4,r1
        0x08002af2:    6004        .`      STR      r4,[r0,#0]
        0x08002af4:    4610        .F      MOV      r0,r2
        0x08002af6:    bdf0        ..      POP      {r4-r7,pc}
    $d.23
    __arm_cp.12_0
        0x08002af8:    40103844    D8.@    DCD    1074804804
    __arm_cp.12_1
        0x08002afc:    40105030    0P.@    DCD    1074810928
    $t.28
    gpio_irq_hdl
        0x08002b00:    b580        ..      PUSH     {r7,lr}
        0x08002b02:    0080        ..      LSLS     r0,r0,#2
        0x08002b04:    490c        .I      LDR      r1,[pc,#48] ; [0x8002b38] = 0x20010800
        0x08002b06:    5808        .X      LDR      r0,[r1,r0]
        0x08002b08:    2800        .(      CMP      r0,#0
        0x08002b0a:    d000        ..      BEQ      0x8002b0e ; gpio_irq_hdl + 14
        0x08002b0c:    4780        .G      BLX      r0
        0x08002b0e:    bd80        ..      POP      {r7,pc}
    gpio_isr
        0x08002b10:    b570        p.      PUSH     {r4-r6,lr}
        0x08002b12:    4808        .H      LDR      r0,[pc,#32] ; [0x8002b34] = 0x40104038
        0x08002b14:    6805        .h      LDR      r5,[r0,#0]
        0x08002b16:    2400        .$      MOVS     r4,#0
        0x08002b18:    4e07        .N      LDR      r6,[pc,#28] ; [0x8002b38] = 0x20010800
        0x08002b1a:    07e8        ..      LSLS     r0,r5,#31
        0x08002b1c:    d003        ..      BEQ      0x8002b26 ; gpio_isr + 22
        0x08002b1e:    5930        0Y      LDR      r0,[r6,r4]
        0x08002b20:    2800        .(      CMP      r0,#0
        0x08002b22:    d000        ..      BEQ      0x8002b26 ; gpio_isr + 22
        0x08002b24:    4780        .G      BLX      r0
        0x08002b26:    1d24        $.      ADDS     r4,r4,#4
        0x08002b28:    0428        (.      LSLS     r0,r5,#16
        0x08002b2a:    0c45        E.      LSRS     r5,r0,#17
        0x08002b2c:    2c40        @,      CMP      r4,#0x40
        0x08002b2e:    d1f4        ..      BNE      0x8002b1a ; gpio_isr + 10
        0x08002b30:    bd70        p.      POP      {r4-r6,pc}
        0x08002b32:    46c0        .F      MOV      r8,r8
    $d.31
    __arm_cp.15_0
        0x08002b34:    40104038    8@.@    DCD    1074806840
    __arm_cp.15_1
        0x08002b38:    20010800    ...     DCD    536938496
    $t.0
    hal_clk_init
        0x08002b3c:    b510        ..      PUSH     {r4,lr}
        0x08002b3e:    4604        .F      MOV      r4,r0
        0x08002b40:    f7fffaae    ....    BL       clock_init ; 0x80020a0
        0x08002b44:    f7fffabe    ....    BL       clock_xtal_type_get ; 0x80020c4
        0x08002b48:    1e41        A.      SUBS     r1,r0,#1
        0x08002b4a:    4188        .A      SBCS     r0,r0,r1
        0x08002b4c:    4903        .I      LDR      r1,[pc,#12] ; [0x8002b5c] = 0x200107f4
        0x08002b4e:    7008        .p      STRB     r0,[r1,#0]
        0x08002b50:    f000fe02    ....    BL       pll_ana_clk_config ; 0x8003758
        0x08002b54:    4620         F      MOV      r0,r4
        0x08002b56:    f000fb79    ..y.    BL       hal_setup_clk ; 0x800324c
        0x08002b5a:    bd10        ..      POP      {r4,pc}
    $d.1
    __arm_cp.0_0
        0x08002b5c:    200107f4    ...     DCD    536938484
    $t.10
    hal_dualtimer_delay_ms
        0x08002b60:    b580        ..      PUSH     {r7,lr}
        0x08002b62:    217d        }!      MOVS     r1,#0x7d
        0x08002b64:    00c9        ..      LSLS     r1,r1,#3
        0x08002b66:    4348        HC      MULS     r0,r1,r0
        0x08002b68:    f000f802    ....    BL       hal_dualtimer_delay_us ; 0x8002b70
        0x08002b6c:    bd80        ..      POP      {r7,pc}
        0x08002b6e:    0000        ..      MOVS     r0,r0
    hal_dualtimer_delay_us
        0x08002b70:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x08002b72:    b082        ..      SUB      sp,sp,#8
        0x08002b74:    4605        .F      MOV      r5,r0
        0x08002b76:    f7fff96b    ..k.    BL       clk_mcu_get ; 0x8001e50
        0x08002b7a:    490a        .I      LDR      r1,[pc,#40] ; [0x8002ba4] = 0xf4240
        0x08002b7c:    f7fdfe0a    ....    BL       __aeabi_uidiv ; 0x8000794
        0x08002b80:    4604        .F      MOV      r4,r0
        0x08002b82:    436c        lC      MULS     r4,r5,r4
        0x08002b84:    d00b        ..      BEQ      0x8002b9e ; hal_dualtimer_delay_us + 46
        0x08002b86:    2001        .       MOVS     r0,#1
        0x08002b88:    f7fffc20    .. .    BL       dualtimer_get_value ; 0x80023cc
        0x08002b8c:    4605        .F      MOV      r5,r0
        0x08002b8e:    2001        .       MOVS     r0,#1
        0x08002b90:    f7fffc1c    ....    BL       dualtimer_get_value ; 0x80023cc
        0x08002b94:    9001        ..      STR      r0,[sp,#4]
        0x08002b96:    9801        ..      LDR      r0,[sp,#4]
        0x08002b98:    1a28        (.      SUBS     r0,r5,r0
        0x08002b9a:    42a0        .B      CMP      r0,r4
        0x08002b9c:    d3f7        ..      BCC      0x8002b8e ; hal_dualtimer_delay_us + 30
        0x08002b9e:    b002        ..      ADD      sp,sp,#8
        0x08002ba0:    bdb0        ..      POP      {r4,r5,r7,pc}
        0x08002ba2:    46c0        .F      MOV      r8,r8
    $d.9
    __arm_cp.5_0
        0x08002ba4:    000f4240    @B..    DCD    1000000
    $t.0
    hal_dualtimer_init
        0x08002ba8:    b570        p.      PUSH     {r4-r6,lr}
        0x08002baa:    b082        ..      SUB      sp,sp,#8
        0x08002bac:    f7fffc2c    ..,.    BL       dualtimer_init ; 0x8002408
        0x08002bb0:    466d        mF      MOV      r5,sp
        0x08002bb2:    4628        (F      MOV      r0,r5
        0x08002bb4:    f7fffc02    ....    BL       dualtimer_get_default_config ; 0x80023bc
        0x08002bb8:    2401        .$      MOVS     r4,#1
        0x08002bba:    702c        ,p      STRB     r4,[r5,#0]
        0x08002bbc:    806c        l.      STRH     r4,[r5,#2]
        0x08002bbe:    2600        .&      MOVS     r6,#0
        0x08002bc0:    4628        (F      MOV      r0,r5
        0x08002bc2:    4631        1F      MOV      r1,r6
        0x08002bc4:    f7fffc24    ..$.    BL       dualtimer_set_config ; 0x8002410
        0x08002bc8:    4628        (F      MOV      r0,r5
        0x08002bca:    f7fffbf7    ....    BL       dualtimer_get_default_config ; 0x80023bc
        0x08002bce:    70ee        .p      STRB     r6,[r5,#3]
        0x08002bd0:    702c        ,p      STRB     r4,[r5,#0]
        0x08002bd2:    4628        (F      MOV      r0,r5
        0x08002bd4:    4621        !F      MOV      r1,r4
        0x08002bd6:    f7fffc1b    ....    BL       dualtimer_set_config ; 0x8002410
        0x08002bda:    4630        0F      MOV      r0,r6
        0x08002bdc:    f7fffc34    ..4.    BL       dualtimer_start ; 0x8002448
        0x08002be0:    4620         F      MOV      r0,r4
        0x08002be2:    f7fffc31    ..1.    BL       dualtimer_start ; 0x8002448
        0x08002be6:    4803        .H      LDR      r0,[pc,#12] ; [0x8002bf4] = 0xe000e280
        0x08002be8:    2110        .!      MOVS     r1,#0x10
        0x08002bea:    6001        .`      STR      r1,[r0,#0]
        0x08002bec:    4802        .H      LDR      r0,[pc,#8] ; [0x8002bf8] = 0xe000e100
        0x08002bee:    6001        .`      STR      r1,[r0,#0]
        0x08002bf0:    b002        ..      ADD      sp,sp,#8
        0x08002bf2:    bd70        p.      POP      {r4-r6,pc}
    $d.1
    __arm_cp.0_0
        0x08002bf4:    e000e280    ....    DCD    3758154368
    __arm_cp.0_1
        0x08002bf8:    e000e100    ....    DCD    3758153984
    $t.0
    hal_fft_init
        0x08002bfc:    b580        ..      PUSH     {r7,lr}
        0x08002bfe:    2000        .       MOVS     r0,#0
        0x08002c00:    2170        p!      MOVS     r1,#0x70
        0x08002c02:    f7fff82d    ..-.    BL       at_malloc_pool ; 0x8001c60
        0x08002c06:    4601        .F      MOV      r1,r0
        0x08002c08:    48dc        .H      LDR      r0,[pc,#880] ; [0x8002f7c] = 0x200107cc
        0x08002c0a:    6001        .`      STR      r1,[r0,#0]
        0x08002c0c:    2001        .       MOVS     r0,#1
        0x08002c0e:    f002f937    ..7.    BL       ulp_mem_set_addr ; 0x8004e80
        0x08002c12:    f7fffd7f    ....    BL       fft_dev_init ; 0x8002714
        0x08002c16:    4802        .H      LDR      r0,[pc,#8] ; [0x8002c20] = 0x8003405
        0x08002c18:    f7fffdc8    ....    BL       fft_irq_callback_set ; 0x80027ac
        0x08002c1c:    bd80        ..      POP      {r7,pc}
        0x08002c1e:    46c0        .F      MOV      r8,r8
    $d.1
    __arm_cp.0_1
        0x08002c20:    08003405    .4..    DCD    134231045
    $t.9
    hal_fft_set_config
        0x08002c24:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08002c26:    b08b        ..      SUB      sp,sp,#0x2c
        0x08002c28:    2807        .(      CMP      r0,#7
        0x08002c2a:    d900        ..      BLS      0x8002c2e ; hal_fft_set_config + 10
        0x08002c2c:    e1a3        ..      B        0x8002f76 ; hal_fft_set_config + 850
        0x08002c2e:    460c        .F      MOV      r4,r1
        0x08002c30:    0080        ..      LSLS     r0,r0,#2
        0x08002c32:    a101        ..      ADR      r1,{pc}+6 ; 0x8002c38
        0x08002c34:    5808        .X      LDR      r0,[r1,r0]
        0x08002c36:    4687        .F      MOV      pc,r0
    $d.10
        0x08002c38:    08002c59    Y,..    DCD    134229081
        0x08002c3c:    08002c65    e,..    DCD    134229093
        0x08002c40:    08002c83    .,..    DCD    134229123
        0x08002c44:    08002cdd    .,..    DCD    134229213
        0x08002c48:    08002cfb    .,..    DCD    134229243
        0x08002c4c:    08002d07    .-..    DCD    134229255
        0x08002c50:    08002e11    ....    DCD    134229521
        0x08002c54:    08002dfb    .-..    DCD    134229499
    $t.11
        0x08002c58:    8825        %.      LDRH     r5,[r4,#0]
        0x08002c5a:    07e8        ..      LSLS     r0,r5,#31
        0x08002c5c:    d000        ..      BEQ      0x8002c60 ; hal_fft_set_config + 60
        0x08002c5e:    e0fb        ..      B        0x8002e58 ; hal_fft_set_config + 564
        0x08002c60:    2000        .       MOVS     r0,#0
        0x08002c62:    e11d        ..      B        0x8002ea0 ; hal_fft_set_config + 636
        0x08002c64:    7820         x      LDRB     r0,[r4,#0]
        0x08002c66:    1e41        A.      SUBS     r1,r0,#1
        0x08002c68:    4188        .A      SBCS     r0,r0,r1
        0x08002c6a:    7861        ax      LDRB     r1,[r4,#1]
        0x08002c6c:    f7fffe9c    ....    BL       fft_user_win_enable ; 0x80029a8
        0x08002c70:    7820         x      LDRB     r0,[r4,#0]
        0x08002c72:    2800        .(      CMP      r0,#0
        0x08002c74:    d100        ..      BNE      0x8002c78 ; hal_fft_set_config + 84
        0x08002c76:    e17e        ~.      B        0x8002f76 ; hal_fft_set_config + 850
        0x08002c78:    7861        ax      LDRB     r1,[r4,#1]
        0x08002c7a:    6860        `h      LDR      r0,[r4,#4]
        0x08002c7c:    f7fffe86    ....    BL       fft_user_win_cfg ; 0x800298c
        0x08002c80:    e179        y.      B        0x8002f76 ; hal_fft_set_config + 850
        0x08002c82:    8860        `.      LDRH     r0,[r4,#2]
        0x08002c84:    f7fffde4    ....    BL       fft_rank_id_get ; 0x8002850
        0x08002c88:    9007        ..      STR      r0,[sp,#0x1c]
        0x08002c8a:    88a0        ..      LDRH     r0,[r4,#4]
        0x08002c8c:    900a        ..      STR      r0,[sp,#0x28]
        0x08002c8e:    8827        '.      LDRH     r7,[r4,#0]
        0x08002c90:    48ba        .H      LDR      r0,[pc,#744] ; [0x8002f7c] = 0x200107cc
        0x08002c92:    6800        .h      LDR      r0,[r0,#0]
        0x08002c94:    6961        ai      LDR      r1,[r4,#0x14]
        0x08002c96:    6681        .f      STR      r1,[r0,#0x68]
        0x08002c98:    8820         .      LDRH     r0,[r4,#0]
        0x08002c9a:    2501        .%      MOVS     r5,#1
        0x08002c9c:    4028        (@      ANDS     r0,r0,r5
        0x08002c9e:    68e1        .h      LDR      r1,[r4,#0xc]
        0x08002ca0:    9109        ..      STR      r1,[sp,#0x24]
        0x08002ca2:    8921        !.      LDRH     r1,[r4,#8]
        0x08002ca4:    9108        ..      STR      r1,[sp,#0x20]
        0x08002ca6:    88e6        ..      LDRH     r6,[r4,#6]
        0x08002ca8:    6924        $i      LDR      r4,[r4,#0x10]
        0x08002caa:    f7fffd75    ..u.    BL       fft_input_data_type_set ; 0x8002798
        0x08002cae:    9400        ..      STR      r4,[sp,#0]
        0x08002cb0:    201f        .       MOVS     r0,#0x1f
        0x08002cb2:    9907        ..      LDR      r1,[sp,#0x1c]
        0x08002cb4:    4008        .@      ANDS     r0,r0,r1
        0x08002cb6:    0139        9.      LSLS     r1,r7,#4
        0x08002cb8:    2220         "      MOVS     r2,#0x20
        0x08002cba:    400a        .@      ANDS     r2,r2,r1
        0x08002cbc:    1810        ..      ADDS     r0,r2,r0
        0x08002cbe:    990a        ..      LDR      r1,[sp,#0x28]
        0x08002cc0:    0409        ..      LSLS     r1,r1,#16
        0x08002cc2:    1840        @.      ADDS     r0,r0,r1
        0x08002cc4:    08b9        ..      LSRS     r1,r7,#2
        0x08002cc6:    0432        2.      LSLS     r2,r6,#16
        0x08002cc8:    1851        Q.      ADDS     r1,r2,r1
        0x08002cca:    9a08        ..      LDR      r2,[sp,#0x20]
        0x08002ccc:    9b09        ..      LDR      r3,[sp,#0x24]
        0x08002cce:    f7fffdf5    ....    BL       fft_user_fft_cfg ; 0x80028bc
        0x08002cd2:    2103        .!      MOVS     r1,#3
        0x08002cd4:    4628        (F      MOV      r0,r5
        0x08002cd6:    f7fffd6d    ..m.    BL       fft_irq_enable ; 0x80027b4
        0x08002cda:    e14c        L.      B        0x8002f76 ; hal_fft_set_config + 850
        0x08002cdc:    7820         x      LDRB     r0,[r4,#0]
        0x08002cde:    1e41        A.      SUBS     r1,r0,#1
        0x08002ce0:    4188        .A      SBCS     r0,r0,r1
        0x08002ce2:    7861        ax      LDRB     r1,[r4,#1]
        0x08002ce4:    f7fffcf4    ....    BL       fft_adc_win_enable ; 0x80026d0
        0x08002ce8:    7820         x      LDRB     r0,[r4,#0]
        0x08002cea:    2800        .(      CMP      r0,#0
        0x08002cec:    d100        ..      BNE      0x8002cf0 ; hal_fft_set_config + 204
        0x08002cee:    e142        B.      B        0x8002f76 ; hal_fft_set_config + 850
        0x08002cf0:    7861        ax      LDRB     r1,[r4,#1]
        0x08002cf2:    6860        `h      LDR      r0,[r4,#4]
        0x08002cf4:    f7fffcd6    ....    BL       fft_adc_win_cfg ; 0x80026a4
        0x08002cf8:    e13d        =.      B        0x8002f76 ; hal_fft_set_config + 850
        0x08002cfa:    8827        '.      LDRH     r7,[r4,#0]
        0x08002cfc:    07f8        ..      LSLS     r0,r7,#31
        0x08002cfe:    d000        ..      BEQ      0x8002d02 ; hal_fft_set_config + 222
        0x08002d00:    e0d7        ..      B        0x8002eb2 ; hal_fft_set_config + 654
        0x08002d02:    2000        .       MOVS     r0,#0
        0x08002d04:    e11b        ..      B        0x8002f3e ; hal_fft_set_config + 794
        0x08002d06:    7821        !x      LDRB     r1,[r4,#0]
        0x08002d08:    07c8        ..      LSLS     r0,r1,#31
        0x08002d0a:    d100        ..      BNE      0x8002d0e ; hal_fft_set_config + 234
        0x08002d0c:    e12e        ..      B        0x8002f6c ; hal_fft_set_config + 840
        0x08002d0e:    489b        .H      LDR      r0,[pc,#620] ; [0x8002f7c] = 0x200107cc
        0x08002d10:    6805        .h      LDR      r5,[r0,#0]
        0x08002d12:    7860        `x      LDRB     r0,[r4,#1]
        0x08002d14:    9107        ..      STR      r1,[sp,#0x1c]
        0x08002d16:    78a1        .x      LDRB     r1,[r4,#2]
        0x08002d18:    0209        ..      LSLS     r1,r1,#8
        0x08002d1a:    1808        ..      ADDS     r0,r1,r0
        0x08002d1c:    78e1        .x      LDRB     r1,[r4,#3]
        0x08002d1e:    7922        "y      LDRB     r2,[r4,#4]
        0x08002d20:    0212        ..      LSLS     r2,r2,#8
        0x08002d22:    1851        Q.      ADDS     r1,r2,r1
        0x08002d24:    0409        ..      LSLS     r1,r1,#16
        0x08002d26:    180f        ..      ADDS     r7,r1,r0
        0x08002d28:    0e38        8.      LSRS     r0,r7,#24
        0x08002d2a:    7961        ay      LDRB     r1,[r4,#5]
        0x08002d2c:    79a2        .y      LDRB     r2,[r4,#6]
        0x08002d2e:    0212        ..      LSLS     r2,r2,#8
        0x08002d30:    1851        Q.      ADDS     r1,r2,r1
        0x08002d32:    79e2        .y      LDRB     r2,[r4,#7]
        0x08002d34:    0412        ..      LSLS     r2,r2,#16
        0x08002d36:    188e        ..      ADDS     r6,r1,r2
        0x08002d38:    0231        1.      LSLS     r1,r6,#8
        0x08002d3a:    1840        @.      ADDS     r0,r0,r1
        0x08002d3c:    b280        ..      UXTH     r0,r0
        0x08002d3e:    f7fffd87    ....    BL       fft_rank_id_get ; 0x8002850
        0x08002d42:    900a        ..      STR      r0,[sp,#0x28]
        0x08002d44:    0a30        0.      LSRS     r0,r6,#8
        0x08002d46:    f7fffd83    ....    BL       fft_rank_id_get ; 0x8002850
        0x08002d4a:    9006        ..      STR      r0,[sp,#0x18]
        0x08002d4c:    89a0        ..      LDRH     r0,[r4,#0xc]
        0x08002d4e:    8961        a.      LDRH     r1,[r4,#0xa]
        0x08002d50:    9008        ..      STR      r0,[sp,#0x20]
        0x08002d52:    9109        ..      STR      r1,[sp,#0x24]
        0x08002d54:    4348        HC      MULS     r0,r1,r0
        0x08002d56:    0081        ..      LSLS     r1,r0,#2
        0x08002d58:    6469        id      STR      r1,[r5,#0x44]
        0x08002d5a:    7820         x      LDRB     r0,[r4,#0]
        0x08002d5c:    4a88        .J      LDR      r2,[pc,#544] ; [0x8002f80] = 0x8002761
        0x08002d5e:    652a        *e      STR      r2,[r5,#0x50]
        0x08002d60:    6926        &i      LDR      r6,[r4,#0x10]
        0x08002d62:    642e        .d      STR      r6,[r5,#0x40]
        0x08002d64:    63ae        .c      STR      r6,[r5,#0x38]
        0x08002d66:    0700        ..      LSLS     r0,r0,#28
        0x08002d68:    0fc0        ..      LSRS     r0,r0,#31
        0x08002d6a:    4348        HC      MULS     r0,r1,r0
        0x08002d6c:    1840        @.      ADDS     r0,r0,r1
        0x08002d6e:    6468        hd      STR      r0,[r5,#0x44]
        0x08002d70:    08fa        ..      LSRS     r2,r7,#3
        0x08002d72:    237f        .#      MOVS     r3,#0x7f
        0x08002d74:    025b        [.      LSLS     r3,r3,#9
        0x08002d76:    4013        .@      ANDS     r3,r3,r2
        0x08002d78:    9305        ..      STR      r3,[sp,#0x14]
        0x08002d7a:    067a        z.      LSLS     r2,r7,#25
        0x08002d7c:    0dd2        ..      LSRS     r2,r2,#23
        0x08002d7e:    9204        ..      STR      r2,[sp,#0x10]
        0x08002d80:    1989        ..      ADDS     r1,r1,r6
        0x08002d82:    9103        ..      STR      r1,[sp,#0xc]
        0x08002d84:    9907        ..      LDR      r1,[sp,#0x1c]
        0x08002d86:    088f        ..      LSRS     r7,r1,#2
        0x08002d88:    8921        !.      LDRH     r1,[r4,#8]
        0x08002d8a:    9107        ..      STR      r1,[sp,#0x1c]
        0x08002d8c:    7821        !x      LDRB     r1,[r4,#0]
        0x08002d8e:    2920         )      CMP      r1,#0x20
        0x08002d90:    d302        ..      BCC      0x8002d98 ; hal_fft_set_config + 372
        0x08002d92:    6961        ai      LDR      r1,[r4,#0x14]
        0x08002d94:    64a9        .d      STR      r1,[r5,#0x48]
        0x08002d96:    0040        @.      LSLS     r0,r0,#1
        0x08002d98:    1980        ..      ADDS     r0,r0,r6
        0x08002d9a:    63e8        .c      STR      r0,[r5,#0x3c]
        0x08002d9c:    69a0        .i      LDR      r0,[r4,#0x18]
        0x08002d9e:    64e8        .d      STR      r0,[r5,#0x4c]
        0x08002da0:    7820         x      LDRB     r0,[r4,#0]
        0x08002da2:    2102        .!      MOVS     r1,#2
        0x08002da4:    4001        .@      ANDS     r1,r1,r0
        0x08002da6:    0848        H.      LSRS     r0,r1,#1
        0x08002da8:    f7fffcaa    ....    BL       fft_dc_cut_enable ; 0x8002700
        0x08002dac:    9803        ..      LDR      r0,[sp,#0xc]
        0x08002dae:    9000        ..      STR      r0,[sp,#0]
        0x08002db0:    9806        ..      LDR      r0,[sp,#0x18]
        0x08002db2:    b280        ..      UXTH     r0,r0
        0x08002db4:    9907        ..      LDR      r1,[sp,#0x1c]
        0x08002db6:    0409        ..      LSLS     r1,r1,#16
        0x08002db8:    1809        ..      ADDS     r1,r1,r0
        0x08002dba:    9808        ..      LDR      r0,[sp,#0x20]
        0x08002dbc:    0400        ..      LSLS     r0,r0,#16
        0x08002dbe:    9a09        ..      LDR      r2,[sp,#0x24]
        0x08002dc0:    1882        ..      ADDS     r2,r0,r2
        0x08002dc2:    2003        .       MOVS     r0,#3
        0x08002dc4:    4007        .@      ANDS     r7,r7,r0
        0x08002dc6:    980a        ..      LDR      r0,[sp,#0x28]
        0x08002dc8:    0400        ..      LSLS     r0,r0,#16
        0x08002dca:    19c0        ..      ADDS     r0,r0,r7
        0x08002dcc:    9b04        ..      LDR      r3,[sp,#0x10]
        0x08002dce:    4318        .C      ORRS     r0,r0,r3
        0x08002dd0:    9b05        ..      LDR      r3,[sp,#0x14]
        0x08002dd2:    4318        .C      ORRS     r0,r0,r3
        0x08002dd4:    4633        3F      MOV      r3,r6
        0x08002dd6:    f7fffbad    ....    BL       fft_adc_2d_fft_cfg ; 0x8002534
        0x08002dda:    7820         x      LDRB     r0,[r4,#0]
        0x08002ddc:    06c0        ..      LSLS     r0,r0,#27
        0x08002dde:    d500        ..      BPL      0x8002de2 ; hal_fft_set_config + 446
        0x08002de0:    e0b6        ..      B        0x8002f50 ; hal_fft_set_config + 812
        0x08002de2:    2500        .%      MOVS     r5,#0
        0x08002de4:    4628        (F      MOV      r0,r5
        0x08002de6:    f7feff95    ....    BL       cfar_enable ; 0x8001d14
        0x08002dea:    4628        (F      MOV      r0,r5
        0x08002dec:    f7feff9e    ....    BL       cfar_irq_enable ; 0x8001d2c
        0x08002df0:    2001        .       MOVS     r0,#1
        0x08002df2:    2102        .!      MOVS     r1,#2
        0x08002df4:    f7fffcde    ....    BL       fft_irq_enable ; 0x80027b4
        0x08002df8:    e0b8        ..      B        0x8002f6c ; hal_fft_set_config + 840
        0x08002dfa:    6860        `h      LDR      r0,[r4,#4]
        0x08002dfc:    f7fffdb6    ....    BL       fft_user_fft_outbuf_set ; 0x800296c
        0x08002e00:    6820         h      LDR      r0,[r4,#0]
        0x08002e02:    f7fffda7    ....    BL       fft_user_fft_inbuf_set ; 0x8002954
        0x08002e06:    8961        a.      LDRH     r1,[r4,#0xa]
        0x08002e08:    8920         .      LDRH     r0,[r4,#8]
        0x08002e0a:    f7fffd8f    ....    BL       fft_user_fft_frm_cfg ; 0x800292c
        0x08002e0e:    e0b2        ..      B        0x8002f76 ; hal_fft_set_config + 850
        0x08002e10:    78a2        .x      LDRB     r2,[r4,#2]
        0x08002e12:    7865        ex      LDRB     r5,[r4,#1]
        0x08002e14:    7820         x      LDRB     r0,[r4,#0]
        0x08002e16:    0846        F.      LSRS     r6,r0,#1
        0x08002e18:    4628        (F      MOV      r0,r5
        0x08002e1a:    4631        1F      MOV      r1,r6
        0x08002e1c:    f7feffc4    ....    BL       cfar_thr_hw_adapt ; 0x8001da8
        0x08002e20:    70a0        .p      STRB     r0,[r4,#2]
        0x08002e22:    78e2        .x      LDRB     r2,[r4,#3]
        0x08002e24:    4628        (F      MOV      r0,r5
        0x08002e26:    4631        1F      MOV      r1,r6
        0x08002e28:    f7feffbe    ....    BL       cfar_thr_hw_adapt ; 0x8001da8
        0x08002e2c:    70e0        .p      STRB     r0,[r4,#3]
        0x08002e2e:    79e2        .y      LDRB     r2,[r4,#7]
        0x08002e30:    7961        ay      LDRB     r1,[r4,#5]
        0x08002e32:    79a0        .y      LDRB     r0,[r4,#6]
        0x08002e34:    f7feffb8    ....    BL       cfar_thr_hw_adapt ; 0x8001da8
        0x08002e38:    71e0        .q      STRB     r0,[r4,#7]
        0x08002e3a:    6860        `h      LDR      r0,[r4,#4]
        0x08002e3c:    f7feffee    ....    BL       cfar_vel_dim_cfg ; 0x8001e1c
        0x08002e40:    6820         h      LDR      r0,[r4,#0]
        0x08002e42:    f7feff93    ....    BL       cfar_range_dim_cfg ; 0x8001d6c
        0x08002e46:    68a0        .h      LDR      r0,[r4,#8]
        0x08002e48:    f7feff46    ..F.    BL       cfar_abs_threshold_cfg ; 0x8001cd8
        0x08002e4c:    4622        "F      MOV      r2,r4
        0x08002e4e:    320c        .2      ADDS     r2,r2,#0xc
        0x08002e50:    ca07        ..      LDM      r2,{r0-r2}
        0x08002e52:    f7feff47    ..G.    BL       cfar_det_bmap_addr_cfg ; 0x8001ce4
        0x08002e56:    e08e        ..      B        0x8002f76 ; hal_fft_set_config + 850
        0x08002e58:    4848        HH      LDR      r0,[pc,#288] ; [0x8002f7c] = 0x200107cc
        0x08002e5a:    6800        .h      LDR      r0,[r0,#0]
        0x08002e5c:    8863        c.      LDRH     r3,[r4,#2]
        0x08002e5e:    08e9        ..      LSRS     r1,r5,#3
        0x08002e60:    461a        .F      MOV      r2,r3
        0x08002e62:    434a        JC      MULS     r2,r1,r2
        0x08002e64:    0056        V.      LSLS     r6,r2,#1
        0x08002e66:    60c6        .`      STR      r6,[r0,#0xc]
        0x08002e68:    8827        '.      LDRH     r7,[r4,#0]
        0x08002e6a:    4a45        EJ      LDR      r2,[pc,#276] ; [0x8002f80] = 0x8002761
        0x08002e6c:    6182        .a      STR      r2,[r0,#0x18]
        0x08002e6e:    6862        bh      LDR      r2,[r4,#4]
        0x08002e70:    6082        .`      STR      r2,[r0,#8]
        0x08002e72:    6002        .`      STR      r2,[r0,#0]
        0x08002e74:    07bf        ..      LSLS     r7,r7,#30
        0x08002e76:    0fff        ..      LSRS     r7,r7,#31
        0x08002e78:    4377        wC      MULS     r7,r6,r7
        0x08002e7a:    19be        ..      ADDS     r6,r7,r6
        0x08002e7c:    60c6        .`      STR      r6,[r0,#0xc]
        0x08002e7e:    07ad        ..      LSLS     r5,r5,#30
        0x08002e80:    0fed        ..      LSRS     r5,r5,#31
        0x08002e82:    7827        'x      LDRB     r7,[r4,#0]
        0x08002e84:    077f        ..      LSLS     r7,r7,#29
        0x08002e86:    d502        ..      BPL      0x8002e8e ; hal_fft_set_config + 618
        0x08002e88:    68a7        .h      LDR      r7,[r4,#8]
        0x08002e8a:    6107        .a      STR      r7,[r0,#0x10]
        0x08002e8c:    0076        v.      LSLS     r6,r6,#1
        0x08002e8e:    18b6        ..      ADDS     r6,r6,r2
        0x08002e90:    6046        F`      STR      r6,[r0,#4]
        0x08002e92:    68e6        .h      LDR      r6,[r4,#0xc]
        0x08002e94:    6146        Fa      STR      r6,[r0,#0x14]
        0x08002e96:    0418        ..      LSLS     r0,r3,#16
        0x08002e98:    1940        @.      ADDS     r0,r0,r5
        0x08002e9a:    f7fffbc1    ....    BL       fft_adc_rdat_cfg ; 0x8002620
        0x08002e9e:    2001        .       MOVS     r0,#1
        0x08002ea0:    2100        .!      MOVS     r1,#0
        0x08002ea2:    f7fffc87    ....    BL       fft_irq_enable ; 0x80027b4
        0x08002ea6:    8821        !.      LDRH     r1,[r4,#0]
        0x08002ea8:    2001        .       MOVS     r0,#1
        0x08002eaa:    4008        .@      ANDS     r0,r0,r1
        0x08002eac:    f7fffbe2    ....    BL       fft_adc_rdat_enable ; 0x8002674
        0x08002eb0:    e061        a.      B        0x8002f76 ; hal_fft_set_config + 850
        0x08002eb2:    4832        2H      LDR      r0,[pc,#200] ; [0x8002f7c] = 0x200107cc
        0x08002eb4:    6805        .h      LDR      r5,[r0,#0]
        0x08002eb6:    0938        8.      LSRS     r0,r7,#4
        0x08002eb8:    f7fffcca    ....    BL       fft_rank_id_get ; 0x8002850
        0x08002ebc:    9007        ..      STR      r0,[sp,#0x1c]
        0x08002ebe:    88e1        ..      LDRH     r1,[r4,#6]
        0x08002ec0:    88a2        ..      LDRH     r2,[r4,#4]
        0x08002ec2:    910a        ..      STR      r1,[sp,#0x28]
        0x08002ec4:    9209        ..      STR      r2,[sp,#0x24]
        0x08002ec6:    4351        QC      MULS     r1,r2,r1
        0x08002ec8:    008a        ..      LSLS     r2,r1,#2
        0x08002eca:    8860        `.      LDRH     r0,[r4,#2]
        0x08002ecc:    9006        ..      STR      r0,[sp,#0x18]
        0x08002ece:    62aa        .b      STR      r2,[r5,#0x28]
        0x08002ed0:    8821        !.      LDRH     r1,[r4,#0]
        0x08002ed2:    4e2b        +N      LDR      r6,[pc,#172] ; [0x8002f80] = 0x8002761
        0x08002ed4:    636e        nc      STR      r6,[r5,#0x34]
        0x08002ed6:    68a6        .h      LDR      r6,[r4,#8]
        0x08002ed8:    626e        nb      STR      r6,[r5,#0x24]
        0x08002eda:    61ee        .a      STR      r6,[r5,#0x1c]
        0x08002edc:    0749        I.      LSLS     r1,r1,#29
        0x08002ede:    0fc9        ..      LSRS     r1,r1,#31
        0x08002ee0:    4351        QC      MULS     r1,r2,r1
        0x08002ee2:    1889        ..      ADDS     r1,r1,r2
        0x08002ee4:    62a9        .b      STR      r1,[r5,#0x28]
        0x08002ee6:    230f        .#      MOVS     r3,#0xf
        0x08002ee8:    4003        .@      ANDS     r3,r3,r0
        0x08002eea:    9308        ..      STR      r3,[sp,#0x20]
        0x08002eec:    077f        ..      LSLS     r7,r7,#29
        0x08002eee:    0fff        ..      LSRS     r7,r7,#31
        0x08002ef0:    9807        ..      LDR      r0,[sp,#0x1c]
        0x08002ef2:    0700        ..      LSLS     r0,r0,#28
        0x08002ef4:    0ec0        ..      LSRS     r0,r0,#27
        0x08002ef6:    19c0        ..      ADDS     r0,r0,r7
        0x08002ef8:    9007        ..      STR      r0,[sp,#0x1c]
        0x08002efa:    1997        ..      ADDS     r7,r2,r6
        0x08002efc:    9806        ..      LDR      r0,[sp,#0x18]
        0x08002efe:    0900        ..      LSRS     r0,r0,#4
        0x08002f00:    9006        ..      STR      r0,[sp,#0x18]
        0x08002f02:    7820         x      LDRB     r0,[r4,#0]
        0x08002f04:    0700        ..      LSLS     r0,r0,#28
        0x08002f06:    d502        ..      BPL      0x8002f0e ; hal_fft_set_config + 746
        0x08002f08:    68e0        .h      LDR      r0,[r4,#0xc]
        0x08002f0a:    62e8        .b      STR      r0,[r5,#0x2c]
        0x08002f0c:    0049        I.      LSLS     r1,r1,#1
        0x08002f0e:    1988        ..      ADDS     r0,r1,r6
        0x08002f10:    6228        (b      STR      r0,[r5,#0x20]
        0x08002f12:    6920         i      LDR      r0,[r4,#0x10]
        0x08002f14:    6328        (c      STR      r0,[r5,#0x30]
        0x08002f16:    8820         .      LDRH     r0,[r4,#0]
        0x08002f18:    2102        .!      MOVS     r1,#2
        0x08002f1a:    4001        .@      ANDS     r1,r1,r0
        0x08002f1c:    0848        H.      LSRS     r0,r1,#1
        0x08002f1e:    f7fffbef    ....    BL       fft_dc_cut_enable ; 0x8002700
        0x08002f22:    9700        ..      STR      r7,[sp,#0]
        0x08002f24:    9809        ..      LDR      r0,[sp,#0x24]
        0x08002f26:    0400        ..      LSLS     r0,r0,#16
        0x08002f28:    9907        ..      LDR      r1,[sp,#0x1c]
        0x08002f2a:    1840        @.      ADDS     r0,r0,r1
        0x08002f2c:    9906        ..      LDR      r1,[sp,#0x18]
        0x08002f2e:    0409        ..      LSLS     r1,r1,#16
        0x08002f30:    9a08        ..      LDR      r2,[sp,#0x20]
        0x08002f32:    1889        ..      ADDS     r1,r1,r2
        0x08002f34:    9a0a        ..      LDR      r2,[sp,#0x28]
        0x08002f36:    4633        3F      MOV      r3,r6
        0x08002f38:    f7fffaba    ....    BL       fft_adc_1d_fft_cfg ; 0x80024b0
        0x08002f3c:    2001        .       MOVS     r0,#1
        0x08002f3e:    2501        .%      MOVS     r5,#1
        0x08002f40:    4629        )F      MOV      r1,r5
        0x08002f42:    f7fffc37    ..7.    BL       fft_irq_enable ; 0x80027b4
        0x08002f46:    8820         .      LDRH     r0,[r4,#0]
        0x08002f48:    4028        (@      ANDS     r0,r0,r5
        0x08002f4a:    f7fffaeb    ....    BL       fft_adc_1d_fft_enable ; 0x8002524
        0x08002f4e:    e012        ..      B        0x8002f76 ; hal_fft_set_config + 850
        0x08002f50:    2000        .       MOVS     r0,#0
        0x08002f52:    2102        .!      MOVS     r1,#2
        0x08002f54:    f7fffc2e    ....    BL       fft_irq_enable ; 0x80027b4
        0x08002f58:    480a        .H      LDR      r0,[pc,#40] ; [0x8002f84] = 0x80033d5
        0x08002f5a:    f7fefee3    ....    BL       cfar_irq_callback_set ; 0x8001d24
        0x08002f5e:    2501        .%      MOVS     r5,#1
        0x08002f60:    4628        (F      MOV      r0,r5
        0x08002f62:    f7fefed7    ....    BL       cfar_enable ; 0x8001d14
        0x08002f66:    4628        (F      MOV      r0,r5
        0x08002f68:    f7fefee0    ....    BL       cfar_irq_enable ; 0x8001d2c
        0x08002f6c:    7821        !x      LDRB     r1,[r4,#0]
        0x08002f6e:    2001        .       MOVS     r0,#1
        0x08002f70:    4008        .@      ANDS     r0,r0,r1
        0x08002f72:    f7fffb29    ..).    BL       fft_adc_2d_fft_enable ; 0x80025c8
        0x08002f76:    b00b        ..      ADD      sp,sp,#0x2c
        0x08002f78:    bdf0        ..      POP      {r4-r7,pc}
        0x08002f7a:    46c0        .F      MOV      r8,r8
    $d.12
    __arm_cp.5_0
        0x08002f7c:    200107cc    ...     DCD    536938444
    __arm_cp.5_1
        0x08002f80:    08002761    a'..    DCD    134227809
    __arm_cp.5_2
        0x08002f84:    080033d5    .3..    DCD    134230997
    $t.2
    hal_radar_init
        0x08002f88:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08002f8a:    b0af        ..      SUB      sp,sp,#0xbc
        0x08002f8c:    9103        ..      STR      r1,[sp,#0xc]
        0x08002f8e:    4605        .F      MOV      r5,r0
        0x08002f90:    a80d        ..      ADD      r0,sp,#0x34
        0x08002f92:    2400        .$      MOVS     r4,#0
        0x08002f94:    7084        .p      STRB     r4,[r0,#2]
        0x08002f96:    8004        ..      STRH     r4,[r0,#0]
        0x08002f98:    2701        .'      MOVS     r7,#1
        0x08002f9a:    4638        8F      MOV      r0,r7
        0x08002f9c:    f7fffa0a    ....    BL       delay_us ; 0x80023b4
        0x08002fa0:    9419        ..      STR      r4,[sp,#0x64]
        0x08002fa2:    9418        ..      STR      r4,[sp,#0x60]
        0x08002fa4:    f001fd2a    ..*.    BL       spi_flash_init ; 0x80049fc
        0x08002fa8:    a818        ..      ADD      r0,sp,#0x60
        0x08002faa:    f000fdf7    ....    BL       radar_drv_get_uuid ; 0x8003b9c
        0x08002fae:    4995        .I      LDR      r1,[pc,#596] ; [0x8003204] = 0x200108f8
        0x08002fb0:    9818        ..      LDR      r0,[sp,#0x60]
        0x08002fb2:    6008        .`      STR      r0,[r1,#0]
        0x08002fb4:    f7fdfb1a    ....    BL       srand ; 0x80005ec
        0x08002fb8:    2031        1       MOVS     r0,#0x31
        0x08002fba:    00c0        ..      LSLS     r0,r0,#3
        0x08002fbc:    182e        ..      ADDS     r6,r5,r0
        0x08002fbe:    f001fdd3    ....    BL       sys_clk_enable_radar ; 0x8004b68
        0x08002fc2:    4620         F      MOV      r0,r4
        0x08002fc4:    f000fc28    ..(.    BL       pmu_mode_set ; 0x8003818
        0x08002fc8:    9002        ..      STR      r0,[sp,#8]
        0x08002fca:    950a        ..      STR      r5,[sp,#0x28]
        0x08002fcc:    35c8        .5      ADDS     r5,r5,#0xc8
        0x08002fce:    88a8        ..      LDRH     r0,[r5,#4]
        0x08002fd0:    a927        '.      ADD      r1,sp,#0x9c
        0x08002fd2:    8088        ..      STRH     r0,[r1,#4]
        0x08002fd4:    6828        (h      LDR      r0,[r5,#0]
        0x08002fd6:    9027        '.      STR      r0,[sp,#0x9c]
        0x08002fd8:    b2e0        ..      UXTB     r0,r4
        0x08002fda:    f001fca5    ....    BL       radar_tx_profile_config ; 0x8004928
        0x08002fde:    3508        .5      ADDS     r5,r5,#8
        0x08002fe0:    1c64        d.      ADDS     r4,r4,#1
        0x08002fe2:    2c08        .,      CMP      r4,#8
        0x08002fe4:    d1f3        ..      BNE      0x8002fce ; hal_radar_init + 70
        0x08002fe6:    9601        ..      STR      r6,[sp,#4]
        0x08002fe8:    2019        .       MOVS     r0,#0x19
        0x08002fea:    0100        ..      LSLS     r0,r0,#4
        0x08002fec:    9009        ..      STR      r0,[sp,#0x24]
        0x08002fee:    20ff        .       MOVS     r0,#0xff
        0x08002ff0:    9000        ..      STR      r0,[sp,#0]
        0x08002ff2:    00c0        ..      LSLS     r0,r0,#3
        0x08002ff4:    9008        ..      STR      r0,[sp,#0x20]
        0x08002ff6:    2003        .       MOVS     r0,#3
        0x08002ff8:    43c0        .C      MVNS     r0,r0
        0x08002ffa:    9005        ..      STR      r0,[sp,#0x14]
        0x08002ffc:    1cc1        ..      ADDS     r1,r0,#3
        0x08002ffe:    2000        .       MOVS     r0,#0
        0x08003000:    4605        .F      MOV      r5,r0
        0x08003002:    9007        ..      STR      r0,[sp,#0x1c]
        0x08003004:    4606        .F      MOV      r6,r0
        0x08003006:    9706        ..      STR      r7,[sp,#0x18]
        0x08003008:    910c        ..      STR      r1,[sp,#0x30]
        0x0800300a:    960b        ..      STR      r6,[sp,#0x2c]
        0x0800300c:    a818        ..      ADD      r0,sp,#0x60
        0x0800300e:    7507        .u      STRB     r7,[r0,#0x14]
        0x08003010:    9807        ..      LDR      r0,[sp,#0x1c]
        0x08003012:    901f        ..      STR      r0,[sp,#0x7c]
        0x08003014:    9023        #.      STR      r0,[sp,#0x8c]
        0x08003016:    9022        ".      STR      r0,[sp,#0x88]
        0x08003018:    2750        P'      MOVS     r7,#0x50
        0x0800301a:    971e        ..      STR      r7,[sp,#0x78]
        0x0800301c:    980a        ..      LDR      r0,[sp,#0x28]
        0x0800301e:    1941        A.      ADDS     r1,r0,r5
        0x08003020:    460e        .F      MOV      r6,r1
        0x08003022:    3608        .6      ADDS     r6,r6,#8
        0x08003024:    ce5d        ].      LDM      r6,{r0,r2-r4,r6}
        0x08003026:    9018        ..      STR      r0,[sp,#0x60]
        0x08003028:    9219        ..      STR      r2,[sp,#0x64]
        0x0800302a:    931a        ..      STR      r3,[sp,#0x68]
        0x0800302c:    941b        ..      STR      r4,[sp,#0x6c]
        0x0800302e:    961c        ..      STR      r6,[sp,#0x70]
        0x08003030:    4374        tC      MULS     r4,r6,r4
        0x08003032:    4875        uH      LDR      r0,[pc,#468] ; [0x8003208] = 0x1e8480
        0x08003034:    4284        .B      CMP      r4,r0
        0x08003036:    d801        ..      BHI      0x800303c ; hal_radar_init + 180
        0x08003038:    2007        .       MOVS     r0,#7
        0x0800303a:    e000        ..      B        0x800303e ; hal_radar_init + 182
        0x0800303c:    2009        .       MOVS     r0,#9
        0x0800303e:    9e09        ..      LDR      r6,[sp,#0x24]
        0x08003040:    9020         .      STR      r0,[sp,#0x80]
        0x08003042:    69cc        .i      LDR      r4,[r1,#0x1c]
        0x08003044:    9908        ..      LDR      r1,[sp,#0x20]
        0x08003046:    428c        .B      CMP      r4,r1
        0x08003048:    d912        ..      BLS      0x8003070 ; hal_radar_init + 232
        0x0800304a:    4970        pI      LDR      r1,[pc,#448] ; [0x800320c] = 0xfffff808
        0x0800304c:    1862        b.      ADDS     r2,r4,r1
        0x0800304e:    4639        9F      MOV      r1,r7
        0x08003050:    4341        AC      MULS     r1,r0,r1
        0x08003052:    428a        .B      CMP      r2,r1
        0x08003054:    d90e        ..      BLS      0x8003074 ; hal_radar_init + 236
        0x08003056:    2150        P!      MOVS     r1,#0x50
        0x08003058:    4610        .F      MOV      r0,r2
        0x0800305a:    9204        ..      STR      r2,[sp,#0x10]
        0x0800305c:    f7fdfb9a    ....    BL       __aeabi_uidiv ; 0x8000794
        0x08003060:    4631        1F      MOV      r1,r6
        0x08003062:    31a0        .1      ADDS     r1,r1,#0xa0
        0x08003064:    9a04        ..      LDR      r2,[sp,#0x10]
        0x08003066:    428a        .B      CMP      r2,r1
        0x08003068:    d200        ..      BCS      0x800306c ; hal_radar_init + 228
        0x0800306a:    2007        .       MOVS     r0,#7
        0x0800306c:    9020         .      STR      r0,[sp,#0x80]
        0x0800306e:    e001        ..      B        0x8003074 ; hal_radar_init + 236
        0x08003070:    2c00        .,      CMP      r4,#0
        0x08003072:    d007        ..      BEQ      0x8003084 ; hal_radar_init + 252
        0x08003074:    4347        GC      MULS     r7,r0,r7
        0x08003076:    19b8        ..      ADDS     r0,r7,r6
        0x08003078:    4284        .B      CMP      r4,r0
        0x0800307a:    d801        ..      BHI      0x8003080 ; hal_radar_init + 248
        0x0800307c:    4630        0F      MOV      r0,r6
        0x0800307e:    e002        ..      B        0x8003086 ; hal_radar_init + 254
        0x08003080:    1be0        ..      SUBS     r0,r4,r7
        0x08003082:    e000        ..      B        0x8003086 ; hal_radar_init + 254
        0x08003084:    2000        .       MOVS     r0,#0
        0x08003086:    9f06        ..      LDR      r7,[sp,#0x18]
        0x08003088:    9e0b        ..      LDR      r6,[sp,#0x2c]
        0x0800308a:    9021        !.      STR      r0,[sp,#0x84]
        0x0800308c:    b2f0        ..      UXTB     r0,r6
        0x0800308e:    a918        ..      ADD      r1,sp,#0x60
        0x08003090:    f000fc6c    ..l.    BL       radar_chirp_profile_config ; 0x800396c
        0x08003094:    9821        !.      LDR      r0,[sp,#0x84]
        0x08003096:    990c        ..      LDR      r1,[sp,#0x30]
        0x08003098:    4288        .B      CMP      r0,r1
        0x0800309a:    4604        .F      MOV      r4,r0
        0x0800309c:    d300        ..      BCC      0x80030a0 ; hal_radar_init + 280
        0x0800309e:    460c        .F      MOV      r4,r1
        0x080030a0:    2800        .(      CMP      r0,#0
        0x080030a2:    4b58        XK      LDR      r3,[pc,#352] ; [0x8003204] = 0x200108f8
        0x080030a4:    d100        ..      BNE      0x80030a8 ; hal_radar_init + 288
        0x080030a6:    460c        .F      MOV      r4,r1
        0x080030a8:    3518        .5      ADDS     r5,r5,#0x18
        0x080030aa:    1c76        v.      ADDS     r6,r6,#1
        0x080030ac:    2dc0        .-      CMP      r5,#0xc0
        0x080030ae:    4621        !F      MOV      r1,r4
        0x080030b0:    d1aa        ..      BNE      0x8003008 ; hal_radar_init + 128
        0x080030b2:    2021        !       MOVS     r0,#0x21
        0x080030b4:    00c0        ..      LSLS     r0,r0,#3
        0x080030b6:    990a        ..      LDR      r1,[sp,#0x28]
        0x080030b8:    180d        ..      ADDS     r5,r1,r0
        0x080030ba:    2600        .&      MOVS     r6,#0
        0x080030bc:    a914        ..      ADD      r1,sp,#0x50
        0x080030be:    71cf        .q      STRB     r7,[r1,#7]
        0x080030c0:    88a8        ..      LDRH     r0,[r5,#4]
        0x080030c2:    8088        ..      STRH     r0,[r1,#4]
        0x080030c4:    7b28        ({      LDRB     r0,[r5,#0xc]
        0x080030c6:    7188        .q      STRB     r0,[r1,#6]
        0x080030c8:    6828        (h      LDR      r0,[r5,#0]
        0x080030ca:    9014        ..      STR      r0,[sp,#0x50]
        0x080030cc:    68a8        .h      LDR      r0,[r5,#8]
        0x080030ce:    9017        ..      STR      r0,[sp,#0x5c]
        0x080030d0:    6818        .h      LDR      r0,[r3,#0]
        0x080030d2:    9016        ..      STR      r0,[sp,#0x58]
        0x080030d4:    b2f0        ..      UXTB     r0,r6
        0x080030d6:    f001fb73    ..s.    BL       radar_subframe_profile_config ; 0x80047c0
        0x080030da:    4b4a        JK      LDR      r3,[pc,#296] ; [0x8003204] = 0x200108f8
        0x080030dc:    3510        .5      ADDS     r5,r5,#0x10
        0x080030de:    1c76        v.      ADDS     r6,r6,#1
        0x080030e0:    2e08        ..      CMP      r6,#8
        0x080030e2:    d1eb        ..      BNE      0x80030bc ; hal_radar_init + 308
        0x080030e4:    9e01        ..      LDR      r6,[sp,#4]
        0x080030e6:    7c31        1|      LDRB     r1,[r6,#0x10]
        0x080030e8:    a80e        ..      ADD      r0,sp,#0x38
        0x080030ea:    7501        .u      STRB     r1,[r0,#0x14]
        0x080030ec:    ce06        ..      LDM      r6!,{r1,r2}
        0x080030ee:    910e        ..      STR      r1,[sp,#0x38]
        0x080030f0:    920f        ..      STR      r2,[sp,#0x3c]
        0x080030f2:    6819        .h      LDR      r1,[r3,#0]
        0x080030f4:    9110        ..      STR      r1,[sp,#0x40]
        0x080030f6:    7931        1y      LDRB     r1,[r6,#4]
        0x080030f8:    7972        ry      LDRB     r2,[r6,#5]
        0x080030fa:    0212        ..      LSLS     r2,r2,#8
        0x080030fc:    1851        Q.      ADDS     r1,r2,r1
        0x080030fe:    79b2        .y      LDRB     r2,[r6,#6]
        0x08003100:    79f3        .y      LDRB     r3,[r6,#7]
        0x08003102:    021b        ..      LSLS     r3,r3,#8
        0x08003104:    189a        ..      ADDS     r2,r3,r2
        0x08003106:    0412        ..      LSLS     r2,r2,#16
        0x08003108:    1851        Q.      ADDS     r1,r2,r1
        0x0800310a:    9112        ..      STR      r1,[sp,#0x48]
        0x0800310c:    7831        1x      LDRB     r1,[r6,#0]
        0x0800310e:    7872        rx      LDRB     r2,[r6,#1]
        0x08003110:    0212        ..      LSLS     r2,r2,#8
        0x08003112:    1851        Q.      ADDS     r1,r2,r1
        0x08003114:    78b2        .x      LDRB     r2,[r6,#2]
        0x08003116:    78f3        .x      LDRB     r3,[r6,#3]
        0x08003118:    021b        ..      LSLS     r3,r3,#8
        0x0800311a:    189a        ..      ADDS     r2,r3,r2
        0x0800311c:    0412        ..      LSLS     r2,r2,#16
        0x0800311e:    1851        Q.      ADDS     r1,r2,r1
        0x08003120:    9111        ..      STR      r1,[sp,#0x44]
        0x08003122:    3e08        .>      SUBS     r6,r6,#8
        0x08003124:    f000fdde    ....    BL       radar_frame_config ; 0x8003ce4
        0x08003128:    9809        ..      LDR      r0,[sp,#0x24]
        0x0800312a:    3008        .0      ADDS     r0,r0,#8
        0x0800312c:    4284        .B      CMP      r4,r0
        0x0800312e:    d201        ..      BCS      0x8003134 ; hal_radar_init + 428
        0x08003130:    2014        .       MOVS     r0,#0x14
        0x08003132:    e006        ..      B        0x8003142 ; hal_radar_init + 442
        0x08003134:    9808        ..      LDR      r0,[sp,#0x20]
        0x08003136:    30f7        .0      ADDS     r0,r0,#0xf7
        0x08003138:    4284        .B      CMP      r4,r0
        0x0800313a:    9800        ..      LDR      r0,[sp,#0]
        0x0800313c:    d801        ..      BHI      0x8003142 ; hal_radar_init + 442
        0x0800313e:    08e0        ..      LSRS     r0,r4,#3
        0x08003140:    381e        .8      SUBS     r0,r0,#0x1e
        0x08003142:    b2c0        ..      UXTB     r0,r0
        0x08003144:    f000fd48    ..H.    BL       radar_faston_time_set ; 0x8003bd8
        0x08003148:    a825        %.      ADD      r0,sp,#0x94
        0x0800314a:    2400        .$      MOVS     r4,#0
        0x0800314c:    80c4        ..      STRH     r4,[r0,#6]
        0x0800314e:    7d31        1}      LDRB     r1,[r6,#0x14]
        0x08003150:    7041        Ap      STRB     r1,[r0,#1]
        0x08003152:    9d0a        ..      LDR      r5,[sp,#0x28]
        0x08003154:    7869        ix      LDRB     r1,[r5,#1]
        0x08003156:    7001        .p      STRB     r1,[r0,#0]
        0x08003158:    8af1        ..      LDRH     r1,[r6,#0x16]
        0x0800315a:    8081        ..      STRH     r1,[r0,#4]
        0x0800315c:    8b31        1.      LDRH     r1,[r6,#0x18]
        0x0800315e:    8041        A.      STRH     r1,[r0,#2]
        0x08003160:    f000fd46    ..F.    BL       radar_filter_cfg ; 0x8003bf0
        0x08003164:    a80d        ..      ADD      r0,sp,#0x34
        0x08003166:    7004        .p      STRB     r4,[r0,#0]
        0x08003168:    f000fd76    ..v.    BL       radar_filter_dma_cfg ; 0x8003c58
        0x0800316c:    462a        *F      MOV      r2,r5
        0x0800316e:    3218        .2      ADDS     r2,r2,#0x18
        0x08003170:    1c68        h.      ADDS     r0,r5,#1
        0x08003172:    900c        ..      STR      r0,[sp,#0x30]
        0x08003174:    4b26        &K      LDR      r3,[pc,#152] ; [0x8003210] = 0x5dc0
        0x08003176:    4927        'I      LDR      r1,[pc,#156] ; [0x8003214] = 0x18cba80
        0x08003178:    4620         F      MOV      r0,r4
        0x0800317a:    463d        =F      MOV      r5,r7
        0x0800317c:    9e05        ..      LDR      r6,[sp,#0x14]
        0x0800317e:    00b6        ..      LSLS     r6,r6,#2
        0x08003180:    5997        .Y      LDR      r7,[r2,r6]
        0x08003182:    2f00        ./      CMP      r7,#0
        0x08003184:    d00f        ..      BEQ      0x80031a6 ; hal_radar_init + 542
        0x08003186:    429f        .B      CMP      r7,r3
        0x08003188:    d317        ..      BCC      0x80031ba ; hal_radar_init + 562
        0x0800318a:    257d        }%      MOVS     r5,#0x7d
        0x0800318c:    00ed        ..      LSLS     r5,r5,#3
        0x0800318e:    437d        }C      MULS     r5,r7,r5
        0x08003190:    18b6        ..      ADDS     r6,r6,r2
        0x08003192:    68f6        .h      LDR      r6,[r6,#0xc]
        0x08003194:    6817        .h      LDR      r7,[r2,#0]
        0x08003196:    4377        wC      MULS     r7,r6,r7
        0x08003198:    197d        }.      ADDS     r5,r7,r5
        0x0800319a:    428d        .B      CMP      r5,r1
        0x0800319c:    d801        ..      BHI      0x80031a2 ; hal_radar_init + 538
        0x0800319e:    2600        .&      MOVS     r6,#0
        0x080031a0:    e000        ..      B        0x80031a4 ; hal_radar_init + 540
        0x080031a2:    2601        .&      MOVS     r6,#1
        0x080031a4:    4330        0C      ORRS     r0,r0,r6
        0x080031a6:    2c07        .,      CMP      r4,#7
        0x080031a8:    d301        ..      BCC      0x80031ae ; hal_radar_init + 550
        0x080031aa:    2700        .'      MOVS     r7,#0
        0x080031ac:    e000        ..      B        0x80031b0 ; hal_radar_init + 552
        0x080031ae:    2701        .'      MOVS     r7,#1
        0x080031b0:    3218        .2      ADDS     r2,r2,#0x18
        0x080031b2:    1c64        d.      ADDS     r4,r4,#1
        0x080031b4:    2c08        .,      CMP      r4,#8
        0x080031b6:    d1e0        ..      BNE      0x800317a ; hal_radar_init + 498
        0x080031b8:    e000        ..      B        0x80031bc ; hal_radar_init + 564
        0x080031ba:    462f        /F      MOV      r7,r5
        0x080031bc:    990a        ..      LDR      r1,[sp,#0x28]
        0x080031be:    7809        .x      LDRB     r1,[r1,#0]
        0x080031c0:    aa29        ).      ADD      r2,sp,#0xa4
        0x080031c2:    7051        Qp      STRB     r1,[r2,#1]
        0x080031c4:    43b8        .C      BICS     r0,r0,r7
        0x080031c6:    2101        .!      MOVS     r1,#1
        0x080031c8:    4001        .@      ANDS     r1,r1,r0
        0x080031ca:    7011        .p      STRB     r1,[r2,#0]
        0x080031cc:    1c90        ..      ADDS     r0,r2,#2
        0x080031ce:    2207        ."      MOVS     r2,#7
        0x080031d0:    990c        ..      LDR      r1,[sp,#0x30]
        0x080031d2:    f7fdfa29    ..).    BL       __aeabi_memcpy ; 0x8000628
        0x080031d6:    9803        ..      LDR      r0,[sp,#0xc]
        0x080031d8:    2800        .(      CMP      r0,#0
        0x080031da:    d003        ..      BEQ      0x80031e4 ; hal_radar_init + 604
        0x080031dc:    a829        ).      ADD      r0,sp,#0xa4
        0x080031de:    f000ff7f    ....    BL       radar_init_afc ; 0x80040e0
        0x080031e2:    e002        ..      B        0x80031ea ; hal_radar_init + 610
        0x080031e4:    a829        ).      ADD      r0,sp,#0xa4
        0x080031e6:    f000fdf3    ....    BL       radar_init ; 0x8003dd0
        0x080031ea:    a10b        ..      ADR      r1,{pc}+0x2e ; 0x8003218
        0x080031ec:    a82c        ,.      ADD      r0,sp,#0xb0
        0x080031ee:    4602        .F      MOV      r2,r0
        0x080031f0:    c938        8.      LDM      r1!,{r3-r5}
        0x080031f2:    c238        8.      STM      r2!,{r3-r5}
        0x080031f4:    f7fff844    ..D.    BL       dc_cal_init ; 0x8002280
        0x080031f8:    f7feff6a    ..j.    BL       dc_cal ; 0x80020d0
        0x080031fc:    9902        ..      LDR      r1,[sp,#8]
        0x080031fe:    4308        .C      ORRS     r0,r0,r1
        0x08003200:    b02f        /.      ADD      sp,sp,#0xbc
        0x08003202:    bdf0        ..      POP      {r4-r7,pc}
    $d.3
    __arm_cp.1_0
        0x08003204:    200108f8    ...     DCD    536938744
    __arm_cp.1_1
        0x08003208:    001e8480    ....    DCD    2000000
    __arm_cp.1_2
        0x0800320c:    fffff808    ....    DCD    4294965256
    __arm_cp.1_3
        0x08003210:    00005dc0    .]..    DCD    24000
    __arm_cp.1_4
        0x08003214:    018cba80    ....    DCD    26000000
        0x08003218:    00000101    ....    DCD    257
        0x0800321c:    20020000    ...     DCD    537001984
        0x08003220:    0000000a    ....    DCD    10
    $t.6
    hal_radar_start
        0x08003224:    b580        ..      PUSH     {r7,lr}
        0x08003226:    f001f969    ..i.    BL       radar_rf_pwr_on ; 0x80044fc
        0x0800322a:    f001fb65    ..e.    BL       radar_tx_pa_on ; 0x80048f8
        0x0800322e:    f000fdc1    ....    BL       radar_frame_start ; 0x8003db4
        0x08003232:    bd80        ..      POP      {r7,pc}
    hal_radar_stop
        0x08003234:    b580        ..      PUSH     {r7,lr}
        0x08003236:    f000fdc3    ....    BL       radar_frame_stop ; 0x8003dc0
        0x0800323a:    f001fb39    ..9.    BL       radar_tx_pa_off ; 0x80048b0
        0x0800323e:    f001f957    ..W.    BL       radar_rf_pwr_off ; 0x80044f0
        0x08003242:    bd80        ..      POP      {r7,pc}
    hal_radar_ulp_start
        0x08003244:    b580        ..      PUSH     {r7,lr}
        0x08003246:    f001fb8b    ....    BL       radar_ulp_init ; 0x8004960
        0x0800324a:    bd80        ..      POP      {r7,pc}
    hal_setup_clk
        0x0800324c:    b5f0        ..      PUSH     {r4-r7,lr}
        0x0800324e:    b081        ..      SUB      sp,sp,#4
        0x08003250:    4601        .F      MOV      r1,r0
        0x08003252:    2300        .#      MOVS     r3,#0
        0x08003254:    43d8        .C      MVNS     r0,r3
        0x08003256:    2905        .)      CMP      r1,#5
        0x08003258:    d828        (.      BHI      0x80032ac ; hal_setup_clk + 96
        0x0800325a:    4e15        .N      LDR      r6,[pc,#84] ; [0x80032b0] = 0x1e84800
        0x0800325c:    4c15        .L      LDR      r4,[pc,#84] ; [0x80032b4] = 0x632ea00
        0x0800325e:    4625        %F      MOV      r5,r4
        0x08003260:    4637        7F      MOV      r7,r6
        0x08003262:    46c0        .F      MOV      r8,r8
        0x08003264:    4479        yD      ADD      r1,r1,pc
        0x08003266:    7909        .y      LDRB     r1,[r1,#4]
        0x08003268:    0049        I.      LSLS     r1,r1,#1
        0x0800326a:    448f        .D      ADD      pc,pc,r1
    $d.3
        0x0800326c:    0e040206    ....    DCD    235143686
        0x08003270:    0d1f        ..      DCW    3359
    $t.4
        0x08003272:    4d12        .M      LDR      r5,[pc,#72] ; [0x80032bc] = 0x3197500
        0x08003274:    e001        ..      B        0x800327a ; hal_setup_clk + 46
        0x08003276:    4c11        .L      LDR      r4,[pc,#68] ; [0x80032bc] = 0x3197500
        0x08003278:    4625        %F      MOV      r5,r4
        0x0800327a:    9300        ..      STR      r3,[sp,#0]
        0x0800327c:    2602        .&      MOVS     r6,#2
        0x0800327e:    4630        0F      MOV      r0,r6
        0x08003280:    4621        !F      MOV      r1,r4
        0x08003282:    f7fefde9    ....    BL       clk_mcu_set ; 0x8001e58
        0x08003286:    e008        ..      B        0x800329a ; hal_setup_clk + 78
        0x08003288:    4f0b        .O      LDR      r7,[pc,#44] ; [0x80032b8] = 0xf42400
        0x0800328a:    9300        ..      STR      r3,[sp,#0]
        0x0800328c:    4634        4F      MOV      r4,r6
        0x0800328e:    2601        .&      MOVS     r6,#1
        0x08003290:    4630        0F      MOV      r0,r6
        0x08003292:    4621        !F      MOV      r1,r4
        0x08003294:    f7fefde0    ....    BL       clk_mcu_set ; 0x8001e58
        0x08003298:    463d        =F      MOV      r5,r7
        0x0800329a:    4809        .H      LDR      r0,[pc,#36] ; [0x80032c0] = 0x2001060c
        0x0800329c:    6004        .`      STR      r4,[r0,#0]
        0x0800329e:    4630        0F      MOV      r0,r6
        0x080032a0:    4629        )F      MOV      r1,r5
        0x080032a2:    f7fefe87    ....    BL       clk_sclk_set ; 0x8001fb4
        0x080032a6:    4807        .H      LDR      r0,[pc,#28] ; [0x80032c4] = 0x20010610
        0x080032a8:    6005        .`      STR      r5,[r0,#0]
        0x080032aa:    9800        ..      LDR      r0,[sp,#0]
        0x080032ac:    b001        ..      ADD      sp,sp,#4
        0x080032ae:    bdf0        ..      POP      {r4-r7,pc}
    $d.5
    __arm_cp.1_0
        0x080032b0:    01e84800    .H..    DCD    32000000
    __arm_cp.1_1
        0x080032b4:    0632ea00    ..2.    DCD    104000000
    __arm_cp.1_2
        0x080032b8:    00f42400    .$..    DCD    16000000
    __arm_cp.1_3
        0x080032bc:    03197500    .u..    DCD    52000000
    __arm_cp.1_4
        0x080032c0:    2001060c    ...     DCD    536937996
    __arm_cp.1_5
        0x080032c4:    20010610    ...     DCD    536938000
    $t.0
    hal_uart_init
        0x080032c8:    b5f0        ..      PUSH     {r4-r7,lr}
        0x080032ca:    b081        ..      SUB      sp,sp,#4
        0x080032cc:    2802        .(      CMP      r0,#2
        0x080032ce:    d901        ..      BLS      0x80032d4 ; hal_uart_init + 12
        0x080032d0:    2002        .       MOVS     r0,#2
        0x080032d2:    e071        q.      B        0x80033b8 ; hal_uart_init + 240
        0x080032d4:    460d        .F      MOV      r5,r1
        0x080032d6:    4604        .F      MOV      r4,r0
        0x080032d8:    2081        .       MOVS     r0,#0x81
        0x080032da:    0040        @.      LSLS     r0,r0,#1
        0x080032dc:    4669        iF      MOV      r1,sp
        0x080032de:    8008        ..      STRH     r0,[r1,#0]
        0x080032e0:    2c02        .,      CMP      r4,#2
        0x080032e2:    d00d        ..      BEQ      0x8003300 ; hal_uart_init + 56
        0x080032e4:    2c01        .,      CMP      r4,#1
        0x080032e6:    d010        ..      BEQ      0x800330a ; hal_uart_init + 66
        0x080032e8:    2c00        .,      CMP      r4,#0
        0x080032ea:    d120         .      BNE      0x800332e ; hal_uart_init + 102
        0x080032ec:    466e        nF      MOV      r6,sp
        0x080032ee:    2700        .'      MOVS     r7,#0
        0x080032f0:    70b7        .p      STRB     r7,[r6,#2]
        0x080032f2:    2006        .       MOVS     r0,#6
        0x080032f4:    4631        1F      MOV      r1,r6
        0x080032f6:    f7fffba3    ....    BL       gpio_init ; 0x8002a40
        0x080032fa:    70b7        .p      STRB     r7,[r6,#2]
        0x080032fc:    2607        .&      MOVS     r6,#7
        0x080032fe:    e012        ..      B        0x8003326 ; hal_uart_init + 94
        0x08003300:    466f        oF      MOV      r7,sp
        0x08003302:    2601        .&      MOVS     r6,#1
        0x08003304:    70be        .p      STRB     r6,[r7,#2]
        0x08003306:    2000        .       MOVS     r0,#0
        0x08003308:    e009        ..      B        0x800331e ; hal_uart_init + 86
        0x0800330a:    466f        oF      MOV      r7,sp
        0x0800330c:    2001        .       MOVS     r0,#1
        0x0800330e:    70b8        .p      STRB     r0,[r7,#2]
        0x08003310:    2009        .       MOVS     r0,#9
        0x08003312:    4639        9F      MOV      r1,r7
        0x08003314:    f7fffb94    ....    BL       gpio_init ; 0x8002a40
        0x08003318:    2603        .&      MOVS     r6,#3
        0x0800331a:    70be        .p      STRB     r6,[r7,#2]
        0x0800331c:    2002        .       MOVS     r0,#2
        0x0800331e:    4639        9F      MOV      r1,r7
        0x08003320:    f7fffb8e    ....    BL       gpio_init ; 0x8002a40
        0x08003324:    70be        .p      STRB     r6,[r7,#2]
        0x08003326:    4669        iF      MOV      r1,sp
        0x08003328:    4630        0F      MOV      r0,r6
        0x0800332a:    f7fffb89    ....    BL       gpio_init ; 0x8002a40
        0x0800332e:    00a0        ..      LSLS     r0,r4,#2
        0x08003330:    a122        ".      ADR      r1,{pc}+0x8c ; 0x80033bc
        0x08003332:    5808        .X      LDR      r0,[r1,r0]
        0x08003334:    4780        .G      BLX      r0
        0x08003336:    4620         F      MOV      r0,r4
        0x08003338:    f001fd0a    ....    BL       uart_rx_fifo_clr ; 0x8004d50
        0x0800333c:    4620         F      MOV      r0,r4
        0x0800333e:    f001fd3d    ..=.    BL       uart_tx_fifo_clr ; 0x8004dbc
        0x08003342:    682e        .h      LDR      r6,[r5,#0]
        0x08003344:    f7fefd84    ....    BL       clk_mcu_get ; 0x8001e50
        0x08003348:    0900        ..      LSRS     r0,r0,#4
        0x0800334a:    4286        .B      CMP      r6,r0
        0x0800334c:    d901        ..      BLS      0x8003352 ; hal_uart_init + 138
        0x0800334e:    2001        .       MOVS     r0,#1
        0x08003350:    e032        2.      B        0x80033b8 ; hal_uart_init + 240
        0x08003352:    6829        )h      LDR      r1,[r5,#0]
        0x08003354:    4620         F      MOV      r0,r4
        0x08003356:    f001fc69    ..i.    BL       uart_baudrate_set ; 0x8004c2c
        0x0800335a:    7929        )y      LDRB     r1,[r5,#4]
        0x0800335c:    4620         F      MOV      r0,r4
        0x0800335e:    f001fc87    ....    BL       uart_data_width_set ; 0x8004c70
        0x08003362:    7969        iy      LDRB     r1,[r5,#5]
        0x08003364:    4620         F      MOV      r0,r4
        0x08003366:    f001fcdf    ....    BL       uart_parity_set ; 0x8004d28
        0x0800336a:    79a9        .y      LDRB     r1,[r5,#6]
        0x0800336c:    4620         F      MOV      r0,r4
        0x0800336e:    f001fd19    ....    BL       uart_stop_bits_set ; 0x8004da4
        0x08003372:    4629        )F      MOV      r1,r5
        0x08003374:    310b        .1      ADDS     r1,r1,#0xb
        0x08003376:    4620         F      MOV      r0,r4
        0x08003378:    f001fc84    ....    BL       uart_fifo_init ; 0x8004c84
        0x0800337c:    79e9        .y      LDRB     r1,[r5,#7]
        0x0800337e:    4620         F      MOV      r0,r4
        0x08003380:    f001fd0a    ....    BL       uart_set_dma_mode ; 0x8004d98
        0x08003384:    a010        ..      ADR      r0,{pc}+0x44 ; 0x80033c8
        0x08003386:    5d00        .]      LDRB     r0,[r0,r4]
        0x08003388:    7a29        )z      LDRB     r1,[r5,#8]
        0x0800338a:    2900        .)      CMP      r1,#0
        0x0800338c:    d006        ..      BEQ      0x800339c ; hal_uart_init + 212
        0x0800338e:    211f        .!      MOVS     r1,#0x1f
        0x08003390:    4008        .@      ANDS     r0,r0,r1
        0x08003392:    2101        .!      MOVS     r1,#1
        0x08003394:    4081        .@      LSLS     r1,r1,r0
        0x08003396:    480d        .H      LDR      r0,[pc,#52] ; [0x80033cc] = 0xe000e100
        0x08003398:    6001        .`      STR      r1,[r0,#0]
        0x0800339a:    e009        ..      B        0x80033b0 ; hal_uart_init + 232
        0x0800339c:    211f        .!      MOVS     r1,#0x1f
        0x0800339e:    4008        .@      ANDS     r0,r0,r1
        0x080033a0:    2101        .!      MOVS     r1,#1
        0x080033a2:    4081        .@      LSLS     r1,r1,r0
        0x080033a4:    4846        FH      LDR      r0,[pc,#280] ; [0x80034c0] = 0xe000e180
        0x080033a6:    6001        .`      STR      r1,[r0,#0]
        0x080033a8:    f3bf8f4f    ..O.    DSB      
        0x080033ac:    f3bf8f6f    ..o.    ISB      
        0x080033b0:    4807        .H      LDR      r0,[pc,#28] ; [0x80033d0] = 0x200108f4
        0x080033b2:    2120         !      MOVS     r1,#0x20
        0x080033b4:    5501        .U      STRB     r1,[r0,r4]
        0x080033b6:    2000        .       MOVS     r0,#0
        0x080033b8:    b001        ..      ADD      sp,sp,#4
        0x080033ba:    bdf0        ..      POP      {r4-r7,pc}
    $d.1
    m_uart_enable
        0x080033bc:    08004b81    .K..    DCD    134237057
        0x080033c0:    08004b95    .K..    DCD    134237077
        0x080033c4:    08004ba9    .K..    DCD    134237097
    m_uart_nvic
        0x080033c8:    00070605    ....    DCD    460293
    __arm_cp.0_2
        0x080033cc:    e000e100    ....    DCD    3758153984
    __arm_cp.0_4
        0x080033d0:    200108f4    ...     DCD    536938740
    $t.19
    invoke_cfar_callback
        0x080033d4:    b510        ..      PUSH     {r4,lr}
        0x080033d6:    4c1f        .L      LDR      r4,[pc,#124] ; [0x8003454] = 0x200107cc
        0x080033d8:    6820         h      LDR      r0,[r4,#0]
        0x080033da:    6c41        Al      LDR      r1,[r0,#0x44]
        0x080033dc:    6c02        .l      LDR      r2,[r0,#0x40]
        0x080033de:    1851        Q.      ADDS     r1,r2,r1
        0x080033e0:    6401        .d      STR      r1,[r0,#0x40]
        0x080033e2:    6bc2        .k      LDR      r2,[r0,#0x3c]
        0x080033e4:    4291        .B      CMP      r1,r2
        0x080033e6:    d105        ..      BNE      0x80033f4 ; invoke_cfar_callback + 32
        0x080033e8:    6cc0        .l      LDR      r0,[r0,#0x4c]
        0x080033ea:    4780        .G      BLX      r0
        0x080033ec:    6821        !h      LDR      r1,[r4,#0]
        0x080033ee:    6b88        .k      LDR      r0,[r1,#0x38]
        0x080033f0:    6408        .d      STR      r0,[r1,#0x40]
        0x080033f2:    e003        ..      B        0x80033fc ; invoke_cfar_callback + 40
        0x080033f4:    6c80        .l      LDR      r0,[r0,#0x48]
        0x080033f6:    4780        .G      BLX      r0
        0x080033f8:    6821        !h      LDR      r1,[r4,#0]
        0x080033fa:    6c08        .l      LDR      r0,[r1,#0x40]
        0x080033fc:    6d0a        .m      LDR      r2,[r1,#0x50]
        0x080033fe:    2102        .!      MOVS     r1,#2
        0x08003400:    4790        .G      BLX      r2
        0x08003402:    bd10        ..      POP      {r4,pc}
    invoke_fft_callback
        0x08003404:    b570        p.      PUSH     {r4-r6,lr}
        0x08003406:    4604        .F      MOV      r4,r0
        0x08003408:    4e12        .N      LDR      r6,[pc,#72] ; [0x8003454] = 0x200107cc
        0x0800340a:    6830        0h      LDR      r0,[r6,#0]
        0x0800340c:    2c03        .,      CMP      r4,#3
        0x0800340e:    d305        ..      BCC      0x800341c ; invoke_fft_callback + 24
        0x08003410:    211c        .!      MOVS     r1,#0x1c
        0x08003412:    4361        aC      MULS     r1,r4,r1
        0x08003414:    1840        @.      ADDS     r0,r0,r1
        0x08003416:    6940        @i      LDR      r0,[r0,#0x14]
        0x08003418:    4780        .G      BLX      r0
        0x0800341a:    bd70        p.      POP      {r4-r6,pc}
        0x0800341c:    251c        .%      MOVS     r5,#0x1c
        0x0800341e:    4365        eC      MULS     r5,r4,r5
        0x08003420:    1940        @.      ADDS     r0,r0,r5
        0x08003422:    68c1        .h      LDR      r1,[r0,#0xc]
        0x08003424:    6882        .h      LDR      r2,[r0,#8]
        0x08003426:    1851        Q.      ADDS     r1,r2,r1
        0x08003428:    6081        .`      STR      r1,[r0,#8]
        0x0800342a:    6842        Bh      LDR      r2,[r0,#4]
        0x0800342c:    4291        .B      CMP      r1,r2
        0x0800342e:    d106        ..      BNE      0x800343e ; invoke_fft_callback + 58
        0x08003430:    6940        @i      LDR      r0,[r0,#0x14]
        0x08003432:    4780        .G      BLX      r0
        0x08003434:    6831        1h      LDR      r1,[r6,#0]
        0x08003436:    194a        J.      ADDS     r2,r1,r5
        0x08003438:    5948        HY      LDR      r0,[r1,r5]
        0x0800343a:    6090        .`      STR      r0,[r2,#8]
        0x0800343c:    e004        ..      B        0x8003448 ; invoke_fft_callback + 68
        0x0800343e:    6900        .i      LDR      r0,[r0,#0x10]
        0x08003440:    4780        .G      BLX      r0
        0x08003442:    6831        1h      LDR      r1,[r6,#0]
        0x08003444:    1948        H.      ADDS     r0,r1,r5
        0x08003446:    6880        .h      LDR      r0,[r0,#8]
        0x08003448:    1949        I.      ADDS     r1,r1,r5
        0x0800344a:    698a        .i      LDR      r2,[r1,#0x18]
        0x0800344c:    4621        !F      MOV      r1,r4
        0x0800344e:    4790        .G      BLX      r2
        0x08003450:    bd70        p.      POP      {r4-r6,pc}
        0x08003452:    46c0        .F      MOV      r8,r8
    $d.3
    __arm_cp.1_0
        0x08003454:    200107cc    ...     DCD    536938444
    $t.22
    key_isr
        0x08003458:    b580        ..      PUSH     {r7,lr}
        0x0800345a:    4803        .H      LDR      r0,[pc,#12] ; [0x8003468] = 0x2001088c
        0x0800345c:    6800        .h      LDR      r0,[r0,#0]
        0x0800345e:    2800        .(      CMP      r0,#0
        0x08003460:    d000        ..      BEQ      0x8003464 ; key_isr + 12
        0x08003462:    4780        .G      BLX      r0
        0x08003464:    bd80        ..      POP      {r7,pc}
        0x08003466:    46c0        .F      MOV      r8,r8
    $d.23
    __arm_cp.11_0
        0x08003468:    2001088c    ...     DCD    536938636
    $t.77
    lbd_isr
        0x0800346c:    4d12        .M      LDR      r5,[pc,#72] ; [0x80034b8] = 0x40103842
        0x0800346e:    7828        (x      LDRB     r0,[r5,#0]
        0x08003470:    2640        @&      MOVS     r6,#0x40
        0x08003472:    4330        0C      ORRS     r0,r0,r6
        0x08003474:    7028        (p      STRB     r0,[r5,#0]
        0x08003476:    7828        (x      LDRB     r0,[r5,#0]
        0x08003478:    24bf        .$      MOVS     r4,#0xbf
        0x0800347a:    4020         @      ANDS     r0,r0,r4
        0x0800347c:    7028        (p      STRB     r0,[r5,#0]
        0x0800347e:    480f        .H      LDR      r0,[pc,#60] ; [0x80034bc] = 0x20010890
        0x08003480:    6800        .h      LDR      r0,[r0,#0]
        0x08003482:    2800        .(      CMP      r0,#0
        0x08003484:    d000        ..      BEQ      0x8003488 ; lbd_isr + 28
        0x08003486:    4780        .G      BLX      r0
        0x08003488:    7868        hx      LDRB     r0,[r5,#1]
        0x0800348a:    4330        0C      ORRS     r0,r0,r6
        0x0800348c:    7068        hp      STRB     r0,[r5,#1]
        0x0800348e:    2001        .       MOVS     r0,#1
        0x08003490:    0581        ..      LSLS     r1,r0,#22
        0x08003492:    4a0b        .J      LDR      r2,[pc,#44] ; [0x80034c0] = 0xe000e180
        0x08003494:    6011        .`      STR      r1,[r2,#0]
        0x08003496:    f3bf8f4f    ..O.    DSB      
        0x0800349a:    f3bf8f6f    ..o.    ISB      
        0x0800349e:    49d8        .I      LDR      r1,[pc,#864] ; [0x8003800] = 0x4010344b
        0x080034a0:    780a        .x      LDRB     r2,[r1,#0]
        0x080034a2:    2320         #      MOVS     r3,#0x20
        0x080034a4:    4313        .C      ORRS     r3,r3,r2
        0x080034a6:    700b        .p      STRB     r3,[r1,#0]
        0x080034a8:    794a        Jy      LDRB     r2,[r1,#5]
        0x080034aa:    4022        "@      ANDS     r2,r2,r4
        0x080034ac:    714a        Jq      STRB     r2,[r1,#5]
        0x080034ae:    49d5        .I      LDR      r1,[pc,#852] ; [0x8003804] = 0x40103406
        0x080034b0:    780a        .x      LDRB     r2,[r1,#0]
        0x080034b2:    4302        .C      ORRS     r2,r2,r0
        0x080034b4:    700a        .p      STRB     r2,[r1,#0]
        0x080034b6:    e7fe        ..      B        0x80034b6 ; lbd_isr + 74
    $d.78
    __arm_cp.39_0
        0x080034b8:    40103842    B8.@    DCD    1074804802
    __arm_cp.39_1
        0x080034bc:    20010890    ...     DCD    536938640
    __arm_cp.39_2
        0x080034c0:    e000e180    ....    DCD    3758154112
    $t.4
    log_printf
        0x080034c4:    b082        ..      SUB      sp,sp,#8
        0x080034c6:    b5f0        ..      PUSH     {r4-r7,lr}
        0x080034c8:    b0c3        ..      SUB      sp,sp,#0x10c
        0x080034ca:    460c        .F      MOV      r4,r1
        0x080034cc:    4606        .F      MOV      r6,r0
        0x080034ce:    9248        H.      STR      r2,[sp,#0x120]
        0x080034d0:    9349        I.      STR      r3,[sp,#0x124]
        0x080034d2:    af02        ..      ADD      r7,sp,#8
        0x080034d4:    1cf8        ..      ADDS     r0,r7,#3
        0x080034d6:    2101        .!      MOVS     r1,#1
        0x080034d8:    020d        ..      LSLS     r5,r1,#8
        0x080034da:    4629        )F      MOV      r1,r5
        0x080034dc:    f7fdf955    ..U.    BL       __aeabi_memclr ; 0x800078a
        0x080034e0:    205d        ]       MOVS     r0,#0x5d
        0x080034e2:    70b8        .p      STRB     r0,[r7,#2]
        0x080034e4:    205b        [       MOVS     r0,#0x5b
        0x080034e6:    7038        8p      STRB     r0,[r7,#0]
        0x080034e8:    2e05        ..      CMP      r6,#5
        0x080034ea:    d816        ..      BHI      0x800351a ; log_printf + 86
        0x080034ec:    a00d        ..      ADR      r0,{pc}+0x38 ; 0x8003524
        0x080034ee:    5d80        .]      LDRB     r0,[r0,r6]
        0x080034f0:    a902        ..      ADD      r1,sp,#8
        0x080034f2:    7048        Hp      STRB     r0,[r1,#1]
        0x080034f4:    480d        .H      LDR      r0,[pc,#52] ; [0x800352c] = 0x20010624
        0x080034f6:    7800        .x      LDRB     r0,[r0,#0]
        0x080034f8:    42b0        .B      CMP      r0,r6
        0x080034fa:    d30e        ..      BCC      0x800351a ; log_printf + 86
        0x080034fc:    ab48        H.      ADD      r3,sp,#0x120
        0x080034fe:    9301        ..      STR      r3,[sp,#4]
        0x08003500:    a802        ..      ADD      r0,sp,#8
        0x08003502:    1cc0        ..      ADDS     r0,r0,#3
        0x08003504:    4629        )F      MOV      r1,r5
        0x08003506:    4622        "F      MOV      r2,r4
        0x08003508:    f001fcc0    ....    BL       vsnprintf ; 0x8004e8c
        0x0800350c:    1e40        @.      SUBS     r0,r0,#1
        0x0800350e:    28fe        .(      CMP      r0,#0xfe
        0x08003510:    d803        ..      BHI      0x800351a ; log_printf + 86
        0x08003512:    2000        .       MOVS     r0,#0
        0x08003514:    a902        ..      ADD      r1,sp,#8
        0x08003516:    f001fc2f    ../.    BL       uart_send_str ; 0x8004d78
        0x0800351a:    b043        C.      ADD      sp,sp,#0x10c
        0x0800351c:    bcf0        ..      POP      {r4-r7}
        0x0800351e:    bc01        ..      POP      {r0}
        0x08003520:    b002        ..      ADD      sp,sp,#8
        0x08003522:    4700        .G      BX       r0
    $d.5
        0x08003524:    72776561    aewr    DCD    1920427361
        0x08003528:    00007669    iv..    DCD    30313
    __arm_cp.2_1
        0x0800352c:    20010624    $..     DCD    536938020
    $t.0
    main
        0x08003530:    b086        ..      SUB      sp,sp,#0x18
        0x08003532:    2401        .$      MOVS     r4,#1
        0x08003534:    4620         F      MOV      r0,r4
        0x08003536:    f7fffb01    ....    BL       hal_clk_init ; 0x8002b3c
        0x0800353a:    f000f9a1    ....    BL       pmu_por_osc_disable ; 0x8003880
        0x0800353e:    2500        .%      MOVS     r5,#0
        0x08003540:    4628        (F      MOV      r0,r5
        0x08003542:    f000f969    ..i.    BL       pmu_mode_set ; 0x8003818
        0x08003546:    f7fffb2f    ../.    BL       hal_dualtimer_init ; 0x8002ba8
        0x0800354a:    4e54        TN      LDR      r6,[pc,#336] ; [0x800369c] = 0x200107a0
        0x0800354c:    7830        0x      LDRB     r0,[r6,#0]
        0x0800354e:    2800        .(      CMP      r0,#0
        0x08003550:    d10d        ..      BNE      0x800356e ; main + 62
        0x08003552:    9501        ..      STR      r5,[sp,#4]
        0x08003554:    4669        iF      MOV      r1,sp
        0x08003556:    718d        .q      STRB     r5,[r1,#6]
        0x08003558:    9502        ..      STR      r5,[sp,#8]
        0x0800355a:    72cc        .r      STRB     r4,[r1,#0xb]
        0x0800355c:    4850        PH      LDR      r0,[pc,#320] ; [0x80036a0] = 0x203
        0x0800355e:    8088        ..      STRH     r0,[r1,#4]
        0x08003560:    20e1        .       MOVS     r0,#0xe1
        0x08003562:    0300        ..      LSLS     r0,r0,#12
        0x08003564:    9000        ..      STR      r0,[sp,#0]
        0x08003566:    4628        (F      MOV      r0,r5
        0x08003568:    f7fffeae    ....    BL       hal_uart_init ; 0x80032c8
        0x0800356c:    7034        4p      STRB     r4,[r6,#0]
        0x0800356e:    2004        .       MOVS     r0,#4
        0x08003570:    f001fa3e    ..>.    BL       set_log_level ; 0x80049f0
        0x08003574:    a04b        K.      ADR      r0,{pc}+0x130 ; 0x80036a4
        0x08003576:    a152        R.      ADR      r1,{pc}+0x14a ; 0x80036c0
        0x08003578:    a254        T.      ADR      r2,{pc}+0x154 ; 0x80036cc
        0x0800357a:    f7fcff7d    ..}.    BL       __2printf ; 0x8000478
        0x0800357e:    f001fc2d    ..-.    BL       ulp_mem_init ; 0x8004ddc
        0x08003582:    f000f941    ..A.    BL       pmu_get_bootmode ; 0x8003808
        0x08003586:    286b        k(      CMP      r0,#0x6b
        0x08003588:    dc17        ..      BGT      0x80035ba ; main + 138
        0x0800358a:    2800        .(      CMP      r0,#0
        0x0800358c:    d001        ..      BEQ      0x8003592 ; main + 98
        0x0800358e:    286a        j(      CMP      r0,#0x6a
        0x08003590:    d11d        ..      BNE      0x80035ce ; main + 158
        0x08003592:    4856        VH      LDR      r0,[pc,#344] ; [0x80036ec] = 0x80073ec
        0x08003594:    6802        .h      LDR      r2,[r0,#0]
        0x08003596:    4c56        VL      LDR      r4,[pc,#344] ; [0x80036f0] = 0x20008000
        0x08003598:    4956        VI      LDR      r1,[pc,#344] ; [0x80036f4] = 0x8005704
        0x0800359a:    4620         F      MOV      r0,r4
        0x0800359c:    f7fdf844    ..D.    BL       __aeabi_memcpy ; 0x8000628
        0x080035a0:    206d        m       MOVS     r0,#0x6d
        0x080035a2:    f000f997    ....    BL       pmu_set_bootmode ; 0x80038d4
        0x080035a6:    4620         F      MOV      r0,r4
        0x080035a8:    f000f988    ....    BL       pmu_set_boot_addr ; 0x80038bc
        0x080035ac:    2001        .       MOVS     r0,#1
        0x080035ae:    f000f9ad    ....    BL       pmu_set_retention ; 0x800390c
        0x080035b2:    201f        .       MOVS     r0,#0x1f
        0x080035b4:    f000f96c    ..l.    BL       pmu_retention_select ; 0x8003890
        0x080035b8:    e00c        ..      B        0x80035d4 ; main + 164
        0x080035ba:    286c        l(      CMP      r0,#0x6c
        0x080035bc:    d00a        ..      BEQ      0x80035d4 ; main + 164
        0x080035be:    286d        m(      CMP      r0,#0x6d
        0x080035c0:    d105        ..      BNE      0x80035ce ; main + 158
        0x080035c2:    2004        .       MOVS     r0,#4
        0x080035c4:    a144        D.      ADR      r1,{pc}+0x114 ; 0x80036d8
        0x080035c6:    226d        m"      MOVS     r2,#0x6d
        0x080035c8:    f7ffff7c    ..|.    BL       log_printf ; 0x80034c4
        0x080035cc:    e002        ..      B        0x80035d4 ; main + 164
        0x080035ce:    2000        .       MOVS     r0,#0
        0x080035d0:    f000f980    ....    BL       pmu_set_bootmode ; 0x80038d4
        0x080035d4:    2001        .       MOVS     r0,#1
        0x080035d6:    f000f98f    ....    BL       pmu_set_dvs ; 0x80038f8
        0x080035da:    2400        .$      MOVS     r4,#0
        0x080035dc:    2104        .!      MOVS     r1,#4
        0x080035de:    4620         F      MOV      r0,r4
        0x080035e0:    f7fefb3e    ..>.    BL       at_malloc_pool ; 0x8001c60
        0x080035e4:    2800        .(      CMP      r0,#0
        0x080035e6:    d051        Q.      BEQ      0x800368c ; main + 348
        0x080035e8:    4601        .F      MOV      r1,r0
        0x080035ea:    4620         F      MOV      r0,r4
        0x080035ec:    f001fc48    ..H.    BL       ulp_mem_set_addr ; 0x8004e80
        0x080035f0:    f7fffb04    ....    BL       hal_fft_init ; 0x8002bfc
        0x080035f4:    4d40        @M      LDR      r5,[pc,#256] ; [0x80036f8] = 0x20020000
        0x080035f6:    4628        (F      MOV      r0,r5
        0x080035f8:    308c        .0      ADDS     r0,r0,#0x8c
        0x080035fa:    4e40        @N      LDR      r6,[pc,#256] ; [0x80036fc] = 0x200107d0
        0x080035fc:    6030        0`      STR      r0,[r6,#0]
        0x080035fe:    f000fb49    ..I.    BL       radar_fmcw_cfg ; 0x8003c94
        0x08003602:    60ac        .`      STR      r4,[r5,#8]
        0x08003604:    483e        >H      LDR      r0,[pc,#248] ; [0x8003700] = 0x8005528
        0x08003606:    6801        .h      LDR      r1,[r0,#0]
        0x08003608:    6840        @h      LDR      r0,[r0,#4]
        0x0800360a:    9001        ..      STR      r0,[sp,#4]
        0x0800360c:    9100        ..      STR      r1,[sp,#0]
        0x0800360e:    2003        .       MOVS     r0,#3
        0x08003610:    4669        iF      MOV      r1,sp
        0x08003612:    f7fffb07    ....    BL       hal_fft_set_config ; 0x8002c24
        0x08003616:    4669        iF      MOV      r1,sp
        0x08003618:    483a        :H      LDR      r0,[pc,#232] ; [0x8003704] = 0x1004
        0x0800361a:    8048        H.      STRH     r0,[r1,#2]
        0x0800361c:    1c40        @.      ADDS     r0,r0,#1
        0x0800361e:    8008        ..      STRH     r0,[r1,#0]
        0x08003620:    4839        9H      LDR      r0,[pc,#228] ; [0x8003708] = 0x3c0001
        0x08003622:    9001        ..      STR      r0,[sp,#4]
        0x08003624:    6830        0h      LDR      r0,[r6,#0]
        0x08003626:    9002        ..      STR      r0,[sp,#8]
        0x08003628:    4838        8H      LDR      r0,[pc,#224] ; [0x800370c] = 0x800274d
        0x0800362a:    9004        ..      STR      r0,[sp,#0x10]
        0x0800362c:    4838        8H      LDR      r0,[pc,#224] ; [0x8003710] = 0x800278d
        0x0800362e:    9003        ..      STR      r0,[sp,#0xc]
        0x08003630:    2004        .       MOVS     r0,#4
        0x08003632:    f7fffaf7    ....    BL       hal_fft_set_config ; 0x8002c24
        0x08003636:    f7fffe05    ....    BL       hal_radar_ulp_start ; 0x8003244
        0x0800363a:    f7fffdf3    ....    BL       hal_radar_start ; 0x8003224
        0x0800363e:    f001ff1f    ....    BL       $Ven$TT$L$$critical_section_start ; 0x8005480
        0x08003642:    6837        7h      LDR      r7,[r6,#0]
        0x08003644:    4c33        3L      LDR      r4,[pc,#204] ; [0x8003714] = 0x200107d4
        0x08003646:    7825        %x      LDRB     r5,[r4,#0]
        0x08003648:    f001ff20    .. .    BL       $Ven$TT$L$$critical_section_end ; 0x800548c
        0x0800364c:    2d00        .-      CMP      r5,#0
        0x0800364e:    d001        ..      BEQ      0x8003654 ; main + 292
        0x08003650:    2f00        ./      CMP      r7,#0
        0x08003652:    d104        ..      BNE      0x800365e ; main + 302
        0x08003654:    bf30        0.      WFI      
        0x08003656:    f001ff13    ....    BL       $Ven$TT$L$$critical_section_start ; 0x8005480
        0x0800365a:    6837        7h      LDR      r7,[r6,#0]
        0x0800365c:    e7f3        ..      B        0x8003646 ; main + 278
        0x0800365e:    f7fffde9    ....    BL       hal_radar_stop ; 0x8003234
        0x08003662:    2003        .       MOVS     r0,#3
        0x08003664:    f7fefea2    ....    BL       delay_ms ; 0x80023ac
        0x08003668:    2000        .       MOVS     r0,#0
        0x0800366a:    f001fbb3    ....    BL       ulp_mem_get_addr ; 0x8004dd4
        0x0800366e:    4922        "I      LDR      r1,[pc,#136] ; [0x80036f8] = 0x20020000
        0x08003670:    6889        .h      LDR      r1,[r1,#8]
        0x08003672:    6001        .`      STR      r1,[r0,#0]
        0x08003674:    20ff        .       MOVS     r0,#0xff
        0x08003676:    304e        N0      ADDS     r0,r0,#0x4e
        0x08003678:    f000f954    ..T.    BL       pmu_set_wakeup_time ; 0x8003924
        0x0800367c:    2004        .       MOVS     r0,#4
        0x0800367e:    f000f8a7    ....    BL       pmu_enable_wakeup_source ; 0x80037d0
        0x08003682:    f000f89b    ....    BL       pmu_dcdc_deinit ; 0x80037bc
        0x08003686:    f000f8ab    ....    BL       pmu_enter_sleep ; 0x80037e0
        0x0800368a:    e7fe        ..      B        0x800368a ; main + 346
        0x0800368c:    4822        "H      LDR      r0,[pc,#136] ; [0x8003718] = 0x80073f0
        0x0800368e:    2104        .!      MOVS     r1,#4
        0x08003690:    f7fcfef2    ....    BL       __2printf ; 0x8000478
        0x08003694:    a021        !.      ADR      r0,{pc}+0x88 ; 0x800371c
        0x08003696:    f7fcff93    ....    BL       puts ; 0x80005c0
        0x0800369a:    e7fe        ..      B        0x800369a ; main + 362
    $d.1
    __arm_cp.0_0
        0x0800369c:    200107a0    ...     DCD    536938400
    __arm_cp.0_1
        0x080036a0:    00000203    ....    DCD    515
        0x080036a4:    20504c55    ULP     DCD    542133333
        0x080036a8:    73616c46    Flas    DCD    1935764550
        0x080036ac:    6e755268    hRun    DCD    1853182568
        0x080036b0:    202d2d20     --     DCD    539831584
        0x080036b4:    202c7325    %s,     DCD    539783973
        0x080036b8:    0d207325    %s .    DCD    220230437
        0x080036bc:    0000000a    ....    DCD    10
        0x080036c0:    2072614d    Mar     DCD    544366925
        0x080036c4:    32203732    27 2    DCD    840972082
        0x080036c8:    00363230    026.    DCD    3551792
        0x080036cc:    343a3431    14:4    DCD    876229681
        0x080036d0:    35303a35    5:05    DCD    892353077
        0x080036d4:    00000000    ....    DCD    0
        0x080036d8:    6461200a    . ad    DCD    1684086794
        0x080036dc:    72207264    dr r    DCD    1914729060
        0x080036e0:    25206e75    un %    DCD    622882421
        0x080036e4:    2e2e2064    d ..    DCD    774774884
        0x080036e8:    000a0d2e    ....    DCD    658734
    __arm_cp.0_6
        0x080036ec:    080073ec    .s..    DCD    134247404
    __arm_cp.0_7
        0x080036f0:    20008000    ...     DCD    536903680
    __arm_cp.0_8
        0x080036f4:    08005704    .W..    DCD    134240004
    __arm_cp.0_9
        0x080036f8:    20020000    ...     DCD    537001984
    __arm_cp.0_10
        0x080036fc:    200107d0    ...     DCD    536938448
    __arm_cp.0_11
        0x08003700:    08005528    (U..    DCD    134239528
    __arm_cp.0_12
        0x08003704:    00001004    ....    DCD    4100
    __arm_cp.0_13
        0x08003708:    003c0001    ..<.    DCD    3932161
    __arm_cp.0_14
        0x0800370c:    0800274d    M'..    DCD    134227789
    __arm_cp.0_15
        0x08003710:    0800278d    .'..    DCD    134227853
    __arm_cp.0_16
        0x08003714:    200107d4    ...     DCD    536938452
    __arm_cp.0_17
        0x08003718:    080073f0    .s..    DCD    134247408
        0x0800371c:    6f727245    Erro    DCD    1869771333
        0x08003720:    64203a72    r: d    DCD    1679833714
        0x08003724:    5f706565    eep_    DCD    1601201509
        0x08003728:    65656c73    slee    DCD    1701145715
        0x0800372c:    65725f70    p_re    DCD    1701994352
        0x08003730:    656d5f74    t_me    DCD    1701666676
        0x08003734:    6e695f6d    m_in    DCD    1852399469
        0x08003738:    21217469    it!!    DCD    555840617
        0x0800373c:    000d2021    ! ..    DCD    860193
    $t.10
    memchr
        0x08003740:    1e43        C.      SUBS     r3,r0,#1
        0x08003742:    2a00        .*      CMP      r2,#0
        0x08003744:    d006        ..      BEQ      0x8003754 ; memchr + 20
        0x08003746:    1c58        X.      ADDS     r0,r3,#1
        0x08003748:    1e52        R.      SUBS     r2,r2,#1
        0x0800374a:    785b        [x      LDRB     r3,[r3,#1]
        0x0800374c:    428b        .B      CMP      r3,r1
        0x0800374e:    4603        .F      MOV      r3,r0
        0x08003750:    d1f7        ..      BNE      0x8003742 ; memchr + 2
        0x08003752:    4770        pG      BX       lr
        0x08003754:    2000        .       MOVS     r0,#0
        0x08003756:    4770        pG      BX       lr
    pll_ana_clk_config
        0x08003758:    4770        pG      BX       lr
        0x0800375a:    0000        ..      MOVS     r0,r0
    pmu_clk_dcdc_set
        0x0800375c:    b570        p.      PUSH     {r4-r6,lr}
        0x0800375e:    4604        .F      MOV      r4,r0
        0x08003760:    4d15        .M      LDR      r5,[pc,#84] ; [0x80037b8] = 0x40103405
        0x08003762:    1f6e        n.      SUBS     r6,r5,#5
        0x08003764:    f001fba6    ....    BL       xtal_freq_get ; 0x8004eb4
        0x08003768:    7831        1x      LDRB     r1,[r6,#0]
        0x0800376a:    2208        ."      MOVS     r2,#8
        0x0800376c:    430a        .C      ORRS     r2,r2,r1
        0x0800376e:    7032        2p      STRB     r2,[r6,#0]
        0x08003770:    1900        ..      ADDS     r0,r0,r4
        0x08003772:    0840        @.      LSRS     r0,r0,#1
        0x08003774:    4621        !F      MOV      r1,r4
        0x08003776:    f7fdf80d    ....    BL       __aeabi_uidiv ; 0x8000794
        0x0800377a:    7829        )x      LDRB     r1,[r5,#0]
        0x0800377c:    2207        ."      MOVS     r2,#7
        0x0800377e:    400a        .@      ANDS     r2,r2,r1
        0x08003780:    00c0        ..      LSLS     r0,r0,#3
        0x08003782:    1880        ..      ADDS     r0,r0,r2
        0x08003784:    3808        .8      SUBS     r0,r0,#8
        0x08003786:    7028        (p      STRB     r0,[r5,#0]
        0x08003788:    7828        (x      LDRB     r0,[r5,#0]
        0x0800378a:    2102        .!      MOVS     r1,#2
        0x0800378c:    4301        .C      ORRS     r1,r1,r0
        0x0800378e:    7029        )p      STRB     r1,[r5,#0]
        0x08003790:    7828        (x      LDRB     r0,[r5,#0]
        0x08003792:    21fd        .!      MOVS     r1,#0xfd
        0x08003794:    4001        .@      ANDS     r1,r1,r0
        0x08003796:    7029        )p      STRB     r1,[r5,#0]
        0x08003798:    480c        .H      LDR      r0,[pc,#48] ; [0x80037cc] = 0x40103457
        0x0800379a:    78c1        .x      LDRB     r1,[r0,#3]
        0x0800379c:    2218        ."      MOVS     r2,#0x18
        0x0800379e:    430a        .C      ORRS     r2,r2,r1
        0x080037a0:    70c2        .p      STRB     r2,[r0,#3]
        0x080037a2:    78c1        .x      LDRB     r1,[r0,#3]
        0x080037a4:    2220         "      MOVS     r2,#0x20
        0x080037a6:    430a        .C      ORRS     r2,r2,r1
        0x080037a8:    70c2        .p      STRB     r2,[r0,#3]
        0x080037aa:    7801        .x      LDRB     r1,[r0,#0]
        0x080037ac:    22f8        ."      MOVS     r2,#0xf8
        0x080037ae:    400a        .@      ANDS     r2,r2,r1
        0x080037b0:    1d11        ..      ADDS     r1,r2,#4
        0x080037b2:    7001        .p      STRB     r1,[r0,#0]
        0x080037b4:    bd70        p.      POP      {r4-r6,pc}
        0x080037b6:    46c0        .F      MOV      r8,r8
    $d.17
    __arm_cp.8_0
        0x080037b8:    40103405    .4.@    DCD    1074803717
    $t.22
    pmu_dcdc_deinit
        0x080037bc:    4803        .H      LDR      r0,[pc,#12] ; [0x80037cc] = 0x40103457
        0x080037be:    7801        .x      LDRB     r1,[r0,#0]
        0x080037c0:    220f        ."      MOVS     r2,#0xf
        0x080037c2:    400a        .@      ANDS     r2,r2,r1
        0x080037c4:    3250        P2      ADDS     r2,r2,#0x50
        0x080037c6:    7002        .p      STRB     r2,[r0,#0]
        0x080037c8:    4770        pG      BX       lr
        0x080037ca:    46c0        .F      MOV      r8,r8
    $d.23
    __arm_cp.11_0
        0x080037cc:    40103457    W4.@    DCD    1074803799
    $t.54
    pmu_enable_wakeup_source
        0x080037d0:    4902        .I      LDR      r1,[pc,#8] ; [0x80037dc] = 0x40103419
        0x080037d2:    780a        .x      LDRB     r2,[r1,#0]
        0x080037d4:    4302        .C      ORRS     r2,r2,r0
        0x080037d6:    700a        .p      STRB     r2,[r1,#0]
        0x080037d8:    4770        pG      BX       lr
        0x080037da:    46c0        .F      MOV      r8,r8
    $d.55
    __arm_cp.27_0
        0x080037dc:    40103419    .4.@    DCD    1074803737
    $t.50
    pmu_enter_sleep
        0x080037e0:    482a        *H      LDR      r0,[pc,#168] ; [0x800388c] = 0x4010344b
        0x080037e2:    7801        .x      LDRB     r1,[r0,#0]
        0x080037e4:    2220         "      MOVS     r2,#0x20
        0x080037e6:    430a        .C      ORRS     r2,r2,r1
        0x080037e8:    7002        .p      STRB     r2,[r0,#0]
        0x080037ea:    7941        Ay      LDRB     r1,[r0,#5]
        0x080037ec:    22bf        ."      MOVS     r2,#0xbf
        0x080037ee:    400a        .@      ANDS     r2,r2,r1
        0x080037f0:    7142        Bq      STRB     r2,[r0,#5]
        0x080037f2:    484b        KH      LDR      r0,[pc,#300] ; [0x8003920] = 0x40103406
        0x080037f4:    7801        .x      LDRB     r1,[r0,#0]
        0x080037f6:    2201        ."      MOVS     r2,#1
        0x080037f8:    430a        .C      ORRS     r2,r2,r1
        0x080037fa:    7002        .p      STRB     r2,[r0,#0]
        0x080037fc:    4770        pG      BX       lr
        0x080037fe:    46c0        .F      MOV      r8,r8
    $d.51
    __arm_cp.25_0
        0x08003800:    4010344b    K4.@    DCD    1074803787
    __arm_cp.25_1
        0x08003804:    40103406    .4.@    DCD    1074803718
    $t.38
    pmu_get_bootmode
        0x08003808:    4834        4H      LDR      r0,[pc,#208] ; [0x80038dc] = 0x4010342b
        0x0800380a:    7800        .x      LDRB     r0,[r0,#0]
        0x0800380c:    4770        pG      BX       lr
        0x0800380e:    46c0        .F      MOV      r8,r8
    pmu_mode_get
        0x08003810:    4819        .H      LDR      r0,[pc,#100] ; [0x8003878] = 0x20010625
        0x08003812:    7800        .x      LDRB     r0,[r0,#0]
        0x08003814:    4770        pG      BX       lr
        0x08003816:    46c0        .F      MOV      r8,r8
    pmu_mode_set
        0x08003818:    b570        p.      PUSH     {r4-r6,lr}
        0x0800381a:    4605        .F      MOV      r5,r0
        0x0800381c:    4e16        .N      LDR      r6,[pc,#88] ; [0x8003878] = 0x20010625
        0x0800381e:    7830        0x      LDRB     r0,[r6,#0]
        0x08003820:    2400        .$      MOVS     r4,#0
        0x08003822:    28ff        .(      CMP      r0,#0xff
        0x08003824:    d126        &.      BNE      0x8003874 ; pmu_mode_set + 92
        0x08003826:    f7fefe1b    ....    BL       efuse_read_pmu_mode ; 0x8002460
        0x0800382a:    2d00        .-      CMP      r5,#0
        0x0800382c:    d003        ..      BEQ      0x8003836 ; pmu_mode_set + 30
        0x0800382e:    2800        .(      CMP      r0,#0
        0x08003830:    d101        ..      BNE      0x8003836 ; pmu_mode_set + 30
        0x08003832:    2401        .$      MOVS     r4,#1
        0x08003834:    e01e        ..      B        0x8003874 ; pmu_mode_set + 92
        0x08003836:    4811        .H      LDR      r0,[pc,#68] ; [0x800387c] = 0x40103456
        0x08003838:    2d01        .-      CMP      r5,#1
        0x0800383a:    d00f        ..      BEQ      0x800385c ; pmu_mode_set + 68
        0x0800383c:    2d00        .-      CMP      r5,#0
        0x0800383e:    d118        ..      BNE      0x8003872 ; pmu_mode_set + 90
        0x08003840:    7801        .x      LDRB     r1,[r0,#0]
        0x08003842:    221f        ."      MOVS     r2,#0x1f
        0x08003844:    400a        .@      ANDS     r2,r2,r1
        0x08003846:    7002        .p      STRB     r2,[r0,#0]
        0x08003848:    7841        Ax      LDRB     r1,[r0,#1]
        0x0800384a:    220f        ."      MOVS     r2,#0xf
        0x0800384c:    400a        .@      ANDS     r2,r2,r1
        0x0800384e:    32b0        .2      ADDS     r2,r2,#0xb0
        0x08003850:    7042        Bp      STRB     r2,[r0,#1]
        0x08003852:    213a        :!      MOVS     r1,#0x3a
        0x08003854:    7081        .p      STRB     r1,[r0,#2]
        0x08003856:    2122        "!      MOVS     r1,#0x22
        0x08003858:    70c1        .p      STRB     r1,[r0,#3]
        0x0800385a:    e004        ..      B        0x8003866 ; pmu_mode_set + 78
        0x0800385c:    7841        Ax      LDRB     r1,[r0,#1]
        0x0800385e:    220f        ."      MOVS     r2,#0xf
        0x08003860:    400a        .@      ANDS     r2,r2,r1
        0x08003862:    32e0        .2      ADDS     r2,r2,#0xe0
        0x08003864:    7042        Bp      STRB     r2,[r0,#1]
        0x08003866:    210b        .!      MOVS     r1,#0xb
        0x08003868:    7141        Aq      STRB     r1,[r0,#5]
        0x0800386a:    2120         !      MOVS     r1,#0x20
        0x0800386c:    7181        .q      STRB     r1,[r0,#6]
        0x0800386e:    216b        k!      MOVS     r1,#0x6b
        0x08003870:    71c1        .q      STRB     r1,[r0,#7]
        0x08003872:    7035        5p      STRB     r5,[r6,#0]
        0x08003874:    4620         F      MOV      r0,r4
        0x08003876:    bd70        p.      POP      {r4-r6,pc}
    $d.29
    __arm_cp.14_0
        0x08003878:    20010625    %..     DCD    536938021
    __arm_cp.14_1
        0x0800387c:    40103456    V4.@    DCD    1074803798
    $t.8
    pmu_por_osc_disable
        0x08003880:    4802        .H      LDR      r0,[pc,#8] ; [0x800388c] = 0x4010344b
        0x08003882:    7801        .x      LDRB     r1,[r0,#0]
        0x08003884:    22df        ."      MOVS     r2,#0xdf
        0x08003886:    400a        .@      ANDS     r2,r2,r1
        0x08003888:    7002        .p      STRB     r2,[r0,#0]
        0x0800388a:    4770        pG      BX       lr
    $d.9
    __arm_cp.4_0
        0x0800388c:    4010344b    K4.@    DCD    1074803787
    $t.52
    pmu_retention_select
        0x08003890:    4902        .I      LDR      r1,[pc,#8] ; [0x800389c] = 0x40103416
        0x08003892:    2200        ."      MOVS     r2,#0
        0x08003894:    700a        .p      STRB     r2,[r1,#0]
        0x08003896:    7048        Hp      STRB     r0,[r1,#1]
        0x08003898:    4770        pG      BX       lr
        0x0800389a:    46c0        .F      MOV      r8,r8
    $d.53
    __arm_cp.26_0
        0x0800389c:    40103416    .4.@    DCD    1074803734
    $t.12
    pmu_rf_pwr_off
        0x080038a0:    4805        .H      LDR      r0,[pc,#20] ; [0x80038b8] = 0x40103468
        0x080038a2:    7801        .x      LDRB     r1,[r0,#0]
        0x080038a4:    227f        ."      MOVS     r2,#0x7f
        0x080038a6:    400a        .@      ANDS     r2,r2,r1
        0x080038a8:    7002        .p      STRB     r2,[r0,#0]
        0x080038aa:    4770        pG      BX       lr
    pmu_rf_pwr_on
        0x080038ac:    4802        .H      LDR      r0,[pc,#8] ; [0x80038b8] = 0x40103468
        0x080038ae:    7801        .x      LDRB     r1,[r0,#0]
        0x080038b0:    2280        ."      MOVS     r2,#0x80
        0x080038b2:    430a        .C      ORRS     r2,r2,r1
        0x080038b4:    7002        .p      STRB     r2,[r0,#0]
        0x080038b6:    4770        pG      BX       lr
    $d.11
    __arm_cp.5_0
        0x080038b8:    40103468    h4.@    DCD    1074803816
    $t.40
    pmu_set_boot_addr
        0x080038bc:    4904        .I      LDR      r1,[pc,#16] ; [0x80038d0] = 0x4010342c
        0x080038be:    7008        .p      STRB     r0,[r1,#0]
        0x080038c0:    0a02        ..      LSRS     r2,r0,#8
        0x080038c2:    704a        Jp      STRB     r2,[r1,#1]
        0x080038c4:    0c02        ..      LSRS     r2,r0,#16
        0x080038c6:    708a        .p      STRB     r2,[r1,#2]
        0x080038c8:    0e00        ..      LSRS     r0,r0,#24
        0x080038ca:    70c8        .p      STRB     r0,[r1,#3]
        0x080038cc:    4770        pG      BX       lr
        0x080038ce:    46c0        .F      MOV      r8,r8
    $d.41
    __arm_cp.20_0
        0x080038d0:    4010342c    ,4.@    DCD    1074803756
    $t.36
    pmu_set_bootmode
        0x080038d4:    4901        .I      LDR      r1,[pc,#4] ; [0x80038dc] = 0x4010342b
        0x080038d6:    7008        .p      STRB     r0,[r1,#0]
        0x080038d8:    4770        pG      BX       lr
        0x080038da:    46c0        .F      MOV      r8,r8
    $d.37
    __arm_cp.18_0
        0x080038dc:    4010342b    +4.@    DCD    1074803755
    $t.67
    pmu_set_dig_vcore
        0x080038e0:    2107        .!      MOVS     r1,#7
        0x080038e2:    4001        .@      ANDS     r1,r1,r0
        0x080038e4:    4803        .H      LDR      r0,[pc,#12] ; [0x80038f4] = 0x40103450
        0x080038e6:    7802        .x      LDRB     r2,[r0,#0]
        0x080038e8:    23f8        .#      MOVS     r3,#0xf8
        0x080038ea:    4013        .@      ANDS     r3,r3,r2
        0x080038ec:    1859        Y.      ADDS     r1,r3,r1
        0x080038ee:    7001        .p      STRB     r1,[r0,#0]
        0x080038f0:    4770        pG      BX       lr
        0x080038f2:    46c0        .F      MOV      r8,r8
    $d.68
    __arm_cp.34_0
        0x080038f4:    40103450    P4.@    DCD    1074803792
    $t.64
    pmu_set_dvs
        0x080038f8:    1e41        A.      SUBS     r1,r0,#1
        0x080038fa:    4188        .A      SBCS     r0,r0,r1
        0x080038fc:    0180        ..      LSLS     r0,r0,#6
        0x080038fe:    4908        .I      LDR      r1,[pc,#32] ; [0x8003920] = 0x40103406
        0x08003900:    780a        .x      LDRB     r2,[r1,#0]
        0x08003902:    23bf        .#      MOVS     r3,#0xbf
        0x08003904:    4013        .@      ANDS     r3,r3,r2
        0x08003906:    1818        ..      ADDS     r0,r3,r0
        0x08003908:    7008        .p      STRB     r0,[r1,#0]
        0x0800390a:    4770        pG      BX       lr
    pmu_set_retention
        0x0800390c:    4241        AB      RSBS     r1,r0,#0
        0x0800390e:    4141        AA      ADCS     r1,r1,r0
        0x08003910:    0088        ..      LSLS     r0,r1,#2
        0x08003912:    4903        .I      LDR      r1,[pc,#12] ; [0x8003920] = 0x40103406
        0x08003914:    780a        .x      LDRB     r2,[r1,#0]
        0x08003916:    23fb        .#      MOVS     r3,#0xfb
        0x08003918:    4013        .@      ANDS     r3,r3,r2
        0x0800391a:    1818        ..      ADDS     r0,r3,r0
        0x0800391c:    7008        .p      STRB     r0,[r1,#0]
        0x0800391e:    4770        pG      BX       lr
    $d.47
    __arm_cp.23_0
        0x08003920:    40103406    .4.@    DCD    1074803718
    $t.42
    pmu_set_wakeup_time
        0x08003924:    0141        A.      LSLS     r1,r0,#5
        0x08003926:    4a03        .J      LDR      r2,[pc,#12] ; [0x8003934] = 0x40103425
        0x08003928:    7011        .p      STRB     r1,[r2,#0]
        0x0800392a:    08c1        ..      LSRS     r1,r0,#3
        0x0800392c:    7051        Qp      STRB     r1,[r2,#1]
        0x0800392e:    0ac0        ..      LSRS     r0,r0,#11
        0x08003930:    7090        .p      STRB     r0,[r2,#2]
        0x08003932:    4770        pG      BX       lr
    $d.43
    __arm_cp.21_0
        0x08003934:    40103425    %4.@    DCD    1074803749
    $t.85
    pmu_version_id_get
        0x08003938:    4801        .H      LDR      r0,[pc,#4] ; [0x8003940] = 0x4010346d
        0x0800393a:    7800        .x      LDRB     r0,[r0,#0]
        0x0800393c:    4770        pG      BX       lr
        0x0800393e:    46c0        .F      MOV      r8,r8
    $d.86
    __arm_cp.43_0
        0x08003940:    4010346d    m4.@    DCD    1074803821
    $t.56
    radar_chirp_num_get
        0x08003944:    0140        @.      LSLS     r0,r0,#5
        0x08003946:    4908        .I      LDR      r1,[pc,#32] ; [0x8003968] = 0x40012804
        0x08003948:    5840        @X      LDR      r0,[r0,r1]
        0x0800394a:    b280        ..      UXTH     r0,r0
        0x0800394c:    1c40        @.      ADDS     r0,r0,#1
        0x0800394e:    4770        pG      BX       lr
    radar_chirp_num_set
        0x08003950:    b510        ..      PUSH     {r4,lr}
        0x08003952:    0140        @.      LSLS     r0,r0,#5
        0x08003954:    4a04        .J      LDR      r2,[pc,#16] ; [0x8003968] = 0x40012804
        0x08003956:    5883        .X      LDR      r3,[r0,r2]
        0x08003958:    4c46        FL      LDR      r4,[pc,#280] ; [0x8003a74] = 0xffff0000
        0x0800395a:    401c        .@      ANDS     r4,r4,r3
        0x0800395c:    1e49        I.      SUBS     r1,r1,#1
        0x0800395e:    b289        ..      UXTH     r1,r1
        0x08003960:    1861        a.      ADDS     r1,r4,r1
        0x08003962:    5081        .P      STR      r1,[r0,r2]
        0x08003964:    bd10        ..      POP      {r4,pc}
        0x08003966:    46c0        .F      MOV      r8,r8
    $d.59
    __arm_cp.29_0
        0x08003968:    40012804    .(.@    DCD    1073817604
    $t.0
    radar_chirp_profile_config
        0x0800396c:    b5f0        ..      PUSH     {r4-r7,lr}
        0x0800396e:    b08b        ..      SUB      sp,sp,#0x2c
        0x08003970:    460e        .F      MOV      r6,r1
        0x08003972:    9001        ..      STR      r0,[sp,#4]
        0x08003974:    680c        .h      LDR      r4,[r1,#0]
        0x08003976:    6848        Hh      LDR      r0,[r1,#4]
        0x08003978:    9005        ..      STR      r0,[sp,#0x14]
        0x0800397a:    6888        .h      LDR      r0,[r1,#8]
        0x0800397c:    9002        ..      STR      r0,[sp,#8]
        0x0800397e:    68cd        .h      LDR      r5,[r1,#0xc]
        0x08003980:    6908        .i      LDR      r0,[r1,#0x10]
        0x08003982:    9503        ..      STR      r5,[sp,#0xc]
        0x08003984:    9004        ..      STR      r0,[sp,#0x10]
        0x08003986:    4345        EC      MULS     r5,r0,r5
        0x08003988:    6a09        .j      LDR      r1,[r1,#0x20]
        0x0800398a:    6a70        pj      LDR      r0,[r6,#0x24]
        0x0800398c:    6ab7        .j      LDR      r7,[r6,#0x28]
        0x0800398e:    69b2        .i      LDR      r2,[r6,#0x18]
        0x08003990:    2300        .#      MOVS     r3,#0
        0x08003992:    42a7        .B      CMP      r7,r4
        0x08003994:    9009        ..      STR      r0,[sp,#0x24]
        0x08003996:    9108        ..      STR      r1,[sp,#0x20]
        0x08003998:    9207        ..      STR      r2,[sp,#0x1c]
        0x0800399a:    d916        ..      BLS      0x80039ca ; radar_chirp_profile_config + 94
        0x0800399c:    6af0        .j      LDR      r0,[r6,#0x2c]
        0x0800399e:    9006        ..      STR      r0,[sp,#0x18]
        0x080039a0:    207d        }       MOVS     r0,#0x7d
        0x080039a2:    00c1        ..      LSLS     r1,r0,#3
        0x080039a4:    4628        (F      MOV      r0,r5
        0x080039a6:    930a        ..      STR      r3,[sp,#0x28]
        0x080039a8:    f7fcfef4    ....    BL       __aeabi_uidiv ; 0x8000794
        0x080039ac:    9b0a        ..      LDR      r3,[sp,#0x28]
        0x080039ae:    1900        ..      ADDS     r0,r0,r4
        0x080039b0:    4287        .B      CMP      r7,r0
        0x080039b2:    4619        .F      MOV      r1,r3
        0x080039b4:    463a        :F      MOV      r2,r7
        0x080039b6:    d80a        ..      BHI      0x80039ce ; radar_chirp_profile_config + 98
        0x080039b8:    9906        ..      LDR      r1,[sp,#0x18]
        0x080039ba:    2900        .)      CMP      r1,#0
        0x080039bc:    d002        ..      BEQ      0x80039c4 ; radar_chirp_profile_config + 88
        0x080039be:    0408        ..      LSLS     r0,r1,#16
        0x080039c0:    49fb        .I      LDR      r1,[pc,#1004] ; [0x8003db0] = 0xffff0000
        0x080039c2:    1841        A.      ADDS     r1,r0,r1
        0x080039c4:    0090        ..      LSLS     r0,r2,#2
        0x080039c6:    1c43        C.      ADDS     r3,r0,#1
        0x080039c8:    e001        ..      B        0x80039ce ; radar_chirp_profile_config + 98
        0x080039ca:    4619        .F      MOV      r1,r3
        0x080039cc:    463a        :F      MOV      r2,r7
        0x080039ce:    7d30        0}      LDRB     r0,[r6,#0x14]
        0x080039d0:    4f29        )O      LDR      r7,[pc,#164] ; [0x8003a78] = 0x1388
        0x080039d2:    2800        .(      CMP      r0,#0
        0x080039d4:    930a        ..      STR      r3,[sp,#0x28]
        0x080039d6:    9106        ..      STR      r1,[sp,#0x18]
        0x080039d8:    d00d        ..      BEQ      0x80039f6 ; radar_chirp_profile_config + 138
        0x080039da:    207d        }       MOVS     r0,#0x7d
        0x080039dc:    00c1        ..      LSLS     r1,r0,#3
        0x080039de:    2b00        .+      CMP      r3,#0
        0x080039e0:    d001        ..      BEQ      0x80039e6 ; radar_chirp_profile_config + 122
        0x080039e2:    1b15        ..      SUBS     r5,r2,r4
        0x080039e4:    434d        MC      MULS     r5,r1,r5
        0x080039e6:    006a        j.      LSLS     r2,r5,#1
        0x080039e8:    0080        ..      LSLS     r0,r0,#2
        0x080039ea:    1810        ..      ADDS     r0,r2,r0
        0x080039ec:    f7fcfed2    ....    BL       __aeabi_uidiv ; 0x8000794
        0x080039f0:    0040        @.      LSLS     r0,r0,#1
        0x080039f2:    1c45        E.      ADDS     r5,r0,#1
        0x080039f4:    e009        ..      B        0x8003a0a ; radar_chirp_profile_config + 158
        0x080039f6:    200d        .       MOVS     r0,#0xd
        0x080039f8:    0200        ..      LSLS     r0,r0,#8
        0x080039fa:    69f1        .i      LDR      r1,[r6,#0x1c]
        0x080039fc:    4341        AC      MULS     r1,r0,r1
        0x080039fe:    19c8        ..      ADDS     r0,r1,r7
        0x08003a00:    491e        .I      LDR      r1,[pc,#120] ; [0x8003a7c] = 0x2710
        0x08003a02:    f7fcfec7    ....    BL       __aeabi_uidiv ; 0x8000794
        0x08003a06:    4d1e        .M      LDR      r5,[pc,#120] ; [0x8003a80] = 0x7fffe
        0x08003a08:    4005        .@      ANDS     r5,r5,r0
        0x08003a0a:    9b03        ..      LDR      r3,[sp,#0xc]
        0x08003a0c:    9e02        ..      LDR      r6,[sp,#8]
        0x08003a0e:    9801        ..      LDR      r0,[sp,#4]
        0x08003a10:    0140        @.      LSLS     r0,r0,#5
        0x08003a12:    0421        !.      LSLS     r1,r4,#16
        0x08003a14:    4a1b        .J      LDR      r2,[pc,#108] ; [0x8003a84] = 0x40012800
        0x08003a16:    5081        .P      STR      r1,[r0,r2]
        0x08003a18:    1884        ..      ADDS     r4,r0,r2
        0x08003a1a:    0430        0.      LSLS     r0,r6,#16
        0x08003a1c:    4ee4        .N      LDR      r6,[pc,#912] ; [0x8003db0] = 0xffff0000
        0x08003a1e:    1980        ..      ADDS     r0,r0,r6
        0x08003a20:    9905        ..      LDR      r1,[sp,#0x14]
        0x08003a22:    1e49        I.      SUBS     r1,r1,#1
        0x08003a24:    b289        ..      UXTH     r1,r1
        0x08003a26:    4301        .C      ORRS     r1,r1,r0
        0x08003a28:    6061        a`      STR      r1,[r4,#4]
        0x08003a2a:    200d        .       MOVS     r0,#0xd
        0x08003a2c:    0300        ..      LSLS     r0,r0,#12
        0x08003a2e:    4358        XC      MULS     r0,r3,r0
        0x08003a30:    19c0        ..      ADDS     r0,r0,r7
        0x08003a32:    4912        .I      LDR      r1,[pc,#72] ; [0x8003a7c] = 0x2710
        0x08003a34:    f7fcfeae    ....    BL       __aeabi_uidiv ; 0x8000794
        0x08003a38:    9904        ..      LDR      r1,[sp,#0x10]
        0x08003a3a:    0409        ..      LSLS     r1,r1,#16
        0x08003a3c:    1989        ..      ADDS     r1,r1,r6
        0x08003a3e:    b280        ..      UXTH     r0,r0
        0x08003a40:    4308        .C      ORRS     r0,r0,r1
        0x08003a42:    60a0        .`      STR      r0,[r4,#8]
        0x08003a44:    0428        (.      LSLS     r0,r5,#16
        0x08003a46:    9907        ..      LDR      r1,[sp,#0x1c]
        0x08003a48:    1e49        I.      SUBS     r1,r1,#1
        0x08003a4a:    b289        ..      UXTH     r1,r1
        0x08003a4c:    1840        @.      ADDS     r0,r0,r1
        0x08003a4e:    60e0        .`      STR      r0,[r4,#0xc]
        0x08003a50:    9808        ..      LDR      r0,[sp,#0x20]
        0x08003a52:    1e40        @.      SUBS     r0,r0,#1
        0x08003a54:    b280        ..      UXTH     r0,r0
        0x08003a56:    6120         a      STR      r0,[r4,#0x10]
        0x08003a58:    20ff        .       MOVS     r0,#0xff
        0x08003a5a:    0600        ..      LSLS     r0,r0,#24
        0x08003a5c:    9909        ..      LDR      r1,[sp,#0x24]
        0x08003a5e:    4381        .C      BICS     r1,r1,r0
        0x08003a60:    6161        aa      STR      r1,[r4,#0x14]
        0x08003a62:    2000        .       MOVS     r0,#0
        0x08003a64:    61a0        .a      STR      r0,[r4,#0x18]
        0x08003a66:    980a        ..      LDR      r0,[sp,#0x28]
        0x08003a68:    b280        ..      UXTH     r0,r0
        0x08003a6a:    9906        ..      LDR      r1,[sp,#0x18]
        0x08003a6c:    4308        .C      ORRS     r0,r0,r1
        0x08003a6e:    61e0        .a      STR      r0,[r4,#0x1c]
        0x08003a70:    b00b        ..      ADD      sp,sp,#0x2c
        0x08003a72:    bdf0        ..      POP      {r4-r7,pc}
    $d.1
    __arm_cp.0_0
        0x08003a74:    ffff0000    ....    DCD    4294901760
    __arm_cp.0_1
        0x08003a78:    00001388    ....    DCD    5000
    __arm_cp.0_2
        0x08003a7c:    00002710    .'..    DCD    10000
    __arm_cp.0_3
        0x08003a80:    0007fffe    ....    DCD    524286
    __arm_cp.0_4
        0x08003a84:    40012800    .(.@    DCD    1073817600
    $t.68
    radar_dcoc_set
        0x08003a88:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x08003a8a:    4a0b        .J      LDR      r2,[pc,#44] ; [0x8003ab8] = 0x40103048
        0x08003a8c:    7813        .x      LDRB     r3,[r2,#0]
        0x08003a8e:    2408        .$      MOVS     r4,#8
        0x08003a90:    431c        .C      ORRS     r4,r4,r3
        0x08003a92:    7014        .p      STRB     r4,[r2,#0]
        0x08003a94:    233f        ?#      MOVS     r3,#0x3f
        0x08003a96:    4018        .@      ANDS     r0,r0,r3
        0x08003a98:    7854        Tx      LDRB     r4,[r2,#1]
        0x08003a9a:    25c0        .%      MOVS     r5,#0xc0
        0x08003a9c:    402c        ,@      ANDS     r4,r4,r5
        0x08003a9e:    1820         .      ADDS     r0,r4,r0
        0x08003aa0:    7050        Pp      STRB     r0,[r2,#1]
        0x08003aa2:    7850        Px      LDRB     r0,[r2,#1]
        0x08003aa4:    2440        @$      MOVS     r4,#0x40
        0x08003aa6:    4304        .C      ORRS     r4,r4,r0
        0x08003aa8:    7054        Tp      STRB     r4,[r2,#1]
        0x08003aaa:    4019        .@      ANDS     r1,r1,r3
        0x08003aac:    7890        .x      LDRB     r0,[r2,#2]
        0x08003aae:    4028        (@      ANDS     r0,r0,r5
        0x08003ab0:    1840        @.      ADDS     r0,r0,r1
        0x08003ab2:    7090        .p      STRB     r0,[r2,#2]
        0x08003ab4:    bdb0        ..      POP      {r4,r5,r7,pc}
        0x08003ab6:    46c0        .F      MOV      r8,r8
    $d.69
    __arm_cp.34_0
        0x08003ab8:    40103048    H0.@    DCD    1074802760
    $t.52
    radar_deinit
        0x08003abc:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08003abe:    b083        ..      SUB      sp,sp,#0xc
        0x08003ac0:    9002        ..      STR      r0,[sp,#8]
        0x08003ac2:    f000fef5    ....    BL       radar_tx_pa_off ; 0x80048b0
        0x08003ac6:    4d32        2M      LDR      r5,[pc,#200] ; [0x8003b90] = 0x40103020
        0x08003ac8:    7ae8        .z      LDRB     r0,[r5,#0xb]
        0x08003aca:    21bb        .!      MOVS     r1,#0xbb
        0x08003acc:    4001        .@      ANDS     r1,r1,r0
        0x08003ace:    72e9        .r      STRB     r1,[r5,#0xb]
        0x08003ad0:    7c68        h|      LDRB     r0,[r5,#0x11]
        0x08003ad2:    21ef        .!      MOVS     r1,#0xef
        0x08003ad4:    4001        .@      ANDS     r1,r1,r0
        0x08003ad6:    7469        it      STRB     r1,[r5,#0x11]
        0x08003ad8:    7f28        (.      LDRB     r0,[r5,#0x1c]
        0x08003ada:    21de        .!      MOVS     r1,#0xde
        0x08003adc:    9101        ..      STR      r1,[sp,#4]
        0x08003ade:    4008        .@      ANDS     r0,r0,r1
        0x08003ae0:    7728        (w      STRB     r0,[r5,#0x1c]
        0x08003ae2:    7fa8        ..      LDRB     r0,[r5,#0x1e]
        0x08003ae4:    26fe        .&      MOVS     r6,#0xfe
        0x08003ae6:    4030        0@      ANDS     r0,r0,r6
        0x08003ae8:    77a8        .w      STRB     r0,[r5,#0x1e]
        0x08003aea:    482a        *H      LDR      r0,[pc,#168] ; [0x8003b94] = 0x40103041
        0x08003aec:    7801        .x      LDRB     r1,[r0,#0]
        0x08003aee:    227f        ."      MOVS     r2,#0x7f
        0x08003af0:    400a        .@      ANDS     r2,r2,r1
        0x08003af2:    7002        .p      STRB     r2,[r0,#0]
        0x08003af4:    7841        Ax      LDRB     r1,[r0,#1]
        0x08003af6:    4031        1@      ANDS     r1,r1,r6
        0x08003af8:    7041        Ap      STRB     r1,[r0,#1]
        0x08003afa:    4c27        'L      LDR      r4,[pc,#156] ; [0x8003b98] = 0x40103000
        0x08003afc:    7f20         .      LDRB     r0,[r4,#0x1c]
        0x08003afe:    4030        0@      ANDS     r0,r0,r6
        0x08003b00:    7720         w      STRB     r0,[r4,#0x1c]
        0x08003b02:    7f60        `.      LDRB     r0,[r4,#0x1d]
        0x08003b04:    21df        .!      MOVS     r1,#0xdf
        0x08003b06:    4001        .@      ANDS     r1,r1,r0
        0x08003b08:    7761        aw      STRB     r1,[r4,#0x1d]
        0x08003b0a:    7fa0        ..      LDRB     r0,[r4,#0x1e]
        0x08003b0c:    27bf        .'      MOVS     r7,#0xbf
        0x08003b0e:    4038        8@      ANDS     r0,r0,r7
        0x08003b10:    77a0        .w      STRB     r0,[r4,#0x1e]
        0x08003b12:    7f20         .      LDRB     r0,[r4,#0x1c]
        0x08003b14:    218f        .!      MOVS     r1,#0x8f
        0x08003b16:    4001        .@      ANDS     r1,r1,r0
        0x08003b18:    3120         1      ADDS     r1,r1,#0x20
        0x08003b1a:    7721        !w      STRB     r1,[r4,#0x1c]
        0x08003b1c:    7f28        (.      LDRB     r0,[r5,#0x1c]
        0x08003b1e:    4038        8@      ANDS     r0,r0,r7
        0x08003b20:    7728        (w      STRB     r0,[r5,#0x1c]
        0x08003b22:    7921        !y      LDRB     r1,[r4,#4]
        0x08003b24:    20f8        .       MOVS     r0,#0xf8
        0x08003b26:    4001        .@      ANDS     r1,r1,r0
        0x08003b28:    7121        !q      STRB     r1,[r4,#4]
        0x08003b2a:    7b21        !{      LDRB     r1,[r4,#0xc]
        0x08003b2c:    4031        1@      ANDS     r1,r1,r6
        0x08003b2e:    7321        !s      STRB     r1,[r4,#0xc]
        0x08003b30:    9902        ..      LDR      r1,[sp,#8]
        0x08003b32:    2901        .)      CMP      r1,#1
        0x08003b34:    d105        ..      BNE      0x8003b42 ; radar_deinit + 134
        0x08003b36:    7821        !x      LDRB     r1,[r4,#0]
        0x08003b38:    4001        .@      ANDS     r1,r1,r0
        0x08003b3a:    7021        !p      STRB     r1,[r4,#0]
        0x08003b3c:    7a20         z      LDRB     r0,[r4,#8]
        0x08003b3e:    4030        0@      ANDS     r0,r0,r6
        0x08003b40:    7220         r      STRB     r0,[r4,#8]
        0x08003b42:    f7fffead    ....    BL       pmu_rf_pwr_off ; 0x80038a0
        0x08003b46:    7ba8        .{      LDRB     r0,[r5,#0xe]
        0x08003b48:    4038        8@      ANDS     r0,r0,r7
        0x08003b4a:    73a8        .s      STRB     r0,[r5,#0xe]
        0x08003b4c:    7be8        .{      LDRB     r0,[r5,#0xf]
        0x08003b4e:    21f7        .!      MOVS     r1,#0xf7
        0x08003b50:    4008        .@      ANDS     r0,r0,r1
        0x08003b52:    73e8        .s      STRB     r0,[r5,#0xf]
        0x08003b54:    7c28        (|      LDRB     r0,[r5,#0x10]
        0x08003b56:    9a01        ..      LDR      r2,[sp,#4]
        0x08003b58:    4010        .@      ANDS     r0,r0,r2
        0x08003b5a:    7428        (t      STRB     r0,[r5,#0x10]
        0x08003b5c:    7c68        h|      LDRB     r0,[r5,#0x11]
        0x08003b5e:    4008        .@      ANDS     r0,r0,r1
        0x08003b60:    7468        ht      STRB     r0,[r5,#0x11]
        0x08003b62:    7fe0        ..      LDRB     r0,[r4,#0x1f]
        0x08003b64:    211f        .!      MOVS     r1,#0x1f
        0x08003b66:    4001        .@      ANDS     r1,r1,r0
        0x08003b68:    77e1        .w      STRB     r1,[r4,#0x1f]
        0x08003b6a:    7928        (y      LDRB     r0,[r5,#4]
        0x08003b6c:    21fd        .!      MOVS     r1,#0xfd
        0x08003b6e:    4001        .@      ANDS     r1,r1,r0
        0x08003b70:    7129        )q      STRB     r1,[r5,#4]
        0x08003b72:    9802        ..      LDR      r0,[sp,#8]
        0x08003b74:    f000fefc    ....    BL       rf_ldo_sdm_en_clear ; 0x8004970
        0x08003b78:    7828        (x      LDRB     r0,[r5,#0]
        0x08003b7a:    4030        0@      ANDS     r0,r0,r6
        0x08003b7c:    7028        (p      STRB     r0,[r5,#0]
        0x08003b7e:    78a8        .x      LDRB     r0,[r5,#2]
        0x08003b80:    4030        0@      ANDS     r0,r0,r6
        0x08003b82:    70a8        .p      STRB     r0,[r5,#2]
        0x08003b84:    7928        (y      LDRB     r0,[r5,#4]
        0x08003b86:    4030        0@      ANDS     r0,r0,r6
        0x08003b88:    7128        (q      STRB     r0,[r5,#4]
        0x08003b8a:    b003        ..      ADD      sp,sp,#0xc
        0x08003b8c:    bdf0        ..      POP      {r4-r7,pc}
        0x08003b8e:    46c0        .F      MOV      r8,r8
    $d.53
    __arm_cp.26_0
        0x08003b90:    40103020     0.@    DCD    1074802720
    __arm_cp.26_1
        0x08003b94:    40103041    A0.@    DCD    1074802753
    __arm_cp.26_2
        0x08003b98:    40103000    .0.@    DCD    1074802688
    $t.4
    radar_drv_get_uuid
        0x08003b9c:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x08003b9e:    2800        .(      CMP      r0,#0
        0x08003ba0:    d017        ..      BEQ      0x8003bd2 ; radar_drv_get_uuid + 54
        0x08003ba2:    4604        .F      MOV      r4,r0
        0x08003ba4:    4d0b        .M      LDR      r5,[pc,#44] ; [0x8003bd4] = 0x200108a0
        0x08003ba6:    6868        hh      LDR      r0,[r5,#4]
        0x08003ba8:    68a9        .h      LDR      r1,[r5,#8]
        0x08003baa:    4301        .C      ORRS     r1,r1,r0
        0x08003bac:    d101        ..      BNE      0x8003bb2 ; radar_drv_get_uuid + 22
        0x08003bae:    f001fc73    ..s.    BL       $Ven$TT$L$$spifls_get_flash_uid ; 0x8005498
        0x08003bb2:    6868        hh      LDR      r0,[r5,#4]
        0x08003bb4:    68a9        .h      LDR      r1,[r5,#8]
        0x08003bb6:    7121        !q      STRB     r1,[r4,#4]
        0x08003bb8:    7020         p      STRB     r0,[r4,#0]
        0x08003bba:    0e0a        ..      LSRS     r2,r1,#24
        0x08003bbc:    71e2        .q      STRB     r2,[r4,#7]
        0x08003bbe:    0c0a        ..      LSRS     r2,r1,#16
        0x08003bc0:    71a2        .q      STRB     r2,[r4,#6]
        0x08003bc2:    0a09        ..      LSRS     r1,r1,#8
        0x08003bc4:    7161        aq      STRB     r1,[r4,#5]
        0x08003bc6:    0e01        ..      LSRS     r1,r0,#24
        0x08003bc8:    70e1        .p      STRB     r1,[r4,#3]
        0x08003bca:    0c01        ..      LSRS     r1,r0,#16
        0x08003bcc:    70a1        .p      STRB     r1,[r4,#2]
        0x08003bce:    0a00        ..      LSRS     r0,r0,#8
        0x08003bd0:    7060        `p      STRB     r0,[r4,#1]
        0x08003bd2:    bdb0        ..      POP      {r4,r5,r7,pc}
    $d.5
    __arm_cp.2_0
        0x08003bd4:    200108a0    ...     DCD    536938656
    $t.44
    radar_faston_time_set
        0x08003bd8:    21ff        .!      MOVS     r1,#0xff
        0x08003bda:    0409        ..      LSLS     r1,r1,#16
        0x08003bdc:    4a03        .J      LDR      r2,[pc,#12] ; [0x8003bec] = 0x40012060
        0x08003bde:    6813        .h      LDR      r3,[r2,#0]
        0x08003be0:    438b        .C      BICS     r3,r3,r1
        0x08003be2:    0400        ..      LSLS     r0,r0,#16
        0x08003be4:    1818        ..      ADDS     r0,r3,r0
        0x08003be6:    6010        .`      STR      r0,[r2,#0]
        0x08003be8:    4770        pG      BX       lr
        0x08003bea:    46c0        .F      MOV      r8,r8
    $d.45
    __arm_cp.22_0
        0x08003bec:    40012060    ` .@    DCD    1073815648
    $t.0
    radar_filter_cfg
        0x08003bf0:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x08003bf2:    4604        .F      MOV      r4,r0
        0x08003bf4:    7800        .x      LDRB     r0,[r0,#0]
        0x08003bf6:    2501        .%      MOVS     r5,#1
        0x08003bf8:    2800        .(      CMP      r0,#0
        0x08003bfa:    4628        (F      MOV      r0,r5
        0x08003bfc:    d103        ..      BNE      0x8003c06 ; radar_filter_cfg + 22
        0x08003bfe:    f000fd61    ..a.    BL       radar_rx_ch_get ; 0x80046c4
        0x08003c02:    1e41        A.      SUBS     r1,r0,#1
        0x08003c04:    4188        .A      SBCS     r0,r0,r1
        0x08003c06:    4913        .I      LDR      r1,[pc,#76] ; [0x8003c54] = 0x40013000
        0x08003c08:    680a        .h      LDR      r2,[r1,#0]
        0x08003c0a:    230c        .#      MOVS     r3,#0xc
        0x08003c0c:    4013        .@      ANDS     r3,r3,r2
        0x08003c0e:    1818        ..      ADDS     r0,r3,r0
        0x08003c10:    7862        bx      LDRB     r2,[r4,#1]
        0x08003c12:    07d2        ..      LSLS     r2,r2,#31
        0x08003c14:    0f92        ..      LSRS     r2,r2,#30
        0x08003c16:    1880        ..      ADDS     r0,r0,r2
        0x08003c18:    78a2        .x      LDRB     r2,[r4,#2]
        0x08003c1a:    0112        ..      LSLS     r2,r2,#4
        0x08003c1c:    1880        ..      ADDS     r0,r0,r2
        0x08003c1e:    78e2        .x      LDRB     r2,[r4,#3]
        0x08003c20:    0312        ..      LSLS     r2,r2,#12
        0x08003c22:    1880        ..      ADDS     r0,r0,r2
        0x08003c24:    88a2        ..      LDRH     r2,[r4,#4]
        0x08003c26:    1e52        R.      SUBS     r2,r2,#1
        0x08003c28:    0592        ..      LSLS     r2,r2,#22
        0x08003c2a:    0892        ..      LSRS     r2,r2,#2
        0x08003c2c:    1880        ..      ADDS     r0,r0,r2
        0x08003c2e:    79a2        .y      LDRB     r2,[r4,#6]
        0x08003c30:    07d2        ..      LSLS     r2,r2,#31
        0x08003c32:    0852        R.      LSRS     r2,r2,#1
        0x08003c34:    1880        ..      ADDS     r0,r0,r2
        0x08003c36:    79e2        .y      LDRB     r2,[r4,#7]
        0x08003c38:    07d2        ..      LSLS     r2,r2,#31
        0x08003c3a:    4302        .C      ORRS     r2,r2,r0
        0x08003c3c:    600a        .`      STR      r2,[r1,#0]
        0x08003c3e:    04e8        ..      LSLS     r0,r5,#19
        0x08003c40:    690a        .i      LDR      r2,[r1,#0x10]
        0x08003c42:    4302        .C      ORRS     r2,r2,r0
        0x08003c44:    610a        .a      STR      r2,[r1,#0x10]
        0x08003c46:    bdb0        ..      POP      {r4,r5,r7,pc}
    radar_filter_chirp_size_get
        0x08003c48:    4802        .H      LDR      r0,[pc,#8] ; [0x8003c54] = 0x40013000
        0x08003c4a:    6800        .h      LDR      r0,[r0,#0]
        0x08003c4c:    0080        ..      LSLS     r0,r0,#2
        0x08003c4e:    0d80        ..      LSRS     r0,r0,#22
        0x08003c50:    1c40        @.      ADDS     r0,r0,#1
        0x08003c52:    4770        pG      BX       lr
    $d.3
    __arm_cp.1_0
        0x08003c54:    40013000    .0.@    DCD    1073819648
    $t.10
    radar_filter_dma_cfg
        0x08003c58:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x08003c5a:    4604        .F      MOV      r4,r0
        0x08003c5c:    2001        .       MOVS     r0,#1
        0x08003c5e:    0485        ..      LSLS     r5,r0,#18
        0x08003c60:    78a0        .x      LDRB     r0,[r4,#2]
        0x08003c62:    2800        .(      CMP      r0,#0
        0x08003c64:    d104        ..      BNE      0x8003c70 ; radar_filter_dma_cfg + 24
        0x08003c66:    f000fd2d    ..-.    BL       radar_rx_ch_get ; 0x80046c4
        0x08003c6a:    2800        .(      CMP      r0,#0
        0x08003c6c:    d100        ..      BNE      0x8003c70 ; radar_filter_dma_cfg + 24
        0x08003c6e:    4605        .F      MOV      r5,r0
        0x08003c70:    2007        .       MOVS     r0,#7
        0x08003c72:    0400        ..      LSLS     r0,r0,#16
        0x08003c74:    4906        .I      LDR      r1,[pc,#24] ; [0x8003c90] = 0x40013010
        0x08003c76:    680a        .h      LDR      r2,[r1,#0]
        0x08003c78:    4382        .C      BICS     r2,r2,r0
        0x08003c7a:    432a        *C      ORRS     r2,r2,r5
        0x08003c7c:    7820         x      LDRB     r0,[r4,#0]
        0x08003c7e:    07c0        ..      LSLS     r0,r0,#31
        0x08003c80:    0bc0        ..      LSRS     r0,r0,#15
        0x08003c82:    4310        .C      ORRS     r0,r0,r2
        0x08003c84:    7862        bx      LDRB     r2,[r4,#1]
        0x08003c86:    07d2        ..      LSLS     r2,r2,#31
        0x08003c88:    0b92        ..      LSRS     r2,r2,#14
        0x08003c8a:    4302        .C      ORRS     r2,r2,r0
        0x08003c8c:    600a        .`      STR      r2,[r1,#0]
        0x08003c8e:    bdb0        ..      POP      {r4,r5,r7,pc}
    $d.11
    __arm_cp.5_0
        0x08003c90:    40013010    .0.@    DCD    1073819664
    $t.0
    radar_fmcw_cfg
        0x08003c94:    b510        ..      PUSH     {r4,lr}
        0x08003c96:    b0ec        ..      SUB      sp,sp,#0x1b0
        0x08003c98:    206b        k       MOVS     r0,#0x6b
        0x08003c9a:    0082        ..      LSLS     r2,r0,#2
        0x08003c9c:    ac01        ..      ADD      r4,sp,#4
        0x08003c9e:    4909        .I      LDR      r1,[pc,#36] ; [0x8003cc4] = 0x800553c
        0x08003ca0:    4620         F      MOV      r0,r4
        0x08003ca2:    f7fcfaef    ....    BL       __aeabi_memcpy4 ; 0x8000284
        0x08003ca6:    2100        .!      MOVS     r1,#0
        0x08003ca8:    4620         F      MOV      r0,r4
        0x08003caa:    f7fff96d    ..m.    BL       hal_radar_init ; 0x8002f88
        0x08003cae:    2800        .(      CMP      r0,#0
        0x08003cb0:    d002        ..      BEQ      0x8003cb8 ; radar_fmcw_cfg + 36
        0x08003cb2:    a005        ..      ADR      r0,{pc}+0x16 ; 0x8003cc8
        0x08003cb4:    f7fcfc84    ....    BL       puts ; 0x80005c0
        0x08003cb8:    2000        .       MOVS     r0,#0
        0x08003cba:    2140        @!      MOVS     r1,#0x40
        0x08003cbc:    f000fbba    ....    BL       radar_irq_enable ; 0x8004434
        0x08003cc0:    b06c        l.      ADD      sp,sp,#0x1b0
        0x08003cc2:    bd10        ..      POP      {r4,pc}
    $d.1
    __arm_cp.0_0
        0x08003cc4:    0800553c    <U..    DCD    134239548
        0x08003cc8:    4f525245    ERRO    DCD    1330795077
        0x08003ccc:    72203a52    R: r    DCD    1914714706
        0x08003cd0:    72616461    adar    DCD    1918985313
        0x08003cd4:    696e6920     ini    DCD    1768843552
        0x08003cd8:    61662074    t fa    DCD    1634082932
        0x08003cdc:    0d216c69    il!.    DCD    220294249
        0x08003ce0:    00000000    ....    DCD    0
    $t.24
    radar_frame_config
        0x08003ce4:    b570        p.      PUSH     {r4-r6,lr}
        0x08003ce6:    4604        .F      MOV      r4,r0
        0x08003ce8:    6845        Eh      LDR      r5,[r0,#4]
        0x08003cea:    f000f849    ..I.    BL       radar_frame_interval_random_ctrl_flag_get ; 0x8003d80
        0x08003cee:    2801        .(      CMP      r0,#1
        0x08003cf0:    d101        ..      BNE      0x8003cf6 ; radar_frame_config + 18
        0x08003cf2:    2600        .&      MOVS     r6,#0
        0x08003cf4:    e002        ..      B        0x8003cfc ; radar_frame_config + 24
        0x08003cf6:    6820         h      LDR      r0,[r4,#0]
        0x08003cf8:    1e40        @.      SUBS     r0,r0,#1
        0x08003cfa:    b286        ..      UXTH     r6,r0
        0x08003cfc:    481f        .H      LDR      r0,[pc,#124] ; [0x8003d7c] = 0x20010894
        0x08003cfe:    6801        .h      LDR      r1,[r0,#0]
        0x08003d00:    2900        .)      CMP      r1,#0
        0x08003d02:    d101        ..      BNE      0x8003d08 ; radar_frame_config + 36
        0x08003d04:    6861        ah      LDR      r1,[r4,#4]
        0x08003d06:    6001        .`      STR      r1,[r0,#0]
        0x08003d08:    220d        ."      MOVS     r2,#0xd
        0x08003d0a:    2100        .!      MOVS     r1,#0
        0x08003d0c:    4628        (F      MOV      r0,r5
        0x08003d0e:    460b        .F      MOV      r3,r1
        0x08003d10:    f7fcfb12    ....    BL       __aeabi_lmul ; 0x8000338
        0x08003d14:    0609        ..      LSLS     r1,r1,#24
        0x08003d16:    0a00        ..      LSRS     r0,r0,#8
        0x08003d18:    1840        @.      ADDS     r0,r0,r1
        0x08003d1a:    1d40        @.      ADDS     r0,r0,#5
        0x08003d1c:    210a        .!      MOVS     r1,#0xa
        0x08003d1e:    f7fcfd39    ..9.    BL       __aeabi_uidiv ; 0x8000794
        0x08003d22:    0400        ..      LSLS     r0,r0,#16
        0x08003d24:    1831        1.      ADDS     r1,r6,r0
        0x08003d26:    4821        !H      LDR      r0,[pc,#132] ; [0x8003dac] = 0x40012000
        0x08003d28:    6001        .`      STR      r1,[r0,#0]
        0x08003d2a:    7b21        !{      LDRB     r1,[r4,#0xc]
        0x08003d2c:    2207        ."      MOVS     r2,#7
        0x08003d2e:    400a        .@      ANDS     r2,r2,r1
        0x08003d30:    7b61        a{      LDRB     r1,[r4,#0xd]
        0x08003d32:    0749        I.      LSLS     r1,r1,#29
        0x08003d34:    0e89        ..      LSRS     r1,r1,#26
        0x08003d36:    1889        ..      ADDS     r1,r1,r2
        0x08003d38:    7ba2        .{      LDRB     r2,[r4,#0xe]
        0x08003d3a:    0752        R.      LSLS     r2,r2,#29
        0x08003d3c:    0dd2        ..      LSRS     r2,r2,#23
        0x08003d3e:    1851        Q.      ADDS     r1,r2,r1
        0x08003d40:    7be2        .{      LDRB     r2,[r4,#0xf]
        0x08003d42:    0752        R.      LSLS     r2,r2,#29
        0x08003d44:    0d12        ..      LSRS     r2,r2,#20
        0x08003d46:    1889        ..      ADDS     r1,r1,r2
        0x08003d48:    7c22        "|      LDRB     r2,[r4,#0x10]
        0x08003d4a:    0752        R.      LSLS     r2,r2,#29
        0x08003d4c:    0c52        R.      LSRS     r2,r2,#17
        0x08003d4e:    1889        ..      ADDS     r1,r1,r2
        0x08003d50:    7c62        b|      LDRB     r2,[r4,#0x11]
        0x08003d52:    0752        R.      LSLS     r2,r2,#29
        0x08003d54:    0b92        ..      LSRS     r2,r2,#14
        0x08003d56:    1889        ..      ADDS     r1,r1,r2
        0x08003d58:    7ca2        .|      LDRB     r2,[r4,#0x12]
        0x08003d5a:    0752        R.      LSLS     r2,r2,#29
        0x08003d5c:    0ad2        ..      LSRS     r2,r2,#11
        0x08003d5e:    1889        ..      ADDS     r1,r1,r2
        0x08003d60:    7ce2        .|      LDRB     r2,[r4,#0x13]
        0x08003d62:    0752        R.      LSLS     r2,r2,#29
        0x08003d64:    0a12        ..      LSRS     r2,r2,#8
        0x08003d66:    430a        .C      ORRS     r2,r2,r1
        0x08003d68:    7d21        !}      LDRB     r1,[r4,#0x14]
        0x08003d6a:    1e49        I.      SUBS     r1,r1,#1
        0x08003d6c:    0689        ..      LSLS     r1,r1,#26
        0x08003d6e:    0889        ..      LSRS     r1,r1,#2
        0x08003d70:    4311        .C      ORRS     r1,r1,r2
        0x08003d72:    6081        .`      STR      r1,[r0,#8]
        0x08003d74:    68a1        .h      LDR      r1,[r4,#8]
        0x08003d76:    60c1        .`      STR      r1,[r0,#0xc]
        0x08003d78:    bd70        p.      POP      {r4-r6,pc}
        0x08003d7a:    46c0        .F      MOV      r8,r8
    $d.25
    __arm_cp.12_0
        0x08003d7c:    20010894    ...     DCD    536938644
    $t.56
    radar_frame_interval_random_ctrl_flag_get
        0x08003d80:    4801        .H      LDR      r0,[pc,#4] ; [0x8003d88] = 0x200107fc
        0x08003d82:    7800        .x      LDRB     r0,[r0,#0]
        0x08003d84:    4770        pG      BX       lr
        0x08003d86:    46c0        .F      MOV      r8,r8
    $d.57
    __arm_cp.28_0
        0x08003d88:    200107fc    ...     DCD    536938492
    $t.54
    radar_frame_repeat_times_get
        0x08003d8c:    4807        .H      LDR      r0,[pc,#28] ; [0x8003dac] = 0x40012000
        0x08003d8e:    6800        .h      LDR      r0,[r0,#0]
        0x08003d90:    b280        ..      UXTH     r0,r0
        0x08003d92:    1c40        @.      ADDS     r0,r0,#1
        0x08003d94:    4770        pG      BX       lr
        0x08003d96:    46c0        .F      MOV      r8,r8
    radar_frame_repeat_times_set
        0x08003d98:    4904        .I      LDR      r1,[pc,#16] ; [0x8003dac] = 0x40012000
        0x08003d9a:    680a        .h      LDR      r2,[r1,#0]
        0x08003d9c:    4b04        .K      LDR      r3,[pc,#16] ; [0x8003db0] = 0xffff0000
        0x08003d9e:    4013        .@      ANDS     r3,r3,r2
        0x08003da0:    1e40        @.      SUBS     r0,r0,#1
        0x08003da2:    b280        ..      UXTH     r0,r0
        0x08003da4:    1818        ..      ADDS     r0,r3,r0
        0x08003da6:    6008        .`      STR      r0,[r1,#0]
        0x08003da8:    4770        pG      BX       lr
        0x08003daa:    46c0        .F      MOV      r8,r8
    $d.53
    __arm_cp.26_0
        0x08003dac:    40012000    . .@    DCD    1073815552
    __arm_cp.26_1
        0x08003db0:    ffff0000    ....    DCD    4294901760
    $t.38
    radar_frame_start
        0x08003db4:    4805        .H      LDR      r0,[pc,#20] ; [0x8003dcc] = 0x40012004
        0x08003db6:    6801        .h      LDR      r1,[r0,#0]
        0x08003db8:    2205        ."      MOVS     r2,#5
        0x08003dba:    430a        .C      ORRS     r2,r2,r1
        0x08003dbc:    6002        .`      STR      r2,[r0,#0]
        0x08003dbe:    4770        pG      BX       lr
    radar_frame_stop
        0x08003dc0:    4802        .H      LDR      r0,[pc,#8] ; [0x8003dcc] = 0x40012004
        0x08003dc2:    6801        .h      LDR      r1,[r0,#0]
        0x08003dc4:    2205        ."      MOVS     r2,#5
        0x08003dc6:    4391        .C      BICS     r1,r1,r2
        0x08003dc8:    6001        .`      STR      r1,[r0,#0]
        0x08003dca:    4770        pG      BX       lr
    $d.41
    __arm_cp.20_0
        0x08003dcc:    40012004    . .@    DCD    1073815556
    $t.66
    radar_init
        0x08003dd0:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08003dd2:    b08b        ..      SUB      sp,sp,#0x2c
        0x08003dd4:    900a        ..      STR      r0,[sp,#0x28]
        0x08003dd6:    f7fffdaf    ....    BL       pmu_version_id_get ; 0x8003938
        0x08003dda:    4605        .F      MOV      r5,r0
        0x08003ddc:    2601        .&      MOVS     r6,#1
        0x08003dde:    4630        0F      MOV      r0,r6
        0x08003de0:    f000feee    ....    BL       sys_clk_sdm_inv_set ; 0x8004bc0
        0x08003de4:    f7fffd62    ..b.    BL       pmu_rf_pwr_on ; 0x80038ac
        0x08003de8:    48b5        .H      LDR      r0,[pc,#724] ; [0x80040c0] = 0x27ac40
        0x08003dea:    f7fffcb7    ....    BL       pmu_clk_dcdc_set ; 0x800375c
        0x08003dee:    0928        (.      LSRS     r0,r5,#4
        0x08003df0:    0129        ).      LSLS     r1,r5,#4
        0x08003df2:    1808        ..      ADDS     r0,r1,r0
        0x08003df4:    b2c7        ..      UXTB     r7,r0
        0x08003df6:    f001fb43    ..C.    BL       $Ven$TT$L$$critical_section_start ; 0x8005480
        0x08003dfa:    48b2        .H      LDR      r0,[pc,#712] ; [0x80040c4] = 0x40103450
        0x08003dfc:    2f03        ./      CMP      r7,#3
        0x08003dfe:    d805        ..      BHI      0x8003e0c ; radar_init + 60
        0x08003e00:    7800        .x      LDRB     r0,[r0,#0]
        0x08003e02:    9009        ..      STR      r0,[sp,#0x24]
        0x08003e04:    2007        .       MOVS     r0,#7
        0x08003e06:    f7fffd6b    ..k.    BL       pmu_set_dig_vcore ; 0x80038e0
        0x08003e0a:    e001        ..      B        0x8003e10 ; radar_init + 64
        0x08003e0c:    2000        .       MOVS     r0,#0
        0x08003e0e:    9009        ..      STR      r0,[sp,#0x24]
        0x08003e10:    4630        0F      MOV      r0,r6
        0x08003e12:    f7fefacf    ....    BL       delay_us ; 0x80023b4
        0x08003e16:    4cac        .L      LDR      r4,[pc,#688] ; [0x80040c8] = 0x40103020
        0x08003e18:    7820         x      LDRB     r0,[r4,#0]
        0x08003e1a:    4330        0C      ORRS     r0,r0,r6
        0x08003e1c:    7020         p      STRB     r0,[r4,#0]
        0x08003e1e:    78a0        .x      LDRB     r0,[r4,#2]
        0x08003e20:    4330        0C      ORRS     r0,r0,r6
        0x08003e22:    70a0        .p      STRB     r0,[r4,#2]
        0x08003e24:    7920         y      LDRB     r0,[r4,#4]
        0x08003e26:    9604        ..      STR      r6,[sp,#0x10]
        0x08003e28:    4330        0C      ORRS     r0,r0,r6
        0x08003e2a:    7120         q      STRB     r0,[r4,#4]
        0x08003e2c:    2002        .       MOVS     r0,#2
        0x08003e2e:    4605        .F      MOV      r5,r0
        0x08003e30:    f7fefac0    ....    BL       delay_us ; 0x80023b4
        0x08003e34:    2f03        ./      CMP      r7,#3
        0x08003e36:    d802        ..      BHI      0x8003e3e ; radar_init + 110
        0x08003e38:    48a2        .H      LDR      r0,[pc,#648] ; [0x80040c4] = 0x40103450
        0x08003e3a:    9909        ..      LDR      r1,[sp,#0x24]
        0x08003e3c:    7001        .p      STRB     r1,[r0,#0]
        0x08003e3e:    f001fb25    ..%.    BL       $Ven$TT$L$$critical_section_end ; 0x800548c
        0x08003e42:    7ba0        .{      LDRB     r0,[r4,#0xe]
        0x08003e44:    2140        @!      MOVS     r1,#0x40
        0x08003e46:    9107        ..      STR      r1,[sp,#0x1c]
        0x08003e48:    4308        .C      ORRS     r0,r0,r1
        0x08003e4a:    73a0        .s      STRB     r0,[r4,#0xe]
        0x08003e4c:    7be0        .{      LDRB     r0,[r4,#0xf]
        0x08003e4e:    2108        .!      MOVS     r1,#8
        0x08003e50:    4308        .C      ORRS     r0,r0,r1
        0x08003e52:    73e0        .s      STRB     r0,[r4,#0xf]
        0x08003e54:    7c20         |      LDRB     r0,[r4,#0x10]
        0x08003e56:    2221        !"      MOVS     r2,#0x21
        0x08003e58:    9209        ..      STR      r2,[sp,#0x24]
        0x08003e5a:    4310        .C      ORRS     r0,r0,r2
        0x08003e5c:    7420         t      STRB     r0,[r4,#0x10]
        0x08003e5e:    7c60        `|      LDRB     r0,[r4,#0x11]
        0x08003e60:    4308        .C      ORRS     r0,r0,r1
        0x08003e62:    7460        `t      STRB     r0,[r4,#0x11]
        0x08003e64:    4f99        .O      LDR      r7,[pc,#612] ; [0x80040cc] = 0x40103000
        0x08003e66:    7ff8        ..      LDRB     r0,[r7,#0x1f]
        0x08003e68:    26e0        .&      MOVS     r6,#0xe0
        0x08003e6a:    4330        0C      ORRS     r0,r0,r6
        0x08003e6c:    77f8        .w      STRB     r0,[r7,#0x1f]
        0x08003e6e:    7920         y      LDRB     r0,[r4,#4]
        0x08003e70:    9503        ..      STR      r5,[sp,#0xc]
        0x08003e72:    4328        (C      ORRS     r0,r0,r5
        0x08003e74:    7120         q      STRB     r0,[r4,#4]
        0x08003e76:    7ba0        .{      LDRB     r0,[r4,#0xe]
        0x08003e78:    2180        .!      MOVS     r1,#0x80
        0x08003e7a:    9102        ..      STR      r1,[sp,#8]
        0x08003e7c:    4308        .C      ORRS     r0,r0,r1
        0x08003e7e:    73a0        .s      STRB     r0,[r4,#0xe]
        0x08003e80:    7be0        .{      LDRB     r0,[r4,#0xf]
        0x08003e82:    2510        .%      MOVS     r5,#0x10
        0x08003e84:    4328        (C      ORRS     r0,r0,r5
        0x08003e86:    73e0        .s      STRB     r0,[r4,#0xf]
        0x08003e88:    7c20         |      LDRB     r0,[r4,#0x10]
        0x08003e8a:    2142        B!      MOVS     r1,#0x42
        0x08003e8c:    4301        .C      ORRS     r1,r1,r0
        0x08003e8e:    7421        !t      STRB     r1,[r4,#0x10]
        0x08003e90:    2005        .       MOVS     r0,#5
        0x08003e92:    9006        ..      STR      r0,[sp,#0x18]
        0x08003e94:    f7fefa8e    ....    BL       delay_us ; 0x80023b4
        0x08003e98:    7ba0        .{      LDRB     r0,[r4,#0xe]
        0x08003e9a:    217f        .!      MOVS     r1,#0x7f
        0x08003e9c:    9105        ..      STR      r1,[sp,#0x14]
        0x08003e9e:    4008        .@      ANDS     r0,r0,r1
        0x08003ea0:    73a0        .s      STRB     r0,[r4,#0xe]
        0x08003ea2:    7be0        .{      LDRB     r0,[r4,#0xf]
        0x08003ea4:    21ef        .!      MOVS     r1,#0xef
        0x08003ea6:    9108        ..      STR      r1,[sp,#0x20]
        0x08003ea8:    4008        .@      ANDS     r0,r0,r1
        0x08003eaa:    73e0        .s      STRB     r0,[r4,#0xf]
        0x08003eac:    7c20         |      LDRB     r0,[r4,#0x10]
        0x08003eae:    21bd        .!      MOVS     r1,#0xbd
        0x08003eb0:    4001        .@      ANDS     r1,r1,r0
        0x08003eb2:    7421        !t      STRB     r1,[r4,#0x10]
        0x08003eb4:    7ae0        .z      LDRB     r0,[r4,#0xb]
        0x08003eb6:    2144        D!      MOVS     r1,#0x44
        0x08003eb8:    4301        .C      ORRS     r1,r1,r0
        0x08003eba:    72e1        .r      STRB     r1,[r4,#0xb]
        0x08003ebc:    7c60        `|      LDRB     r0,[r4,#0x11]
        0x08003ebe:    4328        (C      ORRS     r0,r0,r5
        0x08003ec0:    7460        `t      STRB     r0,[r4,#0x11]
        0x08003ec2:    7f20         .      LDRB     r0,[r4,#0x1c]
        0x08003ec4:    9909        ..      LDR      r1,[sp,#0x24]
        0x08003ec6:    4308        .C      ORRS     r0,r0,r1
        0x08003ec8:    7720         w      STRB     r0,[r4,#0x1c]
        0x08003eca:    7fa0        ..      LDRB     r0,[r4,#0x1e]
        0x08003ecc:    9a04        ..      LDR      r2,[sp,#0x10]
        0x08003ece:    4310        .C      ORRS     r0,r0,r2
        0x08003ed0:    77a0        .w      STRB     r0,[r4,#0x1e]
        0x08003ed2:    4d7f        .M      LDR      r5,[pc,#508] ; [0x80040d0] = 0x40103040
        0x08003ed4:    7868        hx      LDRB     r0,[r5,#1]
        0x08003ed6:    9902        ..      LDR      r1,[sp,#8]
        0x08003ed8:    4308        .C      ORRS     r0,r0,r1
        0x08003eda:    7068        hp      STRB     r0,[r5,#1]
        0x08003edc:    78a8        .x      LDRB     r0,[r5,#2]
        0x08003ede:    21fe        .!      MOVS     r1,#0xfe
        0x08003ee0:    9109        ..      STR      r1,[sp,#0x24]
        0x08003ee2:    4008        .@      ANDS     r0,r0,r1
        0x08003ee4:    70a8        .p      STRB     r0,[r5,#2]
        0x08003ee6:    7f38        8.      LDRB     r0,[r7,#0x1c]
        0x08003ee8:    4310        .C      ORRS     r0,r0,r2
        0x08003eea:    7738        8w      STRB     r0,[r7,#0x1c]
        0x08003eec:    7f78        x.      LDRB     r0,[r7,#0x1d]
        0x08003eee:    2120         !      MOVS     r1,#0x20
        0x08003ef0:    9102        ..      STR      r1,[sp,#8]
        0x08003ef2:    4308        .C      ORRS     r0,r0,r1
        0x08003ef4:    7778        xw      STRB     r0,[r7,#0x1d]
        0x08003ef6:    7fb8        ..      LDRB     r0,[r7,#0x1e]
        0x08003ef8:    9907        ..      LDR      r1,[sp,#0x1c]
        0x08003efa:    4308        .C      ORRS     r0,r0,r1
        0x08003efc:    77b8        .w      STRB     r0,[r7,#0x1e]
        0x08003efe:    7f38        8.      LDRB     r0,[r7,#0x1c]
        0x08003f00:    218f        .!      MOVS     r1,#0x8f
        0x08003f02:    4001        .@      ANDS     r1,r1,r0
        0x08003f04:    7739        9w      STRB     r1,[r7,#0x1c]
        0x08003f06:    7fa0        ..      LDRB     r0,[r4,#0x1e]
        0x08003f08:    9903        ..      LDR      r1,[sp,#0xc]
        0x08003f0a:    4308        .C      ORRS     r0,r0,r1
        0x08003f0c:    77a0        .w      STRB     r0,[r4,#0x1e]
        0x08003f0e:    79a8        .y      LDRB     r0,[r5,#6]
        0x08003f10:    4308        .C      ORRS     r0,r0,r1
        0x08003f12:    71a8        .q      STRB     r0,[r5,#6]
        0x08003f14:    9806        ..      LDR      r0,[sp,#0x18]
        0x08003f16:    f7fefa4d    ..M.    BL       delay_us ; 0x80023b4
        0x08003f1a:    7fa0        ..      LDRB     r0,[r4,#0x1e]
        0x08003f1c:    21fd        .!      MOVS     r1,#0xfd
        0x08003f1e:    4008        .@      ANDS     r0,r0,r1
        0x08003f20:    77a0        .w      STRB     r0,[r4,#0x1e]
        0x08003f22:    79a8        .y      LDRB     r0,[r5,#6]
        0x08003f24:    9103        ..      STR      r1,[sp,#0xc]
        0x08003f26:    4008        .@      ANDS     r0,r0,r1
        0x08003f28:    71a8        .q      STRB     r0,[r5,#6]
        0x08003f2a:    7b60        `{      LDRB     r0,[r4,#0xd]
        0x08003f2c:    2103        .!      MOVS     r1,#3
        0x08003f2e:    9101        ..      STR      r1,[sp,#4]
        0x08003f30:    4008        .@      ANDS     r0,r0,r1
        0x08003f32:    300c        .0      ADDS     r0,r0,#0xc
        0x08003f34:    7360        `s      STRB     r0,[r4,#0xd]
        0x08003f36:    7ba0        .{      LDRB     r0,[r4,#0xe]
        0x08003f38:    21c0        .!      MOVS     r1,#0xc0
        0x08003f3a:    4001        .@      ANDS     r1,r1,r0
        0x08003f3c:    1d88        ..      ADDS     r0,r1,#6
        0x08003f3e:    73a0        .s      STRB     r0,[r4,#0xe]
        0x08003f40:    7ca0        .|      LDRB     r0,[r4,#0x12]
        0x08003f42:    4030        0@      ANDS     r0,r0,r6
        0x08003f44:    301e        .0      ADDS     r0,r0,#0x1e
        0x08003f46:    74a0        .t      STRB     r0,[r4,#0x12]
        0x08003f48:    7ce0        .|      LDRB     r0,[r4,#0x13]
        0x08003f4a:    4030        0@      ANDS     r0,r0,r6
        0x08003f4c:    300e        .0      ADDS     r0,r0,#0xe
        0x08003f4e:    74e0        .t      STRB     r0,[r4,#0x13]
        0x08003f50:    7d20         }      LDRB     r0,[r4,#0x14]
        0x08003f52:    4030        0@      ANDS     r0,r0,r6
        0x08003f54:    300f        .0      ADDS     r0,r0,#0xf
        0x08003f56:    7520         u      STRB     r0,[r4,#0x14]
        0x08003f58:    7d60        `}      LDRB     r0,[r4,#0x15]
        0x08003f5a:    4030        0@      ANDS     r0,r0,r6
        0x08003f5c:    300e        .0      ADDS     r0,r0,#0xe
        0x08003f5e:    7560        `u      STRB     r0,[r4,#0x15]
        0x08003f60:    7da0        .}      LDRB     r0,[r4,#0x16]
        0x08003f62:    4030        0@      ANDS     r0,r0,r6
        0x08003f64:    300b        .0      ADDS     r0,r0,#0xb
        0x08003f66:    75a0        .u      STRB     r0,[r4,#0x16]
        0x08003f68:    7de0        .}      LDRB     r0,[r4,#0x17]
        0x08003f6a:    9604        ..      STR      r6,[sp,#0x10]
        0x08003f6c:    4030        0@      ANDS     r0,r0,r6
        0x08003f6e:    300e        .0      ADDS     r0,r0,#0xe
        0x08003f70:    75e0        .u      STRB     r0,[r4,#0x17]
        0x08003f72:    7e20         ~      LDRB     r0,[r4,#0x18]
        0x08003f74:    2066        f       MOVS     r0,#0x66
        0x08003f76:    7620         v      STRB     r0,[r4,#0x18]
        0x08003f78:    7e61        a~      LDRB     r1,[r4,#0x19]
        0x08003f7a:    7660        `v      STRB     r0,[r4,#0x19]
        0x08003f7c:    7ea0        .~      LDRB     r0,[r4,#0x1a]
        0x08003f7e:    2016        .       MOVS     r0,#0x16
        0x08003f80:    76a0        .v      STRB     r0,[r4,#0x1a]
        0x08003f82:    7ee1        .~      LDRB     r1,[r4,#0x1b]
        0x08003f84:    76e0        .v      STRB     r0,[r4,#0x1b]
        0x08003f86:    7828        (x      LDRB     r0,[r5,#0]
        0x08003f88:    21fc        .!      MOVS     r1,#0xfc
        0x08003f8a:    4001        .@      ANDS     r1,r1,r0
        0x08003f8c:    1c48        H.      ADDS     r0,r1,#1
        0x08003f8e:    7028        (p      STRB     r0,[r5,#0]
        0x08003f90:    9d06        ..      LDR      r5,[sp,#0x18]
        0x08003f92:    4628        (F      MOV      r0,r5
        0x08003f94:    f7fefa0e    ....    BL       delay_us ; 0x80023b4
        0x08003f98:    9e0a        ..      LDR      r6,[sp,#0x28]
        0x08003f9a:    7830        0x      LDRB     r0,[r6,#0]
        0x08003f9c:    f7fefd12    ....    BL       fmcw_afc_freq_set ; 0x80029c4
        0x08003fa0:    494c        LI      LDR      r1,[pc,#304] ; [0x80040d4] = 0x200108fc
        0x08003fa2:    7008        .p      STRB     r0,[r1,#0]
        0x08003fa4:    7f20         .      LDRB     r0,[r4,#0x1c]
        0x08003fa6:    9907        ..      LDR      r1,[sp,#0x1c]
        0x08003fa8:    4308        .C      ORRS     r0,r0,r1
        0x08003faa:    7720         w      STRB     r0,[r4,#0x1c]
        0x08003fac:    2032        2       MOVS     r0,#0x32
        0x08003fae:    f7fefa01    ....    BL       delay_us ; 0x80023b4
        0x08003fb2:    78b0        .x      LDRB     r0,[r6,#2]
        0x08003fb4:    f000fcf4    ....    BL       rf_ldo_sdm_en_set ; 0x80049a0
        0x08003fb8:    4628        (F      MOV      r0,r5
        0x08003fba:    f7fef9fb    ....    BL       delay_us ; 0x80023b4
        0x08003fbe:    1cb5        ..      ADDS     r5,r6,#2
        0x08003fc0:    78b0        .x      LDRB     r0,[r6,#2]
        0x08003fc2:    2801        .(      CMP      r0,#1
        0x08003fc4:    d103        ..      BNE      0x8003fce ; radar_init + 510
        0x08003fc6:    7cf8        .|      LDRB     r0,[r7,#0x13]
        0x08003fc8:    9905        ..      LDR      r1,[sp,#0x14]
        0x08003fca:    4008        .@      ANDS     r0,r0,r1
        0x08003fcc:    74f8        .t      STRB     r0,[r7,#0x13]
        0x08003fce:    7d38        8}      LDRB     r0,[r7,#0x14]
        0x08003fd0:    9908        ..      LDR      r1,[sp,#0x20]
        0x08003fd2:    4008        .@      ANDS     r0,r0,r1
        0x08003fd4:    7538        8u      STRB     r0,[r7,#0x14]
        0x08003fd6:    7db8        .}      LDRB     r0,[r7,#0x16]
        0x08003fd8:    9909        ..      LDR      r1,[sp,#0x24]
        0x08003fda:    4008        .@      ANDS     r0,r0,r1
        0x08003fdc:    75b8        .u      STRB     r0,[r7,#0x16]
        0x08003fde:    4628        (F      MOV      r0,r5
        0x08003fe0:    f000fb88    ....    BL       radar_rx_pf_cfg ; 0x80046f4
        0x08003fe4:    7939        9y      LDRB     r1,[r7,#4]
        0x08003fe6:    2017        .       MOVS     r0,#0x17
        0x08003fe8:    4301        .C      ORRS     r1,r1,r0
        0x08003fea:    7139        9q      STRB     r1,[r7,#4]
        0x08003fec:    7b39        9{      LDRB     r1,[r7,#0xc]
        0x08003fee:    9a01        ..      LDR      r2,[sp,#4]
        0x08003ff0:    4311        .C      ORRS     r1,r1,r2
        0x08003ff2:    7339        9s      STRB     r1,[r7,#0xc]
        0x08003ff4:    7829        )x      LDRB     r1,[r5,#0]
        0x08003ff6:    2901        .)      CMP      r1,#1
        0x08003ff8:    d105        ..      BNE      0x8004006 ; radar_init + 566
        0x08003ffa:    7839        9x      LDRB     r1,[r7,#0]
        0x08003ffc:    4301        .C      ORRS     r1,r1,r0
        0x08003ffe:    7039        9p      STRB     r1,[r7,#0]
        0x08004000:    7a38        8z      LDRB     r0,[r7,#8]
        0x08004002:    4310        .C      ORRS     r0,r0,r2
        0x08004004:    7238        8r      STRB     r0,[r7,#8]
        0x08004006:    7d78        x}      LDRB     r0,[r7,#0x15]
        0x08004008:    9902        ..      LDR      r1,[sp,#8]
        0x0800400a:    4308        .C      ORRS     r0,r0,r1
        0x0800400c:    7578        xu      STRB     r0,[r7,#0x15]
        0x0800400e:    7db8        .}      LDRB     r0,[r7,#0x16]
        0x08004010:    21f1        .!      MOVS     r1,#0xf1
        0x08004012:    4001        .@      ANDS     r1,r1,r0
        0x08004014:    310a        .1      ADDS     r1,r1,#0xa
        0x08004016:    75b9        .u      STRB     r1,[r7,#0x16]
        0x08004018:    980a        ..      LDR      r0,[sp,#0x28]
        0x0800401a:    7840        @x      LDRB     r0,[r0,#1]
        0x0800401c:    0041        A.      LSLS     r1,r0,#1
        0x0800401e:    4a2e        .J      LDR      r2,[pc,#184] ; [0x80040d8] = 0x80056f0
        0x08004020:    5c53        S\      LDRB     r3,[r2,r1]
        0x08004022:    251f        .%      MOVS     r5,#0x1f
        0x08004024:    402b        +@      ANDS     r3,r3,r5
        0x08004026:    7dfe        .}      LDRB     r6,[r7,#0x17]
        0x08004028:    9a04        ..      LDR      r2,[sp,#0x10]
        0x0800402a:    4016        .@      ANDS     r6,r6,r2
        0x0800402c:    199b        ..      ADDS     r3,r3,r6
        0x0800402e:    75fb        .u      STRB     r3,[r7,#0x17]
        0x08004030:    4b2a        *K      LDR      r3,[pc,#168] ; [0x80040dc] = 0x20010650
        0x08004032:    6018        .`      STR      r0,[r3,#0]
        0x08004034:    48fc        .H      LDR      r0,[pc,#1008] ; [0x8004428] = 0x80056f0
        0x08004036:    1840        @.      ADDS     r0,r0,r1
        0x08004038:    7840        @x      LDRB     r0,[r0,#1]
        0x0800403a:    4028        (@      ANDS     r0,r0,r5
        0x0800403c:    7e39        9~      LDRB     r1,[r7,#0x18]
        0x0800403e:    4011        .@      ANDS     r1,r1,r2
        0x08004040:    1840        @.      ADDS     r0,r0,r1
        0x08004042:    7638        8v      STRB     r0,[r7,#0x18]
        0x08004044:    2505        .%      MOVS     r5,#5
        0x08004046:    4628        (F      MOV      r0,r5
        0x08004048:    f7fef9b4    ....    BL       delay_us ; 0x80023b4
        0x0800404c:    7c78        x|      LDRB     r0,[r7,#0x11]
        0x0800404e:    9908        ..      LDR      r1,[sp,#0x20]
        0x08004050:    4008        .@      ANDS     r0,r0,r1
        0x08004052:    7478        xt      STRB     r0,[r7,#0x11]
        0x08004054:    7838        8x      LDRB     r0,[r7,#0]
        0x08004056:    4008        .@      ANDS     r0,r0,r1
        0x08004058:    7038        8p      STRB     r0,[r7,#0]
        0x0800405a:    7a38        8z      LDRB     r0,[r7,#8]
        0x0800405c:    9a03        ..      LDR      r2,[sp,#0xc]
        0x0800405e:    4010        .@      ANDS     r0,r0,r2
        0x08004060:    7238        8r      STRB     r0,[r7,#8]
        0x08004062:    7cf8        .|      LDRB     r0,[r7,#0x13]
        0x08004064:    4008        .@      ANDS     r0,r0,r1
        0x08004066:    74f8        .t      STRB     r0,[r7,#0x13]
        0x08004068:    7938        8y      LDRB     r0,[r7,#4]
        0x0800406a:    4008        .@      ANDS     r0,r0,r1
        0x0800406c:    7138        8q      STRB     r0,[r7,#4]
        0x0800406e:    7b38        8{      LDRB     r0,[r7,#0xc]
        0x08004070:    4010        .@      ANDS     r0,r0,r2
        0x08004072:    7338        8s      STRB     r0,[r7,#0xc]
        0x08004074:    7d78        x}      LDRB     r0,[r7,#0x15]
        0x08004076:    21df        .!      MOVS     r1,#0xdf
        0x08004078:    4001        .@      ANDS     r1,r1,r0
        0x0800407a:    7579        yu      STRB     r1,[r7,#0x15]
        0x0800407c:    4628        (F      MOV      r0,r5
        0x0800407e:    f7fef999    ....    BL       delay_us ; 0x80023b4
        0x08004082:    7b38        8{      LDRB     r0,[r7,#0xc]
        0x08004084:    21fb        .!      MOVS     r1,#0xfb
        0x08004086:    4008        .@      ANDS     r0,r0,r1
        0x08004088:    7338        8s      STRB     r0,[r7,#0xc]
        0x0800408a:    980a        ..      LDR      r0,[sp,#0x28]
        0x0800408c:    7880        .x      LDRB     r0,[r0,#2]
        0x0800408e:    2801        .(      CMP      r0,#1
        0x08004090:    d102        ..      BNE      0x8004098 ; radar_init + 712
        0x08004092:    7a3a        :z      LDRB     r2,[r7,#8]
        0x08004094:    400a        .@      ANDS     r2,r2,r1
        0x08004096:    723a        :r      STRB     r2,[r7,#8]
        0x08004098:    7d79        y}      LDRB     r1,[r7,#0x15]
        0x0800409a:    22bf        ."      MOVS     r2,#0xbf
        0x0800409c:    400a        .@      ANDS     r2,r2,r1
        0x0800409e:    757a        zu      STRB     r2,[r7,#0x15]
        0x080040a0:    4ade        .J      LDR      r2,[pc,#888] ; [0x800441c] = 0x40103040
        0x080040a2:    7951        Qy      LDRB     r1,[r2,#5]
        0x080040a4:    9b09        ..      LDR      r3,[sp,#0x24]
        0x080040a6:    4019        .@      ANDS     r1,r1,r3
        0x080040a8:    7151        Qq      STRB     r1,[r2,#5]
        0x080040aa:    7b21        !{      LDRB     r1,[r4,#0xc]
        0x080040ac:    4019        .@      ANDS     r1,r1,r3
        0x080040ae:    7321        !s      STRB     r1,[r4,#0xc]
        0x080040b0:    7e79        y~      LDRB     r1,[r7,#0x19]
        0x080040b2:    9a05        ..      LDR      r2,[sp,#0x14]
        0x080040b4:    4011        .@      ANDS     r1,r1,r2
        0x080040b6:    7679        yv      STRB     r1,[r7,#0x19]
        0x080040b8:    49dd        .I      LDR      r1,[pc,#884] ; [0x8004430] = 0x2001089c
        0x080040ba:    7008        .p      STRB     r0,[r1,#0]
        0x080040bc:    b00b        ..      ADD      sp,sp,#0x2c
        0x080040be:    bdf0        ..      POP      {r4-r7,pc}
    $d.67
    __arm_cp.33_0
        0x080040c0:    0027ac40    @.'.    DCD    2600000
    __arm_cp.33_1
        0x080040c4:    40103450    P4.@    DCD    1074803792
    __arm_cp.33_2
        0x080040c8:    40103020     0.@    DCD    1074802720
    __arm_cp.33_3
        0x080040cc:    40103000    .0.@    DCD    1074802688
    __arm_cp.33_4
        0x080040d0:    40103040    @0.@    DCD    1074802752
    __arm_cp.33_5
        0x080040d4:    200108fc    ...     DCD    536938748
    __arm_cp.33_6
        0x080040d8:    080056f0    .V..    DCD    134239984
    __arm_cp.33_7
        0x080040dc:    20010650    P..     DCD    536938064
    $t.74
    radar_init_afc
        0x080040e0:    b5f0        ..      PUSH     {r4-r7,lr}
        0x080040e2:    b089        ..      SUB      sp,sp,#0x24
        0x080040e4:    4604        .F      MOV      r4,r0
        0x080040e6:    f7fffc27    ..'.    BL       pmu_version_id_get ; 0x8003938
        0x080040ea:    4606        .F      MOV      r6,r0
        0x080040ec:    2001        .       MOVS     r0,#1
        0x080040ee:    9008        ..      STR      r0,[sp,#0x20]
        0x080040f0:    f000fd66    ..f.    BL       sys_clk_sdm_inv_set ; 0x8004bc0
        0x080040f4:    f7fffbda    ....    BL       pmu_rf_pwr_on ; 0x80038ac
        0x080040f8:    48c5        .H      LDR      r0,[pc,#788] ; [0x8004410] = 0x27ac40
        0x080040fa:    f7fffb2f    ../.    BL       pmu_clk_dcdc_set ; 0x800375c
        0x080040fe:    0930        0.      LSRS     r0,r6,#4
        0x08004100:    0131        1.      LSLS     r1,r6,#4
        0x08004102:    1808        ..      ADDS     r0,r1,r0
        0x08004104:    b2c5        ..      UXTB     r5,r0
        0x08004106:    f001f9bb    ....    BL       $Ven$TT$L$$critical_section_start ; 0x8005480
        0x0800410a:    48c2        .H      LDR      r0,[pc,#776] ; [0x8004414] = 0x40103450
        0x0800410c:    2d03        .-      CMP      r5,#3
        0x0800410e:    9406        ..      STR      r4,[sp,#0x18]
        0x08004110:    d804        ..      BHI      0x800411c ; radar_init_afc + 60
        0x08004112:    7804        .x      LDRB     r4,[r0,#0]
        0x08004114:    2007        .       MOVS     r0,#7
        0x08004116:    f7fffbe3    ....    BL       pmu_set_dig_vcore ; 0x80038e0
        0x0800411a:    e000        ..      B        0x800411e ; radar_init_afc + 62
        0x0800411c:    2400        .$      MOVS     r4,#0
        0x0800411e:    9e08        ..      LDR      r6,[sp,#0x20]
        0x08004120:    4630        0F      MOV      r0,r6
        0x08004122:    f7fef947    ..G.    BL       delay_us ; 0x80023b4
        0x08004126:    4fbc        .O      LDR      r7,[pc,#752] ; [0x8004418] = 0x40103020
        0x08004128:    7838        8x      LDRB     r0,[r7,#0]
        0x0800412a:    4330        0C      ORRS     r0,r0,r6
        0x0800412c:    7038        8p      STRB     r0,[r7,#0]
        0x0800412e:    78b8        .x      LDRB     r0,[r7,#2]
        0x08004130:    4330        0C      ORRS     r0,r0,r6
        0x08004132:    70b8        .p      STRB     r0,[r7,#2]
        0x08004134:    7938        8y      LDRB     r0,[r7,#4]
        0x08004136:    4330        0C      ORRS     r0,r0,r6
        0x08004138:    7138        8q      STRB     r0,[r7,#4]
        0x0800413a:    2602        .&      MOVS     r6,#2
        0x0800413c:    4630        0F      MOV      r0,r6
        0x0800413e:    f7fef939    ..9.    BL       delay_us ; 0x80023b4
        0x08004142:    f7fffb65    ..e.    BL       pmu_mode_get ; 0x8003810
        0x08004146:    2800        .(      CMP      r0,#0
        0x08004148:    4ab2        .J      LDR      r2,[pc,#712] ; [0x8004414] = 0x40103450
        0x0800414a:    d103        ..      BNE      0x8004154 ; radar_init_afc + 116
        0x0800414c:    79d0        .y      LDRB     r0,[r2,#7]
        0x0800414e:    2120         !      MOVS     r1,#0x20
        0x08004150:    4301        .C      ORRS     r1,r1,r0
        0x08004152:    71d1        .q      STRB     r1,[r2,#7]
        0x08004154:    2d03        .-      CMP      r5,#3
        0x08004156:    d800        ..      BHI      0x800415a ; radar_init_afc + 122
        0x08004158:    7014        .p      STRB     r4,[r2,#0]
        0x0800415a:    f001f997    ....    BL       $Ven$TT$L$$critical_section_end ; 0x800548c
        0x0800415e:    7bb9        .{      LDRB     r1,[r7,#0xe]
        0x08004160:    2080        .       MOVS     r0,#0x80
        0x08004162:    4301        .C      ORRS     r1,r1,r0
        0x08004164:    73b9        .s      STRB     r1,[r7,#0xe]
        0x08004166:    7bfa        .{      LDRB     r2,[r7,#0xf]
        0x08004168:    2110        .!      MOVS     r1,#0x10
        0x0800416a:    430a        .C      ORRS     r2,r2,r1
        0x0800416c:    73fa        .s      STRB     r2,[r7,#0xf]
        0x0800416e:    7c3a        :|      LDRB     r2,[r7,#0x10]
        0x08004170:    2342        B#      MOVS     r3,#0x42
        0x08004172:    4313        .C      ORRS     r3,r3,r2
        0x08004174:    743b        ;t      STRB     r3,[r7,#0x10]
        0x08004176:    7fba        ..      LDRB     r2,[r7,#0x1e]
        0x08004178:    4332        2C      ORRS     r2,r2,r6
        0x0800417a:    77ba        .w      STRB     r2,[r7,#0x1e]
        0x0800417c:    4ba7        .K      LDR      r3,[pc,#668] ; [0x800441c] = 0x40103040
        0x0800417e:    799a        .y      LDRB     r2,[r3,#6]
        0x08004180:    4332        2C      ORRS     r2,r2,r6
        0x08004182:    719a        .q      STRB     r2,[r3,#6]
        0x08004184:    7bba        .{      LDRB     r2,[r7,#0xe]
        0x08004186:    2340        @#      MOVS     r3,#0x40
        0x08004188:    9304        ..      STR      r3,[sp,#0x10]
        0x0800418a:    431a        .C      ORRS     r2,r2,r3
        0x0800418c:    73ba        .s      STRB     r2,[r7,#0xe]
        0x0800418e:    7bfa        .{      LDRB     r2,[r7,#0xf]
        0x08004190:    2308        .#      MOVS     r3,#8
        0x08004192:    431a        .C      ORRS     r2,r2,r3
        0x08004194:    73fa        .s      STRB     r2,[r7,#0xf]
        0x08004196:    7c3c        <|      LDRB     r4,[r7,#0x10]
        0x08004198:    2221        !"      MOVS     r2,#0x21
        0x0800419a:    4314        .C      ORRS     r4,r4,r2
        0x0800419c:    743c        <t      STRB     r4,[r7,#0x10]
        0x0800419e:    7c7c        ||      LDRB     r4,[r7,#0x11]
        0x080041a0:    431c        .C      ORRS     r4,r4,r3
        0x080041a2:    747c        |t      STRB     r4,[r7,#0x11]
        0x080041a4:    4c9e        .L      LDR      r4,[pc,#632] ; [0x8004420] = 0x40103000
        0x080041a6:    7fe3        ..      LDRB     r3,[r4,#0x1f]
        0x080041a8:    25e0        .%      MOVS     r5,#0xe0
        0x080041aa:    432b        +C      ORRS     r3,r3,r5
        0x080041ac:    77e3        .w      STRB     r3,[r4,#0x1f]
        0x080041ae:    793b        ;y      LDRB     r3,[r7,#4]
        0x080041b0:    4333        3C      ORRS     r3,r3,r6
        0x080041b2:    713b        ;q      STRB     r3,[r7,#4]
        0x080041b4:    7afb        .z      LDRB     r3,[r7,#0xb]
        0x080041b6:    2644        D&      MOVS     r6,#0x44
        0x080041b8:    431e        .C      ORRS     r6,r6,r3
        0x080041ba:    72fe        .r      STRB     r6,[r7,#0xb]
        0x080041bc:    7c7b        {|      LDRB     r3,[r7,#0x11]
        0x080041be:    430b        .C      ORRS     r3,r3,r1
        0x080041c0:    747b        {t      STRB     r3,[r7,#0x11]
        0x080041c2:    7f39        9.      LDRB     r1,[r7,#0x1c]
        0x080041c4:    4311        .C      ORRS     r1,r1,r2
        0x080041c6:    7739        9w      STRB     r1,[r7,#0x1c]
        0x080041c8:    7fb9        ..      LDRB     r1,[r7,#0x1e]
        0x080041ca:    9a08        ..      LDR      r2,[sp,#0x20]
        0x080041cc:    4311        .C      ORRS     r1,r1,r2
        0x080041ce:    4613        .F      MOV      r3,r2
        0x080041d0:    77b9        .w      STRB     r1,[r7,#0x1e]
        0x080041d2:    4a92        .J      LDR      r2,[pc,#584] ; [0x800441c] = 0x40103040
        0x080041d4:    7851        Qx      LDRB     r1,[r2,#1]
        0x080041d6:    4301        .C      ORRS     r1,r1,r0
        0x080041d8:    7051        Qp      STRB     r1,[r2,#1]
        0x080041da:    7890        .x      LDRB     r0,[r2,#2]
        0x080041dc:    21fe        .!      MOVS     r1,#0xfe
        0x080041de:    9107        ..      STR      r1,[sp,#0x1c]
        0x080041e0:    4008        .@      ANDS     r0,r0,r1
        0x080041e2:    7090        .p      STRB     r0,[r2,#2]
        0x080041e4:    7f20         .      LDRB     r0,[r4,#0x1c]
        0x080041e6:    4318        .C      ORRS     r0,r0,r3
        0x080041e8:    7720         w      STRB     r0,[r4,#0x1c]
        0x080041ea:    7f60        `.      LDRB     r0,[r4,#0x1d]
        0x080041ec:    2120         !      MOVS     r1,#0x20
        0x080041ee:    4301        .C      ORRS     r1,r1,r0
        0x080041f0:    7761        aw      STRB     r1,[r4,#0x1d]
        0x080041f2:    7fa0        ..      LDRB     r0,[r4,#0x1e]
        0x080041f4:    9e04        ..      LDR      r6,[sp,#0x10]
        0x080041f6:    4330        0C      ORRS     r0,r0,r6
        0x080041f8:    77a0        .w      STRB     r0,[r4,#0x1e]
        0x080041fa:    7f20         .      LDRB     r0,[r4,#0x1c]
        0x080041fc:    218f        .!      MOVS     r1,#0x8f
        0x080041fe:    9105        ..      STR      r1,[sp,#0x14]
        0x08004200:    4008        .@      ANDS     r0,r0,r1
        0x08004202:    7720         w      STRB     r0,[r4,#0x1c]
        0x08004204:    7b78        x{      LDRB     r0,[r7,#0xd]
        0x08004206:    2103        .!      MOVS     r1,#3
        0x08004208:    4001        .@      ANDS     r1,r1,r0
        0x0800420a:    310c        .1      ADDS     r1,r1,#0xc
        0x0800420c:    7379        ys      STRB     r1,[r7,#0xd]
        0x0800420e:    7bb8        .{      LDRB     r0,[r7,#0xe]
        0x08004210:    21c0        .!      MOVS     r1,#0xc0
        0x08004212:    4001        .@      ANDS     r1,r1,r0
        0x08004214:    1d88        ..      ADDS     r0,r1,#6
        0x08004216:    73b8        .s      STRB     r0,[r7,#0xe]
        0x08004218:    7cb8        .|      LDRB     r0,[r7,#0x12]
        0x0800421a:    9502        ..      STR      r5,[sp,#8]
        0x0800421c:    4028        (@      ANDS     r0,r0,r5
        0x0800421e:    301e        .0      ADDS     r0,r0,#0x1e
        0x08004220:    74b8        .t      STRB     r0,[r7,#0x12]
        0x08004222:    7cf8        .|      LDRB     r0,[r7,#0x13]
        0x08004224:    4028        (@      ANDS     r0,r0,r5
        0x08004226:    300e        .0      ADDS     r0,r0,#0xe
        0x08004228:    74f8        .t      STRB     r0,[r7,#0x13]
        0x0800422a:    7d38        8}      LDRB     r0,[r7,#0x14]
        0x0800422c:    4028        (@      ANDS     r0,r0,r5
        0x0800422e:    300f        .0      ADDS     r0,r0,#0xf
        0x08004230:    7538        8u      STRB     r0,[r7,#0x14]
        0x08004232:    7d78        x}      LDRB     r0,[r7,#0x15]
        0x08004234:    4028        (@      ANDS     r0,r0,r5
        0x08004236:    300e        .0      ADDS     r0,r0,#0xe
        0x08004238:    7578        xu      STRB     r0,[r7,#0x15]
        0x0800423a:    7db8        .}      LDRB     r0,[r7,#0x16]
        0x0800423c:    4028        (@      ANDS     r0,r0,r5
        0x0800423e:    300b        .0      ADDS     r0,r0,#0xb
        0x08004240:    75b8        .u      STRB     r0,[r7,#0x16]
        0x08004242:    7df8        .}      LDRB     r0,[r7,#0x17]
        0x08004244:    4028        (@      ANDS     r0,r0,r5
        0x08004246:    300e        .0      ADDS     r0,r0,#0xe
        0x08004248:    75f8        .u      STRB     r0,[r7,#0x17]
        0x0800424a:    7e38        8~      LDRB     r0,[r7,#0x18]
        0x0800424c:    2066        f       MOVS     r0,#0x66
        0x0800424e:    7638        8v      STRB     r0,[r7,#0x18]
        0x08004250:    7e79        y~      LDRB     r1,[r7,#0x19]
        0x08004252:    7678        xv      STRB     r0,[r7,#0x19]
        0x08004254:    7eb8        .~      LDRB     r0,[r7,#0x1a]
        0x08004256:    2016        .       MOVS     r0,#0x16
        0x08004258:    76b8        .v      STRB     r0,[r7,#0x1a]
        0x0800425a:    7ef9        .~      LDRB     r1,[r7,#0x1b]
        0x0800425c:    76f8        .v      STRB     r0,[r7,#0x1b]
        0x0800425e:    7810        .x      LDRB     r0,[r2,#0]
        0x08004260:    21fc        .!      MOVS     r1,#0xfc
        0x08004262:    4001        .@      ANDS     r1,r1,r0
        0x08004264:    1c48        H.      ADDS     r0,r1,#1
        0x08004266:    7010        .p      STRB     r0,[r2,#0]
        0x08004268:    2005        .       MOVS     r0,#5
        0x0800426a:    f7fef8a3    ....    BL       delay_us ; 0x80023b4
        0x0800426e:    9906        ..      LDR      r1,[sp,#0x18]
        0x08004270:    7808        .x      LDRB     r0,[r1,#0]
        0x08004272:    460c        .F      MOV      r4,r1
        0x08004274:    f7fefba6    ....    BL       fmcw_afc_freq_set ; 0x80029c4
        0x08004278:    496a        jI      LDR      r1,[pc,#424] ; [0x8004424] = 0x200108fc
        0x0800427a:    7008        .p      STRB     r0,[r1,#0]
        0x0800427c:    7f38        8.      LDRB     r0,[r7,#0x1c]
        0x0800427e:    4330        0C      ORRS     r0,r0,r6
        0x08004280:    7738        8w      STRB     r0,[r7,#0x1c]
        0x08004282:    1ca0        ..      ADDS     r0,r4,#2
        0x08004284:    9004        ..      STR      r0,[sp,#0x10]
        0x08004286:    f000fa35    ..5.    BL       radar_rx_pf_cfg ; 0x80046f4
        0x0800428a:    4d65        eM      LDR      r5,[pc,#404] ; [0x8004420] = 0x40103000
        0x0800428c:    7da8        .}      LDRB     r0,[r5,#0x16]
        0x0800428e:    21f1        .!      MOVS     r1,#0xf1
        0x08004290:    4001        .@      ANDS     r1,r1,r0
        0x08004292:    310a        .1      ADDS     r1,r1,#0xa
        0x08004294:    75a9        .u      STRB     r1,[r5,#0x16]
        0x08004296:    7860        `x      LDRB     r0,[r4,#1]
        0x08004298:    0044        D.      LSLS     r4,r0,#1
        0x0800429a:    4963        cI      LDR      r1,[pc,#396] ; [0x8004428] = 0x80056f0
        0x0800429c:    5d0b        .]      LDRB     r3,[r1,r4]
        0x0800429e:    211f        .!      MOVS     r1,#0x1f
        0x080042a0:    400b        .@      ANDS     r3,r3,r1
        0x080042a2:    7dee        .}      LDRB     r6,[r5,#0x17]
        0x080042a4:    9a02        ..      LDR      r2,[sp,#8]
        0x080042a6:    4016        .@      ANDS     r6,r6,r2
        0x080042a8:    199b        ..      ADDS     r3,r3,r6
        0x080042aa:    75eb        .u      STRB     r3,[r5,#0x17]
        0x080042ac:    4b5f        _K      LDR      r3,[pc,#380] ; [0x800442c] = 0x20010650
        0x080042ae:    6018        .`      STR      r0,[r3,#0]
        0x080042b0:    485d        ]H      LDR      r0,[pc,#372] ; [0x8004428] = 0x80056f0
        0x080042b2:    1900        ..      ADDS     r0,r0,r4
        0x080042b4:    7840        @x      LDRB     r0,[r0,#1]
        0x080042b6:    9103        ..      STR      r1,[sp,#0xc]
        0x080042b8:    4008        .@      ANDS     r0,r0,r1
        0x080042ba:    7e29        )~      LDRB     r1,[r5,#0x18]
        0x080042bc:    4011        .@      ANDS     r1,r1,r2
        0x080042be:    1840        @.      ADDS     r0,r0,r1
        0x080042c0:    7628        (v      STRB     r0,[r5,#0x18]
        0x080042c2:    9808        ..      LDR      r0,[sp,#0x20]
        0x080042c4:    f7fef876    ..v.    BL       delay_us ; 0x80023b4
        0x080042c8:    7bb9        .{      LDRB     r1,[r7,#0xe]
        0x080042ca:    207f        .       MOVS     r0,#0x7f
        0x080042cc:    4001        .@      ANDS     r1,r1,r0
        0x080042ce:    73b9        .s      STRB     r1,[r7,#0xe]
        0x080042d0:    7bfa        .{      LDRB     r2,[r7,#0xf]
        0x080042d2:    21ef        .!      MOVS     r1,#0xef
        0x080042d4:    400a        .@      ANDS     r2,r2,r1
        0x080042d6:    73fa        .s      STRB     r2,[r7,#0xf]
        0x080042d8:    7c3a        :|      LDRB     r2,[r7,#0x10]
        0x080042da:    23bd        .#      MOVS     r3,#0xbd
        0x080042dc:    4013        .@      ANDS     r3,r3,r2
        0x080042de:    743b        ;t      STRB     r3,[r7,#0x10]
        0x080042e0:    7fba        ..      LDRB     r2,[r7,#0x1e]
        0x080042e2:    26fd        .&      MOVS     r6,#0xfd
        0x080042e4:    4032        2@      ANDS     r2,r2,r6
        0x080042e6:    77ba        .w      STRB     r2,[r7,#0x1e]
        0x080042e8:    4b4c        LK      LDR      r3,[pc,#304] ; [0x800441c] = 0x40103040
        0x080042ea:    799a        .y      LDRB     r2,[r3,#6]
        0x080042ec:    4032        2@      ANDS     r2,r2,r6
        0x080042ee:    719a        .q      STRB     r2,[r3,#6]
        0x080042f0:    9a06        ..      LDR      r2,[sp,#0x18]
        0x080042f2:    7893        .x      LDRB     r3,[r2,#2]
        0x080042f4:    2b01        .+      CMP      r3,#1
        0x080042f6:    d102        ..      BNE      0x80042fe ; radar_init_afc + 542
        0x080042f8:    7cea        .|      LDRB     r2,[r5,#0x13]
        0x080042fa:    4002        .@      ANDS     r2,r2,r0
        0x080042fc:    74ea        .t      STRB     r2,[r5,#0x13]
        0x080042fe:    7d2a        *}      LDRB     r2,[r5,#0x14]
        0x08004300:    400a        .@      ANDS     r2,r2,r1
        0x08004302:    752a        *u      STRB     r2,[r5,#0x14]
        0x08004304:    7daa        .}      LDRB     r2,[r5,#0x16]
        0x08004306:    9c07        ..      LDR      r4,[sp,#0x1c]
        0x08004308:    4022        "@      ANDS     r2,r2,r4
        0x0800430a:    462c        ,F      MOV      r4,r5
        0x0800430c:    75aa        .u      STRB     r2,[r5,#0x16]
        0x0800430e:    7c6a        j|      LDRB     r2,[r5,#0x11]
        0x08004310:    400a        .@      ANDS     r2,r2,r1
        0x08004312:    746a        jt      STRB     r2,[r5,#0x11]
        0x08004314:    782a        *x      LDRB     r2,[r5,#0]
        0x08004316:    400a        .@      ANDS     r2,r2,r1
        0x08004318:    702a        *p      STRB     r2,[r5,#0]
        0x0800431a:    7a2a        *z      LDRB     r2,[r5,#8]
        0x0800431c:    4032        2@      ANDS     r2,r2,r6
        0x0800431e:    722a        *r      STRB     r2,[r5,#8]
        0x08004320:    7cea        .|      LDRB     r2,[r5,#0x13]
        0x08004322:    400a        .@      ANDS     r2,r2,r1
        0x08004324:    74ea        .t      STRB     r2,[r5,#0x13]
        0x08004326:    792a        *y      LDRB     r2,[r5,#4]
        0x08004328:    400a        .@      ANDS     r2,r2,r1
        0x0800432a:    712a        *q      STRB     r2,[r5,#4]
        0x0800432c:    7b2a        *{      LDRB     r2,[r5,#0xc]
        0x0800432e:    4032        2@      ANDS     r2,r2,r6
        0x08004330:    732a        *s      STRB     r2,[r5,#0xc]
        0x08004332:    7d6d        m}      LDRB     r5,[r5,#0x15]
        0x08004334:    22df        ."      MOVS     r2,#0xdf
        0x08004336:    9206        ..      STR      r2,[sp,#0x18]
        0x08004338:    4015        .@      ANDS     r5,r5,r2
        0x0800433a:    7565        eu      STRB     r5,[r4,#0x15]
        0x0800433c:    9608        ..      STR      r6,[sp,#0x20]
        0x0800433e:    7b26        &{      LDRB     r6,[r4,#0xc]
        0x08004340:    25fb        .%      MOVS     r5,#0xfb
        0x08004342:    402e        .@      ANDS     r6,r6,r5
        0x08004344:    7326        &s      STRB     r6,[r4,#0xc]
        0x08004346:    2b01        .+      CMP      r3,#1
        0x08004348:    d102        ..      BNE      0x8004350 ; radar_init_afc + 624
        0x0800434a:    7a23        #z      LDRB     r3,[r4,#8]
        0x0800434c:    402b        +@      ANDS     r3,r3,r5
        0x0800434e:    7223        #r      STRB     r3,[r4,#8]
        0x08004350:    7d63        c}      LDRB     r3,[r4,#0x15]
        0x08004352:    22bf        ."      MOVS     r2,#0xbf
        0x08004354:    9201        ..      STR      r2,[sp,#4]
        0x08004356:    4013        .@      ANDS     r3,r3,r2
        0x08004358:    7563        cu      STRB     r3,[r4,#0x15]
        0x0800435a:    4a30        0J      LDR      r2,[pc,#192] ; [0x800441c] = 0x40103040
        0x0800435c:    7953        Sy      LDRB     r3,[r2,#5]
        0x0800435e:    4626        &F      MOV      r6,r4
        0x08004360:    9c07        ..      LDR      r4,[sp,#0x1c]
        0x08004362:    4023        #@      ANDS     r3,r3,r4
        0x08004364:    7153        Sq      STRB     r3,[r2,#5]
        0x08004366:    7b3b        ;{      LDRB     r3,[r7,#0xc]
        0x08004368:    4023        #@      ANDS     r3,r3,r4
        0x0800436a:    733b        ;s      STRB     r3,[r7,#0xc]
        0x0800436c:    7e73        s~      LDRB     r3,[r6,#0x19]
        0x0800436e:    4003        .@      ANDS     r3,r3,r0
        0x08004370:    7673        sv      STRB     r3,[r6,#0x19]
        0x08004372:    7afb        .z      LDRB     r3,[r7,#0xb]
        0x08004374:    25bb        .%      MOVS     r5,#0xbb
        0x08004376:    401d        .@      ANDS     r5,r5,r3
        0x08004378:    72fd        .r      STRB     r5,[r7,#0xb]
        0x0800437a:    7c7b        {|      LDRB     r3,[r7,#0x11]
        0x0800437c:    400b        .@      ANDS     r3,r3,r1
        0x0800437e:    747b        {t      STRB     r3,[r7,#0x11]
        0x08004380:    7f39        9.      LDRB     r1,[r7,#0x1c]
        0x08004382:    23de        .#      MOVS     r3,#0xde
        0x08004384:    9302        ..      STR      r3,[sp,#8]
        0x08004386:    4019        .@      ANDS     r1,r1,r3
        0x08004388:    7739        9w      STRB     r1,[r7,#0x1c]
        0x0800438a:    7fb9        ..      LDRB     r1,[r7,#0x1e]
        0x0800438c:    4021        !@      ANDS     r1,r1,r4
        0x0800438e:    77b9        .w      STRB     r1,[r7,#0x1e]
        0x08004390:    7851        Qx      LDRB     r1,[r2,#1]
        0x08004392:    4001        .@      ANDS     r1,r1,r0
        0x08004394:    7051        Qp      STRB     r1,[r2,#1]
        0x08004396:    7890        .x      LDRB     r0,[r2,#2]
        0x08004398:    4020         @      ANDS     r0,r0,r4
        0x0800439a:    7090        .p      STRB     r0,[r2,#2]
        0x0800439c:    7f30        0.      LDRB     r0,[r6,#0x1c]
        0x0800439e:    4020         @      ANDS     r0,r0,r4
        0x080043a0:    7730        0w      STRB     r0,[r6,#0x1c]
        0x080043a2:    7f70        p.      LDRB     r0,[r6,#0x1d]
        0x080043a4:    9906        ..      LDR      r1,[sp,#0x18]
        0x080043a6:    4008        .@      ANDS     r0,r0,r1
        0x080043a8:    7770        pw      STRB     r0,[r6,#0x1d]
        0x080043aa:    7fb0        ..      LDRB     r0,[r6,#0x1e]
        0x080043ac:    9d01        ..      LDR      r5,[sp,#4]
        0x080043ae:    4028        (@      ANDS     r0,r0,r5
        0x080043b0:    77b0        .w      STRB     r0,[r6,#0x1e]
        0x080043b2:    7f30        0.      LDRB     r0,[r6,#0x1c]
        0x080043b4:    9905        ..      LDR      r1,[sp,#0x14]
        0x080043b6:    4008        .@      ANDS     r0,r0,r1
        0x080043b8:    3020         0      ADDS     r0,r0,#0x20
        0x080043ba:    7730        0w      STRB     r0,[r6,#0x1c]
        0x080043bc:    7f38        8.      LDRB     r0,[r7,#0x1c]
        0x080043be:    4028        (@      ANDS     r0,r0,r5
        0x080043c0:    7738        8w      STRB     r0,[r7,#0x1c]
        0x080043c2:    f7fffa6d    ..m.    BL       pmu_rf_pwr_off ; 0x80038a0
        0x080043c6:    7bb8        .{      LDRB     r0,[r7,#0xe]
        0x080043c8:    4028        (@      ANDS     r0,r0,r5
        0x080043ca:    73b8        .s      STRB     r0,[r7,#0xe]
        0x080043cc:    7bf8        .{      LDRB     r0,[r7,#0xf]
        0x080043ce:    21f7        .!      MOVS     r1,#0xf7
        0x080043d0:    4008        .@      ANDS     r0,r0,r1
        0x080043d2:    73f8        .s      STRB     r0,[r7,#0xf]
        0x080043d4:    7c38        8|      LDRB     r0,[r7,#0x10]
        0x080043d6:    9a02        ..      LDR      r2,[sp,#8]
        0x080043d8:    4010        .@      ANDS     r0,r0,r2
        0x080043da:    7438        8t      STRB     r0,[r7,#0x10]
        0x080043dc:    7c78        x|      LDRB     r0,[r7,#0x11]
        0x080043de:    4008        .@      ANDS     r0,r0,r1
        0x080043e0:    7478        xt      STRB     r0,[r7,#0x11]
        0x080043e2:    7ff0        ..      LDRB     r0,[r6,#0x1f]
        0x080043e4:    9903        ..      LDR      r1,[sp,#0xc]
        0x080043e6:    4008        .@      ANDS     r0,r0,r1
        0x080043e8:    77f0        .w      STRB     r0,[r6,#0x1f]
        0x080043ea:    7938        8y      LDRB     r0,[r7,#4]
        0x080043ec:    9908        ..      LDR      r1,[sp,#0x20]
        0x080043ee:    4008        .@      ANDS     r0,r0,r1
        0x080043f0:    7138        8q      STRB     r0,[r7,#4]
        0x080043f2:    7838        8x      LDRB     r0,[r7,#0]
        0x080043f4:    4020         @      ANDS     r0,r0,r4
        0x080043f6:    7038        8p      STRB     r0,[r7,#0]
        0x080043f8:    78b8        .x      LDRB     r0,[r7,#2]
        0x080043fa:    4020         @      ANDS     r0,r0,r4
        0x080043fc:    70b8        .p      STRB     r0,[r7,#2]
        0x080043fe:    7938        8y      LDRB     r0,[r7,#4]
        0x08004400:    4020         @      ANDS     r0,r0,r4
        0x08004402:    7138        8q      STRB     r0,[r7,#4]
        0x08004404:    9804        ..      LDR      r0,[sp,#0x10]
        0x08004406:    7800        .x      LDRB     r0,[r0,#0]
        0x08004408:    49aa        .I      LDR      r1,[pc,#680] ; [0x80046b4] = 0x2001089c
        0x0800440a:    7008        .p      STRB     r0,[r1,#0]
        0x0800440c:    b009        ..      ADD      sp,sp,#0x24
        0x0800440e:    bdf0        ..      POP      {r4-r7,pc}
    $d.75
    __arm_cp.37_0
        0x08004410:    0027ac40    @.'.    DCD    2600000
    __arm_cp.37_1
        0x08004414:    40103450    P4.@    DCD    1074803792
    __arm_cp.37_2
        0x08004418:    40103020     0.@    DCD    1074802720
    __arm_cp.37_3
        0x0800441c:    40103040    @0.@    DCD    1074802752
    __arm_cp.37_4
        0x08004420:    40103000    .0.@    DCD    1074802688
    __arm_cp.37_5
        0x08004424:    200108fc    ...     DCD    536938748
    __arm_cp.37_6
        0x08004428:    080056f0    .V..    DCD    134239984
    __arm_cp.37_7
        0x0800442c:    20010650    P..     DCD    536938064
    __arm_cp.37_8
        0x08004430:    2001089c    ...     DCD    536938652
    $t.16
    radar_irq_enable
        0x08004434:    4a29        )J      LDR      r2,[pc,#164] ; [0x80044dc] = 0x40010034
        0x08004436:    2800        .(      CMP      r0,#0
        0x08004438:    d002        ..      BEQ      0x8004440 ; radar_irq_enable + 12
        0x0800443a:    6810        .h      LDR      r0,[r2,#0]
        0x0800443c:    4308        .C      ORRS     r0,r0,r1
        0x0800443e:    e001        ..      B        0x8004444 ; radar_irq_enable + 16
        0x08004440:    6810        .h      LDR      r0,[r2,#0]
        0x08004442:    4388        .C      BICS     r0,r0,r1
        0x08004444:    6010        .`      STR      r0,[r2,#0]
        0x08004446:    4770        pG      BX       lr
    radar_isr
        0x08004448:    b5f0        ..      PUSH     {r4-r7,lr}
        0x0800444a:    b081        ..      SUB      sp,sp,#4
        0x0800444c:    4821        !H      LDR      r0,[pc,#132] ; [0x80044d4] = 0x200107f0
        0x0800444e:    7805        .x      LDRB     r5,[r0,#0]
        0x08004450:    4821        !H      LDR      r0,[pc,#132] ; [0x80044d8] = 0x200107e8
        0x08004452:    7806        .x      LDRB     r6,[r0,#0]
        0x08004454:    4f21        !O      LDR      r7,[pc,#132] ; [0x80044dc] = 0x40010034
        0x08004456:    687c        |h      LDR      r4,[r7,#4]
        0x08004458:    0620         .      LSLS     r0,r4,#24
        0x0800445a:    d41b        ..      BMI      0x8004494 ; radar_isr + 76
        0x0800445c:    0660        `.      LSLS     r0,r4,#25
        0x0800445e:    d52d        -.      BPL      0x80044bc ; radar_isr + 116
        0x08004460:    481f        .H      LDR      r0,[pc,#124] ; [0x80044e0] = 0x200107f1
        0x08004462:    7800        .x      LDRB     r0,[r0,#0]
        0x08004464:    2800        .(      CMP      r0,#0
        0x08004466:    d00f        ..      BEQ      0x8004488 ; radar_isr + 64
        0x08004468:    4630        0F      MOV      r0,r6
        0x0800446a:    f000fbc3    ....    BL       timer_start ; 0x8004bf4
        0x0800446e:    4628        (F      MOV      r0,r5
        0x08004470:    f000fbc0    ....    BL       timer_start ; 0x8004bf4
        0x08004474:    481c        .H      LDR      r0,[pc,#112] ; [0x80044e8] = 0x200107e4
        0x08004476:    6801        .h      LDR      r1,[r0,#0]
        0x08004478:    4630        0F      MOV      r0,r6
        0x0800447a:    f000fbcf    ....    BL       timer_value_set ; 0x8004c1c
        0x0800447e:    481b        .H      LDR      r0,[pc,#108] ; [0x80044ec] = 0x200107ec
        0x08004480:    6801        .h      LDR      r1,[r0,#0]
        0x08004482:    4628        (F      MOV      r0,r5
        0x08004484:    f000fbca    ....    BL       timer_value_set ; 0x8004c1c
        0x08004488:    2001        .       MOVS     r0,#1
        0x0800448a:    0380        ..      LSLS     r0,r0,#14
        0x0800448c:    6839        9h      LDR      r1,[r7,#0]
        0x0800448e:    4301        .C      ORRS     r1,r1,r0
        0x08004490:    6039        9`      STR      r1,[r7,#0]
        0x08004492:    e013        ..      B        0x80044bc ; radar_isr + 116
        0x08004494:    4812        .H      LDR      r0,[pc,#72] ; [0x80044e0] = 0x200107f1
        0x08004496:    7800        .x      LDRB     r0,[r0,#0]
        0x08004498:    2800        .(      CMP      r0,#0
        0x0800449a:    d005        ..      BEQ      0x80044a8 ; radar_isr + 96
        0x0800449c:    4630        0F      MOV      r0,r6
        0x0800449e:    f000fbb3    ....    BL       timer_stop ; 0x8004c08
        0x080044a2:    4628        (F      MOV      r0,r5
        0x080044a4:    f000fbb0    ....    BL       timer_stop ; 0x8004c08
        0x080044a8:    2001        .       MOVS     r0,#1
        0x080044aa:    03c0        ..      LSLS     r0,r0,#15
        0x080044ac:    6839        9h      LDR      r1,[r7,#0]
        0x080044ae:    4301        .C      ORRS     r1,r1,r0
        0x080044b0:    6039        9`      STR      r1,[r7,#0]
        0x080044b2:    480c        .H      LDR      r0,[pc,#48] ; [0x80044e4] = 0x20010898
        0x080044b4:    6800        .h      LDR      r0,[r0,#0]
        0x080044b6:    2800        .(      CMP      r0,#0
        0x080044b8:    d000        ..      BEQ      0x80044bc ; radar_isr + 116
        0x080044ba:    4780        .G      BLX      r0
        0x080044bc:    0720         .      LSLS     r0,r4,#28
        0x080044be:    d003        ..      BEQ      0x80044c8 ; radar_isr + 128
        0x080044c0:    4620         F      MOV      r0,r4
        0x080044c2:    f7fef9a9    ....    BL       fft_isr ; 0x8002818
        0x080044c6:    e003        ..      B        0x80044d0 ; radar_isr + 136
        0x080044c8:    06a0        ..      LSLS     r0,r4,#26
        0x080044ca:    d501        ..      BPL      0x80044d0 ; radar_isr + 136
        0x080044cc:    f7fdfc3e    ..>.    BL       cfar_isr ; 0x8001d4c
        0x080044d0:    b001        ..      ADD      sp,sp,#4
        0x080044d2:    bdf0        ..      POP      {r4-r7,pc}
    $d.19
    __arm_cp.9_0
        0x080044d4:    200107f0    ...     DCD    536938480
    __arm_cp.9_1
        0x080044d8:    200107e8    ...     DCD    536938472
    __arm_cp.9_2
        0x080044dc:    40010034    4..@    DCD    1073807412
    __arm_cp.9_3
        0x080044e0:    200107f1    ...     DCD    536938481
    __arm_cp.9_4
        0x080044e4:    20010898    ...     DCD    536938648
    __arm_cp.9_5
        0x080044e8:    200107e4    ...     DCD    536938468
    __arm_cp.9_6
        0x080044ec:    200107ec    ...     DCD    536938476
    $t.50
    radar_rf_pwr_off
        0x080044f0:    b580        ..      PUSH     {r7,lr}
        0x080044f2:    4870        pH      LDR      r0,[pc,#448] ; [0x80046b4] = 0x2001089c
        0x080044f4:    7800        .x      LDRB     r0,[r0,#0]
        0x080044f6:    f7fffae1    ....    BL       radar_deinit ; 0x8003abc
        0x080044fa:    bd80        ..      POP      {r7,pc}
    radar_rf_pwr_on
        0x080044fc:    b5f0        ..      PUSH     {r4-r7,lr}
        0x080044fe:    b085        ..      SUB      sp,sp,#0x14
        0x08004500:    486c        lH      LDR      r0,[pc,#432] ; [0x80046b4] = 0x2001089c
        0x08004502:    7800        .x      LDRB     r0,[r0,#0]
        0x08004504:    9004        ..      STR      r0,[sp,#0x10]
        0x08004506:    f7fffa17    ....    BL       pmu_version_id_get ; 0x8003938
        0x0800450a:    0901        ..      LSRS     r1,r0,#4
        0x0800450c:    0100        ..      LSLS     r0,r0,#4
        0x0800450e:    1840        @.      ADDS     r0,r0,r1
        0x08004510:    b2c4        ..      UXTB     r4,r0
        0x08004512:    f000ffb5    ....    BL       $Ven$TT$L$$critical_section_start ; 0x8005480
        0x08004516:    f7fff9c9    ....    BL       pmu_rf_pwr_on ; 0x80038ac
        0x0800451a:    4867        gH      LDR      r0,[pc,#412] ; [0x80046b8] = 0x40103450
        0x0800451c:    2c03        .,      CMP      r4,#3
        0x0800451e:    d805        ..      BHI      0x800452c ; radar_rf_pwr_on + 48
        0x08004520:    7800        .x      LDRB     r0,[r0,#0]
        0x08004522:    9003        ..      STR      r0,[sp,#0xc]
        0x08004524:    2007        .       MOVS     r0,#7
        0x08004526:    f7fff9db    ....    BL       pmu_set_dig_vcore ; 0x80038e0
        0x0800452a:    e001        ..      B        0x8004530 ; radar_rf_pwr_on + 52
        0x0800452c:    2000        .       MOVS     r0,#0
        0x0800452e:    9003        ..      STR      r0,[sp,#0xc]
        0x08004530:    2501        .%      MOVS     r5,#1
        0x08004532:    4628        (F      MOV      r0,r5
        0x08004534:    f7fdff3e    ..>.    BL       delay_us ; 0x80023b4
        0x08004538:    4f60        `O      LDR      r7,[pc,#384] ; [0x80046bc] = 0x40103020
        0x0800453a:    7838        8x      LDRB     r0,[r7,#0]
        0x0800453c:    4328        (C      ORRS     r0,r0,r5
        0x0800453e:    7038        8p      STRB     r0,[r7,#0]
        0x08004540:    78b8        .x      LDRB     r0,[r7,#2]
        0x08004542:    4328        (C      ORRS     r0,r0,r5
        0x08004544:    70b8        .p      STRB     r0,[r7,#2]
        0x08004546:    7938        8y      LDRB     r0,[r7,#4]
        0x08004548:    4328        (C      ORRS     r0,r0,r5
        0x0800454a:    7138        8q      STRB     r0,[r7,#4]
        0x0800454c:    2602        .&      MOVS     r6,#2
        0x0800454e:    4630        0F      MOV      r0,r6
        0x08004550:    f7fdff30    ..0.    BL       delay_us ; 0x80023b4
        0x08004554:    2c03        .,      CMP      r4,#3
        0x08004556:    d802        ..      BHI      0x800455e ; radar_rf_pwr_on + 98
        0x08004558:    4857        WH      LDR      r0,[pc,#348] ; [0x80046b8] = 0x40103450
        0x0800455a:    9903        ..      LDR      r1,[sp,#0xc]
        0x0800455c:    7001        .p      STRB     r1,[r0,#0]
        0x0800455e:    f000ff95    ....    BL       $Ven$TT$L$$critical_section_end ; 0x800548c
        0x08004562:    7bb8        .{      LDRB     r0,[r7,#0xe]
        0x08004564:    2180        .!      MOVS     r1,#0x80
        0x08004566:    9103        ..      STR      r1,[sp,#0xc]
        0x08004568:    4308        .C      ORRS     r0,r0,r1
        0x0800456a:    73b8        .s      STRB     r0,[r7,#0xe]
        0x0800456c:    7bf8        .{      LDRB     r0,[r7,#0xf]
        0x0800456e:    2110        .!      MOVS     r1,#0x10
        0x08004570:    9101        ..      STR      r1,[sp,#4]
        0x08004572:    4308        .C      ORRS     r0,r0,r1
        0x08004574:    73f8        .s      STRB     r0,[r7,#0xf]
        0x08004576:    7c38        8|      LDRB     r0,[r7,#0x10]
        0x08004578:    2342        B#      MOVS     r3,#0x42
        0x0800457a:    4303        .C      ORRS     r3,r3,r0
        0x0800457c:    743b        ;t      STRB     r3,[r7,#0x10]
        0x0800457e:    7fb8        ..      LDRB     r0,[r7,#0x1e]
        0x08004580:    4330        0C      ORRS     r0,r0,r6
        0x08004582:    77b8        .w      STRB     r0,[r7,#0x1e]
        0x08004584:    494e        NI      LDR      r1,[pc,#312] ; [0x80046c0] = 0x40103041
        0x08004586:    7948        Hy      LDRB     r0,[r1,#5]
        0x08004588:    4330        0C      ORRS     r0,r0,r6
        0x0800458a:    7148        Hq      STRB     r0,[r1,#5]
        0x0800458c:    7bbb        .{      LDRB     r3,[r7,#0xe]
        0x0800458e:    2040        @       MOVS     r0,#0x40
        0x08004590:    9002        ..      STR      r0,[sp,#8]
        0x08004592:    4303        .C      ORRS     r3,r3,r0
        0x08004594:    73bb        .s      STRB     r3,[r7,#0xe]
        0x08004596:    7bfb        .{      LDRB     r3,[r7,#0xf]
        0x08004598:    2408        .$      MOVS     r4,#8
        0x0800459a:    4323        #C      ORRS     r3,r3,r4
        0x0800459c:    73fb        .s      STRB     r3,[r7,#0xf]
        0x0800459e:    7c38        8|      LDRB     r0,[r7,#0x10]
        0x080045a0:    2321        !#      MOVS     r3,#0x21
        0x080045a2:    4318        .C      ORRS     r0,r0,r3
        0x080045a4:    7438        8t      STRB     r0,[r7,#0x10]
        0x080045a6:    7c78        x|      LDRB     r0,[r7,#0x11]
        0x080045a8:    4320         C      ORRS     r0,r0,r4
        0x080045aa:    7478        xt      STRB     r0,[r7,#0x11]
        0x080045ac:    4c50        PL      LDR      r4,[pc,#320] ; [0x80046f0] = 0x40103000
        0x080045ae:    7fe0        ..      LDRB     r0,[r4,#0x1f]
        0x080045b0:    22e0        ."      MOVS     r2,#0xe0
        0x080045b2:    4302        .C      ORRS     r2,r2,r0
        0x080045b4:    77e2        .w      STRB     r2,[r4,#0x1f]
        0x080045b6:    7938        8y      LDRB     r0,[r7,#4]
        0x080045b8:    4330        0C      ORRS     r0,r0,r6
        0x080045ba:    7138        8q      STRB     r0,[r7,#4]
        0x080045bc:    7af8        .z      LDRB     r0,[r7,#0xb]
        0x080045be:    2244        D"      MOVS     r2,#0x44
        0x080045c0:    4302        .C      ORRS     r2,r2,r0
        0x080045c2:    72fa        .r      STRB     r2,[r7,#0xb]
        0x080045c4:    7c78        x|      LDRB     r0,[r7,#0x11]
        0x080045c6:    9a01        ..      LDR      r2,[sp,#4]
        0x080045c8:    4310        .C      ORRS     r0,r0,r2
        0x080045ca:    7478        xt      STRB     r0,[r7,#0x11]
        0x080045cc:    7f38        8.      LDRB     r0,[r7,#0x1c]
        0x080045ce:    4318        .C      ORRS     r0,r0,r3
        0x080045d0:    7738        8w      STRB     r0,[r7,#0x1c]
        0x080045d2:    7fb8        ..      LDRB     r0,[r7,#0x1e]
        0x080045d4:    4328        (C      ORRS     r0,r0,r5
        0x080045d6:    77b8        .w      STRB     r0,[r7,#0x1e]
        0x080045d8:    7808        .x      LDRB     r0,[r1,#0]
        0x080045da:    9a03        ..      LDR      r2,[sp,#0xc]
        0x080045dc:    4310        .C      ORRS     r0,r0,r2
        0x080045de:    7008        .p      STRB     r0,[r1,#0]
        0x080045e0:    7848        Hx      LDRB     r0,[r1,#1]
        0x080045e2:    22fe        ."      MOVS     r2,#0xfe
        0x080045e4:    9203        ..      STR      r2,[sp,#0xc]
        0x080045e6:    4010        .@      ANDS     r0,r0,r2
        0x080045e8:    7048        Hp      STRB     r0,[r1,#1]
        0x080045ea:    7f20         .      LDRB     r0,[r4,#0x1c]
        0x080045ec:    4328        (C      ORRS     r0,r0,r5
        0x080045ee:    7720         w      STRB     r0,[r4,#0x1c]
        0x080045f0:    7f60        `.      LDRB     r0,[r4,#0x1d]
        0x080045f2:    2520         %      MOVS     r5,#0x20
        0x080045f4:    4328        (C      ORRS     r0,r0,r5
        0x080045f6:    7760        `w      STRB     r0,[r4,#0x1d]
        0x080045f8:    7fa0        ..      LDRB     r0,[r4,#0x1e]
        0x080045fa:    9902        ..      LDR      r1,[sp,#8]
        0x080045fc:    4308        .C      ORRS     r0,r0,r1
        0x080045fe:    77a0        .w      STRB     r0,[r4,#0x1e]
        0x08004600:    7f20         .      LDRB     r0,[r4,#0x1c]
        0x08004602:    228f        ."      MOVS     r2,#0x8f
        0x08004604:    4002        .@      ANDS     r2,r2,r0
        0x08004606:    7722        "w      STRB     r2,[r4,#0x1c]
        0x08004608:    7f38        8.      LDRB     r0,[r7,#0x1c]
        0x0800460a:    4308        .C      ORRS     r0,r0,r1
        0x0800460c:    7738        8w      STRB     r0,[r7,#0x1c]
        0x0800460e:    9e04        ..      LDR      r6,[sp,#0x10]
        0x08004610:    4630        0F      MOV      r0,r6
        0x08004612:    f000f9c5    ....    BL       rf_ldo_sdm_en_set ; 0x80049a0
        0x08004616:    7921        !y      LDRB     r1,[r4,#4]
        0x08004618:    2017        .       MOVS     r0,#0x17
        0x0800461a:    4301        .C      ORRS     r1,r1,r0
        0x0800461c:    7121        !q      STRB     r1,[r4,#4]
        0x0800461e:    7b22        "{      LDRB     r2,[r4,#0xc]
        0x08004620:    2103        .!      MOVS     r1,#3
        0x08004622:    430a        .C      ORRS     r2,r2,r1
        0x08004624:    7322        "s      STRB     r2,[r4,#0xc]
        0x08004626:    2e01        ..      CMP      r6,#1
        0x08004628:    d105        ..      BNE      0x8004636 ; radar_rf_pwr_on + 314
        0x0800462a:    7822        "x      LDRB     r2,[r4,#0]
        0x0800462c:    4302        .C      ORRS     r2,r2,r0
        0x0800462e:    7022        "p      STRB     r2,[r4,#0]
        0x08004630:    7a20         z      LDRB     r0,[r4,#8]
        0x08004632:    4308        .C      ORRS     r0,r0,r1
        0x08004634:    7220         r      STRB     r0,[r4,#8]
        0x08004636:    7d60        `}      LDRB     r0,[r4,#0x15]
        0x08004638:    4328        (C      ORRS     r0,r0,r5
        0x0800463a:    7560        `u      STRB     r0,[r4,#0x15]
        0x0800463c:    2001        .       MOVS     r0,#1
        0x0800463e:    f7fdfeb9    ....    BL       delay_us ; 0x80023b4
        0x08004642:    7bb8        .{      LDRB     r0,[r7,#0xe]
        0x08004644:    227f        ."      MOVS     r2,#0x7f
        0x08004646:    4010        .@      ANDS     r0,r0,r2
        0x08004648:    73b8        .s      STRB     r0,[r7,#0xe]
        0x0800464a:    7bf9        .{      LDRB     r1,[r7,#0xf]
        0x0800464c:    20ef        .       MOVS     r0,#0xef
        0x0800464e:    4001        .@      ANDS     r1,r1,r0
        0x08004650:    73f9        .s      STRB     r1,[r7,#0xf]
        0x08004652:    7c39        9|      LDRB     r1,[r7,#0x10]
        0x08004654:    23bd        .#      MOVS     r3,#0xbd
        0x08004656:    400b        .@      ANDS     r3,r3,r1
        0x08004658:    743b        ;t      STRB     r3,[r7,#0x10]
        0x0800465a:    7fbb        ..      LDRB     r3,[r7,#0x1e]
        0x0800465c:    21fd        .!      MOVS     r1,#0xfd
        0x0800465e:    400b        .@      ANDS     r3,r3,r1
        0x08004660:    77bb        .w      STRB     r3,[r7,#0x1e]
        0x08004662:    4d17        .M      LDR      r5,[pc,#92] ; [0x80046c0] = 0x40103041
        0x08004664:    796b        ky      LDRB     r3,[r5,#5]
        0x08004666:    400b        .@      ANDS     r3,r3,r1
        0x08004668:    716b        kq      STRB     r3,[r5,#5]
        0x0800466a:    9b04        ..      LDR      r3,[sp,#0x10]
        0x0800466c:    2b01        .+      CMP      r3,#1
        0x0800466e:    d102        ..      BNE      0x8004676 ; radar_rf_pwr_on + 378
        0x08004670:    7ce3        .|      LDRB     r3,[r4,#0x13]
        0x08004672:    4013        .@      ANDS     r3,r3,r2
        0x08004674:    74e3        .t      STRB     r3,[r4,#0x13]
        0x08004676:    7d22        "}      LDRB     r2,[r4,#0x14]
        0x08004678:    4002        .@      ANDS     r2,r2,r0
        0x0800467a:    7522        "u      STRB     r2,[r4,#0x14]
        0x0800467c:    7da2        .}      LDRB     r2,[r4,#0x16]
        0x0800467e:    9b03        ..      LDR      r3,[sp,#0xc]
        0x08004680:    401a        .@      ANDS     r2,r2,r3
        0x08004682:    75a2        .u      STRB     r2,[r4,#0x16]
        0x08004684:    7c62        b|      LDRB     r2,[r4,#0x11]
        0x08004686:    4002        .@      ANDS     r2,r2,r0
        0x08004688:    7462        bt      STRB     r2,[r4,#0x11]
        0x0800468a:    7822        "x      LDRB     r2,[r4,#0]
        0x0800468c:    4002        .@      ANDS     r2,r2,r0
        0x0800468e:    7022        "p      STRB     r2,[r4,#0]
        0x08004690:    7a22        "z      LDRB     r2,[r4,#8]
        0x08004692:    400a        .@      ANDS     r2,r2,r1
        0x08004694:    7222        "r      STRB     r2,[r4,#8]
        0x08004696:    7ce2        .|      LDRB     r2,[r4,#0x13]
        0x08004698:    4002        .@      ANDS     r2,r2,r0
        0x0800469a:    74e2        .t      STRB     r2,[r4,#0x13]
        0x0800469c:    7922        "y      LDRB     r2,[r4,#4]
        0x0800469e:    4002        .@      ANDS     r2,r2,r0
        0x080046a0:    7122        "q      STRB     r2,[r4,#4]
        0x080046a2:    7b20         {      LDRB     r0,[r4,#0xc]
        0x080046a4:    4008        .@      ANDS     r0,r0,r1
        0x080046a6:    7320         s      STRB     r0,[r4,#0xc]
        0x080046a8:    7d60        `}      LDRB     r0,[r4,#0x15]
        0x080046aa:    21df        .!      MOVS     r1,#0xdf
        0x080046ac:    4001        .@      ANDS     r1,r1,r0
        0x080046ae:    7561        au      STRB     r1,[r4,#0x15]
        0x080046b0:    b005        ..      ADD      sp,sp,#0x14
        0x080046b2:    bdf0        ..      POP      {r4-r7,pc}
    $d.49
    __arm_cp.24_0
        0x080046b4:    2001089c    ...     DCD    536938652
    __arm_cp.24_1
        0x080046b8:    40103450    P4.@    DCD    1074803792
    __arm_cp.24_2
        0x080046bc:    40103020     0.@    DCD    1074802720
    __arm_cp.24_3
        0x080046c0:    40103041    A0.@    DCD    1074802753
    $t.100
    radar_rx_ch_get
        0x080046c4:    2001        .       MOVS     r0,#1
        0x080046c6:    4770        pG      BX       lr
    radar_rx_mxbuf_off
        0x080046c8:    4809        .H      LDR      r0,[pc,#36] ; [0x80046f0] = 0x40103000
        0x080046ca:    7801        .x      LDRB     r1,[r0,#0]
        0x080046cc:    22fd        ."      MOVS     r2,#0xfd
        0x080046ce:    4011        .@      ANDS     r1,r1,r2
        0x080046d0:    7001        .p      STRB     r1,[r0,#0]
        0x080046d2:    7901        .y      LDRB     r1,[r0,#4]
        0x080046d4:    4011        .@      ANDS     r1,r1,r2
        0x080046d6:    7101        .q      STRB     r1,[r0,#4]
        0x080046d8:    4770        pG      BX       lr
        0x080046da:    46c0        .F      MOV      r8,r8
    radar_rx_mxbuf_on
        0x080046dc:    4804        .H      LDR      r0,[pc,#16] ; [0x80046f0] = 0x40103000
        0x080046de:    7801        .x      LDRB     r1,[r0,#0]
        0x080046e0:    2202        ."      MOVS     r2,#2
        0x080046e2:    4311        .C      ORRS     r1,r1,r2
        0x080046e4:    7001        .p      STRB     r1,[r0,#0]
        0x080046e6:    7901        .y      LDRB     r1,[r0,#4]
        0x080046e8:    4311        .C      ORRS     r1,r1,r2
        0x080046ea:    7101        .q      STRB     r1,[r0,#4]
        0x080046ec:    4770        pG      BX       lr
        0x080046ee:    46c0        .F      MOV      r8,r8
    $d.15
    __arm_cp.7_0
        0x080046f0:    40103000    .0.@    DCD    1074802688
    $t.76
    radar_rx_pf_cfg
        0x080046f4:    b5f0        ..      PUSH     {r4-r7,lr}
        0x080046f6:    b083        ..      SUB      sp,sp,#0xc
        0x080046f8:    4926        &I      LDR      r1,[pc,#152] ; [0x8004794] = 0x40103002
        0x080046fa:    2284        ."      MOVS     r2,#0x84
        0x080046fc:    9201        ..      STR      r2,[sp,#4]
        0x080046fe:    70ca        .p      STRB     r2,[r1,#3]
        0x08004700:    7842        Bx      LDRB     r2,[r0,#1]
        0x08004702:    2707        .'      MOVS     r7,#7
        0x08004704:    403a        :@      ANDS     r2,r2,r7
        0x08004706:    7883        .x      LDRB     r3,[r0,#2]
        0x08004708:    075c        \.      LSLS     r4,r3,#29
        0x0800470a:    0ea4        ..      LSRS     r4,r4,#26
        0x0800470c:    18a2        ..      ADDS     r2,r4,r2
        0x0800470e:    9200        ..      STR      r2,[sp,#0]
        0x08004710:    710a        .q      STRB     r2,[r1,#4]
        0x08004712:    2610        .&      MOVS     r6,#0x10
        0x08004714:    714e        Nq      STRB     r6,[r1,#5]
        0x08004716:    7902        .y      LDRB     r2,[r0,#4]
        0x08004718:    9202        ..      STR      r2,[sp,#8]
        0x0800471a:    403a        :@      ANDS     r2,r2,r7
        0x0800471c:    78c4        .x      LDRB     r4,[r0,#3]
        0x0800471e:    0764        d.      LSLS     r4,r4,#29
        0x08004720:    0ea4        ..      LSRS     r4,r4,#26
        0x08004722:    18a2        ..      ADDS     r2,r4,r2
        0x08004724:    72ca        .r      STRB     r2,[r1,#0xb]
        0x08004726:    7984        .y      LDRB     r4,[r0,#6]
        0x08004728:    07e4        ..      LSLS     r4,r4,#31
        0x0800472a:    0ea4        ..      LSRS     r4,r4,#26
        0x0800472c:    3410        .4      ADDS     r4,r4,#0x10
        0x0800472e:    730c        .s      STRB     r4,[r1,#0xc]
        0x08004730:    7945        Ey      LDRB     r5,[r0,#5]
        0x08004732:    403d        =@      ANDS     r5,r5,r7
        0x08004734:    734d        Ms      STRB     r5,[r1,#0xd]
        0x08004736:    7800        .x      LDRB     r0,[r0,#0]
        0x08004738:    2801        .(      CMP      r0,#1
        0x0800473a:    d108        ..      BNE      0x800474e ; radar_rx_pf_cfg + 90
        0x0800473c:    1e48        H.      SUBS     r0,r1,#1
        0x0800473e:    9f01        ..      LDR      r7,[sp,#4]
        0x08004740:    7007        .p      STRB     r7,[r0,#0]
        0x08004742:    9800        ..      LDR      r0,[sp,#0]
        0x08004744:    7008        .p      STRB     r0,[r1,#0]
        0x08004746:    704e        Np      STRB     r6,[r1,#1]
        0x08004748:    71ca        .q      STRB     r2,[r1,#7]
        0x0800474a:    720c        .r      STRB     r4,[r1,#8]
        0x0800474c:    724d        Mr      STRB     r5,[r1,#9]
        0x0800474e:    2b05        .+      CMP      r3,#5
        0x08004750:    d10d        ..      BNE      0x800476e ; radar_rx_pf_cfg + 122
        0x08004752:    7848        Hx      LDRB     r0,[r1,#1]
        0x08004754:    221f        ."      MOVS     r2,#0x1f
        0x08004756:    4310        .C      ORRS     r0,r0,r2
        0x08004758:    7048        Hp      STRB     r0,[r1,#1]
        0x0800475a:    7948        Hy      LDRB     r0,[r1,#5]
        0x0800475c:    4310        .C      ORRS     r0,r0,r2
        0x0800475e:    7148        Hq      STRB     r0,[r1,#5]
        0x08004760:    7808        .x      LDRB     r0,[r1,#0]
        0x08004762:    22c7        ."      MOVS     r2,#0xc7
        0x08004764:    4010        .@      ANDS     r0,r0,r2
        0x08004766:    7008        .p      STRB     r0,[r1,#0]
        0x08004768:    7908        .y      LDRB     r0,[r1,#4]
        0x0800476a:    4010        .@      ANDS     r0,r0,r2
        0x0800476c:    7108        .q      STRB     r0,[r1,#4]
        0x0800476e:    9802        ..      LDR      r0,[sp,#8]
        0x08004770:    2805        .(      CMP      r0,#5
        0x08004772:    d10c        ..      BNE      0x800478e ; radar_rx_pf_cfg + 154
        0x08004774:    7988        .y      LDRB     r0,[r1,#6]
        0x08004776:    22f8        ."      MOVS     r2,#0xf8
        0x08004778:    4310        .C      ORRS     r0,r0,r2
        0x0800477a:    7188        .q      STRB     r0,[r1,#6]
        0x0800477c:    7a88        .z      LDRB     r0,[r1,#0xa]
        0x0800477e:    4310        .C      ORRS     r0,r0,r2
        0x08004780:    7288        .r      STRB     r0,[r1,#0xa]
        0x08004782:    79c8        .y      LDRB     r0,[r1,#7]
        0x08004784:    4010        .@      ANDS     r0,r0,r2
        0x08004786:    71c8        .q      STRB     r0,[r1,#7]
        0x08004788:    7ac8        .z      LDRB     r0,[r1,#0xb]
        0x0800478a:    4010        .@      ANDS     r0,r0,r2
        0x0800478c:    72c8        .r      STRB     r0,[r1,#0xb]
        0x0800478e:    b003        ..      ADD      sp,sp,#0xc
        0x08004790:    bdf0        ..      POP      {r4-r7,pc}
        0x08004792:    46c0        .F      MOV      r8,r8
    $d.77
    __arm_cp.38_0
        0x08004794:    40103002    .0.@    DCD    1074802690
    $t.18
    radar_subframe_num_get
        0x08004798:    4808        .H      LDR      r0,[pc,#32] ; [0x80047bc] = 0x40012008
        0x0800479a:    6800        .h      LDR      r0,[r0,#0]
        0x0800479c:    0080        ..      LSLS     r0,r0,#2
        0x0800479e:    0e80        ..      LSRS     r0,r0,#26
        0x080047a0:    1c40        @.      ADDS     r0,r0,#1
        0x080047a2:    4770        pG      BX       lr
    radar_subframe_num_set
        0x080047a4:    213f        ?!      MOVS     r1,#0x3f
        0x080047a6:    0609        ..      LSLS     r1,r1,#24
        0x080047a8:    4a04        .J      LDR      r2,[pc,#16] ; [0x80047bc] = 0x40012008
        0x080047aa:    6813        .h      LDR      r3,[r2,#0]
        0x080047ac:    438b        .C      BICS     r3,r3,r1
        0x080047ae:    1e40        @.      SUBS     r0,r0,#1
        0x080047b0:    0680        ..      LSLS     r0,r0,#26
        0x080047b2:    0880        ..      LSRS     r0,r0,#2
        0x080047b4:    1818        ..      ADDS     r0,r3,r0
        0x080047b6:    6010        .`      STR      r0,[r2,#0]
        0x080047b8:    4770        pG      BX       lr
        0x080047ba:    46c0        .F      MOV      r8,r8
    $d.21
    __arm_cp.10_0
        0x080047bc:    40012008    . .@    DCD    1073815560
    $t.16
    radar_subframe_profile_config
        0x080047c0:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x080047c2:    4604        .F      MOV      r4,r0
        0x080047c4:    7808        .x      LDRB     r0,[r1,#0]
        0x080047c6:    221f        ."      MOVS     r2,#0x1f
        0x080047c8:    4002        .@      ANDS     r2,r2,r0
        0x080047ca:    7848        Hx      LDRB     r0,[r1,#1]
        0x080047cc:    06c0        ..      LSLS     r0,r0,#27
        0x080047ce:    0d80        ..      LSRS     r0,r0,#22
        0x080047d0:    1880        ..      ADDS     r0,r0,r2
        0x080047d2:    788a        .x      LDRB     r2,[r1,#2]
        0x080047d4:    06d2        ..      LSLS     r2,r2,#27
        0x080047d6:    0c52        R.      LSRS     r2,r2,#17
        0x080047d8:    1880        ..      ADDS     r0,r0,r2
        0x080047da:    78ca        .x      LDRB     r2,[r1,#3]
        0x080047dc:    06d2        ..      LSLS     r2,r2,#27
        0x080047de:    0b12        ..      LSRS     r2,r2,#12
        0x080047e0:    1880        ..      ADDS     r0,r0,r2
        0x080047e2:    888a        ..      LDRH     r2,[r1,#4]
        0x080047e4:    1e52        R.      SUBS     r2,r2,#1
        0x080047e6:    0592        ..      LSLS     r2,r2,#22
        0x080047e8:    0892        ..      LSRS     r2,r2,#2
        0x080047ea:    1880        ..      ADDS     r0,r0,r2
        0x080047ec:    798a        .y      LDRB     r2,[r1,#6]
        0x080047ee:    07d2        ..      LSLS     r2,r2,#31
        0x080047f0:    0852        R.      LSRS     r2,r2,#1
        0x080047f2:    1880        ..      ADDS     r0,r0,r2
        0x080047f4:    79ca        .y      LDRB     r2,[r1,#7]
        0x080047f6:    07d2        ..      LSLS     r2,r2,#31
        0x080047f8:    1880        ..      ADDS     r0,r0,r2
        0x080047fa:    00e2        ..      LSLS     r2,r4,#3
        0x080047fc:    4d1f        .M      LDR      r5,[pc,#124] ; [0x800487c] = 0x40012010
        0x080047fe:    5150        PQ      STR      r0,[r2,r5]
        0x08004800:    1950        P.      ADDS     r0,r2,r5
        0x08004802:    688a        .h      LDR      r2,[r1,#8]
        0x08004804:    6042        B`      STR      r2,[r0,#4]
        0x08004806:    68c8        .h      LDR      r0,[r1,#0xc]
        0x08004808:    220d        ."      MOVS     r2,#0xd
        0x0800480a:    2100        .!      MOVS     r1,#0
        0x0800480c:    460b        .F      MOV      r3,r1
        0x0800480e:    f7fbfd93    ....    BL       __aeabi_lmul ; 0x8000338
        0x08004812:    06c9        ..      LSLS     r1,r1,#27
        0x08004814:    0940        @.      LSRS     r0,r0,#5
        0x08004816:    1840        @.      ADDS     r0,r0,r1
        0x08004818:    1d40        @.      ADDS     r0,r0,#5
        0x0800481a:    210a        .!      MOVS     r1,#0xa
        0x0800481c:    f7fbffba    ....    BL       __aeabi_uidiv ; 0x8000794
        0x08004820:    2101        .!      MOVS     r1,#1
        0x08004822:    4021        !@      ANDS     r1,r1,r4
        0x08004824:    d000        ..      BEQ      0x8004828 ; radar_subframe_profile_config + 104
        0x08004826:    0400        ..      LSLS     r0,r0,#16
        0x08004828:    2900        .)      CMP      r1,#0
        0x0800482a:    d001        ..      BEQ      0x8004830 ; radar_subframe_profile_config + 112
        0x0800482c:    4906        .I      LDR      r1,[pc,#24] ; [0x8004848] = 0xffff
        0x0800482e:    e000        ..      B        0x8004832 ; radar_subframe_profile_config + 114
        0x08004830:    4904        .I      LDR      r1,[pc,#16] ; [0x8004844] = 0xffff0000
        0x08004832:    0862        b.      LSRS     r2,r4,#1
        0x08004834:    0092        ..      LSLS     r2,r2,#2
        0x08004836:    1952        R.      ADDS     r2,r2,r5
        0x08004838:    6c13        .l      LDR      r3,[r2,#0x40]
        0x0800483a:    400b        .@      ANDS     r3,r3,r1
        0x0800483c:    4303        .C      ORRS     r3,r3,r0
        0x0800483e:    6413        .d      STR      r3,[r2,#0x40]
        0x08004840:    bdb0        ..      POP      {r4,r5,r7,pc}
        0x08004842:    46c0        .F      MOV      r8,r8
    $d.17
    __arm_cp.8_1
        0x08004844:    ffff0000    ....    DCD    4294901760
    __arm_cp.8_2
        0x08004848:    0000ffff    ....    DCD    65535
    $t.14
    radar_subframe_repeat_times_get
        0x0800484c:    00c0        ..      LSLS     r0,r0,#3
        0x0800484e:    490b        .I      LDR      r1,[pc,#44] ; [0x800487c] = 0x40012010
        0x08004850:    5840        @X      LDR      r0,[r0,r1]
        0x08004852:    0080        ..      LSLS     r0,r0,#2
        0x08004854:    0d80        ..      LSRS     r0,r0,#22
        0x08004856:    1c40        @.      ADDS     r0,r0,#1
        0x08004858:    4770        pG      BX       lr
        0x0800485a:    46c0        .F      MOV      r8,r8
    radar_subframe_repeat_times_set
        0x0800485c:    b510        ..      PUSH     {r4,lr}
        0x0800485e:    00c0        ..      LSLS     r0,r0,#3
        0x08004860:    4a06        .J      LDR      r2,[pc,#24] ; [0x800487c] = 0x40012010
        0x08004862:    5883        .X      LDR      r3,[r0,r2]
        0x08004864:    4c06        .L      LDR      r4,[pc,#24] ; [0x8004880] = 0xc00fffff
        0x08004866:    401c        .@      ANDS     r4,r4,r3
        0x08004868:    5084        .P      STR      r4,[r0,r2]
        0x0800486a:    0509        ..      LSLS     r1,r1,#20
        0x0800486c:    4b05        .K      LDR      r3,[pc,#20] ; [0x8004884] = 0x3ff00000
        0x0800486e:    18c9        ..      ADDS     r1,r1,r3
        0x08004870:    4019        .@      ANDS     r1,r1,r3
        0x08004872:    5883        .X      LDR      r3,[r0,r2]
        0x08004874:    430b        .C      ORRS     r3,r3,r1
        0x08004876:    5083        .P      STR      r3,[r0,r2]
        0x08004878:    bd10        ..      POP      {r4,pc}
        0x0800487a:    46c0        .F      MOV      r8,r8
    $d.13
    __arm_cp.6_0
        0x0800487c:    40012010    . .@    DCD    1073815568
    __arm_cp.6_1
        0x08004880:    c00fffff    ....    DCD    3222274047
    __arm_cp.6_2
        0x08004884:    3ff00000    ...?    DCD    1072693248
    $t.4
    radar_tx_bpm_ctrl_get
        0x08004888:    0080        ..      LSLS     r0,r0,#2
        0x0800488a:    492f        /I      LDR      r1,[pc,#188] ; [0x8004948] = 0x40012900
        0x0800488c:    5840        @X      LDR      r0,[r0,r1]
        0x0800488e:    0380        ..      LSLS     r0,r0,#14
        0x08004890:    0f80        ..      LSRS     r0,r0,#30
        0x08004892:    4770        pG      BX       lr
    radar_tx_bpm_ctrl_set
        0x08004894:    b510        ..      PUSH     {r4,lr}
        0x08004896:    0080        ..      LSLS     r0,r0,#2
        0x08004898:    4a2b        +J      LDR      r2,[pc,#172] ; [0x8004948] = 0x40012900
        0x0800489a:    5883        .X      LDR      r3,[r0,r2]
        0x0800489c:    2403        .$      MOVS     r4,#3
        0x0800489e:    0424        $.      LSLS     r4,r4,#16
        0x080048a0:    43a3        .C      BICS     r3,r3,r4
        0x080048a2:    5083        .P      STR      r3,[r0,r2]
        0x080048a4:    5883        .X      LDR      r3,[r0,r2]
        0x080048a6:    0789        ..      LSLS     r1,r1,#30
        0x080048a8:    0b89        ..      LSRS     r1,r1,#14
        0x080048aa:    4319        .C      ORRS     r1,r1,r3
        0x080048ac:    5081        .P      STR      r1,[r0,r2]
        0x080048ae:    bd10        ..      POP      {r4,pc}
    radar_tx_pa_off
        0x080048b0:    4810        .H      LDR      r0,[pc,#64] ; [0x80048f4] = 0x40103016
        0x080048b2:    7801        .x      LDRB     r1,[r0,#0]
        0x080048b4:    22ef        ."      MOVS     r2,#0xef
        0x080048b6:    400a        .@      ANDS     r2,r2,r1
        0x080048b8:    7002        .p      STRB     r2,[r0,#0]
        0x080048ba:    7841        Ax      LDRB     r1,[r0,#1]
        0x080048bc:    22df        ."      MOVS     r2,#0xdf
        0x080048be:    4011        .@      ANDS     r1,r1,r2
        0x080048c0:    7041        Ap      STRB     r1,[r0,#1]
        0x080048c2:    7881        .x      LDRB     r1,[r0,#2]
        0x080048c4:    4011        .@      ANDS     r1,r1,r2
        0x080048c6:    7081        .p      STRB     r1,[r0,#2]
        0x080048c8:    7801        .x      LDRB     r1,[r0,#0]
        0x080048ca:    2220         "      MOVS     r2,#0x20
        0x080048cc:    430a        .C      ORRS     r2,r2,r1
        0x080048ce:    7002        .p      STRB     r2,[r0,#0]
        0x080048d0:    7841        Ax      LDRB     r1,[r0,#1]
        0x080048d2:    2240        @"      MOVS     r2,#0x40
        0x080048d4:    4311        .C      ORRS     r1,r1,r2
        0x080048d6:    7041        Ap      STRB     r1,[r0,#1]
        0x080048d8:    7881        .x      LDRB     r1,[r0,#2]
        0x080048da:    4311        .C      ORRS     r1,r1,r2
        0x080048dc:    7081        .p      STRB     r1,[r0,#2]
        0x080048de:    1e41        A.      SUBS     r1,r0,#1
        0x080048e0:    780a        .x      LDRB     r2,[r1,#0]
        0x080048e2:    237f        .#      MOVS     r3,#0x7f
        0x080048e4:    4013        .@      ANDS     r3,r3,r2
        0x080048e6:    700b        .p      STRB     r3,[r1,#0]
        0x080048e8:    7801        .x      LDRB     r1,[r0,#0]
        0x080048ea:    22fe        ."      MOVS     r2,#0xfe
        0x080048ec:    400a        .@      ANDS     r2,r2,r1
        0x080048ee:    7002        .p      STRB     r2,[r0,#0]
        0x080048f0:    4770        pG      BX       lr
        0x080048f2:    46c0        .F      MOV      r8,r8
    $d.9
    __arm_cp.4_0
        0x080048f4:    40103016    .0.@    DCD    1074802710
    $t.6
    radar_tx_pa_on
        0x080048f8:    480a        .H      LDR      r0,[pc,#40] ; [0x8004924] = 0x40103015
        0x080048fa:    7841        Ax      LDRB     r1,[r0,#1]
        0x080048fc:    22df        ."      MOVS     r2,#0xdf
        0x080048fe:    400a        .@      ANDS     r2,r2,r1
        0x08004900:    7042        Bp      STRB     r2,[r0,#1]
        0x08004902:    7881        .x      LDRB     r1,[r0,#2]
        0x08004904:    22bf        ."      MOVS     r2,#0xbf
        0x08004906:    4011        .@      ANDS     r1,r1,r2
        0x08004908:    7081        .p      STRB     r1,[r0,#2]
        0x0800490a:    78c1        .x      LDRB     r1,[r0,#3]
        0x0800490c:    4011        .@      ANDS     r1,r1,r2
        0x0800490e:    70c1        .p      STRB     r1,[r0,#3]
        0x08004910:    7801        .x      LDRB     r1,[r0,#0]
        0x08004912:    2280        ."      MOVS     r2,#0x80
        0x08004914:    430a        .C      ORRS     r2,r2,r1
        0x08004916:    7002        .p      STRB     r2,[r0,#0]
        0x08004918:    7841        Ax      LDRB     r1,[r0,#1]
        0x0800491a:    2201        ."      MOVS     r2,#1
        0x0800491c:    430a        .C      ORRS     r2,r2,r1
        0x0800491e:    7042        Bp      STRB     r2,[r0,#1]
        0x08004920:    4770        pG      BX       lr
        0x08004922:    46c0        .F      MOV      r8,r8
    $d.7
    __arm_cp.3_0
        0x08004924:    40103015    .0.@    DCD    1074802709
    $t.2
    radar_tx_profile_config
        0x08004928:    680a        .h      LDR      r2,[r1,#0]
        0x0800492a:    1e52        R.      SUBS     r2,r2,#1
        0x0800492c:    b292        ..      UXTH     r2,r2
        0x0800492e:    794b        Ky      LDRB     r3,[r1,#5]
        0x08004930:    07db        ..      LSLS     r3,r3,#31
        0x08004932:    0b5b        [.      LSRS     r3,r3,#13
        0x08004934:    189a        ..      ADDS     r2,r3,r2
        0x08004936:    7909        .y      LDRB     r1,[r1,#4]
        0x08004938:    0789        ..      LSLS     r1,r1,#30
        0x0800493a:    0b89        ..      LSRS     r1,r1,#14
        0x0800493c:    1851        Q.      ADDS     r1,r2,r1
        0x0800493e:    0080        ..      LSLS     r0,r0,#2
        0x08004940:    4a01        .J      LDR      r2,[pc,#4] ; [0x8004948] = 0x40012900
        0x08004942:    5081        .P      STR      r1,[r0,r2]
        0x08004944:    4770        pG      BX       lr
        0x08004946:    46c0        .F      MOV      r8,r8
    $d.3
    __arm_cp.1_0
        0x08004948:    40012900    .).@    DCD    1073817856
    $t.44
    radar_ulp_enter
        0x0800494c:    b580        ..      PUSH     {r7,lr}
        0x0800494e:    4803        .H      LDR      r0,[pc,#12] ; [0x800495c] = 0x2001089c
        0x08004950:    7800        .x      LDRB     r0,[r0,#0]
        0x08004952:    f7fff8b3    ....    BL       radar_deinit ; 0x8003abc
        0x08004956:    f7ffffab    ....    BL       radar_tx_pa_off ; 0x80048b0
        0x0800495a:    bd80        ..      POP      {r7,pc}
    $d.45
    __arm_cp.22_0
        0x0800495c:    2001089c    ...     DCD    536938652
    $t.42
    radar_ulp_init
        0x08004960:    4801        .H      LDR      r0,[pc,#4] ; [0x8004968] = 0x20010898
        0x08004962:    4902        .I      LDR      r1,[pc,#8] ; [0x800496c] = 0x800494d
        0x08004964:    6001        .`      STR      r1,[r0,#0]
        0x08004966:    4770        pG      BX       lr
    $d.43
    __arm_cp.21_0
        0x08004968:    20010898    ...     DCD    536938648
    __arm_cp.21_1
        0x0800496c:    0800494d    MI..    DCD    134236493
    $t.64
    rf_ldo_sdm_en_clear
        0x08004970:    491e        .I      LDR      r1,[pc,#120] ; [0x80049ec] = 0x40103010
        0x08004972:    2800        .(      CMP      r0,#0
        0x08004974:    d007        ..      BEQ      0x8004986 ; rf_ldo_sdm_en_clear + 22
        0x08004976:    78c8        .x      LDRB     r0,[r1,#3]
        0x08004978:    22bf        ."      MOVS     r2,#0xbf
        0x0800497a:    4002        .@      ANDS     r2,r2,r0
        0x0800497c:    70ca        .p      STRB     r2,[r1,#3]
        0x0800497e:    7808        .x      LDRB     r0,[r1,#0]
        0x08004980:    22ef        ."      MOVS     r2,#0xef
        0x08004982:    4002        .@      ANDS     r2,r2,r0
        0x08004984:    700a        .p      STRB     r2,[r1,#0]
        0x08004986:    7908        .y      LDRB     r0,[r1,#4]
        0x08004988:    22f7        ."      MOVS     r2,#0xf7
        0x0800498a:    4002        .@      ANDS     r2,r2,r0
        0x0800498c:    710a        .q      STRB     r2,[r1,#4]
        0x0800498e:    7888        .x      LDRB     r0,[r1,#2]
        0x08004990:    22ef        ."      MOVS     r2,#0xef
        0x08004992:    4002        .@      ANDS     r2,r2,r0
        0x08004994:    708a        .p      STRB     r2,[r1,#2]
        0x08004996:    7948        Hy      LDRB     r0,[r1,#5]
        0x08004998:    227f        ."      MOVS     r2,#0x7f
        0x0800499a:    4002        .@      ANDS     r2,r2,r0
        0x0800499c:    714a        Jq      STRB     r2,[r1,#5]
        0x0800499e:    4770        pG      BX       lr
    rf_ldo_sdm_en_set
        0x080049a0:    4912        .I      LDR      r1,[pc,#72] ; [0x80049ec] = 0x40103010
        0x080049a2:    78ca        .x      LDRB     r2,[r1,#3]
        0x080049a4:    2800        .(      CMP      r0,#0
        0x080049a6:    d009        ..      BEQ      0x80049bc ; rf_ldo_sdm_en_set + 28
        0x080049a8:    20c0        .       MOVS     r0,#0xc0
        0x080049aa:    4302        .C      ORRS     r2,r2,r0
        0x080049ac:    70ca        .p      STRB     r2,[r1,#3]
        0x080049ae:    7808        .x      LDRB     r0,[r1,#0]
        0x080049b0:    2210        ."      MOVS     r2,#0x10
        0x080049b2:    4310        .C      ORRS     r0,r0,r2
        0x080049b4:    7008        .p      STRB     r0,[r1,#0]
        0x080049b6:    7848        Hx      LDRB     r0,[r1,#1]
        0x080049b8:    4310        .C      ORRS     r0,r0,r2
        0x080049ba:    e009        ..      B        0x80049d0 ; rf_ldo_sdm_en_set + 48
        0x080049bc:    203f        ?       MOVS     r0,#0x3f
        0x080049be:    4002        .@      ANDS     r2,r2,r0
        0x080049c0:    70ca        .p      STRB     r2,[r1,#3]
        0x080049c2:    7808        .x      LDRB     r0,[r1,#0]
        0x080049c4:    22ef        ."      MOVS     r2,#0xef
        0x080049c6:    4002        .@      ANDS     r2,r2,r0
        0x080049c8:    700a        .p      STRB     r2,[r1,#0]
        0x080049ca:    7848        Hx      LDRB     r0,[r1,#1]
        0x080049cc:    2210        ."      MOVS     r2,#0x10
        0x080049ce:    4390        .C      BICS     r0,r0,r2
        0x080049d0:    7048        Hp      STRB     r0,[r1,#1]
        0x080049d2:    7908        .y      LDRB     r0,[r1,#4]
        0x080049d4:    2218        ."      MOVS     r2,#0x18
        0x080049d6:    4302        .C      ORRS     r2,r2,r0
        0x080049d8:    710a        .q      STRB     r2,[r1,#4]
        0x080049da:    7888        .x      LDRB     r0,[r1,#2]
        0x080049dc:    2210        ."      MOVS     r2,#0x10
        0x080049de:    4310        .C      ORRS     r0,r0,r2
        0x080049e0:    7088        .p      STRB     r0,[r1,#2]
        0x080049e2:    78c8        .x      LDRB     r0,[r1,#3]
        0x080049e4:    4310        .C      ORRS     r0,r0,r2
        0x080049e6:    70c8        .p      STRB     r0,[r1,#3]
        0x080049e8:    4770        pG      BX       lr
        0x080049ea:    46c0        .F      MOV      r8,r8
    $d.63
    __arm_cp.31_0
        0x080049ec:    40103010    .0.@    DCD    1074802704
    $t.0
    set_log_level
        0x080049f0:    4901        .I      LDR      r1,[pc,#4] ; [0x80049f8] = 0x20010624
        0x080049f2:    7008        .p      STRB     r0,[r1,#0]
        0x080049f4:    4770        pG      BX       lr
        0x080049f6:    46c0        .F      MOV      r8,r8
    $d.1
    __arm_cp.0_0
        0x080049f8:    20010624    $..     DCD    536938020
    $t.20
    spi_flash_init
        0x080049fc:    b580        ..      PUSH     {r7,lr}
        0x080049fe:    4803        .H      LDR      r0,[pc,#12] ; [0x8004a0c] = 0x20010648
        0x08004a00:    f000f818    ....    BL       spifls_host_init ; 0x8004a34
        0x08004a04:    f000fd48    ..H.    BL       $Ven$TT$L$$spifls_get_flash_uid ; 0x8005498
        0x08004a08:    2000        .       MOVS     r0,#0
        0x08004a0a:    bd80        ..      POP      {r7,pc}
    $d.21
    __arm_cp.13_0
        0x08004a0c:    20010648    H..     DCD    536938056
    $t.11
    spifls_host_clear_fifo_data
        0x08004a10:    2001        .       MOVS     r0,#1
        0x08004a12:    4770        pG      BX       lr
    spifls_host_get_rx_data
        0x08004a14:    b510        ..      PUSH     {r4,lr}
        0x08004a16:    2900        .)      CMP      r1,#0
        0x08004a18:    d009        ..      BEQ      0x8004a2e ; spifls_host_get_rx_data + 26
        0x08004a1a:    2200        ."      MOVS     r2,#0
        0x08004a1c:    4b1d        .K      LDR      r3,[pc,#116] ; [0x8004a94] = 0x4010800c
        0x08004a1e:    681c        .h      LDR      r4,[r3,#0]
        0x08004a20:    0724        $.      LSLS     r4,r4,#28
        0x08004a22:    d4fc        ..      BMI      0x8004a1e ; spifls_host_get_rx_data + 10
        0x08004a24:    685c        \h      LDR      r4,[r3,#4]
        0x08004a26:    5484        .T      STRB     r4,[r0,r2]
        0x08004a28:    1c52        R.      ADDS     r2,r2,#1
        0x08004a2a:    428a        .B      CMP      r2,r1
        0x08004a2c:    d1f7        ..      BNE      0x8004a1e ; spifls_host_get_rx_data + 10
        0x08004a2e:    4608        .F      MOV      r0,r1
        0x08004a30:    bd10        ..      POP      {r4,pc}
        0x08004a32:    46c0        .F      MOV      r8,r8
    spifls_host_init
        0x08004a34:    b510        ..      PUSH     {r4,lr}
        0x08004a36:    7842        Bx      LDRB     r2,[r0,#1]
        0x08004a38:    1e93        ..      SUBS     r3,r2,#2
        0x08004a3a:    4259        YB      RSBS     r1,r3,#0
        0x08004a3c:    4159        YA      ADCS     r1,r1,r3
        0x08004a3e:    2a01        .*      CMP      r2,#1
        0x08004a40:    d100        ..      BNE      0x8004a44 ; spifls_host_init + 16
        0x08004a42:    2108        .!      MOVS     r1,#8
        0x08004a44:    7802        .x      LDRB     r2,[r0,#0]
        0x08004a46:    2a02        .*      CMP      r2,#2
        0x08004a48:    d102        ..      BNE      0x8004a50 ; spifls_host_init + 28
        0x08004a4a:    2201        ."      MOVS     r2,#1
        0x08004a4c:    0412        ..      LSLS     r2,r2,#16
        0x08004a4e:    1889        ..      ADDS     r1,r1,r2
        0x08004a50:    7882        .x      LDRB     r2,[r0,#2]
        0x08004a52:    0212        ..      LSLS     r2,r2,#8
        0x08004a54:    1889        ..      ADDS     r1,r1,r2
        0x08004a56:    78c2        .x      LDRB     r2,[r0,#3]
        0x08004a58:    0752        R.      LSLS     r2,r2,#29
        0x08004a5a:    0e52        R.      LSRS     r2,r2,#25
        0x08004a5c:    1889        ..      ADDS     r1,r1,r2
        0x08004a5e:    7902        .y      LDRB     r2,[r0,#4]
        0x08004a60:    2a00        .*      CMP      r2,#0
        0x08004a62:    d000        ..      BEQ      0x8004a66 ; spifls_host_init + 50
        0x08004a64:    3180        .1      ADDS     r1,r1,#0x80
        0x08004a66:    7982        .y      LDRB     r2,[r0,#6]
        0x08004a68:    7943        Cy      LDRB     r3,[r0,#5]
        0x08004a6a:    480a        .H      LDR      r0,[pc,#40] ; [0x8004a94] = 0x4010800c
        0x08004a6c:    6804        .h      LDR      r4,[r0,#0]
        0x08004a6e:    07e4        ..      LSLS     r4,r4,#31
        0x08004a70:    d1fc        ..      BNE      0x8004a6c ; spifls_host_init + 56
        0x08004a72:    2b00        .+      CMP      r3,#0
        0x08004a74:    d001        ..      BEQ      0x8004a7a ; spifls_host_init + 70
        0x08004a76:    2304        .#      MOVS     r3,#4
        0x08004a78:    4319        .C      ORRS     r1,r1,r3
        0x08004a7a:    2a00        .*      CMP      r2,#0
        0x08004a7c:    d001        ..      BEQ      0x8004a82 ; spifls_host_init + 78
        0x08004a7e:    2202        ."      MOVS     r2,#2
        0x08004a80:    4311        .C      ORRS     r1,r1,r2
        0x08004a82:    6081        .`      STR      r1,[r0,#8]
        0x08004a84:    2001        .       MOVS     r0,#1
        0x08004a86:    bd10        ..      POP      {r4,pc}
    spifls_host_read_disable
        0x08004a88:    4802        .H      LDR      r0,[pc,#8] ; [0x8004a94] = 0x4010800c
        0x08004a8a:    6801        .h      LDR      r1,[r0,#0]
        0x08004a8c:    0709        ..      LSLS     r1,r1,#28
        0x08004a8e:    d5fc        ..      BPL      0x8004a8a ; spifls_host_read_disable + 2
        0x08004a90:    4770        pG      BX       lr
        0x08004a92:    46c0        .F      MOV      r8,r8
    $d.5
    __arm_cp.2_0
        0x08004a94:    4010800c    ...@    DCD    1074823180
    $t.6
    spifls_host_read_enable
        0x08004a98:    4770        pG      BX       lr
        0x08004a9a:    0000        ..      MOVS     r0,r0
    spifls_host_send_cmd
        0x08004a9c:    b570        p.      PUSH     {r4-r6,lr}
        0x08004a9e:    4c15        .L      LDR      r4,[pc,#84] ; [0x8004af4] = 0x40108000
        0x08004aa0:    2b00        .+      CMP      r3,#0
        0x08004aa2:    d009        ..      BEQ      0x8004ab8 ; spifls_host_send_cmd + 28
        0x08004aa4:    68e5        .h      LDR      r5,[r4,#0xc]
        0x08004aa6:    07ed        ..      LSLS     r5,r5,#31
        0x08004aa8:    d1fc        ..      BNE      0x8004aa4 ; spifls_host_send_cmd + 8
        0x08004aaa:    6865        eh      LDR      r5,[r4,#4]
        0x08004aac:    4e12        .N      LDR      r6,[pc,#72] ; [0x8004af8] = 0xfffe00ff
        0x08004aae:    402e        .@      ANDS     r6,r6,r5
        0x08004ab0:    05db        ..      LSLS     r3,r3,#23
        0x08004ab2:    0bdb        ..      LSRS     r3,r3,#15
        0x08004ab4:    18f3        ..      ADDS     r3,r6,r3
        0x08004ab6:    6063        c`      STR      r3,[r4,#4]
        0x08004ab8:    2a03        .*      CMP      r2,#3
        0x08004aba:    d80e        ..      BHI      0x8004ada ; spifls_host_send_cmd + 62
        0x08004abc:    0092        ..      LSLS     r2,r2,#2
        0x08004abe:    a301        ..      ADR      r3,{pc}+6 ; 0x8004ac4
        0x08004ac0:    589a        .X      LDR      r2,[r3,r2]
        0x08004ac2:    4697        .F      MOV      pc,r2
    $d.13
        0x08004ac4:    08004ad5    .J..    DCD    134236885
        0x08004ac8:    08004adf    .J..    DCD    134236895
        0x08004acc:    08004ae3    .J..    DCD    134236899
        0x08004ad0:    08004adb    .J..    DCD    134236891
    $t.14
        0x08004ad4:    0209        ..      LSLS     r1,r1,#8
        0x08004ad6:    1808        ..      ADDS     r0,r1,r0
        0x08004ad8:    e007        ..      B        0x8004aea ; spifls_host_send_cmd + 78
        0x08004ada:    0200        ..      LSLS     r0,r0,#8
        0x08004adc:    e005        ..      B        0x8004aea ; spifls_host_send_cmd + 78
        0x08004ade:    2101        .!      MOVS     r1,#1
        0x08004ae0:    e000        ..      B        0x8004ae4 ; spifls_host_send_cmd + 72
        0x08004ae2:    2103        .!      MOVS     r1,#3
        0x08004ae4:    0409        ..      LSLS     r1,r1,#16
        0x08004ae6:    0200        ..      LSLS     r0,r0,#8
        0x08004ae8:    1840        @.      ADDS     r0,r0,r1
        0x08004aea:    68e1        .h      LDR      r1,[r4,#0xc]
        0x08004aec:    07c9        ..      LSLS     r1,r1,#31
        0x08004aee:    d1fc        ..      BNE      0x8004aea ; spifls_host_send_cmd + 78
        0x08004af0:    6020         `      STR      r0,[r4,#0]
        0x08004af2:    bd70        p.      POP      {r4-r6,pc}
    $d.15
    __arm_cp.7_0
        0x08004af4:    40108000    ...@    DCD    1074823168
    __arm_cp.7_1
        0x08004af8:    fffe00ff    ....    DCD    4294836479
    $t.7
    spifls_host_send_tx_fifo_data
        0x08004afc:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08004afe:    4c0d        .L      LDR      r4,[pc,#52] ; [0x8004b34] = 0x40108008
        0x08004b00:    6863        ch      LDR      r3,[r4,#4]
        0x08004b02:    07db        ..      LSLS     r3,r3,#31
        0x08004b04:    d1fc        ..      BNE      0x8004b00 ; spifls_host_send_tx_fifo_data + 4
        0x08004b06:    2501        .%      MOVS     r5,#1
        0x08004b08:    2900        .)      CMP      r1,#0
        0x08004b0a:    462b        +F      MOV      r3,r5
        0x08004b0c:    d00f        ..      BEQ      0x8004b2e ; spifls_host_send_tx_fifo_data + 50
        0x08004b0e:    462b        +F      MOV      r3,r5
        0x08004b10:    7806        .x      LDRB     r6,[r0,#0]
        0x08004b12:    6867        gh      LDR      r7,[r4,#4]
        0x08004b14:    077f        ..      LSLS     r7,r7,#29
        0x08004b16:    d406        ..      BMI      0x8004b26 ; spifls_host_send_tx_fifo_data + 42
        0x08004b18:    2a00        .*      CMP      r2,#0
        0x08004b1a:    d002        ..      BEQ      0x8004b22 ; spifls_host_send_tx_fifo_data + 38
        0x08004b1c:    2701        .'      MOVS     r7,#1
        0x08004b1e:    023f        ?.      LSLS     r7,r7,#8
        0x08004b20:    19f6        ..      ADDS     r6,r6,r7
        0x08004b22:    6026        &`      STR      r6,[r4,#0]
        0x08004b24:    e000        ..      B        0x8004b28 ; spifls_host_send_tx_fifo_data + 44
        0x08004b26:    2300        .#      MOVS     r3,#0
        0x08004b28:    1c40        @.      ADDS     r0,r0,#1
        0x08004b2a:    1e49        I.      SUBS     r1,r1,#1
        0x08004b2c:    d1f0        ..      BNE      0x8004b10 ; spifls_host_send_tx_fifo_data + 20
        0x08004b2e:    402b        +@      ANDS     r3,r3,r5
        0x08004b30:    4618        .F      MOV      r0,r3
        0x08004b32:    bdf0        ..      POP      {r4-r7,pc}
    $d.8
    __arm_cp.4_0
        0x08004b34:    40108008    ...@    DCD    1074823176
    $t.12
    sprintf_out
        0x08004b38:    684a        Jh      LDR      r2,[r1,#4]
        0x08004b3a:    2a02        .*      CMP      r2,#2
        0x08004b3c:    db07        ..      BLT      0x8004b4e ; sprintf_out + 22
        0x08004b3e:    680a        .h      LDR      r2,[r1,#0]
        0x08004b40:    7010        .p      STRB     r0,[r2,#0]
        0x08004b42:    6808        .h      LDR      r0,[r1,#0]
        0x08004b44:    1c40        @.      ADDS     r0,r0,#1
        0x08004b46:    6008        .`      STR      r0,[r1,#0]
        0x08004b48:    6848        Hh      LDR      r0,[r1,#4]
        0x08004b4a:    1e40        @.      SUBS     r0,r0,#1
        0x08004b4c:    6048        H`      STR      r0,[r1,#4]
        0x08004b4e:    2000        .       MOVS     r0,#0
        0x08004b50:    4770        pG      BX       lr
        0x08004b52:    0000        ..      MOVS     r0,r0
    sys_clk_enable_dualtimer
        0x08004b54:    4819        .H      LDR      r0,[pc,#100] ; [0x8004bbc] = 0x40105020
        0x08004b56:    6801        .h      LDR      r1,[r0,#0]
        0x08004b58:    2220         "      MOVS     r2,#0x20
        0x08004b5a:    4311        .C      ORRS     r1,r1,r2
        0x08004b5c:    6001        .`      STR      r1,[r0,#0]
        0x08004b5e:    6881        .h      LDR      r1,[r0,#8]
        0x08004b60:    4311        .C      ORRS     r1,r1,r2
        0x08004b62:    6081        .`      STR      r1,[r0,#8]
        0x08004b64:    4770        pG      BX       lr
        0x08004b66:    46c0        .F      MOV      r8,r8
    sys_clk_enable_radar
        0x08004b68:    2001        .       MOVS     r0,#1
        0x08004b6a:    0200        ..      LSLS     r0,r0,#8
        0x08004b6c:    4903        .I      LDR      r1,[pc,#12] ; [0x8004b7c] = 0x4010501c
        0x08004b6e:    680a        .h      LDR      r2,[r1,#0]
        0x08004b70:    4302        .C      ORRS     r2,r2,r0
        0x08004b72:    600a        .`      STR      r2,[r1,#0]
        0x08004b74:    688a        .h      LDR      r2,[r1,#8]
        0x08004b76:    4302        .C      ORRS     r2,r2,r0
        0x08004b78:    608a        .`      STR      r2,[r1,#8]
        0x08004b7a:    4770        pG      BX       lr
    $d.25
    __arm_cp.13_0
        0x08004b7c:    4010501c    .P.@    DCD    1074810908
    $t.56
    sys_clk_enable_uart0
        0x08004b80:    480e        .H      LDR      r0,[pc,#56] ; [0x8004bbc] = 0x40105020
        0x08004b82:    6801        .h      LDR      r1,[r0,#0]
        0x08004b84:    2240        @"      MOVS     r2,#0x40
        0x08004b86:    4311        .C      ORRS     r1,r1,r2
        0x08004b88:    6001        .`      STR      r1,[r0,#0]
        0x08004b8a:    6881        .h      LDR      r1,[r0,#8]
        0x08004b8c:    4311        .C      ORRS     r1,r1,r2
        0x08004b8e:    6081        .`      STR      r1,[r0,#8]
        0x08004b90:    4770        pG      BX       lr
        0x08004b92:    46c0        .F      MOV      r8,r8
    sys_clk_enable_uart1
        0x08004b94:    4809        .H      LDR      r0,[pc,#36] ; [0x8004bbc] = 0x40105020
        0x08004b96:    6801        .h      LDR      r1,[r0,#0]
        0x08004b98:    2280        ."      MOVS     r2,#0x80
        0x08004b9a:    4311        .C      ORRS     r1,r1,r2
        0x08004b9c:    6001        .`      STR      r1,[r0,#0]
        0x08004b9e:    6881        .h      LDR      r1,[r0,#8]
        0x08004ba0:    4311        .C      ORRS     r1,r1,r2
        0x08004ba2:    6081        .`      STR      r1,[r0,#8]
        0x08004ba4:    4770        pG      BX       lr
        0x08004ba6:    46c0        .F      MOV      r8,r8
    sys_clk_enable_uart2
        0x08004ba8:    2001        .       MOVS     r0,#1
        0x08004baa:    0200        ..      LSLS     r0,r0,#8
        0x08004bac:    4903        .I      LDR      r1,[pc,#12] ; [0x8004bbc] = 0x40105020
        0x08004bae:    680a        .h      LDR      r2,[r1,#0]
        0x08004bb0:    4302        .C      ORRS     r2,r2,r0
        0x08004bb2:    600a        .`      STR      r2,[r1,#0]
        0x08004bb4:    688a        .h      LDR      r2,[r1,#8]
        0x08004bb6:    4302        .C      ORRS     r2,r2,r0
        0x08004bb8:    608a        .`      STR      r2,[r1,#8]
        0x08004bba:    4770        pG      BX       lr
    $d.65
    __arm_cp.33_0
        0x08004bbc:    40105020     P.@    DCD    1074810912
    $t.20
    sys_clk_sdm_inv_set
        0x08004bc0:    4904        .I      LDR      r1,[pc,#16] ; [0x8004bd4] = 0x40105004
        0x08004bc2:    680a        .h      LDR      r2,[r1,#0]
        0x08004bc4:    2308        .#      MOVS     r3,#8
        0x08004bc6:    439a        .C      BICS     r2,r2,r3
        0x08004bc8:    07c0        ..      LSLS     r0,r0,#31
        0x08004bca:    0f00        ..      LSRS     r0,r0,#28
        0x08004bcc:    1810        ..      ADDS     r0,r2,r0
        0x08004bce:    6008        .`      STR      r0,[r1,#0]
        0x08004bd0:    4770        pG      BX       lr
        0x08004bd2:    46c0        .F      MOV      r8,r8
    $d.21
    __arm_cp.11_0
        0x08004bd4:    40105004    .P.@    DCD    1074810884
    $t.24
    timer_isr
        0x08004bd8:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x08004bda:    00c4        ..      LSLS     r4,r0,#3
        0x08004bdc:    4d12        .M      LDR      r5,[pc,#72] ; [0x8004c28] = 0x20010628
        0x08004bde:    5929        )Y      LDR      r1,[r5,r4]
        0x08004be0:    2900        .)      CMP      r1,#0
        0x08004be2:    d001        ..      BEQ      0x8004be8 ; timer_isr + 16
        0x08004be4:    2000        .       MOVS     r0,#0
        0x08004be6:    4788        .G      BLX      r1
        0x08004be8:    1928        (.      ADDS     r0,r5,r4
        0x08004bea:    6840        @h      LDR      r0,[r0,#4]
        0x08004bec:    2101        .!      MOVS     r1,#1
        0x08004bee:    60c1        .`      STR      r1,[r0,#0xc]
        0x08004bf0:    bdb0        ..      POP      {r4,r5,r7,pc}
        0x08004bf2:    46c0        .F      MOV      r8,r8
    timer_start
        0x08004bf4:    00c0        ..      LSLS     r0,r0,#3
        0x08004bf6:    490c        .I      LDR      r1,[pc,#48] ; [0x8004c28] = 0x20010628
        0x08004bf8:    1808        ..      ADDS     r0,r1,r0
        0x08004bfa:    6840        @h      LDR      r0,[r0,#4]
        0x08004bfc:    6801        .h      LDR      r1,[r0,#0]
        0x08004bfe:    2201        ."      MOVS     r2,#1
        0x08004c00:    430a        .C      ORRS     r2,r2,r1
        0x08004c02:    6002        .`      STR      r2,[r0,#0]
        0x08004c04:    4770        pG      BX       lr
        0x08004c06:    46c0        .F      MOV      r8,r8
    timer_stop
        0x08004c08:    00c0        ..      LSLS     r0,r0,#3
        0x08004c0a:    4907        .I      LDR      r1,[pc,#28] ; [0x8004c28] = 0x20010628
        0x08004c0c:    1808        ..      ADDS     r0,r1,r0
        0x08004c0e:    6840        @h      LDR      r0,[r0,#4]
        0x08004c10:    6801        .h      LDR      r1,[r0,#0]
        0x08004c12:    2201        ."      MOVS     r2,#1
        0x08004c14:    4391        .C      BICS     r1,r1,r2
        0x08004c16:    6001        .`      STR      r1,[r0,#0]
        0x08004c18:    4770        pG      BX       lr
        0x08004c1a:    46c0        .F      MOV      r8,r8
    timer_value_set
        0x08004c1c:    00c0        ..      LSLS     r0,r0,#3
        0x08004c1e:    4a02        .J      LDR      r2,[pc,#8] ; [0x8004c28] = 0x20010628
        0x08004c20:    1810        ..      ADDS     r0,r2,r0
        0x08004c22:    6840        @h      LDR      r0,[r0,#4]
        0x08004c24:    6041        A`      STR      r1,[r0,#4]
        0x08004c26:    4770        pG      BX       lr
    $d.13
    __arm_cp.6_0
        0x08004c28:    20010628    (..     DCD    536938024
    $t.0
    uart_baudrate_set
        0x08004c2c:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08004c2e:    b081        ..      SUB      sp,sp,#4
        0x08004c30:    460c        .F      MOV      r4,r1
        0x08004c32:    0080        ..      LSLS     r0,r0,#2
        0x08004c34:    4966        fI      LDR      r1,[pc,#408] ; [0x8004dd0] = 0x80056f8
        0x08004c36:    580e        .X      LDR      r6,[r1,r0]
        0x08004c38:    f7fdf90a    ....    BL       clk_mcu_get ; 0x8001e50
        0x08004c3c:    68f1        .h      LDR      r1,[r6,#0xc]
        0x08004c3e:    2780        .'      MOVS     r7,#0x80
        0x08004c40:    4339        9C      ORRS     r1,r1,r7
        0x08004c42:    60f1        .`      STR      r1,[r6,#0xc]
        0x08004c44:    0905        ..      LSRS     r5,r0,#4
        0x08004c46:    4628        (F      MOV      r0,r5
        0x08004c48:    4621        !F      MOV      r1,r4
        0x08004c4a:    f7fbfda3    ....    BL       __aeabi_uidiv ; 0x8000794
        0x08004c4e:    b2c1        ..      UXTB     r1,r0
        0x08004c50:    6031        1`      STR      r1,[r6,#0]
        0x08004c52:    0a01        ..      LSRS     r1,r0,#8
        0x08004c54:    6071        q`      STR      r1,[r6,#4]
        0x08004c56:    4360        `C      MULS     r0,r4,r0
        0x08004c58:    1a28        (.      SUBS     r0,r5,r0
        0x08004c5a:    0180        ..      LSLS     r0,r0,#6
        0x08004c5c:    4621        !F      MOV      r1,r4
        0x08004c5e:    f7fbfd99    ....    BL       __aeabi_uidiv ; 0x8000794
        0x08004c62:    21c0        .!      MOVS     r1,#0xc0
        0x08004c64:    5070        pP      STR      r0,[r6,r1]
        0x08004c66:    68f0        .h      LDR      r0,[r6,#0xc]
        0x08004c68:    43b8        .C      BICS     r0,r0,r7
        0x08004c6a:    60f0        .`      STR      r0,[r6,#0xc]
        0x08004c6c:    b001        ..      ADD      sp,sp,#4
        0x08004c6e:    bdf0        ..      POP      {r4-r7,pc}
    uart_data_width_set
        0x08004c70:    2203        ."      MOVS     r2,#3
        0x08004c72:    4011        .@      ANDS     r1,r1,r2
        0x08004c74:    0080        ..      LSLS     r0,r0,#2
        0x08004c76:    4b56        VK      LDR      r3,[pc,#344] ; [0x8004dd0] = 0x80056f8
        0x08004c78:    5818        .X      LDR      r0,[r3,r0]
        0x08004c7a:    68c3        .h      LDR      r3,[r0,#0xc]
        0x08004c7c:    4393        .C      BICS     r3,r3,r2
        0x08004c7e:    1859        Y.      ADDS     r1,r3,r1
        0x08004c80:    60c1        .`      STR      r1,[r0,#0xc]
        0x08004c82:    4770        pG      BX       lr
    uart_fifo_init
        0x08004c84:    7809        .x      LDRB     r1,[r1,#0]
        0x08004c86:    2201        ."      MOVS     r2,#1
        0x08004c88:    400a        .@      ANDS     r2,r2,r1
        0x08004c8a:    00c9        ..      LSLS     r1,r1,#3
        0x08004c8c:    2330        0#      MOVS     r3,#0x30
        0x08004c8e:    400b        .@      ANDS     r3,r3,r1
        0x08004c90:    189a        ..      ADDS     r2,r3,r2
        0x08004c92:    23c0        .#      MOVS     r3,#0xc0
        0x08004c94:    400b        .@      ANDS     r3,r3,r1
        0x08004c96:    18d1        ..      ADDS     r1,r2,r3
        0x08004c98:    0080        ..      LSLS     r0,r0,#2
        0x08004c9a:    4a4d        MJ      LDR      r2,[pc,#308] ; [0x8004dd0] = 0x80056f8
        0x08004c9c:    5810        .X      LDR      r0,[r2,r0]
        0x08004c9e:    6081        .`      STR      r1,[r0,#8]
        0x08004ca0:    4770        pG      BX       lr
        0x08004ca2:    46c0        .F      MOV      r8,r8
    uart_isr
        0x08004ca4:    b580        ..      PUSH     {r7,lr}
        0x08004ca6:    b082        ..      SUB      sp,sp,#8
        0x08004ca8:    0081        ..      LSLS     r1,r0,#2
        0x08004caa:    4a49        IJ      LDR      r2,[pc,#292] ; [0x8004dd0] = 0x80056f8
        0x08004cac:    5851        QX      LDR      r1,[r2,r1]
        0x08004cae:    688b        .h      LDR      r3,[r1,#8]
        0x08004cb0:    2200        ."      MOVS     r2,#0
        0x08004cb2:    9201        ..      STR      r2,[sp,#4]
        0x08004cb4:    220f        ."      MOVS     r2,#0xf
        0x08004cb6:    401a        .@      ANDS     r2,r2,r3
        0x08004cb8:    2a0c        .*      CMP      r2,#0xc
        0x08004cba:    d831        1.      BHI      0x8004d20 ; uart_isr + 124
        0x08004cbc:    447a        zD      ADD      r2,r2,pc
        0x08004cbe:    7912        .y      LDRB     r2,[r2,#4]
        0x08004cc0:    0052        R.      LSLS     r2,r2,#1
        0x08004cc2:    4497        .D      ADD      pc,pc,r2
    $d.31
        0x08004cc4:    2d0c2d06    .-.-    DCD    755772678
        0x08004cc8:    1d172d11    .-..    DCD    488058129
        0x08004ccc:    2d2d2d2d    ----    DCD    757935405
        0x08004cd0:    0025        %.      DCW    37
    $t.32
        0x08004cd2:    2118        .!      MOVS     r1,#0x18
        0x08004cd4:    4341        AC      MULS     r1,r0,r1
        0x08004cd6:    4813        .H      LDR      r0,[pc,#76] ; [0x8004d24] = 0x200108ac
        0x08004cd8:    1840        @.      ADDS     r0,r0,r1
        0x08004cda:    6900        .i      LDR      r0,[r0,#0x10]
        0x08004cdc:    e01d        ..      B        0x8004d1a ; uart_isr + 118
        0x08004cde:    2118        .!      MOVS     r1,#0x18
        0x08004ce0:    4341        AC      MULS     r1,r0,r1
        0x08004ce2:    4810        .H      LDR      r0,[pc,#64] ; [0x8004d24] = 0x200108ac
        0x08004ce4:    5840        @X      LDR      r0,[r0,r1]
        0x08004ce6:    e018        ..      B        0x8004d1a ; uart_isr + 118
        0x08004ce8:    2118        .!      MOVS     r1,#0x18
        0x08004cea:    4341        AC      MULS     r1,r0,r1
        0x08004cec:    480d        .H      LDR      r0,[pc,#52] ; [0x8004d24] = 0x200108ac
        0x08004cee:    1840        @.      ADDS     r0,r0,r1
        0x08004cf0:    6840        @h      LDR      r0,[r0,#4]
        0x08004cf2:    e012        ..      B        0x8004d1a ; uart_isr + 118
        0x08004cf4:    2118        .!      MOVS     r1,#0x18
        0x08004cf6:    4341        AC      MULS     r1,r0,r1
        0x08004cf8:    480a        .H      LDR      r0,[pc,#40] ; [0x8004d24] = 0x200108ac
        0x08004cfa:    1840        @.      ADDS     r0,r0,r1
        0x08004cfc:    68c0        .h      LDR      r0,[r0,#0xc]
        0x08004cfe:    e00c        ..      B        0x8004d1a ; uart_isr + 118
        0x08004d00:    6fc9        .o      LDR      r1,[r1,#0x7c]
        0x08004d02:    9101        ..      STR      r1,[sp,#4]
        0x08004d04:    2118        .!      MOVS     r1,#0x18
        0x08004d06:    4341        AC      MULS     r1,r0,r1
        0x08004d08:    4806        .H      LDR      r0,[pc,#24] ; [0x8004d24] = 0x200108ac
        0x08004d0a:    1840        @.      ADDS     r0,r0,r1
        0x08004d0c:    6940        @i      LDR      r0,[r0,#0x14]
        0x08004d0e:    e004        ..      B        0x8004d1a ; uart_isr + 118
        0x08004d10:    2118        .!      MOVS     r1,#0x18
        0x08004d12:    4341        AC      MULS     r1,r0,r1
        0x08004d14:    4803        .H      LDR      r0,[pc,#12] ; [0x8004d24] = 0x200108ac
        0x08004d16:    1840        @.      ADDS     r0,r0,r1
        0x08004d18:    6880        .h      LDR      r0,[r0,#8]
        0x08004d1a:    2800        .(      CMP      r0,#0
        0x08004d1c:    d000        ..      BEQ      0x8004d20 ; uart_isr + 124
        0x08004d1e:    4780        .G      BLX      r0
        0x08004d20:    b002        ..      ADD      sp,sp,#8
        0x08004d22:    bd80        ..      POP      {r7,pc}
    $d.33
    __arm_cp.14_1
        0x08004d24:    200108ac    ...     DCD    536938668
    $t.6
    uart_parity_set
        0x08004d28:    0080        ..      LSLS     r0,r0,#2
        0x08004d2a:    4a29        )J      LDR      r2,[pc,#164] ; [0x8004dd0] = 0x80056f8
        0x08004d2c:    5810        .X      LDR      r0,[r2,r0]
        0x08004d2e:    68c2        .h      LDR      r2,[r0,#0xc]
        0x08004d30:    2900        .)      CMP      r1,#0
        0x08004d32:    d003        ..      BEQ      0x8004d3c ; uart_parity_set + 20
        0x08004d34:    2902        .)      CMP      r1,#2
        0x08004d36:    d106        ..      BNE      0x8004d46 ; uart_parity_set + 30
        0x08004d38:    2108        .!      MOVS     r1,#8
        0x08004d3a:    e002        ..      B        0x8004d42 ; uart_parity_set + 26
        0x08004d3c:    2108        .!      MOVS     r1,#8
        0x08004d3e:    430a        .C      ORRS     r2,r2,r1
        0x08004d40:    2110        .!      MOVS     r1,#0x10
        0x08004d42:    438a        .C      BICS     r2,r2,r1
        0x08004d44:    e001        ..      B        0x8004d4a ; uart_parity_set + 34
        0x08004d46:    2118        .!      MOVS     r1,#0x18
        0x08004d48:    430a        .C      ORRS     r2,r2,r1
        0x08004d4a:    60c2        .`      STR      r2,[r0,#0xc]
        0x08004d4c:    4770        pG      BX       lr
        0x08004d4e:    46c0        .F      MOV      r8,r8
    uart_rx_fifo_clr
        0x08004d50:    0080        ..      LSLS     r0,r0,#2
        0x08004d52:    491f        .I      LDR      r1,[pc,#124] ; [0x8004dd0] = 0x80056f8
        0x08004d54:    5808        .X      LDR      r0,[r1,r0]
        0x08004d56:    2188        .!      MOVS     r1,#0x88
        0x08004d58:    5842        BX      LDR      r2,[r0,r1]
        0x08004d5a:    2302        .#      MOVS     r3,#2
        0x08004d5c:    4313        .C      ORRS     r3,r3,r2
        0x08004d5e:    5043        CP      STR      r3,[r0,r1]
        0x08004d60:    4770        pG      BX       lr
        0x08004d62:    46c0        .F      MOV      r8,r8
    uart_send_byte
        0x08004d64:    0080        ..      LSLS     r0,r0,#2
        0x08004d66:    4a1a        .J      LDR      r2,[pc,#104] ; [0x8004dd0] = 0x80056f8
        0x08004d68:    5810        .X      LDR      r0,[r2,r0]
        0x08004d6a:    6fc2        .o      LDR      r2,[r0,#0x7c]
        0x08004d6c:    0792        ..      LSLS     r2,r2,#30
        0x08004d6e:    d5fc        ..      BPL      0x8004d6a ; uart_send_byte + 6
        0x08004d70:    6001        .`      STR      r1,[r0,#0]
        0x08004d72:    4608        .F      MOV      r0,r1
        0x08004d74:    4770        pG      BX       lr
        0x08004d76:    46c0        .F      MOV      r8,r8
    uart_send_str
        0x08004d78:    780a        .x      LDRB     r2,[r1,#0]
        0x08004d7a:    2a00        .*      CMP      r2,#0
        0x08004d7c:    d00b        ..      BEQ      0x8004d96 ; uart_send_str + 30
        0x08004d7e:    0080        ..      LSLS     r0,r0,#2
        0x08004d80:    4b13        .K      LDR      r3,[pc,#76] ; [0x8004dd0] = 0x80056f8
        0x08004d82:    5818        .X      LDR      r0,[r3,r0]
        0x08004d84:    6fc3        .o      LDR      r3,[r0,#0x7c]
        0x08004d86:    079b        ..      LSLS     r3,r3,#30
        0x08004d88:    d5fc        ..      BPL      0x8004d84 ; uart_send_str + 12
        0x08004d8a:    6002        .`      STR      r2,[r0,#0]
        0x08004d8c:    1c4b        K.      ADDS     r3,r1,#1
        0x08004d8e:    784a        Jx      LDRB     r2,[r1,#1]
        0x08004d90:    2a00        .*      CMP      r2,#0
        0x08004d92:    4619        .F      MOV      r1,r3
        0x08004d94:    d1f6        ..      BNE      0x8004d84 ; uart_send_str + 12
        0x08004d96:    4770        pG      BX       lr
    uart_set_dma_mode
        0x08004d98:    0080        ..      LSLS     r0,r0,#2
        0x08004d9a:    4a0d        .J      LDR      r2,[pc,#52] ; [0x8004dd0] = 0x80056f8
        0x08004d9c:    5810        .X      LDR      r0,[r2,r0]
        0x08004d9e:    2294        ."      MOVS     r2,#0x94
        0x08004da0:    5081        .P      STR      r1,[r0,r2]
        0x08004da2:    4770        pG      BX       lr
    uart_stop_bits_set
        0x08004da4:    1e4a        J.      SUBS     r2,r1,#1
        0x08004da6:    4191        .A      SBCS     r1,r1,r2
        0x08004da8:    0089        ..      LSLS     r1,r1,#2
        0x08004daa:    0080        ..      LSLS     r0,r0,#2
        0x08004dac:    4a08        .J      LDR      r2,[pc,#32] ; [0x8004dd0] = 0x80056f8
        0x08004dae:    5810        .X      LDR      r0,[r2,r0]
        0x08004db0:    68c2        .h      LDR      r2,[r0,#0xc]
        0x08004db2:    2304        .#      MOVS     r3,#4
        0x08004db4:    439a        .C      BICS     r2,r2,r3
        0x08004db6:    1851        Q.      ADDS     r1,r2,r1
        0x08004db8:    60c1        .`      STR      r1,[r0,#0xc]
        0x08004dba:    4770        pG      BX       lr
    uart_tx_fifo_clr
        0x08004dbc:    0080        ..      LSLS     r0,r0,#2
        0x08004dbe:    4904        .I      LDR      r1,[pc,#16] ; [0x8004dd0] = 0x80056f8
        0x08004dc0:    5808        .X      LDR      r0,[r1,r0]
        0x08004dc2:    2188        .!      MOVS     r1,#0x88
        0x08004dc4:    5842        BX      LDR      r2,[r0,r1]
        0x08004dc6:    2304        .#      MOVS     r3,#4
        0x08004dc8:    4313        .C      ORRS     r3,r3,r2
        0x08004dca:    5043        CP      STR      r3,[r0,r1]
        0x08004dcc:    4770        pG      BX       lr
        0x08004dce:    46c0        .F      MOV      r8,r8
    $d.37
    __arm_cp.16_0
        0x08004dd0:    080056f8    .V..    DCD    134239992
    $t.2
    ulp_mem_get_addr
        0x08004dd4:    0080        ..      LSLS     r0,r0,#2
        0x08004dd6:    492c        ,I      LDR      r1,[pc,#176] ; [0x8004e88] = 0x20004000
        0x08004dd8:    5808        .X      LDR      r0,[r1,r0]
        0x08004dda:    4770        pG      BX       lr
    ulp_mem_init
        0x08004ddc:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08004dde:    b081        ..      SUB      sp,sp,#4
        0x08004de0:    2601        .&      MOVS     r6,#1
        0x08004de2:    9600        ..      STR      r6,[sp,#0]
        0x08004de4:    270f        .'      MOVS     r7,#0xf
        0x08004de6:    01fb        ..      LSLS     r3,r7,#7
        0x08004de8:    2400        .$      MOVS     r4,#0
        0x08004dea:    4911        .I      LDR      r1,[pc,#68] ; [0x8004e30] = 0x20004080
        0x08004dec:    4620         F      MOV      r0,r4
        0x08004dee:    460a        .F      MOV      r2,r1
        0x08004df0:    f7fcff16    ....    BL       at_malloc_init_pool ; 0x8001c20
        0x08004df4:    2800        .(      CMP      r0,#0
        0x08004df6:    d003        ..      BEQ      0x8004e00 ; ulp_mem_init + 36
        0x08004df8:    4605        .F      MOV      r5,r0
        0x08004dfa:    2001        .       MOVS     r0,#1
        0x08004dfc:    a10d        ..      ADR      r1,{pc}+0x38 ; 0x8004e34
        0x08004dfe:    e00b        ..      B        0x8004e18 ; ulp_mem_init + 60
        0x08004e00:    9600        ..      STR      r6,[sp,#0]
        0x08004e02:    02fb        ..      LSLS     r3,r7,#11
        0x08004e04:    4914        .I      LDR      r1,[pc,#80] ; [0x8004e58] = 0x20004800
        0x08004e06:    4630        0F      MOV      r0,r6
        0x08004e08:    460a        .F      MOV      r2,r1
        0x08004e0a:    f7fcff09    ....    BL       at_malloc_init_pool ; 0x8001c20
        0x08004e0e:    2800        .(      CMP      r0,#0
        0x08004e10:    d007        ..      BEQ      0x8004e22 ; ulp_mem_init + 70
        0x08004e12:    4605        .F      MOV      r5,r0
        0x08004e14:    2001        .       MOVS     r0,#1
        0x08004e16:    a111        ..      ADR      r1,{pc}+0x46 ; 0x8004e5c
        0x08004e18:    f7fefb54    ..T.    BL       log_printf ; 0x80034c4
        0x08004e1c:    4628        (F      MOV      r0,r5
        0x08004e1e:    b001        ..      ADD      sp,sp,#4
        0x08004e20:    bdf0        ..      POP      {r4-r7,pc}
        0x08004e22:    4819        .H      LDR      r0,[pc,#100] ; [0x8004e88] = 0x20004000
        0x08004e24:    2180        .!      MOVS     r1,#0x80
        0x08004e26:    f7fbfcb2    ....    BL       __aeabi_memclr4 ; 0x800078e
        0x08004e2a:    4625        %F      MOV      r5,r4
        0x08004e2c:    e7f6        ..      B        0x8004e1c ; ulp_mem_init + 64
        0x08004e2e:    46c0        .F      MOV      r8,r8
    $d.1
    __arm_cp.0_0
        0x08004e30:    20004080    .@.     DCD    536887424
        0x08004e34:    6d5f7461    at_m    DCD    1834972257
        0x08004e38:    6f6c6c61    allo    DCD    1869376609
        0x08004e3c:    6e695f63    c_in    DCD    1852399459
        0x08004e40:    705f7469    it_p    DCD    1885303913
        0x08004e44:    206c6f6f    ool     DCD    543977327
        0x08004e48:    61662030    0 fa    DCD    1634082864
        0x08004e4c:    64656c69    iled    DCD    1684368489
        0x08004e50:    20212121    !!!     DCD    539042081
        0x08004e54:    00000a0d    ....    DCD    2573
    __arm_cp.0_2
        0x08004e58:    20004800    .H.     DCD    536889344
        0x08004e5c:    6d5f7461    at_m    DCD    1834972257
        0x08004e60:    6f6c6c61    allo    DCD    1869376609
        0x08004e64:    6e695f63    c_in    DCD    1852399459
        0x08004e68:    705f7469    it_p    DCD    1885303913
        0x08004e6c:    206c6f6f    ool     DCD    543977327
        0x08004e70:    61662031    1 fa    DCD    1634082865
        0x08004e74:    64656c69    iled    DCD    1684368489
        0x08004e78:    20212121    !!!     DCD    539042081
        0x08004e7c:    00000a0d    ....    DCD    2573
    $t.4
    ulp_mem_set_addr
        0x08004e80:    0080        ..      LSLS     r0,r0,#2
        0x08004e82:    4a01        .J      LDR      r2,[pc,#4] ; [0x8004e88] = 0x20004000
        0x08004e84:    5011        .P      STR      r1,[r2,r0]
        0x08004e86:    4770        pG      BX       lr
    $d.5
    __arm_cp.2_0
        0x08004e88:    20004000    .@.     DCD    536887296
    $t.15
    vsnprintf
        0x08004e8c:    b510        ..      PUSH     {r4,lr}
        0x08004e8e:    b084        ..      SUB      sp,sp,#0x10
        0x08004e90:    9103        ..      STR      r1,[sp,#0xc]
        0x08004e92:    ac01        ..      ADD      r4,sp,#4
        0x08004e94:    2900        .)      CMP      r1,#0
        0x08004e96:    d000        ..      BEQ      0x8004e9a ; vsnprintf + 14
        0x08004e98:    4604        .F      MOV      r4,r0
        0x08004e9a:    9402        ..      STR      r4,[sp,#8]
        0x08004e9c:    4804        .H      LDR      r0,[pc,#16] ; [0x8004eb0] = 0x8004b39
        0x08004e9e:    a902        ..      ADD      r1,sp,#8
        0x08004ea0:    f000f812    ....    BL       z_prf ; 0x8004ec8
        0x08004ea4:    2100        .!      MOVS     r1,#0
        0x08004ea6:    9a02        ..      LDR      r2,[sp,#8]
        0x08004ea8:    7011        .p      STRB     r1,[r2,#0]
        0x08004eaa:    b004        ..      ADD      sp,sp,#0x10
        0x08004eac:    bd10        ..      POP      {r4,pc}
        0x08004eae:    46c0        .F      MOV      r8,r8
    $d.16
    __arm_cp.5_0
        0x08004eb0:    08004b39    9K..    DCD    134236985
    $t.6
    xtal_freq_get
        0x08004eb4:    4802        .H      LDR      r0,[pc,#8] ; [0x8004ec0] = 0x200108fd
        0x08004eb6:    7800        .x      LDRB     r0,[r0,#0]
        0x08004eb8:    0080        ..      LSLS     r0,r0,#2
        0x08004eba:    4902        .I      LDR      r1,[pc,#8] ; [0x8004ec4] = 0x80056e8
        0x08004ebc:    5808        .X      LDR      r0,[r1,r0]
        0x08004ebe:    4770        pG      BX       lr
    $d.7
    __arm_cp.3_0
        0x08004ec0:    200108fd    ...     DCD    536938749
    __arm_cp.3_1
        0x08004ec4:    080056e8    .V..    DCD    134239976
    $t.4
    z_prf
        0x08004ec8:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08004eca:    b0c9        ..      SUB      sp,sp,#0x124
        0x08004ecc:    9311        ..      STR      r3,[sp,#0x44]
        0x08004ece:    4613        .F      MOV      r3,r2
        0x08004ed0:    460e        .F      MOV      r6,r1
        0x08004ed2:    9010        ..      STR      r0,[sp,#0x40]
        0x08004ed4:    a816        ..      ADD      r0,sp,#0x58
        0x08004ed6:    1c81        ..      ADDS     r1,r0,#2
        0x08004ed8:    9106        ..      STR      r1,[sp,#0x18]
        0x08004eda:    1c40        @.      ADDS     r0,r0,#1
        0x08004edc:    9007        ..      STR      r0,[sp,#0x1c]
        0x08004ede:    2500        .%      MOVS     r5,#0
        0x08004ee0:    43e8        .C      MVNS     r0,r5
        0x08004ee2:    900e        ..      STR      r0,[sp,#0x38]
        0x08004ee4:    9508        ..      STR      r5,[sp,#0x20]
        0x08004ee6:    950b        ..      STR      r5,[sp,#0x2c]
        0x08004ee8:    9609        ..      STR      r6,[sp,#0x24]
        0x08004eea:    7818        .x      LDRB     r0,[r3,#0]
        0x08004eec:    1c5e        ^.      ADDS     r6,r3,#1
        0x08004eee:    2825        %(      CMP      r0,#0x25
        0x08004ef0:    d000        ..      BEQ      0x8004ef4 ; z_prf + 44
        0x08004ef2:    e118        ..      B        0x8005126 ; 0x8005126
        0x08004ef4:    950f        ..      STR      r5,[sp,#0x3c]
        0x08004ef6:    785d        ]x      LDRB     r5,[r3,#1]
        0x08004ef8:    2206        ."      MOVS     r2,#6
        0x08004efa:    4f66        fO      LDR      r7,[pc,#408] ; [0x8005094] = 0x8007422
        0x08004efc:    4638        8F      MOV      r0,r7
        0x08004efe:    4629        )F      MOV      r1,r5
        0x08004f00:    461c        .F      MOV      r4,r3
        0x08004f02:    f7fefc1d    ....    BL       memchr ; 0x8003740
        0x08004f06:    1ca4        ..      ADDS     r4,r4,#2
        0x08004f08:    2800        .(      CMP      r0,#0
        0x08004f0a:    d02f        /.      BEQ      0x8004f6c ; z_prf + 164
        0x08004f0c:    2620         &      MOVS     r6,#0x20
        0x08004f0e:    2000        .       MOVS     r0,#0
        0x08004f10:    9012        ..      STR      r0,[sp,#0x48]
        0x08004f12:    9013        ..      STR      r0,[sp,#0x4c]
        0x08004f14:    9014        ..      STR      r0,[sp,#0x50]
        0x08004f16:    9015        ..      STR      r0,[sp,#0x54]
        0x08004f18:    2d2a        *-      CMP      r5,#0x2a
        0x08004f1a:    dd08        ..      BLE      0x8004f2e ; z_prf + 102
        0x08004f1c:    2d2b        +-      CMP      r5,#0x2b
        0x08004f1e:    d00d        ..      BEQ      0x8004f3c ; z_prf + 116
        0x08004f20:    2d30        0-      CMP      r5,#0x30
        0x08004f22:    d00e        ..      BEQ      0x8004f42 ; z_prf + 122
        0x08004f24:    2d2d        --      CMP      r5,#0x2d
        0x08004f26:    d114        ..      BNE      0x8004f52 ; z_prf + 138
        0x08004f28:    2001        .       MOVS     r0,#1
        0x08004f2a:    9015        ..      STR      r0,[sp,#0x54]
        0x08004f2c:    e011        ..      B        0x8004f52 ; z_prf + 138
        0x08004f2e:    2d20         -      CMP      r5,#0x20
        0x08004f30:    d009        ..      BEQ      0x8004f46 ; z_prf + 126
        0x08004f32:    2d23        #-      CMP      r5,#0x23
        0x08004f34:    d10a        ..      BNE      0x8004f4c ; z_prf + 132
        0x08004f36:    2001        .       MOVS     r0,#1
        0x08004f38:    9014        ..      STR      r0,[sp,#0x50]
        0x08004f3a:    e00a        ..      B        0x8004f52 ; z_prf + 138
        0x08004f3c:    2001        .       MOVS     r0,#1
        0x08004f3e:    9013        ..      STR      r0,[sp,#0x4c]
        0x08004f40:    e007        ..      B        0x8004f52 ; z_prf + 138
        0x08004f42:    2630        0&      MOVS     r6,#0x30
        0x08004f44:    e005        ..      B        0x8004f52 ; z_prf + 138
        0x08004f46:    2001        .       MOVS     r0,#1
        0x08004f48:    9012        ..      STR      r0,[sp,#0x48]
        0x08004f4a:    e002        ..      B        0x8004f52 ; z_prf + 138
        0x08004f4c:    2d00        .-      CMP      r5,#0
        0x08004f4e:    d100        ..      BNE      0x8004f52 ; z_prf + 138
        0x08004f50:    e28a        ..      B        0x8005468 ; 0x8005468
        0x08004f52:    7825        %x      LDRB     r5,[r4,#0]
        0x08004f54:    2206        ."      MOVS     r2,#6
        0x08004f56:    4638        8F      MOV      r0,r7
        0x08004f58:    4629        )F      MOV      r1,r5
        0x08004f5a:    f7fefbf1    ....    BL       memchr ; 0x8003740
        0x08004f5e:    1c64        d.      ADDS     r4,r4,#1
        0x08004f60:    2800        .(      CMP      r0,#0
        0x08004f62:    d1d9        ..      BNE      0x8004f18 ; z_prf + 80
        0x08004f64:    960c        ..      STR      r6,[sp,#0x30]
        0x08004f66:    980e        ..      LDR      r0,[sp,#0x38]
        0x08004f68:    1826        &.      ADDS     r6,r4,r0
        0x08004f6a:    e006        ..      B        0x8004f7a ; z_prf + 178
        0x08004f6c:    2020                MOVS     r0,#0x20
        0x08004f6e:    900c        ..      STR      r0,[sp,#0x30]
        0x08004f70:    2000        .       MOVS     r0,#0
        0x08004f72:    9013        ..      STR      r0,[sp,#0x4c]
        0x08004f74:    9012        ..      STR      r0,[sp,#0x48]
        0x08004f76:    9015        ..      STR      r0,[sp,#0x54]
        0x08004f78:    9014        ..      STR      r0,[sp,#0x50]
        0x08004f7a:    2d2a        *-      CMP      r5,#0x2a
        0x08004f7c:    d10b        ..      BNE      0x8004f96 ; z_prf + 206
        0x08004f7e:    9911        ..      LDR      r1,[sp,#0x44]
        0x08004f80:    c901        ..      LDM      r1!,{r0}
        0x08004f82:    9111        ..      STR      r1,[sp,#0x44]
        0x08004f84:    2800        .(      CMP      r0,#0
        0x08004f86:    d501        ..      BPL      0x8004f8c ; z_prf + 196
        0x08004f88:    2101        .!      MOVS     r1,#1
        0x08004f8a:    9115        ..      STR      r1,[sp,#0x54]
        0x08004f8c:    17c1        ..      ASRS     r1,r0,#31
        0x08004f8e:    1847        G.      ADDS     r7,r0,r1
        0x08004f90:    404f        O@      EORS     r7,r7,r1
        0x08004f92:    7825        %x      LDRB     r5,[r4,#0]
        0x08004f94:    e016        ..      B        0x8004fc4 ; z_prf + 252
        0x08004f96:    4628        (F      MOV      r0,r5
        0x08004f98:    3830        08      SUBS     r0,r0,#0x30
        0x08004f9a:    2809        .(      CMP      r0,#9
        0x08004f9c:    d804        ..      BHI      0x8004fa8 ; z_prf + 224
        0x08004f9e:    4628        (F      MOV      r0,r5
        0x08004fa0:    3830        08      SUBS     r0,r0,#0x30
        0x08004fa2:    2809        .(      CMP      r0,#9
        0x08004fa4:    d902        ..      BLS      0x8004fac ; z_prf + 228
        0x08004fa6:    1c74        t.      ADDS     r4,r6,#1
        0x08004fa8:    2700        .'      MOVS     r7,#0
        0x08004faa:    e00f        ..      B        0x8004fcc ; z_prf + 260
        0x08004fac:    2700        .'      MOVS     r7,#0
        0x08004fae:    200a        .       MOVS     r0,#0xa
        0x08004fb0:    4378        xC      MULS     r0,r7,r0
        0x08004fb2:    182f        /.      ADDS     r7,r5,r0
        0x08004fb4:    3f30        0?      SUBS     r7,r7,#0x30
        0x08004fb6:    1c74        t.      ADDS     r4,r6,#1
        0x08004fb8:    7875        ux      LDRB     r5,[r6,#1]
        0x08004fba:    4628        (F      MOV      r0,r5
        0x08004fbc:    3830        08      SUBS     r0,r0,#0x30
        0x08004fbe:    280a        .(      CMP      r0,#0xa
        0x08004fc0:    4626        &F      MOV      r6,r4
        0x08004fc2:    d3f4        ..      BCC      0x8004fae ; z_prf + 230
        0x08004fc4:    1c64        d.      ADDS     r4,r4,#1
        0x08004fc6:    2fc7        ./      CMP      r7,#0xc7
        0x08004fc8:    d900        ..      BLS      0x8004fcc ; z_prf + 260
        0x08004fca:    27c8        .'      MOVS     r7,#0xc8
        0x08004fcc:    2d2e        .-      CMP      r5,#0x2e
        0x08004fce:    d107        ..      BNE      0x8004fe0 ; z_prf + 280
        0x08004fd0:    7821        !x      LDRB     r1,[r4,#0]
        0x08004fd2:    292a        *)      CMP      r1,#0x2a
        0x08004fd4:    d107        ..      BNE      0x8004fe6 ; z_prf + 286
        0x08004fd6:    9911        ..      LDR      r1,[sp,#0x44]
        0x08004fd8:    c901        ..      LDM      r1!,{r0}
        0x08004fda:    9111        ..      STR      r1,[sp,#0x44]
        0x08004fdc:    1c64        d.      ADDS     r4,r4,#1
        0x08004fde:    e015        ..      B        0x800500c ; z_prf + 324
        0x08004fe0:    980e        ..      LDR      r0,[sp,#0x38]
        0x08004fe2:    900d        ..      STR      r0,[sp,#0x34]
        0x08004fe4:    e019        ..      B        0x800501a ; z_prf + 338
        0x08004fe6:    4608        .F      MOV      r0,r1
        0x08004fe8:    3830        08      SUBS     r0,r0,#0x30
        0x08004fea:    2809        .(      CMP      r0,#9
        0x08004fec:    d901        ..      BLS      0x8004ff2 ; z_prf + 298
        0x08004fee:    2100        .!      MOVS     r1,#0
        0x08004ff0:    e010        ..      B        0x8005014 ; z_prf + 332
        0x08004ff2:    2000        .       MOVS     r0,#0
        0x08004ff4:    220a        ."      MOVS     r2,#0xa
        0x08004ff6:    4342        BC      MULS     r2,r0,r2
        0x08004ff8:    1888        ..      ADDS     r0,r1,r2
        0x08004ffa:    3830        08      SUBS     r0,r0,#0x30
        0x08004ffc:    1c62        b.      ADDS     r2,r4,#1
        0x08004ffe:    7861        ax      LDRB     r1,[r4,#1]
        0x08005000:    460b        .F      MOV      r3,r1
        0x08005002:    3b30        0;      SUBS     r3,r3,#0x30
        0x08005004:    2b0a        .+      CMP      r3,#0xa
        0x08005006:    4614        .F      MOV      r4,r2
        0x08005008:    d3f4        ..      BCC      0x8004ff4 ; z_prf + 300
        0x0800500a:    4614        .F      MOV      r4,r2
        0x0800500c:    28c8        .(      CMP      r0,#0xc8
        0x0800500e:    990e        ..      LDR      r1,[sp,#0x38]
        0x08005010:    dc00        ..      BGT      0x8005014 ; z_prf + 332
        0x08005012:    4601        .F      MOV      r1,r0
        0x08005014:    910d        ..      STR      r1,[sp,#0x34]
        0x08005016:    7825        %x      LDRB     r5,[r4,#0]
        0x08005018:    1c64        d.      ADDS     r4,r4,#1
        0x0800501a:    2205        ."      MOVS     r2,#5
        0x0800501c:    a01e        ..      ADR      r0,{pc}+0x7c ; 0x8005098
        0x0800501e:    4629        )F      MOV      r1,r5
        0x08005020:    f7fefb8e    ....    BL       memchr ; 0x8003740
        0x08005024:    2800        .(      CMP      r0,#0
        0x08005026:    d009        ..      BEQ      0x800503c ; z_prf + 372
        0x08005028:    7826        &x      LDRB     r6,[r4,#0]
        0x0800502a:    1c63        c.      ADDS     r3,r4,#1
        0x0800502c:    2d6c        l-      CMP      r5,#0x6c
        0x0800502e:    d108        ..      BNE      0x8005042 ; z_prf + 378
        0x08005030:    2e6c        l.      CMP      r6,#0x6c
        0x08005032:    d106        ..      BNE      0x8005042 ; z_prf + 378
        0x08005034:    7866        fx      LDRB     r6,[r4,#1]
        0x08005036:    1ca3        ..      ADDS     r3,r4,#2
        0x08005038:    254c        L%      MOVS     r5,#0x4c
        0x0800503a:    e002        ..      B        0x8005042 ; z_prf + 378
        0x0800503c:    4623        #F      MOV      r3,r4
        0x0800503e:    462e        .F      MOV      r6,r5
        0x08005040:    9d0f        ..      LDR      r5,[sp,#0x3c]
        0x08005042:    4630        0F      MOV      r0,r6
        0x08005044:    2e57        W.      CMP      r6,#0x57
        0x08005046:    dd48        H.      BLE      0x80050da ; 0x80050da
        0x08005048:    3863        c8      SUBS     r0,r0,#0x63
        0x0800504a:    2815        .(      CMP      r0,#0x15
        0x0800504c:    d900        ..      BLS      0x8005050 ; z_prf + 392
        0x0800504e:    e0a4        ..      B        0x800519a ; 0x800519a
        0x08005050:    0040        @.      LSLS     r0,r0,#1
        0x08005052:    46c0        .F      MOV      r8,r8
        0x08005054:    4478        xD      ADD      r0,r0,pc
        0x08005056:    8880        ..      LDRH     r0,[r0,#4]
        0x08005058:    0040        @.      LSLS     r0,r0,#1
        0x0800505a:    4487        .D      ADD      pc,pc,r0
    $d.5
        0x0800505c:    008400d9    ....    DCD    8650969
        0x08005060:    00410041    A.A.    DCD    4259905
        0x08005064:    00d50041    A...    DCD    13959233
        0x08005068:    00d50084    ....    DCD    13959300
        0x0800506c:    00d500d5    ....    DCD    13959381
        0x08005070:    001500d5    ....    DCD    1376469
        0x08005074:    010100e4    ....    DCD    16842980
        0x08005078:    00d500d5    ....    DCD    13959381
        0x0800507c:    00d50021    !...    DCD    13959201
        0x08005080:    00d50119    ....    DCD    13959449
        0x08005084:    00a000d5    ....    DCD    10485973
    $t.6
        0x08005088:    9911        ..      LDR      r1,[sp,#0x44]
        0x0800508a:    c901        ..      LDM      r1!,{r0}
        0x0800508c:    9111        ..      STR      r1,[sp,#0x44]
        0x0800508e:    990b        ..      LDR      r1,[sp,#0x2c]
        0x08005090:    6001        .`      STR      r1,[r0,#0]
        0x08005092:    e72a        *.      B        0x8004eea ; z_prf + 34
    $d.7
    __arm_cp.1_4
        0x08005094:    08007422    "t..    DCD    134247458
        0x08005098:    7a4c6c68    hlLz    DCD    2051828840
        0x0800509c:    00000000    ....    DCD    0
    $t.8
        0x080050a0:    9811        ..      LDR      r0,[sp,#0x44]
        0x080050a2:    c802        ..      LDM      r0!,{r1}
        0x080050a4:    9011        ..      STR      r0,[sp,#0x44]
        0x080050a6:    2000        .       MOVS     r0,#0
        0x080050a8:    5c0a        .\      LDRB     r2,[r1,r0]
        0x080050aa:    2a00        .*      CMP      r2,#0
        0x080050ac:    d003        ..      BEQ      0x80050b6 ; 0x80050b6
        0x080050ae:    1c40        @.      ADDS     r0,r0,#1
        0x080050b0:    28c8        .(      CMP      r0,#0xc8
        0x080050b2:    d1f9        ..      BNE      0x80050a8 ; 0x80050a8
        0x080050b4:    20c8        .       MOVS     r0,#0xc8
        0x080050b6:    9c0d        ..      LDR      r4,[sp,#0x34]
        0x080050b8:    4284        .B      CMP      r4,r0
        0x080050ba:    d300        ..      BCC      0x80050be ; 0x80050be
        0x080050bc:    4604        .F      MOV      r4,r0
        0x080050be:    2c01        .,      CMP      r4,#1
        0x080050c0:    9e0c        ..      LDR      r6,[sp,#0x30]
        0x080050c2:    da00        ..      BGE      0x80050c6 ; 0x80050c6
        0x080050c4:    e711        ..      B        0x8004eea ; z_prf + 34
        0x080050c6:    950f        ..      STR      r5,[sp,#0x3c]
        0x080050c8:    a816        ..      ADD      r0,sp,#0x58
        0x080050ca:    4622        "F      MOV      r2,r4
        0x080050cc:    461d        .F      MOV      r5,r3
        0x080050ce:    f7fbfaab    ....    BL       __aeabi_memcpy ; 0x8000628
        0x080050d2:    462b        +F      MOV      r3,r5
        0x080050d4:    2500        .%      MOVS     r5,#0
        0x080050d6:    4622        "F      MOV      r2,r4
        0x080050d8:    e16c        l.      B        0x80053b4 ; 0x80053b4
        0x080050da:    3845        E8      SUBS     r0,r0,#0x45
        0x080050dc:    2803        .(      CMP      r0,#3
        0x080050de:    d230        0.      BCS      0x8005142 ; 0x8005142
        0x080050e0:    950f        ..      STR      r5,[sp,#0x3c]
        0x080050e2:    9c11        ..      LDR      r4,[sp,#0x44]
        0x080050e4:    1de4        ..      ADDS     r4,r4,#7
        0x080050e6:    2007        .       MOVS     r0,#7
        0x080050e8:    4384        .C      BICS     r4,r4,r0
        0x080050ea:    6822        "h      LDR      r2,[r4,#0]
        0x080050ec:    930a        ..      STR      r3,[sp,#0x28]
        0x080050ee:    6863        ch      LDR      r3,[r4,#4]
        0x080050f0:    9600        ..      STR      r6,[sp,#0]
        0x080050f2:    9814        ..      LDR      r0,[sp,#0x50]
        0x080050f4:    9001        ..      STR      r0,[sp,#4]
        0x080050f6:    9813        ..      LDR      r0,[sp,#0x4c]
        0x080050f8:    9002        ..      STR      r0,[sp,#8]
        0x080050fa:    9e12        ..      LDR      r6,[sp,#0x48]
        0x080050fc:    9603        ..      STR      r6,[sp,#0xc]
        0x080050fe:    990d        ..      LDR      r1,[sp,#0x34]
        0x08005100:    9104        ..      STR      r1,[sp,#0x10]
        0x08005102:    4306        .C      ORRS     r6,r6,r0
        0x08005104:    1e70        p.      SUBS     r0,r6,#1
        0x08005106:    4186        .A      SBCS     r6,r6,r0
        0x08005108:    ad16        ..      ADD      r5,sp,#0x58
        0x0800510a:    4628        (F      MOV      r0,r5
        0x0800510c:    f7fcfaa4    ....    BL       _to_float ; 0x8001658
        0x08005110:    9b0a        ..      LDR      r3,[sp,#0x28]
        0x08005112:    4602        .F      MOV      r2,r0
        0x08005114:    7828        (x      LDRB     r0,[r5,#0]
        0x08005116:    382d        -8      SUBS     r0,r0,#0x2d
        0x08005118:    4245        EB      RSBS     r5,r0,#0
        0x0800511a:    4145        EA      ADCS     r5,r5,r0
        0x0800511c:    4335        5C      ORRS     r5,r5,r6
        0x0800511e:    3408        .4      ADDS     r4,r4,#8
        0x08005120:    9411        ..      STR      r4,[sp,#0x44]
        0x08005122:    9e0c        ..      LDR      r6,[sp,#0x30]
        0x08005124:    e146        F.      B        0x80053b4 ; 0x80053b4
        0x08005126:    2800        .(      CMP      r0,#0
        0x08005128:    d100        ..      BNE      0x800512c ; 0x800512c
        0x0800512a:    e19d        ..      B        0x8005468 ; 0x8005468
        0x0800512c:    9909        ..      LDR      r1,[sp,#0x24]
        0x0800512e:    9a10        ..      LDR      r2,[sp,#0x40]
        0x08005130:    4790        .G      BLX      r2
        0x08005132:    1c40        @.      ADDS     r0,r0,#1
        0x08005134:    d100        ..      BNE      0x8005138 ; 0x8005138
        0x08005136:    e195        ..      B        0x8005464 ; 0x8005464
        0x08005138:    980b        ..      LDR      r0,[sp,#0x2c]
        0x0800513a:    1c40        @.      ADDS     r0,r0,#1
        0x0800513c:    900b        ..      STR      r0,[sp,#0x2c]
        0x0800513e:    4633        3F      MOV      r3,r6
        0x08005140:    e6d3        ..      B        0x8004eea ; z_prf + 34
        0x08005142:    2e00        ..      CMP      r6,#0
        0x08005144:    d100        ..      BNE      0x8005148 ; 0x8005148
        0x08005146:    e18f        ..      B        0x8005468 ; 0x8005468
        0x08005148:    2e25        %.      CMP      r6,#0x25
        0x0800514a:    d15d        ].      BNE      0x8005208 ; 0x8005208
        0x0800514c:    461c        .F      MOV      r4,r3
        0x0800514e:    2025        %       MOVS     r0,#0x25
        0x08005150:    9909        ..      LDR      r1,[sp,#0x24]
        0x08005152:    9a10        ..      LDR      r2,[sp,#0x40]
        0x08005154:    4790        .G      BLX      r2
        0x08005156:    1c40        @.      ADDS     r0,r0,#1
        0x08005158:    d100        ..      BNE      0x800515c ; 0x800515c
        0x0800515a:    e183        ..      B        0x8005464 ; 0x8005464
        0x0800515c:    980b        ..      LDR      r0,[sp,#0x2c]
        0x0800515e:    1c40        @.      ADDS     r0,r0,#1
        0x08005160:    900b        ..      STR      r0,[sp,#0x2c]
        0x08005162:    4623        #F      MOV      r3,r4
        0x08005164:    e6c1        ..      B        0x8004eea ; z_prf + 34
        0x08005166:    2d4c        L-      CMP      r5,#0x4c
        0x08005168:    930a        ..      STR      r3,[sp,#0x28]
        0x0800516a:    d000        ..      BEQ      0x800516e ; 0x800516e
        0x0800516c:    e09b        ..      B        0x80052a6 ; 0x80052a6
        0x0800516e:    9911        ..      LDR      r1,[sp,#0x44]
        0x08005170:    1dc9        ..      ADDS     r1,r1,#7
        0x08005172:    2007        .       MOVS     r0,#7
        0x08005174:    4381        .C      BICS     r1,r1,r0
        0x08005176:    680a        .h      LDR      r2,[r1,#0]
        0x08005178:    9111        ..      STR      r1,[sp,#0x44]
        0x0800517a:    684b        Kh      LDR      r3,[r1,#4]
        0x0800517c:    2b00        .+      CMP      r3,#0
        0x0800517e:    d500        ..      BPL      0x8005182 ; 0x8005182
        0x08005180:    e0b5        ..      B        0x80052ee ; 0x80052ee
        0x08005182:    9813        ..      LDR      r0,[sp,#0x4c]
        0x08005184:    2800        .(      CMP      r0,#0
        0x08005186:    9214        ..      STR      r2,[sp,#0x50]
        0x08005188:    d100        ..      BNE      0x800518c ; 0x800518c
        0x0800518a:    e0df        ..      B        0x800534c ; 0x800534c
        0x0800518c:    a816        ..      ADD      r0,sp,#0x58
        0x0800518e:    212b        +!      MOVS     r1,#0x2b
        0x08005190:    7001        .p      STRB     r1,[r0,#0]
        0x08005192:    9a07        ..      LDR      r2,[sp,#0x1c]
        0x08005194:    9908        ..      LDR      r1,[sp,#0x20]
        0x08005196:    9e0c        ..      LDR      r6,[sp,#0x30]
        0x08005198:    e0e3        ..      B        0x8005362 ; 0x8005362
        0x0800519a:    2e58        X.      CMP      r6,#0x58
        0x0800519c:    d134        4.      BNE      0x8005208 ; 0x8005208
        0x0800519e:    930a        ..      STR      r3,[sp,#0x28]
        0x080051a0:    9811        ..      LDR      r0,[sp,#0x44]
        0x080051a2:    c804        ..      LDM      r0!,{r2}
        0x080051a4:    9011        ..      STR      r0,[sp,#0x44]
        0x080051a6:    a916        ..      ADD      r1,sp,#0x58
        0x080051a8:    9814        ..      LDR      r0,[sp,#0x50]
        0x080051aa:    2800        .(      CMP      r0,#0
        0x080051ac:    d003        ..      BEQ      0x80051b6 ; 0x80051b6
        0x080051ae:    a816        ..      ADD      r0,sp,#0x58
        0x080051b0:    49af        .I      LDR      r1,[pc,#700] ; [0x8005470] = 0x7830
        0x080051b2:    8001        ..      STRH     r1,[r0,#0]
        0x080051b4:    9906        ..      LDR      r1,[sp,#0x18]
        0x080051b6:    2010        .       MOVS     r0,#0x10
        0x080051b8:    9000        ..      STR      r0,[sp,#0]
        0x080051ba:    980d        ..      LDR      r0,[sp,#0x34]
        0x080051bc:    9001        ..      STR      r0,[sp,#4]
        0x080051be:    2300        .#      MOVS     r3,#0
        0x080051c0:    460c        .F      MOV      r4,r1
        0x080051c2:    4608        .F      MOV      r0,r1
        0x080051c4:    f7fcfcc6    ....    BL       _to_x ; 0x8001b54
        0x080051c8:    a916        ..      ADD      r1,sp,#0x58
        0x080051ca:    2e58        X.      CMP      r6,#0x58
        0x080051cc:    9e0c        ..      LDR      r6,[sp,#0x30]
        0x080051ce:    d10e        ..      BNE      0x80051ee ; 0x80051ee
        0x080051d0:    7809        .x      LDRB     r1,[r1,#0]
        0x080051d2:    2900        .)      CMP      r1,#0
        0x080051d4:    d00b        ..      BEQ      0x80051ee ; 0x80051ee
        0x080051d6:    aa16        ..      ADD      r2,sp,#0x58
        0x080051d8:    460b        .F      MOV      r3,r1
        0x080051da:    3b61        a;      SUBS     r3,r3,#0x61
        0x080051dc:    b2db        ..      UXTB     r3,r3
        0x080051de:    2b19        .+      CMP      r3,#0x19
        0x080051e0:    d801        ..      BHI      0x80051e6 ; 0x80051e6
        0x080051e2:    3920         9      SUBS     r1,r1,#0x20
        0x080051e4:    7011        .p      STRB     r1,[r2,#0]
        0x080051e6:    7851        Qx      LDRB     r1,[r2,#1]
        0x080051e8:    1c52        R.      ADDS     r2,r2,#1
        0x080051ea:    2900        .)      CMP      r1,#0
        0x080051ec:    d1f4        ..      BNE      0x80051d8 ; 0x80051d8
        0x080051ee:    950f        ..      STR      r5,[sp,#0x3c]
        0x080051f0:    990d        ..      LDR      r1,[sp,#0x34]
        0x080051f2:    1c49        I.      ADDS     r1,r1,#1
        0x080051f4:    d000        ..      BEQ      0x80051f8 ; 0x80051f8
        0x080051f6:    2620         &      MOVS     r6,#0x20
        0x080051f8:    9a14        ..      LDR      r2,[sp,#0x50]
        0x080051fa:    1e51        Q.      SUBS     r1,r2,#1
        0x080051fc:    418a        .A      SBCS     r2,r2,r1
        0x080051fe:    0055        U.      LSLS     r5,r2,#1
        0x08005200:    a916        ..      ADD      r1,sp,#0x58
        0x08005202:    1a61        a.      SUBS     r1,r4,r1
        0x08005204:    180a        ..      ADDS     r2,r1,r0
        0x08005206:    e0d4        ..      B        0x80053b2 ; 0x80053b2
        0x08005208:    2ec8        ..      CMP      r6,#0xc8
        0x0800520a:    dc00        ..      BGT      0x800520e ; 0x800520e
        0x0800520c:    e66d        m.      B        0x8004eea ; z_prf + 34
        0x0800520e:    e129        ).      B        0x8005464 ; 0x8005464
        0x08005210:    950f        ..      STR      r5,[sp,#0x3c]
        0x08005212:    9911        ..      LDR      r1,[sp,#0x44]
        0x08005214:    c901        ..      LDM      r1!,{r0}
        0x08005216:    9111        ..      STR      r1,[sp,#0x44]
        0x08005218:    a916        ..      ADD      r1,sp,#0x58
        0x0800521a:    2500        .%      MOVS     r5,#0
        0x0800521c:    704d        Mp      STRB     r5,[r1,#1]
        0x0800521e:    7008        .p      STRB     r0,[r1,#0]
        0x08005220:    2201        ."      MOVS     r2,#1
        0x08005222:    9e0c        ..      LDR      r6,[sp,#0x30]
        0x08005224:    e0c8        ..      B        0x80053b8 ; 0x80053b8
        0x08005226:    930a        ..      STR      r3,[sp,#0x28]
        0x08005228:    950f        ..      STR      r5,[sp,#0x3c]
        0x0800522a:    9811        ..      LDR      r0,[sp,#0x44]
        0x0800522c:    c804        ..      LDM      r0!,{r2}
        0x0800522e:    9011        ..      STR      r0,[sp,#0x44]
        0x08005230:    ad16        ..      ADD      r5,sp,#0x58
        0x08005232:    9814        ..      LDR      r0,[sp,#0x50]
        0x08005234:    2800        .(      CMP      r0,#0
        0x08005236:    d006        ..      BEQ      0x8005246 ; 0x8005246
        0x08005238:    a816        ..      ADD      r0,sp,#0x58
        0x0800523a:    2130        0!      MOVS     r1,#0x30
        0x0800523c:    7001        .p      STRB     r1,[r0,#0]
        0x0800523e:    2a00        .*      CMP      r2,#0
        0x08005240:    9d07        ..      LDR      r5,[sp,#0x1c]
        0x08005242:    d100        ..      BNE      0x8005246 ; 0x8005246
        0x08005244:    e0ab        ..      B        0x800539e ; 0x800539e
        0x08005246:    2008        .       MOVS     r0,#8
        0x08005248:    9000        ..      STR      r0,[sp,#0]
        0x0800524a:    9c0d        ..      LDR      r4,[sp,#0x34]
        0x0800524c:    9401        ..      STR      r4,[sp,#4]
        0x0800524e:    2300        .#      MOVS     r3,#0
        0x08005250:    4628        (F      MOV      r0,r5
        0x08005252:    f7fcfc7f    ....    BL       _to_x ; 0x8001b54
        0x08005256:    a916        ..      ADD      r1,sp,#0x58
        0x08005258:    1a69        i.      SUBS     r1,r5,r1
        0x0800525a:    180a        ..      ADDS     r2,r1,r0
        0x0800525c:    9e0c        ..      LDR      r6,[sp,#0x30]
        0x0800525e:    e0a4        ..      B        0x80053aa ; 0x80053aa
        0x08005260:    461c        .F      MOV      r4,r3
        0x08005262:    950f        ..      STR      r5,[sp,#0x3c]
        0x08005264:    9811        ..      LDR      r0,[sp,#0x44]
        0x08005266:    c804        ..      LDM      r0!,{r2}
        0x08005268:    9011        ..      STR      r0,[sp,#0x44]
        0x0800526a:    a816        ..      ADD      r0,sp,#0x58
        0x0800526c:    4980        .I      LDR      r1,[pc,#512] ; [0x8005470] = 0x7830
        0x0800526e:    8001        ..      STRH     r1,[r0,#0]
        0x08005270:    2008        .       MOVS     r0,#8
        0x08005272:    2110        .!      MOVS     r1,#0x10
        0x08005274:    9100        ..      STR      r1,[sp,#0]
        0x08005276:    9001        ..      STR      r0,[sp,#4]
        0x08005278:    2500        .%      MOVS     r5,#0
        0x0800527a:    9806        ..      LDR      r0,[sp,#0x18]
        0x0800527c:    462b        +F      MOV      r3,r5
        0x0800527e:    f7fcfc69    ..i.    BL       _to_x ; 0x8001b54
        0x08005282:    990d        ..      LDR      r1,[sp,#0x34]
        0x08005284:    1c49        I.      ADDS     r1,r1,#1
        0x08005286:    9e0c        ..      LDR      r6,[sp,#0x30]
        0x08005288:    d000        ..      BEQ      0x800528c ; 0x800528c
        0x0800528a:    2620         &      MOVS     r6,#0x20
        0x0800528c:    1c82        ..      ADDS     r2,r0,#2
        0x0800528e:    e02c        ,.      B        0x80052ea ; 0x80052ea
        0x08005290:    461c        .F      MOV      r4,r3
        0x08005292:    2d4c        L-      CMP      r5,#0x4c
        0x08005294:    d117        ..      BNE      0x80052c6 ; 0x80052c6
        0x08005296:    9911        ..      LDR      r1,[sp,#0x44]
        0x08005298:    1dc9        ..      ADDS     r1,r1,#7
        0x0800529a:    2007        .       MOVS     r0,#7
        0x0800529c:    4381        .C      BICS     r1,r1,r0
        0x0800529e:    c90c        ..      LDM      r1!,{r2,r3}
        0x080052a0:    3100        .1      ADDS     r1,#0
        0x080052a2:    9111        ..      STR      r1,[sp,#0x44]
        0x080052a4:    e013        ..      B        0x80052ce ; 0x80052ce
        0x080052a6:    9811        ..      LDR      r0,[sp,#0x44]
        0x080052a8:    c802        ..      LDM      r0!,{r1}
        0x080052aa:    9011        ..      STR      r0,[sp,#0x44]
        0x080052ac:    2900        .)      CMP      r1,#0
        0x080052ae:    9108        ..      STR      r1,[sp,#0x20]
        0x080052b0:    d42e        ..      BMI      0x8005310 ; 0x8005310
        0x080052b2:    9813        ..      LDR      r0,[sp,#0x4c]
        0x080052b4:    2800        .(      CMP      r0,#0
        0x080052b6:    d100        ..      BNE      0x80052ba ; 0x80052ba
        0x080052b8:    e0c4        ..      B        0x8005444 ; 0x8005444
        0x080052ba:    a816        ..      ADD      r0,sp,#0x58
        0x080052bc:    212b        +!      MOVS     r1,#0x2b
        0x080052be:    7001        .p      STRB     r1,[r0,#0]
        0x080052c0:    9908        ..      LDR      r1,[sp,#0x20]
        0x080052c2:    460a        .F      MOV      r2,r1
        0x080052c4:    e029        ).      B        0x800531a ; 0x800531a
        0x080052c6:    9811        ..      LDR      r0,[sp,#0x44]
        0x080052c8:    c804        ..      LDM      r0!,{r2}
        0x080052ca:    9011        ..      STR      r0,[sp,#0x44]
        0x080052cc:    2300        .#      MOVS     r3,#0
        0x080052ce:    9e0c        ..      LDR      r6,[sp,#0x30]
        0x080052d0:    200a        .       MOVS     r0,#0xa
        0x080052d2:    9000        ..      STR      r0,[sp,#0]
        0x080052d4:    9d0d        ..      LDR      r5,[sp,#0x34]
        0x080052d6:    9501        ..      STR      r5,[sp,#4]
        0x080052d8:    a816        ..      ADD      r0,sp,#0x58
        0x080052da:    f7fcfc3b    ..;.    BL       _to_x ; 0x8001b54
        0x080052de:    4602        .F      MOV      r2,r0
        0x080052e0:    1c68        h.      ADDS     r0,r5,#1
        0x080052e2:    d000        ..      BEQ      0x80052e6 ; 0x80052e6
        0x080052e4:    2620         &      MOVS     r6,#0x20
        0x080052e6:    2500        .%      MOVS     r5,#0
        0x080052e8:    950f        ..      STR      r5,[sp,#0x3c]
        0x080052ea:    4623        #F      MOV      r3,r4
        0x080052ec:    e062        b.      B        0x80053b4 ; 0x80053b4
        0x080052ee:    a816        ..      ADD      r0,sp,#0x58
        0x080052f0:    212d        -!      MOVS     r1,#0x2d
        0x080052f2:    7001        .p      STRB     r1,[r0,#0]
        0x080052f4:    2100        .!      MOVS     r1,#0
        0x080052f6:    4250        PB      RSBS     r0,r2,#0
        0x080052f8:    4199        .A      SBCS     r1,r1,r3
        0x080052fa:    2401        .$      MOVS     r4,#1
        0x080052fc:    07e4        ..      LSLS     r4,r4,#31
        0x080052fe:    405c        \@      EORS     r4,r4,r3
        0x08005300:    d000        ..      BEQ      0x8005304 ; 0x8005304
        0x08005302:    460b        .F      MOV      r3,r1
        0x08005304:    2c00        .,      CMP      r4,#0
        0x08005306:    9e0c        ..      LDR      r6,[sp,#0x30]
        0x08005308:    d000        ..      BEQ      0x800530c ; 0x800530c
        0x0800530a:    4602        .F      MOV      r2,r0
        0x0800530c:    9214        ..      STR      r2,[sp,#0x50]
        0x0800530e:    e026        &.      B        0x800535e ; 0x800535e
        0x08005310:    a816        ..      ADD      r0,sp,#0x58
        0x08005312:    212d        -!      MOVS     r1,#0x2d
        0x08005314:    7001        .p      STRB     r1,[r0,#0]
        0x08005316:    9908        ..      LDR      r1,[sp,#0x20]
        0x08005318:    424a        JB      RSBS     r2,r1,#0
        0x0800531a:    9c07        ..      LDR      r4,[sp,#0x1c]
        0x0800531c:    9e0c        ..      LDR      r6,[sp,#0x30]
        0x0800531e:    200a        .       MOVS     r0,#0xa
        0x08005320:    9000        ..      STR      r0,[sp,#0]
        0x08005322:    980d        ..      LDR      r0,[sp,#0x34]
        0x08005324:    9001        ..      STR      r0,[sp,#4]
        0x08005326:    9d12        ..      LDR      r5,[sp,#0x48]
        0x08005328:    9813        ..      LDR      r0,[sp,#0x4c]
        0x0800532a:    4305        .C      ORRS     r5,r5,r0
        0x0800532c:    1e68        h.      SUBS     r0,r5,#1
        0x0800532e:    4185        .A      SBCS     r5,r5,r0
        0x08005330:    2300        .#      MOVS     r3,#0
        0x08005332:    2900        .)      CMP      r1,#0
        0x08005334:    d401        ..      BMI      0x800533a ; 0x800533a
        0x08005336:    4618        .F      MOV      r0,r3
        0x08005338:    e000        ..      B        0x800533c ; 0x800533c
        0x0800533a:    2001        .       MOVS     r0,#1
        0x0800533c:    4305        .C      ORRS     r5,r5,r0
        0x0800533e:    4620         F      MOV      r0,r4
        0x08005340:    f7fcfc08    ....    BL       _to_x ; 0x8001b54
        0x08005344:    1820         .      ADDS     r0,r4,r0
        0x08005346:    9b0a        ..      LDR      r3,[sp,#0x28]
        0x08005348:    990d        ..      LDR      r1,[sp,#0x34]
        0x0800534a:    e020         .      B        0x800538e ; 0x800538e
        0x0800534c:    a916        ..      ADD      r1,sp,#0x58
        0x0800534e:    9812        ..      LDR      r0,[sp,#0x48]
        0x08005350:    2800        .(      CMP      r0,#0
        0x08005352:    9e0c        ..      LDR      r6,[sp,#0x30]
        0x08005354:    d100        ..      BNE      0x8005358 ; 0x8005358
        0x08005356:    e083        ..      B        0x8005460 ; 0x8005460
        0x08005358:    a816        ..      ADD      r0,sp,#0x58
        0x0800535a:    2120         !      MOVS     r1,#0x20
        0x0800535c:    7001        .p      STRB     r1,[r0,#0]
        0x0800535e:    9a07        ..      LDR      r2,[sp,#0x1c]
        0x08005360:    9908        ..      LDR      r1,[sp,#0x20]
        0x08005362:    9811        ..      LDR      r0,[sp,#0x44]
        0x08005364:    3008        .0      ADDS     r0,r0,#8
        0x08005366:    9011        ..      STR      r0,[sp,#0x44]
        0x08005368:    200a        .       MOVS     r0,#0xa
        0x0800536a:    9000        ..      STR      r0,[sp,#0]
        0x0800536c:    980d        ..      LDR      r0,[sp,#0x34]
        0x0800536e:    9001        ..      STR      r0,[sp,#4]
        0x08005370:    9c12        ..      LDR      r4,[sp,#0x48]
        0x08005372:    9813        ..      LDR      r0,[sp,#0x4c]
        0x08005374:    4304        .C      ORRS     r4,r4,r0
        0x08005376:    1e60        `.      SUBS     r0,r4,#1
        0x08005378:    4184        .A      SBCS     r4,r4,r0
        0x0800537a:    0fcd        ..      LSRS     r5,r1,#31
        0x0800537c:    4325        %C      ORRS     r5,r5,r4
        0x0800537e:    4614        .F      MOV      r4,r2
        0x08005380:    4610        .F      MOV      r0,r2
        0x08005382:    9a14        ..      LDR      r2,[sp,#0x50]
        0x08005384:    f7fcfbe6    ....    BL       _to_x ; 0x8001b54
        0x08005388:    990d        ..      LDR      r1,[sp,#0x34]
        0x0800538a:    1820         .      ADDS     r0,r4,r0
        0x0800538c:    9b0a        ..      LDR      r3,[sp,#0x28]
        0x0800538e:    1c49        I.      ADDS     r1,r1,#1
        0x08005390:    d000        ..      BEQ      0x8005394 ; 0x8005394
        0x08005392:    2620         &      MOVS     r6,#0x20
        0x08005394:    a916        ..      ADD      r1,sp,#0x58
        0x08005396:    1a42        B.      SUBS     r2,r0,r1
        0x08005398:    2000        .       MOVS     r0,#0
        0x0800539a:    900f        ..      STR      r0,[sp,#0x3c]
        0x0800539c:    e00a        ..      B        0x80053b4 ; 0x80053b4
        0x0800539e:    a816        ..      ADD      r0,sp,#0x58
        0x080053a0:    2100        .!      MOVS     r1,#0
        0x080053a2:    7041        Ap      STRB     r1,[r0,#1]
        0x080053a4:    2201        ."      MOVS     r2,#1
        0x080053a6:    9e0c        ..      LDR      r6,[sp,#0x30]
        0x080053a8:    9c0d        ..      LDR      r4,[sp,#0x34]
        0x080053aa:    1c60        `.      ADDS     r0,r4,#1
        0x080053ac:    d000        ..      BEQ      0x80053b0 ; 0x80053b0
        0x080053ae:    2620         &      MOVS     r6,#0x20
        0x080053b0:    2500        .%      MOVS     r5,#0
        0x080053b2:    9b0a        ..      LDR      r3,[sp,#0x28]
        0x080053b4:    2ac8        .*      CMP      r2,#0xc8
        0x080053b6:    dc55        U.      BGT      0x8005464 ; 0x8005464
        0x080053b8:    4297        .B      CMP      r7,r2
        0x080053ba:    dd0d        ..      BLE      0x80053d8 ; 0x80053d8
        0x080053bc:    9815        ..      LDR      r0,[sp,#0x54]
        0x080053be:    2800        .(      CMP      r0,#0
        0x080053c0:    d021        !.      BEQ      0x8005406 ; 0x8005406
        0x080053c2:    a816        ..      ADD      r0,sp,#0x58
        0x080053c4:    1880        ..      ADDS     r0,r0,r2
        0x080053c6:    1ab9        ..      SUBS     r1,r7,r2
        0x080053c8:    2220         "      MOVS     r2,#0x20
        0x080053ca:    461c        .F      MOV      r4,r3
        0x080053cc:    f7fbf9b8    ....    BL       __aeabi_memset ; 0x8000740
        0x080053d0:    4623        #F      MOV      r3,r4
        0x080053d2:    463d        =F      MOV      r5,r7
        0x080053d4:    9e09        ..      LDR      r6,[sp,#0x24]
        0x080053d6:    e002        ..      B        0x80053de ; 0x80053de
        0x080053d8:    4617        .F      MOV      r7,r2
        0x080053da:    9e09        ..      LDR      r6,[sp,#0x24]
        0x080053dc:    9d0f        ..      LDR      r5,[sp,#0x3c]
        0x080053de:    2f01        ./      CMP      r7,#1
        0x080053e0:    da00        ..      BGE      0x80053e4 ; 0x80053e4
        0x080053e2:    e582        ..      B        0x8004eea ; z_prf + 34
        0x080053e4:    930a        ..      STR      r3,[sp,#0x28]
        0x080053e6:    980b        ..      LDR      r0,[sp,#0x2c]
        0x080053e8:    1838        8.      ADDS     r0,r7,r0
        0x080053ea:    900b        ..      STR      r0,[sp,#0x2c]
        0x080053ec:    ac16        ..      ADD      r4,sp,#0x58
        0x080053ee:    7820         x      LDRB     r0,[r4,#0]
        0x080053f0:    4631        1F      MOV      r1,r6
        0x080053f2:    9a10        ..      LDR      r2,[sp,#0x40]
        0x080053f4:    4790        .G      BLX      r2
        0x080053f6:    1c40        @.      ADDS     r0,r0,#1
        0x080053f8:    d034        4.      BEQ      0x8005464 ; 0x8005464
        0x080053fa:    1e7f        ..      SUBS     r7,r7,#1
        0x080053fc:    1c64        d.      ADDS     r4,r4,#1
        0x080053fe:    2f00        ./      CMP      r7,#0
        0x08005400:    d1f5        ..      BNE      0x80053ee ; 0x80053ee
        0x08005402:    9b0a        ..      LDR      r3,[sp,#0x28]
        0x08005404:    e571        q.      B        0x8004eea ; z_prf + 34
        0x08005406:    930a        ..      STR      r3,[sp,#0x28]
        0x08005408:    1abc        ..      SUBS     r4,r7,r2
        0x0800540a:    a916        ..      ADD      r1,sp,#0x58
        0x0800540c:    1908        ..      ADDS     r0,r1,r4
        0x0800540e:    9215        ..      STR      r2,[sp,#0x54]
        0x08005410:    1c52        R.      ADDS     r2,r2,#1
        0x08005412:    f7fbf96d    ..m.    BL       __aeabi_memmove ; 0x80006f0
        0x08005416:    b2f2        ..      UXTB     r2,r6
        0x08005418:    2a20         *      CMP      r2,#0x20
        0x0800541a:    d100        ..      BNE      0x800541e ; 0x800541e
        0x0800541c:    2500        .%      MOVS     r5,#0
        0x0800541e:    9b0a        ..      LDR      r3,[sp,#0x28]
        0x08005420:    2c01        .,      CMP      r4,#1
        0x08005422:    9e09        ..      LDR      r6,[sp,#0x24]
        0x08005424:    dbdb        ..      BLT      0x80053de ; 0x80053de
        0x08005426:    a816        ..      ADD      r0,sp,#0x58
        0x08005428:    1940        @.      ADDS     r0,r0,r5
        0x0800542a:    19e9        ..      ADDS     r1,r5,r7
        0x0800542c:    9b15        ..      LDR      r3,[sp,#0x54]
        0x0800542e:    1acc        ..      SUBS     r4,r1,r3
        0x08005430:    1c69        i.      ADDS     r1,r5,#1
        0x08005432:    428c        .B      CMP      r4,r1
        0x08005434:    dc00        ..      BGT      0x8005438 ; 0x8005438
        0x08005436:    460c        .F      MOV      r4,r1
        0x08005438:    1b61        a.      SUBS     r1,r4,r5
        0x0800543a:    f7fbf981    ....    BL       __aeabi_memset ; 0x8000740
        0x0800543e:    4625        %F      MOV      r5,r4
        0x08005440:    9b0a        ..      LDR      r3,[sp,#0x28]
        0x08005442:    e7cc        ..      B        0x80053de ; 0x80053de
        0x08005444:    ac16        ..      ADD      r4,sp,#0x58
        0x08005446:    9812        ..      LDR      r0,[sp,#0x48]
        0x08005448:    2800        .(      CMP      r0,#0
        0x0800544a:    460a        .F      MOV      r2,r1
        0x0800544c:    9e0c        ..      LDR      r6,[sp,#0x30]
        0x0800544e:    d100        ..      BNE      0x8005452 ; 0x8005452
        0x08005450:    e765        e.      B        0x800531e ; 0x800531e
        0x08005452:    a816        ..      ADD      r0,sp,#0x58
        0x08005454:    2120         !      MOVS     r1,#0x20
        0x08005456:    7001        .p      STRB     r1,[r0,#0]
        0x08005458:    9908        ..      LDR      r1,[sp,#0x20]
        0x0800545a:    460a        .F      MOV      r2,r1
        0x0800545c:    9c07        ..      LDR      r4,[sp,#0x1c]
        0x0800545e:    e75e        ^.      B        0x800531e ; 0x800531e
        0x08005460:    460a        .F      MOV      r2,r1
        0x08005462:    e77d        }.      B        0x8005360 ; 0x8005360
        0x08005464:    980e        ..      LDR      r0,[sp,#0x38]
        0x08005466:    900b        ..      STR      r0,[sp,#0x2c]
        0x08005468:    980b        ..      LDR      r0,[sp,#0x2c]
        0x0800546a:    b049        I.      ADD      sp,sp,#0x124
        0x0800546c:    bdf0        ..      POP      {r4-r7,pc}
        0x0800546e:    46c0        .F      MOV      r8,r8
    $d.9
    __arm_cp.1_2
        0x08005470:    00007830    0x..    DCD    30768
    $t
    $Ven$TT$L$$i2c_isr
        0x08005474:    b403        ..      PUSH     {r0,r1}
        0x08005476:    4801        .H      LDR      r0,[pc,#4] ; [0x800547c] = 0x20010231
        0x08005478:    9001        ..      STR      r0,[sp,#4]
        0x0800547a:    bd01        ..      POP      {r0,pc}
    $d
        0x0800547c:    20010231    1..     DCD    536937009
    $t
    $Ven$TT$L$$critical_section_start
        0x08005480:    b403        ..      PUSH     {r0,r1}
        0x08005482:    4801        .H      LDR      r0,[pc,#4] ; [0x8005488] = 0x20010001
        0x08005484:    9001        ..      STR      r0,[sp,#4]
        0x08005486:    bd01        ..      POP      {r0,pc}
    $d
        0x08005488:    20010001    ...     DCD    536936449
    $t
    $Ven$TT$L$$critical_section_end
        0x0800548c:    b403        ..      PUSH     {r0,r1}
        0x0800548e:    4801        .H      LDR      r0,[pc,#4] ; [0x8005494] = 0x20010025
        0x08005490:    9001        ..      STR      r0,[sp,#4]
        0x08005492:    bd01        ..      POP      {r0,pc}
    $d
        0x08005494:    20010025    %..     DCD    536936485
    $t
    $Ven$TT$L$$spifls_get_flash_uid
        0x08005498:    b403        ..      PUSH     {r0,r1}
        0x0800549a:    4801        .H      LDR      r0,[pc,#4] ; [0x80054a0] = 0x20010261
        0x0800549c:    9001        ..      STR      r0,[sp,#4]
        0x0800549e:    bd01        ..      POP      {r0,pc}
    $d
        0x080054a0:    20010261    a..     DCD    536937057
    $d.realdata
    .constdata
    ddiv_reciptbl
    x$fpl$usenofp
    __I$use$fp
        0x080054a4:    7e7f8080    ...~    DCD    2122285184
        0x080054a8:    7a7b7c7d    }|{z    DCD    2054913149
        0x080054ac:    76777879    yxwv    DCD    1987541113
        0x080054b0:    73747576    vuts    DCD    1937012086
        0x080054b4:    70717172    rqqp    DCD    1886482802
        0x080054b8:    6d6e6e6f    onnm    DCD    1835953775
        0x080054bc:    6a6b6c6c    llkj    DCD    1785425004
        0x080054c0:    6868696a    jihh    DCD    1751673194
        0x080054c4:    65666667    gffe    DCD    1701209703
        0x080054c8:    63636464    ddcc    DCD    1667458148
        0x080054cc:    60616162    baa`    DCD    1616994658
        0x080054d0:    5e5f5f60    `__^    DCD    1583308640
        0x080054d4:    5c5d5d5e    ^]]\    DCD    1549622622
        0x080054d8:    5a5b5b5c    \[[Z    DCD    1515936604
        0x080054dc:    5859595a    ZYYX    DCD    1482250586
        0x080054e0:    56575758    XWWV    DCD    1448564568
        0x080054e4:    55555556    VUUU    DCD    1431655766
        0x080054e8:    53535454    TTSS    DCD    1397970004
        0x080054ec:    51525252    RRRQ    DCD    1364349522
        0x080054f0:    50505051    QPPP    DCD    1347440721
        0x080054f4:    4e4f4f4f    OOON    DCD    1313820495
        0x080054f8:    4d4d4d4e    NMMM    DCD    1296911694
        0x080054fc:    4b4c4c4c    LLLK    DCD    1263291468
        0x08005500:    4a4a4b4b    KKJJ    DCD    1246382923
        0x08005504:    4949494a    JIII    DCD    1229539658
        0x08005508:    47484848    HHHG    DCD    1195919432
        0x0800550c:    46474747    GGGF    DCD    1179076423
        0x08005510:    45454646    FFEE    DCD    1162167878
        0x08005514:    44444445    EDDD    DCD    1145324613
        0x08005518:    43434344    DCCC    DCD    1128481604
        0x0800551c:    42424243    CBBB    DCD    1111638595
        0x08005520:    41414142    BAAA    DCD    1094795586
        0x08005524:    00000000    ....    DCD    0
        0x08005528:    00000101    ....    DCD    257
        0x0800552c:    40011000    ...@    DCD    1073811456
        0x08005530:    40010000    ...@    DCD    1073807360
        0x08005534:    40010008    ...@    DCD    1073807368
        0x08005538:    4001000c    ...@    DCD    1073807372
        0x0800553c:    02070100    ....    DCD    34013440
        0x08005540:    00070207    ....    DCD    459271
        0x08005544:    00000000    ....    DCD    0
        0x08005548:    00000000    ....    DCD    0
        0x0800554c:    00000000    ....    DCD    0
        0x08005550:    00000000    ....    DCD    0
        0x08005554:    00000000    ....    DCD    0
        0x08005558:    00000000    ....    DCD    0
        0x0800555c:    00000000    ....    DCD    0
        0x08005560:    00000000    ....    DCD    0
        0x08005564:    00000000    ....    DCD    0
        0x08005568:    00000000    ....    DCD    0
        0x0800556c:    00000000    ....    DCD    0
        0x08005570:    00000000    ....    DCD    0
        0x08005574:    00000000    ....    DCD    0
        0x08005578:    00000000    ....    DCD    0
        0x0800557c:    00000000    ....    DCD    0
        0x08005580:    00000000    ....    DCD    0
        0x08005584:    00000000    ....    DCD    0
        0x08005588:    00000000    ....    DCD    0
        0x0800558c:    00000000    ....    DCD    0
        0x08005590:    00000000    ....    DCD    0
        0x08005594:    00000000    ....    DCD    0
        0x08005598:    00000000    ....    DCD    0
        0x0800559c:    00000000    ....    DCD    0
        0x080055a0:    00000000    ....    DCD    0
        0x080055a4:    00000000    ....    DCD    0
        0x080055a8:    00000000    ....    DCD    0
        0x080055ac:    00000000    ....    DCD    0
        0x080055b0:    00000000    ....    DCD    0
        0x080055b4:    00000000    ....    DCD    0
        0x080055b8:    00000000    ....    DCD    0
        0x080055bc:    00000000    ....    DCD    0
        0x080055c0:    00000000    ....    DCD    0
        0x080055c4:    00000000    ....    DCD    0
        0x080055c8:    00000000    ....    DCD    0
        0x080055cc:    00000000    ....    DCD    0
        0x080055d0:    00000000    ....    DCD    0
        0x080055d4:    00000000    ....    DCD    0
        0x080055d8:    00000000    ....    DCD    0
        0x080055dc:    00000000    ....    DCD    0
        0x080055e0:    00000000    ....    DCD    0
        0x080055e4:    00000000    ....    DCD    0
        0x080055e8:    00000000    ....    DCD    0
        0x080055ec:    00005dc8    .]..    DCD    24008
        0x080055f0:    00000001    ....    DCD    1
        0x080055f4:    00000001    ....    DCD    1
        0x080055f8:    0000006c    l...    DCD    108
        0x080055fc:    00000873    s...    DCD    2163
        0x08005600:    000003d2    ....    DCD    978
        0x08005604:    00000000    ....    DCD    0
        0x08005608:    00000000    ....    DCD    0
        0x0800560c:    00000000    ....    DCD    0
        0x08005610:    00000000    ....    DCD    0
        0x08005614:    00000001    ....    DCD    1
        0x08005618:    00000002    ....    DCD    2
        0x0800561c:    00000000    ....    DCD    0
        0x08005620:    00000000    ....    DCD    0
        0x08005624:    00000000    ....    DCD    0
        0x08005628:    00000000    ....    DCD    0
        0x0800562c:    00000000    ....    DCD    0
        0x08005630:    00000000    ....    DCD    0
        0x08005634:    00000000    ....    DCD    0
        0x08005638:    00000000    ....    DCD    0
        0x0800563c:    00000000    ....    DCD    0
        0x08005640:    00000000    ....    DCD    0
        0x08005644:    00000000    ....    DCD    0
        0x08005648:    00000000    ....    DCD    0
        0x0800564c:    00000000    ....    DCD    0
        0x08005650:    00000000    ....    DCD    0
        0x08005654:    02020707    ....    DCD    33687303
        0x08005658:    00000001    ....    DCD    1
        0x0800565c:    00000064    d...    DCD    100
        0x08005660:    00000000    ....    DCD    0
        0x08005664:    00000000    ....    DCD    0
        0x08005668:    00000000    ....    DCD    0
        0x0800566c:    00000000    ....    DCD    0
        0x08005670:    00000000    ....    DCD    0
        0x08005674:    00000000    ....    DCD    0
        0x08005678:    00000000    ....    DCD    0
        0x0800567c:    00000000    ....    DCD    0
        0x08005680:    00000000    ....    DCD    0
        0x08005684:    00000000    ....    DCD    0
        0x08005688:    00000000    ....    DCD    0
        0x0800568c:    00000000    ....    DCD    0
        0x08005690:    00000000    ....    DCD    0
        0x08005694:    00000000    ....    DCD    0
        0x08005698:    00000000    ....    DCD    0
        0x0800569c:    00000000    ....    DCD    0
        0x080056a0:    00000000    ....    DCD    0
        0x080056a4:    00000000    ....    DCD    0
        0x080056a8:    00000000    ....    DCD    0
        0x080056ac:    00000000    ....    DCD    0
        0x080056b0:    00000000    ....    DCD    0
        0x080056b4:    00000000    ....    DCD    0
        0x080056b8:    00000000    ....    DCD    0
        0x080056bc:    00000000    ....    DCD    0
        0x080056c0:    00000000    ....    DCD    0
        0x080056c4:    00000001    ....    DCD    1
        0x080056c8:    00005fb4    ._..    DCD    24500
        0x080056cc:    00000001    ....    DCD    1
        0x080056d0:    00000000    ....    DCD    0
        0x080056d4:    00000001    ....    DCD    1
        0x080056d8:    01000001    ....    DCD    16777217
        0x080056dc:    00002303    .#..    DCD    8963
        0x080056e0:    00000000    ....    DCD    0
        0x080056e4:    00000000    ....    DCD    0
    m_xtal_freq
        0x080056e8:    01e84800    .H..    DCD    32000000
        0x080056ec:    018cba80    ....    DCD    26000000
    stg_trim
        0x080056f0:    00101f08    ....    DCD    1056520
        0x080056f4:    00030006    ....    DCD    196614
    m_uart_hwd
        0x080056f8:    40006000    .`.@    DCD    1073766400
        0x080056fc:    40007000    .p.@    DCD    1073770496
        0x08005700:    40008000    ...@    DCD    1073774592
    ramrun_image
        0x08005704:    20010720     ..     DCD    536938272
        0x08005708:    20008181    ...     DCD    536904065
        0x0800570c:    2000869d    ...     DCD    536905373
        0x08005710:    2000818b    ...     DCD    536904075
        0x08005714:    00000000    ....    DCD    0
        0x08005718:    00000000    ....    DCD    0
        0x0800571c:    00000000    ....    DCD    0
        0x08005720:    00000000    ....    DCD    0
        0x08005724:    00000000    ....    DCD    0
        0x08005728:    00000000    ....    DCD    0
        0x0800572c:    00000000    ....    DCD    0
        0x08005730:    200086ad    ...     DCD    536905389
        0x08005734:    00000000    ....    DCD    0
        0x08005738:    00000000    ....    DCD    0
        0x0800573c:    2000869f    ...     DCD    536905375
        0x08005740:    200086af    ...     DCD    536905391
        0x08005744:    200086f9    ...     DCD    536905465
        0x08005748:    20008703    ...     DCD    536905475
        0x0800574c:    2000870d    ...     DCD    536905485
        0x08005750:    20008717    ...     DCD    536905495
        0x08005754:    2000862f    /..     DCD    536905263
        0x08005758:    20008721    !..     DCD    536905505
        0x0800575c:    2000872b    +..     DCD    536905515
        0x08005760:    20008735    5..     DCD    536905525
        0x08005764:    200086a9    ...     DCD    536905385
        0x08005768:    200086ab    ...     DCD    536905387
        0x0800576c:    20008685    ...     DCD    536905349
        0x08005770:    2000867d    }..     DCD    536905341
        0x08005774:    20008193    ...     DCD    536904083
        0x08005778:    2000862d    -..     DCD    536905261
        0x0800577c:    200086a1    ...     DCD    536905377
        0x08005780:    20008193    ...     DCD    536904083
        0x08005784:    20008193    ...     DCD    536904083
        0x08005788:    2000868d    ...     DCD    536905357
        0x0800578c:    20008193    ...     DCD    536904083
        0x08005790:    20008625    %..     DCD    536905253
        0x08005794:    20008193    ...     DCD    536904083
        0x08005798:    20008193    ...     DCD    536904083
        0x0800579c:    20008695    ...     DCD    536905365
        0x080057a0:    20008193    ...     DCD    536904083
        0x080057a4:    20008637    7..     DCD    536905271
        0x080057a8:    20008641    A..     DCD    536905281
        0x080057ac:    2000864b    K..     DCD    536905291
        0x080057b0:    20008655    U..     DCD    536905301
        0x080057b4:    2000865f    _..     DCD    536905311
        0x080057b8:    20008669    i..     DCD    536905321
        0x080057bc:    20008673    s..     DCD    536905331
        0x080057c0:    20008623    #..     DCD    536905251
        0x080057c4:    f802f000    ....    DCD    4160942080
        0x080057c8:    f84bf000    ..K.    DCD    4165726208
        0x080057cc:    c830a00c    ..0.    DCD    3358629900
        0x080057d0:    18243808    .8$.    DCD    405026824
        0x080057d4:    1e67182d    -.g.    DCD    510072877
        0x080057d8:    46ab46a2    .F.F    DCD    1185629858
        0x080057dc:    465d4654    TF]F    DCD    1180517972
        0x080057e0:    d10142ac    .B..    DCD    3506520748
        0x080057e4:    f83df000    ..=.    DCD    4164808704
        0x080057e8:    3e0f467e    ~F.>    DCD    1041188478
        0x080057ec:    cc0f46b6    .F..    DCD    3423553206
        0x080057f0:    42332601    .&3B    DCD    1110648321
        0x080057f4:    1afbd000    ....    DCD    452710400
        0x080057f8:    46a24333    3C.F    DCD    1185039155
        0x080057fc:    471846ab    .F.G    DCD    1192773291
        0x08005800:    000018ec    ....    DCD    6380
        0x08005804:    0000192c    ,...    DCD    6444
        0x08005808:    d3023a10    .:..    DCD    3540138512
        0x0800580c:    c178c878    x.x.    DCD    3245918328
        0x08005810:    0752d8fa    ..R.    DCD    122870010
        0x08005814:    c830d301    ..0.    DCD    3358642945
        0x08005818:    d501c130    0...    DCD    3573662000
        0x0800581c:    600c6804    .h.`    DCD    1611425796
        0x08005820:    00004770    pG..    DCD    18288
        0x08005824:    24002300    .#.$    DCD    603988736
        0x08005828:    26002500    .%.&    DCD    637543680
        0x0800582c:    d3013a10    .:..    DCD    3540072976
        0x08005830:    d8fbc178    x...    DCD    3640377720
        0x08005834:    d3000752    R...    DCD    3539994450
        0x08005838:    d500c130    0...    DCD    3573596464
        0x0800583c:    4770600b    .`pG    DCD    1198546955
        0x08005840:    2964b510    ..d)    DCD    694465808
        0x08005844:    f000d102    ....    DCD    4026585346
        0x08005848:    bd10f8a9    ....    DCD    3172006057
        0x0800584c:    d1022973    s)..    DCD    3506579827
        0x08005850:    f9fff000    ....    DCD    4194299904
        0x08005854:    2000bd10    ...     DCD    536919312
        0x08005858:    b51fbd10    ....    DCD    3038756112
        0x0800585c:    b510bd1f    ....    DCD    3037773087
        0x08005860:    4804bd10    ...H    DCD    1208270096
        0x08005864:    f7ff4685    .F..    DCD    4160702085
        0x08005868:    f000fff8    ....    DCD    4026597368
        0x0800586c:    f000ff85    ....    DCD    4026597253
        0x08005870:    0000fa35    5...    DCD    64053
        0x08005874:    20020000    ...     DCD    537001984
        0x08005878:    f7ffb403    ....    DCD    4160730115
        0x0800587c:    bc03fff0    ....    DCD    3154378736
        0x08005880:    fadff000    ....    DCD    4208979968
        0x08005884:    47804807    .H.G    DCD    1199589383
        0x08005888:    47004807    .H.G    DCD    1191200775
        0x0800588c:    e7fee7fe    ....    DCD    3892242430
        0x08005890:    e7fee7fe    ....    DCD    3892242430
        0x08005894:    e7fee7fe    ....    DCD    3892242430
        0x08005898:    49054804    .H.I    DCD    1225082884
        0x0800589c:    4b064a05    .J.K    DCD    1258703365
        0x080058a0:    00004770    pG..    DCD    18288
        0x080058a4:    200086b1    ...     DCD    536905393
        0x080058a8:    200080c1    ...     DCD    536903873
        0x080058ac:    20010420     ..     DCD    536937504
        0x080058b0:    20010720     ..     DCD    536938272
        0x080058b4:    20010520     ..     DCD    536937760
        0x080058b8:    20010520     ..     DCD    536937760
        0x080058bc:    00004770    pG..    DCD    18288
        0x080058c0:    4905b40f    ...I    DCD    1225110543
        0x080058c4:    aa03b510    ....    DCD    2852369680
        0x080058c8:    f0009802    ....    DCD    4026570754
        0x080058cc:    bc10f9c7    ....    DCD    3155229127
        0x080058d0:    b004bc08    ....    DCD    2953100296
        0x080058d4:    00004718    .G..    DCD    18200
        0x080058d8:    200102a8    ...     DCD    536937128
        0x080058dc:    460eb5f8    ...F    DCD    1175369208
        0x080058e0:    20004604    .F.     DCD    536888836
        0x080058e4:    46206220     b F    DCD    1176527392
        0x080058e8:    478868e1    .h.G    DCD    1200122081
        0x080058ec:    d0292800    .().    DCD    3492358144
        0x080058f0:    d0022825    %(..    DCD    3489802277
        0x080058f4:    68a16862    bh.h    DCD    1755408482
        0x080058f8:    68e1e020     ..h    DCD    1759633440
        0x080058fc:    27004620     F.'    DCD    654329376
        0x08005900:    00054788    .G..    DCD    345992
        0x08005904:    4628d01e    ..(F    DCD    1177079838
        0x08005908:    28193841    A8.(    DCD    672741441
        0x0800590c:    2701d802    ...'    DCD    654432258
        0x08005910:    352002ff    .. 5    DCD    891290367
        0x08005914:    46204632    2F F    DCD    1176520242
        0x08005918:    46296027    '`)F    DCD    1177116711
        0x0800591c:    ff90f7ff    ....    DCD    4287690751
        0x08005920:    d0082800    .(..    DCD    3490195456
        0x08005924:    d0042801    .(..    DCD    3489933313
        0x08005928:    08f61df6    ....    DCD    150347254
        0x0800592c:    360800f6    ...6    DCD    906494198
        0x08005930:    1d36e7d9    ..6.    DCD    490137561
        0x08005934:    6862e7d7    ..bh    DCD    1751312343
        0x08005938:    68a14628    (F.h    DCD    1755399720
        0x0800593c:    6a204790    .G j    DCD    1780500368
        0x08005940:    e7cf1c40    @...    DCD    3889110080
        0x08005944:    bdf86a20     j..    DCD    3187173920
        0x08005948:    460cb570    p..F    DCD    1175238000
        0x0800594c:    2a014605    .F.*    DCD    704726533
        0x08005950:    7828d005    ..(x    DCD    2015940613
        0x08005954:    d5000680    ....    DCD    3573548672
        0x08005958:    230069ea    .i.#    DCD    587229674
        0x0800595c:    2301e002    ...#    DCD    587325442
        0x08005960:    1c5be005    ..[.    DCD    475783173
        0x08005964:    d2024293    .B..    DCD    3523363475
        0x08005968:    28005ce0    .\.(    DCD    671112416
        0x0800596c:    69a8d1f9    ...i    DCD    1772671481
        0x08005970:    1ac018e6    ....    DCD    448796902
        0x08005974:    6a2861a8    .a(j    DCD    1781031336
        0x08005978:    622818c0    ..(b    DCD    1646794944
        0x0800597c:    46c04628    (F.F    DCD    1187005992
        0x08005980:    e00446c0    .F..    DCD    3758376640
        0x08005984:    7820686a    jh x    DCD    2015389802
        0x08005988:    1c6468a9    .hd.    DCD    476342441
        0x0800598c:    42b44790    .G.B    DCD    1119111056
        0x08005990:    4628d3f8    ..(F    DCD    1177080824
        0x08005994:    46c046c0    .F.F    DCD    1187006144
        0x08005998:    0000bd70    p...    DCD    48496
        0x0800599c:    2500b5f7    ...%    DCD    620803575
        0x080059a0:    68102975    u).h    DCD    1745889653
        0x080059a4:    a6149900    ....    DCD    2786367744
        0x080059a8:    46c0d011    ...F    DCD    1187041297
        0x080059ac:    280046c0    .F.(    DCD    671106752
        0x080059b0:    4240da02    ..@B    DCD    1111546370
        0x080059b4:    e008a611    ....    DCD    3758663185
        0x080059b8:    68099900    ...h    DCD    1745459456
        0x080059bc:    d501078a    ....    DCD    3573614474
        0x080059c0:    e002a60f    ....    DCD    3758269967
        0x080059c4:    d5040749    I...    DCD    3573811017
        0x080059c8:    2501a60e    ...%    DCD    620865038
        0x080059cc:    46c0e001    ...F    DCD    1187045377
        0x080059d0:    9f0046c0    .F..    DCD    2667595456
        0x080059d4:    37242400    .$$7    DCD    925115392
        0x080059d8:    f000e004    ....    DCD    4026589188
        0x080059dc:    3130f953    S.01    DCD    825293139
        0x080059e0:    1c645539    9Ud.    DCD    476337465
        0x080059e4:    d1f82800    .(..    DCD    3522701312
        0x080059e8:    4632462b    +F2F    DCD    1177699883
        0x080059ec:    98004621    !F..    DCD    2550154785
        0x080059f0:    f8c4f000    ....    DCD    4173656064
        0x080059f4:    0000bdfe    ....    DCD    48638
        0x080059f8:    00000000    ....    DCD    0
        0x080059fc:    0000002d    -...    DCD    45
        0x08005a00:    0000002b    +...    DCD    43
        0x08005a04:    00000020     ...    DCD    32
        0x08005a08:    09032200    ."..    DCD    151200256
        0x08005a0c:    d32c428b    .B,.    DCD    3542893195
        0x08005a10:    428b0a03    ...B    DCD    1116408323
        0x08005a14:    2300d311    ...#    DCD    587256593
        0x08005a18:    e04e469c    .FN.    DCD    3763226268
        0x08005a1c:    430b4603    .F.C    DCD    1124812291
        0x08005a20:    2200d43c    <.."    DCD    570479676
        0x08005a24:    428b0843    C..B    DCD    1116407875
        0x08005a28:    0903d331    1...    DCD    151245617
        0x08005a2c:    d31c428b    .B..    DCD    3541844619
        0x08005a30:    428b0a03    ...B    DCD    1116408323
        0x08005a34:    4694d301    ...F    DCD    1184158465
        0x08005a38:    09c3e03f    ?...    DCD    163831871
        0x08005a3c:    d301428b    .B..    DCD    3540075147
        0x08005a40:    1ac001cb    ....    DCD    448790987
        0x08005a44:    09834152    RA..    DCD    159596882
        0x08005a48:    d301428b    .B..    DCD    3540075147
        0x08005a4c:    1ac0018b    ....    DCD    448790923
        0x08005a50:    09434152    RAC.    DCD    155402578
        0x08005a54:    d301428b    .B..    DCD    3540075147
        0x08005a58:    1ac0014b    K...    DCD    448790859
        0x08005a5c:    09034152    RA..    DCD    151208274
        0x08005a60:    d301428b    .B..    DCD    3540075147
        0x08005a64:    1ac0010b    ....    DCD    448790795
        0x08005a68:    08c34152    RA..    DCD    147013970
        0x08005a6c:    d301428b    .B..    DCD    3540075147
        0x08005a70:    1ac000cb    ....    DCD    448790731
        0x08005a74:    08834152    RA..    DCD    142819666
        0x08005a78:    d301428b    .B..    DCD    3540075147
        0x08005a7c:    1ac0008b    ....    DCD    448790667
        0x08005a80:    08434152    RAC.    DCD    138625362
        0x08005a84:    d301428b    .B..    DCD    3540075147
        0x08005a88:    1ac0004b    K...    DCD    448790603
        0x08005a8c:    1a414152    RAA.    DCD    440484178
        0x08005a90:    4601d200    ...F    DCD    1174524416
        0x08005a94:    46104152    RA.F    DCD    1175470418
        0x08005a98:    e05d4770    pG].    DCD    3764209520
        0x08005a9c:    d0000fca    ....    DCD    3489664970
        0x08005aa0:    10034249    IB..    DCD    268649033
        0x08005aa4:    4240d300    ..@B    DCD    1111544576
        0x08005aa8:    469c4053    S@.F    DCD    1184645203
        0x08005aac:    09032200    ."..    DCD    151200256
        0x08005ab0:    d32d428b    .B-.    DCD    3542958731
        0x08005ab4:    428b0a03    ...B    DCD    1116408323
        0x08005ab8:    0189d312    ....    DCD    25809682
        0x08005abc:    ba1222fc    ."..    DCD    3121750780
        0x08005ac0:    428b0a03    ...B    DCD    1116408323
        0x08005ac4:    0189d30c    ....    DCD    25809676
        0x08005ac8:    428b1192    ...B    DCD    1116410258
        0x08005acc:    0189d308    ....    DCD    25809672
        0x08005ad0:    428b1192    ...B    DCD    1116410258
        0x08005ad4:    0189d304    ....    DCD    25809668
        0x08005ad8:    1192d03a    :...    DCD    294834234
        0x08005adc:    0989e000    ....    DCD    160030720
        0x08005ae0:    428b09c3    ...B    DCD    1116408259
        0x08005ae4:    01cbd301    ....    DCD    30135041
        0x08005ae8:    41521ac0    ..RA    DCD    1095899840
        0x08005aec:    428b0983    ...B    DCD    1116408195
        0x08005af0:    018bd301    ....    DCD    25940737
        0x08005af4:    41521ac0    ..RA    DCD    1095899840
        0x08005af8:    428b0943    C..B    DCD    1116408131
        0x08005afc:    014bd301    ..K.    DCD    21746433
        0x08005b00:    41521ac0    ..RA    DCD    1095899840
        0x08005b04:    428b0903    ...B    DCD    1116408067
        0x08005b08:    010bd301    ....    DCD    17552129
        0x08005b0c:    41521ac0    ..RA    DCD    1095899840
        0x08005b10:    428b08c3    ...B    DCD    1116408003
        0x08005b14:    00cbd301    ....    DCD    13357825
        0x08005b18:    41521ac0    ..RA    DCD    1095899840
        0x08005b1c:    428b0883    ...B    DCD    1116407939
        0x08005b20:    008bd301    ....    DCD    9163521
        0x08005b24:    41521ac0    ..RA    DCD    1095899840
        0x08005b28:    0843d2d9    ..C.    DCD    138662617
        0x08005b2c:    d301428b    .B..    DCD    3540075147
        0x08005b30:    1ac0004b    K...    DCD    448790603
        0x08005b34:    1a414152    RAA.    DCD    440484178
        0x08005b38:    4601d200    ...F    DCD    1174524416
        0x08005b3c:    46104152    RA.F    DCD    1175470418
        0x08005b40:    105b4663    cF[.    DCD    274417251
        0x08005b44:    4240d301    ..@B    DCD    1111544577
        0x08005b48:    d5002b00    .+..    DCD    3573558016
        0x08005b4c:    47704249    IBpG    DCD    1198539337
        0x08005b50:    105b4663    cF[.    DCD    274417251
        0x08005b54:    4240d300    ..@B    DCD    1111544576
        0x08005b58:    4905b501    ...I    DCD    1225110785
        0x08005b5c:    dc022800    .(..    DCD    3691128832
        0x08005b60:    40081c49    I..@    DCD    1074273353
        0x08005b64:    4608e000    ...F    DCD    1174986752
        0x08005b68:    46c046c0    .F.F    DCD    1187006144
        0x08005b6c:    bf00bd02    ....    DCD    3204496642
        0x08005b70:    7fffffff    ....    DCD    2147483647
        0x08005b74:    47704770    pGpG    DCD    1198540656
        0x08005b78:    47704770    pGpG    DCD    1198540656
        0x08005b7c:    4604b5ff    ...F    DCD    1174713855
        0x08005b80:    b081460d    .F..    DCD    2961262093
        0x08005b84:    90003024    $0..    DCD    2415931428
        0x08005b88:    06886821    !h..    DCD    109602849
        0x08005b8c:    2210d504    ..."    DCD    571528452
        0x08005b90:    439169e0    .i.C    DCD    1133603296
        0x08005b94:    e0006021    !`..    DCD    3758120993
        0x08005b98:    42a82001    . .B    DCD    1118314497
        0x08005b9c:    1b47dd01    ..G.    DCD    457694465
        0x08005ba0:    2700e000    ...'    DCD    654368768
        0x08005ba4:    69a19804    ...i    DCD    1772197892
        0x08005ba8:    1810197a    z...    DCD    403708282
        0x08005bac:    61a01a08    ...a    DCD    1637882376
        0x08005bb0:    06c07820     x..    DCD    113276960
        0x08005bb4:    4620d402    .. F    DCD    1176556546
        0x08005bb8:    46c046c0    .F.F    DCD    1187006144
        0x08005bbc:    e0082600    .&..    DCD    3758630400
        0x08005bc0:    68629803    ..bh    DCD    1751291907
        0x08005bc4:    5d8068a1    .h.]    DCD    1568696481
        0x08005bc8:    6a204790    .G j    DCD    1780500368
        0x08005bcc:    1c761c40    @.v.    DCD    477502528
        0x08005bd0:    98046220     b..    DCD    2550424096
        0x08005bd4:    dbf34286    .B..    DCD    3690152582
        0x08005bd8:    06c07820     x..    DCD    113276960
        0x08005bdc:    4620d50a    .. F    DCD    1176556810
        0x08005be0:    46c046c0    .F.F    DCD    1187006144
        0x08005be4:    6862e006    ..bh    DCD    1751310342
        0x08005be8:    203068a1    .h0     DCD    540043425
        0x08005bec:    6a204790    .G j    DCD    1780500368
        0x08005bf0:    62201c40    @. b    DCD    1646271552
        0x08005bf4:    1e7f4638    8F..    DCD    511657528
        0x08005bf8:    dcf42800    .(..    DCD    3706988544
        0x08005bfc:    9800e007    ....    DCD    2550194183
        0x08005c00:    68a16862    bh.h    DCD    1755408482
        0x08005c04:    47905d40    @].G    DCD    1200643392
        0x08005c08:    1c406a20     j@.    DCD    473983520
        0x08005c0c:    46286220     b(F    DCD    1177051680
        0x08005c10:    28001e6d    m..(    DCD    671096429
        0x08005c14:    4620dcf3    .. F    DCD    1176558835
        0x08005c18:    46c046c0    .F.F    DCD    1187006144
        0x08005c1c:    06007820     x..    DCD    100694048
        0x08005c20:    2002d502    ...     DCD    537056514
        0x08005c24:    bdf0b005    ....    DCD    3186667525
        0x08005c28:    e7fb2001    . ..    DCD    3891994625
        0x08005c2c:    6943b510    ..Ci    DCD    1766044944
        0x08005c30:    d0022b00    .+..    DCD    3489803008
        0x08005c34:    46c046c0    .F.F    DCD    1187006144
        0x08005c38:    f7ffe001    ....    DCD    4160741377
        0x08005c3c:    2001fe85    ...     DCD    537001605
        0x08005c40:    7812bd10    ...x    DCD    2014493968
        0x08005c44:    31244601    .F$1    DCD    824460801
        0x08005c48:    2200700a    .p."    DCD    570454026
        0x08005c4c:    2201704a    Jp."    DCD    570519626
        0x08005c50:    6811e7ec    ...h    DCD    1746003948
        0x08005c54:    43d22200    .".C    DCD    1137844736
        0x08005c58:    0000e7e8    ....    DCD    59368
        0x08005c5c:    b5704b08    .Kp.    DCD    3044035336
        0x08005c60:    447b460d    .F{D    DCD    1148929549
        0x08005c64:    f827f000    ..'.    DCD    4163366912
        0x08005c68:    46284604    .F(F    DCD    1177044484
        0x08005c6c:    fad6f000    ....    DCD    4208390144
        0x08005c70:    d0022800    .(..    DCD    3489802240
        0x08005c74:    43c02000    . .C    DCD    1136664576
        0x08005c78:    4620bd70    p. F    DCD    1176550768
        0x08005c7c:    0000bd70    p...    DCD    48496
        0x08005c80:    0000068f    ....    DCD    1679
        0x08005c84:    08804601    .F..    DCD    142624257
        0x08005c88:    09021a08    ....    DCD    151132680
        0x08005c8c:    0a021810    ....    DCD    167909392
        0x08005c90:    0c021810    ....    DCD    201463824
        0x08005c94:    08c01810    ....    DCD    146806800
        0x08005c98:    18120082    ....    DCD    403832962
        0x08005c9c:    1a890052    R...    DCD    445186130
        0x08005ca0:    1c40e001    ..@.    DCD    474013697
        0x08005ca4:    290a390a    .9.)    DCD    688535818
        0x08005ca8:    4770d2fb    ..pG    DCD    1198576379
        0x08005cac:    1c4a6901    .iJ.    DCD    474638593
        0x08005cb0:    78086102    .a.x    DCD    2013815042
        0x08005cb4:    b5004770    pG..    DCD    3036694384
        0x08005cb8:    9102b08f    ....    DCD    2432872591
        0x08005cbc:    91052100    .!..    DCD    2433032448
        0x08005cc0:    93014905    .I..    DCD    2466334981
        0x08005cc4:    91034479    yD..    DCD    2432910457
        0x08005cc8:    90044611    .F..    DCD    2416199185
        0x08005ccc:    f7ff4668    hF..    DCD    4160702056
        0x08005cd0:    b00ffe05    ....    DCD    2953838085
        0x08005cd4:    0000bd00    ....    DCD    48384
        0x08005cd8:    ffffffe5    ....    DCD    4294967269
        0x08005cdc:    4604b510    ...F    DCD    1174713616
        0x08005ce0:    46c046c0    .F.F    DCD    1187006144
        0x08005ce4:    f7ff4620     F..    DCD    4160701984
        0x08005ce8:    bd10fdc7    ....    DCD    3172007367
        0x08005cec:    188cb530    0...    DCD    411874608
        0x08005cf0:    1c407802    .x@.    DCD    473987074
        0x08005cf4:    0f1b0713    ....    DCD    253429523
        0x08005cf8:    7803d101    ...x    DCD    2013516033
        0x08005cfc:    09121c40    @...    DCD    152181824
        0x08005d00:    7802d106    ...x    DCD    2013450502
        0x08005d04:    e0031c40    @...    DCD    3758300224
        0x08005d08:    1c407805    .x@.    DCD    473987077
        0x08005d0c:    1c49700d    .pI.    DCD    474574861
        0x08005d10:    d1f91e5b    [...    DCD    3522764379
        0x08005d14:    700be001    ...p    DCD    1879826433
        0x08005d18:    1e521c49    I.R.    DCD    508697673
        0x08005d1c:    42a1d1fb    ...B    DCD    1117901307
        0x08005d20:    2000d3e6    ...     DCD    536925158
        0x08005d24:    4770bd30    0.pG    DCD    1198570800
        0x08005d28:    f000b580    ....    DCD    4026578304
        0x08005d2c:    bd80f88b    ....    DCD    3179346059
        0x08005d30:    b5804770    pG..    DCD    3045082992
        0x08005d34:    fa0af000    ....    DCD    4195020800
        0x08005d38:    b580bd80    ....    DCD    3045113216
        0x08005d3c:    f0002000    . ..    DCD    4026540032
        0x08005d40:    bd80fb3f    ?...    DCD    3179346751
        0x08005d44:    2001b580    ...     DCD    536982912
        0x08005d48:    fb3af000    ..:.    DCD    4214943744
        0x08005d4c:    b580bd80    ....    DCD    3045113216
        0x08005d50:    f0002002    . ..    DCD    4026540034
        0x08005d54:    bd80fb35    5...    DCD    3179346741
        0x08005d58:    2003b580    ...     DCD    537113984
        0x08005d5c:    fb30f000    ..0.    DCD    4214288384
        0x08005d60:    b580bd80    ....    DCD    3045113216
        0x08005d64:    f0002004    . ..    DCD    4026540036
        0x08005d68:    bd80fb2b    +...    DCD    3179346731
        0x08005d6c:    2005b580    ...     DCD    537245056
        0x08005d70:    fb26f000    ..&.    DCD    4213633024
        0x08005d74:    b580bd80    ....    DCD    3045113216
        0x08005d78:    f0002006    . ..    DCD    4026540038
        0x08005d7c:    bd80fb21    !...    DCD    3179346721
        0x08005d80:    f000b580    ....    DCD    4026578304
        0x08005d84:    bd80fb25    %...    DCD    3179346725
        0x08005d88:    f007b580    ....    DCD    4027037056
        0x08005d8c:    bd80fdd3    ....    DCD    3179347411
        0x08005d90:    f000b580    ....    DCD    4026578304
        0x08005d94:    bd80fcbb    ....    DCD    3179347131
        0x08005d98:    f000b580    ....    DCD    4026578304
        0x08005d9c:    bd80fcc1    ....    DCD    3179347137
        0x08005da0:    47704770    pGpG    DCD    1198540656
        0x08005da4:    f000b580    ....    DCD    4026578304
        0x08005da8:    bd80fe8d    ....    DCD    3179347597
        0x08005dac:    47704770    pGpG    DCD    1198540656
        0x08005db0:    47704770    pGpG    DCD    1198540656
        0x08005db4:    480cb580    ...H    DCD    1208792448
        0x08005db8:    6001490c    .I.`    DCD    1610696972
        0x08005dbc:    fdf2f000    ....    DCD    4260556800
        0x08005dc0:    01000901    ....    DCD    16779521
        0x08005dc4:    b2c01840    @...    DCD    2998933568
        0x08005dc8:    d8012803    .(..    DCD    3623954435
        0x08005dcc:    f99ef000    ....    DCD    4187942912
        0x08005dd0:    211f4807    .H.!    DCD    555698183
        0x08005dd4:    f3bf6001    .`..    DCD    4089405441
        0x08005dd8:    f3bf8f4f    O...    DCD    4089417551
        0x08005ddc:    b6628f6f    o.b.    DCD    3059912559
        0x08005de0:    49054804    .H.I    DCD    1225082884
        0x08005de4:    bd806001    .`..    DCD    3179307009
        0x08005de8:    e000ed08    ....    DCD    3758157064
        0x08005dec:    20008000    ...     DCD    536903680
        0x08005df0:    e000e180    ....    DCD    3758154112
        0x08005df4:    20010260    `..     DCD    536937056
        0x08005df8:    05f5e100    ....    DCD    100000000
        0x08005dfc:    2000b580    ...     DCD    536917376
        0x08005e00:    f874f001    ..t.    DCD    4168413185
        0x08005e04:    b580bd80    ....    DCD    3045113216
        0x08005e08:    f0012001    . ..    DCD    4026605569
        0x08005e0c:    bd80f86f    o...    DCD    3179346031
        0x08005e10:    2002b580    ...     DCD    537048448
        0x08005e14:    f86af001    ..j.    DCD    4167757825
        0x08005e18:    b580bd80    ....    DCD    3045113216
        0x08005e1c:    f0012003    . ..    DCD    4026605571
        0x08005e20:    bd80f865    e...    DCD    3179346021
        0x08005e24:    2000b580    ...     DCD    536917376
        0x08005e28:    f8c6f001    ....    DCD    4173787137
        0x08005e2c:    b580bd80    ....    DCD    3045113216
        0x08005e30:    f0012001    . ..    DCD    4026605569
        0x08005e34:    bd80f8c1    ....    DCD    3179346113
        0x08005e38:    2002b580    ...     DCD    537048448
        0x08005e3c:    f8bcf001    ....    DCD    4173131777
        0x08005e40:    e7febd80    ....    DCD    3892231552
        0x08005e44:    4807b580    ...H    DCD    1208464768
        0x08005e48:    06c97841    Ax..    DCD    113866817
        0x08005e4c:    7842d509    ..Bx    DCD    2017645833
        0x08005e50:    68094905    .I.h    DCD    1745438981
        0x08005e54:    29007800    .x.)    DCD    687896576
        0x08005e58:    0712d003    ....    DCD    118673411
        0x08005e5c:    18100d12    ....    DCD    403705106
        0x08005e60:    bd804788    .G..    DCD    3179300744
        0x08005e64:    40103834    48.@    DCD    1074804788
        0x08005e68:    2001031c    ...     DCD    536937244
        0x08005e6c:    2001b580    ...     DCD    536982912
        0x08005e70:    49040340    @..I    DCD    1224999744
        0x08005e74:    4302680a    .h.C    DCD    1124231178
        0x08005e78:    4803600a    .`.H    DCD    1208180746
        0x08005e7c:    47806800    .h.G    DCD    1199597568
        0x08005e80:    46c0bd80    ...F    DCD    1187036544
        0x08005e84:    40010034    4..@    DCD    1073807412
        0x08005e88:    20010308    ...     DCD    536937224
        0x08005e8c:    6800489b    .H.h    DCD    1744849051
        0x08005e90:    46c04770    pG.F    DCD    1187006320
        0x08005e94:    b083b5f0    ....    DCD    2961421808
        0x08005e98:    28004e50    PN.(    DCD    671108688
        0x08005e9c:    4604d005    ...F    DCD    1174720517
        0x08005ea0:    28022701    .'.(    DCD    671229697
        0x08005ea4:    2004d00b    ...     DCD    537186315
        0x08005ea8:    2003e00a    ...     DCD    537124874
        0x08005eac:    68310700    ..1h    DCD    1748043520
        0x08005eb0:    60314381    .C1`    DCD    1613841281
        0x08005eb4:    0200207d    } ..    DCD    33562749
        0x08005eb8:    60084990    .I.`    DCD    1611155856
        0x08005ebc:    04b8e08b    ....    DCD    79224971
        0x08005ec0:    43026832    2h.C    DCD    1124231218
        0x08005ec4:    68b26032    2`.h    DCD    1756520498
        0x08005ec8:    60b24302    .C.`    DCD    1622295298
        0x08005ecc:    430268f2    .h.C    DCD    1124231410
        0x08005ed0:    2c0260f2    .`.,    DCD    738353394
        0x08005ed4:    487ed101    ..~H    DCD    1216270593
        0x08005ed8:    2c021c87    ...,    DCD    738335879
        0x08005edc:    4d7dd001    ..}M    DCD    1300090881
        0x08005ee0:    4d79e000    ..yM    DCD    1299832832
        0x08005ee4:    f7ff4628    (F..    DCD    4160701992
        0x08005ee8:    0401fd8f    ....    DCD    67239311
        0x08005eec:    d0070c49    I...    DCD    3490122825
        0x08005ef0:    4976b282    ..vI    DCD    1232515714
        0x08005ef4:    d003428a    .B..    DCD    3489874570
        0x08005ef8:    d00b2c02    .,..    DCD    3490393090
        0x08005efc:    e00b4938    8I..    DCD    3758836024
        0x08005f00:    43386830    0h8C    DCD    1127770160
        0x08005f04:    68b06030    0`.h    DCD    1756389424
        0x08005f08:    60b04338    8C.`    DCD    1622164280
        0x08005f0c:    433868f0    .h8C    DCD    1127770352
        0x08005f10:    e04f60f0    .`O.    DCD    3763298544
        0x08005f14:    050921ff    .!..    DCD    84484607
        0x08005f18:    2c029202    ...,    DCD    738365954
        0x08005f1c:    2204d001    ..."    DCD    570740737
        0x08005f20:    2214e000    ..."    DCD    571793408
        0x08005f24:    40084090    .@.@    DCD    1074282640
        0x08005f28:    d0012c02    .,..    DCD    3489737730
        0x08005f2c:    e000496a    jI..    DCD    3758115178
        0x08005f30:    6832492c    ,I2h    DCD    1748125996
        0x08005f34:    4302400a    .@.C    DCD    1124220938
        0x08005f38:    22026032    2`."    DCD    570581042
        0x08005f3c:    d0012c02    .,..    DCD    3489737730
        0x08005f40:    e0014613    .F..    DCD    3758179859
        0x08005f44:    045b2301    .#[.    DCD    73081601
        0x08005f48:    431f6837    7h.C    DCD    1126131767
        0x08005f4c:    43d26037    7`.C    DCD    1137860663
        0x08005f50:    91012c02    .,..    DCD    2432773122
        0x08005f54:    4617d001    ...F    DCD    1175965697
        0x08005f58:    4f23e000    ..#O    DCD    1327751168
        0x08005f5c:    40396831    1h9@    DCD    1077504049
        0x08005f60:    2c026031    1`.,    DCD    738353201
        0x08005f64:    d0019500    ....    DCD    3489764608
        0x08005f68:    e0001c52    R...    DCD    3758103634
        0x08005f6c:    68314a1f    .J1h    DCD    1748060703
        0x08005f70:    60314011    .@1`    DCD    1613840401
        0x08005f74:    9d0168b1    .h..    DCD    2634115249
        0x08005f78:    43014029    )@.C    DCD    1124155433
        0x08005f7c:    68b160b1    .`.h    DCD    1756455089
        0x08005f80:    60b14319    .C.`    DCD    1622229785
        0x08005f84:    403968b1    .h9@    DCD    1077504177
        0x08005f88:    68b160b1    .`.h    DCD    1756455089
        0x08005f8c:    60b14011    .@.`    DCD    1622229009
        0x08005f90:    402968f1    .h)@    DCD    1076455665
        0x08005f94:    60f14301    .C.`    DCD    1626424065
        0x08005f98:    431868f0    .h.C    DCD    1125673200
        0x08005f9c:    68f060f0    .`.h    DCD    1760583920
        0x08005fa0:    60f04038    8@.`    DCD    1626357816
        0x08005fa4:    401068f0    .h.@    DCD    1074817264
        0x08005fa8:    980060f0    .`..    DCD    2550161648
        0x08005fac:    f7ff9902    ....    DCD    4160723202
        0x08005fb0:    4605fd2b    +..F    DCD    1174797611
        0x08005fb4:    60054851    QH.`    DCD    1610958929
        0x08005fb8:    21016830    0h.!    DCD    553740336
        0x08005fbc:    d1032c02    .,..    DCD    3506646018
        0x08005fc0:    43080749    I..C    DCD    1124599625
        0x08005fc4:    e0066030    0`..    DCD    3758514224
        0x08005fc8:    4310070a    ...C    DCD    1125123850
        0x08005fcc:    07486030    0`H.    DCD    122183728
        0x08005fd0:    43816831    1h.C    DCD    1132554289
        0x08005fd4:    b0036031    1`..    DCD    2953011249
        0x08005fd8:    46c0bdf0    ...F    DCD    1187036656
        0x08005fdc:    40105008    .P.@    DCD    1074810888
        0x08005fe0:    00003ff0    .?..    DCD    16368
        0x08005fe4:    f00fffff    ....    DCD    4027580415
        0x08005fe8:    fffdffff    ....    DCD    4294836223
        0x08005fec:    fffeffff    ....    DCD    4294901759
        0x08005ff0:    2802b5b0    ...(    DCD    671266224
        0x08005ff4:    2801d00a    ...(    DCD    671207434
        0x08005ff8:    2800d02b    +..(    DCD    671141931
        0x08005ffc:    2001d152    R..     DCD    536990034
        0x08006000:    4a300701    ..0J    DCD    1244661505
        0x08006004:    68131f12    ...h    DCD    1746083602
        0x08006008:    e054438b    .CT.    DCD    3763618699
        0x0800600c:    04a82501    .%..    DCD    78128385
        0x08006010:    68224c2c    ,L"h    DCD    1747078188
        0x08006014:    60224302    .C"`    DCD    1612858114
        0x08006018:    f7ff482b    +H..    DCD    4160702507
        0x0800601c:    0401fcf5    ....    DCD    67239157
        0x08006020:    68210c49    I.!h    DCD    1746996297
        0x08006024:    4a29d036    6.)J    DCD    1244254262
        0x08006028:    4293b283    ...B    DCD    1116975747
        0x0800602c:    22ffd032    2.."    DCD    587190322
        0x08006030:    43910512    ...C    DCD    1133577490
        0x08006034:    09000600    ....    DCD    150996480
        0x08006038:    60201808    .. `    DCD    1612716040
        0x0800603c:    68210468    h.!h    DCD    1746994280
        0x08006040:    60214301    .C!`    DCD    1612792577
        0x08006044:    43816821    !h.C    DCD    1132554273
        0x08006048:    04286021    !`(.    DCD    69754913
        0x0800604c:    43816821    !h.C    DCD    1132554273
        0x08006050:    4c1ce023    #..L    DCD    1276960803
        0x08006054:    22046820     h."    DCD    570714144
        0x08006058:    60224302    .C"`    DCD    1612858114
        0x0800605c:    f7ff481d    .H..    DCD    4160702493
        0x08006060:    0401fcd3    ....    DCD    67239123
        0x08006064:    68210c49    I.!h    DCD    1746996297
        0x08006068:    4a18d01d    ...J    DCD    1243140125
        0x0800606c:    4293b283    ...B    DCD    1116975747
        0x08006070:    4a19d019    ...J    DCD    1243205657
        0x08006074:    05804011    .@..    DCD    92291089
        0x08006078:    18080c80    ....    DCD    403180672
        0x0800607c:    68206020     ` h    DCD    1746952224
        0x08006080:    43082102    .!.C    DCD    1124606210
        0x08006084:    68206020     ` h    DCD    1746952224
        0x08006088:    60204388    .C `    DCD    1612727176
        0x0800608c:    20016821    !h.     DCD    536963105
        0x08006090:    e00a4381    .C..    DCD    3758769025
        0x08006094:    1c80480e    .H..    DCD    478169102
        0x08006098:    60214301    .C!`    DCD    1612792577
        0x0800609c:    68210768    h.!h    DCD    1746995048
        0x080060a0:    60214301    .C!`    DCD    1612792577
        0x080060a4:    2001bdb0    ...     DCD    536985008
        0x080060a8:    60214301    .C!`    DCD    1612792577
        0x080060ac:    07012001    . ..    DCD    117514241
        0x080060b0:    68131f22    "..h    DCD    1746083618
        0x080060b4:    6013430b    .C.`    DCD    1611875083
        0x080060b8:    68110740    @..h    DCD    1745946432
        0x080060bc:    60114381    .C.`    DCD    1611744129
        0x080060c0:    46c0bdb0    ...F    DCD    1187036592
        0x080060c4:    4010500c    .P.@    DCD    1074810892
        0x080060c8:    18cba800    ....    DCD    416000000
        0x080060cc:    0000ffff    ....    DCD    65535
        0x080060d0:    0000fffe    ....    DCD    65534
        0x080060d4:    01e84800    .H..    DCD    32000000
        0x080060d8:    ffffc00f    ....    DCD    4294950927
        0x080060dc:    f000b580    ....    DCD    4026578304
        0x080060e0:    1e41f889    ..A.    DCD    507639945
        0x080060e4:    49084188    .A.I    DCD    1225277832
        0x080060e8:    00807008    .p..    DCD    8417288
        0x080060ec:    58084902    .I.X    DCD    1476937986
        0x080060f0:    60084902    .I.`    DCD    1611155714
        0x080060f4:    46c0bd80    ...F    DCD    1187036544
        0x080060f8:    200099d4    ...     DCD    536910292
        0x080060fc:    20010334    4..     DCD    536937268
        0x08006100:    78004801    .H.x    DCD    2013284353
        0x08006104:    46c04770    pG.F    DCD    1187006320
        0x08006108:    2001041f    ...     DCD    536937503
        0x0800610c:    78014803    .H.x    DCD    2013349891
        0x08006110:    400a22f0    .".@    DCD    1074406128
        0x08006114:    7002320a    .2.p    DCD    1879192074
        0x08006118:    46c04770    pG.F    DCD    1187006320
        0x0800611c:    40103456    V4.@    DCD    1074803798
        0x08006120:    f000b580    ....    DCD    4026578304
        0x08006124:    bd80f97d    }...    DCD    3179346301
        0x08006128:    f000b580    ....    DCD    4026578304
        0x0800612c:    bd80f981    ....    DCD    3179346305
        0x08006130:    4a022100    .!.J    DCD    1241653504
        0x08006134:    60416002    .`A`    DCD    1614897154
        0x08006138:    46c04770    pG.F    DCD    1187006320
        0x0800613c:    01000102    ....    DCD    16777474
        0x08006140:    492300c0    ..#I    DCD    1227030720
        0x08006144:    68401808    ..@h    DCD    1749030920
        0x08006148:    47706840    @hpG    DCD    1198549056
        0x0800614c:    4c20b510    .. L    DCD    1277211920
        0x08006150:    69416860    `hAi    DCD    1765894240
        0x08006154:    d0052900    .)..    DCD    3489999104
        0x08006158:    60c12101    .!.`    DCD    1623269633
        0x0800615c:    28006820     h.(    DCD    671115296
        0x08006160:    4780d000    ...G    DCD    1199624192
        0x08006164:    694168e0    .hAi    DCD    1765894368
        0x08006168:    d0052900    .)..    DCD    3489999104
        0x0800616c:    60c12101    .!.`    DCD    1623269633
        0x08006170:    280068a0    .h.(    DCD    671115424
        0x08006174:    4780d000    ...G    DCD    1199624192
        0x08006178:    46c0bd10    ...F    DCD    1187036432
        0x0800617c:    f000b580    ....    DCD    4026578304
        0x08006180:    bd80fe73    s...    DCD    3179347571
        0x08006184:    00c9b510    ....    DCD    13219088
        0x08006188:    18514a11    .JQ.    DCD    407980561
        0x0800618c:    68426849    IhBh    DCD    1749182537
        0x08006190:    7803600a    .`.x    DCD    2013487114
        0x08006194:    42621e9c    ..bB    DCD    1113726620
        0x08006198:    2b004162    bA.+    DCD    721437026
        0x0800619c:    0192d001    ....    DCD    26398721
        0x080061a0:    2241e000    ..A"    DCD    574742528
        0x080061a4:    009b7883    .x..    DCD    10188931
        0x080061a8:    78c24313    .C.x    DCD    2025997075
        0x080061ac:    0e120752    R...    DCD    236062546
        0x080061b0:    7840431a    .C@x    DCD    2017477402
        0x080061b4:    43100040    @..C    DCD    1125122112
        0x080061b8:    bd106088    .`..    DCD    3171967112
        0x080061bc:    490400c0    ...I    DCD    1224999104
        0x080061c0:    68401808    ..@h    DCD    1749030920
        0x080061c4:    22806881    .h."    DCD    578840705
        0x080061c8:    6082430a    .C.`    DCD    1619149578
        0x080061cc:    46c04770    pG.F    DCD    1187006320
        0x080061d0:    2001026c    l..     DCD    536937068
        0x080061d4:    7f01480f    .H..    DCD    2130790415
        0x080061d8:    400a22fd    .".@    DCD    1074406141
        0x080061dc:    490e7702    .w.I    DCD    1225684738
        0x080061e0:    700a2251    Q".p    DCD    1879712337
        0x080061e4:    07927802    .x..    DCD    127039490
        0x080061e8:    7d48d5fc    ..H}    DCD    2101925372
        0x080061ec:    0fc00780    ....    DCD    264243072
        0x080061f0:    46c04770    pG.F    DCD    1187006320
        0x080061f4:    7f014807    .H..    DCD    2130790407
        0x080061f8:    400a22fd    .".@    DCD    1074406141
        0x080061fc:    49067702    .w.I    DCD    1225160450
        0x08006200:    700a2251    Q".p    DCD    1879712337
        0x08006204:    07927802    .x..    DCD    127039490
        0x08006208:    7d49d5fc    ..I}    DCD    2101990908
        0x0800620c:    40082001    . .@    DCD    1074274305
        0x08006210:    46c04770    pG.F    DCD    1187006320
        0x08006214:    40103826    &8.@    DCD    1074804774
        0x08006218:    40103801    .8.@    DCD    1074804737
        0x0800621c:    43c02000    . .C    DCD    1136664576
        0x08006220:    00004770    pG..    DCD    18288
        0x08006224:    4a07b510    ...J    DCD    1242019088
        0x08006228:    23036813    .h.#    DCD    587425811
        0x0800622c:    0389079c    ....    DCD    59312028
        0x08006230:    4c051909    ...L    DCD    1275402505
        0x08006234:    0419400c    .@..    DCD    68763660
        0x08006238:    08801840    @...    DCD    142612544
        0x0800623c:    1820b280    .. .    DCD    404796032
        0x08006240:    bd106010    .`..    DCD    3171966992
        0x08006244:    40010010    ...@    DCD    1073807376
        0x08006248:    ffff0000    ....    DCD    4294901760
        0x0800624c:    680a4906    .I.h    DCD    1745504518
        0x08006250:    40134b06    .K.@    DCD    1075006214
        0x08006254:    04922203    ."..    DCD    76685827
        0x08006258:    18800080    ....    DCD    411041920
        0x0800625c:    40024a04    .J.@    DCD    1073891844
        0x08006260:    60081898    ...`    DCD    1611143320
        0x08006264:    46c04770    pG.F    DCD    1187006320
        0x08006268:    40010000    ...@    DCD    1073807360
        0x0800626c:    fff0000f    ....    DCD    4293918735
        0x08006270:    000ffff0    ....    DCD    1048560
        0x08006274:    21024803    .H.!    DCD    553797635
        0x08006278:    48037001    .p.H    DCD    1208184833
        0x0800627c:    1c496881    .hI.    DCD    474572929
        0x08006280:    47706081    .`pG    DCD    1198547073
        0x08006284:    20010318    ...     DCD    536937240
        0x08006288:    20020000    ...     DCD    537001984
        0x0800628c:    1e4ab580    ..J.    DCD    508212608
        0x08006290:    d20a2a02    .*..    DCD    3523881474
        0x08006294:    434a221c    ."JC    DCD    1128931868
        0x08006298:    68094994    .I.h    DCD    1745439124
        0x0800629c:    68c91889    ...h    DCD    1758009481
        0x080062a0:    18090849    I...    DCD    403245129
        0x080062a4:    ffbef7ff    ....    DCD    4290705407
        0x080062a8:    2900bd80    ...)    DCD    687914368
        0x080062ac:    f7ffd1fc    ....    DCD    4160737788
        0x080062b0:    bd80ffcd    ....    DCD    3179347917
        0x080062b4:    6008490e    .I.`    DCD    1611155726
        0x080062b8:    46c04770    pG.F    DCD    1187006320
        0x080062bc:    b081b5f0    ....    DCD    2961290736
        0x080062c0:    25004604    .F.%    DCD    620774916
        0x080062c4:    4f0a4e09    .N.O    DCD    1326075401
        0x080062c8:    40e84620     F.@    DCD    1088964128
        0x080062cc:    d00807c0    ....    DCD    3490187200
        0x080062d0:    02002001    . ..    DCD    33562625
        0x080062d4:    683140a8    .@1h    DCD    1748058280
        0x080062d8:    60314301    .C1`    DCD    1613841153
        0x080062dc:    b2e86839    9h..    DCD    3001575481
        0x080062e0:    1c6d4788    .Gm.    DCD    476923784
        0x080062e4:    d1ef2d04    .-..    DCD    3522112772
        0x080062e8:    bdf0b001    ....    DCD    3186667521
        0x080062ec:    40010034    4..@    DCD    1073807412
        0x080062f0:    2001030c    ...     DCD    536937228
        0x080062f4:    b2c1b580    ....    DCD    2999039360
        0x080062f8:    f0002000    . ..    DCD    4026540032
        0x080062fc:    bd80febd    ....    DCD    3179347645
        0x08006300:    780bb5f0    ...x    DCD    2014033392
        0x08006304:    d0012b03    .+..    DCD    3489737475
        0x08006308:    e000224f    O"..    DCD    3758105167
        0x0800630c:    43d2220f    .".C    DCD    1137844751
        0x08006310:    1e651e5c    \.e.    DCD    509943388
        0x08006314:    006441ac    .Ad.    DCD    6570412
        0x08006318:    784c1912    ..Lx    DCD    2018253074
        0x0800631c:    426e1e65    e.nB    DCD    1114512997
        0x08006320:    00b5416e    nA..    DCD    11878766
        0x08006324:    1ea41952    R...    DCD    514070866
        0x08006328:    41654265    eBeA    DCD    1097155173
        0x0800632c:    191200ec    ....    DCD    420610284
        0x08006330:    d8072809    .(..    DCD    3624347657
        0x08006334:    40852501    .%.@    DCD    1082467585
        0x08006338:    2b024c20     L.+    DCD    721570848
        0x0800633c:    6866d10f    ..fh    DCD    1751568655
        0x08006340:    e00e43ae    .C..    DCD    3759031214
        0x08006344:    d81b2810    .(..    DCD    3625658384
        0x08006348:    3c0a4604    .F.<    DCD    1007306244
        0x0800634c:    2601b2e4    ...&    DCD    637645540
        0x08006350:    4c1940a6    .@.L    DCD    1276723366
        0x08006354:    2b0279a5    .y.+    DCD    721582501
        0x08006358:    4335d014    ..5C    DCD    1127600148
        0x0800635c:    6866e013    ..fh    DCD    1751572499
        0x08006360:    6066432e    .Cf`    DCD    1617314606
        0x08006364:    0eed0785    ....    DCD    250414981
        0x08006368:    40ae26ff    .&.@    DCD    1085155071
        0x0800636c:    400727fc    .'.@    DCD    1074210812
        0x08006370:    68e719e4    ...h    DCD    1759975908
        0x08006374:    b2d243b7    .C..    DCD    3000124343
        0x08006378:    433a40aa    .@:C    DCD    1127891114
        0x0800637c:    e00660e2    .`..    DCD    3758514402
        0x08006380:    e0172201    ."..    DCD    3759612417
        0x08006384:    71a543b5    .C.q    DCD    1906656181
        0x08006388:    55025d03    .].U    DCD    1426218243
        0x0800638c:    2200780b    .x."    DCD    570456075
        0x08006390:    d00f280c    .(..    DCD    3490654220
        0x08006394:    d10d2b02    .+..    DCD    3507301122
        0x08006398:    d900280c    .(..    DCD    3640666124
        0x0800639c:    06401e40    @.@.    DCD    104865344
        0x080063a0:    78890e00    ...x    DCD    2022247936
        0x080063a4:    23034081    .@.#    DCD    587415681
        0x080063a8:    48044083    .@.H    DCD    1208238211
        0x080063ac:    439c6804    .h.C    DCD    1134323716
        0x080063b0:    6004430c    .C.`    DCD    1610892044
        0x080063b4:    bdf04610    .F..    DCD    3186640400
        0x080063b8:    40103844    D8.@    DCD    1074804804
        0x080063bc:    40105030    0P.@    DCD    1074810928
        0x080063c0:    0080b580    ....    DCD    8435072
        0x080063c4:    5808490c    .I.X    DCD    1476937996
        0x080063c8:    d0002800    .(..    DCD    3489671168
        0x080063cc:    bd804780    .G..    DCD    3179300736
        0x080063d0:    4808b570    p..H    DCD    1208530288
        0x080063d4:    24006805    .h.$    DCD    604006405
        0x080063d8:    07e84e07    .N..    DCD    132664839
        0x080063dc:    5930d003    ..0Y    DCD    1496371203
        0x080063e0:    d0002800    .(..    DCD    3489671168
        0x080063e4:    1d244780    .G$.    DCD    488916864
        0x080063e8:    0c450428    (.E.    DCD    205849640
        0x080063ec:    d1f42c40    @,..    DCD    3522440256
        0x080063f0:    46c0bd70    p..F    DCD    1187036528
        0x080063f4:    40104038    8@.@    DCD    1074806840
        0x080063f8:    20010338    8..     DCD    536937272
        0x080063fc:    4604b510    ...F    DCD    1174713616
        0x08006400:    fe6cf7ff    ..l.    DCD    4268554239
        0x08006404:    fe7cf7ff    ..|.    DCD    4269602815
        0x08006408:    41881e41    A..A    DCD    1099439681
        0x0800640c:    70084903    .I.p    DCD    1879591171
        0x08006410:    fa44f000    ..D.    DCD    4198821888
        0x08006414:    f0004620     F..    DCD    4026549792
        0x08006418:    bd10f88b    ....    DCD    3172006027
        0x0800641c:    20010330    0..     DCD    536937264
        0x08006420:    217db580    ..}!    DCD    561886592
        0x08006424:    434800c9    ..HC    DCD    1128792265
        0x08006428:    f802f000    ....    DCD    4160942080
        0x0800642c:    0000bd80    ....    DCD    48512
        0x08006430:    b082b5b0    ....    DCD    2961356208
        0x08006434:    f7ff4605    .F..    DCD    4160701957
        0x08006438:    490afd29    )..I    DCD    1225456937
        0x0800643c:    fae4f7ff    ....    DCD    4209309695
        0x08006440:    436c4604    .FlC    DCD    1131169284
        0x08006444:    2001d00b    ...     DCD    536989707
        0x08006448:    fe7af7ff    ..z.    DCD    4269471743
        0x0800644c:    20014605    .F.     DCD    536954373
        0x08006450:    fe76f7ff    ..v.    DCD    4269209599
        0x08006454:    98019001    ....    DCD    2550239233
        0x08006458:    42a01a28    (..B    DCD    1117788712
        0x0800645c:    b002d3f7    ....    DCD    2952975351
        0x08006460:    46c0bdb0    ...F    DCD    1187036592
        0x08006464:    000f4240    @B..    DCD    1000000
        0x08006468:    b082b570    p...    DCD    2961356144
        0x0800646c:    fe86f7ff    ....    DCD    4270258175
        0x08006470:    4628466d    mF(F    DCD    1177044589
        0x08006474:    fe5cf7ff    ..\.    DCD    4267505663
        0x08006478:    702c2401    .$,p    DCD    1881940993
        0x0800647c:    2600806c    l..&    DCD    637567084
        0x08006480:    46314628    (F1F    DCD    1177634344
        0x08006484:    fe7ef7ff    ..~.    DCD    4269733887
        0x08006488:    f7ff4628    (F..    DCD    4160701992
        0x0800648c:    70eefe51    Q..p    DCD    1894710865
        0x08006490:    4628702c    ,p(F    DCD    1177055276
        0x08006494:    f7ff4621    !F..    DCD    4160701985
        0x08006498:    4630fe75    u.0F    DCD    1177615989
        0x0800649c:    fe8ef7ff    ....    DCD    4270782463
        0x080064a0:    f7ff4620     F..    DCD    4160701984
        0x080064a4:    4803fe8b    ...H    DCD    1208221323
        0x080064a8:    60012110    .!.`    DCD    1610686736
        0x080064ac:    60014880    .H.`    DCD    1610696832
        0x080064b0:    bd70b002    ..p.    DCD    3178278914
        0x080064b4:    e000e280    ....    DCD    3758154368
        0x080064b8:    4343231c    .#CC    DCD    1128473372
        0x080064bc:    68004892    .H.h    DCD    1744849042
        0x080064c0:    4b0218c0    ...K    DCD    1258428608
        0x080064c4:    c00e3010    .0..    DCD    3222155280
        0x080064c8:    46c04770    pG.F    DCD    1187006320
        0x080064cc:    20008b89    ...     DCD    536906633
        0x080064d0:    2401b510    ...$    DCD    604091664
        0x080064d4:    f0004620     F..    DCD    4026549792
        0x080064d8:    498bfdf7    ...I    DCD    1233911287
        0x080064dc:    48046008    .`.H    DCD    1208246280
        0x080064e0:    fee8f7ff    ....    DCD    4276680703
        0x080064e4:    497203a0    ..rI    DCD    1232208800
        0x080064e8:    bd106008    .`..    DCD    3171966984
        0x080064ec:    20010310    ...     DCD    536937232
        0x080064f0:    20008fb5    ...     DCD    536907701
        0x080064f4:    4604b510    ...F    DCD    1174713616
        0x080064f8:    fcc0f000    ....    DCD    4240502784
        0x080064fc:    f0004620     F..    DCD    4026549792
        0x08006500:    2000fa57    W..     DCD    536934999
        0x08006504:    b580bd10    ....    DCD    3045113104
        0x08006508:    fb34f000    ..4.    DCD    4214550528
        0x0800650c:    fc3cf000    ..<.    DCD    4231852032
        0x08006510:    fac0f000    ....    DCD    4206948352
        0x08006514:    b580bd80    ....    DCD    3045113216
        0x08006518:    fac2f000    ....    DCD    4207079424
        0x0800651c:    fc10f000    ....    DCD    4228968448
        0x08006520:    fb22f000    ..".    DCD    4213370880
        0x08006524:    b580bd80    ....    DCD    3045113216
        0x08006528:    fc50f000    ..P.    DCD    4233162752
        0x0800652c:    0000bd80    ....    DCD    48512
        0x08006530:    b081b5f0    ....    DCD    2961290736
        0x08006534:    23004601    .F.#    DCD    587220481
        0x08006538:    290543d8    .C.)    DCD    688210904
        0x0800653c:    4e15d828    (..N    DCD    1310054440
        0x08006540:    46254c15    .L%F    DCD    1176849429
        0x08006544:    46c04637    7F.F    DCD    1187006007
        0x08006548:    79094479    yD.y    DCD    2030650489
        0x0800654c:    448f0049    I..D    DCD    1150222409
        0x08006550:    0e040206    ....    DCD    235143686
        0x08006554:    4d120d1f    ...M    DCD    1293028639
        0x08006558:    4c11e001    ...L    DCD    1276239873
        0x0800655c:    93004625    %F..    DCD    2466268709
        0x08006560:    46302602    .&0F    DCD    1177560578
        0x08006564:    f7ff4621    !F..    DCD    4160701985
        0x08006568:    e008fc95    ....    DCD    3758685333
        0x0800656c:    93004f0b    .O..    DCD    2466270987
        0x08006570:    26014634    4F.&    DCD    637617716
        0x08006574:    46214630    0F!F    DCD    1176585776
        0x08006578:    fc8cf7ff    ....    DCD    4237096959
        0x0800657c:    4809463d    =F.H    DCD    1208567357
        0x08006580:    46306004    .`0F    DCD    1177575428
        0x08006584:    f7ff4629    )F..    DCD    4160701993
        0x08006588:    4807fd33    3..H    DCD    1208483123
        0x0800658c:    98006005    .`..    DCD    2550161413
        0x08006590:    bdf0b001    ....    DCD    3186667521
        0x08006594:    01e84800    .H..    DCD    32000000
        0x08006598:    0632ea00    ..2.    DCD    104000000
        0x0800659c:    00f42400    .$..    DCD    16000000
        0x080065a0:    03197500    .u..    DCD    52000000
        0x080065a4:    20010264    d..     DCD    536937060
        0x080065a8:    20010268    h..     DCD    536937064
        0x080065ac:    b081b5f0    ....    DCD    2961290736
        0x080065b0:    d9012802    .(..    DCD    3640731650
        0x080065b4:    e0712002    . q.    DCD    3765510146
        0x080065b8:    4604460d    .F.F    DCD    1174685197
        0x080065bc:    00402081    . @.    DCD    4202625
        0x080065c0:    80084669    iF..    DCD    2148025961
        0x080065c4:    d00d2c02    .,..    DCD    3490524162
        0x080065c8:    d0102c01    .,..    DCD    3490720769
        0x080065cc:    d1202c00    ., .    DCD    3508546560
        0x080065d0:    2700466e    nF.'    DCD    654329454
        0x080065d4:    200670b7    .p.     DCD    537292983
        0x080065d8:    f7ff4631    1F..    DCD    4160702001
        0x080065dc:    70b7fe91    ...p    DCD    1891106449
        0x080065e0:    e0122607    .&..    DCD    3759285767
        0x080065e4:    2601466f    oF.&    DCD    637617775
        0x080065e8:    200070be    .p.     DCD    536899774
        0x080065ec:    466fe009    ..oF    DCD    1181736969
        0x080065f0:    70b82001    . .p    DCD    1891115009
        0x080065f4:    46392009    . 9F    DCD    1178148873
        0x080065f8:    fe82f7ff    ....    DCD    4269996031
        0x080065fc:    70be2603    .&.p    DCD    1891509763
        0x08006600:    46392002    . 9F    DCD    1178148866
        0x08006604:    fe7cf7ff    ..|.    DCD    4269602815
        0x08006608:    466970be    .piF    DCD    1181315262
        0x0800660c:    f7ff4630    0F..    DCD    4160702000
        0x08006610:    00a0fe77    w...    DCD    10550903
        0x08006614:    5808a122    "..X    DCD    1476960546
        0x08006618:    46204780    .G F    DCD    1176520576
        0x0800661c:    fd22f000    ..".    DCD    4246925312
        0x08006620:    f0004620     F..    DCD    4026549792
        0x08006624:    682efd45    E..h    DCD    1747909957
        0x08006628:    fc30f7ff    ..0.    DCD    4231067647
        0x0800662c:    42860900    ...B    DCD    1116080384
        0x08006630:    2001d901    ...     DCD    536992001
        0x08006634:    6829e032    2.)h    DCD    1747574834
        0x08006638:    f0004620     F..    DCD    4026549792
        0x0800663c:    7929fc81    ..)y    DCD    2032794753
        0x08006640:    f0004620     F..    DCD    4026549792
        0x08006644:    7969fc9f    ..iy    DCD    2036989087
        0x08006648:    f0004620     F..    DCD    4026549792
        0x0800664c:    79a9fcf7    ...y    DCD    2041183479
        0x08006650:    f0004620     F..    DCD    4026549792
        0x08006654:    4629fd21    !.)F    DCD    1177156897
        0x08006658:    4620310b    .1 F    DCD    1176514827
        0x0800665c:    fc9cf000    ....    DCD    4238143488
        0x08006660:    462079e9    .y F    DCD    1176533481
        0x08006664:    fd12f000    ....    DCD    4245876736
        0x08006668:    5d00a010    ...]    DCD    1560322064
        0x0800666c:    29007a29    )z.)    DCD    687897129
        0x08006670:    211fd006    ...!    DCD    555732998
        0x08006674:    21014008    .@.!    DCD    553730056
        0x08006678:    480d4081    .@.H    DCD    1208828033
        0x0800667c:    e0096001    .`..    DCD    3758710785
        0x08006680:    4008211f    .!.@    DCD    1074274591
        0x08006684:    40812101    .!.@    DCD    1082204417
        0x08006688:    6001483a    :H.`    DCD    1610696762
        0x0800668c:    8f4ff3bf    ..O.    DCD    2404381631
        0x08006690:    8f6ff3bf    ..o.    DCD    2406478783
        0x08006694:    21204807    .H !    DCD    555763719
        0x08006698:    20005501    .U.     DCD    536892673
        0x0800669c:    bdf0b001    ....    DCD    3186667521
        0x080066a0:    20009791    ...     DCD    536909713
        0x080066a4:    200097a5    ...     DCD    536909733
        0x080066a8:    200097b9    ...     DCD    536909753
        0x080066ac:    00070605    ....    DCD    460293
        0x080066b0:    e000e100    ....    DCD    3758153984
        0x080066b4:    2001041c    ...     DCD    536937500
        0x080066b8:    4604b570    p..F    DCD    1174713712
        0x080066bc:    68304e12    .N0h    DCD    1747996178
        0x080066c0:    d3052c03    .,..    DCD    3540331523
        0x080066c4:    4361211c    .!aC    DCD    1130438940
        0x080066c8:    69401840    @.@i    DCD    1765808192
        0x080066cc:    bd704780    .Gp.    DCD    3178252160
        0x080066d0:    4365251c    .%eC    DCD    1130702108
        0x080066d4:    68c11940    @..h    DCD    1757485376
        0x080066d8:    18516882    .hQ.    DCD    407988354
        0x080066dc:    68426081    .`Bh    DCD    1749180545
        0x080066e0:    d1064291    .B..    DCD    3506848401
        0x080066e4:    47806940    @i.G    DCD    1199597888
        0x080066e8:    194a6831    1hJ.    DCD    424306737
        0x080066ec:    60905948    HY.`    DCD    1620072776
        0x080066f0:    6900e004    ...i    DCD    1761665028
        0x080066f4:    68314780    .G1h    DCD    1748060032
        0x080066f8:    68801948    H..h    DCD    1753225544
        0x080066fc:    698a1949    I..i    DCD    1770658121
        0x08006700:    47904621    !F.G    DCD    1200637473
        0x08006704:    46c0bd70    p..F    DCD    1187036528
        0x08006708:    20010310    ...     DCD    536937232
        0x0800670c:    4803b580    ...H    DCD    1208202624
        0x08006710:    28006800    .h.(    DCD    671115264
        0x08006714:    4780d000    ...G    DCD    1199624192
        0x08006718:    46c0bd80    ...F    DCD    1187036544
        0x0800671c:    200103c4    ...     DCD    536937412
        0x08006720:    78284d12    .M(x    DCD    2015907090
        0x08006724:    43302640    @&0C    DCD    1127228992
        0x08006728:    78287028    (p(x    DCD    2015916072
        0x0800672c:    402024bf    .$ @    DCD    1075848383
        0x08006730:    480f7028    (p.H    DCD    1208971304
        0x08006734:    28006800    .h.(    DCD    671115264
        0x08006738:    4780d000    ...G    DCD    1199624192
        0x0800673c:    43307868    hx0C    DCD    1127250024
        0x08006740:    20017068    hp.     DCD    536965224
        0x08006744:    4a0b0581    ...J    DCD    1242236289
        0x08006748:    f3bf6011    .`..    DCD    4089405457
        0x0800674c:    f3bf8f4f    O...    DCD    4089417551
        0x08006750:    49828f6f    o..I    DCD    1233293167
        0x08006754:    2320780a    .x #    DCD    589330442
        0x08006758:    700b4313    .C.p    DCD    1879786259
        0x0800675c:    4022794a    Jy"@    DCD    1076001098
        0x08006760:    4960714a    Jq`I    DCD    1231057226
        0x08006764:    4302780a    .x.C    DCD    1124235274
        0x08006768:    e7fe700a    .p..    DCD    3892211722
        0x0800676c:    40103842    B8.@    DCD    1074804802
        0x08006770:    200103c8    ...     DCD    536937416
        0x08006774:    e000e180    ....    DCD    3758154112
        0x08006778:    2401b084    ...$    DCD    604090500
        0x0800677c:    f7ff4620     F..    DCD    4160701984
        0x08006780:    f000fe3d    =...    DCD    4026596925
        0x08006784:    2500f8e5    ...%    DCD    620820709
        0x08006788:    f0004628    (F..    DCD    4026549800
        0x0800678c:    f7fff8ad    ....    DCD    4160747693
        0x08006790:    4e2ffe6b    k./N    DCD    1311768171
        0x08006794:    28007830    0x.(    DCD    671119408
        0x08006798:    9502d10d    ....    DCD    2499989773
        0x0800679c:    718da901    ...q    DCD    1905109249
        0x080067a0:    72cc9503    ...r    DCD    1926010115
        0x080067a4:    8088482b    +H..    DCD    2156415019
        0x080067a8:    030020e1    . ..    DCD    50340065
        0x080067ac:    46289001    ..(F    DCD    1177063425
        0x080067b0:    fefcf7ff    ....    DCD    4277991423
        0x080067b4:    20047034    4p.     DCD    537161780
        0x080067b8:    fb50f000    ..P.    DCD    4216385536
        0x080067bc:    46202400    .$ F    DCD    1176511488
        0x080067c0:    fc82f000    ....    DCD    4236439552
        0x080067c4:    4e246802    .h$N    DCD    1311008770
        0x080067c8:    a02460b2    .`$.    DCD    2686738610
        0x080067cc:    f7ffa12a    *...    DCD    4160725290
        0x080067d0:    f7fff877    w...    DCD    4160747639
        0x080067d4:    2501fe7d    }..%    DCD    620887677
        0x080067d8:    46284a2d    -J(F    DCD    1177045549
        0x080067dc:    f7ff4621    !F..    DCD    4160701985
        0x080067e0:    4630fe6b    k.0F    DCD    1177615979
        0x080067e4:    4f2b308c    .0+O    DCD    1328230540
        0x080067e8:    46286038    8`(F    DCD    1177051192
        0x080067ec:    fe82f7ff    ....    DCD    4269996031
        0x080067f0:    46202140    @! F    DCD    1176510784
        0x080067f4:    f95cf000    ..\.    DCD    4183617536
        0x080067f8:    fe95f7ff    ....    DCD    4271241215
        0x080067fc:    fe83f7ff    ....    DCD    4270061567
        0x08006800:    ff80f006    ....    DCD    4286640134
        0x08006804:    4c24683d    =h$L    DCD    1277454397
        0x08006808:    f0067826    &x..    DCD    4026955814
        0x0800680c:    2e00ff8d    ....    DCD    771817357
        0x08006810:    2d00d001    ...-    DCD    755027969
        0x08006814:    bf30d104    ..0.    DCD    3207647492
        0x08006818:    ff74f006    ..t.    DCD    4285853702
        0x0800681c:    e7f3683d    =h..    DCD    3891488829
        0x08006820:    fe79f7ff    ..y.    DCD    4269406207
        0x08006824:    f7ff2003    . ..    DCD    4160692227
        0x08006828:    2000fc7b    {..     DCD    536935547
        0x0800682c:    fc4cf000    ..L.    DCD    4232900608
        0x08006830:    68894909    .I.h    DCD    1753827593
        0x08006834:    20ff6001    .`.     DCD    553607169
        0x08006838:    f000304e    N0..    DCD    4026544206
        0x0800683c:    2004f8a9    ...     DCD    537196713
        0x08006840:    f838f000    ..8.    DCD    4164481024
        0x08006844:    f82cf000    ..,.    DCD    4163694592
        0x08006848:    f83cf000    ..<.    DCD    4164743168
        0x0800684c:    46c0e7fe    ...F    DCD    1187047422
        0x08006850:    20010304    ...     DCD    536937220
        0x08006854:    00000203    ....    DCD    515
        0x08006858:    20020000    ...     DCD    537001984
        0x0800685c:    202c7325    %s,     DCD    539783973
        0x08006860:    75537872    rxSu    DCD    1968404594
        0x08006864:    61724662    bFra    DCD    1634879074
        0x08006868:    6449656d    meId    DCD    1682531693
        0x0800686c:    25203d20     = %    DCD    622869792
        0x08006870:    0a0d2e64    d...    DCD    168636004
        0x08006874:    00000000    ....    DCD    0
        0x08006878:    70656564    deep    DCD    1885693284
        0x0800687c:    656c735f    _sle    DCD    1701606239
        0x08006880:    725f7065    ep_r    DCD    1918857317
        0x08006884:    6d5f7465    et_m    DCD    1834972261
        0x08006888:    6c5f6d65    em_l    DCD    1818193253
        0x0800688c:    0064616f    oad.    DCD    6578543
        0x08006890:    20008b71    q..     DCD    536906609
        0x08006894:    20010314    ...     DCD    536937236
        0x08006898:    20010318    ...     DCD    536937240
        0x0800689c:    00004770    pG..    DCD    18288
        0x080068a0:    78014803    .H.x    DCD    2013349891
        0x080068a4:    400a220f    .".@    DCD    1074405903
        0x080068a8:    70023250    P2.p    DCD    1879192144
        0x080068ac:    46c04770    pG.F    DCD    1187006320
        0x080068b0:    40103457    W4.@    DCD    1074803799
        0x080068b4:    780a4902    .I.x    DCD    2013939970
        0x080068b8:    700a4302    .C.p    DCD    1879720706
        0x080068bc:    46c04770    pG.F    DCD    1187006320
        0x080068c0:    40103419    .4.@    DCD    1074803737
        0x080068c4:    78014825    %H.x    DCD    2013349925
        0x080068c8:    430a2220     ".C    DCD    1124737568
        0x080068cc:    79417002    .pAy    DCD    2034331650
        0x080068d0:    400a22bf    .".@    DCD    1074406079
        0x080068d4:    48037142    Bq.H    DCD    1208185154
        0x080068d8:    22017801    .x."    DCD    570521601
        0x080068dc:    7002430a    .C.p    DCD    1879196426
        0x080068e0:    46c04770    pG.F    DCD    1187006320
        0x080068e4:    40103406    .4.@    DCD    1074803718
        0x080068e8:    4605b570    p..F    DCD    1174779248
        0x080068ec:    78304e16    .N0x    DCD    2016431638
        0x080068f0:    28ff2400    .$.(    DCD    687809536
        0x080068f4:    f7ffd126    &...    DCD    4160737574
        0x080068f8:    2d00fc6d    m..-    DCD    755039341
        0x080068fc:    2800d003    ...(    DCD    671141891
        0x08006900:    2401d101    ...$    DCD    604098817
        0x08006904:    4811e01e    ...H    DCD    1209131038
        0x08006908:    d00f2d01    .-..    DCD    3490655489
        0x0800690c:    d1182d00    .-..    DCD    3508022528
        0x08006910:    221f7801    .x."    DCD    572487681
        0x08006914:    7002400a    .@.p    DCD    1879195658
        0x08006918:    220f7841    Ax."    DCD    571439169
        0x0800691c:    32b0400a    .@.2    DCD    850411530
        0x08006920:    213a7042    Bp:!    DCD    557477954
        0x08006924:    21227081    .p"!    DCD    555905153
        0x08006928:    e00470c1    .p..    DCD    3758387393
        0x0800692c:    220f7841    Ax."    DCD    571439169
        0x08006930:    32e0400a    .@.2    DCD    853557258
        0x08006934:    210b7042    Bp.!    DCD    554397762
        0x08006938:    21207141    Aq !    DCD    555774273
        0x0800693c:    216b7181    .qk!    DCD    560689537
        0x08006940:    703571c1    .q5p    DCD    1882550721
        0x08006944:    bd704620     Fp.    DCD    3178251808
        0x08006948:    2001027d    }..     DCD    536937085
        0x0800694c:    40103456    V4.@    DCD    1074803798
        0x08006950:    78014802    .H.x    DCD    2013349890
        0x08006954:    400a22df    .".@    DCD    1074406111
        0x08006958:    47707002    .ppG    DCD    1198551042
        0x0800695c:    4010344b    K4.@    DCD    1074803787
        0x08006960:    78014805    .H.x    DCD    2013349893
        0x08006964:    400a227f    .".@    DCD    1074406015
        0x08006968:    47707002    .ppG    DCD    1198551042
        0x0800696c:    78014802    .H.x    DCD    2013349890
        0x08006970:    430a2280    .".C    DCD    1124737664
        0x08006974:    47707002    .ppG    DCD    1198551042
        0x08006978:    40103468    h4.@    DCD    1074803816
        0x0800697c:    40012107    .!.@    DCD    1073815815
        0x08006980:    780248eb    .H.x    DCD    2013415659
        0x08006984:    401323f8    .#.@    DCD    1074996216
        0x08006988:    70011859    Y..p    DCD    1879119961
        0x0800698c:    46c04770    pG.F    DCD    1187006320
        0x08006990:    4a030141    A..J    DCD    1241710913
        0x08006994:    08c17011    .p..    DCD    146894865
        0x08006998:    0ac07051    Qp..    DCD    180383825
        0x0800699c:    47707090    .ppG    DCD    1198551184
        0x080069a0:    40103425    %4.@    DCD    1074803749
        0x080069a4:    78004801    .H.x    DCD    2013284353
        0x080069a8:    46c04770    pG.F    DCD    1187006320
        0x080069ac:    4010346d    m4.@    DCD    1074803821
        0x080069b0:    4604b510    ...F    DCD    1174713616
        0x080069b4:    f0002001    . ..    DCD    4026540033
        0x080069b8:    48dcfa8d    ...H    DCD    1222441613
        0x080069bc:    bd107004    .p..    DCD    3171971076
        0x080069c0:    b083b5f0    ....    DCD    2961421808
        0x080069c4:    f0009002    ....    DCD    4026568706
        0x080069c8:    4ddaf9bb    ...M    DCD    1306196411
        0x080069cc:    21bb7ae8    .z.!    DCD    565934824
        0x080069d0:    72e94001    .@.r    DCD    1927888897
        0x080069d4:    21ef7c68    h|.!    DCD    569343080
        0x080069d8:    74694001    .@it    DCD    1953054721
        0x080069dc:    21de7f28    (..!    DCD    568229672
        0x080069e0:    40089101    ...@    DCD    1074303233
        0x080069e4:    7fa87728    (w..    DCD    2141746984
        0x080069e8:    403026fe    .&0@    DCD    1076897534
        0x080069ec:    48d277a8    .w.H    DCD    1221752744
        0x080069f0:    227f7801    .x."    DCD    578779137
        0x080069f4:    7002400a    .@.p    DCD    1879195658
        0x080069f8:    40317841    Ax1@    DCD    1076983873
        0x080069fc:    4ccf7041    Ap.L    DCD    1288663105
        0x08006a00:    40307f20     .0@    DCD    1076920096
        0x08006a04:    7f607720     w`.    DCD    2137028384
        0x08006a08:    400121df    .!.@    DCD    1073816031
        0x08006a0c:    7fa07761    aw..    DCD    2141222753
        0x08006a10:    403827bf    .'8@    DCD    1077422015
        0x08006a14:    7f2077a0    .w .    DCD    2132834208
        0x08006a18:    4001218f    .!.@    DCD    1073815951
        0x08006a1c:    77213120     1!w    DCD    1998663968
        0x08006a20:    40387f28    (.8@    DCD    1077444392
        0x08006a24:    79217728    (w!y    DCD    2032236328
        0x08006a28:    400120f8    . .@    DCD    1073815800
        0x08006a2c:    7b217121    !q!{    DCD    2065789217
        0x08006a30:    73214031    1@!s    DCD    1931558961
        0x08006a34:    29019902    ...)    DCD    687970562
        0x08006a38:    7821d105    ..!x    DCD    2015482117
        0x08006a3c:    70214001    .@!p    DCD    1881227265
        0x08006a40:    40307a20     z0@    DCD    1076918816
        0x08006a44:    f7ff7220     r..    DCD    4160713248
        0x08006a48:    7ba8ff8b    ...{    DCD    2074673035
        0x08006a4c:    73a84038    8@.s    DCD    1940406328
        0x08006a50:    21f77be8    .{.!    DCD    569867240
        0x08006a54:    73e84008    .@.s    DCD    1944600584
        0x08006a58:    9a017c28    (|..    DCD    2583788584
        0x08006a5c:    74284010    .@(t    DCD    1948794896
        0x08006a60:    40087c68    h|.@    DCD    1074297960
        0x08006a64:    7fe07468    ht..    DCD    2145416296
        0x08006a68:    4001211f    .!.@    DCD    1073815839
        0x08006a6c:    792877e1    .w(y    DCD    2032695265
        0x08006a70:    400121fd    .!.@    DCD    1073816061
        0x08006a74:    98027129    )q..    DCD    2550296873
        0x08006a78:    f9b0f000    ....    DCD    4189122560
        0x08006a7c:    40307828    (x0@    DCD    1076918312
        0x08006a80:    78a87028    (p.x    DCD    2024304680
        0x08006a84:    70a84030    0@.p    DCD    1890074672
        0x08006a88:    40307928    (y0@    DCD    1076918568
        0x08006a8c:    b0037128    (q..    DCD    2953015592
        0x08006a90:    46c0bdf0    ...F    DCD    1187036656
        0x08006a94:    68014805    .H.h    DCD    1744914437
        0x08006a98:    430a2205    .".C    DCD    1124737541
        0x08006a9c:    47706002    .`pG    DCD    1198546946
        0x08006aa0:    68014802    .H.h    DCD    1744914434
        0x08006aa4:    43912205    .".C    DCD    1133584901
        0x08006aa8:    47706001    .`pG    DCD    1198546945
        0x08006aac:    40012004    . .@    DCD    1073815556
        0x08006ab0:    28004a29    )J.(    DCD    671107625
        0x08006ab4:    6810d002    ...h    DCD    1745932290
        0x08006ab8:    e0014308    .C..    DCD    3758179080
        0x08006abc:    43886810    .h.C    DCD    1133013008
        0x08006ac0:    47706010    .`pG    DCD    1198546960
        0x08006ac4:    b081b5f0    ....    DCD    2961290736
        0x08006ac8:    78054821    !H.x    DCD    2013612065
        0x08006acc:    78064821    !H.x    DCD    2013677601
        0x08006ad0:    687c4f21    !O|h    DCD    1752977185
        0x08006ad4:    d41b0620     ...    DCD    3558540832
        0x08006ad8:    d52d0660    `.-.    DCD    3576497760
        0x08006adc:    7800481f    .H.x    DCD    2013284383
        0x08006ae0:    d00f2800    .(..    DCD    3490654208
        0x08006ae4:    f0004630    0F..    DCD    4026549808
        0x08006ae8:    4628fa0f    ..(F    DCD    1177090575
        0x08006aec:    fa0cf000    ....    DCD    4195151872
        0x08006af0:    6801481b    .H.h    DCD    1744914459
        0x08006af4:    f0004630    0F..    DCD    4026549808
        0x08006af8:    481afa1b    ...H    DCD    1209727515
        0x08006afc:    46286801    .h(F    DCD    1177053185
        0x08006b00:    fa16f000    ....    DCD    4195807232
        0x08006b04:    03802001    . ..    DCD    58728449
        0x08006b08:    43016839    9h.C    DCD    1124165689
        0x08006b0c:    e0136039    9`..    DCD    3759366201
        0x08006b10:    78004812    .H.x    DCD    2013284370
        0x08006b14:    d0052800    .(..    DCD    3489998848
        0x08006b18:    f0004630    0F..    DCD    4026549808
        0x08006b1c:    4628f9ff    ..(F    DCD    1177090559
        0x08006b20:    f9fcf000    ....    DCD    4194103296
        0x08006b24:    03c02001    . ..    DCD    62922753
        0x08006b28:    43016839    9h.C    DCD    1124165689
        0x08006b2c:    48a96039    9`.H    DCD    1219059769
        0x08006b30:    28006800    .h.(    DCD    671115264
        0x08006b34:    4780d000    ...G    DCD    1199624192
        0x08006b38:    d0030720     ...    DCD    3489859360
        0x08006b3c:    f7ff4620     F..    DCD    4160701984
        0x08006b40:    e003fbbd    ....    DCD    3758357437
        0x08006b44:    d50106a0    ....    DCD    3573614240
        0x08006b48:    f990f7ff    ....    DCD    4187027455
        0x08006b4c:    bdf0b001    ....    DCD    3186667521
        0x08006b50:    2001032c    ,..     DCD    536937260
        0x08006b54:    20010324    $..     DCD    536937252
        0x08006b58:    40010034    4..@    DCD    1073807412
        0x08006b5c:    2001032d    -..     DCD    536937261
        0x08006b60:    20010320     ..     DCD    536937248
        0x08006b64:    20010328    (..     DCD    536937256
        0x08006b68:    4897b580    ...H    DCD    1217901952
        0x08006b6c:    f7ff7800    .x..    DCD    4160714752
        0x08006b70:    bd80ff27    '...    DCD    3179347751
        0x08006b74:    b085b5f0    ....    DCD    2961552880
        0x08006b78:    78004893    .H.x    DCD    2013284499
        0x08006b7c:    f7ff9004    ....    DCD    4160720900
        0x08006b80:    0901ff11    ....    DCD    151125777
        0x08006b84:    18400100    ..@.    DCD    406847744
        0x08006b88:    f006b2c4    ....    DCD    4026970820
        0x08006b8c:    f7fffdbb    ....    DCD    4160748987
        0x08006b90:    4867feed    ..gH    DCD    1214775021
        0x08006b94:    d8052c03    .,..    DCD    3624217603
        0x08006b98:    90037800    .x..    DCD    2416146432
        0x08006b9c:    f7ff2007    . ..    DCD    4160692231
        0x08006ba0:    e001feed    ....    DCD    3758227181
        0x08006ba4:    90032000    . ..    DCD    2416123904
        0x08006ba8:    46282501    .%(F    DCD    1177036033
        0x08006bac:    fabcf7ff    ....    DCD    4206688255
        0x08006bb0:    78384f60    `O8x    DCD    2016956256
        0x08006bb4:    70384328    (C8p    DCD    1882735400
        0x08006bb8:    432878b8    .x(C    DCD    1126725816
        0x08006bbc:    793870b8    .p8y    DCD    2033742008
        0x08006bc0:    71384328    (C8q    DCD    1899512616
        0x08006bc4:    46302602    .&0F    DCD    1177560578
        0x08006bc8:    faaef7ff    ....    DCD    4205770751
        0x08006bcc:    d8022c03    .,..    DCD    3624020995
        0x08006bd0:    99034857    WH..    DCD    2567129175
        0x08006bd4:    f0067001    .p..    DCD    4026953729
        0x08006bd8:    7bb8fda7    ...{    DCD    2075721127
        0x08006bdc:    91032180    .!..    DCD    2432901504
        0x08006be0:    73b84308    .C.s    DCD    1941455624
        0x08006be4:    21107bf8    .{.!    DCD    554728440
        0x08006be8:    43089101    ...C    DCD    1124634881
        0x08006bec:    7c3873f8    .s8|    DCD    2084074488
        0x08006bf0:    43032342    B#.C    DCD    1124279106
        0x08006bf4:    7fb8743b    ;t..    DCD    2142794811
        0x08006bf8:    77b84330    0C.w    DCD    2008564528
        0x08006bfc:    7948494e    NIHy    DCD    2034780494
        0x08006c00:    71484330    0CHq    DCD    1900561200
        0x08006c04:    20407bbb    .{@     DCD    541096891
        0x08006c08:    43039002    ...C    DCD    1124306946
        0x08006c0c:    7bfb73bb    .s.{    DCD    2080076731
        0x08006c10:    43232408    .$#C    DCD    1126376456
        0x08006c14:    7c3873fb    .s8|    DCD    2084074491
        0x08006c18:    43182321    !#.C    DCD    1125655329
        0x08006c1c:    7c787438    8tx|    DCD    2088268856
        0x08006c20:    74784320     Cxt    DCD    1954038560
        0x08006c24:    7fe04c45    EL..    DCD    2145406021
        0x08006c28:    430222e0    .".C    DCD    1124213472
        0x08006c2c:    793877e2    .w8y    DCD    2033743842
        0x08006c30:    71384330    0C8q    DCD    1899512624
        0x08006c34:    22447af8    .zD"    DCD    574913272
        0x08006c38:    72fa4302    .C.r    DCD    1929003778
        0x08006c3c:    9a017c78    x|..    DCD    2583788664
        0x08006c40:    74784310    .Cxt    DCD    1954038544
        0x08006c44:    43187f38    8..C    DCD    1125678904
        0x08006c48:    7fb87738    8w..    DCD    2142795576
        0x08006c4c:    77b84328    (C.w    DCD    2008564520
        0x08006c50:    9a037808    .x..    DCD    2583918600
        0x08006c54:    70084310    .C.p    DCD    1879589648
        0x08006c58:    22fe7848    Hx."    DCD    587102280
        0x08006c5c:    40109203    ...@    DCD    1074827779
        0x08006c60:    7f207048    Hp .    DCD    2132832328
        0x08006c64:    77204328    (C w    DCD    1998603048
        0x08006c68:    25207f60    `. %    DCD    622886752
        0x08006c6c:    77604328    (C`w    DCD    2002797352
        0x08006c70:    99027fa0    ....    DCD    2567077792
        0x08006c74:    77a04308    .C.w    DCD    2006991624
        0x08006c78:    228f7f20     .."    DCD    579829536
        0x08006c7c:    77224002    .@"w    DCD    1998733314
        0x08006c80:    43087f38    8..C    DCD    1124630328
        0x08006c84:    9e047738    8w..    DCD    2651092792
        0x08006c88:    f0004630    0F..    DCD    4026549808
        0x08006c8c:    7921f8bf    ..!y    DCD    2032269503
        0x08006c90:    43012017    . .C    DCD    1124147223
        0x08006c94:    7b227121    !q"{    DCD    2065854753
        0x08006c98:    430a2103    .!.C    DCD    1124737283
        0x08006c9c:    2e017322    "s..    DCD    771846946
        0x08006ca0:    7822d105    .."x    DCD    2015547653
        0x08006ca4:    70224302    .C"p    DCD    1881293570
        0x08006ca8:    43087a20     z.C    DCD    1124629024
        0x08006cac:    7d607220     r`}    DCD    2103472672
        0x08006cb0:    75604328    (C`u    DCD    1969242920
        0x08006cb4:    f7ff2001    . ..    DCD    4160692225
        0x08006cb8:    7bb8fa37    7..{    DCD    2075720247
        0x08006cbc:    4010227f    .".@    DCD    1074799231
        0x08006cc0:    7bf973b8    .s.{    DCD    2079945656
        0x08006cc4:    400120ef    . .@    DCD    1073815791
        0x08006cc8:    7c3973f9    .s9|    DCD    2084140025
        0x08006ccc:    400b23bd    .#.@    DCD    1074471869
        0x08006cd0:    7fbb743b    ;t..    DCD    2142991419
        0x08006cd4:    400b21fd    .!.@    DCD    1074471421
        0x08006cd8:    4d1777bb    .w.M    DCD    1293383611
        0x08006cdc:    400b796b    ky.@    DCD    1074493803
        0x08006ce0:    9b04716b    kq..    DCD    2600759659
        0x08006ce4:    d1022b01    .+..    DCD    3506580225
        0x08006ce8:    40137ce3    .|.@    DCD    1075018979
        0x08006cec:    7d2274e3    .t"}    DCD    2099410147
        0x08006cf0:    75224002    .@"u    DCD    1965178882
        0x08006cf4:    9b037da2    .}..    DCD    2600697250
        0x08006cf8:    75a2401a    .@.u    DCD    1973567514
        0x08006cfc:    40027c62    b|.@    DCD    1073904738
        0x08006d00:    78227462    bt"x    DCD    2015523938
        0x08006d04:    70224002    .@"p    DCD    1881292802
        0x08006d08:    400a7a22    "z.@    DCD    1074428450
        0x08006d0c:    7ce27222    "r.|    DCD    2095215138
        0x08006d10:    74e24002    .@.t    DCD    1960984578
        0x08006d14:    40027922    "y.@    DCD    1073903906
        0x08006d18:    7b207122    "q {    DCD    2065723682
        0x08006d1c:    73204008    .@ s    DCD    1931493384
        0x08006d20:    21df7d60    `}.!    DCD    568294752
        0x08006d24:    75614001    .@au    DCD    1969307649
        0x08006d28:    bdf0b005    ....    DCD    3186667525
        0x08006d2c:    200103d0    ...     DCD    536937424
        0x08006d30:    40103450    P4.@    DCD    1074803792
        0x08006d34:    40103020     0.@    DCD    1074802720
        0x08006d38:    40103041    A0.@    DCD    1074802753
        0x08006d3c:    40103000    .0.@    DCD    1074802688
        0x08006d40:    78014810    .H.x    DCD    2013349904
        0x08006d44:    400a22ef    .".@    DCD    1074406127
        0x08006d48:    78417002    .pAx    DCD    2017554434
        0x08006d4c:    401122df    .".@    DCD    1074864863
        0x08006d50:    78817041    Ap.x    DCD    2021748801
        0x08006d54:    70814011    .@.p    DCD    1887518737
        0x08006d58:    22207801    .x "    DCD    572553217
        0x08006d5c:    7002430a    .C.p    DCD    1879196426
        0x08006d60:    22407841    Ax@"    DCD    574650433
        0x08006d64:    70414311    .CAp    DCD    1883325201
        0x08006d68:    43117881    .x.C    DCD    1125218433
        0x08006d6c:    1e417081    .pA.    DCD    507605121
        0x08006d70:    237f780a    .x.#    DCD    595556362
        0x08006d74:    700b4013    .@.p    DCD    1879785491
        0x08006d78:    22fe7801    .x."    DCD    587102209
        0x08006d7c:    7002400a    .@.p    DCD    1879195658
        0x08006d80:    46c04770    pG.F    DCD    1187006320
        0x08006d84:    40103016    .0.@    DCD    1074802710
        0x08006d88:    7841480a    .HAx    DCD    2017544202
        0x08006d8c:    400a22df    .".@    DCD    1074406111
        0x08006d90:    78817042    Bp.x    DCD    2021748802
        0x08006d94:    401122bf    .".@    DCD    1074864831
        0x08006d98:    78c17081    .p.x    DCD    2025943169
        0x08006d9c:    70c14011    .@.p    DCD    1891713041
        0x08006da0:    22807801    .x."    DCD    578844673
        0x08006da4:    7002430a    .C.p    DCD    1879196426
        0x08006da8:    22017841    Ax."    DCD    570521665
        0x08006dac:    7042430a    .CBp    DCD    1883390730
        0x08006db0:    46c04770    pG.F    DCD    1187006320
        0x08006db4:    40103015    .0.@    DCD    1074802709
        0x08006db8:    4803b580    ...H    DCD    1208202624
        0x08006dbc:    f7ff7800    .x..    DCD    4160714752
        0x08006dc0:    f7fffdff    ....    DCD    4160749055
        0x08006dc4:    bd80ffbd    ....    DCD    3179347901
        0x08006dc8:    200103d0    ...     DCD    536937424
        0x08006dcc:    49024801    .H.I    DCD    1224886273
        0x08006dd0:    47706001    .`pG    DCD    1198546945
        0x08006dd4:    200103cc    ...     DCD    536937420
        0x08006dd8:    200096b5    ...     DCD    536909493
        0x08006ddc:    2800491e    .I.(    DCD    671107358
        0x08006de0:    78c8d007    ...x    DCD    2026426375
        0x08006de4:    400222bf    .".@    DCD    1073881791
        0x08006de8:    780870ca    .p.x    DCD    2013819082
        0x08006dec:    400222ef    .".@    DCD    1073881839
        0x08006df0:    7908700a    .p.y    DCD    2030596106
        0x08006df4:    400222f7    .".@    DCD    1073881847
        0x08006df8:    7888710a    .q.x    DCD    2022207754
        0x08006dfc:    400222ef    .".@    DCD    1073881839
        0x08006e00:    7948708a    .pHy    DCD    2034790538
        0x08006e04:    4002227f    .".@    DCD    1073881727
        0x08006e08:    4770714a    JqpG    DCD    1198551370
        0x08006e0c:    78ca4912    .I.x    DCD    2026522898
        0x08006e10:    d0092800    .(..    DCD    3490260992
        0x08006e14:    430220c0    . .C    DCD    1124212928
        0x08006e18:    780870ca    .p.x    DCD    2013819082
        0x08006e1c:    43102210    .".C    DCD    1125130768
        0x08006e20:    78487008    .pHx    DCD    2018013192
        0x08006e24:    e0094310    .C..    DCD    3758703376
        0x08006e28:    4002203f    ? .@    DCD    1073881151
        0x08006e2c:    780870ca    .p.x    DCD    2013819082
        0x08006e30:    400222ef    .".@    DCD    1073881839
        0x08006e34:    7848700a    .pHx    DCD    2018013194
        0x08006e38:    43902210    .".C    DCD    1133519376
        0x08006e3c:    79087048    Hp.y    DCD    2030596168
        0x08006e40:    43022218    .".C    DCD    1124213272
        0x08006e44:    7888710a    .q.x    DCD    2022207754
        0x08006e48:    43102210    .".C    DCD    1125130768
        0x08006e4c:    78c87088    .p.x    DCD    2026401928
        0x08006e50:    70c84310    .C.p    DCD    1892172560
        0x08006e54:    46c04770    pG.F    DCD    1187006320
        0x08006e58:    40103010    .0.@    DCD    1074802704
        0x08006e5c:    70084901    .I.p    DCD    1879591169
        0x08006e60:    46c04770    pG.F    DCD    1187006320
        0x08006e64:    2001027c    |..     DCD    536937084
        0x08006e68:    68014819    .H.h    DCD    1744914457
        0x08006e6c:    43112220     ".C    DCD    1125196320
        0x08006e70:    68816001    .`.h    DCD    1753309185
        0x08006e74:    60814311    .C.`    DCD    1619084049
        0x08006e78:    46c04770    pG.F    DCD    1187006320
        0x08006e7c:    02002001    . ..    DCD    33562625
        0x08006e80:    680a4903    .I.h    DCD    1745504515
        0x08006e84:    600a4302    .C.`    DCD    1611285250
        0x08006e88:    4302688a    .h.C    DCD    1124231306
        0x08006e8c:    4770608a    .`pG    DCD    1198547082
        0x08006e90:    4010501c    .P.@    DCD    1074810908
        0x08006e94:    6801480e    .H.h    DCD    1744914446
        0x08006e98:    43112240    @".C    DCD    1125196352
        0x08006e9c:    68816001    .`.h    DCD    1753309185
        0x08006ea0:    60814311    .C.`    DCD    1619084049
        0x08006ea4:    46c04770    pG.F    DCD    1187006320
        0x08006ea8:    68014809    .H.h    DCD    1744914441
        0x08006eac:    43112280    .".C    DCD    1125196416
        0x08006eb0:    68816001    .`.h    DCD    1753309185
        0x08006eb4:    60814311    .C.`    DCD    1619084049
        0x08006eb8:    46c04770    pG.F    DCD    1187006320
        0x08006ebc:    02002001    . ..    DCD    33562625
        0x08006ec0:    680a4903    .I.h    DCD    1745504515
        0x08006ec4:    600a4302    .C.`    DCD    1611285250
        0x08006ec8:    4302688a    .h.C    DCD    1124231306
        0x08006ecc:    4770608a    .`pG    DCD    1198547082
        0x08006ed0:    40105020     P.@    DCD    1074810912
        0x08006ed4:    680a4904    .I.h    DCD    1745504516
        0x08006ed8:    439a2308    .#.C    DCD    1134174984
        0x08006edc:    0f0007c0    ....    DCD    251660224
        0x08006ee0:    60081810    ...`    DCD    1611143184
        0x08006ee4:    46c04770    pG.F    DCD    1187006320
        0x08006ee8:    40105004    .P.@    DCD    1074810884
        0x08006eec:    00c4b5b0    ....    DCD    12891568
        0x08006ef0:    59294d12    .M)Y    DCD    1495878930
        0x08006ef4:    d0012900    .)..    DCD    3489736960
        0x08006ef8:    47882000    . .G    DCD    1200103424
        0x08006efc:    68401928    (.@h    DCD    1749031208
        0x08006f00:    60c12101    .!.`    DCD    1623269633
        0x08006f04:    46c0bdb0    ...F    DCD    1187036592
        0x08006f08:    490c00c0    ...I    DCD    1225523392
        0x08006f0c:    68401808    ..@h    DCD    1749030920
        0x08006f10:    22016801    .h."    DCD    570517505
        0x08006f14:    6002430a    .C.`    DCD    1610760970
        0x08006f18:    46c04770    pG.F    DCD    1187006320
        0x08006f1c:    490700c0    ...I    DCD    1225195712
        0x08006f20:    68401808    ..@h    DCD    1749030920
        0x08006f24:    22016801    .h."    DCD    570517505
        0x08006f28:    60014391    .C.`    DCD    1610695569
        0x08006f2c:    46c04770    pG.F    DCD    1187006320
        0x08006f30:    4a0200c0    ...J    DCD    1241645248
        0x08006f34:    68401810    ..@h    DCD    1749030928
        0x08006f38:    47706041    A`pG    DCD    1198547009
        0x08006f3c:    20010280    ...     DCD    536937088
        0x08006f40:    b081b5f0    ....    DCD    2961290736
        0x08006f44:    0080460c    .F..    DCD    8406540
        0x08006f48:    580e495e    ^I.X    DCD    1477331294
        0x08006f4c:    ff9ef7fe    ....    DCD    4288608254
        0x08006f50:    278068f1    .h.'    DCD    662726897
        0x08006f54:    60f14339    9C.`    DCD    1626424121
        0x08006f58:    46280905    ..(F    DCD    1177028869
        0x08006f5c:    f7fe4621    !F..    DCD    4160636449
        0x08006f60:    b2c1fd53    S...    DCD    2999057747
        0x08006f64:    0a016031    1`..    DCD    167862321
        0x08006f68:    43606071    q``C    DCD    1130389617
        0x08006f6c:    01801a28    (...    DCD    25172520
        0x08006f70:    f7fe4621    !F..    DCD    4160636449
        0x08006f74:    21c0fd49    I..!    DCD    566295881
        0x08006f78:    68f05070    pP.h    DCD    1760579696
        0x08006f7c:    60f043b8    .C.`    DCD    1626358712
        0x08006f80:    bdf0b001    ....    DCD    3186667521
        0x08006f84:    40112203    .".@    DCD    1074864643
        0x08006f88:    4b4e0080    ..NK    DCD    1263403136
        0x08006f8c:    68c35818    .X.h    DCD    1757632536
        0x08006f90:    18594393    .CY.    DCD    408503187
        0x08006f94:    477060c1    .`pG    DCD    1198547137
        0x08006f98:    22017809    .x."    DCD    570521609
        0x08006f9c:    00c9400a    .@..    DCD    13189130
        0x08006fa0:    400b2330    0#.@    DCD    1074471728
        0x08006fa4:    23c0189a    ...#    DCD    599791770
        0x08006fa8:    18d1400b    .@..    DCD    416366603
        0x08006fac:    4a450080    ..EJ    DCD    1246036096
        0x08006fb0:    60815810    .X.`    DCD    1619089424
        0x08006fb4:    46c04770    pG.F    DCD    1187006320
        0x08006fb8:    b082b580    ....    DCD    2961356160
        0x08006fbc:    4a410081    ..AJ    DCD    1245773953
        0x08006fc0:    688b5851    QX.h    DCD    1753962577
        0x08006fc4:    92012200    ."..    DCD    2449547776
        0x08006fc8:    401a220f    .".@    DCD    1075454479
        0x08006fcc:    d8312a0c    .*1.    DCD    3627100684
        0x08006fd0:    7912447a    zD.y    DCD    2031240314
        0x08006fd4:    44970052    R..D    DCD    1150746706
        0x08006fd8:    2d0c2d06    .-.-    DCD    755772678
        0x08006fdc:    1d172d11    .-..    DCD    488058129
        0x08006fe0:    2d2d2d2d    ----    DCD    757935405
        0x08006fe4:    21180025    %..!    DCD    555221029
        0x08006fe8:    48134341    AC.H    DCD    1209221953
        0x08006fec:    69001840    @..i    DCD    1761613888
        0x08006ff0:    2118e01d    ...!    DCD    555278365
        0x08006ff4:    48104341    AC.H    DCD    1209025345
        0x08006ff8:    e0185840    @X..    DCD    3759691840
        0x08006ffc:    43412118    .!AC    DCD    1128341784
        0x08007000:    1840480d    .H@.    DCD    406865933
        0x08007004:    e0126840    @h..    DCD    3759302720
        0x08007008:    43412118    .!AC    DCD    1128341784
        0x0800700c:    1840480a    .H@.    DCD    406865930
        0x08007010:    e00c68c0    .h..    DCD    3758909632
        0x08007014:    91016fc9    .o..    DCD    2432790473
        0x08007018:    43412118    .!AC    DCD    1128341784
        0x0800701c:    18404806    .H@.    DCD    406865926
        0x08007020:    e0046940    @i..    DCD    3758385472
        0x08007024:    43412118    .!AC    DCD    1128341784
        0x08007028:    18404803    .H@.    DCD    406865923
        0x0800702c:    28006880    .h.(    DCD    671115392
        0x08007030:    4780d000    ...G    DCD    1199624192
        0x08007034:    bd80b002    ....    DCD    3179327490
        0x08007038:    200103d4    ...     DCD    536937428
        0x0800703c:    4a210080    ..!J    DCD    1243676800
        0x08007040:    68c25810    .X.h    DCD    1757566992
        0x08007044:    d0032900    .)..    DCD    3489868032
        0x08007048:    d1062902    .)..    DCD    3506841858
        0x0800704c:    e0022108    .!..    DCD    3758235912
        0x08007050:    430a2108    .!.C    DCD    1124737288
        0x08007054:    438a2110    .!.C    DCD    1133125904
        0x08007058:    2118e001    ...!    DCD    555278337
        0x0800705c:    60c2430a    .C.`    DCD    1623343882
        0x08007060:    46c04770    pG.F    DCD    1187006320
        0x08007064:    49170080    ...I    DCD    1226244224
        0x08007068:    21885808    .X.!    DCD    562583560
        0x0800706c:    23025842    BX.#    DCD    587356226
        0x08007070:    50434313    .CCP    DCD    1346585363
        0x08007074:    46c04770    pG.F    DCD    1187006320
        0x08007078:    4a120080    ...J    DCD    1242693760
        0x0800707c:    6fc25810    .X.o    DCD    1875007504
        0x08007080:    d5fc0792    ....    DCD    3590064018
        0x08007084:    46086001    .`.F    DCD    1174953985
        0x08007088:    46c04770    pG.F    DCD    1187006320
        0x0800708c:    4a0d0080    ...J    DCD    1242366080
        0x08007090:    22945810    .X."    DCD    580147216
        0x08007094:    47705081    .PpG    DCD    1198542977
        0x08007098:    41911e4a    J..A    DCD    1100029514
        0x0800709c:    00800089    ....    DCD    8388745
        0x080070a0:    58104a08    .J.X    DCD    1477462536
        0x080070a4:    230468c2    .h.#    DCD    587491522
        0x080070a8:    1851439a    .CQ.    DCD    407978906
        0x080070ac:    477060c1    .`pG    DCD    1198547137
        0x080070b0:    49040080    ...I    DCD    1224999040
        0x080070b4:    21885808    .X.!    DCD    562583560
        0x080070b8:    23045842    BX.#    DCD    587487298
        0x080070bc:    50434313    .CCP    DCD    1346585363
        0x080070c0:    46c04770    pG.F    DCD    1187006320
        0x080070c4:    200099dc    ...     DCD    536910300
        0x080070c8:    49020080    ...I    DCD    1224867968
        0x080070cc:    58086809    .h.X    DCD    1476945929
        0x080070d0:    46c04770    pG.F    DCD    1187006320
        0x080070d4:    200102a0    ...     DCD    536937120
        0x080070d8:    01e84800    .H..    DCD    32000000
        0x080070dc:    018cba80    ....    DCD    26000000
        0x080070e0:    40006000    .`.@    DCD    1073766400
        0x080070e4:    40007000    .p.@    DCD    1073770496
        0x080070e8:    40008000    ...@    DCD    1073774592
        0x080070ec:    20009a28    (..     DCD    536910376
        0x080070f0:    20010000    ...     DCD    536936448
        0x080070f4:    00000260    `...    DCD    608
        0x080070f8:    20008104    ...     DCD    536903940
        0x080070fc:    20009c88    ...     DCD    536910984
        0x08007100:    20010260    `..     DCD    536937056
        0x08007104:    00000048    H...    DCD    72
        0x08007108:    20008104    ...     DCD    536903940
        0x0800710c:    20009ce0    ...     DCD    536911072
        0x08007110:    20020000    ...     DCD    537001984
        0x08007114:    0000026c    l...    DCD    620
        0x08007118:    200085e8    ...     DCD    536905192
        0x0800711c:    20009cd0    ...     DCD    536911056
        0x08007120:    200102a8    ...     DCD    536937128
        0x08007124:    00000478    x...    DCD    1144
        0x08007128:    20008120     ..     DCD    536903968
        0x0800712c:    68014806    .H.h    DCD    1744914438
        0x08007130:    d1052900    .)..    DCD    3506776320
        0x08007134:    8110f3ef    ....    DCD    2165371887
        0x08007138:    4a04b672    r..J    DCD    1241822834
        0x0800713c:    68016011    .`.h    DCD    1744920593
        0x08007140:    60011c49    I..`    DCD    1610685513
        0x08007144:    46c04770    pG.F    DCD    1187006320
        0x08007148:    200102fc    ...     DCD    536937212
        0x0800714c:    20010300    ...     DCD    536937216
        0x08007150:    68014805    .H.h    DCD    1744914437
        0x08007154:    60011e49    I..`    DCD    1610686025
        0x08007158:    4770d000    ..pG    DCD    1198575616
        0x0800715c:    68004803    .H.h    DCD    1744848899
        0x08007160:    8810f380    ....    DCD    2282812288
        0x08007164:    46c04770    pG.F    DCD    1187006320
        0x08007168:    200102fc    ...     DCD    536937212
        0x0800716c:    20010300    ...     DCD    536937216
        0x08007170:    4604b5b0    ...F    DCD    1174713776
        0x08007174:    68104a37    7J.h    DCD    1745898039
        0x08007178:    43032340    @#.C    DCD    1124279104
        0x0800717c:    05886013    .`..    DCD    92823571
        0x08007180:    4836d413    ..6H    DCD    1211552787
        0x08007184:    2b037803    .x.+    DCD    721647619
        0x08007188:    46c0d862    b..F    DCD    1187043426
        0x0800718c:    791b447b    {D.y    DCD    2031830139
        0x08007190:    449f005b    [..D    DCD    1151271003
        0x08007194:    36322401    .$26    DCD    909255681
        0x08007198:    70012101    .!.p    DCD    1879122177
        0x0800719c:    43602018    . `C    DCD    1130373144
        0x080071a0:    18084930    0I..    DCD    403196208
        0x080071a4:    06007900    .y..    DCD    100694272
        0x080071a8:    2002e025    %..     DCD    537059365
        0x080071ac:    68116090    .`.h    DCD    1745969296
        0x080071b0:    43992320     #.C    DCD    1134109472
        0x080071b4:    210c6011    .`.!    DCD    554459153
        0x080071b8:    4a274361    aC'J    DCD    1244087137
        0x080071bc:    68491851    Q.Ih    DCD    1749620817
        0x080071c0:    d0082900    .)..    DCD    3490195712
        0x080071c4:    78124a25    %J.x    DCD    2014464549
        0x080071c8:    d0002a01    .*..    DCD    3489671681
        0x080071cc:    2a032001    . .*    DCD    704847873
        0x080071d0:    4610d100    ...F    DCD    1175507200
        0x080071d4:    48224788    .G"H    DCD    1210206088
        0x080071d8:    55012100    .!.U    DCD    1426137344
        0x080071dc:    4920bdb0    .. I    DCD    1226882480
        0x080071e0:    21185d0b    .].!    DCD    555244811
        0x080071e4:    4c1f4361    aC.L    DCD    1277117281
        0x080071e8:    79491861    a.Iy    DCD    2034833505
        0x080071ec:    d11d2b02    .+..    DCD    3508349698
        0x080071f0:    70032303    .#.p    DCD    1879253763
        0x080071f4:    1d000608    ....    DCD    486540808
        0x080071f8:    2103e01e    ...!    DCD    553902110
        0x080071fc:    20187001    .p.     DCD    538472449
        0x08007200:    2002e01a    ...     DCD    537059354
        0x08007204:    68106090    .`.h    DCD    1745903760
        0x08007208:    43982320     #.C    DCD    1134043936
        0x0800720c:    4d146010    .`.M    DCD    1293180944
        0x08007210:    28015d28    (].(    DCD    671178024
        0x08007214:    2802d012    ...(    DCD    671272978
        0x08007218:    200cd118    ...     DCD    537710872
        0x0800721c:    490e4360    `C.I    DCD    1225671520
        0x08007220:    68801808    ...h    DCD    1753225224
        0x08007224:    d0112800    .(..    DCD    3490785280
        0x08007228:    e00f4780    .G..    DCD    3759097728
        0x0800722c:    70032302    .#.p    DCD    1879253762
        0x08007230:    1c400048    H.@.    DCD    473956424
        0x08007234:    1d400600    ..@.    DCD    490735104
        0x08007238:    bdb06090    .`..    DCD    3182452880
        0x0800723c:    4360200c    . `C    DCD    1130373132
        0x08007240:    58124a05    .J.X    DCD    1477593605
        0x08007244:    d0012a00    .*..    DCD    3489737216
        0x08007248:    47900e08    ...G    DCD    1200623112
        0x0800724c:    55282000    . (U    DCD    1428692992
        0x08007250:    46c0bdb0    ...F    DCD    1187036592
        0x08007254:    40009000    ...@    DCD    1073778688
        0x08007258:    20010378    x..     DCD    536937336
        0x0800725c:    200103c2    ...     DCD    536937410
        0x08007260:    200103c0    ...     DCD    536937408
        0x08007264:    20010390    ...     DCD    536937360
        0x08007268:    46c04770    pG.F    DCD    1187006320
        0x0800726c:    4604b5b0    ...F    DCD    1174713776
        0x08007270:    68284d20     M(h    DCD    1747471648
        0x08007274:    43022240    @".C    DCD    1124213312
        0x08007278:    481f602a    *`.H    DCD    1210015786
        0x0800727c:    2a025d02    .].*    DCD    704797954
        0x08007280:    2a01d00e    ...*    DCD    704761870
        0x08007284:    2a00d017    ...*    DCD    704696343
        0x08007288:    22ffd132    2.."    DCD    587190578
        0x0800728c:    460b3202    .2.F    DCD    1175138818
        0x08007290:    42934013    .@.B    DCD    1116946451
        0x08007294:    03c9d12c    ,...    DCD    63557932
        0x08007298:    2102d40a    ...!    DCD    553833482
        0x0800729c:    e0255501    .U%.    DCD    3760542977
        0x080072a0:    320222ff    .".2    DCD    839000831
        0x080072a4:    4013460b    .F.@    DCD    1075004939
        0x080072a8:    d1104293    .B..    DCD    3507503763
        0x080072ac:    d51d03c9    ....    DCD    3575448521
        0x080072b0:    55012101    .!.U    DCD    1426137345
        0x080072b4:    22ffe007    ..."    DCD    587194375
        0x080072b8:    32ff3202    .2.2    DCD    855585282
        0x080072bc:    d0024211    .B..    DCD    3489808913
        0x080072c0:    55012100    .!.U    DCD    1426137344
        0x080072c4:    4620bdb0    .. F    DCD    1176550832
        0x080072c8:    f81cf000    ....    DCD    4162646016
        0x080072cc:    200cbdb0    ...     DCD    537705904
        0x080072d0:    4a0a4360    `C.J    DCD    1242186592
        0x080072d4:    2a005812    .X.*    DCD    704665618
        0x080072d8:    0e08d001    ....    DCD    235458561
        0x080072dc:    20184790    .G.     DCD    538462096
        0x080072e0:    49074360    `C.I    DCD    1225212768
        0x080072e4:    78c01808    ...x    DCD    2025854984
        0x080072e8:    d1012801    .(..    DCD    3506513921
        0x080072ec:    60a82008    . .`    DCD    1621630984
        0x080072f0:    46c0bdb0    ...F    DCD    1187036592
        0x080072f4:    40009000    ...@    DCD    1073778688
        0x080072f8:    200103c0    ...     DCD    536937408
        0x080072fc:    20010378    x..     DCD    536937336
        0x08007300:    20010390    ...     DCD    536937360
        0x08007304:    2118b5b0    ...!    DCD    555267504
        0x08007308:    4a104341    AC.J    DCD    1242579777
        0x0800730c:    78a11854    T..x    DCD    2023823444
        0x08007310:    1c627863    cxb.    DCD    476215395
        0x08007314:    d204428b    .B..    DCD    3523494539
        0x08007318:    792418e4    ..$y    DCD    2032408804
        0x0800731c:    1d250624    $.%.    DCD    488965668
        0x08007320:    4d0be000    ...M    DCD    1292623872
        0x08007324:    60a54c0b    .L.`    DCD    1621445643
        0x08007328:    70131c5b    [..p    DCD    1880300635
        0x0800732c:    428ab2da    ...B    DCD    1116386010
        0x08007330:    6821d10b    ..!h    DCD    1747046667
        0x08007334:    43912220     ".C    DCD    1133584928
        0x08007338:    210c6021    !`.!    DCD    554459169
        0x0800733c:    48064341    AC.H    DCD    1208369985
        0x08007340:    68801840    @..h    DCD    1753225280
        0x08007344:    d0002800    .(..    DCD    3489671168
        0x08007348:    bdb04780    .G..    DCD    3182446464
        0x0800734c:    20010390    ...     DCD    536937360
        0x08007350:    ff000004    ....    DCD    4278190084
        0x08007354:    40009000    ...@    DCD    1073778688
        0x08007358:    20010378    x..     DCD    536937336
        0x0800735c:    4806b580    ...H    DCD    1208399232
        0x08007360:    07086801    .h..    DCD    117991425
        0x08007364:    4805d006    ...H    DCD    1208340486
        0x08007368:    00807800    .x..    DCD    8419328
        0x0800736c:    5812a204    ...X    DCD    1477616132
        0x08007370:    47902000    . .G    DCD    1200627712
        0x08007374:    46c0bd80    ...F    DCD    1187036544
        0x08007378:    4000900c    ...@    DCD    1073778700
        0x0800737c:    20010390    ...     DCD    536937360
        0x08007380:    20010141    A..     DCD    536936769
        0x08007384:    2001013d    =..     DCD    536936765
        0x08007388:    20010045    E..     DCD    536936517
        0x0800738c:    05f5e100    ....    DCD    100000000
        0x08007390:    03197500    .u..    DCD    52000000
        0x08007394:    03197500    .u..    DCD    52000000
        0x08007398:    00000000    ....    DCD    0
        0x0800739c:    40005000    .P.@    DCD    1073762304
        0x080073a0:    00000000    ....    DCD    0
        0x080073a4:    40005020     P.@    DCD    1073762336
        0x080073a8:    0000ff04    ....    DCD    65284
        0x080073ac:    00000000    ....    DCD    0
        0x080073b0:    40001000    ...@    DCD    1073745920
        0x080073b4:    00000000    ....    DCD    0
        0x080073b8:    40002000    . .@    DCD    1073750016
        0x080073bc:    00000000    ....    DCD    0
        0x080073c0:    40003000    .0.@    DCD    1073754112
        0x080073c4:    00000000    ....    DCD    0
        0x080073c8:    40004000    .@.@    DCD    1073758208
        0x080073cc:    20004000    .@.     DCD    536887296
        0x080073d0:    00000000    ....    DCD    0
        0x080073d4:    00000000    ....    DCD    0
        0x080073d8:    00000000    ....    DCD    0
        0x080073dc:    00000000    ....    DCD    0
        0x080073e0:    00000000    ....    DCD    0
        0x080073e4:    ff01ff01    ....    DCD    4278320897
        0x080073e8:    00007101    .q..    DCD    28929
    ramrun_image_len
        0x080073ec:    00001ce8    ....    DCD    7400
        0x080073f0:    6f727245    Erro    DCD    1869771333
        0x080073f4:    61203a72    r: a    DCD    1629502066
        0x080073f8:    616d5f74    t_ma    DCD    1634557812
        0x080073fc:    636f6c6c    lloc    DCD    1668246636
        0x08007400:    6f6f705f    _poo    DCD    1869574239
        0x08007404:    4f50206c    l PO    DCD    1330651244
        0x08007408:    30204c4f    OL 0    DCD    807423055
        0x0800740c:    726f6620     for    DCD    1919903264
        0x08007410:    20642520     %d     DCD    543434016
        0x08007414:    65747962    byte    DCD    1702132066
        0x08007418:    21212173    s!!!    DCD    555819379
        0x0800741c:    20000a0d    ...     DCD    536873485
        0x08007420:    2b2d0003    ..-+    DCD    724369411
        0x08007424:    20                  DCB    32
    _ldiv5.shifts
        0x08007425:    233000      #0.     DCB    35,48,0
    Region$$Table$$Base
        0x08007428:    08007488    .t..    DCD    134247560
        0x0800742c:    20004000    .@.     DCD    536887296
        0x08007430:    00000080    ....    DCD    128
        0x08007434:    08000204    ....    DCD    134218244
        0x08007438:    08007508    .u..    DCD    134247688
        0x0800743c:    20010000    ...     DCD    536936448
        0x08007440:    00000608    ....    DCD    1544
        0x08007444:    08000204    ....    DCD    134218244
        0x08007448:    08007b10    .{..    DCD    134249232
        0x0800744c:    20010608    ...     DCD    536937992
        0x08007450:    00000050    P...    DCD    80
        0x08007454:    08000204    ....    DCD    134218244
        0x08007458:    08007b60    `{..    DCD    134249312
        0x0800745c:    20020000    ...     DCD    537001984
        0x08007460:    0000026c    l...    DCD    620
        0x08007464:    08001500    ....    DCD    134223104
        0x08007468:    08007b7c    |{..    DCD    134249340
        0x0800746c:    40011000    ...@    DCD    1073811456
        0x08007470:    00000200    ....    DCD    512
        0x08007474:    08001500    ....    DCD    134223104
        0x08007478:    08007b60    `{..    DCD    134249312
        0x0800747c:    20010658    X..     DCD    536938072
        0x08007480:    000006a0    ....    DCD    1696
        0x08007484:    08000220     ...    DCD    134218272
    Region$$Table$$Limit

** Section #2 'RET_RAM_ADDR_TBL' (SHT_PROGBITS) [SHF_ALLOC + SHF_WRITE]
    Size   : 128 bytes (alignment 4)
    Address: 0x20004000


** Section #3 'RET_SYS_MEM' (SHT_NOBITS) [SHF_ALLOC + SHF_WRITE]
    Size   : 1920 bytes
    Address: 0x20004080


** Section #4 'RET_DSP_MEM' (SHT_NOBITS) [SHF_ALLOC + SHF_WRITE]
    Size   : 14336 bytes
    Address: 0x20004800


** Section #5 'RW_RAM' (SHT_PROGBITS) [SHF_ALLOC + SHF_EXECINSTR]
    Size   : 1544 bytes (alignment 8)
    Address: 0x20010000

    $t.0
    critical_section_start
        0x20010000:    4806        .H      LDR      r0,[pc,#24] ; [0x2001001c] = 0x20010790
        0x20010002:    6801        .h      LDR      r1,[r0,#0]
        0x20010004:    2900        .)      CMP      r1,#0
        0x20010006:    d105        ..      BNE      0x20010014 ; critical_section_start + 20
        0x20010008:    f3ef8110    ....    MRS      r1,PRIMASK
        0x2001000c:    b672        r.      CPSID    i
        0x2001000e:    4a04        .J      LDR      r2,[pc,#16] ; [0x20010020] = 0x20010794
        0x20010010:    6011        .`      STR      r1,[r2,#0]
        0x20010012:    6801        .h      LDR      r1,[r0,#0]
        0x20010014:    1c49        I.      ADDS     r1,r1,#1
        0x20010016:    6001        .`      STR      r1,[r0,#0]
        0x20010018:    4770        pG      BX       lr
        0x2001001a:    46c0        .F      MOV      r8,r8
    $d.1
    __arm_cp.0_0
        0x2001001c:    20010790    ...     DCD    536938384
    __arm_cp.0_1
        0x20010020:    20010794    ...     DCD    536938388
    $t.2
    critical_section_end
        0x20010024:    4805        .H      LDR      r0,[pc,#20] ; [0x2001003c] = 0x20010790
        0x20010026:    6801        .h      LDR      r1,[r0,#0]
        0x20010028:    1e49        I.      SUBS     r1,r1,#1
        0x2001002a:    6001        .`      STR      r1,[r0,#0]
        0x2001002c:    d000        ..      BEQ      0x20010030 ; critical_section_end + 12
        0x2001002e:    4770        pG      BX       lr
        0x20010030:    4803        .H      LDR      r0,[pc,#12] ; [0x20010040] = 0x20010794
        0x20010032:    6800        .h      LDR      r0,[r0,#0]
        0x20010034:    f3808810    ....    MSR      PRIMASK,r0
        0x20010038:    4770        pG      BX       lr
        0x2001003a:    46c0        .F      MOV      r8,r8
    $d.3
    __arm_cp.1_0
        0x2001003c:    20010790    ...     DCD    536938384
    __arm_cp.1_1
        0x20010040:    20010794    ...     DCD    536938388
    $t.12
    i2c_host_int_isr
        0x20010044:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x20010046:    4604        .F      MOV      r4,r0
        0x20010048:    4a37        7J      LDR      r2,[pc,#220] ; [0x20010128] = 0x40009000
        0x2001004a:    6810        .h      LDR      r0,[r2,#0]
        0x2001004c:    2340        @#      MOVS     r3,#0x40
        0x2001004e:    4303        .C      ORRS     r3,r3,r0
        0x20010050:    6013        .`      STR      r3,[r2,#0]
        0x20010052:    0588        ..      LSLS     r0,r1,#22
        0x20010054:    d413        ..      BMI      0x2001007e ; i2c_host_int_isr + 58
        0x20010056:    4836        6H      LDR      r0,[pc,#216] ; [0x20010130] = 0x2001088a
        0x20010058:    7803        .x      LDRB     r3,[r0,#0]
        0x2001005a:    2b03        .+      CMP      r3,#3
        0x2001005c:    d862        b.      BHI      0x20010124 ; i2c_host_int_isr + 224
        0x2001005e:    46c0        .F      MOV      r8,r8
        0x20010060:    447b        {D      ADD      r3,r3,pc
        0x20010062:    791b        .y      LDRB     r3,[r3,#4]
        0x20010064:    005b        [.      LSLS     r3,r3,#1
        0x20010066:    449f        .D      ADD      pc,pc,r3
    $d.13
        0x20010068:    36322401    .$26    DCD    909255681
    $t.14
        0x2001006c:    2101        .!      MOVS     r1,#1
        0x2001006e:    7001        .p      STRB     r1,[r0,#0]
        0x20010070:    2018        .       MOVS     r0,#0x18
        0x20010072:    4360        `C      MULS     r0,r4,r0
        0x20010074:    4930        0I      LDR      r1,[pc,#192] ; [0x20010138] = 0x20010858
        0x20010076:    1808        ..      ADDS     r0,r1,r0
        0x20010078:    7900        .y      LDRB     r0,[r0,#4]
        0x2001007a:    0600        ..      LSLS     r0,r0,#24
        0x2001007c:    e025        %.      B        0x200100ca ; i2c_host_int_isr + 134
        0x2001007e:    2002        .       MOVS     r0,#2
        0x20010080:    6090        .`      STR      r0,[r2,#8]
        0x20010082:    6811        .h      LDR      r1,[r2,#0]
        0x20010084:    2320         #      MOVS     r3,#0x20
        0x20010086:    4399        .C      BICS     r1,r1,r3
        0x20010088:    6011        .`      STR      r1,[r2,#0]
        0x2001008a:    210c        .!      MOVS     r1,#0xc
        0x2001008c:    4361        aC      MULS     r1,r4,r1
        0x2001008e:    4a27        'J      LDR      r2,[pc,#156] ; [0x2001012c] = 0x20010840
        0x20010090:    1851        Q.      ADDS     r1,r2,r1
        0x20010092:    6849        Ih      LDR      r1,[r1,#4]
        0x20010094:    2900        .)      CMP      r1,#0
        0x20010096:    d008        ..      BEQ      0x200100aa ; i2c_host_int_isr + 102
        0x20010098:    4a25        %J      LDR      r2,[pc,#148] ; [0x20010130] = 0x2001088a
        0x2001009a:    7812        .x      LDRB     r2,[r2,#0]
        0x2001009c:    2a01        .*      CMP      r2,#1
        0x2001009e:    d000        ..      BEQ      0x200100a2 ; i2c_host_int_isr + 94
        0x200100a0:    2001        .       MOVS     r0,#1
        0x200100a2:    2a03        .*      CMP      r2,#3
        0x200100a4:    d100        ..      BNE      0x200100a8 ; i2c_host_int_isr + 100
        0x200100a6:    4610        .F      MOV      r0,r2
        0x200100a8:    4788        .G      BLX      r1
        0x200100aa:    4822        "H      LDR      r0,[pc,#136] ; [0x20010134] = 0x20010888
        0x200100ac:    2100        .!      MOVS     r1,#0
        0x200100ae:    5501        .U      STRB     r1,[r0,r4]
        0x200100b0:    bdb0        ..      POP      {r4,r5,r7,pc}
        0x200100b2:    4920         I      LDR      r1,[pc,#128] ; [0x20010134] = 0x20010888
        0x200100b4:    5d0b        .]      LDRB     r3,[r1,r4]
        0x200100b6:    2118        .!      MOVS     r1,#0x18
        0x200100b8:    4361        aC      MULS     r1,r4,r1
        0x200100ba:    4c1f        .L      LDR      r4,[pc,#124] ; [0x20010138] = 0x20010858
        0x200100bc:    1861        a.      ADDS     r1,r4,r1
        0x200100be:    7949        Iy      LDRB     r1,[r1,#5]
        0x200100c0:    2b02        .+      CMP      r3,#2
        0x200100c2:    d11d        ..      BNE      0x20010100 ; i2c_host_int_isr + 188
        0x200100c4:    2303        .#      MOVS     r3,#3
        0x200100c6:    7003        .p      STRB     r3,[r0,#0]
        0x200100c8:    0608        ..      LSLS     r0,r1,#24
        0x200100ca:    1d00        ..      ADDS     r0,r0,#4
        0x200100cc:    e01e        ..      B        0x2001010c ; i2c_host_int_isr + 200
        0x200100ce:    2103        .!      MOVS     r1,#3
        0x200100d0:    7001        .p      STRB     r1,[r0,#0]
        0x200100d2:    2018        .       MOVS     r0,#0x18
        0x200100d4:    e01a        ..      B        0x2001010c ; i2c_host_int_isr + 200
        0x200100d6:    2002        .       MOVS     r0,#2
        0x200100d8:    6090        .`      STR      r0,[r2,#8]
        0x200100da:    6810        .h      LDR      r0,[r2,#0]
        0x200100dc:    2320         #      MOVS     r3,#0x20
        0x200100de:    4398        .C      BICS     r0,r0,r3
        0x200100e0:    6010        .`      STR      r0,[r2,#0]
        0x200100e2:    4d14        .M      LDR      r5,[pc,#80] ; [0x20010134] = 0x20010888
        0x200100e4:    5d28        (]      LDRB     r0,[r5,r4]
        0x200100e6:    2801        .(      CMP      r0,#1
        0x200100e8:    d012        ..      BEQ      0x20010110 ; i2c_host_int_isr + 204
        0x200100ea:    2802        .(      CMP      r0,#2
        0x200100ec:    d118        ..      BNE      0x20010120 ; i2c_host_int_isr + 220
        0x200100ee:    200c        .       MOVS     r0,#0xc
        0x200100f0:    4360        `C      MULS     r0,r4,r0
        0x200100f2:    490e        .I      LDR      r1,[pc,#56] ; [0x2001012c] = 0x20010840
        0x200100f4:    1808        ..      ADDS     r0,r1,r0
        0x200100f6:    6880        .h      LDR      r0,[r0,#8]
        0x200100f8:    2800        .(      CMP      r0,#0
        0x200100fa:    d011        ..      BEQ      0x20010120 ; i2c_host_int_isr + 220
        0x200100fc:    4780        .G      BLX      r0
        0x200100fe:    e00f        ..      B        0x20010120 ; i2c_host_int_isr + 220
        0x20010100:    2302        .#      MOVS     r3,#2
        0x20010102:    7003        .p      STRB     r3,[r0,#0]
        0x20010104:    0048        H.      LSLS     r0,r1,#1
        0x20010106:    1c40        @.      ADDS     r0,r0,#1
        0x20010108:    0600        ..      LSLS     r0,r0,#24
        0x2001010a:    1d40        @.      ADDS     r0,r0,#5
        0x2001010c:    6090        .`      STR      r0,[r2,#8]
        0x2001010e:    bdb0        ..      POP      {r4,r5,r7,pc}
        0x20010110:    200c        .       MOVS     r0,#0xc
        0x20010112:    4360        `C      MULS     r0,r4,r0
        0x20010114:    4a05        .J      LDR      r2,[pc,#20] ; [0x2001012c] = 0x20010840
        0x20010116:    5812        .X      LDR      r2,[r2,r0]
        0x20010118:    2a00        .*      CMP      r2,#0
        0x2001011a:    d001        ..      BEQ      0x20010120 ; i2c_host_int_isr + 220
        0x2001011c:    0e08        ..      LSRS     r0,r1,#24
        0x2001011e:    4790        .G      BLX      r2
        0x20010120:    2000        .       MOVS     r0,#0
        0x20010122:    5528        (U      STRB     r0,[r5,r4]
        0x20010124:    bdb0        ..      POP      {r4,r5,r7,pc}
        0x20010126:    46c0        .F      MOV      r8,r8
    $d.15
    __arm_cp.6_0
        0x20010128:    40009000    ...@    DCD    1073778688
    __arm_cp.6_1
        0x2001012c:    20010840    @..     DCD    536938560
    __arm_cp.6_2
        0x20010130:    2001088a    ...     DCD    536938634
    __arm_cp.6_3
        0x20010134:    20010888    ...     DCD    536938632
    __arm_cp.6_4
        0x20010138:    20010858    X..     DCD    536938584
    $t.36
    i2c_master_int_isr
        0x2001013c:    4770        pG      BX       lr
        0x2001013e:    46c0        .F      MOV      r8,r8
    i2c_slave_int_isr
        0x20010140:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x20010142:    4604        .F      MOV      r4,r0
        0x20010144:    4d20         M      LDR      r5,[pc,#128] ; [0x200101c8] = 0x40009000
        0x20010146:    6828        (h      LDR      r0,[r5,#0]
        0x20010148:    2240        @"      MOVS     r2,#0x40
        0x2001014a:    4302        .C      ORRS     r2,r2,r0
        0x2001014c:    602a        *`      STR      r2,[r5,#0]
        0x2001014e:    481f        .H      LDR      r0,[pc,#124] ; [0x200101cc] = 0x20010888
        0x20010150:    5d02        .]      LDRB     r2,[r0,r4]
        0x20010152:    2a02        .*      CMP      r2,#2
        0x20010154:    d00e        ..      BEQ      0x20010174 ; i2c_slave_int_isr + 52
        0x20010156:    2a01        .*      CMP      r2,#1
        0x20010158:    d017        ..      BEQ      0x2001018a ; i2c_slave_int_isr + 74
        0x2001015a:    2a00        .*      CMP      r2,#0
        0x2001015c:    d132        2.      BNE      0x200101c4 ; i2c_slave_int_isr + 132
        0x2001015e:    22ff        ."      MOVS     r2,#0xff
        0x20010160:    3202        .2      ADDS     r2,#2
        0x20010162:    460b        .F      MOV      r3,r1
        0x20010164:    4013        .@      ANDS     r3,r3,r2
        0x20010166:    4293        .B      CMP      r3,r2
        0x20010168:    d12c        ,.      BNE      0x200101c4 ; i2c_slave_int_isr + 132
        0x2001016a:    03c9        ..      LSLS     r1,r1,#15
        0x2001016c:    d40a        ..      BMI      0x20010184 ; i2c_slave_int_isr + 68
        0x2001016e:    2102        .!      MOVS     r1,#2
        0x20010170:    5501        .U      STRB     r1,[r0,r4]
        0x20010172:    e025        %.      B        0x200101c0 ; i2c_slave_int_isr + 128
        0x20010174:    22ff        ."      MOVS     r2,#0xff
        0x20010176:    3202        .2      ADDS     r2,#2
        0x20010178:    460b        .F      MOV      r3,r1
        0x2001017a:    4013        .@      ANDS     r3,r3,r2
        0x2001017c:    4293        .B      CMP      r3,r2
        0x2001017e:    d110        ..      BNE      0x200101a2 ; i2c_slave_int_isr + 98
        0x20010180:    03c9        ..      LSLS     r1,r1,#15
        0x20010182:    d51d        ..      BPL      0x200101c0 ; i2c_slave_int_isr + 128
        0x20010184:    2101        .!      MOVS     r1,#1
        0x20010186:    5501        .U      STRB     r1,[r0,r4]
        0x20010188:    e007        ..      B        0x2001019a ; i2c_slave_int_isr + 90
        0x2001018a:    22ff        ."      MOVS     r2,#0xff
        0x2001018c:    3202        .2      ADDS     r2,#2
        0x2001018e:    32ff        .2      ADDS     r2,r2,#0xff
        0x20010190:    4211        .B      TST      r1,r2
        0x20010192:    d002        ..      BEQ      0x2001019a ; i2c_slave_int_isr + 90
        0x20010194:    2100        .!      MOVS     r1,#0
        0x20010196:    5501        .U      STRB     r1,[r0,r4]
        0x20010198:    bdb0        ..      POP      {r4,r5,r7,pc}
        0x2001019a:    4620         F      MOV      r0,r4
        0x2001019c:    f000f81c    ....    BL       i2c_buf_send_byte ; 0x200101d8
        0x200101a0:    bdb0        ..      POP      {r4,r5,r7,pc}
        0x200101a2:    200c        .       MOVS     r0,#0xc
        0x200101a4:    4360        `C      MULS     r0,r4,r0
        0x200101a6:    4a0a        .J      LDR      r2,[pc,#40] ; [0x200101d0] = 0x20010840
        0x200101a8:    5812        .X      LDR      r2,[r2,r0]
        0x200101aa:    2a00        .*      CMP      r2,#0
        0x200101ac:    d001        ..      BEQ      0x200101b2 ; i2c_slave_int_isr + 114
        0x200101ae:    0e08        ..      LSRS     r0,r1,#24
        0x200101b0:    4790        .G      BLX      r2
        0x200101b2:    2018        .       MOVS     r0,#0x18
        0x200101b4:    4360        `C      MULS     r0,r4,r0
        0x200101b6:    4907        .I      LDR      r1,[pc,#28] ; [0x200101d4] = 0x20010858
        0x200101b8:    1808        ..      ADDS     r0,r1,r0
        0x200101ba:    78c0        .x      LDRB     r0,[r0,#3]
        0x200101bc:    2801        .(      CMP      r0,#1
        0x200101be:    d101        ..      BNE      0x200101c4 ; i2c_slave_int_isr + 132
        0x200101c0:    2008        .       MOVS     r0,#8
        0x200101c2:    60a8        .`      STR      r0,[r5,#8]
        0x200101c4:    bdb0        ..      POP      {r4,r5,r7,pc}
        0x200101c6:    46c0        .F      MOV      r8,r8
    $d.43
    __arm_cp.21_0
        0x200101c8:    40009000    ...@    DCD    1073778688
    __arm_cp.21_1
        0x200101cc:    20010888    ...     DCD    536938632
    __arm_cp.21_2
        0x200101d0:    20010840    @..     DCD    536938560
    __arm_cp.21_3
        0x200101d4:    20010858    X..     DCD    536938584
    $t.44
    i2c_buf_send_byte
        0x200101d8:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x200101da:    2118        .!      MOVS     r1,#0x18
        0x200101dc:    4341        AC      MULS     r1,r0,r1
        0x200101de:    4a10        .J      LDR      r2,[pc,#64] ; [0x20010220] = 0x20010858
        0x200101e0:    1854        T.      ADDS     r4,r2,r1
        0x200101e2:    78a1        .x      LDRB     r1,[r4,#2]
        0x200101e4:    7863        cx      LDRB     r3,[r4,#1]
        0x200101e6:    1c62        b.      ADDS     r2,r4,#1
        0x200101e8:    428b        .B      CMP      r3,r1
        0x200101ea:    d204        ..      BCS      0x200101f6 ; i2c_buf_send_byte + 30
        0x200101ec:    18e4        ..      ADDS     r4,r4,r3
        0x200101ee:    7924        $y      LDRB     r4,[r4,#4]
        0x200101f0:    0624        $.      LSLS     r4,r4,#24
        0x200101f2:    1d25        %.      ADDS     r5,r4,#4
        0x200101f4:    e000        ..      B        0x200101f8 ; i2c_buf_send_byte + 32
        0x200101f6:    4d0b        .M      LDR      r5,[pc,#44] ; [0x20010224] = 0xff000004
        0x200101f8:    4c0b        .L      LDR      r4,[pc,#44] ; [0x20010228] = 0x40009000
        0x200101fa:    60a5        .`      STR      r5,[r4,#8]
        0x200101fc:    1c5b        [.      ADDS     r3,r3,#1
        0x200101fe:    7013        .p      STRB     r3,[r2,#0]
        0x20010200:    b2da        ..      UXTB     r2,r3
        0x20010202:    428a        .B      CMP      r2,r1
        0x20010204:    d10b        ..      BNE      0x2001021e ; i2c_buf_send_byte + 70
        0x20010206:    6821        !h      LDR      r1,[r4,#0]
        0x20010208:    2220         "      MOVS     r2,#0x20
        0x2001020a:    4391        .C      BICS     r1,r1,r2
        0x2001020c:    6021        !`      STR      r1,[r4,#0]
        0x2001020e:    210c        .!      MOVS     r1,#0xc
        0x20010210:    4341        AC      MULS     r1,r0,r1
        0x20010212:    4806        .H      LDR      r0,[pc,#24] ; [0x2001022c] = 0x20010840
        0x20010214:    1840        @.      ADDS     r0,r0,r1
        0x20010216:    6880        .h      LDR      r0,[r0,#8]
        0x20010218:    2800        .(      CMP      r0,#0
        0x2001021a:    d000        ..      BEQ      0x2001021e ; i2c_buf_send_byte + 70
        0x2001021c:    4780        .G      BLX      r0
        0x2001021e:    bdb0        ..      POP      {r4,r5,r7,pc}
    $d.45
    __arm_cp.22_0
        0x20010220:    20010858    X..     DCD    536938584
    __arm_cp.22_1
        0x20010224:    ff000004    ....    DCD    4278190084
    __arm_cp.22_2
        0x20010228:    40009000    ...@    DCD    1073778688
    __arm_cp.22_3
        0x2001022c:    20010840    @..     DCD    536938560
    $t.46
    i2c_isr
        0x20010230:    b580        ..      PUSH     {r7,lr}
        0x20010232:    4806        .H      LDR      r0,[pc,#24] ; [0x2001024c] = 0x4000900c
        0x20010234:    6801        .h      LDR      r1,[r0,#0]
        0x20010236:    0708        ..      LSLS     r0,r1,#28
        0x20010238:    d006        ..      BEQ      0x20010248 ; i2c_isr + 24
        0x2001023a:    4805        .H      LDR      r0,[pc,#20] ; [0x20010250] = 0x20010858
        0x2001023c:    7800        .x      LDRB     r0,[r0,#0]
        0x2001023e:    0080        ..      LSLS     r0,r0,#2
        0x20010240:    a204        ..      ADR      r2,{pc}+0x14 ; 0x20010254
        0x20010242:    5812        .X      LDR      r2,[r2,r0]
        0x20010244:    2000        .       MOVS     r0,#0
        0x20010246:    4790        .G      BLX      r2
        0x20010248:    bd80        ..      POP      {r7,pc}
        0x2001024a:    46c0        .F      MOV      r8,r8
    $d.47
    __arm_cp.23_0
        0x2001024c:    4000900c    ...@    DCD    1073778700
    __arm_cp.23_1
        0x20010250:    20010858    X..     DCD    536938584
    m_i2c_isr
        0x20010254:    20010141    A..     DCD    536936769
        0x20010258:    2001013d    =..     DCD    536936765
        0x2001025c:    20010045    E..     DCD    536936517
    $t.6
    spifls_get_flash_uid
        0x20010260:    b510        ..      PUSH     {r4,lr}
        0x20010262:    f7fffecd    ....    BL       critical_section_start ; 0x20010000
        0x20010266:    2001        .       MOVS     r0,#1
        0x20010268:    4601        .F      MOV      r1,r0
        0x2001026a:    f000f9a9    ....    BL       $Ven$TT$L$$spifls_host_clear_fifo_data ; 0x200105c0
        0x2001026e:    204b        K       MOVS     r0,#0x4b
        0x20010270:    2100        .!      MOVS     r1,#0
        0x20010272:    2408        .$      MOVS     r4,#8
        0x20010274:    460a        .F      MOV      r2,r1
        0x20010276:    4623        #F      MOV      r3,r4
        0x20010278:    f000f9a8    ....    BL       $Ven$TT$L$$spifls_host_send_cmd ; 0x200105cc
        0x2001027c:    4803        .H      LDR      r0,[pc,#12] ; [0x2001028c] = 0x200108a0
        0x2001027e:    1d00        ..      ADDS     r0,r0,#4
        0x20010280:    4621        !F      MOV      r1,r4
        0x20010282:    f000f9a9    ....    BL       $Ven$TT$L$$spifls_host_get_rx_data ; 0x200105d8
        0x20010286:    f7fffecd    ....    BL       critical_section_end ; 0x20010024
        0x2001028a:    bd10        ..      POP      {r4,pc}
    $d.7
    __arm_cp.3_0
        0x2001028c:    200108a0    ...     DCD    536938656
    $t.10
    wait_wip_done
        0x20010290:    b5f0        ..      PUSH     {r4-r7,lr}
        0x20010292:    b081        ..      SUB      sp,sp,#4
        0x20010294:    4604        .F      MOV      r4,r0
        0x20010296:    2100        .!      MOVS     r1,#0
        0x20010298:    9100        ..      STR      r1,[sp,#0]
        0x2001029a:    480c        .H      LDR      r0,[pc,#48] ; [0x200102cc] = 0x20010648
        0x2001029c:    7806        .x      LDRB     r6,[r0,#0]
        0x2001029e:    2001        .       MOVS     r0,#1
        0x200102a0:    f000f98e    ....    BL       $Ven$TT$L$$spifls_host_clear_fifo_data ; 0x200105c0
        0x200102a4:    2502        .%      MOVS     r5,#2
        0x200102a6:    4035        5@      ANDS     r5,r5,r6
        0x200102a8:    2005        .       MOVS     r0,#5
        0x200102aa:    2601        .&      MOVS     r6,#1
        0x200102ac:    4621        !F      MOV      r1,r4
        0x200102ae:    462a        *F      MOV      r2,r5
        0x200102b0:    4633        3F      MOV      r3,r6
        0x200102b2:    f000f98b    ....    BL       $Ven$TT$L$$spifls_host_send_cmd ; 0x200105cc
        0x200102b6:    466f        oF      MOV      r7,sp
        0x200102b8:    4638        8F      MOV      r0,r7
        0x200102ba:    4631        1F      MOV      r1,r6
        0x200102bc:    f000f98c    ....    BL       $Ven$TT$L$$spifls_host_get_rx_data ; 0x200105d8
        0x200102c0:    7838        8x      LDRB     r0,[r7,#0]
        0x200102c2:    07c0        ..      LSLS     r0,r0,#31
        0x200102c4:    d1f0        ..      BNE      0x200102a8 ; wait_wip_done + 24
        0x200102c6:    b001        ..      ADD      sp,sp,#4
        0x200102c8:    bdf0        ..      POP      {r4-r7,pc}
        0x200102ca:    46c0        .F      MOV      r8,r8
    $d.11
    __arm_cp.5_0
        0x200102cc:    20010648    H..     DCD    536938056
    $t.16
    spifls_block_erase
        0x200102d0:    b570        p.      PUSH     {r4-r6,lr}
        0x200102d2:    4604        .F      MOV      r4,r0
        0x200102d4:    f7fffe94    ....    BL       critical_section_start ; 0x20010000
        0x200102d8:    f000f984    ....    BL       $Ven$TT$L$$spifls_host_read_disable ; 0x200105e4
        0x200102dc:    26ff        .&      MOVS     r6,#0xff
        0x200102de:    2500        .%      MOVS     r5,#0
        0x200102e0:    4630        0F      MOV      r0,r6
        0x200102e2:    4621        !F      MOV      r1,r4
        0x200102e4:    462a        *F      MOV      r2,r5
        0x200102e6:    462b        +F      MOV      r3,r5
        0x200102e8:    f000f970    ..p.    BL       $Ven$TT$L$$spifls_host_send_cmd ; 0x200105cc
        0x200102ec:    0630        0.      LSLS     r0,r6,#24
        0x200102ee:    4626        &F      MOV      r6,r4
        0x200102f0:    4386        .C      BICS     r6,r6,r0
        0x200102f2:    2006        .       MOVS     r0,#6
        0x200102f4:    4631        1F      MOV      r1,r6
        0x200102f6:    462a        *F      MOV      r2,r5
        0x200102f8:    462b        +F      MOV      r3,r5
        0x200102fa:    f000f967    ..g.    BL       $Ven$TT$L$$spifls_host_send_cmd ; 0x200105cc
        0x200102fe:    20d8        .       MOVS     r0,#0xd8
        0x20010300:    4631        1F      MOV      r1,r6
        0x20010302:    462a        *F      MOV      r2,r5
        0x20010304:    462b        +F      MOV      r3,r5
        0x20010306:    f000f961    ..a.    BL       $Ven$TT$L$$spifls_host_send_cmd ; 0x200105cc
        0x2001030a:    4630        0F      MOV      r0,r6
        0x2001030c:    f7ffffc0    ....    BL       wait_wip_done ; 0x20010290
        0x20010310:    20a3        .       MOVS     r0,#0xa3
        0x20010312:    4621        !F      MOV      r1,r4
        0x20010314:    462a        *F      MOV      r2,r5
        0x20010316:    462b        +F      MOV      r3,r5
        0x20010318:    f000f958    ..X.    BL       $Ven$TT$L$$spifls_host_send_cmd ; 0x200105cc
        0x2001031c:    f000f968    ..h.    BL       $Ven$TT$L$$spifls_host_read_enable ; 0x200105f0
        0x20010320:    f7fffe80    ....    BL       critical_section_end ; 0x20010024
        0x20010324:    2001        .       MOVS     r0,#1
        0x20010326:    bd70        p.      POP      {r4-r6,pc}
    spifls_sector_erase
        0x20010328:    b570        p.      PUSH     {r4-r6,lr}
        0x2001032a:    4604        .F      MOV      r4,r0
        0x2001032c:    f7fffe68    ..h.    BL       critical_section_start ; 0x20010000
        0x20010330:    f000f958    ..X.    BL       $Ven$TT$L$$spifls_host_read_disable ; 0x200105e4
        0x20010334:    26ff        .&      MOVS     r6,#0xff
        0x20010336:    2500        .%      MOVS     r5,#0
        0x20010338:    4630        0F      MOV      r0,r6
        0x2001033a:    4621        !F      MOV      r1,r4
        0x2001033c:    462a        *F      MOV      r2,r5
        0x2001033e:    462b        +F      MOV      r3,r5
        0x20010340:    f000f944    ..D.    BL       $Ven$TT$L$$spifls_host_send_cmd ; 0x200105cc
        0x20010344:    0630        0.      LSLS     r0,r6,#24
        0x20010346:    4384        .C      BICS     r4,r4,r0
        0x20010348:    2006        .       MOVS     r0,#6
        0x2001034a:    4621        !F      MOV      r1,r4
        0x2001034c:    462a        *F      MOV      r2,r5
        0x2001034e:    462b        +F      MOV      r3,r5
        0x20010350:    f000f93c    ..<.    BL       $Ven$TT$L$$spifls_host_send_cmd ; 0x200105cc
        0x20010354:    2020                MOVS     r0,#0x20
        0x20010356:    4621        !F      MOV      r1,r4
        0x20010358:    462a        *F      MOV      r2,r5
        0x2001035a:    462b        +F      MOV      r3,r5
        0x2001035c:    f000f936    ..6.    BL       $Ven$TT$L$$spifls_host_send_cmd ; 0x200105cc
        0x20010360:    4620         F      MOV      r0,r4
        0x20010362:    f7ffff95    ....    BL       wait_wip_done ; 0x20010290
        0x20010366:    f000f943    ..C.    BL       $Ven$TT$L$$spifls_host_read_enable ; 0x200105f0
        0x2001036a:    f7fffe5b    ..[.    BL       critical_section_end ; 0x20010024
        0x2001036e:    2001        .       MOVS     r0,#1
        0x20010370:    bd70        p.      POP      {r4-r6,pc}
    spifls_chip_erase
        0x20010372:    2001        .       MOVS     r0,#1
        0x20010374:    4770        pG      BX       lr
        0x20010376:    46c0        .F      MOV      r8,r8
    spifls_write
        0x20010378:    b5f0        ..      PUSH     {r4-r7,lr}
        0x2001037a:    b085        ..      SUB      sp,sp,#0x14
        0x2001037c:    4605        .F      MOV      r5,r0
        0x2001037e:    2001        .       MOVS     r0,#1
        0x20010380:    2a00        .*      CMP      r2,#0
        0x20010382:    d036        6.      BEQ      0x200103f2 ; spifls_write + 122
        0x20010384:    4607        .F      MOV      r7,r0
        0x20010386:    9203        ..      STR      r2,[sp,#0xc]
        0x20010388:    9102        ..      STR      r1,[sp,#8]
        0x2001038a:    f7fffe39    ..9.    BL       critical_section_start ; 0x20010000
        0x2001038e:    f000f929    ..).    BL       $Ven$TT$L$$spifls_host_read_disable ; 0x200105e4
        0x20010392:    20ff        .       MOVS     r0,#0xff
        0x20010394:    9001        ..      STR      r0,[sp,#4]
        0x20010396:    2600        .&      MOVS     r6,#0
        0x20010398:    4629        )F      MOV      r1,r5
        0x2001039a:    4632        2F      MOV      r2,r6
        0x2001039c:    4633        3F      MOV      r3,r6
        0x2001039e:    f000f915    ....    BL       $Ven$TT$L$$spifls_host_send_cmd ; 0x200105cc
        0x200103a2:    4815        .H      LDR      r0,[pc,#84] ; [0x200103f8] = 0x20010648
        0x200103a4:    7804        .x      LDRB     r4,[r0,#0]
        0x200103a6:    4630        0F      MOV      r0,r6
        0x200103a8:    9704        ..      STR      r7,[sp,#0x10]
        0x200103aa:    4639        9F      MOV      r1,r7
        0x200103ac:    f000f908    ....    BL       $Ven$TT$L$$spifls_host_clear_fifo_data ; 0x200105c0
        0x200103b0:    2702        .'      MOVS     r7,#2
        0x200103b2:    403c        <@      ANDS     r4,r4,r7
        0x200103b4:    0862        b.      LSRS     r2,r4,#1
        0x200103b6:    9802        ..      LDR      r0,[sp,#8]
        0x200103b8:    9903        ..      LDR      r1,[sp,#0xc]
        0x200103ba:    f000f91f    ....    BL       $Ven$TT$L$$spifls_host_send_tx_fifo_data ; 0x200105fc
        0x200103be:    9801        ..      LDR      r0,[sp,#4]
        0x200103c0:    0600        ..      LSLS     r0,r0,#24
        0x200103c2:    4385        .C      BICS     r5,r5,r0
        0x200103c4:    2006        .       MOVS     r0,#6
        0x200103c6:    4629        )F      MOV      r1,r5
        0x200103c8:    4632        2F      MOV      r2,r6
        0x200103ca:    4633        3F      MOV      r3,r6
        0x200103cc:    f000f8fe    ....    BL       $Ven$TT$L$$spifls_host_send_cmd ; 0x200105cc
        0x200103d0:    2c00        .,      CMP      r4,#0
        0x200103d2:    d000        ..      BEQ      0x200103d6 ; spifls_write + 94
        0x200103d4:    2732        2'      MOVS     r7,#0x32
        0x200103d6:    4638        8F      MOV      r0,r7
        0x200103d8:    4629        )F      MOV      r1,r5
        0x200103da:    4632        2F      MOV      r2,r6
        0x200103dc:    4633        3F      MOV      r3,r6
        0x200103de:    f000f8f5    ....    BL       $Ven$TT$L$$spifls_host_send_cmd ; 0x200105cc
        0x200103e2:    4628        (F      MOV      r0,r5
        0x200103e4:    f7ffff54    ..T.    BL       wait_wip_done ; 0x20010290
        0x200103e8:    f000f902    ....    BL       $Ven$TT$L$$spifls_host_read_enable ; 0x200105f0
        0x200103ec:    f7fffe1a    ....    BL       critical_section_end ; 0x20010024
        0x200103f0:    9804        ..      LDR      r0,[sp,#0x10]
        0x200103f2:    b005        ..      ADD      sp,sp,#0x14
        0x200103f4:    bdf0        ..      POP      {r4-r7,pc}
        0x200103f6:    46c0        .F      MOV      r8,r8
    $d.17
    __arm_cp.11_0
        0x200103f8:    20010648    H..     DCD    536938056
    $t.18
    spifls_read
        0x200103fc:    b570        p.      PUSH     {r4-r6,lr}
        0x200103fe:    4614        .F      MOV      r4,r2
        0x20010400:    460d        .F      MOV      r5,r1
        0x20010402:    4606        .F      MOV      r6,r0
        0x20010404:    f7fffdfc    ....    BL       critical_section_start ; 0x20010000
        0x20010408:    4809        .H      LDR      r0,[pc,#36] ; [0x20010430] = 0x20010648
        0x2001040a:    7840        @x      LDRB     r0,[r0,#1]
        0x2001040c:    2802        .(      CMP      r0,#2
        0x2001040e:    d001        ..      BEQ      0x20010414 ; spifls_read + 24
        0x20010410:    203b        ;       MOVS     r0,#0x3b
        0x20010412:    e000        ..      B        0x20010416 ; spifls_read + 26
        0x20010414:    20eb        .       MOVS     r0,#0xeb
        0x20010416:    b2a3        ..      UXTH     r3,r4
        0x20010418:    2200        ."      MOVS     r2,#0
        0x2001041a:    4631        1F      MOV      r1,r6
        0x2001041c:    f000f8d6    ....    BL       $Ven$TT$L$$spifls_host_send_cmd ; 0x200105cc
        0x20010420:    4628        (F      MOV      r0,r5
        0x20010422:    4621        !F      MOV      r1,r4
        0x20010424:    f000f8d8    ....    BL       $Ven$TT$L$$spifls_host_get_rx_data ; 0x200105d8
        0x20010428:    f7fffdfc    ....    BL       critical_section_end ; 0x20010024
        0x2001042c:    2001        .       MOVS     r0,#1
        0x2001042e:    bd70        p.      POP      {r4-r6,pc}
    $d.19
    __arm_cp.12_0
        0x20010430:    20010648    H..     DCD    536938056
    $t.23
    spi_flash_erase
        0x20010434:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x20010436:    460c        .F      MOV      r4,r1
        0x20010438:    4605        .F      MOV      r5,r0
        0x2001043a:    42a5        .B      CMP      r5,r4
        0x2001043c:    d207        ..      BCS      0x2001044e ; spi_flash_erase + 26
        0x2001043e:    4628        (F      MOV      r0,r5
        0x20010440:    f7ffff72    ..r.    BL       spifls_sector_erase ; 0x20010328
        0x20010444:    2001        .       MOVS     r0,#1
        0x20010446:    0300        ..      LSLS     r0,r0,#12
        0x20010448:    182d        -.      ADDS     r5,r5,r0
        0x2001044a:    0ca8        ..      LSRS     r0,r5,#18
        0x2001044c:    d0f5        ..      BEQ      0x2001043a ; spi_flash_erase + 6
        0x2001044e:    2000        .       MOVS     r0,#0
        0x20010450:    bdb0        ..      POP      {r4,r5,r7,pc}
    spi_flash_write
        0x20010452:    b5f0        ..      PUSH     {r4-r7,lr}
        0x20010454:    b087        ..      SUB      sp,sp,#0x1c
        0x20010456:    461d        .F      MOV      r5,r3
        0x20010458:    460f        .F      MOV      r7,r1
        0x2001045a:    4606        .F      MOV      r6,r0
        0x2001045c:    2000        .       MOVS     r0,#0
        0x2001045e:    6010        .`      STR      r0,[r2,#0]
        0x20010460:    24ff        .$      MOVS     r4,#0xff
        0x20010462:    4630        0F      MOV      r0,r6
        0x20010464:    43a0        .C      BICS     r0,r0,r4
        0x20010466:    2101        .!      MOVS     r1,#1
        0x20010468:    020b        ..      LSLS     r3,r1,#8
        0x2001046a:    2800        .(      CMP      r0,#0
        0x2001046c:    9306        ..      STR      r3,[sp,#0x18]
        0x2001046e:    d037        7.      BEQ      0x200104e0 ; spi_flash_write + 142
        0x20010470:    18c0        ..      ADDS     r0,r0,r3
        0x20010472:    19b9        ..      ADDS     r1,r7,r6
        0x20010474:    4281        .B      CMP      r1,r0
        0x20010476:    d333        3.      BCC      0x200104e0 ; spi_flash_write + 142
        0x20010478:    9404        ..      STR      r4,[sp,#0x10]
        0x2001047a:    9205        ..      STR      r2,[sp,#0x14]
        0x2001047c:    1b81        ..      SUBS     r1,r0,r6
        0x2001047e:    b28c        ..      UXTH     r4,r1
        0x20010480:    1c58        X.      ADDS     r0,r3,#1
        0x20010482:    4284        .B      CMP      r4,r0
        0x20010484:    d208        ..      BCS      0x20010498 ; spi_flash_write + 70
        0x20010486:    4630        0F      MOV      r0,r6
        0x20010488:    4629        )F      MOV      r1,r5
        0x2001048a:    4622        "F      MOV      r2,r4
        0x2001048c:    f7ffff74    ..t.    BL       spifls_write ; 0x20010378
        0x20010490:    4620         F      MOV      r0,r4
        0x20010492:    4621        !F      MOV      r1,r4
        0x20010494:    9c05        ..      LDR      r4,[sp,#0x14]
        0x20010496:    e01b        ..      B        0x200104d0 ; spi_flash_write + 126
        0x20010498:    4630        0F      MOV      r0,r6
        0x2001049a:    9101        ..      STR      r1,[sp,#4]
        0x2001049c:    4629        )F      MOV      r1,r5
        0x2001049e:    9402        ..      STR      r4,[sp,#8]
        0x200104a0:    461a        .F      MOV      r2,r3
        0x200104a2:    9703        ..      STR      r7,[sp,#0xc]
        0x200104a4:    461f        .F      MOV      r7,r3
        0x200104a6:    f7ffff67    ..g.    BL       spifls_write ; 0x20010378
        0x200104aa:    9c05        ..      LDR      r4,[sp,#0x14]
        0x200104ac:    6820         h      LDR      r0,[r4,#0]
        0x200104ae:    19c0        ..      ADDS     r0,r0,r7
        0x200104b0:    6020         `      STR      r0,[r4,#0]
        0x200104b2:    19f6        ..      ADDS     r6,r6,r7
        0x200104b4:    19ed        ..      ADDS     r5,r5,r7
        0x200104b6:    9f03        ..      LDR      r7,[sp,#0xc]
        0x200104b8:    9804        ..      LDR      r0,[sp,#0x10]
        0x200104ba:    0200        ..      LSLS     r0,r0,#8
        0x200104bc:    9901        ..      LDR      r1,[sp,#4]
        0x200104be:    1808        ..      ADDS     r0,r1,r0
        0x200104c0:    b282        ..      UXTH     r2,r0
        0x200104c2:    9204        ..      STR      r2,[sp,#0x10]
        0x200104c4:    4630        0F      MOV      r0,r6
        0x200104c6:    4629        )F      MOV      r1,r5
        0x200104c8:    f7ffff56    ..V.    BL       spifls_write ; 0x20010378
        0x200104cc:    9904        ..      LDR      r1,[sp,#0x10]
        0x200104ce:    9802        ..      LDR      r0,[sp,#8]
        0x200104d0:    1a3f        ?.      SUBS     r7,r7,r0
        0x200104d2:    6820         h      LDR      r0,[r4,#0]
        0x200104d4:    1840        @.      ADDS     r0,r0,r1
        0x200104d6:    6020         `      STR      r0,[r4,#0]
        0x200104d8:    186d        m.      ADDS     r5,r5,r1
        0x200104da:    1876        v.      ADDS     r6,r6,r1
        0x200104dc:    4622        "F      MOV      r2,r4
        0x200104de:    9b06        ..      LDR      r3,[sp,#0x18]
        0x200104e0:    2f00        ./      CMP      r7,#0
        0x200104e2:    d01e        ..      BEQ      0x20010522 ; spi_flash_write + 208
        0x200104e4:    b2f8        ..      UXTB     r0,r7
        0x200104e6:    9005        ..      STR      r0,[sp,#0x14]
        0x200104e8:    0a3c        <.      LSRS     r4,r7,#8
        0x200104ea:    d00e        ..      BEQ      0x2001050a ; spi_flash_write + 184
        0x200104ec:    4630        0F      MOV      r0,r6
        0x200104ee:    4629        )F      MOV      r1,r5
        0x200104f0:    4617        .F      MOV      r7,r2
        0x200104f2:    461a        .F      MOV      r2,r3
        0x200104f4:    f7ffff40    ..@.    BL       spifls_write ; 0x20010378
        0x200104f8:    9b06        ..      LDR      r3,[sp,#0x18]
        0x200104fa:    463a        :F      MOV      r2,r7
        0x200104fc:    6838        8h      LDR      r0,[r7,#0]
        0x200104fe:    18c0        ..      ADDS     r0,r0,r3
        0x20010500:    6038        8`      STR      r0,[r7,#0]
        0x20010502:    18ed        ..      ADDS     r5,r5,r3
        0x20010504:    18f6        ..      ADDS     r6,r6,r3
        0x20010506:    1e64        d.      SUBS     r4,r4,#1
        0x20010508:    d1f0        ..      BNE      0x200104ec ; spi_flash_write + 154
        0x2001050a:    9f05        ..      LDR      r7,[sp,#0x14]
        0x2001050c:    2f00        ./      CMP      r7,#0
        0x2001050e:    d008        ..      BEQ      0x20010522 ; spi_flash_write + 208
        0x20010510:    4630        0F      MOV      r0,r6
        0x20010512:    4629        )F      MOV      r1,r5
        0x20010514:    4614        .F      MOV      r4,r2
        0x20010516:    463a        :F      MOV      r2,r7
        0x20010518:    f7ffff2e    ....    BL       spifls_write ; 0x20010378
        0x2001051c:    6820         h      LDR      r0,[r4,#0]
        0x2001051e:    19c0        ..      ADDS     r0,r0,r7
        0x20010520:    6020         `      STR      r0,[r4,#0]
        0x20010522:    2000        .       MOVS     r0,#0
        0x20010524:    b007        ..      ADD      sp,sp,#0x1c
        0x20010526:    bdf0        ..      POP      {r4-r7,pc}
    spi_flash_ll_read
        0x20010528:    b5f0        ..      PUSH     {r4-r7,lr}
        0x2001052a:    b085        ..      SUB      sp,sp,#0x14
        0x2001052c:    4616        .F      MOV      r6,r2
        0x2001052e:    4604        .F      MOV      r4,r0
        0x20010530:    b2ca        ..      UXTB     r2,r1
        0x20010532:    9104        ..      STR      r1,[sp,#0x10]
        0x20010534:    0a0d        ..      LSRS     r5,r1,#8
        0x20010536:    2001        .       MOVS     r0,#1
        0x20010538:    0207        ..      LSLS     r7,r0,#8
        0x2001053a:    2000        .       MOVS     r0,#0
        0x2001053c:    2d00        .-      CMP      r5,#0
        0x2001053e:    d015        ..      BEQ      0x2001056c ; spi_flash_ll_read + 68
        0x20010540:    d014        ..      BEQ      0x2001056c ; spi_flash_ll_read + 68
        0x20010542:    9202        ..      STR      r2,[sp,#8]
        0x20010544:    9603        ..      STR      r6,[sp,#0xc]
        0x20010546:    9301        ..      STR      r3,[sp,#4]
        0x20010548:    461e        .F      MOV      r6,r3
        0x2001054a:    4620         F      MOV      r0,r4
        0x2001054c:    4631        1F      MOV      r1,r6
        0x2001054e:    463a        :F      MOV      r2,r7
        0x20010550:    f7ffff54    ..T.    BL       spifls_read ; 0x200103fc
        0x20010554:    19f6        ..      ADDS     r6,r6,r7
        0x20010556:    19e4        ..      ADDS     r4,r4,r7
        0x20010558:    1e6d        m.      SUBS     r5,r5,#1
        0x2001055a:    d1f6        ..      BNE      0x2001054a ; spi_flash_ll_read + 34
        0x2001055c:    21ff        .!      MOVS     r1,#0xff
        0x2001055e:    9d04        ..      LDR      r5,[sp,#0x10]
        0x20010560:    4628        (F      MOV      r0,r5
        0x20010562:    4388        .C      BICS     r0,r0,r1
        0x20010564:    9e03        ..      LDR      r6,[sp,#0xc]
        0x20010566:    9a02        ..      LDR      r2,[sp,#8]
        0x20010568:    9b01        ..      LDR      r3,[sp,#4]
        0x2001056a:    e000        ..      B        0x2001056e ; spi_flash_ll_read + 70
        0x2001056c:    9d04        ..      LDR      r5,[sp,#0x10]
        0x2001056e:    2a00        .*      CMP      r2,#0
        0x20010570:    d003        ..      BEQ      0x2001057a ; spi_flash_ll_read + 82
        0x20010572:    1819        ..      ADDS     r1,r3,r0
        0x20010574:    4620         F      MOV      r0,r4
        0x20010576:    f7ffff41    ..A.    BL       spifls_read ; 0x200103fc
        0x2001057a:    6035        5`      STR      r5,[r6,#0]
        0x2001057c:    2000        .       MOVS     r0,#0
        0x2001057e:    b005        ..      ADD      sp,sp,#0x14
        0x20010580:    bdf0        ..      POP      {r4-r7,pc}
        0x20010582:    46c0        .F      MOV      r8,r8
    spi_flash_cache_on
        0x20010584:    4801        .H      LDR      r0,[pc,#4] ; [0x2001058c] = 0x40107000
        0x20010586:    4902        .I      LDR      r1,[pc,#8] ; [0x20010590] = 0x3060
        0x20010588:    6001        .`      STR      r1,[r0,#0]
        0x2001058a:    4770        pG      BX       lr
    $d.27
    __arm_cp.20_0
        0x2001058c:    40107000    .p.@    DCD    1074819072
    __arm_cp.20_1
        0x20010590:    00003060    `0..    DCD    12384
    $t.28
    spi_flash_cache_off
        0x20010594:    4801        .H      LDR      r0,[pc,#4] ; [0x2001059c] = 0x40107000
        0x20010596:    2100        .!      MOVS     r1,#0
        0x20010598:    6001        .`      STR      r1,[r0,#0]
        0x2001059a:    4770        pG      BX       lr
    $d.29
    __arm_cp.21_0
        0x2001059c:    40107000    .p.@    DCD    1074819072
    $t.30
    spi_flash_deep_pd
        0x200105a0:    b580        ..      PUSH     {r7,lr}
        0x200105a2:    20b9        .       MOVS     r0,#0xb9
        0x200105a4:    2100        .!      MOVS     r1,#0
        0x200105a6:    460a        .F      MOV      r2,r1
        0x200105a8:    460b        .F      MOV      r3,r1
        0x200105aa:    f000f80f    ....    BL       $Ven$TT$L$$spifls_host_send_cmd ; 0x200105cc
        0x200105ae:    bd80        ..      POP      {r7,pc}
    spi_flash_release_deep_pd
        0x200105b0:    b580        ..      PUSH     {r7,lr}
        0x200105b2:    20ab        .       MOVS     r0,#0xab
        0x200105b4:    2100        .!      MOVS     r1,#0
        0x200105b6:    460a        .F      MOV      r2,r1
        0x200105b8:    460b        .F      MOV      r3,r1
        0x200105ba:    f000f807    ....    BL       $Ven$TT$L$$spifls_host_send_cmd ; 0x200105cc
        0x200105be:    bd80        ..      POP      {r7,pc}
    $t
    $Ven$TT$L$$spifls_host_clear_fifo_data
        0x200105c0:    b403        ..      PUSH     {r0,r1}
        0x200105c2:    4801        .H      LDR      r0,[pc,#4] ; [0x200105c8] = 0x8004a11
        0x200105c4:    9001        ..      STR      r0,[sp,#4]
        0x200105c6:    bd01        ..      POP      {r0,pc}
    $d
        0x200105c8:    08004a11    .J..    DCD    134236689
    $t
    $Ven$TT$L$$spifls_host_send_cmd
        0x200105cc:    b403        ..      PUSH     {r0,r1}
        0x200105ce:    4801        .H      LDR      r0,[pc,#4] ; [0x200105d4] = 0x8004a9d
        0x200105d0:    9001        ..      STR      r0,[sp,#4]
        0x200105d2:    bd01        ..      POP      {r0,pc}
    $d
        0x200105d4:    08004a9d    .J..    DCD    134236829
    $t
    $Ven$TT$L$$spifls_host_get_rx_data
        0x200105d8:    b403        ..      PUSH     {r0,r1}
        0x200105da:    4801        .H      LDR      r0,[pc,#4] ; [0x200105e0] = 0x8004a15
        0x200105dc:    9001        ..      STR      r0,[sp,#4]
        0x200105de:    bd01        ..      POP      {r0,pc}
    $d
        0x200105e0:    08004a15    .J..    DCD    134236693
    $t
    $Ven$TT$L$$spifls_host_read_disable
        0x200105e4:    b403        ..      PUSH     {r0,r1}
        0x200105e6:    4801        .H      LDR      r0,[pc,#4] ; [0x200105ec] = 0x8004a89
        0x200105e8:    9001        ..      STR      r0,[sp,#4]
        0x200105ea:    bd01        ..      POP      {r0,pc}
    $d
        0x200105ec:    08004a89    .J..    DCD    134236809
    $t
    $Ven$TT$L$$spifls_host_read_enable
        0x200105f0:    b403        ..      PUSH     {r0,r1}
        0x200105f2:    4801        .H      LDR      r0,[pc,#4] ; [0x200105f8] = 0x8004a99
        0x200105f4:    9001        ..      STR      r0,[sp,#4]
        0x200105f6:    bd01        ..      POP      {r0,pc}
    $d
        0x200105f8:    08004a99    .J..    DCD    134236825
    $t
    $Ven$TT$L$$spifls_host_send_tx_fifo_data
        0x200105fc:    b403        ..      PUSH     {r0,r1}
        0x200105fe:    4801        .H      LDR      r0,[pc,#4] ; [0x20010604] = 0x8004afd
        0x20010600:    9001        ..      STR      r0,[sp,#4]
        0x20010602:    bd01        ..      POP      {r0,pc}
    $d
        0x20010604:    08004afd    .J..    DCD    134236925

** Section #6 'RW_RAM' (SHT_PROGBITS) [SHF_ALLOC + SHF_WRITE]
    Size   : 80 bytes (alignment 4)
    Address: 0x20010608


** Section #7 'RW_RAM' (SHT_NOBITS) [SHF_ALLOC + SHF_WRITE]
    Size   : 1696 bytes (alignment 8)
    Address: 0x20010658


** Section #8 'ARM_LIB_HEAP' (SHT_NOBITS) [SHF_ALLOC + SHF_WRITE]
    Size   : 512 bytes
    Address: 0x20010cf8


** Section #9 'ARM_LIB_STACK' (SHT_NOBITS) [SHF_ALLOC + SHF_WRITE]
    Size   : 512 bytes
    Address: 0x2001fe00


** Section #10 'RADAR_RAM' (SHT_PROGBITS) [SHF_ALLOC + SHF_WRITE]
    Size   : 8 bytes (alignment 32)
    Address: 0x20020000


** Section #11 'FFT_WIN_RAM' (SHT_PROGBITS) [SHF_ALLOC + SHF_WRITE]
    Size   : 496 bytes (alignment 32)
    Address: 0x40011000


** Section #12 '.debug_abbrev' (SHT_PROGBITS)
    Size   : 15276 bytes


** Section #13 '.debug_frame' (SHT_PROGBITS)
    Size   : 13228 bytes


** Section #14 '.debug_info' (SHT_PROGBITS)
    Size   : 86888 bytes


** Section #15 '.debug_line' (SHT_PROGBITS)
    Size   : 46383 bytes


** Section #16 '.debug_loc' (SHT_PROGBITS)
    Size   : 48151 bytes


** Section #17 '.debug_str' (SHT_PROGBITS)
    Size   : 71246 bytes


** Section #18 '.debug_ranges' (SHT_PROGBITS)
    Size   : 5784 bytes


** Section #19 '.symtab' (SHT_SYMTAB)
    Size   : 21328 bytes (alignment 4)
    String table #20 '.strtab'
    Last local symbol no. 955


** Section #20 '.strtab' (SHT_STRTAB)
    Size   : 13592 bytes


** Section #21 '.note' (SHT_NOTE)
    Size   : 60 bytes (alignment 4)


** Section #22 '.comment' (SHT_PROGBITS)
    Size   : 1876 bytes


** Section #23 '.shstrtab' (SHT_STRTAB)
    Size   : 236 bytes


