import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Physics Ball Animation',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.black,
      ),
      home: PhysicsPlayground(),
    );
  }
}

class Ball {
  double x, y;
  double vx, vy;
  double radius;
  Color color;
  double mass;

  Ball({
    required this.x,
    required this.y,
    required this.vx,
    required this.vy,
    required this.radius,
    required this.color,
    required this.mass,
  });
}

class PhysicsPlayground extends StatefulWidget {
  const PhysicsPlayground({super.key});

  @override
  _PhysicsPlaygroundState createState() => _PhysicsPlaygroundState();
}

class _PhysicsPlaygroundState extends State<PhysicsPlayground>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  List<Ball> balls = [];
  double gravity = 0.5;
  double friction = 0.98;
  double bounce = 0.8;
  bool isGravityEnabled = true;
  Random random = Random();
  Size? screenSize;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: Duration(milliseconds: 16), // ~60 FPS
      vsync: this,
    )..repeat();

    _animationController.addListener(_updatePhysics);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (screenSize == null) {
      screenSize = MediaQuery.of(context).size;
      // Add initial balls after we have screen size
      _addRandomBall();
      _addRandomBall();
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _updatePhysics() {
    if (screenSize == null) return;
    
    setState(() {
      for (Ball ball in balls) {
        // Apply gravity
        if (isGravityEnabled) {
          ball.vy += gravity;
        }

        // Update position
        ball.x += ball.vx;
        ball.y += ball.vy;

        // Apply friction
        ball.vx *= friction;
        ball.vy *= friction;

        // Get screen bounds
        double maxX = screenSize!.width - ball.radius;
        double maxY = screenSize!.height - ball.radius;

        // Bounce off walls
        if (ball.x <= ball.radius || ball.x >= maxX) {
          ball.vx *= -bounce;
          ball.x = ball.x <= ball.radius ? ball.radius : maxX;
        }

        if (ball.y <= ball.radius || ball.y >= maxY) {
          ball.vy *= -bounce;
          ball.y = ball.y <= ball.radius ? ball.radius : maxY;
        }
      }
    });
  }

  void _addRandomBall() {
    if (screenSize == null) return; // Wait for screen to be available

    double radius = 15.0 + random.nextDouble() * 25.0;
    balls.add(Ball(
      x: radius + random.nextDouble() * (screenSize!.width - 2 * radius),
      y: radius + random.nextDouble() * (screenSize!.height / 2),
      vx: (random.nextDouble() - 0.5) * 10,
      vy: random.nextDouble() * 5,
      radius: radius,
      color: Color.fromRGBO(
        100 + random.nextInt(156),
        100 + random.nextInt(156),
        100 + random.nextInt(156),
        1.0,
      ),
      mass: radius / 20.0,
    ));
  }

  void _onTapUp(TapUpDetails details) {
    // Add a ball at tap location with upward velocity
    double radius = 20.0 + random.nextDouble() * 20.0;
    balls.add(Ball(
      x: details.localPosition.dx,
      y: details.localPosition.dy,
      vx: (random.nextDouble() - 0.5) * 15,
      vy: -5 - random.nextDouble() * 10,
      radius: radius,
      color: Color.fromRGBO(
        150 + random.nextInt(106),
        150 + random.nextInt(106),
        150 + random.nextInt(106),
        1.0,
      ),
      mass: radius / 20.0,
    ));
  }

  void _clearBalls() {
    setState(() {
      balls.clear();
    });
  }

  void _toggleGravity() {
    setState(() {
      isGravityEnabled = !isGravityEnabled;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        onTapUp: _onTapUp,
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.indigo.shade900,
                Colors.purple.shade900,
                Colors.black,
              ],
            ),
          ),
          child: CustomPaint(
            painter: BallPainter(balls),
            size: Size.infinite,
          ),
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: _addRandomBall,
            heroTag: "add",
            backgroundColor: Colors.blue,
            mini: true,
            child: Icon(Icons.add),
          ),
          SizedBox(height: 10),
          FloatingActionButton(
            onPressed: _toggleGravity,
            heroTag: "gravity",
            backgroundColor: isGravityEnabled ? Colors.red : Colors.grey,
            mini: true,
            child: Icon(isGravityEnabled ? Icons.arrow_downward : Icons.pause),
          ),
          SizedBox(height: 10),
          FloatingActionButton(
            onPressed: _clearBalls,
            heroTag: "clear",
            backgroundColor: Colors.orange,
            mini: true,
            child: Icon(Icons.clear),
          ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }
}

class BallPainter extends CustomPainter {
  final List<Ball> balls;

  BallPainter(this.balls);

  @override
  void paint(Canvas canvas, Size size) {
    for (Ball ball in balls) {
      // Draw shadow
      Paint shadowPaint = Paint()
        ..color = Colors.black.withOpacity(0.3)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, 3);
      
      canvas.drawCircle(
        Offset(ball.x + 2, ball.y + 2),
        ball.radius,
        shadowPaint,
      );

      // Draw ball with gradient
      Paint ballPaint = Paint()
        ..shader = RadialGradient(
          colors: [
            ball.color.withOpacity(0.8),
            ball.color,
            ball.color.withOpacity(0.6),
          ],
          stops: [0.0, 0.7, 1.0],
        ).createShader(Rect.fromCircle(
          center: Offset(ball.x, ball.y),
          radius: ball.radius,
        ));

      canvas.drawCircle(
        Offset(ball.x, ball.y),
        ball.radius,
        ballPaint,
      );

      // Draw highlight
      Paint highlightPaint = Paint()
        ..color = Colors.white.withOpacity(0.4);
      
      canvas.drawCircle(
        Offset(ball.x - ball.radius * 0.3, ball.y - ball.radius * 0.3),
        ball.radius * 0.3,
        highlightPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}