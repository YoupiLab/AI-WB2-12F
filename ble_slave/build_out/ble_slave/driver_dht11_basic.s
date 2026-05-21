	.file	"driver_dht11_basic.c"
	.option nopic
	.attribute arch, "rv32i2p0_m2p0_f2p0_c2p0"
	.attribute unaligned_access, 0
	.attribute stack_align, 16
	.text
.Ltext0:
	.cfi_sections	.debug_frame
	.section	.rodata.dht11_basic_init.str1.4,"aMS",@progbits,1
	.align	2
.LC0:
	.string	"dht11: init failed.\n"
	.section	.text.dht11_basic_init,"ax",@progbits
	.align	1
	.globl	dht11_basic_init
	.type	dht11_basic_init, @function
dht11_basic_init:
.LFB4:
	.file 1 "C:/msys64/home/ridb4/Ai-Thinker-WB2/applications/wifi/ble_slave/ble_slave/driver_dht11_basic.c"
	.loc 1 50 1
	.cfi_startproc
	.loc 1 51 5
	.loc 1 54 5
	.loc 1 50 1 is_stmt 0
	addi	sp,sp,-16
	.cfi_def_cfa_offset 16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	s2,0(sp)
	sw	ra,12(sp)
	.cfi_offset 8, -8
	.cfi_offset 9, -12
	.cfi_offset 18, -16
	.cfi_offset 1, -4
	addi	s0,sp,16
	.cfi_def_cfa 8, 0
	.loc 1 54 5
	lui	s2,%hi(.LANCHOR0)
	.loc 1 50 1
	.loc 1 54 5
	li	a2,40
	li	a1,0
	addi	a0,s2,%lo(.LANCHOR0)
	call	memset
.LVL0:
	.loc 1 55 5 is_stmt 1
	.loc 1 55 28 is_stmt 0
	lui	a5,%hi(dht11_interface_init)
	.loc 1 54 5
	addi	s1,s2,%lo(.LANCHOR0)
	.loc 1 55 28
	addi	a5,a5,%lo(dht11_interface_init)
	sw	a5,0(s1)
	.loc 1 56 5 is_stmt 1
	.loc 1 56 30 is_stmt 0
	lui	a5,%hi(dht11_interface_deinit)
	addi	a5,a5,%lo(dht11_interface_deinit)
	sw	a5,12(s1)
	.loc 1 57 5 is_stmt 1
	.loc 1 57 28 is_stmt 0
	lui	a5,%hi(dht11_interface_read)
	addi	a5,a5,%lo(dht11_interface_read)
	sw	a5,4(s1)
	.loc 1 58 5 is_stmt 1
	.loc 1 58 29 is_stmt 0
	lui	a5,%hi(dht11_interface_write)
	addi	a5,a5,%lo(dht11_interface_write)
	sw	a5,8(s1)
	.loc 1 59 5 is_stmt 1
	.loc 1 59 28 is_stmt 0
	lui	a5,%hi(dht11_interface_delay_ms)
	addi	a5,a5,%lo(dht11_interface_delay_ms)
	sw	a5,16(s1)
	.loc 1 60 5 is_stmt 1
	.loc 1 60 28 is_stmt 0
	lui	a5,%hi(dht11_interface_delay_us)
	addi	a5,a5,%lo(dht11_interface_delay_us)
	sw	a5,20(s1)
	.loc 1 61 5 is_stmt 1
	.loc 1 61 30 is_stmt 0
	lui	a5,%hi(dht11_interface_enable_irq)
	addi	a5,a5,%lo(dht11_interface_enable_irq)
	sw	a5,24(s1)
	.loc 1 62 5 is_stmt 1
	.loc 1 62 31 is_stmt 0
	lui	a5,%hi(dht11_interface_disable_irq)
	addi	a5,a5,%lo(dht11_interface_disable_irq)
	sw	a5,28(s1)
	.loc 1 63 5 is_stmt 1
	.loc 1 63 31 is_stmt 0
	lui	a5,%hi(dht11_interface_debug_print)
	addi	a5,a5,%lo(dht11_interface_debug_print)
	.loc 1 66 11
	addi	a0,s2,%lo(.LANCHOR0)
	.loc 1 63 31
	sw	a5,32(s1)
	.loc 1 66 5 is_stmt 1
	.loc 1 66 11 is_stmt 0
	call	dht11_init
