import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:solar_icons/solar_icons.dart';

class LedgerListScreen extends StatelessWidget {
  const LedgerListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F9),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 15),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.04),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: const Icon(Icons.arrow_back,
                          color: Color(0xFF0A2B5E), size: 22),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Text(
                    "All Transactions",
                    style: GoogleFonts.inter(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: const Color(0xFF0A2B5E),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(32),
                    topRight: Radius.circular(32),
                  ),
                ),
                child: ListView(
                  children: [
                    const SizedBox(height: 24),
                    _buildDateHeader("Today"),
                    _transactionTile(
                      icon: SolarIconsBold.devices,
                      title: "Apple Store",
                      category: "Technology",
                      amount: "-\$1,299.00",
                      isNegative: true,
                    ),
                    _transactionTile(
                      icon: SolarIconsBold.cup,
                      title: "The Gilded Fork",
                      category: "Dining",
                      amount: "-\$142.50",
                      isNegative: true,
                    ),
                    const SizedBox(height: 16),
                    _buildDateHeader("Yesterday"),
                    _transactionTile(
                      icon: SolarIconsBold.banknote,
                      title: "Dividend Payout",
                      category: "Investment",
                      amount: "+\$450.00",
                      isNegative: false,
                    ),
                    _transactionTile(
                      icon: SolarIconsBold.bus,
                      title: "Uber Ride",
                      category: "Transport",
                      amount: "-\$24.50",
                      isNegative: true,
                    ),
                    const SizedBox(height: 16),
                    _buildDateHeader("September 12th"),
                    _transactionTile(
                      icon: SolarIconsBold.shop,
                      title: "Whole Foods",
                      category: "Groceries",
                      amount: "-\$184.20",
                      isNegative: true,
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDateHeader(String date) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Text(
        date.toUpperCase(),
        style: GoogleFonts.inter(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: const Color(0xFF94A3B8),
          letterSpacing: 1.0,
        ),
      ),
    );
  }

  Widget _transactionTile({
    required IconData icon,
    required String title,
    required String category,
    required String amount,
    required bool isNegative,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFF1F5F9)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.02),
                  blurRadius: 4,
                ),
              ],
            ),
            child: Icon(icon, color: const Color(0xFF0A2B5E), size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.inter(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1E293B),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  category,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF94A3B8),
                  ),
                ),
              ],
            ),
          ),
          Text(
            amount,
            style: GoogleFonts.inter(
              fontSize: 15,
              fontWeight: FontWeight.w800,
              color: isNegative
                  ? const Color(0xFFE11D48)
                  : const Color(0xFF059669),
            ),
          ),
        ],
      ),
    );
  }
}
