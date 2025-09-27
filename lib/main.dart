import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() => runApp(const TelegramMockApp());

class TelegramMockApp extends StatefulWidget {
  const TelegramMockApp({super.key});
  @override
  State<TelegramMockApp> createState() => _TelegramMockAppState();
}

class _TelegramMockAppState extends State<TelegramMockApp> {
  ThemeMode _mode = ThemeMode.dark;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: _mode,
      theme: _telegramLight,
      darkTheme: _telegramDark,
      home: Directionality(
        textDirection: TextDirection.ltr,
        child: ChatsScreen(
          onToggleTheme: () => setState(() {
            _mode = _mode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
          }),
        ),
      ),
    );
  }
}

/* ======================= THEME & CONSTANTS ======================= */
const _brandBlue = Color(0xFF1B94EA);
const _barDark = Color(0xFF222223);
const _cardDark = Color(0xFF121314);
const _chipDark = Color(0xFF151414);
const _chipActiveDark = Color(0xFF2A2A2B);

const _barLight = Color(0xFFF7F7F9);
const _bgLight = Color(0xFFF5F6F8);
const _textDimLight = Color(0xFF6B7280);
const _cardLight = Colors.white;

final _telegramDark = ThemeData(
  brightness: Brightness.dark,
  useMaterial3: true,
  scaffoldBackgroundColor: const Color(0xFF151414),
  appBarTheme: const AppBarTheme(backgroundColor: _barDark, elevation: 0, centerTitle: true),
  textTheme: const TextTheme(bodyMedium: TextStyle(fontSize: 15)),
  dividerColor: const Color(0xFF2A2A2B),
  navigationBarTheme: const NavigationBarThemeData(
    backgroundColor: _barDark,
    indicatorColor: Colors.transparent,
  ),
  cupertinoOverrideTheme: const CupertinoThemeData(brightness: Brightness.dark),
);

final _telegramLight = ThemeData(
  brightness: Brightness.light,
  useMaterial3: true,
  scaffoldBackgroundColor: _bgLight,
  appBarTheme: const AppBarTheme(backgroundColor: _barLight, elevation: 0, centerTitle: true),
  textTheme: const TextTheme(bodyMedium: TextStyle(fontSize: 15, color: Colors.black87)),
  dividerColor: const Color(0xFFE6E7EB),
  navigationBarTheme: const NavigationBarThemeData(
    backgroundColor: _barLight,
    indicatorColor: Colors.transparent,
  ),
  cupertinoOverrideTheme: const CupertinoThemeData(brightness: Brightness.light),
);

class Dimens {
  // << أصغر من النسخة السابقة >>
  static const double storyOuter = 56;   // كان 66
  static const double storyInner = 50;   // كان 60
  static const double chatAvatar = 44;   // كان 52
  static const double chatTileVPad = 4;  // كان 8
}

/* ============================ SCREEN ============================ */
class ChatsScreen extends StatelessWidget {
  final VoidCallback onToggleTheme;
  const ChatsScreen({super.key, required this.onToggleTheme});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        body: CustomScrollView(
          physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
          slivers: [
            SliverAppBar(
              pinned: true,
              backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
              centerTitle: true,
              title: const Text('المحادثات',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18)),
              leading: IconButton(
                tooltip: 'تحرير',
                icon: const Icon(Icons.edit_outlined),
                onPressed: () {},
              ),
              actions: [
                IconButton(
                  tooltip: 'محادثة جديدة',
                  icon: const Icon(Icons.person_add_outlined),
                  onPressed: () {},
                ),
                IconButton(
                  tooltip: 'تبديل المظهر',
                  icon: Icon(
                    Theme.of(context).brightness == Brightness.dark
                        ? Icons.light_mode_outlined
                        : Icons.dark_mode_outlined,
                  ),
                  onPressed: onToggleTheme,
                ),
                const SizedBox(width: 4),
              ],
              bottom: const PreferredSize(
                // << قللنا ارتفاع الهيدر الكامل >>
                preferredSize: Size.fromHeight(150), // كان 160
                child: Column(
                  children: [
                    SizedBox(height: 6),
                    _StoriesRow(),
                    SizedBox(height: 6),
                    _SearchBar(),
                    SizedBox(height: 6),
                    _TopTabs(),
                    SizedBox(height: 4),
                  ],
                ),
              ),
            ),

            // محتوى التبويبات
            SliverFillRemaining(
              hasScrollBody: true,
              child: TabBarView(
                physics: const BouncingScrollPhysics(),
                children: [
                  _ChatsList(chats: _mockChats),
                  _ChatsList(chats: _mockChats.where((c) => c.unreadCount > 0).toList()),
                  const _EmptySection(text: 'لا توجد مقاطع حالياً'),
                ],
              ),
            ),
          ],
        ),
        bottomNavigationBar: const _BottomBar(currentIndex: 1),
      ),
    );
  }
}

