import 'package:flutter/material.dart';

const Color grenat = Color(0xFF490D20);
const Color bordeaux = Color(0xFF652237);
const Color vert = Color(0xFF006233);
const Color creme = Color(0xFFF5E9DF);

class Film {
  final String titre;
  final String annee;
  final String genre;
  final String description;
  final String image;

  const Film(
      this.titre,
      this.annee,
      this.genre,
      this.description,
      this.image,
      );
}

const List<Film> films = [
  Film(
    'Casanegra',
    '2008',
    'Drame',
    'Deux amis tentent de changer leur destin dans les rues de Casablanca.',
    'assets/images/casanegra.jpg',
  ),
  Film(
    'Ali Zaoua',
    '2000',
    'Drame',
    'Des enfants des rues de Casablanca vivent une histoire bouleversante d’amitié.',
    'assets/images/ali_zaoua.jpg',
  ),
  Film(
    'Les Chevaux de Dieu',
    '2012',
    'Drame',
    'Le parcours de jeunes issus d’un quartier populaire de Casablanca.',
    'assets/images/chevaux.jpg',
  ),
  Film(
    'Much Loved',
    '2015',
    'Drame',
    'Le quotidien difficile de quatre femmes vivant à Marrakech.',
    'assets/images/much_loved.jpg',
  ),
  Film(
    'Le Bleu du Caftan',
    '2022',
    'Romance',
    'Un artisan et son épouse tiennent une boutique traditionnelle de caftans.',
    'assets/images/caftan.jpg',
  ),
  Film(
    'Marock',
    '2005',
    'Romance',
    'Une histoire d’amour entre deux jeunes dans la ville de Casablanca.',
    'assets/images/marock.jpg',
  ),
];

class FilmsPage extends StatefulWidget {
  const FilmsPage({super.key});

  @override
  State<FilmsPage> createState() => _FilmsPageState();
}

class _FilmsPageState extends State<FilmsPage> {
  String recherche = '';
  String categorie = 'Tous';

  @override
  Widget build(BuildContext context) {

    final filmsFiltres = films.where((film) {
      final titreValide = film.titre
          .toLowerCase()
          .contains(recherche.toLowerCase());

      final categorieValide =
          categorie == 'Tous' || film.genre == categorie;

      return titreValide && categorieValide;
    }).toList();

    return Scaffold(
      backgroundColor: grenat,
      appBar: AppBar(
        backgroundColor: grenat,
        foregroundColor: creme,
        centerTitle: true,
        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '212 MARLIX',
              style: TextStyle(
                color: creme,
                fontSize: 26,
                fontWeight: FontWeight.bold,
                letterSpacing: 3,
              ),
            ),
            SizedBox(width: 10),
            Icon(
              Icons.star,
              color: Color(0xFF39865D),
              size: 30,
            ),
          ],
        ),
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'Le cinéma marocain autrement.',
              style: TextStyle(
                color: creme,
                fontSize: 17,
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
            ),
            child: TextField(
              onChanged: (value) {
                setState(() {
                  recherche = value;
                });
              },
              decoration: InputDecoration(
                hintText: 'Rechercher un film...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: bordeaux,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          const SizedBox(height: 15),

          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
            ),
            child: Wrap(
              spacing: 10,
              children: ['Tous', 'Drame', 'Romance']
                  .map((item) {
                return ChoiceChip(
                  label: Text(item),
                  selected: categorie == item,
                  selectedColor: vert,
                  backgroundColor: bordeaux,
                  onSelected: (value) {
                    setState(() {
                      categorie = item;
                    });
                  },
                );
              }).toList(),
            ),
          ),

          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'À découvrir',
              style: TextStyle(
                color: creme,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          Expanded(
            child: filmsFiltres.isEmpty
                ? const Center(
              child: Text('Aucun film trouvé'),
            )
                : GridView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: filmsFiltres.length,
              gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: 0.62,
              ),
              itemBuilder: (context, index) {

                final film = filmsFiltres[index];

                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            DetailsPage(film: film),
                      ),
                    );
                  },

                  child: Card(
                    color: bordeaux,
                    elevation: 5,
                    clipBehavior: Clip.antiAlias,
                    shape: RoundedRectangleBorder(
                      borderRadius:
                      BorderRadius.circular(18),
                    ),

                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [

                        Expanded(
                          child: Image.asset(
                            film.image,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            errorBuilder:
                                (context, error, stack) {
                              return const Center(
                                child: Icon(
                                  Icons.movie,
                                  size: 60,
                                ),
                              );
                            },
                          ),
                        ),

                        Padding(
                          padding:
                          const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [
                              Text(
                                film.titre,
                                maxLines: 2,
                                overflow:
                                TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: creme,
                                  fontSize: 16,
                                  fontWeight:
                                  FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                '${film.annee} • ${film.genre}',
                                style: const TextStyle(
                                  color: Color(0xFFD9BEC7),
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),

      bottomNavigationBar: Container(
        color: bordeaux,
        padding: const EdgeInsets.all(18),
        child: const Text(
          '★ 100% CINÉMA MAROCAIN ★',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: creme,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
      ),
    );
  }
}

class DetailsPage extends StatelessWidget {

  final Film film;

  const DetailsPage({
    super.key,
    required this.film,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: grenat,
      appBar: AppBar(
        backgroundColor: grenat,
        foregroundColor: creme,
        title: const Text('212 MARLIX'),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: 500,
            ),
            child: Card(
              color: bordeaux,
              clipBehavior: Clip.antiAlias,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(22),
              ),

              child: Column(
                children: [

                  Image.asset(
                    film.image,
                    height: 400,
                    width: double.infinity,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stack) {
                      return const SizedBox(
                        height: 250,
                        child: Center(
                          child: Icon(Icons.movie, size: 70),
                        ),
                      );
                    },
                  ),

                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [

                        Text(
                          film.titre,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: creme,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 15),

                        Chip(
                          backgroundColor: vert,
                          label: Text(
                            '${film.annee} • ${film.genre}',
                          ),
                        ),

                        const SizedBox(height: 20),

                        Text(
                          film.description,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: creme,
                            fontSize: 17,
                            height: 1.6,
                          ),
                        ),

                        const SizedBox(height: 20),

                        ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: vert,
                            foregroundColor: Colors.white,
                          ),
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          icon: const Icon(Icons.arrow_back),
                          label: const Text('Retour aux films'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}