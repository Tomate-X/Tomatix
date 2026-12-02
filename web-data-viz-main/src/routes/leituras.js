    var express = require("express");
    var router = express.Router();

    var leituraController = require ("../controllers/leituraControllers");

    //últimas X leituras
    router.get("/ultimas/:idSensor", function (req, res) {
        leituraController.buscarUltimasLeituras(req, res);
    });

    //última leitura (tempo atual)
    router.get("/tempo-real/:idSensor", function (req, res) {
        leituraController.buscarLeiturasTempoReal (req,res);
    });

    module.exports = router;

    