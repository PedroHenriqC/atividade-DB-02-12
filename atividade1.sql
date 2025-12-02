create database DB4;
use DB4;
create table funcionario(
codFuncionario int not null unique auto_increment, 
nomeFuncionario varchar(45),
cargoFuncionario varchar(45),
salarioFuncionario float(15),
dataAdmissao date,
cpfFuncionario varchar(12),

constraint pkcodFuncionario primary key(codFuncionario));
select*from funcionario;

ALTER TABLE funcionario
RENAME COLUMN funcionario to salario;
alter table funcionario add column telefone varchar(18);
alter table funcionario 
drop column cpfFuncionario;
describe funcionario;
select*from funcionario;

insert into funcionario (codFuncionario, nomeFuncionario, cargoFuncionario, salario, dataAdmissao, telefone) value (1, 'Alberto', 'Vendedor', 5400,21-10-2024,'32-99885-4590');
insert into funcionario (codFuncionario, nomeFuncionario, cargoFuncionario, salario, dataAdmissao, telefone) value (2, 'Fernando', 'Vendedor', 5400,11-06-2023,'32-99677-5467');
insert into funcionario (codFuncionario, nomeFuncionario, cargoFuncionario, salario, dataAdmissao, telefone) value (3, 'Gabriel', 'Vendedor', 5400,02-09-2025,'32-99532-3129');
insert into funcionario (codFuncionario, nomeFuncionario, cargoFuncionario, salario, dataAdmissao, telefone) value (4, 'Yuri', 'Vendedor', 5400,14-03-2025,'32-99679-3569');
insert into funcionario (codFuncionario, nomeFuncionario, cargoFuncionario, salario, dataAdmissao, telefone) value (5, 'Sandro', 'Vendedor', 5400,30-04-2024,'32-99876-5768');