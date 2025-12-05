import 'package:flutter/material.dart';
class Search extends StatelessWidget {
  const Search({super.key});

  @override
 Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text('My Stylish List'),
          backgroundColor: Colors.teal,
        ),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: ListView(
            children: <Widget>[
              _buildListTile(Icons.home, 'Home', 'Go to the home screen', Colors.blue),
              _buildListTile(Icons.account_circle, 'Profile', 'View your profile', Colors.green),
              _buildListTile(Icons.settings, 'Settings', 'Adjust your preferences', Colors.orange),
              _buildListTile(Icons.notifications, 'Notifications', 'Check your notifications', Colors.red),
              _buildListTile(Icons.help, 'Help & Support', 'Get help with your account', Colors.purple),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildListTile(IconData icon, String title, String subtitle, Color iconColor) {
    return Card(
      elevation: 4,
      margin: EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        leading: Icon(
          icon,
          color: iconColor,
          size: 30,
        ),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey[600],
          ),
        ),
        trailing: Icon(
          Icons.arrow_forward_ios,
          size: 20,
          color: Colors.grey[500],
        ),
        tileColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        onTap: () {
          // You can add action for tap here
          print('$title tapped!');
        },
      ),
    );
  }
}