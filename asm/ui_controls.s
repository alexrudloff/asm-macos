; Static control-gallery builders.
;
; Unlike the interactive demo pane, this module is mostly about breadth:
; checkboxes, sliders, progress indicators, popup buttons, radio buttons, and
; level indicators that agents can copy as starter snippets.
.section __TEXT,__text,regular,pure_instructions

.globl _asm_make_checkbox
.p2align 2
_asm_make_checkbox:
	sub	sp, sp, #96
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80

	str	x2, [sp, #8]
	str	d0, [sp, #16]
	str	d1, [sp, #24]
	str	d2, [sp, #32]
	str	d3, [sp, #40]

	ASM_LOAD_CLASSREF x0, _asm_classref_NSButton, x8
	bl	_objc_alloc

	ldr	d0, [sp, #16]
	ldr	d1, [sp, #24]
	ldr	d2, [sp, #32]
	ldr	d3, [sp, #40]
	bl	"_objc_msgSend$initWithFrame:"
	str	x0, [sp]

	ldr	x0, [sp]
	ldr	x2, [sp, #8]
	bl	"_objc_msgSend$setTitle:"

	ldr	x0, [sp]
	mov	x2, #3
	bl	"_objc_msgSend$setButtonType:"

	ldr	x0, [sp]
	mov	x2, #1
	bl	"_objc_msgSend$setState:"

	ldr	x0, [sp]
	ldp	x29, x30, [sp, #80]
	add	sp, sp, #96
	b	_objc_autoreleaseReturnValue

.globl _asm_make_radio_button
.p2align 2
_asm_make_radio_button:
	sub	sp, sp, #96
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80

	str	x2, [sp, #8]                    ; title
	str	x3, [sp, #16]                   ; initial state
	str	d0, [sp, #24]
	str	d1, [sp, #32]
	str	d2, [sp, #40]
	str	d3, [sp, #48]

	ASM_LOAD_CLASSREF x0, _asm_classref_NSButton, x8
	bl	_objc_alloc

	ldr	d0, [sp, #24]
	ldr	d1, [sp, #32]
	ldr	d2, [sp, #40]
	ldr	d3, [sp, #48]
	bl	"_objc_msgSend$initWithFrame:"
	str	x0, [sp]

	ldr	x0, [sp]
	ldr	x2, [sp, #8]
	bl	"_objc_msgSend$setTitle:"

	; NSButtonTypeRadio gives AppKit the standard mutually-exclusive radio look.
	ldr	x0, [sp]
	mov	x2, #4
	bl	"_objc_msgSend$setButtonType:"

	ldr	x0, [sp]
	ldr	x2, [sp, #16]
	bl	"_objc_msgSend$setState:"

	ldr	x0, [sp]
	ldp	x29, x30, [sp, #80]
	add	sp, sp, #96
	b	_objc_autoreleaseReturnValue

.globl _asm_make_slider
.p2align 2
_asm_make_slider:
	sub	sp, sp, #96
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80

	str	d4, [sp, #8]
	str	d0, [sp, #16]
	str	d1, [sp, #24]
	str	d2, [sp, #32]
	str	d3, [sp, #40]

	ASM_LOAD_CLASSREF x0, _asm_classref_NSSlider, x8
	bl	_objc_alloc

	ldr	d0, [sp, #16]
	ldr	d1, [sp, #24]
	ldr	d2, [sp, #32]
	ldr	d3, [sp, #40]
	bl	"_objc_msgSend$initWithFrame:"
	str	x0, [sp]

	ldr	x0, [sp]
	ldr	d0, [sp, #8]
	bl	"_objc_msgSend$setDoubleValue:"

	ldr	x0, [sp]
	ldp	x29, x30, [sp, #80]
	add	sp, sp, #96
	b	_objc_autoreleaseReturnValue

.globl _asm_make_progress_indicator
.p2align 2
_asm_make_progress_indicator:
	sub	sp, sp, #96
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80

	str	d4, [sp, #8]
	str	d0, [sp, #16]
	str	d1, [sp, #24]
	str	d2, [sp, #32]
	str	d3, [sp, #40]

	ASM_LOAD_CLASSREF x0, _asm_classref_NSProgressIndicator, x8
	bl	_objc_alloc

	ldr	d0, [sp, #16]
	ldr	d1, [sp, #24]
	ldr	d2, [sp, #32]
	ldr	d3, [sp, #40]
	bl	"_objc_msgSend$initWithFrame:"
	str	x0, [sp]

	ldr	x0, [sp]
	mov	x2, #0
	bl	"_objc_msgSend$setStyle:"

	ldr	x0, [sp]
	mov	w2, #0
	bl	"_objc_msgSend$setIndeterminate:"

	ldr	x0, [sp]
	ldr	d0, [sp, #8]
	bl	"_objc_msgSend$setDoubleValue:"

	ldr	x0, [sp]
	ldp	x29, x30, [sp, #80]
	add	sp, sp, #96
	b	_objc_autoreleaseReturnValue

.globl _asm_make_level_indicator
.p2align 2
_asm_make_level_indicator:
	sub	sp, sp, #96
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80

	str	d0, [sp, #8]
	str	d1, [sp, #16]
	str	d2, [sp, #24]
	str	d3, [sp, #32]

	ASM_LOAD_CLASSREF x0, _asm_classref_NSLevelIndicator, x8
	bl	_objc_alloc

	ldr	d0, [sp, #8]
	ldr	d1, [sp, #16]
	ldr	d2, [sp, #24]
	ldr	d3, [sp, #32]
	bl	"_objc_msgSend$initWithFrame:"
	str	x0, [sp]

	; These scalar calls make the example readable in the UI without requiring
	; extra delegate or binding setup.
	ldr	x0, [sp]
	fmov	d0, #0.0
	bl	"_objc_msgSend$setMinValue:"

	ldr	x0, [sp]
	ASM_LOAD_DOUBLE d0, _asm_value_level_max, x8
	bl	"_objc_msgSend$setMaxValue:"

	ldr	x0, [sp]
	ASM_LOAD_DOUBLE d0, _asm_value_level_current, x8
	bl	"_objc_msgSend$setDoubleValue:"

	ldr	x0, [sp]
	ldp	x29, x30, [sp, #80]
	add	sp, sp, #96
	b	_objc_autoreleaseReturnValue

.globl _asm_make_popup
.p2align 2
_asm_make_popup:
	sub	sp, sp, #80
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64

	str	d0, [sp, #8]
	str	d1, [sp, #16]
	str	d2, [sp, #24]
	str	d3, [sp, #32]

	ASM_LOAD_CLASSREF x0, _asm_classref_NSPopUpButton, x8
	bl	_objc_alloc

	ldr	d0, [sp, #8]
	ldr	d1, [sp, #16]
	ldr	d2, [sp, #24]
	ldr	d3, [sp, #32]
	mov	w2, #0
	bl	"_objc_msgSend$initWithFrame:pullsDown:"
	str	x0, [sp]

	ldr	x0, [sp]
	ASM_LOAD_CFSTRING x2, _asm_cfstr_popup_overview, x8
	bl	"_objc_msgSend$addItemWithTitle:"

	ldr	x0, [sp]
	ASM_LOAD_CFSTRING x2, _asm_cfstr_popup_controls, x8
	bl	"_objc_msgSend$addItemWithTitle:"

	ldr	x0, [sp]
	ASM_LOAD_CFSTRING x2, _asm_cfstr_popup_dialogs, x8
	bl	"_objc_msgSend$addItemWithTitle:"

	ldr	x0, [sp]
	ldp	x29, x30, [sp, #64]
	add	sp, sp, #80
	b	_objc_autoreleaseReturnValue

.globl _asm_build_controls_gallery_section
.p2align 2
_asm_build_controls_gallery_section:
	sub	sp, sp, #96
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80

	str	x0, [sp]                        ; content

	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_controls_title
	ASM_LOAD_CFSTRING x2, _asm_cfstr_controls_gallery, x9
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
	ASM_LOAD_RECT x8, _asm_rect_controls_note
	ASM_LOAD_CFSTRING x2, _asm_cfstr_controls_note, x9
	bl	_asm_make_label
	str	x0, [sp, #8]
	ldr	x0, [sp]
	ldr	x2, [sp, #8]
	bl	"_objc_msgSend$addSubview:"

	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_checkbox
	ASM_LOAD_CFSTRING x2, _asm_cfstr_checkbox_title, x9
	bl	_asm_make_checkbox
	str	x0, [sp, #24]
	ldr	x0, [sp]
	ldr	x2, [sp, #24]
	bl	"_objc_msgSend$addSubview:"

	ASM_LOAD_RECT x8, _asm_rect_slider
	ASM_LOAD_DOUBLE d4, _asm_value_slider_default, x9
	bl	_asm_make_slider
	str	x0, [sp, #32]
	ldr	x0, [sp]
	ldr	x2, [sp, #32]
	bl	"_objc_msgSend$addSubview:"

	ASM_LOAD_RECT x8, _asm_rect_progress
	ASM_LOAD_DOUBLE d4, _asm_value_progress_default, x9
	bl	_asm_make_progress_indicator
	str	x0, [sp, #40]
	ldr	x0, [sp]
	ldr	x2, [sp, #40]
	bl	"_objc_msgSend$addSubview:"

	ASM_LOAD_RECT x8, _asm_rect_popup
	bl	_asm_make_popup
	str	x0, [sp, #48]
	ldr	x0, [sp]
	ldr	x2, [sp, #48]
	bl	"_objc_msgSend$addSubview:"

	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_radio_primary
	ASM_LOAD_CFSTRING x2, _asm_cfstr_radio_primary, x9
	mov	x3, #1
	bl	_asm_make_radio_button
	str	x0, [sp, #56]
	ldr	x0, [sp]
	ldr	x2, [sp, #56]
	bl	"_objc_msgSend$addSubview:"

	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_radio_secondary
	ASM_LOAD_CFSTRING x2, _asm_cfstr_radio_secondary, x9
	mov	x3, #0
	bl	_asm_make_radio_button
	str	x0, [sp, #64]
	ldr	x0, [sp]
	ldr	x2, [sp, #64]
	bl	"_objc_msgSend$addSubview:"

	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_level_label
	ASM_LOAD_CFSTRING x2, _asm_cfstr_level_label, x9
	bl	_asm_make_label
	str	x0, [sp, #72]
	ldr	x0, [sp]
	ldr	x2, [sp, #72]
	bl	"_objc_msgSend$addSubview:"

	ASM_LOAD_RECT x8, _asm_rect_level_indicator
	bl	_asm_make_level_indicator
	str	x0, [sp, #80]
	ldr	x0, [sp]
	ldr	x2, [sp, #80]
	bl	"_objc_msgSend$addSubview:"

	ldp	x29, x30, [sp, #80]
	add	sp, sp, #96
	ret