.LVL1:
	.loc 1 67 5 is_stmt 1
	.loc 1 67 8 is_stmt 0
	beq	a0,zero,.L2
	.loc 1 69 9 is_stmt 1
	lui	a0,%hi(.LC0)
.LVL2:
	addi	a0,a0,%lo(.LC0)
	call	dht11_interface_debug_print
.LVL3:
	.loc 1 71 9
	.loc 1 71 16 is_stmt 0
	li	a0,1
.L2:
	.loc 1 75 1
	lw	ra,12(sp)
	.cfi_restore 1
	lw	s0,8(sp)
	.cfi_restore 8
	.cfi_def_cfa 2, 16
	lw	s1,4(sp)
	.cfi_restore 9
	lw	s2,0(sp)
	.cfi_restore 18
	addi	sp,sp,16
	.cfi_def_cfa_offset 0
	jr	ra
	.cfi_endproc
.LFE4:
	.size	dht11_basic_init, .-dht11_basic_init
	.section	.text.dht11_basic_read,"ax",@progbits
	.align	1
	.globl	dht11_basic_read
	.type	dht11_basic_read, @function
dht11_basic_read:
.LFB5:
	.loc 1 87 1 is_stmt 1
	.cfi_startproc
.LVL4:
	.loc 1 88 5
	.loc 1 89 5
	.loc 1 92 5
	.loc 1 87 1 is_stmt 0
	addi	sp,sp,-32
	.cfi_def_cfa_offset 32
	sw	s0,24(sp)
	sw	ra,28(sp)
	.cfi_offset 8, -8
	.cfi_offset 1, -4
	addi	s0,sp,32
	.cfi_def_cfa 8, 0
	mv	a2,a0
	.loc 1 92 9
	lui	a0,%hi(.LANCHOR0)
.LVL5:
	.loc 1 87 1
	.loc 1 87 1
	mv	a4,a1
	.loc 1 92 9
	addi	a3,s0,-18
	addi	a1,s0,-20
.LVL6:
	addi	a0,a0,%lo(.LANCHOR0)
	call	dht11_read_temperature_humidity
.LVL7:
	.loc 1 101 1
	lw	ra,28(sp)
	.cfi_restore 1
	lw	s0,24(sp)
	.cfi_restore 8
	.cfi_def_cfa 2, 32
	snez	a0,a0
	addi	sp,sp,32
	.cfi_def_cfa_offset 0
	jr	ra
	.cfi_endproc
.LFE5:
	.size	dht11_basic_read, .-dht11_basic_read
	.section	.text.dht11_basic_deinit,"ax",@progbits
	.align	1
	.globl	dht11_basic_deinit
	.type	dht11_basic_deinit, @function
dht11_basic_deinit:
.LFB6:
	.loc 1 111 1 is_stmt 1
	.cfi_startproc
	.loc 1 113 5
	.loc 1 111 1 is_stmt 0
	addi	sp,sp,-16
	.cfi_def_cfa_offset 16
	sw	s0,8(sp)
	sw	ra,12(sp)
	.cfi_offset 8, -8
	.cfi_offset 1, -4
	addi	s0,sp,16
	.cfi_def_cfa 8, 0
	.loc 1 113 9
	lui	a0,%hi(.LANCHOR0)
	.loc 1 111 1
	.loc 1 113 9
	addi	a0,a0,%lo(.LANCHOR0)
	call	dht11_deinit
