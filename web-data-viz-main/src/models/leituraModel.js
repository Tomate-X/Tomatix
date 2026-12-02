var database = require("../database/config");

// Buscar últimas leituras (ppfd, dtHora, momento_grafico)
function buscarUltimasLeituras(idSensor, limite_linhas) {
  var instrucaoSql = `
    SELECT ppfd, dtHora, DATE_FORMAT(dtHora, '%H:%i:%s') as momento_grafico 
    FROM LEITURA_LUMINOSIDADE
    WHERE fk_sensor = ${idSensor}
    ORDER BY id DESC
    LIMIT ${limite_linhas}
  `;
  console.log("Executando a instrução SQL: \n" + instrucaoSql);
  return database.executar(instrucaoSql);
}

// Buscar última leitura (tempo real)
function buscarLeituraTempoReal(idSensor) {
  var instrucaoSql = `
    SELECT ppfd, DATE_FORMAT(dtHora, '%H:%i:%s') as momento_grafico, fk_sensor
    FROM LEITURA_LUMINOSIDADE
    WHERE fk_sensor = ${idSensor}
    ORDER BY id DESC
    LIMIT 1
  `;
  console.log("Executando a instrução SQL: \n" + instrucaoSql);
  return database.executar(instrucaoSql);
}

module.exports = {
  buscarUltimasLeituras,
  buscarLeituraTempoReal
};