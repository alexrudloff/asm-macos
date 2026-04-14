; Pickers and selection controls.
;
; These examples cover controls that wrap richer Cocoa objects behind compact
; widgets: dates, colors, and combo-box backed value lists.
.section __TEXT,__text,regular,pure_instructions

.globl _asm_make_date_picker
.p2align 2
_asm_make_date_picker:
	sub	sp, sp, #80
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64

	str	d0, [sp, #8]
	str	d1, [sp, #16]
	str	d2, [sp, #24]
	str	d3, [sp, #32]

	ASM_LOAD_CLASSREF x0, _asm_classref_NSDatePicker, x8
	bl	_objc_alloc

	ldr	d0, [sp, #8]
	ldr	d1, [sp, #16]
	ldr	d2, [sp, #24]
	ldr	d3, [sp, #32]
	bl	"_objc_msgSend$initWithFrame:"

	ldp	x29, x30, [sp, #64]
	add	sp, sp, #80
	b	_objc_autoreleaseReturnValue

.globl _asm_make_color_well
.p2align 2
_asm_make_color_well:
	sub	sp, sp, #80
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64

	str	d0, [sp, #8]
	str	d1, [sp, #16]
	str	d2, [sp, #24]
	str	d3, [sp, #32]

	ASM_LOAD_CLASSREF x0, _asm_classref_NSColorWell, x8
	bl	_objc_alloc

	ldr	d0, [sp, #8]
	ldr	d1, [sp, #16]
	ldr	d2, [sp, #24]
	ldr	d3, [sp, #32]
	bl	"_objc_msgSend$initWithFrame:"

	ldp	x29, x30, [sp, #64]
	add	sp, sp, #80
	b	_objc_autoreleaseReturnValue

.globl _asm_make_combo_box
.p2align 2
_asm_make_combo_box:
	sub	sp, sp, #96
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80

	str	d0, [sp, #8]
	str	d1, [sp, #16]
	str	d2, [sp, #24]
	str	d3, [sp, #32]

	ASM_LOAD_CLASSREF x0, _asm_classref_NSComboBox, x8
	bl	_objc_alloc

	ldr	d0, [sp, #8]
	ldr	d1, [sp, #16]
	ldr	d2, [sp, #24]
	ldr	d3, [sp, #32]
	bl	"_objc_msgSend$initWithFrame:"
	str	x0, [sp, #40]

	ldr	x0, [sp, #40]
	ASM_LOAD_CFSTRING x2, _asm_cfstr_combo_item_1, x8
	bl	"_objc_msgSend$addItemWithObjectValue:"

	ldr	x0, [sp, #40]
	ASM_LOAD_CFSTRING x2, _asm_cfstr_combo_item_2, x8
	bl	"_objc_msgSend$addItemWithObjectValue:"

	ldr	x0, [sp, #40]
	ASM_LOAD_CFSTRING x2, _asm_cfstr_combo_item_3, x8
	bl	"_objc_msgSend$addItemWithObjectValue:"

	ldr	x0, [sp, #40]
	mov	x2, #0
	bl	"_objc_msgSend$selectItemAtIndex:"

	ldr	x0, [sp, #40]
	ldp	x29, x30, [sp, #80]
	add	sp, sp, #96
	b	_objc_autoreleaseReturnValue

.globl _asm_build_pickers_section
.p2align 2
_asm_build_pickers_section:
	sub	sp, sp, #96
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80

	str	x0, [sp]                        ; content

	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_pickers_title
	ASM_LOAD_CFSTRING x2, _asm_cfstr_pickers_title, x9
	bl	_asm_make_label
	str	x0, [sp, #8]

	ASM_LOAD_CLASSREF x0, _asm_classref_NSFont, x8
	ASM_LOAD_DOUBLE d0, _asm_size_section_font, x9
	bl	"_objc_msgSend$boldSystemFontOfSize:"
	str	x0, [sp, #16]

	ldr	x0, [sp, #8]
	ldr	x2, [sp, #16]
	bl	"_objc_msgSend$setFont:"

	ldr	x0, [sp]
	ldr	x2, [sp, #8]
	bl	"_objc_msgSend$addSubview:"

	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_pickers_note
	ASM_LOAD_CFSTRING x2, _asm_cfstr_pickers_note, x9
	bl	_asm_make_label
	str	x0, [sp, #24]
	ldr	x0, [sp]
	ldr	x2, [sp, #24]
	bl	"_objc_msgSend$addSubview:"

	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_pickers_date_label
	ASM_LOAD_CFSTRING x2, _asm_cfstr_pickers_date_label, x9
	bl	_asm_make_label
	str	x0, [sp, #32]
	ldr	x0, [sp]
	ldr	x2, [sp, #32]
	bl	"_objc_msgSend$addSubview:"

	ASM_LOAD_RECT x8, _asm_rect_pickers_date
	bl	_asm_make_date_picker
	str	x0, [sp, #40]
	ldr	x0, [sp]
	ldr	x2, [sp, #40]
	bl	"_objc_msgSend$addSubview:"

	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_pickers_color_label
	ASM_LOAD_CFSTRING x2, _asm_cfstr_pickers_color_label, x9
	bl	_asm_make_label
	str	x0, [sp, #48]
	ldr	x0, [sp]
	ldr	x2, [sp, #48]
	bl	"_objc_msgSend$addSubview:"

	ASM_LOAD_RECT x8, _asm_rect_pickers_color
	bl	_asm_make_color_well
	str	x0, [sp, #56]
	ldr	x0, [sp]
	ldr	x2, [sp, #56]
	bl	"_objc_msgSend$addSubview:"

	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_pickers_combo_label
	ASM_LOAD_CFSTRING x2, _asm_cfstr_pickers_combo_label, x9
	bl	_asm_make_label
	str	x0, [sp, #64]
	ldr	x0, [sp]
	ldr	x2, [sp, #64]
	bl	"_objc_msgSend$addSubview:"

	ASM_LOAD_RECT x8, _asm_rect_pickers_combo
	bl	_asm_make_combo_box
	str	x0, [sp, #72]
	ldr	x0, [sp]
	ldr	x2, [sp, #72]
	bl	"_objc_msgSend$addSubview:"

	ldp	x29, x30, [sp, #80]
	add	sp, sp, #96
	ret
