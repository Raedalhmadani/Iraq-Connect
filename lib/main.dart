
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

// HOME SCREEN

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
      'icon': Icons.person
    },
    {
      'name': 'حساب شركة',
      'description': 'لإدارة الأعمال والطلبات',
      'icon': Icons.business
    },
    {
      'name': 'حساب سائق',
      'description': 'لاستلام طلبات التوصيل',
      'icon': Icons.local_shipping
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
              colors: [
                Color(0xFF103B2B),
                bg,
                Color(0xFF03110D),
              ],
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
                    Icon(
                      Icons.hub,
                      color: lightGreen,
                      size: 42,
                    ),
                    SizedBox(width: 12),
                    Text(
                      'IRAQ CONNECT',
                      textDirection: TextDirection.ltr,
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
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
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'منصة تربط الأفراد والشركات وسائقي التوصيل',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    color: Color(0xFFB4D7C7),
                  ),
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
                      onTap: () {
                        setState(() => selected = name);
                      },
                      leading: Icon(
                        account['icon'] as IconData,
                        color: lightGreen,
                        size: 30,
                      ),
                      title: Text(
                        name,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Text(
                        account['description'] as String,
                      ),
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
                    child: const Text(
                      'متابعة',
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                ),

                const SizedBox(height: 25),
                const Text(
                  'Iraq Connect • العراق',
                  textDirection: TextDirection.ltr,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: lightGreen),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// REGISTRATION SCREEN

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

class _RegistrationScreenState
    extends State<RegistrationScreen> {
  final formKey = GlobalKey<FormState>();

  final Map<String, TextEditingController> controllers = {};

  bool obscurePassword = true;

  @override
  void dispose() {
    for (final controller in controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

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

  Widget buildField(String field) {
    final isPassword = field == 'كلمة المرور';
    final isPhone = field == 'رقم الهاتف';
    final isEmail = field == 'البريد الإلكتروني';

    final controller = controllers.putIfAbsent(
      field,
      () => TextEditingController(),
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: 17),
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
          filled: true,
          fillColor: cardColor,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(
              color: Colors.white24,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(
              color: lightGreen,
            ),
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
            return 'يرجى إدخال بريد إلكتروني صحيح';
          }

          if (isPhone && value.trim().length < 8) {
            return 'يرجى إدخال رقم هاتف صحيح';
          }

          return null;
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('إنشاء حساب جديد'),
          backgroundColor: const Color(0xFF103B2B),
        ),
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF103B2B), bg],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: SafeArea(
            child: ListView(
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
                const SizedBox(height: 12),
                const Text(
                  'أدخل بياناتك لإنشاء حساب في العراق كونكت',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 30),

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
                          onPressed: () {
                            if (formKey.currentState!.validate()) {
                              ScaffoldMessenger.of(context)
                                  .showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'تم التحقق من البيانات بنجاح',
                                  ),
                                ),
                              );
                            }
                          },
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
        ),
      ),
    );
  }
}
