; Collection-view shell plus popover/context-menu reference pane.
;
; This pane deliberately focuses on three copyable patterns:
; 1. constructing a real `NSCollectionView` and flow layout from assembly
; 2. attaching a contextual `NSMenu` to a view
; 3. showing an `NSPopover` relative to a button without Interface Builder
;
; The collection view is intentionally lightweight: it demonstrates layout and
; hosting, while the popover/context-menu side is fully interactive.

.section __TEXT,__cstring,cstring_literals
_asm_collection_cstr_class_NSCollectionView:
	.asciz "NSCollectionView"

_asm_collection_cstr_class_NSCollectionViewFlowLayout:
	.asciz "NSCollectionViewFlowLayout"

_asm_collection_cstr_class_NSScrollView:
	.asciz "NSScrollView"

_asm_collection_cstr_class_NSPopover:
	.asciz "NSPopover"

_asm_collection_cstr_class_NSViewController:
	.asciz "NSViewController"

_asm_collection_cstr_class_NSMenu:
	.asciz "NSMenu"

_asm_collection_cstr_sel_showCollectionPopover:
	.asciz "showCollectionPopover:"

_asm_collection_cstr_type_action:
	.asciz "v@:@"

_asm_collection_cstr_title:
	.asciz "Collection & Popover"

_asm_collection_cstr_note:
	.asciz "This section builds a real NSCollectionView shell, a contextual menu, and a live NSPopover from assembly."

_asm_collection_cstr_collection_note:
	.asciz "The collection view hosts a flow layout and context menu. Right-click it or use the button to trigger the same popover workflow."

_asm_collection_cstr_popover_button:
	.asciz "Show Popover"

_asm_collection_cstr_popover_body:
	.asciz "NSPopover is useful for lightweight inspectors, inline help, and transient detail views."

_asm_collection_cstr_menu_title:
	.asciz "Collection Context"

.section __TEXT,__const
.p2align 3
_asm_rect_collection_title:
	.double 280.0, 350.0, 260.0, 22.0

.p2align 3
_asm_rect_collection_note:
	.double 280.0, 320.0, 620.0, 30.0

.p2align 3
_asm_rect_collection_info:
	.double 280.0, 284.0, 620.0, 24.0

.p2align 3
_asm_rect_collection_scroll:
	.double 280.0, 84.0, 420.0, 188.0

.p2align 3
_asm_rect_collection_view:
	.double 0.0, 0.0, 400.0, 188.0

.p2align 3
_asm_rect_collection_popover_button:
	.double 730.0, 226.0, 140.0, 36.0

.p2align 3
_asm_rect_collection_popover_view:
	.double 0.0, 0.0, 260.0, 120.0

.p2align 3
_asm_rect_collection_popover_label:
	.double 16.0, 40.0, 228.0, 40.0

.p2align 3
_asm_size_collection_title_font:
	.double 18.0

.p2align 3
_asm_size_collection_note_font:
	.double 13.0

.p2align 3
_asm_size_collection_item_width:
	.double 92.0

.p2align 3
_asm_size_collection_item_height:
	.double 72.0

.p2align 3
_asm_value_collection_spacing:
	.double 12.0

.p2align 3
_asm_value_popover_edge:
	.quad 1

.section __DATA,__data
.p2align 3
.globl _asm_collection_popover_button_slot
_asm_collection_popover_button_slot:
	.quad 0

.p2align 3
.globl _asm_collection_popover_slot
_asm_collection_popover_slot:
	.quad 0

.section __TEXT,__text,regular,pure_instructions

