var database = require("../database/config");

function buscarPorEmpresa(idEmpresa) {
    var instrucaoSql = `
        SELECT 
            id,
            tipoFase,
            identificador,
            fk_empresa
        FROM ESTUFA
        WHERE fk_empresa = ${idEmpresa};
    `;

    console.log("Executando a instrução SQL: \n" + instrucaoSql);
    return database.executar(instrucaoSql);
}

function buscarPorId(idEstufa) {
    var instrucaoSql = `
        SELECT 
            id,
            tipoFase,
            identificador,
            fk_empresa
        FROM ESTUFA
        WHERE id = ${idEstufa};
    `;

    console.log("Executando a instrução SQL: \n" + instrucaoSql);
    return database.executar(instrucaoSql);
}

module.exports = {
    buscarPorEmpresa,
    buscarPorId
};