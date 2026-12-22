package config

import (
	"gorm.io/gorm"
	"gorm.io/driver/mysql"
)

var DB *gorm.DB

func Connect(){
	// Connect with db
	connection, err := gorm.Open(mysql.Open("root:@/academs"), &gorm.Config{})

	if err != nil{
		panic("could not connect to the database")
	}

	DB = connection
}