import 'package:flutter/material.dart';
import 'package:ordem_servicos/core/theme/app_theme.dart';
import 'package:ordem_servicos/nf/presenter/widgets/client_widget.dart';
import 'package:provider/provider.dart';

import '../controllers/nf_controller.dart';
import '../widgets/item_widget.dart';

class NfPage extends StatefulWidget {
  const NfPage({Key? key}) : super(key: key);

  @override
  State<NfPage> createState() => _NfPageState();
}

class _NfPageState extends State<NfPage> {
  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<NfController>(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: _buildAppBar(controller),
      floatingActionButton: _buildFABs(controller),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.only(bottom: 100),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header gradiente com logo/título da seção cliente
              _buildSectionHeader(
                icon: Icons.person_outline_rounded,
                label: 'DADOS DO CLIENTE',
                color: AppColors.primary,
              ),
              ClientWidget(
                name: controller.name,
                contact: controller.contact,
                veiculo: controller.veiculo,
                placa: controller.placa,
                km: controller.km,
              ),
              const SizedBox(height: 8),
              _buildSectionHeader(
                icon: Icons.build_circle_outlined,
                label: 'ORDEM DE SERVIÇO',
                color: AppColors.accent,
              ),
              const SizedBox(height: 4),
              if (controller.itens.isEmpty) _buildEmptyState(),
              ListView.builder(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: controller.itens.length,
                itemBuilder: (ctx, index) {
                  final item = controller.itens[index];
                  return Column(
                    children: [
                      ItemWidget(
                        key: ValueKey(item.id),
                        onChanged: () => controller.notfyListners(),
                        total: 0,
                        qtd: item.qtd,
                        description: item.description,
                        price: item.price,
                        onDelete: () async {
                          await controller.delete(item.id);
                        },
                        itemNumber: index + 1,
                      ),
                    ],
                  );
                },
              ),
              if (controller.itens.isNotEmpty) _buildTotalCard(controller),
            ],
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(NfController controller) {
    return PreferredSize(
      preferredSize: const Size.fromHeight(64),
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.primaryDark, AppColors.primaryLight],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          boxShadow: [
            BoxShadow(
              color: Color(0x40000000),
              blurRadius: 10,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          actions: [
            IconButton(
              icon: const Icon(Icons.delete_sweep_rounded, color: Colors.white),
              tooltip: 'Limpar tudo',
              onPressed: () => _confirmClearAll(controller),
            ),
          ],
          title: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.car_repair, color: Colors.white, size: 22),
              ),
              const SizedBox(width: 10),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'AUTOS',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      fontSize: 18,
                      letterSpacing: 3,
                    ),
                  ),
                  Text(
                    'ORDEM DE SERVIÇO',
                    style: TextStyle(
                      color: Color(0xFFB0BEC5),
                      fontWeight: FontWeight.w400,
                      fontSize: 10,
                      letterSpacing: 2,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader({
    required IconData icon,
    required String label,
    required Color color,
  }) {
    return Container(
      margin: const EdgeInsets.fromLTRB(12, 16, 12, 8),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 28,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 10),
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 8),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w800,
              fontSize: 14,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Container(
              height: 1,
              color: color.withOpacity(0.2),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      padding: const EdgeInsets.symmetric(vertical: 32),
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.divider, width: 1.5),
      ),
      child: Column(
        children: [
          Icon(Icons.playlist_add, color: AppColors.primary.withOpacity(0.3), size: 48),
          const SizedBox(height: 10),
          Text(
            'Nenhum item adicionado',
            style: TextStyle(
              color: AppColors.textSecondary.withOpacity(0.7),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Toque no + para adicionar um serviço',
            style: TextStyle(
              color: AppColors.textSecondary.withOpacity(0.5),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTotalCard(NfController controller) {
    return Container(
      margin: const EdgeInsets.fromLTRB(12, 8, 12, 12),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primary, AppColors.primaryLight],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.35),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.receipt_long, color: Colors.white, size: 22),
              ),
              const SizedBox(width: 12),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'VALOR TOTAL',
                    style: TextStyle(
                      color: Color(0xFFB0BEC5),
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.2,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    'Todos os serviços',
                    style: TextStyle(
                      color: Colors.white54,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ],
          ),
          Text(
            controller.totalNF.isEmpty ? 'R\$ 0,00' : controller.totalNF,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              fontSize: 22,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _confirmClearAll(NfController controller) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(
          'Limpar tudo?',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: const Text(
          'Todos os dados do cliente e itens da ordem de serviço serão apagados.',
          style: TextStyle(color: AppColors.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Limpar'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await controller.clearAll();
    }
  }

  Widget _buildFABs(NfController controller) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        FloatingActionButton(
          heroTag: 'share',
          backgroundColor: AppColors.primaryLight,
          foregroundColor: Colors.white,
          elevation: 6,
          onPressed: () => controller.exportextPDF(),
          tooltip: 'Compartilhar PDF',
          child: const Icon(Icons.share_rounded),
        ),
        const SizedBox(height: 12),
        FloatingActionButton(
          heroTag: 'add',
          backgroundColor: AppColors.accent,
          foregroundColor: Colors.white,
          elevation: 8,
          onPressed: () => controller.addItem(),
          tooltip: 'Adicionar item',
          child: const Icon(Icons.add_rounded, size: 28),
        ),
      ],
    );
  }
}
