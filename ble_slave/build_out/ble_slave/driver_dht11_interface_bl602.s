	.file	"driver_dht11_interface_bl602.c"
	.option nopic
	.attribute arch, "rv32i2p0_m2p0_f2p0_c2p0"
	.attribute unaligned_access, 0
	.attribute stack_align, 16
	.text
.Ltext0:
	.cfi_sections	.debug_frame
	.section	.text.dht11_interface_init,"ax",@progbits
	.align	1
	.globl	dht11_interface_init
	.type	dht11_interface_init, @function
dht11_interface_init:
.LFB4:
	.file 1 "C:/msys64/home/ridb4/Ai-Thinker-WB2/applications/wifi/ble_slave/ble_slave/driver_dht11_interface_bl602.c"
	.loc 1 59 1
	.cfi_startproc
	.loc 1 60 5
	.loc 1 59 1 is_stmt 0
	addi	sp,sp,-16
	.cfi_def_cfa_offset 16
	sw	s0,8(sp)
	sw	ra,12(sp)
	.cfi_offset 8, -8
	.cfi_offset 1, -4
	addi	s0,sp,16
	.cfi_def_cfa 8, 0
	.loc 1 60 5
	lui	a0,%hi(.LANCHOR0)
	.loc 1 59 1
	.loc 1 60 5
	addi	a0,a0,%lo(.LANCHOR0)
	call	hosal_gpio_init
.LVL0:
	.loc 1 61 5 is_stmt 1
	.loc 1 62 1 is_stmt 0
	lw	ra,12(sp)
	.cfi_restore 1
	lw	s0,8(sp)
	.cfi_restore 8
	.cfi_def_cfa 2, 16
	li	a0,0
	addi	sp,sp,16
	.cfi_def_cfa_offset 0
	jr	ra
	.cfi_endproc
.LFE4:
	.size	dht11_interface_init, .-dht11_interface_init
	.section	.text.dht11_interface_deinit,"ax",@progbits
	.align	1
	.globl	dht11_interface_deinit
	.type	dht11_interface_deinit, @function
dht11_interface_deinit:
.LFB5:
	.loc 1 72 1 is_stmt 1
	.cfi_startproc
	.loc 1 73 5
	.loc 1 72 1 is_stmt 0
	addi	sp,sp,-16
	.cfi_def_cfa_offset 16
	sw	s0,12(sp)
	.cfi_offset 8, -4
	addi	s0,sp,16
	.cfi_def_cfa 8, 0
	.loc 1 74 1
	lw	s0,12(sp)
	.cfi_restore 8
	.cfi_def_cfa 2, 16
	li	a0,0
	addi	sp,sp,16
	.cfi_def_cfa_offset 0
	jr	ra
	.cfi_endproc
.LFE5:
	.size	dht11_interface_deinit, .-dht11_interface_deinit
	.section	.text.dht11_interface_read,"ax",@progbits
	.align	1
	.globl	dht11_interface_read
	.type	dht11_interface_read, @function
dht11_interface_read:
.LFB6:
	.loc 1 85 1 is_stmt 1
	.cfi_startproc
.LVL1:
	.loc 1 86 5
	.loc 1 85 1 is_stmt 0
	addi	sp,sp,-32
	.cfi_def_cfa_offset 32
	sw	ra,28(sp)
	sw	s0,24(sp)
	sw	s1,20(sp)
	.cfi_offset 1, -4
	.cfi_offset 8, -8
	.cfi_offset 9, -12
	addi	s0,sp,32
	.cfi_def_cfa 8, 0
	.loc 1 86 16
	lui	s1,%hi(.LANCHOR0)
	addi	a5,s1,%lo(.LANCHOR0)
	.loc 1 85 1
	sw	a0,-20(s0)
	.loc 1 86 16
	li	a4,1
	.loc 1 87 5
	addi	a0,s1,%lo(.LANCHOR0)
.LVL2:
	.loc 1 86 16
	sw	a4,4(a5)
	.loc 1 87 5 is_stmt 1
	call	hosal_gpio_init
.LVL3:
	.loc 1 88 5
	lw	a1,-20(s0)
	addi	a0,s1,%lo(.LANCHOR0)
	call	hosal_gpio_input_get
.LVL4:
	.loc 1 89 5
	.loc 1 90 1 is_stmt 0
	lw	ra,28(sp)
	.cfi_restore 1
	lw	s0,24(sp)
	.cfi_restore 8
	.cfi_def_cfa 2, 32
.LVL5:
	lw	s1,20(sp)
	.cfi_restore 9
	li	a0,0
	addi	sp,sp,32
	.cfi_def_cfa_offset 0
	jr	ra
	.cfi_endproc
.LFE6:
	.size	dht11_interface_read, .-dht11_interface_read
	.section	.text.dht11_interface_write,"ax",@progbits
	.align	1
	.globl	dht11_interface_write
	.type	dht11_interface_write, @function
dht11_interface_write:
.LFB7:
	.loc 1 101 1 is_stmt 1
	.cfi_startproc
