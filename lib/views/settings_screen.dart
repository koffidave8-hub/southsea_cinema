import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:southsea_cinema/constants.dart';
import 'package:southsea_cinema/widgets/primary_button.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  static const String addressKey = 'customer_address';
  static const String emailKey = 'customer_email';
  static const String patronKey = 'patron_number';
  static const String newsKey = 'news_subscribed';

  final SharedPreferencesAsync _preferences = SharedPreferencesAsync();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _patronController = TextEditingController();
  bool _newsSubscribed = false;
  bool _isLoading = true;
  String _message = '';

  @override
  void initState() {
    super.initState();
    _loadPreferences();
  }

  Future<void> _loadPreferences() async {
    final String? address = await _preferences.getString(addressKey);
    final String? email = await _preferences.getString(emailKey);
    final String? patron = await _preferences.getString(patronKey);
    final bool? news = await _preferences.getBool(newsKey);
    if (!mounted) return;
    setState(() {
      _addressController.text = address ?? '';
      _emailController.text = email ?? '';
      _patronController.text = patron ?? '';
      _newsSubscribed = news ?? false;
      _isLoading = false;
    });
  }

  Future<void> _savePreferences() async {
    await _preferences.setString(addressKey, _addressController.text);
    await _preferences.setString(emailKey, _emailController.text);
    await _preferences.setString(patronKey, _patronController.text);
    await _preferences.setBool(newsKey, _newsSubscribed);
    if (!mounted) return;
    setState(() {
      _message = 'Settings saved';
    });
  }

  InputDecoration _fieldDecoration({Widget? suffixIcon}) {
    return InputDecoration(
      filled: true,
      fillColor: cinemaSurface,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 18,
      ),
      suffixIcon: suffixIcon,
      enabledBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.zero,
        borderSide: BorderSide(color: Color(0xFF3D4350)),
      ),
      focusedBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.zero,
        borderSide: BorderSide(color: cinemaBrand, width: 2),
      ),
    );
  }

  Widget _fieldLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        text,
        style: const TextStyle(
          color: cinemaFontMuted,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _addressController.dispose();
    _emailController.dispose();
    _patronController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(22, 28, 22, 22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text(
                      'My Settings',
                      style: TextStyle(
                        color: cinemaFontWhite,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 42),
                    _fieldLabel('Address'),
                    TextField(
                      key: const Key('addressField'),
                      controller: _addressController,
                      minLines: 4,
                      maxLines: 4,
                      style: const TextStyle(
                        color: cinemaFontWhite,
                        fontSize: 20,
                      ),
                      decoration: _fieldDecoration(
                        suffixIcon: IconButton(
                          tooltip: 'Clear address',
                          icon: const Icon(Icons.close),
                          onPressed: _addressController.clear,
                        ),
                      ),
                    ),
                    const SizedBox(height: 34),
                    _fieldLabel('Email Address'),
                    TextField(
                      key: const Key('emailField'),
                      controller: _emailController,
                      decoration: _fieldDecoration(),
                      style: const TextStyle(
                        color: cinemaFontWhite,
                        fontSize: 20,
                      ),
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 34),
                    _fieldLabel('Patron Number'),
                    TextField(
                      key: const Key('patronNumberField'),
                      controller: _patronController,
                      decoration: _fieldDecoration(),
                      style: const TextStyle(
                        color: cinemaFontWhite,
                        fontSize: 20,
                      ),
                    ),
                    const SizedBox(height: 34),
                    const Text(
                      'Preferences',
                      style: TextStyle(
                        color: cinemaFontMuted,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text(
                        'Receive news by email',
                        style: TextStyle(
                          color: cinemaFontWhite,
                          fontSize: 18,
                        ),
                      ),
                      value: _newsSubscribed,
                      activeTrackColor: cinemaBrandDark,
                      activeThumbColor: cinemaBrand,
                      onChanged: (bool value) {
                        setState(() {
                          _newsSubscribed = value;
                        });
                      },
                    ),
                    const SizedBox(height: 42),
                    LayoutBuilder(
                      builder: (BuildContext context, BoxConstraints size) {
                        final double availableWidth = size.maxWidth;
                        final double cancelWidth = availableWidth < 450
                            ? (availableWidth - 16) * .38
                            : 155;
                        final double saveWidth = availableWidth < 450
                            ? (availableWidth - 16) * .62
                            : 252;
                        return Row(
                          children: [
                            SizedBox(
                              width: cancelWidth,
                              height: 54,
                              child: PrimaryButton(
                                label: 'CANCEL',
                                backgroundColor: cinemaSurface,
                                onPressed: () {
                                  Navigator.of(context).maybePop();
                                },
                              ),
                            ),
                            const SizedBox(width: 16),
                            SizedBox(
                              width: saveWidth,
                              height: 54,
                              child: PrimaryButton(
                                label: 'SAVE SETTINGS',
                                backgroundColor: cinemaBrand,
                                onPressed: _savePreferences,
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                    if (_message.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      Text(_message),
                    ],
                  ],
                ),
              ),
            ),
    );
  }
}
