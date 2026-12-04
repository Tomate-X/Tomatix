var registroModel = require("../models/registroModel");

function buscarKpis(req, res) {
    var idEstufa = req.params.idEstufa;

    if (idEstufa == undefined) {
        res.status(400).send("O id da estufa está indefinido!");
    } else {
        registroModel.buscarKpis(idEstufa)
            .then(function (resultado) {
                if (resultado.length > 0) {
                    res.status(200).json(resultado);
                } else {
                    res.status(204).send("Nenhum resultado encontrado!");
                }
            }).catch(function (erro) {
                console.log(erro);
                console.log("Houve um erro ao buscar os KPIs de alertas: ", erro.sqlMessage);
                res.status(500).json(erro.sqlMessage);
            });
    }
}

function buscarAlertasPorDia(req, res) {
    var idEstufa = req.params.idEstufa;

    if (idEstufa == undefined) {
        res.status(400).send("O id da estufa está indefinido!");
    } else {
        registroModel.buscarAlertasPorDia(idEstufa)
            .then(function (resultado) {
                if (resultado.length > 0) {
                    res.status(200).json(resultado);
                } else {
                    res.status(204).send("Nenhum resultado encontrado!");
                }
            }).catch(function (erro) {
                console.log(erro);
                console.log("Houve um erro ao buscar os alertas por dia: ", erro.sqlMessage);
                res.status(500).json(erro.sqlMessage);
            });
    }
}

function buscarTipoDeEstufa(){
    var idEstufa = req.params.idEstufa;
    if (idEstufa == undefined) {
        res.status(400).send("O id da estufa está indefinido!");
    } else {
        registroModel.buscarTipoDeEstufa(idEstufa)
            .then(function (resultado) {
                if (resultado.length > 0) {
                    res.status(200).json(resultado);
                } else {
                    res.status(204).send("Nenhum resultado encontrado!");
                }
            }).catch(function (erro) {
                console.log(erro);
                console.log("Houve um erro ao buscar os alertas por dia: ", erro.sqlMessage);
                res.status(500).json(erro.sqlMessage);
            });
    }
}

function cadastrar(req, res) {
    var registro = req.body.registroServer;
    var fkLeitura = req.body.fkLeituraServer;

    if (registro == undefined) {
        res.status(400).send("O registro está indefinido!");
    } else if (fkLeitura == undefined) {
        res.status(400).send("O id da leitura está indefinido!");
    } else {
        registroModel.cadastrar(registro, fkLeitura)
            .then(function (resultado) {
                console.log('Registro inserido com sucesso' + resultado)
                res.status(201).json(resultado);
            }).catch(function (erro) {
                console.log(erro);
                console.log("Houve um erro ao cadastrar o registro: ", erro.sqlMessage);
                res.status(500).json(erro.sqlMessage);
            });
    }
}

module.exports = {
    buscarKpis,
    buscarAlertasPorDia,
    buscarTipoDeEstufa,
    cadastrar
};