.LVL6:
	.loc 1 102 5
	.loc 1 101 1 is_stmt 0
	addi	sp,sp,-32
	.cfi_def_cfa_offset 32
	sw	ra,28(sp)
	sw	s0,24(sp)
	sw	s1,20(sp)
	.cfi_offset 1, -4
	.cfi_offset 8, -8
	.cfi_offset 9, -12
	addi	s0,sp,32
	.cfi_def_cfa 8, 0
	.loc 1 102 16
	lui	s1,%hi(.LANCHOR0)
	addi	a5,s1,%lo(.LANCHOR0)
	.loc 1 101 1
	sw	a0,-20(s0)
	.loc 1 102 16
	li	a4,4
	.loc 1 103 5
	addi	a0,s1,%lo(.LANCHOR0)
.LVL7:
	.loc 1 102 16
	sw	a4,4(a5)
	.loc 1 103 5 is_stmt 1
	call	hosal_gpio_init
.LVL8:
	.loc 1 104 5
	lw	a1,-20(s0)
	addi	a0,s1,%lo(.LANCHOR0)
	call	hosal_gpio_output_set
.LVL9:
	.loc 1 105 5
	.loc 1 106 1 is_stmt 0
	lw	ra,28(sp)
	.cfi_restore 1
	lw	s0,24(sp)
	.cfi_restore 8
	.cfi_def_cfa 2, 32
	lw	s1,20(sp)
	.cfi_restore 9
	li	a0,0
	addi	sp,sp,32
	.cfi_def_cfa_offset 0
	jr	ra
	.cfi_endproc
.LFE7:
	.size	dht11_interface_write, .-dht11_interface_write
	.section	.text.dht11_interface_delay_ms,"ax",@progbits
	.align	1
	.globl	dht11_interface_delay_ms
	.type	dht11_interface_delay_ms, @function
dht11_interface_delay_ms:
.LFB8:
	.loc 1 114 1 is_stmt 1
	.cfi_startproc
.LVL10:
	.loc 1 115 5
	.loc 1 115 59 is_stmt 0
	li	a5,1000
	mul	a0,a0,a5
.LVL11:
	.loc 1 114 1
	addi	sp,sp,-16
	.cfi_def_cfa_offset 16
	sw	s0,12(sp)
	.cfi_offset 8, -4
	addi	s0,sp,16
	.cfi_def_cfa 8, 0
	.loc 1 116 1
	lw	s0,12(sp)
	.cfi_restore 8
	.cfi_def_cfa 2, 16
	addi	sp,sp,16
	.cfi_def_cfa_offset 0
	.loc 1 115 5
	divu	a0,a0,a5
	tail	vTaskDelay
.LVL12:
	.cfi_endproc
.LFE8:
	.size	dht11_interface_delay_ms, .-dht11_interface_delay_ms
	.section	.text.dht11_interface_delay_us,"ax",@progbits
	.align	1
	.globl	dht11_interface_delay_us
	.type	dht11_interface_delay_us, @function
dht11_interface_delay_us:
.LFB9:
	.loc 1 124 1 is_stmt 1
	.cfi_startproc
.LVL13:
	.loc 1 125 5
	.loc 1 124 1 is_stmt 0
	addi	sp,sp,-16
	.cfi_def_cfa_offset 16
	sw	s0,12(sp)
	.cfi_offset 8, -4
	addi	s0,sp,16
	.cfi_def_cfa 8, 0
	.loc 1 126 1
	lw	s0,12(sp)
	.cfi_restore 8
	.cfi_def_cfa 2, 16
	addi	sp,sp,16
	.cfi_def_cfa_offset 0
	.loc 1 125 5
	tail	bl_timer_delay_us
.LVL14:
	.cfi_endproc
.LFE9:
	.size	dht11_interface_delay_us, .-dht11_interface_delay_us
	.section	.text.dht11_interface_enable_irq,"ax",@progbits
	.align	1
	.globl	dht11_interface_enable_irq
	.type	dht11_interface_enable_irq, @function
dht11_interface_enable_irq:
.LFB10:
	.loc 1 133 1 is_stmt 1
	.cfi_startproc
	.loc 1 134 5
	.loc 1 133 1 is_stmt 0
	addi	sp,sp,-16
	.cfi_def_cfa_offset 16
	sw	s0,12(sp)
	.cfi_offset 8, -4
	addi	s0,sp,16
	.cfi_def_cfa 8, 0
	.loc 1 135 1
	lw	s0,12(sp)
	.cfi_restore 8
	.cfi_def_cfa 2, 16
	addi	sp,sp,16
	.cfi_def_cfa_offset 0
	.loc 1 134 5
	tail	vTaskEnterCritical
.LVL15:
	.cfi_endproc
.LFE10:
	.size	dht11_interface_enable_irq, .-dht11_interface_enable_irq
	.section	.text.dht11_interface_disable_irq,"ax",@progbits
	.align	1
	.globl	dht11_interface_disable_irq
	.type	dht11_interface_disable_irq, @function
dht11_interface_disable_irq:
.LFB11:
	.loc 1 142 1 is_stmt 1
	.cfi_startproc
	.loc 1 143 5
	.loc 1 142 1 is_stmt 0
	addi	sp,sp,-16
	.cfi_def_cfa_offset 16
	sw	s0,12(sp)
	.cfi_offset 8, -4
	addi	s0,sp,16
	.cfi_def_cfa 8, 0
	.loc 1 144 1
	lw	s0,12(sp)
	.cfi_restore 8
	.cfi_def_cfa 2, 16
	addi	sp,sp,16
	.cfi_def_cfa_offset 0
	.loc 1 143 5
	tail	vTaskExitCritical
.LVL16:
	.cfi_endproc
