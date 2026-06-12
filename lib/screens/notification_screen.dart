import 'package:flutter/material.dart';
import '../services/notification_service.dart';

class NotificationScreen extends StatefulWidget {
  final String token;

  const NotificationScreen({
    super.key,
    required this.token,
  });

  @override
  State<NotificationScreen> createState() =>
      _NotificationScreenState();
}

class _NotificationScreenState
    extends State<NotificationScreen> {

  bool isLoading = true;
  List notifications = [];

  @override
  void initState() {
    super.initState();
    markReadAndLoad();
  }

  Future<void> markReadAndLoad() async {
    try {
      await NotificationService
          .markAllAsRead(widget.token);
    } catch (e) {
      print(e);
    }

    await loadNotifications();
  }

  Future<void> loadNotifications() async {
    try {
      final data =
      await NotificationService
          .getNotifications(
        widget.token,
      );

      if (mounted) {
        setState(() {
          notifications = data;
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(
          SnackBar(
            content: Text(
              e.toString(),
            ),
          ),
        );
      }
    }

    if (mounted) {
      setState(() {
        isLoading = false;
      });
    }
  }

  IconData getIcon(String title) {
    if (title.contains("Payment")) {
      return Icons.payments;
    }

    if (title.contains("Membership")) {
      return Icons.workspace_premium;
    }

    if (title.contains("Attendance")) {
      return Icons.fitness_center;
    }

    if (title.contains("Expire")) {
      return Icons.warning;
    }

    return Icons.notifications;
  }

  Color getColor(String title) {
    if (title.contains("Payment")) {
      return Colors.green;
    }

    if (title.contains("Membership")) {
      return Colors.orange;
    }

    if (title.contains("Attendance")) {
      return Colors.blue;
    }

    if (title.contains("Expire")) {
      return Colors.red;
    }

    return Colors.grey;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
      const Color(0xFF020617),

      appBar: AppBar(
        backgroundColor:
        const Color(0xFF0F172A),
        title: const Text(
          "Notifications",
        ),
      ),

      body: isLoading

          ? const Center(
        child:
        CircularProgressIndicator(),
      )

          : notifications.isEmpty

          ? const Center(
        child: Text(
          "No Notifications",
          style: TextStyle(
            color: Colors.white,
          ),
        ),
      )

          : ListView.builder(
        itemCount:
        notifications.length,

        itemBuilder:
            (context, index) {

          final item =
          notifications[index];

          return Card(
            color:
            const Color(
              0xFF1E293B,
            ),

            margin:
            const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 6,
            ),

            shape:
            RoundedRectangleBorder(
              borderRadius:
              BorderRadius.circular(
                15,
              ),
            ),

            child: ListTile(
              leading:
              CircleAvatar(
                backgroundColor:
                getColor(
                  item["title"],
                ),

                child: Icon(
                  getIcon(
                    item["title"],
                  ),
                  color:
                  Colors.white,
                ),
              ),

              title: Text(
                item["title"],

                style:
                const TextStyle(
                  color:
                  Colors.white,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),

              subtitle: Column(
                crossAxisAlignment:
                CrossAxisAlignment
                    .start,

                children: [

                  const SizedBox(
                    height: 6,
                  ),

                  Text(
                    item["message"],

                    style:
                    const TextStyle(
                      color: Colors
                          .white70,
                    ),
                  ),

                  const SizedBox(
                    height: 6,
                  ),

                  Text(
                    item["createdAt"]
                        .toString()
                        .substring(
                      0,
                      10,
                    ),

                    style:
                    const TextStyle(
                      color:
                      Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}