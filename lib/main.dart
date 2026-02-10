import 'package:flutter/material.dart';

void main() {
  runApp(const NehemieCV());  // ✅ Point-virgule correct
}  // ✅ Accolade fermante ajoutée

class NehemieCV extends StatelessWidget {  // ✅ W majuscule à Widget
  const NehemieCV({super.key});  // ✅ Accolade au lieu de deux-points

  @override
  Widget build(BuildContext context) {  // ✅ W majuscule et BuildContext
    return MaterialApp(
      home: PageAccueil(),
    );
  }
}

class PageAccueil extends StatelessWidget {
  const PageAccueil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('CV De Nehemie'),
      ),
      body: SingleChildScrollView(  
        child: Padding(
          padding: EdgeInsets.all(16), 
          child: Column(
            children: [
             
              Text(
                'Oscar',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              Text(
                'Ingénieur en Sciences Informatiques',
                style: TextStyle(fontSize: 18, color: Colors.grey[600]),
              ),
              SizedBox(height: 20), 
              
              // Section 2 : Profil
              Card(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Text("Passionné de l'automatisation et la data"),
                ),
              ),
              SizedBox(height: 20),
              
              // Section 3 : Titre de section
              Text(
                "Formation et Expériences",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),  
              ),
              SizedBox(height: 10),  
              
              // Section 4 : Formation
              ListTile(
                  
                title: Text('ESIH - 2022 @ 2024'),  
                subtitle: Text('Master en Sciences Informatiques'),
              ),
              
              // Section 5 : Expérience
              ListTile(
                
                title: Text('Dash - Août @ Septembre 2025'),  
                subtitle: Text('Stage en POS'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}