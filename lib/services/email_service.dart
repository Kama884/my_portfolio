//import 'dart:js_interop';
import 'dart:js' as js;

class EmailService {
  static void sendEmail({
    required String name,
    required String email,
    required String subject,
    required String message,
  }) {
    js.context.callMethod('emailjs.send', [
      'service_c64nryl',
      'template_20cuslf',
      {'name': name, 'email': email, 'title': subject, 'message': message},
    ]);
  }
}
