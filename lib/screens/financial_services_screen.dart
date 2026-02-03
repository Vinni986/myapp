
import 'package:flutter/material.dart';
import 'package:myapp/services/translation_service.dart';
import 'package:provider/provider.dart';

class FinancialServicesScreen extends StatelessWidget {
  const FinancialServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tr = Provider.of<TranslationService>(context, listen: false);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E40AF), // Blue
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          tr.translate('financialSupport_title'),
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              color: const Color(0xFF1E40AF), // Blue
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tr.translate('financialSupport_preApproved_title'),
                    style: const TextStyle(
                        color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    tr.translate('financialSupport_preApproved_subtitle'),
                    style: TextStyle(color: Colors.white.withOpacity(0.8)),
                  ),
                ],
              ),
            ),
            Transform.translate(
              offset: const Offset(0, -20),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    _buildEmergencyLoanCard(context, tr),
                    const SizedBox(height: 16),
                    _buildInsuranceCard(context, tr),
                    const SizedBox(height: 16),
                    _buildPensionCard(context, tr),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBenefitRow(String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('  •  ', style: TextStyle(color: Colors.white70, fontSize: 14)),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(color: Colors.white70, fontSize: 14),
          ),
        ),
      ],
    );
  }
  Widget _buildBenefitRowLight(String text, Color color) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('  •  ', style: TextStyle(color: color, fontSize: 14)),
        Expanded(
          child: Text(
            text,
            style: TextStyle(color: color, fontSize: 14),
          ),
        ),
      ],
    );
  }

  Widget _buildEmergencyLoanCard(BuildContext context, TranslationService tr) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF3B82F6), // Lighter Blue
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.currency_rupee, color: Colors.white, size: 28),
              SizedBox(width: 8),
              Text(
                'Emergency Loan',
                style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Padding(
            padding: const EdgeInsets.only(left: 36.0),
            child: Text(
              tr.translate('financialSupport_emergencyLoan_amount'),
              style: TextStyle(color: Colors.white.withOpacity(0.9)),
            ),
          ),
          const SizedBox(height: 16),
          _buildBenefitRow(tr.translate('financialSupport_emergencyLoan_benefit1')),
          const SizedBox(height: 8),
          _buildBenefitRow(tr.translate('financialSupport_emergencyLoan_benefit2')),
          const SizedBox(height: 8),
          _buildBenefitRow(tr.translate('financialSupport_emergencyLoan_benefit3')),
          const SizedBox(height: 20),
          Center(
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: const Color(0xFF3B82F6),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 12),
              ),
              child: Text(tr.translate('financialSupport_emergencyLoan_button')),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInsuranceCard(BuildContext context, TranslationService tr) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
           Row(
            children: [
              Icon(Icons.shield_outlined, color: Color(0xFF16A34A), size: 28),
              SizedBox(width: 8),
              Text(
                tr.translate('financialSupport_accidentInsurance_title'),
                style: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Padding(
            padding: const EdgeInsets.only(left: 36.0),
            child: Text(
              tr.translate('financialSupport_accidentInsurance_price'),
              style: TextStyle(color: Colors.grey.shade600),
            ),
          ),
          const SizedBox(height: 16),
          _buildBenefitRowLight(tr.translate('financialSupport_accidentInsurance_benefit1'), Colors.grey.shade700),
          const SizedBox(height: 8),
          _buildBenefitRowLight(tr.translate('financialSupport_accidentInsurance_benefit2'), Colors.grey.shade700),
          const SizedBox(height: 8),
          _buildBenefitRowLight(tr.translate('financialSupport_accidentInsurance_benefit3'), Colors.grey.shade700),
          const SizedBox(height: 20),
          Center(
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF16A34A), // Green
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 12),
              ),
              child: Text(tr.translate('financialSupport_accidentInsurance_button')),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPensionCard(BuildContext context, TranslationService tr) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
           Row(
            children: [
              Icon(Icons.account_balance_wallet_outlined, color: Color(0xFFD97706), size: 28),
              SizedBox(width: 8),
              Text(
                tr.translate('financialSupport_npsLite_title'),
                style: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Padding(
            padding: const EdgeInsets.only(left: 36.0),
            child: Text(
              tr.translate('financialSupport_npsLite_subtitle'),
              style: TextStyle(color: Colors.grey.shade600),
            ),
          ),
          const SizedBox(height: 16),
          _buildBenefitRowLight(tr.translate('financialSupport_npsLite_benefit1'), Colors.grey.shade700),
          const SizedBox(height: 8),
          _buildBenefitRowLight(tr.translate('financialSupport_npsLite_benefit2'), Colors.grey.shade700),
          const SizedBox(height: 8),
          _buildBenefitRowLight(tr.translate('financialSupport_npsLite_benefit3'), Colors.grey.shade700),
          const SizedBox(height: 20),
          Center(
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFD97706), // Orange
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 12),
              ),
              child: Text(tr.translate('financialSupport_npsLite_button')),
            ),
          ),
        ],
      ),
    );
  }
}
