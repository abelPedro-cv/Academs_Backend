package utils

import(
	"encoding/json"
	
	"github.com/gofiber/fiber/v2"
)

func ParseBody(c *fiber.Ctx, x interface{})error{
	body := c.Body()

	err:= json.Unmarshal(body,x)

	if err != nil {
		return err
	}

	return nil
}

