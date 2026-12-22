-- ACADEMS | Base de dados MySQL 8.0.16+
-- Fonte: ACADEMS_Documentacao_Tecnica_sem_capa(2).docx, figuras 08 a 19.
-- Revisão: Pessoa é abstracta em Go e não tem tabela própria.
-- Executar numa base nova. Não remove tabelas nem dados existentes.
CREATE DATABASE IF NOT EXISTS academs CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE academs;

-- Pessoas e autenticação / conta_utilizador
CREATE TABLE `conta_utilizador` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `email` VARCHAR(254) NOT NULL,
  `password_hash` VARCHAR(255) NOT NULL,
  `estado` VARCHAR(30) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_conta_utilizador_email` (`email`)
) ENGINE=InnoDB;

-- Pessoas e autenticação / perfil
CREATE TABLE `perfil` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `nome` VARCHAR(80) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_perfil_nome` (`nome`)
) ENGINE=InnoDB;

-- Segurança e auditoria / permissao
CREATE TABLE `permissao` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `codigo` VARCHAR(100) NOT NULL,
  `descricao` VARCHAR(255) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_permissao_codigo` (`codigo`)
) ENGINE=InnoDB;

-- Organização académica / nivel_ensino
CREATE TABLE `nivel_ensino` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `nome` VARCHAR(80) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_nivel_ensino_nome` (`nome`)
) ENGINE=InnoDB;

-- Organização académica / ano_lectivo
CREATE TABLE `ano_lectivo` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `inicio` DATE NOT NULL,
  `fim` DATE NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_ano_lectivo_1` (`inicio`, `fim`),
  CONSTRAINT `ck_ano_lectivo_1` CHECK (fim >= inicio)
) ENGINE=InnoDB;

-- Organização académica / disciplina
CREATE TABLE `disciplina` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `codigo` VARCHAR(50) NOT NULL,
  `nome` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_disciplina_codigo` (`codigo`)
) ENGINE=InnoDB;

-- Secretaria e direcção / cargo
CREATE TABLE `cargo` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `nome` VARCHAR(100) NOT NULL,
  `ambito` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_cargo_1` (`nome`, `ambito`)
) ENGINE=InnoDB;

-- Smart Attendance / camera
CREATE TABLE `camera` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `local` VARCHAR(150) NOT NULL,
  `estado` VARCHAR(30) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB;

-- Pessoas e autenticação / tipo_professor
CREATE TABLE `tipo_professor` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `nome` VARCHAR(80) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_tipo_professor_nome` (`nome`)
) ENGINE=InnoDB;

