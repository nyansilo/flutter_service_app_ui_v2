// import 'package:flutter/material.dart';
// import '../../../../core/constants/app_dimensions.dart';
// import '../widgets/language/language_selector_tile.dart';

// class AppLanguageScreen extends StatefulWidget {
//   const AppLanguageScreen({super.key});

//   @override
//   State<AppLanguageScreen> createState() => _AppLanguageScreenState();
// }

// class _AppLanguageScreenState extends State<AppLanguageScreen> {
//   // Local active locale pipeline tracker (Defaulting to English)
//   String _selectedLanguageCode = 'en';

//   final List<Map<String, String>> _languages = [
//     {'code': 'en', 'name': 'English', 'nativeName': 'English (United Kingdom)'},
//     {'code': 'sw', 'name': 'Swahili', 'nativeName': 'Kiswahili (Tanzania)'},
//   ];

//   void _handleLanguageChange(String code) {
//     setState(() => _selectedLanguageCode = code);

//     // Quick interactive toast feedback before configuration syncs to engine state
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(
//           code == 'sw'
//               ? 'Lugha imebadilishwa kuwa Kiswahili'
//               : 'Language updated to English',
//         ),
//         duration: const Duration(seconds: 1),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     return Scaffold(
//       backgroundColor: theme.colorScheme.surface,
//       appBar: AppBar(
//         backgroundColor: theme.colorScheme.surface,
//         elevation: 0,
//         scrolledUnderElevation: 0,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: Text(
//           'App Language',
//           style: theme.textTheme.titleMedium?.copyWith(
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         centerTitle: true,
//       ),
//       body: SafeArea(
//         child: Center(
//           child: ConstrainedBox(
//             constraints: const BoxConstraints(
//               maxWidth: AppDimensions.maxDashboardWidth,
//             ),
//             child: ListView.separated(
//               padding: const EdgeInsets.all(AppDimensions.paddingM),
//               itemCount: _languages.length,
//               separatorBuilder: (context, index) => AppDimensions.gapM,
//               itemBuilder: (context, index) {
//                 final lang = _languages[index];
//                 final isSelected = _selectedLanguageCode == lang['code'];

//                 return LanguageSelectorTile(
//                   languageName: lang['name']!,
//                   nativeName: lang['nativeName']!,
//                   isSelected: isSelected,
//                   onTap: () => _handleLanguageChange(lang['code']!),
//                 );
//               },
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/extensions/build_context_extensions.dart'; // Imported context layer shortcuts
import '../widgets/language/language_selector_tile.dart';

class AppLanguageScreen extends StatefulWidget {
  const AppLanguageScreen({super.key});

  @override
  State<AppLanguageScreen> createState() => _AppLanguageScreenState();
}

class _AppLanguageScreenState extends State<AppLanguageScreen> {
  // Local active locale pipeline tracker (Defaulting to English)
  String _selectedLanguageCode = 'en';

  final List<Map<String, String>> _languages = [
    {'code': 'en', 'name': 'English', 'nativeName': 'English (United Kingdom)'},
    {'code': 'sw', 'name': 'Swahili', 'nativeName': 'Kiswahili (Tanzania)'},
  ];

  void _handleLanguageChange(String code) {
    setState(() => _selectedLanguageCode = code);

    // Quick interactive toast feedback before configuration syncs to engine state
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          code == 'sw'
              ? 'Lugha imebadilishwa kuwa Kiswahili'
              : 'Language updated to English',
        ),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colorScheme.surface,
      appBar: AppBar(
        backgroundColor: context.colorScheme.surface,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            size: AppDimensions.iconS,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'App Language',
          style: context.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppDimensions.maxDashboardWidth,
            ),
            child: ListView.separated(
              padding: const EdgeInsets.all(AppDimensions.paddingM),
              itemCount: _languages.length,
              separatorBuilder: (context, index) => AppDimensions.gapM,
              itemBuilder: (context, index) {
                final lang = _languages[index];
                final isSelected = _selectedLanguageCode == lang['code'];

                return LanguageSelectorTile(
                  languageName: lang['name']!,
                  nativeName: lang['nativeName']!,
                  isSelected: isSelected,
                  onTap: () => _handleLanguageChange(lang['code']!),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
