import 'package:flutter/material.dart';
/*
 * Static widget that mimics Gmai's email tile
 */

// Stateless widget since this everything in this example is hardcoded
class ComplexWidgetExample extends StatelessWidget {

  const ComplexWidgetExample({super.key});

  // Build function, required for ALL widgets
  @override
  Widget build(BuildContext context) {
    // I used container to group all of my subwidgets
    return Container(
      // padding adds space around the widget, depending on the EdgeInsets you choose
      // Reference: https://api.flutter.dev/flutter/painting/EdgeInsets-class.html
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start, // by default, crossAxisAlignment of Row is Center
        children: [
          _SenderAvatar(),
          const SizedBox(width: 12),
          // Expanded to make the Column take up all the available horizontal space
          Expanded(
            // Nested layout widgets
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min, // Minimize the amount of free space along the main axis
              children: [
                _TileHeader(),
                const SizedBox(height: 2), // spacer widget
                _SubjectLine(),
                const SizedBox(height: 2),
                _PreviewRow(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Separate private class for the sender avatar
class _SenderAvatar extends StatelessWidget {
  const _SenderAvatar();

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 24,
      backgroundColor: Colors.grey.shade700,
      child: const Text(
        'D',
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 18,
        ),
      ),
    );
  }
}

// Grouped some widget using row for the header (includes name and time)
class _TileHeader extends StatelessWidget {
  final String senderName = "Daryll Dan Caponpon";
  final bool hasUnread = true;
  final String time = "9:41 AM";

  const _TileHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // You can use conditionals inside a list in flutter
        // Ref: https://dart.dev/language/collections
        if (hasUnread) _UnreadIndicator(),
        if (hasUnread) const SizedBox(width: 4),
        Expanded(
          child: Text(
            senderName,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
          ),
        ),
        const SizedBox(width: 8),
        _Timestamp(time: time),
      ],
    );
  }
}

/// Orange triangle / chevron unread indicator.
class _UnreadIndicator extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const Icon(Icons.play_arrow, color: Color(0xFFFF9500), size: 16);
  }
}

/// Timestamp text widget.
class _Timestamp extends StatelessWidget {
  final String time;

  const _Timestamp({required this.time});

  @override
  Widget build(BuildContext context) {
    return Text(time, style: const TextStyle(fontSize: 13));
  }
}

/// Bold subject line.
class _SubjectLine extends StatelessWidget {
  final String subject = "CMSC 23 Exercise 3";

  const _SubjectLine();

  @override
  Widget build(BuildContext context) {
    return Text(
      subject,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
    );
  }
}

/// Preview text + star icon row.
class _PreviewRow extends StatelessWidget {
  final String preview =
      "The deadline for exercise 3 will be extended to monday next week.";
  final bool isStarred = true;

  const _PreviewRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            preview,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 13),
          ),
        ),
        const SizedBox(width: 8),
        _StarButton(isStarred: isStarred),
      ],
    );
  }
}

/// Tappable star button.
class _StarButton extends StatelessWidget {
  final bool isStarred;

  const _StarButton({required this.isStarred});

  @override
  Widget build(BuildContext context) {
    return Icon(
      isStarred ? Icons.star : Icons.star_border,
      color: isStarred ? const Color(0xFFFF9500) : Colors.grey.shade600,
      size: 20,
    );
  }
}
