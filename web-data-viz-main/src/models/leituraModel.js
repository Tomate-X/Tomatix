var database = require("../database/config");

// Buscar últimas leituras de uma estufa
function buscarUltimasLeituras(idEstufa, limite_linhas) {
  var instrucaoSql = `
    SELECT 
      l.id,
      l.ppfd,
      l.dtHora,
      DATE_FORMAT(l.dtHora, '%d/%m %H:%i') AS momento_grafico
    FROM LEITURA_LUMINOSIDADE l
      INNER JOIN SENSOR s ON l.fk_sensor = s.id
    WHERE s.fk_estufa = ${idEstufa}
    ORDER BY l.id DESC
    LIMIT ${limite_linhas}
  `;
  console.log("Executando a instrução SQL: \n" + instrucaoSql);
  return database.executar(instrucaoSql);
}

// Buscar última leitura de uma estufa (tempo real)
function buscarLeituraTempoReal(idEstufa) {
  var instrucaoSql = `
    SELECT 
      l.id,
      l.ppfd,
      DATE_FORMAT(l.dtHora, '%d/%m %H:%i') AS momento_grafico
    FROM LEITURA_LUMINOSIDADE l
      INNER JOIN SENSOR s ON l.fk_sensor = s.id
    WHERE s.fk_estufa = ${idEstufa}
    ORDER BY l.id DESC
    LIMIT 1
  `;
  console.log("Executando a instrução SQL: \n" + instrucaoSql);
  return database.executar(instrucaoSql);
}

module.exports = {
  buscarUltimasLeituras,
  buscarLeituraTempoReal
};

// var database = require("../database/config");

// // Buscar últimas leituras (ppfd, dtHora, momento_grafico)
// function buscarUltimasLeituras(idSensor, limite_linhas) {
//   var instrucaoSql = `
//     SELECT ppfd, dtHora, DATE_FORMAT(dtHora, '%H:%i:%s') as momento_grafico 
//     FROM LEITURA_LUMINOSIDADE
//     WHERE fk_sensor = ${idSensor}
//     ORDER BY id DESC
//     LIMIT ${limite_linhas}
//   `;
//   console.log("Executando a instrução SQL: \n" + instrucaoSql);
//   return database.executar(instrucaoSql);
// }

// // Buscar última leitura (tempo real)
// function buscarLeituraTempoReal(idSensor) {
//   var instrucaoSql = `
//     SELECT ppfd, DATE_FORMAT(dtHora, '%H:%i:%s') as momento_grafico, fk_sensor
//     FROM LEITURA_LUMINOSIDADE
//     WHERE fk_sensor = ${idSensor}
//     ORDER BY id DESC
//     LIMIT 1
//   `;
//   console.log("Executando a instrução SQL: \n" + instrucaoSql);
//   return database.executar(instrucaoSql);
// }

// module.exports = {
//   buscarUltimasLeituras,
//   buscarLeituraTempoReal
// };