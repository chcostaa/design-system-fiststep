import 'package:flutter/material.dart';
import 'package:designsystemsampleapp/DesignSystem/shared/colors.dart';
import 'package:designsystemsampleapp/DesignSystem/shared/styles.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false, // Remove o botão de voltar
        backgroundColor: Colors.white,
        elevation: 0,
        title: Row(
          children: [
            const Icon(Icons.person, color: normalSuccessSystemColor),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Olá! Carlos',
                  style: AppTextStyle.body.copyWith(fontWeight: FontWeight.bold),
                ),
                Text(
                  'carlos@gmail.com',
                  style: AppTextStyle.caption.copyWith(color: Colors.grey),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings, color: normalSuccessSystemColor),
            onPressed: () {
              // Ação de configurações
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // Cards de Entradas e Saídas
            Row(
              children: <Widget>[
                Expanded(
                  child: _buildSummaryCard(
                    title: 'Entradas',
                    value: 'R\$ 2.500,00',
                    color: normalSuccessSystemColor,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildSummaryCard(
                    title: 'Saídas',
                    value: 'R\$ 300,00',
                    color: normalErrorSystemColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            // Lista de Transações
            _buildTransactionItem(
              type: 'Entrada 1',
              date: '14/10/2025',
              value: 'R\$ 376,90',
              isIncome: true,
            ),
            const SizedBox(height: 16),
            _buildTransactionItem(
              type: 'Saída 1',
              date: '14/10/2025',
              value: 'R\$ 14,90',
              isIncome: false,
            ),
            // Adicionar mais itens conforme necessário
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCard({
    required String title,
    required String value,
    required Color color,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: AppTextStyle.caption.copyWith(color: Colors.grey),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: AppTextStyle.headline.copyWith(color: color),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTransactionItem({
    required String type,
    required String date,
    required String value,
    required bool isIncome,
  }) {
    final color = isIncome ? normalSuccessSystemColor : normalErrorSystemColor;
    final icon = isIncome ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down;

    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  type,
                  style: AppTextStyle.body.copyWith(fontWeight: FontWeight.bold),
                ),
                Text(
                  date,
                  style: AppTextStyle.caption.copyWith(color: Colors.grey),
                ),
              ],
            ),
            Row(
              children: [
                Text(
                  value,
                  style: AppTextStyle.body.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Icon(
                    icon,
                    color: color,
                    size: 20,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
