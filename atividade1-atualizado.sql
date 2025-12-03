create database DB5;
use DB5;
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
RENAME COLUMN salarioFuncionario to salario;
alter table funcionario add column telefone varchar(18);
alter table funcionario 
drop column cpfFuncionario;
describe funcionario;
select*from funcionario;




insert into funcionario (codFuncionario, nomeFuncionario, cargoFuncionario, salario, dataAdmissao, telefone) value (1, 'Alberto', 'Vendedor', 5400,'2024-10-25','32-99885-4590');
insert into funcionario (codFuncionario, nomeFuncionario, cargoFuncionario, salario, dataAdmissao, telefone) value (2, 'Fernando', 'Vendedor', 5400,'2024-04-16','32-99677-5467');
insert into funcionario (codFuncionario, nomeFuncionario, cargoFuncionario, salario, dataAdmissao, telefone) value (3, 'Gabriel', 'Vendedor', 5400,'2024-07-02','32-99532-3129');
insert into funcionario (codFuncionario, nomeFuncionario, cargoFuncionario, salario, dataAdmissao, telefone) value (4, 'Yuri', 'Vendedor', 5400,'2025-06-12','32-99679-3569');
insert into funcionario (codFuncionario, nomeFuncionario, cargoFuncionario, salario, dataAdmissao, telefone) value (5, 'Sandro', 'Vendedor', 5400,'2025-10-10','32-99876-5768');


update Funcionario
set salario = salario + 500 order by  codFuncionario limit 1;

/* 
 OBS
SET SQL_SAFE_UPDATES = 0;-- Rode esse código  caso se der erro de safe update 
SET SQL_SAFE_UPDATES = 1;-- comando para ligar o safe update novamente
*/

update Funcionario set cargoFuncionario = 'Consultor de Vendas' where cargoFuncionario = 'Vendedor';

delete from Funcionario where codFuncionario = 5;

select *from Funcionario order by salario desc;

select *from Funcionario where salario between 5000 and 6500;-- mudei os valores de (2000 a 3500) para (5000 a 6500)

select *from Funcionario where dataAdmissao < '2025-01-01';-- Mudei a data de (2023-01-01) para (2025-01-01)

select * from Funcionario where cargoFuncionario = 'Gerente' or cargoFuncionario = 'Analista';

select nomeFuncionario, cargoFuncionario, telefone from Funcionario where nomeFuncionario like 'Li%';


select *from Funcionario where (cargoFuncionario = 'Vendedor' or cargoFuncionario = 'Técnico') and salario > 4000;







