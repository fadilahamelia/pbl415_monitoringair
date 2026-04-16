import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';

class TurbidityDetailScreen extends StatelessWidget {
  const TurbidityDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundColor,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.primaryBlue),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Turbidity Sensor',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: AppColors.primaryBlue,
          ),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.symmetric(vertical: 10),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: AppColors.textSecondary.withOpacity(0.15),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: const [
                Icon(Icons.circle, color: AppColors.accentGreen, size: 10),
                SizedBox(width: 6),
                Text(
                  'LIVE',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.more_vert, color: AppColors.textSecondary),
            onPressed: () {},
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildCurrentValueCard(),
            const SizedBox(height: 14),
            _buildStatsGrid(),
            const SizedBox(height: 14),
            _buildHistoryCard(),
            const SizedBox(height: 14),
            _buildThresholdCard(),
            const SizedBox(height: 14),
            const Text(
              'Riwayat Terbaru',
              style: TextStyle(
                fontSize: 34 / 2,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1D252C),
              ),
            ),
            const SizedBox(height: 10),
            _buildRecentList(),
          ],
        ),
      ),
    );
  }

  Widget _buildCurrentValueCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFDDEAF4),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'NILAI SEKARANG',
                      style: TextStyle(
                        fontSize: 12,
                        letterSpacing: 2,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF4D5A68),
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      '2.4',
                      style: TextStyle(
                        fontSize: 62,
                        fontWeight: FontWeight.w800,
                        color: AppColors.primaryBlue,
                        height: 0.9,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'NTU',
                      style: TextStyle(
                        fontSize: 42 / 2,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF8896A6),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: BoxDecoration(
                  color: const Color(0xFFC8F0CF),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: const [
                    Icon(Icons.check_circle,
                        size: 16, color: Color(0xFF148B3E)),
                    SizedBox(width: 6),
                    Text(
                      'KUALITAS\nBAIK',
                      style: TextStyle(
                        fontSize: 15 / 2,
                        height: 1.2,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF148B3E),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Stack(
              children: [
                Container(height: 12, color: const Color(0xFFC8D3DD)),
                FractionallySizedBox(
                  widthFactor: 0.28,
                  child: Container(height: 12, color: const Color(0xFF1EA0DB)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                '0 NTU',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
              ),
              Text(
                'JERNIH',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  color: AppColors.primaryBlue,
                ),
              ),
              Text(
                '10 NTU',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatsGrid() {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.75,
      children: const [
        _MiniStatCard(title: 'MIN HARI INI', value: '1.8', unit: 'NTU'),
        _MiniStatCard(title: 'MAKS HARI INI', value: '4.2', unit: 'NTU'),
        _MiniStatCard(title: 'RATA-RATA', value: '2.6', unit: 'NTU'),
        _MiniStatCard(title: 'TOTAL DATA', value: '1,440'),
      ],
    );
  }

  Widget _buildHistoryCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                'Riwayat 7 Hari',
                style: TextStyle(
                  fontSize: 32 / 2,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1D252C),
                ),
              ),
              Icon(Icons.calendar_today_outlined, color: Color(0xFF7C8A97)),
            ],
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 140,
            child: CustomPaint(
              painter: _HistoryLinePainter(),
              size: const Size(double.infinity, 140),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text('SEN', style: _dayStyle),
              Text('SEL', style: _dayStyle),
              Text('RAB', style: _dayStyle),
              Text('KAM', style: _dayStyle),
              Text('JUM', style: _dayStyle),
              Text('SAB', style: _dayStyle),
              Text('MIN', style: _dayStyle),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildThresholdCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Batas Ambang',
            style: TextStyle(
              fontSize: 34 / 2,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1D252C),
            ),
          ),
          const SizedBox(height: 12),
          const _ThresholdItem(title: 'BATAS ATAS', value: '5.0 NTU'),
          const SizedBox(height: 10),
          const _ThresholdItem(title: 'BATAS BAWAH', value: '0.5 NTU'),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(Icons.notifications, color: AppColors.primaryBlue),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'Notifikasi aktif',
                  style: TextStyle(fontSize: 28 / 2, color: Color(0xFF1D252C)),
                ),
              ),
              Switch(
                value: true,
                onChanged: (_) {},
                activeColor: AppColors.white,
                activeTrackColor: const Color(0xFF25BA57),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRecentList() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: const [
          _RecentItem(time: '14:32:05', value: '2.4 NTU', badge: 'JERNIH'),
          _RecentItem(
            time: '14:29:05',
            value: '5.8 NTU',
            badge: 'KERUH',
            isAlert: true,
          ),
          _RecentItem(time: '14:26:05', value: '2.1 NTU', badge: 'JERNIH'),
          _RecentItem(time: '14:23:05', value: '2.5 NTU', badge: 'JERNIH'),
        ],
      ),
    );
  }
}

