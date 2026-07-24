import 'package:flutter/material.dart';

import '../data/models/hijri_calender_model.dart';
import '../data/models/islamic_event_model.dart';
import '../data/models/moon_phase_model.dart';

import '../data/services/hijri_calender_services.dart';
import '../data/services/islamic_event_services.dart';
import '../data/services/moon_phase_services.dart';

class HijriCalendarProvider extends ChangeNotifier {

  final HijriCalendarService _calendarService =
  HijriCalendarService();

  final MoonPhaseService _moonPhaseService =
  MoonPhaseService();

  bool isLoading = false;

  String? error;

  List<HijriCalendarModel> calendar = [];

  HijriCalendarModel? selectedDay;

  late int currentMonth;
  late int currentYear;

  MoonPhaseModel? moonPhase;

  IslamicEventModel? nextEvent;

  int daysRemaining = 0;

  String reminder = "";

  HijriCalendarProvider() {

    final now = DateTime.now();

    currentMonth = now.month;
    currentYear = now.year;

    loadCalendar();
  }

  Future<void> loadCalendar() async {

    try {

      isLoading = true;

      notifyListeners();

      calendar = await _calendarService.getCalendar(
        currentMonth,
        currentYear,
      );

      if (calendar.isNotEmpty) {

        selectedDay = calendar.first;

        _calculateMoonPhase();

        _findNextEvent();

        _generateReminder();
      }

      error = null;

    } catch (e) {

      error = e.toString();

    }

    isLoading = false;

    notifyListeners();
  }

  void selectDay(HijriCalendarModel day){

    selectedDay = day;

    _calculateMoonPhase();

    _findNextEvent();

    _generateReminder();

    notifyListeners();
  }

  Future<void> nextMonth() async {

    if(currentMonth==12){

      currentMonth=1;
      currentYear++;

    }else{

      currentMonth++;
    }

    await loadCalendar();
  }

  Future<void> previousMonth() async{

    if(currentMonth==1){

      currentMonth=12;
      currentYear--;

    }else{

      currentMonth--;
    }

    await loadCalendar();
  }

  //------------------------------------
  // Current Month
  //------------------------------------

  String get currentHijriMonth{

    if(calendar.isEmpty){

      return "";
    }

    return "${calendar.first.hijriMonth} ${calendar.first.hijriYear} AH";
  }

  //------------------------------------
  // Month Progress
  //------------------------------------

  double get monthProgress{

    if(selectedDay==null){

      return 0;
    }

    final day=int.parse(selectedDay!.hijriDay);

    return day/30;
  }

  //------------------------------------
  // Moon Phase
  //------------------------------------

  void _calculateMoonPhase(){

    if(selectedDay==null){

      return;
    }

    moonPhase=

        _moonPhaseService.getMoonPhase(

            int.parse(selectedDay!.hijriDay)
        );
  }

  //------------------------------------
  // Reminder
  //------------------------------------

  void _generateReminder(){

    if(selectedDay==null){

      return;
    }

    switch(selectedDay!.hijriMonth){

      case "Muharram":

        reminder=

        "Fast on Ashura and increase Tawbah.";

        break;

      case "Safar":

        reminder=

        "Increase voluntary prayers and Dhikr.";

        break;

      case "Rabi al-Awwal":

        reminder=

        "Study the Seerah of Prophet Muhammad ﷺ.";

        break;

      case "Rajab":

        reminder=

        "Prepare spiritually for Ramadan.";

        break;

      case "Sha'ban":

        reminder=

        "Increase Quran recitation.";

        break;

      case "Ramadan":

        reminder=

        "Read Quran and perform Taraweeh.";

        break;

      case "Shawwal":

        reminder=

        "Observe six voluntary fasts if you wish.";

        break;

      case "Dhul Hijjah":

        reminder=

        "Increase Takbeer and good deeds.";

        break;

      default:

        reminder=

        "Increase Dhikr and recite Quran daily.";
    }
  }

  //------------------------------------
  // Next Event
  //------------------------------------

  void _findNextEvent(){

    if(selectedDay==null){

      return;
    }

    final currentDay=

    int.parse(selectedDay!.hijriDay);

    final currentMonth=

        selectedDay!.hijriMonth;

    final events=

        IslamicEventService.events;

    for(final event in events){

      if(event.month==currentMonth){

        if(event.day>=currentDay){

          nextEvent=event;

          daysRemaining=

              event.day-currentDay;

          return;
        }
      }
    }

    nextEvent=events.first;

    daysRemaining=0;
  }
}