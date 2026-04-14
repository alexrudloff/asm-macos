.set ASM_FALSE, 0
.set ASM_TRUE, 1
.set ASM_NSApplicationActivationPolicyRegular, 0

.macro ASM_PROLOGUE frame_size
	sub	sp, sp, #\frame_size
	stp	x29, x30, [sp, #(\frame_size - 16)]
	add	x29, sp, #(\frame_size - 16)
.endm

.macro ASM_EPILOGUE frame_size
	ldp	x29, x30, [sp, #(\frame_size - 16)]
	add	sp, sp, #\frame_size
	ret
.endm

.macro ASM_LOAD_CLASSREF dst, symbol, scratch
	adrp	\scratch, \symbol@PAGE
	ldr	\dst, [\scratch, \symbol@PAGEOFF]
.endm

.macro ASM_LOAD_SEL symbol, scratch
	adrp	\scratch, \symbol@PAGE
	ldr	x1, [\scratch, \symbol@PAGEOFF]
.endm

.macro ASM_MSGSEND selector_symbol, scratch
	ASM_LOAD_SEL \selector_symbol, \scratch
	bl	_objc_msgSend
.endm

.macro ASM_CLASSREF_ADDR dst, symbol, scratch
	adrp	\scratch, \symbol@PAGE
	add	\dst, \scratch, \symbol@PAGEOFF
.endm

.macro ASM_LOAD_CFSTRING dst, symbol, scratch
	adrp	\scratch, \symbol@PAGE
	add	\dst, \scratch, \symbol@PAGEOFF
.endm

.macro ASM_LOAD_DOUBLE freg, symbol, scratch
	adrp	\scratch, \symbol@PAGE
	ldr	\freg, [\scratch, \symbol@PAGEOFF]
.endm

.macro ASM_LOAD_RECT dst_scratch, symbol
	adrp	\dst_scratch, \symbol@PAGE
	add	\dst_scratch, \dst_scratch, \symbol@PAGEOFF
	ldp	d0, d1, [\dst_scratch]
	ldp	d2, d3, [\dst_scratch, #16]
.endm

.macro ASM_LOAD_SIZE dst_scratch, symbol
	adrp	\dst_scratch, \symbol@PAGE
	add	\dst_scratch, \dst_scratch, \symbol@PAGEOFF
	ldp	d0, d1, [\dst_scratch]
.endm

.macro ASM_LOAD_F64_BITS freg, scratch, bits
	mov	\scratch, #\bits
	fmov	\freg, \scratch
.endm

.macro ASM_LOAD_RECT_BITS xbits, ybits, wbits, hbits, scratch
	ASM_LOAD_F64_BITS d0, \scratch, \xbits
	ASM_LOAD_F64_BITS d1, \scratch, \ybits
	ASM_LOAD_F64_BITS d2, \scratch, \wbits
	ASM_LOAD_F64_BITS d3, \scratch, \hbits
.endm
