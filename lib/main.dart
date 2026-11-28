
import 'package:flutter/material.dart';

void main() => runApp(const KalaboomApp());

const ink = Color(0xFF102C35);
const orange = Color(0xFFF5A94D);
const green = Color(0xFF329B78);
const canvas = Color(0xFFF5F6F3);

class KalaboomApp extends StatelessWidget {
  const KalaboomApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'کالابوم',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: canvas,
        colorScheme: ColorScheme.fromSeed(seedColor: green),
        fontFamily: 'Roboto',
        appBarTheme: const AppBarTheme(
          backgroundColor: canvas,
          foregroundColor: ink,
          elevation: 0,
          centerTitle: false,
        ),
      ),
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: MainShell(),
      ),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int index = 0;
  final pages = const [
    HomePage(),
    SearchPage(),
    AddListingPage(),
    FavoritesPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: pages[index]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (v) => setState(() => index = v),
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFFE4F1EB),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'خانه'),
          NavigationDestination(icon: Icon(Icons.search), label: 'جست‌وجو'),
          NavigationDestination(icon: Icon(Icons.add_circle_outline), label: 'ثبت آگهی'),
          NavigationDestination(icon: Icon(Icons.favorite_border), label: 'علاقه‌مندی'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'حساب من'),
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

 static final ValueNotifier<String?> selectedCity = ValueNotifier<String?>(null);

static const cities = [
  'تهران', 'مشهد', 'اصفهان', 'شیراز', 'تبریز', 'کرج',
  'اهواز', 'قم', 'کرمانشاه', 'رشت', 'ارومیه', 'یزد',
];
  final categories = const [
    ('موبایل', Icons.phone_android),
    ('دیجیتال', Icons.laptop_mac),
    ('خانه', Icons.chair_alt),
    ('پوشاک', Icons.checkroom),
    ('خودرو', Icons.directions_car),
    ('وسایل نقلیه', Icons.pedal_bike),
    ('اسباب‌بازی', Icons.toys),
    ('همه کالاها', Icons.grid_view),
  ];

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 12, 18, 8),
            child: Row(
              children: [
                Container(
                  width: 46, height: 46,
                  decoration: BoxDecoration(color: orange, borderRadius: BorderRadius.circular(15)),
                  child: const Icon(Icons.storefront_rounded, color: ink, size: 27),
                ),
                const SizedBox(width: 10),
                const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('کالابوم', style: TextStyle(fontSize: 23, fontWeight: FontWeight.w900, color: ink)),
                  Text('بازارچه خرید و فروش', style: TextStyle(fontSize: 11, color: Colors.black54)),
                ]),
                const Spacer(),
                                ValueListenableBuilder<String?>(
                  valueListenable: HomePage.selectedCity,
                  builder: (context, city, _) => TextButton.icon(
                    onPressed: () async {
                      final picked = await showModalBottomSheet<String>(
                        context: context,
                        builder: (ctx) => Directionality(
                          textDirection: TextDirection.rtl,
                          child: ListView(
                            children: [
                              const Padding(
                                padding: EdgeInsets.all(16),
                                child: Text('انتخاب شهر', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                              ),
                              for (final c in HomePage.cities)
                                ListTile(
                                  title: Text(c),
                                  trailing: c == city ? const Icon(Icons.check, color: green) : null,
                                  onTap: () => Navigator.pop(ctx, c),
                                ),
                            ],
                          ),
                        ),
                      );
                      if (picked != null) HomePage.selectedCity.value = picked;
                    },
                    icon: const Icon(Icons.location_on_outlined, size: 18),
                    label: Text(city ?? 'انتخاب شهر'),
                  ),
                ),
                IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none_rounded)),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'دنبال چه چیزی می‌گردی؟',
                prefixIcon: const Icon(Icons.search),
                filled: true, fillColor: Colors.white,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
              ),
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Container(
            margin: const EdgeInsets.fromLTRB(18, 8, 18, 18),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(color: ink, borderRadius: BorderRadius.circular(22)),
            child: Row(children: [
              const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('خرید نزدیک‌تر،', style: TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.bold)),
                Text('انتخاب هوشمندتر!', style: TextStyle(color: orange, fontSize: 21, fontWeight: FontWeight.bold)),
                SizedBox(height: 8),
                Text('کالاهای موردنظرت رو در بازارچه پیدا کن', style: TextStyle(color: Colors.white70, fontSize: 12)),
              ])),
              const Icon(Icons.shopping_bag_rounded, color: orange, size: 58),
            ]),
          ),
        ),
        const SliverToBoxAdapter(child: SectionTitle(title: 'دسته‌بندی‌ها', action: 'همه')),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          sliver: SliverGrid(
            delegate: SliverChildBuilderDelegate((context, i) {
              final item = categories[i];
              return Container(
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
                child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Icon(item.$2, color: green, size: 27),
                  const SizedBox(height: 7),
                  Text(item.$1, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                ]),
              );
            }, childCount: categories.length),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4, mainAxisSpacing: 10, crossAxisSpacing: 10, childAspectRatio: .95,
            ),
          ),
        ),
        const SliverToBoxAdapter(child: SectionTitle(title: 'آگهی‌های تازه', action: 'مشاهده همه')),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(18, 0, 18, 24),
          sliver: SliverGrid(
            delegate: SliverChildBuilderDelegate((context, i) => ProductCard(
              title: ['گوشی هوشمند', 'مبل راحتی', 'دوچرخه شهری', 'لپ‌تاپ'][i],
              price: ['قیمت توافقی', '۱۲٬۵۰۰٬۰۰۰ تومان', '۴٬۸۰۰٬۰۰۰ تومان', 'قیمت توافقی'][i],
              icon: [Icons.phone_iphone, Icons.weekend, Icons.pedal_bike, Icons.laptop][i],
            ), childCount: 4),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, mainAxisSpacing: 12, crossAxisSpacing: 12, childAspectRatio: .88,
            ),
          ),
        ),
      ],
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String title, action;
  const SectionTitle({super.key, required this.title, required this.action});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(18, 12, 18, 12),
    child: Row(children: [
      Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: ink)),
      const Spacer(),
      Text(action, style: const TextStyle(color: green, fontSize: 12, fontWeight: FontWeight.w600)),
    ]),
  );
}

