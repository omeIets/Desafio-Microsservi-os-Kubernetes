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

// Endpoint para listar solicitação de documentos - tanto na raiz quanto em /documentos
app.get(["/", "/documentos", "/documentos/"], async (req, res) => {
  try {
    const connection = await mysql.createConnection(dbConfig);
    const [rows] = await connection.execute(
      "SELECT aluno_id, tipo, status, data_solicitacao FROM documentos"
    );
    await connection.end();
    res.json({
      servico: "=== SERVIÇO: SOLICITAÇÃO DE DOCUMENTOS UNIVERSIDADE ===",
      documentos: rows,
    });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

const PORT = 5000;
app.listen(PORT, () => {
  console.log(`Servidor rodando na porta ${PORT}`);
});
