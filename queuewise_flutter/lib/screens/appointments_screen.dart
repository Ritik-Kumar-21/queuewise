// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:queuewise_client/queuewise_client.dart';

import '../client.dart';
import '../services/queue_stream_controller.dart';
import '../theme/queue_theme.dart';

/// Allows students to reserve 30-minute campus department appointments,
/// view their bookings, cancel them, or check in to generate a live token.
class AppointmentsScreen extends StatefulWidget {
  final QueueStreamController streamController;
  final VoidCallback onCheckedInToTicket;

  const AppointmentsScreen({
    super.key,
    required this.streamController,
    required this.onCheckedInToTicket,
  });

  @override
  State<AppointmentsScreen> createState() => _AppointmentsScreenState();
}

class _AppointmentsScreenState extends State<AppointmentsScreen> {
  List<Department> _departments = [];
  int? _selectedDeptId;
  DateTime _selectedDate = _dateOnly(DateTime.now());
  List<AppointmentSlot> _slots = [];
  DateTime? _selectedSlotStart;
  List<AppointmentView> _myAppointments = [];
  final _purposeController = TextEditingController();

  bool _loading = true;
  bool _loadingSlots = false;
  bool _submitting = false;
  int? _busyAppointmentId;
  String? _error;

  static DateTime _dateOnly(DateTime dt) => DateTime(dt.year, dt.month, dt.day);

  @override
  void initState() {
    super.initState();
    widget.streamController.addListener(_onQueueEvent);
    _loadInitial();
  }

  @override
  void dispose() {
    widget.streamController.removeListener(_onQueueEvent);
    _purposeController.dispose();
    super.dispose();
  }

  void _onQueueEvent() {
    _refreshAppointmentsAndSlots();
  }

  Future<void> _loadInitial() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final results = await Future.wait([
        client.department.getAll(),
        client.appointment.getMyAppointments(),
      ]);
      if (!mounted) return;
      final depts = results[0] as List<Department>;
      final appts = results[1] as List<AppointmentView>;
      final firstDeptId =
          _selectedDeptId ?? (depts.isNotEmpty ? depts.first.id : null);

      setState(() {
        _departments = depts;
        _selectedDeptId = firstDeptId;
        _myAppointments = appts;
        _loading = false;
      });

