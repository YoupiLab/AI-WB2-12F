	.file	"main.c"
	.option nopic
	.attribute arch, "rv32i2p0_m2p0_f2p0_c2p0"
	.attribute unaligned_access, 0
	.attribute stack_align, 16
	.text
.Ltext0:
	.cfi_sections	.debug_frame
	.section	.text.TaskUart,"ax",@progbits
	.align	1
	.globl	TaskUart
	.type	TaskUart, @function
TaskUart:
.LFB71:
	.file 1 "C:/msys64/home/ridb4/Ai-Thinker-WB2/applications/wifi/ble_slave/ble_slave/main.c"
	.loc 1 38 1
	.cfi_startproc
.LVL0:
	.loc 1 39 5
	.loc 1 38 1 is_stmt 0
	addi	sp,sp,-48
	.cfi_def_cfa_offset 48
	sw	s0,40(sp)
	sw	s1,36(sp)
	.cfi_offset 8, -8
	.cfi_offset 9, -12
	addi	s0,sp,48
	.cfi_def_cfa 8, 0
	sw	ra,44(sp)
	.cfi_offset 1, -4
	.loc 1 39 13
	li	a2,28
	li	a1,0
	addi	a0,s0,-44
.LVL1:
	sw	zero,-48(s0)
	.loc 1 42 5
	lui	s1,%hi(.LANCHOR0)
	.loc 1 39 13
	call	memset
.LVL2:
	.loc 1 40 5 is_stmt 1
	.loc 1 42 5
	addi	a0,s1,%lo(.LANCHOR0)
	call	hosal_uart_init
.LVL3:
.L3:
	.loc 1 44 5
	.loc 1 46 9
	.loc 1 46 15 is_stmt 0
	li	a2,32
	addi	a1,s0,-48
	addi	a0,s1,%lo(.LANCHOR0)
	call	hosal_uart_receive
.LVL4:
	.loc 1 47 9 is_stmt 1
	.loc 1 47 12 is_stmt 0
	ble	a0,zero,.L2
	.loc 1 50 13 is_stmt 1
	slli	a0,a0,16
.LVL5:
	addi	a1,s0,-48
	srli	a0,a0,16
	call	UUID1_SendNotify
.LVL6:
.L2:
	.loc 1 53 9
	li	a0,50
	call	vTaskDelay
.LVL7:
	.loc 1 44 11
	.loc 1 46 13 is_stmt 0
	j	.L3
	.cfi_endproc
.LFE71:
	.size	TaskUart, .-TaskUart
	.globl	__extendsfdf2
	.section	.rodata.TaskDHT11.str1.4,"aMS",@progbits,1
	.align	2
.LC0:
	.string	"Temp: %.2f C, Hum: %u%%"
	.align	2
.LC1:
	.string	"main.c"
	.align	2
.LC2:
	.string	"\033[32mINFO"
	.align	2
.LC3:
	.string	"%s (%d)[%s:%4d] %s\r\n\033[0m\r\n"
	.section	.text.TaskDHT11,"ax",@progbits
	.align	1
	.globl	TaskDHT11
	.type	TaskDHT11, @function
TaskDHT11:
.LFB72:
	.loc 1 59 1 is_stmt 1
	.cfi_startproc
.LVL8:
	.loc 1 60 5
	.loc 1 61 5
	.loc 1 63 5
	.loc 1 59 1 is_stmt 0
	addi	sp,sp,-128
	.cfi_def_cfa_offset 128
	sw	s0,120(sp)
	sw	s1,116(sp)
	sw	s2,112(sp)
	sw	s3,108(sp)
	sw	s4,104(sp)
	sw	s5,100(sp)
	sw	s6,96(sp)
	sw	ra,124(sp)
	.cfi_offset 8, -8
	.cfi_offset 9, -12
	.cfi_offset 18, -16
	.cfi_offset 19, -20
	.cfi_offset 20, -24
	.cfi_offset 21, -28
	.cfi_offset 22, -32
	.cfi_offset 1, -4
	addi	s0,sp,128
	.cfi_def_cfa 8, 0
	.loc 1 63 5
	call	dht11_basic_init
.LVL9:
.LBB2:
	.loc 1 71 23
	lui	s1,%hi(.LC0)
	.loc 1 79 77
	lui	s2,%hi(_fsymc_level_ble_slave)
	.loc 1 79 124
	lui	s3,%hi(_fsymf_level_ble_slavemain)
	.loc 1 79 158
	lui	s4,%hi(.LC1)
	lui	s5,%hi(.LC2)
	lui	s6,%hi(.LC3)
.L10:
.LBE2:
	.loc 1 65 5 is_stmt 1
	.loc 1 67 9
	.loc 1 67 13 is_stmt 0
	addi	a1,s0,-101
	addi	a0,s0,-100
	call	dht11_basic_read
.LVL10:
	.loc 1 67 12
	bne	a0,zero,.L6
.LBB3:
	.loc 1 69 13 is_stmt 1
	.loc 1 71 13
	.loc 1 71 23 is_stmt 0
	lbu	a6,-101(s0)
	flw	fa0,-100(s0)
	sw	a6,-116(s0)
	call	__extendsfdf2
.LVL11:
	lw	a6,-116(s0)
	mv	a4,a0
	mv	a5,a1
	addi	a2,s1,%lo(.LC0)
	li	a1,64
	addi	a0,s0,-96
	call	snprintf
.LVL12:
	.loc 1 76 13 is_stmt 1
	slli	a0,a0,16
.LVL13:
	addi	a1,s0,-96
	srli	a0,a0,16
	call	UUID1_SendNotify
.LVL14:
	.loc 1 79 13
	.loc 1 79 51
	.loc 1 79 56
	.loc 1 79 59 is_stmt 0
	lw	a4,%lo(_fsymc_level_ble_slave)(s2)
	li	a5,2
	bgtu	a4,a5,.L6
	.loc 1 79 104 discriminator 3
	lw	a4,%lo(_fsymf_level_ble_slavemain)(s3)
	bgtu	a4,a5,.L6
	.loc 1 79 158 is_stmt 1 discriminator 5
	.loc 1 79 230 is_stmt 0 discriminator 5
	call	xPortIsInsideInterrupt
.LVL15:
	.loc 1 79 158 discriminator 5
	beq	a0,zero,.L8
	.loc 1 79 259 discriminator 7
	call	xTaskGetTickCountFromISR
.LVL16:
.L12:
	.loc 1 79 290 discriminator 8
	mv	a2,a0
	.loc 1 79 158 discriminator 8
	addi	a5,s0,-96
	li	a4,79
	addi	a3,s4,%lo(.LC1)
	addi	a1,s5,%lo(.LC2)
	addi	a0,s6,%lo(.LC3)
	call	bl_printk
.LVL17:
	.loc 1 79 342 is_stmt 1 discriminator 8
	.loc 1 79 353 discriminator 8
.L6:
.LBE3:
	.loc 1 82 9
	li	a0,2000
	call	vTaskDelay
.LVL18:
	.loc 1 65 11
	.loc 1 67 12 is_stmt 0
	j	.L10
.L8:
.LBB4:
	.loc 1 79 290 discriminator 8
	call	xTaskGetTickCount
.LVL19:
	j	.L12
.LBE4:
	.cfi_endproc
