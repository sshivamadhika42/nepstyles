// import 'dart:async';

// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:material_ui/material_ui.dart';
// import 'package:nepstyles/app/constants/app_sizes.dart';
// import 'package:nepstyles/app/shared/widgets/custom_loading_widget/custom_loading_widget.dart';
// import 'package:nepstyles/app/theme/app_text_styles.dart';

// class CustomTextFormFieldAndDropdownAndFilteredWidget<T>
//     extends StatefulWidget {
//   const CustomTextFormFieldAndDropdownAndFilteredWidget({
//     super.key,

//     // TEXT FIELD
//     this.controller,
//     this.autovalidateMode = AutovalidateMode.disabled,
//     this.focusNode,
//     this.labelText,
//     this.hintText,
//     this.onTap,
//     this.prefixIcon,
//     this.suffixIcon,
//     this.onSuffixPressed,
//     this.onPrefixPressed,
//     this.obscureText = false,
//     this.keyboardType,
//     this.textInputAction,
//     this.validator,
//     this.onChanged,
//     this.onFieldSubmitted,
//     this.enabled = true,
//     this.readOnly = false,
//     this.maxLines = 1,
//     this.minLines,
//     this.maxLength,
//     this.textCapitalization = TextCapitalization.none,
//     this.autofocus = false,
//     this.verticalPadding,
//     this.horizontalPadding,

//     // INPUT DECORATION
//     this.decoration,

//     this.filled = true,
//     this.border,
//     this.enabledBorder,
//     this.focusedBorder,
//     this.errorBorder,
//     this.focusedErrorBorder,
//     this.disabledBorder,
//     this.cursorColor,
//     this.cursorErrorColor,
//     this.hintStyle,
//     this.labelStyle,
//     this.errorStyle,
//     this.contentPadding,
//     this.floatingLabelBehavior,
//     this.alignLabelWithHint,
//     this.isDense,
//     this.prefix,
//     this.suffix,
//     this.prefixText,
//     this.suffixText,
//     this.counterText,
//     this.helperText,
//     this.helperStyle,
//     this.prefixStyle,
//     this.suffixStyle,
//     this.constraints,

//     // DECORATION COLORS
//     this.hintColor,
//     this.labelColor,
//     this.fillColor,
//     this.prefixIconColor,
//     this.suffixIconColor,
//     this.borderColor,
//     this.enabledBorderColor,
//     this.focusedBorderColor,
//     this.errorBorderColor,
//     this.focusedErrorBorderColor,
//     this.disabledBorderColor,
//     this.errorColor,
//     this.helperColor,
//     this.prefixColor,
//     this.suffixColor,
//     this.counterColor,

//     // DROPDOWN
//     this.items,
//     this.itemLabel,
//     this.onSelected,
//     this.filterEnabled = true,
//     this.showDropdownOnTap = true,
//     this.maxDropdownHeight,
//     this.emptyText = 'No results found',

//     // ASYNC SEARCH
//     this.onSearch,
//     this.isLoading = false,
//     this.debounceDuration = const Duration(milliseconds: 400),

//     // DROPDOWN STYLING
//     this.dropdownColor,
//     this.dropdownBorderColor,
//     this.dropdownBorderRadius,
//     this.dropdownItemPadding,
//     this.dropdownItemTextStyle,
//   });

//   final TextEditingController? controller;
//   final FocusNode? focusNode;
//   final AutovalidateMode autovalidateMode;

//   final String? labelText;
//   final String? hintText;

//   final VoidCallback? onTap;

//   final Widget? prefixIcon;
//   final Widget? suffixIcon;

//   final VoidCallback? onSuffixPressed;
//   final VoidCallback? onPrefixPressed;

//   final bool obscureText;

//   final TextInputType? keyboardType;
//   final TextInputAction? textInputAction;

//   final String? Function(String?)? validator;

//   final ValueChanged<String>? onChanged;
//   final ValueChanged<String>? onFieldSubmitted;

//   final bool enabled;
//   final bool readOnly;
//   final bool autofocus;

//   final int maxLines;
//   final int? minLines;
//   final int? maxLength;

//   final TextCapitalization textCapitalization;

//   final double? verticalPadding;
//   final double? horizontalPadding;

//   // INPUT DECORATION
//   final InputDecoration? decoration;

//   final bool filled;

//   final InputBorder? border;
//   final InputBorder? enabledBorder;
//   final InputBorder? focusedBorder;
//   final InputBorder? errorBorder;
//   final InputBorder? focusedErrorBorder;
//   final InputBorder? disabledBorder;

//   final TextStyle? hintStyle;
//   final TextStyle? labelStyle;
//   final TextStyle? errorStyle;
//   final TextStyle? helperStyle;
//   final TextStyle? prefixStyle;
//   final TextStyle? suffixStyle;

//   final EdgeInsetsGeometry? contentPadding;

//   final FloatingLabelBehavior? floatingLabelBehavior;
//   final bool? alignLabelWithHint;
//   final bool? isDense;

//   final Widget? prefix;
//   final Widget? suffix;

//   final String? prefixText;
//   final String? suffixText;
//   final String? counterText;
//   final String? helperText;

//   final BoxConstraints? constraints;

//   // DECORATION COLORS
//   final Color? hintColor;
//   final Color? labelColor;
//   final Color? fillColor;

//   final Color? prefixIconColor;
//   final Color? suffixIconColor;

//   final Color? borderColor;
//   final Color? enabledBorderColor;
//   final Color? focusedBorderColor;
//   final Color? errorBorderColor;
//   final Color? focusedErrorBorderColor;
//   final Color? disabledBorderColor;

