import 'package:material_ui/material_ui.dart';

class ThemeDemoPage extends StatelessWidget {
  const ThemeDemoPage({
    super.key,
    required this.onToggleTheme,
    required this.onToggleLocale,
  });

  final VoidCallback onToggleTheme;
  final VoidCallback onToggleLocale;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Scaffold(
      appBar: AppBar(title: const Text('النصوص والثيم والعربي')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ListView(
            children: [
              // كل شكل بييجي من textTheme، مش مقاسات مكتوبة بالإيد
              Text('عنوان كبير', style: textTheme.displayLarge),
              const SizedBox(height: 8),
              Text('عنوان فرعي', style: textTheme.titleMedium),
              const SizedBox(height: 8),
              Text(
                'وصف طويل للكورس بيشرح كل حاجة هتتعلمها في فلتر، من أول widget لحد أول تطبيق كامل، '
                'والنص الطويل بيتقص بنقط بدل ما يكسر الشكل.',
                style: textTheme.bodySmall,
                textAlign: TextAlign.start,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 24),
              // start و end بدل left و right: نفس الكود بيشتغل في العربي والإنجليزي
              Padding(
                padding: const EdgeInsetsDirectional.only(start: 16, end: 8),
                child: Row(
                  children: [
                    Icon(
                      isRtl ? Icons.arrow_back : Icons.arrow_forward,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(width: 8),
                    const Flexible(
                      child: Text('السهم ده بيتبع اتجاه اللغة، مش ثابت'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              const Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text('AlignmentDirectional.centerStart'),
              ),
              const SizedBox(height: 24),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  ElevatedButton(
                    onPressed: onToggleTheme,
                    child: const Text('بدّل الوضع'),
                  ),
                  ElevatedButton(
                    onPressed: onToggleLocale,
                    child: const Text('بدّل اللغة'),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              const SelectableText('flutter run -d chrome'),
            ],
          ),
        ),
      ),
    );
  }
}
