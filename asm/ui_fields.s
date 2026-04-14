; Text-input oriented AppKit builders.
;
; This module keeps field examples separate from the interaction demo so agents
; can copy clean snippets for search, secure entry, and segmented controls.
.section __TEXT,__text,regular,pure_instructions

.globl _asm_make_search_field
.p2align 2
_asm_make_search_field:
	sub	sp, sp, #96
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80

	str	x2, [sp, #8]
	str	d0, [sp, #16]
	str	d1, [sp, #24]
	str	d2, [sp, #32]
	str	d3, [sp, #40]

	ASM_LOAD_CLASSREF x0, _asm_classref_NSSearchField, x8
	bl	_objc_alloc

	ldr	d0, [sp, #16]
	ldr	d1, [sp, #24]
	ldr	d2, [sp, #32]
	ldr	d3, [sp, #40]
	bl	"_objc_msgSend$initWithFrame:"
	str	x0, [sp]

	ldr	x0, [sp]
	ldr	x2, [sp, #8]
	bl	"_objc_msgSend$setPlaceholderString:"

	ldr	x0, [sp]
	ldp	x29, x30, [sp, #80]
	add	sp, sp, #96
	b	_objc_autoreleaseReturnValue

.globl _asm_make_secure_field
.p2align 2
_asm_make_secure_field:
	sub	sp, sp, #96
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80

	str	x2, [sp, #8]
	str	d0, [sp, #16]
	str	d1, [sp, #24]
	str	d2, [sp, #32]
	str	d3, [sp, #40]

	ASM_LOAD_CLASSREF x0, _asm_classref_NSSecureTextField, x8
	bl	_objc_alloc

	ldr	d0, [sp, #16]
	ldr	d1, [sp, #24]
	ldr	d2, [sp, #32]
	ldr	d3, [sp, #40]
	bl	"_objc_msgSend$initWithFrame:"
	str	x0, [sp]

	ldr	x0, [sp]
	ldr	x2, [sp, #8]
	bl	"_objc_msgSend$setPlaceholderString:"

	ldr	x0, [sp]
	ldp	x29, x30, [sp, #80]
	add	sp, sp, #96
	b	_objc_autoreleaseReturnValue

.globl _asm_make_segmented_control
.p2align 2
_asm_make_segmented_control:
	sub	sp, sp, #112
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96

	str	d0, [sp, #8]
	str	d1, [sp, #16]
	str	d2, [sp, #24]
	str	d3, [sp, #32]

	ASM_LOAD_CLASSREF x0, _asm_classref_NSSegmentedControl, x8
	bl	_objc_alloc

	ldr	d0, [sp, #8]
	ldr	d1, [sp, #16]
	ldr	d2, [sp, #24]
	ldr	d3, [sp, #32]
	bl	"_objc_msgSend$initWithFrame:"
	str	x0, [sp]

	ldr	x0, [sp]
	mov	x2, #3
	bl	"_objc_msgSend$setSegmentCount:"

	ldr	x0, [sp]
	ASM_LOAD_CFSTRING x2, _asm_cfstr_segment_overview, x8
	mov	x3, #0
	bl	"_objc_msgSend$setLabel:forSegment:"

	ldr	x0, [sp]
	ASM_LOAD_CFSTRING x2, _asm_cfstr_segment_fields, x8
	mov	x3, #1
	bl	"_objc_msgSend$setLabel:forSegment:"

	ldr	x0, [sp]
	ASM_LOAD_CFSTRING x2, _asm_cfstr_segment_events, x8
	mov	x3, #2
	bl	"_objc_msgSend$setLabel:forSegment:"

	ldr	x0, [sp]
	mov	x2, #0
	bl	"_objc_msgSend$setSelectedSegment:"

	ldr	x0, [sp]
	ldp	x29, x30, [sp, #96]
	add	sp, sp, #112
	b	_objc_autoreleaseReturnValue

.globl _asm_build_fields_gallery_section
.p2align 2
_asm_build_fields_gallery_section:
	sub	sp, sp, #96
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80

	str	x0, [sp]                        ; content

	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_fields_title
	ASM_LOAD_CFSTRING x2, _asm_cfstr_fields_gallery, x9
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
	ASM_LOAD_RECT x8, _asm_rect_fields_note
	ASM_LOAD_CFSTRING x2, _asm_cfstr_fields_note, x9
	bl	_asm_make_label
	str	x0, [sp, #24]
	ldr	x0, [sp]
	ldr	x2, [sp, #24]
	bl	"_objc_msgSend$addSubview:"

	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_search_field
	ASM_LOAD_CFSTRING x2, _asm_cfstr_search_placeholder, x9
	bl	_asm_make_search_field
	str	x0, [sp, #32]
	ldr	x0, [sp]
	ldr	x2, [sp, #32]
	bl	"_objc_msgSend$addSubview:"

	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_secure_field
	ASM_LOAD_CFSTRING x2, _asm_cfstr_secure_placeholder, x9
	bl	_asm_make_secure_field
	str	x0, [sp, #40]
	ldr	x0, [sp]
	ldr	x2, [sp, #40]
	bl	"_objc_msgSend$addSubview:"

	ASM_LOAD_RECT x8, _asm_rect_segmented
	bl	_asm_make_segmented_control
	str	x0, [sp, #48]
	ldr	x0, [sp]
	ldr	x2, [sp, #48]
	bl	"_objc_msgSend$addSubview:"

	ldp	x29, x30, [sp, #80]
	add	sp, sp, #96
	ret