class ProductCard extends StatelessWidget {
  final String title, price;
  final IconData icon;
  const ProductCard({super.key, required this.title, required this.price, required this.icon});
  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(17)),
    clipBehavior: Clip.antiAlias,
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Expanded(child: Container(
        width: double.infinity, color: const Color(0xFFE8EFEB),
        child: Icon(icon, color: green, size: 54),
      )),
      Padding(padding: const EdgeInsets.fromLTRB(10, 9, 10, 10), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
        const SizedBox(height: 5),
        Text(price, style: const TextStyle(color: green, fontWeight: FontWeight.w700, fontSize: 11)),
        const SizedBox(height: 4),
                ValueListenableBuilder<String?>(
          valueListenable: HomePage.selectedCity,
          builder: (context, city, _) => Row(children: [
            const Icon(Icons.location_on_outlined, size: 13, color: Colors.grey),
            Text(city ?? 'شهر شما', style: const TextStyle(fontSize: 10, color: Colors.grey)),
          ]),
        ),
      ])),
    ]),
  );
}

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});
  @override
  Widget build(BuildContext context) => const SimplePage(
    title: 'جست‌وجو',
    child: TextField(decoration: InputDecoration(hintText: 'نام کالا یا دسته‌بندی...', prefixIcon: Icon(Icons.search), filled: true, border: OutlineInputBorder())),
  );
}

