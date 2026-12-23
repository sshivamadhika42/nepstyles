# NepStyles Color Guide

**File:** `lib/app/constants/app_colors.dart`  
**Class:** `AppColors`

NepStyles uses a premium fashion palette built around burgundy, rose gold, champagne, and warm ivory. Use the semantic color names in `AppColors` instead of writing raw color values inside widgets.

## Brand palette

| Color | Constant | Hex | Recommended use |
|---|---|---:|---|
| Burgundy | `AppColors.burgundy` / `AppColors.primary` | `#631E31` | Main brand color, primary actions, selected states |
| Dark maroon | `AppColors.maroonDark` | `#43121F` | Deep brand accents |
| Rose gold | `AppColors.roseGold` | `#D1B18A` | Premium highlights and subtle decorative accents |
| Champagne | `AppColors.champagne` | `#B8946A` | Small luxury accents |
| Warm ivory | `AppColors.warmIvory` / `AppColors.background` | `#F9F2EA` | Main page background |
| Dark wine | `AppColors.darkWine` | `#2C171E` | Main text and deep surfaces |
| Taupe | `AppColors.taupe` | `#A8969A` | Muted details |
| Sand | `AppColors.sand` | `#EBDDCB` | Soft backgrounds |

## Semantic color usage

| Constant | Use |
|---|---|
| `primary` | Primary buttons, active tabs, selected icons |
| `onPrimary` | Text and icons placed on the primary color |
| `primaryContainer` | Soft selected backgrounds and highlighted cards |
| `onPrimaryContainer` | Text/icons inside primary containers |
| `secondary` | Secondary actions and supporting emphasis |
| `onSecondary` | Content placed on secondary backgrounds |
| `secondaryContainer` | Secondary chips and soft emphasis areas |
| `tertiary` | Occasional supporting accent |
| `background` | Main app/page background |
| `surface` | Cards, dialogs, sheets and menus |
| `surfaceContainer` | Grouped sections and input backgrounds |
| `surfaceVariant` | Alternate surface areas |
| `onSurface` | Main text and headings on surfaces |
| `onSurfaceVariant` | Supporting text, descriptions and metadata |
| `outline` | Input outlines and visible borders |
| `outlineVariant` | Subtle borders |
| `divider` | Separators between sections or list items |
| `error` | Validation errors and failure states |
| `success` | Successful actions and completed states |
| `warning` | Warnings and attention states |
| `info` | Informational messages |
| `textPrimary` | Main text |
| `textSecondary` | Secondary text |
| `textDisabled` | Disabled text |
| `cardBorder` | Product/card borders |
| `listDivider` | List separators |
| `tabBackground` | Tab-bar background |
| `selectedTab` | Selected tab background |
| `selectedIcon` | Active icon color |

## Common widget mapping

| Component | Background | Foreground |
|---|---|---|
| Primary button | `primary` | `onPrimary` |
| Secondary button | `secondaryContainer` | `onSecondaryContainer` |
| Outlined button | `surface` | `primary` |
| Text button | Transparent | `primary` |
| Text field | `surface` | `onSurface` |
| Text-field hint | `surface` | `onSurfaceVariant` |
| Selected chip | `primaryContainer` | `onPrimaryContainer` |
| Unselected chip | `surfaceContainer` | `onSurfaceVariant` |
| Product card | `surface` | `onSurface` |
| Dialog / bottom sheet | `surface` | `onSurface` |
| Divider | — | `divider` |
| Error message | `errorContainer` | `onErrorContainer` |
| Success message | — | `success` |
| Product price emphasis | — | `primary` |
| Discount badge | `errorContainer` | `onErrorContainer` |

## Usage example

```dart
Container(
  color: AppColors.surface,
  child: Text(
    'New Collection',
    style: AppTextStyles.titleLarge.copyWith(
      color: AppColors.onSurface,
    ),
  ),
)
```

## Design rules

1. Use `AppColors` constants; avoid hard-coded `Color(0xFF...)` values in feature widgets.
2. Keep burgundy as the dominant brand color.
3. Use rose gold and champagne sparingly for premium details.
4. Use warm ivory for the main light-theme background.
5. Use semantic colors such as `error`, `success`, and `warning` for their intended states.
6. Use the provided dark-theme tokens when building dark mode; do not approximate dark colors manually.
7. Check text/background contrast, especially for small labels and muted text.
