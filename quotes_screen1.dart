import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:http/http.dart' as http;
import 'package:permission_handler/permission_handler.dart';
import 'package:test_services/QuotesApp/Models/quote_model1.dart';

Future<void> requestNotificationPermission() async {
  if (await Permission.notification.isDenied) {
    await Permission.notification.request();
  }
}

Future<void> initializeService(String lang, String tag) async {
  final service = FlutterBackgroundService();

  await service.configure(
    androidConfiguration: AndroidConfiguration(
      onStart: onStart,
      autoStart: true,
      isForegroundMode: true,
      notificationChannelId: 'my_foreground',
      initialNotificationTitle: 'Quotes Service',
      initialNotificationContent: 'Fetching quotes...',
      foregroundServiceNotificationId: 888,
    ),
    iosConfiguration: IosConfiguration(),
  );

  service.startService();
  service.invoke("setParams", {"lang": lang, "tag": tag});
}

@pragma('vm:entry-point')
void onStart(ServiceInstance service) {
  String lang = "en";
  String tag = "motivation";
  List<Result> quotes = [];
  int currentIndex = 0;

  fetchQuotes(lang, tag).then((list) => quotes = list);

  service.on("setParams").listen((event) async {
    if (event != null) {
      lang = event["lang"] ?? lang;
      tag = event["tag"] ?? tag;
      quotes = await fetchQuotes(lang, tag);
      currentIndex = 0;
    }
  });

  if (service is AndroidServiceInstance) {
    service.setAsForegroundService();
    service.setForegroundNotificationInfo(
      title: "Welcome to Quotes App",
      content: "Best quotes every 2 hours",
    );
  }

  Timer.periodic(const Duration(hours: 2), (timer) async {
    if (quotes.isEmpty) return;

    final q = quotes[currentIndex];
    currentIndex = (currentIndex + 1) % quotes.length;

    if (service is AndroidServiceInstance) {
      service.setForegroundNotificationInfo(title: q.quote, content: q.author);
    }
  });

  service.on("stopService").listen((event) => service.stopSelf());
}

Future<List<Result>> fetchQuotes(String lang, String tag) async {
  try {
    final response = await http.get(
      Uri.parse(
        "http://api.paperquotes.com/apiv1/quotes/?format=json&limit=20&tags=$tag&lang=$lang",
      ),
    );
    if (response.statusCode == 200) {
      final data = QuotesModel1.fromJson(jsonDecode(response.body));
      return data.results;
    }
  } catch (e) {
    debugPrint("Error fetching quotes: $e");
  }
  return [];
}

class QuotesScreen1 extends StatefulWidget {
  final String language;
  final String tag;
  const QuotesScreen1({super.key, required this.language, required this.tag});

  @override
  State<QuotesScreen1> createState() => _QuotesScreen1State();
}

class _QuotesScreen1State extends State<QuotesScreen1> {
  Result? _current;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _fetchQuote();
    requestNotificationPermission();
    initializeService(widget.language, widget.tag);
  }

  List<Result> _quotes = [];
  int _currentIndex = 0;

  Future<void> _fetchQuote() async {
    setState(() => _loading = true);
    _quotes = await fetchQuotes(widget.language, widget.tag);
    if (_quotes.isNotEmpty) {
      _currentIndex = (_currentIndex + 1) % _quotes.length;
    }
    setState(() {
      _current = _quotes.isNotEmpty ? _quotes[_currentIndex] : null;
      _loading = false;
    });
  }

  Future<void> _stopService() async {
    final service = FlutterBackgroundService();
    service.invoke("stopService");
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Background service stopped")));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/bgimage.jpg"),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Positioned(
            top: 40,
            right: 16,
            child: IconButton(
              icon: const Icon(Icons.stop_circle, color: Colors.teal, size: 32),
              tooltip: "Stop Service",
              onPressed: _stopService,
            ),
          ),
          Center(
            child: _loading
                ? const CircularProgressIndicator(color: Colors.teal)
                : _current == null
                ? const Text("No quotes found")
                : Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        _current!.quote,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.teal,
                          fontWeight: FontWeight.w700,
                          fontSize: 20,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        "- ${_current!.author}",
                        style: const TextStyle(
                          color: Colors.teal,
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _fetchQuote,
        backgroundColor: Colors.teal,
        child: const Icon(Icons.refresh, color: Colors.tealAccent),
      ),
    );
  }
}