.LVL8:
	.loc 1 121 1
	lw	ra,12(sp)
	.cfi_restore 1
	lw	s0,8(sp)
	.cfi_restore 8
	.cfi_def_cfa 2, 16
	snez	a0,a0
	addi	sp,sp,16
	.cfi_def_cfa_offset 0
	jr	ra
	.cfi_endproc
.LFE6:
	.size	dht11_basic_deinit, .-dht11_basic_deinit
	.section	.bss.gs_handle,"aw",@nobits
	.align	2
	.set	.LANCHOR0,. + 0
	.type	gs_handle, @object
	.size	gs_handle, 40
gs_handle:
	.zero	40
	.text
.Letext0:
	.file 2 "c:\\msys64\\home\\ridb4\\ai-thinker-wb2\\toolchain\\riscv\\msys\\riscv64-unknown-elf\\include\\machine\\_default_types.h"
	.file 3 "c:\\msys64\\home\\ridb4\\ai-thinker-wb2\\toolchain\\riscv\\msys\\riscv64-unknown-elf\\include\\sys\\_stdint.h"
	.file 4 "C:/msys64/home/ridb4/Ai-Thinker-WB2/applications/wifi/ble_slave/ble_slave/driver_dht11.h"
	.file 5 "c:\\msys64\\home\\ridb4\\ai-thinker-wb2\\toolchain\\riscv\\msys\\riscv64-unknown-elf\\include\\string.h"
	.file 6 "C:/msys64/home/ridb4/Ai-Thinker-WB2/applications/wifi/ble_slave/ble_slave/driver_dht11_interface.h"
	.section	.debug_info,"",@progbits
