.section __TEXT,__cstring,cstring_literals
_asm_cstr_app_menu_title:
	.asciz "App"

_asm_cstr_about_demo:
	.asciz "About Assembly Demo"

_asm_cstr_quit_demo:
	.asciz "Quit Assembly Demo"

_asm_cstr_sections_menu_title:
	.asciz "Sections"

_asm_cstr_dialogs_menu_title:
	.asciz "Dialogs"

_asm_cstr_empty:
	.asciz ""

_asm_cstr_key_q:
	.asciz "q"

_asm_cstr_key_1:
	.asciz "1"

_asm_cstr_key_2:
	.asciz "2"

_asm_cstr_key_3:
	.asciz "3"

_asm_cstr_key_4:
	.asciz "4"

_asm_cstr_key_5:
	.asciz "5"

_asm_cstr_key_6:
	.asciz "6"

_asm_cstr_key_7:
	.asciz "7"

_asm_cstr_key_8:
	.asciz "8"

_asm_cstr_key_9:
	.asciz "9"

_asm_cstr_key_0:
	.asciz "0"

.section __DATA,__cfstring
.p2align 3
.globl _asm_cfstr_app_menu_title
_asm_cfstr_app_menu_title:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_app_menu_title
	.quad 3

.p2align 3
.globl _asm_cfstr_about_demo
_asm_cfstr_about_demo:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_about_demo
	.quad 19

.p2align 3
.globl _asm_cfstr_quit_demo
_asm_cfstr_quit_demo:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_quit_demo
	.quad 18

.p2align 3
.globl _asm_cfstr_sections_menu_title
_asm_cfstr_sections_menu_title:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_sections_menu_title
	.quad 8

.p2align 3
.globl _asm_cfstr_dialogs_menu_title
_asm_cfstr_dialogs_menu_title:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_dialogs_menu_title
	.quad 7

.p2align 3
.globl _asm_cfstr_empty
_asm_cfstr_empty:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_empty
	.quad 0

.p2align 3
.globl _asm_cfstr_key_q
_asm_cfstr_key_q:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_key_q
	.quad 1

.p2align 3
.globl _asm_cfstr_key_1
_asm_cfstr_key_1:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_key_1
	.quad 1

.p2align 3
.globl _asm_cfstr_key_2
_asm_cfstr_key_2:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_key_2
	.quad 1

.p2align 3
.globl _asm_cfstr_key_3
_asm_cfstr_key_3:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_key_3
	.quad 1

.p2align 3
.globl _asm_cfstr_key_4
_asm_cfstr_key_4:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_key_4
	.quad 1

.p2align 3
.globl _asm_cfstr_key_5
_asm_cfstr_key_5:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_key_5
	.quad 1

.p2align 3
.globl _asm_cfstr_key_6
_asm_cfstr_key_6:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_key_6
	.quad 1

.p2align 3
.globl _asm_cfstr_key_7
_asm_cfstr_key_7:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_key_7
	.quad 1

.p2align 3
.globl _asm_cfstr_key_8
_asm_cfstr_key_8:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_key_8
	.quad 1

.p2align 3
.globl _asm_cfstr_key_9
_asm_cfstr_key_9:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_key_9
	.quad 1

.p2align 3
.globl _asm_cfstr_key_0
_asm_cfstr_key_0:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_key_0
	.quad 1

.section __TEXT,__cstring,cstring_literals

_asm_cstr_window_title:
	.asciz "Assembly Cocoa Reference"

_asm_cstr_title_label:
	.asciz "Assembly AppKit Reference"

_asm_cstr_subtitle:
	.asciz "A sidebar-first macOS reference shell built from arm64 assembly and linked against Cocoa."

_asm_cstr_sidebar_title:
	.asciz "Reference App"

_asm_cstr_sidebar_group:
	.asciz "Live Sections"

_asm_cstr_sidebar_item_1:
	.asciz "Interactive Demo"

_asm_cstr_sidebar_item_2:
	.asciz "Fields & Selection"

_asm_cstr_sidebar_item_3:
	.asciz "Controls Gallery"

_asm_cstr_sidebar_item_4:
	.asciz "Pickers & Dates"

_asm_cstr_sidebar_item_5:
	.asciz "Dialogs & Panels"

