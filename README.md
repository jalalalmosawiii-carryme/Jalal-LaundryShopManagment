# نظام إدارة مغسلة النقاء للغسل والكي الحديث
## Al-Naqaa Laundry & Steam Press Management System (v2.0)

تطبيق سطح مكتب متكامل لإدارة محلات ومغاسل غسل وكي وتنظيف الملابس والأقمشة بالبخار، مبني باستخدام **C# Windows Forms (.NET 8.0)** وقاعدة بيانات **SQL Server LocalDB**، مع واجهة احترافية ثنائية اللغة (**العربية RTL** و **الإنجليزية LTR**)، وشريط تنقل جانبي ذكي يتقلص إلى أيقونات ويتمدد بسلاسة عند التمرير، ومعالج تثبيت مستقل لنظام ويندوز (`LaundryShopManager-Setup.exe`).

---

## 1. النظرة العامة والمميزات الرئيسية (Core Features)

### واجهة المستخدم والهوية البصرية (Pressed Obsidian & Mineral Porcelain UI)
- **شريط جانبي متقلص يتمدد بالتمرير (Hover-Expanding Icon-Rail Sidebar):**
  - في الوضع الافتراضي يتقلص الشريط الجانبي إلى عرض `76px` ويعرض أيقونات متجهة حادة (GDI+ Vector Icons) فقط لتعظيم مساحة العمل.
  - عند تمرير المؤشر فوقه يتمدد بسلاسة (`60fps` Ease-Out) إلى `264px` دون أي اهتزاز أو إزاحة لعناصر لوحة التحكم، كاشفاً اسم المغسلة، بطاقة المستخدم، وأسماء الأزرار التفاعلية كاملة.
  - يدعم الانعكاس الكامل بين اليسار (LTR الإنجليزية) واليمين (RTL العربية).
- **نظام ألوان مزدوج حي (Dual-Theme Engine — Daylight & Neon Dark):**
  - **الوضع النهاري (Daylight — Pressed Obsidian & Mineral Porcelain):** خلفية ناعمة (`#F4F6F9`)، بطاقات بيضاء (`#FFFFFF`) بحدود دقيقة (`#DCE3EC`)، شريط جانبي ولوحات عرض داكنة (`#101B24`)، ولون أساسي **Steam Teal (`#0F766E`)** مع لمسات **Tailor's Brass (`#C27D38`)**.
  - **الوضع الليلي النيون (Neon Dark — Cyber Obsidian & Electric Neon):** خلفية كهرمانية داكنة (`#070B12`)، بطاقات شبكية داكنة (`#0F1726`)، شريط جانبي عميق (`#05080F`) مع إضاءات نيون كهربائية عالية التباين:
    - **Electric Cyan (`#00F5D4` / `#00E8C8`):** للأزرار الرئيسية، الإطارات المضيئة، ومؤشر النشاط.
    - **Electric Mint (`#10FF9C`):** للمؤشرات المكتملة والمدفوعة ونقد السنة.
    - **Neon Amber (`#FFB800`) & Neon Gold (`#FFBF3C`):** للمستحقات والديون والدفعات الجزئية.
    - **Neon Ultraviolet (`#C084FC`) & Rose-Magenta (`#FF427B`):** لإحصائيات الملابس، التنبيهات، والطلبات المستعجلة.
    - **Laser Sky (`#38BDF8`):** لنقد الشهر ومؤشرات الغسيل.
  - **تبديل فوري وحفظ تلقائي:** زر تبديل ثنائي اللغة (`Neon Dark` / `Daylight` | `ليلي نيون` / `نهاري`) متاح في شاشة الدخول، إنشاء الحساب، والشريط الجانبي، يحدّث جميع النوافذ والقوائم والجداول وشريط عنوان ويندوز (DWM Dark Titlebar) فوراً ويحفظ التفضيل في `%LocalAppData%\AlNaqaaLaundry\theme.txt`.
  - **الخطوط (`FontPalette`):** `Segoe UI Variable Display` للعناوين، `Segoe UI Variable Text` للنصوص والقوائم ثنائية اللغة، و`Bahnschrift` للأرقام المالية ورموز الفواتير.
- **ثنائية اللغة الفورية (Instant Bilingual RTL / LTR Engine):**
  - تبديل فوري بين العربية (RTL) والإنجليزية (LTR) من شاشات الدخول أو الشريط الجانبي عبر `LocalizationManager` وملفات `Strings.ar.json` / `Strings.en.json`.

