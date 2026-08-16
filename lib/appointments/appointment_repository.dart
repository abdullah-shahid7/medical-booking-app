import 'dart:convert';
import 'package:http/http.dart' as http;
import 'appointment_model.dart';

class AppointmentRepository {
  static const String _insertUrl =
      'https://devtechnical.com/NewApp/medical%20booking%20app/insertappointment.php';
  static const String _getUrl =
      'https://devtechnical.com/NewApp/medical%20booking%20app/getappointment.php';

  Future<int?> insertAppointment(AppointmentModel appointment) async {
    try {
      var res = await http.post(
        Uri.parse(_insertUrl),
        body: appointment.toRequestBody(),
      );

      if (res.statusCode != 200) return null;

      var result = jsonDecode(res.body);

      if (result is Map && result['id'] != null) {
        return int.tryParse(result['id'].toString());
      }

      if (result is Map &&
          (result['status'] == 'success' || result['success'] == true)) {
        return int.tryParse(result['insert_id']?.toString() ?? '');
      }

      return null;
    } catch (e) {
      return null;
    }
  }

  Future<AppointmentModel?> getAppointmentById(int id) async {
    try {
      var res = await http.post(
        Uri.parse(_getUrl),
        body: {'id': id.toString()},
      );

      if (res.statusCode != 200) return null;

      var result = jsonDecode(res.body);

      if (result is List) {
        var found = result.cast<Map?>().firstWhere(
          (d) => d != null && d['id'].toString() == id.toString(),
          orElse: () => null,
        );
        return found != null ? AppointmentModel.fromJson(found) : null;
      }

      if (result is Map && result['id'] != null) {
        return AppointmentModel.fromJson(result);
      }

      return null;
    } catch (e) {
      return null;
    }
  }
}
