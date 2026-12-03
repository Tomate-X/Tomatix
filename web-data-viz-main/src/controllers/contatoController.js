var contatoModel = require("../models/contatoModel");

function cadastrar(req, res) {
    var nome = req.body.nomeServer;
    var email = req.body.emailServer;
    var telefone = req.body.telefoneServer;
    var mensagem = req.body.mensagemServer;

    if (nome == undefined){
        res.status(400).send("O nome está indefinido!");
    } else if (email == undefined){
        res.status(400).send("O email está indefinido!");
    } else if (telefone == undefined){
        res.status(400).send("O telefone está indefinido!");
    } else if (mensagem == undefined){
        res.status(400).send("O mensagem está indefinido!");
    } else {
        contatoModel.cadastrar(nome, email, telefone, mensagem)
        .then(function (resultado) {
            res.status(201).json(resultado);
        })
        .catch(function (erro) {
            console.log(erro);
            console.error("Houve um erro ao cadastrar o contato!" + erro.sqlMessage);
            res.status(500).json(erro.sqlMessage);
        });
    }
}

module.exports = {
    cadastrar
};

