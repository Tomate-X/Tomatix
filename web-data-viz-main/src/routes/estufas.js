var express = require("express");
var router = express.Router();

var estufaController = require("../controllers/estufaController");

router.get("/listar/:idEmpresa", function (req, res) {
    estufaController.buscarPorEmpresa(req, res);
});

module.exports = router;