INSERT INTO tb_pessoa VALUES
('11111111111', 'Patricia', 'Silva', '2010-05-10', 'patricia@email.com', 'F'),
('22222222222', 'Junior', 'Costa', '1985-02-20', 'junior@email.com', 'M'),
('33333333333', 'Natalya', 'Santos', '2011-03-15', 'natalya@email.com', 'F'),
('44444444444', 'Leonardo', 'Almeida', '1980-07-12', 'leonardo@email.com', 'M'),
('55555555555', 'Mariana', 'Oliveira', '1982-09-25', 'mariana@email.com', 'F'),
('66666666666', 'Pedro', 'Souza', '1978-11-30', 'pedro@email.com', 'M'),
('77777777777', 'Raphael', 'Lima', '1995-01-10', 'raphael@email.com', 'M');

INSERT INTO tb_aluno VALUES
(1, '11111111111', 'Ativo'),
(2, '33333333333', 'Ativo');

INSERT INTO tb_professor VALUES
(1, '44444444444', 'Ativo', 'Dança Clássica'),
(2, '66666666666', 'Ativo', 'Dança Contemporânea');

INSERT INTO tb_cargo VALUES
(1, 'Financeiro'),
(2, 'Diretoria'),
(3, 'Coordenação');

INSERT INTO tb_funcionario VALUES
(1, '22222222222', 1),
(2, '55555555555', 2),
(3, '77777777777', 3);

INSERT INTO tb_curso VALUES
(1, 'Ballet Clássico Baby', 'Manhã', 25),
(2, 'Dança Contemporânea Avançada', 'Noite', 25);

INSERT INTO tb_disciplina VALUES
(1, 1, 'Ballet Clássico', 80, 'Aulas de ballet para iniciantes'),
(2, 2, 'Dança Contemporânea', 80, 'Aulas de dança contemporânea');

INSERT INTO tb_nivel_academico VALUES
(1, 'Infantil', 7);

INSERT INTO tb_turma VALUES
(1, 1, 1, 1, 2026, 1, 20, 'Ativa', 'Sala 01'),
(2, 2, 2, 1, 2026, 1, 20, 'Ativa', 'Sala 02');

INSERT INTO tb_planopagamento VALUES
(1, 1, 1000.00, 4, 10),
(2, 2, 1200.00, 4, 10);

INSERT INTO tb_matricula VALUES
(1, 'MAT2026001', 1, 1, 1, '2026-01-15', 'Ativa', 'Regular'),
(2, 'MAT2026002', 2, 2, 2, '2026-01-16', 'Ativa', 'Regular');

INSERT INTO tb_responsavel VALUES
(1, '22222222222', 'Responsável Financeiro'),
(2, '55555555555', 'Responsável Financeiro');

INSERT INTO tb_aluno_responsavel VALUES
(1, 1, 'Responsável'),
(2, 2, 'Responsável');

INSERT INTO tb_mensalidade VALUES
(1, 1, 1, 1, '2026-03-10', '2026-03-05', 250.00, 0.00, 0.00, 0.00, 'Pago'),
(2, 1, 1, 2, '2026-04-10', '2026-04-05', 250.00, 0.00, 0.00, 0.00, 'Pago'),
(3, 2, 2, 1, '2026-03-10', '2026-03-10', 300.00, 0.00, 0.00, 0.00, 'Pago'),
(4, 2, 2, 2, '2026-04-10', '2026-04-10', 300.00, 0.00, 0.00, 0.00, 'Pago');

INSERT INTO tb_pagamento VALUES
(1, 1, 1, '2026-03-05', 250.00, 'Pago'),
(2, 2, 1, '2026-04-05', 250.00, 'Pago'),
(3, 3, 1, '2026-03-10', 300.00, 'Pago'),
(4, 4, 1, '2026-04-10', 300.00, 'Pago');

INSERT INTO dim_tempo (data_completa, dia, mes, ano)
SELECT DISTINCT 
    data_pagamento,
    DAY(data_pagamento),
    MONTH(data_pagamento),
    YEAR(data_pagamento)
FROM tb_pagamento
WHERE status_pagamento = 'Pago';

INSERT INTO dim_aluno (nk_aluno, nome_completo)
SELECT 
    a.pk_aluno,
    CONCAT(p.nome, ' ', p.sobrenome)
FROM tb_aluno a
JOIN tb_pessoa p ON a.fk_cpf = p.cpf;

INSERT INTO dim_curso (nk_curso, nome_curso)
SELECT 
    pk_curso,
    nome_curso
FROM tb_curso;

INSERT INTO fato_faturamento (
    fk_tempo,
    fk_aluno,
    fk_curso,
    valor_faturado
)
SELECT
    dt.sk_tempo,
    da.sk_aluno,
    dc.sk_curso,
    p.valor_pago
FROM tb_pagamento p
JOIN tb_mensalidade m 
    ON p.fk_mensalidade = m.pk_mensalidade
JOIN tb_matricula mat 
    ON m.fk_matricula = mat.pk_matricula
JOIN tb_planopagamento plano 
    ON mat.fk_plano = plano.pk_plano
JOIN dim_tempo dt 
    ON p.data_pagamento = dt.data_completa
JOIN dim_aluno da 
    ON mat.fk_aluno = da.nk_aluno
JOIN dim_curso dc 
    ON plano.fk_curso = dc.nk_curso;

