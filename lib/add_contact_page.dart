import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_exp_464/list_provider.dart';

class AddContactPage extends StatelessWidget {
  TextEditingController nameController = TextEditingController();
  TextEditingController mobNoController = TextEditingController();



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add Contact'),
      ),
      body:  Container(
        width: double.infinity,
        padding: EdgeInsets.all(11),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                  hintText: "Enter name here..",
                  labelText: "Name",
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(21)
                  )
              ),
            ),
            SizedBox(
              height: 11,
            ),
            TextField(
              controller: mobNoController,
              decoration: InputDecoration(
                  hintText: "Enter mob no here..",
                  labelText: "MobNo",
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(21)
                  )
              ),
            ),
            SizedBox(
              height: 11,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                OutlinedButton(onPressed: (){
                  context.read<ListProvider>().addContact(
                      name: nameController.text, mobNo: mobNoController.text);
                  Navigator.pop(context);
                }, child: Text('Add')),
                SizedBox(
                  width: 11,
                ),
                OutlinedButton(onPressed: (){
                  Navigator.pop(context);
                }, child: Text('Cancel')),
              ],
            )
          ],
        ),
      ),
    );
  }
}