-- Pessoas e autenticação / conta_perfil
CREATE TABLE `conta_perfil` (
  `conta_id` BIGINT UNSIGNED NOT NULL,
  `perfil_id` BIGINT UNSIGNED NOT NULL,
  PRIMARY KEY (`conta_id`, `perfil_id`),
  CONSTRAINT `fk_conta_perfil_conta_id` FOREIGN KEY (`conta_id`) REFERENCES `conta_utilizador` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_conta_perfil_perfil_id` FOREIGN KEY (`perfil_id`) REFERENCES `perfil` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB;

-- Pessoas e autenticação / aluno
CREATE TABLE `aluno` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `conta_id` BIGINT UNSIGNED NULL,
  `primeiro_nome` VARCHAR(100) NOT NULL,
  `ultimo_nome` VARCHAR(100) NOT NULL,
  `data_nascimento` DATE NOT NULL,
  `sexo` VARCHAR(40) NOT NULL,
  `nacionalidade` VARCHAR(80) NOT NULL,
  `morada` VARCHAR(255) NOT NULL,
  `telefone` VARCHAR(30) NOT NULL,
  `codigo_aluno` VARCHAR(50) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_aluno_conta_id` (`conta_id`),
  UNIQUE KEY `uq_aluno_codigo_aluno` (`codigo_aluno`),
  CONSTRAINT `fk_aluno_conta_id` FOREIGN KEY (`conta_id`) REFERENCES `conta_utilizador` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB;

-- Pessoas e autenticação / professor
CREATE TABLE `professor` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `conta_id` BIGINT UNSIGNED NULL,
  `tipo_professor_id` BIGINT UNSIGNED NULL COMMENT 'Categoria opcional; cargos de direcção permanecem nas tabelas próprias.',
  `primeiro_nome` VARCHAR(100) NOT NULL,
  `ultimo_nome` VARCHAR(100) NOT NULL,
  `data_nascimento` DATE NOT NULL,
  `sexo` VARCHAR(40) NOT NULL,
  `nacionalidade` VARCHAR(80) NOT NULL,
  `morada` VARCHAR(255) NOT NULL,
  `telefone` VARCHAR(30) NOT NULL,
  `codigo_professor` VARCHAR(50) NOT NULL,
  `especialidade` VARCHAR(120) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_professor_conta_id` (`conta_id`),
  UNIQUE KEY `uq_professor_codigo_professor` (`codigo_professor`),
  CONSTRAINT `fk_professor_conta_id` FOREIGN KEY (`conta_id`) REFERENCES `conta_utilizador` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_professor_tipo_professor_id` FOREIGN KEY (`tipo_professor_id`) REFERENCES `tipo_professor` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB;

-- Pessoas e autenticação / encarregado
CREATE TABLE `encarregado` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `conta_id` BIGINT UNSIGNED NULL,
  `primeiro_nome` VARCHAR(100) NOT NULL,
  `ultimo_nome` VARCHAR(100) NOT NULL,
  `data_nascimento` DATE NOT NULL,
  `sexo` VARCHAR(40) NOT NULL,
  `nacionalidade` VARCHAR(80) NOT NULL,
  `morada` VARCHAR(255) NOT NULL,
  `telefone` VARCHAR(30) NOT NULL,
  `codigo_encarregado` VARCHAR(50) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_encarregado_conta_id` (`conta_id`),
  UNIQUE KEY `uq_encarregado_codigo_encarregado` (`codigo_encarregado`),
  CONSTRAINT `fk_encarregado_conta_id` FOREIGN KEY (`conta_id`) REFERENCES `conta_utilizador` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB;

-- Secretaria e direcção / funcionario
CREATE TABLE `funcionario` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `conta_id` BIGINT UNSIGNED NULL,
  `primeiro_nome` VARCHAR(100) NOT NULL,
  `ultimo_nome` VARCHAR(100) NOT NULL,
  `data_nascimento` DATE NOT NULL,
  `sexo` VARCHAR(40) NOT NULL,
  `nacionalidade` VARCHAR(80) NOT NULL,
  `morada` VARCHAR(255) NOT NULL,
  `telefone` VARCHAR(30) NOT NULL,
  `codigo` VARCHAR(50) NOT NULL,
  `data_admissao` DATE NOT NULL,
  `estado` VARCHAR(30) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_funcionario_conta_id` (`conta_id`),
  UNIQUE KEY `uq_funcionario_codigo` (`codigo`),
  CONSTRAINT `fk_funcionario_conta_id` FOREIGN KEY (`conta_id`) REFERENCES `conta_utilizador` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB;

-- Segurança e auditoria / perfil_permissao
CREATE TABLE `perfil_permissao` (
  `perfil_id` BIGINT UNSIGNED NOT NULL,
  `permissao_id` BIGINT UNSIGNED NOT NULL,
  PRIMARY KEY (`perfil_id`, `permissao_id`),
  CONSTRAINT `fk_perfil_permissao_perfil_id` FOREIGN KEY (`perfil_id`) REFERENCES `perfil` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_perfil_permissao_permissao_id` FOREIGN KEY (`permissao_id`) REFERENCES `permissao` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB;

-- Segurança e auditoria / sessao
CREATE TABLE `sessao` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `conta_id` BIGINT UNSIGNED NOT NULL,
  `token_hash` VARCHAR(255) NOT NULL,
  `inicio` DATETIME NOT NULL,
  `expiracao` DATETIME NOT NULL,
  `revogada` BOOLEAN NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_sessao_token_hash` (`token_hash`),
  CONSTRAINT `ck_sessao_1` CHECK (expiracao > inicio),
  CONSTRAINT `fk_sessao_conta_id` FOREIGN KEY (`conta_id`) REFERENCES `conta_utilizador` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB;

-- Segurança e auditoria / registo_auditoria
CREATE TABLE `registo_auditoria` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `conta_id` BIGINT UNSIGNED NULL,
  `operacao` VARCHAR(100) NOT NULL,
  `recurso` VARCHAR(255) NOT NULL,
  `data` DATETIME NOT NULL,
  `resultado` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `fk_registo_auditoria_conta_id` FOREIGN KEY (`conta_id`) REFERENCES `conta_utilizador` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB;

-- Organização académica / classe
CREATE TABLE `classe` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `nivel_ensino_id` BIGINT UNSIGNED NOT NULL,
  `designacao` VARCHAR(80) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_classe_1` (`nivel_ensino_id`, `designacao`),
  CONSTRAINT `fk_classe_nivel_ensino_id` FOREIGN KEY (`nivel_ensino_id`) REFERENCES `nivel_ensino` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB;

-- Currículo e horários / periodo_lectivo
CREATE TABLE `periodo_lectivo` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `ano_lectivo_id` BIGINT UNSIGNED NOT NULL,
  `numero` INT UNSIGNED NOT NULL,
  `inicio` DATE NOT NULL,
  `fim` DATE NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_periodo_lectivo_1` (`ano_lectivo_id`, `numero`),
  CONSTRAINT `ck_periodo_lectivo_1` CHECK (numero > 0),
  CONSTRAINT `ck_periodo_lectivo_2` CHECK (fim >= inicio),
  CONSTRAINT `fk_periodo_lectivo_ano_lectivo_id` FOREIGN KEY (`ano_lectivo_id`) REFERENCES `ano_lectivo` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB;

-- Relatórios e notificações / notificacao
CREATE TABLE `notificacao` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `conta_id` BIGINT UNSIGNED NOT NULL,
  `assunto` VARCHAR(150) NOT NULL,
  `mensagem` TEXT NOT NULL,
  `estado` VARCHAR(30) NOT NULL,
  `data` DATETIME NOT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `fk_notificacao_conta_id` FOREIGN KEY (`conta_id`) REFERENCES `conta_utilizador` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB;

-- Pessoas e autenticação / documento_identificacao
CREATE TABLE `documento_identificacao` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `aluno_id` BIGINT UNSIGNED NULL,
  `professor_id` BIGINT UNSIGNED NULL,
  `encarregado_id` BIGINT UNSIGNED NULL,
  `funcionario_id` BIGINT UNSIGNED NULL,
  `tipo` VARCHAR(60) NOT NULL,
  `numero` VARCHAR(80) NOT NULL,
  `validade` DATE NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_documento_identificacao_1` (`tipo`, `numero`),
  CONSTRAINT `ck_documento_identificacao_1` CHECK ((aluno_id IS NOT NULL) + (professor_id IS NOT NULL) + (encarregado_id IS NOT NULL) + (funcionario_id IS NOT NULL) = 1),
  CONSTRAINT `fk_documento_identificacao_aluno_id` FOREIGN KEY (`aluno_id`) REFERENCES `aluno` (`id`),
  CONSTRAINT `fk_documento_identificacao_professor_id` FOREIGN KEY (`professor_id`) REFERENCES `professor` (`id`),
  CONSTRAINT `fk_documento_identificacao_encarregado_id` FOREIGN KEY (`encarregado_id`) REFERENCES `encarregado` (`id`),
  CONSTRAINT `fk_documento_identificacao_funcionario_id` FOREIGN KEY (`funcionario_id`) REFERENCES `funcionario` (`id`)
) ENGINE=InnoDB;

-- Pessoas e autenticação / vinculo_encarregado
CREATE TABLE `vinculo_encarregado` (
  `aluno_id` BIGINT UNSIGNED NOT NULL,
  `encarregado_id` BIGINT UNSIGNED NOT NULL,
  `parentesco` VARCHAR(40) NOT NULL,
  `autorizado` BOOLEAN NOT NULL,
  PRIMARY KEY (`aluno_id`, `encarregado_id`),
  CONSTRAINT `fk_vinculo_encarregado_aluno_id` FOREIGN KEY (`aluno_id`) REFERENCES `aluno` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_vinculo_encarregado_encarregado_id` FOREIGN KEY (`encarregado_id`) REFERENCES `encarregado` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB;

-- Organização académica / turma
CREATE TABLE `turma` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `ano_lectivo_id` BIGINT UNSIGNED NOT NULL,
  `classe_id` BIGINT UNSIGNED NOT NULL,
  `codigo` VARCHAR(50) NOT NULL,
  `nome` VARCHAR(80) NOT NULL,
  `capacidade` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_turma_1` (`ano_lectivo_id`, `classe_id`, `codigo`),
  CONSTRAINT `ck_turma_1` CHECK (capacidade > 0),
  CONSTRAINT `fk_turma_ano_lectivo_id` FOREIGN KEY (`ano_lectivo_id`) REFERENCES `ano_lectivo` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_turma_classe_id` FOREIGN KEY (`classe_id`) REFERENCES `classe` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB;

-- Secretaria e direcção / pedido_matricula
CREATE TABLE `pedido_matricula` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `encarregado_id` BIGINT UNSIGNED NOT NULL,
  `aluno_id` BIGINT UNSIGNED NULL,
  `funcionario_id` BIGINT UNSIGNED NULL,
  `tipo` VARCHAR(40) NOT NULL,
  `data` DATETIME NOT NULL,
  `estado` VARCHAR(30) NOT NULL,
  `dados_candidato` TEXT NULL COMMENT 'Dados do pedido inicial, antes do cadastro do aluno.',
  `motivo_decisao` TEXT NULL COMMENT 'Motivo previsto em RF08.',
  PRIMARY KEY (`id`),
  CONSTRAINT `fk_pedido_matricula_encarregado_id` FOREIGN KEY (`encarregado_id`) REFERENCES `encarregado` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_pedido_matricula_aluno_id` FOREIGN KEY (`aluno_id`) REFERENCES `aluno` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_pedido_matricula_funcionario_id` FOREIGN KEY (`funcionario_id`) REFERENCES `funcionario` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB;

-- Currículo e horários / curriculo
CREATE TABLE `curriculo` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `classe_id` BIGINT UNSIGNED NOT NULL,
  `versao` VARCHAR(40) NOT NULL,
  `inicio` DATE NOT NULL,
  `fim` DATE NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_curriculo_1` (`classe_id`, `versao`),
  CONSTRAINT `ck_curriculo_1` CHECK (fim IS NULL OR fim >= inicio),
  CONSTRAINT `fk_curriculo_classe_id` FOREIGN KEY (`classe_id`) REFERENCES `classe` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB;

-- Secretaria e direcção / documento_escolar
CREATE TABLE `documento_escolar` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `aluno_id` BIGINT UNSIGNED NOT NULL,
  `funcionario_id` BIGINT UNSIGNED NOT NULL,
  `tipo` VARCHAR(60) NOT NULL,
  `data_emissao` DATE NOT NULL,
  `numero` VARCHAR(60) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_documento_escolar_numero` (`numero`),
  CONSTRAINT `fk_documento_escolar_aluno_id` FOREIGN KEY (`aluno_id`) REFERENCES `aluno` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_documento_escolar_funcionario_id` FOREIGN KEY (`funcionario_id`) REFERENCES `funcionario` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB;

-- Secretaria e direcção / atribuicao_cargo
CREATE TABLE `atribuicao_cargo` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `funcionario_id` BIGINT UNSIGNED NOT NULL,
  `cargo_id` BIGINT UNSIGNED NOT NULL,
  `inicio` DATE NOT NULL,
  `fim` DATE NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `ck_atribuicao_cargo_1` CHECK (fim IS NULL OR fim >= inicio),
  CONSTRAINT `fk_atribuicao_cargo_funcionario_id` FOREIGN KEY (`funcionario_id`) REFERENCES `funcionario` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_atribuicao_cargo_cargo_id` FOREIGN KEY (`cargo_id`) REFERENCES `cargo` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB;

-- Gestão financeira / salario
CREATE TABLE `salario` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `funcionario_id` BIGINT UNSIGNED NOT NULL,
  `competencia` VARCHAR(30) NOT NULL,
  `valor_liquido` DECIMAL(12,2) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_salario_1` (`funcionario_id`, `competencia`),
  CONSTRAINT `ck_salario_1` CHECK (valor_liquido >= 0),
  CONSTRAINT `fk_salario_funcionario_id` FOREIGN KEY (`funcionario_id`) REFERENCES `funcionario` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB;

-- Smart Attendance / autorizacao_biometrica
CREATE TABLE `autorizacao_biometrica` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `aluno_id` BIGINT UNSIGNED NOT NULL,
  `data` DATETIME NOT NULL,
  `estado` VARCHAR(30) NOT NULL,
  `fim` DATE NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `ck_autorizacao_biometrica_1` CHECK (fim IS NULL OR fim >= DATE(data)),
  CONSTRAINT `fk_autorizacao_biometrica_aluno_id` FOREIGN KEY (`aluno_id`) REFERENCES `aluno` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB;

-- Organização académica / matricula
CREATE TABLE `matricula` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `aluno_id` BIGINT UNSIGNED NOT NULL,
  `turma_id` BIGINT UNSIGNED NOT NULL,
  `pedido_matricula_id` BIGINT UNSIGNED NULL,
  `data_matricula` DATE NOT NULL,
  `estado` VARCHAR(30) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_matricula_pedido_matricula_id` (`pedido_matricula_id`),
  UNIQUE KEY `uq_matricula_1` (`aluno_id`, `turma_id`),
  CONSTRAINT `fk_matricula_aluno_id` FOREIGN KEY (`aluno_id`) REFERENCES `aluno` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_matricula_turma_id` FOREIGN KEY (`turma_id`) REFERENCES `turma` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_matricula_pedido_matricula_id` FOREIGN KEY (`pedido_matricula_id`) REFERENCES `pedido_matricula` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB;

-- Organização académica / leccionacao
CREATE TABLE `leccionacao` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `professor_id` BIGINT UNSIGNED NOT NULL,
  `disciplina_id` BIGINT UNSIGNED NOT NULL,
  `turma_id` BIGINT UNSIGNED NOT NULL,
  `estado` VARCHAR(30) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_leccionacao_1` (`professor_id`, `disciplina_id`, `turma_id`),
  CONSTRAINT `fk_leccionacao_professor_id` FOREIGN KEY (`professor_id`) REFERENCES `professor` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_leccionacao_disciplina_id` FOREIGN KEY (`disciplina_id`) REFERENCES `disciplina` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_leccionacao_turma_id` FOREIGN KEY (`turma_id`) REFERENCES `turma` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB;

-- Organização académica / direcao_turma
CREATE TABLE `direcao_turma` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `turma_id` BIGINT UNSIGNED NOT NULL,
  `professor_id` BIGINT UNSIGNED NOT NULL,
  `inicio` DATE NOT NULL,
  `fim` DATE NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `ck_direcao_turma_1` CHECK (fim IS NULL OR fim >= inicio),
  CONSTRAINT `fk_direcao_turma_turma_id` FOREIGN KEY (`turma_id`) REFERENCES `turma` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_direcao_turma_professor_id` FOREIGN KEY (`professor_id`) REFERENCES `professor` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB;

-- Currículo e horários / item_curriculo
CREATE TABLE `item_curriculo` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `curriculo_id` BIGINT UNSIGNED NOT NULL,
  `disciplina_id` BIGINT UNSIGNED NOT NULL,
  `carga_semanal` INT UNSIGNED NOT NULL,
  `obrigatoria` BOOLEAN NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_item_curriculo_1` (`curriculo_id`, `disciplina_id`),
  CONSTRAINT `ck_item_curriculo_1` CHECK (carga_semanal > 0),
  CONSTRAINT `fk_item_curriculo_curriculo_id` FOREIGN KEY (`curriculo_id`) REFERENCES `curriculo` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_item_curriculo_disciplina_id` FOREIGN KEY (`disciplina_id`) REFERENCES `disciplina` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB;

-- Currículo e horários / horario
CREATE TABLE `horario` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `turma_id` BIGINT UNSIGNED NOT NULL,
  `vigencia_inicio` DATE NOT NULL,
  `vigencia_fim` DATE NOT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `ck_horario_1` CHECK (vigencia_fim >= vigencia_inicio),
  CONSTRAINT `fk_horario_turma_id` FOREIGN KEY (`turma_id`) REFERENCES `turma` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB;

-- Gestão financeira / pagamento_funcionario
CREATE TABLE `pagamento_funcionario` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `salario_id` BIGINT UNSIGNED NOT NULL,
  `autorizado_por_conta_id` BIGINT UNSIGNED NULL,
  `valor` DECIMAL(12,2) NOT NULL,
  `data` DATETIME NOT NULL,
  `estado` VARCHAR(30) NOT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `ck_pagamento_funcionario_1` CHECK (valor > 0),
  CONSTRAINT `fk_pagamento_funcionario_salario_id` FOREIGN KEY (`salario_id`) REFERENCES `salario` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_pagamento_funcionario_autorizado_por_conta_id` FOREIGN KEY (`autorizado_por_conta_id`) REFERENCES `conta_utilizador` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB;

-- Smart Attendance / registo_biometrico
CREATE TABLE `registo_biometrico` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `aluno_id` BIGINT UNSIGNED NOT NULL,
  `autorizacao_biometrica_id` BIGINT UNSIGNED NOT NULL,
  `referencia_protegida` VARCHAR(512) NOT NULL,
  `data_criacao` DATETIME NOT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `fk_registo_biometrico_aluno_id` FOREIGN KEY (`aluno_id`) REFERENCES `aluno` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_registo_biometrico_autorizacao_biometrica_id` FOREIGN KEY (`autorizacao_biometrica_id`) REFERENCES `autorizacao_biometrica` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB;

-- Currículo e horários / horario_aula
CREATE TABLE `horario_aula` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `horario_id` BIGINT UNSIGNED NOT NULL,
  `leccionacao_id` BIGINT UNSIGNED NOT NULL,
  `dia_semana` INT UNSIGNED NOT NULL,
  `inicio` TIME NOT NULL,
  `fim` TIME NOT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `ck_horario_aula_1` CHECK (dia_semana BETWEEN 1 AND 7),
  CONSTRAINT `ck_horario_aula_2` CHECK (fim > inicio),
  CONSTRAINT `fk_horario_aula_horario_id` FOREIGN KEY (`horario_id`) REFERENCES `horario` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_horario_aula_leccionacao_id` FOREIGN KEY (`leccionacao_id`) REFERENCES `leccionacao` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB;

-- Aulas, avaliações e notas / avaliacao
CREATE TABLE `avaliacao` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `leccionacao_id` BIGINT UNSIGNED NOT NULL,
  `periodo_lectivo_id` BIGINT UNSIGNED NOT NULL,
  `titulo` VARCHAR(150) NOT NULL,
  `tipo` VARCHAR(50) NOT NULL,
  `data` DATE NOT NULL,
  `peso` DECIMAL(7,4) NOT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `ck_avaliacao_1` CHECK (peso >= 0),
  CONSTRAINT `fk_avaliacao_leccionacao_id` FOREIGN KEY (`leccionacao_id`) REFERENCES `leccionacao` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_avaliacao_periodo_lectivo_id` FOREIGN KEY (`periodo_lectivo_id`) REFERENCES `periodo_lectivo` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB;

-- Aulas, avaliações e notas / aula
CREATE TABLE `aula` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `leccionacao_id` BIGINT UNSIGNED NOT NULL,
  `inicio` DATETIME NOT NULL,
  `fim` DATETIME NOT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `ck_aula_1` CHECK (fim > inicio),
  CONSTRAINT `fk_aula_leccionacao_id` FOREIGN KEY (`leccionacao_id`) REFERENCES `leccionacao` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB;

-- Gestão financeira / propina
CREATE TABLE `propina` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `matricula_id` BIGINT UNSIGNED NOT NULL,
  `competencia` VARCHAR(30) NOT NULL,
  `valor` DECIMAL(12,2) NOT NULL,
  `vencimento` DATE NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_propina_1` (`matricula_id`, `competencia`),
  CONSTRAINT `ck_propina_1` CHECK (valor >= 0),
  CONSTRAINT `fk_propina_matricula_id` FOREIGN KEY (`matricula_id`) REFERENCES `matricula` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB;

-- Explicador virtual / configuracao_explicador
CREATE TABLE `configuracao_explicador` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `leccionacao_id` BIGINT UNSIGNED NOT NULL,
  `activo` BOOLEAN NOT NULL,
  `orientacoes` TEXT NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_configuracao_explicador_leccionacao_id` (`leccionacao_id`),
  CONSTRAINT `fk_configuracao_explicador_leccionacao_id` FOREIGN KEY (`leccionacao_id`) REFERENCES `leccionacao` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB;

-- Explicador virtual / conteudo
CREATE TABLE `conteudo` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `leccionacao_id` BIGINT UNSIGNED NOT NULL,
  `titulo` VARCHAR(150) NOT NULL,
  `referencia` VARCHAR(512) NOT NULL,
  `estado` VARCHAR(30) NOT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `fk_conteudo_leccionacao_id` FOREIGN KEY (`leccionacao_id`) REFERENCES `leccionacao` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB;

-- Explicador virtual / conversa
CREATE TABLE `conversa` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `leccionacao_id` BIGINT UNSIGNED NOT NULL,
  `matricula_id` BIGINT UNSIGNED NOT NULL,
  `inicio` DATETIME NOT NULL,
  `estado` VARCHAR(30) NOT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `fk_conversa_leccionacao_id` FOREIGN KEY (`leccionacao_id`) REFERENCES `leccionacao` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_conversa_matricula_id` FOREIGN KEY (`matricula_id`) REFERENCES `matricula` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB;

-- Relatórios e notificações / relatorio
CREATE TABLE `relatorio` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `conta_id` BIGINT UNSIGNED NOT NULL,
  `matricula_id` BIGINT UNSIGNED NULL,
  `turma_id` BIGINT UNSIGNED NULL,
  `periodo_lectivo_id` BIGINT UNSIGNED NULL,
  `tipo` VARCHAR(60) NOT NULL,
  `data_geracao` DATETIME NOT NULL,
  `referencia_arquivo` VARCHAR(512) NOT NULL,
  `filtro_inicio` DATE NULL,
  `filtro_fim` DATE NULL,
  `filtro_ambito` VARCHAR(100) NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `ck_relatorio_1` CHECK (filtro_inicio IS NULL OR filtro_fim IS NULL OR filtro_fim >= filtro_inicio),
  CONSTRAINT `fk_relatorio_conta_id` FOREIGN KEY (`conta_id`) REFERENCES `conta_utilizador` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_relatorio_matricula_id` FOREIGN KEY (`matricula_id`) REFERENCES `matricula` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_relatorio_turma_id` FOREIGN KEY (`turma_id`) REFERENCES `turma` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_relatorio_periodo_lectivo_id` FOREIGN KEY (`periodo_lectivo_id`) REFERENCES `periodo_lectivo` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB;

-- Aulas, avaliações e notas / nota
CREATE TABLE `nota` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `avaliacao_id` BIGINT UNSIGNED NOT NULL,
  `matricula_id` BIGINT UNSIGNED NOT NULL,
  `valor` DECIMAL(5,2) NOT NULL,
  `data_registo` DATETIME NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_nota_1` (`matricula_id`, `avaliacao_id`),
  CONSTRAINT `ck_nota_1` CHECK (valor BETWEEN 0 AND 20),
  CONSTRAINT `fk_nota_avaliacao_id` FOREIGN KEY (`avaliacao_id`) REFERENCES `avaliacao` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_nota_matricula_id` FOREIGN KEY (`matricula_id`) REFERENCES `matricula` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB;

-- Aulas, avaliações e notas / sumario
CREATE TABLE `sumario` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `aula_id` BIGINT UNSIGNED NOT NULL,
  `conteudo` TEXT NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_sumario_aula_id` (`aula_id`),
  CONSTRAINT `fk_sumario_aula_id` FOREIGN KEY (`aula_id`) REFERENCES `aula` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB;

-- Aulas, avaliações e notas / presenca
CREATE TABLE `presenca` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `aula_id` BIGINT UNSIGNED NOT NULL,
  `matricula_id` BIGINT UNSIGNED NOT NULL,
  `estado` VARCHAR(30) NOT NULL,
  `origem` VARCHAR(30) NOT NULL,
  `data_registo` DATETIME NOT NULL,
  `motivo_justificacao` TEXT NULL COMMENT 'Motivo da operação justificar(motivo).',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_presenca_1` (`aula_id`, `matricula_id`),
  CONSTRAINT `fk_presenca_aula_id` FOREIGN KEY (`aula_id`) REFERENCES `aula` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_presenca_matricula_id` FOREIGN KEY (`matricula_id`) REFERENCES `matricula` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB;

-- Trabalhos escolares / trabalho
CREATE TABLE `trabalho` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `leccionacao_id` BIGINT UNSIGNED NOT NULL,
  `professor_id` BIGINT UNSIGNED NOT NULL,
  `avaliacao_id` BIGINT UNSIGNED NULL,
  `titulo` VARCHAR(150) NOT NULL,
  `instrucoes` TEXT NOT NULL,
  `prazo` DATETIME NOT NULL,
  `estado` VARCHAR(30) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_trabalho_avaliacao_id` (`avaliacao_id`),
  CONSTRAINT `fk_trabalho_leccionacao_id` FOREIGN KEY (`leccionacao_id`) REFERENCES `leccionacao` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_trabalho_professor_id` FOREIGN KEY (`professor_id`) REFERENCES `professor` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_trabalho_avaliacao_id` FOREIGN KEY (`avaliacao_id`) REFERENCES `avaliacao` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB;

-- Gestão financeira / pagamento_escolar
CREATE TABLE `pagamento_escolar` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `propina_id` BIGINT UNSIGNED NOT NULL,
  `encarregado_id` BIGINT UNSIGNED NULL,
  `validado_por_conta_id` BIGINT UNSIGNED NULL,
  `valor` DECIMAL(12,2) NOT NULL,
  `data` DATETIME NOT NULL,
  `estado` VARCHAR(30) NOT NULL,
  `referencia` VARCHAR(100) NOT NULL,
  `metodo` VARCHAR(40) NOT NULL COMMENT 'Identifica a implementação de MetodoPagamento.',
  PRIMARY KEY (`id`),
  CONSTRAINT `ck_pagamento_escolar_1` CHECK (valor > 0),
  CONSTRAINT `fk_pagamento_escolar_propina_id` FOREIGN KEY (`propina_id`) REFERENCES `propina` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_pagamento_escolar_encarregado_id` FOREIGN KEY (`encarregado_id`) REFERENCES `encarregado` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_pagamento_escolar_validado_por_conta_id` FOREIGN KEY (`validado_por_conta_id`) REFERENCES `conta_utilizador` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB;

-- Explicador virtual / restricao_academica
CREATE TABLE `restricao_academica` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `leccionacao_id` BIGINT UNSIGNED NOT NULL,
  `avaliacao_id` BIGINT UNSIGNED NULL,
  `inicio` DATETIME NOT NULL,
  `fim` DATETIME NOT NULL,
  `motivo` VARCHAR(255) NOT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `ck_restricao_academica_1` CHECK (fim > inicio),
  CONSTRAINT `fk_restricao_academica_leccionacao_id` FOREIGN KEY (`leccionacao_id`) REFERENCES `leccionacao` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_restricao_academica_avaliacao_id` FOREIGN KEY (`avaliacao_id`) REFERENCES `avaliacao` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB;

-- Explicador virtual / mensagem
CREATE TABLE `mensagem` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `conversa_id` BIGINT UNSIGNED NOT NULL,
  `autor` VARCHAR(40) NOT NULL,
  `conteudo` TEXT NOT NULL,
  `data` DATETIME NOT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `fk_mensagem_conversa_id` FOREIGN KEY (`conversa_id`) REFERENCES `conversa` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB;

-- Trabalhos escolares / submissao
CREATE TABLE `submissao` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `trabalho_id` BIGINT UNSIGNED NOT NULL,
  `matricula_id` BIGINT UNSIGNED NOT NULL,
  `nota_id` BIGINT UNSIGNED NULL,
  `data_envio` DATETIME NOT NULL,
  `texto` TEXT NULL,
  `estado` VARCHAR(30) NOT NULL,
  `feedback` TEXT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_submissao_nota_id` (`nota_id`),
  UNIQUE KEY `uq_submissao_1` (`trabalho_id`, `matricula_id`),
  CONSTRAINT `fk_submissao_trabalho_id` FOREIGN KEY (`trabalho_id`) REFERENCES `trabalho` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_submissao_matricula_id` FOREIGN KEY (`matricula_id`) REFERENCES `matricula` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_submissao_nota_id` FOREIGN KEY (`nota_id`) REFERENCES `nota` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB;

-- Gestão financeira / recibo
CREATE TABLE `recibo` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `pagamento_escolar_id` BIGINT UNSIGNED NOT NULL,
  `numero` VARCHAR(60) NOT NULL,
  `data_emissao` DATETIME NOT NULL,
  `valor` DECIMAL(12,2) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_recibo_pagamento_escolar_id` (`pagamento_escolar_id`),
  UNIQUE KEY `uq_recibo_numero` (`numero`),
  CONSTRAINT `ck_recibo_1` CHECK (valor > 0),
  CONSTRAINT `fk_recibo_pagamento_escolar_id` FOREIGN KEY (`pagamento_escolar_id`) REFERENCES `pagamento_escolar` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB;

-- Smart Attendance / ocorrencia_presenca
CREATE TABLE `ocorrencia_presenca` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `presenca_id` BIGINT UNSIGNED NULL,
  `revisto_por_professor_id` BIGINT UNSIGNED NULL,
  `data` DATETIME NOT NULL,
  `tipo` VARCHAR(60) NOT NULL,
  `estado` VARCHAR(30) NOT NULL,
  `decisao` TEXT NULL COMMENT 'Decisão da revisão humana.',
  PRIMARY KEY (`id`),
  CONSTRAINT `fk_ocorrencia_presenca_presenca_id` FOREIGN KEY (`presenca_id`) REFERENCES `presenca` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_ocorrencia_presenca_revisto_por_professor_id` FOREIGN KEY (`revisto_por_professor_id`) REFERENCES `professor` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB;

-- Trabalhos escolares / anexo_submissao
CREATE TABLE `anexo_submissao` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `submissao_id` BIGINT UNSIGNED NOT NULL,
  `nome` VARCHAR(255) NOT NULL,
  `referencia_arquivo` VARCHAR(512) NOT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `fk_anexo_submissao_submissao_id` FOREIGN KEY (`submissao_id`) REFERENCES `submissao` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB;

-- Regras adicionais a implementar no backend/transacções e validar com a instituição:
-- Pessoa é uma classe abstracta: os dados comuns ficam em aluno, professor, encarregado e funcionario; não existe tabela pessoa.
-- Cada entidade concreta pode ter uma conta opcional e única; uma mesma conta pode estar vinculada a perfis concretos diferentes. Validar identidade e consistência dos dados no backend.
-- Cada documento de identificação tem exactamente um titular concreto. A restrição UNIQUE(tipo, numero) evita o mesmo documento ser registado duas vezes.
-- TipoProfessor é uma categoria opcional a configurar; cargos e direcção de turma continuam independentes.
-- RN01: uma conta activa deve ter pelo menos um perfil; validar permissões e âmbito.
-- RN02/RN09: pedido aprovado cria matrícula; preservar o histórico de renovações e validar vagas.
-- RN03/RN06: leccionação conforme currículo; nota, presença, submissão e conversa da mesma turma da matrícula.
-- RN05/RN08: alterações de notas e presenças devem ser autorizadas e auditadas.
-- RN10/RN11: confirmar pagamentos antes de emitir recibo; validar saldo, duplicação e política de estornos.
-- RN12: encarregado só consulta educandos com vínculo autorizado.
-- RN13: registo biométrico requer autorização válida do mesmo aluno; revisão humana e alternativa manual.
-- RN14: verificar configuração activa, conteúdo autorizado e restrições antes de responder.
-- RN15: validar prazo, autorização docente, leccionação e nota da submissão.
-- RN16: validar filtros e âmbito dos relatórios e notificações.
-- Fig. 09/13: máximo de um director de turma activo; currículo publicado com >=1 item; impedir sobreposição de horários.
-- Fig. 16: ocorrência pode existir sem presença. O UML não estabelece FK entre Camera e OcorrenciaPresenca.
-- Fig. 17: conversa referencia leccionacao e matricula; configuração obtida pela relação única com leccionacao (fig. 41 usa configuração).
-- A tabela camera é um catálogo independente, conforme as associações do UML.
-- Não são inseridas contas de utilizador nem palavras-passe predefinidas.