.Ldebug_info0:
	.4byte	0x34b
	.2byte	0x4
	.4byte	.Ldebug_abbrev0
	.byte	0x4
	.byte	0x1
	.4byte	.LASF41
	.byte	0xc
	.4byte	.LASF42
	.4byte	.LASF43
	.4byte	.Ldebug_ranges0+0
	.4byte	0
	.4byte	.Ldebug_line0
	.byte	0x2
	.byte	0x1
	.byte	0x6
	.4byte	.LASF0
	.byte	0x3
	.4byte	.LASF3
	.byte	0x2
	.byte	0x2b
	.byte	0x17
	.4byte	0x38
	.byte	0x2
	.byte	0x1
	.byte	0x8
	.4byte	.LASF1
	.byte	0x2
	.byte	0x2
	.byte	0x5
	.4byte	.LASF2
	.byte	0x3
	.4byte	.LASF4
	.byte	0x2
	.byte	0x39
	.byte	0x1c
	.4byte	0x52
	.byte	0x2
	.byte	0x2
	.byte	0x7
	.4byte	.LASF5
	.byte	0x2
	.byte	0x4
	.byte	0x5
	.4byte	.LASF6
	.byte	0x3
	.4byte	.LASF7
	.byte	0x2
	.byte	0x4f
	.byte	0x1b
	.4byte	0x6c
	.byte	0x2
	.byte	0x4
	.byte	0x7
	.4byte	.LASF8
	.byte	0x2
	.byte	0x8
	.byte	0x5
	.4byte	.LASF9
	.byte	0x2
	.byte	0x8
	.byte	0x7
	.4byte	.LASF10
	.byte	0x4
	.byte	0x4
	.byte	0x5
	.string	"int"
	.byte	0x2
	.byte	0x4
	.byte	0x7
	.4byte	.LASF11
	.byte	0x5
	.byte	0x4
	.4byte	0x95
	.byte	0x6
	.byte	0x2
	.byte	0x1
	.byte	0x8
	.4byte	.LASF12
	.byte	0x7
	.4byte	0x96
	.byte	0x5
	.byte	0x4
	.4byte	0x9d
	.byte	0x7
	.4byte	0xa2
	.byte	0x3
	.4byte	.LASF13
	.byte	0x3
	.byte	0x18
	.byte	0x13
	.4byte	0x2c
	.byte	0x3
	.4byte	.LASF14
	.byte	0x3
	.byte	0x24
	.byte	0x14
	.4byte	0x46
	.byte	0x3
	.4byte	.LASF15
	.byte	0x3
	.byte	0x30
	.byte	0x14
	.4byte	0x60
	.byte	0x8
	.4byte	.LASF44
	.byte	0x28
	.byte	0x4
	.byte	0x3f
	.byte	0x10
	.4byte	0x161
	.byte	0x9
	.4byte	.LASF16
	.byte	0x4
	.byte	0x41
	.byte	0xf
	.4byte	0x166
	.byte	0
	.byte	0x9
	.4byte	.LASF17
	.byte	0x4
	.byte	0x42
	.byte	0xf
	.4byte	0x181
	.byte	0x4
	.byte	0x9
	.4byte	.LASF18
	.byte	0x4
	.byte	0x43
	.byte	0xf
	.4byte	0x196
	.byte	0x8
	.byte	0x9
	.4byte	.LASF19
	.byte	0x4
	.byte	0x44
	.byte	0xf
	.4byte	0x166
	.byte	0xc
	.byte	0x9
	.4byte	.LASF20
	.byte	0x4
	.byte	0x45
	.byte	0xc
	.4byte	0x1a7
	.byte	0x10
	.byte	0x9
	.4byte	.LASF21
	.byte	0x4
	.byte	0x46
	.byte	0xc
	.4byte	0x1a7
	.byte	0x14
	.byte	0x9
	.4byte	.LASF22
	.byte	0x4
	.byte	0x47
	.byte	0xc
	.4byte	0x8f
	.byte	0x18
	.byte	0x9
	.4byte	.LASF23
	.byte	0x4
	.byte	0x48
	.byte	0xc
	.4byte	0x8f
	.byte	0x1c
	.byte	0x9
	.4byte	.LASF24
	.byte	0x4
	.byte	0x49
	.byte	0xc
	.4byte	0x1b9
	.byte	0x20
	.byte	0x9
	.4byte	.LASF25
	.byte	0x4
	.byte	0x4a
	.byte	0xd
	.4byte	0xad
	.byte	0x24
	.byte	0
	.byte	0xa
	.4byte	0xad
	.byte	0x5
	.byte	0x4
	.4byte	0x161
	.byte	0xb
	.4byte	0xad
	.4byte	0x17b
	.byte	0xc
	.4byte	0x17b
	.byte	0
	.byte	0x5
	.byte	0x4
	.4byte	0xad
	.byte	0x5
	.byte	0x4
	.4byte	0x16c
	.byte	0xb
	.4byte	0xad
	.4byte	0x196
	.byte	0xc
	.4byte	0xad
	.byte	0
	.byte	0x5
	.byte	0x4
	.4byte	0x187
	.byte	0xd
	.4byte	0x1a7
	.byte	0xc
	.4byte	0xc5
	.byte	0
	.byte	0x5
	.byte	0x4
	.4byte	0x19c
	.byte	0xd
	.4byte	0x1b9
	.byte	0xc
	.4byte	0xa8
	.byte	0xe
	.byte	0
	.byte	0x5
	.byte	0x4
	.4byte	0x1ad
	.byte	0x3
	.4byte	.LASF26
	.byte	0x4
	.byte	0x4b
	.byte	0x3
	.4byte	0xd1
	.byte	0x2
	.byte	0x4
	.byte	0x4
	.4byte	.LASF27
	.byte	0xf
	.4byte	.LASF32
	.byte	0x1
	.byte	0x28
	.byte	0x17
	.4byte	0x1bf
	.byte	0x5
	.byte	0x3
	.4byte	gs_handle
	.byte	0x10
	.4byte	.LASF28
	.byte	0x1
	.byte	0x6e
	.byte	0x9
	.4byte	0xad
	.4byte	.LFB6
	.4byte	.LFE6-.LFB6
	.byte	0x1
	.byte	0x9c
	.4byte	0x212
	.byte	0x11
	.4byte	.LVL8
	.4byte	0x312
	.byte	0x12
	.byte	0x1
	.byte	0x5a
	.byte	0x5
	.byte	0x3
	.4byte	.LANCHOR0
	.byte	0
	.byte	0
	.byte	0x10
	.4byte	.LASF29
	.byte	0x1
	.byte	0x56
	.byte	0x9
	.4byte	0xad
	.4byte	.LFB5
	.4byte	.LFE5-.LFB5
	.byte	0x1
	.byte	0x9c
	.4byte	0x298
	.byte	0x13
	.4byte	.LASF30
	.byte	0x1
	.byte	0x56
	.byte	0x21
	.4byte	0x298
	.4byte	.LLST1
	.byte	0x13
	.4byte	.LASF31
	.byte	0x1
	.byte	0x56
	.byte	0x37
	.4byte	0x17b
	.4byte	.LLST2
	.byte	0xf
	.4byte	.LASF33
	.byte	0x1
	.byte	0x58
	.byte	0xe
	.4byte	0xb9
	.byte	0x2
	.byte	0x91
	.byte	0x6c
	.byte	0xf
	.4byte	.LASF34
	.byte	0x1
	.byte	0x59
	.byte	0xe
	.4byte	0xb9
	.byte	0x2
	.byte	0x91
	.byte	0x6e
	.byte	0x11
	.4byte	.LVL7
	.4byte	0x31e
	.byte	0x12
	.byte	0x1
	.byte	0x5a
	.byte	0x5
	.byte	0x3
	.4byte	.LANCHOR0
	.byte	0x12
	.byte	0x1
	.byte	0x5b
	.byte	0x2
	.byte	0x78
	.byte	0x6c
	.byte	0x12
	.byte	0x1
	.byte	0x5c
	.byte	0x3
	.byte	0xf3
	.byte	0x1
	.byte	0x5a
	.byte	0x12
	.byte	0x1
	.byte	0x5d
	.byte	0x2
	.byte	0x78
	.byte	0x6e
	.byte	0x12
	.byte	0x1
	.byte	0x5e
	.byte	0x3
	.byte	0xf3
	.byte	0x1
	.byte	0x5b
	.byte	0
	.byte	0
	.byte	0x5
	.byte	0x4
	.4byte	0x1cb
	.byte	0x10
	.4byte	.LASF35
	.byte	0x1
	.byte	0x31
	.byte	0x9
	.4byte	0xad
	.4byte	.LFB4
	.4byte	.LFE4-.LFB4
	.byte	0x1
	.byte	0x9c
	.4byte	0x312
	.byte	0x14
	.string	"res"
	.byte	0x1
	.byte	0x33
	.byte	0xd
	.4byte	0xad
	.4byte	.LLST0
	.byte	0x15
	.4byte	.LVL0
	.4byte	0x32a
	.4byte	0x2ea
	.byte	0x12
	.byte	0x1
	.byte	0x5a
	.byte	0x5
	.byte	0x3
	.4byte	.LANCHOR0
	.byte	0x12
	.byte	0x1
	.byte	0x5b
	.byte	0x1
	.byte	0x30
	.byte	0x12
	.byte	0x1
	.byte	0x5c
	.byte	0x2
	.byte	0x8
	.byte	0x28
	.byte	0
	.byte	0x15
	.4byte	.LVL1
	.4byte	0x336
	.4byte	0x2fe
	.byte	0x12
	.byte	0x1
	.byte	0x5a
	.byte	0x2
	.byte	0x79
	.byte	0
	.byte	0
	.byte	0x11
	.4byte	.LVL3
	.4byte	0x342
	.byte	0x12
	.byte	0x1
	.byte	0x5a
	.byte	0x5
	.byte	0x3
	.4byte	.LC0
	.byte	0
	.byte	0
	.byte	0x16
	.4byte	.LASF36
	.4byte	.LASF36
	.byte	0x4
	.byte	0xe4
	.byte	0x9
	.byte	0x16
	.4byte	.LASF37
	.4byte	.LASF37
	.byte	0x4
	.byte	0xf4
	.byte	0x9
	.byte	0x16
	.4byte	.LASF38
	.4byte	.LASF38
	.byte	0x5
	.byte	0x21
	.byte	0x8
	.byte	0x16
	.4byte	.LASF39
	.4byte	.LASF39
	.byte	0x4
	.byte	0xd8
	.byte	0x9
	.byte	0x16
	.4byte	.LASF40
	.4byte	.LASF40
	.byte	0x6
	.byte	0x7b
	.byte	0x6
	.byte	0
	.section	.debug_abbrev,"",@progbits
