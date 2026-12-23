# NepStyles Typography Guide

**File:** `lib/app/constants/app_text_styles.dart`  
**Class:** `AppTextStyles`

NepStyles uses **Playfair Display** for expressive display/headline typography and **Inter** for readable interface text.

- **Playfair Display:** display headings and selected large editorial headings.
- **Inter:** body text, product details, labels, buttons, inputs, chips, badges and navigation.

Use the predefined `AppTextStyles` styles wherever possible. Avoid creating slightly different text styles inside individual screens.

## Type scale and intended use

| Style | Recommended use |
|---|---|
| `displayLarge` | Large campaign/hero heading |
| `displayMedium` | Main home-page promotional heading |
| `displaySmall` | Featured collection heading |
| `headlineLarge` | Main page heading |
| `headlineMedium` | Screen title |
| `headlineSmall` | Section heading |
| `titleLarge` | Product-detail title or major card title |
| `titleMedium` | Product name or standard card title |
| `titleSmall` | Compact card heading |
| `bodyLarge` | Long descriptions and readable paragraphs |
| `bodyMedium` | Standard content and product details |
| `bodySmall` | Supporting descriptions |
| `labelLarge` | Important labels and primary control text |
| `labelMedium` | Form labels and standard metadata |
| `labelSmall` | Filter labels and compact metadata |
| `captionLarge` | Helper text and secondary product information |
| `captionMedium` | Ratings, dates and supporting details |
| `captionSmall` | Very compact metadata and timestamps |

## Component styles

| Style | Recommended use |
|---|---|
| `buttonLarge` | Large primary call-to-action |
| `buttonMedium` | Standard buttons |
| `buttonSmall` | Compact actions |
| `inputSmall` | Compact text input |
| `inputMedium` | Standard text input |
| `inputLarge` | Large text input |
| `input` | Default text-field content |
| `inputLabel` | Text-field label |
| `inputHint` | Placeholder/hint text |
| `chipSmall` | Compact filter/category chip |
| `chipMedium` | Standard selectable chip |
| `chipLarge` | Large selectable chip |
| `badgeSmall` | Small NEW/SALE badge |
| `badgeMedium` | Standard product/status badge |
| `badgeLarge` | Prominent promotional badge |
| `navigationLabelSmall` | Compact navigation label |
| `navigationLabelMedium` | Standard navigation label |
| `navigationLabelLarge` | Larger navigation menu label |
| `navigation` | Default navigation text |
| `navigationLabel` | Inactive navigation label |
| `navigationLabelActive` | Active navigation label |
| `overline` | Small uppercase category/eyebrow label |
| `errorSmall` | Compact validation message |
| `errorMedium` | Standard error message |
| `errorLarge` | Prominent error message |
| `error` | Default error text |
| `statusSmall` | Compact status indicator |
| `statusMedium` | Standard status text |
| `statusLarge` | Prominent status text |
| `status` | Default status text |

## Semantic aliases

Use these aliases when their meaning matches the UI:

- `pageTitle` — page-level heading.
- `sectionTitle` — section heading.
- `body` — standard body copy.
- `description` — supporting descriptive text.
- `dataLabel` — label/value metadata.
- `caption` — compact supporting text.

## Weight guidance

Use font weights to create hierarchy rather than making every text element semi-bold.

| Weight | Typical use |
|---|---|
| Regular (`w400`) | Paragraphs, descriptions, hints |
| Medium (`w500`) | Product names, labels, navigation |
| Semi-bold (`w600`) | Buttons, important titles, prices |
| Bold (`w700`) | Strong headings and major emphasis |
| Extra-bold (`w800`) | Rare, high-impact display emphasis |

## Practical examples

```dart
Text(
  'New Collection',
  style: AppTextStyles.headlineMedium,
)

Text(
  'Premium everyday essentials',
  style: AppTextStyles.bodyMedium.copyWith(
    color: AppColors.onSurfaceVariant,
  ),
)

Text(
  'NPR 2,499',
  style: AppTextStyles.titleMedium.copyWith(
    color: AppColors.primary,
  ),
)

Text(
  'ADD TO BAG',
  style: AppTextStyles.buttonMedium,
)
```

## Design rules

1. Use Playfair Display selectively; do not use it for every label or paragraph.
2. Use Inter for almost all functional interface text.
3. Use regular weight for reading text and medium weight for ordinary UI emphasis.
4. Reserve semi-bold/bold for actions, prices and important hierarchy.
5. Keep text styles consistent across screens.
6. Use `copyWith` for small contextual changes such as color, not to redefine the whole type scale.
7. Avoid using too many font sizes within one screen.