//   final Color? errorColor;
//   final Color? helperColor;
//   final Color? prefixColor;
//   final Color? suffixColor;
//   final Color? counterColor;
//   final Color? cursorColor;
//   final Color? cursorErrorColor;

//   // DROPDOWN PARAMETERS
//   final List<T>? items;
//   final String Function(T item)? itemLabel;
//   final ValueChanged<T>? onSelected;
//   final bool filterEnabled;
//   final bool showDropdownOnTap;
//   final double? maxDropdownHeight;
//   final String? emptyText;

//   // ASYNC SEARCH PARAMETERS
//   final ValueChanged<String>? onSearch;
//   final bool isLoading;
//   final Duration debounceDuration;

//   // DROPDOWN STYLING PARAMETERS
//   final Color? dropdownColor;
//   final Color? dropdownBorderColor;
//   final double? dropdownBorderRadius;
//   final EdgeInsetsGeometry? dropdownItemPadding;
//   final TextStyle? dropdownItemTextStyle;

//   @override
//   State<CustomTextFormFieldAndDropdownAndFilteredWidget<T>> createState() =>
//       _CustomTextFormFieldAndDropdownAndFilteredWidgetState<T>();
// }

// class _CustomTextFormFieldAndDropdownAndFilteredWidgetState<T>
//     extends State<CustomTextFormFieldAndDropdownAndFilteredWidget<T>> {
//   late FocusNode _focusNode;

//   List<T> _filteredItems = [];

//   bool _isDropdownVisible = false;
//   bool _isSearching = false;

//   Timer? _debounce;

//   int _searchVersion = 0;

//   @override
//   void initState() {
//     super.initState();

//     _focusNode = widget.focusNode ?? FocusNode();

//     _updateFilteredItems();

//     _focusNode.addListener(_handleFocusChange);
//   }

//   @override
//   void didUpdateWidget(
//     covariant CustomTextFormFieldAndDropdownAndFilteredWidget<T> oldWidget,
//   ) {
//     super.didUpdateWidget(oldWidget);

//     if (oldWidget.focusNode != widget.focusNode) {
//       _focusNode.removeListener(_handleFocusChange);

//       if (oldWidget.focusNode == null) {
//         _focusNode.dispose();
//       }

//       _focusNode = widget.focusNode ?? FocusNode();

//       _focusNode.addListener(_handleFocusChange);
//     }

//     if (oldWidget.items != widget.items ||
//         oldWidget.itemLabel != widget.itemLabel ||
//         oldWidget.filterEnabled != widget.filterEnabled) {
//       _updateFilteredItems();

//       if (_focusNode.hasFocus && widget.enabled && widget.itemLabel != null) {
//         _isDropdownVisible = true;
//       }
//     }

//     if (oldWidget.isLoading != widget.isLoading) {
//       _isSearching = false;
//     }
//   }

//   void _updateFilteredItems() {
//     final items = widget.items ?? [];
//     final query = widget.controller?.text.trim().toLowerCase() ?? '';

//     if (!widget.filterEnabled || query.isEmpty || widget.itemLabel == null) {
//       _filteredItems = List<T>.from(items);
//       return;
//     }

//     _filteredItems = items.where((item) {
//       final label = widget.itemLabel!(item).trim().toLowerCase();
//       return label.contains(query);
//     }).toList();
//   }

//   @override
//   void dispose() {
//     _debounce?.cancel();

//     _focusNode.removeListener(_handleFocusChange);

//     if (widget.focusNode == null) {
//       _focusNode.dispose();
//     }

//     super.dispose();
//   }

//   void _handleFocusChange() {
//     if (!mounted) return;

//     if (_focusNode.hasFocus) {
//       _filterItems(widget.controller?.text ?? '');
//     }

//     setState(() {
//       _isDropdownVisible =
//           _focusNode.hasFocus && widget.enabled && widget.itemLabel != null;
//     });
//   }

//   void _filterItems(String value) {
//     final items = widget.items ?? [];
//     final query = value.trim().toLowerCase();

//     final results =
//         !widget.filterEnabled || query.isEmpty || widget.itemLabel == null
//         ? List<T>.from(items)
//         : items.where((item) {
//             final label = widget.itemLabel!(item).trim().toLowerCase();
//             return label.contains(query);
//           }).toList();

//     if (!mounted) return;

//     setState(() {
//       _filteredItems = results;
//     });
//   }

//   void _handleChanged(String value) {
//     final query = value.trim();

//     _debounce?.cancel();

//     _filterItems(value);
//     widget.onChanged?.call(value);

//     if (!mounted) return;

//     setState(() {
//       _isDropdownVisible = widget.enabled && widget.itemLabel != null;
//       _isSearching = widget.onSearch != null;
//     });

//     if (widget.onSearch == null) return;

//     final currentVersion = ++_searchVersion;

//     if (query.isEmpty) {
//       widget.onSearch!('');
//       return;
//     }

//     _debounce = Timer(widget.debounceDuration, () {
//       if (!mounted || currentVersion != _searchVersion) return;

//       widget.onSearch!(query);
//     });
//   }

//   void _selectItem(T item) {
//     if (widget.itemLabel == null) return;

//     final label = widget.itemLabel!(item);

//     _debounce?.cancel();
//     _searchVersion++;

//     widget.controller?.text = label;
//     widget.onSelected?.call(item);

//     _focusNode.unfocus();

//     if (!mounted) return;

//     setState(() {
//       _isDropdownVisible = false;
//       _isSearching = false;
//       _filteredItems = List<T>.from(widget.items ?? []);
//     });
//   }

//   void _handleTap() {
//     widget.onTap?.call();

//     if (!widget.showDropdownOnTap ||
//         !widget.enabled ||
//         widget.itemLabel == null) {
//       return;
//     }

