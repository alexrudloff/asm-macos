; Geometry tables for the reference app.
;
; Keeping frames in one file makes the UI modules easier to read: the builders
; can focus on object creation while the layout decisions stay centralized here.
.section __TEXT,__const
.p2align 3
.globl _asm_rect_window_frame
_asm_rect_window_frame:
	.double 120.0, 120.0, 1040.0, 560.0

.p2align 3
.globl _asm_size_window_min
_asm_size_window_min:
	.double 920.0, 420.0

.p2align 3
.globl _asm_size_title_font
_asm_size_title_font:
	.double 28.0

.p2align 3
.globl _asm_size_sidebar_title_font
_asm_size_sidebar_title_font:
	.double 18.0

.p2align 3
.globl _asm_size_section_font
_asm_size_section_font:
	.double 16.0

.p2align 3
.globl _asm_value_slider_default
_asm_value_slider_default:
	.double 42.0

.p2align 3
.globl _asm_value_progress_default
_asm_value_progress_default:
	.double 68.0

.p2align 3
.globl _asm_value_stepper_max
_asm_value_stepper_max:
	.double 12.0

.p2align 3
.globl _asm_value_level_max
_asm_value_level_max:
	.double 10.0

.p2align 3
.globl _asm_value_level_current
_asm_value_level_current:
	.double 7.0

.p2align 3
.globl _asm_value_table_column_selector_width
_asm_value_table_column_selector_width:
	.double 210.0

.p2align 3
.globl _asm_value_table_column_role_width
_asm_value_table_column_role_width:
	.double 330.0

.p2align 3
.globl _asm_rect_sidebar_title
_asm_rect_sidebar_title:
	.double 28.0, 496.0, 190.0, 24.0

.p2align 3
.globl _asm_rect_sidebar_group
_asm_rect_sidebar_group:
	.double 28.0, 466.0, 190.0, 20.0

.p2align 3
.globl _asm_rect_sidebar_item_1
_asm_rect_sidebar_item_1:
	.double 28.0, 426.0, 190.0, 28.0

.p2align 3
.globl _asm_rect_sidebar_item_2
_asm_rect_sidebar_item_2:
	.double 28.0, 396.0, 190.0, 28.0

.p2align 3
.globl _asm_rect_sidebar_item_3
_asm_rect_sidebar_item_3:
	.double 28.0, 366.0, 190.0, 28.0

.p2align 3
.globl _asm_rect_sidebar_item_4
_asm_rect_sidebar_item_4:
	.double 28.0, 336.0, 190.0, 28.0

.p2align 3
.globl _asm_rect_sidebar_item_5
_asm_rect_sidebar_item_5:
	.double 28.0, 306.0, 190.0, 28.0

.p2align 3
.globl _asm_rect_sidebar_item_6
_asm_rect_sidebar_item_6:
	.double 28.0, 276.0, 190.0, 28.0

.p2align 3
.globl _asm_rect_sidebar_item_7
_asm_rect_sidebar_item_7:
	.double 28.0, 246.0, 190.0, 28.0

.p2align 3
.globl _asm_rect_sidebar_item_8
_asm_rect_sidebar_item_8:
	.double 28.0, 216.0, 190.0, 28.0

.p2align 3
.globl _asm_rect_sidebar_item_9
_asm_rect_sidebar_item_9:
	.double 28.0, 186.0, 190.0, 28.0

.p2align 3
.globl _asm_rect_sidebar_item_10
_asm_rect_sidebar_item_10:
	.double 28.0, 156.0, 190.0, 28.0

.p2align 3
.globl _asm_rect_sidebar_item_11
_asm_rect_sidebar_item_11:
	.double 28.0, 126.0, 190.0, 28.0

.p2align 3
.globl _asm_rect_sidebar_item_12
_asm_rect_sidebar_item_12:
	.double 28.0, 96.0, 190.0, 28.0

.p2align 3
.globl _asm_rect_sidebar_item_13
_asm_rect_sidebar_item_13:
	.double 28.0, 66.0, 190.0, 28.0

