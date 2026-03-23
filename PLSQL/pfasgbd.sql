--creat views 
CREATE VIEW items_view AS
SELECT ItemID, Name, Description, Category, SellingPrice, QuantityInStock FROM items;

CREATE VIEW member_view AS
SELECT MemberID, Username, Email, ProvoligeLevel FROM member;

CREATE VIEW orders_view AS
SELECT OrderID, MemberID, CartFlag FROM orders;

CREATE VIEW ordersitems_view AS
SELECT OrderItemID, OrderID, ItemID, Price, Quantity, AddedDatetime FROM ordersitems;

CREATE VIEW payment_view AS
SELECT PaymentID, OrderID, PaymentDate FROM payment;

-- Créer un utilisateur pour la base de données
CREATE USER gaming_user IDENTIFIED BY gaming;
-- Créer un rôle pour l'utilisateur
CREATE ROLE gaming_role;
-- Accorder des privilèges à l'utilisateur sur les tables
GRANT SELECT, INSERT, UPDATE, DELETE ON items TO gaming_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON member TO gaming_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO gaming_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ordersitems TO gaming_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON payment TO gaming_user;
-- Créer une séquence pour les ID des items
CREATE SEQUENCE item_seq START WITH 1 INCREMENT BY 1;
-- Créer une vue pour obtenir les informations des articles avec le nom de la catégorie
CREATE OR REPLACE VIEW item_view AS
SELECT i.ItemID, i.Name, i.Description, i.Category, i.SellingPrice, i.QuantityInStock, i.Image, c.Name AS CategoryName
FROM items i
INNER JOIN categories c ON i.Category = c.CategoryID;

-- Créer un index pour accélérer les recherches sur le nom des articles
CREATE INDEX item_name_idx ON items(Name);



-- Créer une fonction pour récupérer les informations d'un article par son ID
CREATE OR REPLACE FUNCTION get_item_info(p_id IN NUMBER) RETURN item_view%ROWTYPE AS
  l_item item_view%ROWTYPE;
BEGIN
  SELECT *
  INTO l_item
  FROM item_view
  WHERE ItemID = p_id;
  RETURN l_item;
END;

--creations des sequences
CREATE SEQUENCE member_seq
START WITH 1
INCREMENT BY 1
NOCACHE
NOCYCLE;

CREATE SEQUENCE orders_seq
START WITH 1
INCREMENT BY 1
NOCACHE
NOCYCLE;

CREATE SEQUENCE ordersitems_seq
START WITH 1
INCREMENT BY 1
NOCACHE
NOCYCLE;

CREATE SEQUENCE payment_seq
START WITH 1
INCREMENT BY 1
NOCACHE
NOCYCLE;
--afficher nom et email avec curseur
CREATE OR REPLACE PROCEDURE affichage_members AS
   CURSOR members_cur IS
      SELECT username, email FROM members;
      
   member_rec members_cur%ROWTYPE;
BEGIN
   -- Ouverture du curseur
   OPEN members_cur;

   -- Parcours des résultats du curseur
   LOOP
      FETCH members_cur INTO member_rec;
      EXIT WHEN members_cur%NOTFOUND;
      
      -- Affichage des informations du membre
      DBMS_OUTPUT.PUT_LINE('Username: ' || member_rec.username || ', Email: ' || member_rec.email);
   END LOOP;

   -- Fermeture du curseur
   CLOSE members_cur;
END;
/
EXECUTE affichage_members;


--Créer un curseur explicite pour parcourir les articles et affiche les  nombre des article
CREATE OR REPLACE PROCEDURE affichage_nombre_articles AS
   CURSOR items_cur IS
      SELECT COUNT(*) as total_articles FROM items;
      
   items_rec items_cur%ROWTYPE;
