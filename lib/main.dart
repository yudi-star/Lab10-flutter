import 'package:flutter/material.dart';

void main() {
  runApp(const NetflixApp());
}

class NetflixApp extends StatelessWidget {
  const NetflixApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Netflix',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.black,
        brightness: Brightness.dark,
      ),
      home: const NetflixHomePage(),
    );
  }
}

class NetflixHomePage extends StatelessWidget {
  const NetflixHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeroSection(context),
            Container(
              height: 8,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black,
                    const Color(0xFF1a1a2e),
                    const Color(0xFF16213e),
                  ],
                ),
              ),
            ),
            _buildTrendingSection(),
            const Divider(color: Color(0xFF222222), thickness: 8),
            _buildReasonsSection(context),
            const Divider(color: Color(0xFF222222), thickness: 8),
            _buildFAQSection(),
            _buildFooterEmailSection(context),
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  Widget _buildEmailInputWidget(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    if (screenWidth < 720) {
      return Column(
        children: [
          Container(
            width: double.infinity,
            height: 56,
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.7),
              borderRadius: BorderRadius.circular(4),
              border: Border.all(
                color: Colors.white.withOpacity(0.5),
              ),
            ),
            child: const TextField(
              decoration: InputDecoration(
                hintText: 'Email',
                hintStyle: TextStyle(
                  color: Colors.white60,
                  fontFamily: 'Open Sans',
                ),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
                ),
              ),
              style: TextStyle(
                color: Colors.white,
                fontFamily: 'Open Sans',
                fontSize: 16,
              ),
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFE50914),
              minimumSize: const Size(200, 56),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Comenzar',
                  style: TextStyle(
                    fontFamily: 'Open Sans',
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(width: 8),
                Icon(Icons.chevron_right, size: 28),
              ],
            ),
          ),
        ],
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          width: 380,
          height: 56,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.7),
              borderRadius: BorderRadius.circular(4),
              border: Border.all(
                color: Colors.white.withOpacity(0.5),
              ),
            ),
            child: const TextField(
              decoration: InputDecoration(
                hintText: 'Email',
                hintStyle: TextStyle(
                  color: Colors.white60,
                  fontFamily: 'Open Sans',
                ),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
                ),
              ),
              style: TextStyle(
                color: Colors.white,
                fontFamily: 'Open Sans',
                fontSize: 16,
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFE50914),
            minimumSize: const Size(200, 56),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Comenzar',
                style: TextStyle(
                  fontFamily: 'Open Sans',
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(width: 8),
              Icon(Icons.chevron_right, size: 28),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildHeroSection(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: 750,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/herobaner.jpg'),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Container(
          height: 750,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.black.withOpacity(0.8),
                Colors.black.withOpacity(0.6),
                Colors.black.withOpacity(0.9),
                Colors.black,
              ],
            ),
          ),
        ),
        SizedBox(
          height: 750,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'NETFLIX',
                      style: TextStyle(
                        fontFamily: 'Bebas Neue',
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFE50914),
                        letterSpacing: 3,
                      ),
                    ),
                    Flexible(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Flexible(
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.white30),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: const Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.language, size: 16),
                                  SizedBox(width: 4),
                                  Text(
                                    'Español',
                                    style: TextStyle(
                                      fontFamily: 'Open Sans',
                                      fontSize: 14,
                                    ),
                                  ),
                                  Icon(Icons.arrow_drop_down, size: 20),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFE50914),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 8,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                            child: const Text(
                              'Iniciar sesión',
                              style: TextStyle(
                                fontFamily: 'Open Sans',
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30.0),
                child: Column(
                  children: [
                    const Text(
                      'Películas y series ilimitadas y mucho más',
                      style: TextStyle(
                        fontFamily: 'Bebas Neue',
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        height: 1.1,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'A partir de S/ 28.90. Cancela cuando quieras.',
                      style: TextStyle(
                        fontFamily: 'Open Sans',
                        fontSize: 20,
                        color: Colors.white,
                        fontWeight: FontWeight.w400,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 30),
                    const Text(
                      '¿Quieres ver Netflix ya? Ingresa tu email para crear una cuenta o reiniciar tu membresía de Netflix.',
                      style: TextStyle(
                        fontFamily: 'Open Sans',
                        fontSize: 18,
                        color: Colors.white,
                        fontWeight: FontWeight.w400,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    _buildEmailInputWidget(context),
                  ],
                ),
              ),
              const Spacer(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTrendingSection() {
    final movies = [
      {
        'imageUrl': 'https://es.web.img2.acsta.net/c_310_420/img/7a/01/7a01c025912d40b909ac92b892f8259b.jpg',
      },
      {
        'imageUrl': 'https://occ-0-8407-2219.1.nflxso.net/dnm/api/v6/6AYY37jfdO6hpXcMjf9Yu5cnmO0/AAAABURj5IDk5oCinFriJlxNjIrooPk24OeaNy-KHh3RAkpL5dpQ7MUzboD2AFpyMgWR-XElhv9Fsgd2W5ISE-Z3eXYMjU2D7vk0TW1J.jpg?r=588',
      },
      {
        'imageUrl': 'https://static.wikia.nocookie.net/doblaje/images/e/e9/Poster_Kpop.jpg',
        'imagePath': 'assets/images/guerreras.jpeg'
      },
      {
        'imageUrl': 'https://mysnoticias.com/u/fotografias/m/2023/11/26/f1280x720-176165_317033_5050.jpg',
        'imagePath': 'assets/images/sueños.jpg'
      },
      {
        'imageUrl': 'https://m.media-amazon.com/images/M/MV5BNTRlMzI4MDItZDJiNS00YmNmLWE1MmQtNjZjYTVhNDdmYjQ1XkEyXkFqcGc@._V1_.jpg',
      },
    ];

    return Container(
      color: Colors.black,
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(left: 10.0),
            child: Text(
              'TENDENCIAS',
              style: TextStyle(
                fontFamily: 'Bebas Neue',
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 320,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: movies.length,
              itemBuilder: (context, index) {
                return Container(
                  width: 200,
                  margin: const EdgeInsets.only(right: 16),
                  child: Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          movies[index]['imageUrl']!,
                          width: 200,
                          height: 300,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Image.asset(
                              movies[index]['imagePath'] ?? 'assets/images/placeholder.png',
                              width: 200,
                              height: 300,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  width: 200,
                                  height: 300,
                                  decoration: BoxDecoration(
                                    color: Colors.grey[800],
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: const Icon(
                                    Icons.movie,
                                    color: Colors.white30,
                                    size: 60,
                                  ),
                                );
                              },
                            );
                          },
                        ),
                      ),
                      Positioned(
                        bottom: -40,
                        left: -20,
                        child: Text(
                          '${index + 1}',
                          style: TextStyle(
                            fontFamily: 'Bebas Neue',
                            fontSize: 200,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            height: 1,
                            shadows: [
                              Shadow(
                                color: Colors.black.withOpacity(0.9),
                                offset: const Offset(3, 3),
                                blurRadius: 8,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReasonsSection(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final crossAxisCount = screenWidth > 1200
        ? 4
        : screenWidth > 700
            ? 2
            : 1;
    final childAspectRatio = screenWidth < 700 ? 1.4 : (screenWidth < 1200 ? 1.1 : 0.85);

    return Container(
      color: Colors.black,
      padding: const EdgeInsets.symmetric(vertical: 50, horizontal: 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Más motivos para unirte',
            style: TextStyle(
              fontFamily: 'Bebas Neue',
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 30),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: crossAxisCount,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: childAspectRatio,
            children: [
              _buildReasonCard(
                'Disfruta en tu TV',
                'Ve en smart TV, PlayStation, Xbox, Chromecast, Apple TV, reproductores de Blu-ray y más.',
                Icons.tv,
                const Color(0xFF1a2332),
              ),
              _buildReasonCard(
                'Descarga tus series para verlas offline',
                'Guarda tu contenido favorito y siempre tendrás algo para ver.',
                Icons.download,
                const Color(0xFF2a1a32),
              ),
              _buildReasonCard(
                'Disfruta donde quieras',
                'Películas y series ilimitadas en tu teléfono, tablet, laptop y TV.',
                Icons.devices,
                const Color(0xFF1a2a32),
              ),
              _buildReasonCard(
                'Crea perfiles para niños',
                'Los niños vivirán aventuras con sus personajes favoritos en un espacio diseñado exclusivamente para ellos, gratis con tu membresía.',
                Icons.child_care,
                const Color(0xFF32221a),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildReasonCard(String title, String description, IconData icon, Color bgColor) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            bgColor,
            bgColor.withOpacity(0.7),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Spacer(),
          Icon(
            icon,
            size: 50,
            color: const Color(0xFFE50914),
          ),
          const Spacer(),
          Text(
            title,
            style: const TextStyle(
              fontFamily: 'Bebas Neue',
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            description,
            style: const TextStyle(
              fontFamily: 'Open Sans',
              fontSize: 14,
              color: Colors.white70,
            ),
          ),
          const Spacer(),
        ],
      ),
    );
  }

  Widget _buildFAQSection() {
    final faqs = [
      '¿Qué es Netflix?',
      '¿Cuánto cuesta Netflix?',
      '¿Dónde puedo ver Netflix?',
      '¿Cómo cancelo?',
    ];

    return Container(
      color: Colors.black,
      padding: const EdgeInsets.symmetric(vertical: 50, horizontal: 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Preguntas frecuentes',
            style: TextStyle(
              fontFamily: 'Bebas Neue',
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 24),
          ...faqs.map((faq) => Container(
                margin: const EdgeInsets.only(bottom: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFF2d2d2d),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                  title: Text(
                    faq,
                    style: const TextStyle(
                      fontFamily: 'Open Sans',
                      fontSize: 22,
                      color: Colors.white,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  trailing: const Icon(
                    Icons.add,
                    color: Colors.white,
                    size: 32,
                  ),
                ),
              )),
        ],
      ),
    );
  }

  Widget _buildFooterEmailSection(BuildContext context) {
    return Container(
      color: Colors.black,
      padding: const EdgeInsets.symmetric(vertical: 50, horizontal: 30),
      child: Column(
        children: [
          const Text(
            '¿Quieres ver Netflix ya? Ingresa tu email para crear una cuenta o reiniciar tu membresía de Netflix.',
            style: TextStyle(
              fontFamily: 'Open Sans',
              fontSize: 18,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          _buildEmailInputWidget(context),
        ],
      ),
    );
  }
}