.p2align 3
.globl _asm_rect_sidebar_item_14
_asm_rect_sidebar_item_14:
	.double 28.0, 36.0, 190.0, 28.0

.p2align 3
.globl _asm_rect_sidebar_note
_asm_rect_sidebar_note:
	.double 28.0, 8.0, 190.0, 16.0

.p2align 3
.globl _asm_rect_title_label
_asm_rect_title_label:
	.double 280.0, 496.0, 420.0, 32.0

.p2align 3
.globl _asm_rect_subtitle_label
_asm_rect_subtitle_label:
	.double 280.0, 466.0, 700.0, 24.0

.p2align 3
.globl _asm_rect_main_section
_asm_rect_main_section:
	.double 280.0, 428.0, 220.0, 22.0

.p2align 3
.globl _asm_rect_main_note
_asm_rect_main_note:
	.double 280.0, 402.0, 700.0, 22.0

.p2align 3
.globl _asm_rect_input_field
_asm_rect_input_field:
	.double 280.0, 350.0, 430.0, 28.0

.p2align 3
.globl _asm_rect_echo_button
_asm_rect_echo_button:
	.double 728.0, 344.0, 96.0, 36.0

.p2align 3
.globl _asm_rect_count_button
_asm_rect_count_button:
	.double 836.0, 344.0, 96.0, 36.0

.p2align 3
.globl _asm_rect_reset_button
_asm_rect_reset_button:
	.double 280.0, 304.0, 110.0, 36.0

.p2align 3
.globl _asm_rect_echo_label
_asm_rect_echo_label:
	.double 280.0, 260.0, 400.0, 24.0

.p2align 3
.globl _asm_rect_count_label
_asm_rect_count_label:
	.double 280.0, 228.0, 400.0, 24.0

.p2align 3
.globl _asm_rect_hint_1
_asm_rect_hint_1:
	.double 280.0, 172.0, 400.0, 24.0

.p2align 3
.globl _asm_rect_hint_2
_asm_rect_hint_2:
	.double 280.0, 146.0, 400.0, 24.0

.p2align 3
.globl _asm_rect_footer
_asm_rect_footer:
	.double 280.0, 88.0, 400.0, 24.0

.p2align 3
.globl _asm_rect_controls_title
_asm_rect_controls_title:
	.double 280.0, 350.0, 220.0, 22.0

.p2align 3
.globl _asm_rect_controls_note
_asm_rect_controls_note:
	.double 280.0, 326.0, 420.0, 22.0

.p2align 3
.globl _asm_rect_checkbox
_asm_rect_checkbox:
	.double 280.0, 286.0, 180.0, 24.0

.p2align 3
.globl _asm_rect_slider
_asm_rect_slider:
	.double 280.0, 250.0, 220.0, 24.0

.p2align 3
.globl _asm_rect_progress
_asm_rect_progress:
	.double 280.0, 214.0, 220.0, 20.0

.p2align 3
.globl _asm_rect_popup
_asm_rect_popup:
	.double 280.0, 176.0, 180.0, 26.0

.p2align 3
.globl _asm_rect_radio_primary
_asm_rect_radio_primary:
	.double 280.0, 140.0, 180.0, 22.0

.p2align 3
.globl _asm_rect_radio_secondary
_asm_rect_radio_secondary:
	.double 280.0, 114.0, 180.0, 22.0

.p2align 3
.globl _asm_rect_level_label
_asm_rect_level_label:
	.double 280.0, 82.0, 180.0, 20.0

.p2align 3
.globl _asm_rect_level_indicator
_asm_rect_level_indicator:
	.double 280.0, 54.0, 220.0, 18.0

.p2align 3
.globl _asm_rect_fields_title
_asm_rect_fields_title:
	.double 280.0, 350.0, 220.0, 22.0

.p2align 3
.globl _asm_rect_fields_note
_asm_rect_fields_note:
	.double 280.0, 326.0, 420.0, 22.0

.p2align 3
.globl _asm_rect_search_field
_asm_rect_search_field:
	.double 280.0, 286.0, 260.0, 28.0

