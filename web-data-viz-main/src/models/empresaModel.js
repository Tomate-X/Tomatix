var database = require("../database/config");

function buscarPorId(id) {
  var instrucaoSql = `SELECT * FROM EMPRESA WHERE id = '${id}'`;

  return database.executar(instrucaoSql);
}

function listar() {   //ALIAS adicionado ao token para a API funcionar de forma nativa
  var instrucaoSql = `SELECT id, razaoSocial, cnpj, token AS codigo_ativacao FROM EMPRESA`;

  return database.executar(instrucaoSql);
}

function buscarPorCnpj(cnpj) {
  var instrucaoSql = `SELECT * FROM EMPRESA WHERE cnpj = '${cnpj}'`;

  return database.executar(instrucaoSql);
}

function cadastrar(razaoSocial, cnpj) {
  var instrucaoSql = `INSERT INTO EMPRESA (razaoSocial, cnpj) VALUES ('${razaoSocial}', '${cnpj}')`;

  return database.executar(instrucaoSql);
}

module.exports = { buscarPorCnpj, buscarPorId, cadastrar, listar };
