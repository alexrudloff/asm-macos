; Auto Layout, stack-view, and WebKit reference pane.
;
; This module demonstrates two modern Cocoa patterns that are much more useful
; than raw frame math alone:
; 1. pinning a child view to its container with layout anchors
; 2. embedding a `WKWebView` inside the same AppKit shell
;
; The left side uses a vertical `NSStackView` full of normal AppKit controls.
; The right side creates a `WKWebView` and loads inline HTML so the demo works
; offline. Both children are pinned with the same helper so future agents can
; copy one consistent Auto Layout pattern.

.section __TEXT,__cstring,cstring_literals
_asm_layout_cstr_class_NSStackView:
	.asciz "NSStackView"

_asm_layout_cstr_class_NSLayoutConstraint:
	.asciz "NSLayoutConstraint"

_asm_layout_cstr_class_WKWebView:
	.asciz "WKWebView"

_asm_layout_cstr_class_WKWebViewConfiguration:
	.asciz "WKWebViewConfiguration"

_asm_layout_cstr_title:
	.asciz "Auto Layout & Web View"

_asm_layout_cstr_note:
	.asciz "The left container pins an NSStackView with anchors. The right container pins a WKWebView and loads inline HTML."

_asm_layout_cstr_stack_heading:
	.asciz "Pinned Stack View"

_asm_layout_cstr_stack_note:
	.asciz "Arranged subviews stay aligned without manual child frames."

_asm_layout_cstr_web_heading:
	.asciz "Embedded WKWebView"

_asm_layout_cstr_search_placeholder:
	.asciz "Filter examples"

_asm_layout_cstr_button_title:
	.asciz "Primary Action"

_asm_layout_cstr_web_html:
	.asciz "<html><head><meta charset='utf-8'><style>body{font-family:-apple-system;padding:18px;background:#f6f7f9;color:#1f2937}.card{background:#ffffff;border:1px solid #d0d7de;border-radius:12px;padding:16px}code{background:#eef2f7;border:1px solid #d8dee8;border-radius:6px;padding:2px 6px}</style></head><body><div class='card'><h3>WKWebView</h3><p>This view is created from assembly and loaded with <code>loadHTMLString:baseURL:</code>.</p><ul><li>Framework: WebKit</li><li>Class: WKWebView</li><li>Layout: pinned to its container with anchors</li></ul></div></body></html>"

.section __TEXT,__const
.p2align 3
_asm_rect_layout_title:
	.double 280.0, 350.0, 280.0, 22.0

.p2align 3
_asm_rect_layout_note:
	.double 280.0, 318.0, 620.0, 30.0

.p2align 3
_asm_rect_layout_stack_heading:
	.double 280.0, 292.0, 260.0, 20.0

.p2align 3
_asm_rect_layout_web_heading:
	.double 580.0, 292.0, 340.0, 20.0

.p2align 3
_asm_rect_layout_stack_container:
	.double 280.0, 36.0, 260.0, 244.0

.p2align 3
_asm_rect_layout_web_container:
	.double 580.0, 36.0, 340.0, 244.0

.p2align 3
_asm_rect_layout_arranged_label:
	.double 0.0, 0.0, 220.0, 20.0

.p2align 3
_asm_rect_layout_arranged_field:
	.double 0.0, 0.0, 220.0, 28.0

.p2align 3
_asm_rect_layout_arranged_segment:
	.double 0.0, 0.0, 240.0, 28.0

.p2align 3
_asm_rect_layout_arranged_button:
	.double 0.0, 0.0, 140.0, 32.0

.p2align 3
_asm_rect_layout_child_placeholder:
	.double 0.0, 0.0, 100.0, 100.0

.p2align 3
_asm_size_layout_title_font:
	.double 18.0

.p2align 3
_asm_size_layout_note_font:
	.double 13.0

.p2align 3
_asm_size_layout_heading_font:
	.double 13.0

.p2align 3
_asm_value_layout_stack_spacing:
	.double 10.0

.p2align 3
_asm_value_layout_inset:
	.double 14.0

.p2align 3
_asm_value_layout_negative_inset:
	.double -14.0

.section __TEXT,__text,regular,pure_instructions

; Plain `NSView` container used as the frame-based parent for Auto Layout
; examples.
.globl _asm_make_layout_container_view
.p2align 2
_asm_make_layout_container_view:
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