.p2align 3
.globl _asm_rect_secure_field
_asm_rect_secure_field:
	.double 280.0, 248.0, 260.0, 28.0

.p2align 3
.globl _asm_rect_segmented
_asm_rect_segmented:
	.double 280.0, 210.0, 260.0, 28.0

.p2align 3
.globl _asm_rect_pickers_title
_asm_rect_pickers_title:
	.double 280.0, 350.0, 220.0, 22.0

.p2align 3
.globl _asm_rect_pickers_note
_asm_rect_pickers_note:
	.double 280.0, 326.0, 460.0, 22.0

.p2align 3
.globl _asm_rect_pickers_date_label
_asm_rect_pickers_date_label:
	.double 280.0, 286.0, 120.0, 20.0

.p2align 3
.globl _asm_rect_pickers_date
_asm_rect_pickers_date:
	.double 420.0, 278.0, 220.0, 28.0

.p2align 3
.globl _asm_rect_pickers_color_label
_asm_rect_pickers_color_label:
	.double 280.0, 242.0, 120.0, 20.0

.p2align 3
.globl _asm_rect_pickers_color
_asm_rect_pickers_color:
	.double 420.0, 234.0, 60.0, 30.0

.p2align 3
.globl _asm_rect_pickers_combo_label
_asm_rect_pickers_combo_label:
	.double 280.0, 198.0, 120.0, 20.0

.p2align 3
.globl _asm_rect_pickers_combo
_asm_rect_pickers_combo:
	.double 420.0, 190.0, 220.0, 26.0

.p2align 3
.globl _asm_rect_dialogs_title
_asm_rect_dialogs_title:
	.double 280.0, 350.0, 220.0, 22.0

.p2align 3
.globl _asm_rect_dialogs_note
_asm_rect_dialogs_note:
	.double 280.0, 326.0, 520.0, 22.0

.p2align 3
.globl _asm_rect_dialogs_alert_button
_asm_rect_dialogs_alert_button:
	.double 280.0, 270.0, 120.0, 36.0

.p2align 3
.globl _asm_rect_dialogs_open_button
_asm_rect_dialogs_open_button:
	.double 412.0, 270.0, 120.0, 36.0

.p2align 3
.globl _asm_rect_dialogs_save_button
_asm_rect_dialogs_save_button:
	.double 544.0, 270.0, 120.0, 36.0

.p2align 3
.globl _asm_rect_dialogs_info_1
_asm_rect_dialogs_info_1:
	.double 280.0, 220.0, 520.0, 22.0

.p2align 3
.globl _asm_rect_dialogs_info_2
_asm_rect_dialogs_info_2:
	.double 280.0, 194.0, 520.0, 22.0

.p2align 3
.globl _asm_rect_data_title
_asm_rect_data_title:
	.double 280.0, 350.0, 220.0, 22.0

.p2align 3
.globl _asm_rect_data_note
_asm_rect_data_note:
	.double 280.0, 326.0, 620.0, 22.0

.p2align 3
.globl _asm_rect_data_scroll_box
_asm_rect_data_scroll_box:
	.double 280.0, 116.0, 430.0, 190.0

.p2align 3
.globl _asm_rect_data_controls_box
_asm_rect_data_controls_box:
	.double 730.0, 116.0, 190.0, 190.0

.p2align 3
.globl _asm_rect_data_scroll_intro
_asm_rect_data_scroll_intro:
	.double 16.0, 146.0, 390.0, 24.0

.p2align 3
.globl _asm_rect_data_scroll_view
_asm_rect_data_scroll_view:
	.double 16.0, 16.0, 390.0, 122.0

.p2align 3
.globl _asm_rect_data_text_view
_asm_rect_data_text_view:
	.double 0.0, 0.0, 390.0, 260.0

.p2align 3
.globl _asm_rect_data_controls_note
_asm_rect_data_controls_note:
	.double 16.0, 146.0, 150.0, 24.0

