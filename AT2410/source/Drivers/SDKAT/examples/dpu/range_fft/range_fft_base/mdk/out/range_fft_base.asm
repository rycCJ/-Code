
========================================================================

** ELF Header Information

    File Name: E:\Designed\Airtouching\AT2410\at2410_sdk_v0.6.1_beta_20260320\examples\dpu\range_fft\range_fft_base\mdk\out\range_fft_base.axf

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
    Section header entries: 21

    Program header offset: 361756 (0x0005851c)
    Section header offset: 361788 (0x0005853c)

    Section header string table index: 20

========================================================================

** Program header #0 (PT_LOAD) [PF_X + PF_W + PF_R + PF_ARM_ENTRY]
    Size : 38736 bytes (21220 bytes in file)
    Virtual address: 0x08000100 (Alignment 32)


========================================================================

** Section #1 'ER_IROM1' (SHT_PROGBITS) [SHF_ALLOC + SHF_EXECINSTR]
    Size   : 19028 bytes (alignment 4)
    Address: 0x08000100

    $d.realdata
    RESET
    __Vectors
        0x08000100:    20001ac0    ...     DCD    536877760
        0x08000104:    080002d9    ....    DCD    134218457
        0x08000108:    080007d7    ....    DCD    134219735
        0x0800010c:    080002e5    ....    DCD    134218469
        0x08000110:    00000000    ....    DCD    0
        0x08000114:    00000000    ....    DCD    0
        0x08000118:    00000000    ....    DCD    0
        0x0800011c:    00000000    ....    DCD    0
        0x08000120:    00000000    ....    DCD    0
        0x08000124:    00000000    ....    DCD    0
        0x08000128:    00000000    ....    DCD    0
        0x0800012c:    080007e7    ....    DCD    134219751
        0x08000130:    00000000    ....    DCD    0
        0x08000134:    00000000    ....    DCD    0
        0x08000138:    080007d9    ....    DCD    134219737
        0x0800013c:    20001061    a..     DCD    536875105
        0x08000140:    08000831    1...    DCD    134219825
        0x08000144:    0800083b    ;...    DCD    134219835
        0x08000148:    08000845    E...    DCD    134219845
        0x0800014c:    0800084f    O...    DCD    134219855
        0x08000150:    0800076f    o...    DCD    134219631
        0x08000154:    08000859    Y...    DCD    134219865
        0x08000158:    08000863    c...    DCD    134219875
        0x0800015c:    0800086d    m...    DCD    134219885
        0x08000160:    080007e3    ....    DCD    134219747
        0x08000164:    080007e5    ....    DCD    134219749
        0x08000168:    080007c5    ....    DCD    134219717
        0x0800016c:    080007bd    ....    DCD    134219709
        0x08000170:    080002ed    ....    DCD    134218477
        0x08000174:    0800076d    m...    DCD    134219629
        0x08000178:    080007db    ....    DCD    134219739
        0x0800017c:    080002ed    ....    DCD    134218477
        0x08000180:    080002ed    ....    DCD    134218477
        0x08000184:    080007c7    ....    DCD    134219719
        0x08000188:    080002ed    ....    DCD    134218477
        0x0800018c:    08000765    e...    DCD    134219621
        0x08000190:    080002ed    ....    DCD    134218477
        0x08000194:    080002ed    ....    DCD    134218477
        0x08000198:    080007cf    ....    DCD    134219727
        0x0800019c:    080002ed    ....    DCD    134218477
        0x080001a0:    08000777    w...    DCD    134219639
        0x080001a4:    08000781    ....    DCD    134219649
        0x080001a8:    0800078b    ....    DCD    134219659
        0x080001ac:    08000795    ....    DCD    134219669
        0x080001b0:    0800079f    ....    DCD    134219679
        0x080001b4:    080007a9    ....    DCD    134219689
        0x080001b8:    080007b3    ....    DCD    134219699
        0x080001bc:    08000763    c...    DCD    134219619
    $t
    !!!main
    __Vectors_End
    __main
        0x080001c0:    f000f802    ....    BL       __scatterload ; 0x80001c8
        0x080001c4:    f000f85b    ..[.    BL       __rt_entry ; 0x800027e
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
        0x080001d6:    f000f852    ..R.    BL       __rt_entry ; 0x800027e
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
        0x080001fc:    f000f83f    ..?.    BL       __rt_entry ; 0x800027e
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
        0x08000214:    000048f0    .H..    DCD    18672
        0x08000218:    00004940    @I..    DCD    18752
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
    .ARM.Collect$$_printf_percent$$00000000
    _printf_percent
        0x08000258:    b510        ..      PUSH     {r4,lr}
    .ARM.Collect$$_printf_percent$$00000009
    _printf_d
        0x0800025a:    2964        d)      CMP      r1,#0x64
        0x0800025c:    d102        ..      BNE      _printf_s ; 0x8000264
        0x0800025e:    f000f8dd    ....    BL       _printf_int_dec ; 0x800041c
        0x08000262:    bd10        ..      POP      {r4,pc}
    .ARM.Collect$$_printf_percent$$00000014
    _printf_s
        0x08000264:    2973        s)      CMP      r1,#0x73
        0x08000266:    d102        ..      BNE      _printf_percent_end ; 0x800026e
        0x08000268:    f000fa12    ....    BL       _printf_string ; 0x8000690
        0x0800026c:    bd10        ..      POP      {r4,pc}
    .ARM.Collect$$_printf_percent$$00000017
    _printf_percent_end
        0x0800026e:    2000        .       MOVS     r0,#0
        0x08000270:    bd10        ..      POP      {r4,pc}
    .ARM.Collect$$libinit$$00000000
    __rt_lib_init
        0x08000272:    b51f        ..      PUSH     {r0-r4,lr}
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
        0x08000274:    f000f934    ..4.    BL       _rand_init ; 0x80004e0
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
        0x08000278:    bd1f        ..      POP      {r0-r4,pc}
    .ARM.Collect$$libshutdown$$00000000
    __rt_lib_shutdown
        0x0800027a:    b510        ..      PUSH     {r4,lr}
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
        0x0800027c:    bd10        ..      POP      {r4,pc}
    .ARM.Collect$$rtentry$$00000000
    .ARM.Collect$$rtentry$$00000002
    .ARM.Collect$$rtentry$$00000007
    __rt_entry
    __rt_entry_presh_1
    __rt_entry_sh
        0x0800027e:    4804        .H      LDR      r0,__lit__00000000 ; [0x8000290] = 0x20001000
        0x08000280:    4685        .F      MOV      sp,r0
    .ARM.Collect$$rtentry$$00000009
    .ARM.Collect$$rtentry$$0000000A
    __rt_entry_li
    __rt_entry_postsh_1
        0x08000282:    f7fffff6    ....    BL       __rt_lib_init ; 0x8000272
    .ARM.Collect$$rtentry$$0000000C
    .ARM.Collect$$rtentry$$0000000D
    __rt_entry_main
    __rt_entry_postli_1
        0x08000286:    f002fdad    ....    BL       main ; 0x8002de4
        0x0800028a:    f000fa45    ..E.    BL       exit ; 0x8000718
        0x0800028e:    0000        ..      MOVS     r0,r0
    $d
    .ARM.Collect$$rtentry$$00002718
    __lit__00000000
        0x08000290:    20001000    ...     DCD    536875008
    $t
    .ARM.Collect$$rtexit$$00000000
    __rt_exit
        0x08000294:    b403        ..      PUSH     {r0,r1}
    .ARM.Collect$$rtexit$$00000002
    .ARM.Collect$$rtexit$$00000003
    __rt_exit_ls
    __rt_exit_prels_1
        0x08000296:    f7fffff0    ....    BL       __rt_lib_shutdown ; 0x800027a
    .ARM.Collect$$rtexit$$00000004
    __rt_exit_exit
        0x0800029a:    bc03        ..      POP      {r0,r1}
        0x0800029c:    f000fb1a    ....    BL       _sys_exit ; 0x80008d4
    .emb_text
    __aeabi_memcpy4
    __aeabi_memcpy8
        0x080002a0:    b570        p.      PUSH     {r4-r6,lr}
        0x080002a2:    4605        .F      MOV      r5,r0
        0x080002a4:    460c        .F      MOV      r4,r1
        0x080002a6:    4616        .F      MOV      r6,r2
        0x080002a8:    e002        ..      B        0x80002b0 ; __aeabi_memcpy4 + 16
        0x080002aa:    cc0f        ..      LDM      r4!,{r0-r3}
        0x080002ac:    c50f        ..      STM      r5!,{r0-r3}
        0x080002ae:    3e10        .>      SUBS     r6,r6,#0x10
        0x080002b0:    2e10        ..      CMP      r6,#0x10
        0x080002b2:    d2fa        ..      BCS      0x80002aa ; __aeabi_memcpy4 + 10
        0x080002b4:    2e08        ..      CMP      r6,#8
        0x080002b6:    d302        ..      BCC      0x80002be ; __aeabi_memcpy4 + 30
        0x080002b8:    cc03        ..      LDM      r4!,{r0,r1}
        0x080002ba:    c503        ..      STM      r5!,{r0,r1}
        0x080002bc:    3e08        .>      SUBS     r6,r6,#8
        0x080002be:    2e04        ..      CMP      r6,#4
        0x080002c0:    d307        ..      BCC      0x80002d2 ; __aeabi_memcpy4 + 50
        0x080002c2:    cc01        ..      LDM      r4!,{r0}
        0x080002c4:    c501        ..      STM      r5!,{r0}
        0x080002c6:    1f36        6.      SUBS     r6,r6,#4
        0x080002c8:    e003        ..      B        0x80002d2 ; __aeabi_memcpy4 + 50
        0x080002ca:    7821        !x      LDRB     r1,[r4,#0]
        0x080002cc:    7029        )p      STRB     r1,[r5,#0]
        0x080002ce:    1c64        d.      ADDS     r4,r4,#1
        0x080002d0:    1c6d        m.      ADDS     r5,r5,#1
        0x080002d2:    1e76        v.      SUBS     r6,r6,#1
        0x080002d4:    d2f9        ..      BCS      0x80002ca ; __aeabi_memcpy4 + 42
        0x080002d6:    bd70        p.      POP      {r4-r6,pc}
    .text
    Reset_Handler
        0x080002d8:    b672        r.      CPSID    i
        0x080002da:    4808        .H      LDR      r0,[pc,#32] ; [0x80002fc] = 0x80007e9
        0x080002dc:    4780        .G      BLX      r0
        0x080002de:    4808        .H      LDR      r0,[pc,#32] ; [0x8000300] = 0x80001c1
        0x080002e0:    4700        .G      BX       r0
        0x080002e2:    e7fe        ..      B        0x80002e2 ; Reset_Handler + 10
    HardFault_Handler
        0x080002e4:    e7fe        ..      B        HardFault_Handler ; 0x80002e4
        0x080002e6:    e7fe        ..      B        0x80002e6 ; HardFault_Handler + 2
        0x080002e8:    e7fe        ..      B        0x80002e8 ; HardFault_Handler + 4
        0x080002ea:    e7fe        ..      B        0x80002ea ; HardFault_Handler + 6
    AFC_PLL_Handler
    BOR_Handler
    CACHE_Handler
    EFUSE_Handler
    LIGHT_Handler
    PLL_Handler
    RC_CAL_Handler
        0x080002ec:    e7fe        ..      B        AFC_PLL_Handler ; 0x80002ec
    $d
        0x080002ee:    0000        ..      DCW    0
    $t
    __user_initial_stackheap
        0x080002f0:    4804        .H      LDR      r0,[pc,#16] ; [0x8000304] = 0x20001ac0
        0x080002f2:    4905        .I      LDR      r1,[pc,#20] ; [0x8000308] = 0x20001ac0
        0x080002f4:    4a03        .J      LDR      r2,[pc,#12] ; [0x8000304] = 0x20001ac0
        0x080002f6:    4b04        .K      LDR      r3,[pc,#16] ; [0x8000308] = 0x20001ac0
        0x080002f8:    4770        pG      BX       lr
    $d
        0x080002fa:    0000        ..      DCW    0
        0x080002fc:    080007e9    ....    DCD    134219753
        0x08000300:    080001c1    ....    DCD    134218177
        0x08000304:    20001ac0    ...     DCD    536877760
        0x08000308:    20001ac0    ...     DCD    536877760
    $t
    .text
    __use_no_semihosting
        0x0800030c:    4770        pG      BX       lr
    .text
    __aeabi_lmul
    _ll_mul
        0x0800030e:    4343        CC      MULS     r3,r0,r3
        0x08000310:    4351        QC      MULS     r1,r2,r1
        0x08000312:    b530        0.      PUSH     {r4,r5,lr}
        0x08000314:    185c        \.      ADDS     r4,r3,r1
        0x08000316:    0c01        ..      LSRS     r1,r0,#16
        0x08000318:    0c13        ..      LSRS     r3,r2,#16
        0x0800031a:    460d        .F      MOV      r5,r1
        0x0800031c:    b292        ..      UXTH     r2,r2
        0x0800031e:    435d        ]C      MULS     r5,r3,r5
        0x08000320:    b280        ..      UXTH     r0,r0
        0x08000322:    4351        QC      MULS     r1,r2,r1
        0x08000324:    192c        ,.      ADDS     r4,r5,r4
        0x08000326:    4605        .F      MOV      r5,r0
        0x08000328:    4355        UC      MULS     r5,r2,r5
        0x0800032a:    0c0a        ..      LSRS     r2,r1,#16
        0x0800032c:    0409        ..      LSLS     r1,r1,#16
        0x0800032e:    194d        M.      ADDS     r5,r1,r5
        0x08000330:    4162        bA      ADCS     r2,r2,r4
        0x08000332:    4358        XC      MULS     r0,r3,r0
        0x08000334:    0c01        ..      LSRS     r1,r0,#16
        0x08000336:    0400        ..      LSLS     r0,r0,#16
        0x08000338:    1940        @.      ADDS     r0,r0,r5
        0x0800033a:    4151        QA      ADCS     r1,r1,r2
        0x0800033c:    bd30        0.      POP      {r4,r5,pc}
        0x0800033e:    0000        ..      MOVS     r0,r0
    .text
    __2printf
        0x08000340:    b40f        ..      PUSH     {r0-r3}
        0x08000342:    4905        .I      LDR      r1,[pc,#20] ; [0x8000358] = 0x2000180c
        0x08000344:    b510        ..      PUSH     {r4,lr}
        0x08000346:    aa03        ..      ADD      r2,sp,#0xc
        0x08000348:    9802        ..      LDR      r0,[sp,#8]
        0x0800034a:    f000f9a5    ....    BL       _printf_char_file ; 0x8000698
        0x0800034e:    bc10        ..      POP      {r4}
        0x08000350:    bc08        ..      POP      {r3}
        0x08000352:    b004        ..      ADD      sp,sp,#0x10
        0x08000354:    4718        .G      BX       r3
    $d
        0x08000356:    0000        ..      DCW    0
        0x08000358:    2000180c    ...     DCD    536877068
    $t
    .text
    __printf
        0x0800035c:    b5f8        ..      PUSH     {r3-r7,lr}
        0x0800035e:    460e        .F      MOV      r6,r1
        0x08000360:    4604        .F      MOV      r4,r0
        0x08000362:    2000        .       MOVS     r0,#0
        0x08000364:    6220         b      STR      r0,[r4,#0x20]
        0x08000366:    4620         F      MOV      r0,r4
        0x08000368:    68e1        .h      LDR      r1,[r4,#0xc]
        0x0800036a:    4788        .G      BLX      r1
        0x0800036c:    2800        .(      CMP      r0,#0
        0x0800036e:    d029        ).      BEQ      0x80003c4 ; __printf + 104
        0x08000370:    2825        %(      CMP      r0,#0x25
        0x08000372:    d002        ..      BEQ      0x800037a ; __printf + 30
        0x08000374:    6862        bh      LDR      r2,[r4,#4]
        0x08000376:    68a1        .h      LDR      r1,[r4,#8]
        0x08000378:    e020         .      B        0x80003bc ; __printf + 96
        0x0800037a:    68e1        .h      LDR      r1,[r4,#0xc]
        0x0800037c:    4620         F      MOV      r0,r4
        0x0800037e:    2700        .'      MOVS     r7,#0
        0x08000380:    4788        .G      BLX      r1
        0x08000382:    0005        ..      MOVS     r5,r0
        0x08000384:    d01e        ..      BEQ      0x80003c4 ; __printf + 104
        0x08000386:    4628        (F      MOV      r0,r5
        0x08000388:    3841        A8      SUBS     r0,r0,#0x41
        0x0800038a:    2819        .(      CMP      r0,#0x19
        0x0800038c:    d802        ..      BHI      0x8000394 ; __printf + 56
        0x0800038e:    2701        .'      MOVS     r7,#1
        0x08000390:    02ff        ..      LSLS     r7,r7,#11
        0x08000392:    3520         5      ADDS     r5,r5,#0x20
        0x08000394:    4632        2F      MOV      r2,r6
        0x08000396:    4620         F      MOV      r0,r4
        0x08000398:    6027        '`      STR      r7,[r4,#0]
        0x0800039a:    4629        )F      MOV      r1,r5
        0x0800039c:    f7ffff5c    ..\.    BL       _printf_percent ; 0x8000258
        0x080003a0:    2800        .(      CMP      r0,#0
        0x080003a2:    d008        ..      BEQ      0x80003b6 ; __printf + 90
        0x080003a4:    2801        .(      CMP      r0,#1
        0x080003a6:    d004        ..      BEQ      0x80003b2 ; __printf + 86
        0x080003a8:    1df6        ..      ADDS     r6,r6,#7
        0x080003aa:    08f6        ..      LSRS     r6,r6,#3
        0x080003ac:    00f6        ..      LSLS     r6,r6,#3
        0x080003ae:    3608        .6      ADDS     r6,r6,#8
        0x080003b0:    e7d9        ..      B        0x8000366 ; __printf + 10
        0x080003b2:    1d36        6.      ADDS     r6,r6,#4
        0x080003b4:    e7d7        ..      B        0x8000366 ; __printf + 10
        0x080003b6:    6862        bh      LDR      r2,[r4,#4]
        0x080003b8:    4628        (F      MOV      r0,r5
        0x080003ba:    68a1        .h      LDR      r1,[r4,#8]
        0x080003bc:    4790        .G      BLX      r2
        0x080003be:    6a20         j      LDR      r0,[r4,#0x20]
        0x080003c0:    1c40        @.      ADDS     r0,r0,#1
        0x080003c2:    e7cf        ..      B        0x8000364 ; __printf + 8
        0x080003c4:    6a20         j      LDR      r0,[r4,#0x20]
        0x080003c6:    bdf8        ..      POP      {r3-r7,pc}
    .text
    _printf_str
        0x080003c8:    b570        p.      PUSH     {r4-r6,lr}
        0x080003ca:    460c        .F      MOV      r4,r1
        0x080003cc:    4605        .F      MOV      r5,r0
        0x080003ce:    2a01        .*      CMP      r2,#1
        0x080003d0:    d005        ..      BEQ      0x80003de ; _printf_str + 22
        0x080003d2:    7828        (x      LDRB     r0,[r5,#0]
        0x080003d4:    0680        ..      LSLS     r0,r0,#26
        0x080003d6:    d500        ..      BPL      0x80003da ; _printf_str + 18
        0x080003d8:    69ea        .i      LDR      r2,[r5,#0x1c]
        0x080003da:    2300        .#      MOVS     r3,#0
        0x080003dc:    e002        ..      B        0x80003e4 ; _printf_str + 28
        0x080003de:    2301        .#      MOVS     r3,#1
        0x080003e0:    e005        ..      B        0x80003ee ; _printf_str + 38
        0x080003e2:    1c5b        [.      ADDS     r3,r3,#1
        0x080003e4:    4293        .B      CMP      r3,r2
        0x080003e6:    d202        ..      BCS      0x80003ee ; _printf_str + 38
        0x080003e8:    5ce0        .\      LDRB     r0,[r4,r3]
        0x080003ea:    2800        .(      CMP      r0,#0
        0x080003ec:    d1f9        ..      BNE      0x80003e2 ; _printf_str + 26
        0x080003ee:    69a8        .i      LDR      r0,[r5,#0x18]
        0x080003f0:    18e6        ..      ADDS     r6,r4,r3
        0x080003f2:    1ac0        ..      SUBS     r0,r0,r3
        0x080003f4:    61a8        .a      STR      r0,[r5,#0x18]
        0x080003f6:    6a28        (j      LDR      r0,[r5,#0x20]
        0x080003f8:    18c0        ..      ADDS     r0,r0,r3
        0x080003fa:    6228        (b      STR      r0,[r5,#0x20]
        0x080003fc:    4628        (F      MOV      r0,r5
        0x080003fe:    46c0        .F      MOV      r8,r8
        0x08000400:    46c0        .F      MOV      r8,r8
        0x08000402:    e004        ..      B        0x800040e ; _printf_str + 70
        0x08000404:    686a        jh      LDR      r2,[r5,#4]
        0x08000406:    7820         x      LDRB     r0,[r4,#0]
        0x08000408:    68a9        .h      LDR      r1,[r5,#8]
        0x0800040a:    1c64        d.      ADDS     r4,r4,#1
        0x0800040c:    4790        .G      BLX      r2
        0x0800040e:    42b4        .B      CMP      r4,r6
        0x08000410:    d3f8        ..      BCC      0x8000404 ; _printf_str + 60
        0x08000412:    4628        (F      MOV      r0,r5
        0x08000414:    46c0        .F      MOV      r8,r8
        0x08000416:    46c0        .F      MOV      r8,r8
        0x08000418:    bd70        p.      POP      {r4-r6,pc}
        0x0800041a:    0000        ..      MOVS     r0,r0
    .text
    _printf_int_dec
        0x0800041c:    b5f7        ..      PUSH     {r0-r2,r4-r7,lr}
        0x0800041e:    2500        .%      MOVS     r5,#0
        0x08000420:    2975        u)      CMP      r1,#0x75
        0x08000422:    6810        .h      LDR      r0,[r2,#0]
        0x08000424:    9900        ..      LDR      r1,[sp,#0]
        0x08000426:    a614        ..      ADR      r6,{pc}+0x52 ; 0x8000478
        0x08000428:    d011        ..      BEQ      0x800044e ; _printf_int_dec + 50
        0x0800042a:    46c0        .F      MOV      r8,r8
        0x0800042c:    46c0        .F      MOV      r8,r8
        0x0800042e:    2800        .(      CMP      r0,#0
        0x08000430:    da02        ..      BGE      0x8000438 ; _printf_int_dec + 28
        0x08000432:    4240        @B      RSBS     r0,r0,#0
        0x08000434:    a611        ..      ADR      r6,{pc}+0x48 ; 0x800047c
        0x08000436:    e008        ..      B        0x800044a ; _printf_int_dec + 46
        0x08000438:    9900        ..      LDR      r1,[sp,#0]
        0x0800043a:    6809        .h      LDR      r1,[r1,#0]
        0x0800043c:    078a        ..      LSLS     r2,r1,#30
        0x0800043e:    d501        ..      BPL      0x8000444 ; _printf_int_dec + 40
        0x08000440:    a60f        ..      ADR      r6,{pc}+0x40 ; 0x8000480
        0x08000442:    e002        ..      B        0x800044a ; _printf_int_dec + 46
        0x08000444:    0749        I.      LSLS     r1,r1,#29
        0x08000446:    d504        ..      BPL      0x8000452 ; _printf_int_dec + 54
        0x08000448:    a60e        ..      ADR      r6,{pc}+0x3c ; 0x8000484
        0x0800044a:    2501        .%      MOVS     r5,#1
        0x0800044c:    e001        ..      B        0x8000452 ; _printf_int_dec + 54
        0x0800044e:    46c0        .F      MOV      r8,r8
        0x08000450:    46c0        .F      MOV      r8,r8
        0x08000452:    9f00        ..      LDR      r7,[sp,#0]
        0x08000454:    2400        .$      MOVS     r4,#0
        0x08000456:    3724        $7      ADDS     r7,r7,#0x24
        0x08000458:    e004        ..      B        0x8000464 ; _printf_int_dec + 72
        0x0800045a:    f000f931    ..1.    BL       __rt_udiv10 ; 0x80006c0
        0x0800045e:    3130        01      ADDS     r1,r1,#0x30
        0x08000460:    5539        9U      STRB     r1,[r7,r4]
        0x08000462:    1c64        d.      ADDS     r4,r4,#1
        0x08000464:    2800        .(      CMP      r0,#0
        0x08000466:    d1f8        ..      BNE      0x800045a ; _printf_int_dec + 62
        0x08000468:    462b        +F      MOV      r3,r5
        0x0800046a:    4632        2F      MOV      r2,r6
        0x0800046c:    4621        !F      MOV      r1,r4
        0x0800046e:    9800        ..      LDR      r0,[sp,#0]
        0x08000470:    f000f8a3    ....    BL       _printf_int_common ; 0x80005ba
        0x08000474:    bdfe        ..      POP      {r1-r7,pc}
    $d
        0x08000476:    0000        ..      DCW    0
        0x08000478:    00000000    ....    DCD    0
        0x0800047c:    0000002d    -...    DCD    45
        0x08000480:    0000002b    +...    DCD    43
        0x08000484:    00000020     ...    DCD    32
    $t
    .text
    puts
        0x08000488:    b510        ..      PUSH     {r4,lr}
        0x0800048a:    4604        .F      MOV      r4,r0
        0x0800048c:    e003        ..      B        0x8000496 ; puts + 14
        0x0800048e:    f001fb0b    ....    BL       fputc ; 0x8001aa8
        0x08000492:    1c40        @.      ADDS     r0,r0,#1
        0x08000494:    d008        ..      BEQ      0x80004a8 ; puts + 32
        0x08000496:    7820         x      LDRB     r0,[r4,#0]
        0x08000498:    4905        .I      LDR      r1,[pc,#20] ; [0x80004b0] = 0x2000180c
        0x0800049a:    1c64        d.      ADDS     r4,r4,#1
        0x0800049c:    2800        .(      CMP      r0,#0
        0x0800049e:    d1f6        ..      BNE      0x800048e ; puts + 6
        0x080004a0:    200a        .       MOVS     r0,#0xa
        0x080004a2:    f001fb01    ....    BL       fputc ; 0x8001aa8
        0x080004a6:    bd10        ..      POP      {r4,pc}
        0x080004a8:    2000        .       MOVS     r0,#0
        0x080004aa:    43c0        .C      MVNS     r0,r0
        0x080004ac:    bd10        ..      POP      {r4,pc}
    $d
        0x080004ae:    0000        ..      DCW    0
        0x080004b0:    2000180c    ...     DCD    536877068
    $t
    .text
    srand
        0x080004b4:    4a0b        .J      LDR      r2,[pc,#44] ; [0x80004e4] = 0x2000168c
        0x080004b6:    b530        0.      PUSH     {r4,r5,lr}
        0x080004b8:    4611        .F      MOV      r1,r2
        0x080004ba:    4c0b        .L      LDR      r4,[pc,#44] ; [0x80004e8] = 0x66d619e1
        0x080004bc:    3160        `1      ADDS     r1,r1,#0x60
        0x080004be:    460b        .F      MOV      r3,r1
        0x080004c0:    3bdc        .;      SUBS     r3,r3,#0xdc
        0x080004c2:    c10c        ..      STM      r1!,{r2,r3}
        0x080004c4:    2137        7!      MOVS     r1,#0x37
        0x080004c6:    e006        ..      B        0x80004d6 ; srand + 34
        0x080004c8:    0c02        ..      LSRS     r2,r0,#16
        0x080004ca:    008d        ..      LSLS     r5,r1,#2
        0x080004cc:    1812        ..      ADDS     r2,r2,r0
        0x080004ce:    515a        ZQ      STR      r2,[r3,r5]
        0x080004d0:    4a06        .J      LDR      r2,[pc,#24] ; [0x80004ec] = 0x10dcd
        0x080004d2:    4350        PC      MULS     r0,r2,r0
        0x080004d4:    1900        ..      ADDS     r0,r0,r4
        0x080004d6:    460a        .F      MOV      r2,r1
        0x080004d8:    1e49        I.      SUBS     r1,r1,#1
        0x080004da:    2a00        .*      CMP      r2,#0
        0x080004dc:    dcf4        ..      BGT      0x80004c8 ; srand + 20
        0x080004de:    bd30        0.      POP      {r4,r5,pc}
    _rand_init
        0x080004e0:    2001        .       MOVS     r0,#1
        0x080004e2:    e7e7        ..      B        srand ; 0x80004b4
    $d
        0x080004e4:    2000168c    ...     DCD    536876684
        0x080004e8:    66d619e1    ...f    DCD    1725307361
        0x080004ec:    00010dcd    ....    DCD    69069
    $t
    .text
    __aeabi_memcpy
    __rt_memcpy
        0x080004f0:    b5f8        ..      PUSH     {r3-r7,lr}
        0x080004f2:    2a04        .*      CMP      r2,#4
        0x080004f4:    d32c        ,.      BCC      0x8000550 ; __aeabi_memcpy + 96
        0x080004f6:    0783        ..      LSLS     r3,r0,#30
        0x080004f8:    d012        ..      BEQ      0x8000520 ; __aeabi_memcpy + 48
        0x080004fa:    780b        .x      LDRB     r3,[r1,#0]
        0x080004fc:    1c49        I.      ADDS     r1,r1,#1
        0x080004fe:    7003        .p      STRB     r3,[r0,#0]
        0x08000500:    1c40        @.      ADDS     r0,r0,#1
        0x08000502:    1e52        R.      SUBS     r2,r2,#1
        0x08000504:    0783        ..      LSLS     r3,r0,#30
        0x08000506:    d00b        ..      BEQ      0x8000520 ; __aeabi_memcpy + 48
        0x08000508:    780b        .x      LDRB     r3,[r1,#0]
        0x0800050a:    1c49        I.      ADDS     r1,r1,#1
        0x0800050c:    7003        .p      STRB     r3,[r0,#0]
        0x0800050e:    1c40        @.      ADDS     r0,r0,#1
        0x08000510:    1e52        R.      SUBS     r2,r2,#1
        0x08000512:    0783        ..      LSLS     r3,r0,#30
        0x08000514:    d004        ..      BEQ      0x8000520 ; __aeabi_memcpy + 48
        0x08000516:    780b        .x      LDRB     r3,[r1,#0]
        0x08000518:    1c49        I.      ADDS     r1,r1,#1
        0x0800051a:    7003        .p      STRB     r3,[r0,#0]
        0x0800051c:    1c40        @.      ADDS     r0,r0,#1
        0x0800051e:    1e52        R.      SUBS     r2,r2,#1
        0x08000520:    078b        ..      LSLS     r3,r1,#30
        0x08000522:    0f9b        ..      LSRS     r3,r3,#30
        0x08000524:    d005        ..      BEQ      0x8000532 ; __aeabi_memcpy + 66
        0x08000526:    1ac9        ..      SUBS     r1,r1,r3
        0x08000528:    00df        ..      LSLS     r7,r3,#3
        0x0800052a:    2320         #      MOVS     r3,#0x20
        0x0800052c:    1bde        ..      SUBS     r6,r3,r7
        0x0800052e:    c908        ..      LDM      r1!,{r3}
        0x08000530:    e00a        ..      B        0x8000548 ; __aeabi_memcpy + 88
        0x08000532:    f7fffeb5    ....    BL       __aeabi_memcpy4 ; 0x80002a0
        0x08000536:    bdf8        ..      POP      {r3-r7,pc}
        0x08000538:    461d        .F      MOV      r5,r3
        0x0800053a:    c908        ..      LDM      r1!,{r3}
        0x0800053c:    40fd        .@      LSRS     r5,r5,r7
        0x0800053e:    461c        .F      MOV      r4,r3
        0x08000540:    40b4        .@      LSLS     r4,r4,r6
        0x08000542:    432c        ,C      ORRS     r4,r4,r5
        0x08000544:    c010        ..      STM      r0!,{r4}
        0x08000546:    1f12        ..      SUBS     r2,r2,#4
        0x08000548:    2a04        .*      CMP      r2,#4
        0x0800054a:    d2f5        ..      BCS      0x8000538 ; __aeabi_memcpy + 72
        0x0800054c:    08f3        ..      LSRS     r3,r6,#3
        0x0800054e:    1ac9        ..      SUBS     r1,r1,r3
        0x08000550:    1e52        R.      SUBS     r2,r2,#1
        0x08000552:    d4f0        ..      BMI      0x8000536 ; __aeabi_memcpy + 70
        0x08000554:    780b        .x      LDRB     r3,[r1,#0]
        0x08000556:    1c49        I.      ADDS     r1,r1,#1
        0x08000558:    7003        .p      STRB     r3,[r0,#0]
        0x0800055a:    1c40        @.      ADDS     r0,r0,#1
        0x0800055c:    1e52        R.      SUBS     r2,r2,#1
        0x0800055e:    d4ea        ..      BMI      0x8000536 ; __aeabi_memcpy + 70
        0x08000560:    780b        .x      LDRB     r3,[r1,#0]
        0x08000562:    1c49        I.      ADDS     r1,r1,#1
        0x08000564:    7003        .p      STRB     r3,[r0,#0]
        0x08000566:    1c40        @.      ADDS     r0,r0,#1
        0x08000568:    2a01        .*      CMP      r2,#1
        0x0800056a:    d4e4        ..      BMI      0x8000536 ; __aeabi_memcpy + 70
        0x0800056c:    7809        .x      LDRB     r1,[r1,#0]
        0x0800056e:    7001        .p      STRB     r1,[r0,#0]
        0x08000570:    bdf8        ..      POP      {r3-r7,pc}
    .text
    _memset_w
        0x08000572:    e001        ..      B        0x8000578 ; _memset_w + 6
        0x08000574:    c004        ..      STM      r0!,{r2}
        0x08000576:    1f09        ..      SUBS     r1,r1,#4
        0x08000578:    2904        .)      CMP      r1,#4
        0x0800057a:    d2fb        ..      BCS      0x8000574 ; _memset_w + 2
        0x0800057c:    078b        ..      LSLS     r3,r1,#30
        0x0800057e:    d501        ..      BPL      0x8000584 ; _memset_w + 18
        0x08000580:    8002        ..      STRH     r2,[r0,#0]
        0x08000582:    1c80        ..      ADDS     r0,r0,#2
        0x08000584:    07c9        ..      LSLS     r1,r1,#31
        0x08000586:    d000        ..      BEQ      0x800058a ; _memset_w + 24
        0x08000588:    7002        .p      STRB     r2,[r0,#0]
        0x0800058a:    4770        pG      BX       lr
    _memset
        0x0800058c:    2900        .)      CMP      r1,#0
        0x0800058e:    d00b        ..      BEQ      0x80005a8 ; _memset + 28
        0x08000590:    07c3        ..      LSLS     r3,r0,#31
        0x08000592:    d002        ..      BEQ      0x800059a ; _memset + 14
        0x08000594:    7002        .p      STRB     r2,[r0,#0]
        0x08000596:    1c40        @.      ADDS     r0,r0,#1
        0x08000598:    1e49        I.      SUBS     r1,r1,#1
        0x0800059a:    2902        .)      CMP      r1,#2
        0x0800059c:    d304        ..      BCC      0x80005a8 ; _memset + 28
        0x0800059e:    0783        ..      LSLS     r3,r0,#30
        0x080005a0:    d502        ..      BPL      0x80005a8 ; _memset + 28
        0x080005a2:    8002        ..      STRH     r2,[r0,#0]
        0x080005a4:    1c80        ..      ADDS     r0,r0,#2
        0x080005a6:    1e89        ..      SUBS     r1,r1,#2
        0x080005a8:    e7e3        ..      B        _memset_w ; 0x8000572
    __aeabi_memclr
    __rt_memclr
        0x080005aa:    2200        ."      MOVS     r2,#0
        0x080005ac:    e7ee        ..      B        _memset ; 0x800058c
    __aeabi_memclr4
    __aeabi_memclr8
    __rt_memclr_w
        0x080005ae:    2200        ."      MOVS     r2,#0
        0x080005b0:    e7df        ..      B        _memset_w ; 0x8000572
    .text
    __use_two_region_memory
        0x080005b2:    4770        pG      BX       lr
    __rt_heap_escrow$2region
        0x080005b4:    4770        pG      BX       lr
    __rt_heap_expand$2region
        0x080005b6:    4770        pG      BX       lr
    .text
    __I$use$semihosting
    __use_no_semihosting_swi
        0x080005b8:    4770        pG      BX       lr
    .text
    _printf_int_common
        0x080005ba:    b5ff        ..      PUSH     {r0-r7,lr}
        0x080005bc:    4604        .F      MOV      r4,r0
        0x080005be:    460d        .F      MOV      r5,r1
        0x080005c0:    b081        ..      SUB      sp,sp,#4
        0x080005c2:    3024        $0      ADDS     r0,r0,#0x24
        0x080005c4:    9000        ..      STR      r0,[sp,#0]
        0x080005c6:    6821        !h      LDR      r1,[r4,#0]
        0x080005c8:    0688        ..      LSLS     r0,r1,#26
        0x080005ca:    d504        ..      BPL      0x80005d6 ; _printf_int_common + 28
        0x080005cc:    2210        ."      MOVS     r2,#0x10
        0x080005ce:    69e0        .i      LDR      r0,[r4,#0x1c]
        0x080005d0:    4391        .C      BICS     r1,r1,r2
        0x080005d2:    6021        !`      STR      r1,[r4,#0]
        0x080005d4:    e000        ..      B        0x80005d8 ; _printf_int_common + 30
        0x080005d6:    2001        .       MOVS     r0,#1
        0x080005d8:    42a8        .B      CMP      r0,r5
        0x080005da:    dd01        ..      BLE      0x80005e0 ; _printf_int_common + 38
        0x080005dc:    1b47        G.      SUBS     r7,r0,r5
        0x080005de:    e000        ..      B        0x80005e2 ; _printf_int_common + 40
        0x080005e0:    2700        .'      MOVS     r7,#0
        0x080005e2:    9804        ..      LDR      r0,[sp,#0x10]
        0x080005e4:    69a1        .i      LDR      r1,[r4,#0x18]
        0x080005e6:    197a        z.      ADDS     r2,r7,r5
        0x080005e8:    1810        ..      ADDS     r0,r2,r0
        0x080005ea:    1a08        ..      SUBS     r0,r1,r0
        0x080005ec:    61a0        .a      STR      r0,[r4,#0x18]
        0x080005ee:    7820         x      LDRB     r0,[r4,#0]
        0x080005f0:    06c0        ..      LSLS     r0,r0,#27
        0x080005f2:    d402        ..      BMI      0x80005fa ; _printf_int_common + 64
        0x080005f4:    4620         F      MOV      r0,r4
        0x080005f6:    46c0        .F      MOV      r8,r8
        0x080005f8:    46c0        .F      MOV      r8,r8
        0x080005fa:    2600        .&      MOVS     r6,#0
        0x080005fc:    e008        ..      B        0x8000610 ; _printf_int_common + 86
        0x080005fe:    9803        ..      LDR      r0,[sp,#0xc]
        0x08000600:    6862        bh      LDR      r2,[r4,#4]
        0x08000602:    68a1        .h      LDR      r1,[r4,#8]
        0x08000604:    5d80        .]      LDRB     r0,[r0,r6]
        0x08000606:    4790        .G      BLX      r2
        0x08000608:    6a20         j      LDR      r0,[r4,#0x20]
        0x0800060a:    1c40        @.      ADDS     r0,r0,#1
        0x0800060c:    1c76        v.      ADDS     r6,r6,#1
        0x0800060e:    6220         b      STR      r0,[r4,#0x20]
        0x08000610:    9804        ..      LDR      r0,[sp,#0x10]
        0x08000612:    4286        .B      CMP      r6,r0
        0x08000614:    dbf3        ..      BLT      0x80005fe ; _printf_int_common + 68
        0x08000616:    7820         x      LDRB     r0,[r4,#0]
        0x08000618:    06c0        ..      LSLS     r0,r0,#27
        0x0800061a:    d50a        ..      BPL      0x8000632 ; _printf_int_common + 120
        0x0800061c:    4620         F      MOV      r0,r4
        0x0800061e:    46c0        .F      MOV      r8,r8
        0x08000620:    46c0        .F      MOV      r8,r8
        0x08000622:    e006        ..      B        0x8000632 ; _printf_int_common + 120
        0x08000624:    6862        bh      LDR      r2,[r4,#4]
        0x08000626:    68a1        .h      LDR      r1,[r4,#8]
        0x08000628:    2030        0       MOVS     r0,#0x30
        0x0800062a:    4790        .G      BLX      r2
        0x0800062c:    6a20         j      LDR      r0,[r4,#0x20]
        0x0800062e:    1c40        @.      ADDS     r0,r0,#1
        0x08000630:    6220         b      STR      r0,[r4,#0x20]
        0x08000632:    4638        8F      MOV      r0,r7
        0x08000634:    1e7f        ..      SUBS     r7,r7,#1
        0x08000636:    2800        .(      CMP      r0,#0
        0x08000638:    dcf4        ..      BGT      0x8000624 ; _printf_int_common + 106
        0x0800063a:    e007        ..      B        0x800064c ; _printf_int_common + 146
        0x0800063c:    9800        ..      LDR      r0,[sp,#0]
        0x0800063e:    6862        bh      LDR      r2,[r4,#4]
        0x08000640:    68a1        .h      LDR      r1,[r4,#8]
        0x08000642:    5d40        @]      LDRB     r0,[r0,r5]
        0x08000644:    4790        .G      BLX      r2
        0x08000646:    6a20         j      LDR      r0,[r4,#0x20]
        0x08000648:    1c40        @.      ADDS     r0,r0,#1
        0x0800064a:    6220         b      STR      r0,[r4,#0x20]
        0x0800064c:    4628        (F      MOV      r0,r5
        0x0800064e:    1e6d        m.      SUBS     r5,r5,#1
        0x08000650:    2800        .(      CMP      r0,#0
        0x08000652:    dcf3        ..      BGT      0x800063c ; _printf_int_common + 130
        0x08000654:    4620         F      MOV      r0,r4
        0x08000656:    46c0        .F      MOV      r8,r8
        0x08000658:    46c0        .F      MOV      r8,r8
        0x0800065a:    7820         x      LDRB     r0,[r4,#0]
        0x0800065c:    0600        ..      LSLS     r0,r0,#24
        0x0800065e:    d502        ..      BPL      0x8000666 ; _printf_int_common + 172
        0x08000660:    2002        .       MOVS     r0,#2
        0x08000662:    b005        ..      ADD      sp,sp,#0x14
        0x08000664:    bdf0        ..      POP      {r4-r7,pc}
        0x08000666:    2001        .       MOVS     r0,#1
        0x08000668:    e7fb        ..      B        0x8000662 ; _printf_int_common + 168
    .text
    _printf_cs_common
        0x0800066a:    b510        ..      PUSH     {r4,lr}
        0x0800066c:    6943        Ci      LDR      r3,[r0,#0x14]
        0x0800066e:    2b00        .+      CMP      r3,#0
        0x08000670:    d002        ..      BEQ      0x8000678 ; _printf_cs_common + 14
        0x08000672:    46c0        .F      MOV      r8,r8
        0x08000674:    46c0        .F      MOV      r8,r8
        0x08000676:    e001        ..      B        0x800067c ; _printf_cs_common + 18
        0x08000678:    f7fffea6    ....    BL       _printf_str ; 0x80003c8
        0x0800067c:    2001        .       MOVS     r0,#1
        0x0800067e:    bd10        ..      POP      {r4,pc}
    _printf_char
        0x08000680:    7812        .x      LDRB     r2,[r2,#0]
        0x08000682:    4601        .F      MOV      r1,r0
        0x08000684:    3124        $1      ADDS     r1,r1,#0x24
        0x08000686:    700a        .p      STRB     r2,[r1,#0]
        0x08000688:    2200        ."      MOVS     r2,#0
        0x0800068a:    704a        Jp      STRB     r2,[r1,#1]
        0x0800068c:    2201        ."      MOVS     r2,#1
        0x0800068e:    e7ec        ..      B        _printf_cs_common ; 0x800066a
    _printf_string
        0x08000690:    6811        .h      LDR      r1,[r2,#0]
        0x08000692:    2200        ."      MOVS     r2,#0
        0x08000694:    43d2        .C      MVNS     r2,r2
        0x08000696:    e7e8        ..      B        _printf_cs_common ; 0x800066a
    .text
    _printf_char_file
        0x08000698:    4b08        .K      LDR      r3,[pc,#32] ; [0x80006bc] = 0x1407
        0x0800069a:    b570        p.      PUSH     {r4-r6,lr}
        0x0800069c:    460d        .F      MOV      r5,r1
        0x0800069e:    447b        {D      ADD      r3,r3,pc
        0x080006a0:    f000f827    ..'.    BL       _printf_char_common ; 0x80006f2
        0x080006a4:    4604        .F      MOV      r4,r0
        0x080006a6:    4628        (F      MOV      r0,r5
        0x080006a8:    f000ffce    ....    BL       ferror ; 0x8001648
        0x080006ac:    2800        .(      CMP      r0,#0
        0x080006ae:    d002        ..      BEQ      0x80006b6 ; _printf_char_file + 30
        0x080006b0:    2000        .       MOVS     r0,#0
        0x080006b2:    43c0        .C      MVNS     r0,r0
        0x080006b4:    bd70        p.      POP      {r4-r6,pc}
        0x080006b6:    4620         F      MOV      r0,r4
        0x080006b8:    bd70        p.      POP      {r4-r6,pc}
    $d
        0x080006ba:    0000        ..      DCW    0
        0x080006bc:    00001407    ....    DCD    5127
    $t
    .text
    __rt_udiv10
        0x080006c0:    4601        .F      MOV      r1,r0
        0x080006c2:    0880        ..      LSRS     r0,r0,#2
        0x080006c4:    1a08        ..      SUBS     r0,r1,r0
        0x080006c6:    0902        ..      LSRS     r2,r0,#4
        0x080006c8:    1810        ..      ADDS     r0,r2,r0
        0x080006ca:    0a02        ..      LSRS     r2,r0,#8
        0x080006cc:    1810        ..      ADDS     r0,r2,r0
        0x080006ce:    0c02        ..      LSRS     r2,r0,#16
        0x080006d0:    1810        ..      ADDS     r0,r2,r0
        0x080006d2:    08c0        ..      LSRS     r0,r0,#3
        0x080006d4:    0082        ..      LSLS     r2,r0,#2
        0x080006d6:    1812        ..      ADDS     r2,r2,r0
        0x080006d8:    0052        R.      LSLS     r2,r2,#1
        0x080006da:    1a89        ..      SUBS     r1,r1,r2
        0x080006dc:    e001        ..      B        0x80006e2 ; __rt_udiv10 + 34
        0x080006de:    1c40        @.      ADDS     r0,r0,#1
        0x080006e0:    390a        .9      SUBS     r1,r1,#0xa
        0x080006e2:    290a        .)      CMP      r1,#0xa
        0x080006e4:    d2fb        ..      BCS      0x80006de ; __rt_udiv10 + 30
        0x080006e6:    4770        pG      BX       lr
    .text
    _printf_input_char
        0x080006e8:    6901        .i      LDR      r1,[r0,#0x10]
        0x080006ea:    1c4a        J.      ADDS     r2,r1,#1
        0x080006ec:    6102        .a      STR      r2,[r0,#0x10]
        0x080006ee:    7808        .x      LDRB     r0,[r1,#0]
        0x080006f0:    4770        pG      BX       lr
    _printf_char_common
        0x080006f2:    b500        ..      PUSH     {lr}
        0x080006f4:    b08f        ..      SUB      sp,sp,#0x3c
        0x080006f6:    9102        ..      STR      r1,[sp,#8]
        0x080006f8:    2100        .!      MOVS     r1,#0
        0x080006fa:    9105        ..      STR      r1,[sp,#0x14]
        0x080006fc:    4905        .I      LDR      r1,[pc,#20] ; [0x8000714] = 0xffffffe5
        0x080006fe:    9301        ..      STR      r3,[sp,#4]
        0x08000700:    4479        yD      ADD      r1,r1,pc
        0x08000702:    9103        ..      STR      r1,[sp,#0xc]
        0x08000704:    4611        .F      MOV      r1,r2
        0x08000706:    9004        ..      STR      r0,[sp,#0x10]
        0x08000708:    4668        hF      MOV      r0,sp
        0x0800070a:    f7fffe27    ..'.    BL       __printf ; 0x800035c
        0x0800070e:    b00f        ..      ADD      sp,sp,#0x3c
        0x08000710:    bd00        ..      POP      {pc}
    $d
        0x08000712:    0000        ..      DCW    0
        0x08000714:    ffffffe5    ....    DCD    4294967269
    $t
    .text
    exit
        0x08000718:    b510        ..      PUSH     {r4,lr}
        0x0800071a:    4604        .F      MOV      r4,r0
        0x0800071c:    46c0        .F      MOV      r8,r8
        0x0800071e:    46c0        .F      MOV      r8,r8
        0x08000720:    4620         F      MOV      r0,r4
        0x08000722:    f7fffdb7    ....    BL       __rt_exit ; 0x8000294
        0x08000726:    bd10        ..      POP      {r4,pc}
    .text
    __decompress
    __decompress0
        0x08000728:    b530        0.      PUSH     {r4,r5,lr}
        0x0800072a:    188c        ..      ADDS     r4,r1,r2
        0x0800072c:    7802        .x      LDRB     r2,[r0,#0]
        0x0800072e:    1c40        @.      ADDS     r0,r0,#1
        0x08000730:    0713        ..      LSLS     r3,r2,#28
        0x08000732:    0f1b        ..      LSRS     r3,r3,#28
        0x08000734:    d101        ..      BNE      0x800073a ; __decompress + 18
        0x08000736:    7803        .x      LDRB     r3,[r0,#0]
        0x08000738:    1c40        @.      ADDS     r0,r0,#1
        0x0800073a:    0912        ..      LSRS     r2,r2,#4
        0x0800073c:    d106        ..      BNE      0x800074c ; __decompress + 36
        0x0800073e:    7802        .x      LDRB     r2,[r0,#0]
        0x08000740:    1c40        @.      ADDS     r0,r0,#1
        0x08000742:    e003        ..      B        0x800074c ; __decompress + 36
        0x08000744:    7805        .x      LDRB     r5,[r0,#0]
        0x08000746:    1c40        @.      ADDS     r0,r0,#1
        0x08000748:    700d        .p      STRB     r5,[r1,#0]
        0x0800074a:    1c49        I.      ADDS     r1,r1,#1
        0x0800074c:    1e5b        [.      SUBS     r3,r3,#1
        0x0800074e:    d1f9        ..      BNE      0x8000744 ; __decompress + 28
        0x08000750:    e001        ..      B        0x8000756 ; __decompress + 46
        0x08000752:    700b        .p      STRB     r3,[r1,#0]
        0x08000754:    1c49        I.      ADDS     r1,r1,#1
        0x08000756:    1e52        R.      SUBS     r2,r2,#1
        0x08000758:    d1fb        ..      BNE      0x8000752 ; __decompress + 42
        0x0800075a:    42a1        .B      CMP      r1,r4
        0x0800075c:    d3e6        ..      BCC      0x800072c ; __decompress + 4
        0x0800075e:    2000        .       MOVS     r0,#0
        0x08000760:    bd30        0.      POP      {r4,r5,pc}
    AON_WDT_Handler
        0x08000762:    4770        pG      BX       lr
    AUX_ADC_Handler
        0x08000764:    b580        ..      PUSH     {r7,lr}
        0x08000766:    f000f8b7    ....    BL       adc_aux_isr ; 0x80008d8
        0x0800076a:    bd80        ..      POP      {r7,pc}
    DMA_Handler
        0x0800076c:    4770        pG      BX       lr
    DUALTIMER_Handler
        0x0800076e:    b580        ..      PUSH     {r7,lr}
        0x08000770:    f000ff02    ....    BL       dualtimer_hdl_proc ; 0x8001578
        0x08000774:    bd80        ..      POP      {r7,pc}
    GPIO0_Handler
        0x08000776:    b580        ..      PUSH     {r7,lr}
        0x08000778:    2000        .       MOVS     r0,#0
        0x0800077a:    f001fa01    ....    BL       gpio_irq_hdl ; 0x8001b80
        0x0800077e:    bd80        ..      POP      {r7,pc}
    GPIO1_Handler
        0x08000780:    b580        ..      PUSH     {r7,lr}
        0x08000782:    2001        .       MOVS     r0,#1
        0x08000784:    f001f9fc    ....    BL       gpio_irq_hdl ; 0x8001b80
        0x08000788:    bd80        ..      POP      {r7,pc}
    GPIO2_Handler
        0x0800078a:    b580        ..      PUSH     {r7,lr}
        0x0800078c:    2002        .       MOVS     r0,#2
        0x0800078e:    f001f9f7    ....    BL       gpio_irq_hdl ; 0x8001b80
        0x08000792:    bd80        ..      POP      {r7,pc}
    GPIO3_Handler
        0x08000794:    b580        ..      PUSH     {r7,lr}
        0x08000796:    2003        .       MOVS     r0,#3
        0x08000798:    f001f9f2    ....    BL       gpio_irq_hdl ; 0x8001b80
        0x0800079c:    bd80        ..      POP      {r7,pc}
    GPIO4_Handler
        0x0800079e:    b580        ..      PUSH     {r7,lr}
        0x080007a0:    2004        .       MOVS     r0,#4
        0x080007a2:    f001f9ed    ....    BL       gpio_irq_hdl ; 0x8001b80
        0x080007a6:    bd80        ..      POP      {r7,pc}
    GPIO5_Handler
        0x080007a8:    b580        ..      PUSH     {r7,lr}
        0x080007aa:    2005        .       MOVS     r0,#5
        0x080007ac:    f001f9e8    ....    BL       gpio_irq_hdl ; 0x8001b80
        0x080007b0:    bd80        ..      POP      {r7,pc}
    GPIO6_Handler
        0x080007b2:    b580        ..      PUSH     {r7,lr}
        0x080007b4:    2006        .       MOVS     r0,#6
        0x080007b6:    f001f9e3    ....    BL       gpio_irq_hdl ; 0x8001b80
        0x080007ba:    bd80        ..      POP      {r7,pc}
    GPIO_Handler
        0x080007bc:    b580        ..      PUSH     {r7,lr}
        0x080007be:    f001f9e7    ....    BL       gpio_isr ; 0x8001b90
        0x080007c2:    bd80        ..      POP      {r7,pc}
    I2C_Handler
        0x080007c4:    4770        pG      BX       lr
    KEY_Handler
        0x080007c6:    b580        ..      PUSH     {r7,lr}
        0x080007c8:    f002fad2    ....    BL       key_isr ; 0x8002d70
        0x080007cc:    bd80        ..      POP      {r7,pc}
    LOW_BAT_Handler
        0x080007ce:    b580        ..      PUSH     {r7,lr}
        0x080007d0:    f002fad8    ....    BL       lbd_isr ; 0x8002d84
        0x080007d4:    bd80        ..      POP      {r7,pc}
    NMI_Handler
        0x080007d6:    4770        pG      BX       lr
    PendSV_Handler
        0x080007d8:    4770        pG      BX       lr
    RADAR_Handler
        0x080007da:    b580        ..      PUSH     {r7,lr}
        0x080007dc:    f003fa18    ....    BL       radar_isr ; 0x8003c10
        0x080007e0:    bd80        ..      POP      {r7,pc}
    SPI0_Handler
        0x080007e2:    4770        pG      BX       lr
    SPI1_Handler
        0x080007e4:    4770        pG      BX       lr
    SVC_Handler
        0x080007e6:    4770        pG      BX       lr
    SystemInit
        0x080007e8:    b580        ..      PUSH     {r7,lr}
        0x080007ea:    480c        .H      LDR      r0,[pc,#48] ; [0x800081c] = 0xe000ed08
        0x080007ec:    490c        .I      LDR      r1,[pc,#48] ; [0x8000820] = 0x8000100
        0x080007ee:    6001        .`      STR      r1,[r0,#0]
        0x080007f0:    f002fca0    ....    BL       pmu_version_id_get ; 0x8003134
        0x080007f4:    0901        ..      LSRS     r1,r0,#4
        0x080007f6:    0100        ..      LSLS     r0,r0,#4
        0x080007f8:    1840        @.      ADDS     r0,r0,r1
        0x080007fa:    b2c0        ..      UXTB     r0,r0
        0x080007fc:    2803        .(      CMP      r0,#3
        0x080007fe:    d801        ..      BHI      0x8000804 ; SystemInit + 28
        0x08000800:    f000fbe2    ....    BL       dcdc_vout_increase ; 0x8000fc8
        0x08000804:    4807        .H      LDR      r0,[pc,#28] ; [0x8000824] = 0xe000e180
        0x08000806:    211f        .!      MOVS     r1,#0x1f
        0x08000808:    6001        .`      STR      r1,[r0,#0]
        0x0800080a:    f3bf8f4f    ..O.    DSB      
        0x0800080e:    f3bf8f6f    ..o.    ISB      
        0x08000812:    b662        b.      CPSIE    i
        0x08000814:    4804        .H      LDR      r0,[pc,#16] ; [0x8000828] = 0x200015c4
        0x08000816:    4905        .I      LDR      r1,[pc,#20] ; [0x800082c] = 0x5f5e100
        0x08000818:    6001        .`      STR      r1,[r0,#0]
        0x0800081a:    bd80        ..      POP      {r7,pc}
    $d
    __arm_cp.1_0
        0x0800081c:    e000ed08    ....    DCD    3758157064
    __arm_cp.1_1
        0x08000820:    08000100    ....    DCD    134217984
    __arm_cp.1_2
        0x08000824:    e000e180    ....    DCD    3758154112
    __arm_cp.1_3
        0x08000828:    200015c4    ...     DCD    536876484
    __arm_cp.1_4
        0x0800082c:    05f5e100    ....    DCD    100000000
    $t
    TIMER0_Handler
        0x08000830:    b580        ..      PUSH     {r7,lr}
        0x08000832:    2000        .       MOVS     r0,#0
        0x08000834:    f003fd10    ....    BL       timer_isr ; 0x8004258
        0x08000838:    bd80        ..      POP      {r7,pc}
    TIMER1_Handler
        0x0800083a:    b580        ..      PUSH     {r7,lr}
        0x0800083c:    2001        .       MOVS     r0,#1
        0x0800083e:    f003fd0b    ....    BL       timer_isr ; 0x8004258
        0x08000842:    bd80        ..      POP      {r7,pc}
    TIMER2_Handler
        0x08000844:    b580        ..      PUSH     {r7,lr}
        0x08000846:    2002        .       MOVS     r0,#2
        0x08000848:    f003fd06    ....    BL       timer_isr ; 0x8004258
        0x0800084c:    bd80        ..      POP      {r7,pc}
    TIMER3_Handler
        0x0800084e:    b580        ..      PUSH     {r7,lr}
        0x08000850:    2003        .       MOVS     r0,#3
        0x08000852:    f003fd01    ....    BL       timer_isr ; 0x8004258
        0x08000856:    bd80        ..      POP      {r7,pc}
    UART0_Handler
        0x08000858:    b580        ..      PUSH     {r7,lr}
        0x0800085a:    2000        .       MOVS     r0,#0
        0x0800085c:    f003fd62    ..b.    BL       uart_isr ; 0x8004324
        0x08000860:    bd80        ..      POP      {r7,pc}
    UART1_Handler
        0x08000862:    b580        ..      PUSH     {r7,lr}
        0x08000864:    2001        .       MOVS     r0,#1
        0x08000866:    f003fd5d    ..].    BL       uart_isr ; 0x8004324
        0x0800086a:    bd80        ..      POP      {r7,pc}
    UART2_Handler
        0x0800086c:    b580        ..      PUSH     {r7,lr}
        0x0800086e:    2002        .       MOVS     r0,#2
        0x08000870:    f003fd58    ..X.    BL       uart_isr ; 0x8004324
        0x08000874:    bd80        ..      POP      {r7,pc}
        0x08000876:    0000        ..      MOVS     r0,r0
    __assert_func
        0x08000878:    b082        ..      SUB      sp,sp,#8
        0x0800087a:    460b        .F      MOV      r3,r1
        0x0800087c:    4604        .F      MOV      r4,r0
        0x0800087e:    9200        ..      STR      r2,[sp,#0]
        0x08000880:    a002        ..      ADR      r0,{pc}+0xc ; 0x800088c
        0x08000882:    a109        ..      ADR      r1,{pc}+0x26 ; 0x80008a8
        0x08000884:    4622        "F      MOV      r2,r4
        0x08000886:    f7fffd5b    ..[.    BL       __2printf ; 0x8000340
        0x0800088a:    e7fe        ..      B        0x800088a ; __assert_func + 18
    $d
        0x0800088c:    3a73255b    [%s:    DCD    980624731
        0x08000890:    5b5d6425    %d][    DCD    1532847141
        0x08000894:    205d7325    %s]     DCD    542995237
        0x08000898:    65737361    asse    DCD    1702064993
        0x0800089c:    40207472    rt @    DCD    1075868786
        0x080008a0:    0d732520     %s.    DCD    225649952
        0x080008a4:    0000000a    ....    DCD    10
        0x080008a8:    2e2f2e2e    ../.    DCD    774843950
        0x080008ac:    2e2e2f2e    ./..    DCD    774778670
        0x080008b0:    2f2e2e2f    /../    DCD    791555631
        0x080008b4:    702f2e2e    ../p    DCD    1882140206
        0x080008b8:    6674616c    latf    DCD    1718903148
        0x080008bc:    2f6d726f    orm/    DCD    795701871
        0x080008c0:    2f6c6168    hal/    DCD    795631976
        0x080008c4:    2f637273    src/    DCD    795046515
        0x080008c8:    5f6c6168    hal_    DCD    1600938344
        0x080008cc:    2e616d64    dma.    DCD    778136932
        0x080008d0:    00000063    c...    DCD    99
    $t
    _sys_exit
        0x080008d4:    e7fe        ..      B        _sys_exit ; 0x80008d4
        0x080008d6:    0000        ..      MOVS     r0,r0
    $t.14
    adc_aux_isr
        0x080008d8:    b580        ..      PUSH     {r7,lr}
        0x080008da:    4807        .H      LDR      r0,[pc,#28] ; [0x80008f8] = 0x40103834
        0x080008dc:    7841        Ax      LDRB     r1,[r0,#1]
        0x080008de:    06c9        ..      LSLS     r1,r1,#27
        0x080008e0:    d509        ..      BPL      0x80008f6 ; adc_aux_isr + 30
        0x080008e2:    7842        Bx      LDRB     r2,[r0,#1]
        0x080008e4:    4905        .I      LDR      r1,[pc,#20] ; [0x80008fc] = 0x2000197c
        0x080008e6:    6809        .h      LDR      r1,[r1,#0]
        0x080008e8:    7800        .x      LDRB     r0,[r0,#0]
        0x080008ea:    2900        .)      CMP      r1,#0
        0x080008ec:    d003        ..      BEQ      0x80008f6 ; adc_aux_isr + 30
        0x080008ee:    0712        ..      LSLS     r2,r2,#28
        0x080008f0:    0d12        ..      LSRS     r2,r2,#20
        0x080008f2:    1810        ..      ADDS     r0,r2,r0
        0x080008f4:    4788        .G      BLX      r1
        0x080008f6:    bd80        ..      POP      {r7,pc}
    $d.15
    __arm_cp.7_0
        0x080008f8:    40103834    48.@    DCD    1074804788
    __arm_cp.7_1
        0x080008fc:    2000197c    |..     DCD    536877436
    $t.2
    adc_rdat_end_isr
        0x08000900:    4803        .H      LDR      r0,[pc,#12] ; [0x8000910] = 0x20001908
        0x08000902:    2102        .!      MOVS     r1,#2
        0x08000904:    8001        ..      STRH     r1,[r0,#0]
        0x08000906:    4770        pG      BX       lr
    adc_rdat_half_isr
        0x08000908:    4801        .H      LDR      r0,[pc,#4] ; [0x8000910] = 0x20001908
        0x0800090a:    2101        .!      MOVS     r1,#1
        0x0800090c:    8001        ..      STRH     r1,[r0,#0]
        0x0800090e:    4770        pG      BX       lr
    $d.5
    __arm_cp.2_0
        0x08000910:    20001908    ...     DCD    536877320
    $t.8
    cfar_abs_threshold_cfg
        0x08000914:    4901        .I      LDR      r1,[pc,#4] ; [0x800091c] = 0x40010028
        0x08000916:    6008        .`      STR      r0,[r1,#0]
        0x08000918:    4770        pG      BX       lr
        0x0800091a:    46c0        .F      MOV      r8,r8
    $d.9
    __arm_cp.4_0
        0x0800091c:    40010028    (..@    DCD    1073807400
    $t.10
    cfar_det_bmap_addr_cfg
        0x08000920:    b510        ..      PUSH     {r4,lr}
        0x08000922:    2303        .#      MOVS     r3,#3
        0x08000924:    079c        ..      LSLS     r4,r3,#30
        0x08000926:    0380        ..      LSLS     r0,r0,#14
        0x08000928:    1900        ..      ADDS     r0,r0,r4
        0x0800092a:    4c07        .L      LDR      r4,[pc,#28] ; [0x8000948] = 0xffff0000
        0x0800092c:    4004        .@      ANDS     r4,r4,r0
        0x0800092e:    0418        ..      LSLS     r0,r3,#16
        0x08000930:    1809        ..      ADDS     r1,r1,r0
        0x08000932:    0889        ..      LSRS     r1,r1,#2
        0x08000934:    b289        ..      UXTH     r1,r1
        0x08000936:    1909        ..      ADDS     r1,r1,r4
        0x08000938:    4b04        .K      LDR      r3,[pc,#16] ; [0x800094c] = 0x4001002c
        0x0800093a:    6019        .`      STR      r1,[r3,#0]
        0x0800093c:    1810        ..      ADDS     r0,r2,r0
        0x0800093e:    0880        ..      LSRS     r0,r0,#2
        0x08000940:    b280        ..      UXTH     r0,r0
        0x08000942:    6058        X`      STR      r0,[r3,#4]
        0x08000944:    bd10        ..      POP      {r4,pc}
        0x08000946:    46c0        .F      MOV      r8,r8
    $d.11
    __arm_cp.5_0
        0x08000948:    ffff0000    ....    DCD    4294901760
    __arm_cp.5_1
        0x0800094c:    4001002c    ,..@    DCD    1073807404
    $t.0
    cfar_enable
        0x08000950:    492f        /I      LDR      r1,[pc,#188] ; [0x8000a10] = 0x40010020
        0x08000952:    680a        .h      LDR      r2,[r1,#0]
        0x08000954:    2301        .#      MOVS     r3,#1
        0x08000956:    439a        .C      BICS     r2,r2,r3
        0x08000958:    1810        ..      ADDS     r0,r2,r0
        0x0800095a:    6008        .`      STR      r0,[r1,#0]
        0x0800095c:    4770        pG      BX       lr
        0x0800095e:    46c0        .F      MOV      r8,r8
    cfar_irq_callback_set
        0x08000960:    4910        .I      LDR      r1,[pc,#64] ; [0x80009a4] = 0x200018e0
        0x08000962:    6008        .`      STR      r0,[r1,#0]
        0x08000964:    4770        pG      BX       lr
        0x08000966:    46c0        .F      MOV      r8,r8
    cfar_irq_enable
        0x08000968:    1e41        A.      SUBS     r1,r0,#1
        0x0800096a:    4188        .A      SBCS     r0,r0,r1
        0x0800096c:    0140        @.      LSLS     r0,r0,#5
        0x0800096e:    490c        .I      LDR      r1,[pc,#48] ; [0x80009a0] = 0x40010034
        0x08000970:    680a        .h      LDR      r2,[r1,#0]
        0x08000972:    2320         #      MOVS     r3,#0x20
        0x08000974:    439a        .C      BICS     r2,r2,r3
        0x08000976:    4302        .C      ORRS     r2,r2,r0
        0x08000978:    600a        .`      STR      r2,[r1,#0]
        0x0800097a:    2001        .       MOVS     r0,#1
        0x0800097c:    0380        ..      LSLS     r0,r0,#14
        0x0800097e:    4901        .I      LDR      r1,[pc,#4] ; [0x8000984] = 0xe000e100
        0x08000980:    6008        .`      STR      r0,[r1,#0]
        0x08000982:    4770        pG      BX       lr
    $d.3
    __arm_cp.1_1
        0x08000984:    e000e100    ....    DCD    3758153984
    $t.14
    cfar_isr
        0x08000988:    b580        ..      PUSH     {r7,lr}
        0x0800098a:    2001        .       MOVS     r0,#1
        0x0800098c:    0340        @.      LSLS     r0,r0,#13
        0x0800098e:    4904        .I      LDR      r1,[pc,#16] ; [0x80009a0] = 0x40010034
        0x08000990:    680a        .h      LDR      r2,[r1,#0]
        0x08000992:    4302        .C      ORRS     r2,r2,r0
        0x08000994:    600a        .`      STR      r2,[r1,#0]
        0x08000996:    4803        .H      LDR      r0,[pc,#12] ; [0x80009a4] = 0x200018e0
        0x08000998:    6800        .h      LDR      r0,[r0,#0]
        0x0800099a:    4780        .G      BLX      r0
        0x0800099c:    bd80        ..      POP      {r7,pc}
        0x0800099e:    46c0        .F      MOV      r8,r8
    $d.15
    __arm_cp.7_0
        0x080009a0:    40010034    4..@    DCD    1073807412
    __arm_cp.7_1
        0x080009a4:    200018e0    ...     DCD    536877280
    $t.6
    cfar_range_dim_cfg
        0x080009a8:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x080009aa:    2207        ."      MOVS     r2,#7
        0x080009ac:    4002        .@      ANDS     r2,r2,r0
        0x080009ae:    21ff        .!      MOVS     r1,#0xff
        0x080009b0:    01cb        ..      LSLS     r3,r1,#7
        0x080009b2:    0a44        D.      LSRS     r4,r0,#9
        0x080009b4:    401c        .@      ANDS     r4,r4,r3
        0x080009b6:    18a2        ..      ADDS     r2,r4,r2
        0x080009b8:    0943        C.      LSRS     r3,r0,#5
        0x080009ba:    2478        x$      MOVS     r4,#0x78
        0x080009bc:    4023        #@      ANDS     r3,r3,r4
        0x080009be:    3378        x3      ADDS     r3,r3,#0x78
        0x080009c0:    4023        #@      ANDS     r3,r3,r4
        0x080009c2:    18d2        ..      ADDS     r2,r2,r3
        0x080009c4:    4b12        .K      LDR      r3,[pc,#72] ; [0x8000a10] = 0x40010020
        0x080009c6:    685c        \h      LDR      r4,[r3,#4]
        0x080009c8:    4d05        .M      LDR      r5,[pc,#20] ; [0x80009e0] = 0xffff8000
        0x080009ca:    4025        %@      ANDS     r5,r5,r4
        0x080009cc:    1952        R.      ADDS     r2,r2,r5
        0x080009ce:    605a        Z`      STR      r2,[r3,#4]
        0x080009d0:    0409        ..      LSLS     r1,r1,#16
        0x080009d2:    681a        .h      LDR      r2,[r3,#0]
        0x080009d4:    438a        .C      BICS     r2,r2,r1
        0x080009d6:    0e00        ..      LSRS     r0,r0,#24
        0x080009d8:    0400        ..      LSLS     r0,r0,#16
        0x080009da:    1810        ..      ADDS     r0,r2,r0
        0x080009dc:    6018        .`      STR      r0,[r3,#0]
        0x080009de:    bdb0        ..      POP      {r4,r5,r7,pc}
    $d.7
    __arm_cp.3_1
        0x080009e0:    ffff8000    ....    DCD    4294934528
    $t.4
    cfar_vel_dim_cfg
        0x080009e4:    0981        ..      LSRS     r1,r0,#6
        0x080009e6:    220c        ."      MOVS     r2,#0xc
        0x080009e8:    400a        .@      ANDS     r2,r2,r1
        0x080009ea:    07c1        ..      LSLS     r1,r0,#31
        0x080009ec:    0f89        ..      LSRS     r1,r1,#30
        0x080009ee:    1889        ..      ADDS     r1,r1,r2
        0x080009f0:    0e02        ..      LSRS     r2,r0,#24
        0x080009f2:    0212        ..      LSLS     r2,r2,#8
        0x080009f4:    1889        ..      ADDS     r1,r1,r2
        0x080009f6:    0b00        ..      LSRS     r0,r0,#12
        0x080009f8:    22f0        ."      MOVS     r2,#0xf0
        0x080009fa:    4002        .@      ANDS     r2,r2,r0
        0x080009fc:    32f0        .2      ADDS     r2,r2,#0xf0
        0x080009fe:    b2d0        ..      UXTB     r0,r2
        0x08000a00:    1808        ..      ADDS     r0,r1,r0
        0x08000a02:    4903        .I      LDR      r1,[pc,#12] ; [0x8000a10] = 0x40010020
        0x08000a04:    680a        .h      LDR      r2,[r1,#0]
        0x08000a06:    4b03        .K      LDR      r3,[pc,#12] ; [0x8000a14] = 0xffff0001
        0x08000a08:    4013        .@      ANDS     r3,r3,r2
        0x08000a0a:    18c0        ..      ADDS     r0,r0,r3
        0x08000a0c:    6008        .`      STR      r0,[r1,#0]
        0x08000a0e:    4770        pG      BX       lr
    $d.5
    __arm_cp.2_0
        0x08000a10:    40010020     ..@    DCD    1073807392
    __arm_cp.2_1
        0x08000a14:    ffff0001    ....    DCD    4294901761
    $t
    clk_mcu_get
        0x08000a18:    48b5        .H      LDR      r0,[pc,#724] ; [0x8000cf0] = 0x20001994
        0x08000a1a:    6800        .h      LDR      r0,[r0,#0]
        0x08000a1c:    4770        pG      BX       lr
        0x08000a1e:    46c0        .F      MOV      r8,r8
    clk_mcu_set
        0x08000a20:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08000a22:    b083        ..      SUB      sp,sp,#0xc
        0x08000a24:    2802        .(      CMP      r0,#2
        0x08000a26:    d066        f.      BEQ      0x8000af6 ; clk_mcu_set + 214
        0x08000a28:    2801        .(      CMP      r0,#1
        0x08000a2a:    d012        ..      BEQ      0x8000a52 ; clk_mcu_set + 50
        0x08000a2c:    2800        .(      CMP      r0,#0
        0x08000a2e:    d000        ..      BEQ      0x8000a32 ; clk_mcu_set + 18
        0x08000a30:    e0cf        ..      B        0x8000bd2 ; clk_mcu_set + 434
        0x08000a32:    2001        .       MOVS     r0,#1
        0x08000a34:    0701        ..      LSLS     r1,r0,#28
        0x08000a36:    4a68        hJ      LDR      r2,[pc,#416] ; [0x8000bd8] = 0x40105008
        0x08000a38:    6813        .h      LDR      r3,[r2,#0]
        0x08000a3a:    438b        .C      BICS     r3,r3,r1
        0x08000a3c:    6013        .`      STR      r3,[r2,#0]
        0x08000a3e:    0740        @.      LSLS     r0,r0,#29
        0x08000a40:    6811        .h      LDR      r1,[r2,#0]
        0x08000a42:    4381        .C      BICS     r1,r1,r0
        0x08000a44:    6011        .`      STR      r1,[r2,#0]
        0x08000a46:    207d        }       MOVS     r0,#0x7d
        0x08000a48:    0200        ..      LSLS     r0,r0,#8
        0x08000a4a:    49a9        .I      LDR      r1,[pc,#676] ; [0x8000cf0] = 0x20001994
        0x08000a4c:    6008        .`      STR      r0,[r1,#0]
        0x08000a4e:    b003        ..      ADD      sp,sp,#0xc
        0x08000a50:    bdf0        ..      POP      {r4-r7,pc}
        0x08000a52:    4d61        aM      LDR      r5,[pc,#388] ; [0x8000bd8] = 0x40105008
        0x08000a54:    6828        (h      LDR      r0,[r5,#0]
        0x08000a56:    2204        ."      MOVS     r2,#4
        0x08000a58:    4310        .C      ORRS     r0,r0,r2
        0x08000a5a:    6028        (`      STR      r0,[r5,#0]
        0x08000a5c:    6868        hh      LDR      r0,[r5,#4]
        0x08000a5e:    4310        .C      ORRS     r0,r0,r2
        0x08000a60:    6068        h`      STR      r0,[r5,#4]
        0x08000a62:    68a8        .h      LDR      r0,[r5,#8]
        0x08000a64:    4310        .C      ORRS     r0,r0,r2
        0x08000a66:    60a8        .`      STR      r0,[r5,#8]
        0x08000a68:    4c97        .L      LDR      r4,[pc,#604] ; [0x8000cc8] = 0x1e84800
        0x08000a6a:    4620         F      MOV      r0,r4
        0x08000a6c:    f003fd62    ..b.    BL       __aeabi_uidiv ; 0x8004534
        0x08000a70:    2601        .&      MOVS     r6,#1
        0x08000a72:    0433        3.      LSLS     r3,r6,#16
        0x08000a74:    682a        *h      LDR      r2,[r5,#0]
        0x08000a76:    1e99        ..      SUBS     r1,r3,#2
        0x08000a78:    4208        .B      TST      r0,r1
        0x08000a7a:    d100        ..      BNE      0x8000a7e ; clk_mcu_set + 94
        0x08000a7c:    e089        ..      B        0x8000b92 ; clk_mcu_set + 370
        0x08000a7e:    b281        ..      UXTH     r1,r0
        0x08000a80:    1e5b        [.      SUBS     r3,r3,#1
        0x08000a82:    4299        .B      CMP      r1,r3
        0x08000a84:    d100        ..      BNE      0x8000a88 ; clk_mcu_set + 104
        0x08000a86:    e084        ..      B        0x8000b92 ; clk_mcu_set + 370
        0x08000a88:    4b90        .K      LDR      r3,[pc,#576] ; [0x8000ccc] = 0xffffc00f
        0x08000a8a:    401a        .@      ANDS     r2,r2,r3
        0x08000a8c:    0580        ..      LSLS     r0,r0,#22
        0x08000a8e:    0c80        ..      LSRS     r0,r0,#18
        0x08000a90:    9002        ..      STR      r0,[sp,#8]
        0x08000a92:    1810        ..      ADDS     r0,r2,r0
        0x08000a94:    6028        (`      STR      r0,[r5,#0]
        0x08000a96:    682a        *h      LDR      r2,[r5,#0]
        0x08000a98:    4620         F      MOV      r0,r4
        0x08000a9a:    2402        .$      MOVS     r4,#2
        0x08000a9c:    4322        "C      ORRS     r2,r2,r4
        0x08000a9e:    602a        *`      STR      r2,[r5,#0]
        0x08000aa0:    43e3        .C      MVNS     r3,r4
        0x08000aa2:    9301        ..      STR      r3,[sp,#4]
        0x08000aa4:    682a        *h      LDR      r2,[r5,#0]
        0x08000aa6:    401a        .@      ANDS     r2,r2,r3
        0x08000aa8:    602a        *`      STR      r2,[r5,#0]
        0x08000aaa:    43f7        .C      MVNS     r7,r6
        0x08000aac:    682a        *h      LDR      r2,[r5,#0]
        0x08000aae:    403a        :@      ANDS     r2,r2,r7
        0x08000ab0:    602a        *`      STR      r2,[r5,#0]
        0x08000ab2:    f003fd3f    ..?.    BL       __aeabi_uidiv ; 0x8004534
        0x08000ab6:    498e        .I      LDR      r1,[pc,#568] ; [0x8000cf0] = 0x20001994
        0x08000ab8:    6008        .`      STR      r0,[r1,#0]
        0x08000aba:    6868        hh      LDR      r0,[r5,#4]
        0x08000abc:    4983        .I      LDR      r1,[pc,#524] ; [0x8000ccc] = 0xffffc00f
        0x08000abe:    4008        .@      ANDS     r0,r0,r1
        0x08000ac0:    9a02        ..      LDR      r2,[sp,#8]
        0x08000ac2:    1880        ..      ADDS     r0,r0,r2
        0x08000ac4:    6068        h`      STR      r0,[r5,#4]
        0x08000ac6:    6868        hh      LDR      r0,[r5,#4]
        0x08000ac8:    4320         C      ORRS     r0,r0,r4
        0x08000aca:    6068        h`      STR      r0,[r5,#4]
        0x08000acc:    6868        hh      LDR      r0,[r5,#4]
        0x08000ace:    9b01        ..      LDR      r3,[sp,#4]
        0x08000ad0:    4018        .@      ANDS     r0,r0,r3
        0x08000ad2:    6068        h`      STR      r0,[r5,#4]
        0x08000ad4:    6868        hh      LDR      r0,[r5,#4]
        0x08000ad6:    4038        8@      ANDS     r0,r0,r7
        0x08000ad8:    6068        h`      STR      r0,[r5,#4]
        0x08000ada:    68a8        .h      LDR      r0,[r5,#8]
        0x08000adc:    4008        .@      ANDS     r0,r0,r1
        0x08000ade:    1880        ..      ADDS     r0,r0,r2
        0x08000ae0:    60a8        .`      STR      r0,[r5,#8]
        0x08000ae2:    68a8        .h      LDR      r0,[r5,#8]
        0x08000ae4:    4320         C      ORRS     r0,r0,r4
        0x08000ae6:    60a8        .`      STR      r0,[r5,#8]
        0x08000ae8:    68a8        .h      LDR      r0,[r5,#8]
        0x08000aea:    4018        .@      ANDS     r0,r0,r3
        0x08000aec:    60a8        .`      STR      r0,[r5,#8]
        0x08000aee:    68a8        .h      LDR      r0,[r5,#8]
        0x08000af0:    4038        8@      ANDS     r0,r0,r7
        0x08000af2:    60a8        .`      STR      r0,[r5,#8]
        0x08000af4:    e057        W.      B        0x8000ba6 ; clk_mcu_set + 390
        0x08000af6:    2601        .&      MOVS     r6,#1
        0x08000af8:    04b0        ..      LSLS     r0,r6,#18
        0x08000afa:    4d37        7M      LDR      r5,[pc,#220] ; [0x8000bd8] = 0x40105008
        0x08000afc:    682a        *h      LDR      r2,[r5,#0]
        0x08000afe:    4302        .C      ORRS     r2,r2,r0
        0x08000b00:    602a        *`      STR      r2,[r5,#0]
        0x08000b02:    686a        jh      LDR      r2,[r5,#4]
        0x08000b04:    4302        .C      ORRS     r2,r2,r0
        0x08000b06:    606a        j`      STR      r2,[r5,#4]
        0x08000b08:    68aa        .h      LDR      r2,[r5,#8]
        0x08000b0a:    4302        .C      ORRS     r2,r2,r0
        0x08000b0c:    60aa        .`      STR      r2,[r5,#8]
        0x08000b0e:    4f6c        lO      LDR      r7,[pc,#432] ; [0x8000cc0] = 0x18cba800
        0x08000b10:    4638        8F      MOV      r0,r7
        0x08000b12:    f003fd0f    ....    BL       __aeabi_uidiv ; 0x8004534
        0x08000b16:    0432        2.      LSLS     r2,r6,#16
        0x08000b18:    682b        +h      LDR      r3,[r5,#0]
        0x08000b1a:    1e91        ..      SUBS     r1,r2,#2
        0x08000b1c:    4208        .B      TST      r0,r1
        0x08000b1e:    d04a        J.      BEQ      0x8000bb6 ; clk_mcu_set + 406
        0x08000b20:    b281        ..      UXTH     r1,r0
        0x08000b22:    1e54        T.      SUBS     r4,r2,#1
        0x08000b24:    42a1        .B      CMP      r1,r4
        0x08000b26:    d046        F.      BEQ      0x8000bb6 ; clk_mcu_set + 406
        0x08000b28:    4a2c        ,J      LDR      r2,[pc,#176] ; [0x8000bdc] = 0xf00fffff
        0x08000b2a:    4013        .@      ANDS     r3,r3,r2
        0x08000b2c:    0600        ..      LSLS     r0,r0,#24
        0x08000b2e:    0904        ..      LSRS     r4,r0,#4
        0x08000b30:    1918        ..      ADDS     r0,r3,r4
        0x08000b32:    6028        (`      STR      r0,[r5,#0]
        0x08000b34:    4638        8F      MOV      r0,r7
        0x08000b36:    0477        w.      LSLS     r7,r6,#17
        0x08000b38:    682a        *h      LDR      r2,[r5,#0]
        0x08000b3a:    433a        :C      ORRS     r2,r2,r7
        0x08000b3c:    602a        *`      STR      r2,[r5,#0]
        0x08000b3e:    682a        *h      LDR      r2,[r5,#0]
        0x08000b40:    4b27        'K      LDR      r3,[pc,#156] ; [0x8000be0] = 0xfffdffff
        0x08000b42:    401a        .@      ANDS     r2,r2,r3
        0x08000b44:    602a        *`      STR      r2,[r5,#0]
        0x08000b46:    682a        *h      LDR      r2,[r5,#0]
        0x08000b48:    4b26        &K      LDR      r3,[pc,#152] ; [0x8000be4] = 0xfffeffff
        0x08000b4a:    401a        .@      ANDS     r2,r2,r3
        0x08000b4c:    602a        *`      STR      r2,[r5,#0]
        0x08000b4e:    f003fcf1    ....    BL       __aeabi_uidiv ; 0x8004534
        0x08000b52:    4967        gI      LDR      r1,[pc,#412] ; [0x8000cf0] = 0x20001994
        0x08000b54:    6008        .`      STR      r0,[r1,#0]
        0x08000b56:    6868        hh      LDR      r0,[r5,#4]
        0x08000b58:    4920         I      LDR      r1,[pc,#128] ; [0x8000bdc] = 0xf00fffff
        0x08000b5a:    4008        .@      ANDS     r0,r0,r1
        0x08000b5c:    1900        ..      ADDS     r0,r0,r4
        0x08000b5e:    6068        h`      STR      r0,[r5,#4]
        0x08000b60:    6868        hh      LDR      r0,[r5,#4]
        0x08000b62:    4338        8C      ORRS     r0,r0,r7
        0x08000b64:    6068        h`      STR      r0,[r5,#4]
        0x08000b66:    6868        hh      LDR      r0,[r5,#4]
        0x08000b68:    4a1d        .J      LDR      r2,[pc,#116] ; [0x8000be0] = 0xfffdffff
        0x08000b6a:    4010        .@      ANDS     r0,r0,r2
        0x08000b6c:    6068        h`      STR      r0,[r5,#4]
        0x08000b6e:    6868        hh      LDR      r0,[r5,#4]
        0x08000b70:    4b1c        .K      LDR      r3,[pc,#112] ; [0x8000be4] = 0xfffeffff
        0x08000b72:    4018        .@      ANDS     r0,r0,r3
        0x08000b74:    6068        h`      STR      r0,[r5,#4]
        0x08000b76:    68a8        .h      LDR      r0,[r5,#8]
        0x08000b78:    4008        .@      ANDS     r0,r0,r1
        0x08000b7a:    1900        ..      ADDS     r0,r0,r4
        0x08000b7c:    60a8        .`      STR      r0,[r5,#8]
        0x08000b7e:    68a8        .h      LDR      r0,[r5,#8]
        0x08000b80:    4338        8C      ORRS     r0,r0,r7
        0x08000b82:    60a8        .`      STR      r0,[r5,#8]
        0x08000b84:    68a8        .h      LDR      r0,[r5,#8]
        0x08000b86:    4010        .@      ANDS     r0,r0,r2
        0x08000b88:    60a8        .`      STR      r0,[r5,#8]
        0x08000b8a:    68a8        .h      LDR      r0,[r5,#8]
        0x08000b8c:    4018        .@      ANDS     r0,r0,r3
        0x08000b8e:    60a8        .`      STR      r0,[r5,#8]
        0x08000b90:    e01b        ..      B        0x8000bca ; clk_mcu_set + 426
        0x08000b92:    4332        2C      ORRS     r2,r2,r6
        0x08000b94:    602a        *`      STR      r2,[r5,#0]
        0x08000b96:    6868        hh      LDR      r0,[r5,#4]
        0x08000b98:    4330        0C      ORRS     r0,r0,r6
        0x08000b9a:    6068        h`      STR      r0,[r5,#4]
        0x08000b9c:    68a8        .h      LDR      r0,[r5,#8]
        0x08000b9e:    4330        0C      ORRS     r0,r0,r6
        0x08000ba0:    60a8        .`      STR      r0,[r5,#8]
        0x08000ba2:    4853        SH      LDR      r0,[pc,#332] ; [0x8000cf0] = 0x20001994
        0x08000ba4:    6004        .`      STR      r4,[r0,#0]
        0x08000ba6:    0730        0.      LSLS     r0,r6,#28
        0x08000ba8:    6829        )h      LDR      r1,[r5,#0]
        0x08000baa:    4301        .C      ORRS     r1,r1,r0
        0x08000bac:    6029        )`      STR      r1,[r5,#0]
        0x08000bae:    0770        p.      LSLS     r0,r6,#29
        0x08000bb0:    6829        )h      LDR      r1,[r5,#0]
        0x08000bb2:    4381        .C      BICS     r1,r1,r0
        0x08000bb4:    e00c        ..      B        0x8000bd0 ; clk_mcu_set + 432
        0x08000bb6:    4313        .C      ORRS     r3,r3,r2
        0x08000bb8:    602b        +`      STR      r3,[r5,#0]
        0x08000bba:    6868        hh      LDR      r0,[r5,#4]
        0x08000bbc:    4310        .C      ORRS     r0,r0,r2
        0x08000bbe:    6068        h`      STR      r0,[r5,#4]
        0x08000bc0:    68a8        .h      LDR      r0,[r5,#8]
        0x08000bc2:    4310        .C      ORRS     r0,r0,r2
        0x08000bc4:    60a8        .`      STR      r0,[r5,#8]
        0x08000bc6:    484a        JH      LDR      r0,[pc,#296] ; [0x8000cf0] = 0x20001994
        0x08000bc8:    6007        .`      STR      r7,[r0,#0]
        0x08000bca:    0770        p.      LSLS     r0,r6,#29
        0x08000bcc:    6829        )h      LDR      r1,[r5,#0]
        0x08000bce:    4301        .C      ORRS     r1,r1,r0
        0x08000bd0:    6029        )`      STR      r1,[r5,#0]
        0x08000bd2:    b003        ..      ADD      sp,sp,#0xc
        0x08000bd4:    bdf0        ..      POP      {r4-r7,pc}
        0x08000bd6:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.2_0
        0x08000bd8:    40105008    .P.@    DCD    1074810888
    __arm_cp.2_2
        0x08000bdc:    f00fffff    ....    DCD    4027580415
    __arm_cp.2_3
        0x08000be0:    fffdffff    ....    DCD    4294836223
    __arm_cp.2_4
        0x08000be4:    fffeffff    ....    DCD    4294901759
    $t
    clk_sclk_set
        0x08000be8:    b570        p.      PUSH     {r4-r6,lr}
        0x08000bea:    2802        .(      CMP      r0,#2
        0x08000bec:    d02c        ,.      BEQ      0x8000c48 ; clk_sclk_set + 96
        0x08000bee:    2801        .(      CMP      r0,#1
        0x08000bf0:    d008        ..      BEQ      0x8000c04 ; clk_sclk_set + 28
        0x08000bf2:    2800        .(      CMP      r0,#0
        0x08000bf4:    d161        a.      BNE      0x8000cba ; clk_sclk_set + 210
        0x08000bf6:    2001        .       MOVS     r0,#1
        0x08000bf8:    0701        ..      LSLS     r1,r0,#28
        0x08000bfa:    4a30        0J      LDR      r2,[pc,#192] ; [0x8000cbc] = 0x4010500c
        0x08000bfc:    1f12        ..      SUBS     r2,r2,#4
        0x08000bfe:    6813        .h      LDR      r3,[r2,#0]
        0x08000c00:    438b        .C      BICS     r3,r3,r1
        0x08000c02:    e04d        M.      B        0x8000ca0 ; clk_sclk_set + 184
        0x08000c04:    4c2d        -L      LDR      r4,[pc,#180] ; [0x8000cbc] = 0x4010500c
        0x08000c06:    6820         h      LDR      r0,[r4,#0]
        0x08000c08:    2204        ."      MOVS     r2,#4
        0x08000c0a:    4302        .C      ORRS     r2,r2,r0
        0x08000c0c:    6022        "`      STR      r2,[r4,#0]
        0x08000c0e:    482e        .H      LDR      r0,[pc,#184] ; [0x8000cc8] = 0x1e84800
        0x08000c10:    f003fc90    ....    BL       __aeabi_uidiv ; 0x8004534
        0x08000c14:    0401        ..      LSLS     r1,r0,#16
        0x08000c16:    0c49        I.      LSRS     r1,r1,#17
        0x08000c18:    6821        !h      LDR      r1,[r4,#0]
        0x08000c1a:    d039        9.      BEQ      0x8000c90 ; clk_sclk_set + 168
        0x08000c1c:    b282        ..      UXTH     r2,r0
        0x08000c1e:    4b29        )K      LDR      r3,[pc,#164] ; [0x8000cc4] = 0xfffe
        0x08000c20:    1c5b        [.      ADDS     r3,r3,#1
        0x08000c22:    429a        .B      CMP      r2,r3
        0x08000c24:    d034        4.      BEQ      0x8000c90 ; clk_sclk_set + 168
        0x08000c26:    4a29        )J      LDR      r2,[pc,#164] ; [0x8000ccc] = 0xffffc00f
        0x08000c28:    4011        .@      ANDS     r1,r1,r2
        0x08000c2a:    0580        ..      LSLS     r0,r0,#22
        0x08000c2c:    0c80        ..      LSRS     r0,r0,#18
        0x08000c2e:    1808        ..      ADDS     r0,r1,r0
        0x08000c30:    6020         `      STR      r0,[r4,#0]
        0x08000c32:    6820         h      LDR      r0,[r4,#0]
        0x08000c34:    2102        .!      MOVS     r1,#2
        0x08000c36:    4308        .C      ORRS     r0,r0,r1
        0x08000c38:    6020         `      STR      r0,[r4,#0]
        0x08000c3a:    6820         h      LDR      r0,[r4,#0]
        0x08000c3c:    4388        .C      BICS     r0,r0,r1
        0x08000c3e:    6020         `      STR      r0,[r4,#0]
        0x08000c40:    6821        !h      LDR      r1,[r4,#0]
        0x08000c42:    2001        .       MOVS     r0,#1
        0x08000c44:    4381        .C      BICS     r1,r1,r0
        0x08000c46:    e025        %.      B        0x8000c94 ; clk_sclk_set + 172
        0x08000c48:    2501        .%      MOVS     r5,#1
        0x08000c4a:    04a8        ..      LSLS     r0,r5,#18
        0x08000c4c:    4c1b        .L      LDR      r4,[pc,#108] ; [0x8000cbc] = 0x4010500c
        0x08000c4e:    6822        "h      LDR      r2,[r4,#0]
        0x08000c50:    4302        .C      ORRS     r2,r2,r0
        0x08000c52:    6022        "`      STR      r2,[r4,#0]
        0x08000c54:    481a        .H      LDR      r0,[pc,#104] ; [0x8000cc0] = 0x18cba800
        0x08000c56:    f003fc6d    ..m.    BL       __aeabi_uidiv ; 0x8004534
        0x08000c5a:    0401        ..      LSLS     r1,r0,#16
        0x08000c5c:    0c49        I.      LSRS     r1,r1,#17
        0x08000c5e:    4a19        .J      LDR      r2,[pc,#100] ; [0x8000cc4] = 0xfffe
        0x08000c60:    6821        !h      LDR      r1,[r4,#0]
        0x08000c62:    d023        #.      BEQ      0x8000cac ; clk_sclk_set + 196
        0x08000c64:    b283        ..      UXTH     r3,r0
        0x08000c66:    1c56        V.      ADDS     r6,r2,#1
        0x08000c68:    42b3        .B      CMP      r3,r6
        0x08000c6a:    d01f        ..      BEQ      0x8000cac ; clk_sclk_set + 196
        0x08000c6c:    22ff        ."      MOVS     r2,#0xff
        0x08000c6e:    0512        ..      LSLS     r2,r2,#20
        0x08000c70:    4391        .C      BICS     r1,r1,r2
        0x08000c72:    0600        ..      LSLS     r0,r0,#24
        0x08000c74:    0900        ..      LSRS     r0,r0,#4
        0x08000c76:    1808        ..      ADDS     r0,r1,r0
        0x08000c78:    6020         `      STR      r0,[r4,#0]
        0x08000c7a:    0468        h.      LSLS     r0,r5,#17
        0x08000c7c:    6821        !h      LDR      r1,[r4,#0]
        0x08000c7e:    4301        .C      ORRS     r1,r1,r0
        0x08000c80:    6021        !`      STR      r1,[r4,#0]
        0x08000c82:    6821        !h      LDR      r1,[r4,#0]
        0x08000c84:    4381        .C      BICS     r1,r1,r0
        0x08000c86:    6021        !`      STR      r1,[r4,#0]
        0x08000c88:    0428        (.      LSLS     r0,r5,#16
        0x08000c8a:    6821        !h      LDR      r1,[r4,#0]
        0x08000c8c:    4381        .C      BICS     r1,r1,r0
        0x08000c8e:    e00f        ..      B        0x8000cb0 ; clk_sclk_set + 200
        0x08000c90:    2001        .       MOVS     r0,#1
        0x08000c92:    4301        .C      ORRS     r1,r1,r0
        0x08000c94:    6021        !`      STR      r1,[r4,#0]
        0x08000c96:    2001        .       MOVS     r0,#1
        0x08000c98:    0701        ..      LSLS     r1,r0,#28
        0x08000c9a:    1f22        ".      SUBS     r2,r4,#4
        0x08000c9c:    6813        .h      LDR      r3,[r2,#0]
        0x08000c9e:    430b        .C      ORRS     r3,r3,r1
        0x08000ca0:    6013        .`      STR      r3,[r2,#0]
        0x08000ca2:    0740        @.      LSLS     r0,r0,#29
        0x08000ca4:    6811        .h      LDR      r1,[r2,#0]
        0x08000ca6:    4381        .C      BICS     r1,r1,r0
        0x08000ca8:    6011        .`      STR      r1,[r2,#0]
        0x08000caa:    bd70        p.      POP      {r4-r6,pc}
        0x08000cac:    1c90        ..      ADDS     r0,r2,#2
        0x08000cae:    4301        .C      ORRS     r1,r1,r0
        0x08000cb0:    6021        !`      STR      r1,[r4,#0]
        0x08000cb2:    0768        h.      LSLS     r0,r5,#29
        0x08000cb4:    6821        !h      LDR      r1,[r4,#0]
        0x08000cb6:    4301        .C      ORRS     r1,r1,r0
        0x08000cb8:    6021        !`      STR      r1,[r4,#0]
        0x08000cba:    bd70        p.      POP      {r4-r6,pc}
    $d
    __arm_cp.9_0
        0x08000cbc:    4010500c    .P.@    DCD    1074810892
    __arm_cp.9_1
        0x08000cc0:    18cba800    ....    DCD    416000000
    __arm_cp.9_2
        0x08000cc4:    0000fffe    ....    DCD    65534
    __arm_cp.9_3
        0x08000cc8:    01e84800    .H..    DCD    32000000
    __arm_cp.9_4
        0x08000ccc:    ffffc00f    ....    DCD    4294950927
    $t
    clock_init
        0x08000cd0:    b580        ..      PUSH     {r7,lr}
        0x08000cd2:    f000fca5    ....    BL       efuse_read_xtal_freq ; 0x8001620
        0x08000cd6:    1e41        A.      SUBS     r1,r0,#1
        0x08000cd8:    4188        .A      SBCS     r0,r0,r1
        0x08000cda:    4908        .I      LDR      r1,[pc,#32] ; [0x8000cfc] = 0x20001a4d
        0x08000cdc:    7008        .p      STRB     r0,[r1,#0]
        0x08000cde:    0080        ..      LSLS     r0,r0,#2
        0x08000ce0:    4902        .I      LDR      r1,[pc,#8] ; [0x8000cec] = 0x8004928
        0x08000ce2:    5808        .X      LDR      r0,[r1,r0]
        0x08000ce4:    4902        .I      LDR      r1,[pc,#8] ; [0x8000cf0] = 0x20001994
        0x08000ce6:    6008        .`      STR      r0,[r1,#0]
        0x08000ce8:    bd80        ..      POP      {r7,pc}
        0x08000cea:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.0_1
        0x08000cec:    08004928    (I..    DCD    134236456
    __arm_cp.0_2
        0x08000cf0:    20001994    ...     DCD    536877460
    $t
    clock_xtal_type_get
        0x08000cf4:    4801        .H      LDR      r0,[pc,#4] ; [0x8000cfc] = 0x20001a4d
        0x08000cf6:    7800        .x      LDRB     r0,[r0,#0]
        0x08000cf8:    4770        pG      BX       lr
        0x08000cfa:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.4_0
        0x08000cfc:    20001a4d    M..     DCD    536877645
    $t.6
    dc_cal
        0x08000d00:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08000d02:    b08b        ..      SUB      sp,sp,#0x2c
        0x08000d04:    2400        .$      MOVS     r4,#0
        0x08000d06:    9409        ..      STR      r4,[sp,#0x24]
        0x08000d08:    9408        ..      STR      r4,[sp,#0x20]
        0x08000d0a:    9407        ..      STR      r4,[sp,#0x1c]
        0x08000d0c:    9406        ..      STR      r4,[sp,#0x18]
        0x08000d0e:    221f        ."      MOVS     r2,#0x1f
        0x08000d10:    2002        .       MOVS     r0,#2
        0x08000d12:    9000        ..      STR      r0,[sp,#0]
        0x08000d14:    2107        .!      MOVS     r1,#7
        0x08000d16:    4f65        eO      LDR      r7,[pc,#404] ; [0x8000eac] = 0x20001908
        0x08000d18:    4615        .F      MOV      r5,r2
        0x08000d1a:    4616        .F      MOV      r6,r2
        0x08000d1c:    9104        ..      STR      r1,[sp,#0x10]
        0x08000d1e:    b2e8        ..      UXTB     r0,r5
        0x08000d20:    9205        ..      STR      r2,[sp,#0x14]
        0x08000d22:    b2d1        ..      UXTB     r1,r2
        0x08000d24:    f002faae    ....    BL       radar_dcoc_set ; 0x8003284
        0x08000d28:    489b        .H      LDR      r0,[pc,#620] ; [0x8000f98] = 0x2000190c
        0x08000d2a:    6800        .h      LDR      r0,[r0,#0]
        0x08000d2c:    f000f956    ..V.    BL       delay_us ; 0x8000fdc
        0x08000d30:    f002ffc8    ....    BL       radar_rf_pwr_on ; 0x8003cc4
        0x08000d34:    4897        .H      LDR      r0,[pc,#604] ; [0x8000f94] = 0x20001a4e
        0x08000d36:    7800        .x      LDRB     r0,[r0,#0]
        0x08000d38:    2801        .(      CMP      r0,#1
        0x08000d3a:    d001        ..      BEQ      0x8000d40 ; dc_cal + 64
        0x08000d3c:    f003f8a8    ....    BL       radar_rx_mxbuf_off ; 0x8003e90
        0x08000d40:    4897        .H      LDR      r0,[pc,#604] ; [0x8000fa0] = 0x20001a4f
        0x08000d42:    7800        .x      LDRB     r0,[r0,#0]
        0x08000d44:    2801        .(      CMP      r0,#1
        0x08000d46:    d001        ..      BEQ      0x8000d4c ; dc_cal + 76
        0x08000d48:    f003f996    ....    BL       radar_tx_pa_off ; 0x8004078
        0x08000d4c:    f002fc12    ....    BL       radar_frame_start ; 0x8003574
        0x08000d50:    8838        8.      LDRH     r0,[r7,#0]
        0x08000d52:    2800        .(      CMP      r0,#0
        0x08000d54:    d101        ..      BNE      0x8000d5a ; dc_cal + 90
        0x08000d56:    bf00        ..      NOP      
        0x08000d58:    e7fa        ..      B        0x8000d50 ; dc_cal + 80
        0x08000d5a:    b2f0        ..      UXTB     r0,r6
        0x08000d5c:    0846        F.      LSRS     r6,r0,#1
        0x08000d5e:    f002ffab    ....    BL       radar_rf_pwr_off ; 0x8003cb8
        0x08000d62:    f003fce3    ....    BL       $Ven$TT$L$$critical_section_start ; 0x800472c
        0x08000d66:    8838        8.      LDRH     r0,[r7,#0]
        0x08000d68:    2801        .(      CMP      r0,#1
        0x08000d6a:    d002        ..      BEQ      0x8000d72 ; dc_cal + 114
        0x08000d6c:    8838        8.      LDRH     r0,[r7,#0]
        0x08000d6e:    2802        .(      CMP      r0,#2
        0x08000d70:    d13b        ;.      BNE      0x8000dea ; dc_cal + 234
        0x08000d72:    9602        ..      STR      r6,[sp,#8]
        0x08000d74:    9503        ..      STR      r5,[sp,#0xc]
        0x08000d76:    2600        .&      MOVS     r6,#0
        0x08000d78:    803e        >.      STRH     r6,[r7,#0]
        0x08000d7a:    4888        .H      LDR      r0,[pc,#544] ; [0x8000f9c] = 0x200018dc
        0x08000d7c:    6805        .h      LDR      r5,[r0,#0]
        0x08000d7e:    f003fcdb    ....    BL       $Ven$TT$L$$critical_section_end ; 0x8004738
        0x08000d82:    2d00        .-      CMP      r5,#0
        0x08000d84:    d02c        ,.      BEQ      0x8000de0 ; dc_cal + 224
        0x08000d86:    960a        ..      STR      r6,[sp,#0x28]
        0x08000d88:    488c        .H      LDR      r0,[pc,#560] ; [0x8000fbc] = 0x200018d8
        0x08000d8a:    6800        .h      LDR      r0,[r0,#0]
        0x08000d8c:    9001        ..      STR      r0,[sp,#4]
        0x08000d8e:    0840        @.      LSRS     r0,r0,#1
        0x08000d90:    d009        ..      BEQ      0x8000da6 ; dc_cal + 166
        0x08000d92:    4629        )F      MOV      r1,r5
        0x08000d94:    880b        ..      LDRH     r3,[r1,#0]
        0x08000d96:    b21b        ..      SXTH     r3,r3
        0x08000d98:    9a0a        ..      LDR      r2,[sp,#0x28]
        0x08000d9a:    18d2        ..      ADDS     r2,r2,r3
        0x08000d9c:    920a        ..      STR      r2,[sp,#0x28]
        0x08000d9e:    1d09        ..      ADDS     r1,r1,#4
        0x08000da0:    1cb6        ..      ADDS     r6,r6,#2
        0x08000da2:    4286        .B      CMP      r6,r0
        0x08000da4:    d3f6        ..      BCC      0x8000d94 ; dc_cal + 148
        0x08000da6:    990a        ..      LDR      r1,[sp,#0x28]
        0x08000da8:    2200        ."      MOVS     r2,#0
        0x08000daa:    9200        ..      STR      r2,[sp,#0]
        0x08000dac:    920a        ..      STR      r2,[sp,#0x28]
        0x08000dae:    9a01        ..      LDR      r2,[sp,#4]
        0x08000db0:    2a04        .*      CMP      r2,#4
        0x08000db2:    d30a        ..      BCC      0x8000dca ; dc_cal + 202
        0x08000db4:    1caa        ..      ADDS     r2,r5,#2
        0x08000db6:    2301        .#      MOVS     r3,#1
        0x08000db8:    8815        ..      LDRH     r5,[r2,#0]
        0x08000dba:    b22d        -.      SXTH     r5,r5
        0x08000dbc:    9e0a        ..      LDR      r6,[sp,#0x28]
        0x08000dbe:    1975        u.      ADDS     r5,r6,r5
        0x08000dc0:    950a        ..      STR      r5,[sp,#0x28]
        0x08000dc2:    1d12        ..      ADDS     r2,r2,#4
        0x08000dc4:    1c9b        ..      ADDS     r3,r3,#2
        0x08000dc6:    4283        .B      CMP      r3,r0
        0x08000dc8:    d3f6        ..      BCC      0x8000db8 ; dc_cal + 184
        0x08000dca:    980a        ..      LDR      r0,[sp,#0x28]
        0x08000dcc:    9d03        ..      LDR      r5,[sp,#0xc]
        0x08000dce:    1e6a        j.      SUBS     r2,r5,#1
        0x08000dd0:    b2d2        ..      UXTB     r2,r2
        0x08000dd2:    2a3d        =*      CMP      r2,#0x3d
        0x08000dd4:    d80e        ..      BHI      0x8000df4 ; dc_cal + 244
        0x08000dd6:    2900        .)      CMP      r1,#0
        0x08000dd8:    d40f        ..      BMI      0x8000dfa ; dc_cal + 250
        0x08000dda:    9e02        ..      LDR      r6,[sp,#8]
        0x08000ddc:    43f1        .C      MVNS     r1,r6
        0x08000dde:    e00e        ..      B        0x8000dfe ; dc_cal + 254
        0x08000de0:    9a05        ..      LDR      r2,[sp,#0x14]
        0x08000de2:    9904        ..      LDR      r1,[sp,#0x10]
        0x08000de4:    9d03        ..      LDR      r5,[sp,#0xc]
        0x08000de6:    9e02        ..      LDR      r6,[sp,#8]
        0x08000de8:    e018        ..      B        0x8000e1c ; dc_cal + 284
        0x08000dea:    803c        <.      STRH     r4,[r7,#0]
        0x08000dec:    f003fca4    ....    BL       $Ven$TT$L$$critical_section_end ; 0x8004738
        0x08000df0:    9a05        ..      LDR      r2,[sp,#0x14]
        0x08000df2:    e00e        ..      B        0x8000e12 ; dc_cal + 274
        0x08000df4:    9a05        ..      LDR      r2,[sp,#0x14]
        0x08000df6:    9e02        ..      LDR      r6,[sp,#8]
        0x08000df8:    e003        ..      B        0x8000e02 ; dc_cal + 258
        0x08000dfa:    9e02        ..      LDR      r6,[sp,#8]
        0x08000dfc:    1c71        q.      ADDS     r1,r6,#1
        0x08000dfe:    9a05        ..      LDR      r2,[sp,#0x14]
        0x08000e00:    194d        M.      ADDS     r5,r1,r5
        0x08000e02:    1e51        Q.      SUBS     r1,r2,#1
        0x08000e04:    b2c9        ..      UXTB     r1,r1
        0x08000e06:    293d        =)      CMP      r1,#0x3d
        0x08000e08:    d803        ..      BHI      0x8000e12 ; dc_cal + 274
        0x08000e0a:    2800        .(      CMP      r0,#0
        0x08000e0c:    d403        ..      BMI      0x8000e16 ; dc_cal + 278
        0x08000e0e:    43f0        .C      MVNS     r0,r6
        0x08000e10:    e002        ..      B        0x8000e18 ; dc_cal + 280
        0x08000e12:    9904        ..      LDR      r1,[sp,#0x10]
        0x08000e14:    e002        ..      B        0x8000e1c ; dc_cal + 284
        0x08000e16:    1c70        p.      ADDS     r0,r6,#1
        0x08000e18:    9904        ..      LDR      r1,[sp,#0x10]
        0x08000e1a:    1882        ..      ADDS     r2,r0,r2
        0x08000e1c:    1e49        I.      SUBS     r1,r1,#1
        0x08000e1e:    0608        ..      LSLS     r0,r1,#24
        0x08000e20:    d000        ..      BEQ      0x8000e24 ; dc_cal + 292
        0x08000e22:    e77b        {.      B        0x8000d1c ; dc_cal + 28
        0x08000e24:    b2e8        ..      UXTB     r0,r5
        0x08000e26:    b2d1        ..      UXTB     r1,r2
        0x08000e28:    f002fa2c    ..,.    BL       radar_dcoc_set ; 0x8003284
        0x08000e2c:    a906        ..      ADD      r1,sp,#0x18
        0x08000e2e:    4620         F      MOV      r0,r4
        0x08000e30:    f001fa70    ..p.    BL       hal_fft_set_config ; 0x8002314
        0x08000e34:    4d5b        [M      LDR      r5,[pc,#364] ; [0x8000fa4] = 0x20001a50
        0x08000e36:    cd02        ..      LDM      r5!,{r1}
        0x08000e38:    b2e0        ..      UXTB     r0,r4
        0x08000e3a:    f000fcf7    ....    BL       fft_adc_rdat_reg_set ; 0x800182c
        0x08000e3e:    1c64        d.      ADDS     r4,r4,#1
        0x08000e40:    2c03        .,      CMP      r4,#3
        0x08000e42:    d1f8        ..      BNE      0x8000e36 ; dc_cal + 310
        0x08000e44:    2400        .$      MOVS     r4,#0
        0x08000e46:    4d58        XM      LDR      r5,[pc,#352] ; [0x8000fa8] = 0x200018e4
        0x08000e48:    cd02        ..      LDM      r5!,{r1}
        0x08000e4a:    b2e0        ..      UXTB     r0,r4
        0x08000e4c:    f002f97e    ..~.    BL       radar_chirp_num_set ; 0x800314c
        0x08000e50:    1c64        d.      ADDS     r4,r4,#1
        0x08000e52:    2c08        .,      CMP      r4,#8
        0x08000e54:    d1f8        ..      BNE      0x8000e48 ; dc_cal + 328
        0x08000e56:    2400        .$      MOVS     r4,#0
        0x08000e58:    4d54        TM      LDR      r5,[pc,#336] ; [0x8000fac] = 0x20001a80
        0x08000e5a:    cd02        ..      LDM      r5!,{r1}
        0x08000e5c:    b2e0        ..      UXTB     r0,r4
        0x08000e5e:    f003f8fd    ....    BL       radar_tx_bpm_ctrl_set ; 0x800405c
        0x08000e62:    1c64        d.      ADDS     r4,r4,#1
        0x08000e64:    2c08        .,      CMP      r4,#8
        0x08000e66:    d1f8        ..      BNE      0x8000e5a ; dc_cal + 346
        0x08000e68:    2400        .$      MOVS     r4,#0
        0x08000e6a:    4d51        QM      LDR      r5,[pc,#324] ; [0x8000fb0] = 0x20001a60
        0x08000e6c:    cd02        ..      LDM      r5!,{r1}
        0x08000e6e:    b2e0        ..      UXTB     r0,r4
        0x08000e70:    f003f8d8    ....    BL       radar_subframe_repeat_times_set ; 0x8004024
        0x08000e74:    1c64        d.      ADDS     r4,r4,#1
        0x08000e76:    2c08        .,      CMP      r4,#8
        0x08000e78:    d1f8        ..      BNE      0x8000e6c ; dc_cal + 364
        0x08000e7a:    484e        NH      LDR      r0,[pc,#312] ; [0x8000fb4] = 0x20001a5c
        0x08000e7c:    7800        .x      LDRB     r0,[r0,#0]
        0x08000e7e:    f003f875    ..u.    BL       radar_subframe_num_set ; 0x8003f6c
        0x08000e82:    484d        MH      LDR      r0,[pc,#308] ; [0x8000fb8] = 0x20001910
        0x08000e84:    6800        .h      LDR      r0,[r0,#0]
        0x08000e86:    f002fb67    ..g.    BL       radar_frame_repeat_times_set ; 0x8003558
        0x08000e8a:    4842        BH      LDR      r0,[pc,#264] ; [0x8000f94] = 0x20001a4e
        0x08000e8c:    7800        .x      LDRB     r0,[r0,#0]
        0x08000e8e:    2801        .(      CMP      r0,#1
        0x08000e90:    d001        ..      BEQ      0x8000e96 ; dc_cal + 406
        0x08000e92:    f003f807    ....    BL       radar_rx_mxbuf_on ; 0x8003ea4
        0x08000e96:    4842        BH      LDR      r0,[pc,#264] ; [0x8000fa0] = 0x20001a4f
        0x08000e98:    7800        .x      LDRB     r0,[r0,#0]
        0x08000e9a:    2801        .(      CMP      r0,#1
        0x08000e9c:    d001        ..      BEQ      0x8000ea2 ; dc_cal + 418
        0x08000e9e:    f003f90f    ....    BL       radar_tx_pa_on ; 0x80040c0
        0x08000ea2:    9800        ..      LDR      r0,[sp,#0]
        0x08000ea4:    b2c0        ..      UXTB     r0,r0
        0x08000ea6:    b00b        ..      ADD      sp,sp,#0x2c
        0x08000ea8:    bdf0        ..      POP      {r4-r7,pc}
        0x08000eaa:    46c0        .F      MOV      r8,r8
    $d.7
    __arm_cp.3_3
        0x08000eac:    20001908    ...     DCD    536877320
    $t.0
    dc_cal_init
        0x08000eb0:    b570        p.      PUSH     {r4-r6,lr}
        0x08000eb2:    b084        ..      SUB      sp,sp,#0x10
        0x08000eb4:    7841        Ax      LDRB     r1,[r0,#1]
        0x08000eb6:    4a37        7J      LDR      r2,[pc,#220] ; [0x8000f94] = 0x20001a4e
        0x08000eb8:    7011        .p      STRB     r1,[r2,#0]
        0x08000eba:    6841        Ah      LDR      r1,[r0,#4]
        0x08000ebc:    6882        .h      LDR      r2,[r0,#8]
        0x08000ebe:    4b36        6K      LDR      r3,[pc,#216] ; [0x8000f98] = 0x2000190c
        0x08000ec0:    601a        .`      STR      r2,[r3,#0]
        0x08000ec2:    4c36        6L      LDR      r4,[pc,#216] ; [0x8000f9c] = 0x200018dc
        0x08000ec4:    6021        !`      STR      r1,[r4,#0]
        0x08000ec6:    7800        .x      LDRB     r0,[r0,#0]
        0x08000ec8:    4935        5I      LDR      r1,[pc,#212] ; [0x8000fa0] = 0x20001a4f
        0x08000eca:    7008        .p      STRB     r0,[r1,#0]
        0x08000ecc:    2500        .%      MOVS     r5,#0
        0x08000ece:    4e35        5N      LDR      r6,[pc,#212] ; [0x8000fa4] = 0x20001a50
        0x08000ed0:    b2e8        ..      UXTB     r0,r5
        0x08000ed2:    f000fca5    ....    BL       fft_adc_rdat_reg_get ; 0x8001820
        0x08000ed6:    c601        ..      STM      r6!,{r0}
        0x08000ed8:    1c6d        m.      ADDS     r5,r5,#1
        0x08000eda:    2d03        .-      CMP      r5,#3
        0x08000edc:    d1f8        ..      BNE      0x8000ed0 ; dc_cal_init + 32
        0x08000ede:    2500        .%      MOVS     r5,#0
        0x08000ee0:    4e31        1N      LDR      r6,[pc,#196] ; [0x8000fa8] = 0x200018e4
        0x08000ee2:    b2e8        ..      UXTB     r0,r5
        0x08000ee4:    f002f92c    ..,.    BL       radar_chirp_num_get ; 0x8003140
        0x08000ee8:    c601        ..      STM      r6!,{r0}
        0x08000eea:    1c6d        m.      ADDS     r5,r5,#1
        0x08000eec:    2d08        .-      CMP      r5,#8
        0x08000eee:    d1f8        ..      BNE      0x8000ee2 ; dc_cal_init + 50
        0x08000ef0:    2500        .%      MOVS     r5,#0
        0x08000ef2:    4e2e        .N      LDR      r6,[pc,#184] ; [0x8000fac] = 0x20001a80
        0x08000ef4:    b2e8        ..      UXTB     r0,r5
        0x08000ef6:    f003f8ab    ....    BL       radar_tx_bpm_ctrl_get ; 0x8004050
        0x08000efa:    c601        ..      STM      r6!,{r0}
        0x08000efc:    1c6d        m.      ADDS     r5,r5,#1
        0x08000efe:    2d08        .-      CMP      r5,#8
        0x08000f00:    d1f8        ..      BNE      0x8000ef4 ; dc_cal_init + 68
        0x08000f02:    2500        .%      MOVS     r5,#0
        0x08000f04:    4e2a        *N      LDR      r6,[pc,#168] ; [0x8000fb0] = 0x20001a60
        0x08000f06:    b2e8        ..      UXTB     r0,r5
        0x08000f08:    f003f884    ....    BL       radar_subframe_repeat_times_get ; 0x8004014
        0x08000f0c:    c601        ..      STM      r6!,{r0}
        0x08000f0e:    1c6d        m.      ADDS     r5,r5,#1
        0x08000f10:    2d08        .-      CMP      r5,#8
        0x08000f12:    d1f8        ..      BNE      0x8000f06 ; dc_cal_init + 86
        0x08000f14:    f003f824    ..$.    BL       radar_subframe_num_get ; 0x8003f60
        0x08000f18:    4926        &I      LDR      r1,[pc,#152] ; [0x8000fb4] = 0x20001a5c
        0x08000f1a:    7008        .p      STRB     r0,[r1,#0]
        0x08000f1c:    f002fb16    ....    BL       radar_frame_repeat_times_get ; 0x800354c
        0x08000f20:    4925        %I      LDR      r1,[pc,#148] ; [0x8000fb8] = 0x20001910
        0x08000f22:    6008        .`      STR      r0,[r1,#0]
        0x08000f24:    f002fa70    ..p.    BL       radar_filter_chirp_size_get ; 0x8003408
        0x08000f28:    4669        iF      MOV      r1,sp
        0x08000f2a:    2201        ."      MOVS     r2,#1
        0x08000f2c:    804a        J.      STRH     r2,[r1,#2]
        0x08000f2e:    0082        ..      LSLS     r2,r0,#2
        0x08000f30:    4b22        "K      LDR      r3,[pc,#136] ; [0x8000fbc] = 0x200018d8
        0x08000f32:    601a        .`      STR      r2,[r3,#0]
        0x08000f34:    00c0        ..      LSLS     r0,r0,#3
        0x08000f36:    1cc0        ..      ADDS     r0,r0,#3
        0x08000f38:    8008        ..      STRH     r0,[r1,#0]
        0x08000f3a:    4821        !H      LDR      r0,[pc,#132] ; [0x8000fc0] = 0x8000901
        0x08000f3c:    9003        ..      STR      r0,[sp,#0xc]
        0x08000f3e:    4821        !H      LDR      r0,[pc,#132] ; [0x8000fc4] = 0x8000909
        0x08000f40:    9002        ..      STR      r0,[sp,#8]
        0x08000f42:    6820         h      LDR      r0,[r4,#0]
        0x08000f44:    9001        ..      STR      r0,[sp,#4]
        0x08000f46:    2400        .$      MOVS     r4,#0
        0x08000f48:    4620         F      MOV      r0,r4
        0x08000f4a:    f001f9e3    ....    BL       hal_fft_set_config ; 0x8002314
        0x08000f4e:    b2e5        ..      UXTB     r5,r4
        0x08000f50:    2101        .!      MOVS     r1,#1
        0x08000f52:    4628        (F      MOV      r0,r5
        0x08000f54:    f002f8fa    ....    BL       radar_chirp_num_set ; 0x800314c
        0x08000f58:    1c64        d.      ADDS     r4,r4,#1
        0x08000f5a:    2d07        .-      CMP      r5,#7
        0x08000f5c:    d3f7        ..      BCC      0x8000f4e ; dc_cal_init + 158
        0x08000f5e:    2500        .%      MOVS     r5,#0
        0x08000f60:    b2ec        ..      UXTB     r4,r5
        0x08000f62:    2102        .!      MOVS     r1,#2
        0x08000f64:    4620         F      MOV      r0,r4
        0x08000f66:    f003f879    ..y.    BL       radar_tx_bpm_ctrl_set ; 0x800405c
        0x08000f6a:    1c6d        m.      ADDS     r5,r5,#1
        0x08000f6c:    2c07        .,      CMP      r4,#7
        0x08000f6e:    d3f7        ..      BCC      0x8000f60 ; dc_cal_init + 176
        0x08000f70:    2500        .%      MOVS     r5,#0
        0x08000f72:    b2ec        ..      UXTB     r4,r5
        0x08000f74:    2101        .!      MOVS     r1,#1
        0x08000f76:    4620         F      MOV      r0,r4
        0x08000f78:    f003f854    ..T.    BL       radar_subframe_repeat_times_set ; 0x8004024
        0x08000f7c:    1c6d        m.      ADDS     r5,r5,#1
        0x08000f7e:    2c07        .,      CMP      r4,#7
        0x08000f80:    d3f7        ..      BCC      0x8000f72 ; dc_cal_init + 194
        0x08000f82:    2401        .$      MOVS     r4,#1
        0x08000f84:    4620         F      MOV      r0,r4
        0x08000f86:    f002fff1    ....    BL       radar_subframe_num_set ; 0x8003f6c
        0x08000f8a:    4620         F      MOV      r0,r4
        0x08000f8c:    f002fae4    ....    BL       radar_frame_repeat_times_set ; 0x8003558
        0x08000f90:    b004        ..      ADD      sp,sp,#0x10
        0x08000f92:    bd70        p.      POP      {r4-r6,pc}
    $d.1
    __arm_cp.0_0
        0x08000f94:    20001a4e    N..     DCD    536877646
    __arm_cp.0_1
        0x08000f98:    2000190c    ...     DCD    536877324
    __arm_cp.0_2
        0x08000f9c:    200018dc    ...     DCD    536877276
    __arm_cp.0_3
        0x08000fa0:    20001a4f    O..     DCD    536877647
    __arm_cp.0_4
        0x08000fa4:    20001a50    P..     DCD    536877648
    __arm_cp.0_5
        0x08000fa8:    200018e4    ...     DCD    536877284
    __arm_cp.0_6
        0x08000fac:    20001a80    ...     DCD    536877696
    __arm_cp.0_7
        0x08000fb0:    20001a60    `..     DCD    536877664
    __arm_cp.0_8
        0x08000fb4:    20001a5c    \..     DCD    536877660
    __arm_cp.0_9
        0x08000fb8:    20001910    ...     DCD    536877328
    __arm_cp.0_10
        0x08000fbc:    200018d8    ...     DCD    536877272
    __arm_cp.0_11
        0x08000fc0:    08000901    ....    DCD    134220033
    __arm_cp.0_12
        0x08000fc4:    08000909    ....    DCD    134220041
    $t.79
    dcdc_vout_increase
        0x08000fc8:    4803        .H      LDR      r0,[pc,#12] ; [0x8000fd8] = 0x40103456
        0x08000fca:    7801        .x      LDRB     r1,[r0,#0]
        0x08000fcc:    22f0        ."      MOVS     r2,#0xf0
        0x08000fce:    400a        .@      ANDS     r2,r2,r1
        0x08000fd0:    320a        .2      ADDS     r2,r2,#0xa
        0x08000fd2:    7002        .p      STRB     r2,[r0,#0]
        0x08000fd4:    4770        pG      BX       lr
        0x08000fd6:    46c0        .F      MOV      r8,r8
    $d.80
    __arm_cp.40_0
        0x08000fd8:    40103456    V4.@    DCD    1074803798
    $t
    delay_us
        0x08000fdc:    b580        ..      PUSH     {r7,lr}
        0x08000fde:    f001f949    ..I.    BL       hal_dualtimer_delay_us ; 0x8002274
        0x08000fe2:    bd80        ..      POP      {r7,pc}
    $t.20
    dma_clear_block_done_flag
        0x08000fe4:    0049        I.      LSLS     r1,r1,#1
        0x08000fe6:    4ad8        .J      LDR      r2,[pc,#864] ; [0x8001348] = 0x8004938
        0x08000fe8:    5a51        QZ      LDRH     r1,[r2,r1]
        0x08000fea:    1808        ..      ADDS     r0,r1,r0
        0x08000fec:    69c1        .i      LDR      r1,[r0,#0x1c]
        0x08000fee:    6982        .i      LDR      r2,[r0,#0x18]
        0x08000ff0:    6182        .a      STR      r2,[r0,#0x18]
        0x08000ff2:    2201        ."      MOVS     r2,#1
        0x08000ff4:    0312        ..      LSLS     r2,r2,#12
        0x08000ff6:    4391        .C      BICS     r1,r1,r2
        0x08000ff8:    61c1        .a      STR      r1,[r0,#0x1c]
        0x08000ffa:    4770        pG      BX       lr
    dma_clear_it_block
        0x08000ffc:    4a4e        NJ      LDR      r2,[pc,#312] ; [0x8001138] = 0x8004924
        0x08000ffe:    5c51        Q\      LDRB     r1,[r2,r1]
        0x08001000:    220d        ."      MOVS     r2,#0xd
        0x08001002:    0192        ..      LSLS     r2,r2,#6
        0x08001004:    5081        .P      STR      r1,[r0,r2]
        0x08001006:    1880        ..      ADDS     r0,r0,r2
        0x08001008:    2100        .!      MOVS     r1,#0
        0x0800100a:    6041        A`      STR      r1,[r0,#4]
        0x0800100c:    4770        pG      BX       lr
        0x0800100e:    46c0        .F      MOV      r8,r8
    dma_clear_it_dst_tran
        0x08001010:    4a49        IJ      LDR      r2,[pc,#292] ; [0x8001138] = 0x8004924
        0x08001012:    5c51        Q\      LDRB     r1,[r2,r1]
        0x08001014:    2235        5"      MOVS     r2,#0x35
        0x08001016:    0112        ..      LSLS     r2,r2,#4
        0x08001018:    5081        .P      STR      r1,[r0,r2]
        0x0800101a:    1880        ..      ADDS     r0,r0,r2
        0x0800101c:    2100        .!      MOVS     r1,#0
        0x0800101e:    6041        A`      STR      r1,[r0,#4]
        0x08001020:    4770        pG      BX       lr
        0x08001022:    46c0        .F      MOV      r8,r8
    dma_clear_it_error
        0x08001024:    4a44        DJ      LDR      r2,[pc,#272] ; [0x8001138] = 0x8004924
        0x08001026:    5c51        Q\      LDRB     r1,[r2,r1]
        0x08001028:    226b        k"      MOVS     r2,#0x6b
        0x0800102a:    00d2        ..      LSLS     r2,r2,#3
        0x0800102c:    5081        .P      STR      r1,[r0,r2]
        0x0800102e:    1880        ..      ADDS     r0,r0,r2
        0x08001030:    2100        .!      MOVS     r1,#0
        0x08001032:    6041        A`      STR      r1,[r0,#4]
        0x08001034:    4770        pG      BX       lr
        0x08001036:    46c0        .F      MOV      r8,r8
    dma_clear_it_src_tran
        0x08001038:    4a3f        ?J      LDR      r2,[pc,#252] ; [0x8001138] = 0x8004924
        0x0800103a:    5c51        Q\      LDRB     r1,[r2,r1]
        0x0800103c:    2269        i"      MOVS     r2,#0x69
        0x0800103e:    00d2        ..      LSLS     r2,r2,#3
        0x08001040:    5081        .P      STR      r1,[r0,r2]
        0x08001042:    1880        ..      ADDS     r0,r0,r2
        0x08001044:    2100        .!      MOVS     r1,#0
        0x08001046:    6041        A`      STR      r1,[r0,#4]
        0x08001048:    4770        pG      BX       lr
        0x0800104a:    46c0        .F      MOV      r8,r8
    dma_clear_it_tfr
        0x0800104c:    4a3a        :J      LDR      r2,[pc,#232] ; [0x8001138] = 0x8004924
        0x0800104e:    5c51        Q\      LDRB     r1,[r2,r1]
        0x08001050:    2267        g"      MOVS     r2,#0x67
        0x08001052:    00d2        ..      LSLS     r2,r2,#3
        0x08001054:    5081        .P      STR      r1,[r0,r2]
        0x08001056:    1880        ..      ADDS     r0,r0,r2
        0x08001058:    2100        .!      MOVS     r1,#0
        0x0800105a:    6041        A`      STR      r1,[r0,#4]
        0x0800105c:    4770        pG      BX       lr
        0x0800105e:    46c0        .F      MOV      r8,r8
    dma_disable_channel
        0x08001060:    4a35        5J      LDR      r2,[pc,#212] ; [0x8001138] = 0x8004924
        0x08001062:    5c51        Q\      LDRB     r1,[r2,r1]
        0x08001064:    0209        ..      LSLS     r1,r1,#8
        0x08001066:    221d        ."      MOVS     r2,#0x1d
        0x08001068:    0152        R.      LSLS     r2,r2,#5
        0x0800106a:    5081        .P      STR      r1,[r0,r2]
        0x0800106c:    1880        ..      ADDS     r0,r0,r2
        0x0800106e:    2100        .!      MOVS     r1,#0
        0x08001070:    6041        A`      STR      r1,[r0,#4]
        0x08001072:    4770        pG      BX       lr
    dma_disable_it_block
        0x08001074:    4a30        0J      LDR      r2,[pc,#192] ; [0x8001138] = 0x8004924
        0x08001076:    5c51        Q\      LDRB     r1,[r2,r1]
        0x08001078:    0209        ..      LSLS     r1,r1,#8
        0x0800107a:    2263        c"      MOVS     r2,#0x63
        0x0800107c:    00d2        ..      LSLS     r2,r2,#3
        0x0800107e:    5081        .P      STR      r1,[r0,r2]
        0x08001080:    1880        ..      ADDS     r0,r0,r2
        0x08001082:    2100        .!      MOVS     r1,#0
        0x08001084:    6041        A`      STR      r1,[r0,#4]
        0x08001086:    4770        pG      BX       lr
    dma_disable_it_dst_tran
        0x08001088:    4a2b        +J      LDR      r2,[pc,#172] ; [0x8001138] = 0x8004924
        0x0800108a:    5c51        Q\      LDRB     r1,[r2,r1]
        0x0800108c:    0209        ..      LSLS     r1,r1,#8
        0x0800108e:    2265        e"      MOVS     r2,#0x65
        0x08001090:    00d2        ..      LSLS     r2,r2,#3
        0x08001092:    5081        .P      STR      r1,[r0,r2]
        0x08001094:    1880        ..      ADDS     r0,r0,r2
        0x08001096:    2100        .!      MOVS     r1,#0
        0x08001098:    6041        A`      STR      r1,[r0,#4]
        0x0800109a:    4770        pG      BX       lr
    dma_disable_it_error
        0x0800109c:    4a26        &J      LDR      r2,[pc,#152] ; [0x8001138] = 0x8004924
        0x0800109e:    5c51        Q\      LDRB     r1,[r2,r1]
        0x080010a0:    0209        ..      LSLS     r1,r1,#8
        0x080010a2:    2233        3"      MOVS     r2,#0x33
        0x080010a4:    0112        ..      LSLS     r2,r2,#4
        0x080010a6:    5081        .P      STR      r1,[r0,r2]
        0x080010a8:    1880        ..      ADDS     r0,r0,r2
        0x080010aa:    2100        .!      MOVS     r1,#0
        0x080010ac:    6041        A`      STR      r1,[r0,#4]
        0x080010ae:    4770        pG      BX       lr
    dma_disable_it_src_tran
        0x080010b0:    4a21        !J      LDR      r2,[pc,#132] ; [0x8001138] = 0x8004924
        0x080010b2:    5c51        Q\      LDRB     r1,[r2,r1]
        0x080010b4:    0209        ..      LSLS     r1,r1,#8
        0x080010b6:    2219        ."      MOVS     r2,#0x19
        0x080010b8:    0152        R.      LSLS     r2,r2,#5
        0x080010ba:    5081        .P      STR      r1,[r0,r2]
        0x080010bc:    1880        ..      ADDS     r0,r0,r2
        0x080010be:    2100        .!      MOVS     r1,#0
        0x080010c0:    6041        A`      STR      r1,[r0,#4]
        0x080010c2:    4770        pG      BX       lr
    dma_disable_it_tfr
        0x080010c4:    4a1c        .J      LDR      r2,[pc,#112] ; [0x8001138] = 0x8004924
        0x080010c6:    5c51        Q\      LDRB     r1,[r2,r1]
        0x080010c8:    0209        ..      LSLS     r1,r1,#8
        0x080010ca:    2231        1"      MOVS     r2,#0x31
        0x080010cc:    0112        ..      LSLS     r2,r2,#4
        0x080010ce:    5081        .P      STR      r1,[r0,r2]
        0x080010d0:    1880        ..      ADDS     r0,r0,r2
        0x080010d2:    2100        .!      MOVS     r1,#0
        0x080010d4:    6041        A`      STR      r1,[r0,#4]
        0x080010d6:    4770        pG      BX       lr
    dma_enable_channel
        0x080010d8:    4a17        .J      LDR      r2,[pc,#92] ; [0x8001138] = 0x8004924
        0x080010da:    5c51        Q\      LDRB     r1,[r2,r1]
        0x080010dc:    020a        ..      LSLS     r2,r1,#8
        0x080010de:    1851        Q.      ADDS     r1,r2,r1
        0x080010e0:    221d        ."      MOVS     r2,#0x1d
        0x080010e2:    0152        R.      LSLS     r2,r2,#5
        0x080010e4:    5081        .P      STR      r1,[r0,r2]
        0x080010e6:    1880        ..      ADDS     r0,r0,r2
        0x080010e8:    2100        .!      MOVS     r1,#0
        0x080010ea:    6041        A`      STR      r1,[r0,#4]
        0x080010ec:    4770        pG      BX       lr
        0x080010ee:    46c0        .F      MOV      r8,r8
    dma_enable_global
        0x080010f0:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x080010f2:    2173        s!      MOVS     r1,#0x73
        0x080010f4:    00c9        ..      LSLS     r1,r1,#3
        0x080010f6:    1842        B.      ADDS     r2,r0,r1
        0x080010f8:    6853        Sh      LDR      r3,[r2,#4]
        0x080010fa:    5844        DX      LDR      r4,[r0,r1]
        0x080010fc:    2501        .%      MOVS     r5,#1
        0x080010fe:    4325        %C      ORRS     r5,r5,r4
        0x08001100:    5045        EP      STR      r5,[r0,r1]
        0x08001102:    6053        S`      STR      r3,[r2,#4]
        0x08001104:    bdb0        ..      POP      {r4,r5,r7,pc}
        0x08001106:    0000        ..      MOVS     r0,r0
    dma_get_raw_tfr
        0x08001108:    220b        ."      MOVS     r2,#0xb
        0x0800110a:    0192        ..      LSLS     r2,r2,#6
        0x0800110c:    1883        ..      ADDS     r3,r0,r2
        0x0800110e:    685b        [h      LDR      r3,[r3,#4]
        0x08001110:    4b09        .K      LDR      r3,[pc,#36] ; [0x8001138] = 0x8004924
        0x08001112:    5c59        Y\      LDRB     r1,[r3,r1]
        0x08001114:    5880        .X      LDR      r0,[r0,r2]
        0x08001116:    4008        .@      ANDS     r0,r0,r1
        0x08001118:    1e41        A.      SUBS     r1,r0,#1
        0x0800111a:    4188        .A      SBCS     r0,r0,r1
        0x0800111c:    4770        pG      BX       lr
        0x0800111e:    46c0        .F      MOV      r8,r8
    dma_is_active_channel
        0x08001120:    221d        ."      MOVS     r2,#0x1d
        0x08001122:    0152        R.      LSLS     r2,r2,#5
        0x08001124:    1883        ..      ADDS     r3,r0,r2
        0x08001126:    685b        [h      LDR      r3,[r3,#4]
        0x08001128:    4b03        .K      LDR      r3,[pc,#12] ; [0x8001138] = 0x8004924
        0x0800112a:    5c59        Y\      LDRB     r1,[r3,r1]
        0x0800112c:    5880        .X      LDR      r0,[r0,r2]
        0x0800112e:    4008        .@      ANDS     r0,r0,r1
        0x08001130:    1e41        A.      SUBS     r1,r0,#1
        0x08001132:    4188        .A      SBCS     r0,r0,r1
        0x08001134:    4770        pG      BX       lr
        0x08001136:    46c0        .F      MOV      r8,r8
    $d.255
    __arm_cp.129_0
        0x08001138:    08004924    $I..    DCD    134236452
    $t.24
    dma_set_block_transfer_size
        0x0800113c:    0049        I.      LSLS     r1,r1,#1
        0x0800113e:    4bde        .K      LDR      r3,[pc,#888] ; [0x80014b8] = 0x8004938
        0x08001140:    5a59        YZ      LDRH     r1,[r3,r1]
        0x08001142:    1808        ..      ADDS     r0,r1,r0
        0x08001144:    69c1        .i      LDR      r1,[r0,#0x1c]
        0x08001146:    6983        .i      LDR      r3,[r0,#0x18]
        0x08001148:    6183        .a      STR      r3,[r0,#0x18]
        0x0800114a:    4b03        .K      LDR      r3,[pc,#12] ; [0x8001158] = 0xfff
        0x0800114c:    4013        .@      ANDS     r3,r3,r2
        0x0800114e:    4a03        .J      LDR      r2,[pc,#12] ; [0x800115c] = 0xfffff000
        0x08001150:    400a        .@      ANDS     r2,r2,r1
        0x08001152:    18d1        ..      ADDS     r1,r2,r3
        0x08001154:    61c1        .a      STR      r1,[r0,#0x1c]
        0x08001156:    4770        pG      BX       lr
    $d.25
    __arm_cp.12_1
        0x08001158:    00000fff    ....    DCD    4095
    __arm_cp.12_2
        0x0800115c:    fffff000    ....    DCD    4294963200
    $t.170
    dma_set_channel_priority
        0x08001160:    0049        I.      LSLS     r1,r1,#1
        0x08001162:    4bde        .K      LDR      r3,[pc,#888] ; [0x80014dc] = 0x8004938
        0x08001164:    5a59        YZ      LDRH     r1,[r3,r1]
        0x08001166:    1808        ..      ADDS     r0,r1,r0
        0x08001168:    6c01        .l      LDR      r1,[r0,#0x40]
        0x0800116a:    6c43        Cl      LDR      r3,[r0,#0x44]
        0x0800116c:    6443        Cd      STR      r3,[r0,#0x44]
        0x0800116e:    23e0        .#      MOVS     r3,#0xe0
        0x08001170:    4399        .C      BICS     r1,r1,r3
        0x08001172:    0752        R.      LSLS     r2,r2,#29
        0x08001174:    0e12        ..      LSRS     r2,r2,#24
        0x08001176:    1889        ..      ADDS     r1,r1,r2
        0x08001178:    6401        .d      STR      r1,[r0,#0x40]
        0x0800117a:    4770        pG      BX       lr
    dma_set_dst_addr
        0x0800117c:    0049        I.      LSLS     r1,r1,#1
        0x0800117e:    4be0        .K      LDR      r3,[pc,#896] ; [0x8001500] = 0x8004938
        0x08001180:    5a59        YZ      LDRH     r1,[r3,r1]
        0x08001182:    1808        ..      ADDS     r0,r1,r0
        0x08001184:    6881        .h      LDR      r1,[r0,#8]
        0x08001186:    68c1        .h      LDR      r1,[r0,#0xc]
        0x08001188:    60c1        .`      STR      r1,[r0,#0xc]
        0x0800118a:    6082        .`      STR      r2,[r0,#8]
        0x0800118c:    4770        pG      BX       lr
        0x0800118e:    46c0        .F      MOV      r8,r8
    dma_set_dst_addr_inc
        0x08001190:    0049        I.      LSLS     r1,r1,#1
        0x08001192:    4be1        .K      LDR      r3,[pc,#900] ; [0x8001518] = 0x8004938
        0x08001194:    5a59        YZ      LDRH     r1,[r3,r1]
        0x08001196:    1808        ..      ADDS     r0,r1,r0
        0x08001198:    6981        .i      LDR      r1,[r0,#0x18]
        0x0800119a:    69c3        .i      LDR      r3,[r0,#0x1c]
        0x0800119c:    61c3        .a      STR      r3,[r0,#0x1c]
        0x0800119e:    2303        .#      MOVS     r3,#3
        0x080011a0:    01db        ..      LSLS     r3,r3,#7
        0x080011a2:    4399        .C      BICS     r1,r1,r3
        0x080011a4:    0792        ..      LSLS     r2,r2,#30
        0x080011a6:    0dd2        ..      LSRS     r2,r2,#23
        0x080011a8:    1889        ..      ADDS     r1,r1,r2
        0x080011aa:    6181        .a      STR      r1,[r0,#0x18]
        0x080011ac:    4770        pG      BX       lr
        0x080011ae:    46c0        .F      MOV      r8,r8
    dma_set_dst_burst_length
        0x080011b0:    0049        I.      LSLS     r1,r1,#1
        0x080011b2:    4be1        .K      LDR      r3,[pc,#900] ; [0x8001538] = 0x8004938
        0x080011b4:    5a59        YZ      LDRH     r1,[r3,r1]
        0x080011b6:    1808        ..      ADDS     r0,r1,r0
        0x080011b8:    6981        .i      LDR      r1,[r0,#0x18]
        0x080011ba:    69c3        .i      LDR      r3,[r0,#0x1c]
        0x080011bc:    61c3        .a      STR      r3,[r0,#0x1c]
        0x080011be:    2307        .#      MOVS     r3,#7
        0x080011c0:    02db        ..      LSLS     r3,r3,#11
        0x080011c2:    4399        .C      BICS     r1,r1,r3
        0x080011c4:    0752        R.      LSLS     r2,r2,#29
        0x080011c6:    0c92        ..      LSRS     r2,r2,#18
        0x080011c8:    1889        ..      ADDS     r1,r1,r2
        0x080011ca:    6181        .a      STR      r1,[r0,#0x18]
        0x080011cc:    4770        pG      BX       lr
        0x080011ce:    46c0        .F      MOV      r8,r8
    dma_set_dst_handshake_if
        0x080011d0:    0049        I.      LSLS     r1,r1,#1
        0x080011d2:    4be1        .K      LDR      r3,[pc,#900] ; [0x8001558] = 0x8004938
        0x080011d4:    5a59        YZ      LDRH     r1,[r3,r1]
        0x080011d6:    1808        ..      ADDS     r0,r1,r0
        0x080011d8:    6c41        Al      LDR      r1,[r0,#0x44]
        0x080011da:    6c03        .l      LDR      r3,[r0,#0x40]
        0x080011dc:    6403        .d      STR      r3,[r0,#0x40]
        0x080011de:    230f        .#      MOVS     r3,#0xf
        0x080011e0:    02db        ..      LSLS     r3,r3,#11
        0x080011e2:    4399        .C      BICS     r1,r1,r3
        0x080011e4:    0712        ..      LSLS     r2,r2,#28
        0x080011e6:    0c52        R.      LSRS     r2,r2,#17
        0x080011e8:    1889        ..      ADDS     r1,r1,r2
        0x080011ea:    6441        Ad      STR      r1,[r0,#0x44]
        0x080011ec:    4770        pG      BX       lr
        0x080011ee:    46c0        .F      MOV      r8,r8
    dma_set_dst_handshake_polarity
        0x080011f0:    0049        I.      LSLS     r1,r1,#1
        0x080011f2:    4bd9        .K      LDR      r3,[pc,#868] ; [0x8001558] = 0x8004938
        0x080011f4:    5a59        YZ      LDRH     r1,[r3,r1]
        0x080011f6:    1808        ..      ADDS     r0,r1,r0
        0x080011f8:    6c01        .l      LDR      r1,[r0,#0x40]
        0x080011fa:    6c43        Cl      LDR      r3,[r0,#0x44]
        0x080011fc:    6443        Cd      STR      r3,[r0,#0x44]
        0x080011fe:    2301        .#      MOVS     r3,#1
        0x08001200:    049b        ..      LSLS     r3,r3,#18
        0x08001202:    4399        .C      BICS     r1,r1,r3
        0x08001204:    07d2        ..      LSLS     r2,r2,#31
        0x08001206:    0b52        R.      LSRS     r2,r2,#13
        0x08001208:    1889        ..      ADDS     r1,r1,r2
        0x0800120a:    6401        .d      STR      r1,[r0,#0x40]
        0x0800120c:    4770        pG      BX       lr
        0x0800120e:    46c0        .F      MOV      r8,r8
    dma_set_dst_handshake_type
        0x08001210:    0049        I.      LSLS     r1,r1,#1
        0x08001212:    4bd1        .K      LDR      r3,[pc,#836] ; [0x8001558] = 0x8004938
        0x08001214:    5a59        YZ      LDRH     r1,[r3,r1]
        0x08001216:    1808        ..      ADDS     r0,r1,r0
        0x08001218:    6c01        .l      LDR      r1,[r0,#0x40]
        0x0800121a:    6c43        Cl      LDR      r3,[r0,#0x44]
        0x0800121c:    6443        Cd      STR      r3,[r0,#0x44]
        0x0800121e:    2301        .#      MOVS     r3,#1
        0x08001220:    029b        ..      LSLS     r3,r3,#10
        0x08001222:    4399        .C      BICS     r1,r1,r3
        0x08001224:    07d2        ..      LSLS     r2,r2,#31
        0x08001226:    0d52        R.      LSRS     r2,r2,#21
        0x08001228:    1889        ..      ADDS     r1,r1,r2
        0x0800122a:    6401        .d      STR      r1,[r0,#0x40]
        0x0800122c:    4770        pG      BX       lr
        0x0800122e:    46c0        .F      MOV      r8,r8
    dma_set_dst_linked_list_en
        0x08001230:    0049        I.      LSLS     r1,r1,#1
        0x08001232:    4bc9        .K      LDR      r3,[pc,#804] ; [0x8001558] = 0x8004938
        0x08001234:    5a59        YZ      LDRH     r1,[r3,r1]
        0x08001236:    1808        ..      ADDS     r0,r1,r0
        0x08001238:    6981        .i      LDR      r1,[r0,#0x18]
        0x0800123a:    69c3        .i      LDR      r3,[r0,#0x1c]
        0x0800123c:    61c3        .a      STR      r3,[r0,#0x1c]
        0x0800123e:    2301        .#      MOVS     r3,#1
        0x08001240:    06db        ..      LSLS     r3,r3,#27
        0x08001242:    4399        .C      BICS     r1,r1,r3
        0x08001244:    07d2        ..      LSLS     r2,r2,#31
        0x08001246:    0912        ..      LSRS     r2,r2,#4
        0x08001248:    1889        ..      ADDS     r1,r1,r2
        0x0800124a:    6181        .a      STR      r1,[r0,#0x18]
        0x0800124c:    4770        pG      BX       lr
        0x0800124e:    46c0        .F      MOV      r8,r8
    dma_set_dst_reload_en
        0x08001250:    0049        I.      LSLS     r1,r1,#1
        0x08001252:    4bc1        .K      LDR      r3,[pc,#772] ; [0x8001558] = 0x8004938
        0x08001254:    5a59        YZ      LDRH     r1,[r3,r1]
        0x08001256:    1808        ..      ADDS     r0,r1,r0
        0x08001258:    6c01        .l      LDR      r1,[r0,#0x40]
        0x0800125a:    6c43        Cl      LDR      r3,[r0,#0x44]
        0x0800125c:    6443        Cd      STR      r3,[r0,#0x44]
        0x0800125e:    2301        .#      MOVS     r3,#1
        0x08001260:    07db        ..      LSLS     r3,r3,#31
        0x08001262:    4399        .C      BICS     r1,r1,r3
        0x08001264:    07d2        ..      LSLS     r2,r2,#31
        0x08001266:    1889        ..      ADDS     r1,r1,r2
        0x08001268:    6401        .d      STR      r1,[r0,#0x40]
        0x0800126a:    4770        pG      BX       lr
    dma_set_dst_scatter_cnt
        0x0800126c:    0049        I.      LSLS     r1,r1,#1
        0x0800126e:    4bba        .K      LDR      r3,[pc,#744] ; [0x8001558] = 0x8004938
        0x08001270:    5a59        YZ      LDRH     r1,[r3,r1]
        0x08001272:    1808        ..      ADDS     r0,r1,r0
        0x08001274:    6d01        .m      LDR      r1,[r0,#0x50]
        0x08001276:    6d43        Cm      LDR      r3,[r0,#0x54]
        0x08001278:    6543        Ce      STR      r3,[r0,#0x54]
        0x0800127a:    4b75        uK      LDR      r3,[pc,#468] ; [0x8001450] = 0xfffff
        0x0800127c:    400b        .@      ANDS     r3,r3,r1
        0x0800127e:    0511        ..      LSLS     r1,r2,#20
        0x08001280:    1859        Y.      ADDS     r1,r3,r1
        0x08001282:    6501        .e      STR      r1,[r0,#0x50]
        0x08001284:    4770        pG      BX       lr
        0x08001286:    46c0        .F      MOV      r8,r8
    dma_set_dst_scatter_en
        0x08001288:    0049        I.      LSLS     r1,r1,#1
        0x0800128a:    4bb3        .K      LDR      r3,[pc,#716] ; [0x8001558] = 0x8004938
        0x0800128c:    5a59        YZ      LDRH     r1,[r3,r1]
        0x0800128e:    1808        ..      ADDS     r0,r1,r0
        0x08001290:    6981        .i      LDR      r1,[r0,#0x18]
        0x08001292:    69c3        .i      LDR      r3,[r0,#0x1c]
        0x08001294:    61c3        .a      STR      r3,[r0,#0x1c]
        0x08001296:    2301        .#      MOVS     r3,#1
        0x08001298:    049b        ..      LSLS     r3,r3,#18
        0x0800129a:    4399        .C      BICS     r1,r1,r3
        0x0800129c:    07d2        ..      LSLS     r2,r2,#31
        0x0800129e:    0b52        R.      LSRS     r2,r2,#13
        0x080012a0:    1889        ..      ADDS     r1,r1,r2
        0x080012a2:    6181        .a      STR      r1,[r0,#0x18]
        0x080012a4:    4770        pG      BX       lr
        0x080012a6:    46c0        .F      MOV      r8,r8
    dma_set_dst_scatter_interval
        0x080012a8:    0049        I.      LSLS     r1,r1,#1
        0x080012aa:    4bab        .K      LDR      r3,[pc,#684] ; [0x8001558] = 0x8004938
        0x080012ac:    5a59        YZ      LDRH     r1,[r3,r1]
        0x080012ae:    1808        ..      ADDS     r0,r1,r0
        0x080012b0:    6d01        .m      LDR      r1,[r0,#0x50]
        0x080012b2:    6d43        Cm      LDR      r3,[r0,#0x54]
        0x080012b4:    6543        Ce      STR      r3,[r0,#0x54]
        0x080012b6:    4b66        fK      LDR      r3,[pc,#408] ; [0x8001450] = 0xfffff
        0x080012b8:    4013        .@      ANDS     r3,r3,r2
        0x080012ba:    4a66        fJ      LDR      r2,[pc,#408] ; [0x8001454] = 0xfff00000
        0x080012bc:    400a        .@      ANDS     r2,r2,r1
        0x080012be:    18d1        ..      ADDS     r1,r2,r3
        0x080012c0:    6501        .e      STR      r1,[r0,#0x50]
        0x080012c2:    4770        pG      BX       lr
    dma_set_dst_status_addr
        0x080012c4:    0049        I.      LSLS     r1,r1,#1
        0x080012c6:    4ba4        .K      LDR      r3,[pc,#656] ; [0x8001558] = 0x8004938
        0x080012c8:    5a59        YZ      LDRH     r1,[r3,r1]
        0x080012ca:    1808        ..      ADDS     r0,r1,r0
        0x080012cc:    6b81        .k      LDR      r1,[r0,#0x38]
        0x080012ce:    6bc1        .k      LDR      r1,[r0,#0x3c]
        0x080012d0:    63c1        .c      STR      r1,[r0,#0x3c]
        0x080012d2:    6382        .c      STR      r2,[r0,#0x38]
        0x080012d4:    4770        pG      BX       lr
        0x080012d6:    46c0        .F      MOV      r8,r8
    dma_set_dst_status_update_en
        0x080012d8:    0049        I.      LSLS     r1,r1,#1
        0x080012da:    4b9f        .K      LDR      r3,[pc,#636] ; [0x8001558] = 0x8004938
        0x080012dc:    5a59        YZ      LDRH     r1,[r3,r1]
        0x080012de:    1808        ..      ADDS     r0,r1,r0
        0x080012e0:    6c41        Al      LDR      r1,[r0,#0x44]
        0x080012e2:    6c03        .l      LDR      r3,[r0,#0x40]
        0x080012e4:    6403        .d      STR      r3,[r0,#0x40]
        0x080012e6:    2320         #      MOVS     r3,#0x20
        0x080012e8:    4399        .C      BICS     r1,r1,r3
        0x080012ea:    07d2        ..      LSLS     r2,r2,#31
        0x080012ec:    0e92        ..      LSRS     r2,r2,#26
        0x080012ee:    1889        ..      ADDS     r1,r1,r2
        0x080012f0:    6441        Ad      STR      r1,[r0,#0x44]
        0x080012f2:    4770        pG      BX       lr
    dma_set_dst_tr_width
        0x080012f4:    0049        I.      LSLS     r1,r1,#1
        0x080012f6:    4b98        .K      LDR      r3,[pc,#608] ; [0x8001558] = 0x8004938
        0x080012f8:    5a59        YZ      LDRH     r1,[r3,r1]
        0x080012fa:    1808        ..      ADDS     r0,r1,r0
        0x080012fc:    6981        .i      LDR      r1,[r0,#0x18]
        0x080012fe:    69c3        .i      LDR      r3,[r0,#0x1c]
        0x08001300:    61c3        .a      STR      r3,[r0,#0x1c]
        0x08001302:    230e        .#      MOVS     r3,#0xe
        0x08001304:    4399        .C      BICS     r1,r1,r3
        0x08001306:    0752        R.      LSLS     r2,r2,#29
        0x08001308:    0f12        ..      LSRS     r2,r2,#28
        0x0800130a:    1889        ..      ADDS     r1,r1,r2
        0x0800130c:    6181        .a      STR      r1,[r0,#0x18]
        0x0800130e:    4770        pG      BX       lr
    dma_set_fifo_mode
        0x08001310:    0049        I.      LSLS     r1,r1,#1
        0x08001312:    4b91        .K      LDR      r3,[pc,#580] ; [0x8001558] = 0x8004938
        0x08001314:    5a59        YZ      LDRH     r1,[r3,r1]
        0x08001316:    1808        ..      ADDS     r0,r1,r0
        0x08001318:    6c41        Al      LDR      r1,[r0,#0x44]
        0x0800131a:    6c03        .l      LDR      r3,[r0,#0x40]
        0x0800131c:    6403        .d      STR      r3,[r0,#0x40]
        0x0800131e:    2302        .#      MOVS     r3,#2
        0x08001320:    4399        .C      BICS     r1,r1,r3
        0x08001322:    07d2        ..      LSLS     r2,r2,#31
        0x08001324:    0f92        ..      LSRS     r2,r2,#30
        0x08001326:    1889        ..      ADDS     r1,r1,r2
        0x08001328:    6441        Ad      STR      r1,[r0,#0x44]
        0x0800132a:    4770        pG      BX       lr
    dma_set_flow_control_mode
        0x0800132c:    0049        I.      LSLS     r1,r1,#1
        0x0800132e:    4b8a        .K      LDR      r3,[pc,#552] ; [0x8001558] = 0x8004938
        0x08001330:    5a59        YZ      LDRH     r1,[r3,r1]
        0x08001332:    1808        ..      ADDS     r0,r1,r0
        0x08001334:    6c41        Al      LDR      r1,[r0,#0x44]
        0x08001336:    6c03        .l      LDR      r3,[r0,#0x40]
        0x08001338:    6403        .d      STR      r3,[r0,#0x40]
        0x0800133a:    2301        .#      MOVS     r3,#1
        0x0800133c:    401a        .@      ANDS     r2,r2,r3
        0x0800133e:    4399        .C      BICS     r1,r1,r3
        0x08001340:    1889        ..      ADDS     r1,r1,r2
        0x08001342:    6441        Ad      STR      r1,[r0,#0x44]
        0x08001344:    4770        pG      BX       lr
        0x08001346:    46c0        .F      MOV      r8,r8
    $d.137
    __arm_cp.68_0
        0x08001348:    08004938    8I..    DCD    134236472
    $t.28
    dma_set_flowctrl
        0x0800134c:    0049        I.      LSLS     r1,r1,#1
        0x0800134e:    4b82        .K      LDR      r3,[pc,#520] ; [0x8001558] = 0x8004938
        0x08001350:    5a59        YZ      LDRH     r1,[r3,r1]
        0x08001352:    1808        ..      ADDS     r0,r1,r0
        0x08001354:    6981        .i      LDR      r1,[r0,#0x18]
        0x08001356:    69c3        .i      LDR      r3,[r0,#0x1c]
        0x08001358:    61c3        .a      STR      r3,[r0,#0x1c]
        0x0800135a:    2307        .#      MOVS     r3,#7
        0x0800135c:    051b        ..      LSLS     r3,r3,#20
        0x0800135e:    4399        .C      BICS     r1,r1,r3
        0x08001360:    0752        R.      LSLS     r2,r2,#29
        0x08001362:    0a52        R.      LSRS     r2,r2,#9
        0x08001364:    1889        ..      ADDS     r1,r1,r2
        0x08001366:    6181        .a      STR      r1,[r0,#0x18]
        0x08001368:    4770        pG      BX       lr
        0x0800136a:    46c0        .F      MOV      r8,r8
    dma_set_int_en
        0x0800136c:    0049        I.      LSLS     r1,r1,#1
        0x0800136e:    4b7a        zK      LDR      r3,[pc,#488] ; [0x8001558] = 0x8004938
        0x08001370:    5a59        YZ      LDRH     r1,[r3,r1]
        0x08001372:    1808        ..      ADDS     r0,r1,r0
        0x08001374:    6981        .i      LDR      r1,[r0,#0x18]
        0x08001376:    69c3        .i      LDR      r3,[r0,#0x1c]
        0x08001378:    61c3        .a      STR      r3,[r0,#0x1c]
        0x0800137a:    2301        .#      MOVS     r3,#1
        0x0800137c:    401a        .@      ANDS     r2,r2,r3
        0x0800137e:    4399        .C      BICS     r1,r1,r3
        0x08001380:    1889        ..      ADDS     r1,r1,r2
        0x08001382:    6181        .a      STR      r1,[r0,#0x18]
        0x08001384:    4770        pG      BX       lr
        0x08001386:    46c0        .F      MOV      r8,r8
    dma_set_linked_list_loc
        0x08001388:    0049        I.      LSLS     r1,r1,#1
        0x0800138a:    4b73        sK      LDR      r3,[pc,#460] ; [0x8001558] = 0x8004938
        0x0800138c:    5a59        YZ      LDRH     r1,[r3,r1]
        0x0800138e:    1808        ..      ADDS     r0,r1,r0
        0x08001390:    6901        .i      LDR      r1,[r0,#0x10]
        0x08001392:    6943        Ci      LDR      r3,[r0,#0x14]
        0x08001394:    6143        Ca      STR      r3,[r0,#0x14]
        0x08001396:    2303        .#      MOVS     r3,#3
        0x08001398:    439a        .C      BICS     r2,r2,r3
        0x0800139a:    4019        .@      ANDS     r1,r1,r3
        0x0800139c:    1889        ..      ADDS     r1,r1,r2
        0x0800139e:    6101        .a      STR      r1,[r0,#0x10]
        0x080013a0:    4770        pG      BX       lr
        0x080013a2:    46c0        .F      MOV      r8,r8
    dma_set_src_addr
        0x080013a4:    b510        ..      PUSH     {r4,lr}
        0x080013a6:    0049        I.      LSLS     r1,r1,#1
        0x080013a8:    4b6b        kK      LDR      r3,[pc,#428] ; [0x8001558] = 0x8004938
        0x080013aa:    5a59        YZ      LDRH     r1,[r3,r1]
        0x080013ac:    580b        .X      LDR      r3,[r1,r0]
        0x080013ae:    180b        ..      ADDS     r3,r1,r0
        0x080013b0:    685c        \h      LDR      r4,[r3,#4]
        0x080013b2:    500a        .P      STR      r2,[r1,r0]
        0x080013b4:    605c        \`      STR      r4,[r3,#4]
        0x080013b6:    bd10        ..      POP      {r4,pc}
    dma_set_src_addr_inc
        0x080013b8:    0049        I.      LSLS     r1,r1,#1
        0x080013ba:    4b67        gK      LDR      r3,[pc,#412] ; [0x8001558] = 0x8004938
        0x080013bc:    5a59        YZ      LDRH     r1,[r3,r1]
        0x080013be:    1808        ..      ADDS     r0,r1,r0
        0x080013c0:    6981        .i      LDR      r1,[r0,#0x18]
        0x080013c2:    69c3        .i      LDR      r3,[r0,#0x1c]
        0x080013c4:    61c3        .a      STR      r3,[r0,#0x1c]
        0x080013c6:    2303        .#      MOVS     r3,#3
        0x080013c8:    025b        [.      LSLS     r3,r3,#9
        0x080013ca:    4399        .C      BICS     r1,r1,r3
        0x080013cc:    0792        ..      LSLS     r2,r2,#30
        0x080013ce:    0d52        R.      LSRS     r2,r2,#21
        0x080013d0:    1889        ..      ADDS     r1,r1,r2
        0x080013d2:    6181        .a      STR      r1,[r0,#0x18]
        0x080013d4:    4770        pG      BX       lr
        0x080013d6:    46c0        .F      MOV      r8,r8
    dma_set_src_burst_length
        0x080013d8:    0049        I.      LSLS     r1,r1,#1
        0x080013da:    4b5f        _K      LDR      r3,[pc,#380] ; [0x8001558] = 0x8004938
        0x080013dc:    5a59        YZ      LDRH     r1,[r3,r1]
        0x080013de:    1808        ..      ADDS     r0,r1,r0
        0x080013e0:    6981        .i      LDR      r1,[r0,#0x18]
        0x080013e2:    69c3        .i      LDR      r3,[r0,#0x1c]
        0x080013e4:    61c3        .a      STR      r3,[r0,#0x1c]
        0x080013e6:    2307        .#      MOVS     r3,#7
        0x080013e8:    039b        ..      LSLS     r3,r3,#14
        0x080013ea:    4399        .C      BICS     r1,r1,r3
        0x080013ec:    0752        R.      LSLS     r2,r2,#29
        0x080013ee:    0bd2        ..      LSRS     r2,r2,#15
        0x080013f0:    1889        ..      ADDS     r1,r1,r2
        0x080013f2:    6181        .a      STR      r1,[r0,#0x18]
        0x080013f4:    4770        pG      BX       lr
        0x080013f6:    46c0        .F      MOV      r8,r8
    dma_set_src_gather_cnt
        0x080013f8:    0049        I.      LSLS     r1,r1,#1
        0x080013fa:    4b57        WK      LDR      r3,[pc,#348] ; [0x8001558] = 0x8004938
        0x080013fc:    5a59        YZ      LDRH     r1,[r3,r1]
        0x080013fe:    1808        ..      ADDS     r0,r1,r0
        0x08001400:    6c81        .l      LDR      r1,[r0,#0x48]
        0x08001402:    6cc3        .l      LDR      r3,[r0,#0x4c]
        0x08001404:    64c3        .d      STR      r3,[r0,#0x4c]
        0x08001406:    4b12        .K      LDR      r3,[pc,#72] ; [0x8001450] = 0xfffff
        0x08001408:    400b        .@      ANDS     r3,r3,r1
        0x0800140a:    0511        ..      LSLS     r1,r2,#20
        0x0800140c:    1859        Y.      ADDS     r1,r3,r1
        0x0800140e:    6481        .d      STR      r1,[r0,#0x48]
        0x08001410:    4770        pG      BX       lr
        0x08001412:    46c0        .F      MOV      r8,r8
    dma_set_src_gather_en
        0x08001414:    0049        I.      LSLS     r1,r1,#1
        0x08001416:    4b50        PK      LDR      r3,[pc,#320] ; [0x8001558] = 0x8004938
        0x08001418:    5a59        YZ      LDRH     r1,[r3,r1]
        0x0800141a:    1808        ..      ADDS     r0,r1,r0
        0x0800141c:    6981        .i      LDR      r1,[r0,#0x18]
        0x0800141e:    69c3        .i      LDR      r3,[r0,#0x1c]
        0x08001420:    61c3        .a      STR      r3,[r0,#0x1c]
        0x08001422:    2301        .#      MOVS     r3,#1
        0x08001424:    045b        [.      LSLS     r3,r3,#17
        0x08001426:    4399        .C      BICS     r1,r1,r3
        0x08001428:    07d2        ..      LSLS     r2,r2,#31
        0x0800142a:    0b92        ..      LSRS     r2,r2,#14
        0x0800142c:    1889        ..      ADDS     r1,r1,r2
        0x0800142e:    6181        .a      STR      r1,[r0,#0x18]
        0x08001430:    4770        pG      BX       lr
        0x08001432:    46c0        .F      MOV      r8,r8
    dma_set_src_gather_interval
        0x08001434:    0049        I.      LSLS     r1,r1,#1
        0x08001436:    4b48        HK      LDR      r3,[pc,#288] ; [0x8001558] = 0x8004938
        0x08001438:    5a59        YZ      LDRH     r1,[r3,r1]
        0x0800143a:    1808        ..      ADDS     r0,r1,r0
        0x0800143c:    6c81        .l      LDR      r1,[r0,#0x48]
        0x0800143e:    6cc3        .l      LDR      r3,[r0,#0x4c]
        0x08001440:    64c3        .d      STR      r3,[r0,#0x4c]
        0x08001442:    4b03        .K      LDR      r3,[pc,#12] ; [0x8001450] = 0xfffff
        0x08001444:    4013        .@      ANDS     r3,r3,r2
        0x08001446:    4a03        .J      LDR      r2,[pc,#12] ; [0x8001454] = 0xfff00000
        0x08001448:    400a        .@      ANDS     r2,r2,r1
        0x0800144a:    18d1        ..      ADDS     r1,r2,r3
        0x0800144c:    6481        .d      STR      r1,[r0,#0x48]
        0x0800144e:    4770        pG      BX       lr
    $d.69
    __arm_cp.34_1
        0x08001450:    000fffff    ....    DCD    1048575
    __arm_cp.34_2
        0x08001454:    fff00000    ....    DCD    4293918720
    $t.112
    dma_set_src_handshake_if
        0x08001458:    0049        I.      LSLS     r1,r1,#1
        0x0800145a:    4b3f        ?K      LDR      r3,[pc,#252] ; [0x8001558] = 0x8004938
        0x0800145c:    5a59        YZ      LDRH     r1,[r3,r1]
        0x0800145e:    1808        ..      ADDS     r0,r1,r0
        0x08001460:    6c41        Al      LDR      r1,[r0,#0x44]
        0x08001462:    6c03        .l      LDR      r3,[r0,#0x40]
        0x08001464:    6403        .d      STR      r3,[r0,#0x40]
        0x08001466:    230f        .#      MOVS     r3,#0xf
        0x08001468:    01db        ..      LSLS     r3,r3,#7
        0x0800146a:    4399        .C      BICS     r1,r1,r3
        0x0800146c:    0712        ..      LSLS     r2,r2,#28
        0x0800146e:    0d52        R.      LSRS     r2,r2,#21
        0x08001470:    1889        ..      ADDS     r1,r1,r2
        0x08001472:    6441        Ad      STR      r1,[r0,#0x44]
        0x08001474:    4770        pG      BX       lr
        0x08001476:    46c0        .F      MOV      r8,r8
    dma_set_src_handshake_polarity
        0x08001478:    0049        I.      LSLS     r1,r1,#1
        0x0800147a:    4b37        7K      LDR      r3,[pc,#220] ; [0x8001558] = 0x8004938
        0x0800147c:    5a59        YZ      LDRH     r1,[r3,r1]
        0x0800147e:    1808        ..      ADDS     r0,r1,r0
        0x08001480:    6c01        .l      LDR      r1,[r0,#0x40]
        0x08001482:    6c43        Cl      LDR      r3,[r0,#0x44]
        0x08001484:    6443        Cd      STR      r3,[r0,#0x44]
        0x08001486:    2301        .#      MOVS     r3,#1
        0x08001488:    04db        ..      LSLS     r3,r3,#19
        0x0800148a:    4399        .C      BICS     r1,r1,r3
        0x0800148c:    07d2        ..      LSLS     r2,r2,#31
        0x0800148e:    0b12        ..      LSRS     r2,r2,#12
        0x08001490:    1889        ..      ADDS     r1,r1,r2
        0x08001492:    6401        .d      STR      r1,[r0,#0x40]
        0x08001494:    4770        pG      BX       lr
        0x08001496:    46c0        .F      MOV      r8,r8
    dma_set_src_handshake_type
        0x08001498:    0049        I.      LSLS     r1,r1,#1
        0x0800149a:    4b2f        /K      LDR      r3,[pc,#188] ; [0x8001558] = 0x8004938
        0x0800149c:    5a59        YZ      LDRH     r1,[r3,r1]
        0x0800149e:    1808        ..      ADDS     r0,r1,r0
        0x080014a0:    6c01        .l      LDR      r1,[r0,#0x40]
        0x080014a2:    6c43        Cl      LDR      r3,[r0,#0x44]
        0x080014a4:    6443        Cd      STR      r3,[r0,#0x44]
        0x080014a6:    2301        .#      MOVS     r3,#1
        0x080014a8:    02db        ..      LSLS     r3,r3,#11
        0x080014aa:    4399        .C      BICS     r1,r1,r3
        0x080014ac:    07d2        ..      LSLS     r2,r2,#31
        0x080014ae:    0d12        ..      LSRS     r2,r2,#20
        0x080014b0:    1889        ..      ADDS     r1,r1,r2
        0x080014b2:    6401        .d      STR      r1,[r0,#0x40]
        0x080014b4:    4770        pG      BX       lr
        0x080014b6:    46c0        .F      MOV      r8,r8
    $d.105
    __arm_cp.52_0
        0x080014b8:    08004938    8I..    DCD    134236472
    $t.12
    dma_set_src_linked_list_en
        0x080014bc:    0049        I.      LSLS     r1,r1,#1
        0x080014be:    4b26        &K      LDR      r3,[pc,#152] ; [0x8001558] = 0x8004938
        0x080014c0:    5a59        YZ      LDRH     r1,[r3,r1]
        0x080014c2:    1808        ..      ADDS     r0,r1,r0
        0x080014c4:    6981        .i      LDR      r1,[r0,#0x18]
        0x080014c6:    69c3        .i      LDR      r3,[r0,#0x1c]
        0x080014c8:    61c3        .a      STR      r3,[r0,#0x1c]
        0x080014ca:    2301        .#      MOVS     r3,#1
        0x080014cc:    071b        ..      LSLS     r3,r3,#28
        0x080014ce:    4399        .C      BICS     r1,r1,r3
        0x080014d0:    07d2        ..      LSLS     r2,r2,#31
        0x080014d2:    08d2        ..      LSRS     r2,r2,#3
        0x080014d4:    1889        ..      ADDS     r1,r1,r2
        0x080014d6:    6181        .a      STR      r1,[r0,#0x18]
        0x080014d8:    4770        pG      BX       lr
        0x080014da:    46c0        .F      MOV      r8,r8
    $d.13
    __arm_cp.6_0
        0x080014dc:    08004938    8I..    DCD    134236472
    $t.144
    dma_set_src_realod_en
        0x080014e0:    0049        I.      LSLS     r1,r1,#1
        0x080014e2:    4b1d        .K      LDR      r3,[pc,#116] ; [0x8001558] = 0x8004938
        0x080014e4:    5a59        YZ      LDRH     r1,[r3,r1]
        0x080014e6:    1808        ..      ADDS     r0,r1,r0
        0x080014e8:    6c01        .l      LDR      r1,[r0,#0x40]
        0x080014ea:    6c43        Cl      LDR      r3,[r0,#0x44]
        0x080014ec:    6443        Cd      STR      r3,[r0,#0x44]
        0x080014ee:    2301        .#      MOVS     r3,#1
        0x080014f0:    079b        ..      LSLS     r3,r3,#30
        0x080014f2:    4399        .C      BICS     r1,r1,r3
        0x080014f4:    07d2        ..      LSLS     r2,r2,#31
        0x080014f6:    0852        R.      LSRS     r2,r2,#1
        0x080014f8:    1889        ..      ADDS     r1,r1,r2
        0x080014fa:    6401        .d      STR      r1,[r0,#0x40]
        0x080014fc:    4770        pG      BX       lr
        0x080014fe:    46c0        .F      MOV      r8,r8
    $d.145
    __arm_cp.72_0
        0x08001500:    08004938    8I..    DCD    134236472
    $t.88
    dma_set_src_status_addr
        0x08001504:    0049        I.      LSLS     r1,r1,#1
        0x08001506:    4b14        .K      LDR      r3,[pc,#80] ; [0x8001558] = 0x8004938
        0x08001508:    5a59        YZ      LDRH     r1,[r3,r1]
        0x0800150a:    1808        ..      ADDS     r0,r1,r0
        0x0800150c:    6b01        .k      LDR      r1,[r0,#0x30]
        0x0800150e:    6b41        Ak      LDR      r1,[r0,#0x34]
        0x08001510:    6341        Ac      STR      r1,[r0,#0x34]
        0x08001512:    6302        .c      STR      r2,[r0,#0x30]
        0x08001514:    4770        pG      BX       lr
        0x08001516:    46c0        .F      MOV      r8,r8
    $d.89
    __arm_cp.44_0
        0x08001518:    08004938    8I..    DCD    134236472
    $t.84
    dma_set_src_status_update_en
        0x0800151c:    0049        I.      LSLS     r1,r1,#1
        0x0800151e:    4b0e        .K      LDR      r3,[pc,#56] ; [0x8001558] = 0x8004938
        0x08001520:    5a59        YZ      LDRH     r1,[r3,r1]
        0x08001522:    1808        ..      ADDS     r0,r1,r0
        0x08001524:    6c41        Al      LDR      r1,[r0,#0x44]
        0x08001526:    6c03        .l      LDR      r3,[r0,#0x40]
        0x08001528:    6403        .d      STR      r3,[r0,#0x40]
        0x0800152a:    2340        @#      MOVS     r3,#0x40
        0x0800152c:    4399        .C      BICS     r1,r1,r3
        0x0800152e:    07d2        ..      LSLS     r2,r2,#31
        0x08001530:    0e52        R.      LSRS     r2,r2,#25
        0x08001532:    1889        ..      ADDS     r1,r1,r2
        0x08001534:    6441        Ad      STR      r1,[r0,#0x44]
        0x08001536:    4770        pG      BX       lr
    $d.85
    __arm_cp.42_0
        0x08001538:    08004938    8I..    DCD    134236472
    $t.48
    dma_set_src_tr_width
        0x0800153c:    0049        I.      LSLS     r1,r1,#1
        0x0800153e:    4b06        .K      LDR      r3,[pc,#24] ; [0x8001558] = 0x8004938
        0x08001540:    5a59        YZ      LDRH     r1,[r3,r1]
        0x08001542:    1808        ..      ADDS     r0,r1,r0
        0x08001544:    6981        .i      LDR      r1,[r0,#0x18]
        0x08001546:    69c3        .i      LDR      r3,[r0,#0x1c]
        0x08001548:    61c3        .a      STR      r3,[r0,#0x1c]
        0x0800154a:    2370        p#      MOVS     r3,#0x70
        0x0800154c:    4399        .C      BICS     r1,r1,r3
        0x0800154e:    0752        R.      LSLS     r2,r2,#29
        0x08001550:    0e52        R.      LSRS     r2,r2,#25
        0x08001552:    1889        ..      ADDS     r1,r1,r2
        0x08001554:    6181        .a      STR      r1,[r0,#0x18]
        0x08001556:    4770        pG      BX       lr
    $d.49
    __arm_cp.24_0
        0x08001558:    08004938    8I..    DCD    134236472
    $t
    dualtimer_get_default_config
        0x0800155c:    2100        .!      MOVS     r1,#0
        0x0800155e:    4a02        .J      LDR      r2,[pc,#8] ; [0x8001568] = 0x1000102
        0x08001560:    6002        .`      STR      r2,[r0,#0]
        0x08001562:    6041        A`      STR      r1,[r0,#4]
        0x08001564:    4770        pG      BX       lr
        0x08001566:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.2_0
        0x08001568:    01000102    ....    DCD    16777474
    $t
    dualtimer_get_value
        0x0800156c:    00c0        ..      LSLS     r0,r0,#3
        0x0800156e:    4923        #I      LDR      r1,[pc,#140] ; [0x80015fc] = 0x200015d0
        0x08001570:    1808        ..      ADDS     r0,r1,r0
        0x08001572:    6840        @h      LDR      r0,[r0,#4]
        0x08001574:    6840        @h      LDR      r0,[r0,#4]
        0x08001576:    4770        pG      BX       lr
    dualtimer_hdl_proc
        0x08001578:    b510        ..      PUSH     {r4,lr}
        0x0800157a:    4c20         L      LDR      r4,[pc,#128] ; [0x80015fc] = 0x200015d0
        0x0800157c:    6860        `h      LDR      r0,[r4,#4]
        0x0800157e:    6940        @i      LDR      r0,[r0,#0x14]
        0x08001580:    2800        .(      CMP      r0,#0
        0x08001582:    d006        ..      BEQ      0x8001592 ; dualtimer_hdl_proc + 26
        0x08001584:    cc03        ..      LDM      r4!,{r0,r1}
        0x08001586:    2201        ."      MOVS     r2,#1
        0x08001588:    60ca        .`      STR      r2,[r1,#0xc]
        0x0800158a:    3c08        .<      SUBS     r4,r4,#8
        0x0800158c:    2800        .(      CMP      r0,#0
        0x0800158e:    d000        ..      BEQ      0x8001592 ; dualtimer_hdl_proc + 26
        0x08001590:    4780        .G      BLX      r0
        0x08001592:    68e0        .h      LDR      r0,[r4,#0xc]
        0x08001594:    6941        Ai      LDR      r1,[r0,#0x14]
        0x08001596:    2900        .)      CMP      r1,#0
        0x08001598:    d005        ..      BEQ      0x80015a6 ; dualtimer_hdl_proc + 46
        0x0800159a:    2101        .!      MOVS     r1,#1
        0x0800159c:    60c1        .`      STR      r1,[r0,#0xc]
        0x0800159e:    68a0        .h      LDR      r0,[r4,#8]
        0x080015a0:    2800        .(      CMP      r0,#0
        0x080015a2:    d000        ..      BEQ      0x80015a6 ; dualtimer_hdl_proc + 46
        0x080015a4:    4780        .G      BLX      r0
        0x080015a6:    bd10        ..      POP      {r4,pc}
    dualtimer_init
        0x080015a8:    b580        ..      PUSH     {r7,lr}
        0x080015aa:    f002fe13    ....    BL       sys_clk_enable_dualtimer ; 0x80041d4
        0x080015ae:    bd80        ..      POP      {r7,pc}
    dualtimer_set_config
        0x080015b0:    b510        ..      PUSH     {r4,lr}
        0x080015b2:    00c9        ..      LSLS     r1,r1,#3
        0x080015b4:    4a11        .J      LDR      r2,[pc,#68] ; [0x80015fc] = 0x200015d0
        0x080015b6:    1851        Q.      ADDS     r1,r2,r1
        0x080015b8:    6849        Ih      LDR      r1,[r1,#4]
        0x080015ba:    6842        Bh      LDR      r2,[r0,#4]
        0x080015bc:    600a        .`      STR      r2,[r1,#0]
        0x080015be:    7803        .x      LDRB     r3,[r0,#0]
        0x080015c0:    1e9c        ..      SUBS     r4,r3,#2
        0x080015c2:    4262        bB      RSBS     r2,r4,#0
        0x080015c4:    4162        bA      ADCS     r2,r2,r4
        0x080015c6:    2b00        .+      CMP      r3,#0
        0x080015c8:    d001        ..      BEQ      0x80015ce ; dualtimer_set_config + 30
        0x080015ca:    0192        ..      LSLS     r2,r2,#6
        0x080015cc:    e000        ..      B        0x80015d0 ; dualtimer_set_config + 32
        0x080015ce:    2241        A"      MOVS     r2,#0x41
        0x080015d0:    7883        .x      LDRB     r3,[r0,#2]
        0x080015d2:    009b        ..      LSLS     r3,r3,#2
        0x080015d4:    4313        .C      ORRS     r3,r3,r2
        0x080015d6:    78c2        .x      LDRB     r2,[r0,#3]
        0x080015d8:    07d2        ..      LSLS     r2,r2,#31
        0x080015da:    0e92        ..      LSRS     r2,r2,#26
        0x080015dc:    431a        .C      ORRS     r2,r2,r3
        0x080015de:    7840        @x      LDRB     r0,[r0,#1]
        0x080015e0:    0040        @.      LSLS     r0,r0,#1
        0x080015e2:    4310        .C      ORRS     r0,r0,r2
        0x080015e4:    6088        .`      STR      r0,[r1,#8]
        0x080015e6:    bd10        ..      POP      {r4,pc}
    dualtimer_start
        0x080015e8:    00c0        ..      LSLS     r0,r0,#3
        0x080015ea:    4904        .I      LDR      r1,[pc,#16] ; [0x80015fc] = 0x200015d0
        0x080015ec:    1808        ..      ADDS     r0,r1,r0
        0x080015ee:    6840        @h      LDR      r0,[r0,#4]
        0x080015f0:    6881        .h      LDR      r1,[r0,#8]
        0x080015f2:    2280        ."      MOVS     r2,#0x80
        0x080015f4:    430a        .C      ORRS     r2,r2,r1
        0x080015f6:    6082        .`      STR      r2,[r0,#8]
        0x080015f8:    4770        pG      BX       lr
        0x080015fa:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.5_0
        0x080015fc:    200015d0    ...     DCD    536876496
    $t.6
    efuse_read_pmu_mode
        0x08001600:    480f        .H      LDR      r0,[pc,#60] ; [0x8001640] = 0x40103826
        0x08001602:    7f01        ..      LDRB     r1,[r0,#0x1c]
        0x08001604:    22fd        ."      MOVS     r2,#0xfd
        0x08001606:    400a        .@      ANDS     r2,r2,r1
        0x08001608:    7702        .w      STRB     r2,[r0,#0x1c]
        0x0800160a:    490e        .I      LDR      r1,[pc,#56] ; [0x8001644] = 0x40103801
        0x0800160c:    2251        Q"      MOVS     r2,#0x51
        0x0800160e:    700a        .p      STRB     r2,[r1,#0]
        0x08001610:    7802        .x      LDRB     r2,[r0,#0]
        0x08001612:    0792        ..      LSLS     r2,r2,#30
        0x08001614:    d5fc        ..      BPL      0x8001610 ; efuse_read_pmu_mode + 16
        0x08001616:    7d48        H}      LDRB     r0,[r1,#0x15]
        0x08001618:    0780        ..      LSLS     r0,r0,#30
        0x0800161a:    0fc0        ..      LSRS     r0,r0,#31
        0x0800161c:    4770        pG      BX       lr
        0x0800161e:    46c0        .F      MOV      r8,r8
    efuse_read_xtal_freq
        0x08001620:    4807        .H      LDR      r0,[pc,#28] ; [0x8001640] = 0x40103826
        0x08001622:    7f01        ..      LDRB     r1,[r0,#0x1c]
        0x08001624:    22fd        ."      MOVS     r2,#0xfd
        0x08001626:    400a        .@      ANDS     r2,r2,r1
        0x08001628:    7702        .w      STRB     r2,[r0,#0x1c]
        0x0800162a:    4906        .I      LDR      r1,[pc,#24] ; [0x8001644] = 0x40103801
        0x0800162c:    2251        Q"      MOVS     r2,#0x51
        0x0800162e:    700a        .p      STRB     r2,[r1,#0]
        0x08001630:    7802        .x      LDRB     r2,[r0,#0]
        0x08001632:    0792        ..      LSLS     r2,r2,#30
        0x08001634:    d5fc        ..      BPL      0x8001630 ; efuse_read_xtal_freq + 16
        0x08001636:    7d49        I}      LDRB     r1,[r1,#0x15]
        0x08001638:    2001        .       MOVS     r0,#1
        0x0800163a:    4008        .@      ANDS     r0,r0,r1
        0x0800163c:    4770        pG      BX       lr
        0x0800163e:    46c0        .F      MOV      r8,r8
    $d.5
    __arm_cp.2_0
        0x08001640:    40103826    &8.@    DCD    1074804774
    __arm_cp.2_1
        0x08001644:    40103801    .8.@    DCD    1074804737
    $t
    ferror
        0x08001648:    2000        .       MOVS     r0,#0
        0x0800164a:    43c0        .C      MVNS     r0,r0
        0x0800164c:    4770        pG      BX       lr
        0x0800164e:    0000        ..      MOVS     r0,r0
    $t.34
    fft_adc_1d_fft_cfg
        0x08001650:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08001652:    4c8c        .L      LDR      r4,[pc,#560] ; [0x8001884] = 0x40010000
        0x08001654:    6825        %h      LDR      r5,[r4,#0]
        0x08001656:    2602        .&      MOVS     r6,#2
        0x08001658:    43b5        .C      BICS     r5,r5,r6
        0x0800165a:    6025        %`      STR      r5,[r4,#0]
        0x0800165c:    0405        ..      LSLS     r5,r0,#16
        0x0800165e:    4e17        .N      LDR      r6,[pc,#92] ; [0x80016bc] = 0x7fe00000
        0x08001660:    402e        .@      ANDS     r6,r6,r5
        0x08001662:    251e        .%      MOVS     r5,#0x1e
        0x08001664:    4005        .@      ANDS     r5,r5,r0
        0x08001666:    070f        ..      LSLS     r7,r1,#28
        0x08001668:    0aff        ..      LSRS     r7,r7,#11
        0x0800166a:    197d        }.      ADDS     r5,r7,r5
        0x0800166c:    19ad        ..      ADDS     r5,r5,r6
        0x0800166e:    6866        fh      LDR      r6,[r4,#4]
        0x08001670:    4f13        .O      LDR      r7,[pc,#76] ; [0x80016c0] = 0x1ffe1
        0x08001672:    4037        7@      ANDS     r7,r7,r6
        0x08001674:    19ed        ..      ADDS     r5,r5,r7
        0x08001676:    6065        e`      STR      r5,[r4,#4]
        0x08001678:    0c05        ..      LSRS     r5,r0,#16
        0x0800167a:    1e6d        m.      SUBS     r5,r5,#1
        0x0800167c:    4ed3        .N      LDR      r6,[pc,#844] ; [0x80019cc] = 0x3ff
        0x0800167e:    402e        .@      ANDS     r6,r6,r5
        0x08001680:    0292        ..      LSLS     r2,r2,#10
        0x08001682:    4dd4        .M      LDR      r5,[pc,#848] ; [0x80019d4] = 0xffc00
        0x08001684:    1952        R.      ADDS     r2,r2,r5
        0x08001686:    402a        *@      ANDS     r2,r2,r5
        0x08001688:    1992        ..      ADDS     r2,r2,r6
        0x0800168a:    60e2        .`      STR      r2,[r4,#0xc]
        0x0800168c:    0189        ..      LSLS     r1,r1,#6
        0x0800168e:    4a5d        ]J      LDR      r2,[pc,#372] ; [0x8001804] = 0xffc00000
        0x08001690:    1889        ..      ADDS     r1,r1,r2
        0x08001692:    4011        .@      ANDS     r1,r1,r2
        0x08001694:    60a1        .`      STR      r1,[r4,#8]
        0x08001696:    2103        .!      MOVS     r1,#3
        0x08001698:    078a        ..      LSLS     r2,r1,#30
        0x0800169a:    9d05        ..      LDR      r5,[sp,#0x14]
        0x0800169c:    03ad        ..      LSLS     r5,r5,#14
        0x0800169e:    18aa        ..      ADDS     r2,r5,r2
        0x080016a0:    4de3        .M      LDR      r5,[pc,#908] ; [0x8001a30] = 0xffff0000
        0x080016a2:    4015        .@      ANDS     r5,r5,r2
        0x080016a4:    0409        ..      LSLS     r1,r1,#16
        0x080016a6:    1859        Y.      ADDS     r1,r3,r1
        0x080016a8:    0889        ..      LSRS     r1,r1,#2
        0x080016aa:    b289        ..      UXTH     r1,r1
        0x080016ac:    1949        I.      ADDS     r1,r1,r5
        0x080016ae:    6121        !a      STR      r1,[r4,#0x10]
        0x080016b0:    07c0        ..      LSLS     r0,r0,#31
        0x080016b2:    0f80        ..      LSRS     r0,r0,#30
        0x080016b4:    6821        !h      LDR      r1,[r4,#0]
        0x080016b6:    4301        .C      ORRS     r1,r1,r0
        0x080016b8:    6021        !`      STR      r1,[r4,#0]
        0x080016ba:    bdf0        ..      POP      {r4-r7,pc}
    $d.35
    __arm_cp.17_1
        0x080016bc:    7fe00000    ....    DCD    2145386496
    __arm_cp.17_2
        0x080016c0:    0001ffe1    ....    DCD    131041
    $t.32
    fft_adc_1d_fft_enable
        0x080016c4:    4903        .I      LDR      r1,[pc,#12] ; [0x80016d4] = 0x40010004
        0x080016c6:    680a        .h      LDR      r2,[r1,#0]
        0x080016c8:    2301        .#      MOVS     r3,#1
        0x080016ca:    439a        .C      BICS     r2,r2,r3
        0x080016cc:    1810        ..      ADDS     r0,r2,r0
        0x080016ce:    6008        .`      STR      r0,[r1,#0]
        0x080016d0:    4770        pG      BX       lr
        0x080016d2:    46c0        .F      MOV      r8,r8
    $d.33
    __arm_cp.16_0
        0x080016d4:    40010004    ...@    DCD    1073807364
    $t.38
    fft_adc_2d_fft_cfg
        0x080016d8:    b5f0        ..      PUSH     {r4-r7,lr}
        0x080016da:    b081        ..      SUB      sp,sp,#4
        0x080016dc:    9300        ..      STR      r3,[sp,#0]
        0x080016de:    4613        .F      MOV      r3,r2
        0x080016e0:    460a        .F      MOV      r2,r1
        0x080016e2:    4601        .F      MOV      r1,r0
        0x080016e4:    240f        .$      MOVS     r4,#0xf
        0x080016e6:    0466        f.      LSLS     r6,r4,#17
        0x080016e8:    03c4        ..      LSLS     r4,r0,#15
        0x080016ea:    4034        4@      ANDS     r4,r4,r6
        0x080016ec:    0bc5        ..      LSRS     r5,r0,#15
        0x080016ee:    271e        .'      MOVS     r7,#0x1e
        0x080016f0:    402f        /@      ANDS     r7,r7,r5
        0x080016f2:    193f        ?.      ADDS     r7,r7,r4
        0x080016f4:    4c63        cL      LDR      r4,[pc,#396] ; [0x8001884] = 0x40010000
        0x080016f6:    6860        `h      LDR      r0,[r4,#4]
        0x080016f8:    4d1a        .M      LDR      r5,[pc,#104] ; [0x8001764] = 0x1ffe0
        0x080016fa:    4028        (@      ANDS     r0,r0,r5
        0x080016fc:    1838        8.      ADDS     r0,r7,r0
        0x080016fe:    1c40        @.      ADDS     r0,r0,#1
        0x08001700:    6060        ``      STR      r0,[r4,#4]
        0x08001702:    0208        ..      LSLS     r0,r1,#8
        0x08001704:    4030        0@      ANDS     r0,r0,r6
        0x08001706:    07ce        ..      LSLS     r6,r1,#31
        0x08001708:    0ab6        ..      LSRS     r6,r6,#10
        0x0800170a:    0717        ..      LSLS     r7,r2,#28
        0x0800170c:    0eff        ..      LSRS     r7,r7,#27
        0x0800170e:    19be        ..      ADDS     r6,r7,r6
        0x08001710:    1830        0.      ADDS     r0,r6,r0
        0x08001712:    0192        ..      LSLS     r2,r2,#6
        0x08001714:    4e3b        ;N      LDR      r6,[pc,#236] ; [0x8001804] = 0xffc00000
        0x08001716:    1992        ..      ADDS     r2,r2,r6
        0x08001718:    4032        2@      ANDS     r2,r2,r6
        0x0800171a:    1880        ..      ADDS     r0,r0,r2
        0x0800171c:    1c6a        j.      ADDS     r2,r5,#1
        0x0800171e:    68a5        .h      LDR      r5,[r4,#8]
        0x08001720:    4015        .@      ANDS     r5,r5,r2
        0x08001722:    1940        @.      ADDS     r0,r0,r5
        0x08001724:    60a0        .`      STR      r0,[r4,#8]
        0x08001726:    0c18        ..      LSRS     r0,r3,#16
        0x08001728:    1e40        @.      SUBS     r0,r0,#1
        0x0800172a:    4aa8        .J      LDR      r2,[pc,#672] ; [0x80019cc] = 0x3ff
        0x0800172c:    4002        .@      ANDS     r2,r2,r0
        0x0800172e:    0298        ..      LSLS     r0,r3,#10
        0x08001730:    4ba8        .K      LDR      r3,[pc,#672] ; [0x80019d4] = 0xffc00
        0x08001732:    18c0        ..      ADDS     r0,r0,r3
        0x08001734:    4018        .@      ANDS     r0,r0,r3
        0x08001736:    1880        ..      ADDS     r0,r0,r2
        0x08001738:    60e0        .`      STR      r0,[r4,#0xc]
        0x0800173a:    2003        .       MOVS     r0,#3
        0x0800173c:    0782        ..      LSLS     r2,r0,#30
        0x0800173e:    9b06        ..      LDR      r3,[sp,#0x18]
        0x08001740:    039b        ..      LSLS     r3,r3,#14
        0x08001742:    189a        ..      ADDS     r2,r3,r2
        0x08001744:    4bba        .K      LDR      r3,[pc,#744] ; [0x8001a30] = 0xffff0000
        0x08001746:    4013        .@      ANDS     r3,r3,r2
        0x08001748:    0400        ..      LSLS     r0,r0,#16
        0x0800174a:    9a00        ..      LDR      r2,[sp,#0]
        0x0800174c:    1810        ..      ADDS     r0,r2,r0
        0x0800174e:    0880        ..      LSRS     r0,r0,#2
        0x08001750:    b280        ..      UXTH     r0,r0
        0x08001752:    18c0        ..      ADDS     r0,r0,r3
        0x08001754:    6120         a      STR      r0,[r4,#0x10]
        0x08001756:    2002        .       MOVS     r0,#2
        0x08001758:    4008        .@      ANDS     r0,r0,r1
        0x0800175a:    6821        !h      LDR      r1,[r4,#0]
        0x0800175c:    4301        .C      ORRS     r1,r1,r0
        0x0800175e:    6021        !`      STR      r1,[r4,#0]
        0x08001760:    b001        ..      ADD      sp,sp,#4
        0x08001762:    bdf0        ..      POP      {r4-r7,pc}
    $d.39
    __arm_cp.19_1
        0x08001764:    0001ffe0    ....    DCD    131040
    $t.36
    fft_adc_2d_fft_enable
        0x08001768:    4903        .I      LDR      r1,[pc,#12] ; [0x8001778] = 0x40010008
        0x0800176a:    680a        .h      LDR      r2,[r1,#0]
        0x0800176c:    2301        .#      MOVS     r3,#1
        0x0800176e:    439a        .C      BICS     r2,r2,r3
        0x08001770:    1810        ..      ADDS     r0,r2,r0
        0x08001772:    6008        .`      STR      r0,[r1,#0]
        0x08001774:    4770        pG      BX       lr
        0x08001776:    46c0        .F      MOV      r8,r8
    $d.37
    __arm_cp.18_0
        0x08001778:    40010008    ...@    DCD    1073807368
    $t.30
    fft_adc_fft_addr_set
        0x0800177c:    b510        ..      PUSH     {r4,lr}
        0x0800177e:    4a07        .J      LDR      r2,[pc,#28] ; [0x800179c] = 0x40010010
        0x08001780:    6813        .h      LDR      r3,[r2,#0]
        0x08001782:    2303        .#      MOVS     r3,#3
        0x08001784:    079c        ..      LSLS     r4,r3,#30
        0x08001786:    0389        ..      LSLS     r1,r1,#14
        0x08001788:    1909        ..      ADDS     r1,r1,r4
        0x0800178a:    4ca9        .L      LDR      r4,[pc,#676] ; [0x8001a30] = 0xffff0000
        0x0800178c:    400c        .@      ANDS     r4,r4,r1
        0x0800178e:    0419        ..      LSLS     r1,r3,#16
        0x08001790:    1840        @.      ADDS     r0,r0,r1
        0x08001792:    0880        ..      LSRS     r0,r0,#2
        0x08001794:    b280        ..      UXTH     r0,r0
        0x08001796:    1820         .      ADDS     r0,r4,r0
        0x08001798:    6010        .`      STR      r0,[r2,#0]
        0x0800179a:    bd10        ..      POP      {r4,pc}
    $d.31
    __arm_cp.15_0
        0x0800179c:    40010010    ...@    DCD    1073807376
    $t.24
    fft_adc_rdat_addr_set
        0x080017a0:    4938        8I      LDR      r1,[pc,#224] ; [0x8001884] = 0x40010000
        0x080017a2:    680a        .h      LDR      r2,[r1,#0]
        0x080017a4:    4b16        .K      LDR      r3,[pc,#88] ; [0x8001800] = 0xfff0000f
        0x080017a6:    4013        .@      ANDS     r3,r3,r2
        0x080017a8:    2203        ."      MOVS     r2,#3
        0x080017aa:    0492        ..      LSLS     r2,r2,#18
        0x080017ac:    0080        ..      LSLS     r0,r0,#2
        0x080017ae:    1880        ..      ADDS     r0,r0,r2
        0x080017b0:    4a15        .J      LDR      r2,[pc,#84] ; [0x8001808] = 0xffff0
        0x080017b2:    4002        .@      ANDS     r2,r2,r0
        0x080017b4:    1898        ..      ADDS     r0,r3,r2
        0x080017b6:    6008        .`      STR      r0,[r1,#0]
        0x080017b8:    4770        pG      BX       lr
        0x080017ba:    46c0        .F      MOV      r8,r8
    fft_adc_rdat_cfg
        0x080017bc:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x080017be:    4b31        1K      LDR      r3,[pc,#196] ; [0x8001884] = 0x40010000
        0x080017c0:    681c        .h      LDR      r4,[r3,#0]
        0x080017c2:    2502        .%      MOVS     r5,#2
        0x080017c4:    43ac        .C      BICS     r4,r4,r5
        0x080017c6:    601c        .`      STR      r4,[r3,#0]
        0x080017c8:    681c        .h      LDR      r4,[r3,#0]
        0x080017ca:    4d0d        .M      LDR      r5,[pc,#52] ; [0x8001800] = 0xfff0000f
        0x080017cc:    4025        %@      ANDS     r5,r5,r4
        0x080017ce:    601d        .`      STR      r5,[r3,#0]
        0x080017d0:    0c04        ..      LSRS     r4,r0,#16
        0x080017d2:    1e64        d.      SUBS     r4,r4,#1
        0x080017d4:    4d7d        }M      LDR      r5,[pc,#500] ; [0x80019cc] = 0x3ff
        0x080017d6:    4025        %@      ANDS     r5,r5,r4
        0x080017d8:    60dd        .`      STR      r5,[r3,#0xc]
        0x080017da:    0589        ..      LSLS     r1,r1,#22
        0x080017dc:    4c09        .L      LDR      r4,[pc,#36] ; [0x8001804] = 0xffc00000
        0x080017de:    1909        ..      ADDS     r1,r1,r4
        0x080017e0:    6099        .`      STR      r1,[r3,#8]
        0x080017e2:    07c0        ..      LSLS     r0,r0,#31
        0x080017e4:    0f80        ..      LSRS     r0,r0,#30
        0x080017e6:    6819        .h      LDR      r1,[r3,#0]
        0x080017e8:    4301        .C      ORRS     r1,r1,r0
        0x080017ea:    6019        .`      STR      r1,[r3,#0]
        0x080017ec:    2003        .       MOVS     r0,#3
        0x080017ee:    0480        ..      LSLS     r0,r0,#18
        0x080017f0:    0091        ..      LSLS     r1,r2,#2
        0x080017f2:    1808        ..      ADDS     r0,r1,r0
        0x080017f4:    4904        .I      LDR      r1,[pc,#16] ; [0x8001808] = 0xffff0
        0x080017f6:    4001        .@      ANDS     r1,r1,r0
        0x080017f8:    6818        .h      LDR      r0,[r3,#0]
        0x080017fa:    4308        .C      ORRS     r0,r0,r1
        0x080017fc:    6018        .`      STR      r0,[r3,#0]
        0x080017fe:    bdb0        ..      POP      {r4,r5,r7,pc}
    $d.23
    __arm_cp.11_1
        0x08001800:    fff0000f    ....    DCD    4293918735
    __arm_cp.11_3
        0x08001804:    ffc00000    ....    DCD    4290772992
    __arm_cp.11_4
        0x08001808:    000ffff0    ....    DCD    1048560
    $t.20
    fft_adc_rdat_enable
        0x0800180c:    1e41        A.      SUBS     r1,r0,#1
        0x0800180e:    4188        .A      SBCS     r0,r0,r1
        0x08001810:    0080        ..      LSLS     r0,r0,#2
        0x08001812:    491c        .I      LDR      r1,[pc,#112] ; [0x8001884] = 0x40010000
        0x08001814:    680a        .h      LDR      r2,[r1,#0]
        0x08001816:    2304        .#      MOVS     r3,#4
        0x08001818:    439a        .C      BICS     r2,r2,r3
        0x0800181a:    4302        .C      ORRS     r2,r2,r0
        0x0800181c:    600a        .`      STR      r2,[r1,#0]
        0x0800181e:    4770        pG      BX       lr
    fft_adc_rdat_reg_get
        0x08001820:    0080        ..      LSLS     r0,r0,#2
        0x08001822:    4905        .I      LDR      r1,[pc,#20] ; [0x8001838] = 0x800475c
        0x08001824:    5808        .X      LDR      r0,[r1,r0]
        0x08001826:    6800        .h      LDR      r0,[r0,#0]
        0x08001828:    4770        pG      BX       lr
        0x0800182a:    46c0        .F      MOV      r8,r8
    fft_adc_rdat_reg_set
        0x0800182c:    0080        ..      LSLS     r0,r0,#2
        0x0800182e:    4a02        .J      LDR      r2,[pc,#8] ; [0x8001838] = 0x800475c
        0x08001830:    5810        .X      LDR      r0,[r2,r0]
        0x08001832:    6001        .`      STR      r1,[r0,#0]
        0x08001834:    4770        pG      BX       lr
        0x08001836:    46c0        .F      MOV      r8,r8
    $d.29
    __arm_cp.14_0
        0x08001838:    0800475c    \G..    DCD    134235996
    $t.14
    fft_dc_cut_enable
        0x0800183c:    1e41        A.      SUBS     r1,r0,#1
        0x0800183e:    4188        .A      SBCS     r0,r0,r1
        0x08001840:    00c0        ..      LSLS     r0,r0,#3
        0x08001842:    4910        .I      LDR      r1,[pc,#64] ; [0x8001884] = 0x40010000
        0x08001844:    680a        .h      LDR      r2,[r1,#0]
        0x08001846:    2308        .#      MOVS     r3,#8
        0x08001848:    439a        .C      BICS     r2,r2,r3
        0x0800184a:    4302        .C      ORRS     r2,r2,r0
        0x0800184c:    600a        .`      STR      r2,[r1,#0]
        0x0800184e:    4770        pG      BX       lr
    fft_dev_init
        0x08001850:    480c        .H      LDR      r0,[pc,#48] ; [0x8001884] = 0x40010000
        0x08001852:    6802        .h      LDR      r2,[r0,#0]
        0x08001854:    2101        .!      MOVS     r1,#1
        0x08001856:    438a        .C      BICS     r2,r2,r1
        0x08001858:    6002        .`      STR      r2,[r0,#0]
        0x0800185a:    6802        .h      LDR      r2,[r0,#0]
        0x0800185c:    430a        .C      ORRS     r2,r2,r1
        0x0800185e:    6002        .`      STR      r2,[r0,#0]
        0x08001860:    22ff        ."      MOVS     r2,#0xff
        0x08001862:    0212        ..      LSLS     r2,r2,#8
        0x08001864:    6b43        Ck      LDR      r3,[r0,#0x34]
        0x08001866:    4313        .C      ORRS     r3,r3,r2
        0x08001868:    6343        Cc      STR      r3,[r0,#0x34]
        0x0800186a:    6b43        Ck      LDR      r3,[r0,#0x34]
        0x0800186c:    4393        .C      BICS     r3,r3,r2
        0x0800186e:    6343        Cc      STR      r3,[r0,#0x34]
        0x08001870:    6b42        Bk      LDR      r2,[r0,#0x34]
        0x08001872:    2380        .#      MOVS     r3,#0x80
        0x08001874:    4313        .C      ORRS     r3,r3,r2
        0x08001876:    220e        ."      MOVS     r2,#0xe
        0x08001878:    4393        .C      BICS     r3,r3,r2
        0x0800187a:    6343        Cc      STR      r3,[r0,#0x34]
        0x0800187c:    0388        ..      LSLS     r0,r1,#14
        0x0800187e:    492b        +I      LDR      r1,[pc,#172] ; [0x800192c] = 0xe000e100
        0x08001880:    6008        .`      STR      r0,[r1,#0]
        0x08001882:    4770        pG      BX       lr
    $d.1
    __arm_cp.0_0
        0x08001884:    40010000    ...@    DCD    1073807360
    $t
    fft_fill_this_buffer
        0x08001888:    b580        ..      PUSH     {r7,lr}
        0x0800188a:    2900        .)      CMP      r1,#0
        0x0800188c:    d00b        ..      BEQ      0x80018a6 ; fft_fill_this_buffer + 30
        0x0800188e:    2902        .)      CMP      r1,#2
        0x08001890:    d808        ..      BHI      0x80018a4 ; fft_fill_this_buffer + 28
        0x08001892:    221c        ."      MOVS     r2,#0x1c
        0x08001894:    434a        JC      MULS     r2,r1,r2
        0x08001896:    4905        .I      LDR      r1,[pc,#20] ; [0x80018ac] = 0x20001860
        0x08001898:    1889        ..      ADDS     r1,r1,r2
        0x0800189a:    68c9        .h      LDR      r1,[r1,#0xc]
        0x0800189c:    0849        I.      LSRS     r1,r1,#1
        0x0800189e:    1809        ..      ADDS     r1,r1,r0
        0x080018a0:    f7ffff6c    ..l.    BL       fft_adc_fft_addr_set ; 0x800177c
        0x080018a4:    bd80        ..      POP      {r7,pc}
        0x080018a6:    f7ffff7b    ..{.    BL       fft_adc_rdat_addr_set ; 0x80017a0
        0x080018aa:    bd80        ..      POP      {r7,pc}
    $d
    __arm_cp.4_0
        0x080018ac:    20001860    `..     DCD    536877152
    $t.16
    fft_input_data_type_set
        0x080018b0:    4944        DI      LDR      r1,[pc,#272] ; [0x80019c4] = 0x40010014
        0x080018b2:    680a        .h      LDR      r2,[r1,#0]
        0x080018b4:    2304        .#      MOVS     r3,#4
        0x080018b6:    439a        .C      BICS     r2,r2,r3
        0x080018b8:    07c0        ..      LSLS     r0,r0,#31
        0x080018ba:    0f40        @.      LSRS     r0,r0,#29
        0x080018bc:    1810        ..      ADDS     r0,r2,r0
        0x080018be:    6008        .`      STR      r0,[r1,#0]
        0x080018c0:    4770        pG      BX       lr
        0x080018c2:    46c0        .F      MOV      r8,r8
    fft_irq_callback_set
        0x080018c4:    4927        'I      LDR      r1,[pc,#156] ; [0x8001964] = 0x20001904
        0x080018c6:    6008        .`      STR      r0,[r1,#0]
        0x080018c8:    4770        pG      BX       lr
        0x080018ca:    46c0        .F      MOV      r8,r8
    fft_irq_enable
        0x080018cc:    4a13        .J      LDR      r2,[pc,#76] ; [0x800191c] = 0x40010034
        0x080018ce:    2800        .(      CMP      r0,#0
        0x080018d0:    d010        ..      BEQ      0x80018f4 ; fft_irq_enable + 40
        0x080018d2:    1e4b        K.      SUBS     r3,r1,#1
        0x080018d4:    b2d9        ..      UXTB     r1,r3
        0x080018d6:    2001        .       MOVS     r0,#1
        0x080018d8:    2902        .)      CMP      r1,#2
        0x080018da:    4601        .F      MOV      r1,r0
        0x080018dc:    d803        ..      BHI      0x80018e6 ; fft_irq_enable + 26
        0x080018de:    b259        Y.      SXTB     r1,r3
        0x080018e0:    0089        ..      LSLS     r1,r1,#2
        0x080018e2:    a30f        ..      ADR      r3,{pc}+0x3e ; 0x8001920
        0x080018e4:    5859        YX      LDR      r1,[r3,r1]
        0x080018e6:    6813        .h      LDR      r3,[r2,#0]
        0x080018e8:    430b        .C      ORRS     r3,r3,r1
        0x080018ea:    6013        .`      STR      r3,[r2,#0]
        0x080018ec:    0380        ..      LSLS     r0,r0,#14
        0x080018ee:    490f        .I      LDR      r1,[pc,#60] ; [0x800192c] = 0xe000e100
        0x080018f0:    6008        .`      STR      r0,[r1,#0]
        0x080018f2:    4770        pG      BX       lr
        0x080018f4:    2903        .)      CMP      r1,#3
        0x080018f6:    d006        ..      BEQ      0x8001906 ; fft_irq_enable + 58
        0x080018f8:    2902        .)      CMP      r1,#2
        0x080018fa:    d007        ..      BEQ      0x800190c ; fft_irq_enable + 64
        0x080018fc:    2901        .)      CMP      r1,#1
        0x080018fe:    d108        ..      BNE      0x8001912 ; fft_irq_enable + 70
        0x08001900:    6810        .h      LDR      r0,[r2,#0]
        0x08001902:    2102        .!      MOVS     r1,#2
        0x08001904:    e007        ..      B        0x8001916 ; fft_irq_enable + 74
        0x08001906:    6810        .h      LDR      r0,[r2,#0]
        0x08001908:    2108        .!      MOVS     r1,#8
        0x0800190a:    e004        ..      B        0x8001916 ; fft_irq_enable + 74
        0x0800190c:    6810        .h      LDR      r0,[r2,#0]
        0x0800190e:    2104        .!      MOVS     r1,#4
        0x08001910:    e001        ..      B        0x8001916 ; fft_irq_enable + 74
        0x08001912:    6810        .h      LDR      r0,[r2,#0]
        0x08001914:    2101        .!      MOVS     r1,#1
        0x08001916:    4388        .C      BICS     r0,r0,r1
        0x08001918:    6010        .`      STR      r0,[r2,#0]
        0x0800191a:    4770        pG      BX       lr
    $d.3
    __arm_cp.1_0
        0x0800191c:    40010034    4..@    DCD    1073807412
        0x08001920:    00000002    ....    DCD    2
        0x08001924:    00000004    ....    DCD    4
        0x08001928:    00000008    ....    DCD    8
    __arm_cp.1_2
        0x0800192c:    e000e100    ....    DCD    3758153984
    $t.50
    fft_isr
        0x08001930:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08001932:    b081        ..      SUB      sp,sp,#4
        0x08001934:    4604        .F      MOV      r4,r0
        0x08001936:    2500        .%      MOVS     r5,#0
        0x08001938:    4e09        .N      LDR      r6,[pc,#36] ; [0x8001960] = 0x40010034
        0x0800193a:    4f0a        .O      LDR      r7,[pc,#40] ; [0x8001964] = 0x20001904
        0x0800193c:    4620         F      MOV      r0,r4
        0x0800193e:    40e8        .@      LSRS     r0,r0,r5
        0x08001940:    07c0        ..      LSLS     r0,r0,#31
        0x08001942:    d008        ..      BEQ      0x8001956 ; fft_isr + 38
        0x08001944:    2001        .       MOVS     r0,#1
        0x08001946:    0200        ..      LSLS     r0,r0,#8
        0x08001948:    40a8        .@      LSLS     r0,r0,r5
        0x0800194a:    6831        1h      LDR      r1,[r6,#0]
        0x0800194c:    4301        .C      ORRS     r1,r1,r0
        0x0800194e:    6031        1`      STR      r1,[r6,#0]
        0x08001950:    6839        9h      LDR      r1,[r7,#0]
        0x08001952:    b2e8        ..      UXTB     r0,r5
        0x08001954:    4788        .G      BLX      r1
        0x08001956:    1c6d        m.      ADDS     r5,r5,#1
        0x08001958:    2d04        .-      CMP      r5,#4
        0x0800195a:    d1ef        ..      BNE      0x800193c ; fft_isr + 12
        0x0800195c:    b001        ..      ADD      sp,sp,#4
        0x0800195e:    bdf0        ..      POP      {r4-r7,pc}
    $d.51
    __arm_cp.25_0
        0x08001960:    40010034    4..@    DCD    1073807412
    __arm_cp.25_1
        0x08001964:    20001904    ...     DCD    536877316
    $t.46
    fft_user_fft_cfg
        0x08001968:    b5f0        ..      PUSH     {r4-r7,lr}
        0x0800196a:    0884        ..      LSRS     r4,r0,#2
        0x0800196c:    2508        .%      MOVS     r5,#8
        0x0800196e:    4025        %@      ANDS     r5,r5,r4
        0x08001970:    070c        ..      LSLS     r4,r1,#28
        0x08001972:    0a24        $.      LSRS     r4,r4,#8
        0x08001974:    0106        ..      LSLS     r6,r0,#4
        0x08001976:    b2f6        ..      UXTB     r6,r6
        0x08001978:    1934        4.      ADDS     r4,r6,r4
        0x0800197a:    1965        e.      ADDS     r5,r4,r5
        0x0800197c:    4c11        .L      LDR      r4,[pc,#68] ; [0x80019c4] = 0x40010014
        0x0800197e:    6826        &h      LDR      r6,[r4,#0]
        0x08001980:    4f11        .O      LDR      r7,[pc,#68] ; [0x80019c8] = 0xff0fff07
        0x08001982:    4037        7@      ANDS     r7,r7,r6
        0x08001984:    19ed        ..      ADDS     r5,r5,r7
        0x08001986:    6025        %`      STR      r5,[r4,#0]
        0x08001988:    0c09        ..      LSRS     r1,r1,#16
        0x0800198a:    1e49        I.      SUBS     r1,r1,#1
        0x0800198c:    4d0f        .M      LDR      r5,[pc,#60] ; [0x80019cc] = 0x3ff
        0x0800198e:    400d        .@      ANDS     r5,r5,r1
        0x08001990:    0511        ..      LSLS     r1,r2,#20
        0x08001992:    4a0f        .J      LDR      r2,[pc,#60] ; [0x80019d0] = 0x3ff00000
        0x08001994:    1889        ..      ADDS     r1,r1,r2
        0x08001996:    4011        .@      ANDS     r1,r1,r2
        0x08001998:    1949        I.      ADDS     r1,r1,r5
        0x0800199a:    0980        ..      LSRS     r0,r0,#6
        0x0800199c:    4a0d        .J      LDR      r2,[pc,#52] ; [0x80019d4] = 0xffc00
        0x0800199e:    4010        .@      ANDS     r0,r0,r2
        0x080019a0:    1880        ..      ADDS     r0,r0,r2
        0x080019a2:    4010        .@      ANDS     r0,r0,r2
        0x080019a4:    1808        ..      ADDS     r0,r1,r0
        0x080019a6:    6060        ``      STR      r0,[r4,#4]
        0x080019a8:    2003        .       MOVS     r0,#3
        0x080019aa:    0781        ..      LSLS     r1,r0,#30
        0x080019ac:    9a05        ..      LDR      r2,[sp,#0x14]
        0x080019ae:    0392        ..      LSLS     r2,r2,#14
        0x080019b0:    1851        Q.      ADDS     r1,r2,r1
        0x080019b2:    4a1f        .J      LDR      r2,[pc,#124] ; [0x8001a30] = 0xffff0000
        0x080019b4:    400a        .@      ANDS     r2,r2,r1
        0x080019b6:    0400        ..      LSLS     r0,r0,#16
        0x080019b8:    1818        ..      ADDS     r0,r3,r0
        0x080019ba:    0880        ..      LSRS     r0,r0,#2
        0x080019bc:    b280        ..      UXTH     r0,r0
        0x080019be:    1880        ..      ADDS     r0,r0,r2
        0x080019c0:    60a0        .`      STR      r0,[r4,#8]
        0x080019c2:    bdf0        ..      POP      {r4-r7,pc}
    $d.47
    __arm_cp.23_0
        0x080019c4:    40010014    ...@    DCD    1073807380
    __arm_cp.23_1
        0x080019c8:    ff0fff07    ....    DCD    4279238407
    __arm_cp.23_2
        0x080019cc:    000003ff    ....    DCD    1023
    __arm_cp.23_3
        0x080019d0:    3ff00000    ...?    DCD    1072693248
    __arm_cp.23_4
        0x080019d4:    000ffc00    ....    DCD    1047552
    $t.44
    fft_user_fft_frm_cfg
        0x080019d8:    b510        ..      PUSH     {r4,lr}
        0x080019da:    4a07        .J      LDR      r2,[pc,#28] ; [0x80019f8] = 0x40010018
        0x080019dc:    6813        .h      LDR      r3,[r2,#0]
        0x080019de:    4c07        .L      LDR      r4,[pc,#28] ; [0x80019fc] = 0xc00003ff
        0x080019e0:    401c        .@      ANDS     r4,r4,r3
        0x080019e2:    1e40        @.      SUBS     r0,r0,#1
        0x080019e4:    0580        ..      LSLS     r0,r0,#22
        0x080019e6:    0b00        ..      LSRS     r0,r0,#12
        0x080019e8:    1e49        I.      SUBS     r1,r1,#1
        0x080019ea:    0589        ..      LSLS     r1,r1,#22
        0x080019ec:    0889        ..      LSRS     r1,r1,#2
        0x080019ee:    1808        ..      ADDS     r0,r1,r0
        0x080019f0:    1900        ..      ADDS     r0,r0,r4
        0x080019f2:    6010        .`      STR      r0,[r2,#0]
        0x080019f4:    bd10        ..      POP      {r4,pc}
        0x080019f6:    46c0        .F      MOV      r8,r8
    $d.45
    __arm_cp.22_0
        0x080019f8:    40010018    ...@    DCD    1073807384
    __arm_cp.22_1
        0x080019fc:    c00003ff    ....    DCD    3221226495
    $t.42
    fft_user_fft_inbuf_set
        0x08001a00:    490c        .I      LDR      r1,[pc,#48] ; [0x8001a34] = 0x4001001c
        0x08001a02:    680a        .h      LDR      r2,[r1,#0]
        0x08001a04:    4b0a        .K      LDR      r3,[pc,#40] ; [0x8001a30] = 0xffff0000
        0x08001a06:    4013        .@      ANDS     r3,r3,r2
        0x08001a08:    2203        ."      MOVS     r2,#3
        0x08001a0a:    0412        ..      LSLS     r2,r2,#16
        0x08001a0c:    1880        ..      ADDS     r0,r0,r2
        0x08001a0e:    0880        ..      LSRS     r0,r0,#2
        0x08001a10:    b280        ..      UXTH     r0,r0
        0x08001a12:    1818        ..      ADDS     r0,r3,r0
        0x08001a14:    6008        .`      STR      r0,[r1,#0]
        0x08001a16:    4770        pG      BX       lr
    fft_user_fft_outbuf_set
        0x08001a18:    2103        .!      MOVS     r1,#3
        0x08001a1a:    0789        ..      LSLS     r1,r1,#30
        0x08001a1c:    0380        ..      LSLS     r0,r0,#14
        0x08001a1e:    1840        @.      ADDS     r0,r0,r1
        0x08001a20:    4903        .I      LDR      r1,[pc,#12] ; [0x8001a30] = 0xffff0000
        0x08001a22:    4001        .@      ANDS     r1,r1,r0
        0x08001a24:    4803        .H      LDR      r0,[pc,#12] ; [0x8001a34] = 0x4001001c
        0x08001a26:    6802        .h      LDR      r2,[r0,#0]
        0x08001a28:    b292        ..      UXTH     r2,r2
        0x08001a2a:    1851        Q.      ADDS     r1,r2,r1
        0x08001a2c:    6001        .`      STR      r1,[r0,#0]
        0x08001a2e:    4770        pG      BX       lr
    $d.41
    __arm_cp.20_0
        0x08001a30:    ffff0000    ....    DCD    4294901760
    __arm_cp.20_1
        0x08001a34:    4001001c    ...@    DCD    1073807388
    $t.86
    fmcw_afc_freq_set
        0x08001a38:    b570        p.      PUSH     {r4-r6,lr}
        0x08001a3a:    4605        .F      MOV      r5,r0
        0x08001a3c:    4e14        .N      LDR      r6,[pc,#80] ; [0x8001a90] = 0x4010303d
        0x08001a3e:    7830        0x      LDRB     r0,[r6,#0]
        0x08001a40:    247f        .$      MOVS     r4,#0x7f
        0x08001a42:    4020         @      ANDS     r0,r0,r4
        0x08001a44:    7030        0p      STRB     r0,[r6,#0]
        0x08001a46:    f7fff955    ..U.    BL       clock_xtal_type_get ; 0x8000cf4
        0x08001a4a:    00c0        ..      LSLS     r0,r0,#3
        0x08001a4c:    a111        ..      ADR      r1,{pc}+0x48 ; 0x8001a94
        0x08001a4e:    1808        ..      ADDS     r0,r1,r0
        0x08001a50:    00a9        ..      LSLS     r1,r5,#2
        0x08001a52:    5841        AX      LDR      r1,[r0,r1]
        0x08001a54:    4813        .H      LDR      r0,[pc,#76] ; [0x8001aa4] = 0x40103061
        0x08001a56:    7041        Ap      STRB     r1,[r0,#1]
        0x08001a58:    0a0a        ..      LSRS     r2,r1,#8
        0x08001a5a:    7082        .p      STRB     r2,[r0,#2]
        0x08001a5c:    03c9        ..      LSLS     r1,r1,#15
        0x08001a5e:    0fc9        ..      LSRS     r1,r1,#31
        0x08001a60:    70c1        .p      STRB     r1,[r0,#3]
        0x08001a62:    21aa        .!      MOVS     r1,#0xaa
        0x08001a64:    7101        .q      STRB     r1,[r0,#4]
        0x08001a66:    2110        .!      MOVS     r1,#0x10
        0x08001a68:    7141        Aq      STRB     r1,[r0,#5]
        0x08001a6a:    7801        .x      LDRB     r1,[r0,#0]
        0x08001a6c:    2201        ."      MOVS     r2,#1
        0x08001a6e:    430a        .C      ORRS     r2,r2,r1
        0x08001a70:    7002        .p      STRB     r2,[r0,#0]
        0x08001a72:    7981        .y      LDRB     r1,[r0,#6]
        0x08001a74:    07c9        ..      LSLS     r1,r1,#31
        0x08001a76:    d0fc        ..      BEQ      0x8001a72 ; fmcw_afc_freq_set + 58
        0x08001a78:    7801        .x      LDRB     r1,[r0,#0]
        0x08001a7a:    22fe        ."      MOVS     r2,#0xfe
        0x08001a7c:    400a        .@      ANDS     r2,r2,r1
        0x08001a7e:    7002        .p      STRB     r2,[r0,#0]
        0x08001a80:    79c0        .y      LDRB     r0,[r0,#7]
        0x08001a82:    2180        .!      MOVS     r1,#0x80
        0x08001a84:    4301        .C      ORRS     r1,r1,r0
        0x08001a86:    7031        1p      STRB     r1,[r6,#0]
        0x08001a88:    4004        .@      ANDS     r4,r4,r0
        0x08001a8a:    4620         F      MOV      r0,r4
        0x08001a8c:    bd70        p.      POP      {r4-r6,pc}
        0x08001a8e:    46c0        .F      MOV      r8,r8
    $d.87
    __arm_cp.43_0
        0x08001a90:    4010303d    =0.@    DCD    1074802749
    fmcw_afc_freq_set.cfg_Ntarget
        0x08001a94:    00002562    b%..    DCD    9570
        0x08001a98:    000026e9    .&..    DCD    9961
        0x08001a9c:    00002e03    ....    DCD    11779
        0x08001aa0:    00002fe4    ./..    DCD    12260
    __arm_cp.43_2
        0x08001aa4:    40103061    a0.@    DCD    1074802785
    $t
    fputc
        0x08001aa8:    b580        ..      PUSH     {r7,lr}
        0x08001aaa:    b2c1        ..      UXTB     r1,r0
        0x08001aac:    2000        .       MOVS     r0,#0
        0x08001aae:    f002fca3    ....    BL       uart_send_byte ; 0x80043f8
        0x08001ab2:    bd80        ..      POP      {r7,pc}
    gpio_init
        0x08001ab4:    b570        p.      PUSH     {r4-r6,lr}
        0x08001ab6:    780b        .x      LDRB     r3,[r1,#0]
        0x08001ab8:    2b03        .+      CMP      r3,#3
        0x08001aba:    d001        ..      BEQ      0x8001ac0 ; gpio_init + 12
        0x08001abc:    224f        O"      MOVS     r2,#0x4f
        0x08001abe:    e000        ..      B        0x8001ac2 ; gpio_init + 14
        0x08001ac0:    220f        ."      MOVS     r2,#0xf
        0x08001ac2:    43d2        .C      MVNS     r2,r2
        0x08001ac4:    1e5c        \.      SUBS     r4,r3,#1
        0x08001ac6:    1e65        e.      SUBS     r5,r4,#1
        0x08001ac8:    41ac        .A      SBCS     r4,r4,r5
        0x08001aca:    0064        d.      LSLS     r4,r4,#1
        0x08001acc:    1912        ..      ADDS     r2,r2,r4
        0x08001ace:    784c        Lx      LDRB     r4,[r1,#1]
        0x08001ad0:    1e65        e.      SUBS     r5,r4,#1
        0x08001ad2:    426e        nB      RSBS     r6,r5,#0
        0x08001ad4:    416e        nA      ADCS     r6,r6,r5
        0x08001ad6:    00b5        ..      LSLS     r5,r6,#2
        0x08001ad8:    1952        R.      ADDS     r2,r2,r5
        0x08001ada:    1ea4        ..      SUBS     r4,r4,#2
        0x08001adc:    4265        eB      RSBS     r5,r4,#0
        0x08001ade:    4165        eA      ADCS     r5,r5,r4
        0x08001ae0:    00ec        ..      LSLS     r4,r5,#3
        0x08001ae2:    1912        ..      ADDS     r2,r2,r4
        0x08001ae4:    2809        .(      CMP      r0,#9
        0x08001ae6:    d807        ..      BHI      0x8001af8 ; gpio_init + 68
        0x08001ae8:    2501        .%      MOVS     r5,#1
        0x08001aea:    4085        .@      LSLS     r5,r5,r0
        0x08001aec:    4c23        #L      LDR      r4,[pc,#140] ; [0x8001b7c] = 0x40105034
        0x08001aee:    2b02        .+      CMP      r3,#2
        0x08001af0:    d10f        ..      BNE      0x8001b12 ; gpio_init + 94
        0x08001af2:    6823        #h      LDR      r3,[r4,#0]
        0x08001af4:    43ab        .C      BICS     r3,r3,r5
        0x08001af6:    e00e        ..      B        0x8001b16 ; gpio_init + 98
        0x08001af8:    2810        .(      CMP      r0,#0x10
        0x08001afa:    d81b        ..      BHI      0x8001b34 ; gpio_init + 128
        0x08001afc:    4604        .F      MOV      r4,r0
        0x08001afe:    3c0a        .<      SUBS     r4,r4,#0xa
        0x08001b00:    b2e4        ..      UXTB     r4,r4
        0x08001b02:    2601        .&      MOVS     r6,#1
        0x08001b04:    40a6        .@      LSLS     r6,r6,r4
        0x08001b06:    4c1c        .L      LDR      r4,[pc,#112] ; [0x8001b78] = 0x4010384a
        0x08001b08:    7825        %x      LDRB     r5,[r4,#0]
        0x08001b0a:    2b02        .+      CMP      r3,#2
        0x08001b0c:    d014        ..      BEQ      0x8001b38 ; gpio_init + 132
        0x08001b0e:    4335        5C      ORRS     r5,r5,r6
        0x08001b10:    e013        ..      B        0x8001b3a ; gpio_init + 134
        0x08001b12:    6823        #h      LDR      r3,[r4,#0]
        0x08001b14:    432b        +C      ORRS     r3,r3,r5
        0x08001b16:    6023        #`      STR      r3,[r4,#0]
        0x08001b18:    0783        ..      LSLS     r3,r0,#30
        0x08001b1a:    0edb        ..      LSRS     r3,r3,#27
        0x08001b1c:    25ff        .%      MOVS     r5,#0xff
        0x08001b1e:    409d        .@      LSLS     r5,r5,r3
        0x08001b20:    260c        .&      MOVS     r6,#0xc
        0x08001b22:    4006        .@      ANDS     r6,r6,r0
        0x08001b24:    19a4        ..      ADDS     r4,r4,r6
        0x08001b26:    68a6        .h      LDR      r6,[r4,#8]
        0x08001b28:    43ae        .C      BICS     r6,r6,r5
        0x08001b2a:    b2d2        ..      UXTB     r2,r2
        0x08001b2c:    409a        .@      LSLS     r2,r2,r3
        0x08001b2e:    4332        2C      ORRS     r2,r2,r6
        0x08001b30:    60a2        .`      STR      r2,[r4,#8]
        0x08001b32:    e007        ..      B        0x8001b44 ; gpio_init + 144
        0x08001b34:    2001        .       MOVS     r0,#1
        0x08001b36:    bd70        p.      POP      {r4-r6,pc}
        0x08001b38:    43b5        .C      BICS     r5,r5,r6
        0x08001b3a:    7025        %p      STRB     r5,[r4,#0]
        0x08001b3c:    1903        ..      ADDS     r3,r0,r4
        0x08001b3e:    1f9b        ..      SUBS     r3,r3,#6
        0x08001b40:    781c        .x      LDRB     r4,[r3,#0]
        0x08001b42:    701a        .p      STRB     r2,[r3,#0]
        0x08001b44:    780b        .x      LDRB     r3,[r1,#0]
        0x08001b46:    2200        ."      MOVS     r2,#0
        0x08001b48:    2b02        .+      CMP      r3,#2
        0x08001b4a:    d112        ..      BNE      0x8001b72 ; gpio_init + 190
        0x08001b4c:    2810        .(      CMP      r0,#0x10
        0x08001b4e:    d810        ..      BHI      0x8001b72 ; gpio_init + 190
        0x08001b50:    280c        .(      CMP      r0,#0xc
        0x08001b52:    d00e        ..      BEQ      0x8001b72 ; gpio_init + 190
        0x08001b54:    280c        .(      CMP      r0,#0xc
        0x08001b56:    d900        ..      BLS      0x8001b5a ; gpio_init + 166
        0x08001b58:    1e40        @.      SUBS     r0,r0,#1
        0x08001b5a:    0640        @.      LSLS     r0,r0,#25
        0x08001b5c:    0e00        ..      LSRS     r0,r0,#24
        0x08001b5e:    7889        .x      LDRB     r1,[r1,#2]
        0x08001b60:    4081        .@      LSLS     r1,r1,r0
        0x08001b62:    2303        .#      MOVS     r3,#3
        0x08001b64:    4083        .@      LSLS     r3,r3,r0
        0x08001b66:    4805        .H      LDR      r0,[pc,#20] ; [0x8001b7c] = 0x40105034
        0x08001b68:    1f00        ..      SUBS     r0,r0,#4
        0x08001b6a:    6804        .h      LDR      r4,[r0,#0]
        0x08001b6c:    439c        .C      BICS     r4,r4,r3
        0x08001b6e:    430c        .C      ORRS     r4,r4,r1
        0x08001b70:    6004        .`      STR      r4,[r0,#0]
        0x08001b72:    4610        .F      MOV      r0,r2
        0x08001b74:    bd70        p.      POP      {r4-r6,pc}
        0x08001b76:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.12_0
        0x08001b78:    4010384a    J8.@    DCD    1074804810
    __arm_cp.12_1
        0x08001b7c:    40105034    4P.@    DCD    1074810932
    $t
    gpio_irq_hdl
        0x08001b80:    b580        ..      PUSH     {r7,lr}
        0x08001b82:    0080        ..      LSLS     r0,r0,#2
        0x08001b84:    490d        .I      LDR      r1,[pc,#52] ; [0x8001bbc] = 0x2000199c
        0x08001b86:    5808        .X      LDR      r0,[r1,r0]
        0x08001b88:    2800        .(      CMP      r0,#0
        0x08001b8a:    d000        ..      BEQ      0x8001b8e ; gpio_irq_hdl + 14
        0x08001b8c:    4780        .G      BLX      r0
        0x08001b8e:    bd80        ..      POP      {r7,pc}
    gpio_isr
        0x08001b90:    b570        p.      PUSH     {r4-r6,lr}
        0x08001b92:    4809        .H      LDR      r0,[pc,#36] ; [0x8001bb8] = 0x40104038
        0x08001b94:    6805        .h      LDR      r5,[r0,#0]
        0x08001b96:    2400        .$      MOVS     r4,#0
        0x08001b98:    4e08        .N      LDR      r6,[pc,#32] ; [0x8001bbc] = 0x2000199c
        0x08001b9a:    e004        ..      B        0x8001ba6 ; gpio_isr + 22
        0x08001b9c:    1d24        $.      ADDS     r4,r4,#4
        0x08001b9e:    0428        (.      LSLS     r0,r5,#16
        0x08001ba0:    0c45        E.      LSRS     r5,r0,#17
        0x08001ba2:    2c40        @,      CMP      r4,#0x40
        0x08001ba4:    d006        ..      BEQ      0x8001bb4 ; gpio_isr + 36
        0x08001ba6:    07e8        ..      LSLS     r0,r5,#31
        0x08001ba8:    d0f8        ..      BEQ      0x8001b9c ; gpio_isr + 12
        0x08001baa:    5930        0Y      LDR      r0,[r6,r4]
        0x08001bac:    2800        .(      CMP      r0,#0
        0x08001bae:    d0f5        ..      BEQ      0x8001b9c ; gpio_isr + 12
        0x08001bb0:    4780        .G      BLX      r0
        0x08001bb2:    e7f3        ..      B        0x8001b9c ; gpio_isr + 12
        0x08001bb4:    bd70        p.      POP      {r4-r6,pc}
        0x08001bb6:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.15_0
        0x08001bb8:    40104038    8@.@    DCD    1074806840
    __arm_cp.15_1
        0x08001bbc:    2000199c    ...     DCD    536877468
    $t
    hal_clk_init
        0x08001bc0:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08001bc2:    b081        ..      SUB      sp,sp,#4
        0x08001bc4:    4604        .F      MOV      r4,r0
        0x08001bc6:    f7fff883    ....    BL       clock_init ; 0x8000cd0
        0x08001bca:    f7fff893    ....    BL       clock_xtal_type_get ; 0x8000cf4
        0x08001bce:    1e41        A.      SUBS     r1,r0,#1
        0x08001bd0:    4188        .A      SBCS     r0,r0,r1
        0x08001bd2:    4937        7I      LDR      r1,[pc,#220] ; [0x8001cb0] = 0x20001990
        0x08001bd4:    7008        .p      STRB     r0,[r1,#0]
        0x08001bd6:    f001fa27    ..'.    BL       pll_ana_clk_config ; 0x8003028
        0x08001bda:    2601        .&      MOVS     r6,#1
        0x08001bdc:    2c05        .,      CMP      r4,#5
        0x08001bde:    d815        ..      BHI      0x8001c0c ; hal_clk_init + 76
        0x08001be0:    4d34        4M      LDR      r5,[pc,#208] ; [0x8001cb4] = 0x632ea00
        0x08001be2:    00a0        ..      LSLS     r0,r4,#2
        0x08001be4:    a102        ..      ADR      r1,{pc}+0xc ; 0x8001bf0
        0x08001be6:    5809        .X      LDR      r1,[r1,r0]
        0x08001be8:    4630        0F      MOV      r0,r6
        0x08001bea:    462c        ,F      MOV      r4,r5
        0x08001bec:    468f        .F      MOV      pc,r1
        0x08001bee:    46c0        .F      MOV      r8,r8
    $d
        0x08001bf0:    08001c23    #...    DCD    134224931
        0x08001bf4:    08001c09    ....    DCD    134224905
        0x08001bf8:    08001c19    ....    DCD    134224921
        0x08001bfc:    08001c1d    ....    DCD    134224925
        0x08001c00:    08001c0d    ....    DCD    134224909
        0x08001c04:    08001c29    )...    DCD    134224937
    $t
        0x08001c08:    4c2d        -L      LDR      r4,[pc,#180] ; [0x8001cc0] = 0x3197500
        0x08001c0a:    e00f        ..      B        0x8001c2c ; hal_clk_init + 108
        0x08001c0c:    2000        .       MOVS     r0,#0
        0x08001c0e:    4c2a        *L      LDR      r4,[pc,#168] ; [0x8001cb8] = 0xf42400
        0x08001c10:    4d2a        *M      LDR      r5,[pc,#168] ; [0x8001cbc] = 0x1e84800
        0x08001c12:    2800        .(      CMP      r0,#0
        0x08001c14:    d10d        ..      BNE      0x8001c32 ; hal_clk_init + 114
        0x08001c16:    e049        I.      B        0x8001cac ; hal_clk_init + 236
        0x08001c18:    4c29        )L      LDR      r4,[pc,#164] ; [0x8001cc0] = 0x3197500
        0x08001c1a:    e000        ..      B        0x8001c1e ; hal_clk_init + 94
        0x08001c1c:    4c27        'L      LDR      r4,[pc,#156] ; [0x8001cbc] = 0x1e84800
        0x08001c1e:    4630        0F      MOV      r0,r6
        0x08001c20:    4625        %F      MOV      r5,r4
        0x08001c22:    2800        .(      CMP      r0,#0
        0x08001c24:    d042        B.      BEQ      0x8001cac ; hal_clk_init + 236
        0x08001c26:    e004        ..      B        0x8001c32 ; hal_clk_init + 114
        0x08001c28:    4c23        #L      LDR      r4,[pc,#140] ; [0x8001cb8] = 0xf42400
        0x08001c2a:    4d24        $M      LDR      r5,[pc,#144] ; [0x8001cbc] = 0x1e84800
        0x08001c2c:    4630        0F      MOV      r0,r6
        0x08001c2e:    2800        .(      CMP      r0,#0
        0x08001c30:    d03c        <.      BEQ      0x8001cac ; hal_clk_init + 236
        0x08001c32:    2002        .       MOVS     r0,#2
        0x08001c34:    4f1f        .O      LDR      r7,[pc,#124] ; [0x8001cb4] = 0x632ea00
        0x08001c36:    42bd        .B      CMP      r5,r7
        0x08001c38:    d00b        ..      BEQ      0x8001c52 ; hal_clk_init + 146
        0x08001c3a:    4921        !I      LDR      r1,[pc,#132] ; [0x8001cc0] = 0x3197500
        0x08001c3c:    428d        .B      CMP      r5,r1
        0x08001c3e:    4631        1F      MOV      r1,r6
        0x08001c40:    d008        ..      BEQ      0x8001c54 ; hal_clk_init + 148
        0x08001c42:    481e        .H      LDR      r0,[pc,#120] ; [0x8001cbc] = 0x1e84800
        0x08001c44:    4285        .B      CMP      r5,r0
        0x08001c46:    d128        (.      BNE      0x8001c9a ; hal_clk_init + 218
        0x08001c48:    2001        .       MOVS     r0,#1
        0x08001c4a:    4631        1F      MOV      r1,r6
        0x08001c4c:    2900        .)      CMP      r1,#0
        0x08001c4e:    d103        ..      BNE      0x8001c58 ; hal_clk_init + 152
        0x08001c50:    e007        ..      B        0x8001c62 ; hal_clk_init + 162
        0x08001c52:    4631        1F      MOV      r1,r6
        0x08001c54:    2900        .)      CMP      r1,#0
        0x08001c56:    d004        ..      BEQ      0x8001c62 ; hal_clk_init + 162
        0x08001c58:    4629        )F      MOV      r1,r5
        0x08001c5a:    f7fefee1    ....    BL       clk_mcu_set ; 0x8000a20
        0x08001c5e:    4819        .H      LDR      r0,[pc,#100] ; [0x8001cc4] = 0x200015c8
        0x08001c60:    6005        .`      STR      r5,[r0,#0]
        0x08001c62:    4819        .H      LDR      r0,[pc,#100] ; [0x8001cc8] = 0x31974ff
        0x08001c64:    4284        .B      CMP      r4,r0
        0x08001c66:    dc09        ..      BGT      0x8001c7c ; hal_clk_init + 188
        0x08001c68:    4813        .H      LDR      r0,[pc,#76] ; [0x8001cb8] = 0xf42400
        0x08001c6a:    4284        .B      CMP      r4,r0
        0x08001c6c:    d002        ..      BEQ      0x8001c74 ; hal_clk_init + 180
        0x08001c6e:    4813        .H      LDR      r0,[pc,#76] ; [0x8001cbc] = 0x1e84800
        0x08001c70:    4284        .B      CMP      r4,r0
        0x08001c72:    d117        ..      BNE      0x8001ca4 ; hal_clk_init + 228
        0x08001c74:    2001        .       MOVS     r0,#1
        0x08001c76:    2e00        ..      CMP      r6,#0
        0x08001c78:    d018        ..      BEQ      0x8001cac ; hal_clk_init + 236
        0x08001c7a:    e007        ..      B        0x8001c8c ; hal_clk_init + 204
        0x08001c7c:    2002        .       MOVS     r0,#2
        0x08001c7e:    4910        .I      LDR      r1,[pc,#64] ; [0x8001cc0] = 0x3197500
        0x08001c80:    428c        .B      CMP      r4,r1
        0x08001c82:    d001        ..      BEQ      0x8001c88 ; hal_clk_init + 200
        0x08001c84:    42bc        .B      CMP      r4,r7
        0x08001c86:    d10d        ..      BNE      0x8001ca4 ; hal_clk_init + 228
        0x08001c88:    2e00        ..      CMP      r6,#0
        0x08001c8a:    d00f        ..      BEQ      0x8001cac ; hal_clk_init + 236
        0x08001c8c:    4621        !F      MOV      r1,r4
        0x08001c8e:    f7feffab    ....    BL       clk_sclk_set ; 0x8000be8
        0x08001c92:    480e        .H      LDR      r0,[pc,#56] ; [0x8001ccc] = 0x200015cc
        0x08001c94:    6004        .`      STR      r4,[r0,#0]
        0x08001c96:    b001        ..      ADD      sp,sp,#4
        0x08001c98:    bdf0        ..      POP      {r4-r7,pc}
        0x08001c9a:    2001        .       MOVS     r0,#1
        0x08001c9c:    2100        .!      MOVS     r1,#0
        0x08001c9e:    2900        .)      CMP      r1,#0
        0x08001ca0:    d1da        ..      BNE      0x8001c58 ; hal_clk_init + 152
        0x08001ca2:    e7de        ..      B        0x8001c62 ; hal_clk_init + 162
        0x08001ca4:    2001        .       MOVS     r0,#1
        0x08001ca6:    2600        .&      MOVS     r6,#0
        0x08001ca8:    2e00        ..      CMP      r6,#0
        0x08001caa:    d1ef        ..      BNE      0x8001c8c ; hal_clk_init + 204
        0x08001cac:    b001        ..      ADD      sp,sp,#4
        0x08001cae:    bdf0        ..      POP      {r4-r7,pc}
    $d
    __arm_cp.0_0
        0x08001cb0:    20001990    ...     DCD    536877456
    __arm_cp.0_1
        0x08001cb4:    0632ea00    ..2.    DCD    104000000
    __arm_cp.0_2
        0x08001cb8:    00f42400    .$..    DCD    16000000
    __arm_cp.0_3
        0x08001cbc:    01e84800    .H..    DCD    32000000
    __arm_cp.0_4
        0x08001cc0:    03197500    .u..    DCD    52000000
    __arm_cp.0_5
        0x08001cc4:    200015c8    ...     DCD    536876488
    __arm_cp.0_6
        0x08001cc8:    031974ff    .t..    DCD    51999999
    __arm_cp.0_7
        0x08001ccc:    200015cc    ...     DCD    536876492
    $t
    hal_dma_get_state
        0x08001cd0:    2141        A!      MOVS     r1,#0x41
        0x08001cd2:    5c40        @\      LDRB     r0,[r0,r1]
        0x08001cd4:    4770        pG      BX       lr
        0x08001cd6:    0000        ..      MOVS     r0,r0
    hal_dma_init
        0x08001cd8:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08001cda:    b085        ..      SUB      sp,sp,#0x14
        0x08001cdc:    2800        .(      CMP      r0,#0
        0x08001cde:    d100        ..      BNE      0x8001ce2 ; hal_dma_init + 10
        0x08001ce0:    e092        ..      B        0x8001e08 ; hal_dma_init + 304
        0x08001ce2:    4605        .F      MOV      r5,r0
        0x08001ce4:    6800        .h      LDR      r0,[r0,#0]
        0x08001ce6:    4cf5        .L      LDR      r4,[pc,#980] ; [0x80020bc] = 0x40100000
        0x08001ce8:    42a0        .B      CMP      r0,r4
        0x08001cea:    d000        ..      BEQ      0x8001cee ; hal_dma_init + 22
        0x08001cec:    e1ae        ..      B        0x800204c ; hal_dma_init + 884
        0x08001cee:    686e        nh      LDR      r6,[r5,#4]
        0x08001cf0:    2e04        ..      CMP      r6,#4
        0x08001cf2:    d300        ..      BCC      0x8001cf6 ; hal_dma_init + 30
        0x08001cf4:    e1af        ..      B        0x8002056 ; hal_dma_init + 894
        0x08001cf6:    68e8        .h      LDR      r0,[r5,#0xc]
        0x08001cf8:    210c        .!      MOVS     r1,#0xc
        0x08001cfa:    4001        .@      ANDS     r1,r1,r0
        0x08001cfc:    290c        .)      CMP      r1,#0xc
        0x08001cfe:    d100        ..      BNE      0x8001d02 ; hal_dma_init + 42
        0x08001d00:    e1ae        ..      B        0x8002060 ; hal_dma_init + 904
        0x08001d02:    2160        `!      MOVS     r1,#0x60
        0x08001d04:    4001        .@      ANDS     r1,r1,r0
        0x08001d06:    2960        `)      CMP      r1,#0x60
        0x08001d08:    d100        ..      BNE      0x8001d0c ; hal_dma_init + 52
        0x08001d0a:    e1ae        ..      B        0x800206a ; hal_dma_init + 914
        0x08001d0c:    2103        .!      MOVS     r1,#3
        0x08001d0e:    01ca        ..      LSLS     r2,r1,#7
        0x08001d10:    4603        .F      MOV      r3,r0
        0x08001d12:    4013        .@      ANDS     r3,r3,r2
        0x08001d14:    4293        .B      CMP      r3,r2
        0x08001d16:    d100        ..      BNE      0x8001d1a ; hal_dma_init + 66
        0x08001d18:    e1ac        ..      B        0x8002074 ; hal_dma_init + 924
        0x08001d1a:    0249        I.      LSLS     r1,r1,#9
        0x08001d1c:    4008        .@      ANDS     r0,r0,r1
        0x08001d1e:    4288        .B      CMP      r0,r1
        0x08001d20:    d100        ..      BNE      0x8001d24 ; hal_dma_init + 76
        0x08001d22:    e1ac        ..      B        0x800207e ; hal_dma_init + 934
        0x08001d24:    4629        )F      MOV      r1,r5
        0x08001d26:    3140        @1      ADDS     r1,r1,#0x40
        0x08001d28:    2000        .       MOVS     r0,#0
        0x08001d2a:    7008        .p      STRB     r0,[r1,#0]
        0x08001d2c:    2002        .       MOVS     r0,#2
        0x08001d2e:    9102        ..      STR      r1,[sp,#8]
        0x08001d30:    7048        Hp      STRB     r0,[r1,#1]
        0x08001d32:    4620         F      MOV      r0,r4
        0x08001d34:    4631        1F      MOV      r1,r6
        0x08001d36:    f7fff993    ....    BL       dma_disable_channel ; 0x8001060
        0x08001d3a:    4620         F      MOV      r0,r4
        0x08001d3c:    4631        1F      MOV      r1,r6
        0x08001d3e:    f7fff9ef    ....    BL       dma_is_active_channel ; 0x8001120
        0x08001d42:    2800        .(      CMP      r0,#0
        0x08001d44:    d1f9        ..      BNE      0x8001d3a ; hal_dma_init + 98
        0x08001d46:    2200        ."      MOVS     r2,#0
        0x08001d48:    4620         F      MOV      r0,r4
        0x08001d4a:    4631        1F      MOV      r1,r6
        0x08001d4c:    9203        ..      STR      r2,[sp,#0xc]
        0x08001d4e:    f7fffb0d    ....    BL       dma_set_int_en ; 0x800136c
        0x08001d52:    4620         F      MOV      r0,r4
        0x08001d54:    4631        1F      MOV      r1,r6
        0x08001d56:    f7fff9b5    ....    BL       dma_disable_it_tfr ; 0x80010c4
        0x08001d5a:    4620         F      MOV      r0,r4
        0x08001d5c:    4631        1F      MOV      r1,r6
        0x08001d5e:    f7fff989    ....    BL       dma_disable_it_block ; 0x8001074
        0x08001d62:    4620         F      MOV      r0,r4
        0x08001d64:    4631        1F      MOV      r1,r6
        0x08001d66:    f7fff999    ....    BL       dma_disable_it_error ; 0x800109c
        0x08001d6a:    4620         F      MOV      r0,r4
        0x08001d6c:    4631        1F      MOV      r1,r6
        0x08001d6e:    f7fff99f    ....    BL       dma_disable_it_src_tran ; 0x80010b0
        0x08001d72:    4620         F      MOV      r0,r4
        0x08001d74:    4631        1F      MOV      r1,r6
        0x08001d76:    f7fff987    ....    BL       dma_disable_it_dst_tran ; 0x8001088
        0x08001d7a:    4620         F      MOV      r0,r4
        0x08001d7c:    4631        1F      MOV      r1,r6
        0x08001d7e:    f7fff965    ..e.    BL       dma_clear_it_tfr ; 0x800104c
        0x08001d82:    4620         F      MOV      r0,r4
        0x08001d84:    4631        1F      MOV      r1,r6
        0x08001d86:    f7fff939    ..9.    BL       dma_clear_it_block ; 0x8000ffc
        0x08001d8a:    4620         F      MOV      r0,r4
        0x08001d8c:    4631        1F      MOV      r1,r6
        0x08001d8e:    f7fff949    ..I.    BL       dma_clear_it_error ; 0x8001024
        0x08001d92:    4620         F      MOV      r0,r4
        0x08001d94:    4631        1F      MOV      r1,r6
        0x08001d96:    f7fff94f    ..O.    BL       dma_clear_it_src_tran ; 0x8001038
        0x08001d9a:    4620         F      MOV      r0,r4
        0x08001d9c:    4631        1F      MOV      r1,r6
        0x08001d9e:    f7fff937    ..7.    BL       dma_clear_it_dst_tran ; 0x8001010
        0x08001da2:    68a8        .h      LDR      r0,[r5,#8]
        0x08001da4:    1e47        G.      SUBS     r7,r0,#1
        0x08001da6:    2f0a        ./      CMP      r7,#0xa
        0x08001da8:    d300        ..      BCC      0x8001dac ; hal_dma_init + 212
        0x08001daa:    e16d        m.      B        0x8002088 ; hal_dma_init + 944
        0x08001dac:    4620         F      MOV      r0,r4
        0x08001dae:    4631        1F      MOV      r1,r6
        0x08001db0:    f7fff9b6    ....    BL       dma_is_active_channel ; 0x8001120
        0x08001db4:    2800        .(      CMP      r0,#0
        0x08001db6:    d173        s.      BNE      0x8001ea0 ; hal_dma_init + 456
        0x08001db8:    2f09        ./      CMP      r7,#9
        0x08001dba:    d871        q.      BHI      0x8001ea0 ; hal_dma_init + 456
        0x08001dbc:    2300        .#      MOVS     r3,#0
        0x08001dbe:    00b8        ..      LSLS     r0,r7,#2
        0x08001dc0:    a102        ..      ADR      r1,{pc}+0xc ; 0x8001dcc
        0x08001dc2:    5808        .X      LDR      r0,[r1,r0]
        0x08001dc4:    461a        .F      MOV      r2,r3
        0x08001dc6:    461f        .F      MOV      r7,r3
        0x08001dc8:    9304        ..      STR      r3,[sp,#0x10]
        0x08001dca:    4687        .F      MOV      pc,r0
    $d
        0x08001dcc:    08001df5    ....    DCD    134225397
        0x08001dd0:    08001e29    )...    DCD    134225449
        0x08001dd4:    08001e3f    ?...    DCD    134225471
        0x08001dd8:    08001e0d    ....    DCD    134225421
        0x08001ddc:    08001e79    y...    DCD    134225529
        0x08001de0:    08001e5d    ]...    DCD    134225501
        0x08001de4:    08001e67    g...    DCD    134225511
        0x08001de8:    08001e53    S...    DCD    134225491
        0x08001dec:    08001e6f    o...    DCD    134225519
        0x08001df0:    08001e21    !...    DCD    134225441
    $t
        0x08001df4:    2700        .'      MOVS     r7,#0
        0x08001df6:    4620         F      MOV      r0,r4
        0x08001df8:    4631        1F      MOV      r1,r6
        0x08001dfa:    463a        :F      MOV      r2,r7
        0x08001dfc:    f7fffac4    ....    BL       dma_set_linked_list_loc ; 0x8001388
        0x08001e00:    463a        :F      MOV      r2,r7
        0x08001e02:    463b        ;F      MOV      r3,r7
        0x08001e04:    9704        ..      STR      r7,[sp,#0x10]
        0x08001e06:    e037        7.      B        0x8001e78 ; hal_dma_init + 416
        0x08001e08:    2701        .'      MOVS     r7,#1
        0x08001e0a:    e11c        ..      B        0x8002046 ; hal_dma_init + 878
        0x08001e0c:    2700        .'      MOVS     r7,#0
        0x08001e0e:    4620         F      MOV      r0,r4
        0x08001e10:    4631        1F      MOV      r1,r6
        0x08001e12:    463a        :F      MOV      r2,r7
        0x08001e14:    f7fffab8    ....    BL       dma_set_linked_list_loc ; 0x8001388
        0x08001e18:    463a        :F      MOV      r2,r7
        0x08001e1a:    2301        .#      MOVS     r3,#1
        0x08001e1c:    9304        ..      STR      r3,[sp,#0x10]
        0x08001e1e:    e02b        +.      B        0x8001e78 ; hal_dma_init + 416
        0x08001e20:    2201        ."      MOVS     r2,#1
        0x08001e22:    4617        .F      MOV      r7,r2
        0x08001e24:    9b04        ..      LDR      r3,[sp,#0x10]
        0x08001e26:    e027        '.      B        0x8001e78 ; hal_dma_init + 416
        0x08001e28:    2700        .'      MOVS     r7,#0
        0x08001e2a:    4620         F      MOV      r0,r4
        0x08001e2c:    4631        1F      MOV      r1,r6
        0x08001e2e:    463a        :F      MOV      r2,r7
        0x08001e30:    f7fffaaa    ....    BL       dma_set_linked_list_loc ; 0x8001388
        0x08001e34:    463a        :F      MOV      r2,r7
        0x08001e36:    2001        .       MOVS     r0,#1
        0x08001e38:    9004        ..      STR      r0,[sp,#0x10]
        0x08001e3a:    463b        ;F      MOV      r3,r7
        0x08001e3c:    e01c        ..      B        0x8001e78 ; hal_dma_init + 416
        0x08001e3e:    2700        .'      MOVS     r7,#0
        0x08001e40:    4620         F      MOV      r0,r4
        0x08001e42:    4631        1F      MOV      r1,r6
        0x08001e44:    463a        :F      MOV      r2,r7
        0x08001e46:    f7fffa9f    ....    BL       dma_set_linked_list_loc ; 0x8001388
        0x08001e4a:    463a        :F      MOV      r2,r7
        0x08001e4c:    2301        .#      MOVS     r3,#1
        0x08001e4e:    9704        ..      STR      r7,[sp,#0x10]
        0x08001e50:    e012        ..      B        0x8001e78 ; hal_dma_init + 416
        0x08001e52:    2201        ."      MOVS     r2,#1
        0x08001e54:    9804        ..      LDR      r0,[sp,#0x10]
        0x08001e56:    4607        .F      MOV      r7,r0
        0x08001e58:    4603        .F      MOV      r3,r0
        0x08001e5a:    e00d        ..      B        0x8001e78 ; hal_dma_init + 416
        0x08001e5c:    2701        .'      MOVS     r7,#1
        0x08001e5e:    9804        ..      LDR      r0,[sp,#0x10]
        0x08001e60:    4602        .F      MOV      r2,r0
        0x08001e62:    4603        .F      MOV      r3,r0
        0x08001e64:    e008        ..      B        0x8001e78 ; hal_dma_init + 416
        0x08001e66:    2701        .'      MOVS     r7,#1
        0x08001e68:    9a04        ..      LDR      r2,[sp,#0x10]
        0x08001e6a:    463b        ;F      MOV      r3,r7
        0x08001e6c:    e004        ..      B        0x8001e78 ; hal_dma_init + 416
        0x08001e6e:    2201        ."      MOVS     r2,#1
        0x08001e70:    9804        ..      LDR      r0,[sp,#0x10]
        0x08001e72:    4607        .F      MOV      r7,r0
        0x08001e74:    4603        .F      MOV      r3,r0
        0x08001e76:    9204        ..      STR      r2,[sp,#0x10]
        0x08001e78:    9301        ..      STR      r3,[sp,#4]
        0x08001e7a:    4620         F      MOV      r0,r4
        0x08001e7c:    4631        1F      MOV      r1,r6
        0x08001e7e:    f7fffb1d    ....    BL       dma_set_src_linked_list_en ; 0x80014bc
        0x08001e82:    4620         F      MOV      r0,r4
        0x08001e84:    4631        1F      MOV      r1,r6
        0x08001e86:    463a        :F      MOV      r2,r7
        0x08001e88:    f7fff9d2    ....    BL       dma_set_dst_linked_list_en ; 0x8001230
        0x08001e8c:    4620         F      MOV      r0,r4
        0x08001e8e:    4631        1F      MOV      r1,r6
        0x08001e90:    9a01        ..      LDR      r2,[sp,#4]
        0x08001e92:    f7fffb25    ..%.    BL       dma_set_src_realod_en ; 0x80014e0
        0x08001e96:    4620         F      MOV      r0,r4
        0x08001e98:    4631        1F      MOV      r1,r6
        0x08001e9a:    9a04        ..      LDR      r2,[sp,#0x10]
        0x08001e9c:    f7fff9d8    ....    BL       dma_set_dst_reload_en ; 0x8001250
        0x08001ea0:    69ea        .i      LDR      r2,[r5,#0x1c]
        0x08001ea2:    4620         F      MOV      r0,r4
        0x08001ea4:    4631        1F      MOV      r1,r6
        0x08001ea6:    f7fffa6f    ..o.    BL       dma_set_linked_list_loc ; 0x8001388
        0x08001eaa:    68e8        .h      LDR      r0,[r5,#0xc]
        0x08001eac:    0640        @.      LSLS     r0,r0,#25
        0x08001eae:    0f42        B.      LSRS     r2,r0,#29
        0x08001eb0:    4620         F      MOV      r0,r4
        0x08001eb2:    4631        1F      MOV      r1,r6
        0x08001eb4:    f7fffb42    ..B.    BL       dma_set_src_tr_width ; 0x800153c
        0x08001eb8:    68e8        .h      LDR      r0,[r5,#0xc]
        0x08001eba:    0700        ..      LSLS     r0,r0,#28
        0x08001ebc:    0f42        B.      LSRS     r2,r0,#29
        0x08001ebe:    4620         F      MOV      r0,r4
        0x08001ec0:    4631        1F      MOV      r1,r6
        0x08001ec2:    f7fffa17    ....    BL       dma_set_dst_tr_width ; 0x80012f4
        0x08001ec6:    68e8        .h      LDR      r0,[r5,#0xc]
        0x08001ec8:    0540        @.      LSLS     r0,r0,#21
        0x08001eca:    0f82        ..      LSRS     r2,r0,#30
        0x08001ecc:    4620         F      MOV      r0,r4
        0x08001ece:    4631        1F      MOV      r1,r6
        0x08001ed0:    f7fffa72    ..r.    BL       dma_set_src_addr_inc ; 0x80013b8
        0x08001ed4:    68e8        .h      LDR      r0,[r5,#0xc]
        0x08001ed6:    05c0        ..      LSLS     r0,r0,#23
        0x08001ed8:    0f82        ..      LSRS     r2,r0,#30
        0x08001eda:    4620         F      MOV      r0,r4
        0x08001edc:    4631        1F      MOV      r1,r6
        0x08001ede:    f7fff957    ..W.    BL       dma_set_dst_addr_inc ; 0x8001190
        0x08001ee2:    68e8        .h      LDR      r0,[r5,#0xc]
        0x08001ee4:    03c0        ..      LSLS     r0,r0,#15
        0x08001ee6:    0f42        B.      LSRS     r2,r0,#29
        0x08001ee8:    4620         F      MOV      r0,r4
        0x08001eea:    4631        1F      MOV      r1,r6
        0x08001eec:    f7fffa74    ..t.    BL       dma_set_src_burst_length ; 0x80013d8
        0x08001ef0:    68e8        .h      LDR      r0,[r5,#0xc]
        0x08001ef2:    0480        ..      LSLS     r0,r0,#18
        0x08001ef4:    0f42        B.      LSRS     r2,r0,#29
        0x08001ef6:    4620         F      MOV      r0,r4
        0x08001ef8:    4631        1F      MOV      r1,r6
        0x08001efa:    f7fff959    ..Y.    BL       dma_set_dst_burst_length ; 0x80011b0
        0x08001efe:    68e8        .h      LDR      r0,[r5,#0xc]
        0x08001f00:    0380        ..      LSLS     r0,r0,#14
        0x08001f02:    0fc2        ..      LSRS     r2,r0,#31
        0x08001f04:    4620         F      MOV      r0,r4
        0x08001f06:    4631        1F      MOV      r1,r6
        0x08001f08:    f7fffa84    ....    BL       dma_set_src_gather_en ; 0x8001414
        0x08001f0c:    6a2a        *j      LDR      r2,[r5,#0x20]
        0x08001f0e:    0b10        ..      LSRS     r0,r2,#12
        0x08001f10:    d000        ..      BEQ      0x8001f14 ; hal_dma_init + 572
        0x08001f12:    e0be        ..      B        0x8002092 ; hal_dma_init + 954
        0x08001f14:    6a68        hj      LDR      r0,[r5,#0x24]
        0x08001f16:    0d00        ..      LSRS     r0,r0,#20
        0x08001f18:    d000        ..      BEQ      0x8001f1c ; hal_dma_init + 580
        0x08001f1a:    e0bf        ..      B        0x800209c ; hal_dma_init + 964
        0x08001f1c:    2701        .'      MOVS     r7,#1
        0x08001f1e:    0338        8.      LSLS     r0,r7,#12
        0x08001f20:    9004        ..      STR      r0,[sp,#0x10]
        0x08001f22:    4620         F      MOV      r0,r4
        0x08001f24:    4631        1F      MOV      r1,r6
        0x08001f26:    f7fffa67    ..g.    BL       dma_set_src_gather_cnt ; 0x80013f8
        0x08001f2a:    6a6a        jj      LDR      r2,[r5,#0x24]
        0x08001f2c:    4620         F      MOV      r0,r4
        0x08001f2e:    4631        1F      MOV      r1,r6
        0x08001f30:    f7fffa80    ....    BL       dma_set_src_gather_interval ; 0x8001434
        0x08001f34:    68e8        .h      LDR      r0,[r5,#0xc]
        0x08001f36:    0340        @.      LSLS     r0,r0,#13
        0x08001f38:    0fc2        ..      LSRS     r2,r0,#31
        0x08001f3a:    4620         F      MOV      r0,r4
        0x08001f3c:    4631        1F      MOV      r1,r6
        0x08001f3e:    f7fff9a3    ....    BL       dma_set_dst_scatter_en ; 0x8001288
        0x08001f42:    6aaa        .j      LDR      r2,[r5,#0x28]
        0x08001f44:    9804        ..      LDR      r0,[sp,#0x10]
        0x08001f46:    4282        .B      CMP      r2,r0
        0x08001f48:    d300        ..      BCC      0x8001f4c ; hal_dma_init + 628
        0x08001f4a:    e0ac        ..      B        0x80020a6 ; hal_dma_init + 974
        0x08001f4c:    9704        ..      STR      r7,[sp,#0x10]
        0x08001f4e:    0538        8.      LSLS     r0,r7,#20
        0x08001f50:    6ae9        .j      LDR      r1,[r5,#0x2c]
        0x08001f52:    4281        .B      CMP      r1,r0
        0x08001f54:    9f03        ..      LDR      r7,[sp,#0xc]
        0x08001f56:    d300        ..      BCC      0x8001f5a ; hal_dma_init + 642
        0x08001f58:    e0aa        ..      B        0x80020b0 ; hal_dma_init + 984
        0x08001f5a:    4620         F      MOV      r0,r4
        0x08001f5c:    4631        1F      MOV      r1,r6
        0x08001f5e:    f7fff985    ....    BL       dma_set_dst_scatter_cnt ; 0x800126c
        0x08001f62:    6aea        .j      LDR      r2,[r5,#0x2c]
        0x08001f64:    4620         F      MOV      r0,r4
        0x08001f66:    4631        1F      MOV      r1,r6
        0x08001f68:    f7fff99e    ....    BL       dma_set_dst_scatter_interval ; 0x80012a8
        0x08001f6c:    68e8        .h      LDR      r0,[r5,#0xc]
        0x08001f6e:    0240        @.      LSLS     r0,r0,#9
        0x08001f70:    0f42        B.      LSRS     r2,r0,#29
        0x08001f72:    4620         F      MOV      r0,r4
        0x08001f74:    4631        1F      MOV      r1,r6
        0x08001f76:    f7fff9e9    ....    BL       dma_set_flowctrl ; 0x800134c
        0x08001f7a:    8aa8        ..      LDRH     r0,[r5,#0x14]
        0x08001f7c:    2207        ."      MOVS     r2,#7
        0x08001f7e:    4002        .@      ANDS     r2,r2,r0
        0x08001f80:    4620         F      MOV      r0,r4
        0x08001f82:    4631        1F      MOV      r1,r6
        0x08001f84:    f7fff8ec    ....    BL       dma_set_channel_priority ; 0x8001160
        0x08001f88:    8aa8        ..      LDRH     r0,[r5,#0x14]
        0x08001f8a:    0700        ..      LSLS     r0,r0,#28
        0x08001f8c:    0fc2        ..      LSRS     r2,r0,#31
        0x08001f8e:    4620         F      MOV      r0,r4
        0x08001f90:    4631        1F      MOV      r1,r6
        0x08001f92:    f7fffa81    ....    BL       dma_set_src_handshake_type ; 0x8001498
        0x08001f96:    8aa8        ..      LDRH     r0,[r5,#0x14]
        0x08001f98:    06c0        ..      LSLS     r0,r0,#27
        0x08001f9a:    0fc2        ..      LSRS     r2,r0,#31
        0x08001f9c:    4620         F      MOV      r0,r4
        0x08001f9e:    4631        1F      MOV      r1,r6
        0x08001fa0:    f7fff936    ..6.    BL       dma_set_dst_handshake_type ; 0x8001210
        0x08001fa4:    8aa8        ..      LDRH     r0,[r5,#0x14]
        0x08001fa6:    0700        ..      LSLS     r0,r0,#28
        0x08001fa8:    d40b        ..      BMI      0x8001fc2 ; hal_dma_init + 746
        0x08001faa:    8aea        ..      LDRH     r2,[r5,#0x16]
        0x08001fac:    4620         F      MOV      r0,r4
        0x08001fae:    4631        1F      MOV      r1,r6
        0x08001fb0:    f7fffa52    ..R.    BL       dma_set_src_handshake_if ; 0x8001458
        0x08001fb4:    7eaa        .~      LDRB     r2,[r5,#0x1a]
        0x08001fb6:    9804        ..      LDR      r0,[sp,#0x10]
        0x08001fb8:    4002        .@      ANDS     r2,r2,r0
        0x08001fba:    4620         F      MOV      r0,r4
        0x08001fbc:    4631        1F      MOV      r1,r6
        0x08001fbe:    f7fffa5b    ..[.    BL       dma_set_src_handshake_polarity ; 0x8001478
        0x08001fc2:    8aa8        ..      LDRH     r0,[r5,#0x14]
        0x08001fc4:    06c0        ..      LSLS     r0,r0,#27
        0x08001fc6:    d40b        ..      BMI      0x8001fe0 ; hal_dma_init + 776
        0x08001fc8:    8b2a        *.      LDRH     r2,[r5,#0x18]
        0x08001fca:    4620         F      MOV      r0,r4
        0x08001fcc:    4631        1F      MOV      r1,r6
        0x08001fce:    f7fff8ff    ....    BL       dma_set_dst_handshake_if ; 0x80011d0
        0x08001fd2:    7ea8        .~      LDRB     r0,[r5,#0x1a]
        0x08001fd4:    0780        ..      LSLS     r0,r0,#30
        0x08001fd6:    0fc2        ..      LSRS     r2,r0,#31
        0x08001fd8:    4620         F      MOV      r0,r4
        0x08001fda:    4631        1F      MOV      r1,r6
        0x08001fdc:    f7fff908    ....    BL       dma_set_dst_handshake_polarity ; 0x80011f0
        0x08001fe0:    7ea8        .~      LDRB     r0,[r5,#0x1a]
        0x08001fe2:    06c0        ..      LSLS     r0,r0,#27
        0x08001fe4:    0fc2        ..      LSRS     r2,r0,#31
        0x08001fe6:    4620         F      MOV      r0,r4
        0x08001fe8:    4631        1F      MOV      r1,r6
        0x08001fea:    f7fffa97    ....    BL       dma_set_src_status_update_en ; 0x800151c
        0x08001fee:    7ea8        .~      LDRB     r0,[r5,#0x1a]
        0x08001ff0:    0680        ..      LSLS     r0,r0,#26
        0x08001ff2:    0fc2        ..      LSRS     r2,r0,#31
        0x08001ff4:    4620         F      MOV      r0,r4
        0x08001ff6:    4631        1F      MOV      r1,r6
        0x08001ff8:    f7fff96e    ..n.    BL       dma_set_dst_status_update_en ; 0x80012d8
        0x08001ffc:    7ea8        .~      LDRB     r0,[r5,#0x1a]
        0x08001ffe:    06c0        ..      LSLS     r0,r0,#27
        0x08002000:    463a        :F      MOV      r2,r7
        0x08002002:    d500        ..      BPL      0x8002006 ; hal_dma_init + 814
        0x08002004:    6b2a        *k      LDR      r2,[r5,#0x30]
        0x08002006:    4620         F      MOV      r0,r4
        0x08002008:    4631        1F      MOV      r1,r6
        0x0800200a:    f7fffa7b    ..{.    BL       dma_set_src_status_addr ; 0x8001504
        0x0800200e:    7ea8        .~      LDRB     r0,[r5,#0x1a]
        0x08002010:    0680        ..      LSLS     r0,r0,#26
        0x08002012:    463a        :F      MOV      r2,r7
        0x08002014:    d500        ..      BPL      0x8002018 ; hal_dma_init + 832
        0x08002016:    6b6a        jk      LDR      r2,[r5,#0x34]
        0x08002018:    4620         F      MOV      r0,r4
        0x0800201a:    4631        1F      MOV      r1,r6
        0x0800201c:    f7fff952    ..R.    BL       dma_set_dst_status_addr ; 0x80012c4
        0x08002020:    7ea8        .~      LDRB     r0,[r5,#0x1a]
        0x08002022:    0640        @.      LSLS     r0,r0,#25
        0x08002024:    0fc2        ..      LSRS     r2,r0,#31
        0x08002026:    4620         F      MOV      r0,r4
        0x08002028:    4631        1F      MOV      r1,r6
        0x0800202a:    f7fff971    ..q.    BL       dma_set_fifo_mode ; 0x8001310
        0x0800202e:    7ea8        .~      LDRB     r0,[r5,#0x1a]
        0x08002030:    09c2        ..      LSRS     r2,r0,#7
        0x08002032:    4620         F      MOV      r0,r4
        0x08002034:    4631        1F      MOV      r1,r6
        0x08002036:    f7fff979    ..y.    BL       dma_set_flow_control_mode ; 0x800132c
        0x0800203a:    4620         F      MOV      r0,r4
        0x0800203c:    f7fff858    ..X.    BL       dma_enable_global ; 0x80010f0
        0x08002040:    9802        ..      LDR      r0,[sp,#8]
        0x08002042:    9904        ..      LDR      r1,[sp,#0x10]
        0x08002044:    7041        Ap      STRB     r1,[r0,#1]
        0x08002046:    4638        8F      MOV      r0,r7
        0x08002048:    b005        ..      ADD      sp,sp,#0x14
        0x0800204a:    bdf0        ..      POP      {r4-r7,pc}
        0x0800204c:    206d        m       MOVS     r0,#0x6d
        0x0800204e:    491c        .I      LDR      r1,[pc,#112] ; [0x80020c0] = 0x8004af6
        0x08002050:    a21c        ..      ADR      r2,{pc}+0x74 ; 0x80020c4
        0x08002052:    f7fefc11    ....    BL       __assert_func ; 0x8000878
        0x08002056:    206e        n       MOVS     r0,#0x6e
        0x08002058:    4919        .I      LDR      r1,[pc,#100] ; [0x80020c0] = 0x8004af6
        0x0800205a:    a220         .      ADR      r2,{pc}+0x82 ; 0x80020dc
        0x0800205c:    f7fefc0c    ....    BL       __assert_func ; 0x8000878
        0x08002060:    2070        p       MOVS     r0,#0x70
        0x08002062:    4917        .I      LDR      r1,[pc,#92] ; [0x80020c0] = 0x8004af6
        0x08002064:    4a36        6J      LDR      r2,[pc,#216] ; [0x8002140] = 0x80049e9
        0x08002066:    f7fefc07    ....    BL       __assert_func ; 0x8000878
        0x0800206a:    2071        q       MOVS     r0,#0x71
        0x0800206c:    4914        .I      LDR      r1,[pc,#80] ; [0x80020c0] = 0x8004af6
        0x0800206e:    4a33        3J      LDR      r2,[pc,#204] ; [0x800213c] = 0x80049b8
        0x08002070:    f7fefc02    ....    BL       __assert_func ; 0x8000878
        0x08002074:    2072        r       MOVS     r0,#0x72
        0x08002076:    4912        .I      LDR      r1,[pc,#72] ; [0x80020c0] = 0x8004af6
        0x08002078:    4a2f        /J      LDR      r2,[pc,#188] ; [0x8002138] = 0x8004982
        0x0800207a:    f7fefbfd    ....    BL       __assert_func ; 0x8000878
        0x0800207e:    2073        s       MOVS     r0,#0x73
        0x08002080:    490f        .I      LDR      r1,[pc,#60] ; [0x80020c0] = 0x8004af6
        0x08002082:    4a2c        ,J      LDR      r2,[pc,#176] ; [0x8002134] = 0x800494c
        0x08002084:    f7fefbf8    ....    BL       __assert_func ; 0x8000878
        0x08002088:    2098        .       MOVS     r0,#0x98
        0x0800208a:    490d        .I      LDR      r1,[pc,#52] ; [0x80020c0] = 0x8004af6
        0x0800208c:    a219        ..      ADR      r2,{pc}+0x68 ; 0x80020f4
        0x0800208e:    f7fefbf3    ....    BL       __assert_func ; 0x8000878
        0x08002092:    20a6        .       MOVS     r0,#0xa6
        0x08002094:    490a        .I      LDR      r1,[pc,#40] ; [0x80020c0] = 0x8004af6
        0x08002096:    4a23        #J      LDR      r2,[pc,#140] ; [0x8002124] = 0x8004a92
        0x08002098:    f7fefbee    ....    BL       __assert_func ; 0x8000878
        0x0800209c:    20a7        .       MOVS     r0,#0xa7
        0x0800209e:    4908        .I      LDR      r1,[pc,#32] ; [0x80020c0] = 0x8004af6
        0x080020a0:    4a21        !J      LDR      r2,[pc,#132] ; [0x8002128] = 0x8004a1a
        0x080020a2:    f7fefbe9    ....    BL       __assert_func ; 0x8000878
        0x080020a6:    20ac        .       MOVS     r0,#0xac
        0x080020a8:    4905        .I      LDR      r1,[pc,#20] ; [0x80020c0] = 0x8004af6
        0x080020aa:    4a20         J      LDR      r2,[pc,#128] ; [0x800212c] = 0x8004ac3
        0x080020ac:    f7fefbe4    ....    BL       __assert_func ; 0x8000878
        0x080020b0:    20ad        .       MOVS     r0,#0xad
        0x080020b2:    4903        .I      LDR      r1,[pc,#12] ; [0x80020c0] = 0x8004af6
        0x080020b4:    4a1e        .J      LDR      r2,[pc,#120] ; [0x8002130] = 0x8004a55
        0x080020b6:    f7fefbdf    ....    BL       __assert_func ; 0x8000878
        0x080020ba:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.0_0
        0x080020bc:    40100000    ...@    DCD    1074790400
    __arm_cp.0_1
        0x080020c0:    08004af6    .J..    DCD    134236918
        0x080020c4:    445f5349    IS_D    DCD    1147097929
        0x080020c8:    495f414d    MA_I    DCD    1230979405
        0x080020cc:    4154534e    NSTA    DCD    1096045390
        0x080020d0:    2845434e    NCE(    DCD    675627854
        0x080020d4:    78616d64    dmax    DCD    2019650916
        0x080020d8:    00000029    )...    DCD    41
        0x080020dc:    445f5349    IS_D    DCD    1147097929
        0x080020e0:    435f414d    MA_C    DCD    1130316109
        0x080020e4:    4e4e4148    HANN    DCD    1313751368
        0x080020e8:    63284c45    EL(c    DCD    1663585349
        0x080020ec:    786e6168    hanx    DCD    2020499816
        0x080020f0:    00000029    )...    DCD    41
        0x080020f4:    445f5349    IS_D    DCD    1147097929
        0x080020f8:    545f414d    MA_T    DCD    1415528781
        0x080020fc:    534e4152    RANS    DCD    1397637458
        0x08002100:    5f524546    FER_    DCD    1599227206
        0x08002104:    45505954    TYPE    DCD    1162893652
        0x08002108:    6d646828    (hdm    DCD    1835296808
        0x0800210c:    693e2d61    a->i    DCD    1765682529
        0x08002110:    2e74696e    nit.    DCD    779381102
        0x08002114:    6e617274    tran    DCD    1851880052
        0x08002118:    72656673    sfer    DCD    1919247987
        0x0800211c:    7079745f    _typ    DCD    1887007839
        0x08002120:    00002965    e)..    DCD    10597
    __arm_cp.0_5
        0x08002124:    08004a92    .J..    DCD    134236818
    __arm_cp.0_6
        0x08002128:    08004a1a    .J..    DCD    134236698
    __arm_cp.0_7
        0x0800212c:    08004ac3    .J..    DCD    134236867
    __arm_cp.0_8
        0x08002130:    08004a55    UJ..    DCD    134236757
    __arm_cp.0_9
        0x08002134:    0800494c    LI..    DCD    134236492
    __arm_cp.0_10
        0x08002138:    08004982    .I..    DCD    134236546
    __arm_cp.0_11
        0x0800213c:    080049b8    .I..    DCD    134236600
    __arm_cp.0_12
        0x08002140:    080049e9    .I..    DCD    134236649
    $t
    hal_dma_init_struct_init
        0x08002144:    2800        .(      CMP      r0,#0
        0x08002146:    d029        ).      BEQ      0x800219c ; hal_dma_init_struct_init + 88
        0x08002148:    4601        .F      MOV      r1,r0
        0x0800214a:    2000        .       MOVS     r0,#0
        0x0800214c:    6008        .`      STR      r0,[r1,#0]
        0x0800214e:    2209        ."      MOVS     r2,#9
        0x08002150:    828a        ..      STRH     r2,[r1,#0x14]
        0x08002152:    2208        ."      MOVS     r2,#8
        0x08002154:    824a        J.      STRH     r2,[r1,#0x12]
        0x08002156:    2201        ."      MOVS     r2,#1
        0x08002158:    604a        J`      STR      r2,[r1,#4]
        0x0800215a:    6188        .a      STR      r0,[r1,#0x18]
        0x0800215c:    61c8        .a      STR      r0,[r1,#0x1c]
        0x0800215e:    6208        .b      STR      r0,[r1,#0x20]
        0x08002160:    6248        Hb      STR      r0,[r1,#0x24]
        0x08002162:    6288        .b      STR      r0,[r1,#0x28]
        0x08002164:    62c8        .b      STR      r0,[r1,#0x2c]
        0x08002166:    6308        .c      STR      r0,[r1,#0x30]
        0x08002168:    68ca        .h      LDR      r2,[r1,#0xc]
        0x0800216a:    4b0d        .K      LDR      r3,[pc,#52] ; [0x80021a0] = 0xffffe000
        0x0800216c:    4013        .@      ANDS     r3,r3,r2
        0x0800216e:    60cb        .`      STR      r3,[r1,#0xc]
        0x08002170:    7d8a        .}      LDRB     r2,[r1,#0x16]
        0x08002172:    2303        .#      MOVS     r3,#3
        0x08002174:    4013        .@      ANDS     r3,r3,r2
        0x08002176:    758b        .u      STRB     r3,[r1,#0x16]
        0x08002178:    7dca        .}      LDRB     r2,[r1,#0x17]
        0x0800217a:    23c0        .#      MOVS     r3,#0xc0
        0x0800217c:    4013        .@      ANDS     r3,r3,r2
        0x0800217e:    75cb        .u      STRB     r3,[r1,#0x17]
        0x08002180:    688a        .h      LDR      r2,[r1,#8]
        0x08002182:    4b08        .K      LDR      r3,[pc,#32] ; [0x80021a4] = 0xe7880000
        0x08002184:    4013        .@      ANDS     r3,r3,r2
        0x08002186:    2205        ."      MOVS     r2,#5
        0x08002188:    0212        ..      LSLS     r2,r2,#8
        0x0800218a:    189a        ..      ADDS     r2,r3,r2
        0x0800218c:    608a        .`      STR      r2,[r1,#8]
        0x0800218e:    8a0a        ..      LDRH     r2,[r1,#0x10]
        0x08002190:    2318        .#      MOVS     r3,#0x18
        0x08002192:    4313        .C      ORRS     r3,r3,r2
        0x08002194:    2207        ."      MOVS     r2,#7
        0x08002196:    4393        .C      BICS     r3,r3,r2
        0x08002198:    820b        ..      STRH     r3,[r1,#0x10]
        0x0800219a:    4770        pG      BX       lr
        0x0800219c:    2001        .       MOVS     r0,#1
        0x0800219e:    4770        pG      BX       lr
    $d
    __arm_cp.3_0
        0x080021a0:    ffffe000    ....    DCD    4294959104
    __arm_cp.3_1
        0x080021a4:    e7880000    ....    DCD    3884449792
    $t
    hal_dma_poll_transfer
        0x080021a8:    b5f0        ..      PUSH     {r4-r7,lr}
        0x080021aa:    b081        ..      SUB      sp,sp,#4
        0x080021ac:    4604        .F      MOV      r4,r0
        0x080021ae:    c860        `.      LDM      r0!,{r5,r6}
        0x080021b0:    3808        .8      SUBS     r0,r0,#8
        0x080021b2:    4607        .F      MOV      r7,r0
        0x080021b4:    3740        @7      ADDS     r7,r7,#0x40
        0x080021b6:    4628        (F      MOV      r0,r5
        0x080021b8:    4631        1F      MOV      r1,r6
        0x080021ba:    f7feffb1    ....    BL       dma_is_active_channel ; 0x8001120
        0x080021be:    2800        .(      CMP      r0,#0
        0x080021c0:    d1f9        ..      BNE      0x80021b6 ; hal_dma_poll_transfer + 14
        0x080021c2:    7b20         {      LDRB     r0,[r4,#0xc]
        0x080021c4:    07c0        ..      LSLS     r0,r0,#31
        0x080021c6:    d005        ..      BEQ      0x80021d4 ; hal_dma_poll_transfer + 44
        0x080021c8:    4628        (F      MOV      r0,r5
        0x080021ca:    4631        1F      MOV      r1,r6
        0x080021cc:    f7feff9c    ....    BL       dma_get_raw_tfr ; 0x8001108
        0x080021d0:    2800        .(      CMP      r0,#0
        0x080021d2:    d007        ..      BEQ      0x80021e4 ; hal_dma_poll_transfer + 60
        0x080021d4:    2001        .       MOVS     r0,#1
        0x080021d6:    7078        xp      STRB     r0,[r7,#1]
        0x080021d8:    2000        .       MOVS     r0,#0
        0x080021da:    6620         f      STR      r0,[r4,#0x60]
        0x080021dc:    2100        .!      MOVS     r1,#0
        0x080021de:    7039        9p      STRB     r1,[r7,#0]
        0x080021e0:    b001        ..      ADD      sp,sp,#4
        0x080021e2:    bdf0        ..      POP      {r4-r7,pc}
        0x080021e4:    2004        .       MOVS     r0,#4
        0x080021e6:    7078        xp      STRB     r0,[r7,#1]
        0x080021e8:    2001        .       MOVS     r0,#1
        0x080021ea:    e7f6        ..      B        0x80021da ; hal_dma_poll_transfer + 50
    hal_dma_start
        0x080021ec:    b5f0        ..      PUSH     {r4-r7,lr}
        0x080021ee:    b085        ..      SUB      sp,sp,#0x14
        0x080021f0:    4607        .F      MOV      r7,r0
        0x080021f2:    2040        @       MOVS     r0,#0x40
        0x080021f4:    5c3c        <\      LDRB     r4,[r7,r0]
        0x080021f6:    2002        .       MOVS     r0,#2
        0x080021f8:    2c01        .,      CMP      r4,#1
        0x080021fa:    d039        9.      BEQ      0x8002270 ; hal_dma_start + 132
        0x080021fc:    683c        <h      LDR      r4,[r7,#0]
        0x080021fe:    9404        ..      STR      r4,[sp,#0x10]
        0x08002200:    687d        }h      LDR      r5,[r7,#4]
        0x08002202:    463e        >F      MOV      r6,r7
        0x08002204:    3640        @6      ADDS     r6,r6,#0x40
        0x08002206:    2401        .$      MOVS     r4,#1
        0x08002208:    7034        4p      STRB     r4,[r6,#0]
        0x0800220a:    7874        tx      LDRB     r4,[r6,#1]
        0x0800220c:    2c01        .,      CMP      r4,#1
        0x0800220e:    d12d        -.      BNE      0x800226c ; hal_dma_start + 128
        0x08002210:    980a        ..      LDR      r0,[sp,#0x28]
        0x08002212:    9003        ..      STR      r0,[sp,#0xc]
        0x08002214:    2002        .       MOVS     r0,#2
        0x08002216:    7070        pp      STRB     r0,[r6,#1]
        0x08002218:    2600        .&      MOVS     r6,#0
        0x0800221a:    663e        >f      STR      r6,[r7,#0x60]
        0x0800221c:    9702        ..      STR      r7,[sp,#8]
        0x0800221e:    9c04        ..      LDR      r4,[sp,#0x10]
        0x08002220:    4620         F      MOV      r0,r4
        0x08002222:    460f        .F      MOV      r7,r1
        0x08002224:    4629        )F      MOV      r1,r5
        0x08002226:    9201        ..      STR      r2,[sp,#4]
        0x08002228:    463a        :F      MOV      r2,r7
        0x0800222a:    461f        .F      MOV      r7,r3
        0x0800222c:    f7fff8ba    ....    BL       dma_set_src_addr ; 0x80013a4
        0x08002230:    4620         F      MOV      r0,r4
        0x08002232:    4629        )F      MOV      r1,r5
        0x08002234:    9a01        ..      LDR      r2,[sp,#4]
        0x08002236:    f7feffa1    ....    BL       dma_set_dst_addr ; 0x800117c
        0x0800223a:    4620         F      MOV      r0,r4
        0x0800223c:    4629        )F      MOV      r1,r5
        0x0800223e:    463a        :F      MOV      r2,r7
        0x08002240:    f7feff7c    ..|.    BL       dma_set_block_transfer_size ; 0x800113c
        0x08002244:    4620         F      MOV      r0,r4
        0x08002246:    4629        )F      MOV      r1,r5
        0x08002248:    f7fefecc    ....    BL       dma_clear_block_done_flag ; 0x8000fe4
        0x0800224c:    9803        ..      LDR      r0,[sp,#0xc]
        0x0800224e:    9902        ..      LDR      r1,[sp,#8]
        0x08002250:    6388        .c      STR      r0,[r1,#0x38]
        0x08002252:    63ce        .c      STR      r6,[r1,#0x3c]
        0x08002254:    4620         F      MOV      r0,r4
        0x08002256:    4629        )F      MOV      r1,r5
        0x08002258:    4632        2F      MOV      r2,r6
        0x0800225a:    f7fff887    ....    BL       dma_set_int_en ; 0x800136c
        0x0800225e:    4620         F      MOV      r0,r4
        0x08002260:    4629        )F      MOV      r1,r5
        0x08002262:    f7feff39    ..9.    BL       dma_enable_channel ; 0x80010d8
        0x08002266:    4630        0F      MOV      r0,r6
        0x08002268:    b005        ..      ADD      sp,sp,#0x14
        0x0800226a:    bdf0        ..      POP      {r4-r7,pc}
        0x0800226c:    2100        .!      MOVS     r1,#0
        0x0800226e:    7031        1p      STRB     r1,[r6,#0]
        0x08002270:    b005        ..      ADD      sp,sp,#0x14
        0x08002272:    bdf0        ..      POP      {r4-r7,pc}
    hal_dualtimer_delay_us
        0x08002274:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x08002276:    b082        ..      SUB      sp,sp,#8
        0x08002278:    4605        .F      MOV      r5,r0
        0x0800227a:    f7fefbcd    ....    BL       clk_mcu_get ; 0x8000a18
        0x0800227e:    490a        .I      LDR      r1,[pc,#40] ; [0x80022a8] = 0xf4240
        0x08002280:    f002f958    ..X.    BL       __aeabi_uidiv ; 0x8004534
        0x08002284:    4604        .F      MOV      r4,r0
        0x08002286:    436c        lC      MULS     r4,r5,r4
        0x08002288:    d00b        ..      BEQ      0x80022a2 ; hal_dualtimer_delay_us + 46
        0x0800228a:    2001        .       MOVS     r0,#1
        0x0800228c:    f7fff96e    ..n.    BL       dualtimer_get_value ; 0x800156c
        0x08002290:    4605        .F      MOV      r5,r0
        0x08002292:    2001        .       MOVS     r0,#1
        0x08002294:    f7fff96a    ..j.    BL       dualtimer_get_value ; 0x800156c
        0x08002298:    9001        ..      STR      r0,[sp,#4]
        0x0800229a:    9801        ..      LDR      r0,[sp,#4]
        0x0800229c:    1a28        (.      SUBS     r0,r5,r0
        0x0800229e:    42a0        .B      CMP      r0,r4
        0x080022a0:    d3f7        ..      BCC      0x8002292 ; hal_dualtimer_delay_us + 30
        0x080022a2:    b002        ..      ADD      sp,sp,#8
        0x080022a4:    bdb0        ..      POP      {r4,r5,r7,pc}
        0x080022a6:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.5_0
        0x080022a8:    000f4240    @B..    DCD    1000000
    $t
    hal_dualtimer_init
        0x080022ac:    b570        p.      PUSH     {r4-r6,lr}
        0x080022ae:    b082        ..      SUB      sp,sp,#8
        0x080022b0:    f7fff97a    ..z.    BL       dualtimer_init ; 0x80015a8
        0x080022b4:    466d        mF      MOV      r5,sp
        0x080022b6:    4628        (F      MOV      r0,r5
        0x080022b8:    f7fff950    ..P.    BL       dualtimer_get_default_config ; 0x800155c
        0x080022bc:    2401        .$      MOVS     r4,#1
        0x080022be:    702c        ,p      STRB     r4,[r5,#0]
        0x080022c0:    806c        l.      STRH     r4,[r5,#2]
        0x080022c2:    2600        .&      MOVS     r6,#0
        0x080022c4:    4628        (F      MOV      r0,r5
        0x080022c6:    4631        1F      MOV      r1,r6
        0x080022c8:    f7fff972    ..r.    BL       dualtimer_set_config ; 0x80015b0
        0x080022cc:    4628        (F      MOV      r0,r5
        0x080022ce:    f7fff945    ..E.    BL       dualtimer_get_default_config ; 0x800155c
        0x080022d2:    70ee        .p      STRB     r6,[r5,#3]
        0x080022d4:    702c        ,p      STRB     r4,[r5,#0]
        0x080022d6:    4628        (F      MOV      r0,r5
        0x080022d8:    4621        !F      MOV      r1,r4
        0x080022da:    f7fff969    ..i.    BL       dualtimer_set_config ; 0x80015b0
        0x080022de:    4630        0F      MOV      r0,r6
        0x080022e0:    f7fff982    ....    BL       dualtimer_start ; 0x80015e8
        0x080022e4:    4620         F      MOV      r0,r4
        0x080022e6:    f7fff97f    ....    BL       dualtimer_start ; 0x80015e8
        0x080022ea:    4803        .H      LDR      r0,[pc,#12] ; [0x80022f8] = 0xe000e280
        0x080022ec:    2110        .!      MOVS     r1,#0x10
        0x080022ee:    6001        .`      STR      r1,[r0,#0]
        0x080022f0:    4802        .H      LDR      r0,[pc,#8] ; [0x80022fc] = 0xe000e100
        0x080022f2:    6001        .`      STR      r1,[r0,#0]
        0x080022f4:    b002        ..      ADD      sp,sp,#8
        0x080022f6:    bd70        p.      POP      {r4-r6,pc}
    $d
    __arm_cp.0_0
        0x080022f8:    e000e280    ....    DCD    3758154368
    __arm_cp.0_1
        0x080022fc:    e000e100    ....    DCD    3758153984
    $t
    hal_fft_init
        0x08002300:    b580        ..      PUSH     {r7,lr}
        0x08002302:    f7fffaa5    ....    BL       fft_dev_init ; 0x8001850
        0x08002306:    4802        .H      LDR      r0,[pc,#8] ; [0x8002310] = 0x8002d29
        0x08002308:    f7fffadc    ....    BL       fft_irq_callback_set ; 0x80018c4
        0x0800230c:    bd80        ..      POP      {r7,pc}
        0x0800230e:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.1_0
        0x08002310:    08002d29    )-..    DCD    134229289
    $t
    hal_fft_set_config
        0x08002314:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08002316:    b08b        ..      SUB      sp,sp,#0x2c
        0x08002318:    2807        .(      CMP      r0,#7
        0x0800231a:    d900        ..      BLS      0x800231e ; hal_fft_set_config + 10
        0x0800231c:    e06d        m.      B        0x80023fa ; hal_fft_set_config + 230
        0x0800231e:    460c        .F      MOV      r4,r1
        0x08002320:    4478        xD      ADD      r0,r0,pc
        0x08002322:    7900        .y      LDRB     r0,[r0,#4]
        0x08002324:    0040        @.      LSLS     r0,r0,#1
        0x08002326:    4487        .D      ADD      pc,pc,r0
    $d
        0x08002328:    0330032a    *.0.    DCD    53478186
        0x0800232c:    5e9f6a24    $j.^    DCD    1587505700
    $t
        0x08002330:    2c00        .,      CMP      r4,#0
        0x08002332:    d100        ..      BNE      0x8002336 ; hal_fft_set_config + 34
        0x08002334:    e061        a.      B        0x80023fa ; hal_fft_set_config + 230
        0x08002336:    6860        `h      LDR      r0,[r4,#4]
        0x08002338:    0b01        ..      LSRS     r1,r0,#12
        0x0800233a:    4a6b        kJ      LDR      r2,[pc,#428] ; [0x80024e8] = 0x40011
        0x0800233c:    4291        .B      CMP      r1,r2
        0x0800233e:    d15c        \.      BNE      0x80023fa ; hal_fft_set_config + 230
        0x08002340:    7861        ax      LDRB     r1,[r4,#1]
        0x08002342:    0500        ..      LSLS     r0,r0,#20
        0x08002344:    0d40        @.      LSRS     r0,r0,#21
        0x08002346:    2903        .)      CMP      r1,#3
        0x08002348:    d100        ..      BNE      0x800234c ; hal_fft_set_config + 56
        0x0800234a:    e13f        ?.      B        0x80025cc ; 0x80025cc
        0x0800234c:    2902        .)      CMP      r1,#2
        0x0800234e:    d100        ..      BNE      0x8002352 ; hal_fft_set_config + 62
        0x08002350:    e12e        ..      B        0x80025b0 ; 0x80025b0
        0x08002352:    2901        .)      CMP      r1,#1
        0x08002354:    d151        Q.      BNE      0x80023fa ; hal_fft_set_config + 230
        0x08002356:    7821        !x      LDRB     r1,[r4,#0]
        0x08002358:    1e4a        J.      SUBS     r2,r1,#1
        0x0800235a:    4191        .A      SBCS     r1,r1,r2
        0x0800235c:    0149        I.      LSLS     r1,r1,#5
        0x0800235e:    4a63        cJ      LDR      r2,[pc,#396] ; [0x80024ec] = 0x40010004
        0x08002360:    6813        .h      LDR      r3,[r2,#0]
        0x08002362:    4c63        cL      LDR      r4,[pc,#396] ; [0x80024f0] = 0xfffe001f
        0x08002364:    401c        .@      ANDS     r4,r4,r3
        0x08002366:    1861        a.      ADDS     r1,r4,r1
        0x08002368:    0180        ..      LSLS     r0,r0,#6
        0x0800236a:    1808        ..      ADDS     r0,r1,r0
        0x0800236c:    6010        .`      STR      r0,[r2,#0]
        0x0800236e:    b00b        ..      ADD      sp,sp,#0x2c
        0x08002370:    bdf0        ..      POP      {r4-r7,pc}
        0x08002372:    8820         .      LDRH     r0,[r4,#0]
        0x08002374:    07c1        ..      LSLS     r1,r0,#31
        0x08002376:    d000        ..      BEQ      0x800237a ; hal_fft_set_config + 102
        0x08002378:    e086        ..      B        0x8002488 ; hal_fft_set_config + 372
        0x0800237a:    2000        .       MOVS     r0,#0
        0x0800237c:    e1d5        ..      B        0x800272a ; 0x800272a
        0x0800237e:    8825        %.      LDRH     r5,[r4,#0]
        0x08002380:    07e8        ..      LSLS     r0,r5,#31
        0x08002382:    d000        ..      BEQ      0x8002386 ; hal_fft_set_config + 114
        0x08002384:    e0b6        ..      B        0x80024f4 ; 0x80024f4
        0x08002386:    2000        .       MOVS     r0,#0
        0x08002388:    e0d1        ..      B        0x800252e ; 0x800252e
        0x0800238a:    8860        `.      LDRH     r0,[r4,#2]
        0x0800238c:    283f        ?(      CMP      r0,#0x3f
        0x0800238e:    dd00        ..      BLE      0x8002392 ; hal_fft_set_config + 126
        0x08002390:    e0d7        ..      B        0x8002542 ; 0x8002542
        0x08002392:    1e80        ..      SUBS     r0,r0,#2
        0x08002394:    281e        .(      CMP      r0,#0x1e
        0x08002396:    d900        ..      BLS      0x800239a ; hal_fft_set_config + 134
        0x08002398:    e142        B.      B        0x8002620 ; 0x8002620
        0x0800239a:    0040        @.      LSLS     r0,r0,#1
        0x0800239c:    4478        xD      ADD      r0,r0,pc
        0x0800239e:    8880        ..      LDRH     r0,[r0,#4]
        0x080023a0:    0040        @.      LSLS     r0,r0,#1
        0x080023a2:    4487        .D      ADD      pc,pc,r0
    $d
        0x080023a4:    013d001e    ..=.    DCD    20774942
        0x080023a8:    013d0131    1.=.    DCD    20775217
        0x080023ac:    013d013d    =.=.    DCD    20775229
        0x080023b0:    013d0135    5.=.    DCD    20775221
        0x080023b4:    013d013d    =.=.    DCD    20775229
        0x080023b8:    013d013d    =.=.    DCD    20775229
        0x080023bc:    013d013d    =.=.    DCD    20775229
        0x080023c0:    013d0133    3.=.    DCD    20775219
        0x080023c4:    013d013d    =.=.    DCD    20775229
        0x080023c8:    013d013d    =.=.    DCD    20775229
        0x080023cc:    013d013d    =.=.    DCD    20775229
        0x080023d0:    013d013d    =.=.    DCD    20775229
        0x080023d4:    013d013d    =.=.    DCD    20775229
        0x080023d8:    013d013d    =.=.    DCD    20775229
        0x080023dc:    013d013d    =.=.    DCD    20775229
        0x080023e0:    012f        /.      DCW    303
    $t
        0x080023e2:    2001        .       MOVS     r0,#1
        0x080023e4:    e11d        ..      B        0x8002622 ; 0x8002622
        0x080023e6:    6860        `h      LDR      r0,[r4,#4]
        0x080023e8:    f7fffb16    ....    BL       fft_user_fft_outbuf_set ; 0x8001a18
        0x080023ec:    6820         h      LDR      r0,[r4,#0]
        0x080023ee:    f7fffb07    ....    BL       fft_user_fft_inbuf_set ; 0x8001a00
        0x080023f2:    8961        a.      LDRH     r1,[r4,#0xa]
        0x080023f4:    8920         .      LDRH     r0,[r4,#8]
        0x080023f6:    f7fffaef    ....    BL       fft_user_fft_frm_cfg ; 0x80019d8
        0x080023fa:    b00b        ..      ADD      sp,sp,#0x2c
        0x080023fc:    bdf0        ..      POP      {r4-r7,pc}
        0x080023fe:    7823        #x      LDRB     r3,[r4,#0]
        0x08002400:    07d8        ..      LSLS     r0,r3,#31
        0x08002402:    d100        ..      BNE      0x8002406 ; hal_fft_set_config + 242
        0x08002404:    e253        S.      B        0x80028ae ; 0x80028ae
        0x08002406:    88a0        ..      LDRH     r0,[r4,#4]
        0x08002408:    2505        .%      MOVS     r5,#5
        0x0800240a:    283f        ?(      CMP      r0,#0x3f
        0x0800240c:    dd00        ..      BLE      0x8002410 ; hal_fft_set_config + 252
        0x0800240e:    e0b7        ..      B        0x8002580 ; 0x8002580
        0x08002410:    1e80        ..      SUBS     r0,r0,#2
        0x08002412:    281e        .(      CMP      r0,#0x1e
        0x08002414:    d900        ..      BLS      0x8002418 ; hal_fft_set_config + 260
        0x08002416:    e192        ..      B        0x800273e ; 0x800273e
        0x08002418:    0040        @.      LSLS     r0,r0,#1
        0x0800241a:    46c0        .F      MOV      r8,r8
        0x0800241c:    4478        xD      ADD      r0,r0,pc
        0x0800241e:    8880        ..      LDRH     r0,[r0,#4]
        0x08002420:    0040        @.      LSLS     r0,r0,#1
        0x08002422:    4487        .D      ADD      pc,pc,r0
    $d
        0x08002424:    018c001e    ....    DCD    25952286
        0x08002428:    018c012f    /...    DCD    25952559
        0x0800242c:    018c018c    ....    DCD    25952652
        0x08002430:    018c0135    5...    DCD    25952565
        0x08002434:    018c018c    ....    DCD    25952652
        0x08002438:    018c018c    ....    DCD    25952652
        0x0800243c:    018c018c    ....    DCD    25952652
        0x08002440:    018c0132    2...    DCD    25952562
        0x08002444:    018c018c    ....    DCD    25952652
        0x08002448:    018c018c    ....    DCD    25952652
        0x0800244c:    018c018c    ....    DCD    25952652
        0x08002450:    018c018c    ....    DCD    25952652
        0x08002454:    018c018c    ....    DCD    25952652
        0x08002458:    018c018c    ....    DCD    25952652
        0x0800245c:    018c018c    ....    DCD    25952652
        0x08002460:    012c        ,.      DCW    300
    $t
        0x08002462:    48c6        .H      LDR      r0,[pc,#792] ; [0x800277c] = 0xffff
        0x08002464:    1c40        @.      ADDS     r0,r0,#1
        0x08002466:    e16b        k.      B        0x8002740 ; 0x8002740
        0x08002468:    6860        `h      LDR      r0,[r4,#4]
        0x0800246a:    f7fefabb    ....    BL       cfar_vel_dim_cfg ; 0x80009e4
        0x0800246e:    6820         h      LDR      r0,[r4,#0]
        0x08002470:    f7fefa9a    ....    BL       cfar_range_dim_cfg ; 0x80009a8
        0x08002474:    68a0        .h      LDR      r0,[r4,#8]
        0x08002476:    f7fefa4d    ..M.    BL       cfar_abs_threshold_cfg ; 0x8000914
        0x0800247a:    4622        "F      MOV      r2,r4
        0x0800247c:    320c        .2      ADDS     r2,r2,#0xc
        0x0800247e:    ca07        ..      LDM      r2,{r0-r2}
        0x08002480:    f7fefa4e    ..N.    BL       cfar_det_bmap_addr_cfg ; 0x8000920
        0x08002484:    b00b        ..      ADD      sp,sp,#0x2c
        0x08002486:    bdf0        ..      POP      {r4-r7,pc}
        0x08002488:    0901        ..      LSRS     r1,r0,#4
        0x0800248a:    293f        ?)      CMP      r1,#0x3f
        0x0800248c:    9008        ..      STR      r0,[sp,#0x20]
        0x0800248e:    dd00        ..      BLE      0x8002492 ; hal_fft_set_config + 382
        0x08002490:    e065        e.      B        0x800255e ; 0x800255e
        0x08002492:    1e8a        ..      SUBS     r2,r1,#2
        0x08002494:    2a1e        .*      CMP      r2,#0x1e
        0x08002496:    d900        ..      BLS      0x800249a ; hal_fft_set_config + 390
        0x08002498:    e10a        ..      B        0x80026b0 ; 0x80026b0
        0x0800249a:    0052        R.      LSLS     r2,r2,#1
        0x0800249c:    447a        zD      ADD      r2,r2,pc
        0x0800249e:    8892        ..      LDRH     r2,[r2,#4]
        0x080024a0:    0052        R.      LSLS     r2,r2,#1
        0x080024a2:    4497        .D      ADD      pc,pc,r2
    $d
        0x080024a4:    0105001e    ....    DCD    17104926
        0x080024a8:    0105001e    ....    DCD    17104926
        0x080024ac:    01050105    ....    DCD    17105157
        0x080024b0:    010500ea    ....    DCD    17105130
        0x080024b4:    01050105    ....    DCD    17105157
        0x080024b8:    01050105    ....    DCD    17105157
        0x080024bc:    01050105    ....    DCD    17105157
        0x080024c0:    010500e8    ....    DCD    17105128
        0x080024c4:    01050105    ....    DCD    17105157
        0x080024c8:    01050105    ....    DCD    17105157
        0x080024cc:    01050105    ....    DCD    17105157
        0x080024d0:    01050105    ....    DCD    17105157
        0x080024d4:    01050105    ....    DCD    17105157
        0x080024d8:    01050105    ....    DCD    17105157
        0x080024dc:    01050105    ....    DCD    17105157
        0x080024e0:    00e6        ..      DCW    230
    $t
        0x080024e2:    910a        ..      STR      r1,[sp,#0x28]
        0x080024e4:    e0e6        ..      B        0x80026b4 ; 0x80026b4
        0x080024e6:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.6_14
        0x080024e8:    00040011    ....    DCD    262161
        0x080024ec:    40010004    ...@    DCD    1073807364
        0x080024f0:    fffe001f    ....    DCD    4294836255
    $t
        0x080024f4:    8860        `.      LDRH     r0,[r4,#2]
        0x080024f6:    4ba2        .K      LDR      r3,[pc,#648] ; [0x8002780] = 0x20001860
        0x080024f8:    49a2        .I      LDR      r1,[pc,#648] ; [0x8002784] = 0x8001889
        0x080024fa:    6199        .a      STR      r1,[r3,#0x18]
        0x080024fc:    6862        bh      LDR      r2,[r4,#4]
        0x080024fe:    609a        .`      STR      r2,[r3,#8]
        0x08002500:    601a        .`      STR      r2,[r3,#0]
        0x08002502:    08e9        ..      LSRS     r1,r5,#3
        0x08002504:    07ae        ..      LSLS     r6,r5,#30
        0x08002506:    0ff7        ..      LSRS     r7,r6,#31
        0x08002508:    1c7e        ~.      ADDS     r6,r7,#1
        0x0800250a:    434e        NC      MULS     r6,r1,r6
        0x0800250c:    4346        FC      MULS     r6,r0,r6
        0x0800250e:    0076        v.      LSLS     r6,r6,#1
        0x08002510:    60de        .`      STR      r6,[r3,#0xc]
        0x08002512:    0400        ..      LSLS     r0,r0,#16
        0x08002514:    19c0        ..      ADDS     r0,r0,r7
        0x08002516:    076d        m.      LSLS     r5,r5,#29
        0x08002518:    d502        ..      BPL      0x8002520 ; 0x8002520
        0x0800251a:    68a5        .h      LDR      r5,[r4,#8]
        0x0800251c:    611d        .a      STR      r5,[r3,#0x10]
        0x0800251e:    0076        v.      LSLS     r6,r6,#1
        0x08002520:    18b5        ..      ADDS     r5,r6,r2
        0x08002522:    605d        ]`      STR      r5,[r3,#4]
        0x08002524:    68e5        .h      LDR      r5,[r4,#0xc]
        0x08002526:    615d        ]a      STR      r5,[r3,#0x14]
        0x08002528:    f7fff948    ..H.    BL       fft_adc_rdat_cfg ; 0x80017bc
        0x0800252c:    2001        .       MOVS     r0,#1
        0x0800252e:    2100        .!      MOVS     r1,#0
        0x08002530:    f7fff9cc    ....    BL       fft_irq_enable ; 0x80018cc
        0x08002534:    8821        !.      LDRH     r1,[r4,#0]
        0x08002536:    2001        .       MOVS     r0,#1
        0x08002538:    4008        .@      ANDS     r0,r0,r1
        0x0800253a:    f7fff967    ..g.    BL       fft_adc_rdat_enable ; 0x800180c
        0x0800253e:    b00b        ..      ADD      sp,sp,#0x2c
        0x08002540:    bdf0        ..      POP      {r4-r7,pc}
        0x08002542:    28ff        .(      CMP      r0,#0xff
        0x08002544:    dd2e        ..      BLE      0x80025a4 ; 0x80025a4
        0x08002546:    2101        .!      MOVS     r1,#1
        0x08002548:    020a        ..      LSLS     r2,r1,#8
        0x0800254a:    4290        .B      CMP      r0,r2
        0x0800254c:    d064        d.      BEQ      0x8002618 ; 0x8002618
        0x0800254e:    028a        ..      LSLS     r2,r1,#10
        0x08002550:    4290        .B      CMP      r0,r2
        0x08002552:    d063        c.      BEQ      0x800261c ; 0x800261c
        0x08002554:    0249        I.      LSLS     r1,r1,#9
        0x08002556:    4288        .B      CMP      r0,r1
        0x08002558:    d162        b.      BNE      0x8002620 ; 0x8002620
        0x0800255a:    2009        .       MOVS     r0,#9
        0x0800255c:    e061        a.      B        0x8002622 ; 0x8002622
        0x0800255e:    29ff        .)      CMP      r1,#0xff
        0x08002560:    dd42        B.      BLE      0x80025e8 ; 0x80025e8
        0x08002562:    2201        ."      MOVS     r2,#1
        0x08002564:    0213        ..      LSLS     r3,r2,#8
        0x08002566:    4299        .B      CMP      r1,r3
        0x08002568:    d100        ..      BNE      0x800256c ; 0x800256c
        0x0800256a:    e096        ..      B        0x800269a ; 0x800269a
        0x0800256c:    0293        ..      LSLS     r3,r2,#10
        0x0800256e:    4299        .B      CMP      r1,r3
        0x08002570:    d100        ..      BNE      0x8002574 ; 0x8002574
        0x08002572:    e094        ..      B        0x800269e ; 0x800269e
        0x08002574:    0252        R.      LSLS     r2,r2,#9
        0x08002576:    4291        .B      CMP      r1,r2
        0x08002578:    d000        ..      BEQ      0x800257c ; 0x800257c
        0x0800257a:    e099        ..      B        0x80026b0 ; 0x80026b0
        0x0800257c:    2012        .       MOVS     r0,#0x12
        0x0800257e:    e098        ..      B        0x80026b2 ; 0x80026b2
        0x08002580:    28ff        .(      CMP      r0,#0xff
        0x08002582:    dd37        7.      BLE      0x80025f4 ; 0x80025f4
        0x08002584:    2101        .!      MOVS     r1,#1
        0x08002586:    020a        ..      LSLS     r2,r1,#8
        0x08002588:    4290        .B      CMP      r0,r2
        0x0800258a:    d100        ..      BNE      0x800258e ; 0x800258e
        0x0800258c:    e08c        ..      B        0x80026a8 ; 0x80026a8
        0x0800258e:    028a        ..      LSLS     r2,r1,#10
        0x08002590:    4290        .B      CMP      r0,r2
        0x08002592:    d100        ..      BNE      0x8002596 ; 0x8002596
        0x08002594:    e08a        ..      B        0x80026ac ; 0x80026ac
        0x08002596:    0249        I.      LSLS     r1,r1,#9
        0x08002598:    4288        .B      CMP      r0,r1
        0x0800259a:    d000        ..      BEQ      0x800259e ; 0x800259e
        0x0800259c:    e0cf        ..      B        0x800273e ; 0x800273e
        0x0800259e:    2009        .       MOVS     r0,#9
        0x080025a0:    0400        ..      LSLS     r0,r0,#16
        0x080025a2:    e0cd        ..      B        0x8002740 ; 0x8002740
        0x080025a4:    2840        @(      CMP      r0,#0x40
        0x080025a6:    d035        5.      BEQ      0x8002614 ; 0x8002614
        0x080025a8:    2880        .(      CMP      r0,#0x80
        0x080025aa:    d139        9.      BNE      0x8002620 ; 0x8002620
        0x080025ac:    2007        .       MOVS     r0,#7
        0x080025ae:    e038        8.      B        0x8002622 ; 0x8002622
        0x080025b0:    7821        !x      LDRB     r1,[r4,#0]
        0x080025b2:    1e4a        J.      SUBS     r2,r1,#1
        0x080025b4:    4191        .A      SBCS     r1,r1,r2
        0x080025b6:    0149        I.      LSLS     r1,r1,#5
        0x080025b8:    4ac5        .J      LDR      r2,[pc,#788] ; [0x80028d0] = 0x40010004
        0x080025ba:    6853        Sh      LDR      r3,[r2,#4]
        0x080025bc:    4cc6        .L      LDR      r4,[pc,#792] ; [0x80028d8] = 0xfffe001f
        0x080025be:    401c        .@      ANDS     r4,r4,r3
        0x080025c0:    1861        a.      ADDS     r1,r4,r1
        0x080025c2:    0180        ..      LSLS     r0,r0,#6
        0x080025c4:    1808        ..      ADDS     r0,r1,r0
        0x080025c6:    6050        P`      STR      r0,[r2,#4]
        0x080025c8:    b00b        ..      ADD      sp,sp,#0x2c
        0x080025ca:    bdf0        ..      POP      {r4-r7,pc}
        0x080025cc:    7821        !x      LDRB     r1,[r4,#0]
        0x080025ce:    1e4a        J.      SUBS     r2,r1,#1
        0x080025d0:    4191        .A      SBCS     r1,r1,r2
        0x080025d2:    0209        ..      LSLS     r1,r1,#8
        0x080025d4:    4abe        .J      LDR      r2,[pc,#760] ; [0x80028d0] = 0x40010004
        0x080025d6:    6913        .i      LDR      r3,[r2,#0x10]
        0x080025d8:    4cbe        .L      LDR      r4,[pc,#760] ; [0x80028d4] = 0xfff000ff
        0x080025da:    401c        .@      ANDS     r4,r4,r3
        0x080025dc:    1861        a.      ADDS     r1,r4,r1
        0x080025de:    0240        @.      LSLS     r0,r0,#9
        0x080025e0:    1808        ..      ADDS     r0,r1,r0
        0x080025e2:    6110        .a      STR      r0,[r2,#0x10]
        0x080025e4:    b00b        ..      ADD      sp,sp,#0x2c
        0x080025e6:    bdf0        ..      POP      {r4-r7,pc}
        0x080025e8:    2940        @)      CMP      r1,#0x40
        0x080025ea:    d054        T.      BEQ      0x8002696 ; 0x8002696
        0x080025ec:    2980        .)      CMP      r1,#0x80
        0x080025ee:    d15f        _.      BNE      0x80026b0 ; 0x80026b0
        0x080025f0:    200e        .       MOVS     r0,#0xe
        0x080025f2:    e05e        ^.      B        0x80026b2 ; 0x80026b2
        0x080025f4:    2840        @(      CMP      r0,#0x40
        0x080025f6:    d054        T.      BEQ      0x80026a2 ; 0x80026a2
        0x080025f8:    2880        .(      CMP      r0,#0x80
        0x080025fa:    d000        ..      BEQ      0x80025fe ; 0x80025fe
        0x080025fc:    e09f        ..      B        0x800273e ; 0x800273e
        0x080025fe:    2007        .       MOVS     r0,#7
        0x08002600:    0400        ..      LSLS     r0,r0,#16
        0x08002602:    e09d        ..      B        0x8002740 ; 0x8002740
        0x08002604:    2005        .       MOVS     r0,#5
        0x08002606:    e00c        ..      B        0x8002622 ; 0x8002622
        0x08002608:    2002        .       MOVS     r0,#2
        0x0800260a:    e00a        ..      B        0x8002622 ; 0x8002622
        0x0800260c:    2004        .       MOVS     r0,#4
        0x0800260e:    e008        ..      B        0x8002622 ; 0x8002622
        0x08002610:    2003        .       MOVS     r0,#3
        0x08002612:    e006        ..      B        0x8002622 ; 0x8002622
        0x08002614:    2006        .       MOVS     r0,#6
        0x08002616:    e004        ..      B        0x8002622 ; 0x8002622
        0x08002618:    2008        .       MOVS     r0,#8
        0x0800261a:    e002        ..      B        0x8002622 ; 0x8002622
        0x0800261c:    200a        .       MOVS     r0,#0xa
        0x0800261e:    e000        ..      B        0x8002622 ; 0x8002622
        0x08002620:    201f        .       MOVS     r0,#0x1f
        0x08002622:    900a        ..      STR      r0,[sp,#0x28]
        0x08002624:    88a0        ..      LDRH     r0,[r4,#4]
        0x08002626:    9009        ..      STR      r0,[sp,#0x24]
        0x08002628:    8826        &.      LDRH     r6,[r4,#0]
        0x0800262a:    6960        `i      LDR      r0,[r4,#0x14]
        0x0800262c:    49a5        .I      LDR      r1,[pc,#660] ; [0x80028c4] = 0x20001860
        0x0800262e:    6688        .f      STR      r0,[r1,#0x68]
        0x08002630:    2501        .%      MOVS     r5,#1
        0x08002632:    4630        0F      MOV      r0,r6
        0x08002634:    4028        (@      ANDS     r0,r0,r5
        0x08002636:    68e1        .h      LDR      r1,[r4,#0xc]
        0x08002638:    9108        ..      STR      r1,[sp,#0x20]
        0x0800263a:    8921        !.      LDRH     r1,[r4,#8]
        0x0800263c:    9107        ..      STR      r1,[sp,#0x1c]
        0x0800263e:    88e7        ..      LDRH     r7,[r4,#6]
        0x08002640:    6924        $i      LDR      r4,[r4,#0x10]
        0x08002642:    f7fff935    ..5.    BL       fft_input_data_type_set ; 0x80018b0
        0x08002646:    9400        ..      STR      r4,[sp,#0]
        0x08002648:    08b0        ..      LSRS     r0,r6,#2
        0x0800264a:    0439        9.      LSLS     r1,r7,#16
        0x0800264c:    1809        ..      ADDS     r1,r1,r0
        0x0800264e:    0130        0.      LSLS     r0,r6,#4
        0x08002650:    2220         "      MOVS     r2,#0x20
        0x08002652:    4002        .@      ANDS     r2,r2,r0
        0x08002654:    980a        ..      LDR      r0,[sp,#0x28]
        0x08002656:    1880        ..      ADDS     r0,r0,r2
        0x08002658:    9a09        ..      LDR      r2,[sp,#0x24]
        0x0800265a:    0412        ..      LSLS     r2,r2,#16
        0x0800265c:    1880        ..      ADDS     r0,r0,r2
        0x0800265e:    9a07        ..      LDR      r2,[sp,#0x1c]
        0x08002660:    9b08        ..      LDR      r3,[sp,#0x20]
        0x08002662:    f7fff981    ....    BL       fft_user_fft_cfg ; 0x8001968
        0x08002666:    2103        .!      MOVS     r1,#3
        0x08002668:    4628        (F      MOV      r0,r5
        0x0800266a:    f7fff92f    ../.    BL       fft_irq_enable ; 0x80018cc
        0x0800266e:    b00b        ..      ADD      sp,sp,#0x2c
        0x08002670:    bdf0        ..      POP      {r4-r7,pc}
        0x08002672:    200a        .       MOVS     r0,#0xa
        0x08002674:    e01d        ..      B        0x80026b2 ; 0x80026b2
        0x08002676:    2008        .       MOVS     r0,#8
        0x08002678:    e01b        ..      B        0x80026b2 ; 0x80026b2
        0x0800267a:    2006        .       MOVS     r0,#6
        0x0800267c:    e019        ..      B        0x80026b2 ; 0x80026b2
        0x0800267e:    2005        .       MOVS     r0,#5
        0x08002680:    0400        ..      LSLS     r0,r0,#16
        0x08002682:    e05d        ].      B        0x8002740 ; 0x8002740
        0x08002684:    2001        .       MOVS     r0,#1
        0x08002686:    0440        @.      LSLS     r0,r0,#17
        0x08002688:    e05a        Z.      B        0x8002740 ; 0x8002740
        0x0800268a:    2001        .       MOVS     r0,#1
        0x0800268c:    0480        ..      LSLS     r0,r0,#18
        0x0800268e:    e057        W.      B        0x8002740 ; 0x8002740
        0x08002690:    2003        .       MOVS     r0,#3
        0x08002692:    0400        ..      LSLS     r0,r0,#16
        0x08002694:    e054        T.      B        0x8002740 ; 0x8002740
        0x08002696:    200c        .       MOVS     r0,#0xc
        0x08002698:    e00b        ..      B        0x80026b2 ; 0x80026b2
        0x0800269a:    2010        .       MOVS     r0,#0x10
        0x0800269c:    e009        ..      B        0x80026b2 ; 0x80026b2
        0x0800269e:    2014        .       MOVS     r0,#0x14
        0x080026a0:    e007        ..      B        0x80026b2 ; 0x80026b2
        0x080026a2:    2003        .       MOVS     r0,#3
        0x080026a4:    0440        @.      LSLS     r0,r0,#17
        0x080026a6:    e04b        K.      B        0x8002740 ; 0x8002740
        0x080026a8:    04c8        ..      LSLS     r0,r1,#19
        0x080026aa:    e049        I.      B        0x8002740 ; 0x8002740
        0x080026ac:    0468        h.      LSLS     r0,r5,#17
        0x080026ae:    e047        G.      B        0x8002740 ; 0x8002740
        0x080026b0:    201e        .       MOVS     r0,#0x1e
        0x080026b2:    900a        ..      STR      r0,[sp,#0x28]
        0x080026b4:    8860        `.      LDRH     r0,[r4,#2]
        0x080026b6:    9007        ..      STR      r0,[sp,#0x1c]
        0x080026b8:    88e0        ..      LDRH     r0,[r4,#6]
        0x080026ba:    88a5        ..      LDRH     r5,[r4,#4]
        0x080026bc:    4981        .I      LDR      r1,[pc,#516] ; [0x80028c4] = 0x20001860
        0x080026be:    4b82        .K      LDR      r3,[pc,#520] ; [0x80028c8] = 0x8001889
        0x080026c0:    634b        Kc      STR      r3,[r1,#0x34]
        0x080026c2:    68a6        .h      LDR      r6,[r4,#8]
        0x080026c4:    61ce        .a      STR      r6,[r1,#0x1c]
        0x080026c6:    9009        ..      STR      r0,[sp,#0x24]
        0x080026c8:    4603        .F      MOV      r3,r0
        0x080026ca:    436b        kC      MULS     r3,r5,r3
        0x080026cc:    009a        ..      LSLS     r2,r3,#2
        0x080026ce:    9f08        ..      LDR      r7,[sp,#0x20]
        0x080026d0:    077b        {.      LSLS     r3,r7,#29
        0x080026d2:    0fd8        ..      LSRS     r0,r3,#31
        0x080026d4:    1c43        C.      ADDS     r3,r0,#1
        0x080026d6:    4353        SC      MULS     r3,r2,r3
        0x080026d8:    624e        Nb      STR      r6,[r1,#0x24]
        0x080026da:    628b        .b      STR      r3,[r1,#0x28]
        0x080026dc:    1992        ..      ADDS     r2,r2,r6
        0x080026de:    990a        ..      LDR      r1,[sp,#0x28]
        0x080026e0:    4301        .C      ORRS     r1,r1,r0
        0x080026e2:    0428        (.      LSLS     r0,r5,#16
        0x080026e4:    1840        @.      ADDS     r0,r0,r1
        0x080026e6:    900a        ..      STR      r0,[sp,#0x28]
        0x080026e8:    200f        .       MOVS     r0,#0xf
        0x080026ea:    9907        ..      LDR      r1,[sp,#0x1c]
        0x080026ec:    4008        .@      ANDS     r0,r0,r1
        0x080026ee:    0909        ..      LSRS     r1,r1,#4
        0x080026f0:    0409        ..      LSLS     r1,r1,#16
        0x080026f2:    1808        ..      ADDS     r0,r1,r0
        0x080026f4:    9007        ..      STR      r0,[sp,#0x1c]
        0x080026f6:    4615        .F      MOV      r5,r2
        0x080026f8:    0738        8.      LSLS     r0,r7,#28
        0x080026fa:    d401        ..      BMI      0x8002700 ; 0x8002700
        0x080026fc:    4971        qI      LDR      r1,[pc,#452] ; [0x80028c4] = 0x20001860
        0x080026fe:    e003        ..      B        0x8002708 ; 0x8002708
        0x08002700:    68e0        .h      LDR      r0,[r4,#0xc]
        0x08002702:    4970        pI      LDR      r1,[pc,#448] ; [0x80028c4] = 0x20001860
        0x08002704:    62c8        .b      STR      r0,[r1,#0x2c]
        0x08002706:    005b        [.      LSLS     r3,r3,#1
        0x08002708:    1998        ..      ADDS     r0,r3,r6
        0x0800270a:    6208        .b      STR      r0,[r1,#0x20]
        0x0800270c:    6920         i      LDR      r0,[r4,#0x10]
        0x0800270e:    6308        .c      STR      r0,[r1,#0x30]
        0x08002710:    2002        .       MOVS     r0,#2
        0x08002712:    4007        .@      ANDS     r7,r7,r0
        0x08002714:    0878        x.      LSRS     r0,r7,#1
        0x08002716:    f7fff891    ....    BL       fft_dc_cut_enable ; 0x800183c
        0x0800271a:    9500        ..      STR      r5,[sp,#0]
        0x0800271c:    980a        ..      LDR      r0,[sp,#0x28]
        0x0800271e:    9907        ..      LDR      r1,[sp,#0x1c]
        0x08002720:    9a09        ..      LDR      r2,[sp,#0x24]
        0x08002722:    4633        3F      MOV      r3,r6
        0x08002724:    f7feff94    ....    BL       fft_adc_1d_fft_cfg ; 0x8001650
        0x08002728:    2001        .       MOVS     r0,#1
        0x0800272a:    2501        .%      MOVS     r5,#1
        0x0800272c:    4629        )F      MOV      r1,r5
        0x0800272e:    f7fff8cd    ....    BL       fft_irq_enable ; 0x80018cc
        0x08002732:    8820         .      LDRH     r0,[r4,#0]
        0x08002734:    4028        (@      ANDS     r0,r0,r5
        0x08002736:    f7feffc5    ....    BL       fft_adc_1d_fft_enable ; 0x80016c4
        0x0800273a:    b00b        ..      ADD      sp,sp,#0x2c
        0x0800273c:    bdf0        ..      POP      {r4-r7,pc}
        0x0800273e:    4860        `H      LDR      r0,[pc,#384] ; [0x80028c0] = 0xffff0000
        0x08002740:    900a        ..      STR      r0,[sp,#0x28]
        0x08002742:    88e0        ..      LDRH     r0,[r4,#6]
        0x08002744:    283f        ?(      CMP      r0,#0x3f
        0x08002746:    dc1f        ..      BGT      0x8002788 ; 0x8002788
        0x08002748:    1e80        ..      SUBS     r0,r0,#2
        0x0800274a:    281e        .(      CMP      r0,#0x1e
        0x0800274c:    d83e        >.      BHI      0x80027cc ; 0x80027cc
        0x0800274e:    46c0        .F      MOV      r8,r8
        0x08002750:    4478        xD      ADD      r0,r0,pc
        0x08002752:    7900        .y      LDRB     r0,[r0,#4]
        0x08002754:    0040        @.      LSLS     r0,r0,#1
        0x08002756:    4487        .D      ADD      pc,pc,r0
    $d
        0x08002758:    392d390f    .9-9    DCD    959265039
        0x0800275c:    39313939    9919    DCD    959527225
        0x08002760:    39393939    9999    DCD    960051513
        0x08002764:    392f3939    99/9    DCD    959396153
        0x08002768:    39393939    9999    DCD    960051513
        0x0800276c:    39393939    9999    DCD    960051513
        0x08002770:    39393939    9999    DCD    960051513
        0x08002774:    002b3939    99+.    DCD    2832697
    $t
        0x08002778:    2001        .       MOVS     r0,#1
        0x0800277a:    e028        (.      B        0x80027ce ; 0x80027ce
    $d
        0x0800277c:    0000ffff    ....    DCD    65535
        0x08002780:    20001860    `..     DCD    536877152
        0x08002784:    08001889    ....    DCD    134224009
    $t
        0x08002788:    28ff        .(      CMP      r0,#0xff
        0x0800278a:    dd0b        ..      BLE      0x80027a4 ; 0x80027a4
        0x0800278c:    2101        .!      MOVS     r1,#1
        0x0800278e:    020a        ..      LSLS     r2,r1,#8
        0x08002790:    4290        .B      CMP      r0,r2
        0x08002792:    d017        ..      BEQ      0x80027c4 ; 0x80027c4
        0x08002794:    028a        ..      LSLS     r2,r1,#10
        0x08002796:    4290        .B      CMP      r0,r2
        0x08002798:    d016        ..      BEQ      0x80027c8 ; 0x80027c8
        0x0800279a:    0249        I.      LSLS     r1,r1,#9
        0x0800279c:    4288        .B      CMP      r0,r1
        0x0800279e:    d115        ..      BNE      0x80027cc ; 0x80027cc
        0x080027a0:    2009        .       MOVS     r0,#9
        0x080027a2:    e014        ..      B        0x80027ce ; 0x80027ce
        0x080027a4:    2840        @(      CMP      r0,#0x40
        0x080027a6:    d00b        ..      BEQ      0x80027c0 ; 0x80027c0
        0x080027a8:    2880        .(      CMP      r0,#0x80
        0x080027aa:    d10f        ..      BNE      0x80027cc ; 0x80027cc
        0x080027ac:    2007        .       MOVS     r0,#7
        0x080027ae:    e00e        ..      B        0x80027ce ; 0x80027ce
        0x080027b0:    9509        ..      STR      r5,[sp,#0x24]
        0x080027b2:    e00d        ..      B        0x80027d0 ; 0x80027d0
        0x080027b4:    2002        .       MOVS     r0,#2
        0x080027b6:    e00a        ..      B        0x80027ce ; 0x80027ce
        0x080027b8:    2004        .       MOVS     r0,#4
        0x080027ba:    e008        ..      B        0x80027ce ; 0x80027ce
        0x080027bc:    2003        .       MOVS     r0,#3
        0x080027be:    e006        ..      B        0x80027ce ; 0x80027ce
        0x080027c0:    2006        .       MOVS     r0,#6
        0x080027c2:    e004        ..      B        0x80027ce ; 0x80027ce
        0x080027c4:    2008        .       MOVS     r0,#8
        0x080027c6:    e002        ..      B        0x80027ce ; 0x80027ce
        0x080027c8:    200a        .       MOVS     r0,#0xa
        0x080027ca:    e000        ..      B        0x80027ce ; 0x80027ce
        0x080027cc:    483b        ;H      LDR      r0,[pc,#236] ; [0x80028bc] = 0xffff
        0x080027ce:    9009        ..      STR      r0,[sp,#0x24]
        0x080027d0:    78a0        .x      LDRB     r0,[r4,#2]
        0x080027d2:    9008        ..      STR      r0,[sp,#0x20]
        0x080027d4:    78e0        .x      LDRB     r0,[r4,#3]
        0x080027d6:    9007        ..      STR      r0,[sp,#0x1c]
        0x080027d8:    7860        `x      LDRB     r0,[r4,#1]
        0x080027da:    9003        ..      STR      r0,[sp,#0xc]
        0x080027dc:    4d39        9M      LDR      r5,[pc,#228] ; [0x80028c4] = 0x20001860
        0x080027de:    483a        :H      LDR      r0,[pc,#232] ; [0x80028c8] = 0x8001889
        0x080027e0:    6528        (e      STR      r0,[r5,#0x50]
        0x080027e2:    6927        'i      LDR      r7,[r4,#0x10]
        0x080027e4:    642f        /d      STR      r7,[r5,#0x40]
        0x080027e6:    63af        .c      STR      r7,[r5,#0x38]
        0x080027e8:    89a0        ..      LDRH     r0,[r4,#0xc]
        0x080027ea:    9006        ..      STR      r0,[sp,#0x18]
        0x080027ec:    8961        a.      LDRH     r1,[r4,#0xa]
        0x080027ee:    9105        ..      STR      r1,[sp,#0x14]
        0x080027f0:    4348        HC      MULS     r0,r1,r0
        0x080027f2:    0080        ..      LSLS     r0,r0,#2
        0x080027f4:    9004        ..      STR      r0,[sp,#0x10]
        0x080027f6:    461a        .F      MOV      r2,r3
        0x080027f8:    071b        ..      LSLS     r3,r3,#28
        0x080027fa:    0fd9        ..      LSRS     r1,r3,#31
        0x080027fc:    1c49        I.      ADDS     r1,r1,#1
        0x080027fe:    4341        AC      MULS     r1,r0,r1
        0x08002800:    6469        id      STR      r1,[r5,#0x44]
        0x08002802:    2601        .&      MOVS     r6,#1
        0x08002804:    0236        6.      LSLS     r6,r6,#8
        0x08002806:    36fc        .6      ADDS     r6,r6,#0xfc
        0x08002808:    9803        ..      LDR      r0,[sp,#0xc]
        0x0800280a:    0080        ..      LSLS     r0,r0,#2
        0x0800280c:    4030        0@      ANDS     r0,r0,r6
        0x0800280e:    0f9b        ..      LSRS     r3,r3,#30
        0x08002810:    9d0a        ..      LDR      r5,[sp,#0x28]
        0x08002812:    431d        .C      ORRS     r5,r5,r3
        0x08002814:    4305        .C      ORRS     r5,r5,r0
        0x08002816:    9807        ..      LDR      r0,[sp,#0x1c]
        0x08002818:    0400        ..      LSLS     r0,r0,#16
        0x0800281a:    9b08        ..      LDR      r3,[sp,#0x20]
        0x0800281c:    021b        ..      LSLS     r3,r3,#8
        0x0800281e:    1818        ..      ADDS     r0,r3,r0
        0x08002820:    08c0        ..      LSRS     r0,r0,#3
        0x08002822:    237f        .#      MOVS     r3,#0x7f
        0x08002824:    025e        ^.      LSLS     r6,r3,#9
        0x08002826:    4613        .F      MOV      r3,r2
        0x08002828:    4006        .@      ANDS     r6,r6,r0
        0x0800282a:    432e        .C      ORRS     r6,r6,r5
        0x0800282c:    9806        ..      LDR      r0,[sp,#0x18]
        0x0800282e:    0400        ..      LSLS     r0,r0,#16
        0x08002830:    9a05        ..      LDR      r2,[sp,#0x14]
        0x08002832:    1880        ..      ADDS     r0,r0,r2
        0x08002834:    900a        ..      STR      r0,[sp,#0x28]
        0x08002836:    8920         .      LDRH     r0,[r4,#8]
        0x08002838:    0400        ..      LSLS     r0,r0,#16
        0x0800283a:    9a09        ..      LDR      r2,[sp,#0x24]
        0x0800283c:    1880        ..      ADDS     r0,r0,r2
        0x0800283e:    9009        ..      STR      r0,[sp,#0x24]
        0x08002840:    9804        ..      LDR      r0,[sp,#0x10]
        0x08002842:    19c5        ..      ADDS     r5,r0,r7
        0x08002844:    2b20         +      CMP      r3,#0x20
        0x08002846:    d201        ..      BCS      0x800284c ; 0x800284c
        0x08002848:    4a1e        .J      LDR      r2,[pc,#120] ; [0x80028c4] = 0x20001860
        0x0800284a:    e003        ..      B        0x8002854 ; 0x8002854
        0x0800284c:    6960        `i      LDR      r0,[r4,#0x14]
        0x0800284e:    4a1d        .J      LDR      r2,[pc,#116] ; [0x80028c4] = 0x20001860
        0x08002850:    6490        .d      STR      r0,[r2,#0x48]
        0x08002852:    0049        I.      LSLS     r1,r1,#1
        0x08002854:    19c8        ..      ADDS     r0,r1,r7
        0x08002856:    63d0        .c      STR      r0,[r2,#0x3c]
        0x08002858:    69a0        .i      LDR      r0,[r4,#0x18]
        0x0800285a:    64d0        .d      STR      r0,[r2,#0x4c]
        0x0800285c:    2002        .       MOVS     r0,#2
        0x0800285e:    4003        .@      ANDS     r3,r3,r0
        0x08002860:    0858        X.      LSRS     r0,r3,#1
        0x08002862:    f7feffeb    ....    BL       fft_dc_cut_enable ; 0x800183c
        0x08002866:    9500        ..      STR      r5,[sp,#0]
        0x08002868:    4630        0F      MOV      r0,r6
        0x0800286a:    9909        ..      LDR      r1,[sp,#0x24]
        0x0800286c:    9a0a        ..      LDR      r2,[sp,#0x28]
        0x0800286e:    463b        ;F      MOV      r3,r7
        0x08002870:    f7feff32    ..2.    BL       fft_adc_2d_fft_cfg ; 0x80016d8
        0x08002874:    7820         x      LDRB     r0,[r4,#0]
        0x08002876:    06c0        ..      LSLS     r0,r0,#27
        0x08002878:    d40b        ..      BMI      0x8002892 ; 0x8002892
        0x0800287a:    2500        .%      MOVS     r5,#0
        0x0800287c:    4628        (F      MOV      r0,r5
        0x0800287e:    f7fef867    ..g.    BL       cfar_enable ; 0x8000950
        0x08002882:    4628        (F      MOV      r0,r5
        0x08002884:    f7fef870    ..p.    BL       cfar_irq_enable ; 0x8000968
        0x08002888:    2001        .       MOVS     r0,#1
        0x0800288a:    2102        .!      MOVS     r1,#2
        0x0800288c:    f7fff81e    ....    BL       fft_irq_enable ; 0x80018cc
        0x08002890:    e00d        ..      B        0x80028ae ; 0x80028ae
        0x08002892:    2000        .       MOVS     r0,#0
        0x08002894:    2102        .!      MOVS     r1,#2
        0x08002896:    f7fff819    ....    BL       fft_irq_enable ; 0x80018cc
        0x0800289a:    480c        .H      LDR      r0,[pc,#48] ; [0x80028cc] = 0x8002cfd
        0x0800289c:    f7fef860    ..`.    BL       cfar_irq_callback_set ; 0x8000960
        0x080028a0:    2501        .%      MOVS     r5,#1
        0x080028a2:    4628        (F      MOV      r0,r5
        0x080028a4:    f7fef854    ..T.    BL       cfar_enable ; 0x8000950
        0x080028a8:    4628        (F      MOV      r0,r5
        0x080028aa:    f7fef85d    ..].    BL       cfar_irq_enable ; 0x8000968
        0x080028ae:    7821        !x      LDRB     r1,[r4,#0]
        0x080028b0:    2001        .       MOVS     r0,#1
        0x080028b2:    4008        .@      ANDS     r0,r0,r1
        0x080028b4:    f7feff58    ..X.    BL       fft_adc_2d_fft_enable ; 0x8001768
        0x080028b8:    b00b        ..      ADD      sp,sp,#0x2c
        0x080028ba:    bdf0        ..      POP      {r4-r7,pc}
    $d
    __arm_cp.6_0
        0x080028bc:    0000ffff    ....    DCD    65535
    __arm_cp.6_1
        0x080028c0:    ffff0000    ....    DCD    4294901760
    __arm_cp.6_2
        0x080028c4:    20001860    `..     DCD    536877152
    __arm_cp.6_3
        0x080028c8:    08001889    ....    DCD    134224009
    __arm_cp.6_4
        0x080028cc:    08002cfd    .,..    DCD    134229245
    __arm_cp.6_6
        0x080028d0:    40010004    ...@    DCD    1073807364
    __arm_cp.6_7
        0x080028d4:    fff000ff    ....    DCD    4293918975
    __arm_cp.6_8
        0x080028d8:    fffe001f    ....    DCD    4294836255
    $t
    hal_radar_init
        0x080028dc:    b5f0        ..      PUSH     {r4-r7,lr}
        0x080028de:    b0ad        ..      SUB      sp,sp,#0xb4
        0x080028e0:    9103        ..      STR      r1,[sp,#0xc]
        0x080028e2:    4605        .F      MOV      r5,r0
        0x080028e4:    a80b        ..      ADD      r0,sp,#0x2c
        0x080028e6:    2400        .$      MOVS     r4,#0
        0x080028e8:    7084        .p      STRB     r4,[r0,#2]
        0x080028ea:    8004        ..      STRH     r4,[r0,#0]
        0x080028ec:    2001        .       MOVS     r0,#1
        0x080028ee:    9009        ..      STR      r0,[sp,#0x24]
        0x080028f0:    f7fefb74    ..t.    BL       delay_us ; 0x8000fdc
        0x080028f4:    9417        ..      STR      r4,[sp,#0x5c]
        0x080028f6:    9416        ..      STR      r4,[sp,#0x58]
        0x080028f8:    f001ff24    ..$.    BL       $Ven$TT$L$$spi_flash_init ; 0x8004744
        0x080028fc:    a816        ..      ADD      r0,sp,#0x58
        0x080028fe:    f001ff27    ..'.    BL       $Ven$TT$L$$radar_drv_get_uuid ; 0x8004750
        0x08002902:    49a1        .I      LDR      r1,[pc,#644] ; [0x8002b88] = 0x20001a48
        0x08002904:    9816        ..      LDR      r0,[sp,#0x58]
        0x08002906:    6008        .`      STR      r0,[r1,#0]
        0x08002908:    f7fdfdd4    ....    BL       srand ; 0x80004b4
        0x0800290c:    2031        1       MOVS     r0,#0x31
        0x0800290e:    00c0        ..      LSLS     r0,r0,#3
        0x08002910:    1828        (.      ADDS     r0,r5,r0
        0x08002912:    9001        ..      STR      r0,[sp,#4]
        0x08002914:    f001fc68    ..h.    BL       sys_clk_enable_radar ; 0x80041e8
        0x08002918:    9508        ..      STR      r5,[sp,#0x20]
        0x0800291a:    35cd        .5      ADDS     r5,r5,#0xcd
        0x0800291c:    4620         F      MOV      r0,r4
        0x0800291e:    f000fbbb    ....    BL       pmu_mode_set ; 0x8003098
        0x08002922:    9002        ..      STR      r0,[sp,#8]
        0x08002924:    1e68        h.      SUBS     r0,r5,#1
        0x08002926:    8800        ..      LDRH     r0,[r0,#0]
        0x08002928:    a925        %.      ADD      r1,sp,#0x94
        0x0800292a:    8088        ..      STRH     r0,[r1,#4]
        0x0800292c:    1f68        h.      SUBS     r0,r5,#5
        0x0800292e:    6800        .h      LDR      r0,[r0,#0]
        0x08002930:    9025        %.      STR      r0,[sp,#0x94]
        0x08002932:    b2e0        ..      UXTB     r0,r4
        0x08002934:    f001fbdc    ....    BL       radar_tx_profile_config ; 0x80040f0
        0x08002938:    3508        .5      ADDS     r5,r5,#8
        0x0800293a:    1c64        d.      ADDS     r4,r4,#1
        0x0800293c:    2c08        .,      CMP      r4,#8
        0x0800293e:    d1f1        ..      BNE      0x8002924 ; hal_radar_init + 72
        0x08002940:    2019        .       MOVS     r0,#0x19
        0x08002942:    0100        ..      LSLS     r0,r0,#4
        0x08002944:    9007        ..      STR      r0,[sp,#0x1c]
        0x08002946:    20ff        .       MOVS     r0,#0xff
        0x08002948:    9000        ..      STR      r0,[sp,#0]
        0x0800294a:    00c0        ..      LSLS     r0,r0,#3
        0x0800294c:    9006        ..      STR      r0,[sp,#0x18]
        0x0800294e:    20bf        .       MOVS     r0,#0xbf
        0x08002950:    43c4        .C      MVNS     r4,r0
        0x08002952:    4622        "F      MOV      r2,r4
        0x08002954:    32bf        .2      ADDS     r2,r2,#0xbf
        0x08002956:    2700        .'      MOVS     r7,#0
        0x08002958:    9705        ..      STR      r7,[sp,#0x14]
        0x0800295a:    e003        ..      B        0x8002964 ; hal_radar_init + 136
        0x0800295c:    3418        .4      ADDS     r4,r4,#0x18
        0x0800295e:    1c7f        ..      ADDS     r7,r7,#1
        0x08002960:    2c00        .,      CMP      r4,#0
        0x08002962:    d057        W.      BEQ      0x8002a14 ; hal_radar_init + 312
        0x08002964:    920a        ..      STR      r2,[sp,#0x28]
        0x08002966:    a816        ..      ADD      r0,sp,#0x58
        0x08002968:    9909        ..      LDR      r1,[sp,#0x24]
        0x0800296a:    7501        .u      STRB     r1,[r0,#0x14]
        0x0800296c:    9805        ..      LDR      r0,[sp,#0x14]
        0x0800296e:    901d        ..      STR      r0,[sp,#0x74]
        0x08002970:    2350        P#      MOVS     r3,#0x50
        0x08002972:    931c        ..      STR      r3,[sp,#0x70]
        0x08002974:    9808        ..      LDR      r0,[sp,#0x20]
        0x08002976:    1900        ..      ADDS     r0,r0,r4
        0x08002978:    21c8        .!      MOVS     r1,#0xc8
        0x0800297a:    5841        AX      LDR      r1,[r0,r1]
        0x0800297c:    9116        ..      STR      r1,[sp,#0x58]
        0x0800297e:    21cc        .!      MOVS     r1,#0xcc
        0x08002980:    5841        AX      LDR      r1,[r0,r1]
        0x08002982:    9117        ..      STR      r1,[sp,#0x5c]
        0x08002984:    21d0        .!      MOVS     r1,#0xd0
        0x08002986:    5841        AX      LDR      r1,[r0,r1]
        0x08002988:    9118        ..      STR      r1,[sp,#0x60]
        0x0800298a:    21d4        .!      MOVS     r1,#0xd4
        0x0800298c:    5841        AX      LDR      r1,[r0,r1]
        0x0800298e:    9119        ..      STR      r1,[sp,#0x64]
        0x08002990:    22d8        ."      MOVS     r2,#0xd8
        0x08002992:    5882        .X      LDR      r2,[r0,r2]
        0x08002994:    921a        ..      STR      r2,[sp,#0x68]
        0x08002996:    4351        QC      MULS     r1,r2,r1
        0x08002998:    4a7c        |J      LDR      r2,[pc,#496] ; [0x8002b8c] = 0x1e8481
        0x0800299a:    4291        .B      CMP      r1,r2
        0x0800299c:    d301        ..      BCC      0x80029a2 ; hal_radar_init + 198
        0x0800299e:    2109        .!      MOVS     r1,#9
        0x080029a0:    e000        ..      B        0x80029a4 ; hal_radar_init + 200
        0x080029a2:    2107        .!      MOVS     r1,#7
        0x080029a4:    911e        ..      STR      r1,[sp,#0x78]
        0x080029a6:    2600        .&      MOVS     r6,#0
        0x080029a8:    9621        !.      STR      r6,[sp,#0x84]
        0x080029aa:    9620         .      STR      r6,[sp,#0x80]
        0x080029ac:    21dc        .!      MOVS     r1,#0xdc
        0x080029ae:    5845        EX      LDR      r5,[r0,r1]
        0x080029b0:    9806        ..      LDR      r0,[sp,#0x18]
        0x080029b2:    4285        .B      CMP      r5,r0
        0x080029b4:    d90b        ..      BLS      0x80029ce ; hal_radar_init + 242
        0x080029b6:    4876        vH      LDR      r0,[pc,#472] ; [0x8002b90] = 0xfffff808
        0x080029b8:    1828        (.      ADDS     r0,r5,r0
        0x080029ba:    991e        ..      LDR      r1,[sp,#0x78]
        0x080029bc:    4359        YC      MULS     r1,r3,r1
        0x080029be:    4288        .B      CMP      r0,r1
        0x080029c0:    d905        ..      BLS      0x80029ce ; hal_radar_init + 242
        0x080029c2:    2150        P!      MOVS     r1,#0x50
        0x080029c4:    9304        ..      STR      r3,[sp,#0x10]
        0x080029c6:    f001fdb5    ....    BL       __aeabi_uidiv ; 0x8004534
        0x080029ca:    9b04        ..      LDR      r3,[sp,#0x10]
        0x080029cc:    901e        ..      STR      r0,[sp,#0x78]
        0x080029ce:    981e        ..      LDR      r0,[sp,#0x78]
        0x080029d0:    2806        .(      CMP      r0,#6
        0x080029d2:    d801        ..      BHI      0x80029d8 ; hal_radar_init + 252
        0x080029d4:    2007        .       MOVS     r0,#7
        0x080029d6:    901e        ..      STR      r0,[sp,#0x78]
        0x080029d8:    2d00        .-      CMP      r5,#0
        0x080029da:    9907        ..      LDR      r1,[sp,#0x1c]
        0x080029dc:    d007        ..      BEQ      0x80029ee ; hal_radar_init + 274
        0x080029de:    981e        ..      LDR      r0,[sp,#0x78]
        0x080029e0:    4343        CC      MULS     r3,r0,r3
        0x080029e2:    1858        X.      ADDS     r0,r3,r1
        0x080029e4:    4285        .B      CMP      r5,r0
        0x080029e6:    d905        ..      BLS      0x80029f4 ; hal_radar_init + 280
        0x080029e8:    1ae8        ..      SUBS     r0,r5,r3
        0x080029ea:    901f        ..      STR      r0,[sp,#0x7c]
        0x080029ec:    e003        ..      B        0x80029f6 ; hal_radar_init + 282
        0x080029ee:    2000        .       MOVS     r0,#0
        0x080029f0:    901f        ..      STR      r0,[sp,#0x7c]
        0x080029f2:    e000        ..      B        0x80029f6 ; hal_radar_init + 282
        0x080029f4:    911f        ..      STR      r1,[sp,#0x7c]
        0x080029f6:    b2f8        ..      UXTB     r0,r7
        0x080029f8:    a916        ..      ADD      r1,sp,#0x58
        0x080029fa:    f000fbb5    ....    BL       radar_chirp_profile_config ; 0x8003168
        0x080029fe:    991f        ..      LDR      r1,[sp,#0x7c]
        0x08002a00:    9a0a        ..      LDR      r2,[sp,#0x28]
        0x08002a02:    4291        .B      CMP      r1,r2
        0x08002a04:    4608        .F      MOV      r0,r1
        0x08002a06:    d300        ..      BCC      0x8002a0a ; hal_radar_init + 302
        0x08002a08:    4610        .F      MOV      r0,r2
        0x08002a0a:    2900        .)      CMP      r1,#0
        0x08002a0c:    4b5e        ^K      LDR      r3,[pc,#376] ; [0x8002b88] = 0x20001a48
        0x08002a0e:    d0a5        ..      BEQ      0x800295c ; hal_radar_init + 128
        0x08002a10:    4602        .F      MOV      r2,r0
        0x08002a12:    e7a3        ..      B        0x800295c ; hal_radar_init + 128
        0x08002a14:    920a        ..      STR      r2,[sp,#0x28]
        0x08002a16:    2011        .       MOVS     r0,#0x11
        0x08002a18:    0100        ..      LSLS     r0,r0,#4
        0x08002a1a:    9908        ..      LDR      r1,[sp,#0x20]
        0x08002a1c:    180c        ..      ADDS     r4,r1,r0
        0x08002a1e:    4635        5F      MOV      r5,r6
        0x08002a20:    9f09        ..      LDR      r7,[sp,#0x24]
        0x08002a22:    a912        ..      ADD      r1,sp,#0x48
        0x08002a24:    71cf        .q      STRB     r7,[r1,#7]
        0x08002a26:    19a0        ..      ADDS     r0,r4,r6
        0x08002a28:    7902        .y      LDRB     r2,[r0,#4]
        0x08002a2a:    718a        .q      STRB     r2,[r1,#6]
        0x08002a2c:    4602        .F      MOV      r2,r0
        0x08002a2e:    3a08        .:      SUBS     r2,r2,#8
        0x08002a30:    7812        .x      LDRB     r2,[r2,#0]
        0x08002a32:    700a        .p      STRB     r2,[r1,#0]
        0x08002a34:    1fc2        ..      SUBS     r2,r0,#7
        0x08002a36:    7812        .x      LDRB     r2,[r2,#0]
        0x08002a38:    704a        Jp      STRB     r2,[r1,#1]
        0x08002a3a:    1f82        ..      SUBS     r2,r0,#6
        0x08002a3c:    7812        .x      LDRB     r2,[r2,#0]
        0x08002a3e:    708a        .p      STRB     r2,[r1,#2]
        0x08002a40:    1f42        B.      SUBS     r2,r0,#5
        0x08002a42:    7812        .x      LDRB     r2,[r2,#0]
        0x08002a44:    70ca        .p      STRB     r2,[r1,#3]
        0x08002a46:    1f00        ..      SUBS     r0,r0,#4
        0x08002a48:    8800        ..      LDRH     r0,[r0,#0]
        0x08002a4a:    8088        ..      STRH     r0,[r1,#4]
        0x08002a4c:    59a0        .Y      LDR      r0,[r4,r6]
        0x08002a4e:    9015        ..      STR      r0,[sp,#0x54]
        0x08002a50:    6818        .h      LDR      r0,[r3,#0]
        0x08002a52:    9014        ..      STR      r0,[sp,#0x50]
        0x08002a54:    b2e8        ..      UXTB     r0,r5
        0x08002a56:    f001fa97    ....    BL       radar_subframe_profile_config ; 0x8003f88
        0x08002a5a:    4b4b        KK      LDR      r3,[pc,#300] ; [0x8002b88] = 0x20001a48
        0x08002a5c:    3610        .6      ADDS     r6,r6,#0x10
        0x08002a5e:    1c6d        m.      ADDS     r5,r5,#1
        0x08002a60:    2d08        .-      CMP      r5,#8
        0x08002a62:    d1de        ..      BNE      0x8002a22 ; hal_radar_init + 326
        0x08002a64:    9e01        ..      LDR      r6,[sp,#4]
        0x08002a66:    7c31        1|      LDRB     r1,[r6,#0x10]
        0x08002a68:    a80c        ..      ADD      r0,sp,#0x30
        0x08002a6a:    7501        .u      STRB     r1,[r0,#0x14]
        0x08002a6c:    ce06        ..      LDM      r6!,{r1,r2}
        0x08002a6e:    910c        ..      STR      r1,[sp,#0x30]
        0x08002a70:    920d        ..      STR      r2,[sp,#0x34]
        0x08002a72:    6819        .h      LDR      r1,[r3,#0]
        0x08002a74:    910e        ..      STR      r1,[sp,#0x38]
        0x08002a76:    7931        1y      LDRB     r1,[r6,#4]
        0x08002a78:    7972        ry      LDRB     r2,[r6,#5]
        0x08002a7a:    0212        ..      LSLS     r2,r2,#8
        0x08002a7c:    1851        Q.      ADDS     r1,r2,r1
        0x08002a7e:    79b2        .y      LDRB     r2,[r6,#6]
        0x08002a80:    0412        ..      LSLS     r2,r2,#16
        0x08002a82:    79f3        .y      LDRB     r3,[r6,#7]
        0x08002a84:    061b        ..      LSLS     r3,r3,#24
        0x08002a86:    189a        ..      ADDS     r2,r3,r2
        0x08002a88:    1851        Q.      ADDS     r1,r2,r1
        0x08002a8a:    9110        ..      STR      r1,[sp,#0x40]
        0x08002a8c:    7831        1x      LDRB     r1,[r6,#0]
        0x08002a8e:    7872        rx      LDRB     r2,[r6,#1]
        0x08002a90:    0212        ..      LSLS     r2,r2,#8
        0x08002a92:    1851        Q.      ADDS     r1,r2,r1
        0x08002a94:    78b2        .x      LDRB     r2,[r6,#2]
        0x08002a96:    0412        ..      LSLS     r2,r2,#16
        0x08002a98:    78f3        .x      LDRB     r3,[r6,#3]
        0x08002a9a:    061b        ..      LSLS     r3,r3,#24
        0x08002a9c:    189a        ..      ADDS     r2,r3,r2
        0x08002a9e:    1851        Q.      ADDS     r1,r2,r1
        0x08002aa0:    910f        ..      STR      r1,[sp,#0x3c]
        0x08002aa2:    3e08        .>      SUBS     r6,r6,#8
        0x08002aa4:    f000fcfe    ....    BL       radar_frame_config ; 0x80034a4
        0x08002aa8:    9807        ..      LDR      r0,[sp,#0x1c]
        0x08002aaa:    3008        .0      ADDS     r0,r0,#8
        0x08002aac:    990a        ..      LDR      r1,[sp,#0x28]
        0x08002aae:    4281        .B      CMP      r1,r0
        0x08002ab0:    d201        ..      BCS      0x8002ab6 ; hal_radar_init + 474
        0x08002ab2:    2014        .       MOVS     r0,#0x14
        0x08002ab4:    e006        ..      B        0x8002ac4 ; hal_radar_init + 488
        0x08002ab6:    9806        ..      LDR      r0,[sp,#0x18]
        0x08002ab8:    30f7        .0      ADDS     r0,r0,#0xf7
        0x08002aba:    4281        .B      CMP      r1,r0
        0x08002abc:    9800        ..      LDR      r0,[sp,#0]
        0x08002abe:    d801        ..      BHI      0x8002ac4 ; hal_radar_init + 488
        0x08002ac0:    08c8        ..      LSRS     r0,r1,#3
        0x08002ac2:    381e        .8      SUBS     r0,r0,#0x1e
        0x08002ac4:    b2c0        ..      UXTB     r0,r0
        0x08002ac6:    f000fc67    ..g.    BL       radar_faston_time_set ; 0x8003398
        0x08002aca:    a823        #.      ADD      r0,sp,#0x8c
        0x08002acc:    2400        .$      MOVS     r4,#0
        0x08002ace:    80c4        ..      STRH     r4,[r0,#6]
        0x08002ad0:    7d31        1}      LDRB     r1,[r6,#0x14]
        0x08002ad2:    7041        Ap      STRB     r1,[r0,#1]
        0x08002ad4:    9d08        ..      LDR      r5,[sp,#0x20]
        0x08002ad6:    7869        ix      LDRB     r1,[r5,#1]
        0x08002ad8:    7001        .p      STRB     r1,[r0,#0]
        0x08002ada:    8af1        ..      LDRH     r1,[r6,#0x16]
        0x08002adc:    8081        ..      STRH     r1,[r0,#4]
        0x08002ade:    8b31        1.      LDRH     r1,[r6,#0x18]
        0x08002ae0:    8041        A.      STRH     r1,[r0,#2]
        0x08002ae2:    f000fc65    ..e.    BL       radar_filter_cfg ; 0x80033b0
        0x08002ae6:    a80b        ..      ADD      r0,sp,#0x2c
        0x08002ae8:    7004        .p      STRB     r4,[r0,#0]
        0x08002aea:    f000fc95    ....    BL       radar_filter_dma_cfg ; 0x8003418
        0x08002aee:    462a        *F      MOV      r2,r5
        0x08002af0:    3218        .2      ADDS     r2,r2,#0x18
        0x08002af2:    1c68        h.      ADDS     r0,r5,#1
        0x08002af4:    900a        ..      STR      r0,[sp,#0x28]
        0x08002af6:    4b27        'K      LDR      r3,[pc,#156] ; [0x8002b94] = 0x5dc0
        0x08002af8:    4927        'I      LDR      r1,[pc,#156] ; [0x8002b98] = 0x18cba80
        0x08002afa:    463e        >F      MOV      r6,r7
        0x08002afc:    4620         F      MOV      r0,r4
        0x08002afe:    e004        ..      B        0x8002b0a ; hal_radar_init + 558
        0x08002b00:    2600        .&      MOVS     r6,#0
        0x08002b02:    3218        .2      ADDS     r2,r2,#0x18
        0x08002b04:    1c64        d.      ADDS     r4,r4,#1
        0x08002b06:    2c08        .,      CMP      r4,#8
        0x08002b08:    d017        ..      BEQ      0x8002b3a ; hal_radar_init + 606
        0x08002b0a:    4617        .F      MOV      r7,r2
        0x08002b0c:    3f10        .?      SUBS     r7,r7,#0x10
        0x08002b0e:    683f        ?h      LDR      r7,[r7,#0]
        0x08002b10:    2f00        ./      CMP      r7,#0
        0x08002b12:    d00e        ..      BEQ      0x8002b32 ; hal_radar_init + 598
        0x08002b14:    429f        .B      CMP      r7,r3
        0x08002b16:    d310        ..      BCC      0x8002b3a ; hal_radar_init + 606
        0x08002b18:    267d        }&      MOVS     r6,#0x7d
        0x08002b1a:    00f6        ..      LSLS     r6,r6,#3
        0x08002b1c:    437e        ~C      MULS     r6,r7,r6
        0x08002b1e:    6817        .h      LDR      r7,[r2,#0]
        0x08002b20:    1f15        ..      SUBS     r5,r2,#4
        0x08002b22:    682d        -h      LDR      r5,[r5,#0]
        0x08002b24:    437d        }C      MULS     r5,r7,r5
        0x08002b26:    19ad        ..      ADDS     r5,r5,r6
        0x08002b28:    428d        .B      CMP      r5,r1
        0x08002b2a:    9e09        ..      LDR      r6,[sp,#0x24]
        0x08002b2c:    d800        ..      BHI      0x8002b30 ; hal_radar_init + 596
        0x08002b2e:    4606        .F      MOV      r6,r0
        0x08002b30:    4630        0F      MOV      r0,r6
        0x08002b32:    2c07        .,      CMP      r4,#7
        0x08002b34:    d2e4        ..      BCS      0x8002b00 ; hal_radar_init + 548
        0x08002b36:    2601        .&      MOVS     r6,#1
        0x08002b38:    e7e3        ..      B        0x8002b02 ; hal_radar_init + 550
        0x08002b3a:    9908        ..      LDR      r1,[sp,#0x20]
        0x08002b3c:    7809        .x      LDRB     r1,[r1,#0]
        0x08002b3e:    aa27        '.      ADD      r2,sp,#0x9c
        0x08002b40:    7051        Qp      STRB     r1,[r2,#1]
        0x08002b42:    43b0        .C      BICS     r0,r0,r6
        0x08002b44:    2101        .!      MOVS     r1,#1
        0x08002b46:    4001        .@      ANDS     r1,r1,r0
        0x08002b48:    7011        .p      STRB     r1,[r2,#0]
        0x08002b4a:    1c90        ..      ADDS     r0,r2,#2
        0x08002b4c:    2207        ."      MOVS     r2,#7
        0x08002b4e:    990a        ..      LDR      r1,[sp,#0x28]
        0x08002b50:    f7fdfcce    ....    BL       __aeabi_memcpy ; 0x80004f0
        0x08002b54:    9803        ..      LDR      r0,[sp,#0xc]
        0x08002b56:    2800        .(      CMP      r0,#0
        0x08002b58:    d003        ..      BEQ      0x8002b62 ; hal_radar_init + 646
        0x08002b5a:    a827        '.      ADD      r0,sp,#0x9c
        0x08002b5c:    f000fea4    ....    BL       radar_init_afc ; 0x80038a8
        0x08002b60:    e002        ..      B        0x8002b68 ; hal_radar_init + 652
        0x08002b62:    a827        '.      ADD      r0,sp,#0x9c
        0x08002b64:    f000fd18    ....    BL       radar_init ; 0x8003598
        0x08002b68:    200a        .       MOVS     r0,#0xa
        0x08002b6a:    902c        ,.      STR      r0,[sp,#0xb0]
        0x08002b6c:    480b        .H      LDR      r0,[pc,#44] ; [0x8002b9c] = 0x20020000
        0x08002b6e:    902b        +.      STR      r0,[sp,#0xac]
        0x08002b70:    20ff        .       MOVS     r0,#0xff
        0x08002b72:    3002        .0      ADDS     r0,#2
        0x08002b74:    902a        *.      STR      r0,[sp,#0xa8]
        0x08002b76:    a82a        *.      ADD      r0,sp,#0xa8
        0x08002b78:    f7fef99a    ....    BL       dc_cal_init ; 0x8000eb0
        0x08002b7c:    f7fef8c0    ....    BL       dc_cal ; 0x8000d00
        0x08002b80:    9902        ..      LDR      r1,[sp,#8]
        0x08002b82:    4308        .C      ORRS     r0,r0,r1
        0x08002b84:    b02d        -.      ADD      sp,sp,#0xb4
        0x08002b86:    bdf0        ..      POP      {r4-r7,pc}
    $d
    __arm_cp.1_0
        0x08002b88:    20001a48    H..     DCD    536877640
    __arm_cp.1_1
        0x08002b8c:    001e8481    ....    DCD    2000001
    __arm_cp.1_2
        0x08002b90:    fffff808    ....    DCD    4294965256
    __arm_cp.1_3
        0x08002b94:    00005dc0    .]..    DCD    24000
    __arm_cp.1_4
        0x08002b98:    018cba80    ....    DCD    26000000
    __arm_cp.1_5
        0x08002b9c:    20020000    ...     DCD    537001984
    $t
    hal_radar_start
        0x08002ba0:    b580        ..      PUSH     {r7,lr}
        0x08002ba2:    f001f88f    ....    BL       radar_rf_pwr_on ; 0x8003cc4
        0x08002ba6:    f001fa8b    ....    BL       radar_tx_pa_on ; 0x80040c0
        0x08002baa:    f000fce3    ....    BL       radar_frame_start ; 0x8003574
        0x08002bae:    bd80        ..      POP      {r7,pc}
    hal_uart_init
        0x08002bb0:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08002bb2:    b083        ..      SUB      sp,sp,#0xc
        0x08002bb4:    2802        .(      CMP      r0,#2
        0x08002bb6:    d901        ..      BLS      0x8002bbc ; hal_uart_init + 12
        0x08002bb8:    2402        .$      MOVS     r4,#2
        0x08002bba:    e073        s.      B        0x8002ca4 ; hal_uart_init + 244
        0x08002bbc:    460e        .F      MOV      r6,r1
        0x08002bbe:    4605        .F      MOV      r5,r0
        0x08002bc0:    a802        ..      ADD      r0,sp,#8
        0x08002bc2:    2400        .$      MOVS     r4,#0
        0x08002bc4:    7084        .p      STRB     r4,[r0,#2]
        0x08002bc6:    2181        .!      MOVS     r1,#0x81
        0x08002bc8:    0049        I.      LSLS     r1,r1,#1
        0x08002bca:    8001        ..      STRH     r1,[r0,#0]
        0x08002bcc:    2d02        .-      CMP      r5,#2
        0x08002bce:    d018        ..      BEQ      0x8002c02 ; hal_uart_init + 82
        0x08002bd0:    2d01        .-      CMP      r5,#1
        0x08002bd2:    d00a        ..      BEQ      0x8002bea ; hal_uart_init + 58
        0x08002bd4:    2d00        .-      CMP      r5,#0
        0x08002bd6:    d121        !.      BNE      0x8002c1c ; hal_uart_init + 108
        0x08002bd8:    af02        ..      ADD      r7,sp,#8
        0x08002bda:    70bc        .p      STRB     r4,[r7,#2]
        0x08002bdc:    2006        .       MOVS     r0,#6
        0x08002bde:    4639        9F      MOV      r1,r7
        0x08002be0:    f7feff68    ..h.    BL       gpio_init ; 0x8001ab4
        0x08002be4:    70bc        .p      STRB     r4,[r7,#2]
        0x08002be6:    2007        .       MOVS     r0,#7
        0x08002be8:    e015        ..      B        0x8002c16 ; hal_uart_init + 102
        0x08002bea:    af02        ..      ADD      r7,sp,#8
        0x08002bec:    2001        .       MOVS     r0,#1
        0x08002bee:    70b8        .p      STRB     r0,[r7,#2]
        0x08002bf0:    2009        .       MOVS     r0,#9
        0x08002bf2:    4639        9F      MOV      r1,r7
        0x08002bf4:    f7feff5e    ..^.    BL       gpio_init ; 0x8001ab4
        0x08002bf8:    2003        .       MOVS     r0,#3
        0x08002bfa:    9001        ..      STR      r0,[sp,#4]
        0x08002bfc:    70b8        .p      STRB     r0,[r7,#2]
        0x08002bfe:    2002        .       MOVS     r0,#2
        0x08002c00:    e004        ..      B        0x8002c0c ; hal_uart_init + 92
        0x08002c02:    af02        ..      ADD      r7,sp,#8
        0x08002c04:    2001        .       MOVS     r0,#1
        0x08002c06:    9001        ..      STR      r0,[sp,#4]
        0x08002c08:    70b8        .p      STRB     r0,[r7,#2]
        0x08002c0a:    2000        .       MOVS     r0,#0
        0x08002c0c:    4639        9F      MOV      r1,r7
        0x08002c0e:    f7feff51    ..Q.    BL       gpio_init ; 0x8001ab4
        0x08002c12:    9801        ..      LDR      r0,[sp,#4]
        0x08002c14:    70b8        .p      STRB     r0,[r7,#2]
        0x08002c16:    a902        ..      ADD      r1,sp,#8
        0x08002c18:    f7feff4c    ..L.    BL       gpio_init ; 0x8001ab4
        0x08002c1c:    00a8        ..      LSLS     r0,r5,#2
        0x08002c1e:    a123        #.      ADR      r1,{pc}+0x8e ; 0x8002cac
        0x08002c20:    5808        .X      LDR      r0,[r1,r0]
        0x08002c22:    4780        .G      BLX      r0
        0x08002c24:    4628        (F      MOV      r0,r5
        0x08002c26:    f001fbdd    ....    BL       uart_rx_fifo_clr ; 0x80043e4
        0x08002c2a:    4628        (F      MOV      r0,r5
        0x08002c2c:    f001fc00    ....    BL       uart_tx_fifo_clr ; 0x8004430
        0x08002c30:    6837        7h      LDR      r7,[r6,#0]
        0x08002c32:    f7fdfef1    ....    BL       clk_mcu_get ; 0x8000a18
        0x08002c36:    0900        ..      LSRS     r0,r0,#4
        0x08002c38:    4287        .B      CMP      r7,r0
        0x08002c3a:    d901        ..      BLS      0x8002c40 ; hal_uart_init + 144
        0x08002c3c:    2401        .$      MOVS     r4,#1
        0x08002c3e:    e031        1.      B        0x8002ca4 ; hal_uart_init + 244
        0x08002c40:    6831        1h      LDR      r1,[r6,#0]
        0x08002c42:    4628        (F      MOV      r0,r5
        0x08002c44:    f001fb32    ..2.    BL       uart_baudrate_set ; 0x80042ac
        0x08002c48:    7931        1y      LDRB     r1,[r6,#4]
        0x08002c4a:    4628        (F      MOV      r0,r5
        0x08002c4c:    f001fb50    ..P.    BL       uart_data_width_set ; 0x80042f0
        0x08002c50:    7971        qy      LDRB     r1,[r6,#5]
        0x08002c52:    4628        (F      MOV      r0,r5
        0x08002c54:    f001fbb2    ....    BL       uart_parity_set ; 0x80043bc
        0x08002c58:    79b1        .y      LDRB     r1,[r6,#6]
        0x08002c5a:    4628        (F      MOV      r0,r5
        0x08002c5c:    f001fbdc    ....    BL       uart_stop_bits_set ; 0x8004418
        0x08002c60:    4631        1F      MOV      r1,r6
        0x08002c62:    310b        .1      ADDS     r1,r1,#0xb
        0x08002c64:    4628        (F      MOV      r0,r5
        0x08002c66:    f001fb4d    ..M.    BL       uart_fifo_init ; 0x8004304
        0x08002c6a:    79f1        .y      LDRB     r1,[r6,#7]
        0x08002c6c:    4628        (F      MOV      r0,r5
        0x08002c6e:    f001fbcd    ....    BL       uart_set_dma_mode ; 0x800440c
        0x08002c72:    a011        ..      ADR      r0,{pc}+0x46 ; 0x8002cb8
        0x08002c74:    5d40        @]      LDRB     r0,[r0,r5]
        0x08002c76:    7a31        1z      LDRB     r1,[r6,#8]
        0x08002c78:    2900        .)      CMP      r1,#0
        0x08002c7a:    d006        ..      BEQ      0x8002c8a ; hal_uart_init + 218
        0x08002c7c:    211f        .!      MOVS     r1,#0x1f
        0x08002c7e:    4008        .@      ANDS     r0,r0,r1
        0x08002c80:    2101        .!      MOVS     r1,#1
        0x08002c82:    4081        .@      LSLS     r1,r1,r0
        0x08002c84:    480d        .H      LDR      r0,[pc,#52] ; [0x8002cbc] = 0xe000e100
        0x08002c86:    6001        .`      STR      r1,[r0,#0]
        0x08002c88:    e009        ..      B        0x8002c9e ; hal_uart_init + 238
        0x08002c8a:    211f        .!      MOVS     r1,#0x1f
        0x08002c8c:    4008        .@      ANDS     r0,r0,r1
        0x08002c8e:    2101        .!      MOVS     r1,#1
        0x08002c90:    4081        .@      LSLS     r1,r1,r0
        0x08002c92:    4851        QH      LDR      r0,[pc,#324] ; [0x8002dd8] = 0xe000e180
        0x08002c94:    6001        .`      STR      r1,[r0,#0]
        0x08002c96:    f3bf8f4f    ..O.    DSB      
        0x08002c9a:    f3bf8f6f    ..o.    ISB      
        0x08002c9e:    4808        .H      LDR      r0,[pc,#32] ; [0x8002cc0] = 0x20001a44
        0x08002ca0:    2120         !      MOVS     r1,#0x20
        0x08002ca2:    5541        AU      STRB     r1,[r0,r5]
        0x08002ca4:    4620         F      MOV      r0,r4
        0x08002ca6:    b003        ..      ADD      sp,sp,#0xc
        0x08002ca8:    bdf0        ..      POP      {r4-r7,pc}
        0x08002caa:    46c0        .F      MOV      r8,r8
    $d
    m_uart_enable
        0x08002cac:    08004201    .B..    DCD    134234625
        0x08002cb0:    08004215    .B..    DCD    134234645
        0x08002cb4:    08004229    )B..    DCD    134234665
    m_uart_nvic
        0x08002cb8:    00070605    ....    DCD    460293
    __arm_cp.0_2
        0x08002cbc:    e000e100    ....    DCD    3758153984
    __arm_cp.0_4
        0x08002cc0:    20001a44    D..     DCD    536877636
    $t
    hal_uart_transmit_dma
        0x08002cc4:    b570        p.      PUSH     {r4-r6,lr}
        0x08002cc6:    b082        ..      SUB      sp,sp,#8
        0x08002cc8:    4614        .F      MOV      r4,r2
        0x08002cca:    4602        .F      MOV      r2,r0
        0x08002ccc:    7800        .x      LDRB     r0,[r0,#0]
        0x08002cce:    2802        .(      CMP      r0,#2
        0x08002cd0:    d902        ..      BLS      0x8002cd8 ; hal_uart_transmit_dma + 20
        0x08002cd2:    2002        .       MOVS     r0,#2
        0x08002cd4:    b002        ..      ADD      sp,sp,#8
        0x08002cd6:    bd70        p.      POP      {r4-r6,pc}
        0x08002cd8:    6915        .i      LDR      r5,[r2,#0x10]
        0x08002cda:    460e        .F      MOV      r6,r1
        0x08002cdc:    f001fb1e    ....    BL       uart_get_dr_addr ; 0x800431c
        0x08002ce0:    4602        .F      MOV      r2,r0
        0x08002ce2:    2001        .       MOVS     r0,#1
        0x08002ce4:    9000        ..      STR      r0,[sp,#0]
        0x08002ce6:    4628        (F      MOV      r0,r5
        0x08002ce8:    4631        1F      MOV      r1,r6
        0x08002cea:    4623        #F      MOV      r3,r4
        0x08002cec:    f7fffa7e    ..~.    BL       hal_dma_start ; 0x80021ec
        0x08002cf0:    2800        .(      CMP      r0,#0
        0x08002cf2:    d000        ..      BEQ      0x8002cf6 ; hal_uart_transmit_dma + 50
        0x08002cf4:    200a        .       MOVS     r0,#0xa
        0x08002cf6:    b002        ..      ADD      sp,sp,#8
        0x08002cf8:    bd70        p.      POP      {r4-r6,pc}
        0x08002cfa:    0000        ..      MOVS     r0,r0
    invoke_cfar_callback
        0x08002cfc:    b510        ..      PUSH     {r4,lr}
        0x08002cfe:    4c1b        .L      LDR      r4,[pc,#108] ; [0x8002d6c] = 0x20001860
        0x08002d00:    6c60        `l      LDR      r0,[r4,#0x44]
        0x08002d02:    6c21        !l      LDR      r1,[r4,#0x40]
        0x08002d04:    1808        ..      ADDS     r0,r1,r0
        0x08002d06:    6420         d      STR      r0,[r4,#0x40]
        0x08002d08:    6be1        .k      LDR      r1,[r4,#0x3c]
        0x08002d0a:    4288        .B      CMP      r0,r1
        0x08002d0c:    d104        ..      BNE      0x8002d18 ; invoke_cfar_callback + 28
        0x08002d0e:    6ce0        .l      LDR      r0,[r4,#0x4c]
        0x08002d10:    4780        .G      BLX      r0
        0x08002d12:    6ba0        .k      LDR      r0,[r4,#0x38]
        0x08002d14:    6420         d      STR      r0,[r4,#0x40]
        0x08002d16:    e001        ..      B        0x8002d1c ; invoke_cfar_callback + 32
        0x08002d18:    6ca0        .l      LDR      r0,[r4,#0x48]
        0x08002d1a:    4780        .G      BLX      r0
        0x08002d1c:    6c20         l      LDR      r0,[r4,#0x40]
        0x08002d1e:    6d22        "m      LDR      r2,[r4,#0x50]
        0x08002d20:    2102        .!      MOVS     r1,#2
        0x08002d22:    4790        .G      BLX      r2
        0x08002d24:    bd10        ..      POP      {r4,pc}
        0x08002d26:    46c0        .F      MOV      r8,r8
    invoke_fft_callback
        0x08002d28:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x08002d2a:    4604        .F      MOV      r4,r0
        0x08002d2c:    2803        .(      CMP      r0,#3
        0x08002d2e:    d306        ..      BCC      0x8002d3e ; invoke_fft_callback + 22
        0x08002d30:    201c        .       MOVS     r0,#0x1c
        0x08002d32:    4360        `C      MULS     r0,r4,r0
        0x08002d34:    490d        .I      LDR      r1,[pc,#52] ; [0x8002d6c] = 0x20001860
        0x08002d36:    1808        ..      ADDS     r0,r1,r0
        0x08002d38:    6940        @i      LDR      r0,[r0,#0x14]
        0x08002d3a:    4780        .G      BLX      r0
        0x08002d3c:    bdb0        ..      POP      {r4,r5,r7,pc}
        0x08002d3e:    201c        .       MOVS     r0,#0x1c
        0x08002d40:    4360        `C      MULS     r0,r4,r0
        0x08002d42:    490a        .I      LDR      r1,[pc,#40] ; [0x8002d6c] = 0x20001860
        0x08002d44:    180d        ..      ADDS     r5,r1,r0
        0x08002d46:    68e8        .h      LDR      r0,[r5,#0xc]
        0x08002d48:    68a9        .h      LDR      r1,[r5,#8]
        0x08002d4a:    1808        ..      ADDS     r0,r1,r0
        0x08002d4c:    60a8        .`      STR      r0,[r5,#8]
        0x08002d4e:    6869        ih      LDR      r1,[r5,#4]
        0x08002d50:    4288        .B      CMP      r0,r1
        0x08002d52:    d104        ..      BNE      0x8002d5e ; invoke_fft_callback + 54
        0x08002d54:    6968        hi      LDR      r0,[r5,#0x14]
        0x08002d56:    4780        .G      BLX      r0
        0x08002d58:    6828        (h      LDR      r0,[r5,#0]
        0x08002d5a:    60a8        .`      STR      r0,[r5,#8]
        0x08002d5c:    e001        ..      B        0x8002d62 ; invoke_fft_callback + 58
        0x08002d5e:    6928        (i      LDR      r0,[r5,#0x10]
        0x08002d60:    4780        .G      BLX      r0
        0x08002d62:    68a8        .h      LDR      r0,[r5,#8]
        0x08002d64:    69aa        .i      LDR      r2,[r5,#0x18]
        0x08002d66:    4621        !F      MOV      r1,r4
        0x08002d68:    4790        .G      BLX      r2
        0x08002d6a:    bdb0        ..      POP      {r4,r5,r7,pc}
    $d
    __arm_cp.2_0
        0x08002d6c:    20001860    `..     DCD    536877152
    $t.22
    key_isr
        0x08002d70:    b580        ..      PUSH     {r7,lr}
        0x08002d72:    4803        .H      LDR      r0,[pc,#12] ; [0x8002d80] = 0x200019dc
        0x08002d74:    6800        .h      LDR      r0,[r0,#0]
        0x08002d76:    2800        .(      CMP      r0,#0
        0x08002d78:    d000        ..      BEQ      0x8002d7c ; key_isr + 12
        0x08002d7a:    4780        .G      BLX      r0
        0x08002d7c:    bd80        ..      POP      {r7,pc}
        0x08002d7e:    46c0        .F      MOV      r8,r8
    $d.23
    __arm_cp.11_0
        0x08002d80:    200019dc    ...     DCD    536877532
    $t.77
    lbd_isr
        0x08002d84:    4d12        .M      LDR      r5,[pc,#72] ; [0x8002dd0] = 0x40103842
        0x08002d86:    7828        (x      LDRB     r0,[r5,#0]
        0x08002d88:    2640        @&      MOVS     r6,#0x40
        0x08002d8a:    4330        0C      ORRS     r0,r0,r6
        0x08002d8c:    7028        (p      STRB     r0,[r5,#0]
        0x08002d8e:    7828        (x      LDRB     r0,[r5,#0]
        0x08002d90:    24bf        .$      MOVS     r4,#0xbf
        0x08002d92:    4020         @      ANDS     r0,r0,r4
        0x08002d94:    7028        (p      STRB     r0,[r5,#0]
        0x08002d96:    480f        .H      LDR      r0,[pc,#60] ; [0x8002dd4] = 0x200019e0
        0x08002d98:    6800        .h      LDR      r0,[r0,#0]
        0x08002d9a:    2800        .(      CMP      r0,#0
        0x08002d9c:    d000        ..      BEQ      0x8002da0 ; lbd_isr + 28
        0x08002d9e:    4780        .G      BLX      r0
        0x08002da0:    7868        hx      LDRB     r0,[r5,#1]
        0x08002da2:    4330        0C      ORRS     r0,r0,r6
        0x08002da4:    7068        hp      STRB     r0,[r5,#1]
        0x08002da6:    2001        .       MOVS     r0,#1
        0x08002da8:    0581        ..      LSLS     r1,r0,#22
        0x08002daa:    4a0b        .J      LDR      r2,[pc,#44] ; [0x8002dd8] = 0xe000e180
        0x08002dac:    6011        .`      STR      r1,[r2,#0]
        0x08002dae:    f3bf8f4f    ..O.    DSB      
        0x08002db2:    f3bf8f6f    ..o.    ISB      
        0x08002db6:    4909        .I      LDR      r1,[pc,#36] ; [0x8002ddc] = 0x4010344b
        0x08002db8:    780a        .x      LDRB     r2,[r1,#0]
        0x08002dba:    2320         #      MOVS     r3,#0x20
        0x08002dbc:    4313        .C      ORRS     r3,r3,r2
        0x08002dbe:    700b        .p      STRB     r3,[r1,#0]
        0x08002dc0:    794a        Jy      LDRB     r2,[r1,#5]
        0x08002dc2:    4022        "@      ANDS     r2,r2,r4
        0x08002dc4:    714a        Jq      STRB     r2,[r1,#5]
        0x08002dc6:    4906        .I      LDR      r1,[pc,#24] ; [0x8002de0] = 0x40103406
        0x08002dc8:    780a        .x      LDRB     r2,[r1,#0]
        0x08002dca:    4302        .C      ORRS     r2,r2,r0
        0x08002dcc:    700a        .p      STRB     r2,[r1,#0]
        0x08002dce:    e7fe        ..      B        0x8002dce ; lbd_isr + 74
    $d.78
    __arm_cp.39_0
        0x08002dd0:    40103842    B8.@    DCD    1074804802
    __arm_cp.39_1
        0x08002dd4:    200019e0    ...     DCD    536877536
    __arm_cp.39_2
        0x08002dd8:    e000e180    ....    DCD    3758154112
    __arm_cp.39_3
        0x08002ddc:    4010344b    K4.@    DCD    1074803787
    __arm_cp.39_4
        0x08002de0:    40103406    .4.@    DCD    1074803718
    $t
    main
        0x08002de4:    b082        ..      SUB      sp,sp,#8
        0x08002de6:    f001f9df    ....    BL       sys_clk_disable_radar ; 0x80041a8
        0x08002dea:    f001f9fd    ....    BL       sys_clk_enable_radar ; 0x80041e8
        0x08002dee:    f001f9e7    ....    BL       sys_clk_enable_dma ; 0x80041c0
        0x08002df2:    2002        .       MOVS     r0,#2
        0x08002df4:    f7fefee4    ....    BL       hal_clk_init ; 0x8001bc0
        0x08002df8:    f7fffa58    ..X.    BL       hal_dualtimer_init ; 0x80022ac
        0x08002dfc:    f7fdfe0c    ....    BL       clk_mcu_get ; 0x8000a18
        0x08002e00:    217d        }!      MOVS     r1,#0x7d
        0x08002e02:    00c9        ..      LSLS     r1,r1,#3
        0x08002e04:    f001fb96    ....    BL       __aeabi_uidiv ; 0x8004534
        0x08002e08:    1e40        @.      SUBS     r0,r0,#1
        0x08002e0a:    0e01        ..      LSRS     r1,r0,#24
        0x08002e0c:    d10d        ..      BNE      0x8002e2a ; main + 70
        0x08002e0e:    492e        .I      LDR      r1,[pc,#184] ; [0x8002ec8] = 0xffffff
        0x08002e10:    4a2e        .J      LDR      r2,[pc,#184] ; [0x8002ecc] = 0xe000e010
        0x08002e12:    6050        P`      STR      r0,[r2,#4]
        0x08002e14:    482e        .H      LDR      r0,[pc,#184] ; [0x8002ed0] = 0xe000ed20
        0x08002e16:    6803        .h      LDR      r3,[r0,#0]
        0x08002e18:    400b        .@      ANDS     r3,r3,r1
        0x08002e1a:    2103        .!      MOVS     r1,#3
        0x08002e1c:    0789        ..      LSLS     r1,r1,#30
        0x08002e1e:    1859        Y.      ADDS     r1,r3,r1
        0x08002e20:    6001        .`      STR      r1,[r0,#0]
        0x08002e22:    2000        .       MOVS     r0,#0
        0x08002e24:    6090        .`      STR      r0,[r2,#8]
        0x08002e26:    2007        .       MOVS     r0,#7
        0x08002e28:    6010        .`      STR      r0,[r2,#0]
        0x08002e2a:    2400        .$      MOVS     r4,#0
        0x08002e2c:    4929        )I      LDR      r1,[pc,#164] ; [0x8002ed4] = 0x200015b8
        0x08002e2e:    4620         F      MOV      r0,r4
        0x08002e30:    f7fffebe    ....    BL       hal_uart_init ; 0x8002bb0
        0x08002e34:    f000f85e    ..^.    BL       output_dma_config ; 0x8002ef4
        0x08002e38:    4d27        'M      LDR      r5,[pc,#156] ; [0x8002ed8] = 0x200016f4
        0x08002e3a:    4628        (F      MOV      r0,r5
        0x08002e3c:    f001fb04    ....    BL       write_data_frame_header ; 0x8004448
        0x08002e40:    2062        b       MOVS     r0,#0x62
        0x08002e42:    70e8        .p      STRB     r0,[r5,#3]
        0x08002e44:    f7fffa5c    ..\.    BL       hal_fft_init ; 0x8002300
        0x08002e48:    f000fb04    ....    BL       radar_fmcw_cfg ; 0x8003454
        0x08002e4c:    2003        .       MOVS     r0,#3
        0x08002e4e:    4923        #I      LDR      r1,[pc,#140] ; [0x8002edc] = 0x8004914
        0x08002e50:    f7fffa60    ..`.    BL       hal_fft_set_config ; 0x8002314
        0x08002e54:    2001        .       MOVS     r0,#1
        0x08002e56:    4922        "I      LDR      r1,[pc,#136] ; [0x8002ee0] = 0x800491c
        0x08002e58:    9001        ..      STR      r0,[sp,#4]
        0x08002e5a:    f7fffa5b    ..[.    BL       hal_fft_set_config ; 0x8002314
        0x08002e5e:    2004        .       MOVS     r0,#4
        0x08002e60:    4920         I      LDR      r1,[pc,#128] ; [0x8002ee4] = 0x200015a4
        0x08002e62:    f7fffa57    ..W.    BL       hal_fft_set_config ; 0x8002314
        0x08002e66:    4620         F      MOV      r0,r4
        0x08002e68:    f000fb8a    ....    BL       radar_frame_trigger_mode_set ; 0x8003580
        0x08002e6c:    f7fffe98    ....    BL       hal_radar_start ; 0x8002ba0
        0x08002e70:    4f1d        .O      LDR      r7,[pc,#116] ; [0x8002ee8] = 0x20001914
        0x08002e72:    4e1f        .N      LDR      r6,[pc,#124] ; [0x8002ef0] = 0x20001ab8
        0x08002e74:    4625        %F      MOV      r5,r4
        0x08002e76:    e006        ..      B        0x8002e86 ; main + 162
        0x08002e78:    f000ff24    ..$.    BL       radar_rf_pwr_on ; 0x8003cc4
        0x08002e7c:    f001f920    .. .    BL       radar_tx_pa_on ; 0x80040c0
        0x08002e80:    f000fb78    ..x.    BL       radar_frame_start ; 0x8003574
        0x08002e84:    6835        5h      LDR      r5,[r6,#0]
        0x08002e86:    6838        8h      LDR      r0,[r7,#0]
        0x08002e88:    4284        .B      CMP      r4,r0
        0x08002e8a:    d0fc        ..      BEQ      0x8002e86 ; main + 162
        0x08002e8c:    4812        .H      LDR      r0,[pc,#72] ; [0x8002ed8] = 0x200016f4
        0x08002e8e:    7204        .r      STRB     r4,[r0,#8]
        0x08002e90:    0e21        !.      LSRS     r1,r4,#24
        0x08002e92:    72c1        .r      STRB     r1,[r0,#0xb]
        0x08002e94:    0c21        !.      LSRS     r1,r4,#16
        0x08002e96:    7281        .r      STRB     r1,[r0,#0xa]
        0x08002e98:    0a21        !.      LSRS     r1,r4,#8
        0x08002e9a:    7241        Ar      STRB     r1,[r0,#9]
        0x08002e9c:    2123        #!      MOVS     r1,#0x23
        0x08002e9e:    00c9        ..      LSLS     r1,r1,#3
        0x08002ea0:    f000f85e    ..^.    BL       output_port_send_data ; 0x8002f60
        0x08002ea4:    9801        ..      LDR      r0,[sp,#4]
        0x08002ea6:    0341        A.      LSLS     r1,r0,#13
        0x08002ea8:    4810        .H      LDR      r0,[pc,#64] ; [0x8002eec] = 0x20010000
        0x08002eaa:    f000f859    ..Y.    BL       output_port_send_data ; 0x8002f60
        0x08002eae:    4268        hB      RSBS     r0,r5,#0
        0x08002eb0:    43e9        .C      MVNS     r1,r5
        0x08002eb2:    683c        <h      LDR      r4,[r7,#0]
        0x08002eb4:    e002        ..      B        0x8002ebc ; main + 216
        0x08002eb6:    189a        ..      ADDS     r2,r3,r2
        0x08002eb8:    2ac8        .*      CMP      r2,#0xc8
        0x08002eba:    d2dd        ..      BCS      0x8002e78 ; main + 148
        0x08002ebc:    6832        2h      LDR      r2,[r6,#0]
        0x08002ebe:    42aa        .B      CMP      r2,r5
        0x08002ec0:    460b        .F      MOV      r3,r1
        0x08002ec2:    d3f8        ..      BCC      0x8002eb6 ; main + 210
        0x08002ec4:    4603        .F      MOV      r3,r0
        0x08002ec6:    e7f6        ..      B        0x8002eb6 ; main + 210
    $d
    __arm_cp.8_0
        0x08002ec8:    00ffffff    ....    DCD    16777215
    __arm_cp.8_1
        0x08002ecc:    e000e010    ....    DCD    3758153744
    __arm_cp.8_2
        0x08002ed0:    e000ed20     ...    DCD    3758157088
    __arm_cp.8_3
        0x08002ed4:    200015b8    ...     DCD    536876472
    __arm_cp.8_4
        0x08002ed8:    200016f4    ...     DCD    536876788
    __arm_cp.8_5
        0x08002edc:    08004914    .I..    DCD    134236436
    __arm_cp.8_6
        0x08002ee0:    0800491c    .I..    DCD    134236444
    __arm_cp.8_7
        0x08002ee4:    200015a4    ...     DCD    536876452
    __arm_cp.8_8
        0x08002ee8:    20001914    ...     DCD    536877332
    __arm_cp.8_9
        0x08002eec:    20010000    ...     DCD    536936448
    __arm_cp.8_10
        0x08002ef0:    20001ab8    ...     DCD    536877752
    $t
    output_dma_config
        0x08002ef4:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x08002ef6:    484a        JH      LDR      r0,[pc,#296] ; [0x8003020] = 0x20001aa0
        0x08002ef8:    4914        .I      LDR      r1,[pc,#80] ; [0x8002f4c] = 0x1000203
        0x08002efa:    2500        .%      MOVS     r5,#0
        0x08002efc:    7005        .p      STRB     r5,[r0,#0]
        0x08002efe:    4c14        .L      LDR      r4,[pc,#80] ; [0x8002f50] = 0x20001918
        0x08002f00:    6104        .a      STR      r4,[r0,#0x10]
        0x08002f02:    6460        `d      STR      r0,[r4,#0x44]
        0x08002f04:    22e1        ."      MOVS     r2,#0xe1
        0x08002f06:    0312        ..      LSLS     r2,r2,#12
        0x08002f08:    6042        B`      STR      r2,[r0,#4]
        0x08002f0a:    6081        .`      STR      r1,[r0,#8]
        0x08002f0c:    7bc1        .{      LDRB     r1,[r0,#0xf]
        0x08002f0e:    2207        ."      MOVS     r2,#7
        0x08002f10:    430a        .C      ORRS     r2,r2,r1
        0x08002f12:    73c2        .s      STRB     r2,[r0,#0xf]
        0x08002f14:    1d20         .      ADDS     r0,r4,#4
        0x08002f16:    f7fff915    ....    BL       hal_dma_init_struct_init ; 0x8002144
        0x08002f1a:    2001        .       MOVS     r0,#1
        0x08002f1c:    60a0        .`      STR      r0,[r4,#8]
        0x08002f1e:    6065        e`      STR      r5,[r4,#4]
        0x08002f20:    480c        .H      LDR      r0,[pc,#48] ; [0x8002f54] = 0x40100000
        0x08002f22:    6020         `      STR      r0,[r4,#0]
        0x08002f24:    8325        %.      STRH     r5,[r4,#0x18]
        0x08002f26:    8aa0        ..      LDRH     r0,[r4,#0x14]
        0x08002f28:    2117        .!      MOVS     r1,#0x17
        0x08002f2a:    4388        .C      BICS     r0,r0,r1
        0x08002f2c:    82a0        ..      STRH     r0,[r4,#0x14]
        0x08002f2e:    68e0        .h      LDR      r0,[r4,#0xc]
        0x08002f30:    4909        .I      LDR      r1,[pc,#36] ; [0x8002f58] = 0xff8e0000
        0x08002f32:    4001        .@      ANDS     r1,r1,r0
        0x08002f34:    4809        .H      LDR      r0,[pc,#36] ; [0x8002f5c] = 0x100100
        0x08002f36:    1808        ..      ADDS     r0,r1,r0
        0x08002f38:    60e0        .`      STR      r0,[r4,#0xc]
        0x08002f3a:    f001f92b    ..+.    BL       sys_clk_disable_dma ; 0x8004194
        0x08002f3e:    f001f93f    ..?.    BL       sys_clk_enable_dma ; 0x80041c0
        0x08002f42:    4620         F      MOV      r0,r4
        0x08002f44:    f7fefec8    ....    BL       hal_dma_init ; 0x8001cd8
        0x08002f48:    bdb0        ..      POP      {r4,r5,r7,pc}
        0x08002f4a:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.0_1
        0x08002f4c:    01000203    ....    DCD    16777731
    __arm_cp.0_2
        0x08002f50:    20001918    ...     DCD    536877336
    __arm_cp.0_3
        0x08002f54:    40100000    ...@    DCD    1074790400
    __arm_cp.0_4
        0x08002f58:    ff8e0000    ....    DCD    4287496192
    __arm_cp.0_5
        0x08002f5c:    00100100    ....    DCD    1048832
    $t
    output_port_send_data
        0x08002f60:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08002f62:    b081        ..      SUB      sp,sp,#4
        0x08002f64:    460e        .F      MOV      r6,r1
        0x08002f66:    4604        .F      MOV      r4,r0
        0x08002f68:    0b08        ..      LSRS     r0,r1,#12
        0x08002f6a:    d033        3.      BEQ      0x8002fd4 ; output_port_send_data + 116
        0x08002f6c:    482d        -H      LDR      r0,[pc,#180] ; [0x8003024] = 0x7ff
        0x08002f6e:    0af5        ..      LSRS     r5,r6,#11
        0x08002f70:    4006        .@      ANDS     r6,r6,r0
        0x08002f72:    9600        ..      STR      r6,[sp,#0]
        0x08002f74:    2700        .'      MOVS     r7,#0
        0x08002f76:    4e2a        *N      LDR      r6,[pc,#168] ; [0x8003020] = 0x20001aa0
        0x08002f78:    6930        0i      LDR      r0,[r6,#0x10]
        0x08002f7a:    f7fefea9    ....    BL       hal_dma_get_state ; 0x8001cd0
        0x08002f7e:    2802        .(      CMP      r0,#2
        0x08002f80:    d103        ..      BNE      0x8002f8a ; output_port_send_data + 42
        0x08002f82:    6930        0i      LDR      r0,[r6,#0x10]
        0x08002f84:    2164        d!      MOVS     r1,#0x64
        0x08002f86:    f7fff90f    ....    BL       hal_dma_poll_transfer ; 0x80021a8
        0x08002f8a:    1e6d        m.      SUBS     r5,r5,#1
        0x08002f8c:    6930        0i      LDR      r0,[r6,#0x10]
        0x08002f8e:    f7fefe9f    ....    BL       hal_dma_get_state ; 0x8001cd0
        0x08002f92:    2801        .(      CMP      r0,#1
        0x08002f94:    d1fa        ..      BNE      0x8002f8c ; output_port_send_data + 44
        0x08002f96:    1939        9.      ADDS     r1,r7,r4
        0x08002f98:    2001        .       MOVS     r0,#1
        0x08002f9a:    02c2        ..      LSLS     r2,r0,#11
        0x08002f9c:    4630        0F      MOV      r0,r6
        0x08002f9e:    f7fffe91    ....    BL       hal_uart_transmit_dma ; 0x8002cc4
        0x08002fa2:    4820         H      LDR      r0,[pc,#128] ; [0x8003024] = 0x7ff
        0x08002fa4:    19c0        ..      ADDS     r0,r0,r7
        0x08002fa6:    1c47        G.      ADDS     r7,r0,#1
        0x08002fa8:    2d00        .-      CMP      r5,#0
        0x08002faa:    d1e5        ..      BNE      0x8002f78 ; output_port_send_data + 24
        0x08002fac:    9800        ..      LDR      r0,[sp,#0]
        0x08002fae:    2800        .(      CMP      r0,#0
        0x08002fb0:    d024        $.      BEQ      0x8002ffc ; output_port_send_data + 156
        0x08002fb2:    6930        0i      LDR      r0,[r6,#0x10]
        0x08002fb4:    f7fefe8c    ....    BL       hal_dma_get_state ; 0x8001cd0
        0x08002fb8:    2802        .(      CMP      r0,#2
        0x08002fba:    d103        ..      BNE      0x8002fc4 ; output_port_send_data + 100
        0x08002fbc:    6930        0i      LDR      r0,[r6,#0x10]
        0x08002fbe:    2164        d!      MOVS     r1,#0x64
        0x08002fc0:    f7fff8f2    ....    BL       hal_dma_poll_transfer ; 0x80021a8
        0x08002fc4:    6930        0i      LDR      r0,[r6,#0x10]
        0x08002fc6:    f7fefe83    ....    BL       hal_dma_get_state ; 0x8001cd0
        0x08002fca:    2801        .(      CMP      r0,#1
        0x08002fcc:    d1fa        ..      BNE      0x8002fc4 ; output_port_send_data + 100
        0x08002fce:    193c        <.      ADDS     r4,r7,r4
        0x08002fd0:    9e00        ..      LDR      r6,[sp,#0]
        0x08002fd2:    e00e        ..      B        0x8002ff2 ; output_port_send_data + 146
        0x08002fd4:    4d12        .M      LDR      r5,[pc,#72] ; [0x8003020] = 0x20001aa0
        0x08002fd6:    6928        (i      LDR      r0,[r5,#0x10]
        0x08002fd8:    f7fefe7a    ..z.    BL       hal_dma_get_state ; 0x8001cd0
        0x08002fdc:    2802        .(      CMP      r0,#2
        0x08002fde:    d103        ..      BNE      0x8002fe8 ; output_port_send_data + 136
        0x08002fe0:    6928        (i      LDR      r0,[r5,#0x10]
        0x08002fe2:    2164        d!      MOVS     r1,#0x64
        0x08002fe4:    f7fff8e0    ....    BL       hal_dma_poll_transfer ; 0x80021a8
        0x08002fe8:    6928        (i      LDR      r0,[r5,#0x10]
        0x08002fea:    f7fefe71    ..q.    BL       hal_dma_get_state ; 0x8001cd0
        0x08002fee:    2801        .(      CMP      r0,#1
        0x08002ff0:    d1fa        ..      BNE      0x8002fe8 ; output_port_send_data + 136
        0x08002ff2:    b2b2        ..      UXTH     r2,r6
        0x08002ff4:    480a        .H      LDR      r0,[pc,#40] ; [0x8003020] = 0x20001aa0
        0x08002ff6:    4621        !F      MOV      r1,r4
        0x08002ff8:    f7fffe64    ..d.    BL       hal_uart_transmit_dma ; 0x8002cc4
        0x08002ffc:    4c08        .L      LDR      r4,[pc,#32] ; [0x8003020] = 0x20001aa0
        0x08002ffe:    6920         i      LDR      r0,[r4,#0x10]
        0x08003000:    f7fefe66    ..f.    BL       hal_dma_get_state ; 0x8001cd0
        0x08003004:    2802        .(      CMP      r0,#2
        0x08003006:    d103        ..      BNE      0x8003010 ; output_port_send_data + 176
        0x08003008:    6920         i      LDR      r0,[r4,#0x10]
        0x0800300a:    2164        d!      MOVS     r1,#0x64
        0x0800300c:    f7fff8cc    ....    BL       hal_dma_poll_transfer ; 0x80021a8
        0x08003010:    6920         i      LDR      r0,[r4,#0x10]
        0x08003012:    f7fefe5d    ..].    BL       hal_dma_get_state ; 0x8001cd0
        0x08003016:    2801        .(      CMP      r0,#1
        0x08003018:    d1fa        ..      BNE      0x8003010 ; output_port_send_data + 176
        0x0800301a:    b001        ..      ADD      sp,sp,#4
        0x0800301c:    bdf0        ..      POP      {r4-r7,pc}
        0x0800301e:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.3_0
        0x08003020:    20001aa0    ...     DCD    536877728
    __arm_cp.3_1
        0x08003024:    000007ff    ....    DCD    2047
    $t
    pll_ana_clk_config
        0x08003028:    4770        pG      BX       lr
        0x0800302a:    0000        ..      MOVS     r0,r0
    $t.16
    pmu_clk_dcdc_set
        0x0800302c:    b570        p.      PUSH     {r4-r6,lr}
        0x0800302e:    4604        .F      MOV      r4,r0
        0x08003030:    4d15        .M      LDR      r5,[pc,#84] ; [0x8003088] = 0x40103405
        0x08003032:    1f6e        n.      SUBS     r6,r5,#5
        0x08003034:    f001fa74    ..t.    BL       xtal_freq_get ; 0x8004520
        0x08003038:    7831        1x      LDRB     r1,[r6,#0]
        0x0800303a:    2208        ."      MOVS     r2,#8
        0x0800303c:    430a        .C      ORRS     r2,r2,r1
        0x0800303e:    7032        2p      STRB     r2,[r6,#0]
        0x08003040:    1900        ..      ADDS     r0,r0,r4
        0x08003042:    0840        @.      LSRS     r0,r0,#1
        0x08003044:    4621        !F      MOV      r1,r4
        0x08003046:    f001fa75    ..u.    BL       __aeabi_uidiv ; 0x8004534
        0x0800304a:    7829        )x      LDRB     r1,[r5,#0]
        0x0800304c:    2207        ."      MOVS     r2,#7
        0x0800304e:    400a        .@      ANDS     r2,r2,r1
        0x08003050:    00c0        ..      LSLS     r0,r0,#3
        0x08003052:    1880        ..      ADDS     r0,r0,r2
        0x08003054:    3808        .8      SUBS     r0,r0,#8
        0x08003056:    7028        (p      STRB     r0,[r5,#0]
        0x08003058:    7828        (x      LDRB     r0,[r5,#0]
        0x0800305a:    2102        .!      MOVS     r1,#2
        0x0800305c:    4301        .C      ORRS     r1,r1,r0
        0x0800305e:    7029        )p      STRB     r1,[r5,#0]
        0x08003060:    7828        (x      LDRB     r0,[r5,#0]
        0x08003062:    21fd        .!      MOVS     r1,#0xfd
        0x08003064:    4001        .@      ANDS     r1,r1,r0
        0x08003066:    7029        )p      STRB     r1,[r5,#0]
        0x08003068:    4808        .H      LDR      r0,[pc,#32] ; [0x800308c] = 0x40103457
        0x0800306a:    78c1        .x      LDRB     r1,[r0,#3]
        0x0800306c:    2218        ."      MOVS     r2,#0x18
        0x0800306e:    430a        .C      ORRS     r2,r2,r1
        0x08003070:    70c2        .p      STRB     r2,[r0,#3]
        0x08003072:    78c1        .x      LDRB     r1,[r0,#3]
        0x08003074:    2220         "      MOVS     r2,#0x20
        0x08003076:    430a        .C      ORRS     r2,r2,r1
        0x08003078:    70c2        .p      STRB     r2,[r0,#3]
        0x0800307a:    7801        .x      LDRB     r1,[r0,#0]
        0x0800307c:    22f8        ."      MOVS     r2,#0xf8
        0x0800307e:    400a        .@      ANDS     r2,r2,r1
        0x08003080:    1d11        ..      ADDS     r1,r2,#4
        0x08003082:    7001        .p      STRB     r1,[r0,#0]
        0x08003084:    bd70        p.      POP      {r4-r6,pc}
        0x08003086:    46c0        .F      MOV      r8,r8
    $d.17
    __arm_cp.8_0
        0x08003088:    40103405    .4.@    DCD    1074803717
    __arm_cp.8_1
        0x0800308c:    40103457    W4.@    DCD    1074803799
    $t.30
    pmu_mode_get
        0x08003090:    4819        .H      LDR      r0,[pc,#100] ; [0x80030f8] = 0x200015e0
        0x08003092:    7800        .x      LDRB     r0,[r0,#0]
        0x08003094:    4770        pG      BX       lr
        0x08003096:    46c0        .F      MOV      r8,r8
    pmu_mode_set
        0x08003098:    b570        p.      PUSH     {r4-r6,lr}
        0x0800309a:    4605        .F      MOV      r5,r0
        0x0800309c:    4e16        .N      LDR      r6,[pc,#88] ; [0x80030f8] = 0x200015e0
        0x0800309e:    7830        0x      LDRB     r0,[r6,#0]
        0x080030a0:    2400        .$      MOVS     r4,#0
        0x080030a2:    28ff        .(      CMP      r0,#0xff
        0x080030a4:    d126        &.      BNE      0x80030f4 ; pmu_mode_set + 92
        0x080030a6:    f7fefaab    ....    BL       efuse_read_pmu_mode ; 0x8001600
        0x080030aa:    2d00        .-      CMP      r5,#0
        0x080030ac:    d003        ..      BEQ      0x80030b6 ; pmu_mode_set + 30
        0x080030ae:    2800        .(      CMP      r0,#0
        0x080030b0:    d101        ..      BNE      0x80030b6 ; pmu_mode_set + 30
        0x080030b2:    2401        .$      MOVS     r4,#1
        0x080030b4:    e01e        ..      B        0x80030f4 ; pmu_mode_set + 92
        0x080030b6:    4811        .H      LDR      r0,[pc,#68] ; [0x80030fc] = 0x40103456
        0x080030b8:    2d01        .-      CMP      r5,#1
        0x080030ba:    d00f        ..      BEQ      0x80030dc ; pmu_mode_set + 68
        0x080030bc:    2d00        .-      CMP      r5,#0
        0x080030be:    d118        ..      BNE      0x80030f2 ; pmu_mode_set + 90
        0x080030c0:    7801        .x      LDRB     r1,[r0,#0]
        0x080030c2:    221f        ."      MOVS     r2,#0x1f
        0x080030c4:    400a        .@      ANDS     r2,r2,r1
        0x080030c6:    7002        .p      STRB     r2,[r0,#0]
        0x080030c8:    7841        Ax      LDRB     r1,[r0,#1]
        0x080030ca:    220f        ."      MOVS     r2,#0xf
        0x080030cc:    400a        .@      ANDS     r2,r2,r1
        0x080030ce:    32b0        .2      ADDS     r2,r2,#0xb0
        0x080030d0:    7042        Bp      STRB     r2,[r0,#1]
        0x080030d2:    213a        :!      MOVS     r1,#0x3a
        0x080030d4:    7081        .p      STRB     r1,[r0,#2]
        0x080030d6:    2122        "!      MOVS     r1,#0x22
        0x080030d8:    70c1        .p      STRB     r1,[r0,#3]
        0x080030da:    e004        ..      B        0x80030e6 ; pmu_mode_set + 78
        0x080030dc:    7841        Ax      LDRB     r1,[r0,#1]
        0x080030de:    220f        ."      MOVS     r2,#0xf
        0x080030e0:    400a        .@      ANDS     r2,r2,r1
        0x080030e2:    32e0        .2      ADDS     r2,r2,#0xe0
        0x080030e4:    7042        Bp      STRB     r2,[r0,#1]
        0x080030e6:    210b        .!      MOVS     r1,#0xb
        0x080030e8:    7141        Aq      STRB     r1,[r0,#5]
        0x080030ea:    2120         !      MOVS     r1,#0x20
        0x080030ec:    7181        .q      STRB     r1,[r0,#6]
        0x080030ee:    216b        k!      MOVS     r1,#0x6b
        0x080030f0:    71c1        .q      STRB     r1,[r0,#7]
        0x080030f2:    7035        5p      STRB     r5,[r6,#0]
        0x080030f4:    4620         F      MOV      r0,r4
        0x080030f6:    bd70        p.      POP      {r4-r6,pc}
    $d.29
    __arm_cp.14_0
        0x080030f8:    200015e0    ...     DCD    536876512
    __arm_cp.14_1
        0x080030fc:    40103456    V4.@    DCD    1074803798
    $t.12
    pmu_rf_pwr_off
        0x08003100:    4805        .H      LDR      r0,[pc,#20] ; [0x8003118] = 0x40103468
        0x08003102:    7801        .x      LDRB     r1,[r0,#0]
        0x08003104:    227f        ."      MOVS     r2,#0x7f
        0x08003106:    400a        .@      ANDS     r2,r2,r1
        0x08003108:    7002        .p      STRB     r2,[r0,#0]
        0x0800310a:    4770        pG      BX       lr
    pmu_rf_pwr_on
        0x0800310c:    4802        .H      LDR      r0,[pc,#8] ; [0x8003118] = 0x40103468
        0x0800310e:    7801        .x      LDRB     r1,[r0,#0]
        0x08003110:    2280        ."      MOVS     r2,#0x80
        0x08003112:    430a        .C      ORRS     r2,r2,r1
        0x08003114:    7002        .p      STRB     r2,[r0,#0]
        0x08003116:    4770        pG      BX       lr
    $d.11
    __arm_cp.5_0
        0x08003118:    40103468    h4.@    DCD    1074803816
    $t.67
    pmu_set_dig_vcore
        0x0800311c:    2107        .!      MOVS     r1,#7
        0x0800311e:    4001        .@      ANDS     r1,r1,r0
        0x08003120:    4803        .H      LDR      r0,[pc,#12] ; [0x8003130] = 0x40103450
        0x08003122:    7802        .x      LDRB     r2,[r0,#0]
        0x08003124:    23f8        .#      MOVS     r3,#0xf8
        0x08003126:    4013        .@      ANDS     r3,r3,r2
        0x08003128:    1859        Y.      ADDS     r1,r3,r1
        0x0800312a:    7001        .p      STRB     r1,[r0,#0]
        0x0800312c:    4770        pG      BX       lr
        0x0800312e:    46c0        .F      MOV      r8,r8
    $d.68
    __arm_cp.34_0
        0x08003130:    40103450    P4.@    DCD    1074803792
    $t.85
    pmu_version_id_get
        0x08003134:    4801        .H      LDR      r0,[pc,#4] ; [0x800313c] = 0x4010346d
        0x08003136:    7800        .x      LDRB     r0,[r0,#0]
        0x08003138:    4770        pG      BX       lr
        0x0800313a:    46c0        .F      MOV      r8,r8
    $d.86
    __arm_cp.43_0
        0x0800313c:    4010346d    m4.@    DCD    1074803821
    $t.56
    radar_chirp_num_get
        0x08003140:    0140        @.      LSLS     r0,r0,#5
        0x08003142:    4908        .I      LDR      r1,[pc,#32] ; [0x8003164] = 0x40012804
        0x08003144:    5840        @X      LDR      r0,[r0,r1]
        0x08003146:    b280        ..      UXTH     r0,r0
        0x08003148:    1c40        @.      ADDS     r0,r0,#1
        0x0800314a:    4770        pG      BX       lr
    radar_chirp_num_set
        0x0800314c:    b510        ..      PUSH     {r4,lr}
        0x0800314e:    0140        @.      LSLS     r0,r0,#5
        0x08003150:    4a04        .J      LDR      r2,[pc,#16] ; [0x8003164] = 0x40012804
        0x08003152:    5883        .X      LDR      r3,[r0,r2]
        0x08003154:    4c46        FL      LDR      r4,[pc,#280] ; [0x8003270] = 0xffff0000
        0x08003156:    401c        .@      ANDS     r4,r4,r3
        0x08003158:    1e49        I.      SUBS     r1,r1,#1
        0x0800315a:    b289        ..      UXTH     r1,r1
        0x0800315c:    1861        a.      ADDS     r1,r4,r1
        0x0800315e:    5081        .P      STR      r1,[r0,r2]
        0x08003160:    bd10        ..      POP      {r4,pc}
        0x08003162:    46c0        .F      MOV      r8,r8
    $d.59
    __arm_cp.29_0
        0x08003164:    40012804    .(.@    DCD    1073817604
    $t.0
    radar_chirp_profile_config
        0x08003168:    b5f0        ..      PUSH     {r4-r7,lr}
        0x0800316a:    b08b        ..      SUB      sp,sp,#0x2c
        0x0800316c:    460e        .F      MOV      r6,r1
        0x0800316e:    9001        ..      STR      r0,[sp,#4]
        0x08003170:    680c        .h      LDR      r4,[r1,#0]
        0x08003172:    6848        Hh      LDR      r0,[r1,#4]
        0x08003174:    9005        ..      STR      r0,[sp,#0x14]
        0x08003176:    6888        .h      LDR      r0,[r1,#8]
        0x08003178:    9002        ..      STR      r0,[sp,#8]
        0x0800317a:    68cd        .h      LDR      r5,[r1,#0xc]
        0x0800317c:    6908        .i      LDR      r0,[r1,#0x10]
        0x0800317e:    9503        ..      STR      r5,[sp,#0xc]
        0x08003180:    9004        ..      STR      r0,[sp,#0x10]
        0x08003182:    4345        EC      MULS     r5,r0,r5
        0x08003184:    6a09        .j      LDR      r1,[r1,#0x20]
        0x08003186:    6a70        pj      LDR      r0,[r6,#0x24]
        0x08003188:    6ab7        .j      LDR      r7,[r6,#0x28]
        0x0800318a:    69b2        .i      LDR      r2,[r6,#0x18]
        0x0800318c:    2300        .#      MOVS     r3,#0
        0x0800318e:    42a7        .B      CMP      r7,r4
        0x08003190:    9009        ..      STR      r0,[sp,#0x24]
        0x08003192:    9108        ..      STR      r1,[sp,#0x20]
        0x08003194:    9207        ..      STR      r2,[sp,#0x1c]
        0x08003196:    d916        ..      BLS      0x80031c6 ; radar_chirp_profile_config + 94
        0x08003198:    6af0        .j      LDR      r0,[r6,#0x2c]
        0x0800319a:    9006        ..      STR      r0,[sp,#0x18]
        0x0800319c:    207d        }       MOVS     r0,#0x7d
        0x0800319e:    00c1        ..      LSLS     r1,r0,#3
        0x080031a0:    4628        (F      MOV      r0,r5
        0x080031a2:    930a        ..      STR      r3,[sp,#0x28]
        0x080031a4:    f001f9c6    ....    BL       __aeabi_uidiv ; 0x8004534
        0x080031a8:    9b0a        ..      LDR      r3,[sp,#0x28]
        0x080031aa:    1900        ..      ADDS     r0,r0,r4
        0x080031ac:    4287        .B      CMP      r7,r0
        0x080031ae:    4619        .F      MOV      r1,r3
        0x080031b0:    463a        :F      MOV      r2,r7
        0x080031b2:    d80a        ..      BHI      0x80031ca ; radar_chirp_profile_config + 98
        0x080031b4:    9906        ..      LDR      r1,[sp,#0x18]
        0x080031b6:    2900        .)      CMP      r1,#0
        0x080031b8:    d002        ..      BEQ      0x80031c0 ; radar_chirp_profile_config + 88
        0x080031ba:    0408        ..      LSLS     r0,r1,#16
        0x080031bc:    49ec        .I      LDR      r1,[pc,#944] ; [0x8003570] = 0xffff0000
        0x080031be:    1841        A.      ADDS     r1,r0,r1
        0x080031c0:    0090        ..      LSLS     r0,r2,#2
        0x080031c2:    1c43        C.      ADDS     r3,r0,#1
        0x080031c4:    e001        ..      B        0x80031ca ; radar_chirp_profile_config + 98
        0x080031c6:    4619        .F      MOV      r1,r3
        0x080031c8:    463a        :F      MOV      r2,r7
        0x080031ca:    7d30        0}      LDRB     r0,[r6,#0x14]
        0x080031cc:    4f29        )O      LDR      r7,[pc,#164] ; [0x8003274] = 0x1388
        0x080031ce:    2800        .(      CMP      r0,#0
        0x080031d0:    930a        ..      STR      r3,[sp,#0x28]
        0x080031d2:    9106        ..      STR      r1,[sp,#0x18]
        0x080031d4:    d00d        ..      BEQ      0x80031f2 ; radar_chirp_profile_config + 138
        0x080031d6:    207d        }       MOVS     r0,#0x7d
        0x080031d8:    00c1        ..      LSLS     r1,r0,#3
        0x080031da:    2b00        .+      CMP      r3,#0
        0x080031dc:    d001        ..      BEQ      0x80031e2 ; radar_chirp_profile_config + 122
        0x080031de:    1b15        ..      SUBS     r5,r2,r4
        0x080031e0:    434d        MC      MULS     r5,r1,r5
        0x080031e2:    006a        j.      LSLS     r2,r5,#1
        0x080031e4:    0080        ..      LSLS     r0,r0,#2
        0x080031e6:    1810        ..      ADDS     r0,r2,r0
        0x080031e8:    f001f9a4    ....    BL       __aeabi_uidiv ; 0x8004534
        0x080031ec:    0040        @.      LSLS     r0,r0,#1
        0x080031ee:    1c45        E.      ADDS     r5,r0,#1
        0x080031f0:    e009        ..      B        0x8003206 ; radar_chirp_profile_config + 158
        0x080031f2:    200d        .       MOVS     r0,#0xd
        0x080031f4:    0200        ..      LSLS     r0,r0,#8
        0x080031f6:    69f1        .i      LDR      r1,[r6,#0x1c]
        0x080031f8:    4341        AC      MULS     r1,r0,r1
        0x080031fa:    19c8        ..      ADDS     r0,r1,r7
        0x080031fc:    491e        .I      LDR      r1,[pc,#120] ; [0x8003278] = 0x2710
        0x080031fe:    f001f999    ....    BL       __aeabi_uidiv ; 0x8004534
        0x08003202:    4d1e        .M      LDR      r5,[pc,#120] ; [0x800327c] = 0x7fffe
        0x08003204:    4005        .@      ANDS     r5,r5,r0
        0x08003206:    9b03        ..      LDR      r3,[sp,#0xc]
        0x08003208:    9e02        ..      LDR      r6,[sp,#8]
        0x0800320a:    9801        ..      LDR      r0,[sp,#4]
        0x0800320c:    0140        @.      LSLS     r0,r0,#5
        0x0800320e:    0421        !.      LSLS     r1,r4,#16
        0x08003210:    4a1b        .J      LDR      r2,[pc,#108] ; [0x8003280] = 0x40012800
        0x08003212:    5081        .P      STR      r1,[r0,r2]
        0x08003214:    1884        ..      ADDS     r4,r0,r2
        0x08003216:    0430        0.      LSLS     r0,r6,#16
        0x08003218:    4ed5        .N      LDR      r6,[pc,#852] ; [0x8003570] = 0xffff0000
        0x0800321a:    1980        ..      ADDS     r0,r0,r6
        0x0800321c:    9905        ..      LDR      r1,[sp,#0x14]
        0x0800321e:    1e49        I.      SUBS     r1,r1,#1
        0x08003220:    b289        ..      UXTH     r1,r1
        0x08003222:    4301        .C      ORRS     r1,r1,r0
        0x08003224:    6061        a`      STR      r1,[r4,#4]
        0x08003226:    200d        .       MOVS     r0,#0xd
        0x08003228:    0300        ..      LSLS     r0,r0,#12
        0x0800322a:    4358        XC      MULS     r0,r3,r0
        0x0800322c:    19c0        ..      ADDS     r0,r0,r7
        0x0800322e:    4912        .I      LDR      r1,[pc,#72] ; [0x8003278] = 0x2710
        0x08003230:    f001f980    ....    BL       __aeabi_uidiv ; 0x8004534
        0x08003234:    9904        ..      LDR      r1,[sp,#0x10]
        0x08003236:    0409        ..      LSLS     r1,r1,#16
        0x08003238:    1989        ..      ADDS     r1,r1,r6
        0x0800323a:    b280        ..      UXTH     r0,r0
        0x0800323c:    4308        .C      ORRS     r0,r0,r1
        0x0800323e:    60a0        .`      STR      r0,[r4,#8]
        0x08003240:    0428        (.      LSLS     r0,r5,#16
        0x08003242:    9907        ..      LDR      r1,[sp,#0x1c]
        0x08003244:    1e49        I.      SUBS     r1,r1,#1
        0x08003246:    b289        ..      UXTH     r1,r1
        0x08003248:    1840        @.      ADDS     r0,r0,r1
        0x0800324a:    60e0        .`      STR      r0,[r4,#0xc]
        0x0800324c:    9808        ..      LDR      r0,[sp,#0x20]
        0x0800324e:    1e40        @.      SUBS     r0,r0,#1
        0x08003250:    b280        ..      UXTH     r0,r0
        0x08003252:    6120         a      STR      r0,[r4,#0x10]
        0x08003254:    20ff        .       MOVS     r0,#0xff
        0x08003256:    0600        ..      LSLS     r0,r0,#24
        0x08003258:    9909        ..      LDR      r1,[sp,#0x24]
        0x0800325a:    4381        .C      BICS     r1,r1,r0
        0x0800325c:    6161        aa      STR      r1,[r4,#0x14]
        0x0800325e:    2000        .       MOVS     r0,#0
        0x08003260:    61a0        .a      STR      r0,[r4,#0x18]
        0x08003262:    980a        ..      LDR      r0,[sp,#0x28]
        0x08003264:    b280        ..      UXTH     r0,r0
        0x08003266:    9906        ..      LDR      r1,[sp,#0x18]
        0x08003268:    4308        .C      ORRS     r0,r0,r1
        0x0800326a:    61e0        .a      STR      r0,[r4,#0x1c]
        0x0800326c:    b00b        ..      ADD      sp,sp,#0x2c
        0x0800326e:    bdf0        ..      POP      {r4-r7,pc}
    $d.1
    __arm_cp.0_0
        0x08003270:    ffff0000    ....    DCD    4294901760
    __arm_cp.0_1
        0x08003274:    00001388    ....    DCD    5000
    __arm_cp.0_2
        0x08003278:    00002710    .'..    DCD    10000
    __arm_cp.0_3
        0x0800327c:    0007fffe    ....    DCD    524286
    __arm_cp.0_4
        0x08003280:    40012800    .(.@    DCD    1073817600
    $t.68
    radar_dcoc_set
        0x08003284:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x08003286:    4a0b        .J      LDR      r2,[pc,#44] ; [0x80032b4] = 0x40103048
        0x08003288:    7813        .x      LDRB     r3,[r2,#0]
        0x0800328a:    2408        .$      MOVS     r4,#8
        0x0800328c:    431c        .C      ORRS     r4,r4,r3
        0x0800328e:    7014        .p      STRB     r4,[r2,#0]
        0x08003290:    233f        ?#      MOVS     r3,#0x3f
        0x08003292:    4018        .@      ANDS     r0,r0,r3
        0x08003294:    7854        Tx      LDRB     r4,[r2,#1]
        0x08003296:    25c0        .%      MOVS     r5,#0xc0
        0x08003298:    402c        ,@      ANDS     r4,r4,r5
        0x0800329a:    1820         .      ADDS     r0,r4,r0
        0x0800329c:    7050        Pp      STRB     r0,[r2,#1]
        0x0800329e:    7850        Px      LDRB     r0,[r2,#1]
        0x080032a0:    2440        @$      MOVS     r4,#0x40
        0x080032a2:    4304        .C      ORRS     r4,r4,r0
        0x080032a4:    7054        Tp      STRB     r4,[r2,#1]
        0x080032a6:    4019        .@      ANDS     r1,r1,r3
        0x080032a8:    7890        .x      LDRB     r0,[r2,#2]
        0x080032aa:    4028        (@      ANDS     r0,r0,r5
        0x080032ac:    1840        @.      ADDS     r0,r0,r1
        0x080032ae:    7090        .p      STRB     r0,[r2,#2]
        0x080032b0:    bdb0        ..      POP      {r4,r5,r7,pc}
        0x080032b2:    46c0        .F      MOV      r8,r8
    $d.69
    __arm_cp.34_0
        0x080032b4:    40103048    H0.@    DCD    1074802760
    $t.52
    radar_deinit
        0x080032b8:    b5f0        ..      PUSH     {r4-r7,lr}
        0x080032ba:    b083        ..      SUB      sp,sp,#0xc
        0x080032bc:    9002        ..      STR      r0,[sp,#8]
        0x080032be:    f000fedb    ....    BL       radar_tx_pa_off ; 0x8004078
        0x080032c2:    4d32        2M      LDR      r5,[pc,#200] ; [0x800338c] = 0x40103020
        0x080032c4:    7ae8        .z      LDRB     r0,[r5,#0xb]
        0x080032c6:    21bb        .!      MOVS     r1,#0xbb
        0x080032c8:    4001        .@      ANDS     r1,r1,r0
        0x080032ca:    72e9        .r      STRB     r1,[r5,#0xb]
        0x080032cc:    7c68        h|      LDRB     r0,[r5,#0x11]
        0x080032ce:    21ef        .!      MOVS     r1,#0xef
        0x080032d0:    4001        .@      ANDS     r1,r1,r0
        0x080032d2:    7469        it      STRB     r1,[r5,#0x11]
        0x080032d4:    7f28        (.      LDRB     r0,[r5,#0x1c]
        0x080032d6:    21de        .!      MOVS     r1,#0xde
        0x080032d8:    9101        ..      STR      r1,[sp,#4]
        0x080032da:    4008        .@      ANDS     r0,r0,r1
        0x080032dc:    7728        (w      STRB     r0,[r5,#0x1c]
        0x080032de:    7fa8        ..      LDRB     r0,[r5,#0x1e]
        0x080032e0:    26fe        .&      MOVS     r6,#0xfe
        0x080032e2:    4030        0@      ANDS     r0,r0,r6
        0x080032e4:    77a8        .w      STRB     r0,[r5,#0x1e]
        0x080032e6:    482a        *H      LDR      r0,[pc,#168] ; [0x8003390] = 0x40103041
        0x080032e8:    7801        .x      LDRB     r1,[r0,#0]
        0x080032ea:    227f        ."      MOVS     r2,#0x7f
        0x080032ec:    400a        .@      ANDS     r2,r2,r1
        0x080032ee:    7002        .p      STRB     r2,[r0,#0]
        0x080032f0:    7841        Ax      LDRB     r1,[r0,#1]
        0x080032f2:    4031        1@      ANDS     r1,r1,r6
        0x080032f4:    7041        Ap      STRB     r1,[r0,#1]
        0x080032f6:    4c27        'L      LDR      r4,[pc,#156] ; [0x8003394] = 0x40103000
        0x080032f8:    7f20         .      LDRB     r0,[r4,#0x1c]
        0x080032fa:    4030        0@      ANDS     r0,r0,r6
        0x080032fc:    7720         w      STRB     r0,[r4,#0x1c]
        0x080032fe:    7f60        `.      LDRB     r0,[r4,#0x1d]
        0x08003300:    21df        .!      MOVS     r1,#0xdf
        0x08003302:    4001        .@      ANDS     r1,r1,r0
        0x08003304:    7761        aw      STRB     r1,[r4,#0x1d]
        0x08003306:    7fa0        ..      LDRB     r0,[r4,#0x1e]
        0x08003308:    27bf        .'      MOVS     r7,#0xbf
        0x0800330a:    4038        8@      ANDS     r0,r0,r7
        0x0800330c:    77a0        .w      STRB     r0,[r4,#0x1e]
        0x0800330e:    7f20         .      LDRB     r0,[r4,#0x1c]
        0x08003310:    218f        .!      MOVS     r1,#0x8f
        0x08003312:    4001        .@      ANDS     r1,r1,r0
        0x08003314:    3120         1      ADDS     r1,r1,#0x20
        0x08003316:    7721        !w      STRB     r1,[r4,#0x1c]
        0x08003318:    7f28        (.      LDRB     r0,[r5,#0x1c]
        0x0800331a:    4038        8@      ANDS     r0,r0,r7
        0x0800331c:    7728        (w      STRB     r0,[r5,#0x1c]
        0x0800331e:    7921        !y      LDRB     r1,[r4,#4]
        0x08003320:    20f8        .       MOVS     r0,#0xf8
        0x08003322:    4001        .@      ANDS     r1,r1,r0
        0x08003324:    7121        !q      STRB     r1,[r4,#4]
        0x08003326:    7b21        !{      LDRB     r1,[r4,#0xc]
        0x08003328:    4031        1@      ANDS     r1,r1,r6
        0x0800332a:    7321        !s      STRB     r1,[r4,#0xc]
        0x0800332c:    9902        ..      LDR      r1,[sp,#8]
        0x0800332e:    2901        .)      CMP      r1,#1
        0x08003330:    d105        ..      BNE      0x800333e ; radar_deinit + 134
        0x08003332:    7821        !x      LDRB     r1,[r4,#0]
        0x08003334:    4001        .@      ANDS     r1,r1,r0
        0x08003336:    7021        !p      STRB     r1,[r4,#0]
        0x08003338:    7a20         z      LDRB     r0,[r4,#8]
        0x0800333a:    4030        0@      ANDS     r0,r0,r6
        0x0800333c:    7220         r      STRB     r0,[r4,#8]
        0x0800333e:    f7fffedf    ....    BL       pmu_rf_pwr_off ; 0x8003100
        0x08003342:    7ba8        .{      LDRB     r0,[r5,#0xe]
        0x08003344:    4038        8@      ANDS     r0,r0,r7
        0x08003346:    73a8        .s      STRB     r0,[r5,#0xe]
        0x08003348:    7be8        .{      LDRB     r0,[r5,#0xf]
        0x0800334a:    21f7        .!      MOVS     r1,#0xf7
        0x0800334c:    4008        .@      ANDS     r0,r0,r1
        0x0800334e:    73e8        .s      STRB     r0,[r5,#0xf]
        0x08003350:    7c28        (|      LDRB     r0,[r5,#0x10]
        0x08003352:    9a01        ..      LDR      r2,[sp,#4]
        0x08003354:    4010        .@      ANDS     r0,r0,r2
        0x08003356:    7428        (t      STRB     r0,[r5,#0x10]
        0x08003358:    7c68        h|      LDRB     r0,[r5,#0x11]
        0x0800335a:    4008        .@      ANDS     r0,r0,r1
        0x0800335c:    7468        ht      STRB     r0,[r5,#0x11]
        0x0800335e:    7fe0        ..      LDRB     r0,[r4,#0x1f]
        0x08003360:    211f        .!      MOVS     r1,#0x1f
        0x08003362:    4001        .@      ANDS     r1,r1,r0
        0x08003364:    77e1        .w      STRB     r1,[r4,#0x1f]
        0x08003366:    7928        (y      LDRB     r0,[r5,#4]
        0x08003368:    21fd        .!      MOVS     r1,#0xfd
        0x0800336a:    4001        .@      ANDS     r1,r1,r0
        0x0800336c:    7129        )q      STRB     r1,[r5,#4]
        0x0800336e:    9802        ..      LDR      r0,[sp,#8]
        0x08003370:    f000fed0    ....    BL       rf_ldo_sdm_en_clear ; 0x8004114
        0x08003374:    7828        (x      LDRB     r0,[r5,#0]
        0x08003376:    4030        0@      ANDS     r0,r0,r6
        0x08003378:    7028        (p      STRB     r0,[r5,#0]
        0x0800337a:    78a8        .x      LDRB     r0,[r5,#2]
        0x0800337c:    4030        0@      ANDS     r0,r0,r6
        0x0800337e:    70a8        .p      STRB     r0,[r5,#2]
        0x08003380:    7928        (y      LDRB     r0,[r5,#4]
        0x08003382:    4030        0@      ANDS     r0,r0,r6
        0x08003384:    7128        (q      STRB     r0,[r5,#4]
        0x08003386:    b003        ..      ADD      sp,sp,#0xc
        0x08003388:    bdf0        ..      POP      {r4-r7,pc}
        0x0800338a:    46c0        .F      MOV      r8,r8
    $d.53
    __arm_cp.26_0
        0x0800338c:    40103020     0.@    DCD    1074802720
    __arm_cp.26_1
        0x08003390:    40103041    A0.@    DCD    1074802753
    __arm_cp.26_2
        0x08003394:    40103000    .0.@    DCD    1074802688
    $t.44
    radar_faston_time_set
        0x08003398:    21ff        .!      MOVS     r1,#0xff
        0x0800339a:    0409        ..      LSLS     r1,r1,#16
        0x0800339c:    4a03        .J      LDR      r2,[pc,#12] ; [0x80033ac] = 0x40012060
        0x0800339e:    6813        .h      LDR      r3,[r2,#0]
        0x080033a0:    438b        .C      BICS     r3,r3,r1
        0x080033a2:    0400        ..      LSLS     r0,r0,#16
        0x080033a4:    1818        ..      ADDS     r0,r3,r0
        0x080033a6:    6010        .`      STR      r0,[r2,#0]
        0x080033a8:    4770        pG      BX       lr
        0x080033aa:    46c0        .F      MOV      r8,r8
    $d.45
    __arm_cp.22_0
        0x080033ac:    40012060    ` .@    DCD    1073815648
    $t.0
    radar_filter_cfg
        0x080033b0:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x080033b2:    4604        .F      MOV      r4,r0
        0x080033b4:    7800        .x      LDRB     r0,[r0,#0]
        0x080033b6:    2501        .%      MOVS     r5,#1
        0x080033b8:    2800        .(      CMP      r0,#0
        0x080033ba:    4628        (F      MOV      r0,r5
        0x080033bc:    d103        ..      BNE      0x80033c6 ; radar_filter_cfg + 22
        0x080033be:    f000fd65    ..e.    BL       radar_rx_ch_get ; 0x8003e8c
        0x080033c2:    1e41        A.      SUBS     r1,r0,#1
        0x080033c4:    4188        .A      SBCS     r0,r0,r1
        0x080033c6:    4913        .I      LDR      r1,[pc,#76] ; [0x8003414] = 0x40013000
        0x080033c8:    680a        .h      LDR      r2,[r1,#0]
        0x080033ca:    230c        .#      MOVS     r3,#0xc
        0x080033cc:    4013        .@      ANDS     r3,r3,r2
        0x080033ce:    1818        ..      ADDS     r0,r3,r0
        0x080033d0:    7862        bx      LDRB     r2,[r4,#1]
        0x080033d2:    07d2        ..      LSLS     r2,r2,#31
        0x080033d4:    0f92        ..      LSRS     r2,r2,#30
        0x080033d6:    1880        ..      ADDS     r0,r0,r2
        0x080033d8:    78a2        .x      LDRB     r2,[r4,#2]
        0x080033da:    0112        ..      LSLS     r2,r2,#4
        0x080033dc:    1880        ..      ADDS     r0,r0,r2
        0x080033de:    78e2        .x      LDRB     r2,[r4,#3]
        0x080033e0:    0312        ..      LSLS     r2,r2,#12
        0x080033e2:    1880        ..      ADDS     r0,r0,r2
        0x080033e4:    88a2        ..      LDRH     r2,[r4,#4]
        0x080033e6:    1e52        R.      SUBS     r2,r2,#1
        0x080033e8:    0592        ..      LSLS     r2,r2,#22
        0x080033ea:    0892        ..      LSRS     r2,r2,#2
        0x080033ec:    1880        ..      ADDS     r0,r0,r2
        0x080033ee:    79a2        .y      LDRB     r2,[r4,#6]
        0x080033f0:    07d2        ..      LSLS     r2,r2,#31
        0x080033f2:    0852        R.      LSRS     r2,r2,#1
        0x080033f4:    1880        ..      ADDS     r0,r0,r2
        0x080033f6:    79e2        .y      LDRB     r2,[r4,#7]
        0x080033f8:    07d2        ..      LSLS     r2,r2,#31
        0x080033fa:    4302        .C      ORRS     r2,r2,r0
        0x080033fc:    600a        .`      STR      r2,[r1,#0]
        0x080033fe:    04e8        ..      LSLS     r0,r5,#19
        0x08003400:    690a        .i      LDR      r2,[r1,#0x10]
        0x08003402:    4302        .C      ORRS     r2,r2,r0
        0x08003404:    610a        .a      STR      r2,[r1,#0x10]
        0x08003406:    bdb0        ..      POP      {r4,r5,r7,pc}
    radar_filter_chirp_size_get
        0x08003408:    4802        .H      LDR      r0,[pc,#8] ; [0x8003414] = 0x40013000
        0x0800340a:    6800        .h      LDR      r0,[r0,#0]
        0x0800340c:    0080        ..      LSLS     r0,r0,#2
        0x0800340e:    0d80        ..      LSRS     r0,r0,#22
        0x08003410:    1c40        @.      ADDS     r0,r0,#1
        0x08003412:    4770        pG      BX       lr
    $d.3
    __arm_cp.1_0
        0x08003414:    40013000    .0.@    DCD    1073819648
    $t.10
    radar_filter_dma_cfg
        0x08003418:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x0800341a:    4604        .F      MOV      r4,r0
        0x0800341c:    2001        .       MOVS     r0,#1
        0x0800341e:    0485        ..      LSLS     r5,r0,#18
        0x08003420:    78a0        .x      LDRB     r0,[r4,#2]
        0x08003422:    2800        .(      CMP      r0,#0
        0x08003424:    d104        ..      BNE      0x8003430 ; radar_filter_dma_cfg + 24
        0x08003426:    f000fd31    ..1.    BL       radar_rx_ch_get ; 0x8003e8c
        0x0800342a:    2800        .(      CMP      r0,#0
        0x0800342c:    d100        ..      BNE      0x8003430 ; radar_filter_dma_cfg + 24
        0x0800342e:    4605        .F      MOV      r5,r0
        0x08003430:    2007        .       MOVS     r0,#7
        0x08003432:    0400        ..      LSLS     r0,r0,#16
        0x08003434:    4906        .I      LDR      r1,[pc,#24] ; [0x8003450] = 0x40013010
        0x08003436:    680a        .h      LDR      r2,[r1,#0]
        0x08003438:    4382        .C      BICS     r2,r2,r0
        0x0800343a:    432a        *C      ORRS     r2,r2,r5
        0x0800343c:    7820         x      LDRB     r0,[r4,#0]
        0x0800343e:    07c0        ..      LSLS     r0,r0,#31
        0x08003440:    0bc0        ..      LSRS     r0,r0,#15
        0x08003442:    4310        .C      ORRS     r0,r0,r2
        0x08003444:    7862        bx      LDRB     r2,[r4,#1]
        0x08003446:    07d2        ..      LSLS     r2,r2,#31
        0x08003448:    0b92        ..      LSRS     r2,r2,#14
        0x0800344a:    4302        .C      ORRS     r2,r2,r0
        0x0800344c:    600a        .`      STR      r2,[r1,#0]
        0x0800344e:    bdb0        ..      POP      {r4,r5,r7,pc}
    $d.11
    __arm_cp.5_0
        0x08003450:    40013010    .0.@    DCD    1073819664
    $t
    radar_fmcw_cfg
        0x08003454:    b510        ..      PUSH     {r4,lr}
        0x08003456:    b0ec        ..      SUB      sp,sp,#0x1b0
        0x08003458:    206b        k       MOVS     r0,#0x6b
        0x0800345a:    0082        ..      LSLS     r2,r0,#2
        0x0800345c:    ac01        ..      ADD      r4,sp,#4
        0x0800345e:    4909        .I      LDR      r1,[pc,#36] ; [0x8003484] = 0x8004768
        0x08003460:    4620         F      MOV      r0,r4
        0x08003462:    f7fcff1d    ....    BL       __aeabi_memcpy4 ; 0x80002a0
        0x08003466:    2100        .!      MOVS     r1,#0
        0x08003468:    4620         F      MOV      r0,r4
        0x0800346a:    f7fffa37    ..7.    BL       hal_radar_init ; 0x80028dc
        0x0800346e:    2800        .(      CMP      r0,#0
        0x08003470:    d002        ..      BEQ      0x8003478 ; radar_fmcw_cfg + 36
        0x08003472:    a005        ..      ADR      r0,{pc}+0x16 ; 0x8003488
        0x08003474:    f7fdf808    ....    BL       puts ; 0x8000488
        0x08003478:    2000        .       MOVS     r0,#0
        0x0800347a:    2140        @!      MOVS     r1,#0x40
        0x0800347c:    f000fbbe    ....    BL       radar_irq_enable ; 0x8003bfc
        0x08003480:    b06c        l.      ADD      sp,sp,#0x1b0
        0x08003482:    bd10        ..      POP      {r4,pc}
    $d
    __arm_cp.0_0
        0x08003484:    08004768    hG..    DCD    134236008
        0x08003488:    4f525245    ERRO    DCD    1330795077
        0x0800348c:    72203a52    R: r    DCD    1914714706
        0x08003490:    72616461    adar    DCD    1918985313
        0x08003494:    696e6920     ini    DCD    1768843552
        0x08003498:    61662074    t fa    DCD    1634082932
        0x0800349c:    0d216c69    il!.    DCD    220294249
        0x080034a0:    00000000    ....    DCD    0
    $t.24
    radar_frame_config
        0x080034a4:    b570        p.      PUSH     {r4-r6,lr}
        0x080034a6:    4604        .F      MOV      r4,r0
        0x080034a8:    6845        Eh      LDR      r5,[r0,#4]
        0x080034aa:    f000f849    ..I.    BL       radar_frame_interval_random_ctrl_flag_get ; 0x8003540
        0x080034ae:    2801        .(      CMP      r0,#1
        0x080034b0:    d101        ..      BNE      0x80034b6 ; radar_frame_config + 18
        0x080034b2:    2600        .&      MOVS     r6,#0
        0x080034b4:    e002        ..      B        0x80034bc ; radar_frame_config + 24
        0x080034b6:    6820         h      LDR      r0,[r4,#0]
        0x080034b8:    1e40        @.      SUBS     r0,r0,#1
        0x080034ba:    b286        ..      UXTH     r6,r0
        0x080034bc:    481f        .H      LDR      r0,[pc,#124] ; [0x800353c] = 0x200019e4
        0x080034be:    6801        .h      LDR      r1,[r0,#0]
        0x080034c0:    2900        .)      CMP      r1,#0
        0x080034c2:    d101        ..      BNE      0x80034c8 ; radar_frame_config + 36
        0x080034c4:    6861        ah      LDR      r1,[r4,#4]
        0x080034c6:    6001        .`      STR      r1,[r0,#0]
        0x080034c8:    220d        ."      MOVS     r2,#0xd
        0x080034ca:    2100        .!      MOVS     r1,#0
        0x080034cc:    4628        (F      MOV      r0,r5
        0x080034ce:    460b        .F      MOV      r3,r1
        0x080034d0:    f7fcff1d    ....    BL       __aeabi_lmul ; 0x800030e
        0x080034d4:    0609        ..      LSLS     r1,r1,#24
        0x080034d6:    0a00        ..      LSRS     r0,r0,#8
        0x080034d8:    1840        @.      ADDS     r0,r0,r1
        0x080034da:    1d40        @.      ADDS     r0,r0,#5
        0x080034dc:    210a        .!      MOVS     r1,#0xa
        0x080034de:    f001f829    ..).    BL       __aeabi_uidiv ; 0x8004534
        0x080034e2:    0400        ..      LSLS     r0,r0,#16
        0x080034e4:    1831        1.      ADDS     r1,r6,r0
        0x080034e6:    4821        !H      LDR      r0,[pc,#132] ; [0x800356c] = 0x40012000
        0x080034e8:    6001        .`      STR      r1,[r0,#0]
        0x080034ea:    7b21        !{      LDRB     r1,[r4,#0xc]
        0x080034ec:    2207        ."      MOVS     r2,#7
        0x080034ee:    400a        .@      ANDS     r2,r2,r1
        0x080034f0:    7b61        a{      LDRB     r1,[r4,#0xd]
        0x080034f2:    0749        I.      LSLS     r1,r1,#29
        0x080034f4:    0e89        ..      LSRS     r1,r1,#26
        0x080034f6:    1889        ..      ADDS     r1,r1,r2
        0x080034f8:    7ba2        .{      LDRB     r2,[r4,#0xe]
        0x080034fa:    0752        R.      LSLS     r2,r2,#29
        0x080034fc:    0dd2        ..      LSRS     r2,r2,#23
        0x080034fe:    1851        Q.      ADDS     r1,r2,r1
        0x08003500:    7be2        .{      LDRB     r2,[r4,#0xf]
        0x08003502:    0752        R.      LSLS     r2,r2,#29
        0x08003504:    0d12        ..      LSRS     r2,r2,#20
        0x08003506:    1889        ..      ADDS     r1,r1,r2
        0x08003508:    7c22        "|      LDRB     r2,[r4,#0x10]
        0x0800350a:    0752        R.      LSLS     r2,r2,#29
        0x0800350c:    0c52        R.      LSRS     r2,r2,#17
        0x0800350e:    1889        ..      ADDS     r1,r1,r2
        0x08003510:    7c62        b|      LDRB     r2,[r4,#0x11]
        0x08003512:    0752        R.      LSLS     r2,r2,#29
        0x08003514:    0b92        ..      LSRS     r2,r2,#14
        0x08003516:    1889        ..      ADDS     r1,r1,r2
        0x08003518:    7ca2        .|      LDRB     r2,[r4,#0x12]
        0x0800351a:    0752        R.      LSLS     r2,r2,#29
        0x0800351c:    0ad2        ..      LSRS     r2,r2,#11
        0x0800351e:    1889        ..      ADDS     r1,r1,r2
        0x08003520:    7ce2        .|      LDRB     r2,[r4,#0x13]
        0x08003522:    0752        R.      LSLS     r2,r2,#29
        0x08003524:    0a12        ..      LSRS     r2,r2,#8
        0x08003526:    430a        .C      ORRS     r2,r2,r1
        0x08003528:    7d21        !}      LDRB     r1,[r4,#0x14]
        0x0800352a:    1e49        I.      SUBS     r1,r1,#1
        0x0800352c:    0689        ..      LSLS     r1,r1,#26
        0x0800352e:    0889        ..      LSRS     r1,r1,#2
        0x08003530:    4311        .C      ORRS     r1,r1,r2
        0x08003532:    6081        .`      STR      r1,[r0,#8]
        0x08003534:    68a1        .h      LDR      r1,[r4,#8]
        0x08003536:    60c1        .`      STR      r1,[r0,#0xc]
        0x08003538:    bd70        p.      POP      {r4-r6,pc}
        0x0800353a:    46c0        .F      MOV      r8,r8
    $d.25
    __arm_cp.12_0
        0x0800353c:    200019e4    ...     DCD    536877540
    $t.56
    radar_frame_interval_random_ctrl_flag_get
        0x08003540:    4801        .H      LDR      r0,[pc,#4] ; [0x8003548] = 0x20001998
        0x08003542:    7800        .x      LDRB     r0,[r0,#0]
        0x08003544:    4770        pG      BX       lr
        0x08003546:    46c0        .F      MOV      r8,r8
    $d.57
    __arm_cp.28_0
        0x08003548:    20001998    ...     DCD    536877464
    $t.54
    radar_frame_repeat_times_get
        0x0800354c:    4807        .H      LDR      r0,[pc,#28] ; [0x800356c] = 0x40012000
        0x0800354e:    6800        .h      LDR      r0,[r0,#0]
        0x08003550:    b280        ..      UXTH     r0,r0
        0x08003552:    1c40        @.      ADDS     r0,r0,#1
        0x08003554:    4770        pG      BX       lr
        0x08003556:    46c0        .F      MOV      r8,r8
    radar_frame_repeat_times_set
        0x08003558:    4904        .I      LDR      r1,[pc,#16] ; [0x800356c] = 0x40012000
        0x0800355a:    680a        .h      LDR      r2,[r1,#0]
        0x0800355c:    4b04        .K      LDR      r3,[pc,#16] ; [0x8003570] = 0xffff0000
        0x0800355e:    4013        .@      ANDS     r3,r3,r2
        0x08003560:    1e40        @.      SUBS     r0,r0,#1
        0x08003562:    b280        ..      UXTH     r0,r0
        0x08003564:    1818        ..      ADDS     r0,r3,r0
        0x08003566:    6008        .`      STR      r0,[r1,#0]
        0x08003568:    4770        pG      BX       lr
        0x0800356a:    46c0        .F      MOV      r8,r8
    $d.53
    __arm_cp.26_0
        0x0800356c:    40012000    . .@    DCD    1073815552
    __arm_cp.26_1
        0x08003570:    ffff0000    ....    DCD    4294901760
    $t.38
    radar_frame_start
        0x08003574:    4807        .H      LDR      r0,[pc,#28] ; [0x8003594] = 0x40012004
        0x08003576:    6801        .h      LDR      r1,[r0,#0]
        0x08003578:    2205        ."      MOVS     r2,#5
        0x0800357a:    430a        .C      ORRS     r2,r2,r1
        0x0800357c:    6002        .`      STR      r2,[r0,#0]
        0x0800357e:    4770        pG      BX       lr
    radar_frame_trigger_mode_set
        0x08003580:    4904        .I      LDR      r1,[pc,#16] ; [0x8003594] = 0x40012004
        0x08003582:    680a        .h      LDR      r2,[r1,#0]
        0x08003584:    2302        .#      MOVS     r3,#2
        0x08003586:    439a        .C      BICS     r2,r2,r3
        0x08003588:    07c0        ..      LSLS     r0,r0,#31
        0x0800358a:    0f80        ..      LSRS     r0,r0,#30
        0x0800358c:    1810        ..      ADDS     r0,r2,r0
        0x0800358e:    6008        .`      STR      r0,[r1,#0]
        0x08003590:    4770        pG      BX       lr
        0x08003592:    46c0        .F      MOV      r8,r8
    $d.37
    __arm_cp.18_0
        0x08003594:    40012004    . .@    DCD    1073815556
    $t.66
    radar_init
        0x08003598:    b5f0        ..      PUSH     {r4-r7,lr}
        0x0800359a:    b08b        ..      SUB      sp,sp,#0x2c
        0x0800359c:    900a        ..      STR      r0,[sp,#0x28]
        0x0800359e:    f7fffdc9    ....    BL       pmu_version_id_get ; 0x8003134
        0x080035a2:    4605        .F      MOV      r5,r0
        0x080035a4:    2601        .&      MOVS     r6,#1
        0x080035a6:    4630        0F      MOV      r0,r6
        0x080035a8:    f000fe4a    ..J.    BL       sys_clk_sdm_inv_set ; 0x8004240
        0x080035ac:    f7fffdae    ....    BL       pmu_rf_pwr_on ; 0x800310c
        0x080035b0:    48b5        .H      LDR      r0,[pc,#724] ; [0x8003888] = 0x27ac40
        0x080035b2:    f7fffd3b    ..;.    BL       pmu_clk_dcdc_set ; 0x800302c
        0x080035b6:    0928        (.      LSRS     r0,r5,#4
        0x080035b8:    0129        ).      LSLS     r1,r5,#4
        0x080035ba:    1808        ..      ADDS     r0,r1,r0
        0x080035bc:    b2c7        ..      UXTB     r7,r0
        0x080035be:    f001f8b5    ....    BL       $Ven$TT$L$$critical_section_start ; 0x800472c
        0x080035c2:    48b2        .H      LDR      r0,[pc,#712] ; [0x800388c] = 0x40103450
        0x080035c4:    2f03        ./      CMP      r7,#3
        0x080035c6:    d805        ..      BHI      0x80035d4 ; radar_init + 60
        0x080035c8:    7800        .x      LDRB     r0,[r0,#0]
        0x080035ca:    9009        ..      STR      r0,[sp,#0x24]
        0x080035cc:    2007        .       MOVS     r0,#7
        0x080035ce:    f7fffda5    ....    BL       pmu_set_dig_vcore ; 0x800311c
        0x080035d2:    e001        ..      B        0x80035d8 ; radar_init + 64
        0x080035d4:    2000        .       MOVS     r0,#0
        0x080035d6:    9009        ..      STR      r0,[sp,#0x24]
        0x080035d8:    4630        0F      MOV      r0,r6
        0x080035da:    f7fdfcff    ....    BL       delay_us ; 0x8000fdc
        0x080035de:    4cac        .L      LDR      r4,[pc,#688] ; [0x8003890] = 0x40103020
        0x080035e0:    7820         x      LDRB     r0,[r4,#0]
        0x080035e2:    4330        0C      ORRS     r0,r0,r6
        0x080035e4:    7020         p      STRB     r0,[r4,#0]
        0x080035e6:    78a0        .x      LDRB     r0,[r4,#2]
        0x080035e8:    4330        0C      ORRS     r0,r0,r6
        0x080035ea:    70a0        .p      STRB     r0,[r4,#2]
        0x080035ec:    7920         y      LDRB     r0,[r4,#4]
        0x080035ee:    9604        ..      STR      r6,[sp,#0x10]
        0x080035f0:    4330        0C      ORRS     r0,r0,r6
        0x080035f2:    7120         q      STRB     r0,[r4,#4]
        0x080035f4:    2002        .       MOVS     r0,#2
        0x080035f6:    4605        .F      MOV      r5,r0
        0x080035f8:    f7fdfcf0    ....    BL       delay_us ; 0x8000fdc
        0x080035fc:    2f03        ./      CMP      r7,#3
        0x080035fe:    d802        ..      BHI      0x8003606 ; radar_init + 110
        0x08003600:    48a2        .H      LDR      r0,[pc,#648] ; [0x800388c] = 0x40103450
        0x08003602:    9909        ..      LDR      r1,[sp,#0x24]
        0x08003604:    7001        .p      STRB     r1,[r0,#0]
        0x08003606:    f001f897    ....    BL       $Ven$TT$L$$critical_section_end ; 0x8004738
        0x0800360a:    7ba0        .{      LDRB     r0,[r4,#0xe]
        0x0800360c:    2140        @!      MOVS     r1,#0x40
        0x0800360e:    9107        ..      STR      r1,[sp,#0x1c]
        0x08003610:    4308        .C      ORRS     r0,r0,r1
        0x08003612:    73a0        .s      STRB     r0,[r4,#0xe]
        0x08003614:    7be0        .{      LDRB     r0,[r4,#0xf]
        0x08003616:    2108        .!      MOVS     r1,#8
        0x08003618:    4308        .C      ORRS     r0,r0,r1
        0x0800361a:    73e0        .s      STRB     r0,[r4,#0xf]
        0x0800361c:    7c20         |      LDRB     r0,[r4,#0x10]
        0x0800361e:    2221        !"      MOVS     r2,#0x21
        0x08003620:    9209        ..      STR      r2,[sp,#0x24]
        0x08003622:    4310        .C      ORRS     r0,r0,r2
        0x08003624:    7420         t      STRB     r0,[r4,#0x10]
        0x08003626:    7c60        `|      LDRB     r0,[r4,#0x11]
        0x08003628:    4308        .C      ORRS     r0,r0,r1
        0x0800362a:    7460        `t      STRB     r0,[r4,#0x11]
        0x0800362c:    4f99        .O      LDR      r7,[pc,#612] ; [0x8003894] = 0x40103000
        0x0800362e:    7ff8        ..      LDRB     r0,[r7,#0x1f]
        0x08003630:    26e0        .&      MOVS     r6,#0xe0
        0x08003632:    4330        0C      ORRS     r0,r0,r6
        0x08003634:    77f8        .w      STRB     r0,[r7,#0x1f]
        0x08003636:    7920         y      LDRB     r0,[r4,#4]
        0x08003638:    9503        ..      STR      r5,[sp,#0xc]
        0x0800363a:    4328        (C      ORRS     r0,r0,r5
        0x0800363c:    7120         q      STRB     r0,[r4,#4]
        0x0800363e:    7ba0        .{      LDRB     r0,[r4,#0xe]
        0x08003640:    2180        .!      MOVS     r1,#0x80
        0x08003642:    9102        ..      STR      r1,[sp,#8]
        0x08003644:    4308        .C      ORRS     r0,r0,r1
        0x08003646:    73a0        .s      STRB     r0,[r4,#0xe]
        0x08003648:    7be0        .{      LDRB     r0,[r4,#0xf]
        0x0800364a:    2510        .%      MOVS     r5,#0x10
        0x0800364c:    4328        (C      ORRS     r0,r0,r5
        0x0800364e:    73e0        .s      STRB     r0,[r4,#0xf]
        0x08003650:    7c20         |      LDRB     r0,[r4,#0x10]
        0x08003652:    2142        B!      MOVS     r1,#0x42
        0x08003654:    4301        .C      ORRS     r1,r1,r0
        0x08003656:    7421        !t      STRB     r1,[r4,#0x10]
        0x08003658:    2005        .       MOVS     r0,#5
        0x0800365a:    9006        ..      STR      r0,[sp,#0x18]
        0x0800365c:    f7fdfcbe    ....    BL       delay_us ; 0x8000fdc
        0x08003660:    7ba0        .{      LDRB     r0,[r4,#0xe]
        0x08003662:    217f        .!      MOVS     r1,#0x7f
        0x08003664:    9105        ..      STR      r1,[sp,#0x14]
        0x08003666:    4008        .@      ANDS     r0,r0,r1
        0x08003668:    73a0        .s      STRB     r0,[r4,#0xe]
        0x0800366a:    7be0        .{      LDRB     r0,[r4,#0xf]
        0x0800366c:    21ef        .!      MOVS     r1,#0xef
        0x0800366e:    9108        ..      STR      r1,[sp,#0x20]
        0x08003670:    4008        .@      ANDS     r0,r0,r1
        0x08003672:    73e0        .s      STRB     r0,[r4,#0xf]
        0x08003674:    7c20         |      LDRB     r0,[r4,#0x10]
        0x08003676:    21bd        .!      MOVS     r1,#0xbd
        0x08003678:    4001        .@      ANDS     r1,r1,r0
        0x0800367a:    7421        !t      STRB     r1,[r4,#0x10]
        0x0800367c:    7ae0        .z      LDRB     r0,[r4,#0xb]
        0x0800367e:    2144        D!      MOVS     r1,#0x44
        0x08003680:    4301        .C      ORRS     r1,r1,r0
        0x08003682:    72e1        .r      STRB     r1,[r4,#0xb]
        0x08003684:    7c60        `|      LDRB     r0,[r4,#0x11]
        0x08003686:    4328        (C      ORRS     r0,r0,r5
        0x08003688:    7460        `t      STRB     r0,[r4,#0x11]
        0x0800368a:    7f20         .      LDRB     r0,[r4,#0x1c]
        0x0800368c:    9909        ..      LDR      r1,[sp,#0x24]
        0x0800368e:    4308        .C      ORRS     r0,r0,r1
        0x08003690:    7720         w      STRB     r0,[r4,#0x1c]
        0x08003692:    7fa0        ..      LDRB     r0,[r4,#0x1e]
        0x08003694:    9a04        ..      LDR      r2,[sp,#0x10]
        0x08003696:    4310        .C      ORRS     r0,r0,r2
        0x08003698:    77a0        .w      STRB     r0,[r4,#0x1e]
        0x0800369a:    4d7f        .M      LDR      r5,[pc,#508] ; [0x8003898] = 0x40103040
        0x0800369c:    7868        hx      LDRB     r0,[r5,#1]
        0x0800369e:    9902        ..      LDR      r1,[sp,#8]
        0x080036a0:    4308        .C      ORRS     r0,r0,r1
        0x080036a2:    7068        hp      STRB     r0,[r5,#1]
        0x080036a4:    78a8        .x      LDRB     r0,[r5,#2]
        0x080036a6:    21fe        .!      MOVS     r1,#0xfe
        0x080036a8:    9109        ..      STR      r1,[sp,#0x24]
        0x080036aa:    4008        .@      ANDS     r0,r0,r1
        0x080036ac:    70a8        .p      STRB     r0,[r5,#2]
        0x080036ae:    7f38        8.      LDRB     r0,[r7,#0x1c]
        0x080036b0:    4310        .C      ORRS     r0,r0,r2
        0x080036b2:    7738        8w      STRB     r0,[r7,#0x1c]
        0x080036b4:    7f78        x.      LDRB     r0,[r7,#0x1d]
        0x080036b6:    2120         !      MOVS     r1,#0x20
        0x080036b8:    9102        ..      STR      r1,[sp,#8]
        0x080036ba:    4308        .C      ORRS     r0,r0,r1
        0x080036bc:    7778        xw      STRB     r0,[r7,#0x1d]
        0x080036be:    7fb8        ..      LDRB     r0,[r7,#0x1e]
        0x080036c0:    9907        ..      LDR      r1,[sp,#0x1c]
        0x080036c2:    4308        .C      ORRS     r0,r0,r1
        0x080036c4:    77b8        .w      STRB     r0,[r7,#0x1e]
        0x080036c6:    7f38        8.      LDRB     r0,[r7,#0x1c]
        0x080036c8:    218f        .!      MOVS     r1,#0x8f
        0x080036ca:    4001        .@      ANDS     r1,r1,r0
        0x080036cc:    7739        9w      STRB     r1,[r7,#0x1c]
        0x080036ce:    7fa0        ..      LDRB     r0,[r4,#0x1e]
        0x080036d0:    9903        ..      LDR      r1,[sp,#0xc]
        0x080036d2:    4308        .C      ORRS     r0,r0,r1
        0x080036d4:    77a0        .w      STRB     r0,[r4,#0x1e]
        0x080036d6:    79a8        .y      LDRB     r0,[r5,#6]
        0x080036d8:    4308        .C      ORRS     r0,r0,r1
        0x080036da:    71a8        .q      STRB     r0,[r5,#6]
        0x080036dc:    9806        ..      LDR      r0,[sp,#0x18]
        0x080036de:    f7fdfc7d    ..}.    BL       delay_us ; 0x8000fdc
        0x080036e2:    7fa0        ..      LDRB     r0,[r4,#0x1e]
        0x080036e4:    21fd        .!      MOVS     r1,#0xfd
        0x080036e6:    4008        .@      ANDS     r0,r0,r1
        0x080036e8:    77a0        .w      STRB     r0,[r4,#0x1e]
        0x080036ea:    79a8        .y      LDRB     r0,[r5,#6]
        0x080036ec:    9103        ..      STR      r1,[sp,#0xc]
        0x080036ee:    4008        .@      ANDS     r0,r0,r1
        0x080036f0:    71a8        .q      STRB     r0,[r5,#6]
        0x080036f2:    7b60        `{      LDRB     r0,[r4,#0xd]
        0x080036f4:    2103        .!      MOVS     r1,#3
        0x080036f6:    9101        ..      STR      r1,[sp,#4]
        0x080036f8:    4008        .@      ANDS     r0,r0,r1
        0x080036fa:    300c        .0      ADDS     r0,r0,#0xc
        0x080036fc:    7360        `s      STRB     r0,[r4,#0xd]
        0x080036fe:    7ba0        .{      LDRB     r0,[r4,#0xe]
        0x08003700:    21c0        .!      MOVS     r1,#0xc0
        0x08003702:    4001        .@      ANDS     r1,r1,r0
        0x08003704:    1d88        ..      ADDS     r0,r1,#6
        0x08003706:    73a0        .s      STRB     r0,[r4,#0xe]
        0x08003708:    7ca0        .|      LDRB     r0,[r4,#0x12]
        0x0800370a:    4030        0@      ANDS     r0,r0,r6
        0x0800370c:    301e        .0      ADDS     r0,r0,#0x1e
        0x0800370e:    74a0        .t      STRB     r0,[r4,#0x12]
        0x08003710:    7ce0        .|      LDRB     r0,[r4,#0x13]
        0x08003712:    4030        0@      ANDS     r0,r0,r6
        0x08003714:    300e        .0      ADDS     r0,r0,#0xe
        0x08003716:    74e0        .t      STRB     r0,[r4,#0x13]
        0x08003718:    7d20         }      LDRB     r0,[r4,#0x14]
        0x0800371a:    4030        0@      ANDS     r0,r0,r6
        0x0800371c:    300f        .0      ADDS     r0,r0,#0xf
        0x0800371e:    7520         u      STRB     r0,[r4,#0x14]
        0x08003720:    7d60        `}      LDRB     r0,[r4,#0x15]
        0x08003722:    4030        0@      ANDS     r0,r0,r6
        0x08003724:    300e        .0      ADDS     r0,r0,#0xe
        0x08003726:    7560        `u      STRB     r0,[r4,#0x15]
        0x08003728:    7da0        .}      LDRB     r0,[r4,#0x16]
        0x0800372a:    4030        0@      ANDS     r0,r0,r6
        0x0800372c:    300b        .0      ADDS     r0,r0,#0xb
        0x0800372e:    75a0        .u      STRB     r0,[r4,#0x16]
        0x08003730:    7de0        .}      LDRB     r0,[r4,#0x17]
        0x08003732:    9604        ..      STR      r6,[sp,#0x10]
        0x08003734:    4030        0@      ANDS     r0,r0,r6
        0x08003736:    300e        .0      ADDS     r0,r0,#0xe
        0x08003738:    75e0        .u      STRB     r0,[r4,#0x17]
        0x0800373a:    7e20         ~      LDRB     r0,[r4,#0x18]
        0x0800373c:    2066        f       MOVS     r0,#0x66
        0x0800373e:    7620         v      STRB     r0,[r4,#0x18]
        0x08003740:    7e61        a~      LDRB     r1,[r4,#0x19]
        0x08003742:    7660        `v      STRB     r0,[r4,#0x19]
        0x08003744:    7ea0        .~      LDRB     r0,[r4,#0x1a]
        0x08003746:    2016        .       MOVS     r0,#0x16
        0x08003748:    76a0        .v      STRB     r0,[r4,#0x1a]
        0x0800374a:    7ee1        .~      LDRB     r1,[r4,#0x1b]
        0x0800374c:    76e0        .v      STRB     r0,[r4,#0x1b]
        0x0800374e:    7828        (x      LDRB     r0,[r5,#0]
        0x08003750:    21fc        .!      MOVS     r1,#0xfc
        0x08003752:    4001        .@      ANDS     r1,r1,r0
        0x08003754:    1c48        H.      ADDS     r0,r1,#1
        0x08003756:    7028        (p      STRB     r0,[r5,#0]
        0x08003758:    9d06        ..      LDR      r5,[sp,#0x18]
        0x0800375a:    4628        (F      MOV      r0,r5
        0x0800375c:    f7fdfc3e    ..>.    BL       delay_us ; 0x8000fdc
        0x08003760:    9e0a        ..      LDR      r6,[sp,#0x28]
        0x08003762:    7830        0x      LDRB     r0,[r6,#0]
        0x08003764:    f7fef968    ..h.    BL       fmcw_afc_freq_set ; 0x8001a38
        0x08003768:    494c        LI      LDR      r1,[pc,#304] ; [0x800389c] = 0x20001a4c
        0x0800376a:    7008        .p      STRB     r0,[r1,#0]
        0x0800376c:    7f20         .      LDRB     r0,[r4,#0x1c]
        0x0800376e:    9907        ..      LDR      r1,[sp,#0x1c]
        0x08003770:    4308        .C      ORRS     r0,r0,r1
        0x08003772:    7720         w      STRB     r0,[r4,#0x1c]
        0x08003774:    2032        2       MOVS     r0,#0x32
        0x08003776:    f7fdfc31    ..1.    BL       delay_us ; 0x8000fdc
        0x0800377a:    78b0        .x      LDRB     r0,[r6,#2]
        0x0800377c:    f000fce2    ....    BL       rf_ldo_sdm_en_set ; 0x8004144
        0x08003780:    4628        (F      MOV      r0,r5
        0x08003782:    f7fdfc2b    ..+.    BL       delay_us ; 0x8000fdc
        0x08003786:    1cb5        ..      ADDS     r5,r6,#2
        0x08003788:    78b0        .x      LDRB     r0,[r6,#2]
        0x0800378a:    2801        .(      CMP      r0,#1
        0x0800378c:    d103        ..      BNE      0x8003796 ; radar_init + 510
        0x0800378e:    7cf8        .|      LDRB     r0,[r7,#0x13]
        0x08003790:    9905        ..      LDR      r1,[sp,#0x14]
        0x08003792:    4008        .@      ANDS     r0,r0,r1
        0x08003794:    74f8        .t      STRB     r0,[r7,#0x13]
        0x08003796:    7d38        8}      LDRB     r0,[r7,#0x14]
        0x08003798:    9908        ..      LDR      r1,[sp,#0x20]
        0x0800379a:    4008        .@      ANDS     r0,r0,r1
        0x0800379c:    7538        8u      STRB     r0,[r7,#0x14]
        0x0800379e:    7db8        .}      LDRB     r0,[r7,#0x16]
        0x080037a0:    9909        ..      LDR      r1,[sp,#0x24]
        0x080037a2:    4008        .@      ANDS     r0,r0,r1
        0x080037a4:    75b8        .u      STRB     r0,[r7,#0x16]
        0x080037a6:    4628        (F      MOV      r0,r5
        0x080037a8:    f000fb88    ....    BL       radar_rx_pf_cfg ; 0x8003ebc
        0x080037ac:    7939        9y      LDRB     r1,[r7,#4]
        0x080037ae:    2017        .       MOVS     r0,#0x17
        0x080037b0:    4301        .C      ORRS     r1,r1,r0
        0x080037b2:    7139        9q      STRB     r1,[r7,#4]
        0x080037b4:    7b39        9{      LDRB     r1,[r7,#0xc]
        0x080037b6:    9a01        ..      LDR      r2,[sp,#4]
        0x080037b8:    4311        .C      ORRS     r1,r1,r2
        0x080037ba:    7339        9s      STRB     r1,[r7,#0xc]
        0x080037bc:    7829        )x      LDRB     r1,[r5,#0]
        0x080037be:    2901        .)      CMP      r1,#1
        0x080037c0:    d105        ..      BNE      0x80037ce ; radar_init + 566
        0x080037c2:    7839        9x      LDRB     r1,[r7,#0]
        0x080037c4:    4301        .C      ORRS     r1,r1,r0
        0x080037c6:    7039        9p      STRB     r1,[r7,#0]
        0x080037c8:    7a38        8z      LDRB     r0,[r7,#8]
        0x080037ca:    4310        .C      ORRS     r0,r0,r2
        0x080037cc:    7238        8r      STRB     r0,[r7,#8]
        0x080037ce:    7d78        x}      LDRB     r0,[r7,#0x15]
        0x080037d0:    9902        ..      LDR      r1,[sp,#8]
        0x080037d2:    4308        .C      ORRS     r0,r0,r1
        0x080037d4:    7578        xu      STRB     r0,[r7,#0x15]
        0x080037d6:    7db8        .}      LDRB     r0,[r7,#0x16]
        0x080037d8:    21f1        .!      MOVS     r1,#0xf1
        0x080037da:    4001        .@      ANDS     r1,r1,r0
        0x080037dc:    310a        .1      ADDS     r1,r1,#0xa
        0x080037de:    75b9        .u      STRB     r1,[r7,#0x16]
        0x080037e0:    980a        ..      LDR      r0,[sp,#0x28]
        0x080037e2:    7840        @x      LDRB     r0,[r0,#1]
        0x080037e4:    0041        A.      LSLS     r1,r0,#1
        0x080037e6:    4a2e        .J      LDR      r2,[pc,#184] ; [0x80038a0] = 0x8004930
        0x080037e8:    5c53        S\      LDRB     r3,[r2,r1]
        0x080037ea:    251f        .%      MOVS     r5,#0x1f
        0x080037ec:    402b        +@      ANDS     r3,r3,r5
        0x080037ee:    7dfe        .}      LDRB     r6,[r7,#0x17]
        0x080037f0:    9a04        ..      LDR      r2,[sp,#0x10]
        0x080037f2:    4016        .@      ANDS     r6,r6,r2
        0x080037f4:    199b        ..      ADDS     r3,r3,r6
        0x080037f6:    75fb        .u      STRB     r3,[r7,#0x17]
        0x080037f8:    4b2a        *K      LDR      r3,[pc,#168] ; [0x80038a4] = 0x2000160c
        0x080037fa:    6018        .`      STR      r0,[r3,#0]
        0x080037fc:    48fc        .H      LDR      r0,[pc,#1008] ; [0x8003bf0] = 0x8004930
        0x080037fe:    1840        @.      ADDS     r0,r0,r1
        0x08003800:    7840        @x      LDRB     r0,[r0,#1]
        0x08003802:    4028        (@      ANDS     r0,r0,r5
        0x08003804:    7e39        9~      LDRB     r1,[r7,#0x18]
        0x08003806:    4011        .@      ANDS     r1,r1,r2
        0x08003808:    1840        @.      ADDS     r0,r0,r1
        0x0800380a:    7638        8v      STRB     r0,[r7,#0x18]
        0x0800380c:    2505        .%      MOVS     r5,#5
        0x0800380e:    4628        (F      MOV      r0,r5
        0x08003810:    f7fdfbe4    ....    BL       delay_us ; 0x8000fdc
        0x08003814:    7c78        x|      LDRB     r0,[r7,#0x11]
        0x08003816:    9908        ..      LDR      r1,[sp,#0x20]
        0x08003818:    4008        .@      ANDS     r0,r0,r1
        0x0800381a:    7478        xt      STRB     r0,[r7,#0x11]
        0x0800381c:    7838        8x      LDRB     r0,[r7,#0]
        0x0800381e:    4008        .@      ANDS     r0,r0,r1
        0x08003820:    7038        8p      STRB     r0,[r7,#0]
        0x08003822:    7a38        8z      LDRB     r0,[r7,#8]
        0x08003824:    9a03        ..      LDR      r2,[sp,#0xc]
        0x08003826:    4010        .@      ANDS     r0,r0,r2
        0x08003828:    7238        8r      STRB     r0,[r7,#8]
        0x0800382a:    7cf8        .|      LDRB     r0,[r7,#0x13]
        0x0800382c:    4008        .@      ANDS     r0,r0,r1
        0x0800382e:    74f8        .t      STRB     r0,[r7,#0x13]
        0x08003830:    7938        8y      LDRB     r0,[r7,#4]
        0x08003832:    4008        .@      ANDS     r0,r0,r1
        0x08003834:    7138        8q      STRB     r0,[r7,#4]
        0x08003836:    7b38        8{      LDRB     r0,[r7,#0xc]
        0x08003838:    4010        .@      ANDS     r0,r0,r2
        0x0800383a:    7338        8s      STRB     r0,[r7,#0xc]
        0x0800383c:    7d78        x}      LDRB     r0,[r7,#0x15]
        0x0800383e:    21df        .!      MOVS     r1,#0xdf
        0x08003840:    4001        .@      ANDS     r1,r1,r0
        0x08003842:    7579        yu      STRB     r1,[r7,#0x15]
        0x08003844:    4628        (F      MOV      r0,r5
        0x08003846:    f7fdfbc9    ....    BL       delay_us ; 0x8000fdc
        0x0800384a:    7b38        8{      LDRB     r0,[r7,#0xc]
        0x0800384c:    21fb        .!      MOVS     r1,#0xfb
        0x0800384e:    4008        .@      ANDS     r0,r0,r1
        0x08003850:    7338        8s      STRB     r0,[r7,#0xc]
        0x08003852:    980a        ..      LDR      r0,[sp,#0x28]
        0x08003854:    7880        .x      LDRB     r0,[r0,#2]
        0x08003856:    2801        .(      CMP      r0,#1
        0x08003858:    d102        ..      BNE      0x8003860 ; radar_init + 712
        0x0800385a:    7a3a        :z      LDRB     r2,[r7,#8]
        0x0800385c:    400a        .@      ANDS     r2,r2,r1
        0x0800385e:    723a        :r      STRB     r2,[r7,#8]
        0x08003860:    7d79        y}      LDRB     r1,[r7,#0x15]
        0x08003862:    22bf        ."      MOVS     r2,#0xbf
        0x08003864:    400a        .@      ANDS     r2,r2,r1
        0x08003866:    757a        zu      STRB     r2,[r7,#0x15]
        0x08003868:    4ade        .J      LDR      r2,[pc,#888] ; [0x8003be4] = 0x40103040
        0x0800386a:    7951        Qy      LDRB     r1,[r2,#5]
        0x0800386c:    9b09        ..      LDR      r3,[sp,#0x24]
        0x0800386e:    4019        .@      ANDS     r1,r1,r3
        0x08003870:    7151        Qq      STRB     r1,[r2,#5]
        0x08003872:    7b21        !{      LDRB     r1,[r4,#0xc]
        0x08003874:    4019        .@      ANDS     r1,r1,r3
        0x08003876:    7321        !s      STRB     r1,[r4,#0xc]
        0x08003878:    7e79        y~      LDRB     r1,[r7,#0x19]
        0x0800387a:    9a05        ..      LDR      r2,[sp,#0x14]
        0x0800387c:    4011        .@      ANDS     r1,r1,r2
        0x0800387e:    7679        yv      STRB     r1,[r7,#0x19]
        0x08003880:    49dd        .I      LDR      r1,[pc,#884] ; [0x8003bf8] = 0x200019ec
        0x08003882:    7008        .p      STRB     r0,[r1,#0]
        0x08003884:    b00b        ..      ADD      sp,sp,#0x2c
        0x08003886:    bdf0        ..      POP      {r4-r7,pc}
    $d.67
    __arm_cp.33_0
        0x08003888:    0027ac40    @.'.    DCD    2600000
    __arm_cp.33_1
        0x0800388c:    40103450    P4.@    DCD    1074803792
    __arm_cp.33_2
        0x08003890:    40103020     0.@    DCD    1074802720
    __arm_cp.33_3
        0x08003894:    40103000    .0.@    DCD    1074802688
    __arm_cp.33_4
        0x08003898:    40103040    @0.@    DCD    1074802752
    __arm_cp.33_5
        0x0800389c:    20001a4c    L..     DCD    536877644
    __arm_cp.33_6
        0x080038a0:    08004930    0I..    DCD    134236464
    __arm_cp.33_7
        0x080038a4:    2000160c    ...     DCD    536876556
    $t.74
    radar_init_afc
        0x080038a8:    b5f0        ..      PUSH     {r4-r7,lr}
        0x080038aa:    b089        ..      SUB      sp,sp,#0x24
        0x080038ac:    4604        .F      MOV      r4,r0
        0x080038ae:    f7fffc41    ..A.    BL       pmu_version_id_get ; 0x8003134
        0x080038b2:    4606        .F      MOV      r6,r0
        0x080038b4:    2001        .       MOVS     r0,#1
        0x080038b6:    9008        ..      STR      r0,[sp,#0x20]
        0x080038b8:    f000fcc2    ....    BL       sys_clk_sdm_inv_set ; 0x8004240
        0x080038bc:    f7fffc26    ..&.    BL       pmu_rf_pwr_on ; 0x800310c
        0x080038c0:    48c5        .H      LDR      r0,[pc,#788] ; [0x8003bd8] = 0x27ac40
        0x080038c2:    f7fffbb3    ....    BL       pmu_clk_dcdc_set ; 0x800302c
        0x080038c6:    0930        0.      LSRS     r0,r6,#4
        0x080038c8:    0131        1.      LSLS     r1,r6,#4
        0x080038ca:    1808        ..      ADDS     r0,r1,r0
        0x080038cc:    b2c5        ..      UXTB     r5,r0
        0x080038ce:    f000ff2d    ..-.    BL       $Ven$TT$L$$critical_section_start ; 0x800472c
        0x080038d2:    48c2        .H      LDR      r0,[pc,#776] ; [0x8003bdc] = 0x40103450
        0x080038d4:    2d03        .-      CMP      r5,#3
        0x080038d6:    9406        ..      STR      r4,[sp,#0x18]
        0x080038d8:    d804        ..      BHI      0x80038e4 ; radar_init_afc + 60
        0x080038da:    7804        .x      LDRB     r4,[r0,#0]
        0x080038dc:    2007        .       MOVS     r0,#7
        0x080038de:    f7fffc1d    ....    BL       pmu_set_dig_vcore ; 0x800311c
        0x080038e2:    e000        ..      B        0x80038e6 ; radar_init_afc + 62
        0x080038e4:    2400        .$      MOVS     r4,#0
        0x080038e6:    9e08        ..      LDR      r6,[sp,#0x20]
        0x080038e8:    4630        0F      MOV      r0,r6
        0x080038ea:    f7fdfb77    ..w.    BL       delay_us ; 0x8000fdc
        0x080038ee:    4fbc        .O      LDR      r7,[pc,#752] ; [0x8003be0] = 0x40103020
        0x080038f0:    7838        8x      LDRB     r0,[r7,#0]
        0x080038f2:    4330        0C      ORRS     r0,r0,r6
        0x080038f4:    7038        8p      STRB     r0,[r7,#0]
        0x080038f6:    78b8        .x      LDRB     r0,[r7,#2]
        0x080038f8:    4330        0C      ORRS     r0,r0,r6
        0x080038fa:    70b8        .p      STRB     r0,[r7,#2]
        0x080038fc:    7938        8y      LDRB     r0,[r7,#4]
        0x080038fe:    4330        0C      ORRS     r0,r0,r6
        0x08003900:    7138        8q      STRB     r0,[r7,#4]
        0x08003902:    2602        .&      MOVS     r6,#2
        0x08003904:    4630        0F      MOV      r0,r6
        0x08003906:    f7fdfb69    ..i.    BL       delay_us ; 0x8000fdc
        0x0800390a:    f7fffbc1    ....    BL       pmu_mode_get ; 0x8003090
        0x0800390e:    2800        .(      CMP      r0,#0
        0x08003910:    4ab2        .J      LDR      r2,[pc,#712] ; [0x8003bdc] = 0x40103450
        0x08003912:    d103        ..      BNE      0x800391c ; radar_init_afc + 116
        0x08003914:    79d0        .y      LDRB     r0,[r2,#7]
        0x08003916:    2120         !      MOVS     r1,#0x20
        0x08003918:    4301        .C      ORRS     r1,r1,r0
        0x0800391a:    71d1        .q      STRB     r1,[r2,#7]
        0x0800391c:    2d03        .-      CMP      r5,#3
        0x0800391e:    d800        ..      BHI      0x8003922 ; radar_init_afc + 122
        0x08003920:    7014        .p      STRB     r4,[r2,#0]
        0x08003922:    f000ff09    ....    BL       $Ven$TT$L$$critical_section_end ; 0x8004738
        0x08003926:    7bb9        .{      LDRB     r1,[r7,#0xe]
        0x08003928:    2080        .       MOVS     r0,#0x80
        0x0800392a:    4301        .C      ORRS     r1,r1,r0
        0x0800392c:    73b9        .s      STRB     r1,[r7,#0xe]
        0x0800392e:    7bfa        .{      LDRB     r2,[r7,#0xf]
        0x08003930:    2110        .!      MOVS     r1,#0x10
        0x08003932:    430a        .C      ORRS     r2,r2,r1
        0x08003934:    73fa        .s      STRB     r2,[r7,#0xf]
        0x08003936:    7c3a        :|      LDRB     r2,[r7,#0x10]
        0x08003938:    2342        B#      MOVS     r3,#0x42
        0x0800393a:    4313        .C      ORRS     r3,r3,r2
        0x0800393c:    743b        ;t      STRB     r3,[r7,#0x10]
        0x0800393e:    7fba        ..      LDRB     r2,[r7,#0x1e]
        0x08003940:    4332        2C      ORRS     r2,r2,r6
        0x08003942:    77ba        .w      STRB     r2,[r7,#0x1e]
        0x08003944:    4ba7        .K      LDR      r3,[pc,#668] ; [0x8003be4] = 0x40103040
        0x08003946:    799a        .y      LDRB     r2,[r3,#6]
        0x08003948:    4332        2C      ORRS     r2,r2,r6
        0x0800394a:    719a        .q      STRB     r2,[r3,#6]
        0x0800394c:    7bba        .{      LDRB     r2,[r7,#0xe]
        0x0800394e:    2340        @#      MOVS     r3,#0x40
        0x08003950:    9304        ..      STR      r3,[sp,#0x10]
        0x08003952:    431a        .C      ORRS     r2,r2,r3
        0x08003954:    73ba        .s      STRB     r2,[r7,#0xe]
        0x08003956:    7bfa        .{      LDRB     r2,[r7,#0xf]
        0x08003958:    2308        .#      MOVS     r3,#8
        0x0800395a:    431a        .C      ORRS     r2,r2,r3
        0x0800395c:    73fa        .s      STRB     r2,[r7,#0xf]
        0x0800395e:    7c3c        <|      LDRB     r4,[r7,#0x10]
        0x08003960:    2221        !"      MOVS     r2,#0x21
        0x08003962:    4314        .C      ORRS     r4,r4,r2
        0x08003964:    743c        <t      STRB     r4,[r7,#0x10]
        0x08003966:    7c7c        ||      LDRB     r4,[r7,#0x11]
        0x08003968:    431c        .C      ORRS     r4,r4,r3
        0x0800396a:    747c        |t      STRB     r4,[r7,#0x11]
        0x0800396c:    4c9e        .L      LDR      r4,[pc,#632] ; [0x8003be8] = 0x40103000
        0x0800396e:    7fe3        ..      LDRB     r3,[r4,#0x1f]
        0x08003970:    25e0        .%      MOVS     r5,#0xe0
        0x08003972:    432b        +C      ORRS     r3,r3,r5
        0x08003974:    77e3        .w      STRB     r3,[r4,#0x1f]
        0x08003976:    793b        ;y      LDRB     r3,[r7,#4]
        0x08003978:    4333        3C      ORRS     r3,r3,r6
        0x0800397a:    713b        ;q      STRB     r3,[r7,#4]
        0x0800397c:    7afb        .z      LDRB     r3,[r7,#0xb]
        0x0800397e:    2644        D&      MOVS     r6,#0x44
        0x08003980:    431e        .C      ORRS     r6,r6,r3
        0x08003982:    72fe        .r      STRB     r6,[r7,#0xb]
        0x08003984:    7c7b        {|      LDRB     r3,[r7,#0x11]
        0x08003986:    430b        .C      ORRS     r3,r3,r1
        0x08003988:    747b        {t      STRB     r3,[r7,#0x11]
        0x0800398a:    7f39        9.      LDRB     r1,[r7,#0x1c]
        0x0800398c:    4311        .C      ORRS     r1,r1,r2
        0x0800398e:    7739        9w      STRB     r1,[r7,#0x1c]
        0x08003990:    7fb9        ..      LDRB     r1,[r7,#0x1e]
        0x08003992:    9a08        ..      LDR      r2,[sp,#0x20]
        0x08003994:    4311        .C      ORRS     r1,r1,r2
        0x08003996:    4613        .F      MOV      r3,r2
        0x08003998:    77b9        .w      STRB     r1,[r7,#0x1e]
        0x0800399a:    4a92        .J      LDR      r2,[pc,#584] ; [0x8003be4] = 0x40103040
        0x0800399c:    7851        Qx      LDRB     r1,[r2,#1]
        0x0800399e:    4301        .C      ORRS     r1,r1,r0
        0x080039a0:    7051        Qp      STRB     r1,[r2,#1]
        0x080039a2:    7890        .x      LDRB     r0,[r2,#2]
        0x080039a4:    21fe        .!      MOVS     r1,#0xfe
        0x080039a6:    9107        ..      STR      r1,[sp,#0x1c]
        0x080039a8:    4008        .@      ANDS     r0,r0,r1
        0x080039aa:    7090        .p      STRB     r0,[r2,#2]
        0x080039ac:    7f20         .      LDRB     r0,[r4,#0x1c]
        0x080039ae:    4318        .C      ORRS     r0,r0,r3
        0x080039b0:    7720         w      STRB     r0,[r4,#0x1c]
        0x080039b2:    7f60        `.      LDRB     r0,[r4,#0x1d]
        0x080039b4:    2120         !      MOVS     r1,#0x20
        0x080039b6:    4301        .C      ORRS     r1,r1,r0
        0x080039b8:    7761        aw      STRB     r1,[r4,#0x1d]
        0x080039ba:    7fa0        ..      LDRB     r0,[r4,#0x1e]
        0x080039bc:    9e04        ..      LDR      r6,[sp,#0x10]
        0x080039be:    4330        0C      ORRS     r0,r0,r6
        0x080039c0:    77a0        .w      STRB     r0,[r4,#0x1e]
        0x080039c2:    7f20         .      LDRB     r0,[r4,#0x1c]
        0x080039c4:    218f        .!      MOVS     r1,#0x8f
        0x080039c6:    9105        ..      STR      r1,[sp,#0x14]
        0x080039c8:    4008        .@      ANDS     r0,r0,r1
        0x080039ca:    7720         w      STRB     r0,[r4,#0x1c]
        0x080039cc:    7b78        x{      LDRB     r0,[r7,#0xd]
        0x080039ce:    2103        .!      MOVS     r1,#3
        0x080039d0:    4001        .@      ANDS     r1,r1,r0
        0x080039d2:    310c        .1      ADDS     r1,r1,#0xc
        0x080039d4:    7379        ys      STRB     r1,[r7,#0xd]
        0x080039d6:    7bb8        .{      LDRB     r0,[r7,#0xe]
        0x080039d8:    21c0        .!      MOVS     r1,#0xc0
        0x080039da:    4001        .@      ANDS     r1,r1,r0
        0x080039dc:    1d88        ..      ADDS     r0,r1,#6
        0x080039de:    73b8        .s      STRB     r0,[r7,#0xe]
        0x080039e0:    7cb8        .|      LDRB     r0,[r7,#0x12]
        0x080039e2:    9502        ..      STR      r5,[sp,#8]
        0x080039e4:    4028        (@      ANDS     r0,r0,r5
        0x080039e6:    301e        .0      ADDS     r0,r0,#0x1e
        0x080039e8:    74b8        .t      STRB     r0,[r7,#0x12]
        0x080039ea:    7cf8        .|      LDRB     r0,[r7,#0x13]
        0x080039ec:    4028        (@      ANDS     r0,r0,r5
        0x080039ee:    300e        .0      ADDS     r0,r0,#0xe
        0x080039f0:    74f8        .t      STRB     r0,[r7,#0x13]
        0x080039f2:    7d38        8}      LDRB     r0,[r7,#0x14]
        0x080039f4:    4028        (@      ANDS     r0,r0,r5
        0x080039f6:    300f        .0      ADDS     r0,r0,#0xf
        0x080039f8:    7538        8u      STRB     r0,[r7,#0x14]
        0x080039fa:    7d78        x}      LDRB     r0,[r7,#0x15]
        0x080039fc:    4028        (@      ANDS     r0,r0,r5
        0x080039fe:    300e        .0      ADDS     r0,r0,#0xe
        0x08003a00:    7578        xu      STRB     r0,[r7,#0x15]
        0x08003a02:    7db8        .}      LDRB     r0,[r7,#0x16]
        0x08003a04:    4028        (@      ANDS     r0,r0,r5
        0x08003a06:    300b        .0      ADDS     r0,r0,#0xb
        0x08003a08:    75b8        .u      STRB     r0,[r7,#0x16]
        0x08003a0a:    7df8        .}      LDRB     r0,[r7,#0x17]
        0x08003a0c:    4028        (@      ANDS     r0,r0,r5
        0x08003a0e:    300e        .0      ADDS     r0,r0,#0xe
        0x08003a10:    75f8        .u      STRB     r0,[r7,#0x17]
        0x08003a12:    7e38        8~      LDRB     r0,[r7,#0x18]
        0x08003a14:    2066        f       MOVS     r0,#0x66
        0x08003a16:    7638        8v      STRB     r0,[r7,#0x18]
        0x08003a18:    7e79        y~      LDRB     r1,[r7,#0x19]
        0x08003a1a:    7678        xv      STRB     r0,[r7,#0x19]
        0x08003a1c:    7eb8        .~      LDRB     r0,[r7,#0x1a]
        0x08003a1e:    2016        .       MOVS     r0,#0x16
        0x08003a20:    76b8        .v      STRB     r0,[r7,#0x1a]
        0x08003a22:    7ef9        .~      LDRB     r1,[r7,#0x1b]
        0x08003a24:    76f8        .v      STRB     r0,[r7,#0x1b]
        0x08003a26:    7810        .x      LDRB     r0,[r2,#0]
        0x08003a28:    21fc        .!      MOVS     r1,#0xfc
        0x08003a2a:    4001        .@      ANDS     r1,r1,r0
        0x08003a2c:    1c48        H.      ADDS     r0,r1,#1
        0x08003a2e:    7010        .p      STRB     r0,[r2,#0]
        0x08003a30:    2005        .       MOVS     r0,#5
        0x08003a32:    f7fdfad3    ....    BL       delay_us ; 0x8000fdc
        0x08003a36:    9906        ..      LDR      r1,[sp,#0x18]
        0x08003a38:    7808        .x      LDRB     r0,[r1,#0]
        0x08003a3a:    460c        .F      MOV      r4,r1
        0x08003a3c:    f7fdfffc    ....    BL       fmcw_afc_freq_set ; 0x8001a38
        0x08003a40:    496a        jI      LDR      r1,[pc,#424] ; [0x8003bec] = 0x20001a4c
        0x08003a42:    7008        .p      STRB     r0,[r1,#0]
        0x08003a44:    7f38        8.      LDRB     r0,[r7,#0x1c]
        0x08003a46:    4330        0C      ORRS     r0,r0,r6
        0x08003a48:    7738        8w      STRB     r0,[r7,#0x1c]
        0x08003a4a:    1ca0        ..      ADDS     r0,r4,#2
        0x08003a4c:    9004        ..      STR      r0,[sp,#0x10]
        0x08003a4e:    f000fa35    ..5.    BL       radar_rx_pf_cfg ; 0x8003ebc
        0x08003a52:    4d65        eM      LDR      r5,[pc,#404] ; [0x8003be8] = 0x40103000
        0x08003a54:    7da8        .}      LDRB     r0,[r5,#0x16]
        0x08003a56:    21f1        .!      MOVS     r1,#0xf1
        0x08003a58:    4001        .@      ANDS     r1,r1,r0
        0x08003a5a:    310a        .1      ADDS     r1,r1,#0xa
        0x08003a5c:    75a9        .u      STRB     r1,[r5,#0x16]
        0x08003a5e:    7860        `x      LDRB     r0,[r4,#1]
        0x08003a60:    0044        D.      LSLS     r4,r0,#1
        0x08003a62:    4963        cI      LDR      r1,[pc,#396] ; [0x8003bf0] = 0x8004930
        0x08003a64:    5d0b        .]      LDRB     r3,[r1,r4]
        0x08003a66:    211f        .!      MOVS     r1,#0x1f
        0x08003a68:    400b        .@      ANDS     r3,r3,r1
        0x08003a6a:    7dee        .}      LDRB     r6,[r5,#0x17]
        0x08003a6c:    9a02        ..      LDR      r2,[sp,#8]
        0x08003a6e:    4016        .@      ANDS     r6,r6,r2
        0x08003a70:    199b        ..      ADDS     r3,r3,r6
        0x08003a72:    75eb        .u      STRB     r3,[r5,#0x17]
        0x08003a74:    4b5f        _K      LDR      r3,[pc,#380] ; [0x8003bf4] = 0x2000160c
        0x08003a76:    6018        .`      STR      r0,[r3,#0]
        0x08003a78:    485d        ]H      LDR      r0,[pc,#372] ; [0x8003bf0] = 0x8004930
        0x08003a7a:    1900        ..      ADDS     r0,r0,r4
        0x08003a7c:    7840        @x      LDRB     r0,[r0,#1]
        0x08003a7e:    9103        ..      STR      r1,[sp,#0xc]
        0x08003a80:    4008        .@      ANDS     r0,r0,r1
        0x08003a82:    7e29        )~      LDRB     r1,[r5,#0x18]
        0x08003a84:    4011        .@      ANDS     r1,r1,r2
        0x08003a86:    1840        @.      ADDS     r0,r0,r1
        0x08003a88:    7628        (v      STRB     r0,[r5,#0x18]
        0x08003a8a:    9808        ..      LDR      r0,[sp,#0x20]
        0x08003a8c:    f7fdfaa6    ....    BL       delay_us ; 0x8000fdc
        0x08003a90:    7bb9        .{      LDRB     r1,[r7,#0xe]
        0x08003a92:    207f        .       MOVS     r0,#0x7f
        0x08003a94:    4001        .@      ANDS     r1,r1,r0
        0x08003a96:    73b9        .s      STRB     r1,[r7,#0xe]
        0x08003a98:    7bfa        .{      LDRB     r2,[r7,#0xf]
        0x08003a9a:    21ef        .!      MOVS     r1,#0xef
        0x08003a9c:    400a        .@      ANDS     r2,r2,r1
        0x08003a9e:    73fa        .s      STRB     r2,[r7,#0xf]
        0x08003aa0:    7c3a        :|      LDRB     r2,[r7,#0x10]
        0x08003aa2:    23bd        .#      MOVS     r3,#0xbd
        0x08003aa4:    4013        .@      ANDS     r3,r3,r2
        0x08003aa6:    743b        ;t      STRB     r3,[r7,#0x10]
        0x08003aa8:    7fba        ..      LDRB     r2,[r7,#0x1e]
        0x08003aaa:    26fd        .&      MOVS     r6,#0xfd
        0x08003aac:    4032        2@      ANDS     r2,r2,r6
        0x08003aae:    77ba        .w      STRB     r2,[r7,#0x1e]
        0x08003ab0:    4b4c        LK      LDR      r3,[pc,#304] ; [0x8003be4] = 0x40103040
        0x08003ab2:    799a        .y      LDRB     r2,[r3,#6]
        0x08003ab4:    4032        2@      ANDS     r2,r2,r6
        0x08003ab6:    719a        .q      STRB     r2,[r3,#6]
        0x08003ab8:    9a06        ..      LDR      r2,[sp,#0x18]
        0x08003aba:    7893        .x      LDRB     r3,[r2,#2]
        0x08003abc:    2b01        .+      CMP      r3,#1
        0x08003abe:    d102        ..      BNE      0x8003ac6 ; radar_init_afc + 542
        0x08003ac0:    7cea        .|      LDRB     r2,[r5,#0x13]
        0x08003ac2:    4002        .@      ANDS     r2,r2,r0
        0x08003ac4:    74ea        .t      STRB     r2,[r5,#0x13]
        0x08003ac6:    7d2a        *}      LDRB     r2,[r5,#0x14]
        0x08003ac8:    400a        .@      ANDS     r2,r2,r1
        0x08003aca:    752a        *u      STRB     r2,[r5,#0x14]
        0x08003acc:    7daa        .}      LDRB     r2,[r5,#0x16]
        0x08003ace:    9c07        ..      LDR      r4,[sp,#0x1c]
        0x08003ad0:    4022        "@      ANDS     r2,r2,r4
        0x08003ad2:    462c        ,F      MOV      r4,r5
        0x08003ad4:    75aa        .u      STRB     r2,[r5,#0x16]
        0x08003ad6:    7c6a        j|      LDRB     r2,[r5,#0x11]
        0x08003ad8:    400a        .@      ANDS     r2,r2,r1
        0x08003ada:    746a        jt      STRB     r2,[r5,#0x11]
        0x08003adc:    782a        *x      LDRB     r2,[r5,#0]
        0x08003ade:    400a        .@      ANDS     r2,r2,r1
        0x08003ae0:    702a        *p      STRB     r2,[r5,#0]
        0x08003ae2:    7a2a        *z      LDRB     r2,[r5,#8]
        0x08003ae4:    4032        2@      ANDS     r2,r2,r6
        0x08003ae6:    722a        *r      STRB     r2,[r5,#8]
        0x08003ae8:    7cea        .|      LDRB     r2,[r5,#0x13]
        0x08003aea:    400a        .@      ANDS     r2,r2,r1
        0x08003aec:    74ea        .t      STRB     r2,[r5,#0x13]
        0x08003aee:    792a        *y      LDRB     r2,[r5,#4]
        0x08003af0:    400a        .@      ANDS     r2,r2,r1
        0x08003af2:    712a        *q      STRB     r2,[r5,#4]
        0x08003af4:    7b2a        *{      LDRB     r2,[r5,#0xc]
        0x08003af6:    4032        2@      ANDS     r2,r2,r6
        0x08003af8:    732a        *s      STRB     r2,[r5,#0xc]
        0x08003afa:    7d6d        m}      LDRB     r5,[r5,#0x15]
        0x08003afc:    22df        ."      MOVS     r2,#0xdf
        0x08003afe:    9206        ..      STR      r2,[sp,#0x18]
        0x08003b00:    4015        .@      ANDS     r5,r5,r2
        0x08003b02:    7565        eu      STRB     r5,[r4,#0x15]
        0x08003b04:    9608        ..      STR      r6,[sp,#0x20]
        0x08003b06:    7b26        &{      LDRB     r6,[r4,#0xc]
        0x08003b08:    25fb        .%      MOVS     r5,#0xfb
        0x08003b0a:    402e        .@      ANDS     r6,r6,r5
        0x08003b0c:    7326        &s      STRB     r6,[r4,#0xc]
        0x08003b0e:    2b01        .+      CMP      r3,#1
        0x08003b10:    d102        ..      BNE      0x8003b18 ; radar_init_afc + 624
        0x08003b12:    7a23        #z      LDRB     r3,[r4,#8]
        0x08003b14:    402b        +@      ANDS     r3,r3,r5
        0x08003b16:    7223        #r      STRB     r3,[r4,#8]
        0x08003b18:    7d63        c}      LDRB     r3,[r4,#0x15]
        0x08003b1a:    22bf        ."      MOVS     r2,#0xbf
        0x08003b1c:    9201        ..      STR      r2,[sp,#4]
        0x08003b1e:    4013        .@      ANDS     r3,r3,r2
        0x08003b20:    7563        cu      STRB     r3,[r4,#0x15]
        0x08003b22:    4a30        0J      LDR      r2,[pc,#192] ; [0x8003be4] = 0x40103040
        0x08003b24:    7953        Sy      LDRB     r3,[r2,#5]
        0x08003b26:    4626        &F      MOV      r6,r4
        0x08003b28:    9c07        ..      LDR      r4,[sp,#0x1c]
        0x08003b2a:    4023        #@      ANDS     r3,r3,r4
        0x08003b2c:    7153        Sq      STRB     r3,[r2,#5]
        0x08003b2e:    7b3b        ;{      LDRB     r3,[r7,#0xc]
        0x08003b30:    4023        #@      ANDS     r3,r3,r4
        0x08003b32:    733b        ;s      STRB     r3,[r7,#0xc]
        0x08003b34:    7e73        s~      LDRB     r3,[r6,#0x19]
        0x08003b36:    4003        .@      ANDS     r3,r3,r0
        0x08003b38:    7673        sv      STRB     r3,[r6,#0x19]
        0x08003b3a:    7afb        .z      LDRB     r3,[r7,#0xb]
        0x08003b3c:    25bb        .%      MOVS     r5,#0xbb
        0x08003b3e:    401d        .@      ANDS     r5,r5,r3
        0x08003b40:    72fd        .r      STRB     r5,[r7,#0xb]
        0x08003b42:    7c7b        {|      LDRB     r3,[r7,#0x11]
        0x08003b44:    400b        .@      ANDS     r3,r3,r1
        0x08003b46:    747b        {t      STRB     r3,[r7,#0x11]
        0x08003b48:    7f39        9.      LDRB     r1,[r7,#0x1c]
        0x08003b4a:    23de        .#      MOVS     r3,#0xde
        0x08003b4c:    9302        ..      STR      r3,[sp,#8]
        0x08003b4e:    4019        .@      ANDS     r1,r1,r3
        0x08003b50:    7739        9w      STRB     r1,[r7,#0x1c]
        0x08003b52:    7fb9        ..      LDRB     r1,[r7,#0x1e]
        0x08003b54:    4021        !@      ANDS     r1,r1,r4
        0x08003b56:    77b9        .w      STRB     r1,[r7,#0x1e]
        0x08003b58:    7851        Qx      LDRB     r1,[r2,#1]
        0x08003b5a:    4001        .@      ANDS     r1,r1,r0
        0x08003b5c:    7051        Qp      STRB     r1,[r2,#1]
        0x08003b5e:    7890        .x      LDRB     r0,[r2,#2]
        0x08003b60:    4020         @      ANDS     r0,r0,r4
        0x08003b62:    7090        .p      STRB     r0,[r2,#2]
        0x08003b64:    7f30        0.      LDRB     r0,[r6,#0x1c]
        0x08003b66:    4020         @      ANDS     r0,r0,r4
        0x08003b68:    7730        0w      STRB     r0,[r6,#0x1c]
        0x08003b6a:    7f70        p.      LDRB     r0,[r6,#0x1d]
        0x08003b6c:    9906        ..      LDR      r1,[sp,#0x18]
        0x08003b6e:    4008        .@      ANDS     r0,r0,r1
        0x08003b70:    7770        pw      STRB     r0,[r6,#0x1d]
        0x08003b72:    7fb0        ..      LDRB     r0,[r6,#0x1e]
        0x08003b74:    9d01        ..      LDR      r5,[sp,#4]
        0x08003b76:    4028        (@      ANDS     r0,r0,r5
        0x08003b78:    77b0        .w      STRB     r0,[r6,#0x1e]
        0x08003b7a:    7f30        0.      LDRB     r0,[r6,#0x1c]
        0x08003b7c:    9905        ..      LDR      r1,[sp,#0x14]
        0x08003b7e:    4008        .@      ANDS     r0,r0,r1
        0x08003b80:    3020         0      ADDS     r0,r0,#0x20
        0x08003b82:    7730        0w      STRB     r0,[r6,#0x1c]
        0x08003b84:    7f38        8.      LDRB     r0,[r7,#0x1c]
        0x08003b86:    4028        (@      ANDS     r0,r0,r5
        0x08003b88:    7738        8w      STRB     r0,[r7,#0x1c]
        0x08003b8a:    f7fffab9    ....    BL       pmu_rf_pwr_off ; 0x8003100
        0x08003b8e:    7bb8        .{      LDRB     r0,[r7,#0xe]
        0x08003b90:    4028        (@      ANDS     r0,r0,r5
        0x08003b92:    73b8        .s      STRB     r0,[r7,#0xe]
        0x08003b94:    7bf8        .{      LDRB     r0,[r7,#0xf]
        0x08003b96:    21f7        .!      MOVS     r1,#0xf7
        0x08003b98:    4008        .@      ANDS     r0,r0,r1
        0x08003b9a:    73f8        .s      STRB     r0,[r7,#0xf]
        0x08003b9c:    7c38        8|      LDRB     r0,[r7,#0x10]
        0x08003b9e:    9a02        ..      LDR      r2,[sp,#8]
        0x08003ba0:    4010        .@      ANDS     r0,r0,r2
        0x08003ba2:    7438        8t      STRB     r0,[r7,#0x10]
        0x08003ba4:    7c78        x|      LDRB     r0,[r7,#0x11]
        0x08003ba6:    4008        .@      ANDS     r0,r0,r1
        0x08003ba8:    7478        xt      STRB     r0,[r7,#0x11]
        0x08003baa:    7ff0        ..      LDRB     r0,[r6,#0x1f]
        0x08003bac:    9903        ..      LDR      r1,[sp,#0xc]
        0x08003bae:    4008        .@      ANDS     r0,r0,r1
        0x08003bb0:    77f0        .w      STRB     r0,[r6,#0x1f]
        0x08003bb2:    7938        8y      LDRB     r0,[r7,#4]
        0x08003bb4:    9908        ..      LDR      r1,[sp,#0x20]
        0x08003bb6:    4008        .@      ANDS     r0,r0,r1
        0x08003bb8:    7138        8q      STRB     r0,[r7,#4]
        0x08003bba:    7838        8x      LDRB     r0,[r7,#0]
        0x08003bbc:    4020         @      ANDS     r0,r0,r4
        0x08003bbe:    7038        8p      STRB     r0,[r7,#0]
        0x08003bc0:    78b8        .x      LDRB     r0,[r7,#2]
        0x08003bc2:    4020         @      ANDS     r0,r0,r4
        0x08003bc4:    70b8        .p      STRB     r0,[r7,#2]
        0x08003bc6:    7938        8y      LDRB     r0,[r7,#4]
        0x08003bc8:    4020         @      ANDS     r0,r0,r4
        0x08003bca:    7138        8q      STRB     r0,[r7,#4]
        0x08003bcc:    9804        ..      LDR      r0,[sp,#0x10]
        0x08003bce:    7800        .x      LDRB     r0,[r0,#0]
        0x08003bd0:    49aa        .I      LDR      r1,[pc,#680] ; [0x8003e7c] = 0x200019ec
        0x08003bd2:    7008        .p      STRB     r0,[r1,#0]
        0x08003bd4:    b009        ..      ADD      sp,sp,#0x24
        0x08003bd6:    bdf0        ..      POP      {r4-r7,pc}
    $d.75
    __arm_cp.37_0
        0x08003bd8:    0027ac40    @.'.    DCD    2600000
    __arm_cp.37_1
        0x08003bdc:    40103450    P4.@    DCD    1074803792
    __arm_cp.37_2
        0x08003be0:    40103020     0.@    DCD    1074802720
    __arm_cp.37_3
        0x08003be4:    40103040    @0.@    DCD    1074802752
    __arm_cp.37_4
        0x08003be8:    40103000    .0.@    DCD    1074802688
    __arm_cp.37_5
        0x08003bec:    20001a4c    L..     DCD    536877644
    __arm_cp.37_6
        0x08003bf0:    08004930    0I..    DCD    134236464
    __arm_cp.37_7
        0x08003bf4:    2000160c    ...     DCD    536876556
    __arm_cp.37_8
        0x08003bf8:    200019ec    ...     DCD    536877548
    $t.16
    radar_irq_enable
        0x08003bfc:    4a29        )J      LDR      r2,[pc,#164] ; [0x8003ca4] = 0x40010034
        0x08003bfe:    2800        .(      CMP      r0,#0
        0x08003c00:    d002        ..      BEQ      0x8003c08 ; radar_irq_enable + 12
        0x08003c02:    6810        .h      LDR      r0,[r2,#0]
        0x08003c04:    4308        .C      ORRS     r0,r0,r1
        0x08003c06:    e001        ..      B        0x8003c0c ; radar_irq_enable + 16
        0x08003c08:    6810        .h      LDR      r0,[r2,#0]
        0x08003c0a:    4388        .C      BICS     r0,r0,r1
        0x08003c0c:    6010        .`      STR      r0,[r2,#0]
        0x08003c0e:    4770        pG      BX       lr
    radar_isr
        0x08003c10:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08003c12:    b081        ..      SUB      sp,sp,#4
        0x08003c14:    4821        !H      LDR      r0,[pc,#132] ; [0x8003c9c] = 0x2000198c
        0x08003c16:    7805        .x      LDRB     r5,[r0,#0]
        0x08003c18:    4821        !H      LDR      r0,[pc,#132] ; [0x8003ca0] = 0x20001984
        0x08003c1a:    7806        .x      LDRB     r6,[r0,#0]
        0x08003c1c:    4f21        !O      LDR      r7,[pc,#132] ; [0x8003ca4] = 0x40010034
        0x08003c1e:    687c        |h      LDR      r4,[r7,#4]
        0x08003c20:    0620         .      LSLS     r0,r4,#24
        0x08003c22:    d41b        ..      BMI      0x8003c5c ; radar_isr + 76
        0x08003c24:    0660        `.      LSLS     r0,r4,#25
        0x08003c26:    d52d        -.      BPL      0x8003c84 ; radar_isr + 116
        0x08003c28:    481f        .H      LDR      r0,[pc,#124] ; [0x8003ca8] = 0x2000198d
        0x08003c2a:    7800        .x      LDRB     r0,[r0,#0]
        0x08003c2c:    2800        .(      CMP      r0,#0
        0x08003c2e:    d00f        ..      BEQ      0x8003c50 ; radar_isr + 64
        0x08003c30:    4630        0F      MOV      r0,r6
        0x08003c32:    f000fb1f    ....    BL       timer_start ; 0x8004274
        0x08003c36:    4628        (F      MOV      r0,r5
        0x08003c38:    f000fb1c    ....    BL       timer_start ; 0x8004274
        0x08003c3c:    481c        .H      LDR      r0,[pc,#112] ; [0x8003cb0] = 0x20001980
        0x08003c3e:    6801        .h      LDR      r1,[r0,#0]
        0x08003c40:    4630        0F      MOV      r0,r6
        0x08003c42:    f000fb2b    ..+.    BL       timer_value_set ; 0x800429c
        0x08003c46:    481b        .H      LDR      r0,[pc,#108] ; [0x8003cb4] = 0x20001988
        0x08003c48:    6801        .h      LDR      r1,[r0,#0]
        0x08003c4a:    4628        (F      MOV      r0,r5
        0x08003c4c:    f000fb26    ..&.    BL       timer_value_set ; 0x800429c
        0x08003c50:    2001        .       MOVS     r0,#1
        0x08003c52:    0380        ..      LSLS     r0,r0,#14
        0x08003c54:    6839        9h      LDR      r1,[r7,#0]
        0x08003c56:    4301        .C      ORRS     r1,r1,r0
        0x08003c58:    6039        9`      STR      r1,[r7,#0]
        0x08003c5a:    e013        ..      B        0x8003c84 ; radar_isr + 116
        0x08003c5c:    4812        .H      LDR      r0,[pc,#72] ; [0x8003ca8] = 0x2000198d
        0x08003c5e:    7800        .x      LDRB     r0,[r0,#0]
        0x08003c60:    2800        .(      CMP      r0,#0
        0x08003c62:    d005        ..      BEQ      0x8003c70 ; radar_isr + 96
        0x08003c64:    4630        0F      MOV      r0,r6
        0x08003c66:    f000fb0f    ....    BL       timer_stop ; 0x8004288
        0x08003c6a:    4628        (F      MOV      r0,r5
        0x08003c6c:    f000fb0c    ....    BL       timer_stop ; 0x8004288
        0x08003c70:    2001        .       MOVS     r0,#1
        0x08003c72:    03c0        ..      LSLS     r0,r0,#15
        0x08003c74:    6839        9h      LDR      r1,[r7,#0]
        0x08003c76:    4301        .C      ORRS     r1,r1,r0
        0x08003c78:    6039        9`      STR      r1,[r7,#0]
        0x08003c7a:    480c        .H      LDR      r0,[pc,#48] ; [0x8003cac] = 0x200019e8
        0x08003c7c:    6800        .h      LDR      r0,[r0,#0]
        0x08003c7e:    2800        .(      CMP      r0,#0
        0x08003c80:    d000        ..      BEQ      0x8003c84 ; radar_isr + 116
        0x08003c82:    4780        .G      BLX      r0
        0x08003c84:    0720         .      LSLS     r0,r4,#28
        0x08003c86:    d003        ..      BEQ      0x8003c90 ; radar_isr + 128
        0x08003c88:    4620         F      MOV      r0,r4
        0x08003c8a:    f7fdfe51    ..Q.    BL       fft_isr ; 0x8001930
        0x08003c8e:    e003        ..      B        0x8003c98 ; radar_isr + 136
        0x08003c90:    06a0        ..      LSLS     r0,r4,#26
        0x08003c92:    d501        ..      BPL      0x8003c98 ; radar_isr + 136
        0x08003c94:    f7fcfe78    ..x.    BL       cfar_isr ; 0x8000988
        0x08003c98:    b001        ..      ADD      sp,sp,#4
        0x08003c9a:    bdf0        ..      POP      {r4-r7,pc}
    $d.19
    __arm_cp.9_0
        0x08003c9c:    2000198c    ...     DCD    536877452
    __arm_cp.9_1
        0x08003ca0:    20001984    ...     DCD    536877444
    __arm_cp.9_2
        0x08003ca4:    40010034    4..@    DCD    1073807412
    __arm_cp.9_3
        0x08003ca8:    2000198d    ...     DCD    536877453
    __arm_cp.9_4
        0x08003cac:    200019e8    ...     DCD    536877544
    __arm_cp.9_5
        0x08003cb0:    20001980    ...     DCD    536877440
    __arm_cp.9_6
        0x08003cb4:    20001988    ...     DCD    536877448
    $t.50
    radar_rf_pwr_off
        0x08003cb8:    b580        ..      PUSH     {r7,lr}
        0x08003cba:    4870        pH      LDR      r0,[pc,#448] ; [0x8003e7c] = 0x200019ec
        0x08003cbc:    7800        .x      LDRB     r0,[r0,#0]
        0x08003cbe:    f7fffafb    ....    BL       radar_deinit ; 0x80032b8
        0x08003cc2:    bd80        ..      POP      {r7,pc}
    radar_rf_pwr_on
        0x08003cc4:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08003cc6:    b085        ..      SUB      sp,sp,#0x14
        0x08003cc8:    486c        lH      LDR      r0,[pc,#432] ; [0x8003e7c] = 0x200019ec
        0x08003cca:    7800        .x      LDRB     r0,[r0,#0]
        0x08003ccc:    9004        ..      STR      r0,[sp,#0x10]
        0x08003cce:    f7fffa31    ..1.    BL       pmu_version_id_get ; 0x8003134
        0x08003cd2:    0901        ..      LSRS     r1,r0,#4
        0x08003cd4:    0100        ..      LSLS     r0,r0,#4
        0x08003cd6:    1840        @.      ADDS     r0,r0,r1
        0x08003cd8:    b2c4        ..      UXTB     r4,r0
        0x08003cda:    f000fd27    ..'.    BL       $Ven$TT$L$$critical_section_start ; 0x800472c
        0x08003cde:    f7fffa15    ....    BL       pmu_rf_pwr_on ; 0x800310c
        0x08003ce2:    4867        gH      LDR      r0,[pc,#412] ; [0x8003e80] = 0x40103450
        0x08003ce4:    2c03        .,      CMP      r4,#3
        0x08003ce6:    d805        ..      BHI      0x8003cf4 ; radar_rf_pwr_on + 48
        0x08003ce8:    7800        .x      LDRB     r0,[r0,#0]
        0x08003cea:    9003        ..      STR      r0,[sp,#0xc]
        0x08003cec:    2007        .       MOVS     r0,#7
        0x08003cee:    f7fffa15    ....    BL       pmu_set_dig_vcore ; 0x800311c
        0x08003cf2:    e001        ..      B        0x8003cf8 ; radar_rf_pwr_on + 52
        0x08003cf4:    2000        .       MOVS     r0,#0
        0x08003cf6:    9003        ..      STR      r0,[sp,#0xc]
        0x08003cf8:    2501        .%      MOVS     r5,#1
        0x08003cfa:    4628        (F      MOV      r0,r5
        0x08003cfc:    f7fdf96e    ..n.    BL       delay_us ; 0x8000fdc
        0x08003d00:    4f60        `O      LDR      r7,[pc,#384] ; [0x8003e84] = 0x40103020
        0x08003d02:    7838        8x      LDRB     r0,[r7,#0]
        0x08003d04:    4328        (C      ORRS     r0,r0,r5
        0x08003d06:    7038        8p      STRB     r0,[r7,#0]
        0x08003d08:    78b8        .x      LDRB     r0,[r7,#2]
        0x08003d0a:    4328        (C      ORRS     r0,r0,r5
        0x08003d0c:    70b8        .p      STRB     r0,[r7,#2]
        0x08003d0e:    7938        8y      LDRB     r0,[r7,#4]
        0x08003d10:    4328        (C      ORRS     r0,r0,r5
        0x08003d12:    7138        8q      STRB     r0,[r7,#4]
        0x08003d14:    2602        .&      MOVS     r6,#2
        0x08003d16:    4630        0F      MOV      r0,r6
        0x08003d18:    f7fdf960    ..`.    BL       delay_us ; 0x8000fdc
        0x08003d1c:    2c03        .,      CMP      r4,#3
        0x08003d1e:    d802        ..      BHI      0x8003d26 ; radar_rf_pwr_on + 98
        0x08003d20:    4857        WH      LDR      r0,[pc,#348] ; [0x8003e80] = 0x40103450
        0x08003d22:    9903        ..      LDR      r1,[sp,#0xc]
        0x08003d24:    7001        .p      STRB     r1,[r0,#0]
        0x08003d26:    f000fd07    ....    BL       $Ven$TT$L$$critical_section_end ; 0x8004738
        0x08003d2a:    7bb8        .{      LDRB     r0,[r7,#0xe]
        0x08003d2c:    2180        .!      MOVS     r1,#0x80
        0x08003d2e:    9103        ..      STR      r1,[sp,#0xc]
        0x08003d30:    4308        .C      ORRS     r0,r0,r1
        0x08003d32:    73b8        .s      STRB     r0,[r7,#0xe]
        0x08003d34:    7bf8        .{      LDRB     r0,[r7,#0xf]
        0x08003d36:    2110        .!      MOVS     r1,#0x10
        0x08003d38:    9101        ..      STR      r1,[sp,#4]
        0x08003d3a:    4308        .C      ORRS     r0,r0,r1
        0x08003d3c:    73f8        .s      STRB     r0,[r7,#0xf]
        0x08003d3e:    7c38        8|      LDRB     r0,[r7,#0x10]
        0x08003d40:    2342        B#      MOVS     r3,#0x42
        0x08003d42:    4303        .C      ORRS     r3,r3,r0
        0x08003d44:    743b        ;t      STRB     r3,[r7,#0x10]
        0x08003d46:    7fb8        ..      LDRB     r0,[r7,#0x1e]
        0x08003d48:    4330        0C      ORRS     r0,r0,r6
        0x08003d4a:    77b8        .w      STRB     r0,[r7,#0x1e]
        0x08003d4c:    494e        NI      LDR      r1,[pc,#312] ; [0x8003e88] = 0x40103041
        0x08003d4e:    7948        Hy      LDRB     r0,[r1,#5]
        0x08003d50:    4330        0C      ORRS     r0,r0,r6
        0x08003d52:    7148        Hq      STRB     r0,[r1,#5]
        0x08003d54:    7bbb        .{      LDRB     r3,[r7,#0xe]
        0x08003d56:    2040        @       MOVS     r0,#0x40
        0x08003d58:    9002        ..      STR      r0,[sp,#8]
        0x08003d5a:    4303        .C      ORRS     r3,r3,r0
        0x08003d5c:    73bb        .s      STRB     r3,[r7,#0xe]
        0x08003d5e:    7bfb        .{      LDRB     r3,[r7,#0xf]
        0x08003d60:    2408        .$      MOVS     r4,#8
        0x08003d62:    4323        #C      ORRS     r3,r3,r4
        0x08003d64:    73fb        .s      STRB     r3,[r7,#0xf]
        0x08003d66:    7c38        8|      LDRB     r0,[r7,#0x10]
        0x08003d68:    2321        !#      MOVS     r3,#0x21
        0x08003d6a:    4318        .C      ORRS     r0,r0,r3
        0x08003d6c:    7438        8t      STRB     r0,[r7,#0x10]
        0x08003d6e:    7c78        x|      LDRB     r0,[r7,#0x11]
        0x08003d70:    4320         C      ORRS     r0,r0,r4
        0x08003d72:    7478        xt      STRB     r0,[r7,#0x11]
        0x08003d74:    4c50        PL      LDR      r4,[pc,#320] ; [0x8003eb8] = 0x40103000
        0x08003d76:    7fe0        ..      LDRB     r0,[r4,#0x1f]
        0x08003d78:    22e0        ."      MOVS     r2,#0xe0
        0x08003d7a:    4302        .C      ORRS     r2,r2,r0
        0x08003d7c:    77e2        .w      STRB     r2,[r4,#0x1f]
        0x08003d7e:    7938        8y      LDRB     r0,[r7,#4]
        0x08003d80:    4330        0C      ORRS     r0,r0,r6
        0x08003d82:    7138        8q      STRB     r0,[r7,#4]
        0x08003d84:    7af8        .z      LDRB     r0,[r7,#0xb]
        0x08003d86:    2244        D"      MOVS     r2,#0x44
        0x08003d88:    4302        .C      ORRS     r2,r2,r0
        0x08003d8a:    72fa        .r      STRB     r2,[r7,#0xb]
        0x08003d8c:    7c78        x|      LDRB     r0,[r7,#0x11]
        0x08003d8e:    9a01        ..      LDR      r2,[sp,#4]
        0x08003d90:    4310        .C      ORRS     r0,r0,r2
        0x08003d92:    7478        xt      STRB     r0,[r7,#0x11]
        0x08003d94:    7f38        8.      LDRB     r0,[r7,#0x1c]
        0x08003d96:    4318        .C      ORRS     r0,r0,r3
        0x08003d98:    7738        8w      STRB     r0,[r7,#0x1c]
        0x08003d9a:    7fb8        ..      LDRB     r0,[r7,#0x1e]
        0x08003d9c:    4328        (C      ORRS     r0,r0,r5
        0x08003d9e:    77b8        .w      STRB     r0,[r7,#0x1e]
        0x08003da0:    7808        .x      LDRB     r0,[r1,#0]
        0x08003da2:    9a03        ..      LDR      r2,[sp,#0xc]
        0x08003da4:    4310        .C      ORRS     r0,r0,r2
        0x08003da6:    7008        .p      STRB     r0,[r1,#0]
        0x08003da8:    7848        Hx      LDRB     r0,[r1,#1]
        0x08003daa:    22fe        ."      MOVS     r2,#0xfe
        0x08003dac:    9203        ..      STR      r2,[sp,#0xc]
        0x08003dae:    4010        .@      ANDS     r0,r0,r2
        0x08003db0:    7048        Hp      STRB     r0,[r1,#1]
        0x08003db2:    7f20         .      LDRB     r0,[r4,#0x1c]
        0x08003db4:    4328        (C      ORRS     r0,r0,r5
        0x08003db6:    7720         w      STRB     r0,[r4,#0x1c]
        0x08003db8:    7f60        `.      LDRB     r0,[r4,#0x1d]
        0x08003dba:    2520         %      MOVS     r5,#0x20
        0x08003dbc:    4328        (C      ORRS     r0,r0,r5
        0x08003dbe:    7760        `w      STRB     r0,[r4,#0x1d]
        0x08003dc0:    7fa0        ..      LDRB     r0,[r4,#0x1e]
        0x08003dc2:    9902        ..      LDR      r1,[sp,#8]
        0x08003dc4:    4308        .C      ORRS     r0,r0,r1
        0x08003dc6:    77a0        .w      STRB     r0,[r4,#0x1e]
        0x08003dc8:    7f20         .      LDRB     r0,[r4,#0x1c]
        0x08003dca:    228f        ."      MOVS     r2,#0x8f
        0x08003dcc:    4002        .@      ANDS     r2,r2,r0
        0x08003dce:    7722        "w      STRB     r2,[r4,#0x1c]
        0x08003dd0:    7f38        8.      LDRB     r0,[r7,#0x1c]
        0x08003dd2:    4308        .C      ORRS     r0,r0,r1
        0x08003dd4:    7738        8w      STRB     r0,[r7,#0x1c]
        0x08003dd6:    9e04        ..      LDR      r6,[sp,#0x10]
        0x08003dd8:    4630        0F      MOV      r0,r6
        0x08003dda:    f000f9b3    ....    BL       rf_ldo_sdm_en_set ; 0x8004144
        0x08003dde:    7921        !y      LDRB     r1,[r4,#4]
        0x08003de0:    2017        .       MOVS     r0,#0x17
        0x08003de2:    4301        .C      ORRS     r1,r1,r0
        0x08003de4:    7121        !q      STRB     r1,[r4,#4]
        0x08003de6:    7b22        "{      LDRB     r2,[r4,#0xc]
        0x08003de8:    2103        .!      MOVS     r1,#3
        0x08003dea:    430a        .C      ORRS     r2,r2,r1
        0x08003dec:    7322        "s      STRB     r2,[r4,#0xc]
        0x08003dee:    2e01        ..      CMP      r6,#1
        0x08003df0:    d105        ..      BNE      0x8003dfe ; radar_rf_pwr_on + 314
        0x08003df2:    7822        "x      LDRB     r2,[r4,#0]
        0x08003df4:    4302        .C      ORRS     r2,r2,r0
        0x08003df6:    7022        "p      STRB     r2,[r4,#0]
        0x08003df8:    7a20         z      LDRB     r0,[r4,#8]
        0x08003dfa:    4308        .C      ORRS     r0,r0,r1
        0x08003dfc:    7220         r      STRB     r0,[r4,#8]
        0x08003dfe:    7d60        `}      LDRB     r0,[r4,#0x15]
        0x08003e00:    4328        (C      ORRS     r0,r0,r5
        0x08003e02:    7560        `u      STRB     r0,[r4,#0x15]
        0x08003e04:    2001        .       MOVS     r0,#1
        0x08003e06:    f7fdf8e9    ....    BL       delay_us ; 0x8000fdc
        0x08003e0a:    7bb8        .{      LDRB     r0,[r7,#0xe]
        0x08003e0c:    227f        ."      MOVS     r2,#0x7f
        0x08003e0e:    4010        .@      ANDS     r0,r0,r2
        0x08003e10:    73b8        .s      STRB     r0,[r7,#0xe]
        0x08003e12:    7bf9        .{      LDRB     r1,[r7,#0xf]
        0x08003e14:    20ef        .       MOVS     r0,#0xef
        0x08003e16:    4001        .@      ANDS     r1,r1,r0
        0x08003e18:    73f9        .s      STRB     r1,[r7,#0xf]
        0x08003e1a:    7c39        9|      LDRB     r1,[r7,#0x10]
        0x08003e1c:    23bd        .#      MOVS     r3,#0xbd
        0x08003e1e:    400b        .@      ANDS     r3,r3,r1
        0x08003e20:    743b        ;t      STRB     r3,[r7,#0x10]
        0x08003e22:    7fbb        ..      LDRB     r3,[r7,#0x1e]
        0x08003e24:    21fd        .!      MOVS     r1,#0xfd
        0x08003e26:    400b        .@      ANDS     r3,r3,r1
        0x08003e28:    77bb        .w      STRB     r3,[r7,#0x1e]
        0x08003e2a:    4d17        .M      LDR      r5,[pc,#92] ; [0x8003e88] = 0x40103041
        0x08003e2c:    796b        ky      LDRB     r3,[r5,#5]
        0x08003e2e:    400b        .@      ANDS     r3,r3,r1
        0x08003e30:    716b        kq      STRB     r3,[r5,#5]
        0x08003e32:    9b04        ..      LDR      r3,[sp,#0x10]
        0x08003e34:    2b01        .+      CMP      r3,#1
        0x08003e36:    d102        ..      BNE      0x8003e3e ; radar_rf_pwr_on + 378
        0x08003e38:    7ce3        .|      LDRB     r3,[r4,#0x13]
        0x08003e3a:    4013        .@      ANDS     r3,r3,r2
        0x08003e3c:    74e3        .t      STRB     r3,[r4,#0x13]
        0x08003e3e:    7d22        "}      LDRB     r2,[r4,#0x14]
        0x08003e40:    4002        .@      ANDS     r2,r2,r0
        0x08003e42:    7522        "u      STRB     r2,[r4,#0x14]
        0x08003e44:    7da2        .}      LDRB     r2,[r4,#0x16]
        0x08003e46:    9b03        ..      LDR      r3,[sp,#0xc]
        0x08003e48:    401a        .@      ANDS     r2,r2,r3
        0x08003e4a:    75a2        .u      STRB     r2,[r4,#0x16]
        0x08003e4c:    7c62        b|      LDRB     r2,[r4,#0x11]
        0x08003e4e:    4002        .@      ANDS     r2,r2,r0
        0x08003e50:    7462        bt      STRB     r2,[r4,#0x11]
        0x08003e52:    7822        "x      LDRB     r2,[r4,#0]
        0x08003e54:    4002        .@      ANDS     r2,r2,r0
        0x08003e56:    7022        "p      STRB     r2,[r4,#0]
        0x08003e58:    7a22        "z      LDRB     r2,[r4,#8]
        0x08003e5a:    400a        .@      ANDS     r2,r2,r1
        0x08003e5c:    7222        "r      STRB     r2,[r4,#8]
        0x08003e5e:    7ce2        .|      LDRB     r2,[r4,#0x13]
        0x08003e60:    4002        .@      ANDS     r2,r2,r0
        0x08003e62:    74e2        .t      STRB     r2,[r4,#0x13]
        0x08003e64:    7922        "y      LDRB     r2,[r4,#4]
        0x08003e66:    4002        .@      ANDS     r2,r2,r0
        0x08003e68:    7122        "q      STRB     r2,[r4,#4]
        0x08003e6a:    7b20         {      LDRB     r0,[r4,#0xc]
        0x08003e6c:    4008        .@      ANDS     r0,r0,r1
        0x08003e6e:    7320         s      STRB     r0,[r4,#0xc]
        0x08003e70:    7d60        `}      LDRB     r0,[r4,#0x15]
        0x08003e72:    21df        .!      MOVS     r1,#0xdf
        0x08003e74:    4001        .@      ANDS     r1,r1,r0
        0x08003e76:    7561        au      STRB     r1,[r4,#0x15]
        0x08003e78:    b005        ..      ADD      sp,sp,#0x14
        0x08003e7a:    bdf0        ..      POP      {r4-r7,pc}
    $d.49
    __arm_cp.24_0
        0x08003e7c:    200019ec    ...     DCD    536877548
    __arm_cp.24_1
        0x08003e80:    40103450    P4.@    DCD    1074803792
    __arm_cp.24_2
        0x08003e84:    40103020     0.@    DCD    1074802720
    __arm_cp.24_3
        0x08003e88:    40103041    A0.@    DCD    1074802753
    $t.100
    radar_rx_ch_get
        0x08003e8c:    2001        .       MOVS     r0,#1
        0x08003e8e:    4770        pG      BX       lr
    radar_rx_mxbuf_off
        0x08003e90:    4809        .H      LDR      r0,[pc,#36] ; [0x8003eb8] = 0x40103000
        0x08003e92:    7801        .x      LDRB     r1,[r0,#0]
        0x08003e94:    22fd        ."      MOVS     r2,#0xfd
        0x08003e96:    4011        .@      ANDS     r1,r1,r2
        0x08003e98:    7001        .p      STRB     r1,[r0,#0]
        0x08003e9a:    7901        .y      LDRB     r1,[r0,#4]
        0x08003e9c:    4011        .@      ANDS     r1,r1,r2
        0x08003e9e:    7101        .q      STRB     r1,[r0,#4]
        0x08003ea0:    4770        pG      BX       lr
        0x08003ea2:    46c0        .F      MOV      r8,r8
    radar_rx_mxbuf_on
        0x08003ea4:    4804        .H      LDR      r0,[pc,#16] ; [0x8003eb8] = 0x40103000
        0x08003ea6:    7801        .x      LDRB     r1,[r0,#0]
        0x08003ea8:    2202        ."      MOVS     r2,#2
        0x08003eaa:    4311        .C      ORRS     r1,r1,r2
        0x08003eac:    7001        .p      STRB     r1,[r0,#0]
        0x08003eae:    7901        .y      LDRB     r1,[r0,#4]
        0x08003eb0:    4311        .C      ORRS     r1,r1,r2
        0x08003eb2:    7101        .q      STRB     r1,[r0,#4]
        0x08003eb4:    4770        pG      BX       lr
        0x08003eb6:    46c0        .F      MOV      r8,r8
    $d.15
    __arm_cp.7_0
        0x08003eb8:    40103000    .0.@    DCD    1074802688
    $t.76
    radar_rx_pf_cfg
        0x08003ebc:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08003ebe:    b083        ..      SUB      sp,sp,#0xc
        0x08003ec0:    4926        &I      LDR      r1,[pc,#152] ; [0x8003f5c] = 0x40103002
        0x08003ec2:    2284        ."      MOVS     r2,#0x84
        0x08003ec4:    9201        ..      STR      r2,[sp,#4]
        0x08003ec6:    70ca        .p      STRB     r2,[r1,#3]
        0x08003ec8:    7842        Bx      LDRB     r2,[r0,#1]
        0x08003eca:    2707        .'      MOVS     r7,#7
        0x08003ecc:    403a        :@      ANDS     r2,r2,r7
        0x08003ece:    7883        .x      LDRB     r3,[r0,#2]
        0x08003ed0:    075c        \.      LSLS     r4,r3,#29
        0x08003ed2:    0ea4        ..      LSRS     r4,r4,#26
        0x08003ed4:    18a2        ..      ADDS     r2,r4,r2
        0x08003ed6:    9200        ..      STR      r2,[sp,#0]
        0x08003ed8:    710a        .q      STRB     r2,[r1,#4]
        0x08003eda:    2610        .&      MOVS     r6,#0x10
        0x08003edc:    714e        Nq      STRB     r6,[r1,#5]
        0x08003ede:    7902        .y      LDRB     r2,[r0,#4]
        0x08003ee0:    9202        ..      STR      r2,[sp,#8]
        0x08003ee2:    403a        :@      ANDS     r2,r2,r7
        0x08003ee4:    78c4        .x      LDRB     r4,[r0,#3]
        0x08003ee6:    0764        d.      LSLS     r4,r4,#29
        0x08003ee8:    0ea4        ..      LSRS     r4,r4,#26
        0x08003eea:    18a2        ..      ADDS     r2,r4,r2
        0x08003eec:    72ca        .r      STRB     r2,[r1,#0xb]
        0x08003eee:    7984        .y      LDRB     r4,[r0,#6]
        0x08003ef0:    07e4        ..      LSLS     r4,r4,#31
        0x08003ef2:    0ea4        ..      LSRS     r4,r4,#26
        0x08003ef4:    3410        .4      ADDS     r4,r4,#0x10
        0x08003ef6:    730c        .s      STRB     r4,[r1,#0xc]
        0x08003ef8:    7945        Ey      LDRB     r5,[r0,#5]
        0x08003efa:    403d        =@      ANDS     r5,r5,r7
        0x08003efc:    734d        Ms      STRB     r5,[r1,#0xd]
        0x08003efe:    7800        .x      LDRB     r0,[r0,#0]
        0x08003f00:    2801        .(      CMP      r0,#1
        0x08003f02:    d108        ..      BNE      0x8003f16 ; radar_rx_pf_cfg + 90
        0x08003f04:    1e48        H.      SUBS     r0,r1,#1
        0x08003f06:    9f01        ..      LDR      r7,[sp,#4]
        0x08003f08:    7007        .p      STRB     r7,[r0,#0]
        0x08003f0a:    9800        ..      LDR      r0,[sp,#0]
        0x08003f0c:    7008        .p      STRB     r0,[r1,#0]
        0x08003f0e:    704e        Np      STRB     r6,[r1,#1]
        0x08003f10:    71ca        .q      STRB     r2,[r1,#7]
        0x08003f12:    720c        .r      STRB     r4,[r1,#8]
        0x08003f14:    724d        Mr      STRB     r5,[r1,#9]
        0x08003f16:    2b05        .+      CMP      r3,#5
        0x08003f18:    d10d        ..      BNE      0x8003f36 ; radar_rx_pf_cfg + 122
        0x08003f1a:    7848        Hx      LDRB     r0,[r1,#1]
        0x08003f1c:    221f        ."      MOVS     r2,#0x1f
        0x08003f1e:    4310        .C      ORRS     r0,r0,r2
        0x08003f20:    7048        Hp      STRB     r0,[r1,#1]
        0x08003f22:    7948        Hy      LDRB     r0,[r1,#5]
        0x08003f24:    4310        .C      ORRS     r0,r0,r2
        0x08003f26:    7148        Hq      STRB     r0,[r1,#5]
        0x08003f28:    7808        .x      LDRB     r0,[r1,#0]
        0x08003f2a:    22c7        ."      MOVS     r2,#0xc7
        0x08003f2c:    4010        .@      ANDS     r0,r0,r2
        0x08003f2e:    7008        .p      STRB     r0,[r1,#0]
        0x08003f30:    7908        .y      LDRB     r0,[r1,#4]
        0x08003f32:    4010        .@      ANDS     r0,r0,r2
        0x08003f34:    7108        .q      STRB     r0,[r1,#4]
        0x08003f36:    9802        ..      LDR      r0,[sp,#8]
        0x08003f38:    2805        .(      CMP      r0,#5
        0x08003f3a:    d10c        ..      BNE      0x8003f56 ; radar_rx_pf_cfg + 154
        0x08003f3c:    7988        .y      LDRB     r0,[r1,#6]
        0x08003f3e:    22f8        ."      MOVS     r2,#0xf8
        0x08003f40:    4310        .C      ORRS     r0,r0,r2
        0x08003f42:    7188        .q      STRB     r0,[r1,#6]
        0x08003f44:    7a88        .z      LDRB     r0,[r1,#0xa]
        0x08003f46:    4310        .C      ORRS     r0,r0,r2
        0x08003f48:    7288        .r      STRB     r0,[r1,#0xa]
        0x08003f4a:    79c8        .y      LDRB     r0,[r1,#7]
        0x08003f4c:    4010        .@      ANDS     r0,r0,r2
        0x08003f4e:    71c8        .q      STRB     r0,[r1,#7]
        0x08003f50:    7ac8        .z      LDRB     r0,[r1,#0xb]
        0x08003f52:    4010        .@      ANDS     r0,r0,r2
        0x08003f54:    72c8        .r      STRB     r0,[r1,#0xb]
        0x08003f56:    b003        ..      ADD      sp,sp,#0xc
        0x08003f58:    bdf0        ..      POP      {r4-r7,pc}
        0x08003f5a:    46c0        .F      MOV      r8,r8
    $d.77
    __arm_cp.38_0
        0x08003f5c:    40103002    .0.@    DCD    1074802690
    $t.18
    radar_subframe_num_get
        0x08003f60:    4808        .H      LDR      r0,[pc,#32] ; [0x8003f84] = 0x40012008
        0x08003f62:    6800        .h      LDR      r0,[r0,#0]
        0x08003f64:    0080        ..      LSLS     r0,r0,#2
        0x08003f66:    0e80        ..      LSRS     r0,r0,#26
        0x08003f68:    1c40        @.      ADDS     r0,r0,#1
        0x08003f6a:    4770        pG      BX       lr
    radar_subframe_num_set
        0x08003f6c:    213f        ?!      MOVS     r1,#0x3f
        0x08003f6e:    0609        ..      LSLS     r1,r1,#24
        0x08003f70:    4a04        .J      LDR      r2,[pc,#16] ; [0x8003f84] = 0x40012008
        0x08003f72:    6813        .h      LDR      r3,[r2,#0]
        0x08003f74:    438b        .C      BICS     r3,r3,r1
        0x08003f76:    1e40        @.      SUBS     r0,r0,#1
        0x08003f78:    0680        ..      LSLS     r0,r0,#26
        0x08003f7a:    0880        ..      LSRS     r0,r0,#2
        0x08003f7c:    1818        ..      ADDS     r0,r3,r0
        0x08003f7e:    6010        .`      STR      r0,[r2,#0]
        0x08003f80:    4770        pG      BX       lr
        0x08003f82:    46c0        .F      MOV      r8,r8
    $d.21
    __arm_cp.10_0
        0x08003f84:    40012008    . .@    DCD    1073815560
    $t.16
    radar_subframe_profile_config
        0x08003f88:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x08003f8a:    4604        .F      MOV      r4,r0
        0x08003f8c:    7808        .x      LDRB     r0,[r1,#0]
        0x08003f8e:    221f        ."      MOVS     r2,#0x1f
        0x08003f90:    4002        .@      ANDS     r2,r2,r0
        0x08003f92:    7848        Hx      LDRB     r0,[r1,#1]
        0x08003f94:    06c0        ..      LSLS     r0,r0,#27
        0x08003f96:    0d80        ..      LSRS     r0,r0,#22
        0x08003f98:    1880        ..      ADDS     r0,r0,r2
        0x08003f9a:    788a        .x      LDRB     r2,[r1,#2]
        0x08003f9c:    06d2        ..      LSLS     r2,r2,#27
        0x08003f9e:    0c52        R.      LSRS     r2,r2,#17
        0x08003fa0:    1880        ..      ADDS     r0,r0,r2
        0x08003fa2:    78ca        .x      LDRB     r2,[r1,#3]
        0x08003fa4:    06d2        ..      LSLS     r2,r2,#27
        0x08003fa6:    0b12        ..      LSRS     r2,r2,#12
        0x08003fa8:    1880        ..      ADDS     r0,r0,r2
        0x08003faa:    888a        ..      LDRH     r2,[r1,#4]
        0x08003fac:    1e52        R.      SUBS     r2,r2,#1
        0x08003fae:    0592        ..      LSLS     r2,r2,#22
        0x08003fb0:    0892        ..      LSRS     r2,r2,#2
        0x08003fb2:    1880        ..      ADDS     r0,r0,r2
        0x08003fb4:    798a        .y      LDRB     r2,[r1,#6]
        0x08003fb6:    07d2        ..      LSLS     r2,r2,#31
        0x08003fb8:    0852        R.      LSRS     r2,r2,#1
        0x08003fba:    1880        ..      ADDS     r0,r0,r2
        0x08003fbc:    79ca        .y      LDRB     r2,[r1,#7]
        0x08003fbe:    07d2        ..      LSLS     r2,r2,#31
        0x08003fc0:    1880        ..      ADDS     r0,r0,r2
        0x08003fc2:    00e2        ..      LSLS     r2,r4,#3
        0x08003fc4:    4d1f        .M      LDR      r5,[pc,#124] ; [0x8004044] = 0x40012010
        0x08003fc6:    5150        PQ      STR      r0,[r2,r5]
        0x08003fc8:    1950        P.      ADDS     r0,r2,r5
        0x08003fca:    688a        .h      LDR      r2,[r1,#8]
        0x08003fcc:    6042        B`      STR      r2,[r0,#4]
        0x08003fce:    68c8        .h      LDR      r0,[r1,#0xc]
        0x08003fd0:    220d        ."      MOVS     r2,#0xd
        0x08003fd2:    2100        .!      MOVS     r1,#0
        0x08003fd4:    460b        .F      MOV      r3,r1
        0x08003fd6:    f7fcf99a    ....    BL       __aeabi_lmul ; 0x800030e
        0x08003fda:    06c9        ..      LSLS     r1,r1,#27
        0x08003fdc:    0940        @.      LSRS     r0,r0,#5
        0x08003fde:    1840        @.      ADDS     r0,r0,r1
        0x08003fe0:    1d40        @.      ADDS     r0,r0,#5
        0x08003fe2:    210a        .!      MOVS     r1,#0xa
        0x08003fe4:    f000faa6    ....    BL       __aeabi_uidiv ; 0x8004534
        0x08003fe8:    2101        .!      MOVS     r1,#1
        0x08003fea:    4021        !@      ANDS     r1,r1,r4
        0x08003fec:    d000        ..      BEQ      0x8003ff0 ; radar_subframe_profile_config + 104
        0x08003fee:    0400        ..      LSLS     r0,r0,#16
        0x08003ff0:    2900        .)      CMP      r1,#0
        0x08003ff2:    d001        ..      BEQ      0x8003ff8 ; radar_subframe_profile_config + 112
        0x08003ff4:    4906        .I      LDR      r1,[pc,#24] ; [0x8004010] = 0xffff
        0x08003ff6:    e000        ..      B        0x8003ffa ; radar_subframe_profile_config + 114
        0x08003ff8:    4904        .I      LDR      r1,[pc,#16] ; [0x800400c] = 0xffff0000
        0x08003ffa:    0862        b.      LSRS     r2,r4,#1
        0x08003ffc:    0092        ..      LSLS     r2,r2,#2
        0x08003ffe:    1952        R.      ADDS     r2,r2,r5
        0x08004000:    6c13        .l      LDR      r3,[r2,#0x40]
        0x08004002:    400b        .@      ANDS     r3,r3,r1
        0x08004004:    4303        .C      ORRS     r3,r3,r0
        0x08004006:    6413        .d      STR      r3,[r2,#0x40]
        0x08004008:    bdb0        ..      POP      {r4,r5,r7,pc}
        0x0800400a:    46c0        .F      MOV      r8,r8
    $d.17
    __arm_cp.8_1
        0x0800400c:    ffff0000    ....    DCD    4294901760
    __arm_cp.8_2
        0x08004010:    0000ffff    ....    DCD    65535
    $t.14
    radar_subframe_repeat_times_get
        0x08004014:    00c0        ..      LSLS     r0,r0,#3
        0x08004016:    490b        .I      LDR      r1,[pc,#44] ; [0x8004044] = 0x40012010
        0x08004018:    5840        @X      LDR      r0,[r0,r1]
        0x0800401a:    0080        ..      LSLS     r0,r0,#2
        0x0800401c:    0d80        ..      LSRS     r0,r0,#22
        0x0800401e:    1c40        @.      ADDS     r0,r0,#1
        0x08004020:    4770        pG      BX       lr
        0x08004022:    46c0        .F      MOV      r8,r8
    radar_subframe_repeat_times_set
        0x08004024:    b510        ..      PUSH     {r4,lr}
        0x08004026:    00c0        ..      LSLS     r0,r0,#3
        0x08004028:    4a06        .J      LDR      r2,[pc,#24] ; [0x8004044] = 0x40012010
        0x0800402a:    5883        .X      LDR      r3,[r0,r2]
        0x0800402c:    4c06        .L      LDR      r4,[pc,#24] ; [0x8004048] = 0xc00fffff
        0x0800402e:    401c        .@      ANDS     r4,r4,r3
        0x08004030:    5084        .P      STR      r4,[r0,r2]
        0x08004032:    0509        ..      LSLS     r1,r1,#20
        0x08004034:    4b05        .K      LDR      r3,[pc,#20] ; [0x800404c] = 0x3ff00000
        0x08004036:    18c9        ..      ADDS     r1,r1,r3
        0x08004038:    4019        .@      ANDS     r1,r1,r3
        0x0800403a:    5883        .X      LDR      r3,[r0,r2]
        0x0800403c:    430b        .C      ORRS     r3,r3,r1
        0x0800403e:    5083        .P      STR      r3,[r0,r2]
        0x08004040:    bd10        ..      POP      {r4,pc}
        0x08004042:    46c0        .F      MOV      r8,r8
    $d.13
    __arm_cp.6_0
        0x08004044:    40012010    . .@    DCD    1073815568
    __arm_cp.6_1
        0x08004048:    c00fffff    ....    DCD    3222274047
    __arm_cp.6_2
        0x0800404c:    3ff00000    ...?    DCD    1072693248
    $t.4
    radar_tx_bpm_ctrl_get
        0x08004050:    0080        ..      LSLS     r0,r0,#2
        0x08004052:    492f        /I      LDR      r1,[pc,#188] ; [0x8004110] = 0x40012900
        0x08004054:    5840        @X      LDR      r0,[r0,r1]
        0x08004056:    0380        ..      LSLS     r0,r0,#14
        0x08004058:    0f80        ..      LSRS     r0,r0,#30
        0x0800405a:    4770        pG      BX       lr
    radar_tx_bpm_ctrl_set
        0x0800405c:    b510        ..      PUSH     {r4,lr}
        0x0800405e:    0080        ..      LSLS     r0,r0,#2
        0x08004060:    4a2b        +J      LDR      r2,[pc,#172] ; [0x8004110] = 0x40012900
        0x08004062:    5883        .X      LDR      r3,[r0,r2]
        0x08004064:    2403        .$      MOVS     r4,#3
        0x08004066:    0424        $.      LSLS     r4,r4,#16
        0x08004068:    43a3        .C      BICS     r3,r3,r4
        0x0800406a:    5083        .P      STR      r3,[r0,r2]
        0x0800406c:    5883        .X      LDR      r3,[r0,r2]
        0x0800406e:    0789        ..      LSLS     r1,r1,#30
        0x08004070:    0b89        ..      LSRS     r1,r1,#14
        0x08004072:    4319        .C      ORRS     r1,r1,r3
        0x08004074:    5081        .P      STR      r1,[r0,r2]
        0x08004076:    bd10        ..      POP      {r4,pc}
    radar_tx_pa_off
        0x08004078:    4810        .H      LDR      r0,[pc,#64] ; [0x80040bc] = 0x40103016
        0x0800407a:    7801        .x      LDRB     r1,[r0,#0]
        0x0800407c:    22ef        ."      MOVS     r2,#0xef
        0x0800407e:    400a        .@      ANDS     r2,r2,r1
        0x08004080:    7002        .p      STRB     r2,[r0,#0]
        0x08004082:    7841        Ax      LDRB     r1,[r0,#1]
        0x08004084:    22df        ."      MOVS     r2,#0xdf
        0x08004086:    4011        .@      ANDS     r1,r1,r2
        0x08004088:    7041        Ap      STRB     r1,[r0,#1]
        0x0800408a:    7881        .x      LDRB     r1,[r0,#2]
        0x0800408c:    4011        .@      ANDS     r1,r1,r2
        0x0800408e:    7081        .p      STRB     r1,[r0,#2]
        0x08004090:    7801        .x      LDRB     r1,[r0,#0]
        0x08004092:    2220         "      MOVS     r2,#0x20
        0x08004094:    430a        .C      ORRS     r2,r2,r1
        0x08004096:    7002        .p      STRB     r2,[r0,#0]
        0x08004098:    7841        Ax      LDRB     r1,[r0,#1]
        0x0800409a:    2240        @"      MOVS     r2,#0x40
        0x0800409c:    4311        .C      ORRS     r1,r1,r2
        0x0800409e:    7041        Ap      STRB     r1,[r0,#1]
        0x080040a0:    7881        .x      LDRB     r1,[r0,#2]
        0x080040a2:    4311        .C      ORRS     r1,r1,r2
        0x080040a4:    7081        .p      STRB     r1,[r0,#2]
        0x080040a6:    1e41        A.      SUBS     r1,r0,#1
        0x080040a8:    780a        .x      LDRB     r2,[r1,#0]
        0x080040aa:    237f        .#      MOVS     r3,#0x7f
        0x080040ac:    4013        .@      ANDS     r3,r3,r2
        0x080040ae:    700b        .p      STRB     r3,[r1,#0]
        0x080040b0:    7801        .x      LDRB     r1,[r0,#0]
        0x080040b2:    22fe        ."      MOVS     r2,#0xfe
        0x080040b4:    400a        .@      ANDS     r2,r2,r1
        0x080040b6:    7002        .p      STRB     r2,[r0,#0]
        0x080040b8:    4770        pG      BX       lr
        0x080040ba:    46c0        .F      MOV      r8,r8
    $d.9
    __arm_cp.4_0
        0x080040bc:    40103016    .0.@    DCD    1074802710
    $t.6
    radar_tx_pa_on
        0x080040c0:    480a        .H      LDR      r0,[pc,#40] ; [0x80040ec] = 0x40103015
        0x080040c2:    7841        Ax      LDRB     r1,[r0,#1]
        0x080040c4:    22df        ."      MOVS     r2,#0xdf
        0x080040c6:    400a        .@      ANDS     r2,r2,r1
        0x080040c8:    7042        Bp      STRB     r2,[r0,#1]
        0x080040ca:    7881        .x      LDRB     r1,[r0,#2]
        0x080040cc:    22bf        ."      MOVS     r2,#0xbf
        0x080040ce:    4011        .@      ANDS     r1,r1,r2
        0x080040d0:    7081        .p      STRB     r1,[r0,#2]
        0x080040d2:    78c1        .x      LDRB     r1,[r0,#3]
        0x080040d4:    4011        .@      ANDS     r1,r1,r2
        0x080040d6:    70c1        .p      STRB     r1,[r0,#3]
        0x080040d8:    7801        .x      LDRB     r1,[r0,#0]
        0x080040da:    2280        ."      MOVS     r2,#0x80
        0x080040dc:    430a        .C      ORRS     r2,r2,r1
        0x080040de:    7002        .p      STRB     r2,[r0,#0]
        0x080040e0:    7841        Ax      LDRB     r1,[r0,#1]
        0x080040e2:    2201        ."      MOVS     r2,#1
        0x080040e4:    430a        .C      ORRS     r2,r2,r1
        0x080040e6:    7042        Bp      STRB     r2,[r0,#1]
        0x080040e8:    4770        pG      BX       lr
        0x080040ea:    46c0        .F      MOV      r8,r8
    $d.7
    __arm_cp.3_0
        0x080040ec:    40103015    .0.@    DCD    1074802709
    $t.2
    radar_tx_profile_config
        0x080040f0:    680a        .h      LDR      r2,[r1,#0]
        0x080040f2:    1e52        R.      SUBS     r2,r2,#1
        0x080040f4:    b292        ..      UXTH     r2,r2
        0x080040f6:    794b        Ky      LDRB     r3,[r1,#5]
        0x080040f8:    07db        ..      LSLS     r3,r3,#31
        0x080040fa:    0b5b        [.      LSRS     r3,r3,#13
        0x080040fc:    189a        ..      ADDS     r2,r3,r2
        0x080040fe:    7909        .y      LDRB     r1,[r1,#4]
        0x08004100:    0789        ..      LSLS     r1,r1,#30
        0x08004102:    0b89        ..      LSRS     r1,r1,#14
        0x08004104:    1851        Q.      ADDS     r1,r2,r1
        0x08004106:    0080        ..      LSLS     r0,r0,#2
        0x08004108:    4a01        .J      LDR      r2,[pc,#4] ; [0x8004110] = 0x40012900
        0x0800410a:    5081        .P      STR      r1,[r0,r2]
        0x0800410c:    4770        pG      BX       lr
        0x0800410e:    46c0        .F      MOV      r8,r8
    $d.3
    __arm_cp.1_0
        0x08004110:    40012900    .).@    DCD    1073817856
    $t.64
    rf_ldo_sdm_en_clear
        0x08004114:    491e        .I      LDR      r1,[pc,#120] ; [0x8004190] = 0x40103010
        0x08004116:    2800        .(      CMP      r0,#0
        0x08004118:    d007        ..      BEQ      0x800412a ; rf_ldo_sdm_en_clear + 22
        0x0800411a:    78c8        .x      LDRB     r0,[r1,#3]
        0x0800411c:    22bf        ."      MOVS     r2,#0xbf
        0x0800411e:    4002        .@      ANDS     r2,r2,r0
        0x08004120:    70ca        .p      STRB     r2,[r1,#3]
        0x08004122:    7808        .x      LDRB     r0,[r1,#0]
        0x08004124:    22ef        ."      MOVS     r2,#0xef
        0x08004126:    4002        .@      ANDS     r2,r2,r0
        0x08004128:    700a        .p      STRB     r2,[r1,#0]
        0x0800412a:    7908        .y      LDRB     r0,[r1,#4]
        0x0800412c:    22f7        ."      MOVS     r2,#0xf7
        0x0800412e:    4002        .@      ANDS     r2,r2,r0
        0x08004130:    710a        .q      STRB     r2,[r1,#4]
        0x08004132:    7888        .x      LDRB     r0,[r1,#2]
        0x08004134:    22ef        ."      MOVS     r2,#0xef
        0x08004136:    4002        .@      ANDS     r2,r2,r0
        0x08004138:    708a        .p      STRB     r2,[r1,#2]
        0x0800413a:    7948        Hy      LDRB     r0,[r1,#5]
        0x0800413c:    227f        ."      MOVS     r2,#0x7f
        0x0800413e:    4002        .@      ANDS     r2,r2,r0
        0x08004140:    714a        Jq      STRB     r2,[r1,#5]
        0x08004142:    4770        pG      BX       lr
    rf_ldo_sdm_en_set
        0x08004144:    4912        .I      LDR      r1,[pc,#72] ; [0x8004190] = 0x40103010
        0x08004146:    78ca        .x      LDRB     r2,[r1,#3]
        0x08004148:    2800        .(      CMP      r0,#0
        0x0800414a:    d009        ..      BEQ      0x8004160 ; rf_ldo_sdm_en_set + 28
        0x0800414c:    20c0        .       MOVS     r0,#0xc0
        0x0800414e:    4302        .C      ORRS     r2,r2,r0
        0x08004150:    70ca        .p      STRB     r2,[r1,#3]
        0x08004152:    7808        .x      LDRB     r0,[r1,#0]
        0x08004154:    2210        ."      MOVS     r2,#0x10
        0x08004156:    4310        .C      ORRS     r0,r0,r2
        0x08004158:    7008        .p      STRB     r0,[r1,#0]
        0x0800415a:    7848        Hx      LDRB     r0,[r1,#1]
        0x0800415c:    4310        .C      ORRS     r0,r0,r2
        0x0800415e:    e009        ..      B        0x8004174 ; rf_ldo_sdm_en_set + 48
        0x08004160:    203f        ?       MOVS     r0,#0x3f
        0x08004162:    4002        .@      ANDS     r2,r2,r0
        0x08004164:    70ca        .p      STRB     r2,[r1,#3]
        0x08004166:    7808        .x      LDRB     r0,[r1,#0]
        0x08004168:    22ef        ."      MOVS     r2,#0xef
        0x0800416a:    4002        .@      ANDS     r2,r2,r0
        0x0800416c:    700a        .p      STRB     r2,[r1,#0]
        0x0800416e:    7848        Hx      LDRB     r0,[r1,#1]
        0x08004170:    2210        ."      MOVS     r2,#0x10
        0x08004172:    4390        .C      BICS     r0,r0,r2
        0x08004174:    7048        Hp      STRB     r0,[r1,#1]
        0x08004176:    7908        .y      LDRB     r0,[r1,#4]
        0x08004178:    2218        ."      MOVS     r2,#0x18
        0x0800417a:    4302        .C      ORRS     r2,r2,r0
        0x0800417c:    710a        .q      STRB     r2,[r1,#4]
        0x0800417e:    7888        .x      LDRB     r0,[r1,#2]
        0x08004180:    2210        ."      MOVS     r2,#0x10
        0x08004182:    4310        .C      ORRS     r0,r0,r2
        0x08004184:    7088        .p      STRB     r0,[r1,#2]
        0x08004186:    78c8        .x      LDRB     r0,[r1,#3]
        0x08004188:    4310        .C      ORRS     r0,r0,r2
        0x0800418a:    70c8        .p      STRB     r0,[r1,#3]
        0x0800418c:    4770        pG      BX       lr
        0x0800418e:    46c0        .F      MOV      r8,r8
    $d.63
    __arm_cp.31_0
        0x08004190:    40103010    .0.@    DCD    1074802704
    $t
    sys_clk_disable_dma
        0x08004194:    2001        .       MOVS     r0,#1
        0x08004196:    43c0        .C      MVNS     r0,r0
        0x08004198:    4918        .I      LDR      r1,[pc,#96] ; [0x80041fc] = 0x4010501c
        0x0800419a:    680a        .h      LDR      r2,[r1,#0]
        0x0800419c:    4002        .@      ANDS     r2,r2,r0
        0x0800419e:    600a        .`      STR      r2,[r1,#0]
        0x080041a0:    688a        .h      LDR      r2,[r1,#8]
        0x080041a2:    4002        .@      ANDS     r2,r2,r0
        0x080041a4:    608a        .`      STR      r2,[r1,#8]
        0x080041a6:    4770        pG      BX       lr
    sys_clk_disable_radar
        0x080041a8:    4814        .H      LDR      r0,[pc,#80] ; [0x80041fc] = 0x4010501c
        0x080041aa:    6801        .h      LDR      r1,[r0,#0]
        0x080041ac:    4a03        .J      LDR      r2,[pc,#12] ; [0x80041bc] = 0xfffffeff
        0x080041ae:    4011        .@      ANDS     r1,r1,r2
        0x080041b0:    6001        .`      STR      r1,[r0,#0]
        0x080041b2:    6881        .h      LDR      r1,[r0,#8]
        0x080041b4:    4011        .@      ANDS     r1,r1,r2
        0x080041b6:    6081        .`      STR      r1,[r0,#8]
        0x080041b8:    4770        pG      BX       lr
        0x080041ba:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.14_1
        0x080041bc:    fffffeff    ....    DCD    4294967039
    $t
    sys_clk_enable_dma
        0x080041c0:    480e        .H      LDR      r0,[pc,#56] ; [0x80041fc] = 0x4010501c
        0x080041c2:    6801        .h      LDR      r1,[r0,#0]
        0x080041c4:    2201        ."      MOVS     r2,#1
        0x080041c6:    4311        .C      ORRS     r1,r1,r2
        0x080041c8:    6001        .`      STR      r1,[r0,#0]
        0x080041ca:    6881        .h      LDR      r1,[r0,#8]
        0x080041cc:    4311        .C      ORRS     r1,r1,r2
        0x080041ce:    6081        .`      STR      r1,[r0,#8]
        0x080041d0:    4770        pG      BX       lr
        0x080041d2:    46c0        .F      MOV      r8,r8
    sys_clk_enable_dualtimer
        0x080041d4:    4819        .H      LDR      r0,[pc,#100] ; [0x800423c] = 0x40105020
        0x080041d6:    6801        .h      LDR      r1,[r0,#0]
        0x080041d8:    2220         "      MOVS     r2,#0x20
        0x080041da:    4311        .C      ORRS     r1,r1,r2
        0x080041dc:    6001        .`      STR      r1,[r0,#0]
        0x080041de:    6881        .h      LDR      r1,[r0,#8]
        0x080041e0:    4311        .C      ORRS     r1,r1,r2
        0x080041e2:    6081        .`      STR      r1,[r0,#8]
        0x080041e4:    4770        pG      BX       lr
        0x080041e6:    46c0        .F      MOV      r8,r8
    sys_clk_enable_radar
        0x080041e8:    2001        .       MOVS     r0,#1
        0x080041ea:    0200        ..      LSLS     r0,r0,#8
        0x080041ec:    4903        .I      LDR      r1,[pc,#12] ; [0x80041fc] = 0x4010501c
        0x080041ee:    680a        .h      LDR      r2,[r1,#0]
        0x080041f0:    4302        .C      ORRS     r2,r2,r0
        0x080041f2:    600a        .`      STR      r2,[r1,#0]
        0x080041f4:    688a        .h      LDR      r2,[r1,#8]
        0x080041f6:    4302        .C      ORRS     r2,r2,r0
        0x080041f8:    608a        .`      STR      r2,[r1,#8]
        0x080041fa:    4770        pG      BX       lr
    $d
    __arm_cp.13_0
        0x080041fc:    4010501c    .P.@    DCD    1074810908
    $t
    sys_clk_enable_uart0
        0x08004200:    480e        .H      LDR      r0,[pc,#56] ; [0x800423c] = 0x40105020
        0x08004202:    6801        .h      LDR      r1,[r0,#0]
        0x08004204:    2240        @"      MOVS     r2,#0x40
        0x08004206:    4311        .C      ORRS     r1,r1,r2
        0x08004208:    6001        .`      STR      r1,[r0,#0]
        0x0800420a:    6881        .h      LDR      r1,[r0,#8]
        0x0800420c:    4311        .C      ORRS     r1,r1,r2
        0x0800420e:    6081        .`      STR      r1,[r0,#8]
        0x08004210:    4770        pG      BX       lr
        0x08004212:    46c0        .F      MOV      r8,r8
    sys_clk_enable_uart1
        0x08004214:    4809        .H      LDR      r0,[pc,#36] ; [0x800423c] = 0x40105020
        0x08004216:    6801        .h      LDR      r1,[r0,#0]
        0x08004218:    2280        ."      MOVS     r2,#0x80
        0x0800421a:    4311        .C      ORRS     r1,r1,r2
        0x0800421c:    6001        .`      STR      r1,[r0,#0]
        0x0800421e:    6881        .h      LDR      r1,[r0,#8]
        0x08004220:    4311        .C      ORRS     r1,r1,r2
        0x08004222:    6081        .`      STR      r1,[r0,#8]
        0x08004224:    4770        pG      BX       lr
        0x08004226:    46c0        .F      MOV      r8,r8
    sys_clk_enable_uart2
        0x08004228:    2001        .       MOVS     r0,#1
        0x0800422a:    0200        ..      LSLS     r0,r0,#8
        0x0800422c:    4903        .I      LDR      r1,[pc,#12] ; [0x800423c] = 0x40105020
        0x0800422e:    680a        .h      LDR      r2,[r1,#0]
        0x08004230:    4302        .C      ORRS     r2,r2,r0
        0x08004232:    600a        .`      STR      r2,[r1,#0]
        0x08004234:    688a        .h      LDR      r2,[r1,#8]
        0x08004236:    4302        .C      ORRS     r2,r2,r0
        0x08004238:    608a        .`      STR      r2,[r1,#8]
        0x0800423a:    4770        pG      BX       lr
    $d
    __arm_cp.33_0
        0x0800423c:    40105020     P.@    DCD    1074810912
    $t
    sys_clk_sdm_inv_set
        0x08004240:    4904        .I      LDR      r1,[pc,#16] ; [0x8004254] = 0x40105004
        0x08004242:    680a        .h      LDR      r2,[r1,#0]
        0x08004244:    2308        .#      MOVS     r3,#8
        0x08004246:    439a        .C      BICS     r2,r2,r3
        0x08004248:    07c0        ..      LSLS     r0,r0,#31
        0x0800424a:    0f00        ..      LSRS     r0,r0,#28
        0x0800424c:    1810        ..      ADDS     r0,r2,r0
        0x0800424e:    6008        .`      STR      r0,[r1,#0]
        0x08004250:    4770        pG      BX       lr
        0x08004252:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.11_0
        0x08004254:    40105004    .P.@    DCD    1074810884
    $t
    timer_isr
        0x08004258:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x0800425a:    00c4        ..      LSLS     r4,r0,#3
        0x0800425c:    4d12        .M      LDR      r5,[pc,#72] ; [0x80042a8] = 0x200015e4
        0x0800425e:    5929        )Y      LDR      r1,[r5,r4]
        0x08004260:    2900        .)      CMP      r1,#0
        0x08004262:    d001        ..      BEQ      0x8004268 ; timer_isr + 16
        0x08004264:    2000        .       MOVS     r0,#0
        0x08004266:    4788        .G      BLX      r1
        0x08004268:    1928        (.      ADDS     r0,r5,r4
        0x0800426a:    6840        @h      LDR      r0,[r0,#4]
        0x0800426c:    2101        .!      MOVS     r1,#1
        0x0800426e:    60c1        .`      STR      r1,[r0,#0xc]
        0x08004270:    bdb0        ..      POP      {r4,r5,r7,pc}
        0x08004272:    46c0        .F      MOV      r8,r8
    timer_start
        0x08004274:    00c0        ..      LSLS     r0,r0,#3
        0x08004276:    490c        .I      LDR      r1,[pc,#48] ; [0x80042a8] = 0x200015e4
        0x08004278:    1808        ..      ADDS     r0,r1,r0
        0x0800427a:    6840        @h      LDR      r0,[r0,#4]
        0x0800427c:    6801        .h      LDR      r1,[r0,#0]
        0x0800427e:    2201        ."      MOVS     r2,#1
        0x08004280:    430a        .C      ORRS     r2,r2,r1
        0x08004282:    6002        .`      STR      r2,[r0,#0]
        0x08004284:    4770        pG      BX       lr
        0x08004286:    46c0        .F      MOV      r8,r8
    timer_stop
        0x08004288:    00c0        ..      LSLS     r0,r0,#3
        0x0800428a:    4907        .I      LDR      r1,[pc,#28] ; [0x80042a8] = 0x200015e4
        0x0800428c:    1808        ..      ADDS     r0,r1,r0
        0x0800428e:    6840        @h      LDR      r0,[r0,#4]
        0x08004290:    6801        .h      LDR      r1,[r0,#0]
        0x08004292:    2201        ."      MOVS     r2,#1
        0x08004294:    4391        .C      BICS     r1,r1,r2
        0x08004296:    6001        .`      STR      r1,[r0,#0]
        0x08004298:    4770        pG      BX       lr
        0x0800429a:    46c0        .F      MOV      r8,r8
    timer_value_set
        0x0800429c:    00c0        ..      LSLS     r0,r0,#3
        0x0800429e:    4a02        .J      LDR      r2,[pc,#8] ; [0x80042a8] = 0x200015e4
        0x080042a0:    1810        ..      ADDS     r0,r2,r0
        0x080042a2:    6840        @h      LDR      r0,[r0,#4]
        0x080042a4:    6041        A`      STR      r1,[r0,#4]
        0x080042a6:    4770        pG      BX       lr
    $d
    __arm_cp.6_0
        0x080042a8:    200015e4    ...     DCD    536876516
    $t
    uart_baudrate_set
        0x080042ac:    b5f0        ..      PUSH     {r4-r7,lr}
        0x080042ae:    b081        ..      SUB      sp,sp,#4
        0x080042b0:    460c        .F      MOV      r4,r1
        0x080042b2:    0080        ..      LSLS     r0,r0,#2
        0x080042b4:    4963        cI      LDR      r1,[pc,#396] ; [0x8004444] = 0x8004940
        0x080042b6:    580e        .X      LDR      r6,[r1,r0]
        0x080042b8:    f7fcfbae    ....    BL       clk_mcu_get ; 0x8000a18
        0x080042bc:    68f1        .h      LDR      r1,[r6,#0xc]
        0x080042be:    2780        .'      MOVS     r7,#0x80
        0x080042c0:    4339        9C      ORRS     r1,r1,r7
        0x080042c2:    60f1        .`      STR      r1,[r6,#0xc]
        0x080042c4:    0905        ..      LSRS     r5,r0,#4
        0x080042c6:    4628        (F      MOV      r0,r5
        0x080042c8:    4621        !F      MOV      r1,r4
        0x080042ca:    f000f933    ..3.    BL       __aeabi_uidiv ; 0x8004534
        0x080042ce:    b2c1        ..      UXTB     r1,r0
        0x080042d0:    6031        1`      STR      r1,[r6,#0]
        0x080042d2:    0a01        ..      LSRS     r1,r0,#8
        0x080042d4:    6071        q`      STR      r1,[r6,#4]
        0x080042d6:    4360        `C      MULS     r0,r4,r0
        0x080042d8:    1a28        (.      SUBS     r0,r5,r0
        0x080042da:    0180        ..      LSLS     r0,r0,#6
        0x080042dc:    4621        !F      MOV      r1,r4
        0x080042de:    f000f929    ..).    BL       __aeabi_uidiv ; 0x8004534
        0x080042e2:    21c0        .!      MOVS     r1,#0xc0
        0x080042e4:    5070        pP      STR      r0,[r6,r1]
        0x080042e6:    68f0        .h      LDR      r0,[r6,#0xc]
        0x080042e8:    43b8        .C      BICS     r0,r0,r7
        0x080042ea:    60f0        .`      STR      r0,[r6,#0xc]
        0x080042ec:    b001        ..      ADD      sp,sp,#4
        0x080042ee:    bdf0        ..      POP      {r4-r7,pc}
    uart_data_width_set
        0x080042f0:    2203        ."      MOVS     r2,#3
        0x080042f2:    4011        .@      ANDS     r1,r1,r2
        0x080042f4:    0080        ..      LSLS     r0,r0,#2
        0x080042f6:    4b53        SK      LDR      r3,[pc,#332] ; [0x8004444] = 0x8004940
        0x080042f8:    5818        .X      LDR      r0,[r3,r0]
        0x080042fa:    68c3        .h      LDR      r3,[r0,#0xc]
        0x080042fc:    4393        .C      BICS     r3,r3,r2
        0x080042fe:    1859        Y.      ADDS     r1,r3,r1
        0x08004300:    60c1        .`      STR      r1,[r0,#0xc]
        0x08004302:    4770        pG      BX       lr
    uart_fifo_init
        0x08004304:    0080        ..      LSLS     r0,r0,#2
        0x08004306:    4a4f        OJ      LDR      r2,[pc,#316] ; [0x8004444] = 0x8004940
        0x08004308:    5810        .X      LDR      r0,[r2,r0]
        0x0800430a:    7809        .x      LDRB     r1,[r1,#0]
        0x0800430c:    2201        ."      MOVS     r2,#1
        0x0800430e:    400a        .@      ANDS     r2,r2,r1
        0x08004310:    00c9        ..      LSLS     r1,r1,#3
        0x08004312:    1889        ..      ADDS     r1,r1,r2
        0x08004314:    22f1        ."      MOVS     r2,#0xf1
        0x08004316:    400a        .@      ANDS     r2,r2,r1
        0x08004318:    6082        .`      STR      r2,[r0,#8]
        0x0800431a:    4770        pG      BX       lr
    uart_get_dr_addr
        0x0800431c:    0080        ..      LSLS     r0,r0,#2
        0x0800431e:    4949        II      LDR      r1,[pc,#292] ; [0x8004444] = 0x8004940
        0x08004320:    5808        .X      LDR      r0,[r1,r0]
        0x08004322:    4770        pG      BX       lr
    uart_isr
        0x08004324:    b510        ..      PUSH     {r4,lr}
        0x08004326:    b082        ..      SUB      sp,sp,#8
        0x08004328:    0081        ..      LSLS     r1,r0,#2
        0x0800432a:    4a46        FJ      LDR      r2,[pc,#280] ; [0x8004444] = 0x8004940
        0x0800432c:    5852        RX      LDR      r2,[r2,r1]
        0x0800432e:    6894        .h      LDR      r4,[r2,#8]
        0x08004330:    2100        .!      MOVS     r1,#0
        0x08004332:    9101        ..      STR      r1,[sp,#4]
        0x08004334:    230f        .#      MOVS     r3,#0xf
        0x08004336:    4023        #@      ANDS     r3,r3,r4
        0x08004338:    2b0c        .+      CMP      r3,#0xc
        0x0800433a:    d82e        ..      BHI      0x800439a ; uart_isr + 118
        0x0800433c:    447b        {D      ADD      r3,r3,pc
        0x0800433e:    791b        .y      LDRB     r3,[r3,#4]
        0x08004340:    005b        [.      LSLS     r3,r3,#1
        0x08004342:    449f        .D      ADD      pc,pc,r3
    $d
        0x08004344:    2a1e2a06    .*.*    DCD    706619910
        0x08004348:    2f252a0e    .*%/    DCD    790964750
        0x0800434c:    2a2a2a2a    ****    DCD    707406378
        0x08004350:    0016        ..      DCW    22
    $t
        0x08004352:    2118        .!      MOVS     r1,#0x18
        0x08004354:    4341        AC      MULS     r1,r0,r1
        0x08004356:    4818        .H      LDR      r0,[pc,#96] ; [0x80043b8] = 0x200019fc
        0x08004358:    1840        @.      ADDS     r0,r0,r1
        0x0800435a:    6901        .i      LDR      r1,[r0,#0x10]
        0x0800435c:    2900        .)      CMP      r1,#0
        0x0800435e:    d11e        ..      BNE      0x800439e ; uart_isr + 122
        0x08004360:    e01e        ..      B        0x80043a0 ; uart_isr + 124
        0x08004362:    2118        .!      MOVS     r1,#0x18
        0x08004364:    4341        AC      MULS     r1,r0,r1
        0x08004366:    4814        .H      LDR      r0,[pc,#80] ; [0x80043b8] = 0x200019fc
        0x08004368:    1840        @.      ADDS     r0,r0,r1
        0x0800436a:    6841        Ah      LDR      r1,[r0,#4]
        0x0800436c:    2900        .)      CMP      r1,#0
        0x0800436e:    d116        ..      BNE      0x800439e ; uart_isr + 122
        0x08004370:    e016        ..      B        0x80043a0 ; uart_isr + 124
        0x08004372:    2118        .!      MOVS     r1,#0x18
        0x08004374:    4341        AC      MULS     r1,r0,r1
        0x08004376:    4810        .H      LDR      r0,[pc,#64] ; [0x80043b8] = 0x200019fc
        0x08004378:    1840        @.      ADDS     r0,r0,r1
        0x0800437a:    6881        .h      LDR      r1,[r0,#8]
        0x0800437c:    2900        .)      CMP      r1,#0
        0x0800437e:    d10e        ..      BNE      0x800439e ; uart_isr + 122
        0x08004380:    e00e        ..      B        0x80043a0 ; uart_isr + 124
        0x08004382:    2118        .!      MOVS     r1,#0x18
        0x08004384:    4341        AC      MULS     r1,r0,r1
        0x08004386:    480c        .H      LDR      r0,[pc,#48] ; [0x80043b8] = 0x200019fc
        0x08004388:    5841        AX      LDR      r1,[r0,r1]
        0x0800438a:    2900        .)      CMP      r1,#0
        0x0800438c:    d107        ..      BNE      0x800439e ; uart_isr + 122
        0x0800438e:    e007        ..      B        0x80043a0 ; uart_isr + 124
        0x08004390:    2118        .!      MOVS     r1,#0x18
        0x08004392:    4341        AC      MULS     r1,r0,r1
        0x08004394:    4808        .H      LDR      r0,[pc,#32] ; [0x80043b8] = 0x200019fc
        0x08004396:    1840        @.      ADDS     r0,r0,r1
        0x08004398:    68c1        .h      LDR      r1,[r0,#0xc]
        0x0800439a:    2900        .)      CMP      r1,#0
        0x0800439c:    d000        ..      BEQ      0x80043a0 ; uart_isr + 124
        0x0800439e:    4788        .G      BLX      r1
        0x080043a0:    b002        ..      ADD      sp,sp,#8
        0x080043a2:    bd10        ..      POP      {r4,pc}
        0x080043a4:    6fd1        .o      LDR      r1,[r2,#0x7c]
        0x080043a6:    9101        ..      STR      r1,[sp,#4]
        0x080043a8:    2118        .!      MOVS     r1,#0x18
        0x080043aa:    4341        AC      MULS     r1,r0,r1
        0x080043ac:    4802        .H      LDR      r0,[pc,#8] ; [0x80043b8] = 0x200019fc
        0x080043ae:    1840        @.      ADDS     r0,r0,r1
        0x080043b0:    6941        Ai      LDR      r1,[r0,#0x14]
        0x080043b2:    2900        .)      CMP      r1,#0
        0x080043b4:    d1f3        ..      BNE      0x800439e ; uart_isr + 122
        0x080043b6:    e7f3        ..      B        0x80043a0 ; uart_isr + 124
    $d
    __arm_cp.14_1
        0x080043b8:    200019fc    ...     DCD    536877564
    $t
    uart_parity_set
        0x080043bc:    0080        ..      LSLS     r0,r0,#2
        0x080043be:    4a21        !J      LDR      r2,[pc,#132] ; [0x8004444] = 0x8004940
        0x080043c0:    5810        .X      LDR      r0,[r2,r0]
        0x080043c2:    68c2        .h      LDR      r2,[r0,#0xc]
        0x080043c4:    2900        .)      CMP      r1,#0
        0x080043c6:    d003        ..      BEQ      0x80043d0 ; uart_parity_set + 20
        0x080043c8:    2902        .)      CMP      r1,#2
        0x080043ca:    d107        ..      BNE      0x80043dc ; uart_parity_set + 32
        0x080043cc:    2108        .!      MOVS     r1,#8
        0x080043ce:    e002        ..      B        0x80043d6 ; uart_parity_set + 26
        0x080043d0:    2108        .!      MOVS     r1,#8
        0x080043d2:    430a        .C      ORRS     r2,r2,r1
        0x080043d4:    2110        .!      MOVS     r1,#0x10
        0x080043d6:    438a        .C      BICS     r2,r2,r1
        0x080043d8:    60c2        .`      STR      r2,[r0,#0xc]
        0x080043da:    4770        pG      BX       lr
        0x080043dc:    2118        .!      MOVS     r1,#0x18
        0x080043de:    430a        .C      ORRS     r2,r2,r1
        0x080043e0:    60c2        .`      STR      r2,[r0,#0xc]
        0x080043e2:    4770        pG      BX       lr
    uart_rx_fifo_clr
        0x080043e4:    0080        ..      LSLS     r0,r0,#2
        0x080043e6:    4917        .I      LDR      r1,[pc,#92] ; [0x8004444] = 0x8004940
        0x080043e8:    5808        .X      LDR      r0,[r1,r0]
        0x080043ea:    2188        .!      MOVS     r1,#0x88
        0x080043ec:    5842        BX      LDR      r2,[r0,r1]
        0x080043ee:    2302        .#      MOVS     r3,#2
        0x080043f0:    4313        .C      ORRS     r3,r3,r2
        0x080043f2:    5043        CP      STR      r3,[r0,r1]
        0x080043f4:    4770        pG      BX       lr
        0x080043f6:    46c0        .F      MOV      r8,r8
    uart_send_byte
        0x080043f8:    0080        ..      LSLS     r0,r0,#2
        0x080043fa:    4a12        .J      LDR      r2,[pc,#72] ; [0x8004444] = 0x8004940
        0x080043fc:    5810        .X      LDR      r0,[r2,r0]
        0x080043fe:    6fc2        .o      LDR      r2,[r0,#0x7c]
        0x08004400:    0792        ..      LSLS     r2,r2,#30
        0x08004402:    d5fc        ..      BPL      0x80043fe ; uart_send_byte + 6
        0x08004404:    6001        .`      STR      r1,[r0,#0]
        0x08004406:    4608        .F      MOV      r0,r1
        0x08004408:    4770        pG      BX       lr
        0x0800440a:    46c0        .F      MOV      r8,r8
    uart_set_dma_mode
        0x0800440c:    0080        ..      LSLS     r0,r0,#2
        0x0800440e:    4a0d        .J      LDR      r2,[pc,#52] ; [0x8004444] = 0x8004940
        0x08004410:    5810        .X      LDR      r0,[r2,r0]
        0x08004412:    2294        ."      MOVS     r2,#0x94
        0x08004414:    5081        .P      STR      r1,[r0,r2]
        0x08004416:    4770        pG      BX       lr
    uart_stop_bits_set
        0x08004418:    1e4a        J.      SUBS     r2,r1,#1
        0x0800441a:    4191        .A      SBCS     r1,r1,r2
        0x0800441c:    0089        ..      LSLS     r1,r1,#2
        0x0800441e:    0080        ..      LSLS     r0,r0,#2
        0x08004420:    4a08        .J      LDR      r2,[pc,#32] ; [0x8004444] = 0x8004940
        0x08004422:    5810        .X      LDR      r0,[r2,r0]
        0x08004424:    68c2        .h      LDR      r2,[r0,#0xc]
        0x08004426:    2304        .#      MOVS     r3,#4
        0x08004428:    439a        .C      BICS     r2,r2,r3
        0x0800442a:    1851        Q.      ADDS     r1,r2,r1
        0x0800442c:    60c1        .`      STR      r1,[r0,#0xc]
        0x0800442e:    4770        pG      BX       lr
    uart_tx_fifo_clr
        0x08004430:    0080        ..      LSLS     r0,r0,#2
        0x08004432:    4904        .I      LDR      r1,[pc,#16] ; [0x8004444] = 0x8004940
        0x08004434:    5808        .X      LDR      r0,[r1,r0]
        0x08004436:    2188        .!      MOVS     r1,#0x88
        0x08004438:    5842        BX      LDR      r2,[r0,r1]
        0x0800443a:    2304        .#      MOVS     r3,#4
        0x0800443c:    4313        .C      ORRS     r3,r3,r2
        0x0800443e:    5043        CP      STR      r3,[r0,r1]
        0x08004440:    4770        pG      BX       lr
        0x08004442:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.16_0
        0x08004444:    08004940    @I..    DCD    134236480
    $t
    write_data_frame_header
        0x08004448:    b5f0        ..      PUSH     {r4-r7,lr}
        0x0800444a:    b083        ..      SUB      sp,sp,#0xc
        0x0800444c:    4604        .F      MOV      r4,r0
        0x0800444e:    2500        .%      MOVS     r5,#0
        0x08004450:    72c5        .r      STRB     r5,[r0,#0xb]
        0x08004452:    7285        .r      STRB     r5,[r0,#0xa]
        0x08004454:    7245        Er      STRB     r5,[r0,#9]
        0x08004456:    7205        .r      STRB     r5,[r0,#8]
        0x08004458:    2008        .       MOVS     r0,#8
        0x0800445a:    71e0        .q      STRB     r0,[r4,#7]
        0x0800445c:    2046        F       MOVS     r0,#0x46
        0x0800445e:    71a0        .q      STRB     r0,[r4,#6]
        0x08004460:    7165        eq      STRB     r5,[r4,#5]
        0x08004462:    203c        <       MOVS     r0,#0x3c
        0x08004464:    7120         q      STRB     r0,[r4,#4]
        0x08004466:    4606        .F      MOV      r6,r0
        0x08004468:    9002        ..      STR      r0,[sp,#8]
        0x0800446a:    207f        .       MOVS     r0,#0x7f
        0x0800446c:    7060        `p      STRB     r0,[r4,#1]
        0x0800446e:    20ff        .       MOVS     r0,#0xff
        0x08004470:    7020         p      STRB     r0,[r4,#0]
        0x08004472:    2119        .!      MOVS     r1,#0x19
        0x08004474:    74a1        .t      STRB     r1,[r4,#0x12]
        0x08004476:    7465        et      STRB     r5,[r4,#0x11]
        0x08004478:    7420         t      STRB     r0,[r4,#0x10]
        0x0800447a:    2701        .'      MOVS     r7,#1
        0x0800447c:    73e7        .s      STRB     r7,[r4,#0xf]
        0x0800447e:    2002        .       MOVS     r0,#2
        0x08004480:    73a0        .s      STRB     r0,[r4,#0xe]
        0x08004482:    7360        `s      STRB     r0,[r4,#0xd]
        0x08004484:    7327        's      STRB     r7,[r4,#0xc]
        0x08004486:    2162        b!      MOVS     r1,#0x62
        0x08004488:    70e1        .p      STRB     r1,[r4,#3]
        0x0800448a:    70a0        .p      STRB     r0,[r4,#2]
        0x0800448c:    4620         F      MOV      r0,r4
        0x0800448e:    3013        .0      ADDS     r0,r0,#0x13
        0x08004490:    2121        !!      MOVS     r1,#0x21
        0x08004492:    f7fcf88a    ....    BL       __aeabi_memclr ; 0x80005aa
        0x08004496:    203e        >       MOVS     r0,#0x3e
        0x08004498:    5425        %T      STRB     r5,[r4,r0]
        0x0800449a:    55a5        .U      STRB     r5,[r4,r6]
        0x0800449c:    203a        :       MOVS     r0,#0x3a
        0x0800449e:    5425        %T      STRB     r5,[r4,r0]
        0x080044a0:    2038        8       MOVS     r0,#0x38
        0x080044a2:    2110        .!      MOVS     r1,#0x10
        0x080044a4:    5421        !T      STRB     r1,[r4,r0]
        0x080044a6:    2040        @       MOVS     r0,#0x40
        0x080044a8:    5425        %T      STRB     r5,[r4,r0]
        0x080044aa:    2134        4!      MOVS     r1,#0x34
        0x080044ac:    20c4        .       MOVS     r0,#0xc4
        0x080044ae:    9001        ..      STR      r0,[sp,#4]
        0x080044b0:    5460        `T      STRB     r0,[r4,r1]
        0x080044b2:    4621        !F      MOV      r1,r4
        0x080044b4:    3134        41      ADDS     r1,r1,#0x34
        0x080044b6:    2227        '"      MOVS     r2,#0x27
        0x080044b8:    0193        ..      LSLS     r3,r2,#6
        0x080044ba:    0a1e        ..      LSRS     r6,r3,#8
        0x080044bc:    74ce        .t      STRB     r6,[r1,#0x13]
        0x080044be:    1d18        ..      ADDS     r0,r3,#4
        0x080044c0:    7488        .t      STRB     r0,[r1,#0x12]
        0x080044c2:    4620         F      MOV      r0,r4
        0x080044c4:    303e        >0      ADDS     r0,r0,#0x3e
        0x080044c6:    7045        Ep      STRB     r5,[r0,#1]
        0x080044c8:    4620         F      MOV      r0,r4
        0x080044ca:    303c        <0      ADDS     r0,r0,#0x3c
        0x080044cc:    7045        Ep      STRB     r5,[r0,#1]
        0x080044ce:    4620         F      MOV      r0,r4
        0x080044d0:    303a        :0      ADDS     r0,r0,#0x3a
        0x080044d2:    7047        Gp      STRB     r7,[r0,#1]
        0x080044d4:    4620         F      MOV      r0,r4
        0x080044d6:    3038        80      ADDS     r0,r0,#0x38
        0x080044d8:    7045        Ep      STRB     r5,[r0,#1]
        0x080044da:    77cd        .w      STRB     r5,[r1,#0x1f]
        0x080044dc:    778d        .w      STRB     r5,[r1,#0x1e]
        0x080044de:    774d        Mw      STRB     r5,[r1,#0x1d]
        0x080044e0:    2064        d       MOVS     r0,#0x64
        0x080044e2:    7708        .w      STRB     r0,[r1,#0x1c]
        0x080044e4:    207d        }       MOVS     r0,#0x7d
        0x080044e6:    00c0        ..      LSLS     r0,r0,#3
        0x080044e8:    0a02        ..      LSRS     r2,r0,#8
        0x080044ea:    76ca        .v      STRB     r2,[r1,#0x1b]
        0x080044ec:    7688        .v      STRB     r0,[r1,#0x1a]
        0x080044ee:    764a        Jv      STRB     r2,[r1,#0x19]
        0x080044f0:    7608        .v      STRB     r0,[r1,#0x18]
        0x080044f2:    75ce        .u      STRB     r6,[r1,#0x17]
        0x080044f4:    758b        .u      STRB     r3,[r1,#0x16]
        0x080044f6:    754d        Mu      STRB     r5,[r1,#0x15]
        0x080044f8:    750f        .u      STRB     r7,[r1,#0x14]
        0x080044fa:    2055        U       MOVS     r0,#0x55
        0x080044fc:    7448        Ht      STRB     r0,[r1,#0x11]
        0x080044fe:    20f0        .       MOVS     r0,#0xf0
        0x08004500:    7408        .t      STRB     r0,[r1,#0x10]
        0x08004502:    4620         F      MOV      r0,r4
        0x08004504:    3040        @0      ADDS     r0,r0,#0x40
        0x08004506:    70c5        .p      STRB     r5,[r0,#3]
        0x08004508:    229e        ."      MOVS     r2,#0x9e
        0x0800450a:    7082        .p      STRB     r2,[r0,#2]
        0x0800450c:    22b1        ."      MOVS     r2,#0xb1
        0x0800450e:    7042        Bp      STRB     r2,[r0,#1]
        0x08004510:    9802        ..      LDR      r0,[sp,#8]
        0x08004512:    70c8        .p      STRB     r0,[r1,#3]
        0x08004514:    9a01        ..      LDR      r2,[sp,#4]
        0x08004516:    708a        .p      STRB     r2,[r1,#2]
        0x08004518:    7048        Hp      STRB     r0,[r1,#1]
        0x0800451a:    7567        gu      STRB     r7,[r4,#0x15]
        0x0800451c:    b003        ..      ADD      sp,sp,#0xc
        0x0800451e:    bdf0        ..      POP      {r4-r7,pc}
    xtal_freq_get
        0x08004520:    4802        .H      LDR      r0,[pc,#8] ; [0x800452c] = 0x20001a4d
        0x08004522:    7800        .x      LDRB     r0,[r0,#0]
        0x08004524:    0080        ..      LSLS     r0,r0,#2
        0x08004526:    4902        .I      LDR      r1,[pc,#8] ; [0x8004530] = 0x8004928
        0x08004528:    5808        .X      LDR      r0,[r1,r0]
        0x0800452a:    4770        pG      BX       lr
    $d
    __arm_cp.3_0
        0x0800452c:    20001a4d    M..     DCD    536877645
    __arm_cp.3_1
        0x08004530:    08004928    (I..    DCD    134236456
    $t
    .text_divfast
    __aeabi_uidiv
        0x08004534:    0843        C.      LSRS     r3,r0,#1
        0x08004536:    428b        .B      CMP      r3,r1
        0x08004538:    d31a        ..      BCC      0x8004570 ; __aeabi_uidiv + 60
        0x0800453a:    2200        ."      MOVS     r2,#0
        0x0800453c:    0903        ..      LSRS     r3,r0,#4
        0x0800453e:    428b        .B      CMP      r3,r1
        0x08004540:    d379        y.      BCC      0x8004636 ; __aeabi_idiv + 190
        0x08004542:    0a03        ..      LSRS     r3,r0,#8
        0x08004544:    428b        .B      CMP      r3,r1
        0x08004546:    d35e        ^.      BCC      0x8004606 ; __aeabi_idiv + 142
        0x08004548:    0b03        ..      LSRS     r3,r0,#12
        0x0800454a:    428b        .B      CMP      r3,r1
        0x0800454c:    d342        B.      BCC      0x80045d4 ; __aeabi_idiv + 92
        0x0800454e:    0c03        ..      LSRS     r3,r0,#16
        0x08004550:    428b        .B      CMP      r3,r1
        0x08004552:    d327        '.      BCC      0x80045a4 ; __aeabi_idiv + 44
        0x08004554:    0209        ..      LSLS     r1,r1,#8
        0x08004556:    22ff        ."      MOVS     r2,#0xff
        0x08004558:    ba12        ..      REV      r2,r2
        0x0800455a:    0c03        ..      LSRS     r3,r0,#16
        0x0800455c:    428b        .B      CMP      r3,r1
        0x0800455e:    d302        ..      BCC      0x8004566 ; __aeabi_uidiv + 50
        0x08004560:    1212        ..      ASRS     r2,r2,#8
        0x08004562:    0209        ..      LSLS     r1,r1,#8
        0x08004564:    d003        ..      BEQ      0x800456e ; __aeabi_uidiv + 58
        0x08004566:    0b03        ..      LSRS     r3,r0,#12
        0x08004568:    428b        .B      CMP      r3,r1
        0x0800456a:    d333        3.      BCC      0x80045d4 ; __aeabi_idiv + 92
        0x0800456c:    e01a        ..      B        0x80045a4 ; __aeabi_idiv + 44
        0x0800456e:    e0d3        ..      B        0x8004718 ; __aeabi_idiv + 416
        0x08004570:    1a41        A.      SUBS     r1,r0,r1
        0x08004572:    4180        .A      SBCS     r0,r0,r0
        0x08004574:    1c40        @.      ADDS     r0,r0,#1
        0x08004576:    4770        pG      BX       lr
    __aeabi_idiv
        0x08004578:    4603        .F      MOV      r3,r0
        0x0800457a:    430b        .C      ORRS     r3,r3,r1
        0x0800457c:    d471        q.      BMI      0x8004662 ; __aeabi_idiv + 234
        0x0800457e:    0843        C.      LSRS     r3,r0,#1
        0x08004580:    428b        .B      CMP      r3,r1
        0x08004582:    d3f5        ..      BCC      0x8004570 ; __aeabi_uidiv + 60
        0x08004584:    2200        ."      MOVS     r2,#0
        0x08004586:    0903        ..      LSRS     r3,r0,#4
        0x08004588:    428b        .B      CMP      r3,r1
        0x0800458a:    d354        T.      BCC      0x8004636 ; __aeabi_idiv + 190
        0x0800458c:    0a03        ..      LSRS     r3,r0,#8
        0x0800458e:    428b        .B      CMP      r3,r1
        0x08004590:    d339        9.      BCC      0x8004606 ; __aeabi_idiv + 142
        0x08004592:    0b03        ..      LSRS     r3,r0,#12
        0x08004594:    428b        .B      CMP      r3,r1
        0x08004596:    d31d        ..      BCC      0x80045d4 ; __aeabi_idiv + 92
        0x08004598:    0c03        ..      LSRS     r3,r0,#16
        0x0800459a:    428b        .B      CMP      r3,r1
        0x0800459c:    d302        ..      BCC      0x80045a4 ; __aeabi_idiv + 44
        0x0800459e:    4694        .F      MOV      r12,r2
        0x080045a0:    e06e        n.      B        0x8004680 ; __aeabi_idiv + 264
        0x080045a2:    0a09        ..      LSRS     r1,r1,#8
        0x080045a4:    0bc3        ..      LSRS     r3,r0,#15
        0x080045a6:    428b        .B      CMP      r3,r1
        0x080045a8:    d301        ..      BCC      0x80045ae ; __aeabi_idiv + 54
        0x080045aa:    03cb        ..      LSLS     r3,r1,#15
        0x080045ac:    1ac0        ..      SUBS     r0,r0,r3
        0x080045ae:    4152        RA      ADCS     r2,r2,r2
        0x080045b0:    0b83        ..      LSRS     r3,r0,#14
        0x080045b2:    428b        .B      CMP      r3,r1
        0x080045b4:    d301        ..      BCC      0x80045ba ; __aeabi_idiv + 66
        0x080045b6:    038b        ..      LSLS     r3,r1,#14
        0x080045b8:    1ac0        ..      SUBS     r0,r0,r3
        0x080045ba:    4152        RA      ADCS     r2,r2,r2
        0x080045bc:    0b43        C.      LSRS     r3,r0,#13
        0x080045be:    428b        .B      CMP      r3,r1
        0x080045c0:    d301        ..      BCC      0x80045c6 ; __aeabi_idiv + 78
        0x080045c2:    034b        K.      LSLS     r3,r1,#13
        0x080045c4:    1ac0        ..      SUBS     r0,r0,r3
        0x080045c6:    4152        RA      ADCS     r2,r2,r2
        0x080045c8:    0b03        ..      LSRS     r3,r0,#12
        0x080045ca:    428b        .B      CMP      r3,r1
        0x080045cc:    d301        ..      BCC      0x80045d2 ; __aeabi_idiv + 90
        0x080045ce:    030b        ..      LSLS     r3,r1,#12
        0x080045d0:    1ac0        ..      SUBS     r0,r0,r3
        0x080045d2:    4152        RA      ADCS     r2,r2,r2
        0x080045d4:    0ac3        ..      LSRS     r3,r0,#11
        0x080045d6:    428b        .B      CMP      r3,r1
        0x080045d8:    d301        ..      BCC      0x80045de ; __aeabi_idiv + 102
        0x080045da:    02cb        ..      LSLS     r3,r1,#11
        0x080045dc:    1ac0        ..      SUBS     r0,r0,r3
        0x080045de:    4152        RA      ADCS     r2,r2,r2
        0x080045e0:    0a83        ..      LSRS     r3,r0,#10
        0x080045e2:    428b        .B      CMP      r3,r1
        0x080045e4:    d301        ..      BCC      0x80045ea ; __aeabi_idiv + 114
        0x080045e6:    028b        ..      LSLS     r3,r1,#10
        0x080045e8:    1ac0        ..      SUBS     r0,r0,r3
        0x080045ea:    4152        RA      ADCS     r2,r2,r2
        0x080045ec:    0a43        C.      LSRS     r3,r0,#9
        0x080045ee:    428b        .B      CMP      r3,r1
        0x080045f0:    d301        ..      BCC      0x80045f6 ; __aeabi_idiv + 126
        0x080045f2:    024b        K.      LSLS     r3,r1,#9
        0x080045f4:    1ac0        ..      SUBS     r0,r0,r3
        0x080045f6:    4152        RA      ADCS     r2,r2,r2
        0x080045f8:    0a03        ..      LSRS     r3,r0,#8
        0x080045fa:    428b        .B      CMP      r3,r1
        0x080045fc:    d301        ..      BCC      0x8004602 ; __aeabi_idiv + 138
        0x080045fe:    020b        ..      LSLS     r3,r1,#8
        0x08004600:    1ac0        ..      SUBS     r0,r0,r3
        0x08004602:    4152        RA      ADCS     r2,r2,r2
        0x08004604:    d2cd        ..      BCS      0x80045a2 ; __aeabi_idiv + 42
        0x08004606:    09c3        ..      LSRS     r3,r0,#7
        0x08004608:    428b        .B      CMP      r3,r1
        0x0800460a:    d301        ..      BCC      0x8004610 ; __aeabi_idiv + 152
        0x0800460c:    01cb        ..      LSLS     r3,r1,#7
        0x0800460e:    1ac0        ..      SUBS     r0,r0,r3
        0x08004610:    4152        RA      ADCS     r2,r2,r2
        0x08004612:    0983        ..      LSRS     r3,r0,#6
        0x08004614:    428b        .B      CMP      r3,r1
        0x08004616:    d301        ..      BCC      0x800461c ; __aeabi_idiv + 164
        0x08004618:    018b        ..      LSLS     r3,r1,#6
        0x0800461a:    1ac0        ..      SUBS     r0,r0,r3
        0x0800461c:    4152        RA      ADCS     r2,r2,r2
        0x0800461e:    0943        C.      LSRS     r3,r0,#5
        0x08004620:    428b        .B      CMP      r3,r1
        0x08004622:    d301        ..      BCC      0x8004628 ; __aeabi_idiv + 176
        0x08004624:    014b        K.      LSLS     r3,r1,#5
        0x08004626:    1ac0        ..      SUBS     r0,r0,r3
        0x08004628:    4152        RA      ADCS     r2,r2,r2
        0x0800462a:    0903        ..      LSRS     r3,r0,#4
        0x0800462c:    428b        .B      CMP      r3,r1
        0x0800462e:    d301        ..      BCC      0x8004634 ; __aeabi_idiv + 188
        0x08004630:    010b        ..      LSLS     r3,r1,#4
        0x08004632:    1ac0        ..      SUBS     r0,r0,r3
        0x08004634:    4152        RA      ADCS     r2,r2,r2
        0x08004636:    08c3        ..      LSRS     r3,r0,#3
        0x08004638:    428b        .B      CMP      r3,r1
        0x0800463a:    d301        ..      BCC      0x8004640 ; __aeabi_idiv + 200
        0x0800463c:    00cb        ..      LSLS     r3,r1,#3
        0x0800463e:    1ac0        ..      SUBS     r0,r0,r3
        0x08004640:    4152        RA      ADCS     r2,r2,r2
        0x08004642:    0883        ..      LSRS     r3,r0,#2
        0x08004644:    428b        .B      CMP      r3,r1
        0x08004646:    d301        ..      BCC      0x800464c ; __aeabi_idiv + 212
        0x08004648:    008b        ..      LSLS     r3,r1,#2
        0x0800464a:    1ac0        ..      SUBS     r0,r0,r3
        0x0800464c:    4152        RA      ADCS     r2,r2,r2
        0x0800464e:    0843        C.      LSRS     r3,r0,#1
        0x08004650:    428b        .B      CMP      r3,r1
        0x08004652:    d301        ..      BCC      0x8004658 ; __aeabi_idiv + 224
        0x08004654:    004b        K.      LSLS     r3,r1,#1
        0x08004656:    1ac0        ..      SUBS     r0,r0,r3
        0x08004658:    4152        RA      ADCS     r2,r2,r2
        0x0800465a:    1a41        A.      SUBS     r1,r0,r1
        0x0800465c:    4152        RA      ADCS     r2,r2,r2
        0x0800465e:    0010        ..      MOVS     r0,r2
        0x08004660:    4770        pG      BX       lr
        0x08004662:    0fca        ..      LSRS     r2,r1,#31
        0x08004664:    d000        ..      BEQ      0x8004668 ; __aeabi_idiv + 240
        0x08004666:    4249        IB      RSBS     r1,r1,#0
        0x08004668:    1003        ..      ASRS     r3,r0,#32
        0x0800466a:    d300        ..      BCC      0x800466e ; __aeabi_idiv + 246
        0x0800466c:    4240        @B      RSBS     r0,r0,#0
        0x0800466e:    4053        S@      EORS     r3,r3,r2
        0x08004670:    2200        ."      MOVS     r2,#0
        0x08004672:    469c        .F      MOV      r12,r3
        0x08004674:    0903        ..      LSRS     r3,r0,#4
        0x08004676:    428b        .B      CMP      r3,r1
        0x08004678:    d32d        -.      BCC      0x80046d6 ; __aeabi_idiv + 350
        0x0800467a:    0a03        ..      LSRS     r3,r0,#8
        0x0800467c:    428b        .B      CMP      r3,r1
        0x0800467e:    d312        ..      BCC      0x80046a6 ; __aeabi_idiv + 302
        0x08004680:    0189        ..      LSLS     r1,r1,#6
        0x08004682:    22fc        ."      MOVS     r2,#0xfc
        0x08004684:    ba12        ..      REV      r2,r2
        0x08004686:    0a03        ..      LSRS     r3,r0,#8
        0x08004688:    428b        .B      CMP      r3,r1
        0x0800468a:    d30c        ..      BCC      0x80046a6 ; __aeabi_idiv + 302
        0x0800468c:    0189        ..      LSLS     r1,r1,#6
        0x0800468e:    1192        ..      ASRS     r2,r2,#6
        0x08004690:    428b        .B      CMP      r3,r1
        0x08004692:    d308        ..      BCC      0x80046a6 ; __aeabi_idiv + 302
        0x08004694:    0189        ..      LSLS     r1,r1,#6
        0x08004696:    1192        ..      ASRS     r2,r2,#6
        0x08004698:    428b        .B      CMP      r3,r1
        0x0800469a:    d304        ..      BCC      0x80046a6 ; __aeabi_idiv + 302
        0x0800469c:    0189        ..      LSLS     r1,r1,#6
        0x0800469e:    d037        7.      BEQ      0x8004710 ; __aeabi_idiv + 408
        0x080046a0:    1192        ..      ASRS     r2,r2,#6
        0x080046a2:    e000        ..      B        0x80046a6 ; __aeabi_idiv + 302
        0x080046a4:    0989        ..      LSRS     r1,r1,#6
        0x080046a6:    09c3        ..      LSRS     r3,r0,#7
        0x080046a8:    428b        .B      CMP      r3,r1
        0x080046aa:    d301        ..      BCC      0x80046b0 ; __aeabi_idiv + 312
        0x080046ac:    01cb        ..      LSLS     r3,r1,#7
        0x080046ae:    1ac0        ..      SUBS     r0,r0,r3
        0x080046b0:    4152        RA      ADCS     r2,r2,r2
        0x080046b2:    0983        ..      LSRS     r3,r0,#6
        0x080046b4:    428b        .B      CMP      r3,r1
        0x080046b6:    d301        ..      BCC      0x80046bc ; __aeabi_idiv + 324
        0x080046b8:    018b        ..      LSLS     r3,r1,#6
        0x080046ba:    1ac0        ..      SUBS     r0,r0,r3
        0x080046bc:    4152        RA      ADCS     r2,r2,r2
        0x080046be:    0943        C.      LSRS     r3,r0,#5
        0x080046c0:    428b        .B      CMP      r3,r1
        0x080046c2:    d301        ..      BCC      0x80046c8 ; __aeabi_idiv + 336
        0x080046c4:    014b        K.      LSLS     r3,r1,#5
        0x080046c6:    1ac0        ..      SUBS     r0,r0,r3
        0x080046c8:    4152        RA      ADCS     r2,r2,r2
        0x080046ca:    0903        ..      LSRS     r3,r0,#4
        0x080046cc:    428b        .B      CMP      r3,r1
        0x080046ce:    d301        ..      BCC      0x80046d4 ; __aeabi_idiv + 348
        0x080046d0:    010b        ..      LSLS     r3,r1,#4
        0x080046d2:    1ac0        ..      SUBS     r0,r0,r3
        0x080046d4:    4152        RA      ADCS     r2,r2,r2
        0x080046d6:    08c3        ..      LSRS     r3,r0,#3
        0x080046d8:    428b        .B      CMP      r3,r1
        0x080046da:    d301        ..      BCC      0x80046e0 ; __aeabi_idiv + 360
        0x080046dc:    00cb        ..      LSLS     r3,r1,#3
        0x080046de:    1ac0        ..      SUBS     r0,r0,r3
        0x080046e0:    4152        RA      ADCS     r2,r2,r2
        0x080046e2:    0883        ..      LSRS     r3,r0,#2
        0x080046e4:    428b        .B      CMP      r3,r1
        0x080046e6:    d301        ..      BCC      0x80046ec ; __aeabi_idiv + 372
        0x080046e8:    008b        ..      LSLS     r3,r1,#2
        0x080046ea:    1ac0        ..      SUBS     r0,r0,r3
        0x080046ec:    4152        RA      ADCS     r2,r2,r2
        0x080046ee:    d2d9        ..      BCS      0x80046a4 ; __aeabi_idiv + 300
        0x080046f0:    0843        C.      LSRS     r3,r0,#1
        0x080046f2:    428b        .B      CMP      r3,r1
        0x080046f4:    d301        ..      BCC      0x80046fa ; __aeabi_idiv + 386
        0x080046f6:    004b        K.      LSLS     r3,r1,#1
        0x080046f8:    1ac0        ..      SUBS     r0,r0,r3
        0x080046fa:    4152        RA      ADCS     r2,r2,r2
        0x080046fc:    1a41        A.      SUBS     r1,r0,r1
        0x080046fe:    d200        ..      BCS      0x8004702 ; __aeabi_idiv + 394
        0x08004700:    4601        .F      MOV      r1,r0
        0x08004702:    4152        RA      ADCS     r2,r2,r2
        0x08004704:    4610        .F      MOV      r0,r2
        0x08004706:    4663        cF      MOV      r3,r12
        0x08004708:    105b        [.      ASRS     r3,r3,#1
        0x0800470a:    d300        ..      BCC      0x800470e ; __aeabi_idiv + 406
        0x0800470c:    4240        @B      RSBS     r0,r0,#0
        0x0800470e:    4770        pG      BX       lr
        0x08004710:    4663        cF      MOV      r3,r12
        0x08004712:    105b        [.      ASRS     r3,r3,#1
        0x08004714:    d300        ..      BCC      0x8004718 ; __aeabi_idiv + 416
        0x08004716:    4240        @B      RSBS     r0,r0,#0
        0x08004718:    b501        ..      PUSH     {r0,lr}
        0x0800471a:    2100        .!      MOVS     r1,#0
        0x0800471c:    4200        .B      TST      r0,r0
        0x0800471e:    d001        ..      BEQ      0x8004724 ; __aeabi_idiv + 428
        0x08004720:    43c9        .C      MVNS     r1,r1
        0x08004722:    4608        .F      MOV      r0,r1
        0x08004724:    46c0        .F      MOV      r8,r8
        0x08004726:    46c0        .F      MOV      r8,r8
        0x08004728:    bd02        ..      POP      {r1,pc}
        0x0800472a:    0000        ..      MOVS     r0,r0
    $Ven$TT$L$$critical_section_start
        0x0800472c:    b403        ..      PUSH     {r0,r1}
        0x0800472e:    4801        .H      LDR      r0,[pc,#4] ; [0x8004734] = 0x20001071
        0x08004730:    9001        ..      STR      r0,[sp,#4]
        0x08004732:    bd01        ..      POP      {r0,pc}
    $d
        0x08004734:    20001071    q..     DCD    536875121
    $t
    $Ven$TT$L$$critical_section_end
        0x08004738:    b403        ..      PUSH     {r0,r1}
        0x0800473a:    4801        .H      LDR      r0,[pc,#4] ; [0x8004740] = 0x20001095
        0x0800473c:    9001        ..      STR      r0,[sp,#4]
        0x0800473e:    bd01        ..      POP      {r0,pc}
    $d
        0x08004740:    20001095    ...     DCD    536875157
    $t
    $Ven$TT$L$$spi_flash_init
        0x08004744:    b403        ..      PUSH     {r0,r1}
        0x08004746:    4801        .H      LDR      r0,[pc,#4] ; [0x800474c] = 0x20001451
        0x08004748:    9001        ..      STR      r0,[sp,#4]
        0x0800474a:    bd01        ..      POP      {r0,pc}
    $d
        0x0800474c:    20001451    Q..     DCD    536876113
    $t
    $Ven$TT$L$$radar_drv_get_uuid
        0x08004750:    b403        ..      PUSH     {r0,r1}
        0x08004752:    4801        .H      LDR      r0,[pc,#4] ; [0x8004758] = 0x20001415
        0x08004754:    9001        ..      STR      r0,[sp,#4]
        0x08004756:    bd01        ..      POP      {r0,pc}
    $d
        0x08004758:    20001415    ...     DCD    536876053
    $d.realdata
        0x0800475c:    40010000    ...@    DCD    1073807360
        0x08004760:    40010008    ...@    DCD    1073807368
        0x08004764:    4001000c    ...@    DCD    1073807372
        0x08004768:    02070100    ....    DCD    34013440
        0x0800476c:    00040207    ....    DCD    262663
        0x08004770:    00000000    ....    DCD    0
        0x08004774:    00000000    ....    DCD    0
        0x08004778:    00000000    ....    DCD    0
        0x0800477c:    00000000    ....    DCD    0
        0x08004780:    00000000    ....    DCD    0
        0x08004784:    00000000    ....    DCD    0
        0x08004788:    00000000    ....    DCD    0
        0x0800478c:    00000000    ....    DCD    0
        0x08004790:    00000000    ....    DCD    0
        0x08004794:    00000000    ....    DCD    0
        0x08004798:    00000000    ....    DCD    0
        0x0800479c:    00000000    ....    DCD    0
        0x080047a0:    00000000    ....    DCD    0
        0x080047a4:    00000000    ....    DCD    0
        0x080047a8:    00000000    ....    DCD    0
        0x080047ac:    00000000    ....    DCD    0
        0x080047b0:    00000000    ....    DCD    0
        0x080047b4:    00000000    ....    DCD    0
        0x080047b8:    00000000    ....    DCD    0
        0x080047bc:    00000000    ....    DCD    0
        0x080047c0:    00000000    ....    DCD    0
        0x080047c4:    00000000    ....    DCD    0
        0x080047c8:    00000000    ....    DCD    0
        0x080047cc:    00000000    ....    DCD    0
        0x080047d0:    00000000    ....    DCD    0
        0x080047d4:    00000000    ....    DCD    0
        0x080047d8:    00000000    ....    DCD    0
        0x080047dc:    00000000    ....    DCD    0
        0x080047e0:    00000000    ....    DCD    0
        0x080047e4:    00000000    ....    DCD    0
        0x080047e8:    00000000    ....    DCD    0
        0x080047ec:    00000000    ....    DCD    0
        0x080047f0:    00000000    ....    DCD    0
        0x080047f4:    00000000    ....    DCD    0
        0x080047f8:    00000000    ....    DCD    0
        0x080047fc:    00000000    ....    DCD    0
        0x08004800:    00000000    ....    DCD    0
        0x08004804:    00000000    ....    DCD    0
        0x08004808:    00000000    ....    DCD    0
        0x0800480c:    00000000    ....    DCD    0
        0x08004810:    00000000    ....    DCD    0
        0x08004814:    00000000    ....    DCD    0
        0x08004818:    00005dc8    .]..    DCD    24008
        0x0800481c:    00000010    ....    DCD    16
        0x08004820:    00000001    ....    DCD    1
        0x08004824:    0000006c    l...    DCD    108
        0x08004828:    00000873    s...    DCD    2163
        0x0800482c:    000003d2    ....    DCD    978
        0x08004830:    00000000    ....    DCD    0
        0x08004834:    00000000    ....    DCD    0
        0x08004838:    00000000    ....    DCD    0
        0x0800483c:    00000000    ....    DCD    0
        0x08004840:    00000001    ....    DCD    1
        0x08004844:    00000002    ....    DCD    2
        0x08004848:    00000000    ....    DCD    0
        0x0800484c:    00000000    ....    DCD    0
        0x08004850:    00000000    ....    DCD    0
        0x08004854:    00000000    ....    DCD    0
        0x08004858:    00000000    ....    DCD    0
        0x0800485c:    00000000    ....    DCD    0
        0x08004860:    00000000    ....    DCD    0
        0x08004864:    00000000    ....    DCD    0
        0x08004868:    00000000    ....    DCD    0
        0x0800486c:    00000000    ....    DCD    0
        0x08004870:    00000000    ....    DCD    0
        0x08004874:    00000000    ....    DCD    0
        0x08004878:    00000000    ....    DCD    0
        0x0800487c:    00000000    ....    DCD    0
        0x08004880:    02020707    ....    DCD    33687303
        0x08004884:    00000001    ....    DCD    1
        0x08004888:    00000064    d...    DCD    100
        0x0800488c:    00000000    ....    DCD    0
        0x08004890:    00000000    ....    DCD    0
        0x08004894:    00000000    ....    DCD    0
        0x08004898:    00000000    ....    DCD    0
        0x0800489c:    00000000    ....    DCD    0
        0x080048a0:    00000000    ....    DCD    0
        0x080048a4:    00000000    ....    DCD    0
        0x080048a8:    00000000    ....    DCD    0
        0x080048ac:    00000000    ....    DCD    0
        0x080048b0:    00000000    ....    DCD    0
        0x080048b4:    00000000    ....    DCD    0
        0x080048b8:    00000000    ....    DCD    0
        0x080048bc:    00000000    ....    DCD    0
        0x080048c0:    00000000    ....    DCD    0
        0x080048c4:    00000000    ....    DCD    0
        0x080048c8:    00000000    ....    DCD    0
        0x080048cc:    00000000    ....    DCD    0
        0x080048d0:    00000000    ....    DCD    0
        0x080048d4:    00000000    ....    DCD    0
        0x080048d8:    00000000    ....    DCD    0
        0x080048dc:    00000000    ....    DCD    0
        0x080048e0:    00000000    ....    DCD    0
        0x080048e4:    00000000    ....    DCD    0
        0x080048e8:    00000000    ....    DCD    0
        0x080048ec:    00000000    ....    DCD    0
        0x080048f0:    00000001    ....    DCD    1
        0x080048f4:    00000001    ....    DCD    1
        0x080048f8:    00000001    ....    DCD    1
        0x080048fc:    00000000    ....    DCD    0
        0x08004900:    00000001    ....    DCD    1
        0x08004904:    01000001    ....    DCD    16777217
        0x08004908:    00002303    .#..    DCD    8963
        0x0800490c:    00000000    ....    DCD    0
        0x08004910:    00000000    ....    DCD    0
    GtRangeWin
        0x08004914:    00000101    ....    DCD    257
        0x08004918:    40011000    ...@    DCD    1073811456
    GtVelocWin
        0x0800491c:    00000301    ....    DCD    769
        0x08004920:    40011200    ...@    DCD    1073811968
    M_CHANNEL_BIT_SHIFT
        0x08004924:    08040201    ....    DCD    134480385
    m_xtal_freq
        0x08004928:    01e84800    .H..    DCD    32000000
        0x0800492c:    018cba80    ....    DCD    26000000
    stg_trim
        0x08004930:    00101f08    ....    DCD    1056520
        0x08004934:    00030006    ....    DCD    196614
    CHANNEL_OFFSET_TAB
        0x08004938:    00580000    ..X.    DCD    5767168
        0x0800493c:    010800b0    ....    DCD    17301680
    m_uart_hwd
        0x08004940:    40006000    .`.@    DCD    1073766400
        0x08004944:    40007000    .p.@    DCD    1073770496
        0x08004948:    40008000    ...@    DCD    1073774592
        0x0800494c:    445f5349    IS_D    DCD    1147097929
        0x08004950:    415f414d    MA_A    DCD    1096761677
        0x08004954:    5f524444    DDR_    DCD    1599226948
        0x08004958:    5f434e49    INC_    DCD    1598246473
        0x0800495c:    45505954    TYPE    DCD    1162893652
        0x08004960:    6d646828    (hdm    DCD    1835296808
        0x08004964:    693e2d61    a->i    DCD    1765682529
        0x08004968:    2e74696e    nit.    DCD    779381102
        0x0800496c:    746e6f63    cont    DCD    1953394531
        0x08004970:    2e6c6f72    rol.    DCD    778858354
        0x08004974:    5f637273    src_    DCD    1600352883
        0x08004978:    72646461    addr    DCD    1919181921
        0x0800497c:    636e695f    _inc    DCD    1668180319
        0x08004980:    53490029    ).IS    DCD    1397293097
        0x08004984:    414d445f    _DMA    DCD    1095582815
        0x08004988:    4444415f    _ADD    DCD    1145323871
        0x0800498c:    4e495f52    R_IN    DCD    1313431378
        0x08004990:    59545f43    C_TY    DCD    1498701635
        0x08004994:    68284550    PE(h    DCD    1747469648
        0x08004998:    2d616d64    dma-    DCD    761359716
        0x0800499c:    696e693e    >ini    DCD    1768843582
        0x080049a0:    6f632e74    t.co    DCD    1868770932
        0x080049a4:    6f72746e    ntro    DCD    1869771886
        0x080049a8:    73642e6c    l.ds    DCD    1935945324
        0x080049ac:    64615f74    t_ad    DCD    1684103028
        0x080049b0:    695f7264    dr_i    DCD    1767862884
        0x080049b4:    0029636e    nc).    DCD    2712430
        0x080049b8:    445f5349    IS_D    DCD    1147097929
        0x080049bc:    545f414d    MA_T    DCD    1415528781
        0x080049c0:    49575f52    R_WI    DCD    1230462802
        0x080049c4:    28485444    DTH(    DCD    675828804
        0x080049c8:    616d6468    hdma    DCD    1634559080
        0x080049cc:    6e693e2d    ->in    DCD    1852390957
        0x080049d0:    632e7469    it.c    DCD    1663988841
        0x080049d4:    72746e6f    ontr    DCD    1920233071
        0x080049d8:    732e6c6f    ol.s    DCD    1932422255
        0x080049dc:    745f6372    rc_t    DCD    1952408434
        0x080049e0:    69775f72    r_wi    DCD    1769430898
        0x080049e4:    29687464    dth)    DCD    694711396
        0x080049e8:    5f534900    .IS_    DCD    1599293696
        0x080049ec:    5f414d44    DMA_    DCD    1598115140
        0x080049f0:    575f5254    TR_W    DCD    1465864788
        0x080049f4:    48544449    IDTH    DCD    1213482057
        0x080049f8:    6d646828    (hdm    DCD    1835296808
        0x080049fc:    693e2d61    a->i    DCD    1765682529
        0x08004a00:    2e74696e    nit.    DCD    779381102
        0x08004a04:    746e6f63    cont    DCD    1953394531
        0x08004a08:    2e6c6f72    rol.    DCD    778858354
        0x08004a0c:    5f747364    dst_    DCD    1601467236
        0x08004a10:    775f7274    tr_w    DCD    2002743924
        0x08004a14:    68746469    idth    DCD    1752458345
        0x08004a18:    53490029    ).IS    DCD    1397293097
        0x08004a1c:    414d445f    _DMA    DCD    1095582815
        0x08004a20:    4352535f    _SRC    DCD    1129468767
        0x08004a24:    5441475f    _GAT    DCD    1413564255
        0x08004a28:    5f524548    HER_    DCD    1599227208
        0x08004a2c:    45544e49    INTE    DCD    1163152969
        0x08004a30:    4c415652    RVAL    DCD    1279350354
        0x08004a34:    6d646828    (hdm    DCD    1835296808
        0x08004a38:    693e2d61    a->i    DCD    1765682529
        0x08004a3c:    2e74696e    nit.    DCD    779381102
        0x08004a40:    5f637273    src_    DCD    1600352883
        0x08004a44:    68746167    gath    DCD    1752457575
        0x08004a48:    695f7265    er_i    DCD    1767862885
        0x08004a4c:    7265746e    nter    DCD    1919251566
        0x08004a50:    296c6176    val)    DCD    694968694
        0x08004a54:    5f534900    .IS_    DCD    1599293696
        0x08004a58:    5f414d44    DMA_    DCD    1598115140
        0x08004a5c:    5f545344    DST_    DCD    1599361860
        0x08004a60:    54414353    SCAT    DCD    1413563219
        0x08004a64:    5f524554    TER_    DCD    1599227220
        0x08004a68:    45544e49    INTE    DCD    1163152969
        0x08004a6c:    4c415652    RVAL    DCD    1279350354
        0x08004a70:    6d646828    (hdm    DCD    1835296808
        0x08004a74:    693e2d61    a->i    DCD    1765682529
        0x08004a78:    2e74696e    nit.    DCD    779381102
        0x08004a7c:    5f747364    dst_    DCD    1601467236
        0x08004a80:    74616373    scat    DCD    1952539507
        0x08004a84:    5f726574    ter_    DCD    1601332596
        0x08004a88:    65746e69    inte    DCD    1702129257
        0x08004a8c:    6c617672    rval    DCD    1818326642
        0x08004a90:    53490029    ).IS    DCD    1397293097
        0x08004a94:    414d445f    _DMA    DCD    1095582815
        0x08004a98:    4352535f    _SRC    DCD    1129468767
        0x08004a9c:    5441475f    _GAT    DCD    1413564255
        0x08004aa0:    5f524548    HER_    DCD    1599227208
        0x08004aa4:    28544e43    CNT(    DCD    676613699
        0x08004aa8:    616d6468    hdma    DCD    1634559080
        0x08004aac:    6e693e2d    ->in    DCD    1852390957
        0x08004ab0:    732e7469    it.s    DCD    1932424297
        0x08004ab4:    675f6372    rc_g    DCD    1734304626
        0x08004ab8:    65687461    athe    DCD    1701344353
        0x08004abc:    6e635f72    r_cn    DCD    1852006258
        0x08004ac0:    49002974    t).I    DCD    1224747380
        0x08004ac4:    4d445f53    S_DM    DCD    1296326483
        0x08004ac8:    53445f41    A_DS    DCD    1396989761
        0x08004acc:    43535f54    T_SC    DCD    1129537364
        0x08004ad0:    45545441    ATTE    DCD    1163154497
        0x08004ad4:    4e435f52    R_CN    DCD    1313038162
        0x08004ad8:    64682854    T(hd    DCD    1684547668
        0x08004adc:    3e2d616d    ma->    DCD    1043161453
        0x08004ae0:    74696e69    init    DCD    1953066601
        0x08004ae4:    7473642e    .dst    DCD    1953719342
        0x08004ae8:    6163735f    _sca    DCD    1633907551
        0x08004aec:    72657474    tter    DCD    1919251572
        0x08004af0:    746e635f    _cnt    DCD    1953391455
        0x08004af4:    61680029    ).ha    DCD    1634205737
        0x08004af8:    6d645f6c    l_dm    DCD    1835294572
        0x08004afc:    6e695f61    a_in    DCD    1852399457
        0x08004b00:    00007469    it..    DCD    29801
    Region$$Table$$Base
        0x08004b04:    08004b58    XK..    DCD    134237016
        0x08004b08:    20001000    ...     DCD    536875008
        0x08004b0c:    000005a4    ....    DCD    1444
        0x08004b10:    0800021c    ....    DCD    134218268
        0x08004b14:    080050fc    .P..    DCD    134238460
        0x08004b18:    200015a4    ...     DCD    536876452
        0x08004b1c:    0000006c    l...    DCD    108
        0x08004b20:    0800021c    ....    DCD    134218268
        0x08004b24:    08005180    .Q..    DCD    134238592
        0x08004b28:    20010000    ...     DCD    536936448
        0x08004b2c:    00002000    . ..    DCD    8192
        0x08004b30:    08000728    (...    DCD    134219560
        0x08004b34:    080051c4    .Q..    DCD    134238660
        0x08004b38:    40011000    ...@    DCD    1073811456
        0x08004b3c:    00000220     ...    DCD    544
        0x08004b40:    0800021c    ....    DCD    134218268
        0x08004b44:    08005168    hQ..    DCD    134238568
        0x08004b48:    20001610    ...     DCD    536876560
        0x08004b4c:    000004b0    ....    DCD    1200
        0x08004b50:    0800023c    <...    DCD    134218300
    Region$$Table$$Limit

** Section #2 'ARM_LIB_STACK' (SHT_NOBITS) [SHF_ALLOC + SHF_WRITE]
    Size   : 4096 bytes (alignment 8)
    Address: 0x20000000


** Section #3 'RW_RAM' (SHT_PROGBITS) [SHF_ALLOC + SHF_EXECINSTR]
    Size   : 1444 bytes (alignment 8)
    Address: 0x20001000

    $t
    adc_rfft_half_isr
        0x20001000:    b580        ..      PUSH     {r7,lr}
        0x20001002:    f000fac3    ....    BL       $Ven$TT$L$$radar_tx_pa_off ; 0x2000158c
        0x20001006:    f000fac7    ....    BL       $Ven$TT$L$$radar_rf_pwr_off ; 0x20001598
        0x2000100a:    4802        .H      LDR      r0,[pc,#8] ; [0x20001014] = 0x20001914
        0x2000100c:    6801        .h      LDR      r1,[r0,#0]
        0x2000100e:    1c49        I.      ADDS     r1,r1,#1
        0x20001010:    6001        .`      STR      r1,[r0,#0]
        0x20001012:    bd80        ..      POP      {r7,pc}
    $d
    __arm_cp.0_0
        0x20001014:    20001914    ...     DCD    536877332
    $t
    adc_rfft_end_isr
        0x20001018:    b580        ..      PUSH     {r7,lr}
        0x2000101a:    f000fab7    ....    BL       $Ven$TT$L$$radar_tx_pa_off ; 0x2000158c
        0x2000101e:    f000fabb    ....    BL       $Ven$TT$L$$radar_rf_pwr_off ; 0x20001598
        0x20001022:    4802        .H      LDR      r0,[pc,#8] ; [0x2000102c] = 0x20001914
        0x20001024:    6801        .h      LDR      r1,[r0,#0]
        0x20001026:    1c49        I.      ADDS     r1,r1,#1
        0x20001028:    6001        .`      STR      r1,[r0,#0]
        0x2000102a:    bd80        ..      POP      {r7,pc}
    $d
    __arm_cp.1_0
        0x2000102c:    20001914    ...     DCD    536877332
    $t
    rangeFftIsr
        0x20001030:    b580        ..      PUSH     {r7,lr}
        0x20001032:    f000faab    ....    BL       $Ven$TT$L$$radar_tx_pa_off ; 0x2000158c
        0x20001036:    f000faaf    ....    BL       $Ven$TT$L$$radar_rf_pwr_off ; 0x20001598
        0x2000103a:    4802        .H      LDR      r0,[pc,#8] ; [0x20001044] = 0x20001914
        0x2000103c:    6801        .h      LDR      r1,[r0,#0]
        0x2000103e:    1c49        I.      ADDS     r1,r1,#1
        0x20001040:    6001        .`      STR      r1,[r0,#0]
        0x20001042:    bd80        ..      POP      {r7,pc}
    $d
    __arm_cp.2_0
        0x20001044:    20001914    ...     DCD    536877332
    $t
    velocFftIsr
        0x20001048:    4802        .H      LDR      r0,[pc,#8] ; [0x20001054] = 0x20001914
        0x2000104a:    6801        .h      LDR      r1,[r0,#0]
        0x2000104c:    1c49        I.      ADDS     r1,r1,#1
        0x2000104e:    6001        .`      STR      r1,[r0,#0]
        0x20001050:    4770        pG      BX       lr
        0x20001052:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.3_0
        0x20001054:    20001914    ...     DCD    536877332
    $t
    GetTickCount
        0x20001058:    4804        .H      LDR      r0,[pc,#16] ; [0x2000106c] = 0x20001ab8
        0x2000105a:    6800        .h      LDR      r0,[r0,#0]
        0x2000105c:    4770        pG      BX       lr
        0x2000105e:    46c0        .F      MOV      r8,r8
    SysTick_Handler
        0x20001060:    4802        .H      LDR      r0,[pc,#8] ; [0x2000106c] = 0x20001ab8
        0x20001062:    6801        .h      LDR      r1,[r0,#0]
        0x20001064:    1c49        I.      ADDS     r1,r1,#1
        0x20001066:    6001        .`      STR      r1,[r0,#0]
        0x20001068:    4770        pG      BX       lr
        0x2000106a:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.3_0
        0x2000106c:    20001ab8    ...     DCD    536877752
    $t
    critical_section_start
        0x20001070:    4806        .H      LDR      r0,[pc,#24] ; [0x2000108c] = 0x200018d0
        0x20001072:    6801        .h      LDR      r1,[r0,#0]
        0x20001074:    2900        .)      CMP      r1,#0
        0x20001076:    d104        ..      BNE      0x20001082 ; critical_section_start + 18
        0x20001078:    f3ef8110    ....    MRS      r1,PRIMASK
        0x2000107c:    b672        r.      CPSID    i
        0x2000107e:    4a04        .J      LDR      r2,[pc,#16] ; [0x20001090] = 0x200018d4
        0x20001080:    6011        .`      STR      r1,[r2,#0]
        0x20001082:    6801        .h      LDR      r1,[r0,#0]
        0x20001084:    1c49        I.      ADDS     r1,r1,#1
        0x20001086:    6001        .`      STR      r1,[r0,#0]
        0x20001088:    4770        pG      BX       lr
        0x2000108a:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.0_0
        0x2000108c:    200018d0    ...     DCD    536877264
    __arm_cp.0_1
        0x20001090:    200018d4    ...     DCD    536877268
    $t
    critical_section_end
        0x20001094:    4805        .H      LDR      r0,[pc,#20] ; [0x200010ac] = 0x200018d0
        0x20001096:    6801        .h      LDR      r1,[r0,#0]
        0x20001098:    1e49        I.      SUBS     r1,r1,#1
        0x2000109a:    6001        .`      STR      r1,[r0,#0]
        0x2000109c:    d000        ..      BEQ      0x200010a0 ; critical_section_end + 12
        0x2000109e:    4770        pG      BX       lr
        0x200010a0:    4803        .H      LDR      r0,[pc,#12] ; [0x200010b0] = 0x200018d4
        0x200010a2:    6800        .h      LDR      r0,[r0,#0]
        0x200010a4:    f3808810    ....    MSR      PRIMASK,r0
        0x200010a8:    4770        pG      BX       lr
        0x200010aa:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.1_0
        0x200010ac:    200018d0    ...     DCD    536877264
    __arm_cp.1_1
        0x200010b0:    200018d4    ...     DCD    536877268
    $t.6
    spifls_get_flash_uid
        0x200010b4:    b510        ..      PUSH     {r4,lr}
        0x200010b6:    f7ffffdb    ....    BL       critical_section_start ; 0x20001070
        0x200010ba:    2001        .       MOVS     r0,#1
        0x200010bc:    4601        .F      MOV      r1,r0
        0x200010be:    f000f9d1    ....    BL       spifls_host_clear_fifo_data ; 0x20001464
        0x200010c2:    204b        K       MOVS     r0,#0x4b
        0x200010c4:    2100        .!      MOVS     r1,#0
        0x200010c6:    2408        .$      MOVS     r4,#8
        0x200010c8:    460a        .F      MOV      r2,r1
        0x200010ca:    4623        #F      MOV      r3,r4
        0x200010cc:    f000fa10    ....    BL       spifls_host_send_cmd ; 0x200014f0
        0x200010d0:    4803        .H      LDR      r0,[pc,#12] ; [0x200010e0] = 0x200019f0
        0x200010d2:    1d00        ..      ADDS     r0,r0,#4
        0x200010d4:    4621        !F      MOV      r1,r4
        0x200010d6:    f000f9c7    ....    BL       spifls_host_get_rx_data ; 0x20001468
        0x200010da:    f7ffffdb    ....    BL       critical_section_end ; 0x20001094
        0x200010de:    bd10        ..      POP      {r4,pc}
    $d.7
    __arm_cp.3_0
        0x200010e0:    200019f0    ...     DCD    536877552
    $t.10
    wait_wip_done
        0x200010e4:    b5f0        ..      PUSH     {r4-r7,lr}
        0x200010e6:    b081        ..      SUB      sp,sp,#4
        0x200010e8:    4604        .F      MOV      r4,r0
        0x200010ea:    2100        .!      MOVS     r1,#0
        0x200010ec:    9100        ..      STR      r1,[sp,#0]
        0x200010ee:    480c        .H      LDR      r0,[pc,#48] ; [0x20001120] = 0x20001604
        0x200010f0:    7806        .x      LDRB     r6,[r0,#0]
        0x200010f2:    2001        .       MOVS     r0,#1
        0x200010f4:    f000f9b6    ....    BL       spifls_host_clear_fifo_data ; 0x20001464
        0x200010f8:    2502        .%      MOVS     r5,#2
        0x200010fa:    4035        5@      ANDS     r5,r5,r6
        0x200010fc:    2005        .       MOVS     r0,#5
        0x200010fe:    2601        .&      MOVS     r6,#1
        0x20001100:    4621        !F      MOV      r1,r4
        0x20001102:    462a        *F      MOV      r2,r5
        0x20001104:    4633        3F      MOV      r3,r6
        0x20001106:    f000f9f3    ....    BL       spifls_host_send_cmd ; 0x200014f0
        0x2000110a:    466f        oF      MOV      r7,sp
        0x2000110c:    4638        8F      MOV      r0,r7
        0x2000110e:    4631        1F      MOV      r1,r6
        0x20001110:    f000f9aa    ....    BL       spifls_host_get_rx_data ; 0x20001468
        0x20001114:    7838        8x      LDRB     r0,[r7,#0]
        0x20001116:    07c0        ..      LSLS     r0,r0,#31
        0x20001118:    d1f0        ..      BNE      0x200010fc ; wait_wip_done + 24
        0x2000111a:    b001        ..      ADD      sp,sp,#4
        0x2000111c:    bdf0        ..      POP      {r4-r7,pc}
        0x2000111e:    46c0        .F      MOV      r8,r8
    $d.11
    __arm_cp.5_0
        0x20001120:    20001604    ...     DCD    536876548
    $t.16
    spifls_block_erase
        0x20001124:    b570        p.      PUSH     {r4-r6,lr}
        0x20001126:    4604        .F      MOV      r4,r0
        0x20001128:    f7ffffa2    ....    BL       critical_section_start ; 0x20001070
        0x2000112c:    f000f9d6    ....    BL       spifls_host_read_disable ; 0x200014dc
        0x20001130:    26ff        .&      MOVS     r6,#0xff
        0x20001132:    2500        .%      MOVS     r5,#0
        0x20001134:    4630        0F      MOV      r0,r6
        0x20001136:    4621        !F      MOV      r1,r4
        0x20001138:    462a        *F      MOV      r2,r5
        0x2000113a:    462b        +F      MOV      r3,r5
        0x2000113c:    f000f9d8    ....    BL       spifls_host_send_cmd ; 0x200014f0
        0x20001140:    0630        0.      LSLS     r0,r6,#24
        0x20001142:    4626        &F      MOV      r6,r4
        0x20001144:    4386        .C      BICS     r6,r6,r0
        0x20001146:    2006        .       MOVS     r0,#6
        0x20001148:    4631        1F      MOV      r1,r6
        0x2000114a:    462a        *F      MOV      r2,r5
        0x2000114c:    462b        +F      MOV      r3,r5
        0x2000114e:    f000f9cf    ....    BL       spifls_host_send_cmd ; 0x200014f0
        0x20001152:    20d8        .       MOVS     r0,#0xd8
        0x20001154:    4631        1F      MOV      r1,r6
        0x20001156:    462a        *F      MOV      r2,r5
        0x20001158:    462b        +F      MOV      r3,r5
        0x2000115a:    f000f9c9    ....    BL       spifls_host_send_cmd ; 0x200014f0
        0x2000115e:    4630        0F      MOV      r0,r6
        0x20001160:    f7ffffc0    ....    BL       wait_wip_done ; 0x200010e4
        0x20001164:    20a3        .       MOVS     r0,#0xa3
        0x20001166:    4621        !F      MOV      r1,r4
        0x20001168:    462a        *F      MOV      r2,r5
        0x2000116a:    462b        +F      MOV      r3,r5
        0x2000116c:    f000f9c0    ....    BL       spifls_host_send_cmd ; 0x200014f0
        0x20001170:    f000f9bc    ....    BL       spifls_host_read_enable ; 0x200014ec
        0x20001174:    f7ffff8e    ....    BL       critical_section_end ; 0x20001094
        0x20001178:    2001        .       MOVS     r0,#1
        0x2000117a:    bd70        p.      POP      {r4-r6,pc}
    spifls_sector_erase
        0x2000117c:    b570        p.      PUSH     {r4-r6,lr}
        0x2000117e:    4604        .F      MOV      r4,r0
        0x20001180:    f7ffff76    ..v.    BL       critical_section_start ; 0x20001070
        0x20001184:    f000f9aa    ....    BL       spifls_host_read_disable ; 0x200014dc
        0x20001188:    26ff        .&      MOVS     r6,#0xff
        0x2000118a:    2500        .%      MOVS     r5,#0
        0x2000118c:    4630        0F      MOV      r0,r6
        0x2000118e:    4621        !F      MOV      r1,r4
        0x20001190:    462a        *F      MOV      r2,r5
        0x20001192:    462b        +F      MOV      r3,r5
        0x20001194:    f000f9ac    ....    BL       spifls_host_send_cmd ; 0x200014f0
        0x20001198:    0630        0.      LSLS     r0,r6,#24
        0x2000119a:    4384        .C      BICS     r4,r4,r0
        0x2000119c:    2006        .       MOVS     r0,#6
        0x2000119e:    4621        !F      MOV      r1,r4
        0x200011a0:    462a        *F      MOV      r2,r5
        0x200011a2:    462b        +F      MOV      r3,r5
        0x200011a4:    f000f9a4    ....    BL       spifls_host_send_cmd ; 0x200014f0
        0x200011a8:    2020                MOVS     r0,#0x20
        0x200011aa:    4621        !F      MOV      r1,r4
        0x200011ac:    462a        *F      MOV      r2,r5
        0x200011ae:    462b        +F      MOV      r3,r5
        0x200011b0:    f000f99e    ....    BL       spifls_host_send_cmd ; 0x200014f0
        0x200011b4:    4620         F      MOV      r0,r4
        0x200011b6:    f7ffff95    ....    BL       wait_wip_done ; 0x200010e4
        0x200011ba:    f000f997    ....    BL       spifls_host_read_enable ; 0x200014ec
        0x200011be:    f7ffff69    ..i.    BL       critical_section_end ; 0x20001094
        0x200011c2:    2001        .       MOVS     r0,#1
        0x200011c4:    bd70        p.      POP      {r4-r6,pc}
    spifls_chip_erase
        0x200011c6:    2001        .       MOVS     r0,#1
        0x200011c8:    4770        pG      BX       lr
        0x200011ca:    46c0        .F      MOV      r8,r8
    spifls_write
        0x200011cc:    b5f0        ..      PUSH     {r4-r7,lr}
        0x200011ce:    b085        ..      SUB      sp,sp,#0x14
        0x200011d0:    4605        .F      MOV      r5,r0
        0x200011d2:    2001        .       MOVS     r0,#1
        0x200011d4:    2a00        .*      CMP      r2,#0
        0x200011d6:    d036        6.      BEQ      0x20001246 ; spifls_write + 122
        0x200011d8:    4607        .F      MOV      r7,r0
        0x200011da:    9203        ..      STR      r2,[sp,#0xc]
        0x200011dc:    9102        ..      STR      r1,[sp,#8]
        0x200011de:    f7ffff47    ..G.    BL       critical_section_start ; 0x20001070
        0x200011e2:    f000f97b    ..{.    BL       spifls_host_read_disable ; 0x200014dc
        0x200011e6:    20ff        .       MOVS     r0,#0xff
        0x200011e8:    9001        ..      STR      r0,[sp,#4]
        0x200011ea:    2600        .&      MOVS     r6,#0
        0x200011ec:    4629        )F      MOV      r1,r5
        0x200011ee:    4632        2F      MOV      r2,r6
        0x200011f0:    4633        3F      MOV      r3,r6
        0x200011f2:    f000f97d    ..}.    BL       spifls_host_send_cmd ; 0x200014f0
        0x200011f6:    4815        .H      LDR      r0,[pc,#84] ; [0x2000124c] = 0x20001604
        0x200011f8:    7804        .x      LDRB     r4,[r0,#0]
        0x200011fa:    4630        0F      MOV      r0,r6
        0x200011fc:    9704        ..      STR      r7,[sp,#0x10]
        0x200011fe:    4639        9F      MOV      r1,r7
        0x20001200:    f000f930    ..0.    BL       spifls_host_clear_fifo_data ; 0x20001464
        0x20001204:    2702        .'      MOVS     r7,#2
        0x20001206:    403c        <@      ANDS     r4,r4,r7
        0x20001208:    0862        b.      LSRS     r2,r4,#1
        0x2000120a:    9802        ..      LDR      r0,[sp,#8]
        0x2000120c:    9903        ..      LDR      r1,[sp,#0xc]
        0x2000120e:    f000f99f    ....    BL       spifls_host_send_tx_fifo_data ; 0x20001550
        0x20001212:    9801        ..      LDR      r0,[sp,#4]
        0x20001214:    0600        ..      LSLS     r0,r0,#24
        0x20001216:    4385        .C      BICS     r5,r5,r0
        0x20001218:    2006        .       MOVS     r0,#6
        0x2000121a:    4629        )F      MOV      r1,r5
        0x2000121c:    4632        2F      MOV      r2,r6
        0x2000121e:    4633        3F      MOV      r3,r6
        0x20001220:    f000f966    ..f.    BL       spifls_host_send_cmd ; 0x200014f0
        0x20001224:    2c00        .,      CMP      r4,#0
        0x20001226:    d000        ..      BEQ      0x2000122a ; spifls_write + 94
        0x20001228:    2732        2'      MOVS     r7,#0x32
        0x2000122a:    4638        8F      MOV      r0,r7
        0x2000122c:    4629        )F      MOV      r1,r5
        0x2000122e:    4632        2F      MOV      r2,r6
        0x20001230:    4633        3F      MOV      r3,r6
        0x20001232:    f000f95d    ..].    BL       spifls_host_send_cmd ; 0x200014f0
        0x20001236:    4628        (F      MOV      r0,r5
        0x20001238:    f7ffff54    ..T.    BL       wait_wip_done ; 0x200010e4
        0x2000123c:    f000f956    ..V.    BL       spifls_host_read_enable ; 0x200014ec
        0x20001240:    f7ffff28    ..(.    BL       critical_section_end ; 0x20001094
        0x20001244:    9804        ..      LDR      r0,[sp,#0x10]
        0x20001246:    b005        ..      ADD      sp,sp,#0x14
        0x20001248:    bdf0        ..      POP      {r4-r7,pc}
        0x2000124a:    46c0        .F      MOV      r8,r8
    $d.17
    __arm_cp.11_0
        0x2000124c:    20001604    ...     DCD    536876548
    $t.18
    spifls_read
        0x20001250:    b570        p.      PUSH     {r4-r6,lr}
        0x20001252:    4614        .F      MOV      r4,r2
        0x20001254:    460d        .F      MOV      r5,r1
        0x20001256:    4606        .F      MOV      r6,r0
        0x20001258:    f7ffff0a    ....    BL       critical_section_start ; 0x20001070
        0x2000125c:    4809        .H      LDR      r0,[pc,#36] ; [0x20001284] = 0x20001604
        0x2000125e:    7840        @x      LDRB     r0,[r0,#1]
        0x20001260:    2802        .(      CMP      r0,#2
        0x20001262:    d001        ..      BEQ      0x20001268 ; spifls_read + 24
        0x20001264:    203b        ;       MOVS     r0,#0x3b
        0x20001266:    e000        ..      B        0x2000126a ; spifls_read + 26
        0x20001268:    20eb        .       MOVS     r0,#0xeb
        0x2000126a:    b2a3        ..      UXTH     r3,r4
        0x2000126c:    2200        ."      MOVS     r2,#0
        0x2000126e:    4631        1F      MOV      r1,r6
        0x20001270:    f000f93e    ..>.    BL       spifls_host_send_cmd ; 0x200014f0
        0x20001274:    4628        (F      MOV      r0,r5
        0x20001276:    4621        !F      MOV      r1,r4
        0x20001278:    f000f8f6    ....    BL       spifls_host_get_rx_data ; 0x20001468
        0x2000127c:    f7ffff0a    ....    BL       critical_section_end ; 0x20001094
        0x20001280:    2001        .       MOVS     r0,#1
        0x20001282:    bd70        p.      POP      {r4-r6,pc}
    $d.19
    __arm_cp.12_0
        0x20001284:    20001604    ...     DCD    536876548
    $t.23
    spi_flash_erase
        0x20001288:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x2000128a:    460c        .F      MOV      r4,r1
        0x2000128c:    4605        .F      MOV      r5,r0
        0x2000128e:    42a5        .B      CMP      r5,r4
        0x20001290:    d207        ..      BCS      0x200012a2 ; spi_flash_erase + 26
        0x20001292:    4628        (F      MOV      r0,r5
        0x20001294:    f7ffff72    ..r.    BL       spifls_sector_erase ; 0x2000117c
        0x20001298:    2001        .       MOVS     r0,#1
        0x2000129a:    0300        ..      LSLS     r0,r0,#12
        0x2000129c:    182d        -.      ADDS     r5,r5,r0
        0x2000129e:    0ca8        ..      LSRS     r0,r5,#18
        0x200012a0:    d0f5        ..      BEQ      0x2000128e ; spi_flash_erase + 6
        0x200012a2:    2000        .       MOVS     r0,#0
        0x200012a4:    bdb0        ..      POP      {r4,r5,r7,pc}
    spi_flash_write
        0x200012a6:    b5f0        ..      PUSH     {r4-r7,lr}
        0x200012a8:    b087        ..      SUB      sp,sp,#0x1c
        0x200012aa:    461d        .F      MOV      r5,r3
        0x200012ac:    460f        .F      MOV      r7,r1
        0x200012ae:    4606        .F      MOV      r6,r0
        0x200012b0:    2000        .       MOVS     r0,#0
        0x200012b2:    6010        .`      STR      r0,[r2,#0]
        0x200012b4:    24ff        .$      MOVS     r4,#0xff
        0x200012b6:    4630        0F      MOV      r0,r6
        0x200012b8:    43a0        .C      BICS     r0,r0,r4
        0x200012ba:    2101        .!      MOVS     r1,#1
        0x200012bc:    020b        ..      LSLS     r3,r1,#8
        0x200012be:    2800        .(      CMP      r0,#0
        0x200012c0:    9306        ..      STR      r3,[sp,#0x18]
        0x200012c2:    d037        7.      BEQ      0x20001334 ; spi_flash_write + 142
        0x200012c4:    18c0        ..      ADDS     r0,r0,r3
        0x200012c6:    19b9        ..      ADDS     r1,r7,r6
        0x200012c8:    4281        .B      CMP      r1,r0
        0x200012ca:    d333        3.      BCC      0x20001334 ; spi_flash_write + 142
        0x200012cc:    9404        ..      STR      r4,[sp,#0x10]
        0x200012ce:    9205        ..      STR      r2,[sp,#0x14]
        0x200012d0:    1b81        ..      SUBS     r1,r0,r6
        0x200012d2:    b28c        ..      UXTH     r4,r1
        0x200012d4:    1c58        X.      ADDS     r0,r3,#1
        0x200012d6:    4284        .B      CMP      r4,r0
        0x200012d8:    d208        ..      BCS      0x200012ec ; spi_flash_write + 70
        0x200012da:    4630        0F      MOV      r0,r6
        0x200012dc:    4629        )F      MOV      r1,r5
        0x200012de:    4622        "F      MOV      r2,r4
        0x200012e0:    f7ffff74    ..t.    BL       spifls_write ; 0x200011cc
        0x200012e4:    4620         F      MOV      r0,r4
        0x200012e6:    4621        !F      MOV      r1,r4
        0x200012e8:    9c05        ..      LDR      r4,[sp,#0x14]
        0x200012ea:    e01b        ..      B        0x20001324 ; spi_flash_write + 126
        0x200012ec:    4630        0F      MOV      r0,r6
        0x200012ee:    9101        ..      STR      r1,[sp,#4]
        0x200012f0:    4629        )F      MOV      r1,r5
        0x200012f2:    9402        ..      STR      r4,[sp,#8]
        0x200012f4:    461a        .F      MOV      r2,r3
        0x200012f6:    9703        ..      STR      r7,[sp,#0xc]
        0x200012f8:    461f        .F      MOV      r7,r3
        0x200012fa:    f7ffff67    ..g.    BL       spifls_write ; 0x200011cc
        0x200012fe:    9c05        ..      LDR      r4,[sp,#0x14]
        0x20001300:    6820         h      LDR      r0,[r4,#0]
        0x20001302:    19c0        ..      ADDS     r0,r0,r7
        0x20001304:    6020         `      STR      r0,[r4,#0]
        0x20001306:    19f6        ..      ADDS     r6,r6,r7
        0x20001308:    19ed        ..      ADDS     r5,r5,r7
        0x2000130a:    9f03        ..      LDR      r7,[sp,#0xc]
        0x2000130c:    9804        ..      LDR      r0,[sp,#0x10]
        0x2000130e:    0200        ..      LSLS     r0,r0,#8
        0x20001310:    9901        ..      LDR      r1,[sp,#4]
        0x20001312:    1808        ..      ADDS     r0,r1,r0
        0x20001314:    b282        ..      UXTH     r2,r0
        0x20001316:    9204        ..      STR      r2,[sp,#0x10]
        0x20001318:    4630        0F      MOV      r0,r6
        0x2000131a:    4629        )F      MOV      r1,r5
        0x2000131c:    f7ffff56    ..V.    BL       spifls_write ; 0x200011cc
        0x20001320:    9904        ..      LDR      r1,[sp,#0x10]
        0x20001322:    9802        ..      LDR      r0,[sp,#8]
        0x20001324:    1a3f        ?.      SUBS     r7,r7,r0
        0x20001326:    6820         h      LDR      r0,[r4,#0]
        0x20001328:    1840        @.      ADDS     r0,r0,r1
        0x2000132a:    6020         `      STR      r0,[r4,#0]
        0x2000132c:    186d        m.      ADDS     r5,r5,r1
        0x2000132e:    1876        v.      ADDS     r6,r6,r1
        0x20001330:    4622        "F      MOV      r2,r4
        0x20001332:    9b06        ..      LDR      r3,[sp,#0x18]
        0x20001334:    2f00        ./      CMP      r7,#0
        0x20001336:    d01e        ..      BEQ      0x20001376 ; spi_flash_write + 208
        0x20001338:    b2f8        ..      UXTB     r0,r7
        0x2000133a:    9005        ..      STR      r0,[sp,#0x14]
        0x2000133c:    0a3c        <.      LSRS     r4,r7,#8
        0x2000133e:    d00e        ..      BEQ      0x2000135e ; spi_flash_write + 184
        0x20001340:    4630        0F      MOV      r0,r6
        0x20001342:    4629        )F      MOV      r1,r5
        0x20001344:    4617        .F      MOV      r7,r2
        0x20001346:    461a        .F      MOV      r2,r3
        0x20001348:    f7ffff40    ..@.    BL       spifls_write ; 0x200011cc
        0x2000134c:    9b06        ..      LDR      r3,[sp,#0x18]
        0x2000134e:    463a        :F      MOV      r2,r7
        0x20001350:    6838        8h      LDR      r0,[r7,#0]
        0x20001352:    18c0        ..      ADDS     r0,r0,r3
        0x20001354:    6038        8`      STR      r0,[r7,#0]
        0x20001356:    18ed        ..      ADDS     r5,r5,r3
        0x20001358:    18f6        ..      ADDS     r6,r6,r3
        0x2000135a:    1e64        d.      SUBS     r4,r4,#1
        0x2000135c:    d1f0        ..      BNE      0x20001340 ; spi_flash_write + 154
        0x2000135e:    9f05        ..      LDR      r7,[sp,#0x14]
        0x20001360:    2f00        ./      CMP      r7,#0
        0x20001362:    d008        ..      BEQ      0x20001376 ; spi_flash_write + 208
        0x20001364:    4630        0F      MOV      r0,r6
        0x20001366:    4629        )F      MOV      r1,r5
        0x20001368:    4614        .F      MOV      r4,r2
        0x2000136a:    463a        :F      MOV      r2,r7
        0x2000136c:    f7ffff2e    ....    BL       spifls_write ; 0x200011cc
        0x20001370:    6820         h      LDR      r0,[r4,#0]
        0x20001372:    19c0        ..      ADDS     r0,r0,r7
        0x20001374:    6020         `      STR      r0,[r4,#0]
        0x20001376:    2000        .       MOVS     r0,#0
        0x20001378:    b007        ..      ADD      sp,sp,#0x1c
        0x2000137a:    bdf0        ..      POP      {r4-r7,pc}
    spi_flash_ll_read
        0x2000137c:    b5f0        ..      PUSH     {r4-r7,lr}
        0x2000137e:    b085        ..      SUB      sp,sp,#0x14
        0x20001380:    4616        .F      MOV      r6,r2
        0x20001382:    4604        .F      MOV      r4,r0
        0x20001384:    b2ca        ..      UXTB     r2,r1
        0x20001386:    9104        ..      STR      r1,[sp,#0x10]
        0x20001388:    0a0d        ..      LSRS     r5,r1,#8
        0x2000138a:    2001        .       MOVS     r0,#1
        0x2000138c:    0207        ..      LSLS     r7,r0,#8
        0x2000138e:    2000        .       MOVS     r0,#0
        0x20001390:    2d00        .-      CMP      r5,#0
        0x20001392:    d015        ..      BEQ      0x200013c0 ; spi_flash_ll_read + 68
        0x20001394:    d014        ..      BEQ      0x200013c0 ; spi_flash_ll_read + 68
        0x20001396:    9202        ..      STR      r2,[sp,#8]
        0x20001398:    9603        ..      STR      r6,[sp,#0xc]
        0x2000139a:    9301        ..      STR      r3,[sp,#4]
        0x2000139c:    461e        .F      MOV      r6,r3
        0x2000139e:    4620         F      MOV      r0,r4
        0x200013a0:    4631        1F      MOV      r1,r6
        0x200013a2:    463a        :F      MOV      r2,r7
        0x200013a4:    f7ffff54    ..T.    BL       spifls_read ; 0x20001250
        0x200013a8:    19f6        ..      ADDS     r6,r6,r7
        0x200013aa:    19e4        ..      ADDS     r4,r4,r7
        0x200013ac:    1e6d        m.      SUBS     r5,r5,#1
        0x200013ae:    d1f6        ..      BNE      0x2000139e ; spi_flash_ll_read + 34
        0x200013b0:    21ff        .!      MOVS     r1,#0xff
        0x200013b2:    9d04        ..      LDR      r5,[sp,#0x10]
        0x200013b4:    4628        (F      MOV      r0,r5
        0x200013b6:    4388        .C      BICS     r0,r0,r1
        0x200013b8:    9e03        ..      LDR      r6,[sp,#0xc]
        0x200013ba:    9a02        ..      LDR      r2,[sp,#8]
        0x200013bc:    9b01        ..      LDR      r3,[sp,#4]
        0x200013be:    e000        ..      B        0x200013c2 ; spi_flash_ll_read + 70
        0x200013c0:    9d04        ..      LDR      r5,[sp,#0x10]
        0x200013c2:    2a00        .*      CMP      r2,#0
        0x200013c4:    d003        ..      BEQ      0x200013ce ; spi_flash_ll_read + 82
        0x200013c6:    1819        ..      ADDS     r1,r3,r0
        0x200013c8:    4620         F      MOV      r0,r4
        0x200013ca:    f7ffff41    ..A.    BL       spifls_read ; 0x20001250
        0x200013ce:    6035        5`      STR      r5,[r6,#0]
        0x200013d0:    2000        .       MOVS     r0,#0
        0x200013d2:    b005        ..      ADD      sp,sp,#0x14
        0x200013d4:    bdf0        ..      POP      {r4-r7,pc}
        0x200013d6:    46c0        .F      MOV      r8,r8
    spi_flash_cache_on
        0x200013d8:    4801        .H      LDR      r0,[pc,#4] ; [0x200013e0] = 0x40107000
        0x200013da:    4902        .I      LDR      r1,[pc,#8] ; [0x200013e4] = 0x3060
        0x200013dc:    6001        .`      STR      r1,[r0,#0]
        0x200013de:    4770        pG      BX       lr
    $d.27
    __arm_cp.20_0
        0x200013e0:    40107000    .p.@    DCD    1074819072
    __arm_cp.20_1
        0x200013e4:    00003060    `0..    DCD    12384
    $t.28
    spi_flash_cache_off
        0x200013e8:    4801        .H      LDR      r0,[pc,#4] ; [0x200013f0] = 0x40107000
        0x200013ea:    2100        .!      MOVS     r1,#0
        0x200013ec:    6001        .`      STR      r1,[r0,#0]
        0x200013ee:    4770        pG      BX       lr
    $d.29
    __arm_cp.21_0
        0x200013f0:    40107000    .p.@    DCD    1074819072
    $t.30
    spi_flash_deep_pd
        0x200013f4:    b580        ..      PUSH     {r7,lr}
        0x200013f6:    20b9        .       MOVS     r0,#0xb9
        0x200013f8:    2100        .!      MOVS     r1,#0
        0x200013fa:    460a        .F      MOV      r2,r1
        0x200013fc:    460b        .F      MOV      r3,r1
        0x200013fe:    f000f877    ..w.    BL       spifls_host_send_cmd ; 0x200014f0
        0x20001402:    bd80        ..      POP      {r7,pc}
    spi_flash_release_deep_pd
        0x20001404:    b580        ..      PUSH     {r7,lr}
        0x20001406:    20ab        .       MOVS     r0,#0xab
        0x20001408:    2100        .!      MOVS     r1,#0
        0x2000140a:    460a        .F      MOV      r2,r1
        0x2000140c:    460b        .F      MOV      r3,r1
        0x2000140e:    f000f86f    ..o.    BL       spifls_host_send_cmd ; 0x200014f0
        0x20001412:    bd80        ..      POP      {r7,pc}
    radar_drv_get_uuid
        0x20001414:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x20001416:    2800        .(      CMP      r0,#0
        0x20001418:    d017        ..      BEQ      0x2000144a ; radar_drv_get_uuid + 54
        0x2000141a:    4604        .F      MOV      r4,r0
        0x2000141c:    4d0b        .M      LDR      r5,[pc,#44] ; [0x2000144c] = 0x200019f0
        0x2000141e:    6868        hh      LDR      r0,[r5,#4]
        0x20001420:    68a9        .h      LDR      r1,[r5,#8]
        0x20001422:    4301        .C      ORRS     r1,r1,r0
        0x20001424:    d101        ..      BNE      0x2000142a ; radar_drv_get_uuid + 22
        0x20001426:    f7fffe45    ..E.    BL       spifls_get_flash_uid ; 0x200010b4
        0x2000142a:    6868        hh      LDR      r0,[r5,#4]
        0x2000142c:    68a9        .h      LDR      r1,[r5,#8]
        0x2000142e:    7121        !q      STRB     r1,[r4,#4]
        0x20001430:    7020         p      STRB     r0,[r4,#0]
        0x20001432:    0e0a        ..      LSRS     r2,r1,#24
        0x20001434:    71e2        .q      STRB     r2,[r4,#7]
        0x20001436:    0c0a        ..      LSRS     r2,r1,#16
        0x20001438:    71a2        .q      STRB     r2,[r4,#6]
        0x2000143a:    0a09        ..      LSRS     r1,r1,#8
        0x2000143c:    7161        aq      STRB     r1,[r4,#5]
        0x2000143e:    0e01        ..      LSRS     r1,r0,#24
        0x20001440:    70e1        .p      STRB     r1,[r4,#3]
        0x20001442:    0c01        ..      LSRS     r1,r0,#16
        0x20001444:    70a1        .p      STRB     r1,[r4,#2]
        0x20001446:    0a00        ..      LSRS     r0,r0,#8
        0x20001448:    7060        `p      STRB     r0,[r4,#1]
        0x2000144a:    bdb0        ..      POP      {r4,r5,r7,pc}
    $d.5
    __arm_cp.2_0
        0x2000144c:    200019f0    ...     DCD    536877552
    $t.20
    spi_flash_init
        0x20001450:    b580        ..      PUSH     {r7,lr}
        0x20001452:    4803        .H      LDR      r0,[pc,#12] ; [0x20001460] = 0x20001604
        0x20001454:    f000f818    ....    BL       spifls_host_init ; 0x20001488
        0x20001458:    f7fffe2c    ..,.    BL       spifls_get_flash_uid ; 0x200010b4
        0x2000145c:    2000        .       MOVS     r0,#0
        0x2000145e:    bd80        ..      POP      {r7,pc}
    $d.21
    __arm_cp.13_0
        0x20001460:    20001604    ...     DCD    536876548
    $t.11
    spifls_host_clear_fifo_data
        0x20001464:    2001        .       MOVS     r0,#1
        0x20001466:    4770        pG      BX       lr
    spifls_host_get_rx_data
        0x20001468:    b510        ..      PUSH     {r4,lr}
        0x2000146a:    2900        .)      CMP      r1,#0
        0x2000146c:    d009        ..      BEQ      0x20001482 ; spifls_host_get_rx_data + 26
        0x2000146e:    2200        ."      MOVS     r2,#0
        0x20001470:    4b1d        .K      LDR      r3,[pc,#116] ; [0x200014e8] = 0x4010800c
        0x20001472:    681c        .h      LDR      r4,[r3,#0]
        0x20001474:    0724        $.      LSLS     r4,r4,#28
        0x20001476:    d4fc        ..      BMI      0x20001472 ; spifls_host_get_rx_data + 10
        0x20001478:    685c        \h      LDR      r4,[r3,#4]
        0x2000147a:    5484        .T      STRB     r4,[r0,r2]
        0x2000147c:    1c52        R.      ADDS     r2,r2,#1
        0x2000147e:    428a        .B      CMP      r2,r1
        0x20001480:    d1f7        ..      BNE      0x20001472 ; spifls_host_get_rx_data + 10
        0x20001482:    4608        .F      MOV      r0,r1
        0x20001484:    bd10        ..      POP      {r4,pc}
        0x20001486:    46c0        .F      MOV      r8,r8
    spifls_host_init
        0x20001488:    b510        ..      PUSH     {r4,lr}
        0x2000148a:    7842        Bx      LDRB     r2,[r0,#1]
        0x2000148c:    1e93        ..      SUBS     r3,r2,#2
        0x2000148e:    4259        YB      RSBS     r1,r3,#0
        0x20001490:    4159        YA      ADCS     r1,r1,r3
        0x20001492:    2a01        .*      CMP      r2,#1
        0x20001494:    d100        ..      BNE      0x20001498 ; spifls_host_init + 16
        0x20001496:    2108        .!      MOVS     r1,#8
        0x20001498:    7802        .x      LDRB     r2,[r0,#0]
        0x2000149a:    2a02        .*      CMP      r2,#2
        0x2000149c:    d102        ..      BNE      0x200014a4 ; spifls_host_init + 28
        0x2000149e:    2201        ."      MOVS     r2,#1
        0x200014a0:    0412        ..      LSLS     r2,r2,#16
        0x200014a2:    1889        ..      ADDS     r1,r1,r2
        0x200014a4:    7882        .x      LDRB     r2,[r0,#2]
        0x200014a6:    0212        ..      LSLS     r2,r2,#8
        0x200014a8:    1889        ..      ADDS     r1,r1,r2
        0x200014aa:    78c2        .x      LDRB     r2,[r0,#3]
        0x200014ac:    0752        R.      LSLS     r2,r2,#29
        0x200014ae:    0e52        R.      LSRS     r2,r2,#25
        0x200014b0:    1889        ..      ADDS     r1,r1,r2
        0x200014b2:    7902        .y      LDRB     r2,[r0,#4]
        0x200014b4:    2a00        .*      CMP      r2,#0
        0x200014b6:    d000        ..      BEQ      0x200014ba ; spifls_host_init + 50
        0x200014b8:    3180        .1      ADDS     r1,r1,#0x80
        0x200014ba:    7982        .y      LDRB     r2,[r0,#6]
        0x200014bc:    7943        Cy      LDRB     r3,[r0,#5]
        0x200014be:    480a        .H      LDR      r0,[pc,#40] ; [0x200014e8] = 0x4010800c
        0x200014c0:    6804        .h      LDR      r4,[r0,#0]
        0x200014c2:    07e4        ..      LSLS     r4,r4,#31
        0x200014c4:    d1fc        ..      BNE      0x200014c0 ; spifls_host_init + 56
        0x200014c6:    2b00        .+      CMP      r3,#0
        0x200014c8:    d001        ..      BEQ      0x200014ce ; spifls_host_init + 70
        0x200014ca:    2304        .#      MOVS     r3,#4
        0x200014cc:    4319        .C      ORRS     r1,r1,r3
        0x200014ce:    2a00        .*      CMP      r2,#0
        0x200014d0:    d001        ..      BEQ      0x200014d6 ; spifls_host_init + 78
        0x200014d2:    2202        ."      MOVS     r2,#2
        0x200014d4:    4311        .C      ORRS     r1,r1,r2
        0x200014d6:    6081        .`      STR      r1,[r0,#8]
        0x200014d8:    2001        .       MOVS     r0,#1
        0x200014da:    bd10        ..      POP      {r4,pc}
    spifls_host_read_disable
        0x200014dc:    4802        .H      LDR      r0,[pc,#8] ; [0x200014e8] = 0x4010800c
        0x200014de:    6801        .h      LDR      r1,[r0,#0]
        0x200014e0:    0709        ..      LSLS     r1,r1,#28
        0x200014e2:    d5fc        ..      BPL      0x200014de ; spifls_host_read_disable + 2
        0x200014e4:    4770        pG      BX       lr
        0x200014e6:    46c0        .F      MOV      r8,r8
    $d.5
    __arm_cp.2_0
        0x200014e8:    4010800c    ...@    DCD    1074823180
    $t.6
    spifls_host_read_enable
        0x200014ec:    4770        pG      BX       lr
        0x200014ee:    0000        ..      MOVS     r0,r0
    spifls_host_send_cmd
        0x200014f0:    b570        p.      PUSH     {r4-r6,lr}
        0x200014f2:    4c15        .L      LDR      r4,[pc,#84] ; [0x20001548] = 0x40108000
        0x200014f4:    2b00        .+      CMP      r3,#0
        0x200014f6:    d009        ..      BEQ      0x2000150c ; spifls_host_send_cmd + 28
        0x200014f8:    68e5        .h      LDR      r5,[r4,#0xc]
        0x200014fa:    07ed        ..      LSLS     r5,r5,#31
        0x200014fc:    d1fc        ..      BNE      0x200014f8 ; spifls_host_send_cmd + 8
        0x200014fe:    6865        eh      LDR      r5,[r4,#4]
        0x20001500:    4e12        .N      LDR      r6,[pc,#72] ; [0x2000154c] = 0xfffe00ff
        0x20001502:    402e        .@      ANDS     r6,r6,r5
        0x20001504:    05db        ..      LSLS     r3,r3,#23
        0x20001506:    0bdb        ..      LSRS     r3,r3,#15
        0x20001508:    18f3        ..      ADDS     r3,r6,r3
        0x2000150a:    6063        c`      STR      r3,[r4,#4]
        0x2000150c:    2a03        .*      CMP      r2,#3
        0x2000150e:    d80e        ..      BHI      0x2000152e ; spifls_host_send_cmd + 62
        0x20001510:    0092        ..      LSLS     r2,r2,#2
        0x20001512:    a301        ..      ADR      r3,{pc}+6 ; 0x20001518
        0x20001514:    589a        .X      LDR      r2,[r3,r2]
        0x20001516:    4697        .F      MOV      pc,r2
    $d.13
        0x20001518:    20001529    )..     DCD    536876329
        0x2000151c:    20001533    3..     DCD    536876339
        0x20001520:    20001537    7..     DCD    536876343
        0x20001524:    2000152f    /..     DCD    536876335
    $t.14
        0x20001528:    0209        ..      LSLS     r1,r1,#8
        0x2000152a:    1808        ..      ADDS     r0,r1,r0
        0x2000152c:    e007        ..      B        0x2000153e ; spifls_host_send_cmd + 78
        0x2000152e:    0200        ..      LSLS     r0,r0,#8
        0x20001530:    e005        ..      B        0x2000153e ; spifls_host_send_cmd + 78
        0x20001532:    2101        .!      MOVS     r1,#1
        0x20001534:    e000        ..      B        0x20001538 ; spifls_host_send_cmd + 72
        0x20001536:    2103        .!      MOVS     r1,#3
        0x20001538:    0409        ..      LSLS     r1,r1,#16
        0x2000153a:    0200        ..      LSLS     r0,r0,#8
        0x2000153c:    1840        @.      ADDS     r0,r0,r1
        0x2000153e:    68e1        .h      LDR      r1,[r4,#0xc]
        0x20001540:    07c9        ..      LSLS     r1,r1,#31
        0x20001542:    d1fc        ..      BNE      0x2000153e ; spifls_host_send_cmd + 78
        0x20001544:    6020         `      STR      r0,[r4,#0]
        0x20001546:    bd70        p.      POP      {r4-r6,pc}
    $d.15
    __arm_cp.7_0
        0x20001548:    40108000    ...@    DCD    1074823168
    __arm_cp.7_1
        0x2000154c:    fffe00ff    ....    DCD    4294836479
    $t.7
    spifls_host_send_tx_fifo_data
        0x20001550:    b5f0        ..      PUSH     {r4-r7,lr}
        0x20001552:    4c0d        .L      LDR      r4,[pc,#52] ; [0x20001588] = 0x40108008
        0x20001554:    6863        ch      LDR      r3,[r4,#4]
        0x20001556:    07db        ..      LSLS     r3,r3,#31
        0x20001558:    d1fc        ..      BNE      0x20001554 ; spifls_host_send_tx_fifo_data + 4
        0x2000155a:    2501        .%      MOVS     r5,#1
        0x2000155c:    2900        .)      CMP      r1,#0
        0x2000155e:    462b        +F      MOV      r3,r5
        0x20001560:    d00f        ..      BEQ      0x20001582 ; spifls_host_send_tx_fifo_data + 50
        0x20001562:    462b        +F      MOV      r3,r5
        0x20001564:    7806        .x      LDRB     r6,[r0,#0]
        0x20001566:    6867        gh      LDR      r7,[r4,#4]
        0x20001568:    077f        ..      LSLS     r7,r7,#29
        0x2000156a:    d406        ..      BMI      0x2000157a ; spifls_host_send_tx_fifo_data + 42
        0x2000156c:    2a00        .*      CMP      r2,#0
        0x2000156e:    d002        ..      BEQ      0x20001576 ; spifls_host_send_tx_fifo_data + 38
        0x20001570:    2701        .'      MOVS     r7,#1
        0x20001572:    023f        ?.      LSLS     r7,r7,#8
        0x20001574:    19f6        ..      ADDS     r6,r6,r7
        0x20001576:    6026        &`      STR      r6,[r4,#0]
        0x20001578:    e000        ..      B        0x2000157c ; spifls_host_send_tx_fifo_data + 44
        0x2000157a:    2300        .#      MOVS     r3,#0
        0x2000157c:    1c40        @.      ADDS     r0,r0,#1
        0x2000157e:    1e49        I.      SUBS     r1,r1,#1
        0x20001580:    d1f0        ..      BNE      0x20001564 ; spifls_host_send_tx_fifo_data + 20
        0x20001582:    402b        +@      ANDS     r3,r3,r5
        0x20001584:    4618        .F      MOV      r0,r3
        0x20001586:    bdf0        ..      POP      {r4-r7,pc}
    $d.8
    __arm_cp.4_0
        0x20001588:    40108008    ...@    DCD    1074823176
    $t
    $Ven$TT$L$$radar_tx_pa_off
        0x2000158c:    b403        ..      PUSH     {r0,r1}
        0x2000158e:    4801        .H      LDR      r0,[pc,#4] ; [0x20001594] = 0x8004079
        0x20001590:    9001        ..      STR      r0,[sp,#4]
        0x20001592:    bd01        ..      POP      {r0,pc}
    $d
        0x20001594:    08004079    y@..    DCD    134234233
    $t
    $Ven$TT$L$$radar_rf_pwr_off
        0x20001598:    b403        ..      PUSH     {r0,r1}
        0x2000159a:    4801        .H      LDR      r0,[pc,#4] ; [0x200015a0] = 0x8003cb9
        0x2000159c:    9001        ..      STR      r0,[sp,#4]
        0x2000159e:    bd01        ..      POP      {r0,pc}
    $d
        0x200015a0:    08003cb9    .<..    DCD    134233273

** Section #4 'RW_RAM' (SHT_PROGBITS) [SHF_ALLOC + SHF_WRITE]
    Size   : 108 bytes (alignment 4)
    Address: 0x200015a4


** Section #5 'RW_RAM' (SHT_NOBITS) [SHF_ALLOC + SHF_WRITE]
    Size   : 1200 bytes (alignment 8)
    Address: 0x20001610


** Section #6 'ARM_LIB_HEAP' (SHT_NOBITS) [SHF_ALLOC + SHF_WRITE]
    Size   : 4096 bytes (alignment 8)
    Address: 0x2000f000


** Section #7 'RADAR_RAM' (SHT_PROGBITS) [SHF_ALLOC + SHF_WRITE]
    Size   : 68 bytes (alignment 32)
    Address: 0x20010000


** Section #8 'FFT_WIN_RAM' (SHT_PROGBITS) [SHF_ALLOC + SHF_WRITE]
    Size   : 544 bytes (alignment 32)
    Address: 0x40011000


** Section #9 '.debug_abbrev' (SHT_PROGBITS)
    Size   : 14708 bytes


** Section #10 '.debug_frame' (SHT_PROGBITS)
    Size   : 13852 bytes


** Section #11 '.debug_info' (SHT_PROGBITS)
    Size   : 92799 bytes


** Section #12 '.debug_line' (SHT_PROGBITS)
    Size   : 47417 bytes


** Section #13 '.debug_loc' (SHT_PROGBITS)
    Size   : 51262 bytes


** Section #14 '.debug_ranges' (SHT_PROGBITS)
    Size   : 6680 bytes


** Section #15 '.debug_str' (SHT_PROGBITS)
    Size   : 79004 bytes


** Section #16 '.symtab' (SHT_SYMTAB)
    Size   : 19440 bytes (alignment 4)
    String table #17 '.strtab'
    Last local symbol no. 830


** Section #17 '.strtab' (SHT_STRTAB)
    Size   : 13356 bytes


** Section #18 '.note' (SHT_NOTE)
    Size   : 48 bytes (alignment 4)


** Section #19 '.comment' (SHT_PROGBITS)
    Size   : 1708 bytes


** Section #20 '.shstrtab' (SHT_STRTAB)
    Size   : 196 bytes


