var database = require("../database/config");

// Buscar as leituras do dia mais recente, uma por hora
function buscarLeiturasDoDia(idEstufa) {
  var instrucaoSql = `
    SELECT
      DATE_FORMAT(l.dtHora, '%H:00') AS hora,
      AVG(l.ppfd) AS ppfd,
      MAX(l.id) AS id
    FROM LEITURA_LUMINOSIDADE l
      INNER JOIN SENSOR s ON l.fk_sensor = s.id
    WHERE s.fk_estufa = ${idEstufa}
      AND DATE(l.dtHora) = (
        SELECT MAX(DATE(l2.dtHora))
        FROM LEITURA_LUMINOSIDADE l2
          INNER JOIN SENSOR s2 ON l2.fk_sensor = s2.id
        WHERE s2.fk_estufa = ${idEstufa}
      )
    GROUP BY DATE_FORMAT(l.dtHora, '%H:00')
    ORDER BY MIN(l.dtHora) ASC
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
      DATE_FORMAT(l.dtHora, '%H:00') AS momento_grafico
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
  buscarLeiturasDoDia,
  buscarLeituraTempoReal
};

