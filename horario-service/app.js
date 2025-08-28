import express from "express";
import mysql from "mysql2/promise";

const app = express();
app.use(express.json());

const dbConfig = {
  host: process.env.DB_HOST || "mysql",
  user: process.env.DB_USER || "root",
  password: process.env.DB_PASS || "rootpassword",
  database: process.env.DB_NAME || "banco_aula",
};

// Endpoint para listar horários - tanto na raiz quanto em /horario
app.get(["/", "/horario", "/horario/"], async (req, res) => {
  try {
    const connection = await mysql.createConnection(dbConfig);
    const [rows] = await connection.execute(
      "SELECT id, materia, dia_semana, horario_inicio, horario_fim FROM horario"
    );
    await connection.end();
    res.json({
      servico: "=== SERVIÇO: HORÁRIO DE AULAS UNIVERSIDADE ===",
      horario: rows,
    });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

const PORT = 6000;
app.listen(PORT, () => {
  console.log(`Servidor rodando na porta ${PORT}`);
});
