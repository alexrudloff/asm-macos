	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function -[DemoController labelWithFrame:text:]
_asm_unused_generated_labelWithFrame_text: ; @"\01-[DemoController labelWithFrame:text:]"
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #128
	stp	x29, x30, [sp, #112]            ; 16-byte Folded Spill
	add	x29, sp, #112
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	mov	x8, x1
	mov	x1, x2
                                        ; implicit-def: $x9
	stur	d0, [x29, #-32]
	stur	d1, [x29, #-24]
	stur	d2, [x29, #-16]
	stur	d3, [x29, #-8]
	stur	x0, [x29, #-40]
	stur	x8, [x29, #-48]
	add	x0, sp, #56
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
	mov	x8, #0                          ; =0x0
	str	x8, [sp, #32]                   ; 8-byte Folded Spill
	str	xzr, [sp, #56]
	bl	_objc_storeStrong
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_alloc
	ldr	x1, [sp, #8]                    ; 8-byte Folded Reload
	ldur	d0, [x29, #-32]
	ldur	d1, [x29, #-24]
	ldur	d2, [x29, #-16]
	ldur	d3, [x29, #-8]
	bl	"_objc_msgSend$initWithFrame:"
	ldr	x1, [sp, #8]                    ; 8-byte Folded Reload
	add	x8, sp, #48
	str	x8, [sp, #16]                   ; 8-byte Folded Spill
	str	x0, [sp, #48]
	ldr	x0, [sp, #48]
	mov	w8, #0                          ; =0x0
	str	w8, [sp, #4]                    ; 4-byte Folded Spill
	and	w2, w8, #0x1
	bl	"_objc_msgSend$setBezeled:"
	ldr	w8, [sp, #4]                    ; 4-byte Folded Reload
	ldr	x1, [sp, #8]                    ; 8-byte Folded Reload
	ldr	x0, [sp, #48]
	and	w2, w8, #0x1
	bl	"_objc_msgSend$setDrawsBackground:"
	ldr	w8, [sp, #4]                    ; 4-byte Folded Reload
	ldr	x1, [sp, #8]                    ; 8-byte Folded Reload
	ldr	x0, [sp, #48]
	and	w2, w8, #0x1
	bl	"_objc_msgSend$setEditable:"
	ldr	w8, [sp, #4]                    ; 4-byte Folded Reload
	ldr	x1, [sp, #8]                    ; 8-byte Folded Reload
	ldr	x0, [sp, #48]
	and	w2, w8, #0x1
	bl	"_objc_msgSend$setSelectable:"
	ldr	x1, [sp, #8]                    ; 8-byte Folded Reload
	ldr	x0, [sp, #48]
	ldr	x2, [sp, #56]
	bl	"_objc_msgSend$setStringValue:"
	ldr	x0, [sp, #48]
	adrp	x8, _objc_retain@GOTPAGE
	ldr	x8, [x8, _objc_retain@GOTPAGEOFF]
	blr	x8
	ldr	x1, [sp, #32]                   ; 8-byte Folded Reload
	mov	x2, x0
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	str	x2, [sp, #40]                   ; 8-byte Folded Spill
	bl	_objc_storeStrong
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	ldr	x1, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_storeStrong
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	ldp	x29, x30, [sp, #112]            ; 16-byte Folded Reload
	add	sp, sp, #128
	b	_objc_autoreleaseReturnValue
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[DemoController buttonWithFrame:title:action:]
_asm_unused_generated_buttonWithFrame_title_action: ; @"\01-[DemoController buttonWithFrame:title:action:]"
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #144
	stp	x29, x30, [sp, #128]            ; 16-byte Folded Spill
	add	x29, sp, #128
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	mov	x8, x1
	mov	x1, x2
	str	x3, [sp, #8]                    ; 8-byte Folded Spill
                                        ; implicit-def: $x9
	stur	d0, [x29, #-32]
	stur	d1, [x29, #-24]
	stur	d2, [x29, #-16]
	stur	d3, [x29, #-8]
	stur	x0, [x29, #-40]
	stur	x8, [x29, #-48]
	sub	x0, x29, #56
	str	x0, [sp, #32]                   ; 8-byte Folded Spill
	mov	x8, #0                          ; =0x0
	str	x8, [sp, #40]                   ; 8-byte Folded Spill
	stur	xzr, [x29, #-56]
	bl	_objc_storeStrong
	ldr	x3, [sp, #8]                    ; 8-byte Folded Reload
	str	x3, [sp, #64]
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.1@PAGE
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.1@PAGEOFF]
	bl	_objc_alloc
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	ldur	d0, [x29, #-32]
	ldur	d1, [x29, #-24]
	ldur	d2, [x29, #-16]
	ldur	d3, [x29, #-8]
	bl	"_objc_msgSend$initWithFrame:"
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	add	x8, sp, #56
	str	x8, [sp, #24]                   ; 8-byte Folded Spill
	str	x0, [sp, #56]
	ldr	x0, [sp, #56]
	ldur	x2, [x29, #-56]
	bl	"_objc_msgSend$setTitle:"
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	ldr	x0, [sp, #56]
	ldur	x2, [x29, #-40]
	bl	"_objc_msgSend$setTarget:"
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	ldr	x0, [sp, #56]
	ldr	x2, [sp, #64]
	bl	"_objc_msgSend$setAction:"
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	ldr	x0, [sp, #56]
	mov	x2, #1                          ; =0x1
	bl	"_objc_msgSend$setBezelStyle:"
	ldr	x0, [sp, #56]
	adrp	x8, _objc_retain@GOTPAGE
	ldr	x8, [x8, _objc_retain@GOTPAGEOFF]
	blr	x8
	ldr	x1, [sp, #40]                   ; 8-byte Folded Reload
	mov	x2, x0
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	str	x2, [sp, #48]                   ; 8-byte Folded Spill
	bl	_objc_storeStrong
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	ldr	x1, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_storeStrong
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
	add	sp, sp, #144
	b	_objc_autoreleaseReturnValue
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[DemoController buildMenuForApplication:]
_asm_unused_generated_buildMenuForApplication: ; @"\01-[DemoController buildMenuForApplication:]"
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #176
	stp	x29, x30, [sp, #160]            ; 16-byte Folded Spill
	add	x29, sp, #160
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	mov	x8, x1
	mov	x1, x2
                                        ; implicit-def: $x9
	stur	x0, [x29, #-8]
	stur	x8, [x29, #-16]
	sub	x0, x29, #24
	str	x0, [sp, #80]                   ; 8-byte Folded Spill
	mov	x8, #0                          ; =0x0
	stur	x8, [x29, #-72]                 ; 8-byte Folded Spill
	stur	xzr, [x29, #-24]
	bl	_objc_storeStrong
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.2@PAGE
	str	x8, [sp]                        ; 8-byte Folded Spill
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.2@PAGEOFF]
	bl	_objc_alloc_init
	sub	x8, x29, #32
	str	x8, [sp, #72]                   ; 8-byte Folded Spill
	stur	x0, [x29, #-32]
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.3@PAGE
	str	x8, [sp, #24]                   ; 8-byte Folded Spill
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.3@PAGEOFF]
	bl	_objc_alloc_init
	ldr	x1, [sp, #32]                   ; 8-byte Folded Reload
	sub	x8, x29, #40
	str	x8, [sp, #64]                   ; 8-byte Folded Spill
	stur	x0, [x29, #-40]
	ldur	x0, [x29, #-32]
	ldur	x2, [x29, #-40]
	bl	"_objc_msgSend$addItem:"
	ldr	x1, [sp, #32]                   ; 8-byte Folded Reload
	ldur	x0, [x29, #-24]
	ldur	x2, [x29, #-32]
	bl	"_objc_msgSend$setMainMenu:"
	ldr	x8, [sp]                        ; 8-byte Folded Reload
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.2@PAGEOFF]
	bl	_objc_alloc
	ldr	x1, [sp, #32]                   ; 8-byte Folded Reload
	adrp	x2, l__unnamed_cfstring_@PAGE
	add	x2, x2, l__unnamed_cfstring_@PAGEOFF
	bl	"_objc_msgSend$initWithTitle:"
	ldr	x8, [sp, #24]                   ; 8-byte Folded Reload
	sub	x9, x29, #48
	str	x9, [sp, #56]                   ; 8-byte Folded Spill
	stur	x0, [x29, #-48]
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.3@PAGEOFF]
	bl	_objc_alloc
	ldr	x1, [sp, #32]                   ; 8-byte Folded Reload
	ldur	x3, [x29, #-72]                 ; 8-byte Folded Reload
	adrp	x2, l__unnamed_cfstring_.5@PAGE
	add	x2, x2, l__unnamed_cfstring_.5@PAGEOFF
	adrp	x4, l__unnamed_cfstring_.7@PAGE
	add	x4, x4, l__unnamed_cfstring_.7@PAGEOFF
	bl	"_objc_msgSend$initWithTitle:action:keyEquivalent:"
	ldr	x1, [sp, #32]                   ; 8-byte Folded Reload
	sub	x8, x29, #56
	str	x8, [sp, #48]                   ; 8-byte Folded Spill
	stur	x0, [x29, #-56]
	ldur	x0, [x29, #-48]
	ldur	x2, [x29, #-56]
	bl	"_objc_msgSend$addItem:"
	ldr	x8, [sp, #24]                   ; 8-byte Folded Reload
	ldr	x1, [sp, #32]                   ; 8-byte Folded Reload
	ldur	x9, [x29, #-48]
	str	x9, [sp, #8]                    ; 8-byte Folded Spill
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.3@PAGEOFF]
	bl	_objc_msgSend$separatorItem
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x1, [sp, #32]                   ; 8-byte Folded Reload
	mov	x2, x0
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	str	x2, [sp, #16]                   ; 8-byte Folded Spill
	bl	"_objc_msgSend$addItem:"
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	adrp	x8, _objc_release@GOTPAGE
	ldr	x8, [x8, _objc_release@GOTPAGEOFF]
	blr	x8
	ldr	x8, [sp, #24]                   ; 8-byte Folded Reload
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.3@PAGEOFF]
	bl	_objc_alloc
	ldr	x1, [sp, #32]                   ; 8-byte Folded Reload
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
	ldr	x3, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	adrp	x2, l__unnamed_cfstring_.9@PAGE
	add	x2, x2, l__unnamed_cfstring_.9@PAGEOFF
	adrp	x4, l__unnamed_cfstring_.11@PAGE
	add	x4, x4, l__unnamed_cfstring_.11@PAGEOFF
	bl	"_objc_msgSend$initWithTitle:action:keyEquivalent:"
	ldr	x1, [sp, #32]                   ; 8-byte Folded Reload
	sub	x8, x29, #64
	str	x8, [sp, #40]                   ; 8-byte Folded Spill
	stur	x0, [x29, #-64]
	ldur	x0, [x29, #-64]
	ldur	x2, [x29, #-24]
	bl	"_objc_msgSend$setTarget:"
	ldr	x1, [sp, #32]                   ; 8-byte Folded Reload
	ldur	x0, [x29, #-48]
	ldur	x2, [x29, #-64]
	bl	"_objc_msgSend$addItem:"
	ldr	x1, [sp, #32]                   ; 8-byte Folded Reload
	ldur	x0, [x29, #-40]
	ldur	x2, [x29, #-48]
	bl	"_objc_msgSend$setSubmenu:"
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	ldur	x1, [x29, #-72]                 ; 8-byte Folded Reload
	bl	_objc_storeStrong
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	ldur	x1, [x29, #-72]                 ; 8-byte Folded Reload
	bl	_objc_storeStrong
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	ldur	x1, [x29, #-72]                 ; 8-byte Folded Reload
	bl	_objc_storeStrong
	ldr	x0, [sp, #64]                   ; 8-byte Folded Reload
	ldur	x1, [x29, #-72]                 ; 8-byte Folded Reload
	bl	_objc_storeStrong
	ldr	x0, [sp, #72]                   ; 8-byte Folded Reload
	ldur	x1, [x29, #-72]                 ; 8-byte Folded Reload
	bl	_objc_storeStrong
	ldr	x0, [sp, #80]                   ; 8-byte Folded Reload
	ldur	x1, [x29, #-72]                 ; 8-byte Folded Reload
	bl	_objc_storeStrong
	ldp	x29, x30, [sp, #160]            ; 16-byte Folded Reload
	add	sp, sp, #176
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[DemoController applicationDidFinishLaunching:]
_asm_unused_generated_applicationDidFinishLaunching: ; @"\01-[DemoController applicationDidFinishLaunching:]"
	.cfi_startproc
; %bb.0:
	stp	x28, x27, [sp, #-32]!           ; 16-byte Folded Spill
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	sub	sp, sp, #1664
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w27, -24
	.cfi_offset w28, -32
	mov	x8, x1
	mov	x1, x2
                                        ; implicit-def: $x9
	str	x0, [sp, #856]
	str	x8, [sp, #848]
	add	x0, sp, #840
	str	x0, [sp, #344]                  ; 8-byte Folded Spill
	mov	x8, #0                          ; =0x0
	str	x8, [sp, #352]                  ; 8-byte Folded Spill
	str	xzr, [sp, #840]
	bl	_objc_storeStrong
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.12@PAGE
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.12@PAGEOFF]
	bl	_objc_msgSend$sharedApplication
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	add	x8, sp, #832
	str	x8, [sp, #336]                  ; 8-byte Folded Spill
	str	x0, [sp, #832]
	ldr	x0, [sp, #856]
	ldr	x2, [sp, #832]
	bl	"_objc_msgSend$buildMenuForApplication:"
	mov	x8, #4638144666238189568        ; =0x405e000000000000
	fmov	d0, x8
	stur	d0, [x29, #-88]
	stur	d0, [x29, #-96]
	mov	x8, #211106232532992            ; =0xc00000000000
	movk	x8, #16519, lsl #48
	fmov	d0, x8
	stur	d0, [x29, #-104]
	mov	x8, #70368744177664             ; =0x400000000000
	movk	x8, #16512, lsl #48
	fmov	d0, x8
	stur	d0, [x29, #-112]
	ldur	d0, [x29, #-88]
	stur	d0, [x29, #-80]
	ldur	d0, [x29, #-96]
	stur	d0, [x29, #-72]
	ldur	d0, [x29, #-104]
	stur	d0, [x29, #-64]
	ldur	d0, [x29, #-112]
	stur	d0, [x29, #-56]
	ldur	d3, [x29, #-80]
	ldur	d2, [x29, #-72]
	ldur	d1, [x29, #-64]
	ldur	d0, [x29, #-56]
	str	d3, [sp, #800]
	str	d2, [sp, #808]
	str	d1, [sp, #816]
	str	d0, [sp, #824]
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGE
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGEOFF]
	bl	_objc_alloc
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	ldr	d0, [sp, #800]
	ldr	d1, [sp, #808]
	ldr	d2, [sp, #816]
	ldr	d3, [sp, #824]
	mov	x2, #15                         ; =0xf
	mov	x3, #2                          ; =0x2
	mov	w8, #0                          ; =0x0
	mov	w9, #1                          ; =0x1
	str	w9, [sp, #260]                  ; 4-byte Folded Spill
	and	w4, w8, #0x1
	bl	"_objc_msgSend$initWithContentRect:styleMask:backing:defer:"
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	mov	x2, x0
	str	x2, [sp, #8]                    ; 8-byte Folded Spill
	ldr	x0, [sp, #856]
	bl	"_objc_msgSend$setWindow:"
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	adrp	x8, _objc_release@GOTPAGE
	ldr	x8, [x8, _objc_release@GOTPAGEOFF]
	blr	x8
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	ldr	x0, [sp, #856]
	bl	_objc_msgSend$window
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	str	x0, [sp, #16]                   ; 8-byte Folded Spill
	adrp	x2, l__unnamed_cfstring_.15@PAGE
	add	x2, x2, l__unnamed_cfstring_.15@PAGEOFF
	bl	"_objc_msgSend$setTitle:"
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	adrp	x8, _objc_release@GOTPAGE
	ldr	x8, [x8, _objc_release@GOTPAGEOFF]
	blr	x8
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	ldr	x0, [sp, #856]
	bl	_objc_msgSend$window
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
	bl	_objc_msgSend$center
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	adrp	x8, _objc_release@GOTPAGE
	ldr	x8, [x8, _objc_release@GOTPAGEOFF]
	blr	x8
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	ldr	x0, [sp, #856]
	bl	_objc_msgSend$window
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	str	x0, [sp, #32]                   ; 8-byte Folded Spill
	mov	x8, #4648840715353194496        ; =0x4084000000000000
	fmov	d0, x8
	str	d0, [sp, #64]                   ; 8-byte Folded Spill
	stur	d0, [x29, #-40]
	mov	x8, #140737488355328            ; =0x800000000000
	movk	x8, #16502, lsl #48
	fmov	d0, x8
	str	d0, [sp, #72]                   ; 8-byte Folded Spill
	stur	d0, [x29, #-48]
	ldur	d0, [x29, #-40]
	stur	d0, [x29, #-32]
	ldur	d0, [x29, #-48]
	stur	d0, [x29, #-24]
	ldur	d1, [x29, #-32]
	ldur	d0, [x29, #-24]
	str	d1, [sp, #784]
	str	d0, [sp, #792]
	ldr	d0, [sp, #784]
	ldr	d1, [sp, #792]
	bl	"_objc_msgSend$setMinSize:"
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	adrp	x8, _objc_release@GOTPAGE
	ldr	x8, [x8, _objc_release@GOTPAGEOFF]
	blr	x8
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	ldr	x0, [sp, #856]
	bl	_objc_msgSend$window
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
	bl	_objc_msgSend$contentView
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x8, x0
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	add	x9, sp, #776
	str	x9, [sp, #328]                  ; 8-byte Folded Spill
	str	x8, [sp, #776]
	adrp	x8, _objc_release@GOTPAGE
	ldr	x8, [x8, _objc_release@GOTPAGEOFF]
	blr	x8
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	ldr	x0, [sp, #856]
	mov	x8, #4629700416936869888        ; =0x4040000000000000
	fmov	d0, x8
	str	d0, [sp, #200]                  ; 8-byte Folded Spill
	stur	d0, [x29, #-152]
	mov	x8, #35184372088832             ; =0x200000000000
	movk	x8, #16508, lsl #48
	fmov	d1, x8
	stur	d1, [x29, #-160]
	mov	x8, #4644337115725824000        ; =0x4074000000000000
	fmov	d1, x8
	stur	d1, [x29, #-168]
	stur	d0, [x29, #-176]
	ldur	d0, [x29, #-152]
	stur	d0, [x29, #-144]
	ldur	d0, [x29, #-160]
	stur	d0, [x29, #-136]
	ldur	d0, [x29, #-168]
	stur	d0, [x29, #-128]
	ldur	d0, [x29, #-176]
	stur	d0, [x29, #-120]
	ldur	d3, [x29, #-144]
	ldur	d2, [x29, #-136]
	ldur	d1, [x29, #-128]
	ldur	d0, [x29, #-120]
	str	d3, [sp, #736]
	str	d2, [sp, #744]
	str	d1, [sp, #752]
	str	d0, [sp, #760]
	ldr	d0, [sp, #736]
	ldr	d1, [sp, #744]
	ldr	d2, [sp, #752]
	ldr	d3, [sp, #760]
	adrp	x2, l__unnamed_cfstring_.17@PAGE
	add	x2, x2, l__unnamed_cfstring_.17@PAGEOFF
	bl	"_objc_msgSend$labelWithFrame:text:"
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	add	x8, sp, #768
	str	x8, [sp, #320]                  ; 8-byte Folded Spill
	str	x0, [sp, #768]
	ldr	x8, [sp, #768]
	str	x8, [sp, #48]                   ; 8-byte Folded Spill
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.18@PAGE
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.18@PAGEOFF]
	fmov	d0, #28.00000000
	str	d0, [sp, #88]                   ; 8-byte Folded Spill
	bl	"_objc_msgSend$boldSystemFontOfSize:"
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	mov	x2, x0
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	str	x2, [sp, #56]                   ; 8-byte Folded Spill
	bl	"_objc_msgSend$setFont:"
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	adrp	x8, _objc_release@GOTPAGE
	ldr	x8, [x8, _objc_release@GOTPAGEOFF]
	blr	x8
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	ldr	x0, [sp, #776]
	ldr	x2, [sp, #768]
	bl	"_objc_msgSend$addSubview:"
	ldr	d0, [sp, #64]                   ; 8-byte Folded Reload
	ldr	d1, [sp, #200]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	ldr	x0, [sp, #856]
	stur	d1, [x29, #-216]
	mov	x8, #70368744177664             ; =0x400000000000
	movk	x8, #16506, lsl #48
	fmov	d1, x8
	str	d1, [sp, #80]                   ; 8-byte Folded Spill
	stur	d1, [x29, #-224]
	stur	d0, [x29, #-232]
	fmov	d0, #24.00000000
	str	d0, [sp, #216]                  ; 8-byte Folded Spill
	stur	d0, [x29, #-240]
	ldur	d0, [x29, #-216]
	stur	d0, [x29, #-208]
	ldur	d0, [x29, #-224]
	stur	d0, [x29, #-200]
	ldur	d0, [x29, #-232]
	stur	d0, [x29, #-192]
	ldur	d0, [x29, #-240]
	stur	d0, [x29, #-184]
	ldur	d3, [x29, #-208]
	ldur	d2, [x29, #-200]
	ldur	d1, [x29, #-192]
	ldur	d0, [x29, #-184]
	str	d3, [sp, #696]
	str	d2, [sp, #704]
	str	d1, [sp, #712]
	str	d0, [sp, #720]
	ldr	d0, [sp, #696]
	ldr	d1, [sp, #704]
	ldr	d2, [sp, #712]
	ldr	d3, [sp, #720]
	adrp	x2, l__unnamed_cfstring_.20@PAGE
	add	x2, x2, l__unnamed_cfstring_.20@PAGEOFF
	bl	"_objc_msgSend$labelWithFrame:text:"
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	add	x8, sp, #728
	str	x8, [sp, #312]                  ; 8-byte Folded Spill
	str	x0, [sp, #728]
	ldr	x0, [sp, #776]
	ldr	x2, [sp, #728]
	bl	"_objc_msgSend$addSubview:"
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_alloc
	ldr	d2, [sp, #72]                   ; 8-byte Folded Reload
	ldr	d1, [sp, #80]                   ; 8-byte Folded Reload
	ldr	d0, [sp, #88]                   ; 8-byte Folded Reload
	ldr	d3, [sp, #200]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	str	d3, [sp, #1400]
	str	d2, [sp, #1392]
	str	d1, [sp, #1384]
	str	d0, [sp, #1376]
	ldr	d0, [sp, #1400]
	str	d0, [sp, #1408]
	ldr	d0, [sp, #1392]
	str	d0, [sp, #1416]
	ldr	d0, [sp, #1384]
	str	d0, [sp, #1424]
	ldr	d0, [sp, #1376]
	str	d0, [sp, #1432]
	ldr	d3, [sp, #1408]
	ldr	d2, [sp, #1416]
	ldr	d1, [sp, #1424]
	ldr	d0, [sp, #1432]
	str	d3, [sp, #664]
	str	d2, [sp, #672]
	str	d1, [sp, #680]
	str	d0, [sp, #688]
	ldr	d0, [sp, #664]
	ldr	d1, [sp, #672]
	ldr	d2, [sp, #680]
	ldr	d3, [sp, #688]
	bl	"_objc_msgSend$initWithFrame:"
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	mov	x2, x0
	str	x2, [sp, #96]                   ; 8-byte Folded Spill
	ldr	x0, [sp, #856]
	bl	"_objc_msgSend$setInputField:"
	ldr	x0, [sp, #96]                   ; 8-byte Folded Reload
	adrp	x8, _objc_release@GOTPAGE
	ldr	x8, [x8, _objc_release@GOTPAGEOFF]
	blr	x8
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	ldr	x0, [sp, #856]
	bl	_objc_msgSend$inputField
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	str	x0, [sp, #104]                  ; 8-byte Folded Spill
	adrp	x2, l__unnamed_cfstring_.22@PAGE
	add	x2, x2, l__unnamed_cfstring_.22@PAGEOFF
	bl	"_objc_msgSend$setPlaceholderString:"
	ldr	x0, [sp, #104]                  ; 8-byte Folded Reload
	adrp	x8, _objc_release@GOTPAGE
	ldr	x8, [x8, _objc_release@GOTPAGEOFF]
	blr	x8
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	ldr	x8, [sp, #776]
	str	x8, [sp, #112]                  ; 8-byte Folded Spill
	ldr	x0, [sp, #856]
	bl	_objc_msgSend$inputField
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	mov	x2, x0
	ldr	x0, [sp, #112]                  ; 8-byte Folded Reload
	str	x2, [sp, #120]                  ; 8-byte Folded Spill
	bl	"_objc_msgSend$addSubview:"
	ldr	x0, [sp, #120]                  ; 8-byte Folded Reload
	adrp	x8, _objc_release@GOTPAGE
	ldr	x8, [x8, _objc_release@GOTPAGEOFF]
	blr	x8
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	ldr	x0, [sp, #856]
	mov	x8, #105553116266496            ; =0x600000000000
	movk	x8, #16509, lsl #48
	fmov	d0, x8
	str	d0, [sp, #1336]
	mov	x8, #35184372088832             ; =0x200000000000
	movk	x8, #16502, lsl #48
	fmov	d0, x8
	str	d0, [sp, #128]                  ; 8-byte Folded Spill
	str	d0, [sp, #1328]
	mov	x8, #140737488355328            ; =0x800000000000
	movk	x8, #16475, lsl #48
	fmov	d0, x8
	str	d0, [sp, #136]                  ; 8-byte Folded Spill
	str	d0, [sp, #1320]
	mov	x8, #4630263366890291200        ; =0x4042000000000000
	fmov	d0, x8
	str	d0, [sp, #144]                  ; 8-byte Folded Spill
	str	d0, [sp, #1312]
	ldr	d0, [sp, #1336]
	str	d0, [sp, #1344]
	ldr	d0, [sp, #1328]
	str	d0, [sp, #1352]
	ldr	d0, [sp, #1320]
	str	d0, [sp, #1360]
	ldr	d0, [sp, #1312]
	str	d0, [sp, #1368]
	ldr	d3, [sp, #1344]
	ldr	d2, [sp, #1352]
	ldr	d1, [sp, #1360]
	ldr	d0, [sp, #1368]
	str	d3, [sp, #624]
	str	d2, [sp, #632]
	str	d1, [sp, #640]
	str	d0, [sp, #648]
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.26@PAGE
	ldr	x3, [x8, _OBJC_SELECTOR_REFERENCES_.26@PAGEOFF]
	ldr	d0, [sp, #624]
	ldr	d1, [sp, #632]
	ldr	d2, [sp, #640]
	ldr	d3, [sp, #648]
	adrp	x2, l__unnamed_cfstring_.24@PAGE
	add	x2, x2, l__unnamed_cfstring_.24@PAGEOFF
	bl	"_objc_msgSend$buttonWithFrame:title:action:"
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	add	x8, sp, #656
	str	x8, [sp, #304]                  ; 8-byte Folded Spill
	str	x0, [sp, #656]
	ldr	x0, [sp, #776]
	ldr	x2, [sp, #656]
	bl	"_objc_msgSend$addSubview:"
	ldr	d2, [sp, #128]                  ; 8-byte Folded Reload
	ldr	d1, [sp, #136]                  ; 8-byte Folded Reload
	ldr	d0, [sp, #144]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	ldr	x0, [sp, #856]
	mov	x8, #123145302310912            ; =0x700000000000
	movk	x8, #16514, lsl #48
	fmov	d3, x8
	str	d3, [sp, #1272]
	str	d2, [sp, #1264]
	str	d1, [sp, #1256]
	str	d0, [sp, #1248]
	ldr	d0, [sp, #1272]
	str	d0, [sp, #1280]
	ldr	d0, [sp, #1264]
	str	d0, [sp, #1288]
	ldr	d0, [sp, #1256]
	str	d0, [sp, #1296]
	ldr	d0, [sp, #1248]
	str	d0, [sp, #1304]
	ldr	d3, [sp, #1280]
	ldr	d2, [sp, #1288]
	ldr	d1, [sp, #1296]
	ldr	d0, [sp, #1304]
	str	d3, [sp, #584]
	str	d2, [sp, #592]
	str	d1, [sp, #600]
	str	d0, [sp, #608]
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.30@PAGE
	ldr	x3, [x8, _OBJC_SELECTOR_REFERENCES_.30@PAGEOFF]
	ldr	d0, [sp, #584]
	ldr	d1, [sp, #592]
	ldr	d2, [sp, #600]
	ldr	d3, [sp, #608]
	adrp	x2, l__unnamed_cfstring_.28@PAGE
	add	x2, x2, l__unnamed_cfstring_.28@PAGEOFF
	bl	"_objc_msgSend$buttonWithFrame:title:action:"
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	add	x8, sp, #616
	str	x8, [sp, #296]                  ; 8-byte Folded Spill
	str	x0, [sp, #616]
	ldr	x0, [sp, #776]
	ldr	x2, [sp, #616]
	bl	"_objc_msgSend$addSubview:"
	ldr	d1, [sp, #136]                  ; 8-byte Folded Reload
	ldr	d0, [sp, #144]                  ; 8-byte Folded Reload
	ldr	d2, [sp, #200]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	ldr	x0, [sp, #856]
	str	d2, [sp, #1208]
	mov	x8, #175921860444160            ; =0xa00000000000
	movk	x8, #16499, lsl #48
	fmov	d2, x8
	str	d2, [sp, #1200]
	str	d1, [sp, #1192]
	str	d0, [sp, #1184]
	ldr	d0, [sp, #1208]
	str	d0, [sp, #1216]
	ldr	d0, [sp, #1200]
	str	d0, [sp, #1224]
	ldr	d0, [sp, #1192]
	str	d0, [sp, #1232]
	ldr	d0, [sp, #1184]
	str	d0, [sp, #1240]
	ldr	d3, [sp, #1216]
	ldr	d2, [sp, #1224]
	ldr	d1, [sp, #1232]
	ldr	d0, [sp, #1240]
	str	d3, [sp, #544]
	str	d2, [sp, #552]
	str	d1, [sp, #560]
	str	d0, [sp, #568]
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.34@PAGE
	ldr	x3, [x8, _OBJC_SELECTOR_REFERENCES_.34@PAGEOFF]
	ldr	d0, [sp, #544]
	ldr	d1, [sp, #552]
	ldr	d2, [sp, #560]
	ldr	d3, [sp, #568]
	adrp	x2, l__unnamed_cfstring_.32@PAGE
	add	x2, x2, l__unnamed_cfstring_.32@PAGEOFF
	bl	"_objc_msgSend$buttonWithFrame:title:action:"
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	add	x8, sp, #576
	str	x8, [sp, #288]                  ; 8-byte Folded Spill
	str	x0, [sp, #576]
	ldr	x0, [sp, #776]
	ldr	x2, [sp, #576]
	bl	"_objc_msgSend$addSubview:"
	ldr	d1, [sp, #200]                  ; 8-byte Folded Reload
	ldr	d0, [sp, #216]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	ldr	x0, [sp, #856]
	str	d1, [sp, #1144]
	mov	x8, #246290604621824            ; =0xe00000000000
	movk	x8, #16496, lsl #48
	fmov	d1, x8
	str	d1, [sp, #1136]
	mov	x8, #140737488355328            ; =0x800000000000
	movk	x8, #16517, lsl #48
	fmov	d1, x8
	str	d1, [sp, #208]                  ; 8-byte Folded Spill
	str	d1, [sp, #1128]
	str	d0, [sp, #1120]
	ldr	d0, [sp, #1144]
	str	d0, [sp, #1152]
	ldr	d0, [sp, #1136]
	str	d0, [sp, #1160]
	ldr	d0, [sp, #1128]
	str	d0, [sp, #1168]
	ldr	d0, [sp, #1120]
	str	d0, [sp, #1176]
	ldr	d3, [sp, #1152]
	ldr	d2, [sp, #1160]
	ldr	d1, [sp, #1168]
	ldr	d0, [sp, #1176]
	str	d3, [sp, #512]
	str	d2, [sp, #520]
	str	d1, [sp, #528]
	str	d0, [sp, #536]
	ldr	d0, [sp, #512]
	ldr	d1, [sp, #520]
	ldr	d2, [sp, #528]
	ldr	d3, [sp, #536]
	adrp	x2, l__unnamed_cfstring_.36@PAGE
	add	x2, x2, l__unnamed_cfstring_.36@PAGEOFF
	bl	"_objc_msgSend$labelWithFrame:text:"
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	mov	x2, x0
	str	x2, [sp, #152]                  ; 8-byte Folded Spill
	ldr	x0, [sp, #856]
	bl	"_objc_msgSend$setEchoLabel:"
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	adrp	x8, _objc_release@GOTPAGE
	ldr	x8, [x8, _objc_release@GOTPAGEOFF]
	blr	x8
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	ldr	x8, [sp, #776]
	str	x8, [sp, #160]                  ; 8-byte Folded Spill
	ldr	x0, [sp, #856]
	bl	_objc_msgSend$echoLabel
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	mov	x2, x0
	ldr	x0, [sp, #160]                  ; 8-byte Folded Reload
	str	x2, [sp, #168]                  ; 8-byte Folded Spill
	bl	"_objc_msgSend$addSubview:"
	ldr	x0, [sp, #168]                  ; 8-byte Folded Reload
	adrp	x8, _objc_release@GOTPAGE
	ldr	x8, [x8, _objc_release@GOTPAGEOFF]
	blr	x8
	ldr	d2, [sp, #200]                  ; 8-byte Folded Reload
	ldr	d1, [sp, #208]                  ; 8-byte Folded Reload
	ldr	d0, [sp, #216]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	ldr	x0, [sp, #856]
	str	d2, [sp, #1080]
	mov	x8, #140737488355328            ; =0x800000000000
	movk	x8, #16493, lsl #48
	fmov	d2, x8
	str	d2, [sp, #1072]
	str	d1, [sp, #1064]
	str	d0, [sp, #1056]
	ldr	d0, [sp, #1080]
	str	d0, [sp, #1088]
	ldr	d0, [sp, #1072]
	str	d0, [sp, #1096]
	ldr	d0, [sp, #1064]
	str	d0, [sp, #1104]
	ldr	d0, [sp, #1056]
	str	d0, [sp, #1112]
	ldr	d3, [sp, #1088]
	ldr	d2, [sp, #1096]
	ldr	d1, [sp, #1104]
	ldr	d0, [sp, #1112]
	str	d3, [sp, #480]
	str	d2, [sp, #488]
	str	d1, [sp, #496]
	str	d0, [sp, #504]
	ldr	d0, [sp, #480]
	ldr	d1, [sp, #488]
	ldr	d2, [sp, #496]
	ldr	d3, [sp, #504]
	adrp	x2, l__unnamed_cfstring_.38@PAGE
	add	x2, x2, l__unnamed_cfstring_.38@PAGEOFF
	bl	"_objc_msgSend$labelWithFrame:text:"
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	mov	x2, x0
	str	x2, [sp, #176]                  ; 8-byte Folded Spill
	ldr	x0, [sp, #856]
	bl	"_objc_msgSend$setCountLabel:"
	ldr	x0, [sp, #176]                  ; 8-byte Folded Reload
	adrp	x8, _objc_release@GOTPAGE
	ldr	x8, [x8, _objc_release@GOTPAGEOFF]
	blr	x8
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	ldr	x8, [sp, #776]
	str	x8, [sp, #184]                  ; 8-byte Folded Spill
	ldr	x0, [sp, #856]
	bl	_objc_msgSend$countLabel
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	mov	x2, x0
	ldr	x0, [sp, #184]                  ; 8-byte Folded Reload
	str	x2, [sp, #192]                  ; 8-byte Folded Spill
	bl	"_objc_msgSend$addSubview:"
	ldr	x0, [sp, #192]                  ; 8-byte Folded Reload
	adrp	x8, _objc_release@GOTPAGE
	ldr	x8, [x8, _objc_release@GOTPAGEOFF]
	blr	x8
	ldr	d2, [sp, #200]                  ; 8-byte Folded Reload
	ldr	d1, [sp, #208]                  ; 8-byte Folded Reload
	ldr	d0, [sp, #216]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	ldr	x0, [sp, #856]
	str	d2, [sp, #1016]
	mov	x8, #70368744177664             ; =0x400000000000
	movk	x8, #16486, lsl #48
	fmov	d2, x8
	str	d2, [sp, #1008]
	str	d1, [sp, #1000]
	str	d0, [sp, #992]
	ldr	d0, [sp, #1016]
	str	d0, [sp, #1024]
	ldr	d0, [sp, #1008]
	str	d0, [sp, #1032]
	ldr	d0, [sp, #1000]
	str	d0, [sp, #1040]
	ldr	d0, [sp, #992]
	str	d0, [sp, #1048]
	ldr	d3, [sp, #1024]
	ldr	d2, [sp, #1032]
	ldr	d1, [sp, #1040]
	ldr	d0, [sp, #1048]
	str	d3, [sp, #440]
	str	d2, [sp, #448]
	str	d1, [sp, #456]
	str	d0, [sp, #464]
	ldr	d0, [sp, #440]
	ldr	d1, [sp, #448]
	ldr	d2, [sp, #456]
	ldr	d3, [sp, #464]
	adrp	x2, l__unnamed_cfstring_.40@PAGE
	add	x2, x2, l__unnamed_cfstring_.40@PAGEOFF
	bl	"_objc_msgSend$labelWithFrame:text:"
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	add	x8, sp, #472
	str	x8, [sp, #280]                  ; 8-byte Folded Spill
	str	x0, [sp, #472]
	ldr	x0, [sp, #776]
	ldr	x2, [sp, #472]
	bl	"_objc_msgSend$addSubview:"
	ldr	d2, [sp, #200]                  ; 8-byte Folded Reload
	ldr	d1, [sp, #208]                  ; 8-byte Folded Reload
	ldr	d0, [sp, #216]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	ldr	x0, [sp, #856]
	str	d2, [sp, #952]
	mov	x8, #4639552041121742848        ; =0x4063000000000000
	fmov	d2, x8
	str	d2, [sp, #944]
	str	d1, [sp, #936]
	str	d0, [sp, #928]
	ldr	d0, [sp, #952]
	str	d0, [sp, #960]
	ldr	d0, [sp, #944]
	str	d0, [sp, #968]
	ldr	d0, [sp, #936]
	str	d0, [sp, #976]
	ldr	d0, [sp, #928]
	str	d0, [sp, #984]
	ldr	d3, [sp, #960]
	ldr	d2, [sp, #968]
	ldr	d1, [sp, #976]
	ldr	d0, [sp, #984]
	str	d3, [sp, #400]
	str	d2, [sp, #408]
	str	d1, [sp, #416]
	str	d0, [sp, #424]
	ldr	d0, [sp, #400]
	ldr	d1, [sp, #408]
	ldr	d2, [sp, #416]
	ldr	d3, [sp, #424]
	adrp	x2, l__unnamed_cfstring_.42@PAGE
	add	x2, x2, l__unnamed_cfstring_.42@PAGEOFF
	bl	"_objc_msgSend$labelWithFrame:text:"
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	add	x8, sp, #432
	str	x8, [sp, #272]                  ; 8-byte Folded Spill
	str	x0, [sp, #432]
	ldr	x0, [sp, #776]
	ldr	x2, [sp, #432]
	bl	"_objc_msgSend$addSubview:"
	ldr	d2, [sp, #200]                  ; 8-byte Folded Reload
	ldr	d1, [sp, #208]                  ; 8-byte Folded Reload
	ldr	d0, [sp, #216]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	ldr	x0, [sp, #856]
	str	d2, [sp, #888]
	mov	x8, #4636174341401214976        ; =0x4057000000000000
	fmov	d2, x8
	str	d2, [sp, #880]
	str	d1, [sp, #872]
	str	d0, [sp, #864]
	ldr	d0, [sp, #888]
	str	d0, [sp, #896]
	ldr	d0, [sp, #880]
	str	d0, [sp, #904]
	ldr	d0, [sp, #872]
	str	d0, [sp, #912]
	ldr	d0, [sp, #864]
	str	d0, [sp, #920]
	ldr	d3, [sp, #896]
	ldr	d2, [sp, #904]
	ldr	d1, [sp, #912]
	ldr	d0, [sp, #920]
	str	d3, [sp, #360]
	str	d2, [sp, #368]
	str	d1, [sp, #376]
	str	d0, [sp, #384]
	ldr	d0, [sp, #360]
	ldr	d1, [sp, #368]
	ldr	d2, [sp, #376]
	ldr	d3, [sp, #384]
	adrp	x2, l__unnamed_cfstring_.44@PAGE
	add	x2, x2, l__unnamed_cfstring_.44@PAGEOFF
	bl	"_objc_msgSend$labelWithFrame:text:"
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	add	x8, sp, #392
	str	x8, [sp, #264]                  ; 8-byte Folded Spill
	str	x0, [sp, #392]
	ldr	x0, [sp, #776]
	ldr	x2, [sp, #392]
	bl	"_objc_msgSend$addSubview:"
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	ldr	x0, [sp, #856]
	bl	_objc_msgSend$window
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	ldr	x2, [sp, #352]                  ; 8-byte Folded Reload
	str	x0, [sp, #224]                  ; 8-byte Folded Spill
	bl	"_objc_msgSend$makeKeyAndOrderFront:"
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	adrp	x8, _objc_release@GOTPAGE
	ldr	x8, [x8, _objc_release@GOTPAGEOFF]
	blr	x8
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	ldr	x0, [sp, #856]
	bl	_objc_msgSend$window
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	str	x0, [sp, #240]                  ; 8-byte Folded Spill
	ldr	x0, [sp, #856]
	bl	_objc_msgSend$inputField
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	mov	x2, x0
	ldr	x0, [sp, #240]                  ; 8-byte Folded Reload
	str	x2, [sp, #232]                  ; 8-byte Folded Spill
	bl	"_objc_msgSend$makeFirstResponder:"
	ldr	x0, [sp, #232]                  ; 8-byte Folded Reload
	adrp	x8, _objc_release@GOTPAGE
	ldr	x8, [x8, _objc_release@GOTPAGEOFF]
	blr	x8
	ldr	x0, [sp, #240]                  ; 8-byte Folded Reload
	adrp	x8, _objc_release@GOTPAGE
	ldr	x8, [x8, _objc_release@GOTPAGEOFF]
	blr	x8
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	ldr	w8, [sp, #260]                  ; 4-byte Folded Reload
	ldr	x0, [sp, #832]
	and	w2, w8, #0x1
	bl	"_objc_msgSend$activateIgnoringOtherApps:"
	ldr	x0, [sp, #264]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #352]                  ; 8-byte Folded Reload
	bl	_objc_storeStrong
	ldr	x0, [sp, #272]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #352]                  ; 8-byte Folded Reload
	bl	_objc_storeStrong
	ldr	x0, [sp, #280]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #352]                  ; 8-byte Folded Reload
	bl	_objc_storeStrong
	ldr	x0, [sp, #288]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #352]                  ; 8-byte Folded Reload
	bl	_objc_storeStrong
	ldr	x0, [sp, #296]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #352]                  ; 8-byte Folded Reload
	bl	_objc_storeStrong
	ldr	x0, [sp, #304]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #352]                  ; 8-byte Folded Reload
	bl	_objc_storeStrong
	ldr	x0, [sp, #312]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #352]                  ; 8-byte Folded Reload
	bl	_objc_storeStrong
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #352]                  ; 8-byte Folded Reload
	bl	_objc_storeStrong
	ldr	x0, [sp, #328]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #352]                  ; 8-byte Folded Reload
	bl	_objc_storeStrong
	ldr	x0, [sp, #336]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #352]                  ; 8-byte Folded Reload
	bl	_objc_storeStrong
	ldr	x0, [sp, #344]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #352]                  ; 8-byte Folded Reload
	bl	_objc_storeStrong
	add	sp, sp, #1664
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #32             ; 16-byte Folded Reload
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[DemoController echoPressed:]
"-[DemoController echoPressed:]":       ; @"\01-[DemoController echoPressed:]"
	.cfi_startproc
; %bb.0:
	b	_asm_echo_pressed
	sub	sp, sp, #112
	stp	x29, x30, [sp, #96]             ; 16-byte Folded Spill
	add	x29, sp, #96
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	mov	x8, x1
	mov	x1, x2
                                        ; implicit-def: $x9
	stur	x0, [x29, #-8]
	stur	x8, [x29, #-16]
	sub	x0, x29, #24
                                        ; kill: def $x8 killed $xzr
	stur	xzr, [x29, #-24]
	bl	_objc_storeStrong
	ldr	x1, [sp, #48]                   ; 8-byte Folded Reload
	ldur	x0, [x29, #-8]
	bl	_objc_msgSend$inputField
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x1, [sp, #48]                   ; 8-byte Folded Reload
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
	bl	_objc_msgSend$stringValue
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x8, x0
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	stur	x8, [x29, #-32]
	adrp	x8, _objc_release@GOTPAGE
	ldr	x8, [x8, _objc_release@GOTPAGEOFF]
	blr	x8
	ldr	x1, [sp, #48]                   ; 8-byte Folded Reload
	ldur	x0, [x29, #-32]
	bl	_objc_msgSend$length
	cbnz	x0, LBB4_2
	b	LBB4_1
LBB4_1:
	ldr	x1, [sp, #48]                   ; 8-byte Folded Reload
	ldur	x0, [x29, #-8]
	bl	_objc_msgSend$echoLabel
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x1, [sp, #48]                   ; 8-byte Folded Reload
	str	x0, [sp, #32]                   ; 8-byte Folded Spill
	adrp	x2, l__unnamed_cfstring_.46@PAGE
	add	x2, x2, l__unnamed_cfstring_.46@PAGEOFF
	bl	"_objc_msgSend$setStringValue:"
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	adrp	x8, _objc_release@GOTPAGE
	ldr	x8, [x8, _objc_release@GOTPAGEOFF]
	blr	x8
	mov	w8, #1                          ; =0x1
	stur	w8, [x29, #-36]
	b	LBB4_3
LBB4_2:
	ldr	x1, [sp, #48]                   ; 8-byte Folded Reload
	ldur	x0, [x29, #-8]
	bl	_objc_msgSend$echoLabel
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x1, [sp, #48]                   ; 8-byte Folded Reload
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.47@PAGE
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.47@PAGEOFF]
	ldur	x8, [x29, #-32]
	mov	x9, sp
	str	x8, [x9]
	adrp	x2, l__unnamed_cfstring_.49@PAGE
	add	x2, x2, l__unnamed_cfstring_.49@PAGEOFF
	bl	"_objc_msgSend$stringWithFormat:"
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x1, [sp, #48]                   ; 8-byte Folded Reload
	mov	x2, x0
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	str	x2, [sp, #16]                   ; 8-byte Folded Spill
	bl	"_objc_msgSend$setStringValue:"
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	adrp	x8, _objc_release@GOTPAGE
	ldr	x8, [x8, _objc_release@GOTPAGEOFF]
	blr	x8
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	adrp	x8, _objc_release@GOTPAGE
	ldr	x8, [x8, _objc_release@GOTPAGEOFF]
	blr	x8
	stur	wzr, [x29, #-36]
	b	LBB4_3
LBB4_3:
	sub	x0, x29, #32
	mov	x1, #0                          ; =0x0
	str	x1, [sp, #8]                    ; 8-byte Folded Spill
	bl	_objc_storeStrong
	ldr	x1, [sp, #8]                    ; 8-byte Folded Reload
	sub	x0, x29, #24
	bl	_objc_storeStrong
; %bb.4:
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	add	sp, sp, #112
	ret
; %bb.5:
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[DemoController countPressed:]
"-[DemoController countPressed:]":      ; @"\01-[DemoController countPressed:]"
	.cfi_startproc
; %bb.0:
	b	_asm_count_pressed
	sub	sp, sp, #112
	stp	x29, x30, [sp, #96]             ; 16-byte Folded Spill
	add	x29, sp, #96
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	mov	x8, x1
	mov	x1, x2
                                        ; implicit-def: $x9
	stur	x0, [x29, #-8]
	stur	x8, [x29, #-16]
	sub	x0, x29, #24
	stur	x0, [x29, #-40]                 ; 8-byte Folded Spill
	mov	x8, #0                          ; =0x0
	stur	x8, [x29, #-32]                 ; 8-byte Folded Spill
	stur	xzr, [x29, #-24]
	bl	_objc_storeStrong
	ldr	x1, [sp, #32]                   ; 8-byte Folded Reload
	ldur	x0, [x29, #-8]
	str	x0, [sp, #16]                   ; 8-byte Folded Spill
	bl	_objc_msgSend$count
	ldr	x1, [sp, #32]                   ; 8-byte Folded Reload
	mov	x8, x0
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	add	x2, x8, #1
	bl	"_objc_msgSend$setCount:"
	ldr	x1, [sp, #32]                   ; 8-byte Folded Reload
	ldur	x0, [x29, #-8]
	bl	_objc_msgSend$countLabel
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x1, [sp, #32]                   ; 8-byte Folded Reload
	str	x0, [sp, #48]                   ; 8-byte Folded Spill
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.47@PAGE
	ldr	x8, [x8, _OBJC_CLASSLIST_REFERENCES_$_.47@PAGEOFF]
	str	x8, [sp, #24]                   ; 8-byte Folded Spill
	ldur	x0, [x29, #-8]
	bl	_objc_msgSend$count
	ldr	x1, [sp, #32]                   ; 8-byte Folded Reload
	mov	x8, x0
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	mov	x9, sp
	str	x8, [x9]
	adrp	x2, l__unnamed_cfstring_.51@PAGE
	add	x2, x2, l__unnamed_cfstring_.51@PAGEOFF
	bl	"_objc_msgSend$stringWithFormat:"
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x1, [sp, #32]                   ; 8-byte Folded Reload
	mov	x2, x0
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	str	x2, [sp, #40]                   ; 8-byte Folded Spill
	bl	"_objc_msgSend$setStringValue:"
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	adrp	x8, _objc_release@GOTPAGE
	ldr	x8, [x8, _objc_release@GOTPAGEOFF]
	blr	x8
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	adrp	x8, _objc_release@GOTPAGE
	ldr	x8, [x8, _objc_release@GOTPAGEOFF]
	blr	x8
	ldur	x0, [x29, #-40]                 ; 8-byte Folded Reload
	ldur	x1, [x29, #-32]                 ; 8-byte Folded Reload
	bl	_objc_storeStrong
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	add	sp, sp, #112
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[DemoController resetPressed:]
"-[DemoController resetPressed:]":      ; @"\01-[DemoController resetPressed:]"
	.cfi_startproc
; %bb.0:
	b	_asm_reset_pressed
	sub	sp, sp, #96
	stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
	add	x29, sp, #80
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	mov	x8, x1
	mov	x1, x2
                                        ; implicit-def: $x9
	stur	x0, [x29, #-8]
	stur	x8, [x29, #-16]
	sub	x0, x29, #24
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
	mov	x8, #0                          ; =0x0
	stur	x8, [x29, #-32]                 ; 8-byte Folded Spill
	stur	xzr, [x29, #-24]
	bl	_objc_storeStrong
	ldr	x1, [sp, #24]                   ; 8-byte Folded Reload
	ldur	x0, [x29, #-8]
	mov	x2, #0                          ; =0x0
	bl	"_objc_msgSend$setCount:"
	ldr	x1, [sp, #24]                   ; 8-byte Folded Reload
	ldur	x0, [x29, #-8]
	bl	_objc_msgSend$inputField
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x1, [sp, #24]                   ; 8-byte Folded Reload
	str	x0, [sp, #8]                    ; 8-byte Folded Spill
	adrp	x2, l__unnamed_cfstring_.7@PAGE
	add	x2, x2, l__unnamed_cfstring_.7@PAGEOFF
	bl	"_objc_msgSend$setStringValue:"
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	adrp	x8, _objc_release@GOTPAGE
	ldr	x8, [x8, _objc_release@GOTPAGEOFF]
	blr	x8
	ldr	x1, [sp, #24]                   ; 8-byte Folded Reload
	ldur	x0, [x29, #-8]
	bl	_objc_msgSend$echoLabel
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x1, [sp, #24]                   ; 8-byte Folded Reload
	str	x0, [sp, #16]                   ; 8-byte Folded Spill
	adrp	x2, l__unnamed_cfstring_.36@PAGE
	add	x2, x2, l__unnamed_cfstring_.36@PAGEOFF
	bl	"_objc_msgSend$setStringValue:"
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	adrp	x8, _objc_release@GOTPAGE
	ldr	x8, [x8, _objc_release@GOTPAGEOFF]
	blr	x8
	ldr	x1, [sp, #24]                   ; 8-byte Folded Reload
	ldur	x0, [x29, #-8]
	bl	_objc_msgSend$countLabel
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x1, [sp, #24]                   ; 8-byte Folded Reload
	str	x0, [sp, #32]                   ; 8-byte Folded Spill
	adrp	x2, l__unnamed_cfstring_.38@PAGE
	add	x2, x2, l__unnamed_cfstring_.38@PAGEOFF
	bl	"_objc_msgSend$setStringValue:"
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	adrp	x8, _objc_release@GOTPAGE
	ldr	x8, [x8, _objc_release@GOTPAGEOFF]
	blr	x8
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	ldur	x1, [x29, #-32]                 ; 8-byte Folded Reload
	bl	_objc_storeStrong
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	add	sp, sp, #96
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[DemoController applicationShouldTerminateAfterLastWindowClosed:]
"-[DemoController applicationShouldTerminateAfterLastWindowClosed:]": ; @"\01-[DemoController applicationShouldTerminateAfterLastWindowClosed:]"
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	mov	x8, x1
	mov	x1, x2
	stur	x0, [x29, #-8]
	stur	x8, [x29, #-16]
	add	x0, sp, #24
	str	x0, [sp, #8]                    ; 8-byte Folded Spill
	mov	x8, #0                          ; =0x0
	str	x8, [sp, #16]                   ; 8-byte Folded Spill
	str	xzr, [sp, #24]
	bl	_objc_storeStrong
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	bl	_objc_storeStrong
	mov	w8, #1                          ; =0x1
	and	w0, w8, #0x1
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #64
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[DemoController window]
"-[DemoController window]":             ; @"\01-[DemoController window]"
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	x0, [sp, #8]
	str	x1, [sp]
	ldr	x8, [sp, #8]
	ldr	x0, [x8, #8]
	add	sp, sp, #16
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[DemoController setWindow:]
"-[DemoController setWindow:]":         ; @"\01-[DemoController setWindow:]"
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #48
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	stur	x0, [x29, #-8]
	str	x1, [sp, #16]
	str	x2, [sp, #8]
	ldr	x1, [sp, #8]
	ldur	x8, [x29, #-8]
	add	x0, x8, #8
	bl	_objc_storeStrong
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #48
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[DemoController inputField]
"-[DemoController inputField]":         ; @"\01-[DemoController inputField]"
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	x0, [sp, #8]
	str	x1, [sp]
	ldr	x8, [sp, #8]
	ldr	x0, [x8, #16]
	add	sp, sp, #16
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[DemoController setInputField:]
"-[DemoController setInputField:]":     ; @"\01-[DemoController setInputField:]"
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #48
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	stur	x0, [x29, #-8]
	str	x1, [sp, #16]
	str	x2, [sp, #8]
	ldr	x1, [sp, #8]
	ldur	x8, [x29, #-8]
	add	x0, x8, #16
	bl	_objc_storeStrong
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #48
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[DemoController echoLabel]
"-[DemoController echoLabel]":          ; @"\01-[DemoController echoLabel]"
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	x0, [sp, #8]
	str	x1, [sp]
	ldr	x8, [sp, #8]
	ldr	x0, [x8, #24]
	add	sp, sp, #16
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[DemoController setEchoLabel:]
"-[DemoController setEchoLabel:]":      ; @"\01-[DemoController setEchoLabel:]"
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #48
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	stur	x0, [x29, #-8]
	str	x1, [sp, #16]
	str	x2, [sp, #8]
	ldr	x1, [sp, #8]
	ldur	x8, [x29, #-8]
	add	x0, x8, #24
	bl	_objc_storeStrong
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #48
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[DemoController countLabel]
"-[DemoController countLabel]":         ; @"\01-[DemoController countLabel]"
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	x0, [sp, #8]
	str	x1, [sp]
	ldr	x8, [sp, #8]
	ldr	x0, [x8, #32]
	add	sp, sp, #16
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[DemoController setCountLabel:]
"-[DemoController setCountLabel:]":     ; @"\01-[DemoController setCountLabel:]"
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #48
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	stur	x0, [x29, #-8]
	str	x1, [sp, #16]
	str	x2, [sp, #8]
	ldr	x1, [sp, #8]
	ldur	x8, [x29, #-8]
	add	x0, x8, #32
	bl	_objc_storeStrong
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #48
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[DemoController count]
"-[DemoController count]":              ; @"\01-[DemoController count]"
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	x0, [sp, #8]
	str	x1, [sp]
	ldr	x8, [sp, #8]
	ldr	x0, [x8, #40]
	add	sp, sp, #16
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[DemoController setCount:]
"-[DemoController setCount:]":          ; @"\01-[DemoController setCount:]"
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	str	x0, [sp, #24]
	str	x1, [sp, #16]
	str	x2, [sp, #8]
	ldr	x8, [sp, #8]
	ldr	x9, [sp, #24]
	str	x8, [x9, #40]
	add	sp, sp, #32
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[DemoController .cxx_destruct]
"-[DemoController .cxx_destruct]":      ; @"\01-[DemoController .cxx_destruct]"
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #48
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	stur	x0, [x29, #-8]
	str	x1, [sp, #16]
	ldur	x8, [x29, #-8]
	str	x8, [sp]                        ; 8-byte Folded Spill
	add	x0, x8, #32
	mov	x1, #0                          ; =0x0
	str	x1, [sp, #8]                    ; 8-byte Folded Spill
	bl	_objc_storeStrong
	ldr	x8, [sp]                        ; 8-byte Folded Reload
	ldr	x1, [sp, #8]                    ; 8-byte Folded Reload
	add	x0, x8, #24
	bl	_objc_storeStrong
	ldr	x8, [sp]                        ; 8-byte Folded Reload
	ldr	x1, [sp, #8]                    ; 8-byte Folded Reload
	add	x0, x8, #16
	bl	_objc_storeStrong
	ldr	x8, [sp]                        ; 8-byte Folded Reload
	ldr	x1, [sp, #8]                    ; 8-byte Folded Reload
	add	x0, x8, #8
	bl	_objc_storeStrong
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #48
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_asm_unused_generated_main      ; -- Begin function main
	.p2align	2
_asm_unused_generated_main:             ; @main
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #96
	stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
	add	x29, sp, #80
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
                                        ; implicit-def: $x8
	mov	w8, #0                          ; =0x0
	stur	w8, [x29, #-28]                 ; 4-byte Folded Spill
	stur	wzr, [x29, #-4]
	bl	_objc_autoreleasePoolPush
	ldr	x1, [sp, #8]                    ; 8-byte Folded Reload
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.12@PAGE
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.12@PAGEOFF]
	bl	_objc_msgSend$sharedApplication
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	sub	x8, x29, #16
	str	x8, [sp, #24]                   ; 8-byte Folded Spill
	stur	x0, [x29, #-16]
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.206@PAGE
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.206@PAGEOFF]
	bl	_objc_alloc_init
	ldr	x1, [sp, #8]                    ; 8-byte Folded Reload
	sub	x8, x29, #24
	str	x8, [sp, #16]                   ; 8-byte Folded Spill
	stur	x0, [x29, #-24]
	ldur	x0, [x29, #-16]
	mov	x2, #0                          ; =0x0
	bl	"_objc_msgSend$setActivationPolicy:"
	ldr	x1, [sp, #8]                    ; 8-byte Folded Reload
	ldur	x0, [x29, #-16]
	ldur	x2, [x29, #-24]
	bl	"_objc_msgSend$setDelegate:"
	ldr	x1, [sp, #8]                    ; 8-byte Folded Reload
	ldur	x0, [x29, #-16]
	bl	_objc_msgSend$run
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	mov	x1, #0                          ; =0x0
	str	x1, [sp, #32]                   ; 8-byte Folded Spill
	bl	_objc_storeStrong
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	ldr	x1, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_storeStrong
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_autoreleasePoolPop
	ldur	w0, [x29, #-28]                 ; 4-byte Folded Reload
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	add	sp, sp, #96
	ret
	.cfi_endproc
                                        ; -- End function
	.section	__DATA,__objc_classrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_"
_OBJC_CLASSLIST_REFERENCES_$_:
	.quad	_OBJC_CLASS_$_NSTextField

	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.1"
_OBJC_CLASSLIST_REFERENCES_$_.1:
	.quad	_OBJC_CLASS_$_NSButton

	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.2"
_OBJC_CLASSLIST_REFERENCES_$_.2:
	.quad	_OBJC_CLASS_$_NSMenu

	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.3"
_OBJC_CLASSLIST_REFERENCES_$_.3:
	.quad	_OBJC_CLASS_$_NSMenuItem

	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"App"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_
l__unnamed_cfstring_:
	.quad	___CFConstantStringClassReference
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.4:                               ; @.str.4
	.asciz	"About Assembly Demo"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.5
l__unnamed_cfstring_.5:
	.quad	___CFConstantStringClassReference
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.4
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.6:                               ; @.str.6
	.space	1

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.7
l__unnamed_cfstring_.7:
	.quad	___CFConstantStringClassReference
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.6
	.quad	0                               ; 0x0

	.section	__TEXT,__cstring,cstring_literals
l_.str.8:                               ; @.str.8
	.asciz	"Quit Assembly Demo"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.9
l__unnamed_cfstring_.9:
	.quad	___CFConstantStringClassReference
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.8
	.quad	18                              ; 0x12

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_:                  ; @OBJC_METH_VAR_NAME_
	.asciz	"terminate:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_
_OBJC_SELECTOR_REFERENCES_:
	.quad	l_OBJC_METH_VAR_NAME_

	.section	__TEXT,__cstring,cstring_literals
l_.str.10:                              ; @.str.10
	.asciz	"q"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.11
l__unnamed_cfstring_.11:
	.quad	___CFConstantStringClassReference
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.10
	.quad	1                               ; 0x1

	.section	__DATA,__objc_classrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.12"
_OBJC_CLASSLIST_REFERENCES_$_.12:
	.quad	_OBJC_CLASS_$_NSApplication

	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.13"
_OBJC_CLASSLIST_REFERENCES_$_.13:
	.quad	_OBJC_CLASS_$_NSWindow

	.section	__TEXT,__cstring,cstring_literals
l_.str.14:                              ; @.str.14
	.asciz	"Assembly Cocoa Demo"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.15
l__unnamed_cfstring_.15:
	.quad	___CFConstantStringClassReference
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.14
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.16:                              ; @.str.16
	.asciz	"Assembly + Cocoa Demo"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.17
l__unnamed_cfstring_.17:
	.quad	___CFConstantStringClassReference
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.16
	.quad	21                              ; 0x15

	.section	__DATA,__objc_classrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.18"
_OBJC_CLASSLIST_REFERENCES_$_.18:
	.quad	_OBJC_CLASS_$_NSFont

	.section	__TEXT,__cstring,cstring_literals
l_.str.19:                              ; @.str.19
	.asciz	"A small macOS UI app built from arm64 assembly and linked directly against Cocoa."

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.20
l__unnamed_cfstring_.20:
	.quad	___CFConstantStringClassReference
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.19
	.quad	81                              ; 0x51

	.section	__TEXT,__cstring,cstring_literals
l_.str.21:                              ; @.str.21
	.asciz	"Type something and press Echo"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.22
l__unnamed_cfstring_.22:
	.quad	___CFConstantStringClassReference
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.21
	.quad	29                              ; 0x1d

	.section	__TEXT,__cstring,cstring_literals
l_.str.23:                              ; @.str.23
	.asciz	"Echo"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.24
l__unnamed_cfstring_.24:
	.quad	___CFConstantStringClassReference
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.23
	.quad	4                               ; 0x4

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.25:               ; @OBJC_METH_VAR_NAME_.25
	.asciz	"echoPressed:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.26
_OBJC_SELECTOR_REFERENCES_.26:
	.quad	l_OBJC_METH_VAR_NAME_.25

	.section	__TEXT,__cstring,cstring_literals
l_.str.27:                              ; @.str.27
	.asciz	"Count"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.28
l__unnamed_cfstring_.28:
	.quad	___CFConstantStringClassReference
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.27
	.quad	5                               ; 0x5

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.29:               ; @OBJC_METH_VAR_NAME_.29
	.asciz	"countPressed:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.30
_OBJC_SELECTOR_REFERENCES_.30:
	.quad	l_OBJC_METH_VAR_NAME_.29

	.section	__TEXT,__cstring,cstring_literals
l_.str.31:                              ; @.str.31
	.asciz	"Reset"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.32
l__unnamed_cfstring_.32:
	.quad	___CFConstantStringClassReference
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.31
	.quad	5                               ; 0x5

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.33:               ; @OBJC_METH_VAR_NAME_.33
	.asciz	"resetPressed:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.34
_OBJC_SELECTOR_REFERENCES_.34:
	.quad	l_OBJC_METH_VAR_NAME_.33

	.section	__TEXT,__cstring,cstring_literals
l_.str.35:                              ; @.str.35
	.asciz	"Echo output appears here."

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.36
l__unnamed_cfstring_.36:
	.quad	___CFConstantStringClassReference
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.35
	.quad	25                              ; 0x19

	.section	__TEXT,__cstring,cstring_literals
l_.str.37:                              ; @.str.37
	.asciz	"Counter: 0"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.38
l__unnamed_cfstring_.38:
	.quad	___CFConstantStringClassReference
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.37
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.39:                              ; @.str.39
	.asciz	"Echo mirrors the input field into a label. Count updates live state in the controller."

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.40
l__unnamed_cfstring_.40:
	.quad	___CFConstantStringClassReference
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.39
	.quad	86                              ; 0x56

	.section	__TEXT,__cstring,cstring_literals
l_.str.41:                              ; @.str.41
	.asciz	"Reset clears the field, resets the counter, and shows the app lifecycle is wired up."

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.42
l__unnamed_cfstring_.42:
	.quad	___CFConstantStringClassReference
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.41
	.quad	84                              ; 0x54

	.section	__TEXT,__cstring,cstring_literals
l_.str.43:                              ; @.str.43
	.asciz	"Close the window or press Command-Q to terminate the app."

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.44
l__unnamed_cfstring_.44:
	.quad	___CFConstantStringClassReference
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.43
	.quad	57                              ; 0x39

	.section	__TEXT,__cstring,cstring_literals
l_.str.45:                              ; @.str.45
	.asciz	"Nothing entered yet."

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.46
l__unnamed_cfstring_.46:
	.quad	___CFConstantStringClassReference
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.45
	.quad	20                              ; 0x14

	.section	__DATA,__objc_classrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.47"
_OBJC_CLASSLIST_REFERENCES_$_.47:
	.quad	_OBJC_CLASS_$_NSString

	.section	__TEXT,__cstring,cstring_literals
l_.str.48:                              ; @.str.48
	.asciz	"Echo: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.49
l__unnamed_cfstring_.49:
	.quad	___CFConstantStringClassReference
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.48
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.50:                              ; @.str.50
	.asciz	"Counter: %ld"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.51
l__unnamed_cfstring_.51:
	.quad	___CFConstantStringClassReference
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.50
	.quad	12                              ; 0xc

	.section	__TEXT,__objc_classname,cstring_literals
l_OBJC_CLASS_NAME_:                     ; @OBJC_CLASS_NAME_
	.asciz	"DemoController"

l_OBJC_CLASS_NAME_.52:                  ; @OBJC_CLASS_NAME_.52
	.asciz	"NSApplicationDelegate"

l_OBJC_CLASS_NAME_.53:                  ; @OBJC_CLASS_NAME_.53
	.asciz	"NSObject"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.54:               ; @OBJC_METH_VAR_NAME_.54
	.asciz	"isEqual:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_:                  ; @OBJC_METH_VAR_TYPE_
	.asciz	"B24@0:8@16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.55:               ; @OBJC_METH_VAR_NAME_.55
	.asciz	"class"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.56:               ; @OBJC_METH_VAR_TYPE_.56
	.asciz	"#16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.57:               ; @OBJC_METH_VAR_NAME_.57
	.asciz	"self"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.58:               ; @OBJC_METH_VAR_TYPE_.58
	.asciz	"@16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.59:               ; @OBJC_METH_VAR_NAME_.59
	.asciz	"performSelector:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.60:               ; @OBJC_METH_VAR_TYPE_.60
	.asciz	"@24@0:8:16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.61:               ; @OBJC_METH_VAR_NAME_.61
	.asciz	"performSelector:withObject:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.62:               ; @OBJC_METH_VAR_TYPE_.62
	.asciz	"@32@0:8:16@24"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.63:               ; @OBJC_METH_VAR_NAME_.63
	.asciz	"performSelector:withObject:withObject:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.64:               ; @OBJC_METH_VAR_TYPE_.64
	.asciz	"@40@0:8:16@24@32"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.65:               ; @OBJC_METH_VAR_NAME_.65
	.asciz	"isProxy"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.66:               ; @OBJC_METH_VAR_TYPE_.66
	.asciz	"B16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.67:               ; @OBJC_METH_VAR_NAME_.67
	.asciz	"isKindOfClass:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.68:               ; @OBJC_METH_VAR_TYPE_.68
	.asciz	"B24@0:8#16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.69:               ; @OBJC_METH_VAR_NAME_.69
	.asciz	"isMemberOfClass:"

l_OBJC_METH_VAR_NAME_.70:               ; @OBJC_METH_VAR_NAME_.70
	.asciz	"conformsToProtocol:"

l_OBJC_METH_VAR_NAME_.71:               ; @OBJC_METH_VAR_NAME_.71
	.asciz	"respondsToSelector:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.72:               ; @OBJC_METH_VAR_TYPE_.72
	.asciz	"B24@0:8:16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.73:               ; @OBJC_METH_VAR_NAME_.73
	.asciz	"retain"

l_OBJC_METH_VAR_NAME_.74:               ; @OBJC_METH_VAR_NAME_.74
	.asciz	"release"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.75:               ; @OBJC_METH_VAR_TYPE_.75
	.asciz	"Vv16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.76:               ; @OBJC_METH_VAR_NAME_.76
	.asciz	"autorelease"

l_OBJC_METH_VAR_NAME_.77:               ; @OBJC_METH_VAR_NAME_.77
	.asciz	"retainCount"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.78:               ; @OBJC_METH_VAR_TYPE_.78
	.asciz	"Q16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.79:               ; @OBJC_METH_VAR_NAME_.79
	.asciz	"zone"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.80:               ; @OBJC_METH_VAR_TYPE_.80
	.asciz	"^{_NSZone=}16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.81:               ; @OBJC_METH_VAR_NAME_.81
	.asciz	"hash"

l_OBJC_METH_VAR_NAME_.82:               ; @OBJC_METH_VAR_NAME_.82
	.asciz	"superclass"

l_OBJC_METH_VAR_NAME_.83:               ; @OBJC_METH_VAR_NAME_.83
	.asciz	"description"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_INSTANCE_METHODS_NSObject"
__OBJC_$_PROTOCOL_INSTANCE_METHODS_NSObject:
	.long	24                              ; 0x18
	.long	19                              ; 0x13
	.quad	l_OBJC_METH_VAR_NAME_.54
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.55
	.quad	l_OBJC_METH_VAR_TYPE_.56
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.57
	.quad	l_OBJC_METH_VAR_TYPE_.58
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.59
	.quad	l_OBJC_METH_VAR_TYPE_.60
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.61
	.quad	l_OBJC_METH_VAR_TYPE_.62
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.63
	.quad	l_OBJC_METH_VAR_TYPE_.64
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.65
	.quad	l_OBJC_METH_VAR_TYPE_.66
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.67
	.quad	l_OBJC_METH_VAR_TYPE_.68
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.69
	.quad	l_OBJC_METH_VAR_TYPE_.68
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.70
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.71
	.quad	l_OBJC_METH_VAR_TYPE_.72
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.73
	.quad	l_OBJC_METH_VAR_TYPE_.58
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.74
	.quad	l_OBJC_METH_VAR_TYPE_.75
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.76
	.quad	l_OBJC_METH_VAR_TYPE_.58
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.77
	.quad	l_OBJC_METH_VAR_TYPE_.78
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.79
	.quad	l_OBJC_METH_VAR_TYPE_.80
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.81
	.quad	l_OBJC_METH_VAR_TYPE_.78
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.82
	.quad	l_OBJC_METH_VAR_TYPE_.56
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.83
	.quad	l_OBJC_METH_VAR_TYPE_.58
	.quad	0

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.84:               ; @OBJC_METH_VAR_NAME_.84
	.asciz	"debugDescription"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_NSObject"
__OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_NSObject:
	.long	24                              ; 0x18
	.long	1                               ; 0x1
	.quad	l_OBJC_METH_VAR_NAME_.84
	.quad	l_OBJC_METH_VAR_TYPE_.58
	.quad	0

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_PROP_NAME_ATTR_:                 ; @OBJC_PROP_NAME_ATTR_
	.asciz	"hash"

l_OBJC_PROP_NAME_ATTR_.85:              ; @OBJC_PROP_NAME_ATTR_.85
	.asciz	"TQ,R"

l_OBJC_PROP_NAME_ATTR_.86:              ; @OBJC_PROP_NAME_ATTR_.86
	.asciz	"superclass"

l_OBJC_PROP_NAME_ATTR_.87:              ; @OBJC_PROP_NAME_ATTR_.87
	.asciz	"T#,R"

l_OBJC_PROP_NAME_ATTR_.88:              ; @OBJC_PROP_NAME_ATTR_.88
	.asciz	"description"

l_OBJC_PROP_NAME_ATTR_.89:              ; @OBJC_PROP_NAME_ATTR_.89
	.asciz	"T@\"NSString\",R,C"

l_OBJC_PROP_NAME_ATTR_.90:              ; @OBJC_PROP_NAME_ATTR_.90
	.asciz	"debugDescription"

l_OBJC_PROP_NAME_ATTR_.91:              ; @OBJC_PROP_NAME_ATTR_.91
	.asciz	"T@\"NSString\",?,R,C"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROP_LIST_NSObject"
__OBJC_$_PROP_LIST_NSObject:
	.long	16                              ; 0x10
	.long	4                               ; 0x4
	.quad	l_OBJC_PROP_NAME_ATTR_
	.quad	l_OBJC_PROP_NAME_ATTR_.85
	.quad	l_OBJC_PROP_NAME_ATTR_.86
	.quad	l_OBJC_PROP_NAME_ATTR_.87
	.quad	l_OBJC_PROP_NAME_ATTR_.88
	.quad	l_OBJC_PROP_NAME_ATTR_.89
	.quad	l_OBJC_PROP_NAME_ATTR_.90
	.quad	l_OBJC_PROP_NAME_ATTR_.91

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.92:               ; @OBJC_METH_VAR_TYPE_.92
	.asciz	"B24@0:8@\"Protocol\"16"

l_OBJC_METH_VAR_TYPE_.93:               ; @OBJC_METH_VAR_TYPE_.93
	.asciz	"@\"NSString\"16@0:8"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_METHOD_TYPES_NSObject"
__OBJC_$_PROTOCOL_METHOD_TYPES_NSObject:
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	l_OBJC_METH_VAR_TYPE_.56
	.quad	l_OBJC_METH_VAR_TYPE_.58
	.quad	l_OBJC_METH_VAR_TYPE_.60
	.quad	l_OBJC_METH_VAR_TYPE_.62
	.quad	l_OBJC_METH_VAR_TYPE_.64
	.quad	l_OBJC_METH_VAR_TYPE_.66
	.quad	l_OBJC_METH_VAR_TYPE_.68
	.quad	l_OBJC_METH_VAR_TYPE_.68
	.quad	l_OBJC_METH_VAR_TYPE_.92
	.quad	l_OBJC_METH_VAR_TYPE_.72
	.quad	l_OBJC_METH_VAR_TYPE_.58
	.quad	l_OBJC_METH_VAR_TYPE_.75
	.quad	l_OBJC_METH_VAR_TYPE_.58
	.quad	l_OBJC_METH_VAR_TYPE_.78
	.quad	l_OBJC_METH_VAR_TYPE_.80
	.quad	l_OBJC_METH_VAR_TYPE_.78
	.quad	l_OBJC_METH_VAR_TYPE_.56
	.quad	l_OBJC_METH_VAR_TYPE_.93
	.quad	l_OBJC_METH_VAR_TYPE_.93

	.private_extern	__OBJC_PROTOCOL_$_NSObject ; @"_OBJC_PROTOCOL_$_NSObject"
	.section	__DATA,__data
	.globl	__OBJC_PROTOCOL_$_NSObject
	.weak_definition	__OBJC_PROTOCOL_$_NSObject
	.p2align	3, 0x0
__OBJC_PROTOCOL_$_NSObject:
	.quad	0
	.quad	l_OBJC_CLASS_NAME_.53
	.quad	0
	.quad	__OBJC_$_PROTOCOL_INSTANCE_METHODS_NSObject
	.quad	0
	.quad	__OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_NSObject
	.quad	0
	.quad	__OBJC_$_PROP_LIST_NSObject
	.long	96                              ; 0x60
	.long	0                               ; 0x0
	.quad	__OBJC_$_PROTOCOL_METHOD_TYPES_NSObject
	.quad	0
	.quad	0

	.private_extern	__OBJC_LABEL_PROTOCOL_$_NSObject ; @"_OBJC_LABEL_PROTOCOL_$_NSObject"
	.section	__DATA,__objc_protolist,coalesced,no_dead_strip
	.globl	__OBJC_LABEL_PROTOCOL_$_NSObject
	.weak_definition	__OBJC_LABEL_PROTOCOL_$_NSObject
	.p2align	3, 0x0
__OBJC_LABEL_PROTOCOL_$_NSObject:
	.quad	__OBJC_PROTOCOL_$_NSObject

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_REFS_NSApplicationDelegate"
__OBJC_$_PROTOCOL_REFS_NSApplicationDelegate:
	.quad	1                               ; 0x1
	.quad	__OBJC_PROTOCOL_$_NSObject
	.quad	0

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.94:               ; @OBJC_METH_VAR_NAME_.94
	.asciz	"applicationShouldTerminate:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.95:               ; @OBJC_METH_VAR_TYPE_.95
	.asciz	"Q24@0:8@16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.96:               ; @OBJC_METH_VAR_NAME_.96
	.asciz	"application:openURLs:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.97:               ; @OBJC_METH_VAR_TYPE_.97
	.asciz	"v32@0:8@16@24"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.98:               ; @OBJC_METH_VAR_NAME_.98
	.asciz	"application:openFile:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.99:               ; @OBJC_METH_VAR_TYPE_.99
	.asciz	"B32@0:8@16@24"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.100:              ; @OBJC_METH_VAR_NAME_.100
	.asciz	"application:openFiles:"

l_OBJC_METH_VAR_NAME_.101:              ; @OBJC_METH_VAR_NAME_.101
	.asciz	"application:openTempFile:"

l_OBJC_METH_VAR_NAME_.102:              ; @OBJC_METH_VAR_NAME_.102
	.asciz	"applicationShouldOpenUntitledFile:"

l_OBJC_METH_VAR_NAME_.103:              ; @OBJC_METH_VAR_NAME_.103
	.asciz	"applicationOpenUntitledFile:"

l_OBJC_METH_VAR_NAME_.104:              ; @OBJC_METH_VAR_NAME_.104
	.asciz	"application:openFileWithoutUI:"

l_OBJC_METH_VAR_NAME_.105:              ; @OBJC_METH_VAR_NAME_.105
	.asciz	"application:printFile:"

l_OBJC_METH_VAR_NAME_.106:              ; @OBJC_METH_VAR_NAME_.106
	.asciz	"application:printFiles:withSettings:showPrintPanels:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.107:              ; @OBJC_METH_VAR_TYPE_.107
	.asciz	"Q44@0:8@16@24@32B40"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.108:              ; @OBJC_METH_VAR_NAME_.108
	.asciz	"applicationShouldTerminateAfterLastWindowClosed:"

l_OBJC_METH_VAR_NAME_.109:              ; @OBJC_METH_VAR_NAME_.109
	.asciz	"applicationShouldHandleReopen:hasVisibleWindows:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.110:              ; @OBJC_METH_VAR_TYPE_.110
	.asciz	"B28@0:8@16B24"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.111:              ; @OBJC_METH_VAR_NAME_.111
	.asciz	"applicationDockMenu:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.112:              ; @OBJC_METH_VAR_TYPE_.112
	.asciz	"@24@0:8@16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.113:              ; @OBJC_METH_VAR_NAME_.113
	.asciz	"application:willPresentError:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.114:              ; @OBJC_METH_VAR_TYPE_.114
	.asciz	"@32@0:8@16@24"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.115:              ; @OBJC_METH_VAR_NAME_.115
	.asciz	"application:didRegisterForRemoteNotificationsWithDeviceToken:"

l_OBJC_METH_VAR_NAME_.116:              ; @OBJC_METH_VAR_NAME_.116
	.asciz	"application:didFailToRegisterForRemoteNotificationsWithError:"

l_OBJC_METH_VAR_NAME_.117:              ; @OBJC_METH_VAR_NAME_.117
	.asciz	"application:didReceiveRemoteNotification:"

l_OBJC_METH_VAR_NAME_.118:              ; @OBJC_METH_VAR_NAME_.118
	.asciz	"applicationSupportsSecureRestorableState:"

l_OBJC_METH_VAR_NAME_.119:              ; @OBJC_METH_VAR_NAME_.119
	.asciz	"application:handlerForIntent:"

l_OBJC_METH_VAR_NAME_.120:              ; @OBJC_METH_VAR_NAME_.120
	.asciz	"application:willEncodeRestorableState:"

l_OBJC_METH_VAR_NAME_.121:              ; @OBJC_METH_VAR_NAME_.121
	.asciz	"application:didDecodeRestorableState:"

l_OBJC_METH_VAR_NAME_.122:              ; @OBJC_METH_VAR_NAME_.122
	.asciz	"application:willContinueUserActivityWithType:"

l_OBJC_METH_VAR_NAME_.123:              ; @OBJC_METH_VAR_NAME_.123
	.asciz	"application:continueUserActivity:restorationHandler:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.124:              ; @OBJC_METH_VAR_TYPE_.124
	.asciz	"B40@0:8@16@24@?32"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.125:              ; @OBJC_METH_VAR_NAME_.125
	.asciz	"application:didFailToContinueUserActivityWithType:error:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.126:              ; @OBJC_METH_VAR_TYPE_.126
	.asciz	"v40@0:8@16@24@32"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.127:              ; @OBJC_METH_VAR_NAME_.127
	.asciz	"application:didUpdateUserActivity:"

l_OBJC_METH_VAR_NAME_.128:              ; @OBJC_METH_VAR_NAME_.128
	.asciz	"application:userDidAcceptCloudKitShareWithMetadata:"

l_OBJC_METH_VAR_NAME_.129:              ; @OBJC_METH_VAR_NAME_.129
	.asciz	"application:delegateHandlesKey:"

l_OBJC_METH_VAR_NAME_.130:              ; @OBJC_METH_VAR_NAME_.130
	.asciz	"applicationShouldAutomaticallyLocalizeKeyEquivalents:"

l_OBJC_METH_VAR_NAME_.131:              ; @OBJC_METH_VAR_NAME_.131
	.asciz	"applicationWillFinishLaunching:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.132:              ; @OBJC_METH_VAR_TYPE_.132
	.asciz	"v24@0:8@16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.133:              ; @OBJC_METH_VAR_NAME_.133
	.asciz	"applicationDidFinishLaunching:"

l_OBJC_METH_VAR_NAME_.134:              ; @OBJC_METH_VAR_NAME_.134
	.asciz	"applicationWillHide:"

l_OBJC_METH_VAR_NAME_.135:              ; @OBJC_METH_VAR_NAME_.135
	.asciz	"applicationDidHide:"

l_OBJC_METH_VAR_NAME_.136:              ; @OBJC_METH_VAR_NAME_.136
	.asciz	"applicationWillUnhide:"

l_OBJC_METH_VAR_NAME_.137:              ; @OBJC_METH_VAR_NAME_.137
	.asciz	"applicationDidUnhide:"

l_OBJC_METH_VAR_NAME_.138:              ; @OBJC_METH_VAR_NAME_.138
	.asciz	"applicationWillBecomeActive:"

l_OBJC_METH_VAR_NAME_.139:              ; @OBJC_METH_VAR_NAME_.139
	.asciz	"applicationDidBecomeActive:"

l_OBJC_METH_VAR_NAME_.140:              ; @OBJC_METH_VAR_NAME_.140
	.asciz	"applicationWillResignActive:"

l_OBJC_METH_VAR_NAME_.141:              ; @OBJC_METH_VAR_NAME_.141
	.asciz	"applicationDidResignActive:"

l_OBJC_METH_VAR_NAME_.142:              ; @OBJC_METH_VAR_NAME_.142
	.asciz	"applicationWillUpdate:"

l_OBJC_METH_VAR_NAME_.143:              ; @OBJC_METH_VAR_NAME_.143
	.asciz	"applicationDidUpdate:"

l_OBJC_METH_VAR_NAME_.144:              ; @OBJC_METH_VAR_NAME_.144
	.asciz	"applicationWillTerminate:"

l_OBJC_METH_VAR_NAME_.145:              ; @OBJC_METH_VAR_NAME_.145
	.asciz	"applicationDidChangeScreenParameters:"

l_OBJC_METH_VAR_NAME_.146:              ; @OBJC_METH_VAR_NAME_.146
	.asciz	"applicationDidChangeOcclusionState:"

l_OBJC_METH_VAR_NAME_.147:              ; @OBJC_METH_VAR_NAME_.147
	.asciz	"applicationProtectedDataWillBecomeUnavailable:"

l_OBJC_METH_VAR_NAME_.148:              ; @OBJC_METH_VAR_NAME_.148
	.asciz	"applicationProtectedDataDidBecomeAvailable:"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_NSApplicationDelegate"
__OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_NSApplicationDelegate:
	.long	24                              ; 0x18
	.long	45                              ; 0x2d
	.quad	l_OBJC_METH_VAR_NAME_.94
	.quad	l_OBJC_METH_VAR_TYPE_.95
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.96
	.quad	l_OBJC_METH_VAR_TYPE_.97
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.98
	.quad	l_OBJC_METH_VAR_TYPE_.99
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.100
	.quad	l_OBJC_METH_VAR_TYPE_.97
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.101
	.quad	l_OBJC_METH_VAR_TYPE_.99
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.102
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.103
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.104
	.quad	l_OBJC_METH_VAR_TYPE_.99
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.105
	.quad	l_OBJC_METH_VAR_TYPE_.99
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.106
	.quad	l_OBJC_METH_VAR_TYPE_.107
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.108
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.109
	.quad	l_OBJC_METH_VAR_TYPE_.110
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.111
	.quad	l_OBJC_METH_VAR_TYPE_.112
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.113
	.quad	l_OBJC_METH_VAR_TYPE_.114
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.115
	.quad	l_OBJC_METH_VAR_TYPE_.97
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.116
	.quad	l_OBJC_METH_VAR_TYPE_.97
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.117
	.quad	l_OBJC_METH_VAR_TYPE_.97
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.118
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.119
	.quad	l_OBJC_METH_VAR_TYPE_.114
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.120
	.quad	l_OBJC_METH_VAR_TYPE_.97
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.121
	.quad	l_OBJC_METH_VAR_TYPE_.97
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.122
	.quad	l_OBJC_METH_VAR_TYPE_.99
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.123
	.quad	l_OBJC_METH_VAR_TYPE_.124
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.125
	.quad	l_OBJC_METH_VAR_TYPE_.126
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.127
	.quad	l_OBJC_METH_VAR_TYPE_.97
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.128
	.quad	l_OBJC_METH_VAR_TYPE_.97
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.129
	.quad	l_OBJC_METH_VAR_TYPE_.99
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.130
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.131
	.quad	l_OBJC_METH_VAR_TYPE_.132
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.133
	.quad	l_OBJC_METH_VAR_TYPE_.132
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.134
	.quad	l_OBJC_METH_VAR_TYPE_.132
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.135
	.quad	l_OBJC_METH_VAR_TYPE_.132
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.136
	.quad	l_OBJC_METH_VAR_TYPE_.132
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.137
	.quad	l_OBJC_METH_VAR_TYPE_.132
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.138
	.quad	l_OBJC_METH_VAR_TYPE_.132
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.139
	.quad	l_OBJC_METH_VAR_TYPE_.132
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.140
	.quad	l_OBJC_METH_VAR_TYPE_.132
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.141
	.quad	l_OBJC_METH_VAR_TYPE_.132
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.142
	.quad	l_OBJC_METH_VAR_TYPE_.132
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.143
	.quad	l_OBJC_METH_VAR_TYPE_.132
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.144
	.quad	l_OBJC_METH_VAR_TYPE_.132
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.145
	.quad	l_OBJC_METH_VAR_TYPE_.132
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.146
	.quad	l_OBJC_METH_VAR_TYPE_.132
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.147
	.quad	l_OBJC_METH_VAR_TYPE_.132
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.148
	.quad	l_OBJC_METH_VAR_TYPE_.132
	.quad	0

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.149:              ; @OBJC_METH_VAR_TYPE_.149
	.asciz	"Q24@0:8@\"NSApplication\"16"

l_OBJC_METH_VAR_TYPE_.150:              ; @OBJC_METH_VAR_TYPE_.150
	.asciz	"v32@0:8@\"NSApplication\"16@\"NSArray\"24"

l_OBJC_METH_VAR_TYPE_.151:              ; @OBJC_METH_VAR_TYPE_.151
	.asciz	"B32@0:8@\"NSApplication\"16@\"NSString\"24"

l_OBJC_METH_VAR_TYPE_.152:              ; @OBJC_METH_VAR_TYPE_.152
	.asciz	"B24@0:8@\"NSApplication\"16"

l_OBJC_METH_VAR_TYPE_.153:              ; @OBJC_METH_VAR_TYPE_.153
	.asciz	"B32@0:8@16@\"NSString\"24"

l_OBJC_METH_VAR_TYPE_.154:              ; @OBJC_METH_VAR_TYPE_.154
	.asciz	"Q44@0:8@\"NSApplication\"16@\"NSArray\"24@\"NSDictionary\"32B40"

l_OBJC_METH_VAR_TYPE_.155:              ; @OBJC_METH_VAR_TYPE_.155
	.asciz	"B28@0:8@\"NSApplication\"16B24"

l_OBJC_METH_VAR_TYPE_.156:              ; @OBJC_METH_VAR_TYPE_.156
	.asciz	"@\"NSMenu\"24@0:8@\"NSApplication\"16"

l_OBJC_METH_VAR_TYPE_.157:              ; @OBJC_METH_VAR_TYPE_.157
	.asciz	"@\"NSError\"32@0:8@\"NSApplication\"16@\"NSError\"24"

l_OBJC_METH_VAR_TYPE_.158:              ; @OBJC_METH_VAR_TYPE_.158
	.asciz	"v32@0:8@\"NSApplication\"16@\"NSData\"24"

l_OBJC_METH_VAR_TYPE_.159:              ; @OBJC_METH_VAR_TYPE_.159
	.asciz	"v32@0:8@\"NSApplication\"16@\"NSError\"24"

l_OBJC_METH_VAR_TYPE_.160:              ; @OBJC_METH_VAR_TYPE_.160
	.asciz	"v32@0:8@\"NSApplication\"16@\"NSDictionary\"24"

l_OBJC_METH_VAR_TYPE_.161:              ; @OBJC_METH_VAR_TYPE_.161
	.asciz	"@32@0:8@\"NSApplication\"16@\"INIntent\"24"

l_OBJC_METH_VAR_TYPE_.162:              ; @OBJC_METH_VAR_TYPE_.162
	.asciz	"v32@0:8@\"NSApplication\"16@\"NSCoder\"24"

l_OBJC_METH_VAR_TYPE_.163:              ; @OBJC_METH_VAR_TYPE_.163
	.asciz	"B40@0:8@\"NSApplication\"16@\"NSUserActivity\"24@?<v@?@\"NSArray\">32"

l_OBJC_METH_VAR_TYPE_.164:              ; @OBJC_METH_VAR_TYPE_.164
	.asciz	"v40@0:8@\"NSApplication\"16@\"NSString\"24@\"NSError\"32"

l_OBJC_METH_VAR_TYPE_.165:              ; @OBJC_METH_VAR_TYPE_.165
	.asciz	"v32@0:8@\"NSApplication\"16@\"NSUserActivity\"24"

l_OBJC_METH_VAR_TYPE_.166:              ; @OBJC_METH_VAR_TYPE_.166
	.asciz	"v32@0:8@\"NSApplication\"16@\"CKShareMetadata\"24"

l_OBJC_METH_VAR_TYPE_.167:              ; @OBJC_METH_VAR_TYPE_.167
	.asciz	"v24@0:8@\"NSNotification\"16"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_METHOD_TYPES_NSApplicationDelegate"
__OBJC_$_PROTOCOL_METHOD_TYPES_NSApplicationDelegate:
	.quad	l_OBJC_METH_VAR_TYPE_.149
	.quad	l_OBJC_METH_VAR_TYPE_.150
	.quad	l_OBJC_METH_VAR_TYPE_.151
	.quad	l_OBJC_METH_VAR_TYPE_.150
	.quad	l_OBJC_METH_VAR_TYPE_.151
	.quad	l_OBJC_METH_VAR_TYPE_.152
	.quad	l_OBJC_METH_VAR_TYPE_.152
	.quad	l_OBJC_METH_VAR_TYPE_.153
	.quad	l_OBJC_METH_VAR_TYPE_.151
	.quad	l_OBJC_METH_VAR_TYPE_.154
	.quad	l_OBJC_METH_VAR_TYPE_.152
	.quad	l_OBJC_METH_VAR_TYPE_.155
	.quad	l_OBJC_METH_VAR_TYPE_.156
	.quad	l_OBJC_METH_VAR_TYPE_.157
	.quad	l_OBJC_METH_VAR_TYPE_.158
	.quad	l_OBJC_METH_VAR_TYPE_.159
	.quad	l_OBJC_METH_VAR_TYPE_.160
	.quad	l_OBJC_METH_VAR_TYPE_.152
	.quad	l_OBJC_METH_VAR_TYPE_.161
	.quad	l_OBJC_METH_VAR_TYPE_.162
	.quad	l_OBJC_METH_VAR_TYPE_.162
	.quad	l_OBJC_METH_VAR_TYPE_.151
	.quad	l_OBJC_METH_VAR_TYPE_.163
	.quad	l_OBJC_METH_VAR_TYPE_.164
	.quad	l_OBJC_METH_VAR_TYPE_.165
	.quad	l_OBJC_METH_VAR_TYPE_.166
	.quad	l_OBJC_METH_VAR_TYPE_.151
	.quad	l_OBJC_METH_VAR_TYPE_.152
	.quad	l_OBJC_METH_VAR_TYPE_.167
	.quad	l_OBJC_METH_VAR_TYPE_.167
	.quad	l_OBJC_METH_VAR_TYPE_.167
	.quad	l_OBJC_METH_VAR_TYPE_.167
	.quad	l_OBJC_METH_VAR_TYPE_.167
	.quad	l_OBJC_METH_VAR_TYPE_.167
	.quad	l_OBJC_METH_VAR_TYPE_.167
	.quad	l_OBJC_METH_VAR_TYPE_.167
	.quad	l_OBJC_METH_VAR_TYPE_.167
	.quad	l_OBJC_METH_VAR_TYPE_.167
	.quad	l_OBJC_METH_VAR_TYPE_.167
	.quad	l_OBJC_METH_VAR_TYPE_.167
	.quad	l_OBJC_METH_VAR_TYPE_.167
	.quad	l_OBJC_METH_VAR_TYPE_.167
	.quad	l_OBJC_METH_VAR_TYPE_.167
	.quad	l_OBJC_METH_VAR_TYPE_.167
	.quad	l_OBJC_METH_VAR_TYPE_.167

	.private_extern	__OBJC_PROTOCOL_$_NSApplicationDelegate ; @"_OBJC_PROTOCOL_$_NSApplicationDelegate"
	.section	__DATA,__data
	.globl	__OBJC_PROTOCOL_$_NSApplicationDelegate
	.weak_definition	__OBJC_PROTOCOL_$_NSApplicationDelegate
	.p2align	3, 0x0
__OBJC_PROTOCOL_$_NSApplicationDelegate:
	.quad	0
	.quad	l_OBJC_CLASS_NAME_.52
	.quad	__OBJC_$_PROTOCOL_REFS_NSApplicationDelegate
	.quad	0
	.quad	0
	.quad	__OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_NSApplicationDelegate
	.quad	0
	.quad	0
	.long	96                              ; 0x60
	.long	0                               ; 0x0
	.quad	__OBJC_$_PROTOCOL_METHOD_TYPES_NSApplicationDelegate
	.quad	0
	.quad	0

	.private_extern	__OBJC_LABEL_PROTOCOL_$_NSApplicationDelegate ; @"_OBJC_LABEL_PROTOCOL_$_NSApplicationDelegate"
	.section	__DATA,__objc_protolist,coalesced,no_dead_strip
	.globl	__OBJC_LABEL_PROTOCOL_$_NSApplicationDelegate
	.weak_definition	__OBJC_LABEL_PROTOCOL_$_NSApplicationDelegate
	.p2align	3, 0x0
__OBJC_LABEL_PROTOCOL_$_NSApplicationDelegate:
	.quad	__OBJC_PROTOCOL_$_NSApplicationDelegate

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_CLASS_PROTOCOLS_$_DemoController"
__OBJC_CLASS_PROTOCOLS_$_DemoController:
	.quad	1                               ; 0x1
	.quad	__OBJC_PROTOCOL_$_NSApplicationDelegate
	.quad	0

	.p2align	3, 0x0                          ; @"_OBJC_METACLASS_RO_$_DemoController"
__OBJC_METACLASS_RO_$_DemoController:
	.long	389                             ; 0x185
	.long	40                              ; 0x28
	.long	40                              ; 0x28
	.space	4
	.quad	0
	.quad	l_OBJC_CLASS_NAME_
	.quad	0
	.quad	__OBJC_CLASS_PROTOCOLS_$_DemoController
	.quad	0
	.quad	0
	.quad	0

	.section	__DATA,__objc_data
	.globl	_OBJC_METACLASS_$_DemoController ; @"OBJC_METACLASS_$_DemoController"
	.p2align	3, 0x0
_OBJC_METACLASS_$_DemoController:
	.quad	_OBJC_METACLASS_$_NSObject
	.quad	_OBJC_METACLASS_$_NSObject
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_METACLASS_RO_$_DemoController

	.section	__TEXT,__objc_classname,cstring_literals
l_OBJC_CLASS_NAME_.168:                 ; @OBJC_CLASS_NAME_.168
	.asciz	"\004"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.169:              ; @OBJC_METH_VAR_NAME_.169
	.asciz	"labelWithFrame:text:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.170:              ; @OBJC_METH_VAR_TYPE_.170
	.asciz	"@56@0:8{CGRect={CGPoint=dd}{CGSize=dd}}16@48"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.171:              ; @OBJC_METH_VAR_NAME_.171
	.asciz	"buttonWithFrame:title:action:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.172:              ; @OBJC_METH_VAR_TYPE_.172
	.asciz	"@64@0:8{CGRect={CGPoint=dd}{CGSize=dd}}16@48:56"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.173:              ; @OBJC_METH_VAR_NAME_.173
	.asciz	"buildMenuForApplication:"

l_OBJC_METH_VAR_NAME_.174:              ; @OBJC_METH_VAR_NAME_.174
	.asciz	"window"

l_OBJC_METH_VAR_NAME_.175:              ; @OBJC_METH_VAR_NAME_.175
	.asciz	"setWindow:"

l_OBJC_METH_VAR_NAME_.176:              ; @OBJC_METH_VAR_NAME_.176
	.asciz	"inputField"

l_OBJC_METH_VAR_NAME_.177:              ; @OBJC_METH_VAR_NAME_.177
	.asciz	"setInputField:"

l_OBJC_METH_VAR_NAME_.178:              ; @OBJC_METH_VAR_NAME_.178
	.asciz	"echoLabel"

l_OBJC_METH_VAR_NAME_.179:              ; @OBJC_METH_VAR_NAME_.179
	.asciz	"setEchoLabel:"

l_OBJC_METH_VAR_NAME_.180:              ; @OBJC_METH_VAR_NAME_.180
	.asciz	"countLabel"

l_OBJC_METH_VAR_NAME_.181:              ; @OBJC_METH_VAR_NAME_.181
	.asciz	"setCountLabel:"

l_OBJC_METH_VAR_NAME_.182:              ; @OBJC_METH_VAR_NAME_.182
	.asciz	"count"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.183:              ; @OBJC_METH_VAR_TYPE_.183
	.asciz	"q16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.184:              ; @OBJC_METH_VAR_NAME_.184
	.asciz	"setCount:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.185:              ; @OBJC_METH_VAR_TYPE_.185
	.asciz	"v24@0:8q16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.186:              ; @OBJC_METH_VAR_NAME_.186
	.asciz	".cxx_destruct"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.187:              ; @OBJC_METH_VAR_TYPE_.187
	.asciz	"v16@0:8"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_INSTANCE_METHODS_DemoController"
__OBJC_$_INSTANCE_METHODS_DemoController:
	.long	24                              ; 0x18
	.long	19                              ; 0x13
	.quad	l_OBJC_METH_VAR_NAME_.169
	.quad	l_OBJC_METH_VAR_TYPE_.170
	.quad	"-[DemoController labelWithFrame:text:]"
	.quad	l_OBJC_METH_VAR_NAME_.171
	.quad	l_OBJC_METH_VAR_TYPE_.172
	.quad	"-[DemoController buttonWithFrame:title:action:]"
	.quad	l_OBJC_METH_VAR_NAME_.173
	.quad	l_OBJC_METH_VAR_TYPE_.132
	.quad	"-[DemoController buildMenuForApplication:]"
	.quad	l_OBJC_METH_VAR_NAME_.133
	.quad	l_OBJC_METH_VAR_TYPE_.132
	.quad	"-[DemoController applicationDidFinishLaunching:]"
	.quad	l_OBJC_METH_VAR_NAME_.25
	.quad	l_OBJC_METH_VAR_TYPE_.132
	.quad	"-[DemoController echoPressed:]"
	.quad	l_OBJC_METH_VAR_NAME_.29
	.quad	l_OBJC_METH_VAR_TYPE_.132
	.quad	"-[DemoController countPressed:]"
	.quad	l_OBJC_METH_VAR_NAME_.33
	.quad	l_OBJC_METH_VAR_TYPE_.132
	.quad	"-[DemoController resetPressed:]"
	.quad	l_OBJC_METH_VAR_NAME_.108
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[DemoController applicationShouldTerminateAfterLastWindowClosed:]"
	.quad	l_OBJC_METH_VAR_NAME_.174
	.quad	l_OBJC_METH_VAR_TYPE_.58
	.quad	"-[DemoController window]"
	.quad	l_OBJC_METH_VAR_NAME_.175
	.quad	l_OBJC_METH_VAR_TYPE_.132
	.quad	"-[DemoController setWindow:]"
	.quad	l_OBJC_METH_VAR_NAME_.176
	.quad	l_OBJC_METH_VAR_TYPE_.58
	.quad	"-[DemoController inputField]"
	.quad	l_OBJC_METH_VAR_NAME_.177
	.quad	l_OBJC_METH_VAR_TYPE_.132
	.quad	"-[DemoController setInputField:]"
	.quad	l_OBJC_METH_VAR_NAME_.178
	.quad	l_OBJC_METH_VAR_TYPE_.58
	.quad	"-[DemoController echoLabel]"
	.quad	l_OBJC_METH_VAR_NAME_.179
	.quad	l_OBJC_METH_VAR_TYPE_.132
	.quad	"-[DemoController setEchoLabel:]"
	.quad	l_OBJC_METH_VAR_NAME_.180
	.quad	l_OBJC_METH_VAR_TYPE_.58
	.quad	"-[DemoController countLabel]"
	.quad	l_OBJC_METH_VAR_NAME_.181
	.quad	l_OBJC_METH_VAR_TYPE_.132
	.quad	"-[DemoController setCountLabel:]"
	.quad	l_OBJC_METH_VAR_NAME_.182
	.quad	l_OBJC_METH_VAR_TYPE_.183
	.quad	"-[DemoController count]"
	.quad	l_OBJC_METH_VAR_NAME_.184
	.quad	l_OBJC_METH_VAR_TYPE_.185
	.quad	"-[DemoController setCount:]"
	.quad	l_OBJC_METH_VAR_NAME_.186
	.quad	l_OBJC_METH_VAR_TYPE_.187
	.quad	"-[DemoController .cxx_destruct]"

	.private_extern	_OBJC_IVAR_$_DemoController._window ; @"OBJC_IVAR_$_DemoController._window"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_DemoController._window
	.p2align	2, 0x0
_OBJC_IVAR_$_DemoController._window:
	.long	8                               ; 0x8

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.188:              ; @OBJC_METH_VAR_NAME_.188
	.asciz	"_window"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.189:              ; @OBJC_METH_VAR_TYPE_.189
	.asciz	"@\"NSWindow\""

	.private_extern	_OBJC_IVAR_$_DemoController._inputField ; @"OBJC_IVAR_$_DemoController._inputField"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_DemoController._inputField
	.p2align	2, 0x0
_OBJC_IVAR_$_DemoController._inputField:
	.long	16                              ; 0x10

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.190:              ; @OBJC_METH_VAR_NAME_.190
	.asciz	"_inputField"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.191:              ; @OBJC_METH_VAR_TYPE_.191
	.asciz	"@\"NSTextField\""

	.private_extern	_OBJC_IVAR_$_DemoController._echoLabel ; @"OBJC_IVAR_$_DemoController._echoLabel"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_DemoController._echoLabel
	.p2align	2, 0x0
_OBJC_IVAR_$_DemoController._echoLabel:
	.long	24                              ; 0x18

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.192:              ; @OBJC_METH_VAR_NAME_.192
	.asciz	"_echoLabel"

	.private_extern	_OBJC_IVAR_$_DemoController._countLabel ; @"OBJC_IVAR_$_DemoController._countLabel"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_DemoController._countLabel
	.p2align	2, 0x0
_OBJC_IVAR_$_DemoController._countLabel:
	.long	32                              ; 0x20

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.193:              ; @OBJC_METH_VAR_NAME_.193
	.asciz	"_countLabel"

	.private_extern	_OBJC_IVAR_$_DemoController._count ; @"OBJC_IVAR_$_DemoController._count"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_DemoController._count
	.p2align	2, 0x0
_OBJC_IVAR_$_DemoController._count:
	.long	40                              ; 0x28

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.194:              ; @OBJC_METH_VAR_NAME_.194
	.asciz	"_count"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.195:              ; @OBJC_METH_VAR_TYPE_.195
	.asciz	"q"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_INSTANCE_VARIABLES_DemoController"
__OBJC_$_INSTANCE_VARIABLES_DemoController:
	.long	32                              ; 0x20
	.long	5                               ; 0x5
	.quad	_OBJC_IVAR_$_DemoController._window
	.quad	l_OBJC_METH_VAR_NAME_.188
	.quad	l_OBJC_METH_VAR_TYPE_.189
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_DemoController._inputField
	.quad	l_OBJC_METH_VAR_NAME_.190
	.quad	l_OBJC_METH_VAR_TYPE_.191
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_DemoController._echoLabel
	.quad	l_OBJC_METH_VAR_NAME_.192
	.quad	l_OBJC_METH_VAR_TYPE_.191
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_DemoController._countLabel
	.quad	l_OBJC_METH_VAR_NAME_.193
	.quad	l_OBJC_METH_VAR_TYPE_.191
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_DemoController._count
	.quad	l_OBJC_METH_VAR_NAME_.194
	.quad	l_OBJC_METH_VAR_TYPE_.195
	.long	3                               ; 0x3
	.long	8                               ; 0x8

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_PROP_NAME_ATTR_.196:             ; @OBJC_PROP_NAME_ATTR_.196
	.asciz	"window"

l_OBJC_PROP_NAME_ATTR_.197:             ; @OBJC_PROP_NAME_ATTR_.197
	.asciz	"T@\"NSWindow\",&,N,V_window"

l_OBJC_PROP_NAME_ATTR_.198:             ; @OBJC_PROP_NAME_ATTR_.198
	.asciz	"inputField"

l_OBJC_PROP_NAME_ATTR_.199:             ; @OBJC_PROP_NAME_ATTR_.199
	.asciz	"T@\"NSTextField\",&,N,V_inputField"

l_OBJC_PROP_NAME_ATTR_.200:             ; @OBJC_PROP_NAME_ATTR_.200
	.asciz	"echoLabel"

l_OBJC_PROP_NAME_ATTR_.201:             ; @OBJC_PROP_NAME_ATTR_.201
	.asciz	"T@\"NSTextField\",&,N,V_echoLabel"

l_OBJC_PROP_NAME_ATTR_.202:             ; @OBJC_PROP_NAME_ATTR_.202
	.asciz	"countLabel"

l_OBJC_PROP_NAME_ATTR_.203:             ; @OBJC_PROP_NAME_ATTR_.203
	.asciz	"T@\"NSTextField\",&,N,V_countLabel"

l_OBJC_PROP_NAME_ATTR_.204:             ; @OBJC_PROP_NAME_ATTR_.204
	.asciz	"count"

l_OBJC_PROP_NAME_ATTR_.205:             ; @OBJC_PROP_NAME_ATTR_.205
	.asciz	"Tq,N,V_count"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROP_LIST_DemoController"
__OBJC_$_PROP_LIST_DemoController:
	.long	16                              ; 0x10
	.long	9                               ; 0x9
	.quad	l_OBJC_PROP_NAME_ATTR_.196
	.quad	l_OBJC_PROP_NAME_ATTR_.197
	.quad	l_OBJC_PROP_NAME_ATTR_.198
	.quad	l_OBJC_PROP_NAME_ATTR_.199
	.quad	l_OBJC_PROP_NAME_ATTR_.200
	.quad	l_OBJC_PROP_NAME_ATTR_.201
	.quad	l_OBJC_PROP_NAME_ATTR_.202
	.quad	l_OBJC_PROP_NAME_ATTR_.203
	.quad	l_OBJC_PROP_NAME_ATTR_.204
	.quad	l_OBJC_PROP_NAME_ATTR_.205
	.quad	l_OBJC_PROP_NAME_ATTR_
	.quad	l_OBJC_PROP_NAME_ATTR_.85
	.quad	l_OBJC_PROP_NAME_ATTR_.86
	.quad	l_OBJC_PROP_NAME_ATTR_.87
	.quad	l_OBJC_PROP_NAME_ATTR_.88
	.quad	l_OBJC_PROP_NAME_ATTR_.89
	.quad	l_OBJC_PROP_NAME_ATTR_.90
	.quad	l_OBJC_PROP_NAME_ATTR_.91

	.p2align	3, 0x0                          ; @"_OBJC_CLASS_RO_$_DemoController"
__OBJC_CLASS_RO_$_DemoController:
	.long	388                             ; 0x184
	.long	8                               ; 0x8
	.long	48                              ; 0x30
	.space	4
	.quad	l_OBJC_CLASS_NAME_.168
	.quad	l_OBJC_CLASS_NAME_
	.quad	__OBJC_$_INSTANCE_METHODS_DemoController
	.quad	__OBJC_CLASS_PROTOCOLS_$_DemoController
	.quad	__OBJC_$_INSTANCE_VARIABLES_DemoController
	.quad	0
	.quad	__OBJC_$_PROP_LIST_DemoController

	.section	__DATA,__objc_data
	.globl	_OBJC_CLASS_$_DemoController    ; @"OBJC_CLASS_$_DemoController"
	.p2align	3, 0x0
_OBJC_CLASS_$_DemoController:
	.quad	_OBJC_METACLASS_$_DemoController
	.quad	_OBJC_CLASS_$_NSObject
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_CLASS_RO_$_DemoController

	.section	__DATA,__objc_classrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.206"
_OBJC_CLASSLIST_REFERENCES_$_.206:
	.quad	_OBJC_CLASS_$_DemoController

	.section	__DATA,__objc_classlist,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_LABEL_CLASS_$"
l_OBJC_LABEL_CLASS_$:
	.quad	_OBJC_CLASS_$_DemoController

	.no_dead_strip	__OBJC_PROTOCOL_$_NSObject
	.no_dead_strip	__OBJC_LABEL_PROTOCOL_$_NSObject
	.no_dead_strip	__OBJC_PROTOCOL_$_NSApplicationDelegate
	.no_dead_strip	__OBJC_LABEL_PROTOCOL_$_NSApplicationDelegate
	.section	__DATA,__objc_imageinfo,regular,no_dead_strip
L_OBJC_IMAGE_INFO:
	.long	0
	.long	64

.subsections_via_symbols