.LFE11:
	.size	dht11_interface_disable_irq, .-dht11_interface_disable_irq
	.section	.text.dht11_interface_debug_print,"ax",@progbits
	.align	1
	.globl	dht11_interface_debug_print
	.type	dht11_interface_debug_print, @function
dht11_interface_debug_print:
.LFB12:
	.loc 1 155 1 is_stmt 1
	.cfi_startproc
.LVL17:
	.loc 1 156 5
	.loc 1 157 4
	.loc 1 155 1 is_stmt 0
	addi	sp,sp,-64
	.cfi_def_cfa_offset 64
	sw	s0,24(sp)
	sw	ra,28(sp)
	.cfi_offset 8, -40
	.cfi_offset 1, -36
	addi	s0,sp,32
	.cfi_def_cfa 8, 32
	.loc 1 155 1
	sw	a1,4(s0)
	.loc 1 157 4
	addi	a1,s0,4
	.loc 1 155 1
	sw	a2,8(s0)
	sw	a3,12(s0)
	sw	a4,16(s0)
	sw	a5,20(s0)
	sw	a6,24(s0)
	sw	a7,28(s0)
	.loc 1 157 4
	sw	a1,-20(s0)
	.loc 1 158 5 is_stmt 1
	call	vprint
.LVL18:
	.loc 1 159 4
	.loc 1 160 1 is_stmt 0
	lw	ra,28(sp)
	.cfi_restore 1
	lw	s0,24(sp)
	.cfi_restore 8
	.cfi_def_cfa 2, 64
	addi	sp,sp,64
	.cfi_def_cfa_offset 0
	jr	ra
	.cfi_endproc
.LFE12:
	.size	dht11_interface_debug_print, .-dht11_interface_debug_print
	.globl	_fsymf_info_ble_slavedriver_dht11_interface_bl602
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC0:
	.string	"ble_slave.driver_dht11_interface_bl602"
	.comm	_fsymf_level_ble_slavedriver_dht11_interface_bl602,4,4
	.align	2
.LC1:
	.string	"ble_slave"
	.weak	_fsymc_level_ble_slave
	.section	.data.pin,"aw"
	.align	2
	.set	.LANCHOR0,. + 0
	.type	pin, @object
	.size	pin, 12
pin:
	.byte	4
	.zero	3
	.word	4
	.zero	4
	.section	.sbss._fsymc_level_ble_slave,"aw",@nobits
	.align	2
	.type	_fsymc_level_ble_slave, @object
	.size	_fsymc_level_ble_slave, 4
_fsymc_level_ble_slave:
	.zero	4
	.section	.srodata.BLOG_HARD_DECLARE_DISABLE,"a"
	.align	2
	.type	BLOG_HARD_DECLARE_DISABLE, @object
	.size	BLOG_HARD_DECLARE_DISABLE, 4
BLOG_HARD_DECLARE_DISABLE:
	.zero	4
	.section	.static_blogcomponent_code.ble_slave,"a"
	.align	2
	.type	_fsymc_info_ble_slave, @object
	.size	_fsymc_info_ble_slave, 8
_fsymc_info_ble_slave:
	.word	_fsymc_level_ble_slave
	.word	.LC1
	.section	.static_blogfile_code.ble_slavedriver_dht11_interface_bl602,"a"
	.align	2
	.type	_fsymf_info_ble_slavedriver_dht11_interface_bl602, @object
	.size	_fsymf_info_ble_slavedriver_dht11_interface_bl602, 8
_fsymf_info_ble_slavedriver_dht11_interface_bl602:
	.word	_fsymf_level_ble_slavedriver_dht11_interface_bl602
	.word	.LC0
	.text
.Letext0:
	.file 2 "c:\\msys64\\home\\ridb4\\ai-thinker-wb2\\toolchain\\riscv\\msys\\riscv64-unknown-elf\\include\\machine\\_default_types.h"
	.file 3 "c:\\msys64\\home\\ridb4\\ai-thinker-wb2\\toolchain\\riscv\\msys\\lib\\gcc\\riscv64-unknown-elf\\10.2.0\\include\\stdarg.h"
	.file 4 "c:\\msys64\\home\\ridb4\\ai-thinker-wb2\\toolchain\\riscv\\msys\\riscv64-unknown-elf\\include\\stdio.h"
	.file 5 "c:\\msys64\\home\\ridb4\\ai-thinker-wb2\\toolchain\\riscv\\msys\\riscv64-unknown-elf\\include\\sys\\_stdint.h"
	.file 6 "C:/msys64/home/ridb4/Ai-Thinker-WB2/components/platform/hosal/include/hosal_gpio.h"
	.file 7 "C:/msys64/home/ridb4/Ai-Thinker-WB2/components/platform/soc/bl602/freertos_riscv_ram/portable/GCC/RISC-V/portmacro.h"
	.file 8 "C:/msys64/home/ridb4/Ai-Thinker-WB2/components/stage/blog/blog_type.h"
	.file 9 "C:/msys64/home/ridb4/Ai-Thinker-WB2/components/stage/blog/blog.h"
	.file 10 "C:/msys64/home/ridb4/Ai-Thinker-WB2/components/platform/hosal/bl602_hal/bl_timer.h"
	.file 11 "C:/msys64/home/ridb4/Ai-Thinker-WB2/components/platform/soc/bl602/freertos_riscv_ram/config/task.h"
	.section	.debug_info,"",@progbits