.p2align 3
.globl _asm_rect_data_stepper_label
_asm_rect_data_stepper_label:
	.double 16.0, 104.0, 130.0, 20.0

.p2align 3
.globl _asm_rect_data_stepper
_asm_rect_data_stepper:
	.double 16.0, 72.0, 110.0, 26.0

.p2align 3
.globl _asm_rect_data_spinner_label
_asm_rect_data_spinner_label:
	.double 16.0, 36.0, 150.0, 20.0

.p2align 3
.globl _asm_rect_data_spinner
_asm_rect_data_spinner:
	.double 16.0, 8.0, 32.0, 32.0

.p2align 3
.globl _asm_rect_tabs_title
_asm_rect_tabs_title:
	.double 280.0, 350.0, 220.0, 22.0

.p2align 3
.globl _asm_rect_tabs_note
_asm_rect_tabs_note:
	.double 280.0, 326.0, 620.0, 22.0

.p2align 3
.globl _asm_rect_tabs_tabview
_asm_rect_tabs_tabview:
	.double 280.0, 104.0, 640.0, 202.0

.p2align 3
.globl _asm_rect_tabs_overview_root
_asm_rect_tabs_overview_root:
	.double 0.0, 0.0, 612.0, 162.0

.p2align 3
.globl _asm_rect_tabs_overview_note
_asm_rect_tabs_overview_note:
	.double 16.0, 136.0, 580.0, 20.0

.p2align 3
.globl _asm_rect_tabs_overview_scroll
_asm_rect_tabs_overview_scroll:
	.double 16.0, 12.0, 580.0, 116.0

.p2align 3
.globl _asm_rect_tabs_overview_text
_asm_rect_tabs_overview_text:
	.double 0.0, 0.0, 580.0, 220.0

.p2align 3
.globl _asm_rect_tabs_table_root
_asm_rect_tabs_table_root:
	.double 0.0, 0.0, 612.0, 162.0

.p2align 3
.globl _asm_rect_tabs_table_note
_asm_rect_tabs_table_note:
	.double 16.0, 136.0, 580.0, 20.0

.p2align 3
.globl _asm_rect_tabs_table_scroll
_asm_rect_tabs_table_scroll:
	.double 16.0, 12.0, 580.0, 116.0

.p2align 3
.globl _asm_rect_tabs_table_view
_asm_rect_tabs_table_view:
	.double 0.0, 0.0, 560.0, 116.0

.p2align 3
.globl _asm_rect_split_title
_asm_rect_split_title:
	.double 280.0, 350.0, 220.0, 22.0

.p2align 3
.globl _asm_rect_split_note
_asm_rect_split_note:
	.double 280.0, 326.0, 620.0, 22.0

.p2align 3
.globl _asm_rect_split_view
_asm_rect_split_view:
	.double 280.0, 104.0, 640.0, 202.0

.p2align 3
.globl _asm_rect_split_left_root
_asm_rect_split_left_root:
	.double 0.0, 0.0, 220.0, 202.0

.p2align 3
.globl _asm_rect_split_right_root
_asm_rect_split_right_root:
	.double 228.0, 0.0, 412.0, 202.0

.p2align 3
.globl _asm_rect_split_left_note
_asm_rect_split_left_note:
	.double 12.0, 174.0, 196.0, 18.0

.p2align 3
.globl _asm_rect_split_outline_scroll
_asm_rect_split_outline_scroll:
	.double 12.0, 12.0, 196.0, 154.0

.p2align 3
.globl _asm_rect_split_outline_view
_asm_rect_split_outline_view:
	.double 0.0, 0.0, 196.0, 154.0

.p2align 3
.globl _asm_rect_split_right_note
_asm_rect_split_right_note:
	.double 12.0, 174.0, 388.0, 18.0

.p2align 3
.globl _asm_rect_split_right_scroll
_asm_rect_split_right_scroll:
	.double 12.0, 12.0, 388.0, 154.0

.p2align 3
.globl _asm_rect_split_right_text
_asm_rect_split_right_text:
	.double 0.0, 0.0, 388.0, 250.0
