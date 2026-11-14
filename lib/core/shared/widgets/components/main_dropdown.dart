import 'package:WinWin/core/consts/app_const.dart';
import 'package:WinWin/core/themes/app_colors.dart';
import 'package:WinWin/core/themes/app_responsive.dart';
import 'package:WinWin/core/themes/app_textstyle.dart';
import 'package:flutter/material.dart';

class MainDropdown extends StatefulWidget {
  const MainDropdown({
    super.key,
    required this.islabelexist,
    this.labelText,
    required this.hintText,
    this.initail_value,
    this.isRequired = true,
    this.requiredMark = false,
    this.errorText,
    this.width,
    this.dropdownMenuEntries,
    this.controller,
    this.onSelected,
    this.ontap,
    this.menuheight,
  });

  final List<DropdownMenuEntry<String>>? dropdownMenuEntries;
  final bool islabelexist;
  final String? labelText;
  final String hintText;
  final String? initail_value;
  final bool isRequired;
  final bool requiredMark;
  final String? errorText;
  final double? width;
  final TextEditingController? controller;
  final void Function(dynamic)? onSelected;
  final void Function()? ontap;
  final double? menuheight;

  @override
  State<MainDropdown> createState() => _MainDropdownState();
}

class _MainDropdownState extends State<MainDropdown> {
  bool hasError = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        //* label text
        if (widget.islabelexist) ...[
          //* label
          Row(
            children: [
              //* text
              Text(widget.labelText ?? '', style: AppTextStyles.labelMedium),
              //* required mark
              if (widget.requiredMark)
                const Icon(
                  Icons.ac_unit_outlined,
                  color: AppColors.red,
                  size: 8,
                ),
            ],
          ),
          const SizedBox(height: 10),
        ],

        AnimatedContainer(
          width: Responsive.ResponsiveWidth(
            context: context,
            width: widget.width,
          ),
          duration: AppConsts.duration,
          decoration: BoxDecoration(borderRadius: AppConsts.raduis_medium),
          child: _defaultDropDown(),
        ),

        if (hasError == true)
          Padding(
            padding: const EdgeInsets.only(top: 8, right: 8),
            child: Text(
              widget.errorText ?? 'Required Field',
              style: AppTextStyles.labelMedium.copyWith(color: AppColors.red),
            ),
          ),
      ],
    );
  }

  Widget _defaultDropDown() {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) {
        if (widget.ontap != null) widget.ontap!();
      },
      child: LayoutBuilder(
        builder: (context, constraints) {
          return DropdownMenu<String>(
            menuHeight: widget.menuheight ?? 150,
            controller: widget.controller,
            width: constraints.maxWidth,
            expandedInsets: EdgeInsets.zero,
            hintText: widget.hintText,
            initialSelection: widget.initail_value,
            trailingIcon: const Icon(
              Icons.keyboard_arrow_down,
              color: AppColors.black,
            ),
            dropdownMenuEntries: widget.dropdownMenuEntries ?? [],
            onSelected:
                widget.onSelected ??
                (value) {
                  widget.controller?.text = value ?? '';
                  // الـ Logic بتاعك
                },
          );
        },
      ),
    );
  }
}
