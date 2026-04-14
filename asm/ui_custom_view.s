; Custom drawing and event-handling reference pane.
;
; This module is deliberately self-contained so future agents can copy it as a
; template without needing shared-file edits first. It demonstrates four Cocoa
; patterns that are often awkward in assembly:
; 1. registering an NSView subclass at runtime
; 2. drawing a custom surface in `drawRect:`
; 3. reacting to mouse input with `mouseDown:`
; 4. making a view participate in the key-view loop with `acceptsFirstResponder`
;
; The implementation keeps state intentionally simple: a few global counters and
; flags track the current interaction mode for the single custom canvas view.
; That keeps the example easy to copy while still showing live, visible feedback.

.section __TEXT,__cstring,cstring_literals
_asm_custom_cstr_class_NSView:
	.asciz "NSView"

_asm_custom_cstr_class_NSTextField:
	.asciz "NSTextField"

_asm_custom_cstr_class_NSColor:
	.asciz "NSColor"

_asm_custom_cstr_class_NSBezierPath:
	.asciz "NSBezierPath"

_asm_custom_cstr_class_NSFont:
	.asciz "NSFont"

_asm_custom_cstr_class_NSWindow:
	.asciz "NSWindow"

_asm_custom_cstr_class_NSString:
	.asciz "NSString"

_asm_custom_cstr_class_ASMReferenceCustomView:
	.asciz "ASMReferenceCustomView"

_asm_custom_cstr_class_ASMReferenceCustomButton:
	.asciz "ASMReferenceCustomButton"

_asm_custom_cstr_custom_empty_string:
	.asciz ""

_asm_custom_cstr_custom_title:
	.asciz "Drawing & Events"

_asm_custom_cstr_custom_note:
	.asciz "This pane now pairs a native NSButton with a custom NSView replacement, then keeps the larger canvas below for drawRect: and event examples."

_asm_custom_cstr_native_heading:
	.asciz "Cocoa NSButton"

_asm_custom_cstr_custom_heading:
	.asciz "Custom NSView button"

_asm_custom_cstr_native_button:
	.asciz "Native Button"

_asm_custom_cstr_custom_button:
	.asciz "Custom Button"

_asm_custom_cstr_comparison_status_idle:
	.asciz "Use either button. The left one is AppKit; the right one is drawn and clicked by a custom NSView subclass."

_asm_custom_cstr_comparison_status_native:
	.asciz "Cocoa button fired through target/action on DemoController."

_asm_custom_cstr_comparison_status_custom:
	.asciz "Custom button fired through mouseDown: on a runtime-registered NSView subclass."

_asm_custom_cstr_sel_stringWithUTF8String:
	.asciz "stringWithUTF8String:"

_asm_custom_cstr_sel_initWithFrame:
	.asciz "initWithFrame:"

_asm_custom_cstr_sel_setBezeled:
	.asciz "setBezeled:"

_asm_custom_cstr_sel_setBordered:
	.asciz "setBordered:"

_asm_custom_cstr_sel_setEditable:
	.asciz "setEditable:"

_asm_custom_cstr_sel_setSelectable:
	.asciz "setSelectable:"

_asm_custom_cstr_sel_setDrawsBackground:
	.asciz "setDrawsBackground:"

_asm_custom_cstr_sel_setStringValue:
	.asciz "setStringValue:"

_asm_custom_cstr_sel_setFont:
	.asciz "setFont:"

_asm_custom_cstr_sel_setTextColor:
	.asciz "setTextColor:"

_asm_custom_cstr_sel_setAlignment:
	.asciz "setAlignment:"

_asm_custom_cstr_sel_addSubview:
	.asciz "addSubview:"

_asm_custom_cstr_sel_window:
	.asciz "window"

_asm_custom_cstr_sel_makeFirstResponder:
	.asciz "makeFirstResponder:"

_asm_custom_cstr_sel_setNeedsDisplay:
	.asciz "setNeedsDisplay:"

_asm_custom_cstr_sel_isFlipped:
	.asciz "isFlipped"

_asm_custom_cstr_sel_isOpaque:
	.asciz "isOpaque"

_asm_custom_cstr_sel_acceptsFirstResponder:
	.asciz "acceptsFirstResponder"

_asm_custom_cstr_sel_becomeFirstResponder:
	.asciz "becomeFirstResponder"

_asm_custom_cstr_sel_resignFirstResponder:
	.asciz "resignFirstResponder"

_asm_custom_cstr_sel_drawRect:
	.asciz "drawRect:"

_asm_custom_cstr_sel_mouseDown:
	.asciz "mouseDown:"

_asm_custom_cstr_sel_keyDown:
	.asciz "keyDown:"

_asm_custom_cstr_sel_charactersIgnoringModifiers:
	.asciz "charactersIgnoringModifiers"

_asm_custom_cstr_sel_UTF8String:
	.asciz "UTF8String"

_asm_custom_cstr_sel_windowBackgroundColor:
	.asciz "windowBackgroundColor"

_asm_custom_cstr_sel_controlBackgroundColor:
	.asciz "controlBackgroundColor"

_asm_custom_cstr_sel_separatorColor:
	.asciz "separatorColor"

_asm_custom_cstr_sel_controlAccentColor:
	.asciz "controlAccentColor"

_asm_custom_cstr_sel_systemBlueColor:
	.asciz "systemBlueColor"

_asm_custom_cstr_sel_systemGreenColor:
	.asciz "systemGreenColor"

_asm_custom_cstr_sel_systemRedColor:
	.asciz "systemRedColor"

_asm_custom_cstr_sel_labelColor:
	.asciz "labelColor"

_asm_custom_cstr_sel_secondaryLabelColor:
	.asciz "secondaryLabelColor"

_asm_custom_cstr_sel_bezierPathWithRect:
	.asciz "bezierPathWithRect:"

_asm_custom_cstr_sel_bezierPathWithOvalInRect:
	.asciz "bezierPathWithOvalInRect:"

_asm_custom_cstr_sel_fill:
	.asciz "fill"

_asm_custom_cstr_sel_stroke:
	.asciz "stroke"

_asm_custom_cstr_sel_setLineWidth:
	.asciz "setLineWidth:"

_asm_custom_cstr_sel_boldSystemFontOfSize:
	.asciz "boldSystemFontOfSize:"

_asm_custom_cstr_sel_systemFontOfSize:
	.asciz "systemFontOfSize:"

_asm_custom_cstr_sel_bounds:
	.asciz "bounds"

_asm_custom_cstr_sel_nativeReplacementPressed:
	.asciz "nativeReplacementPressed:"

_asm_custom_cstr_type_bool:
	.asciz "c@:"

_asm_custom_cstr_type_drawRect:
	.asciz "v@:{CGRect={CGPoint=dd}{CGSize=dd}}"

_asm_custom_cstr_type_event:
	.asciz "v@:@"

_asm_custom_cstr_type_action:
	.asciz "v@:@"

.section __TEXT,__const
.p2align 3
_asm_rect_custom_title:
	.double 280.0, 350.0, 220.0, 22.0

.p2align 3
_asm_rect_custom_note:
	.double 280.0, 326.0, 620.0, 22.0

.p2align 3
_asm_rect_custom_native_heading:
	.double 280.0, 294.0, 180.0, 18.0

.p2align 3
_asm_rect_custom_native_button:
	.double 280.0, 252.0, 180.0, 32.0

