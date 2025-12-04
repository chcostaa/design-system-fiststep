import 'dart:async';

class FakeApi {
  static final List<Map<String, String>> _reports = [
    {'id': 'r1', 'title': 'Relatório mensal', 'date': '01/11/2025', 'serviceId': '1', 'animalId': 'a1'},
    {'id': 'r2', 'title': 'Relatório de serviços', 'date': '15/11/2025', 'serviceId': '2', 'animalId': 'a2'},
    {'id': 'r3', 'title': 'Relatório financeiro', 'date': '28/11/2025', 'serviceId': '3', 'animalId': 'a3'},
    {'id': 'r4', 'title': 'Check-up', 'date': '02/12/2025', 'serviceId': '3', 'animalId': 'a1'},
  ];
  Future<Map<String, int>> fetchHomeSummary() async {
    final animals = await fetchAnimals();
    final services = await fetchServices();
    final reports = await fetchReports();
    return {
      'animals': animals.length,
      'services': services.length,
      'reports': reports.length,
    };
  }

  Future<List<Map<String, dynamic>>> fetchAnimals() async {
    await Future.delayed(const Duration(milliseconds: 900));
    return [
      {
        'id': 'a1',
        'name': 'Thunder',
        'reports': 4,
        'image': 'https://blog4.mfrural.com.br/wp-content/uploads/2020/10/cavalo-quarto-de-milha-2-1024x620.jpg.webp',
      },
      {
        'id': 'a2',
        'name': 'Bella',
        'reports': 2,
        'image': 'https://animalbusiness.com.br/wp-content/uploads/2023/12/lindo-cavalo-castanho-close-up-do-focinho-aparencia-bonita-juba-plano-de-fundo-do-campo-de-atletismo-curral-arvores-cavalos-sao-animais-maravilhosos-scaled.jpg',
      },
      {
        'id': 'a3',
        'name': 'Apollo',
        'reports': 3,
        'image': 'https://s2-globorural.glbimg.com/Rlg2WWmtr4SRKeAeyfHNGhhck0A=/0x0:2048x1365/888x0/smart/filters:strip_icc()/i.s3.glbimg.com/v1/AUTH_afe5c125c3bb42f0b5ae633b58923923/internal_photos/bs/2022/O/u/ScjrXaRWWJoe0vrYCKsA/50723292993-09523e81cb-k.jpg',
      },
    ];
  }

  Future<List<Map<String, String>>> fetchServices() async {
    await Future.delayed(const Duration(milliseconds: 900));
    return [
      {
        'id': '1',
        'title': 'Ferrageamento',
        'image': 'https://cptstatic.s3.amazonaws.com/imagens/enviadas/materias/materia29127/ferrageamento-cdc.jpg',
      },
      {
        'id': '2',
        'title': 'Alimentação',
        'image': 'https://www.cavaloatleta.com.br/wp-content/uploads/2017/06/feno.jpg',
      },
      {
        'id': '3',
        'title': 'Veterinário',
        'image': 'https://farmaciaselariadias.com.br/wp-content/uploads/2024/09/foto-1.png',
      },
    ];
  }

  Future<List<Map<String, String>>> fetchReports() async {
    await Future.delayed(const Duration(milliseconds: 900));
    return List<Map<String, String>>.from(_reports);
  }

  Future<Map<String, String>?> fetchServiceById(String id) async {
    final services = await fetchServices();
    return services.firstWhere((s) => s['id'] == id, orElse: () => {});
  }

  Future<Map<String, dynamic>?> fetchAnimalById(String id) async {
    final animals = await fetchAnimals();
    return animals.firstWhere((a) => a['id'] == id, orElse: () => {});
  }

  Future<List<Map<String, String>>> fetchReportsByService(String serviceId) async {
    final reports = await fetchReports();
    return reports.where((r) => r['serviceId'] == serviceId).toList();
  }

  Future<List<Map<String, String>>> fetchReportsByAnimal(String animalId) async {
    final reports = await fetchReports();
    return reports.where((r) => r['animalId'] == animalId).toList();
  }

  Future<Map<String, String>?> fetchReportById(String id) async {
    final reports = await fetchReports();
    return reports.firstWhere((r) => r['id'] == id, orElse: () => {});
  }

  Future<void> addReportsForAnimals({
    required String serviceId,
    required List<String> animalIds,
    required DateTime date,
    String? title,
  }) async {
    final d = '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
    for (var i = 0; i < animalIds.length; i++) {
      final id = 'r${DateTime.now().millisecondsSinceEpoch}$i';
      _reports.add({
        'id': id,
        'title': title ?? 'Relatório',
        'date': d,
        'serviceId': serviceId,
        'animalId': animalIds[i],
      });
    }
    await Future.delayed(const Duration(milliseconds: 300));
  }
}
