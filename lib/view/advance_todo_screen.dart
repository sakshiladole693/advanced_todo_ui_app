import 'dart:developer';

import 'package:advance_todo_app/database.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:advance_todo_app/model/advance_todo_model.dart';

class AdvanceToDoScreen extends StatefulWidget {
  const AdvanceToDoScreen({super.key});

  @override
  State<AdvanceToDoScreen> createState() => _AdvanceToDoScreenState();
}

class _AdvanceToDoScreenState extends State<AdvanceToDoScreen> {
  ///CONTROLLERS
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  TextEditingController dateController = TextEditingController();

  List<AdvanceTodoModel> todoList = [];

  ///FOR DATABASE
  @override
  void initState() {
    super.initState();
    getData();
  }

  ///METHOD for the get data from database as app start
  void getData() async {
    List<Map> cardList = await AdvanceTodoDatabase().getAdvancedTodoItems();

    log("CARD LIST DATABASE: $cardList");
    log("CARD LIST Length DATABASE: ${cardList.length}");
    for (var element in cardList) {
      todoList.add(
        AdvanceTodoModel(
          id: element['id'],
          title: element['title'],
          description: element['description'],
          date: element['date'],
        ),
      );
    }
    setState(() {});
    log("CARD LIST Local: $todoList");
    log("CARD LIST Length Local: ${todoList.length}");
  }

  //function for the clear controller
  void clearController() {
    titleController.clear();
    descriptionController.clear();
    dateController.clear();
  }

  //For TASK CARD UI
  // Widget taskCard({required int taskIndex}) {
  //   final toDoIndex = todoList[taskIndex].toString();
  //   return Dismissible(
  //     key: Key(toDoIndex),

  //     // Swipe end → start (right to left)
  //     direction: DismissDirection.endToStart,

  //     background: Container(
  //       // Start to End background (if needed)
  //     ),

  //     secondaryBackground: Container(
  //       padding: const EdgeInsets.symmetric(horizontal: 20),
  //       margin: const EdgeInsets.symmetric(horizontal: 12.5, vertical: 8),
  //       decoration: BoxDecoration(
  //         color: Colors.transparent,
  //         borderRadius: BorderRadius.circular(10),
  //       ),
  //       child: Column(
  //         crossAxisAlignment: CrossAxisAlignment.end,
  //         children: [
  //           Container(
  //             margin: EdgeInsets.all(4),
  //             height: 32,
  //             width: 32,
  //             decoration: BoxDecoration(
  //               borderRadius: BorderRadius.circular(23),
  //               color: Color.fromRGBO(111, 81, 255, 1),
  //               boxShadow: [
  //                 BoxShadow(blurRadius: 8, color: Color.fromRGBO(0, 0, 0, 0.3)),
  //               ],
  //             ),
  //             child: const Icon(Icons.edit, color: Colors.white),
  //           ),
  //           Container(
  //             margin: EdgeInsets.all(4),
  //             height: 32,
  //             width: 32,
  //             decoration: BoxDecoration(
  //               borderRadius: BorderRadius.circular(23),
  //               color: Color.fromRGBO(111, 81, 255, 1),
  //               boxShadow: [
  //                 BoxShadow(blurRadius: 8, color: Color.fromRGBO(0, 0, 0, 0.3)),
  //               ],
  //             ),
  //             child: const Icon(Icons.delete, color: Colors.white),
  //           ),
  //         ],
  //       ),
  //     ),

  //     confirmDismiss: (direction) async {
  //       // Prevent auto-dismiss → we only want to show buttons
  //       if (direction == DismissDirection.endToStart) {
  //         return false; // ❌ Card won’t be removed
  //       }
  //       return false;
  //     },

