use Versalhes
go

insert into Marca values ('Dior');
insert into Marca values ('Dolce & Gabanna');
insert into Marca values ('Versace');
insert into Marca values ('Paco Rabanne');
insert into Marca values ('Channel');
insert into Marca values ('Ralph Lauren');
insert into Marca values ('Skylar');
go

insert into Tipo values ('Cítrico');
insert into Tipo values ('Floral');
insert into Tipo values ('Amadeirado');
insert into Tipo values ('Frutal');
insert into Tipo values ('Aromático');
insert into Tipo values ('Couro');
go

insert into CondicaoPagamento values (1, 0);
insert into CondicaoPagamento values (2, 0);
insert into CondicaoPagamento values (3, 0);
insert into CondicaoPagamento values (4, 2);
insert into CondicaoPagamento values (5, 2.5);
insert into CondicaoPagamento values (6, 3);
insert into CondicaoPagamento values (7, 3.5);
insert into CondicaoPagamento values (8, 4);
insert into CondicaoPagamento values (9, 4.5);
insert into CondicaoPagamento values (10, 5);
go

insert into Frete values ('AC', 15, 25);
insert into Frete values ('AL', 15, 25);
insert into Frete values ('AP', 15, 25);
insert into Frete values ('AM', 15, 25);
insert into Frete values ('BA', 15, 25);
insert into Frete values ('CE', 15, 25);
insert into Frete values ('DF', 15, 25);
insert into Frete values ('ES', 15, 25);
insert into Frete values ('GO', 15, 25);
insert into Frete values ('MA', 15, 25);
insert into Frete values ('MT', 15, 25);
insert into Frete values ('MS', 15, 25);
insert into Frete values ('MG', 15, 10);
insert into Frete values ('MG', 10, 20);
insert into Frete values ('PA', 15, 25);
insert into Frete values ('PB', 15, 25);
insert into Frete values ('PR', 15, 25);
insert into Frete values ('PE', 15, 25);
insert into Frete values ('PI', 15, 25);
insert into Frete values ('RJ', 15, 10);
insert into Frete values ('RJ', 10, 20);
insert into Frete values ('RN', 15, 25);
insert into Frete values ('RS', 15, 25);
insert into Frete values ('RO', 15, 25);
insert into Frete values ('RR', 15, 25);
insert into Frete values ('SC', 15, 25);
insert into Frete values ('SP', 10, 0);
insert into Frete values ('SP', 5, 5);
insert into Frete values ('SP', 1, 10);
insert into Frete values ('SE', 15, 25);
insert into Frete values ('TO', 15, 25);
go

insert into Usuario values ('Gerente', 'gerente', 'Senha@123');
go

insert into [Status] values (1, 'Efetuado');
insert into [Status] values (2, 'Aprovado');
insert into [Status] values (3, 'Entrega');
insert into [Status] values (4, 'Entregue');
insert into [Status] values (5, 'Cancelado');
go

--insert into Perfume values ('Perfume Masc. Esp.', 'Descrição do Perfume', 2, 2, 'M', 1, 4, 10.04, 0, 9.99, 10.04, 10000);
--insert into Perfume values ('Perfume Masc. Ofe.', 'Descrição do Perfume', 5, 1, 'M', 0, 3, 120.04, 1, 119.99, 119.99, 500);
--insert into Perfume values ('Perfume Fem. Esp.', 'Descrição do Perfume', 1, 5, 'F', 1, 2, 30.04, 0, 29.99, 30.04, 10000);
--insert into Perfume values ('Perfume Uni. Ofe.', 'Descrição do Perfume', 1, 2, 'U', 0, 1, 140.04, 1, 139.99, 139.99, 100);
--insert into Perfume values ('Perfume Uni. Esp.', 'Descrição do Perfume', 1, 2, 'U', 1, 2, 150.04, 0, 149.99, 150.04, 0);
go

--insert into Cliente values ('111.111.111-11', 'JOÃO DA SILVA', '1977-01-02', 'M', '(11) 99999-9999', 'email1@dominio.com.br', 'senha', null);
--insert into Cliente values ('222.222.222-22', 'MARIA DO CARMO BASTOS', '1965-10-12', 'F', '(11) 99999-9999', 'email2@dominio.com.br', 'senha', null);
--insert into Cliente values ('333.333.333-33', 'SANDRA ROSA MADALENA', '1990-09-20', 'F', '(11) 99999-9999', 'email3@dominio.com.br', 'senha', null);
--insert into Cliente values ('444.444.444-44', 'MAURÍCIO OLIVEIRA FIGO', '1970-03-09', 'M', '(11) 99999-9999', 'email4@dominio.com.br', 'senha', null);
go

--insert into Avaliacao values (1, 1, 'Descrição curta', 5);
--insert into Avaliacao values (1, 2, 'Descrição média média', 3);
--insert into Avaliacao values (1, 3, 'Descrição longa longa longa', 4);
--insert into Avaliacao values (1, 4, 'Descrição muito muito muito longa', 4);
--insert into Avaliacao values (3, 1, 'Descrição média média', 5);
--insert into Avaliacao values (3, 2, 'Descrição muito muito muito longa', 5);
--insert into Avaliacao values (3, 3, 'Descrição curta', 4);
--insert into Avaliacao values (4, 1, 'Descrição curta', 5);
--insert into Avaliacao values (4, 2, 'Descrição muito muito muito longa', 3);
--insert into Avaliacao values (5, 1, 'Descrição média média', 4);
--insert into Avaliacao values (5, 2, 'Descrição curta', 5);
--insert into Avaliacao values (5, 3, 'Descrição curta', 2);
go

