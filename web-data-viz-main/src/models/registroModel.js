var database = require("../database/config");

// KPIs: total, cuidado e crítico dos últimos 7 dias de uma estufa
function buscarKpis(idEstufa) {
    var instrucaoSql = `
        SELECT
            COUNT(r.id) AS total,
            COUNT(CASE WHEN r.registro = 'cuidado' THEN 1 END) AS cuidado,
            COUNT(CASE WHEN r.registro = 'critico' THEN 1 END) AS critico
        FROM REGISTRO r
            JOIN LEITURA_LUMINOSIDADE l ON r.fk_leitura = l.id
            JOIN SENSOR s ON l.fk_sensor = s.id
        WHERE s.fk_estufa = ${idEstufa}
            AND l.dtHora >= DATE_SUB(NOW(), INTERVAL 7 DAY);
    `;

    console.log("Executando a instrução SQL: \n" + instrucaoSql);
    return database.executar(instrucaoSql);
}

// Gráfico: quantidade de alertas por dia (últimos 7 dias) de uma estufa
function buscarAlertasPorDia(idEstufa) {
    var instrucaoSql = `
        SELECT
            DATE_FORMAT(l.dtHora, '%d/%m') AS dia,
            COUNT(CASE WHEN r.registro = 'cuidado' THEN 1 END) AS cuidado,
            COUNT(CASE WHEN r.registro = 'critico' THEN 1 END) AS critico
        FROM REGISTRO r
            INNER JOIN LEITURA_LUMINOSIDADE l ON r.fk_leitura = l.id
            INNER JOIN SENSOR s ON l.fk_sensor = s.id
        WHERE s.fk_estufa = ${idEstufa}
            AND l.dtHora >= DATE_SUB(NOW(), INTERVAL 7 DAY)
        GROUP BY DATE(l.dtHora), DATE_FORMAT(l.dtHora, '%d/%m')
        ORDER BY DATE(l.dtHora);
    `;

    console.log("Executando a instrução SQL: \n" + instrucaoSql);
    return database.executar(instrucaoSql);
}

function buscarTipoDeEstufa(idEstufa){
    var instrucaoSql = `
        SELECT tipoFase FROM ESTUFA
            WHERE id = ${idEstufa}
    `
    console.log("Executando a instrução SQL: \n" + instrucaoSql);
    return database.executar(instrucaoSql);
}

// Só insere se essa leitura ainda não tiver registro (evita duplicar ao recarregar a página)
function cadastrar(registro, fkLeitura) {
    var instrucaoSql = `
        INSERT INTO REGISTRO (registro, fk_leitura)
        SELECT '${registro}', ${fkLeitura}
        FROM DUAL
        WHERE NOT EXISTS (
            SELECT 1 FROM REGISTRO WHERE fk_leitura = ${fkLeitura}
        );
    `;

    console.log("Executando a instrução SQL: \n" + instrucaoSql);
    return database.executar(instrucaoSql);
}  

module.exports = {
    buscarKpis,
    buscarAlertasPorDia,
    buscarTipoDeEstufa,
    cadastrar
};