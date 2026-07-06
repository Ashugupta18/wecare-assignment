import 'package:flutter/material.dart';

class FilterChipBar extends StatelessWidget {
  final String selected;
  final Function(String) onSelected;

  const FilterChipBar({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final filters = ["All", "waiting", "inProgress", "completed"];

    return SizedBox(
      height: 45,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: filters.length,
        itemBuilder: (_, index) {
          final filter = filters[index];

          return Padding(
            padding: const EdgeInsets.only(right: 10),
            child: ChoiceChip(
              label: Text(filter),
              selected: selected == filter,
              onSelected: (_) => onSelected(filter),
            ),
          );
        },
      ),
    );
  }
}
