import 'package:flutter/material.dart';
import 'package:portfolio_takeo/brain/contact_api.dart';
import 'package:portfolio_takeo/l10n/app_localizations.dart';
import 'package:portfolio_takeo/l10n/app_localizations_controller.dart';
import 'package:portfolio_takeo/theme/app_theme.dart';
import 'package:portfolio_takeo/widgets/app_button.dart';
import 'package:portfolio_takeo/widgets/privacy_link.dart';
import 'package:provider/provider.dart';
import 'package:responsive_pro/responsive_pro.dart';

// Hash: 6486f78bf8412240c6e10e7c4027919d: 8e171bda1389bf6a88fbb32757b77fff | e3fe6d057f44794ab6098de4ada86d80: 4f6a086bc020299bc1605cd6b8ac1cde

/// Contact form: validates on blur and on submit, asks for explicit consent (LGPD) and never double-submits.
class ContactForm extends StatefulWidget {
  const ContactForm({super.key, this.api});

  /// Injectable for tests; defaults to the real endpoint.
  final ContactApi? api;

  @override
  State<ContactForm> createState() => _ContactFormState();
}

enum _Status { editing, sending, sent }

class _ContactFormState extends State<ContactForm> {
  static final _emailRe = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]{2,}$');

  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _message = TextEditingController();
  late final ContactApi _api = widget.api ?? ContactApi();

  _Status _status = _Status.editing;
  bool _consent = false;
  bool _consentError = false;
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _message.dispose();
    super.dispose();
  }

  Future<void> _submit(AppLocalizations aL) async {
    if (_status == _Status.sending) return;
    final valid = _formKey.currentState!.validate();
    setState(() => _consentError = !_consent);
    if (!valid || !_consent) return;

    setState(() {
      _status = _Status.sending;
      _error = null;
    });
    final result = await _api.send(
      name: _name.text.trim(),
      email: _email.text.trim(),
      message: _message.text.trim(),
      lang: context.read<AppLocalizationsController>().locale.languageCode,
    );
    if (!mounted) return;
    setState(() {
      switch (result) {
        case ContactResult.ok:
          _status = _Status.sent;
          _name.clear();
          _email.clear();
          _message.clear();
          _consent = false;
        case ContactResult.rateLimited:
          _status = _Status.editing;
          _error = aL.form_error_rate;
        case ContactResult.unavailable:
          _status = _Status.editing;
          _error = aL.form_error_generic;
      }
    });
  }

  InputDecoration _decoration(String label, {String? hint}) {
    OutlineInputBorder border(Color c, [double w = 1.2]) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppRadius.md),
      borderSide: BorderSide(color: c, width: w),
    );
    return InputDecoration(
      labelText: label,
      hintText: hint,
      filled: true,
      fillColor: AppColors.surfaceHigh,
      labelStyle: context.text.small,
      hintStyle: context.text.small,
      errorStyle: context.text.small.copyWith(color: AppColors.error),
      contentPadding: EdgeInsets.symmetric(horizontal: context.mix(1.6), vertical: context.mix(1.4)),
      enabledBorder: border(AppColors.border),
      focusedBorder: border(AppColors.accent, 1.8),
      errorBorder: border(AppColors.error),
      focusedErrorBorder: border(AppColors.error, 1.8),
    );
  }

  @override
  Widget build(BuildContext context) {
    final aL = AppLocalizations.of(context)!;
    final sending = _status == _Status.sending;

    return Container(
      padding: EdgeInsets.all(context.mix(2.4)),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.border, width: 1.5),
        boxShadow: AppShadows.card,
      ),
      child: AnimatedSize(
        duration: const Duration(milliseconds: 250),
        alignment: Alignment.topCenter,
        child: _status == _Status.sent ? _Success(onAgain: () => setState(() => _status = _Status.editing)) : _form(aL, sending),
      ),
    );
  }

  Widget _form(AppLocalizations aL, bool sending) {
    final gap = SizedBox(height: context.mix(1.6));
    return Form(
      key: _formKey,
      autovalidateMode: AutovalidateMode.onUnfocus,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(aL.form_title, style: context.text.h2),
          gap,
          TextFormField(
            controller: _name,
            enabled: !sending,
            style: context.text.bodyStrong,
            textInputAction: TextInputAction.next,
            autofillHints: const [AutofillHints.name],
            maxLength: 100,
            buildCounter: _noCounter,
            decoration: _decoration(aL.form_name),
            validator: (v) => (v ?? '').trim().length < 2 ? aL.form_required : null,
          ),
          gap,
          TextFormField(
            controller: _email,
            enabled: !sending,
            style: context.text.bodyStrong,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            autofillHints: const [AutofillHints.email],
            maxLength: 254,
            buildCounter: _noCounter,
            decoration: _decoration(aL.form_email),
            validator: (v) {
              final t = (v ?? '').trim();
              if (t.isEmpty) return aL.form_required;
              return _emailRe.hasMatch(t) ? null : aL.form_email_invalid;
            },
          ),
          gap,
          TextFormField(
            controller: _message,
            enabled: !sending,
            style: context.text.bodyStrong,
            keyboardType: TextInputType.multiline,
            minLines: 5,
            maxLines: 8,
            maxLength: 3000,
            decoration: _decoration(aL.form_message, hint: aL.form_message_hint).copyWith(alignLabelWithHint: true),
            validator: (v) => (v ?? '').trim().length < 10 ? aL.form_message_short : null,
          ),
          gap,
          _ConsentRow(
            value: _consent,
            error: _consentError,
            enabled: !sending,
            label: aL.form_consent,
            errorText: aL.form_consent_required,
            onChanged: (v) => setState(() {
              _consent = v;
              _consentError = false;
            }),
          ),
          SizedBox(height: context.mix(1.8)),
          if (_error != null) ...[
            Semantics(
              liveRegion: true,
              child: Text(_error!, style: context.text.small.copyWith(color: AppColors.error)),
            ),
            SizedBox(height: context.mix(1.2)),
          ],
          AppButton(
            text: sending ? aL.form_sending : aL.form_send,
            loading: sending,
            icon: Icon(Icons.send_rounded, color: Colors.white, size: context.icon(4.5)),
            onTap: () => _submit(aL),
          ),
          SizedBox(height: context.mix(1.4)),
          Text(aL.form_privacy, style: context.text.small),
          const PrivacyLink(),
        ],
      ),
    );
  }

  static Widget? _noCounter(BuildContext _, {required int currentLength, required bool isFocused, required int? maxLength}) => null;
}

