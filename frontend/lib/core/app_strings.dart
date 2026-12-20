class AppStrings {
  final String lang;
  const AppStrings(this.lang);

  bool get isTamil => lang == 'ta';

  String get appName => 'Museora';
  String get tagline => isTamil
      ? 'பண்பாட்டு அருங்காட்சியக செயல்பாட்டுப் புத்தகம்'
      : 'Cultural Museum Activity Book';

  String get navHome => isTamil ? 'முகப்பு' : 'Home';
  String get navExplore => isTamil ? 'ஆய்வு' : 'Explore';
  String get navActivities => isTamil ? 'செயல்பாடுகள்' : 'Activities';
  String get navJournal => isTamil ? 'குறிப்பேடு' : 'Journal';
  String get navProfile => isTamil ? 'சுயவிவரம்' : 'Profile';

  String welcome(String name) =>
      isTamil ? 'வணக்கம், $name' : 'Welcome back, $name';

  String get searchHint => isTamil
      ? 'அருங்காட்சியகங்கள், கலைப்பொருட்கள், காலங்கள்...'
      : 'Search museums, artifacts, periods...';

  String get featuredMuseums =>
      isTamil ? 'சிறப்பு அருங்காட்சியகங்கள்' : 'Featured Museums';
  String get artifactOfTheDay =>
      isTamil ? 'இன்றைய கலைப்பொருள்' : 'Artifact of the Day';
  String get heritageCategories =>
      isTamil ? 'பண்பாட்டுப் பிரிவுகள்' : 'Heritage Categories';
  String get dailyActivity =>
      isTamil ? 'தினசரி கற்றல் செயல்பாடு' : 'Daily Learning Activity';
  String get continueLearning =>
      isTamil ? 'தொடர்ந்து கற்கவும்' : 'Continue Learning';
  String get learningProgress =>
      isTamil ? 'கற்றல் முன்னேற்றம்' : 'Learning Progress';
  String get savedItems => isTamil ? 'சேமித்தவை' : 'Saved Items';

  String get museumExplorer =>
      isTamil ? 'அருங்காட்சியக ஆய்வு' : 'Museum Explorer';
  String get artifactGallery =>
      isTamil ? 'கலைப்பொருள் காட்சியகம்' : 'Artifact Gallery';
  String get activityBooks =>
      isTamil ? 'செயல்பாட்டுப் புத்தகங்கள்' : 'Activity Books';
  String get heritageQuiz =>
      isTamil ? 'பண்பாட்டு வினாடி வினா' : 'Heritage Quiz';
  String get historicalTimeline =>
      isTamil ? 'வரலாற்று காலவரிசை' : 'Historical Timeline';
  String get visitChecklist =>
      isTamil ? 'வருகைப் பட்டியல்' : 'Museum Visit Checklist';
  String get heritageJournal =>
      isTamil ? 'என் பண்பாட்டுக் குறிப்பேடு' : 'My Heritage Journal';
  String get exportPdf => isTamil ? 'PDF ஆக ஏற்றுமதி' : 'Export PDF';
  String get bookmarks => isTamil ? 'புக்மார்க்குகள்' : 'Bookmarks';
  String get achievements => isTamil ? 'சாதனைகள்' : 'Achievements';
  String get settings => isTamil ? 'அமைப்புகள்' : 'Profile & Settings';
}
