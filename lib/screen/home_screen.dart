import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news_app/screen/details_screen.dart';

import '../model/Categories.dart';
import '../view_model/news_view_model.dart';
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {


  NewsViewModel newsViewModel = NewsViewModel();
  late final width = MediaQuery.sizeOf(context).width *1;
  late final height = MediaQuery.sizeOf(context).height*1;

  String? category = "health";

  List<String> btncategory = ["Health","Entertainment","Sport","Business","Technology"];


  @override
  Widget build(BuildContext context) {
    return Scaffold(

        appBar: AppBar(
          title: Text("News App",style: GoogleFonts.poppins(),),
          backgroundColor: Colors.transparent,
        ),
        body: Padding(padding: EdgeInsets.symmetric(horizontal: 10),child: Column(
          children: [
            SizedBox(
              height: 50,
              child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: btncategory.length,
                  itemBuilder: (context,index){
                    return InkWell(  onTap: (){
                      category = btncategory[index];
                      setState(() {

                      });
                    }, child: Padding(padding: EdgeInsets.only(right: 10),child: Container(
                        decoration: BoxDecoration(
                            color: category == btncategory[index]? Colors.blue : Colors.grey ,
                            borderRadius: BorderRadius.circular(20)
                        ),
                        child: Padding(padding: EdgeInsets.symmetric(horizontal: 12),child: Center(child: Text(btncategory[index].toString(),style: GoogleFonts.poppins(color: Colors.white),),)))));
                  }),
            ),
            SizedBox(height: 20,),
              Expanded(child:FutureBuilder<Categories>(
                future: newsViewModel.getcategory(category),
                builder: (context,snapshot){
                  if(snapshot.connectionState == ConnectionState.waiting){
                    return Center(
                      child: SpinKitCircle(
                        color: Colors.blue,
                        size: 50,
                      ),
                    );
                  }else{
                    return ListView.builder(
                        itemCount: snapshot.data!.articles!.length,
                        scrollDirection: Axis.vertical,
                        itemBuilder: (context,index){
                          return InkWell(onTap: (){
                            Navigator.push(context, MaterialPageRoute(builder: (context)=>DetailsScreen(
                                image: snapshot.data!.articles![index].urlToImage.toString(),
                                title: snapshot.data!.articles![index].title.toString(),
                                description: snapshot.data!.articles![index].description.toString(),
                                source: snapshot.data!.articles![index].source.toString(),
                                content: snapshot.data!.articles![index].content.toString(),
                                author: snapshot.data!.articles![index].author.toString())));
                          },    child:  Row(children: [ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child:  CachedNetworkImage(
                              imageUrl: snapshot.data!.articles![index].urlToImage.toString() ,
                              placeholder: (context,uri) => SpinKitCircle(color: Colors.blue,),
                              errorWidget: (context,uri,error)=>Icon(Icons.error,color: Colors.red,),
                              height:  height * .1,
                              width:  width * .3,),
                          ),
                            Expanded(child: SizedBox(child: Column(children: [Text(snapshot.data!.articles![index].title.toString() , maxLines: 5,),
                              Row(children: [Text(snapshot.data!.articles![index].source!.name.toString())],)],),))]));
                        });
                  }
                }))
              ],
        ),
        )






    );

  }
}
