
import express from 'express';
import cors from 'cors';
import pool from './config/db.js';

const app = express();

// Middlewares
app.use(cors());
app.use(express.json());

// Première route : vérifier le serveur
app.get('/api/test', (req, res) => {
    res.json({
        message: 'Backend fonctionne correctement'
    });
});

// Deuxième route : vérifier PostgreSQL
app.get('/api/test-db', async (req, res) => {
    try {
        const result = await pool.query('SELECT NOW()');

        res.json({
            message: 'Connexion PostgreSQL réussie',
            date: result.rows[0].now
        });

    } catch (error) {
        console.error(error);

        res.status(500).json({
            message: 'Erreur de connexion à PostgreSQL'
        });
    }
});
app.get('/', (req, res) => {
    res.send('Bienvenue sur MyTrip API');
});

// Démarrer le serveur
const PORT = process.env.PORT || 3000;

app.listen(PORT, () => {
    console.log(`Serveur démarré sur http://localhost:${PORT}`);
});



