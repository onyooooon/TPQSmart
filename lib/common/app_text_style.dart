import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTextStyle {
  // === HEADINGS ===
  static const title = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static const titleWhite = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.bold,
    color: AppColors.white,
  );

  // === SUBTITLE ===
  static const subtitle = TextStyle(
    fontSize: 14,
    color: AppColors.textSecondary,
  );

  static const subtitleWhite = TextStyle(
    fontSize: 14,
    color: Colors.white70,
  );

  // === MENU / CARD ===
  static const menuTitle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  // === BUTTON ===
  static const button = TextStyle(
    fontWeight: FontWeight.bold,
    color: AppColors.white,
  );

  // === LINK ===
  static const link = TextStyle(
    color: AppColors.primary,
    fontWeight: FontWeight.w600,
  );

  // === ERROR ===
  static const error = TextStyle(
    color: AppColors.error,
    fontSize: 12,
  );

  // === LOGOUT / WARNING ===
  static const warningText = TextStyle(
    color: AppColors.warning,
    fontWeight: FontWeight.w600,
  );
}