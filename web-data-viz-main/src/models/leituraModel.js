var database = require("../database/config");

//busca as últimas leituras (PPFD, dtHora, momento_grafico)
function buscarUltimasLeituras(idSensor, limite_linhas) {
    var instrucaoSql = `
SELECT ppfd, dtHora, DATE_FORMAT(dtHora, '%H:%d:%m') AS momento_grafico FROM LEITURA_LUMINOSIDADE
 WHERE fk_sensor = ${idSensor}
 ORDER BY id DESC
 LIMIT ${limite_linhas};`;
}

    console.log("Executando a instrução SQL: \n" + instrucaoSql);
    return database.executar(instrucaoSql);

//buscar última leitura (em tempo real)
function buscarLeituraTempoReal (idSensor) {
    var instrucaoSql = `
SELECT ppfd, dtHora, DATE_FORMAT(dtHora, '%H:%d:%m') AS momento_grafico, fk_sensor FROM LEITURA_LUMINOSIDADE
WHERE fk_sensor = ${idSensor}
ORDER BY id DESC
LIMIT 1; -- limite fixo para pegar sempre a primeira leitura (logo, a atual)
    `;
    console.log("Executando a instrução SQL \n" + instrucaoSql);
    return database.executar(instrucaoSql);


    module.exports = {
        buscarUltimasLeituras,
        buscarLeituraTempoReal
    };
    


}