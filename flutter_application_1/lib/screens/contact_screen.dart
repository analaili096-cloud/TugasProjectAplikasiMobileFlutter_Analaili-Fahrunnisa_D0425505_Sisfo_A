import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key});

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _messageController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    if (!_formKey.currentState!.validate()) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Pesan terkirim. Terima kasih sudah menghubungi kami!'),
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.forest,
      ),
    );
    _formKey.currentState!.reset();
    _nameController.clear();
    _emailController.clear();
    _messageController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1120),
          child: Padding(
            padding: const EdgeInsets.all(26),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'SAY HELLO',
                  style: TextStyle(
                    color: AppColors.matcha,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 2,
                    fontSize: 11,
                  ),
                ),
                const SizedBox(height: 9),
                Text(
                  'We’d love to\\nhear from you.',
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    fontSize: 52,
                  ),
                ),
                const SizedBox(height: 24),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final narrow = constraints.maxWidth < 720;
                    final info = Column(
                      children: [
                        _contactItem(
                          Icons.location_on_outlined,
                          'Kunjungi kami',
                          'Jl. Kemang Raya No. 18, Jakarta Selatan',
                        ),
                        _contactItem(
                          Icons.phone_outlined,
                          'WhatsApp',
                          '+62 812-3456-7890',
                        ),
                        _contactItem(
                          Icons.mail_outline_rounded,
                          'Email',
                          'hello@matchahouse.id',
                        ),
                        _contactItem(
                          Icons.camera_alt_outlined,
                          'Instagram',
                          '@matchahouse.id',
                        ),
                        _contactItem(
                          Icons.schedule_outlined,
                          'Jam operasional',
                          'Setiap hari · 09.00 – 21.00 WIB',
                        ),
                      ],
                    );
                    final form = Container(
                      padding: const EdgeInsets.all(22),
                      decoration: BoxDecoration(
                        color: AppColors.paper,
                        border: Border.all(color: AppColors.sage),
                        borderRadius: BorderRadius.circular(23),
                      ),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Kirim pesan',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 21,
                              ),
                            ),
                            const SizedBox(height: 17),
                            TextFormField(
                              controller: _nameController,
                              decoration: const InputDecoration(
                                labelText: 'Nama',
                              ),
                              validator: (value) => value == null ||
                                      value.trim().isEmpty
                                  ? 'Nama wajib diisi'
                                  : null,
                            ),
                            const SizedBox(height: 12),
                            TextFormField(
                              controller: _emailController,
                              keyboardType: TextInputType.emailAddress,
                              decoration: const InputDecoration(
                                labelText: 'Email',
                              ),
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return 'Email wajib diisi';
                                }
                                if (!RegExp(
                                  r'^[^@]+@[^@]+\.[^@]+$',
                                ).hasMatch(value.trim())) {
                                  return 'Masukkan alamat email yang valid';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 12),
                            TextFormField(
                              controller: _messageController,
                              maxLines: 4,
                              decoration: const InputDecoration(
                                labelText: 'Pesan',
                                alignLabelWithHint: true,
                              ),
                              validator: (value) => value == null ||
                                      value.trim().isEmpty
                                  ? 'Pesan wajib diisi'
                                  : null,
                            ),
                            const SizedBox(height: 15),
                            SizedBox(
                              width: double.infinity,
                              child: FilledButton.icon(
                                onPressed: _sendMessage,
                                icon: const Icon(Icons.send_rounded, size: 17),
                                label: const Text('Kirim Pesan'),
                                style: FilledButton.styleFrom(
                                  backgroundColor: AppColors.forest,
                                  padding: const EdgeInsets.all(16),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                    return narrow
                        ? Column(
                            children: [info, const SizedBox(height: 18), form],
                          )
                        : Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(child: info),
                              const SizedBox(width: 24),
                              Expanded(child: form),
                            ],
                          );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _contactItem(IconData icon, String title, String value) => Container(
    width: double.infinity,
    margin: const EdgeInsets.only(bottom: 11),
    padding: const EdgeInsets.all(17),
    decoration: BoxDecoration(
      color: AppColors.paper,
      borderRadius: BorderRadius.circular(17),
      border: Border.all(color: AppColors.sage),
    ),
    child: Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppColors.sage.withValues(alpha: .55),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: AppColors.forest, size: 20),
        ),
        const SizedBox(width: 13),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: AppColors.ink,
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 3),
              Text(value, style: const TextStyle(fontSize: 12)),
            ],
          ),
        ),
      ],
    ),
  );
}
