# Nettoyage de la table Sales.SalesOrderHeader  
## Mini-projet BI – AdventureWorks (SQL Server & Power BI)

---

## 1. Contexte

Dans le cadre du mini-projet d’exploration et d’analyse de la base **AdventureWorks2019**, cette étape vise à analyser et préparer la table **Sales.SalesOrderHeader** pour une utilisation analytique dans Power BI.

Cette table contient les informations de niveau *commande* (date, client, territoire, montants), et constitue une table centrale pour l’analyse des ventes.

L’objectif du nettoyage n’est **pas de modifier la table source**, mais de :
- évaluer la qualité des données,
- identifier les colonnes pertinentes pour l’analyse,
- créer une **vue analytique propre** destinée à Power BI.

---

## 2. Exploration initiale de la table

### 2.1 Structure de la table
```sql
SELECT TOP (1000) *
FROM Sales.SalesOrderHeader;
Cette requête permet :

de comprendre la structure globale de la table,

d’identifier les colonnes techniques, métier et optionnelles,

de repérer visuellement les valeurs nulles ou constantes.

3. Analyse de la qualité des données
3.1 Vérification des valeurs constantes
sql
Copier le code
SELECT
  MIN(RevisionNumber) AS MinRev,
  MAX(RevisionNumber) AS MaxRev
FROM Sales.SalesOrderHeader;
Résultat :

RevisionNumber prend uniquement les valeurs 8 et 9
→ colonne technique, non pertinente pour l’analyse BI.

sql
Copier le code
SELECT DISTINCT Status
FROM Sales.SalesOrderHeader;
Résultat :

Status = 5 pour toutes les lignes
→ aucune variabilité, pas de valeur analytique.

3.2 Vérification des valeurs NULL sur les colonnes critiques
sql

SELECT
  COUNT(*) AS TotalRows,
  SUM(CASE WHEN CustomerID IS NULL THEN 1 ELSE 0 END) AS NullCustomer,
  SUM(CASE WHEN OrderDate IS NULL THEN 1 ELSE 0 END) AS NullOrderDate,
  SUM(CASE WHEN TotalDue IS NULL THEN 1 ELSE 0 END) AS NullTotalDue
FROM Sales.SalesOrderHeader;

Résultats :

TotalRows : 31 465

CustomerID : 0 NULL

OrderDate : 0 NULL

TotalDue : 0 NULL

👉 Les colonnes critiques présentent une qualité de données excellente.

4. Décisions de nettoyage (logique analytique)
4.1 Colonnes conservées (utiles pour l’analyse BI)
Colonne	Rôle analytique
SalesOrderID	Clé de la commande
OrderDate	Analyse temporelle
DueDate	Suivi logistique
ShipDate	Délais de livraison
CustomerID	Dimension client
TerritoryID	Dimension géographique
OnlineOrderFlag	Canal de vente
SubTotal	Montant HT
TaxAmt	Taxes
Freight	Frais
TotalDue	Chiffre d’affaires
ModifiedDate	Suivi des mises à jour

4.2 Colonnes exclues de la vue analytique
Colonne	Justification
RevisionNumber	Technique, faible variabilité
Status	Valeur constante
Comment	100 % NULL
rowguid	Technique
CreditCardApprovalCode	Non pertinent analytiquement
CurrencyRateID	Non utilisé (monnaie unique)
PurchaseOrderNumber	Hors périmètre B2C
AccountNumber	Technique

⚠️ Ces colonnes ne sont pas supprimées de la table source, mais simplement exclues de la vue analytique.

5. Création de la vue nettoyée
La stratégie retenue consiste à créer une vue SQL propre, destinée à être consommée par Power BI.

sql

CREATE OR ALTER VIEW vw_SalesOrderHeader_Clean AS
SELECT
    SalesOrderID,
    OrderDate,
    DueDate,
    ShipDate,
    CustomerID,
    TerritoryID,
    OnlineOrderFlag,
    SubTotal,
    TaxAmt,
    Freight,
    TotalDue,
    ModifiedDate
FROM Sales.SalesOrderHeader;
Cette vue :

ne modifie pas les données sources,

conserve uniquement les colonnes pertinentes,

est optimisée pour la modélisation en étoile dans Power BI.

6. Résultat attendu
Table analytique propre et lisible

Aucune anomalie critique (NULL ou doublons)

Prête à être reliée à :

SalesOrderDetail (table de faits)

Customer, Product, Territory, DimDate (dimensions)

7. Conclusion
La table Sales.SalesOrderHeader présente une très bonne qualité de données.
Le nettoyage réalisé est un nettoyage analytique, consistant à filtrer les colonnes non pertinentes afin de construire un modèle BI performant, clair et professionnel.

Cette approche respecte les bonnes pratiques de l’ingénierie des données et prépare efficacement l’intégration dans Power BI.