  //     child: Container(
  //       margin: const EdgeInsets.symmetric(horizontal: 12.5, vertical: 8),
  //       padding: const EdgeInsets.all(10),
  //       decoration: BoxDecoration(
  //         color: Colors.white,
  //         borderRadius: BorderRadius.circular(10),
  //         boxShadow: [
  //           BoxShadow(color: Colors.black.withOpacity(0.16), blurRadius: 12),
  //         ],
  //       ),
  //       child: Row(
  //         crossAxisAlignment: CrossAxisAlignment.start,
  //         children: [
  //           Image.asset(
  //             "assets/images/todo.png",
  //             height: 50,
  //             width: 50,
  //             fit: BoxFit.cover,
  //           ),
  //           const SizedBox(width: 10),
  //           Expanded(
  //             child: Column(
  //               crossAxisAlignment: CrossAxisAlignment.start,
  //               children: [
  //                 Text(
  //                   todoList[taskIndex].title,
  //                   style: GoogleFonts.quicksand(
  //                     fontWeight: FontWeight.bold,
  //                     fontSize: 14,
  //                   ),
  //                 ),
  //                 const SizedBox(height: 5),
  //                 Text(
  //                   todoList[taskIndex].description,
  //                   style: GoogleFonts.quicksand(
  //                     fontSize: 12,
  //                     fontWeight: FontWeight.w500,
  //                   ),
  //                 ),
  //                 const SizedBox(height: 5),
  //                 Text(
  //                   todoList[taskIndex].date,
  //                   style: GoogleFonts.quicksand(
  //                     fontWeight: FontWeight.w500,
  //                     fontSize: 10,
  //                   ),
  //                 ),
  //               ],
  //             ),
  //           ),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  Widget taskCard({required int taskIndex}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12.5, vertical: 8),
      child: Slidable(
        key: ValueKey(todoList[taskIndex].title),

        // Swipe end → start
        endActionPane: ActionPane(
          motion: const DrawerMotion(),
          extentRatio: 0.35,
          children: [
            Expanded(
              child: GestureDetector(
                onTap: () {
                  titleController.text = todoList[taskIndex].title;
                  descriptionController.text = todoList[taskIndex].description;
                  dateController.text = todoList[taskIndex].date;
                  addBottomSheet(true, todoList[taskIndex]);
                },
                child: Container(
                  height: 32,
                  width: 32,
                  margin: const EdgeInsets.symmetric(horizontal: 5),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.deepPurple,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 6,
                        offset: Offset(2, 2),
                      ),
                    ],
                  ),
                  child: const Icon(Icons.edit, color: Colors.white),
                ),
              ),
            ),
            Expanded(
              child: GestureDetector(
                onTap: () {
                  int id = todoList[taskIndex].id;
                  todoList.removeAt(taskIndex);
                  AdvanceTodoDatabase().deleteAdvancedTodoItems(id);
                  setState(() {});
                },
                child: Container(
                  height: 32,
                  width: 32,
                  margin: const EdgeInsets.symmetric(horizontal: 5),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.red,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 6,
                        offset: Offset(2, 2),
                      ),
                    ],
                  ),
                  child: const Icon(Icons.delete, color: Colors.white),
                ),
              ),
            ),
          ],
        ),

        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(color: Color.fromRGBO(0, 0, 0, 0.16), blurRadius: 12),
            ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(
                "assets/images/todo.png",
                height: 50,
                width: 50,
                fit: BoxFit.cover,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      todoList[taskIndex].title,
                      style: GoogleFonts.quicksand(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      todoList[taskIndex].description,
                      style: GoogleFonts.quicksand(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      todoList[taskIndex].date,
                      style: GoogleFonts.quicksand(
                        fontWeight: FontWeight.w500,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  ///SUBMIT BUTTON CODE
  submit(bool doEdit, [AdvanceTodoModel? obj]) {
    if (titleController.text.isNotEmpty &&
        descriptionController.text.isNotEmpty &&
        dateController.text.isNotEmpty) {
      if (doEdit) {
        ///EDIT LOCAL
        obj!.title = titleController.text.trim();
        obj.description = descriptionController.text.trim();
        obj.date = dateController.text.trim();

        ///EDIT Database
        Map<String, dynamic> mapObj = {
          'id': obj.id,
          'title': obj.title,
          'description': obj.description,
          'date': obj.date,
        };
        AdvanceTodoDatabase().updateAdvancedTodoItems(mapObj);
      } else {
        ///ADD LOCAL
        todoList.add(
          AdvanceTodoModel(
            title: titleController.text.trim(),
            description: descriptionController.text.trim(),
            date: dateController.text.trim(),
          ),
        );

        ///ADD Database
        Map<String, dynamic> mapObj = {
          'title': titleController.text.trim(),
          'description': descriptionController.text.trim(),
          'date': dateController.text.trim(),
        };
        AdvanceTodoDatabase().insertAdvancedTodoItems(mapObj);
      }
      clearController();
      setState(() {});
    } else {
      // log("Data not added");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Please fill all fields",
            style: GoogleFonts.quicksand(
              fontWeight: FontWeight.w500,
              fontSize: 16,
            ),
          ),
        ),
      );
    }
    Navigator.of(context).pop();
  }

  ///FOR THE BOTTOMSHEET
  addBottomSheet(bool doEdit, [AdvanceTodoModel? obj]) {
    return showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      builder: (BuildContext context) {
        return Padding(
          padding: MediaQuery.of(context).viewInsets,
          child: Container(
            padding: EdgeInsets.all(15.0),
            width: MediaQuery.of(context).size.width,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Text(
                    doEdit ? "Edit To-Do" : "Create To-Do",
                    style: GoogleFonts.quicksand(
                      fontWeight: FontWeight.w600,
                      fontSize: 22,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                //Title Textfeild
                Text(
                  "Title",
                  style: GoogleFonts.quicksand(
                    fontWeight: FontWeight.w400,
                    fontSize: 11,
                    color: Color.fromRGBO(111, 81, 255, 1),
                  ),
                ),
                const SizedBox(height: 5),
                SizedBox(
                  height: 40,
                  child: TextField(
                    controller: titleController,
                    //common function for the input decoration with positional parameter for hint and named for suffix icon
                    decoration: buildInputDecoration("Enter Your Title"),
                  ),
                ),
                const SizedBox(height: 10),

                //Description Textfeild
                Text(
                  "Description",
                  style: GoogleFonts.quicksand(
                    fontWeight: FontWeight.w400,
                    fontSize: 11,
                    fontStyle: FontStyle.normal,
                    color: Color.fromRGBO(111, 81, 255, 1),
                  ),
                ),
                const SizedBox(height: 5),
                SizedBox(
                  height: 72,
                  child: TextField(
                    maxLines: 3,
                    controller: descriptionController,
                    //common function for the input decoration with positional parameter for hint and named for suffix icon
                    decoration: buildInputDecoration("Description"),
                  ),
                ),
                const SizedBox(height: 10),

                //Date Textfeild
                Text(
                  "Date",
                  style: GoogleFonts.quicksand(
                    fontWeight: FontWeight.w400,
                    fontSize: 11,
                    fontStyle: FontStyle.normal,
                    color: Color.fromRGBO(111, 81, 255, 1),
                  ),
                ),
                const SizedBox(height: 5),
                SizedBox(
                  height: 40,
                  child: TextField(
                    controller: dateController,
                    readOnly: true,
                    //common function for the input decoration with positional parameter for hint and named for suffix icon
                    decoration: buildInputDecoration(
                      "Select Date",
                      suffix: Icon(
                        Icons.calendar_month_rounded,
                        color: Colors.grey,
                      ),
                    ),
                    //for Picking Date
                    onTap: () async {
                      DateTime? datePicked = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime(2025),
                        lastDate: DateTime(2030),
                      );
                      if (datePicked != null) {
                        String formattedDate = DateFormat(
                          'dd-MM-yyyy',
                        ).format(datePicked);
                        setState(() {
                          dateController.text = formattedDate;
                        });
                      }
                    },
                  ),
                ),
                SizedBox(height: 5),

                ///SUBMIT BUTTON
                Padding(
                  padding: const EdgeInsets.all(15),
                  child: SizedBox(
                    width: 300,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color.fromRGBO(111, 81, 255, 1),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () {
                        if (doEdit) {
                          submit(true, obj);
                        } else {
                          submit(false);
                        }
                      },
                      child: Text(
                        "Submit",
                        style: GoogleFonts.inter(
                          fontWeight: FontWeight.w700,
                          fontSize: 20,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  ///for input decoration of textfeild
  InputDecoration buildInputDecoration(String hint, {Widget? suffix}) {
    return InputDecoration(
      hint: Text(hint, style: TextStyle(color: Colors.grey, fontSize: 15)),
      suffixIcon: suffix,
      border: OutlineInputBorder(),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(5),
        borderSide: const BorderSide(
          color: Color.fromRGBO(111, 81, 255, 1),
          width: 0.5,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(111, 81, 255, 1),

      ///BODY For App
      body: Stack(
        children: [
          Positioned(
            top: 45,
            left: 30,
            child: Text(
              "Good Morning",
              style: GoogleFonts.quicksand(
                fontSize: 22,
                fontWeight: FontWeight.w400,
                color: Colors.white,
              ),
            ),
          ),
          Positioned(
            top: 72,
            left: 30,
            child: Text(
              "Aasawari",
              style: GoogleFonts.quicksand(
                fontSize: 30,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
          Positioned(
            top: 151,
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 20, horizontal: 121),
              decoration: BoxDecoration(
                color: Color.fromRGBO(217, 217, 217, 1),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40),
                ),
              ),
              child: Text(
                "CREATE TO DO LIST",
                style: GoogleFonts.quicksand(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                ),
              ),
            ),
          ),
          Positioned(
            top: 203,
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40),
                ),
              ),
              child: ListView.builder(
                itemCount: todoList.length,
                itemBuilder: (context, index) {
                  return taskCard(taskIndex: index);
                },
              ),
            ),
          ),
        ],
      ),

      ///FLOATING ACTION BUTTON FOR BOTTOMSHEET
      floatingActionButton: GestureDetector(
        onTap: () => addBottomSheet(false),
        child: Container(
          height: 46,
          width: 46,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(23),
            color: Color.fromRGBO(111, 81, 255, 1),
            boxShadow: [
              BoxShadow(blurRadius: 8, color: Color.fromRGBO(0, 0, 0, 0.3)),
            ],
          ),
          child: Icon(Icons.add, size: 38, color: Colors.white),
        ),
      ),
    );
  }
}