.Ldebug_info0:
	.4byte	0x4dc
	.2byte	0x4
	.4byte	.Ldebug_abbrev0
	.byte	0x4
	.byte	0x1
	.4byte	.LASF65
	.byte	0xc
	.4byte	.LASF66
	.4byte	.LASF67
	.4byte	.Ldebug_ranges0+0
	.4byte	0
	.4byte	.Ldebug_line0
	.byte	0x2
	.byte	0x4
	.byte	0x7
	.4byte	.LASF0
	.byte	0x2
	.byte	0x1
	.byte	0x6
	.4byte	.LASF1
	.byte	0x3
	.4byte	.LASF6
	.byte	0x2
	.byte	0x2b
	.byte	0x17
	.4byte	0x3f
	.byte	0x2
	.byte	0x1
	.byte	0x8
	.4byte	.LASF2
	.byte	0x2
	.byte	0x2
	.byte	0x5
	.4byte	.LASF3
	.byte	0x2
	.byte	0x2
	.byte	0x7
	.4byte	.LASF4
	.byte	0x2
	.byte	0x4
	.byte	0x5
	.4byte	.LASF5
	.byte	0x3
	.4byte	.LASF7
	.byte	0x2
	.byte	0x4f
	.byte	0x1b
	.4byte	0x67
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
	.byte	0x3
	.4byte	.LASF11
	.byte	0x3
	.byte	0x28
	.byte	0x1b
	.4byte	0x8f
	.byte	0x5
	.byte	0x4
	.4byte	.LASF68
	.byte	0x3
	.4byte	.LASF12
	.byte	0x4
	.byte	0x2e
	.byte	0x18
	.4byte	0x83
	.byte	0x6
	.byte	0x4
	.byte	0x7
	.byte	0x4
	.4byte	0xa9
	.byte	0x2
	.byte	0x1
	.byte	0x8
	.4byte	.LASF13
	.byte	0x8
	.4byte	0xa9
	.byte	0x7
	.byte	0x4
	.4byte	0xb0
	.byte	0x8
	.4byte	0xb5
	.byte	0x3
	.4byte	.LASF14
	.byte	0x5
	.byte	0x18
	.byte	0x13
	.4byte	0x33
	.byte	0x3
	.4byte	.LASF15
	.byte	0x5
	.byte	0x30
	.byte	0x14
	.4byte	0x5b
	.byte	0x8
	.4byte	0xcc
	.byte	0x7
	.byte	0x4
	.4byte	0xc0
	.byte	0x2
	.byte	0x4
	.byte	0x4
	.4byte	.LASF16
	.byte	0x9
	.byte	0x7
	.byte	0x4
	.4byte	0x25
	.byte	0x6
	.byte	0x1a
	.byte	0xe
	.4byte	0x12f
	.byte	0xa
	.4byte	.LASF17
	.byte	0
	.byte	0xa
	.4byte	.LASF18
	.byte	0x1
	.byte	0xa
	.4byte	.LASF19
	.byte	0x2
	.byte	0xa
	.4byte	.LASF20
	.byte	0x3
	.byte	0xa
	.4byte	.LASF21
	.byte	0x4
	.byte	0xa
	.4byte	.LASF22
	.byte	0x5
	.byte	0xa
	.4byte	.LASF23
	.byte	0x6
	.byte	0xa
	.4byte	.LASF24
	.byte	0x7
	.byte	0xa
	.4byte	.LASF25
	.byte	0x8
	.byte	0
	.byte	0x3
	.4byte	.LASF26
	.byte	0x6
	.byte	0x24
	.byte	0x3
	.4byte	0xea
	.byte	0xb
	.byte	0xc
	.byte	0x6
	.byte	0x46
	.byte	0x9
	.4byte	0x16c
	.byte	0xc
	.4byte	.LASF27
	.byte	0x6
	.byte	0x47
	.byte	0xd
	.4byte	0xc0
	.byte	0
	.byte	0xc
	.4byte	.LASF28
	.byte	0x6
	.byte	0x48
	.byte	0x19
	.4byte	0x12f
	.byte	0x4
	.byte	0xc
	.4byte	.LASF29
	.byte	0x6
	.byte	0x49
	.byte	0xb
	.4byte	0xa1
	.byte	0x8
	.byte	0
	.byte	0x3
	.4byte	.LASF30
	.byte	0x6
	.byte	0x4a
	.byte	0x3
	.4byte	0x13b
	.byte	0x3
	.4byte	.LASF31
	.byte	0x7
	.byte	0x41
	.byte	0x12
	.4byte	0xcc
	.byte	0xd
	.4byte	.LASF69
	.byte	0x7
	.byte	0x4
	.4byte	0x25
	.byte	0x8
	.byte	0x22
	.byte	0xe
	.4byte	0x1c1
	.byte	0xa
	.4byte	.LASF32
	.byte	0
	.byte	0xa
	.4byte	.LASF33
	.byte	0x1
	.byte	0xa
	.4byte	.LASF34
	.byte	0x2
	.byte	0xa
	.4byte	.LASF35
	.byte	0x3
	.byte	0xa
	.4byte	.LASF36
	.byte	0x4
	.byte	0xa
	.4byte	.LASF37
	.byte	0x5
	.byte	0xa
	.4byte	.LASF38
	.byte	0x6
	.byte	0
	.byte	0x3
	.4byte	.LASF39
	.byte	0x8
	.byte	0x2a
	.byte	0x3
	.4byte	0x184
	.byte	0xe
	.4byte	.LASF70
	.byte	0x8
	.byte	0x8
	.byte	0x2c
	.byte	0x10
	.4byte	0x1f5
	.byte	0xc
	.4byte	.LASF40
	.byte	0x8
	.byte	0x2d
	.byte	0x13
	.4byte	0x1f5
	.byte	0
	.byte	0xc
	.4byte	.LASF41
	.byte	0x8
	.byte	0x2e
	.byte	0xb
	.4byte	0xa3
	.byte	0x4
	.byte	0
	.byte	0x7
	.byte	0x4
	.4byte	0x1c1
	.byte	0x3
	.4byte	.LASF42
	.byte	0x8
	.byte	0x2f
	.byte	0x3
	.4byte	0x1cd
	.byte	0x8
	.4byte	0x1fb
	.byte	0xf
	.4byte	.LASF43
	.byte	0x9
	.byte	0x38
	.byte	0x1b
	.4byte	0xd8
	.byte	0x5
	.byte	0x3
	.4byte	BLOG_HARD_DECLARE_DISABLE
	.byte	0x10
	.4byte	.LASF45
	.byte	0x9
	.byte	0x45
	.byte	0x12
	.4byte	0x1c1
	.byte	0x5
	.byte	0x3
	.4byte	_fsymc_level_ble_slave
	.byte	0xf
	.4byte	.LASF44
	.byte	0x9
	.byte	0x46
	.byte	0x1e
	.4byte	0x207
	.byte	0x5
	.byte	0x3
	.4byte	_fsymc_info_ble_slave
	.byte	0x10
	.4byte	.LASF46
	.byte	0x9
	.byte	0x53
	.byte	0x12
	.4byte	0x1c1
	.byte	0x5
	.byte	0x3
	.4byte	_fsymf_level_ble_slavedriver_dht11_interface_bl602
	.byte	0x10
	.4byte	.LASF47
	.byte	0x9
	.byte	0x54
	.byte	0x17
	.4byte	0x207
	.byte	0x5
	.byte	0x3
	.4byte	_fsymf_info_ble_slavedriver_dht11_interface_bl602
	.byte	0x11
	.string	"pin"
	.byte	0x1
	.byte	0x2e
	.byte	0x19
	.4byte	0x16c
	.byte	0x5
	.byte	0x3
	.4byte	pin
	.byte	0x12
	.4byte	.LASF48
	.byte	0x1
	.byte	0x9a
	.byte	0x6
	.4byte	.LFB12
	.4byte	.LFE12-.LFB12
	.byte	0x1
	.byte	0x9c
	.4byte	0x2c5
	.byte	0x13
	.string	"fmt"
	.byte	0x1
	.byte	0x9a
	.byte	0x34
	.4byte	0xbb
	.4byte	.LLST4
	.byte	0x14
	.byte	0x11
	.string	"ap"
	.byte	0x1
	.byte	0x9c
	.byte	0xd
	.4byte	0x95
	.byte	0x2
	.byte	0x91
	.byte	0x4c
	.byte	0x15
	.4byte	.LVL18
	.4byte	0x47e
	.byte	0x16
	.byte	0x1
	.byte	0x5a
	.byte	0x3
	.byte	0xf3
	.byte	0x1
	.byte	0x5a
	.byte	0x16
	.byte	0x1
	.byte	0x5b
	.byte	0x2
	.byte	0x91
	.byte	0x64
	.byte	0
	.byte	0
	.byte	0x12
	.4byte	.LASF49
	.byte	0x1
	.byte	0x8d
	.byte	0x6
	.4byte	.LFB11
	.4byte	.LFE11-.LFB11
	.byte	0x1
	.byte	0x9c
	.4byte	0x2e5
	.byte	0x17
	.4byte	.LVL16
	.4byte	0x48a
	.byte	0
	.byte	0x12
	.4byte	.LASF50
	.byte	0x1
	.byte	0x84
	.byte	0x6
	.4byte	.LFB10
	.4byte	.LFE10-.LFB10
	.byte	0x1
	.byte	0x9c
	.4byte	0x305
	.byte	0x17
	.4byte	.LVL15
	.4byte	0x496
	.byte	0
	.byte	0x12
	.4byte	.LASF51
	.byte	0x1
	.byte	0x7b
	.byte	0x6
	.4byte	.LFB9
	.4byte	.LFE9-.LFB9
	.byte	0x1
	.byte	0x9c
	.4byte	0x33c
	.byte	0x13
	.string	"us"
	.byte	0x1
	.byte	0x7b
	.byte	0x28
	.4byte	0xcc
	.4byte	.LLST3
	.byte	0x18
	.4byte	.LVL14
	.4byte	0x4a2
	.byte	0x16
	.byte	0x1
	.byte	0x5a
	.byte	0x3
	.byte	0xf3
	.byte	0x1
	.byte	0x5a
	.byte	0
	.byte	0
	.byte	0x12
	.4byte	.LASF52
	.byte	0x1
	.byte	0x71
	.byte	0x6
	.4byte	.LFB8
	.4byte	.LFE8-.LFB8
	.byte	0x1
	.byte	0x9c
	.4byte	0x381
	.byte	0x13
	.string	"ms"
	.byte	0x1
	.byte	0x71
	.byte	0x28
	.4byte	0xcc
	.4byte	.LLST2
	.byte	0x18
	.4byte	.LVL12
	.4byte	0x4ae
	.byte	0x16
	.byte	0x1
	.byte	0x5a
	.byte	0x11
	.byte	0xf3
	.byte	0x1
	.byte	0x5a
	.byte	0xa
	.2byte	0x3e8
	.byte	0x1e
	.byte	0xf7
	.byte	0x25
	.byte	0xa
	.2byte	0x3e8
	.byte	0xf7
	.byte	0x25
	.byte	0x1b
	.byte	0xf7
	.byte	0
	.byte	0
	.byte	0
	.byte	0x19
	.4byte	.LASF54
	.byte	0x1
	.byte	0x64
	.byte	0x9
	.4byte	0xc0
	.4byte	.LFB7
	.4byte	.LFE7-.LFB7
	.byte	0x1
	.byte	0x9c
	.4byte	0x3de
	.byte	0x1a
	.4byte	.LASF53
	.byte	0x1
	.byte	0x64
	.byte	0x27
	.4byte	0xc0
	.4byte	.LLST1
	.byte	0x1b
	.4byte	.LVL8
	.4byte	0x4bb
	.4byte	0x3c2
	.byte	0x16
	.byte	0x1
	.byte	0x5a
	.byte	0x5
	.byte	0x3
	.4byte	.LANCHOR0
	.byte	0
	.byte	0x15
	.4byte	.LVL9
	.4byte	0x4c7
	.byte	0x16
	.byte	0x1
	.byte	0x5a
	.byte	0x5
	.byte	0x3
	.4byte	.LANCHOR0
	.byte	0x16
	.byte	0x1
	.byte	0x5b
	.byte	0x4
	.byte	0x78
	.byte	0x6c
	.byte	0x94
	.byte	0x1
	.byte	0
	.byte	0
	.byte	0x19
	.4byte	.LASF55
	.byte	0x1
	.byte	0x54
	.byte	0x9
	.4byte	0xc0
	.4byte	.LFB6
	.4byte	.LFE6-.LFB6
	.byte	0x1
	.byte	0x9c
	.4byte	0x43a
	.byte	0x1a
	.4byte	.LASF53
	.byte	0x1
	.byte	0x54
	.byte	0x27
	.4byte	0xdd
	.4byte	.LLST0
	.byte	0x1b
	.4byte	.LVL3
	.4byte	0x4bb
	.4byte	0x41f
	.byte	0x16
	.byte	0x1
	.byte	0x5a
	.byte	0x5
	.byte	0x3
	.4byte	.LANCHOR0
	.byte	0
	.byte	0x15
	.4byte	.LVL4
	.4byte	0x4d3
	.byte	0x16
	.byte	0x1
	.byte	0x5a
	.byte	0x5
	.byte	0x3
	.4byte	.LANCHOR0
	.byte	0x16
	.byte	0x1
	.byte	0x5b
	.byte	0x3
	.byte	0x78
	.byte	0x6c
	.byte	0x6
	.byte	0
	.byte	0
	.byte	0x1c
	.4byte	.LASF71
	.byte	0x1
	.byte	0x47
	.byte	0x9
	.4byte	0xc0
	.4byte	.LFB5
	.4byte	.LFE5-.LFB5
	.byte	0x1
	.byte	0x9c
	.byte	0x19
	.4byte	.LASF56
	.byte	0x1
	.byte	0x3a
	.byte	0x9
	.4byte	0xc0
	.4byte	.LFB4
	.4byte	.LFE4-.LFB4
	.byte	0x1
	.byte	0x9c
	.4byte	0x47e
	.byte	0x15
	.4byte	.LVL0
	.4byte	0x4bb
	.byte	0x16
	.byte	0x1
	.byte	0x5a
	.byte	0x5
	.byte	0x3
	.4byte	.LANCHOR0
	.byte	0
	.byte	0
	.byte	0x1d
	.4byte	.LASF57
	.4byte	.LASF57
	.byte	0x1
	.byte	0x98
	.byte	0xd
	.byte	0x1d
	.4byte	.LASF58
	.4byte	.LASF58
	.byte	0x7
	.byte	0x62
	.byte	0xd
	.byte	0x1d
	.4byte	.LASF59
	.4byte	.LASF59
	.byte	0x7
	.byte	0x61
	.byte	0xd
	.byte	0x1d
	.4byte	.LASF60
	.4byte	.LASF60
	.byte	0xa
	.byte	0x5
	.byte	0x6
	.byte	0x1e
	.4byte	.LASF61
	.4byte	.LASF61
	.byte	0xb
	.2byte	0x2f6
	.byte	0x6
	.byte	0x1d
	.4byte	.LASF62
	.4byte	.LASF62
	.byte	0x6
	.byte	0x57
	.byte	0x5
	.byte	0x1d
	.4byte	.LASF63
	.4byte	.LASF63
	.byte	0x6
	.byte	0x65
	.byte	0x5
	.byte	0x1d
	.4byte	.LASF64
	.4byte	.LASF64
	.byte	0x6
	.byte	0x72
	.byte	0x5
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
	.byte	0x3
	.byte	0xe
	.byte	0
	.byte	0
	.byte	0x6
	.byte	0xf
	.byte	0
	.byte	0xb
	.byte	0xb
	.byte	0
	.byte	0
	.byte	0x7
	.byte	0xf
	.byte	0
	.byte	0xb
	.byte	0xb
	.byte	0x49
	.byte	0x13
	.byte	0
	.byte	0
	.byte	0x8
	.byte	0x26
	.byte	0
	.byte	0x49
	.byte	0x13
	.byte	0
	.byte	0
	.byte	0x9
	.byte	0x4
	.byte	0x1
	.byte	0x3e
	.byte	0xb
	.byte	0xb
	.byte	0xb
	.byte	0x49
	.byte	0x13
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
	.byte	0xa
	.byte	0x28
	.byte	0
	.byte	0x3
	.byte	0xe
	.byte	0x1c
	.byte	0xb
	.byte	0
	.byte	0
	.byte	0xb
	.byte	0x13
	.byte	0x1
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
	.byte	0xc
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
	.byte	0xd
	.byte	0x4
	.byte	0x1
	.byte	0x3
	.byte	0xe
	.byte	0x3e
	.byte	0xb
	.byte	0xb
	.byte	0xb
	.byte	0x49
	.byte	0x13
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
	.byte	0xe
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
	.byte	0x3f
	.byte	0x19
	.byte	0x2
	.byte	0x18
	.byte	0
	.byte	0
	.byte	0x11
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
	.byte	0x18
	.byte	0
	.byte	0
	.byte	0x12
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
	.byte	0x13
	.byte	0x5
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
	.byte	0x14
	.byte	0x18
	.byte	0
	.byte	0
	.byte	0
	.byte	0x15
	.byte	0x89,0x82,0x1
	.byte	0x1
	.byte	0x11
	.byte	0x1
	.byte	0x31
	.byte	0x13
	.byte	0
	.byte	0
	.byte	0x16
	.byte	0x8a,0x82,0x1
	.byte	0
	.byte	0x2
	.byte	0x18
	.byte	0x91,0x42
	.byte	0x18
	.byte	0
	.byte	0
	.byte	0x17
	.byte	0x89,0x82,0x1
	.byte	0
	.byte	0x11
	.byte	0x1
	.byte	0x95,0x42
	.byte	0x19
	.byte	0x31
	.byte	0x13
	.byte	0
	.byte	0
	.byte	0x18
	.byte	0x89,0x82,0x1
	.byte	0x1
	.byte	0x11
	.byte	0x1
	.byte	0x95,0x42
	.byte	0x19
	.byte	0x31
	.byte	0x13
	.byte	0
	.byte	0
	.byte	0x19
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
	.byte	0x1a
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
	.byte	0x1b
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
	.byte	0x1c
	.byte	0x2e
	.byte	0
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
	.byte	0
	.byte	0
	.byte	0x1d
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
	.byte	0x1e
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
	.byte	0x5
	.byte	0x39
	.byte	0xb
	.byte	0
	.byte	0
	.byte	0
	.section	.debug_loc,"",@progbits