.LFE72:
	.size	TaskDHT11, .-TaskDHT11
	.section	.text.proc_main_entry,"ax",@progbits
	.align	1
	.type	proc_main_entry, @function
proc_main_entry:
.LFB73:
	.loc 1 88 1 is_stmt 1
	.cfi_startproc
.LVL20:
	.loc 1 89 5
	.loc 1 88 1 is_stmt 0
	addi	sp,sp,-16
	.cfi_def_cfa_offset 16
	sw	s0,8(sp)
	sw	ra,12(sp)
	.cfi_offset 8, -8
	.cfi_offset 1, -4
	addi	s0,sp,16
	.cfi_def_cfa 8, 0
	.loc 1 89 5
	call	apps_ble_start
.LVL21:
	.loc 1 90 5 is_stmt 1
	.loc 1 91 1 is_stmt 0
	lw	s0,8(sp)
	.cfi_restore 8
	.cfi_def_cfa 2, 16
	lw	ra,12(sp)
	.cfi_restore 1
	.loc 1 90 5
	li	a0,0
	.loc 1 91 1
	addi	sp,sp,16
	.cfi_def_cfa_offset 0
	.loc 1 90 5
	tail	vTaskDelete
.LVL22:
	.cfi_endproc
.LFE73:
	.size	proc_main_entry, .-proc_main_entry
	.section	.rodata.main.str1.4,"aMS",@progbits,1
	.align	2
.LC4:
	.string	"[OS] Starting BLE + UART + DHT11...\r\n"
	.align	2
.LC5:
	.string	"TaskUart"
	.align	2
.LC6:
	.string	"TaskDHT11"
	.align	2
.LC7:
	.string	"main_entry"
	.section	.text.startup.main,"ax",@progbits
	.align	1
	.globl	main
	.type	main, @function
main:
.LFB74:
	.loc 1 95 1 is_stmt 1
	.cfi_startproc
	.loc 1 96 5
	.loc 1 95 1 is_stmt 0
	addi	sp,sp,-16
	.cfi_def_cfa_offset 16
	sw	ra,12(sp)
	sw	s0,8(sp)
	sw	s1,4(sp)
	.cfi_offset 1, -4
	.cfi_offset 8, -8
	.cfi_offset 9, -12
	addi	s0,sp,16
	.cfi_def_cfa 8, 0
	.loc 1 96 5
	call	bl_sys_init
.LVL23:
	.loc 1 97 5 is_stmt 1
	lui	a0,%hi(.LC4)
	addi	a0,a0,%lo(.LC4)
	call	puts
.LVL24:
	.loc 1 99 5
	li	s1,4096
	lui	a1,%hi(.LC5)
	lui	a0,%hi(TaskUart)
	addi	a2,s1,-2048
	li	a5,0
	li	a4,15
	li	a3,0
	addi	a1,a1,%lo(.LC5)
	addi	a0,a0,%lo(TaskUart)
	call	xTaskCreate
.LVL25:
	.loc 1 100 5
	lui	a1,%hi(.LC6)
	lui	a0,%hi(TaskDHT11)
	addi	a2,s1,-2048
	li	a5,0
	li	a4,15
	li	a3,0
	addi	a1,a1,%lo(.LC6)
	addi	a0,a0,%lo(TaskDHT11)
	call	xTaskCreate
.LVL26:
	.loc 1 101 5
	.loc 1 102 1 is_stmt 0
	lw	s0,8(sp)
	.cfi_restore 8
	.cfi_def_cfa 2, 16
	lw	ra,12(sp)
	.cfi_restore 1
	lw	s1,4(sp)
	.cfi_restore 9
	.loc 1 101 5
	lui	a1,%hi(.LC7)
	lui	a0,%hi(proc_main_entry)
	.loc 1 102 1
	.loc 1 101 5
	li	a5,0
	li	a4,15
	li	a3,0
	li	a2,1024
	addi	a1,a1,%lo(.LC7)
	addi	a0,a0,%lo(proc_main_entry)
	.loc 1 102 1
	addi	sp,sp,16
	.cfi_def_cfa_offset 0
	.loc 1 101 5
	tail	xTaskCreate
.LVL27:
	.cfi_endproc
.LFE74:
	.size	main, .-main
	.globl	uart_dev_log
	.globl	_fsymf_info_ble_slavemain
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC8:
	.string	"ble_slave.main"
	.comm	_fsymf_level_ble_slavemain,4,4
	.align	2
.LC9:
	.string	"ble_slave"
	.weak	_fsymc_level_ble_slave
	.section	.data.uart_dev_log,"aw"
	.align	2
	.set	.LANCHOR0,. + 0
	.type	uart_dev_log, @object
	.size	uart_dev_log, 80
uart_dev_log:
	.zero	4
	.byte	0
	.byte	16
	.byte	7
	.byte	-1
	.byte	-1
	.zero	3
	.word	115200
	.word	3
	.word	0
	.word	0
	.zero	4
	.word	0
	.zero	44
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
	.word	.LC9
	.section	.static_blogfile_code.ble_slavemain,"a"
	.align	2
	.type	_fsymf_info_ble_slavemain, @object
	.size	_fsymf_info_ble_slavemain, 8
_fsymf_info_ble_slavemain:
	.word	_fsymf_level_ble_slavemain
	.word	.LC8
	.text
.Letext0:
	.file 2 "c:\\msys64\\home\\ridb4\\ai-thinker-wb2\\toolchain\\riscv\\msys\\lib\\gcc\\riscv64-unknown-elf\\10.2.0\\include\\stdint-gcc.h"
	.file 3 "C:/msys64/home/ridb4/Ai-Thinker-WB2/components/platform/soc/bl602/freertos_riscv_ram/portable/GCC/RISC-V/portmacro.h"
	.file 4 "C:/msys64/home/ridb4/Ai-Thinker-WB2/components/platform/hosal/include/hosal_dma.h"
	.file 5 "C:/msys64/home/ridb4/Ai-Thinker-WB2/components/platform/hosal/include/hosal_uart.h"
	.file 6 "C:/msys64/home/ridb4/Ai-Thinker-WB2/components/stage/blog/blog_type.h"
	.file 7 "C:/msys64/home/ridb4/Ai-Thinker-WB2/components/stage/blog/blog.h"
	.file 8 "C:/msys64/home/ridb4/Ai-Thinker-WB2/components/network/ble/blestack/src/port/include/zephyr.h"
	.file 9 "C:/msys64/home/ridb4/Ai-Thinker-WB2/components/network/ble/blestack/src/include/bluetooth/gatt.h"
	.file 10 "C:/msys64/home/ridb4/Ai-Thinker-WB2/components/platform/hosal/bl602_hal/bl_sys.h"
	.file 11 "c:\\msys64\\home\\ridb4\\ai-thinker-wb2\\toolchain\\riscv\\msys\\riscv64-unknown-elf\\include\\stdio.h"
	.file 12 "C:/msys64/home/ridb4/Ai-Thinker-WB2/components/platform/soc/bl602/freertos_riscv_ram/config/task.h"
	.file 13 "C:/msys64/home/ridb4/Ai-Thinker-WB2/applications/wifi/ble_slave/ble_slave/ble_interface.h"
	.file 14 "C:/msys64/home/ridb4/Ai-Thinker-WB2/components/utils/include/utils_log.h"
	.file 15 "C:/msys64/home/ridb4/Ai-Thinker-WB2/applications/wifi/ble_slave/ble_slave/driver_dht11_basic.h"
	.file 16 "<built-in>"
	.section	.debug_info,"",@progbits