### نظام الحسابات والأمان (Two-Form Auth & Admin-Only Registration)
- **نموذجان منفصلان للحسابات:**
  1. **نموذج تسجيل الدخول (`LoginForm`):** واجهة دخول محمية بالكامل بدون أي أزرار تعبئة تجريبية أو كلمات مرور مكشوفة، مع إظهار/إخفاء كلمة المرور وزر للانتقال إلى إنشاء حساب.
  2. **نموذج إنشاء الحساب (`CreateAccountForm`):** نموذج مستقل لإنشاء حسابات الموظفين، **مقيد حصراً بصلاحيات المدير العام (`Admin` فقط)**:
     - عند الفتح من داخل جلسة مدير نشطة، يتحقق تلقائياً من الجلسة.
     - عند الفتح من شاشة تسجيل الدخول، يفرض بوابة تحقق تتطلب إدخال اسم مستخدم وكلمة مرور **مدير عام (`Admin`) نشط ومفعل**—ويتم رفض أي محاولة من رتب أخرى (`Manager`, `HR`, `Employee`).
     - عند التشغيل لأول مرة على قاعدة بيانات فارغة تماماً (عدم وجود أي مدير عام بعد)، يُتاح وضع التهيئة الأولية لإنشاء حساب المدير العام الرئيسي فقط.
- **التحكم بالصلاحيات (Strict RBAC Security):**
  - **`Admin` (المدير العام):** الصلاحيات الكاملة لإدارة النظام، وهو الرتبة الوحيدة المخولة بإنشاء وإدارة وحذف حسابات المستخدمين وتعيين الصلاحيات.
  - **`Manager` (مدير التشغيل):** إدارة كاملة للطلبات والعملاء والطباعة والتقارير المالية وتتبع الملابس (بدون إنشاء أو إدارة حسابات).
  - **`HR` (الموارد البشرية):** عرض المتابعة المسموحة دون صلاحية إنشاء حسابات جديدة أو حذف الطلبات والعملاء.
  - **`Employee` (موظف الاستقبال):** تسجيل العملاء، إنشاء الطلبات متعددة القطع، تحديث مراحل التنفيذ، وطباعة الفواتير.
- **التشفير وسلامة البيانات:**
  - تشفير كلمات المرور بخوارزمية **PBKDF2 مع SHA-256 (100,000 تكرار)** وأملاح عشوائية (`RandomNumberGenerator`) مع مقارنة ثابتة الزمن (`CryptographicOperations.FixedTimeEquals`).
  - جميع استعلامات SQL مُعامَلة 100% (`SqlParameter`) وتنفيذ إنشاء/تعديل الطلبات داخل معاملات ذرية (`SqlTransaction`).

### إدارة الطلبات والقطع المتعددة (Multi-Garment Orders & Thermal Printing)
- بناء إيصال يحتوي عدة قطع ملابس (قميص، بدلة، فستان، عباءة، دشداشة، بطانية، ستائر، معطف...) مع تحديد نوع القماش، اللون، العدد، حالة القطعة عند الاستلام، الخدمة المطلوبة، السعر، التعليمات الخاصة، وحالة الاستعجال (`IsUrgent`).
- حساب تلقائي لإجمالي القطع، المبلغ الإجمالي، المدفوع، المتبقي، وحالة الدفع (`Unpaid`, `Partial`, `Paid`).
- مسار تنفيذ واضح بـ 5 مراحل: `Pending` ← `Washing` ← `Ironing` ← `Finished` ← `Delivered`.
- توليد تسلسلي آمن لأرقام الإيصالات (`LND-xxxx`) داخل المعاملة الذرية، وعدم إضافة أي طلبات وهمية تلقائياً عند فتح التطبيق.
- **طباعة حرارية مدمجة 80mm (`ReceiptPrinter` & `ReportPrinter`):** معاينة وطباعة الفواتير والتقارير المالية وتقارير الملابس باستخدام `System.Drawing.Printing` متكيفة مع اللغة النشطة.

### المحاسبة المالية وإحصائيات الملابس (Accounting & Garment Analytics)
- **الحسابات والتدفق المالي (`AccountingForm`):** متابعة النقد المقبوض لليوم، الشهر، السنة، والإجمالي التراكمي، مع إجمالي الفواتير الصادرة، الديون المتبقية بذمة الزبائن (Receivables)، ونسبة التحصيل، وفلاتر الفترات الزمنية، وسجلات يومية/فواتير/مدينين، وتصدير CSV وطباعة التقرير المالي.
- **تتبع الملابس المنجزة وغير المنجزة (`GarmentAnalyticsForm`):** حصر شامل لقطع الملابس المصنفة حسب الفئة، وفصل الملابس المنجزة (`Finished / Delivered`) عن الملابس غير المنجزة قيد العمل (`Pending / Washing / Ironing`) مع نسب الإنجاز وتفاصيل كل مرحلة وتصدير CSV.

