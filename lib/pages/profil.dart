import 'package:flutter/material.dart';

class Profil extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
          // ---------------- SECTION HÉRO (padding uniquement sous l'image) ------------

// --- PARTIE 1 : IMAGE (AUCUN PADDING) ---
Container(
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: const BorderRadius.only(
      bottomLeft: Radius.circular(30),
      bottomRight: Radius.circular(30),
    ),
    boxShadow: [
      BoxShadow(
        color: Colors.black12,
        blurRadius: 8,
        offset: Offset(0, 4),
      )
    ],
  ),
  child: Stack(
    alignment: Alignment.center,
    children: [
      Container(
        height: 220,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image:  NetworkImage(
                "https://c1.wallpaperflare.com/preview/595/1003/783/code-coder-coding-computer.jpg?w=1200",
              ),            fit: BoxFit.cover,
          ),
        ),
      ),

      Positioned(
        top: 40,
        right: 16,
        child: CircleAvatar(
          backgroundColor: Colors.white,
          child: IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {},
          ),
        ),
      ),

      Positioned(
        bottom: -40,
        child: CircleAvatar(
          radius: 55,
          backgroundColor: Colors.white,
          child: const CircleAvatar(
            radius: 50,
            // backgroundImage: AssetImage("../../assets/images/avatar.jpg"),
            backgroundImage: NetworkImage(
              "https://media.istockphoto.com/id/1372065700/photo/portrait-of-a-confident-young-businessman-working-in-a-modern-office.jpg?s=612x612&w=0&k=20&c=oPRp9aiGEb_00Y0Q_eR40MiOisM2eFfeP7lDf0IqJDw=",
            ),          ),
        ),
      ),
    ],
  ),
),
// --- PARTIE 2 : CONTENU AVEC BORDER RADIUS ET PADDING EXTERNE ---