class AddListingPage extends StatelessWidget {
  const AddListingPage({super.key});
  @override
  Widget build(BuildContext context) => SimplePage(
    title: 'ثبت آگهی',
    child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const Text('کالای خودت رو برای فروش معرفی کن.', style: TextStyle(color: Colors.black54)),
      const SizedBox(height: 18),
      OutlinedButton.icon(onPressed: () {}, icon: const Icon(Icons.add_a_photo_outlined), label: const Text('افزودن عکس کالا'), style: OutlinedButton.styleFrom(padding: const EdgeInsets.all(22))),
      const SizedBox(height: 14),
      const TextField(decoration: InputDecoration(labelText: 'عنوان آگهی', border: OutlineInputBorder())),
      const SizedBox(height: 12),
      const TextField(decoration: InputDecoration(labelText: 'قیمت (تومان)', border: OutlineInputBorder())),
      const SizedBox(height: 12),
      const TextField(maxLines: 3, decoration: InputDecoration(labelText: 'توضیحات کالا', border: OutlineInputBorder())),
      const SizedBox(height: 18),
      FilledButton(onPressed: () {}, child: const Text('ادامه ثبت آگهی')),
    ]),
  );
}

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});
  @override
  Widget build(BuildContext context) => const SimplePage(title: 'علاقه‌مندی‌ها', child: Center(child: Text('هنوز کالایی ذخیره نکرده‌ای.')));
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});
  @override
  Widget build(BuildContext context) => SimplePage(
    title: 'حساب کاربری',
    child: Column(children: [
      const CircleAvatar(radius: 38, backgroundColor: Color(0xFFE4F1EB), child: Icon(Icons.person, size: 40, color: green)),
      const SizedBox(height: 12),
      const Text('به کالابوم خوش آمدی', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
      const SizedBox(height: 6),
      const Text('برای استفاده از امکانات وارد حساب شو.', style: TextStyle(color: Colors.black54)),
      const SizedBox(height: 18),
      FilledButton.icon(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const Directionality(textDirection: TextDirection.rtl, child: LoginPage()))), icon: const Icon(Icons.login), label: const Text('ورود / ثبت‌نام')),
    ]),
  );
}

class SimplePage extends StatelessWidget {
  final String title;
  final Widget child;
  const SimplePage({super.key, required this.title, required this.child});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(20),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title, style: const TextStyle(fontSize: 23, fontWeight: FontWeight.bold, color: ink)),
      const SizedBox(height: 20),
      Expanded(child: child),
    ]),
  );
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final phone = TextEditingController();
  final code = TextEditingController();
  bool sent = false;

  @override
  void dispose() {
    phone.dispose();
    code.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('ورود به کالابوم')),
    body: Padding(
      padding: const EdgeInsets.all(22),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        const SizedBox(height: 25),
        const Icon(Icons.storefront_rounded, color: green, size: 58),
        const SizedBox(height: 18),
        const Text('خوش اومدی!', textAlign: TextAlign.center, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: ink)),
        const SizedBox(height: 8),
        const Text('شماره موبایلت رو وارد کن تا وارد بازارچه بشی.', textAlign: TextAlign.center, style: TextStyle(color: Colors.black54)),
        const SizedBox(height: 28),
        TextField(controller: phone, keyboardType: TextInputType.phone, decoration: const InputDecoration(labelText: 'شماره موبایل', hintText: '09xxxxxxxxx', border: OutlineInputBorder())),
        if (sent) ...[
          const SizedBox(height: 14),
          TextField(controller: code, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'کد تأیید', border: OutlineInputBorder())),
        ],
        const SizedBox(height: 18),
        FilledButton(
          onPressed: () {
            if (!sent && phone.text.trim().length >= 10) {
              setState(() => sent = true);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('این نسخه نمایشی است؛ ارسال پیامک هنوز متصل نشده است.')));
            } else if (sent) {
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('برای فعال‌سازی ورود، سرویس پیامکی و بک‌اند باید متصل شوند.')));
            }
          },
          child: Text(sent ? 'تأیید کد' : 'دریافت کد تأیید'),
        ),
        const Spacer(),
        const Text('با ادامه، شرایط استفاده و حریم خصوصی را می‌پذیری.', textAlign: TextAlign.center, style: TextStyle(fontSize: 11, color: Colors.grey)),
      ]),
    ),
  );
}
