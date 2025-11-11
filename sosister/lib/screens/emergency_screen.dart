import 'package:flutter/material.dart';

class EmergencyScreen extends StatefulWidget {
  @override
  _EmergencyScreenState createState() => _EmergencyScreenState();
}

class _EmergencyScreenState extends State<EmergencyScreen> {
  final List<Map<String, dynamic>> _emergencyContacts = [
    {
      'name': 'National GBV Helpline',
      'number': '0800428428',
      'description': '24/7 Gender-Based Violence Support',
      'icon': Icons.favorite,
      'color': Colors.pink
    },
    {
      'name': 'Police Emergency',
      'number': '10111',
      'description': 'South African Police Service',
      'icon': Icons.security,
      'color': Colors.blue
    },
    {
      'name': 'Ambulance',
      'number': '10177',
      'description': 'Emergency Medical Services',
      'icon': Icons.medical_services,
      'color': Colors.red
    },
    {
      'name': 'Lifeline',
      'number': '0861322322',
      'description': 'Counselling & Suicide Prevention',
      'icon': Icons.psychology,
      'color': Colors.green
    },
    {
      'name': 'Childline',
      'number': '0800055555',
      'description': 'Child Protection Services',
      'icon': Icons.child_care,
      'color': Colors.orange
    },
  ];

