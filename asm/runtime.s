; Shared runtime state and tiny helper entry points.
;
; This file is intentionally small: it holds the handful of global object slots
; that need app-lifetime storage, plus branch-friendly wrappers around common
; Objective-C runtime calls.
.section __DATA,__data
.p2align 3
.globl _asm_shared_application_slot
_asm_shared_application_slot:
	.quad 0

.p2align 3
.globl _asm_sidebar_button_slot_1
_asm_sidebar_button_slot_1:
	.quad 0

.p2align 3
.globl _asm_sidebar_button_slot_2
_asm_sidebar_button_slot_2:
	.quad 0

.p2align 3
.globl _asm_sidebar_button_slot_3
_asm_sidebar_button_slot_3:
	.quad 0

.p2align 3
.globl _asm_sidebar_button_slot_4
_asm_sidebar_button_slot_4:
	.quad 0

.p2align 3
.globl _asm_sidebar_button_slot_5
_asm_sidebar_button_slot_5:
	.quad 0

.p2align 3
.globl _asm_sidebar_button_slot_6
_asm_sidebar_button_slot_6:
	.quad 0

.p2align 3
.globl _asm_sidebar_button_slot_7
_asm_sidebar_button_slot_7:
	.quad 0

.p2align 3
.globl _asm_sidebar_button_slot_8
_asm_sidebar_button_slot_8:
	.quad 0

.p2align 3
.globl _asm_sidebar_button_slot_9
_asm_sidebar_button_slot_9:
	.quad 0

.p2align 3
.globl _asm_sidebar_button_slot_10
_asm_sidebar_button_slot_10:
	.quad 0

.p2align 3
.globl _asm_sidebar_button_slot_11
_asm_sidebar_button_slot_11:
	.quad 0

.p2align 3
.globl _asm_sidebar_button_slot_12
_asm_sidebar_button_slot_12:
	.quad 0

.p2align 3
.globl _asm_sidebar_button_slot_13
_asm_sidebar_button_slot_13:
	.quad 0

.p2align 3
.globl _asm_sidebar_button_slot_14
_asm_sidebar_button_slot_14:
	.quad 0

.p2align 3
.globl _asm_dialog_button_slot_alert
_asm_dialog_button_slot_alert:
	.quad 0

.p2align 3
.globl _asm_dialog_button_slot_open
_asm_dialog_button_slot_open:
	.quad 0

.p2align 3
.globl _asm_dialog_button_slot_save
_asm_dialog_button_slot_save:
	.quad 0

.p2align 3
.globl _asm_table_column_slot_selector
_asm_table_column_slot_selector:
	.quad 0

.p2align 3
.globl _asm_table_column_slot_role
_asm_table_column_slot_role:
	.quad 0

.section __TEXT,__text,regular,pure_instructions

; Pool helpers stay as simple tail branches so the handwritten startup path can
; read cleanly in `shell.s`.
.globl _asm_pool_push
.p2align 2
_asm_pool_push:
	b _objc_autoreleasePoolPush

.globl _asm_pool_pop
.p2align 2
_asm_pool_pop:
	b _objc_autoreleasePoolPop

.globl _asm_alloc_init_classref
.p2align 2
_asm_alloc_init_classref:
	ldr x0, [x0]
	b _objc_alloc_init

.globl _asm_application_shared
.p2align 2
_asm_application_shared:
	ASM_LOAD_CLASSREF x0, _asm_classref_NSApplication, x8
	bl _objc_msgSend$sharedApplication
	ret

.globl _asm_application_set_activation_policy_regular
.p2align 2
_asm_application_set_activation_policy_regular:
	mov x2, #ASM_NSApplicationActivationPolicyRegular
	bl "_objc_msgSend$setActivationPolicy:"
	ret

.globl _asm_application_set_delegate
.p2align 2
_asm_application_set_delegate:
	mov x2, x1
	bl "_objc_msgSend$setDelegate:"
	ret

.globl _asm_application_run
.p2align 2
_asm_application_run:
	bl _objc_msgSend$run
	ret

.globl _asm_application_cache_shared
.p2align 2
_asm_application_cache_shared:
	; Cache the NSApplication singleton once so launch code does not have to
	; re-enter `sharedApplication` while Cocoa is in the middle of startup.
	adrp	x8, _asm_shared_application_slot@PAGE
	str	x0, [x8, _asm_shared_application_slot@PAGEOFF]
	ret

.globl _asm_application_load_cached
.p2align 2
_asm_application_load_cached:
	adrp	x8, _asm_shared_application_slot@PAGE
	ldr	x0, [x8, _asm_shared_application_slot@PAGEOFF]
	ret

.globl _asm_make_demo_controller
.p2align 2
_asm_make_demo_controller:
	ASM_CLASSREF_ADDR x0, _asm_classref_DemoController, x8
	b _asm_alloc_init_classref

.globl _asm_store_strong
.p2align 2
_asm_store_strong:
	b _objc_storeStrong

.globl _asm_store_strong_nil
.p2align 2
_asm_store_strong_nil:
	mov x1, #0
	b _objc_storeStrong

.globl _asm_retain
.p2align 2
_asm_retain:
	b _objc_retain

.globl _asm_release
.p2align 2
_asm_release:
	b _objc_release
