import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:health_data_hub/presentation/screens/health_profile_screen/widgets/genotype/gene_to_health_overview.dart';
import 'package:health_data_hub/presentation/screens/health_profile_screen/widgets/genotype/genotype_score_section.dart';
import 'package:health_data_hub/presentation/screens/health_profile_screen/widgets/genotype/organwise_score_section.dart';
import 'package:health_data_hub/presentation/ui/component/about_text_block.dart';

class GenotypeView extends StatelessWidget {
  const GenotypeView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Gap(28),

        /// dna helix with gene markers
        GeneToHealthOverview(),
        Gap(34),

        /// genotype score meter with description card
        GenotypeScoreSection(),
        Gap(24),

        /// about slc6a4
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 32),
          child: AboutTextBlock(
            title: "ABOUT SLC6A4",
            titleSuffix: "  Serotonin Transporter Gene",
            underline: true,
            body:
                "SLC6A4 is a gene that provides instructions for making "
                "the serotonin transporter protein, which helps carry "
                "serotonin between nerve cells in the brain. Serotonin "
                "regulates mood, sleep, appetite, and stress responses. "
                "Variations in this gene have been associated with "
                "differences in emotional resilience, stress sensitivity, "
                "and overall mental wellbeing.",
          ),
        ),
        Gap(26),

        /// organwise strengths and weaknesses
        OrganwiseScoreSection(),
        Gap(40),
      ],
    );
  }
}
