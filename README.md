# Le Desk Stage

Espace de recherche de stage en M&A : veille hebdomadaire des opérations (dirigeants et fonds, messages d'approche à relire), réseau, candidatures, séances d'accompagnement.

- Interface : `index.html` (page statique, publiée avec GitHub Pages), globe adapté du Desk de l'AF (`globe.js`).
- Données : projet Supabase `desk-stage` (`eryogdvolghtgdjcnapd`, organisation de l'AF). `config.js` contient l'adresse et la clé publique.
- Accès : le premier compte créé devient propriétaire (table `desk_owner`). Les règles d'accès empêchent tout autre compte de lire ou d'écrire.
- Veille : tâche planifiée « Veille deals M&A – Desk Stage », chaque lundi à 7 h 13, qui ajoute les nouvelles cibles dans la table `cibles`. Aucun message n'est envoyé automatiquement.
- Rendez-vous réseau : table `agenda` (événements finance, luxe, Audencia et conférences étudiantes), complétée chaque mercredi à 10 h 34 par la tâche planifiée « Veille événements – Desk Stage ». La table `evenements` contient autre chose : l'actualité des contacts.
- Emploi du temps : table `emploi_du_temps`, copie réduite de Google Agenda (titre, heures, ville, sans description ni invités), remplacée en entier à chaque synchronisation. Le desk s'en sert pour signaler les conflits et les trajets.
- Liens directs : `#agenda/<id>` et `#cibles/<id>` ouvrent la fiche correspondante.
- Schéma : `supabase/schema.sql`.