_asm_cstr_sidebar_item_6:
	.asciz "Data & Containers"

_asm_cstr_sidebar_item_7:
	.asciz "Tabs & Tables"

_asm_cstr_sidebar_item_8:
	.asciz "Split & Outline"

_asm_cstr_sidebar_item_9:
	.asciz "Clipboard & Drag"

_asm_cstr_sidebar_item_10:
	.asciz "Drawing & Events"

_asm_cstr_sidebar_item_11:
	.asciz "Auto Layout & Web"

_asm_cstr_sidebar_item_12:
	.asciz "Collection & Popover"

_asm_cstr_sidebar_item_13:
	.asciz "Drag & Validation"

_asm_cstr_sidebar_item_14:
	.asciz "Status & Images"

_asm_cstr_sidebar_note:
	.asciz "All fourteen sections are live."

_asm_cstr_main_section:
	.asciz "Reference Sections"

_asm_cstr_main_note:
	.asciz "Choose a live demo from the left rail. Each section is a separate switchable NSView pane."

_asm_cstr_controls_gallery:
	.asciz "Controls Gallery"

_asm_cstr_controls_note:
	.asciz "Static AppKit widgets for the reference shell."

_asm_cstr_fields_gallery:
	.asciz "Fields & Selection"

_asm_cstr_fields_note:
	.asciz "Search, secure input, and segmented controls."

_asm_cstr_pickers_title:
	.asciz "Pickers & Dates"

_asm_cstr_pickers_note:
	.asciz "Date, color, and combo-box controls in one pane."

_asm_cstr_pickers_date_label:
	.asciz "Demo Date"

_asm_cstr_pickers_color_label:
	.asciz "Accent Color"

_asm_cstr_pickers_combo_label:
	.asciz "Preset Family"

_asm_cstr_combo_item_1:
	.asciz "Project Alpha"

_asm_cstr_combo_item_2:
	.asciz "Project Beta"

_asm_cstr_combo_item_3:
	.asciz "Project Gamma"

_asm_cstr_dialogs_title:
	.asciz "Dialogs & Panels"

_asm_cstr_dialogs_note:
	.asciz "Native modal surfaces wired from assembly through AppKit."

_asm_cstr_alert_button:
	.asciz "Show Alert"

_asm_cstr_open_button:
	.asciz "Open Panel"

_asm_cstr_save_button:
	.asciz "Save Panel"

_asm_cstr_dialogs_info_1:
	.asciz "Alerts, open panels, and save panels are all regular Cocoa objects."

_asm_cstr_dialogs_info_2:
	.asciz "Use these as references for modal workflows and user file selection."

_asm_cstr_alert_title:
	.asciz "Assembly Reference Alert"

_asm_cstr_alert_info:
	.asciz "This alert is created directly from arm64 assembly and presented with NSAlert."

_asm_cstr_ok_button:
	.asciz "OK"

_asm_cstr_save_filename:
	.asciz "reference-note.txt"

_asm_cstr_search_placeholder:
	.asciz "Search the reference"

_asm_cstr_secure_placeholder:
	.asciz "Secure value"

_asm_cstr_segment_overview:
	.asciz "Overview"

_asm_cstr_segment_fields:
	.asciz "Fields"

_asm_cstr_segment_events:
	.asciz "Events"

_asm_cstr_echo_format:
	.asciz "Echo: %@"

_asm_cstr_count_format:
	.asciz "Counter: %ld"

_asm_cstr_checkbox_title:
	.asciz "Enable Preview"

_asm_cstr_radio_primary:
	.asciz "Primary Choice"

_asm_cstr_radio_secondary:
	.asciz "Secondary Choice"

_asm_cstr_level_label:
	.asciz "Level Indicator"

_asm_cstr_run_selector:
	.asciz "run"

_asm_cstr_terminate_selector:
	.asciz "terminate:"

_asm_cstr_set_title_selector:
	.asciz "setTitle:"

_asm_cstr_set_target_selector:
	.asciz "setTarget:"

_asm_cstr_set_action_selector:
	.asciz "setAction:"

_asm_cstr_tabs_title:
	.asciz "Tabs & Tables"

