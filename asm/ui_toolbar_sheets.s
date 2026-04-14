; Toolbar and sheet helpers.
;
; This module is intentionally standalone. It shows two AppKit patterns that
; are useful in reference apps but awkward to wire into the existing shell
; without touching shared files:
; - how to configure an NSToolbar and feed it through a delegate
; - how to present alerts and panels as sheets instead of blocking runModal
;
; The helpers are split small on purpose so future agents can reuse individual
; pieces instead of copying one oversized launch routine.

.section __TEXT,__cstring,cstring_literals
_asm_cstr_class_NSMutableArray:
	.asciz "NSMutableArray"

_asm_cstr_class_NSToolbar:
	.asciz "NSToolbar"

_asm_cstr_class_NSToolbarItem:
	.asciz "NSToolbarItem"

_asm_cstr_sel_toolbar_allowed_item_identifiers:
	.asciz "toolbarAllowedItemIdentifiers:"

_asm_cstr_sel_toolbar_default_item_identifiers:
	.asciz "toolbarDefaultItemIdentifiers:"

_asm_cstr_sel_toolbar_item_for_identifier:
	.asciz "toolbar:itemForItemIdentifier:willBeInsertedIntoToolbar:"

_asm_cstr_sel_UTF8String:
	.asciz "UTF8String"

_asm_cstr_sel_isEqualToString:
	.asciz "isEqualToString:"

_asm_cstr_sel_stringWithUTF8String:
	.asciz "stringWithUTF8String:"

_asm_cstr_sel_array:
	.asciz "array"

_asm_cstr_sel_addObject:
	.asciz "addObject:"

_asm_cstr_sel_beginSheetModalForWindow_completionHandler:
	.asciz "beginSheetModalForWindow:completionHandler:"

_asm_cstr_sel_setAllowsUserCustomization:
	.asciz "setAllowsUserCustomization:"

_asm_cstr_sel_setAutosavesConfiguration:
	.asciz "setAutosavesConfiguration:"

_asm_cstr_sel_setDelegate:
	.asciz "setDelegate:"

_asm_cstr_sel_setLabel:
	.asciz "setLabel:"

_asm_cstr_sel_setPaletteLabel:
	.asciz "setPaletteLabel:"

_asm_cstr_sel_setToolTip:
	.asciz "setToolTip:"

_asm_cstr_sel_setTarget:
	.asciz "setTarget:"

_asm_cstr_sel_setAction:
	.asciz "setAction:"

_asm_cstr_sel_setEnabled:
	.asciz "setEnabled:"

_asm_cstr_sel_initWithIdentifier:
	.asciz "initWithIdentifier:"

_asm_cstr_sel_initWithItemIdentifier:
	.asciz "initWithItemIdentifier:"

_asm_cstr_sel_openPanel:
	.asciz "openPanel"

_asm_cstr_sel_savePanel:
	.asciz "savePanel"

_asm_cstr_sel_setMessageText:
	.asciz "setMessageText:"

_asm_cstr_sel_setInformativeText:
	.asciz "setInformativeText:"

_asm_cstr_sel_addButtonWithTitle:
	.asciz "addButtonWithTitle:"

_asm_cstr_sel_setCanChooseFiles:
	.asciz "setCanChooseFiles:"

_asm_cstr_sel_setCanChooseDirectories:
	.asciz "setCanChooseDirectories:"

_asm_cstr_sel_setCanCreateDirectories:
	.asciz "setCanCreateDirectories:"

_asm_cstr_sel_setNameFieldStringValue:
	.asciz "setNameFieldStringValue:"

_asm_cstr_sel_setToolbar:
	.asciz "setToolbar:"

_asm_cstr_toolbar_identifier:
	.asciz "asm.reference.toolbar"

_asm_cstr_empty_string:
	.asciz ""

_asm_cstr_toolbar_item_overview:
	.asciz "asm.reference.toolbar.overview"

_asm_cstr_toolbar_item_fields:
	.asciz "asm.reference.toolbar.fields"

_asm_cstr_toolbar_item_controls:
	.asciz "asm.reference.toolbar.controls"

_asm_cstr_toolbar_item_pickers:
	.asciz "asm.reference.toolbar.pickers"

_asm_cstr_toolbar_item_data:
	.asciz "asm.reference.toolbar.data"

_asm_cstr_toolbar_item_tables:
	.asciz "asm.reference.toolbar.tables"

_asm_cstr_toolbar_item_split:
	.asciz "asm.reference.toolbar.split"

_asm_cstr_toolbar_item_alert:
	.asciz "asm.reference.toolbar.alert"

_asm_cstr_toolbar_item_open:
	.asciz "asm.reference.toolbar.open"

_asm_cstr_toolbar_item_save:
	.asciz "asm.reference.toolbar.save"

_asm_cstr_toolbar_flexible_space:
	.asciz "NSToolbarFlexibleSpaceItemIdentifier"

_asm_cstr_toolbar_separator:
	.asciz "NSToolbarSeparatorItemIdentifier"

_asm_cstr_toolbar_label_overview:
	.asciz "Overview"

_asm_cstr_toolbar_label_fields:
	.asciz "Fields"

_asm_cstr_toolbar_label_controls:
	.asciz "Controls"

