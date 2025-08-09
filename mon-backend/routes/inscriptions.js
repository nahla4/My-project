const express = require('express');
const router = express.Router();

// Créer une inscription
router.post('/', (req, res) => {
  const { candidat_id, formation_id } = req.body;
  if (!candidat_id || !formation_id) {
    return res.status(400).json({ error: "Champs obligatoires manquants." });
  }
  const sql = `
    INSERT INTO Inscriptions (candidat_id, formation_id)
    VALUES (?, ?)
  `;
  req.db.query(sql, [candidat_id, formation_id], (err, result) => {
    if (err) {
      // Gérer le cas inscription déjà existante (clé unique ?)
      if (err.code === 'ER_DUP_ENTRY') {
        return res.status(409).json({ error: "Déjà inscrit à cette formation." });
      }
      return res.status(500).json({ error: err.message });
    }
    res.status(201).json({ message: "Inscription réussie !" });
  });
});

// Supprimer une inscription
router.delete('/', (req, res) => {
  const { candidat_id, formation_id } = req.body;
  if (!candidat_id || !formation_id) {
    return res.status(400).json({ error: "Champs obligatoires manquants." });
  }
  const sql = `
    DELETE FROM Inscriptions WHERE candidat_id = ? AND formation_id = ?
  `;
  req.db.query(sql, [candidat_id, formation_id], (err, result) => {
    if (err) return res.status(500).json({ error: err.message });
    if (result.affectedRows === 0) {
      return res.status(404).json({ error: "Inscription non trouvée." });
    }
    res.json({ message: "Inscription annulée avec succès." });
  });
});

module.exports = router;
