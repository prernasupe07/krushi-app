import 'package:flutter/material.dart';
import '../localization/app_localizations.dart';
import '../localization/locale_provider.dart';
import '../theme/app_theme.dart';

class LanguageSelectionScreen extends StatefulWidget {
  final VoidCallback onLanguageChanged;

  const LanguageSelectionScreen({
    super.key,
    required this.onLanguageChanged,
  });

  @override
  State<LanguageSelectionScreen> createState() => _LanguageSelectionScreenState();
}

class _LanguageSelectionScreenState extends State<LanguageSelectionScreen> {
  late String selectedLanguage;
  final localeProvider = LocaleProvider();

  @override
  void initState() {
    super.initState();
    selectedLanguage = localeProvider.currentLanguage;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        elevation: 2,
        backgroundColor: AppTheme.primaryGreen,
        title: Text(
          AppLocalizations.getText('select_language', selectedLanguage),
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
        child: Column(
          children: [
            // Header
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: AppTheme.primaryGreen,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.primaryGreen.withOpacity(0.3),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Icon(
                Icons.language,
                size: 48,
                color: AppTheme.accentYellow,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Select Your Preferred Language',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: AppTheme.primaryGreen,
                  ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),

            // Language Options
            ...AppLocalizations.supportedLanguages.map((langCode) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: GestureDetector(
                  onTap: () async {
                    setState(() {
                      selectedLanguage = langCode;
                    });
                    await localeProvider.setLanguage(langCode);
                    widget.onLanguageChanged();
                  },
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(
                        color: selectedLanguage == langCode
                            ? AppTheme.accentYellow
                            : AppTheme.borderColor,
                        width: selectedLanguage == langCode ? 3 : 1.5,
                      ),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: selectedLanguage == langCode
                          ? [
                              BoxShadow(
                                color: AppTheme.accentYellow.withOpacity(0.3),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ]
                          : [],
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: AppTheme.primaryGreen,
                              width: 2,
                            ),
                          ),
                          child: selectedLanguage == langCode
                              ? Center(
                                  child: Container(
                                    width: 10,
                                    height: 10,
                                    decoration: const BoxDecoration(
                                      color: AppTheme.primaryGreen,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                )
                              : null,
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                AppLocalizations.languageNames[langCode] ?? '',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                      color: AppTheme.primaryGreen,
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                _getLanguageExample(langCode),
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(
                                      color: AppTheme.textLight,
                                    ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.check_circle,
                          color: selectedLanguage == langCode
                              ? AppTheme.accentYellow
                              : Colors.transparent,
                          size: 24,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),

            const Spacer(),

            // Continue Button
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.accentYellow,
                  foregroundColor: AppTheme.primaryGreen,
                ),
                child: Text(
                  AppLocalizations.getText('ok', selectedLanguage),
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getLanguageExample(String langCode) {
    switch (langCode) {
      case 'en':
        return 'Farm Management Platform';
      case 'hi':
        return 'खेती प्रबंधन मंच';
      case 'mr':
        return 'शेती व्यवस्थापन प्लॅटफॉर्म';
      default:
        return '';
    }
  }
}
