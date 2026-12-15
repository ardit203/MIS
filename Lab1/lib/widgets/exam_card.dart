import 'package:material_ui/material_ui.dart';

import '../models/exam.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;
  final VoidCallback onTap;

  const ExamCard({super.key, required this.exam, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final passed = exam.isPassed;
    final textColor = passed ? Colors.grey.shade600 : Colors.black87;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      color: passed ? Colors.grey.shade300 : Colors.teal.shade50,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              SizedBox(
                width: 50,
                child: Column(
                  children: [
                    Text(
                      exam.dateTime.day.toString(),
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: textColor,
                      ),
                    ),
                    Text(
                      '${exam.dateTime.month}/${exam.dateTime.year % 100}',
                      style: TextStyle(fontSize: 12, color: textColor),
                    ),
                  ],
                ),
              ),
              Container(
                width: 1,
                height: 50,
                margin: const EdgeInsets.symmetric(horizontal: 10),
                color: Colors.black26,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      exam.subject,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: textColor,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Датум: ${exam.dateText}  во ${exam.timeText}',
                      style: TextStyle(color: textColor),
                    ),
                    Text(
                      'Простории: ${exam.roomsText}',
                      style: TextStyle(color: textColor),
                    ),
                  ],
                ),
              ),
              if (passed)
                Text(
                  'поминат',
                  style: TextStyle(fontSize: 12, color: textColor),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