      if (firstDeptId != null) {
        await _loadSlots(firstDeptId, _selectedDate);
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = formatQueueError(e);
      });
    }
  }

  Future<void> _refreshAppointmentsAndSlots() async {
    try {
      final appts = await client.appointment.getMyAppointments();
      if (!mounted) return;
      setState(() => _myAppointments = appts);
      if (_selectedDeptId != null) {
        await _loadSlots(_selectedDeptId!, _selectedDate, silent: true);
      }
    } catch (_) {}
  }

  Future<void> _loadSlots(
    int departmentId,
    DateTime date, {
    bool silent = false,
  }) async {
    if (!silent) {
      setState(() {
        _loadingSlots = true;
        _selectedSlotStart = null;
      });
    }
    try {
      final slots = await client.appointment.getAvailableSlots(
        departmentId,
        date,
      );
      if (!mounted) return;
      setState(() {
        _slots = slots;
        _loadingSlots = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _loadingSlots = false);
      if (!silent) {
        showQueueToast(context, formatQueueError(e), isError: true);
      }
    }
  }

  Future<void> _bookAppointment() async {
    if (_selectedDeptId == null || _selectedSlotStart == null) {
      showQueueToast(
        context,
        'Please select a department and time slot.',
        isError: true,
      );
      return;
    }
    setState(() => _submitting = true);
    try {
      final view = await client.appointment.bookAppointment(
        departmentId: _selectedDeptId!,
        slotStart: _selectedSlotStart!,
        purpose: _purposeController.text,
      );
      if (!mounted) return;
      _purposeController.clear();
      setState(() => _selectedSlotStart = null);
      showQueueToast(
        context,
        'Booked ${view.appointment.bookingCode} for ${view.departmentName}!',
      );
      await _refreshAppointmentsAndSlots();
    } catch (e) {
      if (!mounted) return;
      showQueueToast(context, formatQueueError(e), isError: true);
    } finally {
      if (mounted) {
        setState(() => _submitting = false);
      }
    }
  }

  Future<void> _checkIn(AppointmentView view) async {
    setState(() => _busyAppointmentId = view.appointment.id);
    try {
      final ticket = await client.appointment.checkInAppointment(
        view.appointment.id!,
      );
      if (!mounted) return;
      showQueueToast(
        context,
        'Checked in! Your live token is ${ticket.ticket.ticketNumber}.',
      );
      await _refreshAppointmentsAndSlots();
      widget.onCheckedInToTicket();
    } catch (e) {
      if (!mounted) return;
      showQueueToast(context, formatQueueError(e), isError: true);
    } finally {
      if (mounted) {
        setState(() => _busyAppointmentId = null);
      }
    }
  }

  Future<void> _cancelAppointment(AppointmentView view) async {
    setState(() => _busyAppointmentId = view.appointment.id);
    try {
      await client.appointment.cancelAppointment(view.appointment.id!);
      if (!mounted) return;
      showQueueToast(
        context,
        'Appointment ${view.appointment.bookingCode} cancelled.',
      );
      await _refreshAppointmentsAndSlots();
    } catch (e) {
      if (!mounted) return;
      showQueueToast(context, formatQueueError(e), isError: true);
    } finally {
      if (mounted) {
        setState(() => _busyAppointmentId = null);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final today = _dateOnly(DateTime.now());
    final dateOptions = List.generate(5, (i) => today.add(Duration(days: i)));

    return RefreshIndicator(
      onRefresh: _loadInitial,
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1080),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Appointments',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Reserve a 30-minute department slot in advance and check in when you arrive.',
                    style: TextStyle(fontSize: 13, color: QueueColors.inkMuted),
                  ),
                  const SizedBox(height: 18),
                  if (_loading)
                    const Center(
                      child: Padding(
                        padding: EdgeInsets.all(40),
                        child: CircularProgressIndicator(),
                      ),
                    )
                  else if (_error != null)
                    EmptyStateCard(
                      icon: Icons.error_outline,
                      title: 'Could not load appointments',
                      subtitle: _error!,
                      action: FilledButton(
                        onPressed: _loadInitial,
                        child: const Text('Retry'),
                      ),
                    )
                  else
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final isWide = constraints.maxWidth >= 860;
                        final bookingCard = _buildBookingCard(dateOptions);
                        final listCard = _buildMyAppointmentsSection();

                        if (isWide) {
                          return Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(flex: 6, child: bookingCard),
                              const SizedBox(width: 18),
                              Expanded(flex: 5, child: listCard),
                            ],
                          );
                        }
                        return Column(
                          children: [
                            bookingCard,
                            const SizedBox(height: 18),
                            listCard,
                          ],
                        );
                      },
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBookingCard(List<DateTime> dateOptions) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Schedule a Slot',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<int>(
              initialValue: _selectedDeptId,
              decoration: const InputDecoration(labelText: 'Department'),
              items: _departments
                  .map(
                    (d) => DropdownMenuItem(
                      value: d.id,
                      child: Text('${d.code} • ${d.name}'),
                    ),
                  )
                  .toList(),
              onChanged: (val) {
                if (val != null) {
                  setState(() => _selectedDeptId = val);
                  _loadSlots(val, _selectedDate);
                }
              },
            ),
            const SizedBox(height: 14),
            const Text(
              'Select Date',
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: dateOptions.map((d) {
                final selected = d == _selectedDate;
                final label = _formatDateChip(d);
                return ChoiceChip(
                  label: Text(label),
                  selected: selected,
                  onSelected: (_) {
                    setState(() => _selectedDate = d);
                    if (_selectedDeptId != null) {
                      _loadSlots(_selectedDeptId!, d);
                    }
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            const Text(
              'Available 30-Minute Slots',
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            if (_loadingSlots)
              const Padding(
                padding: EdgeInsets.all(18),
                child: Center(child: CircularProgressIndicator()),
              )
            else if (_slots.isEmpty)
              const Text(
                'No slots available for this date.',
                style: TextStyle(fontSize: 13, color: QueueColors.inkMuted),
              )
            else
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _slots.map((slot) {
                  final isSelected = _selectedSlotStart == slot.slotStart;
                  final remaining = slot.capacity - slot.bookedCount;
                  return ChoiceChip(
                    label: Text(
                      '${_formatTime(slot.slotStart)} ($remaining left)',
                    ),
                    selected: isSelected,
                    onSelected: slot.isAvailable
                        ? (_) => setState(
                            () => _selectedSlotStart = slot.slotStart,
                          )
                        : null,
                  );
                }).toList(),
              ),
            const SizedBox(height: 16),
            TextField(
              controller: _purposeController,
              decoration: const InputDecoration(
                labelText: 'Purpose of Visit',
                hintText: 'e.g., Internship NOC signature, transcript request',
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _submitting ? null : _bookAppointment,
                icon: const Icon(Icons.event_available_rounded),
                label: Text(_submitting ? 'Booking...' : 'Confirm Appointment'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMyAppointmentsSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'My Bookings (${_myAppointments.length})',
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 12),
            if (_myAppointments.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 16),
                child: Text(
                  'No appointments booked yet. Pick a time slot to reserve your visit.',
                  style: TextStyle(fontSize: 13, color: QueueColors.inkMuted),
                ),
              )
            else
              for (final view in _myAppointments) ...[
                _AppointmentTile(
                  view: view,
                  busy: _busyAppointmentId == view.appointment.id,
                  onCheckIn: () => _checkIn(view),
                  onCancel: () => _cancelAppointment(view),
                ),
                const SizedBox(height: 10),
              ],
          ],
        ),
      ),
    );
  }

  String _formatDateChip(DateTime d) {
    final today = _dateOnly(DateTime.now());
    if (d == today) return 'Today';
    if (d == today.add(const Duration(days: 1))) return 'Tomorrow';
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${months[d.month - 1]} ${d.day}';
  }

  String _formatTime(DateTime utc) {
    final local = utc.toLocal();
    final hh = local.hour.toString().padLeft(2, '0');
    final mm = local.minute.toString().padLeft(2, '0');
    return '$hh:$mm';
  }
}

