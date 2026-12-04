var express = require("express");
var router = express.Router();

var estufaController = require("../controllers/estufaController");

router.get("/listar/:idEmpresa", function (req, res) {
    estufaController.buscarPorEmpresa(req, res);
});

router.get("/buscar/:idEstufa", function (req, res) {
    estufaController.buscarPorId(req, res);
});

module.exports = router;