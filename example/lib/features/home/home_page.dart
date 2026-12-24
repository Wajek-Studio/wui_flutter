import 'package:flutter/material.dart';
import 'package:wui_flutter/wui_flutter.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Widget _buildLeading(Color bgColor, Color iconColor, IconData icon) {
    return Container(
      width: 34,
      height: 34,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Icon(
        icon,
        size: 18,
        color: iconColor,
      ),
    );
  }

  Widget _buildTrailing() {
    return const Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text("23/12/26"),
        Text("15:18"),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return WuiPage(
      appBar: AppBar(
        title: const Text("Home"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(6, 4, 6, 8),
              child: Text("Two Line (Top / Center / Bottom)", style: theme.textTheme.titleSmall),
            ),
            WuiListTileTwoLine(
              position: WuiListTilePosition.top,
              leading: _buildLeading(
                colorScheme.primaryContainer,
                colorScheme.onPrimaryContainer,
                Icons.hourglass_bottom,
              ),
              title: const Text("Top"),
              subTitle: const Text("Rp. 150.000,00"),
              trailing: _buildTrailing(),
            ),
            const SizedBox(height: 5),
            WuiListTileTwoLine(
              position: WuiListTilePosition.center,
              leading: _buildLeading(
                colorScheme.secondaryContainer,
                colorScheme.onSecondaryContainer,
                Icons.local_mall,
              ),
              title: const Text("Center"),
              subTitle: const Text("Rp. 155.700,00"),
              trailing: _buildTrailing(),
            ),
            const SizedBox(height: 5),
            WuiListTileTwoLine(
              position: WuiListTilePosition.bottom,
              leading: _buildLeading(
                colorScheme.tertiaryContainer,
                colorScheme.onTertiaryContainer,
                Icons.check,
              ),
              title: const Text("Bottom"),
              subTitle: const Text("Rp. 87.000,00"),
              trailing: _buildTrailing(),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.fromLTRB(6, 4, 6, 8),
              child: Text("Three Line (Top / Center / Bottom)", style: theme.textTheme.titleSmall),
            ),
            WuiListTileThreeLine(
              position: WuiListTilePosition.top,
              leading: _buildLeading(
                colorScheme.primaryContainer,
                colorScheme.onPrimaryContainer,
                Icons.hourglass_bottom,
              ),
              overline: const Text("Overline"),
              title: const Text("Top"),
              subTitle: const Text("Rp. 150.000,00"),
              trailing: _buildTrailing(),
            ),
            const SizedBox(height: 5),
            WuiListTileThreeLine(
              position: WuiListTilePosition.center,
              leading: _buildLeading(
                colorScheme.secondaryContainer,
                colorScheme.onSecondaryContainer,
                Icons.local_mall,
              ),
              overline: const Text("Overline"),
              title: const Text("Center"),
              subTitle: const Text("Rp. 155.700,00"),
              trailing: _buildTrailing(),
            ),
            const SizedBox(height: 5),
            WuiListTileThreeLine(
              position: WuiListTilePosition.bottom,
              leading: _buildLeading(
                colorScheme.tertiaryContainer,
                colorScheme.onTertiaryContainer,
                Icons.check,
              ),
              overline: const Text("Overline"),
              title: const Text("Bottom"),
              subTitle: const Text("Rp. 87.000,00"),
              trailing: _buildTrailing(),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.fromLTRB(6, 4, 6, 8),
              child: Text("Color (Normal / Primary / Error)", style: theme.textTheme.titleSmall),
            ),
            WuiListTileTwoLine(
              position: WuiListTilePosition.top,
              color: WuiListTileColor.normal,
              leading: _buildLeading(
                colorScheme.onSurface.withAlpha(32),
                colorScheme.onSurface,
                Icons.circle_outlined,
              ),
              title: const Text("Normal"),
              subTitle: const Text("WuiListTileColor.normal"),
              trailing: _buildTrailing(),
            ),
            const SizedBox(height: 5),
            WuiListTileTwoLine(
              position: WuiListTilePosition.center,
              color: WuiListTileColor.primary,
              leading: _buildLeading(
                colorScheme.primaryContainer,
                colorScheme.onPrimaryContainer,
                Icons.check_circle_outline,
              ),
              title: const Text("Primary"),
              subTitle: const Text("WuiListTileColor.primary"),
              trailing: _buildTrailing(),
            ),
            const SizedBox(height: 5),
            WuiListTileTwoLine(
              position: WuiListTilePosition.bottom,
              color: WuiListTileColor.error,
              leading: _buildLeading(
                colorScheme.errorContainer,
                colorScheme.onErrorContainer,
                Icons.error_outline,
              ),
              title: const Text("Error"),
              subTitle: const Text("WuiListTileColor.error"),
              trailing: _buildTrailing(),
            ),
          ],
        ),
      ),
    );
  }
}
