import 'package:flutter/material.dart';

class ResourcesScreen extends StatelessWidget {
  final List<Map<String, dynamic>> _resources = [
    {
      'category': 'Understanding GBV',
      'items': [
        {
          'title': 'What is Gender-Based Violence?',
          'description': 'Learn about different forms of GBV and their impacts',
          'type': 'article',
          'icon': Icons.article,
          'color': Colors.blue,
          'content': '''
Gender-Based Violence (GBV) refers to harmful acts directed at an individual based on their gender. It is rooted in gender inequality, the abuse of power and harmful norms.

**Common Forms of GBV:**
• Physical violence
• Sexual violence
• Emotional/psychological violence
• Economic violence
• Digital violence

**Impact of GBV:**
• Physical injuries and health issues
• Psychological trauma
• Economic hardship
• Social isolation
• Intergenerational trauma
'''
        },
        {
          'title': 'Recognizing the Signs',
          'description': 'Identify warning signs of abusive relationships',
          'type': 'guide',
          'icon': Icons.warning,
          'color': Colors.orange,
          'content': '''
**Warning Signs of Abuse:**

**Emotional Abuse:**
• Constant criticism and put-downs
• Extreme jealousy and possessiveness
• Isolation from friends and family
• Controlling behavior
• Blaming you for their actions

**Physical Abuse:**
• Pushing, hitting, or slapping
• Threatening with weapons
• Destroying property
• Physical intimidation

**Digital Abuse:**
• Monitoring your devices
• Demanding passwords
• Cyberstalking
• Sharing intimate images without consent
'''
        },
        {
          'title': 'Cycles of Violence',
          'description': 'Understand the patterns of abusive behavior',
          'type': 'article',
          'icon': Icons.repeat, // Changed from Icons.cycle
          'color': Colors.red,
          'content': '''
The cycle of violence often follows this pattern:

1. **Tension Building** 
   - Stress builds
   - Poor communication
   - Victim feels need to placate abuser
   - Walking on eggshells

2. **Incident** 
   - Verbal, emotional, or physical abuse occurs
   - Explosive outburst
   - Threats and intimidation

3. **Reconciliation** 
   - Abuser apologizes
   - Makes excuses
   - Blames victim or external factors
   - Promises to change

4. **Calm** 
   - Incident is "forgotten"
   - No abuse occurs
   - Honeymoon period

This cycle typically repeats and escalates over time.
'''
        },
      ],
    },
    {
      'category': 'Getting Help',
      'items': [
        {
          'title': 'Safety Planning',
          'description': 'Create a safety plan for yourself or others',
          'type': 'guide',
          'icon': Icons.security,
          'color': Colors.green,
          'content': '''
**Safety Planning Steps:**

**At Home:**
1. Identify safe rooms with exits
2. Keep phone charged and accessible
3. Establish code words with trusted people
4. Pack an emergency bag with essentials

**In Public:**
1. Plan escape routes
2. Stay in well-lit areas
3. Share your location with trusted contacts
4. Have taxi money saved

**Digital Safety:**
1. Use private browsing
2. Clear browser history
3. Use safe devices for research
4. Create new email accounts if needed

**Emergency Bag Should Include:**
• Important documents
• Medications
• Cash and credit cards
• Change of clothes
• Phone charger
'''
        },
        {
          'title': 'Legal Rights & Protection',
          'description': 'Know your legal rights and available protection',
          'type': 'legal',
          'icon': Icons.gavel,
          'color': Colors.purple,
          'content': '''
**Your Legal Rights:**

• **Right to Safety**: Live free from violence and abuse
• **Right to Privacy**: Your personal information is protected
• **Right to Report**: File complaints with police
• **Right to Protection Orders**: Legal orders to keep abuser away
• **Right to Legal Aid**: Free or low-cost legal representation

**Available Legal Tools:**
• Protection Orders
• Restraining Orders
• Emergency Removal Orders
• Peace Bonds

**How to Get Help:**
1. Contact local police
2. Visit a courthouse
3. Contact legal aid services
4. Seek help from victim services
'''
        },
        {
          'title': 'Counseling Services',
          'description': 'Find professional counseling and support',
          'type': 'service',
          'icon': Icons.psychology,
          'color': Colors.teal,
          'content': '''
**Types of Support Available:**

**Immediate Support:**
• Crisis hotlines (24/7)
• Emergency shelters
• Hospital-based services
• Police victim services

**Long-term Support:**
• Individual counseling
• Group therapy
• Trauma-informed care
• Family counseling

**Specialized Services:**
• LGBTQ+ affirming services
• Culturally specific programs
• Services for children
• Legal advocacy

**All services are:**
• Confidential
• Free or low-cost
• Non-judgmental
• Survivor-centered
'''
        },
      ],
    },
    {
      'category': 'Supporting Others',
      'items': [
        {
          'title': 'How to Help a Friend',
          'description': 'Guidelines for supporting someone experiencing GBV',
          'type': 'guide',
          'icon': Icons.people,
          'color': Colors.pink,
          'content': '''
**How to Support Someone:**

✅ **DO:**
• Believe them without judgment
• Listen actively and patiently
• Validate their feelings and experiences
• Respect their decisions and timeline
• Offer practical help (shelter, transportation)
• Provide information about resources
• Maintain confidentiality
• Check in regularly

❌ **DON'T:**
• Blame or question their actions
• Pressure them to leave the relationship
• Share their story without permission
• Take control of the situation
• Confront the abuser
• Give ultimatums
• Judge their choices

**What to Say:**
• "I believe you"
• "This is not your fault"
• "How can I help?"
• "You don't deserve this"
• "I'm here for you"
'''
        },
        {
          'title': 'Bystander Intervention',
          'description': 'Safe ways to intervene when you witness GBV',
          'type': 'guide',
          'icon': Icons.visibility,
          'color': Colors.amber,
          'content': '''
**Safe Intervention Methods:**

1. **Distract** 
   - Create a diversion to de-escalate
   - Ask for directions or the time
   - "Accidentally" spill a drink
   - Start a conversation with either person

2. **Delegate** 
   - Get help from authorities
   - Ask security or staff for assistance
   - Mobilize others to help
   - Call emergency services

3. **Document** 
   - Record evidence safely (if appropriate)
   - Note details like descriptions, location, time
   - Only document if safe to do so

4. **Direct** 
   - Calmly address the situation if safe
   - Use non-confrontational language
   - "Are you okay?" 
   - "Can I help you?"

5. **Delay** 
   - Check on the person after the incident
   - Offer support and resources
   - "I saw what happened, are you okay?"

**Always prioritize safety - yours and others.**
'''
        },
        {
          'title': 'Community Resources',
          'description': 'Local organizations and support groups',
          'type': 'directory',
          'icon': Icons.location_city,
          'color': Colors.indigo,
          'content': '''
**National Helplines:**

• **GBV Command Centre**: 0800 428 428
• **Lifeline Counseling**: 0861 322 322
• **Childline**: 0800 055 555
• **SAPS Emergency**: 10111
• **Ambulance**: 10177

**Support Organizations:**

• **People Opposing Women Abuse (POWA)**
  - Counseling and legal aid
  - Shelter services
  - Community outreach

• **Tears Foundation**
  - Crisis intervention
  - Counseling services
  - Support groups

• **Sonke Gender Justice**
  - Men's programs
  - Community education
  - Policy advocacy

• **Commission for Gender Equality**
  - Legal support
  - Advocacy
  - Education

**All services are free and confidential.**
'''
        },
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Resources & Information'),
        backgroundColor: Colors.purple,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.purple.shade50, Colors.pink.shade50],
                ),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.library_books, size: 40, color: Colors.purple),
                  SizedBox(height: 10),
                  Text(
                    'Knowledge is Power',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Access educational resources, guides, and information to better understand and address gender-based violence',
                    style: TextStyle(height: 1.4),
                  ),
                ],
              ),
            ),
            SizedBox(height: 25),
            
            ..._resources.map((category) => _buildCategorySection(category, context)),
            
            // Additional Help Section
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.red.shade50,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.red.shade100),
              ),
              child: Column(
                children: [
                  Icon(Icons.emergency, color: Colors.red, size: 30),
                  SizedBox(height: 10),
                  Text(
                    'Need Immediate Help?',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'If you or someone you know is in immediate danger, please contact emergency services',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 12),
                  ),
                  SizedBox(height: 12),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      Navigator.pushNamed(context, '/emergency');
                    },
                    child: Text('Emergency Assistance'),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildCategorySection(Map<String, dynamic> category, BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          category['category'],
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 12),
        ...(category['items'] as List).map((item) => _buildResourceItem(item, context)).toList(),
        SizedBox(height: 25),
      ],
    );
  }

  Widget _buildResourceItem(Map<String, dynamic> item, BuildContext context) {
    return Card(
      margin: EdgeInsets.only(bottom: 12),
      elevation: 2,
      child: ListTile(
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: item['color'].withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(item['icon'], color: item['color']),
        ),
        title: Text(item['title'], style: TextStyle(fontWeight: FontWeight.w500)),
        subtitle: Text(item['description']),
        trailing: Container(
          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: _getTypeColor(item['type']).withOpacity(0.1),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(
            item['type'].toString().toUpperCase(),
            style: TextStyle(
              fontSize: 10,
              color: _getTypeColor(item['type']),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        onTap: () => _openResource(item, context),
      ),
    );
  }

  Color _getTypeColor(String type) {
    switch (type) {
      case 'article': return Colors.blue;
      case 'guide': return Colors.green;
      case 'legal': return Colors.purple;
      case 'service': return Colors.teal;
      case 'directory': return Colors.orange;
      default: return Colors.grey;
    }
  }

  void _openResource(Map<String, dynamic> resource, BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.85,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Column(
          children: [
            // Header
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: resource['color'].withOpacity(0.1),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: resource['color'].withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(resource['icon'], color: resource['color']),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          resource['title'],
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: resource['color'],
                          ),
                        ),
                        Text(
                          resource['description'],
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // Content
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(16),
                child: Text(
                  resource['content'] ?? 'Content coming soon...',
                  style: TextStyle(fontSize: 14, height: 1.6),
                ),
              ),
            ),
            // Footer buttons
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border(top: BorderSide(color: Colors.grey.shade200)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text('Close'),
                    ),
                  ),
                  SizedBox(width: 12),
                  if (resource['type'] == 'directory')
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: resource['color'],
                        ),
                        onPressed: () => _showCallDialog(context),
                        child: Text('Call Helpline'),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showCallDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Call Helpline'),
        content: Text('Would you like to call the GBV Helpline at 0800 428 428?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Calling GBV Helpline... (Demo)')),
              );
            },
            child: Text('Call'),
          ),
        ],
      ),
    );
  }
}