//     _filterItems(widget.controller?.text ?? '');

//     setState(() {
//       _isDropdownVisible = true;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final colorScheme = theme.colorScheme;

//     return Column(
//       mainAxisSize: MainAxisSize.min,
//       crossAxisAlignment: CrossAxisAlignment.stretch,
//       children: [
//         TextFormField(
//           controller: widget.controller,
//           autovalidateMode: AutovalidateMode.onUserInteraction,
//           focusNode: _focusNode,
//           cursorColor: widget.cursorColor,
//           cursorErrorColor: widget.cursorErrorColor,
//           obscureText: widget.obscureText,
//           keyboardType: widget.keyboardType,
//           textInputAction: widget.textInputAction,
//           validator: widget.validator,
//           onChanged: _handleChanged,
//           onTap: _handleTap,
//           onFieldSubmitted: widget.onFieldSubmitted,
//           enabled: widget.enabled,
//           readOnly: widget.readOnly,
//           autofocus: widget.autofocus,
//           maxLines: widget.obscureText ? 1 : widget.maxLines,
//           minLines: widget.minLines,
//           maxLength: widget.maxLength,
//           textCapitalization: widget.textCapitalization,
//           style: AppTextStyles.bodyMedium.copyWith(
//             color: colorScheme.onSurface,
//           ),

//           decoration: (widget.decoration ?? const InputDecoration()).copyWith(
//             labelText: widget.labelText,
//             hintText: widget.hintText,

//             hintStyle:
//                 widget.hintStyle ??
//                 AppTextStyles.bodySmall.copyWith(
//                   fontSize: 15.sp,
//                   color: widget.hintColor,
//                 ),

//             labelStyle:
//                 widget.labelStyle ??
//                 AppTextStyles.labelLarge.copyWith(color: widget.labelColor),

//             prefixIcon: widget.prefixIcon != null
//                 ? IconButton(
//                     onPressed: widget.onPrefixPressed,
//                     style: IconButton.styleFrom(
//                       overlayColor: Colors.transparent,
//                       splashFactory: NoSplash.splashFactory,
//                     ),
//                     icon: widget.prefixIcon!,
//                     color: widget.prefixIconColor,
//                   )
//                 : null,

//             suffixIcon: widget.suffixIcon != null
//                 ? IconButton(
//                     onPressed: widget.onSuffixPressed,
//                     style: IconButton.styleFrom(
//                       overlayColor: Colors.transparent,
//                       splashFactory: NoSplash.splashFactory,
//                     ),
//                     icon: widget.suffixIcon!,
//                     color: widget.suffixIconColor,
//                   )
//                 : null,

//             prefix: widget.prefix,
//             suffix: widget.suffix,
//             prefixText: widget.prefixText,
//             suffixText: widget.suffixText,

//             filled: widget.filled,
//             fillColor: widget.fillColor,

//             contentPadding:
//                 widget.contentPadding ??
//                 EdgeInsets.symmetric(
//                   horizontal:
//                       widget.horizontalPadding ?? AppSizes.horizontalPadding,
//                   vertical: widget.verticalPadding ?? AppSizes.verticalPadding,
//                 ),

//             // DEFAULT BORDER
//             border:
//                 widget.border ??
//                 OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(AppSizes.radius14),
//                   borderSide: BorderSide(
//                     color:
//                         widget.borderColor ??
//                         widget.enabledBorderColor ??
//                         Colors.transparent,
//                     width: AppSizes.w1,
//                   ),
//                 ),

//             // ENABLED BORDER
//             enabledBorder:
//                 widget.enabledBorder ??
//                 OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(AppSizes.radius14),
//                   borderSide: BorderSide(
//                     color: widget.enabledBorderColor ?? Colors.transparent,
//                     width: AppSizes.w1,
//                   ),
//                 ),

//             // FOCUSED BORDER
//             focusedBorder:
//                 widget.focusedBorder ??
//                 OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(AppSizes.radius14),
//                   borderSide: BorderSide(
//                     color:
//                         widget.focusedBorderColor ??
//                         widget.enabledBorderColor ??
//                         Colors.transparent,
//                     width: AppSizes.w1,
//                   ),
//                 ),

//             // ERROR BORDER
//             errorBorder:
//                 widget.errorBorder ??
//                 OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(AppSizes.radius14),
//                   borderSide: BorderSide(
//                     color:
//                         widget.errorBorderColor ??
//                         widget.enabledBorderColor ??
//                         Colors.transparent,
//                     width: AppSizes.w1,
//                   ),
//                 ),

//             // FOCUSED ERROR BORDER
//             focusedErrorBorder:
//                 widget.focusedErrorBorder ??
//                 OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(AppSizes.radius14),
//                   borderSide: BorderSide(
//                     color:
//                         widget.focusedErrorBorderColor ??
//                         widget.focusedBorderColor ??
//                         widget.enabledBorderColor ??
//                         Colors.transparent,
//                     width: AppSizes.w1,
//                   ),
//                 ),

//             // DISABLED BORDER
//             disabledBorder:
//                 widget.disabledBorder ??
//                 OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(AppSizes.radius14),
//                   borderSide: BorderSide(
//                     color:
//                         widget.disabledBorderColor ??
//                         widget.enabledBorderColor ??
//                         Colors.transparent,
//                     width: AppSizes.w1,
//                   ),
//                 ),
//             errorStyle:
//                 widget.errorStyle ??
//                 AppTextStyles.labelSmall.copyWith(
//                   fontSize: AppSizes.icon10,
//                   height: AppSizes.h1,
//                   color: widget.errorColor,
//                   fontWeight: FontWeight.w400,
//                 ),