_asm_cstr_tabs_note:
	.asciz "NSTabView and NSTableView demonstrate container switching plus runtime-provided data."

_asm_cstr_tabs_overview_tab:
	.asciz "Overview"

_asm_cstr_tabs_table_tab:
	.asciz "Table Sample"

_asm_cstr_tabs_overview_note:
	.asciz "NSTabView is useful when one section needs its own internal navigation."

_asm_cstr_tabs_overview_text:
	.asciz "This pane shows a static NSTabView wrapped inside the larger reference-shell section system.\n\nThe second tab hosts an NSTableView whose data source methods are registered onto DemoController at runtime with class_addMethod. That keeps the sample self-contained while still demonstrating a real AppKit table."

_asm_cstr_tabs_table_note:
	.asciz "Rows below come from Objective-C data source methods added at runtime."

_asm_cstr_tabs_column_selector_id:
	.asciz "selector"

_asm_cstr_tabs_column_role_id:
	.asciz "role"

_asm_cstr_tabs_column_selector_title:
	.asciz "Selector"

_asm_cstr_tabs_column_role_title:
	.asciz "Role"

_asm_cstr_tabs_row_1_selector:
	.asciz "sharedApplication"

_asm_cstr_tabs_row_2_selector:
	.asciz "initWithFrame:"

_asm_cstr_tabs_row_3_selector:
	.asciz "addSubview:"

_asm_cstr_tabs_row_4_selector:
	.asciz "performClick:"

_asm_cstr_tabs_row_1_role:
	.asciz "Returns the shared app singleton."

_asm_cstr_tabs_row_2_role:
	.asciz "Builds views from explicit geometry."

_asm_cstr_tabs_row_3_role:
	.asciz "Composes panes into larger surfaces."

_asm_cstr_tabs_row_4_role:
	.asciz "Lets menu items trigger live buttons."

_asm_cstr_split_title:
	.asciz "Split & Outline"

_asm_cstr_split_note:
	.asciz "NSSplitView and NSOutlineView cover hierarchical navigation and multi-pane layout."

_asm_cstr_split_left_note:
	.asciz "Expandable groups on the left come from runtime data-source methods."

_asm_cstr_split_right_note:
	.asciz "The right pane documents the object model used by the outline sample."

_asm_cstr_split_right_text:
	.asciz "This split view uses two plain NSView children inside NSSplitView. The left child hosts an NSOutlineView inside a scroll view; the right child hosts explanatory text inside another scroll view.\n\nThe outline items themselves are just CFString constants. Runtime-registered methods answer four core questions for AppKit: how many children exist, which items are expandable, which child belongs at a given index, and which object value should be displayed for each item."

_asm_cstr_outline_group_app:
	.asciz "Application"

_asm_cstr_outline_group_views:
	.asciz "Views"

_asm_cstr_outline_group_events:
	.asciz "Events"

_asm_cstr_popup_overview:
	.asciz "Overview"

_asm_cstr_popup_controls:
	.asciz "Controls"

_asm_cstr_popup_dialogs:
	.asciz "Dialogs"

_asm_cstr_input_placeholder:
	.asciz "Type something and press Echo"

_asm_cstr_echo_button:
	.asciz "Echo"

_asm_cstr_count_button:
	.asciz "Count"

_asm_cstr_reset_button:
	.asciz "Reset"

_asm_cstr_echo_label:
	.asciz "Echo output appears here."

_asm_cstr_count_label:
	.asciz "Counter: 0"

_asm_cstr_hint_1:
	.asciz "Echo mirrors the input field into a label. Count updates live state in the controller."

_asm_cstr_hint_2:
	.asciz "Reset clears the field, resets the counter, and shows the app lifecycle is wired up."

_asm_cstr_footer:
	.asciz "Close the window or press Command-Q to terminate the app."


.section __DATA,__cfstring

.p2align 3
.globl _asm_cfstr_window_title
_asm_cfstr_window_title:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_window_title
	.quad 24

.p2align 3
.globl _asm_cfstr_title_label
_asm_cfstr_title_label:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_title_label
	.quad 25

.p2align 3
.globl _asm_cfstr_subtitle
_asm_cfstr_subtitle:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_subtitle
	.quad 89