.Ldebug_abbrev0:
	.byte	0x1
	.byte	0x11
	.byte	0x1
	.byte	0x25
	.byte	0xe
	.byte	0x13
	.byte	0xb
	.byte	0x3
	.byte	0xe
	.byte	0x1b
	.byte	0xe
	.byte	0x55
	.byte	0x17
	.byte	0x11
	.byte	0x1
	.byte	0x10
	.byte	0x17
	.byte	0
	.byte	0
	.byte	0x2
	.byte	0x24
	.byte	0
	.byte	0xb
	.byte	0xb
	.byte	0x3e
	.byte	0xb
	.byte	0x3
	.byte	0xe
	.byte	0
	.byte	0
	.byte	0x3
	.byte	0x16
	.byte	0
	.byte	0x3
	.byte	0xe
	.byte	0x3a
	.byte	0xb
	.byte	0x3b
	.byte	0xb
	.byte	0x39
	.byte	0xb
	.byte	0x49
	.byte	0x13
	.byte	0
	.byte	0
	.byte	0x4
	.byte	0x24
	.byte	0
	.byte	0xb
	.byte	0xb
	.byte	0x3e
	.byte	0xb
	.byte	0x3
	.byte	0x8
	.byte	0
	.byte	0
	.byte	0x5
	.byte	0xf
	.byte	0
	.byte	0xb
	.byte	0xb
	.byte	0x49
	.byte	0x13
	.byte	0
	.byte	0
	.byte	0x6
	.byte	0x15
	.byte	0
	.byte	0x27
	.byte	0x19
	.byte	0
	.byte	0
	.byte	0x7
	.byte	0x26
	.byte	0
	.byte	0x49
	.byte	0x13
	.byte	0
	.byte	0
	.byte	0x8
	.byte	0x13
	.byte	0x1
	.byte	0x3
	.byte	0xe
	.byte	0xb
	.byte	0xb
	.byte	0x3a
	.byte	0xb
	.byte	0x3b
	.byte	0xb
	.byte	0x39
	.byte	0xb
	.byte	0x1
	.byte	0x13
	.byte	0
	.byte	0
	.byte	0x9
	.byte	0xd
	.byte	0
	.byte	0x3
	.byte	0xe
	.byte	0x3a
	.byte	0xb
	.byte	0x3b
	.byte	0xb
	.byte	0x39
	.byte	0xb
	.byte	0x49
	.byte	0x13
	.byte	0x38
	.byte	0xb
	.byte	0
	.byte	0
	.byte	0xa
	.byte	0x15
	.byte	0
	.byte	0x27
	.byte	0x19
	.byte	0x49
	.byte	0x13
	.byte	0
	.byte	0
	.byte	0xb
	.byte	0x15
	.byte	0x1
	.byte	0x27
	.byte	0x19
	.byte	0x49
	.byte	0x13
	.byte	0x1
	.byte	0x13
	.byte	0
	.byte	0
	.byte	0xc
	.byte	0x5
	.byte	0
	.byte	0x49
	.byte	0x13
	.byte	0
	.byte	0
	.byte	0xd
	.byte	0x15
	.byte	0x1
	.byte	0x27
	.byte	0x19
	.byte	0x1
	.byte	0x13
	.byte	0
	.byte	0
	.byte	0xe
	.byte	0x18
	.byte	0
	.byte	0
	.byte	0
	.byte	0xf
	.byte	0x34
	.byte	0
	.byte	0x3
	.byte	0xe
	.byte	0x3a
	.byte	0xb
	.byte	0x3b
	.byte	0xb
	.byte	0x39
	.byte	0xb
	.byte	0x49
	.byte	0x13
	.byte	0x2
	.byte	0x18
	.byte	0
	.byte	0
	.byte	0x10
	.byte	0x2e
	.byte	0x1
	.byte	0x3f
	.byte	0x19
	.byte	0x3
	.byte	0xe
	.byte	0x3a
	.byte	0xb
	.byte	0x3b
	.byte	0xb
	.byte	0x39
	.byte	0xb
	.byte	0x27
	.byte	0x19
	.byte	0x49
	.byte	0x13
	.byte	0x11
	.byte	0x1
	.byte	0x12
	.byte	0x6
	.byte	0x40
	.byte	0x18
	.byte	0x97,0x42
	.byte	0x19
	.byte	0x1
	.byte	0x13
	.byte	0
	.byte	0
	.byte	0x11
	.byte	0x89,0x82,0x1
	.byte	0x1
	.byte	0x11
	.byte	0x1
	.byte	0x31
	.byte	0x13
	.byte	0
	.byte	0
	.byte	0x12
	.byte	0x8a,0x82,0x1
	.byte	0
	.byte	0x2
	.byte	0x18
	.byte	0x91,0x42
	.byte	0x18
	.byte	0
	.byte	0
	.byte	0x13
	.byte	0x5
	.byte	0
	.byte	0x3
	.byte	0xe
	.byte	0x3a
	.byte	0xb
	.byte	0x3b
	.byte	0xb
	.byte	0x39
	.byte	0xb
	.byte	0x49
	.byte	0x13
	.byte	0x2
	.byte	0x17
	.byte	0
	.byte	0
	.byte	0x14
	.byte	0x34
	.byte	0
	.byte	0x3
	.byte	0x8
	.byte	0x3a
	.byte	0xb
	.byte	0x3b
	.byte	0xb
	.byte	0x39
	.byte	0xb
	.byte	0x49
	.byte	0x13
	.byte	0x2
	.byte	0x17
	.byte	0
	.byte	0
	.byte	0x15
	.byte	0x89,0x82,0x1
	.byte	0x1
	.byte	0x11
	.byte	0x1
	.byte	0x31
	.byte	0x13
	.byte	0x1
	.byte	0x13
	.byte	0
	.byte	0
	.byte	0x16
	.byte	0x2e
	.byte	0
	.byte	0x3f
	.byte	0x19
	.byte	0x3c
	.byte	0x19
	.byte	0x6e
	.byte	0xe
	.byte	0x3
	.byte	0xe
	.byte	0x3a
	.byte	0xb
	.byte	0x3b
	.byte	0xb
	.byte	0x39
	.byte	0xb
	.byte	0
	.byte	0
	.byte	0
	.section	.debug_loc,"",@progbits
