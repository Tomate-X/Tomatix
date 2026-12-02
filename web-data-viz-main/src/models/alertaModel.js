var database = require("../database/config"); 

function listarPorSemana(estufaId){

    var instrucaoSql = ` 
SELECT DATE(L.dtHora) AS dia, R.registro AS tipo, COUNT(*) AS total FROM REGISTRO R
JOIN LEITURA_LUMINOSIDADE L ON R.fk_leitura = L.id
WHERE R.fk_estufa = 1
AND DATEDIFF(CURDATE(), L.dtHora) <=6
GROUP BY dia, R.registro
ORDER BY dia ASC; 
`;
console.log("Executando a instrução SQL: \n" + instrucaoSql);
  return database.executar(instrucaoSql);
}
//cadastra um alerta. Útil se o alerta for gerado pelo backend ou por uma tela.
function cadastrar(registro, fkLeitura, fkEstufa){
    var instrucaoSql = `INSERT INTO REGISTRO (registro, fk_leitura, fk_estufa)
    VALUES ('${registro}'), ${fkLeitura}, ${fkEstufa}
    `;
console.log("Executando a instrução SQL: \n" + instrucaoSql);
    return database.executar(instrucaoSql);
}

module.exports = {
    listarPorSemana,
    cadastrar
};