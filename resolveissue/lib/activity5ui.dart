import 'package:flutter/material.dart';
import 'package:resolveissue/navigation.dart';
void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BK Style Drawer + BottomNav',
      theme: ThemeData(fontFamily: 'Roboto', primarySwatch: Colors.brown),
      debugShowCheckedModeBanner: false,
      home: FlutterForm(),
    );
  }
}
class FlutterForm extends StatefulWidget {
  const FlutterForm({super.key});

  @override
  State<FlutterForm> createState() => _FlutterFormState();
}

class _FlutterFormState extends State<FlutterForm> {
  final _formKey = GlobalKey<FormState>();
  double _rating = 20;
  String? _selectedvalue;
  final List<String> _categores=['Category 1','Category 2','Category 3'];
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _feedbackController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Flutter Form"),
        elevation: 0,
        leading: IconButton(onPressed: ()=>Navigator.pop(context), icon: Icon(Icons.close))
        ,centerTitle: true,
      ),

      body:Padding(
        padding: EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nameController,
                maxLines: 1,
                decoration: InputDecoration(
                    hintText: 'Name',
                    filled: true,
                    fillColor: Colors.grey[200],
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none
                    )
                ),
                validator: (value)=>value==null || value.isEmpty?'Enter your name':null,
              ),
              SizedBox(height: 15,),
              TextFormField(
                controller: _emailController,
                maxLines: 1,
                decoration: InputDecoration(
                    hintText: 'Email',
                    filled: true,
                    fillColor: Colors.grey[200],
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none
                    )
                ),
                validator: (value)=>value==null || value.isEmpty?'Enter your name':null,
              ),
              SizedBox(height: 15,),
              TextFormField(
                controller: _feedbackController,
                maxLines: 5,
                decoration: InputDecoration(
                    hintText: 'Feedback',
                    filled: true,
                    fillColor: Colors.grey[200],
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none
                    )
                ),
                validator: (value)=>value==null || value.isEmpty?'Enter your name':null,
              ),
              Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children:
                  [Text("Rate your experience",style: TextStyle(fontSize:20 )),Text(_rating.round().toString(),style: TextStyle(fontSize: 20),)]),
              Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                        child:Slider(
                            value: _rating,
                            min:0,
                            max:100,
                            divisions: 5,
                            label: _rating.round().toString(),
                            onChanged: (value){
                              setState(() {
                                _rating=value;
                              });
                            }
                        )
                    ),

                  ]
              ),
              SizedBox(height: 15,),
              DropdownButtonFormField<String>(
                value:_selectedvalue,
                hint: Text("Select a category"),
                items: _categores.map((String category){
                  return DropdownMenuItem(
                      value: category,
                      child: Text(category)
                  );
                }).toList(),
                onChanged: (value){
                  setState(() {
                    _selectedvalue=value;
                  });
                },
                decoration: InputDecoration(

                  filled: true,
                  fillColor: Colors.grey[200],
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none
                  ),
                ),
                validator: (value)=>value==null || value.isEmpty?'Select a category':null,

              ),
              SizedBox(height: 24,),
              SizedBox(
                height: 50,
                width: double.infinity,
                child: ElevatedButton(
                    onPressed: () {
                      if(_formKey.currentState!.validate()){
                        _showSubmittedData(context);
                      }
                      // if (_formKey.currentState!.validate()) {
                      // _showSubmittedData(context);
                      // }
                    },
                    child:Text('Submit')),
              )

            ],
          ),
        ),
      ) ,
    );
  }
  void _showSubmittedData(BuildContext context) {
    showDialog(context: context, builder: (context)=>AlertDialog(
      title: Text('Submitted Data'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Name: ${_nameController.text}'),
          Text('Email: ${_emailController.text}'),
          Text('Feedback: ${_feedbackController.text}'),
          Text("Ratting : ${_rating.round()}"),
          Text("Category : ${_selectedvalue?? "Not selected"}"),


        ],
      ),
      actions: [
        TextButton(
            onPressed: ()=>Navigator.pop(context),
            child: Text('Okay')
        ),
      ],
    ));
  }


}

