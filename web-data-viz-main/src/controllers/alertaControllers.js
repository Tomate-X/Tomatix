var alertaModel = require("../models/alertaModel");

function listaPorSemana(){
   var estufaId = req.params.estufaId;

   if (!estufaId){
    res.status(400).send("O id da estufa está indefinido!")
    return;
   }

   alertaModel.listaPorSemana(estufaId)
   .then(function (resultado) {
    res.status(200).json(resultado);
   })
   .catch(function (erro) {
    console.log(erro);
    console.log("Erro ao listar alertas ")
   })
}