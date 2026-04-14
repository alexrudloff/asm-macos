# macOS Assembly Cocoa Demo

This project is a larger `arm64` macOS assembly UI demo that:

- creates a real `NSApplication` with an example multi-menu menu bar
- opens an `NSWindow` and activates it like a normal Cocoa app
- builds a reference-style interface with a live fourteen-section sidebar, switchable section views, text fields, labels, buttons, dialogs, containers, tabs, tables, split views, outlines, clipboard/drop examples, custom drawing, Auto Layout, stack views, embedded web content, collection-view/popover examples, formatter-driven payload export, and status-item/image examples
- wires `Echo`, `Count`, and `Reset` actions into the Cocoa event system
- quits cleanly when you close the window or press `Command-Q`

## Build

```sh
make
```

## Run

```sh
./window
```

## Notes

- This example targets Apple Silicon (`arm64`) and links against Cocoa plus WebKit with `clang`.

The project now has a phase-1 modular layout:

- [window.s](./window.s) is the top-level include file.
- [asm/asmkit.inc](./asm/asmkit.inc) defines shared assembly macros and constants.
- [asm/runtime_tables.s](./asm/runtime_tables.s) centralizes reusable class and selector tables.
- [asm/strings.s](./asm/strings.s) centralizes shared CFString constants.
- [asm/layout_constants.s](./asm/layout_constants.s) centralizes window, control, and layout geometry.
- [asm/runtime.s](./asm/runtime.s) contains handwritten Cocoa/runtime helper functions.
- [asm/ui_primitives.s](./asm/ui_primitives.s) contains handwritten label, button, and menu construction primitives.
- [asm/ui_controls.s](./asm/ui_controls.s) contains handwritten checkbox, slider, progress, and popup builders.
- [asm/ui_fields.s](./asm/ui_fields.s) contains handwritten search, secure field, and segmented control builders.
- [asm/ui_pickers.s](./asm/ui_pickers.s) contains handwritten date picker, color well, and combo box builders.
- [asm/ui_dialogs.s](./asm/ui_dialogs.s) contains dialog pane builders and native `NSAlert`/panel helpers.
- [asm/ui_data.s](./asm/ui_data.s) contains boxed container, scroll view, text view, stepper, and spinner examples.
- [asm/ui_tabs_tables.s](./asm/ui_tabs_tables.s) contains `NSTabView`, `NSTableView`, and runtime data-source registration examples.
- [asm/ui_split_outline.s](./asm/ui_split_outline.s) contains `NSSplitView`, `NSOutlineView`, and runtime outline-data helpers.
- [asm/ui_toolbar_sheets.s](./asm/ui_toolbar_sheets.s) contains `NSToolbar` setup plus sheet-based alert/open/save helpers.
- [asm/ui_clipboard_drag.s](./asm/ui_clipboard_drag.s) contains `NSPasteboard` copy/paste helpers plus a live drag-destination view.
- [asm/ui_custom_view.s](./asm/ui_custom_view.s) contains a runtime-registered `NSView` subclass with `drawRect:`, mouse, and keyboard event examples.
- [asm/ui_layout_web.s](./asm/ui_layout_web.s) contains `NSStackView`, anchor-based Auto Layout helpers, and an embedded `WKWebView` example.
- [asm/ui_collection_popover.s](./asm/ui_collection_popover.s) contains an `NSCollectionView` shell, contextual menu setup, and `NSPopover` presentation helpers.
- [asm/ui_drag_validation.s](./asm/ui_drag_validation.s) contains formatter-driven text validation and pasteboard payload export examples.
- [asm/ui_status_image.s](./asm/ui_status_image.s) contains `NSImageView` setup plus an `NSStatusItem` menu-bar example.
- [asm/ui_navigation.s](./asm/ui_navigation.s) contains section switching and handwritten action handlers.
- [asm/ui_sections.s](./asm/ui_sections.s) contains reusable window, sidebar, header, interaction, and status section builders.
- [asm/ui_launch.s](./asm/ui_launch.s) contains the handwritten `applicationDidFinishLaunching:` implementation.
- [asm/shell.s](./asm/shell.s) contains the handwritten `_main` startup path.
- [asm/generated/demo_controller.s](./asm/generated/demo_controller.s) contains the current generated demo controller and Objective-C metadata.
- Useful entry points to inspect are `_main`, `_asm_application_shared`, `_asm_create_main_window`, `_asm_build_sidebar_section`, `_asm_build_header_section`, `_asm_build_fields_gallery_section`, `_asm_build_controls_gallery_section`, `_asm_build_pickers_section`, `_asm_build_dialogs_section`, `_asm_build_data_section`, `_asm_build_interaction_section`, `_asm_build_status_section`, `_asm_application_did_finish_launching`, `echoPressed:`, `countPressed:`, and `resetPressed:`.
