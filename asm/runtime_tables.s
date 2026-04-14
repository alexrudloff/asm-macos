; Central class and selector tables.
;
; Keeping these references in one file makes the handwritten modules easier to
; scan: builders can load a named class or selector instead of repeating raw
; Objective-C metadata symbols inline.
.section __DATA,__objc_classrefs,regular,no_dead_strip
.p2align 3
.globl _asm_classref_NSApplication
_asm_classref_NSApplication:
	.quad _OBJC_CLASS_$_NSApplication

.p2align 3
.globl _asm_classref_DemoController
_asm_classref_DemoController:
	.quad _OBJC_CLASS_$_DemoController

.p2align 3
.globl _asm_classref_NSWindow
_asm_classref_NSWindow:
	.quad _OBJC_CLASS_$_NSWindow

.p2align 3
.globl _asm_classref_NSMenu
_asm_classref_NSMenu:
	.quad _OBJC_CLASS_$_NSMenu

.p2align 3
.globl _asm_classref_NSMenuItem
_asm_classref_NSMenuItem:
	.quad _OBJC_CLASS_$_NSMenuItem

.p2align 3
.globl _asm_classref_NSTextField
_asm_classref_NSTextField:
	.quad _OBJC_CLASS_$_NSTextField

.p2align 3
.globl _asm_classref_NSButton
_asm_classref_NSButton:
	.quad _OBJC_CLASS_$_NSButton

.p2align 3
.globl _asm_classref_NSFont
_asm_classref_NSFont:
	.quad _OBJC_CLASS_$_NSFont

.p2align 3
.globl _asm_classref_NSSlider
_asm_classref_NSSlider:
	.quad _OBJC_CLASS_$_NSSlider

.p2align 3
.globl _asm_classref_NSProgressIndicator
_asm_classref_NSProgressIndicator:
	.quad _OBJC_CLASS_$_NSProgressIndicator

.p2align 3
.globl _asm_classref_NSPopUpButton
_asm_classref_NSPopUpButton:
	.quad _OBJC_CLASS_$_NSPopUpButton

.p2align 3
.globl _asm_classref_NSView
_asm_classref_NSView:
	.quad _OBJC_CLASS_$_NSView

.p2align 3
.globl _asm_classref_NSSearchField
_asm_classref_NSSearchField:
	.quad _OBJC_CLASS_$_NSSearchField

.p2align 3
.globl _asm_classref_NSSecureTextField
_asm_classref_NSSecureTextField:
	.quad _OBJC_CLASS_$_NSSecureTextField

.p2align 3
.globl _asm_classref_NSSegmentedControl
_asm_classref_NSSegmentedControl:
	.quad _OBJC_CLASS_$_NSSegmentedControl

.p2align 3
.globl _asm_classref_NSComboBox
_asm_classref_NSComboBox:
	.quad _OBJC_CLASS_$_NSComboBox

.p2align 3
.globl _asm_classref_NSDatePicker
_asm_classref_NSDatePicker:
	.quad _OBJC_CLASS_$_NSDatePicker

.p2align 3
.globl _asm_classref_NSColorWell
_asm_classref_NSColorWell:
	.quad _OBJC_CLASS_$_NSColorWell

.p2align 3
.globl _asm_classref_NSAlert
_asm_classref_NSAlert:
	.quad _OBJC_CLASS_$_NSAlert

.p2align 3
.globl _asm_classref_NSOpenPanel
_asm_classref_NSOpenPanel:
	.quad _OBJC_CLASS_$_NSOpenPanel

.p2align 3
.globl _asm_classref_NSSavePanel
_asm_classref_NSSavePanel:
	.quad _OBJC_CLASS_$_NSSavePanel

.p2align 3
.globl _asm_classref_NSString
_asm_classref_NSString:
	.quad _OBJC_CLASS_$_NSString

.p2align 3
.globl _asm_classref_NSBox
_asm_classref_NSBox:
	.quad _OBJC_CLASS_$_NSBox

.p2align 3
.globl _asm_classref_NSScrollView
_asm_classref_NSScrollView:
	.quad _OBJC_CLASS_$_NSScrollView

.p2align 3
.globl _asm_classref_NSTextView
_asm_classref_NSTextView:
	.quad _OBJC_CLASS_$_NSTextView

.p2align 3
.globl _asm_classref_NSStepper
_asm_classref_NSStepper:
	.quad _OBJC_CLASS_$_NSStepper

