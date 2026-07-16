// ignore_for_file: use_super_parameters

import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:new_clean_architecture_riverpod_fintech/core/theme/app_colors.dart';

class CupertinoDatePickerFormField extends FormField<DateTime> {
  CupertinoDatePickerFormField({
    Key? key,
    DateTime? initialValue,
    DateTime? minimumDate,
    DateTime? maximumDate,
    required int minimumYear,
    required int maximumYear,
    required String label,
    String placeholder = "Select Date of Birth",
    FormFieldValidator<DateTime>? validator,
    required ValueChanged<DateTime> onChanged,
  }) : super(
          key: key,
          initialValue: initialValue,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          validator: validator,
          builder: (FormFieldState<DateTime> state) {
            final theme = Theme.of(state.context);
            final DateTime pickerInitialDate = state.value ?? initialValue ?? maximumDate ?? DateTime(maximumYear);
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 6),
                GestureDetector(
                  onTap: () {
                    showCupertinoModalPopup(
                      context: state.context,
                      barrierDismissible: true,
                      builder: (_) => SafeArea(
                        child: Container(
                          height: Platform.isIOS ? 350 : 300,
                          color: Colors.white,
                          child: Column(
                            children: [
                              SizedBox(
                                height: 220,
                                child: CupertinoDatePicker(
                                  mode: CupertinoDatePickerMode.date,
                                  initialDateTime: pickerInitialDate,
                                  minimumDate: minimumDate,
                                  maximumDate: maximumDate,
                                  minimumYear: minimumYear,
                                  maximumYear: maximumYear,
                                  dateOrder: DatePickerDateOrder.dmy,
                                  onDateTimeChanged: (date) {
                                    state.didChange(date);
                                    onChanged(date);
                                  },
                                ),
                              ),
                              const SizedBox(height: 8),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                  ElevatedButton(
                                      onPressed: () {
                                        Navigator.pop(state.context);
                                      },
                                      child: const Text("Done"),
                                    ) 
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 16,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(50),
                      border: Border.all(
                        color: state.hasError
                            ? Colors.red
                            :  theme.dividerColor,
                        width: 1.2,
                      ),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.calendar_today, size: 18),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            state.value == null
                                ? placeholder
                                : state.value.toString().split(' ')[0],
                            style: state.value == null ? TextStyle(
                                //placeholder
                                fontSize: 16,
                                color: theme.textTheme.bodySmall?.color,
                            ) : TextStyle(
                               // Value
                                fontSize: 16,
                                color: theme.textTheme.bodyLarge?.color,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                if (state.hasError)
                  Padding(
                    padding: const EdgeInsets.only(top: 6, left: 4),
                    child: Text(
                      state.errorText ?? "",
                      style: const TextStyle(
                        color: Colors.red,
                        fontSize: 12,
                      ),
                    ),
                  ),
              ],
            );
          },
    );
}