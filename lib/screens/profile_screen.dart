import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      body: SingleChildScrollView(
        child: Column(
          children: [
            // 🔝 HEADER
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 40),
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [Colors.purple, Colors.blue]),
              ),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 45,
                    backgroundColor: Colors.white24,
                    child: Icon(Icons.person, size: 50, color: Colors.white),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "John Doe",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "john.doe@email.com",
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),

            Padding(
              padding: EdgeInsets.all(12),
              child: Column(
                children: [
                  // 📄 ACCOUNT INFO
                  _sectionCard(
                    title: "Account Information",
                    children: [
                      _item(Icons.person, "Full Name", "John Doe"),
                      _item(Icons.email, "Email", "john.doe@email.com"),
                      _item(Icons.business, "Organization", "My Company Inc."),
                    ],
                  ),

                  SizedBox(height: 10),

                  // 🔗 CONNECTED ACCOUNTS
                  _sectionCard(
                    title: "Connected Accounts",
                    children: [
                      _social("Facebook", Colors.blue),
                      _social("Instagram", Colors.purple),
                      _social("LinkedIn", Colors.indigo),
                      _social("TikTok", Colors.black),
                      _social("Twitter", Colors.lightBlue),
                    ],
                  ),

                  SizedBox(height: 10),

                  // ⚙️ SETTINGS
                  _sectionCard(
                    title: "Settings",
                    children: [
                      _setting(Icons.notifications, "Notifications"),
                      _setting(Icons.lock, "Privacy & Security"),
                      _setting(Icons.palette, "Appearance"),
                      _setting(Icons.help, "Help & Support"),
                    ],
                  ),

                  SizedBox(height: 10),

                  // 🚪 LOGOUT
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.red.shade200),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.logout, color: Colors.red),
                        SizedBox(width: 8),
                        Text(
                          "Sign Out",
                          style: TextStyle(
                            color: Colors.red,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 15),

                  // 🚀 PRO CARD
                  Container(
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.purple.shade100, Colors.blue.shade100],
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      children: [
                        Text(
                          "Upgrade to Pro",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          "Unlock advanced analytics and scheduling",
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 10),
                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.purple,
                            shape: StadiumBorder(),
                          ),
                          child: Text("Upgrade Now"),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 10),

                  Text(
                    "Social App v1.0.0",
                    style: TextStyle(color: Colors.grey),
                  ),

                  SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 SECTION CARD
  Widget _sectionCard({required String title, required List<Widget> children}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(12),
            color: Colors.grey[100],
            child: Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
          ),
          ...children,
        ],
      ),
    );
  }

  // 🔹 ITEM
  Widget _item(IconData icon, String title, String value) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: Colors.purple.shade100,
        child: Icon(icon, color: Colors.purple),
      ),
      title: Text(title),
      subtitle: Text(value),
      trailing: Icon(Icons.arrow_forward_ios, size: 16),
    );
  }

  // 🔹 SOCIAL
  Widget _social(String name, Color color) {
    return Container(
      margin: EdgeInsets.all(8),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: color,
                child: Text(name[0], style: TextStyle(color: Colors.white)),
              ),
              SizedBox(width: 10),
              Text(name),
            ],
          ),
          Switch(value: true, onChanged: (v) {}),
        ],
      ),
    );
  }

  // 🔹 SETTINGS
  Widget _setting(IconData icon, String text) {
    return ListTile(
      leading: Icon(icon),
      title: Text(text),
      trailing: Icon(Icons.arrow_forward_ios, size: 16),
    );
  }
}
