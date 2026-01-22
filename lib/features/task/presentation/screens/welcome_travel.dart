import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class WelcomeTravel extends StatelessWidget {
  const WelcomeTravel({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text(
            'Voyage',
            style: GoogleFonts.montserrat(
              color: Colors.white,
            ),
          ),
          backgroundColor: Colors.green,
          leading: IconButton(onPressed: () {}, icon: Icon(Icons.menu)),
          actions: [
            IconButton(onPressed: () {}, icon: Icon(Icons.bookmark_border))
          ],
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CoverSection(),
              SizedBox(
                height: 20,
              ),
              TitleSection(),
              DescriptionSection(),
              ServiceSection(),
              ImageService(),
              ButtonAction()
            ],
          ),
        ));
  }
}

class CoverSection extends StatelessWidget {
  const CoverSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Image.network(
        'https://img.lonelyplanet.fr/s3fs-public/styles/wide/public/2023-12/cameroun.jpg.webp?itok=vgWciY9K');
  }
}

class TitleSection extends StatelessWidget {
  const TitleSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text(
            'Bienvenue au Cameroun',
            style:
                GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.w800),
          ),
          Text(
            'Réservez votre séjour en Thailande.',
            style: GoogleFonts.montserrat(
                fontSize: 16, fontWeight: FontWeight.w500),
          )
        ],
      ),
    );
  }
}

class DescriptionSection extends StatelessWidget {
  const DescriptionSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Text(
        "Ce pays d'Afrique réserve bien des surprises aux baroudeurs : ses forêts équatoriales et ses réserves naturelles en font Cameroun l'une des destinations africaines favorites des amateurs de nature. Tandis que ses parcs nationaux se prêtent à l'observation de la faune, le mont Cameroun, le plus haut d'Afrique de l'ouest, est apprécié des randonneurs.",
        style: GoogleFonts.montserrat(),
      ),
    );
  }
}

class ServiceSection extends StatelessWidget {
  const ServiceSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Column(
            children: [
              Icon(
                Icons.hotel,
                color: Colors.green,
              ),
              Text(
                'HOTELS',
                style: GoogleFonts.montserrat(color: Colors.green),
              )
            ],
          ),
          Column(
            children: [
              Icon(
                Icons.airplanemode_active,
                color: Colors.green,
              ),
              Text(
                'VOLS',
                style: GoogleFonts.montserrat(color: Colors.green),
              )
            ],
          ),
          Column(
            children: [
              Icon(
                Icons.drive_eta,
                color: Colors.green,
              ),
              Text(
                'VOITURE',
                style: GoogleFonts.montserrat(color: Colors.green),
              )
            ],
          ),
        ],
      ),
    );
  }
}

class ImageService extends StatelessWidget {
  const ImageService({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                'https://img.lonelyplanet.fr/s3fs-public/styles/wide/public/2023-12/cameroun.jpg.webp?itok=vgWciY9K',
                width: 160,
              )),
          ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                'https://img.lonelyplanet.fr/s3fs-public/styles/wide/public/2023-12/cameroun.jpg.webp?itok=vgWciY9K',
                width: 160,
              )),
        ],
      ),
    );
  }
}

class ButtonAction extends StatelessWidget {
  const ButtonAction({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Center(
          child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(backgroundColor: Colors.green,padding: EdgeInsets.symmetric(horizontal: 40, vertical: 10)),
        child: Text(
          'Voir plus de logement',
          style: GoogleFonts.montserrat(
            color: Colors.white,
            
          ),
        ),
      )),
    );
  }
}
