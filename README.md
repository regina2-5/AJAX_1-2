Projet Gmail-like en AJAX

Instructions:

1. Installer les dépendances et initialiser l'app Rails (depuis ce dossier):

```bash
gem install bundler
bundle install
```

Si l'app Rails n'a pas encore été initialisée, créez-la d'abord :

```bash
rails new . -T -d sqlite3
bundle install
```

2. Puis exécuter les migrations et les seeds:

```bash
rails db:create db:migrate db:seed
```

3. Lancer le serveur:

```bash
rails server
```

4. Ouvrir http://localhost:3000

Notes:
- Ce dépôt ajoute un model `Email`, un controller `EmailsController`, les vues et fichiers JS nécessaires pour un mini Gmail-like en AJAX.
- Si tu veux que je génère aussi l'app Rails complète (`rails new`), exécute `rails new .` localement puis reviens ici.