.p2align 3
.globl _asm_cfstr_sidebar_title
_asm_cfstr_sidebar_title:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_sidebar_title
	.quad 13

.p2align 3
.globl _asm_cfstr_sidebar_group
_asm_cfstr_sidebar_group:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_sidebar_group
	.quad 13

.p2align 3
.globl _asm_cfstr_sidebar_item_1
_asm_cfstr_sidebar_item_1:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_sidebar_item_1
	.quad 16

.p2align 3
.globl _asm_cfstr_sidebar_item_2
_asm_cfstr_sidebar_item_2:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_sidebar_item_2
	.quad 18

.p2align 3
.globl _asm_cfstr_sidebar_item_3
_asm_cfstr_sidebar_item_3:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_sidebar_item_3
	.quad 16

.p2align 3
.globl _asm_cfstr_sidebar_item_4
_asm_cfstr_sidebar_item_4:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_sidebar_item_4
	.quad 15

.p2align 3
.globl _asm_cfstr_sidebar_item_5
_asm_cfstr_sidebar_item_5:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_sidebar_item_5
	.quad 16

.p2align 3
.globl _asm_cfstr_sidebar_item_6
_asm_cfstr_sidebar_item_6:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_sidebar_item_6
	.quad 17

.p2align 3
.globl _asm_cfstr_sidebar_item_7
_asm_cfstr_sidebar_item_7:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_sidebar_item_7
	.quad 13

.p2align 3
.globl _asm_cfstr_sidebar_item_8
_asm_cfstr_sidebar_item_8:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_sidebar_item_8
	.quad 15

.p2align 3
.globl _asm_cfstr_sidebar_item_9
_asm_cfstr_sidebar_item_9:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_sidebar_item_9
	.quad 16

.p2align 3
.globl _asm_cfstr_sidebar_item_10
_asm_cfstr_sidebar_item_10:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_sidebar_item_10
	.quad 16

.p2align 3
.globl _asm_cfstr_sidebar_item_11
_asm_cfstr_sidebar_item_11:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_sidebar_item_11
	.quad 18

.p2align 3
.globl _asm_cfstr_sidebar_item_12
_asm_cfstr_sidebar_item_12:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_sidebar_item_12
	.quad 20

.p2align 3
.globl _asm_cfstr_sidebar_item_13
_asm_cfstr_sidebar_item_13:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_sidebar_item_13
	.quad 17

.p2align 3
.globl _asm_cfstr_sidebar_item_14
_asm_cfstr_sidebar_item_14:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_sidebar_item_14
	.quad 15

.p2align 3
.globl _asm_cfstr_sidebar_note
_asm_cfstr_sidebar_note:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_sidebar_note
	.quad 31

.p2align 3
.globl _asm_cfstr_main_section
_asm_cfstr_main_section:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_main_section
	.quad 18

.p2align 3
.globl _asm_cfstr_main_note
_asm_cfstr_main_note:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_main_note
	.quad 89

.p2align 3
.globl _asm_cfstr_controls_gallery
_asm_cfstr_controls_gallery:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_controls_gallery
	.quad 16

.p2align 3
.globl _asm_cfstr_controls_note
_asm_cfstr_controls_note:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_controls_note
	.quad 46

.p2align 3
.globl _asm_cfstr_fields_gallery
_asm_cfstr_fields_gallery:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_fields_gallery
	.quad 18

.p2align 3
.globl _asm_cfstr_fields_note
_asm_cfstr_fields_note:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_fields_note
	.quad 46

.p2align 3
.globl _asm_cfstr_pickers_title
_asm_cfstr_pickers_title:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_pickers_title
	.quad 15

.p2align 3
.globl _asm_cfstr_pickers_note
_asm_cfstr_pickers_note:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_pickers_note
	.quad 48

.p2align 3
.globl _asm_cfstr_pickers_date_label
_asm_cfstr_pickers_date_label:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_pickers_date_label
	.quad 9

.p2align 3
.globl _asm_cfstr_pickers_color_label
_asm_cfstr_pickers_color_label:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_pickers_color_label
	.quad 12

.p2align 3
.globl _asm_cfstr_pickers_combo_label
_asm_cfstr_pickers_combo_label:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_pickers_combo_label
	.quad 13

