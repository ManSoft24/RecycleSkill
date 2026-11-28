import 'package:flutter/material.dart';

class KonfirmasiStickyBottomBar extends StatelessWidget {
  final bool isAgreed;
  final VoidCallback onToggleAgreed;
  final VoidCallback onSubmit;
  final VoidCallback onEditWaste;

  const KonfirmasiStickyBottomBar({
    super.key,
    required this.isAgreed,
    required this.onToggleAgreed,
    required this.onSubmit,
    required this.onEditWaste,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              InkWell(
                borderRadius: BorderRadius.circular(10),
                onTap: onToggleAgreed,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF6F8FC),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: const Color(0xFFE2E8F0)),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 20,
                        height: 20,
                        margin: const EdgeInsets.only(top: 1),
                        decoration: BoxDecoration(
                          color: isAgreed ? const Color(0xFF006948) : Colors.white,
                          borderRadius: BorderRadius.circular(5),
                          border: Border.all(
                            color: isAgreed
                                ? const Color(0xFF006948)
                                : const Color(0xFF94A3B8),
                            width: 1.5,
                          ),
                        ),
                        child: isAgreed
                            ? const Icon(
                                Icons.check_rounded,
                                size: 14,
                                color: Colors.white,
                              )
                            : null,
                      ),
                      const SizedBox(width: 10),
                      const Expanded(
                        child: Text(
                          'Saya menyetujui syarat & ketentuan penukaran sampah bernilai ekonomi RecycleSkill.',
                          style: TextStyle(
                            fontFamily: 'Jakarta',
                            fontSize: 11.5,
                            color: Color(0xFF334155),
                            height: 1.35,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: onSubmit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isAgreed
                        ? const Color(0xFF006948)
                        : const Color(0xFF94A3B8),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Flexible(
                        child: Text(
                          'Pesan Penukaran Sekarang',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontFamily: 'Jakarta',
                            fontSize: 14.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      SizedBox(width: 8),
                      Icon(Icons.rocket_launch_rounded, size: 18),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 6),
              SizedBox(
                width: double.infinity,
                height: 40,
                child: TextButton.icon(
                  onPressed: onEditWaste,
                  icon: const Icon(
                    Icons.edit_outlined,
                    size: 16,
                    color: Color(0xFF3D4A42),
                  ),
                  label: const Text(
                    'Ubah Data Sampah',
                    style: TextStyle(
                      fontFamily: 'Jakarta',
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF3D4A42),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