; Runtime-register the one controller action needed by the pane.
.globl _asm_register_collection_controller_methods
.p2align 2
_asm_register_collection_controller_methods:
	sub	sp, sp, #80
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64

	ASM_LOAD_CLASSREF x0, _asm_classref_DemoController, x8
	str	x0, [sp, #8]

	adrp	x0, _asm_collection_cstr_sel_showCollectionPopover@PAGE
	add	x0, x0, _asm_collection_cstr_sel_showCollectionPopover@PAGEOFF
	bl	_sel_registerName
	str	x0, [sp, #16]

	ldr	x0, [sp, #8]
	ldr	x1, [sp, #16]
	adrp	x2, _asm_collection_show_popover_imp@PAGE
	add	x2, x2, _asm_collection_show_popover_imp@PAGEOFF
	adrp	x3, _asm_collection_cstr_type_action@PAGE
	add	x3, x3, _asm_collection_cstr_type_action@PAGEOFF
	bl	_class_addMethod

	ldp	x29, x30, [sp, #64]
	add	sp, sp, #80
	ret

; Build a real collection-view host with a simple flow layout. The view is not
; data-backed here; this section uses it as a concrete layout/container example.
.globl _asm_make_collection_scroll_view
.p2align 2
_asm_make_collection_scroll_view:
	sub	sp, sp, #192
	stp	x29, x30, [sp, #176]
	add	x29, sp, #176

	str	x0, [sp, #8]                    ; button target for context menu
	str	d0, [sp, #16]
	str	d1, [sp, #24]
	str	d2, [sp, #32]
	str	d3, [sp, #40]

	adrp	x0, _asm_collection_cstr_class_NSScrollView@PAGE
	add	x0, x0, _asm_collection_cstr_class_NSScrollView@PAGEOFF
	bl	_objc_getClass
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

	adrp	x0, _asm_collection_cstr_class_NSCollectionViewFlowLayout@PAGE
	add	x0, x0, _asm_collection_cstr_class_NSCollectionViewFlowLayout@PAGEOFF
	bl	_objc_getClass
	bl	_objc_alloc_init
	str	x0, [sp, #56]

	ldr	x0, [sp, #56]
	ASM_LOAD_DOUBLE d0, _asm_size_collection_item_width, x8
	ASM_LOAD_DOUBLE d1, _asm_size_collection_item_height, x9
	bl	"_objc_msgSend$setItemSize:"

	ldr	x0, [sp, #56]
	ASM_LOAD_DOUBLE d0, _asm_value_collection_spacing, x8
	bl	"_objc_msgSend$setMinimumInteritemSpacing:"

	ldr	x0, [sp, #56]
	ASM_LOAD_DOUBLE d0, _asm_value_collection_spacing, x8
	bl	"_objc_msgSend$setMinimumLineSpacing:"

	adrp	x0, _asm_collection_cstr_class_NSCollectionView@PAGE
	add	x0, x0, _asm_collection_cstr_class_NSCollectionView@PAGEOFF
	bl	_objc_getClass
	bl	_objc_alloc
	ASM_LOAD_RECT x8, _asm_rect_collection_view
	bl	"_objc_msgSend$initWithFrame:"
	str	x0, [sp, #64]

	ldr	x0, [sp, #64]
	ldr	x2, [sp, #56]
	bl	"_objc_msgSend$setCollectionViewLayout:"

	ldr	x0, [sp, #64]
	mov	w2, #1
	bl	"_objc_msgSend$setSelectable:"

	adrp	x0, _asm_collection_cstr_class_NSMenu@PAGE
	add	x0, x0, _asm_collection_cstr_class_NSMenu@PAGEOFF
	bl	_objc_getClass
	bl	_objc_alloc
	ASM_LOAD_CFSTRING x2, _asm_cfstr_empty, x8
	bl	"_objc_msgSend$initWithTitle:"
	str	x0, [sp, #72]

	adrp	x0, _asm_collection_cstr_popover_button@PAGE
	add	x0, x0, _asm_collection_cstr_popover_button@PAGEOFF
	bl	_asm_make_nsstring_from_utf8
	str	x0, [sp, #88]

	ldr	x0, [sp, #8]
	ldr	x2, [sp, #88]
	adrp	x8, _asm_selref_performClick@PAGE
	ldr	x3, [x8, _asm_selref_performClick@PAGEOFF]
	ASM_LOAD_CFSTRING x4, _asm_cfstr_empty, x8
	mov	x5, #1201
	bl	_asm_make_menu_item
	str	x0, [sp, #80]

	ldr	x0, [sp, #72]
	ldr	x2, [sp, #80]
	bl	"_objc_msgSend$addItem:"

	ldr	x0, [sp, #64]
	ldr	x2, [sp, #72]
	bl	"_objc_msgSend$setMenu:"

	ldr	x0, [sp, #48]
	ldr	x2, [sp, #64]
	bl	"_objc_msgSend$setDocumentView:"

	ldr	x0, [sp, #48]
	ldp	x29, x30, [sp, #176]
	add	sp, sp, #192
	b	_objc_autoreleaseReturnValue

; The popover action builds a simple view controller with one explanatory label
; and presents it relative to the triggering button.
.globl _asm_collection_show_popover_imp
.p2align 2
_asm_collection_show_popover_imp:
	sub	sp, sp, #192
	stp	x29, x30, [sp, #176]
	add	x29, sp, #176

	str	x2, [sp, #8]                    ; sender

	adrp	x0, _asm_collection_cstr_class_NSPopover@PAGE
	add	x0, x0, _asm_collection_cstr_class_NSPopover@PAGEOFF
	bl	_objc_getClass
	bl	_objc_alloc_init
	str	x0, [sp, #16]
	adrp	x8, _asm_collection_popover_slot@PAGE
	str	x0, [x8, _asm_collection_popover_slot@PAGEOFF]

	adrp	x0, _asm_collection_cstr_class_NSViewController@PAGE
	add	x0, x0, _asm_collection_cstr_class_NSViewController@PAGEOFF
	bl	_objc_getClass
	bl	_objc_alloc_init
	str	x0, [sp, #24]

	ASM_LOAD_RECT x8, _asm_rect_collection_popover_view
	bl	_asm_make_plain_view
	str	x0, [sp, #32]

	adrp	x0, _asm_collection_cstr_popover_body@PAGE
	add	x0, x0, _asm_collection_cstr_popover_body@PAGEOFF
	bl	_asm_make_nsstring_from_utf8
	mov	x2, x0
	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_collection_popover_label
	bl	_asm_make_label
	str	x0, [sp, #40]

	ASM_LOAD_CLASSREF x0, _asm_classref_NSFont, x8
	ASM_LOAD_DOUBLE d0, _asm_size_collection_note_font, x9
	bl	"_objc_msgSend$systemFontOfSize:"
	str	x0, [sp, #48]

	ldr	x0, [sp, #40]
	ldr	x2, [sp, #48]
	bl	"_objc_msgSend$setFont:"

	ldr	x0, [sp, #32]
	ldr	x2, [sp, #40]
	bl	"_objc_msgSend$addSubview:"

	ldr	x0, [sp, #24]
	ldr	x2, [sp, #32]
	bl	"_objc_msgSend$setView:"

	ldr	x0, [sp, #16]
	ldr	x2, [sp, #24]
	bl	"_objc_msgSend$setContentViewController:"

	ldr	x0, [sp, #8]
	bl	_objc_msgSend$bounds
	str	d0, [sp, #56]
	str	d1, [sp, #64]
	str	d2, [sp, #72]
	str	d3, [sp, #80]

	ldr	x0, [sp, #16]
	ldr	d0, [sp, #56]
	ldr	d1, [sp, #64]
	ldr	d2, [sp, #72]
	ldr	d3, [sp, #80]
	ldr	x2, [sp, #8]
	mov	x3, #1
	bl	"_objc_msgSend$showRelativeToRect:ofView:preferredEdge:"

	ldp	x29, x30, [sp, #176]
	add	sp, sp, #192
	ret

.globl _asm_build_collection_popover_section
.p2align 2
_asm_build_collection_popover_section:
	sub	sp, sp, #160
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144

	str	x0, [sp, #8]                    ; self
	str	x1, [sp, #16]                   ; sectionView

	bl	_asm_register_collection_controller_methods

	adrp	x0, _asm_collection_cstr_title@PAGE
	add	x0, x0, _asm_collection_cstr_title@PAGEOFF
	bl	_asm_make_nsstring_from_utf8
	mov	x2, x0
	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_collection_title
	bl	_asm_make_label
	str	x0, [sp, #24]
	ASM_LOAD_CLASSREF x0, _asm_classref_NSFont, x8
	ASM_LOAD_DOUBLE d0, _asm_size_collection_title_font, x9
	bl	"_objc_msgSend$boldSystemFontOfSize:"
	str	x0, [sp, #32]
	ldr	x0, [sp, #24]
	ldr	x2, [sp, #32]
	bl	"_objc_msgSend$setFont:"
	ldr	x0, [sp, #16]
	ldr	x2, [sp, #24]
	bl	"_objc_msgSend$addSubview:"

	adrp	x0, _asm_collection_cstr_note@PAGE
	add	x0, x0, _asm_collection_cstr_note@PAGEOFF
	bl	_asm_make_nsstring_from_utf8
	mov	x2, x0
	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_collection_note
	bl	_asm_make_label
	str	x0, [sp, #40]
	ASM_LOAD_CLASSREF x0, _asm_classref_NSFont, x8
	ASM_LOAD_DOUBLE d0, _asm_size_collection_note_font, x9
	bl	"_objc_msgSend$systemFontOfSize:"
	str	x0, [sp, #48]
	ldr	x0, [sp, #40]
	ldr	x2, [sp, #48]
	bl	"_objc_msgSend$setFont:"
	ldr	x0, [sp, #16]
	ldr	x2, [sp, #40]
	bl	"_objc_msgSend$addSubview:"

	adrp	x0, _asm_collection_cstr_collection_note@PAGE
	add	x0, x0, _asm_collection_cstr_collection_note@PAGEOFF
	bl	_asm_make_nsstring_from_utf8
	mov	x2, x0
	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_collection_info
	bl	_asm_make_label
	str	x0, [sp, #56]
	ldr	x0, [sp, #56]
	ldr	x2, [sp, #48]
	bl	"_objc_msgSend$setFont:"
	ldr	x0, [sp, #16]
	ldr	x2, [sp, #56]
	bl	"_objc_msgSend$addSubview:"

	adrp	x0, _asm_collection_cstr_sel_showCollectionPopover@PAGE
	add	x0, x0, _asm_collection_cstr_sel_showCollectionPopover@PAGEOFF
	bl	_sel_registerName
	str	x0, [sp, #64]

	adrp	x0, _asm_collection_cstr_popover_button@PAGE
	add	x0, x0, _asm_collection_cstr_popover_button@PAGEOFF
	bl	_asm_make_nsstring_from_utf8
	mov	x2, x0
	ldr	x3, [sp, #64]
	ASM_LOAD_RECT x8, _asm_rect_collection_popover_button
	ldr	x0, [sp, #8]
	bl	_asm_make_button
	str	x0, [sp, #72]
	adrp	x8, _asm_collection_popover_button_slot@PAGE
	str	x0, [x8, _asm_collection_popover_button_slot@PAGEOFF]
	ldr	x0, [sp, #16]
	ldr	x2, [sp, #72]
	bl	"_objc_msgSend$addSubview:"

	ldr	x0, [sp, #72]
	ASM_LOAD_RECT x8, _asm_rect_collection_scroll
	bl	_asm_make_collection_scroll_view
	str	x0, [sp, #80]
	ldr	x0, [sp, #16]
	ldr	x2, [sp, #80]
	bl	"_objc_msgSend$addSubview:"

	ldp	x29, x30, [sp, #144]
	add	sp, sp, #160
	ret