//             helperText: widget.helperText,
//             helperStyle:
//                 widget.helperStyle?.copyWith(color: widget.helperColor) ??
//                 (widget.helperColor != null
//                     ? AppTextStyles.bodySmall.copyWith(
//                         color: widget.helperColor,
//                       )
//                     : null),

//             prefixStyle:
//                 widget.prefixStyle?.copyWith(color: widget.prefixColor) ??
//                 (widget.prefixColor != null
//                     ? AppTextStyles.bodyMedium.copyWith(
//                         color: widget.prefixColor,
//                       )
//                     : null),

//             suffixStyle:
//                 widget.suffixStyle?.copyWith(color: widget.suffixColor) ??
//                 (widget.suffixColor != null
//                     ? AppTextStyles.bodyMedium.copyWith(
//                         color: widget.suffixColor,
//                       )
//                     : null),

//             counterText: widget.counterText,
//             counterStyle: widget.counterColor != null
//                 ? AppTextStyles.bodySmall.copyWith(color: widget.counterColor)
//                 : null,

//             floatingLabelBehavior: widget.floatingLabelBehavior,
//             alignLabelWithHint: widget.alignLabelWithHint,
//             isDense: widget.isDense,
//             constraints: widget.constraints,
//           ),

//           // decoration: InputDecoration(
//           //   labelText: widget.labelText,
//           //   hintText: widget.hintText,

//           //   hintStyle: AppTextStyles.bodySmall.copyWith(
//           //     fontSize: 15.sp,
//           //     color: colorScheme.onSurfaceVariant.withValues(alpha: 0.6),
//           //   ),

//           //   labelStyle: AppTextStyles.labelLarge.copyWith(
//           //     color: colorScheme.onSurfaceVariant,
//           //   ),

//           //   prefixIcon: widget.prefixIcon != null
//           //       ? IconButton(
//           //           onPressed: widget.onPrefixPressed,
//           //           style: IconButton.styleFrom(
//           //             overlayColor: Colors.transparent,
//           //             splashFactory: NoSplash.splashFactory,
//           //           ),
//           //           icon: widget.prefixIcon!,
//           //         )
//           //       : null,

//           //   suffixIcon: widget.suffixIcon != null
//           //       ? IconButton(
//           //           onPressed: widget.onSuffixPressed,
//           //           style: IconButton.styleFrom(
//           //             overlayColor: Colors.transparent,
//           //             splashFactory: NoSplash.splashFactory,
//           //           ),
//           //           icon: widget.suffixIcon!,
//           //         )
//           //       : null,

//           //   filled: true,
//           //   fillColor:  Colors.transparent,

//           //   contentPadding: EdgeInsets.symmetric(
//           //     horizontal:
//           //         widget.horizontalPadding ?? AppSizes.horizontalPadding,
//           //     vertical: widget.verticalPadding ?? AppSizes.verticalPadding,
//           //   ),

//           //   border: OutlineInputBorder(
//           //     borderRadius: BorderRadius.circular(AppSizes.radius8),
//           //     borderSide: BorderSide(
//           //       color: colorScheme.outline,
//           //       width: AppSizes.w1,
//           //     ),
//           //   ),

//           //   enabledBorder: OutlineInputBorder(
//           //     borderRadius: BorderRadius.circular(AppSizes.radius8),
//           //     borderSide: BorderSide(
//           //       color: colorScheme.outline.withValues(alpha: 0.3),
//           //       width: AppSizes.w1,
//           //     ),
//           //   ),

//           //   focusedBorder: OutlineInputBorder(
//           //     borderRadius: BorderRadius.circular(AppSizes.radius8),
//           //     borderSide: BorderSide(
//           //       color: colorScheme.primary,
//           //       width: AppSizes.w2,
//           //     ),
//           //   ),

//           //   errorBorder: OutlineInputBorder(
//           //     borderRadius: BorderRadius.circular(AppSizes.radius8),
//           //     borderSide: BorderSide(
//           //       color: colorScheme.error,
//           //       width: AppSizes.w1,
//           //     ),
//           //   ),

//           //   errorStyle: AppTextStyles.labelSmall.copyWith(
//           //     fontSize: AppSizes.icon10,
//           //     height: AppSizes.h1,
//           //     color: colorScheme.error,
//           //     fontWeight: FontWeight.w400,
//           //   ),

//           //   focusedErrorBorder: OutlineInputBorder(
//           //     borderRadius: BorderRadius.circular(AppSizes.radius8),
//           //     borderSide: BorderSide(
//           //       color: colorScheme.error,
//           //       width: AppSizes.w2,
//           //     ),
//           //   ),
//           // ),
//         ),

//         if (_isDropdownVisible)
//           Container(
//             margin: EdgeInsets.only(top: AppSizes.p4),
//             padding: EdgeInsets.symmetric(horizontal: AppSizes.p8),
//             constraints: BoxConstraints(
//               maxHeight: widget.maxDropdownHeight ?? AppSizes.h200,
//             ),
//             decoration: BoxDecoration(
//               color: widget.dropdownColor ?? colorScheme.surface,
//               borderRadius: BorderRadius.circular(
//                 widget.dropdownBorderRadius ?? AppSizes.radius8,
//               ),
//               border: Border.all(
//                 color:
//                     widget.dropdownBorderColor ??
//                     colorScheme.outline.withValues(alpha: 0.3),
//               ),
//             ),

