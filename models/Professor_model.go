package models

type Professor struct{
	ID uint64 `gorm:"primarykey"`

	Pessoa `gorm:"embedded"`

	ContaID *uint64
	TipoProfessorID *uint64
	CodigoProfessor string `gorm:"unique;not null"`
	Especialidade string

	//Conta *ContaUtlizador
	//TipoProfessor *TipoProffsor

}

func (Professor) TableName() string{
	return "professor"
}