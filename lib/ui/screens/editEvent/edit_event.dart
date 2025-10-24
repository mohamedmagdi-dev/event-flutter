import 'package:evently_c16/database/EventsDao.dart';
import 'package:evently_c16/database/model/event.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class EditEvent extends StatefulWidget {
  static const String routeName = 'EditEvent';
  const EditEvent({super.key});

  @override
  State<EditEvent> createState() => _EditEventScreenState();
}

class _EditEventScreenState extends State<EditEvent> {
  late Event event;

  final List<String> categories = [
    'Eating',
    'Meeting',
    'Workshop',
    'Birthday',
    'Book Club',
    'Exhibition',
    'Gaming',
    'Holiday',
  ];

  int selectedCategoryIndex = 0;
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  DateTime? selectedDate;
  DateTime? selectedTime;
  String formatted = '';
  bool isInit = false;

  @override
  void didChangeDependencies() {
    if (!isInit) {
      super.didChangeDependencies();
      event = ModalRoute.of(context)!.settings.arguments as Event;
      titleController.text = event.title ?? '';
      descriptionController.text = event.desc ?? '';
      selectedDate = event.date;
      selectedTime = event.time;
      if (event.date != null) {
        formatted = DateFormat('dd/MM/yyyy').format(event.date!);
      }
      // Map categoryId to category name for selection
      if (event.categoryId != null) {
        selectedCategoryIndex = event.categoryId! - 1; // Assuming categoryId starts from 1
      }
      isInit = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Edit Event',
          style: TextStyle(
            color: Color(0xff5669FF),
            fontWeight: FontWeight.w400,
          ),
        ),
        iconTheme: IconThemeData(color: Color(0xff5669FF)),
      ),

      body: SingleChildScrollView(
        child: Form(
          key: formKey,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Column(
              children: [
                ClipRRect(
                  borderRadius: BorderRadiusGeometry.circular(16),
                  child: Image.asset(
                    event.getCategoryImage(),
                    fit: BoxFit.cover,
                    height: 200,
                    width: double.infinity,
                  ),
                ),
                SizedBox(height: 16),
                SizedBox(
                  height: 40,
                  child: ListView.separated(
                    separatorBuilder: (context, index) => SizedBox(width: 10),
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          selectedCategoryIndex = index;
                          setState(() {});
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(color: Color(0xff5669FF)),
                            borderRadius: BorderRadius.circular(37),
                            color:
                            selectedCategoryIndex == index
                                ? Color(0xff5669FF)
                                : Colors.transparent,
                          ),
                          child: Text(
                            categories[index],
                            style: GoogleFonts.inter(
                              fontWeight: FontWeight.w700,
                              fontSize: 16,
                              color:
                              selectedCategoryIndex == index
                                  ? Colors.white
                                  : Color(0xff5669FF),
                            ),
                          ),
                        ),
                      );
                    },
                    itemCount: categories.length,
                  ),
                ),
                SizedBox(height: 16),
                Row(
                  children: [
                    Text(
                      'Title',
                      style: GoogleFonts.inter(
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8),

                TextFormField(
                  style: TextStyle(color: Colors.black),
                  controller: titleController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please Enter Title';
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.edit_note),
                    hintText: 'Event Title',
                    hintStyle: TextStyle(color: Colors.black),
                    labelStyle: TextStyle(color: Colors.black),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(color: Color(0xff7B7B7B)),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(color: Color(0xff7B7B7B)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(color: Color(0xff7B7B7B)),
                    ),
                    disabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(color: Color(0xff7B7B7B)),
                    ),
                  ),
                ),

                SizedBox(height: 16),
                Row(
                  children: [
                    Text(
                      'Description',
                      style: GoogleFonts.inter(
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8),

                TextFormField(
                  style: TextStyle(color: Colors.black),
                  controller: descriptionController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please Enter Description';
                    }
                    return null;
                  },
                  maxLines: 4,
                  decoration: InputDecoration(

                    hintText: 'Event Description',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(color: Color(0xff7B7B7B)),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(color: Color(0xff7B7B7B)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(color: Color(0xff7B7B7B)),
                    ),
                    disabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(color: Color(0xff7B7B7B)),
                    ),
                  ),
                ),

                SizedBox(height: 16),

                Row(
                  children: [
                    Icon(Icons.calendar_month_outlined),
                    SizedBox(width: 10),
                    Text(
                      'Event Date',
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ),
                    Spacer(),
                    GestureDetector(
                      onTap: () {
                        selectDate();
                      },
                      child: Text(
                        selectedDate == null
                            ? formatted
                            : selectedDate.toString().substring(0, 10),
                        style: GoogleFonts.inter(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Color(0xff5669FF),
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 16),

                Row(
                  children: [
                    Icon(Icons.access_time),
                    SizedBox(width: 10),
                    Text(
                      'Event Time',
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ),
                    Spacer(),
                    GestureDetector(
                      onTap: () {
                        selectTime();
                      },
                      child: Text(
                        selectedTime == null
                            ? 'Choose Time'
                            : DateFormat('HH:mm').format(selectedTime!),
                        style: GoogleFonts.inter(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Color(0xff5669FF),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        Event updatedEvent = Event(
                          id: event.id,
                          creatorUserId: event.creatorUserId,
                          title: titleController.text,
                          desc: descriptionController.text,
                          date: selectedDate ?? DateTime.now(),
                          time: selectedTime ?? DateTime.now(),
                          categoryId: selectedCategoryIndex + 1, // Convert to 1-based index
                        );

                        EventsDao.updateEvent(updatedEvent);
                        Navigator.pop(context);
                      }
                    },
                    child: Text(
                      'Update Event',
                      style: GoogleFonts.inter(
                        fontWeight: FontWeight.w500,
                        fontSize: 20,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  selectDate() async {
    DateTime? chosenDate = await showDatePicker(
      builder: (context, child) {
        return Theme(
          data: ThemeData(
            colorScheme: ColorScheme.light(
              primary: Color(0xff5669FF),
            ),
          ),
          child: child!,
        );
      },
      context: context,
      initialDate: selectedDate ?? event.date ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(Duration(days: 365)),
    );

    if (chosenDate != null) {
      selectedDate = chosenDate;
      setState(() {});
    }
  }

  selectTime() async {
    TimeOfDay? chosenTime = await showTimePicker(
      context: context,
      initialTime: selectedTime != null 
          ? TimeOfDay.fromDateTime(selectedTime!)
          : TimeOfDay.now(),
    );

    if (chosenTime != null) {
      selectedTime = DateTime(
        selectedDate?.year ?? DateTime.now().year,
        selectedDate?.month ?? DateTime.now().month,
        selectedDate?.day ?? DateTime.now().day,
        chosenTime.hour,
        chosenTime.minute,
      );
      setState(() {});
    }
  }
}