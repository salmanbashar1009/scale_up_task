import 'package:flutter/material.dart';
import 'package:scale_up_task/utils/utils.dart';

class VideoThumbnailSection extends StatelessWidget {
  const VideoThumbnailSection({super.key,});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150,
      width: double.infinity,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: videoThumbnail.length,
        itemBuilder: (context,index){
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal:8),
            child: SizedBox(
              width: 170,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Image container
                  Stack(
                    children: [
                      Container(
                        width: 170, // Set width as per your design
                        height: 100,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          image: DecorationImage(
                            image: AssetImage(videoThumbnail[index]['image']!), // Replace with your image asset
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Positioned(
                          bottom:0,
                          right: 0,
                          left: 0,
                          child: _buildProgressBar())

                    ],
                  ),
                  SizedBox(height: 8), // Space between image and title
                  // Title text
                  Expanded(
                    child: Text(
                      videoThumbnail[index]['title']!,
                      maxLines:2,
                      overflow: TextOverflow.ellipsis,
                      softWrap: true,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                      textAlign: TextAlign.start,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
  
  Widget _buildProgressBar() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Stack(
            children: [
              // Background Bar (Grey)
              Container(
                height: 5,
                width: 165,
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(5),
                ),
              ),

              // Progress Bar (Red)
              FractionallySizedBox(
                child: Container(
                  height: 5,
                  width: 165,
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    return "${twoDigits(duration.inMinutes)}:${twoDigits(duration.inSeconds.remainder(60))}";
  }

}