.Ldebug_loc0:
.LLST4:
	.4byte	.LVL17
	.4byte	.LVL18-1
	.2byte	0x1
	.byte	0x5a
	.4byte	.LVL18-1
	.4byte	.LFE12
	.2byte	0x4
	.byte	0xf3
	.byte	0x1
	.byte	0x5a
	.byte	0x9f
	.4byte	0
	.4byte	0
.LLST3:
	.4byte	.LVL13
	.4byte	.LVL14-1
	.2byte	0x1
	.byte	0x5a
	.4byte	.LVL14-1
	.4byte	.LFE9
	.2byte	0x4
	.byte	0xf3
	.byte	0x1
	.byte	0x5a
	.byte	0x9f
	.4byte	0
	.4byte	0
.LLST2:
	.4byte	.LVL10
	.4byte	.LVL11
	.2byte	0x1
	.byte	0x5a
	.4byte	.LVL11
	.4byte	.LFE8
	.2byte	0x4
	.byte	0xf3
	.byte	0x1
	.byte	0x5a
	.byte	0x9f
	.4byte	0
	.4byte	0
.LLST1:
	.4byte	.LVL6
	.4byte	.LVL7
	.2byte	0x1
	.byte	0x5a
	.4byte	.LVL7
	.4byte	.LFE7
	.2byte	0x4
	.byte	0xf3
	.byte	0x1
	.byte	0x5a
	.byte	0x9f
	.4byte	0
	.4byte	0
