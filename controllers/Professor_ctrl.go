package controllers
import (
	"encoding/json"
	"strconv"
	"math/rand"
	"github.com/gofiber/fiber/v2"
	"main.go/models"
)

var NewProf []models.Professor

func criarProfessor(c *fiber.Ctx)error{
	c.Set("Content-Type","application/json")
	var prof models.Professor

	err := json.Unmarshal(c.Body(), &prof)

	if err != nil{
		return c.SendStatus(500)
	}

	prof.ID = strconv.Itoa(rand.Intn(1000))
	
	NewProf = append(NewProf, prof)

	data, err := json.Marshal(prof)

	if err != nil {
		return c.SendStatus(500)
	}

	c.Status(fiber.StatusCreated)

	return c.JSON(fiber.Map{
		"Message": "Professor Criado",
		"Dados de professor criado": data,
	})
	
}

func listarProfessor(c *fiber.Ctx) error{
	c.Set("Content-Type", "application/json")
	c.Status(fiber.StatusOK)
	return c.JSON(fiber.Map{
		"Message": "Professores existentes",
		"data": NewProf,
	})
}


func actualizarProfessor(c *fiber.Ctx) error{
	c.Set("Content-Type", "application/json")
	

	for index, item := range NewProf{
		if item.ID == c.Params("id"){
			NewProf = append(NewProf[:index], NewProf[index:]...)

			var prof models.Professor
			err:= json.Unmarshal(c.Body(), &prof)

			if err != nil{
				c.Status(fiber.StatusConflict)
				return c.JSON(fiber.Map{
					"Message": "Erro ao actualizar o professor"
				})

				NewProf = append(NewProf, prof)

				data, err := json.Marshal(prof)

				if err != nil{
					return c.JSON{
						"Message": "Erro"
					}
				}

				return c.JSON(fiber.Map{
					"Message": "Professor actualizado"
				})
			}


		}else{
			c.Status(fiber.StatusNotFound)
			c.JSON(fiber.Map{
				"Message": "Professor nao encontrado"
			})
		}
	}

}