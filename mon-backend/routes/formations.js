const express = require('express');
const router = express.Router();

/** 🔥 ROUTE : Lister toutes les formations (affichées à tous les utilisateurs) */
router.get('/', (req, res) => {
  const sql = `
    SELECT
      formation.id,
      formation.titre,
      formation.description,
      domaines.nom AS domaine,
      formation.duree_en_jours,
      formation.date_debut,
      formation.date_fin
    FROM formation
    LEFT JOIN domaines ON formation.domaine_id = domaines.id
  `;
  req.db.query(sql, (err, rows) => {
    if (err) return res.status(500).json({ error: err.message });
    res.json(rows);
  });
});

/** 🔥 ROUTE : Formations d’un formateur donné */
router.get('/formateur/:id', (req, res) => {
  const { id } = req.params;
  const sql = `
    SELECT
      formation.id,
      formation.titre,
      formation.description,
      domaines.nom AS domaine,
      formation.duree_en_jours,
      formation.date_debut,
      formation.date_fin
    FROM formation
    LEFT JOIN domaines ON formation.domaine_id = domaines.id
    WHERE formation.formateur_id = ?
  `;
  req.db.query(sql, [id], (err, rows) => {
    if (err) return res.status(500).json({ error: err.message });
    res.json(rows);
  });
});

/** 🔥 ROUTE : Détail d’une formation (par id) */
router.get('/:id', (req, res) => {
  const { id } = req.params;
  const sql = `
    SELECT
      formation.id,
      formation.titre,
      formation.description,
      domaines.nom AS domaine,
      formation.duree_en_jours,
      formation.date_debut,
      formation.date_fin
    FROM formation
    LEFT JOIN domaines ON formation.domaine_id = domaines.id
    WHERE formation.id = ?
  `;
  req.db.query(sql, [id], (err, rows) => {
    if (err) return res.status(500).json({ error: err.message });
    if (!rows.length) return res.status(404).json({ error: "Formation non trouvée." });
    res.json(rows[0]);
  });
});

/** 🔥 ROUTE : Créer une formation - domaine_id optionnel */
router.post('/', (req, res) => {
  const { titre, description, date_debut, date_fin, duree_en_jours, formateur_id, domaine_id } = req.body;
  if (!titre || !date_debut || !date_fin || !duree_en_jours || !formateur_id) {
    return res.status(400).json({ error: "Champs obligatoires manquants." });
  }

  const d1 = new Date(date_debut);
  const d2 = new Date(date_fin);
  if (d1 > d2) {
    return res.status(400).json({ error: "La date de début doit précéder la date de fin." });
  }

  const insertSql = `
    INSERT INTO formation (titre, description, domaine_id, date_debut, date_fin, duree_en_jours, formateur_id)
    VALUES (?, ?, ?, ?, ?, ?, ?)
  `;

  // Permet domaine_id null s'il n'est pas fourni
  const domaineValue = domaine_id ? domaine_id : null;

  const values = [titre, description, domaineValue, date_debut, date_fin, duree_en_jours, formateur_id];

  req.db.query(insertSql, values, (err, result) => {
    if (err) return res.status(500).json({ error: err.message });
    res.status(201).json({ message: "Formation créée avec succès !" });
  });
});


/** 🔥 ROUTE : Modifier une formation */
router.put('/:id', (req, res) => {
  const { id } = req.params;
  const { titre, description, domaine_id, duree_en_jours, date_debut, date_fin } = req.body;
  if (!titre || !domaine_id || !duree_en_jours || !date_debut || !date_fin) {
    return res.status(400).json({ error: "Champs obligatoires manquants." });
  }
  const d1 = new Date(date_debut);
  const d2 = new Date(date_fin);
  if (d1 > d2) {
    return res.status(400).json({ error: "La date de début doit précéder la date de fin." });
  }
  const sql = `
    UPDATE formation SET
      titre = ?,
      description = ?,
      domaine_id = ?,
      duree_en_jours = ?,
      date_debut = ?,
      date_fin = ?
    WHERE id = ?
  `;
  const values = [titre, description, domaine_id, duree_en_jours, date_debut, date_fin, id];
  req.db.query(sql, values, (err, result) => {
    if (err) return res.status(500).json({ error: err.message });
    res.json({ message: "Formation modifiée avec succès !" });
  });
});

/** 🔥 ROUTE : Voir les candidats inscrits à une formation */
router.get('/:id/candidats', (req, res) => {
  const { id } = req.params;
  const sql = `
    SELECT Candidats.nom, Candidats.prenom, Candidats.email
    FROM Inscriptions
    JOIN Candidats ON Inscriptions.candidat_id = Candidats.id
    WHERE Inscriptions.formation_id = ?
  `;
  req.db.query(sql, [id], (err, rows) => {
    if (err) return res.status(500).json({ error: err.message });
    res.json(rows);
  });
});

module.exports = router;
