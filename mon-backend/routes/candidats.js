const express = require('express');
const bcrypt = require('bcrypt');
const router = express.Router();

// Route POST pour ajouter un candidat (inscription)
router.post('/', async (req, res) => {
  console.log('ROUTE POST /api/candidats appelée !');
  const { nom, prenom, email, numero_telephone, date_naissance, adresse, mot_de_passe } = req.body;

  if (!nom || !prenom || !email || !mot_de_passe) {
    return res.status(400).json({ error: 'Champs obligatoires manquants.' });
  }

  // Vérifier si l'email existe déjà
  req.db.query("SELECT * FROM Candidats WHERE email = ?", [email], async (err, rows) => {
    if (err) return res.status(500).json({ error: 'Erreur base de données.' });
    if (rows.length > 0) return res.status(409).json({ error: 'Email déjà utilisé.' });

    try {
      // Hacher le mot de passe
      const hash = await bcrypt.hash(mot_de_passe, 10);

      // Insérer le candidat
      const sql = `INSERT INTO Candidats 
        (nom, prenom, email, numero_telephone, date_naissance, adresse, mot_de_passe) 
        VALUES (?, ?, ?, ?, ?, ?, ?)`;
      const values = [nom, prenom, email, numero_telephone, date_naissance, adresse, hash];

      req.db.query(sql, values, (err, result) => {
        if (err) return res.status(500).json({ error: err.message });
        res.status(201).json({ message: 'Candidat ajouté avec succès !', id: result.insertId });
      });
    } catch (hashError) {
      return res.status(500).json({ error: 'Erreur lors du hachage du mot de passe.' });
    }
  });
});


// Route POST pour la connexion du candidat
router.post('/login', async (req, res) => {
  const { email, mot_de_passe } = req.body;

  if (!email || !mot_de_passe) {
    return res.status(400).json({ error: "Email et mot de passe obligatoires." });
  }

  const sql = 'SELECT * FROM Candidats WHERE email = ?';
  req.db.query(sql, [email], async (err, results) => {
    if (err) return res.status(500).json({ error: "Erreur base de données." });
    if (results.length === 0)
      return res.status(401).json({ error: "Email ou mot de passe incorrect." });

    try {
      const candidat = results[0];
      const match = await bcrypt.compare(mot_de_passe, candidat.mot_de_passe);
      if (!match)
        return res.status(401).json({ error: "Email ou mot de passe incorrect." });

      res.json({ message: "Connexion réussie !", candidat: { id: candidat.id, nom: candidat.nom, email: candidat.email } });
    } catch (compareError) {
      return res.status(500).json({ error: "Erreur lors de la vérification du mot de passe." });
    }
  });
});


// Route PUT pour modifier les infos du candidat par son ID
router.put('/:id', (req, res) => {
  const { id } = req.params;
  const { nom, prenom, email, numero_telephone, date_naissance, adresse } = req.body;

  if (!nom || !prenom || !email) {
    return res.status(400).json({ error: "Champs obligatoires manquants." });
  }

  const sql = `
    UPDATE Candidats SET
      nom = ?,
      prenom = ?,
      email = ?,
      numero_telephone = ?,
      date_naissance = ?,
      adresse = ?
    WHERE id = ?
  `;
  const values = [nom, prenom, email, numero_telephone, date_naissance, adresse, id];

  req.db.query(sql, values, (err, result) => {
    if (err) return res.status(500).json({ error: err.message });
    res.json({ message: "Informations mises à jour avec succès!" });
  });
});

// GET un candidat par son ID
router.get('/:id', (req, res) => {
  const { id } = req.params;
  const sql = 'SELECT id, nom, prenom, email, numero_telephone, date_naissance, adresse FROM Candidats WHERE id = ?';

  req.db.query(sql, [id], (err, rows) => {
    if (err) return res.status(500).json({ error: err.message });
    if (rows.length === 0) return res.status(404).json({ error: "Candidat introuvable." });
    res.json(rows[0]);
  });
});

// Dans routes/candidats.js ou routes/formations.js selon ton organisation
router.get('/:id/formations', (req, res) => {
  const { id } = req.params;
  const sql = `
    SELECT 
      f.id, 
      f.titre, 
      f.date_debut, 
      f.date_fin, 
      domaines.nom AS domaine, 
      f.duree_en_jours, 
      i.date_inscription
    FROM Inscriptions i
    JOIN formation f ON i.formation_id = f.id
    LEFT JOIN domaines ON f.domaine_id = domaines.id
    WHERE i.candidat_id = ?
    ORDER BY f.date_debut DESC
  `;
  req.db.query(sql, [id], (err, rows) => {
    if (err) return res.status(500).json({ error: err.message });
    res.json(rows);
  });
});


module.exports = router;