_asm_cstr_toolbar_label_pickers:
	.asciz "Pickers"

_asm_cstr_toolbar_label_data:
	.asciz "Data"

_asm_cstr_toolbar_label_tables:
	.asciz "Tables"

_asm_cstr_toolbar_label_split:
	.asciz "Split"

_asm_cstr_toolbar_label_alert:
	.asciz "Alert"

_asm_cstr_toolbar_label_open:
	.asciz "Open"

_asm_cstr_toolbar_label_save:
	.asciz "Save"

_asm_cstr_toolbar_tip_overview:
	.asciz "Show the overview section"

_asm_cstr_toolbar_tip_fields:
	.asciz "Show the fields and selection section"

_asm_cstr_toolbar_tip_controls:
	.asciz "Show the controls gallery"

_asm_cstr_toolbar_tip_pickers:
	.asciz "Show the pickers section"

_asm_cstr_toolbar_tip_data:
	.asciz "Show the data and containers section"

_asm_cstr_toolbar_tip_tables:
	.asciz "Show the tabs and tables section"

_asm_cstr_toolbar_tip_split:
	.asciz "Show the split and outline section"

_asm_cstr_toolbar_tip_alert:
	.asciz "Present the alert as a sheet"

_asm_cstr_toolbar_tip_open:
	.asciz "Present the open panel as a sheet"

_asm_cstr_toolbar_tip_save:
	.asciz "Present the save panel as a sheet"

_asm_cstr_sheet_alert_title:
	.asciz "Sheet Alert"

_asm_cstr_sheet_alert_info:
	.asciz "This alert is presented as a sheet so it stays attached to the active window."

_asm_cstr_sheet_alert_button:
	.asciz "Continue"

_asm_cstr_open_title:
	.asciz "Open as Sheet"

_asm_cstr_open_info:
	.asciz "This open panel is attached as a sheet instead of blocking the app."

_asm_cstr_save_title:
	.asciz "Save as Sheet"

_asm_cstr_save_name:
	.asciz "reference-demo.txt"

_asm_cstr_save_info:
	.asciz "The save panel is also shown as a sheet, which is the usual Cocoa workflow."

_asm_cstr_type_toolbar_allowed_item_identifiers:
	.asciz "@@:@"

_asm_cstr_type_toolbar_item_for_identifier:
	.asciz "@@:@@B"

.section __TEXT,__text,regular,pure_instructions

