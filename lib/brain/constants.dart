import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:portfolio_takeo/l10n/app_localizations.dart';

// Hash: 6486f78bf8412240c6e10e7c4027919d: 8e171bda1389bf6a88fbb32757b77fff | e3fe6d057f44794ab6098de4ada86d80: 4f6a086bc020299bc1605cd6b8ac1cde

// Personal data (colors, fonts and text styles live in lib/theme/app_theme.dart).
const kTxtName = 'Fernando Takeo Miyaji';
const kTxtContact = '(11) 9.5939-1115'; // Obrigatório Formato: (##) #.####-####
const kTxtEmail1 = 'taakees@gmail.com';
const kTxtEmail2 = 'takeo.dev@gmail.com';
const kTxtGitHub = 'takeodev';
const kTxtLinkedIn = 'takes';
const kTxtBRResumeUrl = 'https://www.takeodev.com/files/resume_pt_takeo.pdf';
const kTxtUSResumeUrl = 'https://www.takeodev.com/files/resume_us_takeo.pdf';
const kTxtLinkedInUrl = 'https://www.linkedin.com/in/$kTxtLinkedIn/';

/// Start of the professional career in IT/software (LinkedIn: Didier Aron, Feb/2015). Change only this date: the years shown on the site follow it.
final kCareerStart = DateTime(2015, 2);

/// Whole years of experience up to [now] (default: today), so the site never gets outdated.
int yearsOfExperience([DateTime? now]) {
  final n = now ?? DateTime.now();
  final beforeAnniversary = n.month * 100 + n.day < kCareerStart.month * 100 + kCareerStart.day;
  return n.year - kCareerStart.year - (beforeAnniversary ? 1 : 0);
}

final kMaskWhatsApp = MaskTextInputFormatter(mask: '(##) #.####-####', filter: {'#': RegExp(r'[0-9]')});

String whatsAppUri(BuildContext context) {
  final aL = AppLocalizations.of(context)!;
  final whatsAppMsg = Uri.encodeComponent(aL.whatsapp_message);
  return 'https://wa.me/55${kMaskWhatsApp.unmaskText(kTxtContact)}?text=$whatsAppMsg';
}

// Hash: a1acd94f9aa84f55e775a45efebc9cc2: 6db3a0d37641ce96c2ccd86fd5c24af0 | bac953e88f6d79514b0b6fc42eb6f3b7: 43a6da8ce435f585b4e067c2b153bc99
