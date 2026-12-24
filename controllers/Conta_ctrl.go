package controllers

import(
	"github.com/gofiber/fiber/v2"
	"encoding/json"
	"strconv"
	"math/rand"
	"main.go/models"
)

var Conta [] models.Conta

func criarConta(c *fiber.Ctx) error{
	c.Set("Content-Type", "application/jso")
	var contaU models.Conta

	err := json.Unmarshal(c.Body(), &contaU)

	if err != nil{
		c.Status(fiber.StatusInternalServerError)
		c.JSON(fiber.Map{
			"Message":"Erro ao criar conta",
		})
	}
	contaU.ID = strconv.Itoa(rand.Intn(100))

	Conta = append(Conta, contaU)

	data, err := json.Marshal(contaU)

	if err != nil{
		c.Status(fiber.StatusBadRequest)
		c.JSON(fiber.Map{
			"Messsage":"Tente novamente",
		})
	}

	c.Status(fiber.StatusCreated)
	c.JSON(fiber.Map{
		"Message":"Conta criada com sucesso",
		"Data": data,
	})






}