import 'package:flutter/material.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';

class CreatePostScreen extends StatefulWidget {
  const CreatePostScreen({super.key});

  @override
  State<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {
  String contentType = "post";
  TextEditingController contentController = TextEditingController();

  List<String> platforms = [
    "Facebook",
    "Instagram",
    "LinkedIn",
    "TikTok",
    "Twitter",
  ];

  List<String> selectedPlatforms = [];

  DateTime? selectedDate;
  TimeOfDay? selectedTime;

  File? image;

  final ImagePicker picker = ImagePicker();

  // 📸 PICK IMAGE
  Future pickImage() async {
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        image = File(picked.path);
      });
    }
  }

  // 🔁 SELECT PLATFORM
  void togglePlatform(String platform) {
    setState(() {
      if (selectedPlatforms.contains(platform)) {
        selectedPlatforms.remove(platform);
      } else {
        selectedPlatforms.add(platform);
      }
    });
  }

  // 🚀 PUBLISH
  void publish() {
    if (contentController.text.isEmpty) {
      _showMsg("Ajoute du contenu");
      return;
    }
    if (selectedPlatforms.isEmpty) {
      _showMsg("Choisis au moins une plateforme");
      return;
    }

    _showMsg("Post publié 🚀");
  }

  // 📅 SCHEDULE
  void schedule() {
    if (selectedDate == null || selectedTime == null) {
      _showMsg("Choisis date + heure");
      return;
    }

    _showMsg("Post programmé 📅");
  }

  // 🤖 AI TIME
  void suggestTime() {
    final now = DateTime.now();
    final optimal = DateTime(now.year, now.month, now.day, 14);

    setState(() {
      selectedDate = optimal;
      selectedTime = TimeOfDay(hour: 14, minute: 0);
    });

    _showMsg("Heure optimale: 14h 🔥");
  }

  void _showMsg(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      appBar: AppBar(
        title: const Text("Create Content"),
        actions: [
          IconButton(
            icon: Icon(Icons.close),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            // 🔘 POST / STORY
            Row(children: [_typeButton("post"), _typeButton("story")]),

            const SizedBox(height: 10),

            // ✏️ TEXT
            TextField(
              controller: contentController,
              maxLines: 5,
              decoration: InputDecoration(
                hintText: "What's on your mind?",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 10),

            // 📸 IMAGE
            if (image != null)
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.file(image!, height: 200, fit: BoxFit.cover),
                  ),
                  Positioned(
                    right: 5,
                    top: 5,
                    child: IconButton(
                      icon: Icon(Icons.close, color: Colors.white),
                      onPressed: () => setState(() => image = null),
                    ),
                  ),
                ],
              ),

            const SizedBox(height: 10),

            // 📸 BUTTONS
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: pickImage,
                    icon: Icon(Icons.image),
                    label: Text("Image"),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {},
                    icon: Icon(Icons.videocam),
                    label: Text("Video"),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15),

            // 🌐 PLATFORMS
            Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Select Platforms",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 10,
                    children: platforms.map((p) {
                      final selected = selectedPlatforms.contains(p);
                      return ChoiceChip(
                        label: Text(p),
                        selected: selected,
                        onSelected: (_) => togglePlatform(p),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 15),

            // 📅 SCHEDULE
            Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Schedule",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      TextButton(
                        onPressed: suggestTime,
                        child: Text("AI Suggest"),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () async {
                            final date = await showDatePicker(
                              context: context,
                              firstDate: DateTime.now(),
                              lastDate: DateTime(2100),
                              initialDate: DateTime.now(),
                            );
                            if (date != null)
                              setState(() => selectedDate = date);
                          },
                          child: Text(
                            selectedDate == null
                                ? "Date"
                                : "${selectedDate!.day}/${selectedDate!.month}",
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () async {
                            final time = await showTimePicker(
                              context: context,
                              initialTime: TimeOfDay.now(),
                            );
                            if (time != null)
                              setState(() => selectedTime = time);
                          },
                          child: Text(
                            selectedTime == null
                                ? "Time"
                                : selectedTime!.format(context),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 15),

            // 🚀 ACTIONS
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: publish,
                    child: Text("Publish"),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton(
                    onPressed: schedule,
                    child: Text("Schedule"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _typeButton(String type) {
    final selected = contentType == type;

    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => contentType = type),
        child: Container(
          padding: EdgeInsets.all(12),
          margin: EdgeInsets.all(4),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            gradient: selected
                ? LinearGradient(colors: [Colors.purple, Colors.blue])
                : null,
            color: selected ? null : Colors.white,
          ),
          child: Center(
            child: Text(
              type.toUpperCase(),
              style: TextStyle(color: selected ? Colors.white : Colors.black),
            ),
          ),
        ),
      ),
    );
  }
}
