import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class AboutScreen extends StatelessWidget {
  final VoidCallback onBackHome;

  const AboutScreen({
    super.key,
    required this.onBackHome,
  });

  @override
  Widget build(BuildContext context) {
    final images = <String>[
      'https://images.unsplash.com/photo-1603252109303-2751441dd157',
      'https://images.unsplash.com/photo-1541099649105-f69ad21f3246',
      'https://images.unsplash.com/photo-1494790108377-be9c29b29330',
      'https://images.unsplash.com/photo-1517841905240-472988babdf9',
    ];

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    flex: 1,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: IconButton(
                        onPressed: onBackHome,
                        icon: const Icon(Icons.arrow_back_ios_new),
                        color: AppColors.navy,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Expanded(
                    flex: 3,
                    child: Center(
                      child: Text(
                        'Sobre Nosotros',
                        style: TextStyle(
                          color: AppColors.navy,
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                  Expanded( flex:1, child: SizedBox()),
                ],
              ),
              const SizedBox(height: 18),
              // Bloque 1
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: Image.network(
                      images[0],
                      width: 120,
                      height: 120,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        width: 120,
                        height: 120,
                        color: AppColors.gray,
                        alignment: Alignment.center,
                        child: const Icon(Icons.image_not_supported_outlined),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        const Text(
                          'En Bordados Dorcas creemos en el valor de lo hecho a mano y en las historias que se tejen en cada puntada.',
                          style: TextStyle(
                            fontSize: 14,
                            height: 1.4,
                            color: AppColors.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              const Text(
                'Somos un taller con más de 20 años de experiencia en el bordado artesanal, donde cada pieza es el resultado de tiempo, dedicación y un conocimiento que ha sido transmitido de generación en generación.',
                style: TextStyle(fontSize: 14, height: 1.5, color: AppColors.black),
              ),
              const SizedBox(height: 24),
              // Bloque 2
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: Image.network(
                      images[1],
                      width: 120,
                      height: 120,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        width: 120,
                        height: 120,
                        color: AppColors.gray,
                        alignment: Alignment.center,
                        child: const Icon(Icons.image_not_supported_outlined),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        const Text(
                          'Nuestro trabajo nace del amor por los detalles y del respeto por una tradición que forma parte de nuestra identidad cultural.',
                          style: TextStyle(
                            fontSize: 14,
                            height: 1.4,
                            color: AppColors.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              const Text(
                'Cada bordado no es solo un producto, es una expresión de creatividad, paciencia y compromiso, que refleja el esfuerzo de quienes mantienen vivo este oficio.',
                style: TextStyle(fontSize: 14, height: 1.5, color: AppColors.black),
              ),
              const SizedBox(height: 24),
              // Bloque 3
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: Image.network(
                      images[2],
                      width: 120,
                      height: 120,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        width: 120,
                        height: 120,
                        color: AppColors.gray,
                        alignment: Alignment.center,
                        child: const Icon(Icons.image_not_supported_outlined),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        const Text(
                          'Apoyamos el trabajo digno y promovemos el crecimiento de los oficios tradicionales, impulsando una economía justa y sostenible.',
                          style: TextStyle(
                            fontSize: 14,
                            height: 1.4,
                            color: AppColors.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              const Text(
                'Nuestro objetivo es que cada persona que llegue a Bordados Dorcas no solo adquiera un producto, sino que también valore el significado cultural que lleva consigo.',
                style: TextStyle(fontSize: 14, height: 1.5, color: AppColors.black),
              ),
              const SizedBox(height: 24),
              // Bloque 4
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: Image.network(
                      images[3],
                      width: 120,
                      height: 120,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        width: 120,
                        height: 120,
                        color: AppColors.gray,
                        alignment: Alignment.center,
                        child: const Icon(Icons.image_not_supported_outlined),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        const Text(
                          'Más que una marca, somos una comunidad que preserva, comparte y celebra el arte del bordado.',
                          style: TextStyle(
                            fontSize: 14,
                            height: 1.4,
                            color: AppColors.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              const Text(
                'Cada puntada cuenta una historia, y queremos que tú también hagas parte de ella.',
                style: TextStyle(fontSize: 14, height: 1.5, color: AppColors.black),
              ),
            ],
          ),
        ),
      ),
    );
  }
}