; Build a vertical stack view that will be pinned to its container.
.globl _asm_make_layout_stack_view
.p2align 2
_asm_make_layout_stack_view:
	sub	sp, sp, #96
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80

	adrp	x0, _asm_layout_cstr_class_NSStackView@PAGE
	add	x0, x0, _asm_layout_cstr_class_NSStackView@PAGEOFF
	bl	_objc_getClass
	bl	_objc_alloc

	ASM_LOAD_RECT x8, _asm_rect_layout_child_placeholder
	bl	"_objc_msgSend$initWithFrame:"
	str	x0, [sp, #8]

	ldr	x0, [sp, #8]
	mov	w2, #0
	bl	"_objc_msgSend$setTranslatesAutoresizingMaskIntoConstraints:"

	ldr	x0, [sp, #8]
	mov	x2, #1                        ; vertical
	bl	"_objc_msgSend$setOrientation:"

	ldr	x0, [sp, #8]
	ASM_LOAD_DOUBLE d0, _asm_value_layout_stack_spacing, x8
	bl	"_objc_msgSend$setSpacing:"

	ldr	x0, [sp, #8]
	ldp	x29, x30, [sp, #80]
	add	sp, sp, #96
	b	_objc_autoreleaseReturnValue

; Build a `WKWebView` with a default configuration and load inline HTML so the
; example stays self-contained.
.globl _asm_make_layout_web_view
.p2align 2
_asm_make_layout_web_view:
	sub	sp, sp, #128
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112

	adrp	x0, _asm_layout_cstr_class_WKWebViewConfiguration@PAGE
	add	x0, x0, _asm_layout_cstr_class_WKWebViewConfiguration@PAGEOFF
	bl	_objc_getClass
	bl	_objc_alloc_init
	str	x0, [sp, #8]                    ; configuration

	adrp	x0, _asm_layout_cstr_class_WKWebView@PAGE
	add	x0, x0, _asm_layout_cstr_class_WKWebView@PAGEOFF
	bl	_objc_getClass
	bl	_objc_alloc

	ASM_LOAD_RECT x8, _asm_rect_layout_child_placeholder
	ldr	x2, [sp, #8]
	bl	"_objc_msgSend$initWithFrame:configuration:"
	str	x0, [sp, #16]

	ldr	x0, [sp, #16]
	mov	w2, #0
	bl	"_objc_msgSend$setTranslatesAutoresizingMaskIntoConstraints:"

	adrp	x0, _asm_layout_cstr_web_html@PAGE
	add	x0, x0, _asm_layout_cstr_web_html@PAGEOFF
	bl	_asm_make_nsstring_from_utf8
	str	x0, [sp, #24]

	ldr	x0, [sp, #16]
	ldr	x2, [sp, #24]
	mov	x3, #0
	bl	"_objc_msgSend$loadHTMLString:baseURL:"

	ldr	x0, [sp, #16]
	ldp	x29, x30, [sp, #112]
	add	sp, sp, #128
	b	_objc_autoreleaseReturnValue

; Pin a child to all four edges of its container with a shared inset.
; This is the core Auto Layout pattern in the pane.
.globl _asm_layout_pin_child_to_container
.p2align 2
_asm_layout_pin_child_to_container:
	sub	sp, sp, #224
	stp	x29, x30, [sp, #208]
	add	x29, sp, #208

	str	x0, [sp, #8]                    ; child
	str	x1, [sp, #16]                   ; container

	bl	_asm_make_mutable_array
	str	x0, [sp, #24]                   ; constraints

	ldr	x0, [sp, #8]
	bl	_objc_msgSend$leadingAnchor
	str	x0, [sp, #32]
	ldr	x0, [sp, #16]
	bl	_objc_msgSend$leadingAnchor
	str	x0, [sp, #40]
	ldr	x0, [sp, #32]
	ldr	x2, [sp, #40]
	ASM_LOAD_DOUBLE d0, _asm_value_layout_inset, x8
	bl	"_objc_msgSend$constraintEqualToAnchor:constant:"
	str	x0, [sp, #48]
	ldr	x0, [sp, #24]
	ldr	x2, [sp, #48]
	bl	"_objc_msgSend$addObject:"

	ldr	x0, [sp, #8]
	bl	_objc_msgSend$trailingAnchor
	str	x0, [sp, #56]
	ldr	x0, [sp, #16]
	bl	_objc_msgSend$trailingAnchor
	str	x0, [sp, #64]
	ldr	x0, [sp, #56]
	ldr	x2, [sp, #64]
	ASM_LOAD_DOUBLE d0, _asm_value_layout_negative_inset, x8
	bl	"_objc_msgSend$constraintEqualToAnchor:constant:"
	str	x0, [sp, #72]
	ldr	x0, [sp, #24]
	ldr	x2, [sp, #72]
	bl	"_objc_msgSend$addObject:"

	ldr	x0, [sp, #8]
	bl	_objc_msgSend$topAnchor
	str	x0, [sp, #80]
	ldr	x0, [sp, #16]
	bl	_objc_msgSend$topAnchor
	str	x0, [sp, #88]
	ldr	x0, [sp, #80]
	ldr	x2, [sp, #88]
	ASM_LOAD_DOUBLE d0, _asm_value_layout_inset, x8
	bl	"_objc_msgSend$constraintEqualToAnchor:constant:"
	str	x0, [sp, #96]
	ldr	x0, [sp, #24]
	ldr	x2, [sp, #96]
	bl	"_objc_msgSend$addObject:"

	ldr	x0, [sp, #8]
	bl	_objc_msgSend$bottomAnchor
	str	x0, [sp, #104]
	ldr	x0, [sp, #16]
	bl	_objc_msgSend$bottomAnchor
	str	x0, [sp, #112]
	ldr	x0, [sp, #104]
	ldr	x2, [sp, #112]
	ASM_LOAD_DOUBLE d0, _asm_value_layout_negative_inset, x8
	bl	"_objc_msgSend$constraintEqualToAnchor:constant:"
	str	x0, [sp, #120]
	ldr	x0, [sp, #24]
	ldr	x2, [sp, #120]
	bl	"_objc_msgSend$addObject:"

	adrp	x0, _asm_layout_cstr_class_NSLayoutConstraint@PAGE
	add	x0, x0, _asm_layout_cstr_class_NSLayoutConstraint@PAGEOFF
	bl	_objc_getClass
	ldr	x2, [sp, #24]
	bl	"_objc_msgSend$activateConstraints:"

	ldp	x29, x30, [sp, #208]
	add	sp, sp, #224
	ret

; Build the full pane:
; - title and note labels
; - a frame-based left container with a pinned stack view
; - a frame-based right container with a pinned WKWebView
;
; The section itself still follows the app's frame-based shell, while the two
; inner examples show the anchor-based layout pattern agents can copy.
.globl _asm_build_layout_web_section
.p2align 2
_asm_build_layout_web_section:
	sub	sp, sp, #320
	stp	x29, x30, [sp, #304]
	add	x29, sp, #304

	str	x0, [sp, #8]                    ; self
	str	x1, [sp, #16]                   ; sectionView

	adrp	x0, _asm_layout_cstr_title@PAGE
	add	x0, x0, _asm_layout_cstr_title@PAGEOFF
	bl	_asm_make_nsstring_from_utf8
	mov	x2, x0
	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_layout_title
	bl	_asm_make_label
	str	x0, [sp, #24]

	ASM_LOAD_CLASSREF x0, _asm_classref_NSFont, x8
	ASM_LOAD_DOUBLE d0, _asm_size_layout_title_font, x9
	bl	"_objc_msgSend$boldSystemFontOfSize:"
	str	x0, [sp, #32]
	ldr	x0, [sp, #24]
	ldr	x2, [sp, #32]
	bl	"_objc_msgSend$setFont:"
	ldr	x0, [sp, #16]
	ldr	x2, [sp, #24]
	bl	"_objc_msgSend$addSubview:"

	adrp	x0, _asm_layout_cstr_note@PAGE
	add	x0, x0, _asm_layout_cstr_note@PAGEOFF
	bl	_asm_make_nsstring_from_utf8
	mov	x2, x0
	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_layout_note
	bl	_asm_make_label
	str	x0, [sp, #40]

	ASM_LOAD_CLASSREF x0, _asm_classref_NSFont, x8
	ASM_LOAD_DOUBLE d0, _asm_size_layout_note_font, x9
	bl	"_objc_msgSend$systemFontOfSize:"
	str	x0, [sp, #48]
	ldr	x0, [sp, #40]
	ldr	x2, [sp, #48]
	bl	"_objc_msgSend$setFont:"
	ldr	x0, [sp, #16]
	ldr	x2, [sp, #40]
	bl	"_objc_msgSend$addSubview:"

	adrp	x0, _asm_layout_cstr_stack_heading@PAGE
	add	x0, x0, _asm_layout_cstr_stack_heading@PAGEOFF
	bl	_asm_make_nsstring_from_utf8
	mov	x2, x0
	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_layout_stack_heading
	bl	_asm_make_label
	str	x0, [sp, #56]

	ASM_LOAD_CLASSREF x0, _asm_classref_NSFont, x8
	ASM_LOAD_DOUBLE d0, _asm_size_layout_heading_font, x9
	bl	"_objc_msgSend$boldSystemFontOfSize:"
	str	x0, [sp, #64]
	ldr	x0, [sp, #56]
	ldr	x2, [sp, #64]
	bl	"_objc_msgSend$setFont:"
	ldr	x0, [sp, #16]
	ldr	x2, [sp, #56]
	bl	"_objc_msgSend$addSubview:"

	adrp	x0, _asm_layout_cstr_web_heading@PAGE
	add	x0, x0, _asm_layout_cstr_web_heading@PAGEOFF
	bl	_asm_make_nsstring_from_utf8
	mov	x2, x0
	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_layout_web_heading
	bl	_asm_make_label
	str	x0, [sp, #72]

	ASM_LOAD_CLASSREF x0, _asm_classref_NSFont, x8
	ASM_LOAD_DOUBLE d0, _asm_size_layout_heading_font, x9
	bl	"_objc_msgSend$boldSystemFontOfSize:"
	str	x0, [sp, #80]
	ldr	x0, [sp, #72]
	ldr	x2, [sp, #80]
	bl	"_objc_msgSend$setFont:"
	ldr	x0, [sp, #16]
	ldr	x2, [sp, #72]
	bl	"_objc_msgSend$addSubview:"

	ASM_LOAD_RECT x8, _asm_rect_layout_stack_container
	bl	_asm_make_layout_container_view
	str	x0, [sp, #88]
	ldr	x0, [sp, #16]
	ldr	x2, [sp, #88]
	bl	"_objc_msgSend$addSubview:"

	bl	_asm_make_layout_stack_view
	str	x0, [sp, #96]
	ldr	x0, [sp, #88]
	ldr	x2, [sp, #96]
	bl	"_objc_msgSend$addSubview:"
	ldr	x0, [sp, #96]
	ldr	x1, [sp, #88]
	bl	_asm_layout_pin_child_to_container

	adrp	x0, _asm_layout_cstr_stack_heading@PAGE
	add	x0, x0, _asm_layout_cstr_stack_heading@PAGEOFF
	bl	_asm_make_nsstring_from_utf8
	mov	x2, x0
	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_layout_arranged_label
	bl	_asm_make_label
	str	x0, [sp, #104]
	ASM_LOAD_CLASSREF x0, _asm_classref_NSFont, x8
	ASM_LOAD_DOUBLE d0, _asm_size_layout_heading_font, x9
	bl	"_objc_msgSend$boldSystemFontOfSize:"
	str	x0, [sp, #112]
	ldr	x0, [sp, #104]
	ldr	x2, [sp, #112]
	bl	"_objc_msgSend$setFont:"
	ldr	x0, [sp, #96]
	ldr	x2, [sp, #104]
	bl	"_objc_msgSend$addArrangedSubview:"

	adrp	x0, _asm_layout_cstr_stack_note@PAGE
	add	x0, x0, _asm_layout_cstr_stack_note@PAGEOFF
	bl	_asm_make_nsstring_from_utf8
	mov	x2, x0
	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_layout_arranged_label
	bl	_asm_make_label
	str	x0, [sp, #120]
	ldr	x0, [sp, #96]
	ldr	x2, [sp, #120]
	bl	"_objc_msgSend$addArrangedSubview:"

	adrp	x0, _asm_layout_cstr_search_placeholder@PAGE
	add	x0, x0, _asm_layout_cstr_search_placeholder@PAGEOFF
	bl	_asm_make_nsstring_from_utf8
	mov	x2, x0
	ASM_LOAD_RECT x8, _asm_rect_layout_arranged_field
	bl	_asm_make_search_field
	str	x0, [sp, #128]
	ldr	x0, [sp, #96]
	ldr	x2, [sp, #128]
	bl	"_objc_msgSend$addArrangedSubview:"

	ASM_LOAD_RECT x8, _asm_rect_layout_arranged_segment
	bl	_asm_make_segmented_control
	str	x0, [sp, #136]
	ldr	x0, [sp, #96]
	ldr	x2, [sp, #136]
	bl	"_objc_msgSend$addArrangedSubview:"

	adrp	x0, _asm_layout_cstr_button_title@PAGE
	add	x0, x0, _asm_layout_cstr_button_title@PAGEOFF
	bl	_asm_make_nsstring_from_utf8
	mov	x2, x0
	mov	x3, #0
	mov	x0, #0
	ASM_LOAD_RECT x8, _asm_rect_layout_arranged_button
	bl	_asm_make_button
	str	x0, [sp, #144]
	ldr	x0, [sp, #96]
	ldr	x2, [sp, #144]
	bl	"_objc_msgSend$addArrangedSubview:"

	ASM_LOAD_RECT x8, _asm_rect_layout_web_container
	bl	_asm_make_layout_container_view
	str	x0, [sp, #152]
	ldr	x0, [sp, #16]
	ldr	x2, [sp, #152]
	bl	"_objc_msgSend$addSubview:"

	bl	_asm_make_layout_web_view
	str	x0, [sp, #160]
	ldr	x0, [sp, #152]
	ldr	x2, [sp, #160]
	bl	"_objc_msgSend$addSubview:"
	ldr	x0, [sp, #160]
	ldr	x1, [sp, #152]
	bl	_asm_layout_pin_child_to_container

	ldp	x29, x30, [sp, #304]
	add	sp, sp, #320
	ret
