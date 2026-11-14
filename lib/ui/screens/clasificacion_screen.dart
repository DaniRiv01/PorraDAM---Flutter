import 'package:flutter/material.dart';

class ClasificacionScreen extends StatelessWidget {
  const ClasificacionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Datos falsos basados en tu imagen 3
    final clasificacion = [
      {'nombre': 'LUCÍA R.', 'puntos': 45, 'isMe': false, 'icon': 'L'},
      {'nombre': 'PabloDev', 'puntos': 41, 'isMe': false, 'icon': 'P'},
      {'nombre': 'Nerea_K', 'puntos': 40, 'isMe': false, 'icon': 'N'},
      {'nombre': 'Tú · mcoma', 'puntos': 38, 'isMe': true, 'icon': 'fotoperfil'},
      {'nombre': 'Hugo M.', 'puntos': 35, 'isMe': false, 'icon': 'H'},
      {'nombre': 'Aitana', 'puntos': 33, 'isMe': false, 'icon': 'A'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Porra DAM', style: TextStyle(fontWeight: FontWeight.bold)),
        leading: IconButton(icon: const Icon(Icons.menu), onPressed: () {}),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Text('38 pts', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
              ),
            ),
          )
        ],
      ),
      body: Column(
        children: [
          // Cabecera Clasificación
          Container(
            color: Colors.white,
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Clasificación', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade300),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Row(
                    children: [
                      Text('General', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                      Icon(Icons.expand_more, size: 16)
                    ],
                  ),
                )
              ],
            ),
          ),
          
          // Encabezado de la tabla (# | Participante | Puntos)
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
            child: const Row(
              children: [
                SizedBox(width: 24, child: Text('#', style: TextStyle(color: Colors.black54, fontSize: 12))),
                SizedBox(width: 16),
                Expanded(child: Text('Participante', style: TextStyle(color: Colors.black54, fontSize: 12))),
                Text('Puntos', style: TextStyle(color: Colors.black54, fontSize: 12)),
              ],
            ),
          ),
          const Divider(height: 1, thickness: 1, color: Color(0xFFEEEEEE)),
          
          // Lista
          Expanded(
            child: Container(
              color: Colors.white,
              child: ListView.builder(
                itemCount: clasificacion.length,
                itemBuilder: (context, index) {
                  final user = clasificacion[index];
                  final isMe = user['isMe'] as bool;
                  
                  return Container(
                    color: isMe ? const Color(0xFFE8F5E9) : Colors.white, // Fondo verde claro si soy yo
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    child: Row(
                      children: [
                        // Número ranking
                        SizedBox(
                          width: 24, 
                          child: Text('${index + 1}', style: TextStyle(fontWeight: FontWeight.bold, color: isMe ? Colors.black : Colors.black54))
                        ),
                        const SizedBox(width: 16),
                        
                        // Avatar Letra (o foto)
                        CircleAvatar(
                          radius: 16,
                          backgroundColor: isMe ? Colors.transparent : Colors.grey.shade200,
                          child: isMe 
                            ? const Icon(Icons.person, color: Colors.green) // Avatar genérico para "Tú"
                            : Text(user['icon'] as String, style: const TextStyle(color: Colors.black54, fontWeight: FontWeight.bold, fontSize: 12)),
                        ),
                        const SizedBox(width: 12),
                        
                        // Nombre
                        Expanded(
                          child: Row(
                            children: [
                              Text(
                                user['nombre'] as String, 
                                style: TextStyle(fontWeight: isMe ? FontWeight.bold : FontWeight.w500, fontSize: 14)
                              ),
                              if (index == 0) ...[
                                const SizedBox(width: 8),
                                const Icon(Icons.emoji_events, color: Colors.amber, size: 16), // Corona/Trofeo
                              ]
                            ],
                          )
                        ),
                        
                        // Puntos
                        Text(
                          '${user['puntos']}', 
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: isMe ? Colors.green.shade800 : Colors.black)
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          )
        ],
      ),
    );
  }
}