.LLST0:
	.4byte	.LVL1
	.4byte	.LVL2
	.2byte	0x1
	.byte	0x5a
	.4byte	.LVL2
	.4byte	.LVL5
	.2byte	0x2
	.byte	0x78
	.byte	0x6c
	.4byte	.LVL5
	.4byte	.LFE6
	.2byte	0x2
	.byte	0x91
	.byte	0x6c
	.4byte	0
	.4byte	0
	.section	.debug_aranges,"",@progbits
	.4byte	0x5c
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
	.4byte	.LFB7
	.4byte	.LFE7-.LFB7
	.4byte	.LFB8
	.4byte	.LFE8-.LFB8
	.4byte	.LFB9
	.4byte	.LFE9-.LFB9
	.4byte	.LFB10
	.4byte	.LFE10-.LFB10
	.4byte	.LFB11
	.4byte	.LFE11-.LFB11
	.4byte	.LFB12
	.4byte	.LFE12-.LFB12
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
	.4byte	.LFB7
	.4byte	.LFE7
	.4byte	.LFB8
	.4byte	.LFE8
	.4byte	.LFB9
	.4byte	.LFE9
	.4byte	.LFB10
	.4byte	.LFE10
	.4byte	.LFB11
	.4byte	.LFE11
	.4byte	.LFB12
	.4byte	.LFE12
	.4byte	0
	.4byte	0
	.section	.debug_line,"",@progbits
