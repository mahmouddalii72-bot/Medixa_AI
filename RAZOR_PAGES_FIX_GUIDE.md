# Razor Pages Automated Fix Tool - دليل الاستخدام الشامل

## 📋 نظرة عامة

هذا الدليل يشرح كيفية استخدام الأداة الآلية لإصلاح المشاكل الشائعة في مشاريع Razor Pages بشكل منظم وفعال.

## 🛠️ الأداة: `razor-pages-fix-tool.ps1`

أداة PowerShell شاملة مصممة لاكتشاف وإصلاح المشاكل الشائعة في صفحات Razor Pages تلقائياً.

## 🚀 كيفية الاستخدام

### 1. التحليل فقط (لا إصلاح)
```powershell
.\razor-pages-fix-tool.ps1 -AnalyzeOnly -Verbose
```

### 2. إصلاح ملفات Model المفقودة
```powershell
.\razor-pages-fix-tool.ps1 -FixModels -Verbose
```

### 3. إصلاح مشاكل CSS
```powershell
.\razor-pages-fix-tool.ps1 -FixCSS -Verbose
```

### 4. إصلاح مشاكل التنقل
```powershell
.\razor-pages-fix-tool.ps1 -FixNavigation -Verbose
```

### 5. إصلاح شامل (كل المشاكل)
```powershell
.\razor-pages-fix-tool.ps1 -FixModels -FixCSS -FixNavigation -Verbose
```

### 6. تحليل وإصلاح مشروع معين
```powershell
.\razor-pages-fix-tool.ps1 -ProjectPath "C:\Path\To\Your\Project" -FixModels -FixCSS -FixNavigation
```

## 🔍 المشاكل التي يتم اكتشافها

### 1. مشاكل Model
- ❌ ملفات Model المفقودة
- ❌ مراجع Model غير صحيحة
- ❌ عدم تطابق اسم Model مع الصفحة

### 2. مشاكل CSS
- ❌ كتل @media غير مغلقة
- ❌ وسوم <style> غير مغلقة
- ❌ وسوم <script> غير مغلقة
- ❌ أخطاء بناء جملة CSS

### 3. مشاكل التنقل
- ❌ JavaScript يمنع عمل الروابط
- ❌ مشاكل في القوائم الجانبية
- ❌ عدم تحديث الحالة النشطة

## 📋 منهجية الإصلاح المنظم

### المرحلة الأولى: التحليل والتشخيص
1. تشغيل الأداة مع `-AnalyzeOnly`
2. مراجعة تقرير المشاكل
3. تحديد الأولويات

### المرحلة الثانية: الإصلاح التدريجي
1. إصلاح ملفات Model أولاً
2. إصلاح مشاكل CSS
3. إصلاح مشاكل التنقل
4. اختبار كل مرحلة

### المرحلة الثالثة: التحقق والاختبار
1. إعادة بناء المشروع
2. اختبار جميع الصفحات
3. التحقق من التنقل

## 🎯 أفضل الممارسات

### قبل الإصلاح
- 📂 إنشاء نسخة احتياطية من المشروع
- 🔍 تحليل المشاكل أولاً
- 📋 توثيق المشاكل المكتشفة

### أثناء الإصلاح
- 🔄 الإصلاح تدريجياً (مرحلة بمرحلة)
- ✅ الاختبار بعد كل مرحلة
- 📝 تسجيل التغييرات

### بعد الإصلاح
- 🏗️ إعادة بناء المشروع
- 🧪 اختبار شامل
- 📊 مراجعة الأداء

## 🚨 حالات خاصة

### 1. مشاريع كبيرة
```powershell
# تقسيم الإصلاح إلى مراحل
.\razor-pages-fix-tool.ps1 -AnalyzeOnly
# مراجعة التقرير ثم الإصلاح selective
.\razor-pages-fix-tool.ps1 -FixModels
.\razor-pages-fix-tool.ps1 -FixCSS
.\razor-pages-fix-tool.ps1 -FixNavigation
```

