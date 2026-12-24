import express from 'express';
import pool from './config/db';
import jwt from 'jsonwebtoken';
import { checkCredentialsExists } from './request';




const app = express();

app.use(express.json());


app.post('/login', (req, res) => {
    body = req.body;
    try {
        const jwt = loginServer(body.email, body.password);
        res.status(200).json({jwt})
    }
    catch (error) {
        res.status(500).json({"error": error.message})
    }
} )


// // GET endpoint
// app.get('/users', (req, res) => {
//     res.json({ message: "Hello from the server!" });
// });

// // POST endpoint
// app.post('/users', (req, res) => {
//     const user = req.body;
//     res.status(201).json(user);
// });

// // Start server
// app.listen(3000, () => {
//     console.log("Server running on port 3000");
// });

async function loginServer(email, password){

    const exist = checkCredentialsExists // select users with the same password and email and check if it exists
    if(exist){
        const token = jwt.sign(
            { email, password },
            'MY_SECRET_KEY',
            { expiresIn: '1h' }
        );
        return token
    }
    else{
        throw "User not found"
    }

  
}