.Ldebug_info0:
	.4byte	0x8c3
	.2byte	0x4
	.4byte	.Ldebug_abbrev0
	.byte	0x4
	.byte	0x1
	.4byte	.LASF123
	.byte	0xc
	.4byte	.LASF124
	.4byte	.LASF125
	.4byte	.Ldebug_ranges0+0x20
	.4byte	0
	.4byte	.Ldebug_line0
	.byte	0x2
	.byte	0x4
	.byte	0x5
	.string	"int"
	.byte	0x3
	.byte	0x4
	.byte	0x7
	.4byte	.LASF0
	.byte	0x3
	.byte	0x1
	.byte	0x6
	.4byte	.LASF1
	.byte	0x3
	.byte	0x2
	.byte	0x5
	.4byte	.LASF2
	.byte	0x3
	.byte	0x4
	.byte	0x5
	.4byte	.LASF3
	.byte	0x3
	.byte	0x8
	.byte	0x5
	.4byte	.LASF4
	.byte	0x4
	.4byte	.LASF7
	.byte	0x2
	.byte	0x2e
	.byte	0x17
	.4byte	0x5b
	.byte	0x3
	.byte	0x1
	.byte	0x8
	.4byte	.LASF5
	.byte	0x3
	.byte	0x2
	.byte	0x7
	.4byte	.LASF6
	.byte	0x4
	.4byte	.LASF8
	.byte	0x2
	.byte	0x34
	.byte	0x1b
	.4byte	0x7a
	.byte	0x5
	.4byte	0x69
	.byte	0x3
	.byte	0x4
	.byte	0x7
	.4byte	.LASF9
	.byte	0x3
	.byte	0x8
	.byte	0x7
	.4byte	.LASF10
	.byte	0x6
	.byte	0x4
	.byte	0x4
	.4byte	.LASF11
	.byte	0x3
	.byte	0x41
	.byte	0x12
	.4byte	0x69
	.byte	0x3
	.byte	0x1
	.byte	0x8
	.4byte	.LASF12
	.byte	0x7
	.byte	0x4
	.4byte	0x96
	.byte	0x8
	.4byte	0x25
	.4byte	0xb2
	.byte	0x9
	.4byte	0x88
	.byte	0
	.byte	0x4
	.4byte	.LASF13
	.byte	0x4
	.byte	0x38
	.byte	0xd
	.4byte	0x25
	.byte	0x4
	.4byte	.LASF14
	.byte	0x5
	.byte	0x3e
	.byte	0xf
	.4byte	0xca
	.byte	0x7
	.byte	0x4
	.4byte	0xa3
	.byte	0xa
	.byte	0x7
	.byte	0x4
	.4byte	0x2c
	.byte	0x5
	.byte	0x43
	.byte	0xe
	.4byte	0xfd
	.byte	0xb
	.4byte	.LASF15
	.byte	0
	.byte	0xb
	.4byte	.LASF16
	.byte	0x1
	.byte	0xb
	.4byte	.LASF17
	.byte	0x2
	.byte	0xb
	.4byte	.LASF18
	.byte	0x3
	.byte	0xb
	.4byte	.LASF19
	.byte	0x4
	.byte	0
	.byte	0x4
	.4byte	.LASF20
	.byte	0x5
	.byte	0x49
	.byte	0x3
	.4byte	0xd0
	.byte	0xa
	.byte	0x7
	.byte	0x4
	.4byte	0x2c
	.byte	0x5
	.byte	0x4e
	.byte	0xe
	.4byte	0x12a
	.byte	0xb
	.4byte	.LASF21
	.byte	0
	.byte	0xb
	.4byte	.LASF22
	.byte	0x1
	.byte	0xb
	.4byte	.LASF23
	.byte	0x2
	.byte	0
	.byte	0x4
	.4byte	.LASF24
	.byte	0x5
	.byte	0x52
	.byte	0x3
	.4byte	0x109
	.byte	0xa
	.byte	0x7
	.byte	0x4
	.4byte	0x2c
	.byte	0x5
	.byte	0x57
	.byte	0xe
	.4byte	0x15d
	.byte	0xb
	.4byte	.LASF25
	.byte	0
	.byte	0xb
	.4byte	.LASF26
	.byte	0x1
	.byte	0xb
	.4byte	.LASF27
	.byte	0x2
	.byte	0xb
	.4byte	.LASF28
	.byte	0x3
	.byte	0
	.byte	0x4
	.4byte	.LASF29
	.byte	0x5
	.byte	0x5c
	.byte	0x3
	.4byte	0x136
	.byte	0xa
	.byte	0x7
	.byte	0x4
	.4byte	0x2c
	.byte	0x5
	.byte	0x61
	.byte	0xe
	.4byte	0x18a
	.byte	0xb
	.4byte	.LASF30
	.byte	0
	.byte	0xb
	.4byte	.LASF31
	.byte	0x1
	.byte	0xb
	.4byte	.LASF32
	.byte	0x2
	.byte	0
	.byte	0x4
	.4byte	.LASF33
	.byte	0x5
	.byte	0x65
	.byte	0x3
	.4byte	0x169
	.byte	0xa
	.byte	0x7
	.byte	0x4
	.4byte	0x2c
	.byte	0x5
	.byte	0x6a
	.byte	0xe
	.4byte	0x1bd
	.byte	0xb
	.4byte	.LASF34
	.byte	0
	.byte	0xb
	.4byte	.LASF35
	.byte	0x1
	.byte	0xb
	.4byte	.LASF36
	.byte	0x2
	.byte	0xb
	.4byte	.LASF37
	.byte	0x3
	.byte	0
	.byte	0x4
	.4byte	.LASF38
	.byte	0x5
	.byte	0x6f
	.byte	0x3
	.4byte	0x196
	.byte	0xc
	.byte	0x20
	.byte	0x5
	.byte	0x82
	.byte	0x9
	.4byte	0x262
	.byte	0xd
	.4byte	.LASF39
	.byte	0x5
	.byte	0x83
	.byte	0xd
	.4byte	0x4f
	.byte	0
	.byte	0xd
	.4byte	.LASF40
	.byte	0x5
	.byte	0x84
	.byte	0xd
	.4byte	0x4f
	.byte	0x1
	.byte	0xd
	.4byte	.LASF41
	.byte	0x5
	.byte	0x85
	.byte	0xd
	.4byte	0x4f
	.byte	0x2
	.byte	0xd
	.4byte	.LASF42
	.byte	0x5
	.byte	0x86
	.byte	0xd
	.4byte	0x4f
	.byte	0x3
	.byte	0xd
	.4byte	.LASF43
	.byte	0x5
	.byte	0x87
	.byte	0xd
	.4byte	0x4f
	.byte	0x4
	.byte	0xd
	.4byte	.LASF44
	.byte	0x5
	.byte	0x88
	.byte	0xe
	.4byte	0x69
	.byte	0x8
	.byte	0xd
	.4byte	.LASF45
	.byte	0x5
	.byte	0x89
	.byte	0x1d
	.4byte	0xfd
	.byte	0xc
	.byte	0xd
	.4byte	.LASF46
	.byte	0x5
	.byte	0x8a
	.byte	0x19
	.4byte	0x18a
	.byte	0x10
	.byte	0xd
	.4byte	.LASF47
	.byte	0x5
	.byte	0x8b
	.byte	0x1c
	.4byte	0x12a
	.byte	0x14
	.byte	0xd
	.4byte	.LASF48
	.byte	0x5
	.byte	0x8c
	.byte	0x1f
	.4byte	0x15d
	.byte	0x18
	.byte	0xd
	.4byte	.LASF49
	.byte	0x5
	.byte	0x8d
	.byte	0x17
	.4byte	0x1bd
	.byte	0x1c
	.byte	0
	.byte	0x4
	.4byte	.LASF50
	.byte	0x5
	.byte	0x8e
	.byte	0x3
	.4byte	0x1c9
	.byte	0xc
	.byte	0x50
	.byte	0x5
	.byte	0x93
	.byte	0x9
	.4byte	0x321
	.byte	0xd
	.4byte	.LASF51
	.byte	0x5
	.byte	0x94
	.byte	0xd
	.4byte	0x4f
	.byte	0
	.byte	0xd
	.4byte	.LASF52
	.byte	0x5
	.byte	0x95
	.byte	0x19
	.4byte	0x262
	.byte	0x4
	.byte	0xd
	.4byte	.LASF53
	.byte	0x5
	.byte	0x96
	.byte	0x1b
	.4byte	0xbe
	.byte	0x24
	.byte	0xd
	.4byte	.LASF54
	.byte	0x5
	.byte	0x97
	.byte	0xb
	.4byte	0x88
	.byte	0x28
	.byte	0xd
	.4byte	.LASF55
	.byte	0x5
	.byte	0x98
	.byte	0x1b
	.4byte	0xbe
	.byte	0x2c
	.byte	0xd
	.4byte	.LASF56
	.byte	0x5
	.byte	0x99
	.byte	0xb
	.4byte	0x88
	.byte	0x30
	.byte	0xd
	.4byte	.LASF57
	.byte	0x5
	.byte	0x9a
	.byte	0x1b
	.4byte	0xbe
	.byte	0x34
	.byte	0xd
	.4byte	.LASF58
	.byte	0x5
	.byte	0x9b
	.byte	0xb
	.4byte	0x88
	.byte	0x38
	.byte	0xd
	.4byte	.LASF59
	.byte	0x5
	.byte	0x9c
	.byte	0x1b
	.4byte	0xbe
	.byte	0x3c
	.byte	0xd
	.4byte	.LASF60
	.byte	0x5
	.byte	0x9d
	.byte	0xb
	.4byte	0x88
	.byte	0x40
	.byte	0xd
	.4byte	.LASF61
	.byte	0x5
	.byte	0x9e
	.byte	0x16
	.4byte	0xb2
	.byte	0x44
	.byte	0xd
	.4byte	.LASF62
	.byte	0x5
	.byte	0x9f
	.byte	0x16
	.4byte	0xb2
	.byte	0x48
	.byte	0xd
	.4byte	.LASF63
	.byte	0x5
	.byte	0xa0
	.byte	0xb
	.4byte	0x88
	.byte	0x4c
	.byte	0
	.byte	0x4
	.4byte	.LASF64
	.byte	0x5
	.byte	0xa1
	.byte	0x3
	.4byte	0x26e
	.byte	0xe
	.4byte	.LASF81
	.byte	0x7
	.byte	0x4
	.4byte	0x2c
	.byte	0x6
	.byte	0x22
	.byte	0xe
	.4byte	0x36a
	.byte	0xb
	.4byte	.LASF65
	.byte	0
	.byte	0xb
	.4byte	.LASF66
	.byte	0x1
	.byte	0xb
	.4byte	.LASF67
	.byte	0x2
	.byte	0xb
	.4byte	.LASF68
	.byte	0x3
	.byte	0xb
	.4byte	.LASF69
	.byte	0x4
	.byte	0xb
	.4byte	.LASF70
	.byte	0x5
	.byte	0xb
	.4byte	.LASF71
	.byte	0x6
	.byte	0
	.byte	0x4
	.4byte	.LASF72
	.byte	0x6
	.byte	0x2a
	.byte	0x3
	.4byte	0x32d
	.byte	0xf
	.4byte	.LASF126
	.byte	0x8
	.byte	0x6
	.byte	0x2c
	.byte	0x10
	.4byte	0x39e
	.byte	0xd
	.4byte	.LASF73
	.byte	0x6
	.byte	0x2d
	.byte	0x13
	.4byte	0x39e
	.byte	0
	.byte	0xd
	.4byte	.LASF74
	.byte	0x6
	.byte	0x2e
	.byte	0xb
	.4byte	0x9d
	.byte	0x4
	.byte	0
	.byte	0x7
	.byte	0x4
	.4byte	0x36a
	.byte	0x4
	.4byte	.LASF75
	.byte	0x6
	.byte	0x2f
	.byte	0x3
	.4byte	0x376
	.byte	0x5
	.4byte	0x3a4
	.byte	0x10
	.4byte	.LASF76
	.byte	0x7
	.byte	0x38
	.byte	0x1b
	.4byte	0x75
	.byte	0x5
	.byte	0x3
	.4byte	BLOG_HARD_DECLARE_DISABLE
	.byte	0x11
	.4byte	.LASF78
	.byte	0x7
	.byte	0x45
	.byte	0x12
	.4byte	0x36a
	.byte	0x5
	.byte	0x3
	.4byte	_fsymc_level_ble_slave
	.byte	0x10
	.4byte	.LASF77
	.byte	0x7
	.byte	0x46
	.byte	0x1e
	.4byte	0x3b0
	.byte	0x5
	.byte	0x3
	.4byte	_fsymc_info_ble_slave
	.byte	0x11
	.4byte	.LASF79
	.byte	0x7
	.byte	0x53
	.byte	0x12
	.4byte	0x36a
	.byte	0x5
	.byte	0x3
	.4byte	_fsymf_level_ble_slavemain
	.byte	0x11
	.4byte	.LASF80
	.byte	0x7
	.byte	0x54
	.byte	0x17
	.4byte	0x3b0
	.byte	0x5
	.byte	0x3
	.4byte	_fsymf_info_ble_slavemain
	.byte	0xe
	.4byte	.LASF82
	.byte	0x7
	.byte	0x4
	.4byte	0x2c
	.byte	0x8
	.byte	0x36
	.byte	0x6
	.4byte	0x440
	.byte	0xb
	.4byte	.LASF83
	.byte	0
	.byte	0xb
	.4byte	.LASF84
	.byte	0x1
	.byte	0xb
	.4byte	.LASF85
	.byte	0x2
	.byte	0xb
	.4byte	.LASF86
	.byte	0x3
	.byte	0xb
	.4byte	.LASF87
	.byte	0x4
	.byte	0
	.byte	0xe
	.4byte	.LASF88
	.byte	0x7
	.byte	0x4
	.4byte	0x2c
	.byte	0x8
	.byte	0x40
	.byte	0x6
	.4byte	0x471
	.byte	0xb
	.4byte	.LASF89
	.byte	0
	.byte	0xb
	.4byte	.LASF90
	.byte	0x1
	.byte	0xb
	.4byte	.LASF91
	.byte	0x2
	.byte	0xb
	.4byte	.LASF92
	.byte	0x3
	.byte	0xb
	.4byte	.LASF93
	.byte	0x4
	.byte	0
	.byte	0x3
	.byte	0x1
	.byte	0x2
	.4byte	.LASF94
	.byte	0x12
	.byte	0x7
	.byte	0x4
	.4byte	0x2c
	.byte	0x9
	.2byte	0x50e
	.byte	0x6
	.4byte	0x49a
	.byte	0xb
	.4byte	.LASF95
	.byte	0
	.byte	0xb
	.4byte	.LASF96
	.byte	0x1
	.byte	0xb
	.4byte	.LASF97
	.byte	0x2
	.byte	0
	.byte	0x3
	.byte	0x4
	.byte	0x4
	.4byte	.LASF98
	.byte	0x11
	.4byte	.LASF99
	.byte	0x1
	.byte	0x15
	.byte	0x12
	.4byte	0x321
	.byte	0x5
	.byte	0x3
	.4byte	uart_dev_log
	.byte	0x13
	.4byte	.LASF127
	.byte	0x1
	.byte	0x5e
	.byte	0x6
	.4byte	.LFB74
	.4byte	.LFE74-.LFB74
	.byte	0x1
	.byte	0x9c
	.4byte	0x588
	.byte	0x14
	.4byte	.LVL23
	.4byte	0x7eb
	.byte	0x15
	.4byte	.LVL24
	.4byte	0x7f7
	.4byte	0x4e9
	.byte	0x16
	.byte	0x1
	.byte	0x5a
	.byte	0x5
	.byte	0x3
	.4byte	.LC4
	.byte	0
	.byte	0x15
	.4byte	.LVL25
	.4byte	0x803
	.4byte	0x51f
	.byte	0x16
	.byte	0x1
	.byte	0x5a
	.byte	0x5
	.byte	0x3
	.4byte	TaskUart
	.byte	0x16
	.byte	0x1
	.byte	0x5b
	.byte	0x5
	.byte	0x3
	.4byte	.LC5
	.byte	0x16
	.byte	0x1
	.byte	0x5c
	.byte	0x3
	.byte	0x79
	.byte	0x80,0x70
	.byte	0x16
	.byte	0x1
	.byte	0x5d
	.byte	0x1
	.byte	0x30
	.byte	0x16
	.byte	0x1
	.byte	0x5e
	.byte	0x1
	.byte	0x3f
	.byte	0x16
	.byte	0x1
	.byte	0x5f
	.byte	0x1
	.byte	0x30
	.byte	0
	.byte	0x15
	.4byte	.LVL26
	.4byte	0x803
	.4byte	0x555
	.byte	0x16
	.byte	0x1
	.byte	0x5a
	.byte	0x5
	.byte	0x3
	.4byte	TaskDHT11
	.byte	0x16
	.byte	0x1
	.byte	0x5b
	.byte	0x5
	.byte	0x3
	.4byte	.LC6
	.byte	0x16
	.byte	0x1
	.byte	0x5c
	.byte	0x3
	.byte	0x79
	.byte	0x80,0x70
	.byte	0x16
	.byte	0x1
	.byte	0x5d
	.byte	0x1
	.byte	0x30
	.byte	0x16
	.byte	0x1
	.byte	0x5e
	.byte	0x1
	.byte	0x3f
	.byte	0x16
	.byte	0x1
	.byte	0x5f
	.byte	0x1
	.byte	0x30
	.byte	0
	.byte	0x17
	.4byte	.LVL27
	.4byte	0x803
	.byte	0x16
	.byte	0x1
	.byte	0x5a
	.byte	0x5
	.byte	0x3
	.4byte	proc_main_entry
	.byte	0x16
	.byte	0x1
	.byte	0x5b
	.byte	0x5
	.byte	0x3
	.4byte	.LC7
	.byte	0x16
	.byte	0x1
	.byte	0x5c
	.byte	0x3
	.byte	0xa
	.2byte	0x400
	.byte	0x16
	.byte	0x1
	.byte	0x5d
	.byte	0x1
	.byte	0x30
	.byte	0x16
	.byte	0x1
	.byte	0x5e
	.byte	0x1
	.byte	0x3f
	.byte	0x16
	.byte	0x1
	.byte	0x5f
	.byte	0x1
	.byte	0x30
	.byte	0
	.byte	0
	.byte	0x18
	.4byte	.LASF128
	.byte	0x1
	.byte	0x57
	.byte	0xd
	.4byte	.LFB73
	.4byte	.LFE73-.LFB73
	.byte	0x1
	.byte	0x9c
	.4byte	0x5c7
	.byte	0x19
	.4byte	.LASF100
	.byte	0x1
	.byte	0x57
	.byte	0x23
	.4byte	0x88
	.4byte	.LLST4
	.byte	0x14
	.4byte	.LVL21
	.4byte	0x810
	.byte	0x17
	.4byte	.LVL22
	.4byte	0x81c
	.byte	0x16
	.byte	0x1
	.byte	0x5a
	.byte	0x1
	.byte	0x30
	.byte	0
	.byte	0
	.byte	0x1a
	.4byte	.LASF104
	.byte	0x1
	.byte	0x3a
	.byte	0x6
	.4byte	.LFB72
	.4byte	.LFE72-.LFB72
	.byte	0x1
	.byte	0x9c
	.4byte	0x709
	.byte	0x19
	.4byte	.LASF101
	.byte	0x1
	.byte	0x3a
	.byte	0x16
	.4byte	0x88
	.4byte	.LLST2
	.byte	0x10
	.4byte	.LASF102
	.byte	0x1
	.byte	0x3c
	.byte	0xb
	.4byte	0x49a
	.byte	0x3
	.byte	0x91
	.byte	0x9c,0x7f
	.byte	0x10
	.4byte	.LASF103
	.byte	0x1
	.byte	0x3d
	.byte	0xd
	.4byte	0x4f
	.byte	0x3
	.byte	0x91
	.byte	0x9b,0x7f
	.byte	0x1b
	.4byte	.Ldebug_ranges0+0
	.4byte	0x6d2
	.byte	0x1c
	.string	"msg"
	.byte	0x1
	.byte	0x45
	.byte	0x12
	.4byte	0x709
	.byte	0x3
	.byte	0x91
	.byte	0xa0,0x7f
	.byte	0x1d
	.string	"len"
	.byte	0x1
	.byte	0x47
	.byte	0x11
	.4byte	0x25
	.4byte	.LLST3
	.byte	0x14
	.4byte	.LVL11
	.4byte	0x829
	.byte	0x15
	.4byte	.LVL12
	.4byte	0x832
	.4byte	0x66b
	.byte	0x16
	.byte	0x1
	.byte	0x5a
	.byte	0x3
	.byte	0x78
	.byte	0xa0,0x7f
	.byte	0x16
	.byte	0x1
	.byte	0x5b
	.byte	0x2
	.byte	0x8
	.byte	0x40
	.byte	0x16
	.byte	0x1
	.byte	0x5c
	.byte	0x5
	.byte	0x3
	.4byte	.LC0
	.byte	0x16
	.byte	0x1
	.byte	0x60
	.byte	0x4
	.byte	0x78
	.byte	0x8c,0x7f
	.byte	0x6
	.byte	0
	.byte	0x15
	.4byte	.LVL14
	.4byte	0x83f
	.4byte	0x680
	.byte	0x16
	.byte	0x1
	.byte	0x5b
	.byte	0x3
	.byte	0x78
	.byte	0xa0,0x7f
	.byte	0
	.byte	0x14
	.4byte	.LVL15
	.4byte	0x84b
	.byte	0x14
	.4byte	.LVL16
	.4byte	0x857
	.byte	0x15
	.4byte	.LVL17
	.4byte	0x864
	.4byte	0x6c8
	.byte	0x16
	.byte	0x1
	.byte	0x5a
	.byte	0x5
	.byte	0x3
	.4byte	.LC3
	.byte	0x16
	.byte	0x1
	.byte	0x5b
	.byte	0x5
	.byte	0x3
	.4byte	.LC2
	.byte	0x16
	.byte	0x1
	.byte	0x5d
	.byte	0x5
	.byte	0x3
	.4byte	.LC1
	.byte	0x16
	.byte	0x1
	.byte	0x5e
	.byte	0x2
	.byte	0x8
	.byte	0x4f
	.byte	0x16
	.byte	0x1
	.byte	0x5f
	.byte	0x3
	.byte	0x78
	.byte	0xa0,0x7f
	.byte	0
	.byte	0x14
	.4byte	.LVL19
	.4byte	0x870
	.byte	0
	.byte	0x14
	.4byte	.LVL9
	.4byte	0x87d
	.byte	0x15
	.4byte	.LVL10
	.4byte	0x889
	.4byte	0x6f7
	.byte	0x16
	.byte	0x1
	.byte	0x5a
	.byte	0x3
	.byte	0x78
	.byte	0x9c,0x7f
	.byte	0x16
	.byte	0x1
	.byte	0x5b
	.byte	0x3
	.byte	0x78
	.byte	0x9b,0x7f
	.byte	0
	.byte	0x1e
	.4byte	.LVL18
	.4byte	0x895
	.byte	0x16
	.byte	0x1
	.byte	0x5a
	.byte	0x3
	.byte	0xa
	.2byte	0x7d0
	.byte	0
	.byte	0
	.byte	0x1f
	.4byte	0x96
	.4byte	0x719
	.byte	0x20
	.4byte	0x2c
	.byte	0x3f
	.byte	0
	.byte	0x1a
	.4byte	.LASF105
	.byte	0x1
	.byte	0x25
	.byte	0x6
	.4byte	.LFB71
	.4byte	.LFE71-.LFB71
	.byte	0x1
	.byte	0x9c
	.4byte	0x7db
	.byte	0x19
	.4byte	.LASF101
	.byte	0x1
	.byte	0x25
	.byte	0x15
	.4byte	0x88
	.4byte	.LLST0
	.byte	0x10
	.4byte	.LASF106
	.byte	0x1
	.byte	0x27
	.byte	0xd
	.4byte	0x7db
	.byte	0x2
	.byte	0x91
	.byte	0x50
	.byte	0x1d
	.string	"ret"
	.byte	0x1
	.byte	0x28
	.byte	0x9
	.4byte	0x25
	.4byte	.LLST1
	.byte	0x15
	.4byte	.LVL2
	.4byte	0x8a2
	.4byte	0x77c
	.byte	0x16
	.byte	0x1
	.byte	0x5a
	.byte	0x2
	.byte	0x78
	.byte	0x54
	.byte	0x16
	.byte	0x1
	.byte	0x5b
	.byte	0x1
	.byte	0x30
	.byte	0x16
	.byte	0x1
	.byte	0x5c
	.byte	0x1
	.byte	0x4c
	.byte	0
	.byte	0x15
	.4byte	.LVL3
	.4byte	0x8ad
	.4byte	0x793
	.byte	0x16
	.byte	0x1
	.byte	0x5a
	.byte	0x5
	.byte	0x3
	.4byte	.LANCHOR0
	.byte	0
	.byte	0x15
	.4byte	.LVL4
	.4byte	0x8b9
	.4byte	0x7b6
	.byte	0x16
	.byte	0x1
	.byte	0x5a
	.byte	0x5
	.byte	0x3
	.4byte	.LANCHOR0
	.byte	0x16
	.byte	0x1
	.byte	0x5b
	.byte	0x2
	.byte	0x78
	.byte	0x50
	.byte	0x16
	.byte	0x1
	.byte	0x5c
	.byte	0x2
	.byte	0x8
	.byte	0x20
	.byte	0
	.byte	0x15
	.4byte	.LVL6
	.4byte	0x83f
	.4byte	0x7ca
	.byte	0x16
	.byte	0x1
	.byte	0x5b
	.byte	0x2
	.byte	0x78
	.byte	0x50
	.byte	0
	.byte	0x1e
	.4byte	.LVL7
	.4byte	0x895
	.byte	0x16
	.byte	0x1
	.byte	0x5a
	.byte	0x2
	.byte	0x8
	.byte	0x32
	.byte	0
	.byte	0
	.byte	0x1f
	.4byte	0x4f
	.4byte	0x7eb
	.byte	0x20
	.4byte	0x2c
	.byte	0x1f
	.byte	0
	.byte	0x21
	.4byte	.LASF107
	.4byte	.LASF107
	.byte	0xa
	.byte	0x19
	.byte	0x5
	.byte	0x21
	.4byte	.LASF108
	.4byte	.LASF108
	.byte	0xb
	.byte	0xdd
	.byte	0x5
	.byte	0x22
	.4byte	.LASF109
	.4byte	.LASF109
	.byte	0xc
	.2byte	0x14a
	.byte	0xd
	.byte	0x21
	.4byte	.LASF110
	.4byte	.LASF110
	.byte	0xd
	.byte	0x1d
	.byte	0x6
	.byte	0x22
	.4byte	.LASF111
	.4byte	.LASF111
	.byte	0xc
	.2byte	0x2c2
	.byte	0x6
	.byte	0x23
	.4byte	.LASF129
	.4byte	.LASF129
	.byte	0x22
	.4byte	.LASF112
	.4byte	.LASF112
	.byte	0xb
	.2byte	0x10a
	.byte	0x5
	.byte	0x21
	.4byte	.LASF113
	.4byte	.LASF113
	.byte	0xd
	.byte	0x17
	.byte	0x5
	.byte	0x21
	.4byte	.LASF114
	.4byte	.LASF114
	.byte	0x3
	.byte	0x98
	.byte	0xc
	.byte	0x22
	.4byte	.LASF115
	.4byte	.LASF115
	.byte	0xc
	.2byte	0x558
	.byte	0xc
	.byte	0x21
	.4byte	.LASF116
	.4byte	.LASF116
	.byte	0xe
	.byte	0x81
	.byte	0x6
	.byte	0x22
	.4byte	.LASF117
	.4byte	.LASF117
	.byte	0xc
	.2byte	0x547
	.byte	0xc
	.byte	0x21
	.4byte	.LASF118
	.4byte	.LASF118
	.byte	0xf
	.byte	0x3d
	.byte	0x9
	.byte	0x21
	.4byte	.LASF119
	.4byte	.LASF119
	.byte	0xf
	.byte	0x51
	.byte	0x9
	.byte	0x22
	.4byte	.LASF120
	.4byte	.LASF120
	.byte	0xc
	.2byte	0x2f6
	.byte	0x6
	.byte	0x24
	.4byte	.LASF130
	.4byte	.LASF131
	.byte	0x10
	.byte	0
	.byte	0x21
	.4byte	.LASF121
	.4byte	.LASF121
	.byte	0x5
	.byte	0xe8
	.byte	0x5
	.byte	0x22
	.4byte	.LASF122
	.4byte	.LASF122
	.byte	0x5
	.2byte	0x103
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
	.byte	0x8
	.byte	0
	.byte	0
	.byte	0x3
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
	.byte	0x4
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
	.byte	0x5
	.byte	0x26
	.byte	0
	.byte	0x49
	.byte	0x13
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
	.byte	0x9
	.byte	0x5
	.byte	0
	.byte	0x49
	.byte	0x13
	.byte	0
	.byte	0
	.byte	0xa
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
	.byte	0xb
	.byte	0x28
	.byte	0
	.byte	0x3
	.byte	0xe
	.byte	0x1c
	.byte	0xb
	.byte	0
	.byte	0
	.byte	0xc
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
	.byte	0xd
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
	.byte	0xe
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
	.byte	0xf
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
	.byte	0x2
	.byte	0x18
	.byte	0
	.byte	0
	.byte	0x11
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
	.byte	0x12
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
	.byte	0x5
	.byte	0x39
	.byte	0xb
	.byte	0x1
	.byte	0x13
	.byte	0
	.byte	0
	.byte	0x13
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
	.byte	0x14
	.byte	0x89,0x82,0x1
	.byte	0
	.byte	0x11
	.byte	0x1
	.byte	0x31
	.byte	0x13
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
	.byte	0x1
	.byte	0x11
	.byte	0x1
	.byte	0x95,0x42
	.byte	0x19
	.byte	0x31
	.byte	0x13
	.byte	0
	.byte	0
	.byte	0x18
	.byte	0x2e
	.byte	0x1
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
	.byte	0x19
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
	.byte	0x1a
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
	.byte	0x1b
	.byte	0xb
	.byte	0x1
	.byte	0x55
	.byte	0x17
	.byte	0x1
	.byte	0x13
	.byte	0
	.byte	0
	.byte	0x1c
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
	.byte	0x1d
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
	.byte	0x1e
	.byte	0x89,0x82,0x1
	.byte	0x1
	.byte	0x11
	.byte	0x1
	.byte	0x31
	.byte	0x13
	.byte	0
	.byte	0
	.byte	0x1f
	.byte	0x1
	.byte	0x1
	.byte	0x49
	.byte	0x13
	.byte	0x1
	.byte	0x13
	.byte	0
	.byte	0
	.byte	0x20
	.byte	0x21
	.byte	0
	.byte	0x49
	.byte	0x13
	.byte	0x2f
	.byte	0xb
	.byte	0
	.byte	0
	.byte	0x21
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
	.byte	0x22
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
	.byte	0x23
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
	.byte	0
	.byte	0
	.byte	0x24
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
	.byte	0
	.byte	0
	.byte	0
	.section	.debug_loc,"",@progbits
