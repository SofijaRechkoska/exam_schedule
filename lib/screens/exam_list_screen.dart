
import 'package:flutter/material.dart';
import '../models/exam.dart';
import '../widgets/exam_card.dart';
import 'exam_detail_screen.dart';

class ExamListScreen extends StatefulWidget {
  const ExamListScreen({super.key});

  @override
  State<ExamListScreen> createState() => _ExamListScreenState();
}

class _ExamListScreenState extends State<ExamListScreen> {
  final List<Exam> allExams = [
    Exam(
      subjectName: 'Структурно програмирање',
      dateTime: DateTime(2026, 1, 15, 10, 0),
      rooms: ['Амфитеатар МФ', 'Просторија 315'],
    ),
    Exam(
      subjectName: 'Калкулус',
      dateTime: DateTime(2026, 1, 20, 9, 30),
      rooms: ['Просторија 215'],
    ),
    Exam(
      subjectName: 'Бази на податоци',
      dateTime: DateTime(2025, 1, 28, 14, 0),
      rooms: ['Лаб. 3', 'Просторија 115'],
    ),
    Exam(
      subjectName: 'Оперативни системи',
      dateTime: DateTime(2026, 12, 10, 11, 0), 
      rooms: ['Барака 3.2'],
    ),
    Exam(
      subjectName: 'Интегрирани системи',
      dateTime: DateTime(2025, 2, 5, 12, 0),
      rooms: ['Амфитеатар ТМФ'],
    ),
    Exam(
      subjectName: 'Веб Програмирање',
      dateTime: DateTime(2026, 2, 15, 10, 0),
      rooms: ['Лаб. 13'],
    ),
    Exam(
      subjectName: 'Алгоритми и Податочни структури',
      dateTime: DateTime(2026, 1, 30, 9, 0),
      rooms: ['Лаб. 1','Лаб. 2'],
    ),
    Exam(
      subjectName: 'Мобилни информациски системи',
      dateTime: DateTime(2026, 2, 20, 13, 30),
      rooms: ['Просторија 215'],
    ),
    Exam(
      subjectName: 'Дискретна Математика',
      dateTime: DateTime(2026, 12, 24, 16, 0), 
      rooms: ['Просторија 200АБ'],
    ),
    Exam(
      subjectName: 'Објектно-Ориентирано Програмирање',
      dateTime: DateTime(2026, 2, 25, 11, 0),
      rooms: ['Амфитеатар ФИНКИ'],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    allExams.sort((a, b) => a.dateTime.compareTo(b.dateTime));

    const String indexNumber = '221064'; 
    final int totalExams = allExams.length;

    return Scaffold(
      appBar: AppBar(
        title: Text('Распоред за испити - $indexNumber'),
        backgroundColor: const Color(0xFF4C1D3D),
        foregroundColor: Colors.white,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF4C1D3D),
              Color(0xFF852E4E),
              Color(0xFFA33757),
              Color(0xFFDC586D),
              Color(0xFFFB9590),
              Color(0xFFFFBB94),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Stack(
          children: [
            ListView.builder(
              padding: const EdgeInsets.only(bottom: 100),
              itemCount: totalExams,
              itemBuilder: (context, index) {
                final exam = allExams[index];
                return Hero(
                  tag: exam.subjectName,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(25),
                    onTap: () {
                      Navigator.of(context).push(
                        PageRouteBuilder(
                          transitionDuration: const Duration(milliseconds: 500),
                          pageBuilder: (_, __, ___) => ExamDetailScreen(exam: exam),
                          transitionsBuilder: (_, anim, __, child) => FadeTransition(
                            opacity: anim,
                            child: child,
                          ),
                        ),
                      );
                    },
                    child: ExamCard(exam: exam),
                  ),
                );
              },
            ),
            // Floating badge
            Positioned(
              bottom: 20,
              left: MediaQuery.of(context).size.width / 2 - 100,
              child: Container(
                width: 200,
                height: 55,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF8E2DE2), Color(0xFF4A00E0)],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.school, color: Colors.white),
                    const SizedBox(width: 8),
                    Text(
                      'Вкупно: $totalExams',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}