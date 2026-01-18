import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:rick_and_morty/utils/custom_colors.dart';
import 'package:rick_and_morty/utils/enums.dart';
import 'package:rick_and_morty/veiwmodels/character_viewmodel.dart';

class FilterSpeciesCharacterWidget extends ConsumerWidget {
  const FilterSpeciesCharacterWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final characterState = ref.watch(characterViewmodelProvider);
    final textTheme = Theme.of(context).textTheme;
    final color = Theme.of(context).colorScheme;
    return Container(
      height: 25.h,
      margin: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
      width: double.infinity,
      child: Row(
        children: [
          /// HUMAN
          _buildOptionSpeciesWidget(
            species: 'Human',
            onTap: () async {
              await ref
                  .read(characterViewmodelProvider.notifier)
                  .filterSpecies(species: CharacterSpecies.human);
            },
            bgColor: characterState.species == CharacterSpecies.human
                ? CustomColors.mossGreenColor
                : color.secondary.withValues(alpha: .4),
            textStyle: textTheme.bodyMedium?.copyWith(
              color: characterState.species == CharacterSpecies.human
                  ? Colors.white
                  : Colors.grey,
              fontWeight: characterState.species == CharacterSpecies.human
                  ? FontWeight.bold
                  : FontWeight.normal,
            ),
          ),

          /// ALIEN
          _buildOptionSpeciesWidget(
            species: 'Alien',
            onTap: () async {
              await ref
                  .read(characterViewmodelProvider.notifier)
                  .filterSpecies(species: CharacterSpecies.alien);
            },
            bgColor: characterState.species == CharacterSpecies.alien
                ? CustomColors.mossGreenColor
                : color.secondary.withValues(alpha: .4),
            textStyle: textTheme.bodyMedium?.copyWith(
              color: characterState.species == CharacterSpecies.alien
                  ? Colors.white
                  : Colors.grey,
              fontWeight: characterState.species == CharacterSpecies.human
                  ? FontWeight.bold
                  : FontWeight.normal,
            ),
          ),

          /// SEARCH CHARACTER
          Expanded(
            child: TextFormField(
              readOnly: true,
              maxLines: 1,
              cursorColor: Colors.white,
              style: textTheme.bodyMedium?.copyWith(color: Colors.white),
              textAlignVertical: TextAlignVertical.bottom,
              decoration: InputDecoration(
                hintText: "Search character",
                hintStyle: textTheme.bodyMedium?.copyWith(color: Colors.white),
                isDense: true,
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.r),
                  borderSide: BorderSide(width: 2, color: Colors.white),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.r),
                  borderSide: BorderSide(width: 2, color: Colors.white),
                ),
                suffixIcon: Icon(Icons.search, color: Colors.white),
              ),
              onTap: () {
                context.pushNamed("search-character");
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOptionSpeciesWidget({
    required Function() onTap,
    required String species,
    required Color bgColor,
    TextStyle? textStyle,
  }) {
    return Bounceable(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 3.h),
        margin: EdgeInsets.only(right: 4.w),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(6.r),
        ),
        child: Text(species, style: textStyle),
      ),
    );
  }
}
