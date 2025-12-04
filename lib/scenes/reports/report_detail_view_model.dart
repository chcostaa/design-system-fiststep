import 'package:flutter/material.dart';
import 'package:haras_manager/core/data/fake_api.dart';

class ReportDetailViewModel extends ChangeNotifier {
  final String reportId;

  bool isLoading = false;
  Map<String, String>? report;
  Map<String, String>? service;
  Map<String, dynamic>? animal;

  ReportDetailViewModel(this.reportId);

  final FakeApi _api = FakeApi();

  Future<void> load() async {
    isLoading = true;
    notifyListeners();
    report = await _api.fetchReportById(reportId);
    if (report != null && report!.isNotEmpty) {
      final sid = report!['serviceId'] ?? '';
      final aid = report!['animalId'] ?? '';
      service = await _api.fetchServiceById(sid);
      animal = await _api.fetchAnimalById(aid);
    }
    isLoading = false;
    notifyListeners();
  }
}