/* ========================== TOP WIDGETS ========================== */
class _StoriesRow extends StatelessWidget {
  const _StoriesRow();

  @override
  Widget build(BuildContext context) {
    final items = _storyLabels;
    final ringColors = [const Color(0xFF54D9F3), _brandBlue];

    return SizedBox(
      // << أصغر >>
      height: Dimens.storyOuter + 24,
      child: ListView.separated(
        padding: const EdgeInsetsDirectional.only(start: 12, end: 8),
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (_, i) {
          final label = items[i];
          return Column(
            children: [
              Container(
                width: Dimens.storyOuter,
                height: Dimens.storyOuter,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(colors: ringColors),
                ),
                padding: const EdgeInsets.all(3),
                child: CircleAvatar(
                  radius: Dimens.storyInner / 2,
                  backgroundColor: const Color(0xFF5B4DB3),
                  child: Text(
                    label.characters.first,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 14.5, // كان 16
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 4), // كان 6
              SizedBox(
                width: Dimens.storyOuter + 8, // كان +10
                child: Text(
                  label,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12, // كان 12.5
                    color: Theme.of(context).brightness == Brightness.dark
                        ? Colors.white
                        : Colors.black87,
                  ),
                ),
              ),
            ],
          );
        },
        separatorBuilder: (_, __) => const SizedBox(width: 8), // كان 10
        itemCount: items.length,
      ),
    );
  }
}

class _SearchBar extends StatelessWidget {
  const _SearchBar();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: CupertinoSearchTextField(
        placeholder: 'بحث',
        // << أنحف >>
        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 10), // كان 10
        prefixInsets: const EdgeInsetsDirectional.fromSTEB(8, 4, 6, 4),
        suffixInsets: const EdgeInsetsDirectional.fromSTEB(6, 4, 8, 4),
        style: const TextStyle(fontSize: 14), // كان 15
        backgroundColor: isDark ? _chipDark : Colors.white,
      ),
    );
  }
}

class _TopTabs extends StatelessWidget {
  const _TopTabs();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Container(
        decoration: BoxDecoration(
          color: isDark ? _chipDark : Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: const TabBar(
          dividerColor: Colors.transparent,
          indicatorSize: TabBarIndicatorSize.tab,
          labelPadding: EdgeInsets.symmetric(vertical: 6), // كان 10
          indicator: BoxDecoration(
            color: _chipActiveDark,
            borderRadius: BorderRadius.all(Radius.circular(12)),
          ),
          tabs: [
            _TabPill(title: 'كل المحادثات'),
            _TabPill(title: 'غير مقروءة', badgeText: '320'),
            _TabPill(title: 'مقاطع'),
          ],
        ),
      ),
    );
  }
}

class _TabPill extends StatelessWidget {
  final String title;
  final String? badgeText;
  const _TabPill({required this.title, this.badgeText});