.p2align 3
_asm_rect_custom_replacement_heading:
	.double 520.0, 294.0, 180.0, 18.0

.p2align 3
_asm_rect_custom_replacement_button_frame:
	.double 520.0, 248.0, 180.0, 38.0

.p2align 3
_asm_rect_custom_replacement_label_inset:
	.double 28.0, 9.0, 124.0, 18.0

.p2align 3
_asm_rect_custom_replacement_status:
	.double 280.0, 220.0, 620.0, 18.0

.p2align 3
_asm_rect_custom_canvas_frame:
	.double 280.0, 24.0, 420.0, 184.0

.p2align 3
_asm_rect_custom_canvas_outer:
	.double 0.0, 0.0, 420.0, 184.0

.p2align 3
_asm_rect_custom_canvas_panel:
	.double 16.0, 16.0, 388.0, 152.0

.p2align 3
_asm_rect_custom_canvas_bar:
	.double 32.0, 108.0, 40.0, 14.0

.p2align 3
_asm_rect_custom_canvas_chip:
	.double 344.0, 24.0, 24.0, 24.0

.p2align 3
_asm_rect_custom_button_outer:
	.double 0.0, 0.0, 180.0, 38.0

.p2align 3
_asm_rect_custom_button_inner:
	.double 1.0, 1.0, 178.0, 36.0

.p2align 3
_asm_rect_custom_button_bar:
	.double 14.0, 28.0, 24.0, 4.0

.p2align 3
_asm_size_custom_title_font:
	.double 18.0

.p2align 3
_asm_size_custom_note_font:
	.double 13.0

.p2align 3
_asm_size_custom_button_font:
	.double 13.0

.p2align 3
_asm_size_custom_border_width_focused:
	.double 2.0

.p2align 3
_asm_size_custom_border_width_idle:
	.double 1.0

.section __DATA,__data
.p2align 3
.globl _asm_custom_view_class_slot
_asm_custom_view_class_slot:
	.quad 0

.p2align 3
.globl _asm_custom_view_click_count
_asm_custom_view_click_count:
	.quad 0

.p2align 3
.globl _asm_custom_view_focus_flag
_asm_custom_view_focus_flag:
	.quad 0

.p2align 3
.globl _asm_custom_view_last_event_kind
_asm_custom_view_last_event_kind:
	.quad 0

.p2align 3
.globl _asm_custom_view_last_key_code
_asm_custom_view_last_key_code:
	.quad 0

.p2align 3
.globl _asm_custom_button_class_slot
_asm_custom_button_class_slot:
	.quad 0

.p2align 3
.globl _asm_custom_button_click_count
_asm_custom_button_click_count:
	.quad 0

.p2align 3
.globl _asm_custom_replacement_status_label_slot
_asm_custom_replacement_status_label_slot:
	.quad 0

.section __TEXT,__text,regular,pure_instructions

