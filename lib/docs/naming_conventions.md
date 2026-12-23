# NepStyles Dart and Flutter Naming Conventions

This guide defines the naming conventions for the NepStyles Flutter project.

## 1. General Dart naming

| Item | Convention | Example |
|---|---|---|
| Files and folders | `snake_case` | `product_details_screen.dart` |
| Classes | `UpperCamelCase` | `ProductDetailsScreen` |
| Enums | `UpperCamelCase` | `OrderStatus` |
| Enum values | `lowerCamelCase` | `inProgress` |
| Variables | `lowerCamelCase` | `selectedProduct` |
| Methods/functions | `lowerCamelCase` | `loadProducts()` |
| Constants | `lowerCamelCase` | `defaultPageSize` |
| Private members | Leading underscore | `_selectedIndex` |
| Named parameters | `lowerCamelCase` | `required this.productId` |
| Extensions | `UpperCamelCase` | `StringExtensions` |
| Typedefs | `UpperCamelCase` | `ProductJson` |

## 2. File naming

Use lowercase `snake_case` for every Dart file. Do not use spaces, hyphens, or PascalCase in filenames.

Recommended examples:

```text
app_colors.dart
app_sizes.dart
app_text_styles.dart
app_theme.dart
product_card.dart
product_details_screen.dart
product_repository.dart
get_products_cubit.dart
get_products_state.dart
```

Avoid:

```text
AppColors.dart
app-colors.dart
ProductCard.dart
product card.dart
```

## 3. Class and widget naming

Use `UpperCamelCase` for classes. Add a clear role suffix where it improves clarity.

```dart
class ProductDetailsScreen extends StatelessWidget {}

class ProductCard extends StatelessWidget {}

class ProductRepository {}

class GetProductsCubit extends Cubit<GetProductsState> {}
```

Common suffixes:

- Screen/page: `Screen` or `Page`
- Reusable UI: `Widget` only when it adds clarity; otherwise use the component name, such as `ProductCard`
- State management: `Cubit`, `Bloc`, `State`, `Event`
- Data layer: `Repository`, `DataSource`, `Service`
- Models: `Model` or a domain-specific name such as `Product`
- Helpers: `Helper` or a specific responsibility name

Avoid vague names such as `MyWidget`, `CommonClass`, `Data1`, or `TestScreen` in production code.

## 4. Constants and design-system naming

Keep design-system files under:

```text
lib/
  app/
    constants/
      app_colors.dart
      app_sizes.dart
      app_text_styles.dart
    theme/
      app_theme.dart
```

Use one class per design-system responsibility:

```dart
class AppColors {}
class AppSizes {}
class AppTextStyles {}
class AppTheme {}
```

Use `lowerCamelCase` for constant members in Dart:

```dart
static const double pagePadding = 16;
static const double cardRadius = 12;
static const int defaultPageSize = 20;
```

Do not use `ALL_CAPS` for Dart constants. That convention is common in some other languages, not standard Dart style.

## 5. Feature-based folder naming

Organize feature code by feature, then by responsibility. Example:

```text
lib/
  app/
    constants/
    theme/
    routes/
  core/
    network/
    errors/
    utils/
    widgets/
  features/
    products/
      data/
        datasources/
        models/
        repositories/
      domain/
        entities/
        repositories/
        usecases/
      presentation/
        cubit/
        screens/
        widgets/
    cart/
    checkout/
    profile/
```

Use plural folder names for collections of related files where appropriate, such as `screens`, `widgets`, `models`, and `datasources`.

## 6. Boolean naming

Use names that read naturally as true/false questions:

```dart
bool isLoading = false;
bool hasDiscount = false;
bool canCheckout = true;
bool shouldShowBadge = false;
```

Avoid unclear names such as `loading`, `discount`, or `check` when the variable represents a boolean.

## 7. Private members

Prefix implementation details that should remain private to a Dart library with `_`:

```dart
int _selectedIndex = 0;

void _updateSelection() {}
```

Do not prefix public APIs with an underscore.

## 8. Imports

Use package imports for project files when appropriate and keep imports organized:

```dart
import 'package:flutter/material.dart';
import 'package:nepstyles/app/constants/app_colors.dart';
import 'package:nepstyles/app/constants/app_text_styles.dart';
```

Avoid importing the same file through multiple path styles in the same project.

## 9. Naming checklist

Before committing code, check:

- [ ] Dart filenames use `snake_case`.
- [ ] Classes and enums use `UpperCamelCase`.
- [ ] Variables, methods and constants use `lowerCamelCase`.
- [ ] Private members start with `_`.
- [ ] Boolean names use clear prefixes such as `is`, `has`, `can` or `should`.
- [ ] Names describe the responsibility and avoid vague abbreviations.
- [ ] Folder names are consistent and lowercase.
- [ ] Design tokens are accessed through `AppColors`, `AppSizes` and `AppTextStyles`.