### 2. مشاريع متعددة
```powershell
# إنشاء script لمعالجة مشاريع متعددة
$projects = @("C:\Project1", "C:\Project2", "C:\Project3")
foreach ($project in $projects) {
    Write-Host "Processing: $project"
    .\razor-pages-fix-tool.ps1 -ProjectPath $project -FixModels -FixCSS -FixNavigation
}
```

### 3. الصيانة الدورية
```powershell
# تشغيل دوري للتحقق من المشاكل
.\razor-pages-fix-tool.ps1 -AnalyzeOnly -Verbose
```

## 🛡️ السلامة والحماية

### النسخ الاحتياطي
```powershell
# إنشاء نسخة احتياطية قبل الإصلاح
$backupPath = "C:\Backups\Project_$(Get-Date -Format 'yyyyMMdd_HHmmss')"
Copy-Item -Path $ProjectPath -Destination $backupPath -Recurse
```

### التحقق من التغييرات
```powershell
# مقارنة الملفات قبل وبعد الإصلاح
git diff
# أو
Get-ChildItem -Recurse | Where-Object { $_.LastWriteTime -gt (Get-Date).AddMinutes(-30) }
```

## 🔧 استكشاف الأخطاء وحلها

### مشاكل شائعة
1. **أذون PowerShell**: تشغيل كمسؤول
2. **مسارات الملفات**: التحقق من المسارات الصحيحة
3. **مشاكل الترميز**: استخدام UTF-8 encoding
4. **ذاكرة التخزين المؤقت**: مسح ذاكرة التخزين المؤقت للمتصفح

### رسائل الخطأ الشائعة
- `Access denied`: تشغيل كمسؤول
- `File not found`: التحقق من المسارات
- `Build failed`: مراجعة سجلات الأخطاء

## 📊 التقارير والتحليلات

### تقرير المشاكل
```
🚨 Found 5 files with issues:

📄 C:\Project\Pages\Test.cshtml
   ❌ Missing Model file
   ❌ Unclosed @media block

📄 C:\Project\Pages\Dashboard.cshtml
   ❌ Navigation issues
```

### تقرير الإصلاح
```
✅ Created Model file: C:\Project\Pages\Test.cshtml.cs
🔧 Fixed CSS issues in: C:\Project\Pages\Test.cshtml
🔧 Fixed navigation issues in: C:\Project\Pages\Dashboard.cshtml
```

## 🚀 التكامل مع CI/CD

### GitHub Actions
```yaml
name: Razor Pages Fix
on: [push]
jobs:
  fix:
    runs-on: windows-latest
    steps:
    - uses: actions/checkout@v2
    - name: Fix Razor Pages
      run: .\razor-pages-fix-tool.ps1 -FixModels -FixCSS -FixNavigation
```

### Azure DevOps
```yaml
- task: PowerShell@2
  inputs:
    filePath: 'razor-pages-fix-tool.ps1'
    arguments: '-FixModels -FixCSS -FixNavigation'
```

## 📞 الدعم والمساعدة

### الحصول على المساعدة
1. مراجعة هذا الدليل
2. تشغيل الأداة مع `-Verbose` للمزيد من التفاصيل
3. التحقق من سجلات الأخطاء
4. البحث عن حلول للمشاكل الشائعة

### تحسين الأداة
- إضافة المشاكل الجديدة المكتشفة
- تحسين خوارزميات الإصلاح
- إضافة المزيد من التحققات

---

## 🎉 الخلاصة

هذه الأداة توفر طريقة منظمة وآلية لإصلاح المشاكل الشائعة في Razor Pages، مما يوفر الوقت والجهد ويضمن جودة الكود.

**تذكر:** دائماً قم بإنشاء نسخة احتياطية قبل الإصلاح، واستخدم الأداة بشكل تدريجي للتأكد من أفضل النتائج.
