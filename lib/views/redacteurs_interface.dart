// lib/views/redacteurs_interface.dart
import 'package:flutter/material.dart';
import '../database/database_manager.dart';
import '../models/redacteur.dart';

class RedacteursInterface extends StatefulWidget {
  const RedacteursInterface({super.key});

  @override
  _RedacteursInterfaceState createState() => _RedacteursInterfaceState();
}

class _RedacteursInterfaceState extends State<RedacteursInterface> {
  final TextEditingController _nomController = TextEditingController();
  final TextEditingController _prenomController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  List<Redacteur> _redacteurs = [];
  final DatabaseManager _dbManager = DatabaseManager.instance;

  @override
  void initState() {
    super.initState();
    _refreshRedacteurs();
  }

  void _refreshRedacteurs() async {
    final data = await _dbManager.getAllRedacteurs();
    setState(() {
      _redacteurs = data;
    });
  }

  void _addRedacteur() async {
    final redacteur = Redacteur.sansId(
      nom: _nomController.text,
      prenom: _prenomController.text,
      email: _emailController.text,
    );
    await _dbManager.insertRedacteur(redacteur);
    _clearControllers();
    _refreshRedacteurs();
  }

  void _clearControllers() {
    _nomController.clear();
    _prenomController.clear();
    _emailController.clear();
  }

  void _showEditDialog(Redacteur redacteur) {
    _nomController.text = redacteur.nom;
    _prenomController.text = redacteur.prenom;
    _emailController.text = redacteur.email;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Modifier Rédacteur'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _nomController,
                decoration: const InputDecoration(labelText: 'Nouveau Nom'),
              ),
              TextField(
                controller: _prenomController,
                decoration: const InputDecoration(labelText: 'Nouveau Prénom'),
              ),
              TextField(
                controller: _emailController,
                decoration: const InputDecoration(labelText: 'Nouvel Email'),
              ),
            ],
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Annuler'),
              onPressed: () {
                _clearControllers();
                Navigator.of(context).pop();
              },
            ),
            ElevatedButton(
              child: const Text('Enregistrer'),
              onPressed: () {
                final updatedRedacteur = Redacteur(
                  id: redacteur.id,
                  nom: _nomController.text,
                  prenom: _prenomController.text,
                  email: _emailController.text,
                );
                _dbManager.updateRedacteur(updatedRedacteur);
                _clearControllers();
                _refreshRedacteurs();
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  void _showDeleteDialog(int id) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Confirmer la suppression'),
          content: const Text(
            'Êtes-vous sûr de vouloir supprimer ce rédacteur ?',
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Annuler'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            ElevatedButton(
              child: const Text('Supprimer'),
              onPressed: () {
                _dbManager.deleteRedacteur(id);
                _refreshRedacteurs();
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pink,
        title: Text(
          "Gestion des Rédacteurs",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.white),
          onPressed: () {},
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _nomController,
              decoration: const InputDecoration(labelText: 'Nom'),
            ),
            TextField(
              controller: _prenomController,
              decoration: const InputDecoration(labelText: 'Prénom'),
            ),
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(labelText: 'Email'),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: _addRedacteur,
              icon: const Icon(Icons.add),
              label: const Text('Ajouter un rédacteur'),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(50),
                backgroundColor: Colors.pink,
                foregroundColor: Colors.white,
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: _redacteurs.isEmpty
                  ? const Center(child: Text('Aucun rédacteur trouvé.'))
                  : ListView.builder(
                      itemCount: _redacteurs.length,
                      itemBuilder: (context, index) {
                        final redacteur = _redacteurs[index];
                        return Card(
                          child: ListTile(
                            title: Text('${redacteur.nom} ${redacteur.prenom}'),
                            subtitle: Text(redacteur.email),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.edit),
                                  onPressed: () => _showEditDialog(redacteur),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.delete),
                                  onPressed: () =>
                                      _showDeleteDialog(redacteur.id!),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
