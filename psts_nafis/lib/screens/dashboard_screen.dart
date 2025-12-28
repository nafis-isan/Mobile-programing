import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Comic Library',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: const ComicPage(),
    );
  }
}

class ComicBook {
  final String name;
  final String author;
  final String rating;
  final String imageUrl;
  final String genre;
  final String description;
  final String year;
  final String status;

  ComicBook({
    required this.name,
    required this.author,
    required this.rating,
    required this.imageUrl,
    required this.genre,
    required this.description,
    required this.year,
    required this.status,
  });
}

class ComicPage extends StatefulWidget {
  const ComicPage({super.key});

  @override
  State<ComicPage> createState() => _ComicPageState();
}

class _ComicPageState extends State<ComicPage> {
  final List<ComicBook> _comicBooks = [
    ComicBook(
      name: "One Piece",
      author: "Eiichiro Oda",
      rating: "4.9",
      imageUrl: "https://cdn.myanimelist.net/images/manga/2/253146.jpg",
      genre: "Adventure",
      description: "Follow Monkey D. Luffy's epic journey to find the legendary treasure One Piece and become the Pirate King.",
      year: "1997",
      status: "Ongoing",
    ),
    ComicBook(
      name: "Jujutsu Kaisen",
      author: "Gege Akutami",
      rating: "4.8",
      imageUrl: "https://cdn.myanimelist.net/images/manga/3/210341.jpg",
      genre: "Supernatural",
      description: "Yuji Itadori joins a secret organization of Jujutsu Sorcerers to eliminate cursed spirits and find Sukuna's fingers.",
      year: "2018",
      status: "Completed",
    ),
    ComicBook(
      name: "Spy X Family",
      author: "Tatsuya Endo",
      rating: "4.8",
      imageUrl: "https://cdn.myanimelist.net/images/manga/3/219741.jpg",
      genre: "Comedy",
      description: "A spy, an assassin, and a telepath form an unlikely fake family in this heartwarming comedy series.",
      year: "2019",
      status: "Ongoing",
    ),
    ComicBook(
      name: "Chainsaw Man",
      author: "Tatsuki Fujimoto",
      rating: "4.7",
      imageUrl: "https://cdn.myanimelist.net/images/manga/3/216464.jpg",
      genre: "Horror",
      description: "Denji becomes the Chainsaw Man to pay off his debt and live a normal life, but gets caught in supernatural chaos.",
      year: "2018",
      status: "Completed Part 1",
    ),
    ComicBook(
      name: "Sakamoto Days",
      author: "Yuto Suzuki",
      rating: "4.6",
      imageUrl: "https://cdn.myanimelist.net/images/manga/1/242919.jpg",
      genre: "Action",
      description: "The legendary assassin Sakamoto lives a quiet life as a convenience store owner until his past catches up.",
      year: "2020",
      status: "Ongoing",
    ),
    ComicBook(
      name: "Dandadan",
      author: "Yukinobu Tatsu",
      rating: "4.8",
      imageUrl: "https://cdn.myanimelist.net/images/manga/2/248746.jpg",
      genre: "Supernatural",
      description: "A wild story mixing aliens, spirits, and teenagers with supernatural powers in bizarre adventures.",
      year: "2021",
      status: "Ongoing",
    ),
    ComicBook(
      name: "Naruto",
      author: "Masashi Kishimoto",
      rating: "4.7",
      imageUrl: "https://cdn.myanimelist.net/images/manga/3/117681.jpg",
      genre: "Adventure",
      description: "Follow Naruto Uzumaki's journey from outcast to hero as he trains to become the strongest ninja and Hokage.",
      year: "1999",
      status: "Completed",
    ),
    ComicBook(
      name: "Demon Slayer",
      author: "Koyoharu Gotouge",
      rating: "4.8",
      imageUrl: "https://cdn.myanimelist.net/images/manga/3/179023.jpg",
      genre: "Action",
      description: "Tanjiro becomes a demon slayer to save his sister Nezuko and avenge his family killed by demons.",
      year: "2016",
      status: "Completed",
    ),
    ComicBook(
      name: "My Hero Academia",
      author: "Kohei Horikoshi",
      rating: "4.9",
      imageUrl: "https://cdn.myanimelist.net/images/manga/1/209370.jpg",
      genre: "Superhero",
      description: "In a world where almost everyone has superpowers, Izuku Midoriya strives to become the greatest hero.",
      year: "2014",
      status: "Completed",
    ),
    ComicBook(
      name: "Attack on Titan",
      author: "Hajime Isayama",
      rating: "4.9",
      imageUrl: "https://cdn.myanimelist.net/images/manga/2/37846.jpg",
      genre: "Drama",
      description: "Humanity fights for survival against giant humanoid Titans behind massive walls in this dark fantasy.",
      year: "2009",
      status: "Completed",
    ),
    ComicBook(
      name: "Oshi No Ko",
      author: "Aka Akasaka",
      rating: "4.7",
      imageUrl: "https://cdn.myanimelist.net/images/manga/3/233991.jpg",
      genre: "Drama",
      description: "A dark tale about the entertainment industry following twins reborn as children of a famous idol.",
      year: "2020",
      status: "completed",
    ),
    ComicBook(
      name: "Assassination Classroom",
      author: "Yusei Matsui",
      rating: "4.8",
      imageUrl: "https://cdn.myanimelist.net/images/manga/3/243932.jpg",
      genre: "Comedy",
      description: "Students must assassinate their alien teacher who threatens to destroy Earth while he teaches them.",
      year: "2012",
      status: "Completed",
    ),
  ];