class _ConsentRow extends StatelessWidget {
  const _ConsentRow({
    required this.value,
    required this.error,
    required this.enabled,
    required this.label,
    required this.errorText,
    required this.onChanged,
  });
  final bool value;
  final bool error;
  final bool enabled;
  final String label;
  final String errorText;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          borderRadius: BorderRadius.circular(AppRadius.sm),
          onTap: enabled ? () => onChanged(!value) : null,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Checkbox(
                value: value,
                onChanged: enabled ? (v) => onChanged(v ?? false) : null,
                activeColor: AppColors.primary,
                side: BorderSide(color: error ? AppColors.error : AppColors.borderStrong, width: 1.6),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Text(label, style: context.text.small.copyWith(color: AppColors.textSecondary)),
                ),
              ),
            ],
          ),
        ),
        if (error)
          Padding(
            padding: const EdgeInsets.only(left: 12, top: 2),
            child: Text(errorText, style: context.text.small.copyWith(color: AppColors.error)),
          ),
      ],
    );
  }
}

class _Success extends StatelessWidget {
  const _Success({required this.onAgain});
  final VoidCallback onAgain;

  @override
  Widget build(BuildContext context) {
    final aL = AppLocalizations.of(context)!;
    return Semantics(
      liveRegion: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.check_circle_rounded, color: AppColors.success, size: context.icon(10)),
          SizedBox(height: context.mix(1.4)),
          Text(aL.form_success_title, style: context.text.h2),
          SizedBox(height: context.mix(0.8)),
          Text(aL.form_success_text, style: context.text.body),
          SizedBox(height: context.mix(2)),
          AppButton(primary: false, text: aL.form_send_another, onTap: onAgain),
        ],
      ),
    );
  }
}

// Hash: a1acd94f9aa84f55e775a45efebc9cc2: 6db3a0d37641ce96c2ccd86fd5c24af0 | bac953e88f6d79514b0b6fc42eb6f3b7: 43a6da8ce435f585b4e067c2b153bc99
