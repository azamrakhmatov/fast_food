import 'package:flutter_secure_storage/flutter_secure_storage.dart';

const ACCESS_TOKEN_KEY = "ACCESS_TOKEN";
const REFRESH_TOKEN_KEY = "REFRESH_TOKEN";

final emulatorIp = "10.0.2.2:3000"; // localhost android emulator uchun
final simulatorIp = '127.0.0.1:3000'; // localhost ios simulator uchun
// final ip = Platform.isAndroid ? emulatorIp : simulatorIp;
final ip = 'localhost:3000';

// Ekran o'lchamini olish
// final size = MediaQuery.of(context).size;

final storage = FlutterSecureStorage();
