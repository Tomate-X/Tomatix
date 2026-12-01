var leituraModel = require("../models/leituraModel");

function buscarUltimasLeituras(req, res) {
    const limite_linhas = 24; // pegamos 24 pois lemos PPFD por hora
    var idSensor = req.params.idSensor;

    leituraModel.buscarUltimasLeituras(idSensor, limite_linhas)
    .then(function (resultado) {
        if (resultado.length > 0){
            res.status(200).json(resultado);
        } else {
            res.status(204).send("Nenhum resultado encontrado!")
        }
    })
    .catch(function (erro) {
        console.log(erro) 
            console.log("Erro ao buscar leituras ", erro.sqlMessage);
            res.status(500).json(erro.sqlMessage);
    });

}

function buscarLeiturasTempoReal(req, res) {
    var idSensor = req.params.idSensor;

    leituraModel.buscarLeituraTempoReal(idSensor)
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