//             child: widget.isLoading || _isSearching
//                 ? Padding(
//                     padding: EdgeInsets.all(AppSizes.p8),
//                     child: CustomLoadingWidget(
//                       animationSize: 50.w,
//                       textStyle: AppTextStyles.captionSmall.copyWith(
//                         color: colorScheme.onSurfaceVariant,
//                       ),
//                     ),
//                   )
//                 : _filteredItems.isEmpty
//                 ? Padding(
//                     padding: EdgeInsets.all(AppSizes.p8),
//                     child: Text(
//                       widget.emptyText ?? 'No results found',
//                       style:
//                           widget.dropdownItemTextStyle ??
//                           AppTextStyles.bodyMedium.copyWith(
//                             color: colorScheme.onSurface,
//                           ),
//                     ),
//                   )
//                 : ListView.separated(
//                     shrinkWrap: true,
//                     padding: EdgeInsets.zero,
//                     itemCount: _filteredItems.length,
//                     separatorBuilder: (_, _) {
//                       return Divider(
//                         height: AppSizes.h1,
//                         color: colorScheme.outline.withValues(alpha: 0.2),
//                       );
//                     },
//                     itemBuilder: (context, index) {
//                       final item = _filteredItems[index];

//                       if (widget.itemLabel == null) {
//                         return const SizedBox.shrink();
//                       }

//                       final label = widget.itemLabel!(item);

//                       return GestureDetector(
//                         onTap: () => _selectItem(item),
//                         child: Padding(
//                           padding:
//                               widget.dropdownItemPadding ??
//                               EdgeInsets.symmetric(
//                                 horizontal: AppSizes.p8,
//                                 vertical: AppSizes.p8,
//                               ),
//                           child: Text(
//                             label,
//                             style:
//                                 widget.dropdownItemTextStyle ??
//                                 AppTextStyles.captionSmall.copyWith(
//                                   color: colorScheme.onSurface,
//                                 ),
//                           ),
//                         ),
//                       );
//                     },
//                   ),
//           ),
//       ],
//     );
//   }
// }

import 'dart:async';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nepstyles/app/constants/app_sizes.dart';
import 'package:nepstyles/app/shared/widgets/custom_loading_widget/custom_loading_widget.dart';
import 'package:nepstyles/app/theme/app_text_styles.dart';

class CustomTextFormFieldAndDropdownAndFilteredWidget<T>
    extends StatefulWidget {
  const CustomTextFormFieldAndDropdownAndFilteredWidget({
    super.key,

    // TEXT FIELD
    this.controller,
    this.autovalidateMode = AutovalidateMode.disabled,
    this.focusNode,
    this.labelText,
    this.hintText,
    this.onTap,
    this.prefixIcon,
    this.suffixIcon,
    this.onSuffixPressed,
    this.onPrefixPressed,
    this.obscureText = false,
    this.keyboardType,
    this.textInputAction,
    this.validator,
    this.onChanged,
    this.onFieldSubmitted,
    this.enabled = true,
    this.readOnly = false,
    this.maxLines = 1,
    this.minLines,
    this.maxLength,
    this.textCapitalization = TextCapitalization.none,
    this.autofocus = false,
    this.verticalPadding,
    this.horizontalPadding,

    // INPUT DECORATION
    this.decoration,
    this.filled = true,
    this.border,
    this.enabledBorder,
    this.focusedBorder,
    this.errorBorder,
    this.focusedErrorBorder,
    this.disabledBorder,
    this.cursorColor,
    this.cursorErrorColor,
    this.hintStyle,
    this.labelStyle,
    this.errorStyle,
    this.contentPadding,
    this.floatingLabelBehavior,
    this.alignLabelWithHint,
    this.isDense,
    this.prefix,
    this.suffix,
    this.prefixText,
    this.suffixText,
    this.counterText,
    this.helperText,
    this.helperStyle,
    this.prefixStyle,
    this.suffixStyle,
    this.constraints,

    // DECORATION COLORS
    this.hintColor,
    this.labelColor,
    this.fillColor,
    this.prefixIconColor,
    this.suffixIconColor,
    this.borderColor,
    this.enabledBorderColor,
    this.focusedBorderColor,
    this.errorBorderColor,
    this.focusedErrorBorderColor,
    this.disabledBorderColor,
    this.errorColor,
    this.helperColor,
    this.prefixColor,
    this.suffixColor,
    this.counterColor,

    // DROPDOWN
    this.items,
    this.itemLabel,
    this.onSelected,
    this.filterEnabled = true,
    this.showDropdownOnTap = true,
    this.maxDropdownHeight,
    this.emptyText = 'No results found',
    this.dropdownOffset = 60,

    // ASYNC SEARCH
    this.onSearch,
    this.isLoading = false,
    this.debounceDuration = const Duration(milliseconds: 400),

    // DROPDOWN STYLING
    this.dropdownColor,
    this.dropdownBorderColor,
    this.dropdownBorderRadius,
    this.dropdownItemPadding,
    this.dropdownItemTextStyle,
  });

  final TextEditingController? controller;
  final FocusNode? focusNode;
  final AutovalidateMode autovalidateMode;

  final String? labelText;
  final String? hintText;

  final VoidCallback? onTap;

  final Widget? prefixIcon;
  final Widget? suffixIcon;

  final VoidCallback? onSuffixPressed;
  final VoidCallback? onPrefixPressed;

  final bool obscureText;

  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;

  final String? Function(String?)? validator;

  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onFieldSubmitted;

  final bool enabled;
  final bool readOnly;
  final bool autofocus;

  final int maxLines;
  final int? minLines;
  final int? maxLength;

  final TextCapitalization textCapitalization;

  final double? verticalPadding;
  final double? horizontalPadding;

  // INPUT DECORATION
  final InputDecoration? decoration;

  final bool filled;

  final InputBorder? border;
  final InputBorder? enabledBorder;
  final InputBorder? focusedBorder;
  final InputBorder? errorBorder;
  final InputBorder? focusedErrorBorder;
  final InputBorder? disabledBorder;

  final TextStyle? hintStyle;
  final TextStyle? labelStyle;
  final TextStyle? errorStyle;
  final TextStyle? helperStyle;
  final TextStyle? prefixStyle;
  final TextStyle? suffixStyle;

  final EdgeInsetsGeometry? contentPadding;

  final FloatingLabelBehavior? floatingLabelBehavior;
  final bool? alignLabelWithHint;
  final bool? isDense;

  final Widget? prefix;
  final Widget? suffix;

  final String? prefixText;
  final String? suffixText;
  final String? counterText;
  final String? helperText;

  final BoxConstraints? constraints;

  // DECORATION COLORS
  final Color? hintColor;
  final Color? labelColor;
  final Color? fillColor;

  final Color? prefixIconColor;
  final Color? suffixIconColor;

  final Color? borderColor;
  final Color? enabledBorderColor;
  final Color? focusedBorderColor;
  final Color? errorBorderColor;
  final Color? focusedErrorBorderColor;
  final Color? disabledBorderColor;

  final Color? errorColor;
  final Color? helperColor;
  final Color? prefixColor;
  final Color? suffixColor;
  final Color? counterColor;
  final Color? cursorColor;
  final Color? cursorErrorColor;

  // DROPDOWN PARAMETERS
  final List<T>? items;
  final String Function(T item)? itemLabel;
  final ValueChanged<T>? onSelected;
  final bool filterEnabled;
  final bool showDropdownOnTap;
  final double? maxDropdownHeight;
  final String? emptyText;
  final double dropdownOffset;

  // ASYNC SEARCH PARAMETERS
  final ValueChanged<String>? onSearch;
  final bool isLoading;
  final Duration debounceDuration;

  // DROPDOWN STYLING PARAMETERS
  final Color? dropdownColor;
  final Color? dropdownBorderColor;
  final double? dropdownBorderRadius;
  final EdgeInsetsGeometry? dropdownItemPadding;
  final TextStyle? dropdownItemTextStyle;

  @override
  State<CustomTextFormFieldAndDropdownAndFilteredWidget<T>> createState() =>
      _CustomTextFormFieldAndDropdownAndFilteredWidgetState<T>();
}