  @override
  Widget build(BuildContext context) {
    return Row(mainAxisAlignment: MainAxisAlignment.center, children: [
      Text(title, style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600)), // كان 13.5
      if (badgeText != null) ...[
        const SizedBox(width: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          decoration: BoxDecoration(color: _brandBlue, borderRadius: BorderRadius.circular(999)),
          child: Text(badgeText!, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700)),
        ),
      ],
    ]);
  }
}

/* =========================== CHATS LIST =========================== */
class _ChatsList extends StatelessWidget {
  final List<ChatItem> chats;
  const _ChatsList({required this.chats});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return ListView.separated(
      physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
      padding: const EdgeInsets.only(bottom: 8, top: 4), // أصغر
      itemCount: chats.length,
      separatorBuilder: (_, __) => Divider(
        height: 1,
        indent: 58, // كان 72
        thickness: 0.35,
        color: Theme.of(context).dividerColor,
      ),
      itemBuilder: (context, i) {
        final item = chats[i];

        return Dismissible(
          key: ValueKey(item.title + i.toString()),
          background: _slideBg(
            alignEnd: false,
            icon: Icons.archive_outlined,
            label: 'أرشفة',
            color: Colors.teal,
          ),
          secondaryBackground: _slideBg(
            alignEnd: true,
            icon: Icons.delete_outline,
            label: 'حذف',
            color: Colors.redAccent,
          ),
          confirmDismiss: (d) async {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(d == DismissDirection.startToEnd ? 'تمت الأرشفة' : 'تم الحذف'),
                duration: const Duration(milliseconds: 900),
              ),
            );
            return false; // للعرض فقط
          },
          child: Container(
            decoration: BoxDecoration(
              gradient: isDark
                  ? const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0x161E1F22), Color(0x06000000)],
              )
                  : null,
              color: isDark ? _cardDark : _cardLight,
            ),
            child: _ChatTile(item: item),
          ),
        );
      },
    );
  }

  Widget _slideBg({
    required bool alignEnd,
    required IconData icon,
    required String label,
    required Color color,
  }) {
    return Container(
      alignment: alignEnd ? Alignment.centerRight : Alignment.centerLeft,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      color: color,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (!alignEnd) ...[
            Icon(icon, size: 20, color: Colors.white), const SizedBox(width: 6),
            Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
          ] else ...[
            Text(label, style: const TextStyle(fontWeight: FontWeight.w700)), const SizedBox(width: 6),
            Icon(icon, size: 20, color: Colors.white),
          ]
        ],
      ),
    );
  }
}

class _ChatTile extends StatelessWidget {
  final ChatItem item;
  const _ChatTile({required this.item});

  @override
  Widget build(BuildContext context) {
    final muted = item.isMuted;
    final verified = item.isVerified;
    final hasUnread = item.unreadCount > 0;

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: Dimens.chatTileVPad),
      minLeadingWidth: 0,
      leading: CircleAvatar(
        radius: Dimens.chatAvatar / 2, // 22
        backgroundColor: item.avatarColor,
        child: Text(
          item.avatarText,
          style: const TextStyle(
            fontSize: 14.5, // كان 16
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
      ),
      title: Row(
        children: [
          Flexible(
            child: Text(
              item.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15), // كان 16
            ),
          ),
          if (verified) const SizedBox(width: 4),
          if (verified) const Icon(Icons.verified, size: 16),
          if (muted) const SizedBox(width: 4),
          if (muted) const Icon(Icons.volume_off, size: 16),
        ],
      ),
      subtitle: Text(
        item.preview,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: 13, // أصغر
          color: Theme.of(context).brightness == Brightness.dark
              ? Colors.white.withOpacity(0.75)
              : _textDimLight,
        ),
      ),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            item.timeLabel,
            style: TextStyle(
              fontSize: 12,
              color: Theme.of(context).brightness == Brightness.dark
                  ? Colors.white.withOpacity(0.7)
                  : _textDimLight,
            ),
          ),
          const SizedBox(height: 4), // كان 6
          if (hasUnread)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration:
              BoxDecoration(color: _brandBlue, borderRadius: BorderRadius.circular(999)),
              child: Text(
                item.unreadCount.toString(),
                style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700), // أصغر
              ),
            ),
        ],
      ),
      onTap: () {},
    );
  }
}