.Ldebug_line0:
	.section	.debug_str,"MS",@progbits,1
.LASF29:
	.string	"priv"
.LASF57:
	.string	"vprint"
.LASF70:
	.string	"_blog_info"
.LASF69:
	.string	"_blog_leve"
.LASF17:
	.string	"ANALOG_MODE"
.LASF56:
	.string	"dht11_interface_init"
.LASF61:
	.string	"vTaskDelay"
.LASF30:
	.string	"hosal_gpio_dev_t"
.LASF7:
	.string	"__uint32_t"
.LASF12:
	.string	"va_list"
.LASF3:
	.string	"short int"
.LASF67:
	.string	"C:\\\\msys64\\\\home\\\\ridb4\\\\Ai-Thinker-WB2\\\\applications\\\\wifi\\\\ble_slave\\\\build_out\\\\ble_slave"
.LASF53:
	.string	"value"
.LASF14:
	.string	"uint8_t"
.LASF36:
	.string	"BLOG_LEVEL_ERROR"
.LASF22:
	.string	"OUTPUT_OPEN_DRAIN_NO_PULL"
.LASF55:
	.string	"dht11_interface_read"
.LASF28:
	.string	"config"
.LASF26:
	.string	"hosal_gpio_config_t"
.LASF16:
	.string	"float"
