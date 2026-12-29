import 'package:flutter/material.dart';
import 'package:gharkhoj/app/theme/app_colors.dart';
import 'package:gharkhoj/core/routes/app.route.dart';
import 'package:gharkhoj/features/auth/presentation/pages/login_page.dart';

// Colors specific to the profile design.
const _blue = Color(0xFF3662E3);
const _blueLight = Color(0xFFEFF6FF);
const _ink = Color(0xFF0F172A);
const _label = Color(0xFF1E293B);
const _muted = Color(0xFF64748B);
const _hint = Color(0xFF94A3B8);
const _tabBackground = Color(0xFFF1F5F9);
const _cardBorder = Color(0xFFE2E8F0);
const _fieldBorder = Color(0xFFCBD5E1);
const _red = Color(0xFFC5352B);

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // TODO: replace the hardcoded values with real user data later
  static const _email = 'rajdut@example.com';
  static const _savedCount = 2;
  static const _roles = ['Renter', 'Owner'];

  String _name = 'Rajdut';
  String _phone = '9841234567';
  String _role = 'Renter';

  late final _nameController = TextEditingController(text: _name);
  late final _phoneController = TextEditingController(text: _phone);
  late String _selectedRole = _role;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _saveChanges() {
    FocusScope.of(context).unfocus();
    // TODO: save to the database later
    setState(() {
      _name = _nameController.text.trim();
      _phone = _phoneController.text.trim();
      _role = _selectedRole;
    });
  }

  void _logout() {
    // TODO: clear real session later
    AppRoutes.pushAndRemoveUntil(context, const LoginPage());
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildHeader(),
            const SizedBox(height: 24),
            _buildTabs(),
            const SizedBox(height: 20),
            _buildUserCard(),
            const SizedBox(height: 20),
            _buildDetailsCard(),
            const SizedBox(height: 20),
            _buildLogoutButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'GharKhoj Account',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: _muted,
                ),
              ),
              SizedBox(height: 4),
              Text(
                'My Profile',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: _ink,
                ),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
          decoration: BoxDecoration(
            color: _blueLight,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            _role,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: _blue,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTabs() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: _tabBackground,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          // TODO: open the saved listings when that screen is ready
          _buildTab('Saved ($_savedCount)', selected: false),
          _buildTab('My Profile', selected: true),
        ],
      ),
    );
  }

  Widget _buildTab(String text, {required bool selected}) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: selected
            ? BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(12),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x0F000000),
                    blurRadius: 3,
                    offset: Offset(0, 1),
                  ),
                ],
              )
            : null,
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: selected ? _ink : _muted,
          ),
        ),
      ),
    );
  }

  Widget _buildUserCard() {
    return _ProfileCard(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          CircleAvatar(
            radius: 27,
            backgroundColor: _blue,
            child: Text(
              _name.isEmpty ? '?' : _name.characters.first.toUpperCase(),
              style: const TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: _ink,
                  ),
                ),
                const SizedBox(height: 1),
                const Text(
                  _email,
                  style: TextStyle(fontSize: 14, color: _muted),
                ),
                Text(
                  '$_phone • $_role',
                  style: const TextStyle(fontSize: 14, color: _muted),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailsCard() {
    return _ProfileCard(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Editable',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: _hint,
                ),
              ),
              Text(
                'Account Details',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: _ink,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const _FieldLabel('Full Name'),
          TextField(
            controller: _nameController,
            textCapitalization: TextCapitalization.words,
            style: const TextStyle(fontSize: 15, color: _ink),
            decoration: _fieldDecoration(_fieldBorder),
          ),
          const SizedBox(height: 16),
          const _FieldLabel('Phone Number'),
          TextField(
            controller: _phoneController,
            keyboardType: TextInputType.phone,
            style: const TextStyle(fontSize: 15, color: _ink),
            decoration: _fieldDecoration(_fieldBorder),
          ),
          const SizedBox(height: 16),
          const _FieldLabel('Account Role'),
          DropdownButtonFormField<String>(
            initialValue: _selectedRole,
            icon: const Icon(
              Icons.keyboard_arrow_down_rounded,
              size: 22,
              color: _label,
            ),
            style: const TextStyle(fontSize: 15, color: _muted),
            dropdownColor: AppColors.background,
            borderRadius: BorderRadius.circular(12),
            decoration: _fieldDecoration(_cardBorder),
            items: [
              for (final role in _roles)
                DropdownMenuItem(value: role, child: Text(role)),
            ],
            onChanged: (role) {
              if (role != null) setState(() => _selectedRole = role);
            },
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: _saveChanges,
            style: ElevatedButton.styleFrom(
              backgroundColor: _blue,
              minimumSize: const Size(double.infinity, 44),
              textStyle: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
            child: const Text('Save Changes'),
          ),
        ],
      ),
    );
  }

  Widget _buildLogoutButton() {
    return OutlinedButton.icon(
      onPressed: _logout,
      style: OutlinedButton.styleFrom(
        foregroundColor: _red,
        minimumSize: const Size(double.infinity, 46),
        side: const BorderSide(color: _cardBorder),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
      ),
      icon: const Icon(Icons.logout_rounded, size: 18),
      label: const Text('Log Out'),
    );
  }

  InputDecoration _fieldDecoration(Color borderColor) {
    return InputDecoration(
      isDense: true,
      fillColor: AppColors.background,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: borderColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: _blue, width: 1.5),
      ),
    );
  }
}

class _ProfileCard extends StatelessWidget {
  const _ProfileCard({required this.padding, required this.child});

  final EdgeInsets padding;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _cardBorder),
      ),
      child: child,
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: _label,
        ),
      ),
    );
  }
}