.p2align 3
.globl _asm_cfstr_combo_item_1
_asm_cfstr_combo_item_1:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_combo_item_1
	.quad 13

.p2align 3
.globl _asm_cfstr_combo_item_2
_asm_cfstr_combo_item_2:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_combo_item_2
	.quad 12

.p2align 3
.globl _asm_cfstr_combo_item_3
_asm_cfstr_combo_item_3:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_combo_item_3
	.quad 13

.p2align 3
.globl _asm_cfstr_dialogs_title
_asm_cfstr_dialogs_title:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_dialogs_title
	.quad 16

.p2align 3
.globl _asm_cfstr_dialogs_note
_asm_cfstr_dialogs_note:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_dialogs_note
	.quad 57

.p2align 3
.globl _asm_cfstr_alert_button
_asm_cfstr_alert_button:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_alert_button
	.quad 10

.p2align 3
.globl _asm_cfstr_open_button
_asm_cfstr_open_button:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_open_button
	.quad 10

.p2align 3
.globl _asm_cfstr_save_button
_asm_cfstr_save_button:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_save_button
	.quad 10

.p2align 3
.globl _asm_cfstr_dialogs_info_1
_asm_cfstr_dialogs_info_1:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_dialogs_info_1
	.quad 67

.p2align 3
.globl _asm_cfstr_dialogs_info_2
_asm_cfstr_dialogs_info_2:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_dialogs_info_2
	.quad 68

.p2align 3
.globl _asm_cfstr_alert_title
_asm_cfstr_alert_title:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_alert_title
	.quad 24

.p2align 3
.globl _asm_cfstr_alert_info
_asm_cfstr_alert_info:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_alert_info
	.quad 78

.p2align 3
.globl _asm_cfstr_ok_button
_asm_cfstr_ok_button:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_ok_button
	.quad 2

.p2align 3
.globl _asm_cfstr_save_filename
_asm_cfstr_save_filename:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_save_filename
	.quad 18

.p2align 3
.globl _asm_cfstr_search_placeholder
_asm_cfstr_search_placeholder:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_search_placeholder
	.quad 20

.p2align 3
.globl _asm_cfstr_secure_placeholder
_asm_cfstr_secure_placeholder:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_secure_placeholder
	.quad 12

.p2align 3
.globl _asm_cfstr_segment_overview
_asm_cfstr_segment_overview:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_segment_overview
	.quad 8

.p2align 3
.globl _asm_cfstr_segment_fields
_asm_cfstr_segment_fields:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_segment_fields
	.quad 6

.p2align 3
.globl _asm_cfstr_segment_events
_asm_cfstr_segment_events:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_segment_events
	.quad 6

.p2align 3
.globl _asm_cfstr_echo_format
_asm_cfstr_echo_format:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_echo_format
	.quad 8

.p2align 3
.globl _asm_cfstr_count_format
_asm_cfstr_count_format:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_count_format
	.quad 12

.p2align 3
.globl _asm_cfstr_checkbox_title
_asm_cfstr_checkbox_title:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_checkbox_title
	.quad 14

.p2align 3
.globl _asm_cfstr_radio_primary
_asm_cfstr_radio_primary:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_radio_primary
	.quad 14

.p2align 3
.globl _asm_cfstr_radio_secondary
_asm_cfstr_radio_secondary:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_radio_secondary
	.quad 16

.p2align 3
.globl _asm_cfstr_level_label
_asm_cfstr_level_label:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_level_label
	.quad 15

.p2align 3
.globl _asm_cfstr_run_selector
_asm_cfstr_run_selector:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_run_selector
	.quad 3

.p2align 3
.globl _asm_cfstr_terminate_selector
_asm_cfstr_terminate_selector:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_terminate_selector
	.quad 10

.p2align 3
.globl _asm_cfstr_set_title_selector
_asm_cfstr_set_title_selector:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_set_title_selector
	.quad 9

.p2align 3
.globl _asm_cfstr_set_target_selector
_asm_cfstr_set_target_selector:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_set_target_selector
	.quad 10

.p2align 3
.globl _asm_cfstr_set_action_selector
_asm_cfstr_set_action_selector:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_set_action_selector
	.quad 10

