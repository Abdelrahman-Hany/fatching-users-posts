import 'package:flutter/material.dart';
import 'package:sarmad/feature/user_screen/domain/entities/profile.dart';
import 'package:sarmad/feature/user_screen/presentation/widgets/card_row.dart';

class ProfileCard extends StatelessWidget {
  final ProfileEntity profile;
  final void Function()? onTap;
  const ProfileCard({super.key, required this.profile, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 2,
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                profile.name,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              const Divider(),
              CardRow(icon: Icons.person, text: profile.username),
              CardRow(icon: Icons.email, text: profile.email),
              CardRow(icon: Icons.phone, text: profile.phone),
              CardRow(
                icon: Icons.location_on,
                text: "${profile.address.street}, ${profile.address.city}",
              ),
              CardRow(icon: Icons.business, text: profile.company.name),
              CardRow(icon: Icons.web, text: profile.website),
            ],
          ),
        ),
      ),
    );
  }
}