---

## 2. معالج التثبيت المستقل لنظام ويندوز (Windows Setup Wizard `.exe`)

يتضمن المشروع مُثبّتاً مستقلاً بواجهة رسومية كاملة (**3-Step Setup Wizard**) داخل مشروع `LaundryShopManager.Installer` يولّد ملف التنصيب الجاهز:
- **المسار:** `dist/LaundryShopManager-Setup.exe`
- **آلية العمل للمستخدم النهائي (بدون الحاجة لتشغيل PowerShell أو Visual Studio):**
  1. النقر المزدوج على `LaundryShopManager-Setup.exe` لفتح معالج التثبيت التفاعلي ثنائي اللغة (العربية / الإنجليزية).
  2. **الخطوة 1 (الترحيب وفحص النظام):** عرض المميزات والتحقق التلقائي من جاهزية وتشغيل `SQL Server LocalDB (MSSQLLocalDB)`.
  3. **الخطوة 2 (مجلد التثبيت والاختصارات):** اختيار مسار التثبيت (الافتراضي `%LocalAppData%\Programs\Al-Naqaa Laundry Manager`) وتحديد إنشاء اختصار سطح المكتب وقائمة ابدأ.
  4. **الخطوة 3 (التثبيت والتشغيل):** استخراج الحزمة الذاتية (`Self-Contained win-x64`)، تسجيل التطبيق في إعدادات ويندوز (*Installed Apps*)، إنشاء أداة إلغاء التثبيت (`Uninstall.exe`)، وتشغيل التطبيق مباشرة.

*(للمطورين فقط: لإعادة بناء حزمة التثبيت بعد تعديل الكود، شغّل `.\build-installer.ps1` لإعادة نشر المشروع وضغطه داخل `dist/LaundryShopManager-Setup.exe`.)*

---

## 3. قاعدة البيانات (SQL Server LocalDB Schema)

يقوم `DatabaseInitializer.cs` تلقائياً بإنشاء قاعدة البيانات `LaundryShopDB` على `(LocalDB)\MSSQLLocalDB` والجداول الخمسة التالية عند التشغيل الأول (دون حقن بيانات أو طلبات وهمية متكررة):

| الجدول (Table) | الوظيفة الأساسية | الحقول والمفاتيح الرئيسية |
| :--- | :--- | :--- |
| **`Customers`** | سجل العملاء | `CustomerID` (PK), `FullName`, `PhoneNumber` (Unique), `Email`, `Notes`, `CreatedAt` |
| **`Users`** | حسابات الموظفين والمديرين | `UserID` (PK), `FullName`, `Username` (Unique), `PasswordHash`, `PasswordSalt`, `Role` (`Admin`/`Manager`/`HR`/`Employee`), `IsActive`, `CreatedAt` |
| **`Orders`** | رأس الإيصال والطلب | `OrderID` (PK), `TicketCode` (Unique `LND-*`), `CustomerID` (FK), `CreatedByUserID` (FK), `OrderStatus`, `PaymentStatus`, `TotalPrice`, `PaidAmount`, `IsUrgent`, `DropOffDate`, `ExpectedPickupDate`, `CompletedDate`, `OrderNotes` |
| **`OrderItems`** | تفاصيل القطع داخل الطلب | `OrderItemID` (PK), `OrderID` (FK Cascade), `GarmentType`, `FabricType`, `Color`, `PieceCount`, `GarmentCondition`, `ServiceRequired`, `ItemPrice`, `SpecialInstructions` |
| **`SystemMetadata`** | حالة تهيئة النظام | `MetaKey` (PK), `MetaValue`, `UpdatedAt` |

---

## 4. هيكلية المشروع (Project Architecture)

