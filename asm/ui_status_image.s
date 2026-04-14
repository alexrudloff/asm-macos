; Image and menu-bar-status-item reference pane.
;
; This module demonstrates two AppKit patterns that are common in desktop apps:
; 1. rendering an icon inside `NSImageView`
; 2. installing a persistent `NSStatusItem` in the macOS menu bar
;
; The status-item example intentionally stays conservative. It creates a short
; title button plus a tiny menu with a quit command, which is enough for agents
; to copy the lifecycle and ownership pattern safely.

.section __TEXT,__cstring,cstring_literals
_asm_status_cstr_class_NSImageView:
	.asciz "NSImageView"

_asm_status_cstr_class_NSWorkspace:
	.asciz "NSWorkspace"

_asm_status_cstr_class_NSStatusBar:
	.asciz "NSStatusBar"

_asm_status_cstr_class_NSMenu:
	.asciz "NSMenu"

_asm_status_cstr_class_NSMenuItem:
	.asciz "NSMenuItem"

_asm_status_cstr_sel_installStatusItemExample:
	.asciz "installStatusItemExample:"

_asm_status_cstr_type_action:
	.asciz "v@:@"

_asm_status_cstr_file_type_app:
	.asciz "app"

_asm_status_cstr_title:
	.asciz "Status & Images"

_asm_status_cstr_note:
	.asciz "Use NSImageView for icon presentation and NSStatusItem for menu-bar extras that outlive the main window."

_asm_status_cstr_image_note:
	.asciz "The image below comes from NSWorkspace iconForFileType:, which is a practical way to get Finder-style icons."

_asm_status_cstr_button:
	.asciz "Install Status Item"

_asm_status_cstr_status_idle:
	.asciz "No status item installed yet."

_asm_status_cstr_status_live:
	.asciz "Installed a live NSStatusItem with a small menu and quit command."

_asm_status_cstr_status_exists:
	.asciz "Status item already exists in the menu bar."

_asm_status_cstr_status_title:
	.asciz "ASM"

.section __TEXT,__const
.p2align 3
_asm_rect_status_title:
	.double 280.0, 350.0, 220.0, 22.0

.p2align 3
_asm_rect_status_note:
	.double 280.0, 320.0, 620.0, 30.0

.p2align 3
_asm_rect_status_image_note:
	.double 280.0, 278.0, 620.0, 24.0

.p2align 3
_asm_rect_status_image_view:
	.double 320.0, 108.0, 160.0, 140.0

.p2align 3
_asm_rect_status_button:
	.double 580.0, 210.0, 170.0, 36.0

.p2align 3
_asm_rect_status_label:
	.double 580.0, 168.0, 320.0, 22.0

.p2align 3
_asm_size_status_title_font:
	.double 18.0

.p2align 3
_asm_size_status_note_font:
	.double 13.0

.p2align 3
_asm_value_status_item_length:
	.double -1.0

.section __DATA,__data
.p2align 3
.globl _asm_status_item_slot
_asm_status_item_slot:
	.quad 0

.p2align 3
.globl _asm_status_label_slot
_asm_status_label_slot:
	.quad 0

.section __TEXT,__text,regular,pure_instructions