class _CustomTextFormFieldAndDropdownAndFilteredWidgetState<T>
    extends State<CustomTextFormFieldAndDropdownAndFilteredWidget<T>> {
  late FocusNode _focusNode;

  List<T> _filteredItems = [];

  bool _isDropdownVisible = false;
  bool _isSearching = false;

  Timer? _debounce;

  int _searchVersion = 0;

  // OVERLAY
  final LayerLink _layerLink = LayerLink();
  final GlobalKey _fieldKey = GlobalKey();

  OverlayEntry? _dropdownOverlay;

  double _fieldWidth = 0;

  @override
  void initState() {
    super.initState();

    _focusNode = widget.focusNode ?? FocusNode();

    _updateFilteredItems();

    _focusNode.addListener(_handleFocusChange);
  }

  @override
  void didUpdateWidget(
    covariant CustomTextFormFieldAndDropdownAndFilteredWidget<T> oldWidget,
  ) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.focusNode != widget.focusNode) {
      _focusNode.removeListener(_handleFocusChange);

      if (oldWidget.focusNode == null) {
        _focusNode.dispose();
      }

      _focusNode = widget.focusNode ?? FocusNode();

      _focusNode.addListener(_handleFocusChange);
    }

    if (oldWidget.items != widget.items ||
        oldWidget.itemLabel != widget.itemLabel ||
        oldWidget.filterEnabled != widget.filterEnabled) {
      _updateFilteredItems();

      if (_focusNode.hasFocus && widget.enabled && widget.itemLabel != null) {
        _isDropdownVisible = true;
      }
    }

    if (oldWidget.isLoading != widget.isLoading) {
      _isSearching = false;
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      if (_isDropdownVisible &&
          _focusNode.hasFocus &&
          widget.enabled &&
          widget.itemLabel != null) {
        _refreshDropdown();
      }
    });
  }

  void _updateFilteredItems() {
    final items = widget.items ?? [];
    final query = widget.controller?.text.trim().toLowerCase() ?? '';

    if (!widget.filterEnabled || query.isEmpty || widget.itemLabel == null) {
      _filteredItems = List<T>.from(items);
      return;
    }

    _filteredItems = items.where((item) {
      final label = widget.itemLabel!(item).trim().toLowerCase();
      return label.contains(query);
    }).toList();
  }

  // SHOW DROPDOWN OVERLAY
  void _showDropdown() {
    if (!mounted || !_isDropdownVisible) return;

    final renderBox =
        _fieldKey.currentContext?.findRenderObject() as RenderBox?;

    if (renderBox == null || !renderBox.hasSize) return;

    _fieldWidth = renderBox.size.width;

    if (_dropdownOverlay != null) {
      _dropdownOverlay!.markNeedsBuild();
      return;
    }

    _dropdownOverlay = OverlayEntry(
      builder: (context) {
        return Positioned(
          width: _fieldWidth,
          child: CompositedTransformFollower(
            link: _layerLink,
            showWhenUnlinked: false,
            offset: Offset(0, widget.dropdownOffset.h),
            child: Material(
              color: Colors.transparent,
              child: _buildDropdown(context, Theme.of(context).colorScheme),
            ),
          ),
        );
      },
    );

    Overlay.of(context).insert(_dropdownOverlay!);
  }

  // REFRESH DROPDOWN
  void _refreshDropdown() {
    final overlay = _dropdownOverlay;

    if (overlay == null || !mounted) return;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _dropdownOverlay != overlay) return;

      overlay.markNeedsBuild();
    });
  }

  // HIDE DROPDOWN
  void _hideDropdown() {
    _dropdownOverlay?.remove();
    _dropdownOverlay = null;
  }

  @override
  void dispose() {
    _hideDropdown();

    _debounce?.cancel();

    _focusNode.removeListener(_handleFocusChange);

    if (widget.focusNode == null) {
      _focusNode.dispose();
    }

    super.dispose();
  }

  void _handleFocusChange() {
    if (!mounted) return;

    if (_focusNode.hasFocus) {
      _filterItems(widget.controller?.text ?? '');
    }

    final shouldShow =
        _focusNode.hasFocus && widget.enabled && widget.itemLabel != null;

    setState(() {
      _isDropdownVisible = shouldShow;
    });

    if (shouldShow) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && _isDropdownVisible) {
          _showDropdown();
        }
      });
    } else {
      _hideDropdown();
    }
  }

  void _filterItems(String value) {
    final items = widget.items ?? [];
    final query = value.trim().toLowerCase();

    final results =
        !widget.filterEnabled || query.isEmpty || widget.itemLabel == null
        ? List<T>.from(items)
        : items.where((item) {
            final label = widget.itemLabel!(item).trim().toLowerCase();
            return label.contains(query);
          }).toList();

    if (!mounted) return;

    setState(() {
      _filteredItems = results;
    });

    _refreshDropdown();
  }

  void _handleChanged(String value) {
    final query = value.trim();

    _debounce?.cancel();

    _filterItems(value);
    widget.onChanged?.call(value);

    if (!mounted) return;

    setState(() {
      _isDropdownVisible = widget.enabled && widget.itemLabel != null;
      _isSearching = widget.onSearch != null;
    });

    if (_isDropdownVisible) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && _isDropdownVisible) {
          _showDropdown();
        }
      });
    } else {
      _hideDropdown();
    }

    if (widget.onSearch == null) return;

    final currentVersion = ++_searchVersion;

    if (query.isEmpty) {
      widget.onSearch!('');
      return;
    }

    _debounce = Timer(widget.debounceDuration, () {
      if (!mounted || currentVersion != _searchVersion) return;

      widget.onSearch!(query);
    });
  }

  void _selectItem(T item) {
    if (widget.itemLabel == null) return;

    final label = widget.itemLabel!(item);

    _debounce?.cancel();
    _searchVersion++;

    widget.controller?.text = label;
    widget.onSelected?.call(item);

    _focusNode.unfocus();

    _hideDropdown();

    if (!mounted) return;

    setState(() {
      _isDropdownVisible = false;
      _isSearching = false;
      _filteredItems = List<T>.from(widget.items ?? []);
    });
  }

  void _handleTap() {
    widget.onTap?.call();

    if (!widget.showDropdownOnTap ||
        !widget.enabled ||
        widget.itemLabel == null) {
      return;
    }

    _filterItems(widget.controller?.text ?? '');

    setState(() {
      _isDropdownVisible = true;
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _isDropdownVisible) {
        _showDropdown();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return CompositedTransformTarget(
      link: _layerLink,
      child: SizedBox(
        key: _fieldKey,
        width: double.infinity,
        child: TextFormField(
          controller: widget.controller,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          focusNode: _focusNode,
          cursorColor: widget.cursorColor,
          cursorErrorColor: widget.cursorErrorColor,
          obscureText: widget.obscureText,
          keyboardType: widget.keyboardType,
          textInputAction: widget.textInputAction,
          validator: widget.validator,
          onChanged: _handleChanged,
          onTap: _handleTap,
          onFieldSubmitted: widget.onFieldSubmitted,
          enabled: widget.enabled,
          readOnly: widget.readOnly,
          autofocus: widget.autofocus,
          maxLines: widget.obscureText ? 1 : widget.maxLines,
          minLines: widget.minLines,
          maxLength: widget.maxLength,
          textCapitalization: widget.textCapitalization,
          style: AppTextStyles.bodyMedium.copyWith(
            color: colorScheme.onSurface,
          ),

          decoration: (widget.decoration ?? const InputDecoration()).copyWith(
            labelText: widget.labelText,
            hintText: widget.hintText,

            hintStyle:
                widget.hintStyle ??
                AppTextStyles.bodySmall.copyWith(
                  fontSize: 15.sp,
                  color: widget.hintColor,
                ),

            labelStyle:
                widget.labelStyle ??
                AppTextStyles.labelLarge.copyWith(color: widget.labelColor),

            prefixIcon: widget.prefixIcon != null
                ? IconButton(
                    onPressed: widget.onPrefixPressed,
                    style: IconButton.styleFrom(
                      overlayColor: Colors.transparent,
                      splashFactory: NoSplash.splashFactory,
                    ),
                    icon: widget.prefixIcon!,
                    color: widget.prefixIconColor,
                  )
                : null,

            suffixIcon: widget.suffixIcon != null
                ? IconButton(
                    onPressed: widget.onSuffixPressed,
                    style: IconButton.styleFrom(
                      overlayColor: Colors.transparent,
                      splashFactory: NoSplash.splashFactory,
                    ),
                    icon: widget.suffixIcon!,
                    color: widget.suffixIconColor,
                  )
                : null,

            prefix: widget.prefix,
            suffix: widget.suffix,
            prefixText: widget.prefixText,
            suffixText: widget.suffixText,

            filled: widget.filled,
            fillColor: widget.fillColor,

            contentPadding:
                widget.contentPadding ??
                EdgeInsets.symmetric(
                  horizontal:
                      widget.horizontalPadding ?? AppSizes.horizontalPadding,
                  vertical: widget.verticalPadding ?? AppSizes.verticalPadding,
                ),

            // DEFAULT BORDER
            border:
                widget.border ??
                OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppSizes.radius14),
                  borderSide: BorderSide(
                    color:
                        widget.borderColor ??
                        widget.enabledBorderColor ??
                        Colors.transparent,
                    width: AppSizes.w1,
                  ),
                ),

            // ENABLED BORDER
            enabledBorder:
                widget.enabledBorder ??
                OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppSizes.radius14),
                  borderSide: BorderSide(
                    color: widget.enabledBorderColor ?? Colors.transparent,
                    width: AppSizes.w1,
                  ),
                ),

            // FOCUSED BORDER
            focusedBorder:
                widget.focusedBorder ??
                OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppSizes.radius14),
                  borderSide: BorderSide(
                    color:
                        widget.focusedBorderColor ??
                        widget.enabledBorderColor ??
                        Colors.transparent,
                    width: AppSizes.w1,
                  ),
                ),

            // ERROR BORDER
            errorBorder:
                widget.errorBorder ??
                OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppSizes.radius14),
                  borderSide: BorderSide(
                    color:
                        widget.errorBorderColor ??
                        widget.enabledBorderColor ??
                        Colors.transparent,
                    width: AppSizes.w1,
                  ),
                ),

            // FOCUSED ERROR BORDER
            focusedErrorBorder:
                widget.focusedErrorBorder ??
                OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppSizes.radius14),
                  borderSide: BorderSide(
                    color:
                        widget.focusedErrorBorderColor ??
                        widget.focusedBorderColor ??
                        widget.enabledBorderColor ??
                        Colors.transparent,
                    width: AppSizes.w1,
                  ),
                ),

            // DISABLED BORDER
            disabledBorder:
                widget.disabledBorder ??
                OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppSizes.radius14),
                  borderSide: BorderSide(
                    color:
                        widget.disabledBorderColor ??
                        widget.enabledBorderColor ??
                        Colors.transparent,
                    width: AppSizes.w1,
                  ),
                ),

            errorStyle:
                widget.errorStyle ??
                AppTextStyles.labelSmall.copyWith(
                  fontSize: AppSizes.icon10,
                  height: AppSizes.h1,
                  color: widget.errorColor,
                  fontWeight: FontWeight.w400,
                ),

            helperText: widget.helperText,
            helperStyle:
                widget.helperStyle?.copyWith(color: widget.helperColor) ??
                (widget.helperColor != null
                    ? AppTextStyles.bodySmall.copyWith(
                        color: widget.helperColor,
                      )
                    : null),

            prefixStyle:
                widget.prefixStyle?.copyWith(color: widget.prefixColor) ??
                (widget.prefixColor != null
                    ? AppTextStyles.bodyMedium.copyWith(
                        color: widget.prefixColor,
                      )
                    : null),

            suffixStyle:
                widget.suffixStyle?.copyWith(color: widget.suffixColor) ??
                (widget.suffixColor != null
                    ? AppTextStyles.bodyMedium.copyWith(
                        color: widget.suffixColor,
                      )
                    : null),

            counterText: widget.counterText,
            counterStyle: widget.counterColor != null
                ? AppTextStyles.bodySmall.copyWith(color: widget.counterColor)
                : null,

            floatingLabelBehavior: widget.floatingLabelBehavior,
            alignLabelWithHint: widget.alignLabelWithHint,
            isDense: widget.isDense,
            constraints: widget.constraints,
          ),
        ),
      ),
    );
  }

  Widget _buildDropdown(BuildContext context, ColorScheme colorScheme) {
    return Container(
      // margin: EdgeInsets.only(top: AppSizes.p4),
      padding: EdgeInsets.symmetric(horizontal: AppSizes.p8),
      constraints: BoxConstraints(
        maxHeight: widget.maxDropdownHeight ?? AppSizes.h200,
      ),
      decoration: BoxDecoration(
        color: widget.dropdownColor ?? colorScheme.surface,
        borderRadius: BorderRadius.circular(
          widget.dropdownBorderRadius ?? AppSizes.radius14,
        ),
        border: Border.all(
          color:
              widget.dropdownBorderColor ??
              colorScheme.outline.withValues(alpha: 0.3),
        ),
      ),
      child: widget.isLoading || _isSearching
          ? Padding(
              padding: EdgeInsets.all(AppSizes.p8),
              child: CustomLoadingWidget(
                animationSize: AppSizes.w48,
                textStyle: AppTextStyles.captionSmall.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            )
          : _filteredItems.isEmpty
          ? Padding(
              padding: EdgeInsets.all(AppSizes.p8),
              child: Text(
                widget.emptyText ?? 'No results found',
                style:
                    widget.dropdownItemTextStyle ??
                    AppTextStyles.bodyMedium.copyWith(
                      color: colorScheme.onSurface,
                    ),
              ),
            )
          : ListView.separated(
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              itemCount: _filteredItems.length,
              separatorBuilder: (_, _) => Divider(
                height: AppSizes.h1,
                color: colorScheme.outline.withValues(alpha: 0.2),
              ),
              itemBuilder: (context, index) {
                final item = _filteredItems[index];

                if (widget.itemLabel == null) {
                  return const SizedBox.shrink();
                }

                return GestureDetector(
                  onTap: () => _selectItem(item),
                  child: Padding(
                    padding:
                        widget.dropdownItemPadding ??
                        EdgeInsets.symmetric(
                          horizontal: AppSizes.p8,
                          vertical: AppSizes.p8,
                        ),
                    child: Text(
                      widget.itemLabel!(item),
                      style:
                          widget.dropdownItemTextStyle ??
                          AppTextStyles.captionSmall.copyWith(
                            color: colorScheme.onSurface,
                          ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