; Convert a UTF-8 C string into an autoreleased NSString.
; The null guard is important because the key-event path may hand us a missing
; UTF-8 pointer for non-printing input.
.globl _asm_custom_make_nsstring_from_utf8
.p2align 2
_asm_custom_make_nsstring_from_utf8:
	sub	sp, sp, #80
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64

	cbz	x0, Lcustom_nsstring_empty
	str	x0, [sp, #8]
	b	Lcustom_nsstring_call

Lcustom_nsstring_empty:
	adrp	x0, _asm_custom_cstr_custom_empty_string@PAGE
	add	x0, x0, _asm_custom_cstr_custom_empty_string@PAGEOFF
	str	x0, [sp, #8]

Lcustom_nsstring_call:
	adrp	x0, _asm_custom_cstr_class_NSString@PAGE
	add	x0, x0, _asm_custom_cstr_class_NSString@PAGEOFF
	bl	_objc_getClass
	ldr	x2, [sp, #8]
	bl	"_objc_msgSend$stringWithUTF8String:"

	ldp	x29, x30, [sp, #64]
	add	sp, sp, #80
	ret

; Build a plain text label without depending on any shared helper module.
; The builder uses this for both the heading and the explanatory note.
.globl _asm_custom_make_label
.p2align 2
_asm_custom_make_label:
	sub	sp, sp, #128
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112

	str	x2, [sp, #8]                    ; UTF-8 text
	str	d0, [sp, #16]
	str	d1, [sp, #24]
	str	d2, [sp, #32]
	str	d3, [sp, #40]

	adrp	x0, _asm_custom_cstr_class_NSTextField@PAGE
	add	x0, x0, _asm_custom_cstr_class_NSTextField@PAGEOFF
	bl	_objc_getClass
	bl	_objc_alloc

	ldr	d0, [sp, #16]
	ldr	d1, [sp, #24]
	ldr	d2, [sp, #32]
	ldr	d3, [sp, #40]
	bl	"_objc_msgSend$initWithFrame:"
	str	x0, [sp, #48]

	; Standard label configuration: no bezel, no border, no editing, and
	; background off so the label behaves like a native AppKit heading.
	ldr	x0, [sp, #48]
	mov	w2, #0
	bl	"_objc_msgSend$setBezeled:"

	ldr	x0, [sp, #48]
	mov	w2, #0
	bl	"_objc_msgSend$setBordered:"

	ldr	x0, [sp, #48]
	mov	w2, #0
	bl	"_objc_msgSend$setEditable:"

	ldr	x0, [sp, #48]
	mov	w2, #1
	bl	"_objc_msgSend$setSelectable:"

	ldr	x0, [sp, #48]
	mov	w2, #0
	bl	"_objc_msgSend$setDrawsBackground:"

	ldr	x0, [sp, #48]
	ldr	x0, [sp, #8]
	bl	_asm_custom_make_nsstring_from_utf8
	mov	x2, x0
	ldr	x0, [sp, #48]
	bl	"_objc_msgSend$setStringValue:"

	ldr	x0, [sp, #48]
	ldp	x29, x30, [sp, #112]
	add	sp, sp, #128
	b	_objc_autoreleaseReturnValue

; Create a class method helper for NSBezierPath rectangles.
.globl _asm_make_bezier_path_with_rect
.p2align 2
_asm_make_bezier_path_with_rect:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48

	adrp	x0, _asm_custom_cstr_class_NSBezierPath@PAGE
	add	x0, x0, _asm_custom_cstr_class_NSBezierPath@PAGEOFF
	bl	_objc_getClass
	bl	"_objc_msgSend$bezierPathWithRect:"

	ldp	x29, x30, [sp, #48]
	add	sp, sp, #64
	ret

; Create a class method helper for NSBezierPath ovals.
.globl _asm_make_bezier_path_with_oval
.p2align 2
_asm_make_bezier_path_with_oval:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48

	adrp	x0, _asm_custom_cstr_class_NSBezierPath@PAGE
	add	x0, x0, _asm_custom_cstr_class_NSBezierPath@PAGEOFF
	bl	_objc_getClass
	bl	"_objc_msgSend$bezierPathWithOvalInRect:"

	ldp	x29, x30, [sp, #48]
	add	sp, sp, #64
	ret

; Shared status helper for the side-by-side replacement row. Both the native
; AppKit button and the custom-drawn view update the same label so the user can
; compare the dispatch path without changing panes.
.globl _asm_custom_replacement_set_status_utf8
.p2align 2
_asm_custom_replacement_set_status_utf8:
	sub	sp, sp, #80
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64

	str	x0, [sp, #8]                    ; UTF-8 message

	adrp	x8, _asm_custom_replacement_status_label_slot@PAGE
	ldr	x9, [x8, _asm_custom_replacement_status_label_slot@PAGEOFF]
	cbz	x9, Lcustom_replacement_status_done

	ldr	x0, [sp, #8]
	bl	_asm_custom_make_nsstring_from_utf8
	str	x0, [sp, #16]

	adrp	x8, _asm_custom_replacement_status_label_slot@PAGE
	ldr	x0, [x8, _asm_custom_replacement_status_label_slot@PAGEOFF]
	ldr	x2, [sp, #16]
	bl	"_objc_msgSend$setStringValue:"

Lcustom_replacement_status_done:
	ldp	x29, x30, [sp, #64]
	add	sp, sp, #80
	ret

; Native comparison action. This keeps the left-hand Cocoa control honest:
; it still uses the normal target/action path on DemoController.
.globl _asm_custom_native_replacement_pressed
.p2align 2
_asm_custom_native_replacement_pressed:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48

	adrp	x0, _asm_custom_cstr_comparison_status_native@PAGE
	add	x0, x0, _asm_custom_cstr_comparison_status_native@PAGEOFF
	bl	_asm_custom_replacement_set_status_utf8

	ldp	x29, x30, [sp, #48]
	add	sp, sp, #64
	ret

; Register the single DemoController action that powers the Cocoa side of the
; comparison row.
.globl _asm_register_custom_replacement_methods
.p2align 2
_asm_register_custom_replacement_methods:
	sub	sp, sp, #80
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64

	ASM_LOAD_CLASSREF x0, _asm_classref_DemoController, x8
	str	x0, [sp, #8]

	adrp	x0, _asm_custom_cstr_sel_nativeReplacementPressed@PAGE
	add	x0, x0, _asm_custom_cstr_sel_nativeReplacementPressed@PAGEOFF
	bl	_sel_registerName
	str	x0, [sp, #16]

	ldr	x0, [sp, #8]
	ldr	x1, [sp, #16]
	adrp	x2, _asm_custom_native_replacement_pressed@PAGE
	add	x2, x2, _asm_custom_native_replacement_pressed@PAGEOFF
	adrp	x3, _asm_custom_cstr_type_action@PAGE
	add	x3, x3, _asm_custom_cstr_type_action@PAGEOFF
	bl	_class_addMethod

	ldp	x29, x30, [sp, #64]
	add	sp, sp, #80
	ret

; Register a second runtime subclass that behaves like a very small custom
; button. It does not use NSButton at all; it draws itself and handles clicks
; directly through mouseDown:.
.globl _asm_register_custom_button_class
.p2align 2
_asm_register_custom_button_class:
	sub	sp, sp, #144
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128

	adrp	x8, _asm_custom_button_class_slot@PAGE
	ldr	x9, [x8, _asm_custom_button_class_slot@PAGEOFF]
	cbnz	x9, Lcustom_button_class_done

	adrp	x0, _asm_custom_cstr_class_ASMReferenceCustomButton@PAGE
	add	x0, x0, _asm_custom_cstr_class_ASMReferenceCustomButton@PAGEOFF
	bl	_objc_getClass
	cbnz	x0, Lcustom_button_class_store_existing

	adrp	x0, _asm_custom_cstr_class_NSView@PAGE
	add	x0, x0, _asm_custom_cstr_class_NSView@PAGEOFF
	bl	_objc_getClass
	str	x0, [sp, #8]                    ; superclass

	adrp	x1, _asm_custom_cstr_class_ASMReferenceCustomButton@PAGE
	add	x1, x1, _asm_custom_cstr_class_ASMReferenceCustomButton@PAGEOFF
	mov	x2, #0
	bl	_objc_allocateClassPair
	str	x0, [sp, #16]                   ; new class

	ldr	x0, [sp, #16]
	adrp	x1, _asm_custom_cstr_sel_isFlipped@PAGE
	add	x1, x1, _asm_custom_cstr_sel_isFlipped@PAGEOFF
	bl	_sel_registerName
	str	x0, [sp, #24]
	ldr	x0, [sp, #16]
	ldr	x1, [sp, #24]
	adrp	x2, _asm_custom_view_is_flipped@PAGE
	add	x2, x2, _asm_custom_view_is_flipped@PAGEOFF
	adrp	x3, _asm_custom_cstr_type_bool@PAGE
	add	x3, x3, _asm_custom_cstr_type_bool@PAGEOFF
	bl	_class_addMethod

	ldr	x0, [sp, #16]
	adrp	x1, _asm_custom_cstr_sel_isOpaque@PAGE
	add	x1, x1, _asm_custom_cstr_sel_isOpaque@PAGEOFF
	bl	_sel_registerName
	str	x0, [sp, #32]
	ldr	x0, [sp, #16]
	ldr	x1, [sp, #32]
	adrp	x2, _asm_custom_view_is_opaque@PAGE
	add	x2, x2, _asm_custom_view_is_opaque@PAGEOFF
	adrp	x3, _asm_custom_cstr_type_bool@PAGE
	add	x3, x3, _asm_custom_cstr_type_bool@PAGEOFF
	bl	_class_addMethod

	ldr	x0, [sp, #16]
	adrp	x1, _asm_custom_cstr_sel_drawRect@PAGE
	add	x1, x1, _asm_custom_cstr_sel_drawRect@PAGEOFF
	bl	_sel_registerName
	str	x0, [sp, #40]
	ldr	x0, [sp, #16]
	ldr	x1, [sp, #40]
	adrp	x2, _asm_custom_button_draw_rect@PAGE
	add	x2, x2, _asm_custom_button_draw_rect@PAGEOFF
	adrp	x3, _asm_custom_cstr_type_drawRect@PAGE
	add	x3, x3, _asm_custom_cstr_type_drawRect@PAGEOFF
	bl	_class_addMethod

	ldr	x0, [sp, #16]
	adrp	x1, _asm_custom_cstr_sel_mouseDown@PAGE
	add	x1, x1, _asm_custom_cstr_sel_mouseDown@PAGEOFF
	bl	_sel_registerName
	str	x0, [sp, #48]
	ldr	x0, [sp, #16]
	ldr	x1, [sp, #48]
	adrp	x2, _asm_custom_button_mouse_down@PAGE
	add	x2, x2, _asm_custom_button_mouse_down@PAGEOFF
	adrp	x3, _asm_custom_cstr_type_event@PAGE
	add	x3, x3, _asm_custom_cstr_type_event@PAGEOFF
	bl	_class_addMethod

	ldr	x0, [sp, #16]
	bl	_objc_registerClassPair
	ldr	x0, [sp, #16]

Lcustom_button_class_store_existing:
	adrp	x8, _asm_custom_button_class_slot@PAGE
	str	x0, [x8, _asm_custom_button_class_slot@PAGEOFF]

Lcustom_button_class_done:
	ldp	x29, x30, [sp, #128]
	add	sp, sp, #144
	ret

; Small constructor for the custom button replacement. The button face is
; custom-drawn, but the title is still hosted by a plain NSTextField subview so
; the example stays focused on replacing the chrome and click handling first.
.globl _asm_make_custom_button_view
.p2align 2
_asm_make_custom_button_view:
	sub	sp, sp, #176
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160

	str	d0, [sp, #8]
	str	d1, [sp, #16]
	str	d2, [sp, #24]
	str	d3, [sp, #32]

	bl	_asm_register_custom_button_class

	adrp	x8, _asm_custom_button_class_slot@PAGE
	ldr	x0, [x8, _asm_custom_button_class_slot@PAGEOFF]
	bl	_objc_alloc

	ldr	d0, [sp, #8]
	ldr	d1, [sp, #16]
	ldr	d2, [sp, #24]
	ldr	d3, [sp, #32]
	bl	"_objc_msgSend$initWithFrame:"
	str	x0, [sp, #40]

	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_custom_replacement_label_inset
	adrp	x2, _asm_custom_cstr_custom_button@PAGE
	add	x2, x2, _asm_custom_cstr_custom_button@PAGEOFF
	bl	_asm_custom_make_label
	str	x0, [sp, #48]

	ldr	x0, [sp, #48]
	mov	w2, #0
	bl	"_objc_msgSend$setSelectable:"

	ldr	x0, [sp, #48]
	mov	x2, #2                        ; center alignment
	bl	"_objc_msgSend$setAlignment:"

	adrp	x0, _asm_custom_cstr_class_NSFont@PAGE
	add	x0, x0, _asm_custom_cstr_class_NSFont@PAGEOFF
	bl	_objc_getClass
	ASM_LOAD_DOUBLE d0, _asm_size_custom_button_font, x8
	bl	"_objc_msgSend$boldSystemFontOfSize:"
	str	x0, [sp, #56]

	ldr	x0, [sp, #48]
	ldr	x2, [sp, #56]
	bl	"_objc_msgSend$setFont:"

	adrp	x0, _asm_custom_cstr_class_NSColor@PAGE
	add	x0, x0, _asm_custom_cstr_class_NSColor@PAGEOFF
	bl	_objc_getClass
	bl	"_objc_msgSend$labelColor"
	str	x0, [sp, #64]

	ldr	x0, [sp, #48]
	ldr	x2, [sp, #64]
	bl	"_objc_msgSend$setTextColor:"

	ldr	x0, [sp, #40]
	ldr	x2, [sp, #48]
	bl	"_objc_msgSend$addSubview:"

	ldr	x0, [sp, #40]
	ldp	x29, x30, [sp, #160]
	add	sp, sp, #176
	b	_objc_autoreleaseReturnValue

; Register the runtime subclass once. The class is a plain NSView subclass and
; does not need ivars because the reference state lives in local globals.
.globl _asm_register_custom_view_class
.p2align 2
_asm_register_custom_view_class:
	sub	sp, sp, #160
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144

	adrp	x8, _asm_custom_view_class_slot@PAGE
	ldr	x9, [x8, _asm_custom_view_class_slot@PAGEOFF]
	cbnz	x9, Lcustom_view_class_done

	adrp	x0, _asm_custom_cstr_class_ASMReferenceCustomView@PAGE
	add	x0, x0, _asm_custom_cstr_class_ASMReferenceCustomView@PAGEOFF
	bl	_objc_getClass
	cbnz	x0, Lcustom_view_class_store_existing

	adrp	x0, _asm_custom_cstr_class_NSView@PAGE
	add	x0, x0, _asm_custom_cstr_class_NSView@PAGEOFF
	bl	_objc_getClass
	str	x0, [sp, #8]                    ; superclass

	adrp	x1, _asm_custom_cstr_class_ASMReferenceCustomView@PAGE
	add	x1, x1, _asm_custom_cstr_class_ASMReferenceCustomView@PAGEOFF
	mov	x2, #0
	bl	_objc_allocateClassPair
	str	x0, [sp, #16]                   ; newly allocated class

	; `class_addMethod` only needs the IMP pointer and the Objective-C type
	; encoding. The method bodies are all in this file, so the class can stay
	; compact and easy to read.
	ldr	x0, [sp, #16]
	adrp	x1, _asm_custom_cstr_sel_isFlipped@PAGE
	add	x1, x1, _asm_custom_cstr_sel_isFlipped@PAGEOFF
	bl	_sel_registerName
	str	x0, [sp, #24]
	ldr	x0, [sp, #16]
	ldr	x1, [sp, #24]
	adrp	x2, _asm_custom_view_is_flipped@PAGE
	add	x2, x2, _asm_custom_view_is_flipped@PAGEOFF
	adrp	x3, _asm_custom_cstr_type_bool@PAGE
	add	x3, x3, _asm_custom_cstr_type_bool@PAGEOFF
	bl	_class_addMethod

	ldr	x0, [sp, #16]
	adrp	x1, _asm_custom_cstr_sel_isOpaque@PAGE
	add	x1, x1, _asm_custom_cstr_sel_isOpaque@PAGEOFF
	bl	_sel_registerName
	str	x0, [sp, #32]
	ldr	x0, [sp, #16]
	ldr	x1, [sp, #32]
	adrp	x2, _asm_custom_view_is_opaque@PAGE
	add	x2, x2, _asm_custom_view_is_opaque@PAGEOFF
	adrp	x3, _asm_custom_cstr_type_bool@PAGE
	add	x3, x3, _asm_custom_cstr_type_bool@PAGEOFF
	bl	_class_addMethod

	ldr	x0, [sp, #16]
	adrp	x1, _asm_custom_cstr_sel_acceptsFirstResponder@PAGE
	add	x1, x1, _asm_custom_cstr_sel_acceptsFirstResponder@PAGEOFF
	bl	_sel_registerName
	str	x0, [sp, #40]
	ldr	x0, [sp, #16]
	ldr	x1, [sp, #40]
	adrp	x2, _asm_custom_view_accepts_first_responder@PAGE
	add	x2, x2, _asm_custom_view_accepts_first_responder@PAGEOFF
	adrp	x3, _asm_custom_cstr_type_bool@PAGE
	add	x3, x3, _asm_custom_cstr_type_bool@PAGEOFF
	bl	_class_addMethod

	ldr	x0, [sp, #16]
	adrp	x1, _asm_custom_cstr_sel_becomeFirstResponder@PAGE
	add	x1, x1, _asm_custom_cstr_sel_becomeFirstResponder@PAGEOFF
	bl	_sel_registerName
	str	x0, [sp, #48]
	ldr	x0, [sp, #16]
	ldr	x1, [sp, #48]
	adrp	x2, _asm_custom_view_become_first_responder@PAGE
	add	x2, x2, _asm_custom_view_become_first_responder@PAGEOFF
	adrp	x3, _asm_custom_cstr_type_bool@PAGE
	add	x3, x3, _asm_custom_cstr_type_bool@PAGEOFF
	bl	_class_addMethod

	ldr	x0, [sp, #16]
	adrp	x1, _asm_custom_cstr_sel_resignFirstResponder@PAGE
	add	x1, x1, _asm_custom_cstr_sel_resignFirstResponder@PAGEOFF
	bl	_sel_registerName
	str	x0, [sp, #56]
	ldr	x0, [sp, #16]
	ldr	x1, [sp, #56]
	adrp	x2, _asm_custom_view_resign_first_responder@PAGE
	add	x2, x2, _asm_custom_view_resign_first_responder@PAGEOFF
	adrp	x3, _asm_custom_cstr_type_bool@PAGE
	add	x3, x3, _asm_custom_cstr_type_bool@PAGEOFF
	bl	_class_addMethod

	ldr	x0, [sp, #16]
	adrp	x1, _asm_custom_cstr_sel_drawRect@PAGE
	add	x1, x1, _asm_custom_cstr_sel_drawRect@PAGEOFF
	bl	_sel_registerName
	str	x0, [sp, #64]
	ldr	x0, [sp, #16]
	ldr	x1, [sp, #64]
	adrp	x2, _asm_custom_view_draw_rect@PAGE
	add	x2, x2, _asm_custom_view_draw_rect@PAGEOFF
	adrp	x3, _asm_custom_cstr_type_drawRect@PAGE
	add	x3, x3, _asm_custom_cstr_type_drawRect@PAGEOFF
	bl	_class_addMethod

	ldr	x0, [sp, #16]
	adrp	x1, _asm_custom_cstr_sel_mouseDown@PAGE
	add	x1, x1, _asm_custom_cstr_sel_mouseDown@PAGEOFF
	bl	_sel_registerName
	str	x0, [sp, #72]
	ldr	x0, [sp, #16]
	ldr	x1, [sp, #72]
	adrp	x2, _asm_custom_view_mouse_down@PAGE
	add	x2, x2, _asm_custom_view_mouse_down@PAGEOFF
	adrp	x3, _asm_custom_cstr_type_event@PAGE
	add	x3, x3, _asm_custom_cstr_type_event@PAGEOFF
	bl	_class_addMethod

	ldr	x0, [sp, #16]
	adrp	x1, _asm_custom_cstr_sel_keyDown@PAGE
	add	x1, x1, _asm_custom_cstr_sel_keyDown@PAGEOFF
	bl	_sel_registerName
	str	x0, [sp, #80]
	ldr	x0, [sp, #16]
	ldr	x1, [sp, #80]
	adrp	x2, _asm_custom_view_key_down@PAGE
	add	x2, x2, _asm_custom_view_key_down@PAGEOFF
	adrp	x3, _asm_custom_cstr_type_event@PAGE
	add	x3, x3, _asm_custom_cstr_type_event@PAGEOFF
	bl	_class_addMethod

	ldr	x0, [sp, #16]
	bl	_objc_registerClassPair
	ldr	x0, [sp, #16]

Lcustom_view_class_store_existing:
	adrp	x8, _asm_custom_view_class_slot@PAGE
	str	x0, [x8, _asm_custom_view_class_slot@PAGEOFF]

Lcustom_view_class_done:
	ldp	x29, x30, [sp, #144]
	add	sp, sp, #160
	ret

; Small constructor for the runtime subclass instance.
.globl _asm_make_custom_view
.p2align 2
_asm_make_custom_view:
	sub	sp, sp, #96
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80

	str	d0, [sp, #8]
	str	d1, [sp, #16]
	str	d2, [sp, #24]
	str	d3, [sp, #32]

	bl	_asm_register_custom_view_class

	adrp	x8, _asm_custom_view_class_slot@PAGE
	ldr	x0, [x8, _asm_custom_view_class_slot@PAGEOFF]
	bl	_objc_alloc

	ldr	d0, [sp, #8]
	ldr	d1, [sp, #16]
	ldr	d2, [sp, #24]
	ldr	d3, [sp, #32]
	bl	"_objc_msgSend$initWithFrame:"

	ldp	x29, x30, [sp, #80]
	add	sp, sp, #96
	b	_objc_autoreleaseReturnValue

; `isFlipped` is the easiest way to make assembly layout math feel natural.
; With a flipped view, y=0 starts at the top-left just like the other panes.
.globl _asm_custom_view_is_flipped
.p2align 2
_asm_custom_view_is_flipped:
	mov	w0, #1
	ret

; The pane is intentionally opaque because `drawRect:` repaints the full area.
.globl _asm_custom_view_is_opaque
.p2align 2
_asm_custom_view_is_opaque:
	mov	w0, #1
	ret

; Returning YES here lets the custom view accept keyboard focus once the user
; clicks it or the builder asks the window to focus it.
.globl _asm_custom_view_accepts_first_responder
.p2align 2
_asm_custom_view_accepts_first_responder:
	mov	w0, #1
	ret

; Becoming first responder updates a small global focus flag and redraws the
; canvas so the border can switch from neutral gray to accent blue.
.globl _asm_custom_view_become_first_responder
.p2align 2
_asm_custom_view_become_first_responder:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48

	str	x0, [sp, #8]
	adrp	x8, _asm_custom_view_focus_flag@PAGE
	mov	x9, #1
	str	x9, [x8, _asm_custom_view_focus_flag@PAGEOFF]

	ldr	x0, [sp, #8]
	mov	w2, #1
	bl	"_objc_msgSend$setNeedsDisplay:"

	mov	w0, #1
	ldp	x29, x30, [sp, #48]
	add	sp, sp, #64
	ret

; Resigning first responder clears the same focus flag and redraws the border.
.globl _asm_custom_view_resign_first_responder
.p2align 2
_asm_custom_view_resign_first_responder:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48

	str	x0, [sp, #8]
	adrp	x8, _asm_custom_view_focus_flag@PAGE
	mov	x9, #0
	str	x9, [x8, _asm_custom_view_focus_flag@PAGEOFF]

	ldr	x0, [sp, #8]
	mov	w2, #1
	bl	"_objc_msgSend$setNeedsDisplay:"

	mov	w0, #1
	ldp	x29, x30, [sp, #48]
	add	sp, sp, #64
	ret

; Helper for mouse clicks:
; - increment the counter
; - mark the last event as mouse-driven
; - ask the window to focus the view so keyboard input works immediately
; - trigger a redraw so the visual state reflects the change
.globl _asm_custom_view_mouse_down
.p2align 2
_asm_custom_view_mouse_down:
	sub	sp, sp, #96
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80

	str	x0, [sp, #8]                    ; self
	str	x2, [sp, #16]                   ; NSEvent *

	adrp	x8, _asm_custom_view_click_count@PAGE
	ldr	x9, [x8, _asm_custom_view_click_count@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _asm_custom_view_click_count@PAGEOFF]

	adrp	x8, _asm_custom_view_last_event_kind@PAGE
	mov	x9, #1
	str	x9, [x8, _asm_custom_view_last_event_kind@PAGEOFF]

	adrp	x8, _asm_custom_view_last_key_code@PAGE
	mov	x9, #0
	str	x9, [x8, _asm_custom_view_last_key_code@PAGEOFF]

	; Make the canvas the first responder so a click is enough to start typing.
	ldr	x0, [sp, #8]
	bl	"_objc_msgSend$window"
	str	x0, [sp, #24]
	cbz	x0, Lcustom_mouse_skip_focus

	ldr	x0, [sp, #24]
	ldr	x2, [sp, #8]
	bl	"_objc_msgSend$makeFirstResponder:"

Lcustom_mouse_skip_focus:
	ldr	x0, [sp, #8]
	mov	w2, #1
	bl	"_objc_msgSend$setNeedsDisplay:"

	ldp	x29, x30, [sp, #80]
	add	sp, sp, #96
	ret

; Helper for keyboard input:
; - read the first printable character from the event
; - `r` resets the demo state
; - any other key increments the counter and switches the chip color to green
; - redraw so the canvas shows the updated state immediately
.globl _asm_custom_view_key_down
.p2align 2
_asm_custom_view_key_down:
	sub	sp, sp, #128
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112

	str	x0, [sp, #8]                    ; self
	str	x2, [sp, #16]                   ; NSEvent *

	ldr	x0, [sp, #16]
	bl	"_objc_msgSend$charactersIgnoringModifiers"
	str	x0, [sp, #24]

	mov	x9, #0
	cbz	x0, Lcustom_key_apply

	ldr	x0, [sp, #24]
	bl	"_objc_msgSend$UTF8String"
	str	x0, [sp, #32]
	cbz	x0, Lcustom_key_apply
	ldrb	w9, [x0]

Lcustom_key_apply:
	adrp	x8, _asm_custom_view_last_key_code@PAGE
	str	x9, [x8, _asm_custom_view_last_key_code@PAGEOFF]

	adrp	x8, _asm_custom_view_last_event_kind@PAGE
	mov	x10, #2
	str	x10, [x8, _asm_custom_view_last_event_kind@PAGEOFF]

	cmp	w9, #'r'
	b.eq	Lcustom_key_reset
	cmp	w9, #'R'
	b.eq	Lcustom_key_reset

	adrp	x8, _asm_custom_view_click_count@PAGE
	ldr	x10, [x8, _asm_custom_view_click_count@PAGEOFF]
	add	x10, x10, #1
	str	x10, [x8, _asm_custom_view_click_count@PAGEOFF]
	b	Lcustom_key_redraw

Lcustom_key_reset:
	adrp	x8, _asm_custom_view_click_count@PAGE
	mov	x10, #0
	str	x10, [x8, _asm_custom_view_click_count@PAGEOFF]

	adrp	x8, _asm_custom_view_last_event_kind@PAGE
	mov	x10, #3
	str	x10, [x8, _asm_custom_view_last_event_kind@PAGEOFF]

Lcustom_key_redraw:
	ldr	x0, [sp, #8]
	mov	w2, #1
	bl	"_objc_msgSend$setNeedsDisplay:"

	ldp	x29, x30, [sp, #112]
	add	sp, sp, #128
	ret

; The custom replacement button keeps its behavior intentionally small:
; clicking it updates the shared comparison label and repaints the accent bar.
.globl _asm_custom_button_mouse_down
.p2align 2
_asm_custom_button_mouse_down:
	sub	sp, sp, #96
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80

	str	x0, [sp, #8]                    ; self

	adrp	x8, _asm_custom_button_click_count@PAGE
	ldr	x9, [x8, _asm_custom_button_click_count@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _asm_custom_button_click_count@PAGEOFF]

	adrp	x0, _asm_custom_cstr_comparison_status_custom@PAGE
	add	x0, x0, _asm_custom_cstr_comparison_status_custom@PAGEOFF
	bl	_asm_custom_replacement_set_status_utf8

	ldr	x0, [sp, #8]
	mov	w2, #1
	bl	"_objc_msgSend$setNeedsDisplay:"

	ldp	x29, x30, [sp, #80]
	add	sp, sp, #96
	ret

; Draw a lightweight button face for the custom replacement row.
; The label is a child NSTextField, while the background and pressed-state bar
; are drawn manually here.
.globl _asm_custom_button_draw_rect
.p2align 2
_asm_custom_button_draw_rect:
	sub	sp, sp, #224
	stp	x29, x30, [sp, #208]
	add	x29, sp, #208

	ASM_LOAD_RECT x8, _asm_rect_custom_button_outer
	bl	_asm_make_bezier_path_with_rect
	str	x0, [sp, #8]

	adrp	x0, _asm_custom_cstr_class_NSColor@PAGE
	add	x0, x0, _asm_custom_cstr_class_NSColor@PAGEOFF
	bl	_objc_getClass
	bl	"_objc_msgSend$separatorColor"
	str	x0, [sp, #16]

	ldr	x0, [sp, #16]
	bl	"_objc_msgSend$setFill"

	ldr	x0, [sp, #8]
	bl	"_objc_msgSend$fill"

	ASM_LOAD_RECT x8, _asm_rect_custom_button_inner
	bl	_asm_make_bezier_path_with_rect
	str	x0, [sp, #24]

	adrp	x0, _asm_custom_cstr_class_NSColor@PAGE
	add	x0, x0, _asm_custom_cstr_class_NSColor@PAGEOFF
	bl	_objc_getClass
	bl	"_objc_msgSend$controlBackgroundColor"
	str	x0, [sp, #32]

	ldr	x0, [sp, #32]
	bl	"_objc_msgSend$setFill"

	ldr	x0, [sp, #24]
	bl	"_objc_msgSend$fill"

	adrp	x8, _asm_custom_button_click_count@PAGE
	ldr	x9, [x8, _asm_custom_button_click_count@PAGEOFF]
	cbz	x9, Lcustom_button_border_idle

	adrp	x0, _asm_custom_cstr_class_NSColor@PAGE
	add	x0, x0, _asm_custom_cstr_class_NSColor@PAGEOFF
	bl	_objc_getClass
	bl	"_objc_msgSend$controlAccentColor"
	str	x0, [sp, #40]
	b	Lcustom_button_border_ready

Lcustom_button_border_idle:
	adrp	x0, _asm_custom_cstr_class_NSColor@PAGE
	add	x0, x0, _asm_custom_cstr_class_NSColor@PAGEOFF
	bl	_objc_getClass
	bl	"_objc_msgSend$separatorColor"
	str	x0, [sp, #40]

Lcustom_button_border_ready:
	ldr	x0, [sp, #40]
	bl	"_objc_msgSend$setStroke"

	ldr	x0, [sp, #24]
	ASM_LOAD_DOUBLE d0, _asm_size_custom_border_width_idle, x8
	bl	"_objc_msgSend$setLineWidth:"

	ldr	x0, [sp, #24]
	bl	"_objc_msgSend$stroke"

	ASM_LOAD_RECT x8, _asm_rect_custom_button_bar
	adrp	x9, _asm_custom_button_click_count@PAGE
	ldr	x10, [x9, _asm_custom_button_click_count@PAGEOFF]
	mov	x11, #12
	cmp	x10, #12
	b.le	Lcustom_button_count_ok
	mov	x10, #12

Lcustom_button_count_ok:
	lsl	x10, x10, #3
	add	x10, x10, #24
	mov	x11, #152
	cmp	x10, x11
	b.le	Lcustom_button_width_ok
	mov	x10, x11

Lcustom_button_width_ok:
	scvtf	d2, x10
	bl	_asm_make_bezier_path_with_rect
	str	x0, [sp, #48]

	adrp	x0, _asm_custom_cstr_class_NSColor@PAGE
	add	x0, x0, _asm_custom_cstr_class_NSColor@PAGEOFF
	bl	_objc_getClass
	bl	"_objc_msgSend$controlAccentColor"
	str	x0, [sp, #56]

	ldr	x0, [sp, #56]
	bl	"_objc_msgSend$setFill"

	ldr	x0, [sp, #48]
	bl	"_objc_msgSend$fill"

	ldp	x29, x30, [sp, #208]
	add	sp, sp, #224
	ret

; Draw the custom canvas.
;
; The visual design intentionally stays simple:
; - a neutral outer background
; - a slightly inset panel
; - a border that switches between focused and idle states
; - a progress-like bar whose width grows with the click count
; - a small chip that changes color based on the last event type
;
; That gives future agents a copyable pattern that is easy to adapt without
; forcing them to decode a large amount of vector math.
.globl _asm_custom_view_draw_rect
.p2align 2
_asm_custom_view_draw_rect:
	sub	sp, sp, #256
	stp	x29, x30, [sp, #240]
	add	x29, sp, #240

	str	x0, [sp, #8]                    ; self
	str	d0, [sp, #16]
	str	d1, [sp, #24]
	str	d2, [sp, #32]
	str	d3, [sp, #40]

	; Outer background: a clean surface that matches the window chrome.
	ASM_LOAD_RECT x8, _asm_rect_custom_canvas_outer
	bl	_asm_make_bezier_path_with_rect
	str	x0, [sp, #48]

	adrp	x0, _asm_custom_cstr_class_NSColor@PAGE
	add	x0, x0, _asm_custom_cstr_class_NSColor@PAGEOFF
	bl	_objc_getClass
	bl	"_objc_msgSend$windowBackgroundColor"
	str	x0, [sp, #56]

	ldr	x0, [sp, #56]
	bl	"_objc_msgSend$setFill"

	ldr	x0, [sp, #48]
	bl	"_objc_msgSend$fill"

	; Inner panel: this is the main drawing surface the user interacts with.
	ASM_LOAD_RECT x8, _asm_rect_custom_canvas_panel
	bl	_asm_make_bezier_path_with_rect
	str	x0, [sp, #64]

	adrp	x0, _asm_custom_cstr_class_NSColor@PAGE
	add	x0, x0, _asm_custom_cstr_class_NSColor@PAGEOFF
	bl	_objc_getClass
	bl	"_objc_msgSend$controlBackgroundColor"
	str	x0, [sp, #72]

	ldr	x0, [sp, #72]
	bl	"_objc_msgSend$setFill"

	ldr	x0, [sp, #64]
	bl	"_objc_msgSend$fill"

	; Border color depends on whether the view currently owns first responder.
	adrp	x8, _asm_custom_view_focus_flag@PAGE
	ldr	x9, [x8, _asm_custom_view_focus_flag@PAGEOFF]
	cbz	x9, Lcustom_border_idle

	adrp	x0, _asm_custom_cstr_class_NSColor@PAGE
	add	x0, x0, _asm_custom_cstr_class_NSColor@PAGEOFF
	bl	_objc_getClass
	bl	"_objc_msgSend$controlAccentColor"
	str	x0, [sp, #80]
	b	Lcustom_border_color_done

Lcustom_border_idle:
	adrp	x0, _asm_custom_cstr_class_NSColor@PAGE
	add	x0, x0, _asm_custom_cstr_class_NSColor@PAGEOFF
	bl	_objc_getClass
	bl	"_objc_msgSend$separatorColor"
	str	x0, [sp, #80]

Lcustom_border_color_done:
	ldr	x0, [sp, #80]
	bl	"_objc_msgSend$setStroke"

	ldr	x0, [sp, #64]
	adrp	x8, _asm_custom_view_focus_flag@PAGE
	ldr	x9, [x8, _asm_custom_view_focus_flag@PAGEOFF]
	cbz	x9, Lcustom_border_width_idle
	ASM_LOAD_DOUBLE d0, _asm_size_custom_border_width_focused, x8
	b	Lcustom_border_width_apply

Lcustom_border_width_idle:
	ASM_LOAD_DOUBLE d0, _asm_size_custom_border_width_idle, x8

Lcustom_border_width_apply:
	bl	"_objc_msgSend$setLineWidth:"
	ldr	x0, [sp, #64]
	bl	"_objc_msgSend$stroke"

	; Status bar width grows with every click or keyboard press.
	ASM_LOAD_RECT x8, _asm_rect_custom_canvas_bar
	adrp	x9, _asm_custom_view_click_count@PAGE
	ldr	x10, [x9, _asm_custom_view_click_count@PAGEOFF]
	mov	x11, #16
	cmp	x10, #16
	b.le	Lcustom_bar_count_ok
	mov	x10, #16

Lcustom_bar_count_ok:
	lsl	x10, x10, #4
	add	x10, x10, #40
	mov	x11, #320
	cmp	x10, x11
	b.le	Lcustom_bar_width_ok
	mov	x10, x11

Lcustom_bar_width_ok:
	scvtf	d2, x10
	bl	_asm_make_bezier_path_with_rect
	str	x0, [sp, #88]

	adrp	x8, _asm_custom_view_last_event_kind@PAGE
	ldr	x9, [x8, _asm_custom_view_last_event_kind@PAGEOFF]
	cmp	x9, #1
	b.eq	Lcustom_bar_mouse
	cmp	x9, #2
	b.eq	Lcustom_bar_key
	cmp	x9, #3
	b.eq	Lcustom_bar_reset
	b	Lcustom_bar_default

Lcustom_bar_mouse:
	adrp	x0, _asm_custom_cstr_class_NSColor@PAGE
	add	x0, x0, _asm_custom_cstr_class_NSColor@PAGEOFF
	bl	_objc_getClass
	bl	"_objc_msgSend$systemBlueColor"
	str	x0, [sp, #96]
	b	Lcustom_bar_color_done

Lcustom_bar_key:
	adrp	x0, _asm_custom_cstr_class_NSColor@PAGE
	add	x0, x0, _asm_custom_cstr_class_NSColor@PAGEOFF
	bl	_objc_getClass
	bl	"_objc_msgSend$systemGreenColor"
	str	x0, [sp, #96]
	b	Lcustom_bar_color_done

Lcustom_bar_reset:
	adrp	x0, _asm_custom_cstr_class_NSColor@PAGE
	add	x0, x0, _asm_custom_cstr_class_NSColor@PAGEOFF
	bl	_objc_getClass
	bl	"_objc_msgSend$systemRedColor"
	str	x0, [sp, #96]
	b	Lcustom_bar_color_done

Lcustom_bar_default:
	adrp	x0, _asm_custom_cstr_class_NSColor@PAGE
	add	x0, x0, _asm_custom_cstr_class_NSColor@PAGEOFF
	bl	_objc_getClass
	bl	"_objc_msgSend$controlAccentColor"
	str	x0, [sp, #96]

Lcustom_bar_color_done:
	ldr	x0, [sp, #96]
	bl	"_objc_msgSend$setFill"
	ldr	x0, [sp, #88]
	bl	"_objc_msgSend$fill"

	; The chip in the upper-right corner gives a quick visual summary of the
	; last event without needing text drawing code.
	ASM_LOAD_RECT x8, _asm_rect_custom_canvas_chip
	bl	_asm_make_bezier_path_with_oval
	str	x0, [sp, #104]

	ldr	x0, [sp, #96]
	bl	"_objc_msgSend$setFill"
	ldr	x0, [sp, #104]
	bl	"_objc_msgSend$fill"

	ldp	x29, x30, [sp, #240]
	add	sp, sp, #256
	ret

; Build the section that future agents can drop into the existing shell.
; The builder uses the same pattern as the other panes:
; 1. create a title label
; 2. create a one-line explanation label
; 3. create the custom canvas view
; 4. try to focus the canvas so keyboard handling works immediately
.globl _asm_build_custom_view_section
.p2align 2
_asm_build_custom_view_section:
	sub	sp, sp, #288
	stp	x29, x30, [sp, #272]
	add	x29, sp, #272

	str	x0, [sp, #8]                    ; self
	str	x1, [sp, #16]                   ; sectionView

	bl	_asm_register_custom_view_class
	bl	_asm_register_custom_button_class
	bl	_asm_register_custom_replacement_methods

	; Heading text: this is the label future agents will see first.
	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_custom_title
	adrp	x2, _asm_custom_cstr_custom_title@PAGE
	add	x2, x2, _asm_custom_cstr_custom_title@PAGEOFF
	bl	_asm_custom_make_label
	str	x0, [sp, #24]

	adrp	x0, _asm_custom_cstr_class_NSFont@PAGE
	add	x0, x0, _asm_custom_cstr_class_NSFont@PAGEOFF
	bl	_objc_getClass
	ASM_LOAD_DOUBLE d0, _asm_size_custom_title_font, x8
	bl	"_objc_msgSend$boldSystemFontOfSize:"
	str	x0, [sp, #32]

	ldr	x0, [sp, #24]
	ldr	x2, [sp, #32]
	bl	"_objc_msgSend$setFont:"

	adrp	x0, _asm_custom_cstr_class_NSColor@PAGE
	add	x0, x0, _asm_custom_cstr_class_NSColor@PAGEOFF
	bl	_objc_getClass
	bl	"_objc_msgSend$labelColor"
	str	x0, [sp, #40]

	ldr	x0, [sp, #24]
	ldr	x2, [sp, #40]
	bl	"_objc_msgSend$setTextColor:"

	ldr	x0, [sp, #16]
	ldr	x2, [sp, #24]
	bl	"_objc_msgSend$addSubview:"

	; Short explanation: this is the copyable part of the example.
	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_custom_note
	adrp	x2, _asm_custom_cstr_custom_note@PAGE
	add	x2, x2, _asm_custom_cstr_custom_note@PAGEOFF
	bl	_asm_custom_make_label
	str	x0, [sp, #48]

	adrp	x0, _asm_custom_cstr_class_NSFont@PAGE
	add	x0, x0, _asm_custom_cstr_class_NSFont@PAGEOFF
	bl	_objc_getClass
	ASM_LOAD_DOUBLE d0, _asm_size_custom_note_font, x8
	bl	"_objc_msgSend$systemFontOfSize:"
	str	x0, [sp, #56]

	ldr	x0, [sp, #48]
	ldr	x2, [sp, #56]
	bl	"_objc_msgSend$setFont:"

	adrp	x0, _asm_custom_cstr_class_NSColor@PAGE
	add	x0, x0, _asm_custom_cstr_class_NSColor@PAGEOFF
	bl	_objc_getClass
	bl	"_objc_msgSend$secondaryLabelColor"
	str	x0, [sp, #64]

	ldr	x0, [sp, #48]
	ldr	x2, [sp, #64]
	bl	"_objc_msgSend$setTextColor:"

	ldr	x0, [sp, #16]
	ldr	x2, [sp, #48]
	bl	"_objc_msgSend$addSubview:"

	; Comparison row headings make the replacement intent explicit.
	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_custom_native_heading
	adrp	x2, _asm_custom_cstr_native_heading@PAGE
	add	x2, x2, _asm_custom_cstr_native_heading@PAGEOFF
	bl	_asm_custom_make_label
	str	x0, [sp, #72]

	ldr	x0, [sp, #72]
	ldr	x2, [sp, #56]
	bl	"_objc_msgSend$setFont:"

	ldr	x0, [sp, #72]
	ldr	x2, [sp, #64]
	bl	"_objc_msgSend$setTextColor:"

	ldr	x0, [sp, #16]
	ldr	x2, [sp, #72]
	bl	"_objc_msgSend$addSubview:"

	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_custom_replacement_heading
	adrp	x2, _asm_custom_cstr_custom_heading@PAGE
	add	x2, x2, _asm_custom_cstr_custom_heading@PAGEOFF
	bl	_asm_custom_make_label
	str	x0, [sp, #80]

	ldr	x0, [sp, #80]
	ldr	x2, [sp, #56]
	bl	"_objc_msgSend$setFont:"

	ldr	x0, [sp, #80]
	ldr	x2, [sp, #64]
	bl	"_objc_msgSend$setTextColor:"

	ldr	x0, [sp, #16]
	ldr	x2, [sp, #80]
	bl	"_objc_msgSend$addSubview:"

	; The left button is the normal Cocoa control path: NSButton plus a
	; DemoController target/action selector.
	adrp	x0, _asm_custom_cstr_sel_nativeReplacementPressed@PAGE
	add	x0, x0, _asm_custom_cstr_sel_nativeReplacementPressed@PAGEOFF
	bl	_sel_registerName
	str	x0, [sp, #128]

	adrp	x0, _asm_custom_cstr_native_button@PAGE
	add	x0, x0, _asm_custom_cstr_native_button@PAGEOFF
	bl	_asm_custom_make_nsstring_from_utf8
	mov	x2, x0
	ldr	x3, [sp, #128]
	ASM_LOAD_RECT x8, _asm_rect_custom_native_button
	ldr	x0, [sp, #8]
	bl	_asm_make_button
	str	x0, [sp, #88]

	ldr	x0, [sp, #16]
	ldr	x2, [sp, #88]
	bl	"_objc_msgSend$addSubview:"

	; The right button is the custom replacement: a runtime NSView subclass that
	; draws its own chrome and handles clicks directly in mouseDown:.
	ASM_LOAD_RECT x8, _asm_rect_custom_replacement_button_frame
	bl	_asm_make_custom_button_view
	str	x0, [sp, #96]

	ldr	x0, [sp, #16]
	ldr	x2, [sp, #96]
	bl	"_objc_msgSend$addSubview:"

	; Shared status line for the comparison row.
	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_custom_replacement_status
	adrp	x2, _asm_custom_cstr_comparison_status_idle@PAGE
	add	x2, x2, _asm_custom_cstr_comparison_status_idle@PAGEOFF
	bl	_asm_custom_make_label
	str	x0, [sp, #104]

	adrp	x8, _asm_custom_replacement_status_label_slot@PAGE
	str	x0, [x8, _asm_custom_replacement_status_label_slot@PAGEOFF]

	ldr	x0, [sp, #104]
	ldr	x2, [sp, #56]
	bl	"_objc_msgSend$setFont:"

	ldr	x0, [sp, #104]
	ldr	x2, [sp, #64]
	bl	"_objc_msgSend$setTextColor:"

	ldr	x0, [sp, #16]
	ldr	x2, [sp, #104]
	bl	"_objc_msgSend$addSubview:"

	; The custom canvas is the actual demo surface.
	ASM_LOAD_RECT x8, _asm_rect_custom_canvas_frame
	bl	_asm_make_custom_view
	str	x0, [sp, #112]

	ldr	x0, [sp, #16]
	ldr	x2, [sp, #112]
	bl	"_objc_msgSend$addSubview:"

	; Ask the window to focus the canvas so it can start receiving key events
	; without requiring the user to click twice.
	ldr	x0, [sp, #16]
	bl	"_objc_msgSend$window"
	str	x0, [sp, #120]
	cbz	x0, Lcustom_section_done

	ldr	x0, [sp, #120]
	ldr	x2, [sp, #112]
	bl	"_objc_msgSend$makeFirstResponder:"

Lcustom_section_done:
	ldp	x29, x30, [sp, #272]
	add	sp, sp, #288
	ret
