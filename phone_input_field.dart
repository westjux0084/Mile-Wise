import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class PhoneInputField extends StatefulWidget {
  final TextEditingController controller;
  final String? countryCode;
  final Function(String)? onCountryCodeChanged;
  final Function(String)? onChanged;
  final Function(String)? onSubmitted;
  final String? hintText;
  final String? labelText;
  final TextStyle? textStyle;
  final TextStyle? labelStyle;
  final TextStyle? hintStyle;
  final InputBorder? border;
  final InputBorder? focusedBorder;
  final InputBorder? enabledBorder;
  final InputBorder? errorBorder;
  final bool enabled;
  final bool autofocus;
  final int? maxLength;
  final bool showCountryCode;
  final bool showFlag;
  final Color? fillColor;
  final double? borderRadius;

  const PhoneInputField({
    Key? key,
    required this.controller,
    this.countryCode = '+1',
    this.onCountryCodeChanged,
    this.onChanged,
    this.onSubmitted,
    this.hintText,
    this.labelText,
    this.textStyle,
    this.labelStyle,
    this.hintStyle,
    this.border,
    this.focusedBorder,
    this.enabledBorder,
    this.errorBorder,
    this.enabled = true,
    this.autofocus = false,
    this.maxLength = 10,
    this.showCountryCode = true,
    this.showFlag = true,
    this.fillColor,
    this.borderRadius,
  }) : super(key: key);

  @override
  State<PhoneInputField> createState() => _PhoneInputFieldState();
}

class _PhoneInputFieldState extends State<PhoneInputField> {
  String _currentCountryCode = '+1';
  bool _isCountryCodePickerVisible = false;

  final List<Map<String, String>> _countryCodes = [
    {'code': '+1', 'name': 'USA', 'flag': '🇺🇸'},
    {'code': '+44', 'name': 'UK', 'flag': '🇬🇧'},
    {'code': '+91', 'name': 'India', 'flag': '🇮🇳'},
    {'code': '+86', 'name': 'China', 'flag': '🇨🇳'},
    {'code': '+81', 'name': 'Japan', 'flag': '🇯🇵'},
    {'code': '+49', 'name': 'Germany', 'flag': '🇩🇪'},
    {'code': '+33', 'name': 'France', 'flag': '🇫🇷'},
    {'code': '+39', 'name': 'Italy', 'flag': '🇮🇹'},
    {'code': '+34', 'name': 'Spain', 'flag': '🇪🇸'},
    {'code': '+61', 'name': 'Australia', 'flag': '🇦🇺'},
  ];

  @override
  void initState() {
    super.initState();
    _currentCountryCode = widget.countryCode ?? '+1';
  }

  void _showCountryCodePicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: EdgeInsets.all(16),
              child: Text(
                'Select Country',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Divider(height: 1),
            ListView.builder(
              shrinkWrap: true,
              itemCount: _countryCodes.length,
              itemBuilder: (context, index) {
                final country = _countryCodes[index];
                final isSelected = country['code'] == _currentCountryCode;
                return ListTile(
                  leading: Text(
                    country['flag']!,
                    style: TextStyle(fontSize: 24),
                  ),
                  title: Text(country['name']!),
                  trailing: Text(
                    country['code']!,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: isSelected ? Colors.blue[700] : Colors.grey[700],
                    ),
                  ),
                  onTap: () {
                    setState(() {
                      _currentCountryCode = country['code']!;
                    });
                    if (widget.onCountryCodeChanged != null) {
                      widget.onCountryCodeChanged!(_currentCountryCode);
                    }
                    Navigator.pop(context);
                  },
                  selected: isSelected,
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: widget.fillColor ?? Colors.white,
        borderRadius: BorderRadius.circular(widget.borderRadius ?? 12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          if (widget.showCountryCode) ...[
            // Country code selector
            InkWell(
              onTap: widget.enabled ? _showCountryCodePicker : null,
              borderRadius: BorderRadius.horizontal(
                left: Radius.circular(widget.borderRadius ?? 12),
              ),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.horizontal(
                    left: Radius.circular(widget.borderRadius ?? 12),
                  ),
                  border: Border(
                    right: BorderSide(color: Colors.grey[300]!),
                  ),
                ),
                child: Row(
                  children: [
                    if (widget.showFlag) ...[
                      Text(
                        _getCountryFlag(_currentCountryCode),
                        style: TextStyle(fontSize: 20),
                      ),
                      SizedBox(width: 8),
                    ],
                    Text(
                      _currentCountryCode,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey[800],
                      ),
                    ),
                    Icon(
                      Icons.arrow_drop_down,
                      color: Colors.grey[600],
                    ),
                  ],
                ),
              ),
            ),
          ],
          // Phone number input
          Expanded(
            child: TextField(
              controller: widget.controller,
              onChanged: widget.onChanged,
              onSubmitted: widget.onSubmitted,
              enabled: widget.enabled,
              autofocus: widget.autofocus,
              keyboardType: TextInputType.phone,
              maxLength: widget.maxLength,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
              ],
              style: widget.textStyle ??
                  TextStyle(
                    fontSize: 16,
                    color: Colors.grey[800],
                  ),
              decoration: InputDecoration(
                hintText: widget.hintText ?? 'Enter phone number',
                labelText: widget.labelText,
                labelStyle: widget.labelStyle,
                hintStyle: widget.hintStyle ??
                    TextStyle(
                      fontSize: 14,
                      color: Colors.grey[400],
                    ),
                counterText: '',
                border: widget.border ??
                    OutlineInputBorder(
                      borderRadius: BorderRadius.horizontal(
                        right: Radius.circular(widget.borderRadius ?? 12),
                      ),
                      borderSide: BorderSide.none,
                    ),
                enabledBorder: widget.enabledBorder ??
                    OutlineInputBorder(
                      borderRadius: BorderRadius.horizontal(
                        right: Radius.circular(widget.borderRadius ?? 12),
                      ),
                      borderSide: BorderSide.none,
                    ),
                focusedBorder: widget.focusedBorder ??
                    OutlineInputBorder(
                      borderRadius: BorderRadius.horizontal(
                        right: Radius.circular(widget.borderRadius ?? 12),
                      ),
                      borderSide: BorderSide(
                        color: Colors.blue[700]!,
                        width: 2,
                      ),
                    ),
                errorBorder: widget.errorBorder ??
                    OutlineInputBorder(
                      borderRadius: BorderRadius.horizontal(
                        right: Radius.circular(widget.borderRadius ?? 12),
                      ),
                      borderSide: BorderSide(
                        color: Colors.red,
                        width: 2,
                      ),
                    ),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _getCountryFlag(String countryCode) {
    final country = _countryCodes.firstWhere(
      (c) => c['code'] == countryCode,
      orElse: () => {'flag': '🌍'},
    );
    return country['flag']!;
  }
}