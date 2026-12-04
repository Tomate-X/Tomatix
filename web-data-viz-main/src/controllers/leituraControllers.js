var leituraModel = require("../models/leituraModel");

function buscarUltimasLeituras(req, res) {
    const limite_linhas = 24; // pegamos 24 pois queremos as últimas 24 leituras
    var idEstufa = req.params.idEstufa;

    leituraModel.buscarUltimasLeituras(idEstufa, limite_linhas)
    .then(function (resultado) {
        if (resultado.length > 0){
            res.status(200).json(resultado);
        } else {
            res.status(204).send("Nenhum resultado encontrado!")
        }
    })
    .catch(function (erro) {
        console.log(erro)
            console.log("Erro ao buscar ultimas leituras ", erro.sqlMessage);
            res.status(500).json(erro.sqlMessage);
    });

}

function buscarLeiturasTempoReal(req, res) {
    var idEstufa = req.params.idEstufa;

    leituraModel.buscarLeituraTempoReal(idEstufa)
    .then(function (resultado) {
        if (resultado.length > 0){
            res.status(200).json(resultado);
        } else {
            res.status(204).send("Nenhum resultado atual encontrado!")
        }
    })
    .catch(function (erro) {
        console.log(erro)
            console.log("Erro ao buscar leitura em tempo real " + erro.sqlMessage);
            res.status(500).json(erro.sqlMessage);
    });
}

module.exports = {
    buscarUltimasLeituras,
    buscarLeiturasTempoReal
};
