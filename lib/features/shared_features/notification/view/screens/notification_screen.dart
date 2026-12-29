import 'package:akel_saleem/utils/custom_widgets/custom_appBar.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_back_ground.dart';
import 'package:akel_saleem/utils/custom_widgets/white_section_card.dart';
import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

typedef AppNotification = ({
  String id,
  String title,
  String body,
  DateTime time,
  bool isRead,
});

const String _notificationsBoxName = 'app_notifications';

final notifications = ValueNotifier<List<AppNotification>>([]);
final unreadNotificationsCount = ValueNotifier<int>(0);

void _syncUnreadCount(List<AppNotification> list) {
  unreadNotificationsCount.value = list.where((e) => !e.isRead).length;
}

Future<Box<dynamic>> _openNotificationsBox() async {
  if (Hive.isBoxOpen(_notificationsBoxName)) {
    return Hive.box(_notificationsBoxName);
  }
  return Hive.openBox(_notificationsBoxName);
}

Future<void> loadStoredNotifications() async {
  try {
    final box = await _openNotificationsBox();
    final loaded = <AppNotification>[];
    for (final raw in box.values) {
      if (raw is Map) {
        final timeMs = raw['time'] as int? ?? DateTime.now().millisecondsSinceEpoch;
        loaded.add((
          id: raw['id']?.toString() ?? '$timeMs',
          title: raw['title']?.toString() ?? '',
          body: raw['body']?.toString() ?? '',
          time: DateTime.fromMillisecondsSinceEpoch(timeMs).toLocal(),
          isRead: raw['isRead'] as bool? ?? false,
        ));
      }
    }
    loaded.sort((a, b) => b.time.compareTo(a.time));
    notifications.value = loaded;
    _syncUnreadCount(loaded);
  } catch (_) {}
}

AppNotification? _toAppNotification(RemoteMessage message, {bool isRead = false}) {
  final n = message.notification;
  final title = n?.title ?? message.data['title']?.toString() ?? '';
  final body = n?.body ?? message.data['body']?.toString() ?? '';
  if (title.isEmpty && body.isEmpty) return null;

  final time = (message.sentTime ?? DateTime.now()).toLocal();
  final id =
      message.messageId ?? '${title}_${body}_${time.millisecondsSinceEpoch}';
  return (id: id, title: title, body: body, time: time, isRead: isRead);
}

Future<void> addNotification(RemoteMessage message, {bool isRead = false}) async {
  final item = _toAppNotification(message, isRead: isRead);
  if (item == null) return;

  final current = notifications.value;
  if (current.any((e) => e.id == item.id)) return;

  final updated = [item, ...current]..sort((a, b) => b.time.compareTo(a.time));
  notifications.value = updated;
  _syncUnreadCount(updated);

  try {
    final box = await _openNotificationsBox();
    await box.put(item.id, {
      'id': item.id,
      'title': item.title,
      'body': item.body,
      'time': item.time.millisecondsSinceEpoch,
      'isRead': item.isRead,
    });
  } catch (_) {}
}

Future<void> addNotificationFromBackground(RemoteMessage message) async {
  final item = _toAppNotification(message);
  if (item == null) return;

  try {
    await Hive.initFlutter();
  } catch (_) {}

  try {
    final box = await _openNotificationsBox();
    if (!box.containsKey(item.id)) {
      await box.put(item.id, {
        'id': item.id,
        'title': item.title,
        'body': item.body,
        'time': item.time.millisecondsSinceEpoch,
        'isRead': false,
      });
    }
  } catch (_) {}
}

Future<void> markAllNotificationsAsRead() async {
  final current = notifications.value;
  if (current.every((e) => e.isRead)) {
    unreadNotificationsCount.value = 0;
    return;
  }

  final updated = current
      .map(
        (e) => (
          id: e.id,
          title: e.title,
          body: e.body,
          time: e.time,
          isRead: true,
        ),
      )
      .toList();
  notifications.value = updated;
  unreadNotificationsCount.value = 0;

  try {
    final box = await _openNotificationsBox();
    for (final item in updated) {
      await box.put(item.id, {
        'id': item.id,
        'title': item.title,
        'body': item.body,
        'time': item.time.millisecondsSinceEpoch,
        'isRead': true,
      });
    }
  } catch (_) {}
}

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  @override
  void initState() {
    super.initState();
    _initScreen();
  }

  Future<void> _initScreen() async {
    await loadStoredNotifications();
    await markAllNotificationsAsRead();
  }

  String _day(DateTime d) {
    final now = DateTime.now();
    if (DateUtils.isSameDay(d, now)) return 'اليوم';
    if (DateUtils.isSameDay(d, DateTime(now.year, now.month, now.day - 1))) {
      return 'أمس';
    }
    return '${d.day}/${d.month}/${d.year}';
  }

  @override
  Widget build(BuildContext context) {
    return CustomBackGround(
      isScrollable: false,
      appBar: CustomAppBar(title: const Text('الإشعارات')),
      child: ValueListenableBuilder<List<AppNotification>>(
        valueListenable: notifications,
        builder: (context, list, _) {
          if (list.isEmpty) {
            return const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.notifications_none_rounded, size: 90),
                  SizedBox(height: 16),
                  Text('لا توجد إشعارات حتى الآن'),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: list.length,
            itemBuilder: (context, i) {
              final item = list[i];
              final newDay = i == 0 || _day(item.time) != _day(list[i - 1].time);

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (newDay)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Text(
                        _day(item.time),
                        style: AppTextStyles.font16W500gray66(),
                      ),
                    ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: _NotificationCard(item: item),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}

class _NotificationCard extends StatefulWidget {
  final AppNotification item;

  const _NotificationCard({required this.item});

  @override
  State<_NotificationCard> createState() => _NotificationCardState();
}

class _NotificationCardState extends State<_NotificationCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final bodyStyle = DefaultTextStyle.of(context).style.copyWith(
      fontSize: 13,
      color: Colors.black87,
    );

    return SectionCard(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CircleAvatar(
            backgroundColor: ColorManager.linear3,
            child: Icon(Icons.notifications, color: ColorManager.black1A),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final textPainter = TextPainter(
                  text: TextSpan(text: widget.item.body, style: bodyStyle),
                  maxLines: 2,
                  textDirection: Directionality.of(context),
                )..layout(maxWidth: constraints.maxWidth);

                final isLong = textPainter.didExceedMaxLines;

                return GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: isLong
                      ? () => setState(() => _expanded = !_expanded)
                      : null,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              widget.item.title,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            TimeOfDay.fromDateTime(
                              widget.item.time,
                            ).format(context),
                            style: AppTextStyles.font16W500gray66().copyWith(
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                      if (widget.item.body.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        AnimatedSize(
                          duration: const Duration(milliseconds: 200),
                          alignment: Alignment.topCenter,
                          child: Text(
                            widget.item.body,
                            style: bodyStyle,
                            maxLines: _expanded ? null : 2,
                            overflow: _expanded
                                ? TextOverflow.visible
                                : TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                      if (isLong)
                        Align(
                          alignment: AlignmentDirectional.centerEnd,
                          child: Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: AnimatedRotation(
                              turns: _expanded ? 0.5 : 0,
                              duration: const Duration(milliseconds: 200),
                              child: const Icon(
                                Icons.keyboard_arrow_down_rounded,
                                size: 22,
                                color: ColorManager.black1A,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
