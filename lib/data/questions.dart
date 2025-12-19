class Question {
  final String questionText;
  final List<String> options;
  final int correctAnswerIndex;
  final String explanation;
  final int points;

  Question({
    required this.questionText,
    required this.options,
    required this.correctAnswerIndex,
    required this.explanation,
    this.points = 10,
  });
}

final List<Question> computerQuestions = [
  Question(
    questionText: "Komponen yang berfungsi sebagai 'otak' komputer?",
    options: ["CPU (Central Processing Unit)", "GPU (Graphics Processing Unit)", "RAM (Random Access Memory)", "Motherboard"],
    correctAnswerIndex: 0,
    explanation: "CPU adalah prosesor utama yang menjalankan instruksi program dan mengolah data. Kecepatannya diukur dalam GHz.",
    points: 10,
  ),
  Question(
    questionText: "Tempat penyimpanan data sementara saat komputer menyala?",
    options: ["RAM", "HDD", "SSD", "ROM"],
    correctAnswerIndex: 0,
    explanation: "RAM (Random Access Memory) menyimpan data dan program yang sedang aktif digunakan. Data akan hilang saat komputer dimatikan.",
    points: 10,
  ),
  Question(
    questionText: "Komponen yang bertanggung jawab menampilkan gambar ke monitor?",
    options: ["GPU/VGA Card", "Sound Card", "Network Card", "Processor"],
    correctAnswerIndex: 0,
    explanation: "GPU (Graphics Processing Unit) mengolah data grafis dan mengirimkan sinyal video ke monitor. Penting untuk gaming dan desain grafis.",
    points: 10,
  ),
  Question(
    questionText: "Komponen utama yang menghubungkan semua perangkat komputer?",
    options: ["Motherboard", "Processor", "Power Supply", "Case"],
    correctAnswerIndex: 0,
    explanation: "Motherboard adalah papan sirkuit utama tempat semua komponen lain terpasang dan terhubung melalui berbagai slot dan konektor.",
    points: 10,
  ),
  Question(
    questionText: "Komponen untuk menyimpan data permanen (non-volatile)?",
    options: ["HDD/SSD", "RAM", "CPU Cache", "Register"],
    correctAnswerIndex: 0,
    explanation: "HDD (Hard Disk Drive) dan SSD (Solid State Drive) menyimpan data secara permanen meskipun komputer dimatikan. SSD lebih cepat daripada HDD.",
    points: 10,
  ),
  Question(
    questionText: "Komponen yang mengatur dan mendistribusikan daya listrik?",
    options: ["PSU (Power Supply Unit)", "Motherboard", "Processor", "UPS"],
    correctAnswerIndex: 0,
    explanation: "PSU mengubah listrik AC dari stopkontak menjadi DC yang dibutuhkan komponen komputer. Daya diukur dalam watt.",
    points: 10,
  ),
  Question(
    questionText: "Komponen input yang mengontrol pergerakan kursor?",
    options: ["Mouse", "Keyboard", "Scanner", "Webcam"],
    correctAnswerIndex: 0,
    explanation: "Mouse adalah perangkat input untuk mengontrol gerakan kursor dan melakukan klik. Jenisnya ada optical, laser, dan wireless.",
    points: 10,
  ),
  Question(
    questionText: "Komponen yang mengolah dan menghasilkan output suara?",
    options: ["Sound Card", "Speaker", "Microphone", "Headphone"],
    correctAnswerIndex: 0,
    explanation: "Sound Card mengolah data audio digital menjadi sinyal analog yang dapat didengar melalui speaker. Bisa integrated atau dedicated.",
    points: 10,
  ),
  Question(
    questionText: "Komponen untuk koneksi jaringan lokal (LAN)?",
    options: ["Ethernet Card", "Wi-Fi Card", "Bluetooth Adapter", "Modem"],
    correctAnswerIndex: 0,
    explanation: "Ethernet Card/NIC (Network Interface Card) memungkinkan koneksi kabel ke jaringan lokal atau internet melalui kabel RJ-45.",
    points: 10,
  ),
  Question(
    questionText: "Sistem pendingin utama untuk mencegah processor overheating?",
    options: ["CPU Cooler (Heat Sink + Fan)", "Kipas Casing", "Liquid Cooling", "Thermal Paste saja"],
    correctAnswerIndex: 0,
    explanation: "CPU Cooler terdiri dari heat sink (penyerap panas) dan fan (kipas) untuk mendinginkan processor. Thermal Paste membantu transfer panas.",
    points: 10,
  ),
];