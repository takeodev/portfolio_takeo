import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en'), Locale('pt')];

  /// No description provided for @presentation.
  ///
  /// In en, this message translates to:
  /// **'Hi! I\'m Takeo'**
  String get presentation;

  /// No description provided for @profession.
  ///
  /// In en, this message translates to:
  /// **'Full-stack / Flutter Developer'**
  String get profession;

  /// No description provided for @about_me.
  ///
  /// In en, this message translates to:
  /// **'Full-stack developer focused on Flutter, with over {years} years of experience building solutions for web, mobile and retail. I build Android and Web apps, Laravel APIs, Smart POS (PagSeguro) integrations, and checkout and tax-invoicing systems.\n\nI like solving real problems with clean code, well-thought architecture and continuous delivery.'**
  String about_me(int years);

  /// No description provided for @pt_br.
  ///
  /// In en, this message translates to:
  /// **'Portuguese (Brazil)'**
  String get pt_br;

  /// No description provided for @en_us.
  ///
  /// In en, this message translates to:
  /// **'English (US)'**
  String get en_us;

  /// No description provided for @nav_label.
  ///
  /// In en, this message translates to:
  /// **'Main menu'**
  String get nav_label;

  /// No description provided for @menu_open.
  ///
  /// In en, this message translates to:
  /// **'Open menu'**
  String get menu_open;

  /// No description provided for @tour_button.
  ///
  /// In en, this message translates to:
  /// **'Guided tour'**
  String get tour_button;

  /// No description provided for @tour_skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get tour_skip;

  /// No description provided for @tour_prev.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get tour_prev;

  /// No description provided for @tour_next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get tour_next;

  /// No description provided for @tour_done.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get tour_done;

  /// No description provided for @tour_of.
  ///
  /// In en, this message translates to:
  /// **'of'**
  String get tour_of;

  /// No description provided for @tour_welcome_title.
  ///
  /// In en, this message translates to:
  /// **'Welcome to my portfolio'**
  String get tour_welcome_title;

  /// No description provided for @tour_welcome_text.
  ///
  /// In en, this message translates to:
  /// **'A quick tour, about 30 seconds, shows what is here. Use the buttons or the arrow keys; Esc closes it.'**
  String get tour_welcome_text;

  /// No description provided for @tour_menu_title.
  ///
  /// In en, this message translates to:
  /// **'Navigation'**
  String get tour_menu_title;

  /// No description provided for @tour_menu_text.
  ///
  /// In en, this message translates to:
  /// **'Jump straight to any section: technologies, projects, experience and contact.'**
  String get tour_menu_text;

  /// No description provided for @tour_language_title.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get tour_language_title;

  /// No description provided for @tour_language_text.
  ///
  /// In en, this message translates to:
  /// **'Portuguese or English, whenever you want.'**
  String get tour_language_text;

  /// No description provided for @tour_theme_title.
  ///
  /// In en, this message translates to:
  /// **'Light or dark theme'**
  String get tour_theme_title;

  /// No description provided for @tour_theme_text.
  ///
  /// In en, this message translates to:
  /// **'It follows your system, and this button switches it. Nothing is stored in your browser.'**
  String get tour_theme_text;

  /// No description provided for @tour_resume_title.
  ///
  /// In en, this message translates to:
  /// **'Résumé'**
  String get tour_resume_title;

  /// No description provided for @tour_resume_text.
  ///
  /// In en, this message translates to:
  /// **'Download the PDF in the chosen language, or visit LinkedIn.'**
  String get tour_resume_text;

  /// No description provided for @tour_skills_title.
  ///
  /// In en, this message translates to:
  /// **'Technologies'**
  String get tour_skills_title;

  /// No description provided for @tour_skills_text.
  ///
  /// In en, this message translates to:
  /// **'What I use every day, from Flutter to the back end and infrastructure.'**
  String get tour_skills_text;

  /// No description provided for @tour_projects_title.
  ///
  /// In en, this message translates to:
  /// **'Projects'**
  String get tour_projects_title;

  /// No description provided for @tour_projects_text.
  ///
  /// In en, this message translates to:
  /// **'Products I maintain and packages I published, with open code when there is any.'**
  String get tour_projects_text;

  /// No description provided for @tour_experience_title.
  ///
  /// In en, this message translates to:
  /// **'Experience'**
  String get tour_experience_title;

  /// No description provided for @tour_experience_text.
  ///
  /// In en, this message translates to:
  /// **'A short timeline. The full résumé is one click away.'**
  String get tour_experience_text;

  /// No description provided for @tour_contact_title.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get tour_contact_title;

  /// No description provided for @tour_contact_text.
  ///
  /// In en, this message translates to:
  /// **'Send a message here: it goes straight to my e-mail.'**
  String get tour_contact_text;

  /// No description provided for @tour_whatsapp_title.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp'**
  String get tour_whatsapp_title;

  /// No description provided for @tour_whatsapp_text.
  ///
  /// In en, this message translates to:
  /// **'Prefer to talk? Message me any time.'**
  String get tour_whatsapp_text;

  /// No description provided for @palette_button.
  ///
  /// In en, this message translates to:
  /// **'Search commands (Ctrl+K)'**
  String get palette_button;

  /// No description provided for @palette_hint.
  ///
  /// In en, this message translates to:
  /// **'Type a section or action…'**
  String get palette_hint;

  /// No description provided for @palette_empty.
  ///
  /// In en, this message translates to:
  /// **'Nothing found.'**
  String get palette_empty;

  /// No description provided for @palette_keys.
  ///
  /// In en, this message translates to:
  /// **'↑ ↓ navigate · Enter open · Esc close'**
  String get palette_keys;

  /// No description provided for @palette_go.
  ///
  /// In en, this message translates to:
  /// **'Go to'**
  String get palette_go;

  /// No description provided for @palette_actions.
  ///
  /// In en, this message translates to:
  /// **'Action'**
  String get palette_actions;

  /// No description provided for @palette_links.
  ///
  /// In en, this message translates to:
  /// **'Link'**
  String get palette_links;

  /// No description provided for @palette_email.
  ///
  /// In en, this message translates to:
  /// **'Send e-mail'**
  String get palette_email;

  /// No description provided for @palette_source.
  ///
  /// In en, this message translates to:
  /// **'View this site\'s source code'**
  String get palette_source;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @contacts.
  ///
  /// In en, this message translates to:
  /// **'Contacts'**
  String get contacts;

  /// No description provided for @projects.
  ///
  /// In en, this message translates to:
  /// **'Projects'**
  String get projects;

  /// No description provided for @phone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phone;

  /// No description provided for @follow_me.
  ///
  /// In en, this message translates to:
  /// **'Follow Me'**
  String get follow_me;

  /// No description provided for @download_resume.
  ///
  /// In en, this message translates to:
  /// **'Download Resume'**
  String get download_resume;

  /// No description provided for @whatsapp_message.
  ///
  /// In en, this message translates to:
  /// **'Hi *Takeo*! How are you?\nI found you via Portfolio (`https://takeodev.com/`)!\nDo you have a few minutes to talk?'**
  String get whatsapp_message;

  /// No description provided for @skills.
  ///
  /// In en, this message translates to:
  /// **'Skills'**
  String get skills;

  /// No description provided for @skills_title.
  ///
  /// In en, this message translates to:
  /// **'Technologies I use every day'**
  String get skills_title;

  /// No description provided for @projects_title.
  ///
  /// In en, this message translates to:
  /// **'Products I maintain and packages I published'**
  String get projects_title;

  /// No description provided for @contact_title.
  ///
  /// In en, this message translates to:
  /// **'Let\'s talk?'**
  String get contact_title;

  /// No description provided for @contact_text.
  ///
  /// In en, this message translates to:
  /// **'Got a project, a job opening or an idea? Reach me on WhatsApp or by e-mail.'**
  String get contact_text;

  /// No description provided for @stat_years.
  ///
  /// In en, this message translates to:
  /// **'years of experience'**
  String get stat_years;

  /// No description provided for @stat_products.
  ///
  /// In en, this message translates to:
  /// **'SaaS products'**
  String get stat_products;

  /// No description provided for @stat_packages.
  ///
  /// In en, this message translates to:
  /// **'packages on pub.dev'**
  String get stat_packages;

  /// No description provided for @skill_mobile.
  ///
  /// In en, this message translates to:
  /// **'Mobile and Web'**
  String get skill_mobile;

  /// No description provided for @skill_backend.
  ///
  /// In en, this message translates to:
  /// **'Back-end and Databases'**
  String get skill_backend;

  /// No description provided for @skill_payments.
  ///
  /// In en, this message translates to:
  /// **'Payments and Tax'**
  String get skill_payments;

  /// No description provided for @skill_infra.
  ///
  /// In en, this message translates to:
  /// **'Infra and Tools'**
  String get skill_infra;

  /// No description provided for @tag_product.
  ///
  /// In en, this message translates to:
  /// **'Commercial product'**
  String get tag_product;

  /// No description provided for @tag_package.
  ///
  /// In en, this message translates to:
  /// **'Open source package'**
  String get tag_package;

  /// No description provided for @status_production.
  ///
  /// In en, this message translates to:
  /// **'In production'**
  String get status_production;

  /// No description provided for @status_development.
  ///
  /// In en, this message translates to:
  /// **'In development'**
  String get status_development;

  /// No description provided for @status_published.
  ///
  /// In en, this message translates to:
  /// **'Published'**
  String get status_published;

  /// No description provided for @open_site.
  ///
  /// In en, this message translates to:
  /// **'Visit site'**
  String get open_site;

  /// No description provided for @open_pubdev.
  ///
  /// In en, this message translates to:
  /// **'View on pub.dev'**
  String get open_pubdev;

  /// No description provided for @open_github.
  ///
  /// In en, this message translates to:
  /// **'View on GitHub'**
  String get open_github;

  /// No description provided for @copied.
  ///
  /// In en, this message translates to:
  /// **'Copied to clipboard!'**
  String get copied;

  /// No description provided for @p_checkout.
  ///
  /// In en, this message translates to:
  /// **'Self-checkout app for Smart POS terminals (PagSeguro Moderninha Smart2). Customers scan products, pick a payment method and pay on their own in unattended condominium mini-markets. Built for modest hardware: no heavy animations and large touch targets.'**
  String get p_checkout;

  /// No description provided for @p_preco.
  ///
  /// In en, this message translates to:
  /// **'Admin panel and offers tabloid for stores with POS: products, prices, stock, tax data, users, companies, stores, payments and reports. Runs on Android and Web, backed by a Laravel API and MariaDB.'**
  String get p_preco;

  /// No description provided for @p_bridge.
  ///
  /// In en, this message translates to:
  /// **'SaaS that issues NFC-e and NF-e through SEFAZ for merchants, with its own panel, a REST API documented in three languages, atomic tax numbering, offline contingency, plan-based billing and interactive dashboards.'**
  String get p_bridge;

  /// No description provided for @p_responsive.
  ///
  /// In en, this message translates to:
  /// **'100% Dart Flutter plugin for responsiveness: screen-proportional sizes, accessibility-aware font scaling and automatic layout adaptation on Android, iOS, Web and Desktop. Used in all my apps.'**
  String get p_responsive;

  /// No description provided for @p_pagseguro.
  ///
  /// In en, this message translates to:
  /// **'Unofficial Flutter plugin for PagSeguro\'s PlugPagServiceWrapper: payments, refunds, receipts, installments and Smart terminal events on Android. The foundation of Poupa Checkout.'**
  String get p_pagseguro;

  /// No description provided for @view_projects.
  ///
  /// In en, this message translates to:
  /// **'View projects'**
  String get view_projects;

  /// No description provided for @hl_checkout.
  ///
  /// In en, this message translates to:
  /// **'Serves stores with no staff|Barcode scanning and payment on the terminal itself|Built for simple hardware'**
  String get hl_checkout;

  /// No description provided for @hl_preco.
  ///
  /// In en, this message translates to:
  /// **'Products, prices, stock and tabloid in one panel|Tax data and reports per store|Android and Web from a single codebase'**
  String get hl_preco;

  /// No description provided for @hl_bridge.
  ///
  /// In en, this message translates to:
  /// **'NFC-e issuing through SEFAZ|No duplicate tax numbers, with offline contingency|API documented in 3 languages'**
  String get hl_bridge;

  /// No description provided for @hl_responsive.
  ///
  /// In en, this message translates to:
  /// **'Screen-proportional sizes and font scaling|Honors the system font size (accessibility)|Android, iOS, Web and Desktop'**
  String get hl_responsive;

  /// No description provided for @hl_pagseguro.
  ///
  /// In en, this message translates to:
  /// **'Payments, refunds and receipts on the terminal|Installments and terminal events|Tested on real card machines'**
  String get hl_pagseguro;

  /// No description provided for @available.
  ///
  /// In en, this message translates to:
  /// **'Open to new opportunities'**
  String get available;

  /// No description provided for @profile_alt.
  ///
  /// In en, this message translates to:
  /// **'Photo of Takeo'**
  String get profile_alt;

  /// No description provided for @language_pt.
  ///
  /// In en, this message translates to:
  /// **'Mudar para Português'**
  String get language_pt;

  /// No description provided for @language_en.
  ///
  /// In en, this message translates to:
  /// **'Switch to English'**
  String get language_en;

  /// No description provided for @skill_mobile_sub.
  ///
  /// In en, this message translates to:
  /// **'Android and Web apps from a single codebase.'**
  String get skill_mobile_sub;

  /// No description provided for @skill_backend_sub.
  ///
  /// In en, this message translates to:
  /// **'APIs, business rules and databases.'**
  String get skill_backend_sub;

  /// No description provided for @skill_payments_sub.
  ///
  /// In en, this message translates to:
  /// **'Smart POS terminals, checkout and tax invoicing.'**
  String get skill_payments_sub;

  /// No description provided for @skill_infra_sub.
  ///
  /// In en, this message translates to:
  /// **'Servers, deployment and everyday tooling.'**
  String get skill_infra_sub;

  /// No description provided for @form_title.
  ///
  /// In en, this message translates to:
  /// **'Send a message'**
  String get form_title;

  /// No description provided for @form_name.
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get form_name;

  /// No description provided for @form_email.
  ///
  /// In en, this message translates to:
  /// **'Your e-mail'**
  String get form_email;

  /// No description provided for @form_message.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get form_message;

  /// No description provided for @form_message_hint.
  ///
  /// In en, this message translates to:
  /// **'Tell me a bit about the project or the role...'**
  String get form_message_hint;

  /// No description provided for @form_consent.
  ///
  /// In en, this message translates to:
  /// **'I agree to send this data to Takeo to get a reply to my message.'**
  String get form_consent;

  /// No description provided for @form_privacy.
  ///
  /// In en, this message translates to:
  /// **'Your data is used only to reply and is not stored on this site. The message is delivered by e-mail (Gmail).'**
  String get form_privacy;

  /// No description provided for @form_send.
  ///
  /// In en, this message translates to:
  /// **'Send message'**
  String get form_send;

  /// No description provided for @form_sending.
  ///
  /// In en, this message translates to:
  /// **'Sending...'**
  String get form_sending;

  /// No description provided for @form_required.
  ///
  /// In en, this message translates to:
  /// **'Required field'**
  String get form_required;

  /// No description provided for @form_email_invalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid e-mail'**
  String get form_email_invalid;

  /// No description provided for @form_message_short.
  ///
  /// In en, this message translates to:
  /// **'Write at least 10 characters'**
  String get form_message_short;

  /// No description provided for @privacy_policy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacy_policy;

  /// No description provided for @form_consent_required.
  ///
  /// In en, this message translates to:
  /// **'You must agree to send'**
  String get form_consent_required;

  /// No description provided for @form_success_title.
  ///
  /// In en, this message translates to:
  /// **'Message sent!'**
  String get form_success_title;

  /// No description provided for @form_success_text.
  ///
  /// In en, this message translates to:
  /// **'Thanks for reaching out. I\'ll reply to the e-mail you provided.'**
  String get form_success_text;

  /// No description provided for @form_send_another.
  ///
  /// In en, this message translates to:
  /// **'Send another message'**
  String get form_send_another;

  /// No description provided for @form_error_generic.
  ///
  /// In en, this message translates to:
  /// **'Could not send right now. Try WhatsApp or e-mail instead.'**
  String get form_error_generic;

  /// No description provided for @form_error_rate.
  ///
  /// In en, this message translates to:
  /// **'Too many messages in a short time. Try again later or use WhatsApp.'**
  String get form_error_rate;

  /// No description provided for @or_direct.
  ///
  /// In en, this message translates to:
  /// **'Or reach me directly:'**
  String get or_direct;

  /// No description provided for @experience.
  ///
  /// In en, this message translates to:
  /// **'Experience'**
  String get experience;

  /// No description provided for @experience_title.
  ///
  /// In en, this message translates to:
  /// **'My journey'**
  String get experience_title;

  /// No description provided for @exp1_period.
  ///
  /// In en, this message translates to:
  /// **'2026 – present'**
  String get exp1_period;

  /// No description provided for @exp1_role.
  ///
  /// In en, this message translates to:
  /// **'Software developer, point-of-sale system'**
  String get exp1_role;

  /// No description provided for @exp1_company.
  ///
  /// In en, this message translates to:
  /// **'Visual Mix Tecnologia para o Varejo'**
  String get exp1_company;

  /// No description provided for @exp1_text.
  ///
  /// In en, this message translates to:
  /// **'Large-scale retail point of sale: payments (TEF), tax rules, integrations and peripherals. Modernizing legacy systems from Delphi 6 to Delphi 13.'**
  String get exp1_text;

  /// No description provided for @exp2_period.
  ///
  /// In en, this message translates to:
  /// **'2024 – 2026'**
  String get exp2_period;

  /// No description provided for @exp2_role.
  ///
  /// In en, this message translates to:
  /// **'Full-stack / Mobile developer'**
  String get exp2_role;

  /// No description provided for @exp2_company.
  ///
  /// In en, this message translates to:
  /// **'Independent projects'**
  String get exp2_company;

  /// No description provided for @exp2_text.
  ///
  /// In en, this message translates to:
  /// **'Built Poupa Preço, Poupa Checkout and Bridge Fiscal: Flutter apps, Laravel APIs and PagSeguro Smart POS integration.'**
  String get exp2_text;

  /// No description provided for @exp3_period.
  ///
  /// In en, this message translates to:
  /// **'2017 – 2024'**
  String get exp3_period;

  /// No description provided for @exp3_role.
  ///
  /// In en, this message translates to:
  /// **'Systems analyst'**
  String get exp3_role;

  /// No description provided for @exp3_company.
  ///
  /// In en, this message translates to:
  /// **'Peralta Distribuidora de Alimentos'**
  String get exp3_company;

  /// No description provided for @exp3_text.
  ///
  /// In en, this message translates to:
  /// **'Flutter apps, Laravel APIs, web and Delphi desktop systems, and SQL Server and Oracle administration. I started in infrastructure and support.'**
  String get exp3_text;

  /// No description provided for @exp4_period.
  ///
  /// In en, this message translates to:
  /// **'2013 – 2016'**
  String get exp4_period;

  /// No description provided for @exp4_role.
  ///
  /// In en, this message translates to:
  /// **'IT supervisor'**
  String get exp4_role;

  /// No description provided for @exp4_company.
  ///
  /// In en, this message translates to:
  /// **'Didier Aron Empreendimentos e Serviços'**
  String get exp4_company;

  /// No description provided for @exp4_text.
  ///
  /// In en, this message translates to:
  /// **'Infrastructure, technical support, e-commerce and software deployment.'**
  String get exp4_text;

  /// No description provided for @exp_more.
  ///
  /// In en, this message translates to:
  /// **'Want the full résumé? Download the PDF or visit LinkedIn.'**
  String get exp_more;

  /// No description provided for @theme_to_light.
  ///
  /// In en, this message translates to:
  /// **'Switch to the light theme'**
  String get theme_to_light;

  /// No description provided for @theme_to_dark.
  ///
  /// In en, this message translates to:
  /// **'Switch to the dark theme'**
  String get theme_to_dark;

  /// No description provided for @whatsapp_fab.
  ///
  /// In en, this message translates to:
  /// **'Chat on WhatsApp'**
  String get whatsapp_fab;

  /// No description provided for @exp_story_label.
  ///
  /// In en, this message translates to:
  /// **'How it all started'**
  String get exp_story_label;

  /// No description provided for @exp_tag_automation.
  ///
  /// In en, this message translates to:
  /// **'Automation'**
  String get exp_tag_automation;

  /// No description provided for @exp_story.
  ///
  /// In en, this message translates to:
  /// **'Before it became a profession, it was curiosity: since my teens I wrote scripts to automate tasks and built websites with HTML, Photoshop and CorelDRAW. I also built VBA spreadsheets to help run small businesses. That drive to automate whatever is repetitive became a career and still shapes how I work.'**
  String get exp_story;

  /// No description provided for @exp_story_sub.
  ///
  /// In en, this message translates to:
  /// **'Curiosity that became a profession'**
  String get exp_story_sub;

  /// No description provided for @tag_opensource.
  ///
  /// In en, this message translates to:
  /// **'Open source'**
  String get tag_opensource;

  /// No description provided for @p_portfolio.
  ///
  /// In en, this message translates to:
  /// **'This site: a Flutter Web portfolio with light and dark themes, Portuguese and English, and a contact form delivered by e-mail. No cookies or trackers, and the code is open.'**
  String get p_portfolio;

  /// No description provided for @hl_portfolio.
  ///
  /// In en, this message translates to:
  /// **'Flutter Web with responsive_pro|PHP form that stores no data|No cookies or trackers (LGPD)'**
  String get hl_portfolio;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en', 'pt'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
