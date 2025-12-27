import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';

void main() {
  runApp(const GPSAddressApp());
}

class GPSAddressApp extends StatelessWidget {
  const GPSAddressApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),
      home: const LocationScreen(),
    );
  }
}

class LocationScreen extends StatefulWidget {
  const LocationScreen({super.key});

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  String _address = "اضغط على الزر لمعرفة موقعك";
  String _coordinates = "";
  bool _isLoading = false;

  // دالة التحقق من الصلاحيات وجلب الموقع
  Future<void> _handleLocationPermission() async {
    setState(() => _isLoading = true);

    try {
      // 1. هل خدمة الـ GPS مفعلة؟
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        setState(() => _address = "خدمة الموقع معطلة، يرجى تفعيل الـ GPS");
        return;
      }

      // 2. هل نملك صلاحية الوصول؟
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          setState(() => _address = "تم رفض صلاحية الوصول للموقع");
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        setState(() => _address = "الصلاحيات مرفوضة نهائياً من إعدادات الهاتف");
        return;
      }

      // 3. جلب الإحداثيات
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      setState(() {
        _coordinates =
            "خط عرض: ${position.latitude.toStringAsFixed(4)} | خط طول: ${position.longitude.toStringAsFixed(4)}";
      });

      // 4. تحويل الإحداثيات لعنوان (اسم المكان)
      await _getAddressFromLatLng(position);
    } catch (e) {
      setState(() => _address = "حدث خطأ غير متوقع: $e");
    } finally {
      setState(() => _isLoading = false);
    }
  }

  // دالة تحويل الإحداثيات إلى اسم مكان
  Future<void> _getAddressFromLatLng(Position position) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      Placemark place = placemarks[0]; // الحصول على أقرب نتيجة

      setState(() {
        _address = "${place.street}, ${place.locality}, ${place.country}";
      });
    } catch (e) {
      setState(() => _address = "تعذر جلب اسم المكان (تحقق من الإنترنت)");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("تتبع الموقع والعنوان"),
        centerTitle: true,
        elevation: 2,
      ),
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.location_on_rounded,
              size: 100,
              color: Colors.redAccent,
            ),
            const SizedBox(height: 30),

            if (_isLoading)
              const CircularProgressIndicator()
            else ...[
              Text(
                _address,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                _coordinates,
                style: const TextStyle(color: Colors.grey, fontSize: 14),
              ),
            ],

            const SizedBox(height: 50),

            ElevatedButton.icon(
              onPressed: _isLoading ? null : _handleLocationPermission,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 15,
                ),
                backgroundColor: Colors.blueAccent,
                foregroundColor: Colors.white,
              ),
              icon: const Icon(Icons.my_location),
              label: const Text(
                "تحديد مكاني الآن",
                style: TextStyle(fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
