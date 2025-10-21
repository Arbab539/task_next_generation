import 'package:supabase_flutter/supabase_flutter.dart';

final supabase = Supabase.instance.client;

class PhoneAuth {
  // 1) Send OTP
  static Future<void> sendOtp(String phone) async {
    await supabase.auth.signInWithOtp(phone: phone);
  }

  // 2) Verify OTP
  static Future<void> verifyOtp(String phone, String code) async {
    final res = await supabase.auth.verifyOTP(
      phone: phone,
      token: code,
      type: OtpType.sms,
    );

    final session = res.session;
    if (session == null) {
      throw Exception("OTP verification failed");
    }
  }
}
