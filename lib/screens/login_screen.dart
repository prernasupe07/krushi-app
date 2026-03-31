import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../models/models.dart';
import '../models/app_state.dart';
import '../localization/app_localizations.dart';
import '../localization/locale_provider.dart';
import 'farmer_dashboard.dart';
import 'worker_dashboard.dart';
import 'equipment_owner_dashboard.dart';
import 'language_selection_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  String? selectedRole;
  bool obscurePassword = true;
  late LocaleProvider localeProvider;

  @override
  void initState() {
    super.initState();
    localeProvider = LocaleProvider();
    // Initialize selectedRole based on current language
    final lang = localeProvider.currentLanguage;
    selectedRole = AppLocalizations.getText('farmer', lang);
    localeProvider.addListener(_onLanguageChanged);
  }

  void _onLanguageChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    localeProvider.removeListener(_onLanguageChanged);
    nameController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void _handleLogin() {
    if (nameController.text.isEmpty ||
        phoneController.text.isEmpty ||
        passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.getText(
              'please_fill_all_fields',
              localeProvider.currentLanguage,
            ),
          ),
        ),
      );
      return;
    }

    if (selectedRole == null) {
      return;
    }

    final lang = localeProvider.currentLanguage;
    final farmerLabel = AppLocalizations.getText(
      'farmer',
      localeProvider.currentLanguage,
    );
    final workerLabel = AppLocalizations.getText(
      'worker',
      localeProvider.currentLanguage,
    );
    final equipmentOwnerLabel = AppLocalizations.getText(
      'equipment_owner',
      localeProvider.currentLanguage,
    );

    String userRole = 'farmer';
    if (selectedRole == workerLabel) {
      userRole = 'worker';
    } else if (selectedRole == equipmentOwnerLabel) {
      userRole = 'equipment_owner';
    }

    final user = User(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: nameController.text,
      phone: phoneController.text,
      role: userRole,
    );

    AppState().setCurrentUser(user);
    AppState().initializeSampleData();

    // Navigate to appropriate dashboard
    Widget nextScreen;

    if (selectedRole == farmerLabel) {
      nextScreen = FarmerDashboard(
        key: ValueKey(localeProvider.currentLanguage),
      );
    } else if (selectedRole == workerLabel) {
      nextScreen = WorkerDashboard(
        key: ValueKey(localeProvider.currentLanguage),
      );
    } else {
      nextScreen = EquipmentOwnerDashboard(
        key: ValueKey(localeProvider.currentLanguage),
      );
    }

    Navigator.of(
      context,
    ).pushReplacement(MaterialPageRoute(builder: (context) => nextScreen));
  }

  @override
  Widget build(BuildContext context) {
    final lang = localeProvider.currentLanguage;
    final farmerLabel = AppLocalizations.getText('farmer', lang);
    final workerLabel = AppLocalizations.getText('worker', lang);
    final equipmentOwnerLabel = AppLocalizations.getText(
      'equipment_owner',
      lang,
    );

    // Ensure selectedRole is always valid for current language
    if (selectedRole == null ||
        ![
          farmerLabel,
          workerLabel,
          equipmentOwnerLabel,
        ].contains(selectedRole)) {
      selectedRole = farmerLabel;
    }

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Center(
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => LanguageSelectionScreen(
                        onLanguageChanged: () {
                          setState(() {});
                          Navigator.pop(context);
                        },
                      ),
                    ),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: AppTheme.accentYellow,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.language,
                        color: AppTheme.primaryGreen,
                        size: 18,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        AppLocalizations.languageNames[lang] ?? 'EN',
                        style: const TextStyle(
                          color: AppTheme.primaryGreen,
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            children: [
              // Header Section
              SizedBox(height: MediaQuery.of(context).size.height * 0.06),
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: AppTheme.primaryGreen,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.primaryGreen.withOpacity(0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.agriculture,
                  size: 60,
                  color: AppTheme.accentYellow,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                AppLocalizations.getText('app_title', lang),
                style: Theme.of(context).textTheme.displayMedium?.copyWith(
                  color: AppTheme.primaryGreen,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                AppLocalizations.getText('tagline', lang),
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(color: AppTheme.textLight),
              ),
              const SizedBox(height: 40),

              // Role Selection
              Text(
                AppLocalizations.getText('select_role', lang),
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: AppTheme.borderColor, width: 1.5),
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.white,
                ),
                child: DropdownButton<String>(
                  value: selectedRole,
                  isExpanded: true,
                  underline: const SizedBox(),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  items: [farmerLabel, workerLabel, equipmentOwnerLabel].map((
                    String role,
                  ) {
                    return DropdownMenuItem<String>(
                      value: role,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        child: Row(
                          children: [
                            Icon(
                              role == farmerLabel
                                  ? Icons.eco
                                  : role == workerLabel
                                  ? Icons.person_outline
                                  : Icons.construction,
                              color: AppTheme.primaryGreen,
                            ),
                            const SizedBox(width: 12),
                            Text(
                              role,
                              style: Theme.of(context).textTheme.bodyLarge,
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                  onChanged: (String? newRole) {
                    setState(() {
                      selectedRole = newRole!;
                    });
                  },
                ),
              ),
              const SizedBox(height: 24),

              // Name Field
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  hintText: AppLocalizations.getText('full_name', lang),
                  prefixIcon: const Icon(
                    Icons.person,
                    color: AppTheme.primaryGreen,
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Phone Field
              TextField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  hintText: AppLocalizations.getText('phone_number', lang),
                  prefixIcon: const Icon(
                    Icons.phone,
                    color: AppTheme.primaryGreen,
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Password Field
              TextField(
                controller: passwordController,
                obscureText: obscurePassword,
                decoration: InputDecoration(
                  hintText: AppLocalizations.getText('password', lang),
                  prefixIcon: const Icon(
                    Icons.lock,
                    color: AppTheme.primaryGreen,
                  ),
                  suffixIcon: IconButton(
                    icon: Icon(
                      obscurePassword ? Icons.visibility : Icons.visibility_off,
                      color: AppTheme.textLight,
                    ),
                    onPressed: () {
                      setState(() {
                        obscurePassword = !obscurePassword;
                      });
                    },
                  ),
                ),
              ),
              const SizedBox(height: 32),

              // Login Button
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: _handleLogin,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.accentYellow,
                    foregroundColor: AppTheme.primaryGreen,
                  ),
                  child: Text(AppLocalizations.getText('login', lang)),
                ),
              ),
              const SizedBox(height: 16),

              // Sign Up Link
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    AppLocalizations.getText('dont_have_account', lang),
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Text(AppLocalizations.getText('sign_up', lang)),
                  ),
                ],
              ),
              SizedBox(height: MediaQuery.of(context).size.height * 0.04),
            ],
          ),
        ),
      ),
    );
  }
}
