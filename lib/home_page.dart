import 'package:flutter/material.dart';
import 'package:navigation_exp_450/detail_page.dart';
import 'package:navigation_exp_450/setting_page.dart';

class HomePage extends StatelessWidget {
  List<Map<String, dynamic>> mCategories = [
    {
      "wallpaperUrl": "https://images.pexels.com/photos/799443/pexels-photo-799443.jpeg?_gl=1*17lwrb6*_ga*MjkyNTA0ODU2LjE3MDkyODkyMjI.*_ga_8JE65Q40S6*czE3NjQ0MzYwMDEkbzM5JGcxJHQxNzY0NDM2MDA3JGo1NCRsMCRoMA..",
      "title" : "Road"
    },
    {
      "wallpaperUrl": "https://images.pexels.com/photos/1212487/pexels-photo-1212487.jpeg?_gl=1*1lno7m8*_ga*MjkyNTA0ODU2LjE3MDkyODkyMjI.*_ga_8JE65Q40S6*czE3NjQ0MzYwMDEkbzM5JGcxJHQxNzY0NDM2MDg3JGo2MCRsMCRoMA..",
      "title" : "Flower"
    },
    {
      "wallpaperUrl": "https://images.pexels.com/photos/40465/pexels-photo-40465.jpeg?_gl=1*1h4l1rz*_ga*MjkyNTA0ODU2LjE3MDkyODkyMjI.*_ga_8JE65Q40S6*czE3NjQ0MzYwMDEkbzM5JGcxJHQxNzY0NDM2MDg3JGo2MCRsMCRoMA..",
      "title" : "Water"
    },
    {
      "wallpaperUrl":  "https://images.pexels.com/photos/1257860/pexels-photo-1257860.jpeg?_gl=1*1h4l1rz*_ga*MjkyNTA0ODU2LjE3MDkyODkyMjI.*_ga_8JE65Q40S6*czE3NjQ0MzYwMDEkbzM5JGcxJHQxNzY0NDM2MDg3JGo2MCRsMCRoMA..",
      "title" : "Space"
    },
    {
      "wallpaperUrl":  "https://images.pexels.com/photos/1535162/pexels-photo-1535162.jpeg?_gl=1*1h4l1rz*_ga*MjkyNTA0ODU2LjE3MDkyODkyMjI.*_ga_8JE65Q40S6*czE3NjQ0MzYwMDEkbzM5JGcxJHQxNzY0NDM2MDg3JGo2MCRsMCRoMA..",
      "title" : "Light House"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home'),
        actions: [
          IconButton(
            onPressed: () {
              /*Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => SettingPage()),
              );*/

              Navigator.pushNamed(context, "/setting");
            },
            icon: Icon(Icons.settings),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(11.0),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 300,
            childAspectRatio: 5/3,
            mainAxisSpacing: 11,
            crossAxisSpacing: 11,
          ),
          itemCount: mCategories.length,
          itemBuilder: (_, index) {
            return InkWell(
              onTap: () {
                /*showModalBottomSheet(context: context, builder: (_){
                  return Container(
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: NetworkImage(mCategories[index]["wallpaperUrl"]),
                        fit: BoxFit.cover,
                      ),
                    ),
                  );
                });*/
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailPage(selectedData: mCategories[index]),
                  ),
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(21),
                  image: DecorationImage(
                    image: NetworkImage(mCategories[index]["wallpaperUrl"]),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Align(
                  alignment: Alignment.bottomRight,
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 4.0, right: 7),
                      child: Text(mCategories[index]["title"], style: TextStyle(fontSize: 19, color: Colors.white, fontWeight: FontWeight.bold),),
                    )),
              ),
            );
          },
        ),
      ),
    );
  }
}
