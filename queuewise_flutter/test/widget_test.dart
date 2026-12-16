// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:queuewise/theme/queue_theme.dart';
import 'package:queuewise_client/queuewise_client.dart';

void main() {
  testWidgets('StatusPill and KpiCard render QueueWise status and metrics', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: buildQueueWiseTheme(),
        home: Scaffold(
          body: Column(
            children: [
              StatusPill.forTicketStatus(TicketStatus.called),
              const KpiCard(
                label: 'Waiting Now',
                value: '4',
                icon: Icons.hourglass_bottom_rounded,
              ),
            ],
          ),
        ),
      ),
    );

    expect(find.text('Called — Proceed Now'), findsOneWidget);
    expect(find.text('Waiting Now'), findsOneWidget);
    expect(find.text('4'), findsOneWidget);
  });
}
