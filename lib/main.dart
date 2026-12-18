import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() => runApp(const ManagementQuizApp());

class ManagementQuizApp extends StatelessWidget {
  const ManagementQuizApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: '管理学·考试通',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF315FCB)),
      scaffoldBackgroundColor: const Color(0xFFF5F7FB),
    ),
    home: const MainPage(),
  );
}

class Chapter {
  final int number;
  final String title;
  const Chapter(this.number, this.title);
}

const chapters = <Chapter>[
  Chapter(0, '绪论'), Chapter(1, '管理导论'),
  Chapter(2, '管理理论的历史演变'), Chapter(3, '决策与决策过程'),
  Chapter(4, '环境分析与理性决策'), Chapter(5, '决策的实施与调整'),
  Chapter(6, '组织设计'), Chapter(7, '人员配备'),
  Chapter(8, '组织文化'), Chapter(9, '领导的一般理论'),
  Chapter(10, '激励'),
];

class MainPage extends StatefulWidget {
  const MainPage({super.key});
  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int tab = 0;
  Set<String> completed = {};
  Set<String> wrong = {};
  Set<String> favorites = {};

  @override
  void initState() { super.initState(); _load(); }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      completed = (prefs.getStringList('completed') ?? []).toSet();
      wrong = (prefs.getStringList('wrong') ?? []).toSet();
      favorites = (prefs.getStringList('favorites') ?? []).toSet();
    });
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('completed', completed.toList());
    await prefs.setStringList('wrong', wrong.toList());
    await prefs.setStringList('favorites', favorites.toList());
  }

  void _openChapter(Chapter chapter) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => ChapterPage(chapter: chapter)));
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeTab(done: completed.length, wrong: wrong.length, onTab: (v) => setState(() => tab = v), onChapter: _openChapter),
      ChaptersTab(onOpen: _openChapter),
      const MemorizeTab(),
      ReviewTab(wrongCount: wrong.length, favoriteCount: favorites.length),
      ProfileTab(done: completed.length, wrong: wrong.length, favorites: favorites.length),
    ];
    return Scaffold(
      body: IndexedStack(index: tab, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (v) => setState(() => tab = v),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: '首页'),
          NavigationDestination(icon: Icon(Icons.menu_book_outlined), label: '章节'),
          NavigationDestination(icon: Icon(Icons.style_outlined), label: '背诵'),
          NavigationDestination(icon: Icon(Icons.assignment_outlined), label: '复习'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: '我的'),
        ],
      ),
    );
  }
}

class HomeTab extends StatelessWidget {
  final int done, wrong;
  final ValueChanged<int> onTab;
  final ValueChanged<Chapter> onChapter;
  const HomeTab({super.key, required this.done, required this.wrong, required this.onTab, required this.onChapter});

  @override
  Widget build(BuildContext context) => SafeArea(
    child: ListView(padding: const EdgeInsets.all(20), children: [
      const Text('管理学 · 考试通', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
      const SizedBox(height: 18),
      Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [Color(0xFF234EA9), Color(0xFF5788E5)]),
          borderRadius: BorderRadius.circular(22),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('每天进步一点点', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text('2019年版《管理学》学习与刷题', style: TextStyle(color: Colors.white70)),
          const SizedBox(height: 20),
          Text('已完成 $done 项学习     待复习 $wrong 道错题', style: const TextStyle(color: Colors.white)),
        ]),
      ),
      const SizedBox(height: 22),
      const Text('学习入口', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      const SizedBox(height: 12),
      GridView.count(
        shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 1.65,
        children: [
          _Feature(icon: Icons.menu_book, title: '章节学习', subtitle: '按教材顺序学习', onTap: () => onTab(1)),
          _Feature(icon: Icons.style, title: '知识背诵', subtitle: '重点概念记忆', onTap: () => onTab(2)),
          _Feature(icon: Icons.quiz, title: '专项练习', subtitle: '四种题型逐步开放', onTap: () => onTab(1)),
          _Feature(icon: Icons.history, title: '错题复习', subtitle: '整理易错知识点', onTap: () => onTab(3)),
        ],
      ),
      const SizedBox(height: 22),
      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        const Text('教材章节', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        TextButton(onPressed: () => onTab(1), child: const Text('全部章节')),
      ]),
      ...chapters.take(4).map((c) => _ChapterTile(chapter: c, onTap: () => onChapter(c))),
      const SizedBox(height: 8),
      const Text('题库将严格依据对应章节资料整理；尚未核对的内容不会作为正式题目发布。', style: TextStyle(color: Colors.grey, fontSize: 12)),
    ]),
  );
}

class ChaptersTab extends StatelessWidget {
  final ValueChanged<Chapter> onOpen;
  const ChaptersTab({super.key, required this.onOpen});
  @override
  Widget build(BuildContext context) => SafeArea(child: ListView(padding: const EdgeInsets.all(20), children: [
    const Text('教材章节', style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
    const SizedBox(height: 6),
    const Text('按2019年版《管理学》资料顺序组织', style: TextStyle(color: Colors.grey)),
    const SizedBox(height: 14),
    ...chapters.map((c) => _ChapterTile(chapter: c, onTap: () => onOpen(c))),
  ]));
}

class ChapterPage extends StatelessWidget {
  final Chapter chapter;
  const ChapterPage({super.key, required this.chapter});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(chapter.title)),
    body: ListView(padding: const EdgeInsets.all(20), children: [
      Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(color: const Color(0xFFEAF0FF), borderRadius: BorderRadius.circular(20)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(chapter.number == 0 ? '绪论' : '第${chapter.number}章', style: const TextStyle(color: Color(0xFF315FCB), fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Text(chapter.title, style: const TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text('本章知识点、题目与解析正在根据资料逐页核对整理。', style: TextStyle(height: 1.5)),
        ]),
      ),
      const SizedBox(height: 18),
      const _InfoCard(
        title: '题库建设中',
        detail: '为保证答案准确，本章内容将在完成教材资料核对后开放。正式题库将包含单选、多选、判断、简答四种题型，并提供参考答案和解析。',
      ),
    ]),
  );
}

