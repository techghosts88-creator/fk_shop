# FK Shop — boutique avec administration

## Mise en service
1. Créer un projet sur supabase.com.
2. SQL Editor : exécuter `schema.sql` une fois.
3. Authentication > Users > Add user : créer le compte administrateur.
4. SQL Editor : `insert into public.admins select id from auth.users where email = 'VOTRE_EMAIL';`
5. Authentication > Sign In / Providers : désactiver les inscriptions publiques.
6. Remplir `config.js` avec l'URL du projet et la clé publique (jamais la clé `service_role` / secrète).
7. Déployer le dossier sur Render (Static Site, Publish directory : `.`).

Boutique : `index.html`. Administration : `admin.html`.
Sans configuration, la boutique affiche les articles de démonstration.

Commande et paiement : la commande part sur WhatsApp ; pas de paiement en ligne.
Contacts : commandes +225 07 67 67 77 80 ; catalogue https://wa.me/c/22542808295