; Convert a UTF-8 C string into an autoreleased NSString. The helpers below use
; this instead of hard-coding CFString literals so the new module stays fully
; self-contained.
.globl _asm_make_nsstring_from_utf8
.p2align 2
_asm_make_nsstring_from_utf8:
	sub	sp, sp, #80
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64

	cbz	x0, Lmake_nsstring_empty
	str	x0, [sp, #8]
	b	Lmake_nsstring_call

Lmake_nsstring_empty:
	adrp	x0, _asm_cstr_empty_string@PAGE
	add	x0, x0, _asm_cstr_empty_string@PAGEOFF
	str	x0, [sp, #8]

Lmake_nsstring_call:

	adrp	x0, _asm_classref_NSString@PAGE
	ldr	x0, [x0, _asm_classref_NSString@PAGEOFF]
	ldr	x2, [sp, #8]
	bl	"_objc_msgSend$stringWithUTF8String:"

	ldp	x29, x30, [sp, #64]
	add	sp, sp, #80
	ret

; Create a mutable array that we can append toolbar identifiers to while
; building delegate responses.
.globl _asm_make_mutable_array
.p2align 2
_asm_make_mutable_array:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48

	adrp	x0, _asm_cstr_class_NSMutableArray@PAGE
	add	x0, x0, _asm_cstr_class_NSMutableArray@PAGEOFF
	bl	_objc_getClass
	bl	_objc_alloc_init

	ldp	x29, x30, [sp, #48]
	add	sp, sp, #64
	ret

; Append one UTF-8 identifier string to a mutable array. This keeps the
; delegate code readable when it needs to list several toolbar identifiers.
.globl _asm_array_add_utf8_string
.p2align 2
_asm_array_add_utf8_string:
	sub	sp, sp, #80
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64

	str	x0, [sp, #8]                    ; array
	str	x1, [sp, #16]                   ; UTF-8 source string

	ldr	x0, [sp, #16]
	bl	_asm_make_nsstring_from_utf8
	str	x0, [sp, #24]

	ldr	x0, [sp, #8]
	ldr	x2, [sp, #24]
	bl	"_objc_msgSend$addObject:"

	ldp	x29, x30, [sp, #64]
	add	sp, sp, #80
	ret

; Build a configured NSToolbarItem. The caller provides the target object, the
; item identifier, the visible label, the tooltip, and the action selector.
;
; Passing a NULL target keeps this helper useful for built-in spacer/separator
; items, while non-NULL targets produce regular clickable toolbar commands.
.globl _asm_make_toolbar_item
.p2align 2
_asm_make_toolbar_item:
	sub	sp, sp, #112
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96

	str	x0, [sp, #8]                    ; target
	str	x1, [sp, #16]                   ; item identifier NSString
	str	x2, [sp, #24]                   ; visible label UTF-8
	str	x3, [sp, #32]                   ; tooltip UTF-8
	str	x4, [sp, #40]                   ; action selector

	adrp	x0, _asm_cstr_class_NSToolbarItem@PAGE
	add	x0, x0, _asm_cstr_class_NSToolbarItem@PAGEOFF
	bl	_objc_getClass
	bl	_objc_alloc

	ldr	x2, [sp, #16]
	bl	"_objc_msgSend$initWithItemIdentifier:"
	str	x0, [sp, #48]

	; Spacer and separator items do not need the rest of the configuration.
	ldr	x0, [sp, #8]
	cbz	x0, Ltoolbar_item_done

	ldr	x0, [sp, #24]
	bl	_asm_make_nsstring_from_utf8
	str	x0, [sp, #56]

	ldr	x0, [sp, #32]
	bl	_asm_make_nsstring_from_utf8
	str	x0, [sp, #64]

	ldr	x0, [sp, #48]
	ldr	x2, [sp, #56]
	bl	"_objc_msgSend$setLabel:"

	ldr	x0, [sp, #48]
	ldr	x2, [sp, #56]
	bl	"_objc_msgSend$setPaletteLabel:"

	ldr	x0, [sp, #48]
	ldr	x2, [sp, #64]
	bl	"_objc_msgSend$setToolTip:"

	ldr	x0, [sp, #48]
	ldr	x2, [sp, #8]
	bl	"_objc_msgSend$setTarget:"

	ldr	x0, [sp, #48]
	ldr	x2, [sp, #40]
	bl	"_objc_msgSend$setAction:"

	ldr	x0, [sp, #48]
	mov	w2, #1
	bl	"_objc_msgSend$setEnabled:"

Ltoolbar_item_done:
	ldr	x0, [sp, #48]
	ldp	x29, x30, [sp, #96]
	add	sp, sp, #112
	ret

; Register the three toolbar delegate methods on DemoController. This keeps the
; toolbar code local to this file instead of requiring shared controller edits.
.globl _asm_register_toolbar_delegate_methods
.p2align 2
_asm_register_toolbar_delegate_methods:
	sub	sp, sp, #112
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96

	adrp	x0, _asm_classref_DemoController@PAGE
	ldr	x0, [x0, _asm_classref_DemoController@PAGEOFF]
	str	x0, [sp, #8]

	adrp	x0, _asm_cstr_sel_toolbar_allowed_item_identifiers@PAGE
	add	x0, x0, _asm_cstr_sel_toolbar_allowed_item_identifiers@PAGEOFF
	bl	_sel_registerName
	str	x0, [sp, #16]

	ldr	x0, [sp, #8]
	ldr	x1, [sp, #16]
	adrp	x2, _asm_toolbar_allowed_item_identifiers@PAGE
	add	x2, x2, _asm_toolbar_allowed_item_identifiers@PAGEOFF
	adrp	x3, _asm_cstr_type_toolbar_allowed_item_identifiers@PAGE
	add	x3, x3, _asm_cstr_type_toolbar_allowed_item_identifiers@PAGEOFF
	bl	_class_addMethod

	adrp	x0, _asm_cstr_sel_toolbar_default_item_identifiers@PAGE
	add	x0, x0, _asm_cstr_sel_toolbar_default_item_identifiers@PAGEOFF
	bl	_sel_registerName
	str	x0, [sp, #24]

	ldr	x0, [sp, #8]
	ldr	x1, [sp, #24]
	adrp	x2, _asm_toolbar_default_item_identifiers@PAGE
	add	x2, x2, _asm_toolbar_default_item_identifiers@PAGEOFF
	adrp	x3, _asm_cstr_type_toolbar_allowed_item_identifiers@PAGE
	add	x3, x3, _asm_cstr_type_toolbar_allowed_item_identifiers@PAGEOFF
	bl	_class_addMethod

	adrp	x0, _asm_cstr_sel_toolbar_item_for_identifier@PAGE
	add	x0, x0, _asm_cstr_sel_toolbar_item_for_identifier@PAGEOFF
	bl	_sel_registerName
	str	x0, [sp, #32]

	ldr	x0, [sp, #8]
	ldr	x1, [sp, #32]
	adrp	x2, _asm_toolbar_item_for_item_identifier@PAGE
	add	x2, x2, _asm_toolbar_item_for_item_identifier@PAGEOFF
	adrp	x3, _asm_cstr_type_toolbar_item_for_identifier@PAGE
	add	x3, x3, _asm_cstr_type_toolbar_item_for_identifier@PAGEOFF
	bl	_class_addMethod

	ldp	x29, x30, [sp, #96]
	add	sp, sp, #112
	ret

; The toolbar delegate returns the list of identifiers AppKit may ask for.
; Keeping the list centralized makes the later toolbar layout predictable.
.globl _asm_toolbar_allowed_item_identifiers
.p2align 2
_asm_toolbar_allowed_item_identifiers:
	sub	sp, sp, #80
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64

	bl	_asm_make_mutable_array
	str	x0, [sp, #8]

	ldr	x0, [sp, #8]
	adrp	x1, _asm_cstr_toolbar_item_overview@PAGE
	add	x1, x1, _asm_cstr_toolbar_item_overview@PAGEOFF
	bl	_asm_array_add_utf8_string

	ldr	x0, [sp, #8]
	adrp	x1, _asm_cstr_toolbar_item_fields@PAGE
	add	x1, x1, _asm_cstr_toolbar_item_fields@PAGEOFF
	bl	_asm_array_add_utf8_string

	ldr	x0, [sp, #8]
	adrp	x1, _asm_cstr_toolbar_item_controls@PAGE
	add	x1, x1, _asm_cstr_toolbar_item_controls@PAGEOFF
	bl	_asm_array_add_utf8_string

	ldr	x0, [sp, #8]
	adrp	x1, _asm_cstr_toolbar_item_pickers@PAGE
	add	x1, x1, _asm_cstr_toolbar_item_pickers@PAGEOFF
	bl	_asm_array_add_utf8_string

	ldr	x0, [sp, #8]
	adrp	x1, _asm_cstr_toolbar_item_data@PAGE
	add	x1, x1, _asm_cstr_toolbar_item_data@PAGEOFF
	bl	_asm_array_add_utf8_string

	ldr	x0, [sp, #8]
	adrp	x1, _asm_cstr_toolbar_item_tables@PAGE
	add	x1, x1, _asm_cstr_toolbar_item_tables@PAGEOFF
	bl	_asm_array_add_utf8_string

	ldr	x0, [sp, #8]
	adrp	x1, _asm_cstr_toolbar_item_split@PAGE
	add	x1, x1, _asm_cstr_toolbar_item_split@PAGEOFF
	bl	_asm_array_add_utf8_string

	ldr	x0, [sp, #8]
	adrp	x1, _asm_cstr_toolbar_item_alert@PAGE
	add	x1, x1, _asm_cstr_toolbar_item_alert@PAGEOFF
	bl	_asm_array_add_utf8_string

	ldr	x0, [sp, #8]
	adrp	x1, _asm_cstr_toolbar_item_open@PAGE
	add	x1, x1, _asm_cstr_toolbar_item_open@PAGEOFF
	bl	_asm_array_add_utf8_string

	ldr	x0, [sp, #8]
	adrp	x1, _asm_cstr_toolbar_item_save@PAGE
	add	x1, x1, _asm_cstr_toolbar_item_save@PAGEOFF
	bl	_asm_array_add_utf8_string

	ldr	x0, [sp, #8]
	adrp	x1, _asm_cstr_toolbar_flexible_space@PAGE
	add	x1, x1, _asm_cstr_toolbar_flexible_space@PAGEOFF
	bl	_asm_array_add_utf8_string

	ldr	x0, [sp, #8]
	adrp	x1, _asm_cstr_toolbar_separator@PAGE
	add	x1, x1, _asm_cstr_toolbar_separator@PAGEOFF
	bl	_asm_array_add_utf8_string

	ldr	x0, [sp, #8]
	ldp	x29, x30, [sp, #64]
	add	sp, sp, #80
	ret

; The default toolbar layout is smaller than the allowed list. That makes the
; toolbar readable while still exposing the rest of the commands in the palette.
.globl _asm_toolbar_default_item_identifiers
.p2align 2
_asm_toolbar_default_item_identifiers:
	sub	sp, sp, #80
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64

	bl	_asm_make_mutable_array
	str	x0, [sp, #8]

	ldr	x0, [sp, #8]
	adrp	x1, _asm_cstr_toolbar_item_overview@PAGE
	add	x1, x1, _asm_cstr_toolbar_item_overview@PAGEOFF
	bl	_asm_array_add_utf8_string

	ldr	x0, [sp, #8]
	adrp	x1, _asm_cstr_toolbar_item_fields@PAGE
	add	x1, x1, _asm_cstr_toolbar_item_fields@PAGEOFF
	bl	_asm_array_add_utf8_string

	ldr	x0, [sp, #8]
	adrp	x1, _asm_cstr_toolbar_item_split@PAGE
	add	x1, x1, _asm_cstr_toolbar_item_split@PAGEOFF
	bl	_asm_array_add_utf8_string

	ldr	x0, [sp, #8]
	adrp	x1, _asm_cstr_toolbar_flexible_space@PAGE
	add	x1, x1, _asm_cstr_toolbar_flexible_space@PAGEOFF
	bl	_asm_array_add_utf8_string

	ldr	x0, [sp, #8]
	adrp	x1, _asm_cstr_toolbar_item_alert@PAGE
	add	x1, x1, _asm_cstr_toolbar_item_alert@PAGEOFF
	bl	_asm_array_add_utf8_string

	ldr	x0, [sp, #8]
	adrp	x1, _asm_cstr_toolbar_item_open@PAGE
	add	x1, x1, _asm_cstr_toolbar_item_open@PAGEOFF
	bl	_asm_array_add_utf8_string

	ldr	x0, [sp, #8]
	adrp	x1, _asm_cstr_toolbar_item_save@PAGE
	add	x1, x1, _asm_cstr_toolbar_item_save@PAGEOFF
	bl	_asm_array_add_utf8_string

	ldr	x0, [sp, #8]
	ldp	x29, x30, [sp, #64]
	add	sp, sp, #80
	ret

; Create a toolbar item for the item identifier AppKit requested. This is the
; delegate entry point that makes the toolbar actually populate itself.
.globl _asm_toolbar_item_for_item_identifier
.p2align 2
_asm_toolbar_item_for_item_identifier:
	sub	sp, sp, #160
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144

	str	x0, [sp, #8]                    ; self / DemoController
	str	x2, [sp, #16]                   ; toolbar
	str	x3, [sp, #24]                   ; item identifier
	str	w4, [sp, #32]                   ; willBeInsertedIntoToolbar

	; Built-in spacer and separator items should be returned as system items.
	ldr	x0, [sp, #24]
	bl	"_objc_msgSend$UTF8String"
	str	x0, [sp, #40]

	adrp	x0, _asm_cstr_toolbar_flexible_space@PAGE
	add	x0, x0, _asm_cstr_toolbar_flexible_space@PAGEOFF
	ldr	x1, [sp, #40]
	bl	_strcmp
	cbz	w0, Ltoolbar_return_flexible_space

	ldr	x0, [sp, #24]
	bl	"_objc_msgSend$UTF8String"
	str	x0, [sp, #48]

	adrp	x0, _asm_cstr_toolbar_separator@PAGE
	add	x0, x0, _asm_cstr_toolbar_separator@PAGEOFF
	ldr	x1, [sp, #48]
	bl	_strcmp
	cbz	w0, Ltoolbar_return_separator

	; The custom items point directly at the existing sidebar and dialog
	; buttons. That keeps the toolbar behavior aligned with the menu bar and the
	; on-window controls without inventing a separate action path.
	ldr	x0, [sp, #24]
	bl	"_objc_msgSend$UTF8String"
	str	x0, [sp, #56]

	adrp	x0, _asm_cstr_toolbar_item_overview@PAGE
	add	x0, x0, _asm_cstr_toolbar_item_overview@PAGEOFF
	ldr	x1, [sp, #56]
	bl	_strcmp
	cbz	w0, Ltoolbar_make_overview

	ldr	x0, [sp, #24]
	bl	"_objc_msgSend$UTF8String"
	str	x0, [sp, #64]
	adrp	x0, _asm_cstr_toolbar_item_fields@PAGE
	add	x0, x0, _asm_cstr_toolbar_item_fields@PAGEOFF
	ldr	x1, [sp, #64]
	bl	_strcmp
	cbz	w0, Ltoolbar_make_fields

	ldr	x0, [sp, #24]
	bl	"_objc_msgSend$UTF8String"
	str	x0, [sp, #72]
	adrp	x0, _asm_cstr_toolbar_item_controls@PAGE
	add	x0, x0, _asm_cstr_toolbar_item_controls@PAGEOFF
	ldr	x1, [sp, #72]
	bl	_strcmp
	cbz	w0, Ltoolbar_make_controls

	ldr	x0, [sp, #24]
	bl	"_objc_msgSend$UTF8String"
	str	x0, [sp, #80]
	adrp	x0, _asm_cstr_toolbar_item_pickers@PAGE
	add	x0, x0, _asm_cstr_toolbar_item_pickers@PAGEOFF
	ldr	x1, [sp, #80]
	bl	_strcmp
	cbz	w0, Ltoolbar_make_pickers

	ldr	x0, [sp, #24]
	bl	"_objc_msgSend$UTF8String"
	str	x0, [sp, #88]
	adrp	x0, _asm_cstr_toolbar_item_data@PAGE
	add	x0, x0, _asm_cstr_toolbar_item_data@PAGEOFF
	ldr	x1, [sp, #88]
	bl	_strcmp
	cbz	w0, Ltoolbar_make_data

	ldr	x0, [sp, #24]
	bl	"_objc_msgSend$UTF8String"
	str	x0, [sp, #96]
	adrp	x0, _asm_cstr_toolbar_item_tables@PAGE
	add	x0, x0, _asm_cstr_toolbar_item_tables@PAGEOFF
	ldr	x1, [sp, #96]
	bl	_strcmp
	cbz	w0, Ltoolbar_make_tables

	ldr	x0, [sp, #24]
	bl	"_objc_msgSend$UTF8String"
	str	x0, [sp, #104]
	adrp	x0, _asm_cstr_toolbar_item_split@PAGE
	add	x0, x0, _asm_cstr_toolbar_item_split@PAGEOFF
	ldr	x1, [sp, #104]
	bl	_strcmp
	cbz	w0, Ltoolbar_make_split

	ldr	x0, [sp, #24]
	bl	"_objc_msgSend$UTF8String"
	str	x0, [sp, #112]
	adrp	x0, _asm_cstr_toolbar_item_alert@PAGE
	add	x0, x0, _asm_cstr_toolbar_item_alert@PAGEOFF
	ldr	x1, [sp, #112]
	bl	_strcmp
	cbz	w0, Ltoolbar_make_alert

	ldr	x0, [sp, #24]
	bl	"_objc_msgSend$UTF8String"
	str	x0, [sp, #120]
	adrp	x0, _asm_cstr_toolbar_item_open@PAGE
	add	x0, x0, _asm_cstr_toolbar_item_open@PAGEOFF
	ldr	x1, [sp, #120]
	bl	_strcmp
	cbz	w0, Ltoolbar_make_open

	ldr	x0, [sp, #24]
	bl	"_objc_msgSend$UTF8String"
	str	x0, [sp, #128]
	adrp	x0, _asm_cstr_toolbar_item_save@PAGE
	add	x0, x0, _asm_cstr_toolbar_item_save@PAGEOFF
	ldr	x1, [sp, #128]
	bl	_strcmp
	cbz	w0, Ltoolbar_make_save

	mov	x0, #0
	b	Ltoolbar_done

Ltoolbar_return_flexible_space:
	mov	x0, #0
	ldr	x1, [sp, #24]
	mov	x2, #0
	mov	x3, #0
	mov	x4, #0
	bl	_asm_make_toolbar_item
	b	Ltoolbar_done

Ltoolbar_return_separator:
	mov	x0, #0
	ldr	x1, [sp, #24]
	mov	x2, #0
	mov	x3, #0
	mov	x4, #0
	bl	_asm_make_toolbar_item
	b	Ltoolbar_done

Ltoolbar_make_overview:
	adrp	x0, _asm_sidebar_button_slot_1@PAGE
	ldr	x0, [x0, _asm_sidebar_button_slot_1@PAGEOFF]
	ldr	x1, [sp, #24]
	adrp	x2, _asm_cstr_toolbar_label_overview@PAGE
	add	x2, x2, _asm_cstr_toolbar_label_overview@PAGEOFF
	adrp	x3, _asm_cstr_toolbar_tip_overview@PAGE
	add	x3, x3, _asm_cstr_toolbar_tip_overview@PAGEOFF
	adrp	x4, _asm_selref_performClick@PAGE
	ldr	x4, [x4, _asm_selref_performClick@PAGEOFF]
	bl	_asm_make_toolbar_item
	b	Ltoolbar_done

Ltoolbar_make_fields:
	adrp	x0, _asm_sidebar_button_slot_2@PAGE
	ldr	x0, [x0, _asm_sidebar_button_slot_2@PAGEOFF]
	ldr	x1, [sp, #24]
	adrp	x2, _asm_cstr_toolbar_label_fields@PAGE
	add	x2, x2, _asm_cstr_toolbar_label_fields@PAGEOFF
	adrp	x3, _asm_cstr_toolbar_tip_fields@PAGE
	add	x3, x3, _asm_cstr_toolbar_tip_fields@PAGEOFF
	adrp	x4, _asm_selref_performClick@PAGE
	ldr	x4, [x4, _asm_selref_performClick@PAGEOFF]
	bl	_asm_make_toolbar_item
	b	Ltoolbar_done

Ltoolbar_make_controls:
	adrp	x0, _asm_sidebar_button_slot_3@PAGE
	ldr	x0, [x0, _asm_sidebar_button_slot_3@PAGEOFF]
	ldr	x1, [sp, #24]
	adrp	x2, _asm_cstr_toolbar_label_controls@PAGE
	add	x2, x2, _asm_cstr_toolbar_label_controls@PAGEOFF
	adrp	x3, _asm_cstr_toolbar_tip_controls@PAGE
	add	x3, x3, _asm_cstr_toolbar_tip_controls@PAGEOFF
	adrp	x4, _asm_selref_performClick@PAGE
	ldr	x4, [x4, _asm_selref_performClick@PAGEOFF]
	bl	_asm_make_toolbar_item
	b	Ltoolbar_done

Ltoolbar_make_pickers:
	adrp	x0, _asm_sidebar_button_slot_4@PAGE
	ldr	x0, [x0, _asm_sidebar_button_slot_4@PAGEOFF]
	ldr	x1, [sp, #24]
	adrp	x2, _asm_cstr_toolbar_label_pickers@PAGE
	add	x2, x2, _asm_cstr_toolbar_label_pickers@PAGEOFF
	adrp	x3, _asm_cstr_toolbar_tip_pickers@PAGE
	add	x3, x3, _asm_cstr_toolbar_tip_pickers@PAGEOFF
	adrp	x4, _asm_selref_performClick@PAGE
	ldr	x4, [x4, _asm_selref_performClick@PAGEOFF]
	bl	_asm_make_toolbar_item
	b	Ltoolbar_done

Ltoolbar_make_data:
	adrp	x0, _asm_sidebar_button_slot_6@PAGE
	ldr	x0, [x0, _asm_sidebar_button_slot_6@PAGEOFF]
	ldr	x1, [sp, #24]
	adrp	x2, _asm_cstr_toolbar_label_data@PAGE
	add	x2, x2, _asm_cstr_toolbar_label_data@PAGEOFF
	adrp	x3, _asm_cstr_toolbar_tip_data@PAGE
	add	x3, x3, _asm_cstr_toolbar_tip_data@PAGEOFF
	adrp	x4, _asm_selref_performClick@PAGE
	ldr	x4, [x4, _asm_selref_performClick@PAGEOFF]
	bl	_asm_make_toolbar_item
	b	Ltoolbar_done

Ltoolbar_make_tables:
	adrp	x0, _asm_sidebar_button_slot_7@PAGE
	ldr	x0, [x0, _asm_sidebar_button_slot_7@PAGEOFF]
	ldr	x1, [sp, #24]
	adrp	x2, _asm_cstr_toolbar_label_tables@PAGE
	add	x2, x2, _asm_cstr_toolbar_label_tables@PAGEOFF
	adrp	x3, _asm_cstr_toolbar_tip_tables@PAGE
	add	x3, x3, _asm_cstr_toolbar_tip_tables@PAGEOFF
	adrp	x4, _asm_selref_performClick@PAGE
	ldr	x4, [x4, _asm_selref_performClick@PAGEOFF]
	bl	_asm_make_toolbar_item
	b	Ltoolbar_done

Ltoolbar_make_split:
	adrp	x0, _asm_sidebar_button_slot_8@PAGE
	ldr	x0, [x0, _asm_sidebar_button_slot_8@PAGEOFF]
	ldr	x1, [sp, #24]
	adrp	x2, _asm_cstr_toolbar_label_split@PAGE
	add	x2, x2, _asm_cstr_toolbar_label_split@PAGEOFF
	adrp	x3, _asm_cstr_toolbar_tip_split@PAGE
	add	x3, x3, _asm_cstr_toolbar_tip_split@PAGEOFF
	adrp	x4, _asm_selref_performClick@PAGE
	ldr	x4, [x4, _asm_selref_performClick@PAGEOFF]
	bl	_asm_make_toolbar_item
	b	Ltoolbar_done

Ltoolbar_make_alert:
	adrp	x0, _asm_dialog_button_slot_alert@PAGE
	ldr	x0, [x0, _asm_dialog_button_slot_alert@PAGEOFF]
	ldr	x1, [sp, #24]
	adrp	x2, _asm_cstr_toolbar_label_alert@PAGE
	add	x2, x2, _asm_cstr_toolbar_label_alert@PAGEOFF
	adrp	x3, _asm_cstr_toolbar_tip_alert@PAGE
	add	x3, x3, _asm_cstr_toolbar_tip_alert@PAGEOFF
	adrp	x4, _asm_selref_performClick@PAGE
	ldr	x4, [x4, _asm_selref_performClick@PAGEOFF]
	bl	_asm_make_toolbar_item
	b	Ltoolbar_done

Ltoolbar_make_open:
	adrp	x0, _asm_dialog_button_slot_open@PAGE
	ldr	x0, [x0, _asm_dialog_button_slot_open@PAGEOFF]
	ldr	x1, [sp, #24]
	adrp	x2, _asm_cstr_toolbar_label_open@PAGE
	add	x2, x2, _asm_cstr_toolbar_label_open@PAGEOFF
	adrp	x3, _asm_cstr_toolbar_tip_open@PAGE
	add	x3, x3, _asm_cstr_toolbar_tip_open@PAGEOFF
	adrp	x4, _asm_selref_performClick@PAGE
	ldr	x4, [x4, _asm_selref_performClick@PAGEOFF]
	bl	_asm_make_toolbar_item
	b	Ltoolbar_done

Ltoolbar_make_save:
	adrp	x0, _asm_dialog_button_slot_save@PAGE
	ldr	x0, [x0, _asm_dialog_button_slot_save@PAGEOFF]
	ldr	x1, [sp, #24]
	adrp	x2, _asm_cstr_toolbar_label_save@PAGE
	add	x2, x2, _asm_cstr_toolbar_label_save@PAGEOFF
	adrp	x3, _asm_cstr_toolbar_tip_save@PAGE
	add	x3, x3, _asm_cstr_toolbar_tip_save@PAGEOFF
	adrp	x4, _asm_selref_performClick@PAGE
	ldr	x4, [x4, _asm_selref_performClick@PAGEOFF]
	bl	_asm_make_toolbar_item

Ltoolbar_done:
	ldp	x29, x30, [sp, #144]
	add	sp, sp, #160
	ret

; Public setup helper. It creates an NSToolbar, registers the delegate methods
; on DemoController, assigns the delegate, and returns the configured toolbar.
.globl _asm_make_reference_toolbar_for_controller
.p2align 2
_asm_make_reference_toolbar_for_controller:
	sub	sp, sp, #96
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80

	str	x0, [sp, #8]                    ; controller

	bl	_asm_register_toolbar_delegate_methods

	adrp	x0, _asm_cstr_toolbar_identifier@PAGE
	add	x0, x0, _asm_cstr_toolbar_identifier@PAGEOFF
	bl	_asm_make_nsstring_from_utf8
	str	x0, [sp, #16]

	adrp	x0, _asm_cstr_class_NSToolbar@PAGE
	add	x0, x0, _asm_cstr_class_NSToolbar@PAGEOFF
	bl	_objc_getClass
	bl	_objc_alloc

	ldr	x2, [sp, #16]
	bl	"_objc_msgSend$initWithIdentifier:"
	str	x0, [sp, #24]

	ldr	x0, [sp, #24]
	ldr	x2, [sp, #8]
	bl	"_objc_msgSend$setDelegate:"

	ldr	x0, [sp, #24]
	mov	w2, #1
	bl	"_objc_msgSend$setAllowsUserCustomization:"

	ldr	x0, [sp, #24]
	mov	w2, #0
	bl	"_objc_msgSend$setAutosavesConfiguration:"

	ldr	x0, [sp, #24]
	ldp	x29, x30, [sp, #80]
	add	sp, sp, #96
	ret

; Attach a configured toolbar to a window. Keeping this as a tiny wrapper makes
; later integration simple: a caller can build the toolbar in one place and then
; install it wherever the window lives.
.globl _asm_attach_toolbar_to_window
.p2align 2
_asm_attach_toolbar_to_window:
	sub	sp, sp, #80
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64

	str	x0, [sp, #8]                    ; window
	str	x1, [sp, #16]                   ; toolbar

	ldr	x0, [sp, #8]
	ldr	x2, [sp, #16]
	bl	"_objc_msgSend$setToolbar:"

	ldp	x29, x30, [sp, #64]
	add	sp, sp, #80
	ret

; Present helpers
;
; Each helper below constructs the AppKit object, configures the visible text,
; and then starts it as a sheet. That keeps the examples aligned with the
; native Cocoa workflow instead of falling back to blocking modal windows.

.globl _asm_show_reference_alert_sheet
.p2align 2
_asm_show_reference_alert_sheet:
	sub	sp, sp, #112
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96

	str	x0, [sp, #8]                    ; window

	adrp	x0, _asm_classref_NSAlert@PAGE
	ldr	x0, [x0, _asm_classref_NSAlert@PAGEOFF]
	bl	_objc_alloc_init
	str	x0, [sp, #16]

	ldr	x0, [sp, #16]
	adrp	x0, _asm_cstr_sheet_alert_title@PAGE
	add	x0, x0, _asm_cstr_sheet_alert_title@PAGEOFF
	bl	_asm_make_nsstring_from_utf8
	mov	x2, x0
	ldr	x0, [sp, #16]
	bl	"_objc_msgSend$setMessageText:"

	adrp	x0, _asm_cstr_sheet_alert_info@PAGE
	add	x0, x0, _asm_cstr_sheet_alert_info@PAGEOFF
	bl	_asm_make_nsstring_from_utf8
	mov	x2, x0
	ldr	x0, [sp, #16]
	bl	"_objc_msgSend$setInformativeText:"

	adrp	x0, _asm_cstr_sheet_alert_button@PAGE
	add	x0, x0, _asm_cstr_sheet_alert_button@PAGEOFF
	bl	_asm_make_nsstring_from_utf8
	mov	x2, x0
	ldr	x0, [sp, #16]
	bl	"_objc_msgSend$addButtonWithTitle:"

	ldr	x0, [sp, #16]
	ldr	x2, [sp, #8]
	mov	x3, #0
	bl	"_objc_msgSend$beginSheetModalForWindow:completionHandler:"

	ldr	x0, [sp, #16]
	bl	_objc_release

	ldp	x29, x30, [sp, #96]
	add	sp, sp, #112
	ret

.globl _asm_show_reference_open_panel_sheet
.p2align 2
_asm_show_reference_open_panel_sheet:
	sub	sp, sp, #96
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80

	str	x0, [sp, #8]                    ; window

	adrp	x0, _asm_classref_NSOpenPanel@PAGE
	ldr	x0, [x0, _asm_classref_NSOpenPanel@PAGEOFF]
	bl	_objc_msgSend$openPanel
	str	x0, [sp, #16]

	ldr	x0, [sp, #16]
	mov	w2, #1
	bl	"_objc_msgSend$setCanChooseFiles:"

	ldr	x0, [sp, #16]
	mov	w2, #0
	bl	"_objc_msgSend$setCanChooseDirectories:"

	ldr	x0, [sp, #16]
	mov	w2, #1
	bl	"_objc_msgSend$setCanCreateDirectories:"

	ldr	x0, [sp, #16]
	ldr	x2, [sp, #8]
	mov	x3, #0
	bl	"_objc_msgSend$beginSheetModalForWindow:completionHandler:"

	ldp	x29, x30, [sp, #80]
	add	sp, sp, #96
	ret

.globl _asm_show_reference_save_panel_sheet
.p2align 2
_asm_show_reference_save_panel_sheet:
	sub	sp, sp, #96
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80

	str	x0, [sp, #8]                    ; window

	adrp	x0, _asm_classref_NSSavePanel@PAGE
	ldr	x0, [x0, _asm_classref_NSSavePanel@PAGEOFF]
	bl	_objc_msgSend$savePanel
	str	x0, [sp, #16]

	adrp	x0, _asm_cstr_save_name@PAGE
	add	x0, x0, _asm_cstr_save_name@PAGEOFF
	bl	_asm_make_nsstring_from_utf8
	mov	x2, x0
	ldr	x0, [sp, #16]
	bl	"_objc_msgSend$setNameFieldStringValue:"

	adrp	x0, _asm_cstr_save_info@PAGE
	add	x0, x0, _asm_cstr_save_info@PAGEOFF
	bl	_asm_make_nsstring_from_utf8
	mov	x2, x0
	ldr	x0, [sp, #16]
	bl	"_objc_msgSend$setMessage:"

	ldr	x0, [sp, #16]
	ldr	x2, [sp, #8]
	mov	x3, #0
	bl	"_objc_msgSend$beginSheetModalForWindow:completionHandler:"

	ldp	x29, x30, [sp, #80]
	add	sp, sp, #96
	ret
