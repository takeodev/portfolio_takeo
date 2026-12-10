// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get presentation => 'Hi! I\'m Takeo';

  @override
  String get profession => 'Full-stack / Flutter Developer';

  @override
  String about_me(int years) {
    return 'Full-stack developer focused on Flutter, with over $years years of experience building solutions for web, mobile and retail. I build Android and Web apps, Laravel APIs, Smart POS (PagSeguro) integrations, and checkout and tax-invoicing systems.\n\nI like solving real problems with clean code, well-thought architecture and continuous delivery.';
  }

  @override
  String get pt_br => 'Portuguese (Brazil)';

  @override
  String get en_us => 'English (US)';

  @override
  String get nav_label => 'Main menu';

  @override
  String get menu_open => 'Open menu';

  @override
  String get tour_button => 'Guided tour';

  @override
  String get tour_skip => 'Skip';

  @override
  String get tour_prev => 'Back';

  @override
  String get tour_next => 'Next';

  @override
  String get tour_done => 'Finish';

  @override
  String get tour_of => 'of';

  @override
  String get tour_welcome_title => 'Welcome to my portfolio';

  @override
  String get tour_welcome_text => 'A quick tour, about 30 seconds, shows what is here. Use the buttons or the arrow keys; Esc closes it.';

  @override
  String get tour_menu_title => 'Navigation';

  @override
  String get tour_menu_text => 'Jump straight to any section: technologies, projects, experience and contact.';

  @override
  String get tour_language_title => 'Language';

  @override
  String get tour_language_text => 'Portuguese or English, whenever you want.';

  @override
  String get tour_theme_title => 'Light or dark theme';

  @override
  String get tour_theme_text => 'It follows your system, and this button switches it. Nothing is stored in your browser.';

  @override
  String get tour_resume_title => 'Résumé';

  @override
  String get tour_resume_text => 'Download the PDF in the chosen language, or visit LinkedIn.';

  @override
  String get tour_skills_title => 'Technologies';

  @override
  String get tour_skills_text => 'What I use every day, from Flutter to the back end and infrastructure.';

  @override
  String get tour_projects_title => 'Projects';

  @override
  String get tour_projects_text => 'Products I maintain and packages I published, with open code when there is any.';

  @override
  String get tour_experience_title => 'Experience';

  @override
  String get tour_experience_text => 'A short timeline. The full résumé is one click away.';

  @override
  String get tour_contact_title => 'Contact';

  @override
  String get tour_contact_text => 'Send a message here: it goes straight to my e-mail.';

  @override
  String get tour_whatsapp_title => 'WhatsApp';

  @override
  String get tour_whatsapp_text => 'Prefer to talk? Message me any time.';

  @override
  String get palette_button => 'Search commands (Ctrl+K)';

  @override
  String get palette_hint => 'Type a section or action…';

  @override
  String get palette_empty => 'Nothing found.';

  @override
  String get palette_keys => '↑ ↓ navigate · Enter open · Esc close';

  @override
  String get palette_go => 'Go to';

  @override
  String get palette_actions => 'Action';

  @override
  String get palette_links => 'Link';

  @override
  String get palette_email => 'Send e-mail';

  @override
  String get palette_source => 'View this site\'s source code';

  @override
  String get home => 'Home';

  @override
  String get contacts => 'Contacts';

  @override
  String get projects => 'Projects';

  @override
  String get phone => 'Phone';

  @override
  String get follow_me => 'Follow Me';

  @override
  String get download_resume => 'Download Resume';

  @override
  String get whatsapp_message =>
      'Hi *Takeo*! How are you?\nI found you via Portfolio (`https://takeodev.com/`)!\nDo you have a few minutes to talk?';

  @override
  String get skills => 'Skills';

  @override
  String get skills_title => 'Technologies I use every day';

  @override
  String get projects_title => 'Products I maintain and packages I published';

  @override
  String get contact_title => 'Let\'s talk?';

  @override
  String get contact_text => 'Got a project, a job opening or an idea? Reach me on WhatsApp or by e-mail.';

  @override
  String get stat_years => 'years of experience';

  @override
  String get stat_products => 'SaaS products';

  @override
  String get stat_packages => 'packages on pub.dev';

  @override
  String get skill_mobile => 'Mobile and Web';

  @override
  String get skill_backend => 'Back-end and Databases';

  @override
  String get skill_payments => 'Payments and Tax';

  @override
  String get skill_infra => 'Infra and Tools';

  @override
  String get tag_product => 'Commercial product';

  @override
  String get tag_package => 'Open source package';

  @override
  String get status_production => 'In production';

  @override
  String get status_development => 'In development';

  @override
  String get status_published => 'Published';

  @override
  String get open_site => 'Visit site';

  @override
  String get open_pubdev => 'View on pub.dev';

  @override
  String get open_github => 'View on GitHub';

  @override
  String get copied => 'Copied to clipboard!';

  @override
  String get p_checkout =>
      'Self-checkout app for Smart POS terminals (PagSeguro Moderninha Smart2). Customers scan products, pick a payment method and pay on their own in unattended condominium mini-markets. Built for modest hardware: no heavy animations and large touch targets.';

  @override
  String get p_preco =>
      'Admin panel and offers tabloid for stores with POS: products, prices, stock, tax data, users, companies, stores, payments and reports. Runs on Android and Web, backed by a Laravel API and MariaDB.';

  @override
  String get p_bridge =>
      'SaaS that issues NFC-e and NF-e through SEFAZ for merchants, with its own panel, a REST API documented in three languages, atomic tax numbering, offline contingency, plan-based billing and interactive dashboards.';

  @override
  String get p_responsive =>
      '100% Dart Flutter plugin for responsiveness: screen-proportional sizes, accessibility-aware font scaling and automatic layout adaptation on Android, iOS, Web and Desktop. Used in all my apps.';

  @override
  String get p_pagseguro =>
      'Unofficial Flutter plugin for PagSeguro\'s PlugPagServiceWrapper: payments, refunds, receipts, installments and Smart terminal events on Android. The foundation of Poupa Checkout.';

  @override
  String get view_projects => 'View projects';

  @override
  String get hl_checkout => 'Serves stores with no staff|Barcode scanning and payment on the terminal itself|Built for simple hardware';

  @override
  String get hl_preco =>
      'Products, prices, stock and tabloid in one panel|Tax data and reports per store|Android and Web from a single codebase';

  @override
  String get hl_bridge => 'NFC-e issuing through SEFAZ|No duplicate tax numbers, with offline contingency|API documented in 3 languages';

  @override
  String get hl_responsive =>
      'Screen-proportional sizes and font scaling|Honors the system font size (accessibility)|Android, iOS, Web and Desktop';

  @override
  String get hl_pagseguro => 'Payments, refunds and receipts on the terminal|Installments and terminal events|Tested on real card machines';

  @override
  String get available => 'Open to new opportunities';

  @override
  String get profile_alt => 'Photo of Takeo';

  @override
  String get language_pt => 'Mudar para Português';

  @override
  String get language_en => 'Switch to English';

  @override
  String get skill_mobile_sub => 'Android and Web apps from a single codebase.';

  @override
  String get skill_backend_sub => 'APIs, business rules and databases.';

  @override
  String get skill_payments_sub => 'Smart POS terminals, checkout and tax invoicing.';

  @override
  String get skill_infra_sub => 'Servers, deployment and everyday tooling.';

  @override
  String get form_title => 'Send a message';

  @override
  String get form_name => 'Your name';

  @override
  String get form_email => 'Your e-mail';

  @override
  String get form_message => 'Message';

  @override
  String get form_message_hint => 'Tell me a bit about the project or the role...';

  @override
  String get form_consent => 'I agree to send this data to Takeo to get a reply to my message.';

  @override
  String get form_privacy => 'Your data is used only to reply and is not stored on this site. The message is delivered by e-mail (Gmail).';

  @override
  String get form_send => 'Send message';

  @override
  String get form_sending => 'Sending...';

  @override
  String get form_required => 'Required field';

  @override
  String get form_email_invalid => 'Enter a valid e-mail';

  @override
  String get form_message_short => 'Write at least 10 characters';

  @override
  String get privacy_policy => 'Privacy Policy';

  @override
  String get form_consent_required => 'You must agree to send';

  @override
  String get form_success_title => 'Message sent!';

  @override
  String get form_success_text => 'Thanks for reaching out. I\'ll reply to the e-mail you provided.';

  @override
  String get form_send_another => 'Send another message';

  @override
  String get form_error_generic => 'Could not send right now. Try WhatsApp or e-mail instead.';

  @override
  String get form_error_rate => 'Too many messages in a short time. Try again later or use WhatsApp.';

  @override
  String get or_direct => 'Or reach me directly:';

  @override
  String get experience => 'Experience';

  @override
  String get experience_title => 'My journey';

  @override
  String get exp1_period => '2026 – present';

  @override
  String get exp1_role => 'Software developer, point-of-sale system';

  @override
  String get exp1_company => 'Visual Mix Tecnologia para o Varejo';

  @override
  String get exp1_text =>
      'Large-scale retail point of sale: payments (TEF), tax rules, integrations and peripherals. Modernizing legacy systems from Delphi 6 to Delphi 13.';

  @override
  String get exp2_period => '2024 – 2026';

  @override
  String get exp2_role => 'Full-stack / Mobile developer';

  @override
  String get exp2_company => 'Independent projects';

  @override
  String get exp2_text =>
      'Built Poupa Preço, Poupa Checkout and Bridge Fiscal: Flutter apps, Laravel APIs and PagSeguro Smart POS integration.';

  @override
  String get exp3_period => '2017 – 2024';

  @override
  String get exp3_role => 'Systems analyst';

  @override
  String get exp3_company => 'Peralta Distribuidora de Alimentos';

  @override
  String get exp3_text =>
      'Flutter apps, Laravel APIs, web and Delphi desktop systems, and SQL Server and Oracle administration. I started in infrastructure and support.';

  @override
  String get exp4_period => '2013 – 2016';

  @override
  String get exp4_role => 'IT supervisor';

  @override
  String get exp4_company => 'Didier Aron Empreendimentos e Serviços';

  @override
  String get exp4_text => 'Infrastructure, technical support, e-commerce and software deployment.';

  @override
  String get exp_more => 'Want the full résumé? Download the PDF or visit LinkedIn.';

  @override
  String get theme_to_light => 'Switch to the light theme';

  @override
  String get theme_to_dark => 'Switch to the dark theme';

  @override
  String get whatsapp_fab => 'Chat on WhatsApp';

  @override
  String get exp_story_label => 'How it all started';

  @override
  String get exp_tag_automation => 'Automation';

  @override
  String get exp_story =>
      'Before it became a profession, it was curiosity: since my teens I wrote scripts to automate tasks and built websites with HTML, Photoshop and CorelDRAW. I also built VBA spreadsheets to help run small businesses. That drive to automate whatever is repetitive became a career and still shapes how I work.';

  @override
  String get exp_story_sub => 'Curiosity that became a profession';

  @override
  String get tag_opensource => 'Open source';

  @override
  String get p_portfolio =>
      'This site: a Flutter Web portfolio with light and dark themes, Portuguese and English, and a contact form delivered by e-mail. No cookies or trackers, and the code is open.';

  @override
  String get hl_portfolio => 'Flutter Web with responsive_pro|PHP form that stores no data|No cookies or trackers (LGPD)';
}
