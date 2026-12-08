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

-- 15 QUERIES

SELECT * FROM Event;

SELECT * FROM Artist;

SELECT * FROM Customer;

SELECT * FROM Event
WHERE event_type = 'Concert';

SELECT Event.name, Venue.city
FROM Event
JOIN Venue ON Event.venue_id = Venue.venue_id;

SELECT Artist.name, Performance.performance_id
FROM Artist
JOIN Performance_Artist
ON Artist.artist_id = Performance_Artist.artist_id
JOIN Performance
ON Performance_Artist.performance_id = Performance.performance_id;

SELECT COUNT(*) AS Tickets
FROM Ticket;

SELECT SUM(price_paid) AS Sales
FROM Ticket
WHERE status = 'Paid';

SELECT AVG(list_price) AS Avg_Price
FROM Ticket_Type;

SELECT status, COUNT(*) AS Total
FROM Ticket
GROUP BY status;

SELECT Artist.name, COUNT(*) AS Shows
FROM Artist
LEFT JOIN Performance_Artist
ON Artist.artist_id = Performance_Artist.artist_id
GROUP BY Artist.name;

SELECT name, list_price
FROM Ticket_Type
WHERE list_price > (
    SELECT AVG(list_price)
    FROM Ticket_Type
);

SELECT UPPER(name) AS Artist
FROM Artist;

SELECT name, STRFTIME('%Y', starts_at) AS Year
FROM Event;

SELECT name,
(JULIANDAY(ends_at)-JULIANDAY(starts_at))*24 AS Hours
FROM Event;

-- UPDATE

UPDATE Ticket
SET status = 'Cancelled'
WHERE ticket_id = 3;

-- DELETE

DELETE FROM Ticket
WHERE ticket_id = 3;
  
   