.Ldebug_loc0:
.LLST4:
	.4byte	.LVL20
	.4byte	.LVL21-1
	.2byte	0x1
	.byte	0x5a
	.4byte	.LVL21-1
	.4byte	.LFE73
	.2byte	0x4
	.byte	0xf3
	.byte	0x1
	.byte	0x5a
	.byte	0x9f
	.4byte	0
	.4byte	0
.LLST2:
	.4byte	.LVL8
	.4byte	.LVL9-1
	.2byte	0x1
	.byte	0x5a
	.4byte	.LVL9-1
	.4byte	.LFE72
	.2byte	0x4
	.byte	0xf3
	.byte	0x1
	.byte	0x5a
	.byte	0x9f
	.4byte	0
	.4byte	0
.LLST3:
	.4byte	.LVL12
	.4byte	.LVL13
	.2byte	0x1
	.byte	0x5a
	.4byte	0
	.4byte	0
.LLST0:
	.4byte	.LVL0
	.4byte	.LVL1
	.2byte	0x1
	.byte	0x5a
	.4byte	.LVL1
	.4byte	.LFE71
	.2byte	0x4
	.byte	0xf3
	.byte	0x1
	.byte	0x5a
	.byte	0x9f
	.4byte	0
	.4byte	0
.LLST1:
	.4byte	.LVL4
	.4byte	.LVL5
	.2byte	0x1
	.byte	0x5a
	.4byte	0
	.4byte	0
	.section	.debug_aranges,"",@progbits
	.4byte	0x34
	.2byte	0x2
	.4byte	.Ldebug_info0
	.byte	0x4
	.byte	0
	.2byte	0
	.2byte	0
	.4byte	.LFB71
	.4byte	.LFE71-.LFB71
	.4byte	.LFB72
	.4byte	.LFE72-.LFB72
	.4byte	.LFB73
	.4byte	.LFE73-.LFB73
	.4byte	.LFB74
	.4byte	.LFE74-.LFB74
	.4byte	0
	.4byte	0
	.section	.debug_ranges,"",@progbits
