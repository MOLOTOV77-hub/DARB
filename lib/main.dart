import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

const brandGreen = Color(0xFF124B3B);
const softGreen = Color(0xFFEAF2ED);

void main() => runApp(const DarbRiderApp());

class DarbRiderApp extends StatelessWidget {
  const DarbRiderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'DARB | درب',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: brandGreen),
        scaffoldBackgroundColor: const Color(0xFFF7F9F7),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: brandGreen,
          centerTitle: false,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFFDCE5DE)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFFDCE5DE)),
          ),
        ),
      ),
      home: const RiderHomePage(),
    );
  }
}

class RiderHomePage extends StatefulWidget {
  const RiderHomePage({super.key});

  @override
  State<RiderHomePage> createState() => _RiderHomePageState();
}

class _RiderHomePageState extends State<RiderHomePage> {
  final fromController = TextEditingController(text: 'شبين الكوم');
  final toController = TextEditingController();
  final fareController = TextEditingController(text: '35');
  int tab = 0;
  bool requestCreated = false;

  @override
  void dispose() {
    fromController.dispose();
    toController.dispose();
    fareController.dispose();
    super.dispose();
  }

  void createRequest() {
    if (toController.text.trim().isEmpty || fareController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('اكتب الوجهة والسعر المقترح الأول')),
      );
      return;
    }
    setState(() => requestCreated = true);
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(Icons.check_circle, color: brandGreen, size: 48),
            const SizedBox(height: 12),
            const Text('طلبك جاهز في النسخة التجريبية',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text('من ${fromController.text} إلى ${toController.text}',
                textAlign: TextAlign.center),
            Text('السعر المقترح: ${fareController.text} جنيه',
                textAlign: TextAlign.center),
            const SizedBox(height: 14),
            const Text(
              'هذه محاكاة للواجهة فقط. لم يتم إرسال الطلب إلى سائق حقيقي.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.black54, fontSize: 12),
            ),
            const SizedBox(height: 18),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: brandGreen),
              onPressed: () => Navigator.pop(context),
              child: const Text('تمام'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('DARB | درب', style: TextStyle(fontWeight: FontWeight.w900)),
              Text('مشوارك أقرب', style: TextStyle(fontSize: 11, color: Colors.black54)),
            ],
          ),
          actions: [
            IconButton(
              tooltip: 'الإشعارات',
              onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('الإشعارات هتتربط في المرحلة القادمة')),
              ),
              icon: const Icon(Icons.notifications_none),
            ),
          ],
        ),
        body: tab == 0 ? _buildHome() : _buildPlaceholder(),
        bottomNavigationBar: NavigationBar(
          selectedIndex: tab,
          onDestinationSelected: (value) => setState(() => tab = value),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'الرئيسية'),
            NavigationDestination(icon: Icon(Icons.receipt_long_outlined), label: 'رحلاتي'),
            NavigationDestination(icon: Icon(Icons.person_outline), label: 'حسابي'),
          ],
        ),
      ),
    );
  }

  Widget _buildHome() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: brandGreen,
            borderRadius: BorderRadius.circular(22),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('أهلاً بيك في درب 👋',
                  style: TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.bold)),
              SizedBox(height: 6),
              Text('اطلب مشوارك وخلي السائقين يقترحوا السعر المناسب.',
                  style: TextStyle(color: Colors.white70, height: 1.5)),
            ],
          ),
        ),
        const SizedBox(height: 18),
        Container(
          height: 210,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0xFFDCE5DE)),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(19),
            child: FlutterMap(
              options: const MapOptions(
                initialCenter: LatLng(30.5503, 31.0106),
                initialZoom: 14.5,
              ),
              children: [
                TileLayer(
                  urlTemplate: 'https://openstreetmap.org{z}/{x}/{y}.png',
                  userAgentPackageName: 'com.darb.app',
                ),
                const MarkerLayer(
                  markers: [
                    Marker(
                      point: LatLng(30.5503, 31.0106),
                      width: 45,
                      height: 45,
                      child: Icon(
                        Icons.location_on,
                        color: brandGreen,
                        size: 40,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 18),
        const Text('حدد مشوارك', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        _field('هتركب منين؟', fromController, Icons.my_location),
        const SizedBox(height: 10),
        _field('رايح فين؟', toController, Icons.location_on_outlined),
        const SizedBox(height: 10),
        _field('السعر المقترح بالجنيه', fareController, Icons.payments_outlined,
            keyboardType: TextInputType.number),
        const SizedBox(height: 16),
        SizedBox(
          height: 52,
          child: FilledButton.icon(
            onPressed: createRequest,
            icon: const Icon(Icons.two_wheeler),
            label: const Text('اطلب موتوسيكل', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            style: FilledButton.styleFrom(
              backgroundColor: brandGreen,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            ),
          ),
        ),
        const SizedBox(height: 12),
        const Text('الدفع في النسخة الأولى: كاش عند انتهاء الرحلة.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.black54, fontSize: 12)),
      ],
    );
  }

  Widget _field(String label, TextEditingController controller, IconData icon,
      {TextInputType keyboardType = TextInputType.text}) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: brandGreen),
      ),
    );
  }

  Widget _buildPlaceholder() {
    final isTrips = tab == 1;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(isTrips ? Icons.receipt_long : Icons.person_outline,
                size: 54, color: brandGreen),
            const SizedBox(height: 12),
            Text(isTrips ? 'رحلاتي' : 'حسابي',
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            const Text('الشاشة دي هتتربط بقاعدة البيانات في المرحلة القادمة.',
                textAlign: TextAlign.center, style: TextStyle(color: Colors.black54)),
          ],
        ),
      ),
    );
  }
}
