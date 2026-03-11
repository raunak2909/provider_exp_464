import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_exp_464/add_contact_page.dart';
import 'package:provider_exp_464/list_provider.dart';

class ListPage extends StatefulWidget {
  @override
  State<ListPage> createState() => _ListPageState();
}

class _ListPageState extends State<ListPage> {
  TextEditingController nameController = TextEditingController();

  TextEditingController mobNoController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('List Page')),
      body: Consumer<ListProvider>(
        builder: (ctx, provider, child) {
          List<Map<String, dynamic>> mContacts = provider.getContactList();
          return mContacts.isNotEmpty
              ? ListView.builder(
                  itemCount: mContacts.length,
                  itemBuilder: (_, index) {
                    return ListTile(
                      title: Text(mContacts[index]["name"]),
                      subtitle: Text(mContacts[index]["mobNo"]),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            onPressed: () {
                              nameController.text = mContacts[index]["name"];
                              mobNoController.text = mContacts[index]["mobNo"];
                              showModalBottomSheet(
                                context: context,
                                builder: (_) {
                                  return Container(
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
                                              borderRadius:
                                                  BorderRadius.circular(21),
                                            ),
                                          ),
                                        ),
                                        SizedBox(height: 11),
                                        TextField(
                                          controller: mobNoController,
                                          decoration: InputDecoration(
                                            hintText: "Enter mob no here..",
                                            labelText: "MobNo",
                                            border: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(21),
                                            ),
                                          ),
                                        ),
                                        SizedBox(height: 11),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          children: [
                                            OutlinedButton(
                                              onPressed: () {
                                                context
                                                    .read<ListProvider>()
                                                    .updateContact(
                                                      updName:
                                                          nameController.text,
                                                      updMobNo:
                                                          mobNoController.text,
                                                      index: index,
                                                    );
                                                Navigator.pop(context);
                                              },
                                              child: Text('Update'),
                                            ),
                                            SizedBox(width: 11),
                                            OutlinedButton(
                                              onPressed: () {
                                                Navigator.pop(context);
                                              },
                                              child: Text('Cancel'),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              );
                            },
                            icon: Icon(Icons.edit),
                          ),
                          IconButton(
                            onPressed: () {
                              context.read<ListProvider>().deleteContact(index: index);
                            },
                            icon: Icon(Icons.delete, color: Colors.red),
                          ),
                        ],
                      ),
                    );
                  },
                )
              : Center(child: Text('No Contact yet!!'));
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddContactPage()),
          );
        },
        child: Text('+'),
      ),
    );
  }
}
