; Split-view and outline-oriented AppKit builders.
;
; This module complements the tab/table examples with a hierarchical data view.
; It uses runtime-registered outline data-source methods plus a two-pane
; `NSSplitView` layout so future agents have a copyable example of:
; 1. setting up nested panes
; 2. feeding an `NSOutlineView` without generated Objective-C glue
; 3. using plain CFString objects as lightweight model items

.section __TEXT,__cstring,cstring_literals
_asm_cstr_sel_outline_numberOfChildrenOfItem:
	.asciz "outlineView:numberOfChildrenOfItem:"

_asm_cstr_sel_outline_isItemExpandable:
	.asciz "outlineView:isItemExpandable:"

_asm_cstr_sel_outline_child_ofItem:
	.asciz "outlineView:child:ofItem:"

_asm_cstr_sel_outline_objectValueForTableColumn_byItem:
	.asciz "outlineView:objectValueForTableColumn:byItem:"

_asm_cstr_type_outline_numberOfChildrenOfItem:
	.asciz "q@:@@"

_asm_cstr_type_outline_isItemExpandable:
	.asciz "c@:@@"

_asm_cstr_type_outline_child_ofItem:
	.asciz "@@:@q@"

_asm_cstr_type_outline_objectValueForTableColumn_byItem:
	.asciz "@@:@@@"

.section __TEXT,__text,regular,pure_instructions

