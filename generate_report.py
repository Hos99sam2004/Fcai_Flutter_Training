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
    toc_heading = doc.add_heading('محتويات التقرير'
    , level=1)
    toc_heading.alignment = WD_PARAGRAPH_ALIGNMENT.CENTER
    
    toc_items = [
        "1. ما تم تعلمه",
        "2. وصف المشروع النهائي",
        "3. الشاشات والميزات",
        "4. التحديات والحلول"
    ]
    
    for item in toc_items:
        doc.add_paragraph(item, style='List Bullet')
    
    doc.add_page_break()
    
    # ===== SECTION 1: WHAT YOU LEARNED =====
    heading1 = doc.add_heading('1. ما تم تعلمه (What You Learned)', level=1)
    heading1.runs[0].font.color.rgb = RGBColor(0, 102, 204)
    
    # 1.1 Introduction to Flutter & Dart
    doc.add_heading('1.1 مقدمة عن Flutter و Dart', level=2)
    doc.add_paragraph(
        "Flutter هو إطار عمل مفتوح المصدر من تطوير Google لبناء تطبيقات متعددة "
        "المنصات (Android, iOS, web, windows) من قاعدة كود واحدة."
    )
    doc.add_paragraph(
        "Dart هي لغة برمجة حديثة طورتها Google خصيصاً لـ Flutter، وتتميز بـ:"
    )
    dart_features = [
        "سرعة عالية في التنفيذ",
        "دعم البرمجة الكائنية التوجه (OOP)",
        "سهولة التعلم",
        "دعم الـ strong typing",
        "معالجة الأخطاء المتقدمة"
    ]
    for feature in dart_features:
        doc.add_paragraph(feature, style='List Bullet')
    
    # 1.2 Widgets
    doc.add_heading('1.2 الـ Widgets (الأدوات)', level=2)
    doc.add_paragraph(
        "كل شيء في Flutter هو Widget. الـ Widget هو عنصر واجهة مستخدم يمثل "
        "جزء من الواجهة الرسومية."
    )
    
    doc.add_heading('أنواع الـ Widgets الأساسية:', level=3)
    
    widgets_table = doc.add_table(rows=3, cols=2)
    widgets_table.style = 'Light Grid Accent 1'
    add_table_design(widgets_table, 'D3D3D3')
    
    widget_rows = widgets_table.rows
    widget_rows[0].cells[0].text = "نوع الـ Widget"
    widget_rows[0].cells[1].text = "الوصف"
    
    widget_rows[1].cells[0].text = "Stateless Widgets"
    widget_rows[1].cells[1].text = "لا تتغير حالتها - ثابتة"
    
    widget_rows[2].cells[0].text = "Stateful Widgets"
    widget_rows[2].cells[1].text = "تتغير حالتها عند حدوث أحداث"
    
    doc.add_paragraph()
    doc.add_paragraph(
        "في المشروع استخدمنا كلا النوعين: NewsScreen و Homescreen هما Stateful "
        "لأنهم يعدلون حالتهم عند اختيار فئات الأخبار."
    , style='List Bullet')
    
    # 1.3 Layout Widgets
    doc.add_heading('1.3 أدوات التخطيط (Layout Widgets)', level=2)
    
    layout_widgets = {
        "Row": "ترتيب العناصر أفقياً (من اليسار إلى اليمين)",
        "Column": "ترتيب العناصر عمودياً (من الأعلى إلى الأسفل)",
        "Stack": "تراكب العناصر فوق بعضها البعض",
        "Scaffold": "هيكل أساسي للصفحة (AppBar, Body, FloatingButton)",
        "Container": "صندوق يحتوي على widget آخر مع إمكانية التنسيق",
        "ListView": "قائمة قابلة للتمرير",
        "GridView": "شبكة من العناصر",
        "Expanded": "للتحكم في المساحة المتبقية"
    }
    
    for widget, description in layout_widgets.items():
        doc.add_paragraph(f"{widget}: {description}", style='List Bullet')
    
    doc.add_paragraph()
    doc.add_paragraph(
        "الاستخدام في المشروع: استخدمنا Column في NewsScreen و SectionsNews لتنظيم "
        "الأخبار عمودياً، و Row في title_section لعرض الأيقونات والنصوص."
    , style='List Bullet')
    
    # 1.4 Navigation
    doc.add_heading('1.4 الملاحة بين الشاشات (Navigation)', level=2)
    doc.add_paragraph(
        "الملاحة هي الطريقة التي ننتقل بها من شاشة إلى أخرى. في Flutter استخدمنا:"
    )
    
    nav_methods = [
        ("Navigator.push()", "الذهاب إلى شاشة جديدة مع الحفاظ على السابقة"),
        ("Navigator.pushReplacement()", "الذهاب إلى شاشة جديدة وحذف السابقة"),
        ("BottomNavigationBar", "قائمة تنقل من أسفل الشاشة (كما في NewsScreen)"),
        ("MaterialPageRoute", "تحديد الشاشة المراد الذهاب إليها")
    ]
    
    for method, description in nav_methods:
        doc.add_paragraph(f"• {method}: {description}")
    
    # 1.5 Different Widgets Used
    doc.add_heading('1.5 الـ Widgets المختلفة المستخدمة', level=2)
    
    widgets_used = {
        "AppBar": "شريط العنوان بأعلى الشاشة",
        "TextField": "حقل إدخال النصوص (في Login و Register)",
        "Button": "أزرار التفاعل بأنواعها",
        "Text": "عنصر عرض النصوص",
        "Image": "عرض الصور",
        "Icon": "عرض الرموز",
        "CircleAvatar": "صورة دائرية (في Profile)",
        "Card": "بطاقة لعرض معلومات",
        "SnackBar": "رسالة قصيرة في أسفل الشاشة",
        "Dialog": "نافذة منبثقة",
        "PageView": "عرض صور أفقي قابل للتمرير (Onboarding)",
        "CachedNetworkImage": "عرض الصور من الإنترنت مع حفظ ذاكرة التخزين"
    }
    
    for widget, purpose in widgets_used.items():
        doc.add_paragraph(f"{widget}: {purpose}", style='List Bullet')
    
    # 1.6 Working with APIs
    doc.add_heading('1.6 العمل مع واجهات برمجية التطبيقات (APIs)', level=2)
    doc.add_paragraph(
        "الـ API هو واجهة برمجية تسمح لتطبيقنا بالاتصال بخادم بعيد والحصول على البيانات."
    )
    
    doc.add_heading('مفاهيم العمل مع API:', level=3)
    
    api_concepts = [
        "HTTP Requests: GET, POST, PUT, DELETE",
        "Request Headers: معلومات الطلب",
        "Query Parameters: معاملات في الـ URL (مثل category, country)",
        "Response: البيانات التي يرجعها الخادم (عادة JSON)",
        "Status Codes: 200 (نجاح), 404 (غير موجود), 500 (خطأ الخادم)",
        "Error Handling: معالجة الأخطاء عند الاتصال"
    ]
    
    for concept in api_concepts:
        doc.add_paragraph(concept, style='List Bullet')
    
    doc.add_paragraph()
    doc.add_heading('استخدام Dio في المشروع:', level=3)
    doc.add_paragraph(
        "استخدمنا مكتبة Dio للاتصال بـ API الأخبار. Service.dart تحتوي على دالة "
        "GetTopHeadlines التي تأخذ اسم الفئة (category) وترجع قائمة الأخبار."
    )
    
    code_block = doc.add_paragraph()
    code_block_run = code_block.add_run(
        "Future<List<Newsitems>> GetTopHeadlines(String category) async {\n"
        "  // استدعاء API مع المعاملات\n"
        "  // معالجة الخطأ إذا حدث\n"
        "  // تحويل البيانات JSON إلى Newsitems objects\n"
        "}"
    )
    code_block_run.font.name = 'Courier New'
    code_block_run.font.size = Pt(9)
    
    # 1.7 Packages
    doc.add_heading('1.7 المكتبات (Packages) المستخدمة', level=2)
    doc.add_paragraph(
        "المكتبات هي أكواد جاهزة يمكن استخدامها في المشروع من خلال ملف pubspec.yaml"
    )
    
    packages_table = doc.add_table(rows=8, cols=2)
    packages_table.style = 'Light Grid Accent 1'
    add_table_design(packages_table, 'B4C7E7')
    
    package_rows = packages_table.rows
    package_rows[0].cells[0].text = "اسم المكتبة"
    package_rows[0].cells[1].text = "الاستخدام"
    
    packages_info = [
        ("flutter", "أساس Flutter"),
        ("cupertino_icons", "رموز iOS"),
        ("carousel_slider", "عرض صور بشكل متحرك"),
        ("dio", "لإنشاء HTTP requests للـ API"),
        ("cached_network_image", "عرض وحفظ الصور من الإنترنت"),
        ("url_launcher", "فتح الروابط والبريد والهاتف"),
        ("flutter_lints", "فحص جودة الكود")
    ]
    
    for i, (pkg_name, usage) in enumerate(packages_info, 1):
        package_rows[i].cells[0].text = pkg_name
        package_rows[i].cells[1].text = usage
    
    doc.add_page_break()
    
    # ===== SECTION 2: FINAL PROJECT DESCRIPTION =====
    heading2 = doc.add_heading('2. وصف المشروع النهائي (Final Project Description)', level=1)
    heading2.runs[0].font.color.rgb = RGBColor(204, 51, 0)
    
    # 2.1 Project Idea
    doc.add_heading('2.1 فكرة المشروع', level=2)
    doc.add_paragraph(
        "تطبيق أخبار شامل يجمع أحدث الأخبار من مصادر متعددة. يوفر للمستخدم:"
    )
    
    project_ideas = [
        "عرض الأخبار العاجلة",
        "اختيار فئات الأخبار (رياضة، تكنولوجيا، الأعمال، إلخ)",
        "عرض تفاصيل الخبر الكامل",
        "ملف شخصي للمستخدم",
        "إعدادات وخيارات التطبيق",
        "واجهة مستخدم جميلة وسهلة الاستخدام"
    ]
    
    for idea in project_ideas:
        doc.add_paragraph(idea, style='List Bullet')
    
    # 2.2 Screens Overview
    doc.add_heading('2.2 نظرة عامة على الشاشات', level=2)
    
    screens_info = {
        "Splash Screen": "شاشة البداية التي تظهر عند فتح التطبيق (3 ثوانٍ)",
        "Onboarding Screen": "شاشات ترحيب توضح مميزات التطبيق (3 صفحات)",
        "Login Screen": "شاشة تسجيل دخول المستخدم",
        "Register Screen": "شاشة إنشاء حساب جديد",
        "Home News Screen": "الشاشة الرئيسية - عرض أحدث الأخبار",
        "Category Screen": "اختيار فئة الأخبار المرغوبة",
        "Details Screen": "عرض تفاصيل الخبر الكامل",
        "Profile Screen": "ملف المستخدم الشخصي",
        "Setting Screen": "إعدادات التطبيق"
    }
    
    for screen, description in screens_info.items():
        doc.add_paragraph(f"{screen}: {description}", style='List Bullet')
    
    doc.add_paragraph()
    doc.add_paragraph(
        "[ملاحظة: تم ترك مساحات فارغة أسفل كل شاشة لإضافة الصور/لقطات الشاشة]",
        style='List Bullet'
    )
    
    screen_image_spaces = [
        "Splash Screen:",
        "Onboarding Screens:",
        "Login Screen:",
        "Home News Screen:",
        "Category Selection:",
        "News Details:",
        "Profile Screen:",
        "Settings Screen:"
    ]
    
    for screen in screen_image_spaces:
        doc.add_paragraph(f"{screen}")
        doc.add_paragraph("[إضافة الصورة هنا]")
        doc.add_paragraph()
    
    # 2.3 Key Features
    doc.add_heading('2.3 الميزات الرئيسية المنفذة', level=2)
    
    doc.add_heading('أ) الملاحة والتنقل:', level=3)
    navigation_features = [
        "تنقل سلس بين جميع الشاشات",
        "استخدام BottomNavigationBar في تطبيق الأخبار",
        "Navigation drawer في ملف التعريف",
        "Splash screen بتأخير زمني"
    ]
    for feature in navigation_features:
        doc.add_paragraph(feature, style='List Bullet')
    
    doc.add_heading('ب) التعامل مع البيانات:', level=3)
    data_features = [
        "استدعاء API الأخبار (NewsAPI)",
        "تحويل JSON إلى Dart objects",
        "معالجة الأخطاء في الاتصالات",
        "التخزين المؤقت للصور (Cached Network Images)"
    ]
    for feature in data_features:
        doc.add_paragraph(feature, style='List Bullet')
    
    doc.add_heading('ج) واجهة المستخدم:', level=3)
    ui_features = [
        "تصميم عصري وأنيق",
        "ألوان متناسقة (أسود/أزرق/ذهبي)",
        "رسوميات وصور جذابة",
        "تخطيط واضح وسهل الاستخدام",
        "عرض الأخبار في بطاقات (Cards)"
    ]
    for feature in ui_features:
        doc.add_paragraph(feature, style='List Bullet')
    
    doc.add_heading('د) المميزات الإضافية:', level=3)
    extra_features = [
        "عرض صور من الإنترنت",
        "تصفح الأخبار بفئات مختلفة",
        "ملف شخصي مخصص",
        "إعدادات تطبيق",
        "عرض تفاصيل كاملة لكل خبر"
    ]
    for feature in extra_features:
        doc.add_paragraph(feature, style='List Bullet')
    
    doc.add_page_break()
    
    # 2.4 Challenges & Solutions
    doc.add_heading('2.4 التحديات والحلول (Challenges & Solutions)', level=2)
    
    challenges_table = doc.add_table(rows=6, cols=2)
    challenges_table.style = 'Light Grid Accent 1'
    add_table_design(challenges_table, 'FFE699')
    
    challenge_rows = challenges_table.rows
    challenge_rows[0].cells[0].text = "التحدي"
    challenge_rows[0].cells[1].text = "الحل"
    
    challenges = [
        (
            "استدعاء API بشكل صحيح",
            "استخدام مكتبة Dio مع معالجة الأخطاء (try-catch)"
        ),
        (
            "تحويل بيانات JSON معقدة",
            "إنشاء classes للبيانات (Newsitems.dart) مع fromJson constructor"
        ),
        (
            "تحميل الصور ببطء",
            "استخدام CachedNetworkImage لحفظ الصور"
        ),
        (
            "إعادة بناء التطبيق عند كل تغيير",
            "استخدام Hot Reload في Flutter"
        ),
        (
            "تنظيم الملفات الكثيرة",
            "تنظيم الملفات في مجلدات منفصلة (lib/NewsScreen, lib/LoginScreen إلخ)"
        ),
    ]
    
    for i, (challenge, solution) in enumerate(challenges, 1):
        challenge_rows[i].cells[0].text = challenge
        challenge_rows[i].cells[1].text = solution
    
    # 2.5 Future Improvements
    doc.add_heading('2.5 التحسينات المستقبلية (Future Improvements)', level=2)
    
    improvements = [
        "إضافة نظام تسجيل دخول حقيقي (Firebase)",
        "حفظ المفضلة والأخبار المقروءة",
        "الترجمة متعددة اللغات",
        "الإشعارات الفورية عند وجود أخبار جديدة",
        "البحث المتقدم في الأخبار",
        "إضافة أقسام محفوظات مخصصة",
        "مشاركة الأخبار عبر وسائل التواصل",
        "نمط مظلم وفاتح (Dark/Light Theme)",
        "اختبارات آلية للتطبيق (Unit Tests)",
        "نشر التطبيق على Google Play و App Store"
    ]
    
    for improvement in improvements:
        doc.add_paragraph(improvement, style='List Bullet')
    
    doc.add_page_break()
    
    # ===== SECTION 3: TECHNICAL DETAILS =====
    heading3 = doc.add_heading('3. التفاصيل التقنية (Technical Details)', level=1)
    heading3.runs[0].font.color.rgb = RGBColor(0, 153, 76)
    
    doc.add_heading('3.1 هيكل المشروع', level=2)
    
    structure = """
lib/
  ├── main.dart                    # نقطة البداية
  ├── Sessions.dart               # قائمة الشاشات الرئيسية
  ├── SplashScreen/
  │   └── SplashScreen.dart
  ├── Onbording/
  │   └── onbordingScreen.dart
  ├── LoginScreen/
  │   ├── LoginScreen.dart
  │   └── Register.dart
  ├── NewsScreen/
  │   ├── NewsScreen.dart         # الشاشة الرئيسية
  │   ├── homeScreen.dart         # عرض الأخبار
  │   ├── categoryScreen.dart     # اختيار الفئات
  │   ├── DetailsScreen.dart      # تفاصيل الخبر
  │   ├── SectionsNews.dart
  │   └── title_section.dart
  ├── network/
  │   ├── Service.dart            # استدعاء API
  │   ├── endPoints.dart          # رابط API والمفتاح
  │   └── NewsItems.dart          # نموذج البيانات
  ├── profile/
  │   ├── profile.dart
  │   └── SettingScreen.dart
  └── assets/                     # الصور والموارد
    """
    
    structure_para = doc.add_paragraph()
    structure_run = structure_para.add_run(structure)
    structure_run.font.name = 'Courier New'
    structure_run.font.size = Pt(9)
    
    doc.add_heading('3.2 البيانات والنماذج', level=2)
    doc.add_paragraph(
        "نموذج البيانات الأساسي للأخبار (NewsItems) يحتوي على:"
    )
    
    fields = [
        "title: عنوان الخبر",
        "description: وصف الخبر",
        "urlToImage: رابط صورة الخبر",
        "url: رابط المقالة الكاملة",
        "publishedAt: تاريخ النشر",
        "author: كاتب الخبر"
    ]
    
    for field in fields:
        doc.add_paragraph(field, style='List Bullet')
    
    doc.add_heading('3.3 الاعتماديات', level=2)
    doc.add_paragraph("تم استخدام المكتبات التالية:")
    
    dependencies = [
        "flutter: إطار العمل الأساسي",
        "dio: للاتصالات HTTP",
        "carousel_slider: عروض الصور",
        "cached_network_image: إدارة صور الإنترنت",
        "url_launcher: فتح الروابط"
    ]
    
    for dep in dependencies:
        doc.add_paragraph(dep, style='List Bullet')
    
    doc.add_page_break()
    
    # ===== FINAL SECTION =====
    doc.add_heading('الخلاصة (Conclusion)', level=1)
    
    conclusion = doc.add_paragraph()
    conclusion.add_run("من خلال هذا المشروع، تم اكتساب معرفة عملية شاملة بـ Flutter، من الأساسيات ")
    conclusion.add_run("(Widgets, Navigation) إلى المفاهيم المتقدمة (API Integration, State Management). ")
    conclusion.add_run("التطبيق يوضح القدرة على بناء تطبيق متكامل وعملي يجمع بين التصميم الجيد والبرمجة الفعالة.")
    
    doc.add_paragraph()
    
    signature = doc.add_paragraph()
    signature.alignment = WD_PARAGRAPH_ALIGNMENT.CENTER
    sig_run = signature.add_run("___________________")
    sig_run.font.size = Pt(12)
    
    date_para = doc.add_paragraph()
    date_para.alignment = WD_PARAGRAPH_ALIGNMENT.CENTER
    date_run = date_para.add_run("التاريخ: فبراير 2026")
    
    # Save document
    doc.save('Flutter_Training_Final_Report.docx')
    print("✓ تم إنشاء التقرير بنجاح:")
    print("  File: Flutter_Training_Final_Report.docx")
    print("  Location: g:\\Project\\fcai\\flutter_application_1\\")

if __name__ == "__main__":
    create_report()
