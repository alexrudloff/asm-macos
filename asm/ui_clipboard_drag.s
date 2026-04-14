; Clipboard and drag/drop reference pane.
;
; This module focuses on two practical AppKit patterns that agents often need:
; 1. reading and writing plain-text payloads through `NSPasteboard`
; 2. registering a lightweight `NSView` subclass as a drag destination
;
; The pane intentionally keeps the source side simpler than the destination
; side. The copy button writes the exact UTF-8 string that a drag source would
; normally publish, and the drop target consumes that same pasteboard type.
; That gives future agents a stable reference for both data plumbing and drop
; handling without forcing this demo to build a full image-backed drag session.

.section __TEXT,__cstring,cstring_literals
_asm_clipboard_cstr_class_NSPasteboard:
	.asciz "NSPasteboard"

_asm_clipboard_cstr_class_NSView:
	.asciz "NSView"

_asm_clipboard_cstr_class_NSColor:
	.asciz "NSColor"

_asm_clipboard_cstr_class_NSBezierPath:
	.asciz "NSBezierPath"

_asm_clipboard_cstr_class_NSMutableArray:
	.asciz "NSMutableArray"

_asm_clipboard_cstr_class_ASMReferenceDropView:
	.asciz "ASMReferenceDropView"

_asm_clipboard_cstr_sel_generalPasteboard:
	.asciz "generalPasteboard"

_asm_clipboard_cstr_sel_clearContents:
	.asciz "clearContents"

_asm_clipboard_cstr_sel_setString_forType:
	.asciz "setString:forType:"

_asm_clipboard_cstr_sel_stringForType:
	.asciz "stringForType:"

_asm_clipboard_cstr_sel_registerForDraggedTypes:
	.asciz "registerForDraggedTypes:"

_asm_clipboard_cstr_sel_addObject:
	.asciz "addObject:"

_asm_clipboard_cstr_sel_draggingPasteboard:
	.asciz "draggingPasteboard"

_asm_clipboard_cstr_sel_isFlipped:
	.asciz "isFlipped"

_asm_clipboard_cstr_sel_isOpaque:
	.asciz "isOpaque"

_asm_clipboard_cstr_sel_drawRect:
	.asciz "drawRect:"

_asm_clipboard_cstr_sel_draggingEntered:
	.asciz "draggingEntered:"

_asm_clipboard_cstr_sel_draggingExited:
	.asciz "draggingExited:"

_asm_clipboard_cstr_sel_prepareForDragOperation:
	.asciz "prepareForDragOperation:"

_asm_clipboard_cstr_sel_performDragOperation:
	.asciz "performDragOperation:"

_asm_clipboard_cstr_sel_concludeDragOperation:
	.asciz "concludeDragOperation:"

_asm_clipboard_cstr_type_action:
	.asciz "v@:@"

_asm_clipboard_cstr_type_bool:
	.asciz "c@:"

_asm_clipboard_cstr_type_drawRect:
	.asciz "v@:{CGRect={CGPoint=dd}{CGSize=dd}}"

_asm_clipboard_cstr_type_dragOperation:
	.asciz "Q@:@"

_asm_clipboard_cstr_type_dragBool:
	.asciz "c@:@"

_asm_clipboard_cstr_pasteboard_type_string:
	.asciz "public.utf8-plain-text"

_asm_clipboard_cstr_sel_copyClipboardExample:
	.asciz "copyClipboardExample:"

_asm_clipboard_cstr_sel_pasteClipboardExample:
	.asciz "pasteClipboardExample:"

_asm_clipboard_cstr_clipboard_title:
	.asciz "Clipboard & Drag"

_asm_clipboard_cstr_clipboard_note:
	.asciz "Copy and paste plain text through NSPasteboard, then drop text from another app onto the live target below."

_asm_clipboard_cstr_clipboard_seed_value:
	.asciz "Assembly pasteboard payload"

_asm_clipboard_cstr_clipboard_copy_button:
	.asciz "Copy String"

_asm_clipboard_cstr_clipboard_paste_button:
	.asciz "Paste String"

_asm_clipboard_cstr_clipboard_status_idle:
	.asciz "Ready: copy the field value or drop plain text into the target."

_asm_clipboard_cstr_clipboard_status_copied:
	.asciz "Copied the field value to the general pasteboard."

_asm_clipboard_cstr_clipboard_status_pasted:
	.asciz "Loaded a string from the general pasteboard."

_asm_clipboard_cstr_clipboard_status_empty:
	.asciz "The general pasteboard does not currently contain a plain-text string."

_asm_clipboard_cstr_clipboard_status_dropped:
	.asciz "Accepted a dropped plain-text string and mirrored it into the field."

_asm_clipboard_cstr_clipboard_drop_note:
	.asciz "Drop plain text here from another app. The destination registers for the same UTF-8 type the copy button writes."

.section __TEXT,__const
.p2align 3
_asm_rect_clipboard_title:
	.double 280.0, 350.0, 220.0, 22.0

