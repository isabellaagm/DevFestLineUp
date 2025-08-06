import 'package:flutter/material.dart';

void main() {
  runApp(const DevFestLineUp());
}

class DevFestLineUp extends StatelessWidget {
  const DevFestLineUp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "DevFest LineUp",
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Talk> _talksFavorites = [];
  List<Talk> talks = [
    Talk(
      "Título 1",
      "Speaker 1",
      "10:00",
      "Tema da palestra 1",
      TalkCategory.flutter,
    ),
    Talk(
      "Título 2",
      "Speaker 2",
      "11:00",
      "Tema da palestra 2",
      TalkCategory.android,
    ),
    Talk(
      "Título 3",
      "Speaker 3",
      "12:00",
      "Tema da palestra 3",
      TalkCategory.ios,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("DevFest LineUp")),
      body: ListView.builder(
        itemCount: talks.length,
        itemBuilder: (context, index) {
          final talk = talks[index];
          final isFavorite = _talksFavorites.contains(talk);
          return ListTile(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => TalkPage(talk: talk)),
              );
            },
            title: Text(talk.title),
            subtitle: Text("${talk.speaker} - ${talk.time}"),
            leading: CircleAvatar(
              backgroundColor: Colors.blue.shade100,
              child: Icon(_getCategoryIcon(talk.category), color: Colors.blue),
            ),
            trailing: IconButton(
              onPressed: () {
                setState(() {
                  if (isFavorite) {
                    _talksFavorites.remove(talk);
                  } else {
                    _talksFavorites.add(talk);
                  }
                });
              },
              icon: isFavorite
                  ? const Icon(Icons.favorite, color: Colors.red)
                  : const Icon(Icons.favorite),
            ),
          );
        },
      ),
    );
  }
}

IconData _getCategoryIcon(TalkCategory category) {
  switch (category) {
    case TalkCategory.android:
      return Icons.android;
    case TalkCategory.ios:
      return Icons.apple;
    case TalkCategory.flutter:
      return Icons.flutter_dash;
  }
}

enum TalkCategory { android, ios, flutter }

class Talk {
  final String title;
  final String speaker;
  final String time;
  final String description;
  final TalkCategory category;

  Talk(this.title, this.speaker, this.time, this.description, this.category);
}

class TalkPage extends StatelessWidget {
  final Talk talk;

  const TalkPage({super.key, required this.talk});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Detalhe da Talk")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              talk.title,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
