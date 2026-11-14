import 'package:WinWin/core/consts/app_const.dart';
import 'package:WinWin/core/themes/app_colors.dart';
import 'package:WinWin/core/themes/app_responsive.dart';
import 'package:WinWin/core/themes/app_textstyle.dart';
import 'package:WinWin/core/utils/enums/validator_enum.dart';
import 'package:WinWin/core/utils/validators/email_valid.dart';
import 'package:WinWin/core/utils/validators/pass_valid.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart' as intl;

class MainTextField extends StatefulWidget {
  const MainTextField({
    super.key,
    this.hintText,
    this.suffixIcon,
    this.obscureText = false,
    this.controller,
    this.type,
    this.islabelexist = false,
    this.labelText,
    this.minlines,
    this.isenable,
    this.prefficIcon,
    this.width,
    this.ontap,
    this.isRequired = true,
    this.onchange,
    this.requiredMark = false,
    this.maxlines,
    this.initialValue,
    this.isDate = false,
    this.keyboardType,
    this.readonly = false,
  });

  final ValidatorType? type;
  final String? hintText;
  final String? labelText;
  final Widget? suffixIcon;
  final bool obscureText;
  final TextEditingController? controller;
  final bool islabelexist;
  final int? minlines;
  final int? maxlines;
  final bool? isenable;
  final Widget? prefficIcon;
  final double? width;
  final void Function()? ontap;
  final void Function(String)? onchange;
  final bool isRequired;
  final bool requiredMark;
  final String? initialValue;
  final bool isDate;
  final TextInputType? keyboardType;
  final bool readonly;

  @override
  State<MainTextField> createState() => _MainTextFieldState();
}

class _MainTextFieldState extends State<MainTextField> {
  final GlobalKey<FormFieldState> _fieldKey = GlobalKey<FormFieldState>();
  final FocusNode _focusNode = FocusNode();
  bool _isVisible = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  //* decoration
  InputDecoration _getInputDecoration() {
    return InputDecoration(
      enabled: widget.isenable ?? true,
      hintText: widget.hintText ?? '',
      hintStyle: AppTextStyles.bodyMedium.copyWith(color: AppColors.half_black),
      errorStyle: const TextStyle(fontSize: 0, height: 0),
      border: InputBorder.none,
      suffixIcon: widget.obscureText
          ? _buildVisibilityIcon()
          : widget.suffixIcon,
      prefixIcon: widget.prefficIcon,
    );
  }

  Widget _buildVisibilityIcon() {
    return InkWell(
      onTap: () => setState(() => _isVisible = !_isVisible),
      child: Icon(_isVisible ? Icons.visibility_off : Icons.visibility),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool hasError = _fieldKey.currentState?.hasError ?? false;
    final String? errorText = _fieldKey.currentState?.errorText;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.islabelexist) ...[
          //* label
          Row(
            children: [
              Text(' ${widget.labelText}', style: AppTextStyles.labelMedium),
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

        InkWell(
          onTap: widget.isDate && widget.controller != null
              ? () => datePicker(
                  context: context,
                  dateController: widget.controller!,
                )
              : widget.ontap,
          child: AnimatedContainer(
            width: Responsive.ResponsiveWidth(
              context: context,
              width: widget.width,
            ),
            duration: AppConsts.duration,
            decoration: BoxDecoration(borderRadius: AppConsts.raduis_medium),
            child: _buildDefaultTextField(),
          ),
        ),

        if (hasError && errorText != null)
          Padding(
            padding: const EdgeInsets.only(top: 8, right: 8),
            child: Text(
              errorText,
              style: AppTextStyles.labelMedium.copyWith(color: AppColors.red),
            ),
          ),
      ],
    );
  }

  Widget _buildDefaultTextField() {
    return TextFormField(
      readOnly: widget.readonly,
      keyboardType: widget.keyboardType,
      initialValue: widget.initialValue,
      key: _fieldKey,
      minLines: widget.minlines ?? 1,
      maxLines: widget.maxlines ?? 1,
      focusNode: _focusNode,
      controller: widget.controller,
      obscureText: widget.obscureText && !_isVisible,
      cursorColor: AppColors.prim1,
      onChanged: widget.onchange,
      validator: (value) {
        if (widget.isRequired) {
          if (value == null || value.isEmpty) return 'required field';
          setState(() {});
          return switch (widget.type) {
            ValidatorType.email => EmailValidator.validate(value),
            ValidatorType.password => PasswordValidator.validate(value),
            _ => null,
          };
        }
        return null;
      },
      decoration: _getInputDecoration(),
    );
  }

  void datePicker({
    required BuildContext context,
    required TextEditingController dateController,
  }) async {
    var selectedDate = await showDatePicker(
      context: context,
      firstDate: DateTime.now(),
      initialDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365 * 3)),
    );
    if (selectedDate != null) {
      dateController.text = intl.DateFormat("dd/MM/yyyy").format(selectedDate);
    }
  }
}
