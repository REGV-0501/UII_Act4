import 'package:flutter/material.dart';
import 'home_page.dart';
import 'colecciones_page.dart';
import 'buscar_page.dart';
import 'favoritos_page.dart';
import 'perfil_page.dart';

class TabRoot extends StatefulWidget {
  const TabRoot({super.key});

  @override
  State<TabRoot> createState() => _TabRootState();
}

class _TabRootState extends State<TabRoot> {
  int _currentIndex = 0;

  // Gama de colores guinda
  static const Color guindaOscuro   = Color(0xFF1A0A0F);
  static const Color guindaPrimario = Color(0xFF8B1A3A);
  static const Color guindaMedio    = Color(0xFFB5294E);
  static const Color doradoAccento  = Color(0xFFD4AF7A);
  static const Color cremaClaro     = Color(0xFFF5E6EA);
  static const Color grisOscuro     = Color(0xFF2C1520);

  final List<Widget> _pages = const [
    HomePage(),
    ColeccionesPage(),
    BuscarPage(),
    FavoritosPage(),
    PerfilPage(),
  ];

  final List<_TabItem> _tabs = const [
    _TabItem(icon: Icons.diamond_outlined,       activeIcon: Icons.diamond,            label: 'Inicio'),
    _TabItem(icon: Icons.auto_awesome_outlined,  activeIcon: Icons.auto_awesome,       label: 'Colecciones'),
    _TabItem(icon: Icons.search_outlined,        activeIcon: Icons.search,             label: 'Buscar'),
    _TabItem(icon: Icons.favorite_outline,       activeIcon: Icons.favorite,           label: 'Favoritos'),
    _TabItem(icon: Icons.person_outline_rounded, activeIcon: Icons.person_rounded,     label: 'Perfil'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: grisOscuro,
          border: const Border(
            top: BorderSide(color: guindaMedio, width: 0.8),
          ),
          boxShadow: [
            BoxShadow(
              color: guindaPrimario.withOpacity(0.35),
              blurRadius: 18,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: SafeArea(
          child: SizedBox(
            height: 64,
            child: Row(
              children: List.generate(_tabs.length, (index) {
                final isActive = _currentIndex == index;
                return Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _currentIndex = index),
                    behavior: HitTestBehavior.opaque,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      curve: Curves.easeInOut,
                      decoration: BoxDecoration(
                        border: isActive
                            ? const Border(
                                top: BorderSide(color: doradoAccento, width: 2),
                              )
                            : null,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          AnimatedSwitcher(
                            duration: const Duration(milliseconds: 200),
                            child: Icon(
                              isActive
                                  ? _tabs[index].activeIcon
                                  : _tabs[index].icon,
                              key: ValueKey(isActive),
                              color: isActive ? doradoAccento : cremaClaro.withOpacity(0.45),
                              size: isActive ? 26 : 22,
                            ),
                          ),
                          const SizedBox(height: 3),
                          AnimatedDefaultTextStyle(
                            duration: const Duration(milliseconds: 200),
                            style: TextStyle(
                              fontSize: isActive ? 10.5 : 9.5,
                              fontWeight: isActive ? FontWeight.w700 : FontWeight.w400,
                              color: isActive ? doradoAccento : cremaClaro.withOpacity(0.45),
                              letterSpacing: 0.5,
                            ),
                            child: Text(_tabs[index].label),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}

class _TabItem {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  const _TabItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
  });
}