.p2align 3
.globl _asm_cfstr_tabs_title
_asm_cfstr_tabs_title:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_tabs_title
	.quad 13

.p2align 3
.globl _asm_cfstr_tabs_note
_asm_cfstr_tabs_note:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_tabs_note
	.quad 85

.p2align 3
.globl _asm_cfstr_tabs_overview_tab
_asm_cfstr_tabs_overview_tab:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_tabs_overview_tab
	.quad 8

.p2align 3
.globl _asm_cfstr_tabs_table_tab
_asm_cfstr_tabs_table_tab:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_tabs_table_tab
	.quad 12

.p2align 3
.globl _asm_cfstr_tabs_overview_note
_asm_cfstr_tabs_overview_note:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_tabs_overview_note
	.quad 71

.p2align 3
.globl _asm_cfstr_tabs_overview_text
_asm_cfstr_tabs_overview_text:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_tabs_overview_text
	.quad 307

.p2align 3
.globl _asm_cfstr_tabs_table_note
_asm_cfstr_tabs_table_note:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_tabs_table_note
	.quad 70

.p2align 3
.globl _asm_cfstr_tabs_column_selector_id
_asm_cfstr_tabs_column_selector_id:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_tabs_column_selector_id
	.quad 8

.p2align 3
.globl _asm_cfstr_tabs_column_role_id
_asm_cfstr_tabs_column_role_id:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_tabs_column_role_id
	.quad 4

.p2align 3
.globl _asm_cfstr_tabs_column_selector_title
_asm_cfstr_tabs_column_selector_title:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_tabs_column_selector_title
	.quad 8

.p2align 3
.globl _asm_cfstr_tabs_column_role_title
_asm_cfstr_tabs_column_role_title:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_tabs_column_role_title
	.quad 4

.p2align 3
.globl _asm_cfstr_tabs_row_1_selector
_asm_cfstr_tabs_row_1_selector:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_tabs_row_1_selector
	.quad 17

.p2align 3
.globl _asm_cfstr_tabs_row_2_selector
_asm_cfstr_tabs_row_2_selector:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_tabs_row_2_selector
	.quad 14

.p2align 3
.globl _asm_cfstr_tabs_row_3_selector
_asm_cfstr_tabs_row_3_selector:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_tabs_row_3_selector
	.quad 11

.p2align 3
.globl _asm_cfstr_tabs_row_4_selector
_asm_cfstr_tabs_row_4_selector:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_tabs_row_4_selector
	.quad 13

.p2align 3
.globl _asm_cfstr_tabs_row_1_role
_asm_cfstr_tabs_row_1_role:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_tabs_row_1_role
	.quad 33

.p2align 3
.globl _asm_cfstr_tabs_row_2_role
_asm_cfstr_tabs_row_2_role:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_tabs_row_2_role
	.quad 36

.p2align 3
.globl _asm_cfstr_tabs_row_3_role
_asm_cfstr_tabs_row_3_role:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_tabs_row_3_role
	.quad 36

.p2align 3
.globl _asm_cfstr_tabs_row_4_role
_asm_cfstr_tabs_row_4_role:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_tabs_row_4_role
	.quad 37

.p2align 3
.globl _asm_cfstr_split_title
_asm_cfstr_split_title:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_split_title
	.quad 15

.p2align 3
.globl _asm_cfstr_split_note
_asm_cfstr_split_note:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_split_note
	.quad 82

.p2align 3
.globl _asm_cfstr_split_left_note
_asm_cfstr_split_left_note:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_split_left_note
	.quad 68

.p2align 3
.globl _asm_cfstr_split_right_note
_asm_cfstr_split_right_note:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_split_right_note
	.quad 69

.p2align 3
.globl _asm_cfstr_split_right_text
_asm_cfstr_split_right_text:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_split_right_text
	.quad 467

.p2align 3
.globl _asm_cfstr_outline_group_app
_asm_cfstr_outline_group_app:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_outline_group_app
	.quad 11

.p2align 3
.globl _asm_cfstr_outline_group_views
_asm_cfstr_outline_group_views:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_outline_group_views
	.quad 5

.p2align 3
.globl _asm_cfstr_outline_group_events
_asm_cfstr_outline_group_events:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_outline_group_events
	.quad 6

