
class DocumentModel {
  final String title;
  final String date;
  final String thumbnailAsset; // In real app, this would be a file path or generated thumb

  DocumentModel({required this.title, required this.date, required this.thumbnailAsset});
}

// Mock Data
final List<DocumentModel> recentDocuments = [
  DocumentModel(title: "Annual Report 2024", date: "Last opened 12, 2024", thumbnailAsset: "assets/doc1.png"),
  DocumentModel(title: "Design Portfolio", date: "Last opened 12, 2024", thumbnailAsset: "assets/doc2.png"),
  DocumentModel(title: "Research Paper", date: "Last opened 12, 2024", thumbnailAsset: "assets/doc3.png"),
  DocumentModel(title: "Confidential Data", date: "Last opened 11, 2024", thumbnailAsset: "assets/doc4.png"),
];
