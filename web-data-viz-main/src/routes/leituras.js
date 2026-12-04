    var express = require("express");
    var router = express.Router();

    var leituraController = require ("../controllers/leituraControllers");

    // leituras do dia mais recente, uma por hora
    router.get("/dia/:idEstufa", function (req, res) {
        leituraController.buscarLeiturasDoDia(req, res);
    });

    router.get("/tempo-real/:idEstufa", function (req, res) {
        leituraController.buscarLeiturasTempoReal(req, res);
    });

    module.exports = router;

    