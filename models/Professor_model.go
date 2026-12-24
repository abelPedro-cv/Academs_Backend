package models

import "time"

type Professor struct {
	Pessoa
	ID              string
	codigoProfessor string
	Especialidade   string
	Qualificacao    string
	DataAdmissao    time.Time
	TipoProfessorID uint
	ContaID uint
	Estado bool
}

func (Professor) TableName() string {
	return "professor"
}