.Ldebug_ranges0:
	.4byte	.LBB2
	.4byte	.LBE2
	.4byte	.LBB3
	.4byte	.LBE3
	.4byte	.LBB4
	.4byte	.LBE4
	.4byte	0
	.4byte	0
	.4byte	.LFB71
	.4byte	.LFE71
	.4byte	.LFB72
	.4byte	.LFE72
	.4byte	.LFB73
	.4byte	.LFE73
	.4byte	.LFB74
	.4byte	.LFE74
	.4byte	0
	.4byte	0
	.section	.debug_line,"",@progbits
.Ldebug_line0:
	.section	.debug_str,"MS",@progbits,1
.LASF128:
	.string	"proc_main_entry"
.LASF78:
	.string	"_fsymc_level_ble_slave"
.LASF31:
	.string	"HOSAL_ODD_PARITY"
.LASF75:
	.string	"blog_info_t"
.LASF48:
	.string	"flow_control"
.LASF118:
	.string	"dht11_basic_init"
.LASF17:
	.string	"HOSAL_DATA_WIDTH_7BIT"
.LASF120:
	.string	"vTaskDelay"
.LASF39:
	.string	"uart_id"
.LASF27:
	.string	"HOSAL_FLOW_CONTROL_RTS"
.LASF81:
	.string	"_blog_leve"
