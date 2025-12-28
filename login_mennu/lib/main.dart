import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Comic Library',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: const LoginPage(),
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _userController = TextEditingController();
  final TextEditingController _passController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _showError = false;
  bool _isLoading = false;
  bool _obscurePassword = true;

  Future<void> _handleLogin() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    await Future.delayed(const Duration(seconds: 1));

    if (_userController.text.toLowerCase() == "nafis" &&
        _passController.text == "123098") {
      setState(() {
        _showError = false;
        _isLoading = false;
      });

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => ComicPage(username: _userController.text),
        ),
      );
    } else {
      setState(() {
        _showError = true;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF667eea), Color(0xFF764ba2)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Card(
                elevation: 8,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(32.0),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 80,
                          height: 80,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            image: DecorationImage(
                              image: AssetImage('assets/nafis.jpg'),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                        const Text(
                          "Welcome Back!",
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF667eea),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "Sign in to your comic library",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey[600],
                          ),
                        ),
                        const SizedBox(height: 32),
                        TextFormField(
                          controller: _userController,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your username';
                            }
                            return null;
                          },
                          decoration: InputDecoration(
                            labelText: "Username",
                            prefixIcon: const Icon(Icons.person_rounded),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _passController,
                          obscureText: _obscurePassword,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your password';
                            }
                            return null;
                          },
                          decoration: InputDecoration(
                            labelText: "Password",
                            prefixIcon: const Icon(Icons.lock_rounded),
                            suffixIcon: IconButton(
                              icon: Icon(
                                _obscurePassword
                                    ? Icons.visibility_rounded
                                    : Icons.visibility_off_rounded,
                              ),
                              onPressed: () => setState(
                                () => _obscurePassword = !_obscurePassword,
                              ),
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                        if (_showError)
                          Padding(
                            padding: const EdgeInsets.only(top: 16.0),
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.red[50],
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: Colors.red[200]!),
                              ),
                              child: Row(
                                children: [
                                  Icon(Icons.error_rounded,
                                      color: Colors.red[600], size: 20),
                                  const SizedBox(width: 8),
                                  const Expanded(
                                    child: Text(
                                      "Invalid username or password",
                                      style: TextStyle(color: Colors.red),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        const SizedBox(height: 24),
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF667eea),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            onPressed: _isLoading ? null : _handleLogin,
                            child: _isLoading
                                ? const CircularProgressIndicator(
                                    color: Colors.white,
                                  )
                                : const Text(
                                    "Sign In",
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        TextButton(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Demo: Username: "Nafis", Password: "123098"',
                                ),
                              ),
                            );
                          },
                          child: const Text("Demo Credentials"),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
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
  final String username;
  const ComicPage({super.key, required this.username});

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
      status: "Ongoing",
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
      rating: "4.6",
      imageUrl: "https://cdn.myanimelist.net/images/manga/1/209370.jpg",
      genre: "Superhero",
      description: "In a world where almost everyone has superpowers, Izuku Midoriya strives to become the greatest hero.",
      year: "2014",
      status: "Ongoing",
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
      status: "Ongoing",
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF667eea), Color(0xFF764ba2)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 25,
                      backgroundImage: AssetImage('assets/nafis.jpg'),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        "Welcome back, ${widget.username}",
                        style: const TextStyle(
                          fontSize: 18,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: _showLogoutDialog,
                      icon: const Icon(Icons.logout, color: Colors.white),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(25)),
                  ),
                  child: ListView.separated(
                    padding: const EdgeInsets.all(20),
                    itemCount: _comicBooks.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final book = _comicBooks[index];
                      return Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.network(
                                  book.imageUrl,
                                  width: 70,
                                  height: 100,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Container(
                                      width: 70,
                                      height: 100,
                                      color: Colors.grey[300],
                                      child: const Icon(Icons.broken_image),
                                    );
                                  },
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(book.name,
                                        style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16)),
                                    Text("by ${book.author}",
                                        style: TextStyle(
                                            color: Colors.grey[600])),
                                    const SizedBox(height: 4),
                                    Text(book.description,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                            color: Colors.grey[700])),
                                    const SizedBox(height: 8),
                                    Row(
                                      children: [
                                        const Icon(Icons.star,
                                            size: 16, color: Colors.amber),
                                        Text(book.rating),
                                        const Spacer(),
                                        Text(book.year,
                                            style: TextStyle(
                                                color: Colors.grey[600])),
                                      ],
                                    )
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
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Logout"),
        content: const Text("Are you sure you want to logout?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const LoginPage()),
              );
            },
            child: const Text("Logout"),
          ),
        ],
      ),
    );
  }
}