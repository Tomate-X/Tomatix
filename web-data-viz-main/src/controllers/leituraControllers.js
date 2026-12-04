var leituraModel = require("../models/leituraModel");

function buscarLeiturasDoDia(req, res) {
    var idEstufa = req.params.idEstufa;

    leituraModel.buscarLeiturasDoDia(idEstufa)
    .then(function (resultado) {
        if (resultado.length > 0){
            res.status(200).json(resultado);
        } else {
            res.status(204).send("Nenhum resultado encontrado!")
        }
    })
    .catch(function (erro) {
        console.log(erro)
            console.log("Erro ao buscar leituras do dia ", erro.sqlMessage);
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
    buscarLeiturasDoDia,
    buscarLeiturasTempoReal
};