.Ldebug_loc0:
.LLST1:
	.4byte	.LVL4
	.4byte	.LVL5
	.2byte	0x1
	.byte	0x5a
	.4byte	.LVL5
	.4byte	.LVL7-1
	.2byte	0x1
	.byte	0x5c
	.4byte	.LVL7-1
	.4byte	.LFE5
	.2byte	0x4
	.byte	0xf3
	.byte	0x1
	.byte	0x5a
	.byte	0x9f
	.4byte	0
	.4byte	0
.LLST2:
	.4byte	.LVL4
	.4byte	.LVL6
	.2byte	0x1
	.byte	0x5b
	.4byte	.LVL6
	.4byte	.LVL7-1
	.2byte	0x1
	.byte	0x5e
	.4byte	.LVL7-1
	.4byte	.LFE5
	.2byte	0x4
	.byte	0xf3
	.byte	0x1
	.byte	0x5b
	.byte	0x9f
	.4byte	0
	.4byte	0
.LLST0:
	.4byte	.LVL1
	.4byte	.LVL2
	.2byte	0x1
	.byte	0x5a
	.4byte	0
	.4byte	0
	.section	.debug_aranges,"",@progbits
	.4byte	0x2c
	.2byte	0x2
	.4byte	.Ldebug_info0
	.byte	0x4
	.byte	0
	.2byte	0
	.2byte	0
	.4byte	.LFB4
	.4byte	.LFE4-.LFB4
	.4byte	.LFB5
	.4byte	.LFE5-.LFB5
	.4byte	.LFB6
	.4byte	.LFE6-.LFB6
	.4byte	0
	.4byte	0
	.section	.debug_ranges,"",@progbits
