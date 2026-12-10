import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:portfolio_takeo/brain/functions.dart';
import 'package:portfolio_takeo/l10n/app_localizations.dart';
import 'package:portfolio_takeo/model/project_model.dart';
import 'package:portfolio_takeo/theme/app_theme.dart';
import 'package:portfolio_takeo/widgets/app_card.dart';
import 'package:portfolio_takeo/widgets/tag_chip.dart';
import 'package:responsive_pro/responsive_pro.dart';

// Hash: 6486f78bf8412240c6e10e7c4027919d: 8e171bda1389bf6a88fbb32757b77fff | e3fe6d057f44794ab6098de4ada86d80: 4f6a086bc020299bc1605cd6b8ac1cde

class ProjectCard extends StatelessWidget {
  const ProjectCard({super.key, required this.project});
  final Project project;

  @override
  Widget build(BuildContext context) {
    final aL = AppLocalizations.of(context)!;
    final p = project;
    final hasLink = p.link != null;
    final (statusColor, statusText) = switch (p.status) {
      ProjectStatus.production => (AppColors.success, aL.status_production),
      ProjectStatus.development => (AppColors.warning, aL.status_development),
      ProjectStatus.published => (AppColors.accent, aL.status_published),
    };

    return Semantics(
      container: true,
      link: hasLink,
      label: hasLink ? '${p.name}, ${p.linkLabel!(aL)}' : p.name,
      child: AppCard(
        onTap: hasLink ? () => openUrl(p.link!) : null,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                ShaderMask(
                  blendMode: BlendMode.srcIn,
                  shaderCallback: (b) => AppGradients.brand.createShader(b),
                  child: FaIcon(p.icon, color: Colors.white, size: context.icon(6)),
                ),
                SizedBox(width: context.mix(1.2)),
                Expanded(child: Text(p.name, style: context.text.h2)),
              ],
            ),
            SizedBox(height: context.mix(1.2)),
            Wrap(
              spacing: context.mix(0.7),
              runSpacing: context.mix(0.7),
              children: [
                TagChip(statusText, color: statusColor),
                TagChip(p.isPackage ? aL.tag_package : (p.openSource ? aL.tag_opensource : aL.tag_product)),
              ],
            ),
            SizedBox(height: context.mix(1.4)),
            Text(p.description(aL), style: context.text.body),
            SizedBox(height: context.mix(1.2)),
            for (final h in p.highlights(aL).split('|'))
              Padding(
                padding: EdgeInsets.only(bottom: context.mix(0.6)),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.check_circle_rounded, color: AppColors.accent, size: context.icon(4)),
                    SizedBox(width: context.mix(0.9)),
                    Expanded(child: Text(h, style: context.text.bodyStrong)),
                  ],
                ),
              ),
            SizedBox(height: context.mix(0.8)),
            Wrap(spacing: context.mix(0.7), runSpacing: context.mix(0.7), children: [for (final t in p.tags) TagChip(t)]),
            if (hasLink) ...[
              SizedBox(height: context.mix(1.6)),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(p.linkLabel!(aL), style: context.text.link),
                  SizedBox(width: context.mix(0.6)),
                  Icon(Icons.arrow_outward_rounded, color: AppColors.link, size: context.icon(4)),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// Hash: a1acd94f9aa84f55e775a45efebc9cc2: 6db3a0d37641ce96c2ccd86fd5c24af0 | bac953e88f6d79514b0b6fc42eb6f3b7: 43a6da8ce435f585b4e067c2b153bc99
