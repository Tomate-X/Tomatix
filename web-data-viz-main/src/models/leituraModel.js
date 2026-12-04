var database = require("../database/config");

// Buscar últimas leituras de uma estufa (últimas N leituras)
function buscarUltimasLeituras(idEstufa, limite_linhas) {
  var instrucaoSql = `
    SELECT 
      l.id,
      l.ppfd,
      l.dtHora,
      DATE_FORMAT(l.dtHora, '%H:%i:%s') AS momento_grafico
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
      DATE_FORMAT(l.dtHora, '%H:%i:%s') AS momento_grafico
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
