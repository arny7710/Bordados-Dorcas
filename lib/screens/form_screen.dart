import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

enum ExperienceOption { yes, no }
enum AvailabilityOption { fullTime, partTime, hourly }

class FormScreen extends StatefulWidget {
  final VoidCallback onSuccessGoHome;

  const FormScreen({
    super.key,
    required this.onSuccessGoHome,
  });

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _idController = TextEditingController();
  final _phoneController = TextEditingController();
  final _cityController = TextEditingController();
  final _describeController = TextEditingController();
  final _motivationController = TextEditingController();

  ExperienceOption? _experience;
  AvailabilityOption? _availability;
  bool _accepted = false;
  bool _resumeAttached = false;

  @override
  void dispose() {
    _nameController.dispose();
    _idController.dispose();
    _phoneController.dispose();
    _cityController.dispose();
    _describeController.dispose();
    _motivationController.dispose();
    super.dispose();
  }

  void _resetForm() {
    _nameController.clear();
    _idController.clear();
    _phoneController.clear();
    _cityController.clear();
    _describeController.clear();
    _motivationController.clear();
    setState(() {
      _experience = null;
      _availability = null;
      _accepted = false;
      _resumeAttached = false;
    });
  }

  Future<void> _submit() async {
    final valid = _formKey.currentState?.validate() ?? false;
    final missingRequired = _experience == null || _availability == null || !_accepted;

    if (!valid || missingRequired) {
      await _showResultDialog(
        context,
        title: 'Hay campos con error o incompletos',
        message: 'Completa y vuelve a intentarlo.',
        success: false,
      );
      return;
    }

    await _showResultDialog(
      context,
      title: 'Solicitud enviada con éxito',
      message: 'Tu postulación fue registrada correctamente.',
      success: true,
    );
  }

  Future<void> _showResultDialog(
    BuildContext context, {
    required String title,
    required String message,
    required bool success,
  }) async {
    await showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text(
            title,
            style: const TextStyle(
              color: AppColors.navy,
              fontWeight: FontWeight.w700,
            ),
          ),
          content: Text(message),
          actions: [
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.navy,
                foregroundColor: AppColors.white,
              ),
              onPressed: () {
                Navigator.of(context).pop();
                if (success) {
                  _resetForm();
                  widget.onSuccessGoHome();
                }
              },
              child: const Text('Aceptar'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: const Text(
                    'Bordados Dorcas',
                    style: TextStyle(
                      color: AppColors.navy,
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                Center(
                  child: const Text(
                    'Postulación',
                    style: TextStyle(
                      color: AppColors.navy,
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                _SectionTitle(title: 'Información personal'),
                const SizedBox(height: 12),
                _TextField(controller: _nameController, label: 'Nombre completo'),
                const SizedBox(height: 12),
                _TextField(controller: _idController, label: 'Número de identificación', keyboardType: TextInputType.number),
                const SizedBox(height: 12),
                _TextField(controller: _phoneController, label: 'Teléfono', keyboardType: TextInputType.phone),
                const SizedBox(height: 12),
                _TextField(controller: _cityController, label: 'Ciudad de residencia'),
                const SizedBox(height: 18),
                _SectionTitle(title: 'Perfil del postulante'),
                const SizedBox(height: 12),
                const Text(
                  '¿Tienes experiencia bordando?',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 10,
                  children: [
                    ChoiceChip(
                      label: const Text('Sí'),
                      selected: _experience == ExperienceOption.yes,
                      onSelected: (_) => setState(() => _experience = ExperienceOption.yes),
                      selectedColor: AppColors.navy,
                      labelStyle: TextStyle(
                        color: _experience == ExperienceOption.yes ? AppColors.white : AppColors.black,
                      ),
                    ),
                    ChoiceChip(
                      label: const Text('No'),
                      selected: _experience == ExperienceOption.no,
                      onSelected: (_) => setState(() => _experience = ExperienceOption.no),
                      selectedColor: AppColors.navy,
                      labelStyle: TextStyle(
                        color: _experience == ExperienceOption.no ? AppColors.white : AppColors.black,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _describeController,
                  maxLines: 3,
                  decoration: _inputDecoration('Si tu respuesta es sí: Describe tu respuesta'),
                  validator: (_) {
                    if (_experience == ExperienceOption.yes && _describeController.text.trim().isEmpty) {
                      return 'Describe tu experiencia';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 18),
                _SectionTitle(title: 'Disponibilidad'),
                const SizedBox(height: 12),
                const Text(
                  '¿Cuánto tiempo le dedicarías?',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    ChoiceChip(
                      label: const Text('Tiempo completo'),
                      selected: _availability == AvailabilityOption.fullTime,
                      onSelected: (_) => setState(() => _availability = AvailabilityOption.fullTime),
                      selectedColor: AppColors.navy,
                      labelStyle: TextStyle(
                        color: _availability == AvailabilityOption.fullTime ? AppColors.white : AppColors.black,
                      ),
                    ),
                    ChoiceChip(
                      label: const Text('Medio tiempo'),
                      selected: _availability == AvailabilityOption.partTime,
                      onSelected: (_) => setState(() => _availability = AvailabilityOption.partTime),
                      selectedColor: AppColors.navy,
                      labelStyle: TextStyle(
                        color: _availability == AvailabilityOption.partTime ? AppColors.white : AppColors.black,
                      ),
                    ),
                    ChoiceChip(
                      label: const Text('Por horas'),
                      selected: _availability == AvailabilityOption.hourly,
                      onSelected: (_) => setState(() => _availability = AvailabilityOption.hourly),
                      selectedColor: AppColors.navy,
                      labelStyle: TextStyle(
                        color: _availability == AvailabilityOption.hourly ? AppColors.white : AppColors.black,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                _SectionTitle(title: 'Portafolio'),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: () => setState(() => _resumeAttached = true),
                  icon: const Icon(Icons.attach_file),
                  label: Text(_resumeAttached ? 'Hoja de vida adjunta' : 'Adjuntar hoja de vida'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.navy,
                    side: const BorderSide(color: AppColors.navy),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
                const SizedBox(height: 18),
                _SectionTitle(title: 'Motivación'),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _motivationController,
                  maxLines: 4,
                  decoration: _inputDecoration('Escribe tu respuesta'),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Escribe tu motivación';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 18),
                CheckboxListTile(
                  value: _accepted,
                  onChanged: (value) => setState(() => _accepted = value ?? false),
                  contentPadding: EdgeInsets.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                  title: const Text(
                    'Acepto que mi información será utilizada para el proceso de selección',
                    style: TextStyle(fontSize: 14),
                  ),
                  activeColor: AppColors.navy,
                ),
                const SizedBox(height: 8),
                SizedBox(
                  height: 52,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.navy,
                      foregroundColor: AppColors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: _submit,
                    child: const Text('Enviar'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: AppColors.gray.withValues(alpha: 0.35),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        color: AppColors.navy,
        fontSize: 18,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}

class _TextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final TextInputType keyboardType;

  const _TextField({
    required this.controller,
    required this.label,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: AppColors.gray.withValues(alpha: 0.35),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Campo obligatorio';
        }
        return null;
      },
    );
  }
}