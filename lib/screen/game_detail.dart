import 'package:flutter/material.dart';
import 'package:kuis_123230030/models/game_data.dart';
import 'package:kuis_123230030/screen/home_page.dart';

class GameDetailPage extends StatefulWidget {
  final GameStore game;
  final String username;

  const GameDetailPage({super.key, required this.game, required this.username});

  @override
  State<GameDetailPage> createState() => _GameDetailPageState();
}

class _GameDetailPageState extends State<GameDetailPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Game Details",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: double.infinity,
              child: Image.network(
                widget.game.imageUrls[1],
                fit: BoxFit.fitWidth,
                width: double.infinity,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.game.name,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Release date ${widget.game.releaseDate}',
                    style: TextStyle(color: Colors.grey[700]),
                  ),
                  const SizedBox(height: 18),

                  Text(widget.game.about),
                  const SizedBox(height: 12),

                  Row(
                    children: [
                      const Text(
                        'Price: ',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Expanded(child: Text(widget.game.price)),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Text(
                        'Tags: ',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Expanded(child: Text(widget.game.tags.join(', '))),
                    ],
                  ),
                  const SizedBox(height: 6),

                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Text(
                        'Review Count: ',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Expanded(child: Text(widget.game.reviewCount)),
                    ],
                  ),
                  const SizedBox(height: 12),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.reviews, color: Colors.grey),
                      const SizedBox(width: 8),
                      Text(
                        'Review Average ${widget.game.reviewAverage}/100%',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      IconButton(
                        iconSize: 18,
                        icon: Icon(
                          widget.game.isLiked
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: widget.game.isLiked ? Colors.red : Colors.grey,
                        ),

                        onPressed: () {
                          setState(() {
                            widget.game.isLiked = !widget.game.isLiked;
                          });
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                widget.game.isLiked
                                    ? '${widget.game.name} Berhasil disukai!'
                                    : '${widget.game.name} Berhasil dihapus dari Favorite!',
                              ),
                              duration: Duration(seconds: 1),
                            ),
                          );
                        },
                      ),
                      IconButton(
                        iconSize: 18,
                        icon: Icon(
                          Icons.download_for_offline_outlined,
                          color: Colors.grey,
                        ),
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  HomePage(username: widget.username),
                            ),
                          );
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("Berhasil didownload!"),
                              duration: Duration(seconds: 1),
                            ),
                          );
                        },
                      ),
                      Text("Download "),
                    ],
                  ),
                  const SizedBox(height: 180),

                  Center(
                    child: SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Open: ${widget.game.linkStore}'),
                            ),
                          );
                        },
                        child: const Text('Go to Link Store'),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
