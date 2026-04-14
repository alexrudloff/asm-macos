; Window-shell builders shared across panes.
;
; This file owns the stable outer chrome of the app: main window, sidebar,
; heading area, and the original interaction demo.
.section __TEXT,__text,regular,pure_instructions

.globl _asm_create_main_window
.p2align 2
_asm_create_main_window:
	sub	sp, sp, #80
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64

	str	x0, [sp]                        ; self

	ASM_LOAD_CLASSREF x0, _asm_classref_NSWindow, x8
	bl	_objc_alloc
	ASM_LOAD_RECT x8, _asm_rect_window_frame
	mov	x2, #15
	mov	x3, #2
	mov	w4, #0
	bl	"_objc_msgSend$initWithContentRect:styleMask:backing:defer:"
	str	x0, [sp, #8]                    ; window

	ldr	x0, [sp]
	ldr	x2, [sp, #8]
	bl	"-[DemoController setWindow:]"

	ldr	x0, [sp, #8]
	ASM_LOAD_CFSTRING x2, _asm_cfstr_window_title, x8
	bl	"_objc_msgSend$setTitle:"

	ldr	x0, [sp, #8]
	bl	_objc_msgSend$center

	ldr	x0, [sp, #8]
	ASM_LOAD_SIZE x8, _asm_size_window_min
	bl	"_objc_msgSend$setMinSize:"

	ldr	x0, [sp, #8]
	bl	_objc_msgSend$contentView
	mov	x1, x0
	ldr	x0, [sp, #8]

	ldp	x29, x30, [sp, #64]
	add	sp, sp, #80
	ret

.globl _asm_build_sidebar_section
.p2align 2
_asm_build_sidebar_section:
	sub	sp, sp, #112
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96

	str	x0, [sp]                        ; self
	str	x1, [sp, #8]                    ; content

	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_sidebar_title
	ASM_LOAD_CFSTRING x2, _asm_cfstr_sidebar_title, x9
	bl	_asm_make_label
	str	x0, [sp, #16]

	ASM_LOAD_CLASSREF x0, _asm_classref_NSFont, x8
	ASM_LOAD_DOUBLE d0, _asm_size_sidebar_title_font, x9
	bl	"_objc_msgSend$boldSystemFontOfSize:"
	str	x0, [sp, #24]

	ldr	x0, [sp, #16]
	ldr	x2, [sp, #24]
	bl	"_objc_msgSend$setFont:"

	ldr	x0, [sp, #8]
	ldr	x2, [sp, #16]
	bl	"_objc_msgSend$addSubview:"

	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_sidebar_group
	ASM_LOAD_CFSTRING x2, _asm_cfstr_sidebar_group, x9
	bl	_asm_make_label
	str	x0, [sp, #16]
	ldr	x0, [sp, #8]
	ldr	x2, [sp, #16]
	bl	"_objc_msgSend$addSubview:"

	ldr	x0, [sp]
	ASM_LOAD_RECT x8, _asm_rect_sidebar_item_1
	ASM_LOAD_CFSTRING x2, _asm_cfstr_sidebar_item_1, x9
	adrp	x10, _asm_selref_echoPressed@PAGE
	ldr	x3, [x10, _asm_selref_echoPressed@PAGEOFF]
	bl	_asm_make_button
	str	x0, [sp, #32]
	ldr	x0, [sp, #32]
	mov	x2, #1001
	bl	"_objc_msgSend$setTag:"
	adrp	x9, _asm_sidebar_button_slot_1@PAGE
	ldr	x10, [sp, #32]
	str	x10, [x9, _asm_sidebar_button_slot_1@PAGEOFF]
	ldr	x0, [sp, #8]
	ldr	x2, [sp, #32]
	bl	"_objc_msgSend$addSubview:"

	ldr	x0, [sp]
	ASM_LOAD_RECT x8, _asm_rect_sidebar_item_2
	ASM_LOAD_CFSTRING x2, _asm_cfstr_sidebar_item_2, x9
	adrp	x10, _asm_selref_countPressed@PAGE
	ldr	x3, [x10, _asm_selref_countPressed@PAGEOFF]
	bl	_asm_make_button
	str	x0, [sp, #32]
	ldr	x0, [sp, #32]
	mov	x2, #1002
	bl	"_objc_msgSend$setTag:"
	adrp	x9, _asm_sidebar_button_slot_2@PAGE
	ldr	x10, [sp, #32]
	str	x10, [x9, _asm_sidebar_button_slot_2@PAGEOFF]
	ldr	x0, [sp, #8]
	ldr	x2, [sp, #32]
	bl	"_objc_msgSend$addSubview:"

	ldr	x0, [sp]
	ASM_LOAD_RECT x8, _asm_rect_sidebar_item_3
	ASM_LOAD_CFSTRING x2, _asm_cfstr_sidebar_item_3, x9
	adrp	x10, _asm_selref_resetPressed@PAGE
	ldr	x3, [x10, _asm_selref_resetPressed@PAGEOFF]
	bl	_asm_make_button
	str	x0, [sp, #32]
	ldr	x0, [sp, #32]
	mov	x2, #1003
	bl	"_objc_msgSend$setTag:"
	adrp	x9, _asm_sidebar_button_slot_3@PAGE
	ldr	x10, [sp, #32]
	str	x10, [x9, _asm_sidebar_button_slot_3@PAGEOFF]
	ldr	x0, [sp, #8]
	ldr	x2, [sp, #32]
	bl	"_objc_msgSend$addSubview:"

	ldr	x0, [sp]
	ASM_LOAD_RECT x8, _asm_rect_sidebar_item_4
	ASM_LOAD_CFSTRING x2, _asm_cfstr_sidebar_item_4, x9
	adrp	x10, _asm_selref_echoPressed@PAGE
	ldr	x3, [x10, _asm_selref_echoPressed@PAGEOFF]
	bl	_asm_make_button
	str	x0, [sp, #32]
	ldr	x0, [sp, #32]
	mov	x2, #1004
	bl	"_objc_msgSend$setTag:"
	adrp	x9, _asm_sidebar_button_slot_4@PAGE
	ldr	x10, [sp, #32]
	str	x10, [x9, _asm_sidebar_button_slot_4@PAGEOFF]
	ldr	x0, [sp, #8]
	ldr	x2, [sp, #32]
	bl	"_objc_msgSend$addSubview:"

	ldr	x0, [sp]
	ASM_LOAD_RECT x8, _asm_rect_sidebar_item_5
	ASM_LOAD_CFSTRING x2, _asm_cfstr_sidebar_item_5, x9
	adrp	x10, _asm_selref_countPressed@PAGE
	ldr	x3, [x10, _asm_selref_countPressed@PAGEOFF]
	bl	_asm_make_button
	str	x0, [sp, #32]
	ldr	x0, [sp, #32]
	mov	x2, #1005
	bl	"_objc_msgSend$setTag:"
	adrp	x9, _asm_sidebar_button_slot_5@PAGE
	ldr	x10, [sp, #32]
	str	x10, [x9, _asm_sidebar_button_slot_5@PAGEOFF]
	ldr	x0, [sp, #8]
	ldr	x2, [sp, #32]
	bl	"_objc_msgSend$addSubview:"

	; Reusing the existing action methods keeps the generated DemoController
	; metadata stable while still giving each sidebar row a unique tag.
	ldr	x0, [sp]
	ASM_LOAD_RECT x8, _asm_rect_sidebar_item_6
	ASM_LOAD_CFSTRING x2, _asm_cfstr_sidebar_item_6, x9
	adrp	x10, _asm_selref_resetPressed@PAGE
	ldr	x3, [x10, _asm_selref_resetPressed@PAGEOFF]
	bl	_asm_make_button
	str	x0, [sp, #32]
	ldr	x0, [sp, #32]
	mov	x2, #1006
	bl	"_objc_msgSend$setTag:"
	adrp	x9, _asm_sidebar_button_slot_6@PAGE
	ldr	x10, [sp, #32]
	str	x10, [x9, _asm_sidebar_button_slot_6@PAGEOFF]
	ldr	x0, [sp, #8]
	ldr	x2, [sp, #32]
	bl	"_objc_msgSend$addSubview:"

	ldr	x0, [sp]
	ASM_LOAD_RECT x8, _asm_rect_sidebar_item_7
	ASM_LOAD_CFSTRING x2, _asm_cfstr_sidebar_item_7, x9
	adrp	x10, _asm_selref_echoPressed@PAGE
	ldr	x3, [x10, _asm_selref_echoPressed@PAGEOFF]
	bl	_asm_make_button
	str	x0, [sp, #32]
	ldr	x0, [sp, #32]
	mov	x2, #1007
	bl	"_objc_msgSend$setTag:"
	adrp	x9, _asm_sidebar_button_slot_7@PAGE
	ldr	x10, [sp, #32]
	str	x10, [x9, _asm_sidebar_button_slot_7@PAGEOFF]
	ldr	x0, [sp, #8]
	ldr	x2, [sp, #32]
	bl	"_objc_msgSend$addSubview:"

	ldr	x0, [sp]
	ASM_LOAD_RECT x8, _asm_rect_sidebar_item_8
	ASM_LOAD_CFSTRING x2, _asm_cfstr_sidebar_item_8, x9
	adrp	x10, _asm_selref_countPressed@PAGE
	ldr	x3, [x10, _asm_selref_countPressed@PAGEOFF]
	bl	_asm_make_button
	str	x0, [sp, #32]
	ldr	x0, [sp, #32]
	mov	x2, #1008
	bl	"_objc_msgSend$setTag:"
	adrp	x9, _asm_sidebar_button_slot_8@PAGE
	ldr	x10, [sp, #32]
	str	x10, [x9, _asm_sidebar_button_slot_8@PAGEOFF]
	ldr	x0, [sp, #8]
	ldr	x2, [sp, #32]
	bl	"_objc_msgSend$addSubview:"

	ldr	x0, [sp]
	ASM_LOAD_RECT x8, _asm_rect_sidebar_item_9
	ASM_LOAD_CFSTRING x2, _asm_cfstr_sidebar_item_9, x9
	adrp	x10, _asm_selref_countPressed@PAGE
	ldr	x3, [x10, _asm_selref_countPressed@PAGEOFF]
	bl	_asm_make_button
	str	x0, [sp, #32]
	ldr	x0, [sp, #32]
	mov	x2, #1009
	bl	"_objc_msgSend$setTag:"
	adrp	x9, _asm_sidebar_button_slot_9@PAGE
	ldr	x10, [sp, #32]
	str	x10, [x9, _asm_sidebar_button_slot_9@PAGEOFF]
	ldr	x0, [sp, #8]
	ldr	x2, [sp, #32]
	bl	"_objc_msgSend$addSubview:"

	ldr	x0, [sp]
	ASM_LOAD_RECT x8, _asm_rect_sidebar_item_10
	ASM_LOAD_CFSTRING x2, _asm_cfstr_sidebar_item_10, x9
	adrp	x10, _asm_selref_echoPressed@PAGE
	ldr	x3, [x10, _asm_selref_echoPressed@PAGEOFF]
	bl	_asm_make_button
	str	x0, [sp, #32]
	ldr	x0, [sp, #32]
	mov	x2, #1010
	bl	"_objc_msgSend$setTag:"
	adrp	x9, _asm_sidebar_button_slot_10@PAGE
	ldr	x10, [sp, #32]
	str	x10, [x9, _asm_sidebar_button_slot_10@PAGEOFF]
	ldr	x0, [sp, #8]
	ldr	x2, [sp, #32]
	bl	"_objc_msgSend$addSubview:"

	ldr	x0, [sp]
	ASM_LOAD_RECT x8, _asm_rect_sidebar_item_11
	ASM_LOAD_CFSTRING x2, _asm_cfstr_sidebar_item_11, x9
	adrp	x10, _asm_selref_resetPressed@PAGE
	ldr	x3, [x10, _asm_selref_resetPressed@PAGEOFF]
	bl	_asm_make_button
	str	x0, [sp, #32]
	ldr	x0, [sp, #32]
	mov	x2, #1011
	bl	"_objc_msgSend$setTag:"
	adrp	x9, _asm_sidebar_button_slot_11@PAGE
	ldr	x10, [sp, #32]
	str	x10, [x9, _asm_sidebar_button_slot_11@PAGEOFF]
	ldr	x0, [sp, #8]
	ldr	x2, [sp, #32]
	bl	"_objc_msgSend$addSubview:"

	ldr	x0, [sp]
	ASM_LOAD_RECT x8, _asm_rect_sidebar_item_12
	ASM_LOAD_CFSTRING x2, _asm_cfstr_sidebar_item_12, x9
	adrp	x10, _asm_selref_echoPressed@PAGE
	ldr	x3, [x10, _asm_selref_echoPressed@PAGEOFF]
	bl	_asm_make_button
	str	x0, [sp, #32]
	ldr	x0, [sp, #32]
	mov	x2, #1012
	bl	"_objc_msgSend$setTag:"
	adrp	x9, _asm_sidebar_button_slot_12@PAGE
	ldr	x10, [sp, #32]
	str	x10, [x9, _asm_sidebar_button_slot_12@PAGEOFF]
	ldr	x0, [sp, #8]
	ldr	x2, [sp, #32]
	bl	"_objc_msgSend$addSubview:"

	ldr	x0, [sp]
	ASM_LOAD_RECT x8, _asm_rect_sidebar_item_13
	ASM_LOAD_CFSTRING x2, _asm_cfstr_sidebar_item_13, x9
	adrp	x10, _asm_selref_countPressed@PAGE
	ldr	x3, [x10, _asm_selref_countPressed@PAGEOFF]
	bl	_asm_make_button
	str	x0, [sp, #32]
	ldr	x0, [sp, #32]
	mov	x2, #1013
	bl	"_objc_msgSend$setTag:"
	adrp	x9, _asm_sidebar_button_slot_13@PAGE
	ldr	x10, [sp, #32]
	str	x10, [x9, _asm_sidebar_button_slot_13@PAGEOFF]
	ldr	x0, [sp, #8]
	ldr	x2, [sp, #32]
	bl	"_objc_msgSend$addSubview:"

	ldr	x0, [sp]
	ASM_LOAD_RECT x8, _asm_rect_sidebar_item_14
	ASM_LOAD_CFSTRING x2, _asm_cfstr_sidebar_item_14, x9
	adrp	x10, _asm_selref_resetPressed@PAGE
	ldr	x3, [x10, _asm_selref_resetPressed@PAGEOFF]
	bl	_asm_make_button
	str	x0, [sp, #32]
	ldr	x0, [sp, #32]
	mov	x2, #1014
	bl	"_objc_msgSend$setTag:"
	adrp	x9, _asm_sidebar_button_slot_14@PAGE
	ldr	x10, [sp, #32]
	str	x10, [x9, _asm_sidebar_button_slot_14@PAGEOFF]
	ldr	x0, [sp, #8]
	ldr	x2, [sp, #32]
	bl	"_objc_msgSend$addSubview:"

	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_sidebar_note
	ASM_LOAD_CFSTRING x2, _asm_cfstr_sidebar_note, x9
	bl	_asm_make_label
	str	x0, [sp, #16]
	ldr	x0, [sp, #8]
	ldr	x2, [sp, #16]
	bl	"_objc_msgSend$addSubview:"

	ldp	x29, x30, [sp, #96]
	add	sp, sp, #112
	ret

.globl _asm_build_header_section
.p2align 2
_asm_build_header_section:
	sub	sp, sp, #96
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80

	str	x0, [sp]                        ; content

	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_title_label
	ASM_LOAD_CFSTRING x2, _asm_cfstr_title_label, x9
	bl	_asm_make_label
	str	x0, [sp, #8]

	ASM_LOAD_CLASSREF x0, _asm_classref_NSFont, x8
	ASM_LOAD_DOUBLE d0, _asm_size_title_font, x9
	bl	"_objc_msgSend$boldSystemFontOfSize:"
	str	x0, [sp, #16]

	ldr	x0, [sp, #8]
	ldr	x2, [sp, #16]
	bl	"_objc_msgSend$setFont:"

	ldr	x0, [sp]
	ldr	x2, [sp, #8]
	bl	"_objc_msgSend$addSubview:"

	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_subtitle_label
	ASM_LOAD_CFSTRING x2, _asm_cfstr_subtitle, x9
	bl	_asm_make_label
	str	x0, [sp, #8]
	ldr	x0, [sp]
	ldr	x2, [sp, #8]
	bl	"_objc_msgSend$addSubview:"

	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_main_section
	ASM_LOAD_CFSTRING x2, _asm_cfstr_main_section, x9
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
	ASM_LOAD_RECT x8, _asm_rect_main_note
	ASM_LOAD_CFSTRING x2, _asm_cfstr_main_note, x9
	bl	_asm_make_label
	str	x0, [sp, #8]
	ldr	x0, [sp]
	ldr	x2, [sp, #8]
	bl	"_objc_msgSend$addSubview:"

	ldp	x29, x30, [sp, #80]
	add	sp, sp, #96
	ret

.globl _asm_build_interaction_section
.p2align 2
_asm_build_interaction_section:
	sub	sp, sp, #96
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80

	str	x0, [sp]                        ; self
	str	x1, [sp, #8]                    ; content

	ASM_LOAD_CLASSREF x0, _asm_classref_NSTextField, x8
	bl	_objc_alloc
	ASM_LOAD_RECT x8, _asm_rect_input_field
	bl	"_objc_msgSend$initWithFrame:"
	str	x0, [sp, #16]                   ; inputField

	ldr	x0, [sp, #16]
	ASM_LOAD_CFSTRING x2, _asm_cfstr_input_placeholder, x8
	bl	"_objc_msgSend$setPlaceholderString:"

	ldr	x0, [sp]
	ldr	x2, [sp, #16]
	bl	"-[DemoController setInputField:]"

	ldr	x0, [sp, #8]
	ldr	x2, [sp, #16]
	bl	"_objc_msgSend$addSubview:"

	ldr	x0, [sp]
	ASM_LOAD_RECT x8, _asm_rect_echo_button
	ASM_LOAD_CFSTRING x2, _asm_cfstr_echo_button, x9
	adrp	x10, _asm_selref_echoPressed@PAGE
	ldr	x3, [x10, _asm_selref_echoPressed@PAGEOFF]
	bl	_asm_make_button
	str	x0, [sp, #24]
	ldr	x0, [sp, #8]
	ldr	x2, [sp, #24]
	bl	"_objc_msgSend$addSubview:"

	ldr	x0, [sp]
	ASM_LOAD_RECT x8, _asm_rect_count_button
	ASM_LOAD_CFSTRING x2, _asm_cfstr_count_button, x9
	adrp	x10, _asm_selref_countPressed@PAGE
	ldr	x3, [x10, _asm_selref_countPressed@PAGEOFF]
	bl	_asm_make_button
	str	x0, [sp, #24]
	ldr	x0, [sp, #8]
	ldr	x2, [sp, #24]
	bl	"_objc_msgSend$addSubview:"

	ldr	x0, [sp]
	ASM_LOAD_RECT x8, _asm_rect_reset_button
	ASM_LOAD_CFSTRING x2, _asm_cfstr_reset_button, x9
	adrp	x10, _asm_selref_resetPressed@PAGE
	ldr	x3, [x10, _asm_selref_resetPressed@PAGEOFF]
	bl	_asm_make_button
	str	x0, [sp, #24]
	ldr	x0, [sp, #8]
	ldr	x2, [sp, #24]
	bl	"_objc_msgSend$addSubview:"

	ldr	x0, [sp, #16]
	ldp	x29, x30, [sp, #80]
	add	sp, sp, #96
	ret

.globl _asm_build_status_section
.p2align 2
_asm_build_status_section:
	sub	sp, sp, #96
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80

	str	x0, [sp]                        ; self
	str	x1, [sp, #8]                    ; content

	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_echo_label
	ASM_LOAD_CFSTRING x2, _asm_cfstr_echo_label, x9
	bl	_asm_make_label
	str	x0, [sp, #16]
	ldr	x0, [sp]
	ldr	x2, [sp, #16]
	bl	"-[DemoController setEchoLabel:]"
	ldr	x0, [sp, #8]
	ldr	x2, [sp, #16]
	bl	"_objc_msgSend$addSubview:"

	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_count_label
	ASM_LOAD_CFSTRING x2, _asm_cfstr_count_label, x9
	bl	_asm_make_label
	str	x0, [sp, #24]
	ldr	x0, [sp]
	ldr	x2, [sp, #24]
	bl	"-[DemoController setCountLabel:]"
	ldr	x0, [sp, #8]
	ldr	x2, [sp, #24]
	bl	"_objc_msgSend$addSubview:"

	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_hint_1
	ASM_LOAD_CFSTRING x2, _asm_cfstr_hint_1, x9
	bl	_asm_make_label
	str	x0, [sp, #32]
	ldr	x0, [sp, #8]
	ldr	x2, [sp, #32]
	bl	"_objc_msgSend$addSubview:"

	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_hint_2
	ASM_LOAD_CFSTRING x2, _asm_cfstr_hint_2, x9
	bl	_asm_make_label
	str	x0, [sp, #40]
	ldr	x0, [sp, #8]
	ldr	x2, [sp, #40]
	bl	"_objc_msgSend$addSubview:"

	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_footer
	ASM_LOAD_CFSTRING x2, _asm_cfstr_footer, x9
	bl	_asm_make_label
	str	x0, [sp, #48]
	ldr	x0, [sp, #8]
	ldr	x2, [sp, #48]
	bl	"_objc_msgSend$addSubview:"

	ldp	x29, x30, [sp, #80]
	add	sp, sp, #96
	ret