.p2align 3
_asm_rect_clipboard_note:
	.double 280.0, 312.0, 620.0, 30.0

.p2align 3
_asm_rect_clipboard_field:
	.double 280.0, 270.0, 300.0, 28.0

.p2align 3
_asm_rect_clipboard_copy_button:
	.double 592.0, 264.0, 120.0, 36.0

.p2align 3
_asm_rect_clipboard_paste_button:
	.double 724.0, 264.0, 120.0, 36.0

.p2align 3
_asm_rect_clipboard_status:
	.double 280.0, 228.0, 620.0, 22.0

.p2align 3
_asm_rect_clipboard_drop_note:
	.double 280.0, 184.0, 620.0, 34.0

.p2align 3
_asm_rect_clipboard_drop_view:
	.double 280.0, 24.0, 540.0, 144.0

.p2align 3
_asm_rect_clipboard_drop_outer:
	.double 0.0, 0.0, 540.0, 144.0

.p2align 3
_asm_rect_clipboard_drop_inner:
	.double 12.0, 12.0, 516.0, 120.0

.p2align 3
_asm_size_clipboard_title_font:
	.double 18.0

.p2align 3
_asm_size_clipboard_note_font:
	.double 13.0

.p2align 3
_asm_size_clipboard_border_width:
	.double 2.0

.section __DATA,__data
.p2align 3
.globl _asm_clipboard_drop_view_class_slot
_asm_clipboard_drop_view_class_slot:
	.quad 0

.p2align 3
.globl _asm_clipboard_text_field_slot
_asm_clipboard_text_field_slot:
	.quad 0

.p2align 3
.globl _asm_clipboard_status_label_slot
_asm_clipboard_status_label_slot:
	.quad 0

.p2align 3
.globl _asm_clipboard_drop_hover_flag
_asm_clipboard_drop_hover_flag:
	.quad 0

.section __TEXT,__text,regular,pure_instructions

