use master
go

alter database Versalhes set single_user with rollback immediate
go
drop database Versalhes
go

create database Versalhes
go

use Versalhes
go

create table Marca (
	Id int identity(1,1) not null,
	Nome varchar(50) not null,
	constraint PK_Marca primary key (Id)
)

alter table Marca add constraint IX_Nome unique nonclustered (Nome asc)
go

create table Tipo (
	Id int identity(1,1),
	Nome varchar(30),
	constraint PK_Tipo primary key (Id)
)
go

alter table Tipo add constraint IX_Tipo_Tipo unique nonclustered (Nome asc)
go

create table CondicaoPagamento (
	Id int identity(1,1),
	QuantidadeParcelas tinyint not null,
	PercentualAcrescimo decimal(5,2) not null,
	constraint PK_CondicaoPagamento primary key (Id)
)
go

alter table CondicaoPagamento add constraint IX_CondicaoPagamento_QuantidadeParcelas unique nonclustered (QuantidadeParcelas asc)
go

create table Frete (
	Id int identity(1,1) not null,
	UF char(2) not null, 
	Prazo tinyint not null,
	Valor decimal(10,2) not null, 
	constraint PK_Frete primary key (Id)
)
go

alter table Frete add constraint IX_Frete_UFPrazo unique nonclustered (UF asc, Prazo asc)
go

create table Usuario (
	Id int identity(1,1) not null,
	Nome varchar(50) not null,
	[Login] varchar(20) not null,
	Senha varchar(20) not null,
	constraint PK_Usuario primary key (Id),
)
go

alter table Usuario add constraint IX__Usuario_Nome unique nonclustered (Nome asc)
go
alter table Usuario add constraint IX_Usuario_Login unique nonclustered ([Login] asc)
go

create table Perfume (
	Id int identity(1,1) not null,
	Nome varchar(100) not null,
	Descricao varchar(1000) not null,
	Marca_Id int not null,
	Tipo_Id int not null,
	Genero char(1) not null,
	Especial bit not null default 0,
	MediaAvaliacao tinyint not null default 3,
	PrecoNormal decimal(10,2) not null,
	Oferta bit not null default 0,
	PrecoOferta decimal(10,2) not null,
	PrecoVenda decimal(10,2) not null,
	Estoque int not null default 0,
	constraint PK_Perfume primary key (Id),
	constraint FK_Perfume_Marca foreign key (Marca_Id) references Marca (Id),
	constraint FK_Perfume_Tipo foreign key (Tipo_Id) references Tipo (Id)
)
go

alter table Perfume add constraint IX_Perfume_Nome unique nonclustered (Nome asc)
go

create table Cliente (
	Id int identity(1,1) not null,
	CPF char(14) not null,
	Nome varchar(50) not null,
	DataNascimento date not null,
	Sexo char(1) not null,
	Telefone varchar(15) not null,
	Email varchar(100) not null,
	Senha varchar(20) not null,
	Chave uniqueidentifier null,
	constraint PK_Cliente primary key (Id)
)
go

alter table Cliente add constraint IX_Cliente_CPF unique nonclustered (CPF asc)
go
alter table Cliente add constraint IX_Cliente_Email unique nonclustered (Email asc)
go

create table EnderecoCliente (
	Cliente_Id int not null,
	CEP	char(9) null,
	Endereco varchar(100) null,
	Numero varchar(10) null,
	Complemento varchar(30) null,
	Bairro varchar(30) null,
	Municipio varchar(30) null,
	UF char(2) null,
	constraint PK_EnderecoCliente primary key (Cliente_Id),
	constraint FK_EnderecoCliente_Cliente foreign key (Cliente_Id) references Cliente (Id),
)
go

create table Avaliacao (
	Id int identity(1,1) not null,
	Perfume_Id int not null,
	Cliente_Id int not null,
	Descricao varchar(1000) not null,
	Avaliacao int not null,
	constraint PK_Avaliacao primary key (Id),
	constraint FK_Avaliacao_Perfume foreign key (Perfume_Id) references Perfume (Id),
	constraint FK_Avaliacao_Cliente foreign key (Cliente_Id) references Cliente (Id),
)
go

alter table Avaliacao add constraint IX_Avaliacao_PerfumeIdClienteId unique nonclustered (Perfume_Id asc, Cliente_Id asc)
go

create table Favorito (
	Id int identity(1,1) not null,
	Perfume_Id int not null,
	Cliente_Id int not null,
	constraint PK_Favorito primary key (Id),
	constraint FK_Favorito_Perfume foreign key (Perfume_Id) references Perfume (Id),
	constraint FK_Favorito_Cliente foreign key (Cliente_Id) references Cliente (Id),
)
go

alter table Favorito add constraint IX_Favorito_PerfumeId_ClienteId unique nonclustered (Perfume_Id asc, Cliente_Id asc)
go

create table [Status] (
	Id int not null,
	Nome varchar(10) not null,
	constraint PK_Status primary key (Id)
)
go

create table Pedido (
	Id int identity(1,1) not null,
	Cliente_Id int not null,
	DataPedido date not null,
	ValorProdutos decimal(10,2) not null,
	PrazoFrete tinyint not null,
	ValorFrete decimal(10,2) not null, 
	DataEntrega date not null,
	ValorAcrescimo decimal(10,2) not null,
	ValorTotal decimal(10,2) not null,
	Status_Id int not null default 1,
	constraint PK_Pedido primary key (Id),
	constraint FK_Pedido_Cliente foreign key (Cliente_Id) references Cliente (Id),
	constraint FK_Pedido_Status foreign key (Status_Id) references [Status] (Id)
)
go

create table EnderecoEntrega (
	Pedido_Id int not null,
	CEP	char(9) null,
	Endereco varchar(100) null,
	Numero varchar(10) null,
	Complemento varchar(30) null,
	Bairro varchar(30) null,
	Municipio varchar(30) null,
	UF char(2) null,
	constraint PK_EnderecoEntrega primary key (Pedido_Id),
	constraint FK_EnderecoEntrega_Pedido foreign key (Pedido_Id) references Pedido (Id),
)
go

create table DadosPagamento (
	Pedido_Id int not null,
	BandeiraCartao varchar(50) not null,
	NumeroCartao varchar(4) not null,
	DataValidade varchar(5) not null,
	QuantidadeParcelas tinyint not null,
	constraint PK_DadosCartao primary key (Pedido_Id),
	constraint FK_DadosCartao_Pedido foreign key (Pedido_Id) references Pedido (Id)
)
go

create table ItemPedido (
	Id int identity(1,1) not null, 
	Pedido_Id int not null, 
	Perfume_Id int not null, 
	Quantidade tinyint not null, 
	ValorUnitario decimal(10,2) not null,
	constraint pk_ItemPedido primary key (Id),
	constraint FK_ItemPedido_Pedido foreign key (Pedido_Id) references Pedido (Id),
	constraint FK_ItemPedido_Perfume foreign key (Perfume_Id) references Perfume (Id)
)
go

alter table ItemPedido add constraint IX_ItemPedido_PedidoIdPerfumeId unique nonclustered (Pedido_Id asc, Perfume_Id asc)
go