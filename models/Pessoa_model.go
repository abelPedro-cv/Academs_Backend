package models

import "time"

type Pessoa struct{
	ID uint64 `gorm:"primarykey"`
	PrimeiroNome string
	UltimoNome string
	DataNascimento time.Time
	Sexo string
	Nacionalidade string
	Provincia string
	Bairro string
	Quarteirao string
	Numero_de_casa string
	Telefone string
}

func (Pessoa) TableName() string{
	return "pessoa"
}