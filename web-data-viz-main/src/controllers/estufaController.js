var estufaModel = require("../models/estufaModel");

function buscarPorEmpresa(req, res) {
    var idEmpresa = req.params.idEmpresa; 
// ID da estufa que veio da URL do fetch, passada pelo id da empresa que é guardado no sessionStorage
// Quando o login é efetivado 

    if (idEmpresa == undefined) {
        res.status(400).send("O id da empresa está indefinido!");
    } else {
        estufaModel.buscarPorEmpresa(idEmpresa)
            .then(function (resultado) {
                if (resultado.length > 0) {
                    res.status(200).json(resultado);
                } else {
                    res.status(204).send("Nenhuma estufa encontrada!");
                }
            }).catch(function (erro) {
                console.log(erro);
                console.log("Houve um erro ao buscar as estufas: ", erro.sqlMessage);
                res.status(500).json(erro.sqlMessage);
            });
    }
}

module.exports = {
    buscarPorEmpresa
};