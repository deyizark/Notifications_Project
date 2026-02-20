import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

final FlutterLocalNotificationsPlugin pluginNotifikasyon =
    FlutterLocalNotificationsPlugin();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  const AndroidInitializationSettings konfigurasjonAndroid =
      AndroidInitializationSettings('@mipmap/ic_launcher');

  const DarwinInitializationSettings konfigurasjonIOS =
      DarwinInitializationSettings(
        requestAlertPermission: true,
        requestBadgePermission: true,
        requestSoundPermission: true,
      );

  const InitializationSettings konfigurasjonJeneral = InitializationSettings(
    android: konfigurasjonAndroid,
    iOS: konfigurasjonIOS,
  );

  await pluginNotifikasyon.initialize(konfigurasjonJeneral);

  await pluginNotifikasyon
      .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin
      >()
      ?.requestNotificationsPermission();

  await pluginNotifikasyon
      .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin
      >()
      ?.requestExactAlarmsPermission();

  await pluginNotifikasyon
      .resolvePlatformSpecificImplementation<
        IOSFlutterLocalNotificationsPlugin
      >()
      ?.requestPermissions(alert: true, badge: true, sound: true);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const HomeScreen(),
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // 1. Grouped Notification

  Future<void> voyeNotifikasyonGwoup() async {
    const String kleGwoup = 'gwoup_travay';

    const AndroidNotificationDetails detayPremye = AndroidNotificationDetails(
      'kanal_gwoup',
      'Notifikasyon Gwoup',
      importance: Importance.max,
      priority: Priority.high,
      groupKey: kleGwoup,
    );

    const AndroidNotificationDetails detayDezyem = AndroidNotificationDetails(
      'kanal_gwoup',
      'Notifikasyon Gwoup',
      importance: Importance.max,
      priority: Priority.high,
      groupKey: kleGwoup,
    );

    const AndroidNotificationDetails detayRezime = AndroidNotificationDetails(
      'kanal_gwoup',
      'Notifikasyon Gwoup',
      importance: Importance.max,
      priority: Priority.high,
      groupKey: kleGwoup,
      setAsGroupSummary: true,
      styleInformation: InboxStyleInformation(
        [],
        contentTitle: '2 nouvo notifikasyon',
        summaryText: 'Gwoup travay',
      ),
    );

    await pluginNotifikasyon.show(
      11,
      "Tcheke Rapò a",
      "Manajè w mande ou pou soumèt rapò semèn nan.",
      const NotificationDetails(
        android: detayPremye,
        iOS: DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: true,
        ),
      ),
    );

    await pluginNotifikasyon.show(
      22,
      "Reyinyon Demen",
      "Pa bliye reyinyon ekip la a 9è dimaten.",
      const NotificationDetails(
        android: detayDezyem,
        iOS: DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: true,
        ),
      ),
    );

    await pluginNotifikasyon.show(
      33,
      "Gwoup Travay",
      "Ou gen 2 nouvo mesaj nan gwoup travay la.",
      const NotificationDetails(
        android: detayRezime,
        iOS: DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: true,
        ),
      ),
    );
  }

  // 2. Inbox Style Notification

  Future<void> voyeNotifikasyonBwat() async {
    const AndroidNotificationDetails detayBwat = AndroidNotificationDetails(
      'kanal_bwat',
      'Notifikasyon Bwat Resepsyon',
      importance: Importance.max,
      priority: Priority.high,
      styleInformation: InboxStyleInformation(
        [
          "Wobè: Èske ou ka vin bonè demen?",
          "Mariz: Dosye a prèt pou siyen.",
          "Pyè: Mèsi pou èd ou te ban mwen an.",
          "Karin: Reyinyon an deplase a 3è.",
          "Jak: Pwojè a fini avèk siksè!",
        ],
        contentTitle: "5 mesaj ou pa li yo",
        summaryText: "5 mesaj ki rete",
      ),
    );

    await pluginNotifikasyon.show(
      44,
      "Bwat Resepsyon",
      "Ou gen 5 nouvo mesaj ki ap tann ou.",
      const NotificationDetails(
        android: detayBwat,
        iOS: DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: true,
        ),
      ),
    );
  }

  // 3. Action Notification

  Future<void> voyeNotifikasyonAksyon() async {
    const AndroidNotificationDetails detayAksyon = AndroidNotificationDetails(
      'kanal_aksyon',
      'Notifikasyon Aksyon',
      importance: Importance.max,
      priority: Priority.high,
      actions: [
        AndroidNotificationAction('wi', 'Wi, dakò'),
        AndroidNotificationAction('non', 'Non, mèsi'),
      ],
    );

    await pluginNotifikasyon.show(
      55,
      "Envitasyon Resevwa",
      "Vwazen ou envite ou nan yon fèt samdi swa. Ki repons ou?",
      const NotificationDetails(
        android: detayAksyon,
        iOS: DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: true,
        ),
      ),
    );
  }

  // 4. Big Text Notification

  Future<void> voyeNotifikasyonGwoTeks() async {
    const AndroidNotificationDetails detayGwoTeks = AndroidNotificationDetails(
      'kanal_gwo_teks',
      'Notifikasyon Gwo Tèks',
      importance: Importance.max,
      priority: Priority.high,
      styleInformation: BigTextStyleInformation(
        "Felisitasyon! Aplikasyon ou a aksepte nan pwogram devlopman "
        "nou an. Nou te egzamine tout pwojè ki te soumèt yo epi nou "
        "chwazi pa ou pami pi bon yo. Nou pral kontakte ou nan 48 è "
        "kap vini yo pou ba ou plis detay sou etap yo kap swiv yo.",
        htmlFormatBigText: true,
        contentTitle: "Bon Nouvèl pou Ou!",
        summaryText: "Depliye pou li tout mesaj la",
      ),
    );

    await pluginNotifikasyon.show(
      66,
      "Bon Nouvèl pou Ou!",
      "Depliye pou li tout mesaj la...",
      const NotificationDetails(
        android: detayGwoTeks,
        iOS: DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: true,
        ),
      ),
    );
  }

  // 5. Immediate Notification

  Future<void> voyeNotifikasyonKounyea() async {
    const AndroidNotificationDetails detayImedya = AndroidNotificationDetails(
      'kanal_imedya',
      'Notifikasyon Imedya',
      importance: Importance.max,
      priority: Priority.high,
    );

    await pluginNotifikasyon.show(
      77,
      "Rapèl Rapid ",
      "Ou gen yon travay pou fini jodia. Pa kite li pou demen!",
      const NotificationDetails(
        android: detayImedya,
        iOS: DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: true,
        ),
      ),
    );
  }

  void _montreMesaj(String mesaj) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(mesaj),
        duration: const Duration(seconds: 2),
        backgroundColor: Colors.green.shade700,
      ),
    );
  }

  Widget batieBouton({
    required String tit,
    required String eksplikasyon,
    required VoidCallback aksyon,
    bool aktif = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        children: [
          SizedBox(
            width: double.infinity,
            height: 60,
            child: OutlinedButton(
              onPressed: aksyon,
              style: OutlinedButton.styleFrom(
                side: BorderSide(
                  color: aktif ? Colors.green.shade700 : Colors.black,
                  width: 1.5,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                backgroundColor: aktif ? Colors.green.shade50 : Colors.white,
              ),
              child: Text(
                tit,
                style: TextStyle(
                  fontSize: 16,
                  color: aktif ? Colors.green.shade700 : Colors.black87,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            eksplikasyon,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green.shade700,
        title: const Text(
          "Notification Demo",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        child: Column(
          children: [
            batieBouton(
              tit: "Grouped Notification",
              eksplikasyon:
                  "Regwoup plizyè notifikasyon ansanm anba yon sèl tèt.",
              aksyon: () async {
                await voyeNotifikasyonGwoup();
                _montreMesaj("Notifikasyon gwoup voye!");
              },
            ),
            batieBouton(
              tit: "Inbox Style Notification",
              eksplikasyon:
                  "Afiche plizyè mesaj nan yon sèl notifikasyon ou ka depliye.",
              aksyon: () async {
                await voyeNotifikasyonBwat();
                _montreMesaj("Notifikasyon bwat resepsyon voye!");
              },
            ),
            batieBouton(
              tit: "Action Notification",
              eksplikasyon:
                  "Notifikasyon ak bouton repons dirèk: Wi dakò oswa Non mèsi.",
              aksyon: () async {
                await voyeNotifikasyonAksyon();
                _montreMesaj("Notifikasyon aksyon voye!");
              },
            ),
            batieBouton(
              tit: "Big Text Notification",
              eksplikasyon:
                  "Notifikasyon ak yon long mesaj ou ka li lè ou depliye li.",
              aksyon: () async {
                await voyeNotifikasyonGwoTeks();
                _montreMesaj("Notifikasyon gwo tèks voye!");
              },
            ),
            batieBouton(
              tit: "Immediate Notification",
              eksplikasyon:
                  "Voye yon notifikasyon ki parèt touswit sou ekran ou.",
              aksyon: () async {
                await voyeNotifikasyonKounyea();
                _montreMesaj("Notifikasyon imedya voye!");
              },
            ),
          ],
        ),
      ),
    );
  }
}