BEGIN
   -- Ouverture du curseur
   OPEN items_cur;

   -- Parcours du résultat unique du curseur
   FETCH items_cur INTO items_rec;
   
   -- Affichage du nombre total d'articles
   DBMS_OUTPUT.PUT_LINE('Nombre total d articles: ' || items_rec.total_articles);

   -- Fermeture du curseur
   CLOSE items_cur;
END;
/
EXECUTE affichage_nombre_articles;
--crée un curseur explicite pour parcourir la table des articles et afficher le nombre darticles dont le prix de vente est supérieur à 1100 :

CREATE OR REPLACE PROCEDURE prix_eleve AS
   CURSOR items_cur IS
      SELECT COUNT(*) as total_articles FROM items WHERE SellingPrice > 1100;
      
   items_rec items_cur%ROWTYPE;
BEGIN
   -- Ouverture du curseur
   OPEN items_cur;

   -- Parcours du résultat unique du curseur
   FETCH items_cur INTO items_rec;
   
   -- Affichage du nombre d'articles dont le prix de vente est supérieur à 1100
   DBMS_OUTPUT.PUT_LINE('Nombre d articles dont le prix de vente est supérieur à 1100: ' || items_rec.total_articles);

   -- Fermeture du curseur
   CLOSE items_cur;
END;
/
EXECUTE prix_eleve;
-- Créer une fonction pour récupérer les informations d'un article par son ID
CREATE OR REPLACE FUNCTION get_item_info(p_id IN NUMBER) RETURN item_view%ROWTYPE AS
  l_item item_view%ROWTYPE;
BEGIN
  SELECT *
  INTO l_item
  FROM item_view
  WHERE ItemID = p_id;
  RETURN l_item;
END;
-- un trigger pour tester que lemail et deja utiliser ou non
CREATE OR REPLACE TRIGGER check_email
BEFORE INSERT ON members
FOR EACH ROW
DECLARE
    email_count INTEGER;
BEGIN
    SELECT COUNT(*) INTO email_count
    FROM members
    WHERE email = :new.email;
    
    IF email_count > 0 THEN
        RAISE_APPLICATION_ERROR(-20001, 'Cet e-mail est déjà utilisé.');
    END IF;
END;
/
--fonction affiche produit 
CREATE OR REPLACE FUNCTION afficher_produits
RETURN SYS_REFCURSOR
AS
  result_cursor SYS_REFCURSOR;
BEGIN
  OPEN result_cursor FOR
    SELECT ItemID, Name, Description, Category, SellingPrice, QuantityInStock, Image
    FROM items;
  RETURN result_cursor;
END afficher_produits;

--tester le la sequence member_seq
INSERT INTO members (memberid, username, password, email, privilegelevel, attempt)
VALUES (SEQ_MEMBERS.NEXTVAL, 'yessiin', '123', 'yesssin@gmail.com',0, 1);
--tester le trigger check_email
insert into members(memberid,username,password,email,privilegelevel,attempt)
values (SEQ_MEMBERS.NEXTVAL,'lol','123456','yesssin@gmail.com',1,1);
-- il affiche Erreur SQL : ORA-20001: Cet e-mail est déjà utilisé.ORA-06512: at "SYSTEM.CHECK_EMAIL", line 9ORA-04088: error during execution of trigger 'SYSTEM.CHECK_EMAIL'
CREATE OR REPLACE PROCEDURE afficher_produits
RETURN SYS_REFCURSOR
AS
  result_cursor SYS_REFCURSOR;
BEGIN
  OPEN result_cursor FOR
    SELECT ItemID, Name, Description, Category, SellingPrice, QuantityInStock, Image
    FROM items;
  RETURN result_cursor;
END afficher_produits;
--CALCULER LA SOMME DE NOMBER DE PRODUIT
CREATE OR REPLACE FUNCTION sum_quantity
RETURN NUMBER
IS
  v_sum NUMBER;
BEGIN
  SELECT SUM(quantityinstock)
  INTO v_sum
  FROM items;

  RETURN v_sum;
END;