  String _selectedFilter = 'All';

  List<ComicBook> get _filteredBooks {
    if (_selectedFilter == 'All') return _comicBooks;
    if (_selectedFilter == 'Ongoing') {
      return _comicBooks.where((b) => b.status.toLowerCase().contains('ongoing')).toList();
    }
    return _comicBooks.where((b) => b.status.toLowerCase().contains('completed')).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0a0e27),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              const Color(0xFF0a0e27),
              const Color(0xFF667eea).withOpacity(0.3),
              const Color(0xFF764ba2).withOpacity(0.3),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header with glassmorphism effect
              Container(
                margin: const EdgeInsets.all(16),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(color: Colors.white.withOpacity(0.2)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF667eea), Color(0xFF764ba2)],
                        ),
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF667eea).withOpacity(0.5),
                            blurRadius: 15,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: const Icon(Icons.library_books, color: Colors.white, size: 28),
                    ),
                    const SizedBox(width: 16),
                    const Expanded(
                      child: Text(
                        "Comic Library",
                        style: TextStyle(
                          fontSize: 24,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () => _showFilterMenu(context),
                      icon: const Icon(Icons.filter_list, color: Colors.white, size: 28),
                    ),
                    IconButton(
                      onPressed: () => _showLogoutDialog(context),
                      icon: const Icon(Icons.logout, color: Colors.white, size: 28),
                    ),
                  ],
                ),
              ),
              // Filter chips
              SizedBox(
                height: 50,
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  scrollDirection: Axis.horizontal,
                  children: [
                    _buildFilterChip('All'),
                    const SizedBox(width: 8),
                    _buildFilterChip('Ongoing'),
                    const SizedBox(width: 8),
                    _buildFilterChip('Completed'),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              // Comics grid
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: _filteredBooks.length,
                  itemBuilder: (context, index) {
                    final book = _filteredBooks[index];
                    return _buildComicCard(book, index);
                  },
                ),
              ),
              // Footer
              Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Text(
                  'Made by Nafis Ikhsan XI PPL 1 2025',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.5),
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFilterChip(String label) {
    final isSelected = _selectedFilter == label;
    return GestureDetector(
      onTap: () => setState(() => _selectedFilter = label),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          gradient: isSelected
              ? const LinearGradient(colors: [Color(0xFF667eea), Color(0xFF764ba2)])
              : null,
          color: isSelected ? null : Colors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(25),
          border: Border.all(
            color: isSelected ? Colors.transparent : Colors.white.withOpacity(0.3),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: Colors.white,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  Widget _buildComicCard(ComicBook book, int index) {
    return TweenAnimationBuilder(
      duration: Duration(milliseconds: 300 + (index * 50)),
      tween: Tween<double>(begin: 0, end: 1),
      builder: (context, double value, child) {
        return Transform.translate(
          offset: Offset(0, 50 * (1 - value)),
          child: Opacity(
            opacity: value,
            child: child,
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white.withOpacity(0.1)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () => _showComicDetails(book),
            borderRadius: BorderRadius.circular(20),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Hero(
                    tag: book.name,
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF667eea).withOpacity(0.3),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Image.network(
                          book.imageUrl,
                          width: 90,
                          height: 130,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              width: 90,
                              height: 130,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    Colors.grey[800]!,
                                    Colors.grey[900]!,
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: const Icon(Icons.broken_image, color: Colors.white54),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          book.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          book.author,
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.6),
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          book.description,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.5),
                            fontSize: 12,
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [Color(0xFF667eea), Color(0xFF764ba2)],
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                book.genre,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const Spacer(),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.amber.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Row(
                                children: [
                                  const Icon(Icons.star, size: 14, color: Colors.amber),
                                  const SizedBox(width: 4),
                                  Text(
                                    book.rating,
                                    style: const TextStyle(
                                      color: Colors.amber,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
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

  void _showFilterMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              const Color(0xFF0a0e27),
              const Color(0xFF667eea).withOpacity(0.3),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
          border: Border.all(color: Colors.white.withOpacity(0.2)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Filter Comics',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            _buildFilterOption('All Comics', 'All'),
            _buildFilterOption('Ongoing Series', 'Ongoing'),
            _buildFilterOption('Completed Series', 'Completed'),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterOption(String title, String value) {
    return ListTile(
      onTap: () {
        setState(() => _selectedFilter = value);
        Navigator.pop(context);
      },
      leading: Icon(
        _selectedFilter == value ? Icons.check_circle : Icons.circle_outlined,
        color: _selectedFilter == value ? const Color(0xFF667eea) : Colors.white54,
      ),
      title: Text(
        title,
        style: TextStyle(
          color: _selectedFilter == value ? Colors.white : Colors.white70,
          fontWeight: _selectedFilter == value ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1a1f3a),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Logout', style: TextStyle(color: Colors.white)),
        content: const Text(
          'Are you sure you want to logout?',
          style: TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: Colors.white70)),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.of(context).pushReplacementNamed('/');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF667eea),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }

  void _showComicDetails(ComicBook book) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.85,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              const Color(0xFF0a0e27),
              const Color(0xFF667eea).withOpacity(0.2),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
          borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
          border: Border.all(color: Colors.white.withOpacity(0.2)),
        ),
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.only(top: 12),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Hero(
                        tag: book.name,
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF667eea).withOpacity(0.5),
                                blurRadius: 30,
                                offset: const Offset(0, 15),
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: Image.network(book.imageUrl, height: 300, fit: BoxFit.cover),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      book.name,
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "by ${book.author}",
                      style: TextStyle(fontSize: 16, color: Colors.white.withOpacity(0.6)),
                    ),
                    const SizedBox(height: 20),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        _buildInfoChip(Icons.star, book.rating, Colors.amber),
                        _buildInfoChip(Icons.calendar_today, book.year, Colors.blue),
                        _buildInfoChip(Icons.category, book.genre, Colors.purple),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        gradient: book.status.contains("Ongoing")
                            ? const LinearGradient(colors: [Colors.green, Colors.teal])
                            : LinearGradient(colors: [Colors.grey[700]!, Colors.grey[800]!]),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Text(
                        book.status,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    const SizedBox(height: 28),
                    const Text(
                      "Description",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      book.description,
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white.withOpacity(0.7),
                        height: 1.6,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoChip(IconData icon, String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: color.withOpacity(0.5)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: color),
          const SizedBox(width: 8),
          Text(
            text,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}