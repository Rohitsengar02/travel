import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'theme/admin_colors.dart';
import 'theme/theme_service.dart';
import 'screens/main_layout.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeService(),
      child: const PlanoraAdminApp(),
    ),
  );
}

class PlanoraAdminApp extends StatelessWidget {
  const PlanoraAdminApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeService = context.watch<ThemeService>();
    final isDark = themeService.isDarkMode;

    return MaterialApp(
      title: 'Planora Admin',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: isDark ? Brightness.dark : Brightness.light,
        scaffoldBackgroundColor: AdminColors.getBackground(isDark),
        primaryColor: AdminColors.primary,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AdminColors.primary,
          brightness: isDark ? Brightness.dark : Brightness.light,
          primary: AdminColors.primary,
          secondary: AdminColors.secondary,
          surface: AdminColors.getSurface(isDark),
        ),
        textTheme: GoogleFonts.outfitTextTheme(
          isDark ? ThemeData.dark().textTheme : ThemeData.light().textTheme,
        ),
      ),
      home: const AdminLoginScreen(),
    );
  }
}

class AdminLoginScreen extends StatelessWidget {
  const AdminLoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeService>().isDarkMode;
    
    return Scaffold(
      backgroundColor: AdminColors.getBackground(isDark),
      body: Stack(
        children: [
          // Background Decorations
          Positioned(
            top: -100,
            right: -100,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AdminColors.primary.withOpacity(0.1),
              ),
            ),
          ),
          
          Center(
            child: Container(
              constraints: const BoxConstraints(maxWidth: 450),
              padding: const EdgeInsets.all(48),
              decoration: BoxDecoration(
                color: AdminColors.getSurface(isDark),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: AdminColors.getBorder(isDark)),
                boxShadow: [
                  BoxShadow(
                    color: isDark ? Colors.black.withOpacity(0.5) : Colors.black.withOpacity(0.05), 
                    blurRadius: 40, 
                    offset: const Offset(0, 20)
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildBrand(isDark),
                  const SizedBox(height: 48),
                  Text(
                    'Secure Admin Access', 
                    style: TextStyle(
                      color: AdminColors.getTextPrimary(isDark), 
                      fontSize: 24, 
                      fontWeight: FontWeight.bold
                    )
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Enter credentials to manage Planora', 
                    style: TextStyle(
                      color: AdminColors.getTextSecondary(isDark), 
                      fontSize: 14
                    )
                  ),
                  const SizedBox(height: 40),
                  _buildInput('Admin Email', FontAwesomeIcons.envelope, false, isDark),
                  const SizedBox(height: 24),
                  _buildInput('Password', FontAwesomeIcons.lock, true, isDark),
                  const SizedBox(height: 16),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {}, 
                      child: const Text('Forgot Password?', style: TextStyle(color: AdminColors.primary, fontSize: 13))
                    ),
                  ),
                  const SizedBox(height: 40),
                  _buildLoginButton(context),
                  const SizedBox(height: 24),
                  Center(child: _buildThemeToggle(context)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildThemeToggle(BuildContext context) {
    final themeService = context.watch<ThemeService>();
    final isDark = themeService.isDarkMode;
    return InkWell(
      onTap: () => themeService.toggleTheme(),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          border: Border.all(color: AdminColors.getBorder(isDark)),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isDark ? FontAwesomeIcons.solidSun : FontAwesomeIcons.solidMoon,
              color: AdminColors.primary,
              size: 14,
            ),
            const SizedBox(width: 8),
            Text(
              isDark ? 'Switch to Lite Mode' : 'Switch to Dark Mode',
              style: TextStyle(
                color: AdminColors.getTextSecondary(isDark),
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBrand(bool isDark) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AdminColors.primary.withOpacity(0.1), 
            borderRadius: BorderRadius.circular(12)
          ),
          child: const Icon(FontAwesomeIcons.shieldHalved, color: AdminColors.primary, size: 24),
        ),
        const SizedBox(width: 16),
        Text(
          'Planora Admin', 
          style: TextStyle(
            color: AdminColors.getTextPrimary(isDark), 
            fontSize: 20, 
            fontWeight: FontWeight.bold, 
            letterSpacing: 0.5
          )
        ),
      ],
    );
  }

  Widget _buildInput(String label, IconData icon, bool isPassword, bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label, 
          style: TextStyle(
            color: AdminColors.getTextSecondary(isDark), 
            fontSize: 13, 
            fontWeight: FontWeight.w500
          )
        ),
        const SizedBox(height: 8),
        TextField(
          obscureText: isPassword,
          style: TextStyle(color: AdminColors.getTextPrimary(isDark), fontSize: 14),
          decoration: InputDecoration(
            prefixIcon: Icon(icon, color: AdminColors.getTextMuted(isDark), size: 16),
            filled: true,
            fillColor: AdminColors.getBackground(isDark),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
            contentPadding: const EdgeInsets.symmetric(vertical: 18),
            hintText: label,
            hintStyle: TextStyle(color: AdminColors.getTextMuted(isDark), fontSize: 14),
          ),
        ),
      ],
    );
  }

  Widget _buildLoginButton(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => const OtpVerificationScreen()));
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: AdminColors.primary,
        foregroundColor: Colors.white,
        minimumSize: const Size(double.infinity, 56),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 0,
      ),
      child: const Text('Sign In →', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
    );
  }
}

class OtpVerificationScreen extends StatelessWidget {
  const OtpVerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeService>().isDarkMode;
    
    return Scaffold(
      backgroundColor: AdminColors.getBackground(isDark),
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 450),
          padding: const EdgeInsets.all(48),
          decoration: BoxDecoration(
            color: AdminColors.getSurface(isDark),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: AdminColors.getBorder(isDark)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(FontAwesomeIcons.key, color: AdminColors.primary, size: 48),
              const SizedBox(height: 32),
              Text(
                'Verify Identity', 
                style: TextStyle(
                  color: AdminColors.getTextPrimary(isDark), 
                  fontSize: 24, 
                  fontWeight: FontWeight.bold
                )
              ),
              const SizedBox(height: 8),
              Text(
                'Enter the 6-digit code sent to your email', 
                style: TextStyle(color: AdminColors.getTextSecondary(isDark), fontSize: 14), 
                textAlign: TextAlign.center
              ),
              const SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(6, (index) => _buildOtpBox(isDark)),
              ),
              const SizedBox(height: 48),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const MainLayout()), (route) => false);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AdminColors.primary,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 56),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('Verify & Access Dashboard', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 24),
              TextButton(
                onPressed: () {}, 
                child: Text('Resend code in 45s', style: TextStyle(color: AdminColors.getTextMuted(isDark), fontSize: 13))
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOtpBox(bool isDark) {
    return Container(
      width: 45,
      height: 55,
      decoration: BoxDecoration(
        color: AdminColors.getBackground(isDark),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AdminColors.getBorder(isDark)),
      ),
      alignment: Alignment.center,
      child: Text('•', style: TextStyle(color: AdminColors.getTextMuted(isDark), fontSize: 24)),
    );
  }
}
