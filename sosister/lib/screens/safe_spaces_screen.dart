import 'package:flutter/material.dart';

class SafeSpacesScreen extends StatefulWidget {
  @override
  _SafeSpacesScreenState createState() => _SafeSpacesScreenState();
}

class _SafeSpacesScreenState extends State<SafeSpacesScreen> {
  final List<Map<String, dynamic>> _safeSpaces = [
    {
      'name': 'Community Center',
      'description': 'Safe space for women and LGBTQ+ community',
      'type': 'community',
      'address': '123 Main Street, City Center',
      'hours': '24/7',
      'phone': '012-345-6789'
    },
    {
      'name': 'Police Station',
      'description': '24/7 security and assistance',
      'type': 'security',
      'address': '456 Security Ave, Downtown',
      'hours': '24/7',
      'phone': '10111'
    },
    {
      'name': 'Healthcare Clinic',
      'description': 'Medical and psychological support',
      'type': 'health',
      'address': '789 Health Blvd, Medical District',
      'hours': '8:00 AM - 6:00 PM',
      'phone': '012-987-6543'
    },
    {
      'name': 'Women\'s Shelter',
      'description': 'Emergency accommodation and support',
      'type': 'shelter',
      'address': 'Confidential Location',
      'hours': '24/7',
      'phone': '0800-428-428'
    },
    {
      'name': 'Legal Aid Office',
      'description': 'Free legal assistance and advice',
      'type': 'legal',
      'address': '321 Justice Road, Court District',
      'hours': '9:00 AM - 5:00 PM',
      'phone': '012-456-7890'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Safe Spaces'),
        backgroundColor: Colors.green,
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: EdgeInsets.all(16),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search safe spaces...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
                filled: true,
                fillColor: Colors.grey[50],
              ),
            ),
          ),
          // Safe Spaces List
          Expanded(
            child: ListView.builder(
              itemCount: _safeSpaces.length,
              itemBuilder: (context, index) {
                var space = _safeSpaces[index];
                return _buildSafeSpaceCard(space);
              },
            ),
          ),
        ],
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            heroTag: "add_safe_space",
            onPressed: _addSafeSpace,
            child: Icon(Icons.add_location_alt),
            backgroundColor: Colors.green,
          ),
          SizedBox(height: 16),
          FloatingActionButton(
            heroTag: "emergency",
            onPressed: () {
              Navigator.pushNamed(context, '/emergency');
            },
            backgroundColor: Colors.red,
            child: Icon(Icons.emergency),
          ),
        ],
      ),
    );
  }

  Widget _buildSafeSpaceCard(Map<String, dynamic> space) {
    IconData icon;
    Color color;
    
    switch (space['type']) {
      case 'community':
        icon = Icons.people;
        color = Colors.blue;
        break;
      case 'security':
        icon = Icons.security;
        color = Colors.green;
        break;
      case 'health':
        icon = Icons.medical_services;
        color = Colors.red;
        break;
      case 'shelter':
        icon = Icons.home;
        color = Colors.orange;
        break;
      case 'legal':
        icon = Icons.gavel;
        color = Colors.purple;
        break;
      default:
        icon = Icons.location_on;
        color = Colors.grey;
    }
    
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 3,
      child: ListTile(
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color),
        ),
        title: Text(space['name'], style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(space['description']),
            SizedBox(height: 4),
            Row(
              children: [
                Icon(Icons.access_time, size: 12, color: Colors.grey),
                SizedBox(width: 4),
                Text(space['hours'], style: TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
          ],
        ),
        trailing: Icon(Icons.chevron_right, color: Colors.grey),
        onTap: () {
          _showSafeSpaceDetails(space);
        },
      ),
    );
  }

  void _addSafeSpace() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => SafeSpaceReportSheet(),
    );
  }

  void _showSafeSpaceDetails(Map<String, dynamic> space) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(space['name']),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(space['description'], style: TextStyle(fontSize: 16)),
              SizedBox(height: 16),
              _buildDetailItem(Icons.location_on, 'Address', space['address']),
              _buildDetailItem(Icons.access_time, 'Hours', space['hours']),
              _buildDetailItem(Icons.phone, 'Phone', space['phone']),
              SizedBox(height: 16),
              Text(
                'Services Available:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              _buildServiceItem('24/7 Support'),
              _buildServiceItem('Professional Staff'),
              _buildServiceItem('Confidential Services'),
              _buildServiceItem('Emergency Assistance'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Close'),
          ),
          ElevatedButton(
            onPressed: () {
              _showCallDialog(space['phone'], space['name']);
              Navigator.pop(context);
            },
            child: Text('Call Now'),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailItem(IconData icon, String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: Colors.grey),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                SizedBox(height: 2),
                Text(value, style: TextStyle(fontSize: 14)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildServiceItem(String service) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Icon(Icons.check_circle, size: 16, color: Colors.green),
          SizedBox(width: 8),
          Text(service, style: TextStyle(fontSize: 14)),
        ],
      ),
    );
  }

  void _showCallDialog(String number, String name) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Call $name'),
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
                SnackBar(content: Text('Calling $name at $number... (Demo)')),
              );
            },
            child: Text('Call'),
          ),
        ],
      ),
    );
  }
}

