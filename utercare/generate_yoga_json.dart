import 'dart:convert';
import 'dart:io';

void main() {
  final poses = [
    {
      "id": 1,
      "name": "Bridge Pose left",
      "image": "assets/images/poses/1.png",
      "duration": 30,
      "description": "Gerakan angkat kaki kiri lurus keatas kaki kanan di tekuk."
    },
    {
      "id": 2,
      "name": "Bridge Pose Right",
      "image": "assets/images/poses/2.png",
      "duration": 20,
      "description": "Gerakan angkat kaki kanan lurus keatas kaki kiri di tekuk."
    },
    {
      "id": 3,
      "name": "Viparita Karani",
      "image": "assets/images/poses/3.png",
      "duration": 40,
      "description": "Gerakan dua kaki diangkat lurus ke atas."
    },
    {
      "id": 4,
      "name": "Dynamic Supported Bridge Pose",
      "image": "assets/images/poses/8.png",
      "duration": 40,
      "description": "Gerakan Naik Turun Panggul."
    },
    {
      "id": 5,
      "name": "Supported Bridge Pose with Legs Elevated",
      "image": "assets/images/poses/4.png",
      "duration": 30,
      "description": "Gerakan dua kaki di tekuk ke atas."
    },
    {
      "id": 6,
      "name": "Bridge Pose with Leg Cycling",
      "image": "assets/images/poses/5.png",
      "duration": 45,
      "description": "Gerakan Mengayuh Kaki."
    },
    {
      "id": 7,
      "name": "Supported Bridge Pose with Thigh Abduction",
      "image": "assets/images/poses/6.png",
      "duration": 60,
      "description": "Gerakan Buka Tutup Paha."
    },
    {
      "id": 8,
      "name": "Wind-Relieving Pose with Gentle Rocking",
      "image": "assets/images/poses/7.png",
      "duration": 30,
      "description": "Gerakan dua kaki di tekuk dengan di goyang."
    },
    {
      "id": 9,
      "name": "Side-Lying Leg Lift Left",
      "image": "assets/images/poses/9.png",
      "duration": 60,
      "description": "Gerakan Angkat satu Kaki kiri di tekuk Sambil Berbaring Samping kanan."
    },
    {
      "id": 10,
      "name": "Clamshell Exercise Left",
      "image": "assets/images/poses/10.png",
      "duration": 45,
      "description": "Gerakan buka-tutup satu kaki kiri di tekuk berbaring samping kanan."
    },
    {
      "id": 11,
      "name": "Side-Lying Leg Lift Right",
      "image": "assets/images/poses/11.png",
      "duration": 40,
      "description": "Gerakan Angkat satu Kaki kanan di tekuk Sambil Berbaring Samping kiri."
    },
    {
      "id": 12,
      "name": "Clamshell Exercise",
      "image": "assets/images/poses/12.png",
      "duration": 30,
      "description": "Gerakan buka-tutup satu kaki kanan di tekuk berbaring samping kiri."
    }
  ];

  final dir = Directory('assets');
  if (!dir.existsSync()) {
    dir.createSync(recursive: true);
  }

  File('assets/yoga_poses.json').writeAsStringSync(jsonEncode(poses));
  print("✅ yoga_poses.json created in /assets");
}
