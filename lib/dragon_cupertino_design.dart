/// Cupertino-first design system shared across Dragon apps.
///
/// Contains theme tokens and presentational widgets only: no business logic,
/// no networking, no state-management dependency.
library;

// Theme & tokens
export 'src/theme/dragon_colors.dart';
export 'src/theme/dragon_radius.dart';
export 'src/theme/dragon_shadows.dart';
export 'src/theme/dragon_spacing.dart';
export 'src/theme/dragon_text_styles.dart';
export 'src/theme/dragon_theme.dart';
export 'src/tokens/dragon_tokens.dart';

// Buttons
export 'src/buttons/dragon_button_base.dart' show DragonButtonVariant;
export 'src/buttons/dragon_icon_button.dart';
export 'src/buttons/dragon_loading_button.dart';
export 'src/buttons/dragon_primary_button.dart';
export 'src/buttons/dragon_secondary_button.dart';
export 'src/buttons/dragon_text_button.dart';

// Text & icons
export 'src/icons/dragon_icon.dart';
export 'src/text/dragon_text.dart';

// Inputs
export 'src/inputs/dragon_dropdown.dart';
export 'src/inputs/dragon_search_bar.dart';
export 'src/inputs/dragon_text_field.dart';

// Layout
export 'src/layout/dragon_app_bar.dart';
export 'src/layout/dragon_avatar.dart';
export 'src/layout/dragon_bottom_nav_bar.dart';
export 'src/layout/dragon_card.dart';
export 'src/layout/dragon_divider.dart';
export 'src/layout/dragon_info_row.dart';
export 'src/layout/dragon_list_tile.dart';
export 'src/layout/dragon_refreshable_list.dart';
export 'src/layout/dragon_segmented_tabs.dart';
export 'src/layout/dragon_selectable_card.dart';
export 'src/layout/dragon_scaffold.dart';

// Feedback
export 'src/feedback/dragon_badge.dart';
export 'src/feedback/dragon_banner.dart';
export 'src/feedback/dragon_bottom_sheet.dart';
export 'src/feedback/dragon_dialog.dart';
export 'src/feedback/dragon_empty_state.dart';
export 'src/feedback/dragon_error_state.dart';
export 'src/feedback/dragon_loading.dart';
export 'src/feedback/dragon_toast.dart';

// Utils
export 'src/utils/dragon_platform.dart';
