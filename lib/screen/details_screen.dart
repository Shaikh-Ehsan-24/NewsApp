import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
class DetailsScreen extends StatefulWidget {
 final String? image ,title,description,content,author,source;
  const DetailsScreen({super.key,required this.image,
    required this.title,required this.description,
    required this.source,required this.content,required this.author});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {

  late final width = MediaQuery.sizeOf(context).width *1;
  late final height = MediaQuery.sizeOf(context).height*1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
      ),
      body: ListView(
        scrollDirection: Axis.vertical,
        children: [
           CachedNetworkImage(
              height:  height * .30,
                imageUrl:widget.image.toString(),),
            Padding(padding: EdgeInsetsGeometry.only(left: 20),child:
            Text("Title",style: GoogleFonts.lato(fontWeight: FontWeight.bold),)),
     //      SizedBox(height: 20,),
          Padding(padding: EdgeInsetsGeometry.only(left: 20),child: 
            Text(widget.title.toString(),style: GoogleFonts.poppins(fontWeight: FontWeight.bold),),),
          SizedBox(height: 20,),
          Padding(padding: EdgeInsetsGeometry.only(left: 10),child: 
            Text("Description ",style: GoogleFonts.lato(fontWeight: FontWeight.bold),),),
          Padding(padding: EdgeInsetsGeometry.only(left: 10),child:
          Text(widget.description.toString(),style: GoogleFonts.lato(fontWeight: FontWeight.bold),),),
          SizedBox(height: 20,),
          Padding(padding: EdgeInsetsGeometry.only(left: 10),child:
          Text("Content ",style: GoogleFonts.lato(fontWeight: FontWeight.bold),),),
          Padding(padding: EdgeInsetsGeometry.only(left: 10),child:
          Text(widget.content.toString(),style: GoogleFonts.lato(fontWeight: FontWeight.bold),),),
          SizedBox(height: 20,),
          Padding(padding: EdgeInsetsGeometry.only(left: 10),child:
          Text("Source ",style: GoogleFonts.lato(fontWeight: FontWeight.bold),),),
          SizedBox(height: 10,),
          Padding(padding: EdgeInsetsGeometry.only(left: 10),child:
          Text(widget.source.toString(),style: GoogleFonts.lato(fontWeight: FontWeight.bold),),),
          SizedBox(height: 20,),
          Padding(padding: EdgeInsetsGeometry.only(left: 10),child:
          Text("Author",style: GoogleFonts.lato(fontWeight: FontWeight.bold),),),
           SizedBox(height: 10,),
          Padding(padding: EdgeInsetsGeometry.only(left: 10),child:
          Text(widget.author.toString(),style: GoogleFonts.lato(fontWeight: FontWeight.bold),),),
        ],
      ),
    );
  }
}
