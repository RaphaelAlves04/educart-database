CREATE TABLE tb_pessoa (
    cpf CHAR(11) PRIMARY KEY,
    nome VARCHAR(45),
    sobrenome VARCHAR(45),
    data_nascimento DATE,
    email VARCHAR(50),
    sexo CHAR(1)
);

CREATE TABLE tb_aluno (
    pk_aluno INT AUTO_INCREMENT PRIMARY KEY,
    fk_cpf CHAR(11),
    status_aluno VARCHAR(20),
    FOREIGN KEY (fk_cpf) REFERENCES tb_pessoa(cpf)
);

CREATE TABLE tb_professor (
    pk_professor INT AUTO_INCREMENT PRIMARY KEY,
    fk_cpf CHAR(11),
    status_professor VARCHAR(45),
    area_atuacao VARCHAR(45),
    FOREIGN KEY (fk_cpf) REFERENCES tb_pessoa(cpf)
);

CREATE TABLE tb_cargo (
    pk_cargo INT AUTO_INCREMENT PRIMARY KEY,
    nome_cargo VARCHAR(30)
);

CREATE TABLE tb_funcionario (
    pk_funcionario INT AUTO_INCREMENT PRIMARY KEY,
    fk_cpf CHAR(11),
    fk_cargo INT,
    FOREIGN KEY (fk_cpf) REFERENCES tb_pessoa(cpf),
    FOREIGN KEY (fk_cargo) REFERENCES tb_cargo(pk_cargo)
);

CREATE TABLE tb_curso (
    pk_curso INT AUTO_INCREMENT PRIMARY KEY,
    nome_curso VARCHAR(50),
    periodo VARCHAR(30),
    percentual_falta_limite INT
);

CREATE TABLE tb_disciplina (
    pk_disciplina INT AUTO_INCREMENT PRIMARY KEY,
    fk_curso INT,
    nome VARCHAR(50),
    carga_horaria INT,
    descricao TEXT,
    FOREIGN KEY (fk_curso) REFERENCES tb_curso(pk_curso)
);

CREATE TABLE tb_nivel_academico (
    pk_nivel INT AUTO_INCREMENT PRIMARY KEY,
    nome_nivel VARCHAR(45),
    idade_minima INT
);

CREATE TABLE tb_turma (
    pk_turma INT AUTO_INCREMENT PRIMARY KEY,
    fk_professor INT,
    fk_disciplina INT,
    fk_nivel INT,
    ano_letivo INT,
    semestre INT,
    capacidade INT,
    status VARCHAR(20),
    sala VARCHAR(20),
    FOREIGN KEY (fk_professor) REFERENCES tb_professor(pk_professor),
    FOREIGN KEY (fk_disciplina) REFERENCES tb_disciplina(pk_disciplina),
    FOREIGN KEY (fk_nivel) REFERENCES tb_nivel_academico(pk_nivel)
);

CREATE TABLE tb_planopagamento (
    pk_plano INT AUTO_INCREMENT PRIMARY KEY,
    fk_curso INT,
    valor_total DECIMAL(10,2),
    qtd_parcelas INT,
    dia_vencimento INT,
    FOREIGN KEY (fk_curso) REFERENCES tb_curso(pk_curso)
);

CREATE TABLE tb_matricula (
    pk_matricula INT AUTO_INCREMENT PRIMARY KEY,
    codigo_matricula VARCHAR(20),
    fk_aluno INT,
    fk_turma INT,
    fk_plano INT,
    data_efetivacao DATE,
    status_matricula VARCHAR(20),
    situacao VARCHAR(20),
    FOREIGN KEY (fk_aluno) REFERENCES tb_aluno(pk_aluno),
    FOREIGN KEY (fk_turma) REFERENCES tb_turma(pk_turma),
    FOREIGN KEY (fk_plano) REFERENCES tb_planopagamento(pk_plano)
);

