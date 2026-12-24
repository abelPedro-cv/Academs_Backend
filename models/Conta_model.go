package models

import "time"

type Conta struct {
	ID           uint
	UserName     string
	PasswordHash string `json:"-"`
	Estado       bool
	DataCriacao  time.Time
	UltimoAcesso *time.Time
}

func (Conta) TableName() string{
	return "conta"
}