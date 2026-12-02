-- Guilherme Ventura 2BI
-- Guilherme de Mello 2BI

CREATE DATABASE TrabalhoBD;
GO

USE TrabalhoBD;
GO
CREATE TABLE emprestimo_kit
(
    id INT IDENTITY(1,1) PRIMARY KEY,
    codigo_kit VARCHAR(50) NOT NULL,
    nome_aluno VARCHAR(100) NOT NULL,
    horario_retirada TIME NOT NULL,
    horario_limite_devolucao TIME NOT NULL,
    status VARCHAR(30) NOT NULL
);
GO


CREATE OR ALTER PROCEDURE dbo.sp_CadastrarEmprestimo
    @CodigoKit VARCHAR(50),
    @NomeAluno VARCHAR(100),
    @HorarioRetirada VARCHAR(10),
    @HorarioLimiteDevolucao VARCHAR(10),
    @Status VARCHAR(30)
AS
BEGIN

    INSERT INTO emprestimo_kit
    (
        codigo_kit,
        nome_aluno,
        horario_retirada,
        horario_limite_devolucao,
        status
    )
    VALUES
    (
        @CodigoKit,
        @NomeAluno,
        @HorarioRetirada,
        @HorarioLimiteDevolucao,
        @Status
    );

END;
GO

EXEC dbo.sp_CadastrarEmprestimo
    @CodigoKit = 'KIT001',
    @NomeAluno = 'Joao Silva',
    @HorarioRetirada = '14:00',
    @HorarioLimiteDevolucao = '16:00',
    @Status = 'EM_USO';

SELECT * FROM emprestimo_kit;