CREATE TABLE tb_frequencia (
    pk_frequencia INT AUTO_INCREMENT PRIMARY KEY,
    fk_matricula INT,
    data_aula DATE,
    status_presenca VARCHAR(20),
    FOREIGN KEY (fk_matricula) REFERENCES tb_matricula(pk_matricula)
);

CREATE TABLE tb_avaliacao (
    pk_avaliacao INT AUTO_INCREMENT PRIMARY KEY,
    fk_matricula INT,
    data_avaliacao DATE,
    postura INT,
    musicalidade INT,
    tecnica_pes INT,
    expressividade INT,
    observacoes_professor TEXT,
    FOREIGN KEY (fk_matricula) REFERENCES tb_matricula(pk_matricula)
);

CREATE TABLE tb_responsavel (
    pk_responsavel INT AUTO_INCREMENT PRIMARY KEY,
    fk_cpf CHAR(11),
    parentesco VARCHAR(30),
    FOREIGN KEY (fk_cpf) REFERENCES tb_pessoa(cpf)
);

CREATE TABLE tb_aluno_responsavel (
    fk_aluno INT,
    fk_responsavel INT,
    tipo_relacao VARCHAR(30),
    PRIMARY KEY (fk_aluno, fk_responsavel),
    FOREIGN KEY (fk_aluno) REFERENCES tb_aluno(pk_aluno),
    FOREIGN KEY (fk_responsavel) REFERENCES tb_responsavel(pk_responsavel)
);

CREATE TABLE tb_mensalidade (
    pk_mensalidade INT AUTO_INCREMENT PRIMARY KEY,
    fk_matricula INT,
    fk_responsavel INT,
    numero_parcela INT,
    data_vencimento DATE,
    data_pagamento DATE,
    valor_parcela DECIMAL(10,2),
    juros DECIMAL(10,2),
    multa DECIMAL(10,2),
    desconto DECIMAL(10,2),
    status_pagamento VARCHAR(20),
    FOREIGN KEY (fk_matricula) REFERENCES tb_matricula(pk_matricula),
    FOREIGN KEY (fk_responsavel) REFERENCES tb_responsavel(pk_responsavel)
);

CREATE TABLE tb_pagamento (
    pk_pagamento INT AUTO_INCREMENT PRIMARY KEY,
    fk_mensalidade INT,
    fk_funcionario INT,
    data_pagamento DATE,
    valor_pago DECIMAL(10,2),
    status_pagamento VARCHAR(20),
    FOREIGN KEY (fk_mensalidade) REFERENCES tb_mensalidade(pk_mensalidade),
    FOREIGN KEY (fk_funcionario) REFERENCES tb_funcionario(pk_funcionario)
);

CREATE TABLE dim_tempo (
    sk_tempo INT AUTO_INCREMENT PRIMARY KEY,
    data_completa DATE NOT NULL UNIQUE,
    dia INT NOT NULL,
    mes INT NOT NULL,
    ano INT NOT NULL
);

CREATE TABLE dim_aluno (
    sk_aluno INT AUTO_INCREMENT PRIMARY KEY,
    nk_aluno INT NOT NULL UNIQUE,
    nome_completo VARCHAR(100) NOT NULL
);

CREATE TABLE dim_curso (
    sk_curso INT AUTO_INCREMENT PRIMARY KEY,
    nk_curso INT NOT NULL UNIQUE,
    nome_curso VARCHAR(50) NOT NULL
);

CREATE TABLE fato_faturamento (
    sk_faturamento INT AUTO_INCREMENT PRIMARY KEY,
    fk_tempo INT NOT NULL,
    fk_aluno INT NOT NULL,
    fk_curso INT NOT NULL,
    valor_faturado DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (fk_tempo) REFERENCES dim_tempo(sk_tempo),
    FOREIGN KEY (fk_aluno) REFERENCES dim_aluno(sk_aluno),
    FOREIGN KEY (fk_curso) REFERENCES dim_curso(sk_curso)
);

