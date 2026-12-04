    var express = require("express");
    var router = express.Router();

    var leituraController = require ("../controllers/leituraControllers");

    // últimas leituras (últimas 24) - legado
    router.get("/ultimas/:idEstufa", function (req, res) {
        leituraController.buscarUltimasLeituras(req, res);
    });

    router.get("/tempo-real/:idEstufa", function (req, res) {
        leituraController.buscarLeiturasTempoReal(req, res);
    });

    module.exports = router;

    
