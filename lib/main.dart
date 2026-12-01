
import 'package:flutter/material.dart';

void main() {
  runApp(const IraqConnectApp());
}

const Color bg = Color(0xFF071B16);
const Color green = Color(0xFF00B879);
const Color lightGreen = Color(0xFF63E6B2);
const Color cardColor = Color(0xFF102A22);

class IraqConnectApp extends StatelessWidget {
  const IraqConnectApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Iraq Connect',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bg,
        colorScheme: ColorScheme.fromSeed(
          seedColor: green,
          brightness: Brightness.dark,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? selected;

  final accounts = [
    {
      'name': 'حساب فرد',
      'description': 'للطلب والاستفادة من الخدمات',
      'icon': Icons.person,
    },
    {
      'name': 'حساب شركة',
      'description': 'لإدارة الأعمال والطلبات',
      'icon': Icons.business,
    },
    {
      'name': 'حساب سائق',
      'description': 'لاستلام طلبات التوصيل',
      'icon': Icons.local_shipping,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF103B2B), bg, Color(0xFF03110D)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: SafeArea(
            child: ListView(
              padding: const EdgeInsets.all(22),
              children: [
                const Row(
                  children: [
                    Icon(Icons.hub, color: lightGreen, size: 42),
                    SizedBox(width: 12),
                    Text(
                      'IRAQ CONNECT',
                      textDirection: TextDirection.ltr,
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 50),
                const Icon(
                  Icons.hub_rounded,
                  color: lightGreen,
                  size: 100,
                ),
                const SizedBox(height: 25),
                const Text(
                  'كل العراق في مكان واحد',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 27,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'منصة تربط الأفراد والشركات وسائقي التوصيل',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Color(0xFFB4D7C7)),
                ),
                const SizedBox(height: 40),
                const Text(
                  'اختر نوع حسابك',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 18),
                ...accounts.map((account) {
                  final name = account['name'] as String;
                  final isSelected = selected == name;

                  return Card(
                    color: isSelected
                        ? const Color(0xFF17583D)
                        : cardColor,
                    child: ListTile(
                      onTap: () => setState(() => selected = name),
                      leading: Icon(
                        account['icon'] as IconData,
                        color: lightGreen,
                        size: 30,
                      ),
                      title: Text(name),
                      subtitle: Text(account['description'] as String),
                      trailing: Icon(
                        isSelected
                            ? Icons.check_circle
                            : Icons.circle_outlined,
                        color: lightGreen,
                      ),
                    ),
                  );
                }),
                const SizedBox(height: 22),
                SizedBox(
                  height: 55,
                  child: FilledButton(
                    onPressed: selected == null
                        ? null
                        : () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => RegistrationScreen(
                                  accountType: selected!,
                                ),
                              ),
                            );
                          },
                    child: const Text('متابعة'),
                  ),
                ),
                const SizedBox(height: 25),
                const Center(
                  child: Text(
                    'Iraq Connect • العراق',
                    textDirection: TextDirection.ltr,
                    style: TextStyle(color: lightGreen),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class RegistrationScreen extends StatefulWidget {
  final String accountType;

  const RegistrationScreen({
    super.key,
    required this.accountType,
  });

  @override
  State<RegistrationScreen> createState() =>
      _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final formKey = GlobalKey<FormState>();
  final Map<String, TextEditingController> controllers = {};

  bool obscurePassword = true;

  List<String> get fields {
    if (widget.accountType == 'حساب شركة') {
      return [
        'اسم الشركة',
        'اسم المسؤول',
        'رقم الهاتف',
        'البريد الإلكتروني',
        'رقم تسجيل الشركة',
        'عنوان الشركة',
        'كلمة المرور',
      ];
    }

    if (widget.accountType == 'حساب سائق') {
      return [
        'الاسم الكامل',
        'رقم الهاتف',
        'البريد الإلكتروني',
        'نوع المركبة',
        'رقم لوحة المركبة',
        'كلمة المرور',
      ];
    }

    return [
      'الاسم الكامل',
      'رقم الهاتف',
      'البريد الإلكتروني',
      'المحافظة',
      'كلمة المرور',
    ];
  }

  @override
  void dispose() {
    for (final controller in controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  Widget buildField(String field) {
    final isPassword = field == 'كلمة المرور';
    final isPhone = field == 'رقم الهاتف';
    final isEmail = field == 'البريد الإلكتروني';

    final controller = controllers.putIfAbsent(
      field,
      () => TextEditingController(),
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        obscureText: isPassword && obscurePassword,
        keyboardType: isPhone
            ? TextInputType.phone
            : isEmail
                ? TextInputType.emailAddress
                : TextInputType.text,
        textDirection: TextDirection.rtl,
        decoration: InputDecoration(
          labelText: field,
          filled: true,
          fillColor: cardColor,
          prefixIcon: Icon(
            isPassword
                ? Icons.lock_outline
                : isPhone
                    ? Icons.phone
                    : isEmail
                        ? Icons.email
                        : Icons.edit,
            color: lightGreen,
          ),
          suffixIcon: isPassword
              ? IconButton(
                  icon: Icon(
                    obscurePassword
                        ? Icons.visibility
                        : Icons.visibility_off,
                  ),
                  onPressed: () {
                    setState(() {
                      obscurePassword = !obscurePassword;
                    });
                  },
                )
              : null,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        validator: (value) {
          if (value == null || value.trim().isEmpty) {
            return 'يرجى إدخال $field';
          }
          if (isPassword && value.length < 8) {
            return 'كلمة المرور يجب أن تكون 8 أحرف على الأقل';
          }
          if (isEmail && !value.contains('@')) {
            return 'البريد الإلكتروني غير صحيح';
          }
          if (isPhone && value.trim().length < 8) {
            return 'رقم الهاتف غير صحيح';
          }
          return null;
        },
      ),
    );
  }

  void createAccount() {
    if (!formKey.currentState!.validate()) return;

    final name = controllers['الاسم الكامل']?.text.trim() ??
        controllers['اسم الشركة']?.text.trim() ??
        'مستخدم العراق كونكت';

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => DashboardScreen(
          accountType: widget.accountType,
          userName: name,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('إنشاء حساب جديد')),
        body: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const Icon(
              Icons.person_add_alt_1,
              size: 65,
              color: lightGreen,
            ),
            const SizedBox(height: 20),
            Text(
              widget.accountType,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: lightGreen,
              ),
            ),
            const SizedBox(height: 25),
            Form(
              key: formKey,
              child: Column(
                children: [
                  ...fields.map(buildField),
                  const SizedBox(height: 15),
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: FilledButton(
                      onPressed: createAccount,
                      child: const Text(
                        'إنشاء الحساب',
                        style: TextStyle(fontSize: 18),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DashboardScreen extends StatelessWidget {
  final String accountType;
  final String userName;

  const DashboardScreen({
    super.key,
    required this.accountType,
    required this.userName,
  });

  IconData get accountIcon {
    if (accountType == 'حساب شركة') return Icons.business;
    if (accountType == 'حساب سائق') return Icons.local_shipping;
    return Icons.person;
  }

  List<Map<String, dynamic>> get services {
    if (accountType == 'حساب شركة') {
      return [
        {'title': 'إدارة الطلبات', 'icon': Icons.assignment},
        {'title': 'إدارة الموظفين', 'icon': Icons.groups},
        {'title': 'معلومات الشركة', 'icon': Icons.business},
        {'title': 'التقارير والإحصائيات', 'icon': Icons.analytics},
      ];
    }

    if (accountType == 'حساب سائق') {
      return [
        {'title': 'الطلبات المتاحة', 'icon': Icons.local_shipping},
        {'title': 'الطلبات الحالية', 'icon': Icons.route},
        {'title': 'سجل التوصيل', 'icon': Icons.history},
        {'title': 'حساب الأرباح', 'icon': Icons.account_balance_wallet},
      ];
    }

    return [
      {'title': 'طلب خدمة', 'icon': Icons.add_location_alt},
      {'title': 'خدمات التوصيل', 'icon': Icons.local_shipping},
      {'title': 'الشركات', 'icon': Icons.business},
      {'title': 'طلباتي', 'icon': Icons.receipt_long},
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: const Text('IRAQ CONNECT'),
          actions: [
            IconButton(
              tooltip: 'تسجيل الخروج',
              icon: const Icon(Icons.logout),
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const HomeScreen(),
                  ),
                  (route) => false,
                );
              },
            ),
          ],
        ),
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF103B2B), bg],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: ListView(
            padding: const EdgeInsets.all(22),
            children: [
              const SizedBox(height: 20),
              CircleAvatar(
                radius: 45,
                backgroundColor: cardColor,
                child: Icon(
                  accountIcon,
                  color: lightGreen,
                  size: 48,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'مرحباً بك $userName',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                accountType,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: lightGreen,
                  fontSize: 18,
                ),
              ),
              const SizedBox(height: 35),
              const Text(
                'لوحة التحكم الرئيسية',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: services.length,
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 14,
                  childAspectRatio: 1.1,
                ),
                itemBuilder: (context, index) {
                  final service = services[index];
                  return Card(
                    color: cardColor,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              '${service['title']} - ستتوفر في المرحلة القادمة',
                            ),
                          ),
                        );
                      },
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            service['icon'] as IconData,
                            size: 42,
                            color: lightGreen,
                          ),
                          const SizedBox(height: 14),
                          Text(
                            service['title'] as String,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 30),
              const Center(
                child: Text(
                  'Iraq Connect • جميع محافظات العراق',
                  style: TextStyle(color: lightGreen),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
