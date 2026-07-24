import '../models/moon_phase_model.dart';

class MoonPhaseService {
  MoonPhaseModel getMoonPhase(int hijriDay) {

    if (hijriDay <= 3) {
      return const MoonPhaseModel(
        name: "New Moon",
        emoji: "🌑",
      );
    }

    if (hijriDay <= 7) {
      return const MoonPhaseModel(
        name: "Waxing Crescent",
        emoji: "🌒",
      );
    }

    if (hijriDay <= 10) {
      return const MoonPhaseModel(
        name: "First Quarter",
        emoji: "🌓",
      );
    }

    if (hijriDay <= 14) {
      return const MoonPhaseModel(
        name: "Waxing Gibbous",
        emoji: "🌔",
      );
    }

    if (hijriDay == 15) {
      return const MoonPhaseModel(
        name: "Full Moon",
        emoji: "🌕",
      );
    }

    if (hijriDay <= 20) {
      return const MoonPhaseModel(
        name: "Waning Gibbous",
        emoji: "🌖",
      );
    }

    if (hijriDay <= 23) {
      return const MoonPhaseModel(
        name: "Last Quarter",
        emoji: "🌗",
      );
    }

    if (hijriDay <= 27) {
      return const MoonPhaseModel(
        name: "Waning Crescent",
        emoji: "🌘",
      );
    }

    return const MoonPhaseModel(
      name: "New Moon Approaching",
      emoji: "🌑",
    );
  }
}