; Create a normal editable text field for the pasteboard payload.
.globl _asm_make_clipboard_text_field
.p2align 2
_asm_make_clipboard_text_field:
	sub	sp, sp, #96
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80

	str	x2, [sp, #8]                    ; initial NSString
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
	str	x0, [sp, #48]

	ldr	x0, [sp, #48]
	ldr	x2, [sp, #8]
	bl	"_objc_msgSend$setStringValue:"

	ldr	x0, [sp, #48]
	mov	w2, #1
	bl	"_objc_msgSend$setEditable:"

	ldr	x0, [sp, #48]
	mov	w2, #1
	bl	"_objc_msgSend$setSelectable:"

	ldr	x0, [sp, #48]
	ldp	x29, x30, [sp, #80]
	add	sp, sp, #96
	b	_objc_autoreleaseReturnValue

; Central status helper so the actions and drop target report through the same
; label. The incoming UTF-8 string is converted once and immediately applied.
.globl _asm_clipboard_set_status_utf8
.p2align 2
_asm_clipboard_set_status_utf8:
	sub	sp, sp, #80
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64

	str	x0, [sp, #8]                    ; UTF-8 status string

	adrp	x8, _asm_clipboard_status_label_slot@PAGE
	ldr	x0, [x8, _asm_clipboard_status_label_slot@PAGEOFF]
	cbz	x0, Lclipboard_status_done
	str	x0, [sp, #16]

	ldr	x0, [sp, #8]
	bl	_asm_make_nsstring_from_utf8
	str	x0, [sp, #24]

	ldr	x0, [sp, #16]
	ldr	x2, [sp, #24]
	bl	"_objc_msgSend$setStringValue:"

Lclipboard_status_done:
	ldp	x29, x30, [sp, #64]
	add	sp, sp, #80
	ret

; Build a plain NSMutableArray so the drop view can register for a single
; drag type without pulling in more collection helpers from elsewhere.
.globl _asm_clipboard_make_type_array
.p2align 2
_asm_clipboard_make_type_array:
	sub	sp, sp, #96
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80

	str	x0, [sp, #8]                    ; NSString type

	adrp	x0, _asm_clipboard_cstr_class_NSMutableArray@PAGE
	add	x0, x0, _asm_clipboard_cstr_class_NSMutableArray@PAGEOFF
	bl	_objc_getClass
	bl	_objc_alloc_init
	str	x0, [sp, #16]

	ldr	x0, [sp, #16]
	ldr	x2, [sp, #8]
	bl	"_objc_msgSend$addObject:"

	ldr	x0, [sp, #16]
	ldp	x29, x30, [sp, #80]
	add	sp, sp, #96
	ret

; Small drawing helper for the drop target. Keeping it separate avoids
; repeating the NSBezierPath class lookup every time the draw code needs a
; rectangle path.
.globl _asm_clipboard_make_bezier_path_with_rect
.p2align 2
_asm_clipboard_make_bezier_path_with_rect:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48

	adrp	x0, _asm_clipboard_cstr_class_NSBezierPath@PAGE
	add	x0, x0, _asm_clipboard_cstr_class_NSBezierPath@PAGEOFF
	bl	_objc_getClass
	bl	"_objc_msgSend$bezierPathWithRect:"

	ldp	x29, x30, [sp, #48]
	add	sp, sp, #64
	ret

; Register the two controller-side button actions. They live on DemoController
; so the buttons can target the controller directly without needing extra views
; or generated Objective-C metadata.
.globl _asm_register_clipboard_controller_methods
.p2align 2
_asm_register_clipboard_controller_methods:
	sub	sp, sp, #112
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96

	ASM_LOAD_CLASSREF x0, _asm_classref_DemoController, x8
	str	x0, [sp, #8]

	adrp	x0, _asm_clipboard_cstr_sel_copyClipboardExample@PAGE
	add	x0, x0, _asm_clipboard_cstr_sel_copyClipboardExample@PAGEOFF
	bl	_sel_registerName
	str	x0, [sp, #16]

	ldr	x0, [sp, #8]
	ldr	x1, [sp, #16]
	adrp	x2, _asm_clipboard_copy_pressed@PAGE
	add	x2, x2, _asm_clipboard_copy_pressed@PAGEOFF
	adrp	x3, _asm_clipboard_cstr_type_action@PAGE
	add	x3, x3, _asm_clipboard_cstr_type_action@PAGEOFF
	bl	_class_addMethod

	adrp	x0, _asm_clipboard_cstr_sel_pasteClipboardExample@PAGE
	add	x0, x0, _asm_clipboard_cstr_sel_pasteClipboardExample@PAGEOFF
	bl	_sel_registerName
	str	x0, [sp, #24]

	ldr	x0, [sp, #8]
	ldr	x1, [sp, #24]
	adrp	x2, _asm_clipboard_paste_pressed@PAGE
	add	x2, x2, _asm_clipboard_paste_pressed@PAGEOFF
	adrp	x3, _asm_clipboard_cstr_type_action@PAGE
	add	x3, x3, _asm_clipboard_cstr_type_action@PAGEOFF
	bl	_class_addMethod

	ldp	x29, x30, [sp, #96]
	add	sp, sp, #112
	ret

; Copy the current text field contents into the general pasteboard using the
; same public UTF-8 type string that the drop destination accepts.
.globl _asm_clipboard_copy_pressed
.p2align 2
_asm_clipboard_copy_pressed:
	sub	sp, sp, #128
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112

	adrp	x8, _asm_clipboard_text_field_slot@PAGE
	ldr	x0, [x8, _asm_clipboard_text_field_slot@PAGEOFF]
	cbz	x0, Lclipboard_copy_done
	bl	_objc_msgSend$stringValue
	str	x0, [sp, #8]                    ; payload string

	adrp	x0, _asm_clipboard_cstr_class_NSPasteboard@PAGE
	add	x0, x0, _asm_clipboard_cstr_class_NSPasteboard@PAGEOFF
	bl	_objc_getClass
	bl	"_objc_msgSend$generalPasteboard"
	str	x0, [sp, #16]

	ldr	x0, [sp, #16]
	bl	"_objc_msgSend$clearContents"

	adrp	x0, _asm_clipboard_cstr_pasteboard_type_string@PAGE
	add	x0, x0, _asm_clipboard_cstr_pasteboard_type_string@PAGEOFF
	bl	_asm_make_nsstring_from_utf8
	str	x0, [sp, #24]

	ldr	x0, [sp, #16]
	ldr	x2, [sp, #8]
	ldr	x3, [sp, #24]
	bl	"_objc_msgSend$setString:forType:"

	adrp	x0, _asm_clipboard_cstr_clipboard_status_copied@PAGE
	add	x0, x0, _asm_clipboard_cstr_clipboard_status_copied@PAGEOFF
	bl	_asm_clipboard_set_status_utf8

Lclipboard_copy_done:
	ldp	x29, x30, [sp, #112]
	add	sp, sp, #128
	ret

; Paste from the general pasteboard. If there is no string payload, the status
; label tells the user instead of leaving the example silent.
.globl _asm_clipboard_paste_pressed
.p2align 2
_asm_clipboard_paste_pressed:
	sub	sp, sp, #128
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112

	adrp	x0, _asm_clipboard_cstr_class_NSPasteboard@PAGE
	add	x0, x0, _asm_clipboard_cstr_class_NSPasteboard@PAGEOFF
	bl	_objc_getClass
	bl	"_objc_msgSend$generalPasteboard"
	str	x0, [sp, #8]

	adrp	x0, _asm_clipboard_cstr_pasteboard_type_string@PAGE
	add	x0, x0, _asm_clipboard_cstr_pasteboard_type_string@PAGEOFF
	bl	_asm_make_nsstring_from_utf8
	str	x0, [sp, #16]

	ldr	x0, [sp, #8]
	ldr	x2, [sp, #16]
	bl	"_objc_msgSend$stringForType:"
	str	x0, [sp, #24]
	cbz	x0, Lclipboard_paste_empty

	adrp	x8, _asm_clipboard_text_field_slot@PAGE
	ldr	x0, [x8, _asm_clipboard_text_field_slot@PAGEOFF]
	cbz	x0, Lclipboard_paste_status
	ldr	x2, [sp, #24]
	bl	"_objc_msgSend$setStringValue:"

Lclipboard_paste_status:
	adrp	x0, _asm_clipboard_cstr_clipboard_status_pasted@PAGE
	add	x0, x0, _asm_clipboard_cstr_clipboard_status_pasted@PAGEOFF
	bl	_asm_clipboard_set_status_utf8
	b	Lclipboard_paste_done

Lclipboard_paste_empty:
	adrp	x0, _asm_clipboard_cstr_clipboard_status_empty@PAGE
	add	x0, x0, _asm_clipboard_cstr_clipboard_status_empty@PAGEOFF
	bl	_asm_clipboard_set_status_utf8

Lclipboard_paste_done:
	ldp	x29, x30, [sp, #112]
	add	sp, sp, #128
	ret

; The drop destination is a simple flipped NSView subclass whose job is to
; register a few drag-destination methods. That keeps the drag/drop reference
; local to this file instead of spreading custom view logic across the shell.
.globl _asm_register_clipboard_drop_view_class
.p2align 2
_asm_register_clipboard_drop_view_class:
	sub	sp, sp, #176
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160

	adrp	x8, _asm_clipboard_drop_view_class_slot@PAGE
	ldr	x9, [x8, _asm_clipboard_drop_view_class_slot@PAGEOFF]
	cbnz	x9, Lclipboard_drop_class_done

	adrp	x0, _asm_clipboard_cstr_class_ASMReferenceDropView@PAGE
	add	x0, x0, _asm_clipboard_cstr_class_ASMReferenceDropView@PAGEOFF
	bl	_objc_getClass
	cbnz	x0, Lclipboard_drop_store_existing

	adrp	x0, _asm_clipboard_cstr_class_NSView@PAGE
	add	x0, x0, _asm_clipboard_cstr_class_NSView@PAGEOFF
	bl	_objc_getClass
	str	x0, [sp, #8]

	adrp	x1, _asm_clipboard_cstr_class_ASMReferenceDropView@PAGE
	add	x1, x1, _asm_clipboard_cstr_class_ASMReferenceDropView@PAGEOFF
	mov	x2, #0
	bl	_objc_allocateClassPair
	str	x0, [sp, #16]

	ldr	x0, [sp, #16]
	adrp	x1, _asm_clipboard_cstr_sel_isFlipped@PAGE
	add	x1, x1, _asm_clipboard_cstr_sel_isFlipped@PAGEOFF
	bl	_sel_registerName
	str	x0, [sp, #24]
	ldr	x0, [sp, #16]
	ldr	x1, [sp, #24]
	adrp	x2, _asm_clipboard_drop_is_flipped@PAGE
	add	x2, x2, _asm_clipboard_drop_is_flipped@PAGEOFF
	adrp	x3, _asm_clipboard_cstr_type_bool@PAGE
	add	x3, x3, _asm_clipboard_cstr_type_bool@PAGEOFF
	bl	_class_addMethod

	ldr	x0, [sp, #16]
	adrp	x1, _asm_clipboard_cstr_sel_isOpaque@PAGE
	add	x1, x1, _asm_clipboard_cstr_sel_isOpaque@PAGEOFF
	bl	_sel_registerName
	str	x0, [sp, #32]
	ldr	x0, [sp, #16]
	ldr	x1, [sp, #32]
	adrp	x2, _asm_clipboard_drop_is_opaque@PAGE
	add	x2, x2, _asm_clipboard_drop_is_opaque@PAGEOFF
	adrp	x3, _asm_clipboard_cstr_type_bool@PAGE
	add	x3, x3, _asm_clipboard_cstr_type_bool@PAGEOFF
	bl	_class_addMethod

	ldr	x0, [sp, #16]
	adrp	x1, _asm_clipboard_cstr_sel_drawRect@PAGE
	add	x1, x1, _asm_clipboard_cstr_sel_drawRect@PAGEOFF
	bl	_sel_registerName
	str	x0, [sp, #40]
	ldr	x0, [sp, #16]
	ldr	x1, [sp, #40]
	adrp	x2, _asm_clipboard_drop_draw_rect@PAGE
	add	x2, x2, _asm_clipboard_drop_draw_rect@PAGEOFF
	adrp	x3, _asm_clipboard_cstr_type_drawRect@PAGE
	add	x3, x3, _asm_clipboard_cstr_type_drawRect@PAGEOFF
	bl	_class_addMethod

	ldr	x0, [sp, #16]
	adrp	x1, _asm_clipboard_cstr_sel_draggingEntered@PAGE
	add	x1, x1, _asm_clipboard_cstr_sel_draggingEntered@PAGEOFF
	bl	_sel_registerName
	str	x0, [sp, #48]
	ldr	x0, [sp, #16]
	ldr	x1, [sp, #48]
	adrp	x2, _asm_clipboard_drop_dragging_entered@PAGE
	add	x2, x2, _asm_clipboard_drop_dragging_entered@PAGEOFF
	adrp	x3, _asm_clipboard_cstr_type_dragOperation@PAGE
	add	x3, x3, _asm_clipboard_cstr_type_dragOperation@PAGEOFF
	bl	_class_addMethod

	ldr	x0, [sp, #16]
	adrp	x1, _asm_clipboard_cstr_sel_draggingExited@PAGE
	add	x1, x1, _asm_clipboard_cstr_sel_draggingExited@PAGEOFF
	bl	_sel_registerName
	str	x0, [sp, #56]
	ldr	x0, [sp, #16]
	ldr	x1, [sp, #56]
	adrp	x2, _asm_clipboard_drop_dragging_exited@PAGE
	add	x2, x2, _asm_clipboard_drop_dragging_exited@PAGEOFF
	adrp	x3, _asm_clipboard_cstr_type_action@PAGE
	add	x3, x3, _asm_clipboard_cstr_type_action@PAGEOFF
	bl	_class_addMethod

	ldr	x0, [sp, #16]
	adrp	x1, _asm_clipboard_cstr_sel_prepareForDragOperation@PAGE
	add	x1, x1, _asm_clipboard_cstr_sel_prepareForDragOperation@PAGEOFF
	bl	_sel_registerName
	str	x0, [sp, #64]
	ldr	x0, [sp, #16]
	ldr	x1, [sp, #64]
	adrp	x2, _asm_clipboard_drop_prepare_for_drag@PAGE
	add	x2, x2, _asm_clipboard_drop_prepare_for_drag@PAGEOFF
	adrp	x3, _asm_clipboard_cstr_type_dragBool@PAGE
	add	x3, x3, _asm_clipboard_cstr_type_dragBool@PAGEOFF
	bl	_class_addMethod

	ldr	x0, [sp, #16]
	adrp	x1, _asm_clipboard_cstr_sel_performDragOperation@PAGE
	add	x1, x1, _asm_clipboard_cstr_sel_performDragOperation@PAGEOFF
	bl	_sel_registerName
	str	x0, [sp, #72]
	ldr	x0, [sp, #16]
	ldr	x1, [sp, #72]
	adrp	x2, _asm_clipboard_drop_perform_drag@PAGE
	add	x2, x2, _asm_clipboard_drop_perform_drag@PAGEOFF
	adrp	x3, _asm_clipboard_cstr_type_dragBool@PAGE
	add	x3, x3, _asm_clipboard_cstr_type_dragBool@PAGEOFF
	bl	_class_addMethod

	ldr	x0, [sp, #16]
	adrp	x1, _asm_clipboard_cstr_sel_concludeDragOperation@PAGE
	add	x1, x1, _asm_clipboard_cstr_sel_concludeDragOperation@PAGEOFF
	bl	_sel_registerName
	str	x0, [sp, #80]
	ldr	x0, [sp, #16]
	ldr	x1, [sp, #80]
	adrp	x2, _asm_clipboard_drop_conclude_drag@PAGE
	add	x2, x2, _asm_clipboard_drop_conclude_drag@PAGEOFF
	adrp	x3, _asm_clipboard_cstr_type_action@PAGE
	add	x3, x3, _asm_clipboard_cstr_type_action@PAGEOFF
	bl	_class_addMethod

	ldr	x0, [sp, #16]
	bl	_objc_registerClassPair
	ldr	x0, [sp, #16]

Lclipboard_drop_store_existing:
	adrp	x8, _asm_clipboard_drop_view_class_slot@PAGE
	str	x0, [x8, _asm_clipboard_drop_view_class_slot@PAGEOFF]

Lclipboard_drop_class_done:
	ldp	x29, x30, [sp, #160]
	add	sp, sp, #176
	ret

.globl _asm_clipboard_drop_is_flipped
.p2align 2
_asm_clipboard_drop_is_flipped:
	mov	w0, #1
	ret

.globl _asm_clipboard_drop_is_opaque
.p2align 2
_asm_clipboard_drop_is_opaque:
	mov	w0, #1
	ret

; Draw a simple target panel whose fill color changes while a drag hovers over
; it. The panel is intentionally plain so the interesting part stays the
; registration and pasteboard handling logic.
.globl _asm_clipboard_drop_draw_rect
.p2align 2
_asm_clipboard_drop_draw_rect:
	sub	sp, sp, #176
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160

	ASM_LOAD_RECT x8, _asm_rect_clipboard_drop_outer
	bl	_asm_clipboard_make_bezier_path_with_rect
	str	x0, [sp, #8]

	adrp	x0, _asm_clipboard_cstr_class_NSColor@PAGE
	add	x0, x0, _asm_clipboard_cstr_class_NSColor@PAGEOFF
	bl	_objc_getClass
	bl	"_objc_msgSend$windowBackgroundColor"
	str	x0, [sp, #16]

	ldr	x0, [sp, #16]
	bl	"_objc_msgSend$setFill"
	ldr	x0, [sp, #8]
	bl	"_objc_msgSend$fill"

	ASM_LOAD_RECT x8, _asm_rect_clipboard_drop_inner
	bl	_asm_clipboard_make_bezier_path_with_rect
	str	x0, [sp, #24]

	adrp	x8, _asm_clipboard_drop_hover_flag@PAGE
	ldr	x9, [x8, _asm_clipboard_drop_hover_flag@PAGEOFF]
	cbz	x9, Lclipboard_drop_idle_fill

	adrp	x0, _asm_clipboard_cstr_class_NSColor@PAGE
	add	x0, x0, _asm_clipboard_cstr_class_NSColor@PAGEOFF
	bl	_objc_getClass
	bl	"_objc_msgSend$controlAccentColor"
	str	x0, [sp, #32]
	b	Lclipboard_drop_fill_done

Lclipboard_drop_idle_fill:
	adrp	x0, _asm_clipboard_cstr_class_NSColor@PAGE
	add	x0, x0, _asm_clipboard_cstr_class_NSColor@PAGEOFF
	bl	_objc_getClass
	bl	"_objc_msgSend$controlBackgroundColor"
	str	x0, [sp, #32]

Lclipboard_drop_fill_done:
	ldr	x0, [sp, #32]
	bl	"_objc_msgSend$setFill"
	ldr	x0, [sp, #24]
	bl	"_objc_msgSend$fill"

	adrp	x0, _asm_clipboard_cstr_class_NSColor@PAGE
	add	x0, x0, _asm_clipboard_cstr_class_NSColor@PAGEOFF
	bl	_objc_getClass
	bl	"_objc_msgSend$separatorColor"
	str	x0, [sp, #40]

	ldr	x0, [sp, #40]
	bl	"_objc_msgSend$setStroke"
	ldr	x0, [sp, #24]
	ASM_LOAD_DOUBLE d0, _asm_size_clipboard_border_width, x8
	bl	"_objc_msgSend$setLineWidth:"
	ldr	x0, [sp, #24]
	bl	"_objc_msgSend$stroke"

	ldp	x29, x30, [sp, #160]
	add	sp, sp, #176
	ret

.globl _asm_clipboard_drop_dragging_entered
.p2align 2
_asm_clipboard_drop_dragging_entered:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48

	str	x0, [sp, #8]
	adrp	x8, _asm_clipboard_drop_hover_flag@PAGE
	mov	x9, #1
	str	x9, [x8, _asm_clipboard_drop_hover_flag@PAGEOFF]

	ldr	x0, [sp, #8]
	mov	w2, #1
	bl	"_objc_msgSend$setNeedsDisplay:"

	mov	x0, #1                        ; NSDragOperationCopy
	ldp	x29, x30, [sp, #48]
	add	sp, sp, #64
	ret

.globl _asm_clipboard_drop_dragging_exited
.p2align 2
_asm_clipboard_drop_dragging_exited:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48

	str	x0, [sp, #8]
	adrp	x8, _asm_clipboard_drop_hover_flag@PAGE
	mov	x9, #0
	str	x9, [x8, _asm_clipboard_drop_hover_flag@PAGEOFF]

	ldr	x0, [sp, #8]
	mov	w2, #1
	bl	"_objc_msgSend$setNeedsDisplay:"

	ldp	x29, x30, [sp, #48]
	add	sp, sp, #64
	ret

.globl _asm_clipboard_drop_prepare_for_drag
.p2align 2
_asm_clipboard_drop_prepare_for_drag:
	mov	w0, #1
	ret

; Pull the dropped string from the sender's dragging pasteboard, then mirror it
; into the live text field so the user can immediately see what arrived.
.globl _asm_clipboard_drop_perform_drag
.p2align 2
_asm_clipboard_drop_perform_drag:
	sub	sp, sp, #160
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144

	str	x0, [sp, #8]                    ; self
	str	x2, [sp, #16]                   ; sender / id<NSDraggingInfo>

	ldr	x0, [sp, #16]
	bl	"_objc_msgSend$draggingPasteboard"
	str	x0, [sp, #24]
	cbz	x0, Lclipboard_drop_fail

	adrp	x0, _asm_clipboard_cstr_pasteboard_type_string@PAGE
	add	x0, x0, _asm_clipboard_cstr_pasteboard_type_string@PAGEOFF
	bl	_asm_make_nsstring_from_utf8
	str	x0, [sp, #32]

	ldr	x0, [sp, #24]
	ldr	x2, [sp, #32]
	bl	"_objc_msgSend$stringForType:"
	str	x0, [sp, #40]
	cbz	x0, Lclipboard_drop_fail

	adrp	x8, _asm_clipboard_text_field_slot@PAGE
	ldr	x0, [x8, _asm_clipboard_text_field_slot@PAGEOFF]
	cbz	x0, Lclipboard_drop_status
	ldr	x2, [sp, #40]
	bl	"_objc_msgSend$setStringValue:"

Lclipboard_drop_status:
	adrp	x0, _asm_clipboard_cstr_clipboard_status_dropped@PAGE
	add	x0, x0, _asm_clipboard_cstr_clipboard_status_dropped@PAGEOFF
	bl	_asm_clipboard_set_status_utf8

	adrp	x8, _asm_clipboard_drop_hover_flag@PAGE
	mov	x9, #0
	str	x9, [x8, _asm_clipboard_drop_hover_flag@PAGEOFF]

	ldr	x0, [sp, #8]
	mov	w2, #1
	bl	"_objc_msgSend$setNeedsDisplay:"

	mov	w0, #1
	b	Lclipboard_drop_done

Lclipboard_drop_fail:
	adrp	x8, _asm_clipboard_drop_hover_flag@PAGE
	mov	x9, #0
	str	x9, [x8, _asm_clipboard_drop_hover_flag@PAGEOFF]

	ldr	x0, [sp, #8]
	mov	w2, #1
	bl	"_objc_msgSend$setNeedsDisplay:"

	mov	w0, #0

Lclipboard_drop_done:
	ldp	x29, x30, [sp, #144]
	add	sp, sp, #160
	ret

.globl _asm_clipboard_drop_conclude_drag
.p2align 2
_asm_clipboard_drop_conclude_drag:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48

	str	x0, [sp, #8]
	adrp	x8, _asm_clipboard_drop_hover_flag@PAGE
	mov	x9, #0
	str	x9, [x8, _asm_clipboard_drop_hover_flag@PAGEOFF]

	ldr	x0, [sp, #8]
	mov	w2, #1
	bl	"_objc_msgSend$setNeedsDisplay:"

	ldp	x29, x30, [sp, #48]
	add	sp, sp, #64
	ret

.globl _asm_make_clipboard_drop_view
.p2align 2
_asm_make_clipboard_drop_view:
	sub	sp, sp, #128
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112

	str	d0, [sp, #8]
	str	d1, [sp, #16]
	str	d2, [sp, #24]
	str	d3, [sp, #32]

	bl	_asm_register_clipboard_drop_view_class

	adrp	x8, _asm_clipboard_drop_view_class_slot@PAGE
	ldr	x0, [x8, _asm_clipboard_drop_view_class_slot@PAGEOFF]
	bl	_objc_alloc

	ldr	d0, [sp, #8]
	ldr	d1, [sp, #16]
	ldr	d2, [sp, #24]
	ldr	d3, [sp, #32]
	bl	"_objc_msgSend$initWithFrame:"
	str	x0, [sp, #40]

	adrp	x0, _asm_clipboard_cstr_pasteboard_type_string@PAGE
	add	x0, x0, _asm_clipboard_cstr_pasteboard_type_string@PAGEOFF
	bl	_asm_make_nsstring_from_utf8
	str	x0, [sp, #48]

	ldr	x0, [sp, #48]
	bl	_asm_clipboard_make_type_array
	str	x0, [sp, #56]

	ldr	x0, [sp, #40]
	ldr	x2, [sp, #56]
	bl	"_objc_msgSend$registerForDraggedTypes:"

	ldr	x0, [sp, #40]
	ldp	x29, x30, [sp, #112]
	add	sp, sp, #128
	b	_objc_autoreleaseReturnValue

; Public pane builder.
;
; The resulting section demonstrates:
; - live pasteboard writes (`Copy String`)
; - live pasteboard reads (`Paste String`)
; - a destination view registered for plain-text drags
; - status updates through a shared label so the control flow stays visible
.globl _asm_build_clipboard_drag_section
.p2align 2
_asm_build_clipboard_drag_section:
	sub	sp, sp, #192
	stp	x29, x30, [sp, #176]
	add	x29, sp, #176

	str	x0, [sp, #8]                    ; self
	str	x1, [sp, #16]                   ; sectionView

	bl	_asm_register_clipboard_controller_methods
	bl	_asm_register_clipboard_drop_view_class

	; Title label
	adrp	x0, _asm_clipboard_cstr_clipboard_title@PAGE
	add	x0, x0, _asm_clipboard_cstr_clipboard_title@PAGEOFF
	bl	_asm_make_nsstring_from_utf8
	mov	x2, x0
	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_clipboard_title
	bl	_asm_make_label
	str	x0, [sp, #24]

	ASM_LOAD_CLASSREF x0, _asm_classref_NSFont, x8
	ASM_LOAD_DOUBLE d0, _asm_size_clipboard_title_font, x9
	bl	"_objc_msgSend$boldSystemFontOfSize:"
	str	x0, [sp, #32]
	ldr	x0, [sp, #24]
	ldr	x2, [sp, #32]
	bl	"_objc_msgSend$setFont:"
	ldr	x0, [sp, #16]
	ldr	x2, [sp, #24]
	bl	"_objc_msgSend$addSubview:"

	; Intro note
	adrp	x0, _asm_clipboard_cstr_clipboard_note@PAGE
	add	x0, x0, _asm_clipboard_cstr_clipboard_note@PAGEOFF
	bl	_asm_make_nsstring_from_utf8
	mov	x2, x0
	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_clipboard_note
	bl	_asm_make_label
	str	x0, [sp, #40]

	ASM_LOAD_CLASSREF x0, _asm_classref_NSFont, x8
	ASM_LOAD_DOUBLE d0, _asm_size_clipboard_note_font, x9
	bl	"_objc_msgSend$systemFontOfSize:"
	str	x0, [sp, #48]
	ldr	x0, [sp, #40]
	ldr	x2, [sp, #48]
	bl	"_objc_msgSend$setFont:"
	ldr	x0, [sp, #16]
	ldr	x2, [sp, #40]
	bl	"_objc_msgSend$addSubview:"

	; Editable payload field
	adrp	x0, _asm_clipboard_cstr_clipboard_seed_value@PAGE
	add	x0, x0, _asm_clipboard_cstr_clipboard_seed_value@PAGEOFF
	bl	_asm_make_nsstring_from_utf8
	mov	x2, x0
	ASM_LOAD_RECT x8, _asm_rect_clipboard_field
	bl	_asm_make_clipboard_text_field
	str	x0, [sp, #56]
	adrp	x8, _asm_clipboard_text_field_slot@PAGE
	str	x0, [x8, _asm_clipboard_text_field_slot@PAGEOFF]
	ldr	x0, [sp, #16]
	ldr	x2, [sp, #56]
	bl	"_objc_msgSend$addSubview:"

	; Copy button
	adrp	x0, _asm_clipboard_cstr_sel_copyClipboardExample@PAGE
	add	x0, x0, _asm_clipboard_cstr_sel_copyClipboardExample@PAGEOFF
	bl	_sel_registerName
	str	x0, [sp, #64]

	adrp	x0, _asm_clipboard_cstr_clipboard_copy_button@PAGE
	add	x0, x0, _asm_clipboard_cstr_clipboard_copy_button@PAGEOFF
	bl	_asm_make_nsstring_from_utf8
	mov	x2, x0
	ldr	x3, [sp, #64]
	ASM_LOAD_RECT x8, _asm_rect_clipboard_copy_button
	ldr	x0, [sp, #8]
	bl	_asm_make_button
	str	x0, [sp, #72]
	ldr	x0, [sp, #16]
	ldr	x2, [sp, #72]
	bl	"_objc_msgSend$addSubview:"

	; Paste button
	adrp	x0, _asm_clipboard_cstr_sel_pasteClipboardExample@PAGE
	add	x0, x0, _asm_clipboard_cstr_sel_pasteClipboardExample@PAGEOFF
	bl	_sel_registerName
	str	x0, [sp, #80]

	adrp	x0, _asm_clipboard_cstr_clipboard_paste_button@PAGE
	add	x0, x0, _asm_clipboard_cstr_clipboard_paste_button@PAGEOFF
	bl	_asm_make_nsstring_from_utf8
	mov	x2, x0
	ldr	x3, [sp, #80]
	ASM_LOAD_RECT x8, _asm_rect_clipboard_paste_button
	ldr	x0, [sp, #8]
	bl	_asm_make_button
	str	x0, [sp, #88]
	ldr	x0, [sp, #16]
	ldr	x2, [sp, #88]
	bl	"_objc_msgSend$addSubview:"

	; Shared status label
	adrp	x0, _asm_clipboard_cstr_clipboard_status_idle@PAGE
	add	x0, x0, _asm_clipboard_cstr_clipboard_status_idle@PAGEOFF
	bl	_asm_make_nsstring_from_utf8
	mov	x2, x0
	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_clipboard_status
	bl	_asm_make_label
	str	x0, [sp, #96]
	adrp	x8, _asm_clipboard_status_label_slot@PAGE
	str	x0, [x8, _asm_clipboard_status_label_slot@PAGEOFF]
	ldr	x0, [sp, #16]
	ldr	x2, [sp, #96]
	bl	"_objc_msgSend$addSubview:"

	; Drop-target note
	adrp	x0, _asm_clipboard_cstr_clipboard_drop_note@PAGE
	add	x0, x0, _asm_clipboard_cstr_clipboard_drop_note@PAGEOFF
	bl	_asm_make_nsstring_from_utf8
	mov	x2, x0
	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_clipboard_drop_note
	bl	_asm_make_label
	str	x0, [sp, #104]
	ldr	x0, [sp, #16]
	ldr	x2, [sp, #104]
	bl	"_objc_msgSend$addSubview:"

	; Live drop target
	ASM_LOAD_RECT x8, _asm_rect_clipboard_drop_view
	bl	_asm_make_clipboard_drop_view
	str	x0, [sp, #112]
	ldr	x0, [sp, #16]
	ldr	x2, [sp, #112]
	bl	"_objc_msgSend$addSubview:"

	ldp	x29, x30, [sp, #176]
	add	sp, sp, #192
	ret
