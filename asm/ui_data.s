; Data and container-oriented AppKit builders.
;
; This module demonstrates a second style of pane composition:
; 1. Create a container (`NSBox`).
; 2. Ask the container for its own content view.
; 3. Build subviews using box-local coordinates instead of window coordinates.

.section __TEXT,__text,regular,pure_instructions

.globl _asm_make_box
.p2align 2
_asm_make_box:
	sub	sp, sp, #96
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80

	str	x2, [sp, #8]                    ; title
	str	d0, [sp, #16]
	str	d1, [sp, #24]
	str	d2, [sp, #32]
	str	d3, [sp, #40]

	ASM_LOAD_CLASSREF x0, _asm_classref_NSBox, x8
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
	ldp	x29, x30, [sp, #80]
	add	sp, sp, #96
	b	_objc_autoreleaseReturnValue

.globl _asm_make_text_view
.p2align 2
_asm_make_text_view:
	sub	sp, sp, #96
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80

	str	x2, [sp, #8]                    ; text body
	str	d0, [sp, #16]
	str	d1, [sp, #24]
	str	d2, [sp, #32]
	str	d3, [sp, #40]

	ASM_LOAD_CLASSREF x0, _asm_classref_NSTextView, x8
	bl	_objc_alloc

	ldr	d0, [sp, #16]
	ldr	d1, [sp, #24]
	ldr	d2, [sp, #32]
	ldr	d3, [sp, #40]
	bl	"_objc_msgSend$initWithFrame:"
	str	x0, [sp]

	; The reference pane uses the text view as documentation, not as an editor.
	ldr	x0, [sp]
	mov	w2, #0
	bl	"_objc_msgSend$setEditable:"

	ldr	x0, [sp]
	mov	w2, #1
	bl	"_objc_msgSend$setSelectable:"

	ldr	x0, [sp]
	mov	w2, #1
	bl	"_objc_msgSend$setVerticallyResizable:"

	ldr	x0, [sp]
	mov	w2, #0
	bl	"_objc_msgSend$setHorizontallyResizable:"

	ldr	x0, [sp]
	ldr	x2, [sp, #8]
	bl	"_objc_msgSend$setString:"

	ldr	x0, [sp]
	ldp	x29, x30, [sp, #80]
	add	sp, sp, #96
	b	_objc_autoreleaseReturnValue

.globl _asm_make_scroll_view_with_text
.p2align 2
_asm_make_scroll_view_with_text:
	sub	sp, sp, #128
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112

	str	x2, [sp, #8]                    ; body string
	str	d0, [sp, #16]
	str	d1, [sp, #24]
	str	d2, [sp, #32]
	str	d3, [sp, #40]

	ASM_LOAD_CLASSREF x0, _asm_classref_NSScrollView, x8
	bl	_objc_alloc

	ldr	d0, [sp, #16]
	ldr	d1, [sp, #24]
	ldr	d2, [sp, #32]
	ldr	d3, [sp, #40]
	bl	"_objc_msgSend$initWithFrame:"
	str	x0, [sp, #48]                   ; scroll view

	ldr	x0, [sp, #48]
	mov	w2, #1
	bl	"_objc_msgSend$setHasVerticalScroller:"

	ldr	x0, [sp, #48]
	mov	w2, #0
	bl	"_objc_msgSend$setHasHorizontalScroller:"

	ldr	x0, [sp, #48]
	mov	x2, #2
	bl	"_objc_msgSend$setBorderType:"

	ASM_LOAD_RECT x8, _asm_rect_data_text_view
	ldr	x2, [sp, #8]
	bl	_asm_make_text_view
	str	x0, [sp, #56]                   ; text view

	ldr	x0, [sp, #48]
	ldr	x2, [sp, #56]
	bl	"_objc_msgSend$setDocumentView:"

	ldr	x0, [sp, #48]
	ldp	x29, x30, [sp, #112]
	add	sp, sp, #128
	b	_objc_autoreleaseReturnValue

.globl _asm_make_stepper
.p2align 2
_asm_make_stepper:
	sub	sp, sp, #80
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64

	str	d0, [sp, #8]
	str	d1, [sp, #16]
	str	d2, [sp, #24]
	str	d3, [sp, #32]

	ASM_LOAD_CLASSREF x0, _asm_classref_NSStepper, x8
	bl	_objc_alloc

	ldr	d0, [sp, #8]
	ldr	d1, [sp, #16]
	ldr	d2, [sp, #24]
	ldr	d3, [sp, #32]
	bl	"_objc_msgSend$initWithFrame:"
	str	x0, [sp]

	ldr	x0, [sp]
	fmov	d0, #0.0
	bl	"_objc_msgSend$setMinValue:"

	ldr	x0, [sp]
	ASM_LOAD_DOUBLE d0, _asm_value_stepper_max, x8
	bl	"_objc_msgSend$setMaxValue:"

	ldr	x0, [sp]
	fmov	d0, #1.0
	bl	"_objc_msgSend$setIncrement:"

	ldr	x0, [sp]
	mov	x2, #4
	bl	"_objc_msgSend$setIntegerValue:"

	ldr	x0, [sp]
	mov	w2, #1
	bl	"_objc_msgSend$setValueWraps:"

	ldr	x0, [sp]
	ldp	x29, x30, [sp, #64]
	add	sp, sp, #80
	b	_objc_autoreleaseReturnValue

.globl _asm_make_spinner
.p2align 2
_asm_make_spinner:
	sub	sp, sp, #80
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64

	str	d0, [sp, #8]
	str	d1, [sp, #16]
	str	d2, [sp, #24]
	str	d3, [sp, #32]

	ASM_LOAD_CLASSREF x0, _asm_classref_NSProgressIndicator, x8
	bl	_objc_alloc

	ldr	d0, [sp, #8]
	ldr	d1, [sp, #16]
	ldr	d2, [sp, #24]
	ldr	d3, [sp, #32]
	bl	"_objc_msgSend$initWithFrame:"
	str	x0, [sp]

	ldr	x0, [sp]
	mov	x2, #1
	bl	"_objc_msgSend$setStyle:"

	ldr	x0, [sp]
	mov	w2, #1
	bl	"_objc_msgSend$setIndeterminate:"

	ldr	x0, [sp]
	mov	x2, #0
	bl	"_objc_msgSend$startAnimation:"

	ldr	x0, [sp]
	ldp	x29, x30, [sp, #64]
	add	sp, sp, #80
	b	_objc_autoreleaseReturnValue

.globl _asm_build_data_section
.p2align 2
_asm_build_data_section:
	sub	sp, sp, #144
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128

	str	x0, [sp]                        ; content

	; Section heading and one-line summary match the pattern used by the other
	; gallery panes, so agents can copy a consistent structure.
	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_data_title
	ASM_LOAD_CFSTRING x2, _asm_cfstr_data_title, x9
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
	ASM_LOAD_RECT x8, _asm_rect_data_note
	ASM_LOAD_CFSTRING x2, _asm_cfstr_data_note, x9
	bl	_asm_make_label
	str	x0, [sp, #24]
	ldr	x0, [sp]
	ldr	x2, [sp, #24]
	bl	"_objc_msgSend$addSubview:"

	; First box: a nested container that owns a scroll view and read-only text.
	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_data_scroll_box
	ASM_LOAD_CFSTRING x2, _asm_cfstr_data_scroll_box_title, x9
	bl	_asm_make_box
	str	x0, [sp, #32]
	ldr	x0, [sp]
	ldr	x2, [sp, #32]
	bl	"_objc_msgSend$addSubview:"

	ldr	x0, [sp, #32]
	bl	_objc_msgSend$contentView
	str	x0, [sp, #40]                   ; scroll box content view

	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_data_scroll_intro
	ASM_LOAD_CFSTRING x2, _asm_cfstr_data_scroll_intro, x9
	bl	_asm_make_label
	str	x0, [sp, #48]
	ldr	x0, [sp, #40]
	ldr	x2, [sp, #48]
	bl	"_objc_msgSend$addSubview:"

	ASM_LOAD_RECT x8, _asm_rect_data_scroll_view
	ASM_LOAD_CFSTRING x2, _asm_cfstr_data_text_body, x9
	bl	_asm_make_scroll_view_with_text
	str	x0, [sp, #56]
	ldr	x0, [sp, #40]
	ldr	x2, [sp, #56]
	bl	"_objc_msgSend$addSubview:"

	; Second box: compact utility controls that do not need a full-size pane.
	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_data_controls_box
	ASM_LOAD_CFSTRING x2, _asm_cfstr_data_controls_box_title, x9
	bl	_asm_make_box
	str	x0, [sp, #64]
	ldr	x0, [sp]
	ldr	x2, [sp, #64]
	bl	"_objc_msgSend$addSubview:"

	ldr	x0, [sp, #64]
	bl	_objc_msgSend$contentView
	str	x0, [sp, #72]                   ; controls box content view

	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_data_controls_note
	ASM_LOAD_CFSTRING x2, _asm_cfstr_data_controls_note, x9
	bl	_asm_make_label
	str	x0, [sp, #80]
	ldr	x0, [sp, #72]
	ldr	x2, [sp, #80]
	bl	"_objc_msgSend$addSubview:"

	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_data_stepper_label
	ASM_LOAD_CFSTRING x2, _asm_cfstr_data_stepper_label, x9
	bl	_asm_make_label
	str	x0, [sp, #88]
	ldr	x0, [sp, #72]
	ldr	x2, [sp, #88]
	bl	"_objc_msgSend$addSubview:"

	ASM_LOAD_RECT x8, _asm_rect_data_stepper
	bl	_asm_make_stepper
	str	x0, [sp, #96]
	ldr	x0, [sp, #72]
	ldr	x2, [sp, #96]
	bl	"_objc_msgSend$addSubview:"

	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_data_spinner_label
	ASM_LOAD_CFSTRING x2, _asm_cfstr_data_spinner_label, x9
	bl	_asm_make_label
	str	x0, [sp, #104]
	ldr	x0, [sp, #72]
	ldr	x2, [sp, #104]
	bl	"_objc_msgSend$addSubview:"

	ASM_LOAD_RECT x8, _asm_rect_data_spinner
	bl	_asm_make_spinner
	str	x0, [sp, #112]
	ldr	x0, [sp, #72]
	ldr	x2, [sp, #112]
	bl	"_objc_msgSend$addSubview:"

	ldp	x29, x30, [sp, #128]
	add	sp, sp, #144
	ret
