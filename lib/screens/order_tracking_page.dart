// lib/screens/order_tracking_page.dart
import 'package:flutter/material.dart';
import '../theme.dart';
import 'home_page.dart';

class OrderTrackingPage extends StatefulWidget {
  final String orderId;
  final Map<String, dynamic> orderData;

  const OrderTrackingPage({super.key, required this.orderId, required this.orderData});

  @override
  State<OrderTrackingPage> createState() => _OrderTrackingPageState();
}

class _OrderTrackingPageState extends State<OrderTrackingPage> with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  final List<OrderStatus> orderStatuses = [
    OrderStatus(id: 'confirmed', title: 'Commande confirmée', description: 'Votre commande a été reçue', icon: Icons.check_circle, color: AppColors.green),
    OrderStatus(id: 'preparing', title: 'En préparation', description: 'Le restaurant prépare votre commande', icon: Icons.restaurant_menu, color: AppColors.accent),
    OrderStatus(id: 'ready', title: 'Prête', description: 'Commande prête pour livraison', icon: Icons.done_all, color: AppColors.primary),
    OrderStatus(id: 'in_delivery', title: 'En livraison', description: 'Votre commande est en route', icon: Icons.delivery_dining, color: AppColors.secondary),
    OrderStatus(id: 'delivered', title: 'Livrée', description: 'Commande livrée avec succès', icon: Icons.home, color: AppColors.green),
  ];

  String currentStatus = 'preparing';
  DateTime? estimatedDeliveryTime;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
    _pulseController.repeat(reverse: true);

    estimatedDeliveryTime = DateTime.now().add(const Duration(minutes: 25));
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: AppColors.textDark),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Suivi de commande',
          style: AppStyles.titleMedium.copyWith(fontSize: 20),
        ),
        centerTitle: true,
      ),
      body: RefreshIndicator(
        onRefresh: _refreshOrderStatus,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _buildOrderHeader(),
              const SizedBox(height: 24),
              _buildEstimatedTime(),
              const SizedBox(height: 24),
              _buildStatusTimeline(),
              const SizedBox(height: 24),
              _buildOrderSummary(),
              const SizedBox(height: 24),
              _buildActionButtons(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOrderHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: AppColors.green.withOpacity(0.1),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Icon(Icons.receipt_long, color: AppColors.green, size: 30),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Commande #${widget.orderId.substring(widget.orderId.length - 6)}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Passée le ${_formatDate(DateTime.now())}',
                  style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEstimatedTime() {
    if (currentStatus == 'delivered') {
      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.green.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.green, width: 1),
        ),
        child: Row(
          children: [
            Icon(Icons.check_circle, color: AppColors.green, size: 24),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'Commande livrée avec succès !',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.green,
                ),
              ),
            ),
          ],
        ),
      );
    }

    return AnimatedBuilder(
      animation: _pulseAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: _pulseAnimation.value,
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.green.withOpacity(0.1),
                  AppColors.green.withOpacity(0.05),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.green, width: 2),
            ),
            child: Column(
              children: [
                Icon(Icons.access_time, color: AppColors.green, size: 32),
                const SizedBox(height: 8),
                Text(
                  'Temps de livraison estimé',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textDark,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  _getEstimatedTimeText(),
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppColors.green,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildStatusTimeline() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Statut de la commande',
            style: AppStyles.titleMedium.copyWith(fontSize: 18),
          ),
          const SizedBox(height: 20),
          ...orderStatuses.asMap().entries.map((entry) {
            int index = entry.key;
            OrderStatus status = entry.value;
            bool isCompleted = _isStatusCompleted(status.id);
            bool isCurrent = status.id == currentStatus;
            bool isLast = index == orderStatuses.length - 1;

            return _buildTimelineItem(
              status: status,
              isCompleted: isCompleted,
              isCurrent: isCurrent,
              isLast: isLast,
            );
          }).toList(),
        ],
      ),
    );
  }

  Widget _buildTimelineItem({
    required OrderStatus status,
    required bool isCompleted,
    required bool isCurrent,
    required bool isLast,
  }) {
    return Row(
      children: [
        Column(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: isCompleted || isCurrent ? status.color : Colors.grey[300],
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isCurrent ? status.color : Colors.transparent,
                  width: 3,
                ),
              ),
              child: Icon(
                isCompleted ? Icons.check : status.icon,
                color: isCompleted || isCurrent ? AppColors.white : Colors.grey[600],
                size: 20,
              ),
            ),
            if (!isLast)
              Container(
                width: 2,
                height: 40,
                color: isCompleted ? status.color : Colors.grey[300],
              ),
          ],
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Container(
            padding: const EdgeInsets.only(bottom: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  status.title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: isCompleted || isCurrent ? AppColors.textDark : Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  status.description,
                  style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                ),
                if (isCurrent && status.id != 'delivered')
                  Container(
                    margin: const EdgeInsets.only(top: 8),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: status.color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'En cours...',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: status.color,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildOrderSummary() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Résumé de la commande',
            style: AppStyles.titleMedium.copyWith(fontSize: 18),
          ),
          const SizedBox(height: 16),
          _buildSummaryRow('Articles', '${widget.orderData['items'].length} produits'),
          _buildSummaryRow('Adresse', widget.orderData['customer']['deliveryAddress']),
          _buildSummaryRow('Paiement', 'Paiement à la livraison'),
          _buildSummaryRow('Total', '${widget.orderData['totalAmount']} FCFA', isTotal: true),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: isTotal ? 16 : 14,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              color: Colors.grey[600],
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: isTotal ? 16 : 14,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.w600,
              color: isTotal ? AppColors.green : AppColors.textDark,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: 48,
          child: ElevatedButton.icon(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const HomePage()),
                (route) => false,
              );
            },
            icon: const Icon(Icons.home),
            label: const Text('Retour à l\'accueil'),
            style: AppStyles.primaryButtonStyle,
          ),
        ),
      ],
    );
  }

  bool _isStatusCompleted(String statusId) {
    int currentIndex = orderStatuses.indexWhere((s) => s.id == currentStatus);
    int statusIndex = orderStatuses.indexWhere((s) => s.id == statusId);
    return statusIndex < currentIndex;
  }

  String _getEstimatedTimeText() {
    if (estimatedDeliveryTime == null) return '--';

    final now = DateTime.now();
    final difference = estimatedDeliveryTime!.difference(now);

    if (difference.isNegative) {
      return 'Bientôt';
    }

    final minutes = difference.inMinutes;
    if (minutes < 60) {
      return '${minutes} min';
    } else {
      final hours = difference.inHours;
      final remainingMinutes = minutes % 60;
      return '${hours}h ${remainingMinutes}min';
    }
  }

  String _formatDate(DateTime date) {
    final months = ['Jan', 'Fév', 'Mar', 'Avr', 'Mai', 'Jun', 'Jul', 'Aoû', 'Sep', 'Oct', 'Nov', 'Déc'];
    return '${date.day} ${months[date.month - 1]} ${date.year} à ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  }

  Future<void> _refreshOrderStatus() async {
    await Future.delayed(const Duration(seconds: 1));

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Statut mis à jour'),
          backgroundColor: AppColors.green,
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }
}

class OrderStatus {
  final String id;
  final String title;
  final String description;
  final IconData icon;
  final Color color;

  OrderStatus({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
  });
}