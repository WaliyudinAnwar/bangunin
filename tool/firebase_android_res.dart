// Mengubah google-services.json menjadi resource string Android, sama seperti yang dibuat
// plugin Gradle google-services, tanpa perlu memasang plugin itu.
// Pemakaian: dart run tool/firebase_android_res.dart google-services.json android/app/src/main/res/values/firebase.xml
import 'dart:convert';
import 'dart:io';

void main(List<String> args) {
  final j = jsonDecode(File(args[0]).readAsStringSync()) as Map<String, dynamic>;
  const pkg = 'id.bangunin.bangunin';
  final project = j['project_info'] as Map<String, dynamic>;
  final clients = (j['client'] as List).cast<Map<String, dynamic>>();
  final client = clients.firstWhere(
    (c) => ((c['client_info'] as Map)['android_client_info'] as Map)['package_name'] == pkg,
    orElse: () => throw StateError('google-services.json tidak berisi app Android $pkg'),
  );
  String esc(Object? v) => '$v'.replaceAll('&', '&amp;').replaceAll('<', '&lt;');
  final values = <String, Object?>{
    'google_app_id': (client['client_info'] as Map)['mobilesdk_app_id'],
    'gcm_defaultSenderId': project['project_number'],
    'google_api_key': ((client['api_key'] as List).first as Map)['current_key'],
    'google_crash_reporting_api_key': ((client['api_key'] as List).first as Map)['current_key'],
    'project_id': project['project_id'],
    if (project['storage_bucket'] != null) 'google_storage_bucket': project['storage_bucket'],
  };
  final b = StringBuffer('<?xml version="1.0" encoding="utf-8"?>\n<resources>\n');
  values.forEach((k, v) => b.writeln('    <string name="$k" translatable="false">${esc(v)}</string>'));
  b.writeln('</resources>');
  File(args[1]).writeAsStringSync(b.toString());
  stdout.writeln('Resource Firebase ditulis ke ${args[1]}');
}
