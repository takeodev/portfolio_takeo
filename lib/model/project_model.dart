import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:portfolio_takeo/l10n/app_localizations.dart';

// Hash: 6486f78bf8412240c6e10e7c4027919d: 8e171bda1389bf6a88fbb32757b77fff | e3fe6d057f44794ab6098de4ada86d80: 4f6a086bc020299bc1605cd6b8ac1cde

enum ProjectStatus { production, development, published }

class Project {
  const Project({
    required this.name,
    required this.icon,
    required this.isPackage,
    required this.status,
    required this.tags,
    required this.description,
    required this.highlights,
    this.link,
    this.linkLabel,
    this.openSource = false,
  });

  final String name;
  final FaIconData icon;
  final bool isPackage;

  /// Shows the "open source" tag instead of "commercial product" (for non-package projects such as this site).
  final bool openSource;
  final ProjectStatus status;
  final List<String> tags;
  final String Function(AppLocalizations) description;

  /// Three short facts, stored in one l10n string separated by "|".
  final String Function(AppLocalizations) highlights;
  final String? link;
  final String Function(AppLocalizations)? linkLabel;
}

final List<Project> projectList = [
  Project(
    name: 'Poupa Checkout',
    icon: FontAwesomeIcons.cashRegister,
    isPackage: false,
    status: ProjectStatus.production,
    tags: ['Flutter', 'Smart POS', 'PagSeguro', 'Laravel API', 'MariaDB'],
    description: (aL) => aL.p_checkout,
    highlights: (aL) => aL.hl_checkout,
  ),
  Project(
    name: 'Poupa Preço',
    icon: FontAwesomeIcons.chartLine,
    isPackage: false,
    status: ProjectStatus.production,
    tags: ['Flutter', 'Android', 'Web', 'Laravel API', 'MariaDB'],
    description: (aL) => aL.p_preco,
    highlights: (aL) => aL.hl_preco,
  ),
  Project(
    name: 'Bridge Fiscal',
    icon: FontAwesomeIcons.fileInvoice,
    isPackage: false,
    status: ProjectStatus.development,
    tags: ['Laravel', 'MariaDB', 'NFC-e / NF-e', 'SEFAZ', 'REST API'],
    description: (aL) => aL.p_bridge,
    highlights: (aL) => aL.hl_bridge,
    link: 'https://bridgefiscal.com.br',
    linkLabel: (aL) => aL.open_site,
  ),
  Project(
    name: 'responsive_pro',
    icon: FontAwesomeIcons.expand,
    isPackage: true,
    status: ProjectStatus.published,
    tags: ['Flutter', 'Dart', 'Responsive', 'Accessibility'],
    description: (aL) => aL.p_responsive,
    highlights: (aL) => aL.hl_responsive,
    link: 'https://pub.dev/packages/responsive_pro',
    linkLabel: (aL) => aL.open_pubdev,
  ),
  Project(
    name: 'pagseguro_smart',
    icon: FontAwesomeIcons.creditCard,
    isPackage: true,
    status: ProjectStatus.published,
    tags: ['Flutter', 'Android', 'Kotlin', 'PagSeguro', 'Smart POS'],
    description: (aL) => aL.p_pagseguro,
    highlights: (aL) => aL.hl_pagseguro,
    link: 'https://pub.dev/packages/pagseguro_smart',
    linkLabel: (aL) => aL.open_pubdev,
  ),
  Project(
    name: 'Portfólio',
    icon: FontAwesomeIcons.code,
    isPackage: false,
    openSource: true,
    status: ProjectStatus.production,
    tags: ['Flutter Web', 'Responsive', 'PHP', 'LGPD'],
    description: (aL) => aL.p_portfolio,
    highlights: (aL) => aL.hl_portfolio,
    link: 'https://github.com/takeodev/portfolio_takeo',
    linkLabel: (aL) => aL.open_github,
  ),
];

// Hash: a1acd94f9aa84f55e775a45efebc9cc2: 6db3a0d37641ce96c2ccd86fd5c24af0 | bac953e88f6d79514b0b6fc42eb6f3b7: 43a6da8ce435f585b4e067c2b153bc99