.LASF71:
	.string	"dht11_interface_deinit"
.LASF46:
	.string	"_fsymf_level_ble_slavedriver_dht11_interface_bl602"
.LASF9:
	.string	"long long int"
.LASF31:
	.string	"TickType_t"
.LASF43:
	.string	"BLOG_HARD_DECLARE_DISABLE"
.LASF18:
	.string	"INPUT_PULL_UP"
.LASF47:
	.string	"_fsymf_info_ble_slavedriver_dht11_interface_bl602"
.LASF5:
	.string	"long int"
.LASF25:
	.string	"OUTPUT_PUSH_PULL_AF"
.LASF21:
	.string	"OUTPUT_PUSH_PULL"
.LASF59:
	.string	"vTaskEnterCritical"
.LASF6:
	.string	"__uint8_t"
.LASF49:
	.string	"dht11_interface_disable_irq"
.LASF20:
	.string	"INPUT_HIGH_IMPEDANCE"
.LASF23:
	.string	"OUTPUT_OPEN_DRAIN_PULL_UP"
.LASF58:
	.string	"vTaskExitCritical"
.LASF64:
	.string	"hosal_gpio_input_get"
.LASF50:
	.string	"dht11_interface_enable_irq"
.LASF44:
	.string	"_fsymc_info_ble_slave"
.LASF2:
	.string	"unsigned char"
.LASF37:
	.string	"BLOG_LEVEL_ASSERT"
.LASF1:
	.string	"signed char"
.LASF10:
	.string	"long long unsigned int"
.LASF15:
	.string	"uint32_t"
.LASF0:
	.string	"unsigned int"
.LASF45:
	.string	"_fsymc_level_ble_slave"
.LASF34:
	.string	"BLOG_LEVEL_INFO"
.LASF24:
	.string	"OUTPUT_OPEN_DRAIN_AF"
.LASF48:
	.string	"dht11_interface_debug_print"
.LASF4:
	.string	"short unsigned int"
.LASF13:
	.string	"char"
.LASF63:
	.string	"hosal_gpio_output_set"
.LASF60:
	.string	"bl_timer_delay_us"
.LASF32:
	.string	"BLOG_LEVEL_ALL"
.LASF27:
	.string	"port"
.LASF42:
	.string	"blog_info_t"
.LASF8:
	.string	"long unsigned int"
.LASF68:
	.string	"__builtin_va_list"
.LASF54:
	.string	"dht11_interface_write"
.LASF52:
	.string	"dht11_interface_delay_ms"
.LASF65:
	.string	"GNU C99 10.2.0 -march=rv32imfc -mabi=ilp32f -march=rv32imfc -gdwarf -Os -std=gnu99 -ffunction-sections -fdata-sections -fstrict-volatile-bitfields -fcommon -ffreestanding -fno-strict-aliasing -fno-omit-frame-pointer"
.LASF40:
	.string	"level"
.LASF41:
	.string	"name"
.LASF11:
	.string	"__gnuc_va_list"
.LASF62:
	.string	"hosal_gpio_init"
.LASF35:
	.string	"BLOG_LEVEL_WARN"
.LASF38:
	.string	"BLOG_LEVEL_NEVER"
.LASF51:
	.string	"dht11_interface_delay_us"
.LASF39:
	.string	"blog_level_t"
.LASF33:
	.string	"BLOG_LEVEL_DEBUG"
.LASF19:
	.string	"INPUT_PULL_DOWN"
.LASF66:
	.string	"C:/msys64/home/ridb4/Ai-Thinker-WB2/applications/wifi/ble_slave/ble_slave/driver_dht11_interface_bl602.c"
	.ident	"GCC: (SiFive GCC-Metal 10.2.0-2020.12.8) 10.2.0"
