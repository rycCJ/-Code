
========================================================================

** ELF Header Information

    File Name: E:\Designed\Airtouching\AT2410\at2410_sdk_v0.6.1_beta_20260320\examples\dpu\rawdata\rawdata_ulp\mdk\out_ramrun\ramrun.axf

    Machine class: ELFCLASS32 (32-bit)
    Data encoding: ELFDATA2LSB (Little endian)
    Header version: EV_CURRENT (Current version)
    Operating System ABI: none
    ABI Version: 0
    File Type: ET_EXEC (Executable) (2)
    Machine: EM_ARM (ARM)

    Image Entry point: 0x200080c1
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
    Section header entries: 23

    Program header offset: 249572 (0x0003cee4)
    Section header offset: 249604 (0x0003cf04)

    Section header string table index: 22

========================================================================

** Program header #0 (PT_LOAD) [PF_X + PF_W + PF_R + PF_ARM_ENTRY]
    Size : 28272 bytes (7412 bytes in file)
    Virtual address: 0x20008000 (Alignment 32)


========================================================================

** Section #1 'ER_IROM1' (SHT_PROGBITS) [SHF_ALLOC + SHF_EXECINSTR]
    Size   : 6696 bytes (alignment 4)
    Address: 0x20008000

    $d.realdata
    RESET
    __Vectors
        0x20008000:    20010720     ..     DCD    536938272
        0x20008004:    20008181    ...     DCD    536904065
        0x20008008:    2000869d    ...     DCD    536905373
        0x2000800c:    2000818b    ...     DCD    536904075
        0x20008010:    00000000    ....    DCD    0
        0x20008014:    00000000    ....    DCD    0
        0x20008018:    00000000    ....    DCD    0
        0x2000801c:    00000000    ....    DCD    0
        0x20008020:    00000000    ....    DCD    0
        0x20008024:    00000000    ....    DCD    0
        0x20008028:    00000000    ....    DCD    0
        0x2000802c:    200086ad    ...     DCD    536905389
        0x20008030:    00000000    ....    DCD    0
        0x20008034:    00000000    ....    DCD    0
        0x20008038:    2000869f    ...     DCD    536905375
        0x2000803c:    200086af    ...     DCD    536905391
        0x20008040:    200086f9    ...     DCD    536905465
        0x20008044:    20008703    ...     DCD    536905475
        0x20008048:    2000870d    ...     DCD    536905485
        0x2000804c:    20008717    ...     DCD    536905495
        0x20008050:    2000862f    /..     DCD    536905263
        0x20008054:    20008721    !..     DCD    536905505
        0x20008058:    2000872b    +..     DCD    536905515
        0x2000805c:    20008735    5..     DCD    536905525
        0x20008060:    200086a9    ...     DCD    536905385
        0x20008064:    200086ab    ...     DCD    536905387
        0x20008068:    20008685    ...     DCD    536905349
        0x2000806c:    2000867d    }..     DCD    536905341
        0x20008070:    20008193    ...     DCD    536904083
        0x20008074:    2000862d    -..     DCD    536905261
        0x20008078:    200086a1    ...     DCD    536905377
        0x2000807c:    20008193    ...     DCD    536904083
        0x20008080:    20008193    ...     DCD    536904083
        0x20008084:    2000868d    ...     DCD    536905357
        0x20008088:    20008193    ...     DCD    536904083
        0x2000808c:    20008625    %..     DCD    536905253
        0x20008090:    20008193    ...     DCD    536904083
        0x20008094:    20008193    ...     DCD    536904083
        0x20008098:    20008695    ...     DCD    536905365
        0x2000809c:    20008193    ...     DCD    536904083
        0x200080a0:    20008637    7..     DCD    536905271
        0x200080a4:    20008641    A..     DCD    536905281
        0x200080a8:    2000864b    K..     DCD    536905291
        0x200080ac:    20008655    U..     DCD    536905301
        0x200080b0:    2000865f    _..     DCD    536905311
        0x200080b4:    20008669    i..     DCD    536905321
        0x200080b8:    20008673    s..     DCD    536905331
        0x200080bc:    20008623    #..     DCD    536905251
    $t
    !!!main
    __Vectors_End
    __main
        0x200080c0:    f000f802    ....    BL       __scatterload ; 0x200080c8
        0x200080c4:    f000f84b    ..K.    BL       __rt_entry ; 0x2000815e
    !!!scatter
    __scatterload
    __scatterload_rt2
    __scatterload_rt2_thumb_only
        0x200080c8:    a00c        ..      ADR      r0,{pc}+0x34 ; 0x200080fc
        0x200080ca:    c830        0.      LDM      r0!,{r4,r5}
        0x200080cc:    3808        .8      SUBS     r0,r0,#8
        0x200080ce:    1824        $.      ADDS     r4,r4,r0
        0x200080d0:    182d        -.      ADDS     r5,r5,r0
        0x200080d2:    1e67        g.      SUBS     r7,r4,#1
        0x200080d4:    46a2        .F      MOV      r10,r4
        0x200080d6:    46ab        .F      MOV      r11,r5
    __scatterload_null
        0x200080d8:    4654        TF      MOV      r4,r10
        0x200080da:    465d        ]F      MOV      r5,r11
        0x200080dc:    42ac        .B      CMP      r4,r5
        0x200080de:    d101        ..      BNE      0x200080e4 ; __scatterload_null + 12
        0x200080e0:    f000f83d    ..=.    BL       __rt_entry ; 0x2000815e
        0x200080e4:    467e        ~F      MOV      r6,pc
        0x200080e6:    3e0f        .>      SUBS     r6,r6,#0xf
        0x200080e8:    46b6        .F      MOV      lr,r6
        0x200080ea:    cc0f        ..      LDM      r4!,{r0-r3}
        0x200080ec:    2601        .&      MOVS     r6,#1
        0x200080ee:    4233        3B      TST      r3,r6
        0x200080f0:    d000        ..      BEQ      0x200080f4 ; __scatterload_null + 28
        0x200080f2:    1afb        ..      SUBS     r3,r7,r3
        0x200080f4:    4333        3C      ORRS     r3,r3,r6
        0x200080f6:    46a2        .F      MOV      r10,r4
        0x200080f8:    46ab        .F      MOV      r11,r5
        0x200080fa:    4718        .G      BX       r3
    $d
        0x200080fc:    000018ec    ....    DCD    6380
        0x20008100:    0000192c    ,...    DCD    6444
    $t
    !!handler_copy
    __scatterload_copy
        0x20008104:    3a10        .:      SUBS     r2,r2,#0x10
        0x20008106:    d302        ..      BCC      0x2000810e ; __scatterload_copy + 10
        0x20008108:    c878        x.      LDM      r0!,{r3-r6}
        0x2000810a:    c178        x.      STM      r1!,{r3-r6}
        0x2000810c:    d8fa        ..      BHI      __scatterload_copy ; 0x20008104
        0x2000810e:    0752        R.      LSLS     r2,r2,#29
        0x20008110:    d301        ..      BCC      0x20008116 ; __scatterload_copy + 18
        0x20008112:    c830        0.      LDM      r0!,{r4,r5}
        0x20008114:    c130        0.      STM      r1!,{r4,r5}
        0x20008116:    d501        ..      BPL      0x2000811c ; __scatterload_copy + 24
        0x20008118:    6804        .h      LDR      r4,[r0,#0]
        0x2000811a:    600c        .`      STR      r4,[r1,#0]
        0x2000811c:    4770        pG      BX       lr
        0x2000811e:    0000        ..      MOVS     r0,r0
    !!handler_zi
    __scatterload_zeroinit
        0x20008120:    2300        .#      MOVS     r3,#0
        0x20008122:    2400        .$      MOVS     r4,#0
        0x20008124:    2500        .%      MOVS     r5,#0
        0x20008126:    2600        .&      MOVS     r6,#0
        0x20008128:    3a10        .:      SUBS     r2,r2,#0x10
        0x2000812a:    d301        ..      BCC      0x20008130 ; __scatterload_zeroinit + 16
        0x2000812c:    c178        x.      STM      r1!,{r3-r6}
        0x2000812e:    d8fb        ..      BHI      0x20008128 ; __scatterload_zeroinit + 8
        0x20008130:    0752        R.      LSLS     r2,r2,#29
        0x20008132:    d300        ..      BCC      0x20008136 ; __scatterload_zeroinit + 22
        0x20008134:    c130        0.      STM      r1!,{r4,r5}
        0x20008136:    d500        ..      BPL      0x2000813a ; __scatterload_zeroinit + 26
        0x20008138:    600b        .`      STR      r3,[r1,#0]
        0x2000813a:    4770        pG      BX       lr
    .ARM.Collect$$_printf_percent$$00000000
    _printf_percent
        0x2000813c:    b510        ..      PUSH     {r4,lr}
    .ARM.Collect$$_printf_percent$$00000009
    _printf_d
        0x2000813e:    2964        d)      CMP      r1,#0x64
        0x20008140:    d102        ..      BNE      _printf_s ; 0x20008148
        0x20008142:    f000f8a9    ....    BL       _printf_int_dec ; 0x20008298
        0x20008146:    bd10        ..      POP      {r4,pc}
    .ARM.Collect$$_printf_percent$$00000014
    _printf_s
        0x20008148:    2973        s)      CMP      r1,#0x73
        0x2000814a:    d102        ..      BNE      _printf_percent_end ; 0x20008152
        0x2000814c:    f000f9ff    ....    BL       _printf_string ; 0x2000854e
        0x20008150:    bd10        ..      POP      {r4,pc}
    .ARM.Collect$$_printf_percent$$00000017
    _printf_percent_end
        0x20008152:    2000        .       MOVS     r0,#0
        0x20008154:    bd10        ..      POP      {r4,pc}
    .ARM.Collect$$libinit$$00000000
    __rt_lib_init
        0x20008156:    b51f        ..      PUSH     {r0-r4,lr}
    .ARM.Collect$$libinit$$00000002
    .ARM.Collect$$libinit$$00000004
    .ARM.Collect$$libinit$$0000000A
    .ARM.Collect$$libinit$$0000000C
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
    __rt_lib_init_fp_1
    __rt_lib_init_fp_trap_1
    __rt_lib_init_getenv_1
    __rt_lib_init_heap_1
    __rt_lib_init_lc_collate_1
    __rt_lib_init_lc_ctype_1
    __rt_lib_init_lc_monetary_1
    __rt_lib_init_lc_numeric_1
    __rt_lib_init_lc_time_1
    __rt_lib_init_preinit_1
    __rt_lib_init_rand_1
    __rt_lib_init_return
    __rt_lib_init_signal_1
    __rt_lib_init_stdio_1
    __rt_lib_init_user_alloc_1
        0x20008158:    bd1f        ..      POP      {r0-r4,pc}
    .ARM.Collect$$libshutdown$$00000000
    __rt_lib_shutdown
        0x2000815a:    b510        ..      PUSH     {r4,lr}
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
        0x2000815c:    bd10        ..      POP      {r4,pc}
    .ARM.Collect$$rtentry$$00000000
    .ARM.Collect$$rtentry$$00000002
    .ARM.Collect$$rtentry$$00000007
    __rt_entry
    __rt_entry_presh_1
    __rt_entry_sh
        0x2000815e:    4804        .H      LDR      r0,__lit__00000000 ; [0x20008170] = 0x20020000
        0x20008160:    4685        .F      MOV      sp,r0
    .ARM.Collect$$rtentry$$00000009
    .ARM.Collect$$rtentry$$0000000A
    __rt_entry_li
    __rt_entry_postsh_1
        0x20008162:    f7fffff8    ....    BL       __rt_lib_init ; 0x20008156
    .ARM.Collect$$rtentry$$0000000C
    .ARM.Collect$$rtentry$$0000000D
    __rt_entry_main
    __rt_entry_postli_1
        0x20008166:    f000ff85    ....    BL       main ; 0x20009074
        0x2000816a:    f000fa35    ..5.    BL       exit ; 0x200085d8
        0x2000816e:    0000        ..      MOVS     r0,r0
    $d
    .ARM.Collect$$rtentry$$00002718
    __lit__00000000
        0x20008170:    20020000    ...     DCD    537001984
    $t
    .ARM.Collect$$rtexit$$00000000
    __rt_exit
        0x20008174:    b403        ..      PUSH     {r0,r1}
    .ARM.Collect$$rtexit$$00000002
    .ARM.Collect$$rtexit$$00000003
    __rt_exit_ls
    __rt_exit_prels_1
        0x20008176:    f7fffff0    ....    BL       __rt_lib_shutdown ; 0x2000815a
    .ARM.Collect$$rtexit$$00000004
    __rt_exit_exit
        0x2000817a:    bc03        ..      POP      {r0,r1}
        0x2000817c:    f000fadf    ....    BL       _sys_exit ; 0x2000873e
    .text
    Reset_Handler
        0x20008180:    4807        .H      LDR      r0,[pc,#28] ; [0x200081a0] = 0x200086b1
        0x20008182:    4780        .G      BLX      r0
        0x20008184:    4807        .H      LDR      r0,[pc,#28] ; [0x200081a4] = 0x200080c1
        0x20008186:    4700        .G      BX       r0
        0x20008188:    e7fe        ..      B        0x20008188 ; Reset_Handler + 8
    HardFault_Handler
        0x2000818a:    e7fe        ..      B        HardFault_Handler ; 0x2000818a
        0x2000818c:    e7fe        ..      B        0x2000818c ; HardFault_Handler + 2
        0x2000818e:    e7fe        ..      B        0x2000818e ; HardFault_Handler + 4
        0x20008190:    e7fe        ..      B        0x20008190 ; HardFault_Handler + 6
    AFC_PLL_Handler
    BOR_Handler
    CACHE_Handler
    EFUSE_Handler
    LIGHT_Handler
    PLL_Handler
    RC_CAL_Handler
        0x20008192:    e7fe        ..      B        AFC_PLL_Handler ; 0x20008192
    __user_initial_stackheap
        0x20008194:    4804        .H      LDR      r0,[pc,#16] ; [0x200081a8] = 0x20010420
        0x20008196:    4905        .I      LDR      r1,[pc,#20] ; [0x200081ac] = 0x20010720
        0x20008198:    4a05        .J      LDR      r2,[pc,#20] ; [0x200081b0] = 0x20010520
        0x2000819a:    4b06        .K      LDR      r3,[pc,#24] ; [0x200081b4] = 0x20010520
        0x2000819c:    4770        pG      BX       lr
    $d
        0x2000819e:    0000        ..      DCW    0
        0x200081a0:    200086b1    ...     DCD    536905393
        0x200081a4:    200080c1    ...     DCD    536903873
        0x200081a8:    20010420     ..     DCD    536937504
        0x200081ac:    20010720     ..     DCD    536938272
        0x200081b0:    20010520     ..     DCD    536937760
        0x200081b4:    20010520     ..     DCD    536937760
    $t
    .text
    __use_no_semihosting
        0x200081b8:    4770        pG      BX       lr
        0x200081ba:    0000        ..      MOVS     r0,r0
    .text
    __2printf
        0x200081bc:    b40f        ..      PUSH     {r0-r3}
        0x200081be:    4905        .I      LDR      r1,[pc,#20] ; [0x200081d4] = 0x200102a8
        0x200081c0:    b510        ..      PUSH     {r4,lr}
        0x200081c2:    aa03        ..      ADD      r2,sp,#0xc
        0x200081c4:    9802        ..      LDR      r0,[sp,#8]
        0x200081c6:    f000f9c7    ....    BL       _printf_char_file ; 0x20008558
        0x200081ca:    bc10        ..      POP      {r4}
        0x200081cc:    bc08        ..      POP      {r3}
        0x200081ce:    b004        ..      ADD      sp,sp,#0x10
        0x200081d0:    4718        .G      BX       r3
    $d
        0x200081d2:    0000        ..      DCW    0
        0x200081d4:    200102a8    ...     DCD    536937128
    $t
    .text
    __printf
        0x200081d8:    b5f8        ..      PUSH     {r3-r7,lr}
        0x200081da:    460e        .F      MOV      r6,r1
        0x200081dc:    4604        .F      MOV      r4,r0
        0x200081de:    2000        .       MOVS     r0,#0
        0x200081e0:    6220         b      STR      r0,[r4,#0x20]
        0x200081e2:    4620         F      MOV      r0,r4
        0x200081e4:    68e1        .h      LDR      r1,[r4,#0xc]
        0x200081e6:    4788        .G      BLX      r1
        0x200081e8:    2800        .(      CMP      r0,#0
        0x200081ea:    d029        ).      BEQ      0x20008240 ; __printf + 104
        0x200081ec:    2825        %(      CMP      r0,#0x25
        0x200081ee:    d002        ..      BEQ      0x200081f6 ; __printf + 30
        0x200081f0:    6862        bh      LDR      r2,[r4,#4]
        0x200081f2:    68a1        .h      LDR      r1,[r4,#8]
        0x200081f4:    e020         .      B        0x20008238 ; __printf + 96
        0x200081f6:    68e1        .h      LDR      r1,[r4,#0xc]
        0x200081f8:    4620         F      MOV      r0,r4
        0x200081fa:    2700        .'      MOVS     r7,#0
        0x200081fc:    4788        .G      BLX      r1
        0x200081fe:    0005        ..      MOVS     r5,r0
        0x20008200:    d01e        ..      BEQ      0x20008240 ; __printf + 104
        0x20008202:    4628        (F      MOV      r0,r5
        0x20008204:    3841        A8      SUBS     r0,r0,#0x41
        0x20008206:    2819        .(      CMP      r0,#0x19
        0x20008208:    d802        ..      BHI      0x20008210 ; __printf + 56
        0x2000820a:    2701        .'      MOVS     r7,#1
        0x2000820c:    02ff        ..      LSLS     r7,r7,#11
        0x2000820e:    3520         5      ADDS     r5,r5,#0x20
        0x20008210:    4632        2F      MOV      r2,r6
        0x20008212:    4620         F      MOV      r0,r4
        0x20008214:    6027        '`      STR      r7,[r4,#0]
        0x20008216:    4629        )F      MOV      r1,r5
        0x20008218:    f7ffff90    ....    BL       _printf_percent ; 0x2000813c
        0x2000821c:    2800        .(      CMP      r0,#0
        0x2000821e:    d008        ..      BEQ      0x20008232 ; __printf + 90
        0x20008220:    2801        .(      CMP      r0,#1
        0x20008222:    d004        ..      BEQ      0x2000822e ; __printf + 86
        0x20008224:    1df6        ..      ADDS     r6,r6,#7
        0x20008226:    08f6        ..      LSRS     r6,r6,#3
        0x20008228:    00f6        ..      LSLS     r6,r6,#3
        0x2000822a:    3608        .6      ADDS     r6,r6,#8
        0x2000822c:    e7d9        ..      B        0x200081e2 ; __printf + 10
        0x2000822e:    1d36        6.      ADDS     r6,r6,#4
        0x20008230:    e7d7        ..      B        0x200081e2 ; __printf + 10
        0x20008232:    6862        bh      LDR      r2,[r4,#4]
        0x20008234:    4628        (F      MOV      r0,r5
        0x20008236:    68a1        .h      LDR      r1,[r4,#8]
        0x20008238:    4790        .G      BLX      r2
        0x2000823a:    6a20         j      LDR      r0,[r4,#0x20]
        0x2000823c:    1c40        @.      ADDS     r0,r0,#1
        0x2000823e:    e7cf        ..      B        0x200081e0 ; __printf + 8
        0x20008240:    6a20         j      LDR      r0,[r4,#0x20]
        0x20008242:    bdf8        ..      POP      {r3-r7,pc}
    .text
    _printf_str
        0x20008244:    b570        p.      PUSH     {r4-r6,lr}
        0x20008246:    460c        .F      MOV      r4,r1
        0x20008248:    4605        .F      MOV      r5,r0
        0x2000824a:    2a01        .*      CMP      r2,#1
        0x2000824c:    d005        ..      BEQ      0x2000825a ; _printf_str + 22
        0x2000824e:    7828        (x      LDRB     r0,[r5,#0]
        0x20008250:    0680        ..      LSLS     r0,r0,#26
        0x20008252:    d500        ..      BPL      0x20008256 ; _printf_str + 18
        0x20008254:    69ea        .i      LDR      r2,[r5,#0x1c]
        0x20008256:    2300        .#      MOVS     r3,#0
        0x20008258:    e002        ..      B        0x20008260 ; _printf_str + 28
        0x2000825a:    2301        .#      MOVS     r3,#1
        0x2000825c:    e005        ..      B        0x2000826a ; _printf_str + 38
        0x2000825e:    1c5b        [.      ADDS     r3,r3,#1
        0x20008260:    4293        .B      CMP      r3,r2
        0x20008262:    d202        ..      BCS      0x2000826a ; _printf_str + 38
        0x20008264:    5ce0        .\      LDRB     r0,[r4,r3]
        0x20008266:    2800        .(      CMP      r0,#0
        0x20008268:    d1f9        ..      BNE      0x2000825e ; _printf_str + 26
        0x2000826a:    69a8        .i      LDR      r0,[r5,#0x18]
        0x2000826c:    18e6        ..      ADDS     r6,r4,r3
        0x2000826e:    1ac0        ..      SUBS     r0,r0,r3
        0x20008270:    61a8        .a      STR      r0,[r5,#0x18]
        0x20008272:    6a28        (j      LDR      r0,[r5,#0x20]
        0x20008274:    18c0        ..      ADDS     r0,r0,r3
        0x20008276:    6228        (b      STR      r0,[r5,#0x20]
        0x20008278:    4628        (F      MOV      r0,r5
        0x2000827a:    46c0        .F      MOV      r8,r8
        0x2000827c:    46c0        .F      MOV      r8,r8
        0x2000827e:    e004        ..      B        0x2000828a ; _printf_str + 70
        0x20008280:    686a        jh      LDR      r2,[r5,#4]
        0x20008282:    7820         x      LDRB     r0,[r4,#0]
        0x20008284:    68a9        .h      LDR      r1,[r5,#8]
        0x20008286:    1c64        d.      ADDS     r4,r4,#1
        0x20008288:    4790        .G      BLX      r2
        0x2000828a:    42b4        .B      CMP      r4,r6
        0x2000828c:    d3f8        ..      BCC      0x20008280 ; _printf_str + 60
        0x2000828e:    4628        (F      MOV      r0,r5
        0x20008290:    46c0        .F      MOV      r8,r8
        0x20008292:    46c0        .F      MOV      r8,r8
        0x20008294:    bd70        p.      POP      {r4-r6,pc}
        0x20008296:    0000        ..      MOVS     r0,r0
    .text
    _printf_int_dec
        0x20008298:    b5f7        ..      PUSH     {r0-r2,r4-r7,lr}
        0x2000829a:    2500        .%      MOVS     r5,#0
        0x2000829c:    2975        u)      CMP      r1,#0x75
        0x2000829e:    6810        .h      LDR      r0,[r2,#0]
        0x200082a0:    9900        ..      LDR      r1,[sp,#0]
        0x200082a2:    a614        ..      ADR      r6,{pc}+0x52 ; 0x200082f4
        0x200082a4:    d011        ..      BEQ      0x200082ca ; _printf_int_dec + 50
        0x200082a6:    46c0        .F      MOV      r8,r8
        0x200082a8:    46c0        .F      MOV      r8,r8
        0x200082aa:    2800        .(      CMP      r0,#0
        0x200082ac:    da02        ..      BGE      0x200082b4 ; _printf_int_dec + 28
        0x200082ae:    4240        @B      RSBS     r0,r0,#0
        0x200082b0:    a611        ..      ADR      r6,{pc}+0x48 ; 0x200082f8
        0x200082b2:    e008        ..      B        0x200082c6 ; _printf_int_dec + 46
        0x200082b4:    9900        ..      LDR      r1,[sp,#0]
        0x200082b6:    6809        .h      LDR      r1,[r1,#0]
        0x200082b8:    078a        ..      LSLS     r2,r1,#30
        0x200082ba:    d501        ..      BPL      0x200082c0 ; _printf_int_dec + 40
        0x200082bc:    a60f        ..      ADR      r6,{pc}+0x40 ; 0x200082fc
        0x200082be:    e002        ..      B        0x200082c6 ; _printf_int_dec + 46
        0x200082c0:    0749        I.      LSLS     r1,r1,#29
        0x200082c2:    d504        ..      BPL      0x200082ce ; _printf_int_dec + 54
        0x200082c4:    a60e        ..      ADR      r6,{pc}+0x3c ; 0x20008300
        0x200082c6:    2501        .%      MOVS     r5,#1
        0x200082c8:    e001        ..      B        0x200082ce ; _printf_int_dec + 54
        0x200082ca:    46c0        .F      MOV      r8,r8
        0x200082cc:    46c0        .F      MOV      r8,r8
        0x200082ce:    9f00        ..      LDR      r7,[sp,#0]
        0x200082d0:    2400        .$      MOVS     r4,#0
        0x200082d2:    3724        $7      ADDS     r7,r7,#0x24
        0x200082d4:    e004        ..      B        0x200082e0 ; _printf_int_dec + 72
        0x200082d6:    f000f953    ..S.    BL       __rt_udiv10 ; 0x20008580
        0x200082da:    3130        01      ADDS     r1,r1,#0x30
        0x200082dc:    5539        9U      STRB     r1,[r7,r4]
        0x200082de:    1c64        d.      ADDS     r4,r4,#1
        0x200082e0:    2800        .(      CMP      r0,#0
        0x200082e2:    d1f8        ..      BNE      0x200082d6 ; _printf_int_dec + 62
        0x200082e4:    462b        +F      MOV      r3,r5
        0x200082e6:    4632        2F      MOV      r2,r6
        0x200082e8:    4621        !F      MOV      r1,r4
        0x200082ea:    9800        ..      LDR      r0,[sp,#0]
        0x200082ec:    f000f8c4    ....    BL       _printf_int_common ; 0x20008478
        0x200082f0:    bdfe        ..      POP      {r1-r7,pc}
    $d
        0x200082f2:    0000        ..      DCW    0
        0x200082f4:    00000000    ....    DCD    0
        0x200082f8:    0000002d    -...    DCD    45
        0x200082fc:    0000002b    +...    DCD    43
        0x20008300:    00000020     ...    DCD    32
    $t
    .text
    __aeabi_uidiv
    __aeabi_uidivmod
        0x20008304:    2200        ."      MOVS     r2,#0
        0x20008306:    0903        ..      LSRS     r3,r0,#4
        0x20008308:    428b        .B      CMP      r3,r1
        0x2000830a:    d32c        ,.      BCC      0x20008366 ; __aeabi_idiv + 78
        0x2000830c:    0a03        ..      LSRS     r3,r0,#8
        0x2000830e:    428b        .B      CMP      r3,r1
        0x20008310:    d311        ..      BCC      0x20008336 ; __aeabi_idiv + 30
        0x20008312:    2300        .#      MOVS     r3,#0
        0x20008314:    469c        .F      MOV      r12,r3
        0x20008316:    e04e        N.      B        0x200083b6 ; __aeabi_idiv + 158
    __aeabi_idiv
    __aeabi_idivmod
        0x20008318:    4603        .F      MOV      r3,r0
        0x2000831a:    430b        .C      ORRS     r3,r3,r1
        0x2000831c:    d43c        <.      BMI      0x20008398 ; __aeabi_idiv + 128
        0x2000831e:    2200        ."      MOVS     r2,#0
        0x20008320:    0843        C.      LSRS     r3,r0,#1
        0x20008322:    428b        .B      CMP      r3,r1
        0x20008324:    d331        1.      BCC      0x2000838a ; __aeabi_idiv + 114
        0x20008326:    0903        ..      LSRS     r3,r0,#4
        0x20008328:    428b        .B      CMP      r3,r1
        0x2000832a:    d31c        ..      BCC      0x20008366 ; __aeabi_idiv + 78
        0x2000832c:    0a03        ..      LSRS     r3,r0,#8
        0x2000832e:    428b        .B      CMP      r3,r1
        0x20008330:    d301        ..      BCC      0x20008336 ; __aeabi_idiv + 30
        0x20008332:    4694        .F      MOV      r12,r2
        0x20008334:    e03f        ?.      B        0x200083b6 ; __aeabi_idiv + 158
        0x20008336:    09c3        ..      LSRS     r3,r0,#7
        0x20008338:    428b        .B      CMP      r3,r1
        0x2000833a:    d301        ..      BCC      0x20008340 ; __aeabi_idiv + 40
        0x2000833c:    01cb        ..      LSLS     r3,r1,#7
        0x2000833e:    1ac0        ..      SUBS     r0,r0,r3
        0x20008340:    4152        RA      ADCS     r2,r2,r2
        0x20008342:    0983        ..      LSRS     r3,r0,#6
        0x20008344:    428b        .B      CMP      r3,r1
        0x20008346:    d301        ..      BCC      0x2000834c ; __aeabi_idiv + 52
        0x20008348:    018b        ..      LSLS     r3,r1,#6
        0x2000834a:    1ac0        ..      SUBS     r0,r0,r3
        0x2000834c:    4152        RA      ADCS     r2,r2,r2
        0x2000834e:    0943        C.      LSRS     r3,r0,#5
        0x20008350:    428b        .B      CMP      r3,r1
        0x20008352:    d301        ..      BCC      0x20008358 ; __aeabi_idiv + 64
        0x20008354:    014b        K.      LSLS     r3,r1,#5
        0x20008356:    1ac0        ..      SUBS     r0,r0,r3
        0x20008358:    4152        RA      ADCS     r2,r2,r2
        0x2000835a:    0903        ..      LSRS     r3,r0,#4
        0x2000835c:    428b        .B      CMP      r3,r1
        0x2000835e:    d301        ..      BCC      0x20008364 ; __aeabi_idiv + 76
        0x20008360:    010b        ..      LSLS     r3,r1,#4
        0x20008362:    1ac0        ..      SUBS     r0,r0,r3
        0x20008364:    4152        RA      ADCS     r2,r2,r2
        0x20008366:    08c3        ..      LSRS     r3,r0,#3
        0x20008368:    428b        .B      CMP      r3,r1
        0x2000836a:    d301        ..      BCC      0x20008370 ; __aeabi_idiv + 88
        0x2000836c:    00cb        ..      LSLS     r3,r1,#3
        0x2000836e:    1ac0        ..      SUBS     r0,r0,r3
        0x20008370:    4152        RA      ADCS     r2,r2,r2
        0x20008372:    0883        ..      LSRS     r3,r0,#2
        0x20008374:    428b        .B      CMP      r3,r1
        0x20008376:    d301        ..      BCC      0x2000837c ; __aeabi_idiv + 100
        0x20008378:    008b        ..      LSLS     r3,r1,#2
        0x2000837a:    1ac0        ..      SUBS     r0,r0,r3
        0x2000837c:    4152        RA      ADCS     r2,r2,r2
        0x2000837e:    0843        C.      LSRS     r3,r0,#1
        0x20008380:    428b        .B      CMP      r3,r1
        0x20008382:    d301        ..      BCC      0x20008388 ; __aeabi_idiv + 112
        0x20008384:    004b        K.      LSLS     r3,r1,#1
        0x20008386:    1ac0        ..      SUBS     r0,r0,r3
        0x20008388:    4152        RA      ADCS     r2,r2,r2
        0x2000838a:    1a41        A.      SUBS     r1,r0,r1
        0x2000838c:    d200        ..      BCS      0x20008390 ; __aeabi_idiv + 120
        0x2000838e:    4601        .F      MOV      r1,r0
        0x20008390:    4152        RA      ADCS     r2,r2,r2
        0x20008392:    4610        .F      MOV      r0,r2
        0x20008394:    4770        pG      BX       lr
        0x20008396:    e05d        ].      B        0x20008454 ; __aeabi_idiv + 316
        0x20008398:    0fca        ..      LSRS     r2,r1,#31
        0x2000839a:    d000        ..      BEQ      0x2000839e ; __aeabi_idiv + 134
        0x2000839c:    4249        IB      RSBS     r1,r1,#0
        0x2000839e:    1003        ..      ASRS     r3,r0,#32
        0x200083a0:    d300        ..      BCC      0x200083a4 ; __aeabi_idiv + 140
        0x200083a2:    4240        @B      RSBS     r0,r0,#0
        0x200083a4:    4053        S@      EORS     r3,r3,r2
        0x200083a6:    469c        .F      MOV      r12,r3
        0x200083a8:    2200        ."      MOVS     r2,#0
        0x200083aa:    0903        ..      LSRS     r3,r0,#4
        0x200083ac:    428b        .B      CMP      r3,r1
        0x200083ae:    d32d        -.      BCC      0x2000840c ; __aeabi_idiv + 244
        0x200083b0:    0a03        ..      LSRS     r3,r0,#8
        0x200083b2:    428b        .B      CMP      r3,r1
        0x200083b4:    d312        ..      BCC      0x200083dc ; __aeabi_idiv + 196
        0x200083b6:    0189        ..      LSLS     r1,r1,#6
        0x200083b8:    22fc        ."      MOVS     r2,#0xfc
        0x200083ba:    ba12        ..      REV      r2,r2
        0x200083bc:    0a03        ..      LSRS     r3,r0,#8
        0x200083be:    428b        .B      CMP      r3,r1
        0x200083c0:    d30c        ..      BCC      0x200083dc ; __aeabi_idiv + 196
        0x200083c2:    0189        ..      LSLS     r1,r1,#6
        0x200083c4:    1192        ..      ASRS     r2,r2,#6
        0x200083c6:    428b        .B      CMP      r3,r1
        0x200083c8:    d308        ..      BCC      0x200083dc ; __aeabi_idiv + 196
        0x200083ca:    0189        ..      LSLS     r1,r1,#6
        0x200083cc:    1192        ..      ASRS     r2,r2,#6
        0x200083ce:    428b        .B      CMP      r3,r1
        0x200083d0:    d304        ..      BCC      0x200083dc ; __aeabi_idiv + 196
        0x200083d2:    0189        ..      LSLS     r1,r1,#6
        0x200083d4:    d03a        :.      BEQ      0x2000844c ; __aeabi_idiv + 308
        0x200083d6:    1192        ..      ASRS     r2,r2,#6
        0x200083d8:    e000        ..      B        0x200083dc ; __aeabi_idiv + 196
        0x200083da:    0989        ..      LSRS     r1,r1,#6
        0x200083dc:    09c3        ..      LSRS     r3,r0,#7
        0x200083de:    428b        .B      CMP      r3,r1
        0x200083e0:    d301        ..      BCC      0x200083e6 ; __aeabi_idiv + 206
        0x200083e2:    01cb        ..      LSLS     r3,r1,#7
        0x200083e4:    1ac0        ..      SUBS     r0,r0,r3
        0x200083e6:    4152        RA      ADCS     r2,r2,r2
        0x200083e8:    0983        ..      LSRS     r3,r0,#6
        0x200083ea:    428b        .B      CMP      r3,r1
        0x200083ec:    d301        ..      BCC      0x200083f2 ; __aeabi_idiv + 218
        0x200083ee:    018b        ..      LSLS     r3,r1,#6
        0x200083f0:    1ac0        ..      SUBS     r0,r0,r3
        0x200083f2:    4152        RA      ADCS     r2,r2,r2
        0x200083f4:    0943        C.      LSRS     r3,r0,#5
        0x200083f6:    428b        .B      CMP      r3,r1
        0x200083f8:    d301        ..      BCC      0x200083fe ; __aeabi_idiv + 230
        0x200083fa:    014b        K.      LSLS     r3,r1,#5
        0x200083fc:    1ac0        ..      SUBS     r0,r0,r3
        0x200083fe:    4152        RA      ADCS     r2,r2,r2
        0x20008400:    0903        ..      LSRS     r3,r0,#4
        0x20008402:    428b        .B      CMP      r3,r1
        0x20008404:    d301        ..      BCC      0x2000840a ; __aeabi_idiv + 242
        0x20008406:    010b        ..      LSLS     r3,r1,#4
        0x20008408:    1ac0        ..      SUBS     r0,r0,r3
        0x2000840a:    4152        RA      ADCS     r2,r2,r2
        0x2000840c:    08c3        ..      LSRS     r3,r0,#3
        0x2000840e:    428b        .B      CMP      r3,r1
        0x20008410:    d301        ..      BCC      0x20008416 ; __aeabi_idiv + 254
        0x20008412:    00cb        ..      LSLS     r3,r1,#3
        0x20008414:    1ac0        ..      SUBS     r0,r0,r3
        0x20008416:    4152        RA      ADCS     r2,r2,r2
        0x20008418:    0883        ..      LSRS     r3,r0,#2
        0x2000841a:    428b        .B      CMP      r3,r1
        0x2000841c:    d301        ..      BCC      0x20008422 ; __aeabi_idiv + 266
        0x2000841e:    008b        ..      LSLS     r3,r1,#2
        0x20008420:    1ac0        ..      SUBS     r0,r0,r3
        0x20008422:    4152        RA      ADCS     r2,r2,r2
        0x20008424:    d2d9        ..      BCS      0x200083da ; __aeabi_idiv + 194
        0x20008426:    0843        C.      LSRS     r3,r0,#1
        0x20008428:    428b        .B      CMP      r3,r1
        0x2000842a:    d301        ..      BCC      0x20008430 ; __aeabi_idiv + 280
        0x2000842c:    004b        K.      LSLS     r3,r1,#1
        0x2000842e:    1ac0        ..      SUBS     r0,r0,r3
        0x20008430:    4152        RA      ADCS     r2,r2,r2
        0x20008432:    1a41        A.      SUBS     r1,r0,r1
        0x20008434:    d200        ..      BCS      0x20008438 ; __aeabi_idiv + 288
        0x20008436:    4601        .F      MOV      r1,r0
        0x20008438:    4152        RA      ADCS     r2,r2,r2
        0x2000843a:    4610        .F      MOV      r0,r2
        0x2000843c:    4663        cF      MOV      r3,r12
        0x2000843e:    105b        [.      ASRS     r3,r3,#1
        0x20008440:    d301        ..      BCC      0x20008446 ; __aeabi_idiv + 302
        0x20008442:    4240        @B      RSBS     r0,r0,#0
        0x20008444:    2b00        .+      CMP      r3,#0
        0x20008446:    d500        ..      BPL      0x2000844a ; __aeabi_idiv + 306
        0x20008448:    4249        IB      RSBS     r1,r1,#0
        0x2000844a:    4770        pG      BX       lr
        0x2000844c:    4663        cF      MOV      r3,r12
        0x2000844e:    105b        [.      ASRS     r3,r3,#1
        0x20008450:    d300        ..      BCC      0x20008454 ; __aeabi_idiv + 316
        0x20008452:    4240        @B      RSBS     r0,r0,#0
        0x20008454:    b501        ..      PUSH     {r0,lr}
        0x20008456:    4905        .I      LDR      r1,[pc,#20] ; [0x2000846c] = 0x7fffffff
        0x20008458:    2800        .(      CMP      r0,#0
        0x2000845a:    dc02        ..      BGT      0x20008462 ; __aeabi_idiv + 330
        0x2000845c:    1c49        I.      ADDS     r1,r1,#1
        0x2000845e:    4008        .@      ANDS     r0,r0,r1
        0x20008460:    e000        ..      B        0x20008464 ; __aeabi_idiv + 332
        0x20008462:    4608        .F      MOV      r0,r1
        0x20008464:    46c0        .F      MOV      r8,r8
        0x20008466:    46c0        .F      MOV      r8,r8
        0x20008468:    bd02        ..      POP      {r1,pc}
        0x2000846a:    bf00        ..      NOP      
    $d
        0x2000846c:    7fffffff    ....    DCD    2147483647
    $t
    .text
    __use_two_region_memory
        0x20008470:    4770        pG      BX       lr
    __rt_heap_escrow$2region
        0x20008472:    4770        pG      BX       lr
    __rt_heap_expand$2region
        0x20008474:    4770        pG      BX       lr
    .text
    __I$use$semihosting
    __use_no_semihosting_swi
        0x20008476:    4770        pG      BX       lr
    .text
    _printf_int_common
        0x20008478:    b5ff        ..      PUSH     {r0-r7,lr}
        0x2000847a:    4604        .F      MOV      r4,r0
        0x2000847c:    460d        .F      MOV      r5,r1
        0x2000847e:    b081        ..      SUB      sp,sp,#4
        0x20008480:    3024        $0      ADDS     r0,r0,#0x24
        0x20008482:    9000        ..      STR      r0,[sp,#0]
        0x20008484:    6821        !h      LDR      r1,[r4,#0]
        0x20008486:    0688        ..      LSLS     r0,r1,#26
        0x20008488:    d504        ..      BPL      0x20008494 ; _printf_int_common + 28
        0x2000848a:    2210        ."      MOVS     r2,#0x10
        0x2000848c:    69e0        .i      LDR      r0,[r4,#0x1c]
        0x2000848e:    4391        .C      BICS     r1,r1,r2
        0x20008490:    6021        !`      STR      r1,[r4,#0]
        0x20008492:    e000        ..      B        0x20008496 ; _printf_int_common + 30
        0x20008494:    2001        .       MOVS     r0,#1
        0x20008496:    42a8        .B      CMP      r0,r5
        0x20008498:    dd01        ..      BLE      0x2000849e ; _printf_int_common + 38
        0x2000849a:    1b47        G.      SUBS     r7,r0,r5
        0x2000849c:    e000        ..      B        0x200084a0 ; _printf_int_common + 40
        0x2000849e:    2700        .'      MOVS     r7,#0
        0x200084a0:    9804        ..      LDR      r0,[sp,#0x10]
        0x200084a2:    69a1        .i      LDR      r1,[r4,#0x18]
        0x200084a4:    197a        z.      ADDS     r2,r7,r5
        0x200084a6:    1810        ..      ADDS     r0,r2,r0
        0x200084a8:    1a08        ..      SUBS     r0,r1,r0
        0x200084aa:    61a0        .a      STR      r0,[r4,#0x18]
        0x200084ac:    7820         x      LDRB     r0,[r4,#0]
        0x200084ae:    06c0        ..      LSLS     r0,r0,#27
        0x200084b0:    d402        ..      BMI      0x200084b8 ; _printf_int_common + 64
        0x200084b2:    4620         F      MOV      r0,r4
        0x200084b4:    46c0        .F      MOV      r8,r8
        0x200084b6:    46c0        .F      MOV      r8,r8
        0x200084b8:    2600        .&      MOVS     r6,#0
        0x200084ba:    e008        ..      B        0x200084ce ; _printf_int_common + 86
        0x200084bc:    9803        ..      LDR      r0,[sp,#0xc]
        0x200084be:    6862        bh      LDR      r2,[r4,#4]
        0x200084c0:    68a1        .h      LDR      r1,[r4,#8]
        0x200084c2:    5d80        .]      LDRB     r0,[r0,r6]
        0x200084c4:    4790        .G      BLX      r2
        0x200084c6:    6a20         j      LDR      r0,[r4,#0x20]
        0x200084c8:    1c40        @.      ADDS     r0,r0,#1
        0x200084ca:    1c76        v.      ADDS     r6,r6,#1
        0x200084cc:    6220         b      STR      r0,[r4,#0x20]
        0x200084ce:    9804        ..      LDR      r0,[sp,#0x10]
        0x200084d0:    4286        .B      CMP      r6,r0
        0x200084d2:    dbf3        ..      BLT      0x200084bc ; _printf_int_common + 68
        0x200084d4:    7820         x      LDRB     r0,[r4,#0]
        0x200084d6:    06c0        ..      LSLS     r0,r0,#27
        0x200084d8:    d50a        ..      BPL      0x200084f0 ; _printf_int_common + 120
        0x200084da:    4620         F      MOV      r0,r4
        0x200084dc:    46c0        .F      MOV      r8,r8
        0x200084de:    46c0        .F      MOV      r8,r8
        0x200084e0:    e006        ..      B        0x200084f0 ; _printf_int_common + 120
        0x200084e2:    6862        bh      LDR      r2,[r4,#4]
        0x200084e4:    68a1        .h      LDR      r1,[r4,#8]
        0x200084e6:    2030        0       MOVS     r0,#0x30
        0x200084e8:    4790        .G      BLX      r2
        0x200084ea:    6a20         j      LDR      r0,[r4,#0x20]
        0x200084ec:    1c40        @.      ADDS     r0,r0,#1
        0x200084ee:    6220         b      STR      r0,[r4,#0x20]
        0x200084f0:    4638        8F      MOV      r0,r7
        0x200084f2:    1e7f        ..      SUBS     r7,r7,#1
        0x200084f4:    2800        .(      CMP      r0,#0
        0x200084f6:    dcf4        ..      BGT      0x200084e2 ; _printf_int_common + 106
        0x200084f8:    e007        ..      B        0x2000850a ; _printf_int_common + 146
        0x200084fa:    9800        ..      LDR      r0,[sp,#0]
        0x200084fc:    6862        bh      LDR      r2,[r4,#4]
        0x200084fe:    68a1        .h      LDR      r1,[r4,#8]
        0x20008500:    5d40        @]      LDRB     r0,[r0,r5]
        0x20008502:    4790        .G      BLX      r2
        0x20008504:    6a20         j      LDR      r0,[r4,#0x20]
        0x20008506:    1c40        @.      ADDS     r0,r0,#1
        0x20008508:    6220         b      STR      r0,[r4,#0x20]
        0x2000850a:    4628        (F      MOV      r0,r5
        0x2000850c:    1e6d        m.      SUBS     r5,r5,#1
        0x2000850e:    2800        .(      CMP      r0,#0
        0x20008510:    dcf3        ..      BGT      0x200084fa ; _printf_int_common + 130
        0x20008512:    4620         F      MOV      r0,r4
        0x20008514:    46c0        .F      MOV      r8,r8
        0x20008516:    46c0        .F      MOV      r8,r8
        0x20008518:    7820         x      LDRB     r0,[r4,#0]
        0x2000851a:    0600        ..      LSLS     r0,r0,#24
        0x2000851c:    d502        ..      BPL      0x20008524 ; _printf_int_common + 172
        0x2000851e:    2002        .       MOVS     r0,#2
        0x20008520:    b005        ..      ADD      sp,sp,#0x14
        0x20008522:    bdf0        ..      POP      {r4-r7,pc}
        0x20008524:    2001        .       MOVS     r0,#1
        0x20008526:    e7fb        ..      B        0x20008520 ; _printf_int_common + 168
    .text
    _printf_cs_common
        0x20008528:    b510        ..      PUSH     {r4,lr}
        0x2000852a:    6943        Ci      LDR      r3,[r0,#0x14]
        0x2000852c:    2b00        .+      CMP      r3,#0
        0x2000852e:    d002        ..      BEQ      0x20008536 ; _printf_cs_common + 14
        0x20008530:    46c0        .F      MOV      r8,r8
        0x20008532:    46c0        .F      MOV      r8,r8
        0x20008534:    e001        ..      B        0x2000853a ; _printf_cs_common + 18
        0x20008536:    f7fffe85    ....    BL       _printf_str ; 0x20008244
        0x2000853a:    2001        .       MOVS     r0,#1
        0x2000853c:    bd10        ..      POP      {r4,pc}
    _printf_char
        0x2000853e:    7812        .x      LDRB     r2,[r2,#0]
        0x20008540:    4601        .F      MOV      r1,r0
        0x20008542:    3124        $1      ADDS     r1,r1,#0x24
        0x20008544:    700a        .p      STRB     r2,[r1,#0]
        0x20008546:    2200        ."      MOVS     r2,#0
        0x20008548:    704a        Jp      STRB     r2,[r1,#1]
        0x2000854a:    2201        ."      MOVS     r2,#1
        0x2000854c:    e7ec        ..      B        _printf_cs_common ; 0x20008528
    _printf_string
        0x2000854e:    6811        .h      LDR      r1,[r2,#0]
        0x20008550:    2200        ."      MOVS     r2,#0
        0x20008552:    43d2        .C      MVNS     r2,r2
        0x20008554:    e7e8        ..      B        _printf_cs_common ; 0x20008528
        0x20008556:    0000        ..      MOVS     r0,r0
    .text
    _printf_char_file
        0x20008558:    4b08        .K      LDR      r3,[pc,#32] ; [0x2000857c] = 0x68f
        0x2000855a:    b570        p.      PUSH     {r4-r6,lr}
        0x2000855c:    460d        .F      MOV      r5,r1
        0x2000855e:    447b        {D      ADD      r3,r3,pc
        0x20008560:    f000f827    ..'.    BL       _printf_char_common ; 0x200085b2
        0x20008564:    4604        .F      MOV      r4,r0
        0x20008566:    4628        (F      MOV      r0,r5
        0x20008568:    f000fad6    ....    BL       ferror ; 0x20008b18
        0x2000856c:    2800        .(      CMP      r0,#0
        0x2000856e:    d002        ..      BEQ      0x20008576 ; _printf_char_file + 30
        0x20008570:    2000        .       MOVS     r0,#0
        0x20008572:    43c0        .C      MVNS     r0,r0
        0x20008574:    bd70        p.      POP      {r4-r6,pc}
        0x20008576:    4620         F      MOV      r0,r4
        0x20008578:    bd70        p.      POP      {r4-r6,pc}
    $d
        0x2000857a:    0000        ..      DCW    0
        0x2000857c:    0000068f    ....    DCD    1679
    $t
    .text
    __rt_udiv10
        0x20008580:    4601        .F      MOV      r1,r0
        0x20008582:    0880        ..      LSRS     r0,r0,#2
        0x20008584:    1a08        ..      SUBS     r0,r1,r0
        0x20008586:    0902        ..      LSRS     r2,r0,#4
        0x20008588:    1810        ..      ADDS     r0,r2,r0
        0x2000858a:    0a02        ..      LSRS     r2,r0,#8
        0x2000858c:    1810        ..      ADDS     r0,r2,r0
        0x2000858e:    0c02        ..      LSRS     r2,r0,#16
        0x20008590:    1810        ..      ADDS     r0,r2,r0
        0x20008592:    08c0        ..      LSRS     r0,r0,#3
        0x20008594:    0082        ..      LSLS     r2,r0,#2
        0x20008596:    1812        ..      ADDS     r2,r2,r0
        0x20008598:    0052        R.      LSLS     r2,r2,#1
        0x2000859a:    1a89        ..      SUBS     r1,r1,r2
        0x2000859c:    e001        ..      B        0x200085a2 ; __rt_udiv10 + 34
        0x2000859e:    1c40        @.      ADDS     r0,r0,#1
        0x200085a0:    390a        .9      SUBS     r1,r1,#0xa
        0x200085a2:    290a        .)      CMP      r1,#0xa
        0x200085a4:    d2fb        ..      BCS      0x2000859e ; __rt_udiv10 + 30
        0x200085a6:    4770        pG      BX       lr
    .text
    _printf_input_char
        0x200085a8:    6901        .i      LDR      r1,[r0,#0x10]
        0x200085aa:    1c4a        J.      ADDS     r2,r1,#1
        0x200085ac:    6102        .a      STR      r2,[r0,#0x10]
        0x200085ae:    7808        .x      LDRB     r0,[r1,#0]
        0x200085b0:    4770        pG      BX       lr
    _printf_char_common
        0x200085b2:    b500        ..      PUSH     {lr}
        0x200085b4:    b08f        ..      SUB      sp,sp,#0x3c
        0x200085b6:    9102        ..      STR      r1,[sp,#8]
        0x200085b8:    2100        .!      MOVS     r1,#0
        0x200085ba:    9105        ..      STR      r1,[sp,#0x14]
        0x200085bc:    4905        .I      LDR      r1,[pc,#20] ; [0x200085d4] = 0xffffffe5
        0x200085be:    9301        ..      STR      r3,[sp,#4]
        0x200085c0:    4479        yD      ADD      r1,r1,pc
        0x200085c2:    9103        ..      STR      r1,[sp,#0xc]
        0x200085c4:    4611        .F      MOV      r1,r2
        0x200085c6:    9004        ..      STR      r0,[sp,#0x10]
        0x200085c8:    4668        hF      MOV      r0,sp
        0x200085ca:    f7fffe05    ....    BL       __printf ; 0x200081d8
        0x200085ce:    b00f        ..      ADD      sp,sp,#0x3c
        0x200085d0:    bd00        ..      POP      {pc}
    $d
        0x200085d2:    0000        ..      DCW    0
        0x200085d4:    ffffffe5    ....    DCD    4294967269
    $t
    .text
    exit
        0x200085d8:    b510        ..      PUSH     {r4,lr}
        0x200085da:    4604        .F      MOV      r4,r0
        0x200085dc:    46c0        .F      MOV      r8,r8
        0x200085de:    46c0        .F      MOV      r8,r8
        0x200085e0:    4620         F      MOV      r0,r4
        0x200085e2:    f7fffdc7    ....    BL       __rt_exit ; 0x20008174
        0x200085e6:    bd10        ..      POP      {r4,pc}
    .text
    __decompress
    __decompress0
        0x200085e8:    b530        0.      PUSH     {r4,r5,lr}
        0x200085ea:    188c        ..      ADDS     r4,r1,r2
        0x200085ec:    7802        .x      LDRB     r2,[r0,#0]
        0x200085ee:    1c40        @.      ADDS     r0,r0,#1
        0x200085f0:    0713        ..      LSLS     r3,r2,#28
        0x200085f2:    0f1b        ..      LSRS     r3,r3,#28
        0x200085f4:    d101        ..      BNE      0x200085fa ; __decompress + 18
        0x200085f6:    7803        .x      LDRB     r3,[r0,#0]
        0x200085f8:    1c40        @.      ADDS     r0,r0,#1
        0x200085fa:    0912        ..      LSRS     r2,r2,#4
        0x200085fc:    d106        ..      BNE      0x2000860c ; __decompress + 36
        0x200085fe:    7802        .x      LDRB     r2,[r0,#0]
        0x20008600:    1c40        @.      ADDS     r0,r0,#1
        0x20008602:    e003        ..      B        0x2000860c ; __decompress + 36
        0x20008604:    7805        .x      LDRB     r5,[r0,#0]
        0x20008606:    1c40        @.      ADDS     r0,r0,#1
        0x20008608:    700d        .p      STRB     r5,[r1,#0]
        0x2000860a:    1c49        I.      ADDS     r1,r1,#1
        0x2000860c:    1e5b        [.      SUBS     r3,r3,#1
        0x2000860e:    d1f9        ..      BNE      0x20008604 ; __decompress + 28
        0x20008610:    e001        ..      B        0x20008616 ; __decompress + 46
        0x20008612:    700b        .p      STRB     r3,[r1,#0]
        0x20008614:    1c49        I.      ADDS     r1,r1,#1
        0x20008616:    1e52        R.      SUBS     r2,r2,#1
        0x20008618:    d1fb        ..      BNE      0x20008612 ; __decompress + 42
        0x2000861a:    42a1        .B      CMP      r1,r4
        0x2000861c:    d3e6        ..      BCC      0x200085ec ; __decompress + 4
        0x2000861e:    2000        .       MOVS     r0,#0
        0x20008620:    bd30        0.      POP      {r4,r5,pc}
    $t.27
    AON_WDT_Handler
        0x20008622:    4770        pG      BX       lr
    AUX_ADC_Handler
        0x20008624:    b580        ..      PUSH     {r7,lr}
        0x20008626:    f000f88b    ....    BL       adc_aux_isr ; 0x20008740
        0x2000862a:    bd80        ..      POP      {r7,pc}
    DMA_Handler
        0x2000862c:    4770        pG      BX       lr
    DUALTIMER_Handler
        0x2000862e:    b580        ..      PUSH     {r7,lr}
        0x20008630:    f000fa0a    ....    BL       dualtimer_hdl_proc ; 0x20008a48
        0x20008634:    bd80        ..      POP      {r7,pc}
    GPIO0_Handler
        0x20008636:    b580        ..      PUSH     {r7,lr}
        0x20008638:    2000        .       MOVS     r0,#0
        0x2000863a:    f000fb3f    ..?.    BL       gpio_irq_hdl ; 0x20008cbc
        0x2000863e:    bd80        ..      POP      {r7,pc}
    GPIO1_Handler
        0x20008640:    b580        ..      PUSH     {r7,lr}
        0x20008642:    2001        .       MOVS     r0,#1
        0x20008644:    f000fb3a    ..:.    BL       gpio_irq_hdl ; 0x20008cbc
        0x20008648:    bd80        ..      POP      {r7,pc}
    GPIO2_Handler
        0x2000864a:    b580        ..      PUSH     {r7,lr}
        0x2000864c:    2002        .       MOVS     r0,#2
        0x2000864e:    f000fb35    ..5.    BL       gpio_irq_hdl ; 0x20008cbc
        0x20008652:    bd80        ..      POP      {r7,pc}
    GPIO3_Handler
        0x20008654:    b580        ..      PUSH     {r7,lr}
        0x20008656:    2003        .       MOVS     r0,#3
        0x20008658:    f000fb30    ..0.    BL       gpio_irq_hdl ; 0x20008cbc
        0x2000865c:    bd80        ..      POP      {r7,pc}
    GPIO4_Handler
        0x2000865e:    b580        ..      PUSH     {r7,lr}
        0x20008660:    2004        .       MOVS     r0,#4
        0x20008662:    f000fb2b    ..+.    BL       gpio_irq_hdl ; 0x20008cbc
        0x20008666:    bd80        ..      POP      {r7,pc}
    GPIO5_Handler
        0x20008668:    b580        ..      PUSH     {r7,lr}
        0x2000866a:    2005        .       MOVS     r0,#5
        0x2000866c:    f000fb26    ..&.    BL       gpio_irq_hdl ; 0x20008cbc
        0x20008670:    bd80        ..      POP      {r7,pc}
    GPIO6_Handler
        0x20008672:    b580        ..      PUSH     {r7,lr}
        0x20008674:    2006        .       MOVS     r0,#6
        0x20008676:    f000fb21    ..!.    BL       gpio_irq_hdl ; 0x20008cbc
        0x2000867a:    bd80        ..      POP      {r7,pc}
    GPIO_Handler
        0x2000867c:    b580        ..      PUSH     {r7,lr}
        0x2000867e:    f000fb25    ..%.    BL       gpio_isr ; 0x20008ccc
        0x20008682:    bd80        ..      POP      {r7,pc}
    I2C_Handler
        0x20008684:    b580        ..      PUSH     {r7,lr}
        0x20008686:    f007fdd3    ....    BL       i2c_isr ; 0x20010230
        0x2000868a:    bd80        ..      POP      {r7,pc}
    KEY_Handler
        0x2000868c:    b580        ..      PUSH     {r7,lr}
        0x2000868e:    f000fcbb    ....    BL       key_isr ; 0x20009008
        0x20008692:    bd80        ..      POP      {r7,pc}
    LOW_BAT_Handler
        0x20008694:    b580        ..      PUSH     {r7,lr}
        0x20008696:    f000fcc1    ....    BL       lbd_isr ; 0x2000901c
        0x2000869a:    bd80        ..      POP      {r7,pc}
    NMI_Handler
        0x2000869c:    4770        pG      BX       lr
    PendSV_Handler
        0x2000869e:    4770        pG      BX       lr
    RADAR_Handler
        0x200086a0:    b580        ..      PUSH     {r7,lr}
        0x200086a2:    f000fe8d    ....    BL       radar_isr ; 0x200093c0
        0x200086a6:    bd80        ..      POP      {r7,pc}
    SPI0_Handler
        0x200086a8:    4770        pG      BX       lr
    SPI1_Handler
        0x200086aa:    4770        pG      BX       lr
    SVC_Handler
        0x200086ac:    4770        pG      BX       lr
    SysTick_Handler
        0x200086ae:    4770        pG      BX       lr
    SystemInit
        0x200086b0:    b580        ..      PUSH     {r7,lr}
        0x200086b2:    480c        .H      LDR      r0,[pc,#48] ; [0x200086e4] = 0xe000ed08
        0x200086b4:    490c        .I      LDR      r1,[pc,#48] ; [0x200086e8] = 0x20008000
        0x200086b6:    6001        .`      STR      r1,[r0,#0]
        0x200086b8:    f000fdf2    ....    BL       pmu_version_id_get ; 0x200092a0
        0x200086bc:    0901        ..      LSRS     r1,r0,#4
        0x200086be:    0100        ..      LSLS     r0,r0,#4
        0x200086c0:    1840        @.      ADDS     r0,r0,r1
        0x200086c2:    b2c0        ..      UXTB     r0,r0
        0x200086c4:    2803        .(      CMP      r0,#3
        0x200086c6:    d801        ..      BHI      0x200086cc ; SystemInit + 28
        0x200086c8:    f000f99e    ....    BL       dcdc_vout_increase ; 0x20008a08
        0x200086cc:    4807        .H      LDR      r0,[pc,#28] ; [0x200086ec] = 0xe000e180
        0x200086ce:    211f        .!      MOVS     r1,#0x1f
        0x200086d0:    6001        .`      STR      r1,[r0,#0]
        0x200086d2:    f3bf8f4f    ..O.    DSB      
        0x200086d6:    f3bf8f6f    ..o.    ISB      
        0x200086da:    b662        b.      CPSIE    i
        0x200086dc:    4804        .H      LDR      r0,[pc,#16] ; [0x200086f0] = 0x20010260
        0x200086de:    4905        .I      LDR      r1,[pc,#20] ; [0x200086f4] = 0x5f5e100
        0x200086e0:    6001        .`      STR      r1,[r0,#0]
        0x200086e2:    bd80        ..      POP      {r7,pc}
    $d.3
    __arm_cp.1_0
        0x200086e4:    e000ed08    ....    DCD    3758157064
    __arm_cp.1_1
        0x200086e8:    20008000    ...     DCD    536903680
    __arm_cp.1_2
        0x200086ec:    e000e180    ....    DCD    3758154112
    __arm_cp.1_3
        0x200086f0:    20010260    `..     DCD    536937056
    __arm_cp.1_4
        0x200086f4:    05f5e100    ....    DCD    100000000
    $t.4
    TIMER0_Handler
        0x200086f8:    b580        ..      PUSH     {r7,lr}
        0x200086fa:    2000        .       MOVS     r0,#0
        0x200086fc:    f001f874    ..t.    BL       timer_isr ; 0x200097e8
        0x20008700:    bd80        ..      POP      {r7,pc}
    TIMER1_Handler
        0x20008702:    b580        ..      PUSH     {r7,lr}
        0x20008704:    2001        .       MOVS     r0,#1
        0x20008706:    f001f86f    ..o.    BL       timer_isr ; 0x200097e8
        0x2000870a:    bd80        ..      POP      {r7,pc}
    TIMER2_Handler
        0x2000870c:    b580        ..      PUSH     {r7,lr}
        0x2000870e:    2002        .       MOVS     r0,#2
        0x20008710:    f001f86a    ..j.    BL       timer_isr ; 0x200097e8
        0x20008714:    bd80        ..      POP      {r7,pc}
    TIMER3_Handler
        0x20008716:    b580        ..      PUSH     {r7,lr}
        0x20008718:    2003        .       MOVS     r0,#3
        0x2000871a:    f001f865    ..e.    BL       timer_isr ; 0x200097e8
        0x2000871e:    bd80        ..      POP      {r7,pc}
    UART0_Handler
        0x20008720:    b580        ..      PUSH     {r7,lr}
        0x20008722:    2000        .       MOVS     r0,#0
        0x20008724:    f001f8c6    ....    BL       uart_isr ; 0x200098b4
        0x20008728:    bd80        ..      POP      {r7,pc}
    UART1_Handler
        0x2000872a:    b580        ..      PUSH     {r7,lr}
        0x2000872c:    2001        .       MOVS     r0,#1
        0x2000872e:    f001f8c1    ....    BL       uart_isr ; 0x200098b4
        0x20008732:    bd80        ..      POP      {r7,pc}
    UART2_Handler
        0x20008734:    b580        ..      PUSH     {r7,lr}
        0x20008736:    2002        .       MOVS     r0,#2
        0x20008738:    f001f8bc    ....    BL       uart_isr ; 0x200098b4
        0x2000873c:    bd80        ..      POP      {r7,pc}
    _sys_exit
        0x2000873e:    e7fe        ..      B        _sys_exit ; 0x2000873e
    adc_aux_isr
        0x20008740:    b580        ..      PUSH     {r7,lr}
        0x20008742:    4807        .H      LDR      r0,[pc,#28] ; [0x20008760] = 0x40103834
        0x20008744:    7841        Ax      LDRB     r1,[r0,#1]
        0x20008746:    06c9        ..      LSLS     r1,r1,#27
        0x20008748:    d509        ..      BPL      0x2000875e ; adc_aux_isr + 30
        0x2000874a:    7842        Bx      LDRB     r2,[r0,#1]
        0x2000874c:    4905        .I      LDR      r1,[pc,#20] ; [0x20008764] = 0x2001031c
        0x2000874e:    6809        .h      LDR      r1,[r1,#0]
        0x20008750:    7800        .x      LDRB     r0,[r0,#0]
        0x20008752:    2900        .)      CMP      r1,#0
        0x20008754:    d003        ..      BEQ      0x2000875e ; adc_aux_isr + 30
        0x20008756:    0712        ..      LSLS     r2,r2,#28
        0x20008758:    0d12        ..      LSRS     r2,r2,#20
        0x2000875a:    1810        ..      ADDS     r0,r2,r0
        0x2000875c:    4788        .G      BLX      r1
        0x2000875e:    bd80        ..      POP      {r7,pc}
    $d.15
    __arm_cp.7_0
        0x20008760:    40103834    48.@    DCD    1074804788
    __arm_cp.7_1
        0x20008764:    2001031c    ...     DCD    536937244
    $t.14
    cfar_isr
        0x20008768:    b580        ..      PUSH     {r7,lr}
        0x2000876a:    2001        .       MOVS     r0,#1
        0x2000876c:    0340        @.      LSLS     r0,r0,#13
        0x2000876e:    4904        .I      LDR      r1,[pc,#16] ; [0x20008780] = 0x40010034
        0x20008770:    680a        .h      LDR      r2,[r1,#0]
        0x20008772:    4302        .C      ORRS     r2,r2,r0
        0x20008774:    600a        .`      STR      r2,[r1,#0]
        0x20008776:    4803        .H      LDR      r0,[pc,#12] ; [0x20008784] = 0x20010308
        0x20008778:    6800        .h      LDR      r0,[r0,#0]
        0x2000877a:    4780        .G      BLX      r0
        0x2000877c:    bd80        ..      POP      {r7,pc}
        0x2000877e:    46c0        .F      MOV      r8,r8
    $d.15
    __arm_cp.7_0
        0x20008780:    40010034    4..@    DCD    1073807412
    __arm_cp.7_1
        0x20008784:    20010308    ...     DCD    536937224
    $t.14
    clk_mcu_get
        0x20008788:    489b        .H      LDR      r0,[pc,#620] ; [0x200089f8] = 0x20010334
        0x2000878a:    6800        .h      LDR      r0,[r0,#0]
        0x2000878c:    4770        pG      BX       lr
        0x2000878e:    46c0        .F      MOV      r8,r8
    clk_mcu_set
        0x20008790:    b5f0        ..      PUSH     {r4-r7,lr}
        0x20008792:    b083        ..      SUB      sp,sp,#0xc
        0x20008794:    4e50        PN      LDR      r6,[pc,#320] ; [0x200088d8] = 0x40105008
        0x20008796:    2800        .(      CMP      r0,#0
        0x20008798:    d005        ..      BEQ      0x200087a6 ; clk_mcu_set + 22
        0x2000879a:    4604        .F      MOV      r4,r0
        0x2000879c:    2701        .'      MOVS     r7,#1
        0x2000879e:    2802        .(      CMP      r0,#2
        0x200087a0:    d00b        ..      BEQ      0x200087ba ; clk_mcu_set + 42
        0x200087a2:    2004        .       MOVS     r0,#4
        0x200087a4:    e00a        ..      B        0x200087bc ; clk_mcu_set + 44
        0x200087a6:    2003        .       MOVS     r0,#3
        0x200087a8:    0700        ..      LSLS     r0,r0,#28
        0x200087aa:    6831        1h      LDR      r1,[r6,#0]
        0x200087ac:    4381        .C      BICS     r1,r1,r0
        0x200087ae:    6031        1`      STR      r1,[r6,#0]
        0x200087b0:    207d        }       MOVS     r0,#0x7d
        0x200087b2:    0200        ..      LSLS     r0,r0,#8
        0x200087b4:    4990        .I      LDR      r1,[pc,#576] ; [0x200089f8] = 0x20010334
        0x200087b6:    6008        .`      STR      r0,[r1,#0]
        0x200087b8:    e08b        ..      B        0x200088d2 ; clk_mcu_set + 322
        0x200087ba:    04b8        ..      LSLS     r0,r7,#18
        0x200087bc:    6832        2h      LDR      r2,[r6,#0]
        0x200087be:    4302        .C      ORRS     r2,r2,r0
        0x200087c0:    6032        2`      STR      r2,[r6,#0]
        0x200087c2:    68b2        .h      LDR      r2,[r6,#8]
        0x200087c4:    4302        .C      ORRS     r2,r2,r0
        0x200087c6:    60b2        .`      STR      r2,[r6,#8]
        0x200087c8:    68f2        .h      LDR      r2,[r6,#0xc]
        0x200087ca:    4302        .C      ORRS     r2,r2,r0
        0x200087cc:    60f2        .`      STR      r2,[r6,#0xc]
        0x200087ce:    2c02        .,      CMP      r4,#2
        0x200087d0:    d101        ..      BNE      0x200087d6 ; clk_mcu_set + 70
        0x200087d2:    487e        ~H      LDR      r0,[pc,#504] ; [0x200089cc] = 0xfffe
        0x200087d4:    1c87        ..      ADDS     r7,r0,#2
        0x200087d6:    2c02        .,      CMP      r4,#2
        0x200087d8:    d001        ..      BEQ      0x200087de ; clk_mcu_set + 78
        0x200087da:    4d7d        }M      LDR      r5,[pc,#500] ; [0x200089d0] = 0x1e84800
        0x200087dc:    e000        ..      B        0x200087e0 ; clk_mcu_set + 80
        0x200087de:    4d79        yM      LDR      r5,[pc,#484] ; [0x200089c4] = 0x18cba800
        0x200087e0:    4628        (F      MOV      r0,r5
        0x200087e2:    f7fffd8f    ....    BL       __aeabi_uidiv ; 0x20008304
        0x200087e6:    0401        ..      LSLS     r1,r0,#16
        0x200087e8:    0c49        I.      LSRS     r1,r1,#17
        0x200087ea:    d007        ..      BEQ      0x200087fc ; clk_mcu_set + 108
        0x200087ec:    b282        ..      UXTH     r2,r0
        0x200087ee:    4976        vI      LDR      r1,[pc,#472] ; [0x200089c8] = 0xffff
        0x200087f0:    428a        .B      CMP      r2,r1
        0x200087f2:    d003        ..      BEQ      0x200087fc ; clk_mcu_set + 108
        0x200087f4:    2c02        .,      CMP      r4,#2
        0x200087f6:    d00b        ..      BEQ      0x20008810 ; clk_mcu_set + 128
        0x200087f8:    4938        8I      LDR      r1,[pc,#224] ; [0x200088dc] = 0x3ff0
        0x200087fa:    e00b        ..      B        0x20008814 ; clk_mcu_set + 132
        0x200087fc:    6830        0h      LDR      r0,[r6,#0]
        0x200087fe:    4338        8C      ORRS     r0,r0,r7
        0x20008800:    6030        0`      STR      r0,[r6,#0]
        0x20008802:    68b0        .h      LDR      r0,[r6,#8]
        0x20008804:    4338        8C      ORRS     r0,r0,r7
        0x20008806:    60b0        .`      STR      r0,[r6,#8]
        0x20008808:    68f0        .h      LDR      r0,[r6,#0xc]
        0x2000880a:    4338        8C      ORRS     r0,r0,r7
        0x2000880c:    60f0        .`      STR      r0,[r6,#0xc]
        0x2000880e:    e04f        O.      B        0x200088b0 ; clk_mcu_set + 288
        0x20008810:    21ff        .!      MOVS     r1,#0xff
        0x20008812:    0509        ..      LSLS     r1,r1,#20
        0x20008814:    9202        ..      STR      r2,[sp,#8]
        0x20008816:    2c02        .,      CMP      r4,#2
        0x20008818:    d001        ..      BEQ      0x2000881e ; clk_mcu_set + 142
        0x2000881a:    2204        ."      MOVS     r2,#4
        0x2000881c:    e000        ..      B        0x20008820 ; clk_mcu_set + 144
        0x2000881e:    2214        ."      MOVS     r2,#0x14
        0x20008820:    4090        .@      LSLS     r0,r0,r2
        0x20008822:    4008        .@      ANDS     r0,r0,r1
        0x20008824:    2c02        .,      CMP      r4,#2
        0x20008826:    d001        ..      BEQ      0x2000882c ; clk_mcu_set + 156
        0x20008828:    496a        jI      LDR      r1,[pc,#424] ; [0x200089d4] = 0xffffc00f
        0x2000882a:    e000        ..      B        0x2000882e ; clk_mcu_set + 158
        0x2000882c:    492c        ,I      LDR      r1,[pc,#176] ; [0x200088e0] = 0xf00fffff
        0x2000882e:    6832        2h      LDR      r2,[r6,#0]
        0x20008830:    400a        .@      ANDS     r2,r2,r1
        0x20008832:    4302        .C      ORRS     r2,r2,r0
        0x20008834:    6032        2`      STR      r2,[r6,#0]
        0x20008836:    2202        ."      MOVS     r2,#2
        0x20008838:    2c02        .,      CMP      r4,#2
        0x2000883a:    d001        ..      BEQ      0x20008840 ; clk_mcu_set + 176
        0x2000883c:    4613        .F      MOV      r3,r2
        0x2000883e:    e001        ..      B        0x20008844 ; clk_mcu_set + 180
        0x20008840:    2301        .#      MOVS     r3,#1
        0x20008842:    045b        [.      LSLS     r3,r3,#17
        0x20008844:    6837        7h      LDR      r7,[r6,#0]
        0x20008846:    431f        .C      ORRS     r7,r7,r3
        0x20008848:    6037        7`      STR      r7,[r6,#0]
        0x2000884a:    43d2        .C      MVNS     r2,r2
        0x2000884c:    2c02        .,      CMP      r4,#2
        0x2000884e:    9101        ..      STR      r1,[sp,#4]
        0x20008850:    d001        ..      BEQ      0x20008856 ; clk_mcu_set + 198
        0x20008852:    4617        .F      MOV      r7,r2
        0x20008854:    e000        ..      B        0x20008858 ; clk_mcu_set + 200
        0x20008856:    4f23        #O      LDR      r7,[pc,#140] ; [0x200088e4] = 0xfffdffff
        0x20008858:    6831        1h      LDR      r1,[r6,#0]
        0x2000885a:    4039        9@      ANDS     r1,r1,r7
        0x2000885c:    6031        1`      STR      r1,[r6,#0]
        0x2000885e:    2c02        .,      CMP      r4,#2
        0x20008860:    9500        ..      STR      r5,[sp,#0]
        0x20008862:    d001        ..      BEQ      0x20008868 ; clk_mcu_set + 216
        0x20008864:    1c52        R.      ADDS     r2,r2,#1
        0x20008866:    e000        ..      B        0x2000886a ; clk_mcu_set + 218
        0x20008868:    4a1f        .J      LDR      r2,[pc,#124] ; [0x200088e8] = 0xfffeffff
        0x2000886a:    6831        1h      LDR      r1,[r6,#0]
        0x2000886c:    4011        .@      ANDS     r1,r1,r2
        0x2000886e:    6031        1`      STR      r1,[r6,#0]
        0x20008870:    68b1        .h      LDR      r1,[r6,#8]
        0x20008872:    9d01        ..      LDR      r5,[sp,#4]
        0x20008874:    4029        )@      ANDS     r1,r1,r5
        0x20008876:    4301        .C      ORRS     r1,r1,r0
        0x20008878:    60b1        .`      STR      r1,[r6,#8]
        0x2000887a:    68b1        .h      LDR      r1,[r6,#8]
        0x2000887c:    4319        .C      ORRS     r1,r1,r3
        0x2000887e:    60b1        .`      STR      r1,[r6,#8]
        0x20008880:    68b1        .h      LDR      r1,[r6,#8]
        0x20008882:    4039        9@      ANDS     r1,r1,r7
        0x20008884:    60b1        .`      STR      r1,[r6,#8]
        0x20008886:    68b1        .h      LDR      r1,[r6,#8]
        0x20008888:    4011        .@      ANDS     r1,r1,r2
        0x2000888a:    60b1        .`      STR      r1,[r6,#8]
        0x2000888c:    68f1        .h      LDR      r1,[r6,#0xc]
        0x2000888e:    4029        )@      ANDS     r1,r1,r5
        0x20008890:    4301        .C      ORRS     r1,r1,r0
        0x20008892:    60f1        .`      STR      r1,[r6,#0xc]
        0x20008894:    68f0        .h      LDR      r0,[r6,#0xc]
        0x20008896:    4318        .C      ORRS     r0,r0,r3
        0x20008898:    60f0        .`      STR      r0,[r6,#0xc]
        0x2000889a:    68f0        .h      LDR      r0,[r6,#0xc]
        0x2000889c:    4038        8@      ANDS     r0,r0,r7
        0x2000889e:    60f0        .`      STR      r0,[r6,#0xc]
        0x200088a0:    68f0        .h      LDR      r0,[r6,#0xc]
        0x200088a2:    4010        .@      ANDS     r0,r0,r2
        0x200088a4:    60f0        .`      STR      r0,[r6,#0xc]
        0x200088a6:    9800        ..      LDR      r0,[sp,#0]
        0x200088a8:    9902        ..      LDR      r1,[sp,#8]
        0x200088aa:    f7fffd2b    ..+.    BL       __aeabi_uidiv ; 0x20008304
        0x200088ae:    4605        .F      MOV      r5,r0
        0x200088b0:    4851        QH      LDR      r0,[pc,#324] ; [0x200089f8] = 0x20010334
        0x200088b2:    6005        .`      STR      r5,[r0,#0]
        0x200088b4:    6830        0h      LDR      r0,[r6,#0]
        0x200088b6:    2101        .!      MOVS     r1,#1
        0x200088b8:    2c02        .,      CMP      r4,#2
        0x200088ba:    d103        ..      BNE      0x200088c4 ; clk_mcu_set + 308
        0x200088bc:    0749        I.      LSLS     r1,r1,#29
        0x200088be:    4308        .C      ORRS     r0,r0,r1
        0x200088c0:    6030        0`      STR      r0,[r6,#0]
        0x200088c2:    e006        ..      B        0x200088d2 ; clk_mcu_set + 322
        0x200088c4:    070a        ..      LSLS     r2,r1,#28
        0x200088c6:    4310        .C      ORRS     r0,r0,r2
        0x200088c8:    6030        0`      STR      r0,[r6,#0]
        0x200088ca:    0748        H.      LSLS     r0,r1,#29
        0x200088cc:    6831        1h      LDR      r1,[r6,#0]
        0x200088ce:    4381        .C      BICS     r1,r1,r0
        0x200088d0:    6031        1`      STR      r1,[r6,#0]
        0x200088d2:    b003        ..      ADD      sp,sp,#0xc
        0x200088d4:    bdf0        ..      POP      {r4-r7,pc}
        0x200088d6:    46c0        .F      MOV      r8,r8
    $d.5
    __arm_cp.2_0
        0x200088d8:    40105008    .P.@    DCD    1074810888
    __arm_cp.2_5
        0x200088dc:    00003ff0    .?..    DCD    16368
    __arm_cp.2_6
        0x200088e0:    f00fffff    ....    DCD    4027580415
    __arm_cp.2_8
        0x200088e4:    fffdffff    ....    DCD    4294836223
    __arm_cp.2_9
        0x200088e8:    fffeffff    ....    DCD    4294901759
    $t.16
    clk_sclk_set
        0x200088ec:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x200088ee:    2802        .(      CMP      r0,#2
        0x200088f0:    d00a        ..      BEQ      0x20008908 ; clk_sclk_set + 28
        0x200088f2:    2801        .(      CMP      r0,#1
        0x200088f4:    d02b        +.      BEQ      0x2000894e ; clk_sclk_set + 98
        0x200088f6:    2800        .(      CMP      r0,#0
        0x200088f8:    d152        R.      BNE      0x200089a0 ; clk_sclk_set + 180
        0x200088fa:    2001        .       MOVS     r0,#1
        0x200088fc:    0701        ..      LSLS     r1,r0,#28
        0x200088fe:    4a30        0J      LDR      r2,[pc,#192] ; [0x200089c0] = 0x4010500c
        0x20008900:    1f12        ..      SUBS     r2,r2,#4
        0x20008902:    6813        .h      LDR      r3,[r2,#0]
        0x20008904:    438b        .C      BICS     r3,r3,r1
        0x20008906:    e054        T.      B        0x200089b2 ; clk_sclk_set + 198
        0x20008908:    2501        .%      MOVS     r5,#1
        0x2000890a:    04a8        ..      LSLS     r0,r5,#18
        0x2000890c:    4c2c        ,L      LDR      r4,[pc,#176] ; [0x200089c0] = 0x4010500c
        0x2000890e:    6822        "h      LDR      r2,[r4,#0]
        0x20008910:    4302        .C      ORRS     r2,r2,r0
        0x20008912:    6022        "`      STR      r2,[r4,#0]
        0x20008914:    482b        +H      LDR      r0,[pc,#172] ; [0x200089c4] = 0x18cba800
        0x20008916:    f7fffcf5    ....    BL       __aeabi_uidiv ; 0x20008304
        0x2000891a:    0401        ..      LSLS     r1,r0,#16
        0x2000891c:    0c49        I.      LSRS     r1,r1,#17
        0x2000891e:    6821        !h      LDR      r1,[r4,#0]
        0x20008920:    d036        6.      BEQ      0x20008990 ; clk_sclk_set + 164
        0x20008922:    4a29        )J      LDR      r2,[pc,#164] ; [0x200089c8] = 0xffff
        0x20008924:    b283        ..      UXTH     r3,r0
        0x20008926:    4293        .B      CMP      r3,r2
        0x20008928:    d032        2.      BEQ      0x20008990 ; clk_sclk_set + 164
        0x2000892a:    22ff        ."      MOVS     r2,#0xff
        0x2000892c:    0512        ..      LSLS     r2,r2,#20
        0x2000892e:    4391        .C      BICS     r1,r1,r2
        0x20008930:    0600        ..      LSLS     r0,r0,#24
        0x20008932:    0900        ..      LSRS     r0,r0,#4
        0x20008934:    1808        ..      ADDS     r0,r1,r0
        0x20008936:    6020         `      STR      r0,[r4,#0]
        0x20008938:    0468        h.      LSLS     r0,r5,#17
        0x2000893a:    6821        !h      LDR      r1,[r4,#0]
        0x2000893c:    4301        .C      ORRS     r1,r1,r0
        0x2000893e:    6021        !`      STR      r1,[r4,#0]
        0x20008940:    6821        !h      LDR      r1,[r4,#0]
        0x20008942:    4381        .C      BICS     r1,r1,r0
        0x20008944:    6021        !`      STR      r1,[r4,#0]
        0x20008946:    0428        (.      LSLS     r0,r5,#16
        0x20008948:    6821        !h      LDR      r1,[r4,#0]
        0x2000894a:    4381        .C      BICS     r1,r1,r0
        0x2000894c:    e023        #.      B        0x20008996 ; clk_sclk_set + 170
        0x2000894e:    4c1c        .L      LDR      r4,[pc,#112] ; [0x200089c0] = 0x4010500c
        0x20008950:    6820         h      LDR      r0,[r4,#0]
        0x20008952:    2204        ."      MOVS     r2,#4
        0x20008954:    4302        .C      ORRS     r2,r2,r0
        0x20008956:    6022        "`      STR      r2,[r4,#0]
        0x20008958:    481d        .H      LDR      r0,[pc,#116] ; [0x200089d0] = 0x1e84800
        0x2000895a:    f7fffcd3    ....    BL       __aeabi_uidiv ; 0x20008304
        0x2000895e:    0401        ..      LSLS     r1,r0,#16
        0x20008960:    0c49        I.      LSRS     r1,r1,#17
        0x20008962:    6821        !h      LDR      r1,[r4,#0]
        0x20008964:    d01d        ..      BEQ      0x200089a2 ; clk_sclk_set + 182
        0x20008966:    4a18        .J      LDR      r2,[pc,#96] ; [0x200089c8] = 0xffff
        0x20008968:    b283        ..      UXTH     r3,r0
        0x2000896a:    4293        .B      CMP      r3,r2
        0x2000896c:    d019        ..      BEQ      0x200089a2 ; clk_sclk_set + 182
        0x2000896e:    4a19        .J      LDR      r2,[pc,#100] ; [0x200089d4] = 0xffffc00f
        0x20008970:    4011        .@      ANDS     r1,r1,r2
        0x20008972:    0580        ..      LSLS     r0,r0,#22
        0x20008974:    0c80        ..      LSRS     r0,r0,#18
        0x20008976:    1808        ..      ADDS     r0,r1,r0
        0x20008978:    6020         `      STR      r0,[r4,#0]
        0x2000897a:    6820         h      LDR      r0,[r4,#0]
        0x2000897c:    2102        .!      MOVS     r1,#2
        0x2000897e:    4308        .C      ORRS     r0,r0,r1
        0x20008980:    6020         `      STR      r0,[r4,#0]
        0x20008982:    6820         h      LDR      r0,[r4,#0]
        0x20008984:    4388        .C      BICS     r0,r0,r1
        0x20008986:    6020         `      STR      r0,[r4,#0]
        0x20008988:    6821        !h      LDR      r1,[r4,#0]
        0x2000898a:    2001        .       MOVS     r0,#1
        0x2000898c:    4381        .C      BICS     r1,r1,r0
        0x2000898e:    e00a        ..      B        0x200089a6 ; clk_sclk_set + 186
        0x20008990:    480e        .H      LDR      r0,[pc,#56] ; [0x200089cc] = 0xfffe
        0x20008992:    1c80        ..      ADDS     r0,r0,#2
        0x20008994:    4301        .C      ORRS     r1,r1,r0
        0x20008996:    6021        !`      STR      r1,[r4,#0]
        0x20008998:    0768        h.      LSLS     r0,r5,#29
        0x2000899a:    6821        !h      LDR      r1,[r4,#0]
        0x2000899c:    4301        .C      ORRS     r1,r1,r0
        0x2000899e:    6021        !`      STR      r1,[r4,#0]
        0x200089a0:    bdb0        ..      POP      {r4,r5,r7,pc}
        0x200089a2:    2001        .       MOVS     r0,#1
        0x200089a4:    4301        .C      ORRS     r1,r1,r0
        0x200089a6:    6021        !`      STR      r1,[r4,#0]
        0x200089a8:    2001        .       MOVS     r0,#1
        0x200089aa:    0701        ..      LSLS     r1,r0,#28
        0x200089ac:    1f22        ".      SUBS     r2,r4,#4
        0x200089ae:    6813        .h      LDR      r3,[r2,#0]
        0x200089b0:    430b        .C      ORRS     r3,r3,r1
        0x200089b2:    6013        .`      STR      r3,[r2,#0]
        0x200089b4:    0740        @.      LSLS     r0,r0,#29
        0x200089b6:    6811        .h      LDR      r1,[r2,#0]
        0x200089b8:    4381        .C      BICS     r1,r1,r0
        0x200089ba:    6011        .`      STR      r1,[r2,#0]
        0x200089bc:    bdb0        ..      POP      {r4,r5,r7,pc}
        0x200089be:    46c0        .F      MOV      r8,r8
    $d.17
    __arm_cp.9_0
        0x200089c0:    4010500c    .P.@    DCD    1074810892
    __arm_cp.9_1
        0x200089c4:    18cba800    ....    DCD    416000000
    __arm_cp.9_2
        0x200089c8:    0000ffff    ....    DCD    65535
    __arm_cp.9_3
        0x200089cc:    0000fffe    ....    DCD    65534
    __arm_cp.9_4
        0x200089d0:    01e84800    .H..    DCD    32000000
    __arm_cp.9_5
        0x200089d4:    ffffc00f    ....    DCD    4294950927
    $t.0
    clock_init
        0x200089d8:    b580        ..      PUSH     {r7,lr}
        0x200089da:    f000f889    ....    BL       efuse_read_xtal_freq ; 0x20008af0
        0x200089de:    1e41        A.      SUBS     r1,r0,#1
        0x200089e0:    4188        .A      SBCS     r0,r0,r1
        0x200089e2:    4908        .I      LDR      r1,[pc,#32] ; [0x20008a04] = 0x2001041f
        0x200089e4:    7008        .p      STRB     r0,[r1,#0]
        0x200089e6:    0080        ..      LSLS     r0,r0,#2
        0x200089e8:    4902        .I      LDR      r1,[pc,#8] ; [0x200089f4] = 0x200099d4
        0x200089ea:    5808        .X      LDR      r0,[r1,r0]
        0x200089ec:    4902        .I      LDR      r1,[pc,#8] ; [0x200089f8] = 0x20010334
        0x200089ee:    6008        .`      STR      r0,[r1,#0]
        0x200089f0:    bd80        ..      POP      {r7,pc}
        0x200089f2:    46c0        .F      MOV      r8,r8
    $d.1
    __arm_cp.0_1
        0x200089f4:    200099d4    ...     DCD    536910292
    __arm_cp.0_2
        0x200089f8:    20010334    4..     DCD    536937268
    $t.8
    clock_xtal_type_get
        0x200089fc:    4801        .H      LDR      r0,[pc,#4] ; [0x20008a04] = 0x2001041f
        0x200089fe:    7800        .x      LDRB     r0,[r0,#0]
        0x20008a00:    4770        pG      BX       lr
        0x20008a02:    46c0        .F      MOV      r8,r8
    $d.9
    __arm_cp.4_0
        0x20008a04:    2001041f    ...     DCD    536937503
    $t.79
    dcdc_vout_increase
        0x20008a08:    4803        .H      LDR      r0,[pc,#12] ; [0x20008a18] = 0x40103456
        0x20008a0a:    7801        .x      LDRB     r1,[r0,#0]
        0x20008a0c:    22f0        ."      MOVS     r2,#0xf0
        0x20008a0e:    400a        .@      ANDS     r2,r2,r1
        0x20008a10:    320a        .2      ADDS     r2,r2,#0xa
        0x20008a12:    7002        .p      STRB     r2,[r0,#0]
        0x20008a14:    4770        pG      BX       lr
        0x20008a16:    46c0        .F      MOV      r8,r8
    $d.80
    __arm_cp.40_0
        0x20008a18:    40103456    V4.@    DCD    1074803798
    $t.15
    delay_ms
        0x20008a1c:    b580        ..      PUSH     {r7,lr}
        0x20008a1e:    f000f97d    ..}.    BL       hal_dualtimer_delay_ms ; 0x20008d1c
        0x20008a22:    bd80        ..      POP      {r7,pc}
    delay_us
        0x20008a24:    b580        ..      PUSH     {r7,lr}
        0x20008a26:    f000f981    ....    BL       hal_dualtimer_delay_us ; 0x20008d2c
        0x20008a2a:    bd80        ..      POP      {r7,pc}
    dualtimer_get_default_config
        0x20008a2c:    2100        .!      MOVS     r1,#0
        0x20008a2e:    4a02        .J      LDR      r2,[pc,#8] ; [0x20008a38] = 0x1000102
        0x20008a30:    6002        .`      STR      r2,[r0,#0]
        0x20008a32:    6041        A`      STR      r1,[r0,#4]
        0x20008a34:    4770        pG      BX       lr
        0x20008a36:    46c0        .F      MOV      r8,r8
    $d.4
    __arm_cp.2_0
        0x20008a38:    01000102    ....    DCD    16777474
    $t.15
    dualtimer_get_value
        0x20008a3c:    00c0        ..      LSLS     r0,r0,#3
        0x20008a3e:    4923        #I      LDR      r1,[pc,#140] ; [0x20008acc] = 0x2001026c
        0x20008a40:    1808        ..      ADDS     r0,r1,r0
        0x20008a42:    6840        @h      LDR      r0,[r0,#4]
        0x20008a44:    6840        @h      LDR      r0,[r0,#4]
        0x20008a46:    4770        pG      BX       lr
    dualtimer_hdl_proc
        0x20008a48:    b510        ..      PUSH     {r4,lr}
        0x20008a4a:    4c20         L      LDR      r4,[pc,#128] ; [0x20008acc] = 0x2001026c
        0x20008a4c:    6860        `h      LDR      r0,[r4,#4]
        0x20008a4e:    6941        Ai      LDR      r1,[r0,#0x14]
        0x20008a50:    2900        .)      CMP      r1,#0
        0x20008a52:    d005        ..      BEQ      0x20008a60 ; dualtimer_hdl_proc + 24
        0x20008a54:    2101        .!      MOVS     r1,#1
        0x20008a56:    60c1        .`      STR      r1,[r0,#0xc]
        0x20008a58:    6820         h      LDR      r0,[r4,#0]
        0x20008a5a:    2800        .(      CMP      r0,#0
        0x20008a5c:    d000        ..      BEQ      0x20008a60 ; dualtimer_hdl_proc + 24
        0x20008a5e:    4780        .G      BLX      r0
        0x20008a60:    68e0        .h      LDR      r0,[r4,#0xc]
        0x20008a62:    6941        Ai      LDR      r1,[r0,#0x14]
        0x20008a64:    2900        .)      CMP      r1,#0
        0x20008a66:    d005        ..      BEQ      0x20008a74 ; dualtimer_hdl_proc + 44
        0x20008a68:    2101        .!      MOVS     r1,#1
        0x20008a6a:    60c1        .`      STR      r1,[r0,#0xc]
        0x20008a6c:    68a0        .h      LDR      r0,[r4,#8]
        0x20008a6e:    2800        .(      CMP      r0,#0
        0x20008a70:    d000        ..      BEQ      0x20008a74 ; dualtimer_hdl_proc + 44
        0x20008a72:    4780        .G      BLX      r0
        0x20008a74:    bd10        ..      POP      {r4,pc}
        0x20008a76:    46c0        .F      MOV      r8,r8
    dualtimer_init
        0x20008a78:    b580        ..      PUSH     {r7,lr}
        0x20008a7a:    f000fe73    ..s.    BL       sys_clk_enable_dualtimer ; 0x20009764
        0x20008a7e:    bd80        ..      POP      {r7,pc}
    dualtimer_set_config
        0x20008a80:    b510        ..      PUSH     {r4,lr}
        0x20008a82:    00c9        ..      LSLS     r1,r1,#3
        0x20008a84:    4a11        .J      LDR      r2,[pc,#68] ; [0x20008acc] = 0x2001026c
        0x20008a86:    1851        Q.      ADDS     r1,r2,r1
        0x20008a88:    6849        Ih      LDR      r1,[r1,#4]
        0x20008a8a:    6842        Bh      LDR      r2,[r0,#4]
        0x20008a8c:    600a        .`      STR      r2,[r1,#0]
        0x20008a8e:    7803        .x      LDRB     r3,[r0,#0]
        0x20008a90:    1e9c        ..      SUBS     r4,r3,#2
        0x20008a92:    4262        bB      RSBS     r2,r4,#0
        0x20008a94:    4162        bA      ADCS     r2,r2,r4
        0x20008a96:    2b00        .+      CMP      r3,#0
        0x20008a98:    d001        ..      BEQ      0x20008a9e ; dualtimer_set_config + 30
        0x20008a9a:    0192        ..      LSLS     r2,r2,#6
        0x20008a9c:    e000        ..      B        0x20008aa0 ; dualtimer_set_config + 32
        0x20008a9e:    2241        A"      MOVS     r2,#0x41
        0x20008aa0:    7883        .x      LDRB     r3,[r0,#2]
        0x20008aa2:    009b        ..      LSLS     r3,r3,#2
        0x20008aa4:    4313        .C      ORRS     r3,r3,r2
        0x20008aa6:    78c2        .x      LDRB     r2,[r0,#3]
        0x20008aa8:    0752        R.      LSLS     r2,r2,#29
        0x20008aaa:    0e12        ..      LSRS     r2,r2,#24
        0x20008aac:    431a        .C      ORRS     r2,r2,r3
        0x20008aae:    7840        @x      LDRB     r0,[r0,#1]
        0x20008ab0:    0040        @.      LSLS     r0,r0,#1
        0x20008ab2:    4310        .C      ORRS     r0,r0,r2
        0x20008ab4:    6088        .`      STR      r0,[r1,#8]
        0x20008ab6:    bd10        ..      POP      {r4,pc}
    dualtimer_start
        0x20008ab8:    00c0        ..      LSLS     r0,r0,#3
        0x20008aba:    4904        .I      LDR      r1,[pc,#16] ; [0x20008acc] = 0x2001026c
        0x20008abc:    1808        ..      ADDS     r0,r1,r0
        0x20008abe:    6840        @h      LDR      r0,[r0,#4]
        0x20008ac0:    6881        .h      LDR      r1,[r0,#8]
        0x20008ac2:    2280        ."      MOVS     r2,#0x80
        0x20008ac4:    430a        .C      ORRS     r2,r2,r1
        0x20008ac6:    6082        .`      STR      r2,[r0,#8]
        0x20008ac8:    4770        pG      BX       lr
        0x20008aca:    46c0        .F      MOV      r8,r8
    $d.10
    __arm_cp.5_0
        0x20008acc:    2001026c    l..     DCD    536937068
    $t.6
    efuse_read_pmu_mode
        0x20008ad0:    480f        .H      LDR      r0,[pc,#60] ; [0x20008b10] = 0x40103826
        0x20008ad2:    7f01        ..      LDRB     r1,[r0,#0x1c]
        0x20008ad4:    22fd        ."      MOVS     r2,#0xfd
        0x20008ad6:    400a        .@      ANDS     r2,r2,r1
        0x20008ad8:    7702        .w      STRB     r2,[r0,#0x1c]
        0x20008ada:    490e        .I      LDR      r1,[pc,#56] ; [0x20008b14] = 0x40103801
        0x20008adc:    2251        Q"      MOVS     r2,#0x51
        0x20008ade:    700a        .p      STRB     r2,[r1,#0]
        0x20008ae0:    7802        .x      LDRB     r2,[r0,#0]
        0x20008ae2:    0792        ..      LSLS     r2,r2,#30
        0x20008ae4:    d5fc        ..      BPL      0x20008ae0 ; efuse_read_pmu_mode + 16
        0x20008ae6:    7d48        H}      LDRB     r0,[r1,#0x15]
        0x20008ae8:    0780        ..      LSLS     r0,r0,#30
        0x20008aea:    0fc0        ..      LSRS     r0,r0,#31
        0x20008aec:    4770        pG      BX       lr
        0x20008aee:    46c0        .F      MOV      r8,r8
    efuse_read_xtal_freq
        0x20008af0:    4807        .H      LDR      r0,[pc,#28] ; [0x20008b10] = 0x40103826
        0x20008af2:    7f01        ..      LDRB     r1,[r0,#0x1c]
        0x20008af4:    22fd        ."      MOVS     r2,#0xfd
        0x20008af6:    400a        .@      ANDS     r2,r2,r1
        0x20008af8:    7702        .w      STRB     r2,[r0,#0x1c]
        0x20008afa:    4906        .I      LDR      r1,[pc,#24] ; [0x20008b14] = 0x40103801
        0x20008afc:    2251        Q"      MOVS     r2,#0x51
        0x20008afe:    700a        .p      STRB     r2,[r1,#0]
        0x20008b00:    7802        .x      LDRB     r2,[r0,#0]
        0x20008b02:    0792        ..      LSLS     r2,r2,#30
        0x20008b04:    d5fc        ..      BPL      0x20008b00 ; efuse_read_xtal_freq + 16
        0x20008b06:    7d49        I}      LDRB     r1,[r1,#0x15]
        0x20008b08:    2001        .       MOVS     r0,#1
        0x20008b0a:    4008        .@      ANDS     r0,r0,r1
        0x20008b0c:    4770        pG      BX       lr
        0x20008b0e:    46c0        .F      MOV      r8,r8
    $d.5
    __arm_cp.2_0
        0x20008b10:    40103826    &8.@    DCD    1074804774
    __arm_cp.2_1
        0x20008b14:    40103801    .8.@    DCD    1074804737
    $t.2
    ferror
        0x20008b18:    2000        .       MOVS     r0,#0
        0x20008b1a:    43c0        .C      MVNS     r0,r0
        0x20008b1c:    4770        pG      BX       lr
        0x20008b1e:    0000        ..      MOVS     r0,r0
    fft_adc_fft_addr_set
        0x20008b20:    b510        ..      PUSH     {r4,lr}
        0x20008b22:    4a07        .J      LDR      r2,[pc,#28] ; [0x20008b40] = 0x40010010
        0x20008b24:    6813        .h      LDR      r3,[r2,#0]
        0x20008b26:    2303        .#      MOVS     r3,#3
        0x20008b28:    079c        ..      LSLS     r4,r3,#30
        0x20008b2a:    0389        ..      LSLS     r1,r1,#14
        0x20008b2c:    1909        ..      ADDS     r1,r1,r4
        0x20008b2e:    4c05        .L      LDR      r4,[pc,#20] ; [0x20008b44] = 0xffff0000
        0x20008b30:    400c        .@      ANDS     r4,r4,r1
        0x20008b32:    0419        ..      LSLS     r1,r3,#16
        0x20008b34:    1840        @.      ADDS     r0,r0,r1
        0x20008b36:    0880        ..      LSRS     r0,r0,#2
        0x20008b38:    b280        ..      UXTH     r0,r0
        0x20008b3a:    1820         .      ADDS     r0,r4,r0
        0x20008b3c:    6010        .`      STR      r0,[r2,#0]
        0x20008b3e:    bd10        ..      POP      {r4,pc}
    $d.31
    __arm_cp.15_0
        0x20008b40:    40010010    ...@    DCD    1073807376
    __arm_cp.15_1
        0x20008b44:    ffff0000    ....    DCD    4294901760
    $t.24
    fft_adc_rdat_addr_set
        0x20008b48:    4906        .I      LDR      r1,[pc,#24] ; [0x20008b64] = 0x40010000
        0x20008b4a:    680a        .h      LDR      r2,[r1,#0]
        0x20008b4c:    4b06        .K      LDR      r3,[pc,#24] ; [0x20008b68] = 0xfff0000f
        0x20008b4e:    4013        .@      ANDS     r3,r3,r2
        0x20008b50:    2203        ."      MOVS     r2,#3
        0x20008b52:    0492        ..      LSLS     r2,r2,#18
        0x20008b54:    0080        ..      LSLS     r0,r0,#2
        0x20008b56:    1880        ..      ADDS     r0,r0,r2
        0x20008b58:    4a04        .J      LDR      r2,[pc,#16] ; [0x20008b6c] = 0xffff0
        0x20008b5a:    4002        .@      ANDS     r2,r2,r0
        0x20008b5c:    1898        ..      ADDS     r0,r3,r2
        0x20008b5e:    6008        .`      STR      r0,[r1,#0]
        0x20008b60:    4770        pG      BX       lr
        0x20008b62:    46c0        .F      MOV      r8,r8
    $d.25
    __arm_cp.12_0
        0x20008b64:    40010000    ...@    DCD    1073807360
    __arm_cp.12_1
        0x20008b68:    fff0000f    ....    DCD    4293918735
    __arm_cp.12_2
        0x20008b6c:    000ffff0    ....    DCD    1048560
    $t.2
    fft_end_isr
        0x20008b70:    4803        .H      LDR      r0,[pc,#12] ; [0x20008b80] = 0x20010318
        0x20008b72:    2102        .!      MOVS     r1,#2
        0x20008b74:    7001        .p      STRB     r1,[r0,#0]
        0x20008b76:    4803        .H      LDR      r0,[pc,#12] ; [0x20008b84] = 0x20020000
        0x20008b78:    6881        .h      LDR      r1,[r0,#8]
        0x20008b7a:    1c49        I.      ADDS     r1,r1,#1
        0x20008b7c:    6081        .`      STR      r1,[r0,#8]
        0x20008b7e:    4770        pG      BX       lr
    $d.3
    __arm_cp.1_0
        0x20008b80:    20010318    ...     DCD    536937240
    __arm_cp.1_1
        0x20008b84:    20020000    ...     DCD    537001984
    $t.8
    fft_fill_this_buffer
        0x20008b88:    b580        ..      PUSH     {r7,lr}
        0x20008b8a:    1e4a        J.      SUBS     r2,r1,#1
        0x20008b8c:    2a02        .*      CMP      r2,#2
        0x20008b8e:    d20a        ..      BCS      0x20008ba6 ; fft_fill_this_buffer + 30
        0x20008b90:    221c        ."      MOVS     r2,#0x1c
        0x20008b92:    434a        JC      MULS     r2,r1,r2
        0x20008b94:    4994        .I      LDR      r1,[pc,#592] ; [0x20008de8] = 0x20010310
        0x20008b96:    6809        .h      LDR      r1,[r1,#0]
        0x20008b98:    1889        ..      ADDS     r1,r1,r2
        0x20008b9a:    68c9        .h      LDR      r1,[r1,#0xc]
        0x20008b9c:    0849        I.      LSRS     r1,r1,#1
        0x20008b9e:    1809        ..      ADDS     r1,r1,r0
        0x20008ba0:    f7ffffbe    ....    BL       fft_adc_fft_addr_set ; 0x20008b20
        0x20008ba4:    bd80        ..      POP      {r7,pc}
        0x20008ba6:    2900        .)      CMP      r1,#0
        0x20008ba8:    d1fc        ..      BNE      0x20008ba4 ; fft_fill_this_buffer + 28
        0x20008baa:    f7ffffcd    ....    BL       fft_adc_rdat_addr_set ; 0x20008b48
        0x20008bae:    bd80        ..      POP      {r7,pc}
    fft_irq_callback_set
        0x20008bb0:    490e        .I      LDR      r1,[pc,#56] ; [0x20008bec] = 0x2001030c
        0x20008bb2:    6008        .`      STR      r0,[r1,#0]
        0x20008bb4:    4770        pG      BX       lr
        0x20008bb6:    46c0        .F      MOV      r8,r8
    fft_isr
        0x20008bb8:    b5f0        ..      PUSH     {r4-r7,lr}
        0x20008bba:    b081        ..      SUB      sp,sp,#4
        0x20008bbc:    4604        .F      MOV      r4,r0
        0x20008bbe:    2500        .%      MOVS     r5,#0
        0x20008bc0:    4e09        .N      LDR      r6,[pc,#36] ; [0x20008be8] = 0x40010034
        0x20008bc2:    4f0a        .O      LDR      r7,[pc,#40] ; [0x20008bec] = 0x2001030c
        0x20008bc4:    4620         F      MOV      r0,r4
        0x20008bc6:    40e8        .@      LSRS     r0,r0,r5
        0x20008bc8:    07c0        ..      LSLS     r0,r0,#31
        0x20008bca:    d008        ..      BEQ      0x20008bde ; fft_isr + 38
        0x20008bcc:    2001        .       MOVS     r0,#1
        0x20008bce:    0200        ..      LSLS     r0,r0,#8
        0x20008bd0:    40a8        .@      LSLS     r0,r0,r5
        0x20008bd2:    6831        1h      LDR      r1,[r6,#0]
        0x20008bd4:    4301        .C      ORRS     r1,r1,r0
        0x20008bd6:    6031        1`      STR      r1,[r6,#0]
        0x20008bd8:    6839        9h      LDR      r1,[r7,#0]
        0x20008bda:    b2e8        ..      UXTB     r0,r5
        0x20008bdc:    4788        .G      BLX      r1
        0x20008bde:    1c6d        m.      ADDS     r5,r5,#1
        0x20008be0:    2d04        .-      CMP      r5,#4
        0x20008be2:    d1ef        ..      BNE      0x20008bc4 ; fft_isr + 12
        0x20008be4:    b001        ..      ADD      sp,sp,#4
        0x20008be6:    bdf0        ..      POP      {r4-r7,pc}
    $d.51
    __arm_cp.25_0
        0x20008be8:    40010034    4..@    DCD    1073807412
    __arm_cp.25_1
        0x20008bec:    2001030c    ...     DCD    536937228
    $t.0
    fputc
        0x20008bf0:    b580        ..      PUSH     {r7,lr}
        0x20008bf2:    b2c1        ..      UXTB     r1,r0
        0x20008bf4:    2000        .       MOVS     r0,#0
        0x20008bf6:    f000febd    ....    BL       uart_send_byte ; 0x20009974
        0x20008bfa:    bd80        ..      POP      {r7,pc}
    gpio_init
        0x20008bfc:    b5f0        ..      PUSH     {r4-r7,lr}
        0x20008bfe:    780b        .x      LDRB     r3,[r1,#0]
        0x20008c00:    2b03        .+      CMP      r3,#3
        0x20008c02:    d001        ..      BEQ      0x20008c08 ; gpio_init + 12
        0x20008c04:    224f        O"      MOVS     r2,#0x4f
        0x20008c06:    e000        ..      B        0x20008c0a ; gpio_init + 14
        0x20008c08:    220f        ."      MOVS     r2,#0xf
        0x20008c0a:    43d2        .C      MVNS     r2,r2
        0x20008c0c:    1e5c        \.      SUBS     r4,r3,#1
        0x20008c0e:    1e65        e.      SUBS     r5,r4,#1
        0x20008c10:    41ac        .A      SBCS     r4,r4,r5
        0x20008c12:    0064        d.      LSLS     r4,r4,#1
        0x20008c14:    1912        ..      ADDS     r2,r2,r4
        0x20008c16:    784c        Lx      LDRB     r4,[r1,#1]
        0x20008c18:    1e65        e.      SUBS     r5,r4,#1
        0x20008c1a:    426e        nB      RSBS     r6,r5,#0
        0x20008c1c:    416e        nA      ADCS     r6,r6,r5
        0x20008c1e:    00b5        ..      LSLS     r5,r6,#2
        0x20008c20:    1952        R.      ADDS     r2,r2,r5
        0x20008c22:    1ea4        ..      SUBS     r4,r4,#2
        0x20008c24:    4265        eB      RSBS     r5,r4,#0
        0x20008c26:    4165        eA      ADCS     r5,r5,r4
        0x20008c28:    00ec        ..      LSLS     r4,r5,#3
        0x20008c2a:    1912        ..      ADDS     r2,r2,r4
        0x20008c2c:    2809        .(      CMP      r0,#9
        0x20008c2e:    d807        ..      BHI      0x20008c40 ; gpio_init + 68
        0x20008c30:    2501        .%      MOVS     r5,#1
        0x20008c32:    4085        .@      LSLS     r5,r5,r0
        0x20008c34:    4c20         L      LDR      r4,[pc,#128] ; [0x20008cb8] = 0x40105030
        0x20008c36:    2b02        .+      CMP      r3,#2
        0x20008c38:    d10f        ..      BNE      0x20008c5a ; gpio_init + 94
        0x20008c3a:    6866        fh      LDR      r6,[r4,#4]
        0x20008c3c:    43ae        .C      BICS     r6,r6,r5
        0x20008c3e:    e00e        ..      B        0x20008c5e ; gpio_init + 98
        0x20008c40:    2810        .(      CMP      r0,#0x10
        0x20008c42:    d81b        ..      BHI      0x20008c7c ; gpio_init + 128
        0x20008c44:    4604        .F      MOV      r4,r0
        0x20008c46:    3c0a        .<      SUBS     r4,r4,#0xa
        0x20008c48:    b2e4        ..      UXTB     r4,r4
        0x20008c4a:    2601        .&      MOVS     r6,#1
        0x20008c4c:    40a6        .@      LSLS     r6,r6,r4
        0x20008c4e:    4c19        .L      LDR      r4,[pc,#100] ; [0x20008cb4] = 0x40103844
        0x20008c50:    79a5        .y      LDRB     r5,[r4,#6]
        0x20008c52:    2b02        .+      CMP      r3,#2
        0x20008c54:    d014        ..      BEQ      0x20008c80 ; gpio_init + 132
        0x20008c56:    4335        5C      ORRS     r5,r5,r6
        0x20008c58:    e013        ..      B        0x20008c82 ; gpio_init + 134
        0x20008c5a:    6866        fh      LDR      r6,[r4,#4]
        0x20008c5c:    432e        .C      ORRS     r6,r6,r5
        0x20008c5e:    6066        f`      STR      r6,[r4,#4]
        0x20008c60:    0785        ..      LSLS     r5,r0,#30
        0x20008c62:    0eed        ..      LSRS     r5,r5,#27
        0x20008c64:    26ff        .&      MOVS     r6,#0xff
        0x20008c66:    40ae        .@      LSLS     r6,r6,r5
        0x20008c68:    27fc        .'      MOVS     r7,#0xfc
        0x20008c6a:    4007        .@      ANDS     r7,r7,r0
        0x20008c6c:    19e4        ..      ADDS     r4,r4,r7
        0x20008c6e:    68e7        .h      LDR      r7,[r4,#0xc]
        0x20008c70:    43b7        .C      BICS     r7,r7,r6
        0x20008c72:    b2d2        ..      UXTB     r2,r2
        0x20008c74:    40aa        .@      LSLS     r2,r2,r5
        0x20008c76:    433a        :C      ORRS     r2,r2,r7
        0x20008c78:    60e2        .`      STR      r2,[r4,#0xc]
        0x20008c7a:    e006        ..      B        0x20008c8a ; gpio_init + 142
        0x20008c7c:    2201        ."      MOVS     r2,#1
        0x20008c7e:    e017        ..      B        0x20008cb0 ; gpio_init + 180
        0x20008c80:    43b5        .C      BICS     r5,r5,r6
        0x20008c82:    71a5        .q      STRB     r5,[r4,#6]
        0x20008c84:    5d03        .]      LDRB     r3,[r0,r4]
        0x20008c86:    5502        .U      STRB     r2,[r0,r4]
        0x20008c88:    780b        .x      LDRB     r3,[r1,#0]
        0x20008c8a:    2200        ."      MOVS     r2,#0
        0x20008c8c:    280c        .(      CMP      r0,#0xc
        0x20008c8e:    d00f        ..      BEQ      0x20008cb0 ; gpio_init + 180
        0x20008c90:    2b02        .+      CMP      r3,#2
        0x20008c92:    d10d        ..      BNE      0x20008cb0 ; gpio_init + 180
        0x20008c94:    280c        .(      CMP      r0,#0xc
        0x20008c96:    d900        ..      BLS      0x20008c9a ; gpio_init + 158
        0x20008c98:    1e40        @.      SUBS     r0,r0,#1
        0x20008c9a:    0640        @.      LSLS     r0,r0,#25
        0x20008c9c:    0e00        ..      LSRS     r0,r0,#24
        0x20008c9e:    7889        .x      LDRB     r1,[r1,#2]
        0x20008ca0:    4081        .@      LSLS     r1,r1,r0
        0x20008ca2:    2303        .#      MOVS     r3,#3
        0x20008ca4:    4083        .@      LSLS     r3,r3,r0
        0x20008ca6:    4804        .H      LDR      r0,[pc,#16] ; [0x20008cb8] = 0x40105030
        0x20008ca8:    6804        .h      LDR      r4,[r0,#0]
        0x20008caa:    439c        .C      BICS     r4,r4,r3
        0x20008cac:    430c        .C      ORRS     r4,r4,r1
        0x20008cae:    6004        .`      STR      r4,[r0,#0]
        0x20008cb0:    4610        .F      MOV      r0,r2
        0x20008cb2:    bdf0        ..      POP      {r4-r7,pc}
    $d.23
    __arm_cp.12_0
        0x20008cb4:    40103844    D8.@    DCD    1074804804
    __arm_cp.12_1
        0x20008cb8:    40105030    0P.@    DCD    1074810928
    $t.28
    gpio_irq_hdl
        0x20008cbc:    b580        ..      PUSH     {r7,lr}
        0x20008cbe:    0080        ..      LSLS     r0,r0,#2
        0x20008cc0:    490c        .I      LDR      r1,[pc,#48] ; [0x20008cf4] = 0x20010338
        0x20008cc2:    5808        .X      LDR      r0,[r1,r0]
        0x20008cc4:    2800        .(      CMP      r0,#0
        0x20008cc6:    d000        ..      BEQ      0x20008cca ; gpio_irq_hdl + 14
        0x20008cc8:    4780        .G      BLX      r0
        0x20008cca:    bd80        ..      POP      {r7,pc}
    gpio_isr
        0x20008ccc:    b570        p.      PUSH     {r4-r6,lr}
        0x20008cce:    4808        .H      LDR      r0,[pc,#32] ; [0x20008cf0] = 0x40104038
        0x20008cd0:    6805        .h      LDR      r5,[r0,#0]
        0x20008cd2:    2400        .$      MOVS     r4,#0
        0x20008cd4:    4e07        .N      LDR      r6,[pc,#28] ; [0x20008cf4] = 0x20010338
        0x20008cd6:    07e8        ..      LSLS     r0,r5,#31
        0x20008cd8:    d003        ..      BEQ      0x20008ce2 ; gpio_isr + 22
        0x20008cda:    5930        0Y      LDR      r0,[r6,r4]
        0x20008cdc:    2800        .(      CMP      r0,#0
        0x20008cde:    d000        ..      BEQ      0x20008ce2 ; gpio_isr + 22
        0x20008ce0:    4780        .G      BLX      r0
        0x20008ce2:    1d24        $.      ADDS     r4,r4,#4
        0x20008ce4:    0428        (.      LSLS     r0,r5,#16
        0x20008ce6:    0c45        E.      LSRS     r5,r0,#17
        0x20008ce8:    2c40        @,      CMP      r4,#0x40
        0x20008cea:    d1f4        ..      BNE      0x20008cd6 ; gpio_isr + 10
        0x20008cec:    bd70        p.      POP      {r4-r6,pc}
        0x20008cee:    46c0        .F      MOV      r8,r8
    $d.31
    __arm_cp.15_0
        0x20008cf0:    40104038    8@.@    DCD    1074806840
    __arm_cp.15_1
        0x20008cf4:    20010338    8..     DCD    536937272
    $t.0
    hal_clk_init
        0x20008cf8:    b510        ..      PUSH     {r4,lr}
        0x20008cfa:    4604        .F      MOV      r4,r0
        0x20008cfc:    f7fffe6c    ..l.    BL       clock_init ; 0x200089d8
        0x20008d00:    f7fffe7c    ..|.    BL       clock_xtal_type_get ; 0x200089fc
        0x20008d04:    1e41        A.      SUBS     r1,r0,#1
        0x20008d06:    4188        .A      SBCS     r0,r0,r1
        0x20008d08:    4903        .I      LDR      r1,[pc,#12] ; [0x20008d18] = 0x20010330
        0x20008d0a:    7008        .p      STRB     r0,[r1,#0]
        0x20008d0c:    f000fa44    ..D.    BL       pll_ana_clk_config ; 0x20009198
        0x20008d10:    4620         F      MOV      r0,r4
        0x20008d12:    f000f88b    ....    BL       hal_setup_clk ; 0x20008e2c
        0x20008d16:    bd10        ..      POP      {r4,pc}
    $d.1
    __arm_cp.0_0
        0x20008d18:    20010330    0..     DCD    536937264
    $t.10
    hal_dualtimer_delay_ms
        0x20008d1c:    b580        ..      PUSH     {r7,lr}
        0x20008d1e:    217d        }!      MOVS     r1,#0x7d
        0x20008d20:    00c9        ..      LSLS     r1,r1,#3
        0x20008d22:    4348        HC      MULS     r0,r1,r0
        0x20008d24:    f000f802    ....    BL       hal_dualtimer_delay_us ; 0x20008d2c
        0x20008d28:    bd80        ..      POP      {r7,pc}
        0x20008d2a:    0000        ..      MOVS     r0,r0
    hal_dualtimer_delay_us
        0x20008d2c:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x20008d2e:    b082        ..      SUB      sp,sp,#8
        0x20008d30:    4605        .F      MOV      r5,r0
        0x20008d32:    f7fffd29    ..).    BL       clk_mcu_get ; 0x20008788
        0x20008d36:    490a        .I      LDR      r1,[pc,#40] ; [0x20008d60] = 0xf4240
        0x20008d38:    f7fffae4    ....    BL       __aeabi_uidiv ; 0x20008304
        0x20008d3c:    4604        .F      MOV      r4,r0
        0x20008d3e:    436c        lC      MULS     r4,r5,r4
        0x20008d40:    d00b        ..      BEQ      0x20008d5a ; hal_dualtimer_delay_us + 46
        0x20008d42:    2001        .       MOVS     r0,#1
        0x20008d44:    f7fffe7a    ..z.    BL       dualtimer_get_value ; 0x20008a3c
        0x20008d48:    4605        .F      MOV      r5,r0
        0x20008d4a:    2001        .       MOVS     r0,#1
        0x20008d4c:    f7fffe76    ..v.    BL       dualtimer_get_value ; 0x20008a3c
        0x20008d50:    9001        ..      STR      r0,[sp,#4]
        0x20008d52:    9801        ..      LDR      r0,[sp,#4]
        0x20008d54:    1a28        (.      SUBS     r0,r5,r0
        0x20008d56:    42a0        .B      CMP      r0,r4
        0x20008d58:    d3f7        ..      BCC      0x20008d4a ; hal_dualtimer_delay_us + 30
        0x20008d5a:    b002        ..      ADD      sp,sp,#8
        0x20008d5c:    bdb0        ..      POP      {r4,r5,r7,pc}
        0x20008d5e:    46c0        .F      MOV      r8,r8
    $d.9
    __arm_cp.5_0
        0x20008d60:    000f4240    @B..    DCD    1000000
    $t.0
    hal_dualtimer_init
        0x20008d64:    b570        p.      PUSH     {r4-r6,lr}
        0x20008d66:    b082        ..      SUB      sp,sp,#8
        0x20008d68:    f7fffe86    ....    BL       dualtimer_init ; 0x20008a78
        0x20008d6c:    466d        mF      MOV      r5,sp
        0x20008d6e:    4628        (F      MOV      r0,r5
        0x20008d70:    f7fffe5c    ..\.    BL       dualtimer_get_default_config ; 0x20008a2c
        0x20008d74:    2401        .$      MOVS     r4,#1
        0x20008d76:    702c        ,p      STRB     r4,[r5,#0]
        0x20008d78:    806c        l.      STRH     r4,[r5,#2]
        0x20008d7a:    2600        .&      MOVS     r6,#0
        0x20008d7c:    4628        (F      MOV      r0,r5
        0x20008d7e:    4631        1F      MOV      r1,r6
        0x20008d80:    f7fffe7e    ..~.    BL       dualtimer_set_config ; 0x20008a80
        0x20008d84:    4628        (F      MOV      r0,r5
        0x20008d86:    f7fffe51    ..Q.    BL       dualtimer_get_default_config ; 0x20008a2c
        0x20008d8a:    70ee        .p      STRB     r6,[r5,#3]
        0x20008d8c:    702c        ,p      STRB     r4,[r5,#0]
        0x20008d8e:    4628        (F      MOV      r0,r5
        0x20008d90:    4621        !F      MOV      r1,r4
        0x20008d92:    f7fffe75    ..u.    BL       dualtimer_set_config ; 0x20008a80
        0x20008d96:    4630        0F      MOV      r0,r6
        0x20008d98:    f7fffe8e    ....    BL       dualtimer_start ; 0x20008ab8
        0x20008d9c:    4620         F      MOV      r0,r4
        0x20008d9e:    f7fffe8b    ....    BL       dualtimer_start ; 0x20008ab8
        0x20008da2:    4803        .H      LDR      r0,[pc,#12] ; [0x20008db0] = 0xe000e280
        0x20008da4:    2110        .!      MOVS     r1,#0x10
        0x20008da6:    6001        .`      STR      r1,[r0,#0]
        0x20008da8:    4880        .H      LDR      r0,[pc,#512] ; [0x20008fac] = 0xe000e100
        0x20008daa:    6001        .`      STR      r1,[r0,#0]
        0x20008dac:    b002        ..      ADD      sp,sp,#8
        0x20008dae:    bd70        p.      POP      {r4-r6,pc}
    $d.1
    __arm_cp.0_0
        0x20008db0:    e000e280    ....    DCD    3758154368
    $t.6
    hal_fft_notify_set
        0x20008db4:    231c        .#      MOVS     r3,#0x1c
        0x20008db6:    4343        CC      MULS     r3,r0,r3
        0x20008db8:    4892        .H      LDR      r0,[pc,#584] ; [0x20009004] = 0x20010310
        0x20008dba:    6800        .h      LDR      r0,[r0,#0]
        0x20008dbc:    18c0        ..      ADDS     r0,r0,r3
        0x20008dbe:    4b02        .K      LDR      r3,[pc,#8] ; [0x20008dc8] = 0x20008b89
        0x20008dc0:    3010        .0      ADDS     r0,r0,#0x10
        0x20008dc2:    c00e        ..      STM      r0!,{r1-r3}
        0x20008dc4:    4770        pG      BX       lr
        0x20008dc6:    46c0        .F      MOV      r8,r8
    $d.7
    __arm_cp.3_1
        0x20008dc8:    20008b89    ...     DCD    536906633
    $t.4
    hal_fft_ulp_init
        0x20008dcc:    b510        ..      PUSH     {r4,lr}
        0x20008dce:    2401        .$      MOVS     r4,#1
        0x20008dd0:    4620         F      MOV      r0,r4
        0x20008dd2:    f000fdf7    ....    BL       ulp_mem_get_addr ; 0x200099c4
        0x20008dd6:    498b        .I      LDR      r1,[pc,#556] ; [0x20009004] = 0x20010310
        0x20008dd8:    6008        .`      STR      r0,[r1,#0]
        0x20008dda:    4804        .H      LDR      r0,[pc,#16] ; [0x20008dec] = 0x20008fb5
        0x20008ddc:    f7fffee8    ....    BL       fft_irq_callback_set ; 0x20008bb0
        0x20008de0:    03a0        ..      LSLS     r0,r4,#14
        0x20008de2:    4972        rI      LDR      r1,[pc,#456] ; [0x20008fac] = 0xe000e100
        0x20008de4:    6008        .`      STR      r0,[r1,#0]
        0x20008de6:    bd10        ..      POP      {r4,pc}
    $d.5
    __arm_cp.2_0
        0x20008de8:    20010310    ...     DCD    536937232
    __arm_cp.2_1
        0x20008dec:    20008fb5    ...     DCD    536907701
    $t.4
    hal_radar_burst_init
        0x20008df0:    b510        ..      PUSH     {r4,lr}
        0x20008df2:    4604        .F      MOV      r4,r0
        0x20008df4:    f000fcc0    ....    BL       sys_clk_enable_radar ; 0x20009778
        0x20008df8:    4620         F      MOV      r0,r4
        0x20008dfa:    f000fa57    ..W.    BL       radar_burst_init ; 0x200092ac
        0x20008dfe:    2000        .       MOVS     r0,#0
        0x20008e00:    bd10        ..      POP      {r4,pc}
    hal_radar_start
        0x20008e02:    b580        ..      PUSH     {r7,lr}
        0x20008e04:    f000fb34    ..4.    BL       radar_rf_pwr_on ; 0x20009470
        0x20008e08:    f000fc3c    ..<.    BL       radar_tx_pa_on ; 0x20009684
        0x20008e0c:    f000fac0    ....    BL       radar_frame_start ; 0x20009390
        0x20008e10:    bd80        ..      POP      {r7,pc}
    hal_radar_stop
        0x20008e12:    b580        ..      PUSH     {r7,lr}
        0x20008e14:    f000fac2    ....    BL       radar_frame_stop ; 0x2000939c
        0x20008e18:    f000fc10    ....    BL       radar_tx_pa_off ; 0x2000963c
        0x20008e1c:    f000fb22    ..".    BL       radar_rf_pwr_off ; 0x20009464
        0x20008e20:    bd80        ..      POP      {r7,pc}
    hal_radar_ulp_start
        0x20008e22:    b580        ..      PUSH     {r7,lr}
        0x20008e24:    f000fc50    ..P.    BL       radar_ulp_init ; 0x200096c8
        0x20008e28:    bd80        ..      POP      {r7,pc}
        0x20008e2a:    0000        ..      MOVS     r0,r0
    hal_setup_clk
        0x20008e2c:    b5f0        ..      PUSH     {r4-r7,lr}
        0x20008e2e:    b081        ..      SUB      sp,sp,#4
        0x20008e30:    4601        .F      MOV      r1,r0
        0x20008e32:    2300        .#      MOVS     r3,#0
        0x20008e34:    43d8        .C      MVNS     r0,r3
        0x20008e36:    2905        .)      CMP      r1,#5
        0x20008e38:    d828        (.      BHI      0x20008e8c ; hal_setup_clk + 96
        0x20008e3a:    4e15        .N      LDR      r6,[pc,#84] ; [0x20008e90] = 0x1e84800
        0x20008e3c:    4c15        .L      LDR      r4,[pc,#84] ; [0x20008e94] = 0x632ea00
        0x20008e3e:    4625        %F      MOV      r5,r4
        0x20008e40:    4637        7F      MOV      r7,r6
        0x20008e42:    46c0        .F      MOV      r8,r8
        0x20008e44:    4479        yD      ADD      r1,r1,pc
        0x20008e46:    7909        .y      LDRB     r1,[r1,#4]
        0x20008e48:    0049        I.      LSLS     r1,r1,#1
        0x20008e4a:    448f        .D      ADD      pc,pc,r1
    $d.3
        0x20008e4c:    0e040206    ....    DCD    235143686
        0x20008e50:    0d1f        ..      DCW    3359
    $t.4
        0x20008e52:    4d12        .M      LDR      r5,[pc,#72] ; [0x20008e9c] = 0x3197500
        0x20008e54:    e001        ..      B        0x20008e5a ; hal_setup_clk + 46
        0x20008e56:    4c11        .L      LDR      r4,[pc,#68] ; [0x20008e9c] = 0x3197500
        0x20008e58:    4625        %F      MOV      r5,r4
        0x20008e5a:    9300        ..      STR      r3,[sp,#0]
        0x20008e5c:    2602        .&      MOVS     r6,#2
        0x20008e5e:    4630        0F      MOV      r0,r6
        0x20008e60:    4621        !F      MOV      r1,r4
        0x20008e62:    f7fffc95    ....    BL       clk_mcu_set ; 0x20008790
        0x20008e66:    e008        ..      B        0x20008e7a ; hal_setup_clk + 78
        0x20008e68:    4f0b        .O      LDR      r7,[pc,#44] ; [0x20008e98] = 0xf42400
        0x20008e6a:    9300        ..      STR      r3,[sp,#0]
        0x20008e6c:    4634        4F      MOV      r4,r6
        0x20008e6e:    2601        .&      MOVS     r6,#1
        0x20008e70:    4630        0F      MOV      r0,r6
        0x20008e72:    4621        !F      MOV      r1,r4
        0x20008e74:    f7fffc8c    ....    BL       clk_mcu_set ; 0x20008790
        0x20008e78:    463d        =F      MOV      r5,r7
        0x20008e7a:    4809        .H      LDR      r0,[pc,#36] ; [0x20008ea0] = 0x20010264
        0x20008e7c:    6004        .`      STR      r4,[r0,#0]
        0x20008e7e:    4630        0F      MOV      r0,r6
        0x20008e80:    4629        )F      MOV      r1,r5
        0x20008e82:    f7fffd33    ..3.    BL       clk_sclk_set ; 0x200088ec
        0x20008e86:    4807        .H      LDR      r0,[pc,#28] ; [0x20008ea4] = 0x20010268
        0x20008e88:    6005        .`      STR      r5,[r0,#0]
        0x20008e8a:    9800        ..      LDR      r0,[sp,#0]
        0x20008e8c:    b001        ..      ADD      sp,sp,#4
        0x20008e8e:    bdf0        ..      POP      {r4-r7,pc}
    $d.5
    __arm_cp.1_0
        0x20008e90:    01e84800    .H..    DCD    32000000
    __arm_cp.1_1
        0x20008e94:    0632ea00    ..2.    DCD    104000000
    __arm_cp.1_2
        0x20008e98:    00f42400    .$..    DCD    16000000
    __arm_cp.1_3
        0x20008e9c:    03197500    .u..    DCD    52000000
    __arm_cp.1_4
        0x20008ea0:    20010264    d..     DCD    536937060
    __arm_cp.1_5
        0x20008ea4:    20010268    h..     DCD    536937064
    $t.0
    hal_uart_init
        0x20008ea8:    b5f0        ..      PUSH     {r4-r7,lr}
        0x20008eaa:    b081        ..      SUB      sp,sp,#4
        0x20008eac:    2802        .(      CMP      r0,#2
        0x20008eae:    d901        ..      BLS      0x20008eb4 ; hal_uart_init + 12
        0x20008eb0:    2002        .       MOVS     r0,#2
        0x20008eb2:    e071        q.      B        0x20008f98 ; hal_uart_init + 240
        0x20008eb4:    460d        .F      MOV      r5,r1
        0x20008eb6:    4604        .F      MOV      r4,r0
        0x20008eb8:    2081        .       MOVS     r0,#0x81
        0x20008eba:    0040        @.      LSLS     r0,r0,#1
        0x20008ebc:    4669        iF      MOV      r1,sp
        0x20008ebe:    8008        ..      STRH     r0,[r1,#0]
        0x20008ec0:    2c02        .,      CMP      r4,#2
        0x20008ec2:    d00d        ..      BEQ      0x20008ee0 ; hal_uart_init + 56
        0x20008ec4:    2c01        .,      CMP      r4,#1
        0x20008ec6:    d010        ..      BEQ      0x20008eea ; hal_uart_init + 66
        0x20008ec8:    2c00        .,      CMP      r4,#0
        0x20008eca:    d120         .      BNE      0x20008f0e ; hal_uart_init + 102
        0x20008ecc:    466e        nF      MOV      r6,sp
        0x20008ece:    2700        .'      MOVS     r7,#0
        0x20008ed0:    70b7        .p      STRB     r7,[r6,#2]
        0x20008ed2:    2006        .       MOVS     r0,#6
        0x20008ed4:    4631        1F      MOV      r1,r6
        0x20008ed6:    f7fffe91    ....    BL       gpio_init ; 0x20008bfc
        0x20008eda:    70b7        .p      STRB     r7,[r6,#2]
        0x20008edc:    2607        .&      MOVS     r6,#7
        0x20008ede:    e012        ..      B        0x20008f06 ; hal_uart_init + 94
        0x20008ee0:    466f        oF      MOV      r7,sp
        0x20008ee2:    2601        .&      MOVS     r6,#1
        0x20008ee4:    70be        .p      STRB     r6,[r7,#2]
        0x20008ee6:    2000        .       MOVS     r0,#0
        0x20008ee8:    e009        ..      B        0x20008efe ; hal_uart_init + 86
        0x20008eea:    466f        oF      MOV      r7,sp
        0x20008eec:    2001        .       MOVS     r0,#1
        0x20008eee:    70b8        .p      STRB     r0,[r7,#2]
        0x20008ef0:    2009        .       MOVS     r0,#9
        0x20008ef2:    4639        9F      MOV      r1,r7
        0x20008ef4:    f7fffe82    ....    BL       gpio_init ; 0x20008bfc
        0x20008ef8:    2603        .&      MOVS     r6,#3
        0x20008efa:    70be        .p      STRB     r6,[r7,#2]
        0x20008efc:    2002        .       MOVS     r0,#2
        0x20008efe:    4639        9F      MOV      r1,r7
        0x20008f00:    f7fffe7c    ..|.    BL       gpio_init ; 0x20008bfc
        0x20008f04:    70be        .p      STRB     r6,[r7,#2]
        0x20008f06:    4669        iF      MOV      r1,sp
        0x20008f08:    4630        0F      MOV      r0,r6
        0x20008f0a:    f7fffe77    ..w.    BL       gpio_init ; 0x20008bfc
        0x20008f0e:    00a0        ..      LSLS     r0,r4,#2
        0x20008f10:    a122        ".      ADR      r1,{pc}+0x8c ; 0x20008f9c
        0x20008f12:    5808        .X      LDR      r0,[r1,r0]
        0x20008f14:    4780        .G      BLX      r0
        0x20008f16:    4620         F      MOV      r0,r4
        0x20008f18:    f000fd22    ..".    BL       uart_rx_fifo_clr ; 0x20009960
        0x20008f1c:    4620         F      MOV      r0,r4
        0x20008f1e:    f000fd45    ..E.    BL       uart_tx_fifo_clr ; 0x200099ac
        0x20008f22:    682e        .h      LDR      r6,[r5,#0]
        0x20008f24:    f7fffc30    ..0.    BL       clk_mcu_get ; 0x20008788
        0x20008f28:    0900        ..      LSRS     r0,r0,#4
        0x20008f2a:    4286        .B      CMP      r6,r0
        0x20008f2c:    d901        ..      BLS      0x20008f32 ; hal_uart_init + 138
        0x20008f2e:    2001        .       MOVS     r0,#1
        0x20008f30:    e032        2.      B        0x20008f98 ; hal_uart_init + 240
        0x20008f32:    6829        )h      LDR      r1,[r5,#0]
        0x20008f34:    4620         F      MOV      r0,r4
        0x20008f36:    f000fc81    ....    BL       uart_baudrate_set ; 0x2000983c
        0x20008f3a:    7929        )y      LDRB     r1,[r5,#4]
        0x20008f3c:    4620         F      MOV      r0,r4
        0x20008f3e:    f000fc9f    ....    BL       uart_data_width_set ; 0x20009880
        0x20008f42:    7969        iy      LDRB     r1,[r5,#5]
        0x20008f44:    4620         F      MOV      r0,r4
        0x20008f46:    f000fcf7    ....    BL       uart_parity_set ; 0x20009938
        0x20008f4a:    79a9        .y      LDRB     r1,[r5,#6]
        0x20008f4c:    4620         F      MOV      r0,r4
        0x20008f4e:    f000fd21    ..!.    BL       uart_stop_bits_set ; 0x20009994
        0x20008f52:    4629        )F      MOV      r1,r5
        0x20008f54:    310b        .1      ADDS     r1,r1,#0xb
        0x20008f56:    4620         F      MOV      r0,r4
        0x20008f58:    f000fc9c    ....    BL       uart_fifo_init ; 0x20009894
        0x20008f5c:    79e9        .y      LDRB     r1,[r5,#7]
        0x20008f5e:    4620         F      MOV      r0,r4
        0x20008f60:    f000fd12    ....    BL       uart_set_dma_mode ; 0x20009988
        0x20008f64:    a010        ..      ADR      r0,{pc}+0x44 ; 0x20008fa8
        0x20008f66:    5d00        .]      LDRB     r0,[r0,r4]
        0x20008f68:    7a29        )z      LDRB     r1,[r5,#8]
        0x20008f6a:    2900        .)      CMP      r1,#0
        0x20008f6c:    d006        ..      BEQ      0x20008f7c ; hal_uart_init + 212
        0x20008f6e:    211f        .!      MOVS     r1,#0x1f
        0x20008f70:    4008        .@      ANDS     r0,r0,r1
        0x20008f72:    2101        .!      MOVS     r1,#1
        0x20008f74:    4081        .@      LSLS     r1,r1,r0
        0x20008f76:    480d        .H      LDR      r0,[pc,#52] ; [0x20008fac] = 0xe000e100
        0x20008f78:    6001        .`      STR      r1,[r0,#0]
        0x20008f7a:    e009        ..      B        0x20008f90 ; hal_uart_init + 232
        0x20008f7c:    211f        .!      MOVS     r1,#0x1f
        0x20008f7e:    4008        .@      ANDS     r0,r0,r1
        0x20008f80:    2101        .!      MOVS     r1,#1
        0x20008f82:    4081        .@      LSLS     r1,r1,r0
        0x20008f84:    483a        :H      LDR      r0,[pc,#232] ; [0x20009070] = 0xe000e180
        0x20008f86:    6001        .`      STR      r1,[r0,#0]
        0x20008f88:    f3bf8f4f    ..O.    DSB      
        0x20008f8c:    f3bf8f6f    ..o.    ISB      
        0x20008f90:    4807        .H      LDR      r0,[pc,#28] ; [0x20008fb0] = 0x2001041c
        0x20008f92:    2120         !      MOVS     r1,#0x20
        0x20008f94:    5501        .U      STRB     r1,[r0,r4]
        0x20008f96:    2000        .       MOVS     r0,#0
        0x20008f98:    b001        ..      ADD      sp,sp,#4
        0x20008f9a:    bdf0        ..      POP      {r4-r7,pc}
    $d.1
    m_uart_enable
        0x20008f9c:    20009791    ...     DCD    536909713
        0x20008fa0:    200097a5    ...     DCD    536909733
        0x20008fa4:    200097b9    ...     DCD    536909753
    m_uart_nvic
        0x20008fa8:    00070605    ....    DCD    460293
    __arm_cp.0_2
        0x20008fac:    e000e100    ....    DCD    3758153984
    __arm_cp.0_4
        0x20008fb0:    2001041c    ...     DCD    536937500
    $t.2
    invoke_fft_callback
        0x20008fb4:    b570        p.      PUSH     {r4-r6,lr}
        0x20008fb6:    4604        .F      MOV      r4,r0
        0x20008fb8:    4e12        .N      LDR      r6,[pc,#72] ; [0x20009004] = 0x20010310
        0x20008fba:    6830        0h      LDR      r0,[r6,#0]
        0x20008fbc:    2c03        .,      CMP      r4,#3
        0x20008fbe:    d305        ..      BCC      0x20008fcc ; invoke_fft_callback + 24
        0x20008fc0:    211c        .!      MOVS     r1,#0x1c
        0x20008fc2:    4361        aC      MULS     r1,r4,r1
        0x20008fc4:    1840        @.      ADDS     r0,r0,r1
        0x20008fc6:    6940        @i      LDR      r0,[r0,#0x14]
        0x20008fc8:    4780        .G      BLX      r0
        0x20008fca:    bd70        p.      POP      {r4-r6,pc}
        0x20008fcc:    251c        .%      MOVS     r5,#0x1c
        0x20008fce:    4365        eC      MULS     r5,r4,r5
        0x20008fd0:    1940        @.      ADDS     r0,r0,r5
        0x20008fd2:    68c1        .h      LDR      r1,[r0,#0xc]
        0x20008fd4:    6882        .h      LDR      r2,[r0,#8]
        0x20008fd6:    1851        Q.      ADDS     r1,r2,r1
        0x20008fd8:    6081        .`      STR      r1,[r0,#8]
        0x20008fda:    6842        Bh      LDR      r2,[r0,#4]
        0x20008fdc:    4291        .B      CMP      r1,r2
        0x20008fde:    d106        ..      BNE      0x20008fee ; invoke_fft_callback + 58
        0x20008fe0:    6940        @i      LDR      r0,[r0,#0x14]
        0x20008fe2:    4780        .G      BLX      r0
        0x20008fe4:    6831        1h      LDR      r1,[r6,#0]
        0x20008fe6:    194a        J.      ADDS     r2,r1,r5
        0x20008fe8:    5948        HY      LDR      r0,[r1,r5]
        0x20008fea:    6090        .`      STR      r0,[r2,#8]
        0x20008fec:    e004        ..      B        0x20008ff8 ; invoke_fft_callback + 68
        0x20008fee:    6900        .i      LDR      r0,[r0,#0x10]
        0x20008ff0:    4780        .G      BLX      r0
        0x20008ff2:    6831        1h      LDR      r1,[r6,#0]
        0x20008ff4:    1948        H.      ADDS     r0,r1,r5
        0x20008ff6:    6880        .h      LDR      r0,[r0,#8]
        0x20008ff8:    1949        I.      ADDS     r1,r1,r5
        0x20008ffa:    698a        .i      LDR      r2,[r1,#0x18]
        0x20008ffc:    4621        !F      MOV      r1,r4
        0x20008ffe:    4790        .G      BLX      r2
        0x20009000:    bd70        p.      POP      {r4-r6,pc}
        0x20009002:    46c0        .F      MOV      r8,r8
    $d.3
    __arm_cp.1_0
        0x20009004:    20010310    ...     DCD    536937232
    $t.22
    key_isr
        0x20009008:    b580        ..      PUSH     {r7,lr}
        0x2000900a:    4803        .H      LDR      r0,[pc,#12] ; [0x20009018] = 0x200103c4
        0x2000900c:    6800        .h      LDR      r0,[r0,#0]
        0x2000900e:    2800        .(      CMP      r0,#0
        0x20009010:    d000        ..      BEQ      0x20009014 ; key_isr + 12
        0x20009012:    4780        .G      BLX      r0
        0x20009014:    bd80        ..      POP      {r7,pc}
        0x20009016:    46c0        .F      MOV      r8,r8
    $d.23
    __arm_cp.11_0
        0x20009018:    200103c4    ...     DCD    536937412
    $t.77
    lbd_isr
        0x2000901c:    4d12        .M      LDR      r5,[pc,#72] ; [0x20009068] = 0x40103842
        0x2000901e:    7828        (x      LDRB     r0,[r5,#0]
        0x20009020:    2640        @&      MOVS     r6,#0x40
        0x20009022:    4330        0C      ORRS     r0,r0,r6
        0x20009024:    7028        (p      STRB     r0,[r5,#0]
        0x20009026:    7828        (x      LDRB     r0,[r5,#0]
        0x20009028:    24bf        .$      MOVS     r4,#0xbf
        0x2000902a:    4020         @      ANDS     r0,r0,r4
        0x2000902c:    7028        (p      STRB     r0,[r5,#0]
        0x2000902e:    480f        .H      LDR      r0,[pc,#60] ; [0x2000906c] = 0x200103c8
        0x20009030:    6800        .h      LDR      r0,[r0,#0]
        0x20009032:    2800        .(      CMP      r0,#0
        0x20009034:    d000        ..      BEQ      0x20009038 ; lbd_isr + 28
        0x20009036:    4780        .G      BLX      r0
        0x20009038:    7868        hx      LDRB     r0,[r5,#1]
        0x2000903a:    4330        0C      ORRS     r0,r0,r6
        0x2000903c:    7068        hp      STRB     r0,[r5,#1]
        0x2000903e:    2001        .       MOVS     r0,#1
        0x20009040:    0581        ..      LSLS     r1,r0,#22
        0x20009042:    4a0b        .J      LDR      r2,[pc,#44] ; [0x20009070] = 0xe000e180
        0x20009044:    6011        .`      STR      r1,[r2,#0]
        0x20009046:    f3bf8f4f    ..O.    DSB      
        0x2000904a:    f3bf8f6f    ..o.    ISB      
        0x2000904e:    4982        .I      LDR      r1,[pc,#520] ; [0x20009258] = 0x4010344b
        0x20009050:    780a        .x      LDRB     r2,[r1,#0]
        0x20009052:    2320         #      MOVS     r3,#0x20
        0x20009054:    4313        .C      ORRS     r3,r3,r2
        0x20009056:    700b        .p      STRB     r3,[r1,#0]
        0x20009058:    794a        Jy      LDRB     r2,[r1,#5]
        0x2000905a:    4022        "@      ANDS     r2,r2,r4
        0x2000905c:    714a        Jq      STRB     r2,[r1,#5]
        0x2000905e:    4960        `I      LDR      r1,[pc,#384] ; [0x200091e0] = 0x40103406
        0x20009060:    780a        .x      LDRB     r2,[r1,#0]
        0x20009062:    4302        .C      ORRS     r2,r2,r0
        0x20009064:    700a        .p      STRB     r2,[r1,#0]
        0x20009066:    e7fe        ..      B        0x20009066 ; lbd_isr + 74
    $d.78
    __arm_cp.39_0
        0x20009068:    40103842    B8.@    DCD    1074804802
    __arm_cp.39_1
        0x2000906c:    200103c8    ...     DCD    536937416
    __arm_cp.39_2
        0x20009070:    e000e180    ....    DCD    3758154112
    $t.0
    main
        0x20009074:    b084        ..      SUB      sp,sp,#0x10
        0x20009076:    2401        .$      MOVS     r4,#1
        0x20009078:    4620         F      MOV      r0,r4
        0x2000907a:    f7fffe3d    ..=.    BL       hal_clk_init ; 0x20008cf8
        0x2000907e:    f000f8e5    ....    BL       pmu_por_osc_disable ; 0x2000924c
        0x20009082:    2500        .%      MOVS     r5,#0
        0x20009084:    4628        (F      MOV      r0,r5
        0x20009086:    f000f8ad    ....    BL       pmu_mode_set ; 0x200091e4
        0x2000908a:    f7fffe6b    ..k.    BL       hal_dualtimer_init ; 0x20008d64
        0x2000908e:    4e2f        /N      LDR      r6,[pc,#188] ; [0x2000914c] = 0x20010304
        0x20009090:    7830        0x      LDRB     r0,[r6,#0]
        0x20009092:    2800        .(      CMP      r0,#0
        0x20009094:    d10d        ..      BNE      0x200090b2 ; main + 62
        0x20009096:    9502        ..      STR      r5,[sp,#8]
        0x20009098:    a901        ..      ADD      r1,sp,#4
        0x2000909a:    718d        .q      STRB     r5,[r1,#6]
        0x2000909c:    9503        ..      STR      r5,[sp,#0xc]
        0x2000909e:    72cc        .r      STRB     r4,[r1,#0xb]
        0x200090a0:    482b        +H      LDR      r0,[pc,#172] ; [0x20009150] = 0x203
        0x200090a2:    8088        ..      STRH     r0,[r1,#4]
        0x200090a4:    20e1        .       MOVS     r0,#0xe1
        0x200090a6:    0300        ..      LSLS     r0,r0,#12
        0x200090a8:    9001        ..      STR      r0,[sp,#4]
        0x200090aa:    4628        (F      MOV      r0,r5
        0x200090ac:    f7fffefc    ....    BL       hal_uart_init ; 0x20008ea8
        0x200090b0:    7034        4p      STRB     r4,[r6,#0]
        0x200090b2:    2004        .       MOVS     r0,#4
        0x200090b4:    f000fb50    ..P.    BL       set_log_level ; 0x20009758
        0x200090b8:    2400        .$      MOVS     r4,#0
        0x200090ba:    4620         F      MOV      r0,r4
        0x200090bc:    f000fc82    ....    BL       ulp_mem_get_addr ; 0x200099c4
        0x200090c0:    6802        .h      LDR      r2,[r0,#0]
        0x200090c2:    4d24        $M      LDR      r5,[pc,#144] ; [0x20009154] = 0x20020000
        0x200090c4:    60aa        .`      STR      r2,[r5,#8]
        0x200090c6:    a024        $.      ADR      r0,{pc}+0x92 ; 0x20009158
        0x200090c8:    a12a        *.      ADR      r1,{pc}+0xac ; 0x20009174
        0x200090ca:    f7fff877    ..w.    BL       __2printf ; 0x200081bc
        0x200090ce:    f7fffe7d    ..}.    BL       hal_fft_ulp_init ; 0x20008dcc
        0x200090d2:    4a2e        .J      LDR      r2,[pc,#184] ; [0x2000918c] = 0x20008b71
        0x200090d4:    4620         F      MOV      r0,r4
        0x200090d6:    4621        !F      MOV      r1,r4
        0x200090d8:    f7fffe6c    ..l.    BL       hal_fft_notify_set ; 0x20008db4
        0x200090dc:    2023        #       MOVS     r0,#0x23
        0x200090de:    00c0        ..      LSLS     r0,r0,#3
        0x200090e0:    1828        (.      ADDS     r0,r5,r0
        0x200090e2:    4e2b        +N      LDR      r6,[pc,#172] ; [0x20009190] = 0x20010314
        0x200090e4:    6030        0`      STR      r0,[r6,#0]
        0x200090e6:    2001        .       MOVS     r0,#1
        0x200090e8:    f7fffe82    ....    BL       hal_radar_burst_init ; 0x20008df0
        0x200090ec:    2140        @!      MOVS     r1,#0x40
        0x200090ee:    4620         F      MOV      r0,r4
        0x200090f0:    f000f95c    ..\.    BL       radar_irq_enable ; 0x200093ac
        0x200090f4:    f7fffe95    ....    BL       hal_radar_ulp_start ; 0x20008e22
        0x200090f8:    f7fffe83    ....    BL       hal_radar_start ; 0x20008e02
        0x200090fc:    f006ff80    ....    BL       critical_section_start ; 0x20010000
        0x20009100:    6837        7h      LDR      r7,[r6,#0]
        0x20009102:    4c24        $L      LDR      r4,[pc,#144] ; [0x20009194] = 0x20010318
        0x20009104:    7825        %x      LDRB     r5,[r4,#0]
        0x20009106:    f006ff8d    ....    BL       critical_section_end ; 0x20010024
        0x2000910a:    2d00        .-      CMP      r5,#0
        0x2000910c:    d001        ..      BEQ      0x20009112 ; main + 158
        0x2000910e:    2f00        ./      CMP      r7,#0
        0x20009110:    d104        ..      BNE      0x2000911c ; main + 168
        0x20009112:    bf30        0.      WFI      
        0x20009114:    f006ff74    ..t.    BL       critical_section_start ; 0x20010000
        0x20009118:    6837        7h      LDR      r7,[r6,#0]
        0x2000911a:    e7f3        ..      B        0x20009104 ; main + 144
        0x2000911c:    f7fffe79    ..y.    BL       hal_radar_stop ; 0x20008e12
        0x20009120:    2003        .       MOVS     r0,#3
        0x20009122:    f7fffc7b    ..{.    BL       delay_ms ; 0x20008a1c
        0x20009126:    2000        .       MOVS     r0,#0
        0x20009128:    f000fc4c    ..L.    BL       ulp_mem_get_addr ; 0x200099c4
        0x2000912c:    4909        .I      LDR      r1,[pc,#36] ; [0x20009154] = 0x20020000
        0x2000912e:    6889        .h      LDR      r1,[r1,#8]
        0x20009130:    6001        .`      STR      r1,[r0,#0]
        0x20009132:    20ff        .       MOVS     r0,#0xff
        0x20009134:    304e        N0      ADDS     r0,r0,#0x4e
        0x20009136:    f000f8a9    ....    BL       pmu_set_wakeup_time ; 0x2000928c
        0x2000913a:    2004        .       MOVS     r0,#4
        0x2000913c:    f000f838    ..8.    BL       pmu_enable_wakeup_source ; 0x200091b0
        0x20009140:    f000f82c    ..,.    BL       pmu_dcdc_deinit ; 0x2000919c
        0x20009144:    f000f83c    ..<.    BL       pmu_enter_sleep ; 0x200091c0
        0x20009148:    e7fe        ..      B        0x20009148 ; main + 212
        0x2000914a:    46c0        .F      MOV      r8,r8
    $d.1
    __arm_cp.0_0
        0x2000914c:    20010304    ...     DCD    536937220
    __arm_cp.0_1
        0x20009150:    00000203    ....    DCD    515
    __arm_cp.0_2
        0x20009154:    20020000    ...     DCD    537001984
        0x20009158:    202c7325    %s,     DCD    539783973
        0x2000915c:    75537872    rxSu    DCD    1968404594
        0x20009160:    61724662    bFra    DCD    1634879074
        0x20009164:    6449656d    meId    DCD    1682531693
        0x20009168:    25203d20     = %    DCD    622869792
        0x2000916c:    0a0d2e64    d...    DCD    168636004
        0x20009170:    00000000    ....    DCD    0
        0x20009174:    70656564    deep    DCD    1885693284
        0x20009178:    656c735f    _sle    DCD    1701606239
        0x2000917c:    725f7065    ep_r    DCD    1918857317
        0x20009180:    6d5f7465    et_m    DCD    1834972261
        0x20009184:    6c5f6d65    em_l    DCD    1818193253
        0x20009188:    0064616f    oad.    DCD    6578543
    __arm_cp.0_5
        0x2000918c:    20008b71    q..     DCD    536906609
    __arm_cp.0_6
        0x20009190:    20010314    ...     DCD    536937236
    __arm_cp.0_7
        0x20009194:    20010318    ...     DCD    536937240
    $t.10
    pll_ana_clk_config
        0x20009198:    4770        pG      BX       lr
        0x2000919a:    0000        ..      MOVS     r0,r0
    pmu_dcdc_deinit
        0x2000919c:    4803        .H      LDR      r0,[pc,#12] ; [0x200091ac] = 0x40103457
        0x2000919e:    7801        .x      LDRB     r1,[r0,#0]
        0x200091a0:    220f        ."      MOVS     r2,#0xf
        0x200091a2:    400a        .@      ANDS     r2,r2,r1
        0x200091a4:    3250        P2      ADDS     r2,r2,#0x50
        0x200091a6:    7002        .p      STRB     r2,[r0,#0]
        0x200091a8:    4770        pG      BX       lr
        0x200091aa:    46c0        .F      MOV      r8,r8
    $d.23
    __arm_cp.11_0
        0x200091ac:    40103457    W4.@    DCD    1074803799
    $t.54
    pmu_enable_wakeup_source
        0x200091b0:    4902        .I      LDR      r1,[pc,#8] ; [0x200091bc] = 0x40103419
        0x200091b2:    780a        .x      LDRB     r2,[r1,#0]
        0x200091b4:    4302        .C      ORRS     r2,r2,r0
        0x200091b6:    700a        .p      STRB     r2,[r1,#0]
        0x200091b8:    4770        pG      BX       lr
        0x200091ba:    46c0        .F      MOV      r8,r8
    $d.55
    __arm_cp.27_0
        0x200091bc:    40103419    .4.@    DCD    1074803737
    $t.50
    pmu_enter_sleep
        0x200091c0:    4825        %H      LDR      r0,[pc,#148] ; [0x20009258] = 0x4010344b
        0x200091c2:    7801        .x      LDRB     r1,[r0,#0]
        0x200091c4:    2220         "      MOVS     r2,#0x20
        0x200091c6:    430a        .C      ORRS     r2,r2,r1
        0x200091c8:    7002        .p      STRB     r2,[r0,#0]
        0x200091ca:    7941        Ay      LDRB     r1,[r0,#5]
        0x200091cc:    22bf        ."      MOVS     r2,#0xbf
        0x200091ce:    400a        .@      ANDS     r2,r2,r1
        0x200091d0:    7142        Bq      STRB     r2,[r0,#5]
        0x200091d2:    4803        .H      LDR      r0,[pc,#12] ; [0x200091e0] = 0x40103406
        0x200091d4:    7801        .x      LDRB     r1,[r0,#0]
        0x200091d6:    2201        ."      MOVS     r2,#1
        0x200091d8:    430a        .C      ORRS     r2,r2,r1
        0x200091da:    7002        .p      STRB     r2,[r0,#0]
        0x200091dc:    4770        pG      BX       lr
        0x200091de:    46c0        .F      MOV      r8,r8
    $d.51
    __arm_cp.25_1
        0x200091e0:    40103406    .4.@    DCD    1074803718
    $t.28
    pmu_mode_set
        0x200091e4:    b570        p.      PUSH     {r4-r6,lr}
        0x200091e6:    4605        .F      MOV      r5,r0
        0x200091e8:    4e16        .N      LDR      r6,[pc,#88] ; [0x20009244] = 0x2001027d
        0x200091ea:    7830        0x      LDRB     r0,[r6,#0]
        0x200091ec:    2400        .$      MOVS     r4,#0
        0x200091ee:    28ff        .(      CMP      r0,#0xff
        0x200091f0:    d126        &.      BNE      0x20009240 ; pmu_mode_set + 92
        0x200091f2:    f7fffc6d    ..m.    BL       efuse_read_pmu_mode ; 0x20008ad0
        0x200091f6:    2d00        .-      CMP      r5,#0
        0x200091f8:    d003        ..      BEQ      0x20009202 ; pmu_mode_set + 30
        0x200091fa:    2800        .(      CMP      r0,#0
        0x200091fc:    d101        ..      BNE      0x20009202 ; pmu_mode_set + 30
        0x200091fe:    2401        .$      MOVS     r4,#1
        0x20009200:    e01e        ..      B        0x20009240 ; pmu_mode_set + 92
        0x20009202:    4811        .H      LDR      r0,[pc,#68] ; [0x20009248] = 0x40103456
        0x20009204:    2d01        .-      CMP      r5,#1
        0x20009206:    d00f        ..      BEQ      0x20009228 ; pmu_mode_set + 68
        0x20009208:    2d00        .-      CMP      r5,#0
        0x2000920a:    d118        ..      BNE      0x2000923e ; pmu_mode_set + 90
        0x2000920c:    7801        .x      LDRB     r1,[r0,#0]
        0x2000920e:    221f        ."      MOVS     r2,#0x1f
        0x20009210:    400a        .@      ANDS     r2,r2,r1
        0x20009212:    7002        .p      STRB     r2,[r0,#0]
        0x20009214:    7841        Ax      LDRB     r1,[r0,#1]
        0x20009216:    220f        ."      MOVS     r2,#0xf
        0x20009218:    400a        .@      ANDS     r2,r2,r1
        0x2000921a:    32b0        .2      ADDS     r2,r2,#0xb0
        0x2000921c:    7042        Bp      STRB     r2,[r0,#1]
        0x2000921e:    213a        :!      MOVS     r1,#0x3a
        0x20009220:    7081        .p      STRB     r1,[r0,#2]
        0x20009222:    2122        "!      MOVS     r1,#0x22
        0x20009224:    70c1        .p      STRB     r1,[r0,#3]
        0x20009226:    e004        ..      B        0x20009232 ; pmu_mode_set + 78
        0x20009228:    7841        Ax      LDRB     r1,[r0,#1]
        0x2000922a:    220f        ."      MOVS     r2,#0xf
        0x2000922c:    400a        .@      ANDS     r2,r2,r1
        0x2000922e:    32e0        .2      ADDS     r2,r2,#0xe0
        0x20009230:    7042        Bp      STRB     r2,[r0,#1]
        0x20009232:    210b        .!      MOVS     r1,#0xb
        0x20009234:    7141        Aq      STRB     r1,[r0,#5]
        0x20009236:    2120         !      MOVS     r1,#0x20
        0x20009238:    7181        .q      STRB     r1,[r0,#6]
        0x2000923a:    216b        k!      MOVS     r1,#0x6b
        0x2000923c:    71c1        .q      STRB     r1,[r0,#7]
        0x2000923e:    7035        5p      STRB     r5,[r6,#0]
        0x20009240:    4620         F      MOV      r0,r4
        0x20009242:    bd70        p.      POP      {r4-r6,pc}
    $d.29
    __arm_cp.14_0
        0x20009244:    2001027d    }..     DCD    536937085
    __arm_cp.14_1
        0x20009248:    40103456    V4.@    DCD    1074803798
    $t.8
    pmu_por_osc_disable
        0x2000924c:    4802        .H      LDR      r0,[pc,#8] ; [0x20009258] = 0x4010344b
        0x2000924e:    7801        .x      LDRB     r1,[r0,#0]
        0x20009250:    22df        ."      MOVS     r2,#0xdf
        0x20009252:    400a        .@      ANDS     r2,r2,r1
        0x20009254:    7002        .p      STRB     r2,[r0,#0]
        0x20009256:    4770        pG      BX       lr
    $d.9
    __arm_cp.4_0
        0x20009258:    4010344b    K4.@    DCD    1074803787
    $t.12
    pmu_rf_pwr_off
        0x2000925c:    4805        .H      LDR      r0,[pc,#20] ; [0x20009274] = 0x40103468
        0x2000925e:    7801        .x      LDRB     r1,[r0,#0]
        0x20009260:    227f        ."      MOVS     r2,#0x7f
        0x20009262:    400a        .@      ANDS     r2,r2,r1
        0x20009264:    7002        .p      STRB     r2,[r0,#0]
        0x20009266:    4770        pG      BX       lr
    pmu_rf_pwr_on
        0x20009268:    4802        .H      LDR      r0,[pc,#8] ; [0x20009274] = 0x40103468
        0x2000926a:    7801        .x      LDRB     r1,[r0,#0]
        0x2000926c:    2280        ."      MOVS     r2,#0x80
        0x2000926e:    430a        .C      ORRS     r2,r2,r1
        0x20009270:    7002        .p      STRB     r2,[r0,#0]
        0x20009272:    4770        pG      BX       lr
    $d.11
    __arm_cp.5_0
        0x20009274:    40103468    h4.@    DCD    1074803816
    $t.67
    pmu_set_dig_vcore
        0x20009278:    2107        .!      MOVS     r1,#7
        0x2000927a:    4001        .@      ANDS     r1,r1,r0
        0x2000927c:    48eb        .H      LDR      r0,[pc,#940] ; [0x2000962c] = 0x40103450
        0x2000927e:    7802        .x      LDRB     r2,[r0,#0]
        0x20009280:    23f8        .#      MOVS     r3,#0xf8
        0x20009282:    4013        .@      ANDS     r3,r3,r2
        0x20009284:    1859        Y.      ADDS     r1,r3,r1
        0x20009286:    7001        .p      STRB     r1,[r0,#0]
        0x20009288:    4770        pG      BX       lr
        0x2000928a:    46c0        .F      MOV      r8,r8
    pmu_set_wakeup_time
        0x2000928c:    0141        A.      LSLS     r1,r0,#5
        0x2000928e:    4a03        .J      LDR      r2,[pc,#12] ; [0x2000929c] = 0x40103425
        0x20009290:    7011        .p      STRB     r1,[r2,#0]
        0x20009292:    08c1        ..      LSRS     r1,r0,#3
        0x20009294:    7051        Qp      STRB     r1,[r2,#1]
        0x20009296:    0ac0        ..      LSRS     r0,r0,#11
        0x20009298:    7090        .p      STRB     r0,[r2,#2]
        0x2000929a:    4770        pG      BX       lr
    $d.43
    __arm_cp.21_0
        0x2000929c:    40103425    %4.@    DCD    1074803749
    $t.85
    pmu_version_id_get
        0x200092a0:    4801        .H      LDR      r0,[pc,#4] ; [0x200092a8] = 0x4010346d
        0x200092a2:    7800        .x      LDRB     r0,[r0,#0]
        0x200092a4:    4770        pG      BX       lr
        0x200092a6:    46c0        .F      MOV      r8,r8
    $d.86
    __arm_cp.43_0
        0x200092a8:    4010346d    m4.@    DCD    1074803821
    $t.72
    radar_burst_init
        0x200092ac:    b510        ..      PUSH     {r4,lr}
        0x200092ae:    4604        .F      MOV      r4,r0
        0x200092b0:    2001        .       MOVS     r0,#1
        0x200092b2:    f000fa8d    ....    BL       sys_clk_sdm_inv_set ; 0x200097d0
        0x200092b6:    48dc        .H      LDR      r0,[pc,#880] ; [0x20009628] = 0x200103d0
        0x200092b8:    7004        .p      STRB     r4,[r0,#0]
        0x200092ba:    bd10        ..      POP      {r4,pc}
    radar_deinit
        0x200092bc:    b5f0        ..      PUSH     {r4-r7,lr}
        0x200092be:    b083        ..      SUB      sp,sp,#0xc
        0x200092c0:    9002        ..      STR      r0,[sp,#8]
        0x200092c2:    f000f9bb    ....    BL       radar_tx_pa_off ; 0x2000963c
        0x200092c6:    4dda        .M      LDR      r5,[pc,#872] ; [0x20009630] = 0x40103020
        0x200092c8:    7ae8        .z      LDRB     r0,[r5,#0xb]
        0x200092ca:    21bb        .!      MOVS     r1,#0xbb
        0x200092cc:    4001        .@      ANDS     r1,r1,r0
        0x200092ce:    72e9        .r      STRB     r1,[r5,#0xb]
        0x200092d0:    7c68        h|      LDRB     r0,[r5,#0x11]
        0x200092d2:    21ef        .!      MOVS     r1,#0xef
        0x200092d4:    4001        .@      ANDS     r1,r1,r0
        0x200092d6:    7469        it      STRB     r1,[r5,#0x11]
        0x200092d8:    7f28        (.      LDRB     r0,[r5,#0x1c]
        0x200092da:    21de        .!      MOVS     r1,#0xde
        0x200092dc:    9101        ..      STR      r1,[sp,#4]
        0x200092de:    4008        .@      ANDS     r0,r0,r1
        0x200092e0:    7728        (w      STRB     r0,[r5,#0x1c]
        0x200092e2:    7fa8        ..      LDRB     r0,[r5,#0x1e]
        0x200092e4:    26fe        .&      MOVS     r6,#0xfe
        0x200092e6:    4030        0@      ANDS     r0,r0,r6
        0x200092e8:    77a8        .w      STRB     r0,[r5,#0x1e]
        0x200092ea:    48d2        .H      LDR      r0,[pc,#840] ; [0x20009634] = 0x40103041
        0x200092ec:    7801        .x      LDRB     r1,[r0,#0]
        0x200092ee:    227f        ."      MOVS     r2,#0x7f
        0x200092f0:    400a        .@      ANDS     r2,r2,r1
        0x200092f2:    7002        .p      STRB     r2,[r0,#0]
        0x200092f4:    7841        Ax      LDRB     r1,[r0,#1]
        0x200092f6:    4031        1@      ANDS     r1,r1,r6
        0x200092f8:    7041        Ap      STRB     r1,[r0,#1]
        0x200092fa:    4ccf        .L      LDR      r4,[pc,#828] ; [0x20009638] = 0x40103000
        0x200092fc:    7f20         .      LDRB     r0,[r4,#0x1c]
        0x200092fe:    4030        0@      ANDS     r0,r0,r6
        0x20009300:    7720         w      STRB     r0,[r4,#0x1c]
        0x20009302:    7f60        `.      LDRB     r0,[r4,#0x1d]
        0x20009304:    21df        .!      MOVS     r1,#0xdf
        0x20009306:    4001        .@      ANDS     r1,r1,r0
        0x20009308:    7761        aw      STRB     r1,[r4,#0x1d]
        0x2000930a:    7fa0        ..      LDRB     r0,[r4,#0x1e]
        0x2000930c:    27bf        .'      MOVS     r7,#0xbf
        0x2000930e:    4038        8@      ANDS     r0,r0,r7
        0x20009310:    77a0        .w      STRB     r0,[r4,#0x1e]
        0x20009312:    7f20         .      LDRB     r0,[r4,#0x1c]
        0x20009314:    218f        .!      MOVS     r1,#0x8f
        0x20009316:    4001        .@      ANDS     r1,r1,r0
        0x20009318:    3120         1      ADDS     r1,r1,#0x20
        0x2000931a:    7721        !w      STRB     r1,[r4,#0x1c]
        0x2000931c:    7f28        (.      LDRB     r0,[r5,#0x1c]
        0x2000931e:    4038        8@      ANDS     r0,r0,r7
        0x20009320:    7728        (w      STRB     r0,[r5,#0x1c]
        0x20009322:    7921        !y      LDRB     r1,[r4,#4]
        0x20009324:    20f8        .       MOVS     r0,#0xf8
        0x20009326:    4001        .@      ANDS     r1,r1,r0
        0x20009328:    7121        !q      STRB     r1,[r4,#4]
        0x2000932a:    7b21        !{      LDRB     r1,[r4,#0xc]
        0x2000932c:    4031        1@      ANDS     r1,r1,r6
        0x2000932e:    7321        !s      STRB     r1,[r4,#0xc]
        0x20009330:    9902        ..      LDR      r1,[sp,#8]
        0x20009332:    2901        .)      CMP      r1,#1
        0x20009334:    d105        ..      BNE      0x20009342 ; radar_deinit + 134
        0x20009336:    7821        !x      LDRB     r1,[r4,#0]
        0x20009338:    4001        .@      ANDS     r1,r1,r0
        0x2000933a:    7021        !p      STRB     r1,[r4,#0]
        0x2000933c:    7a20         z      LDRB     r0,[r4,#8]
        0x2000933e:    4030        0@      ANDS     r0,r0,r6
        0x20009340:    7220         r      STRB     r0,[r4,#8]
        0x20009342:    f7ffff8b    ....    BL       pmu_rf_pwr_off ; 0x2000925c
        0x20009346:    7ba8        .{      LDRB     r0,[r5,#0xe]
        0x20009348:    4038        8@      ANDS     r0,r0,r7
        0x2000934a:    73a8        .s      STRB     r0,[r5,#0xe]
        0x2000934c:    7be8        .{      LDRB     r0,[r5,#0xf]
        0x2000934e:    21f7        .!      MOVS     r1,#0xf7
        0x20009350:    4008        .@      ANDS     r0,r0,r1
        0x20009352:    73e8        .s      STRB     r0,[r5,#0xf]
        0x20009354:    7c28        (|      LDRB     r0,[r5,#0x10]
        0x20009356:    9a01        ..      LDR      r2,[sp,#4]
        0x20009358:    4010        .@      ANDS     r0,r0,r2
        0x2000935a:    7428        (t      STRB     r0,[r5,#0x10]
        0x2000935c:    7c68        h|      LDRB     r0,[r5,#0x11]
        0x2000935e:    4008        .@      ANDS     r0,r0,r1
        0x20009360:    7468        ht      STRB     r0,[r5,#0x11]
        0x20009362:    7fe0        ..      LDRB     r0,[r4,#0x1f]
        0x20009364:    211f        .!      MOVS     r1,#0x1f
        0x20009366:    4001        .@      ANDS     r1,r1,r0
        0x20009368:    77e1        .w      STRB     r1,[r4,#0x1f]
        0x2000936a:    7928        (y      LDRB     r0,[r5,#4]
        0x2000936c:    21fd        .!      MOVS     r1,#0xfd
        0x2000936e:    4001        .@      ANDS     r1,r1,r0
        0x20009370:    7129        )q      STRB     r1,[r5,#4]
        0x20009372:    9802        ..      LDR      r0,[sp,#8]
        0x20009374:    f000f9b0    ....    BL       rf_ldo_sdm_en_clear ; 0x200096d8
        0x20009378:    7828        (x      LDRB     r0,[r5,#0]
        0x2000937a:    4030        0@      ANDS     r0,r0,r6
        0x2000937c:    7028        (p      STRB     r0,[r5,#0]
        0x2000937e:    78a8        .x      LDRB     r0,[r5,#2]
        0x20009380:    4030        0@      ANDS     r0,r0,r6
        0x20009382:    70a8        .p      STRB     r0,[r5,#2]
        0x20009384:    7928        (y      LDRB     r0,[r5,#4]
        0x20009386:    4030        0@      ANDS     r0,r0,r6
        0x20009388:    7128        (q      STRB     r0,[r5,#4]
        0x2000938a:    b003        ..      ADD      sp,sp,#0xc
        0x2000938c:    bdf0        ..      POP      {r4-r7,pc}
        0x2000938e:    46c0        .F      MOV      r8,r8
    radar_frame_start
        0x20009390:    4805        .H      LDR      r0,[pc,#20] ; [0x200093a8] = 0x40012004
        0x20009392:    6801        .h      LDR      r1,[r0,#0]
        0x20009394:    2205        ."      MOVS     r2,#5
        0x20009396:    430a        .C      ORRS     r2,r2,r1
        0x20009398:    6002        .`      STR      r2,[r0,#0]
        0x2000939a:    4770        pG      BX       lr
    radar_frame_stop
        0x2000939c:    4802        .H      LDR      r0,[pc,#8] ; [0x200093a8] = 0x40012004
        0x2000939e:    6801        .h      LDR      r1,[r0,#0]
        0x200093a0:    2205        ."      MOVS     r2,#5
        0x200093a2:    4391        .C      BICS     r1,r1,r2
        0x200093a4:    6001        .`      STR      r1,[r0,#0]
        0x200093a6:    4770        pG      BX       lr
    $d.41
    __arm_cp.20_0
        0x200093a8:    40012004    . .@    DCD    1073815556
    $t.16
    radar_irq_enable
        0x200093ac:    4a29        )J      LDR      r2,[pc,#164] ; [0x20009454] = 0x40010034
        0x200093ae:    2800        .(      CMP      r0,#0
        0x200093b0:    d002        ..      BEQ      0x200093b8 ; radar_irq_enable + 12
        0x200093b2:    6810        .h      LDR      r0,[r2,#0]
        0x200093b4:    4308        .C      ORRS     r0,r0,r1
        0x200093b6:    e001        ..      B        0x200093bc ; radar_irq_enable + 16
        0x200093b8:    6810        .h      LDR      r0,[r2,#0]
        0x200093ba:    4388        .C      BICS     r0,r0,r1
        0x200093bc:    6010        .`      STR      r0,[r2,#0]
        0x200093be:    4770        pG      BX       lr
    radar_isr
        0x200093c0:    b5f0        ..      PUSH     {r4-r7,lr}
        0x200093c2:    b081        ..      SUB      sp,sp,#4
        0x200093c4:    4821        !H      LDR      r0,[pc,#132] ; [0x2000944c] = 0x2001032c
        0x200093c6:    7805        .x      LDRB     r5,[r0,#0]
        0x200093c8:    4821        !H      LDR      r0,[pc,#132] ; [0x20009450] = 0x20010324
        0x200093ca:    7806        .x      LDRB     r6,[r0,#0]
        0x200093cc:    4f21        !O      LDR      r7,[pc,#132] ; [0x20009454] = 0x40010034
        0x200093ce:    687c        |h      LDR      r4,[r7,#4]
        0x200093d0:    0620         .      LSLS     r0,r4,#24
        0x200093d2:    d41b        ..      BMI      0x2000940c ; radar_isr + 76
        0x200093d4:    0660        `.      LSLS     r0,r4,#25
        0x200093d6:    d52d        -.      BPL      0x20009434 ; radar_isr + 116
        0x200093d8:    481f        .H      LDR      r0,[pc,#124] ; [0x20009458] = 0x2001032d
        0x200093da:    7800        .x      LDRB     r0,[r0,#0]
        0x200093dc:    2800        .(      CMP      r0,#0
        0x200093de:    d00f        ..      BEQ      0x20009400 ; radar_isr + 64
        0x200093e0:    4630        0F      MOV      r0,r6
        0x200093e2:    f000fa0f    ....    BL       timer_start ; 0x20009804
        0x200093e6:    4628        (F      MOV      r0,r5
        0x200093e8:    f000fa0c    ....    BL       timer_start ; 0x20009804
        0x200093ec:    481b        .H      LDR      r0,[pc,#108] ; [0x2000945c] = 0x20010320
        0x200093ee:    6801        .h      LDR      r1,[r0,#0]
        0x200093f0:    4630        0F      MOV      r0,r6
        0x200093f2:    f000fa1b    ....    BL       timer_value_set ; 0x2000982c
        0x200093f6:    481a        .H      LDR      r0,[pc,#104] ; [0x20009460] = 0x20010328
        0x200093f8:    6801        .h      LDR      r1,[r0,#0]
        0x200093fa:    4628        (F      MOV      r0,r5
        0x200093fc:    f000fa16    ....    BL       timer_value_set ; 0x2000982c
        0x20009400:    2001        .       MOVS     r0,#1
        0x20009402:    0380        ..      LSLS     r0,r0,#14
        0x20009404:    6839        9h      LDR      r1,[r7,#0]
        0x20009406:    4301        .C      ORRS     r1,r1,r0
        0x20009408:    6039        9`      STR      r1,[r7,#0]
        0x2000940a:    e013        ..      B        0x20009434 ; radar_isr + 116
        0x2000940c:    4812        .H      LDR      r0,[pc,#72] ; [0x20009458] = 0x2001032d
        0x2000940e:    7800        .x      LDRB     r0,[r0,#0]
        0x20009410:    2800        .(      CMP      r0,#0
        0x20009412:    d005        ..      BEQ      0x20009420 ; radar_isr + 96
        0x20009414:    4630        0F      MOV      r0,r6
        0x20009416:    f000f9ff    ....    BL       timer_stop ; 0x20009818
        0x2000941a:    4628        (F      MOV      r0,r5
        0x2000941c:    f000f9fc    ....    BL       timer_stop ; 0x20009818
        0x20009420:    2001        .       MOVS     r0,#1
        0x20009422:    03c0        ..      LSLS     r0,r0,#15
        0x20009424:    6839        9h      LDR      r1,[r7,#0]
        0x20009426:    4301        .C      ORRS     r1,r1,r0
        0x20009428:    6039        9`      STR      r1,[r7,#0]
        0x2000942a:    48a9        .H      LDR      r0,[pc,#676] ; [0x200096d0] = 0x200103cc
        0x2000942c:    6800        .h      LDR      r0,[r0,#0]
        0x2000942e:    2800        .(      CMP      r0,#0
        0x20009430:    d000        ..      BEQ      0x20009434 ; radar_isr + 116
        0x20009432:    4780        .G      BLX      r0
        0x20009434:    0720         .      LSLS     r0,r4,#28
        0x20009436:    d003        ..      BEQ      0x20009440 ; radar_isr + 128
        0x20009438:    4620         F      MOV      r0,r4
        0x2000943a:    f7fffbbd    ....    BL       fft_isr ; 0x20008bb8
        0x2000943e:    e003        ..      B        0x20009448 ; radar_isr + 136
        0x20009440:    06a0        ..      LSLS     r0,r4,#26
        0x20009442:    d501        ..      BPL      0x20009448 ; radar_isr + 136
        0x20009444:    f7fff990    ....    BL       cfar_isr ; 0x20008768
        0x20009448:    b001        ..      ADD      sp,sp,#4
        0x2000944a:    bdf0        ..      POP      {r4-r7,pc}
    $d.19
    __arm_cp.9_0
        0x2000944c:    2001032c    ,..     DCD    536937260
    __arm_cp.9_1
        0x20009450:    20010324    $..     DCD    536937252
    __arm_cp.9_2
        0x20009454:    40010034    4..@    DCD    1073807412
    __arm_cp.9_3
        0x20009458:    2001032d    -..     DCD    536937261
    __arm_cp.9_5
        0x2000945c:    20010320     ..     DCD    536937248
    __arm_cp.9_6
        0x20009460:    20010328    (..     DCD    536937256
    $t.50
    radar_rf_pwr_off
        0x20009464:    b580        ..      PUSH     {r7,lr}
        0x20009466:    4897        .H      LDR      r0,[pc,#604] ; [0x200096c4] = 0x200103d0
        0x20009468:    7800        .x      LDRB     r0,[r0,#0]
        0x2000946a:    f7ffff27    ..'.    BL       radar_deinit ; 0x200092bc
        0x2000946e:    bd80        ..      POP      {r7,pc}
    radar_rf_pwr_on
        0x20009470:    b5f0        ..      PUSH     {r4-r7,lr}
        0x20009472:    b085        ..      SUB      sp,sp,#0x14
        0x20009474:    4893        .H      LDR      r0,[pc,#588] ; [0x200096c4] = 0x200103d0
        0x20009476:    7800        .x      LDRB     r0,[r0,#0]
        0x20009478:    9004        ..      STR      r0,[sp,#0x10]
        0x2000947a:    f7ffff11    ....    BL       pmu_version_id_get ; 0x200092a0
        0x2000947e:    0901        ..      LSRS     r1,r0,#4
        0x20009480:    0100        ..      LSLS     r0,r0,#4
        0x20009482:    1840        @.      ADDS     r0,r0,r1
        0x20009484:    b2c4        ..      UXTB     r4,r0
        0x20009486:    f006fdbb    ....    BL       critical_section_start ; 0x20010000
        0x2000948a:    f7fffeed    ....    BL       pmu_rf_pwr_on ; 0x20009268
        0x2000948e:    4867        gH      LDR      r0,[pc,#412] ; [0x2000962c] = 0x40103450
        0x20009490:    2c03        .,      CMP      r4,#3
        0x20009492:    d805        ..      BHI      0x200094a0 ; radar_rf_pwr_on + 48
        0x20009494:    7800        .x      LDRB     r0,[r0,#0]
        0x20009496:    9003        ..      STR      r0,[sp,#0xc]
        0x20009498:    2007        .       MOVS     r0,#7
        0x2000949a:    f7fffeed    ....    BL       pmu_set_dig_vcore ; 0x20009278
        0x2000949e:    e001        ..      B        0x200094a4 ; radar_rf_pwr_on + 52
        0x200094a0:    2000        .       MOVS     r0,#0
        0x200094a2:    9003        ..      STR      r0,[sp,#0xc]
        0x200094a4:    2501        .%      MOVS     r5,#1
        0x200094a6:    4628        (F      MOV      r0,r5
        0x200094a8:    f7fffabc    ....    BL       delay_us ; 0x20008a24
        0x200094ac:    4f60        `O      LDR      r7,[pc,#384] ; [0x20009630] = 0x40103020
        0x200094ae:    7838        8x      LDRB     r0,[r7,#0]
        0x200094b0:    4328        (C      ORRS     r0,r0,r5
        0x200094b2:    7038        8p      STRB     r0,[r7,#0]
        0x200094b4:    78b8        .x      LDRB     r0,[r7,#2]
        0x200094b6:    4328        (C      ORRS     r0,r0,r5
        0x200094b8:    70b8        .p      STRB     r0,[r7,#2]
        0x200094ba:    7938        8y      LDRB     r0,[r7,#4]
        0x200094bc:    4328        (C      ORRS     r0,r0,r5
        0x200094be:    7138        8q      STRB     r0,[r7,#4]
        0x200094c0:    2602        .&      MOVS     r6,#2
        0x200094c2:    4630        0F      MOV      r0,r6
        0x200094c4:    f7fffaae    ....    BL       delay_us ; 0x20008a24
        0x200094c8:    2c03        .,      CMP      r4,#3
        0x200094ca:    d802        ..      BHI      0x200094d2 ; radar_rf_pwr_on + 98
        0x200094cc:    4857        WH      LDR      r0,[pc,#348] ; [0x2000962c] = 0x40103450
        0x200094ce:    9903        ..      LDR      r1,[sp,#0xc]
        0x200094d0:    7001        .p      STRB     r1,[r0,#0]
        0x200094d2:    f006fda7    ....    BL       critical_section_end ; 0x20010024
        0x200094d6:    7bb8        .{      LDRB     r0,[r7,#0xe]
        0x200094d8:    2180        .!      MOVS     r1,#0x80
        0x200094da:    9103        ..      STR      r1,[sp,#0xc]
        0x200094dc:    4308        .C      ORRS     r0,r0,r1
        0x200094de:    73b8        .s      STRB     r0,[r7,#0xe]
        0x200094e0:    7bf8        .{      LDRB     r0,[r7,#0xf]
        0x200094e2:    2110        .!      MOVS     r1,#0x10
        0x200094e4:    9101        ..      STR      r1,[sp,#4]
        0x200094e6:    4308        .C      ORRS     r0,r0,r1
        0x200094e8:    73f8        .s      STRB     r0,[r7,#0xf]
        0x200094ea:    7c38        8|      LDRB     r0,[r7,#0x10]
        0x200094ec:    2342        B#      MOVS     r3,#0x42
        0x200094ee:    4303        .C      ORRS     r3,r3,r0
        0x200094f0:    743b        ;t      STRB     r3,[r7,#0x10]
        0x200094f2:    7fb8        ..      LDRB     r0,[r7,#0x1e]
        0x200094f4:    4330        0C      ORRS     r0,r0,r6
        0x200094f6:    77b8        .w      STRB     r0,[r7,#0x1e]
        0x200094f8:    494e        NI      LDR      r1,[pc,#312] ; [0x20009634] = 0x40103041
        0x200094fa:    7948        Hy      LDRB     r0,[r1,#5]
        0x200094fc:    4330        0C      ORRS     r0,r0,r6
        0x200094fe:    7148        Hq      STRB     r0,[r1,#5]
        0x20009500:    7bbb        .{      LDRB     r3,[r7,#0xe]
        0x20009502:    2040        @       MOVS     r0,#0x40
        0x20009504:    9002        ..      STR      r0,[sp,#8]
        0x20009506:    4303        .C      ORRS     r3,r3,r0
        0x20009508:    73bb        .s      STRB     r3,[r7,#0xe]
        0x2000950a:    7bfb        .{      LDRB     r3,[r7,#0xf]
        0x2000950c:    2408        .$      MOVS     r4,#8
        0x2000950e:    4323        #C      ORRS     r3,r3,r4
        0x20009510:    73fb        .s      STRB     r3,[r7,#0xf]
        0x20009512:    7c38        8|      LDRB     r0,[r7,#0x10]
        0x20009514:    2321        !#      MOVS     r3,#0x21
        0x20009516:    4318        .C      ORRS     r0,r0,r3
        0x20009518:    7438        8t      STRB     r0,[r7,#0x10]
        0x2000951a:    7c78        x|      LDRB     r0,[r7,#0x11]
        0x2000951c:    4320         C      ORRS     r0,r0,r4
        0x2000951e:    7478        xt      STRB     r0,[r7,#0x11]
        0x20009520:    4c45        EL      LDR      r4,[pc,#276] ; [0x20009638] = 0x40103000
        0x20009522:    7fe0        ..      LDRB     r0,[r4,#0x1f]
        0x20009524:    22e0        ."      MOVS     r2,#0xe0
        0x20009526:    4302        .C      ORRS     r2,r2,r0
        0x20009528:    77e2        .w      STRB     r2,[r4,#0x1f]
        0x2000952a:    7938        8y      LDRB     r0,[r7,#4]
        0x2000952c:    4330        0C      ORRS     r0,r0,r6
        0x2000952e:    7138        8q      STRB     r0,[r7,#4]
        0x20009530:    7af8        .z      LDRB     r0,[r7,#0xb]
        0x20009532:    2244        D"      MOVS     r2,#0x44
        0x20009534:    4302        .C      ORRS     r2,r2,r0
        0x20009536:    72fa        .r      STRB     r2,[r7,#0xb]
        0x20009538:    7c78        x|      LDRB     r0,[r7,#0x11]
        0x2000953a:    9a01        ..      LDR      r2,[sp,#4]
        0x2000953c:    4310        .C      ORRS     r0,r0,r2
        0x2000953e:    7478        xt      STRB     r0,[r7,#0x11]
        0x20009540:    7f38        8.      LDRB     r0,[r7,#0x1c]
        0x20009542:    4318        .C      ORRS     r0,r0,r3
        0x20009544:    7738        8w      STRB     r0,[r7,#0x1c]
        0x20009546:    7fb8        ..      LDRB     r0,[r7,#0x1e]
        0x20009548:    4328        (C      ORRS     r0,r0,r5
        0x2000954a:    77b8        .w      STRB     r0,[r7,#0x1e]
        0x2000954c:    7808        .x      LDRB     r0,[r1,#0]
        0x2000954e:    9a03        ..      LDR      r2,[sp,#0xc]
        0x20009550:    4310        .C      ORRS     r0,r0,r2
        0x20009552:    7008        .p      STRB     r0,[r1,#0]
        0x20009554:    7848        Hx      LDRB     r0,[r1,#1]
        0x20009556:    22fe        ."      MOVS     r2,#0xfe
        0x20009558:    9203        ..      STR      r2,[sp,#0xc]
        0x2000955a:    4010        .@      ANDS     r0,r0,r2
        0x2000955c:    7048        Hp      STRB     r0,[r1,#1]
        0x2000955e:    7f20         .      LDRB     r0,[r4,#0x1c]
        0x20009560:    4328        (C      ORRS     r0,r0,r5
        0x20009562:    7720         w      STRB     r0,[r4,#0x1c]
        0x20009564:    7f60        `.      LDRB     r0,[r4,#0x1d]
        0x20009566:    2520         %      MOVS     r5,#0x20
        0x20009568:    4328        (C      ORRS     r0,r0,r5
        0x2000956a:    7760        `w      STRB     r0,[r4,#0x1d]
        0x2000956c:    7fa0        ..      LDRB     r0,[r4,#0x1e]
        0x2000956e:    9902        ..      LDR      r1,[sp,#8]
        0x20009570:    4308        .C      ORRS     r0,r0,r1
        0x20009572:    77a0        .w      STRB     r0,[r4,#0x1e]
        0x20009574:    7f20         .      LDRB     r0,[r4,#0x1c]
        0x20009576:    228f        ."      MOVS     r2,#0x8f
        0x20009578:    4002        .@      ANDS     r2,r2,r0
        0x2000957a:    7722        "w      STRB     r2,[r4,#0x1c]
        0x2000957c:    7f38        8.      LDRB     r0,[r7,#0x1c]
        0x2000957e:    4308        .C      ORRS     r0,r0,r1
        0x20009580:    7738        8w      STRB     r0,[r7,#0x1c]
        0x20009582:    9e04        ..      LDR      r6,[sp,#0x10]
        0x20009584:    4630        0F      MOV      r0,r6
        0x20009586:    f000f8bf    ....    BL       rf_ldo_sdm_en_set ; 0x20009708
        0x2000958a:    7921        !y      LDRB     r1,[r4,#4]
        0x2000958c:    2017        .       MOVS     r0,#0x17
        0x2000958e:    4301        .C      ORRS     r1,r1,r0
        0x20009590:    7121        !q      STRB     r1,[r4,#4]
        0x20009592:    7b22        "{      LDRB     r2,[r4,#0xc]
        0x20009594:    2103        .!      MOVS     r1,#3
        0x20009596:    430a        .C      ORRS     r2,r2,r1
        0x20009598:    7322        "s      STRB     r2,[r4,#0xc]
        0x2000959a:    2e01        ..      CMP      r6,#1
        0x2000959c:    d105        ..      BNE      0x200095aa ; radar_rf_pwr_on + 314
        0x2000959e:    7822        "x      LDRB     r2,[r4,#0]
        0x200095a0:    4302        .C      ORRS     r2,r2,r0
        0x200095a2:    7022        "p      STRB     r2,[r4,#0]
        0x200095a4:    7a20         z      LDRB     r0,[r4,#8]
        0x200095a6:    4308        .C      ORRS     r0,r0,r1
        0x200095a8:    7220         r      STRB     r0,[r4,#8]
        0x200095aa:    7d60        `}      LDRB     r0,[r4,#0x15]
        0x200095ac:    4328        (C      ORRS     r0,r0,r5
        0x200095ae:    7560        `u      STRB     r0,[r4,#0x15]
        0x200095b0:    2001        .       MOVS     r0,#1
        0x200095b2:    f7fffa37    ..7.    BL       delay_us ; 0x20008a24
        0x200095b6:    7bb8        .{      LDRB     r0,[r7,#0xe]
        0x200095b8:    227f        ."      MOVS     r2,#0x7f
        0x200095ba:    4010        .@      ANDS     r0,r0,r2
        0x200095bc:    73b8        .s      STRB     r0,[r7,#0xe]
        0x200095be:    7bf9        .{      LDRB     r1,[r7,#0xf]
        0x200095c0:    20ef        .       MOVS     r0,#0xef
        0x200095c2:    4001        .@      ANDS     r1,r1,r0
        0x200095c4:    73f9        .s      STRB     r1,[r7,#0xf]
        0x200095c6:    7c39        9|      LDRB     r1,[r7,#0x10]
        0x200095c8:    23bd        .#      MOVS     r3,#0xbd
        0x200095ca:    400b        .@      ANDS     r3,r3,r1
        0x200095cc:    743b        ;t      STRB     r3,[r7,#0x10]
        0x200095ce:    7fbb        ..      LDRB     r3,[r7,#0x1e]
        0x200095d0:    21fd        .!      MOVS     r1,#0xfd
        0x200095d2:    400b        .@      ANDS     r3,r3,r1
        0x200095d4:    77bb        .w      STRB     r3,[r7,#0x1e]
        0x200095d6:    4d17        .M      LDR      r5,[pc,#92] ; [0x20009634] = 0x40103041
        0x200095d8:    796b        ky      LDRB     r3,[r5,#5]
        0x200095da:    400b        .@      ANDS     r3,r3,r1
        0x200095dc:    716b        kq      STRB     r3,[r5,#5]
        0x200095de:    9b04        ..      LDR      r3,[sp,#0x10]
        0x200095e0:    2b01        .+      CMP      r3,#1
        0x200095e2:    d102        ..      BNE      0x200095ea ; radar_rf_pwr_on + 378
        0x200095e4:    7ce3        .|      LDRB     r3,[r4,#0x13]
        0x200095e6:    4013        .@      ANDS     r3,r3,r2
        0x200095e8:    74e3        .t      STRB     r3,[r4,#0x13]
        0x200095ea:    7d22        "}      LDRB     r2,[r4,#0x14]
        0x200095ec:    4002        .@      ANDS     r2,r2,r0
        0x200095ee:    7522        "u      STRB     r2,[r4,#0x14]
        0x200095f0:    7da2        .}      LDRB     r2,[r4,#0x16]
        0x200095f2:    9b03        ..      LDR      r3,[sp,#0xc]
        0x200095f4:    401a        .@      ANDS     r2,r2,r3
        0x200095f6:    75a2        .u      STRB     r2,[r4,#0x16]
        0x200095f8:    7c62        b|      LDRB     r2,[r4,#0x11]
        0x200095fa:    4002        .@      ANDS     r2,r2,r0
        0x200095fc:    7462        bt      STRB     r2,[r4,#0x11]
        0x200095fe:    7822        "x      LDRB     r2,[r4,#0]
        0x20009600:    4002        .@      ANDS     r2,r2,r0
        0x20009602:    7022        "p      STRB     r2,[r4,#0]
        0x20009604:    7a22        "z      LDRB     r2,[r4,#8]
        0x20009606:    400a        .@      ANDS     r2,r2,r1
        0x20009608:    7222        "r      STRB     r2,[r4,#8]
        0x2000960a:    7ce2        .|      LDRB     r2,[r4,#0x13]
        0x2000960c:    4002        .@      ANDS     r2,r2,r0
        0x2000960e:    74e2        .t      STRB     r2,[r4,#0x13]
        0x20009610:    7922        "y      LDRB     r2,[r4,#4]
        0x20009612:    4002        .@      ANDS     r2,r2,r0
        0x20009614:    7122        "q      STRB     r2,[r4,#4]
        0x20009616:    7b20         {      LDRB     r0,[r4,#0xc]
        0x20009618:    4008        .@      ANDS     r0,r0,r1
        0x2000961a:    7320         s      STRB     r0,[r4,#0xc]
        0x2000961c:    7d60        `}      LDRB     r0,[r4,#0x15]
        0x2000961e:    21df        .!      MOVS     r1,#0xdf
        0x20009620:    4001        .@      ANDS     r1,r1,r0
        0x20009622:    7561        au      STRB     r1,[r4,#0x15]
        0x20009624:    b005        ..      ADD      sp,sp,#0x14
        0x20009626:    bdf0        ..      POP      {r4-r7,pc}
    $d.49
    __arm_cp.24_0
        0x20009628:    200103d0    ...     DCD    536937424
    __arm_cp.24_1
        0x2000962c:    40103450    P4.@    DCD    1074803792
    __arm_cp.24_2
        0x20009630:    40103020     0.@    DCD    1074802720
    __arm_cp.24_3
        0x20009634:    40103041    A0.@    DCD    1074802753
    __arm_cp.24_4
        0x20009638:    40103000    .0.@    DCD    1074802688
    $t.8
    radar_tx_pa_off
        0x2000963c:    4810        .H      LDR      r0,[pc,#64] ; [0x20009680] = 0x40103016
        0x2000963e:    7801        .x      LDRB     r1,[r0,#0]
        0x20009640:    22ef        ."      MOVS     r2,#0xef
        0x20009642:    400a        .@      ANDS     r2,r2,r1
        0x20009644:    7002        .p      STRB     r2,[r0,#0]
        0x20009646:    7841        Ax      LDRB     r1,[r0,#1]
        0x20009648:    22df        ."      MOVS     r2,#0xdf
        0x2000964a:    4011        .@      ANDS     r1,r1,r2
        0x2000964c:    7041        Ap      STRB     r1,[r0,#1]
        0x2000964e:    7881        .x      LDRB     r1,[r0,#2]
        0x20009650:    4011        .@      ANDS     r1,r1,r2
        0x20009652:    7081        .p      STRB     r1,[r0,#2]
        0x20009654:    7801        .x      LDRB     r1,[r0,#0]
        0x20009656:    2220         "      MOVS     r2,#0x20
        0x20009658:    430a        .C      ORRS     r2,r2,r1
        0x2000965a:    7002        .p      STRB     r2,[r0,#0]
        0x2000965c:    7841        Ax      LDRB     r1,[r0,#1]
        0x2000965e:    2240        @"      MOVS     r2,#0x40
        0x20009660:    4311        .C      ORRS     r1,r1,r2
        0x20009662:    7041        Ap      STRB     r1,[r0,#1]
        0x20009664:    7881        .x      LDRB     r1,[r0,#2]
        0x20009666:    4311        .C      ORRS     r1,r1,r2
        0x20009668:    7081        .p      STRB     r1,[r0,#2]
        0x2000966a:    1e41        A.      SUBS     r1,r0,#1
        0x2000966c:    780a        .x      LDRB     r2,[r1,#0]
        0x2000966e:    237f        .#      MOVS     r3,#0x7f
        0x20009670:    4013        .@      ANDS     r3,r3,r2
        0x20009672:    700b        .p      STRB     r3,[r1,#0]
        0x20009674:    7801        .x      LDRB     r1,[r0,#0]
        0x20009676:    22fe        ."      MOVS     r2,#0xfe
        0x20009678:    400a        .@      ANDS     r2,r2,r1
        0x2000967a:    7002        .p      STRB     r2,[r0,#0]
        0x2000967c:    4770        pG      BX       lr
        0x2000967e:    46c0        .F      MOV      r8,r8
    $d.9
    __arm_cp.4_0
        0x20009680:    40103016    .0.@    DCD    1074802710
    $t.6
    radar_tx_pa_on
        0x20009684:    480a        .H      LDR      r0,[pc,#40] ; [0x200096b0] = 0x40103015
        0x20009686:    7841        Ax      LDRB     r1,[r0,#1]
        0x20009688:    22df        ."      MOVS     r2,#0xdf
        0x2000968a:    400a        .@      ANDS     r2,r2,r1
        0x2000968c:    7042        Bp      STRB     r2,[r0,#1]
        0x2000968e:    7881        .x      LDRB     r1,[r0,#2]
        0x20009690:    22bf        ."      MOVS     r2,#0xbf
        0x20009692:    4011        .@      ANDS     r1,r1,r2
        0x20009694:    7081        .p      STRB     r1,[r0,#2]
        0x20009696:    78c1        .x      LDRB     r1,[r0,#3]
        0x20009698:    4011        .@      ANDS     r1,r1,r2
        0x2000969a:    70c1        .p      STRB     r1,[r0,#3]
        0x2000969c:    7801        .x      LDRB     r1,[r0,#0]
        0x2000969e:    2280        ."      MOVS     r2,#0x80
        0x200096a0:    430a        .C      ORRS     r2,r2,r1
        0x200096a2:    7002        .p      STRB     r2,[r0,#0]
        0x200096a4:    7841        Ax      LDRB     r1,[r0,#1]
        0x200096a6:    2201        ."      MOVS     r2,#1
        0x200096a8:    430a        .C      ORRS     r2,r2,r1
        0x200096aa:    7042        Bp      STRB     r2,[r0,#1]
        0x200096ac:    4770        pG      BX       lr
        0x200096ae:    46c0        .F      MOV      r8,r8
    $d.7
    __arm_cp.3_0
        0x200096b0:    40103015    .0.@    DCD    1074802709
    $t.44
    radar_ulp_enter
        0x200096b4:    b580        ..      PUSH     {r7,lr}
        0x200096b6:    4803        .H      LDR      r0,[pc,#12] ; [0x200096c4] = 0x200103d0
        0x200096b8:    7800        .x      LDRB     r0,[r0,#0]
        0x200096ba:    f7fffdff    ....    BL       radar_deinit ; 0x200092bc
        0x200096be:    f7ffffbd    ....    BL       radar_tx_pa_off ; 0x2000963c
        0x200096c2:    bd80        ..      POP      {r7,pc}
    $d.45
    __arm_cp.22_0
        0x200096c4:    200103d0    ...     DCD    536937424
    $t.42
    radar_ulp_init
        0x200096c8:    4801        .H      LDR      r0,[pc,#4] ; [0x200096d0] = 0x200103cc
        0x200096ca:    4902        .I      LDR      r1,[pc,#8] ; [0x200096d4] = 0x200096b5
        0x200096cc:    6001        .`      STR      r1,[r0,#0]
        0x200096ce:    4770        pG      BX       lr
    $d.43
    __arm_cp.21_0
        0x200096d0:    200103cc    ...     DCD    536937420
    __arm_cp.21_1
        0x200096d4:    200096b5    ...     DCD    536909493
    $t.64
    rf_ldo_sdm_en_clear
        0x200096d8:    491e        .I      LDR      r1,[pc,#120] ; [0x20009754] = 0x40103010
        0x200096da:    2800        .(      CMP      r0,#0
        0x200096dc:    d007        ..      BEQ      0x200096ee ; rf_ldo_sdm_en_clear + 22
        0x200096de:    78c8        .x      LDRB     r0,[r1,#3]
        0x200096e0:    22bf        ."      MOVS     r2,#0xbf
        0x200096e2:    4002        .@      ANDS     r2,r2,r0
        0x200096e4:    70ca        .p      STRB     r2,[r1,#3]
        0x200096e6:    7808        .x      LDRB     r0,[r1,#0]
        0x200096e8:    22ef        ."      MOVS     r2,#0xef
        0x200096ea:    4002        .@      ANDS     r2,r2,r0
        0x200096ec:    700a        .p      STRB     r2,[r1,#0]
        0x200096ee:    7908        .y      LDRB     r0,[r1,#4]
        0x200096f0:    22f7        ."      MOVS     r2,#0xf7
        0x200096f2:    4002        .@      ANDS     r2,r2,r0
        0x200096f4:    710a        .q      STRB     r2,[r1,#4]
        0x200096f6:    7888        .x      LDRB     r0,[r1,#2]
        0x200096f8:    22ef        ."      MOVS     r2,#0xef
        0x200096fa:    4002        .@      ANDS     r2,r2,r0
        0x200096fc:    708a        .p      STRB     r2,[r1,#2]
        0x200096fe:    7948        Hy      LDRB     r0,[r1,#5]
        0x20009700:    227f        ."      MOVS     r2,#0x7f
        0x20009702:    4002        .@      ANDS     r2,r2,r0
        0x20009704:    714a        Jq      STRB     r2,[r1,#5]
        0x20009706:    4770        pG      BX       lr
    rf_ldo_sdm_en_set
        0x20009708:    4912        .I      LDR      r1,[pc,#72] ; [0x20009754] = 0x40103010
        0x2000970a:    78ca        .x      LDRB     r2,[r1,#3]
        0x2000970c:    2800        .(      CMP      r0,#0
        0x2000970e:    d009        ..      BEQ      0x20009724 ; rf_ldo_sdm_en_set + 28
        0x20009710:    20c0        .       MOVS     r0,#0xc0
        0x20009712:    4302        .C      ORRS     r2,r2,r0
        0x20009714:    70ca        .p      STRB     r2,[r1,#3]
        0x20009716:    7808        .x      LDRB     r0,[r1,#0]
        0x20009718:    2210        ."      MOVS     r2,#0x10
        0x2000971a:    4310        .C      ORRS     r0,r0,r2
        0x2000971c:    7008        .p      STRB     r0,[r1,#0]
        0x2000971e:    7848        Hx      LDRB     r0,[r1,#1]
        0x20009720:    4310        .C      ORRS     r0,r0,r2
        0x20009722:    e009        ..      B        0x20009738 ; rf_ldo_sdm_en_set + 48
        0x20009724:    203f        ?       MOVS     r0,#0x3f
        0x20009726:    4002        .@      ANDS     r2,r2,r0
        0x20009728:    70ca        .p      STRB     r2,[r1,#3]
        0x2000972a:    7808        .x      LDRB     r0,[r1,#0]
        0x2000972c:    22ef        ."      MOVS     r2,#0xef
        0x2000972e:    4002        .@      ANDS     r2,r2,r0
        0x20009730:    700a        .p      STRB     r2,[r1,#0]
        0x20009732:    7848        Hx      LDRB     r0,[r1,#1]
        0x20009734:    2210        ."      MOVS     r2,#0x10
        0x20009736:    4390        .C      BICS     r0,r0,r2
        0x20009738:    7048        Hp      STRB     r0,[r1,#1]
        0x2000973a:    7908        .y      LDRB     r0,[r1,#4]
        0x2000973c:    2218        ."      MOVS     r2,#0x18
        0x2000973e:    4302        .C      ORRS     r2,r2,r0
        0x20009740:    710a        .q      STRB     r2,[r1,#4]
        0x20009742:    7888        .x      LDRB     r0,[r1,#2]
        0x20009744:    2210        ."      MOVS     r2,#0x10
        0x20009746:    4310        .C      ORRS     r0,r0,r2
        0x20009748:    7088        .p      STRB     r0,[r1,#2]
        0x2000974a:    78c8        .x      LDRB     r0,[r1,#3]
        0x2000974c:    4310        .C      ORRS     r0,r0,r2
        0x2000974e:    70c8        .p      STRB     r0,[r1,#3]
        0x20009750:    4770        pG      BX       lr
        0x20009752:    46c0        .F      MOV      r8,r8
    $d.63
    __arm_cp.31_0
        0x20009754:    40103010    .0.@    DCD    1074802704
    $t.0
    set_log_level
        0x20009758:    4901        .I      LDR      r1,[pc,#4] ; [0x20009760] = 0x2001027c
        0x2000975a:    7008        .p      STRB     r0,[r1,#0]
        0x2000975c:    4770        pG      BX       lr
        0x2000975e:    46c0        .F      MOV      r8,r8
    $d.1
    __arm_cp.0_0
        0x20009760:    2001027c    |..     DCD    536937084
    $t.28
    sys_clk_enable_dualtimer
        0x20009764:    4819        .H      LDR      r0,[pc,#100] ; [0x200097cc] = 0x40105020
        0x20009766:    6801        .h      LDR      r1,[r0,#0]
        0x20009768:    2220         "      MOVS     r2,#0x20
        0x2000976a:    4311        .C      ORRS     r1,r1,r2
        0x2000976c:    6001        .`      STR      r1,[r0,#0]
        0x2000976e:    6881        .h      LDR      r1,[r0,#8]
        0x20009770:    4311        .C      ORRS     r1,r1,r2
        0x20009772:    6081        .`      STR      r1,[r0,#8]
        0x20009774:    4770        pG      BX       lr
        0x20009776:    46c0        .F      MOV      r8,r8
    sys_clk_enable_radar
        0x20009778:    2001        .       MOVS     r0,#1
        0x2000977a:    0200        ..      LSLS     r0,r0,#8
        0x2000977c:    4903        .I      LDR      r1,[pc,#12] ; [0x2000978c] = 0x4010501c
        0x2000977e:    680a        .h      LDR      r2,[r1,#0]
        0x20009780:    4302        .C      ORRS     r2,r2,r0
        0x20009782:    600a        .`      STR      r2,[r1,#0]
        0x20009784:    688a        .h      LDR      r2,[r1,#8]
        0x20009786:    4302        .C      ORRS     r2,r2,r0
        0x20009788:    608a        .`      STR      r2,[r1,#8]
        0x2000978a:    4770        pG      BX       lr
    $d.25
    __arm_cp.13_0
        0x2000978c:    4010501c    .P.@    DCD    1074810908
    $t.56
    sys_clk_enable_uart0
        0x20009790:    480e        .H      LDR      r0,[pc,#56] ; [0x200097cc] = 0x40105020
        0x20009792:    6801        .h      LDR      r1,[r0,#0]
        0x20009794:    2240        @"      MOVS     r2,#0x40
        0x20009796:    4311        .C      ORRS     r1,r1,r2
        0x20009798:    6001        .`      STR      r1,[r0,#0]
        0x2000979a:    6881        .h      LDR      r1,[r0,#8]
        0x2000979c:    4311        .C      ORRS     r1,r1,r2
        0x2000979e:    6081        .`      STR      r1,[r0,#8]
        0x200097a0:    4770        pG      BX       lr
        0x200097a2:    46c0        .F      MOV      r8,r8
    sys_clk_enable_uart1
        0x200097a4:    4809        .H      LDR      r0,[pc,#36] ; [0x200097cc] = 0x40105020
        0x200097a6:    6801        .h      LDR      r1,[r0,#0]
        0x200097a8:    2280        ."      MOVS     r2,#0x80
        0x200097aa:    4311        .C      ORRS     r1,r1,r2
        0x200097ac:    6001        .`      STR      r1,[r0,#0]
        0x200097ae:    6881        .h      LDR      r1,[r0,#8]
        0x200097b0:    4311        .C      ORRS     r1,r1,r2
        0x200097b2:    6081        .`      STR      r1,[r0,#8]
        0x200097b4:    4770        pG      BX       lr
        0x200097b6:    46c0        .F      MOV      r8,r8
    sys_clk_enable_uart2
        0x200097b8:    2001        .       MOVS     r0,#1
        0x200097ba:    0200        ..      LSLS     r0,r0,#8
        0x200097bc:    4903        .I      LDR      r1,[pc,#12] ; [0x200097cc] = 0x40105020
        0x200097be:    680a        .h      LDR      r2,[r1,#0]
        0x200097c0:    4302        .C      ORRS     r2,r2,r0
        0x200097c2:    600a        .`      STR      r2,[r1,#0]
        0x200097c4:    688a        .h      LDR      r2,[r1,#8]
        0x200097c6:    4302        .C      ORRS     r2,r2,r0
        0x200097c8:    608a        .`      STR      r2,[r1,#8]
        0x200097ca:    4770        pG      BX       lr
    $d.65
    __arm_cp.33_0
        0x200097cc:    40105020     P.@    DCD    1074810912
    $t.20
    sys_clk_sdm_inv_set
        0x200097d0:    4904        .I      LDR      r1,[pc,#16] ; [0x200097e4] = 0x40105004
        0x200097d2:    680a        .h      LDR      r2,[r1,#0]
        0x200097d4:    2308        .#      MOVS     r3,#8
        0x200097d6:    439a        .C      BICS     r2,r2,r3
        0x200097d8:    07c0        ..      LSLS     r0,r0,#31
        0x200097da:    0f00        ..      LSRS     r0,r0,#28
        0x200097dc:    1810        ..      ADDS     r0,r2,r0
        0x200097de:    6008        .`      STR      r0,[r1,#0]
        0x200097e0:    4770        pG      BX       lr
        0x200097e2:    46c0        .F      MOV      r8,r8
    $d.21
    __arm_cp.11_0
        0x200097e4:    40105004    .P.@    DCD    1074810884
    $t.24
    timer_isr
        0x200097e8:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x200097ea:    00c4        ..      LSLS     r4,r0,#3
        0x200097ec:    4d12        .M      LDR      r5,[pc,#72] ; [0x20009838] = 0x20010280
        0x200097ee:    5929        )Y      LDR      r1,[r5,r4]
        0x200097f0:    2900        .)      CMP      r1,#0
        0x200097f2:    d001        ..      BEQ      0x200097f8 ; timer_isr + 16
        0x200097f4:    2000        .       MOVS     r0,#0
        0x200097f6:    4788        .G      BLX      r1
        0x200097f8:    1928        (.      ADDS     r0,r5,r4
        0x200097fa:    6840        @h      LDR      r0,[r0,#4]
        0x200097fc:    2101        .!      MOVS     r1,#1
        0x200097fe:    60c1        .`      STR      r1,[r0,#0xc]
        0x20009800:    bdb0        ..      POP      {r4,r5,r7,pc}
        0x20009802:    46c0        .F      MOV      r8,r8
    timer_start
        0x20009804:    00c0        ..      LSLS     r0,r0,#3
        0x20009806:    490c        .I      LDR      r1,[pc,#48] ; [0x20009838] = 0x20010280
        0x20009808:    1808        ..      ADDS     r0,r1,r0
        0x2000980a:    6840        @h      LDR      r0,[r0,#4]
        0x2000980c:    6801        .h      LDR      r1,[r0,#0]
        0x2000980e:    2201        ."      MOVS     r2,#1
        0x20009810:    430a        .C      ORRS     r2,r2,r1
        0x20009812:    6002        .`      STR      r2,[r0,#0]
        0x20009814:    4770        pG      BX       lr
        0x20009816:    46c0        .F      MOV      r8,r8
    timer_stop
        0x20009818:    00c0        ..      LSLS     r0,r0,#3
        0x2000981a:    4907        .I      LDR      r1,[pc,#28] ; [0x20009838] = 0x20010280
        0x2000981c:    1808        ..      ADDS     r0,r1,r0
        0x2000981e:    6840        @h      LDR      r0,[r0,#4]
        0x20009820:    6801        .h      LDR      r1,[r0,#0]
        0x20009822:    2201        ."      MOVS     r2,#1
        0x20009824:    4391        .C      BICS     r1,r1,r2
        0x20009826:    6001        .`      STR      r1,[r0,#0]
        0x20009828:    4770        pG      BX       lr
        0x2000982a:    46c0        .F      MOV      r8,r8
    timer_value_set
        0x2000982c:    00c0        ..      LSLS     r0,r0,#3
        0x2000982e:    4a02        .J      LDR      r2,[pc,#8] ; [0x20009838] = 0x20010280
        0x20009830:    1810        ..      ADDS     r0,r2,r0
        0x20009832:    6840        @h      LDR      r0,[r0,#4]
        0x20009834:    6041        A`      STR      r1,[r0,#4]
        0x20009836:    4770        pG      BX       lr
    $d.13
    __arm_cp.6_0
        0x20009838:    20010280    ...     DCD    536937088
    $t.0
    uart_baudrate_set
        0x2000983c:    b5f0        ..      PUSH     {r4-r7,lr}
        0x2000983e:    b081        ..      SUB      sp,sp,#4
        0x20009840:    460c        .F      MOV      r4,r1
        0x20009842:    0080        ..      LSLS     r0,r0,#2
        0x20009844:    495e        ^I      LDR      r1,[pc,#376] ; [0x200099c0] = 0x200099dc
        0x20009846:    580e        .X      LDR      r6,[r1,r0]
        0x20009848:    f7feff9e    ....    BL       clk_mcu_get ; 0x20008788
        0x2000984c:    68f1        .h      LDR      r1,[r6,#0xc]
        0x2000984e:    2780        .'      MOVS     r7,#0x80
        0x20009850:    4339        9C      ORRS     r1,r1,r7
        0x20009852:    60f1        .`      STR      r1,[r6,#0xc]
        0x20009854:    0905        ..      LSRS     r5,r0,#4
        0x20009856:    4628        (F      MOV      r0,r5
        0x20009858:    4621        !F      MOV      r1,r4
        0x2000985a:    f7fefd53    ..S.    BL       __aeabi_uidiv ; 0x20008304
        0x2000985e:    b2c1        ..      UXTB     r1,r0
        0x20009860:    6031        1`      STR      r1,[r6,#0]
        0x20009862:    0a01        ..      LSRS     r1,r0,#8
        0x20009864:    6071        q`      STR      r1,[r6,#4]
        0x20009866:    4360        `C      MULS     r0,r4,r0
        0x20009868:    1a28        (.      SUBS     r0,r5,r0
        0x2000986a:    0180        ..      LSLS     r0,r0,#6
        0x2000986c:    4621        !F      MOV      r1,r4
        0x2000986e:    f7fefd49    ..I.    BL       __aeabi_uidiv ; 0x20008304
        0x20009872:    21c0        .!      MOVS     r1,#0xc0
        0x20009874:    5070        pP      STR      r0,[r6,r1]
        0x20009876:    68f0        .h      LDR      r0,[r6,#0xc]
        0x20009878:    43b8        .C      BICS     r0,r0,r7
        0x2000987a:    60f0        .`      STR      r0,[r6,#0xc]
        0x2000987c:    b001        ..      ADD      sp,sp,#4
        0x2000987e:    bdf0        ..      POP      {r4-r7,pc}
    uart_data_width_set
        0x20009880:    2203        ."      MOVS     r2,#3
        0x20009882:    4011        .@      ANDS     r1,r1,r2
        0x20009884:    0080        ..      LSLS     r0,r0,#2
        0x20009886:    4b4e        NK      LDR      r3,[pc,#312] ; [0x200099c0] = 0x200099dc
        0x20009888:    5818        .X      LDR      r0,[r3,r0]
        0x2000988a:    68c3        .h      LDR      r3,[r0,#0xc]
        0x2000988c:    4393        .C      BICS     r3,r3,r2
        0x2000988e:    1859        Y.      ADDS     r1,r3,r1
        0x20009890:    60c1        .`      STR      r1,[r0,#0xc]
        0x20009892:    4770        pG      BX       lr
    uart_fifo_init
        0x20009894:    7809        .x      LDRB     r1,[r1,#0]
        0x20009896:    2201        ."      MOVS     r2,#1
        0x20009898:    400a        .@      ANDS     r2,r2,r1
        0x2000989a:    00c9        ..      LSLS     r1,r1,#3
        0x2000989c:    2330        0#      MOVS     r3,#0x30
        0x2000989e:    400b        .@      ANDS     r3,r3,r1
        0x200098a0:    189a        ..      ADDS     r2,r3,r2
        0x200098a2:    23c0        .#      MOVS     r3,#0xc0
        0x200098a4:    400b        .@      ANDS     r3,r3,r1
        0x200098a6:    18d1        ..      ADDS     r1,r2,r3
        0x200098a8:    0080        ..      LSLS     r0,r0,#2
        0x200098aa:    4a45        EJ      LDR      r2,[pc,#276] ; [0x200099c0] = 0x200099dc
        0x200098ac:    5810        .X      LDR      r0,[r2,r0]
        0x200098ae:    6081        .`      STR      r1,[r0,#8]
        0x200098b0:    4770        pG      BX       lr
        0x200098b2:    46c0        .F      MOV      r8,r8
    uart_isr
        0x200098b4:    b580        ..      PUSH     {r7,lr}
        0x200098b6:    b082        ..      SUB      sp,sp,#8
        0x200098b8:    0081        ..      LSLS     r1,r0,#2
        0x200098ba:    4a41        AJ      LDR      r2,[pc,#260] ; [0x200099c0] = 0x200099dc
        0x200098bc:    5851        QX      LDR      r1,[r2,r1]
        0x200098be:    688b        .h      LDR      r3,[r1,#8]
        0x200098c0:    2200        ."      MOVS     r2,#0
        0x200098c2:    9201        ..      STR      r2,[sp,#4]
        0x200098c4:    220f        ."      MOVS     r2,#0xf
        0x200098c6:    401a        .@      ANDS     r2,r2,r3
        0x200098c8:    2a0c        .*      CMP      r2,#0xc
        0x200098ca:    d831        1.      BHI      0x20009930 ; uart_isr + 124
        0x200098cc:    447a        zD      ADD      r2,r2,pc
        0x200098ce:    7912        .y      LDRB     r2,[r2,#4]
        0x200098d0:    0052        R.      LSLS     r2,r2,#1
        0x200098d2:    4497        .D      ADD      pc,pc,r2
    $d.31
        0x200098d4:    2d0c2d06    .-.-    DCD    755772678
        0x200098d8:    1d172d11    .-..    DCD    488058129
        0x200098dc:    2d2d2d2d    ----    DCD    757935405
        0x200098e0:    0025        %.      DCW    37
    $t.32
        0x200098e2:    2118        .!      MOVS     r1,#0x18
        0x200098e4:    4341        AC      MULS     r1,r0,r1
        0x200098e6:    4813        .H      LDR      r0,[pc,#76] ; [0x20009934] = 0x200103d4
        0x200098e8:    1840        @.      ADDS     r0,r0,r1
        0x200098ea:    6900        .i      LDR      r0,[r0,#0x10]
        0x200098ec:    e01d        ..      B        0x2000992a ; uart_isr + 118
        0x200098ee:    2118        .!      MOVS     r1,#0x18
        0x200098f0:    4341        AC      MULS     r1,r0,r1
        0x200098f2:    4810        .H      LDR      r0,[pc,#64] ; [0x20009934] = 0x200103d4
        0x200098f4:    5840        @X      LDR      r0,[r0,r1]
        0x200098f6:    e018        ..      B        0x2000992a ; uart_isr + 118
        0x200098f8:    2118        .!      MOVS     r1,#0x18
        0x200098fa:    4341        AC      MULS     r1,r0,r1
        0x200098fc:    480d        .H      LDR      r0,[pc,#52] ; [0x20009934] = 0x200103d4
        0x200098fe:    1840        @.      ADDS     r0,r0,r1
        0x20009900:    6840        @h      LDR      r0,[r0,#4]
        0x20009902:    e012        ..      B        0x2000992a ; uart_isr + 118
        0x20009904:    2118        .!      MOVS     r1,#0x18
        0x20009906:    4341        AC      MULS     r1,r0,r1
        0x20009908:    480a        .H      LDR      r0,[pc,#40] ; [0x20009934] = 0x200103d4
        0x2000990a:    1840        @.      ADDS     r0,r0,r1
        0x2000990c:    68c0        .h      LDR      r0,[r0,#0xc]
        0x2000990e:    e00c        ..      B        0x2000992a ; uart_isr + 118
        0x20009910:    6fc9        .o      LDR      r1,[r1,#0x7c]
        0x20009912:    9101        ..      STR      r1,[sp,#4]
        0x20009914:    2118        .!      MOVS     r1,#0x18
        0x20009916:    4341        AC      MULS     r1,r0,r1
        0x20009918:    4806        .H      LDR      r0,[pc,#24] ; [0x20009934] = 0x200103d4
        0x2000991a:    1840        @.      ADDS     r0,r0,r1
        0x2000991c:    6940        @i      LDR      r0,[r0,#0x14]
        0x2000991e:    e004        ..      B        0x2000992a ; uart_isr + 118
        0x20009920:    2118        .!      MOVS     r1,#0x18
        0x20009922:    4341        AC      MULS     r1,r0,r1
        0x20009924:    4803        .H      LDR      r0,[pc,#12] ; [0x20009934] = 0x200103d4
        0x20009926:    1840        @.      ADDS     r0,r0,r1
        0x20009928:    6880        .h      LDR      r0,[r0,#8]
        0x2000992a:    2800        .(      CMP      r0,#0
        0x2000992c:    d000        ..      BEQ      0x20009930 ; uart_isr + 124
        0x2000992e:    4780        .G      BLX      r0
        0x20009930:    b002        ..      ADD      sp,sp,#8
        0x20009932:    bd80        ..      POP      {r7,pc}
    $d.33
    __arm_cp.14_1
        0x20009934:    200103d4    ...     DCD    536937428
    $t.6
    uart_parity_set
        0x20009938:    0080        ..      LSLS     r0,r0,#2
        0x2000993a:    4a21        !J      LDR      r2,[pc,#132] ; [0x200099c0] = 0x200099dc
        0x2000993c:    5810        .X      LDR      r0,[r2,r0]
        0x2000993e:    68c2        .h      LDR      r2,[r0,#0xc]
        0x20009940:    2900        .)      CMP      r1,#0
        0x20009942:    d003        ..      BEQ      0x2000994c ; uart_parity_set + 20
        0x20009944:    2902        .)      CMP      r1,#2
        0x20009946:    d106        ..      BNE      0x20009956 ; uart_parity_set + 30
        0x20009948:    2108        .!      MOVS     r1,#8
        0x2000994a:    e002        ..      B        0x20009952 ; uart_parity_set + 26
        0x2000994c:    2108        .!      MOVS     r1,#8
        0x2000994e:    430a        .C      ORRS     r2,r2,r1
        0x20009950:    2110        .!      MOVS     r1,#0x10
        0x20009952:    438a        .C      BICS     r2,r2,r1
        0x20009954:    e001        ..      B        0x2000995a ; uart_parity_set + 34
        0x20009956:    2118        .!      MOVS     r1,#0x18
        0x20009958:    430a        .C      ORRS     r2,r2,r1
        0x2000995a:    60c2        .`      STR      r2,[r0,#0xc]
        0x2000995c:    4770        pG      BX       lr
        0x2000995e:    46c0        .F      MOV      r8,r8
    uart_rx_fifo_clr
        0x20009960:    0080        ..      LSLS     r0,r0,#2
        0x20009962:    4917        .I      LDR      r1,[pc,#92] ; [0x200099c0] = 0x200099dc
        0x20009964:    5808        .X      LDR      r0,[r1,r0]
        0x20009966:    2188        .!      MOVS     r1,#0x88
        0x20009968:    5842        BX      LDR      r2,[r0,r1]
        0x2000996a:    2302        .#      MOVS     r3,#2
        0x2000996c:    4313        .C      ORRS     r3,r3,r2
        0x2000996e:    5043        CP      STR      r3,[r0,r1]
        0x20009970:    4770        pG      BX       lr
        0x20009972:    46c0        .F      MOV      r8,r8
    uart_send_byte
        0x20009974:    0080        ..      LSLS     r0,r0,#2
        0x20009976:    4a12        .J      LDR      r2,[pc,#72] ; [0x200099c0] = 0x200099dc
        0x20009978:    5810        .X      LDR      r0,[r2,r0]
        0x2000997a:    6fc2        .o      LDR      r2,[r0,#0x7c]
        0x2000997c:    0792        ..      LSLS     r2,r2,#30
        0x2000997e:    d5fc        ..      BPL      0x2000997a ; uart_send_byte + 6
        0x20009980:    6001        .`      STR      r1,[r0,#0]
        0x20009982:    4608        .F      MOV      r0,r1
        0x20009984:    4770        pG      BX       lr
        0x20009986:    46c0        .F      MOV      r8,r8
    uart_set_dma_mode
        0x20009988:    0080        ..      LSLS     r0,r0,#2
        0x2000998a:    4a0d        .J      LDR      r2,[pc,#52] ; [0x200099c0] = 0x200099dc
        0x2000998c:    5810        .X      LDR      r0,[r2,r0]
        0x2000998e:    2294        ."      MOVS     r2,#0x94
        0x20009990:    5081        .P      STR      r1,[r0,r2]
        0x20009992:    4770        pG      BX       lr
    uart_stop_bits_set
        0x20009994:    1e4a        J.      SUBS     r2,r1,#1
        0x20009996:    4191        .A      SBCS     r1,r1,r2
        0x20009998:    0089        ..      LSLS     r1,r1,#2
        0x2000999a:    0080        ..      LSLS     r0,r0,#2
        0x2000999c:    4a08        .J      LDR      r2,[pc,#32] ; [0x200099c0] = 0x200099dc
        0x2000999e:    5810        .X      LDR      r0,[r2,r0]
        0x200099a0:    68c2        .h      LDR      r2,[r0,#0xc]
        0x200099a2:    2304        .#      MOVS     r3,#4
        0x200099a4:    439a        .C      BICS     r2,r2,r3
        0x200099a6:    1851        Q.      ADDS     r1,r2,r1
        0x200099a8:    60c1        .`      STR      r1,[r0,#0xc]
        0x200099aa:    4770        pG      BX       lr
    uart_tx_fifo_clr
        0x200099ac:    0080        ..      LSLS     r0,r0,#2
        0x200099ae:    4904        .I      LDR      r1,[pc,#16] ; [0x200099c0] = 0x200099dc
        0x200099b0:    5808        .X      LDR      r0,[r1,r0]
        0x200099b2:    2188        .!      MOVS     r1,#0x88
        0x200099b4:    5842        BX      LDR      r2,[r0,r1]
        0x200099b6:    2304        .#      MOVS     r3,#4
        0x200099b8:    4313        .C      ORRS     r3,r3,r2
        0x200099ba:    5043        CP      STR      r3,[r0,r1]
        0x200099bc:    4770        pG      BX       lr
        0x200099be:    46c0        .F      MOV      r8,r8
    $d.37
    __arm_cp.16_0
        0x200099c0:    200099dc    ...     DCD    536910300
    $t.2
    ulp_mem_get_addr
        0x200099c4:    0080        ..      LSLS     r0,r0,#2
        0x200099c6:    4902        .I      LDR      r1,[pc,#8] ; [0x200099d0] = 0x200102a0
        0x200099c8:    6809        .h      LDR      r1,[r1,#0]
        0x200099ca:    5808        .X      LDR      r0,[r1,r0]
        0x200099cc:    4770        pG      BX       lr
        0x200099ce:    46c0        .F      MOV      r8,r8
    $d.3
    __arm_cp.1_0
        0x200099d0:    200102a0    ...     DCD    536937120
    m_xtal_freq
        0x200099d4:    01e84800    .H..    DCD    32000000
        0x200099d8:    018cba80    ....    DCD    26000000
    m_uart_hwd
        0x200099dc:    40006000    .`.@    DCD    1073766400
        0x200099e0:    40007000    .p.@    DCD    1073770496
        0x200099e4:    40008000    ...@    DCD    1073774592
    Region$$Table$$Base
        0x200099e8:    20009a28    (..     DCD    536910376
        0x200099ec:    20010000    ...     DCD    536936448
        0x200099f0:    00000260    `...    DCD    608
        0x200099f4:    20008104    ...     DCD    536903940
        0x200099f8:    20009c88    ...     DCD    536910984
        0x200099fc:    20010260    `..     DCD    536937056
        0x20009a00:    00000048    H...    DCD    72
        0x20009a04:    20008104    ...     DCD    536903940
        0x20009a08:    20009ce0    ...     DCD    536911072
        0x20009a0c:    20020000    ...     DCD    537001984
        0x20009a10:    00000918    ....    DCD    2328
        0x20009a14:    200085e8    ...     DCD    536905192
        0x20009a18:    20009cd0    ...     DCD    536911056
        0x20009a1c:    200102a8    ...     DCD    536937128
        0x20009a20:    00000478    x...    DCD    1144
        0x20009a24:    20008120     ..     DCD    536903968
    Region$$Table$$Limit

** Section #2 'RET_RAM_ADDR_TBL' (SHT_NOBITS) [SHF_ALLOC + SHF_WRITE]
    Size   : 128 bytes
    Address: 0x20004000


** Section #3 'RET_SYS_MEM' (SHT_NOBITS) [SHF_ALLOC + SHF_WRITE]
    Size   : 1920 bytes
    Address: 0x20004080


** Section #4 'RET_DSP_MEM' (SHT_NOBITS) [SHF_ALLOC + SHF_WRITE]
    Size   : 14336 bytes
    Address: 0x20004800


** Section #5 'RAM2_NORET' (SHT_PROGBITS) [SHF_ALLOC + SHF_EXECINSTR]
    Size   : 608 bytes (alignment 8)
    Address: 0x20010000

    $t.0
    critical_section_start
        0x20010000:    4806        .H      LDR      r0,[pc,#24] ; [0x2001001c] = 0x200102fc
        0x20010002:    6801        .h      LDR      r1,[r0,#0]
        0x20010004:    2900        .)      CMP      r1,#0
        0x20010006:    d105        ..      BNE      0x20010014 ; critical_section_start + 20
        0x20010008:    f3ef8110    ....    MRS      r1,PRIMASK
        0x2001000c:    b672        r.      CPSID    i
        0x2001000e:    4a04        .J      LDR      r2,[pc,#16] ; [0x20010020] = 0x20010300
        0x20010010:    6011        .`      STR      r1,[r2,#0]
        0x20010012:    6801        .h      LDR      r1,[r0,#0]
        0x20010014:    1c49        I.      ADDS     r1,r1,#1
        0x20010016:    6001        .`      STR      r1,[r0,#0]
        0x20010018:    4770        pG      BX       lr
        0x2001001a:    46c0        .F      MOV      r8,r8
    $d.1
    __arm_cp.0_0
        0x2001001c:    200102fc    ...     DCD    536937212
    __arm_cp.0_1
        0x20010020:    20010300    ...     DCD    536937216
    $t.2
    critical_section_end
        0x20010024:    4805        .H      LDR      r0,[pc,#20] ; [0x2001003c] = 0x200102fc
        0x20010026:    6801        .h      LDR      r1,[r0,#0]
        0x20010028:    1e49        I.      SUBS     r1,r1,#1
        0x2001002a:    6001        .`      STR      r1,[r0,#0]
        0x2001002c:    d000        ..      BEQ      0x20010030 ; critical_section_end + 12
        0x2001002e:    4770        pG      BX       lr
        0x20010030:    4803        .H      LDR      r0,[pc,#12] ; [0x20010040] = 0x20010300
        0x20010032:    6800        .h      LDR      r0,[r0,#0]
        0x20010034:    f3808810    ....    MSR      PRIMASK,r0
        0x20010038:    4770        pG      BX       lr
        0x2001003a:    46c0        .F      MOV      r8,r8
    $d.3
    __arm_cp.1_0
        0x2001003c:    200102fc    ...     DCD    536937212
    __arm_cp.1_1
        0x20010040:    20010300    ...     DCD    536937216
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
        0x20010056:    4836        6H      LDR      r0,[pc,#216] ; [0x20010130] = 0x200103c2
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
        0x20010074:    4930        0I      LDR      r1,[pc,#192] ; [0x20010138] = 0x20010390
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
        0x2001008e:    4a27        'J      LDR      r2,[pc,#156] ; [0x2001012c] = 0x20010378
        0x20010090:    1851        Q.      ADDS     r1,r2,r1
        0x20010092:    6849        Ih      LDR      r1,[r1,#4]
        0x20010094:    2900        .)      CMP      r1,#0
        0x20010096:    d008        ..      BEQ      0x200100aa ; i2c_host_int_isr + 102
        0x20010098:    4a25        %J      LDR      r2,[pc,#148] ; [0x20010130] = 0x200103c2
        0x2001009a:    7812        .x      LDRB     r2,[r2,#0]
        0x2001009c:    2a01        .*      CMP      r2,#1
        0x2001009e:    d000        ..      BEQ      0x200100a2 ; i2c_host_int_isr + 94
        0x200100a0:    2001        .       MOVS     r0,#1
        0x200100a2:    2a03        .*      CMP      r2,#3
        0x200100a4:    d100        ..      BNE      0x200100a8 ; i2c_host_int_isr + 100
        0x200100a6:    4610        .F      MOV      r0,r2
        0x200100a8:    4788        .G      BLX      r1
        0x200100aa:    4822        "H      LDR      r0,[pc,#136] ; [0x20010134] = 0x200103c0
        0x200100ac:    2100        .!      MOVS     r1,#0
        0x200100ae:    5501        .U      STRB     r1,[r0,r4]
        0x200100b0:    bdb0        ..      POP      {r4,r5,r7,pc}
        0x200100b2:    4920         I      LDR      r1,[pc,#128] ; [0x20010134] = 0x200103c0
        0x200100b4:    5d0b        .]      LDRB     r3,[r1,r4]
        0x200100b6:    2118        .!      MOVS     r1,#0x18
        0x200100b8:    4361        aC      MULS     r1,r4,r1
        0x200100ba:    4c1f        .L      LDR      r4,[pc,#124] ; [0x20010138] = 0x20010390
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
        0x200100e2:    4d14        .M      LDR      r5,[pc,#80] ; [0x20010134] = 0x200103c0
        0x200100e4:    5d28        (]      LDRB     r0,[r5,r4]
        0x200100e6:    2801        .(      CMP      r0,#1
        0x200100e8:    d012        ..      BEQ      0x20010110 ; i2c_host_int_isr + 204
        0x200100ea:    2802        .(      CMP      r0,#2
        0x200100ec:    d118        ..      BNE      0x20010120 ; i2c_host_int_isr + 220
        0x200100ee:    200c        .       MOVS     r0,#0xc
        0x200100f0:    4360        `C      MULS     r0,r4,r0
        0x200100f2:    490e        .I      LDR      r1,[pc,#56] ; [0x2001012c] = 0x20010378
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
        0x20010114:    4a05        .J      LDR      r2,[pc,#20] ; [0x2001012c] = 0x20010378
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
        0x2001012c:    20010378    x..     DCD    536937336
    __arm_cp.6_2
        0x20010130:    200103c2    ...     DCD    536937410
    __arm_cp.6_3
        0x20010134:    200103c0    ...     DCD    536937408
    __arm_cp.6_4
        0x20010138:    20010390    ...     DCD    536937360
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
        0x2001014e:    481f        .H      LDR      r0,[pc,#124] ; [0x200101cc] = 0x200103c0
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
        0x200101a6:    4a0a        .J      LDR      r2,[pc,#40] ; [0x200101d0] = 0x20010378
        0x200101a8:    5812        .X      LDR      r2,[r2,r0]
        0x200101aa:    2a00        .*      CMP      r2,#0
        0x200101ac:    d001        ..      BEQ      0x200101b2 ; i2c_slave_int_isr + 114
        0x200101ae:    0e08        ..      LSRS     r0,r1,#24
        0x200101b0:    4790        .G      BLX      r2
        0x200101b2:    2018        .       MOVS     r0,#0x18
        0x200101b4:    4360        `C      MULS     r0,r4,r0
        0x200101b6:    4907        .I      LDR      r1,[pc,#28] ; [0x200101d4] = 0x20010390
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
        0x200101cc:    200103c0    ...     DCD    536937408
    __arm_cp.21_2
        0x200101d0:    20010378    x..     DCD    536937336
    __arm_cp.21_3
        0x200101d4:    20010390    ...     DCD    536937360
    $t.44
    i2c_buf_send_byte
        0x200101d8:    b5b0        ..      PUSH     {r4,r5,r7,lr}
        0x200101da:    2118        .!      MOVS     r1,#0x18
        0x200101dc:    4341        AC      MULS     r1,r0,r1
        0x200101de:    4a10        .J      LDR      r2,[pc,#64] ; [0x20010220] = 0x20010390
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
        0x20010212:    4806        .H      LDR      r0,[pc,#24] ; [0x2001022c] = 0x20010378
        0x20010214:    1840        @.      ADDS     r0,r0,r1
        0x20010216:    6880        .h      LDR      r0,[r0,#8]
        0x20010218:    2800        .(      CMP      r0,#0
        0x2001021a:    d000        ..      BEQ      0x2001021e ; i2c_buf_send_byte + 70
        0x2001021c:    4780        .G      BLX      r0
        0x2001021e:    bdb0        ..      POP      {r4,r5,r7,pc}
    $d.45
    __arm_cp.22_0
        0x20010220:    20010390    ...     DCD    536937360
    __arm_cp.22_1
        0x20010224:    ff000004    ....    DCD    4278190084
    __arm_cp.22_2
        0x20010228:    40009000    ...@    DCD    1073778688
    __arm_cp.22_3
        0x2001022c:    20010378    x..     DCD    536937336
    $t.46
    i2c_isr
        0x20010230:    b580        ..      PUSH     {r7,lr}
        0x20010232:    4806        .H      LDR      r0,[pc,#24] ; [0x2001024c] = 0x4000900c
        0x20010234:    6801        .h      LDR      r1,[r0,#0]
        0x20010236:    0708        ..      LSLS     r0,r1,#28
        0x20010238:    d006        ..      BEQ      0x20010248 ; i2c_isr + 24
        0x2001023a:    4805        .H      LDR      r0,[pc,#20] ; [0x20010250] = 0x20010390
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
        0x20010250:    20010390    ...     DCD    536937360
    m_i2c_isr
        0x20010254:    20010141    A..     DCD    536936769
        0x20010258:    2001013d    =..     DCD    536936765
        0x2001025c:    20010045    E..     DCD    536936517

** Section #6 'RAM2_NORET' (SHT_PROGBITS) [SHF_ALLOC + SHF_WRITE]
    Size   : 72 bytes (alignment 4)
    Address: 0x20010260


** Section #7 'RAM2_NORET' (SHT_NOBITS) [SHF_ALLOC + SHF_WRITE]
    Size   : 1144 bytes (alignment 8)
    Address: 0x200102a8


** Section #8 'ARM_LIB_HEAP' (SHT_NOBITS) [SHF_ALLOC + SHF_WRITE]
    Size   : 512 bytes
    Address: 0x20010720


** Section #9 'ARM_LIB_STACK' (SHT_NOBITS) [SHF_ALLOC + SHF_WRITE]
    Size   : 512 bytes
    Address: 0x2001fe00


** Section #10 'RAM3_NORET' (SHT_PROGBITS) [SHF_ALLOC + SHF_WRITE]
    Size   : 20 bytes (alignment 32)
    Address: 0x20020000


** Section #11 '.debug_abbrev' (SHT_PROGBITS)
    Size   : 12034 bytes


** Section #12 '.debug_frame' (SHT_PROGBITS)
    Size   : 10112 bytes


** Section #13 '.debug_info' (SHT_PROGBITS)
    Size   : 68676 bytes


** Section #14 '.debug_line' (SHT_PROGBITS)
    Size   : 34436 bytes


** Section #15 '.debug_loc' (SHT_PROGBITS)
    Size   : 28292 bytes


** Section #16 '.debug_str' (SHT_PROGBITS)
    Size   : 60088 bytes


** Section #17 '.debug_ranges' (SHT_PROGBITS)
    Size   : 4520 bytes


** Section #18 '.symtab' (SHT_SYMTAB)
    Size   : 12544 bytes (alignment 4)
    String table #19 '.strtab'
    Last local symbol no. 560


** Section #19 '.strtab' (SHT_STRTAB)
    Size   : 9248 bytes


** Section #20 '.note' (SHT_NOTE)
    Size   : 56 bytes (alignment 4)


** Section #21 '.comment' (SHT_PROGBITS)
    Size   : 1848 bytes


** Section #22 '.shstrtab' (SHT_STRTAB)
    Size   : 240 bytes


