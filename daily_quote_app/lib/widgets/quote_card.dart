import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import '../models/quote.dart';

class QuoteCard extends StatelessWidget {
  final Quote quote;
  final bool isFavorite;
  final VoidCallback onFavoriteToggle;
  final VoidCallback? onNewQuote; // Added for internal "New Quote" button
  final bool showActions;

  const QuoteCard({
    super.key,
    required this.quote,
    this.isFavorite = false,
    required this.onFavoriteToggle,
    this.onNewQuote,
    this.showActions = true,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0, // Minimal elevation as per stitch design
      color: Theme.of(context).cardColor, 
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
      ),
      margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Top Quote Icon
            Icon(
              Icons.format_quote, 
              size: 48, 
              color: Theme.of(context).colorScheme.primary.withOpacity(0.5)
            ),
            const SizedBox(height: 24),
            
            // Quote Text
            Text(
              quote.content,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            
            // Author
            Text(
              quote.author.toUpperCase(),
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    letterSpacing: 1.2,
                    color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                    fontWeight: FontWeight.bold,
                  ),
              textAlign: TextAlign.center,
            ),
            
            if (showActions) ...[
              const SizedBox(height: 40),
              // Action Row: Share - New Quote - Favorite
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Share Button
                  IconButton(
                    onPressed: () {
                      Share.share('"${quote.content}" - ${quote.author}');
                    },
                    icon: const Icon(Icons.ios_share_rounded),
                    style: IconButton.styleFrom(
                      foregroundColor: Theme.of(context).iconTheme.color?.withOpacity(0.7),
                    ),
                    tooltip: 'Share',
                  ),
                  const SizedBox(width: 24),
                  
                  // New Quote Button (Prominent)
                  if (onNewQuote != null)
                    Material(
                      color: Theme.of(context).colorScheme.primary,
                      shape: const CircleBorder(),
                      child: InkWell(
                        customBorder: const CircleBorder(),
                        onTap: onNewQuote,
                        child: const Padding(
                          padding: EdgeInsets.all(16.0),
                          child: Icon(
                            Icons.refresh_rounded,
                            color: Colors.white, // Always white on teal
                            size: 32,
                          ),
                        ),
                      ),
                    ),
                    
                  const SizedBox(width: 24),
                  
                  // Favorite Button
                  IconButton(
                    onPressed: onFavoriteToggle,
                    icon: Icon(
                      isFavorite ? Icons.favorite : Icons.favorite_border_rounded,
                      color: isFavorite ? Theme.of(context).colorScheme.primary : null,
                    ),
                    style: IconButton.styleFrom(
                      foregroundColor: Theme.of(context).iconTheme.color?.withOpacity(0.7),
                    ),
                    tooltip: isFavorite ? 'Remove Favorite' : 'Save Favorite',
                  ),
                ],
              ),
            ]
          ],
        ),
      ),
    );
  }
}