.LASF131:
	.string	"__builtin_memset"
.LASF10:
	.string	"long long unsigned int"
.LASF44:
	.string	"baud_rate"
.LASF82:
	.string	"_poll_types_bits"
.LASF62:
	.string	"dma_rx_chan"
.LASF47:
	.string	"stop_bits"
.LASF89:
	.string	"_POLL_STATE_NOT_READY"
.LASF36:
	.string	"HOSAL_UART_MODE_INT_RX"
.LASF59:
	.string	"rxdma_cb"
.LASF61:
	.string	"dma_tx_chan"
.LASF1:
	.string	"signed char"
.LASF60:
	.string	"p_rxdma_arg"
.LASF32:
	.string	"HOSAL_EVEN_PARITY"
.LASF72:
	.string	"blog_level_t"
.LASF83:
	.string	"_POLL_TYPE_IGNORE"
.LASF16:
	.string	"HOSAL_DATA_WIDTH_6BIT"
.LASF3:
	.string	"long int"
.LASF66:
	.string	"BLOG_LEVEL_DEBUG"
.LASF25:
	.string	"HOSAL_FLOW_CONTROL_DISABLED"
.LASF34:
	.string	"HOSAL_UART_MODE_POLL"
.LASF115:
	.string	"xTaskGetTickCountFromISR"
