; Reusable UI primitives.
;
; These helpers intentionally wrap only the most repetitive Cocoa setup code:
; labels, buttons, and menu items. Higher-level panes can then stay focused on
; "what the reference app is showing" instead of boilerplate object creation.
.section __TEXT,__text,regular,pure_instructions

.p2align 2
"-[DemoController labelWithFrame:text:]":
	b _asm_make_label

.p2align 2
"-[DemoController buttonWithFrame:title:action:]":
	b _asm_make_button

.p2align 2
"-[DemoController buildMenuForApplication:]":
	b _asm_build_demo_menu

.globl _asm_make_menu_item
.p2align 2
_asm_make_menu_item:
	sub	sp, sp, #96
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80

	str	x0, [sp, #8]                    ; target
	str	x2, [sp, #16]                   ; title
	str	x3, [sp, #24]                   ; action
	str	x4, [sp, #32]                   ; keyEquivalent
	str	x5, [sp, #40]                   ; tag

	ASM_LOAD_CLASSREF x0, _asm_classref_NSMenuItem, x8
	bl	_objc_alloc

	ldr	x2, [sp, #16]
	ldr	x3, [sp, #24]
	ldr	x4, [sp, #32]
	bl	"_objc_msgSend$initWithTitle:action:keyEquivalent:"
	str	x0, [sp]

	ldr	x2, [sp, #8]
	cbz	x2, Lmenu_item_skip_target
	ldr	x0, [sp]
	bl	"_objc_msgSend$setTarget:"

Lmenu_item_skip_target:
	ldr	x2, [sp, #40]
	cbz	x2, Lmenu_item_done
	ldr	x0, [sp]
	bl	"_objc_msgSend$setTag:"

Lmenu_item_done:
	ldr	x0, [sp]
	mov	w2, #1
	bl	"_objc_msgSend$setEnabled:"

	ldr	x0, [sp]
	ldp	x29, x30, [sp, #80]
	add	sp, sp, #96
	ret

.globl _asm_make_label
.p2align 2
_asm_make_label:
	sub	sp, sp, #80
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64

	str	x2, [sp, #8]
	str	d0, [sp, #16]
	str	d1, [sp, #24]
	str	d2, [sp, #32]
	str	d3, [sp, #40]

	ASM_LOAD_CLASSREF x0, _asm_classref_NSTextField, x8
	bl	_objc_alloc

	ldr	d0, [sp, #16]
	ldr	d1, [sp, #24]
	ldr	d2, [sp, #32]
	ldr	d3, [sp, #40]
	bl	"_objc_msgSend$initWithFrame:"
	str	x0, [sp]

	ldr	x0, [sp]
	mov	w2, #0
	bl	"_objc_msgSend$setBezeled:"

	ldr	x0, [sp]
	mov	w2, #0
	bl	"_objc_msgSend$setDrawsBackground:"

	ldr	x0, [sp]
	mov	w2, #0
	bl	"_objc_msgSend$setEditable:"

	ldr	x0, [sp]
	mov	w2, #0
	bl	"_objc_msgSend$setSelectable:"

	ldr	x0, [sp]
	ldr	x2, [sp, #8]
	bl	"_objc_msgSend$setStringValue:"

	ldr	x0, [sp]
	ldp	x29, x30, [sp, #64]
	add	sp, sp, #80
	b	_objc_autoreleaseReturnValue

.globl _asm_make_button
.p2align 2
_asm_make_button:
	sub	sp, sp, #96
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80

	str	x0, [sp, #8]
	str	x2, [sp, #16]
	str	x3, [sp, #24]
	str	d0, [sp, #32]
	str	d1, [sp, #40]
	str	d2, [sp, #48]
	str	d3, [sp, #56]

	ASM_LOAD_CLASSREF x0, _asm_classref_NSButton, x8
	bl	_objc_alloc

	ldr	d0, [sp, #32]
	ldr	d1, [sp, #40]
	ldr	d2, [sp, #48]
	ldr	d3, [sp, #56]
	bl	"_objc_msgSend$initWithFrame:"
	str	x0, [sp]

	ldr	x0, [sp]
	ldr	x2, [sp, #16]
	bl	"_objc_msgSend$setTitle:"

	ldr	x0, [sp]
	ldr	x2, [sp, #8]
	bl	"_objc_msgSend$setTarget:"

	ldr	x0, [sp]
	ldr	x2, [sp, #24]
	bl	"_objc_msgSend$setAction:"

	ldr	x0, [sp]
	mov	x2, #1
	bl	"_objc_msgSend$setBezelStyle:"

	ldr	x0, [sp]
	ldp	x29, x30, [sp, #80]
	add	sp, sp, #96
	b	_objc_autoreleaseReturnValue

.globl _asm_build_demo_menu
.p2align 2
_asm_build_demo_menu:
	sub	sp, sp, #144
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128

	str	x0, [sp, #56]                   ; DemoController *self
	str	x2, [sp, #64]                   ; NSApplication *app

	; AppKit expects the menubar to own plain NSMenuItem placeholders whose
	; submenus contain the actual commands.
	ASM_LOAD_CLASSREF x0, _asm_classref_NSMenu, x8
	bl	_objc_alloc_init
	str	x0, [sp]                        ; menubar

	ASM_LOAD_CLASSREF x0, _asm_classref_NSMenuItem, x8
	bl	_objc_alloc_init
	str	x0, [sp, #8]                    ; appMenuItem
	ldr	x0, [sp]
	ldr	x2, [sp, #8]
	bl	"_objc_msgSend$addItem:"

	ASM_LOAD_CLASSREF x0, _asm_classref_NSMenuItem, x8
	bl	_objc_alloc_init
	str	x0, [sp, #24]                   ; sectionsMenuItem
	ldr	x0, [sp]
	ldr	x2, [sp, #24]
	bl	"_objc_msgSend$addItem:"

	ASM_LOAD_CLASSREF x0, _asm_classref_NSMenuItem, x8
	bl	_objc_alloc_init
	str	x0, [sp, #40]                   ; dialogsMenuItem
	ldr	x0, [sp]
	ldr	x2, [sp, #40]
	bl	"_objc_msgSend$addItem:"

	ldr	x0, [sp, #64]
	ldr	x2, [sp]
	bl	"_objc_msgSend$setMainMenu:"

	ASM_LOAD_CLASSREF x0, _asm_classref_NSMenu, x8
	bl	_objc_alloc
	ASM_LOAD_CFSTRING x2, _asm_cfstr_app_menu_title, x8
	bl	"_objc_msgSend$initWithTitle:"
	str	x0, [sp, #16]                   ; appMenu
	adrp	x9, _asm_dialog_button_slot_alert@PAGE
	ldr	x0, [x9, _asm_dialog_button_slot_alert@PAGEOFF]
	ASM_LOAD_CFSTRING x2, _asm_cfstr_about_demo, x8
	adrp	x8, _asm_selref_performClick@PAGE
	ldr	x3, [x8, _asm_selref_performClick@PAGEOFF]
	ASM_LOAD_CFSTRING x4, _asm_cfstr_empty, x8
	mov	x5, #1101
	bl	_asm_make_menu_item
	str	x0, [sp, #72]
	ldr	x0, [sp, #16]
	ldr	x2, [sp, #72]
	bl	"_objc_msgSend$addItem:"

	ASM_LOAD_CLASSREF x0, _asm_classref_NSMenuItem, x8
	bl	_objc_msgSend$separatorItem
	str	x0, [sp, #80]
	ldr	x0, [sp, #16]
	ldr	x2, [sp, #80]
	bl	"_objc_msgSend$addItem:"

	ldr	x0, [sp, #64]
	ASM_LOAD_CFSTRING x2, _asm_cfstr_quit_demo, x8
	adrp	x8, _asm_selref_terminate@PAGE
	ldr	x3, [x8, _asm_selref_terminate@PAGEOFF]
	ASM_LOAD_CFSTRING x4, _asm_cfstr_key_q, x8
	mov	x5, #0
	bl	_asm_make_menu_item
	str	x0, [sp, #72]
	ldr	x0, [sp, #16]
	ldr	x2, [sp, #72]
	bl	"_objc_msgSend$addItem:"

	ldr	x0, [sp, #8]
	ldr	x2, [sp, #16]
	bl	"_objc_msgSend$setSubmenu:"

	ASM_LOAD_CLASSREF x0, _asm_classref_NSMenu, x8
	bl	_objc_alloc
	ASM_LOAD_CFSTRING x2, _asm_cfstr_sections_menu_title, x8
	bl	"_objc_msgSend$initWithTitle:"
	str	x0, [sp, #32]                   ; sectionsMenu
	adrp	x9, _asm_sidebar_button_slot_1@PAGE
	ldr	x0, [x9, _asm_sidebar_button_slot_1@PAGEOFF]
	ASM_LOAD_CFSTRING x2, _asm_cfstr_sidebar_item_1, x8
	adrp	x8, _asm_selref_performClick@PAGE
	ldr	x3, [x8, _asm_selref_performClick@PAGEOFF]
	ASM_LOAD_CFSTRING x4, _asm_cfstr_key_1, x8
	mov	x5, #1001
	bl	_asm_make_menu_item
	str	x0, [sp, #72]
	ldr	x0, [sp, #32]
	ldr	x2, [sp, #72]
	bl	"_objc_msgSend$addItem:"

	adrp	x9, _asm_sidebar_button_slot_2@PAGE
	ldr	x0, [x9, _asm_sidebar_button_slot_2@PAGEOFF]
	ASM_LOAD_CFSTRING x2, _asm_cfstr_sidebar_item_2, x8
	adrp	x8, _asm_selref_performClick@PAGE
	ldr	x3, [x8, _asm_selref_performClick@PAGEOFF]
	ASM_LOAD_CFSTRING x4, _asm_cfstr_key_2, x8
	mov	x5, #1002
	bl	_asm_make_menu_item
	str	x0, [sp, #72]
	ldr	x0, [sp, #32]
	ldr	x2, [sp, #72]
	bl	"_objc_msgSend$addItem:"

	adrp	x9, _asm_sidebar_button_slot_3@PAGE
	ldr	x0, [x9, _asm_sidebar_button_slot_3@PAGEOFF]
	ASM_LOAD_CFSTRING x2, _asm_cfstr_sidebar_item_3, x8
	adrp	x8, _asm_selref_performClick@PAGE
	ldr	x3, [x8, _asm_selref_performClick@PAGEOFF]
	ASM_LOAD_CFSTRING x4, _asm_cfstr_key_3, x8
	mov	x5, #1003
	bl	_asm_make_menu_item
	str	x0, [sp, #72]
	ldr	x0, [sp, #32]
	ldr	x2, [sp, #72]
	bl	"_objc_msgSend$addItem:"

	adrp	x9, _asm_sidebar_button_slot_4@PAGE
	ldr	x0, [x9, _asm_sidebar_button_slot_4@PAGEOFF]
	ASM_LOAD_CFSTRING x2, _asm_cfstr_sidebar_item_4, x8
	adrp	x8, _asm_selref_performClick@PAGE
	ldr	x3, [x8, _asm_selref_performClick@PAGEOFF]
	ASM_LOAD_CFSTRING x4, _asm_cfstr_key_4, x8
	mov	x5, #1004
	bl	_asm_make_menu_item
	str	x0, [sp, #72]
	ldr	x0, [sp, #32]
	ldr	x2, [sp, #72]
	bl	"_objc_msgSend$addItem:"

	adrp	x9, _asm_sidebar_button_slot_5@PAGE
	ldr	x0, [x9, _asm_sidebar_button_slot_5@PAGEOFF]
	ASM_LOAD_CFSTRING x2, _asm_cfstr_sidebar_item_5, x8
	adrp	x8, _asm_selref_performClick@PAGE
	ldr	x3, [x8, _asm_selref_performClick@PAGEOFF]
	ASM_LOAD_CFSTRING x4, _asm_cfstr_key_5, x8
	mov	x5, #1005
	bl	_asm_make_menu_item
	str	x0, [sp, #72]
	ldr	x0, [sp, #32]
	ldr	x2, [sp, #72]
	bl	"_objc_msgSend$addItem:"

	adrp	x9, _asm_sidebar_button_slot_6@PAGE
	ldr	x0, [x9, _asm_sidebar_button_slot_6@PAGEOFF]
	ASM_LOAD_CFSTRING x2, _asm_cfstr_sidebar_item_6, x8
	adrp	x8, _asm_selref_performClick@PAGE
	ldr	x3, [x8, _asm_selref_performClick@PAGEOFF]
	ASM_LOAD_CFSTRING x4, _asm_cfstr_key_6, x8
	mov	x5, #1006
	bl	_asm_make_menu_item
	str	x0, [sp, #72]
	ldr	x0, [sp, #32]
	ldr	x2, [sp, #72]
	bl	"_objc_msgSend$addItem:"

	adrp	x9, _asm_sidebar_button_slot_7@PAGE
	ldr	x0, [x9, _asm_sidebar_button_slot_7@PAGEOFF]
	ASM_LOAD_CFSTRING x2, _asm_cfstr_sidebar_item_7, x8
	adrp	x8, _asm_selref_performClick@PAGE
	ldr	x3, [x8, _asm_selref_performClick@PAGEOFF]
	ASM_LOAD_CFSTRING x4, _asm_cfstr_key_7, x8
	mov	x5, #1007
	bl	_asm_make_menu_item
	str	x0, [sp, #72]
	ldr	x0, [sp, #32]
	ldr	x2, [sp, #72]
	bl	"_objc_msgSend$addItem:"

	adrp	x9, _asm_sidebar_button_slot_8@PAGE
	ldr	x0, [x9, _asm_sidebar_button_slot_8@PAGEOFF]
	ASM_LOAD_CFSTRING x2, _asm_cfstr_sidebar_item_8, x8
	adrp	x8, _asm_selref_performClick@PAGE
	ldr	x3, [x8, _asm_selref_performClick@PAGEOFF]
	ASM_LOAD_CFSTRING x4, _asm_cfstr_key_8, x8
	mov	x5, #1008
	bl	_asm_make_menu_item
	str	x0, [sp, #72]
	ldr	x0, [sp, #32]
	ldr	x2, [sp, #72]
	bl	"_objc_msgSend$addItem:"

	adrp	x9, _asm_sidebar_button_slot_9@PAGE
	ldr	x0, [x9, _asm_sidebar_button_slot_9@PAGEOFF]
	ASM_LOAD_CFSTRING x2, _asm_cfstr_sidebar_item_9, x8
	adrp	x8, _asm_selref_performClick@PAGE
	ldr	x3, [x8, _asm_selref_performClick@PAGEOFF]
	ASM_LOAD_CFSTRING x4, _asm_cfstr_key_9, x8
	mov	x5, #1009
	bl	_asm_make_menu_item
	str	x0, [sp, #72]
	ldr	x0, [sp, #32]
	ldr	x2, [sp, #72]
	bl	"_objc_msgSend$addItem:"

	adrp	x9, _asm_sidebar_button_slot_10@PAGE
	ldr	x0, [x9, _asm_sidebar_button_slot_10@PAGEOFF]
	ASM_LOAD_CFSTRING x2, _asm_cfstr_sidebar_item_10, x8
	adrp	x8, _asm_selref_performClick@PAGE
	ldr	x3, [x8, _asm_selref_performClick@PAGEOFF]
	ASM_LOAD_CFSTRING x4, _asm_cfstr_key_0, x8
	mov	x5, #1010
	bl	_asm_make_menu_item
	str	x0, [sp, #72]
	ldr	x0, [sp, #32]
	ldr	x2, [sp, #72]
	bl	"_objc_msgSend$addItem:"

	adrp	x9, _asm_sidebar_button_slot_11@PAGE
	ldr	x0, [x9, _asm_sidebar_button_slot_11@PAGEOFF]
	ASM_LOAD_CFSTRING x2, _asm_cfstr_sidebar_item_11, x8
	adrp	x8, _asm_selref_performClick@PAGE
	ldr	x3, [x8, _asm_selref_performClick@PAGEOFF]
	ASM_LOAD_CFSTRING x4, _asm_cfstr_empty, x8
	mov	x5, #1011
	bl	_asm_make_menu_item
	str	x0, [sp, #72]
	ldr	x0, [sp, #32]
	ldr	x2, [sp, #72]
	bl	"_objc_msgSend$addItem:"

	adrp	x9, _asm_sidebar_button_slot_12@PAGE
	ldr	x0, [x9, _asm_sidebar_button_slot_12@PAGEOFF]
	ASM_LOAD_CFSTRING x2, _asm_cfstr_sidebar_item_12, x8
	adrp	x8, _asm_selref_performClick@PAGE
	ldr	x3, [x8, _asm_selref_performClick@PAGEOFF]
	ASM_LOAD_CFSTRING x4, _asm_cfstr_empty, x8
	mov	x5, #1012
	bl	_asm_make_menu_item
	str	x0, [sp, #72]
	ldr	x0, [sp, #32]
	ldr	x2, [sp, #72]
	bl	"_objc_msgSend$addItem:"

	adrp	x9, _asm_sidebar_button_slot_13@PAGE
	ldr	x0, [x9, _asm_sidebar_button_slot_13@PAGEOFF]
	ASM_LOAD_CFSTRING x2, _asm_cfstr_sidebar_item_13, x8
	adrp	x8, _asm_selref_performClick@PAGE
	ldr	x3, [x8, _asm_selref_performClick@PAGEOFF]
	ASM_LOAD_CFSTRING x4, _asm_cfstr_empty, x8
	mov	x5, #1013
	bl	_asm_make_menu_item
	str	x0, [sp, #72]
	ldr	x0, [sp, #32]
	ldr	x2, [sp, #72]
	bl	"_objc_msgSend$addItem:"

	adrp	x9, _asm_sidebar_button_slot_14@PAGE
	ldr	x0, [x9, _asm_sidebar_button_slot_14@PAGEOFF]
	ASM_LOAD_CFSTRING x2, _asm_cfstr_sidebar_item_14, x8
	adrp	x8, _asm_selref_performClick@PAGE
	ldr	x3, [x8, _asm_selref_performClick@PAGEOFF]
	ASM_LOAD_CFSTRING x4, _asm_cfstr_empty, x8
	mov	x5, #1014
	bl	_asm_make_menu_item
	str	x0, [sp, #72]
	ldr	x0, [sp, #32]
	ldr	x2, [sp, #72]
	bl	"_objc_msgSend$addItem:"

	ldr	x0, [sp, #24]
	ldr	x2, [sp, #32]
	bl	"_objc_msgSend$setSubmenu:"

	ASM_LOAD_CLASSREF x0, _asm_classref_NSMenu, x8
	bl	_objc_alloc
	ASM_LOAD_CFSTRING x2, _asm_cfstr_dialogs_menu_title, x8
	bl	"_objc_msgSend$initWithTitle:"
	str	x0, [sp, #48]                   ; dialogsMenu
	adrp	x9, _asm_dialog_button_slot_alert@PAGE
	ldr	x0, [x9, _asm_dialog_button_slot_alert@PAGEOFF]
	ASM_LOAD_CFSTRING x2, _asm_cfstr_alert_button, x8
	adrp	x8, _asm_selref_performClick@PAGE
	ldr	x3, [x8, _asm_selref_performClick@PAGEOFF]
	ASM_LOAD_CFSTRING x4, _asm_cfstr_empty, x8
	mov	x5, #1101
	bl	_asm_make_menu_item
	str	x0, [sp, #72]
	ldr	x0, [sp, #48]
	ldr	x2, [sp, #72]
	bl	"_objc_msgSend$addItem:"

	adrp	x9, _asm_dialog_button_slot_open@PAGE
	ldr	x0, [x9, _asm_dialog_button_slot_open@PAGEOFF]
	ASM_LOAD_CFSTRING x2, _asm_cfstr_open_button, x8
	adrp	x8, _asm_selref_performClick@PAGE
	ldr	x3, [x8, _asm_selref_performClick@PAGEOFF]
	ASM_LOAD_CFSTRING x4, _asm_cfstr_empty, x8
	mov	x5, #1102
	bl	_asm_make_menu_item
	str	x0, [sp, #72]
	ldr	x0, [sp, #48]
	ldr	x2, [sp, #72]
	bl	"_objc_msgSend$addItem:"

	adrp	x9, _asm_dialog_button_slot_save@PAGE
	ldr	x0, [x9, _asm_dialog_button_slot_save@PAGEOFF]
	ASM_LOAD_CFSTRING x2, _asm_cfstr_save_button, x8
	adrp	x8, _asm_selref_performClick@PAGE
	ldr	x3, [x8, _asm_selref_performClick@PAGEOFF]
	ASM_LOAD_CFSTRING x4, _asm_cfstr_empty, x8
	mov	x5, #1103
	bl	_asm_make_menu_item
	str	x0, [sp, #72]
	ldr	x0, [sp, #48]
	ldr	x2, [sp, #72]
	bl	"_objc_msgSend$addItem:"

	ldr	x0, [sp, #40]
	ldr	x2, [sp, #48]
	bl	"_objc_msgSend$setSubmenu:"

	; Keep the menu graph alive for the full app lifetime. Releasing any part of
	; it here causes AppKit to dereference dead submenu pointers during tracking.
	ldp	x29, x30, [sp, #128]
	add	sp, sp, #144
	ret
