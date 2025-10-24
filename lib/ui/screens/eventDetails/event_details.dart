import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently_c16/database/model/event.dart';
import 'package:evently_c16/ui/screens/editEvent/edit_event.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class EventDetails extends StatefulWidget {
  static const String routeName = 'EventDetails';
  const EventDetails({super.key});

  @override
  State<EventDetails> createState() => _EventDetailsState();
}

class _EventDetailsState extends State<EventDetails> {
  @override
  Widget build(BuildContext context) {
    var eventId = ModalRoute.of(context)!.settings.arguments as String;

    return StreamBuilder<DocumentSnapshot>(
      stream:
      FirebaseFirestore.instance
          .collection('events')
          .doc(eventId)
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Scaffold(
            body: Center(
              child: CircularProgressIndicator(color: Color(0xff5669FF)),
            ),
          );
        }

        if (snapshot.hasError) {
          return Scaffold(body: Center(child: Text('Something went wrong')));
        }

        if (!snapshot.hasData ||
            snapshot.data == null ||
            !snapshot.data!.exists) {
          return Scaffold(body: Center(child: Text('Event not found')));
        }

        var eventModel = Event.fromMap(snapshot.data!.data() as Map<String, dynamic>?);

        String formattedDate = '';
        String formattedTime = '';
        
        if (eventModel.date != null) {
          formattedDate = DateFormat('dd MMMM yyyy').format(eventModel.date!);
        }
        
        if (eventModel.time != null) {
          formattedTime = DateFormat('HH:mm').format(eventModel.time!);
        }

        return Scaffold(
          appBar: AppBar(
            title: Text(
              'Event Details',
              style: TextStyle(
                color: Color(0xff5669FF),
                fontWeight: FontWeight.w400,
              ),
            ),
            iconTheme: IconThemeData(color: Color(0xff5669FF)),
            actions: [
              IconButton(
                onPressed: () {
                  Navigator.pushNamed(
                    context,
                    EditEvent.routeName,
                    arguments: eventModel,
                  );
                },
                icon: Icon(Icons.edit, color: Color(0xff5669FF), size: 24),
              ),
              IconButton(
                onPressed: () {
                  FirebaseFirestore.instance
                      .collection('events')
                      .doc(eventId)
                      .delete();

                  Navigator.pop(context);
                },
                icon: Icon(Icons.delete, color: Color(0xffFF5659), size: 24),
              ),
            ],
          ),

          body: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadiusGeometry.circular(16),
                    child: Image.asset(
                      eventModel.getCategoryImage(),
                      fit: BoxFit.cover,
                      height: 200,
                      width: double.infinity,
                    ),
                  ),
                  SizedBox(height: 16),
                  Text(
                    eventModel.title ?? 'No Title',
                    style: GoogleFonts.inter(
                      color: Color(0xff5669FF),
                      fontSize: 24,
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  SizedBox(height: 16),

                  Container(
                    height: 66,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Color(0xff5669FF)),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Container(
                            height: 48,
                            width: 48,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: Color(0xff5669FF),
                            ),
                            child: Icon(
                              Icons.calendar_month_outlined,
                              color: Colors.white,
                              size: 24,
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 8),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  formattedDate,
                                  style: GoogleFonts.inter(
                                    color: Color(0xff5669FF),
                                    fontWeight: FontWeight.w500,
                                    fontSize: 16,
                                  ),
                                ),
                                Text(
                                  formattedTime,
                                  style: GoogleFonts.inter(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 16),

                  Container(
                    height: 66,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Color(0xff5669FF)),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Container(
                            height: 48,
                            width: 48,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: Color(0xff5669FF),
                            ),
                            child: Icon(
                              Icons.my_location_outlined,
                              color: Colors.white,
                              size: 24,
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 8),
                            child: Text(
                              'Cairo , Egypt',
                              style: GoogleFonts.inter(
                                color: Color(0xff5669FF),
                                fontWeight: FontWeight.w500,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 16),
                  Container(
                    height: 361,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Color(0xff5669FF)),
                    ),

                    child: Center(child: Text('Map')),
                  ),
                  SizedBox(height: 16),

                  Text(
                    'Description',
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  SizedBox(height: 8),

                  Text(
                    eventModel.desc ?? 'No Description',
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}