.globl _asm_register_status_controller_methods
.p2align 2
_asm_register_status_controller_methods:
	sub	sp, sp, #80
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64

	ASM_LOAD_CLASSREF x0, _asm_classref_DemoController, x8
	str	x0, [sp, #8]

	adrp	x0, _asm_status_cstr_sel_installStatusItemExample@PAGE
	add	x0, x0, _asm_status_cstr_sel_installStatusItemExample@PAGEOFF
	bl	_sel_registerName
	str	x0, [sp, #16]

	ldr	x0, [sp, #8]
	ldr	x1, [sp, #16]
	adrp	x2, _asm_status_install_item_imp@PAGE
	add	x2, x2, _asm_status_install_item_imp@PAGEOFF
	adrp	x3, _asm_status_cstr_type_action@PAGE
	add	x3, x3, _asm_status_cstr_type_action@PAGEOFF
	bl	_class_addMethod

	ldp	x29, x30, [sp, #64]
	add	sp, sp, #80
	ret

.globl _asm_make_status_image_view
.p2align 2
_asm_make_status_image_view:
	sub	sp, sp, #144
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128

	str	d0, [sp, #8]
	str	d1, [sp, #16]
	str	d2, [sp, #24]
	str	d3, [sp, #32]

	adrp	x0, _asm_status_cstr_class_NSImageView@PAGE
	add	x0, x0, _asm_status_cstr_class_NSImageView@PAGEOFF
	bl	_objc_getClass
	bl	_objc_alloc
	ldr	d0, [sp, #8]
	ldr	d1, [sp, #16]
	ldr	d2, [sp, #24]
	ldr	d3, [sp, #32]
	bl	"_objc_msgSend$initWithFrame:"
	str	x0, [sp, #40]

	adrp	x0, _asm_status_cstr_class_NSWorkspace@PAGE
	add	x0, x0, _asm_status_cstr_class_NSWorkspace@PAGEOFF
	bl	_objc_getClass
	bl	"_objc_msgSend$sharedWorkspace"
	str	x0, [sp, #48]

	adrp	x0, _asm_status_cstr_file_type_app@PAGE
	add	x0, x0, _asm_status_cstr_file_type_app@PAGEOFF
	bl	_asm_make_nsstring_from_utf8
	str	x0, [sp, #56]

	ldr	x0, [sp, #48]
	ldr	x2, [sp, #56]
	bl	"_objc_msgSend$iconForFileType:"
	str	x0, [sp, #64]

	ldr	x0, [sp, #40]
	ldr	x2, [sp, #64]
	bl	"_objc_msgSend$setImage:"

	ldr	x0, [sp, #40]
	mov	x2, #2
	bl	"_objc_msgSend$setImageScaling:"

	ldr	x0, [sp, #40]
	ldp	x29, x30, [sp, #128]
	add	sp, sp, #144
	b	_objc_autoreleaseReturnValue

.globl _asm_status_set_status_label_utf8
.p2align 2
_asm_status_set_status_label_utf8:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48

	str	x0, [sp, #8]
	adrp	x8, _asm_status_label_slot@PAGE
	ldr	x9, [x8, _asm_status_label_slot@PAGEOFF]
	cbz	x9, Lstatus_label_done

	ldr	x0, [sp, #8]
	bl	_asm_make_nsstring_from_utf8
	str	x0, [sp, #16]
	adrp	x8, _asm_status_label_slot@PAGE
	ldr	x0, [x8, _asm_status_label_slot@PAGEOFF]
	ldr	x2, [sp, #16]
	bl	"_objc_msgSend$setStringValue:"

Lstatus_label_done:
	ldp	x29, x30, [sp, #48]
	add	sp, sp, #64
	ret

.globl _asm_status_install_item_imp
.p2align 2
_asm_status_install_item_imp:
	sub	sp, sp, #192
	stp	x29, x30, [sp, #176]
	add	x29, sp, #176

	adrp	x8, _asm_status_item_slot@PAGE
	ldr	x9, [x8, _asm_status_item_slot@PAGEOFF]
	cbz	x9, Lstatus_install_new

	adrp	x0, _asm_status_cstr_status_exists@PAGE
	add	x0, x0, _asm_status_cstr_status_exists@PAGEOFF
	bl	_asm_status_set_status_label_utf8
	b	Lstatus_install_done

Lstatus_install_new:
	adrp	x0, _asm_status_cstr_class_NSStatusBar@PAGE
	add	x0, x0, _asm_status_cstr_class_NSStatusBar@PAGEOFF
	bl	_objc_getClass
	bl	"_objc_msgSend$systemStatusBar"
	str	x0, [sp, #8]

	ldr	x0, [sp, #8]
	ASM_LOAD_DOUBLE d0, _asm_value_status_item_length, x8
	bl	"_objc_msgSend$statusItemWithLength:"
	str	x0, [sp, #16]
	adrp	x8, _asm_status_item_slot@PAGE
	str	x0, [x8, _asm_status_item_slot@PAGEOFF]

	ldr	x0, [sp, #16]
	bl	_objc_msgSend$button
	str	x0, [sp, #24]

	adrp	x0, _asm_status_cstr_status_title@PAGE
	add	x0, x0, _asm_status_cstr_status_title@PAGEOFF
	bl	_asm_make_nsstring_from_utf8
	str	x0, [sp, #32]

	ldr	x0, [sp, #24]
	ldr	x2, [sp, #32]
	bl	"_objc_msgSend$setTitle:"

	adrp	x0, _asm_status_cstr_class_NSMenu@PAGE
	add	x0, x0, _asm_status_cstr_class_NSMenu@PAGEOFF
	bl	_objc_getClass
	bl	_objc_alloc
	ASM_LOAD_CFSTRING x2, _asm_cfstr_empty, x8
	bl	"_objc_msgSend$initWithTitle:"
	str	x0, [sp, #40]

	bl	_asm_application_load_cached
	str	x0, [sp, #48]

	ldr	x0, [sp, #48]
	ASM_LOAD_CFSTRING x2, _asm_cfstr_quit_demo, x8
	adrp	x8, _asm_selref_terminate@PAGE
	ldr	x3, [x8, _asm_selref_terminate@PAGEOFF]
	ASM_LOAD_CFSTRING x4, _asm_cfstr_empty, x8
	mov	x5, #1401
	bl	_asm_make_menu_item
	str	x0, [sp, #56]

	ldr	x0, [sp, #40]
	ldr	x2, [sp, #56]
	bl	"_objc_msgSend$addItem:"

	ldr	x0, [sp, #16]
	ldr	x2, [sp, #40]
	bl	"_objc_msgSend$setMenu:"

	adrp	x0, _asm_status_cstr_status_live@PAGE
	add	x0, x0, _asm_status_cstr_status_live@PAGEOFF
	bl	_asm_status_set_status_label_utf8

Lstatus_install_done:
	ldp	x29, x30, [sp, #176]
	add	sp, sp, #192
	ret

.globl _asm_build_status_image_section
.p2align 2
_asm_build_status_image_section:
	sub	sp, sp, #160
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144

	str	x0, [sp, #8]                    ; self
	str	x1, [sp, #16]                   ; sectionView

	bl	_asm_register_status_controller_methods

	adrp	x0, _asm_status_cstr_title@PAGE
	add	x0, x0, _asm_status_cstr_title@PAGEOFF
	bl	_asm_make_nsstring_from_utf8
	mov	x2, x0
	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_status_title
	bl	_asm_make_label
	str	x0, [sp, #24]
	ASM_LOAD_CLASSREF x0, _asm_classref_NSFont, x8
	ASM_LOAD_DOUBLE d0, _asm_size_status_title_font, x9
	bl	"_objc_msgSend$boldSystemFontOfSize:"
	str	x0, [sp, #32]
	ldr	x0, [sp, #24]
	ldr	x2, [sp, #32]
	bl	"_objc_msgSend$setFont:"
	ldr	x0, [sp, #16]
	ldr	x2, [sp, #24]
	bl	"_objc_msgSend$addSubview:"

	adrp	x0, _asm_status_cstr_note@PAGE
	add	x0, x0, _asm_status_cstr_note@PAGEOFF
	bl	_asm_make_nsstring_from_utf8
	mov	x2, x0
	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_status_note
	bl	_asm_make_label
	str	x0, [sp, #40]
	ASM_LOAD_CLASSREF x0, _asm_classref_NSFont, x8
	ASM_LOAD_DOUBLE d0, _asm_size_status_note_font, x9
	bl	"_objc_msgSend$systemFontOfSize:"
	str	x0, [sp, #48]
	ldr	x0, [sp, #40]
	ldr	x2, [sp, #48]
	bl	"_objc_msgSend$setFont:"
	ldr	x0, [sp, #16]
	ldr	x2, [sp, #40]
	bl	"_objc_msgSend$addSubview:"

	adrp	x0, _asm_status_cstr_image_note@PAGE
	add	x0, x0, _asm_status_cstr_image_note@PAGEOFF
	bl	_asm_make_nsstring_from_utf8
	mov	x2, x0
	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_status_image_note
	bl	_asm_make_label
	str	x0, [sp, #56]
	ldr	x0, [sp, #56]
	ldr	x2, [sp, #48]
	bl	"_objc_msgSend$setFont:"
	ldr	x0, [sp, #16]
	ldr	x2, [sp, #56]
	bl	"_objc_msgSend$addSubview:"

	ASM_LOAD_RECT x8, _asm_rect_status_image_view
	bl	_asm_make_status_image_view
	str	x0, [sp, #64]
	ldr	x0, [sp, #16]
	ldr	x2, [sp, #64]
	bl	"_objc_msgSend$addSubview:"

	adrp	x0, _asm_status_cstr_sel_installStatusItemExample@PAGE
	add	x0, x0, _asm_status_cstr_sel_installStatusItemExample@PAGEOFF
	bl	_sel_registerName
	str	x0, [sp, #72]

	adrp	x0, _asm_status_cstr_button@PAGE
	add	x0, x0, _asm_status_cstr_button@PAGEOFF
	bl	_asm_make_nsstring_from_utf8
	mov	x2, x0
	ldr	x3, [sp, #72]
	ASM_LOAD_RECT x8, _asm_rect_status_button
	ldr	x0, [sp, #8]
	bl	_asm_make_button
	str	x0, [sp, #80]
	ldr	x0, [sp, #16]
	ldr	x2, [sp, #80]
	bl	"_objc_msgSend$addSubview:"

	adrp	x0, _asm_status_cstr_status_idle@PAGE
	add	x0, x0, _asm_status_cstr_status_idle@PAGEOFF
	bl	_asm_make_nsstring_from_utf8
	mov	x2, x0
	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_status_label
	bl	_asm_make_label
	str	x0, [sp, #88]
	adrp	x8, _asm_status_label_slot@PAGE
	str	x0, [x8, _asm_status_label_slot@PAGEOFF]
	ldr	x0, [sp, #88]
	ldr	x2, [sp, #48]
	bl	"_objc_msgSend$setFont:"
	ldr	x0, [sp, #16]
	ldr	x2, [sp, #88]
	bl	"_objc_msgSend$addSubview:"

	ldp	x29, x30, [sp, #144]
	add	sp, sp, #160
	ret
