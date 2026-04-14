; Top-level assembly translation unit.
;
; The project is organized as one include tree so `clang` can assemble a single
; file while the source stays modular and readable.
.build_version macos, 11, 0 sdk_version 26, 4

.include "asm/asmkit.inc"
.include "asm/runtime_tables.s"
.include "asm/strings.s"
.include "asm/layout_constants.s"
.include "asm/runtime.s"
.include "asm/ui_primitives.s"
.include "asm/ui_controls.s"
.include "asm/ui_fields.s"
.include "asm/ui_pickers.s"
.include "asm/ui_dialogs.s"
.include "asm/ui_data.s"
.include "asm/ui_tabs_tables.s"
.include "asm/ui_split_outline.s"
.include "asm/ui_toolbar_sheets.s"
.include "asm/ui_clipboard_drag.s"
.include "asm/ui_custom_view.s"
.include "asm/ui_layout_web.s"
.include "asm/ui_collection_popover.s"
.include "asm/ui_drag_validation.s"
.include "asm/ui_status_image.s"
.include "asm/ui_navigation.s"
.include "asm/ui_sections.s"
.include "asm/ui_launch.s"
.include "asm/shell.s"
.include "asm/generated/demo_controller.s"
