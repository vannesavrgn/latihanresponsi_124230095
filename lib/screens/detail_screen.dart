import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/amiibo_model.dart';
import '../providers/amiibo_provider.dart';

class DetailScreen extends StatefulWidget {
  final Amiibo amiibo;

  const DetailScreen({Key? key, required this.amiibo}) : super(key: key);

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  bool _isFavorite = false;

  @override
  void initState() {
    super.initState();
    _checkFavorite();
  }

  Future<void> _checkFavorite() async {
    final provider = context.read<AmiiboProvider>();
    final isFav = await provider.isFavorite(widget.amiibo);
    if (mounted) {
      setState(() {
        _isFavorite = isFav;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Amiibo Details'),
        centerTitle: true,
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: Icon(
              _isFavorite ? Icons.favorite : Icons.favorite_border,
              color: Colors.white,
            ),
            onPressed: () async {
              final provider = context.read<AmiiboProvider>();
              final newState = await provider.toggleFavorite(widget.amiibo);
              setState(() {
                _isFavorite = newState;
              });

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    newState ? 'Added to favorites' : 'Removed from favorites',
                  ),
                  duration: const Duration(seconds: 2),
                  backgroundColor: newState ? Colors.green : Colors.orange,
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Hero(
              tag: widget.amiibo.head + widget.amiibo.tail,
              child: Container(
                height: 300,
                color: Colors.grey[100],
                child: Image.network(
                  widget.amiibo.image,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return const Center(child: Icon(Icons.error, size: 60));
                  },
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.amiibo.name,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 24),
                  _buildDetailRow('Amiibo Series', widget.amiibo.amiiboSeries),
                  _buildDetailRow('Character', widget.amiibo.character),
                  _buildDetailRow('Game Series', widget.amiibo.gameSeries),
                  _buildDetailRow('Type', widget.amiibo.type),
                  _buildDetailRow('Head', widget.amiibo.head),
                  _buildDetailRow('Tail', widget.amiibo.tail),

                  if (widget.amiibo.release != null) ...[
                    const SizedBox(height: 16),
                    const Text(
                      'Release Dates',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.red,
                      ),
                    ),
                    const SizedBox(height: 12),
                    if (widget.amiibo.release!.australia != null)
                      _buildDetailRow(
                        'Australia',
                        widget.amiibo.release!.australia!,
                      ),
                    if (widget.amiibo.release!.europe != null)
                      _buildDetailRow('Europe', widget.amiibo.release!.europe!),
                    if (widget.amiibo.release!.japan != null)
                      _buildDetailRow('Japan', widget.amiibo.release!.japan!),
                    if (widget.amiibo.release!.northAmerica != null)
                      _buildDetailRow(
                        'North America',
                        widget.amiibo.release!.northAmerica!,
                      ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 130,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(fontSize: 16, color: Colors.grey[700]),
            ),
          ),
        ],
      ),
    );
  }
}
