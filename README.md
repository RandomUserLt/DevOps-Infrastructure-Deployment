# Projet DevOps

# Glory MBOUDO MOUNDZALET TPG1 DevOps

# \_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

Lien Gitlab :  https://gitlab.edu.forestier.re/glory.mboudo\_moundzalet/devops\_glm

Lien openBAO : https://openbao.edu.forestier.re/ui/vault/secrets/home/show/glory.mboudo\_moundzalet

Lien api exemple : http://api.glmboudomo.uca-devops.ovh/fossils

Lien frontend : http://glmboudomo.uca-devops.ovh/



# Automatisation Gitlab : ok

# \_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

# Résumé du Projet :

# \_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

=> Infrastructure automatisée via OpenTofu (création de la VM, base de données, DNS).

=> Déploiement automatisé via Ansible pour récupérer les images Docker et déployer les services (frontend, backend).

=> Traefik utilisé  pour exposer les services via des sous-domaines.

=> Base de données SQL stockée sur Clever Cloud, initialisée automatiquement via un fichier SQL (dump\_clever.sql).

=> CI/CD : GitLab pipelines pour builder les images Docker, les pousser dans le registre et déployer l'application.

# Gestion des Secrets :

# \_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

OpenBAO utilisé pour sécuriser les secrets utilisés dans l'application.
Les secrets sont injectés dans le pipeline via Ansible pour le déploiement.

Les fichiers vars\_secrets.yml utilisé au début et tous les fichiers .tfvars et .tfstate ont été gitignorés et ne sont pas inclus dans le rendu ni commités.



=> PS :   Si le contenu de ce ZIP ne fonctionne pas correctement (notamment pour relancer le projet), merci de cloner ou de télécharger la dernière version disponible sur GitLab.  https://gitlab.edu.forestier.re/glory.mboudo\_moundzalet/devops\_glm.



La dernière version du projet sur GitLab est fonctionnelle mais les derniers jobs de pipeline ont été  longs à exécuter, je n'ai donc pas effectué de nouveau push avant le rendu.  







