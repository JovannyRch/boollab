import 'dart:async';

import 'package:flutter/material.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

import 'localization.dart';
import 'pro.dart';

class ProScreen extends StatefulWidget {
  const ProScreen({super.key});

  @override
  State<ProScreen> createState() => _ProScreenState();
}

class _ProScreenState extends State<ProScreen> {
  StreamSubscription<ProMessage>? _messages;

  @override
  void initState() {
    super.initState();
    _messages = Pro.instance.messages.listen(_show);
  }

  @override
  void dispose() {
    _messages?.cancel();
    super.dispose();
  }

  void _show(ProMessage message) {
    if (!mounted) return;
    final l = context.l;
    final text = switch (message) {
      ProMessage.pending => l.proPending,
      ProMessage.purchased => l.proPurchased,
      ProMessage.restored => l.proRestored,
      ProMessage.error => l.proError,
      ProMessage.unavailable => l.proStoreUnavailable,
      ProMessage.notFound => l.proNotFound,
    };
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l.pro)),
      body: SafeArea(
        top: false,
        child: ValueListenableBuilder<bool>(
          valueListenable: Pro.instance.active,
          builder: (context, active, _) => ListView(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
            children: [
              const _Badge(),
              const SizedBox(height: 20),
              Text(
                active ? l.proActive : l.proTitle,
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.6,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                active ? l.proActiveBody : l.proSubtitle,
                style: theme.textTheme.bodyLarge,
              ),
              const SizedBox(height: 24),
              for (final (icon, text) in [
                (Icons.block_rounded, l.proBenefitNoAds),
                (Icons.payments_outlined, l.proBenefitOnce),
                (Icons.restore_rounded, l.proBenefitRestore),
                (Icons.favorite_outline_rounded, l.proBenefitSupport),
              ])
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Row(
                    children: [
                      Icon(icon, size: 22, color: const Color(0xFF2563EB)),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Text(text, style: theme.textTheme.bodyLarge),
                      ),
                    ],
                  ),
                ),
              if (!active) ...[
                const SizedBox(height: 28),
                ValueListenableBuilder<ProductDetails?>(
                  valueListenable: Pro.instance.product,
                  builder: (context, product, _) => FilledButton(
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(52),
                    ),
                    onPressed: Pro.instance.buy,
                    child: Text(
                      product == null
                          ? l.proBuyNoPrice
                          : l.proBuy(product.price),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                TextButton(
                  onPressed: Pro.instance.restore,
                  child: Text(l.proRestore),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Ícono de la app en grande, como sello de la versión Pro.
class _Badge extends StatelessWidget {
  const _Badge();

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        width: 64,
        height: 64,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF488CF8), Color(0xFF2563EB)],
          ),
        ),
        child: const Icon(
          Icons.workspace_premium_rounded,
          color: Colors.white,
          size: 34,
        ),
      ),
    );
  }
}
