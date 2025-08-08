import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Minimalist Card Selection',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Color(0xFFF5F5F5),
        fontFamily: 'SF Pro Display',
      ),
      home: HomePage(),
    );
  }
}

class CardItem {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;

  CardItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
  });
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  int? selectedIndex;
  late AnimationController _animationController;

  final List<CardItem> items = [
    CardItem(
      title: "Design",
      subtitle: "Create beautiful interfaces",
      icon: Icons.palette_outlined,
      color: Color(0xFF6366F1),
    ),
    CardItem(
      title: "Development",
      subtitle: "Build amazing applications",
      icon: Icons.code_outlined,
      color: Color(0xFF10B981),
    ),
    CardItem(
      title: "Marketing",
      subtitle: "Grow your business reach",
      icon: Icons.campaign_outlined,
      color: Color(0xFFF59E0B),
    ),
    CardItem(
      title: "Analytics",
      subtitle: "Track your performance",
      icon: Icons.analytics_outlined,
      color: Color(0xFFEF4444),
    ),
    CardItem(
      title: "Support",
      subtitle: "Help when you need it",
      icon: Icons.support_agent_outlined,
      color: Color(0xFF8B5CF6),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: Duration(milliseconds: 400),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _selectCard(int index) {
    setState(() {
      selectedIndex = index;
    });
    _animationController.forward();
  }

  void _resetSelection() {
    _animationController.reverse().then((_) {
      setState(() {
        selectedIndex = null;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20),
              Text(
                "Choose Your Focus",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1F2937),
                  letterSpacing: -0.5,
                ),
              ),
              SizedBox(height: 8),
              Text(
                "Select the area you'd like to explore",
                style: TextStyle(
                  fontSize: 16,
                  color: Color(0xFF6B7280),
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(height: 40),
              Expanded(
                child: Stack(
                  children: [
                    ListView.builder(
                      itemCount: items.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: EdgeInsets.only(bottom: 16),
                          child: AnimatedBuilder(
                            animation: _animationController,
                            builder: (context, child) {
                              bool isSelected = selectedIndex == index;
                              bool isOtherSelected = selectedIndex != null && !isSelected;
                              
                              double opacity = isOtherSelected 
                                  ? (1.0 - _animationController.value * 0.4)
                                  : 1.0;
                              
                              double scale = isSelected 
                                  ? (1.0 + _animationController.value * 0.05)
                                  : (isOtherSelected 
                                      ? (1.0 - _animationController.value * 0.02)
                                      : 1.0);

                              return AnimatedOpacity(
                                duration: Duration(milliseconds: 400),
                                opacity: opacity,
                                child: Transform.scale(
                                  scale: scale,
                                  child: GestureDetector(
                                    onTap: () {
                                      if (selectedIndex == index) {
                                        _resetSelection();
                                      } else {
                                        _selectCard(index);
                                      }
                                    },
                                    child: AnimatedContainer(
                                      duration: Duration(milliseconds: 400),
                                      curve: Curves.easeOutCubic,
                                      padding: EdgeInsets.all(24),
                                      decoration: BoxDecoration(
                                        color: isSelected 
                                            ? items[index].color.withOpacity(0.1)
                                            : Colors.white,
                                        borderRadius: BorderRadius.circular(20),
                                        border: Border.all(
                                          color: isSelected 
                                              ? items[index].color
                                              : Color(0xFFE5E7EB),
                                          width: isSelected ? 2 : 1,
                                        ),
                                        boxShadow: [
                                          BoxShadow(
                                            color: isSelected
                                                ? items[index].color.withOpacity(0.2)
                                                : Color(0xFF000000).withOpacity(0.04),
                                            offset: Offset(0, isSelected ? 8 : 2),
                                            blurRadius: isSelected ? 20 : 8,
                                            spreadRadius: 0,
                                          ),
                                        ],
                                      ),
                                      child: Row(
                                        children: [
                                          AnimatedContainer(
                                            duration: Duration(milliseconds: 400),
                                            padding: EdgeInsets.all(12),
                                            decoration: BoxDecoration(
                                              color: isSelected 
                                                  ? items[index].color
                                                  : items[index].color.withOpacity(0.1),
                                              borderRadius: BorderRadius.circular(12),
                                            ),
                                            child: Icon(
                                              items[index].icon,
                                              color: isSelected 
                                                  ? Colors.white
                                                  : items[index].color,
                                              size: 24,
                                            ),
                                          ),
                                          SizedBox(width: 16),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  items[index].title,
                                                  style: TextStyle(
                                                    fontSize: 18,
                                                    fontWeight: FontWeight.w600,
                                                    color: isSelected 
                                                        ? items[index].color
                                                        : Color(0xFF1F2937),
                                                  ),
                                                ),
                                                SizedBox(height: 4),
                                                Text(
                                                  items[index].subtitle,
                                                  style: TextStyle(
                                                    fontSize: 14,
                                                    color: Color(0xFF6B7280),
                                                    fontWeight: FontWeight.w400,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          AnimatedRotation(
                                            turns: isSelected ? 0.25 : 0.0,
                                            duration: Duration(milliseconds: 400),
                                            child: Icon(
                                              Icons.arrow_forward_ios,
                                              color: isSelected 
                                                  ? items[index].color
                                                  : Color(0xFFD1D5DB),
                                              size: 16,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        );
                      },
                    ),
                    if (selectedIndex != null)
                      Positioned(
                        bottom: 24,
                        right: 0,
                        child: AnimatedOpacity(
                          duration: Duration(milliseconds: 600),
                          opacity: _animationController.value,
                          child: GestureDetector(
                            onTap: _resetSelection,
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 12,
                              ),
                              decoration: BoxDecoration(
                                color: Color(0xFF374151),
                                borderRadius: BorderRadius.circular(25),
                                boxShadow: [
                                  BoxShadow(
                                    color: Color(0xFF000000).withOpacity(0.1),
                                    offset: Offset(0, 4),
                                    blurRadius: 12,
                                  ),
                                ],
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.refresh,
                                    color: Colors.white,
                                    size: 16,
                                  ),
                                  SizedBox(width: 8),
                                  Text(
                                    "Reset",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}