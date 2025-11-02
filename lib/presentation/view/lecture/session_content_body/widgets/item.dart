import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:flutter/material.dart';

class SessionContentPage extends StatefulWidget {
  const SessionContentPage({super.key});

  @override
  State<SessionContentPage> createState() => _SessionContentPageState();
}

class _SessionContentPageState extends State<SessionContentPage> {
  final List<SessionItem> items = [
    SessionItem(title: 'المقدمة', duration: '١٠ دقائق', isMandatory: true),
    SessionItem(title: 'تلاوة القرآن', duration: '٣٠ دقيقة', isMandatory: true),
    SessionItem(title: 'نقاش وأسئلة', duration: '١٥ دقيقة', isMandatory: false),
    SessionItem(title: 'الخاتمة', duration: '٥ دقائق', isMandatory: true),
  ];

  int get doneCount => items.where((item) => item.isDone).length;
  double get progress => doneCount / items.length;

  void markDone(int index) async {
    if (items[index].isDone) return;

    bool? confirm = await showDialog<bool>(
      context: context,
      builder: (context) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          title: const Text('تأكيد'),
          content: const Text(
            'هل أنت متأكد أنك أنهيت هذا الجزء؟ لا يمكن التراجع بعد التأكيد.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('إلغاء'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('تأكيد'),
            ),
          ],
        ),
      ),
    );

    if (confirm == true) {
      setState(() {
        items[index].isDone = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F7FA),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 500),
                child: Column(
                  children: [
                    // Header
                    const SizedBox(height: 20),
                    const Text(
                      'محتوى الجلسة',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2D3436),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'تم إنجاز $doneCount من ${items.length} أجزاء',
                      style: const TextStyle(
                        fontSize: 16,
                        color: Color(0xFF555555),
                      ),
                    ),
                    const SizedBox(height: 10),

                    // Progress Bar
                    Container(
                      height: 12,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE0E0E0),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: FractionallySizedBox(
                        alignment: Alignment.centerRight,
                        widthFactor: progress,
                        child: Container(
                          decoration: BoxDecoration(
                            color: const Color(0xFF27AE60),
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Session Items
                    Expanded(
                      child: ListView.builder(
                        itemCount: items.length,
                        itemBuilder: (context, index) {
                          final item = items[index];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: InkWell(
                              onTap: () {},
                              borderRadius: BorderRadius.circular(10),
                              child: Container(
                                padding: const EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: 10.cr,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withValues(
                                        alpha: 0.08,
                                      ),
                                      blurRadius: 6,
                                      offset: const Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Opacity(
                                        opacity: item.isDone ? 0.6 : 1.0,
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              item.title,
                                              style: TextStyle(
                                                fontSize: 18,
                                                fontWeight: FontWeight.bold,
                                                decoration: item.isDone
                                                    ? TextDecoration.lineThrough
                                                    : TextDecoration.none,
                                              ),
                                            ),
                                            const SizedBox(height: 4),
                                            Row(
                                              children: [
                                                Text(
                                                  item.duration,
                                                  style: const TextStyle(
                                                    fontSize: 15,
                                                    color: Color(0xFF555555),
                                                  ),
                                                ),
                                                const Text(
                                                  ' • ',
                                                  style: TextStyle(
                                                    fontSize: 15,
                                                    color: Color(0xFF555555),
                                                  ),
                                                ),
                                                Text(
                                                  item.isMandatory
                                                      ? 'إجباري'
                                                      : 'اختياري',
                                                  style: TextStyle(
                                                    fontSize: 15,
                                                    fontWeight: FontWeight.bold,
                                                    color: item.isMandatory
                                                        ? const Color(
                                                            0xFFE63946,
                                                          )
                                                        : const Color(
                                                            0xFF2A9D8F,
                                                          ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    // Done Button
                                    InkWell(
                                      onTap: () => markDone(index),
                                      borderRadius: BorderRadius.circular(18),
                                      child: Container(
                                        width: 36,
                                        height: 36,
                                        decoration: BoxDecoration(
                                          color: item.isDone
                                              ? const Color(0xFF27AE60)
                                              : const Color(0xFFEEEEEE),
                                          shape: BoxShape.circle,
                                        ),
                                        child: Icon(
                                          Icons.check,
                                          color: item.isDone
                                              ? Colors.white
                                              : Colors.black54,
                                          size: 20,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class SessionItem {
  final String title;
  final String duration;
  final bool isMandatory;
  bool isDone;

  SessionItem({
    required this.title,
    required this.duration,
    required this.isMandatory,
    this.isDone = false,
  });
}