```text
LaundryShopManager/
│   LaundryShopManager.sln                  # ملف حل Visual Studio
│   build-installer.ps1                     # سكربت بناء حزمة Setup.exe
│   README.md                               # التوثيق الشامل للنظام
│
├───dist/
│       LaundryShopManager-Setup.exe        # معالج التثبيت المستقل لنظام ويندوز (GUI Wizard)
│
└───src/
    ├───LaundryShopManager/                 # التطبيق الرئيسي (.NET 8.0 WinForms)
    │   │   LaundryShopManager.csproj
    │   │   appsettings.json                # إعدادات الاتصال ومعلومات المغسلة
    │   │   Program.cs                      # نقطة الدخول وتهيئة قاعدة البيانات
    │   │
    │   ├───Data/
    │   │       DatabaseConnection.cs       # إدارة الاتصال بـ SQL Server LocalDB
    │   │       DatabaseInitializer.cs      # إنشاء الجداول والفهارس وSystemMetadata
    │   │
    │   ├───Security/
    │   │       PasswordHasher.cs           # تشفير PBKDF2 SHA-256 (100K Iterations)
    │   │       SessionManager.cs           # تتبع الجلسة النشطة
    │   │       AuthorizationService.cs     # قواعد الصلاحيات (Admin-only account creation)
    │   │
    │   ├───Models/
    │   │       User.cs, Customer.cs, Order.cs, OrderItem.cs
    │   │       DashboardMetrics.cs, OrdersPipelineSummary.cs
    │   │       AccountingSummary.cs, GarmentAnalyticsModels.cs
    │   │
    │   ├───Services/
    │   │       UserService.cs              # المصادقة والتحقق المزدوج لحساب المدير
    │   │       CustomerService.cs          # إدارة العملاء ومنع تكرار الهاتف
    │   │       OrderService.cs             # إدارة الطلبات والمعاملات الذرية
    │   │       DashboardService.cs         # إحصائيات لوحة التحكم الحية
    │   │       AccountingService.cs        # التدفق المالي والديون اليومية/الشهرية/السنوية
    │   │       GarmentAnalyticsService.cs  # إحصائيات الفئات وتتبع المنجز/غير المنجز
    │   │
    │   ├───Localization/
    │   │       ILocalizableForm.cs, LocalizationManager.cs
    │   │       Strings.ar.json, Strings.en.json
    │   │
    │   ├───Printing/
    │   │       ReceiptPrinter.cs           # طباعة الإيصالات الحرارية 80mm
    │   │       ReportPrinter.cs            # طباعة التقارير المالية وتقارير الملابس
    │   │
    │   ├───UI/
    │   │   ├───Theme/
    │   │   │       ColorPalette.cs         # محرك الثيمين (Daylight & Cyber Neon Dark + حفظ التفضيل)
    │   │   │       FontPalette.cs          # نظام الخطوط المتغيرة وBahnschrift
    │   │   │       FormThemeHelper.cs      # شريط العنوان الداكن، تحديث النوافذ حياً، وحركة الدخول
    │   │   └───Controls/
    │   │           VectorIcons.cs          # أيقونات متجهة مخصصة (GDI+)
    │   │           BrandLogoControl.cs     # شعار العلامة المتحرك
    │   │           GlassCardPanel.cs       # بطاقات الواجهة ذات الحدود واللمسات الجانبية
    │   │           ModernButton.cs         # أزرار تفاعلية تدعم وضع الشريط المتقلص
    │   │           CleanInputFrame.cs      # إطارات حقول الإدخال مع تدرج التركيز
    │   │           ModernDataGridView.cs   # جدول بيانات حديث مع شارات الحالة
    │   │
    │   └───Forms/
    │           LoginForm.cs                # شاشة تسجيل الدخول المحمية
    │           CreateAccountForm.cs        # شاشة إنشاء الحسابات (حصري للمدير العام)
    │           MainDashboardForm.cs        # لوحة التحكم والشريط الجانبي المتقلص بالتمرير
    │           NewOrderForm.cs             # إنشاء/تعديل الطلبات متعددة القطع
    │           AllOrdersForm.cs            # إدارة الطلبات وخط المراحل
    │           CustomersForm.cs            # إدارة قاعدة بيانات العملاء
    │           AccountsForm.cs             # إدارة حسابات الموظفين (Admin-only)
    │           AccountingForm.cs           # الحسابات والتدفق المالي والديون
    │           GarmentAnalyticsForm.cs     # إحصائيات الملابس المنجزة وغير المنجزة
    │
    └───LaundryShopManager.Installer/       # مشروع معالج التثبيت المستقل (.NET 8.0 WinForms)
            LaundryShopManager.Installer.csproj
            InstallEngine.cs                # استخراج الحزمة، الاختصارات، التسجيل، وإلغاء التثبيت
            InstallerForm.cs                # واجهة المعالج ثلاثي الخطوات (AR/EN)
            Program.cs                      # دعم التشغيل الرسومي والصامت وإلغاء التثبيت
```

---

## 5. متطلبات التشغيل (Requirements)
- **للمستخدم النهائي (عبر المثبّت):** نظام **Windows 10 / 11 (x64)** مع وجود **SQL Server LocalDB** (لا يتطلب تثبيت Visual Studio أو .NET SDK لأن حزمة `LaundryShopManager-Setup.exe` ذاتية الاحتواء `Self-Contained`).
- **للتطوير من المصدر:** **.NET 8.0 SDK** (أو أحدث)، **Visual Studio 2022+**، و**SQL Server LocalDB**.
