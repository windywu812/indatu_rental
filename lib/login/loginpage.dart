import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:indatu_rental/l10n/app_localizations.dart';
import 'package:indatu_rental/helper/phone_number_formatter.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({
    super.key,
    required this.onSignedIn,
    required this.onSwitchLocale,
  });
  final VoidCallback onSignedIn;
  final VoidCallback onSwitchLocale;

  @override
  State<LoginPage> createState() => _LoginPageState();
}

enum FormType { login, register }

enum AccountType { personal, business }

class _LoginPageState extends State<LoginPage> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _dateController.dispose();
    super.dispose();
  }

  final SupabaseClient supabase = Supabase.instance.client;

  String? _email;
  String? _password;
  String? _fullName;
  String? _phoneNumber;
  String? _placeOfBirth;
  DateTime? _dateOfBirth;
  final TextEditingController _dateController = TextEditingController();
  String? _companyName;
  FormType _formType = FormType.login;
  AccountType _accountType = AccountType.personal;
  bool _obscurePassword = true;
  bool _isLoading = false;

  Future<void> validateAndSubmit() async {
    if (!formKey.currentState!.validate()) return;
    formKey.currentState!.save();

    setState(() => _isLoading = true);

    try {
      if (_formType == FormType.login) {
        final AuthResponse response = await supabase.auth.signInWithPassword(
          email: _email!,
          password: _password!,
        );

        if (response.user == null) {
          showError(AppLocalizations.of(context)!.invalidEmailPassword);
          return;
        }

        widget.onSignedIn();
      } else {
        // ✅ Gunakan signUp dari Supabase SDK dengan metadata
        final Map<String, dynamic> metadata = {
          'account_type': _accountType == AccountType.personal
              ? 'personal'
              : 'business',
        };

        if (_accountType == AccountType.personal) {
          metadata.addAll({
            'full_name': _fullName,
            'phone_number': _phoneNumber,
            'place_of_birth': _placeOfBirth,
            'date_of_birth': _dateOfBirth?.toIso8601String(),
          });
        } else {
          metadata.addAll({
            'company_name': _companyName,
            'phone_number': _phoneNumber,
          });
        }

        final AuthResponse response = await supabase.auth.signUp(
          email: _email!,
          password: _password!,
          data: metadata,
        );

        if (response.user != null) {
          showSuccess(AppLocalizations.of(context)!.accountCreated);
          moveToLogin();
        } else {
          showError(AppLocalizations.of(context)!.userCreationFailed);
        }
      }
    } on AuthException catch (e) {
      showError(e.message);
    } catch (e) {
      showError(AppLocalizations.of(context)!.unexpectedError(e.toString()));
    } finally {
      setState(() => _isLoading = false);
    }
  }

  void showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red),
    );
  }

  void showSuccess(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.green),
    );
  }

  void moveToRegister() {
    formKey.currentState?.reset();
    setState(() => _formType = FormType.register);
  }

  void moveToLogin() {
    formKey.currentState?.reset();
    setState(() => _formType = FormType.login);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                const SizedBox(height: 40),

                // Language Toggle at top right
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: DropdownButton<String>(
                        value: Localizations.localeOf(context).languageCode,
                        underline: Container(),
                        icon: Icon(
                          Icons.keyboard_arrow_down,
                          color: Colors.blue[600],
                          size: 18,
                        ),
                        items: [
                          DropdownMenuItem(
                            value: 'id',
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Text(
                                  '🇮🇩',
                                  style: TextStyle(fontSize: 16),
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  AppLocalizations.of(context)!.indonesia,
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.grey[700],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          DropdownMenuItem(
                            value: 'en',
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Text(
                                  '🇺🇸',
                                  style: TextStyle(fontSize: 16),
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  AppLocalizations.of(context)!.english,
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.grey[700],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                        onChanged: (value) {
                          if (value != null &&
                              value !=
                                  Localizations.localeOf(
                                    context,
                                  ).languageCode) {
                            widget.onSwitchLocale();
                          }
                        },
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 40),

                // Main Login Card
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const SizedBox(height: 32),
                      // Welcome Text
                      Text(
                        _formType == FormType.login
                            ? AppLocalizations.of(context)!.welcomeBack
                            : AppLocalizations.of(context)!.createAccount,
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                        textAlign: TextAlign.center,
                      ),

                      const SizedBox(height: 8),

                      Text(
                        _formType == FormType.login
                            ? AppLocalizations.of(context)!.signInToContinue
                            : AppLocalizations.of(
                                context,
                              )!.createAccountToGetStarted,
                        style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                        textAlign: TextAlign.center,
                      ),

                      const SizedBox(height: 40),

                      // Account Type Selection (only show for register)
                      if (_formType == FormType.register) ...[
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: Colors.grey[100],
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      _accountType = AccountType.personal;
                                    });
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 12,
                                    ),
                                    decoration: BoxDecoration(
                                      color:
                                          _accountType == AccountType.personal
                                          ? Colors.blue[600]
                                          : Colors.transparent,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.person_outline,
                                          color:
                                              _accountType ==
                                                  AccountType.personal
                                              ? Colors.white
                                              : Colors.grey[600],
                                          size: 20,
                                        ),
                                        const SizedBox(width: 8),
                                        Text(
                                          AppLocalizations.of(
                                            context,
                                          )!.personal,
                                          style: TextStyle(
                                            color:
                                                _accountType ==
                                                    AccountType.personal
                                                ? Colors.white
                                                : Colors.grey[700],
                                            fontWeight: FontWeight.w600,
                                            fontSize: 14,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      _accountType = AccountType.business;
                                    });
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 12,
                                    ),
                                    decoration: BoxDecoration(
                                      color:
                                          _accountType == AccountType.business
                                          ? Colors.blue[600]
                                          : Colors.transparent,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.business_outlined,
                                          color:
                                              _accountType ==
                                                  AccountType.business
                                              ? Colors.white
                                              : Colors.grey[600],
                                          size: 20,
                                        ),
                                        const SizedBox(width: 8),
                                        Text(
                                          AppLocalizations.of(
                                            context,
                                          )!.business,
                                          style: TextStyle(
                                            color:
                                                _accountType ==
                                                    AccountType.business
                                                ? Colors.white
                                                : Colors.grey[700],
                                            fontWeight: FontWeight.w600,
                                            fontSize: 14,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                      ],

                      // Form
                      Form(
                        key: formKey,
                        child: Column(
                          children: [
                            // Email Field
                            TextFormField(
                              decoration: InputDecoration(
                                labelText: AppLocalizations.of(context)!.email,
                                prefixIcon: Icon(
                                  Icons.email_outlined,
                                  color: Colors.blue[600],
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(
                                    color: Colors.grey[300]!,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(
                                    color: Colors.blue[600]!,
                                    width: 2,
                                  ),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(
                                    color: Colors.grey[300]!,
                                  ),
                                ),
                                filled: true,
                                fillColor: Colors.grey[50],
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 16,
                                ),
                              ),
                              validator: (value) =>
                                  (value == null || value.isEmpty)
                                  ? AppLocalizations.of(context)!.emailRequired
                                  : null,
                              onSaved: (value) => _email = value,
                              keyboardType: TextInputType.emailAddress,
                            ),

                            const SizedBox(height: 20),

                            // Password Field
                            TextFormField(
                              decoration: InputDecoration(
                                labelText: AppLocalizations.of(
                                  context,
                                )!.password,
                                prefixIcon: Icon(
                                  Icons.lock_outline,
                                  color: Colors.blue[600],
                                ),
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    _obscurePassword
                                        ? Icons.visibility_off_outlined
                                        : Icons.visibility_outlined,
                                    color: Colors.grey[600],
                                  ),
                                  onPressed: () => setState(
                                    () => _obscurePassword = !_obscurePassword,
                                  ),
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(
                                    color: Colors.grey[300]!,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(
                                    color: Colors.blue[600]!,
                                    width: 2,
                                  ),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(
                                    color: Colors.grey[300]!,
                                  ),
                                ),
                                filled: true,
                                fillColor: Colors.grey[50],
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 16,
                                ),
                              ),
                              obscureText: _obscurePassword,
                              validator: (value) =>
                                  (value == null || value.length < 6)
                                  ? AppLocalizations.of(
                                      context,
                                    )!.passwordMinLength
                                  : null,
                              onSaved: (value) => _password = value,
                            ),

                            if (_formType == FormType.register) ...[
                              const SizedBox(height: 20),

                              if (_accountType == AccountType.personal) ...[
                                // Full Name Field
                                TextFormField(
                                  decoration: InputDecoration(
                                    labelText: AppLocalizations.of(
                                      context,
                                    )!.fullName,
                                    prefixIcon: Icon(
                                      Icons.person_outline,
                                      color: Colors.blue[600],
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: BorderSide(
                                        color: Colors.grey[300]!,
                                      ),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: BorderSide(
                                        color: Colors.blue[600]!,
                                        width: 2,
                                      ),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: BorderSide(
                                        color: Colors.grey[300]!,
                                      ),
                                    ),
                                    filled: true,
                                    fillColor: Colors.grey[50],
                                  ),
                                  validator: (value) => value?.isEmpty ?? true
                                      ? '${AppLocalizations.of(context)!.fullName} is required'
                                      : null,
                                  onSaved: (value) => _fullName = value,
                                ),

                                const SizedBox(height: 20),

                                // Phone Number Field
                                TextFormField(
                                  decoration: InputDecoration(
                                    labelText: 'Phone Number',
                                    prefixIcon: Icon(
                                      Icons.phone_outlined,
                                      color: Colors.blue[600],
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: BorderSide(
                                        color: Colors.grey[300]!,
                                      ),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: BorderSide(
                                        color: Colors.blue[600]!,
                                        width: 2,
                                      ),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: BorderSide(
                                        color: Colors.grey[300]!,
                                      ),
                                    ),
                                    filled: true,
                                    fillColor: Colors.grey[50],
                                  ),
                                  keyboardType: TextInputType.phone,
                                  inputFormatters: [PhoneNumberFormatter()],
                                  validator: (value) => value?.isEmpty ?? true
                                      ? AppLocalizations.of(
                                          context,
                                        )!.fieldRequired(
                                          AppLocalizations.of(
                                            context,
                                          )!.phoneNumber,
                                        )
                                      : null,
                                  onSaved: (value) => _phoneNumber = value,
                                ),

                                const SizedBox(height: 20),

                                // Place of Birth Field
                                TextFormField(
                                  decoration: InputDecoration(
                                    labelText: AppLocalizations.of(
                                      context,
                                    )!.placeOfBirth,
                                    prefixIcon: Icon(
                                      Icons.location_city_outlined,
                                      color: Colors.blue[600],
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: BorderSide(
                                        color: Colors.grey[300]!,
                                      ),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: BorderSide(
                                        color: Colors.blue[600]!,
                                        width: 2,
                                      ),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: BorderSide(
                                        color: Colors.grey[300]!,
                                      ),
                                    ),
                                    filled: true,
                                    fillColor: Colors.grey[50],
                                  ),
                                  validator: (value) => value?.isEmpty ?? true
                                      ? 'Tempat lahir wajib diisi'
                                      : null,
                                  onSaved: (value) => _placeOfBirth = value,
                                ),

                                const SizedBox(height: 20),

                                // Date of Birth Field
                                TextFormField(
                                  controller: _dateController,
                                  readOnly: true,
                                  decoration: InputDecoration(
                                    labelText: AppLocalizations.of(
                                      context,
                                    )!.dateOfBirth,
                                    prefixIcon: Icon(
                                      Icons.calendar_today_outlined,
                                      color: Colors.blue[600],
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: BorderSide(
                                        color: Colors.grey[300]!,
                                      ),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: BorderSide(
                                        color: Colors.blue[600]!,
                                        width: 2,
                                      ),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: BorderSide(
                                        color: Colors.grey[300]!,
                                      ),
                                    ),
                                    filled: true,
                                    fillColor: Colors.grey[50],
                                  ),
                                  onTap: () async {
                                    final DateTime? picked =
                                        await showDatePicker(
                                          context: context,
                                          initialDate: DateTime.now(),
                                          firstDate: DateTime(1900),
                                          lastDate: DateTime.now(),
                                          builder: (context, child) {
                                            return Theme(
                                              data: Theme.of(context).copyWith(
                                                colorScheme: ColorScheme.light(
                                                  primary: Colors.blue[600]!,
                                                  onPrimary: Colors.white,
                                                  surface: Colors.white,
                                                  onSurface: Colors.black,
                                                ),
                                              ),
                                              child: child!,
                                            );
                                          },
                                        );
                                    if (picked != null) {
                                      setState(() {
                                        _dateOfBirth = picked;
                                        _dateController.text =
                                            "${picked.day}/${picked.month}/${picked.year}";
                                      });
                                    }
                                  },
                                  validator: (value) => value?.isEmpty ?? true
                                      ? AppLocalizations.of(
                                          context,
                                        )!.fieldRequired(
                                          AppLocalizations.of(
                                            context,
                                          )!.dateOfBirth,
                                        )
                                      : null,
                                ),
                              ],

                              if (_accountType == AccountType.business) ...[
                                // Company Name Field
                                TextFormField(
                                  decoration: InputDecoration(
                                    labelText: AppLocalizations.of(
                                      context,
                                    )!.companyName,
                                    prefixIcon: Icon(
                                      Icons.business_outlined,
                                      color: Colors.blue[600],
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: BorderSide(
                                        color: Colors.grey[300]!,
                                      ),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: BorderSide(
                                        color: Colors.blue[600]!,
                                        width: 2,
                                      ),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: BorderSide(
                                        color: Colors.grey[300]!,
                                      ),
                                    ),
                                    filled: true,
                                    fillColor: Colors.grey[50],
                                  ),
                                  validator: (value) => value?.isEmpty ?? true
                                      ? AppLocalizations.of(
                                          context,
                                        )!.fieldRequired(
                                          AppLocalizations.of(
                                            context,
                                          )!.companyName,
                                        )
                                      : null,
                                  onSaved: (value) => _companyName = value,
                                ),

                                const SizedBox(height: 20),

                                // Business Phone Number Field
                                TextFormField(
                                  decoration: InputDecoration(
                                    labelText: AppLocalizations.of(
                                      context,
                                    )!.phoneNumber,
                                    prefixIcon: Icon(
                                      Icons.phone_outlined,
                                      color: Colors.blue[600],
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: BorderSide(
                                        color: Colors.grey[300]!,
                                      ),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: BorderSide(
                                        color: Colors.blue[600]!,
                                        width: 2,
                                      ),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: BorderSide(
                                        color: Colors.grey[300]!,
                                      ),
                                    ),
                                    filled: true,
                                    fillColor: Colors.grey[50],
                                  ),
                                  keyboardType: TextInputType.phone,
                                  inputFormatters: [PhoneNumberFormatter()],
                                  validator: (value) => value?.isEmpty ?? true
                                      ? 'Nomor HP wajib diisi'
                                      : null,
                                  onSaved: (value) => _phoneNumber = value,
                                ),
                              ],
                            ],
                          ],
                        ),
                      ),

                      const SizedBox(height: 32),

                      // Submit Button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _isLoading ? null : validateAndSubmit,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue[600],
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            elevation: 0,
                            shadowColor: Colors.transparent,
                          ),
                          child: _isLoading
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2,
                                  ),
                                )
                              : Text(
                                  _formType == FormType.login
                                      ? AppLocalizations.of(context)!.login
                                      : AppLocalizations.of(context)!.register,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Toggle Between Login/Register
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            _formType == FormType.login
                                ? "${AppLocalizations.of(context)!.dontHaveAccount.split('?')[0]}? "
                                : "${AppLocalizations.of(context)!.alreadyHaveAccount.split('?')[0]}? ",
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 14,
                            ),
                          ),
                          GestureDetector(
                            onTap: _formType == FormType.login
                                ? moveToRegister
                                : moveToLogin,
                            child: Text(
                              _formType == FormType.login
                                  ? AppLocalizations.of(context)!.register
                                  : AppLocalizations.of(context)!.login,
                              style: TextStyle(
                                color: Colors.blue[600],
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