.p2align 3
.globl _asm_classref_NSLevelIndicator
_asm_classref_NSLevelIndicator:
	.quad _OBJC_CLASS_$_NSLevelIndicator

.p2align 3
.globl _asm_classref_NSTabView
_asm_classref_NSTabView:
	.quad _OBJC_CLASS_$_NSTabView

.p2align 3
.globl _asm_classref_NSTabViewItem
_asm_classref_NSTabViewItem:
	.quad _OBJC_CLASS_$_NSTabViewItem

.p2align 3
.globl _asm_classref_NSTableView
_asm_classref_NSTableView:
	.quad _OBJC_CLASS_$_NSTableView

.p2align 3
.globl _asm_classref_NSTableColumn
_asm_classref_NSTableColumn:
	.quad _OBJC_CLASS_$_NSTableColumn

.p2align 3
.globl _asm_classref_NSSplitView
_asm_classref_NSSplitView:
	.quad _OBJC_CLASS_$_NSSplitView

.p2align 3
.globl _asm_classref_NSOutlineView
_asm_classref_NSOutlineView:
	.quad _OBJC_CLASS_$_NSOutlineView

.section __TEXT,__objc_methname,cstring_literals
_asm_selname_sharedApplication:
	.asciz "sharedApplication"
_asm_selname_setActivationPolicy:
	.asciz "setActivationPolicy:"
_asm_selname_setDelegate:
	.asciz "setDelegate:"
_asm_selname_run:
	.asciz "run"
_asm_selname_setTitle:
	.asciz "setTitle:"
_asm_selname_makeKeyAndOrderFront:
	.asciz "makeKeyAndOrderFront:"
_asm_selname_addSubview:
	.asciz "addSubview:"
_asm_selname_setTarget:
	.asciz "setTarget:"
_asm_selname_setAction:
	.asciz "setAction:"
_asm_selname_setStringValue:
	.asciz "setStringValue:"
_asm_selname_terminate:
	.asciz "terminate:"
_asm_selname_echoPressed:
	.asciz "echoPressed:"
_asm_selname_countPressed:
	.asciz "countPressed:"
_asm_selname_resetPressed:
	.asciz "resetPressed:"
_asm_selname_performClick:
	.asciz "performClick:"

.section __DATA,__objc_selrefs,literal_pointers,no_dead_strip
.p2align 3
.globl _asm_selref_sharedApplication
_asm_selref_sharedApplication:
	.quad _asm_selname_sharedApplication

.p2align 3
.globl _asm_selref_setActivationPolicy
_asm_selref_setActivationPolicy:
	.quad _asm_selname_setActivationPolicy

.p2align 3
.globl _asm_selref_setDelegate
_asm_selref_setDelegate:
	.quad _asm_selname_setDelegate

.p2align 3
.globl _asm_selref_run
_asm_selref_run:
	.quad _asm_selname_run

.p2align 3
.globl _asm_selref_setTitle
_asm_selref_setTitle:
	.quad _asm_selname_setTitle

.p2align 3
.globl _asm_selref_makeKeyAndOrderFront
_asm_selref_makeKeyAndOrderFront:
	.quad _asm_selname_makeKeyAndOrderFront

.p2align 3
.globl _asm_selref_addSubview
_asm_selref_addSubview:
	.quad _asm_selname_addSubview

.p2align 3
.globl _asm_selref_setTarget
_asm_selref_setTarget:
	.quad _asm_selname_setTarget

.p2align 3
.globl _asm_selref_setAction
_asm_selref_setAction:
	.quad _asm_selname_setAction

.p2align 3
.globl _asm_selref_setStringValue
_asm_selref_setStringValue:
	.quad _asm_selname_setStringValue

.p2align 3
.globl _asm_selref_terminate
_asm_selref_terminate:
	.quad _asm_selname_terminate

.p2align 3
.globl _asm_selref_echoPressed
_asm_selref_echoPressed:
	.quad _asm_selname_echoPressed

.p2align 3
.globl _asm_selref_countPressed
_asm_selref_countPressed:
	.quad _asm_selname_countPressed

.p2align 3
.globl _asm_selref_resetPressed
_asm_selref_resetPressed:
	.quad _asm_selname_resetPressed

.p2align 3
.globl _asm_selref_performClick
_asm_selref_performClick:
	.quad _asm_selname_performClick
