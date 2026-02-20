import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../state/favorite_color_state.dart';
import 'preview_page.dart';

class ColorOption {
  final Color color;
  final String name;

  const ColorOption(this.color, this.name);
}

class ColorPickerPage extends StatelessWidget {
  const ColorPickerPage({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<FavoriteColorState>();

    const options = <ColorOption>[
      ColorOption(Color.fromARGB(255, 0, 0, 0), 'Black'),
      ColorOption(Color.fromARGB(255, 255, 0, 204), 'Pink'),
      ColorOption(Colors.purple, 'Purple'),
      ColorOption(Colors.purple, 'Purple'),
      ColorOption(Colors.amber, 'Amber'),
      ColorOption(Colors.red, 'Red'),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pick Favorite Color'),
        actions: [
          IconButton(
            icon: const Icon(Icons.visibility),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const PreviewPage()),
              );
            },
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Current: ${state.name}',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),
            Container(
              height: 80,
              decoration: BoxDecoration(
                color: state.favorite,
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Select one:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.separated(
                itemCount: options.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (context, i) {
                  final opt = options[i];
                  final isSelected = state.favorite.value == opt.color.value;

                  return ListTile(
                    tileColor: opt.color.withOpacity(0.15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    leading: CircleAvatar(backgroundColor: opt.color),
                    title: Text(opt.name),
                    trailing: isSelected ? const Icon(Icons.check_circle) : null,
                    onTap: () => context
                        .read<FavoriteColorState>()
                        .setFavorite(opt.color, opt.name),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
