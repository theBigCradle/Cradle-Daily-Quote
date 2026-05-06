import 'package:flutter/material.dart';
import 'dart:math';
import 'package:flutter/services.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cradle Quote',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Roboto',
      ),
      home: const QuoteScreen(),
    );
  }
}

class QuoteScreen extends StatefulWidget {
  const QuoteScreen({super.key});

  @override
  State<QuoteScreen> createState() => _QuoteScreenState();
}

class _QuoteScreenState extends State<QuoteScreen> {
  final List<Map<String, String>> quotes = [
    {
      "quote": "Don’t just build products, build data flywheels.",
      "author": "BigCradle"
    },
    {
      "quote": "Africa’s biggest advantage is untapped data.",
      "author": "BigCradle"
    },
    {
      "quote": "Consistency beats intensity.",
      "author": "Unknown"
    },
    {
      "quote": "Start small. Scale fast.",
      "author": "Startup Wisdom"
    },
    {
      "quote": "Execution is everything.",
      "author": "Operators"
    },
    {
      "quote": "Think like Google, build in Africa.",
      "author": "BigCradle"
    },
  ];

  String currentQuote = "";
  String currentAuthor = "";

  void generateQuote() {
    final random = Random();
    final selected = quotes[random.nextInt(quotes.length)];

    setState(() {
      currentQuote = selected["quote"]!;
      currentAuthor = selected["author"]!;
    });
  }

  @override
  void initState() {
    super.initState();
    generateQuote();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Cradle Quote",
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 40),

              // Quote Card
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E293B),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    Text(
                      '"$currentQuote"',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      "- $currentAuthor",
                      style: const TextStyle(
                        color: Colors.white54,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // COPY BUTTON (already placed correctly)
                    TextButton(
                      onPressed: () {
                        Clipboard.setData(
                          ClipboardData(text: currentQuote),
                        );
                      },
                      child: const Text(
                        "Copy Quote",
                        style: TextStyle(color: Colors.white70),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 50),

              // NEW QUOTE BUTTON
              ElevatedButton(
                onPressed: generateQuote,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 30, vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Text("New Quote"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}