  bool _isSendingAlert = false;
  List<Map<String, dynamic>> _trustedContacts = [
    {'name': 'Family Member', 'number': '', 'relationship': 'Family'},
    {'name': 'Close Friend', 'number': '', 'relationship': 'Friend'},
    {'name': 'Trusted Neighbor', 'number': '', 'relationship': 'Neighbor'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.red.shade50,
      appBar: AppBar(
        title: Text('Emergency Assistance'),
        backgroundColor: Colors.red,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Emergency SOS Button
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(30),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.red.shade600, Colors.red.shade400],
                ),
              ),
              child: Column(
                children: [
                  Icon(Icons.warning_rounded, color: Colors.white, size: 60),
                  SizedBox(height: 16),
                  Text(
                    'EMERGENCY ASSISTANCE',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Press the SOS button to send your location and emergency alert to your contacts and nearby authorities',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white.withOpacity(0.9), height: 1.4),
                  ),
                  SizedBox(height: 25),
                  GestureDetector(
                    onLongPress: _sendEmergencyAlert,
                    child: Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 10,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: _isSendingAlert
                          ? Center(
                              child: CircularProgressIndicator(
                                valueColor: AlwaysStoppedAnimation<Color>(Colors.red),
                              ),
                            )
                          : Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'SOS',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.red,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Icon(Icons.emergency, size: 24, color: Colors.red),
                              ],
                            ),
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Hold for 3 seconds',
                    style: TextStyle(color: Colors.white.withOpacity(0.8)),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            
            // Trusted Contacts
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.contacts, color: Colors.purple),
                      SizedBox(width: 8),
                      Text(
                        'Trusted Contacts',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Text(
                    'People who will receive your emergency alerts',
                    style: TextStyle(color: Colors.grey),
                  ),
                  SizedBox(height: 15),
                  ..._trustedContacts.map((contact) => _buildTrustedContact(contact)).toList(),
                  SizedBox(height: 10),
                  OutlinedButton.icon(
                    onPressed: _addTrustedContact,
                    icon: Icon(Icons.add),
                    label: Text('Add Trusted Contact'),
                  ),
                ],
              ),
            ),
            SizedBox(height: 25),
            
            // Quick Actions
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Quick Emergency Contacts',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 15),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: GridView.count(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                children: _emergencyContacts.map((contact) => _buildEmergencyContact(contact)).toList(),
              ),
            ),
            SizedBox(height: 25),
            
            // Safety Tips
            Container(
              margin: EdgeInsets.all(16),
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.orange.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.orange.shade100),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.lightbulb_outline, color: Colors.orange),
                      SizedBox(width: 8),
                      Text(
                        'Safety Tips',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  SizedBox(height: 12),
                  _buildSafetyTip('Trust your instincts - if something feels wrong, it probably is'),
                  _buildSafetyTip('Share your location with trusted contacts'),
                  _buildSafetyTip('Plan your route in advance and avoid isolated areas'),
                  _buildSafetyTip('Keep emergency numbers saved and easily accessible'),
                  _buildSafetyTip('Have a code word with friends/family for dangerous situations'),
                ],
              ),
            ),

            // Emergency Protocols
            Container(
              margin: EdgeInsets.all(16),
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.blue.shade100),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.checklist, color: Colors.blue),
                      SizedBox(width: 8),
                      Text(
                        'Emergency Protocol',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  SizedBox(height: 12),
                  _buildProtocolStep('1. Stay calm and assess the situation'),
                  _buildProtocolStep('2. Move to a safe location if possible'),
                  _buildProtocolStep('3. Use SOS button to alert contacts'),
                  _buildProtocolStep('4. Call emergency services if safe to do so'),
                  _buildProtocolStep('5. Provide clear location information'),
                  _buildProtocolStep('6. Follow instructions from authorities'),
                ],
              ),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildTrustedContact(Map<String, dynamic> contact) {
    return Card(
      margin: EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.purple.shade100,
          child: Icon(Icons.person, color: Colors.purple),
        ),
        title: Text(contact['name']),
        subtitle: Text(contact['relationship']),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: Icon(Icons.call, color: Colors.green),
              onPressed: contact['number'].isEmpty ? null : () => _showCallDialog(contact['number']),
            ),
            IconButton(
              icon: Icon(Icons.edit, color: Colors.blue),
              onPressed: () => _editTrustedContact(contact),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmergencyContact(Map<String, dynamic> contact) {
    return Card(
      elevation: 3,
      child: InkWell(
        onTap: () => _showCallDialog(contact['number']),
        child: Container(
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(contact['icon'], color: contact['color'], size: 30),
              SizedBox(height: 8),
              Text(
                contact['name'],
                textAlign: TextAlign.center,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
              ),
              SizedBox(height: 4),
              Text(
                contact['number'],
                style: TextStyle(color: Colors.grey, fontSize: 11),
              ),
              SizedBox(height: 4),
              Text(
                contact['description'],
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey, fontSize: 10),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSafetyTip(String tip) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.circle, size: 6, color: Colors.orange),
          SizedBox(width: 8),
          Expanded(
            child: Text(
              tip,
              style: TextStyle(fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProtocolStep(String step) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.arrow_forward_ios, size: 12, color: Colors.blue),
          SizedBox(width: 8),
          Expanded(
            child: Text(
              step,
              style: TextStyle(fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  void _sendEmergencyAlert() async {
    setState(() => _isSendingAlert = true);

    // Simulate network delay
    await Future.delayed(Duration(seconds: 2));

    // Show confirmation dialog
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Emergency Alert Sent!'),
        content: Text(
          'Your emergency alert has been sent to your trusted contacts and nearby authorities. '
          'Help is on the way. Stay safe and try to move to a secure location if possible.',
        ),
        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.pop(context, true),
            child: Text('OK'),
          ),
        ],
      ),
    );

    setState(() => _isSendingAlert = false);

    if (confirmed == true) {
      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Emergency alert sent successfully!'),
          backgroundColor: Colors.green,
          duration: Duration(seconds: 5),
        ),
      );
    }
  }

  void _addTrustedContact() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Add Trusted Contact'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: InputDecoration(labelText: 'Name'),
            ),
            TextField(
              decoration: InputDecoration(labelText: 'Phone Number'),
              keyboardType: TextInputType.phone,
            ),
            TextField(
              decoration: InputDecoration(labelText: 'Relationship'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Contact added successfully!')),
              );
            },
            child: Text('Save'),
          ),
        ],
      ),
    );
  }

  void _editTrustedContact(Map<String, dynamic> contact) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Edit Contact'),
        content: Text('Edit contact functionality would go here'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showCallDialog(String number) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Call Emergency Service'),
        content: Text('Would you like to call $number?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Calling $number... (Demo)')),
              );
            },
            child: Text('Call'),
          ),
        ],
      ),
    );
  }
}