.p2align 3
.globl _asm_cfstr_popup_overview
_asm_cfstr_popup_overview:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_popup_overview
	.quad 8

.p2align 3
.globl _asm_cfstr_popup_controls
_asm_cfstr_popup_controls:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_popup_controls
	.quad 8

.p2align 3
.globl _asm_cfstr_popup_dialogs
_asm_cfstr_popup_dialogs:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_popup_dialogs
	.quad 7

.p2align 3
.globl _asm_cfstr_input_placeholder
_asm_cfstr_input_placeholder:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_input_placeholder
	.quad 29

.p2align 3
.globl _asm_cfstr_echo_button
_asm_cfstr_echo_button:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_echo_button
	.quad 4

.p2align 3
.globl _asm_cfstr_count_button
_asm_cfstr_count_button:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_count_button
	.quad 5

.p2align 3
.globl _asm_cfstr_reset_button
_asm_cfstr_reset_button:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_reset_button
	.quad 5

.p2align 3
.globl _asm_cfstr_echo_label
_asm_cfstr_echo_label:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_echo_label
	.quad 25

.p2align 3
.globl _asm_cfstr_count_label
_asm_cfstr_count_label:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_count_label
	.quad 10

.p2align 3
.globl _asm_cfstr_hint_1
_asm_cfstr_hint_1:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_hint_1
	.quad 86

.p2align 3
.globl _asm_cfstr_hint_2
_asm_cfstr_hint_2:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_hint_2
	.quad 84

.p2align 3
.globl _asm_cfstr_footer
_asm_cfstr_footer:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_footer
	.quad 57

.section __TEXT,__cstring,cstring_literals

_asm_cstr_data_title:
	.asciz "Data & Containers"

_asm_cstr_data_note:
	.asciz "NSBox, NSScrollView, NSTextView, NSStepper, and spinner-style progress indicators."

_asm_cstr_data_scroll_box_title:
	.asciz "Scrollable Text"

_asm_cstr_data_scroll_intro:
	.asciz "NSTextView sits inside NSScrollView, and both are nested inside an NSBox."

_asm_cstr_data_text_body:
	.asciz "This pane demonstrates container-oriented AppKit layout from handwritten assembly.\n\nUse an NSScrollView when the content view can exceed the visible region. NSTextView is useful both for editors and read-only rich text surfaces.\n\nThe surrounding NSBox shows how nested content views let each subsection use its own local coordinate system."

_asm_cstr_data_controls_box_title:
	.asciz "Compact Controls"

_asm_cstr_data_controls_note:
	.asciz "Small controls are often grouped into utility panels."

_asm_cstr_data_stepper_label:
	.asciz "NSStepper sample"

_asm_cstr_data_spinner_label:
	.asciz "Spinning activity indicator"

.section __DATA,__cfstring

.p2align 3
.globl _asm_cfstr_data_title
_asm_cfstr_data_title:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_data_title
	.quad 17

.p2align 3
.globl _asm_cfstr_data_note
_asm_cfstr_data_note:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_data_note
	.quad 82

.p2align 3
.globl _asm_cfstr_data_scroll_box_title
_asm_cfstr_data_scroll_box_title:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_data_scroll_box_title
	.quad 15

.p2align 3
.globl _asm_cfstr_data_scroll_intro
_asm_cfstr_data_scroll_intro:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_data_scroll_intro
	.quad 73

.p2align 3
.globl _asm_cfstr_data_text_body
_asm_cfstr_data_text_body:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_data_text_body
	.quad 339

.p2align 3
.globl _asm_cfstr_data_controls_box_title
_asm_cfstr_data_controls_box_title:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_data_controls_box_title
	.quad 16

.p2align 3
.globl _asm_cfstr_data_controls_note
_asm_cfstr_data_controls_note:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_data_controls_note
	.quad 53

.p2align 3
.globl _asm_cfstr_data_stepper_label
_asm_cfstr_data_stepper_label:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_data_stepper_label
	.quad 16

.p2align 3
.globl _asm_cfstr_data_spinner_label
_asm_cfstr_data_spinner_label:
	.quad ___CFConstantStringClassReference
	.long 1992
	.space 4
	.quad _asm_cstr_data_spinner_label
	.quad 27
