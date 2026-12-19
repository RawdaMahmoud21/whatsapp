import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(Whatsapp());
}

class Whatsapp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Whatsapp',
      home: ChatPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}


class ChatPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff181818),
      appBar: AppBar(
        backgroundColor: Color(0xff168C4B),
        foregroundColor: Colors.white,
      
        leading: IconButton(
          onPressed: () {
            HapticFeedback.vibrate();
          },
          icon: Icon(Icons.arrow_back),
        ),

        title: Row( spacing: 8,
          children: [
            CircleAvatar(
              backgroundImage: AssetImage('assets/images/neo.jpg'),
              radius: 20,
            ),

            Text('Rawda'),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {
              HapticFeedback.vibrate();
            },
            icon: Icon(Icons.call_outlined),
          ),
          IconButton(
            onPressed: () {
              HapticFeedback.vibrate();
            },
            icon: Icon(Icons.videocam_outlined),
          ),
          IconButton(
            onPressed: () {
              HapticFeedback.vibrate();
            },
            icon: Icon(Icons.more_vert),
          ),
        ],
      ),
   body:Stack(
    children: [ Container(
      width : double.infinity,height: double.infinity, 
      child: Image.asset('assets/images/image_17.png',
      fit: BoxFit.cover,)
    ),
    Column(
      children: [
       Expanded(child: SingleChildScrollView(
        child: Column(
          children: [
             MessageBubble(text: 'Hi!', isMe: true),
             MessageBubble(text: 'Hi!', isMe: false),
             MessageBubble(text: 'Look Here , we wanna go there next monday', isMe: true),
             ImageBubble(imagePath: 'assets/images/images.jpg', isMe: true),
             MessageBubble(text: 'Ok , i am in it', isMe: false),
             MessageBubble(text: 'where ?', isMe: false),
             MessageBubble(text: 'we can meet before 7 and go there together', isMe: true),
             MessageBubble(text: 'if you do not mind', isMe: true),
             MessageBubble(text: 'done', isMe: false),
            ],
        ),
       ),
       ),
       Row(
        children: [
          Expanded(child: TextField(
            style: TextStyle(
              color: Colors.white,
              ),
            decoration: InputDecoration(
              hintText:'Type a Message ....',
              hintStyle: TextStyle(color: Colors.white70),
              enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: BorderSide(color: Color(0xff168C4B)),
              ),
              focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: BorderSide(color: Color(0xff168C4B)),
              ),

           prefixIcon: Icon(Icons.camera_alt_outlined, color: Colors.white),
           suffixIcon: Icon(Icons.send_outlined, color: Colors.white),
            ),
          )
          ),
          
          SizedBox(width: 8),
           CircleAvatar(
            radius: 25,
            backgroundColor: Color(0xff168C4B),
            child: Icon(Icons.mic , color: Colors.white,),
          )
        ],
       ),
        
      ],
  
),
    ],
    ),
   



    );
  }
}

class MessageBubble extends StatelessWidget {
  final String text;
  final bool isMe;
  const MessageBubble({super.key, required this.text, required this.isMe});
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isMe ? Alignment.centerLeft : Alignment.centerRight,
      child: Container(
      margin: EdgeInsets.all(8),
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color:isMe ? Color(0xff168C4B) : Color(0xff232D36),
          borderRadius: BorderRadius.only(
            topLeft: isMe ? Radius.zero :Radius.circular(16),
            topRight: isMe ? Radius.circular(16) : Radius.zero,
            bottomLeft: Radius.circular(16),
            bottomRight: Radius.circular(16),
          ),
      ),
       child: Text(
          text,
          style: TextStyle(color: Colors.white, fontSize: 16),
        ),

    ),
    );
  }
}
class ImageBubble extends StatelessWidget{

  final String imagePath;
  final bool isMe;
  const ImageBubble({super.key, required this.imagePath, required this.isMe});

  @override
  Widget build(BuildContext context) {
   return Align(
    alignment: isMe ? Alignment.centerLeft : Alignment.centerRight,
    child: Container(
      margin: EdgeInsets.all(8),
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: isMe ? Color(0xff168C4B) : Color(0xff232D36),
        borderRadius: BorderRadius.only(
            topLeft: isMe ? Radius.zero :  Radius.circular(16),
            topRight: isMe ? Radius.circular(16) : Radius.zero,
            bottomLeft: Radius.circular(16),
            bottomRight: Radius.circular(16),
          ), 
      ),
   child: ClipRRect(
     borderRadius: BorderRadius.circular(12),
          child: Image.asset(imagePath, width: 250),
   ),
    ),
   );
  }
  

}



