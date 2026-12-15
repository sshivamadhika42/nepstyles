import 'package:material_ui/material_ui.dart';
import 'package:nepstyles/app/constants/app_colors.dart';
import 'package:nepstyles/app/constants/app_sizes.dart';
import 'package:nepstyles/app/theme/app_text_styles.dart';

class CustomDropdownAndFilteredWidget<T> extends StatefulWidget {
  const CustomDropdownAndFilteredWidget({
    super.key,
    required this.items,
    required this.itemLabel,
    this.controller,
    this.hintText,
    this.onSelected,
    this.onChanged,
    this.onTap,
    this.onFocusChanged,
    this.enabled = true,
    this.readOnly = false,
    this.showDropdownOnTap = true,
    this.filterEnabled = true,
    this.maxDropdownHeight,
    this.emptyText = 'No results found',
    this.borderRadius,
    this.dropdownBorderRadius,
    this.borderColor,
    this.dropdownColor,
    this.selectedColor,
    this.textStyle,
    this.hintStyle,
    this.itemTextStyle,
    this.padding,
    this.prefixIcon,
    this.suffixIcon,
    this.keyboardType,
    this.validator,
  });

  final List<T>? items;
  final String Function(T item) itemLabel;
  final TextEditingController? controller;
  final String? hintText;
  final ValueChanged<T>? onSelected;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;
  final ValueChanged<bool>? onFocusChanged;

  final bool enabled;
  final bool readOnly;
  final bool showDropdownOnTap;
  final bool filterEnabled;

  final double? maxDropdownHeight;
  final String? emptyText;

  final double? borderRadius;
  final double? dropdownBorderRadius;

  final Color? borderColor;
  final Color? dropdownColor;
  final Color? selectedColor;

  final TextStyle? textStyle;
  final TextStyle? hintStyle;
  final TextStyle? itemTextStyle;

  final EdgeInsetsGeometry? padding;

  final Widget? prefixIcon;
  final Widget? suffixIcon;

  final TextInputType? keyboardType;
  final String? Function(String?)? validator;

  @override
  State<CustomDropdownAndFilteredWidget<T>> createState() =>
      _CustomDropdownAndFilteredWidgetState<T>();
}

class _CustomDropdownAndFilteredWidgetState<T>
    extends State<CustomDropdownAndFilteredWidget<T>> {
  final FocusNode _focusNode = FocusNode();

  List<T> _filteredItems = [];

  @override
  void initState() {
    super.initState();

    _filteredItems = widget.items ?? [];

    _focusNode.addListener(_handleFocusChange);
  }

  @override
  void didUpdateWidget(covariant CustomDropdownAndFilteredWidget<T> oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.items != widget.items) {
      _filterItems(widget.controller?.text ?? '');
    }
  }

  @override
  void dispose() {
    _focusNode.removeListener(_handleFocusChange);
    _focusNode.dispose();
    super.dispose();
  }

  void _handleFocusChange() {
    widget.onFocusChanged?.call(_focusNode.hasFocus);

    if (_focusNode.hasFocus && widget.showDropdownOnTap) {
      _filterItems(widget.controller?.text ?? '');

      if (mounted) {
        setState(() {});
      }
    } else {
      if (mounted) {
        setState(() {});
      }
    }
  }

  void _filterItems(String value) {
    final items = widget.items ?? [];

    if (!widget.filterEnabled || value.trim().isEmpty) {
      _filteredItems = List<T>.from(items);
      return;
    }

    final query = value.trim().toLowerCase();

    _filteredItems = items.where((item) {
      return widget.itemLabel(item).toLowerCase().contains(query);
    }).toList();
  }

  void _handleChanged(String value) {
    _filterItems(value);

    widget.onChanged?.call(value);

    if (mounted) {
      setState(() {});
    }
  }

  void _selectItem(T item) {
    final label = widget.itemLabel(item);

    widget.controller?.text = label;

    widget.onSelected?.call(item);

    _focusNode.unfocus();

    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    final defaultBorderColor =
        widget.borderColor ?? AppColors.taupe.withValues(alpha: 0.35);

    final radius = widget.borderRadius ?? AppSizes.radius8;

    final bool showDropdown = _focusNode.hasFocus && widget.enabled;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        TextFormField(
          controller: widget.controller,
          focusNode: _focusNode,
          enabled: widget.enabled,
          readOnly: widget.readOnly,
          keyboardType: widget.keyboardType,
          validator: widget.validator,
          style:
              widget.textStyle ??
              AppTextStyles.bodyMedium.copyWith(color: colorScheme.onSurface),
          onTap: widget.onTap,
          onChanged: _handleChanged,
          decoration: InputDecoration(
            hintText: widget.hintText,
            hintStyle:
                widget.hintStyle ??
                AppTextStyles.bodyMedium.copyWith(
                  color: colorScheme.onSurfaceVariant.withValues(alpha: 0.65),
                ),
            prefixIcon: widget.prefixIcon,
            suffixIcon: widget.suffixIcon,
            contentPadding:
                widget.padding ??
                EdgeInsets.symmetric(
                  horizontal: AppSizes.p12,
                  vertical: AppSizes.p8,
                ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(radius),
              borderSide: BorderSide(color: defaultBorderColor),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(radius),
              borderSide: BorderSide(color: defaultBorderColor),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(radius),
              borderSide: BorderSide(
                color: widget.borderColor ?? AppColors.maroon,
                width: 1.4,
              ),
            ),
          ),
        ),

        if (showDropdown)
          Container(
            width: double.infinity,
            margin: EdgeInsets.only(top: AppSizes.space4),
            constraints: BoxConstraints(
              maxHeight: widget.maxDropdownHeight ?? 220,
            ),
            decoration: BoxDecoration(
              color: widget.dropdownColor ?? colorScheme.surface,
              borderRadius: BorderRadius.circular(
                widget.dropdownBorderRadius ?? AppSizes.radius8,
              ),
              border: Border.all(color: defaultBorderColor),
              boxShadow: [
                BoxShadow(
                  color: AppColors.espresso.withValues(alpha: 0.06),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: _filteredItems.isEmpty
                ? Padding(
                    padding: EdgeInsets.all(AppSizes.p12),
                    child: Text(
                      widget.emptyText ?? 'No results found',
                      style:
                          widget.itemTextStyle ??
                          AppTextStyles.bodyMedium.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                    ),
                  )
                : ListView.separated(
                    shrinkWrap: true,
                    padding: EdgeInsets.zero,
                    itemCount: _filteredItems.length,
                    separatorBuilder: (_, _) => Divider(
                      height: 1,
                      color: AppColors.taupe.withValues(alpha: 0.18),
                    ),
                    itemBuilder: (context, index) {
                      final item = _filteredItems[index];
                      final label = widget.itemLabel(item);

                      return GestureDetector(
                        onTap: () => _selectItem(item),
                        child: Container(
                          width: double.infinity,
                          padding: EdgeInsets.symmetric(
                            horizontal: AppSizes.p12,
                            vertical: AppSizes.p12,
                          ),
                          color: widget.selectedColor,
                          child: Text(
                            label,
                            style:
                                widget.itemTextStyle ??
                                AppTextStyles.bodyMedium.copyWith(
                                  color: colorScheme.onSurface,
                                ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
      ],
    );
  }
}
