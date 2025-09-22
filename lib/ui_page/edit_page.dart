import 'package:flutter/material.dart';

class EditPage extends StatelessWidget {

  TextEditingController editTitleController = TextEditingController();
  TextEditingController editDisController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Page"),),
      body: Container(
        width: double.infinity,
        child: Expanded(
          child: Card(
            elevation: 4,
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  TextField(
                    controller: editTitleController,
                    minLines: 1,
                    maxLines: 4,
                    decoration: InputDecoration(
                      hint: Text("Title"),
                      label: Text("Title"),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(11),
                        borderSide: BorderSide(width: 2),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(11),
                        borderSide: BorderSide(width: 2 , color: Colors.lightBlue),
                      ),
                    ),
                  ),
                  SizedBox(height: 10,),
                  TextField(
                    controller: editDisController,
                    maxLines: 5,
                    minLines: 4,
                    decoration: InputDecoration(
                      hint: Text("Discription"),
                      label: Text("Discription"),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(11),
                        borderSide: BorderSide(width: 2),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(11),
                        borderSide: BorderSide(width: 2 , color: Colors.lightBlue),
                      ),
                    ),
                  ),
                  SizedBox(height: 30,),

                  ElevatedButton(onPressed: (){
                   /* firestore!.collection("notes").add({
                      "title" : titleController.text,
                      "disc" : disController.text,
                      "created_at" : DateTime.now().millisecondsSinceEpoch,
                    });*/
                  }, child: Text("Save"))

                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