.Ldebug_ranges0:
	.4byte	.LFB4
	.4byte	.LFE4
	.4byte	.LFB5
	.4byte	.LFE5
	.4byte	.LFB6
	.4byte	.LFE6
	.4byte	0
	.4byte	0
	.section	.debug_line,"",@progbits
.Ldebug_line0:
	.section	.debug_str,"MS",@progbits,1
.LASF17:
	.string	"bus_read"
.LASF3:
	.string	"__uint8_t"
.LASF37:
	.string	"dht11_read_temperature_humidity"
.LASF31:
	.string	"humidity"
.LASF34:
	.string	"humidity_raw"
.LASF41:
	.string	"GNU C99 10.2.0 -march=rv32imfc -mabi=ilp32f -march=rv32imfc -gdwarf -Os -std=gnu99 -ffunction-sections -fdata-sections -fstrict-volatile-bitfields -fcommon -ffreestanding -fno-strict-aliasing -fno-omit-frame-pointer"
.LASF27:
	.string	"float"
.LASF42:
	.string	"C:/msys64/home/ridb4/Ai-Thinker-WB2/applications/wifi/ble_slave/ble_slave/driver_dht11_basic.c"
.LASF33:
	.string	"temperature_raw"
.LASF13:
	.string	"uint8_t"