.globl _asm_make_split_view
.p2align 2
_asm_make_split_view:
	sub	sp, sp, #80
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64

	str	d0, [sp, #8]
	str	d1, [sp, #16]
	str	d2, [sp, #24]
	str	d3, [sp, #32]

	ASM_LOAD_CLASSREF x0, _asm_classref_NSSplitView, x8
	bl	_objc_alloc

	ldr	d0, [sp, #8]
	ldr	d1, [sp, #16]
	ldr	d2, [sp, #24]
	ldr	d3, [sp, #32]
	bl	"_objc_msgSend$initWithFrame:"
	str	x0, [sp]

	; `setVertical:YES` creates side-by-side panes, which is the common reference
	; layout for inspectors, sidebars, and master/detail shells.
	ldr	x0, [sp]
	mov	w2, #1
	bl	"_objc_msgSend$setVertical:"

	ldr	x0, [sp]
	ldp	x29, x30, [sp, #64]
	add	sp, sp, #80
	b	_objc_autoreleaseReturnValue

.globl _asm_make_outline_scroll_view
.p2align 2
_asm_make_outline_scroll_view:
	sub	sp, sp, #144
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128

	str	x0, [sp, #8]                    ; controller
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
	str	x0, [sp, #48]

	ldr	x0, [sp, #48]
	mov	w2, #1
	bl	"_objc_msgSend$setHasVerticalScroller:"

	ldr	x0, [sp, #48]
	mov	w2, #0
	bl	"_objc_msgSend$setHasHorizontalScroller:"

	ldr	x0, [sp, #48]
	mov	x2, #2
	bl	"_objc_msgSend$setBorderType:"

	ldr	x0, [sp, #8]
	ASM_LOAD_RECT x8, _asm_rect_split_outline_view
	bl	_asm_make_outline_view
	str	x0, [sp, #56]

	ldr	x0, [sp, #48]
	ldr	x2, [sp, #56]
	bl	"_objc_msgSend$setDocumentView:"

	ldr	x0, [sp, #48]
	ldp	x29, x30, [sp, #128]
	add	sp, sp, #144
	b	_objc_autoreleaseReturnValue

.globl _asm_make_outline_text_scroll_view
.p2align 2
_asm_make_outline_text_scroll_view:
	sub	sp, sp, #128
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112

	str	x2, [sp, #8]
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
	str	x0, [sp, #48]

	ldr	x0, [sp, #48]
	mov	w2, #1
	bl	"_objc_msgSend$setHasVerticalScroller:"

	ldr	x0, [sp, #48]
	mov	w2, #0
	bl	"_objc_msgSend$setHasHorizontalScroller:"

	ldr	x0, [sp, #48]
	mov	x2, #2
	bl	"_objc_msgSend$setBorderType:"

	ASM_LOAD_RECT x8, _asm_rect_split_right_text
	ldr	x2, [sp, #8]
	bl	_asm_make_text_view
	str	x0, [sp, #56]

	ldr	x0, [sp, #48]
	ldr	x2, [sp, #56]
	bl	"_objc_msgSend$setDocumentView:"

	ldr	x0, [sp, #48]
	ldp	x29, x30, [sp, #112]
	add	sp, sp, #128
	b	_objc_autoreleaseReturnValue

.globl _asm_outline_number_of_children_imp
.p2align 2
_asm_outline_number_of_children_imp:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48

	str	x3, [sp, #8]                    ; item
	ldr	x8, [sp, #8]
	cbz	x8, Loutline_root_children

	ASM_LOAD_CFSTRING x9, _asm_cfstr_outline_group_app, x10
	cmp	x8, x9
	b.eq	Loutline_group_children
	ASM_LOAD_CFSTRING x9, _asm_cfstr_outline_group_views, x10
	cmp	x8, x9
	b.eq	Loutline_group_children
	ASM_LOAD_CFSTRING x9, _asm_cfstr_outline_group_events, x10
	cmp	x8, x9
	b.eq	Loutline_group_children

	mov	x0, #0
	b	Loutline_children_done

Loutline_root_children:
	mov	x0, #3
	b	Loutline_children_done

Loutline_group_children:
	mov	x0, #3

Loutline_children_done:
	ldp	x29, x30, [sp, #48]
	add	sp, sp, #64
	ret

.globl _asm_outline_is_item_expandable_imp
.p2align 2
_asm_outline_is_item_expandable_imp:
	str	x3, [sp, #-16]!
	ldr	x8, [sp]
	cbz	x8, Loutline_expandable_false

	ASM_LOAD_CFSTRING x9, _asm_cfstr_outline_group_app, x10
	cmp	x8, x9
	b.eq	Loutline_expandable_true
	ASM_LOAD_CFSTRING x9, _asm_cfstr_outline_group_views, x10
	cmp	x8, x9
	b.eq	Loutline_expandable_true
	ASM_LOAD_CFSTRING x9, _asm_cfstr_outline_group_events, x10
	cmp	x8, x9
	b.eq	Loutline_expandable_true

Loutline_expandable_false:
	mov	w0, #0
	add	sp, sp, #16
	ret

Loutline_expandable_true:
	mov	w0, #1
	add	sp, sp, #16
	ret

.globl _asm_outline_child_of_item_imp
.p2align 2
_asm_outline_child_of_item_imp:
	sub	sp, sp, #80
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64

	str	x3, [sp, #8]                    ; index
	str	x4, [sp, #16]                   ; item

	ldr	x8, [sp, #16]
	cbz	x8, Loutline_root_child

	ASM_LOAD_CFSTRING x9, _asm_cfstr_outline_group_app, x10
	cmp	x8, x9
	b.eq	Loutline_app_child
	ASM_LOAD_CFSTRING x9, _asm_cfstr_outline_group_views, x10
	cmp	x8, x9
	b.eq	Loutline_views_child
	ASM_LOAD_CFSTRING x9, _asm_cfstr_outline_group_events, x10
	cmp	x8, x9
	b.eq	Loutline_events_child

	ASM_LOAD_CFSTRING x0, _asm_cfstr_empty, x9
	b	Loutline_child_done

Loutline_root_child:
	ldr	x8, [sp, #8]
	cmp	x8, #0
	b.eq	Loutline_root_app
	cmp	x8, #1
	b.eq	Loutline_root_views
	ASM_LOAD_CFSTRING x0, _asm_cfstr_outline_group_events, x9
	b	Loutline_child_done

Loutline_root_app:
	ASM_LOAD_CFSTRING x0, _asm_cfstr_outline_group_app, x9
	b	Loutline_child_done

Loutline_root_views:
	ASM_LOAD_CFSTRING x0, _asm_cfstr_outline_group_views, x9
	b	Loutline_child_done

Loutline_app_child:
	ldr	x8, [sp, #8]
	cmp	x8, #0
	b.eq	Loutline_app_child_1
	cmp	x8, #1
	b.eq	Loutline_app_child_2
	ASM_LOAD_CFSTRING x0, _asm_cfstr_terminate_selector, x9
	b	Loutline_child_done

Loutline_app_child_1:
	ASM_LOAD_CFSTRING x0, _asm_cfstr_tabs_row_1_selector, x9
	b	Loutline_child_done

Loutline_app_child_2:
	ASM_LOAD_CFSTRING x0, _asm_cfstr_run_selector, x9
	b	Loutline_child_done

Loutline_views_child:
	ldr	x8, [sp, #8]
	cmp	x8, #0
	b.eq	Loutline_views_child_1
	cmp	x8, #1
	b.eq	Loutline_views_child_2
	ASM_LOAD_CFSTRING x0, _asm_cfstr_set_title_selector, x9
	b	Loutline_child_done

Loutline_views_child_1:
	ASM_LOAD_CFSTRING x0, _asm_cfstr_tabs_row_2_selector, x9
	b	Loutline_child_done

Loutline_views_child_2:
	ASM_LOAD_CFSTRING x0, _asm_cfstr_tabs_row_3_selector, x9
	b	Loutline_child_done

Loutline_events_child:
	ldr	x8, [sp, #8]
	cmp	x8, #0
	b.eq	Loutline_events_child_1
	cmp	x8, #1
	b.eq	Loutline_events_child_2
	ASM_LOAD_CFSTRING x0, _asm_cfstr_set_action_selector, x9
	b	Loutline_child_done

Loutline_events_child_1:
	ASM_LOAD_CFSTRING x0, _asm_cfstr_tabs_row_4_selector, x9
	b	Loutline_child_done

Loutline_events_child_2:
	ASM_LOAD_CFSTRING x0, _asm_cfstr_set_target_selector, x9

Loutline_child_done:
	ldp	x29, x30, [sp, #64]
	add	sp, sp, #80
	ret

.globl _asm_outline_object_value_imp
.p2align 2
_asm_outline_object_value_imp:
	mov	x0, x4
	ret

.globl _asm_register_outline_methods
.p2align 2
_asm_register_outline_methods:
	sub	sp, sp, #160
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144

	ASM_LOAD_CLASSREF x0, _asm_classref_DemoController, x8
	str	x0, [sp, #8]

	adrp	x0, _asm_cstr_sel_outline_numberOfChildrenOfItem@PAGE
	add	x0, x0, _asm_cstr_sel_outline_numberOfChildrenOfItem@PAGEOFF
	bl	_sel_registerName
	str	x0, [sp, #16]

	ldr	x0, [sp, #8]
	ldr	x1, [sp, #16]
	adrp	x2, _asm_outline_number_of_children_imp@PAGE
	add	x2, x2, _asm_outline_number_of_children_imp@PAGEOFF
	adrp	x3, _asm_cstr_type_outline_numberOfChildrenOfItem@PAGE
	add	x3, x3, _asm_cstr_type_outline_numberOfChildrenOfItem@PAGEOFF
	bl	_class_addMethod

	adrp	x0, _asm_cstr_sel_outline_isItemExpandable@PAGE
	add	x0, x0, _asm_cstr_sel_outline_isItemExpandable@PAGEOFF
	bl	_sel_registerName
	str	x0, [sp, #24]

	ldr	x0, [sp, #8]
	ldr	x1, [sp, #24]
	adrp	x2, _asm_outline_is_item_expandable_imp@PAGE
	add	x2, x2, _asm_outline_is_item_expandable_imp@PAGEOFF
	adrp	x3, _asm_cstr_type_outline_isItemExpandable@PAGE
	add	x3, x3, _asm_cstr_type_outline_isItemExpandable@PAGEOFF
	bl	_class_addMethod

	adrp	x0, _asm_cstr_sel_outline_child_ofItem@PAGE
	add	x0, x0, _asm_cstr_sel_outline_child_ofItem@PAGEOFF
	bl	_sel_registerName
	str	x0, [sp, #32]

	ldr	x0, [sp, #8]
	ldr	x1, [sp, #32]
	adrp	x2, _asm_outline_child_of_item_imp@PAGE
	add	x2, x2, _asm_outline_child_of_item_imp@PAGEOFF
	adrp	x3, _asm_cstr_type_outline_child_ofItem@PAGE
	add	x3, x3, _asm_cstr_type_outline_child_ofItem@PAGEOFF
	bl	_class_addMethod

	adrp	x0, _asm_cstr_sel_outline_objectValueForTableColumn_byItem@PAGE
	add	x0, x0, _asm_cstr_sel_outline_objectValueForTableColumn_byItem@PAGEOFF
	bl	_sel_registerName
	str	x0, [sp, #40]

	ldr	x0, [sp, #8]
	ldr	x1, [sp, #40]
	adrp	x2, _asm_outline_object_value_imp@PAGE
	add	x2, x2, _asm_outline_object_value_imp@PAGEOFF
	adrp	x3, _asm_cstr_type_outline_objectValueForTableColumn_byItem@PAGE
	add	x3, x3, _asm_cstr_type_outline_objectValueForTableColumn_byItem@PAGEOFF
	bl	_class_addMethod

	ldp	x29, x30, [sp, #144]
	add	sp, sp, #160
	ret

.globl _asm_make_outline_view
.p2align 2
_asm_make_outline_view:
	sub	sp, sp, #144
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128

	str	x0, [sp, #8]                    ; controller
	str	d0, [sp, #16]
	str	d1, [sp, #24]
	str	d2, [sp, #32]
	str	d3, [sp, #40]

	ASM_LOAD_CLASSREF x0, _asm_classref_NSOutlineView, x8
	bl	_objc_alloc

	ldr	d0, [sp, #16]
	ldr	d1, [sp, #24]
	ldr	d2, [sp, #32]
	ldr	d3, [sp, #40]
	bl	"_objc_msgSend$initWithFrame:"
	str	x0, [sp, #48]

	ASM_LOAD_CFSTRING x0, _asm_cfstr_tabs_column_selector_id, x8
	ASM_LOAD_CFSTRING x1, _asm_cfstr_tabs_column_selector_title, x9
	ASM_LOAD_DOUBLE d0, _asm_value_table_column_selector_width, x10
	bl	_asm_make_table_column
	str	x0, [sp, #56]

	ldr	x0, [sp, #48]
	ldr	x2, [sp, #56]
	bl	"_objc_msgSend$addTableColumn:"

	ldr	x0, [sp, #48]
	ldr	x2, [sp, #56]
	bl	"_objc_msgSend$setOutlineTableColumn:"

	ldr	x0, [sp, #48]
	mov	x2, #0
	bl	"_objc_msgSend$setHeaderView:"

	ldr	x0, [sp, #48]
	ldr	x2, [sp, #8]
	bl	"_objc_msgSend$setDataSource:"

	ldr	x0, [sp, #48]
	bl	_objc_msgSend$reloadData

	; Expand the three top-level groups so the hierarchy is visible immediately.
	ldr	x0, [sp, #48]
	ASM_LOAD_CFSTRING x2, _asm_cfstr_outline_group_app, x8
	mov	w3, #1
	bl	"_objc_msgSend$expandItem:expandChildren:"

	ldr	x0, [sp, #48]
	ASM_LOAD_CFSTRING x2, _asm_cfstr_outline_group_views, x8
	mov	w3, #1
	bl	"_objc_msgSend$expandItem:expandChildren:"

	ldr	x0, [sp, #48]
	ASM_LOAD_CFSTRING x2, _asm_cfstr_outline_group_events, x8
	mov	w3, #1
	bl	"_objc_msgSend$expandItem:expandChildren:"

	ldr	x0, [sp, #48]
	ldp	x29, x30, [sp, #128]
	add	sp, sp, #144
	b	_objc_autoreleaseReturnValue

.globl _asm_build_split_outline_section
.p2align 2
_asm_build_split_outline_section:
	sub	sp, sp, #176
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160

	str	x0, [sp, #8]                    ; controller
	str	x1, [sp, #16]                   ; content

	bl	_asm_register_outline_methods

	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_split_title
	ASM_LOAD_CFSTRING x2, _asm_cfstr_split_title, x9
	bl	_asm_make_label
	str	x0, [sp, #24]

	ASM_LOAD_CLASSREF x0, _asm_classref_NSFont, x8
	ASM_LOAD_DOUBLE d0, _asm_size_section_font, x9
	bl	"_objc_msgSend$boldSystemFontOfSize:"
	str	x0, [sp, #32]

	ldr	x0, [sp, #24]
	ldr	x2, [sp, #32]
	bl	"_objc_msgSend$setFont:"

	ldr	x0, [sp, #16]
	ldr	x2, [sp, #24]
	bl	"_objc_msgSend$addSubview:"

	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_split_note
	ASM_LOAD_CFSTRING x2, _asm_cfstr_split_note, x9
	bl	_asm_make_label
	str	x0, [sp, #40]
	ldr	x0, [sp, #16]
	ldr	x2, [sp, #40]
	bl	"_objc_msgSend$addSubview:"

	ASM_LOAD_RECT x8, _asm_rect_split_view
	bl	_asm_make_split_view
	str	x0, [sp, #48]

	ASM_LOAD_RECT x8, _asm_rect_split_left_root
	bl	_asm_make_plain_view
	str	x0, [sp, #56]

	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_split_left_note
	ASM_LOAD_CFSTRING x2, _asm_cfstr_split_left_note, x9
	bl	_asm_make_label
	str	x0, [sp, #64]
	ldr	x0, [sp, #56]
	ldr	x2, [sp, #64]
	bl	"_objc_msgSend$addSubview:"

	ldr	x0, [sp, #8]
	ASM_LOAD_RECT x8, _asm_rect_split_outline_scroll
	bl	_asm_make_outline_scroll_view
	str	x0, [sp, #72]
	ldr	x0, [sp, #56]
	ldr	x2, [sp, #72]
	bl	"_objc_msgSend$addSubview:"

	ASM_LOAD_RECT x8, _asm_rect_split_right_root
	bl	_asm_make_plain_view
	str	x0, [sp, #80]

	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_split_right_note
	ASM_LOAD_CFSTRING x2, _asm_cfstr_split_right_note, x9
	bl	_asm_make_label
	str	x0, [sp, #88]
	ldr	x0, [sp, #80]
	ldr	x2, [sp, #88]
	bl	"_objc_msgSend$addSubview:"

	ASM_LOAD_RECT x8, _asm_rect_split_right_scroll
	ASM_LOAD_CFSTRING x2, _asm_cfstr_split_right_text, x9
	bl	_asm_make_outline_text_scroll_view
	str	x0, [sp, #96]
	ldr	x0, [sp, #80]
	ldr	x2, [sp, #96]
	bl	"_objc_msgSend$addSubview:"

	ldr	x0, [sp, #48]
	ldr	x2, [sp, #56]
	bl	"_objc_msgSend$addSubview:"

	ldr	x0, [sp, #48]
	ldr	x2, [sp, #80]
	bl	"_objc_msgSend$addSubview:"

	ldr	x0, [sp, #48]
	bl	_objc_msgSend$adjustSubviews

	ldr	x0, [sp, #16]
	ldr	x2, [sp, #48]
	bl	"_objc_msgSend$addSubview:"

	ldp	x29, x30, [sp, #160]
	add	sp, sp, #176
	ret
