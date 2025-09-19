# README

This README would normally document whatever steps are necessary to get the
application up and running.

Things you may want to cover:

* Ruby version

* System dependencies

* Configuration

* Database creation

* Database initialization

* How to run the test suite

* Services (job queues, cache servers, search engines, etc.)

* Deployment instructions

* ...



1. Description du projet

Ce projet consiste à recréer le backend d’une application type Airbnb en utilisant Ruby on Rails.
Il permet de gérer : utilisateurs, villes, listings et réservations, avec des validations robustes pour garantir la cohérence des données.

2. Fonctionnalités principales

Gestion des utilisateurs : email, numéro de téléphone, description

Gestion des villes : nom et code postal

Gestion des listings : nombre de lits, prix, description, wifi, message de bienvenue, lien avec l’administrateur et la ville

Gestion des réservations : dates de début et de fin, association avec un utilisateur et un listing, validation anti-chevauchement

3. Relations entre les modèles

User : peut être administrateur de plusieurs listings et effectuer plusieurs réservations

City : contient plusieurs listings

Listing : appartient à un utilisateur et une ville, contient plusieurs réservations

Reservation : appartient à un utilisateur (guest) et à un listing

4. Installation et setup

Cloner le projet

Installer les gems :

bundle install


Créer et migrer la base de données :

rails db:create
rails db:migrate


Remplir la base avec des données de test :

rails db:seed

5. Vérifications

Après le seed, vérifier que les données ont été créées correctement :

rails console
User.count        # 20
City.count        # 10
Listing.count     # 50
Reservation.count # jusqu'à 500 selon les chevauchements

6. Notes

Les réservations sont instantanées et ne peuvent pas se chevaucher

Ce backend est prêt pour l’ajout de controllers et views pour l’interface utilisateur