/* ========================= BOTTOM NAV BAR ========================= */
class _BottomBar extends StatelessWidget {
  final int currentIndex;
  const _BottomBar({required this.currentIndex});

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: currentIndex,
      destinations: const [
        NavigationDestination(icon: Icon(Icons.settings_outlined), label: 'الإعدادات'),
        NavigationDestination(icon: Icon(Icons.chat_bubble_outline), label: 'المحادثات'),
        NavigationDestination(icon: Icon(Icons.people_outline), label: 'جهات الاتصال'),
      ],
    );
  }
}

/* ============================ MODELS/DATA ============================ */
class ChatItem {
  final String title;
  final String preview;
  final String timeLabel;
  final int unreadCount;
  final bool isMuted;
  final bool isVerified;
  final Color avatarColor;
  final String avatarText;

  ChatItem({
    required this.title,
    required this.preview,
    required this.timeLabel,
    this.unreadCount = 0,
    this.isMuted = false,
    this.isVerified = false,
    required this.avatarColor,
    required this.avatarText,
  });
}

final _storyLabels = <String>['قصتي', 'ق/ا', 'زبون', 'العامل', 'علي'];

final _mockChats = <ChatItem>[
  ChatItem(
    title: 'اقتباسات ستوريات مُشاعر •',
    preview: '🌸 يبع ملابس رجالية درجة أولى يفيدكم',
    timeLabel: '9:33 PM',
    isMuted: true,
    avatarColor: const Color(0xFF444444),
    avatarText: 'اق',
  ),
  ChatItem(
    title: 'عبارات | ليطمئن قلبي',
    preview: '🌸 يبع ملابس رجالية درجة أولى يفيدكم',
    timeLabel: '9:32 PM',
    isMuted: true,
    avatarColor: const Color(0xFF735D5E),
    avatarText: 'عب',
    unreadCount: 3,
  ),
  ChatItem(
    title: 'Respawn',
    preview: 'When you get new neighbours in Rust 🤭   RESPAWN',
    timeLabel: '9:02 PM',
    isMuted: true,
    avatarColor: const Color(0xFF101010),
    avatarText: 'R',
  ),
  ChatItem(
    title: 'Sergei Sergienko',
    preview: '🌎 Here are three recent stories from the world of science and tech…',
    timeLabel: '8:17 PM',
    isVerified: true,
    avatarColor: const Color(0xFF0F3B57),
    avatarText: 'SS',
  ),
  ChatItem(
    title: '1win news',
    preview: 'Unusual raves for freelancers and students have emerged in Australia…',
    timeLabel: '8:07 PM',
    isMuted: true,
    avatarColor: const Color(0xFF1A1A1A),
    avatarText: '1w',
  ),
  ChatItem(
    title: 'ملتقى طلاب تونتك ملخصات ونما',
    preview: '.... ..... \nكيف؟؟؟',
    timeLabel: '5:02 PM',
    isMuted: true,
    avatarColor: const Color(0xFF0B2E4F),
    avatarText: 'IUT',
  ),
  ChatItem(
    title: 'TrueCaller تروكولر',
    preview: 'وأخيراً وفرنا لكم البوت الذي يرسل لكم معلومات الرقم بسهولة وسرعة!…',
    timeLabel: '4:23 PM',
    isMuted: true,
    avatarColor: const Color(0xFF1A1A1A),
    avatarText: 'TC',
  ),
];

/* ============================== HELPERS ============================== */
class _EmptySection extends StatelessWidget {
  final String text;
  const _EmptySection({required this.text});
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        text,
        style: TextStyle(
          color: Theme.of(context).brightness == Brightness.dark ? Colors.white70 : _textDimLight,
        ),
      ),
    );
  }
}
