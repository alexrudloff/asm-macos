; Tab and table-oriented AppKit builders.
;
; `NSTabView` is straightforward to build directly from assembly, but
; `NSTableView` needs Objective-C data-source methods. This module demonstrates
; one practical pattern for reference apps: register the required methods onto
; `DemoController` at runtime with `class_addMethod`, then point the table view
; back at the controller as its data source.

.section __TEXT,__cstring,cstring_literals
_asm_cstr_sel_numberOfRowsInTableView:
	.asciz "numberOfRowsInTableView:"

_asm_cstr_sel_tableView_objectValueForTableColumn_row:
	.asciz "tableView:objectValueForTableColumn:row:"

_asm_cstr_type_numberOfRowsInTableView:
	.asciz "q@:@"

_asm_cstr_type_tableView_objectValueForTableColumn_row:
	.asciz "@@:@@q"

.section __TEXT,__text,regular,pure_instructions

.globl _asm_make_plain_view
.p2align 2
_asm_make_plain_view:
	sub	sp, sp, #80
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64

	str	d0, [sp, #8]
	str	d1, [sp, #16]
	str	d2, [sp, #24]
	str	d3, [sp, #32]

	ASM_LOAD_CLASSREF x0, _asm_classref_NSView, x8
	bl	_objc_alloc

	ldr	d0, [sp, #8]
	ldr	d1, [sp, #16]
	ldr	d2, [sp, #24]
	ldr	d3, [sp, #32]
	bl	"_objc_msgSend$initWithFrame:"

	ldp	x29, x30, [sp, #64]
	add	sp, sp, #80
	b	_objc_autoreleaseReturnValue

.globl _asm_make_tab_view
.p2align 2
_asm_make_tab_view:
	sub	sp, sp, #80
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64

	str	d0, [sp, #8]
	str	d1, [sp, #16]
	str	d2, [sp, #24]
	str	d3, [sp, #32]

	ASM_LOAD_CLASSREF x0, _asm_classref_NSTabView, x8
	bl	_objc_alloc

	ldr	d0, [sp, #8]
	ldr	d1, [sp, #16]
	ldr	d2, [sp, #24]
	ldr	d3, [sp, #32]
	bl	"_objc_msgSend$initWithFrame:"

	ldp	x29, x30, [sp, #64]
	add	sp, sp, #80
	b	_objc_autoreleaseReturnValue

.globl _asm_make_tab_item
.p2align 2
_asm_make_tab_item:
	sub	sp, sp, #96
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80

	str	x0, [sp, #8]                    ; identifier
	str	x1, [sp, #16]                   ; label
	str	x2, [sp, #24]                   ; view

	ASM_LOAD_CLASSREF x0, _asm_classref_NSTabViewItem, x8
	bl	_objc_alloc
	ldr	x2, [sp, #8]
	bl	"_objc_msgSend$initWithIdentifier:"
	str	x0, [sp]

	ldr	x0, [sp]
	ldr	x2, [sp, #16]
	bl	"_objc_msgSend$setLabel:"

	ldr	x0, [sp]
	ldr	x2, [sp, #24]
	bl	"_objc_msgSend$setView:"

	ldr	x0, [sp]
	ldp	x29, x30, [sp, #80]
	add	sp, sp, #96
	b	_objc_autoreleaseReturnValue

.globl _asm_make_text_scroll_view
.p2align 2
_asm_make_text_scroll_view:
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

	ASM_LOAD_RECT x8, _asm_rect_tabs_overview_text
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

.globl _asm_table_number_of_rows_imp
.p2align 2
_asm_table_number_of_rows_imp:
	mov	x0, #4
	ret

.globl _asm_table_object_value_imp
.p2align 2
_asm_table_object_value_imp:
	sub	sp, sp, #80
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64

	str	x3, [sp, #8]                    ; tableColumn
	str	x4, [sp, #16]                   ; row

	adrp	x8, _asm_table_column_slot_selector@PAGE
	ldr	x9, [x8, _asm_table_column_slot_selector@PAGEOFF]
	ldr	x10, [sp, #8]
	cmp	x10, x9
	b.eq	Ltable_selector_column

	adrp	x8, _asm_table_column_slot_role@PAGE
	ldr	x9, [x8, _asm_table_column_slot_role@PAGEOFF]
	cmp	x10, x9
	b.eq	Ltable_role_column

	ASM_LOAD_CFSTRING x0, _asm_cfstr_empty, x8
	b	Ltable_value_done

Ltable_selector_column:
	ldr	x8, [sp, #16]
	cmp	x8, #0
	b.eq	Lrow_selector_1
	cmp	x8, #1
	b.eq	Lrow_selector_2
	cmp	x8, #2
	b.eq	Lrow_selector_3
	ASM_LOAD_CFSTRING x0, _asm_cfstr_tabs_row_4_selector, x9
	b	Ltable_value_done

Lrow_selector_1:
	ASM_LOAD_CFSTRING x0, _asm_cfstr_tabs_row_1_selector, x9
	b	Ltable_value_done

Lrow_selector_2:
	ASM_LOAD_CFSTRING x0, _asm_cfstr_tabs_row_2_selector, x9
	b	Ltable_value_done

Lrow_selector_3:
	ASM_LOAD_CFSTRING x0, _asm_cfstr_tabs_row_3_selector, x9
	b	Ltable_value_done

Ltable_role_column:
	ldr	x8, [sp, #16]
	cmp	x8, #0
	b.eq	Lrow_role_1
	cmp	x8, #1
	b.eq	Lrow_role_2
	cmp	x8, #2
	b.eq	Lrow_role_3
	ASM_LOAD_CFSTRING x0, _asm_cfstr_tabs_row_4_role, x9
	b	Ltable_value_done

Lrow_role_1:
	ASM_LOAD_CFSTRING x0, _asm_cfstr_tabs_row_1_role, x9
	b	Ltable_value_done

Lrow_role_2:
	ASM_LOAD_CFSTRING x0, _asm_cfstr_tabs_row_2_role, x9
	b	Ltable_value_done

Lrow_role_3:
	ASM_LOAD_CFSTRING x0, _asm_cfstr_tabs_row_3_role, x9

Ltable_value_done:
	ldp	x29, x30, [sp, #64]
	add	sp, sp, #80
	ret

.globl _asm_register_table_methods
.p2align 2
_asm_register_table_methods:
	sub	sp, sp, #112
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96

	ASM_LOAD_CLASSREF x0, _asm_classref_DemoController, x8
	str	x0, [sp, #8]                    ; DemoController class

	adrp	x0, _asm_cstr_sel_numberOfRowsInTableView@PAGE
	add	x0, x0, _asm_cstr_sel_numberOfRowsInTableView@PAGEOFF
	bl	_sel_registerName
	str	x0, [sp, #16]

	ldr	x0, [sp, #8]
	ldr	x1, [sp, #16]
	adrp	x2, _asm_table_number_of_rows_imp@PAGE
	add	x2, x2, _asm_table_number_of_rows_imp@PAGEOFF
	adrp	x3, _asm_cstr_type_numberOfRowsInTableView@PAGE
	add	x3, x3, _asm_cstr_type_numberOfRowsInTableView@PAGEOFF
	bl	_class_addMethod

	adrp	x0, _asm_cstr_sel_tableView_objectValueForTableColumn_row@PAGE
	add	x0, x0, _asm_cstr_sel_tableView_objectValueForTableColumn_row@PAGEOFF
	bl	_sel_registerName
	str	x0, [sp, #24]

	ldr	x0, [sp, #8]
	ldr	x1, [sp, #24]
	adrp	x2, _asm_table_object_value_imp@PAGE
	add	x2, x2, _asm_table_object_value_imp@PAGEOFF
	adrp	x3, _asm_cstr_type_tableView_objectValueForTableColumn_row@PAGE
	add	x3, x3, _asm_cstr_type_tableView_objectValueForTableColumn_row@PAGEOFF
	bl	_class_addMethod

	ldp	x29, x30, [sp, #96]
	add	sp, sp, #112
	ret

.globl _asm_make_table_column
.p2align 2
_asm_make_table_column:
	sub	sp, sp, #96
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80

	str	x0, [sp, #8]                    ; identifier
	str	x1, [sp, #16]                   ; title
	str	d0, [sp, #24]                   ; width

	ASM_LOAD_CLASSREF x0, _asm_classref_NSTableColumn, x8
	bl	_objc_alloc
	ldr	x2, [sp, #8]
	bl	"_objc_msgSend$initWithIdentifier:"
	str	x0, [sp]

	ldr	x0, [sp]
	ldr	x2, [sp, #16]
	bl	"_objc_msgSend$setTitle:"

	ldr	x0, [sp]
	ldr	d0, [sp, #24]
	bl	"_objc_msgSend$setWidth:"

	ldr	x0, [sp]
	ldp	x29, x30, [sp, #80]
	add	sp, sp, #96
	b	_objc_autoreleaseReturnValue

.globl _asm_make_table_view
.p2align 2
_asm_make_table_view:
	sub	sp, sp, #160
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144

	str	x0, [sp, #8]                    ; controller
	str	d0, [sp, #16]
	str	d1, [sp, #24]
	str	d2, [sp, #32]
	str	d3, [sp, #40]

	ASM_LOAD_CLASSREF x0, _asm_classref_NSTableView, x8
	bl	_objc_alloc

	ldr	d0, [sp, #16]
	ldr	d1, [sp, #24]
	ldr	d2, [sp, #32]
	ldr	d3, [sp, #40]
	bl	"_objc_msgSend$initWithFrame:"
	str	x0, [sp, #48]

	ldr	x0, [sp, #48]
	mov	w2, #1
	bl	"_objc_msgSend$setUsesAlternatingRowBackgroundColors:"

	ASM_LOAD_CFSTRING x0, _asm_cfstr_tabs_column_selector_id, x8
	ASM_LOAD_CFSTRING x1, _asm_cfstr_tabs_column_selector_title, x9
	ASM_LOAD_DOUBLE d0, _asm_value_table_column_selector_width, x10
	bl	_asm_make_table_column
	str	x0, [sp, #56]
	adrp	x9, _asm_table_column_slot_selector@PAGE
	str	x0, [x9, _asm_table_column_slot_selector@PAGEOFF]

	ASM_LOAD_CFSTRING x0, _asm_cfstr_tabs_column_role_id, x8
	ASM_LOAD_CFSTRING x1, _asm_cfstr_tabs_column_role_title, x9
	ASM_LOAD_DOUBLE d0, _asm_value_table_column_role_width, x10
	bl	_asm_make_table_column
	str	x0, [sp, #64]
	adrp	x9, _asm_table_column_slot_role@PAGE
	str	x0, [x9, _asm_table_column_slot_role@PAGEOFF]

	ldr	x0, [sp, #48]
	ldr	x2, [sp, #56]
	bl	"_objc_msgSend$addTableColumn:"

	ldr	x0, [sp, #48]
	ldr	x2, [sp, #64]
	bl	"_objc_msgSend$addTableColumn:"

	ldr	x0, [sp, #48]
	ldr	x2, [sp, #8]
	bl	"_objc_msgSend$setDataSource:"

	ldr	x0, [sp, #48]
	bl	_objc_msgSend$reloadData

	ldr	x0, [sp, #48]
	ldp	x29, x30, [sp, #144]
	add	sp, sp, #160
	b	_objc_autoreleaseReturnValue

.globl _asm_make_table_scroll_view
.p2align 2
_asm_make_table_scroll_view:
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
	ASM_LOAD_RECT x8, _asm_rect_tabs_table_view
	bl	_asm_make_table_view
	str	x0, [sp, #56]

	ldr	x0, [sp, #48]
	ldr	x2, [sp, #56]
	bl	"_objc_msgSend$setDocumentView:"

	ldr	x0, [sp, #48]
	ldp	x29, x30, [sp, #128]
	add	sp, sp, #144
	b	_objc_autoreleaseReturnValue

.globl _asm_build_tabs_tables_section
.p2align 2
_asm_build_tabs_tables_section:
	sub	sp, sp, #176
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160

	str	x0, [sp, #8]                    ; controller
	str	x1, [sp, #16]                   ; content

	bl	_asm_register_table_methods

	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_tabs_title
	ASM_LOAD_CFSTRING x2, _asm_cfstr_tabs_title, x9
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
	ASM_LOAD_RECT x8, _asm_rect_tabs_note
	ASM_LOAD_CFSTRING x2, _asm_cfstr_tabs_note, x9
	bl	_asm_make_label
	str	x0, [sp, #40]
	ldr	x0, [sp, #16]
	ldr	x2, [sp, #40]
	bl	"_objc_msgSend$addSubview:"

	ASM_LOAD_RECT x8, _asm_rect_tabs_tabview
	bl	_asm_make_tab_view
	str	x0, [sp, #48]

	; First tab: explanatory text showing why the nested tab view exists.
	ASM_LOAD_RECT x8, _asm_rect_tabs_overview_root
	bl	_asm_make_plain_view
	str	x0, [sp, #56]

	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_tabs_overview_note
	ASM_LOAD_CFSTRING x2, _asm_cfstr_tabs_overview_note, x9
	bl	_asm_make_label
	str	x0, [sp, #64]
	ldr	x0, [sp, #56]
	ldr	x2, [sp, #64]
	bl	"_objc_msgSend$addSubview:"

	ASM_LOAD_RECT x8, _asm_rect_tabs_overview_scroll
	ASM_LOAD_CFSTRING x2, _asm_cfstr_tabs_overview_text, x9
	bl	_asm_make_text_scroll_view
	str	x0, [sp, #72]
	ldr	x0, [sp, #56]
	ldr	x2, [sp, #72]
	bl	"_objc_msgSend$addSubview:"

	ASM_LOAD_CFSTRING x0, _asm_cfstr_tabs_overview_tab, x8
	ASM_LOAD_CFSTRING x1, _asm_cfstr_tabs_overview_tab, x9
	ldr	x2, [sp, #56]
	bl	_asm_make_tab_item
	str	x0, [sp, #80]
	ldr	x0, [sp, #48]
	ldr	x2, [sp, #80]
	bl	"_objc_msgSend$addTabViewItem:"

	; Second tab: a live NSTableView backed by runtime-added data-source methods.
	ASM_LOAD_RECT x8, _asm_rect_tabs_table_root
	bl	_asm_make_plain_view
	str	x0, [sp, #88]

	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_tabs_table_note
	ASM_LOAD_CFSTRING x2, _asm_cfstr_tabs_table_note, x9
	bl	_asm_make_label
	str	x0, [sp, #96]
	ldr	x0, [sp, #88]
	ldr	x2, [sp, #96]
	bl	"_objc_msgSend$addSubview:"

	ldr	x0, [sp, #8]
	ASM_LOAD_RECT x8, _asm_rect_tabs_table_scroll
	bl	_asm_make_table_scroll_view
	str	x0, [sp, #104]
	ldr	x0, [sp, #88]
	ldr	x2, [sp, #104]
	bl	"_objc_msgSend$addSubview:"

	ASM_LOAD_CFSTRING x0, _asm_cfstr_tabs_table_tab, x8
	ASM_LOAD_CFSTRING x1, _asm_cfstr_tabs_table_tab, x9
	ldr	x2, [sp, #88]
	bl	_asm_make_tab_item
	str	x0, [sp, #112]
	ldr	x0, [sp, #48]
	ldr	x2, [sp, #112]
	bl	"_objc_msgSend$addTabViewItem:"

	ldr	x0, [sp, #48]
	mov	x2, #0
	bl	"_objc_msgSend$selectTabViewItemAtIndex:"

	ldr	x0, [sp, #16]
	ldr	x2, [sp, #48]
	bl	"_objc_msgSend$addSubview:"

	ldp	x29, x30, [sp, #160]
	add	sp, sp, #176
	ret
