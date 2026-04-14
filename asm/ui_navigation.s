; Action multiplexers and pane switching.
;
; Sidebar buttons, menu items, and dialog examples all route through the same
; small set of Objective-C action methods. Tags let one selector fan out to
; several behaviors without changing the generated controller metadata.
.section __TEXT,__text,regular,pure_instructions

.globl _asm_create_reference_section_view
.p2align 2
_asm_create_reference_section_view:
	sub	sp, sp, #112
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96

	str	x0, [sp, #8]                    ; content
	str	x1, [sp, #16]                   ; tag
	str	w2, [sp, #24]                   ; hidden

	ldr	x0, [sp, #8]
	bl	_objc_msgSend$bounds
	str	d0, [sp, #32]
	str	d1, [sp, #40]
	str	d2, [sp, #48]
	str	d3, [sp, #56]

	ASM_LOAD_CLASSREF x0, _asm_classref_NSView, x8
	bl	_objc_alloc

	ldr	d0, [sp, #32]
	ldr	d1, [sp, #40]
	ldr	d2, [sp, #48]
	ldr	d3, [sp, #56]
	bl	"_objc_msgSend$initWithFrame:"
	str	x0, [sp, #64]

	ldr	x0, [sp, #64]
	ldr	w2, [sp, #24]
	bl	"_objc_msgSend$setHidden:"

	ldr	x0, [sp, #8]
	ldr	x2, [sp, #64]
	bl	"_objc_msgSend$addSubview:"

	ldr	x0, [sp, #64]
	ldp	x29, x30, [sp, #96]
	add	sp, sp, #112
	ret

.globl _asm_show_reference_section
.p2align 2
_asm_show_reference_section:
	sub	sp, sp, #112
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96

	str	x0, [sp, #8]                    ; self
	str	x1, [sp, #16]                   ; selected pane tag

	ldr	x0, [sp, #8]
	bl	_objc_msgSend$window
	str	x0, [sp, #24]
	cbz	x0, Lshow_done

	ldr	x0, [sp, #24]
	bl	_objc_msgSend$contentView
	str	x0, [sp, #32]

	ldr	x0, [sp, #32]
	bl	_objc_msgSend$subviews
	str	x0, [sp, #40]

	; The switchable panes are appended to contentView in launch order and
	; occupy the first fourteen subview slots.
	ldr	x0, [sp, #40]
	mov	x2, #0
	bl	"_objc_msgSend$objectAtIndex:"
	mov	w2, #1
	ldr	x8, [sp, #16]
	cmp	x8, #2001
	b.ne	Lset_interactive
	mov	w2, #0
Lset_interactive:
	bl	"_objc_msgSend$setHidden:"

	ldr	x0, [sp, #40]
	mov	x2, #1
	bl	"_objc_msgSend$objectAtIndex:"
	mov	w2, #1
	ldr	x8, [sp, #16]
	cmp	x8, #2002
	b.ne	Lset_fields
	mov	w2, #0
Lset_fields:
	bl	"_objc_msgSend$setHidden:"

	ldr	x0, [sp, #40]
	mov	x2, #2
	bl	"_objc_msgSend$objectAtIndex:"
	mov	w2, #1
	ldr	x8, [sp, #16]
	cmp	x8, #2003
	b.ne	Lset_controls
	mov	w2, #0
Lset_controls:
	bl	"_objc_msgSend$setHidden:"

	ldr	x0, [sp, #40]
	mov	x2, #3
	bl	"_objc_msgSend$objectAtIndex:"
	mov	w2, #1
	ldr	x8, [sp, #16]
	cmp	x8, #2004
	b.ne	Lset_pickers
	mov	w2, #0
Lset_pickers:
	bl	"_objc_msgSend$setHidden:"

	ldr	x0, [sp, #40]
	mov	x2, #4
	bl	"_objc_msgSend$objectAtIndex:"
	mov	w2, #1
	ldr	x8, [sp, #16]
	cmp	x8, #2005
	b.ne	Lset_dialogs
	mov	w2, #0
Lset_dialogs:
	bl	"_objc_msgSend$setHidden:"

	ldr	x0, [sp, #40]
	mov	x2, #5
	bl	"_objc_msgSend$objectAtIndex:"
	mov	w2, #1
	ldr	x8, [sp, #16]
	cmp	x8, #2006
	b.ne	Lset_data
	mov	w2, #0
Lset_data:
	bl	"_objc_msgSend$setHidden:"

	ldr	x0, [sp, #40]
	mov	x2, #6
	bl	"_objc_msgSend$objectAtIndex:"
	mov	w2, #1
	ldr	x8, [sp, #16]
	cmp	x8, #2007
	b.ne	Lset_tabs_tables
	mov	w2, #0
Lset_tabs_tables:
	bl	"_objc_msgSend$setHidden:"

	ldr	x0, [sp, #40]
	mov	x2, #7
	bl	"_objc_msgSend$objectAtIndex:"
	mov	w2, #1
	ldr	x8, [sp, #16]
	cmp	x8, #2008
	b.ne	Lset_split_outline
	mov	w2, #0
Lset_split_outline:
	bl	"_objc_msgSend$setHidden:"

	ldr	x0, [sp, #40]
	mov	x2, #8
	bl	"_objc_msgSend$objectAtIndex:"
	mov	w2, #1
	ldr	x8, [sp, #16]
	cmp	x8, #2009
	b.ne	Lset_clipboard_drag
	mov	w2, #0
Lset_clipboard_drag:
	bl	"_objc_msgSend$setHidden:"

	ldr	x0, [sp, #40]
	mov	x2, #9
	bl	"_objc_msgSend$objectAtIndex:"
	mov	w2, #1
	ldr	x8, [sp, #16]
	cmp	x8, #2010
	b.ne	Lset_custom_view
	mov	w2, #0
Lset_custom_view:
	bl	"_objc_msgSend$setHidden:"

	ldr	x0, [sp, #40]
	mov	x2, #10
	bl	"_objc_msgSend$objectAtIndex:"
	mov	w2, #1
	ldr	x8, [sp, #16]
	cmp	x8, #2011
	b.ne	Lset_layout_web
	mov	w2, #0
Lset_layout_web:
	bl	"_objc_msgSend$setHidden:"

	ldr	x0, [sp, #40]
	mov	x2, #11
	bl	"_objc_msgSend$objectAtIndex:"
	mov	w2, #1
	ldr	x8, [sp, #16]
	cmp	x8, #2012
	b.ne	Lset_collection_popover
	mov	w2, #0
Lset_collection_popover:
	bl	"_objc_msgSend$setHidden:"

	ldr	x0, [sp, #40]
	mov	x2, #12
	bl	"_objc_msgSend$objectAtIndex:"
	mov	w2, #1
	ldr	x8, [sp, #16]
	cmp	x8, #2013
	b.ne	Lset_drag_validation
	mov	w2, #0
Lset_drag_validation:
	bl	"_objc_msgSend$setHidden:"

	ldr	x0, [sp, #40]
	mov	x2, #13
	bl	"_objc_msgSend$objectAtIndex:"
	mov	w2, #1
	ldr	x8, [sp, #16]
	cmp	x8, #2014
	b.ne	Lset_status_image
	mov	w2, #0
Lset_status_image:
	bl	"_objc_msgSend$setHidden:"

	ldr	x8, [sp, #16]
	cmp	x8, #2001
	b.ne	Lshow_done

	ldr	x0, [sp, #8]
	bl	_objc_msgSend$inputField
	str	x0, [sp, #40]
	cbz	x0, Lshow_done

	ldr	x0, [sp, #24]
	ldr	x2, [sp, #40]
	bl	"_objc_msgSend$makeFirstResponder:"

Lshow_done:
	ldp	x29, x30, [sp, #96]
	add	sp, sp, #112
	ret

.globl _asm_maybe_handle_sidebar_action
.p2align 2
_asm_maybe_handle_sidebar_action:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48

	str	x0, [sp, #8]                    ; self
	str	x2, [sp, #16]                   ; sender
	str	x3, [sp, #24]                   ; expected button tag
	str	x4, [sp, #32]                   ; selected pane tag

	ldr	x0, [sp, #16]
	cbz	x0, Lsidebar_not_handled
	bl	_objc_msgSend$tag
	ldr	x8, [sp, #24]
	cmp	x0, x8
	b.ne	Lsidebar_not_handled

	ldr	x0, [sp, #8]
	ldr	x1, [sp, #32]
	bl	_asm_show_reference_section
	mov	w0, #1
	b	Lsidebar_done

Lsidebar_not_handled:
	mov	w0, #0

Lsidebar_done:
	ldp	x29, x30, [sp, #48]
	add	sp, sp, #64
	ret

.globl _asm_echo_pressed
.p2align 2
_asm_echo_pressed:
	sub	sp, sp, #96
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80

	str	x0, [sp, #8]                    ; self
	str	x2, [sp, #16]                   ; sender

	; Pane switching shares the same Objective-C action as the live Echo button.
	ldr	x0, [sp, #8]
	ldr	x2, [sp, #16]
	mov	x3, #1001
	mov	x4, #2001
	bl	_asm_maybe_handle_sidebar_action
	cbnz	w0, Lecho_done

	ldr	x0, [sp, #8]
	ldr	x2, [sp, #16]
	mov	x3, #1004
	mov	x4, #2004
	bl	_asm_maybe_handle_sidebar_action
	cbnz	w0, Lecho_done

	ldr	x0, [sp, #8]
	ldr	x2, [sp, #16]
	mov	x3, #1007
	mov	x4, #2007
	bl	_asm_maybe_handle_sidebar_action
	cbnz	w0, Lecho_done

	ldr	x0, [sp, #8]
	ldr	x2, [sp, #16]
	mov	x3, #1010
	mov	x4, #2010
	bl	_asm_maybe_handle_sidebar_action
	cbnz	w0, Lecho_done

	ldr	x0, [sp, #8]
	ldr	x2, [sp, #16]
	mov	x3, #1012
	mov	x4, #2012
	bl	_asm_maybe_handle_sidebar_action
	cbnz	w0, Lecho_done

	ldr	x0, [sp, #16]
	cbz	x0, Lecho_runtime
	bl	_objc_msgSend$tag
	cmp	x0, #1101
	b.ne	Lecho_runtime
	ldr	x0, [sp, #8]
	bl	_objc_msgSend$window
	bl	_asm_show_reference_alert_sheet
	b	Lecho_done

Lecho_runtime:
	ldr	x0, [sp, #8]
	bl	_objc_msgSend$inputField
	str	x0, [sp, #24]
	cbz	x0, Lecho_done

	ldr	x0, [sp, #24]
	bl	_objc_msgSend$stringValue
	str	x0, [sp, #32]

	ldr	x0, [sp, #32]
	bl	_objc_msgSend$length
	cbnz	x0, Lecho_format

	ldr	x0, [sp, #8]
	bl	_objc_msgSend$echoLabel
	str	x0, [sp, #40]
	ldr	x0, [sp, #40]
	ASM_LOAD_CFSTRING x2, _asm_cfstr_echo_label, x8
	bl	"_objc_msgSend$setStringValue:"
	b	Lecho_done

Lecho_format:
	ASM_LOAD_CLASSREF x0, _asm_classref_NSString, x8
	ldr	x8, [sp, #32]
	str	x8, [sp]
	ASM_LOAD_CFSTRING x2, _asm_cfstr_echo_format, x9
	bl	"_objc_msgSend$stringWithFormat:"
	str	x0, [sp, #48]

	ldr	x0, [sp, #8]
	bl	_objc_msgSend$echoLabel
	str	x0, [sp, #56]
	ldr	x0, [sp, #56]
	ldr	x2, [sp, #48]
	bl	"_objc_msgSend$setStringValue:"

Lecho_done:
	ldp	x29, x30, [sp, #80]
	add	sp, sp, #96
	ret

.globl _asm_count_pressed
.p2align 2
_asm_count_pressed:
	sub	sp, sp, #96
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80

	str	x0, [sp, #8]                    ; self
	str	x2, [sp, #16]                   ; sender

	; Pane switching shares the same Objective-C action as the live Count button.
	ldr	x0, [sp, #8]
	ldr	x2, [sp, #16]
	mov	x3, #1002
	mov	x4, #2002
	bl	_asm_maybe_handle_sidebar_action
	cbnz	w0, Lcount_done

	ldr	x0, [sp, #8]
	ldr	x2, [sp, #16]
	mov	x3, #1005
	mov	x4, #2005
	bl	_asm_maybe_handle_sidebar_action
	cbnz	w0, Lcount_done

	ldr	x0, [sp, #8]
	ldr	x2, [sp, #16]
	mov	x3, #1008
	mov	x4, #2008
	bl	_asm_maybe_handle_sidebar_action
	cbnz	w0, Lcount_done

	ldr	x0, [sp, #8]
	ldr	x2, [sp, #16]
	mov	x3, #1009
	mov	x4, #2009
	bl	_asm_maybe_handle_sidebar_action
	cbnz	w0, Lcount_done

	ldr	x0, [sp, #8]
	ldr	x2, [sp, #16]
	mov	x3, #1013
	mov	x4, #2013
	bl	_asm_maybe_handle_sidebar_action
	cbnz	w0, Lcount_done

	ldr	x0, [sp, #16]
	cbz	x0, Lcount_runtime
	bl	_objc_msgSend$tag
	cmp	x0, #1102
	b.ne	Lcount_runtime
	ldr	x0, [sp, #8]
	bl	_objc_msgSend$window
	bl	_asm_show_reference_open_panel_sheet
	b	Lcount_done

Lcount_runtime:
	ldr	x0, [sp, #8]
	bl	_objc_msgSend$count
	add	x8, x0, #1
	str	x8, [sp, #24]

	ldr	x0, [sp, #8]
	ldr	x2, [sp, #24]
	bl	"_objc_msgSend$setCount:"

	ASM_LOAD_CLASSREF x0, _asm_classref_NSString, x8
	ldr	x8, [sp, #24]
	str	x8, [sp]
	ASM_LOAD_CFSTRING x2, _asm_cfstr_count_format, x9
	bl	"_objc_msgSend$stringWithFormat:"
	str	x0, [sp, #32]

	ldr	x0, [sp, #8]
	bl	_objc_msgSend$countLabel
	str	x0, [sp, #40]
	ldr	x0, [sp, #40]
	ldr	x2, [sp, #32]
	bl	"_objc_msgSend$setStringValue:"

Lcount_done:
	ldp	x29, x30, [sp, #80]
	add	sp, sp, #96
	ret

.globl _asm_reset_pressed
.p2align 2
_asm_reset_pressed:
	sub	sp, sp, #96
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80

	str	x0, [sp, #8]                    ; self
	str	x2, [sp, #16]                   ; sender

	; Pane switching shares the same Objective-C action as the live Reset button.
	ldr	x0, [sp, #8]
	ldr	x2, [sp, #16]
	mov	x3, #1003
	mov	x4, #2003
	bl	_asm_maybe_handle_sidebar_action
	cbnz	w0, Lreset_done

	ldr	x0, [sp, #8]
	ldr	x2, [sp, #16]
	mov	x3, #1006
	mov	x4, #2006
	bl	_asm_maybe_handle_sidebar_action
	cbnz	w0, Lreset_done

	ldr	x0, [sp, #8]
	ldr	x2, [sp, #16]
	mov	x3, #1011
	mov	x4, #2011
	bl	_asm_maybe_handle_sidebar_action
	cbnz	w0, Lreset_done

	ldr	x0, [sp, #8]
	ldr	x2, [sp, #16]
	mov	x3, #1014
	mov	x4, #2014
	bl	_asm_maybe_handle_sidebar_action
	cbnz	w0, Lreset_done

	ldr	x0, [sp, #16]
	cbz	x0, Lreset_runtime
	bl	_objc_msgSend$tag
	cmp	x0, #1103
	b.ne	Lreset_runtime
	ldr	x0, [sp, #8]
	bl	_objc_msgSend$window
	bl	_asm_show_reference_save_panel_sheet
	b	Lreset_done

Lreset_runtime:
	ldr	x0, [sp, #8]
	mov	x2, #0
	bl	"_objc_msgSend$setCount:"

	ldr	x0, [sp, #8]
	bl	_objc_msgSend$inputField
	str	x0, [sp, #24]
	cbz	x0, Lreset_labels
	ldr	x0, [sp, #24]
	ASM_LOAD_CFSTRING x2, _asm_cfstr_empty, x8
	bl	"_objc_msgSend$setStringValue:"

Lreset_labels:
	ldr	x0, [sp, #8]
	bl	_objc_msgSend$echoLabel
	str	x0, [sp, #32]
	ldr	x0, [sp, #32]
	ASM_LOAD_CFSTRING x2, _asm_cfstr_echo_label, x8
	bl	"_objc_msgSend$setStringValue:"

	ldr	x0, [sp, #8]
	bl	_objc_msgSend$countLabel
	str	x0, [sp, #40]
	ldr	x0, [sp, #40]
	ASM_LOAD_CFSTRING x2, _asm_cfstr_count_label, x8
	bl	"_objc_msgSend$setStringValue:"

Lreset_done:
	ldp	x29, x30, [sp, #80]
	add	sp, sp, #96
	ret
