var express = require("express");
var router = express.Router();

var registroController = require("../controllers/registroController");

router.get("/kpis/:idEstufa", function (req, res) {
    registroController.buscarKpis(req, res);
});

router.get("/semana/:idEstufa", function (req, res) {
    registroController.buscarAlertasPorDia(req, res);
});

router.post("/cadastrar", function (req, res) {
    registroController.cadastrar(req, res);
});

module.exports = router;