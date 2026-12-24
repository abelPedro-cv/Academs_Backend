package models

type TipoProfessor struct{
	ID uint
	Nome string
	Descricao string
}

func (TipoProfessor) TableName() string{
	return "tipoProfessor"
}