.LASF24:
	.string	"debug_print"
.LASF43:
	.string	"C:\\\\msys64\\\\home\\\\ridb4\\\\Ai-Thinker-WB2\\\\applications\\\\wifi\\\\ble_slave\\\\build_out\\\\ble_slave"
.LASF30:
	.string	"temperature"
.LASF28:
	.string	"dht11_basic_deinit"
.LASF1:
	.string	"unsigned char"
.LASF20:
	.string	"delay_ms"
.LASF35:
	.string	"dht11_basic_init"
.LASF44:
	.string	"dht11_handle_s"
.LASF8:
	.string	"long unsigned int"
.LASF5:
	.string	"short unsigned int"
.LASF26:
	.string	"dht11_handle_t"
.LASF25:
	.string	"inited"
.LASF38:
	.string	"memset"
.LASF4:
	.string	"__uint16_t"
.LASF18:
	.string	"bus_write"
.LASF7:
	.string	"__uint32_t"
.LASF36:
	.string	"dht11_deinit"
.LASF40:
	.string	"dht11_interface_debug_print"
.LASF11:
	.string	"unsigned int"
.LASF10:
	.string	"long long unsigned int"
.LASF16:
	.string	"bus_init"
.LASF32:
	.string	"gs_handle"
.LASF9:
	.string	"long long int"
.LASF22:
	.string	"enable_irq"
.LASF12:
	.string	"char"
.LASF19:
	.string	"bus_deinit"
.LASF29:
	.string	"dht11_basic_read"
.LASF39:
	.string	"dht11_init"
.LASF2:
	.string	"short int"
.LASF14:
	.string	"uint16_t"
.LASF15:
	.string	"uint32_t"
.LASF6:
	.string	"long int"
.LASF0:
	.string	"signed char"
.LASF23:
	.string	"disable_irq"
.LASF21:
	.string	"delay_us"
	.ident	"GCC: (SiFive GCC-Metal 10.2.0-2020.12.8) 10.2.0"
