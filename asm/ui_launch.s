; Handwritten `applicationDidFinishLaunching:` implementation.
;
; The launch path creates all switchable section views first, populates them,
; and only then builds the menu bar. That order matters because several menu
; commands target live controls created inside the panes.
.section __TEXT,__text,regular,pure_instructions

.p2align 2
"-[DemoController applicationDidFinishLaunching:]":
	b _asm_application_did_finish_launching

.globl _asm_application_did_finish_launching
.p2align 2
_asm_application_did_finish_launching:
	sub	sp, sp, #224
	stp	x29, x30, [sp, #208]
	add	x29, sp, #208

	str	x0, [sp]                        ; self

	bl	_asm_application_load_cached
	str	x0, [sp, #8]                    ; app

	ldr	x0, [sp]
	bl	_asm_create_main_window
	str	x0, [sp, #16]                   ; window
	str	x1, [sp, #24]                   ; content

	; Build every switchable pane up front so the sidebar and menu commands can
	; point at live controls immediately after launch.
	ldr	x0, [sp, #24]
	mov	x1, #2001
	mov	w2, #0
	bl	_asm_create_reference_section_view
	str	x0, [sp, #32]                   ; interactive section

	ldr	x0, [sp, #24]
	mov	x1, #2002
	mov	w2, #1
	bl	_asm_create_reference_section_view
	str	x0, [sp, #40]                   ; fields section

	ldr	x0, [sp, #24]
	mov	x1, #2003
	mov	w2, #1
	bl	_asm_create_reference_section_view
	str	x0, [sp, #48]                   ; controls section

	ldr	x0, [sp, #24]
	mov	x1, #2004
	mov	w2, #1
	bl	_asm_create_reference_section_view
	str	x0, [sp, #56]                   ; pickers section

	ldr	x0, [sp, #24]
	mov	x1, #2005
	mov	w2, #1
	bl	_asm_create_reference_section_view
	str	x0, [sp, #64]                   ; dialogs section

	ldr	x0, [sp, #24]
	mov	x1, #2006
	mov	w2, #1
	bl	_asm_create_reference_section_view
	str	x0, [sp, #80]                   ; data section

	ldr	x0, [sp, #24]
	mov	x1, #2007
	mov	w2, #1
	bl	_asm_create_reference_section_view
	str	x0, [sp, #88]                   ; tabs/tables section

	ldr	x0, [sp, #24]
	mov	x1, #2008
	mov	w2, #1
	bl	_asm_create_reference_section_view
	str	x0, [sp, #96]                   ; split/outline section

	ldr	x0, [sp, #24]
	mov	x1, #2009
	mov	w2, #1
	bl	_asm_create_reference_section_view
	str	x0, [sp, #112]                  ; clipboard/drag section

	ldr	x0, [sp, #24]
	mov	x1, #2010
	mov	w2, #1
	bl	_asm_create_reference_section_view
	str	x0, [sp, #120]                  ; custom-view section

	ldr	x0, [sp, #24]
	mov	x1, #2011
	mov	w2, #1
	bl	_asm_create_reference_section_view
	str	x0, [sp, #104]                  ; layout/web section

	ldr	x0, [sp, #24]
	mov	x1, #2012
	mov	w2, #1
	bl	_asm_create_reference_section_view
	str	x0, [sp, #128]                  ; collection/popover section

	ldr	x0, [sp, #24]
	mov	x1, #2013
	mov	w2, #1
	bl	_asm_create_reference_section_view
	str	x0, [sp, #136]                  ; drag/validation section

	ldr	x0, [sp, #24]
	mov	x1, #2014
	mov	w2, #1
	bl	_asm_create_reference_section_view
	str	x0, [sp, #144]                  ; status/image section

	ldr	x0, [sp]
	ldr	x1, [sp, #24]
	bl	_asm_build_sidebar_section

	ldr	x0, [sp, #24]
	bl	_asm_build_header_section

	ldr	x0, [sp, #40]
	bl	_asm_build_fields_gallery_section

	ldr	x0, [sp, #48]
	bl	_asm_build_controls_gallery_section

	ldr	x0, [sp, #56]
	bl	_asm_build_pickers_section

	ldr	x0, [sp]
	ldr	x1, [sp, #64]
	bl	_asm_build_dialogs_section

	ldr	x0, [sp, #80]
	bl	_asm_build_data_section

	ldr	x0, [sp]
	ldr	x1, [sp, #88]
	bl	_asm_build_tabs_tables_section

	ldr	x0, [sp]
	ldr	x1, [sp, #96]
	bl	_asm_build_split_outline_section

	ldr	x0, [sp]
	ldr	x1, [sp, #112]
	bl	_asm_build_clipboard_drag_section

	ldr	x0, [sp]
	ldr	x1, [sp, #120]
	bl	_asm_build_custom_view_section

	ldr	x0, [sp]
	ldr	x1, [sp, #104]
	bl	_asm_build_layout_web_section

	ldr	x0, [sp]
	ldr	x1, [sp, #128]
	bl	_asm_build_collection_popover_section

	ldr	x0, [sp]
	ldr	x1, [sp, #136]
	bl	_asm_build_drag_validation_section

	ldr	x0, [sp]
	ldr	x1, [sp, #144]
	bl	_asm_build_status_image_section

	ldr	x0, [sp]
	ldr	x1, [sp, #32]
	bl	_asm_build_interaction_section
	str	x0, [sp, #72]                   ; inputField

	ldr	x0, [sp]
	ldr	x1, [sp, #32]
	bl	_asm_build_status_section

	ldr	x0, [sp]
	ldr	x2, [sp, #8]
	bl	"-[DemoController buildMenuForApplication:]"

	ldr	x0, [sp]
	bl	_asm_make_reference_toolbar_for_controller
	str	x0, [sp, #152]                  ; toolbar

	ldr	x0, [sp, #16]
	ldr	x1, [sp, #152]
	bl	_asm_attach_toolbar_to_window

	ldr	x0, [sp, #16]
	mov	x2, #0
	bl	"_objc_msgSend$makeKeyAndOrderFront:"

	ldr	x0, [sp, #16]
	ldr	x2, [sp, #72]
	bl	"_objc_msgSend$makeFirstResponder:"

	ldr	x0, [sp, #8]
	mov	w2, #1
	bl	"_objc_msgSend$activateIgnoringOtherApps:"

	; The shell keeps these top-level views alive for the lifetime of the app.
	; That is slightly leakier than balancing every temporary retain, but it is
	; far safer for a long-lived reference app where several helpers return
	; objects through mixed retained/autoreleased Cocoa conventions.

	ldp	x29, x30, [sp, #208]
	add	sp, sp, #224
	ret
