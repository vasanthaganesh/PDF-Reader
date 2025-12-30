import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/document_model.dart';
import '../widgets/document_carousel_card.dart';
import '../widgets/quick_tool_tile.dart';
import '../services/file_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  final FileService _fileService = FileService();

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  Future<void> _pickAndOpenFile() async {
    final path = await _fileService.pickPdfFile();
    if (path != null && mounted) {
      context.push('/viewer', extra: path);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.redAccent,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      "PDF",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.search, color: Colors.white),
                    onPressed: () {},
                  ),
                  IconButton(
                    icon: const Icon(Icons.cloud_upload_outlined, color: Colors.white),
                    onPressed: _pickAndOpenFile,
                  ),
                  const SizedBox(width: 8),
                  const CircleAvatar(
                    backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=12'), // Mock Avatar
                    radius: 16,
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                'PDF Reader Pro',
                style: GoogleFonts.outfit(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              
              const SizedBox(height: 32),
              
              // Recent Documents Section
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Recent Documents',
                    style: GoogleFonts.inter(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey[200],
                    ),
                  ),
                  Row(
                    children: [
                      const Icon(Icons.chevron_left, color: Colors.grey),
                      const SizedBox(width: 8),
                      const Icon(Icons.chevron_right, color: Colors.white),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 16),
              
              // Horizontal Carousel
              SizedBox(
                height: 240,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: recentDocuments.length,
                  itemBuilder: (context, index) {
                    return DocumentCarouselCard(
                      doc: recentDocuments[index],
                      onTap: () {
                         // Open PDF Viewer
                      },
                    );
                  },
                ),
              ),

              const SizedBox(height: 32),

              // Quick Tools Section
              Text(
                'Quick Tools',
                style: GoogleFonts.inter(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[200],
                ),
              ),
              const SizedBox(height: 16),
              
              // Tools Grid
              GridView.count(
                shrinkWrap: true,
                crossAxisCount: 4, // 4 columns as per image
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.8, // Adjust to fit text below icon
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  QuickToolTile(
                    label: "Edit PDF",
                    icon: Icons.edit_note_rounded,
                    color: Colors.redAccent,
                    onTap: _pickAndOpenFile,
                  ),
                   QuickToolTile(
                    label: "Sign Doc", // Shortened for fit
                    icon: Icons.edit_outlined, // Drawing icon
                    color: Colors.blueAccent,
                    onTap: () {},
                  ),
                   QuickToolTile(
                    label: "Organize",
                    icon: Icons.grid_view_rounded,
                    color: Colors.greenAccent,
                    onTap: () {},
                  ),
                   QuickToolTile(
                    label: "To Word",
                    icon: Icons.description_outlined,
                    color: Colors.blue.shade300,
                    onTap: () {},
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF1E1E1E),
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        showUnselectedLabels: true,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.folder_open), label: "Files"),
          BottomNavigationBarItem(icon: Icon(Icons.build_circle_outlined), label: "Tools"), // Custom tool icon
          BottomNavigationBarItem(icon: Icon(Icons.settings_outlined), label: "Settings"),
        ],
      ),
    );
  }
}