.LASF11:
	.string	"TickType_t"
.LASF4:
	.string	"long long int"
.LASF55:
	.string	"rx_cb"
.LASF121:
	.string	"hosal_uart_init"
.LASF58:
	.string	"p_txdma_arg"
.LASF46:
	.string	"parity"
.LASF84:
	.string	"_POLL_TYPE_SIGNAL"
.LASF15:
	.string	"HOSAL_DATA_WIDTH_5BIT"
.LASF20:
	.string	"hosal_uart_data_width_t"
.LASF113:
	.string	"UUID1_SendNotify"
.LASF26:
	.string	"HOSAL_FLOW_CONTROL_CTS"
.LASF51:
	.string	"port"
.LASF0:
	.string	"unsigned int"
.LASF56:
	.string	"p_rxarg"
.LASF9:
	.string	"long unsigned int"
.LASF29:
	.string	"hosal_uart_flow_control_t"
.LASF100:
	.string	"pvParameters"
.LASF74:
	.string	"name"
.LASF73:
	.string	"level"
.LASF106:
	.string	"data"
.LASF6:
	.string	"short unsigned int"
.LASF35:
	.string	"HOSAL_UART_MODE_INT_TX"
.LASF103:
	.string	"humidity"
.LASF87:
	.string	"_POLL_NUM_TYPES"
