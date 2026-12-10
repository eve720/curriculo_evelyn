import 'package:flutter/material.dart';
import '../styles/curriculo_styles.dart';

class CurriculoPage extends StatelessWidget {
  const CurriculoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CurriculoStyles.backgroundColor,
      body: Stack(
        children: [
          Container(
            height: 220,
            decoration: const BoxDecoration(
              color: CurriculoStyles.primaryColor,
            ),
          ),

          Container(
            margin: const EdgeInsets.only(top: 150),
            height: 90,
            decoration: const BoxDecoration(
              color: CurriculoStyles.secondaryColor,
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                const Padding(
                  padding: EdgeInsets.only(top: 20, bottom: 16),
                  child: Column(
                    children: [
                      Text(
                        "Evelyn Vanessa",
                        style: CurriculoStyles.nameStyle,
                      ),
                      SizedBox(height: 4),
                      Text(
                        "Jovem Aprendiz / Estágio em TI",
                        style: CurriculoStyles.objectiveStyle,
                      ),
                    ],
                  ),
                ),

                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 4),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 8,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: ClipOval(
                    child: Image.asset(
                      "assets/images/perfil.png",
                      width: 130,
                      height: 130,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                Expanded(
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                    decoration: const BoxDecoration(
                      color: CurriculoStyles.backgroundColor,
                    ),
                    child: const SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Formação
                          Text("Formação", style: CurriculoStyles.sectionTitle),
                          SizedBox(height: 6),
                          Text(
                            "• Técnico em Desenvolvimento de Sistemas - SENAI (Cursando)\n"
                                "• Ensino Médio (Cursando)",
                            style: CurriculoStyles.infoText,
                          ),
                          Divider(height: 24),

                          Text("Projetos e Práticas", style: CurriculoStyles.sectionTitle),
                          SizedBox(height: 6),
                          Text(
                            "• Desenvolvimento Mobile com Flutter\n"
                                "• Criação de páginas Web com HTML e PHP\n"
                                "• Modelagem e consultas em Banco de Dados (MySQL)",
                            style: CurriculoStyles.infoText,
                          ),
                          Divider(height: 24),

                          Text("Habilidades", style: CurriculoStyles.sectionTitle),
                          SizedBox(height: 6),
                          Text(
                            "• Criação de sites, aplicativos e protótipos\n"
                                "• Formatação de documentos nas normas ABNT\n"
                                "• Organização de planilhas, agendas e slides de apresentação",
                            style: CurriculoStyles.infoText,
                          ),
                          Divider(height: 24),

                           Text("Resumo", style: CurriculoStyles.sectionTitle),
                          SizedBox(height: 6),
                          Text(
                            "Estudante do Ensino Médio e do curso técnico em Desenvolvimento de Sistemas no SENAI. "
                                "Sou uma pessoa reservada e simples, que está sempre disposta a melhorar no que faz e buscando ganhar mais experiência na área.",
                            style: CurriculoStyles.descriptionStyle,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}