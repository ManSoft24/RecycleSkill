import 'package:flutter/material.dart';

class PickupScheduleSummaryCard extends StatelessWidget {
  final String pointName;
  final String address;
  final String dateText;
  final String timeRange;
  final String officerName;
  final String officerRole;

  const PickupScheduleSummaryCard({
    super.key,
    required this.pointName,
    required this.address,
    required this.dateText,
    required this.timeRange,
    this.officerName = 'Ahmad Fauzi',
    this.officerRole = 'Petugas Verifikasi Balai Desa Gondosari',
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.location_on_outlined,
                color: Color(0xFF006948),
                size: 18,
              ),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'Lokasi & Jadwal Penyerahan',
                  style: TextStyle(
                    fontFamily: 'Jakarta',
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF131B2E),
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF85F8C4),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  'Siaga',
                  style: TextStyle(
                    fontFamily: 'Jakarta',
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF003824),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFF6F8FC),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  pointName,
                  style: const TextStyle(
                    fontFamily: 'Jakarta',
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF131B2E),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  address,
                  style: const TextStyle(
                    fontFamily: 'Jakarta',
                    fontSize: 12,
                    color: Color(0xFF5A6577),
                    height: 1.4,
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  child: Divider(height: 1, color: Color(0xFFE2E8F0)),
                ),
                Row(
                  children: [
                    Container(
                      width: 34,
                      height: 34,
                      decoration: BoxDecoration(
                        color: const Color(0xFFDFF7EC),
                        borderRadius: BorderRadius.circular(9),
                      ),
                      child: const Icon(
                        Icons.calendar_today_rounded,
                        size: 17,
                        color: Color(0xFF006948),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            dateText,
                            style: const TextStyle(
                              fontFamily: 'Jakarta',
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF131B2E),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Pukul $timeRange',
                            style: const TextStyle(
                              fontFamily: 'Jakarta',
                              fontSize: 12,
                              color: Color(0xFF5A6577),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Container(
                      width: 34,
                      height: 34,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE2E8F0),
                        borderRadius: BorderRadius.circular(9),
                      ),
                      child: const Icon(
                        Icons.badge_outlined,
                        size: 18,
                        color: Color(0xFF334155),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            officerName,
                            style: const TextStyle(
                              fontFamily: 'Jakarta',
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF131B2E),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            officerRole,
                            style: const TextStyle(
                              fontFamily: 'Jakarta',
                              fontSize: 11.5,
                              color: Color(0xFF5A6577),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
