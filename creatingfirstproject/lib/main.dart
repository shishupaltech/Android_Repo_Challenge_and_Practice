import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: FirstPage()));
}

class FirstPage extends StatelessWidget {
  final String imageUrl =
      'https://cdn.pixabay.com/photo/2015/04/23/22/00/new-year-background-736885_1280.jpg';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Hero Custom Animation")),
      body: SingleChildScrollView(
        child: Column(
          children: [

            Container(
            decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            ),
            child: Image.network(imageUrl),
            ),
            ClipRRect(
            borderRadius: BorderRadius.circular(30),
            child: Image.network(imageUrl),
            ),
            SizedBox(height: 20,),
            Card(
              elevation: 10,
              shadowColor: Colors.blueGrey,
              color: Colors.white,
              margin: EdgeInsets.all(20),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
                side: BorderSide(color: Colors.blue, width: 2),
              ),
              clipBehavior: Clip.antiAlias,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.network(imageUrl),
                  Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Text(
                      'Beautiful Card',
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20,),
            Divider(height: 10,thickness: 10, radius: BorderRadius.circular(16),endIndent: 10,indent: 10,color: Colors.grey,),
            SizedBox(height: 20,),
            ElevatedButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return AlertDialog(
                      title: Text('Are you sure!'),
                      content: Text('This is the content'),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                          child: Text('No'),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                          child: Text('Yes'),
                        ),
                      ],
                    );
                  },
                );
              },
              child: Text('Show Alert Dialog'),
            ),
            SizedBox(height: 20,),
            ElevatedButton(onPressed: (){
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Row(
                    children: [
                      Icon(Icons.thumb_up, color: Colors.white),
                      SizedBox(width: 8),
                      Text("Saved successfully!"),
                    ],
                  ),
                  duration: Duration(seconds: 5),
                  backgroundColor: Colors.green,
                  elevation: 8,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  behavior: SnackBarBehavior.floating,
                  margin: EdgeInsets.all(16),
                  action: SnackBarAction(
                    label: "UNDO",
                    textColor: Colors.yellow,
                    onPressed: () {
                      print("Undo pressed!");
                    },
                  ),
                  onVisible: () {
                    print("SnackBar appeared!");
                  },
                ),
              );

            }, child: Text('Submit')),

            SizedBox(height: 20,),
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(25),
                clipBehavior: Clip.antiAlias,
                child: Image.network(
                  imageUrl,
                  height: 200,
                  width: 200,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            ClipOval(
              child: Image.network(
                imageUrl,
                width: 150,
                height: 150,
                fit: BoxFit.cover,
              ),
            ),
            ClipOval(
              child: Container(
                width: 200,
                height: 100,
                color: Colors.orange,
              ),
            ),
            ClipPath(
              clipper: TriangleClipper(),
              child: Container(
                color: Colors.teal,
                height: 400,
                width: 200,
              ),
            ),
            GestureDetector(
              onTap: () {
                // Navigator.push(
                //   context,
                //   PageRouteBuilder(
                //     transitionDuration: Duration(milliseconds: 1500),
                //     pageBuilder: (_, __, ___) => SecondPage(imageUrl: imageUrl),
                //     // transitionsBuilder: (_, animation, __, child) {
                //     //   return FadeTransition(
                //     //     opacity: animation,
                //     //     child: child,
                //     //   );
                //     // },
                //     transitionsBuilder: (_, animation, __, child) {
                //       return SlideTransition(
                //         position: Tween<Offset>(
                //           begin: Offset(1, 0), // slide from right
                //           end: Offset.zero,
                //         ).animate(animation),
                //         child: child,
                //       );
                //     },
                //   ),
                // );
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context)=> SecondPage(imageUrl: imageUrl))
                );
              },
              child: Hero(
                tag: 'myImage',
                flightShuttleBuilder:
                    (
                    flightContext,
                    animation,
                    flightDirection,
                    fromHeroContext,
                    toHeroContext,
                    ) {
                  return AnimatedBuilder(
                    animation: animation,
                    builder: (context, child) {
                      return Transform.scale(
                        scale: Tween(
                          begin: 0.2,
                          end: 1.5,
                        ).evaluate(animation),

                        // child: Transform.rotate(
                        //   angle: Tween(
                        //     begin: 0.0,
                        //     end: 4 * 3.1415,
                        //   ).evaluate(animation),
                        //   child: ColorFiltered(
                        //     colorFilter: ColorFilter.mode(
                        //       Color.lerp(
                        //         Colors.red,
                        //         Colors.blue,
                        //         animation.value,
                        //       ) ??
                        //           Colors.red,
                        //       BlendMode.modulate,
                        //     ),
                        //     child: child,
                        //   ),
                        // ),
                      );
                    },
                    child: toHeroContext.widget,
                  );
                },
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.network(imageUrl, width: 150),
                ),
              ),
            ),
           GestureDetector(
             onTap: (){
               Navigator.push(
                 context,
                 MaterialPageRoute(builder: (context)=>SecondPage(imageUrl: imageUrl,))
               );
             },
             child: Hero(
               tag: 'myImage',
               child: ClipRRect(
                 borderRadius: BorderRadius.circular(16),
                 child: Image.network(imageUrl),
               ),
             ),
           ),

          ],
        ),
      ),
    );
  }
}
class TriangleClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.moveTo(size.width / 2, 0);
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => true;
}
class SecondPage extends StatelessWidget {
  final String imageUrl;
  const SecondPage({super.key, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Second Page")),
      body: Center(
        child: Hero(
          tag: 'myImage',
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.network(imageUrl, width: 300),
          ),
        ),
      ),
    );
  }
}