Padding(
  padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 16),
  child: Container(
    decoration: const BoxDecoration(
      color: Colors.white,

      // ❗ UNIQUEMENT EN BAS
      borderRadius: BorderRadius.only(
        bottomLeft: Radius.circular(20),
        bottomRight: Radius.circular(20),
      ),

      boxShadow: [
        BoxShadow(
          color: Colors.black12,
          blurRadius: 6,
          offset: Offset(0, 3),
        ),
      ],
    ),

    child: Column(
      children: [
        const SizedBox(height: 50),
        const Text(
          "Koffi Mensah",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 6),

        const Text(
          "Développeur Full Stack",
          style: TextStyle(fontSize: 17, color: Colors.grey),
        ),
        const SizedBox(height: 6),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.location_on, color: Colors.grey, size: 18),
            SizedBox(width: 4),
            Text("Lomé, Togo", style: TextStyle(color: Colors.grey)),
          ],
        ),

        const SizedBox(height: 20),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton.icon(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 235, 153, 250),
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              icon: const Icon(Icons.edit),
              label: const Text("Modificateur"),
            ),
            const SizedBox(width: 12),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                elevation: 1,
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Icon(Icons.share),
            ),
          ],
        ),

        const SizedBox(height: 30),
        const Divider(),

        Column(
          children: const [
            ListTile(
              leading: Icon(Icons.email_outlined),
              title: Text("koffi.mensah@email.com"),
            ),
            ListTile(
              leading: Icon(Icons.phone),
              title: Text("+228 90 12 34 56"),
            ),
            ListTile(
              leading: Icon(Icons.notifications_active),
              title: Text("Notifications activées"),
            ),
          ],
        ),
      ],
    ),
  ),
),

        
        
           // ---------------------- PADDING GLOBAL ----------------------
            Padding(
              padding: const EdgeInsets.all(18), // AJOUT
              child: Column(
                children: [
                  const SizedBox(height: 30),

                  // ---------------------- SECTION MON CV ----------------------
                  _sectionContainer(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: const [
                                Icon(Icons.description_outlined, color: Color(0xFF9C27FF), size: 30),
                                SizedBox(width: 10),
                                Text("Mon CV", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
                              ],
                            ),
                            ElevatedButton.icon(
                              onPressed: () {},
                              icon: const Icon(Icons.download),
                              label: const Text("Télécharger"),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                foregroundColor: Colors.black87,
                                elevation: 1,
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  side: BorderSide(color: Colors.grey.shade300),
                                ),
                              ),
                            )
                          ],
                        ),
                        const SizedBox(height: 20),
                        const Text(
                          "CV_Koffi_Mensah_2024.pdf • Mis à jour il y a 2 jours",
                          style: TextStyle(color: Colors.black54),
                        ),
                        const SizedBox(height: 20),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color.fromARGB(255, 235, 153, 250),
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text("Mettre à jour mon CV", style: TextStyle(fontSize: 16)),
                          ),
                        )
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  // ---------------------- SECTION COMPÉTENCES ----------------------
                  _sectionContainer(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: const [
                            Icon(Icons.emoji_events_outlined, color: Color(0xFF9C27FF), size: 28),
                            SizedBox(width: 10),
                            Text("Compétences",
                                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
                          ],
                        ),
                        const SizedBox(height: 20),
                        Wrap(
                          spacing: 12,
                          runSpacing: 12,
                          children: [
                            _skillChip("Réagir"),
                            _skillChip("Tapuscrit"),
                            _skillChip("Node.js"),
                            _skillChip("Python"),
                            _skillChip("Voletor"),
                            _skillChip("Conception UI/UX"),
                            _skillChip("Agile"),
                            _skillChip("Git"),
                          ],
                        ),
                        const SizedBox(height: 25),
                        Row(
                          children: const [
                            Icon(Icons.edit_outlined, color: Color(0xFF9C27FF), size: 22),
                            SizedBox(width: 8),
                            Text(
                              "Modifier les compétences",
                              style: TextStyle(
                                fontSize: 16,
                                color: Color(0xFF9C27FF),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  // ---------------------- SECTION EXPERIENCE ----------------------
                  _sectionContainer(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(children: [
                          Icon(Icons.work_outline, color: Colors.purple),
                          const SizedBox(width: 10),
                          Text("Expérience professionnelle",
                              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          Spacer(),
                          Icon(Icons.edit, color: Colors.purple),
                        ]),
                        const SizedBox(height: 20),
                        _experienceItem(
                          title: "Développeur Full Stack Senior",
                          company: "TechAfrique Solutions",
                          date: "2021 - Présent",
                          description: "Développement d'applications web et mobiles",
                        ),
                        const SizedBox(height: 20),
                        _experienceItem(
                          title: "Développeur Frontend",
                          company: "Digital Afrique",
                          date: "2019 - 2021",
                          description: "Création d'interfaces utilisateur modernes",
                        ),
                      ],
                    ),
                  ),
                

                const SizedBox(height: 30),
                  // ---------------------- SECTION FORMATION ----------------------
                  _sectionContainer(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(children: [
                          Icon(Icons.school_outlined, color: Colors.purple),
                          const SizedBox(width: 10),
                          Text("Formation",
                              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          Spacer(),
                          Icon(Icons.edit, color: Colors.purple),
                        ]),
                        const SizedBox(height: 20),
                       _experienceItem(
                          title: "Master en Informatique",
                          company: "Université de Lomé",
                          date: "2017 - 2019",
                          description:
                              "Approfondissement des technologies avancées en développement logiciel, systèmes distribués et bases de données.",
                        ),

                        const SizedBox(height: 20),

                      _experienceItem(
                        title: "Licence en Informatique",
                        company: "Université de Kara",
                        date: "2014 - 2017",
                        description:
                            "Acquisition des bases solides en programmation, algorithmique, réseaux et systèmes informatiques.",
                      ),

                      ],
                    ),
                  ),
                

                const SizedBox(height: 30),

                Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 10,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // ---- TITRE ----
                        Text(
                          "Préférences de recherche",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 25),

                        // ---- TYPE DE CONTRAT ----
                        _preferenceRow(
                          label: "Type de contrat",
                          value: "CDI",
                          valueColor: Colors.black,
                        ),

                        Divider(height: 30, color: Colors.grey.shade300),

                        // ---- LOCALISATION ----
                        _preferenceRow(
                          label: "Localisation souhaitée",
                          value: "Lomé, Kara",
                          valueColor: Colors.black,
                        ),

                        Divider(height: 30, color: Colors.grey.shade300),

                        // ---- SALAIRE ----
                        _preferenceRow(
                          label: "Salaire minimum",
                          value: "2.5M FCFA",
                          valueColor: Colors.black,
                        ),

                        Divider(height: 30, color: Colors.grey.shade300),

                        // ---- TÉLÉTRAVAIL ----
                        _preferenceRow(
                          label: "Télétravail",
                          value: "Oui",
                          valueColor: Colors.green,
                        ),

                        const SizedBox(height: 25),

                        // ---- BOUTON MODIFIER ----
                        Row(
                          children: [
                            Icon(Icons.edit, color: Colors.purple),
                            const SizedBox(width: 8),
                            Text(
                              "Modifier les préférences",
                              style: TextStyle(
                                color: Colors.purple,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  )


                ],
              ),
            ),
          ],
        ),
      ),


    );
  }

  // ---------------------- WIDGET SECTION ----------------------
  Widget _sectionContainer({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, 4),
          )
        ],
      ),
      child: child,
    );
  }

  // ---------------------- WIDGET EXPÉRIENCE ----------------------
  Widget _experienceItem({
    required String title,
    required String company,
    required String date,
    required String description,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(width: 3, height: 90, color: Colors.purple),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 2),
              Text(company, style: TextStyle(color: Colors.grey)),
              Text(date, style: TextStyle(color: Colors.grey)),
              const SizedBox(height: 8),
              Text(description, style: TextStyle(fontSize: 14)),
            ],
          ),
        ),
      ],
    );
  }

  // ---------------------- WIDGET SKILL CHIP ----------------------
  Widget _skillChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Color(0xFF9C27FF), width: 1.4),
        color: Color(0xFFEEDCFF),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Color(0xFF9C27FF),
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

Widget _preferenceRow({
  required String label,
  required String value,
  required Color valueColor,
}) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      // Libellé
      Text(
        label,
        style: const TextStyle(
          fontSize: 16,
          color: Colors.grey,
        ),
      ),

      // Valeur
      Text(
        value,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: valueColor,
        ),
      ),
    ],
  );
}
