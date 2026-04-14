; Dialog and panel helpers.
;
; The pane builder demonstrates how modal controls are wired into the UI, while
; the smaller helper entry points show the minimum code needed to present each
; AppKit surface from assembly.
.section __TEXT,__text,regular,pure_instructions

.globl _asm_show_demo_alert
.p2align 2
_asm_show_demo_alert:
	sub	sp, sp, #80
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64

	ASM_LOAD_CLASSREF x0, _asm_classref_NSAlert, x8
	bl	_objc_alloc_init
	str	x0, [sp, #8]

	ldr	x0, [sp, #8]
	ASM_LOAD_CFSTRING x2, _asm_cfstr_alert_title, x8
	bl	"_objc_msgSend$setMessageText:"

	ldr	x0, [sp, #8]
	ASM_LOAD_CFSTRING x2, _asm_cfstr_alert_info, x8
	bl	"_objc_msgSend$setInformativeText:"

	ldr	x0, [sp, #8]
	ASM_LOAD_CFSTRING x2, _asm_cfstr_ok_button, x8
	bl	"_objc_msgSend$addButtonWithTitle:"

	ldr	x0, [sp, #8]
	bl	_objc_msgSend$runModal

	ldr	x0, [sp, #8]
	bl	_objc_release

	ldp	x29, x30, [sp, #64]
	add	sp, sp, #80
	ret

.globl _asm_show_open_panel
.p2align 2
_asm_show_open_panel:
	sub	sp, sp, #80
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64

	ASM_LOAD_CLASSREF x0, _asm_classref_NSOpenPanel, x8
	bl	_objc_msgSend$openPanel
	str	x0, [sp, #8]

	ldr	x0, [sp, #8]
	mov	w2, #1
	bl	"_objc_msgSend$setCanChooseFiles:"

	ldr	x0, [sp, #8]
	mov	w2, #0
	bl	"_objc_msgSend$setCanChooseDirectories:"

	ldr	x0, [sp, #8]
	bl	_objc_msgSend$runModal

	ldp	x29, x30, [sp, #64]
	add	sp, sp, #80
	ret

.globl _asm_show_save_panel
.p2align 2
_asm_show_save_panel:
	sub	sp, sp, #80
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64

	ASM_LOAD_CLASSREF x0, _asm_classref_NSSavePanel, x8
	bl	_objc_msgSend$savePanel
	str	x0, [sp, #8]

	ldr	x0, [sp, #8]
	ASM_LOAD_CFSTRING x2, _asm_cfstr_save_filename, x8
	bl	"_objc_msgSend$setNameFieldStringValue:"

	ldr	x0, [sp, #8]
	bl	_objc_msgSend$runModal

	ldp	x29, x30, [sp, #64]
	add	sp, sp, #80
	ret

.globl _asm_build_dialogs_section
.p2align 2
_asm_build_dialogs_section:
	sub	sp, sp, #96
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80

	str	x0, [sp]                        ; self
	str	x1, [sp, #8]                    ; content

	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_dialogs_title
	ASM_LOAD_CFSTRING x2, _asm_cfstr_dialogs_title, x9
	bl	_asm_make_label
	str	x0, [sp, #16]

	ASM_LOAD_CLASSREF x0, _asm_classref_NSFont, x8
	ASM_LOAD_DOUBLE d0, _asm_size_section_font, x9
	bl	"_objc_msgSend$boldSystemFontOfSize:"
	str	x0, [sp, #24]

	ldr	x0, [sp, #16]
	ldr	x2, [sp, #24]
	bl	"_objc_msgSend$setFont:"

	ldr	x0, [sp, #8]
	ldr	x2, [sp, #16]
	bl	"_objc_msgSend$addSubview:"

	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_dialogs_note
	ASM_LOAD_CFSTRING x2, _asm_cfstr_dialogs_note, x9
	bl	_asm_make_label
	str	x0, [sp, #32]
	ldr	x0, [sp, #8]
	ldr	x2, [sp, #32]
	bl	"_objc_msgSend$addSubview:"

	ldr	x0, [sp]
	ASM_LOAD_RECT x8, _asm_rect_dialogs_alert_button
	ASM_LOAD_CFSTRING x2, _asm_cfstr_alert_button, x9
	adrp	x10, _asm_selref_echoPressed@PAGE
	ldr	x3, [x10, _asm_selref_echoPressed@PAGEOFF]
	bl	_asm_make_button
	str	x0, [sp, #40]
	ldr	x0, [sp, #40]
	mov	x2, #1101
	bl	"_objc_msgSend$setTag:"
	adrp	x9, _asm_dialog_button_slot_alert@PAGE
	ldr	x10, [sp, #40]
	str	x10, [x9, _asm_dialog_button_slot_alert@PAGEOFF]
	ldr	x0, [sp, #8]
	ldr	x2, [sp, #40]
	bl	"_objc_msgSend$addSubview:"

	ldr	x0, [sp]
	ASM_LOAD_RECT x8, _asm_rect_dialogs_open_button
	ASM_LOAD_CFSTRING x2, _asm_cfstr_open_button, x9
	adrp	x10, _asm_selref_countPressed@PAGE
	ldr	x3, [x10, _asm_selref_countPressed@PAGEOFF]
	bl	_asm_make_button
	str	x0, [sp, #48]
	ldr	x0, [sp, #48]
	mov	x2, #1102
	bl	"_objc_msgSend$setTag:"
	adrp	x9, _asm_dialog_button_slot_open@PAGE
	ldr	x10, [sp, #48]
	str	x10, [x9, _asm_dialog_button_slot_open@PAGEOFF]
	ldr	x0, [sp, #8]
	ldr	x2, [sp, #48]
	bl	"_objc_msgSend$addSubview:"

	ldr	x0, [sp]
	ASM_LOAD_RECT x8, _asm_rect_dialogs_save_button
	ASM_LOAD_CFSTRING x2, _asm_cfstr_save_button, x9
	adrp	x10, _asm_selref_resetPressed@PAGE
	ldr	x3, [x10, _asm_selref_resetPressed@PAGEOFF]
	bl	_asm_make_button
	str	x0, [sp, #56]
	ldr	x0, [sp, #56]
	mov	x2, #1103
	bl	"_objc_msgSend$setTag:"
	adrp	x9, _asm_dialog_button_slot_save@PAGE
	ldr	x10, [sp, #56]
	str	x10, [x9, _asm_dialog_button_slot_save@PAGEOFF]
	ldr	x0, [sp, #8]
	ldr	x2, [sp, #56]
	bl	"_objc_msgSend$addSubview:"

	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_dialogs_info_1
	ASM_LOAD_CFSTRING x2, _asm_cfstr_dialogs_info_1, x9
	bl	_asm_make_label
	str	x0, [sp, #64]
	ldr	x0, [sp, #8]
	ldr	x2, [sp, #64]
	bl	"_objc_msgSend$addSubview:"

	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_dialogs_info_2
	ASM_LOAD_CFSTRING x2, _asm_cfstr_dialogs_info_2, x9
	bl	_asm_make_label
	str	x0, [sp, #72]
	ldr	x0, [sp, #8]
	ldr	x2, [sp, #72]
	bl	"_objc_msgSend$addSubview:"

	ldp	x29, x30, [sp, #80]
	add	sp, sp, #96
	ret
