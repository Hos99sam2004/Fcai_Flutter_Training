from docx import Document
from docx.shared import Inches, Pt, RGBColor
from docx.enum.text import WD_PARAGRAPH_ALIGNMENT
from docx.oxml.ns import qn
from docx.oxml import OxmlElement

def add_table_design(table, fill_color):
    """Add shading to table header"""
    for cell in table.rows[0].cells:
        tcPr = cell._element.get_or_add_tcPr()
        tcVAlign = OxmlElement('w:shd')
        tcVAlign.set(qn('w:fill'), fill_color)
        tcPr.append(tcVAlign)

def create_report():
    doc = Document()
    
    # Set document margins
    sections = doc.sections
    for section in sections:
        section.top_margin = Inches(1)
        section.bottom_margin = Inches(1)
        section.left_margin = Inches(1)
        section.right_margin = Inches(1)
    
    # TITLE PAGE
    title = doc.add_paragraph()
    title.alignment = WD_PARAGRAPH_ALIGNMENT.CENTER
    title_run = title.add_run("Flutter Training")
    title_run.font.size = Pt(28)
    title_run.font.bold = True
    title_run.font.color.rgb = RGBColor(0, 102, 204)
    
    subtitle = doc.add_paragraph()
    subtitle.alignment = WD_PARAGRAPH_ALIGNMENT.CENTER
    subtitle_run = subtitle.add_run("Final Report")
    subtitle_run.font.size = Pt(24)
    subtitle_run.font.bold = True
    
    doc.add_paragraph()
    doc.add_paragraph()
    
    # Student info
    info = doc.add_paragraph()
    info.alignment = WD_PARAGRAPH_ALIGNMENT.CENTER
    info_run = info.add_run("News Application Mobile Project")
    info_run.font.size = Pt(14)
    info_run.font.italic = True
    
    info2 = doc.add_paragraph()
    info2.alignment = WD_PARAGRAPH_ALIGNMENT.CENTER
    info2_run = info2.add_run("Date: February 2026")
    info2_run.font.size = Pt(12)
    
    # Page break
    doc.add_page_break()
    
    # TABLE OF CONTENTS
    toc_heading = doc.add_heading('Table of Contents', level=1)
    toc_heading.alignment = WD_PARAGRAPH_ALIGNMENT.CENTER
    
    toc_items = [
        "1. What You Learned",
        "2. Final Project Description",
        "3. Screens Overview & Features",
        "4. Challenges & Solutions",
        "5. Technical Details"
    ]
    
    for item in toc_items:
        doc.add_paragraph(item, style='List Bullet')
    
    doc.add_page_break()
    
    # ===== SECTION 1: WHAT YOU LEARNED =====
    heading1 = doc.add_heading('1. What You Learned', level=1)
    heading1.runs[0].font.color.rgb = RGBColor(0, 102, 204)
    
    # 1.1 Introduction to Flutter & Dart
    doc.add_heading('1.1 Introduction to Flutter & Dart', level=2)
    doc.add_paragraph(
        "Flutter is an open-source framework developed by Google for building multi-platform "
        "applications (Android, iOS, web, windows) from a single codebase."
    )
    doc.add_paragraph(
        "Dart is a modern programming language developed by Google specifically for Flutter. "
        "It features:"
    )
    dart_features = [
        "High execution speed",
        "Object-Oriented Programming (OOP) support",
        "Ease of learning",
        "Strong typing support",
        "Advanced error handling",
        "Just-in-time (JIT) and Ahead-of-time (AOT) compilation"
    ]
    for feature in dart_features:
        doc.add_paragraph(feature, style='List Bullet')
    
    # 1.2 Widgets
    doc.add_heading('1.2 Widgets', level=2)
    doc.add_paragraph(
        "Everything in Flutter is a Widget. A Widget is a UI element that represents "
        "a part of the graphical interface. Widgets are the building blocks of any Flutter application."
    )
    
    doc.add_heading('Types of Basic Widgets:', level=3)
    
    widgets_table = doc.add_table(rows=3, cols=2)
    widgets_table.style = 'Light Grid Accent 1'
    add_table_design(widgets_table, 'D3D3D3')
    
    widget_rows = widgets_table.rows
    widget_rows[0].cells[0].text = "Widget Type"
    widget_rows[0].cells[1].text = "Description"
    
    widget_rows[1].cells[0].text = "Stateless Widgets"
    widget_rows[1].cells[1].text = "Immutable - their state never changes"
    
    widget_rows[2].cells[0].text = "Stateful Widgets"
    widget_rows[2].cells[1].text = "Mutable - their state changes based on events"
    
    doc.add_paragraph()
    doc.add_paragraph(
        "In the project, we used both types: NewsScreen and HomeScreen are Stateful "
        "because they modify their state when selecting news categories."
    , style='List Bullet')
    
    # 1.3 Layout Widgets
    doc.add_heading('1.3 Layout Widgets', level=2)
    
    layout_widgets = {
        "Row": "Arranges child widgets horizontally (left to right)",
        "Column": "Arranges child widgets vertically (top to bottom)",
        "Stack": "Overlaps widgets on top of each other",
        "Scaffold": "Basic structure for a screen (AppBar, Body, FloatingButton)",
        "Container": "A box to hold another widget with styling options",
        "ListView": "Scrollable list of widgets",
        "GridView": "Grid layout of widgets",
        "Expanded": "Expands child to fill available space",
        "Padding": "Adds space around a widget",
        "Center": "Centers its child widget"
    }
    
    for widget, description in layout_widgets.items():
        doc.add_paragraph(f"{widget}: {description}", style='List Bullet')
    
    doc.add_paragraph()
    doc.add_paragraph(
        "In our project: We used Column in NewsScreen and SectionsNews to organize news vertically, "
        "and Row in title_section for displaying icons and text horizontally."
    , style='List Bullet')
    
    # 1.4 Navigation
    doc.add_heading('1.4 Navigation Between Screens', level=2)
    doc.add_paragraph(
        "Navigation is how we move from one screen to another. In Flutter, we use:"
    )
    
    nav_methods = [
        ("Navigator.push()", "Navigate to a new screen while keeping the previous one in the stack"),
        ("Navigator.pushReplacement()", "Navigate to a new screen and remove the previous one"),
        ("BottomNavigationBar", "Navigation menu at the bottom of the screen (used in NewsScreen)"),
        ("MaterialPageRoute", "Specifies which screen to navigate to"),
        ("Drawer", "Side menu navigation option")
    ]
    
    for method, description in nav_methods:
        doc.add_paragraph(f"• {method}: {description}")
    
    # 1.5 Different Widgets Used
    doc.add_heading('1.5 Different Widgets Explained', level=2)
    
    doc.add_paragraph("Comprehensive list of widgets used in the News Application:")
    
    widgets_used = {
        "AppBar": "Header bar at the top of the screen",
        "TextField": "Text input field (used in Login and Register screens)",
        "Button": "Interactive buttons (ElevatedButton, TextButton, etc.)",
        "Text": "Display text on screen",
        "Image": "Display images",
        "Icon": "Display vector icons",
        "CircleAvatar": "Circular image display (used in Profile)",
        "Card": "Material design card for displaying information",
        "SnackBar": "Brief message shown at the bottom",
        "Dialog": "Modal popup window",
        "PageView": "Horizontal scrollable pages (used in Onboarding)",
        "CachedNetworkImage": "Display and cache images from the internet",
        "FloatingActionButton": "Floating action button for primary actions",
        "Divider": "Horizontal line to separate content",
        "SizedBox": "Empty box with custom size",
        "GestureDetector": "Detect user gestures like taps"
    }
    
    for widget, purpose in widgets_used.items():
        doc.add_paragraph(f"• {widget}: {purpose}", style='List Bullet')
    
    # 1.6 Working with APIs
    doc.add_heading('1.6 Working with APIs', level=2)
    doc.add_paragraph(
        "An API (Application Programming Interface) is an interface that allows our app to "
        "communicate with a remote server and retrieve data."
    )
    
    doc.add_heading('API Concepts:', level=3)
    
    api_concepts = [
        "HTTP Requests: GET, POST, PUT, DELETE methods",
        "Request Headers: Metadata about the request",
        "Query Parameters: Parameters in the URL (e.g., category, country, apiKey)",
        "Response: Data returned from the server (usually JSON format)",
        "Status Codes: 200 (success), 404 (not found), 500 (server error)",
        "Error Handling: Managing errors when API calls fail",
        "Authentication: API key or token verification",
        "Rate Limiting: Restriction on number of requests"
    ]
    
    for concept in api_concepts:
        doc.add_paragraph(concept, style='List Bullet')
    
    doc.add_paragraph()
    doc.add_heading('Using Dio Library in Our Project:', level=3)
    doc.add_paragraph(
        "We used the Dio library for making HTTP requests to the News API. The Service.dart class "
        "contains the GetTopHeadlines method that accepts a category parameter and returns a list of articles."
    )
    
    code_block = doc.add_paragraph()
    code_block_run = code_block.add_run(
        "Future<List<Newsitems>> GetTopHeadlines(String category) async {\n"
        "  // Call API with parameters\n"
        "  // Handle errors if they occur\n"
        "  // Convert JSON data to Newsitems objects\n"
        "  return articles;\n"
        "}"
    )
    code_block_run.font.name = 'Courier New'
    code_block_run.font.size = Pt(9)
    
    # 1.7 Packages
    doc.add_heading('1.7 Packages Concept', level=2)
    doc.add_paragraph(
        "Packages are pre-built libraries that provide ready-made functionality. "
        "They are managed through the pubspec.yaml file and allow us to use external code in our projects."
    )
    
    packages_table = doc.add_table(rows=9, cols=2)
    packages_table.style = 'Light Grid Accent 1'
    add_table_design(packages_table, 'B4C7E7')
    
    package_rows = packages_table.rows
    package_rows[0].cells[0].text = "Package Name"
    package_rows[0].cells[1].text = "Purpose"
    
    packages_info = [
        ("flutter", "Core Flutter framework"),
        ("cupertino_icons", "iOS-style icons"),
        ("carousel_slider", "Animated image carousel/slider"),
        ("dio", "HTTP client for API requests"),
        ("cached_network_image", "Display and cache images from the internet"),
        ("url_launcher", "Launch URLs, emails, and phone calls"),
        ("flutter_lints", "Code quality and style analysis"),
        ("flutter_test", "Testing framework for Flutter")
    ]
    
    for i, (pkg_name, usage) in enumerate(packages_info, 1):
        package_rows[i].cells[0].text = pkg_name
        package_rows[i].cells[1].text = usage
    
    doc.add_page_break()
    
    # ===== SECTION 2: FINAL PROJECT DESCRIPTION =====
    heading2 = doc.add_heading('2. Final Project Description', level=1)
    heading2.runs[0].font.color.rgb = RGBColor(204, 51, 0)
    
    # 2.1 Project Idea
    doc.add_heading('2.1 Project Idea', level=2)
    doc.add_paragraph(
        "A comprehensive news application that aggregates the latest news from multiple sources. "
        "The app provides users with:"
    )
    
    project_ideas = [
        "Real-time breaking news feed",
        "News categorization (sports, technology, business, entertainment, etc.)",
        "Detailed news article view with full content",
        "User profile section",
        "Application settings and preferences",
        "Beautiful and user-friendly interface"
    ]
    
    for idea in project_ideas:
        doc.add_paragraph(idea, style='List Bullet')
    
    # 2.2 Screens Overview
    doc.add_heading('2.2 Screens Overview', level=2)
    
    screens_info = {
        "Splash Screen": "Initial launch screen displayed for 3 seconds with app branding",
        "Onboarding Screens": "Welcome screens (3 pages) introducing app features and benefits",
        "Login Screen": "User authentication and login functionality",
        "Register Screen": "User account creation and registration",
        "Home News Screen": "Main feed displaying latest news articles",
        "Category Screen": "News category selection and filtering",
        "Details Screen": "Full article view with complete news content",
        "Profile Screen": "User profile information and details",
        "Setting Screen": "Application preferences and settings"
    }
    
    for screen, description in screens_info.items():
        doc.add_paragraph(f"• {screen}: {description}", style='List Bullet')
    
    doc.add_paragraph()
    doc.add_paragraph(
        "[Note: Empty spaces have been left below each screen description for adding screenshots]",
        style='List Bullet'
    )
    
    screen_image_spaces = [
        "Splash Screen Screenshot:",
        "Onboarding Screens Screenshots:",
        "Login Screen Screenshot:",
        "Home News Screen Screenshot:",
        "Category Selection Screenshot:",
        "News Details Screenshot:",
        "Profile Screen Screenshot:",
        "Settings Screen Screenshot:"
    ]
    
    for screen in screen_image_spaces:
        doc.add_paragraph(f"{screen}")
        doc.add_paragraph("[Insert screenshot here]")
        doc.add_paragraph()
    
    # 2.3 Key Features
    doc.add_heading('2.3 Key Features Implemented', level=2)
    
    doc.add_heading('a) Navigation & Screen Flow:', level=3)
    navigation_features = [
        "Smooth transitions between all screens",
        "BottomNavigationBar for main app navigation",
        "Splash screen with timed transition",
        "Onboarding flow to guide new users",
        "Settings panel for user preferences"
    ]
    for feature in navigation_features:
        doc.add_paragraph(feature, style='List Bullet')
    
    doc.add_heading('b) Data Handling & APIs:', level=3)
    data_features = [
        "Integration with NewsAPI for real-time news data",
        "JSON to Dart object conversion",
        "Comprehensive error handling for API failures",
        "Image caching for optimized performance",
        "Asynchronous data fetching with async/await"
    ]
    for feature in data_features:
        doc.add_paragraph(feature, style='List Bullet')
    
    doc.add_heading('c) User Interface:', level=3)
    ui_features = [
        "Modern and elegant design",
        "Consistent color scheme (black/blue/gold)",
        "Attractive graphics and images",
        "Clear and intuitive layout",
        "News articles displayed in Material Design cards",
        "Responsive design for different screen sizes"
    ]
    for feature in ui_features:
        doc.add_paragraph(feature, style='List Bullet')
    
    doc.add_heading('d) Additional Features:', level=3)
    extra_features = [
        "Display images from internet URLs",
        "Browse news by multiple categories",
        "Customizable user profile",
        "Application settings configuration",
        "Full article content display with links"
    ]
    for feature in extra_features:
        doc.add_paragraph(feature, style='List Bullet')
    
    doc.add_page_break()
    
    # 2.4 Challenges & Solutions
    doc.add_heading('2.4 Challenges & Solutions', level=2)
    
    challenges_table = doc.add_table(rows=6, cols=2)
    challenges_table.style = 'Light Grid Accent 1'
    add_table_design(challenges_table, 'FFE699')
    
    challenge_rows = challenges_table.rows
    challenge_rows[0].cells[0].text = "Challenge"
    challenge_rows[0].cells[1].text = "Solution"
    
    challenges = [
        (
            "Proper API integration",
            "Used Dio library with comprehensive try-catch error handling"
        ),
        (
            "Complex JSON data conversion",
            "Created model classes (Newsitems.dart) with fromJson constructors"
        ),
        (
            "Slow image loading",
            "Implemented CachedNetworkImage for image caching"
        ),
        (
            "Rebuilding on code changes",
            "Used Hot Reload feature for faster development"
        ),
        (
            "Managing many files",
            "Organized code into logical folders (NewsScreen, LoginScreen, profile, etc.)"
        ),
    ]
    
    for i, (challenge, solution) in enumerate(challenges, 1):
        challenge_rows[i].cells[0].text = challenge
        challenge_rows[i].cells[1].text = solution
    
    # 2.5 Future Improvements
    doc.add_heading('2.5 Future Improvements', level=2)
    
    improvements = [
        "Implement real user authentication with Firebase",
        "Add favorites and read articles tracking",
        "Multi-language support (Localization)",
        "Push notifications for breaking news",
        "Advanced search functionality",
        "Custom news collections and watchlists",
        "Social media sharing integration",
        "Dark and Light theme support",
        "Unit tests and widget tests",
        "Publish to Google Play Store and Apple App Store",
        "Offline reading capability",
        "User recommendations based on reading history"
    ]
    
    for improvement in improvements:
        doc.add_paragraph(improvement, style='List Bullet')
    
    doc.add_page_break()
    
    # ===== SECTION 3: TECHNICAL DETAILS =====
    heading3 = doc.add_heading('3. Technical Details', level=1)
    heading3.runs[0].font.color.rgb = RGBColor(0, 153, 76)
    
    doc.add_heading('3.1 Project Architecture', level=2)
    
    structure = """
lib/
  ├── main.dart                    # Application entry point
  ├── Sessions.dart               # Screen navigation hub
  ├── SplashScreen/
  │   └── SplashScreen.dart       # Initial splash screen
  ├── Onbording/
  │   └── onbordingScreen.dart    # Onboarding flow
  ├── LoginScreen/
  │   ├── LoginScreen.dart        # User login
  │   └── Register.dart           # User registration
  ├── NewsScreen/
  │   ├── NewsScreen.dart         # Main news screen
  │   ├── homeScreen.dart         # News feed display
  │   ├── categoryScreen.dart     # Category selection
  │   ├── DetailsScreen.dart      # Article details
  │   ├── SectionsNews.dart       # News sections
  │   └── title_section.dart      # Section headers
  ├── network/
  │   ├── Service.dart            # API service layer
  │   ├── endPoints.dart          # API endpoints config
  │   └── NewsItems.dart          # Data model
  ├── profile/
  │   ├── profile.dart            # User profile
  │   └── SettingScreen.dart      # App settings
  └── assets/                     # Images and resources
    """
    
    structure_para = doc.add_paragraph()
    structure_run = structure_para.add_run(structure)
    structure_run.font.name = 'Courier New'
    structure_run.font.size = Pt(9)
    
    doc.add_heading('3.2 Data Models', level=2)
    doc.add_paragraph(
        "The primary data model for news articles (Newsitems) contains:"
    )
    
    fields = [
        "title: News article headline",
        "description: Brief article summary",
        "urlToImage: URL of the article image",
        "url: Link to the full article",
        "publishedAt: Publication timestamp",
        "author: Name of the article author",
        "content: Full article content",
        "source: News source information"
    ]
    
    for field in fields:
        doc.add_paragraph(field, style='List Bullet')
    
    doc.add_heading('3.3 Dependencies & Libraries', level=2)
    doc.add_paragraph("The project utilizes the following external libraries:")
    
    dependencies = [
        "flutter: Core Flutter framework and widgets",
        "dio: HTTP client for making API requests",
        "carousel_slider: Image carousel/slider widget",
        "cached_network_image: Image caching and management",
        "url_launcher: Open URLs, emails, and phone numbers",
        "cupertino_icons: iOS-style icons",
        "flutter_lints: Code quality and lint rules"
    ]
    
    for dep in dependencies:
        doc.add_paragraph(dep, style='List Bullet')
    
    doc.add_heading('3.4 API Integration', level=2)
    doc.add_paragraph(
        "The application uses NewsAPI (newsapi.org) to fetch real-time news. "
        "Key configuration details:"
    )
    
    api_details = [
        "Base URL: https://newsapi.org/v2/",
        "Endpoint: top-headlines",
        "Parameters: country (us), category (business/sports/tech/etc), apiKey",
        "Method: GET request",
        "Response Format: JSON with articles array"
    ]
    
    for detail in api_details:
        doc.add_paragraph(detail, style='List Bullet')
    
    doc.add_page_break()
    
    # ===== FINAL SECTION =====
    doc.add_heading('Conclusion', level=1)
    
    conclusion = doc.add_paragraph()
    conclusion.add_run("Through this comprehensive Flutter course, a complete understanding of mobile application development has been achieved. ")
    conclusion.add_run("The project demonstrates mastery of fundamental concepts (Widgets, Navigation, State Management) as well as advanced topics (API Integration, Error Handling). ")
    conclusion.add_run("The News Application showcases the ability to develop a professional, functional application combining excellent design with efficient programming practices. ")
    conclusion.add_run("This project serves as a strong foundation for further development in the Flutter ecosystem and mobile application development in general.")
    
    doc.add_paragraph()
    
    # Summary of Learning Outcomes
    doc.add_heading('Key Learning Outcomes:', level=2)
    
    outcomes = [
        "Proficiency in Dart programming language",
        "Understanding of Flutter widget system and state management",
        "Ability to integrate REST APIs into mobile applications",
        "Experience with popular Flutter packages and libraries",
        "Knowledge of app navigation and user flow design",
        "Understanding of async/await patterns and futures",
        "Good practices in code organization and architecture",
        "Problem-solving skills in app development"
    ]
    
    for outcome in outcomes:
        doc.add_paragraph(outcome, style='List Bullet')
    
    doc.add_paragraph()
    doc.add_paragraph()
    
    signature = doc.add_paragraph()
    signature.alignment = WD_PARAGRAPH_ALIGNMENT.CENTER
    sig_run = signature.add_run("_____________________")
    sig_run.font.size = Pt(12)
    
    date_para = doc.add_paragraph()
    date_para.alignment = WD_PARAGRAPH_ALIGNMENT.CENTER
    date_run = date_para.add_run("Date: February 2026")
    
    # Save document
    doc.save('Flutter_Training_Final_Report_English.docx')
    print("✓ English report created successfully!")
    print("  File: Flutter_Training_Final_Report_English.docx")
    print("  Location: g:\\Project\\fcai\\flutter_application_1\\")

if __name__ == "__main__":
    create_report()
