import 'package:flutter/material.dart';
import '../models/session.dart';
import '../widgets/add_session_sheet.dart';
import '../widgets/session_card.dart';
import '../widgets/stat_box.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Empty state dekhne ke liye is list ko [] kar do
  List<Session> sessions = [
    Session(
      title: 'Data Structures revision',
      subtitle: 'Chapters 4-5, practice tree problems',
      date: 'Mon, 12 Oct',
      time: '4:00 PM',
      status: 'Pending',
    ),
    Session(
      title: 'Flutter quiz prep',
      subtitle: 'Review ListView and Navigator',
      date: 'Tue, 13 Oct',
      time: '6:30 PM',
      status: 'Pending',
    ),
    Session(
      title: 'Calculus problem set',
      subtitle: 'Exercises 7.2, questions 1-10',
      date: 'Wed, 14 Oct',
      time: '10:00 AM',
      status: 'Done',
    ),
    Session(
      title: 'Group project meeting',
      subtitle: 'Finalize slides with the team',
      date: 'Thu, 15 Oct',
      time: '2:00 PM',
      status: 'Pending',
    ),
  ];

  int countStatus(String status) {
    int count = 0;
    for (int i = 0; i < sessions.length; i++) {
      if (sessions[i].status == status) {
        count++;
      }
    }
    return count;
  }

  void openAddSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      builder: (context) {
        return AddSessionSheet(
          onAdd: (title, desc) {
            setState(() {
              sessions.add(Session(
                title: title.isEmpty ? 'New session' : title,
                subtitle: desc,
                date: 'Fri, 16 Oct',
                time: '5:00 PM',
                status: 'Pending',
              ));
            });
          },
        );
      },
    );
  }

  Widget buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 40, 16, 16),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF4339A8), Color(0xFF8B7AE8)],
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('StudyNest',
              style: TextStyle(color: Colors.white70, fontSize: 10)),
          const SizedBox(height: 4),
          const Text(
            'Hello, Laraib!',
            style: TextStyle(
                color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
          ),
          Text(
            'You have ${sessions.length} sessions planned.',
            style: const TextStyle(color: Colors.white70, fontSize: 11),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              StatBox(number: '${sessions.length}', label: 'Total'),
              StatBox(number: '${countStatus('Pending')}', label: 'Pending'),
              StatBox(number: '${countStatus('Done')}', label: 'Done'),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          CircleAvatar(
            radius: 55,
            backgroundColor: Color(0xFFE8E6F7),
            child: Icon(Icons.chat_bubble_outline,
                size: 40, color: Color(0xFF4339A8)),
          ),
          SizedBox(height: 16),
          Text('No study sessions yet',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          SizedBox(height: 6),
          Text('Tap the + button to plan your first session.',
              style: TextStyle(fontSize: 11, color: Colors.grey)),
        ],
      ),
    );
  }

  Widget buildList() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          const Text('Upcoming sessions',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          const SizedBox(height: 10),
          Expanded(
            child: ListView.builder(
              itemCount: sessions.length,
              itemBuilder: (context, index) {
                return SessionCard(session: sessions[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F3FB),
      body: Stack(
        children: [
          Column(
            children: [
              buildHeader(),
              Expanded(
                child: sessions.isEmpty ? buildEmptyState() : buildList(),
              ),
            ],
          ),
          Positioned(
            bottom: 16,
            right: 16,
            child: FloatingActionButton(
              backgroundColor: const Color(0xFFF4A83A),
              shape: const CircleBorder(),
              onPressed: openAddSheet,
              child: const Icon(Icons.add, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
