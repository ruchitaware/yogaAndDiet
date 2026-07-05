import 'package:easy_date_timeline/easy_date_timeline.dart';
import 'package:flutter/material.dart';
import 'package:yoga_and_diet/utils/colors.dart';

class DailyCalendar extends StatelessWidget {
  const DailyCalendar({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
          child: Row(
            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Daily Track',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w600,
                  color: secondaryColor,
                ),
              ),
              Expanded(child: Container()),
              TextButton(
                  onPressed: () {},
                  child: const Text(
                    "Calendar",
                    style: TextStyle(color: primaryColor2),
                  )),
              const Icon(
                Icons.arrow_forward_ios,
                size: 10,
                color: primaryColor2,
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal:15.0),
          child: Row(
            children: [
              Flexible(
                child: Container(
                  width: MediaQuery.of(context).size.width - 50,
                  // height: MediaQuery.of(context).size.height/0.003,
                  child: EasyDateTimeLine(
                    initialDate: DateTime.now(),
                    onDateChange: (selectedDate) {
                      Container(
                        width: 40,
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(),
                          child: const Text("Today date"),
                        ),
                      );
                      //`selectedDate` the new date selected.
                      // print(selectedDate);
                    },
                    headerProps: const EasyHeaderProps(
                      monthPickerType: MonthPickerType.switcher,
                      dateFormatter: DateFormatter.fullDateDMY(),
                    ),
                    dayProps: const EasyDayProps(
                      dayStructure: DayStructure.dayStrDayNum,
                      activeDayStyle: DayStyle(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(8)),
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Color(0xff3371FF),
                              Color(0xff8426D6),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        )
      ],
    );
  }
}
