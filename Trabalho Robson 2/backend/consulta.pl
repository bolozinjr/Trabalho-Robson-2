% ------------------------
% BASE DE CONHECIMENTO
% ------------------------

% aluno(Nome, Nivel).
aluno(arthur, intermediario).
aluno(miguel, iniciante).
aluno(lucas, intermediario).
aluno(pedro, iniciante).
aluno(vinicius, avancado).
aluno(alexksandro, intermediario).
aluno(murilo, intermediario).
aluno(gustavo, avancado).
aluno(samuel, iniciante).
aluno(fernanda, avancado).
aluno(davi, intermediario).
aluno(gabriel, intermediario).
aluno(caio, iniciante).
aluno(joao, iniciante).
aluno(felipe, avancado).
aluno(rafael, intermediario).
aluno(leonardo, avancado).
aluno(renato, intermediario).
aluno(enzo, iniciante).
aluno(marcos, avancado).
aluno(fernando, intermediario).
aluno(daniel, iniciante).
aluno(josyannie, intermediario).
aluno(vitor, avancado).
aluno(antonio, intermediario).
aluno(ana, iniciante).          
aluno(carlos, intermediario).
aluno(lia, iniciante).
aluno(mariana, intermediario).
aluno(nicholas, iniciante).


% curso(NomeDoCurso, Nivel).
curso(administracao, iniciante).
curso(agronomia, intermediario).
curso(arquitetura_urbanismo, avancado).
curso(biomedicina, avancado).

curso(ciencia_computacao, iniciante).
curso(ciencias_contabeis, iniciante).
curso(design_grafico, intermediario).
curso(direito, avancado).

curso(educacao_fisica, iniciante).
curso(enfermagem, intermediario).
curso(engenharia_civil, avancado).
curso(engenharia_software, intermediario).

curso(estetica_cosmetica, iniciante).
curso(farmacia, intermediario).
curso(fisioterapia, intermediario).
curso(medicina_veterinaria, avancado).

curso(nutricao, iniciante).
curso(psicologia, intermediario).

% Nível hierárquico
% iniciante < intermediario < avancado
nivel_acima(iniciante, intermediario).
nivel_acima(intermediario, avancado).

% ------------------------
% REGRAS
% ------------------------

% 1) Pode fazer curso do mesmo nível
pode_fazer(Aluno, Curso) :-
    aluno(Aluno, NivelAluno),
    curso(Curso, NivelCurso),
    NivelAluno = NivelCurso.

% 2) Pode fazer curso 1 nível acima
pode_fazer(Aluno, Curso) :-
    aluno(Aluno, NivelAluno),
    curso(Curso, NivelCurso),
    nivel_acima(NivelAluno, NivelCurso).

% 3) Regra principal: recomenda cursos ao aluno
recomenda(Aluno, Curso) :-
    pode_fazer(Aluno, Curso).

% ------------------------
% Consulta principal
% ------------------------

% retorna lista de cursos recomendados
listar_recomendados(Aluno, Lista) :-
    findall(Curso, recomenda(Aluno, Curso), Lista).