.LASF21:
	.string	"HOSAL_STOP_BITS_1"
.LASF23:
	.string	"HOSAL_STOP_BITS_2"
.LASF117:
	.string	"xTaskGetTickCount"
.LASF13:
	.string	"hosal_dma_chan_t"
.LASF80:
	.string	"_fsymf_info_ble_slavemain"
.LASF107:
	.string	"bl_sys_init"
.LASF108:
	.string	"puts"
.LASF53:
	.string	"tx_cb"
.LASF95:
	.string	"BT_GATT_SUBSCRIBE_FLAG_VOLATILE"
.LASF64:
	.string	"hosal_uart_dev_t"
.LASF90:
	.string	"_POLL_STATE_SIGNALED"
.LASF104:
	.string	"TaskDHT11"
.LASF79:
	.string	"_fsymf_level_ble_slavemain"
.LASF42:
	.string	"cts_pin"
.LASF109:
	.string	"xTaskCreate"
.LASF57:
	.string	"txdma_cb"
.LASF101:
	.string	"param"
.LASF43:
	.string	"rts_pin"
.LASF70:
	.string	"BLOG_LEVEL_ASSERT"
.LASF125:
	.string	"C:\\\\msys64\\\\home\\\\ridb4\\\\Ai-Thinker-WB2\\\\applications\\\\wifi\\\\ble_slave\\\\build_out\\\\ble_slave"
.LASF67:
	.string	"BLOG_LEVEL_INFO"
.LASF63:
	.string	"priv"
.LASF98:
	.string	"float"
.LASF88:
	.string	"_poll_states_bits"
.LASF54:
	.string	"p_txarg"
.LASF124:
	.string	"C:/msys64/home/ridb4/Ai-Thinker-WB2/applications/wifi/ble_slave/ble_slave/main.c"
.LASF122:
	.string	"hosal_uart_receive"
.LASF119:
	.string	"dht11_basic_read"
.LASF41:
	.string	"rx_pin"
.LASF65:
	.string	"BLOG_LEVEL_ALL"
.LASF5:
	.string	"unsigned char"
.LASF2:
	.string	"short int"
.LASF130:
	.string	"memset"
.LASF114:
	.string	"xPortIsInsideInterrupt"
.LASF76:
	.string	"BLOG_HARD_DECLARE_DISABLE"
.LASF99:
	.string	"uart_dev_log"
.LASF126:
	.string	"_blog_info"
.LASF85:
	.string	"_POLL_TYPE_SEM_AVAILABLE"
.LASF116:
	.string	"bl_printk"
.LASF92:
	.string	"_POLL_STATE_DATA_AVAILABLE"
.LASF97:
	.string	"BT_GATT_SUBSCRIBE_NUM_FLAGS"
.LASF69:
	.string	"BLOG_LEVEL_ERROR"
.LASF14:
	.string	"hosal_uart_callback_t"
.LASF50:
	.string	"hosal_uart_config_t"
.LASF33:
	.string	"hosal_uart_parity_t"
.LASF94:
	.string	"_Bool"
.LASF102:
	.string	"temperature"
.LASF12:
	.string	"char"
.LASF49:
	.string	"mode"
.LASF52:
	.string	"config"
.LASF111:
	.string	"vTaskDelete"
.LASF71:
	.string	"BLOG_LEVEL_NEVER"
.LASF45:
	.string	"data_width"
.LASF91:
	.string	"_POLL_STATE_SEM_AVAILABLE"
.LASF30:
	.string	"HOSAL_NO_PARITY"
.LASF28:
	.string	"HOSAL_FLOW_CONTROL_CTS_RTS"
.LASF19:
	.string	"HOSAL_DATA_WIDTH_9BIT"
.LASF123:
	.string	"GNU C99 10.2.0 -march=rv32imfc -mabi=ilp32f -march=rv32imfc -gdwarf -Os -std=gnu99 -ffunction-sections -fdata-sections -fstrict-volatile-bitfields -fcommon -ffreestanding -fno-strict-aliasing -fno-omit-frame-pointer"
.LASF112:
	.string	"snprintf"
.LASF22:
	.string	"HOSAL_STOP_BITS_1_5"
.LASF8:
	.string	"uint32_t"
.LASF77:
	.string	"_fsymc_info_ble_slave"
.LASF37:
	.string	"HOSAL_UART_MODE_INT"
.LASF40:
	.string	"tx_pin"
.LASF38:
	.string	"hosal_uart_mode_t"
.LASF129:
	.string	"__extendsfdf2"
.LASF24:
	.string	"hosal_uart_stop_bits_t"
.LASF7:
	.string	"uint8_t"
.LASF105:
	.string	"TaskUart"
.LASF110:
	.string	"apps_ble_start"
.LASF96:
	.string	"BT_GATT_SUBSCRIBE_FLAG_WRITE_PENDING"
.LASF86:
	.string	"_POLL_TYPE_DATA_AVAILABLE"
.LASF18:
	.string	"HOSAL_DATA_WIDTH_8BIT"
.LASF68:
	.string	"BLOG_LEVEL_WARN"
.LASF93:
	.string	"_POLL_NUM_STATES"
.LASF127:
	.string	"main"
	.ident	"GCC: (SiFive GCC-Metal 10.2.0-2020.12.8) 10.2.0"
