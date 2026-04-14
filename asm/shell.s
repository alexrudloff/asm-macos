.section __TEXT,__text,regular,pure_instructions

.globl _main
.p2align 2
_main:
	sub	sp, sp, #96
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80

	mov	w8, #0
	stur	w8, [x29, #-28]
	stur	wzr, [x29, #-4]

	bl	_objc_autoreleasePoolPush
	str	x0, [sp, #40]

	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.12@PAGE
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.12@PAGEOFF]
	bl	_objc_msgSend$sharedApplication
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	stur	x0, [x29, #-16]
	bl	_asm_application_cache_shared

	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.206@PAGE
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.206@PAGEOFF]
	bl	_objc_alloc_init
	stur	x0, [x29, #-24]

	ldur	x0, [x29, #-16]
	mov	x2, #0
	bl	"_objc_msgSend$setActivationPolicy:"

	ldur	x0, [x29, #-16]
	ldur	x2, [x29, #-24]
	bl	"_objc_msgSend$setDelegate:"

	ldur	x0, [x29, #-16]
	bl	_objc_msgSend$run

	sub	x0, x29, #24
	mov	x1, #0
	str	x1, [sp, #32]
	bl	_objc_storeStrong

	sub	x0, x29, #16
	ldr	x1, [sp, #32]
	bl	_objc_storeStrong

	ldr	x0, [sp, #40]
	bl	_objc_autoreleasePoolPop

	ldur	w0, [x29, #-28]
	ldp	x29, x30, [sp, #80]
	add	sp, sp, #96
	ret