class SafeSpaceReportSheet extends StatefulWidget {
  @override
  _SafeSpaceReportSheetState createState() => _SafeSpaceReportSheetState();
}

class _SafeSpaceReportSheetState extends State<SafeSpaceReportSheet> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _descController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  String _selectedType = 'community';
  bool _isSubmitting = false;

  final Map<String, String> _spaceTypes = {
    'community': 'Community Center',
    'security': 'Police/Security',
    'health': 'Healthcare',
    'shelter': 'Shelter',
    'legal': 'Legal Aid',
  };

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Report Safe Space',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 16),
          TextField(
            controller: _nameController,
            decoration: InputDecoration(
              labelText: 'Location Name',
              hintText: 'e.g., Community Center, Police Station',
              border: OutlineInputBorder(),
            ),
          ),
          SizedBox(height: 16),
          DropdownButtonFormField<String>(
            value: _selectedType,
            decoration: InputDecoration(
              labelText: 'Type of Safe Space',
              border: OutlineInputBorder(),
            ),
            items: _spaceTypes.entries.map((entry) {
              return DropdownMenuItem(
                value: entry.key,
                child: Text(entry.value),
              );
            }).toList(),
            onChanged: (value) {
              setState(() {
                _selectedType = value!;
              });
            },
          ),
          SizedBox(height: 16),
          TextField(
            controller: _addressController,
            decoration: InputDecoration(
              labelText: 'Address',
              hintText: 'Full address of the location',
              border: OutlineInputBorder(),
            ),
          ),
          SizedBox(height: 16),
          TextField(
            controller: _descController,
            maxLines: 3,
            decoration: InputDecoration(
              labelText: 'Description',
              hintText: 'Why is this a safe space? What services do they offer?',
              border: OutlineInputBorder(),
            ),
          ),
          SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text('Cancel'),
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
              SizedBox(width: 16),
              Expanded(
                child: ElevatedButton(
                  onPressed: _isSubmitting ? null : _submitSafeSpace,
                  child: _isSubmitting
                      ? SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text('Submit'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    padding: EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: MediaQuery.of(context).viewInsets.bottom),
        ],
      ),
    );
  }

  void _submitSafeSpace() async {
    final name = _nameController.text.trim();
    final description = _descController.text.trim();
    final address = _addressController.text.trim();

    if (name.isEmpty || description.isEmpty || address.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please fill all fields')),
      );
      return;
    }

    setState(() => _isSubmitting = true);

    // Simulate network delay
    Future.delayed(Duration(seconds: 2), () {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Safe space reported successfully! (Demo)')),
      );
      setState(() => _isSubmitting = false);
    });
  }
}