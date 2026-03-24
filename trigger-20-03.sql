SELECT * FROM actor;

create table copia_atores as select * from actor;

TRUNCATE table copia_atores;  -- esvazia os dados da tabela copia mantendo as colunas

alter table copia_atores add column usuario varchar(40);
alter table copia_atores add column data_alteracao DATETIME;

show TRIGGERS;

drop Trigger copia_ator;

-- criando o trigger
create Trigger copia_ator after UPDATE on actor for each row
begin

insert into copia_atores (actor_id, first_name, last_name, last_update, usuario, data_alteracao)
VALUES(old.actor_id, old.first_name, old.last_name, old.last_update,'Ronaldinho', now() );

end

-- segundo trigger
create Trigger copia_ator after UPDATE on actor for each row
begin
 DECLARE nome varchar(45);
    IF new.first_name <> old.first_name THEN
            set nome = old.first_name;
    ELSE
         set nome = new.first_name;  
      end if;

insert into copia_atores (actor_id, first_name, last_name, last_update, usuario, data_alteracao)
VALUES(old.actor_id, nome, old.last_name, old.last_update,'Ronaldinho', now() );

end

SELECT * from actor;

update actor
set first_name = "Romario"
WHERE actor_id = 1;

SELECT * from copia_atores;

create table produtos (

    id int auto_increment primary key,

    nome varchar(255) not null,

    preco decimal(10,2) not null,

    estoque int not null

);



insert into produtos (nome, preco, estoque) values ('Produto A', 19.99, 100);

insert into produtos (nome, preco, estoque) values ('Produto B', 29.99, 50);

insert into produtos (nome, preco, estoque) values ('Produto C', 9.99, 200);

select * from produtos


create table vendas (

    id int auto_increment primary key,

    produto_id int,

    quantidade int,

    data_venda datetime,

    foreign key (produto_id) references produtos(id)

);

create table estorno (

    id int auto_increment primary key,

    produto_id int,

    quantidade int,

    data_estorno datetime,

    foreign key (produto_id) references produtos(id)

);

-- triggger para estorno e venda com diminuição e acrescento da quantidade de estoque
create Trigger atualiza_estoque after insert on vendas for EACH ROW
    begin
     update produtos set estoque = estoque - new.quantidade where id = new.produto_id;
    end;

    create Trigger estorno_estoque AFTER INSERT on estorno for each row
    begin
     UPDATE produtos set estoque = estoque + new.quantidade WHERE id = new.produto_id;
    END;

-- outra forma sem criar outra tabela 
    create Trigger devolve_estoque after delete on vendas for EACH ROW
    begin
     update produtos set estoque = estoque + old.quantidade where id = new.produto_id;
    end;



   INSERT into vendas (produto_id,quantidade,data_venda)
   values(1,10,now());


   INSERT into estorno (produto_id,quantidade,data_estorno)
    values(3,100,now());

   

   SELECT *
    from vendas;

   SELECT *
   from produtos; 

   SELECT *
   from estorno;