import 'package:flutter/material.dart';

import '../../../core/data/mock_profile.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/styliq_widgets.dart';

/// Edit Profile — Figma node 2-6114 (390 x 984 scroll content).
/// Static mock form; no live services.
class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late final TextEditingController _name =
      TextEditingController(text: MockProfile.name);
  late final TextEditingController _handle =
      TextEditingController(text: MockProfile.handle);
  late final TextEditingController _email =
      TextEditingController(text: MockProfile.email);
  late final TextEditingController _phone =
      TextEditingController(text: MockProfile.phone);
  String _bias = MockProfile.bias;

  @override
  void dispose() {
    _name.dispose();
    _handle.dispose();
    _email.dispose();
    _phone.dispose();
    super.dispose();
  }

  /// Save writes the edits into the mock profile; Cancel discards them.
  void _save() {
    MockProfile.name = _name.text.trim().isEmpty ? MockProfile.name : _name.text.trim();
    MockProfile.handle = _handle.text.trim();
    MockProfile.email = _email.text.trim();
    MockProfile.phone = _phone.text.trim();
    MockProfile.bias = _bias;
    Navigator.of(context).maybePop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.ivory,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          children: [
            const SizedBox(height: 8),
            Row(
              children: [
                Container(
                  width: 40, height: 40,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    border: Border.all(color: AppColors.border),
                  ),
                  child: const Icon(Icons.arrow_back, size: 18),
                ),
                const SizedBox(width: 12),
                Text('Edit Profile',
                    style: AppTextStyles.headlineSerif.copyWith(fontSize: 21)),
                const Spacer(),
                const LanguageToggle(),
                const SizedBox(width: 8),
                const CircleAvatar(
                  radius: 17,
                  backgroundImage: AssetImage('assets/images/avatar.jpg'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Center(
              child: Stack(
                children: [
                  const CircleAvatar(
                    radius: 44,
                    backgroundImage: AssetImage('assets/images/avatar.jpg'),
                  ),
                  Positioned(
                    right: 0,
                    bottom: 2,
                    child: Container(
                      width: 26, height: 26,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.ink,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      child: const Icon(Icons.photo_camera, size: 12, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.auto_awesome, size: 12, color: AppColors.bronze),
                  const SizedBox(width: 5),
                  Text('Change Atelier Portrait',
                      style: AppTextStyles.label.copyWith(fontSize: 11.5, color: AppColors.ink)),
                ],
              ),
            ),
            const SizedBox(height: 16),
            _FieldBlock(
              label: 'FULL NAME',
              controller: _name,
              icon: Icons.person_outline,
            ),
            const SizedBox(height: 12),
            _FieldBlock(
              label: 'WARDROBE HANDLE',
              controller: _handle,
              icon: Icons.alternate_email,
            ),
            const SizedBox(height: 12),
            _FieldBlock(
              label: 'EMAIL ADDRESS',
              controller: _email,
              icon: Icons.mail_outline,
              verified: true,
            ),
            const SizedBox(height: 12),
            _FieldBlock(
              label: 'PHONE NUMBER',
              controller: _phone,
              icon: Icons.phone_outlined,
              optional: true,
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Text('STYLING & TAILORING BIAS', style: AppTextStyles.caps.copyWith(fontSize: 10)),
                const Spacer(),
                const Icon(Icons.auto_awesome, size: 13, color: AppColors.bronze),
              ],
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: AppColors.cream,
                borderRadius: BorderRadius.circular(22),
              ),
              child: Row(
                children: [
                  for (final option in const ['Feminine', 'Masculine', 'Fluid / All'])
                    Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _bias = option),
                        child: Container(
                          height: 36,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: _bias == option ? AppColors.ink : Colors.transparent,
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Text(option,
                              style: AppTextStyles.label.copyWith(
                                  fontSize: 11.5,
                                  color: _bias == option ? Colors.white : AppColors.ink)),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 6),
            Text('Calibrates AI fit algorithms and runway silhouette suggestions.',
                style: AppTextStyles.body.copyWith(fontSize: 11.5, color: AppColors.body)),
            const SizedBox(height: 14),
            Text('LOCATION & MICROCLIMATE SYNC', style: AppTextStyles.caps.copyWith(fontSize: 10)),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 17,
                    backgroundColor: AppColors.cream,
                    child: Icon(Icons.thermostat, size: 15, color: AppColors.bronze),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Paris, France',
                            style: AppTextStyles.bodyStrong.copyWith(fontSize: 14.5)),
                        Text('CET • Mild Temperate (17°C)',
                            style: AppTextStyles.body.copyWith(fontSize: 11.5, color: AppColors.body)),
                      ],
                    ),
                  ),
                  const Icon(Icons.my_location, size: 17, color: AppColors.hint),
                ],
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 54,
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.ink,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(27)),
                ),
                onPressed: _save,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('SAVE CHANGES',
                        style: AppTextStyles.button.copyWith(color: Colors.white, letterSpacing: 1.2)),
                    const SizedBox(width: 8),
                    const Icon(Icons.check, size: 16, color: Colors.white),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 50,
              child: TextButton(
                style: TextButton.styleFrom(
                  backgroundColor: AppColors.cream,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                ),
                onPressed: () => Navigator.of(context).maybePop(),
                child: Text('CANCEL',
                    style: AppTextStyles.button.copyWith(color: AppColors.ink, letterSpacing: 1.2)),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

class _FieldBlock extends StatelessWidget {
  const _FieldBlock({
    required this.label,
    required this.controller,
    required this.icon,
    this.verified = false,
    this.optional = false,
  });

  final String label;
  final TextEditingController controller;
  final IconData icon;
  final bool verified;
  final bool optional;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(label, style: AppTextStyles.caps.copyWith(fontSize: 10)),
            const Spacer(),
            if (verified)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.verified, size: 12, color: AppColors.bronze),
                  const SizedBox(width: 3),
                  Text('Verified',
                      style: AppTextStyles.label.copyWith(fontSize: 10.5, color: AppColors.bronze)),
                ],
              ),
            if (optional)
              Text('Optional',
                  style: AppTextStyles.label.copyWith(fontSize: 10.5, color: AppColors.hint)),
          ],
        ),
        const SizedBox(height: 7),
        Container(
          height: 52,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: controller,
                  style: AppTextStyles.bodyStrong.copyWith(fontSize: 14, fontWeight: FontWeight.w500),
                  decoration: const InputDecoration(
                    isDense: true,
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ),
              Icon(icon, size: 17, color: AppColors.hint),
            ],
          ),
        ),
      ],
    );
  }
}
