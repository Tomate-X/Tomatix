var database = require("../database/config");
function cadastrar(nome, email, telefone, mensagem) {
    var instrucaoSql = `
    INSERT INTO CONTATO (nome, email, telefone, descricao) VALUES
    ('${nome}', '${email}', '${telefone}', '${mensagem}')
    `;

    console.log("Executando intrução Sql: \n" + instrucaoSql)
    return database.executar(instrucaoSql);
}

module.exports = {
    cadastrar
};