class _AppointmentTile extends StatelessWidget {
  final AppointmentView view;
  final bool busy;
  final VoidCallback onCheckIn;
  final VoidCallback onCancel;

  const _AppointmentTile({
    required this.view,
    required this.busy,
    required this.onCheckIn,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    final apt = view.appointment;
    final start = apt.slotStart.toLocal();
    final end = apt.slotEnd.toLocal();
    final timeStr =
        '${start.year}-${start.month.toString().padLeft(2, '0')}-${start.day.toString().padLeft(2, '0')} • ${start.hour.toString().padLeft(2, '0')}:${start.minute.toString().padLeft(2, '0')}–${end.hour.toString().padLeft(2, '0')}:${end.minute.toString().padLeft(2, '0')}';

    final statusPill = switch (apt.status) {
      AppointmentStatus.scheduled => const StatusPill(
        label: 'Scheduled',
        background: QueueColors.primarySoft,
        foreground: QueueColors.primary,
      ),
      AppointmentStatus.checkedIn => const StatusPill(
        label: 'Checked In',
        background: QueueColors.emeraldSoft,
        foreground: QueueColors.emerald,
      ),
      AppointmentStatus.completed => const StatusPill(
        label: 'Completed',
        background: QueueColors.surfaceMuted,
        foreground: QueueColors.inkMuted,
      ),
      AppointmentStatus.cancelled => const StatusPill(
        label: 'Cancelled',
        background: QueueColors.surfaceMuted,
        foreground: QueueColors.inkMuted,
      ),
      AppointmentStatus.noShow => const StatusPill(
        label: 'No Show',
        background: QueueColors.dangerSoft,
        foreground: QueueColors.danger,
      ),
    };

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: QueueColors.surfaceMuted,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                apt.bookingCode,
                style: monoTokenStyle(fontSize: 15, color: QueueColors.primary),
              ),
              const Spacer(),
              statusPill,
            ],
          ),
          const SizedBox(height: 6),
          Text(
            view.departmentName,
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
          ),
          Text(
            timeStr,
            style: const TextStyle(fontSize: 12, color: QueueColors.inkMuted),
          ),
          const SizedBox(height: 4),
          Text(
            apt.purpose,
            style: const TextStyle(fontSize: 13),
          ),
          if (apt.status == AppointmentStatus.scheduled) ...[
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                OutlinedButton(
                  onPressed: busy ? null : onCancel,
                  child: const Text('Cancel'),
                ),
                const SizedBox(width: 8),
                FilledButton.icon(
                  onPressed: busy ? null : onCheckIn,
                  icon: const Icon(Icons.login_rounded, size: 16),
                  label: const Text('Check In & Get Token'),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
