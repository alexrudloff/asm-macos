; Validation-oriented payload export reference pane.
;
; A full `NSDraggingSession` source is more involved than the current
; reference app needs in one turn, so this pane focuses on the piece agents
; usually need first: building transferable payloads behind validated input.
;
; The key patterns here are:
; 1. attaching `NSNumberFormatter` to an editable text field
; 2. reading the validated string back out through AppKit
; 3. exporting that payload to the general pasteboard, which is the same text
;    object graph a simple drag source would typically vend

.section __TEXT,__cstring,cstring_literals
_asm_drag_cstr_class_NSNumberFormatter:
	.asciz "NSNumberFormatter"

_asm_drag_cstr_class_NSPasteboard:
	.asciz "NSPasteboard"

_asm_drag_cstr_sel_exportValidatedPayload:
	.asciz "exportValidatedPayload:"

_asm_drag_cstr_sel_generalPasteboard:
	.asciz "generalPasteboard"

_asm_drag_cstr_sel_clearContents:
	.asciz "clearContents"

_asm_drag_cstr_sel_setString_forType:
	.asciz "setString:forType:"

_asm_drag_cstr_type_action:
	.asciz "v@:@"

_asm_drag_cstr_type_plain_text:
	.asciz "public.utf8-plain-text"

_asm_drag_cstr_title:
	.asciz "Drag & Validation"

_asm_drag_cstr_note:
	.asciz "Formatter-driven fields help shape transferable text before it reaches pasteboard or drag payload code."

_asm_drag_cstr_field_label:
	.asciz "Validated Numeric Payload"

_asm_drag_cstr_field_seed:
	.asciz "42.0"

_asm_drag_cstr_field_note:
	.asciz "This text field uses NSNumberFormatter. Export writes the field string to the pasteboard using the same plain-text type a lightweight drag source would publish."

_asm_drag_cstr_button:
	.asciz "Export Payload"

_asm_drag_cstr_status_idle:
	.asciz "Ready: edit the numeric field, then export the validated payload."

_asm_drag_cstr_status_empty:
	.asciz "Enter a numeric payload before exporting."

_asm_drag_cstr_status_done:
	.asciz "Exported the validated payload to the general pasteboard."

.section __TEXT,__const
.p2align 3
_asm_rect_drag_title:
	.double 280.0, 350.0, 220.0, 22.0

.p2align 3
_asm_rect_drag_note:
	.double 280.0, 320.0, 620.0, 30.0

.p2align 3
_asm_rect_drag_field_label:
	.double 280.0, 274.0, 220.0, 20.0

.p2align 3
_asm_rect_drag_field:
	.double 280.0, 236.0, 240.0, 28.0

.p2align 3
_asm_rect_drag_button:
	.double 540.0, 230.0, 150.0, 36.0

.p2align 3
_asm_rect_drag_field_note:
	.double 280.0, 184.0, 620.0, 34.0

.p2align 3
_asm_rect_drag_status:
	.double 280.0, 144.0, 620.0, 22.0

.p2align 3
_asm_size_drag_title_font:
	.double 18.0

.p2align 3
_asm_size_drag_note_font:
	.double 13.0

.section __DATA,__data
.p2align 3
.globl _asm_drag_validation_field_slot
_asm_drag_validation_field_slot:
	.quad 0

.p2align 3
.globl _asm_drag_validation_status_slot
_asm_drag_validation_status_slot:
	.quad 0

.section __TEXT,__text,regular,pure_instructions

