
========================================================================

** ELF Header Information

    File Name: E:\Designed\Airtouching\AT2410\at2410_sdk_v0.6.1_beta_20260320\examples\dpu\rawdata\rawdata_base\mdk\out\rawdata_base.axf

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

    Program header offset: 350108 (0x0005579c)
    Section header offset: 350140 (0x000557bc)

    Section header string table index: 19

========================================================================

** Program header #0 (PT_LOAD) [PF_X + PF_W + PF_R + PF_ARM_ENTRY]
    Size : 45328 bytes (19684 bytes in file)
    Virtual address: 0x08000100 (Alignment 32)


========================================================================

** Section #1 'ER_IROM1' (SHT_PROGBITS) [SHF_ALLOC + SHF_EXECINSTR]
    Size   : 18000 bytes (alignment 4)
    Address: 0x08000100

    $d.realdata
    RESET
    __Vectors
        0x08000100:    20001ac0    ...     DCD    536877760
        0x08000104:    080002d9    ....    DCD    134218457
        0x08000108:    08000947    G...    DCD    134220103
        0x0800010c:    080002e5    ....    DCD    134218469
        0x08000110:    00000000    ....    DCD    0
        0x08000114:    00000000    ....    DCD    0
        0x08000118:    00000000    ....    DCD    0
        0x0800011c:    00000000    ....    DCD    0
        0x08000120:    00000000    ....    DCD    0
        0x08000124:    00000000    ....    DCD    0
        0x08000128:    00000000    ....    DCD    0
        0x0800012c:    08000957    W...    DCD    134220119
        0x08000130:    00000000    ....    DCD    0
        0x08000134:    00000000    ....    DCD    0
        0x08000138:    08000949    I...    DCD    134220105
        0x0800013c:    20001065    e..     DCD    536875109
        0x08000140:    080009a1    ....    DCD    134220193
        0x08000144:    080009ab    ....    DCD    134220203
        0x08000148:    080009b5    ....    DCD    134220213
        0x0800014c:    080009bf    ....    DCD    134220223
        0x08000150:    080008df    ....    DCD    134219999
        0x08000154:    080009c9    ....    DCD    134220233
        0x08000158:    080009d3    ....    DCD    134220243
        0x0800015c:    080009dd    ....    DCD    134220253
        0x08000160:    08000953    S...    DCD    134220115
        0x08000164:    08000955    U...    DCD    134220117
        0x08000168:    08000935    5...    DCD    134220085
        0x0800016c:    0800092d    -...    DCD    134220077
        0x08000170:    080002ed    ....    DCD    134218477
        0x08000174:    080008dd    ....    DCD    134219997
        0x08000178:    0800094b    K...    DCD    134220107
        0x0800017c:    080002ed    ....    DCD    134218477
        0x08000180:    080002ed    ....    DCD    134218477
        0x08000184:    08000937    7...    DCD    134220087
        0x08000188:    080002ed    ....    DCD    134218477
        0x0800018c:    080008d5    ....    DCD    134219989
        0x08000190:    080002ed    ....    DCD    134218477
        0x08000194:    080002ed    ....    DCD    134218477
        0x08000198:    0800093f    ?...    DCD    134220095
        0x0800019c:    080002ed    ....    DCD    134218477
        0x080001a0:    080008e7    ....    DCD    134220007
        0x080001a4:    080008f1    ....    DCD    134220017
        0x080001a8:    080008fb    ....    DCD    134220027
        0x080001ac:    08000905    ....    DCD    134220037
        0x080001b0:    0800090f    ....    DCD    134220047
        0x080001b4:    08000919    ....    DCD    134220057
        0x080001b8:    08000923    #...    DCD    134220067
        0x080001bc:    080008d3    ....    DCD    134219987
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
        0x08000214:    000044fc    .D..    DCD    17660
        0x08000218:    0000453c    <E..    DCD    17724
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
        0x08000268:    f000fac9    ....    BL       _printf_string ; 0x80007fe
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
        0x08000286:    f002fcd9    ....    BL       main ; 0x8002c3c
        0x0800028a:    f000fafd    ....    BL       exit ; 0x8000888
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
        0x0800029c:    f000fbd2    ....    BL       _sys_exit ; 0x8000a44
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
        0x080002da:    4808        .H      LDR      r0,[pc,#32] ; [0x80002fc] = 0x8000959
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
        0x080002fc:    08000959    Y...    DCD    134220121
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
        0x0800034a:    f000fa5d    ..].    BL       _printf_char_file ; 0x8000808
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
        0x0800045a:    f000f9e9    ....    BL       __rt_udiv10 ; 0x8000830
        0x0800045e:    3130        01      ADDS     r1,r1,#0x30
        0x08000460:    5539        9U      STRB     r1,[r7,r4]
        0x08000462:    1c64        d.      ADDS     r4,r4,#1
        0x08000464:    2800        .(      CMP      r0,#0
        0x08000466:    d1f8        ..      BNE      0x800045a ; _printf_int_dec + 62
        0x08000468:    462b        +F      MOV      r3,r5
        0x0800046a:    4632        2F      MOV      r2,r6
        0x0800046c:    4621        !F      MOV      r1,r4
        0x0800046e:    9800        ..      LDR      r0,[sp,#0]
        0x08000470:    f000f95a    ..Z.    BL       _printf_int_common ; 0x8000728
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
        0x0800048e:    f001fc31    ..1.    BL       fputc ; 0x8001cf4
        0x08000492:    1c40        @.      ADDS     r0,r0,#1
        0x08000494:    d008        ..      BEQ      0x80004a8 ; puts + 32
        0x08000496:    7820         x      LDRB     r0,[r4,#0]
        0x08000498:    4905        .I      LDR      r1,[pc,#20] ; [0x80004b0] = 0x2000180c
        0x0800049a:    1c64        d.      ADDS     r4,r4,#1
        0x0800049c:    2800        .(      CMP      r0,#0
        0x0800049e:    d1f6        ..      BNE      0x800048e ; puts + 6
        0x080004a0:    200a        .       MOVS     r0,#0xa
        0x080004a2:    f001fc27    ..'.    BL       fputc ; 0x8001cf4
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
        0x080005b2:    0000        ..      MOVS     r0,r0
    .text
    __aeabi_uidiv
    __aeabi_uidivmod
        0x080005b4:    2200        ."      MOVS     r2,#0
        0x080005b6:    0903        ..      LSRS     r3,r0,#4
        0x080005b8:    428b        .B      CMP      r3,r1
        0x080005ba:    d32c        ,.      BCC      0x8000616 ; __aeabi_idiv + 78
        0x080005bc:    0a03        ..      LSRS     r3,r0,#8
        0x080005be:    428b        .B      CMP      r3,r1
        0x080005c0:    d311        ..      BCC      0x80005e6 ; __aeabi_idiv + 30
        0x080005c2:    2300        .#      MOVS     r3,#0
        0x080005c4:    469c        .F      MOV      r12,r3
        0x080005c6:    e04e        N.      B        0x8000666 ; __aeabi_idiv + 158
    __aeabi_idiv
    __aeabi_idivmod
        0x080005c8:    4603        .F      MOV      r3,r0
        0x080005ca:    430b        .C      ORRS     r3,r3,r1
        0x080005cc:    d43c        <.      BMI      0x8000648 ; __aeabi_idiv + 128
        0x080005ce:    2200        ."      MOVS     r2,#0
        0x080005d0:    0843        C.      LSRS     r3,r0,#1
        0x080005d2:    428b        .B      CMP      r3,r1
        0x080005d4:    d331        1.      BCC      0x800063a ; __aeabi_idiv + 114
        0x080005d6:    0903        ..      LSRS     r3,r0,#4
        0x080005d8:    428b        .B      CMP      r3,r1
        0x080005da:    d31c        ..      BCC      0x8000616 ; __aeabi_idiv + 78
        0x080005dc:    0a03        ..      LSRS     r3,r0,#8
        0x080005de:    428b        .B      CMP      r3,r1
        0x080005e0:    d301        ..      BCC      0x80005e6 ; __aeabi_idiv + 30
        0x080005e2:    4694        .F      MOV      r12,r2
        0x080005e4:    e03f        ?.      B        0x8000666 ; __aeabi_idiv + 158
        0x080005e6:    09c3        ..      LSRS     r3,r0,#7
        0x080005e8:    428b        .B      CMP      r3,r1
        0x080005ea:    d301        ..      BCC      0x80005f0 ; __aeabi_idiv + 40
        0x080005ec:    01cb        ..      LSLS     r3,r1,#7
        0x080005ee:    1ac0        ..      SUBS     r0,r0,r3
        0x080005f0:    4152        RA      ADCS     r2,r2,r2
        0x080005f2:    0983        ..      LSRS     r3,r0,#6
        0x080005f4:    428b        .B      CMP      r3,r1
        0x080005f6:    d301        ..      BCC      0x80005fc ; __aeabi_idiv + 52
        0x080005f8:    018b        ..      LSLS     r3,r1,#6
        0x080005fa:    1ac0        ..      SUBS     r0,r0,r3
        0x080005fc:    4152        RA      ADCS     r2,r2,r2
        0x080005fe:    0943        C.      LSRS     r3,r0,#5
        0x08000600:    428b        .B      CMP      r3,r1
        0x08000602:    d301        ..      BCC      0x8000608 ; __aeabi_idiv + 64
        0x08000604:    014b        K.      LSLS     r3,r1,#5
        0x08000606:    1ac0        ..      SUBS     r0,r0,r3
        0x08000608:    4152        RA      ADCS     r2,r2,r2
        0x0800060a:    0903        ..      LSRS     r3,r0,#4
        0x0800060c:    428b        .B      CMP      r3,r1
        0x0800060e:    d301        ..      BCC      0x8000614 ; __aeabi_idiv + 76
        0x08000610:    010b        ..      LSLS     r3,r1,#4
        0x08000612:    1ac0        ..      SUBS     r0,r0,r3
        0x08000614:    4152        RA      ADCS     r2,r2,r2
        0x08000616:    08c3        ..      LSRS     r3,r0,#3
        0x08000618:    428b        .B      CMP      r3,r1
        0x0800061a:    d301        ..      BCC      0x8000620 ; __aeabi_idiv + 88
        0x0800061c:    00cb        ..      LSLS     r3,r1,#3
        0x0800061e:    1ac0        ..      SUBS     r0,r0,r3
        0x08000620:    4152        RA      ADCS     r2,r2,r2
        0x08000622:    0883        ..      LSRS     r3,r0,#2
        0x08000624:    428b        .B      CMP      r3,r1
        0x08000626:    d301        ..      BCC      0x800062c ; __aeabi_idiv + 100
        0x08000628:    008b        ..      LSLS     r3,r1,#2
        0x0800062a:    1ac0        ..      SUBS     r0,r0,r3
        0x0800062c:    4152        RA      ADCS     r2,r2,r2
        0x0800062e:    0843        C.      LSRS     r3,r0,#1
        0x08000630:    428b        .B      CMP      r3,r1
        0x08000632:    d301        ..      BCC      0x8000638 ; __aeabi_idiv + 112
        0x08000634:    004b        K.      LSLS     r3,r1,#1
        0x08000636:    1ac0        ..      SUBS     r0,r0,r3
        0x08000638:    4152        RA      ADCS     r2,r2,r2
        0x0800063a:    1a41        A.      SUBS     r1,r0,r1
        0x0800063c:    d200        ..      BCS      0x8000640 ; __aeabi_idiv + 120
        0x0800063e:    4601        .F      MOV      r1,r0
        0x08000640:    4152        RA      ADCS     r2,r2,r2
        0x08000642:    4610        .F      MOV      r0,r2
        0x08000644:    4770        pG      BX       lr
        0x08000646:    e05d        ].      B        0x8000704 ; __aeabi_idiv + 316
        0x08000648:    0fca        ..      LSRS     r2,r1,#31
        0x0800064a:    d000        ..      BEQ      0x800064e ; __aeabi_idiv + 134
        0x0800064c:    4249        IB      RSBS     r1,r1,#0
        0x0800064e:    1003        ..      ASRS     r3,r0,#32
        0x08000650:    d300        ..      BCC      0x8000654 ; __aeabi_idiv + 140
        0x08000652:    4240        @B      RSBS     r0,r0,#0
        0x08000654:    4053        S@      EORS     r3,r3,r2
        0x08000656:    469c        .F      MOV      r12,r3
        0x08000658:    2200        ."      MOVS     r2,#0
        0x0800065a:    0903        ..      LSRS     r3,r0,#4
        0x0800065c:    428b        .B      CMP      r3,r1
        0x0800065e:    d32d        -.      BCC      0x80006bc ; __aeabi_idiv + 244
        0x08000660:    0a03        ..      LSRS     r3,r0,#8
        0x08000662:    428b        .B      CMP      r3,r1
        0x08000664:    d312        ..      BCC      0x800068c ; __aeabi_idiv + 196
        0x08000666:    0189        ..      LSLS     r1,r1,#6
        0x08000668:    22fc        ."      MOVS     r2,#0xfc
        0x0800066a:    ba12        ..      REV      r2,r2
        0x0800066c:    0a03        ..      LSRS     r3,r0,#8
        0x0800066e:    428b        .B      CMP      r3,r1
        0x08000670:    d30c        ..      BCC      0x800068c ; __aeabi_idiv + 196
        0x08000672:    0189        ..      LSLS     r1,r1,#6
        0x08000674:    1192        ..      ASRS     r2,r2,#6
        0x08000676:    428b        .B      CMP      r3,r1
        0x08000678:    d308        ..      BCC      0x800068c ; __aeabi_idiv + 196
        0x0800067a:    0189        ..      LSLS     r1,r1,#6
        0x0800067c:    1192        ..      ASRS     r2,r2,#6
        0x0800067e:    428b        .B      CMP      r3,r1
        0x08000680:    d304        ..      BCC      0x800068c ; __aeabi_idiv + 196
        0x08000682:    0189        ..      LSLS     r1,r1,#6
        0x08000684:    d03a        :.      BEQ      0x80006fc ; __aeabi_idiv + 308
        0x08000686:    1192        ..      ASRS     r2,r2,#6
        0x08000688:    e000        ..      B        0x800068c ; __aeabi_idiv + 196
        0x0800068a:    0989        ..      LSRS     r1,r1,#6
        0x0800068c:    09c3        ..      LSRS     r3,r0,#7
        0x0800068e:    428b        .B      CMP      r3,r1
        0x08000690:    d301        ..      BCC      0x8000696 ; __aeabi_idiv + 206
        0x08000692:    01cb        ..      LSLS     r3,r1,#7
        0x08000694:    1ac0        ..      SUBS     r0,r0,r3
        0x08000696:    4152        RA      ADCS     r2,r2,r2
        0x08000698:    0983        ..      LSRS     r3,r0,#6
        0x0800069a:    428b        .B      CMP      r3,r1
        0x0800069c:    d301        ..      BCC      0x80006a2 ; __aeabi_idiv + 218
        0x0800069e:    018b        ..      LSLS     r3,r1,#6
        0x080006a0:    1ac0        ..      SUBS     r0,r0,r3
        0x080006a2:    4152        RA      ADCS     r2,r2,r2
        0x080006a4:    0943        C.      LSRS     r3,r0,#5
        0x080006a6:    428b        .B      CMP      r3,r1
        0x080006a8:    d301        ..      BCC      0x80006ae ; __aeabi_idiv + 230
        0x080006aa:    014b        K.      LSLS     r3,r1,#5
        0x080006ac:    1ac0        ..      SUBS     r0,r0,r3
        0x080006ae:    4152        RA      ADCS     r2,r2,r2
        0x080006b0:    0903        ..      LSRS     r3,r0,#4
        0x080006b2:    428b        .B      CMP      r3,r1
        0x080006b4:    d301        ..      BCC      0x80006ba ; __aeabi_idiv + 242
        0x080006b6:    010b        ..      LSLS     r3,r1,#4
        0x080006b8:    1ac0        ..      SUBS     r0,r0,r3
        0x080006ba:    4152        RA      ADCS     r2,r2,r2
        0x080006bc:    08c3        ..      LSRS     r3,r0,#3
        0x080006be:    428b        .B      CMP      r3,r1
        0x080006c0:    d301        ..      BCC      0x80006c6 ; __aeabi_idiv + 254
        0x080006c2:    00cb        ..      LSLS     r3,r1,#3
        0x080006c4:    1ac0        ..      SUBS     r0,r0,r3
        0x080006c6:    4152        RA      ADCS     r2,r2,r2
        0x080006c8:    0883        ..      LSRS     r3,r0,#2
        0x080006ca:    428b        .B      CMP      r3,r1
        0x080006cc:    d301        ..      BCC      0x80006d2 ; __aeabi_idiv + 266
        0x080006ce:    008b        ..      LSLS     r3,r1,#2
        0x080006d0:    1ac0        ..      SUBS     r0,r0,r3
        0x080006d2:    4152        RA      ADCS     r2,r2,r2
        0x080006d4:    d2d9        ..      BCS      0x800068a ; __aeabi_idiv + 194
        0x080006d6:    0843        C.      LSRS     r3,r0,#1
        0x080006d8:    428b        .B      CMP      r3,r1
        0x080006da:    d301        ..      BCC      0x80006e0 ; __aeabi_idiv + 280
        0x080006dc:    004b        K.      LSLS     r3,r1,#1
        0x080006de:    1ac0        ..      SUBS     r0,r0,r3
        0x080006e0:    4152        RA      ADCS     r2,r2,r2
        0x080006e2:    1a41        A.      SUBS     r1,r0,r1
        0x080006e4:    d200        ..      BCS      0x80006e8 ; __aeabi_idiv + 288
        0x080006e6:    4601        .F      MOV      r1,r0
        0x080006e8:    4152        RA      ADCS     r2,r2,r2
        0x080006ea:    4610        .F      MOV      r0,r2
        0x080006ec:    4663        cF      MOV      r3,r12
        0x080006ee:    105b        [.      ASRS     r3,r3,#1
        0x080006f0:    d301        ..      BCC      0x80006f6 ; __aeabi_idiv + 302
        0x080006f2:    4240        @B      RSBS     r0,r0,#0
        0x080006f4:    2b00        .+      CMP      r3,#0
        0x080006f6:    d500        ..      BPL      0x80006fa ; __aeabi_idiv + 306
        0x080006f8:    4249        IB      RSBS     r1,r1,#0
        0x080006fa:    4770        pG      BX       lr
        0x080006fc:    4663        cF      MOV      r3,r12
        0x080006fe:    105b        [.      ASRS     r3,r3,#1
        0x08000700:    d300        ..      BCC      0x8000704 ; __aeabi_idiv + 316
        0x08000702:    4240        @B      RSBS     r0,r0,#0
        0x08000704:    b501        ..      PUSH     {r0,lr}
        0x08000706:    4905        .I      LDR      r1,[pc,#20] ; [0x800071c] = 0x7fffffff
        0x08000708:    2800        .(      CMP      r0,#0
        0x0800070a:    dc02        ..      BGT      0x8000712 ; __aeabi_idiv + 330
        0x0800070c:    1c49        I.      ADDS     r1,r1,#1
        0x0800070e:    4008        .@      ANDS     r0,r0,r1
        0x08000710:    e000        ..      B        0x8000714 ; __aeabi_idiv + 332
        0x08000712:    4608        .F      MOV      r0,r1
        0x08000714:    46c0        .F      MOV      r8,r8
        0x08000716:    46c0        .F      MOV      r8,r8
        0x08000718:    bd02        ..      POP      {r1,pc}
        0x0800071a:    bf00        ..      NOP      
    $d
        0x0800071c:    7fffffff    ....    DCD    2147483647
    $t
    .text
    __use_two_region_memory
        0x08000720:    4770        pG      BX       lr
    __rt_heap_escrow$2region
        0x08000722:    4770        pG      BX       lr
    __rt_heap_expand$2region
        0x08000724:    4770        pG      BX       lr
    .text
    __I$use$semihosting
    __use_no_semihosting_swi
        0x08000726:    4770        pG      BX       lr
    .text
    _printf_int_common
        0x08000728:    b5ff        ..      PUSH     {r0-r7,lr}
        0x0800072a:    4604        .F      MOV      r4,r0
        0x0800072c:    460d        .F      MOV      r5,r1
        0x0800072e:    b081        ..      SUB      sp,sp,#4
        0x08000730:    3024        $0      ADDS     r0,r0,#0x24
        0x08000732:    9000        ..      STR      r0,[sp,#0]
        0x08000734:    6821        !h      LDR      r1,[r4,#0]
        0x08000736:    0688        ..      LSLS     r0,r1,#26
        0x08000738:    d504        ..      BPL      0x8000744 ; _printf_int_common + 28
        0x0800073a:    2210        ."      MOVS     r2,#0x10
        0x0800073c:    69e0        .i      LDR      r0,[r4,#0x1c]
        0x0800073e:    4391        .C      BICS     r1,r1,r2
        0x08000740:    6021        !`      STR      r1,[r4,#0]
        0x08000742:    e000        ..      B        0x8000746 ; _printf_int_common + 30
        0x08000744:    2001        .       MOVS     r0,#1
        0x08000746:    42a8        .B      CMP      r0,r5
        0x08000748:    dd01        ..      BLE      0x800074e ; _printf_int_common + 38
        0x0800074a:    1b47        G.      SUBS     r7,r0,r5
        0x0800074c:    e000        ..      B        0x8000750 ; _printf_int_common + 40
        0x0800074e:    2700        .'      MOVS     r7,#0
        0x08000750:    9804        ..      LDR      r0,[sp,#0x10]
        0x08000752:    69a1        .i      LDR      r1,[r4,#0x18]
        0x08000754:    197a        z.      ADDS     r2,r7,r5
        0x08000756:    1810        ..      ADDS     r0,r2,r0
        0x08000758:    1a08        ..      SUBS     r0,r1,r0
        0x0800075a:    61a0        .a      STR      r0,[r4,#0x18]
        0x0800075c:    7820         x      LDRB     r0,[r4,#0]
        0x0800075e:    06c0        ..      LSLS     r0,r0,#27
        0x08000760:    d402        ..      BMI      0x8000768 ; _printf_int_common + 64
        0x08000762:    4620         F      MOV      r0,r4
        0x08000764:    46c0        .F      MOV      r8,r8
        0x08000766:    46c0        .F      MOV      r8,r8
        0x08000768:    2600        .&      MOVS     r6,#0
        0x0800076a:    e008        ..      B        0x800077e ; _printf_int_common + 86
        0x0800076c:    9803        ..      LDR      r0,[sp,#0xc]
        0x0800076e:    6862        bh      LDR      r2,[r4,#4]
        0x08000770:    68a1        .h      LDR      r1,[r4,#8]
        0x08000772:    5d80        .]      LDRB     r0,[r0,r6]
        0x08000774:    4790        .G      BLX      r2
        0x08000776:    6a20         j      LDR      r0,[r4,#0x20]
        0x08000778:    1c40        @.      ADDS     r0,r0,#1
        0x0800077a:    1c76        v.      ADDS     r6,r6,#1
        0x0800077c:    6220         b      STR      r0,[r4,#0x20]
        0x0800077e:    9804        ..      LDR      r0,[sp,#0x10]
        0x08000780:    4286        .B      CMP      r6,r0
        0x08000782:    dbf3        ..      BLT      0x800076c ; _printf_int_common + 68
        0x08000784:    7820         x      LDRB     r0,[r4,#0]
        0x08000786:    06c0        ..      LSLS     r0,r0,#27
        0x08000788:    d50a        ..      BPL      0x80007a0 ; _printf_int_common + 120
        0x0800078a:    4620         F      MOV      r0,r4
        0x0800078c:    46c0        .F      MOV      r8,r8
        0x0800078e:    46c0        .F      MOV      r8,r8
        0x08000790:    e006        ..      B        0x80007a0 ; _printf_int_common + 120
        0x08000792:    6862        bh      LDR      r2,[r4,#4]
        0x08000794:    68a1        .h      LDR      r1,[r4,#8]
        0x08000796:    2030        0       MOVS     r0,#0x30
        0x08000798:    4790        .G      BLX      r2
        0x0800079a:    6a20         j      LDR      r0,[r4,#0x20]
        0x0800079c:    1c40        @.      ADDS     r0,r0,#1
        0x0800079e:    6220         b      STR      r0,[r4,#0x20]
        0x080007a0:    4638        8F      MOV      r0,r7
        0x080007a2:    1e7f        ..      SUBS     r7,r7,#1
        0x080007a4:    2800        .(      CMP      r0,#0
        0x080007a6:    dcf4        ..      BGT      0x8000792 ; _printf_int_common + 106
        0x080007a8:    e007        ..      B        0x80007ba ; _printf_int_common + 146
        0x080007aa:    9800        ..      LDR      r0,[sp,#0]
        0x080007ac:    6862        bh      LDR      r2,[r4,#4]
        0x080007ae:    68a1        .h      LDR      r1,[r4,#8]
        0x080007b0:    5d40        @]      LDRB     r0,[r0,r5]
        0x080007b2:    4790        .G      BLX      r2
        0x080007b4:    6a20         j      LDR      r0,[r4,#0x20]
        0x080007b6:    1c40        @.      ADDS     r0,r0,#1
        0x080007b8:    6220         b      STR      r0,[r4,#0x20]
        0x080007ba:    4628        (F      MOV      r0,r5
        0x080007bc:    1e6d        m.      SUBS     r5,r5,#1
        0x080007be:    2800        .(      CMP      r0,#0
        0x080007c0:    dcf3        ..      BGT      0x80007aa ; _printf_int_common + 130
        0x080007c2:    4620         F      MOV      r0,r4
        0x080007c4:    46c0        .F      MOV      r8,r8
        0x080007c6:    46c0        .F      MOV      r8,r8
        0x080007c8:    7820         x      LDRB     r0,[r4,#0]
        0x080007ca:    0600        ..      LSLS     r0,r0,#24
        0x080007cc:    d502        ..      BPL      0x80007d4 ; _printf_int_common + 172
        0x080007ce:    2002        .       MOVS     r0,#2
        0x080007d0:    b005        ..      ADD      sp,sp,#0x14
        0x080007d2:    bdf0        ..      POP      {r4-r7,pc}
        0x080007d4:    2001        .       MOVS     r0,#1
        0x080007d6:    e7fb        ..      B        0x80007d0 ; _printf_int_common + 168
    .text
    _printf_cs_common
        0x080007d8:    b510        ..      PUSH     {r4,lr}
        0x080007da:    6943        Ci      LDR      r3,[r0,#0x14]
        0x080007dc:    2b00        .+      CMP      r3,#0
        0x080007de:    d002        ..      BEQ      0x80007e6 ; _printf_cs_common + 14
        0x080007e0:    46c0        .F      MOV      r8,r8
        0x080007e2:    46c0        .F      MOV      r8,r8
        0x080007e4:    e001        ..      B        0x80007ea ; _printf_cs_common + 18
        0x080007e6:    f7fffdef    ....    BL       _printf_str ; 0x80003c8
        0x080007ea:    2001        .       MOVS     r0,#1
        0x080007ec:    bd10        ..      POP      {r4,pc}
    _printf_char
        0x080007ee:    7812        .x      LDRB     r2,[r2,#0]
        0x080007f0:    4601        .F      MOV      r1,r0
        0x080007f2:    3124        $1      ADDS     r1,r1,#0x24
        0x080007f4:    700a        .p      STRB     r2,[r1,#0]
        0x080007f6:    2200        ."      MOVS     r2,#0
        0x080007f8:    704a        Jp      STRB     r2,[r1,#1]
        0x080007fa:    2201        ."      MOVS     r2,#1
        0x080007fc:    e7ec        ..      B        _printf_cs_common ; 0x80007d8
    _printf_string
        0x080007fe:    6811        .h      LDR      r1,[r2,#0]
        0x08000800:    2200        ."      MOVS     r2,#0
        0x08000802:    43d2        .C      MVNS     r2,r2
        0x08000804:    e7e8        ..      B        _printf_cs_common ; 0x80007d8
        0x08000806:    0000        ..      MOVS     r0,r0
    .text
    _printf_char_file
        0x08000808:    4b08        .K      LDR      r3,[pc,#32] ; [0x800082c] = 0x14e3
        0x0800080a:    b570        p.      PUSH     {r4-r6,lr}
        0x0800080c:    460d        .F      MOV      r5,r1
        0x0800080e:    447b        {D      ADD      r3,r3,pc
        0x08000810:    f000f827    ..'.    BL       _printf_char_common ; 0x8000862
        0x08000814:    4604        .F      MOV      r4,r0
        0x08000816:    4628        (F      MOV      r0,r5
        0x08000818:    f001f800    ....    BL       ferror ; 0x800181c
        0x0800081c:    2800        .(      CMP      r0,#0
        0x0800081e:    d002        ..      BEQ      0x8000826 ; _printf_char_file + 30
        0x08000820:    2000        .       MOVS     r0,#0
        0x08000822:    43c0        .C      MVNS     r0,r0
        0x08000824:    bd70        p.      POP      {r4-r6,pc}
        0x08000826:    4620         F      MOV      r0,r4
        0x08000828:    bd70        p.      POP      {r4-r6,pc}
    $d
        0x0800082a:    0000        ..      DCW    0
        0x0800082c:    000014e3    ....    DCD    5347
    $t
    .text
    __rt_udiv10
        0x08000830:    4601        .F      MOV      r1,r0
        0x08000832:    0880        ..      LSRS     r0,r0,#2
        0x08000834:    1a08        ..      SUBS     r0,r1,r0
        0x08000836:    0902        ..      LSRS     r2,r0,#4
        0x08000838:    1810        ..      ADDS     r0,r2,r0
        0x0800083a:    0a02        ..      LSRS     r2,r0,#8
        0x0800083c:    1810        ..      ADDS     r0,r2,r0
        0x0800083e:    0c02        ..      LSRS     r2,r0,#16
        0x08000840:    1810        ..      ADDS     r0,r2,r0
        0x08000842:    08c0        ..      LSRS     r0,r0,#3
        0x08000844:    0082        ..      LSLS     r2,r0,#2
        0x08000846:    1812        ..      ADDS     r2,r2,r0
        0x08000848:    0052        R.      LSLS     r2,r2,#1
        0x0800084a:    1a89        ..      SUBS     r1,r1,r2
        0x0800084c:    e001        ..      B        0x8000852 ; __rt_udiv10 + 34
        0x0800084e:    1c40        @.      ADDS     r0,r0,#1
        0x08000850:    390a        .9      SUBS     r1,r1,#0xa
        0x08000852:    290a        .)      CMP      r1,#0xa
        0x08000854:    d2fb        ..      BCS      0x800084e ; __rt_udiv10 + 30
        0x08000856:    4770        pG      BX       lr
    .text
    _printf_input_char
        0x08000858:    6901        .i      LDR      r1,[r0,#0x10]
        0x0800085a:    1c4a        J.      ADDS     r2,r1,#1
        0x0800085c:    6102        .a      STR      r2,[r0,#0x10]
        0x0800085e:    7808        .x      LDRB     r0,[r1,#0]
        0x08000860:    4770        pG      BX       lr
    _printf_char_common
        0x08000862:    b500        ..      PUSH     {lr}
        0x08000864:    b08f        ..      SUB      sp,sp,#0x3c
        0x08000866:    9102        ..      STR      r1,[sp,#8]
        0x08000868:    2100        .!      MOVS     r1,#0
        0x0800086a:    9105        ..      STR      r1,[sp,#0x14]
        0x0800086c:    4905        .I      LDR      r1,[pc,#20] ; [0x8000884] = 0xffffffe5
        0x0800086e:    9301        ..      STR      r3,[sp,#4]
        0x08000870:    4479        yD      ADD      r1,r1,pc
        0x08000872:    9103        ..      STR      r1,[sp,#0xc]
        0x08000874:    4611        .F      MOV      r1,r2
        0x08000876:    9004        ..      STR      r0,[sp,#0x10]
        0x08000878:    4668        hF      MOV      r0,sp
        0x0800087a:    f7fffd6f    ..o.    BL       __printf ; 0x800035c
        0x0800087e:    b00f        ..      ADD      sp,sp,#0x3c
        0x08000880:    bd00        ..      POP      {pc}
    $d
        0x08000882:    0000        ..      DCW    0
        0x08000884:    ffffffe5    ....    DCD    4294967269
    $t
    .text
    exit
        0x08000888:    b510        ..      PUSH     {r4,lr}
        0x0800088a:    4604        .F      MOV      r4,r0
        0x0800088c:    46c0        .F      MOV      r8,r8
        0x0800088e:    46c0        .F      MOV      r8,r8
        0x08000890:    4620         F      MOV      r0,r4
        0x08000892:    f7fffcff    ....    BL       __rt_exit ; 0x8000294
        0x08000896:    bd10        ..      POP      {r4,pc}
    .text
    __decompress
    __decompress0
        0x08000898:    b530        0.      PUSH     {r4,r5,lr}
        0x0800089a:    188c        ..      ADDS     r4,r1,r2
        0x0800089c:    7802        .x      LDRB     r2,[r0,#0]
        0x0800089e:    1c40        @.      ADDS     r0,r0,#1
        0x080008a0:    0713        ..      LSLS     r3,r2,#28
        0x080008a2:    0f1b        ..      LSRS     r3,r3,#28
        0x080008a4:    d101        ..      BNE      0x80008aa ; __decompress + 18
        0x080008a6:    7803        .x      LDRB     r3,[r0,#0]
        0x080008a8:    1c40        @.      ADDS     r0,r0,#1
        0x080008aa:    0912        ..      LSRS     r2,r2,#4
        0x080008ac:    d106        ..      BNE      0x80008bc ; __decompress + 36
        0x080008ae:    7802        .x      LDRB     r2,[r0,#0]
        0x080008b0:    1c40        @.      ADDS     r0,r0,#1
        0x080008b2:    e003        ..      B        0x80008bc ; __decompress + 36
        0x080008b4:    7805        .x      LDRB     r5,[r0,#0]
        0x080008b6:    1c40        @.      ADDS     r0,r0,#1
        0x080008b8:    700d        .p      STRB     r5,[r1,#0]
        0x080008ba:    1c49        I.      ADDS     r1,r1,#1
        0x080008bc:    1e5b        [.      SUBS     r3,r3,#1
        0x080008be:    d1f9        ..      BNE      0x80008b4 ; __decompress + 28
        0x080008c0:    e001        ..      B        0x80008c6 ; __decompress + 46
        0x080008c2:    700b        .p      STRB     r3,[r1,#0]
        0x080008c4:    1c49        I.      ADDS     r1,r1,#1
        0x080008c6:    1e52        R.      SUBS     r2,r2,#1
        0x080008c8:    d1fb        ..      BNE      0x80008c2 ; __decompress + 42
        0x080008ca:    42a1        .B      CMP      r1,r4
        0x080008cc:    d3e6        ..      BCC      0x800089c ; __decompress + 4
        0x080008ce:    2000        .       MOVS     r0,#0
        0x080008d0:    bd30        0.      POP      {r4,r5,pc}
    AON_WDT_Handler
        0x080008d2:    4770        pG      BX       lr
    AUX_ADC_Handler
        0x080008d4:    b580        ..      PUSH     {r7,lr}
        0x080008d6:    f000f8b7    ....    BL       adc_aux_isr ; 0x8000a48
        0x080008da:    bd80        ..      POP      {r7,pc}
    DMA_Handler
        0x080008dc:    4770        pG      BX       lr
    DUALTIMER_Handler
        0x080008de:    b580        ..      PUSH     {r7,lr}
        0x080008e0:    f000ff34    ..4.    BL       dualtimer_hdl_proc ; 0x800174c
        0x080008e4:    bd80        ..      POP      {r7,pc}
    GPIO0_Handler
        0x080008e6:    b580        ..      PUSH     {r7,lr}
        0x080008e8:    2000        .       MOVS     r0,#0
        0x080008ea:    f001fa69    ..i.    BL       gpio_irq_hdl ; 0x8001dc0
        0x080008ee:    bd80        ..      POP      {r7,pc}
    GPIO1_Handler
        0x080008f0:    b580        ..      PUSH     {r7,lr}
        0x080008f2:    2001        .       MOVS     r0,#1
        0x080008f4:    f001fa64    ..d.    BL       gpio_irq_hdl ; 0x8001dc0
        0x080008f8:    bd80        ..      POP      {r7,pc}
    GPIO2_Handler
        0x080008fa:    b580        ..      PUSH     {r7,lr}
        0x080008fc:    2002        .       MOVS     r0,#2
        0x080008fe:    f001fa5f    .._.    BL       gpio_irq_hdl ; 0x8001dc0
        0x08000902:    bd80        ..      POP      {r7,pc}
    GPIO3_Handler
        0x08000904:    b580        ..      PUSH     {r7,lr}
        0x08000906:    2003        .       MOVS     r0,#3
        0x08000908:    f001fa5a    ..Z.    BL       gpio_irq_hdl ; 0x8001dc0
        0x0800090c:    bd80        ..      POP      {r7,pc}
    GPIO4_Handler
        0x0800090e:    b580        ..      PUSH     {r7,lr}
        0x08000910:    2004        .       MOVS     r0,#4
        0x08000912:    f001fa55    ..U.    BL       gpio_irq_hdl ; 0x8001dc0
        0x08000916:    bd80        ..      POP      {r7,pc}
    GPIO5_Handler
        0x08000918:    b580        ..      PUSH     {r7,lr}
        0x0800091a:    2005        .       MOVS     r0,#5
        0x0800091c:    f001fa50    ..P.    BL       gpio_irq_hdl ; 0x8001dc0
        0x08000920:    bd80        ..      POP      {r7,pc}
    GPIO6_Handler
        0x08000922:    b580        ..      PUSH     {r7,lr}
        0x08000924:    2006        .       MOVS     r0,#6
        0x08000926:    f001fa4b    ..K.    BL       gpio_irq_hdl ; 0x8001dc0
        0x0800092a:    bd80        ..      POP      {r7,pc}
    GPIO_Handler
        0x0800092c:    b580        ..      PUSH     {r7,lr}
        0x0800092e:    f001fa4f    ..O.    BL       gpio_isr ; 0x8001dd0
        0x08000932:    bd80        ..      POP      {r7,pc}
    I2C_Handler
        0x08000934:    4770        pG      BX       lr
    KEY_Handler
        0x08000936:    b580        ..      PUSH     {r7,lr}
        0x08000938:    f002f946    ..F.    BL       key_isr ; 0x8002bc8
        0x0800093c:    bd80        ..      POP      {r7,pc}
    LOW_BAT_Handler
        0x0800093e:    b580        ..      PUSH     {r7,lr}
        0x08000940:    f002f94c    ..L.    BL       lbd_isr ; 0x8002bdc
        0x08000944:    bd80        ..      POP      {r7,pc}
    NMI_Handler
        0x08000946:    4770        pG      BX       lr
    PendSV_Handler
        0x08000948:    4770        pG      BX       lr
    RADAR_Handler
        0x0800094a:    b580        ..      PUSH     {r7,lr}
        0x0800094c:    f003f830    ..0.    BL       radar_isr ; 0x80039b0
        0x08000950:    bd80        ..      POP      {r7,pc}
    SPI0_Handler
        0x08000952:    4770        pG      BX       lr
    SPI1_Handler
        0x08000954:    4770        pG      BX       lr
    SVC_Handler
        0x08000956:    4770        pG      BX       lr
    SystemInit
        0x08000958:    b580        ..      PUSH     {r7,lr}
        0x0800095a:    480c        .H      LDR      r0,[pc,#48] ; [0x800098c] = 0xe000ed08
        0x0800095c:    490c        .I      LDR      r1,[pc,#48] ; [0x8000990] = 0x8000100
        0x0800095e:    6001        .`      STR      r1,[r0,#0]
        0x08000960:    f002fab8    ....    BL       pmu_version_id_get ; 0x8002ed4
        0x08000964:    0901        ..      LSRS     r1,r0,#4
        0x08000966:    0100        ..      LSLS     r0,r0,#4
        0x08000968:    1840        @.      ADDS     r0,r0,r1
        0x0800096a:    b2c0        ..      UXTB     r0,r0
        0x0800096c:    2803        .(      CMP      r0,#3
        0x0800096e:    d801        ..      BHI      0x8000974 ; SystemInit + 28
        0x08000970:    f000fbfe    ....    BL       dcdc_vout_increase ; 0x8001170
        0x08000974:    4807        .H      LDR      r0,[pc,#28] ; [0x8000994] = 0xe000e180
        0x08000976:    211f        .!      MOVS     r1,#0x1f
        0x08000978:    6001        .`      STR      r1,[r0,#0]
        0x0800097a:    f3bf8f4f    ..O.    DSB      
        0x0800097e:    f3bf8f6f    ..o.    ISB      
        0x08000982:    b662        b.      CPSIE    i
        0x08000984:    4804        .H      LDR      r0,[pc,#16] ; [0x8000998] = 0x200015c4
        0x08000986:    4905        .I      LDR      r1,[pc,#20] ; [0x800099c] = 0x5f5e100
        0x08000988:    6001        .`      STR      r1,[r0,#0]
        0x0800098a:    bd80        ..      POP      {r7,pc}
    $d
    __arm_cp.1_0
        0x0800098c:    e000ed08    ....    DCD    3758157064
    __arm_cp.1_1
        0x08000990:    08000100    ....    DCD    134217984
    __arm_cp.1_2
        0x08000994:    e000e180    ....    DCD    3758154112
    __arm_cp.1_3
        0x08000998:    200015c4    ...     DCD    536876484
    __arm_cp.1_4
        0x0800099c:    05f5e100    ....    DCD    100000000
    $t
    TIMER0_Handler
        0x080009a0:    b580        ..      PUSH     {r7,lr}
        0x080009a2:    2000        .       MOVS     r0,#0
        0x080009a4:    f003fb28    ..(.    BL       timer_isr ; 0x8003ff8
        0x080009a8:    bd80        ..      POP      {r7,pc}
    TIMER1_Handler
        0x080009aa:    b580        ..      PUSH     {r7,lr}
        0x080009ac:    2001        .       MOVS     r0,#1
        0x080009ae:    f003fb23    ..#.    BL       timer_isr ; 0x8003ff8
        0x080009b2:    bd80        ..      POP      {r7,pc}
    TIMER2_Handler
        0x080009b4:    b580        ..      PUSH     {r7,lr}
        0x080009b6:    2002        .       MOVS     r0,#2
        0x080009b8:    f003fb1e    ....    BL       timer_isr ; 0x8003ff8
        0x080009bc:    bd80        ..      POP      {r7,pc}
    TIMER3_Handler
        0x080009be:    b580        ..      PUSH     {r7,lr}
        0x080009c0:    2003        .       MOVS     r0,#3
        0x080009c2:    f003fb19    ....    BL       timer_isr ; 0x8003ff8
        0x080009c6:    bd80        ..      POP      {r7,pc}
    UART0_Handler
        0x080009c8:    b580        ..      PUSH     {r7,lr}
        0x080009ca:    2000        .       MOVS     r0,#0
        0x080009cc:    f003fb7a    ..z.    BL       uart_isr ; 0x80040c4
        0x080009d0:    bd80        ..      POP      {r7,pc}
    UART1_Handler
        0x080009d2:    b580        ..      PUSH     {r7,lr}
        0x080009d4:    2001        .       MOVS     r0,#1
        0x080009d6:    f003fb75    ..u.    BL       uart_isr ; 0x80040c4
        0x080009da:    bd80        ..      POP      {r7,pc}
    UART2_Handler
        0x080009dc:    b580        ..      PUSH     {r7,lr}
        0x080009de:    2002        .       MOVS     r0,#2
        0x080009e0:    f003fb70    ..p.    BL       uart_isr ; 0x80040c4
        0x080009e4:    bd80        ..      POP      {r7,pc}
        0x080009e6:    0000        ..      MOVS     r0,r0
    __assert_func
        0x080009e8:    b082        ..      SUB      sp,sp,#8
        0x080009ea:    460b        .F      MOV      r3,r1
        0x080009ec:    4604        .F      MOV      r4,r0
        0x080009ee:    9200        ..      STR      r2,[sp,#0]
        0x080009f0:    a002        ..      ADR      r0,{pc}+0xc ; 0x80009fc
        0x080009f2:    a109        ..      ADR      r1,{pc}+0x26 ; 0x8000a18
        0x080009f4:    4622        "F      MOV      r2,r4
        0x080009f6:    f7fffca3    ....    BL       __2printf ; 0x8000340
        0x080009fa:    e7fe        ..      B        0x80009fa ; __assert_func + 18
    $d
        0x080009fc:    3a73255b    [%s:    DCD    980624731
        0x08000a00:    5b5d6425    %d][    DCD    1532847141
        0x08000a04:    205d7325    %s]     DCD    542995237
        0x08000a08:    65737361    asse    DCD    1702064993
        0x08000a0c:    40207472    rt @    DCD    1075868786
        0x08000a10:    0d732520     %s.    DCD    225649952
        0x08000a14:    0000000a    ....    DCD    10
        0x08000a18:    2e2f2e2e    ../.    DCD    774843950
        0x08000a1c:    2e2e2f2e    ./..    DCD    774778670
        0x08000a20:    2f2e2e2f    /../    DCD    791555631
        0x08000a24:    702f2e2e    ../p    DCD    1882140206
        0x08000a28:    6674616c    latf    DCD    1718903148
        0x08000a2c:    2f6d726f    orm/    DCD    795701871
        0x08000a30:    2f6c6168    hal/    DCD    795631976
        0x08000a34:    2f637273    src/    DCD    795046515
        0x08000a38:    5f6c6168    hal_    DCD    1600938344
        0x08000a3c:    2e616d64    dma.    DCD    778136932
        0x08000a40:    00000063    c...    DCD    99
    $t
    _sys_exit
        0x08000a44:    e7fe        ..      B        _sys_exit ; 0x8000a44
        0x08000a46:    0000        ..      MOVS     r0,r0
    $t.14
    adc_aux_isr
        0x08000a48:    b580        ..      PUSH     {r7,lr}
        0x08000a4a:    4807        .H      LDR      r0,[pc,#28] ; [0x8000a68] = 0x40103834
        0x08000a4c:    7841        Ax      LDRB     r1,[r0,#1]
        0x08000a4e:    06c9        ..      LSLS     r1,r1,#27
        0x08000a50:    d509        ..      BPL      0x8000a66 ; adc_aux_isr + 30
        0x08000a52:    7842        Bx      LDRB     r2,[r0,#1]
        0x08000a54:    4905        .I      LDR      r1,[pc,#20] ; [0x8000a6c] = 0x2000197c
        0x08000a56:    6809        .h      LDR      r1,[r1,#0]
        0x08000a58:    7800        .x      LDRB     r0,[r0,#0]
        0x08000a5a:    2900        .)      CMP      r1,#0
        0x08000a5c:    d003        ..      BEQ      0x8000a66 ; adc_aux_isr + 30
        0x08000a5e:    0712        ..      LSLS     r2,r2,#28
        0x08000a60:    0d12        ..      LSRS     r2,r2,#20
        0x08000a62:    1810        ..      ADDS     r0,r2,r0
        0x08000a64:    4788        .G      BLX      r1
        0x08000a66:    bd80        ..      POP      {r7,pc}
    $d.15
    __arm_cp.7_0
        0x08000a68:    40103834    48.@    DCD    1074804788
    __arm_cp.7_1
        0x08000a6c:    2000197c    |..     DCD    536877436
    $t.2
    adc_rdat_end_isr
        0x08000a70:    4803        .H      LDR      r0,[pc,#12] ; [0x8000a80] = 0x20001908
        0x08000a72:    2102        .!      MOVS     r1,#2
        0x08000a74:    8001        ..      STRH     r1,[r0,#0]
        0x08000a76:    4770        pG      BX       lr
    adc_rdat_half_isr
        0x08000a78:    4801        .H      LDR      r0,[pc,#4] ; [0x8000a80] = 0x20001908
        0x08000a7a:    2101        .!      MOVS     r1,#1
        0x08000a7c:    8001        ..      STRH     r1,[r0,#0]
        0x08000a7e:    4770        pG      BX       lr
    $d.5
    __arm_cp.2_0
        0x08000a80:    20001908    ...     DCD    536877320
    $t
    appUartInit
        0x08000a84:    b580        ..      PUSH     {r7,lr}
        0x08000a86:    2000        .       MOVS     r0,#0
        0x08000a88:    4904        .I      LDR      r1,[pc,#16] ; [0x8000a9c] = 0x200015b8
        0x08000a8a:    f001ffc9    ....    BL       hal_uart_init ; 0x8002a20
        0x08000a8e:    f002f93b    ..;.    BL       output_dma_config ; 0x8002d08
        0x08000a92:    4803        .H      LDR      r0,[pc,#12] ; [0x8000aa0] = 0x200016f4
        0x08000a94:    f003fbe6    ....    BL       write_data_frame_header ; 0x8004264
        0x08000a98:    bd80        ..      POP      {r7,pc}
        0x08000a9a:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.5_0
        0x08000a9c:    200015b8    ...     DCD    536876472
    __arm_cp.5_1
        0x08000aa0:    200016f4    ...     DCD    536876788
    $t.8
    cfar_abs_threshold_cfg
        0x08000aa4:    4901        .I      LDR      r1,[pc,#4] ; [0x8000aac] = 0x40010028
        0x08000aa6:    6008        .`      STR      r0,[r1,#0]
        0x08000aa8:    4770        pG      BX       lr
        0x08000aaa:    46c0        .F      MOV      r8,r8
    $d.9
    __arm_cp.4_0
        0x08000aac:    40010028    (..@    DCD    1073807400
    $t.10
    cfar_det_bmap_addr_cfg
        0x08000ab0:    b510        ..      PUSH     {r4,lr}
        0x08000ab2:    2303        .#      MOVS     r3,#3
        0x08000ab4:    079c        ..      LSLS     r4,r3,#30
        0x08000ab6:    0380        ..      LSLS     r0,r0,#14
        0x08000ab8:    1900        ..      ADDS     r0,r0,r4
        0x08000aba:    4c07        .L      LDR      r4,[pc,#28] ; [0x8000ad8] = 0xffff0000
        0x08000abc:    4004        .@      ANDS     r4,r4,r0
        0x08000abe:    0418        ..      LSLS     r0,r3,#16
        0x08000ac0:    1809        ..      ADDS     r1,r1,r0
        0x08000ac2:    0889        ..      LSRS     r1,r1,#2
        0x08000ac4:    b289        ..      UXTH     r1,r1
        0x08000ac6:    1909        ..      ADDS     r1,r1,r4
        0x08000ac8:    4b04        .K      LDR      r3,[pc,#16] ; [0x8000adc] = 0x4001002c
        0x08000aca:    6019        .`      STR      r1,[r3,#0]
        0x08000acc:    1810        ..      ADDS     r0,r2,r0
        0x08000ace:    0880        ..      LSRS     r0,r0,#2
        0x08000ad0:    b280        ..      UXTH     r0,r0
        0x08000ad2:    6058        X`      STR      r0,[r3,#4]
        0x08000ad4:    bd10        ..      POP      {r4,pc}
        0x08000ad6:    46c0        .F      MOV      r8,r8
    $d.11
    __arm_cp.5_0
        0x08000ad8:    ffff0000    ....    DCD    4294901760
    __arm_cp.5_1
        0x08000adc:    4001002c    ,..@    DCD    1073807404
    $t.0
    cfar_enable
        0x08000ae0:    492f        /I      LDR      r1,[pc,#188] ; [0x8000ba0] = 0x40010020
        0x08000ae2:    680a        .h      LDR      r2,[r1,#0]
        0x08000ae4:    2301        .#      MOVS     r3,#1
        0x08000ae6:    439a        .C      BICS     r2,r2,r3
        0x08000ae8:    1810        ..      ADDS     r0,r2,r0
        0x08000aea:    6008        .`      STR      r0,[r1,#0]
        0x08000aec:    4770        pG      BX       lr
        0x08000aee:    46c0        .F      MOV      r8,r8
    cfar_irq_callback_set
        0x08000af0:    4910        .I      LDR      r1,[pc,#64] ; [0x8000b34] = 0x200018e0
        0x08000af2:    6008        .`      STR      r0,[r1,#0]
        0x08000af4:    4770        pG      BX       lr
        0x08000af6:    46c0        .F      MOV      r8,r8
    cfar_irq_enable
        0x08000af8:    1e41        A.      SUBS     r1,r0,#1
        0x08000afa:    4188        .A      SBCS     r0,r0,r1
        0x08000afc:    0140        @.      LSLS     r0,r0,#5
        0x08000afe:    490c        .I      LDR      r1,[pc,#48] ; [0x8000b30] = 0x40010034
        0x08000b00:    680a        .h      LDR      r2,[r1,#0]
        0x08000b02:    2320         #      MOVS     r3,#0x20
        0x08000b04:    439a        .C      BICS     r2,r2,r3
        0x08000b06:    4302        .C      ORRS     r2,r2,r0
        0x08000b08:    600a        .`      STR      r2,[r1,#0]
        0x08000b0a:    2001        .       MOVS     r0,#1
        0x08000b0c:    0380        ..      LSLS     r0,r0,#14
        0x08000b0e:    4901        .I      LDR      r1,[pc,#4] ; [0x8000b14] = 0xe000e100
        0x08000b10:    6008        .`      STR      r0,[r1,#0]
        0x08000b12:    4770        pG      BX       lr
    $d.3
    __arm_cp.1_1
        0x08000b14:    e000e100    ....    DCD    3758153984
    $t.14
    cfar_isr
        0x08000b18:    b580        ..      PUSH     {r7,lr}
        0x08000b1a:    2001        .       MOVS     r0,#1
        0x08000b1c:    0340        @.      LSLS     r0,r0,#13
        0x08000b1e:    4904        .I      LDR      r1,[pc,#16] ; [0x8000b30] = 0x40010034
        0x08000b20:    680a        .h      LDR      r2,[r1,#0]
        0x08000b22:    4302        .C      ORRS     r2,r2,r0
        0x08000b24:    600a        .`      STR      r2,[r1,#0]
        0x08000b26:    4803        .H      LDR      r0,[pc,#12] ; [0x8000b34] = 0x200018e0
        0x08000b28:    6800        .h      LDR      r0,[r0,#0]
        0x08000b2a:    4780        .G      BLX      r0
        0x08000b2c:    bd80        ..      POP      {r7,pc}
        0x08000b2e:    46c0        .F      MOV      r8,r8
    $d.15
    __arm_cp.7_0
        0x08000b30:    40010034    4..@    DCD    1073807412
    __arm_cp.7_1
        0x08000b34:    200018e0    ...     DCD    536877280
    $t.6
    cfar_range_dim_cfg
        0x08000b38:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x08000b3a:    2207        ."      MOVS     r2,#7
        0x08000b3c:    4002        .@      ANDS     r2,r2,r0
        0x08000b3e:    21ff        .!      MOVS     r1,#0xff
        0x08000b40:    01cb        ..      LSLS     r3,r1,#7
        0x08000b42:    0a44        D.      LSRS     r4,r0,#9
        0x08000b44:    401c        .@      ANDS     r4,r4,r3
        0x08000b46:    18a2        ..      ADDS     r2,r4,r2
        0x08000b48:    0943        C.      LSRS     r3,r0,#5
        0x08000b4a:    2478        x$      MOVS     r4,#0x78
        0x08000b4c:    4023        #@      ANDS     r3,r3,r4
        0x08000b4e:    3378        x3      ADDS     r3,r3,#0x78
        0x08000b50:    4023        #@      ANDS     r3,r3,r4
        0x08000b52:    18d2        ..      ADDS     r2,r2,r3
        0x08000b54:    4b12        .K      LDR      r3,[pc,#72] ; [0x8000ba0] = 0x40010020
        0x08000b56:    685c        \h      LDR      r4,[r3,#4]
        0x08000b58:    4d05        .M      LDR      r5,[pc,#20] ; [0x8000b70] = 0xffff8000
        0x08000b5a:    4025        %@      ANDS     r5,r5,r4
        0x08000b5c:    1952        R.      ADDS     r2,r2,r5
        0x08000b5e:    605a        Z`      STR      r2,[r3,#4]
        0x08000b60:    0409        ..      LSLS     r1,r1,#16
        0x08000b62:    681a        .h      LDR      r2,[r3,#0]
        0x08000b64:    438a        .C      BICS     r2,r2,r1
        0x08000b66:    0e00        ..      LSRS     r0,r0,#24
        0x08000b68:    0400        ..      LSLS     r0,r0,#16
        0x08000b6a:    1810        ..      ADDS     r0,r2,r0
        0x08000b6c:    6018        .`      STR      r0,[r3,#0]
        0x08000b6e:    bdb0        ..      POP      {r4,r5,r7,pc}
    $d.7
    __arm_cp.3_1
        0x08000b70:    ffff8000    ....    DCD    4294934528
    $t.4
    cfar_vel_dim_cfg
        0x08000b74:    0981        ..      LSRS     r1,r0,#6
        0x08000b76:    220c        ."      MOVS     r2,#0xc
        0x08000b78:    400a        .@      ANDS     r2,r2,r1
        0x08000b7a:    07c1        ..      LSLS     r1,r0,#31
        0x08000b7c:    0f89        ..      LSRS     r1,r1,#30
        0x08000b7e:    1889        ..      ADDS     r1,r1,r2
        0x08000b80:    0e02        ..      LSRS     r2,r0,#24
        0x08000b82:    0212        ..      LSLS     r2,r2,#8
        0x08000b84:    1889        ..      ADDS     r1,r1,r2
        0x08000b86:    0b00        ..      LSRS     r0,r0,#12
        0x08000b88:    22f0        ."      MOVS     r2,#0xf0
        0x08000b8a:    4002        .@      ANDS     r2,r2,r0
        0x08000b8c:    32f0        .2      ADDS     r2,r2,#0xf0
        0x08000b8e:    b2d0        ..      UXTB     r0,r2
        0x08000b90:    1808        ..      ADDS     r0,r1,r0
        0x08000b92:    4903        .I      LDR      r1,[pc,#12] ; [0x8000ba0] = 0x40010020
        0x08000b94:    680a        .h      LDR      r2,[r1,#0]
        0x08000b96:    4b03        .K      LDR      r3,[pc,#12] ; [0x8000ba4] = 0xffff0001
        0x08000b98:    4013        .@      ANDS     r3,r3,r2
        0x08000b9a:    18c0        ..      ADDS     r0,r0,r3
        0x08000b9c:    6008        .`      STR      r0,[r1,#0]
        0x08000b9e:    4770        pG      BX       lr
    $d.5
    __arm_cp.2_0
        0x08000ba0:    40010020     ..@    DCD    1073807392
    __arm_cp.2_1
        0x08000ba4:    ffff0001    ....    DCD    4294901761
    $t
    clk_mcu_get
        0x08000ba8:    48bb        .H      LDR      r0,[pc,#748] ; [0x8000e98] = 0x20001994
        0x08000baa:    6800        .h      LDR      r0,[r0,#0]
        0x08000bac:    4770        pG      BX       lr
        0x08000bae:    46c0        .F      MOV      r8,r8
    clk_mcu_set
        0x08000bb0:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08000bb2:    b081        ..      SUB      sp,sp,#4
        0x08000bb4:    2802        .(      CMP      r0,#2
        0x08000bb6:    d063        c.      BEQ      0x8000c80 ; clk_mcu_set + 208
        0x08000bb8:    2801        .(      CMP      r0,#1
        0x08000bba:    d011        ..      BEQ      0x8000be0 ; clk_mcu_set + 48
        0x08000bbc:    2800        .(      CMP      r0,#0
        0x08000bbe:    d000        ..      BEQ      0x8000bc2 ; clk_mcu_set + 18
        0x08000bc0:    e0cf        ..      B        0x8000d62 ; clk_mcu_set + 434
        0x08000bc2:    2001        .       MOVS     r0,#1
        0x08000bc4:    0701        ..      LSLS     r1,r0,#28
        0x08000bc6:    4a68        hJ      LDR      r2,[pc,#416] ; [0x8000d68] = 0x40105008
        0x08000bc8:    6813        .h      LDR      r3,[r2,#0]
        0x08000bca:    438b        .C      BICS     r3,r3,r1
        0x08000bcc:    6013        .`      STR      r3,[r2,#0]
        0x08000bce:    0740        @.      LSLS     r0,r0,#29
        0x08000bd0:    6811        .h      LDR      r1,[r2,#0]
        0x08000bd2:    4381        .C      BICS     r1,r1,r0
        0x08000bd4:    6011        .`      STR      r1,[r2,#0]
        0x08000bd6:    207d        }       MOVS     r0,#0x7d
        0x08000bd8:    0200        ..      LSLS     r0,r0,#8
        0x08000bda:    49af        .I      LDR      r1,[pc,#700] ; [0x8000e98] = 0x20001994
        0x08000bdc:    6008        .`      STR      r0,[r1,#0]
        0x08000bde:    e0c0        ..      B        0x8000d62 ; clk_mcu_set + 434
        0x08000be0:    4d61        aM      LDR      r5,[pc,#388] ; [0x8000d68] = 0x40105008
        0x08000be2:    6828        (h      LDR      r0,[r5,#0]
        0x08000be4:    2204        ."      MOVS     r2,#4
        0x08000be6:    4310        .C      ORRS     r0,r0,r2
        0x08000be8:    6028        (`      STR      r0,[r5,#0]
        0x08000bea:    6868        hh      LDR      r0,[r5,#4]
        0x08000bec:    4310        .C      ORRS     r0,r0,r2
        0x08000bee:    6068        h`      STR      r0,[r5,#4]
        0x08000bf0:    68a8        .h      LDR      r0,[r5,#8]
        0x08000bf2:    4310        .C      ORRS     r0,r0,r2
        0x08000bf4:    60a8        .`      STR      r0,[r5,#8]
        0x08000bf6:    4c98        .L      LDR      r4,[pc,#608] ; [0x8000e58] = 0x1e84800
        0x08000bf8:    4620         F      MOV      r0,r4
        0x08000bfa:    f7fffcdb    ....    BL       __aeabi_uidiv ; 0x80005b4
        0x08000bfe:    0401        ..      LSLS     r1,r0,#16
        0x08000c00:    0c49        I.      LSRS     r1,r1,#17
        0x08000c02:    682a        *h      LDR      r2,[r5,#0]
        0x08000c04:    d100        ..      BNE      0x8000c08 ; clk_mcu_set + 88
        0x08000c06:    e089        ..      B        0x8000d1c ; clk_mcu_set + 364
        0x08000c08:    b281        ..      UXTH     r1,r0
        0x08000c0a:    4b92        .K      LDR      r3,[pc,#584] ; [0x8000e54] = 0xfffe
        0x08000c0c:    1c5b        [.      ADDS     r3,r3,#1
        0x08000c0e:    4299        .B      CMP      r1,r3
        0x08000c10:    d100        ..      BNE      0x8000c14 ; clk_mcu_set + 100
        0x08000c12:    e083        ..      B        0x8000d1c ; clk_mcu_set + 364
        0x08000c14:    4b91        .K      LDR      r3,[pc,#580] ; [0x8000e5c] = 0xffffc00f
        0x08000c16:    401a        .@      ANDS     r2,r2,r3
        0x08000c18:    0580        ..      LSLS     r0,r0,#22
        0x08000c1a:    0c87        ..      LSRS     r7,r0,#18
        0x08000c1c:    19d0        ..      ADDS     r0,r2,r7
        0x08000c1e:    6028        (`      STR      r0,[r5,#0]
        0x08000c20:    6828        (h      LDR      r0,[r5,#0]
        0x08000c22:    2602        .&      MOVS     r6,#2
        0x08000c24:    4330        0C      ORRS     r0,r0,r6
        0x08000c26:    6028        (`      STR      r0,[r5,#0]
        0x08000c28:    43f2        .C      MVNS     r2,r6
        0x08000c2a:    9200        ..      STR      r2,[sp,#0]
        0x08000c2c:    6828        (h      LDR      r0,[r5,#0]
        0x08000c2e:    4010        .@      ANDS     r0,r0,r2
        0x08000c30:    6028        (`      STR      r0,[r5,#0]
        0x08000c32:    2201        ."      MOVS     r2,#1
        0x08000c34:    4620         F      MOV      r0,r4
        0x08000c36:    43d4        .C      MVNS     r4,r2
        0x08000c38:    682a        *h      LDR      r2,[r5,#0]
        0x08000c3a:    4022        "@      ANDS     r2,r2,r4
        0x08000c3c:    602a        *`      STR      r2,[r5,#0]
        0x08000c3e:    f7fffcb9    ....    BL       __aeabi_uidiv ; 0x80005b4
        0x08000c42:    4995        .I      LDR      r1,[pc,#596] ; [0x8000e98] = 0x20001994
        0x08000c44:    6008        .`      STR      r0,[r1,#0]
        0x08000c46:    6868        hh      LDR      r0,[r5,#4]
        0x08000c48:    4984        .I      LDR      r1,[pc,#528] ; [0x8000e5c] = 0xffffc00f
        0x08000c4a:    4008        .@      ANDS     r0,r0,r1
        0x08000c4c:    19c0        ..      ADDS     r0,r0,r7
        0x08000c4e:    6068        h`      STR      r0,[r5,#4]
        0x08000c50:    6868        hh      LDR      r0,[r5,#4]
        0x08000c52:    4330        0C      ORRS     r0,r0,r6
        0x08000c54:    6068        h`      STR      r0,[r5,#4]
        0x08000c56:    6868        hh      LDR      r0,[r5,#4]
        0x08000c58:    9a00        ..      LDR      r2,[sp,#0]
        0x08000c5a:    4010        .@      ANDS     r0,r0,r2
        0x08000c5c:    6068        h`      STR      r0,[r5,#4]
        0x08000c5e:    6868        hh      LDR      r0,[r5,#4]
        0x08000c60:    4020         @      ANDS     r0,r0,r4
        0x08000c62:    6068        h`      STR      r0,[r5,#4]
        0x08000c64:    68a8        .h      LDR      r0,[r5,#8]
        0x08000c66:    4008        .@      ANDS     r0,r0,r1
        0x08000c68:    19c0        ..      ADDS     r0,r0,r7
        0x08000c6a:    60a8        .`      STR      r0,[r5,#8]
        0x08000c6c:    68a8        .h      LDR      r0,[r5,#8]
        0x08000c6e:    4330        0C      ORRS     r0,r0,r6
        0x08000c70:    60a8        .`      STR      r0,[r5,#8]
        0x08000c72:    68a8        .h      LDR      r0,[r5,#8]
        0x08000c74:    4010        .@      ANDS     r0,r0,r2
        0x08000c76:    60a8        .`      STR      r0,[r5,#8]
        0x08000c78:    68a8        .h      LDR      r0,[r5,#8]
        0x08000c7a:    4020         @      ANDS     r0,r0,r4
        0x08000c7c:    60a8        .`      STR      r0,[r5,#8]
        0x08000c7e:    e058        X.      B        0x8000d32 ; clk_mcu_set + 386
        0x08000c80:    2601        .&      MOVS     r6,#1
        0x08000c82:    04b0        ..      LSLS     r0,r6,#18
        0x08000c84:    4d38        8M      LDR      r5,[pc,#224] ; [0x8000d68] = 0x40105008
        0x08000c86:    682a        *h      LDR      r2,[r5,#0]
        0x08000c88:    4302        .C      ORRS     r2,r2,r0
        0x08000c8a:    602a        *`      STR      r2,[r5,#0]
        0x08000c8c:    686a        jh      LDR      r2,[r5,#4]
        0x08000c8e:    4302        .C      ORRS     r2,r2,r0
        0x08000c90:    606a        j`      STR      r2,[r5,#4]
        0x08000c92:    68aa        .h      LDR      r2,[r5,#8]
        0x08000c94:    4302        .C      ORRS     r2,r2,r0
        0x08000c96:    60aa        .`      STR      r2,[r5,#8]
        0x08000c98:    4f6d        mO      LDR      r7,[pc,#436] ; [0x8000e50] = 0x18cba800
        0x08000c9a:    4638        8F      MOV      r0,r7
        0x08000c9c:    f7fffc8a    ....    BL       __aeabi_uidiv ; 0x80005b4
        0x08000ca0:    0401        ..      LSLS     r1,r0,#16
        0x08000ca2:    0c49        I.      LSRS     r1,r1,#17
        0x08000ca4:    4b6b        kK      LDR      r3,[pc,#428] ; [0x8000e54] = 0xfffe
        0x08000ca6:    682a        *h      LDR      r2,[r5,#0]
        0x08000ca8:    d04c        L.      BEQ      0x8000d44 ; clk_mcu_set + 404
        0x08000caa:    b281        ..      UXTH     r1,r0
        0x08000cac:    1c5c        \.      ADDS     r4,r3,#1
        0x08000cae:    42a1        .B      CMP      r1,r4
        0x08000cb0:    d048        H.      BEQ      0x8000d44 ; clk_mcu_set + 404
        0x08000cb2:    4b2e        .K      LDR      r3,[pc,#184] ; [0x8000d6c] = 0xf00fffff
        0x08000cb4:    401a        .@      ANDS     r2,r2,r3
        0x08000cb6:    0600        ..      LSLS     r0,r0,#24
        0x08000cb8:    0904        ..      LSRS     r4,r0,#4
        0x08000cba:    1910        ..      ADDS     r0,r2,r4
        0x08000cbc:    6028        (`      STR      r0,[r5,#0]
        0x08000cbe:    4638        8F      MOV      r0,r7
        0x08000cc0:    0477        w.      LSLS     r7,r6,#17
        0x08000cc2:    682a        *h      LDR      r2,[r5,#0]
        0x08000cc4:    433a        :C      ORRS     r2,r2,r7
        0x08000cc6:    602a        *`      STR      r2,[r5,#0]
        0x08000cc8:    682a        *h      LDR      r2,[r5,#0]
        0x08000cca:    4b29        )K      LDR      r3,[pc,#164] ; [0x8000d70] = 0xfffdffff
        0x08000ccc:    401a        .@      ANDS     r2,r2,r3
        0x08000cce:    602a        *`      STR      r2,[r5,#0]
        0x08000cd0:    682a        *h      LDR      r2,[r5,#0]
        0x08000cd2:    4b28        (K      LDR      r3,[pc,#160] ; [0x8000d74] = 0xfffeffff
        0x08000cd4:    401a        .@      ANDS     r2,r2,r3
        0x08000cd6:    602a        *`      STR      r2,[r5,#0]
        0x08000cd8:    f7fffc6c    ..l.    BL       __aeabi_uidiv ; 0x80005b4
        0x08000cdc:    496e        nI      LDR      r1,[pc,#440] ; [0x8000e98] = 0x20001994
        0x08000cde:    6008        .`      STR      r0,[r1,#0]
        0x08000ce0:    6868        hh      LDR      r0,[r5,#4]
        0x08000ce2:    4922        "I      LDR      r1,[pc,#136] ; [0x8000d6c] = 0xf00fffff
        0x08000ce4:    4008        .@      ANDS     r0,r0,r1
        0x08000ce6:    1900        ..      ADDS     r0,r0,r4
        0x08000ce8:    6068        h`      STR      r0,[r5,#4]
        0x08000cea:    6868        hh      LDR      r0,[r5,#4]
        0x08000cec:    4338        8C      ORRS     r0,r0,r7
        0x08000cee:    6068        h`      STR      r0,[r5,#4]
        0x08000cf0:    6868        hh      LDR      r0,[r5,#4]
        0x08000cf2:    4a1f        .J      LDR      r2,[pc,#124] ; [0x8000d70] = 0xfffdffff
        0x08000cf4:    4010        .@      ANDS     r0,r0,r2
        0x08000cf6:    6068        h`      STR      r0,[r5,#4]
        0x08000cf8:    6868        hh      LDR      r0,[r5,#4]
        0x08000cfa:    4b1e        .K      LDR      r3,[pc,#120] ; [0x8000d74] = 0xfffeffff
        0x08000cfc:    4018        .@      ANDS     r0,r0,r3
        0x08000cfe:    6068        h`      STR      r0,[r5,#4]
        0x08000d00:    68a8        .h      LDR      r0,[r5,#8]
        0x08000d02:    4008        .@      ANDS     r0,r0,r1
        0x08000d04:    1900        ..      ADDS     r0,r0,r4
        0x08000d06:    60a8        .`      STR      r0,[r5,#8]
        0x08000d08:    68a8        .h      LDR      r0,[r5,#8]
        0x08000d0a:    4338        8C      ORRS     r0,r0,r7
        0x08000d0c:    60a8        .`      STR      r0,[r5,#8]
        0x08000d0e:    68a8        .h      LDR      r0,[r5,#8]
        0x08000d10:    4010        .@      ANDS     r0,r0,r2
        0x08000d12:    60a8        .`      STR      r0,[r5,#8]
        0x08000d14:    68a8        .h      LDR      r0,[r5,#8]
        0x08000d16:    4018        .@      ANDS     r0,r0,r3
        0x08000d18:    60a8        .`      STR      r0,[r5,#8]
        0x08000d1a:    e01e        ..      B        0x8000d5a ; clk_mcu_set + 426
        0x08000d1c:    2001        .       MOVS     r0,#1
        0x08000d1e:    4302        .C      ORRS     r2,r2,r0
        0x08000d20:    602a        *`      STR      r2,[r5,#0]
        0x08000d22:    6869        ih      LDR      r1,[r5,#4]
        0x08000d24:    4301        .C      ORRS     r1,r1,r0
        0x08000d26:    6069        i`      STR      r1,[r5,#4]
        0x08000d28:    68a9        .h      LDR      r1,[r5,#8]
        0x08000d2a:    4301        .C      ORRS     r1,r1,r0
        0x08000d2c:    60a9        .`      STR      r1,[r5,#8]
        0x08000d2e:    485a        ZH      LDR      r0,[pc,#360] ; [0x8000e98] = 0x20001994
        0x08000d30:    6004        .`      STR      r4,[r0,#0]
        0x08000d32:    2001        .       MOVS     r0,#1
        0x08000d34:    0701        ..      LSLS     r1,r0,#28
        0x08000d36:    682a        *h      LDR      r2,[r5,#0]
        0x08000d38:    430a        .C      ORRS     r2,r2,r1
        0x08000d3a:    602a        *`      STR      r2,[r5,#0]
        0x08000d3c:    0740        @.      LSLS     r0,r0,#29
        0x08000d3e:    6829        )h      LDR      r1,[r5,#0]
        0x08000d40:    4381        .C      BICS     r1,r1,r0
        0x08000d42:    e00d        ..      B        0x8000d60 ; clk_mcu_set + 432
        0x08000d44:    1c98        ..      ADDS     r0,r3,#2
        0x08000d46:    4302        .C      ORRS     r2,r2,r0
        0x08000d48:    602a        *`      STR      r2,[r5,#0]
        0x08000d4a:    6869        ih      LDR      r1,[r5,#4]
        0x08000d4c:    4301        .C      ORRS     r1,r1,r0
        0x08000d4e:    6069        i`      STR      r1,[r5,#4]
        0x08000d50:    68a9        .h      LDR      r1,[r5,#8]
        0x08000d52:    4301        .C      ORRS     r1,r1,r0
        0x08000d54:    60a9        .`      STR      r1,[r5,#8]
        0x08000d56:    4850        PH      LDR      r0,[pc,#320] ; [0x8000e98] = 0x20001994
        0x08000d58:    6007        .`      STR      r7,[r0,#0]
        0x08000d5a:    0770        p.      LSLS     r0,r6,#29
        0x08000d5c:    6829        )h      LDR      r1,[r5,#0]
        0x08000d5e:    4301        .C      ORRS     r1,r1,r0
        0x08000d60:    6029        )`      STR      r1,[r5,#0]
        0x08000d62:    b001        ..      ADD      sp,sp,#4
        0x08000d64:    bdf0        ..      POP      {r4-r7,pc}
        0x08000d66:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.2_0
        0x08000d68:    40105008    .P.@    DCD    1074810888
    __arm_cp.2_3
        0x08000d6c:    f00fffff    ....    DCD    4027580415
    __arm_cp.2_4
        0x08000d70:    fffdffff    ....    DCD    4294836223
    __arm_cp.2_5
        0x08000d74:    fffeffff    ....    DCD    4294901759
    $t
    clk_sclk_set
        0x08000d78:    b570        p.      PUSH     {r4-r6,lr}
        0x08000d7a:    2802        .(      CMP      r0,#2
        0x08000d7c:    d02c        ,.      BEQ      0x8000dd8 ; clk_sclk_set + 96
        0x08000d7e:    2801        .(      CMP      r0,#1
        0x08000d80:    d008        ..      BEQ      0x8000d94 ; clk_sclk_set + 28
        0x08000d82:    2800        .(      CMP      r0,#0
        0x08000d84:    d161        a.      BNE      0x8000e4a ; clk_sclk_set + 210
        0x08000d86:    2001        .       MOVS     r0,#1
        0x08000d88:    0701        ..      LSLS     r1,r0,#28
        0x08000d8a:    4a30        0J      LDR      r2,[pc,#192] ; [0x8000e4c] = 0x4010500c
        0x08000d8c:    1f12        ..      SUBS     r2,r2,#4
        0x08000d8e:    6813        .h      LDR      r3,[r2,#0]
        0x08000d90:    438b        .C      BICS     r3,r3,r1
        0x08000d92:    e04d        M.      B        0x8000e30 ; clk_sclk_set + 184
        0x08000d94:    4c2d        -L      LDR      r4,[pc,#180] ; [0x8000e4c] = 0x4010500c
        0x08000d96:    6820         h      LDR      r0,[r4,#0]
        0x08000d98:    2204        ."      MOVS     r2,#4
        0x08000d9a:    4302        .C      ORRS     r2,r2,r0
        0x08000d9c:    6022        "`      STR      r2,[r4,#0]
        0x08000d9e:    482e        .H      LDR      r0,[pc,#184] ; [0x8000e58] = 0x1e84800
        0x08000da0:    f7fffc08    ....    BL       __aeabi_uidiv ; 0x80005b4
        0x08000da4:    0401        ..      LSLS     r1,r0,#16
        0x08000da6:    0c49        I.      LSRS     r1,r1,#17
        0x08000da8:    6821        !h      LDR      r1,[r4,#0]
        0x08000daa:    d039        9.      BEQ      0x8000e20 ; clk_sclk_set + 168
        0x08000dac:    b282        ..      UXTH     r2,r0
        0x08000dae:    4b29        )K      LDR      r3,[pc,#164] ; [0x8000e54] = 0xfffe
        0x08000db0:    1c5b        [.      ADDS     r3,r3,#1
        0x08000db2:    429a        .B      CMP      r2,r3
        0x08000db4:    d034        4.      BEQ      0x8000e20 ; clk_sclk_set + 168
        0x08000db6:    4a29        )J      LDR      r2,[pc,#164] ; [0x8000e5c] = 0xffffc00f
        0x08000db8:    4011        .@      ANDS     r1,r1,r2
        0x08000dba:    0580        ..      LSLS     r0,r0,#22
        0x08000dbc:    0c80        ..      LSRS     r0,r0,#18
        0x08000dbe:    1808        ..      ADDS     r0,r1,r0
        0x08000dc0:    6020         `      STR      r0,[r4,#0]
        0x08000dc2:    6820         h      LDR      r0,[r4,#0]
        0x08000dc4:    2102        .!      MOVS     r1,#2
        0x08000dc6:    4308        .C      ORRS     r0,r0,r1
        0x08000dc8:    6020         `      STR      r0,[r4,#0]
        0x08000dca:    6820         h      LDR      r0,[r4,#0]
        0x08000dcc:    4388        .C      BICS     r0,r0,r1
        0x08000dce:    6020         `      STR      r0,[r4,#0]
        0x08000dd0:    6821        !h      LDR      r1,[r4,#0]
        0x08000dd2:    2001        .       MOVS     r0,#1
        0x08000dd4:    4381        .C      BICS     r1,r1,r0
        0x08000dd6:    e025        %.      B        0x8000e24 ; clk_sclk_set + 172
        0x08000dd8:    2501        .%      MOVS     r5,#1
        0x08000dda:    04a8        ..      LSLS     r0,r5,#18
        0x08000ddc:    4c1b        .L      LDR      r4,[pc,#108] ; [0x8000e4c] = 0x4010500c
        0x08000dde:    6822        "h      LDR      r2,[r4,#0]
        0x08000de0:    4302        .C      ORRS     r2,r2,r0
        0x08000de2:    6022        "`      STR      r2,[r4,#0]
        0x08000de4:    481a        .H      LDR      r0,[pc,#104] ; [0x8000e50] = 0x18cba800
        0x08000de6:    f7fffbe5    ....    BL       __aeabi_uidiv ; 0x80005b4
        0x08000dea:    0401        ..      LSLS     r1,r0,#16
        0x08000dec:    0c49        I.      LSRS     r1,r1,#17
        0x08000dee:    4a19        .J      LDR      r2,[pc,#100] ; [0x8000e54] = 0xfffe
        0x08000df0:    6821        !h      LDR      r1,[r4,#0]
        0x08000df2:    d023        #.      BEQ      0x8000e3c ; clk_sclk_set + 196
        0x08000df4:    b283        ..      UXTH     r3,r0
        0x08000df6:    1c56        V.      ADDS     r6,r2,#1
        0x08000df8:    42b3        .B      CMP      r3,r6
        0x08000dfa:    d01f        ..      BEQ      0x8000e3c ; clk_sclk_set + 196
        0x08000dfc:    22ff        ."      MOVS     r2,#0xff
        0x08000dfe:    0512        ..      LSLS     r2,r2,#20
        0x08000e00:    4391        .C      BICS     r1,r1,r2
        0x08000e02:    0600        ..      LSLS     r0,r0,#24
        0x08000e04:    0900        ..      LSRS     r0,r0,#4
        0x08000e06:    1808        ..      ADDS     r0,r1,r0
        0x08000e08:    6020         `      STR      r0,[r4,#0]
        0x08000e0a:    0468        h.      LSLS     r0,r5,#17
        0x08000e0c:    6821        !h      LDR      r1,[r4,#0]
        0x08000e0e:    4301        .C      ORRS     r1,r1,r0
        0x08000e10:    6021        !`      STR      r1,[r4,#0]
        0x08000e12:    6821        !h      LDR      r1,[r4,#0]
        0x08000e14:    4381        .C      BICS     r1,r1,r0
        0x08000e16:    6021        !`      STR      r1,[r4,#0]
        0x08000e18:    0428        (.      LSLS     r0,r5,#16
        0x08000e1a:    6821        !h      LDR      r1,[r4,#0]
        0x08000e1c:    4381        .C      BICS     r1,r1,r0
        0x08000e1e:    e00f        ..      B        0x8000e40 ; clk_sclk_set + 200
        0x08000e20:    2001        .       MOVS     r0,#1
        0x08000e22:    4301        .C      ORRS     r1,r1,r0
        0x08000e24:    6021        !`      STR      r1,[r4,#0]
        0x08000e26:    2001        .       MOVS     r0,#1
        0x08000e28:    0701        ..      LSLS     r1,r0,#28
        0x08000e2a:    1f22        ".      SUBS     r2,r4,#4
        0x08000e2c:    6813        .h      LDR      r3,[r2,#0]
        0x08000e2e:    430b        .C      ORRS     r3,r3,r1
        0x08000e30:    6013        .`      STR      r3,[r2,#0]
        0x08000e32:    0740        @.      LSLS     r0,r0,#29
        0x08000e34:    6811        .h      LDR      r1,[r2,#0]
        0x08000e36:    4381        .C      BICS     r1,r1,r0
        0x08000e38:    6011        .`      STR      r1,[r2,#0]
        0x08000e3a:    bd70        p.      POP      {r4-r6,pc}
        0x08000e3c:    1c90        ..      ADDS     r0,r2,#2
        0x08000e3e:    4301        .C      ORRS     r1,r1,r0
        0x08000e40:    6021        !`      STR      r1,[r4,#0]
        0x08000e42:    0768        h.      LSLS     r0,r5,#29
        0x08000e44:    6821        !h      LDR      r1,[r4,#0]
        0x08000e46:    4301        .C      ORRS     r1,r1,r0
        0x08000e48:    6021        !`      STR      r1,[r4,#0]
        0x08000e4a:    bd70        p.      POP      {r4-r6,pc}
    $d
    __arm_cp.9_0
        0x08000e4c:    4010500c    .P.@    DCD    1074810892
    __arm_cp.9_1
        0x08000e50:    18cba800    ....    DCD    416000000
    __arm_cp.9_2
        0x08000e54:    0000fffe    ....    DCD    65534
    __arm_cp.9_3
        0x08000e58:    01e84800    .H..    DCD    32000000
    __arm_cp.9_4
        0x08000e5c:    ffffc00f    ....    DCD    4294950927
    $t
    clockInit
        0x08000e60:    b580        ..      PUSH     {r7,lr}
        0x08000e62:    f003f871    ..q.    BL       sys_clk_disable_radar ; 0x8003f48
        0x08000e66:    f003f88f    ....    BL       sys_clk_enable_radar ; 0x8003f88
        0x08000e6a:    f003f879    ..y.    BL       sys_clk_enable_dma ; 0x8003f60
        0x08000e6e:    2002        .       MOVS     r0,#2
        0x08000e70:    f000ffc4    ....    BL       hal_clk_init ; 0x8001dfc
        0x08000e74:    bd80        ..      POP      {r7,pc}
        0x08000e76:    0000        ..      MOVS     r0,r0
    clock_init
        0x08000e78:    b580        ..      PUSH     {r7,lr}
        0x08000e7a:    f000fcbb    ....    BL       efuse_read_xtal_freq ; 0x80017f4
        0x08000e7e:    1e41        A.      SUBS     r1,r0,#1
        0x08000e80:    4188        .A      SBCS     r0,r0,r1
        0x08000e82:    4908        .I      LDR      r1,[pc,#32] ; [0x8000ea4] = 0x20001a4d
        0x08000e84:    7008        .p      STRB     r0,[r1,#0]
        0x08000e86:    0080        ..      LSLS     r0,r0,#2
        0x08000e88:    4902        .I      LDR      r1,[pc,#8] ; [0x8000e94] = 0x8004534
        0x08000e8a:    5808        .X      LDR      r0,[r1,r0]
        0x08000e8c:    4902        .I      LDR      r1,[pc,#8] ; [0x8000e98] = 0x20001994
        0x08000e8e:    6008        .`      STR      r0,[r1,#0]
        0x08000e90:    bd80        ..      POP      {r7,pc}
        0x08000e92:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.0_1
        0x08000e94:    08004534    4E..    DCD    134235444
    __arm_cp.0_2
        0x08000e98:    20001994    ...     DCD    536877460
    $t
    clock_xtal_type_get
        0x08000e9c:    4801        .H      LDR      r0,[pc,#4] ; [0x8000ea4] = 0x20001a4d
        0x08000e9e:    7800        .x      LDRB     r0,[r0,#0]
        0x08000ea0:    4770        pG      BX       lr
        0x08000ea2:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.4_0
        0x08000ea4:    20001a4d    M..     DCD    536877645
    $t.6
    dc_cal
        0x08000ea8:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08000eaa:    b08b        ..      SUB      sp,sp,#0x2c
        0x08000eac:    2400        .$      MOVS     r4,#0
        0x08000eae:    9409        ..      STR      r4,[sp,#0x24]
        0x08000eb0:    9408        ..      STR      r4,[sp,#0x20]
        0x08000eb2:    9407        ..      STR      r4,[sp,#0x1c]
        0x08000eb4:    9406        ..      STR      r4,[sp,#0x18]
        0x08000eb6:    221f        ."      MOVS     r2,#0x1f
        0x08000eb8:    2002        .       MOVS     r0,#2
        0x08000eba:    9000        ..      STR      r0,[sp,#0]
        0x08000ebc:    2107        .!      MOVS     r1,#7
        0x08000ebe:    4f65        eO      LDR      r7,[pc,#404] ; [0x8001054] = 0x20001908
        0x08000ec0:    4615        .F      MOV      r5,r2
        0x08000ec2:    4616        .F      MOV      r6,r2
        0x08000ec4:    9104        ..      STR      r1,[sp,#0x10]
        0x08000ec6:    b2e8        ..      UXTB     r0,r5
        0x08000ec8:    9205        ..      STR      r2,[sp,#0x14]
        0x08000eca:    b2d1        ..      UXTB     r1,r2
        0x08000ecc:    f002f8aa    ....    BL       radar_dcoc_set ; 0x8003024
        0x08000ed0:    489b        .H      LDR      r0,[pc,#620] ; [0x8001140] = 0x2000190c
        0x08000ed2:    6800        .h      LDR      r0,[r0,#0]
        0x08000ed4:    f000f956    ..V.    BL       delay_us ; 0x8001184
        0x08000ed8:    f002fdc4    ....    BL       radar_rf_pwr_on ; 0x8003a64
        0x08000edc:    4897        .H      LDR      r0,[pc,#604] ; [0x800113c] = 0x20001a4e
        0x08000ede:    7800        .x      LDRB     r0,[r0,#0]
        0x08000ee0:    2801        .(      CMP      r0,#1
        0x08000ee2:    d001        ..      BEQ      0x8000ee8 ; dc_cal + 64
        0x08000ee4:    f002fea4    ....    BL       radar_rx_mxbuf_off ; 0x8003c30
        0x08000ee8:    4897        .H      LDR      r0,[pc,#604] ; [0x8001148] = 0x20001a4f
        0x08000eea:    7800        .x      LDRB     r0,[r0,#0]
        0x08000eec:    2801        .(      CMP      r0,#1
        0x08000eee:    d001        ..      BEQ      0x8000ef4 ; dc_cal + 76
        0x08000ef0:    f002ff92    ....    BL       radar_tx_pa_off ; 0x8003e18
        0x08000ef4:    f002fa0e    ....    BL       radar_frame_start ; 0x8003314
        0x08000ef8:    8838        8.      LDRH     r0,[r7,#0]
        0x08000efa:    2800        .(      CMP      r0,#0
        0x08000efc:    d101        ..      BNE      0x8000f02 ; dc_cal + 90
        0x08000efe:    bf00        ..      NOP      
        0x08000f00:    e7fa        ..      B        0x8000ef8 ; dc_cal + 80
        0x08000f02:    b2f0        ..      UXTB     r0,r6
        0x08000f04:    0846        F.      LSRS     r6,r0,#1
        0x08000f06:    f002fda7    ....    BL       radar_rf_pwr_off ; 0x8003a58
        0x08000f0a:    f003fa1d    ....    BL       $Ven$TT$L$$critical_section_start ; 0x8004348
        0x08000f0e:    8838        8.      LDRH     r0,[r7,#0]
        0x08000f10:    2801        .(      CMP      r0,#1
        0x08000f12:    d002        ..      BEQ      0x8000f1a ; dc_cal + 114
        0x08000f14:    8838        8.      LDRH     r0,[r7,#0]
        0x08000f16:    2802        .(      CMP      r0,#2
        0x08000f18:    d13b        ;.      BNE      0x8000f92 ; dc_cal + 234
        0x08000f1a:    9602        ..      STR      r6,[sp,#8]
        0x08000f1c:    9503        ..      STR      r5,[sp,#0xc]
        0x08000f1e:    2600        .&      MOVS     r6,#0
        0x08000f20:    803e        >.      STRH     r6,[r7,#0]
        0x08000f22:    4888        .H      LDR      r0,[pc,#544] ; [0x8001144] = 0x200018dc
        0x08000f24:    6805        .h      LDR      r5,[r0,#0]
        0x08000f26:    f003fa15    ....    BL       $Ven$TT$L$$critical_section_end ; 0x8004354
        0x08000f2a:    2d00        .-      CMP      r5,#0
        0x08000f2c:    d02c        ,.      BEQ      0x8000f88 ; dc_cal + 224
        0x08000f2e:    960a        ..      STR      r6,[sp,#0x28]
        0x08000f30:    488c        .H      LDR      r0,[pc,#560] ; [0x8001164] = 0x200018d8
        0x08000f32:    6800        .h      LDR      r0,[r0,#0]
        0x08000f34:    9001        ..      STR      r0,[sp,#4]
        0x08000f36:    0840        @.      LSRS     r0,r0,#1
        0x08000f38:    d009        ..      BEQ      0x8000f4e ; dc_cal + 166
        0x08000f3a:    4629        )F      MOV      r1,r5
        0x08000f3c:    880b        ..      LDRH     r3,[r1,#0]
        0x08000f3e:    b21b        ..      SXTH     r3,r3
        0x08000f40:    9a0a        ..      LDR      r2,[sp,#0x28]
        0x08000f42:    18d2        ..      ADDS     r2,r2,r3
        0x08000f44:    920a        ..      STR      r2,[sp,#0x28]
        0x08000f46:    1d09        ..      ADDS     r1,r1,#4
        0x08000f48:    1cb6        ..      ADDS     r6,r6,#2
        0x08000f4a:    4286        .B      CMP      r6,r0
        0x08000f4c:    d3f6        ..      BCC      0x8000f3c ; dc_cal + 148
        0x08000f4e:    990a        ..      LDR      r1,[sp,#0x28]
        0x08000f50:    2200        ."      MOVS     r2,#0
        0x08000f52:    9200        ..      STR      r2,[sp,#0]
        0x08000f54:    920a        ..      STR      r2,[sp,#0x28]
        0x08000f56:    9a01        ..      LDR      r2,[sp,#4]
        0x08000f58:    2a04        .*      CMP      r2,#4
        0x08000f5a:    d30a        ..      BCC      0x8000f72 ; dc_cal + 202
        0x08000f5c:    1caa        ..      ADDS     r2,r5,#2
        0x08000f5e:    2301        .#      MOVS     r3,#1
        0x08000f60:    8815        ..      LDRH     r5,[r2,#0]
        0x08000f62:    b22d        -.      SXTH     r5,r5
        0x08000f64:    9e0a        ..      LDR      r6,[sp,#0x28]
        0x08000f66:    1975        u.      ADDS     r5,r6,r5
        0x08000f68:    950a        ..      STR      r5,[sp,#0x28]
        0x08000f6a:    1d12        ..      ADDS     r2,r2,#4
        0x08000f6c:    1c9b        ..      ADDS     r3,r3,#2
        0x08000f6e:    4283        .B      CMP      r3,r0
        0x08000f70:    d3f6        ..      BCC      0x8000f60 ; dc_cal + 184
        0x08000f72:    980a        ..      LDR      r0,[sp,#0x28]
        0x08000f74:    9d03        ..      LDR      r5,[sp,#0xc]
        0x08000f76:    1e6a        j.      SUBS     r2,r5,#1
        0x08000f78:    b2d2        ..      UXTB     r2,r2
        0x08000f7a:    2a3d        =*      CMP      r2,#0x3d
        0x08000f7c:    d80e        ..      BHI      0x8000f9c ; dc_cal + 244
        0x08000f7e:    2900        .)      CMP      r1,#0
        0x08000f80:    d40f        ..      BMI      0x8000fa2 ; dc_cal + 250
        0x08000f82:    9e02        ..      LDR      r6,[sp,#8]
        0x08000f84:    43f1        .C      MVNS     r1,r6
        0x08000f86:    e00e        ..      B        0x8000fa6 ; dc_cal + 254
        0x08000f88:    9a05        ..      LDR      r2,[sp,#0x14]
        0x08000f8a:    9904        ..      LDR      r1,[sp,#0x10]
        0x08000f8c:    9d03        ..      LDR      r5,[sp,#0xc]
        0x08000f8e:    9e02        ..      LDR      r6,[sp,#8]
        0x08000f90:    e018        ..      B        0x8000fc4 ; dc_cal + 284
        0x08000f92:    803c        <.      STRH     r4,[r7,#0]
        0x08000f94:    f003f9de    ....    BL       $Ven$TT$L$$critical_section_end ; 0x8004354
        0x08000f98:    9a05        ..      LDR      r2,[sp,#0x14]
        0x08000f9a:    e00e        ..      B        0x8000fba ; dc_cal + 274
        0x08000f9c:    9a05        ..      LDR      r2,[sp,#0x14]
        0x08000f9e:    9e02        ..      LDR      r6,[sp,#8]
        0x08000fa0:    e003        ..      B        0x8000faa ; dc_cal + 258
        0x08000fa2:    9e02        ..      LDR      r6,[sp,#8]
        0x08000fa4:    1c71        q.      ADDS     r1,r6,#1
        0x08000fa6:    9a05        ..      LDR      r2,[sp,#0x14]
        0x08000fa8:    194d        M.      ADDS     r5,r1,r5
        0x08000faa:    1e51        Q.      SUBS     r1,r2,#1
        0x08000fac:    b2c9        ..      UXTB     r1,r1
        0x08000fae:    293d        =)      CMP      r1,#0x3d
        0x08000fb0:    d803        ..      BHI      0x8000fba ; dc_cal + 274
        0x08000fb2:    2800        .(      CMP      r0,#0
        0x08000fb4:    d403        ..      BMI      0x8000fbe ; dc_cal + 278
        0x08000fb6:    43f0        .C      MVNS     r0,r6
        0x08000fb8:    e002        ..      B        0x8000fc0 ; dc_cal + 280
        0x08000fba:    9904        ..      LDR      r1,[sp,#0x10]
        0x08000fbc:    e002        ..      B        0x8000fc4 ; dc_cal + 284
        0x08000fbe:    1c70        p.      ADDS     r0,r6,#1
        0x08000fc0:    9904        ..      LDR      r1,[sp,#0x10]
        0x08000fc2:    1882        ..      ADDS     r2,r0,r2
        0x08000fc4:    1e49        I.      SUBS     r1,r1,#1
        0x08000fc6:    0608        ..      LSLS     r0,r1,#24
        0x08000fc8:    d000        ..      BEQ      0x8000fcc ; dc_cal + 292
        0x08000fca:    e77b        {.      B        0x8000ec4 ; dc_cal + 28
        0x08000fcc:    b2e8        ..      UXTB     r0,r5
        0x08000fce:    b2d1        ..      UXTB     r1,r2
        0x08000fd0:    f002f828    ..(.    BL       radar_dcoc_set ; 0x8003024
        0x08000fd4:    a906        ..      ADD      r1,sp,#0x18
        0x08000fd6:    4620         F      MOV      r0,r4
        0x08000fd8:    f001fa2a    ..*.    BL       hal_fft_set_config ; 0x8002430
        0x08000fdc:    4d5b        [M      LDR      r5,[pc,#364] ; [0x800114c] = 0x20001a50
        0x08000fde:    cd02        ..      LDM      r5!,{r1}
        0x08000fe0:    b2e0        ..      UXTB     r0,r4
        0x08000fe2:    f000fd11    ....    BL       fft_adc_rdat_reg_set ; 0x8001a08
        0x08000fe6:    1c64        d.      ADDS     r4,r4,#1
        0x08000fe8:    2c03        .,      CMP      r4,#3
        0x08000fea:    d1f8        ..      BNE      0x8000fde ; dc_cal + 310
        0x08000fec:    2400        .$      MOVS     r4,#0
        0x08000fee:    4d58        XM      LDR      r5,[pc,#352] ; [0x8001150] = 0x200018e4
        0x08000ff0:    cd02        ..      LDM      r5!,{r1}
        0x08000ff2:    b2e0        ..      UXTB     r0,r4
        0x08000ff4:    f001ff7a    ..z.    BL       radar_chirp_num_set ; 0x8002eec
        0x08000ff8:    1c64        d.      ADDS     r4,r4,#1
        0x08000ffa:    2c08        .,      CMP      r4,#8
        0x08000ffc:    d1f8        ..      BNE      0x8000ff0 ; dc_cal + 328
        0x08000ffe:    2400        .$      MOVS     r4,#0
        0x08001000:    4d54        TM      LDR      r5,[pc,#336] ; [0x8001154] = 0x20001a80
        0x08001002:    cd02        ..      LDM      r5!,{r1}
        0x08001004:    b2e0        ..      UXTB     r0,r4
        0x08001006:    f002fef9    ....    BL       radar_tx_bpm_ctrl_set ; 0x8003dfc
        0x0800100a:    1c64        d.      ADDS     r4,r4,#1
        0x0800100c:    2c08        .,      CMP      r4,#8
        0x0800100e:    d1f8        ..      BNE      0x8001002 ; dc_cal + 346
        0x08001010:    2400        .$      MOVS     r4,#0
        0x08001012:    4d51        QM      LDR      r5,[pc,#324] ; [0x8001158] = 0x20001a60
        0x08001014:    cd02        ..      LDM      r5!,{r1}
        0x08001016:    b2e0        ..      UXTB     r0,r4
        0x08001018:    f002fed4    ....    BL       radar_subframe_repeat_times_set ; 0x8003dc4
        0x0800101c:    1c64        d.      ADDS     r4,r4,#1
        0x0800101e:    2c08        .,      CMP      r4,#8
        0x08001020:    d1f8        ..      BNE      0x8001014 ; dc_cal + 364
        0x08001022:    484e        NH      LDR      r0,[pc,#312] ; [0x800115c] = 0x20001a5c
        0x08001024:    7800        .x      LDRB     r0,[r0,#0]
        0x08001026:    f002fe71    ..q.    BL       radar_subframe_num_set ; 0x8003d0c
        0x0800102a:    484d        MH      LDR      r0,[pc,#308] ; [0x8001160] = 0x20001910
        0x0800102c:    6800        .h      LDR      r0,[r0,#0]
        0x0800102e:    f002f963    ..c.    BL       radar_frame_repeat_times_set ; 0x80032f8
        0x08001032:    4842        BH      LDR      r0,[pc,#264] ; [0x800113c] = 0x20001a4e
        0x08001034:    7800        .x      LDRB     r0,[r0,#0]
        0x08001036:    2801        .(      CMP      r0,#1
        0x08001038:    d001        ..      BEQ      0x800103e ; dc_cal + 406
        0x0800103a:    f002fe03    ....    BL       radar_rx_mxbuf_on ; 0x8003c44
        0x0800103e:    4842        BH      LDR      r0,[pc,#264] ; [0x8001148] = 0x20001a4f
        0x08001040:    7800        .x      LDRB     r0,[r0,#0]
        0x08001042:    2801        .(      CMP      r0,#1
        0x08001044:    d001        ..      BEQ      0x800104a ; dc_cal + 418
        0x08001046:    f002ff0b    ....    BL       radar_tx_pa_on ; 0x8003e60
        0x0800104a:    9800        ..      LDR      r0,[sp,#0]
        0x0800104c:    b2c0        ..      UXTB     r0,r0
        0x0800104e:    b00b        ..      ADD      sp,sp,#0x2c
        0x08001050:    bdf0        ..      POP      {r4-r7,pc}
        0x08001052:    46c0        .F      MOV      r8,r8
    $d.7
    __arm_cp.3_3
        0x08001054:    20001908    ...     DCD    536877320
    $t.0
    dc_cal_init
        0x08001058:    b570        p.      PUSH     {r4-r6,lr}
        0x0800105a:    b084        ..      SUB      sp,sp,#0x10
        0x0800105c:    7841        Ax      LDRB     r1,[r0,#1]
        0x0800105e:    4a37        7J      LDR      r2,[pc,#220] ; [0x800113c] = 0x20001a4e
        0x08001060:    7011        .p      STRB     r1,[r2,#0]
        0x08001062:    6841        Ah      LDR      r1,[r0,#4]
        0x08001064:    6882        .h      LDR      r2,[r0,#8]
        0x08001066:    4b36        6K      LDR      r3,[pc,#216] ; [0x8001140] = 0x2000190c
        0x08001068:    601a        .`      STR      r2,[r3,#0]
        0x0800106a:    4c36        6L      LDR      r4,[pc,#216] ; [0x8001144] = 0x200018dc
        0x0800106c:    6021        !`      STR      r1,[r4,#0]
        0x0800106e:    7800        .x      LDRB     r0,[r0,#0]
        0x08001070:    4935        5I      LDR      r1,[pc,#212] ; [0x8001148] = 0x20001a4f
        0x08001072:    7008        .p      STRB     r0,[r1,#0]
        0x08001074:    2500        .%      MOVS     r5,#0
        0x08001076:    4e35        5N      LDR      r6,[pc,#212] ; [0x800114c] = 0x20001a50
        0x08001078:    b2e8        ..      UXTB     r0,r5
        0x0800107a:    f000fcbf    ....    BL       fft_adc_rdat_reg_get ; 0x80019fc
        0x0800107e:    c601        ..      STM      r6!,{r0}
        0x08001080:    1c6d        m.      ADDS     r5,r5,#1
        0x08001082:    2d03        .-      CMP      r5,#3
        0x08001084:    d1f8        ..      BNE      0x8001078 ; dc_cal_init + 32
        0x08001086:    2500        .%      MOVS     r5,#0
        0x08001088:    4e31        1N      LDR      r6,[pc,#196] ; [0x8001150] = 0x200018e4
        0x0800108a:    b2e8        ..      UXTB     r0,r5
        0x0800108c:    f001ff28    ..(.    BL       radar_chirp_num_get ; 0x8002ee0
        0x08001090:    c601        ..      STM      r6!,{r0}
        0x08001092:    1c6d        m.      ADDS     r5,r5,#1
        0x08001094:    2d08        .-      CMP      r5,#8
        0x08001096:    d1f8        ..      BNE      0x800108a ; dc_cal_init + 50
        0x08001098:    2500        .%      MOVS     r5,#0
        0x0800109a:    4e2e        .N      LDR      r6,[pc,#184] ; [0x8001154] = 0x20001a80
        0x0800109c:    b2e8        ..      UXTB     r0,r5
        0x0800109e:    f002fea7    ....    BL       radar_tx_bpm_ctrl_get ; 0x8003df0
        0x080010a2:    c601        ..      STM      r6!,{r0}
        0x080010a4:    1c6d        m.      ADDS     r5,r5,#1
        0x080010a6:    2d08        .-      CMP      r5,#8
        0x080010a8:    d1f8        ..      BNE      0x800109c ; dc_cal_init + 68
        0x080010aa:    2500        .%      MOVS     r5,#0
        0x080010ac:    4e2a        *N      LDR      r6,[pc,#168] ; [0x8001158] = 0x20001a60
        0x080010ae:    b2e8        ..      UXTB     r0,r5
        0x080010b0:    f002fe80    ....    BL       radar_subframe_repeat_times_get ; 0x8003db4
        0x080010b4:    c601        ..      STM      r6!,{r0}
        0x080010b6:    1c6d        m.      ADDS     r5,r5,#1
        0x080010b8:    2d08        .-      CMP      r5,#8
        0x080010ba:    d1f8        ..      BNE      0x80010ae ; dc_cal_init + 86
        0x080010bc:    f002fe20    .. .    BL       radar_subframe_num_get ; 0x8003d00
        0x080010c0:    4926        &I      LDR      r1,[pc,#152] ; [0x800115c] = 0x20001a5c
        0x080010c2:    7008        .p      STRB     r0,[r1,#0]
        0x080010c4:    f002f912    ....    BL       radar_frame_repeat_times_get ; 0x80032ec
        0x080010c8:    4925        %I      LDR      r1,[pc,#148] ; [0x8001160] = 0x20001910
        0x080010ca:    6008        .`      STR      r0,[r1,#0]
        0x080010cc:    f002f86c    ..l.    BL       radar_filter_chirp_size_get ; 0x80031a8
        0x080010d0:    4669        iF      MOV      r1,sp
        0x080010d2:    2201        ."      MOVS     r2,#1
        0x080010d4:    804a        J.      STRH     r2,[r1,#2]
        0x080010d6:    0082        ..      LSLS     r2,r0,#2
        0x080010d8:    4b22        "K      LDR      r3,[pc,#136] ; [0x8001164] = 0x200018d8
        0x080010da:    601a        .`      STR      r2,[r3,#0]
        0x080010dc:    00c0        ..      LSLS     r0,r0,#3
        0x080010de:    1cc0        ..      ADDS     r0,r0,#3
        0x080010e0:    8008        ..      STRH     r0,[r1,#0]
        0x080010e2:    4821        !H      LDR      r0,[pc,#132] ; [0x8001168] = 0x8000a71
        0x080010e4:    9003        ..      STR      r0,[sp,#0xc]
        0x080010e6:    4821        !H      LDR      r0,[pc,#132] ; [0x800116c] = 0x8000a79
        0x080010e8:    9002        ..      STR      r0,[sp,#8]
        0x080010ea:    6820         h      LDR      r0,[r4,#0]
        0x080010ec:    9001        ..      STR      r0,[sp,#4]
        0x080010ee:    2400        .$      MOVS     r4,#0
        0x080010f0:    4620         F      MOV      r0,r4
        0x080010f2:    f001f99d    ....    BL       hal_fft_set_config ; 0x8002430
        0x080010f6:    b2e5        ..      UXTB     r5,r4
        0x080010f8:    2101        .!      MOVS     r1,#1
        0x080010fa:    4628        (F      MOV      r0,r5
        0x080010fc:    f001fef6    ....    BL       radar_chirp_num_set ; 0x8002eec
        0x08001100:    1c64        d.      ADDS     r4,r4,#1
        0x08001102:    2d07        .-      CMP      r5,#7
        0x08001104:    d3f7        ..      BCC      0x80010f6 ; dc_cal_init + 158
        0x08001106:    2500        .%      MOVS     r5,#0
        0x08001108:    b2ec        ..      UXTB     r4,r5
        0x0800110a:    2102        .!      MOVS     r1,#2
        0x0800110c:    4620         F      MOV      r0,r4
        0x0800110e:    f002fe75    ..u.    BL       radar_tx_bpm_ctrl_set ; 0x8003dfc
        0x08001112:    1c6d        m.      ADDS     r5,r5,#1
        0x08001114:    2c07        .,      CMP      r4,#7
        0x08001116:    d3f7        ..      BCC      0x8001108 ; dc_cal_init + 176
        0x08001118:    2500        .%      MOVS     r5,#0
        0x0800111a:    b2ec        ..      UXTB     r4,r5
        0x0800111c:    2101        .!      MOVS     r1,#1
        0x0800111e:    4620         F      MOV      r0,r4
        0x08001120:    f002fe50    ..P.    BL       radar_subframe_repeat_times_set ; 0x8003dc4
        0x08001124:    1c6d        m.      ADDS     r5,r5,#1
        0x08001126:    2c07        .,      CMP      r4,#7
        0x08001128:    d3f7        ..      BCC      0x800111a ; dc_cal_init + 194
        0x0800112a:    2401        .$      MOVS     r4,#1
        0x0800112c:    4620         F      MOV      r0,r4
        0x0800112e:    f002fded    ....    BL       radar_subframe_num_set ; 0x8003d0c
        0x08001132:    4620         F      MOV      r0,r4
        0x08001134:    f002f8e0    ....    BL       radar_frame_repeat_times_set ; 0x80032f8
        0x08001138:    b004        ..      ADD      sp,sp,#0x10
        0x0800113a:    bd70        p.      POP      {r4-r6,pc}
    $d.1
    __arm_cp.0_0
        0x0800113c:    20001a4e    N..     DCD    536877646
    __arm_cp.0_1
        0x08001140:    2000190c    ...     DCD    536877324
    __arm_cp.0_2
        0x08001144:    200018dc    ...     DCD    536877276
    __arm_cp.0_3
        0x08001148:    20001a4f    O..     DCD    536877647
    __arm_cp.0_4
        0x0800114c:    20001a50    P..     DCD    536877648
    __arm_cp.0_5
        0x08001150:    200018e4    ...     DCD    536877284
    __arm_cp.0_6
        0x08001154:    20001a80    ...     DCD    536877696
    __arm_cp.0_7
        0x08001158:    20001a60    `..     DCD    536877664
    __arm_cp.0_8
        0x0800115c:    20001a5c    \..     DCD    536877660
    __arm_cp.0_9
        0x08001160:    20001910    ...     DCD    536877328
    __arm_cp.0_10
        0x08001164:    200018d8    ...     DCD    536877272
    __arm_cp.0_11
        0x08001168:    08000a71    q...    DCD    134220401
    __arm_cp.0_12
        0x0800116c:    08000a79    y...    DCD    134220409
    $t.79
    dcdc_vout_increase
        0x08001170:    4803        .H      LDR      r0,[pc,#12] ; [0x8001180] = 0x40103456
        0x08001172:    7801        .x      LDRB     r1,[r0,#0]
        0x08001174:    22f0        ."      MOVS     r2,#0xf0
        0x08001176:    400a        .@      ANDS     r2,r2,r1
        0x08001178:    320a        .2      ADDS     r2,r2,#0xa
        0x0800117a:    7002        .p      STRB     r2,[r0,#0]
        0x0800117c:    4770        pG      BX       lr
        0x0800117e:    46c0        .F      MOV      r8,r8
    $d.80
    __arm_cp.40_0
        0x08001180:    40103456    V4.@    DCD    1074803798
    $t
    delay_us
        0x08001184:    b580        ..      PUSH     {r7,lr}
        0x08001186:    f001f903    ....    BL       hal_dualtimer_delay_us ; 0x8002390
        0x0800118a:    bd80        ..      POP      {r7,pc}
    $t.20
    dma_clear_block_done_flag
        0x0800118c:    0049        I.      LSLS     r1,r1,#1
        0x0800118e:    4ad8        .J      LDR      r2,[pc,#864] ; [0x80014f0] = 0x8004544
        0x08001190:    5a51        QZ      LDRH     r1,[r2,r1]
        0x08001192:    1808        ..      ADDS     r0,r1,r0
        0x08001194:    69c1        .i      LDR      r1,[r0,#0x1c]
        0x08001196:    6982        .i      LDR      r2,[r0,#0x18]
        0x08001198:    6182        .a      STR      r2,[r0,#0x18]
        0x0800119a:    2201        ."      MOVS     r2,#1
        0x0800119c:    0312        ..      LSLS     r2,r2,#12
        0x0800119e:    4391        .C      BICS     r1,r1,r2
        0x080011a0:    61c1        .a      STR      r1,[r0,#0x1c]
        0x080011a2:    4770        pG      BX       lr
    dma_clear_it_block
        0x080011a4:    4a4e        NJ      LDR      r2,[pc,#312] ; [0x80012e0] = 0x8004530
        0x080011a6:    5c51        Q\      LDRB     r1,[r2,r1]
        0x080011a8:    220d        ."      MOVS     r2,#0xd
        0x080011aa:    0192        ..      LSLS     r2,r2,#6
        0x080011ac:    5081        .P      STR      r1,[r0,r2]
        0x080011ae:    1880        ..      ADDS     r0,r0,r2
        0x080011b0:    2100        .!      MOVS     r1,#0
        0x080011b2:    6041        A`      STR      r1,[r0,#4]
        0x080011b4:    4770        pG      BX       lr
        0x080011b6:    46c0        .F      MOV      r8,r8
    dma_clear_it_dst_tran
        0x080011b8:    4a49        IJ      LDR      r2,[pc,#292] ; [0x80012e0] = 0x8004530
        0x080011ba:    5c51        Q\      LDRB     r1,[r2,r1]
        0x080011bc:    2235        5"      MOVS     r2,#0x35
        0x080011be:    0112        ..      LSLS     r2,r2,#4
        0x080011c0:    5081        .P      STR      r1,[r0,r2]
        0x080011c2:    1880        ..      ADDS     r0,r0,r2
        0x080011c4:    2100        .!      MOVS     r1,#0
        0x080011c6:    6041        A`      STR      r1,[r0,#4]
        0x080011c8:    4770        pG      BX       lr
        0x080011ca:    46c0        .F      MOV      r8,r8
    dma_clear_it_error
        0x080011cc:    4a44        DJ      LDR      r2,[pc,#272] ; [0x80012e0] = 0x8004530
        0x080011ce:    5c51        Q\      LDRB     r1,[r2,r1]
        0x080011d0:    226b        k"      MOVS     r2,#0x6b
        0x080011d2:    00d2        ..      LSLS     r2,r2,#3
        0x080011d4:    5081        .P      STR      r1,[r0,r2]
        0x080011d6:    1880        ..      ADDS     r0,r0,r2
        0x080011d8:    2100        .!      MOVS     r1,#0
        0x080011da:    6041        A`      STR      r1,[r0,#4]
        0x080011dc:    4770        pG      BX       lr
        0x080011de:    46c0        .F      MOV      r8,r8
    dma_clear_it_src_tran
        0x080011e0:    4a3f        ?J      LDR      r2,[pc,#252] ; [0x80012e0] = 0x8004530
        0x080011e2:    5c51        Q\      LDRB     r1,[r2,r1]
        0x080011e4:    2269        i"      MOVS     r2,#0x69
        0x080011e6:    00d2        ..      LSLS     r2,r2,#3
        0x080011e8:    5081        .P      STR      r1,[r0,r2]
        0x080011ea:    1880        ..      ADDS     r0,r0,r2
        0x080011ec:    2100        .!      MOVS     r1,#0
        0x080011ee:    6041        A`      STR      r1,[r0,#4]
        0x080011f0:    4770        pG      BX       lr
        0x080011f2:    46c0        .F      MOV      r8,r8
    dma_clear_it_tfr
        0x080011f4:    4a3a        :J      LDR      r2,[pc,#232] ; [0x80012e0] = 0x8004530
        0x080011f6:    5c51        Q\      LDRB     r1,[r2,r1]
        0x080011f8:    2267        g"      MOVS     r2,#0x67
        0x080011fa:    00d2        ..      LSLS     r2,r2,#3
        0x080011fc:    5081        .P      STR      r1,[r0,r2]
        0x080011fe:    1880        ..      ADDS     r0,r0,r2
        0x08001200:    2100        .!      MOVS     r1,#0
        0x08001202:    6041        A`      STR      r1,[r0,#4]
        0x08001204:    4770        pG      BX       lr
        0x08001206:    46c0        .F      MOV      r8,r8
    dma_disable_channel
        0x08001208:    4a35        5J      LDR      r2,[pc,#212] ; [0x80012e0] = 0x8004530
        0x0800120a:    5c51        Q\      LDRB     r1,[r2,r1]
        0x0800120c:    0209        ..      LSLS     r1,r1,#8
        0x0800120e:    221d        ."      MOVS     r2,#0x1d
        0x08001210:    0152        R.      LSLS     r2,r2,#5
        0x08001212:    5081        .P      STR      r1,[r0,r2]
        0x08001214:    1880        ..      ADDS     r0,r0,r2
        0x08001216:    2100        .!      MOVS     r1,#0
        0x08001218:    6041        A`      STR      r1,[r0,#4]
        0x0800121a:    4770        pG      BX       lr
    dma_disable_it_block
        0x0800121c:    4a30        0J      LDR      r2,[pc,#192] ; [0x80012e0] = 0x8004530
        0x0800121e:    5c51        Q\      LDRB     r1,[r2,r1]
        0x08001220:    0209        ..      LSLS     r1,r1,#8
        0x08001222:    2263        c"      MOVS     r2,#0x63
        0x08001224:    00d2        ..      LSLS     r2,r2,#3
        0x08001226:    5081        .P      STR      r1,[r0,r2]
        0x08001228:    1880        ..      ADDS     r0,r0,r2
        0x0800122a:    2100        .!      MOVS     r1,#0
        0x0800122c:    6041        A`      STR      r1,[r0,#4]
        0x0800122e:    4770        pG      BX       lr
    dma_disable_it_dst_tran
        0x08001230:    4a2b        +J      LDR      r2,[pc,#172] ; [0x80012e0] = 0x8004530
        0x08001232:    5c51        Q\      LDRB     r1,[r2,r1]
        0x08001234:    0209        ..      LSLS     r1,r1,#8
        0x08001236:    2265        e"      MOVS     r2,#0x65
        0x08001238:    00d2        ..      LSLS     r2,r2,#3
        0x0800123a:    5081        .P      STR      r1,[r0,r2]
        0x0800123c:    1880        ..      ADDS     r0,r0,r2
        0x0800123e:    2100        .!      MOVS     r1,#0
        0x08001240:    6041        A`      STR      r1,[r0,#4]
        0x08001242:    4770        pG      BX       lr
    dma_disable_it_error
        0x08001244:    4a26        &J      LDR      r2,[pc,#152] ; [0x80012e0] = 0x8004530
        0x08001246:    5c51        Q\      LDRB     r1,[r2,r1]
        0x08001248:    0209        ..      LSLS     r1,r1,#8
        0x0800124a:    2233        3"      MOVS     r2,#0x33
        0x0800124c:    0112        ..      LSLS     r2,r2,#4
        0x0800124e:    5081        .P      STR      r1,[r0,r2]
        0x08001250:    1880        ..      ADDS     r0,r0,r2
        0x08001252:    2100        .!      MOVS     r1,#0
        0x08001254:    6041        A`      STR      r1,[r0,#4]
        0x08001256:    4770        pG      BX       lr
    dma_disable_it_src_tran
        0x08001258:    4a21        !J      LDR      r2,[pc,#132] ; [0x80012e0] = 0x8004530
        0x0800125a:    5c51        Q\      LDRB     r1,[r2,r1]
        0x0800125c:    0209        ..      LSLS     r1,r1,#8
        0x0800125e:    2219        ."      MOVS     r2,#0x19
        0x08001260:    0152        R.      LSLS     r2,r2,#5
        0x08001262:    5081        .P      STR      r1,[r0,r2]
        0x08001264:    1880        ..      ADDS     r0,r0,r2
        0x08001266:    2100        .!      MOVS     r1,#0
        0x08001268:    6041        A`      STR      r1,[r0,#4]
        0x0800126a:    4770        pG      BX       lr
    dma_disable_it_tfr
        0x0800126c:    4a1c        .J      LDR      r2,[pc,#112] ; [0x80012e0] = 0x8004530
        0x0800126e:    5c51        Q\      LDRB     r1,[r2,r1]
        0x08001270:    0209        ..      LSLS     r1,r1,#8
        0x08001272:    2231        1"      MOVS     r2,#0x31
        0x08001274:    0112        ..      LSLS     r2,r2,#4
        0x08001276:    5081        .P      STR      r1,[r0,r2]
        0x08001278:    1880        ..      ADDS     r0,r0,r2
        0x0800127a:    2100        .!      MOVS     r1,#0
        0x0800127c:    6041        A`      STR      r1,[r0,#4]
        0x0800127e:    4770        pG      BX       lr
    dma_enable_channel
        0x08001280:    4a17        .J      LDR      r2,[pc,#92] ; [0x80012e0] = 0x8004530
        0x08001282:    5c51        Q\      LDRB     r1,[r2,r1]
        0x08001284:    020a        ..      LSLS     r2,r1,#8
        0x08001286:    1851        Q.      ADDS     r1,r2,r1
        0x08001288:    221d        ."      MOVS     r2,#0x1d
        0x0800128a:    0152        R.      LSLS     r2,r2,#5
        0x0800128c:    5081        .P      STR      r1,[r0,r2]
        0x0800128e:    1880        ..      ADDS     r0,r0,r2
        0x08001290:    2100        .!      MOVS     r1,#0
        0x08001292:    6041        A`      STR      r1,[r0,#4]
        0x08001294:    4770        pG      BX       lr
        0x08001296:    46c0        .F      MOV      r8,r8
    dma_enable_global
        0x08001298:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x0800129a:    2173        s!      MOVS     r1,#0x73
        0x0800129c:    00c9        ..      LSLS     r1,r1,#3
        0x0800129e:    1842        B.      ADDS     r2,r0,r1
        0x080012a0:    6853        Sh      LDR      r3,[r2,#4]
        0x080012a2:    5844        DX      LDR      r4,[r0,r1]
        0x080012a4:    2501        .%      MOVS     r5,#1
        0x080012a6:    4325        %C      ORRS     r5,r5,r4
        0x080012a8:    5045        EP      STR      r5,[r0,r1]
        0x080012aa:    6053        S`      STR      r3,[r2,#4]
        0x080012ac:    bdb0        ..      POP      {r4,r5,r7,pc}
        0x080012ae:    0000        ..      MOVS     r0,r0
    dma_get_raw_tfr
        0x080012b0:    220b        ."      MOVS     r2,#0xb
        0x080012b2:    0192        ..      LSLS     r2,r2,#6
        0x080012b4:    1883        ..      ADDS     r3,r0,r2
        0x080012b6:    685b        [h      LDR      r3,[r3,#4]
        0x080012b8:    4b09        .K      LDR      r3,[pc,#36] ; [0x80012e0] = 0x8004530
        0x080012ba:    5c59        Y\      LDRB     r1,[r3,r1]
        0x080012bc:    5880        .X      LDR      r0,[r0,r2]
        0x080012be:    4008        .@      ANDS     r0,r0,r1
        0x080012c0:    1e41        A.      SUBS     r1,r0,#1
        0x080012c2:    4188        .A      SBCS     r0,r0,r1
        0x080012c4:    4770        pG      BX       lr
        0x080012c6:    46c0        .F      MOV      r8,r8
    dma_is_active_channel
        0x080012c8:    221d        ."      MOVS     r2,#0x1d
        0x080012ca:    0152        R.      LSLS     r2,r2,#5
        0x080012cc:    1883        ..      ADDS     r3,r0,r2
        0x080012ce:    685b        [h      LDR      r3,[r3,#4]
        0x080012d0:    4b03        .K      LDR      r3,[pc,#12] ; [0x80012e0] = 0x8004530
        0x080012d2:    5c59        Y\      LDRB     r1,[r3,r1]
        0x080012d4:    5880        .X      LDR      r0,[r0,r2]
        0x080012d6:    4008        .@      ANDS     r0,r0,r1
        0x080012d8:    1e41        A.      SUBS     r1,r0,#1
        0x080012da:    4188        .A      SBCS     r0,r0,r1
        0x080012dc:    4770        pG      BX       lr
        0x080012de:    46c0        .F      MOV      r8,r8
    $d.255
    __arm_cp.129_0
        0x080012e0:    08004530    0E..    DCD    134235440
    $t.24
    dma_set_block_transfer_size
        0x080012e4:    0049        I.      LSLS     r1,r1,#1
        0x080012e6:    4bde        .K      LDR      r3,[pc,#888] ; [0x8001660] = 0x8004544
        0x080012e8:    5a59        YZ      LDRH     r1,[r3,r1]
        0x080012ea:    1808        ..      ADDS     r0,r1,r0
        0x080012ec:    69c1        .i      LDR      r1,[r0,#0x1c]
        0x080012ee:    6983        .i      LDR      r3,[r0,#0x18]
        0x080012f0:    6183        .a      STR      r3,[r0,#0x18]
        0x080012f2:    4b03        .K      LDR      r3,[pc,#12] ; [0x8001300] = 0xfff
        0x080012f4:    4013        .@      ANDS     r3,r3,r2
        0x080012f6:    4a03        .J      LDR      r2,[pc,#12] ; [0x8001304] = 0xfffff000
        0x080012f8:    400a        .@      ANDS     r2,r2,r1
        0x080012fa:    18d1        ..      ADDS     r1,r2,r3
        0x080012fc:    61c1        .a      STR      r1,[r0,#0x1c]
        0x080012fe:    4770        pG      BX       lr
    $d.25
    __arm_cp.12_1
        0x08001300:    00000fff    ....    DCD    4095
    __arm_cp.12_2
        0x08001304:    fffff000    ....    DCD    4294963200
    $t.170
    dma_set_channel_priority
        0x08001308:    0049        I.      LSLS     r1,r1,#1
        0x0800130a:    4bde        .K      LDR      r3,[pc,#888] ; [0x8001684] = 0x8004544
        0x0800130c:    5a59        YZ      LDRH     r1,[r3,r1]
        0x0800130e:    1808        ..      ADDS     r0,r1,r0
        0x08001310:    6c01        .l      LDR      r1,[r0,#0x40]
        0x08001312:    6c43        Cl      LDR      r3,[r0,#0x44]
        0x08001314:    6443        Cd      STR      r3,[r0,#0x44]
        0x08001316:    23e0        .#      MOVS     r3,#0xe0
        0x08001318:    4399        .C      BICS     r1,r1,r3
        0x0800131a:    0752        R.      LSLS     r2,r2,#29
        0x0800131c:    0e12        ..      LSRS     r2,r2,#24
        0x0800131e:    1889        ..      ADDS     r1,r1,r2
        0x08001320:    6401        .d      STR      r1,[r0,#0x40]
        0x08001322:    4770        pG      BX       lr
    dma_set_dst_addr
        0x08001324:    0049        I.      LSLS     r1,r1,#1
        0x08001326:    4be0        .K      LDR      r3,[pc,#896] ; [0x80016a8] = 0x8004544
        0x08001328:    5a59        YZ      LDRH     r1,[r3,r1]
        0x0800132a:    1808        ..      ADDS     r0,r1,r0
        0x0800132c:    6881        .h      LDR      r1,[r0,#8]
        0x0800132e:    68c1        .h      LDR      r1,[r0,#0xc]
        0x08001330:    60c1        .`      STR      r1,[r0,#0xc]
        0x08001332:    6082        .`      STR      r2,[r0,#8]
        0x08001334:    4770        pG      BX       lr
        0x08001336:    46c0        .F      MOV      r8,r8
    dma_set_dst_addr_inc
        0x08001338:    0049        I.      LSLS     r1,r1,#1
        0x0800133a:    4be1        .K      LDR      r3,[pc,#900] ; [0x80016c0] = 0x8004544
        0x0800133c:    5a59        YZ      LDRH     r1,[r3,r1]
        0x0800133e:    1808        ..      ADDS     r0,r1,r0
        0x08001340:    6981        .i      LDR      r1,[r0,#0x18]
        0x08001342:    69c3        .i      LDR      r3,[r0,#0x1c]
        0x08001344:    61c3        .a      STR      r3,[r0,#0x1c]
        0x08001346:    2303        .#      MOVS     r3,#3
        0x08001348:    01db        ..      LSLS     r3,r3,#7
        0x0800134a:    4399        .C      BICS     r1,r1,r3
        0x0800134c:    0792        ..      LSLS     r2,r2,#30
        0x0800134e:    0dd2        ..      LSRS     r2,r2,#23
        0x08001350:    1889        ..      ADDS     r1,r1,r2
        0x08001352:    6181        .a      STR      r1,[r0,#0x18]
        0x08001354:    4770        pG      BX       lr
        0x08001356:    46c0        .F      MOV      r8,r8
    dma_set_dst_burst_length
        0x08001358:    0049        I.      LSLS     r1,r1,#1
        0x0800135a:    4be1        .K      LDR      r3,[pc,#900] ; [0x80016e0] = 0x8004544
        0x0800135c:    5a59        YZ      LDRH     r1,[r3,r1]
        0x0800135e:    1808        ..      ADDS     r0,r1,r0
        0x08001360:    6981        .i      LDR      r1,[r0,#0x18]
        0x08001362:    69c3        .i      LDR      r3,[r0,#0x1c]
        0x08001364:    61c3        .a      STR      r3,[r0,#0x1c]
        0x08001366:    2307        .#      MOVS     r3,#7
        0x08001368:    02db        ..      LSLS     r3,r3,#11
        0x0800136a:    4399        .C      BICS     r1,r1,r3
        0x0800136c:    0752        R.      LSLS     r2,r2,#29
        0x0800136e:    0c92        ..      LSRS     r2,r2,#18
        0x08001370:    1889        ..      ADDS     r1,r1,r2
        0x08001372:    6181        .a      STR      r1,[r0,#0x18]
        0x08001374:    4770        pG      BX       lr
        0x08001376:    46c0        .F      MOV      r8,r8
    dma_set_dst_handshake_if
        0x08001378:    0049        I.      LSLS     r1,r1,#1
        0x0800137a:    4be1        .K      LDR      r3,[pc,#900] ; [0x8001700] = 0x8004544
        0x0800137c:    5a59        YZ      LDRH     r1,[r3,r1]
        0x0800137e:    1808        ..      ADDS     r0,r1,r0
        0x08001380:    6c41        Al      LDR      r1,[r0,#0x44]
        0x08001382:    6c03        .l      LDR      r3,[r0,#0x40]
        0x08001384:    6403        .d      STR      r3,[r0,#0x40]
        0x08001386:    230f        .#      MOVS     r3,#0xf
        0x08001388:    02db        ..      LSLS     r3,r3,#11
        0x0800138a:    4399        .C      BICS     r1,r1,r3
        0x0800138c:    0712        ..      LSLS     r2,r2,#28
        0x0800138e:    0c52        R.      LSRS     r2,r2,#17
        0x08001390:    1889        ..      ADDS     r1,r1,r2
        0x08001392:    6441        Ad      STR      r1,[r0,#0x44]
        0x08001394:    4770        pG      BX       lr
        0x08001396:    46c0        .F      MOV      r8,r8
    dma_set_dst_handshake_polarity
        0x08001398:    0049        I.      LSLS     r1,r1,#1
        0x0800139a:    4bd9        .K      LDR      r3,[pc,#868] ; [0x8001700] = 0x8004544
        0x0800139c:    5a59        YZ      LDRH     r1,[r3,r1]
        0x0800139e:    1808        ..      ADDS     r0,r1,r0
        0x080013a0:    6c01        .l      LDR      r1,[r0,#0x40]
        0x080013a2:    6c43        Cl      LDR      r3,[r0,#0x44]
        0x080013a4:    6443        Cd      STR      r3,[r0,#0x44]
        0x080013a6:    2301        .#      MOVS     r3,#1
        0x080013a8:    049b        ..      LSLS     r3,r3,#18
        0x080013aa:    4399        .C      BICS     r1,r1,r3
        0x080013ac:    07d2        ..      LSLS     r2,r2,#31
        0x080013ae:    0b52        R.      LSRS     r2,r2,#13
        0x080013b0:    1889        ..      ADDS     r1,r1,r2
        0x080013b2:    6401        .d      STR      r1,[r0,#0x40]
        0x080013b4:    4770        pG      BX       lr
        0x080013b6:    46c0        .F      MOV      r8,r8
    dma_set_dst_handshake_type
        0x080013b8:    0049        I.      LSLS     r1,r1,#1
        0x080013ba:    4bd1        .K      LDR      r3,[pc,#836] ; [0x8001700] = 0x8004544
        0x080013bc:    5a59        YZ      LDRH     r1,[r3,r1]
        0x080013be:    1808        ..      ADDS     r0,r1,r0
        0x080013c0:    6c01        .l      LDR      r1,[r0,#0x40]
        0x080013c2:    6c43        Cl      LDR      r3,[r0,#0x44]
        0x080013c4:    6443        Cd      STR      r3,[r0,#0x44]
        0x080013c6:    2301        .#      MOVS     r3,#1
        0x080013c8:    029b        ..      LSLS     r3,r3,#10
        0x080013ca:    4399        .C      BICS     r1,r1,r3
        0x080013cc:    07d2        ..      LSLS     r2,r2,#31
        0x080013ce:    0d52        R.      LSRS     r2,r2,#21
        0x080013d0:    1889        ..      ADDS     r1,r1,r2
        0x080013d2:    6401        .d      STR      r1,[r0,#0x40]
        0x080013d4:    4770        pG      BX       lr
        0x080013d6:    46c0        .F      MOV      r8,r8
    dma_set_dst_linked_list_en
        0x080013d8:    0049        I.      LSLS     r1,r1,#1
        0x080013da:    4bc9        .K      LDR      r3,[pc,#804] ; [0x8001700] = 0x8004544
        0x080013dc:    5a59        YZ      LDRH     r1,[r3,r1]
        0x080013de:    1808        ..      ADDS     r0,r1,r0
        0x080013e0:    6981        .i      LDR      r1,[r0,#0x18]
        0x080013e2:    69c3        .i      LDR      r3,[r0,#0x1c]
        0x080013e4:    61c3        .a      STR      r3,[r0,#0x1c]
        0x080013e6:    2301        .#      MOVS     r3,#1
        0x080013e8:    06db        ..      LSLS     r3,r3,#27
        0x080013ea:    4399        .C      BICS     r1,r1,r3
        0x080013ec:    07d2        ..      LSLS     r2,r2,#31
        0x080013ee:    0912        ..      LSRS     r2,r2,#4
        0x080013f0:    1889        ..      ADDS     r1,r1,r2
        0x080013f2:    6181        .a      STR      r1,[r0,#0x18]
        0x080013f4:    4770        pG      BX       lr
        0x080013f6:    46c0        .F      MOV      r8,r8
    dma_set_dst_reload_en
        0x080013f8:    0049        I.      LSLS     r1,r1,#1
        0x080013fa:    4bc1        .K      LDR      r3,[pc,#772] ; [0x8001700] = 0x8004544
        0x080013fc:    5a59        YZ      LDRH     r1,[r3,r1]
        0x080013fe:    1808        ..      ADDS     r0,r1,r0
        0x08001400:    6c01        .l      LDR      r1,[r0,#0x40]
        0x08001402:    6c43        Cl      LDR      r3,[r0,#0x44]
        0x08001404:    6443        Cd      STR      r3,[r0,#0x44]
        0x08001406:    2301        .#      MOVS     r3,#1
        0x08001408:    07db        ..      LSLS     r3,r3,#31
        0x0800140a:    4399        .C      BICS     r1,r1,r3
        0x0800140c:    07d2        ..      LSLS     r2,r2,#31
        0x0800140e:    1889        ..      ADDS     r1,r1,r2
        0x08001410:    6401        .d      STR      r1,[r0,#0x40]
        0x08001412:    4770        pG      BX       lr
    dma_set_dst_scatter_cnt
        0x08001414:    0049        I.      LSLS     r1,r1,#1
        0x08001416:    4bba        .K      LDR      r3,[pc,#744] ; [0x8001700] = 0x8004544
        0x08001418:    5a59        YZ      LDRH     r1,[r3,r1]
        0x0800141a:    1808        ..      ADDS     r0,r1,r0
        0x0800141c:    6d01        .m      LDR      r1,[r0,#0x50]
        0x0800141e:    6d43        Cm      LDR      r3,[r0,#0x54]
        0x08001420:    6543        Ce      STR      r3,[r0,#0x54]
        0x08001422:    4b75        uK      LDR      r3,[pc,#468] ; [0x80015f8] = 0xfffff
        0x08001424:    400b        .@      ANDS     r3,r3,r1
        0x08001426:    0511        ..      LSLS     r1,r2,#20
        0x08001428:    1859        Y.      ADDS     r1,r3,r1
        0x0800142a:    6501        .e      STR      r1,[r0,#0x50]
        0x0800142c:    4770        pG      BX       lr
        0x0800142e:    46c0        .F      MOV      r8,r8
    dma_set_dst_scatter_en
        0x08001430:    0049        I.      LSLS     r1,r1,#1
        0x08001432:    4bb3        .K      LDR      r3,[pc,#716] ; [0x8001700] = 0x8004544
        0x08001434:    5a59        YZ      LDRH     r1,[r3,r1]
        0x08001436:    1808        ..      ADDS     r0,r1,r0
        0x08001438:    6981        .i      LDR      r1,[r0,#0x18]
        0x0800143a:    69c3        .i      LDR      r3,[r0,#0x1c]
        0x0800143c:    61c3        .a      STR      r3,[r0,#0x1c]
        0x0800143e:    2301        .#      MOVS     r3,#1
        0x08001440:    049b        ..      LSLS     r3,r3,#18
        0x08001442:    4399        .C      BICS     r1,r1,r3
        0x08001444:    07d2        ..      LSLS     r2,r2,#31
        0x08001446:    0b52        R.      LSRS     r2,r2,#13
        0x08001448:    1889        ..      ADDS     r1,r1,r2
        0x0800144a:    6181        .a      STR      r1,[r0,#0x18]
        0x0800144c:    4770        pG      BX       lr
        0x0800144e:    46c0        .F      MOV      r8,r8
    dma_set_dst_scatter_interval
        0x08001450:    0049        I.      LSLS     r1,r1,#1
        0x08001452:    4bab        .K      LDR      r3,[pc,#684] ; [0x8001700] = 0x8004544
        0x08001454:    5a59        YZ      LDRH     r1,[r3,r1]
        0x08001456:    1808        ..      ADDS     r0,r1,r0
        0x08001458:    6d01        .m      LDR      r1,[r0,#0x50]
        0x0800145a:    6d43        Cm      LDR      r3,[r0,#0x54]
        0x0800145c:    6543        Ce      STR      r3,[r0,#0x54]
        0x0800145e:    4b66        fK      LDR      r3,[pc,#408] ; [0x80015f8] = 0xfffff
        0x08001460:    4013        .@      ANDS     r3,r3,r2
        0x08001462:    4a66        fJ      LDR      r2,[pc,#408] ; [0x80015fc] = 0xfff00000
        0x08001464:    400a        .@      ANDS     r2,r2,r1
        0x08001466:    18d1        ..      ADDS     r1,r2,r3
        0x08001468:    6501        .e      STR      r1,[r0,#0x50]
        0x0800146a:    4770        pG      BX       lr
    dma_set_dst_status_addr
        0x0800146c:    0049        I.      LSLS     r1,r1,#1
        0x0800146e:    4ba4        .K      LDR      r3,[pc,#656] ; [0x8001700] = 0x8004544
        0x08001470:    5a59        YZ      LDRH     r1,[r3,r1]
        0x08001472:    1808        ..      ADDS     r0,r1,r0
        0x08001474:    6b81        .k      LDR      r1,[r0,#0x38]
        0x08001476:    6bc1        .k      LDR      r1,[r0,#0x3c]
        0x08001478:    63c1        .c      STR      r1,[r0,#0x3c]
        0x0800147a:    6382        .c      STR      r2,[r0,#0x38]
        0x0800147c:    4770        pG      BX       lr
        0x0800147e:    46c0        .F      MOV      r8,r8
    dma_set_dst_status_update_en
        0x08001480:    0049        I.      LSLS     r1,r1,#1
        0x08001482:    4b9f        .K      LDR      r3,[pc,#636] ; [0x8001700] = 0x8004544
        0x08001484:    5a59        YZ      LDRH     r1,[r3,r1]
        0x08001486:    1808        ..      ADDS     r0,r1,r0
        0x08001488:    6c41        Al      LDR      r1,[r0,#0x44]
        0x0800148a:    6c03        .l      LDR      r3,[r0,#0x40]
        0x0800148c:    6403        .d      STR      r3,[r0,#0x40]
        0x0800148e:    2320         #      MOVS     r3,#0x20
        0x08001490:    4399        .C      BICS     r1,r1,r3
        0x08001492:    07d2        ..      LSLS     r2,r2,#31
        0x08001494:    0e92        ..      LSRS     r2,r2,#26
        0x08001496:    1889        ..      ADDS     r1,r1,r2
        0x08001498:    6441        Ad      STR      r1,[r0,#0x44]
        0x0800149a:    4770        pG      BX       lr
    dma_set_dst_tr_width
        0x0800149c:    0049        I.      LSLS     r1,r1,#1
        0x0800149e:    4b98        .K      LDR      r3,[pc,#608] ; [0x8001700] = 0x8004544
        0x080014a0:    5a59        YZ      LDRH     r1,[r3,r1]
        0x080014a2:    1808        ..      ADDS     r0,r1,r0
        0x080014a4:    6981        .i      LDR      r1,[r0,#0x18]
        0x080014a6:    69c3        .i      LDR      r3,[r0,#0x1c]
        0x080014a8:    61c3        .a      STR      r3,[r0,#0x1c]
        0x080014aa:    230e        .#      MOVS     r3,#0xe
        0x080014ac:    4399        .C      BICS     r1,r1,r3
        0x080014ae:    0752        R.      LSLS     r2,r2,#29
        0x080014b0:    0f12        ..      LSRS     r2,r2,#28
        0x080014b2:    1889        ..      ADDS     r1,r1,r2
        0x080014b4:    6181        .a      STR      r1,[r0,#0x18]
        0x080014b6:    4770        pG      BX       lr
    dma_set_fifo_mode
        0x080014b8:    0049        I.      LSLS     r1,r1,#1
        0x080014ba:    4b91        .K      LDR      r3,[pc,#580] ; [0x8001700] = 0x8004544
        0x080014bc:    5a59        YZ      LDRH     r1,[r3,r1]
        0x080014be:    1808        ..      ADDS     r0,r1,r0
        0x080014c0:    6c41        Al      LDR      r1,[r0,#0x44]
        0x080014c2:    6c03        .l      LDR      r3,[r0,#0x40]
        0x080014c4:    6403        .d      STR      r3,[r0,#0x40]
        0x080014c6:    2302        .#      MOVS     r3,#2
        0x080014c8:    4399        .C      BICS     r1,r1,r3
        0x080014ca:    07d2        ..      LSLS     r2,r2,#31
        0x080014cc:    0f92        ..      LSRS     r2,r2,#30
        0x080014ce:    1889        ..      ADDS     r1,r1,r2
        0x080014d0:    6441        Ad      STR      r1,[r0,#0x44]
        0x080014d2:    4770        pG      BX       lr
    dma_set_flow_control_mode
        0x080014d4:    0049        I.      LSLS     r1,r1,#1
        0x080014d6:    4b8a        .K      LDR      r3,[pc,#552] ; [0x8001700] = 0x8004544
        0x080014d8:    5a59        YZ      LDRH     r1,[r3,r1]
        0x080014da:    1808        ..      ADDS     r0,r1,r0
        0x080014dc:    6c41        Al      LDR      r1,[r0,#0x44]
        0x080014de:    6c03        .l      LDR      r3,[r0,#0x40]
        0x080014e0:    6403        .d      STR      r3,[r0,#0x40]
        0x080014e2:    2301        .#      MOVS     r3,#1
        0x080014e4:    401a        .@      ANDS     r2,r2,r3
        0x080014e6:    4399        .C      BICS     r1,r1,r3
        0x080014e8:    1889        ..      ADDS     r1,r1,r2
        0x080014ea:    6441        Ad      STR      r1,[r0,#0x44]
        0x080014ec:    4770        pG      BX       lr
        0x080014ee:    46c0        .F      MOV      r8,r8
    $d.137
    __arm_cp.68_0
        0x080014f0:    08004544    DE..    DCD    134235460
    $t.28
    dma_set_flowctrl
        0x080014f4:    0049        I.      LSLS     r1,r1,#1
        0x080014f6:    4b82        .K      LDR      r3,[pc,#520] ; [0x8001700] = 0x8004544
        0x080014f8:    5a59        YZ      LDRH     r1,[r3,r1]
        0x080014fa:    1808        ..      ADDS     r0,r1,r0
        0x080014fc:    6981        .i      LDR      r1,[r0,#0x18]
        0x080014fe:    69c3        .i      LDR      r3,[r0,#0x1c]
        0x08001500:    61c3        .a      STR      r3,[r0,#0x1c]
        0x08001502:    2307        .#      MOVS     r3,#7
        0x08001504:    051b        ..      LSLS     r3,r3,#20
        0x08001506:    4399        .C      BICS     r1,r1,r3
        0x08001508:    0752        R.      LSLS     r2,r2,#29
        0x0800150a:    0a52        R.      LSRS     r2,r2,#9
        0x0800150c:    1889        ..      ADDS     r1,r1,r2
        0x0800150e:    6181        .a      STR      r1,[r0,#0x18]
        0x08001510:    4770        pG      BX       lr
        0x08001512:    46c0        .F      MOV      r8,r8
    dma_set_int_en
        0x08001514:    0049        I.      LSLS     r1,r1,#1
        0x08001516:    4b7a        zK      LDR      r3,[pc,#488] ; [0x8001700] = 0x8004544
        0x08001518:    5a59        YZ      LDRH     r1,[r3,r1]
        0x0800151a:    1808        ..      ADDS     r0,r1,r0
        0x0800151c:    6981        .i      LDR      r1,[r0,#0x18]
        0x0800151e:    69c3        .i      LDR      r3,[r0,#0x1c]
        0x08001520:    61c3        .a      STR      r3,[r0,#0x1c]
        0x08001522:    2301        .#      MOVS     r3,#1
        0x08001524:    401a        .@      ANDS     r2,r2,r3
        0x08001526:    4399        .C      BICS     r1,r1,r3
        0x08001528:    1889        ..      ADDS     r1,r1,r2
        0x0800152a:    6181        .a      STR      r1,[r0,#0x18]
        0x0800152c:    4770        pG      BX       lr
        0x0800152e:    46c0        .F      MOV      r8,r8
    dma_set_linked_list_loc
        0x08001530:    0049        I.      LSLS     r1,r1,#1
        0x08001532:    4b73        sK      LDR      r3,[pc,#460] ; [0x8001700] = 0x8004544
        0x08001534:    5a59        YZ      LDRH     r1,[r3,r1]
        0x08001536:    1808        ..      ADDS     r0,r1,r0
        0x08001538:    6901        .i      LDR      r1,[r0,#0x10]
        0x0800153a:    6943        Ci      LDR      r3,[r0,#0x14]
        0x0800153c:    6143        Ca      STR      r3,[r0,#0x14]
        0x0800153e:    2303        .#      MOVS     r3,#3
        0x08001540:    439a        .C      BICS     r2,r2,r3
        0x08001542:    4019        .@      ANDS     r1,r1,r3
        0x08001544:    1889        ..      ADDS     r1,r1,r2
        0x08001546:    6101        .a      STR      r1,[r0,#0x10]
        0x08001548:    4770        pG      BX       lr
        0x0800154a:    46c0        .F      MOV      r8,r8
    dma_set_src_addr
        0x0800154c:    b510        ..      PUSH     {r4,lr}
        0x0800154e:    0049        I.      LSLS     r1,r1,#1
        0x08001550:    4b6b        kK      LDR      r3,[pc,#428] ; [0x8001700] = 0x8004544
        0x08001552:    5a59        YZ      LDRH     r1,[r3,r1]
        0x08001554:    580b        .X      LDR      r3,[r1,r0]
        0x08001556:    180b        ..      ADDS     r3,r1,r0
        0x08001558:    685c        \h      LDR      r4,[r3,#4]
        0x0800155a:    500a        .P      STR      r2,[r1,r0]
        0x0800155c:    605c        \`      STR      r4,[r3,#4]
        0x0800155e:    bd10        ..      POP      {r4,pc}
    dma_set_src_addr_inc
        0x08001560:    0049        I.      LSLS     r1,r1,#1
        0x08001562:    4b67        gK      LDR      r3,[pc,#412] ; [0x8001700] = 0x8004544
        0x08001564:    5a59        YZ      LDRH     r1,[r3,r1]
        0x08001566:    1808        ..      ADDS     r0,r1,r0
        0x08001568:    6981        .i      LDR      r1,[r0,#0x18]
        0x0800156a:    69c3        .i      LDR      r3,[r0,#0x1c]
        0x0800156c:    61c3        .a      STR      r3,[r0,#0x1c]
        0x0800156e:    2303        .#      MOVS     r3,#3
        0x08001570:    025b        [.      LSLS     r3,r3,#9
        0x08001572:    4399        .C      BICS     r1,r1,r3
        0x08001574:    0792        ..      LSLS     r2,r2,#30
        0x08001576:    0d52        R.      LSRS     r2,r2,#21
        0x08001578:    1889        ..      ADDS     r1,r1,r2
        0x0800157a:    6181        .a      STR      r1,[r0,#0x18]
        0x0800157c:    4770        pG      BX       lr
        0x0800157e:    46c0        .F      MOV      r8,r8
    dma_set_src_burst_length
        0x08001580:    0049        I.      LSLS     r1,r1,#1
        0x08001582:    4b5f        _K      LDR      r3,[pc,#380] ; [0x8001700] = 0x8004544
        0x08001584:    5a59        YZ      LDRH     r1,[r3,r1]
        0x08001586:    1808        ..      ADDS     r0,r1,r0
        0x08001588:    6981        .i      LDR      r1,[r0,#0x18]
        0x0800158a:    69c3        .i      LDR      r3,[r0,#0x1c]
        0x0800158c:    61c3        .a      STR      r3,[r0,#0x1c]
        0x0800158e:    2307        .#      MOVS     r3,#7
        0x08001590:    039b        ..      LSLS     r3,r3,#14
        0x08001592:    4399        .C      BICS     r1,r1,r3
        0x08001594:    0752        R.      LSLS     r2,r2,#29
        0x08001596:    0bd2        ..      LSRS     r2,r2,#15
        0x08001598:    1889        ..      ADDS     r1,r1,r2
        0x0800159a:    6181        .a      STR      r1,[r0,#0x18]
        0x0800159c:    4770        pG      BX       lr
        0x0800159e:    46c0        .F      MOV      r8,r8
    dma_set_src_gather_cnt
        0x080015a0:    0049        I.      LSLS     r1,r1,#1
        0x080015a2:    4b57        WK      LDR      r3,[pc,#348] ; [0x8001700] = 0x8004544
        0x080015a4:    5a59        YZ      LDRH     r1,[r3,r1]
        0x080015a6:    1808        ..      ADDS     r0,r1,r0
        0x080015a8:    6c81        .l      LDR      r1,[r0,#0x48]
        0x080015aa:    6cc3        .l      LDR      r3,[r0,#0x4c]
        0x080015ac:    64c3        .d      STR      r3,[r0,#0x4c]
        0x080015ae:    4b12        .K      LDR      r3,[pc,#72] ; [0x80015f8] = 0xfffff
        0x080015b0:    400b        .@      ANDS     r3,r3,r1
        0x080015b2:    0511        ..      LSLS     r1,r2,#20
        0x080015b4:    1859        Y.      ADDS     r1,r3,r1
        0x080015b6:    6481        .d      STR      r1,[r0,#0x48]
        0x080015b8:    4770        pG      BX       lr
        0x080015ba:    46c0        .F      MOV      r8,r8
    dma_set_src_gather_en
        0x080015bc:    0049        I.      LSLS     r1,r1,#1
        0x080015be:    4b50        PK      LDR      r3,[pc,#320] ; [0x8001700] = 0x8004544
        0x080015c0:    5a59        YZ      LDRH     r1,[r3,r1]
        0x080015c2:    1808        ..      ADDS     r0,r1,r0
        0x080015c4:    6981        .i      LDR      r1,[r0,#0x18]
        0x080015c6:    69c3        .i      LDR      r3,[r0,#0x1c]
        0x080015c8:    61c3        .a      STR      r3,[r0,#0x1c]
        0x080015ca:    2301        .#      MOVS     r3,#1
        0x080015cc:    045b        [.      LSLS     r3,r3,#17
        0x080015ce:    4399        .C      BICS     r1,r1,r3
        0x080015d0:    07d2        ..      LSLS     r2,r2,#31
        0x080015d2:    0b92        ..      LSRS     r2,r2,#14
        0x080015d4:    1889        ..      ADDS     r1,r1,r2
        0x080015d6:    6181        .a      STR      r1,[r0,#0x18]
        0x080015d8:    4770        pG      BX       lr
        0x080015da:    46c0        .F      MOV      r8,r8
    dma_set_src_gather_interval
        0x080015dc:    0049        I.      LSLS     r1,r1,#1
        0x080015de:    4b48        HK      LDR      r3,[pc,#288] ; [0x8001700] = 0x8004544
        0x080015e0:    5a59        YZ      LDRH     r1,[r3,r1]
        0x080015e2:    1808        ..      ADDS     r0,r1,r0
        0x080015e4:    6c81        .l      LDR      r1,[r0,#0x48]
        0x080015e6:    6cc3        .l      LDR      r3,[r0,#0x4c]
        0x080015e8:    64c3        .d      STR      r3,[r0,#0x4c]
        0x080015ea:    4b03        .K      LDR      r3,[pc,#12] ; [0x80015f8] = 0xfffff
        0x080015ec:    4013        .@      ANDS     r3,r3,r2
        0x080015ee:    4a03        .J      LDR      r2,[pc,#12] ; [0x80015fc] = 0xfff00000
        0x080015f0:    400a        .@      ANDS     r2,r2,r1
        0x080015f2:    18d1        ..      ADDS     r1,r2,r3
        0x080015f4:    6481        .d      STR      r1,[r0,#0x48]
        0x080015f6:    4770        pG      BX       lr
    $d.69
    __arm_cp.34_1
        0x080015f8:    000fffff    ....    DCD    1048575
    __arm_cp.34_2
        0x080015fc:    fff00000    ....    DCD    4293918720
    $t.112
    dma_set_src_handshake_if
        0x08001600:    0049        I.      LSLS     r1,r1,#1
        0x08001602:    4b3f        ?K      LDR      r3,[pc,#252] ; [0x8001700] = 0x8004544
        0x08001604:    5a59        YZ      LDRH     r1,[r3,r1]
        0x08001606:    1808        ..      ADDS     r0,r1,r0
        0x08001608:    6c41        Al      LDR      r1,[r0,#0x44]
        0x0800160a:    6c03        .l      LDR      r3,[r0,#0x40]
        0x0800160c:    6403        .d      STR      r3,[r0,#0x40]
        0x0800160e:    230f        .#      MOVS     r3,#0xf
        0x08001610:    01db        ..      LSLS     r3,r3,#7
        0x08001612:    4399        .C      BICS     r1,r1,r3
        0x08001614:    0712        ..      LSLS     r2,r2,#28
        0x08001616:    0d52        R.      LSRS     r2,r2,#21
        0x08001618:    1889        ..      ADDS     r1,r1,r2
        0x0800161a:    6441        Ad      STR      r1,[r0,#0x44]
        0x0800161c:    4770        pG      BX       lr
        0x0800161e:    46c0        .F      MOV      r8,r8
    dma_set_src_handshake_polarity
        0x08001620:    0049        I.      LSLS     r1,r1,#1
        0x08001622:    4b37        7K      LDR      r3,[pc,#220] ; [0x8001700] = 0x8004544
        0x08001624:    5a59        YZ      LDRH     r1,[r3,r1]
        0x08001626:    1808        ..      ADDS     r0,r1,r0
        0x08001628:    6c01        .l      LDR      r1,[r0,#0x40]
        0x0800162a:    6c43        Cl      LDR      r3,[r0,#0x44]
        0x0800162c:    6443        Cd      STR      r3,[r0,#0x44]
        0x0800162e:    2301        .#      MOVS     r3,#1
        0x08001630:    04db        ..      LSLS     r3,r3,#19
        0x08001632:    4399        .C      BICS     r1,r1,r3
        0x08001634:    07d2        ..      LSLS     r2,r2,#31
        0x08001636:    0b12        ..      LSRS     r2,r2,#12
        0x08001638:    1889        ..      ADDS     r1,r1,r2
        0x0800163a:    6401        .d      STR      r1,[r0,#0x40]
        0x0800163c:    4770        pG      BX       lr
        0x0800163e:    46c0        .F      MOV      r8,r8
    dma_set_src_handshake_type
        0x08001640:    0049        I.      LSLS     r1,r1,#1
        0x08001642:    4b2f        /K      LDR      r3,[pc,#188] ; [0x8001700] = 0x8004544
        0x08001644:    5a59        YZ      LDRH     r1,[r3,r1]
        0x08001646:    1808        ..      ADDS     r0,r1,r0
        0x08001648:    6c01        .l      LDR      r1,[r0,#0x40]
        0x0800164a:    6c43        Cl      LDR      r3,[r0,#0x44]
        0x0800164c:    6443        Cd      STR      r3,[r0,#0x44]
        0x0800164e:    2301        .#      MOVS     r3,#1
        0x08001650:    02db        ..      LSLS     r3,r3,#11
        0x08001652:    4399        .C      BICS     r1,r1,r3
        0x08001654:    07d2        ..      LSLS     r2,r2,#31
        0x08001656:    0d12        ..      LSRS     r2,r2,#20
        0x08001658:    1889        ..      ADDS     r1,r1,r2
        0x0800165a:    6401        .d      STR      r1,[r0,#0x40]
        0x0800165c:    4770        pG      BX       lr
        0x0800165e:    46c0        .F      MOV      r8,r8
    $d.105
    __arm_cp.52_0
        0x08001660:    08004544    DE..    DCD    134235460
    $t.12
    dma_set_src_linked_list_en
        0x08001664:    0049        I.      LSLS     r1,r1,#1
        0x08001666:    4b26        &K      LDR      r3,[pc,#152] ; [0x8001700] = 0x8004544
        0x08001668:    5a59        YZ      LDRH     r1,[r3,r1]
        0x0800166a:    1808        ..      ADDS     r0,r1,r0
        0x0800166c:    6981        .i      LDR      r1,[r0,#0x18]
        0x0800166e:    69c3        .i      LDR      r3,[r0,#0x1c]
        0x08001670:    61c3        .a      STR      r3,[r0,#0x1c]
        0x08001672:    2301        .#      MOVS     r3,#1
        0x08001674:    071b        ..      LSLS     r3,r3,#28
        0x08001676:    4399        .C      BICS     r1,r1,r3
        0x08001678:    07d2        ..      LSLS     r2,r2,#31
        0x0800167a:    08d2        ..      LSRS     r2,r2,#3
        0x0800167c:    1889        ..      ADDS     r1,r1,r2
        0x0800167e:    6181        .a      STR      r1,[r0,#0x18]
        0x08001680:    4770        pG      BX       lr
        0x08001682:    46c0        .F      MOV      r8,r8
    $d.13
    __arm_cp.6_0
        0x08001684:    08004544    DE..    DCD    134235460
    $t.144
    dma_set_src_realod_en
        0x08001688:    0049        I.      LSLS     r1,r1,#1
        0x0800168a:    4b1d        .K      LDR      r3,[pc,#116] ; [0x8001700] = 0x8004544
        0x0800168c:    5a59        YZ      LDRH     r1,[r3,r1]
        0x0800168e:    1808        ..      ADDS     r0,r1,r0
        0x08001690:    6c01        .l      LDR      r1,[r0,#0x40]
        0x08001692:    6c43        Cl      LDR      r3,[r0,#0x44]
        0x08001694:    6443        Cd      STR      r3,[r0,#0x44]
        0x08001696:    2301        .#      MOVS     r3,#1
        0x08001698:    079b        ..      LSLS     r3,r3,#30
        0x0800169a:    4399        .C      BICS     r1,r1,r3
        0x0800169c:    07d2        ..      LSLS     r2,r2,#31
        0x0800169e:    0852        R.      LSRS     r2,r2,#1
        0x080016a0:    1889        ..      ADDS     r1,r1,r2
        0x080016a2:    6401        .d      STR      r1,[r0,#0x40]
        0x080016a4:    4770        pG      BX       lr
        0x080016a6:    46c0        .F      MOV      r8,r8
    $d.145
    __arm_cp.72_0
        0x080016a8:    08004544    DE..    DCD    134235460
    $t.88
    dma_set_src_status_addr
        0x080016ac:    0049        I.      LSLS     r1,r1,#1
        0x080016ae:    4b14        .K      LDR      r3,[pc,#80] ; [0x8001700] = 0x8004544
        0x080016b0:    5a59        YZ      LDRH     r1,[r3,r1]
        0x080016b2:    1808        ..      ADDS     r0,r1,r0
        0x080016b4:    6b01        .k      LDR      r1,[r0,#0x30]
        0x080016b6:    6b41        Ak      LDR      r1,[r0,#0x34]
        0x080016b8:    6341        Ac      STR      r1,[r0,#0x34]
        0x080016ba:    6302        .c      STR      r2,[r0,#0x30]
        0x080016bc:    4770        pG      BX       lr
        0x080016be:    46c0        .F      MOV      r8,r8
    $d.89
    __arm_cp.44_0
        0x080016c0:    08004544    DE..    DCD    134235460
    $t.84
    dma_set_src_status_update_en
        0x080016c4:    0049        I.      LSLS     r1,r1,#1
        0x080016c6:    4b0e        .K      LDR      r3,[pc,#56] ; [0x8001700] = 0x8004544
        0x080016c8:    5a59        YZ      LDRH     r1,[r3,r1]
        0x080016ca:    1808        ..      ADDS     r0,r1,r0
        0x080016cc:    6c41        Al      LDR      r1,[r0,#0x44]
        0x080016ce:    6c03        .l      LDR      r3,[r0,#0x40]
        0x080016d0:    6403        .d      STR      r3,[r0,#0x40]
        0x080016d2:    2340        @#      MOVS     r3,#0x40
        0x080016d4:    4399        .C      BICS     r1,r1,r3
        0x080016d6:    07d2        ..      LSLS     r2,r2,#31
        0x080016d8:    0e52        R.      LSRS     r2,r2,#25
        0x080016da:    1889        ..      ADDS     r1,r1,r2
        0x080016dc:    6441        Ad      STR      r1,[r0,#0x44]
        0x080016de:    4770        pG      BX       lr
    $d.85
    __arm_cp.42_0
        0x080016e0:    08004544    DE..    DCD    134235460
    $t.48
    dma_set_src_tr_width
        0x080016e4:    0049        I.      LSLS     r1,r1,#1
        0x080016e6:    4b06        .K      LDR      r3,[pc,#24] ; [0x8001700] = 0x8004544
        0x080016e8:    5a59        YZ      LDRH     r1,[r3,r1]
        0x080016ea:    1808        ..      ADDS     r0,r1,r0
        0x080016ec:    6981        .i      LDR      r1,[r0,#0x18]
        0x080016ee:    69c3        .i      LDR      r3,[r0,#0x1c]
        0x080016f0:    61c3        .a      STR      r3,[r0,#0x1c]
        0x080016f2:    2370        p#      MOVS     r3,#0x70
        0x080016f4:    4399        .C      BICS     r1,r1,r3
        0x080016f6:    0752        R.      LSLS     r2,r2,#29
        0x080016f8:    0e52        R.      LSRS     r2,r2,#25
        0x080016fa:    1889        ..      ADDS     r1,r1,r2
        0x080016fc:    6181        .a      STR      r1,[r0,#0x18]
        0x080016fe:    4770        pG      BX       lr
    $d.49
    __arm_cp.24_0
        0x08001700:    08004544    DE..    DCD    134235460
    $t
    dma_setconfig
        0x08001704:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08001706:    b081        ..      SUB      sp,sp,#4
        0x08001708:    461c        .F      MOV      r4,r3
        0x0800170a:    4615        .F      MOV      r5,r2
        0x0800170c:    460a        .F      MOV      r2,r1
        0x0800170e:    c8c0        ..      LDM      r0!,{r6,r7}
        0x08001710:    4630        0F      MOV      r0,r6
        0x08001712:    4639        9F      MOV      r1,r7
        0x08001714:    f7ffff1a    ....    BL       dma_set_src_addr ; 0x800154c
        0x08001718:    4630        0F      MOV      r0,r6
        0x0800171a:    4639        9F      MOV      r1,r7
        0x0800171c:    462a        *F      MOV      r2,r5
        0x0800171e:    f7fffe01    ....    BL       dma_set_dst_addr ; 0x8001324
        0x08001722:    4630        0F      MOV      r0,r6
        0x08001724:    4639        9F      MOV      r1,r7
        0x08001726:    4622        "F      MOV      r2,r4
        0x08001728:    f7fffddc    ....    BL       dma_set_block_transfer_size ; 0x80012e4
        0x0800172c:    b001        ..      ADD      sp,sp,#4
        0x0800172e:    bdf0        ..      POP      {r4-r7,pc}
    dualtimer_get_default_config
        0x08001730:    2100        .!      MOVS     r1,#0
        0x08001732:    4a02        .J      LDR      r2,[pc,#8] ; [0x800173c] = 0x1000102
        0x08001734:    6002        .`      STR      r2,[r0,#0]
        0x08001736:    6041        A`      STR      r1,[r0,#4]
        0x08001738:    4770        pG      BX       lr
        0x0800173a:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.2_0
        0x0800173c:    01000102    ....    DCD    16777474
    $t
    dualtimer_get_value
        0x08001740:    00c0        ..      LSLS     r0,r0,#3
        0x08001742:    4923        #I      LDR      r1,[pc,#140] ; [0x80017d0] = 0x200015d0
        0x08001744:    1808        ..      ADDS     r0,r1,r0
        0x08001746:    6840        @h      LDR      r0,[r0,#4]
        0x08001748:    6840        @h      LDR      r0,[r0,#4]
        0x0800174a:    4770        pG      BX       lr
    dualtimer_hdl_proc
        0x0800174c:    b510        ..      PUSH     {r4,lr}
        0x0800174e:    4c20         L      LDR      r4,[pc,#128] ; [0x80017d0] = 0x200015d0
        0x08001750:    6860        `h      LDR      r0,[r4,#4]
        0x08001752:    6941        Ai      LDR      r1,[r0,#0x14]
        0x08001754:    2900        .)      CMP      r1,#0
        0x08001756:    d005        ..      BEQ      0x8001764 ; dualtimer_hdl_proc + 24
        0x08001758:    2101        .!      MOVS     r1,#1
        0x0800175a:    60c1        .`      STR      r1,[r0,#0xc]
        0x0800175c:    6820         h      LDR      r0,[r4,#0]
        0x0800175e:    2800        .(      CMP      r0,#0
        0x08001760:    d000        ..      BEQ      0x8001764 ; dualtimer_hdl_proc + 24
        0x08001762:    4780        .G      BLX      r0
        0x08001764:    68e0        .h      LDR      r0,[r4,#0xc]
        0x08001766:    6941        Ai      LDR      r1,[r0,#0x14]
        0x08001768:    2900        .)      CMP      r1,#0
        0x0800176a:    d005        ..      BEQ      0x8001778 ; dualtimer_hdl_proc + 44
        0x0800176c:    2101        .!      MOVS     r1,#1
        0x0800176e:    60c1        .`      STR      r1,[r0,#0xc]
        0x08001770:    68a0        .h      LDR      r0,[r4,#8]
        0x08001772:    2800        .(      CMP      r0,#0
        0x08001774:    d000        ..      BEQ      0x8001778 ; dualtimer_hdl_proc + 44
        0x08001776:    4780        .G      BLX      r0
        0x08001778:    bd10        ..      POP      {r4,pc}
        0x0800177a:    46c0        .F      MOV      r8,r8
    dualtimer_init
        0x0800177c:    b580        ..      PUSH     {r7,lr}
        0x0800177e:    f002fbf9    ....    BL       sys_clk_enable_dualtimer ; 0x8003f74
        0x08001782:    bd80        ..      POP      {r7,pc}
    dualtimer_set_config
        0x08001784:    b510        ..      PUSH     {r4,lr}
        0x08001786:    00c9        ..      LSLS     r1,r1,#3
        0x08001788:    4a11        .J      LDR      r2,[pc,#68] ; [0x80017d0] = 0x200015d0
        0x0800178a:    1851        Q.      ADDS     r1,r2,r1
        0x0800178c:    6849        Ih      LDR      r1,[r1,#4]
        0x0800178e:    6842        Bh      LDR      r2,[r0,#4]
        0x08001790:    600a        .`      STR      r2,[r1,#0]
        0x08001792:    7803        .x      LDRB     r3,[r0,#0]
        0x08001794:    1e9c        ..      SUBS     r4,r3,#2
        0x08001796:    4262        bB      RSBS     r2,r4,#0
        0x08001798:    4162        bA      ADCS     r2,r2,r4
        0x0800179a:    2b00        .+      CMP      r3,#0
        0x0800179c:    d001        ..      BEQ      0x80017a2 ; dualtimer_set_config + 30
        0x0800179e:    0192        ..      LSLS     r2,r2,#6
        0x080017a0:    e000        ..      B        0x80017a4 ; dualtimer_set_config + 32
        0x080017a2:    2241        A"      MOVS     r2,#0x41
        0x080017a4:    7883        .x      LDRB     r3,[r0,#2]
        0x080017a6:    009b        ..      LSLS     r3,r3,#2
        0x080017a8:    4313        .C      ORRS     r3,r3,r2
        0x080017aa:    78c2        .x      LDRB     r2,[r0,#3]
        0x080017ac:    07d2        ..      LSLS     r2,r2,#31
        0x080017ae:    0e92        ..      LSRS     r2,r2,#26
        0x080017b0:    431a        .C      ORRS     r2,r2,r3
        0x080017b2:    7840        @x      LDRB     r0,[r0,#1]
        0x080017b4:    0040        @.      LSLS     r0,r0,#1
        0x080017b6:    4310        .C      ORRS     r0,r0,r2
        0x080017b8:    6088        .`      STR      r0,[r1,#8]
        0x080017ba:    bd10        ..      POP      {r4,pc}
    dualtimer_start
        0x080017bc:    00c0        ..      LSLS     r0,r0,#3
        0x080017be:    4904        .I      LDR      r1,[pc,#16] ; [0x80017d0] = 0x200015d0
        0x080017c0:    1808        ..      ADDS     r0,r1,r0
        0x080017c2:    6840        @h      LDR      r0,[r0,#4]
        0x080017c4:    6881        .h      LDR      r1,[r0,#8]
        0x080017c6:    2280        ."      MOVS     r2,#0x80
        0x080017c8:    430a        .C      ORRS     r2,r2,r1
        0x080017ca:    6082        .`      STR      r2,[r0,#8]
        0x080017cc:    4770        pG      BX       lr
        0x080017ce:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.5_0
        0x080017d0:    200015d0    ...     DCD    536876496
    $t.6
    efuse_read_pmu_mode
        0x080017d4:    480f        .H      LDR      r0,[pc,#60] ; [0x8001814] = 0x40103826
        0x080017d6:    7f01        ..      LDRB     r1,[r0,#0x1c]
        0x080017d8:    22fd        ."      MOVS     r2,#0xfd
        0x080017da:    400a        .@      ANDS     r2,r2,r1
        0x080017dc:    7702        .w      STRB     r2,[r0,#0x1c]
        0x080017de:    490e        .I      LDR      r1,[pc,#56] ; [0x8001818] = 0x40103801
        0x080017e0:    2251        Q"      MOVS     r2,#0x51
        0x080017e2:    700a        .p      STRB     r2,[r1,#0]
        0x080017e4:    7802        .x      LDRB     r2,[r0,#0]
        0x080017e6:    0792        ..      LSLS     r2,r2,#30
        0x080017e8:    d5fc        ..      BPL      0x80017e4 ; efuse_read_pmu_mode + 16
        0x080017ea:    7d48        H}      LDRB     r0,[r1,#0x15]
        0x080017ec:    0780        ..      LSLS     r0,r0,#30
        0x080017ee:    0fc0        ..      LSRS     r0,r0,#31
        0x080017f0:    4770        pG      BX       lr
        0x080017f2:    46c0        .F      MOV      r8,r8
    efuse_read_xtal_freq
        0x080017f4:    4807        .H      LDR      r0,[pc,#28] ; [0x8001814] = 0x40103826
        0x080017f6:    7f01        ..      LDRB     r1,[r0,#0x1c]
        0x080017f8:    22fd        ."      MOVS     r2,#0xfd
        0x080017fa:    400a        .@      ANDS     r2,r2,r1
        0x080017fc:    7702        .w      STRB     r2,[r0,#0x1c]
        0x080017fe:    4906        .I      LDR      r1,[pc,#24] ; [0x8001818] = 0x40103801
        0x08001800:    2251        Q"      MOVS     r2,#0x51
        0x08001802:    700a        .p      STRB     r2,[r1,#0]
        0x08001804:    7802        .x      LDRB     r2,[r0,#0]
        0x08001806:    0792        ..      LSLS     r2,r2,#30
        0x08001808:    d5fc        ..      BPL      0x8001804 ; efuse_read_xtal_freq + 16
        0x0800180a:    7d49        I}      LDRB     r1,[r1,#0x15]
        0x0800180c:    2001        .       MOVS     r0,#1
        0x0800180e:    4008        .@      ANDS     r0,r0,r1
        0x08001810:    4770        pG      BX       lr
        0x08001812:    46c0        .F      MOV      r8,r8
    $d.5
    __arm_cp.2_0
        0x08001814:    40103826    &8.@    DCD    1074804774
    __arm_cp.2_1
        0x08001818:    40103801    .8.@    DCD    1074804737
    $t
    ferror
        0x0800181c:    2000        .       MOVS     r0,#0
        0x0800181e:    43c0        .C      MVNS     r0,r0
        0x08001820:    4770        pG      BX       lr
        0x08001822:    0000        ..      MOVS     r0,r0
    $t.34
    fft_adc_1d_fft_cfg
        0x08001824:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08001826:    4c8e        .L      LDR      r4,[pc,#568] ; [0x8001a60] = 0x40010000
        0x08001828:    6825        %h      LDR      r5,[r4,#0]
        0x0800182a:    2602        .&      MOVS     r6,#2
        0x0800182c:    43b5        .C      BICS     r5,r5,r6
        0x0800182e:    6025        %`      STR      r5,[r4,#0]
        0x08001830:    0405        ..      LSLS     r5,r0,#16
        0x08001832:    4e17        .N      LDR      r6,[pc,#92] ; [0x8001890] = 0x7fe00000
        0x08001834:    402e        .@      ANDS     r6,r6,r5
        0x08001836:    251e        .%      MOVS     r5,#0x1e
        0x08001838:    4005        .@      ANDS     r5,r5,r0
        0x0800183a:    070f        ..      LSLS     r7,r1,#28
        0x0800183c:    0aff        ..      LSRS     r7,r7,#11
        0x0800183e:    197d        }.      ADDS     r5,r7,r5
        0x08001840:    19ad        ..      ADDS     r5,r5,r6
        0x08001842:    6866        fh      LDR      r6,[r4,#4]
        0x08001844:    4f13        .O      LDR      r7,[pc,#76] ; [0x8001894] = 0x1ffe1
        0x08001846:    4037        7@      ANDS     r7,r7,r6
        0x08001848:    19ed        ..      ADDS     r5,r5,r7
        0x0800184a:    6065        e`      STR      r5,[r4,#4]
        0x0800184c:    0c05        ..      LSRS     r5,r0,#16
        0x0800184e:    1e6d        m.      SUBS     r5,r5,#1
        0x08001850:    4e62        bN      LDR      r6,[pc,#392] ; [0x80019dc] = 0x3ff
        0x08001852:    402e        .@      ANDS     r6,r6,r5
        0x08001854:    0292        ..      LSLS     r2,r2,#10
        0x08001856:    4d39        9M      LDR      r5,[pc,#228] ; [0x800193c] = 0xffc00
        0x08001858:    1952        R.      ADDS     r2,r2,r5
        0x0800185a:    402a        *@      ANDS     r2,r2,r5
        0x0800185c:    1992        ..      ADDS     r2,r2,r6
        0x0800185e:    60e2        .`      STR      r2,[r4,#0xc]
        0x08001860:    0189        ..      LSLS     r1,r1,#6
        0x08001862:    4a5f        _J      LDR      r2,[pc,#380] ; [0x80019e0] = 0xffc00000
        0x08001864:    1889        ..      ADDS     r1,r1,r2
        0x08001866:    4011        .@      ANDS     r1,r1,r2
        0x08001868:    60a1        .`      STR      r1,[r4,#8]
        0x0800186a:    2103        .!      MOVS     r1,#3
        0x0800186c:    078a        ..      LSLS     r2,r1,#30
        0x0800186e:    9d05        ..      LDR      r5,[sp,#0x14]
        0x08001870:    03ad        ..      LSLS     r5,r5,#14
        0x08001872:    18aa        ..      ADDS     r2,r5,r2
        0x08001874:    4dea        .M      LDR      r5,[pc,#936] ; [0x8001c20] = 0xffff0000
        0x08001876:    4015        .@      ANDS     r5,r5,r2
        0x08001878:    0409        ..      LSLS     r1,r1,#16
        0x0800187a:    1859        Y.      ADDS     r1,r3,r1
        0x0800187c:    0889        ..      LSRS     r1,r1,#2
        0x0800187e:    b289        ..      UXTH     r1,r1
        0x08001880:    1949        I.      ADDS     r1,r1,r5
        0x08001882:    6121        !a      STR      r1,[r4,#0x10]
        0x08001884:    07c0        ..      LSLS     r0,r0,#31
        0x08001886:    0f80        ..      LSRS     r0,r0,#30
        0x08001888:    6821        !h      LDR      r1,[r4,#0]
        0x0800188a:    4301        .C      ORRS     r1,r1,r0
        0x0800188c:    6021        !`      STR      r1,[r4,#0]
        0x0800188e:    bdf0        ..      POP      {r4-r7,pc}
    $d.35
    __arm_cp.17_1
        0x08001890:    7fe00000    ....    DCD    2145386496
    __arm_cp.17_2
        0x08001894:    0001ffe1    ....    DCD    131041
    $t.32
    fft_adc_1d_fft_enable
        0x08001898:    4903        .I      LDR      r1,[pc,#12] ; [0x80018a8] = 0x40010004
        0x0800189a:    680a        .h      LDR      r2,[r1,#0]
        0x0800189c:    2301        .#      MOVS     r3,#1
        0x0800189e:    439a        .C      BICS     r2,r2,r3
        0x080018a0:    1810        ..      ADDS     r0,r2,r0
        0x080018a2:    6008        .`      STR      r0,[r1,#0]
        0x080018a4:    4770        pG      BX       lr
        0x080018a6:    46c0        .F      MOV      r8,r8
    $d.33
    __arm_cp.16_0
        0x080018a8:    40010004    ...@    DCD    1073807364
    $t.38
    fft_adc_2d_fft_cfg
        0x080018ac:    b5f0        ..      PUSH     {r4-r7,lr}
        0x080018ae:    b081        ..      SUB      sp,sp,#4
        0x080018b0:    9300        ..      STR      r3,[sp,#0]
        0x080018b2:    4613        .F      MOV      r3,r2
        0x080018b4:    460a        .F      MOV      r2,r1
        0x080018b6:    4601        .F      MOV      r1,r0
        0x080018b8:    240f        .$      MOVS     r4,#0xf
        0x080018ba:    0466        f.      LSLS     r6,r4,#17
        0x080018bc:    03c4        ..      LSLS     r4,r0,#15
        0x080018be:    4034        4@      ANDS     r4,r4,r6
        0x080018c0:    0bc5        ..      LSRS     r5,r0,#15
        0x080018c2:    271e        .'      MOVS     r7,#0x1e
        0x080018c4:    402f        /@      ANDS     r7,r7,r5
        0x080018c6:    193f        ?.      ADDS     r7,r7,r4
        0x080018c8:    4c65        eL      LDR      r4,[pc,#404] ; [0x8001a60] = 0x40010000
        0x080018ca:    6860        `h      LDR      r0,[r4,#4]
        0x080018cc:    4d1a        .M      LDR      r5,[pc,#104] ; [0x8001938] = 0x1ffe0
        0x080018ce:    4028        (@      ANDS     r0,r0,r5
        0x080018d0:    1838        8.      ADDS     r0,r7,r0
        0x080018d2:    1c40        @.      ADDS     r0,r0,#1
        0x080018d4:    6060        ``      STR      r0,[r4,#4]
        0x080018d6:    0208        ..      LSLS     r0,r1,#8
        0x080018d8:    4030        0@      ANDS     r0,r0,r6
        0x080018da:    07ce        ..      LSLS     r6,r1,#31
        0x080018dc:    0ab6        ..      LSRS     r6,r6,#10
        0x080018de:    0717        ..      LSLS     r7,r2,#28
        0x080018e0:    0eff        ..      LSRS     r7,r7,#27
        0x080018e2:    19be        ..      ADDS     r6,r7,r6
        0x080018e4:    1830        0.      ADDS     r0,r6,r0
        0x080018e6:    0192        ..      LSLS     r2,r2,#6
        0x080018e8:    4e3d        =N      LDR      r6,[pc,#244] ; [0x80019e0] = 0xffc00000
        0x080018ea:    1992        ..      ADDS     r2,r2,r6
        0x080018ec:    4032        2@      ANDS     r2,r2,r6
        0x080018ee:    1880        ..      ADDS     r0,r0,r2
        0x080018f0:    1c6a        j.      ADDS     r2,r5,#1
        0x080018f2:    68a5        .h      LDR      r5,[r4,#8]
        0x080018f4:    4015        .@      ANDS     r5,r5,r2
        0x080018f6:    1940        @.      ADDS     r0,r0,r5
        0x080018f8:    60a0        .`      STR      r0,[r4,#8]
        0x080018fa:    0c18        ..      LSRS     r0,r3,#16
        0x080018fc:    1e40        @.      SUBS     r0,r0,#1
        0x080018fe:    4ac5        .J      LDR      r2,[pc,#788] ; [0x8001c14] = 0x3ff
        0x08001900:    4002        .@      ANDS     r2,r2,r0
        0x08001902:    0298        ..      LSLS     r0,r3,#10
        0x08001904:    4bc5        .K      LDR      r3,[pc,#788] ; [0x8001c1c] = 0xffc00
        0x08001906:    18c0        ..      ADDS     r0,r0,r3
        0x08001908:    4018        .@      ANDS     r0,r0,r3
        0x0800190a:    1880        ..      ADDS     r0,r0,r2
        0x0800190c:    60e0        .`      STR      r0,[r4,#0xc]
        0x0800190e:    2003        .       MOVS     r0,#3
        0x08001910:    0782        ..      LSLS     r2,r0,#30
        0x08001912:    9b06        ..      LDR      r3,[sp,#0x18]
        0x08001914:    039b        ..      LSLS     r3,r3,#14
        0x08001916:    189a        ..      ADDS     r2,r3,r2
        0x08001918:    4bd8        .K      LDR      r3,[pc,#864] ; [0x8001c7c] = 0xffff0000
        0x0800191a:    4013        .@      ANDS     r3,r3,r2
        0x0800191c:    0400        ..      LSLS     r0,r0,#16
        0x0800191e:    9a00        ..      LDR      r2,[sp,#0]
        0x08001920:    1810        ..      ADDS     r0,r2,r0
        0x08001922:    0880        ..      LSRS     r0,r0,#2
        0x08001924:    b280        ..      UXTH     r0,r0
        0x08001926:    18c0        ..      ADDS     r0,r0,r3
        0x08001928:    6120         a      STR      r0,[r4,#0x10]
        0x0800192a:    2002        .       MOVS     r0,#2
        0x0800192c:    4008        .@      ANDS     r0,r0,r1
        0x0800192e:    6821        !h      LDR      r1,[r4,#0]
        0x08001930:    4301        .C      ORRS     r1,r1,r0
        0x08001932:    6021        !`      STR      r1,[r4,#0]
        0x08001934:    b001        ..      ADD      sp,sp,#4
        0x08001936:    bdf0        ..      POP      {r4-r7,pc}
    $d.39
    __arm_cp.19_1
        0x08001938:    0001ffe0    ....    DCD    131040
    __arm_cp.19_4
        0x0800193c:    000ffc00    ....    DCD    1047552
    $t.36
    fft_adc_2d_fft_enable
        0x08001940:    4903        .I      LDR      r1,[pc,#12] ; [0x8001950] = 0x40010008
        0x08001942:    680a        .h      LDR      r2,[r1,#0]
        0x08001944:    2301        .#      MOVS     r3,#1
        0x08001946:    439a        .C      BICS     r2,r2,r3
        0x08001948:    1810        ..      ADDS     r0,r2,r0
        0x0800194a:    6008        .`      STR      r0,[r1,#0]
        0x0800194c:    4770        pG      BX       lr
        0x0800194e:    46c0        .F      MOV      r8,r8
    $d.37
    __arm_cp.18_0
        0x08001950:    40010008    ...@    DCD    1073807368
    $t.30
    fft_adc_fft_addr_set
        0x08001954:    b510        ..      PUSH     {r4,lr}
        0x08001956:    4a07        .J      LDR      r2,[pc,#28] ; [0x8001974] = 0x40010010
        0x08001958:    6813        .h      LDR      r3,[r2,#0]
        0x0800195a:    2303        .#      MOVS     r3,#3
        0x0800195c:    079c        ..      LSLS     r4,r3,#30
        0x0800195e:    0389        ..      LSLS     r1,r1,#14
        0x08001960:    1909        ..      ADDS     r1,r1,r4
        0x08001962:    4cc6        .L      LDR      r4,[pc,#792] ; [0x8001c7c] = 0xffff0000
        0x08001964:    400c        .@      ANDS     r4,r4,r1
        0x08001966:    0419        ..      LSLS     r1,r3,#16
        0x08001968:    1840        @.      ADDS     r0,r0,r1
        0x0800196a:    0880        ..      LSRS     r0,r0,#2
        0x0800196c:    b280        ..      UXTH     r0,r0
        0x0800196e:    1820         .      ADDS     r0,r4,r0
        0x08001970:    6010        .`      STR      r0,[r2,#0]
        0x08001972:    bd10        ..      POP      {r4,pc}
    $d.31
    __arm_cp.15_0
        0x08001974:    40010010    ...@    DCD    1073807376
    $t.24
    fft_adc_rdat_addr_set
        0x08001978:    4939        9I      LDR      r1,[pc,#228] ; [0x8001a60] = 0x40010000
        0x0800197a:    680a        .h      LDR      r2,[r1,#0]
        0x0800197c:    4b16        .K      LDR      r3,[pc,#88] ; [0x80019d8] = 0xfff0000f
        0x0800197e:    4013        .@      ANDS     r3,r3,r2
        0x08001980:    2203        ."      MOVS     r2,#3
        0x08001982:    0492        ..      LSLS     r2,r2,#18
        0x08001984:    0080        ..      LSLS     r0,r0,#2
        0x08001986:    1880        ..      ADDS     r0,r0,r2
        0x08001988:    4a16        .J      LDR      r2,[pc,#88] ; [0x80019e4] = 0xffff0
        0x0800198a:    4002        .@      ANDS     r2,r2,r0
        0x0800198c:    1898        ..      ADDS     r0,r3,r2
        0x0800198e:    6008        .`      STR      r0,[r1,#0]
        0x08001990:    4770        pG      BX       lr
        0x08001992:    46c0        .F      MOV      r8,r8
    fft_adc_rdat_cfg
        0x08001994:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x08001996:    4b32        2K      LDR      r3,[pc,#200] ; [0x8001a60] = 0x40010000
        0x08001998:    681c        .h      LDR      r4,[r3,#0]
        0x0800199a:    2502        .%      MOVS     r5,#2
        0x0800199c:    43ac        .C      BICS     r4,r4,r5
        0x0800199e:    601c        .`      STR      r4,[r3,#0]
        0x080019a0:    681c        .h      LDR      r4,[r3,#0]
        0x080019a2:    4d0d        .M      LDR      r5,[pc,#52] ; [0x80019d8] = 0xfff0000f
        0x080019a4:    4025        %@      ANDS     r5,r5,r4
        0x080019a6:    601d        .`      STR      r5,[r3,#0]
        0x080019a8:    0c04        ..      LSRS     r4,r0,#16
        0x080019aa:    1e64        d.      SUBS     r4,r4,#1
        0x080019ac:    4d99        .M      LDR      r5,[pc,#612] ; [0x8001c14] = 0x3ff
        0x080019ae:    4025        %@      ANDS     r5,r5,r4
        0x080019b0:    60dd        .`      STR      r5,[r3,#0xc]
        0x080019b2:    0589        ..      LSLS     r1,r1,#22
        0x080019b4:    4c0a        .L      LDR      r4,[pc,#40] ; [0x80019e0] = 0xffc00000
        0x080019b6:    1909        ..      ADDS     r1,r1,r4
        0x080019b8:    6099        .`      STR      r1,[r3,#8]
        0x080019ba:    07c0        ..      LSLS     r0,r0,#31
        0x080019bc:    0f80        ..      LSRS     r0,r0,#30
        0x080019be:    6819        .h      LDR      r1,[r3,#0]
        0x080019c0:    4301        .C      ORRS     r1,r1,r0
        0x080019c2:    6019        .`      STR      r1,[r3,#0]
        0x080019c4:    2003        .       MOVS     r0,#3
        0x080019c6:    0480        ..      LSLS     r0,r0,#18
        0x080019c8:    0091        ..      LSLS     r1,r2,#2
        0x080019ca:    1808        ..      ADDS     r0,r1,r0
        0x080019cc:    4905        .I      LDR      r1,[pc,#20] ; [0x80019e4] = 0xffff0
        0x080019ce:    4001        .@      ANDS     r1,r1,r0
        0x080019d0:    6818        .h      LDR      r0,[r3,#0]
        0x080019d2:    4308        .C      ORRS     r0,r0,r1
        0x080019d4:    6018        .`      STR      r0,[r3,#0]
        0x080019d6:    bdb0        ..      POP      {r4,r5,r7,pc}
    $d.23
    __arm_cp.11_1
        0x080019d8:    fff0000f    ....    DCD    4293918735
    __arm_cp.11_2
        0x080019dc:    000003ff    ....    DCD    1023
    __arm_cp.11_3
        0x080019e0:    ffc00000    ....    DCD    4290772992
    __arm_cp.11_4
        0x080019e4:    000ffff0    ....    DCD    1048560
    $t.20
    fft_adc_rdat_enable
        0x080019e8:    1e41        A.      SUBS     r1,r0,#1
        0x080019ea:    4188        .A      SBCS     r0,r0,r1
        0x080019ec:    0080        ..      LSLS     r0,r0,#2
        0x080019ee:    491c        .I      LDR      r1,[pc,#112] ; [0x8001a60] = 0x40010000
        0x080019f0:    680a        .h      LDR      r2,[r1,#0]
        0x080019f2:    2304        .#      MOVS     r3,#4
        0x080019f4:    439a        .C      BICS     r2,r2,r3
        0x080019f6:    4302        .C      ORRS     r2,r2,r0
        0x080019f8:    600a        .`      STR      r2,[r1,#0]
        0x080019fa:    4770        pG      BX       lr
    fft_adc_rdat_reg_get
        0x080019fc:    0080        ..      LSLS     r0,r0,#2
        0x080019fe:    4905        .I      LDR      r1,[pc,#20] ; [0x8001a14] = 0x8004378
        0x08001a00:    5808        .X      LDR      r0,[r1,r0]
        0x08001a02:    6800        .h      LDR      r0,[r0,#0]
        0x08001a04:    4770        pG      BX       lr
        0x08001a06:    46c0        .F      MOV      r8,r8
    fft_adc_rdat_reg_set
        0x08001a08:    0080        ..      LSLS     r0,r0,#2
        0x08001a0a:    4a02        .J      LDR      r2,[pc,#8] ; [0x8001a14] = 0x8004378
        0x08001a0c:    5810        .X      LDR      r0,[r2,r0]
        0x08001a0e:    6001        .`      STR      r1,[r0,#0]
        0x08001a10:    4770        pG      BX       lr
        0x08001a12:    46c0        .F      MOV      r8,r8
    $d.29
    __arm_cp.14_0
        0x08001a14:    08004378    xC..    DCD    134235000
    $t.14
    fft_dc_cut_enable
        0x08001a18:    1e41        A.      SUBS     r1,r0,#1
        0x08001a1a:    4188        .A      SBCS     r0,r0,r1
        0x08001a1c:    00c0        ..      LSLS     r0,r0,#3
        0x08001a1e:    4910        .I      LDR      r1,[pc,#64] ; [0x8001a60] = 0x40010000
        0x08001a20:    680a        .h      LDR      r2,[r1,#0]
        0x08001a22:    2308        .#      MOVS     r3,#8
        0x08001a24:    439a        .C      BICS     r2,r2,r3
        0x08001a26:    4302        .C      ORRS     r2,r2,r0
        0x08001a28:    600a        .`      STR      r2,[r1,#0]
        0x08001a2a:    4770        pG      BX       lr
    fft_dev_init
        0x08001a2c:    480c        .H      LDR      r0,[pc,#48] ; [0x8001a60] = 0x40010000
        0x08001a2e:    6802        .h      LDR      r2,[r0,#0]
        0x08001a30:    2101        .!      MOVS     r1,#1
        0x08001a32:    438a        .C      BICS     r2,r2,r1
        0x08001a34:    6002        .`      STR      r2,[r0,#0]
        0x08001a36:    6802        .h      LDR      r2,[r0,#0]
        0x08001a38:    430a        .C      ORRS     r2,r2,r1
        0x08001a3a:    6002        .`      STR      r2,[r0,#0]
        0x08001a3c:    22ff        ."      MOVS     r2,#0xff
        0x08001a3e:    0212        ..      LSLS     r2,r2,#8
        0x08001a40:    6b43        Ck      LDR      r3,[r0,#0x34]
        0x08001a42:    4313        .C      ORRS     r3,r3,r2
        0x08001a44:    6343        Cc      STR      r3,[r0,#0x34]
        0x08001a46:    6b43        Ck      LDR      r3,[r0,#0x34]
        0x08001a48:    4393        .C      BICS     r3,r3,r2
        0x08001a4a:    6343        Cc      STR      r3,[r0,#0x34]
        0x08001a4c:    6b42        Bk      LDR      r2,[r0,#0x34]
        0x08001a4e:    2380        .#      MOVS     r3,#0x80
        0x08001a50:    4313        .C      ORRS     r3,r3,r2
        0x08001a52:    220e        ."      MOVS     r2,#0xe
        0x08001a54:    4393        .C      BICS     r3,r3,r2
        0x08001a56:    6343        Cc      STR      r3,[r0,#0x34]
        0x08001a58:    0388        ..      LSLS     r0,r1,#14
        0x08001a5a:    492b        +I      LDR      r1,[pc,#172] ; [0x8001b08] = 0xe000e100
        0x08001a5c:    6008        .`      STR      r0,[r1,#0]
        0x08001a5e:    4770        pG      BX       lr
    $d.1
    __arm_cp.0_0
        0x08001a60:    40010000    ...@    DCD    1073807360
    $t
    fft_fill_this_buffer
        0x08001a64:    b580        ..      PUSH     {r7,lr}
        0x08001a66:    2900        .)      CMP      r1,#0
        0x08001a68:    d00b        ..      BEQ      0x8001a82 ; fft_fill_this_buffer + 30
        0x08001a6a:    2902        .)      CMP      r1,#2
        0x08001a6c:    d808        ..      BHI      0x8001a80 ; fft_fill_this_buffer + 28
        0x08001a6e:    221c        ."      MOVS     r2,#0x1c
        0x08001a70:    434a        JC      MULS     r2,r1,r2
        0x08001a72:    4905        .I      LDR      r1,[pc,#20] ; [0x8001a88] = 0x20001860
        0x08001a74:    1889        ..      ADDS     r1,r1,r2
        0x08001a76:    68c9        .h      LDR      r1,[r1,#0xc]
        0x08001a78:    0849        I.      LSRS     r1,r1,#1
        0x08001a7a:    1809        ..      ADDS     r1,r1,r0
        0x08001a7c:    f7ffff6a    ..j.    BL       fft_adc_fft_addr_set ; 0x8001954
        0x08001a80:    bd80        ..      POP      {r7,pc}
        0x08001a82:    f7ffff79    ..y.    BL       fft_adc_rdat_addr_set ; 0x8001978
        0x08001a86:    bd80        ..      POP      {r7,pc}
    $d
    __arm_cp.4_0
        0x08001a88:    20001860    `..     DCD    536877152
    $t.16
    fft_input_data_type_set
        0x08001a8c:    495f        _I      LDR      r1,[pc,#380] ; [0x8001c0c] = 0x40010014
        0x08001a8e:    680a        .h      LDR      r2,[r1,#0]
        0x08001a90:    2304        .#      MOVS     r3,#4
        0x08001a92:    439a        .C      BICS     r2,r2,r3
        0x08001a94:    07c0        ..      LSLS     r0,r0,#31
        0x08001a96:    0f40        @.      LSRS     r0,r0,#29
        0x08001a98:    1810        ..      ADDS     r0,r2,r0
        0x08001a9a:    6008        .`      STR      r0,[r1,#0]
        0x08001a9c:    4770        pG      BX       lr
        0x08001a9e:    46c0        .F      MOV      r8,r8
    fft_irq_callback_set
        0x08001aa0:    4927        'I      LDR      r1,[pc,#156] ; [0x8001b40] = 0x20001904
        0x08001aa2:    6008        .`      STR      r0,[r1,#0]
        0x08001aa4:    4770        pG      BX       lr
        0x08001aa6:    46c0        .F      MOV      r8,r8
    fft_irq_enable
        0x08001aa8:    4a13        .J      LDR      r2,[pc,#76] ; [0x8001af8] = 0x40010034
        0x08001aaa:    2800        .(      CMP      r0,#0
        0x08001aac:    d010        ..      BEQ      0x8001ad0 ; fft_irq_enable + 40
        0x08001aae:    1e4b        K.      SUBS     r3,r1,#1
        0x08001ab0:    b2d9        ..      UXTB     r1,r3
        0x08001ab2:    2001        .       MOVS     r0,#1
        0x08001ab4:    2902        .)      CMP      r1,#2
        0x08001ab6:    4601        .F      MOV      r1,r0
        0x08001ab8:    d803        ..      BHI      0x8001ac2 ; fft_irq_enable + 26
        0x08001aba:    b259        Y.      SXTB     r1,r3
        0x08001abc:    0089        ..      LSLS     r1,r1,#2
        0x08001abe:    a30f        ..      ADR      r3,{pc}+0x3e ; 0x8001afc
        0x08001ac0:    5859        YX      LDR      r1,[r3,r1]
        0x08001ac2:    6813        .h      LDR      r3,[r2,#0]
        0x08001ac4:    430b        .C      ORRS     r3,r3,r1
        0x08001ac6:    6013        .`      STR      r3,[r2,#0]
        0x08001ac8:    0380        ..      LSLS     r0,r0,#14
        0x08001aca:    490f        .I      LDR      r1,[pc,#60] ; [0x8001b08] = 0xe000e100
        0x08001acc:    6008        .`      STR      r0,[r1,#0]
        0x08001ace:    4770        pG      BX       lr
        0x08001ad0:    2903        .)      CMP      r1,#3
        0x08001ad2:    d006        ..      BEQ      0x8001ae2 ; fft_irq_enable + 58
        0x08001ad4:    2902        .)      CMP      r1,#2
        0x08001ad6:    d007        ..      BEQ      0x8001ae8 ; fft_irq_enable + 64
        0x08001ad8:    2901        .)      CMP      r1,#1
        0x08001ada:    d108        ..      BNE      0x8001aee ; fft_irq_enable + 70
        0x08001adc:    6810        .h      LDR      r0,[r2,#0]
        0x08001ade:    2102        .!      MOVS     r1,#2
        0x08001ae0:    e007        ..      B        0x8001af2 ; fft_irq_enable + 74
        0x08001ae2:    6810        .h      LDR      r0,[r2,#0]
        0x08001ae4:    2108        .!      MOVS     r1,#8
        0x08001ae6:    e004        ..      B        0x8001af2 ; fft_irq_enable + 74
        0x08001ae8:    6810        .h      LDR      r0,[r2,#0]
        0x08001aea:    2104        .!      MOVS     r1,#4
        0x08001aec:    e001        ..      B        0x8001af2 ; fft_irq_enable + 74
        0x08001aee:    6810        .h      LDR      r0,[r2,#0]
        0x08001af0:    2101        .!      MOVS     r1,#1
        0x08001af2:    4388        .C      BICS     r0,r0,r1
        0x08001af4:    6010        .`      STR      r0,[r2,#0]
        0x08001af6:    4770        pG      BX       lr
    $d.3
    __arm_cp.1_0
        0x08001af8:    40010034    4..@    DCD    1073807412
        0x08001afc:    00000002    ....    DCD    2
        0x08001b00:    00000004    ....    DCD    4
        0x08001b04:    00000008    ....    DCD    8
    __arm_cp.1_2
        0x08001b08:    e000e100    ....    DCD    3758153984
    $t.50
    fft_isr
        0x08001b0c:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08001b0e:    b081        ..      SUB      sp,sp,#4
        0x08001b10:    4604        .F      MOV      r4,r0
        0x08001b12:    2500        .%      MOVS     r5,#0
        0x08001b14:    4e09        .N      LDR      r6,[pc,#36] ; [0x8001b3c] = 0x40010034
        0x08001b16:    4f0a        .O      LDR      r7,[pc,#40] ; [0x8001b40] = 0x20001904
        0x08001b18:    4620         F      MOV      r0,r4
        0x08001b1a:    40e8        .@      LSRS     r0,r0,r5
        0x08001b1c:    07c0        ..      LSLS     r0,r0,#31
        0x08001b1e:    d008        ..      BEQ      0x8001b32 ; fft_isr + 38
        0x08001b20:    2001        .       MOVS     r0,#1
        0x08001b22:    0200        ..      LSLS     r0,r0,#8
        0x08001b24:    40a8        .@      LSLS     r0,r0,r5
        0x08001b26:    6831        1h      LDR      r1,[r6,#0]
        0x08001b28:    4301        .C      ORRS     r1,r1,r0
        0x08001b2a:    6031        1`      STR      r1,[r6,#0]
        0x08001b2c:    6839        9h      LDR      r1,[r7,#0]
        0x08001b2e:    b2e8        ..      UXTB     r0,r5
        0x08001b30:    4788        .G      BLX      r1
        0x08001b32:    1c6d        m.      ADDS     r5,r5,#1
        0x08001b34:    2d04        .-      CMP      r5,#4
        0x08001b36:    d1ef        ..      BNE      0x8001b18 ; fft_isr + 12
        0x08001b38:    b001        ..      ADD      sp,sp,#4
        0x08001b3a:    bdf0        ..      POP      {r4-r7,pc}
    $d.51
    __arm_cp.25_0
        0x08001b3c:    40010034    4..@    DCD    1073807412
    __arm_cp.25_1
        0x08001b40:    20001904    ...     DCD    536877316
    $t
    fft_rank_id_get
        0x08001b44:    283f        ?(      CMP      r0,#0x3f
        0x08001b46:    dc09        ..      BGT      0x8001b5c ; fft_rank_id_get + 24
        0x08001b48:    2807        .(      CMP      r0,#7
        0x08001b4a:    dd15        ..      BLE      0x8001b78 ; fft_rank_id_get + 52
        0x08001b4c:    2808        .(      CMP      r0,#8
        0x08001b4e:    d023        #.      BEQ      0x8001b98 ; fft_rank_id_get + 84
        0x08001b50:    2810        .(      CMP      r0,#0x10
        0x08001b52:    d025        %.      BEQ      0x8001ba0 ; fft_rank_id_get + 92
        0x08001b54:    2820         (      CMP      r0,#0x20
        0x08001b56:    d127        '.      BNE      0x8001ba8 ; fft_rank_id_get + 100
        0x08001b58:    2005        .       MOVS     r0,#5
        0x08001b5a:    4770        pG      BX       lr
        0x08001b5c:    28ff        .(      CMP      r0,#0xff
        0x08001b5e:    dd11        ..      BLE      0x8001b84 ; fft_rank_id_get + 64
        0x08001b60:    2101        .!      MOVS     r1,#1
        0x08001b62:    020a        ..      LSLS     r2,r1,#8
        0x08001b64:    4290        .B      CMP      r0,r2
        0x08001b66:    d019        ..      BEQ      0x8001b9c ; fft_rank_id_get + 88
        0x08001b68:    028a        ..      LSLS     r2,r1,#10
        0x08001b6a:    4290        .B      CMP      r0,r2
        0x08001b6c:    d01a        ..      BEQ      0x8001ba4 ; fft_rank_id_get + 96
        0x08001b6e:    0249        I.      LSLS     r1,r1,#9
        0x08001b70:    4288        .B      CMP      r0,r1
        0x08001b72:    d119        ..      BNE      0x8001ba8 ; fft_rank_id_get + 100
        0x08001b74:    2009        .       MOVS     r0,#9
        0x08001b76:    4770        pG      BX       lr
        0x08001b78:    2802        .(      CMP      r0,#2
        0x08001b7a:    d009        ..      BEQ      0x8001b90 ; fft_rank_id_get + 76
        0x08001b7c:    2804        .(      CMP      r0,#4
        0x08001b7e:    d113        ..      BNE      0x8001ba8 ; fft_rank_id_get + 100
        0x08001b80:    2002        .       MOVS     r0,#2
        0x08001b82:    4770        pG      BX       lr
        0x08001b84:    2840        @(      CMP      r0,#0x40
        0x08001b86:    d005        ..      BEQ      0x8001b94 ; fft_rank_id_get + 80
        0x08001b88:    2880        .(      CMP      r0,#0x80
        0x08001b8a:    d10d        ..      BNE      0x8001ba8 ; fft_rank_id_get + 100
        0x08001b8c:    2007        .       MOVS     r0,#7
        0x08001b8e:    4770        pG      BX       lr
        0x08001b90:    2001        .       MOVS     r0,#1
        0x08001b92:    4770        pG      BX       lr
        0x08001b94:    2006        .       MOVS     r0,#6
        0x08001b96:    4770        pG      BX       lr
        0x08001b98:    2003        .       MOVS     r0,#3
        0x08001b9a:    4770        pG      BX       lr
        0x08001b9c:    2008        .       MOVS     r0,#8
        0x08001b9e:    4770        pG      BX       lr
        0x08001ba0:    2004        .       MOVS     r0,#4
        0x08001ba2:    4770        pG      BX       lr
        0x08001ba4:    200a        .       MOVS     r0,#0xa
        0x08001ba6:    4770        pG      BX       lr
        0x08001ba8:    2000        .       MOVS     r0,#0
        0x08001baa:    43c0        .C      MVNS     r0,r0
        0x08001bac:    4770        pG      BX       lr
        0x08001bae:    0000        ..      MOVS     r0,r0
    $t.46
    fft_user_fft_cfg
        0x08001bb0:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08001bb2:    0884        ..      LSRS     r4,r0,#2
        0x08001bb4:    2508        .%      MOVS     r5,#8
        0x08001bb6:    4025        %@      ANDS     r5,r5,r4
        0x08001bb8:    070c        ..      LSLS     r4,r1,#28
        0x08001bba:    0a24        $.      LSRS     r4,r4,#8
        0x08001bbc:    0106        ..      LSLS     r6,r0,#4
        0x08001bbe:    b2f6        ..      UXTB     r6,r6
        0x08001bc0:    1934        4.      ADDS     r4,r6,r4
        0x08001bc2:    1965        e.      ADDS     r5,r4,r5
        0x08001bc4:    4c11        .L      LDR      r4,[pc,#68] ; [0x8001c0c] = 0x40010014
        0x08001bc6:    6826        &h      LDR      r6,[r4,#0]
        0x08001bc8:    4f11        .O      LDR      r7,[pc,#68] ; [0x8001c10] = 0xff0fff07
        0x08001bca:    4037        7@      ANDS     r7,r7,r6
        0x08001bcc:    19ed        ..      ADDS     r5,r5,r7
        0x08001bce:    6025        %`      STR      r5,[r4,#0]
        0x08001bd0:    0c09        ..      LSRS     r1,r1,#16
        0x08001bd2:    1e49        I.      SUBS     r1,r1,#1
        0x08001bd4:    4d0f        .M      LDR      r5,[pc,#60] ; [0x8001c14] = 0x3ff
        0x08001bd6:    400d        .@      ANDS     r5,r5,r1
        0x08001bd8:    0511        ..      LSLS     r1,r2,#20
        0x08001bda:    4a0f        .J      LDR      r2,[pc,#60] ; [0x8001c18] = 0x3ff00000
        0x08001bdc:    1889        ..      ADDS     r1,r1,r2
        0x08001bde:    4011        .@      ANDS     r1,r1,r2
        0x08001be0:    1949        I.      ADDS     r1,r1,r5
        0x08001be2:    0980        ..      LSRS     r0,r0,#6
        0x08001be4:    4a0d        .J      LDR      r2,[pc,#52] ; [0x8001c1c] = 0xffc00
        0x08001be6:    4010        .@      ANDS     r0,r0,r2
        0x08001be8:    1880        ..      ADDS     r0,r0,r2
        0x08001bea:    4010        .@      ANDS     r0,r0,r2
        0x08001bec:    1808        ..      ADDS     r0,r1,r0
        0x08001bee:    6060        ``      STR      r0,[r4,#4]
        0x08001bf0:    2003        .       MOVS     r0,#3
        0x08001bf2:    0781        ..      LSLS     r1,r0,#30
        0x08001bf4:    9a05        ..      LDR      r2,[sp,#0x14]
        0x08001bf6:    0392        ..      LSLS     r2,r2,#14
        0x08001bf8:    1851        Q.      ADDS     r1,r2,r1
        0x08001bfa:    4a20         J      LDR      r2,[pc,#128] ; [0x8001c7c] = 0xffff0000
        0x08001bfc:    400a        .@      ANDS     r2,r2,r1
        0x08001bfe:    0400        ..      LSLS     r0,r0,#16
        0x08001c00:    1818        ..      ADDS     r0,r3,r0
        0x08001c02:    0880        ..      LSRS     r0,r0,#2
        0x08001c04:    b280        ..      UXTH     r0,r0
        0x08001c06:    1880        ..      ADDS     r0,r0,r2
        0x08001c08:    60a0        .`      STR      r0,[r4,#8]
        0x08001c0a:    bdf0        ..      POP      {r4-r7,pc}
    $d.47
    __arm_cp.23_0
        0x08001c0c:    40010014    ...@    DCD    1073807380
    __arm_cp.23_1
        0x08001c10:    ff0fff07    ....    DCD    4279238407
    __arm_cp.23_2
        0x08001c14:    000003ff    ....    DCD    1023
    __arm_cp.23_3
        0x08001c18:    3ff00000    ...?    DCD    1072693248
    __arm_cp.23_4
        0x08001c1c:    000ffc00    ....    DCD    1047552
    __arm_cp.23_5
        0x08001c20:    ffff0000    ....    DCD    4294901760
    $t.44
    fft_user_fft_frm_cfg
        0x08001c24:    b510        ..      PUSH     {r4,lr}
        0x08001c26:    4a07        .J      LDR      r2,[pc,#28] ; [0x8001c44] = 0x40010018
        0x08001c28:    6813        .h      LDR      r3,[r2,#0]
        0x08001c2a:    4c07        .L      LDR      r4,[pc,#28] ; [0x8001c48] = 0xc00003ff
        0x08001c2c:    401c        .@      ANDS     r4,r4,r3
        0x08001c2e:    1e40        @.      SUBS     r0,r0,#1
        0x08001c30:    0580        ..      LSLS     r0,r0,#22
        0x08001c32:    0b00        ..      LSRS     r0,r0,#12
        0x08001c34:    1e49        I.      SUBS     r1,r1,#1
        0x08001c36:    0589        ..      LSLS     r1,r1,#22
        0x08001c38:    0889        ..      LSRS     r1,r1,#2
        0x08001c3a:    1808        ..      ADDS     r0,r1,r0
        0x08001c3c:    1900        ..      ADDS     r0,r0,r4
        0x08001c3e:    6010        .`      STR      r0,[r2,#0]
        0x08001c40:    bd10        ..      POP      {r4,pc}
        0x08001c42:    46c0        .F      MOV      r8,r8
    $d.45
    __arm_cp.22_0
        0x08001c44:    40010018    ...@    DCD    1073807384
    __arm_cp.22_1
        0x08001c48:    c00003ff    ....    DCD    3221226495
    $t.42
    fft_user_fft_inbuf_set
        0x08001c4c:    490c        .I      LDR      r1,[pc,#48] ; [0x8001c80] = 0x4001001c
        0x08001c4e:    680a        .h      LDR      r2,[r1,#0]
        0x08001c50:    4b0a        .K      LDR      r3,[pc,#40] ; [0x8001c7c] = 0xffff0000
        0x08001c52:    4013        .@      ANDS     r3,r3,r2
        0x08001c54:    2203        ."      MOVS     r2,#3
        0x08001c56:    0412        ..      LSLS     r2,r2,#16
        0x08001c58:    1880        ..      ADDS     r0,r0,r2
        0x08001c5a:    0880        ..      LSRS     r0,r0,#2
        0x08001c5c:    b280        ..      UXTH     r0,r0
        0x08001c5e:    1818        ..      ADDS     r0,r3,r0
        0x08001c60:    6008        .`      STR      r0,[r1,#0]
        0x08001c62:    4770        pG      BX       lr
    fft_user_fft_outbuf_set
        0x08001c64:    2103        .!      MOVS     r1,#3
        0x08001c66:    0789        ..      LSLS     r1,r1,#30
        0x08001c68:    0380        ..      LSLS     r0,r0,#14
        0x08001c6a:    1840        @.      ADDS     r0,r0,r1
        0x08001c6c:    4903        .I      LDR      r1,[pc,#12] ; [0x8001c7c] = 0xffff0000
        0x08001c6e:    4001        .@      ANDS     r1,r1,r0
        0x08001c70:    4803        .H      LDR      r0,[pc,#12] ; [0x8001c80] = 0x4001001c
        0x08001c72:    6802        .h      LDR      r2,[r0,#0]
        0x08001c74:    b292        ..      UXTH     r2,r2
        0x08001c76:    1851        Q.      ADDS     r1,r2,r1
        0x08001c78:    6001        .`      STR      r1,[r0,#0]
        0x08001c7a:    4770        pG      BX       lr
    $d.41
    __arm_cp.20_0
        0x08001c7c:    ffff0000    ....    DCD    4294901760
    __arm_cp.20_1
        0x08001c80:    4001001c    ...@    DCD    1073807388
    $t.86
    fmcw_afc_freq_set
        0x08001c84:    b570        p.      PUSH     {r4-r6,lr}
        0x08001c86:    4605        .F      MOV      r5,r0
        0x08001c88:    4e14        .N      LDR      r6,[pc,#80] ; [0x8001cdc] = 0x4010303d
        0x08001c8a:    7830        0x      LDRB     r0,[r6,#0]
        0x08001c8c:    247f        .$      MOVS     r4,#0x7f
        0x08001c8e:    4020         @      ANDS     r0,r0,r4
        0x08001c90:    7030        0p      STRB     r0,[r6,#0]
        0x08001c92:    f7fff903    ....    BL       clock_xtal_type_get ; 0x8000e9c
        0x08001c96:    00c0        ..      LSLS     r0,r0,#3
        0x08001c98:    a111        ..      ADR      r1,{pc}+0x48 ; 0x8001ce0
        0x08001c9a:    1808        ..      ADDS     r0,r1,r0
        0x08001c9c:    00a9        ..      LSLS     r1,r5,#2
        0x08001c9e:    5841        AX      LDR      r1,[r0,r1]
        0x08001ca0:    4813        .H      LDR      r0,[pc,#76] ; [0x8001cf0] = 0x40103061
        0x08001ca2:    7041        Ap      STRB     r1,[r0,#1]
        0x08001ca4:    0a0a        ..      LSRS     r2,r1,#8
        0x08001ca6:    7082        .p      STRB     r2,[r0,#2]
        0x08001ca8:    03c9        ..      LSLS     r1,r1,#15
        0x08001caa:    0fc9        ..      LSRS     r1,r1,#31
        0x08001cac:    70c1        .p      STRB     r1,[r0,#3]
        0x08001cae:    21aa        .!      MOVS     r1,#0xaa
        0x08001cb0:    7101        .q      STRB     r1,[r0,#4]
        0x08001cb2:    2110        .!      MOVS     r1,#0x10
        0x08001cb4:    7141        Aq      STRB     r1,[r0,#5]
        0x08001cb6:    7801        .x      LDRB     r1,[r0,#0]
        0x08001cb8:    2201        ."      MOVS     r2,#1
        0x08001cba:    430a        .C      ORRS     r2,r2,r1
        0x08001cbc:    7002        .p      STRB     r2,[r0,#0]
        0x08001cbe:    7981        .y      LDRB     r1,[r0,#6]
        0x08001cc0:    07c9        ..      LSLS     r1,r1,#31
        0x08001cc2:    d0fc        ..      BEQ      0x8001cbe ; fmcw_afc_freq_set + 58
        0x08001cc4:    7801        .x      LDRB     r1,[r0,#0]
        0x08001cc6:    22fe        ."      MOVS     r2,#0xfe
        0x08001cc8:    400a        .@      ANDS     r2,r2,r1
        0x08001cca:    7002        .p      STRB     r2,[r0,#0]
        0x08001ccc:    79c0        .y      LDRB     r0,[r0,#7]
        0x08001cce:    2180        .!      MOVS     r1,#0x80
        0x08001cd0:    4301        .C      ORRS     r1,r1,r0
        0x08001cd2:    7031        1p      STRB     r1,[r6,#0]
        0x08001cd4:    4004        .@      ANDS     r4,r4,r0
        0x08001cd6:    4620         F      MOV      r0,r4
        0x08001cd8:    bd70        p.      POP      {r4-r6,pc}
        0x08001cda:    46c0        .F      MOV      r8,r8
    $d.87
    __arm_cp.43_0
        0x08001cdc:    4010303d    =0.@    DCD    1074802749
    fmcw_afc_freq_set.cfg_Ntarget
        0x08001ce0:    00002562    b%..    DCD    9570
        0x08001ce4:    000026e9    .&..    DCD    9961
        0x08001ce8:    00002e03    ....    DCD    11779
        0x08001cec:    00002fe4    ./..    DCD    12260
    __arm_cp.43_2
        0x08001cf0:    40103061    a0.@    DCD    1074802785
    $t
    fputc
        0x08001cf4:    b580        ..      PUSH     {r7,lr}
        0x08001cf6:    b2c1        ..      UXTB     r1,r0
        0x08001cf8:    2000        .       MOVS     r0,#0
        0x08001cfa:    f002fa43    ..C.    BL       uart_send_byte ; 0x8004184
        0x08001cfe:    bd80        ..      POP      {r7,pc}
    gpio_init
        0x08001d00:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08001d02:    780b        .x      LDRB     r3,[r1,#0]
        0x08001d04:    2b03        .+      CMP      r3,#3
        0x08001d06:    d001        ..      BEQ      0x8001d0c ; gpio_init + 12
        0x08001d08:    224f        O"      MOVS     r2,#0x4f
        0x08001d0a:    e000        ..      B        0x8001d0e ; gpio_init + 14
        0x08001d0c:    220f        ."      MOVS     r2,#0xf
        0x08001d0e:    43d2        .C      MVNS     r2,r2
        0x08001d10:    1e5c        \.      SUBS     r4,r3,#1
        0x08001d12:    1e65        e.      SUBS     r5,r4,#1
        0x08001d14:    41ac        .A      SBCS     r4,r4,r5
        0x08001d16:    0064        d.      LSLS     r4,r4,#1
        0x08001d18:    1912        ..      ADDS     r2,r2,r4
        0x08001d1a:    784c        Lx      LDRB     r4,[r1,#1]
        0x08001d1c:    1e65        e.      SUBS     r5,r4,#1
        0x08001d1e:    426e        nB      RSBS     r6,r5,#0
        0x08001d20:    416e        nA      ADCS     r6,r6,r5
        0x08001d22:    00b5        ..      LSLS     r5,r6,#2
        0x08001d24:    1952        R.      ADDS     r2,r2,r5
        0x08001d26:    1ea4        ..      SUBS     r4,r4,#2
        0x08001d28:    4265        eB      RSBS     r5,r4,#0
        0x08001d2a:    4165        eA      ADCS     r5,r5,r4
        0x08001d2c:    00ec        ..      LSLS     r4,r5,#3
        0x08001d2e:    1912        ..      ADDS     r2,r2,r4
        0x08001d30:    2809        .(      CMP      r0,#9
        0x08001d32:    d807        ..      BHI      0x8001d44 ; gpio_init + 68
        0x08001d34:    2501        .%      MOVS     r5,#1
        0x08001d36:    4085        .@      LSLS     r5,r5,r0
        0x08001d38:    4c20         L      LDR      r4,[pc,#128] ; [0x8001dbc] = 0x40105030
        0x08001d3a:    2b02        .+      CMP      r3,#2
        0x08001d3c:    d10f        ..      BNE      0x8001d5e ; gpio_init + 94
        0x08001d3e:    6866        fh      LDR      r6,[r4,#4]
        0x08001d40:    43ae        .C      BICS     r6,r6,r5
        0x08001d42:    e00e        ..      B        0x8001d62 ; gpio_init + 98
        0x08001d44:    2810        .(      CMP      r0,#0x10
        0x08001d46:    d81b        ..      BHI      0x8001d80 ; gpio_init + 128
        0x08001d48:    4604        .F      MOV      r4,r0
        0x08001d4a:    34f6        .4      ADDS     r4,r4,#0xf6
        0x08001d4c:    b2e4        ..      UXTB     r4,r4
        0x08001d4e:    2601        .&      MOVS     r6,#1
        0x08001d50:    40a6        .@      LSLS     r6,r6,r4
        0x08001d52:    4c19        .L      LDR      r4,[pc,#100] ; [0x8001db8] = 0x40103844
        0x08001d54:    79a5        .y      LDRB     r5,[r4,#6]
        0x08001d56:    2b02        .+      CMP      r3,#2
        0x08001d58:    d014        ..      BEQ      0x8001d84 ; gpio_init + 132
        0x08001d5a:    4335        5C      ORRS     r5,r5,r6
        0x08001d5c:    e013        ..      B        0x8001d86 ; gpio_init + 134
        0x08001d5e:    6866        fh      LDR      r6,[r4,#4]
        0x08001d60:    432e        .C      ORRS     r6,r6,r5
        0x08001d62:    6066        f`      STR      r6,[r4,#4]
        0x08001d64:    0785        ..      LSLS     r5,r0,#30
        0x08001d66:    0eed        ..      LSRS     r5,r5,#27
        0x08001d68:    26ff        .&      MOVS     r6,#0xff
        0x08001d6a:    40ae        .@      LSLS     r6,r6,r5
        0x08001d6c:    270c        .'      MOVS     r7,#0xc
        0x08001d6e:    4007        .@      ANDS     r7,r7,r0
        0x08001d70:    19e4        ..      ADDS     r4,r4,r7
        0x08001d72:    68e7        .h      LDR      r7,[r4,#0xc]
        0x08001d74:    43b7        .C      BICS     r7,r7,r6
        0x08001d76:    b2d2        ..      UXTB     r2,r2
        0x08001d78:    40aa        .@      LSLS     r2,r2,r5
        0x08001d7a:    433a        :C      ORRS     r2,r2,r7
        0x08001d7c:    60e2        .`      STR      r2,[r4,#0xc]
        0x08001d7e:    e006        ..      B        0x8001d8e ; gpio_init + 142
        0x08001d80:    2201        ."      MOVS     r2,#1
        0x08001d82:    e017        ..      B        0x8001db4 ; gpio_init + 180
        0x08001d84:    43b5        .C      BICS     r5,r5,r6
        0x08001d86:    71a5        .q      STRB     r5,[r4,#6]
        0x08001d88:    5d03        .]      LDRB     r3,[r0,r4]
        0x08001d8a:    5502        .U      STRB     r2,[r0,r4]
        0x08001d8c:    780b        .x      LDRB     r3,[r1,#0]
        0x08001d8e:    2200        ."      MOVS     r2,#0
        0x08001d90:    280c        .(      CMP      r0,#0xc
        0x08001d92:    d00f        ..      BEQ      0x8001db4 ; gpio_init + 180
        0x08001d94:    2b02        .+      CMP      r3,#2
        0x08001d96:    d10d        ..      BNE      0x8001db4 ; gpio_init + 180
        0x08001d98:    280c        .(      CMP      r0,#0xc
        0x08001d9a:    d900        ..      BLS      0x8001d9e ; gpio_init + 158
        0x08001d9c:    1e40        @.      SUBS     r0,r0,#1
        0x08001d9e:    0640        @.      LSLS     r0,r0,#25
        0x08001da0:    0e00        ..      LSRS     r0,r0,#24
        0x08001da2:    7889        .x      LDRB     r1,[r1,#2]
        0x08001da4:    4081        .@      LSLS     r1,r1,r0
        0x08001da6:    2303        .#      MOVS     r3,#3
        0x08001da8:    4083        .@      LSLS     r3,r3,r0
        0x08001daa:    4804        .H      LDR      r0,[pc,#16] ; [0x8001dbc] = 0x40105030
        0x08001dac:    6804        .h      LDR      r4,[r0,#0]
        0x08001dae:    439c        .C      BICS     r4,r4,r3
        0x08001db0:    430c        .C      ORRS     r4,r4,r1
        0x08001db2:    6004        .`      STR      r4,[r0,#0]
        0x08001db4:    4610        .F      MOV      r0,r2
        0x08001db6:    bdf0        ..      POP      {r4-r7,pc}
    $d
    __arm_cp.12_0
        0x08001db8:    40103844    D8.@    DCD    1074804804
    __arm_cp.12_1
        0x08001dbc:    40105030    0P.@    DCD    1074810928
    $t
    gpio_irq_hdl
        0x08001dc0:    b580        ..      PUSH     {r7,lr}
        0x08001dc2:    0080        ..      LSLS     r0,r0,#2
        0x08001dc4:    490c        .I      LDR      r1,[pc,#48] ; [0x8001df8] = 0x2000199c
        0x08001dc6:    5808        .X      LDR      r0,[r1,r0]
        0x08001dc8:    2800        .(      CMP      r0,#0
        0x08001dca:    d000        ..      BEQ      0x8001dce ; gpio_irq_hdl + 14
        0x08001dcc:    4780        .G      BLX      r0
        0x08001dce:    bd80        ..      POP      {r7,pc}
    gpio_isr
        0x08001dd0:    b570        p.      PUSH     {r4-r6,lr}
        0x08001dd2:    4808        .H      LDR      r0,[pc,#32] ; [0x8001df4] = 0x40104038
        0x08001dd4:    6805        .h      LDR      r5,[r0,#0]
        0x08001dd6:    2400        .$      MOVS     r4,#0
        0x08001dd8:    4e07        .N      LDR      r6,[pc,#28] ; [0x8001df8] = 0x2000199c
        0x08001dda:    07e8        ..      LSLS     r0,r5,#31
        0x08001ddc:    d003        ..      BEQ      0x8001de6 ; gpio_isr + 22
        0x08001dde:    5930        0Y      LDR      r0,[r6,r4]
        0x08001de0:    2800        .(      CMP      r0,#0
        0x08001de2:    d000        ..      BEQ      0x8001de6 ; gpio_isr + 22
        0x08001de4:    4780        .G      BLX      r0
        0x08001de6:    1d24        $.      ADDS     r4,r4,#4
        0x08001de8:    0428        (.      LSLS     r0,r5,#16
        0x08001dea:    0c45        E.      LSRS     r5,r0,#17
        0x08001dec:    2c40        @,      CMP      r4,#0x40
        0x08001dee:    d1f4        ..      BNE      0x8001dda ; gpio_isr + 10
        0x08001df0:    bd70        p.      POP      {r4-r6,pc}
        0x08001df2:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.15_0
        0x08001df4:    40104038    8@.@    DCD    1074806840
    __arm_cp.15_1
        0x08001df8:    2000199c    ...     DCD    536877468
    $t
    hal_clk_init
        0x08001dfc:    b510        ..      PUSH     {r4,lr}
        0x08001dfe:    4604        .F      MOV      r4,r0
        0x08001e00:    f7fff83a    ..:.    BL       clock_init ; 0x8000e78
        0x08001e04:    f7fff84a    ..J.    BL       clock_xtal_type_get ; 0x8000e9c
        0x08001e08:    1e41        A.      SUBS     r1,r0,#1
        0x08001e0a:    4188        .A      SBCS     r0,r0,r1
        0x08001e0c:    4903        .I      LDR      r1,[pc,#12] ; [0x8001e1c] = 0x20001990
        0x08001e0e:    7008        .p      STRB     r0,[r1,#0]
        0x08001e10:    f000ffda    ....    BL       pll_ana_clk_config ; 0x8002dc8
        0x08001e14:    4620         F      MOV      r0,r4
        0x08001e16:    f000fdc7    ....    BL       hal_setup_clk ; 0x80029a8
        0x08001e1a:    bd10        ..      POP      {r4,pc}
    $d
    __arm_cp.0_0
        0x08001e1c:    20001990    ...     DCD    536877456
    $t
    hal_dma_get_state
        0x08001e20:    2141        A!      MOVS     r1,#0x41
        0x08001e22:    5c40        @\      LDRB     r0,[r0,r1]
        0x08001e24:    4770        pG      BX       lr
        0x08001e26:    0000        ..      MOVS     r0,r0
    hal_dma_init
        0x08001e28:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08001e2a:    b085        ..      SUB      sp,sp,#0x14
        0x08001e2c:    2800        .(      CMP      r0,#0
        0x08001e2e:    d100        ..      BNE      0x8001e32 ; hal_dma_init + 10
        0x08001e30:    e08f        ..      B        0x8001f52 ; hal_dma_init + 298
        0x08001e32:    4605        .F      MOV      r5,r0
        0x08001e34:    6800        .h      LDR      r0,[r0,#0]
        0x08001e36:    4cf2        .L      LDR      r4,[pc,#968] ; [0x8002200] = 0x40100000
        0x08001e38:    42a0        .B      CMP      r0,r4
        0x08001e3a:    d000        ..      BEQ      0x8001e3e ; hal_dma_init + 22
        0x08001e3c:    e1a8        ..      B        0x8002190 ; hal_dma_init + 872
        0x08001e3e:    686e        nh      LDR      r6,[r5,#4]
        0x08001e40:    2e04        ..      CMP      r6,#4
        0x08001e42:    d300        ..      BCC      0x8001e46 ; hal_dma_init + 30
        0x08001e44:    e1a9        ..      B        0x800219a ; hal_dma_init + 882
        0x08001e46:    68e8        .h      LDR      r0,[r5,#0xc]
        0x08001e48:    210c        .!      MOVS     r1,#0xc
        0x08001e4a:    4001        .@      ANDS     r1,r1,r0
        0x08001e4c:    290c        .)      CMP      r1,#0xc
        0x08001e4e:    d100        ..      BNE      0x8001e52 ; hal_dma_init + 42
        0x08001e50:    e1a8        ..      B        0x80021a4 ; hal_dma_init + 892
        0x08001e52:    2160        `!      MOVS     r1,#0x60
        0x08001e54:    4001        .@      ANDS     r1,r1,r0
        0x08001e56:    2960        `)      CMP      r1,#0x60
        0x08001e58:    d100        ..      BNE      0x8001e5c ; hal_dma_init + 52
        0x08001e5a:    e1a8        ..      B        0x80021ae ; hal_dma_init + 902
        0x08001e5c:    2103        .!      MOVS     r1,#3
        0x08001e5e:    01ca        ..      LSLS     r2,r1,#7
        0x08001e60:    4603        .F      MOV      r3,r0
        0x08001e62:    4013        .@      ANDS     r3,r3,r2
        0x08001e64:    4293        .B      CMP      r3,r2
        0x08001e66:    d100        ..      BNE      0x8001e6a ; hal_dma_init + 66
        0x08001e68:    e1a6        ..      B        0x80021b8 ; hal_dma_init + 912
        0x08001e6a:    0249        I.      LSLS     r1,r1,#9
        0x08001e6c:    4008        .@      ANDS     r0,r0,r1
        0x08001e6e:    4288        .B      CMP      r0,r1
        0x08001e70:    d100        ..      BNE      0x8001e74 ; hal_dma_init + 76
        0x08001e72:    e1a6        ..      B        0x80021c2 ; hal_dma_init + 922
        0x08001e74:    4629        )F      MOV      r1,r5
        0x08001e76:    3140        @1      ADDS     r1,r1,#0x40
        0x08001e78:    2000        .       MOVS     r0,#0
        0x08001e7a:    7008        .p      STRB     r0,[r1,#0]
        0x08001e7c:    2002        .       MOVS     r0,#2
        0x08001e7e:    9102        ..      STR      r1,[sp,#8]
        0x08001e80:    7048        Hp      STRB     r0,[r1,#1]
        0x08001e82:    4620         F      MOV      r0,r4
        0x08001e84:    4631        1F      MOV      r1,r6
        0x08001e86:    f7fff9bf    ....    BL       dma_disable_channel ; 0x8001208
        0x08001e8a:    4620         F      MOV      r0,r4
        0x08001e8c:    4631        1F      MOV      r1,r6
        0x08001e8e:    f7fffa1b    ....    BL       dma_is_active_channel ; 0x80012c8
        0x08001e92:    2800        .(      CMP      r0,#0
        0x08001e94:    d1f9        ..      BNE      0x8001e8a ; hal_dma_init + 98
        0x08001e96:    2200        ."      MOVS     r2,#0
        0x08001e98:    4620         F      MOV      r0,r4
        0x08001e9a:    4631        1F      MOV      r1,r6
        0x08001e9c:    9203        ..      STR      r2,[sp,#0xc]
        0x08001e9e:    f7fffb39    ..9.    BL       dma_set_int_en ; 0x8001514
        0x08001ea2:    4620         F      MOV      r0,r4
        0x08001ea4:    4631        1F      MOV      r1,r6
        0x08001ea6:    f7fff9e1    ....    BL       dma_disable_it_tfr ; 0x800126c
        0x08001eaa:    4620         F      MOV      r0,r4
        0x08001eac:    4631        1F      MOV      r1,r6
        0x08001eae:    f7fff9b5    ....    BL       dma_disable_it_block ; 0x800121c
        0x08001eb2:    4620         F      MOV      r0,r4
        0x08001eb4:    4631        1F      MOV      r1,r6
        0x08001eb6:    f7fff9c5    ....    BL       dma_disable_it_error ; 0x8001244
        0x08001eba:    4620         F      MOV      r0,r4
        0x08001ebc:    4631        1F      MOV      r1,r6
        0x08001ebe:    f7fff9cb    ....    BL       dma_disable_it_src_tran ; 0x8001258
        0x08001ec2:    4620         F      MOV      r0,r4
        0x08001ec4:    4631        1F      MOV      r1,r6
        0x08001ec6:    f7fff9b3    ....    BL       dma_disable_it_dst_tran ; 0x8001230
        0x08001eca:    4620         F      MOV      r0,r4
        0x08001ecc:    4631        1F      MOV      r1,r6
        0x08001ece:    f7fff991    ....    BL       dma_clear_it_tfr ; 0x80011f4
        0x08001ed2:    4620         F      MOV      r0,r4
        0x08001ed4:    4631        1F      MOV      r1,r6
        0x08001ed6:    f7fff965    ..e.    BL       dma_clear_it_block ; 0x80011a4
        0x08001eda:    4620         F      MOV      r0,r4
        0x08001edc:    4631        1F      MOV      r1,r6
        0x08001ede:    f7fff975    ..u.    BL       dma_clear_it_error ; 0x80011cc
        0x08001ee2:    4620         F      MOV      r0,r4
        0x08001ee4:    4631        1F      MOV      r1,r6
        0x08001ee6:    f7fff97b    ..{.    BL       dma_clear_it_src_tran ; 0x80011e0
        0x08001eea:    4620         F      MOV      r0,r4
        0x08001eec:    4631        1F      MOV      r1,r6
        0x08001eee:    f7fff963    ..c.    BL       dma_clear_it_dst_tran ; 0x80011b8
        0x08001ef2:    68a8        .h      LDR      r0,[r5,#8]
        0x08001ef4:    1e47        G.      SUBS     r7,r0,#1
        0x08001ef6:    2f0a        ./      CMP      r7,#0xa
        0x08001ef8:    d300        ..      BCC      0x8001efc ; hal_dma_init + 212
        0x08001efa:    e167        g.      B        0x80021cc ; hal_dma_init + 932
        0x08001efc:    4620         F      MOV      r0,r4
        0x08001efe:    4631        1F      MOV      r1,r6
        0x08001f00:    f7fff9e2    ....    BL       dma_is_active_channel ; 0x80012c8
        0x08001f04:    2800        .(      CMP      r0,#0
        0x08001f06:    d16d        m.      BNE      0x8001fe4 ; hal_dma_init + 444
        0x08001f08:    2300        .#      MOVS     r3,#0
        0x08001f0a:    00b8        ..      LSLS     r0,r7,#2
        0x08001f0c:    a102        ..      ADR      r1,{pc}+0xc ; 0x8001f18
        0x08001f0e:    5808        .X      LDR      r0,[r1,r0]
        0x08001f10:    461a        .F      MOV      r2,r3
        0x08001f12:    4619        .F      MOV      r1,r3
        0x08001f14:    461f        .F      MOV      r7,r3
        0x08001f16:    4687        .F      MOV      pc,r0
    $d
        0x08001f18:    08001f41    A...    DCD    134225729
        0x08001f1c:    08001f73    s...    DCD    134225779
        0x08001f20:    08001f87    ....    DCD    134225799
        0x08001f24:    08001f57    W...    DCD    134225751
        0x08001f28:    08001fb9    ....    DCD    134225849
        0x08001f2c:    08001fa1    ....    DCD    134225825
        0x08001f30:    08001fa9    ....    DCD    134225833
        0x08001f34:    08001f9b    ....    DCD    134225819
        0x08001f38:    08001fb1    ....    DCD    134225841
        0x08001f3c:    08001f6d    m...    DCD    134225773
    $t
        0x08001f40:    2700        .'      MOVS     r7,#0
        0x08001f42:    4620         F      MOV      r0,r4
        0x08001f44:    4631        1F      MOV      r1,r6
        0x08001f46:    463a        :F      MOV      r2,r7
        0x08001f48:    f7fffaf2    ....    BL       dma_set_linked_list_loc ; 0x8001530
        0x08001f4c:    463a        :F      MOV      r2,r7
        0x08001f4e:    4639        9F      MOV      r1,r7
        0x08001f50:    e00a        ..      B        0x8001f68 ; hal_dma_init + 320
        0x08001f52:    2701        .'      MOVS     r7,#1
        0x08001f54:    e119        ..      B        0x800218a ; hal_dma_init + 866
        0x08001f56:    2700        .'      MOVS     r7,#0
        0x08001f58:    4620         F      MOV      r0,r4
        0x08001f5a:    4631        1F      MOV      r1,r6
        0x08001f5c:    463a        :F      MOV      r2,r7
        0x08001f5e:    f7fffae7    ....    BL       dma_set_linked_list_loc ; 0x8001530
        0x08001f62:    463a        :F      MOV      r2,r7
        0x08001f64:    2701        .'      MOVS     r7,#1
        0x08001f66:    4611        .F      MOV      r1,r2
        0x08001f68:    463b        ;F      MOV      r3,r7
        0x08001f6a:    e025        %.      B        0x8001fb8 ; hal_dma_init + 400
        0x08001f6c:    2201        ."      MOVS     r2,#1
        0x08001f6e:    4611        .F      MOV      r1,r2
        0x08001f70:    e018        ..      B        0x8001fa4 ; hal_dma_init + 380
        0x08001f72:    2700        .'      MOVS     r7,#0
        0x08001f74:    4620         F      MOV      r0,r4
        0x08001f76:    4631        1F      MOV      r1,r6
        0x08001f78:    463a        :F      MOV      r2,r7
        0x08001f7a:    f7fffad9    ....    BL       dma_set_linked_list_loc ; 0x8001530
        0x08001f7e:    463a        :F      MOV      r2,r7
        0x08001f80:    2301        .#      MOVS     r3,#1
        0x08001f82:    4639        9F      MOV      r1,r7
        0x08001f84:    e018        ..      B        0x8001fb8 ; hal_dma_init + 400
        0x08001f86:    2700        .'      MOVS     r7,#0
        0x08001f88:    4620         F      MOV      r0,r4
        0x08001f8a:    4631        1F      MOV      r1,r6
        0x08001f8c:    463a        :F      MOV      r2,r7
        0x08001f8e:    f7fffacf    ....    BL       dma_set_linked_list_loc ; 0x8001530
        0x08001f92:    463a        :F      MOV      r2,r7
        0x08001f94:    2701        .'      MOVS     r7,#1
        0x08001f96:    4611        .F      MOV      r1,r2
        0x08001f98:    e00d        ..      B        0x8001fb6 ; hal_dma_init + 398
        0x08001f9a:    2201        ."      MOVS     r2,#1
        0x08001f9c:    4619        .F      MOV      r1,r3
        0x08001f9e:    e001        ..      B        0x8001fa4 ; hal_dma_init + 380
        0x08001fa0:    2101        .!      MOVS     r1,#1
        0x08001fa2:    461a        .F      MOV      r2,r3
        0x08001fa4:    461f        .F      MOV      r7,r3
        0x08001fa6:    e007        ..      B        0x8001fb8 ; hal_dma_init + 400
        0x08001fa8:    2101        .!      MOVS     r1,#1
        0x08001faa:    461a        .F      MOV      r2,r3
        0x08001fac:    460f        .F      MOV      r7,r1
        0x08001fae:    e003        ..      B        0x8001fb8 ; hal_dma_init + 400
        0x08001fb0:    2201        ."      MOVS     r2,#1
        0x08001fb2:    4619        .F      MOV      r1,r3
        0x08001fb4:    461f        .F      MOV      r7,r3
        0x08001fb6:    4613        .F      MOV      r3,r2
        0x08001fb8:    9701        ..      STR      r7,[sp,#4]
        0x08001fba:    9304        ..      STR      r3,[sp,#0x10]
        0x08001fbc:    4620         F      MOV      r0,r4
        0x08001fbe:    460f        .F      MOV      r7,r1
        0x08001fc0:    4631        1F      MOV      r1,r6
        0x08001fc2:    f7fffb4f    ..O.    BL       dma_set_src_linked_list_en ; 0x8001664
        0x08001fc6:    4620         F      MOV      r0,r4
        0x08001fc8:    4631        1F      MOV      r1,r6
        0x08001fca:    463a        :F      MOV      r2,r7
        0x08001fcc:    f7fffa04    ....    BL       dma_set_dst_linked_list_en ; 0x80013d8
        0x08001fd0:    4620         F      MOV      r0,r4
        0x08001fd2:    4631        1F      MOV      r1,r6
        0x08001fd4:    9a01        ..      LDR      r2,[sp,#4]
        0x08001fd6:    f7fffb57    ..W.    BL       dma_set_src_realod_en ; 0x8001688
        0x08001fda:    4620         F      MOV      r0,r4
        0x08001fdc:    4631        1F      MOV      r1,r6
        0x08001fde:    9a04        ..      LDR      r2,[sp,#0x10]
        0x08001fe0:    f7fffa0a    ....    BL       dma_set_dst_reload_en ; 0x80013f8
        0x08001fe4:    69ea        .i      LDR      r2,[r5,#0x1c]
        0x08001fe6:    4620         F      MOV      r0,r4
        0x08001fe8:    4631        1F      MOV      r1,r6
        0x08001fea:    f7fffaa1    ....    BL       dma_set_linked_list_loc ; 0x8001530
        0x08001fee:    68e8        .h      LDR      r0,[r5,#0xc]
        0x08001ff0:    0640        @.      LSLS     r0,r0,#25
        0x08001ff2:    0f42        B.      LSRS     r2,r0,#29
        0x08001ff4:    4620         F      MOV      r0,r4
        0x08001ff6:    4631        1F      MOV      r1,r6
        0x08001ff8:    f7fffb74    ..t.    BL       dma_set_src_tr_width ; 0x80016e4
        0x08001ffc:    68e8        .h      LDR      r0,[r5,#0xc]
        0x08001ffe:    0700        ..      LSLS     r0,r0,#28
        0x08002000:    0f42        B.      LSRS     r2,r0,#29
        0x08002002:    4620         F      MOV      r0,r4
        0x08002004:    4631        1F      MOV      r1,r6
        0x08002006:    f7fffa49    ..I.    BL       dma_set_dst_tr_width ; 0x800149c
        0x0800200a:    68e8        .h      LDR      r0,[r5,#0xc]
        0x0800200c:    0540        @.      LSLS     r0,r0,#21
        0x0800200e:    0f82        ..      LSRS     r2,r0,#30
        0x08002010:    4620         F      MOV      r0,r4
        0x08002012:    4631        1F      MOV      r1,r6
        0x08002014:    f7fffaa4    ....    BL       dma_set_src_addr_inc ; 0x8001560
        0x08002018:    68e8        .h      LDR      r0,[r5,#0xc]
        0x0800201a:    05c0        ..      LSLS     r0,r0,#23
        0x0800201c:    0f82        ..      LSRS     r2,r0,#30
        0x0800201e:    4620         F      MOV      r0,r4
        0x08002020:    4631        1F      MOV      r1,r6
        0x08002022:    f7fff989    ....    BL       dma_set_dst_addr_inc ; 0x8001338
        0x08002026:    68e8        .h      LDR      r0,[r5,#0xc]
        0x08002028:    03c0        ..      LSLS     r0,r0,#15
        0x0800202a:    0f42        B.      LSRS     r2,r0,#29
        0x0800202c:    4620         F      MOV      r0,r4
        0x0800202e:    4631        1F      MOV      r1,r6
        0x08002030:    f7fffaa6    ....    BL       dma_set_src_burst_length ; 0x8001580
        0x08002034:    68e8        .h      LDR      r0,[r5,#0xc]
        0x08002036:    0480        ..      LSLS     r0,r0,#18
        0x08002038:    0f42        B.      LSRS     r2,r0,#29
        0x0800203a:    4620         F      MOV      r0,r4
        0x0800203c:    4631        1F      MOV      r1,r6
        0x0800203e:    f7fff98b    ....    BL       dma_set_dst_burst_length ; 0x8001358
        0x08002042:    68e8        .h      LDR      r0,[r5,#0xc]
        0x08002044:    0380        ..      LSLS     r0,r0,#14
        0x08002046:    0fc2        ..      LSRS     r2,r0,#31
        0x08002048:    4620         F      MOV      r0,r4
        0x0800204a:    4631        1F      MOV      r1,r6
        0x0800204c:    f7fffab6    ....    BL       dma_set_src_gather_en ; 0x80015bc
        0x08002050:    6a2a        *j      LDR      r2,[r5,#0x20]
        0x08002052:    0b10        ..      LSRS     r0,r2,#12
        0x08002054:    d000        ..      BEQ      0x8002058 ; hal_dma_init + 560
        0x08002056:    e0be        ..      B        0x80021d6 ; hal_dma_init + 942
        0x08002058:    6a68        hj      LDR      r0,[r5,#0x24]
        0x0800205a:    0d00        ..      LSRS     r0,r0,#20
        0x0800205c:    d000        ..      BEQ      0x8002060 ; hal_dma_init + 568
        0x0800205e:    e0bf        ..      B        0x80021e0 ; hal_dma_init + 952
        0x08002060:    2701        .'      MOVS     r7,#1
        0x08002062:    0338        8.      LSLS     r0,r7,#12
        0x08002064:    9004        ..      STR      r0,[sp,#0x10]
        0x08002066:    4620         F      MOV      r0,r4
        0x08002068:    4631        1F      MOV      r1,r6
        0x0800206a:    f7fffa99    ....    BL       dma_set_src_gather_cnt ; 0x80015a0
        0x0800206e:    6a6a        jj      LDR      r2,[r5,#0x24]
        0x08002070:    4620         F      MOV      r0,r4
        0x08002072:    4631        1F      MOV      r1,r6
        0x08002074:    f7fffab2    ....    BL       dma_set_src_gather_interval ; 0x80015dc
        0x08002078:    68e8        .h      LDR      r0,[r5,#0xc]
        0x0800207a:    0340        @.      LSLS     r0,r0,#13
        0x0800207c:    0fc2        ..      LSRS     r2,r0,#31
        0x0800207e:    4620         F      MOV      r0,r4
        0x08002080:    4631        1F      MOV      r1,r6
        0x08002082:    f7fff9d5    ....    BL       dma_set_dst_scatter_en ; 0x8001430
        0x08002086:    6aaa        .j      LDR      r2,[r5,#0x28]
        0x08002088:    9804        ..      LDR      r0,[sp,#0x10]
        0x0800208a:    4282        .B      CMP      r2,r0
        0x0800208c:    d300        ..      BCC      0x8002090 ; hal_dma_init + 616
        0x0800208e:    e0ac        ..      B        0x80021ea ; hal_dma_init + 962
        0x08002090:    9704        ..      STR      r7,[sp,#0x10]
        0x08002092:    0538        8.      LSLS     r0,r7,#20
        0x08002094:    6ae9        .j      LDR      r1,[r5,#0x2c]
        0x08002096:    4281        .B      CMP      r1,r0
        0x08002098:    9f03        ..      LDR      r7,[sp,#0xc]
        0x0800209a:    d300        ..      BCC      0x800209e ; hal_dma_init + 630
        0x0800209c:    e0aa        ..      B        0x80021f4 ; hal_dma_init + 972
        0x0800209e:    4620         F      MOV      r0,r4
        0x080020a0:    4631        1F      MOV      r1,r6
        0x080020a2:    f7fff9b7    ....    BL       dma_set_dst_scatter_cnt ; 0x8001414
        0x080020a6:    6aea        .j      LDR      r2,[r5,#0x2c]
        0x080020a8:    4620         F      MOV      r0,r4
        0x080020aa:    4631        1F      MOV      r1,r6
        0x080020ac:    f7fff9d0    ....    BL       dma_set_dst_scatter_interval ; 0x8001450
        0x080020b0:    68e8        .h      LDR      r0,[r5,#0xc]
        0x080020b2:    0240        @.      LSLS     r0,r0,#9
        0x080020b4:    0f42        B.      LSRS     r2,r0,#29
        0x080020b6:    4620         F      MOV      r0,r4
        0x080020b8:    4631        1F      MOV      r1,r6
        0x080020ba:    f7fffa1b    ....    BL       dma_set_flowctrl ; 0x80014f4
        0x080020be:    8aa8        ..      LDRH     r0,[r5,#0x14]
        0x080020c0:    2207        ."      MOVS     r2,#7
        0x080020c2:    4002        .@      ANDS     r2,r2,r0
        0x080020c4:    4620         F      MOV      r0,r4
        0x080020c6:    4631        1F      MOV      r1,r6
        0x080020c8:    f7fff91e    ....    BL       dma_set_channel_priority ; 0x8001308
        0x080020cc:    8aa8        ..      LDRH     r0,[r5,#0x14]
        0x080020ce:    0700        ..      LSLS     r0,r0,#28
        0x080020d0:    0fc2        ..      LSRS     r2,r0,#31
        0x080020d2:    4620         F      MOV      r0,r4
        0x080020d4:    4631        1F      MOV      r1,r6
        0x080020d6:    f7fffab3    ....    BL       dma_set_src_handshake_type ; 0x8001640
        0x080020da:    8aa8        ..      LDRH     r0,[r5,#0x14]
        0x080020dc:    06c0        ..      LSLS     r0,r0,#27
        0x080020de:    0fc2        ..      LSRS     r2,r0,#31
        0x080020e0:    4620         F      MOV      r0,r4
        0x080020e2:    4631        1F      MOV      r1,r6
        0x080020e4:    f7fff968    ..h.    BL       dma_set_dst_handshake_type ; 0x80013b8
        0x080020e8:    8aa8        ..      LDRH     r0,[r5,#0x14]
        0x080020ea:    0701        ..      LSLS     r1,r0,#28
        0x080020ec:    d40c        ..      BMI      0x8002108 ; hal_dma_init + 736
        0x080020ee:    8aea        ..      LDRH     r2,[r5,#0x16]
        0x080020f0:    4620         F      MOV      r0,r4
        0x080020f2:    4631        1F      MOV      r1,r6
        0x080020f4:    f7fffa84    ....    BL       dma_set_src_handshake_if ; 0x8001600
        0x080020f8:    7eaa        .~      LDRB     r2,[r5,#0x1a]
        0x080020fa:    9804        ..      LDR      r0,[sp,#0x10]
        0x080020fc:    4002        .@      ANDS     r2,r2,r0
        0x080020fe:    4620         F      MOV      r0,r4
        0x08002100:    4631        1F      MOV      r1,r6
        0x08002102:    f7fffa8d    ....    BL       dma_set_src_handshake_polarity ; 0x8001620
        0x08002106:    8aa8        ..      LDRH     r0,[r5,#0x14]
        0x08002108:    06c0        ..      LSLS     r0,r0,#27
        0x0800210a:    d40b        ..      BMI      0x8002124 ; hal_dma_init + 764
        0x0800210c:    8b2a        *.      LDRH     r2,[r5,#0x18]
        0x0800210e:    4620         F      MOV      r0,r4
        0x08002110:    4631        1F      MOV      r1,r6
        0x08002112:    f7fff931    ..1.    BL       dma_set_dst_handshake_if ; 0x8001378
        0x08002116:    7ea8        .~      LDRB     r0,[r5,#0x1a]
        0x08002118:    0780        ..      LSLS     r0,r0,#30
        0x0800211a:    0fc2        ..      LSRS     r2,r0,#31
        0x0800211c:    4620         F      MOV      r0,r4
        0x0800211e:    4631        1F      MOV      r1,r6
        0x08002120:    f7fff93a    ..:.    BL       dma_set_dst_handshake_polarity ; 0x8001398
        0x08002124:    7ea8        .~      LDRB     r0,[r5,#0x1a]
        0x08002126:    06c0        ..      LSLS     r0,r0,#27
        0x08002128:    0fc2        ..      LSRS     r2,r0,#31
        0x0800212a:    4620         F      MOV      r0,r4
        0x0800212c:    4631        1F      MOV      r1,r6
        0x0800212e:    f7fffac9    ....    BL       dma_set_src_status_update_en ; 0x80016c4
        0x08002132:    7ea8        .~      LDRB     r0,[r5,#0x1a]
        0x08002134:    0680        ..      LSLS     r0,r0,#26
        0x08002136:    0fc2        ..      LSRS     r2,r0,#31
        0x08002138:    4620         F      MOV      r0,r4
        0x0800213a:    4631        1F      MOV      r1,r6
        0x0800213c:    f7fff9a0    ....    BL       dma_set_dst_status_update_en ; 0x8001480
        0x08002140:    7ea8        .~      LDRB     r0,[r5,#0x1a]
        0x08002142:    06c0        ..      LSLS     r0,r0,#27
        0x08002144:    463a        :F      MOV      r2,r7
        0x08002146:    d500        ..      BPL      0x800214a ; hal_dma_init + 802
        0x08002148:    6b2a        *k      LDR      r2,[r5,#0x30]
        0x0800214a:    4620         F      MOV      r0,r4
        0x0800214c:    4631        1F      MOV      r1,r6
        0x0800214e:    f7fffaad    ....    BL       dma_set_src_status_addr ; 0x80016ac
        0x08002152:    7ea8        .~      LDRB     r0,[r5,#0x1a]
        0x08002154:    0680        ..      LSLS     r0,r0,#26
        0x08002156:    463a        :F      MOV      r2,r7
        0x08002158:    d500        ..      BPL      0x800215c ; hal_dma_init + 820
        0x0800215a:    6b6a        jk      LDR      r2,[r5,#0x34]
        0x0800215c:    4620         F      MOV      r0,r4
        0x0800215e:    4631        1F      MOV      r1,r6
        0x08002160:    f7fff984    ....    BL       dma_set_dst_status_addr ; 0x800146c
        0x08002164:    7ea8        .~      LDRB     r0,[r5,#0x1a]
        0x08002166:    0640        @.      LSLS     r0,r0,#25
        0x08002168:    0fc2        ..      LSRS     r2,r0,#31
        0x0800216a:    4620         F      MOV      r0,r4
        0x0800216c:    4631        1F      MOV      r1,r6
        0x0800216e:    f7fff9a3    ....    BL       dma_set_fifo_mode ; 0x80014b8
        0x08002172:    7ea8        .~      LDRB     r0,[r5,#0x1a]
        0x08002174:    09c2        ..      LSRS     r2,r0,#7
        0x08002176:    4620         F      MOV      r0,r4
        0x08002178:    4631        1F      MOV      r1,r6
        0x0800217a:    f7fff9ab    ....    BL       dma_set_flow_control_mode ; 0x80014d4
        0x0800217e:    4620         F      MOV      r0,r4
        0x08002180:    f7fff88a    ....    BL       dma_enable_global ; 0x8001298
        0x08002184:    9802        ..      LDR      r0,[sp,#8]
        0x08002186:    9904        ..      LDR      r1,[sp,#0x10]
        0x08002188:    7041        Ap      STRB     r1,[r0,#1]
        0x0800218a:    4638        8F      MOV      r0,r7
        0x0800218c:    b005        ..      ADD      sp,sp,#0x14
        0x0800218e:    bdf0        ..      POP      {r4-r7,pc}
        0x08002190:    206d        m       MOVS     r0,#0x6d
        0x08002192:    491c        .I      LDR      r1,[pc,#112] ; [0x8002204] = 0x8004702
        0x08002194:    a21c        ..      ADR      r2,{pc}+0x74 ; 0x8002208
        0x08002196:    f7fefc27    ..'.    BL       __assert_func ; 0x80009e8
        0x0800219a:    206e        n       MOVS     r0,#0x6e
        0x0800219c:    4919        .I      LDR      r1,[pc,#100] ; [0x8002204] = 0x8004702
        0x0800219e:    a220         .      ADR      r2,{pc}+0x82 ; 0x8002220
        0x080021a0:    f7fefc22    ..".    BL       __assert_func ; 0x80009e8
        0x080021a4:    2070        p       MOVS     r0,#0x70
        0x080021a6:    4917        .I      LDR      r1,[pc,#92] ; [0x8002204] = 0x8004702
        0x080021a8:    4a36        6J      LDR      r2,[pc,#216] ; [0x8002284] = 0x80045f5
        0x080021aa:    f7fefc1d    ....    BL       __assert_func ; 0x80009e8
        0x080021ae:    2071        q       MOVS     r0,#0x71
        0x080021b0:    4914        .I      LDR      r1,[pc,#80] ; [0x8002204] = 0x8004702
        0x080021b2:    4a33        3J      LDR      r2,[pc,#204] ; [0x8002280] = 0x80045c4
        0x080021b4:    f7fefc18    ....    BL       __assert_func ; 0x80009e8
        0x080021b8:    2072        r       MOVS     r0,#0x72
        0x080021ba:    4912        .I      LDR      r1,[pc,#72] ; [0x8002204] = 0x8004702
        0x080021bc:    4a2f        /J      LDR      r2,[pc,#188] ; [0x800227c] = 0x800458e
        0x080021be:    f7fefc13    ....    BL       __assert_func ; 0x80009e8
        0x080021c2:    2073        s       MOVS     r0,#0x73
        0x080021c4:    490f        .I      LDR      r1,[pc,#60] ; [0x8002204] = 0x8004702
        0x080021c6:    4a2c        ,J      LDR      r2,[pc,#176] ; [0x8002278] = 0x8004558
        0x080021c8:    f7fefc0e    ....    BL       __assert_func ; 0x80009e8
        0x080021cc:    2098        .       MOVS     r0,#0x98
        0x080021ce:    490d        .I      LDR      r1,[pc,#52] ; [0x8002204] = 0x8004702
        0x080021d0:    a219        ..      ADR      r2,{pc}+0x68 ; 0x8002238
        0x080021d2:    f7fefc09    ....    BL       __assert_func ; 0x80009e8
        0x080021d6:    20a6        .       MOVS     r0,#0xa6
        0x080021d8:    490a        .I      LDR      r1,[pc,#40] ; [0x8002204] = 0x8004702
        0x080021da:    4a23        #J      LDR      r2,[pc,#140] ; [0x8002268] = 0x800469e
        0x080021dc:    f7fefc04    ....    BL       __assert_func ; 0x80009e8
        0x080021e0:    20a7        .       MOVS     r0,#0xa7
        0x080021e2:    4908        .I      LDR      r1,[pc,#32] ; [0x8002204] = 0x8004702
        0x080021e4:    4a21        !J      LDR      r2,[pc,#132] ; [0x800226c] = 0x8004626
        0x080021e6:    f7fefbff    ....    BL       __assert_func ; 0x80009e8
        0x080021ea:    20ac        .       MOVS     r0,#0xac
        0x080021ec:    4905        .I      LDR      r1,[pc,#20] ; [0x8002204] = 0x8004702
        0x080021ee:    4a20         J      LDR      r2,[pc,#128] ; [0x8002270] = 0x80046cf
        0x080021f0:    f7fefbfa    ....    BL       __assert_func ; 0x80009e8
        0x080021f4:    20ad        .       MOVS     r0,#0xad
        0x080021f6:    4903        .I      LDR      r1,[pc,#12] ; [0x8002204] = 0x8004702
        0x080021f8:    4a1e        .J      LDR      r2,[pc,#120] ; [0x8002274] = 0x8004661
        0x080021fa:    f7fefbf5    ....    BL       __assert_func ; 0x80009e8
        0x080021fe:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.0_0
        0x08002200:    40100000    ...@    DCD    1074790400
    __arm_cp.0_1
        0x08002204:    08004702    .G..    DCD    134235906
        0x08002208:    445f5349    IS_D    DCD    1147097929
        0x0800220c:    495f414d    MA_I    DCD    1230979405
        0x08002210:    4154534e    NSTA    DCD    1096045390
        0x08002214:    2845434e    NCE(    DCD    675627854
        0x08002218:    78616d64    dmax    DCD    2019650916
        0x0800221c:    00000029    )...    DCD    41
        0x08002220:    445f5349    IS_D    DCD    1147097929
        0x08002224:    435f414d    MA_C    DCD    1130316109
        0x08002228:    4e4e4148    HANN    DCD    1313751368
        0x0800222c:    63284c45    EL(c    DCD    1663585349
        0x08002230:    786e6168    hanx    DCD    2020499816
        0x08002234:    00000029    )...    DCD    41
        0x08002238:    445f5349    IS_D    DCD    1147097929
        0x0800223c:    545f414d    MA_T    DCD    1415528781
        0x08002240:    534e4152    RANS    DCD    1397637458
        0x08002244:    5f524546    FER_    DCD    1599227206
        0x08002248:    45505954    TYPE    DCD    1162893652
        0x0800224c:    6d646828    (hdm    DCD    1835296808
        0x08002250:    693e2d61    a->i    DCD    1765682529
        0x08002254:    2e74696e    nit.    DCD    779381102
        0x08002258:    6e617274    tran    DCD    1851880052
        0x0800225c:    72656673    sfer    DCD    1919247987
        0x08002260:    7079745f    _typ    DCD    1887007839
        0x08002264:    00002965    e)..    DCD    10597
    __arm_cp.0_5
        0x08002268:    0800469e    .F..    DCD    134235806
    __arm_cp.0_6
        0x0800226c:    08004626    &F..    DCD    134235686
    __arm_cp.0_7
        0x08002270:    080046cf    .F..    DCD    134235855
    __arm_cp.0_8
        0x08002274:    08004661    aF..    DCD    134235745
    __arm_cp.0_9
        0x08002278:    08004558    XE..    DCD    134235480
    __arm_cp.0_10
        0x0800227c:    0800458e    .E..    DCD    134235534
    __arm_cp.0_11
        0x08002280:    080045c4    .E..    DCD    134235588
    __arm_cp.0_12
        0x08002284:    080045f5    .E..    DCD    134235637
    $t
    hal_dma_init_struct_init
        0x08002288:    b510        ..      PUSH     {r4,lr}
        0x0800228a:    2800        .(      CMP      r0,#0
        0x0800228c:    d025        %.      BEQ      0x80022da ; hal_dma_init_struct_init + 82
        0x0800228e:    2400        .$      MOVS     r4,#0
        0x08002290:    6004        .`      STR      r4,[r0,#0]
        0x08002292:    2109        .!      MOVS     r1,#9
        0x08002294:    8281        ..      STRH     r1,[r0,#0x14]
        0x08002296:    2108        .!      MOVS     r1,#8
        0x08002298:    8241        A.      STRH     r1,[r0,#0x12]
        0x0800229a:    2101        .!      MOVS     r1,#1
        0x0800229c:    6041        A`      STR      r1,[r0,#4]
        0x0800229e:    68c1        .h      LDR      r1,[r0,#0xc]
        0x080022a0:    4a0f        .J      LDR      r2,[pc,#60] ; [0x80022e0] = 0xffffe000
        0x080022a2:    400a        .@      ANDS     r2,r2,r1
        0x080022a4:    60c2        .`      STR      r2,[r0,#0xc]
        0x080022a6:    7d81        .}      LDRB     r1,[r0,#0x16]
        0x080022a8:    2203        ."      MOVS     r2,#3
        0x080022aa:    400a        .@      ANDS     r2,r2,r1
        0x080022ac:    7582        .u      STRB     r2,[r0,#0x16]
        0x080022ae:    7dc1        .}      LDRB     r1,[r0,#0x17]
        0x080022b0:    22c0        ."      MOVS     r2,#0xc0
        0x080022b2:    400a        .@      ANDS     r2,r2,r1
        0x080022b4:    75c2        .u      STRB     r2,[r0,#0x17]
        0x080022b6:    6881        .h      LDR      r1,[r0,#8]
        0x080022b8:    4a0a        .J      LDR      r2,[pc,#40] ; [0x80022e4] = 0xe7880000
        0x080022ba:    400a        .@      ANDS     r2,r2,r1
        0x080022bc:    2105        .!      MOVS     r1,#5
        0x080022be:    0209        ..      LSLS     r1,r1,#8
        0x080022c0:    1851        Q.      ADDS     r1,r2,r1
        0x080022c2:    6081        .`      STR      r1,[r0,#8]
        0x080022c4:    8a01        ..      LDRH     r1,[r0,#0x10]
        0x080022c6:    2218        ."      MOVS     r2,#0x18
        0x080022c8:    430a        .C      ORRS     r2,r2,r1
        0x080022ca:    2107        .!      MOVS     r1,#7
        0x080022cc:    438a        .C      BICS     r2,r2,r1
        0x080022ce:    8202        ..      STRH     r2,[r0,#0x10]
        0x080022d0:    3018        .0      ADDS     r0,r0,#0x18
        0x080022d2:    211c        .!      MOVS     r1,#0x1c
        0x080022d4:    f7fef96b    ..k.    BL       __aeabi_memclr4 ; 0x80005ae
        0x080022d8:    e000        ..      B        0x80022dc ; hal_dma_init_struct_init + 84
        0x080022da:    2401        .$      MOVS     r4,#1
        0x080022dc:    4620         F      MOV      r0,r4
        0x080022de:    bd10        ..      POP      {r4,pc}
    $d
    __arm_cp.3_0
        0x080022e0:    ffffe000    ....    DCD    4294959104
    __arm_cp.3_1
        0x080022e4:    e7880000    ....    DCD    3884449792
    $t
    hal_dma_poll_transfer
        0x080022e8:    b5f0        ..      PUSH     {r4-r7,lr}
        0x080022ea:    b081        ..      SUB      sp,sp,#4
        0x080022ec:    4604        .F      MOV      r4,r0
        0x080022ee:    c860        `.      LDM      r0!,{r5,r6}
        0x080022f0:    3808        .8      SUBS     r0,r0,#8
        0x080022f2:    4607        .F      MOV      r7,r0
        0x080022f4:    3740        @7      ADDS     r7,r7,#0x40
        0x080022f6:    4628        (F      MOV      r0,r5
        0x080022f8:    4631        1F      MOV      r1,r6
        0x080022fa:    f7feffe5    ....    BL       dma_is_active_channel ; 0x80012c8
        0x080022fe:    2800        .(      CMP      r0,#0
        0x08002300:    d1f9        ..      BNE      0x80022f6 ; hal_dma_poll_transfer + 14
        0x08002302:    7b20         {      LDRB     r0,[r4,#0xc]
        0x08002304:    07c0        ..      LSLS     r0,r0,#31
        0x08002306:    d005        ..      BEQ      0x8002314 ; hal_dma_poll_transfer + 44
        0x08002308:    4628        (F      MOV      r0,r5
        0x0800230a:    4631        1F      MOV      r1,r6
        0x0800230c:    f7feffd0    ....    BL       dma_get_raw_tfr ; 0x80012b0
        0x08002310:    2800        .(      CMP      r0,#0
        0x08002312:    d007        ..      BEQ      0x8002324 ; hal_dma_poll_transfer + 60
        0x08002314:    2001        .       MOVS     r0,#1
        0x08002316:    7078        xp      STRB     r0,[r7,#1]
        0x08002318:    2000        .       MOVS     r0,#0
        0x0800231a:    6620         f      STR      r0,[r4,#0x60]
        0x0800231c:    2100        .!      MOVS     r1,#0
        0x0800231e:    7039        9p      STRB     r1,[r7,#0]
        0x08002320:    b001        ..      ADD      sp,sp,#4
        0x08002322:    bdf0        ..      POP      {r4-r7,pc}
        0x08002324:    2004        .       MOVS     r0,#4
        0x08002326:    7078        xp      STRB     r0,[r7,#1]
        0x08002328:    2001        .       MOVS     r0,#1
        0x0800232a:    e7f6        ..      B        0x800231a ; hal_dma_poll_transfer + 50
    hal_dma_start
        0x0800232c:    b5f0        ..      PUSH     {r4-r7,lr}
        0x0800232e:    b083        ..      SUB      sp,sp,#0xc
        0x08002330:    4607        .F      MOV      r7,r0
        0x08002332:    2040        @       MOVS     r0,#0x40
        0x08002334:    5c38        8\      LDRB     r0,[r7,r0]
        0x08002336:    2402        .$      MOVS     r4,#2
        0x08002338:    2801        .(      CMP      r0,#1
        0x0800233a:    d026        &.      BEQ      0x800238a ; hal_dma_start + 94
        0x0800233c:    6838        8h      LDR      r0,[r7,#0]
        0x0800233e:    9002        ..      STR      r0,[sp,#8]
        0x08002340:    687e        ~h      LDR      r6,[r7,#4]
        0x08002342:    4638        8F      MOV      r0,r7
        0x08002344:    3040        @0      ADDS     r0,r0,#0x40
        0x08002346:    2501        .%      MOVS     r5,#1
        0x08002348:    7005        .p      STRB     r5,[r0,#0]
        0x0800234a:    7845        Ex      LDRB     r5,[r0,#1]
        0x0800234c:    2d01        .-      CMP      r5,#1
        0x0800234e:    d11a        ..      BNE      0x8002386 ; hal_dma_start + 90
        0x08002350:    9c08        ..      LDR      r4,[sp,#0x20]
        0x08002352:    9401        ..      STR      r4,[sp,#4]
        0x08002354:    2402        .$      MOVS     r4,#2
        0x08002356:    7044        Dp      STRB     r4,[r0,#1]
        0x08002358:    2400        .$      MOVS     r4,#0
        0x0800235a:    663c        <f      STR      r4,[r7,#0x60]
        0x0800235c:    4638        8F      MOV      r0,r7
        0x0800235e:    f7fff9d1    ....    BL       dma_setconfig ; 0x8001704
        0x08002362:    9d02        ..      LDR      r5,[sp,#8]
        0x08002364:    4628        (F      MOV      r0,r5
        0x08002366:    4631        1F      MOV      r1,r6
        0x08002368:    f7feff10    ....    BL       dma_clear_block_done_flag ; 0x800118c
        0x0800236c:    9801        ..      LDR      r0,[sp,#4]
        0x0800236e:    63b8        .c      STR      r0,[r7,#0x38]
        0x08002370:    63fc        .c      STR      r4,[r7,#0x3c]
        0x08002372:    4628        (F      MOV      r0,r5
        0x08002374:    4631        1F      MOV      r1,r6
        0x08002376:    4622        "F      MOV      r2,r4
        0x08002378:    f7fff8cc    ....    BL       dma_set_int_en ; 0x8001514
        0x0800237c:    4628        (F      MOV      r0,r5
        0x0800237e:    4631        1F      MOV      r1,r6
        0x08002380:    f7feff7e    ..~.    BL       dma_enable_channel ; 0x8001280
        0x08002384:    e001        ..      B        0x800238a ; hal_dma_start + 94
        0x08002386:    2100        .!      MOVS     r1,#0
        0x08002388:    7001        .p      STRB     r1,[r0,#0]
        0x0800238a:    4620         F      MOV      r0,r4
        0x0800238c:    b003        ..      ADD      sp,sp,#0xc
        0x0800238e:    bdf0        ..      POP      {r4-r7,pc}
    hal_dualtimer_delay_us
        0x08002390:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x08002392:    b082        ..      SUB      sp,sp,#8
        0x08002394:    4605        .F      MOV      r5,r0
        0x08002396:    f7fefc07    ....    BL       clk_mcu_get ; 0x8000ba8
        0x0800239a:    490a        .I      LDR      r1,[pc,#40] ; [0x80023c4] = 0xf4240
        0x0800239c:    f7fef90a    ....    BL       __aeabi_uidiv ; 0x80005b4
        0x080023a0:    4604        .F      MOV      r4,r0
        0x080023a2:    436c        lC      MULS     r4,r5,r4
        0x080023a4:    d00b        ..      BEQ      0x80023be ; hal_dualtimer_delay_us + 46
        0x080023a6:    2001        .       MOVS     r0,#1
        0x080023a8:    f7fff9ca    ....    BL       dualtimer_get_value ; 0x8001740
        0x080023ac:    4605        .F      MOV      r5,r0
        0x080023ae:    2001        .       MOVS     r0,#1
        0x080023b0:    f7fff9c6    ....    BL       dualtimer_get_value ; 0x8001740
        0x080023b4:    9001        ..      STR      r0,[sp,#4]
        0x080023b6:    9801        ..      LDR      r0,[sp,#4]
        0x080023b8:    1a28        (.      SUBS     r0,r5,r0
        0x080023ba:    42a0        .B      CMP      r0,r4
        0x080023bc:    d3f7        ..      BCC      0x80023ae ; hal_dualtimer_delay_us + 30
        0x080023be:    b002        ..      ADD      sp,sp,#8
        0x080023c0:    bdb0        ..      POP      {r4,r5,r7,pc}
        0x080023c2:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.5_0
        0x080023c4:    000f4240    @B..    DCD    1000000
    $t
    hal_dualtimer_init
        0x080023c8:    b570        p.      PUSH     {r4-r6,lr}
        0x080023ca:    b082        ..      SUB      sp,sp,#8
        0x080023cc:    f7fff9d6    ....    BL       dualtimer_init ; 0x800177c
        0x080023d0:    466d        mF      MOV      r5,sp
        0x080023d2:    4628        (F      MOV      r0,r5
        0x080023d4:    f7fff9ac    ....    BL       dualtimer_get_default_config ; 0x8001730
        0x080023d8:    2401        .$      MOVS     r4,#1
        0x080023da:    702c        ,p      STRB     r4,[r5,#0]
        0x080023dc:    806c        l.      STRH     r4,[r5,#2]
        0x080023de:    2600        .&      MOVS     r6,#0
        0x080023e0:    4628        (F      MOV      r0,r5
        0x080023e2:    4631        1F      MOV      r1,r6
        0x080023e4:    f7fff9ce    ....    BL       dualtimer_set_config ; 0x8001784
        0x080023e8:    4628        (F      MOV      r0,r5
        0x080023ea:    f7fff9a1    ....    BL       dualtimer_get_default_config ; 0x8001730
        0x080023ee:    70ee        .p      STRB     r6,[r5,#3]
        0x080023f0:    702c        ,p      STRB     r4,[r5,#0]
        0x080023f2:    4628        (F      MOV      r0,r5
        0x080023f4:    4621        !F      MOV      r1,r4
        0x080023f6:    f7fff9c5    ....    BL       dualtimer_set_config ; 0x8001784
        0x080023fa:    4630        0F      MOV      r0,r6
        0x080023fc:    f7fff9de    ....    BL       dualtimer_start ; 0x80017bc
        0x08002400:    4620         F      MOV      r0,r4
        0x08002402:    f7fff9db    ....    BL       dualtimer_start ; 0x80017bc
        0x08002406:    4803        .H      LDR      r0,[pc,#12] ; [0x8002414] = 0xe000e280
        0x08002408:    2110        .!      MOVS     r1,#0x10
        0x0800240a:    6001        .`      STR      r1,[r0,#0]
        0x0800240c:    4802        .H      LDR      r0,[pc,#8] ; [0x8002418] = 0xe000e100
        0x0800240e:    6001        .`      STR      r1,[r0,#0]
        0x08002410:    b002        ..      ADD      sp,sp,#8
        0x08002412:    bd70        p.      POP      {r4-r6,pc}
    $d
    __arm_cp.0_0
        0x08002414:    e000e280    ....    DCD    3758154368
    __arm_cp.0_1
        0x08002418:    e000e100    ....    DCD    3758153984
    $t
    hal_fft_init
        0x0800241c:    b580        ..      PUSH     {r7,lr}
        0x0800241e:    f7fffb05    ....    BL       fft_dev_init ; 0x8001a2c
        0x08002422:    4802        .H      LDR      r0,[pc,#8] ; [0x800242c] = 0x8002b81
        0x08002424:    f7fffb3c    ..<.    BL       fft_irq_callback_set ; 0x8001aa0
        0x08002428:    bd80        ..      POP      {r7,pc}
        0x0800242a:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.1_0
        0x0800242c:    08002b81    .+..    DCD    134228865
    $t
    hal_fft_set_config
        0x08002430:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08002432:    b089        ..      SUB      sp,sp,#0x24
        0x08002434:    2807        .(      CMP      r0,#7
        0x08002436:    d900        ..      BLS      0x800243a ; hal_fft_set_config + 10
        0x08002438:    e14b        K.      B        0x80026d2 ; hal_fft_set_config + 674
        0x0800243a:    460c        .F      MOV      r4,r1
        0x0800243c:    4478        xD      ADD      r0,r0,pc
        0x0800243e:    7900        .y      LDRB     r0,[r0,#4]
        0x08002440:    0040        @.      LSLS     r0,r0,#1
        0x08002442:    4487        .D      ADD      pc,pc,r0
    $d
        0x08002444:    0313030d    ....    DCD    51577613
        0x08002448:    3f914a07    .J.?    DCD    1066486279
    $t
        0x0800244c:    4620         F      MOV      r0,r4
        0x0800244e:    f001fed5    ....    BL       winCfgInit ; 0x80041fc
        0x08002452:    e13e        >.      B        0x80026d2 ; hal_fft_set_config + 674
        0x08002454:    8825        %.      LDRH     r5,[r4,#0]
        0x08002456:    07e8        ..      LSLS     r0,r5,#31
        0x08002458:    d000        ..      BEQ      0x800245c ; hal_fft_set_config + 44
        0x0800245a:    e094        ..      B        0x8002586 ; hal_fft_set_config + 342
        0x0800245c:    2000        .       MOVS     r0,#0
        0x0800245e:    e0f8        ..      B        0x8002652 ; hal_fft_set_config + 546
        0x08002460:    8825        %.      LDRH     r5,[r4,#0]
        0x08002462:    07e8        ..      LSLS     r0,r5,#31
        0x08002464:    d000        ..      BEQ      0x8002468 ; hal_fft_set_config + 56
        0x08002466:    e0b8        ..      B        0x80025da ; hal_fft_set_config + 426
        0x08002468:    2000        .       MOVS     r0,#0
        0x0800246a:    e0d3        ..      B        0x8002614 ; hal_fft_set_config + 484
        0x0800246c:    8860        `.      LDRH     r0,[r4,#2]
        0x0800246e:    f7fffb69    ..i.    BL       fft_rank_id_get ; 0x8001b44
        0x08002472:    9005        ..      STR      r0,[sp,#0x14]
        0x08002474:    88a0        ..      LDRH     r0,[r4,#4]
        0x08002476:    9008        ..      STR      r0,[sp,#0x20]
        0x08002478:    8827        '.      LDRH     r7,[r4,#0]
        0x0800247a:    6960        `i      LDR      r0,[r4,#0x14]
        0x0800247c:    4996        .I      LDR      r1,[pc,#600] ; [0x80026d8] = 0x20001860
        0x0800247e:    6688        .f      STR      r0,[r1,#0x68]
        0x08002480:    2501        .%      MOVS     r5,#1
        0x08002482:    4638        8F      MOV      r0,r7
        0x08002484:    4028        (@      ANDS     r0,r0,r5
        0x08002486:    8921        !.      LDRH     r1,[r4,#8]
        0x08002488:    9107        ..      STR      r1,[sp,#0x1c]
        0x0800248a:    68e1        .h      LDR      r1,[r4,#0xc]
        0x0800248c:    9106        ..      STR      r1,[sp,#0x18]
        0x0800248e:    88e6        ..      LDRH     r6,[r4,#6]
        0x08002490:    6924        $i      LDR      r4,[r4,#0x10]
        0x08002492:    f7fffafb    ....    BL       fft_input_data_type_set ; 0x8001a8c
        0x08002496:    9400        ..      STR      r4,[sp,#0]
        0x08002498:    201f        .       MOVS     r0,#0x1f
        0x0800249a:    9905        ..      LDR      r1,[sp,#0x14]
        0x0800249c:    4008        .@      ANDS     r0,r0,r1
        0x0800249e:    0139        9.      LSLS     r1,r7,#4
        0x080024a0:    2220         "      MOVS     r2,#0x20
        0x080024a2:    400a        .@      ANDS     r2,r2,r1
        0x080024a4:    1880        ..      ADDS     r0,r0,r2
        0x080024a6:    9908        ..      LDR      r1,[sp,#0x20]
        0x080024a8:    0409        ..      LSLS     r1,r1,#16
        0x080024aa:    1840        @.      ADDS     r0,r0,r1
        0x080024ac:    08b9        ..      LSRS     r1,r7,#2
        0x080024ae:    0432        2.      LSLS     r2,r6,#16
        0x080024b0:    1851        Q.      ADDS     r1,r2,r1
        0x080024b2:    9a07        ..      LDR      r2,[sp,#0x1c]
        0x080024b4:    9b06        ..      LDR      r3,[sp,#0x18]
        0x080024b6:    f7fffb7b    ..{.    BL       fft_user_fft_cfg ; 0x8001bb0
        0x080024ba:    2103        .!      MOVS     r1,#3
        0x080024bc:    4628        (F      MOV      r0,r5
        0x080024be:    f7fffaf3    ....    BL       fft_irq_enable ; 0x8001aa8
        0x080024c2:    e106        ..      B        0x80026d2 ; hal_fft_set_config + 674
        0x080024c4:    6860        `h      LDR      r0,[r4,#4]
        0x080024c6:    f7fffbcd    ....    BL       fft_user_fft_outbuf_set ; 0x8001c64
        0x080024ca:    6820         h      LDR      r0,[r4,#0]
        0x080024cc:    f7fffbbe    ....    BL       fft_user_fft_inbuf_set ; 0x8001c4c
        0x080024d0:    8961        a.      LDRH     r1,[r4,#0xa]
        0x080024d2:    8920         .      LDRH     r0,[r4,#8]
        0x080024d4:    f7fffba6    ....    BL       fft_user_fft_frm_cfg ; 0x8001c24
        0x080024d8:    e0fb        ..      B        0x80026d2 ; hal_fft_set_config + 674
        0x080024da:    7827        'x      LDRB     r7,[r4,#0]
        0x080024dc:    07f8        ..      LSLS     r0,r7,#31
        0x080024de:    d100        ..      BNE      0x80024e2 ; hal_fft_set_config + 178
        0x080024e0:    e0f2        ..      B        0x80026c8 ; hal_fft_set_config + 664
        0x080024e2:    88a0        ..      LDRH     r0,[r4,#4]
        0x080024e4:    f7fffb2e    ....    BL       fft_rank_id_get ; 0x8001b44
        0x080024e8:    9007        ..      STR      r0,[sp,#0x1c]
        0x080024ea:    88e0        ..      LDRH     r0,[r4,#6]
        0x080024ec:    f7fffb2a    ..*.    BL       fft_rank_id_get ; 0x8001b44
        0x080024f0:    9008        ..      STR      r0,[sp,#0x20]
        0x080024f2:    78a0        .x      LDRB     r0,[r4,#2]
        0x080024f4:    9006        ..      STR      r0,[sp,#0x18]
        0x080024f6:    78e0        .x      LDRB     r0,[r4,#3]
        0x080024f8:    9005        ..      STR      r0,[sp,#0x14]
        0x080024fa:    7860        `x      LDRB     r0,[r4,#1]
        0x080024fc:    9002        ..      STR      r0,[sp,#8]
        0x080024fe:    6925        %i      LDR      r5,[r4,#0x10]
        0x08002500:    4975        uI      LDR      r1,[pc,#468] ; [0x80026d8] = 0x20001860
        0x08002502:    638d        .c      STR      r5,[r1,#0x38]
        0x08002504:    640d        .d      STR      r5,[r1,#0x40]
        0x08002506:    4875        uH      LDR      r0,[pc,#468] ; [0x80026dc] = 0x8001a65
        0x08002508:    6508        .e      STR      r0,[r1,#0x50]
        0x0800250a:    89a0        ..      LDRH     r0,[r4,#0xc]
        0x0800250c:    8963        c.      LDRH     r3,[r4,#0xa]
        0x0800250e:    9304        ..      STR      r3,[sp,#0x10]
        0x08002510:    4602        .F      MOV      r2,r0
        0x08002512:    435a        ZC      MULS     r2,r3,r2
        0x08002514:    0093        ..      LSLS     r3,r2,#2
        0x08002516:    9303        ..      STR      r3,[sp,#0xc]
        0x08002518:    073e        >.      LSLS     r6,r7,#28
        0x0800251a:    0ff2        ..      LSRS     r2,r6,#31
        0x0800251c:    1c52        R.      ADDS     r2,r2,#1
        0x0800251e:    435a        ZC      MULS     r2,r3,r2
        0x08002520:    644a        Jd      STR      r2,[r1,#0x44]
        0x08002522:    0fb6        ..      LSRS     r6,r6,#30
        0x08002524:    9907        ..      LDR      r1,[sp,#0x1c]
        0x08002526:    040b        ..      LSLS     r3,r1,#16
        0x08002528:    199b        ..      ADDS     r3,r3,r6
        0x0800252a:    9902        ..      LDR      r1,[sp,#8]
        0x0800252c:    064e        N.      LSLS     r6,r1,#25
        0x0800252e:    0df6        ..      LSRS     r6,r6,#23
        0x08002530:    18f3        ..      ADDS     r3,r6,r3
        0x08002532:    9905        ..      LDR      r1,[sp,#0x14]
        0x08002534:    040e        ..      LSLS     r6,r1,#16
        0x08002536:    9906        ..      LDR      r1,[sp,#0x18]
        0x08002538:    0209        ..      LSLS     r1,r1,#8
        0x0800253a:    1989        ..      ADDS     r1,r1,r6
        0x0800253c:    08c9        ..      LSRS     r1,r1,#3
        0x0800253e:    267f        .&      MOVS     r6,#0x7f
        0x08002540:    0276        v.      LSLS     r6,r6,#9
        0x08002542:    400e        .@      ANDS     r6,r6,r1
        0x08002544:    199b        ..      ADDS     r3,r3,r6
        0x08002546:    0400        ..      LSLS     r0,r0,#16
        0x08002548:    9904        ..      LDR      r1,[sp,#0x10]
        0x0800254a:    1846        F.      ADDS     r6,r0,r1
        0x0800254c:    9808        ..      LDR      r0,[sp,#0x20]
        0x0800254e:    b280        ..      UXTH     r0,r0
        0x08002550:    8921        !.      LDRH     r1,[r4,#8]
        0x08002552:    0409        ..      LSLS     r1,r1,#16
        0x08002554:    1808        ..      ADDS     r0,r1,r0
        0x08002556:    9008        ..      STR      r0,[sp,#0x20]
        0x08002558:    9803        ..      LDR      r0,[sp,#0xc]
        0x0800255a:    1940        @.      ADDS     r0,r0,r5
        0x0800255c:    9006        ..      STR      r0,[sp,#0x18]
        0x0800255e:    2f20         /      CMP      r7,#0x20
        0x08002560:    9307        ..      STR      r3,[sp,#0x1c]
        0x08002562:    d27f        ..      BCS      0x8002664 ; hal_fft_set_config + 564
        0x08002564:    495c        \I      LDR      r1,[pc,#368] ; [0x80026d8] = 0x20001860
        0x08002566:    e081        ..      B        0x800266c ; hal_fft_set_config + 572
        0x08002568:    6860        `h      LDR      r0,[r4,#4]
        0x0800256a:    f7fefb03    ....    BL       cfar_vel_dim_cfg ; 0x8000b74
        0x0800256e:    6820         h      LDR      r0,[r4,#0]
        0x08002570:    f7fefae2    ....    BL       cfar_range_dim_cfg ; 0x8000b38
        0x08002574:    68a0        .h      LDR      r0,[r4,#8]
        0x08002576:    f7fefa95    ....    BL       cfar_abs_threshold_cfg ; 0x8000aa4
        0x0800257a:    4622        "F      MOV      r2,r4
        0x0800257c:    320c        .2      ADDS     r2,r2,#0xc
        0x0800257e:    ca07        ..      LDM      r2,{r0-r2}
        0x08002580:    f7fefa96    ....    BL       cfar_det_bmap_addr_cfg ; 0x8000ab0
        0x08002584:    e0a5        ..      B        0x80026d2 ; hal_fft_set_config + 674
        0x08002586:    0928        (.      LSRS     r0,r5,#4
        0x08002588:    f7fffadc    ....    BL       fft_rank_id_get ; 0x8001b44
        0x0800258c:    9005        ..      STR      r0,[sp,#0x14]
        0x0800258e:    8860        `.      LDRH     r0,[r4,#2]
        0x08002590:    9006        ..      STR      r0,[sp,#0x18]
        0x08002592:    88a7        ..      LDRH     r7,[r4,#4]
        0x08002594:    88e0        ..      LDRH     r0,[r4,#6]
        0x08002596:    4b50        PK      LDR      r3,[pc,#320] ; [0x80026d8] = 0x20001860
        0x08002598:    4a50        PJ      LDR      r2,[pc,#320] ; [0x80026dc] = 0x8001a65
        0x0800259a:    635a        Zc      STR      r2,[r3,#0x34]
        0x0800259c:    68a6        .h      LDR      r6,[r4,#8]
        0x0800259e:    61de        .a      STR      r6,[r3,#0x1c]
        0x080025a0:    9008        ..      STR      r0,[sp,#0x20]
        0x080025a2:    4602        .F      MOV      r2,r0
        0x080025a4:    437a        zC      MULS     r2,r7,r2
        0x080025a6:    0091        ..      LSLS     r1,r2,#2
        0x080025a8:    076a        j.      LSLS     r2,r5,#29
        0x080025aa:    0fd0        ..      LSRS     r0,r2,#31
        0x080025ac:    1c42        B.      ADDS     r2,r0,#1
        0x080025ae:    434a        JC      MULS     r2,r1,r2
        0x080025b0:    625e        ^b      STR      r6,[r3,#0x24]
        0x080025b2:    629a        .b      STR      r2,[r3,#0x28]
        0x080025b4:    1989        ..      ADDS     r1,r1,r6
        0x080025b6:    9107        ..      STR      r1,[sp,#0x1c]
        0x080025b8:    9905        ..      LDR      r1,[sp,#0x14]
        0x080025ba:    0709        ..      LSLS     r1,r1,#28
        0x080025bc:    0ec9        ..      LSRS     r1,r1,#27
        0x080025be:    1808        ..      ADDS     r0,r1,r0
        0x080025c0:    0439        9.      LSLS     r1,r7,#16
        0x080025c2:    180f        ..      ADDS     r7,r1,r0
        0x080025c4:    200f        .       MOVS     r0,#0xf
        0x080025c6:    9906        ..      LDR      r1,[sp,#0x18]
        0x080025c8:    4008        .@      ANDS     r0,r0,r1
        0x080025ca:    0909        ..      LSRS     r1,r1,#4
        0x080025cc:    0409        ..      LSLS     r1,r1,#16
        0x080025ce:    1809        ..      ADDS     r1,r1,r0
        0x080025d0:    0728        (.      LSLS     r0,r5,#28
        0x080025d2:    9106        ..      STR      r1,[sp,#0x18]
        0x080025d4:    d427        '.      BMI      0x8002626 ; hal_fft_set_config + 502
        0x080025d6:    4940        @I      LDR      r1,[pc,#256] ; [0x80026d8] = 0x20001860
        0x080025d8:    e029        ).      B        0x800262e ; hal_fft_set_config + 510
        0x080025da:    8860        `.      LDRH     r0,[r4,#2]
        0x080025dc:    4b3e        >K      LDR      r3,[pc,#248] ; [0x80026d8] = 0x20001860
        0x080025de:    493f        ?I      LDR      r1,[pc,#252] ; [0x80026dc] = 0x8001a65
        0x080025e0:    6199        .a      STR      r1,[r3,#0x18]
        0x080025e2:    6862        bh      LDR      r2,[r4,#4]
        0x080025e4:    609a        .`      STR      r2,[r3,#8]
        0x080025e6:    601a        .`      STR      r2,[r3,#0]
        0x080025e8:    08e9        ..      LSRS     r1,r5,#3
        0x080025ea:    07ae        ..      LSLS     r6,r5,#30
        0x080025ec:    0ff7        ..      LSRS     r7,r6,#31
        0x080025ee:    1c7e        ~.      ADDS     r6,r7,#1
        0x080025f0:    434e        NC      MULS     r6,r1,r6
        0x080025f2:    4346        FC      MULS     r6,r0,r6
        0x080025f4:    0076        v.      LSLS     r6,r6,#1
        0x080025f6:    60de        .`      STR      r6,[r3,#0xc]
        0x080025f8:    0400        ..      LSLS     r0,r0,#16
        0x080025fa:    19c0        ..      ADDS     r0,r0,r7
        0x080025fc:    076d        m.      LSLS     r5,r5,#29
        0x080025fe:    d502        ..      BPL      0x8002606 ; hal_fft_set_config + 470
        0x08002600:    68a5        .h      LDR      r5,[r4,#8]
        0x08002602:    611d        .a      STR      r5,[r3,#0x10]
        0x08002604:    0076        v.      LSLS     r6,r6,#1
        0x08002606:    18b5        ..      ADDS     r5,r6,r2
        0x08002608:    605d        ]`      STR      r5,[r3,#4]
        0x0800260a:    68e5        .h      LDR      r5,[r4,#0xc]
        0x0800260c:    615d        ]a      STR      r5,[r3,#0x14]
        0x0800260e:    f7fff9c1    ....    BL       fft_adc_rdat_cfg ; 0x8001994
        0x08002612:    2001        .       MOVS     r0,#1
        0x08002614:    2100        .!      MOVS     r1,#0
        0x08002616:    f7fffa47    ..G.    BL       fft_irq_enable ; 0x8001aa8
        0x0800261a:    8821        !.      LDRH     r1,[r4,#0]
        0x0800261c:    2001        .       MOVS     r0,#1
        0x0800261e:    4008        .@      ANDS     r0,r0,r1
        0x08002620:    f7fff9e2    ....    BL       fft_adc_rdat_enable ; 0x80019e8
        0x08002624:    e055        U.      B        0x80026d2 ; hal_fft_set_config + 674
        0x08002626:    68e0        .h      LDR      r0,[r4,#0xc]
        0x08002628:    492b        +I      LDR      r1,[pc,#172] ; [0x80026d8] = 0x20001860
        0x0800262a:    62c8        .b      STR      r0,[r1,#0x2c]
        0x0800262c:    0052        R.      LSLS     r2,r2,#1
        0x0800262e:    1990        ..      ADDS     r0,r2,r6
        0x08002630:    6208        .b      STR      r0,[r1,#0x20]
        0x08002632:    6920         i      LDR      r0,[r4,#0x10]
        0x08002634:    6308        .c      STR      r0,[r1,#0x30]
        0x08002636:    2002        .       MOVS     r0,#2
        0x08002638:    4005        .@      ANDS     r5,r5,r0
        0x0800263a:    0868        h.      LSRS     r0,r5,#1
        0x0800263c:    f7fff9ec    ....    BL       fft_dc_cut_enable ; 0x8001a18
        0x08002640:    9807        ..      LDR      r0,[sp,#0x1c]
        0x08002642:    9000        ..      STR      r0,[sp,#0]
        0x08002644:    4638        8F      MOV      r0,r7
        0x08002646:    9906        ..      LDR      r1,[sp,#0x18]
        0x08002648:    9a08        ..      LDR      r2,[sp,#0x20]
        0x0800264a:    4633        3F      MOV      r3,r6
        0x0800264c:    f7fff8ea    ....    BL       fft_adc_1d_fft_cfg ; 0x8001824
        0x08002650:    2001        .       MOVS     r0,#1
        0x08002652:    2501        .%      MOVS     r5,#1
        0x08002654:    4629        )F      MOV      r1,r5
        0x08002656:    f7fffa27    ..'.    BL       fft_irq_enable ; 0x8001aa8
        0x0800265a:    8820         .      LDRH     r0,[r4,#0]
        0x0800265c:    4028        (@      ANDS     r0,r0,r5
        0x0800265e:    f7fff91b    ....    BL       fft_adc_1d_fft_enable ; 0x8001898
        0x08002662:    e036        6.      B        0x80026d2 ; hal_fft_set_config + 674
        0x08002664:    6960        `i      LDR      r0,[r4,#0x14]
        0x08002666:    491c        .I      LDR      r1,[pc,#112] ; [0x80026d8] = 0x20001860
        0x08002668:    6488        .d      STR      r0,[r1,#0x48]
        0x0800266a:    0052        R.      LSLS     r2,r2,#1
        0x0800266c:    1950        P.      ADDS     r0,r2,r5
        0x0800266e:    63c8        .c      STR      r0,[r1,#0x3c]
        0x08002670:    69a0        .i      LDR      r0,[r4,#0x18]
        0x08002672:    64c8        .d      STR      r0,[r1,#0x4c]
        0x08002674:    2002        .       MOVS     r0,#2
        0x08002676:    4007        .@      ANDS     r7,r7,r0
        0x08002678:    0878        x.      LSRS     r0,r7,#1
        0x0800267a:    f7fff9cd    ....    BL       fft_dc_cut_enable ; 0x8001a18
        0x0800267e:    9806        ..      LDR      r0,[sp,#0x18]
        0x08002680:    9000        ..      STR      r0,[sp,#0]
        0x08002682:    9807        ..      LDR      r0,[sp,#0x1c]
        0x08002684:    9908        ..      LDR      r1,[sp,#0x20]
        0x08002686:    4632        2F      MOV      r2,r6
        0x08002688:    462b        +F      MOV      r3,r5
        0x0800268a:    f7fff90f    ....    BL       fft_adc_2d_fft_cfg ; 0x80018ac
        0x0800268e:    7820         x      LDRB     r0,[r4,#0]
        0x08002690:    06c0        ..      LSLS     r0,r0,#27
        0x08002692:    d40b        ..      BMI      0x80026ac ; hal_fft_set_config + 636
        0x08002694:    2500        .%      MOVS     r5,#0
        0x08002696:    4628        (F      MOV      r0,r5
        0x08002698:    f7fefa22    ..".    BL       cfar_enable ; 0x8000ae0
        0x0800269c:    4628        (F      MOV      r0,r5
        0x0800269e:    f7fefa2b    ..+.    BL       cfar_irq_enable ; 0x8000af8
        0x080026a2:    2001        .       MOVS     r0,#1
        0x080026a4:    2102        .!      MOVS     r1,#2
        0x080026a6:    f7fff9ff    ....    BL       fft_irq_enable ; 0x8001aa8
        0x080026aa:    e00d        ..      B        0x80026c8 ; hal_fft_set_config + 664
        0x080026ac:    2000        .       MOVS     r0,#0
        0x080026ae:    2102        .!      MOVS     r1,#2
        0x080026b0:    f7fff9fa    ....    BL       fft_irq_enable ; 0x8001aa8
        0x080026b4:    480a        .H      LDR      r0,[pc,#40] ; [0x80026e0] = 0x8002b55
        0x080026b6:    f7fefa1b    ....    BL       cfar_irq_callback_set ; 0x8000af0
        0x080026ba:    2501        .%      MOVS     r5,#1
        0x080026bc:    4628        (F      MOV      r0,r5
        0x080026be:    f7fefa0f    ....    BL       cfar_enable ; 0x8000ae0
        0x080026c2:    4628        (F      MOV      r0,r5
        0x080026c4:    f7fefa18    ....    BL       cfar_irq_enable ; 0x8000af8
        0x080026c8:    7821        !x      LDRB     r1,[r4,#0]
        0x080026ca:    2001        .       MOVS     r0,#1
        0x080026cc:    4008        .@      ANDS     r0,r0,r1
        0x080026ce:    f7fff937    ..7.    BL       fft_adc_2d_fft_enable ; 0x8001940
        0x080026d2:    b009        ..      ADD      sp,sp,#0x24
        0x080026d4:    bdf0        ..      POP      {r4-r7,pc}
        0x080026d6:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.6_0
        0x080026d8:    20001860    `..     DCD    536877152
    __arm_cp.6_1
        0x080026dc:    08001a65    e...    DCD    134224485
    __arm_cp.6_2
        0x080026e0:    08002b55    U+..    DCD    134228821
    $t
    hal_radar_init
        0x080026e4:    b5f0        ..      PUSH     {r4-r7,lr}
        0x080026e6:    b0ad        ..      SUB      sp,sp,#0xb4
        0x080026e8:    9104        ..      STR      r1,[sp,#0x10]
        0x080026ea:    4605        .F      MOV      r5,r0
        0x080026ec:    a80b        ..      ADD      r0,sp,#0x2c
        0x080026ee:    2400        .$      MOVS     r4,#0
        0x080026f0:    7084        .p      STRB     r4,[r0,#2]
        0x080026f2:    8004        ..      STRH     r4,[r0,#0]
        0x080026f4:    2701        .'      MOVS     r7,#1
        0x080026f6:    4638        8F      MOV      r0,r7
        0x080026f8:    f7fefd44    ..D.    BL       delay_us ; 0x8001184
        0x080026fc:    9417        ..      STR      r4,[sp,#0x5c]
        0x080026fe:    9416        ..      STR      r4,[sp,#0x58]
        0x08002700:    f001fe2e    ....    BL       $Ven$TT$L$$spi_flash_init ; 0x8004360
        0x08002704:    a816        ..      ADD      r0,sp,#0x58
        0x08002706:    f001fe31    ..1.    BL       $Ven$TT$L$$radar_drv_get_uuid ; 0x800436c
        0x0800270a:    499b        .I      LDR      r1,[pc,#620] ; [0x8002978] = 0x20001a48
        0x0800270c:    9816        ..      LDR      r0,[sp,#0x58]
        0x0800270e:    6008        .`      STR      r0,[r1,#0]
        0x08002710:    f7fdfed0    ....    BL       srand ; 0x80004b4
        0x08002714:    2031        1       MOVS     r0,#0x31
        0x08002716:    00c0        ..      LSLS     r0,r0,#3
        0x08002718:    1828        (.      ADDS     r0,r5,r0
        0x0800271a:    9002        ..      STR      r0,[sp,#8]
        0x0800271c:    f001fc34    ..4.    BL       sys_clk_enable_radar ; 0x8003f88
        0x08002720:    9508        ..      STR      r5,[sp,#0x20]
        0x08002722:    35cd        .5      ADDS     r5,r5,#0xcd
        0x08002724:    4620         F      MOV      r0,r4
        0x08002726:    f000fb87    ....    BL       pmu_mode_set ; 0x8002e38
        0x0800272a:    9003        ..      STR      r0,[sp,#0xc]
        0x0800272c:    1e68        h.      SUBS     r0,r5,#1
        0x0800272e:    8800        ..      LDRH     r0,[r0,#0]
        0x08002730:    a925        %.      ADD      r1,sp,#0x94
        0x08002732:    8088        ..      STRH     r0,[r1,#4]
        0x08002734:    1f68        h.      SUBS     r0,r5,#5
        0x08002736:    6800        .h      LDR      r0,[r0,#0]
        0x08002738:    9025        %.      STR      r0,[sp,#0x94]
        0x0800273a:    b2e0        ..      UXTB     r0,r4
        0x0800273c:    f001fba8    ....    BL       radar_tx_profile_config ; 0x8003e90
        0x08002740:    3508        .5      ADDS     r5,r5,#8
        0x08002742:    1c64        d.      ADDS     r4,r4,#1
        0x08002744:    2c08        .,      CMP      r4,#8
        0x08002746:    d1f1        ..      BNE      0x800272c ; hal_radar_init + 72
        0x08002748:    2019        .       MOVS     r0,#0x19
        0x0800274a:    0100        ..      LSLS     r0,r0,#4
        0x0800274c:    9005        ..      STR      r0,[sp,#0x14]
        0x0800274e:    20ff        .       MOVS     r0,#0xff
        0x08002750:    9001        ..      STR      r0,[sp,#4]
        0x08002752:    00c0        ..      LSLS     r0,r0,#3
        0x08002754:    9007        ..      STR      r0,[sp,#0x1c]
        0x08002756:    20bf        .       MOVS     r0,#0xbf
        0x08002758:    43c4        .C      MVNS     r4,r0
        0x0800275a:    4622        "F      MOV      r2,r4
        0x0800275c:    32bf        .2      ADDS     r2,r2,#0xbf
        0x0800275e:    2600        .&      MOVS     r6,#0
        0x08002760:    9606        ..      STR      r6,[sp,#0x18]
        0x08002762:    9709        ..      STR      r7,[sp,#0x24]
        0x08002764:    920a        ..      STR      r2,[sp,#0x28]
        0x08002766:    a816        ..      ADD      r0,sp,#0x58
        0x08002768:    7507        .u      STRB     r7,[r0,#0x14]
        0x0800276a:    9806        ..      LDR      r0,[sp,#0x18]
        0x0800276c:    901d        ..      STR      r0,[sp,#0x74]
        0x0800276e:    9021        !.      STR      r0,[sp,#0x84]
        0x08002770:    9020         .      STR      r0,[sp,#0x80]
        0x08002772:    2550        P%      MOVS     r5,#0x50
        0x08002774:    951c        ..      STR      r5,[sp,#0x70]
        0x08002776:    9808        ..      LDR      r0,[sp,#0x20]
        0x08002778:    1901        ..      ADDS     r1,r0,r4
        0x0800277a:    20c8        .       MOVS     r0,#0xc8
        0x0800277c:    5808        .X      LDR      r0,[r1,r0]
        0x0800277e:    9016        ..      STR      r0,[sp,#0x58]
        0x08002780:    20cc        .       MOVS     r0,#0xcc
        0x08002782:    5808        .X      LDR      r0,[r1,r0]
        0x08002784:    9017        ..      STR      r0,[sp,#0x5c]
        0x08002786:    20d0        .       MOVS     r0,#0xd0
        0x08002788:    5808        .X      LDR      r0,[r1,r0]
        0x0800278a:    9018        ..      STR      r0,[sp,#0x60]
        0x0800278c:    20d4        .       MOVS     r0,#0xd4
        0x0800278e:    5808        .X      LDR      r0,[r1,r0]
        0x08002790:    9019        ..      STR      r0,[sp,#0x64]
        0x08002792:    22d8        ."      MOVS     r2,#0xd8
        0x08002794:    588a        .X      LDR      r2,[r1,r2]
        0x08002796:    921a        ..      STR      r2,[sp,#0x68]
        0x08002798:    4350        PC      MULS     r0,r2,r0
        0x0800279a:    4a78        xJ      LDR      r2,[pc,#480] ; [0x800297c] = 0x1e8480
        0x0800279c:    4290        .B      CMP      r0,r2
        0x0800279e:    d801        ..      BHI      0x80027a4 ; hal_radar_init + 192
        0x080027a0:    2007        .       MOVS     r0,#7
        0x080027a2:    e000        ..      B        0x80027a6 ; hal_radar_init + 194
        0x080027a4:    2009        .       MOVS     r0,#9
        0x080027a6:    901e        ..      STR      r0,[sp,#0x78]
        0x080027a8:    22dc        ."      MOVS     r2,#0xdc
        0x080027aa:    588f        .X      LDR      r7,[r1,r2]
        0x080027ac:    9907        ..      LDR      r1,[sp,#0x1c]
        0x080027ae:    428f        .B      CMP      r7,r1
        0x080027b0:    d90b        ..      BLS      0x80027ca ; hal_radar_init + 230
        0x080027b2:    4973        sI      LDR      r1,[pc,#460] ; [0x8002980] = 0xfffff808
        0x080027b4:    187a        z.      ADDS     r2,r7,r1
        0x080027b6:    4629        )F      MOV      r1,r5
        0x080027b8:    4341        AC      MULS     r1,r0,r1
        0x080027ba:    428a        .B      CMP      r2,r1
        0x080027bc:    d907        ..      BLS      0x80027ce ; hal_radar_init + 234
        0x080027be:    2150        P!      MOVS     r1,#0x50
        0x080027c0:    4610        .F      MOV      r0,r2
        0x080027c2:    f7fdfef7    ....    BL       __aeabi_uidiv ; 0x80005b4
        0x080027c6:    901e        ..      STR      r0,[sp,#0x78]
        0x080027c8:    e001        ..      B        0x80027ce ; hal_radar_init + 234
        0x080027ca:    2f00        ./      CMP      r7,#0
        0x080027cc:    d008        ..      BEQ      0x80027e0 ; hal_radar_init + 252
        0x080027ce:    4345        EC      MULS     r5,r0,r5
        0x080027d0:    9905        ..      LDR      r1,[sp,#0x14]
        0x080027d2:    1868        h.      ADDS     r0,r5,r1
        0x080027d4:    4287        .B      CMP      r7,r0
        0x080027d6:    d801        ..      BHI      0x80027dc ; hal_radar_init + 248
        0x080027d8:    4608        .F      MOV      r0,r1
        0x080027da:    e002        ..      B        0x80027e2 ; hal_radar_init + 254
        0x080027dc:    1b78        x.      SUBS     r0,r7,r5
        0x080027de:    e000        ..      B        0x80027e2 ; hal_radar_init + 254
        0x080027e0:    2000        .       MOVS     r0,#0
        0x080027e2:    9f09        ..      LDR      r7,[sp,#0x24]
        0x080027e4:    901f        ..      STR      r0,[sp,#0x7c]
        0x080027e6:    b2f0        ..      UXTB     r0,r6
        0x080027e8:    a916        ..      ADD      r1,sp,#0x58
        0x080027ea:    f000fb8d    ....    BL       radar_chirp_profile_config ; 0x8002f08
        0x080027ee:    991f        ..      LDR      r1,[sp,#0x7c]
        0x080027f0:    9a0a        ..      LDR      r2,[sp,#0x28]
        0x080027f2:    4291        .B      CMP      r1,r2
        0x080027f4:    4608        .F      MOV      r0,r1
        0x080027f6:    d300        ..      BCC      0x80027fa ; hal_radar_init + 278
        0x080027f8:    4610        .F      MOV      r0,r2
        0x080027fa:    2900        .)      CMP      r1,#0
        0x080027fc:    4b5e        ^K      LDR      r3,[pc,#376] ; [0x8002978] = 0x20001a48
        0x080027fe:    d000        ..      BEQ      0x8002802 ; hal_radar_init + 286
        0x08002800:    4602        .F      MOV      r2,r0
        0x08002802:    3418        .4      ADDS     r4,r4,#0x18
        0x08002804:    1c76        v.      ADDS     r6,r6,#1
        0x08002806:    2c00        .,      CMP      r4,#0
        0x08002808:    d1ac        ..      BNE      0x8002764 ; hal_radar_init + 128
        0x0800280a:    920a        ..      STR      r2,[sp,#0x28]
        0x0800280c:    2011        .       MOVS     r0,#0x11
        0x0800280e:    0100        ..      LSLS     r0,r0,#4
        0x08002810:    9908        ..      LDR      r1,[sp,#0x20]
        0x08002812:    180c        ..      ADDS     r4,r1,r0
        0x08002814:    2500        .%      MOVS     r5,#0
        0x08002816:    462e        .F      MOV      r6,r5
        0x08002818:    a912        ..      ADD      r1,sp,#0x48
        0x0800281a:    71cf        .q      STRB     r7,[r1,#7]
        0x0800281c:    1960        `.      ADDS     r0,r4,r5
        0x0800281e:    7902        .y      LDRB     r2,[r0,#4]
        0x08002820:    718a        .q      STRB     r2,[r1,#6]
        0x08002822:    4602        .F      MOV      r2,r0
        0x08002824:    3a08        .:      SUBS     r2,r2,#8
        0x08002826:    7812        .x      LDRB     r2,[r2,#0]
        0x08002828:    700a        .p      STRB     r2,[r1,#0]
        0x0800282a:    1fc2        ..      SUBS     r2,r0,#7
        0x0800282c:    7812        .x      LDRB     r2,[r2,#0]
        0x0800282e:    704a        Jp      STRB     r2,[r1,#1]
        0x08002830:    1f82        ..      SUBS     r2,r0,#6
        0x08002832:    7812        .x      LDRB     r2,[r2,#0]
        0x08002834:    708a        .p      STRB     r2,[r1,#2]
        0x08002836:    1f42        B.      SUBS     r2,r0,#5
        0x08002838:    7812        .x      LDRB     r2,[r2,#0]
        0x0800283a:    70ca        .p      STRB     r2,[r1,#3]
        0x0800283c:    1f00        ..      SUBS     r0,r0,#4
        0x0800283e:    8800        ..      LDRH     r0,[r0,#0]
        0x08002840:    8088        ..      STRH     r0,[r1,#4]
        0x08002842:    5960        `Y      LDR      r0,[r4,r5]
        0x08002844:    9015        ..      STR      r0,[sp,#0x54]
        0x08002846:    6818        .h      LDR      r0,[r3,#0]
        0x08002848:    9014        ..      STR      r0,[sp,#0x50]
        0x0800284a:    b2f0        ..      UXTB     r0,r6
        0x0800284c:    f001fa6c    ..l.    BL       radar_subframe_profile_config ; 0x8003d28
        0x08002850:    4b49        IK      LDR      r3,[pc,#292] ; [0x8002978] = 0x20001a48
        0x08002852:    3510        .5      ADDS     r5,r5,#0x10
        0x08002854:    1c76        v.      ADDS     r6,r6,#1
        0x08002856:    2e08        ..      CMP      r6,#8
        0x08002858:    d1de        ..      BNE      0x8002818 ; hal_radar_init + 308
        0x0800285a:    9e02        ..      LDR      r6,[sp,#8]
        0x0800285c:    7c31        1|      LDRB     r1,[r6,#0x10]
        0x0800285e:    a80c        ..      ADD      r0,sp,#0x30
        0x08002860:    7501        .u      STRB     r1,[r0,#0x14]
        0x08002862:    ce06        ..      LDM      r6!,{r1,r2}
        0x08002864:    910c        ..      STR      r1,[sp,#0x30]
        0x08002866:    920d        ..      STR      r2,[sp,#0x34]
        0x08002868:    6819        .h      LDR      r1,[r3,#0]
        0x0800286a:    910e        ..      STR      r1,[sp,#0x38]
        0x0800286c:    7931        1y      LDRB     r1,[r6,#4]
        0x0800286e:    7972        ry      LDRB     r2,[r6,#5]
        0x08002870:    0212        ..      LSLS     r2,r2,#8
        0x08002872:    1851        Q.      ADDS     r1,r2,r1
        0x08002874:    79b2        .y      LDRB     r2,[r6,#6]
        0x08002876:    0412        ..      LSLS     r2,r2,#16
        0x08002878:    79f3        .y      LDRB     r3,[r6,#7]
        0x0800287a:    061b        ..      LSLS     r3,r3,#24
        0x0800287c:    189a        ..      ADDS     r2,r3,r2
        0x0800287e:    1851        Q.      ADDS     r1,r2,r1
        0x08002880:    9110        ..      STR      r1,[sp,#0x40]
        0x08002882:    7831        1x      LDRB     r1,[r6,#0]
        0x08002884:    7872        rx      LDRB     r2,[r6,#1]
        0x08002886:    0212        ..      LSLS     r2,r2,#8
        0x08002888:    1851        Q.      ADDS     r1,r2,r1
        0x0800288a:    78b2        .x      LDRB     r2,[r6,#2]
        0x0800288c:    0412        ..      LSLS     r2,r2,#16
        0x0800288e:    78f3        .x      LDRB     r3,[r6,#3]
        0x08002890:    061b        ..      LSLS     r3,r3,#24
        0x08002892:    189a        ..      ADDS     r2,r3,r2
        0x08002894:    1851        Q.      ADDS     r1,r2,r1
        0x08002896:    910f        ..      STR      r1,[sp,#0x3c]
        0x08002898:    3e08        .>      SUBS     r6,r6,#8
        0x0800289a:    f000fcd3    ....    BL       radar_frame_config ; 0x8003244
        0x0800289e:    9805        ..      LDR      r0,[sp,#0x14]
        0x080028a0:    3008        .0      ADDS     r0,r0,#8
        0x080028a2:    990a        ..      LDR      r1,[sp,#0x28]
        0x080028a4:    4281        .B      CMP      r1,r0
        0x080028a6:    d201        ..      BCS      0x80028ac ; hal_radar_init + 456
        0x080028a8:    2014        .       MOVS     r0,#0x14
        0x080028aa:    e006        ..      B        0x80028ba ; hal_radar_init + 470
        0x080028ac:    9807        ..      LDR      r0,[sp,#0x1c]
        0x080028ae:    30f7        .0      ADDS     r0,r0,#0xf7
        0x080028b0:    4281        .B      CMP      r1,r0
        0x080028b2:    9801        ..      LDR      r0,[sp,#4]
        0x080028b4:    d801        ..      BHI      0x80028ba ; hal_radar_init + 470
        0x080028b6:    08c8        ..      LSRS     r0,r1,#3
        0x080028b8:    381e        .8      SUBS     r0,r0,#0x1e
        0x080028ba:    b2c0        ..      UXTB     r0,r0
        0x080028bc:    f000fc3c    ..<.    BL       radar_faston_time_set ; 0x8003138
        0x080028c0:    a823        #.      ADD      r0,sp,#0x8c
        0x080028c2:    2400        .$      MOVS     r4,#0
        0x080028c4:    80c4        ..      STRH     r4,[r0,#6]
        0x080028c6:    7d31        1}      LDRB     r1,[r6,#0x14]
        0x080028c8:    7041        Ap      STRB     r1,[r0,#1]
        0x080028ca:    9d08        ..      LDR      r5,[sp,#0x20]
        0x080028cc:    7869        ix      LDRB     r1,[r5,#1]
        0x080028ce:    7001        .p      STRB     r1,[r0,#0]
        0x080028d0:    8af1        ..      LDRH     r1,[r6,#0x16]
        0x080028d2:    8081        ..      STRH     r1,[r0,#4]
        0x080028d4:    8b31        1.      LDRH     r1,[r6,#0x18]
        0x080028d6:    8041        A.      STRH     r1,[r0,#2]
        0x080028d8:    f000fc3a    ..:.    BL       radar_filter_cfg ; 0x8003150
        0x080028dc:    a80b        ..      ADD      r0,sp,#0x2c
        0x080028de:    7004        .p      STRB     r4,[r0,#0]
        0x080028e0:    f000fc6a    ..j.    BL       radar_filter_dma_cfg ; 0x80031b8
        0x080028e4:    462a        *F      MOV      r2,r5
        0x080028e6:    3218        .2      ADDS     r2,r2,#0x18
        0x080028e8:    1c68        h.      ADDS     r0,r5,#1
        0x080028ea:    900a        ..      STR      r0,[sp,#0x28]
        0x080028ec:    4b25        %K      LDR      r3,[pc,#148] ; [0x8002984] = 0x5dc0
        0x080028ee:    4926        &I      LDR      r1,[pc,#152] ; [0x8002988] = 0x18cba80
        0x080028f0:    463e        >F      MOV      r6,r7
        0x080028f2:    4620         F      MOV      r0,r4
        0x080028f4:    4617        .F      MOV      r7,r2
        0x080028f6:    3f10        .?      SUBS     r7,r7,#0x10
        0x080028f8:    683f        ?h      LDR      r7,[r7,#0]
        0x080028fa:    2f00        ./      CMP      r7,#0
        0x080028fc:    d00e        ..      BEQ      0x800291c ; hal_radar_init + 568
        0x080028fe:    429f        .B      CMP      r7,r3
        0x08002900:    d315        ..      BCC      0x800292e ; hal_radar_init + 586
        0x08002902:    267d        }&      MOVS     r6,#0x7d
        0x08002904:    00f6        ..      LSLS     r6,r6,#3
        0x08002906:    437e        ~C      MULS     r6,r7,r6
        0x08002908:    6817        .h      LDR      r7,[r2,#0]
        0x0800290a:    1f15        ..      SUBS     r5,r2,#4
        0x0800290c:    682d        -h      LDR      r5,[r5,#0]
        0x0800290e:    437d        }C      MULS     r5,r7,r5
        0x08002910:    19ad        ..      ADDS     r5,r5,r6
        0x08002912:    428d        .B      CMP      r5,r1
        0x08002914:    9e09        ..      LDR      r6,[sp,#0x24]
        0x08002916:    d800        ..      BHI      0x800291a ; hal_radar_init + 566
        0x08002918:    4606        .F      MOV      r6,r0
        0x0800291a:    4630        0F      MOV      r0,r6
        0x0800291c:    2c07        .,      CMP      r4,#7
        0x0800291e:    d301        ..      BCC      0x8002924 ; hal_radar_init + 576
        0x08002920:    2600        .&      MOVS     r6,#0
        0x08002922:    e000        ..      B        0x8002926 ; hal_radar_init + 578
        0x08002924:    2601        .&      MOVS     r6,#1
        0x08002926:    3218        .2      ADDS     r2,r2,#0x18
        0x08002928:    1c64        d.      ADDS     r4,r4,#1
        0x0800292a:    2c08        .,      CMP      r4,#8
        0x0800292c:    d1e2        ..      BNE      0x80028f4 ; hal_radar_init + 528
        0x0800292e:    9908        ..      LDR      r1,[sp,#0x20]
        0x08002930:    7809        .x      LDRB     r1,[r1,#0]
        0x08002932:    aa27        '.      ADD      r2,sp,#0x9c
        0x08002934:    7051        Qp      STRB     r1,[r2,#1]
        0x08002936:    43b0        .C      BICS     r0,r0,r6
        0x08002938:    2101        .!      MOVS     r1,#1
        0x0800293a:    4001        .@      ANDS     r1,r1,r0
        0x0800293c:    7011        .p      STRB     r1,[r2,#0]
        0x0800293e:    1c90        ..      ADDS     r0,r2,#2
        0x08002940:    2207        ."      MOVS     r2,#7
        0x08002942:    990a        ..      LDR      r1,[sp,#0x28]
        0x08002944:    f7fdfdd4    ....    BL       __aeabi_memcpy ; 0x80004f0
        0x08002948:    9804        ..      LDR      r0,[sp,#0x10]
        0x0800294a:    2800        .(      CMP      r0,#0
        0x0800294c:    d003        ..      BEQ      0x8002956 ; hal_radar_init + 626
        0x0800294e:    a827        '.      ADD      r0,sp,#0x9c
        0x08002950:    f000fe7a    ..z.    BL       radar_init_afc ; 0x8003648
        0x08002954:    e002        ..      B        0x800295c ; hal_radar_init + 632
        0x08002956:    a827        '.      ADD      r0,sp,#0x9c
        0x08002958:    f000fcee    ....    BL       radar_init ; 0x8003338
        0x0800295c:    a10b        ..      ADR      r1,{pc}+0x30 ; 0x800298c
        0x0800295e:    a82a        *.      ADD      r0,sp,#0xa8
        0x08002960:    4602        .F      MOV      r2,r0
        0x08002962:    c938        8.      LDM      r1!,{r3-r5}
        0x08002964:    c238        8.      STM      r2!,{r3-r5}
        0x08002966:    f7fefb77    ..w.    BL       dc_cal_init ; 0x8001058
        0x0800296a:    f7fefa9d    ....    BL       dc_cal ; 0x8000ea8
        0x0800296e:    9903        ..      LDR      r1,[sp,#0xc]
        0x08002970:    4308        .C      ORRS     r0,r0,r1
        0x08002972:    b02d        -.      ADD      sp,sp,#0xb4
        0x08002974:    bdf0        ..      POP      {r4-r7,pc}
        0x08002976:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.1_0
        0x08002978:    20001a48    H..     DCD    536877640
    __arm_cp.1_1
        0x0800297c:    001e8480    ....    DCD    2000000
    __arm_cp.1_2
        0x08002980:    fffff808    ....    DCD    4294965256
    __arm_cp.1_3
        0x08002984:    00005dc0    .]..    DCD    24000
    __arm_cp.1_4
        0x08002988:    018cba80    ....    DCD    26000000
        0x0800298c:    00000101    ....    DCD    257
        0x08002990:    20020000    ...     DCD    537001984
        0x08002994:    0000000a    ....    DCD    10
    $t
    hal_radar_start
        0x08002998:    b580        ..      PUSH     {r7,lr}
        0x0800299a:    f001f863    ..c.    BL       radar_rf_pwr_on ; 0x8003a64
        0x0800299e:    f001fa5f    .._.    BL       radar_tx_pa_on ; 0x8003e60
        0x080029a2:    f000fcb7    ....    BL       radar_frame_start ; 0x8003314
        0x080029a6:    bd80        ..      POP      {r7,pc}
    hal_setup_clk
        0x080029a8:    b5f0        ..      PUSH     {r4-r7,lr}
        0x080029aa:    b081        ..      SUB      sp,sp,#4
        0x080029ac:    4601        .F      MOV      r1,r0
        0x080029ae:    2300        .#      MOVS     r3,#0
        0x080029b0:    43d8        .C      MVNS     r0,r3
        0x080029b2:    2905        .)      CMP      r1,#5
        0x080029b4:    d826        &.      BHI      0x8002a04 ; hal_setup_clk + 92
        0x080029b6:    4e14        .N      LDR      r6,[pc,#80] ; [0x8002a08] = 0x1e84800
        0x080029b8:    4c14        .L      LDR      r4,[pc,#80] ; [0x8002a0c] = 0x632ea00
        0x080029ba:    4625        %F      MOV      r5,r4
        0x080029bc:    4637        7F      MOV      r7,r6
        0x080029be:    9300        ..      STR      r3,[sp,#0]
        0x080029c0:    4479        yD      ADD      r1,r1,pc
        0x080029c2:    7909        .y      LDRB     r1,[r1,#4]
        0x080029c4:    0049        I.      LSLS     r1,r1,#1
        0x080029c6:    448f        .D      ADD      pc,pc,r1
    $d
        0x080029c8:    0d040206    ....    DCD    218366470
        0x080029cc:    0c1d        ..      DCW    3101
    $t
        0x080029ce:    4d11        .M      LDR      r5,[pc,#68] ; [0x8002a14] = 0x3197500
        0x080029d0:    e001        ..      B        0x80029d6 ; hal_setup_clk + 46
        0x080029d2:    4c10        .L      LDR      r4,[pc,#64] ; [0x8002a14] = 0x3197500
        0x080029d4:    4625        %F      MOV      r5,r4
        0x080029d6:    2602        .&      MOVS     r6,#2
        0x080029d8:    4630        0F      MOV      r0,r6
        0x080029da:    4621        !F      MOV      r1,r4
        0x080029dc:    f7fef8e8    ....    BL       clk_mcu_set ; 0x8000bb0
        0x080029e0:    e007        ..      B        0x80029f2 ; hal_setup_clk + 74
        0x080029e2:    4f0b        .O      LDR      r7,[pc,#44] ; [0x8002a10] = 0xf42400
        0x080029e4:    4634        4F      MOV      r4,r6
        0x080029e6:    2601        .&      MOVS     r6,#1
        0x080029e8:    4630        0F      MOV      r0,r6
        0x080029ea:    4621        !F      MOV      r1,r4
        0x080029ec:    f7fef8e0    ....    BL       clk_mcu_set ; 0x8000bb0
        0x080029f0:    463d        =F      MOV      r5,r7
        0x080029f2:    4809        .H      LDR      r0,[pc,#36] ; [0x8002a18] = 0x200015c8
        0x080029f4:    6004        .`      STR      r4,[r0,#0]
        0x080029f6:    4630        0F      MOV      r0,r6
        0x080029f8:    4629        )F      MOV      r1,r5
        0x080029fa:    f7fef9bd    ....    BL       clk_sclk_set ; 0x8000d78
        0x080029fe:    4807        .H      LDR      r0,[pc,#28] ; [0x8002a1c] = 0x200015cc
        0x08002a00:    6005        .`      STR      r5,[r0,#0]
        0x08002a02:    9800        ..      LDR      r0,[sp,#0]
        0x08002a04:    b001        ..      ADD      sp,sp,#4
        0x08002a06:    bdf0        ..      POP      {r4-r7,pc}
    $d
    __arm_cp.1_0
        0x08002a08:    01e84800    .H..    DCD    32000000
    __arm_cp.1_1
        0x08002a0c:    0632ea00    ..2.    DCD    104000000
    __arm_cp.1_2
        0x08002a10:    00f42400    .$..    DCD    16000000
    __arm_cp.1_3
        0x08002a14:    03197500    .u..    DCD    52000000
    __arm_cp.1_4
        0x08002a18:    200015c8    ...     DCD    536876488
    __arm_cp.1_5
        0x08002a1c:    200015cc    ...     DCD    536876492
    $t
    hal_uart_init
        0x08002a20:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08002a22:    b083        ..      SUB      sp,sp,#0xc
        0x08002a24:    2802        .(      CMP      r0,#2
        0x08002a26:    d901        ..      BLS      0x8002a2c ; hal_uart_init + 12
        0x08002a28:    2002        .       MOVS     r0,#2
        0x08002a2a:    e06a        j.      B        0x8002b02 ; hal_uart_init + 226
        0x08002a2c:    4604        .F      MOV      r4,r0
        0x08002a2e:    9101        ..      STR      r1,[sp,#4]
        0x08002a30:    a902        ..      ADD      r1,sp,#8
        0x08002a32:    2601        .&      MOVS     r6,#1
        0x08002a34:    704e        Np      STRB     r6,[r1,#1]
        0x08002a36:    2502        .%      MOVS     r5,#2
        0x08002a38:    700d        .p      STRB     r5,[r1,#0]
        0x08002a3a:    2000        .       MOVS     r0,#0
        0x08002a3c:    7088        .p      STRB     r0,[r1,#2]
        0x08002a3e:    2c00        .,      CMP      r4,#0
        0x08002a40:    d00d        ..      BEQ      0x8002a5e ; hal_uart_init + 62
        0x08002a42:    2c02        .,      CMP      r4,#2
        0x08002a44:    d007        ..      BEQ      0x8002a56 ; hal_uart_init + 54
        0x08002a46:    a902        ..      ADD      r1,sp,#8
        0x08002a48:    2001        .       MOVS     r0,#1
        0x08002a4a:    7088        .p      STRB     r0,[r1,#2]
        0x08002a4c:    2009        .       MOVS     r0,#9
        0x08002a4e:    f7fff957    ..W.    BL       gpio_init ; 0x8001d00
        0x08002a52:    2603        .&      MOVS     r6,#3
        0x08002a54:    4628        (F      MOV      r0,r5
        0x08002a56:    a902        ..      ADD      r1,sp,#8
        0x08002a58:    708e        .p      STRB     r6,[r1,#2]
        0x08002a5a:    4635        5F      MOV      r5,r6
        0x08002a5c:    e002        ..      B        0x8002a64 ; hal_uart_init + 68
        0x08002a5e:    2507        .%      MOVS     r5,#7
        0x08002a60:    2006        .       MOVS     r0,#6
        0x08002a62:    4626        &F      MOV      r6,r4
        0x08002a64:    af02        ..      ADD      r7,sp,#8
        0x08002a66:    4639        9F      MOV      r1,r7
        0x08002a68:    f7fff94a    ..J.    BL       gpio_init ; 0x8001d00
        0x08002a6c:    70be        .p      STRB     r6,[r7,#2]
        0x08002a6e:    4628        (F      MOV      r0,r5
        0x08002a70:    4639        9F      MOV      r1,r7
        0x08002a72:    f7fff945    ..E.    BL       gpio_init ; 0x8001d00
        0x08002a76:    00a0        ..      LSLS     r0,r4,#2
        0x08002a78:    a123        #.      ADR      r1,{pc}+0x90 ; 0x8002b08
        0x08002a7a:    5808        .X      LDR      r0,[r1,r0]
        0x08002a7c:    4780        .G      BLX      r0
        0x08002a7e:    4620         F      MOV      r0,r4
        0x08002a80:    f001fb76    ..v.    BL       uart_rx_fifo_clr ; 0x8004170
        0x08002a84:    4620         F      MOV      r0,r4
        0x08002a86:    f001fb99    ....    BL       uart_tx_fifo_clr ; 0x80041bc
        0x08002a8a:    9e01        ..      LDR      r6,[sp,#4]
        0x08002a8c:    6835        5h      LDR      r5,[r6,#0]
        0x08002a8e:    f7fef88b    ....    BL       clk_mcu_get ; 0x8000ba8
        0x08002a92:    0900        ..      LSRS     r0,r0,#4
        0x08002a94:    4285        .B      CMP      r5,r0
        0x08002a96:    d901        ..      BLS      0x8002a9c ; hal_uart_init + 124
        0x08002a98:    2001        .       MOVS     r0,#1
        0x08002a9a:    e032        2.      B        0x8002b02 ; hal_uart_init + 226
        0x08002a9c:    6831        1h      LDR      r1,[r6,#0]
        0x08002a9e:    4620         F      MOV      r0,r4
        0x08002aa0:    f001fad4    ....    BL       uart_baudrate_set ; 0x800404c
        0x08002aa4:    7931        1y      LDRB     r1,[r6,#4]
        0x08002aa6:    4620         F      MOV      r0,r4
        0x08002aa8:    f001faf2    ....    BL       uart_data_width_set ; 0x8004090
        0x08002aac:    7971        qy      LDRB     r1,[r6,#5]
        0x08002aae:    4620         F      MOV      r0,r4
        0x08002ab0:    f001fb4a    ..J.    BL       uart_parity_set ; 0x8004148
        0x08002ab4:    79b1        .y      LDRB     r1,[r6,#6]
        0x08002ab6:    4620         F      MOV      r0,r4
        0x08002ab8:    f001fb74    ..t.    BL       uart_stop_bits_set ; 0x80041a4
        0x08002abc:    4631        1F      MOV      r1,r6
        0x08002abe:    310b        .1      ADDS     r1,r1,#0xb
        0x08002ac0:    4620         F      MOV      r0,r4
        0x08002ac2:    f001faef    ....    BL       uart_fifo_init ; 0x80040a4
        0x08002ac6:    79f1        .y      LDRB     r1,[r6,#7]
        0x08002ac8:    4620         F      MOV      r0,r4
        0x08002aca:    f001fb65    ..e.    BL       uart_set_dma_mode ; 0x8004198
        0x08002ace:    a011        ..      ADR      r0,{pc}+0x46 ; 0x8002b14
        0x08002ad0:    5d00        .]      LDRB     r0,[r0,r4]
        0x08002ad2:    7a31        1z      LDRB     r1,[r6,#8]
        0x08002ad4:    2900        .)      CMP      r1,#0
        0x08002ad6:    d006        ..      BEQ      0x8002ae6 ; hal_uart_init + 198
        0x08002ad8:    211f        .!      MOVS     r1,#0x1f
        0x08002ada:    4008        .@      ANDS     r0,r0,r1
        0x08002adc:    2101        .!      MOVS     r1,#1
        0x08002ade:    4081        .@      LSLS     r1,r1,r0
        0x08002ae0:    480d        .H      LDR      r0,[pc,#52] ; [0x8002b18] = 0xe000e100
        0x08002ae2:    6001        .`      STR      r1,[r0,#0]
        0x08002ae4:    e009        ..      B        0x8002afa ; hal_uart_init + 218
        0x08002ae6:    211f        .!      MOVS     r1,#0x1f
        0x08002ae8:    4008        .@      ANDS     r0,r0,r1
        0x08002aea:    2101        .!      MOVS     r1,#1
        0x08002aec:    4081        .@      LSLS     r1,r1,r0
        0x08002aee:    4850        PH      LDR      r0,[pc,#320] ; [0x8002c30] = 0xe000e180
        0x08002af0:    6001        .`      STR      r1,[r0,#0]
        0x08002af2:    f3bf8f4f    ..O.    DSB      
        0x08002af6:    f3bf8f6f    ..o.    ISB      
        0x08002afa:    4808        .H      LDR      r0,[pc,#32] ; [0x8002b1c] = 0x20001a44
        0x08002afc:    2120         !      MOVS     r1,#0x20
        0x08002afe:    5501        .U      STRB     r1,[r0,r4]
        0x08002b00:    2000        .       MOVS     r0,#0
        0x08002b02:    b003        ..      ADD      sp,sp,#0xc
        0x08002b04:    bdf0        ..      POP      {r4-r7,pc}
        0x08002b06:    46c0        .F      MOV      r8,r8
    $d
    m_uart_enable
        0x08002b08:    08003fa1    .?..    DCD    134234017
        0x08002b0c:    08003fb5    .?..    DCD    134234037
        0x08002b10:    08003fc9    .?..    DCD    134234057
    m_uart_nvic
        0x08002b14:    00070605    ....    DCD    460293
    __arm_cp.0_2
        0x08002b18:    e000e100    ....    DCD    3758153984
    __arm_cp.0_4
        0x08002b1c:    20001a44    D..     DCD    536877636
    $t
    hal_uart_transmit_dma
        0x08002b20:    b570        p.      PUSH     {r4-r6,lr}
        0x08002b22:    b082        ..      SUB      sp,sp,#8
        0x08002b24:    460d        .F      MOV      r5,r1
        0x08002b26:    4601        .F      MOV      r1,r0
        0x08002b28:    7800        .x      LDRB     r0,[r0,#0]
        0x08002b2a:    2802        .(      CMP      r0,#2
        0x08002b2c:    d901        ..      BLS      0x8002b32 ; hal_uart_transmit_dma + 18
        0x08002b2e:    2002        .       MOVS     r0,#2
        0x08002b30:    e00e        ..      B        0x8002b50 ; hal_uart_transmit_dma + 48
        0x08002b32:    4614        .F      MOV      r4,r2
        0x08002b34:    690e        .i      LDR      r6,[r1,#0x10]
        0x08002b36:    f001fac1    ....    BL       uart_get_dr_addr ; 0x80040bc
        0x08002b3a:    4602        .F      MOV      r2,r0
        0x08002b3c:    2001        .       MOVS     r0,#1
        0x08002b3e:    9000        ..      STR      r0,[sp,#0]
        0x08002b40:    4630        0F      MOV      r0,r6
        0x08002b42:    4629        )F      MOV      r1,r5
        0x08002b44:    4623        #F      MOV      r3,r4
        0x08002b46:    f7fffbf1    ....    BL       hal_dma_start ; 0x800232c
        0x08002b4a:    2800        .(      CMP      r0,#0
        0x08002b4c:    d000        ..      BEQ      0x8002b50 ; hal_uart_transmit_dma + 48
        0x08002b4e:    200a        .       MOVS     r0,#0xa
        0x08002b50:    b002        ..      ADD      sp,sp,#8
        0x08002b52:    bd70        p.      POP      {r4-r6,pc}
    invoke_cfar_callback
        0x08002b54:    b510        ..      PUSH     {r4,lr}
        0x08002b56:    4c1b        .L      LDR      r4,[pc,#108] ; [0x8002bc4] = 0x20001860
        0x08002b58:    6c60        `l      LDR      r0,[r4,#0x44]
        0x08002b5a:    6c21        !l      LDR      r1,[r4,#0x40]
        0x08002b5c:    1808        ..      ADDS     r0,r1,r0
        0x08002b5e:    6420         d      STR      r0,[r4,#0x40]
        0x08002b60:    6be1        .k      LDR      r1,[r4,#0x3c]
        0x08002b62:    4288        .B      CMP      r0,r1
        0x08002b64:    d104        ..      BNE      0x8002b70 ; invoke_cfar_callback + 28
        0x08002b66:    6ce0        .l      LDR      r0,[r4,#0x4c]
        0x08002b68:    4780        .G      BLX      r0
        0x08002b6a:    6ba0        .k      LDR      r0,[r4,#0x38]
        0x08002b6c:    6420         d      STR      r0,[r4,#0x40]
        0x08002b6e:    e002        ..      B        0x8002b76 ; invoke_cfar_callback + 34
        0x08002b70:    6ca0        .l      LDR      r0,[r4,#0x48]
        0x08002b72:    4780        .G      BLX      r0
        0x08002b74:    6c20         l      LDR      r0,[r4,#0x40]
        0x08002b76:    6d22        "m      LDR      r2,[r4,#0x50]
        0x08002b78:    2102        .!      MOVS     r1,#2
        0x08002b7a:    4790        .G      BLX      r2
        0x08002b7c:    bd10        ..      POP      {r4,pc}
        0x08002b7e:    46c0        .F      MOV      r8,r8
    invoke_fft_callback
        0x08002b80:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x08002b82:    4604        .F      MOV      r4,r0
        0x08002b84:    2803        .(      CMP      r0,#3
        0x08002b86:    d306        ..      BCC      0x8002b96 ; invoke_fft_callback + 22
        0x08002b88:    201c        .       MOVS     r0,#0x1c
        0x08002b8a:    4360        `C      MULS     r0,r4,r0
        0x08002b8c:    490d        .I      LDR      r1,[pc,#52] ; [0x8002bc4] = 0x20001860
        0x08002b8e:    1808        ..      ADDS     r0,r1,r0
        0x08002b90:    6940        @i      LDR      r0,[r0,#0x14]
        0x08002b92:    4780        .G      BLX      r0
        0x08002b94:    bdb0        ..      POP      {r4,r5,r7,pc}
        0x08002b96:    201c        .       MOVS     r0,#0x1c
        0x08002b98:    4360        `C      MULS     r0,r4,r0
        0x08002b9a:    490a        .I      LDR      r1,[pc,#40] ; [0x8002bc4] = 0x20001860
        0x08002b9c:    180d        ..      ADDS     r5,r1,r0
        0x08002b9e:    68e8        .h      LDR      r0,[r5,#0xc]
        0x08002ba0:    68a9        .h      LDR      r1,[r5,#8]
        0x08002ba2:    1808        ..      ADDS     r0,r1,r0
        0x08002ba4:    60a8        .`      STR      r0,[r5,#8]
        0x08002ba6:    6869        ih      LDR      r1,[r5,#4]
        0x08002ba8:    4288        .B      CMP      r0,r1
        0x08002baa:    d104        ..      BNE      0x8002bb6 ; invoke_fft_callback + 54
        0x08002bac:    6968        hi      LDR      r0,[r5,#0x14]
        0x08002bae:    4780        .G      BLX      r0
        0x08002bb0:    6828        (h      LDR      r0,[r5,#0]
        0x08002bb2:    60a8        .`      STR      r0,[r5,#8]
        0x08002bb4:    e002        ..      B        0x8002bbc ; invoke_fft_callback + 60
        0x08002bb6:    6928        (i      LDR      r0,[r5,#0x10]
        0x08002bb8:    4780        .G      BLX      r0
        0x08002bba:    68a8        .h      LDR      r0,[r5,#8]
        0x08002bbc:    69aa        .i      LDR      r2,[r5,#0x18]
        0x08002bbe:    4621        !F      MOV      r1,r4
        0x08002bc0:    4790        .G      BLX      r2
        0x08002bc2:    bdb0        ..      POP      {r4,r5,r7,pc}
    $d
    __arm_cp.2_0
        0x08002bc4:    20001860    `..     DCD    536877152
    $t.22
    key_isr
        0x08002bc8:    b580        ..      PUSH     {r7,lr}
        0x08002bca:    4803        .H      LDR      r0,[pc,#12] ; [0x8002bd8] = 0x200019dc
        0x08002bcc:    6800        .h      LDR      r0,[r0,#0]
        0x08002bce:    2800        .(      CMP      r0,#0
        0x08002bd0:    d000        ..      BEQ      0x8002bd4 ; key_isr + 12
        0x08002bd2:    4780        .G      BLX      r0
        0x08002bd4:    bd80        ..      POP      {r7,pc}
        0x08002bd6:    46c0        .F      MOV      r8,r8
    $d.23
    __arm_cp.11_0
        0x08002bd8:    200019dc    ...     DCD    536877532
    $t.77
    lbd_isr
        0x08002bdc:    4d12        .M      LDR      r5,[pc,#72] ; [0x8002c28] = 0x40103842
        0x08002bde:    7828        (x      LDRB     r0,[r5,#0]
        0x08002be0:    2640        @&      MOVS     r6,#0x40
        0x08002be2:    4330        0C      ORRS     r0,r0,r6
        0x08002be4:    7028        (p      STRB     r0,[r5,#0]
        0x08002be6:    7828        (x      LDRB     r0,[r5,#0]
        0x08002be8:    24bf        .$      MOVS     r4,#0xbf
        0x08002bea:    4020         @      ANDS     r0,r0,r4
        0x08002bec:    7028        (p      STRB     r0,[r5,#0]
        0x08002bee:    480f        .H      LDR      r0,[pc,#60] ; [0x8002c2c] = 0x200019e0
        0x08002bf0:    6800        .h      LDR      r0,[r0,#0]
        0x08002bf2:    2800        .(      CMP      r0,#0
        0x08002bf4:    d000        ..      BEQ      0x8002bf8 ; lbd_isr + 28
        0x08002bf6:    4780        .G      BLX      r0
        0x08002bf8:    7868        hx      LDRB     r0,[r5,#1]
        0x08002bfa:    4330        0C      ORRS     r0,r0,r6
        0x08002bfc:    7068        hp      STRB     r0,[r5,#1]
        0x08002bfe:    2001        .       MOVS     r0,#1
        0x08002c00:    0581        ..      LSLS     r1,r0,#22
        0x08002c02:    4a0b        .J      LDR      r2,[pc,#44] ; [0x8002c30] = 0xe000e180
        0x08002c04:    6011        .`      STR      r1,[r2,#0]
        0x08002c06:    f3bf8f4f    ..O.    DSB      
        0x08002c0a:    f3bf8f6f    ..o.    ISB      
        0x08002c0e:    4909        .I      LDR      r1,[pc,#36] ; [0x8002c34] = 0x4010344b
        0x08002c10:    780a        .x      LDRB     r2,[r1,#0]
        0x08002c12:    2320         #      MOVS     r3,#0x20
        0x08002c14:    4313        .C      ORRS     r3,r3,r2
        0x08002c16:    700b        .p      STRB     r3,[r1,#0]
        0x08002c18:    794a        Jy      LDRB     r2,[r1,#5]
        0x08002c1a:    4022        "@      ANDS     r2,r2,r4
        0x08002c1c:    714a        Jq      STRB     r2,[r1,#5]
        0x08002c1e:    4906        .I      LDR      r1,[pc,#24] ; [0x8002c38] = 0x40103406
        0x08002c20:    780a        .x      LDRB     r2,[r1,#0]
        0x08002c22:    4302        .C      ORRS     r2,r2,r0
        0x08002c24:    700a        .p      STRB     r2,[r1,#0]
        0x08002c26:    e7fe        ..      B        0x8002c26 ; lbd_isr + 74
    $d.78
    __arm_cp.39_0
        0x08002c28:    40103842    B8.@    DCD    1074804802
    __arm_cp.39_1
        0x08002c2c:    200019e0    ...     DCD    536877536
    __arm_cp.39_2
        0x08002c30:    e000e180    ....    DCD    3758154112
    __arm_cp.39_3
        0x08002c34:    4010344b    K4.@    DCD    1074803787
    __arm_cp.39_4
        0x08002c38:    40103406    .4.@    DCD    1074803718
    $t
    main
        0x08002c3c:    f7fef910    ....    BL       clockInit ; 0x8000e60
        0x08002c40:    f7fffbc2    ....    BL       hal_dualtimer_init ; 0x80023c8
        0x08002c44:    f7fdffb0    ....    BL       clk_mcu_get ; 0x8000ba8
        0x08002c48:    217d        }!      MOVS     r1,#0x7d
        0x08002c4a:    00c9        ..      LSLS     r1,r1,#3
        0x08002c4c:    f7fdfcb2    ....    BL       __aeabi_uidiv ; 0x80005b4
        0x08002c50:    1e40        @.      SUBS     r0,r0,#1
        0x08002c52:    0e01        ..      LSRS     r1,r0,#24
        0x08002c54:    d10d        ..      BNE      0x8002c72 ; main + 54
        0x08002c56:    4924        $I      LDR      r1,[pc,#144] ; [0x8002ce8] = 0xffffff
        0x08002c58:    4a24        $J      LDR      r2,[pc,#144] ; [0x8002cec] = 0xe000e010
        0x08002c5a:    6050        P`      STR      r0,[r2,#4]
        0x08002c5c:    4824        $H      LDR      r0,[pc,#144] ; [0x8002cf0] = 0xe000ed20
        0x08002c5e:    6803        .h      LDR      r3,[r0,#0]
        0x08002c60:    400b        .@      ANDS     r3,r3,r1
        0x08002c62:    2103        .!      MOVS     r1,#3
        0x08002c64:    0789        ..      LSLS     r1,r1,#30
        0x08002c66:    1859        Y.      ADDS     r1,r3,r1
        0x08002c68:    6001        .`      STR      r1,[r0,#0]
        0x08002c6a:    2000        .       MOVS     r0,#0
        0x08002c6c:    6090        .`      STR      r0,[r2,#8]
        0x08002c6e:    2007        .       MOVS     r0,#7
        0x08002c70:    6010        .`      STR      r0,[r2,#0]
        0x08002c72:    f7fdff07    ....    BL       appUartInit ; 0x8000a84
        0x08002c76:    f7fffbd1    ....    BL       hal_fft_init ; 0x800241c
        0x08002c7a:    f000fabb    ....    BL       radar_fmcw_cfg ; 0x80031f4
        0x08002c7e:    2400        .$      MOVS     r4,#0
        0x08002c80:    491c        .I      LDR      r1,[pc,#112] ; [0x8002cf4] = 0x200015a8
        0x08002c82:    4620         F      MOV      r0,r4
        0x08002c84:    f7fffbd4    ....    BL       hal_fft_set_config ; 0x8002430
        0x08002c88:    4620         F      MOV      r0,r4
        0x08002c8a:    f000fb49    ..I.    BL       radar_frame_trigger_mode_set ; 0x8003320
        0x08002c8e:    f7fffe83    ....    BL       hal_radar_start ; 0x8002998
        0x08002c92:    4f19        .O      LDR      r7,[pc,#100] ; [0x8002cf8] = 0x20001914
        0x08002c94:    4d1b        .M      LDR      r5,[pc,#108] ; [0x8002d04] = 0x20001ab8
        0x08002c96:    4626        &F      MOV      r6,r4
        0x08002c98:    6838        8h      LDR      r0,[r7,#0]
        0x08002c9a:    4284        .B      CMP      r4,r0
        0x08002c9c:    d0fc        ..      BEQ      0x8002c98 ; main + 92
        0x08002c9e:    4817        .H      LDR      r0,[pc,#92] ; [0x8002cfc] = 0x200016f4
        0x08002ca0:    7204        .r      STRB     r4,[r0,#8]
        0x08002ca2:    0e21        !.      LSRS     r1,r4,#24
        0x08002ca4:    72c1        .r      STRB     r1,[r0,#0xb]
        0x08002ca6:    0c21        !.      LSRS     r1,r4,#16
        0x08002ca8:    7281        .r      STRB     r1,[r0,#0xa]
        0x08002caa:    0a21        !.      LSRS     r1,r4,#8
        0x08002cac:    7241        Ar      STRB     r1,[r0,#9]
        0x08002cae:    2123        #!      MOVS     r1,#0x23
        0x08002cb0:    00c9        ..      LSLS     r1,r1,#3
        0x08002cb2:    f000f85f    .._.    BL       output_port_send_data ; 0x8002d74
        0x08002cb6:    2001        .       MOVS     r0,#1
        0x08002cb8:    0381        ..      LSLS     r1,r0,#14
        0x08002cba:    4811        .H      LDR      r0,[pc,#68] ; [0x8002d00] = 0x20010000
        0x08002cbc:    f000f85a    ..Z.    BL       output_port_send_data ; 0x8002d74
        0x08002cc0:    4270        pB      RSBS     r0,r6,#0
        0x08002cc2:    43f1        .C      MVNS     r1,r6
        0x08002cc4:    683c        <h      LDR      r4,[r7,#0]
        0x08002cc6:    682a        *h      LDR      r2,[r5,#0]
        0x08002cc8:    42b2        .B      CMP      r2,r6
        0x08002cca:    460b        .F      MOV      r3,r1
        0x08002ccc:    d300        ..      BCC      0x8002cd0 ; main + 148
        0x08002cce:    4603        .F      MOV      r3,r0
        0x08002cd0:    189a        ..      ADDS     r2,r3,r2
        0x08002cd2:    2ac8        .*      CMP      r2,#0xc8
        0x08002cd4:    d3f7        ..      BCC      0x8002cc6 ; main + 138
        0x08002cd6:    f000fec5    ....    BL       radar_rf_pwr_on ; 0x8003a64
        0x08002cda:    f001f8c1    ....    BL       radar_tx_pa_on ; 0x8003e60
        0x08002cde:    f000fb19    ....    BL       radar_frame_start ; 0x8003314
        0x08002ce2:    682e        .h      LDR      r6,[r5,#0]
        0x08002ce4:    e7d8        ..      B        0x8002c98 ; main + 92
        0x08002ce6:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.9_0
        0x08002ce8:    00ffffff    ....    DCD    16777215
    __arm_cp.9_1
        0x08002cec:    e000e010    ....    DCD    3758153744
    __arm_cp.9_2
        0x08002cf0:    e000ed20     ...    DCD    3758157088
    __arm_cp.9_3
        0x08002cf4:    200015a8    ...     DCD    536876456
    __arm_cp.9_4
        0x08002cf8:    20001914    ...     DCD    536877332
    __arm_cp.9_5
        0x08002cfc:    200016f4    ...     DCD    536876788
    __arm_cp.9_6
        0x08002d00:    20010000    ...     DCD    536936448
    __arm_cp.9_7
        0x08002d04:    20001ab8    ...     DCD    536877752
    $t
    output_dma_config
        0x08002d08:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x08002d0a:    482e        .H      LDR      r0,[pc,#184] ; [0x8002dc4] = 0x20001aa0
        0x08002d0c:    4914        .I      LDR      r1,[pc,#80] ; [0x8002d60] = 0x1000203
        0x08002d0e:    2500        .%      MOVS     r5,#0
        0x08002d10:    7005        .p      STRB     r5,[r0,#0]
        0x08002d12:    4c14        .L      LDR      r4,[pc,#80] ; [0x8002d64] = 0x20001918
        0x08002d14:    6104        .a      STR      r4,[r0,#0x10]
        0x08002d16:    6460        `d      STR      r0,[r4,#0x44]
        0x08002d18:    22e1        ."      MOVS     r2,#0xe1
        0x08002d1a:    0312        ..      LSLS     r2,r2,#12
        0x08002d1c:    6042        B`      STR      r2,[r0,#4]
        0x08002d1e:    6081        .`      STR      r1,[r0,#8]
        0x08002d20:    7bc1        .{      LDRB     r1,[r0,#0xf]
        0x08002d22:    2207        ."      MOVS     r2,#7
        0x08002d24:    430a        .C      ORRS     r2,r2,r1
        0x08002d26:    73c2        .s      STRB     r2,[r0,#0xf]
        0x08002d28:    1d20         .      ADDS     r0,r4,#4
        0x08002d2a:    f7fffaad    ....    BL       hal_dma_init_struct_init ; 0x8002288
        0x08002d2e:    2001        .       MOVS     r0,#1
        0x08002d30:    60a0        .`      STR      r0,[r4,#8]
        0x08002d32:    6065        e`      STR      r5,[r4,#4]
        0x08002d34:    480c        .H      LDR      r0,[pc,#48] ; [0x8002d68] = 0x40100000
        0x08002d36:    6020         `      STR      r0,[r4,#0]
        0x08002d38:    8325        %.      STRH     r5,[r4,#0x18]
        0x08002d3a:    8aa0        ..      LDRH     r0,[r4,#0x14]
        0x08002d3c:    2117        .!      MOVS     r1,#0x17
        0x08002d3e:    4388        .C      BICS     r0,r0,r1
        0x08002d40:    82a0        ..      STRH     r0,[r4,#0x14]
        0x08002d42:    68e0        .h      LDR      r0,[r4,#0xc]
        0x08002d44:    4909        .I      LDR      r1,[pc,#36] ; [0x8002d6c] = 0xff8e0000
        0x08002d46:    4001        .@      ANDS     r1,r1,r0
        0x08002d48:    4809        .H      LDR      r0,[pc,#36] ; [0x8002d70] = 0x100100
        0x08002d4a:    1808        ..      ADDS     r0,r1,r0
        0x08002d4c:    60e0        .`      STR      r0,[r4,#0xc]
        0x08002d4e:    f001f8f1    ....    BL       sys_clk_disable_dma ; 0x8003f34
        0x08002d52:    f001f905    ....    BL       sys_clk_enable_dma ; 0x8003f60
        0x08002d56:    4620         F      MOV      r0,r4
        0x08002d58:    f7fff866    ..f.    BL       hal_dma_init ; 0x8001e28
        0x08002d5c:    bdb0        ..      POP      {r4,r5,r7,pc}
        0x08002d5e:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.0_1
        0x08002d60:    01000203    ....    DCD    16777731
    __arm_cp.0_2
        0x08002d64:    20001918    ...     DCD    536877336
    __arm_cp.0_3
        0x08002d68:    40100000    ...@    DCD    1074790400
    __arm_cp.0_4
        0x08002d6c:    ff8e0000    ....    DCD    4287496192
    __arm_cp.0_5
        0x08002d70:    00100100    ....    DCD    1048832
    $t
    output_port_send_data
        0x08002d74:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08002d76:    b081        ..      SUB      sp,sp,#4
        0x08002d78:    460e        .F      MOV      r6,r1
        0x08002d7a:    4604        .F      MOV      r4,r0
        0x08002d7c:    0b08        ..      LSRS     r0,r1,#12
        0x08002d7e:    d013        ..      BEQ      0x8002da8 ; output_port_send_data + 52
        0x08002d80:    4f0f        .O      LDR      r7,[pc,#60] ; [0x8002dc0] = 0x7ff
        0x08002d82:    0af5        ..      LSRS     r5,r6,#11
        0x08002d84:    403e        >@      ANDS     r6,r6,r7
        0x08002d86:    9600        ..      STR      r6,[sp,#0]
        0x08002d88:    4e0e        .N      LDR      r6,[pc,#56] ; [0x8002dc4] = 0x20001aa0
        0x08002d8a:    f001fa23    ..#.    BL       wait_output_dma_done ; 0x80041d4
        0x08002d8e:    2001        .       MOVS     r0,#1
        0x08002d90:    02c2        ..      LSLS     r2,r0,#11
        0x08002d92:    4630        0F      MOV      r0,r6
        0x08002d94:    4621        !F      MOV      r1,r4
        0x08002d96:    f7fffec3    ....    BL       hal_uart_transmit_dma ; 0x8002b20
        0x08002d9a:    1938        8.      ADDS     r0,r7,r4
        0x08002d9c:    1c44        D.      ADDS     r4,r0,#1
        0x08002d9e:    1e6d        m.      SUBS     r5,r5,#1
        0x08002da0:    d1f3        ..      BNE      0x8002d8a ; output_port_send_data + 22
        0x08002da2:    9e00        ..      LDR      r6,[sp,#0]
        0x08002da4:    2e00        ..      CMP      r6,#0
        0x08002da6:    d006        ..      BEQ      0x8002db6 ; output_port_send_data + 66
        0x08002da8:    f001fa14    ....    BL       wait_output_dma_done ; 0x80041d4
        0x08002dac:    b2b2        ..      UXTH     r2,r6
        0x08002dae:    4805        .H      LDR      r0,[pc,#20] ; [0x8002dc4] = 0x20001aa0
        0x08002db0:    4621        !F      MOV      r1,r4
        0x08002db2:    f7fffeb5    ....    BL       hal_uart_transmit_dma ; 0x8002b20
        0x08002db6:    f001fa0d    ....    BL       wait_output_dma_done ; 0x80041d4
        0x08002dba:    b001        ..      ADD      sp,sp,#4
        0x08002dbc:    bdf0        ..      POP      {r4-r7,pc}
        0x08002dbe:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.3_0
        0x08002dc0:    000007ff    ....    DCD    2047
    __arm_cp.3_1
        0x08002dc4:    20001aa0    ...     DCD    536877728
    $t
    pll_ana_clk_config
        0x08002dc8:    4770        pG      BX       lr
        0x08002dca:    0000        ..      MOVS     r0,r0
    $t.16
    pmu_clk_dcdc_set
        0x08002dcc:    b570        p.      PUSH     {r4-r6,lr}
        0x08002dce:    4604        .F      MOV      r4,r0
        0x08002dd0:    4d15        .M      LDR      r5,[pc,#84] ; [0x8002e28] = 0x40103405
        0x08002dd2:    1f6e        n.      SUBS     r6,r5,#5
        0x08002dd4:    f001faae    ....    BL       xtal_freq_get ; 0x8004334
        0x08002dd8:    7831        1x      LDRB     r1,[r6,#0]
        0x08002dda:    2208        ."      MOVS     r2,#8
        0x08002ddc:    430a        .C      ORRS     r2,r2,r1
        0x08002dde:    7032        2p      STRB     r2,[r6,#0]
        0x08002de0:    1900        ..      ADDS     r0,r0,r4
        0x08002de2:    0840        @.      LSRS     r0,r0,#1
        0x08002de4:    4621        !F      MOV      r1,r4
        0x08002de6:    f7fdfbe5    ....    BL       __aeabi_uidiv ; 0x80005b4
        0x08002dea:    7829        )x      LDRB     r1,[r5,#0]
        0x08002dec:    2207        ."      MOVS     r2,#7
        0x08002dee:    400a        .@      ANDS     r2,r2,r1
        0x08002df0:    00c0        ..      LSLS     r0,r0,#3
        0x08002df2:    1880        ..      ADDS     r0,r0,r2
        0x08002df4:    3808        .8      SUBS     r0,r0,#8
        0x08002df6:    7028        (p      STRB     r0,[r5,#0]
        0x08002df8:    7828        (x      LDRB     r0,[r5,#0]
        0x08002dfa:    2102        .!      MOVS     r1,#2
        0x08002dfc:    4301        .C      ORRS     r1,r1,r0
        0x08002dfe:    7029        )p      STRB     r1,[r5,#0]
        0x08002e00:    7828        (x      LDRB     r0,[r5,#0]
        0x08002e02:    21fd        .!      MOVS     r1,#0xfd
        0x08002e04:    4001        .@      ANDS     r1,r1,r0
        0x08002e06:    7029        )p      STRB     r1,[r5,#0]
        0x08002e08:    4808        .H      LDR      r0,[pc,#32] ; [0x8002e2c] = 0x40103457
        0x08002e0a:    78c1        .x      LDRB     r1,[r0,#3]
        0x08002e0c:    2218        ."      MOVS     r2,#0x18
        0x08002e0e:    430a        .C      ORRS     r2,r2,r1
        0x08002e10:    70c2        .p      STRB     r2,[r0,#3]
        0x08002e12:    78c1        .x      LDRB     r1,[r0,#3]
        0x08002e14:    2220         "      MOVS     r2,#0x20
        0x08002e16:    430a        .C      ORRS     r2,r2,r1
        0x08002e18:    70c2        .p      STRB     r2,[r0,#3]
        0x08002e1a:    7801        .x      LDRB     r1,[r0,#0]
        0x08002e1c:    22f8        ."      MOVS     r2,#0xf8
        0x08002e1e:    400a        .@      ANDS     r2,r2,r1
        0x08002e20:    1d11        ..      ADDS     r1,r2,#4
        0x08002e22:    7001        .p      STRB     r1,[r0,#0]
        0x08002e24:    bd70        p.      POP      {r4-r6,pc}
        0x08002e26:    46c0        .F      MOV      r8,r8
    $d.17
    __arm_cp.8_0
        0x08002e28:    40103405    .4.@    DCD    1074803717
    __arm_cp.8_1
        0x08002e2c:    40103457    W4.@    DCD    1074803799
    $t.30
    pmu_mode_get
        0x08002e30:    4819        .H      LDR      r0,[pc,#100] ; [0x8002e98] = 0x200015e0
        0x08002e32:    7800        .x      LDRB     r0,[r0,#0]
        0x08002e34:    4770        pG      BX       lr
        0x08002e36:    46c0        .F      MOV      r8,r8
    pmu_mode_set
        0x08002e38:    b570        p.      PUSH     {r4-r6,lr}
        0x08002e3a:    4605        .F      MOV      r5,r0
        0x08002e3c:    4e16        .N      LDR      r6,[pc,#88] ; [0x8002e98] = 0x200015e0
        0x08002e3e:    7830        0x      LDRB     r0,[r6,#0]
        0x08002e40:    2400        .$      MOVS     r4,#0
        0x08002e42:    28ff        .(      CMP      r0,#0xff
        0x08002e44:    d126        &.      BNE      0x8002e94 ; pmu_mode_set + 92
        0x08002e46:    f7fefcc5    ....    BL       efuse_read_pmu_mode ; 0x80017d4
        0x08002e4a:    2d00        .-      CMP      r5,#0
        0x08002e4c:    d003        ..      BEQ      0x8002e56 ; pmu_mode_set + 30
        0x08002e4e:    2800        .(      CMP      r0,#0
        0x08002e50:    d101        ..      BNE      0x8002e56 ; pmu_mode_set + 30
        0x08002e52:    2401        .$      MOVS     r4,#1
        0x08002e54:    e01e        ..      B        0x8002e94 ; pmu_mode_set + 92
        0x08002e56:    4811        .H      LDR      r0,[pc,#68] ; [0x8002e9c] = 0x40103456
        0x08002e58:    2d01        .-      CMP      r5,#1
        0x08002e5a:    d00f        ..      BEQ      0x8002e7c ; pmu_mode_set + 68
        0x08002e5c:    2d00        .-      CMP      r5,#0
        0x08002e5e:    d118        ..      BNE      0x8002e92 ; pmu_mode_set + 90
        0x08002e60:    7801        .x      LDRB     r1,[r0,#0]
        0x08002e62:    221f        ."      MOVS     r2,#0x1f
        0x08002e64:    400a        .@      ANDS     r2,r2,r1
        0x08002e66:    7002        .p      STRB     r2,[r0,#0]
        0x08002e68:    7841        Ax      LDRB     r1,[r0,#1]
        0x08002e6a:    220f        ."      MOVS     r2,#0xf
        0x08002e6c:    400a        .@      ANDS     r2,r2,r1
        0x08002e6e:    32b0        .2      ADDS     r2,r2,#0xb0
        0x08002e70:    7042        Bp      STRB     r2,[r0,#1]
        0x08002e72:    213a        :!      MOVS     r1,#0x3a
        0x08002e74:    7081        .p      STRB     r1,[r0,#2]
        0x08002e76:    2122        "!      MOVS     r1,#0x22
        0x08002e78:    70c1        .p      STRB     r1,[r0,#3]
        0x08002e7a:    e004        ..      B        0x8002e86 ; pmu_mode_set + 78
        0x08002e7c:    7841        Ax      LDRB     r1,[r0,#1]
        0x08002e7e:    220f        ."      MOVS     r2,#0xf
        0x08002e80:    400a        .@      ANDS     r2,r2,r1
        0x08002e82:    32e0        .2      ADDS     r2,r2,#0xe0
        0x08002e84:    7042        Bp      STRB     r2,[r0,#1]
        0x08002e86:    210b        .!      MOVS     r1,#0xb
        0x08002e88:    7141        Aq      STRB     r1,[r0,#5]
        0x08002e8a:    2120         !      MOVS     r1,#0x20
        0x08002e8c:    7181        .q      STRB     r1,[r0,#6]
        0x08002e8e:    216b        k!      MOVS     r1,#0x6b
        0x08002e90:    71c1        .q      STRB     r1,[r0,#7]
        0x08002e92:    7035        5p      STRB     r5,[r6,#0]
        0x08002e94:    4620         F      MOV      r0,r4
        0x08002e96:    bd70        p.      POP      {r4-r6,pc}
    $d.29
    __arm_cp.14_0
        0x08002e98:    200015e0    ...     DCD    536876512
    __arm_cp.14_1
        0x08002e9c:    40103456    V4.@    DCD    1074803798
    $t.12
    pmu_rf_pwr_off
        0x08002ea0:    4805        .H      LDR      r0,[pc,#20] ; [0x8002eb8] = 0x40103468
        0x08002ea2:    7801        .x      LDRB     r1,[r0,#0]
        0x08002ea4:    227f        ."      MOVS     r2,#0x7f
        0x08002ea6:    400a        .@      ANDS     r2,r2,r1
        0x08002ea8:    7002        .p      STRB     r2,[r0,#0]
        0x08002eaa:    4770        pG      BX       lr
    pmu_rf_pwr_on
        0x08002eac:    4802        .H      LDR      r0,[pc,#8] ; [0x8002eb8] = 0x40103468
        0x08002eae:    7801        .x      LDRB     r1,[r0,#0]
        0x08002eb0:    2280        ."      MOVS     r2,#0x80
        0x08002eb2:    430a        .C      ORRS     r2,r2,r1
        0x08002eb4:    7002        .p      STRB     r2,[r0,#0]
        0x08002eb6:    4770        pG      BX       lr
    $d.11
    __arm_cp.5_0
        0x08002eb8:    40103468    h4.@    DCD    1074803816
    $t.67
    pmu_set_dig_vcore
        0x08002ebc:    2107        .!      MOVS     r1,#7
        0x08002ebe:    4001        .@      ANDS     r1,r1,r0
        0x08002ec0:    4803        .H      LDR      r0,[pc,#12] ; [0x8002ed0] = 0x40103450
        0x08002ec2:    7802        .x      LDRB     r2,[r0,#0]
        0x08002ec4:    23f8        .#      MOVS     r3,#0xf8
        0x08002ec6:    4013        .@      ANDS     r3,r3,r2
        0x08002ec8:    1859        Y.      ADDS     r1,r3,r1
        0x08002eca:    7001        .p      STRB     r1,[r0,#0]
        0x08002ecc:    4770        pG      BX       lr
        0x08002ece:    46c0        .F      MOV      r8,r8
    $d.68
    __arm_cp.34_0
        0x08002ed0:    40103450    P4.@    DCD    1074803792
    $t.85
    pmu_version_id_get
        0x08002ed4:    4801        .H      LDR      r0,[pc,#4] ; [0x8002edc] = 0x4010346d
        0x08002ed6:    7800        .x      LDRB     r0,[r0,#0]
        0x08002ed8:    4770        pG      BX       lr
        0x08002eda:    46c0        .F      MOV      r8,r8
    $d.86
    __arm_cp.43_0
        0x08002edc:    4010346d    m4.@    DCD    1074803821
    $t.56
    radar_chirp_num_get
        0x08002ee0:    0140        @.      LSLS     r0,r0,#5
        0x08002ee2:    4908        .I      LDR      r1,[pc,#32] ; [0x8002f04] = 0x40012804
        0x08002ee4:    5840        @X      LDR      r0,[r0,r1]
        0x08002ee6:    b280        ..      UXTH     r0,r0
        0x08002ee8:    1c40        @.      ADDS     r0,r0,#1
        0x08002eea:    4770        pG      BX       lr
    radar_chirp_num_set
        0x08002eec:    b510        ..      PUSH     {r4,lr}
        0x08002eee:    0140        @.      LSLS     r0,r0,#5
        0x08002ef0:    4a04        .J      LDR      r2,[pc,#16] ; [0x8002f04] = 0x40012804
        0x08002ef2:    5883        .X      LDR      r3,[r0,r2]
        0x08002ef4:    4c46        FL      LDR      r4,[pc,#280] ; [0x8003010] = 0xffff0000
        0x08002ef6:    401c        .@      ANDS     r4,r4,r3
        0x08002ef8:    1e49        I.      SUBS     r1,r1,#1
        0x08002efa:    b289        ..      UXTH     r1,r1
        0x08002efc:    1861        a.      ADDS     r1,r4,r1
        0x08002efe:    5081        .P      STR      r1,[r0,r2]
        0x08002f00:    bd10        ..      POP      {r4,pc}
        0x08002f02:    46c0        .F      MOV      r8,r8
    $d.59
    __arm_cp.29_0
        0x08002f04:    40012804    .(.@    DCD    1073817604
    $t.0
    radar_chirp_profile_config
        0x08002f08:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08002f0a:    b08b        ..      SUB      sp,sp,#0x2c
        0x08002f0c:    460e        .F      MOV      r6,r1
        0x08002f0e:    9001        ..      STR      r0,[sp,#4]
        0x08002f10:    680c        .h      LDR      r4,[r1,#0]
        0x08002f12:    6848        Hh      LDR      r0,[r1,#4]
        0x08002f14:    9005        ..      STR      r0,[sp,#0x14]
        0x08002f16:    6888        .h      LDR      r0,[r1,#8]
        0x08002f18:    9002        ..      STR      r0,[sp,#8]
        0x08002f1a:    68cd        .h      LDR      r5,[r1,#0xc]
        0x08002f1c:    6908        .i      LDR      r0,[r1,#0x10]
        0x08002f1e:    9503        ..      STR      r5,[sp,#0xc]
        0x08002f20:    9004        ..      STR      r0,[sp,#0x10]
        0x08002f22:    4345        EC      MULS     r5,r0,r5
        0x08002f24:    6a09        .j      LDR      r1,[r1,#0x20]
        0x08002f26:    6a70        pj      LDR      r0,[r6,#0x24]
        0x08002f28:    6ab7        .j      LDR      r7,[r6,#0x28]
        0x08002f2a:    69b2        .i      LDR      r2,[r6,#0x18]
        0x08002f2c:    2300        .#      MOVS     r3,#0
        0x08002f2e:    42a7        .B      CMP      r7,r4
        0x08002f30:    9009        ..      STR      r0,[sp,#0x24]
        0x08002f32:    9108        ..      STR      r1,[sp,#0x20]
        0x08002f34:    9207        ..      STR      r2,[sp,#0x1c]
        0x08002f36:    d916        ..      BLS      0x8002f66 ; radar_chirp_profile_config + 94
        0x08002f38:    6af0        .j      LDR      r0,[r6,#0x2c]
        0x08002f3a:    9006        ..      STR      r0,[sp,#0x18]
        0x08002f3c:    207d        }       MOVS     r0,#0x7d
        0x08002f3e:    00c1        ..      LSLS     r1,r0,#3
        0x08002f40:    4628        (F      MOV      r0,r5
        0x08002f42:    930a        ..      STR      r3,[sp,#0x28]
        0x08002f44:    f7fdfb36    ..6.    BL       __aeabi_uidiv ; 0x80005b4
        0x08002f48:    9b0a        ..      LDR      r3,[sp,#0x28]
        0x08002f4a:    1900        ..      ADDS     r0,r0,r4
        0x08002f4c:    4287        .B      CMP      r7,r0
        0x08002f4e:    4619        .F      MOV      r1,r3
        0x08002f50:    463a        :F      MOV      r2,r7
        0x08002f52:    d80a        ..      BHI      0x8002f6a ; radar_chirp_profile_config + 98
        0x08002f54:    9906        ..      LDR      r1,[sp,#0x18]
        0x08002f56:    2900        .)      CMP      r1,#0
        0x08002f58:    d002        ..      BEQ      0x8002f60 ; radar_chirp_profile_config + 88
        0x08002f5a:    0408        ..      LSLS     r0,r1,#16
        0x08002f5c:    49ec        .I      LDR      r1,[pc,#944] ; [0x8003310] = 0xffff0000
        0x08002f5e:    1841        A.      ADDS     r1,r0,r1
        0x08002f60:    0090        ..      LSLS     r0,r2,#2
        0x08002f62:    1c43        C.      ADDS     r3,r0,#1
        0x08002f64:    e001        ..      B        0x8002f6a ; radar_chirp_profile_config + 98
        0x08002f66:    4619        .F      MOV      r1,r3
        0x08002f68:    463a        :F      MOV      r2,r7
        0x08002f6a:    7d30        0}      LDRB     r0,[r6,#0x14]
        0x08002f6c:    4f29        )O      LDR      r7,[pc,#164] ; [0x8003014] = 0x1388
        0x08002f6e:    2800        .(      CMP      r0,#0
        0x08002f70:    930a        ..      STR      r3,[sp,#0x28]
        0x08002f72:    9106        ..      STR      r1,[sp,#0x18]
        0x08002f74:    d00d        ..      BEQ      0x8002f92 ; radar_chirp_profile_config + 138
        0x08002f76:    207d        }       MOVS     r0,#0x7d
        0x08002f78:    00c1        ..      LSLS     r1,r0,#3
        0x08002f7a:    2b00        .+      CMP      r3,#0
        0x08002f7c:    d001        ..      BEQ      0x8002f82 ; radar_chirp_profile_config + 122
        0x08002f7e:    1b15        ..      SUBS     r5,r2,r4
        0x08002f80:    434d        MC      MULS     r5,r1,r5
        0x08002f82:    006a        j.      LSLS     r2,r5,#1
        0x08002f84:    0080        ..      LSLS     r0,r0,#2
        0x08002f86:    1810        ..      ADDS     r0,r2,r0
        0x08002f88:    f7fdfb14    ....    BL       __aeabi_uidiv ; 0x80005b4
        0x08002f8c:    0040        @.      LSLS     r0,r0,#1
        0x08002f8e:    1c45        E.      ADDS     r5,r0,#1
        0x08002f90:    e009        ..      B        0x8002fa6 ; radar_chirp_profile_config + 158
        0x08002f92:    200d        .       MOVS     r0,#0xd
        0x08002f94:    0200        ..      LSLS     r0,r0,#8
        0x08002f96:    69f1        .i      LDR      r1,[r6,#0x1c]
        0x08002f98:    4341        AC      MULS     r1,r0,r1
        0x08002f9a:    19c8        ..      ADDS     r0,r1,r7
        0x08002f9c:    491e        .I      LDR      r1,[pc,#120] ; [0x8003018] = 0x2710
        0x08002f9e:    f7fdfb09    ....    BL       __aeabi_uidiv ; 0x80005b4
        0x08002fa2:    4d1e        .M      LDR      r5,[pc,#120] ; [0x800301c] = 0x7fffe
        0x08002fa4:    4005        .@      ANDS     r5,r5,r0
        0x08002fa6:    9b03        ..      LDR      r3,[sp,#0xc]
        0x08002fa8:    9e02        ..      LDR      r6,[sp,#8]
        0x08002faa:    9801        ..      LDR      r0,[sp,#4]
        0x08002fac:    0140        @.      LSLS     r0,r0,#5
        0x08002fae:    0421        !.      LSLS     r1,r4,#16
        0x08002fb0:    4a1b        .J      LDR      r2,[pc,#108] ; [0x8003020] = 0x40012800
        0x08002fb2:    5081        .P      STR      r1,[r0,r2]
        0x08002fb4:    1884        ..      ADDS     r4,r0,r2
        0x08002fb6:    0430        0.      LSLS     r0,r6,#16
        0x08002fb8:    4ed5        .N      LDR      r6,[pc,#852] ; [0x8003310] = 0xffff0000
        0x08002fba:    1980        ..      ADDS     r0,r0,r6
        0x08002fbc:    9905        ..      LDR      r1,[sp,#0x14]
        0x08002fbe:    1e49        I.      SUBS     r1,r1,#1
        0x08002fc0:    b289        ..      UXTH     r1,r1
        0x08002fc2:    4301        .C      ORRS     r1,r1,r0
        0x08002fc4:    6061        a`      STR      r1,[r4,#4]
        0x08002fc6:    200d        .       MOVS     r0,#0xd
        0x08002fc8:    0300        ..      LSLS     r0,r0,#12
        0x08002fca:    4358        XC      MULS     r0,r3,r0
        0x08002fcc:    19c0        ..      ADDS     r0,r0,r7
        0x08002fce:    4912        .I      LDR      r1,[pc,#72] ; [0x8003018] = 0x2710
        0x08002fd0:    f7fdfaf0    ....    BL       __aeabi_uidiv ; 0x80005b4
        0x08002fd4:    9904        ..      LDR      r1,[sp,#0x10]
        0x08002fd6:    0409        ..      LSLS     r1,r1,#16
        0x08002fd8:    1989        ..      ADDS     r1,r1,r6
        0x08002fda:    b280        ..      UXTH     r0,r0
        0x08002fdc:    4308        .C      ORRS     r0,r0,r1
        0x08002fde:    60a0        .`      STR      r0,[r4,#8]
        0x08002fe0:    0428        (.      LSLS     r0,r5,#16
        0x08002fe2:    9907        ..      LDR      r1,[sp,#0x1c]
        0x08002fe4:    1e49        I.      SUBS     r1,r1,#1
        0x08002fe6:    b289        ..      UXTH     r1,r1
        0x08002fe8:    1840        @.      ADDS     r0,r0,r1
        0x08002fea:    60e0        .`      STR      r0,[r4,#0xc]
        0x08002fec:    9808        ..      LDR      r0,[sp,#0x20]
        0x08002fee:    1e40        @.      SUBS     r0,r0,#1
        0x08002ff0:    b280        ..      UXTH     r0,r0
        0x08002ff2:    6120         a      STR      r0,[r4,#0x10]
        0x08002ff4:    20ff        .       MOVS     r0,#0xff
        0x08002ff6:    0600        ..      LSLS     r0,r0,#24
        0x08002ff8:    9909        ..      LDR      r1,[sp,#0x24]
        0x08002ffa:    4381        .C      BICS     r1,r1,r0
        0x08002ffc:    6161        aa      STR      r1,[r4,#0x14]
        0x08002ffe:    2000        .       MOVS     r0,#0
        0x08003000:    61a0        .a      STR      r0,[r4,#0x18]
        0x08003002:    980a        ..      LDR      r0,[sp,#0x28]
        0x08003004:    b280        ..      UXTH     r0,r0
        0x08003006:    9906        ..      LDR      r1,[sp,#0x18]
        0x08003008:    4308        .C      ORRS     r0,r0,r1
        0x0800300a:    61e0        .a      STR      r0,[r4,#0x1c]
        0x0800300c:    b00b        ..      ADD      sp,sp,#0x2c
        0x0800300e:    bdf0        ..      POP      {r4-r7,pc}
    $d.1
    __arm_cp.0_0
        0x08003010:    ffff0000    ....    DCD    4294901760
    __arm_cp.0_1
        0x08003014:    00001388    ....    DCD    5000
    __arm_cp.0_2
        0x08003018:    00002710    .'..    DCD    10000
    __arm_cp.0_3
        0x0800301c:    0007fffe    ....    DCD    524286
    __arm_cp.0_4
        0x08003020:    40012800    .(.@    DCD    1073817600
    $t.68
    radar_dcoc_set
        0x08003024:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x08003026:    4a0b        .J      LDR      r2,[pc,#44] ; [0x8003054] = 0x40103048
        0x08003028:    7813        .x      LDRB     r3,[r2,#0]
        0x0800302a:    2408        .$      MOVS     r4,#8
        0x0800302c:    431c        .C      ORRS     r4,r4,r3
        0x0800302e:    7014        .p      STRB     r4,[r2,#0]
        0x08003030:    233f        ?#      MOVS     r3,#0x3f
        0x08003032:    4018        .@      ANDS     r0,r0,r3
        0x08003034:    7854        Tx      LDRB     r4,[r2,#1]
        0x08003036:    25c0        .%      MOVS     r5,#0xc0
        0x08003038:    402c        ,@      ANDS     r4,r4,r5
        0x0800303a:    1820         .      ADDS     r0,r4,r0
        0x0800303c:    7050        Pp      STRB     r0,[r2,#1]
        0x0800303e:    7850        Px      LDRB     r0,[r2,#1]
        0x08003040:    2440        @$      MOVS     r4,#0x40
        0x08003042:    4304        .C      ORRS     r4,r4,r0
        0x08003044:    7054        Tp      STRB     r4,[r2,#1]
        0x08003046:    4019        .@      ANDS     r1,r1,r3
        0x08003048:    7890        .x      LDRB     r0,[r2,#2]
        0x0800304a:    4028        (@      ANDS     r0,r0,r5
        0x0800304c:    1840        @.      ADDS     r0,r0,r1
        0x0800304e:    7090        .p      STRB     r0,[r2,#2]
        0x08003050:    bdb0        ..      POP      {r4,r5,r7,pc}
        0x08003052:    46c0        .F      MOV      r8,r8
    $d.69
    __arm_cp.34_0
        0x08003054:    40103048    H0.@    DCD    1074802760
    $t.52
    radar_deinit
        0x08003058:    b5f0        ..      PUSH     {r4-r7,lr}
        0x0800305a:    b083        ..      SUB      sp,sp,#0xc
        0x0800305c:    9002        ..      STR      r0,[sp,#8]
        0x0800305e:    f000fedb    ....    BL       radar_tx_pa_off ; 0x8003e18
        0x08003062:    4d32        2M      LDR      r5,[pc,#200] ; [0x800312c] = 0x40103020
        0x08003064:    7ae8        .z      LDRB     r0,[r5,#0xb]
        0x08003066:    21bb        .!      MOVS     r1,#0xbb
        0x08003068:    4001        .@      ANDS     r1,r1,r0
        0x0800306a:    72e9        .r      STRB     r1,[r5,#0xb]
        0x0800306c:    7c68        h|      LDRB     r0,[r5,#0x11]
        0x0800306e:    21ef        .!      MOVS     r1,#0xef
        0x08003070:    4001        .@      ANDS     r1,r1,r0
        0x08003072:    7469        it      STRB     r1,[r5,#0x11]
        0x08003074:    7f28        (.      LDRB     r0,[r5,#0x1c]
        0x08003076:    21de        .!      MOVS     r1,#0xde
        0x08003078:    9101        ..      STR      r1,[sp,#4]
        0x0800307a:    4008        .@      ANDS     r0,r0,r1
        0x0800307c:    7728        (w      STRB     r0,[r5,#0x1c]
        0x0800307e:    7fa8        ..      LDRB     r0,[r5,#0x1e]
        0x08003080:    26fe        .&      MOVS     r6,#0xfe
        0x08003082:    4030        0@      ANDS     r0,r0,r6
        0x08003084:    77a8        .w      STRB     r0,[r5,#0x1e]
        0x08003086:    482a        *H      LDR      r0,[pc,#168] ; [0x8003130] = 0x40103041
        0x08003088:    7801        .x      LDRB     r1,[r0,#0]
        0x0800308a:    227f        ."      MOVS     r2,#0x7f
        0x0800308c:    400a        .@      ANDS     r2,r2,r1
        0x0800308e:    7002        .p      STRB     r2,[r0,#0]
        0x08003090:    7841        Ax      LDRB     r1,[r0,#1]
        0x08003092:    4031        1@      ANDS     r1,r1,r6
        0x08003094:    7041        Ap      STRB     r1,[r0,#1]
        0x08003096:    4c27        'L      LDR      r4,[pc,#156] ; [0x8003134] = 0x40103000
        0x08003098:    7f20         .      LDRB     r0,[r4,#0x1c]
        0x0800309a:    4030        0@      ANDS     r0,r0,r6
        0x0800309c:    7720         w      STRB     r0,[r4,#0x1c]
        0x0800309e:    7f60        `.      LDRB     r0,[r4,#0x1d]
        0x080030a0:    21df        .!      MOVS     r1,#0xdf
        0x080030a2:    4001        .@      ANDS     r1,r1,r0
        0x080030a4:    7761        aw      STRB     r1,[r4,#0x1d]
        0x080030a6:    7fa0        ..      LDRB     r0,[r4,#0x1e]
        0x080030a8:    27bf        .'      MOVS     r7,#0xbf
        0x080030aa:    4038        8@      ANDS     r0,r0,r7
        0x080030ac:    77a0        .w      STRB     r0,[r4,#0x1e]
        0x080030ae:    7f20         .      LDRB     r0,[r4,#0x1c]
        0x080030b0:    218f        .!      MOVS     r1,#0x8f
        0x080030b2:    4001        .@      ANDS     r1,r1,r0
        0x080030b4:    3120         1      ADDS     r1,r1,#0x20
        0x080030b6:    7721        !w      STRB     r1,[r4,#0x1c]
        0x080030b8:    7f28        (.      LDRB     r0,[r5,#0x1c]
        0x080030ba:    4038        8@      ANDS     r0,r0,r7
        0x080030bc:    7728        (w      STRB     r0,[r5,#0x1c]
        0x080030be:    7921        !y      LDRB     r1,[r4,#4]
        0x080030c0:    20f8        .       MOVS     r0,#0xf8
        0x080030c2:    4001        .@      ANDS     r1,r1,r0
        0x080030c4:    7121        !q      STRB     r1,[r4,#4]
        0x080030c6:    7b21        !{      LDRB     r1,[r4,#0xc]
        0x080030c8:    4031        1@      ANDS     r1,r1,r6
        0x080030ca:    7321        !s      STRB     r1,[r4,#0xc]
        0x080030cc:    9902        ..      LDR      r1,[sp,#8]
        0x080030ce:    2901        .)      CMP      r1,#1
        0x080030d0:    d105        ..      BNE      0x80030de ; radar_deinit + 134
        0x080030d2:    7821        !x      LDRB     r1,[r4,#0]
        0x080030d4:    4001        .@      ANDS     r1,r1,r0
        0x080030d6:    7021        !p      STRB     r1,[r4,#0]
        0x080030d8:    7a20         z      LDRB     r0,[r4,#8]
        0x080030da:    4030        0@      ANDS     r0,r0,r6
        0x080030dc:    7220         r      STRB     r0,[r4,#8]
        0x080030de:    f7fffedf    ....    BL       pmu_rf_pwr_off ; 0x8002ea0
        0x080030e2:    7ba8        .{      LDRB     r0,[r5,#0xe]
        0x080030e4:    4038        8@      ANDS     r0,r0,r7
        0x080030e6:    73a8        .s      STRB     r0,[r5,#0xe]
        0x080030e8:    7be8        .{      LDRB     r0,[r5,#0xf]
        0x080030ea:    21f7        .!      MOVS     r1,#0xf7
        0x080030ec:    4008        .@      ANDS     r0,r0,r1
        0x080030ee:    73e8        .s      STRB     r0,[r5,#0xf]
        0x080030f0:    7c28        (|      LDRB     r0,[r5,#0x10]
        0x080030f2:    9a01        ..      LDR      r2,[sp,#4]
        0x080030f4:    4010        .@      ANDS     r0,r0,r2
        0x080030f6:    7428        (t      STRB     r0,[r5,#0x10]
        0x080030f8:    7c68        h|      LDRB     r0,[r5,#0x11]
        0x080030fa:    4008        .@      ANDS     r0,r0,r1
        0x080030fc:    7468        ht      STRB     r0,[r5,#0x11]
        0x080030fe:    7fe0        ..      LDRB     r0,[r4,#0x1f]
        0x08003100:    211f        .!      MOVS     r1,#0x1f
        0x08003102:    4001        .@      ANDS     r1,r1,r0
        0x08003104:    77e1        .w      STRB     r1,[r4,#0x1f]
        0x08003106:    7928        (y      LDRB     r0,[r5,#4]
        0x08003108:    21fd        .!      MOVS     r1,#0xfd
        0x0800310a:    4001        .@      ANDS     r1,r1,r0
        0x0800310c:    7129        )q      STRB     r1,[r5,#4]
        0x0800310e:    9802        ..      LDR      r0,[sp,#8]
        0x08003110:    f000fed0    ....    BL       rf_ldo_sdm_en_clear ; 0x8003eb4
        0x08003114:    7828        (x      LDRB     r0,[r5,#0]
        0x08003116:    4030        0@      ANDS     r0,r0,r6
        0x08003118:    7028        (p      STRB     r0,[r5,#0]
        0x0800311a:    78a8        .x      LDRB     r0,[r5,#2]
        0x0800311c:    4030        0@      ANDS     r0,r0,r6
        0x0800311e:    70a8        .p      STRB     r0,[r5,#2]
        0x08003120:    7928        (y      LDRB     r0,[r5,#4]
        0x08003122:    4030        0@      ANDS     r0,r0,r6
        0x08003124:    7128        (q      STRB     r0,[r5,#4]
        0x08003126:    b003        ..      ADD      sp,sp,#0xc
        0x08003128:    bdf0        ..      POP      {r4-r7,pc}
        0x0800312a:    46c0        .F      MOV      r8,r8
    $d.53
    __arm_cp.26_0
        0x0800312c:    40103020     0.@    DCD    1074802720
    __arm_cp.26_1
        0x08003130:    40103041    A0.@    DCD    1074802753
    __arm_cp.26_2
        0x08003134:    40103000    .0.@    DCD    1074802688
    $t.44
    radar_faston_time_set
        0x08003138:    21ff        .!      MOVS     r1,#0xff
        0x0800313a:    0409        ..      LSLS     r1,r1,#16
        0x0800313c:    4a03        .J      LDR      r2,[pc,#12] ; [0x800314c] = 0x40012060
        0x0800313e:    6813        .h      LDR      r3,[r2,#0]
        0x08003140:    438b        .C      BICS     r3,r3,r1
        0x08003142:    0400        ..      LSLS     r0,r0,#16
        0x08003144:    1818        ..      ADDS     r0,r3,r0
        0x08003146:    6010        .`      STR      r0,[r2,#0]
        0x08003148:    4770        pG      BX       lr
        0x0800314a:    46c0        .F      MOV      r8,r8
    $d.45
    __arm_cp.22_0
        0x0800314c:    40012060    ` .@    DCD    1073815648
    $t.0
    radar_filter_cfg
        0x08003150:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x08003152:    4604        .F      MOV      r4,r0
        0x08003154:    7800        .x      LDRB     r0,[r0,#0]
        0x08003156:    2501        .%      MOVS     r5,#1
        0x08003158:    2800        .(      CMP      r0,#0
        0x0800315a:    4628        (F      MOV      r0,r5
        0x0800315c:    d103        ..      BNE      0x8003166 ; radar_filter_cfg + 22
        0x0800315e:    f000fd65    ..e.    BL       radar_rx_ch_get ; 0x8003c2c
        0x08003162:    1e41        A.      SUBS     r1,r0,#1
        0x08003164:    4188        .A      SBCS     r0,r0,r1
        0x08003166:    4913        .I      LDR      r1,[pc,#76] ; [0x80031b4] = 0x40013000
        0x08003168:    680a        .h      LDR      r2,[r1,#0]
        0x0800316a:    230c        .#      MOVS     r3,#0xc
        0x0800316c:    4013        .@      ANDS     r3,r3,r2
        0x0800316e:    1818        ..      ADDS     r0,r3,r0
        0x08003170:    7862        bx      LDRB     r2,[r4,#1]
        0x08003172:    07d2        ..      LSLS     r2,r2,#31
        0x08003174:    0f92        ..      LSRS     r2,r2,#30
        0x08003176:    1880        ..      ADDS     r0,r0,r2
        0x08003178:    78a2        .x      LDRB     r2,[r4,#2]
        0x0800317a:    0112        ..      LSLS     r2,r2,#4
        0x0800317c:    1880        ..      ADDS     r0,r0,r2
        0x0800317e:    78e2        .x      LDRB     r2,[r4,#3]
        0x08003180:    0312        ..      LSLS     r2,r2,#12
        0x08003182:    1880        ..      ADDS     r0,r0,r2
        0x08003184:    88a2        ..      LDRH     r2,[r4,#4]
        0x08003186:    1e52        R.      SUBS     r2,r2,#1
        0x08003188:    0592        ..      LSLS     r2,r2,#22
        0x0800318a:    0892        ..      LSRS     r2,r2,#2
        0x0800318c:    1880        ..      ADDS     r0,r0,r2
        0x0800318e:    79a2        .y      LDRB     r2,[r4,#6]
        0x08003190:    07d2        ..      LSLS     r2,r2,#31
        0x08003192:    0852        R.      LSRS     r2,r2,#1
        0x08003194:    1880        ..      ADDS     r0,r0,r2
        0x08003196:    79e2        .y      LDRB     r2,[r4,#7]
        0x08003198:    07d2        ..      LSLS     r2,r2,#31
        0x0800319a:    4302        .C      ORRS     r2,r2,r0
        0x0800319c:    600a        .`      STR      r2,[r1,#0]
        0x0800319e:    04e8        ..      LSLS     r0,r5,#19
        0x080031a0:    690a        .i      LDR      r2,[r1,#0x10]
        0x080031a2:    4302        .C      ORRS     r2,r2,r0
        0x080031a4:    610a        .a      STR      r2,[r1,#0x10]
        0x080031a6:    bdb0        ..      POP      {r4,r5,r7,pc}
    radar_filter_chirp_size_get
        0x080031a8:    4802        .H      LDR      r0,[pc,#8] ; [0x80031b4] = 0x40013000
        0x080031aa:    6800        .h      LDR      r0,[r0,#0]
        0x080031ac:    0080        ..      LSLS     r0,r0,#2
        0x080031ae:    0d80        ..      LSRS     r0,r0,#22
        0x080031b0:    1c40        @.      ADDS     r0,r0,#1
        0x080031b2:    4770        pG      BX       lr
    $d.3
    __arm_cp.1_0
        0x080031b4:    40013000    .0.@    DCD    1073819648
    $t.10
    radar_filter_dma_cfg
        0x080031b8:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x080031ba:    4604        .F      MOV      r4,r0
        0x080031bc:    2001        .       MOVS     r0,#1
        0x080031be:    0485        ..      LSLS     r5,r0,#18
        0x080031c0:    78a0        .x      LDRB     r0,[r4,#2]
        0x080031c2:    2800        .(      CMP      r0,#0
        0x080031c4:    d104        ..      BNE      0x80031d0 ; radar_filter_dma_cfg + 24
        0x080031c6:    f000fd31    ..1.    BL       radar_rx_ch_get ; 0x8003c2c
        0x080031ca:    2800        .(      CMP      r0,#0
        0x080031cc:    d100        ..      BNE      0x80031d0 ; radar_filter_dma_cfg + 24
        0x080031ce:    4605        .F      MOV      r5,r0
        0x080031d0:    2007        .       MOVS     r0,#7
        0x080031d2:    0400        ..      LSLS     r0,r0,#16
        0x080031d4:    4906        .I      LDR      r1,[pc,#24] ; [0x80031f0] = 0x40013010
        0x080031d6:    680a        .h      LDR      r2,[r1,#0]
        0x080031d8:    4382        .C      BICS     r2,r2,r0
        0x080031da:    432a        *C      ORRS     r2,r2,r5
        0x080031dc:    7820         x      LDRB     r0,[r4,#0]
        0x080031de:    07c0        ..      LSLS     r0,r0,#31
        0x080031e0:    0bc0        ..      LSRS     r0,r0,#15
        0x080031e2:    4310        .C      ORRS     r0,r0,r2
        0x080031e4:    7862        bx      LDRB     r2,[r4,#1]
        0x080031e6:    07d2        ..      LSLS     r2,r2,#31
        0x080031e8:    0b92        ..      LSRS     r2,r2,#14
        0x080031ea:    4302        .C      ORRS     r2,r2,r0
        0x080031ec:    600a        .`      STR      r2,[r1,#0]
        0x080031ee:    bdb0        ..      POP      {r4,r5,r7,pc}
    $d.11
    __arm_cp.5_0
        0x080031f0:    40013010    .0.@    DCD    1073819664
    $t
    radar_fmcw_cfg
        0x080031f4:    b510        ..      PUSH     {r4,lr}
        0x080031f6:    b0ec        ..      SUB      sp,sp,#0x1b0
        0x080031f8:    206b        k       MOVS     r0,#0x6b
        0x080031fa:    0082        ..      LSLS     r2,r0,#2
        0x080031fc:    ac01        ..      ADD      r4,sp,#4
        0x080031fe:    4909        .I      LDR      r1,[pc,#36] ; [0x8003224] = 0x8004384
        0x08003200:    4620         F      MOV      r0,r4
        0x08003202:    f7fdf84d    ..M.    BL       __aeabi_memcpy4 ; 0x80002a0
        0x08003206:    2100        .!      MOVS     r1,#0
        0x08003208:    4620         F      MOV      r0,r4
        0x0800320a:    f7fffa6b    ..k.    BL       hal_radar_init ; 0x80026e4
        0x0800320e:    2800        .(      CMP      r0,#0
        0x08003210:    d002        ..      BEQ      0x8003218 ; radar_fmcw_cfg + 36
        0x08003212:    a005        ..      ADR      r0,{pc}+0x16 ; 0x8003228
        0x08003214:    f7fdf938    ..8.    BL       puts ; 0x8000488
        0x08003218:    2000        .       MOVS     r0,#0
        0x0800321a:    2140        @!      MOVS     r1,#0x40
        0x0800321c:    f000fbbe    ....    BL       radar_irq_enable ; 0x800399c
        0x08003220:    b06c        l.      ADD      sp,sp,#0x1b0
        0x08003222:    bd10        ..      POP      {r4,pc}
    $d
    __arm_cp.0_0
        0x08003224:    08004384    .C..    DCD    134235012
        0x08003228:    4f525245    ERRO    DCD    1330795077
        0x0800322c:    72203a52    R: r    DCD    1914714706
        0x08003230:    72616461    adar    DCD    1918985313
        0x08003234:    696e6920     ini    DCD    1768843552
        0x08003238:    61662074    t fa    DCD    1634082932
        0x0800323c:    0d216c69    il!.    DCD    220294249
        0x08003240:    00000000    ....    DCD    0
    $t.24
    radar_frame_config
        0x08003244:    b570        p.      PUSH     {r4-r6,lr}
        0x08003246:    4604        .F      MOV      r4,r0
        0x08003248:    6845        Eh      LDR      r5,[r0,#4]
        0x0800324a:    f000f849    ..I.    BL       radar_frame_interval_random_ctrl_flag_get ; 0x80032e0
        0x0800324e:    2801        .(      CMP      r0,#1
        0x08003250:    d101        ..      BNE      0x8003256 ; radar_frame_config + 18
        0x08003252:    2600        .&      MOVS     r6,#0
        0x08003254:    e002        ..      B        0x800325c ; radar_frame_config + 24
        0x08003256:    6820         h      LDR      r0,[r4,#0]
        0x08003258:    1e40        @.      SUBS     r0,r0,#1
        0x0800325a:    b286        ..      UXTH     r6,r0
        0x0800325c:    481f        .H      LDR      r0,[pc,#124] ; [0x80032dc] = 0x200019e4
        0x0800325e:    6801        .h      LDR      r1,[r0,#0]
        0x08003260:    2900        .)      CMP      r1,#0
        0x08003262:    d101        ..      BNE      0x8003268 ; radar_frame_config + 36
        0x08003264:    6861        ah      LDR      r1,[r4,#4]
        0x08003266:    6001        .`      STR      r1,[r0,#0]
        0x08003268:    220d        ."      MOVS     r2,#0xd
        0x0800326a:    2100        .!      MOVS     r1,#0
        0x0800326c:    4628        (F      MOV      r0,r5
        0x0800326e:    460b        .F      MOV      r3,r1
        0x08003270:    f7fdf84d    ..M.    BL       __aeabi_lmul ; 0x800030e
        0x08003274:    0609        ..      LSLS     r1,r1,#24
        0x08003276:    0a00        ..      LSRS     r0,r0,#8
        0x08003278:    1840        @.      ADDS     r0,r0,r1
        0x0800327a:    1d40        @.      ADDS     r0,r0,#5
        0x0800327c:    210a        .!      MOVS     r1,#0xa
        0x0800327e:    f7fdf999    ....    BL       __aeabi_uidiv ; 0x80005b4
        0x08003282:    0400        ..      LSLS     r0,r0,#16
        0x08003284:    1831        1.      ADDS     r1,r6,r0
        0x08003286:    4821        !H      LDR      r0,[pc,#132] ; [0x800330c] = 0x40012000
        0x08003288:    6001        .`      STR      r1,[r0,#0]
        0x0800328a:    7b21        !{      LDRB     r1,[r4,#0xc]
        0x0800328c:    2207        ."      MOVS     r2,#7
        0x0800328e:    400a        .@      ANDS     r2,r2,r1
        0x08003290:    7b61        a{      LDRB     r1,[r4,#0xd]
        0x08003292:    0749        I.      LSLS     r1,r1,#29
        0x08003294:    0e89        ..      LSRS     r1,r1,#26
        0x08003296:    1889        ..      ADDS     r1,r1,r2
        0x08003298:    7ba2        .{      LDRB     r2,[r4,#0xe]
        0x0800329a:    0752        R.      LSLS     r2,r2,#29
        0x0800329c:    0dd2        ..      LSRS     r2,r2,#23
        0x0800329e:    1851        Q.      ADDS     r1,r2,r1
        0x080032a0:    7be2        .{      LDRB     r2,[r4,#0xf]
        0x080032a2:    0752        R.      LSLS     r2,r2,#29
        0x080032a4:    0d12        ..      LSRS     r2,r2,#20
        0x080032a6:    1889        ..      ADDS     r1,r1,r2
        0x080032a8:    7c22        "|      LDRB     r2,[r4,#0x10]
        0x080032aa:    0752        R.      LSLS     r2,r2,#29
        0x080032ac:    0c52        R.      LSRS     r2,r2,#17
        0x080032ae:    1889        ..      ADDS     r1,r1,r2
        0x080032b0:    7c62        b|      LDRB     r2,[r4,#0x11]
        0x080032b2:    0752        R.      LSLS     r2,r2,#29
        0x080032b4:    0b92        ..      LSRS     r2,r2,#14
        0x080032b6:    1889        ..      ADDS     r1,r1,r2
        0x080032b8:    7ca2        .|      LDRB     r2,[r4,#0x12]
        0x080032ba:    0752        R.      LSLS     r2,r2,#29
        0x080032bc:    0ad2        ..      LSRS     r2,r2,#11
        0x080032be:    1889        ..      ADDS     r1,r1,r2
        0x080032c0:    7ce2        .|      LDRB     r2,[r4,#0x13]
        0x080032c2:    0752        R.      LSLS     r2,r2,#29
        0x080032c4:    0a12        ..      LSRS     r2,r2,#8
        0x080032c6:    430a        .C      ORRS     r2,r2,r1
        0x080032c8:    7d21        !}      LDRB     r1,[r4,#0x14]
        0x080032ca:    1e49        I.      SUBS     r1,r1,#1
        0x080032cc:    0689        ..      LSLS     r1,r1,#26
        0x080032ce:    0889        ..      LSRS     r1,r1,#2
        0x080032d0:    4311        .C      ORRS     r1,r1,r2
        0x080032d2:    6081        .`      STR      r1,[r0,#8]
        0x080032d4:    68a1        .h      LDR      r1,[r4,#8]
        0x080032d6:    60c1        .`      STR      r1,[r0,#0xc]
        0x080032d8:    bd70        p.      POP      {r4-r6,pc}
        0x080032da:    46c0        .F      MOV      r8,r8
    $d.25
    __arm_cp.12_0
        0x080032dc:    200019e4    ...     DCD    536877540
    $t.56
    radar_frame_interval_random_ctrl_flag_get
        0x080032e0:    4801        .H      LDR      r0,[pc,#4] ; [0x80032e8] = 0x20001998
        0x080032e2:    7800        .x      LDRB     r0,[r0,#0]
        0x080032e4:    4770        pG      BX       lr
        0x080032e6:    46c0        .F      MOV      r8,r8
    $d.57
    __arm_cp.28_0
        0x080032e8:    20001998    ...     DCD    536877464
    $t.54
    radar_frame_repeat_times_get
        0x080032ec:    4807        .H      LDR      r0,[pc,#28] ; [0x800330c] = 0x40012000
        0x080032ee:    6800        .h      LDR      r0,[r0,#0]
        0x080032f0:    b280        ..      UXTH     r0,r0
        0x080032f2:    1c40        @.      ADDS     r0,r0,#1
        0x080032f4:    4770        pG      BX       lr
        0x080032f6:    46c0        .F      MOV      r8,r8
    radar_frame_repeat_times_set
        0x080032f8:    4904        .I      LDR      r1,[pc,#16] ; [0x800330c] = 0x40012000
        0x080032fa:    680a        .h      LDR      r2,[r1,#0]
        0x080032fc:    4b04        .K      LDR      r3,[pc,#16] ; [0x8003310] = 0xffff0000
        0x080032fe:    4013        .@      ANDS     r3,r3,r2
        0x08003300:    1e40        @.      SUBS     r0,r0,#1
        0x08003302:    b280        ..      UXTH     r0,r0
        0x08003304:    1818        ..      ADDS     r0,r3,r0
        0x08003306:    6008        .`      STR      r0,[r1,#0]
        0x08003308:    4770        pG      BX       lr
        0x0800330a:    46c0        .F      MOV      r8,r8
    $d.53
    __arm_cp.26_0
        0x0800330c:    40012000    . .@    DCD    1073815552
    __arm_cp.26_1
        0x08003310:    ffff0000    ....    DCD    4294901760
    $t.38
    radar_frame_start
        0x08003314:    4807        .H      LDR      r0,[pc,#28] ; [0x8003334] = 0x40012004
        0x08003316:    6801        .h      LDR      r1,[r0,#0]
        0x08003318:    2205        ."      MOVS     r2,#5
        0x0800331a:    430a        .C      ORRS     r2,r2,r1
        0x0800331c:    6002        .`      STR      r2,[r0,#0]
        0x0800331e:    4770        pG      BX       lr
    radar_frame_trigger_mode_set
        0x08003320:    4904        .I      LDR      r1,[pc,#16] ; [0x8003334] = 0x40012004
        0x08003322:    680a        .h      LDR      r2,[r1,#0]
        0x08003324:    2302        .#      MOVS     r3,#2
        0x08003326:    439a        .C      BICS     r2,r2,r3
        0x08003328:    07c0        ..      LSLS     r0,r0,#31
        0x0800332a:    0f80        ..      LSRS     r0,r0,#30
        0x0800332c:    1810        ..      ADDS     r0,r2,r0
        0x0800332e:    6008        .`      STR      r0,[r1,#0]
        0x08003330:    4770        pG      BX       lr
        0x08003332:    46c0        .F      MOV      r8,r8
    $d.37
    __arm_cp.18_0
        0x08003334:    40012004    . .@    DCD    1073815556
    $t.66
    radar_init
        0x08003338:    b5f0        ..      PUSH     {r4-r7,lr}
        0x0800333a:    b08b        ..      SUB      sp,sp,#0x2c
        0x0800333c:    900a        ..      STR      r0,[sp,#0x28]
        0x0800333e:    f7fffdc9    ....    BL       pmu_version_id_get ; 0x8002ed4
        0x08003342:    4605        .F      MOV      r5,r0
        0x08003344:    2601        .&      MOVS     r6,#1
        0x08003346:    4630        0F      MOV      r0,r6
        0x08003348:    f000fe4a    ..J.    BL       sys_clk_sdm_inv_set ; 0x8003fe0
        0x0800334c:    f7fffdae    ....    BL       pmu_rf_pwr_on ; 0x8002eac
        0x08003350:    48b5        .H      LDR      r0,[pc,#724] ; [0x8003628] = 0x27ac40
        0x08003352:    f7fffd3b    ..;.    BL       pmu_clk_dcdc_set ; 0x8002dcc
        0x08003356:    0928        (.      LSRS     r0,r5,#4
        0x08003358:    0129        ).      LSLS     r1,r5,#4
        0x0800335a:    1808        ..      ADDS     r0,r1,r0
        0x0800335c:    b2c7        ..      UXTB     r7,r0
        0x0800335e:    f000fff3    ....    BL       $Ven$TT$L$$critical_section_start ; 0x8004348
        0x08003362:    48b2        .H      LDR      r0,[pc,#712] ; [0x800362c] = 0x40103450
        0x08003364:    2f03        ./      CMP      r7,#3
        0x08003366:    d805        ..      BHI      0x8003374 ; radar_init + 60
        0x08003368:    7800        .x      LDRB     r0,[r0,#0]
        0x0800336a:    9009        ..      STR      r0,[sp,#0x24]
        0x0800336c:    2007        .       MOVS     r0,#7
        0x0800336e:    f7fffda5    ....    BL       pmu_set_dig_vcore ; 0x8002ebc
        0x08003372:    e001        ..      B        0x8003378 ; radar_init + 64
        0x08003374:    2000        .       MOVS     r0,#0
        0x08003376:    9009        ..      STR      r0,[sp,#0x24]
        0x08003378:    4630        0F      MOV      r0,r6
        0x0800337a:    f7fdff03    ....    BL       delay_us ; 0x8001184
        0x0800337e:    4cac        .L      LDR      r4,[pc,#688] ; [0x8003630] = 0x40103020
        0x08003380:    7820         x      LDRB     r0,[r4,#0]
        0x08003382:    4330        0C      ORRS     r0,r0,r6
        0x08003384:    7020         p      STRB     r0,[r4,#0]
        0x08003386:    78a0        .x      LDRB     r0,[r4,#2]
        0x08003388:    4330        0C      ORRS     r0,r0,r6
        0x0800338a:    70a0        .p      STRB     r0,[r4,#2]
        0x0800338c:    7920         y      LDRB     r0,[r4,#4]
        0x0800338e:    9604        ..      STR      r6,[sp,#0x10]
        0x08003390:    4330        0C      ORRS     r0,r0,r6
        0x08003392:    7120         q      STRB     r0,[r4,#4]
        0x08003394:    2002        .       MOVS     r0,#2
        0x08003396:    4605        .F      MOV      r5,r0
        0x08003398:    f7fdfef4    ....    BL       delay_us ; 0x8001184
        0x0800339c:    2f03        ./      CMP      r7,#3
        0x0800339e:    d802        ..      BHI      0x80033a6 ; radar_init + 110
        0x080033a0:    48a2        .H      LDR      r0,[pc,#648] ; [0x800362c] = 0x40103450
        0x080033a2:    9909        ..      LDR      r1,[sp,#0x24]
        0x080033a4:    7001        .p      STRB     r1,[r0,#0]
        0x080033a6:    f000ffd5    ....    BL       $Ven$TT$L$$critical_section_end ; 0x8004354
        0x080033aa:    7ba0        .{      LDRB     r0,[r4,#0xe]
        0x080033ac:    2140        @!      MOVS     r1,#0x40
        0x080033ae:    9107        ..      STR      r1,[sp,#0x1c]
        0x080033b0:    4308        .C      ORRS     r0,r0,r1
        0x080033b2:    73a0        .s      STRB     r0,[r4,#0xe]
        0x080033b4:    7be0        .{      LDRB     r0,[r4,#0xf]
        0x080033b6:    2108        .!      MOVS     r1,#8
        0x080033b8:    4308        .C      ORRS     r0,r0,r1
        0x080033ba:    73e0        .s      STRB     r0,[r4,#0xf]
        0x080033bc:    7c20         |      LDRB     r0,[r4,#0x10]
        0x080033be:    2221        !"      MOVS     r2,#0x21
        0x080033c0:    9209        ..      STR      r2,[sp,#0x24]
        0x080033c2:    4310        .C      ORRS     r0,r0,r2
        0x080033c4:    7420         t      STRB     r0,[r4,#0x10]
        0x080033c6:    7c60        `|      LDRB     r0,[r4,#0x11]
        0x080033c8:    4308        .C      ORRS     r0,r0,r1
        0x080033ca:    7460        `t      STRB     r0,[r4,#0x11]
        0x080033cc:    4f99        .O      LDR      r7,[pc,#612] ; [0x8003634] = 0x40103000
        0x080033ce:    7ff8        ..      LDRB     r0,[r7,#0x1f]
        0x080033d0:    26e0        .&      MOVS     r6,#0xe0
        0x080033d2:    4330        0C      ORRS     r0,r0,r6
        0x080033d4:    77f8        .w      STRB     r0,[r7,#0x1f]
        0x080033d6:    7920         y      LDRB     r0,[r4,#4]
        0x080033d8:    9503        ..      STR      r5,[sp,#0xc]
        0x080033da:    4328        (C      ORRS     r0,r0,r5
        0x080033dc:    7120         q      STRB     r0,[r4,#4]
        0x080033de:    7ba0        .{      LDRB     r0,[r4,#0xe]
        0x080033e0:    2180        .!      MOVS     r1,#0x80
        0x080033e2:    9102        ..      STR      r1,[sp,#8]
        0x080033e4:    4308        .C      ORRS     r0,r0,r1
        0x080033e6:    73a0        .s      STRB     r0,[r4,#0xe]
        0x080033e8:    7be0        .{      LDRB     r0,[r4,#0xf]
        0x080033ea:    2510        .%      MOVS     r5,#0x10
        0x080033ec:    4328        (C      ORRS     r0,r0,r5
        0x080033ee:    73e0        .s      STRB     r0,[r4,#0xf]
        0x080033f0:    7c20         |      LDRB     r0,[r4,#0x10]
        0x080033f2:    2142        B!      MOVS     r1,#0x42
        0x080033f4:    4301        .C      ORRS     r1,r1,r0
        0x080033f6:    7421        !t      STRB     r1,[r4,#0x10]
        0x080033f8:    2005        .       MOVS     r0,#5
        0x080033fa:    9006        ..      STR      r0,[sp,#0x18]
        0x080033fc:    f7fdfec2    ....    BL       delay_us ; 0x8001184
        0x08003400:    7ba0        .{      LDRB     r0,[r4,#0xe]
        0x08003402:    217f        .!      MOVS     r1,#0x7f
        0x08003404:    9105        ..      STR      r1,[sp,#0x14]
        0x08003406:    4008        .@      ANDS     r0,r0,r1
        0x08003408:    73a0        .s      STRB     r0,[r4,#0xe]
        0x0800340a:    7be0        .{      LDRB     r0,[r4,#0xf]
        0x0800340c:    21ef        .!      MOVS     r1,#0xef
        0x0800340e:    9108        ..      STR      r1,[sp,#0x20]
        0x08003410:    4008        .@      ANDS     r0,r0,r1
        0x08003412:    73e0        .s      STRB     r0,[r4,#0xf]
        0x08003414:    7c20         |      LDRB     r0,[r4,#0x10]
        0x08003416:    21bd        .!      MOVS     r1,#0xbd
        0x08003418:    4001        .@      ANDS     r1,r1,r0
        0x0800341a:    7421        !t      STRB     r1,[r4,#0x10]
        0x0800341c:    7ae0        .z      LDRB     r0,[r4,#0xb]
        0x0800341e:    2144        D!      MOVS     r1,#0x44
        0x08003420:    4301        .C      ORRS     r1,r1,r0
        0x08003422:    72e1        .r      STRB     r1,[r4,#0xb]
        0x08003424:    7c60        `|      LDRB     r0,[r4,#0x11]
        0x08003426:    4328        (C      ORRS     r0,r0,r5
        0x08003428:    7460        `t      STRB     r0,[r4,#0x11]
        0x0800342a:    7f20         .      LDRB     r0,[r4,#0x1c]
        0x0800342c:    9909        ..      LDR      r1,[sp,#0x24]
        0x0800342e:    4308        .C      ORRS     r0,r0,r1
        0x08003430:    7720         w      STRB     r0,[r4,#0x1c]
        0x08003432:    7fa0        ..      LDRB     r0,[r4,#0x1e]
        0x08003434:    9a04        ..      LDR      r2,[sp,#0x10]
        0x08003436:    4310        .C      ORRS     r0,r0,r2
        0x08003438:    77a0        .w      STRB     r0,[r4,#0x1e]
        0x0800343a:    4d7f        .M      LDR      r5,[pc,#508] ; [0x8003638] = 0x40103040
        0x0800343c:    7868        hx      LDRB     r0,[r5,#1]
        0x0800343e:    9902        ..      LDR      r1,[sp,#8]
        0x08003440:    4308        .C      ORRS     r0,r0,r1
        0x08003442:    7068        hp      STRB     r0,[r5,#1]
        0x08003444:    78a8        .x      LDRB     r0,[r5,#2]
        0x08003446:    21fe        .!      MOVS     r1,#0xfe
        0x08003448:    9109        ..      STR      r1,[sp,#0x24]
        0x0800344a:    4008        .@      ANDS     r0,r0,r1
        0x0800344c:    70a8        .p      STRB     r0,[r5,#2]
        0x0800344e:    7f38        8.      LDRB     r0,[r7,#0x1c]
        0x08003450:    4310        .C      ORRS     r0,r0,r2
        0x08003452:    7738        8w      STRB     r0,[r7,#0x1c]
        0x08003454:    7f78        x.      LDRB     r0,[r7,#0x1d]
        0x08003456:    2120         !      MOVS     r1,#0x20
        0x08003458:    9102        ..      STR      r1,[sp,#8]
        0x0800345a:    4308        .C      ORRS     r0,r0,r1
        0x0800345c:    7778        xw      STRB     r0,[r7,#0x1d]
        0x0800345e:    7fb8        ..      LDRB     r0,[r7,#0x1e]
        0x08003460:    9907        ..      LDR      r1,[sp,#0x1c]
        0x08003462:    4308        .C      ORRS     r0,r0,r1
        0x08003464:    77b8        .w      STRB     r0,[r7,#0x1e]
        0x08003466:    7f38        8.      LDRB     r0,[r7,#0x1c]
        0x08003468:    218f        .!      MOVS     r1,#0x8f
        0x0800346a:    4001        .@      ANDS     r1,r1,r0
        0x0800346c:    7739        9w      STRB     r1,[r7,#0x1c]
        0x0800346e:    7fa0        ..      LDRB     r0,[r4,#0x1e]
        0x08003470:    9903        ..      LDR      r1,[sp,#0xc]
        0x08003472:    4308        .C      ORRS     r0,r0,r1
        0x08003474:    77a0        .w      STRB     r0,[r4,#0x1e]
        0x08003476:    79a8        .y      LDRB     r0,[r5,#6]
        0x08003478:    4308        .C      ORRS     r0,r0,r1
        0x0800347a:    71a8        .q      STRB     r0,[r5,#6]
        0x0800347c:    9806        ..      LDR      r0,[sp,#0x18]
        0x0800347e:    f7fdfe81    ....    BL       delay_us ; 0x8001184
        0x08003482:    7fa0        ..      LDRB     r0,[r4,#0x1e]
        0x08003484:    21fd        .!      MOVS     r1,#0xfd
        0x08003486:    4008        .@      ANDS     r0,r0,r1
        0x08003488:    77a0        .w      STRB     r0,[r4,#0x1e]
        0x0800348a:    79a8        .y      LDRB     r0,[r5,#6]
        0x0800348c:    9103        ..      STR      r1,[sp,#0xc]
        0x0800348e:    4008        .@      ANDS     r0,r0,r1
        0x08003490:    71a8        .q      STRB     r0,[r5,#6]
        0x08003492:    7b60        `{      LDRB     r0,[r4,#0xd]
        0x08003494:    2103        .!      MOVS     r1,#3
        0x08003496:    9101        ..      STR      r1,[sp,#4]
        0x08003498:    4008        .@      ANDS     r0,r0,r1
        0x0800349a:    300c        .0      ADDS     r0,r0,#0xc
        0x0800349c:    7360        `s      STRB     r0,[r4,#0xd]
        0x0800349e:    7ba0        .{      LDRB     r0,[r4,#0xe]
        0x080034a0:    21c0        .!      MOVS     r1,#0xc0
        0x080034a2:    4001        .@      ANDS     r1,r1,r0
        0x080034a4:    1d88        ..      ADDS     r0,r1,#6
        0x080034a6:    73a0        .s      STRB     r0,[r4,#0xe]
        0x080034a8:    7ca0        .|      LDRB     r0,[r4,#0x12]
        0x080034aa:    4030        0@      ANDS     r0,r0,r6
        0x080034ac:    301e        .0      ADDS     r0,r0,#0x1e
        0x080034ae:    74a0        .t      STRB     r0,[r4,#0x12]
        0x080034b0:    7ce0        .|      LDRB     r0,[r4,#0x13]
        0x080034b2:    4030        0@      ANDS     r0,r0,r6
        0x080034b4:    300e        .0      ADDS     r0,r0,#0xe
        0x080034b6:    74e0        .t      STRB     r0,[r4,#0x13]
        0x080034b8:    7d20         }      LDRB     r0,[r4,#0x14]
        0x080034ba:    4030        0@      ANDS     r0,r0,r6
        0x080034bc:    300f        .0      ADDS     r0,r0,#0xf
        0x080034be:    7520         u      STRB     r0,[r4,#0x14]
        0x080034c0:    7d60        `}      LDRB     r0,[r4,#0x15]
        0x080034c2:    4030        0@      ANDS     r0,r0,r6
        0x080034c4:    300e        .0      ADDS     r0,r0,#0xe
        0x080034c6:    7560        `u      STRB     r0,[r4,#0x15]
        0x080034c8:    7da0        .}      LDRB     r0,[r4,#0x16]
        0x080034ca:    4030        0@      ANDS     r0,r0,r6
        0x080034cc:    300b        .0      ADDS     r0,r0,#0xb
        0x080034ce:    75a0        .u      STRB     r0,[r4,#0x16]
        0x080034d0:    7de0        .}      LDRB     r0,[r4,#0x17]
        0x080034d2:    9604        ..      STR      r6,[sp,#0x10]
        0x080034d4:    4030        0@      ANDS     r0,r0,r6
        0x080034d6:    300e        .0      ADDS     r0,r0,#0xe
        0x080034d8:    75e0        .u      STRB     r0,[r4,#0x17]
        0x080034da:    7e20         ~      LDRB     r0,[r4,#0x18]
        0x080034dc:    2066        f       MOVS     r0,#0x66
        0x080034de:    7620         v      STRB     r0,[r4,#0x18]
        0x080034e0:    7e61        a~      LDRB     r1,[r4,#0x19]
        0x080034e2:    7660        `v      STRB     r0,[r4,#0x19]
        0x080034e4:    7ea0        .~      LDRB     r0,[r4,#0x1a]
        0x080034e6:    2016        .       MOVS     r0,#0x16
        0x080034e8:    76a0        .v      STRB     r0,[r4,#0x1a]
        0x080034ea:    7ee1        .~      LDRB     r1,[r4,#0x1b]
        0x080034ec:    76e0        .v      STRB     r0,[r4,#0x1b]
        0x080034ee:    7828        (x      LDRB     r0,[r5,#0]
        0x080034f0:    21fc        .!      MOVS     r1,#0xfc
        0x080034f2:    4001        .@      ANDS     r1,r1,r0
        0x080034f4:    1c48        H.      ADDS     r0,r1,#1
        0x080034f6:    7028        (p      STRB     r0,[r5,#0]
        0x080034f8:    9d06        ..      LDR      r5,[sp,#0x18]
        0x080034fa:    4628        (F      MOV      r0,r5
        0x080034fc:    f7fdfe42    ..B.    BL       delay_us ; 0x8001184
        0x08003500:    9e0a        ..      LDR      r6,[sp,#0x28]
        0x08003502:    7830        0x      LDRB     r0,[r6,#0]
        0x08003504:    f7fefbbe    ....    BL       fmcw_afc_freq_set ; 0x8001c84
        0x08003508:    494c        LI      LDR      r1,[pc,#304] ; [0x800363c] = 0x20001a4c
        0x0800350a:    7008        .p      STRB     r0,[r1,#0]
        0x0800350c:    7f20         .      LDRB     r0,[r4,#0x1c]
        0x0800350e:    9907        ..      LDR      r1,[sp,#0x1c]
        0x08003510:    4308        .C      ORRS     r0,r0,r1
        0x08003512:    7720         w      STRB     r0,[r4,#0x1c]
        0x08003514:    2032        2       MOVS     r0,#0x32
        0x08003516:    f7fdfe35    ..5.    BL       delay_us ; 0x8001184
        0x0800351a:    78b0        .x      LDRB     r0,[r6,#2]
        0x0800351c:    f000fce2    ....    BL       rf_ldo_sdm_en_set ; 0x8003ee4
        0x08003520:    4628        (F      MOV      r0,r5
        0x08003522:    f7fdfe2f    ../.    BL       delay_us ; 0x8001184
        0x08003526:    1cb5        ..      ADDS     r5,r6,#2
        0x08003528:    78b0        .x      LDRB     r0,[r6,#2]
        0x0800352a:    2801        .(      CMP      r0,#1
        0x0800352c:    d103        ..      BNE      0x8003536 ; radar_init + 510
        0x0800352e:    7cf8        .|      LDRB     r0,[r7,#0x13]
        0x08003530:    9905        ..      LDR      r1,[sp,#0x14]
        0x08003532:    4008        .@      ANDS     r0,r0,r1
        0x08003534:    74f8        .t      STRB     r0,[r7,#0x13]
        0x08003536:    7d38        8}      LDRB     r0,[r7,#0x14]
        0x08003538:    9908        ..      LDR      r1,[sp,#0x20]
        0x0800353a:    4008        .@      ANDS     r0,r0,r1
        0x0800353c:    7538        8u      STRB     r0,[r7,#0x14]
        0x0800353e:    7db8        .}      LDRB     r0,[r7,#0x16]
        0x08003540:    9909        ..      LDR      r1,[sp,#0x24]
        0x08003542:    4008        .@      ANDS     r0,r0,r1
        0x08003544:    75b8        .u      STRB     r0,[r7,#0x16]
        0x08003546:    4628        (F      MOV      r0,r5
        0x08003548:    f000fb88    ....    BL       radar_rx_pf_cfg ; 0x8003c5c
        0x0800354c:    7939        9y      LDRB     r1,[r7,#4]
        0x0800354e:    2017        .       MOVS     r0,#0x17
        0x08003550:    4301        .C      ORRS     r1,r1,r0
        0x08003552:    7139        9q      STRB     r1,[r7,#4]
        0x08003554:    7b39        9{      LDRB     r1,[r7,#0xc]
        0x08003556:    9a01        ..      LDR      r2,[sp,#4]
        0x08003558:    4311        .C      ORRS     r1,r1,r2
        0x0800355a:    7339        9s      STRB     r1,[r7,#0xc]
        0x0800355c:    7829        )x      LDRB     r1,[r5,#0]
        0x0800355e:    2901        .)      CMP      r1,#1
        0x08003560:    d105        ..      BNE      0x800356e ; radar_init + 566
        0x08003562:    7839        9x      LDRB     r1,[r7,#0]
        0x08003564:    4301        .C      ORRS     r1,r1,r0
        0x08003566:    7039        9p      STRB     r1,[r7,#0]
        0x08003568:    7a38        8z      LDRB     r0,[r7,#8]
        0x0800356a:    4310        .C      ORRS     r0,r0,r2
        0x0800356c:    7238        8r      STRB     r0,[r7,#8]
        0x0800356e:    7d78        x}      LDRB     r0,[r7,#0x15]
        0x08003570:    9902        ..      LDR      r1,[sp,#8]
        0x08003572:    4308        .C      ORRS     r0,r0,r1
        0x08003574:    7578        xu      STRB     r0,[r7,#0x15]
        0x08003576:    7db8        .}      LDRB     r0,[r7,#0x16]
        0x08003578:    21f1        .!      MOVS     r1,#0xf1
        0x0800357a:    4001        .@      ANDS     r1,r1,r0
        0x0800357c:    310a        .1      ADDS     r1,r1,#0xa
        0x0800357e:    75b9        .u      STRB     r1,[r7,#0x16]
        0x08003580:    980a        ..      LDR      r0,[sp,#0x28]
        0x08003582:    7840        @x      LDRB     r0,[r0,#1]
        0x08003584:    0041        A.      LSLS     r1,r0,#1
        0x08003586:    4a2e        .J      LDR      r2,[pc,#184] ; [0x8003640] = 0x800453c
        0x08003588:    5c53        S\      LDRB     r3,[r2,r1]
        0x0800358a:    251f        .%      MOVS     r5,#0x1f
        0x0800358c:    402b        +@      ANDS     r3,r3,r5
        0x0800358e:    7dfe        .}      LDRB     r6,[r7,#0x17]
        0x08003590:    9a04        ..      LDR      r2,[sp,#0x10]
        0x08003592:    4016        .@      ANDS     r6,r6,r2
        0x08003594:    199b        ..      ADDS     r3,r3,r6
        0x08003596:    75fb        .u      STRB     r3,[r7,#0x17]
        0x08003598:    4b2a        *K      LDR      r3,[pc,#168] ; [0x8003644] = 0x2000160c
        0x0800359a:    6018        .`      STR      r0,[r3,#0]
        0x0800359c:    48fc        .H      LDR      r0,[pc,#1008] ; [0x8003990] = 0x800453c
        0x0800359e:    1840        @.      ADDS     r0,r0,r1
        0x080035a0:    7840        @x      LDRB     r0,[r0,#1]
        0x080035a2:    4028        (@      ANDS     r0,r0,r5
        0x080035a4:    7e39        9~      LDRB     r1,[r7,#0x18]
        0x080035a6:    4011        .@      ANDS     r1,r1,r2
        0x080035a8:    1840        @.      ADDS     r0,r0,r1
        0x080035aa:    7638        8v      STRB     r0,[r7,#0x18]
        0x080035ac:    2505        .%      MOVS     r5,#5
        0x080035ae:    4628        (F      MOV      r0,r5
        0x080035b0:    f7fdfde8    ....    BL       delay_us ; 0x8001184
        0x080035b4:    7c78        x|      LDRB     r0,[r7,#0x11]
        0x080035b6:    9908        ..      LDR      r1,[sp,#0x20]
        0x080035b8:    4008        .@      ANDS     r0,r0,r1
        0x080035ba:    7478        xt      STRB     r0,[r7,#0x11]
        0x080035bc:    7838        8x      LDRB     r0,[r7,#0]
        0x080035be:    4008        .@      ANDS     r0,r0,r1
        0x080035c0:    7038        8p      STRB     r0,[r7,#0]
        0x080035c2:    7a38        8z      LDRB     r0,[r7,#8]
        0x080035c4:    9a03        ..      LDR      r2,[sp,#0xc]
        0x080035c6:    4010        .@      ANDS     r0,r0,r2
        0x080035c8:    7238        8r      STRB     r0,[r7,#8]
        0x080035ca:    7cf8        .|      LDRB     r0,[r7,#0x13]
        0x080035cc:    4008        .@      ANDS     r0,r0,r1
        0x080035ce:    74f8        .t      STRB     r0,[r7,#0x13]
        0x080035d0:    7938        8y      LDRB     r0,[r7,#4]
        0x080035d2:    4008        .@      ANDS     r0,r0,r1
        0x080035d4:    7138        8q      STRB     r0,[r7,#4]
        0x080035d6:    7b38        8{      LDRB     r0,[r7,#0xc]
        0x080035d8:    4010        .@      ANDS     r0,r0,r2
        0x080035da:    7338        8s      STRB     r0,[r7,#0xc]
        0x080035dc:    7d78        x}      LDRB     r0,[r7,#0x15]
        0x080035de:    21df        .!      MOVS     r1,#0xdf
        0x080035e0:    4001        .@      ANDS     r1,r1,r0
        0x080035e2:    7579        yu      STRB     r1,[r7,#0x15]
        0x080035e4:    4628        (F      MOV      r0,r5
        0x080035e6:    f7fdfdcd    ....    BL       delay_us ; 0x8001184
        0x080035ea:    7b38        8{      LDRB     r0,[r7,#0xc]
        0x080035ec:    21fb        .!      MOVS     r1,#0xfb
        0x080035ee:    4008        .@      ANDS     r0,r0,r1
        0x080035f0:    7338        8s      STRB     r0,[r7,#0xc]
        0x080035f2:    980a        ..      LDR      r0,[sp,#0x28]
        0x080035f4:    7880        .x      LDRB     r0,[r0,#2]
        0x080035f6:    2801        .(      CMP      r0,#1
        0x080035f8:    d102        ..      BNE      0x8003600 ; radar_init + 712
        0x080035fa:    7a3a        :z      LDRB     r2,[r7,#8]
        0x080035fc:    400a        .@      ANDS     r2,r2,r1
        0x080035fe:    723a        :r      STRB     r2,[r7,#8]
        0x08003600:    7d79        y}      LDRB     r1,[r7,#0x15]
        0x08003602:    22bf        ."      MOVS     r2,#0xbf
        0x08003604:    400a        .@      ANDS     r2,r2,r1
        0x08003606:    757a        zu      STRB     r2,[r7,#0x15]
        0x08003608:    4ade        .J      LDR      r2,[pc,#888] ; [0x8003984] = 0x40103040
        0x0800360a:    7951        Qy      LDRB     r1,[r2,#5]
        0x0800360c:    9b09        ..      LDR      r3,[sp,#0x24]
        0x0800360e:    4019        .@      ANDS     r1,r1,r3
        0x08003610:    7151        Qq      STRB     r1,[r2,#5]
        0x08003612:    7b21        !{      LDRB     r1,[r4,#0xc]
        0x08003614:    4019        .@      ANDS     r1,r1,r3
        0x08003616:    7321        !s      STRB     r1,[r4,#0xc]
        0x08003618:    7e79        y~      LDRB     r1,[r7,#0x19]
        0x0800361a:    9a05        ..      LDR      r2,[sp,#0x14]
        0x0800361c:    4011        .@      ANDS     r1,r1,r2
        0x0800361e:    7679        yv      STRB     r1,[r7,#0x19]
        0x08003620:    49dd        .I      LDR      r1,[pc,#884] ; [0x8003998] = 0x200019ec
        0x08003622:    7008        .p      STRB     r0,[r1,#0]
        0x08003624:    b00b        ..      ADD      sp,sp,#0x2c
        0x08003626:    bdf0        ..      POP      {r4-r7,pc}
    $d.67
    __arm_cp.33_0
        0x08003628:    0027ac40    @.'.    DCD    2600000
    __arm_cp.33_1
        0x0800362c:    40103450    P4.@    DCD    1074803792
    __arm_cp.33_2
        0x08003630:    40103020     0.@    DCD    1074802720
    __arm_cp.33_3
        0x08003634:    40103000    .0.@    DCD    1074802688
    __arm_cp.33_4
        0x08003638:    40103040    @0.@    DCD    1074802752
    __arm_cp.33_5
        0x0800363c:    20001a4c    L..     DCD    536877644
    __arm_cp.33_6
        0x08003640:    0800453c    <E..    DCD    134235452
    __arm_cp.33_7
        0x08003644:    2000160c    ...     DCD    536876556
    $t.74
    radar_init_afc
        0x08003648:    b5f0        ..      PUSH     {r4-r7,lr}
        0x0800364a:    b089        ..      SUB      sp,sp,#0x24
        0x0800364c:    4604        .F      MOV      r4,r0
        0x0800364e:    f7fffc41    ..A.    BL       pmu_version_id_get ; 0x8002ed4
        0x08003652:    4606        .F      MOV      r6,r0
        0x08003654:    2001        .       MOVS     r0,#1
        0x08003656:    9008        ..      STR      r0,[sp,#0x20]
        0x08003658:    f000fcc2    ....    BL       sys_clk_sdm_inv_set ; 0x8003fe0
        0x0800365c:    f7fffc26    ..&.    BL       pmu_rf_pwr_on ; 0x8002eac
        0x08003660:    48c5        .H      LDR      r0,[pc,#788] ; [0x8003978] = 0x27ac40
        0x08003662:    f7fffbb3    ....    BL       pmu_clk_dcdc_set ; 0x8002dcc
        0x08003666:    0930        0.      LSRS     r0,r6,#4
        0x08003668:    0131        1.      LSLS     r1,r6,#4
        0x0800366a:    1808        ..      ADDS     r0,r1,r0
        0x0800366c:    b2c5        ..      UXTB     r5,r0
        0x0800366e:    f000fe6b    ..k.    BL       $Ven$TT$L$$critical_section_start ; 0x8004348
        0x08003672:    48c2        .H      LDR      r0,[pc,#776] ; [0x800397c] = 0x40103450
        0x08003674:    2d03        .-      CMP      r5,#3
        0x08003676:    9406        ..      STR      r4,[sp,#0x18]
        0x08003678:    d804        ..      BHI      0x8003684 ; radar_init_afc + 60
        0x0800367a:    7804        .x      LDRB     r4,[r0,#0]
        0x0800367c:    2007        .       MOVS     r0,#7
        0x0800367e:    f7fffc1d    ....    BL       pmu_set_dig_vcore ; 0x8002ebc
        0x08003682:    e000        ..      B        0x8003686 ; radar_init_afc + 62
        0x08003684:    2400        .$      MOVS     r4,#0
        0x08003686:    9e08        ..      LDR      r6,[sp,#0x20]
        0x08003688:    4630        0F      MOV      r0,r6
        0x0800368a:    f7fdfd7b    ..{.    BL       delay_us ; 0x8001184
        0x0800368e:    4fbc        .O      LDR      r7,[pc,#752] ; [0x8003980] = 0x40103020
        0x08003690:    7838        8x      LDRB     r0,[r7,#0]
        0x08003692:    4330        0C      ORRS     r0,r0,r6
        0x08003694:    7038        8p      STRB     r0,[r7,#0]
        0x08003696:    78b8        .x      LDRB     r0,[r7,#2]
        0x08003698:    4330        0C      ORRS     r0,r0,r6
        0x0800369a:    70b8        .p      STRB     r0,[r7,#2]
        0x0800369c:    7938        8y      LDRB     r0,[r7,#4]
        0x0800369e:    4330        0C      ORRS     r0,r0,r6
        0x080036a0:    7138        8q      STRB     r0,[r7,#4]
        0x080036a2:    2602        .&      MOVS     r6,#2
        0x080036a4:    4630        0F      MOV      r0,r6
        0x080036a6:    f7fdfd6d    ..m.    BL       delay_us ; 0x8001184
        0x080036aa:    f7fffbc1    ....    BL       pmu_mode_get ; 0x8002e30
        0x080036ae:    2800        .(      CMP      r0,#0
        0x080036b0:    4ab2        .J      LDR      r2,[pc,#712] ; [0x800397c] = 0x40103450
        0x080036b2:    d103        ..      BNE      0x80036bc ; radar_init_afc + 116
        0x080036b4:    79d0        .y      LDRB     r0,[r2,#7]
        0x080036b6:    2120         !      MOVS     r1,#0x20
        0x080036b8:    4301        .C      ORRS     r1,r1,r0
        0x080036ba:    71d1        .q      STRB     r1,[r2,#7]
        0x080036bc:    2d03        .-      CMP      r5,#3
        0x080036be:    d800        ..      BHI      0x80036c2 ; radar_init_afc + 122
        0x080036c0:    7014        .p      STRB     r4,[r2,#0]
        0x080036c2:    f000fe47    ..G.    BL       $Ven$TT$L$$critical_section_end ; 0x8004354
        0x080036c6:    7bb9        .{      LDRB     r1,[r7,#0xe]
        0x080036c8:    2080        .       MOVS     r0,#0x80
        0x080036ca:    4301        .C      ORRS     r1,r1,r0
        0x080036cc:    73b9        .s      STRB     r1,[r7,#0xe]
        0x080036ce:    7bfa        .{      LDRB     r2,[r7,#0xf]
        0x080036d0:    2110        .!      MOVS     r1,#0x10
        0x080036d2:    430a        .C      ORRS     r2,r2,r1
        0x080036d4:    73fa        .s      STRB     r2,[r7,#0xf]
        0x080036d6:    7c3a        :|      LDRB     r2,[r7,#0x10]
        0x080036d8:    2342        B#      MOVS     r3,#0x42
        0x080036da:    4313        .C      ORRS     r3,r3,r2
        0x080036dc:    743b        ;t      STRB     r3,[r7,#0x10]
        0x080036de:    7fba        ..      LDRB     r2,[r7,#0x1e]
        0x080036e0:    4332        2C      ORRS     r2,r2,r6
        0x080036e2:    77ba        .w      STRB     r2,[r7,#0x1e]
        0x080036e4:    4ba7        .K      LDR      r3,[pc,#668] ; [0x8003984] = 0x40103040
        0x080036e6:    799a        .y      LDRB     r2,[r3,#6]
        0x080036e8:    4332        2C      ORRS     r2,r2,r6
        0x080036ea:    719a        .q      STRB     r2,[r3,#6]
        0x080036ec:    7bba        .{      LDRB     r2,[r7,#0xe]
        0x080036ee:    2340        @#      MOVS     r3,#0x40
        0x080036f0:    9304        ..      STR      r3,[sp,#0x10]
        0x080036f2:    431a        .C      ORRS     r2,r2,r3
        0x080036f4:    73ba        .s      STRB     r2,[r7,#0xe]
        0x080036f6:    7bfa        .{      LDRB     r2,[r7,#0xf]
        0x080036f8:    2308        .#      MOVS     r3,#8
        0x080036fa:    431a        .C      ORRS     r2,r2,r3
        0x080036fc:    73fa        .s      STRB     r2,[r7,#0xf]
        0x080036fe:    7c3c        <|      LDRB     r4,[r7,#0x10]
        0x08003700:    2221        !"      MOVS     r2,#0x21
        0x08003702:    4314        .C      ORRS     r4,r4,r2
        0x08003704:    743c        <t      STRB     r4,[r7,#0x10]
        0x08003706:    7c7c        ||      LDRB     r4,[r7,#0x11]
        0x08003708:    431c        .C      ORRS     r4,r4,r3
        0x0800370a:    747c        |t      STRB     r4,[r7,#0x11]
        0x0800370c:    4c9e        .L      LDR      r4,[pc,#632] ; [0x8003988] = 0x40103000
        0x0800370e:    7fe3        ..      LDRB     r3,[r4,#0x1f]
        0x08003710:    25e0        .%      MOVS     r5,#0xe0
        0x08003712:    432b        +C      ORRS     r3,r3,r5
        0x08003714:    77e3        .w      STRB     r3,[r4,#0x1f]
        0x08003716:    793b        ;y      LDRB     r3,[r7,#4]
        0x08003718:    4333        3C      ORRS     r3,r3,r6
        0x0800371a:    713b        ;q      STRB     r3,[r7,#4]
        0x0800371c:    7afb        .z      LDRB     r3,[r7,#0xb]
        0x0800371e:    2644        D&      MOVS     r6,#0x44
        0x08003720:    431e        .C      ORRS     r6,r6,r3
        0x08003722:    72fe        .r      STRB     r6,[r7,#0xb]
        0x08003724:    7c7b        {|      LDRB     r3,[r7,#0x11]
        0x08003726:    430b        .C      ORRS     r3,r3,r1
        0x08003728:    747b        {t      STRB     r3,[r7,#0x11]
        0x0800372a:    7f39        9.      LDRB     r1,[r7,#0x1c]
        0x0800372c:    4311        .C      ORRS     r1,r1,r2
        0x0800372e:    7739        9w      STRB     r1,[r7,#0x1c]
        0x08003730:    7fb9        ..      LDRB     r1,[r7,#0x1e]
        0x08003732:    9a08        ..      LDR      r2,[sp,#0x20]
        0x08003734:    4311        .C      ORRS     r1,r1,r2
        0x08003736:    4613        .F      MOV      r3,r2
        0x08003738:    77b9        .w      STRB     r1,[r7,#0x1e]
        0x0800373a:    4a92        .J      LDR      r2,[pc,#584] ; [0x8003984] = 0x40103040
        0x0800373c:    7851        Qx      LDRB     r1,[r2,#1]
        0x0800373e:    4301        .C      ORRS     r1,r1,r0
        0x08003740:    7051        Qp      STRB     r1,[r2,#1]
        0x08003742:    7890        .x      LDRB     r0,[r2,#2]
        0x08003744:    21fe        .!      MOVS     r1,#0xfe
        0x08003746:    9107        ..      STR      r1,[sp,#0x1c]
        0x08003748:    4008        .@      ANDS     r0,r0,r1
        0x0800374a:    7090        .p      STRB     r0,[r2,#2]
        0x0800374c:    7f20         .      LDRB     r0,[r4,#0x1c]
        0x0800374e:    4318        .C      ORRS     r0,r0,r3
        0x08003750:    7720         w      STRB     r0,[r4,#0x1c]
        0x08003752:    7f60        `.      LDRB     r0,[r4,#0x1d]
        0x08003754:    2120         !      MOVS     r1,#0x20
        0x08003756:    4301        .C      ORRS     r1,r1,r0
        0x08003758:    7761        aw      STRB     r1,[r4,#0x1d]
        0x0800375a:    7fa0        ..      LDRB     r0,[r4,#0x1e]
        0x0800375c:    9e04        ..      LDR      r6,[sp,#0x10]
        0x0800375e:    4330        0C      ORRS     r0,r0,r6
        0x08003760:    77a0        .w      STRB     r0,[r4,#0x1e]
        0x08003762:    7f20         .      LDRB     r0,[r4,#0x1c]
        0x08003764:    218f        .!      MOVS     r1,#0x8f
        0x08003766:    9105        ..      STR      r1,[sp,#0x14]
        0x08003768:    4008        .@      ANDS     r0,r0,r1
        0x0800376a:    7720         w      STRB     r0,[r4,#0x1c]
        0x0800376c:    7b78        x{      LDRB     r0,[r7,#0xd]
        0x0800376e:    2103        .!      MOVS     r1,#3
        0x08003770:    4001        .@      ANDS     r1,r1,r0
        0x08003772:    310c        .1      ADDS     r1,r1,#0xc
        0x08003774:    7379        ys      STRB     r1,[r7,#0xd]
        0x08003776:    7bb8        .{      LDRB     r0,[r7,#0xe]
        0x08003778:    21c0        .!      MOVS     r1,#0xc0
        0x0800377a:    4001        .@      ANDS     r1,r1,r0
        0x0800377c:    1d88        ..      ADDS     r0,r1,#6
        0x0800377e:    73b8        .s      STRB     r0,[r7,#0xe]
        0x08003780:    7cb8        .|      LDRB     r0,[r7,#0x12]
        0x08003782:    9502        ..      STR      r5,[sp,#8]
        0x08003784:    4028        (@      ANDS     r0,r0,r5
        0x08003786:    301e        .0      ADDS     r0,r0,#0x1e
        0x08003788:    74b8        .t      STRB     r0,[r7,#0x12]
        0x0800378a:    7cf8        .|      LDRB     r0,[r7,#0x13]
        0x0800378c:    4028        (@      ANDS     r0,r0,r5
        0x0800378e:    300e        .0      ADDS     r0,r0,#0xe
        0x08003790:    74f8        .t      STRB     r0,[r7,#0x13]
        0x08003792:    7d38        8}      LDRB     r0,[r7,#0x14]
        0x08003794:    4028        (@      ANDS     r0,r0,r5
        0x08003796:    300f        .0      ADDS     r0,r0,#0xf
        0x08003798:    7538        8u      STRB     r0,[r7,#0x14]
        0x0800379a:    7d78        x}      LDRB     r0,[r7,#0x15]
        0x0800379c:    4028        (@      ANDS     r0,r0,r5
        0x0800379e:    300e        .0      ADDS     r0,r0,#0xe
        0x080037a0:    7578        xu      STRB     r0,[r7,#0x15]
        0x080037a2:    7db8        .}      LDRB     r0,[r7,#0x16]
        0x080037a4:    4028        (@      ANDS     r0,r0,r5
        0x080037a6:    300b        .0      ADDS     r0,r0,#0xb
        0x080037a8:    75b8        .u      STRB     r0,[r7,#0x16]
        0x080037aa:    7df8        .}      LDRB     r0,[r7,#0x17]
        0x080037ac:    4028        (@      ANDS     r0,r0,r5
        0x080037ae:    300e        .0      ADDS     r0,r0,#0xe
        0x080037b0:    75f8        .u      STRB     r0,[r7,#0x17]
        0x080037b2:    7e38        8~      LDRB     r0,[r7,#0x18]
        0x080037b4:    2066        f       MOVS     r0,#0x66
        0x080037b6:    7638        8v      STRB     r0,[r7,#0x18]
        0x080037b8:    7e79        y~      LDRB     r1,[r7,#0x19]
        0x080037ba:    7678        xv      STRB     r0,[r7,#0x19]
        0x080037bc:    7eb8        .~      LDRB     r0,[r7,#0x1a]
        0x080037be:    2016        .       MOVS     r0,#0x16
        0x080037c0:    76b8        .v      STRB     r0,[r7,#0x1a]
        0x080037c2:    7ef9        .~      LDRB     r1,[r7,#0x1b]
        0x080037c4:    76f8        .v      STRB     r0,[r7,#0x1b]
        0x080037c6:    7810        .x      LDRB     r0,[r2,#0]
        0x080037c8:    21fc        .!      MOVS     r1,#0xfc
        0x080037ca:    4001        .@      ANDS     r1,r1,r0
        0x080037cc:    1c48        H.      ADDS     r0,r1,#1
        0x080037ce:    7010        .p      STRB     r0,[r2,#0]
        0x080037d0:    2005        .       MOVS     r0,#5
        0x080037d2:    f7fdfcd7    ....    BL       delay_us ; 0x8001184
        0x080037d6:    9906        ..      LDR      r1,[sp,#0x18]
        0x080037d8:    7808        .x      LDRB     r0,[r1,#0]
        0x080037da:    460c        .F      MOV      r4,r1
        0x080037dc:    f7fefa52    ..R.    BL       fmcw_afc_freq_set ; 0x8001c84
        0x080037e0:    496a        jI      LDR      r1,[pc,#424] ; [0x800398c] = 0x20001a4c
        0x080037e2:    7008        .p      STRB     r0,[r1,#0]
        0x080037e4:    7f38        8.      LDRB     r0,[r7,#0x1c]
        0x080037e6:    4330        0C      ORRS     r0,r0,r6
        0x080037e8:    7738        8w      STRB     r0,[r7,#0x1c]
        0x080037ea:    1ca0        ..      ADDS     r0,r4,#2
        0x080037ec:    9004        ..      STR      r0,[sp,#0x10]
        0x080037ee:    f000fa35    ..5.    BL       radar_rx_pf_cfg ; 0x8003c5c
        0x080037f2:    4d65        eM      LDR      r5,[pc,#404] ; [0x8003988] = 0x40103000
        0x080037f4:    7da8        .}      LDRB     r0,[r5,#0x16]
        0x080037f6:    21f1        .!      MOVS     r1,#0xf1
        0x080037f8:    4001        .@      ANDS     r1,r1,r0
        0x080037fa:    310a        .1      ADDS     r1,r1,#0xa
        0x080037fc:    75a9        .u      STRB     r1,[r5,#0x16]
        0x080037fe:    7860        `x      LDRB     r0,[r4,#1]
        0x08003800:    0044        D.      LSLS     r4,r0,#1
        0x08003802:    4963        cI      LDR      r1,[pc,#396] ; [0x8003990] = 0x800453c
        0x08003804:    5d0b        .]      LDRB     r3,[r1,r4]
        0x08003806:    211f        .!      MOVS     r1,#0x1f
        0x08003808:    400b        .@      ANDS     r3,r3,r1
        0x0800380a:    7dee        .}      LDRB     r6,[r5,#0x17]
        0x0800380c:    9a02        ..      LDR      r2,[sp,#8]
        0x0800380e:    4016        .@      ANDS     r6,r6,r2
        0x08003810:    199b        ..      ADDS     r3,r3,r6
        0x08003812:    75eb        .u      STRB     r3,[r5,#0x17]
        0x08003814:    4b5f        _K      LDR      r3,[pc,#380] ; [0x8003994] = 0x2000160c
        0x08003816:    6018        .`      STR      r0,[r3,#0]
        0x08003818:    485d        ]H      LDR      r0,[pc,#372] ; [0x8003990] = 0x800453c
        0x0800381a:    1900        ..      ADDS     r0,r0,r4
        0x0800381c:    7840        @x      LDRB     r0,[r0,#1]
        0x0800381e:    9103        ..      STR      r1,[sp,#0xc]
        0x08003820:    4008        .@      ANDS     r0,r0,r1
        0x08003822:    7e29        )~      LDRB     r1,[r5,#0x18]
        0x08003824:    4011        .@      ANDS     r1,r1,r2
        0x08003826:    1840        @.      ADDS     r0,r0,r1
        0x08003828:    7628        (v      STRB     r0,[r5,#0x18]
        0x0800382a:    9808        ..      LDR      r0,[sp,#0x20]
        0x0800382c:    f7fdfcaa    ....    BL       delay_us ; 0x8001184
        0x08003830:    7bb9        .{      LDRB     r1,[r7,#0xe]
        0x08003832:    207f        .       MOVS     r0,#0x7f
        0x08003834:    4001        .@      ANDS     r1,r1,r0
        0x08003836:    73b9        .s      STRB     r1,[r7,#0xe]
        0x08003838:    7bfa        .{      LDRB     r2,[r7,#0xf]
        0x0800383a:    21ef        .!      MOVS     r1,#0xef
        0x0800383c:    400a        .@      ANDS     r2,r2,r1
        0x0800383e:    73fa        .s      STRB     r2,[r7,#0xf]
        0x08003840:    7c3a        :|      LDRB     r2,[r7,#0x10]
        0x08003842:    23bd        .#      MOVS     r3,#0xbd
        0x08003844:    4013        .@      ANDS     r3,r3,r2
        0x08003846:    743b        ;t      STRB     r3,[r7,#0x10]
        0x08003848:    7fba        ..      LDRB     r2,[r7,#0x1e]
        0x0800384a:    26fd        .&      MOVS     r6,#0xfd
        0x0800384c:    4032        2@      ANDS     r2,r2,r6
        0x0800384e:    77ba        .w      STRB     r2,[r7,#0x1e]
        0x08003850:    4b4c        LK      LDR      r3,[pc,#304] ; [0x8003984] = 0x40103040
        0x08003852:    799a        .y      LDRB     r2,[r3,#6]
        0x08003854:    4032        2@      ANDS     r2,r2,r6
        0x08003856:    719a        .q      STRB     r2,[r3,#6]
        0x08003858:    9a06        ..      LDR      r2,[sp,#0x18]
        0x0800385a:    7893        .x      LDRB     r3,[r2,#2]
        0x0800385c:    2b01        .+      CMP      r3,#1
        0x0800385e:    d102        ..      BNE      0x8003866 ; radar_init_afc + 542
        0x08003860:    7cea        .|      LDRB     r2,[r5,#0x13]
        0x08003862:    4002        .@      ANDS     r2,r2,r0
        0x08003864:    74ea        .t      STRB     r2,[r5,#0x13]
        0x08003866:    7d2a        *}      LDRB     r2,[r5,#0x14]
        0x08003868:    400a        .@      ANDS     r2,r2,r1
        0x0800386a:    752a        *u      STRB     r2,[r5,#0x14]
        0x0800386c:    7daa        .}      LDRB     r2,[r5,#0x16]
        0x0800386e:    9c07        ..      LDR      r4,[sp,#0x1c]
        0x08003870:    4022        "@      ANDS     r2,r2,r4
        0x08003872:    462c        ,F      MOV      r4,r5
        0x08003874:    75aa        .u      STRB     r2,[r5,#0x16]
        0x08003876:    7c6a        j|      LDRB     r2,[r5,#0x11]
        0x08003878:    400a        .@      ANDS     r2,r2,r1
        0x0800387a:    746a        jt      STRB     r2,[r5,#0x11]
        0x0800387c:    782a        *x      LDRB     r2,[r5,#0]
        0x0800387e:    400a        .@      ANDS     r2,r2,r1
        0x08003880:    702a        *p      STRB     r2,[r5,#0]
        0x08003882:    7a2a        *z      LDRB     r2,[r5,#8]
        0x08003884:    4032        2@      ANDS     r2,r2,r6
        0x08003886:    722a        *r      STRB     r2,[r5,#8]
        0x08003888:    7cea        .|      LDRB     r2,[r5,#0x13]
        0x0800388a:    400a        .@      ANDS     r2,r2,r1
        0x0800388c:    74ea        .t      STRB     r2,[r5,#0x13]
        0x0800388e:    792a        *y      LDRB     r2,[r5,#4]
        0x08003890:    400a        .@      ANDS     r2,r2,r1
        0x08003892:    712a        *q      STRB     r2,[r5,#4]
        0x08003894:    7b2a        *{      LDRB     r2,[r5,#0xc]
        0x08003896:    4032        2@      ANDS     r2,r2,r6
        0x08003898:    732a        *s      STRB     r2,[r5,#0xc]
        0x0800389a:    7d6d        m}      LDRB     r5,[r5,#0x15]
        0x0800389c:    22df        ."      MOVS     r2,#0xdf
        0x0800389e:    9206        ..      STR      r2,[sp,#0x18]
        0x080038a0:    4015        .@      ANDS     r5,r5,r2
        0x080038a2:    7565        eu      STRB     r5,[r4,#0x15]
        0x080038a4:    9608        ..      STR      r6,[sp,#0x20]
        0x080038a6:    7b26        &{      LDRB     r6,[r4,#0xc]
        0x080038a8:    25fb        .%      MOVS     r5,#0xfb
        0x080038aa:    402e        .@      ANDS     r6,r6,r5
        0x080038ac:    7326        &s      STRB     r6,[r4,#0xc]
        0x080038ae:    2b01        .+      CMP      r3,#1
        0x080038b0:    d102        ..      BNE      0x80038b8 ; radar_init_afc + 624
        0x080038b2:    7a23        #z      LDRB     r3,[r4,#8]
        0x080038b4:    402b        +@      ANDS     r3,r3,r5
        0x080038b6:    7223        #r      STRB     r3,[r4,#8]
        0x080038b8:    7d63        c}      LDRB     r3,[r4,#0x15]
        0x080038ba:    22bf        ."      MOVS     r2,#0xbf
        0x080038bc:    9201        ..      STR      r2,[sp,#4]
        0x080038be:    4013        .@      ANDS     r3,r3,r2
        0x080038c0:    7563        cu      STRB     r3,[r4,#0x15]
        0x080038c2:    4a30        0J      LDR      r2,[pc,#192] ; [0x8003984] = 0x40103040
        0x080038c4:    7953        Sy      LDRB     r3,[r2,#5]
        0x080038c6:    4626        &F      MOV      r6,r4
        0x080038c8:    9c07        ..      LDR      r4,[sp,#0x1c]
        0x080038ca:    4023        #@      ANDS     r3,r3,r4
        0x080038cc:    7153        Sq      STRB     r3,[r2,#5]
        0x080038ce:    7b3b        ;{      LDRB     r3,[r7,#0xc]
        0x080038d0:    4023        #@      ANDS     r3,r3,r4
        0x080038d2:    733b        ;s      STRB     r3,[r7,#0xc]
        0x080038d4:    7e73        s~      LDRB     r3,[r6,#0x19]
        0x080038d6:    4003        .@      ANDS     r3,r3,r0
        0x080038d8:    7673        sv      STRB     r3,[r6,#0x19]
        0x080038da:    7afb        .z      LDRB     r3,[r7,#0xb]
        0x080038dc:    25bb        .%      MOVS     r5,#0xbb
        0x080038de:    401d        .@      ANDS     r5,r5,r3
        0x080038e0:    72fd        .r      STRB     r5,[r7,#0xb]
        0x080038e2:    7c7b        {|      LDRB     r3,[r7,#0x11]
        0x080038e4:    400b        .@      ANDS     r3,r3,r1
        0x080038e6:    747b        {t      STRB     r3,[r7,#0x11]
        0x080038e8:    7f39        9.      LDRB     r1,[r7,#0x1c]
        0x080038ea:    23de        .#      MOVS     r3,#0xde
        0x080038ec:    9302        ..      STR      r3,[sp,#8]
        0x080038ee:    4019        .@      ANDS     r1,r1,r3
        0x080038f0:    7739        9w      STRB     r1,[r7,#0x1c]
        0x080038f2:    7fb9        ..      LDRB     r1,[r7,#0x1e]
        0x080038f4:    4021        !@      ANDS     r1,r1,r4
        0x080038f6:    77b9        .w      STRB     r1,[r7,#0x1e]
        0x080038f8:    7851        Qx      LDRB     r1,[r2,#1]
        0x080038fa:    4001        .@      ANDS     r1,r1,r0
        0x080038fc:    7051        Qp      STRB     r1,[r2,#1]
        0x080038fe:    7890        .x      LDRB     r0,[r2,#2]
        0x08003900:    4020         @      ANDS     r0,r0,r4
        0x08003902:    7090        .p      STRB     r0,[r2,#2]
        0x08003904:    7f30        0.      LDRB     r0,[r6,#0x1c]
        0x08003906:    4020         @      ANDS     r0,r0,r4
        0x08003908:    7730        0w      STRB     r0,[r6,#0x1c]
        0x0800390a:    7f70        p.      LDRB     r0,[r6,#0x1d]
        0x0800390c:    9906        ..      LDR      r1,[sp,#0x18]
        0x0800390e:    4008        .@      ANDS     r0,r0,r1
        0x08003910:    7770        pw      STRB     r0,[r6,#0x1d]
        0x08003912:    7fb0        ..      LDRB     r0,[r6,#0x1e]
        0x08003914:    9d01        ..      LDR      r5,[sp,#4]
        0x08003916:    4028        (@      ANDS     r0,r0,r5
        0x08003918:    77b0        .w      STRB     r0,[r6,#0x1e]
        0x0800391a:    7f30        0.      LDRB     r0,[r6,#0x1c]
        0x0800391c:    9905        ..      LDR      r1,[sp,#0x14]
        0x0800391e:    4008        .@      ANDS     r0,r0,r1
        0x08003920:    3020         0      ADDS     r0,r0,#0x20
        0x08003922:    7730        0w      STRB     r0,[r6,#0x1c]
        0x08003924:    7f38        8.      LDRB     r0,[r7,#0x1c]
        0x08003926:    4028        (@      ANDS     r0,r0,r5
        0x08003928:    7738        8w      STRB     r0,[r7,#0x1c]
        0x0800392a:    f7fffab9    ....    BL       pmu_rf_pwr_off ; 0x8002ea0
        0x0800392e:    7bb8        .{      LDRB     r0,[r7,#0xe]
        0x08003930:    4028        (@      ANDS     r0,r0,r5
        0x08003932:    73b8        .s      STRB     r0,[r7,#0xe]
        0x08003934:    7bf8        .{      LDRB     r0,[r7,#0xf]
        0x08003936:    21f7        .!      MOVS     r1,#0xf7
        0x08003938:    4008        .@      ANDS     r0,r0,r1
        0x0800393a:    73f8        .s      STRB     r0,[r7,#0xf]
        0x0800393c:    7c38        8|      LDRB     r0,[r7,#0x10]
        0x0800393e:    9a02        ..      LDR      r2,[sp,#8]
        0x08003940:    4010        .@      ANDS     r0,r0,r2
        0x08003942:    7438        8t      STRB     r0,[r7,#0x10]
        0x08003944:    7c78        x|      LDRB     r0,[r7,#0x11]
        0x08003946:    4008        .@      ANDS     r0,r0,r1
        0x08003948:    7478        xt      STRB     r0,[r7,#0x11]
        0x0800394a:    7ff0        ..      LDRB     r0,[r6,#0x1f]
        0x0800394c:    9903        ..      LDR      r1,[sp,#0xc]
        0x0800394e:    4008        .@      ANDS     r0,r0,r1
        0x08003950:    77f0        .w      STRB     r0,[r6,#0x1f]
        0x08003952:    7938        8y      LDRB     r0,[r7,#4]
        0x08003954:    9908        ..      LDR      r1,[sp,#0x20]
        0x08003956:    4008        .@      ANDS     r0,r0,r1
        0x08003958:    7138        8q      STRB     r0,[r7,#4]
        0x0800395a:    7838        8x      LDRB     r0,[r7,#0]
        0x0800395c:    4020         @      ANDS     r0,r0,r4
        0x0800395e:    7038        8p      STRB     r0,[r7,#0]
        0x08003960:    78b8        .x      LDRB     r0,[r7,#2]
        0x08003962:    4020         @      ANDS     r0,r0,r4
        0x08003964:    70b8        .p      STRB     r0,[r7,#2]
        0x08003966:    7938        8y      LDRB     r0,[r7,#4]
        0x08003968:    4020         @      ANDS     r0,r0,r4
        0x0800396a:    7138        8q      STRB     r0,[r7,#4]
        0x0800396c:    9804        ..      LDR      r0,[sp,#0x10]
        0x0800396e:    7800        .x      LDRB     r0,[r0,#0]
        0x08003970:    49aa        .I      LDR      r1,[pc,#680] ; [0x8003c1c] = 0x200019ec
        0x08003972:    7008        .p      STRB     r0,[r1,#0]
        0x08003974:    b009        ..      ADD      sp,sp,#0x24
        0x08003976:    bdf0        ..      POP      {r4-r7,pc}
    $d.75
    __arm_cp.37_0
        0x08003978:    0027ac40    @.'.    DCD    2600000
    __arm_cp.37_1
        0x0800397c:    40103450    P4.@    DCD    1074803792
    __arm_cp.37_2
        0x08003980:    40103020     0.@    DCD    1074802720
    __arm_cp.37_3
        0x08003984:    40103040    @0.@    DCD    1074802752
    __arm_cp.37_4
        0x08003988:    40103000    .0.@    DCD    1074802688
    __arm_cp.37_5
        0x0800398c:    20001a4c    L..     DCD    536877644
    __arm_cp.37_6
        0x08003990:    0800453c    <E..    DCD    134235452
    __arm_cp.37_7
        0x08003994:    2000160c    ...     DCD    536876556
    __arm_cp.37_8
        0x08003998:    200019ec    ...     DCD    536877548
    $t.16
    radar_irq_enable
        0x0800399c:    4a29        )J      LDR      r2,[pc,#164] ; [0x8003a44] = 0x40010034
        0x0800399e:    2800        .(      CMP      r0,#0
        0x080039a0:    d002        ..      BEQ      0x80039a8 ; radar_irq_enable + 12
        0x080039a2:    6810        .h      LDR      r0,[r2,#0]
        0x080039a4:    4308        .C      ORRS     r0,r0,r1
        0x080039a6:    e001        ..      B        0x80039ac ; radar_irq_enable + 16
        0x080039a8:    6810        .h      LDR      r0,[r2,#0]
        0x080039aa:    4388        .C      BICS     r0,r0,r1
        0x080039ac:    6010        .`      STR      r0,[r2,#0]
        0x080039ae:    4770        pG      BX       lr
    radar_isr
        0x080039b0:    b5f0        ..      PUSH     {r4-r7,lr}
        0x080039b2:    b081        ..      SUB      sp,sp,#4
        0x080039b4:    4821        !H      LDR      r0,[pc,#132] ; [0x8003a3c] = 0x2000198c
        0x080039b6:    7805        .x      LDRB     r5,[r0,#0]
        0x080039b8:    4821        !H      LDR      r0,[pc,#132] ; [0x8003a40] = 0x20001984
        0x080039ba:    7806        .x      LDRB     r6,[r0,#0]
        0x080039bc:    4f21        !O      LDR      r7,[pc,#132] ; [0x8003a44] = 0x40010034
        0x080039be:    687c        |h      LDR      r4,[r7,#4]
        0x080039c0:    0620         .      LSLS     r0,r4,#24
        0x080039c2:    d41b        ..      BMI      0x80039fc ; radar_isr + 76
        0x080039c4:    0660        `.      LSLS     r0,r4,#25
        0x080039c6:    d52d        -.      BPL      0x8003a24 ; radar_isr + 116
        0x080039c8:    481f        .H      LDR      r0,[pc,#124] ; [0x8003a48] = 0x2000198d
        0x080039ca:    7800        .x      LDRB     r0,[r0,#0]
        0x080039cc:    2800        .(      CMP      r0,#0
        0x080039ce:    d00f        ..      BEQ      0x80039f0 ; radar_isr + 64
        0x080039d0:    4630        0F      MOV      r0,r6
        0x080039d2:    f000fb1f    ....    BL       timer_start ; 0x8004014
        0x080039d6:    4628        (F      MOV      r0,r5
        0x080039d8:    f000fb1c    ....    BL       timer_start ; 0x8004014
        0x080039dc:    481c        .H      LDR      r0,[pc,#112] ; [0x8003a50] = 0x20001980
        0x080039de:    6801        .h      LDR      r1,[r0,#0]
        0x080039e0:    4630        0F      MOV      r0,r6
        0x080039e2:    f000fb2b    ..+.    BL       timer_value_set ; 0x800403c
        0x080039e6:    481b        .H      LDR      r0,[pc,#108] ; [0x8003a54] = 0x20001988
        0x080039e8:    6801        .h      LDR      r1,[r0,#0]
        0x080039ea:    4628        (F      MOV      r0,r5
        0x080039ec:    f000fb26    ..&.    BL       timer_value_set ; 0x800403c
        0x080039f0:    2001        .       MOVS     r0,#1
        0x080039f2:    0380        ..      LSLS     r0,r0,#14
        0x080039f4:    6839        9h      LDR      r1,[r7,#0]
        0x080039f6:    4301        .C      ORRS     r1,r1,r0
        0x080039f8:    6039        9`      STR      r1,[r7,#0]
        0x080039fa:    e013        ..      B        0x8003a24 ; radar_isr + 116
        0x080039fc:    4812        .H      LDR      r0,[pc,#72] ; [0x8003a48] = 0x2000198d
        0x080039fe:    7800        .x      LDRB     r0,[r0,#0]
        0x08003a00:    2800        .(      CMP      r0,#0
        0x08003a02:    d005        ..      BEQ      0x8003a10 ; radar_isr + 96
        0x08003a04:    4630        0F      MOV      r0,r6
        0x08003a06:    f000fb0f    ....    BL       timer_stop ; 0x8004028
        0x08003a0a:    4628        (F      MOV      r0,r5
        0x08003a0c:    f000fb0c    ....    BL       timer_stop ; 0x8004028
        0x08003a10:    2001        .       MOVS     r0,#1
        0x08003a12:    03c0        ..      LSLS     r0,r0,#15
        0x08003a14:    6839        9h      LDR      r1,[r7,#0]
        0x08003a16:    4301        .C      ORRS     r1,r1,r0
        0x08003a18:    6039        9`      STR      r1,[r7,#0]
        0x08003a1a:    480c        .H      LDR      r0,[pc,#48] ; [0x8003a4c] = 0x200019e8
        0x08003a1c:    6800        .h      LDR      r0,[r0,#0]
        0x08003a1e:    2800        .(      CMP      r0,#0
        0x08003a20:    d000        ..      BEQ      0x8003a24 ; radar_isr + 116
        0x08003a22:    4780        .G      BLX      r0
        0x08003a24:    0720         .      LSLS     r0,r4,#28
        0x08003a26:    d003        ..      BEQ      0x8003a30 ; radar_isr + 128
        0x08003a28:    4620         F      MOV      r0,r4
        0x08003a2a:    f7fef86f    ..o.    BL       fft_isr ; 0x8001b0c
        0x08003a2e:    e003        ..      B        0x8003a38 ; radar_isr + 136
        0x08003a30:    06a0        ..      LSLS     r0,r4,#26
        0x08003a32:    d501        ..      BPL      0x8003a38 ; radar_isr + 136
        0x08003a34:    f7fdf870    ..p.    BL       cfar_isr ; 0x8000b18
        0x08003a38:    b001        ..      ADD      sp,sp,#4
        0x08003a3a:    bdf0        ..      POP      {r4-r7,pc}
    $d.19
    __arm_cp.9_0
        0x08003a3c:    2000198c    ...     DCD    536877452
    __arm_cp.9_1
        0x08003a40:    20001984    ...     DCD    536877444
    __arm_cp.9_2
        0x08003a44:    40010034    4..@    DCD    1073807412
    __arm_cp.9_3
        0x08003a48:    2000198d    ...     DCD    536877453
    __arm_cp.9_4
        0x08003a4c:    200019e8    ...     DCD    536877544
    __arm_cp.9_5
        0x08003a50:    20001980    ...     DCD    536877440
    __arm_cp.9_6
        0x08003a54:    20001988    ...     DCD    536877448
    $t.50
    radar_rf_pwr_off
        0x08003a58:    b580        ..      PUSH     {r7,lr}
        0x08003a5a:    4870        pH      LDR      r0,[pc,#448] ; [0x8003c1c] = 0x200019ec
        0x08003a5c:    7800        .x      LDRB     r0,[r0,#0]
        0x08003a5e:    f7fffafb    ....    BL       radar_deinit ; 0x8003058
        0x08003a62:    bd80        ..      POP      {r7,pc}
    radar_rf_pwr_on
        0x08003a64:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08003a66:    b085        ..      SUB      sp,sp,#0x14
        0x08003a68:    486c        lH      LDR      r0,[pc,#432] ; [0x8003c1c] = 0x200019ec
        0x08003a6a:    7800        .x      LDRB     r0,[r0,#0]
        0x08003a6c:    9004        ..      STR      r0,[sp,#0x10]
        0x08003a6e:    f7fffa31    ..1.    BL       pmu_version_id_get ; 0x8002ed4
        0x08003a72:    0901        ..      LSRS     r1,r0,#4
        0x08003a74:    0100        ..      LSLS     r0,r0,#4
        0x08003a76:    1840        @.      ADDS     r0,r0,r1
        0x08003a78:    b2c4        ..      UXTB     r4,r0
        0x08003a7a:    f000fc65    ..e.    BL       $Ven$TT$L$$critical_section_start ; 0x8004348
        0x08003a7e:    f7fffa15    ....    BL       pmu_rf_pwr_on ; 0x8002eac
        0x08003a82:    4867        gH      LDR      r0,[pc,#412] ; [0x8003c20] = 0x40103450
        0x08003a84:    2c03        .,      CMP      r4,#3
        0x08003a86:    d805        ..      BHI      0x8003a94 ; radar_rf_pwr_on + 48
        0x08003a88:    7800        .x      LDRB     r0,[r0,#0]
        0x08003a8a:    9003        ..      STR      r0,[sp,#0xc]
        0x08003a8c:    2007        .       MOVS     r0,#7
        0x08003a8e:    f7fffa15    ....    BL       pmu_set_dig_vcore ; 0x8002ebc
        0x08003a92:    e001        ..      B        0x8003a98 ; radar_rf_pwr_on + 52
        0x08003a94:    2000        .       MOVS     r0,#0
        0x08003a96:    9003        ..      STR      r0,[sp,#0xc]
        0x08003a98:    2501        .%      MOVS     r5,#1
        0x08003a9a:    4628        (F      MOV      r0,r5
        0x08003a9c:    f7fdfb72    ..r.    BL       delay_us ; 0x8001184
        0x08003aa0:    4f60        `O      LDR      r7,[pc,#384] ; [0x8003c24] = 0x40103020
        0x08003aa2:    7838        8x      LDRB     r0,[r7,#0]
        0x08003aa4:    4328        (C      ORRS     r0,r0,r5
        0x08003aa6:    7038        8p      STRB     r0,[r7,#0]
        0x08003aa8:    78b8        .x      LDRB     r0,[r7,#2]
        0x08003aaa:    4328        (C      ORRS     r0,r0,r5
        0x08003aac:    70b8        .p      STRB     r0,[r7,#2]
        0x08003aae:    7938        8y      LDRB     r0,[r7,#4]
        0x08003ab0:    4328        (C      ORRS     r0,r0,r5
        0x08003ab2:    7138        8q      STRB     r0,[r7,#4]
        0x08003ab4:    2602        .&      MOVS     r6,#2
        0x08003ab6:    4630        0F      MOV      r0,r6
        0x08003ab8:    f7fdfb64    ..d.    BL       delay_us ; 0x8001184
        0x08003abc:    2c03        .,      CMP      r4,#3
        0x08003abe:    d802        ..      BHI      0x8003ac6 ; radar_rf_pwr_on + 98
        0x08003ac0:    4857        WH      LDR      r0,[pc,#348] ; [0x8003c20] = 0x40103450
        0x08003ac2:    9903        ..      LDR      r1,[sp,#0xc]
        0x08003ac4:    7001        .p      STRB     r1,[r0,#0]
        0x08003ac6:    f000fc45    ..E.    BL       $Ven$TT$L$$critical_section_end ; 0x8004354
        0x08003aca:    7bb8        .{      LDRB     r0,[r7,#0xe]
        0x08003acc:    2180        .!      MOVS     r1,#0x80
        0x08003ace:    9103        ..      STR      r1,[sp,#0xc]
        0x08003ad0:    4308        .C      ORRS     r0,r0,r1
        0x08003ad2:    73b8        .s      STRB     r0,[r7,#0xe]
        0x08003ad4:    7bf8        .{      LDRB     r0,[r7,#0xf]
        0x08003ad6:    2110        .!      MOVS     r1,#0x10
        0x08003ad8:    9101        ..      STR      r1,[sp,#4]
        0x08003ada:    4308        .C      ORRS     r0,r0,r1
        0x08003adc:    73f8        .s      STRB     r0,[r7,#0xf]
        0x08003ade:    7c38        8|      LDRB     r0,[r7,#0x10]
        0x08003ae0:    2342        B#      MOVS     r3,#0x42
        0x08003ae2:    4303        .C      ORRS     r3,r3,r0
        0x08003ae4:    743b        ;t      STRB     r3,[r7,#0x10]
        0x08003ae6:    7fb8        ..      LDRB     r0,[r7,#0x1e]
        0x08003ae8:    4330        0C      ORRS     r0,r0,r6
        0x08003aea:    77b8        .w      STRB     r0,[r7,#0x1e]
        0x08003aec:    494e        NI      LDR      r1,[pc,#312] ; [0x8003c28] = 0x40103041
        0x08003aee:    7948        Hy      LDRB     r0,[r1,#5]
        0x08003af0:    4330        0C      ORRS     r0,r0,r6
        0x08003af2:    7148        Hq      STRB     r0,[r1,#5]
        0x08003af4:    7bbb        .{      LDRB     r3,[r7,#0xe]
        0x08003af6:    2040        @       MOVS     r0,#0x40
        0x08003af8:    9002        ..      STR      r0,[sp,#8]
        0x08003afa:    4303        .C      ORRS     r3,r3,r0
        0x08003afc:    73bb        .s      STRB     r3,[r7,#0xe]
        0x08003afe:    7bfb        .{      LDRB     r3,[r7,#0xf]
        0x08003b00:    2408        .$      MOVS     r4,#8
        0x08003b02:    4323        #C      ORRS     r3,r3,r4
        0x08003b04:    73fb        .s      STRB     r3,[r7,#0xf]
        0x08003b06:    7c38        8|      LDRB     r0,[r7,#0x10]
        0x08003b08:    2321        !#      MOVS     r3,#0x21
        0x08003b0a:    4318        .C      ORRS     r0,r0,r3
        0x08003b0c:    7438        8t      STRB     r0,[r7,#0x10]
        0x08003b0e:    7c78        x|      LDRB     r0,[r7,#0x11]
        0x08003b10:    4320         C      ORRS     r0,r0,r4
        0x08003b12:    7478        xt      STRB     r0,[r7,#0x11]
        0x08003b14:    4c50        PL      LDR      r4,[pc,#320] ; [0x8003c58] = 0x40103000
        0x08003b16:    7fe0        ..      LDRB     r0,[r4,#0x1f]
        0x08003b18:    22e0        ."      MOVS     r2,#0xe0
        0x08003b1a:    4302        .C      ORRS     r2,r2,r0
        0x08003b1c:    77e2        .w      STRB     r2,[r4,#0x1f]
        0x08003b1e:    7938        8y      LDRB     r0,[r7,#4]
        0x08003b20:    4330        0C      ORRS     r0,r0,r6
        0x08003b22:    7138        8q      STRB     r0,[r7,#4]
        0x08003b24:    7af8        .z      LDRB     r0,[r7,#0xb]
        0x08003b26:    2244        D"      MOVS     r2,#0x44
        0x08003b28:    4302        .C      ORRS     r2,r2,r0
        0x08003b2a:    72fa        .r      STRB     r2,[r7,#0xb]
        0x08003b2c:    7c78        x|      LDRB     r0,[r7,#0x11]
        0x08003b2e:    9a01        ..      LDR      r2,[sp,#4]
        0x08003b30:    4310        .C      ORRS     r0,r0,r2
        0x08003b32:    7478        xt      STRB     r0,[r7,#0x11]
        0x08003b34:    7f38        8.      LDRB     r0,[r7,#0x1c]
        0x08003b36:    4318        .C      ORRS     r0,r0,r3
        0x08003b38:    7738        8w      STRB     r0,[r7,#0x1c]
        0x08003b3a:    7fb8        ..      LDRB     r0,[r7,#0x1e]
        0x08003b3c:    4328        (C      ORRS     r0,r0,r5
        0x08003b3e:    77b8        .w      STRB     r0,[r7,#0x1e]
        0x08003b40:    7808        .x      LDRB     r0,[r1,#0]
        0x08003b42:    9a03        ..      LDR      r2,[sp,#0xc]
        0x08003b44:    4310        .C      ORRS     r0,r0,r2
        0x08003b46:    7008        .p      STRB     r0,[r1,#0]
        0x08003b48:    7848        Hx      LDRB     r0,[r1,#1]
        0x08003b4a:    22fe        ."      MOVS     r2,#0xfe
        0x08003b4c:    9203        ..      STR      r2,[sp,#0xc]
        0x08003b4e:    4010        .@      ANDS     r0,r0,r2
        0x08003b50:    7048        Hp      STRB     r0,[r1,#1]
        0x08003b52:    7f20         .      LDRB     r0,[r4,#0x1c]
        0x08003b54:    4328        (C      ORRS     r0,r0,r5
        0x08003b56:    7720         w      STRB     r0,[r4,#0x1c]
        0x08003b58:    7f60        `.      LDRB     r0,[r4,#0x1d]
        0x08003b5a:    2520         %      MOVS     r5,#0x20
        0x08003b5c:    4328        (C      ORRS     r0,r0,r5
        0x08003b5e:    7760        `w      STRB     r0,[r4,#0x1d]
        0x08003b60:    7fa0        ..      LDRB     r0,[r4,#0x1e]
        0x08003b62:    9902        ..      LDR      r1,[sp,#8]
        0x08003b64:    4308        .C      ORRS     r0,r0,r1
        0x08003b66:    77a0        .w      STRB     r0,[r4,#0x1e]
        0x08003b68:    7f20         .      LDRB     r0,[r4,#0x1c]
        0x08003b6a:    228f        ."      MOVS     r2,#0x8f
        0x08003b6c:    4002        .@      ANDS     r2,r2,r0
        0x08003b6e:    7722        "w      STRB     r2,[r4,#0x1c]
        0x08003b70:    7f38        8.      LDRB     r0,[r7,#0x1c]
        0x08003b72:    4308        .C      ORRS     r0,r0,r1
        0x08003b74:    7738        8w      STRB     r0,[r7,#0x1c]
        0x08003b76:    9e04        ..      LDR      r6,[sp,#0x10]
        0x08003b78:    4630        0F      MOV      r0,r6
        0x08003b7a:    f000f9b3    ....    BL       rf_ldo_sdm_en_set ; 0x8003ee4
        0x08003b7e:    7921        !y      LDRB     r1,[r4,#4]
        0x08003b80:    2017        .       MOVS     r0,#0x17
        0x08003b82:    4301        .C      ORRS     r1,r1,r0
        0x08003b84:    7121        !q      STRB     r1,[r4,#4]
        0x08003b86:    7b22        "{      LDRB     r2,[r4,#0xc]
        0x08003b88:    2103        .!      MOVS     r1,#3
        0x08003b8a:    430a        .C      ORRS     r2,r2,r1
        0x08003b8c:    7322        "s      STRB     r2,[r4,#0xc]
        0x08003b8e:    2e01        ..      CMP      r6,#1
        0x08003b90:    d105        ..      BNE      0x8003b9e ; radar_rf_pwr_on + 314
        0x08003b92:    7822        "x      LDRB     r2,[r4,#0]
        0x08003b94:    4302        .C      ORRS     r2,r2,r0
        0x08003b96:    7022        "p      STRB     r2,[r4,#0]
        0x08003b98:    7a20         z      LDRB     r0,[r4,#8]
        0x08003b9a:    4308        .C      ORRS     r0,r0,r1
        0x08003b9c:    7220         r      STRB     r0,[r4,#8]
        0x08003b9e:    7d60        `}      LDRB     r0,[r4,#0x15]
        0x08003ba0:    4328        (C      ORRS     r0,r0,r5
        0x08003ba2:    7560        `u      STRB     r0,[r4,#0x15]
        0x08003ba4:    2001        .       MOVS     r0,#1
        0x08003ba6:    f7fdfaed    ....    BL       delay_us ; 0x8001184
        0x08003baa:    7bb8        .{      LDRB     r0,[r7,#0xe]
        0x08003bac:    227f        ."      MOVS     r2,#0x7f
        0x08003bae:    4010        .@      ANDS     r0,r0,r2
        0x08003bb0:    73b8        .s      STRB     r0,[r7,#0xe]
        0x08003bb2:    7bf9        .{      LDRB     r1,[r7,#0xf]
        0x08003bb4:    20ef        .       MOVS     r0,#0xef
        0x08003bb6:    4001        .@      ANDS     r1,r1,r0
        0x08003bb8:    73f9        .s      STRB     r1,[r7,#0xf]
        0x08003bba:    7c39        9|      LDRB     r1,[r7,#0x10]
        0x08003bbc:    23bd        .#      MOVS     r3,#0xbd
        0x08003bbe:    400b        .@      ANDS     r3,r3,r1
        0x08003bc0:    743b        ;t      STRB     r3,[r7,#0x10]
        0x08003bc2:    7fbb        ..      LDRB     r3,[r7,#0x1e]
        0x08003bc4:    21fd        .!      MOVS     r1,#0xfd
        0x08003bc6:    400b        .@      ANDS     r3,r3,r1
        0x08003bc8:    77bb        .w      STRB     r3,[r7,#0x1e]
        0x08003bca:    4d17        .M      LDR      r5,[pc,#92] ; [0x8003c28] = 0x40103041
        0x08003bcc:    796b        ky      LDRB     r3,[r5,#5]
        0x08003bce:    400b        .@      ANDS     r3,r3,r1
        0x08003bd0:    716b        kq      STRB     r3,[r5,#5]
        0x08003bd2:    9b04        ..      LDR      r3,[sp,#0x10]
        0x08003bd4:    2b01        .+      CMP      r3,#1
        0x08003bd6:    d102        ..      BNE      0x8003bde ; radar_rf_pwr_on + 378
        0x08003bd8:    7ce3        .|      LDRB     r3,[r4,#0x13]
        0x08003bda:    4013        .@      ANDS     r3,r3,r2
        0x08003bdc:    74e3        .t      STRB     r3,[r4,#0x13]
        0x08003bde:    7d22        "}      LDRB     r2,[r4,#0x14]
        0x08003be0:    4002        .@      ANDS     r2,r2,r0
        0x08003be2:    7522        "u      STRB     r2,[r4,#0x14]
        0x08003be4:    7da2        .}      LDRB     r2,[r4,#0x16]
        0x08003be6:    9b03        ..      LDR      r3,[sp,#0xc]
        0x08003be8:    401a        .@      ANDS     r2,r2,r3
        0x08003bea:    75a2        .u      STRB     r2,[r4,#0x16]
        0x08003bec:    7c62        b|      LDRB     r2,[r4,#0x11]
        0x08003bee:    4002        .@      ANDS     r2,r2,r0
        0x08003bf0:    7462        bt      STRB     r2,[r4,#0x11]
        0x08003bf2:    7822        "x      LDRB     r2,[r4,#0]
        0x08003bf4:    4002        .@      ANDS     r2,r2,r0
        0x08003bf6:    7022        "p      STRB     r2,[r4,#0]
        0x08003bf8:    7a22        "z      LDRB     r2,[r4,#8]
        0x08003bfa:    400a        .@      ANDS     r2,r2,r1
        0x08003bfc:    7222        "r      STRB     r2,[r4,#8]
        0x08003bfe:    7ce2        .|      LDRB     r2,[r4,#0x13]
        0x08003c00:    4002        .@      ANDS     r2,r2,r0
        0x08003c02:    74e2        .t      STRB     r2,[r4,#0x13]
        0x08003c04:    7922        "y      LDRB     r2,[r4,#4]
        0x08003c06:    4002        .@      ANDS     r2,r2,r0
        0x08003c08:    7122        "q      STRB     r2,[r4,#4]
        0x08003c0a:    7b20         {      LDRB     r0,[r4,#0xc]
        0x08003c0c:    4008        .@      ANDS     r0,r0,r1
        0x08003c0e:    7320         s      STRB     r0,[r4,#0xc]
        0x08003c10:    7d60        `}      LDRB     r0,[r4,#0x15]
        0x08003c12:    21df        .!      MOVS     r1,#0xdf
        0x08003c14:    4001        .@      ANDS     r1,r1,r0
        0x08003c16:    7561        au      STRB     r1,[r4,#0x15]
        0x08003c18:    b005        ..      ADD      sp,sp,#0x14
        0x08003c1a:    bdf0        ..      POP      {r4-r7,pc}
    $d.49
    __arm_cp.24_0
        0x08003c1c:    200019ec    ...     DCD    536877548
    __arm_cp.24_1
        0x08003c20:    40103450    P4.@    DCD    1074803792
    __arm_cp.24_2
        0x08003c24:    40103020     0.@    DCD    1074802720
    __arm_cp.24_3
        0x08003c28:    40103041    A0.@    DCD    1074802753
    $t.100
    radar_rx_ch_get
        0x08003c2c:    2001        .       MOVS     r0,#1
        0x08003c2e:    4770        pG      BX       lr
    radar_rx_mxbuf_off
        0x08003c30:    4809        .H      LDR      r0,[pc,#36] ; [0x8003c58] = 0x40103000
        0x08003c32:    7801        .x      LDRB     r1,[r0,#0]
        0x08003c34:    22fd        ."      MOVS     r2,#0xfd
        0x08003c36:    4011        .@      ANDS     r1,r1,r2
        0x08003c38:    7001        .p      STRB     r1,[r0,#0]
        0x08003c3a:    7901        .y      LDRB     r1,[r0,#4]
        0x08003c3c:    4011        .@      ANDS     r1,r1,r2
        0x08003c3e:    7101        .q      STRB     r1,[r0,#4]
        0x08003c40:    4770        pG      BX       lr
        0x08003c42:    46c0        .F      MOV      r8,r8
    radar_rx_mxbuf_on
        0x08003c44:    4804        .H      LDR      r0,[pc,#16] ; [0x8003c58] = 0x40103000
        0x08003c46:    7801        .x      LDRB     r1,[r0,#0]
        0x08003c48:    2202        ."      MOVS     r2,#2
        0x08003c4a:    4311        .C      ORRS     r1,r1,r2
        0x08003c4c:    7001        .p      STRB     r1,[r0,#0]
        0x08003c4e:    7901        .y      LDRB     r1,[r0,#4]
        0x08003c50:    4311        .C      ORRS     r1,r1,r2
        0x08003c52:    7101        .q      STRB     r1,[r0,#4]
        0x08003c54:    4770        pG      BX       lr
        0x08003c56:    46c0        .F      MOV      r8,r8
    $d.15
    __arm_cp.7_0
        0x08003c58:    40103000    .0.@    DCD    1074802688
    $t.76
    radar_rx_pf_cfg
        0x08003c5c:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08003c5e:    b083        ..      SUB      sp,sp,#0xc
        0x08003c60:    4926        &I      LDR      r1,[pc,#152] ; [0x8003cfc] = 0x40103002
        0x08003c62:    2284        ."      MOVS     r2,#0x84
        0x08003c64:    9201        ..      STR      r2,[sp,#4]
        0x08003c66:    70ca        .p      STRB     r2,[r1,#3]
        0x08003c68:    7842        Bx      LDRB     r2,[r0,#1]
        0x08003c6a:    2707        .'      MOVS     r7,#7
        0x08003c6c:    403a        :@      ANDS     r2,r2,r7
        0x08003c6e:    7883        .x      LDRB     r3,[r0,#2]
        0x08003c70:    075c        \.      LSLS     r4,r3,#29
        0x08003c72:    0ea4        ..      LSRS     r4,r4,#26
        0x08003c74:    18a2        ..      ADDS     r2,r4,r2
        0x08003c76:    9200        ..      STR      r2,[sp,#0]
        0x08003c78:    710a        .q      STRB     r2,[r1,#4]
        0x08003c7a:    2610        .&      MOVS     r6,#0x10
        0x08003c7c:    714e        Nq      STRB     r6,[r1,#5]
        0x08003c7e:    7902        .y      LDRB     r2,[r0,#4]
        0x08003c80:    9202        ..      STR      r2,[sp,#8]
        0x08003c82:    403a        :@      ANDS     r2,r2,r7
        0x08003c84:    78c4        .x      LDRB     r4,[r0,#3]
        0x08003c86:    0764        d.      LSLS     r4,r4,#29
        0x08003c88:    0ea4        ..      LSRS     r4,r4,#26
        0x08003c8a:    18a2        ..      ADDS     r2,r4,r2
        0x08003c8c:    72ca        .r      STRB     r2,[r1,#0xb]
        0x08003c8e:    7984        .y      LDRB     r4,[r0,#6]
        0x08003c90:    07e4        ..      LSLS     r4,r4,#31
        0x08003c92:    0ea4        ..      LSRS     r4,r4,#26
        0x08003c94:    3410        .4      ADDS     r4,r4,#0x10
        0x08003c96:    730c        .s      STRB     r4,[r1,#0xc]
        0x08003c98:    7945        Ey      LDRB     r5,[r0,#5]
        0x08003c9a:    403d        =@      ANDS     r5,r5,r7
        0x08003c9c:    734d        Ms      STRB     r5,[r1,#0xd]
        0x08003c9e:    7800        .x      LDRB     r0,[r0,#0]
        0x08003ca0:    2801        .(      CMP      r0,#1
        0x08003ca2:    d108        ..      BNE      0x8003cb6 ; radar_rx_pf_cfg + 90
        0x08003ca4:    1e48        H.      SUBS     r0,r1,#1
        0x08003ca6:    9f01        ..      LDR      r7,[sp,#4]
        0x08003ca8:    7007        .p      STRB     r7,[r0,#0]
        0x08003caa:    9800        ..      LDR      r0,[sp,#0]
        0x08003cac:    7008        .p      STRB     r0,[r1,#0]
        0x08003cae:    704e        Np      STRB     r6,[r1,#1]
        0x08003cb0:    71ca        .q      STRB     r2,[r1,#7]
        0x08003cb2:    720c        .r      STRB     r4,[r1,#8]
        0x08003cb4:    724d        Mr      STRB     r5,[r1,#9]
        0x08003cb6:    2b05        .+      CMP      r3,#5
        0x08003cb8:    d10d        ..      BNE      0x8003cd6 ; radar_rx_pf_cfg + 122
        0x08003cba:    7848        Hx      LDRB     r0,[r1,#1]
        0x08003cbc:    221f        ."      MOVS     r2,#0x1f
        0x08003cbe:    4310        .C      ORRS     r0,r0,r2
        0x08003cc0:    7048        Hp      STRB     r0,[r1,#1]
        0x08003cc2:    7948        Hy      LDRB     r0,[r1,#5]
        0x08003cc4:    4310        .C      ORRS     r0,r0,r2
        0x08003cc6:    7148        Hq      STRB     r0,[r1,#5]
        0x08003cc8:    7808        .x      LDRB     r0,[r1,#0]
        0x08003cca:    22c7        ."      MOVS     r2,#0xc7
        0x08003ccc:    4010        .@      ANDS     r0,r0,r2
        0x08003cce:    7008        .p      STRB     r0,[r1,#0]
        0x08003cd0:    7908        .y      LDRB     r0,[r1,#4]
        0x08003cd2:    4010        .@      ANDS     r0,r0,r2
        0x08003cd4:    7108        .q      STRB     r0,[r1,#4]
        0x08003cd6:    9802        ..      LDR      r0,[sp,#8]
        0x08003cd8:    2805        .(      CMP      r0,#5
        0x08003cda:    d10c        ..      BNE      0x8003cf6 ; radar_rx_pf_cfg + 154
        0x08003cdc:    7988        .y      LDRB     r0,[r1,#6]
        0x08003cde:    22f8        ."      MOVS     r2,#0xf8
        0x08003ce0:    4310        .C      ORRS     r0,r0,r2
        0x08003ce2:    7188        .q      STRB     r0,[r1,#6]
        0x08003ce4:    7a88        .z      LDRB     r0,[r1,#0xa]
        0x08003ce6:    4310        .C      ORRS     r0,r0,r2
        0x08003ce8:    7288        .r      STRB     r0,[r1,#0xa]
        0x08003cea:    79c8        .y      LDRB     r0,[r1,#7]
        0x08003cec:    4010        .@      ANDS     r0,r0,r2
        0x08003cee:    71c8        .q      STRB     r0,[r1,#7]
        0x08003cf0:    7ac8        .z      LDRB     r0,[r1,#0xb]
        0x08003cf2:    4010        .@      ANDS     r0,r0,r2
        0x08003cf4:    72c8        .r      STRB     r0,[r1,#0xb]
        0x08003cf6:    b003        ..      ADD      sp,sp,#0xc
        0x08003cf8:    bdf0        ..      POP      {r4-r7,pc}
        0x08003cfa:    46c0        .F      MOV      r8,r8
    $d.77
    __arm_cp.38_0
        0x08003cfc:    40103002    .0.@    DCD    1074802690
    $t.18
    radar_subframe_num_get
        0x08003d00:    4808        .H      LDR      r0,[pc,#32] ; [0x8003d24] = 0x40012008
        0x08003d02:    6800        .h      LDR      r0,[r0,#0]
        0x08003d04:    0080        ..      LSLS     r0,r0,#2
        0x08003d06:    0e80        ..      LSRS     r0,r0,#26
        0x08003d08:    1c40        @.      ADDS     r0,r0,#1
        0x08003d0a:    4770        pG      BX       lr
    radar_subframe_num_set
        0x08003d0c:    213f        ?!      MOVS     r1,#0x3f
        0x08003d0e:    0609        ..      LSLS     r1,r1,#24
        0x08003d10:    4a04        .J      LDR      r2,[pc,#16] ; [0x8003d24] = 0x40012008
        0x08003d12:    6813        .h      LDR      r3,[r2,#0]
        0x08003d14:    438b        .C      BICS     r3,r3,r1
        0x08003d16:    1e40        @.      SUBS     r0,r0,#1
        0x08003d18:    0680        ..      LSLS     r0,r0,#26
        0x08003d1a:    0880        ..      LSRS     r0,r0,#2
        0x08003d1c:    1818        ..      ADDS     r0,r3,r0
        0x08003d1e:    6010        .`      STR      r0,[r2,#0]
        0x08003d20:    4770        pG      BX       lr
        0x08003d22:    46c0        .F      MOV      r8,r8
    $d.21
    __arm_cp.10_0
        0x08003d24:    40012008    . .@    DCD    1073815560
    $t.16
    radar_subframe_profile_config
        0x08003d28:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x08003d2a:    4604        .F      MOV      r4,r0
        0x08003d2c:    7808        .x      LDRB     r0,[r1,#0]
        0x08003d2e:    221f        ."      MOVS     r2,#0x1f
        0x08003d30:    4002        .@      ANDS     r2,r2,r0
        0x08003d32:    7848        Hx      LDRB     r0,[r1,#1]
        0x08003d34:    06c0        ..      LSLS     r0,r0,#27
        0x08003d36:    0d80        ..      LSRS     r0,r0,#22
        0x08003d38:    1880        ..      ADDS     r0,r0,r2
        0x08003d3a:    788a        .x      LDRB     r2,[r1,#2]
        0x08003d3c:    06d2        ..      LSLS     r2,r2,#27
        0x08003d3e:    0c52        R.      LSRS     r2,r2,#17
        0x08003d40:    1880        ..      ADDS     r0,r0,r2
        0x08003d42:    78ca        .x      LDRB     r2,[r1,#3]
        0x08003d44:    06d2        ..      LSLS     r2,r2,#27
        0x08003d46:    0b12        ..      LSRS     r2,r2,#12
        0x08003d48:    1880        ..      ADDS     r0,r0,r2
        0x08003d4a:    888a        ..      LDRH     r2,[r1,#4]
        0x08003d4c:    1e52        R.      SUBS     r2,r2,#1
        0x08003d4e:    0592        ..      LSLS     r2,r2,#22
        0x08003d50:    0892        ..      LSRS     r2,r2,#2
        0x08003d52:    1880        ..      ADDS     r0,r0,r2
        0x08003d54:    798a        .y      LDRB     r2,[r1,#6]
        0x08003d56:    07d2        ..      LSLS     r2,r2,#31
        0x08003d58:    0852        R.      LSRS     r2,r2,#1
        0x08003d5a:    1880        ..      ADDS     r0,r0,r2
        0x08003d5c:    79ca        .y      LDRB     r2,[r1,#7]
        0x08003d5e:    07d2        ..      LSLS     r2,r2,#31
        0x08003d60:    1880        ..      ADDS     r0,r0,r2
        0x08003d62:    00e2        ..      LSLS     r2,r4,#3
        0x08003d64:    4d1f        .M      LDR      r5,[pc,#124] ; [0x8003de4] = 0x40012010
        0x08003d66:    5150        PQ      STR      r0,[r2,r5]
        0x08003d68:    1950        P.      ADDS     r0,r2,r5
        0x08003d6a:    688a        .h      LDR      r2,[r1,#8]
        0x08003d6c:    6042        B`      STR      r2,[r0,#4]
        0x08003d6e:    68c8        .h      LDR      r0,[r1,#0xc]
        0x08003d70:    220d        ."      MOVS     r2,#0xd
        0x08003d72:    2100        .!      MOVS     r1,#0
        0x08003d74:    460b        .F      MOV      r3,r1
        0x08003d76:    f7fcfaca    ....    BL       __aeabi_lmul ; 0x800030e
        0x08003d7a:    06c9        ..      LSLS     r1,r1,#27
        0x08003d7c:    0940        @.      LSRS     r0,r0,#5
        0x08003d7e:    1840        @.      ADDS     r0,r0,r1
        0x08003d80:    1d40        @.      ADDS     r0,r0,#5
        0x08003d82:    210a        .!      MOVS     r1,#0xa
        0x08003d84:    f7fcfc16    ....    BL       __aeabi_uidiv ; 0x80005b4
        0x08003d88:    2101        .!      MOVS     r1,#1
        0x08003d8a:    4021        !@      ANDS     r1,r1,r4
        0x08003d8c:    d000        ..      BEQ      0x8003d90 ; radar_subframe_profile_config + 104
        0x08003d8e:    0400        ..      LSLS     r0,r0,#16
        0x08003d90:    2900        .)      CMP      r1,#0
        0x08003d92:    d001        ..      BEQ      0x8003d98 ; radar_subframe_profile_config + 112
        0x08003d94:    4906        .I      LDR      r1,[pc,#24] ; [0x8003db0] = 0xffff
        0x08003d96:    e000        ..      B        0x8003d9a ; radar_subframe_profile_config + 114
        0x08003d98:    4904        .I      LDR      r1,[pc,#16] ; [0x8003dac] = 0xffff0000
        0x08003d9a:    0862        b.      LSRS     r2,r4,#1
        0x08003d9c:    0092        ..      LSLS     r2,r2,#2
        0x08003d9e:    1952        R.      ADDS     r2,r2,r5
        0x08003da0:    6c13        .l      LDR      r3,[r2,#0x40]
        0x08003da2:    400b        .@      ANDS     r3,r3,r1
        0x08003da4:    4303        .C      ORRS     r3,r3,r0
        0x08003da6:    6413        .d      STR      r3,[r2,#0x40]
        0x08003da8:    bdb0        ..      POP      {r4,r5,r7,pc}
        0x08003daa:    46c0        .F      MOV      r8,r8
    $d.17
    __arm_cp.8_1
        0x08003dac:    ffff0000    ....    DCD    4294901760
    __arm_cp.8_2
        0x08003db0:    0000ffff    ....    DCD    65535
    $t.14
    radar_subframe_repeat_times_get
        0x08003db4:    00c0        ..      LSLS     r0,r0,#3
        0x08003db6:    490b        .I      LDR      r1,[pc,#44] ; [0x8003de4] = 0x40012010
        0x08003db8:    5840        @X      LDR      r0,[r0,r1]
        0x08003dba:    0080        ..      LSLS     r0,r0,#2
        0x08003dbc:    0d80        ..      LSRS     r0,r0,#22
        0x08003dbe:    1c40        @.      ADDS     r0,r0,#1
        0x08003dc0:    4770        pG      BX       lr
        0x08003dc2:    46c0        .F      MOV      r8,r8
    radar_subframe_repeat_times_set
        0x08003dc4:    b510        ..      PUSH     {r4,lr}
        0x08003dc6:    00c0        ..      LSLS     r0,r0,#3
        0x08003dc8:    4a06        .J      LDR      r2,[pc,#24] ; [0x8003de4] = 0x40012010
        0x08003dca:    5883        .X      LDR      r3,[r0,r2]
        0x08003dcc:    4c06        .L      LDR      r4,[pc,#24] ; [0x8003de8] = 0xc00fffff
        0x08003dce:    401c        .@      ANDS     r4,r4,r3
        0x08003dd0:    5084        .P      STR      r4,[r0,r2]
        0x08003dd2:    0509        ..      LSLS     r1,r1,#20
        0x08003dd4:    4b05        .K      LDR      r3,[pc,#20] ; [0x8003dec] = 0x3ff00000
        0x08003dd6:    18c9        ..      ADDS     r1,r1,r3
        0x08003dd8:    4019        .@      ANDS     r1,r1,r3
        0x08003dda:    5883        .X      LDR      r3,[r0,r2]
        0x08003ddc:    430b        .C      ORRS     r3,r3,r1
        0x08003dde:    5083        .P      STR      r3,[r0,r2]
        0x08003de0:    bd10        ..      POP      {r4,pc}
        0x08003de2:    46c0        .F      MOV      r8,r8
    $d.13
    __arm_cp.6_0
        0x08003de4:    40012010    . .@    DCD    1073815568
    __arm_cp.6_1
        0x08003de8:    c00fffff    ....    DCD    3222274047
    __arm_cp.6_2
        0x08003dec:    3ff00000    ...?    DCD    1072693248
    $t.4
    radar_tx_bpm_ctrl_get
        0x08003df0:    0080        ..      LSLS     r0,r0,#2
        0x08003df2:    492f        /I      LDR      r1,[pc,#188] ; [0x8003eb0] = 0x40012900
        0x08003df4:    5840        @X      LDR      r0,[r0,r1]
        0x08003df6:    0380        ..      LSLS     r0,r0,#14
        0x08003df8:    0f80        ..      LSRS     r0,r0,#30
        0x08003dfa:    4770        pG      BX       lr
    radar_tx_bpm_ctrl_set
        0x08003dfc:    b510        ..      PUSH     {r4,lr}
        0x08003dfe:    0080        ..      LSLS     r0,r0,#2
        0x08003e00:    4a2b        +J      LDR      r2,[pc,#172] ; [0x8003eb0] = 0x40012900
        0x08003e02:    5883        .X      LDR      r3,[r0,r2]
        0x08003e04:    2403        .$      MOVS     r4,#3
        0x08003e06:    0424        $.      LSLS     r4,r4,#16
        0x08003e08:    43a3        .C      BICS     r3,r3,r4
        0x08003e0a:    5083        .P      STR      r3,[r0,r2]
        0x08003e0c:    5883        .X      LDR      r3,[r0,r2]
        0x08003e0e:    0789        ..      LSLS     r1,r1,#30
        0x08003e10:    0b89        ..      LSRS     r1,r1,#14
        0x08003e12:    4319        .C      ORRS     r1,r1,r3
        0x08003e14:    5081        .P      STR      r1,[r0,r2]
        0x08003e16:    bd10        ..      POP      {r4,pc}
    radar_tx_pa_off
        0x08003e18:    4810        .H      LDR      r0,[pc,#64] ; [0x8003e5c] = 0x40103016
        0x08003e1a:    7801        .x      LDRB     r1,[r0,#0]
        0x08003e1c:    22ef        ."      MOVS     r2,#0xef
        0x08003e1e:    400a        .@      ANDS     r2,r2,r1
        0x08003e20:    7002        .p      STRB     r2,[r0,#0]
        0x08003e22:    7841        Ax      LDRB     r1,[r0,#1]
        0x08003e24:    22df        ."      MOVS     r2,#0xdf
        0x08003e26:    4011        .@      ANDS     r1,r1,r2
        0x08003e28:    7041        Ap      STRB     r1,[r0,#1]
        0x08003e2a:    7881        .x      LDRB     r1,[r0,#2]
        0x08003e2c:    4011        .@      ANDS     r1,r1,r2
        0x08003e2e:    7081        .p      STRB     r1,[r0,#2]
        0x08003e30:    7801        .x      LDRB     r1,[r0,#0]
        0x08003e32:    2220         "      MOVS     r2,#0x20
        0x08003e34:    430a        .C      ORRS     r2,r2,r1
        0x08003e36:    7002        .p      STRB     r2,[r0,#0]
        0x08003e38:    7841        Ax      LDRB     r1,[r0,#1]
        0x08003e3a:    2240        @"      MOVS     r2,#0x40
        0x08003e3c:    4311        .C      ORRS     r1,r1,r2
        0x08003e3e:    7041        Ap      STRB     r1,[r0,#1]
        0x08003e40:    7881        .x      LDRB     r1,[r0,#2]
        0x08003e42:    4311        .C      ORRS     r1,r1,r2
        0x08003e44:    7081        .p      STRB     r1,[r0,#2]
        0x08003e46:    1e41        A.      SUBS     r1,r0,#1
        0x08003e48:    780a        .x      LDRB     r2,[r1,#0]
        0x08003e4a:    237f        .#      MOVS     r3,#0x7f
        0x08003e4c:    4013        .@      ANDS     r3,r3,r2
        0x08003e4e:    700b        .p      STRB     r3,[r1,#0]
        0x08003e50:    7801        .x      LDRB     r1,[r0,#0]
        0x08003e52:    22fe        ."      MOVS     r2,#0xfe
        0x08003e54:    400a        .@      ANDS     r2,r2,r1
        0x08003e56:    7002        .p      STRB     r2,[r0,#0]
        0x08003e58:    4770        pG      BX       lr
        0x08003e5a:    46c0        .F      MOV      r8,r8
    $d.9
    __arm_cp.4_0
        0x08003e5c:    40103016    .0.@    DCD    1074802710
    $t.6
    radar_tx_pa_on
        0x08003e60:    480a        .H      LDR      r0,[pc,#40] ; [0x8003e8c] = 0x40103015
        0x08003e62:    7841        Ax      LDRB     r1,[r0,#1]
        0x08003e64:    22df        ."      MOVS     r2,#0xdf
        0x08003e66:    400a        .@      ANDS     r2,r2,r1
        0x08003e68:    7042        Bp      STRB     r2,[r0,#1]
        0x08003e6a:    7881        .x      LDRB     r1,[r0,#2]
        0x08003e6c:    22bf        ."      MOVS     r2,#0xbf
        0x08003e6e:    4011        .@      ANDS     r1,r1,r2
        0x08003e70:    7081        .p      STRB     r1,[r0,#2]
        0x08003e72:    78c1        .x      LDRB     r1,[r0,#3]
        0x08003e74:    4011        .@      ANDS     r1,r1,r2
        0x08003e76:    70c1        .p      STRB     r1,[r0,#3]
        0x08003e78:    7801        .x      LDRB     r1,[r0,#0]
        0x08003e7a:    2280        ."      MOVS     r2,#0x80
        0x08003e7c:    430a        .C      ORRS     r2,r2,r1
        0x08003e7e:    7002        .p      STRB     r2,[r0,#0]
        0x08003e80:    7841        Ax      LDRB     r1,[r0,#1]
        0x08003e82:    2201        ."      MOVS     r2,#1
        0x08003e84:    430a        .C      ORRS     r2,r2,r1
        0x08003e86:    7042        Bp      STRB     r2,[r0,#1]
        0x08003e88:    4770        pG      BX       lr
        0x08003e8a:    46c0        .F      MOV      r8,r8
    $d.7
    __arm_cp.3_0
        0x08003e8c:    40103015    .0.@    DCD    1074802709
    $t.2
    radar_tx_profile_config
        0x08003e90:    680a        .h      LDR      r2,[r1,#0]
        0x08003e92:    1e52        R.      SUBS     r2,r2,#1
        0x08003e94:    b292        ..      UXTH     r2,r2
        0x08003e96:    794b        Ky      LDRB     r3,[r1,#5]
        0x08003e98:    07db        ..      LSLS     r3,r3,#31
        0x08003e9a:    0b5b        [.      LSRS     r3,r3,#13
        0x08003e9c:    189a        ..      ADDS     r2,r3,r2
        0x08003e9e:    7909        .y      LDRB     r1,[r1,#4]
        0x08003ea0:    0789        ..      LSLS     r1,r1,#30
        0x08003ea2:    0b89        ..      LSRS     r1,r1,#14
        0x08003ea4:    1851        Q.      ADDS     r1,r2,r1
        0x08003ea6:    0080        ..      LSLS     r0,r0,#2
        0x08003ea8:    4a01        .J      LDR      r2,[pc,#4] ; [0x8003eb0] = 0x40012900
        0x08003eaa:    5081        .P      STR      r1,[r0,r2]
        0x08003eac:    4770        pG      BX       lr
        0x08003eae:    46c0        .F      MOV      r8,r8
    $d.3
    __arm_cp.1_0
        0x08003eb0:    40012900    .).@    DCD    1073817856
    $t.64
    rf_ldo_sdm_en_clear
        0x08003eb4:    491e        .I      LDR      r1,[pc,#120] ; [0x8003f30] = 0x40103010
        0x08003eb6:    2800        .(      CMP      r0,#0
        0x08003eb8:    d007        ..      BEQ      0x8003eca ; rf_ldo_sdm_en_clear + 22
        0x08003eba:    78c8        .x      LDRB     r0,[r1,#3]
        0x08003ebc:    22bf        ."      MOVS     r2,#0xbf
        0x08003ebe:    4002        .@      ANDS     r2,r2,r0
        0x08003ec0:    70ca        .p      STRB     r2,[r1,#3]
        0x08003ec2:    7808        .x      LDRB     r0,[r1,#0]
        0x08003ec4:    22ef        ."      MOVS     r2,#0xef
        0x08003ec6:    4002        .@      ANDS     r2,r2,r0
        0x08003ec8:    700a        .p      STRB     r2,[r1,#0]
        0x08003eca:    7908        .y      LDRB     r0,[r1,#4]
        0x08003ecc:    22f7        ."      MOVS     r2,#0xf7
        0x08003ece:    4002        .@      ANDS     r2,r2,r0
        0x08003ed0:    710a        .q      STRB     r2,[r1,#4]
        0x08003ed2:    7888        .x      LDRB     r0,[r1,#2]
        0x08003ed4:    22ef        ."      MOVS     r2,#0xef
        0x08003ed6:    4002        .@      ANDS     r2,r2,r0
        0x08003ed8:    708a        .p      STRB     r2,[r1,#2]
        0x08003eda:    7948        Hy      LDRB     r0,[r1,#5]
        0x08003edc:    227f        ."      MOVS     r2,#0x7f
        0x08003ede:    4002        .@      ANDS     r2,r2,r0
        0x08003ee0:    714a        Jq      STRB     r2,[r1,#5]
        0x08003ee2:    4770        pG      BX       lr
    rf_ldo_sdm_en_set
        0x08003ee4:    4912        .I      LDR      r1,[pc,#72] ; [0x8003f30] = 0x40103010
        0x08003ee6:    78ca        .x      LDRB     r2,[r1,#3]
        0x08003ee8:    2800        .(      CMP      r0,#0
        0x08003eea:    d009        ..      BEQ      0x8003f00 ; rf_ldo_sdm_en_set + 28
        0x08003eec:    20c0        .       MOVS     r0,#0xc0
        0x08003eee:    4302        .C      ORRS     r2,r2,r0
        0x08003ef0:    70ca        .p      STRB     r2,[r1,#3]
        0x08003ef2:    7808        .x      LDRB     r0,[r1,#0]
        0x08003ef4:    2210        ."      MOVS     r2,#0x10
        0x08003ef6:    4310        .C      ORRS     r0,r0,r2
        0x08003ef8:    7008        .p      STRB     r0,[r1,#0]
        0x08003efa:    7848        Hx      LDRB     r0,[r1,#1]
        0x08003efc:    4310        .C      ORRS     r0,r0,r2
        0x08003efe:    e009        ..      B        0x8003f14 ; rf_ldo_sdm_en_set + 48
        0x08003f00:    203f        ?       MOVS     r0,#0x3f
        0x08003f02:    4002        .@      ANDS     r2,r2,r0
        0x08003f04:    70ca        .p      STRB     r2,[r1,#3]
        0x08003f06:    7808        .x      LDRB     r0,[r1,#0]
        0x08003f08:    22ef        ."      MOVS     r2,#0xef
        0x08003f0a:    4002        .@      ANDS     r2,r2,r0
        0x08003f0c:    700a        .p      STRB     r2,[r1,#0]
        0x08003f0e:    7848        Hx      LDRB     r0,[r1,#1]
        0x08003f10:    2210        ."      MOVS     r2,#0x10
        0x08003f12:    4390        .C      BICS     r0,r0,r2
        0x08003f14:    7048        Hp      STRB     r0,[r1,#1]
        0x08003f16:    7908        .y      LDRB     r0,[r1,#4]
        0x08003f18:    2218        ."      MOVS     r2,#0x18
        0x08003f1a:    4302        .C      ORRS     r2,r2,r0
        0x08003f1c:    710a        .q      STRB     r2,[r1,#4]
        0x08003f1e:    7888        .x      LDRB     r0,[r1,#2]
        0x08003f20:    2210        ."      MOVS     r2,#0x10
        0x08003f22:    4310        .C      ORRS     r0,r0,r2
        0x08003f24:    7088        .p      STRB     r0,[r1,#2]
        0x08003f26:    78c8        .x      LDRB     r0,[r1,#3]
        0x08003f28:    4310        .C      ORRS     r0,r0,r2
        0x08003f2a:    70c8        .p      STRB     r0,[r1,#3]
        0x08003f2c:    4770        pG      BX       lr
        0x08003f2e:    46c0        .F      MOV      r8,r8
    $d.63
    __arm_cp.31_0
        0x08003f30:    40103010    .0.@    DCD    1074802704
    $t
    sys_clk_disable_dma
        0x08003f34:    2001        .       MOVS     r0,#1
        0x08003f36:    43c0        .C      MVNS     r0,r0
        0x08003f38:    4918        .I      LDR      r1,[pc,#96] ; [0x8003f9c] = 0x4010501c
        0x08003f3a:    680a        .h      LDR      r2,[r1,#0]
        0x08003f3c:    4002        .@      ANDS     r2,r2,r0
        0x08003f3e:    600a        .`      STR      r2,[r1,#0]
        0x08003f40:    688a        .h      LDR      r2,[r1,#8]
        0x08003f42:    4002        .@      ANDS     r2,r2,r0
        0x08003f44:    608a        .`      STR      r2,[r1,#8]
        0x08003f46:    4770        pG      BX       lr
    sys_clk_disable_radar
        0x08003f48:    4814        .H      LDR      r0,[pc,#80] ; [0x8003f9c] = 0x4010501c
        0x08003f4a:    6801        .h      LDR      r1,[r0,#0]
        0x08003f4c:    4a03        .J      LDR      r2,[pc,#12] ; [0x8003f5c] = 0xfffffeff
        0x08003f4e:    4011        .@      ANDS     r1,r1,r2
        0x08003f50:    6001        .`      STR      r1,[r0,#0]
        0x08003f52:    6881        .h      LDR      r1,[r0,#8]
        0x08003f54:    4011        .@      ANDS     r1,r1,r2
        0x08003f56:    6081        .`      STR      r1,[r0,#8]
        0x08003f58:    4770        pG      BX       lr
        0x08003f5a:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.14_1
        0x08003f5c:    fffffeff    ....    DCD    4294967039
    $t
    sys_clk_enable_dma
        0x08003f60:    480e        .H      LDR      r0,[pc,#56] ; [0x8003f9c] = 0x4010501c
        0x08003f62:    6801        .h      LDR      r1,[r0,#0]
        0x08003f64:    2201        ."      MOVS     r2,#1
        0x08003f66:    4311        .C      ORRS     r1,r1,r2
        0x08003f68:    6001        .`      STR      r1,[r0,#0]
        0x08003f6a:    6881        .h      LDR      r1,[r0,#8]
        0x08003f6c:    4311        .C      ORRS     r1,r1,r2
        0x08003f6e:    6081        .`      STR      r1,[r0,#8]
        0x08003f70:    4770        pG      BX       lr
        0x08003f72:    46c0        .F      MOV      r8,r8
    sys_clk_enable_dualtimer
        0x08003f74:    4819        .H      LDR      r0,[pc,#100] ; [0x8003fdc] = 0x40105020
        0x08003f76:    6801        .h      LDR      r1,[r0,#0]
        0x08003f78:    2220         "      MOVS     r2,#0x20
        0x08003f7a:    4311        .C      ORRS     r1,r1,r2
        0x08003f7c:    6001        .`      STR      r1,[r0,#0]
        0x08003f7e:    6881        .h      LDR      r1,[r0,#8]
        0x08003f80:    4311        .C      ORRS     r1,r1,r2
        0x08003f82:    6081        .`      STR      r1,[r0,#8]
        0x08003f84:    4770        pG      BX       lr
        0x08003f86:    46c0        .F      MOV      r8,r8
    sys_clk_enable_radar
        0x08003f88:    2001        .       MOVS     r0,#1
        0x08003f8a:    0200        ..      LSLS     r0,r0,#8
        0x08003f8c:    4903        .I      LDR      r1,[pc,#12] ; [0x8003f9c] = 0x4010501c
        0x08003f8e:    680a        .h      LDR      r2,[r1,#0]
        0x08003f90:    4302        .C      ORRS     r2,r2,r0
        0x08003f92:    600a        .`      STR      r2,[r1,#0]
        0x08003f94:    688a        .h      LDR      r2,[r1,#8]
        0x08003f96:    4302        .C      ORRS     r2,r2,r0
        0x08003f98:    608a        .`      STR      r2,[r1,#8]
        0x08003f9a:    4770        pG      BX       lr
    $d
    __arm_cp.13_0
        0x08003f9c:    4010501c    .P.@    DCD    1074810908
    $t
    sys_clk_enable_uart0
        0x08003fa0:    480e        .H      LDR      r0,[pc,#56] ; [0x8003fdc] = 0x40105020
        0x08003fa2:    6801        .h      LDR      r1,[r0,#0]
        0x08003fa4:    2240        @"      MOVS     r2,#0x40
        0x08003fa6:    4311        .C      ORRS     r1,r1,r2
        0x08003fa8:    6001        .`      STR      r1,[r0,#0]
        0x08003faa:    6881        .h      LDR      r1,[r0,#8]
        0x08003fac:    4311        .C      ORRS     r1,r1,r2
        0x08003fae:    6081        .`      STR      r1,[r0,#8]
        0x08003fb0:    4770        pG      BX       lr
        0x08003fb2:    46c0        .F      MOV      r8,r8
    sys_clk_enable_uart1
        0x08003fb4:    4809        .H      LDR      r0,[pc,#36] ; [0x8003fdc] = 0x40105020
        0x08003fb6:    6801        .h      LDR      r1,[r0,#0]
        0x08003fb8:    2280        ."      MOVS     r2,#0x80
        0x08003fba:    4311        .C      ORRS     r1,r1,r2
        0x08003fbc:    6001        .`      STR      r1,[r0,#0]
        0x08003fbe:    6881        .h      LDR      r1,[r0,#8]
        0x08003fc0:    4311        .C      ORRS     r1,r1,r2
        0x08003fc2:    6081        .`      STR      r1,[r0,#8]
        0x08003fc4:    4770        pG      BX       lr
        0x08003fc6:    46c0        .F      MOV      r8,r8
    sys_clk_enable_uart2
        0x08003fc8:    2001        .       MOVS     r0,#1
        0x08003fca:    0200        ..      LSLS     r0,r0,#8
        0x08003fcc:    4903        .I      LDR      r1,[pc,#12] ; [0x8003fdc] = 0x40105020
        0x08003fce:    680a        .h      LDR      r2,[r1,#0]
        0x08003fd0:    4302        .C      ORRS     r2,r2,r0
        0x08003fd2:    600a        .`      STR      r2,[r1,#0]
        0x08003fd4:    688a        .h      LDR      r2,[r1,#8]
        0x08003fd6:    4302        .C      ORRS     r2,r2,r0
        0x08003fd8:    608a        .`      STR      r2,[r1,#8]
        0x08003fda:    4770        pG      BX       lr
    $d
    __arm_cp.33_0
        0x08003fdc:    40105020     P.@    DCD    1074810912
    $t
    sys_clk_sdm_inv_set
        0x08003fe0:    4904        .I      LDR      r1,[pc,#16] ; [0x8003ff4] = 0x40105004
        0x08003fe2:    680a        .h      LDR      r2,[r1,#0]
        0x08003fe4:    2308        .#      MOVS     r3,#8
        0x08003fe6:    439a        .C      BICS     r2,r2,r3
        0x08003fe8:    07c0        ..      LSLS     r0,r0,#31
        0x08003fea:    0f00        ..      LSRS     r0,r0,#28
        0x08003fec:    1810        ..      ADDS     r0,r2,r0
        0x08003fee:    6008        .`      STR      r0,[r1,#0]
        0x08003ff0:    4770        pG      BX       lr
        0x08003ff2:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.11_0
        0x08003ff4:    40105004    .P.@    DCD    1074810884
    $t
    timer_isr
        0x08003ff8:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x08003ffa:    00c4        ..      LSLS     r4,r0,#3
        0x08003ffc:    4d12        .M      LDR      r5,[pc,#72] ; [0x8004048] = 0x200015e4
        0x08003ffe:    5929        )Y      LDR      r1,[r5,r4]
        0x08004000:    2900        .)      CMP      r1,#0
        0x08004002:    d001        ..      BEQ      0x8004008 ; timer_isr + 16
        0x08004004:    2000        .       MOVS     r0,#0
        0x08004006:    4788        .G      BLX      r1
        0x08004008:    1928        (.      ADDS     r0,r5,r4
        0x0800400a:    6840        @h      LDR      r0,[r0,#4]
        0x0800400c:    2101        .!      MOVS     r1,#1
        0x0800400e:    60c1        .`      STR      r1,[r0,#0xc]
        0x08004010:    bdb0        ..      POP      {r4,r5,r7,pc}
        0x08004012:    46c0        .F      MOV      r8,r8
    timer_start
        0x08004014:    00c0        ..      LSLS     r0,r0,#3
        0x08004016:    490c        .I      LDR      r1,[pc,#48] ; [0x8004048] = 0x200015e4
        0x08004018:    1808        ..      ADDS     r0,r1,r0
        0x0800401a:    6840        @h      LDR      r0,[r0,#4]
        0x0800401c:    6801        .h      LDR      r1,[r0,#0]
        0x0800401e:    2201        ."      MOVS     r2,#1
        0x08004020:    430a        .C      ORRS     r2,r2,r1
        0x08004022:    6002        .`      STR      r2,[r0,#0]
        0x08004024:    4770        pG      BX       lr
        0x08004026:    46c0        .F      MOV      r8,r8
    timer_stop
        0x08004028:    00c0        ..      LSLS     r0,r0,#3
        0x0800402a:    4907        .I      LDR      r1,[pc,#28] ; [0x8004048] = 0x200015e4
        0x0800402c:    1808        ..      ADDS     r0,r1,r0
        0x0800402e:    6840        @h      LDR      r0,[r0,#4]
        0x08004030:    6801        .h      LDR      r1,[r0,#0]
        0x08004032:    2201        ."      MOVS     r2,#1
        0x08004034:    4391        .C      BICS     r1,r1,r2
        0x08004036:    6001        .`      STR      r1,[r0,#0]
        0x08004038:    4770        pG      BX       lr
        0x0800403a:    46c0        .F      MOV      r8,r8
    timer_value_set
        0x0800403c:    00c0        ..      LSLS     r0,r0,#3
        0x0800403e:    4a02        .J      LDR      r2,[pc,#8] ; [0x8004048] = 0x200015e4
        0x08004040:    1810        ..      ADDS     r0,r2,r0
        0x08004042:    6840        @h      LDR      r0,[r0,#4]
        0x08004044:    6041        A`      STR      r1,[r0,#4]
        0x08004046:    4770        pG      BX       lr
    $d
    __arm_cp.6_0
        0x08004048:    200015e4    ...     DCD    536876516
    $t
    uart_baudrate_set
        0x0800404c:    b5f0        ..      PUSH     {r4-r7,lr}
        0x0800404e:    b081        ..      SUB      sp,sp,#4
        0x08004050:    460c        .F      MOV      r4,r1
        0x08004052:    0080        ..      LSLS     r0,r0,#2
        0x08004054:    495e        ^I      LDR      r1,[pc,#376] ; [0x80041d0] = 0x800454c
        0x08004056:    580e        .X      LDR      r6,[r1,r0]
        0x08004058:    f7fcfda6    ....    BL       clk_mcu_get ; 0x8000ba8
        0x0800405c:    68f1        .h      LDR      r1,[r6,#0xc]
        0x0800405e:    2780        .'      MOVS     r7,#0x80
        0x08004060:    4339        9C      ORRS     r1,r1,r7
        0x08004062:    60f1        .`      STR      r1,[r6,#0xc]
        0x08004064:    0905        ..      LSRS     r5,r0,#4
        0x08004066:    4628        (F      MOV      r0,r5
        0x08004068:    4621        !F      MOV      r1,r4
        0x0800406a:    f7fcfaa3    ....    BL       __aeabi_uidiv ; 0x80005b4
        0x0800406e:    b2c1        ..      UXTB     r1,r0
        0x08004070:    6031        1`      STR      r1,[r6,#0]
        0x08004072:    0a01        ..      LSRS     r1,r0,#8
        0x08004074:    6071        q`      STR      r1,[r6,#4]
        0x08004076:    4360        `C      MULS     r0,r4,r0
        0x08004078:    1a28        (.      SUBS     r0,r5,r0
        0x0800407a:    0180        ..      LSLS     r0,r0,#6
        0x0800407c:    4621        !F      MOV      r1,r4
        0x0800407e:    f7fcfa99    ....    BL       __aeabi_uidiv ; 0x80005b4
        0x08004082:    21c0        .!      MOVS     r1,#0xc0
        0x08004084:    5070        pP      STR      r0,[r6,r1]
        0x08004086:    68f0        .h      LDR      r0,[r6,#0xc]
        0x08004088:    43b8        .C      BICS     r0,r0,r7
        0x0800408a:    60f0        .`      STR      r0,[r6,#0xc]
        0x0800408c:    b001        ..      ADD      sp,sp,#4
        0x0800408e:    bdf0        ..      POP      {r4-r7,pc}
    uart_data_width_set
        0x08004090:    2203        ."      MOVS     r2,#3
        0x08004092:    4011        .@      ANDS     r1,r1,r2
        0x08004094:    0080        ..      LSLS     r0,r0,#2
        0x08004096:    4b4e        NK      LDR      r3,[pc,#312] ; [0x80041d0] = 0x800454c
        0x08004098:    5818        .X      LDR      r0,[r3,r0]
        0x0800409a:    68c3        .h      LDR      r3,[r0,#0xc]
        0x0800409c:    4393        .C      BICS     r3,r3,r2
        0x0800409e:    1859        Y.      ADDS     r1,r3,r1
        0x080040a0:    60c1        .`      STR      r1,[r0,#0xc]
        0x080040a2:    4770        pG      BX       lr
    uart_fifo_init
        0x080040a4:    0080        ..      LSLS     r0,r0,#2
        0x080040a6:    4a4a        JJ      LDR      r2,[pc,#296] ; [0x80041d0] = 0x800454c
        0x080040a8:    5810        .X      LDR      r0,[r2,r0]
        0x080040aa:    7809        .x      LDRB     r1,[r1,#0]
        0x080040ac:    2201        ."      MOVS     r2,#1
        0x080040ae:    400a        .@      ANDS     r2,r2,r1
        0x080040b0:    00c9        ..      LSLS     r1,r1,#3
        0x080040b2:    1889        ..      ADDS     r1,r1,r2
        0x080040b4:    22f1        ."      MOVS     r2,#0xf1
        0x080040b6:    400a        .@      ANDS     r2,r2,r1
        0x080040b8:    6082        .`      STR      r2,[r0,#8]
        0x080040ba:    4770        pG      BX       lr
    uart_get_dr_addr
        0x080040bc:    0080        ..      LSLS     r0,r0,#2
        0x080040be:    4944        DI      LDR      r1,[pc,#272] ; [0x80041d0] = 0x800454c
        0x080040c0:    5808        .X      LDR      r0,[r1,r0]
        0x080040c2:    4770        pG      BX       lr
    uart_isr
        0x080040c4:    b580        ..      PUSH     {r7,lr}
        0x080040c6:    b082        ..      SUB      sp,sp,#8
        0x080040c8:    0081        ..      LSLS     r1,r0,#2
        0x080040ca:    4a41        AJ      LDR      r2,[pc,#260] ; [0x80041d0] = 0x800454c
        0x080040cc:    5851        QX      LDR      r1,[r2,r1]
        0x080040ce:    688b        .h      LDR      r3,[r1,#8]
        0x080040d0:    2200        ."      MOVS     r2,#0
        0x080040d2:    9201        ..      STR      r2,[sp,#4]
        0x080040d4:    220f        ."      MOVS     r2,#0xf
        0x080040d6:    401a        .@      ANDS     r2,r2,r3
        0x080040d8:    2a0c        .*      CMP      r2,#0xc
        0x080040da:    d831        1.      BHI      0x8004140 ; uart_isr + 124
        0x080040dc:    447a        zD      ADD      r2,r2,pc
        0x080040de:    7912        .y      LDRB     r2,[r2,#4]
        0x080040e0:    0052        R.      LSLS     r2,r2,#1
        0x080040e2:    4497        .D      ADD      pc,pc,r2
    $d
        0x080040e4:    2d182d06    .-.-    DCD    756559110
        0x080040e8:    231d2d0c    .-.#    DCD    589114636
        0x080040ec:    2d2d2d2d    ----    DCD    757935405
        0x080040f0:    0012        ..      DCW    18
    $t
        0x080040f2:    2118        .!      MOVS     r1,#0x18
        0x080040f4:    4341        AC      MULS     r1,r0,r1
        0x080040f6:    4813        .H      LDR      r0,[pc,#76] ; [0x8004144] = 0x200019fc
        0x080040f8:    1840        @.      ADDS     r0,r0,r1
        0x080040fa:    6900        .i      LDR      r0,[r0,#0x10]
        0x080040fc:    e01d        ..      B        0x800413a ; uart_isr + 118
        0x080040fe:    2118        .!      MOVS     r1,#0x18
        0x08004100:    4341        AC      MULS     r1,r0,r1
        0x08004102:    4810        .H      LDR      r0,[pc,#64] ; [0x8004144] = 0x200019fc
        0x08004104:    1840        @.      ADDS     r0,r0,r1
        0x08004106:    6840        @h      LDR      r0,[r0,#4]
        0x08004108:    e017        ..      B        0x800413a ; uart_isr + 118
        0x0800410a:    2118        .!      MOVS     r1,#0x18
        0x0800410c:    4341        AC      MULS     r1,r0,r1
        0x0800410e:    480d        .H      LDR      r0,[pc,#52] ; [0x8004144] = 0x200019fc
        0x08004110:    1840        @.      ADDS     r0,r0,r1
        0x08004112:    6880        .h      LDR      r0,[r0,#8]
        0x08004114:    e011        ..      B        0x800413a ; uart_isr + 118
        0x08004116:    2118        .!      MOVS     r1,#0x18
        0x08004118:    4341        AC      MULS     r1,r0,r1
        0x0800411a:    480a        .H      LDR      r0,[pc,#40] ; [0x8004144] = 0x200019fc
        0x0800411c:    5840        @X      LDR      r0,[r0,r1]
        0x0800411e:    e00c        ..      B        0x800413a ; uart_isr + 118
        0x08004120:    2118        .!      MOVS     r1,#0x18
        0x08004122:    4341        AC      MULS     r1,r0,r1
        0x08004124:    4807        .H      LDR      r0,[pc,#28] ; [0x8004144] = 0x200019fc
        0x08004126:    1840        @.      ADDS     r0,r0,r1
        0x08004128:    68c0        .h      LDR      r0,[r0,#0xc]
        0x0800412a:    e006        ..      B        0x800413a ; uart_isr + 118
        0x0800412c:    6fc9        .o      LDR      r1,[r1,#0x7c]
        0x0800412e:    9101        ..      STR      r1,[sp,#4]
        0x08004130:    2118        .!      MOVS     r1,#0x18
        0x08004132:    4341        AC      MULS     r1,r0,r1
        0x08004134:    4803        .H      LDR      r0,[pc,#12] ; [0x8004144] = 0x200019fc
        0x08004136:    1840        @.      ADDS     r0,r0,r1
        0x08004138:    6940        @i      LDR      r0,[r0,#0x14]
        0x0800413a:    2800        .(      CMP      r0,#0
        0x0800413c:    d000        ..      BEQ      0x8004140 ; uart_isr + 124
        0x0800413e:    4780        .G      BLX      r0
        0x08004140:    b002        ..      ADD      sp,sp,#8
        0x08004142:    bd80        ..      POP      {r7,pc}
    $d
    __arm_cp.14_1
        0x08004144:    200019fc    ...     DCD    536877564
    $t
    uart_parity_set
        0x08004148:    0080        ..      LSLS     r0,r0,#2
        0x0800414a:    4a21        !J      LDR      r2,[pc,#132] ; [0x80041d0] = 0x800454c
        0x0800414c:    5810        .X      LDR      r0,[r2,r0]
        0x0800414e:    68c2        .h      LDR      r2,[r0,#0xc]
        0x08004150:    2900        .)      CMP      r1,#0
        0x08004152:    d003        ..      BEQ      0x800415c ; uart_parity_set + 20
        0x08004154:    2902        .)      CMP      r1,#2
        0x08004156:    d106        ..      BNE      0x8004166 ; uart_parity_set + 30
        0x08004158:    2108        .!      MOVS     r1,#8
        0x0800415a:    e002        ..      B        0x8004162 ; uart_parity_set + 26
        0x0800415c:    2108        .!      MOVS     r1,#8
        0x0800415e:    430a        .C      ORRS     r2,r2,r1
        0x08004160:    2110        .!      MOVS     r1,#0x10
        0x08004162:    438a        .C      BICS     r2,r2,r1
        0x08004164:    e001        ..      B        0x800416a ; uart_parity_set + 34
        0x08004166:    2118        .!      MOVS     r1,#0x18
        0x08004168:    430a        .C      ORRS     r2,r2,r1
        0x0800416a:    60c2        .`      STR      r2,[r0,#0xc]
        0x0800416c:    4770        pG      BX       lr
        0x0800416e:    46c0        .F      MOV      r8,r8
    uart_rx_fifo_clr
        0x08004170:    0080        ..      LSLS     r0,r0,#2
        0x08004172:    4917        .I      LDR      r1,[pc,#92] ; [0x80041d0] = 0x800454c
        0x08004174:    5808        .X      LDR      r0,[r1,r0]
        0x08004176:    2188        .!      MOVS     r1,#0x88
        0x08004178:    5842        BX      LDR      r2,[r0,r1]
        0x0800417a:    2302        .#      MOVS     r3,#2
        0x0800417c:    4313        .C      ORRS     r3,r3,r2
        0x0800417e:    5043        CP      STR      r3,[r0,r1]
        0x08004180:    4770        pG      BX       lr
        0x08004182:    46c0        .F      MOV      r8,r8
    uart_send_byte
        0x08004184:    0080        ..      LSLS     r0,r0,#2
        0x08004186:    4a12        .J      LDR      r2,[pc,#72] ; [0x80041d0] = 0x800454c
        0x08004188:    5810        .X      LDR      r0,[r2,r0]
        0x0800418a:    6fc2        .o      LDR      r2,[r0,#0x7c]
        0x0800418c:    0792        ..      LSLS     r2,r2,#30
        0x0800418e:    d5fc        ..      BPL      0x800418a ; uart_send_byte + 6
        0x08004190:    6001        .`      STR      r1,[r0,#0]
        0x08004192:    4608        .F      MOV      r0,r1
        0x08004194:    4770        pG      BX       lr
        0x08004196:    46c0        .F      MOV      r8,r8
    uart_set_dma_mode
        0x08004198:    0080        ..      LSLS     r0,r0,#2
        0x0800419a:    4a0d        .J      LDR      r2,[pc,#52] ; [0x80041d0] = 0x800454c
        0x0800419c:    5810        .X      LDR      r0,[r2,r0]
        0x0800419e:    2294        ."      MOVS     r2,#0x94
        0x080041a0:    5081        .P      STR      r1,[r0,r2]
        0x080041a2:    4770        pG      BX       lr
    uart_stop_bits_set
        0x080041a4:    1e4a        J.      SUBS     r2,r1,#1
        0x080041a6:    4191        .A      SBCS     r1,r1,r2
        0x080041a8:    0089        ..      LSLS     r1,r1,#2
        0x080041aa:    0080        ..      LSLS     r0,r0,#2
        0x080041ac:    4a08        .J      LDR      r2,[pc,#32] ; [0x80041d0] = 0x800454c
        0x080041ae:    5810        .X      LDR      r0,[r2,r0]
        0x080041b0:    68c2        .h      LDR      r2,[r0,#0xc]
        0x080041b2:    2304        .#      MOVS     r3,#4
        0x080041b4:    439a        .C      BICS     r2,r2,r3
        0x080041b6:    1851        Q.      ADDS     r1,r2,r1
        0x080041b8:    60c1        .`      STR      r1,[r0,#0xc]
        0x080041ba:    4770        pG      BX       lr
    uart_tx_fifo_clr
        0x080041bc:    0080        ..      LSLS     r0,r0,#2
        0x080041be:    4904        .I      LDR      r1,[pc,#16] ; [0x80041d0] = 0x800454c
        0x080041c0:    5808        .X      LDR      r0,[r1,r0]
        0x080041c2:    2188        .!      MOVS     r1,#0x88
        0x080041c4:    5842        BX      LDR      r2,[r0,r1]
        0x080041c6:    2304        .#      MOVS     r3,#4
        0x080041c8:    4313        .C      ORRS     r3,r3,r2
        0x080041ca:    5043        CP      STR      r3,[r0,r1]
        0x080041cc:    4770        pG      BX       lr
        0x080041ce:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.16_0
        0x080041d0:    0800454c    LE..    DCD    134235468
    $t
    wait_output_dma_done
        0x080041d4:    b510        ..      PUSH     {r4,lr}
        0x080041d6:    4c08        .L      LDR      r4,[pc,#32] ; [0x80041f8] = 0x20001aa0
        0x080041d8:    6920         i      LDR      r0,[r4,#0x10]
        0x080041da:    f7fdfe21    ..!.    BL       hal_dma_get_state ; 0x8001e20
        0x080041de:    2802        .(      CMP      r0,#2
        0x080041e0:    d103        ..      BNE      0x80041ea ; wait_output_dma_done + 22
        0x080041e2:    6920         i      LDR      r0,[r4,#0x10]
        0x080041e4:    2164        d!      MOVS     r1,#0x64
        0x080041e6:    f7fef87f    ....    BL       hal_dma_poll_transfer ; 0x80022e8
        0x080041ea:    6920         i      LDR      r0,[r4,#0x10]
        0x080041ec:    f7fdfe18    ....    BL       hal_dma_get_state ; 0x8001e20
        0x080041f0:    2801        .(      CMP      r0,#1
        0x080041f2:    d1fa        ..      BNE      0x80041ea ; wait_output_dma_done + 22
        0x080041f4:    bd10        ..      POP      {r4,pc}
        0x080041f6:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.1_0
        0x080041f8:    20001aa0    ...     DCD    536877728
    $t
    winCfgInit
        0x080041fc:    b5f0        ..      PUSH     {r4-r7,lr}
        0x080041fe:    2200        ."      MOVS     r2,#0
        0x08004200:    43d1        .C      MVNS     r1,r2
        0x08004202:    2800        .(      CMP      r0,#0
        0x08004204:    d024        $.      BEQ      0x8004250 ; winCfgInit + 84
        0x08004206:    6846        Fh      LDR      r6,[r0,#4]
        0x08004208:    0b33        3.      LSRS     r3,r6,#12
        0x0800420a:    4c12        .L      LDR      r4,[pc,#72] ; [0x8004254] = 0x40011
        0x0800420c:    42a3        .B      CMP      r3,r4
        0x0800420e:    d11f        ..      BNE      0x8004250 ; winCfgInit + 84
        0x08004210:    7844        Dx      LDRB     r4,[r0,#1]
        0x08004212:    2706        .'      MOVS     r7,#6
        0x08004214:    2520         %      MOVS     r5,#0x20
        0x08004216:    4b10        .K      LDR      r3,[pc,#64] ; [0x8004258] = 0x40010004
        0x08004218:    2c01        .,      CMP      r4,#1
        0x0800421a:    d004        ..      BEQ      0x8004226 ; winCfgInit + 42
        0x0800421c:    2c03        .,      CMP      r4,#3
        0x0800421e:    d005        ..      BEQ      0x800422c ; winCfgInit + 48
        0x08004220:    2c02        .,      CMP      r4,#2
        0x08004222:    d115        ..      BNE      0x8004250 ; winCfgInit + 84
        0x08004224:    1d1b        ..      ADDS     r3,r3,#4
        0x08004226:    463c        <F      MOV      r4,r7
        0x08004228:    4f0c        .O      LDR      r7,[pc,#48] ; [0x800425c] = 0xfffe001f
        0x0800422a:    e004        ..      B        0x8004236 ; winCfgInit + 58
        0x0800422c:    2101        .!      MOVS     r1,#1
        0x0800422e:    020d        ..      LSLS     r5,r1,#8
        0x08004230:    3310        .3      ADDS     r3,r3,#0x10
        0x08004232:    2409        .$      MOVS     r4,#9
        0x08004234:    4f0a        .O      LDR      r7,[pc,#40] ; [0x8004260] = 0xfff000ff
        0x08004236:    0531        1.      LSLS     r1,r6,#20
        0x08004238:    0d49        I.      LSRS     r1,r1,#21
        0x0800423a:    7800        .x      LDRB     r0,[r0,#0]
        0x0800423c:    2800        .(      CMP      r0,#0
        0x0800423e:    d100        ..      BNE      0x8004242 ; winCfgInit + 70
        0x08004240:    4605        .F      MOV      r5,r0
        0x08004242:    6818        .h      LDR      r0,[r3,#0]
        0x08004244:    4038        8@      ANDS     r0,r0,r7
        0x08004246:    4328        (C      ORRS     r0,r0,r5
        0x08004248:    40a1        .@      LSLS     r1,r1,r4
        0x0800424a:    4301        .C      ORRS     r1,r1,r0
        0x0800424c:    6019        .`      STR      r1,[r3,#0]
        0x0800424e:    4611        .F      MOV      r1,r2
        0x08004250:    4608        .F      MOV      r0,r1
        0x08004252:    bdf0        ..      POP      {r4-r7,pc}
    $d
    __arm_cp.0_0
        0x08004254:    00040011    ....    DCD    262161
    __arm_cp.0_1
        0x08004258:    40010004    ...@    DCD    1073807364
    __arm_cp.0_2
        0x0800425c:    fffe001f    ....    DCD    4294836255
    __arm_cp.0_3
        0x08004260:    fff000ff    ....    DCD    4293918975
    $t
    write_data_frame_header
        0x08004264:    b5f0        ..      PUSH     {r4-r7,lr}
        0x08004266:    b081        ..      SUB      sp,sp,#4
        0x08004268:    4604        .F      MOV      r4,r0
        0x0800426a:    2500        .%      MOVS     r5,#0
        0x0800426c:    72c5        .r      STRB     r5,[r0,#0xb]
        0x0800426e:    7285        .r      STRB     r5,[r0,#0xa]
        0x08004270:    7245        Er      STRB     r5,[r0,#9]
        0x08004272:    7205        .r      STRB     r5,[r0,#8]
        0x08004274:    2008        .       MOVS     r0,#8
        0x08004276:    71e0        .q      STRB     r0,[r4,#7]
        0x08004278:    2046        F       MOVS     r0,#0x46
        0x0800427a:    71a0        .q      STRB     r0,[r4,#6]
        0x0800427c:    7165        eq      STRB     r5,[r4,#5]
        0x0800427e:    263c        <&      MOVS     r6,#0x3c
        0x08004280:    7126        &q      STRB     r6,[r4,#4]
        0x08004282:    207f        .       MOVS     r0,#0x7f
        0x08004284:    7060        `p      STRB     r0,[r4,#1]
        0x08004286:    20ff        .       MOVS     r0,#0xff
        0x08004288:    7020         p      STRB     r0,[r4,#0]
        0x0800428a:    2119        .!      MOVS     r1,#0x19
        0x0800428c:    74a1        .t      STRB     r1,[r4,#0x12]
        0x0800428e:    7465        et      STRB     r5,[r4,#0x11]
        0x08004290:    7420         t      STRB     r0,[r4,#0x10]
        0x08004292:    2701        .'      MOVS     r7,#1
        0x08004294:    73e7        .s      STRB     r7,[r4,#0xf]
        0x08004296:    2002        .       MOVS     r0,#2
        0x08004298:    73a0        .s      STRB     r0,[r4,#0xe]
        0x0800429a:    7360        `s      STRB     r0,[r4,#0xd]
        0x0800429c:    7327        's      STRB     r7,[r4,#0xc]
        0x0800429e:    2120         !      MOVS     r1,#0x20
        0x080042a0:    70e1        .p      STRB     r1,[r4,#3]
        0x080042a2:    70a0        .p      STRB     r0,[r4,#2]
        0x080042a4:    4620         F      MOV      r0,r4
        0x080042a6:    3013        .0      ADDS     r0,r0,#0x13
        0x080042a8:    2121        !!      MOVS     r1,#0x21
        0x080042aa:    f7fcf97e    ..~.    BL       __aeabi_memclr ; 0x80005aa
        0x080042ae:    2040        @       MOVS     r0,#0x40
        0x080042b0:    2180        .!      MOVS     r1,#0x80
        0x080042b2:    5421        !T      STRB     r1,[r4,r0]
        0x080042b4:    203e        >       MOVS     r0,#0x3e
        0x080042b6:    5425        %T      STRB     r5,[r4,r0]
        0x080042b8:    55a5        .U      STRB     r5,[r4,r6]
        0x080042ba:    203a        :       MOVS     r0,#0x3a
        0x080042bc:    5425        %T      STRB     r5,[r4,r0]
        0x080042be:    2038        8       MOVS     r0,#0x38
        0x080042c0:    2110        .!      MOVS     r1,#0x10
        0x080042c2:    5421        !T      STRB     r1,[r4,r0]
        0x080042c4:    2134        4!      MOVS     r1,#0x34
        0x080042c6:    20c4        .       MOVS     r0,#0xc4
        0x080042c8:    5460        `T      STRB     r0,[r4,r1]
        0x080042ca:    4621        !F      MOV      r1,r4
        0x080042cc:    3134        41      ADDS     r1,r1,#0x34
        0x080042ce:    77cd        .w      STRB     r5,[r1,#0x1f]
        0x080042d0:    778d        .w      STRB     r5,[r1,#0x1e]
        0x080042d2:    774d        Mw      STRB     r5,[r1,#0x1d]
        0x080042d4:    2264        d"      MOVS     r2,#0x64
        0x080042d6:    770a        .w      STRB     r2,[r1,#0x1c]
        0x080042d8:    227d        }"      MOVS     r2,#0x7d
        0x080042da:    00d2        ..      LSLS     r2,r2,#3
        0x080042dc:    0a13        ..      LSRS     r3,r2,#8
        0x080042de:    76cb        .v      STRB     r3,[r1,#0x1b]
        0x080042e0:    768a        .v      STRB     r2,[r1,#0x1a]
        0x080042e2:    764b        Kv      STRB     r3,[r1,#0x19]
        0x080042e4:    760a        .v      STRB     r2,[r1,#0x18]
        0x080042e6:    2227        '"      MOVS     r2,#0x27
        0x080042e8:    0192        ..      LSLS     r2,r2,#6
        0x080042ea:    0a13        ..      LSRS     r3,r2,#8
        0x080042ec:    75cb        .u      STRB     r3,[r1,#0x17]
        0x080042ee:    758a        .u      STRB     r2,[r1,#0x16]
        0x080042f0:    754d        Mu      STRB     r5,[r1,#0x15]
        0x080042f2:    750f        .u      STRB     r7,[r1,#0x14]
        0x080042f4:    74cb        .t      STRB     r3,[r1,#0x13]
        0x080042f6:    1d12        ..      ADDS     r2,r2,#4
        0x080042f8:    748a        .t      STRB     r2,[r1,#0x12]
        0x080042fa:    2255        U"      MOVS     r2,#0x55
        0x080042fc:    744a        Jt      STRB     r2,[r1,#0x11]
        0x080042fe:    22f0        ."      MOVS     r2,#0xf0
        0x08004300:    740a        .t      STRB     r2,[r1,#0x10]
        0x08004302:    4622        "F      MOV      r2,r4
        0x08004304:    3240        @2      ADDS     r2,r2,#0x40
        0x08004306:    70d5        .p      STRB     r5,[r2,#3]
        0x08004308:    2398        .#      MOVS     r3,#0x98
        0x0800430a:    7093        .p      STRB     r3,[r2,#2]
        0x0800430c:    2396        .#      MOVS     r3,#0x96
        0x0800430e:    7053        Sp      STRB     r3,[r2,#1]
        0x08004310:    4622        "F      MOV      r2,r4
        0x08004312:    323e        >2      ADDS     r2,r2,#0x3e
        0x08004314:    7055        Up      STRB     r5,[r2,#1]
        0x08004316:    4622        "F      MOV      r2,r4
        0x08004318:    323c        <2      ADDS     r2,r2,#0x3c
        0x0800431a:    7055        Up      STRB     r5,[r2,#1]
        0x0800431c:    4622        "F      MOV      r2,r4
        0x0800431e:    323a        :2      ADDS     r2,r2,#0x3a
        0x08004320:    7057        Wp      STRB     r7,[r2,#1]
        0x08004322:    4622        "F      MOV      r2,r4
        0x08004324:    3238        82      ADDS     r2,r2,#0x38
        0x08004326:    7055        Up      STRB     r5,[r2,#1]
        0x08004328:    70ce        .p      STRB     r6,[r1,#3]
        0x0800432a:    7088        .p      STRB     r0,[r1,#2]
        0x0800432c:    704e        Np      STRB     r6,[r1,#1]
        0x0800432e:    7567        gu      STRB     r7,[r4,#0x15]
        0x08004330:    b001        ..      ADD      sp,sp,#4
        0x08004332:    bdf0        ..      POP      {r4-r7,pc}
    xtal_freq_get
        0x08004334:    4802        .H      LDR      r0,[pc,#8] ; [0x8004340] = 0x20001a4d
        0x08004336:    7800        .x      LDRB     r0,[r0,#0]
        0x08004338:    0080        ..      LSLS     r0,r0,#2
        0x0800433a:    4902        .I      LDR      r1,[pc,#8] ; [0x8004344] = 0x8004534
        0x0800433c:    5808        .X      LDR      r0,[r1,r0]
        0x0800433e:    4770        pG      BX       lr
    $d
    __arm_cp.3_0
        0x08004340:    20001a4d    M..     DCD    536877645
    __arm_cp.3_1
        0x08004344:    08004534    4E..    DCD    134235444
    $t
    $Ven$TT$L$$critical_section_start
        0x08004348:    b403        ..      PUSH     {r0,r1}
        0x0800434a:    4801        .H      LDR      r0,[pc,#4] ; [0x8004350] = 0x20001075
        0x0800434c:    9001        ..      STR      r0,[sp,#4]
        0x0800434e:    bd01        ..      POP      {r0,pc}
    $d
        0x08004350:    20001075    u..     DCD    536875125
    $t
    $Ven$TT$L$$critical_section_end
        0x08004354:    b403        ..      PUSH     {r0,r1}
        0x08004356:    4801        .H      LDR      r0,[pc,#4] ; [0x800435c] = 0x20001099
        0x08004358:    9001        ..      STR      r0,[sp,#4]
        0x0800435a:    bd01        ..      POP      {r0,pc}
    $d
        0x0800435c:    20001099    ...     DCD    536875161
    $t
    $Ven$TT$L$$spi_flash_init
        0x08004360:    b403        ..      PUSH     {r0,r1}
        0x08004362:    4801        .H      LDR      r0,[pc,#4] ; [0x8004368] = 0x20001455
        0x08004364:    9001        ..      STR      r0,[sp,#4]
        0x08004366:    bd01        ..      POP      {r0,pc}
    $d
        0x08004368:    20001455    U..     DCD    536876117
    $t
    $Ven$TT$L$$radar_drv_get_uuid
        0x0800436c:    b403        ..      PUSH     {r0,r1}
        0x0800436e:    4801        .H      LDR      r0,[pc,#4] ; [0x8004374] = 0x20001419
        0x08004370:    9001        ..      STR      r0,[sp,#4]
        0x08004372:    bd01        ..      POP      {r0,pc}
    $d
        0x08004374:    20001419    ...     DCD    536876057
    $d.realdata
        0x08004378:    40010000    ...@    DCD    1073807360
        0x0800437c:    40010008    ...@    DCD    1073807368
        0x08004380:    4001000c    ...@    DCD    1073807372
        0x08004384:    02070100    ....    DCD    34013440
        0x08004388:    00070204    ....    DCD    459268
        0x0800438c:    00000000    ....    DCD    0
        0x08004390:    00000000    ....    DCD    0
        0x08004394:    00000000    ....    DCD    0
        0x08004398:    00000000    ....    DCD    0
        0x0800439c:    00000000    ....    DCD    0
        0x080043a0:    00000000    ....    DCD    0
        0x080043a4:    00000000    ....    DCD    0
        0x080043a8:    00000000    ....    DCD    0
        0x080043ac:    00000000    ....    DCD    0
        0x080043b0:    00000000    ....    DCD    0
        0x080043b4:    00000000    ....    DCD    0
        0x080043b8:    00000000    ....    DCD    0
        0x080043bc:    00000000    ....    DCD    0
        0x080043c0:    00000000    ....    DCD    0
        0x080043c4:    00000000    ....    DCD    0
        0x080043c8:    00000000    ....    DCD    0
        0x080043cc:    00000000    ....    DCD    0
        0x080043d0:    00000000    ....    DCD    0
        0x080043d4:    00000000    ....    DCD    0
        0x080043d8:    00000000    ....    DCD    0
        0x080043dc:    00000000    ....    DCD    0
        0x080043e0:    00000000    ....    DCD    0
        0x080043e4:    00000000    ....    DCD    0
        0x080043e8:    00000000    ....    DCD    0
        0x080043ec:    00000000    ....    DCD    0
        0x080043f0:    00000000    ....    DCD    0
        0x080043f4:    00000000    ....    DCD    0
        0x080043f8:    00000000    ....    DCD    0
        0x080043fc:    00000000    ....    DCD    0
        0x08004400:    00000000    ....    DCD    0
        0x08004404:    00000000    ....    DCD    0
        0x08004408:    00000000    ....    DCD    0
        0x0800440c:    00000000    ....    DCD    0
        0x08004410:    00000000    ....    DCD    0
        0x08004414:    00000000    ....    DCD    0
        0x08004418:    00000000    ....    DCD    0
        0x0800441c:    00000000    ....    DCD    0
        0x08004420:    00000000    ....    DCD    0
        0x08004424:    00000000    ....    DCD    0
        0x08004428:    00000000    ....    DCD    0
        0x0800442c:    00000000    ....    DCD    0
        0x08004430:    00000000    ....    DCD    0
        0x08004434:    00005dc8    .]..    DCD    24008
        0x08004438:    00000010    ....    DCD    16
        0x0800443c:    00000001    ....    DCD    1
        0x08004440:    0000006c    l...    DCD    108
        0x08004444:    00000873    s...    DCD    2163
        0x08004448:    000003d2    ....    DCD    978
        0x0800444c:    00000000    ....    DCD    0
        0x08004450:    00000000    ....    DCD    0
        0x08004454:    00000000    ....    DCD    0
        0x08004458:    00000000    ....    DCD    0
        0x0800445c:    00000001    ....    DCD    1
        0x08004460:    00000002    ....    DCD    2
        0x08004464:    00000000    ....    DCD    0
        0x08004468:    00000000    ....    DCD    0
        0x0800446c:    00000000    ....    DCD    0
        0x08004470:    00000000    ....    DCD    0
        0x08004474:    00000000    ....    DCD    0
        0x08004478:    00000000    ....    DCD    0
        0x0800447c:    00000000    ....    DCD    0
        0x08004480:    00000000    ....    DCD    0
        0x08004484:    00000000    ....    DCD    0
        0x08004488:    00000000    ....    DCD    0
        0x0800448c:    00000000    ....    DCD    0
        0x08004490:    00000000    ....    DCD    0
        0x08004494:    00000000    ....    DCD    0
        0x08004498:    00000000    ....    DCD    0
        0x0800449c:    02020707    ....    DCD    33687303
        0x080044a0:    00000001    ....    DCD    1
        0x080044a4:    00000064    d...    DCD    100
        0x080044a8:    00000000    ....    DCD    0
        0x080044ac:    00000000    ....    DCD    0
        0x080044b0:    00000000    ....    DCD    0
        0x080044b4:    00000000    ....    DCD    0
        0x080044b8:    00000000    ....    DCD    0
        0x080044bc:    00000000    ....    DCD    0
        0x080044c0:    00000000    ....    DCD    0
        0x080044c4:    00000000    ....    DCD    0
        0x080044c8:    00000000    ....    DCD    0
        0x080044cc:    00000000    ....    DCD    0
        0x080044d0:    00000000    ....    DCD    0
        0x080044d4:    00000000    ....    DCD    0
        0x080044d8:    00000000    ....    DCD    0
        0x080044dc:    00000000    ....    DCD    0
        0x080044e0:    00000000    ....    DCD    0
        0x080044e4:    00000000    ....    DCD    0
        0x080044e8:    00000000    ....    DCD    0
        0x080044ec:    00000000    ....    DCD    0
        0x080044f0:    00000000    ....    DCD    0
        0x080044f4:    00000000    ....    DCD    0
        0x080044f8:    00000000    ....    DCD    0
        0x080044fc:    00000000    ....    DCD    0
        0x08004500:    00000000    ....    DCD    0
        0x08004504:    00000000    ....    DCD    0
        0x08004508:    00000000    ....    DCD    0
        0x0800450c:    00000001    ....    DCD    1
        0x08004510:    00000001    ....    DCD    1
        0x08004514:    00000001    ....    DCD    1
        0x08004518:    00000000    ....    DCD    0
        0x0800451c:    00000001    ....    DCD    1
        0x08004520:    01000001    ....    DCD    16777217
        0x08004524:    00002304    .#..    DCD    8964
        0x08004528:    00000000    ....    DCD    0
        0x0800452c:    00000000    ....    DCD    0
    M_CHANNEL_BIT_SHIFT
        0x08004530:    08040201    ....    DCD    134480385
    m_xtal_freq
        0x08004534:    01e84800    .H..    DCD    32000000
        0x08004538:    018cba80    ....    DCD    26000000
    stg_trim
        0x0800453c:    00101f08    ....    DCD    1056520
        0x08004540:    00030006    ....    DCD    196614
    CHANNEL_OFFSET_TAB
        0x08004544:    00580000    ..X.    DCD    5767168
        0x08004548:    010800b0    ....    DCD    17301680
    m_uart_hwd
        0x0800454c:    40006000    .`.@    DCD    1073766400
        0x08004550:    40007000    .p.@    DCD    1073770496
        0x08004554:    40008000    ...@    DCD    1073774592
        0x08004558:    445f5349    IS_D    DCD    1147097929
        0x0800455c:    415f414d    MA_A    DCD    1096761677
        0x08004560:    5f524444    DDR_    DCD    1599226948
        0x08004564:    5f434e49    INC_    DCD    1598246473
        0x08004568:    45505954    TYPE    DCD    1162893652
        0x0800456c:    6d646828    (hdm    DCD    1835296808
        0x08004570:    693e2d61    a->i    DCD    1765682529
        0x08004574:    2e74696e    nit.    DCD    779381102
        0x08004578:    746e6f63    cont    DCD    1953394531
        0x0800457c:    2e6c6f72    rol.    DCD    778858354
        0x08004580:    5f637273    src_    DCD    1600352883
        0x08004584:    72646461    addr    DCD    1919181921
        0x08004588:    636e695f    _inc    DCD    1668180319
        0x0800458c:    53490029    ).IS    DCD    1397293097
        0x08004590:    414d445f    _DMA    DCD    1095582815
        0x08004594:    4444415f    _ADD    DCD    1145323871
        0x08004598:    4e495f52    R_IN    DCD    1313431378
        0x0800459c:    59545f43    C_TY    DCD    1498701635
        0x080045a0:    68284550    PE(h    DCD    1747469648
        0x080045a4:    2d616d64    dma-    DCD    761359716
        0x080045a8:    696e693e    >ini    DCD    1768843582
        0x080045ac:    6f632e74    t.co    DCD    1868770932
        0x080045b0:    6f72746e    ntro    DCD    1869771886
        0x080045b4:    73642e6c    l.ds    DCD    1935945324
        0x080045b8:    64615f74    t_ad    DCD    1684103028
        0x080045bc:    695f7264    dr_i    DCD    1767862884
        0x080045c0:    0029636e    nc).    DCD    2712430
        0x080045c4:    445f5349    IS_D    DCD    1147097929
        0x080045c8:    545f414d    MA_T    DCD    1415528781
        0x080045cc:    49575f52    R_WI    DCD    1230462802
        0x080045d0:    28485444    DTH(    DCD    675828804
        0x080045d4:    616d6468    hdma    DCD    1634559080
        0x080045d8:    6e693e2d    ->in    DCD    1852390957
        0x080045dc:    632e7469    it.c    DCD    1663988841
        0x080045e0:    72746e6f    ontr    DCD    1920233071
        0x080045e4:    732e6c6f    ol.s    DCD    1932422255
        0x080045e8:    745f6372    rc_t    DCD    1952408434
        0x080045ec:    69775f72    r_wi    DCD    1769430898
        0x080045f0:    29687464    dth)    DCD    694711396
        0x080045f4:    5f534900    .IS_    DCD    1599293696
        0x080045f8:    5f414d44    DMA_    DCD    1598115140
        0x080045fc:    575f5254    TR_W    DCD    1465864788
        0x08004600:    48544449    IDTH    DCD    1213482057
        0x08004604:    6d646828    (hdm    DCD    1835296808
        0x08004608:    693e2d61    a->i    DCD    1765682529
        0x0800460c:    2e74696e    nit.    DCD    779381102
        0x08004610:    746e6f63    cont    DCD    1953394531
        0x08004614:    2e6c6f72    rol.    DCD    778858354
        0x08004618:    5f747364    dst_    DCD    1601467236
        0x0800461c:    775f7274    tr_w    DCD    2002743924
        0x08004620:    68746469    idth    DCD    1752458345
        0x08004624:    53490029    ).IS    DCD    1397293097
        0x08004628:    414d445f    _DMA    DCD    1095582815
        0x0800462c:    4352535f    _SRC    DCD    1129468767
        0x08004630:    5441475f    _GAT    DCD    1413564255
        0x08004634:    5f524548    HER_    DCD    1599227208
        0x08004638:    45544e49    INTE    DCD    1163152969
        0x0800463c:    4c415652    RVAL    DCD    1279350354
        0x08004640:    6d646828    (hdm    DCD    1835296808
        0x08004644:    693e2d61    a->i    DCD    1765682529
        0x08004648:    2e74696e    nit.    DCD    779381102
        0x0800464c:    5f637273    src_    DCD    1600352883
        0x08004650:    68746167    gath    DCD    1752457575
        0x08004654:    695f7265    er_i    DCD    1767862885
        0x08004658:    7265746e    nter    DCD    1919251566
        0x0800465c:    296c6176    val)    DCD    694968694
        0x08004660:    5f534900    .IS_    DCD    1599293696
        0x08004664:    5f414d44    DMA_    DCD    1598115140
        0x08004668:    5f545344    DST_    DCD    1599361860
        0x0800466c:    54414353    SCAT    DCD    1413563219
        0x08004670:    5f524554    TER_    DCD    1599227220
        0x08004674:    45544e49    INTE    DCD    1163152969
        0x08004678:    4c415652    RVAL    DCD    1279350354
        0x0800467c:    6d646828    (hdm    DCD    1835296808
        0x08004680:    693e2d61    a->i    DCD    1765682529
        0x08004684:    2e74696e    nit.    DCD    779381102
        0x08004688:    5f747364    dst_    DCD    1601467236
        0x0800468c:    74616373    scat    DCD    1952539507
        0x08004690:    5f726574    ter_    DCD    1601332596
        0x08004694:    65746e69    inte    DCD    1702129257
        0x08004698:    6c617672    rval    DCD    1818326642
        0x0800469c:    53490029    ).IS    DCD    1397293097
        0x080046a0:    414d445f    _DMA    DCD    1095582815
        0x080046a4:    4352535f    _SRC    DCD    1129468767
        0x080046a8:    5441475f    _GAT    DCD    1413564255
        0x080046ac:    5f524548    HER_    DCD    1599227208
        0x080046b0:    28544e43    CNT(    DCD    676613699
        0x080046b4:    616d6468    hdma    DCD    1634559080
        0x080046b8:    6e693e2d    ->in    DCD    1852390957
        0x080046bc:    732e7469    it.s    DCD    1932424297
        0x080046c0:    675f6372    rc_g    DCD    1734304626
        0x080046c4:    65687461    athe    DCD    1701344353
        0x080046c8:    6e635f72    r_cn    DCD    1852006258
        0x080046cc:    49002974    t).I    DCD    1224747380
        0x080046d0:    4d445f53    S_DM    DCD    1296326483
        0x080046d4:    53445f41    A_DS    DCD    1396989761
        0x080046d8:    43535f54    T_SC    DCD    1129537364
        0x080046dc:    45545441    ATTE    DCD    1163154497
        0x080046e0:    4e435f52    R_CN    DCD    1313038162
        0x080046e4:    64682854    T(hd    DCD    1684547668
        0x080046e8:    3e2d616d    ma->    DCD    1043161453
        0x080046ec:    74696e69    init    DCD    1953066601
        0x080046f0:    7473642e    .dst    DCD    1953719342
        0x080046f4:    6163735f    _sca    DCD    1633907551
        0x080046f8:    72657474    tter    DCD    1919251572
        0x080046fc:    746e635f    _cnt    DCD    1953391455
        0x08004700:    61680029    ).ha    DCD    1634205737
        0x08004704:    6d645f6c    l_dm    DCD    1835294572
        0x08004708:    6e695f61    a_in    DCD    1852399457
        0x0800470c:    00007469    it..    DCD    29801
    Region$$Table$$Base
        0x08004710:    08004750    PG..    DCD    134235984
        0x08004714:    20001000    ...     DCD    536875008
        0x08004718:    000005a8    ....    DCD    1448
        0x0800471c:    0800021c    ....    DCD    134218268
        0x08004720:    08004cf8    .L..    DCD    134237432
        0x08004724:    200015a8    ...     DCD    536876456
        0x08004728:    00000068    h...    DCD    104
        0x0800472c:    0800021c    ....    DCD    134218268
        0x08004730:    08004d60    `M..    DCD    134237536
        0x08004734:    20010000    ...     DCD    536936448
        0x08004738:    00004000    .@..    DCD    16384
        0x0800473c:    08000898    ....    DCD    134219928
        0x08004740:    08004d60    `M..    DCD    134237536
        0x08004744:    20001610    ...     DCD    536876560
        0x08004748:    000004b0    ....    DCD    1200
        0x0800474c:    0800023c    <...    DCD    134218300
    Region$$Table$$Limit

** Section #2 'ARM_LIB_STACK' (SHT_NOBITS) [SHF_ALLOC + SHF_WRITE]
    Size   : 4096 bytes (alignment 8)
    Address: 0x20000000


** Section #3 'RW_RAM' (SHT_PROGBITS) [SHF_ALLOC + SHF_EXECINSTR]
    Size   : 1448 bytes (alignment 8)
    Address: 0x20001000

    $t
    adc_rdat_half_isr
        0x20001000:    b580        ..      PUSH     {r7,lr}
        0x20001002:    f000fac5    ....    BL       $Ven$TT$L$$radar_tx_pa_off ; 0x20001590
        0x20001006:    f000fac9    ....    BL       $Ven$TT$L$$radar_rf_pwr_off ; 0x2000159c
        0x2000100a:    4802        .H      LDR      r0,[pc,#8] ; [0x20001014] = 0x20001914
        0x2000100c:    6801        .h      LDR      r1,[r0,#0]
        0x2000100e:    1c49        I.      ADDS     r1,r1,#1
        0x20001010:    6001        .`      STR      r1,[r0,#0]
        0x20001012:    bd80        ..      POP      {r7,pc}
    $d
    __arm_cp.0_0
        0x20001014:    20001914    ...     DCD    536877332
    $t
    adc_rdat_end_isr
        0x20001018:    b580        ..      PUSH     {r7,lr}
        0x2000101a:    f000fab9    ....    BL       $Ven$TT$L$$radar_tx_pa_off ; 0x20001590
        0x2000101e:    f000fabd    ....    BL       $Ven$TT$L$$radar_rf_pwr_off ; 0x2000159c
        0x20001022:    4802        .H      LDR      r0,[pc,#8] ; [0x2000102c] = 0x20001914
        0x20001024:    6801        .h      LDR      r1,[r0,#0]
        0x20001026:    1c49        I.      ADDS     r1,r1,#1
        0x20001028:    6001        .`      STR      r1,[r0,#0]
        0x2000102a:    bd80        ..      POP      {r7,pc}
    $d
    __arm_cp.1_0
        0x2000102c:    20001914    ...     DCD    536877332
    $t
    adc_rdat_handle
        0x20001030:    b580        ..      PUSH     {r7,lr}
        0x20001032:    f000faad    ....    BL       $Ven$TT$L$$radar_tx_pa_off ; 0x20001590
        0x20001036:    f000fab1    ....    BL       $Ven$TT$L$$radar_rf_pwr_off ; 0x2000159c
        0x2000103a:    4802        .H      LDR      r0,[pc,#8] ; [0x20001044] = 0x20001914
        0x2000103c:    6801        .h      LDR      r1,[r0,#0]
        0x2000103e:    1c49        I.      ADDS     r1,r1,#1
        0x20001040:    6001        .`      STR      r1,[r0,#0]
        0x20001042:    bd80        ..      POP      {r7,pc}
    $d
    __arm_cp.2_0
        0x20001044:    20001914    ...     DCD    536877332
    $t
    rangeFftIsr
        0x20001048:    4770        pG      BX       lr
        0x2000104a:    46c0        .F      MOV      r8,r8
    velocFftIsr
        0x2000104c:    4802        .H      LDR      r0,[pc,#8] ; [0x20001058] = 0x20001914
        0x2000104e:    6801        .h      LDR      r1,[r0,#0]
        0x20001050:    1c49        I.      ADDS     r1,r1,#1
        0x20001052:    6001        .`      STR      r1,[r0,#0]
        0x20001054:    4770        pG      BX       lr
        0x20001056:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.4_0
        0x20001058:    20001914    ...     DCD    536877332
    $t
    GetTickCount
        0x2000105c:    4804        .H      LDR      r0,[pc,#16] ; [0x20001070] = 0x20001ab8
        0x2000105e:    6800        .h      LDR      r0,[r0,#0]
        0x20001060:    4770        pG      BX       lr
        0x20001062:    46c0        .F      MOV      r8,r8
    SysTick_Handler
        0x20001064:    4802        .H      LDR      r0,[pc,#8] ; [0x20001070] = 0x20001ab8
        0x20001066:    6801        .h      LDR      r1,[r0,#0]
        0x20001068:    1c49        I.      ADDS     r1,r1,#1
        0x2000106a:    6001        .`      STR      r1,[r0,#0]
        0x2000106c:    4770        pG      BX       lr
        0x2000106e:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.3_0
        0x20001070:    20001ab8    ...     DCD    536877752
    $t
    critical_section_start
        0x20001074:    4806        .H      LDR      r0,[pc,#24] ; [0x20001090] = 0x200018d0
        0x20001076:    6801        .h      LDR      r1,[r0,#0]
        0x20001078:    2900        .)      CMP      r1,#0
        0x2000107a:    d105        ..      BNE      0x20001088 ; critical_section_start + 20
        0x2000107c:    f3ef8110    ....    MRS      r1,PRIMASK
        0x20001080:    b672        r.      CPSID    i
        0x20001082:    4a04        .J      LDR      r2,[pc,#16] ; [0x20001094] = 0x200018d4
        0x20001084:    6011        .`      STR      r1,[r2,#0]
        0x20001086:    6801        .h      LDR      r1,[r0,#0]
        0x20001088:    1c49        I.      ADDS     r1,r1,#1
        0x2000108a:    6001        .`      STR      r1,[r0,#0]
        0x2000108c:    4770        pG      BX       lr
        0x2000108e:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.0_0
        0x20001090:    200018d0    ...     DCD    536877264
    __arm_cp.0_1
        0x20001094:    200018d4    ...     DCD    536877268
    $t
    critical_section_end
        0x20001098:    4805        .H      LDR      r0,[pc,#20] ; [0x200010b0] = 0x200018d0
        0x2000109a:    6801        .h      LDR      r1,[r0,#0]
        0x2000109c:    1e49        I.      SUBS     r1,r1,#1
        0x2000109e:    6001        .`      STR      r1,[r0,#0]
        0x200010a0:    d000        ..      BEQ      0x200010a4 ; critical_section_end + 12
        0x200010a2:    4770        pG      BX       lr
        0x200010a4:    4803        .H      LDR      r0,[pc,#12] ; [0x200010b4] = 0x200018d4
        0x200010a6:    6800        .h      LDR      r0,[r0,#0]
        0x200010a8:    f3808810    ....    MSR      PRIMASK,r0
        0x200010ac:    4770        pG      BX       lr
        0x200010ae:    46c0        .F      MOV      r8,r8
    $d
    __arm_cp.1_0
        0x200010b0:    200018d0    ...     DCD    536877264
    __arm_cp.1_1
        0x200010b4:    200018d4    ...     DCD    536877268
    $t.6
    spifls_get_flash_uid
        0x200010b8:    b510        ..      PUSH     {r4,lr}
        0x200010ba:    f7ffffdb    ....    BL       critical_section_start ; 0x20001074
        0x200010be:    2001        .       MOVS     r0,#1
        0x200010c0:    4601        .F      MOV      r1,r0
        0x200010c2:    f000f9d1    ....    BL       spifls_host_clear_fifo_data ; 0x20001468
        0x200010c6:    204b        K       MOVS     r0,#0x4b
        0x200010c8:    2100        .!      MOVS     r1,#0
        0x200010ca:    2408        .$      MOVS     r4,#8
        0x200010cc:    460a        .F      MOV      r2,r1
        0x200010ce:    4623        #F      MOV      r3,r4
        0x200010d0:    f000fa10    ....    BL       spifls_host_send_cmd ; 0x200014f4
        0x200010d4:    4803        .H      LDR      r0,[pc,#12] ; [0x200010e4] = 0x200019f0
        0x200010d6:    1d00        ..      ADDS     r0,r0,#4
        0x200010d8:    4621        !F      MOV      r1,r4
        0x200010da:    f000f9c7    ....    BL       spifls_host_get_rx_data ; 0x2000146c
        0x200010de:    f7ffffdb    ....    BL       critical_section_end ; 0x20001098
        0x200010e2:    bd10        ..      POP      {r4,pc}
    $d.7
    __arm_cp.3_0
        0x200010e4:    200019f0    ...     DCD    536877552
    $t.10
    wait_wip_done
        0x200010e8:    b5f0        ..      PUSH     {r4-r7,lr}
        0x200010ea:    b081        ..      SUB      sp,sp,#4
        0x200010ec:    4604        .F      MOV      r4,r0
        0x200010ee:    2100        .!      MOVS     r1,#0
        0x200010f0:    9100        ..      STR      r1,[sp,#0]
        0x200010f2:    480c        .H      LDR      r0,[pc,#48] ; [0x20001124] = 0x20001604
        0x200010f4:    7806        .x      LDRB     r6,[r0,#0]
        0x200010f6:    2001        .       MOVS     r0,#1
        0x200010f8:    f000f9b6    ....    BL       spifls_host_clear_fifo_data ; 0x20001468
        0x200010fc:    2502        .%      MOVS     r5,#2
        0x200010fe:    4035        5@      ANDS     r5,r5,r6
        0x20001100:    2005        .       MOVS     r0,#5
        0x20001102:    2601        .&      MOVS     r6,#1
        0x20001104:    4621        !F      MOV      r1,r4
        0x20001106:    462a        *F      MOV      r2,r5
        0x20001108:    4633        3F      MOV      r3,r6
        0x2000110a:    f000f9f3    ....    BL       spifls_host_send_cmd ; 0x200014f4
        0x2000110e:    466f        oF      MOV      r7,sp
        0x20001110:    4638        8F      MOV      r0,r7
        0x20001112:    4631        1F      MOV      r1,r6
        0x20001114:    f000f9aa    ....    BL       spifls_host_get_rx_data ; 0x2000146c
        0x20001118:    7838        8x      LDRB     r0,[r7,#0]
        0x2000111a:    07c0        ..      LSLS     r0,r0,#31
        0x2000111c:    d1f0        ..      BNE      0x20001100 ; wait_wip_done + 24
        0x2000111e:    b001        ..      ADD      sp,sp,#4
        0x20001120:    bdf0        ..      POP      {r4-r7,pc}
        0x20001122:    46c0        .F      MOV      r8,r8
    $d.11
    __arm_cp.5_0
        0x20001124:    20001604    ...     DCD    536876548
    $t.16
    spifls_block_erase
        0x20001128:    b570        p.      PUSH     {r4-r6,lr}
        0x2000112a:    4604        .F      MOV      r4,r0
        0x2000112c:    f7ffffa2    ....    BL       critical_section_start ; 0x20001074
        0x20001130:    f000f9d6    ....    BL       spifls_host_read_disable ; 0x200014e0
        0x20001134:    26ff        .&      MOVS     r6,#0xff
        0x20001136:    2500        .%      MOVS     r5,#0
        0x20001138:    4630        0F      MOV      r0,r6
        0x2000113a:    4621        !F      MOV      r1,r4
        0x2000113c:    462a        *F      MOV      r2,r5
        0x2000113e:    462b        +F      MOV      r3,r5
        0x20001140:    f000f9d8    ....    BL       spifls_host_send_cmd ; 0x200014f4
        0x20001144:    0630        0.      LSLS     r0,r6,#24
        0x20001146:    4626        &F      MOV      r6,r4
        0x20001148:    4386        .C      BICS     r6,r6,r0
        0x2000114a:    2006        .       MOVS     r0,#6
        0x2000114c:    4631        1F      MOV      r1,r6
        0x2000114e:    462a        *F      MOV      r2,r5
        0x20001150:    462b        +F      MOV      r3,r5
        0x20001152:    f000f9cf    ....    BL       spifls_host_send_cmd ; 0x200014f4
        0x20001156:    20d8        .       MOVS     r0,#0xd8
        0x20001158:    4631        1F      MOV      r1,r6
        0x2000115a:    462a        *F      MOV      r2,r5
        0x2000115c:    462b        +F      MOV      r3,r5
        0x2000115e:    f000f9c9    ....    BL       spifls_host_send_cmd ; 0x200014f4
        0x20001162:    4630        0F      MOV      r0,r6
        0x20001164:    f7ffffc0    ....    BL       wait_wip_done ; 0x200010e8
        0x20001168:    20a3        .       MOVS     r0,#0xa3
        0x2000116a:    4621        !F      MOV      r1,r4
        0x2000116c:    462a        *F      MOV      r2,r5
        0x2000116e:    462b        +F      MOV      r3,r5
        0x20001170:    f000f9c0    ....    BL       spifls_host_send_cmd ; 0x200014f4
        0x20001174:    f000f9bc    ....    BL       spifls_host_read_enable ; 0x200014f0
        0x20001178:    f7ffff8e    ....    BL       critical_section_end ; 0x20001098
        0x2000117c:    2001        .       MOVS     r0,#1
        0x2000117e:    bd70        p.      POP      {r4-r6,pc}
    spifls_sector_erase
        0x20001180:    b570        p.      PUSH     {r4-r6,lr}
        0x20001182:    4604        .F      MOV      r4,r0
        0x20001184:    f7ffff76    ..v.    BL       critical_section_start ; 0x20001074
        0x20001188:    f000f9aa    ....    BL       spifls_host_read_disable ; 0x200014e0
        0x2000118c:    26ff        .&      MOVS     r6,#0xff
        0x2000118e:    2500        .%      MOVS     r5,#0
        0x20001190:    4630        0F      MOV      r0,r6
        0x20001192:    4621        !F      MOV      r1,r4
        0x20001194:    462a        *F      MOV      r2,r5
        0x20001196:    462b        +F      MOV      r3,r5
        0x20001198:    f000f9ac    ....    BL       spifls_host_send_cmd ; 0x200014f4
        0x2000119c:    0630        0.      LSLS     r0,r6,#24
        0x2000119e:    4384        .C      BICS     r4,r4,r0
        0x200011a0:    2006        .       MOVS     r0,#6
        0x200011a2:    4621        !F      MOV      r1,r4
        0x200011a4:    462a        *F      MOV      r2,r5
        0x200011a6:    462b        +F      MOV      r3,r5
        0x200011a8:    f000f9a4    ....    BL       spifls_host_send_cmd ; 0x200014f4
        0x200011ac:    2020                MOVS     r0,#0x20
        0x200011ae:    4621        !F      MOV      r1,r4
        0x200011b0:    462a        *F      MOV      r2,r5
        0x200011b2:    462b        +F      MOV      r3,r5
        0x200011b4:    f000f99e    ....    BL       spifls_host_send_cmd ; 0x200014f4
        0x200011b8:    4620         F      MOV      r0,r4
        0x200011ba:    f7ffff95    ....    BL       wait_wip_done ; 0x200010e8
        0x200011be:    f000f997    ....    BL       spifls_host_read_enable ; 0x200014f0
        0x200011c2:    f7ffff69    ..i.    BL       critical_section_end ; 0x20001098
        0x200011c6:    2001        .       MOVS     r0,#1
        0x200011c8:    bd70        p.      POP      {r4-r6,pc}
    spifls_chip_erase
        0x200011ca:    2001        .       MOVS     r0,#1
        0x200011cc:    4770        pG      BX       lr
        0x200011ce:    46c0        .F      MOV      r8,r8
    spifls_write
        0x200011d0:    b5f0        ..      PUSH     {r4-r7,lr}
        0x200011d2:    b085        ..      SUB      sp,sp,#0x14
        0x200011d4:    4605        .F      MOV      r5,r0
        0x200011d6:    2001        .       MOVS     r0,#1
        0x200011d8:    2a00        .*      CMP      r2,#0
        0x200011da:    d036        6.      BEQ      0x2000124a ; spifls_write + 122
        0x200011dc:    4607        .F      MOV      r7,r0
        0x200011de:    9203        ..      STR      r2,[sp,#0xc]
        0x200011e0:    9102        ..      STR      r1,[sp,#8]
        0x200011e2:    f7ffff47    ..G.    BL       critical_section_start ; 0x20001074
        0x200011e6:    f000f97b    ..{.    BL       spifls_host_read_disable ; 0x200014e0
        0x200011ea:    20ff        .       MOVS     r0,#0xff
        0x200011ec:    9001        ..      STR      r0,[sp,#4]
        0x200011ee:    2600        .&      MOVS     r6,#0
        0x200011f0:    4629        )F      MOV      r1,r5
        0x200011f2:    4632        2F      MOV      r2,r6
        0x200011f4:    4633        3F      MOV      r3,r6
        0x200011f6:    f000f97d    ..}.    BL       spifls_host_send_cmd ; 0x200014f4
        0x200011fa:    4815        .H      LDR      r0,[pc,#84] ; [0x20001250] = 0x20001604
        0x200011fc:    7804        .x      LDRB     r4,[r0,#0]
        0x200011fe:    4630        0F      MOV      r0,r6
        0x20001200:    9704        ..      STR      r7,[sp,#0x10]
        0x20001202:    4639        9F      MOV      r1,r7
        0x20001204:    f000f930    ..0.    BL       spifls_host_clear_fifo_data ; 0x20001468
        0x20001208:    2702        .'      MOVS     r7,#2
        0x2000120a:    403c        <@      ANDS     r4,r4,r7
        0x2000120c:    0862        b.      LSRS     r2,r4,#1
        0x2000120e:    9802        ..      LDR      r0,[sp,#8]
        0x20001210:    9903        ..      LDR      r1,[sp,#0xc]
        0x20001212:    f000f99f    ....    BL       spifls_host_send_tx_fifo_data ; 0x20001554
        0x20001216:    9801        ..      LDR      r0,[sp,#4]
        0x20001218:    0600        ..      LSLS     r0,r0,#24
        0x2000121a:    4385        .C      BICS     r5,r5,r0
        0x2000121c:    2006        .       MOVS     r0,#6
        0x2000121e:    4629        )F      MOV      r1,r5
        0x20001220:    4632        2F      MOV      r2,r6
        0x20001222:    4633        3F      MOV      r3,r6
        0x20001224:    f000f966    ..f.    BL       spifls_host_send_cmd ; 0x200014f4
        0x20001228:    2c00        .,      CMP      r4,#0
        0x2000122a:    d000        ..      BEQ      0x2000122e ; spifls_write + 94
        0x2000122c:    2732        2'      MOVS     r7,#0x32
        0x2000122e:    4638        8F      MOV      r0,r7
        0x20001230:    4629        )F      MOV      r1,r5
        0x20001232:    4632        2F      MOV      r2,r6
        0x20001234:    4633        3F      MOV      r3,r6
        0x20001236:    f000f95d    ..].    BL       spifls_host_send_cmd ; 0x200014f4
        0x2000123a:    4628        (F      MOV      r0,r5
        0x2000123c:    f7ffff54    ..T.    BL       wait_wip_done ; 0x200010e8
        0x20001240:    f000f956    ..V.    BL       spifls_host_read_enable ; 0x200014f0
        0x20001244:    f7ffff28    ..(.    BL       critical_section_end ; 0x20001098
        0x20001248:    9804        ..      LDR      r0,[sp,#0x10]
        0x2000124a:    b005        ..      ADD      sp,sp,#0x14
        0x2000124c:    bdf0        ..      POP      {r4-r7,pc}
        0x2000124e:    46c0        .F      MOV      r8,r8
    $d.17
    __arm_cp.11_0
        0x20001250:    20001604    ...     DCD    536876548
    $t.18
    spifls_read
        0x20001254:    b570        p.      PUSH     {r4-r6,lr}
        0x20001256:    4614        .F      MOV      r4,r2
        0x20001258:    460d        .F      MOV      r5,r1
        0x2000125a:    4606        .F      MOV      r6,r0
        0x2000125c:    f7ffff0a    ....    BL       critical_section_start ; 0x20001074
        0x20001260:    4809        .H      LDR      r0,[pc,#36] ; [0x20001288] = 0x20001604
        0x20001262:    7840        @x      LDRB     r0,[r0,#1]
        0x20001264:    2802        .(      CMP      r0,#2
        0x20001266:    d001        ..      BEQ      0x2000126c ; spifls_read + 24
        0x20001268:    203b        ;       MOVS     r0,#0x3b
        0x2000126a:    e000        ..      B        0x2000126e ; spifls_read + 26
        0x2000126c:    20eb        .       MOVS     r0,#0xeb
        0x2000126e:    b2a3        ..      UXTH     r3,r4
        0x20001270:    2200        ."      MOVS     r2,#0
        0x20001272:    4631        1F      MOV      r1,r6
        0x20001274:    f000f93e    ..>.    BL       spifls_host_send_cmd ; 0x200014f4
        0x20001278:    4628        (F      MOV      r0,r5
        0x2000127a:    4621        !F      MOV      r1,r4
        0x2000127c:    f000f8f6    ....    BL       spifls_host_get_rx_data ; 0x2000146c
        0x20001280:    f7ffff0a    ....    BL       critical_section_end ; 0x20001098
        0x20001284:    2001        .       MOVS     r0,#1
        0x20001286:    bd70        p.      POP      {r4-r6,pc}
    $d.19
    __arm_cp.12_0
        0x20001288:    20001604    ...     DCD    536876548
    $t.23
    spi_flash_erase
        0x2000128c:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x2000128e:    460c        .F      MOV      r4,r1
        0x20001290:    4605        .F      MOV      r5,r0
        0x20001292:    42a5        .B      CMP      r5,r4
        0x20001294:    d207        ..      BCS      0x200012a6 ; spi_flash_erase + 26
        0x20001296:    4628        (F      MOV      r0,r5
        0x20001298:    f7ffff72    ..r.    BL       spifls_sector_erase ; 0x20001180
        0x2000129c:    2001        .       MOVS     r0,#1
        0x2000129e:    0300        ..      LSLS     r0,r0,#12
        0x200012a0:    182d        -.      ADDS     r5,r5,r0
        0x200012a2:    0ca8        ..      LSRS     r0,r5,#18
        0x200012a4:    d0f5        ..      BEQ      0x20001292 ; spi_flash_erase + 6
        0x200012a6:    2000        .       MOVS     r0,#0
        0x200012a8:    bdb0        ..      POP      {r4,r5,r7,pc}
    spi_flash_write
        0x200012aa:    b5f0        ..      PUSH     {r4-r7,lr}
        0x200012ac:    b087        ..      SUB      sp,sp,#0x1c
        0x200012ae:    461d        .F      MOV      r5,r3
        0x200012b0:    460f        .F      MOV      r7,r1
        0x200012b2:    4606        .F      MOV      r6,r0
        0x200012b4:    2000        .       MOVS     r0,#0
        0x200012b6:    6010        .`      STR      r0,[r2,#0]
        0x200012b8:    24ff        .$      MOVS     r4,#0xff
        0x200012ba:    4630        0F      MOV      r0,r6
        0x200012bc:    43a0        .C      BICS     r0,r0,r4
        0x200012be:    2101        .!      MOVS     r1,#1
        0x200012c0:    020b        ..      LSLS     r3,r1,#8
        0x200012c2:    2800        .(      CMP      r0,#0
        0x200012c4:    9306        ..      STR      r3,[sp,#0x18]
        0x200012c6:    d037        7.      BEQ      0x20001338 ; spi_flash_write + 142
        0x200012c8:    18c0        ..      ADDS     r0,r0,r3
        0x200012ca:    19b9        ..      ADDS     r1,r7,r6
        0x200012cc:    4281        .B      CMP      r1,r0
        0x200012ce:    d333        3.      BCC      0x20001338 ; spi_flash_write + 142
        0x200012d0:    9404        ..      STR      r4,[sp,#0x10]
        0x200012d2:    9205        ..      STR      r2,[sp,#0x14]
        0x200012d4:    1b81        ..      SUBS     r1,r0,r6
        0x200012d6:    b28c        ..      UXTH     r4,r1
        0x200012d8:    1c58        X.      ADDS     r0,r3,#1
        0x200012da:    4284        .B      CMP      r4,r0
        0x200012dc:    d208        ..      BCS      0x200012f0 ; spi_flash_write + 70
        0x200012de:    4630        0F      MOV      r0,r6
        0x200012e0:    4629        )F      MOV      r1,r5
        0x200012e2:    4622        "F      MOV      r2,r4
        0x200012e4:    f7ffff74    ..t.    BL       spifls_write ; 0x200011d0
        0x200012e8:    4620         F      MOV      r0,r4
        0x200012ea:    4621        !F      MOV      r1,r4
        0x200012ec:    9c05        ..      LDR      r4,[sp,#0x14]
        0x200012ee:    e01b        ..      B        0x20001328 ; spi_flash_write + 126
        0x200012f0:    4630        0F      MOV      r0,r6
        0x200012f2:    9101        ..      STR      r1,[sp,#4]
        0x200012f4:    4629        )F      MOV      r1,r5
        0x200012f6:    9402        ..      STR      r4,[sp,#8]
        0x200012f8:    461a        .F      MOV      r2,r3
        0x200012fa:    9703        ..      STR      r7,[sp,#0xc]
        0x200012fc:    461f        .F      MOV      r7,r3
        0x200012fe:    f7ffff67    ..g.    BL       spifls_write ; 0x200011d0
        0x20001302:    9c05        ..      LDR      r4,[sp,#0x14]
        0x20001304:    6820         h      LDR      r0,[r4,#0]
        0x20001306:    19c0        ..      ADDS     r0,r0,r7
        0x20001308:    6020         `      STR      r0,[r4,#0]
        0x2000130a:    19f6        ..      ADDS     r6,r6,r7
        0x2000130c:    19ed        ..      ADDS     r5,r5,r7
        0x2000130e:    9f03        ..      LDR      r7,[sp,#0xc]
        0x20001310:    9804        ..      LDR      r0,[sp,#0x10]
        0x20001312:    0200        ..      LSLS     r0,r0,#8
        0x20001314:    9901        ..      LDR      r1,[sp,#4]
        0x20001316:    1808        ..      ADDS     r0,r1,r0
        0x20001318:    b282        ..      UXTH     r2,r0
        0x2000131a:    9204        ..      STR      r2,[sp,#0x10]
        0x2000131c:    4630        0F      MOV      r0,r6
        0x2000131e:    4629        )F      MOV      r1,r5
        0x20001320:    f7ffff56    ..V.    BL       spifls_write ; 0x200011d0
        0x20001324:    9904        ..      LDR      r1,[sp,#0x10]
        0x20001326:    9802        ..      LDR      r0,[sp,#8]
        0x20001328:    1a3f        ?.      SUBS     r7,r7,r0
        0x2000132a:    6820         h      LDR      r0,[r4,#0]
        0x2000132c:    1840        @.      ADDS     r0,r0,r1
        0x2000132e:    6020         `      STR      r0,[r4,#0]
        0x20001330:    186d        m.      ADDS     r5,r5,r1
        0x20001332:    1876        v.      ADDS     r6,r6,r1
        0x20001334:    4622        "F      MOV      r2,r4
        0x20001336:    9b06        ..      LDR      r3,[sp,#0x18]
        0x20001338:    2f00        ./      CMP      r7,#0
        0x2000133a:    d01e        ..      BEQ      0x2000137a ; spi_flash_write + 208
        0x2000133c:    b2f8        ..      UXTB     r0,r7
        0x2000133e:    9005        ..      STR      r0,[sp,#0x14]
        0x20001340:    0a3c        <.      LSRS     r4,r7,#8
        0x20001342:    d00e        ..      BEQ      0x20001362 ; spi_flash_write + 184
        0x20001344:    4630        0F      MOV      r0,r6
        0x20001346:    4629        )F      MOV      r1,r5
        0x20001348:    4617        .F      MOV      r7,r2
        0x2000134a:    461a        .F      MOV      r2,r3
        0x2000134c:    f7ffff40    ..@.    BL       spifls_write ; 0x200011d0
        0x20001350:    9b06        ..      LDR      r3,[sp,#0x18]
        0x20001352:    463a        :F      MOV      r2,r7
        0x20001354:    6838        8h      LDR      r0,[r7,#0]
        0x20001356:    18c0        ..      ADDS     r0,r0,r3
        0x20001358:    6038        8`      STR      r0,[r7,#0]
        0x2000135a:    18ed        ..      ADDS     r5,r5,r3
        0x2000135c:    18f6        ..      ADDS     r6,r6,r3
        0x2000135e:    1e64        d.      SUBS     r4,r4,#1
        0x20001360:    d1f0        ..      BNE      0x20001344 ; spi_flash_write + 154
        0x20001362:    9f05        ..      LDR      r7,[sp,#0x14]
        0x20001364:    2f00        ./      CMP      r7,#0
        0x20001366:    d008        ..      BEQ      0x2000137a ; spi_flash_write + 208
        0x20001368:    4630        0F      MOV      r0,r6
        0x2000136a:    4629        )F      MOV      r1,r5
        0x2000136c:    4614        .F      MOV      r4,r2
        0x2000136e:    463a        :F      MOV      r2,r7
        0x20001370:    f7ffff2e    ....    BL       spifls_write ; 0x200011d0
        0x20001374:    6820         h      LDR      r0,[r4,#0]
        0x20001376:    19c0        ..      ADDS     r0,r0,r7
        0x20001378:    6020         `      STR      r0,[r4,#0]
        0x2000137a:    2000        .       MOVS     r0,#0
        0x2000137c:    b007        ..      ADD      sp,sp,#0x1c
        0x2000137e:    bdf0        ..      POP      {r4-r7,pc}
    spi_flash_ll_read
        0x20001380:    b5f0        ..      PUSH     {r4-r7,lr}
        0x20001382:    b085        ..      SUB      sp,sp,#0x14
        0x20001384:    4616        .F      MOV      r6,r2
        0x20001386:    4604        .F      MOV      r4,r0
        0x20001388:    b2ca        ..      UXTB     r2,r1
        0x2000138a:    9104        ..      STR      r1,[sp,#0x10]
        0x2000138c:    0a0d        ..      LSRS     r5,r1,#8
        0x2000138e:    2001        .       MOVS     r0,#1
        0x20001390:    0207        ..      LSLS     r7,r0,#8
        0x20001392:    2000        .       MOVS     r0,#0
        0x20001394:    2d00        .-      CMP      r5,#0
        0x20001396:    d015        ..      BEQ      0x200013c4 ; spi_flash_ll_read + 68
        0x20001398:    d014        ..      BEQ      0x200013c4 ; spi_flash_ll_read + 68
        0x2000139a:    9202        ..      STR      r2,[sp,#8]
        0x2000139c:    9603        ..      STR      r6,[sp,#0xc]
        0x2000139e:    9301        ..      STR      r3,[sp,#4]
        0x200013a0:    461e        .F      MOV      r6,r3
        0x200013a2:    4620         F      MOV      r0,r4
        0x200013a4:    4631        1F      MOV      r1,r6
        0x200013a6:    463a        :F      MOV      r2,r7
        0x200013a8:    f7ffff54    ..T.    BL       spifls_read ; 0x20001254
        0x200013ac:    19f6        ..      ADDS     r6,r6,r7
        0x200013ae:    19e4        ..      ADDS     r4,r4,r7
        0x200013b0:    1e6d        m.      SUBS     r5,r5,#1
        0x200013b2:    d1f6        ..      BNE      0x200013a2 ; spi_flash_ll_read + 34
        0x200013b4:    21ff        .!      MOVS     r1,#0xff
        0x200013b6:    9d04        ..      LDR      r5,[sp,#0x10]
        0x200013b8:    4628        (F      MOV      r0,r5
        0x200013ba:    4388        .C      BICS     r0,r0,r1
        0x200013bc:    9e03        ..      LDR      r6,[sp,#0xc]
        0x200013be:    9a02        ..      LDR      r2,[sp,#8]
        0x200013c0:    9b01        ..      LDR      r3,[sp,#4]
        0x200013c2:    e000        ..      B        0x200013c6 ; spi_flash_ll_read + 70
        0x200013c4:    9d04        ..      LDR      r5,[sp,#0x10]
        0x200013c6:    2a00        .*      CMP      r2,#0
        0x200013c8:    d003        ..      BEQ      0x200013d2 ; spi_flash_ll_read + 82
        0x200013ca:    1819        ..      ADDS     r1,r3,r0
        0x200013cc:    4620         F      MOV      r0,r4
        0x200013ce:    f7ffff41    ..A.    BL       spifls_read ; 0x20001254
        0x200013d2:    6035        5`      STR      r5,[r6,#0]
        0x200013d4:    2000        .       MOVS     r0,#0
        0x200013d6:    b005        ..      ADD      sp,sp,#0x14
        0x200013d8:    bdf0        ..      POP      {r4-r7,pc}
        0x200013da:    46c0        .F      MOV      r8,r8
    spi_flash_cache_on
        0x200013dc:    4801        .H      LDR      r0,[pc,#4] ; [0x200013e4] = 0x40107000
        0x200013de:    4902        .I      LDR      r1,[pc,#8] ; [0x200013e8] = 0x3060
        0x200013e0:    6001        .`      STR      r1,[r0,#0]
        0x200013e2:    4770        pG      BX       lr
    $d.27
    __arm_cp.20_0
        0x200013e4:    40107000    .p.@    DCD    1074819072
    __arm_cp.20_1
        0x200013e8:    00003060    `0..    DCD    12384
    $t.28
    spi_flash_cache_off
        0x200013ec:    4801        .H      LDR      r0,[pc,#4] ; [0x200013f4] = 0x40107000
        0x200013ee:    2100        .!      MOVS     r1,#0
        0x200013f0:    6001        .`      STR      r1,[r0,#0]
        0x200013f2:    4770        pG      BX       lr
    $d.29
    __arm_cp.21_0
        0x200013f4:    40107000    .p.@    DCD    1074819072
    $t.30
    spi_flash_deep_pd
        0x200013f8:    b580        ..      PUSH     {r7,lr}
        0x200013fa:    20b9        .       MOVS     r0,#0xb9
        0x200013fc:    2100        .!      MOVS     r1,#0
        0x200013fe:    460a        .F      MOV      r2,r1
        0x20001400:    460b        .F      MOV      r3,r1
        0x20001402:    f000f877    ..w.    BL       spifls_host_send_cmd ; 0x200014f4
        0x20001406:    bd80        ..      POP      {r7,pc}
    spi_flash_release_deep_pd
        0x20001408:    b580        ..      PUSH     {r7,lr}
        0x2000140a:    20ab        .       MOVS     r0,#0xab
        0x2000140c:    2100        .!      MOVS     r1,#0
        0x2000140e:    460a        .F      MOV      r2,r1
        0x20001410:    460b        .F      MOV      r3,r1
        0x20001412:    f000f86f    ..o.    BL       spifls_host_send_cmd ; 0x200014f4
        0x20001416:    bd80        ..      POP      {r7,pc}
    radar_drv_get_uuid
        0x20001418:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x2000141a:    2800        .(      CMP      r0,#0
        0x2000141c:    d017        ..      BEQ      0x2000144e ; radar_drv_get_uuid + 54
        0x2000141e:    4604        .F      MOV      r4,r0
        0x20001420:    4d0b        .M      LDR      r5,[pc,#44] ; [0x20001450] = 0x200019f0
        0x20001422:    6868        hh      LDR      r0,[r5,#4]
        0x20001424:    68a9        .h      LDR      r1,[r5,#8]
        0x20001426:    4301        .C      ORRS     r1,r1,r0
        0x20001428:    d101        ..      BNE      0x2000142e ; radar_drv_get_uuid + 22
        0x2000142a:    f7fffe45    ..E.    BL       spifls_get_flash_uid ; 0x200010b8
        0x2000142e:    6868        hh      LDR      r0,[r5,#4]
        0x20001430:    68a9        .h      LDR      r1,[r5,#8]
        0x20001432:    7121        !q      STRB     r1,[r4,#4]
        0x20001434:    7020         p      STRB     r0,[r4,#0]
        0x20001436:    0e0a        ..      LSRS     r2,r1,#24
        0x20001438:    71e2        .q      STRB     r2,[r4,#7]
        0x2000143a:    0c0a        ..      LSRS     r2,r1,#16
        0x2000143c:    71a2        .q      STRB     r2,[r4,#6]
        0x2000143e:    0a09        ..      LSRS     r1,r1,#8
        0x20001440:    7161        aq      STRB     r1,[r4,#5]
        0x20001442:    0e01        ..      LSRS     r1,r0,#24
        0x20001444:    70e1        .p      STRB     r1,[r4,#3]
        0x20001446:    0c01        ..      LSRS     r1,r0,#16
        0x20001448:    70a1        .p      STRB     r1,[r4,#2]
        0x2000144a:    0a00        ..      LSRS     r0,r0,#8
        0x2000144c:    7060        `p      STRB     r0,[r4,#1]
        0x2000144e:    bdb0        ..      POP      {r4,r5,r7,pc}
    $d.5
    __arm_cp.2_0
        0x20001450:    200019f0    ...     DCD    536877552
    $t.20
    spi_flash_init
        0x20001454:    b580        ..      PUSH     {r7,lr}
        0x20001456:    4803        .H      LDR      r0,[pc,#12] ; [0x20001464] = 0x20001604
        0x20001458:    f000f818    ....    BL       spifls_host_init ; 0x2000148c
        0x2000145c:    f7fffe2c    ..,.    BL       spifls_get_flash_uid ; 0x200010b8
        0x20001460:    2000        .       MOVS     r0,#0
        0x20001462:    bd80        ..      POP      {r7,pc}
    $d.21
    __arm_cp.13_0
        0x20001464:    20001604    ...     DCD    536876548
    $t.11
    spifls_host_clear_fifo_data
        0x20001468:    2001        .       MOVS     r0,#1
        0x2000146a:    4770        pG      BX       lr
    spifls_host_get_rx_data
        0x2000146c:    b510        ..      PUSH     {r4,lr}
        0x2000146e:    2900        .)      CMP      r1,#0
        0x20001470:    d009        ..      BEQ      0x20001486 ; spifls_host_get_rx_data + 26
        0x20001472:    2200        ."      MOVS     r2,#0
        0x20001474:    4b1d        .K      LDR      r3,[pc,#116] ; [0x200014ec] = 0x4010800c
        0x20001476:    681c        .h      LDR      r4,[r3,#0]
        0x20001478:    0724        $.      LSLS     r4,r4,#28
        0x2000147a:    d4fc        ..      BMI      0x20001476 ; spifls_host_get_rx_data + 10
        0x2000147c:    685c        \h      LDR      r4,[r3,#4]
        0x2000147e:    5484        .T      STRB     r4,[r0,r2]
        0x20001480:    1c52        R.      ADDS     r2,r2,#1
        0x20001482:    428a        .B      CMP      r2,r1
        0x20001484:    d1f7        ..      BNE      0x20001476 ; spifls_host_get_rx_data + 10
        0x20001486:    4608        .F      MOV      r0,r1
        0x20001488:    bd10        ..      POP      {r4,pc}
        0x2000148a:    46c0        .F      MOV      r8,r8
    spifls_host_init
        0x2000148c:    b510        ..      PUSH     {r4,lr}
        0x2000148e:    7842        Bx      LDRB     r2,[r0,#1]
        0x20001490:    1e93        ..      SUBS     r3,r2,#2
        0x20001492:    4259        YB      RSBS     r1,r3,#0
        0x20001494:    4159        YA      ADCS     r1,r1,r3
        0x20001496:    2a01        .*      CMP      r2,#1
        0x20001498:    d100        ..      BNE      0x2000149c ; spifls_host_init + 16
        0x2000149a:    2108        .!      MOVS     r1,#8
        0x2000149c:    7802        .x      LDRB     r2,[r0,#0]
        0x2000149e:    2a02        .*      CMP      r2,#2
        0x200014a0:    d102        ..      BNE      0x200014a8 ; spifls_host_init + 28
        0x200014a2:    2201        ."      MOVS     r2,#1
        0x200014a4:    0412        ..      LSLS     r2,r2,#16
        0x200014a6:    1889        ..      ADDS     r1,r1,r2
        0x200014a8:    7882        .x      LDRB     r2,[r0,#2]
        0x200014aa:    0212        ..      LSLS     r2,r2,#8
        0x200014ac:    1889        ..      ADDS     r1,r1,r2
        0x200014ae:    78c2        .x      LDRB     r2,[r0,#3]
        0x200014b0:    0752        R.      LSLS     r2,r2,#29
        0x200014b2:    0e52        R.      LSRS     r2,r2,#25
        0x200014b4:    1889        ..      ADDS     r1,r1,r2
        0x200014b6:    7902        .y      LDRB     r2,[r0,#4]
        0x200014b8:    2a00        .*      CMP      r2,#0
        0x200014ba:    d000        ..      BEQ      0x200014be ; spifls_host_init + 50
        0x200014bc:    3180        .1      ADDS     r1,r1,#0x80
        0x200014be:    7982        .y      LDRB     r2,[r0,#6]
        0x200014c0:    7943        Cy      LDRB     r3,[r0,#5]
        0x200014c2:    480a        .H      LDR      r0,[pc,#40] ; [0x200014ec] = 0x4010800c
        0x200014c4:    6804        .h      LDR      r4,[r0,#0]
        0x200014c6:    07e4        ..      LSLS     r4,r4,#31
        0x200014c8:    d1fc        ..      BNE      0x200014c4 ; spifls_host_init + 56
        0x200014ca:    2b00        .+      CMP      r3,#0
        0x200014cc:    d001        ..      BEQ      0x200014d2 ; spifls_host_init + 70
        0x200014ce:    2304        .#      MOVS     r3,#4
        0x200014d0:    4319        .C      ORRS     r1,r1,r3
        0x200014d2:    2a00        .*      CMP      r2,#0
        0x200014d4:    d001        ..      BEQ      0x200014da ; spifls_host_init + 78
        0x200014d6:    2202        ."      MOVS     r2,#2
        0x200014d8:    4311        .C      ORRS     r1,r1,r2
        0x200014da:    6081        .`      STR      r1,[r0,#8]
        0x200014dc:    2001        .       MOVS     r0,#1
        0x200014de:    bd10        ..      POP      {r4,pc}
    spifls_host_read_disable
        0x200014e0:    4802        .H      LDR      r0,[pc,#8] ; [0x200014ec] = 0x4010800c
        0x200014e2:    6801        .h      LDR      r1,[r0,#0]
        0x200014e4:    0709        ..      LSLS     r1,r1,#28
        0x200014e6:    d5fc        ..      BPL      0x200014e2 ; spifls_host_read_disable + 2
        0x200014e8:    4770        pG      BX       lr
        0x200014ea:    46c0        .F      MOV      r8,r8
    $d.5
    __arm_cp.2_0
        0x200014ec:    4010800c    ...@    DCD    1074823180
    $t.6
    spifls_host_read_enable
        0x200014f0:    4770        pG      BX       lr
        0x200014f2:    0000        ..      MOVS     r0,r0
    spifls_host_send_cmd
        0x200014f4:    b570        p.      PUSH     {r4-r6,lr}
        0x200014f6:    4c15        .L      LDR      r4,[pc,#84] ; [0x2000154c] = 0x40108000
        0x200014f8:    2b00        .+      CMP      r3,#0
        0x200014fa:    d009        ..      BEQ      0x20001510 ; spifls_host_send_cmd + 28
        0x200014fc:    68e5        .h      LDR      r5,[r4,#0xc]
        0x200014fe:    07ed        ..      LSLS     r5,r5,#31
        0x20001500:    d1fc        ..      BNE      0x200014fc ; spifls_host_send_cmd + 8
        0x20001502:    6865        eh      LDR      r5,[r4,#4]
        0x20001504:    4e12        .N      LDR      r6,[pc,#72] ; [0x20001550] = 0xfffe00ff
        0x20001506:    402e        .@      ANDS     r6,r6,r5
        0x20001508:    05db        ..      LSLS     r3,r3,#23
        0x2000150a:    0bdb        ..      LSRS     r3,r3,#15
        0x2000150c:    18f3        ..      ADDS     r3,r6,r3
        0x2000150e:    6063        c`      STR      r3,[r4,#4]
        0x20001510:    2a03        .*      CMP      r2,#3
        0x20001512:    d80e        ..      BHI      0x20001532 ; spifls_host_send_cmd + 62
        0x20001514:    0092        ..      LSLS     r2,r2,#2
        0x20001516:    a301        ..      ADR      r3,{pc}+6 ; 0x2000151c
        0x20001518:    589a        .X      LDR      r2,[r3,r2]
        0x2000151a:    4697        .F      MOV      pc,r2
    $d.13
        0x2000151c:    2000152d    -..     DCD    536876333
        0x20001520:    20001537    7..     DCD    536876343
        0x20001524:    2000153b    ;..     DCD    536876347
        0x20001528:    20001533    3..     DCD    536876339
    $t.14
        0x2000152c:    0209        ..      LSLS     r1,r1,#8
        0x2000152e:    1808        ..      ADDS     r0,r1,r0
        0x20001530:    e007        ..      B        0x20001542 ; spifls_host_send_cmd + 78
        0x20001532:    0200        ..      LSLS     r0,r0,#8
        0x20001534:    e005        ..      B        0x20001542 ; spifls_host_send_cmd + 78
        0x20001536:    2101        .!      MOVS     r1,#1
        0x20001538:    e000        ..      B        0x2000153c ; spifls_host_send_cmd + 72
        0x2000153a:    2103        .!      MOVS     r1,#3
        0x2000153c:    0409        ..      LSLS     r1,r1,#16
        0x2000153e:    0200        ..      LSLS     r0,r0,#8
        0x20001540:    1840        @.      ADDS     r0,r0,r1
        0x20001542:    68e1        .h      LDR      r1,[r4,#0xc]
        0x20001544:    07c9        ..      LSLS     r1,r1,#31
        0x20001546:    d1fc        ..      BNE      0x20001542 ; spifls_host_send_cmd + 78
        0x20001548:    6020         `      STR      r0,[r4,#0]
        0x2000154a:    bd70        p.      POP      {r4-r6,pc}
    $d.15
    __arm_cp.7_0
        0x2000154c:    40108000    ...@    DCD    1074823168
    __arm_cp.7_1
        0x20001550:    fffe00ff    ....    DCD    4294836479
    $t.7
    spifls_host_send_tx_fifo_data
        0x20001554:    b5f0        ..      PUSH     {r4-r7,lr}
        0x20001556:    4c0d        .L      LDR      r4,[pc,#52] ; [0x2000158c] = 0x40108008
        0x20001558:    6863        ch      LDR      r3,[r4,#4]
        0x2000155a:    07db        ..      LSLS     r3,r3,#31
        0x2000155c:    d1fc        ..      BNE      0x20001558 ; spifls_host_send_tx_fifo_data + 4
        0x2000155e:    2501        .%      MOVS     r5,#1
        0x20001560:    2900        .)      CMP      r1,#0
        0x20001562:    462b        +F      MOV      r3,r5
        0x20001564:    d00f        ..      BEQ      0x20001586 ; spifls_host_send_tx_fifo_data + 50
        0x20001566:    462b        +F      MOV      r3,r5
        0x20001568:    7806        .x      LDRB     r6,[r0,#0]
        0x2000156a:    6867        gh      LDR      r7,[r4,#4]
        0x2000156c:    077f        ..      LSLS     r7,r7,#29
        0x2000156e:    d406        ..      BMI      0x2000157e ; spifls_host_send_tx_fifo_data + 42
        0x20001570:    2a00        .*      CMP      r2,#0
        0x20001572:    d002        ..      BEQ      0x2000157a ; spifls_host_send_tx_fifo_data + 38
        0x20001574:    2701        .'      MOVS     r7,#1
        0x20001576:    023f        ?.      LSLS     r7,r7,#8
        0x20001578:    19f6        ..      ADDS     r6,r6,r7
        0x2000157a:    6026        &`      STR      r6,[r4,#0]
        0x2000157c:    e000        ..      B        0x20001580 ; spifls_host_send_tx_fifo_data + 44
        0x2000157e:    2300        .#      MOVS     r3,#0
        0x20001580:    1c40        @.      ADDS     r0,r0,#1
        0x20001582:    1e49        I.      SUBS     r1,r1,#1
        0x20001584:    d1f0        ..      BNE      0x20001568 ; spifls_host_send_tx_fifo_data + 20
        0x20001586:    402b        +@      ANDS     r3,r3,r5
        0x20001588:    4618        .F      MOV      r0,r3
        0x2000158a:    bdf0        ..      POP      {r4-r7,pc}
    $d.8
    __arm_cp.4_0
        0x2000158c:    40108008    ...@    DCD    1074823176
    $t
    $Ven$TT$L$$radar_tx_pa_off
        0x20001590:    b403        ..      PUSH     {r0,r1}
        0x20001592:    4801        .H      LDR      r0,[pc,#4] ; [0x20001598] = 0x8003e19
        0x20001594:    9001        ..      STR      r0,[sp,#4]
        0x20001596:    bd01        ..      POP      {r0,pc}
    $d
        0x20001598:    08003e19    .>..    DCD    134233625
    $t
    $Ven$TT$L$$radar_rf_pwr_off
        0x2000159c:    b403        ..      PUSH     {r0,r1}
        0x2000159e:    4801        .H      LDR      r0,[pc,#4] ; [0x200015a4] = 0x8003a59
        0x200015a0:    9001        ..      STR      r0,[sp,#4]
        0x200015a2:    bd01        ..      POP      {r0,pc}
    $d
        0x200015a4:    08003a59    Y:..    DCD    134232665

** Section #4 'RW_RAM' (SHT_PROGBITS) [SHF_ALLOC + SHF_WRITE]
    Size   : 104 bytes (alignment 4)
    Address: 0x200015a8


** Section #5 'RW_RAM' (SHT_NOBITS) [SHF_ALLOC + SHF_WRITE]
    Size   : 1200 bytes (alignment 8)
    Address: 0x20001610


** Section #6 'ARM_LIB_HEAP' (SHT_NOBITS) [SHF_ALLOC + SHF_WRITE]
    Size   : 4096 bytes (alignment 8)
    Address: 0x2000f000


** Section #7 'RADAR_RAM' (SHT_PROGBITS) [SHF_ALLOC + SHF_WRITE]
    Size   : 132 bytes (alignment 32)
    Address: 0x20010000


** Section #8 '.debug_abbrev' (SHT_PROGBITS)
    Size   : 14507 bytes


** Section #9 '.debug_frame' (SHT_PROGBITS)
    Size   : 13892 bytes


** Section #10 '.debug_info' (SHT_PROGBITS)
    Size   : 90799 bytes


** Section #11 '.debug_line' (SHT_PROGBITS)
    Size   : 45217 bytes


** Section #12 '.debug_loc' (SHT_PROGBITS)
    Size   : 46413 bytes


** Section #13 '.debug_ranges' (SHT_PROGBITS)
    Size   : 6000 bytes


** Section #14 '.debug_str' (SHT_PROGBITS)
    Size   : 78825 bytes


** Section #15 '.symtab' (SHT_SYMTAB)
    Size   : 19488 bytes (alignment 4)
    String table #16 '.strtab'
    Last local symbol no. 829


** Section #16 '.strtab' (SHT_STRTAB)
    Size   : 13276 bytes


** Section #17 '.note' (SHT_NOTE)
    Size   : 44 bytes (alignment 4)


** Section #18 '.comment' (SHT_PROGBITS)
    Size   : 1700 bytes


** Section #19 '.shstrtab' (SHT_STRTAB)
    Size   : 196 bytes


