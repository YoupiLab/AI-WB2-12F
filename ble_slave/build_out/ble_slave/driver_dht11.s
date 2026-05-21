	.file	"driver_dht11.c"
	.option nopic
	.attribute arch, "rv32i2p0_m2p0_f2p0_c2p0"
	.attribute unaligned_access, 0
	.attribute stack_align, 16
	.text
.Ltext0:
	.cfi_sections	.debug_frame
	.section	.rodata.a_dht11_reset.str1.4,"aMS",@progbits,1
	.align	2
.LC0:
	.string	"dht11: bus write 0 failed.\n"
	.align	2
.LC1:
	.string	"dht11: bus write 1 failed.\n"
	.align	2
.LC2:
	.string	"dht11: bus read failed.\n"
	.align	2
.LC3:
	.string	"dht11: bus no response.\n"
	.section	.text.a_dht11_reset,"ax",@progbits
	.align	1
	.type	a_dht11_reset, @function
a_dht11_reset:
.LFB4:
	.file 1 "C:/msys64/home/ridb4/Ai-Thinker-WB2/applications/wifi/ble_slave/ble_slave/driver_dht11.c"
	.loc 1 61 1
	.cfi_startproc
.LVL0:
	.loc 1 62 5
	.loc 1 63 5
	.loc 1 64 5
	.loc 1 66 5
	.loc 1 61 1 is_stmt 0
	addi	sp,sp,-48
	.cfi_def_cfa_offset 48
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	ra,44(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	.cfi_offset 8, -8
	.cfi_offset 9, -12
	.cfi_offset 1, -4
	.cfi_offset 18, -16
	.cfi_offset 19, -20
	.cfi_offset 20, -24
	addi	s0,sp,48
	.cfi_def_cfa 8, 0
	.loc 1 66 11
	lw	a5,8(a0)
	.loc 1 61 1
	mv	s1,a0
	.loc 1 66 11
	li	a0,0
.LVL1:
	jalr	a5
.LVL2:
	.loc 1 67 5 is_stmt 1
	.loc 1 67 8 is_stmt 0
	beq	a0,zero,.L2
	.loc 1 69 9 is_stmt 1
	lw	a5,32(s1)
	lui	a0,%hi(.LC0)
.LVL3:
	addi	a0,a0,%lo(.LC0)
.L23:
.LBB4:
.LBB5:
	.loc 1 140 9 is_stmt 0
	jalr	a5
.LVL4:
	.loc 1 142 9 is_stmt 1
	.loc 1 142 16 is_stmt 0
	li	s2,1
.L3:
.LBE5:
.LBE4:
	.loc 1 147 1
	lw	ra,44(sp)
	.cfi_remember_state
	.cfi_restore 1
	lw	s0,40(sp)
	.cfi_restore 8
	.cfi_def_cfa 2, 48
	lw	s1,36(sp)
	.cfi_restore 9
.LVL5:
	lw	s3,28(sp)
	.cfi_restore 19
	lw	s4,24(sp)
	.cfi_restore 20
	mv	a0,s2
	lw	s2,32(sp)
	.cfi_restore 18
	addi	sp,sp,48
	.cfi_def_cfa_offset 0
	jr	ra
.LVL6:
.L2:
	.cfi_restore_state
.LBB7:
.LBB6:
	.loc 1 73 5 is_stmt 1
	lw	a5,16(s1)
	li	a0,20
.LVL7:
	jalr	a5
.LVL8:
	.loc 1 74 5
	lw	a5,28(s1)
	jalr	a5
.LVL9:
	.loc 1 75 5
	.loc 1 75 11 is_stmt 0
	lw	a5,8(s1)
	li	a0,1
	jalr	a5
.LVL10:
	.loc 1 76 5 is_stmt 1
	.loc 1 76 8 is_stmt 0
	beq	a0,zero,.L4
	.loc 1 78 9 is_stmt 1
	lw	a5,24(s1)
	jalr	a5
.LVL11:
	.loc 1 79 9
	lui	a0,%hi(.LC1)
	lw	a5,32(s1)
	addi	a0,a0,%lo(.LC1)
	j	.L23
.LVL12:
.L4:
	.loc 1 83 5
	lw	a5,20(s1)
	li	a0,30
.LVL13:
	.loc 1 92 25 is_stmt 0
	li	s3,100
	.loc 1 83 5
	jalr	a5
.LVL14:
	.loc 1 84 5 is_stmt 1
	.loc 1 84 11 is_stmt 0
	lw	a5,4(s1)
	addi	a0,s0,-33
	jalr	a5
.LVL15:
	mv	s2,a0
.LVL16:
	.loc 1 85 5 is_stmt 1
	.loc 1 85 8 is_stmt 0
	beq	a0,zero,.L6
.L24:
	.loc 1 129 13 is_stmt 1
	lw	a5,24(s1)
	jalr	a5
.LVL17:
	.loc 1 130 13
	lui	a0,%hi(.LC2)
	lw	a5,32(s1)
	addi	a0,a0,%lo(.LC2)
	j	.L23
.LVL18:
.L9:
	.loc 1 94 9
	.loc 1 94 15 is_stmt 0
	lw	a5,4(s1)
	addi	a0,s0,-33
	jalr	a5
.LVL19:
	.loc 1 95 9 is_stmt 1
	.loc 1 95 12 is_stmt 0
	bne	a0,zero,.L24
	.loc 1 102 9 is_stmt 1
	.loc 1 103 9 is_stmt 0
	lw	a5,20(s1)
	.loc 1 102 14
	addi	s2,s2,1
.LVL20:
	.loc 1 103 9
	li	a0,1
.LVL21:
	.loc 1 102 14
	andi	s2,s2,0xff
.LVL22:
	.loc 1 103 9 is_stmt 1
	jalr	a5
.LVL23:
.L6:
	.loc 1 92 11
	lbu	a5,-33(s0)
	beq	a5,zero,.L8
	.loc 1 92 25 is_stmt 0
	bne	s2,s3,.L9
.LVL24:
.L16:
	.loc 1 139 9 is_stmt 1
	lw	a5,24(s1)
	jalr	a5
.LVL25:
	.loc 1 140 9
	lui	a0,%hi(.LC3)
	lw	a5,32(s1)
	addi	a0,a0,%lo(.LC3)
	j	.L23
.LVL26:
.L8:
	.loc 1 105 5
	.loc 1 105 8 is_stmt 0
	li	a5,100
	beq	s2,a5,.L16
	.loc 1 114 9 is_stmt 1
.LVL27:
	.loc 1 116 5
	.loc 1 116 11 is_stmt 0
	lw	a5,4(s1)
	addi	a0,s0,-33
	.loc 1 114 15
	li	s3,0
	.loc 1 116 11
	jalr	a5
.LVL28:
	mv	s2,a0
.LVL29:
	.loc 1 117 5 is_stmt 1
	.loc 1 124 21 is_stmt 0
	li	s4,100
	.loc 1 117 8
	bne	a0,zero,.L24
.LVL30:
.L12:
	.loc 1 124 11 is_stmt 1
	lbu	a5,-33(s0)
	bne	a5,zero,.L14
	.loc 1 124 21 is_stmt 0
	beq	s3,s4,.L16
	.loc 1 126 9 is_stmt 1
	.loc 1 126 15 is_stmt 0
	lw	a5,4(s1)
	addi	a0,s0,-33
	jalr	a5
.LVL31:
	.loc 1 127 9 is_stmt 1
	.loc 1 127 12 is_stmt 0
	bne	a0,zero,.L24
	.loc 1 134 9 is_stmt 1
	.loc 1 135 9 is_stmt 0
	lw	a5,20(s1)
	.loc 1 134 14
	addi	s3,s3,1
.LVL32:
	.loc 1 135 9
	li	a0,1
.LVL33:
	.loc 1 134 14
	andi	s3,s3,0xff
.LVL34:
	.loc 1 135 9 is_stmt 1
	jalr	a5
.LVL35:
	j	.L12
.L14:
	.loc 1 137 5
	.loc 1 137 8 is_stmt 0
	li	a4,100
	.loc 1 144 11
	lw	a5,24(s1)
	.loc 1 137 8
	beq	s3,a4,.L16
	.loc 1 144 5 is_stmt 1
	jalr	a5
.LVL36:
	.loc 1 146 5
	.loc 1 146 12 is_stmt 0
	j	.L3
.LBE6:
.LBE7:
	.cfi_endproc
.LFE4:
	.size	a_dht11_reset, .-a_dht11_reset
	.section	.text.a_dht11_read_byte,"ax",@progbits
	.align	1
	.type	a_dht11_read_byte, @function
a_dht11_read_byte:
.LFB6:
	.loc 1 226 1 is_stmt 1
	.cfi_startproc
.LVL37:
	addi	sp,sp,-48
	.cfi_def_cfa_offset 48
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	ra,44(sp)
	sw	s4,24(sp)
	.cfi_offset 8, -8
	.cfi_offset 9, -12
	.cfi_offset 18, -16
	.cfi_offset 19, -20
	.cfi_offset 1, -4
	.cfi_offset 20, -24
	addi	s0,sp,48
	.cfi_def_cfa 8, 0
	.loc 1 226 1 is_stmt 0
	mv	s1,a0
	.loc 1 227 5 is_stmt 1
	.loc 1 228 5
	.loc 1 229 5
	.loc 1 231 5
	.loc 1 226 1 is_stmt 0
	mv	s3,a1
	.loc 1 231 11
	sb	zero,0(a1)
	.loc 1 232 5 is_stmt 1
.LVL38:
	.loc 1 232 17
	.loc 1 231 11 is_stmt 0
	li	s2,8
.LVL39:
.L36:
	.loc 1 234 9 is_stmt 1
	.loc 1 234 15 is_stmt 0
	lbu	a5,0(s3)
.LBB12:
.LBB13:
	.loc 1 163 11
	addi	a0,s0,-33
.LBE13:
.LBE12:
	.loc 1 234 15
	slli	a5,a5,1
	sb	a5,0(s3)
	.loc 1 235 9 is_stmt 1
.LVL40:
.LBB16:
.LBB14:
	.loc 1 160 5
	.loc 1 161 5
	.loc 1 163 5
	.loc 1 163 11 is_stmt 0
	lw	a5,4(s1)
	jalr	a5
.LVL41:
	.loc 1 164 5 is_stmt 1
	.loc 1 164 8 is_stmt 0
	beq	a0,zero,.L38
.LVL42:
.L46:
	.loc 1 206 9 is_stmt 1
	lw	a5,32(s1)
	lui	a0,%hi(.LC2)
.LVL43:
	addi	a0,a0,%lo(.LC2)
	jalr	a5
.LVL44:
	.loc 1 208 9
.LBE14:
.LBE16:
	.loc 1 236 9
.LBB17:
.LBB18:
	.loc 1 238 13
	lw	a5,32(s1)
	lui	a0,%hi(.LC2)
	addi	a0,a0,%lo(.LC2)
	jalr	a5
.LVL45:
	.loc 1 240 13
	.loc 1 238 13 is_stmt 0
	li	s2,1
.LVL46:
.L37:
.LBE18:
.LBE17:
	.loc 1 246 1
	lw	ra,44(sp)
	.cfi_remember_state
	.cfi_restore 1
	lw	s0,40(sp)
	.cfi_restore 8
	.cfi_def_cfa 2, 48
	lw	s1,36(sp)
	.cfi_restore 9
.LVL47:
	lw	s3,28(sp)
	.cfi_restore 19
.LVL48:
	lw	s4,24(sp)
	.cfi_restore 20
	mv	a0,s2
	lw	s2,32(sp)
	.cfi_restore 18
	addi	sp,sp,48
	.cfi_def_cfa_offset 0
	jr	ra
.LVL49:
.L30:
	.cfi_restore_state
.LBB19:
.LBB15:
	.loc 1 172 9 is_stmt 1
	.loc 1 172 15 is_stmt 0
	jalr	a5
.LVL50:
	.loc 1 173 9 is_stmt 1
	.loc 1 173 12 is_stmt 0
	bne	a0,zero,.L46
	.loc 1 179 9 is_stmt 1
.LVL51:
	.loc 1 180 9
	lw	a5,20(s1)
	li	a0,1
.LVL52:
	jalr	a5
.LVL53:
.L26:
	.loc 1 170 11
	lbu	a4,-33(s0)
	.loc 1 172 21 is_stmt 0
	lw	a5,4(s1)
	.loc 1 172 15
	addi	a0,s0,-33
.LVL54:
	.loc 1 170 11
	beq	a4,zero,.L29
	.loc 1 170 28
	addi	s4,s4,-1
.LVL55:
	andi	s4,s4,0xff
	bne	s4,zero,.L30
.L29:
	.loc 1 182 5 is_stmt 1
.LVL56:
	.loc 1 183 5
	.loc 1 183 11 is_stmt 0
	jalr	a5
.LVL57:
	.loc 1 184 5 is_stmt 1
	.loc 1 184 8 is_stmt 0
	bne	a0,zero,.L46
	li	s4,101
	j	.L31
.L38:
	li	s4,101
	j	.L26
.LVL58:
.L34:
	.loc 1 192 9 is_stmt 1
	.loc 1 192 15 is_stmt 0
	lw	a5,4(s1)
	addi	a0,s0,-33
.LVL59:
	jalr	a5
.LVL60:
	.loc 1 193 9 is_stmt 1
	.loc 1 193 12 is_stmt 0
	bne	a0,zero,.L46
	.loc 1 199 9 is_stmt 1
.LVL61:
	.loc 1 200 9
	lw	a5,20(s1)
	li	a0,1
.LVL62:
	jalr	a5
.LVL63:
.L31:
	.loc 1 190 11
	lbu	a5,-33(s0)
	bne	a5,zero,.L33
	.loc 1 190 24 is_stmt 0
	addi	s4,s4,-1
.LVL64:
	andi	s4,s4,0xff
	bne	s4,zero,.L34
.L33:
	.loc 1 202 5 is_stmt 1
	lw	a5,20(s1)
	li	a0,40
	jalr	a5
.LVL65:
	.loc 1 203 5
	.loc 1 203 11 is_stmt 0
	lw	a5,4(s1)
	addi	a0,s0,-33
.LVL66:
	jalr	a5
.LVL67:
	.loc 1 204 5 is_stmt 1
	.loc 1 204 8 is_stmt 0
	bne	a0,zero,.L46
.LVL68:
.LBE15:
.LBE19:
	.loc 1 236 9 is_stmt 1
	.loc 1 242 9
	.loc 1 242 15 is_stmt 0
	lbu	a5,0(s3)
	lbu	a4,-33(s0)
	.loc 1 232 5
	addi	s2,s2,-1
.LVL69:
	andi	s2,s2,0xff
	.loc 1 242 15
	or	a5,a5,a4
	sb	a5,0(s3)
	.loc 1 232 24 is_stmt 1
	.loc 1 232 17
	.loc 1 232 5 is_stmt 0
	bne	s2,zero,.L36
	j	.L37
	.cfi_endproc
.LFE6:
	.size	a_dht11_read_byte, .-a_dht11_read_byte
	.section	.rodata.dht11_read_humidity.str1.4,"aMS",@progbits,1
	.align	2
.LC4:
	.string	"dht11: read byte failed.\n"
	.align	2
.LC5:
	.string	"dht11: data check failed.\n"
	.align	2
.LC6:
	.string	"dht11: reset failed.\n"
	.section	.text.dht11_read_humidity,"ax",@progbits
	.align	1
	.globl	dht11_read_humidity
	.type	dht11_read_humidity, @function
dht11_read_humidity:
.LFB7:
	.loc 1 261 1 is_stmt 1
	.cfi_startproc
.LVL70:
	.loc 1 262 5
	.loc 1 263 5
	.loc 1 265 5
	.loc 1 261 1 is_stmt 0
	addi	sp,sp,-48
	.cfi_def_cfa_offset 48
	sw	s0,40(sp)
	sw	s2,32(sp)
	sw	ra,44(sp)
	sw	s1,36(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	sw	s5,20(sp)
	sw	s6,16(sp)
	.cfi_offset 8, -8
	.cfi_offset 18, -16
	.cfi_offset 1, -4
	.cfi_offset 9, -12
	.cfi_offset 19, -20
	.cfi_offset 20, -24
	.cfi_offset 21, -28
	.cfi_offset 22, -32
	addi	s0,sp,48
	.cfi_def_cfa 8, 0
	.loc 1 267 16
	li	s2,2
	.loc 1 265 8
	beq	a0,zero,.L48
	.loc 1 269 15
	lbu	s2,36(a0)
	.loc 1 269 8
	li	a5,1
	mv	s1,a0
	.loc 1 269 5 is_stmt 1
	.loc 1 269 8 is_stmt 0
	bne	s2,a5,.L54
	mv	s4,a1
	mv	s3,a2
	.loc 1 274 5 is_stmt 1
	.loc 1 274 9 is_stmt 0
	call	a_dht11_reset
.LVL71:
	.loc 1 274 8
	bne	a0,zero,.L49
	.loc 1 276 9 is_stmt 1
	lw	a5,28(s1)
	li	s5,0
	.loc 1 277 9 is_stmt 0
	li	s6,5
	.loc 1 276 9
	jalr	a5
.LVL72:
	.loc 1 277 9 is_stmt 1
	.loc 1 277 21
.L51:
	.loc 1 279 13
	.loc 1 279 17 is_stmt 0
	addi	a5,s0,-40
	add	a1,a5,s5
	mv	a0,s1
	call	a_dht11_read_byte
.LVL73:
	.loc 1 279 16
	beq	a0,zero,.L50
	.loc 1 281 17 is_stmt 1
	lw	a5,24(s1)
	jalr	a5
.LVL74:
	.loc 1 282 17
	lw	a5,32(s1)
	lui	a0,%hi(.LC4)
	addi	a0,a0,%lo(.LC4)
.LVL75:
.L57:
	.loc 1 304 9 is_stmt 0
	jalr	a5
.LVL76:
	.loc 1 306 9 is_stmt 1
	.loc 1 306 16 is_stmt 0
	j	.L48
.LVL77:
.L50:
	.loc 1 277 28 is_stmt 1 discriminator 2
	.loc 1 277 21 discriminator 2
	.loc 1 277 9 is_stmt 0 discriminator 2
	addi	s5,s5,1
.LVL78:
	bne	s5,s6,.L51
	.loc 1 287 9 is_stmt 1
	lw	a5,24(s1)
	jalr	a5
.LVL79:
	.loc 1 288 9
	.loc 1 288 17 is_stmt 0
	lbu	a3,-40(s0)
	.loc 1 288 26
	lbu	a5,-39(s0)
	.loc 1 288 35
	lbu	a4,-38(s0)
	.loc 1 288 21
	add	a5,a5,a3
	.loc 1 288 30
	add	a5,a5,a4
	.loc 1 288 44
	lbu	a4,-37(s0)
	.loc 1 288 39
	add	a5,a5,a4
	.loc 1 288 55
	lbu	a4,-36(s0)
	.loc 1 288 12
	bne	a5,a4,.L52
	.loc 1 290 13 is_stmt 1
	.loc 1 290 18 is_stmt 0
	lhu	a5,-40(s0)
	.loc 1 293 20
	li	s2,0
	.loc 1 290 18
	slli	a4,a5,8
	slli	a5,a5,16
	srli	a5,a5,16
	srli	a5,a5,8
	or	a5,a4,a5
	sh	a5,0(s4)
	.loc 1 291 13 is_stmt 1
	.loc 1 291 16 is_stmt 0
	sb	a3,0(s3)
	.loc 1 293 13 is_stmt 1
.LVL80:
.L48:
	.loc 1 308 1 is_stmt 0
	lw	ra,44(sp)
	.cfi_remember_state
	.cfi_restore 1
	lw	s0,40(sp)
	.cfi_restore 8
	.cfi_def_cfa 2, 48
	lw	s1,36(sp)
	.cfi_restore 9
	lw	s3,28(sp)
	.cfi_restore 19
	lw	s4,24(sp)
	.cfi_restore 20
	lw	s5,20(sp)
	.cfi_restore 21
	lw	s6,16(sp)
	.cfi_restore 22
	mv	a0,s2
	lw	s2,32(sp)
	.cfi_restore 18
	addi	sp,sp,48
	.cfi_def_cfa_offset 0
	jr	ra
.LVL81:
.L52:
	.cfi_restore_state
	.loc 1 297 13 is_stmt 1
	lui	a0,%hi(.LC5)
	lw	a5,32(s1)
	addi	a0,a0,%lo(.LC5)
	j	.L57
.L49:
	.loc 1 304 9
	lui	a0,%hi(.LC6)
	lw	a5,32(s1)
	addi	a0,a0,%lo(.LC6)
	j	.L57
.LVL82:
.L54:
	.loc 1 271 16 is_stmt 0
	li	s2,3
	j	.L48
	.cfi_endproc
.LFE7:
	.size	dht11_read_humidity, .-dht11_read_humidity
	.section	.text.dht11_read_temperature_humidity,"ax",@progbits
	.align	1
	.globl	dht11_read_temperature_humidity
	.type	dht11_read_temperature_humidity, @function
dht11_read_temperature_humidity:
.LFB8:
	.loc 1 326 1 is_stmt 1
	.cfi_startproc
.LVL83:
	.loc 1 327 5
	.loc 1 328 5
	.loc 1 330 5
	.loc 1 326 1 is_stmt 0
	addi	sp,sp,-64
	.cfi_def_cfa_offset 64
	sw	s0,56(sp)
	sw	s6,32(sp)
	sw	ra,60(sp)
	sw	s1,52(sp)
	sw	s2,48(sp)
	sw	s3,44(sp)
	sw	s4,40(sp)
	sw	s5,36(sp)
	sw	s7,28(sp)
	sw	s8,24(sp)
	.cfi_offset 8, -8
	.cfi_offset 22, -32
	.cfi_offset 1, -4
	.cfi_offset 9, -12
	.cfi_offset 18, -16
	.cfi_offset 19, -20
	.cfi_offset 20, -24
	.cfi_offset 21, -28
	.cfi_offset 23, -36
	.cfi_offset 24, -40
	addi	s0,sp,64
	.cfi_def_cfa 8, 0
	.loc 1 332 16
	li	s6,2
	.loc 1 330 8
	beq	a0,zero,.L59
	.loc 1 334 15
	lbu	s6,36(a0)
	.loc 1 334 8
	li	a5,1
	mv	s1,a0
	.loc 1 334 5 is_stmt 1
	.loc 1 334 8 is_stmt 0
	bne	s6,a5,.L67
	mv	s5,a1
	mv	s2,a2
	mv	s4,a3
	mv	s3,a4
	.loc 1 339 5 is_stmt 1
	.loc 1 339 9 is_stmt 0
	call	a_dht11_reset
.LVL84:
	.loc 1 339 8
	bne	a0,zero,.L60
	.loc 1 341 9 is_stmt 1
	lw	a5,28(s1)
	li	s7,0
	.loc 1 342 9 is_stmt 0
	li	s8,5
	.loc 1 341 9
	jalr	a5
.LVL85:
	.loc 1 342 9 is_stmt 1
	.loc 1 342 21
.L62:
	.loc 1 344 13
	.loc 1 344 17 is_stmt 0
	addi	a5,s0,-56
	add	a1,a5,s7
	mv	a0,s1
	call	a_dht11_read_byte
.LVL86:
	.loc 1 344 16
	beq	a0,zero,.L61
	.loc 1 346 17 is_stmt 1
	lw	a5,24(s1)
	jalr	a5
.LVL87:
	.loc 1 347 17
	lw	a5,32(s1)
	lui	a0,%hi(.LC4)
	addi	a0,a0,%lo(.LC4)
.LVL88:
.L70:
	.loc 1 380 9 is_stmt 0
	jalr	a5
.LVL89:
	.loc 1 382 9 is_stmt 1
	.loc 1 382 16 is_stmt 0
	j	.L59
.LVL90:
.L61:
	.loc 1 342 28 is_stmt 1 discriminator 2
	.loc 1 342 21 discriminator 2
	.loc 1 342 9 is_stmt 0 discriminator 2
	addi	s7,s7,1
.LVL91:
	bne	s7,s8,.L62
	.loc 1 352 9 is_stmt 1
	lw	a5,24(s1)
	jalr	a5
.LVL92:
	.loc 1 353 9
	.loc 1 353 17 is_stmt 0
	lbu	a6,-56(s0)
	.loc 1 353 26
	lbu	a0,-55(s0)
	.loc 1 353 35
	lbu	a5,-54(s0)
	.loc 1 353 44
	lbu	a2,-53(s0)
	.loc 1 353 21
	add	a0,a0,a6
	.loc 1 353 55
	lbu	a4,-52(s0)
	.loc 1 353 30
	add	a0,a0,a5
	.loc 1 353 39
	add	a0,a0,a2
	.loc 1 353 12
	bne	a0,a4,.L63
	lhu	a3,-54(s0)
	lhu	a1,-56(s0)
	slli	a4,a3,8
	slli	a3,a3,16
	srli	a3,a3,16
	srli	a3,a3,8
	or	a4,a4,a3
	.loc 1 358 51
	li	a3,10
	mul	a5,a5,a3
	slli	a4,a4,16
	srli	a4,a4,16
	.loc 1 355 13 is_stmt 1
	.loc 1 357 34 is_stmt 0
	sh	a4,0(s5)
	lui	a3,%hi(.LC7)
	.loc 1 358 56
	add	a5,a5,a2
	.loc 1 355 16
	slli	a2,a2,24
	srai	a2,a2,24
	bge	a2,zero,.L64
	.loc 1 357 17 is_stmt 1
	.loc 1 358 17
	.loc 1 359 42 is_stmt 0
	andi	a5,a5,-129
	.loc 1 358 41
	neg	a5,a5
.L64:
	.loc 1 363 17 is_stmt 1
	.loc 1 364 17
	.loc 1 364 33 is_stmt 0
	fcvt.s.w	fa5,a5
	.loc 1 364 61
	flw	fa4,%lo(.LC7)(a3)
	.loc 1 366 27
	slli	a5,a1,8
	srli	a1,a1,8
	.loc 1 364 61
	fdiv.s	fa5,fa5,fa4
	.loc 1 366 27
	or	a1,a5,a1
	.loc 1 369 20
	li	s6,0
	.loc 1 364 31
	fsw	fa5,0(s2)
	.loc 1 366 13 is_stmt 1
	.loc 1 366 27 is_stmt 0
	sh	a1,0(s4)
	.loc 1 367 13 is_stmt 1
	.loc 1 367 25 is_stmt 0
	sb	a6,0(s3)
	.loc 1 369 13 is_stmt 1
.LVL93:
.L59:
	.loc 1 384 1 is_stmt 0
	lw	ra,60(sp)
	.cfi_remember_state
	.cfi_restore 1
	lw	s0,56(sp)
	.cfi_restore 8
	.cfi_def_cfa 2, 64
	lw	s1,52(sp)
	.cfi_restore 9
	lw	s2,48(sp)
	.cfi_restore 18
	lw	s3,44(sp)
	.cfi_restore 19
	lw	s4,40(sp)
	.cfi_restore 20
	lw	s5,36(sp)
	.cfi_restore 21
	lw	s7,28(sp)
	.cfi_restore 23
	lw	s8,24(sp)
	.cfi_restore 24
	mv	a0,s6
	lw	s6,32(sp)
	.cfi_restore 22
	addi	sp,sp,64
	.cfi_def_cfa_offset 0
	jr	ra
.LVL94:
.L63:
	.cfi_restore_state
	.loc 1 373 13 is_stmt 1
	lui	a0,%hi(.LC5)
	lw	a5,32(s1)
	addi	a0,a0,%lo(.LC5)
	j	.L70
.L60:
	.loc 1 380 9
	lui	a0,%hi(.LC6)
	lw	a5,32(s1)
	addi	a0,a0,%lo(.LC6)
	j	.L70
.LVL95:
.L67:
	.loc 1 336 16 is_stmt 0
	li	s6,3
	j	.L59
	.cfi_endproc
.LFE8:
	.size	dht11_read_temperature_humidity, .-dht11_read_temperature_humidity
	.section	.text.dht11_read_temperature,"ax",@progbits
	.align	1
	.globl	dht11_read_temperature
	.type	dht11_read_temperature, @function
dht11_read_temperature:
.LFB9:
	.loc 1 399 1 is_stmt 1
	.cfi_startproc
.LVL96:
	.loc 1 400 5
	.loc 1 401 5
	.loc 1 403 5
	.loc 1 399 1 is_stmt 0
	addi	sp,sp,-48
	.cfi_def_cfa_offset 48
	sw	s0,40(sp)
	sw	s3,28(sp)
	sw	ra,44(sp)
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	s4,24(sp)
	sw	s5,20(sp)
	sw	s6,16(sp)
	.cfi_offset 8, -8
	.cfi_offset 19, -20
	.cfi_offset 1, -4
	.cfi_offset 9, -12
	.cfi_offset 18, -16
	.cfi_offset 20, -24
	.cfi_offset 21, -28
	.cfi_offset 22, -32
	addi	s0,sp,48
	.cfi_def_cfa 8, 0
	.loc 1 405 16
	li	s3,2
	.loc 1 403 8
	beq	a0,zero,.L72
	.loc 1 407 15
	lbu	s3,36(a0)
	.loc 1 407 8
	li	a5,1
	mv	s1,a0
	.loc 1 407 5 is_stmt 1
	.loc 1 407 8 is_stmt 0
	bne	s3,a5,.L79
	mv	s4,a1
	mv	s2,a2
	.loc 1 412 5 is_stmt 1
	.loc 1 412 9 is_stmt 0
	call	a_dht11_reset
.LVL97:
	.loc 1 412 8
	bne	a0,zero,.L73
	.loc 1 414 9 is_stmt 1
	lw	a5,28(s1)
	li	s5,0
	.loc 1 415 9 is_stmt 0
	li	s6,5
	.loc 1 414 9
	jalr	a5
.LVL98:
	.loc 1 415 9 is_stmt 1
	.loc 1 415 21
.L75:
	.loc 1 417 13
	.loc 1 417 17 is_stmt 0
	addi	a5,s0,-40
	add	a1,a5,s5
	mv	a0,s1
	call	a_dht11_read_byte
.LVL99:
	.loc 1 417 16
	beq	a0,zero,.L74
	.loc 1 419 17 is_stmt 1
	lw	a5,24(s1)
	jalr	a5
.LVL100:
	.loc 1 420 17
	lw	a5,32(s1)
	lui	a0,%hi(.LC4)
	addi	a0,a0,%lo(.LC4)
.LVL101:
.L82:
	.loc 1 443 13 is_stmt 0
	jalr	a5
.LVL102:
	.loc 1 445 13 is_stmt 1
	.loc 1 445 20 is_stmt 0
	j	.L72
.LVL103:
.L74:
	.loc 1 415 28 is_stmt 1 discriminator 2
	.loc 1 415 21 discriminator 2
	.loc 1 415 9 is_stmt 0 discriminator 2
	addi	s5,s5,1
.LVL104:
	bne	s5,s6,.L75
	.loc 1 425 9 is_stmt 1
	lw	a5,24(s1)
	jalr	a5
.LVL105:
	.loc 1 426 9
	.loc 1 426 26 is_stmt 0
	lbu	a3,-39(s0)
	.loc 1 426 17
	lbu	a4,-40(s0)
	.loc 1 426 35
	lbu	a5,-38(s0)
	.loc 1 426 44
	lbu	a2,-37(s0)
	.loc 1 426 21
	add	a4,a4,a3
	.loc 1 426 55
	lbu	a3,-36(s0)
	.loc 1 426 30
	add	a4,a4,a5
	.loc 1 426 39
	add	a4,a4,a2
	.loc 1 426 12
	bne	a4,a3,.L76
	lhu	a3,-38(s0)
	slli	a4,a3,8
	slli	a3,a3,16
	srli	a3,a3,16
	srli	a3,a3,8
	or	a4,a4,a3
	.loc 1 431 39
	li	a3,10
	mul	a5,a5,a3
	slli	a4,a4,16
	srli	a4,a4,16
	.loc 1 428 13 is_stmt 1
	.loc 1 430 22 is_stmt 0
	sh	a4,0(s4)
	lui	a3,%hi(.LC7)
	.loc 1 431 44
	add	a5,a5,a2
	.loc 1 428 16
	slli	a2,a2,24
	srai	a2,a2,24
	bge	a2,zero,.L77
	.loc 1 430 17 is_stmt 1
	.loc 1 431 17
	.loc 1 431 54 is_stmt 0
	andi	a5,a5,-129
	.loc 1 431 29
	neg	a5,a5
.L77:
	.loc 1 435 17 is_stmt 1
	.loc 1 436 17
	.loc 1 436 21 is_stmt 0
	fcvt.s.w	fa5,a5
	.loc 1 436 51
	flw	fa4,%lo(.LC7)(a3)
	.loc 1 439 20
	li	s3,0
	.loc 1 436 51
	fdiv.s	fa5,fa5,fa4
	.loc 1 436 19
	fsw	fa5,0(s2)
.LVL106:
.L72:
	.loc 1 454 1
	lw	ra,44(sp)
	.cfi_remember_state
	.cfi_restore 1
	lw	s0,40(sp)
	.cfi_restore 8
	.cfi_def_cfa 2, 48
	lw	s1,36(sp)
	.cfi_restore 9
	lw	s2,32(sp)
	.cfi_restore 18
	lw	s4,24(sp)
	.cfi_restore 20
	lw	s5,20(sp)
	.cfi_restore 21
	lw	s6,16(sp)
	.cfi_restore 22
	mv	a0,s3
	lw	s3,28(sp)
	.cfi_restore 19
	addi	sp,sp,48
	.cfi_def_cfa_offset 0
	jr	ra
.LVL107:
.L76:
	.cfi_restore_state
	.loc 1 443 13 is_stmt 1
	lui	a0,%hi(.LC5)
	lw	a5,32(s1)
	addi	a0,a0,%lo(.LC5)
	j	.L82
.L73:
	.loc 1 450 9
	lui	a0,%hi(.LC6)
	lw	a5,32(s1)
	addi	a0,a0,%lo(.LC6)
	j	.L82
.LVL108:
.L79:
	.loc 1 409 16 is_stmt 0
	li	s3,3
	j	.L72
	.cfi_endproc
.LFE9:
	.size	dht11_read_temperature, .-dht11_read_temperature
	.section	.rodata.dht11_init.str1.4,"aMS",@progbits,1
	.align	2
.LC8:
	.string	"dht11: bus_init is null.\n"
	.align	2
.LC9:
	.string	"dht11: bus_deinit is null.\n"
	.align	2
.LC10:
	.string	"dht11: bus_read is null.\n"
	.align	2
.LC11:
	.string	"dht11: bus_write is null.\n"
	.align	2
.LC12:
	.string	"dht11: delay_ms is null.\n"
	.align	2
.LC13:
	.string	"dht11: delay_us is null.\n"
	.align	2
.LC14:
	.string	"dht11: enable_irq is null.\n"
	.align	2
.LC15:
	.string	"dht11: disable_irq is null.\n"
	.align	2
.LC16:
	.string	"dht11: bus init failed.\n"
	.section	.text.dht11_init,"ax",@progbits
	.align	1
	.globl	dht11_init
	.type	dht11_init, @function
dht11_init:
.LFB10:
	.loc 1 468 1 is_stmt 1
	.cfi_startproc
.LVL109:
	.loc 1 469 5
	.loc 1 469 8 is_stmt 0
	beq	a0,zero,.L95
	.loc 1 468 1
	addi	sp,sp,-16
	.cfi_def_cfa_offset 16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	.cfi_offset 8, -8
	.cfi_offset 9, -12
	.cfi_offset 1, -4
	addi	s0,sp,16
	.cfi_def_cfa 8, 0
	.loc 1 473 15
	lw	a5,32(a0)
	mv	s1,a0
	.loc 1 473 5 is_stmt 1
	.loc 1 475 16 is_stmt 0
	li	a0,3
.LVL110:
	.loc 1 473 8
	beq	a5,zero,.L84
	.loc 1 477 5 is_stmt 1
	.loc 1 477 15 is_stmt 0
	lw	a4,0(s1)
	.loc 1 477 8
	bne	a4,zero,.L85
	.loc 1 479 9 is_stmt 1
	lui	a0,%hi(.LC8)
	addi	a0,a0,%lo(.LC8)
.L101:
	.loc 1 485 9 is_stmt 0
	jalr	a5
.LVL111:
	.loc 1 487 9 is_stmt 1
	.loc 1 487 16 is_stmt 0
	li	a0,3
.L84:
	.loc 1 542 1
	lw	ra,12(sp)
	.cfi_remember_state
	.cfi_restore 1
	lw	s0,8(sp)
	.cfi_restore 8
	.cfi_def_cfa 2, 16
	lw	s1,4(sp)
	.cfi_restore 9
.LVL112:
	addi	sp,sp,16
	.cfi_def_cfa_offset 0
	jr	ra
.LVL113:
.L85:
	.cfi_restore_state
	.loc 1 483 5 is_stmt 1
	.loc 1 483 8 is_stmt 0
	lw	a3,12(s1)
	bne	a3,zero,.L86
	.loc 1 485 9 is_stmt 1
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	j	.L101
.L86:
	.loc 1 489 5
	.loc 1 489 8 is_stmt 0
	lw	a3,4(s1)
	bne	a3,zero,.L87
	.loc 1 491 9 is_stmt 1
	lui	a0,%hi(.LC10)
	addi	a0,a0,%lo(.LC10)
	j	.L101
.L87:
	.loc 1 495 5
	.loc 1 495 8 is_stmt 0
	lw	a3,8(s1)
	bne	a3,zero,.L88
	.loc 1 497 9 is_stmt 1
	lui	a0,%hi(.LC11)
	addi	a0,a0,%lo(.LC11)
	j	.L101
.L88:
	.loc 1 501 5
	.loc 1 501 8 is_stmt 0
	lw	a3,16(s1)
	bne	a3,zero,.L89
	.loc 1 503 9 is_stmt 1
	lui	a0,%hi(.LC12)
	addi	a0,a0,%lo(.LC12)
	j	.L101
.L89:
	.loc 1 507 5
	.loc 1 507 8 is_stmt 0
	lw	a3,20(s1)
	bne	a3,zero,.L90
	.loc 1 509 9 is_stmt 1
	lui	a0,%hi(.LC13)
	addi	a0,a0,%lo(.LC13)
	j	.L101
.L90:
	.loc 1 513 5
	.loc 1 513 8 is_stmt 0
	lw	a3,24(s1)
	bne	a3,zero,.L91
	.loc 1 515 9 is_stmt 1
	lui	a0,%hi(.LC14)
	addi	a0,a0,%lo(.LC14)
	j	.L101
.L91:
	.loc 1 519 5
	.loc 1 519 8 is_stmt 0
	lw	a3,28(s1)
	bne	a3,zero,.L92
	.loc 1 521 9 is_stmt 1
	lui	a0,%hi(.LC15)
	addi	a0,a0,%lo(.LC15)
	j	.L101
.L92:
	.loc 1 526 5
	.loc 1 526 9 is_stmt 0
	jalr	a4
.LVL114:
	.loc 1 526 8
	beq	a0,zero,.L93
	.loc 1 528 9 is_stmt 1
	lw	a5,32(s1)
	lui	a0,%hi(.LC16)
	addi	a0,a0,%lo(.LC16)
	jalr	a5
.LVL115:
	.loc 1 530 9
	.loc 1 530 16 is_stmt 0
	li	a0,1
	j	.L84
.L93:
	.loc 1 532 5 is_stmt 1
	.loc 1 532 9 is_stmt 0
	mv	a0,s1
	call	a_dht11_reset
.LVL116:
	.loc 1 532 8
	beq	a0,zero,.L94
	.loc 1 534 9 is_stmt 1
	lw	a5,32(s1)
	lui	a0,%hi(.LC6)
	addi	a0,a0,%lo(.LC6)
	jalr	a5
.LVL117:
	.loc 1 535 9
	.loc 1 535 15 is_stmt 0
	lw	a5,12(s1)
	jalr	a5
.LVL118:
	.loc 1 537 9 is_stmt 1
	.loc 1 537 16 is_stmt 0
	li	a0,4
	j	.L84
.L94:
	.loc 1 539 5 is_stmt 1
	.loc 1 539 20 is_stmt 0
	li	a5,1
	sb	a5,36(s1)
	.loc 1 541 5 is_stmt 1
	.loc 1 541 12 is_stmt 0
	j	.L84
.LVL119:
.L95:
	.cfi_def_cfa_register 2
	.cfi_restore 1
	.cfi_restore 8
	.cfi_restore 9
	.loc 1 471 16
	li	a0,2
.LVL120:
	.loc 1 542 1
	ret
	.cfi_endproc
.LFE10:
	.size	dht11_init, .-dht11_init
	.section	.rodata.dht11_deinit.str1.4,"aMS",@progbits,1
	.align	2
.LC17:
	.string	"dht11: deinit failed.\n"
	.section	.text.dht11_deinit,"ax",@progbits
	.align	1
	.globl	dht11_deinit
	.type	dht11_deinit, @function
dht11_deinit:
.LFB11:
	.loc 1 555 1 is_stmt 1
	.cfi_startproc
.LVL121:
	.loc 1 556 5
	.loc 1 556 8 is_stmt 0
	beq	a0,zero,.L105
	.loc 1 555 1
	addi	sp,sp,-16
	.cfi_def_cfa_offset 16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	.cfi_offset 8, -8
	.cfi_offset 9, -12
	.cfi_offset 1, -4
	addi	s0,sp,16
	.cfi_def_cfa 8, 0
	.loc 1 560 15
	lbu	a4,36(a0)
	.loc 1 560 8
	li	a5,1
	mv	s1,a0
	.loc 1 560 5 is_stmt 1
	.loc 1 562 16 is_stmt 0
	li	a0,3
.LVL122:
	.loc 1 560 8
	bne	a4,a5,.L103
	.loc 1 565 5 is_stmt 1
	.loc 1 565 9 is_stmt 0
	lw	a5,12(s1)
	jalr	a5
.LVL123:
	.loc 1 565 8
	beq	a0,zero,.L104
	.loc 1 567 9 is_stmt 1
	lw	a5,32(s1)
	lui	a0,%hi(.LC17)
	addi	a0,a0,%lo(.LC17)
	jalr	a5
.LVL124:
	.loc 1 569 9
	.loc 1 569 16 is_stmt 0
	li	a0,1
.L103:
	.loc 1 574 1
	lw	ra,12(sp)
	.cfi_remember_state
	.cfi_restore 1
	lw	s0,8(sp)
	.cfi_restore 8
	.cfi_def_cfa 2, 16
	lw	s1,4(sp)
	.cfi_restore 9
.LVL125:
	addi	sp,sp,16
	.cfi_def_cfa_offset 0
	jr	ra
.LVL126:
.L104:
	.cfi_restore_state
	.loc 1 571 5 is_stmt 1
	.loc 1 571 20 is_stmt 0
	sb	zero,36(s1)
	.loc 1 573 5 is_stmt 1
	.loc 1 573 12 is_stmt 0
	j	.L103
.LVL127:
.L105:
	.cfi_def_cfa_register 2
	.cfi_restore 1
	.cfi_restore 8
	.cfi_restore 9
	.loc 1 558 16
	li	a0,2
.LVL128:
	.loc 1 574 1
	ret
	.cfi_endproc
.LFE11:
	.size	dht11_deinit, .-dht11_deinit
	.section	.rodata.dht11_info.str1.4,"aMS",@progbits,1
	.align	2
.LC18:
	.string	"AoSong DHT11"
	.align	2
.LC19:
	.string	"Aosong"
	.align	2
.LC20:
	.string	"GPIO"
	.section	.text.dht11_info,"ax",@progbits
	.align	1
	.globl	dht11_info
	.type	dht11_info, @function
dht11_info:
.LFB12:
	.loc 1 585 1 is_stmt 1
	.cfi_startproc
.LVL129:
	.loc 1 586 5
	.loc 1 586 8 is_stmt 0
	beq	a0,zero,.L113
	.loc 1 585 1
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
	.loc 1 591 5
	li	a2,96
	li	a1,0
	mv	s1,a0
	.loc 1 591 5 is_stmt 1
	call	memset
.LVL130:
	.loc 1 592 5
	lui	a1,%hi(.LC18)
	li	a2,32
	addi	a1,a1,%lo(.LC18)
	mv	a0,s1
	call	strncpy
.LVL131:
	.loc 1 593 5
	lui	a1,%hi(.LC19)
	li	a2,32
	addi	a1,a1,%lo(.LC19)
	addi	a0,s1,32
	call	strncpy
.LVL132:
	.loc 1 594 5
	lui	a1,%hi(.LC20)
	addi	a0,s1,64
	li	a2,8
	addi	a1,a1,%lo(.LC20)
	call	strncpy
.LVL133:
	.loc 1 595 5
	.loc 1 595 32 is_stmt 0
	lui	a5,%hi(.LC21)
	flw	fa5,%lo(.LC21)(a5)
	.loc 1 596 32
	lui	a5,%hi(.LC22)
	.loc 1 602 12
	li	a0,0
	.loc 1 595 32
	fsw	fa5,72(s1)
	.loc 1 596 5 is_stmt 1
	.loc 1 596 32 is_stmt 0
	flw	fa5,%lo(.LC22)(a5)
	.loc 1 597 26
	lui	a5,%hi(.LC23)
	.loc 1 596 32
	fsw	fa5,76(s1)
	.loc 1 597 5 is_stmt 1
	.loc 1 597 26 is_stmt 0
	flw	fa5,%lo(.LC23)(a5)
	.loc 1 598 27
	lui	a5,%hi(.LC24)
	.loc 1 597 26
	fsw	fa5,80(s1)
	.loc 1 598 5 is_stmt 1
	.loc 1 598 27 is_stmt 0
	flw	fa5,%lo(.LC24)(a5)
	.loc 1 599 27
	lui	a5,%hi(.LC25)
	.loc 1 598 27
	fsw	fa5,88(s1)
	.loc 1 599 5 is_stmt 1
	.loc 1 599 27 is_stmt 0
	flw	fa5,%lo(.LC25)(a5)
	.loc 1 600 26
	li	a5,2000
	sw	a5,92(s1)
	.loc 1 599 27
	fsw	fa5,84(s1)
	.loc 1 600 5 is_stmt 1
	.loc 1 602 5
	.loc 1 603 1 is_stmt 0
	lw	ra,12(sp)
	.cfi_restore 1
	lw	s0,8(sp)
	.cfi_restore 8
	.cfi_def_cfa 2, 16
	lw	s1,4(sp)
	.cfi_restore 9
.LVL134:
	addi	sp,sp,16
	.cfi_def_cfa_offset 0
	jr	ra
.LVL135:
.L113:
	.loc 1 588 16
	li	a0,2
.LVL136:
	.loc 1 603 1
	ret
	.cfi_endproc
.LFE12:
	.size	dht11_info, .-dht11_info
	.section	.srodata.cst4,"aM",@progbits,4
	.align	2
.LC7:
	.word	1092616192
	.align	2
.LC21:
	.word	1079194419
	.align	2
.LC22:
	.word	1085276160
	.align	2
.LC23:
	.word	1065353216
	.align	2
.LC24:
	.word	1114636288
	.align	2
.LC25:
	.word	-1046478848
	.text
.Letext0:
	.file 2 "c:\\msys64\\home\\ridb4\\ai-thinker-wb2\\toolchain\\riscv\\msys\\riscv64-unknown-elf\\include\\machine\\_default_types.h"
	.file 3 "c:\\msys64\\home\\ridb4\\ai-thinker-wb2\\toolchain\\riscv\\msys\\riscv64-unknown-elf\\include\\sys\\_stdint.h"
	.file 4 "C:/msys64/home/ridb4/Ai-Thinker-WB2/applications/wifi/ble_slave/ble_slave/driver_dht11.h"
	.file 5 "c:\\msys64\\home\\ridb4\\ai-thinker-wb2\\toolchain\\riscv\\msys\\riscv64-unknown-elf\\include\\string.h"
	.section	.debug_info,"",@progbits
.Ldebug_info0:
	.4byte	0x905
	.2byte	0x4
	.4byte	.Ldebug_abbrev0
	.byte	0x4
	.byte	0x1
	.4byte	.LASF60
	.byte	0xc
	.4byte	.LASF61
	.4byte	.LASF62
	.4byte	.Ldebug_ranges0+0x38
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
	.byte	0x8
	.4byte	0x96
	.4byte	0xbd
	.byte	0x9
	.4byte	0x88
	.byte	0x7
	.byte	0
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
	.byte	0xa
	.4byte	.LASF27
	.byte	0x28
	.byte	0x4
	.byte	0x3f
	.byte	0x10
	.4byte	0x171
	.byte	0xb
	.4byte	.LASF16
	.byte	0x4
	.byte	0x41
	.byte	0xf
	.4byte	0x176
	.byte	0
	.byte	0xb
	.4byte	.LASF17
	.byte	0x4
	.byte	0x42
	.byte	0xf
	.4byte	0x191
	.byte	0x4
	.byte	0xb
	.4byte	.LASF18
	.byte	0x4
	.byte	0x43
	.byte	0xf
	.4byte	0x1a6
	.byte	0x8
	.byte	0xb
	.4byte	.LASF19
	.byte	0x4
	.byte	0x44
	.byte	0xf
	.4byte	0x176
	.byte	0xc
	.byte	0xb
	.4byte	.LASF20
	.byte	0x4
	.byte	0x45
	.byte	0xc
	.4byte	0x1b7
	.byte	0x10
	.byte	0xb
	.4byte	.LASF21
	.byte	0x4
	.byte	0x46
	.byte	0xc
	.4byte	0x1b7
	.byte	0x14
	.byte	0xb
	.4byte	.LASF22
	.byte	0x4
	.byte	0x47
	.byte	0xc
	.4byte	0x8f
	.byte	0x18
	.byte	0xb
	.4byte	.LASF23
	.byte	0x4
	.byte	0x48
	.byte	0xc
	.4byte	0x8f
	.byte	0x1c
	.byte	0xb
	.4byte	.LASF24
	.byte	0x4
	.byte	0x49
	.byte	0xc
	.4byte	0x1c9
	.byte	0x20
	.byte	0xb
	.4byte	.LASF25
	.byte	0x4
	.byte	0x4a
	.byte	0xd
	.4byte	0xbd
	.byte	0x24
	.byte	0
	.byte	0xc
	.4byte	0xbd
	.byte	0x5
	.byte	0x4
	.4byte	0x171
	.byte	0xd
	.4byte	0xbd
	.4byte	0x18b
	.byte	0xe
	.4byte	0x18b
	.byte	0
	.byte	0x5
	.byte	0x4
	.4byte	0xbd
	.byte	0x5
	.byte	0x4
	.4byte	0x17c
	.byte	0xd
	.4byte	0xbd
	.4byte	0x1a6
	.byte	0xe
	.4byte	0xbd
	.byte	0
	.byte	0x5
	.byte	0x4
	.4byte	0x197
	.byte	0xf
	.4byte	0x1b7
	.byte	0xe
	.4byte	0xd5
	.byte	0
	.byte	0x5
	.byte	0x4
	.4byte	0x1ac
	.byte	0xf
	.4byte	0x1c9
	.byte	0xe
	.4byte	0xa8
	.byte	0x10
	.byte	0
	.byte	0x5
	.byte	0x4
	.4byte	0x1bd
	.byte	0x3
	.4byte	.LASF26
	.byte	0x4
	.byte	0x4b
	.byte	0x3
	.4byte	0xe1
	.byte	0xa
	.4byte	.LASF28
	.byte	0x60
	.byte	0x4
	.byte	0x50
	.byte	0x10
	.4byte	0x25e
	.byte	0xb
	.4byte	.LASF29
	.byte	0x4
	.byte	0x52
	.byte	0xa
	.4byte	0x25e
	.byte	0
	.byte	0xb
	.4byte	.LASF30
	.byte	0x4
	.byte	0x53
	.byte	0xa
	.4byte	0x25e
	.byte	0x20
	.byte	0xb
	.4byte	.LASF31
	.byte	0x4
	.byte	0x54
	.byte	0xa
	.4byte	0xad
	.byte	0x40
	.byte	0xb
	.4byte	.LASF32
	.byte	0x4
	.byte	0x55
	.byte	0xb
	.4byte	0x26e
	.byte	0x48
	.byte	0xb
	.4byte	.LASF33
	.byte	0x4
	.byte	0x56
	.byte	0xb
	.4byte	0x26e
	.byte	0x4c
	.byte	0xb
	.4byte	.LASF34
	.byte	0x4
	.byte	0x57
	.byte	0xb
	.4byte	0x26e
	.byte	0x50
	.byte	0xb
	.4byte	.LASF35
	.byte	0x4
	.byte	0x58
	.byte	0xb
	.4byte	0x26e
	.byte	0x54
	.byte	0xb
	.4byte	.LASF36
	.byte	0x4
	.byte	0x59
	.byte	0xb
	.4byte	0x26e
	.byte	0x58
	.byte	0xb
	.4byte	.LASF37
	.byte	0x4
	.byte	0x5a
	.byte	0xe
	.4byte	0xd5
	.byte	0x5c
	.byte	0
	.byte	0x8
	.4byte	0x96
	.4byte	0x26e
	.byte	0x9
	.4byte	0x88
	.byte	0x1f
	.byte	0
	.byte	0x2
	.byte	0x4
	.byte	0x4
	.4byte	.LASF38
	.byte	0x3
	.4byte	.LASF39
	.byte	0x4
	.byte	0x5b
	.byte	0x3
	.4byte	0x1db
	.byte	0x11
	.4byte	.LASF40
	.byte	0x1
	.2byte	0x248
	.byte	0x9
	.4byte	0xbd
	.4byte	.LFB12
	.4byte	.LFE12-.LFB12
	.byte	0x1
	.byte	0x9c
	.4byte	0x332
	.byte	0x12
	.4byte	.LASF42
	.byte	0x1
	.2byte	0x248
	.byte	0x22
	.4byte	0x332
	.4byte	.LLST30
	.byte	0x13
	.4byte	.LVL130
	.4byte	0x8f0
	.4byte	0x2cc
	.byte	0x14
	.byte	0x1
	.byte	0x5a
	.byte	0x2
	.byte	0x79
	.byte	0
	.byte	0x14
	.byte	0x1
	.byte	0x5b
	.byte	0x1
	.byte	0x30
	.byte	0x14
	.byte	0x1
	.byte	0x5c
	.byte	0x2
	.byte	0x8
	.byte	0x60
	.byte	0
	.byte	0x13
	.4byte	.LVL131
	.4byte	0x8fc
	.4byte	0x2ef
	.byte	0x14
	.byte	0x1
	.byte	0x5a
	.byte	0x2
	.byte	0x79
	.byte	0
	.byte	0x14
	.byte	0x1
	.byte	0x5b
	.byte	0x5
	.byte	0x3
	.4byte	.LC18
	.byte	0x14
	.byte	0x1
	.byte	0x5c
	.byte	0x2
	.byte	0x8
	.byte	0x20
	.byte	0
	.byte	0x13
	.4byte	.LVL132
	.4byte	0x8fc
	.4byte	0x312
	.byte	0x14
	.byte	0x1
	.byte	0x5a
	.byte	0x2
	.byte	0x79
	.byte	0x20
	.byte	0x14
	.byte	0x1
	.byte	0x5b
	.byte	0x5
	.byte	0x3
	.4byte	.LC19
	.byte	0x14
	.byte	0x1
	.byte	0x5c
	.byte	0x2
	.byte	0x8
	.byte	0x20
	.byte	0
	.byte	0x15
	.4byte	.LVL133
	.4byte	0x8fc
	.byte	0x14
	.byte	0x1
	.byte	0x5a
	.byte	0x3
	.byte	0x79
	.byte	0xc0,0
	.byte	0x14
	.byte	0x1
	.byte	0x5b
	.byte	0x5
	.byte	0x3
	.4byte	.LC20
	.byte	0x14
	.byte	0x1
	.byte	0x5c
	.byte	0x1
	.byte	0x38
	.byte	0
	.byte	0
	.byte	0x5
	.byte	0x4
	.4byte	0x275
	.byte	0x16
	.4byte	.LASF41
	.byte	0x1
	.2byte	0x22a
	.byte	0x9
	.4byte	0xbd
	.4byte	.LFB11
	.4byte	.LFE11-.LFB11
	.byte	0x1
	.byte	0x9c
	.4byte	0x374
	.byte	0x12
	.4byte	.LASF43
	.byte	0x1
	.2byte	0x22a
	.byte	0x26
	.4byte	0x374
	.4byte	.LLST29
	.byte	0x17
	.4byte	.LVL124
	.byte	0x14
	.byte	0x1
	.byte	0x5a
	.byte	0x5
	.byte	0x3
	.4byte	.LC17
	.byte	0
	.byte	0
	.byte	0x5
	.byte	0x4
	.4byte	0x1cf
	.byte	0x16
	.4byte	.LASF44
	.byte	0x1
	.2byte	0x1d3
	.byte	0x9
	.4byte	0xbd
	.4byte	.LFB10
	.4byte	.LFE10-.LFB10
	.byte	0x1
	.byte	0x9c
	.4byte	0x3dd
	.byte	0x12
	.4byte	.LASF43
	.byte	0x1
	.2byte	0x1d3
	.byte	0x24
	.4byte	0x374
	.4byte	.LLST28
	.byte	0x18
	.4byte	.LVL115
	.4byte	0x3b9
	.byte	0x14
	.byte	0x1
	.byte	0x5a
	.byte	0x5
	.byte	0x3
	.4byte	.LC16
	.byte	0
	.byte	0x13
	.4byte	.LVL116
	.4byte	0x67f
	.4byte	0x3cd
	.byte	0x14
	.byte	0x1
	.byte	0x5a
	.byte	0x2
	.byte	0x79
	.byte	0
	.byte	0
	.byte	0x17
	.4byte	.LVL117
	.byte	0x14
	.byte	0x1
	.byte	0x5a
	.byte	0x5
	.byte	0x3
	.4byte	.LC6
	.byte	0
	.byte	0
	.byte	0x16
	.4byte	.LASF45
	.byte	0x1
	.2byte	0x18e
	.byte	0x9
	.4byte	0xbd
	.4byte	.LFB9
	.4byte	.LFE9-.LFB9
	.byte	0x1
	.byte	0x9c
	.4byte	0x479
	.byte	0x12
	.4byte	.LASF43
	.byte	0x1
	.2byte	0x18e
	.byte	0x30
	.4byte	0x374
	.4byte	.LLST24
	.byte	0x19
	.string	"raw"
	.byte	0x1
	.2byte	0x18e
	.byte	0x42
	.4byte	0x479
	.4byte	.LLST25
	.byte	0x19
	.string	"s"
	.byte	0x1
	.2byte	0x18e
	.byte	0x4e
	.4byte	0x47f
	.4byte	.LLST26
	.byte	0x1a
	.string	"buf"
	.byte	0x1
	.2byte	0x190
	.byte	0xd
	.4byte	0x485
	.byte	0x2
	.byte	0x91
	.byte	0x58
	.byte	0x1b
	.string	"i"
	.byte	0x1
	.2byte	0x191
	.byte	0xd
	.4byte	0xbd
	.4byte	.LLST27
	.byte	0x13
	.4byte	.LVL97
	.4byte	0x67f
	.4byte	0x45c
	.byte	0x14
	.byte	0x1
	.byte	0x5a
	.byte	0x2
	.byte	0x79
	.byte	0
	.byte	0
	.byte	0x15
	.4byte	.LVL99
	.4byte	0x5f1
	.byte	0x14
	.byte	0x1
	.byte	0x5a
	.byte	0x2
	.byte	0x79
	.byte	0
	.byte	0x14
	.byte	0x1
	.byte	0x5b
	.byte	0x8
	.byte	0x78
	.byte	0
	.byte	0x85
	.byte	0
	.byte	0x22
	.byte	0x8
	.byte	0x28
	.byte	0x1c
	.byte	0
	.byte	0
	.byte	0x5
	.byte	0x4
	.4byte	0xc9
	.byte	0x5
	.byte	0x4
	.4byte	0x26e
	.byte	0x8
	.4byte	0xbd
	.4byte	0x495
	.byte	0x9
	.4byte	0x88
	.byte	0x4
	.byte	0
	.byte	0x16
	.4byte	.LASF46
	.byte	0x1
	.2byte	0x144
	.byte	0x9
	.4byte	0xbd
	.4byte	.LFB8
	.4byte	.LFE8-.LFB8
	.byte	0x1
	.byte	0x9c
	.4byte	0x555
	.byte	0x12
	.4byte	.LASF43
	.byte	0x1
	.2byte	0x144
	.byte	0x39
	.4byte	0x374
	.4byte	.LLST18
	.byte	0x12
	.4byte	.LASF47
	.byte	0x1
	.2byte	0x144
	.byte	0x4b
	.4byte	0x479
	.4byte	.LLST19
	.byte	0x12
	.4byte	.LASF48
	.byte	0x1
	.2byte	0x144
	.byte	0x63
	.4byte	0x47f
	.4byte	.LLST20
	.byte	0x12
	.4byte	.LASF49
	.byte	0x1
	.2byte	0x145
	.byte	0x33
	.4byte	0x479
	.4byte	.LLST21
	.byte	0x12
	.4byte	.LASF50
	.byte	0x1
	.2byte	0x145
	.byte	0x4a
	.4byte	0x18b
	.4byte	.LLST22
	.byte	0x1a
	.string	"buf"
	.byte	0x1
	.2byte	0x147
	.byte	0xd
	.4byte	0x485
	.byte	0x2
	.byte	0x91
	.byte	0x48
	.byte	0x1b
	.string	"i"
	.byte	0x1
	.2byte	0x148
	.byte	0xd
	.4byte	0xbd
	.4byte	.LLST23
	.byte	0x13
	.4byte	.LVL84
	.4byte	0x67f
	.4byte	0x538
	.byte	0x14
	.byte	0x1
	.byte	0x5a
	.byte	0x2
	.byte	0x79
	.byte	0
	.byte	0
	.byte	0x15
	.4byte	.LVL86
	.4byte	0x5f1
	.byte	0x14
	.byte	0x1
	.byte	0x5a
	.byte	0x2
	.byte	0x79
	.byte	0
	.byte	0x14
	.byte	0x1
	.byte	0x5b
	.byte	0x8
	.byte	0x78
	.byte	0
	.byte	0x87
	.byte	0
	.byte	0x22
	.byte	0x8
	.byte	0x38
	.byte	0x1c
	.byte	0
	.byte	0
	.byte	0x16
	.4byte	.LASF51
	.byte	0x1
	.2byte	0x104
	.byte	0x9
	.4byte	0xbd
	.4byte	.LFB7
	.4byte	.LFE7-.LFB7
	.byte	0x1
	.byte	0x9c
	.4byte	0x5f1
	.byte	0x12
	.4byte	.LASF43
	.byte	0x1
	.2byte	0x104
	.byte	0x2d
	.4byte	0x374
	.4byte	.LLST14
	.byte	0x19
	.string	"raw"
	.byte	0x1
	.2byte	0x104
	.byte	0x3f
	.4byte	0x479
	.4byte	.LLST15
	.byte	0x19
	.string	"s"
	.byte	0x1
	.2byte	0x104
	.byte	0x4d
	.4byte	0x18b
	.4byte	.LLST16
	.byte	0x1a
	.string	"buf"
	.byte	0x1
	.2byte	0x106
	.byte	0xd
	.4byte	0x485
	.byte	0x2
	.byte	0x91
	.byte	0x58
	.byte	0x1b
	.string	"i"
	.byte	0x1
	.2byte	0x107
	.byte	0xd
	.4byte	0xbd
	.4byte	.LLST17
	.byte	0x13
	.4byte	.LVL71
	.4byte	0x67f
	.4byte	0x5d4
	.byte	0x14
	.byte	0x1
	.byte	0x5a
	.byte	0x2
	.byte	0x79
	.byte	0
	.byte	0
	.byte	0x15
	.4byte	.LVL73
	.4byte	0x5f1
	.byte	0x14
	.byte	0x1
	.byte	0x5a
	.byte	0x2
	.byte	0x79
	.byte	0
	.byte	0x14
	.byte	0x1
	.byte	0x5b
	.byte	0x8
	.byte	0x78
	.byte	0
	.byte	0x85
	.byte	0
	.byte	0x22
	.byte	0x8
	.byte	0x28
	.byte	0x1c
	.byte	0
	.byte	0
	.byte	0x1c
	.4byte	.LASF54
	.byte	0x1
	.byte	0xe1
	.byte	0x10
	.4byte	0xbd
	.byte	0x1
	.4byte	0x63d
	.byte	0x1d
	.4byte	.LASF43
	.byte	0x1
	.byte	0xe1
	.byte	0x32
	.4byte	0x374
	.byte	0x1d
	.4byte	.LASF52
	.byte	0x1
	.byte	0xe1
	.byte	0x43
	.4byte	0x18b
	.byte	0x1e
	.string	"i"
	.byte	0x1
	.byte	0xe3
	.byte	0xd
	.4byte	0xbd
	.byte	0x1e
	.string	"res"
	.byte	0x1
	.byte	0xe4
	.byte	0xd
	.4byte	0xbd
	.byte	0x1f
	.4byte	.LASF53
	.byte	0x1
	.byte	0xe5
	.byte	0xd
	.4byte	0xbd
	.byte	0
	.byte	0x1c
	.4byte	.LASF55
	.byte	0x1
	.byte	0x9e
	.byte	0x10
	.4byte	0xbd
	.byte	0x1
	.4byte	0x67f
	.byte	0x1d
	.4byte	.LASF43
	.byte	0x1
	.byte	0x9e
	.byte	0x31
	.4byte	0x374
	.byte	0x1d
	.4byte	.LASF53
	.byte	0x1
	.byte	0x9e
	.byte	0x42
	.4byte	0x18b
	.byte	0x1f
	.4byte	.LASF56
	.byte	0x1
	.byte	0xa0
	.byte	0xd
	.4byte	0xbd
	.byte	0x1e
	.string	"res"
	.byte	0x1
	.byte	0xa1
	.byte	0xd
	.4byte	0xbd
	.byte	0
	.byte	0x1c
	.4byte	.LASF57
	.byte	0x1
	.byte	0x3c
	.byte	0x10
	.4byte	0xbd
	.byte	0x1
	.4byte	0x6c1
	.byte	0x1d
	.4byte	.LASF43
	.byte	0x1
	.byte	0x3c
	.byte	0x2e
	.4byte	0x374
	.byte	0x1f
	.4byte	.LASF56
	.byte	0x1
	.byte	0x3e
	.byte	0xd
	.4byte	0xbd
	.byte	0x1e
	.string	"res"
	.byte	0x1
	.byte	0x3f
	.byte	0xd
	.4byte	0xbd
	.byte	0x1f
	.4byte	.LASF53
	.byte	0x1
	.byte	0x40
	.byte	0xd
	.4byte	0xbd
	.byte	0
	.byte	0x20
	.4byte	0x67f
	.4byte	.LFB4
	.4byte	.LFE4-.LFB4
	.byte	0x1
	.byte	0x9c
	.4byte	0x7c2
	.byte	0x21
	.4byte	0x690
	.4byte	.LLST0
	.byte	0x22
	.4byte	0x69c
	.byte	0
	.byte	0x23
	.4byte	0x6a8
	.4byte	.LLST1
	.byte	0x24
	.4byte	0x6b4
	.byte	0x25
	.4byte	0x67f
	.4byte	.LBB4
	.4byte	.Ldebug_ranges0+0
	.byte	0x1
	.byte	0x3c
	.byte	0x10
	.4byte	0x7b6
	.byte	0x21
	.4byte	0x690
	.4byte	.LLST2
	.byte	0x26
	.4byte	.Ldebug_ranges0+0
	.byte	0x23
	.4byte	0x69c
	.4byte	.LLST3
	.byte	0x23
	.4byte	0x6a8
	.4byte	.LLST4
	.byte	0x27
	.4byte	0x6b4
	.byte	0x2
	.byte	0x91
	.byte	0x5f
	.byte	0x18
	.4byte	.LVL8
	.4byte	0x73c
	.byte	0x14
	.byte	0x1
	.byte	0x5a
	.byte	0x1
	.byte	0x44
	.byte	0
	.byte	0x18
	.4byte	.LVL10
	.4byte	0x74b
	.byte	0x14
	.byte	0x1
	.byte	0x5a
	.byte	0x1
	.byte	0x31
	.byte	0
	.byte	0x18
	.4byte	.LVL14
	.4byte	0x75a
	.byte	0x14
	.byte	0x1
	.byte	0x5a
	.byte	0x1
	.byte	0x4e
	.byte	0
	.byte	0x18
	.4byte	.LVL15
	.4byte	0x76a
	.byte	0x14
	.byte	0x1
	.byte	0x5a
	.byte	0x2
	.byte	0x78
	.byte	0x5f
	.byte	0
	.byte	0x18
	.4byte	.LVL19
	.4byte	0x77a
	.byte	0x14
	.byte	0x1
	.byte	0x5a
	.byte	0x2
	.byte	0x78
	.byte	0x5f
	.byte	0
	.byte	0x18
	.4byte	.LVL23
	.4byte	0x789
	.byte	0x14
	.byte	0x1
	.byte	0x5a
	.byte	0x1
	.byte	0x31
	.byte	0
	.byte	0x18
	.4byte	.LVL28
	.4byte	0x799
	.byte	0x14
	.byte	0x1
	.byte	0x5a
	.byte	0x2
	.byte	0x78
	.byte	0x5f
	.byte	0
	.byte	0x18
	.4byte	.LVL31
	.4byte	0x7a9
	.byte	0x14
	.byte	0x1
	.byte	0x5a
	.byte	0x2
	.byte	0x78
	.byte	0x5f
	.byte	0
	.byte	0x17
	.4byte	.LVL35
	.byte	0x14
	.byte	0x1
	.byte	0x5a
	.byte	0x1
	.byte	0x31
	.byte	0
	.byte	0
	.byte	0
	.byte	0x17
	.4byte	.LVL2
	.byte	0x14
	.byte	0x1
	.byte	0x5a
	.byte	0x1
	.byte	0x30
	.byte	0
	.byte	0
	.byte	0x20
	.4byte	0x5f1
	.4byte	.LFB6
	.4byte	.LFE6-.LFB6
	.byte	0x1
	.byte	0x9c
	.4byte	0x8f0
	.byte	0x21
	.4byte	0x602
	.4byte	.LLST5
	.byte	0x21
	.4byte	0x60e
	.4byte	.LLST6
	.byte	0x23
	.4byte	0x61a
	.4byte	.LLST7
	.byte	0x23
	.4byte	0x624
	.4byte	.LLST8
	.byte	0x27
	.4byte	0x630
	.byte	0x2
	.byte	0x91
	.byte	0x5f
	.byte	0x25
	.4byte	0x63d
	.4byte	.LBB12
	.4byte	.Ldebug_ranges0+0x18
	.byte	0x1
	.byte	0xeb
	.byte	0xf
	.4byte	0x8ad
	.byte	0x21
	.4byte	0x65a
	.4byte	.LLST9
	.byte	0x21
	.4byte	0x64e
	.4byte	.LLST10
	.byte	0x26
	.4byte	.Ldebug_ranges0+0x18
	.byte	0x23
	.4byte	0x666
	.4byte	.LLST11
	.byte	0x23
	.4byte	0x672
	.4byte	.LLST12
	.byte	0x18
	.4byte	.LVL41
	.4byte	0x84e
	.byte	0x14
	.byte	0x1
	.byte	0x5a
	.byte	0x2
	.byte	0x78
	.byte	0x5f
	.byte	0
	.byte	0x18
	.4byte	.LVL44
	.4byte	0x861
	.byte	0x14
	.byte	0x1
	.byte	0x5a
	.byte	0x5
	.byte	0x3
	.4byte	.LC2
	.byte	0
	.byte	0x18
	.4byte	.LVL53
	.4byte	0x870
	.byte	0x14
	.byte	0x1
	.byte	0x5a
	.byte	0x1
	.byte	0x31
	.byte	0
	.byte	0x18
	.4byte	.LVL60
	.4byte	0x880
	.byte	0x14
	.byte	0x1
	.byte	0x5a
	.byte	0x2
	.byte	0x78
	.byte	0x5f
	.byte	0
	.byte	0x18
	.4byte	.LVL63
	.4byte	0x88f
	.byte	0x14
	.byte	0x1
	.byte	0x5a
	.byte	0x1
	.byte	0x31
	.byte	0
	.byte	0x18
	.4byte	.LVL65
	.4byte	0x89f
	.byte	0x14
	.byte	0x1
	.byte	0x5a
	.byte	0x2
	.byte	0x8
	.byte	0x28
	.byte	0
	.byte	0x17
	.4byte	.LVL67
	.byte	0x14
	.byte	0x1
	.byte	0x5a
	.byte	0x2
	.byte	0x78
	.byte	0x5f
	.byte	0
	.byte	0
	.byte	0
	.byte	0x28
	.4byte	0x5f1
	.4byte	.LBB17
	.4byte	.LBE17-.LBB17
	.byte	0x1
	.byte	0xe1
	.byte	0x10
	.byte	0x29
	.4byte	0x602
	.byte	0x29
	.4byte	0x602
	.byte	0x21
	.4byte	0x60e
	.4byte	.LLST13
	.byte	0x24
	.4byte	0x61a
	.byte	0x24
	.4byte	0x624
	.byte	0x24
	.4byte	0x630
	.byte	0x17
	.4byte	.LVL45
	.byte	0x14
	.byte	0x1
	.byte	0x5a
	.byte	0x5
	.byte	0x3
	.4byte	.LC2
	.byte	0
	.byte	0
	.byte	0
	.byte	0x2a
	.4byte	.LASF58
	.4byte	.LASF58
	.byte	0x5
	.byte	0x21
	.byte	0x8
	.byte	0x2a
	.4byte	.LASF59
	.4byte	.LASF59
	.byte	0x5
	.byte	0x2c
	.byte	0x7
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
	.byte	0x1
	.byte	0x1
	.byte	0x49
	.byte	0x13
	.byte	0x1
	.byte	0x13
	.byte	0
	.byte	0
	.byte	0x9
	.byte	0x21
	.byte	0
	.byte	0x49
	.byte	0x13
	.byte	0x2f
	.byte	0xb
	.byte	0
	.byte	0
	.byte	0xa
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
	.byte	0xb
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
	.byte	0xc
	.byte	0x15
	.byte	0
	.byte	0x27
	.byte	0x19
	.byte	0x49
	.byte	0x13
	.byte	0
	.byte	0
	.byte	0xd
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
	.byte	0xe
	.byte	0x5
	.byte	0
	.byte	0x49
	.byte	0x13
	.byte	0
	.byte	0
	.byte	0xf
	.byte	0x15
	.byte	0x1
	.byte	0x27
	.byte	0x19
	.byte	0x1
	.byte	0x13
	.byte	0
	.byte	0
	.byte	0x10
	.byte	0x18
	.byte	0
	.byte	0
	.byte	0
	.byte	0x11
	.byte	0x2e
	.byte	0x1
	.byte	0x3f
	.byte	0x19
	.byte	0x3
	.byte	0xe
	.byte	0x3a
	.byte	0xb
	.byte	0x3b
	.byte	0x5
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
	.byte	0x12
	.byte	0x5
	.byte	0
	.byte	0x3
	.byte	0xe
	.byte	0x3a
	.byte	0xb
	.byte	0x3b
	.byte	0x5
	.byte	0x39
	.byte	0xb
	.byte	0x49
	.byte	0x13
	.byte	0x2
	.byte	0x17
	.byte	0
	.byte	0
	.byte	0x13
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
	.byte	0x14
	.byte	0x8a,0x82,0x1
	.byte	0
	.byte	0x2
	.byte	0x18
	.byte	0x91,0x42
	.byte	0x18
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
	.byte	0x2e
	.byte	0x1
	.byte	0x3f
	.byte	0x19
	.byte	0x3
	.byte	0xe
	.byte	0x3a
	.byte	0xb
	.byte	0x3b
	.byte	0x5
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
	.byte	0x96,0x42
	.byte	0x19
	.byte	0x1
	.byte	0x13
	.byte	0
	.byte	0
	.byte	0x17
	.byte	0x89,0x82,0x1
	.byte	0x1
	.byte	0x11
	.byte	0x1
	.byte	0
	.byte	0
	.byte	0x18
	.byte	0x89,0x82,0x1
	.byte	0x1
	.byte	0x11
	.byte	0x1
	.byte	0x1
	.byte	0x13
	.byte	0
	.byte	0
	.byte	0x19
	.byte	0x5
	.byte	0
	.byte	0x3
	.byte	0x8
	.byte	0x3a
	.byte	0xb
	.byte	0x3b
	.byte	0x5
	.byte	0x39
	.byte	0xb
	.byte	0x49
	.byte	0x13
	.byte	0x2
	.byte	0x17
	.byte	0
	.byte	0
	.byte	0x1a
	.byte	0x34
	.byte	0
	.byte	0x3
	.byte	0x8
	.byte	0x3a
	.byte	0xb
	.byte	0x3b
	.byte	0x5
	.byte	0x39
	.byte	0xb
	.byte	0x49
	.byte	0x13
	.byte	0x2
	.byte	0x18
	.byte	0
	.byte	0
	.byte	0x1b
	.byte	0x34
	.byte	0
	.byte	0x3
	.byte	0x8
	.byte	0x3a
	.byte	0xb
	.byte	0x3b
	.byte	0x5
	.byte	0x39
	.byte	0xb
	.byte	0x49
	.byte	0x13
	.byte	0x2
	.byte	0x17
	.byte	0
	.byte	0
	.byte	0x1c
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
	.byte	0x49
	.byte	0x13
	.byte	0x20
	.byte	0xb
	.byte	0x1
	.byte	0x13
	.byte	0
	.byte	0
	.byte	0x1d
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
	.byte	0
	.byte	0
	.byte	0x1e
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
	.byte	0
	.byte	0
	.byte	0x1f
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
	.byte	0
	.byte	0
	.byte	0x20
	.byte	0x2e
	.byte	0x1
	.byte	0x31
	.byte	0x13
	.byte	0x11
	.byte	0x1
	.byte	0x12
	.byte	0x6
	.byte	0x40
	.byte	0x18
	.byte	0x96,0x42
	.byte	0x19
	.byte	0x1
	.byte	0x13
	.byte	0
	.byte	0
	.byte	0x21
	.byte	0x5
	.byte	0
	.byte	0x31
	.byte	0x13
	.byte	0x2
	.byte	0x17
	.byte	0
	.byte	0
	.byte	0x22
	.byte	0x34
	.byte	0
	.byte	0x31
	.byte	0x13
	.byte	0x1c
	.byte	0xb
	.byte	0
	.byte	0
	.byte	0x23
	.byte	0x34
	.byte	0
	.byte	0x31
	.byte	0x13
	.byte	0x2
	.byte	0x17
	.byte	0
	.byte	0
	.byte	0x24
	.byte	0x34
	.byte	0
	.byte	0x31
	.byte	0x13
	.byte	0
	.byte	0
	.byte	0x25
	.byte	0x1d
	.byte	0x1
	.byte	0x31
	.byte	0x13
	.byte	0x52
	.byte	0x1
	.byte	0x55
	.byte	0x17
	.byte	0x58
	.byte	0xb
	.byte	0x59
	.byte	0xb
	.byte	0x57
	.byte	0xb
	.byte	0x1
	.byte	0x13
	.byte	0
	.byte	0
	.byte	0x26
	.byte	0xb
	.byte	0x1
	.byte	0x55
	.byte	0x17
	.byte	0
	.byte	0
	.byte	0x27
	.byte	0x34
	.byte	0
	.byte	0x31
	.byte	0x13
	.byte	0x2
	.byte	0x18
	.byte	0
	.byte	0
	.byte	0x28
	.byte	0x1d
	.byte	0x1
	.byte	0x31
	.byte	0x13
	.byte	0x11
	.byte	0x1
	.byte	0x12
	.byte	0x6
	.byte	0x58
	.byte	0xb
	.byte	0x59
	.byte	0xb
	.byte	0x57
	.byte	0xb
	.byte	0
	.byte	0
	.byte	0x29
	.byte	0x5
	.byte	0
	.byte	0x31
	.byte	0x13
	.byte	0
	.byte	0
	.byte	0x2a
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
.LLST30:
	.4byte	.LVL129
	.4byte	.LVL130-1
	.2byte	0x1
	.byte	0x5a
	.4byte	.LVL130-1
	.4byte	.LVL134
	.2byte	0x1
	.byte	0x59
	.4byte	.LVL134
	.4byte	.LVL135
	.2byte	0x4
	.byte	0xf3
	.byte	0x1
	.byte	0x5a
	.byte	0x9f
	.4byte	.LVL135
	.4byte	.LVL136
	.2byte	0x1
	.byte	0x5a
	.4byte	.LVL136
	.4byte	.LFE12
	.2byte	0x4
	.byte	0xf3
	.byte	0x1
	.byte	0x5a
	.byte	0x9f
	.4byte	0
	.4byte	0
.LLST29:
	.4byte	.LVL121
	.4byte	.LVL122
	.2byte	0x1
	.byte	0x5a
	.4byte	.LVL122
	.4byte	.LVL125
	.2byte	0x1
	.byte	0x59
	.4byte	.LVL125
	.4byte	.LVL126
	.2byte	0x4
	.byte	0xf3
	.byte	0x1
	.byte	0x5a
	.byte	0x9f
	.4byte	.LVL126
	.4byte	.LVL127
	.2byte	0x1
	.byte	0x59
	.4byte	.LVL127
	.4byte	.LVL128
	.2byte	0x1
	.byte	0x5a
	.4byte	.LVL128
	.4byte	.LFE11
	.2byte	0x4
	.byte	0xf3
	.byte	0x1
	.byte	0x5a
	.byte	0x9f
	.4byte	0
	.4byte	0
.LLST28:
	.4byte	.LVL109
	.4byte	.LVL110
	.2byte	0x1
	.byte	0x5a
	.4byte	.LVL110
	.4byte	.LVL112
	.2byte	0x1
	.byte	0x59
	.4byte	.LVL112
	.4byte	.LVL113
	.2byte	0x4
	.byte	0xf3
	.byte	0x1
	.byte	0x5a
	.byte	0x9f
	.4byte	.LVL113
	.4byte	.LVL119
	.2byte	0x1
	.byte	0x59
	.4byte	.LVL119
	.4byte	.LVL120
	.2byte	0x1
	.byte	0x5a
	.4byte	.LVL120
	.4byte	.LFE10
	.2byte	0x4
	.byte	0xf3
	.byte	0x1
	.byte	0x5a
	.byte	0x9f
	.4byte	0
	.4byte	0
.LLST24:
	.4byte	.LVL96
	.4byte	.LVL97-1
	.2byte	0x1
	.byte	0x5a
	.4byte	.LVL97-1
	.4byte	.LVL106
	.2byte	0x1
	.byte	0x59
	.4byte	.LVL106
	.4byte	.LVL107
	.2byte	0x4
	.byte	0xf3
	.byte	0x1
	.byte	0x5a
	.byte	0x9f
	.4byte	.LVL107
	.4byte	.LFE9
	.2byte	0x1
	.byte	0x59
	.4byte	0
	.4byte	0
.LLST25:
	.4byte	.LVL96
	.4byte	.LVL97-1
	.2byte	0x1
	.byte	0x5b
	.4byte	.LVL97-1
	.4byte	.LVL106
	.2byte	0x1
	.byte	0x64
	.4byte	.LVL106
	.4byte	.LVL107
	.2byte	0x4
	.byte	0xf3
	.byte	0x1
	.byte	0x5b
	.byte	0x9f
	.4byte	.LVL107
	.4byte	.LVL108
	.2byte	0x1
	.byte	0x64
	.4byte	.LVL108
	.4byte	.LFE9
	.2byte	0x1
	.byte	0x5b
	.4byte	0
	.4byte	0
.LLST26:
	.4byte	.LVL96
	.4byte	.LVL97-1
	.2byte	0x1
	.byte	0x5c
	.4byte	.LVL97-1
	.4byte	.LVL106
	.2byte	0x1
	.byte	0x62
	.4byte	.LVL106
	.4byte	.LVL107
	.2byte	0x4
	.byte	0xf3
	.byte	0x1
	.byte	0x5c
	.byte	0x9f
	.4byte	.LVL107
	.4byte	.LVL108
	.2byte	0x1
	.byte	0x62
	.4byte	.LVL108
	.4byte	.LFE9
	.2byte	0x1
	.byte	0x5c
	.4byte	0
	.4byte	0
.LLST27:
	.4byte	.LVL98
	.4byte	.LVL101
	.2byte	0x1
	.byte	0x65
	.4byte	.LVL103
	.4byte	.LVL104
	.2byte	0x3
	.byte	0x85
	.byte	0x1
	.byte	0x9f
	.4byte	0
	.4byte	0
.LLST18:
	.4byte	.LVL83
	.4byte	.LVL84-1
	.2byte	0x1
	.byte	0x5a
	.4byte	.LVL84-1
	.4byte	.LVL93
	.2byte	0x1
	.byte	0x59
	.4byte	.LVL93
	.4byte	.LVL94
	.2byte	0x4
	.byte	0xf3
	.byte	0x1
	.byte	0x5a
	.byte	0x9f
	.4byte	.LVL94
	.4byte	.LFE8
	.2byte	0x1
	.byte	0x59
	.4byte	0
	.4byte	0
.LLST19:
	.4byte	.LVL83
	.4byte	.LVL84-1
	.2byte	0x1
	.byte	0x5b
	.4byte	.LVL84-1
	.4byte	.LVL93
	.2byte	0x1
	.byte	0x65
	.4byte	.LVL93
	.4byte	.LVL94
	.2byte	0x4
	.byte	0xf3
	.byte	0x1
	.byte	0x5b
	.byte	0x9f
	.4byte	.LVL94
	.4byte	.LVL95
	.2byte	0x1
	.byte	0x65
	.4byte	.LVL95
	.4byte	.LFE8
	.2byte	0x1
	.byte	0x5b
	.4byte	0
	.4byte	0
.LLST20:
	.4byte	.LVL83
	.4byte	.LVL84-1
	.2byte	0x1
	.byte	0x5c
	.4byte	.LVL84-1
	.4byte	.LVL93
	.2byte	0x1
	.byte	0x62
	.4byte	.LVL93
	.4byte	.LVL94
	.2byte	0x4
	.byte	0xf3
	.byte	0x1
	.byte	0x5c
	.byte	0x9f
	.4byte	.LVL94
	.4byte	.LVL95
	.2byte	0x1
	.byte	0x62
	.4byte	.LVL95
	.4byte	.LFE8
	.2byte	0x1
	.byte	0x5c
	.4byte	0
	.4byte	0
.LLST21:
	.4byte	.LVL83
	.4byte	.LVL84-1
	.2byte	0x1
	.byte	0x5d
	.4byte	.LVL84-1
	.4byte	.LVL93
	.2byte	0x1
	.byte	0x64
	.4byte	.LVL93
	.4byte	.LVL94
	.2byte	0x4
	.byte	0xf3
	.byte	0x1
	.byte	0x5d
	.byte	0x9f
	.4byte	.LVL94
	.4byte	.LVL95
	.2byte	0x1
	.byte	0x64
	.4byte	.LVL95
	.4byte	.LFE8
	.2byte	0x1
	.byte	0x5d
	.4byte	0
	.4byte	0
.LLST22:
	.4byte	.LVL83
	.4byte	.LVL84-1
	.2byte	0x1
	.byte	0x5e
	.4byte	.LVL84-1
	.4byte	.LVL93
	.2byte	0x1
	.byte	0x63
	.4byte	.LVL93
	.4byte	.LVL94
	.2byte	0x4
	.byte	0xf3
	.byte	0x1
	.byte	0x5e
	.byte	0x9f
	.4byte	.LVL94
	.4byte	.LVL95
	.2byte	0x1
	.byte	0x63
	.4byte	.LVL95
	.4byte	.LFE8
	.2byte	0x1
	.byte	0x5e
	.4byte	0
	.4byte	0
.LLST23:
	.4byte	.LVL85
	.4byte	.LVL88
	.2byte	0x1
	.byte	0x67
	.4byte	.LVL90
	.4byte	.LVL91
	.2byte	0x3
	.byte	0x87
	.byte	0x1
	.byte	0x9f
	.4byte	0
	.4byte	0
.LLST14:
	.4byte	.LVL70
	.4byte	.LVL71-1
	.2byte	0x1
	.byte	0x5a
	.4byte	.LVL71-1
	.4byte	.LVL80
	.2byte	0x1
	.byte	0x59
	.4byte	.LVL80
	.4byte	.LVL81
	.2byte	0x4
	.byte	0xf3
	.byte	0x1
	.byte	0x5a
	.byte	0x9f
	.4byte	.LVL81
	.4byte	.LFE7
	.2byte	0x1
	.byte	0x59
	.4byte	0
	.4byte	0
.LLST15:
	.4byte	.LVL70
	.4byte	.LVL71-1
	.2byte	0x1
	.byte	0x5b
	.4byte	.LVL71-1
	.4byte	.LVL80
	.2byte	0x1
	.byte	0x64
	.4byte	.LVL80
	.4byte	.LVL81
	.2byte	0x4
	.byte	0xf3
	.byte	0x1
	.byte	0x5b
	.byte	0x9f
	.4byte	.LVL81
	.4byte	.LVL82
	.2byte	0x1
	.byte	0x64
	.4byte	.LVL82
	.4byte	.LFE7
	.2byte	0x1
	.byte	0x5b
	.4byte	0
	.4byte	0
.LLST16:
	.4byte	.LVL70
	.4byte	.LVL71-1
	.2byte	0x1
	.byte	0x5c
	.4byte	.LVL71-1
	.4byte	.LVL80
	.2byte	0x1
	.byte	0x63
	.4byte	.LVL80
	.4byte	.LVL81
	.2byte	0x4
	.byte	0xf3
	.byte	0x1
	.byte	0x5c
	.byte	0x9f
	.4byte	.LVL81
	.4byte	.LVL82
	.2byte	0x1
	.byte	0x63
	.4byte	.LVL82
	.4byte	.LFE7
	.2byte	0x1
	.byte	0x5c
	.4byte	0
	.4byte	0
.LLST17:
	.4byte	.LVL72
	.4byte	.LVL75
	.2byte	0x1
	.byte	0x65
	.4byte	.LVL77
	.4byte	.LVL78
	.2byte	0x3
	.byte	0x85
	.byte	0x1
	.byte	0x9f
	.4byte	0
	.4byte	0
.LLST0:
	.4byte	.LVL0
	.4byte	.LVL1
	.2byte	0x1
	.byte	0x5a
	.4byte	.LVL1
	.4byte	.LVL5
	.2byte	0x1
	.byte	0x59
	.4byte	.LVL5
	.4byte	.LVL6
	.2byte	0x4
	.byte	0xf3
	.byte	0x1
	.byte	0x5a
	.byte	0x9f
	.4byte	.LVL6
	.4byte	.LFE4
	.2byte	0x1
	.byte	0x59
	.4byte	0
	.4byte	0
.LLST1:
	.4byte	.LVL2
	.4byte	.LVL3
	.2byte	0x1
	.byte	0x5a
	.4byte	.LVL6
	.4byte	.LVL7
	.2byte	0x1
	.byte	0x5a
	.4byte	0
	.4byte	0
.LLST2:
	.4byte	.LVL6
	.4byte	.LVL36
	.2byte	0x1
	.byte	0x59
	.4byte	0
	.4byte	0
.LLST3:
	.4byte	.LVL18
	.4byte	.LVL20
	.2byte	0x1
	.byte	0x62
	.4byte	.LVL22
	.4byte	.LVL24
	.2byte	0x1
	.byte	0x62
	.4byte	.LVL26
	.4byte	.LVL27
	.2byte	0x1
	.byte	0x62
	.4byte	.LVL27
	.4byte	.LVL30
	.2byte	0x2
	.byte	0x30
	.byte	0x9f
	.4byte	.LVL30
	.4byte	.LVL32
	.2byte	0x1
	.byte	0x63
	.4byte	.LVL34
	.4byte	.LVL36
	.2byte	0x1
	.byte	0x63
	.4byte	0
	.4byte	0
.LLST4:
	.4byte	.LVL10
	.4byte	.LVL11-1
	.2byte	0x1
	.byte	0x5a
	.4byte	.LVL12
	.4byte	.LVL13
	.2byte	0x1
	.byte	0x5a
	.4byte	.LVL16
	.4byte	.LVL17-1
	.2byte	0x1
	.byte	0x5a
	.4byte	.LVL19
	.4byte	.LVL21
	.2byte	0x1
	.byte	0x5a
	.4byte	.LVL29
	.4byte	.LVL30
	.2byte	0x1
	.byte	0x5a
	.4byte	.LVL31
	.4byte	.LVL33
	.2byte	0x1
	.byte	0x5a
	.4byte	0
	.4byte	0
.LLST5:
	.4byte	.LVL37
	.4byte	.LVL39
	.2byte	0x1
	.byte	0x5a
	.4byte	.LVL39
	.4byte	.LVL47
	.2byte	0x1
	.byte	0x59
	.4byte	.LVL47
	.4byte	.LVL49
	.2byte	0x4
	.byte	0xf3
	.byte	0x1
	.byte	0x5a
	.byte	0x9f
	.4byte	.LVL49
	.4byte	.LFE6
	.2byte	0x1
	.byte	0x59
	.4byte	0
	.4byte	0
.LLST6:
	.4byte	.LVL37
	.4byte	.LVL39
	.2byte	0x1
	.byte	0x5b
	.4byte	.LVL39
	.4byte	.LVL48
	.2byte	0x1
	.byte	0x63
	.4byte	.LVL48
	.4byte	.LVL49
	.2byte	0x4
	.byte	0xf3
	.byte	0x1
	.byte	0x5b
	.byte	0x9f
	.4byte	.LVL49
	.4byte	.LFE6
	.2byte	0x1
	.byte	0x63
	.4byte	0
	.4byte	0
.LLST7:
	.4byte	.LVL38
	.4byte	.LVL39
	.2byte	0x2
	.byte	0x30
	.byte	0x9f
	.4byte	.LVL39
	.4byte	.LVL46
	.2byte	0x5
	.byte	0x38
	.byte	0x82
	.byte	0
	.byte	0x1c
	.byte	0x9f
	.4byte	.LVL49
	.4byte	.LVL69
	.2byte	0x5
	.byte	0x38
	.byte	0x82
	.byte	0
	.byte	0x1c
	.byte	0x9f
	.4byte	0
	.4byte	0
.LLST8:
	.4byte	.LVL44
	.4byte	.LVL46
	.2byte	0x2
	.byte	0x31
	.byte	0x9f
	.4byte	.LVL68
	.4byte	.LFE6
	.2byte	0x2
	.byte	0x30
	.byte	0x9f
	.4byte	0
	.4byte	0
.LLST9:
	.4byte	.LVL40
	.4byte	.LVL41-1
	.2byte	0x1
	.byte	0x5a
	.4byte	.LVL41-1
	.4byte	.LVL44
	.2byte	0x3
	.byte	0x78
	.byte	0x5f
	.byte	0x9f
	.4byte	.LVL49
	.4byte	.LVL50-1
	.2byte	0x1
	.byte	0x5a
	.4byte	.LVL50-1
	.4byte	.LVL54
	.2byte	0x3
	.byte	0x78
	.byte	0x5f
	.byte	0x9f
	.4byte	.LVL54
	.4byte	.LVL57-1
	.2byte	0x1
	.byte	0x5a
	.4byte	.LVL57-1
	.4byte	.LVL59
	.2byte	0x3
	.byte	0x78
	.byte	0x5f
	.byte	0x9f
	.4byte	.LVL59
	.4byte	.LVL60-1
	.2byte	0x1
	.byte	0x5a
	.4byte	.LVL60-1
	.4byte	.LVL66
	.2byte	0x3
	.byte	0x78
	.byte	0x5f
	.byte	0x9f
	.4byte	.LVL66
	.4byte	.LVL67-1
	.2byte	0x1
	.byte	0x5a
	.4byte	.LVL67-1
	.4byte	.LVL68
	.2byte	0x3
	.byte	0x78
	.byte	0x5f
	.byte	0x9f
	.4byte	0
	.4byte	0
.LLST10:
	.4byte	.LVL40
	.4byte	.LVL44
	.2byte	0x1
	.byte	0x59
	.4byte	.LVL49
	.4byte	.LVL68
	.2byte	0x1
	.byte	0x59
	.4byte	0
	.4byte	0
.LLST11:
	.4byte	.LVL40
	.4byte	.LVL42
	.2byte	0x2
	.byte	0x30
	.byte	0x9f
	.4byte	.LVL51
	.4byte	.LVL55
	.2byte	0x6
	.byte	0x8
	.byte	0x65
	.byte	0x84
	.byte	0
	.byte	0x1c
	.byte	0x9f
	.4byte	.LVL56
	.4byte	.LVL58
	.2byte	0x2
	.byte	0x30
	.byte	0x9f
	.4byte	.LVL61
	.4byte	.LVL64
	.2byte	0x6
	.byte	0x8
	.byte	0x65
	.byte	0x84
	.byte	0
	.byte	0x1c
	.byte	0x9f
	.4byte	0
	.4byte	0
.LLST12:
	.4byte	.LVL41
	.4byte	.LVL43
	.2byte	0x1
	.byte	0x5a
	.4byte	.LVL50
	.4byte	.LVL52
	.2byte	0x1
	.byte	0x5a
	.4byte	.LVL57
	.4byte	.LVL58
	.2byte	0x1
	.byte	0x5a
	.4byte	.LVL60
	.4byte	.LVL62
	.2byte	0x1
	.byte	0x5a
	.4byte	.LVL67
	.4byte	.LVL68
	.2byte	0x1
	.byte	0x5a
	.4byte	0
	.4byte	0
.LLST13:
	.4byte	.LVL44
	.4byte	.LVL45
	.2byte	0x1
	.byte	0x63
	.4byte	0
	.4byte	0
	.section	.debug_aranges,"",@progbits
	.4byte	0x54
	.2byte	0x2
	.4byte	.Ldebug_info0
	.byte	0x4
	.byte	0
	.2byte	0
	.2byte	0
	.4byte	.LFB4
	.4byte	.LFE4-.LFB4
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
	.4byte	.LBB4
	.4byte	.LBE4
	.4byte	.LBB7
	.4byte	.LBE7
	.4byte	0
	.4byte	0
	.4byte	.LBB12
	.4byte	.LBE12
	.4byte	.LBB16
	.4byte	.LBE16
	.4byte	.LBB19
	.4byte	.LBE19
	.4byte	0
	.4byte	0
	.4byte	.LFB4
	.4byte	.LFE4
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
.LASF30:
	.string	"manufacturer_name"
.LASF61:
	.string	"C:/msys64/home/ridb4/Ai-Thinker-WB2/applications/wifi/ble_slave/ble_slave/driver_dht11.c"
.LASF18:
	.string	"bus_write"
.LASF3:
	.string	"__uint8_t"
.LASF44:
	.string	"dht11_init"
.LASF59:
	.string	"strncpy"
.LASF10:
	.string	"long long unsigned int"
.LASF37:
	.string	"driver_version"
.LASF32:
	.string	"supply_voltage_min_v"
.LASF9:
	.string	"long long int"
.LASF0:
	.string	"signed char"
.LASF33:
	.string	"supply_voltage_max_v"
.LASF45:
	.string	"dht11_read_temperature"
.LASF6:
	.string	"long int"
.LASF14:
	.string	"uint16_t"
.LASF29:
	.string	"chip_name"
.LASF36:
	.string	"temperature_max"
.LASF52:
	.string	"byte"
.LASF7:
	.string	"__uint32_t"
.LASF35:
	.string	"temperature_min"
.LASF16:
	.string	"bus_init"
.LASF53:
	.string	"value"
.LASF11:
	.string	"unsigned int"
.LASF57:
	.string	"a_dht11_reset"
.LASF51:
	.string	"dht11_read_humidity"
.LASF47:
	.string	"temperature_raw"
.LASF8:
	.string	"long unsigned int"
.LASF34:
	.string	"max_current_ma"
.LASF50:
	.string	"humidity_s"
.LASF5:
	.string	"short unsigned int"
.LASF48:
	.string	"temperature_s"
.LASF46:
	.string	"dht11_read_temperature_humidity"
.LASF31:
	.string	"interface"
.LASF43:
	.string	"handle"
.LASF28:
	.string	"dht11_info_s"
.LASF39:
	.string	"dht11_info_t"
.LASF23:
	.string	"disable_irq"
.LASF56:
	.string	"retry"
.LASF62:
	.string	"C:\\\\msys64\\\\home\\\\ridb4\\\\Ai-Thinker-WB2\\\\applications\\\\wifi\\\\ble_slave\\\\build_out\\\\ble_slave"
.LASF38:
	.string	"float"
.LASF54:
	.string	"a_dht11_read_byte"
.LASF1:
	.string	"unsigned char"
.LASF40:
	.string	"dht11_info"
.LASF2:
	.string	"short int"
.LASF42:
	.string	"info"
.LASF55:
	.string	"a_dht11_read_bit"
.LASF19:
	.string	"bus_deinit"
.LASF20:
	.string	"delay_ms"
.LASF15:
	.string	"uint32_t"
.LASF12:
	.string	"char"
.LASF4:
	.string	"__uint16_t"
.LASF21:
	.string	"delay_us"
.LASF41:
	.string	"dht11_deinit"
.LASF27:
	.string	"dht11_handle_s"
.LASF26:
	.string	"dht11_handle_t"
.LASF49:
	.string	"humidity_raw"
.LASF22:
	.string	"enable_irq"
.LASF17:
	.string	"bus_read"
.LASF60:
	.string	"GNU C99 10.2.0 -march=rv32imfc -mabi=ilp32f -march=rv32imfc -gdwarf -Os -std=gnu99 -ffunction-sections -fdata-sections -fstrict-volatile-bitfields -fcommon -ffreestanding -fno-strict-aliasing -fno-omit-frame-pointer"
.LASF58:
	.string	"memset"
.LASF13:
	.string	"uint8_t"
.LASF24:
	.string	"debug_print"
.LASF25:
	.string	"inited"
	.ident	"GCC: (SiFive GCC-Metal 10.2.0-2020.12.8) 10.2.0"