class _MiniStatCard extends StatelessWidget {
  const _MiniStatCard({
    required this.title,
    required this.value,
    this.unit,
  });

  final String title;
  final String value;
  final String? unit;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 11,
              letterSpacing: 0.3,
              color: Color(0xFF6C7885),
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Text(
                value,
                style: const TextStyle(
                  fontSize: 34 / 2,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF1D252C),
                ),
              ),
              if (unit != null) ...[
                const SizedBox(width: 4),
                Text(
                  unit!,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF6F8092),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _ThresholdItem extends StatelessWidget {
  const _ThresholdItem({required this.title, required this.value});

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFDDEAF4),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF6C7885),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF1D252C),
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.edit, color: AppColors.primaryBlue, size: 18),
        ],
      ),
    );
  }
}

class _RecentItem extends StatelessWidget {
  const _RecentItem({
    required this.time,
    required this.value,
    required this.badge,
    this.isAlert = false,
  });

  final String time;
  final String value;
  final String badge;
  final bool isAlert;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AppColors.gray.withOpacity(0.7)),
        ),
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                time,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1D252C),
                ),
              ),
              const SizedBox(height: 2),
              const Text(
                'Hari ini',
                style: TextStyle(fontSize: 12, color: Color(0xFF7C8A97)),
              ),
            ],
          ),
          const Spacer(),
          Text(
            value,
            style: TextStyle(
              fontSize: 31 / 2,
              fontWeight: FontWeight.w800,
              color: isAlert ? const Color(0xFFC92525) : AppColors.primaryBlue,
            ),
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color:
                  isAlert ? const Color(0xFFFFDADA) : const Color(0xFFC8F0CF),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              badge,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w800,
                color:
                    isAlert ? const Color(0xFFC92525) : const Color(0xFF148B3E),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HistoryLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final linePaint = Paint()
      ..color = const Color(0xFF1EA0DB)
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final fillPaint = Paint()
      ..color = const Color(0xFF1EA0DB).withOpacity(0.16)
      ..style = PaintingStyle.fill;

    final path = Path();
    path.moveTo(0, size.height * 0.78);
    path.cubicTo(
      size.width * 0.15,
      size.height * 0.48,
      size.width * 0.26,
      size.height * 0.92,
      size.width * 0.40,
      size.height * 0.70,
    );
    path.cubicTo(
      size.width * 0.56,
      size.height * 0.42,
      size.width * 0.64,
      size.height * 0.05,
      size.width * 0.80,
      size.height * 0.20,
    );
    path.cubicTo(
      size.width * 0.90,
      size.height * 0.28,
      size.width * 0.96,
      size.height * 0.52,
      size.width,
      size.height * 0.66,
    );

    final fillPath = Path.from(path)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(fillPath, fillPaint);
    canvas.drawPath(path, linePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

const TextStyle _dayStyle = TextStyle(
  fontSize: 11,
  color: Color(0xFF7C8A97),
  fontWeight: FontWeight.w700,
);
