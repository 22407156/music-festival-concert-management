 -- INSERT DATA

INSERT INTO Venue VALUES
   (1,'City Stadium','Nicosia','Main Street'),
   (2,'Music Hall','Larnaca','Central Street');

INSERT INTO Stage VALUES
   (1,1,'Main Stage'),
   (2,1,'Second Stage'),
   (3,2,'Indoor Stage');

INSERT INTO Event VALUES
   (1,1,'Summer Festival','Festival','2026-07-10 18:00','2026-07-10 23:00'),
   (2,2,'Rock Night','Concert','2026-08-15 19:00','2026-08-15 23:00');

INSERT INTO Performance VALUES
   (1,1,1,'2026-07-10 19:00','2026-07-10 20:00'),
   (2,1,2,'2026-07-10 20:00','2026-07-10 21:00'),
   (3,2,3,'2026-08-15 20:00','2026-08-15 22:00');

INSERT INTO Artist VALUES
   (1,'The Stars','Pop'),
   (2,'Rock Band','Rock'),
   (3,'DJ Alex','Electronic');

INSERT INTO Performance_Artist VALUES
   (1,1),(2,3),(3,2);

INSERT INTO Ticket_Type VALUES
   (1,1,'VIP',100,50),
   (2,1,'Regular',50,200),
   (3,2,'VIP',80,40);

INSERT INTO Customer VALUES
   (1,'Ahmed Ali','ahmed@email.com'),
   (2,'Sara Mohamed','sara@email.com'),
   (3,'Omar Hassan','omar@email.com');

INSERT INTO Ticket VALUES
   (1,1,1,'2026-06-01 10:00',100,'Paid'),
   (2,2,2,'2026-06-02 11:00',50,'Paid'),
   (3,3,3,'2026-06-03 12:00',80,'Pending');

-- SHOW DATA

SELECT * FROM Venue;
SELECT * FROM Stage;
SELECT * FROM Event;
SELECT * FROM Artist;
SELECT * FROM Ticket;
SELECT * FROM Performance;
SELECT * FROM Performance_Artist;
SELECT * FROM Ticket_Type;
SELECT * FROM Customer;

-- UPDATE

UPDATE Ticket
SET status = 'Cancelled'
WHERE ticket_id = 2;

SELECT * FROM Ticket;

-- DELETE

DELETE FROM Ticket
WHERE ticket_id = 2;

SELECT * FROM Ticket;  
   




