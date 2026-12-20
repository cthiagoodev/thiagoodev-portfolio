enum SocialIcon {
  github,
  linkedin,
  x,
  youtube,
  email;

  static SocialIcon? fromLabel(String label) {
    final normalized = label.trim().toLowerCase();
    if (normalized.isEmpty) {
      return null;
    }

    for (final icon in values) {
      if (icon.name == normalized) {
        return icon;
      }
    }

    for (final icon in values) {
      if (normalized.contains(icon.name)) {
        return icon;
      }
    }

    return null;
  }
}
