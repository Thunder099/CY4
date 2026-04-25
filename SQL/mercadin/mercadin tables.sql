create database mercadin;
use mercadin;

create table categoria(
	id INT PRIMARY KEY AUTO_INCREMENT,
    nome varchar(100),
    descricao varchar(255)
);

create table produto(
	id INT PRIMARY KEY AUTO_INCREMENT,
    nome varchar(100),
    descricao varchar(255),
    preco decimal(10,2),
    estoque int,
    ativo varchar(45),
    categoriaID int,
    
    foreign key (categoriaID) references categoria(id)
);

create table cliente(
	id INT PRIMARY KEY AUTO_INCREMENT,
    nome varchar(100),
    cpf varchar(100),
    email varchar(100),
    senha varchar(45),
    telefone varchar(15)
);

create table endereco(
	id INT PRIMARY KEY AUTO_INCREMENT,
    rua varchar(100),
    numero varchar(100),
    bairro varchar(100),
    cidade varchar(100),
    estado varchar(100),
    cep varchar(10),
    clienteID int,
    
    foreign key (clienteID) references cliente(id)
);

create table pedido(
	id INT PRIMARY KEY AUTO_INCREMENT,
    dataPedido Date,
    descricao_status varchar(50),
    valorTotal decimal(10,2),
    clienteID int,
    enderecoID int,
    
    foreign key (clienteID) references cliente(id),
    foreign key (enderecoID) references endereco(id)
);

create table item_pedido(
	id INT PRIMARY KEY AUTO_INCREMENT,
    quantidade int,
    precoUnitario decimal(10,2),
    pedidoID int,
    produtoID int,
    
    foreign key (pedidoID) references pedido(id),
    foreign key (produtoID) references produto(id)
);

-- ================= INSERTS =========================

insert into categoria(nome, descricao) values
	("Frutas","claro, o classico, as frutas"),
	("Carnes","carnes no geral"),
    ("Armamento militar","Porque a gente ta vendendo isso?"),
    ("Eletrodomésticos","qualquer coisa que usa eletricidade"),
    ("Móveis","como mesas, e decorações");

insert into produto(nome, descricao, preco, estoque, ativo, categoriaID) values
	("Bazuca de antimatéria","um caminhão da aréa 51 tombou e a gente pegou essa belezinha aqui",11999.99,1,"X",3),
    ("Pernil","nao sei como voce era, mas seu sabor é impecavel",12.99,53,"X",2),
    ("Abacaxi 2","fresquinho e direto da fabrica, obtenha ja o abacaxi 2, agora pelo dobro do preço :D",25.99,87,"X",1),
    ("Ventilador","TA VENTOO WUUAAAAAAAAAHHHH!!",149.99,5,"X",4),
    ("Cadeira de plástico do Vergil","Te deixa motivado",24990.99,0,"",5),
    ("Mini AC130 de controle remoto","atira de verdade, e carregado de bombas pro seu filho brincar!",6000.00,10,"X",3),
    ("Laranjas","certamente é laranja",0.40,789,"X",1),
    ("baleia jubarte","pera oque?? isso é ilegal não é não???",500.00,0,"",2);
    
insert into cliente(nome, cpf, email, senha, telefone) values
	("João Silva","12345678900","joao@gmail.com","1234","11999990001"),
	("Maria Souza","98765432100","maria@gmail.com","abcd","11999990002"),
	("Carlos Lima","45612378900","carlos@gmail.com","senha","11999990003"),
	("Ana Costa","32165498700","ana@gmail.com","pass","11999990004"),
	("Pedro Rocha","15975348600","pedro@gmail.com","qwerty","11999990005");

insert into endereco(rua, numero, bairro, cidade, estado, cep, clienteID) values
	("Rua Alfa","11","Centro","São Paulo","SP","01001001",1),
	("Avenida Beta","22","Jardim Azul","Rio de Janeiro","RJ","22040001",2),
	("Travessa Gama","33","Boa Vista","Belo Horizonte","MG","30130001",3),
	("Rua Delta","44","Centro","Curitiba","PR","80020001",4),
	("Avenida Épsilon","55","Meireles","Fortaleza","CE","60165001",5),
	("Rua Zeta","66","Centro Histórico","Porto Alegre","RS","90020001",1),
	("Alameda Eta","77","Centro","Salvador","BA","40060001",2),
	("Rua Theta","88","Zona Norte","Manaus","AM","69005001",3);

insert into pedido(dataPedido, descricao_status, valorTotal, clienteID, enderecoID) values
	("2026-04-20","Entregue",150.00,1,1),
	("2026-04-21","Pendente",300.50,2,2),
	("2026-04-22","Cancelado",99.99,3,3),
	("2026-04-22","Entregue",45.00,4,4),
	("2026-04-23","Enviado",500.00,5,5),
	("2026-04-23","Pendente",75.90,1,6),
	("2026-04-24","Entregue",1200.00,2,7),
	("2026-04-24","Enviado",60.00,3,8);

insert into item_pedido(quantidade, precoUnitario, pedidoID, produtoID) values
	(1,11999.99,1,1),
	(2,12.99,2,2),
	(3,25.99,3,3),
	(1,149.99,4,4),
	(1,24990.99,5,5),
	(1,6000.00,6,6),
	(10,0.40,7,7),
	(1,500.00,8,8);
    
-- select (read)

select nome, estoque from produto;
select nome from categoria;
select email, senha from cliente;
select cidade, estado from endereco;

select * from pedido
where descricao_status = "Entregue";

select * from produto
where estoque > 10;

select * from cliente
where email = "joao@gmail.com";

-- update

select * from categoria;
select * from produto;
select * from cliente;
select * from endereco;
select * from pedido;
select * from item_pedido;

update produto
set preco = 9.00
where id = 2;

update produto
set preco = 39.99
where id = 3;

update produto
set estoque = 3
where id = 4;

update cliente
set telefone = "00000000"
where id = 1;

update endereco
set clienteID = 2
where id = 6;

update pedido
set descricao_status = "Cancelado", valorTotal = 225.50
where id = 1;

-- Delete

delete from item_pedido
where id = 8;

update pedido
set clienteID = 3
where id = 1;

update endereco
set clienteID = 3
where id = 1;

delete from cliente 
where id = 1;
delete from endereco
where id = 1;

update produto
set ativo = ""
where id = 1