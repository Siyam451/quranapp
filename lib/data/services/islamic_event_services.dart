import '../models/islamic_event_model.dart';

class IslamicEventService {
  static const List<IslamicEventModel> events = [

    IslamicEventModel(
      title: "Islamic New Year",
      month: "Muharram",
      day: 1,
      description: "Beginning of the Islamic year.",
      icon: "🎉",
    ),

    IslamicEventModel(
      title: "Ashura",
      month: "Muharram",
      day: 10,
      description: "Recommended voluntary fasting.",
      icon: "⭐",
    ),

    IslamicEventModel(
      title: "Mawlid",
      month: "Rabi al-Awwal",
      day: 12,
      description: "Birth of Prophet Muhammad ﷺ.",
      icon: "🕌",
    ),

    IslamicEventModel(
      title: "Isra and Mi'raj",
      month: "Rajab",
      day: 27,
      description: "Night Journey and Ascension.",
      icon: "🌙",
    ),

    IslamicEventModel(
      title: "Ramadan Begins",
      month: "Ramadan",
      day: 1,
      description: "Beginning of the month of fasting.",
      icon: "🌙",
    ),

    IslamicEventModel(
      title: "Laylat al-Qadr",
      month: "Ramadan",
      day: 27,
      description: "Night of Power.",
      icon: "✨",
    ),

    IslamicEventModel(
      title: "Eid al-Fitr",
      month: "Shawwal",
      day: 1,
      description: "Festival of Breaking the Fast.",
      icon: "🎊",
    ),

    IslamicEventModel(
      title: "Day of Arafah",
      month: "Dhul Hijjah",
      day: 9,
      description: "Recommended fasting for non-pilgrims.",
      icon: "🤲",
    ),

    IslamicEventModel(
      title: "Eid al-Adha",
      month: "Dhul Hijjah",
      day: 10,
      description: "Festival of Sacrifice.",
      icon: "🐑",
    ),
  ];
}