class MemorizeTab extends StatefulWidget {
  const MemorizeTab({super.key});
  @override
  State<MemorizeTab> createState() => _MemorizeTabState();
}

class _MemorizeTabState extends State<MemorizeTab> {
  int index = 0;
  bool reveal = false;
  final cards = const [
    ['管理学知识卡片正在整理', '将按教材章节制作概念、理论、原则、流程和易混淆知识点卡片。'],
    ['背诵功能', '点击卡片翻面；后续将增加随机抽背、熟练度标记和间隔复习。'],
  ];
  @override
  Widget build(BuildContext context) {
    final item = cards[index];
    return SafeArea(child: Padding(padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('知识背诵', style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      const Text('先回忆，再翻面核对', style: TextStyle(color: Colors.grey)),
      const SizedBox(height: 20),
      Expanded(child: GestureDetector(
        onTap: () => setState(() => reveal = !reveal),
        child: Container(
          width: double.infinity, padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24)),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            const Icon(Icons.style, size: 38, color: Color(0xFF315FCB)),
            const SizedBox(height: 20),
            Text(reveal ? '说明' : '知识卡片', style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: 14),
            Text(item[reveal ? 1 : 0], textAlign: TextAlign.center, style: const TextStyle(fontSize: 21, fontWeight: FontWeight.bold, height: 1.5)),
            const SizedBox(height: 20),
            const Text('点击卡片翻面', style: TextStyle(color: Colors.grey, fontSize: 12)),
          ]),
        ),
      )),
      const SizedBox(height: 18),
      Row(children: [
        Expanded(child: OutlinedButton(onPressed: index == 0 ? null : () => setState(() { index--; reveal = false; }), child: const Text('上一张'))),
        const SizedBox(width: 12),
        Expanded(child: FilledButton(onPressed: () => setState(() { index = (index + 1) % cards.length; reveal = false; }), child: const Text('下一张'))),
      ]),
    ])));
  }
}

class ReviewTab extends StatelessWidget {
  final int wrongCount, favoriteCount;
  const ReviewTab({super.key, required this.wrongCount, required this.favoriteCount});
  @override
  Widget build(BuildContext context) => SafeArea(child: ListView(padding: const EdgeInsets.all(20), children: [
    const Text('复习中心', style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
    const SizedBox(height: 16),
    _InfoCard(title: '错题本 · $wrongCount', detail: '完成正式题库练习后，答错题目将自动收录，支持重新作答和查看解析。'),
    _InfoCard(title: '我的收藏 · $favoriteCount', detail: '可将重点题目和易混淆知识点加入收藏，方便考前集中复习。'),
  ]));
}

class ProfileTab extends StatelessWidget {
  final int done, wrong, favorites;
  const ProfileTab({super.key, required this.done, required this.wrong, required this.favorites});
  @override
  Widget build(BuildContext context) => SafeArea(child: ListView(padding: const EdgeInsets.all(20), children: [
    const Text('我的学习', style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
    const SizedBox(height: 18),
    Card(child: Padding(padding: const EdgeInsets.all(20), child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
      _Stat(value: '$done', label: '已完成'),
      _Stat(value: '$wrong', label: '错题'),
      _Stat(value: '$favorites', label: '收藏'),
    ]))),
    const SizedBox(height: 16),
    const _InfoCard(title: '永久免费', detail: '不含广告、会员、订阅或内购。学习记录保存在本机，无需注册账号。'),
    const SizedBox(height: 10),
    const Center(child: Text('版本 0.1.0 · 持续更新', style: TextStyle(color: Colors.grey, fontSize: 12))),
  ]));
}

class _Feature extends StatelessWidget {
  final IconData icon;
  final String title, subtitle;
  final VoidCallback onTap;
  const _Feature({required this.icon, required this.title, required this.subtitle, required this.onTap});
  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap, borderRadius: BorderRadius.circular(18),
    child: Container(padding: const EdgeInsets.all(15), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
      Icon(icon, color: const Color(0xFF315FCB), size: 26),
      const SizedBox(height: 8),
      Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 11)),
    ])),
  );
}

class _ChapterTile extends StatelessWidget {
  final Chapter chapter;
  final VoidCallback onTap;
  const _ChapterTile({required this.chapter, required this.onTap});
  @override
  Widget build(BuildContext context) => Card(
    child: ListTile(
      onTap: onTap,
      leading: CircleAvatar(backgroundColor: const Color(0xFFEAF0FF), child: Text(chapter.number == 0 ? '绪' : '${chapter.number}', style: const TextStyle(color: Color(0xFF315FCB)))),
      title: Text(chapter.title, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: const Text('知识点与题库整理中'),
      trailing: const Icon(Icons.chevron_right),
    ),
  );
}

class _InfoCard extends StatelessWidget {
  final String title, detail;
  const _InfoCard({required this.title, required this.detail});
  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 12), padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
      const SizedBox(height: 8),
      Text(detail, style: const TextStyle(color: Colors.black54, height: 1.5)),
    ]),
  );
}

class _Stat extends StatelessWidget {
  final String value, label;
  const _Stat({required this.value, required this.label});
  @override
  Widget build(BuildContext context) => Column(children: [
    Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF315FCB))),
    Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
  ]);
}
