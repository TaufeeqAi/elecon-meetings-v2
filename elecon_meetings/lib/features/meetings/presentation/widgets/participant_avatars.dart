// lib/features/meetings/presentation/widgets/participant_avatars.dart

import 'package:flutter/material.dart';

class ParticipantAvatars extends StatelessWidget {
  final List<dynamic> participants;
  final int maxAvatars;

  const ParticipantAvatars({
    super.key,
    required this.participants,
    this.maxAvatars = 5,
  });

  @override
  Widget build(BuildContext context) {
    final displayedParticipants = participants.take(maxAvatars).toList();
    final remainingCount = participants.length - displayedParticipants.length;

    return Row(
      children: [
        ...displayedParticipants.asMap().entries.map((entry) {
          final index = entry.key;
          final participant = entry.value;
          
          return Container(
            margin: EdgeInsets.only(left: index == 0 ? 0 : 8),
            child: CircleAvatar(
              radius: 20,
              backgroundColor: Theme.of(context).colorScheme.primaryContainer,
              child: Text(
                participant.name.isEmpty 
                    ? '?' 
                    : participant.name[0].toUpperCase(),
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: Theme.of(context).colorScheme.onPrimaryContainer,
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ),
          );
        }),
        if (remainingCount > 0)
          Container(
            margin: const EdgeInsets.only(left: 8),
            child: CircleAvatar(
              radius: 20,
              backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
              child: Text(
                '+$remainingCount',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onSecondaryContainer,
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ),
          ),
      ],
    );
  }
}