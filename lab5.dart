import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Widget Practice',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const WidgetPracticeScreen(),
    );
  }
}

class WidgetPracticeScreen extends StatefulWidget {
  const WidgetPracticeScreen({super.key});

  @override
  State<WidgetPracticeScreen> createState() => _WidgetPracticeScreenState();
}

class _WidgetPracticeScreenState extends State<WidgetPracticeScreen> {
  final TextEditingController _textController = TextEditingController();
  int _currentSection = 0;
  
  final List<String> sections = [
    "Container",
    "Column & Row",
    "TextField",
    "Advanced Layout",
    "Challenges"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Widget Practice'),
      ),
      body: Column(
        children: [
          SizedBox(
            height: 60,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: sections.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: FilterChip(
                    label: Text(sections[index]),
                    selected: _currentSection == index,
                    onSelected: (selected) {
                      setState(() {
                        _currentSection = index;
                      });
                    },
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: _buildSectionContent(_currentSection),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionContent(int sectionIndex) {
    switch (sectionIndex) {
      case 0:
        return _buildContainerSection();
      case 1:
        return _buildColumnRowSection();
      case 2:
        return _buildTextFieldSection();
      case 3:
        return _buildAdvancedLayoutSection();
      case 4:
        return _buildChallengesSection();
      default:
        return const Center(child: Text('Select a section'));
    }
  }

  // Section 1: Container Widget
  Widget _buildContainerSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          '1. Container with redAccent color and height 150',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(16.0),
          color: Colors.redAccent,
          height: 150,
          width: 100,
          child: const Text('Hello!'),
        ),
        const SizedBox(height: 16),
        
        const Text(
          '2. Container with Icon instead of Text',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(16.0),
          color: Colors.blue,
          height: 100,
          width: 100,
          child: const Icon(Icons.home),
        ),
        const SizedBox(height: 16),
        
        const Text(
          '3. Container with rounded corners using BoxDecoration',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(16.0),
          height: 100,
          width: 100,
          decoration: BoxDecoration(
            color: Colors.blue,
            borderRadius: BorderRadius.circular(16.0),
          ),
          child: const Text('Hello!'),
        ),
        const SizedBox(height: 16),
        
        const Text(
          '4. Container with margin (compare with padding)',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(16.0),
          margin: const EdgeInsets.all(20.0),
          color: Colors.blue,
          height: 100,
          width: 100,
          child: const Text('Hello!'),
        ),
      ],
    );
  }

  // Section 2: Column & Row Widgets
  Widget _buildColumnRowSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          '1. Column with 5 children (2 added)',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Column(
          children: const [
            Icon(Icons.star, size: 50),
            Icon(Icons.star, size: 50),
            Icon(Icons.star, size: 50),
            Icon(Icons.star, size: 50),
            Icon(Icons.star, size: 50),
          ],
        ),
        const SizedBox(height: 16),
        
        const Text(
          '2. Changed to Row',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Row(
          children: const [
            Icon(Icons.star, size: 50),
            Icon(Icons.star, size: 50),
            Icon(Icons.star, size: 50),
          ],
        ),
        const SizedBox(height: 16),
        
        const Text(
          '3. Row with spaceEvenly alignment',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: const [
            Icon(Icons.star, size: 50),
            Icon(Icons.star, size: 50),
            Icon(Icons.star, size: 50),
          ],
        ),
        const SizedBox(height: 16),
        
        const Text(
          '4. Column with crossAxisAlignment.start',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Icon(Icons.star, size: 50),
            Icon(Icons.star, size: 50),
            Icon(Icons.star, size: 50),
          ],
        ),
      ],
    );
  }

  // Section 3: TextField Widget
  Widget _buildTextFieldSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          '1. TextField with password label',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        const TextField(
          decoration: InputDecoration(
            border: OutlineInputBorder(),
            labelText: 'Enter your password',
          ),
        ),
        const SizedBox(height: 16),
        
        const Text(
          '2. TextField with obscureText for passwords',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        const TextField(
          obscureText: true,
          decoration: InputDecoration(
            border: OutlineInputBorder(),
            labelText: 'Enter your password',
          ),
        ),
        const SizedBox(height: 16),
        
        const Text(
          '3. TextField with icon',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        const TextField(
          decoration: InputDecoration(
            border: OutlineInputBorder(),
            labelText: 'Enter your name',
            icon: Icon(Icons.person),
          ),
        ),
        const SizedBox(height: 16),
        
        const Text(
          '4. TextField with TextEditingController',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _textController,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            labelText: 'Type something',
          ),
        ),
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: () {
            showDialog(
              context: context,
              builder: (context) => AlertDialog(
                title: const Text('Input Value'),
                content: Text('You typed: ${_textController.text}'),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('OK'),
                  ),
                ],
              ),
            );
          },
          child: const Text('Show Input'),
        ),
      ],
    );
  }

  // Section 4: Advanced Layout
  Widget _buildAdvancedLayoutSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          '1. Both containers wrapped in Expanded',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: Container(height: 100, color: Colors.red),
            ),
            Expanded(
              child: Container(height: 100, color: Colors.green),
            ),
          ],
        ),
        const SizedBox(height: 16),
        
        const Text(
          '2. Using flex property (1:2 ratio)',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              flex: 1,
              child: Container(height: 100, color: Colors.red),
            ),
            Expanded(
              flex: 2,
              child: Container(height: 100, color: Colors.green),
            ),
          ],
        ),
        const SizedBox(height: 16),
        
        const Text(
          '3. Column with Expanded widgets',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 200,
          child: Column(
            children: [
              Expanded(
                child: Container(color: Colors.red),
              ),
              Expanded(
                child: Container(color: Colors.green),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        
        const Text(
          '4. Row with Spacer between containers',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Container(width: 50, height: 50, color: Colors.red),
            const Spacer(),
            Container(width: 50, height: 50, color: Colors.green),
          ],
        ),
      ],
    );
  }

  // Section 5: Widget Tree Challenges
  Widget _buildChallengesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Challenge 1: User Profile Card',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        const SizedBox(height: 16),
        _buildUserProfileCard(),
        const SizedBox(height: 32),
        
        const Text(
          'Challenge 2: Product List Item',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        const SizedBox(height: 16),
        _buildProductListItem(),
      ],
    );
  }

  Widget _buildUserProfileCard() {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 24,
                child: Text('A'),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'User Name',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    Text('@username', style: TextStyle(color: Colors.grey)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Text(
            'A short bio about the user goes here...',
            style: TextStyle(fontSize: 14),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              ElevatedButton(
                onPressed: () {},
                child: const Text('Follow'),
              ),
              ElevatedButton(
                onPressed: () {},
                child: const Text('Message'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProductListItem() {
    return Container(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          SizedBox(
            width: 100,
            height: 100,
            child: Image.network(
              'https://via.placeholder.com/100',
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Product Title',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 8),
                const Text(
                  'A brief description of the item...',
                  style: TextStyle(fontSize: 14),
                ),
                const SizedBox(height: 8),
                Text(
                  '\$99.99',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.green[700],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}