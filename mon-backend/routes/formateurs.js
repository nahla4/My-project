const express = require('express');
const bcrypt = require('bcrypt');
const router = express.Router();

// Inscription formateur
router.post('/', async (req, res) => {
  const { nom, prenom, email, numero_telephone, domaine, date_naissance, adresse, mot_de_passe } = req.body;
  if (!nom || !prenom || !email || !mot_de_passe) {
    return res.status(400).json({ error: "Champs obligatoires manquants." });
  }

  req.db.query("SELECT * FROM Formateurs WHERE email=?", [email], async (err, rows) => {
    if (err) return res.status(500).json({ error: "Erreur base de données." });
    if (rows.length > 0) return res.status(409).json({ error: "Email déjà utilisé." });

    const hash = await bcrypt.hash(mot_de_passe, 10);
    const sql = `INSERT INTO Formateurs (nom, prenom, email, numero_telephone, domaine, date_naissance, adresse, mot_de_passe)
                 VALUES (?, ?, ?, ?, ?, ?, ?, ?)`;
    const values = [nom, prenom, email, numero_telephone, domaine, date_naissance, adresse, hash];
    req.db.query(sql, values, (err, result) => {
      if (err) return res.status(500).json({ error: err.message });
      res.status(201).json({ message: "Formateur ajouté avec succès !", id: result.insertId });
    });
  });
});

// Connexion formateur
router.post('/login', async (req, res) => {
  const { email, mot_de_passe } = req.body;
  if (!email || !mot_de_passe) {
    return res.status(400).json({ error: "Email et mot de passe obligatoires." });
  }
  const sql = 'SELECT * FROM Formateurs WHERE email = ?';
  req.db.query(sql, [email], async (err, results) => {
    if (err) return res.status(500).json({ error: "Erreur base de données." });
    if (results.length === 0)
      return res.status(401).json({ error: "Email ou mot de passe incorrect." });
    const formateur = results[0];
    const match = await bcrypt.compare(mot_de_passe, formateur.mot_de_passe);
    if (!match)
      return res.status(401).json({ error: "Email ou mot de passe incorrect." });

    res.json({
      message: "Connexion réussie !",
      formateur: { id: formateur.id, nom: formateur.nom, email: formateur.email }
    });
  });
});

// GET infos d’un formateur par id
router.get('/:id', (req, res) => {
  const { id } = req.params;
  const sql = 'SELECT id, nom, prenom, email, numero_telephone, domaine, date_naissance, adresse FROM Formateurs WHERE id = ?';
  req.db.query(sql, [id], (err, rows) => {
    if (err) return res.status(500).json({ error: err.message });
    if (rows.length === 0) return res.status(404).json({ error: "Formateur introuvable." });
    res.json(rows[0]);
  });
});

// Modification du profil formateur (PUT)
router.put('/:id', (req, res) => {
  const { id } = req.params;
  const { nom, prenom, email, numero_telephone, domaine, date_naissance, adresse } = req.body;
  if (!nom || !prenom || !email) {
    return res.status(400).json({ error: "Champs obligatoires manquants." });
  }
  const sql = `
    UPDATE Formateurs SET
      nom = ?,
      prenom = ?,
      email = ?,
      numero_telephone = ?,
      domaine = ?,
      date_naissance = ?,
      adresse = ?
    WHERE id = ?
  `;
  const values = [nom, prenom, email, numero_telephone, domaine, date_naissance, adresse, id];
  req.db.query(sql, values, (err, result) => {
    if (err) return res.status(500).json({ error: err.message });
    res.json({ message: "Profil formateur mis à jour !" });
  });
});

module.exports = router;