.globl _asm_register_drag_validation_methods
.p2align 2
_asm_register_drag_validation_methods:
	sub	sp, sp, #80
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64

	ASM_LOAD_CLASSREF x0, _asm_classref_DemoController, x8
	str	x0, [sp, #8]

	adrp	x0, _asm_drag_cstr_sel_exportValidatedPayload@PAGE
	add	x0, x0, _asm_drag_cstr_sel_exportValidatedPayload@PAGEOFF
	bl	_sel_registerName
	str	x0, [sp, #16]

	ldr	x0, [sp, #8]
	ldr	x1, [sp, #16]
	adrp	x2, _asm_drag_export_payload_imp@PAGE
	add	x2, x2, _asm_drag_export_payload_imp@PAGEOFF
	adrp	x3, _asm_drag_cstr_type_action@PAGE
	add	x3, x3, _asm_drag_cstr_type_action@PAGEOFF
	bl	_class_addMethod

	ldp	x29, x30, [sp, #64]
	add	sp, sp, #80
	ret

.globl _asm_drag_set_status_utf8
.p2align 2
_asm_drag_set_status_utf8:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48

	str	x0, [sp, #8]
	adrp	x8, _asm_drag_validation_status_slot@PAGE
	ldr	x9, [x8, _asm_drag_validation_status_slot@PAGEOFF]
	cbz	x9, Ldrag_status_done

	ldr	x0, [sp, #8]
	bl	_asm_make_nsstring_from_utf8
	str	x0, [sp, #16]
	adrp	x8, _asm_drag_validation_status_slot@PAGE
	ldr	x0, [x8, _asm_drag_validation_status_slot@PAGEOFF]
	ldr	x2, [sp, #16]
	bl	"_objc_msgSend$setStringValue:"

Ldrag_status_done:
	ldp	x29, x30, [sp, #48]
	add	sp, sp, #64
	ret

; Attach a formatter directly to a standard editable text field.
.globl _asm_make_drag_validation_field
.p2align 2
_asm_make_drag_validation_field:
	sub	sp, sp, #144
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128

	str	x2, [sp, #8]                    ; initial string
	str	d0, [sp, #16]
	str	d1, [sp, #24]
	str	d2, [sp, #32]
	str	d3, [sp, #40]

	ldr	x2, [sp, #8]
	ldr	d0, [sp, #16]
	ldr	d1, [sp, #24]
	ldr	d2, [sp, #32]
	ldr	d3, [sp, #40]
	bl	_asm_make_clipboard_text_field
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #48]

	adrp	x0, _asm_drag_cstr_class_NSNumberFormatter@PAGE
	add	x0, x0, _asm_drag_cstr_class_NSNumberFormatter@PAGEOFF
	bl	_objc_getClass
	bl	_objc_alloc_init
	str	x0, [sp, #56]

	ldr	x0, [sp, #56]
	mov	w2, #1
	bl	"_objc_msgSend$setAllowsFloats:"

	ldr	x0, [sp, #48]
	ldr	x2, [sp, #56]
	bl	"_objc_msgSend$setFormatter:"

	ldr	x0, [sp, #48]
	ldp	x29, x30, [sp, #128]
	add	sp, sp, #144
	b	_objc_autoreleaseReturnValue

.globl _asm_drag_export_payload_imp
.p2align 2
_asm_drag_export_payload_imp:
	sub	sp, sp, #160
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144

	adrp	x8, _asm_drag_validation_field_slot@PAGE
	ldr	x0, [x8, _asm_drag_validation_field_slot@PAGEOFF]
	cbz	x0, Ldrag_export_done
	bl	_objc_msgSend$stringValue
	str	x0, [sp, #8]
	cbz	x0, Ldrag_export_empty

	ldr	x0, [sp, #8]
	bl	_objc_msgSend$length
	cbz	x0, Ldrag_export_empty

	adrp	x0, _asm_drag_cstr_class_NSPasteboard@PAGE
	add	x0, x0, _asm_drag_cstr_class_NSPasteboard@PAGEOFF
	bl	_objc_getClass
	bl	"_objc_msgSend$generalPasteboard"
	str	x0, [sp, #16]

	ldr	x0, [sp, #16]
	bl	"_objc_msgSend$clearContents"

	adrp	x0, _asm_drag_cstr_type_plain_text@PAGE
	add	x0, x0, _asm_drag_cstr_type_plain_text@PAGEOFF
	bl	_asm_make_nsstring_from_utf8
	str	x0, [sp, #24]

	ldr	x0, [sp, #16]
	ldr	x2, [sp, #8]
	ldr	x3, [sp, #24]
	bl	"_objc_msgSend$setString:forType:"

	adrp	x0, _asm_drag_cstr_status_done@PAGE
	add	x0, x0, _asm_drag_cstr_status_done@PAGEOFF
	bl	_asm_drag_set_status_utf8
	b	Ldrag_export_done

Ldrag_export_empty:
	adrp	x0, _asm_drag_cstr_status_empty@PAGE
	add	x0, x0, _asm_drag_cstr_status_empty@PAGEOFF
	bl	_asm_drag_set_status_utf8

Ldrag_export_done:
	ldp	x29, x30, [sp, #144]
	add	sp, sp, #160
	ret

.globl _asm_build_drag_validation_section
.p2align 2
_asm_build_drag_validation_section:
	sub	sp, sp, #160
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144

	str	x0, [sp, #8]                    ; self
	str	x1, [sp, #16]                   ; sectionView

	bl	_asm_register_drag_validation_methods

	adrp	x0, _asm_drag_cstr_title@PAGE
	add	x0, x0, _asm_drag_cstr_title@PAGEOFF
	bl	_asm_make_nsstring_from_utf8
	mov	x2, x0
	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_drag_title
	bl	_asm_make_label
	str	x0, [sp, #24]
	ASM_LOAD_CLASSREF x0, _asm_classref_NSFont, x8
	ASM_LOAD_DOUBLE d0, _asm_size_drag_title_font, x9
	bl	"_objc_msgSend$boldSystemFontOfSize:"
	str	x0, [sp, #32]
	ldr	x0, [sp, #24]
	ldr	x2, [sp, #32]
	bl	"_objc_msgSend$setFont:"
	ldr	x0, [sp, #16]
	ldr	x2, [sp, #24]
	bl	"_objc_msgSend$addSubview:"

	adrp	x0, _asm_drag_cstr_note@PAGE
	add	x0, x0, _asm_drag_cstr_note@PAGEOFF
	bl	_asm_make_nsstring_from_utf8
	mov	x2, x0
	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_drag_note
	bl	_asm_make_label
	str	x0, [sp, #40]
	ASM_LOAD_CLASSREF x0, _asm_classref_NSFont, x8
	ASM_LOAD_DOUBLE d0, _asm_size_drag_note_font, x9
	bl	"_objc_msgSend$systemFontOfSize:"
	str	x0, [sp, #48]
	ldr	x0, [sp, #40]
	ldr	x2, [sp, #48]
	bl	"_objc_msgSend$setFont:"
	ldr	x0, [sp, #16]
	ldr	x2, [sp, #40]
	bl	"_objc_msgSend$addSubview:"

	adrp	x0, _asm_drag_cstr_field_label@PAGE
	add	x0, x0, _asm_drag_cstr_field_label@PAGEOFF
	bl	_asm_make_nsstring_from_utf8
	mov	x2, x0
	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_drag_field_label
	bl	_asm_make_label
	str	x0, [sp, #56]
	ldr	x0, [sp, #56]
	ldr	x2, [sp, #48]
	bl	"_objc_msgSend$setFont:"
	ldr	x0, [sp, #16]
	ldr	x2, [sp, #56]
	bl	"_objc_msgSend$addSubview:"

	adrp	x0, _asm_drag_cstr_field_seed@PAGE
	add	x0, x0, _asm_drag_cstr_field_seed@PAGEOFF
	bl	_asm_make_nsstring_from_utf8
	mov	x2, x0
	ASM_LOAD_RECT x8, _asm_rect_drag_field
	bl	_asm_make_drag_validation_field
	str	x0, [sp, #64]
	adrp	x8, _asm_drag_validation_field_slot@PAGE
	str	x0, [x8, _asm_drag_validation_field_slot@PAGEOFF]
	ldr	x0, [sp, #16]
	ldr	x2, [sp, #64]
	bl	"_objc_msgSend$addSubview:"

	adrp	x0, _asm_drag_cstr_sel_exportValidatedPayload@PAGE
	add	x0, x0, _asm_drag_cstr_sel_exportValidatedPayload@PAGEOFF
	bl	_sel_registerName
	str	x0, [sp, #72]

	adrp	x0, _asm_drag_cstr_button@PAGE
	add	x0, x0, _asm_drag_cstr_button@PAGEOFF
	bl	_asm_make_nsstring_from_utf8
	mov	x2, x0
	ldr	x3, [sp, #72]
	ASM_LOAD_RECT x8, _asm_rect_drag_button
	ldr	x0, [sp, #8]
	bl	_asm_make_button
	str	x0, [sp, #80]
	ldr	x0, [sp, #16]
	ldr	x2, [sp, #80]
	bl	"_objc_msgSend$addSubview:"

	adrp	x0, _asm_drag_cstr_field_note@PAGE
	add	x0, x0, _asm_drag_cstr_field_note@PAGEOFF
	bl	_asm_make_nsstring_from_utf8
	mov	x2, x0
	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_drag_field_note
	bl	_asm_make_label
	str	x0, [sp, #88]
	ldr	x0, [sp, #88]
	ldr	x2, [sp, #48]
	bl	"_objc_msgSend$setFont:"
	ldr	x0, [sp, #16]
	ldr	x2, [sp, #88]
	bl	"_objc_msgSend$addSubview:"

	adrp	x0, _asm_drag_cstr_status_idle@PAGE
	add	x0, x0, _asm_drag_cstr_status_idle@PAGEOFF
	bl	_asm_make_nsstring_from_utf8
	mov	x2, x0
	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_drag_status
	bl	_asm_make_label
	str	x0, [sp, #96]
	adrp	x8, _asm_drag_validation_status_slot@PAGE
	str	x0, [x8, _asm_drag_validation_status_slot@PAGEOFF]
	ldr	x0, [sp, #96]
	ldr	x2, [sp, #48]
	bl	"_objc_msgSend$setFont:"
	ldr	x0, [sp, #16]
	ldr	x2, [sp, #96]
	bl	"_objc_msgSend$addSubview:"

	ldp	x29, x30, [sp, #144]
	add	sp, sp, #160
	ret
