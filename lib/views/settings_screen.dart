import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:southsea_cinema/constants.dart';
import 'package:southsea_cinema/widgets/primary_button.dart';
import 'package:southsea_cinema/widgets/nav_drawer.dart';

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
    final String? address =
        await _preferences.getString(addressKey);
    final String? email =
        await _preferences.getString(emailKey);
    final String? patron =
        await _preferences.getString(patronKey);
    final bool? news =
        await _preferences.getBool(newsKey);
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
      appBar: AppBar(title: const Text(appTitle)),
      drawer: const NavDrawer(),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'My Settings',
                    style: TextStyle(
                      color: cinemaFontWhite,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _addressController,
                    decoration: const InputDecoration(
                      labelText: 'Address',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _emailController,
                    decoration: const InputDecoration(
                      labelText: 'Email',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _patronController,
                    decoration: const InputDecoration(
                      labelText: 'Patron number',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SwitchListTile(
                    title: const Text('Receive news and offers'),
                    value: _newsSubscribed,
                    onChanged: (bool value) {
                      setState(() {
                        _newsSubscribed = value;
                      });
                    },
                  ),
                  const SizedBox(height: 16),
                  PrimaryButton(
                    label: 'SAVE SETTINGS',
                    onPressed: _savePreferences,
                  ),
                  const SizedBox(height: 12),
                  Text(_message),
                ],
              ),
            ),
    );
  }
}
