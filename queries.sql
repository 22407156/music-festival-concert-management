
SELECT name, event_type, starts_at
FROM Event
WHERE event_type = 'Concert';


SELECT UPPER(name) AS Artist_Name,
       CONCAT(name, ' - ', genre) AS Artist_Info
FROM Artist;


SELECT Artist.name, COUNT(Performance_Artist.performance_id) AS Total_Shows
FROM Artist
LEFT JOIN Performance_Artist ON Artist.artist_id = Performance_Artist.artist_id
GROUP BY Artist.name;



SELECT name, 'Venue' AS Category FROM Venue
UNION
SELECT name, 'Event' AS Category FROM Event;


SELECT name, address FROM Venue
WHERE city = 'Nicosia';


SELECT name, list_price FROM Ticket_Type
WHERE list_price > 60;


SELECT full_name, email FROM Customer
WHERE full_name LIKE '%Ali%';


SELECT name, list_price FROM Ticket_Type
ORDER BY list_price DESC;


SELECT name, genre FROM Artist
ORDER BY name ASC;


SELECT Event.name, Venue.city
FROM Event
JOIN Venue ON Event.venue_id = Venue.venue_id;



SELECT Stage.name, Venue.name
FROM Stage
JOIN Venue ON Stage.venue_id = Venue.venue_id;




SELECT COUNT(*) AS Total_Tickets
FROM Ticket;



SELECT SUM(price_paid) AS Total_Sales
FROM Ticket
WHERE status = 'Paid';





SELECT MAX(list_price) AS Highest_Price
FROM Ticket_Type;




SELECT MIN(list_price) AS Lowest_Price
FROM Ticket_Type;


SELECT status, COUNT(*) AS Total
FROM Ticket
GROUP BY status;


SELECT genre, COUNT(*) AS Total_Artists
FROM Artist
GROUP BY genre;


SELECT name, list_price
FROM Ticket_Type
WHERE list_price > (
    SELECT AVG(list_price)
    FROM Ticket_Type
);


SELECT full_name
FROM Customer
WHERE customer_id IN (
    SELECT customer_id
    FROM Ticket
    WHERE status = 'Paid'
);   


SELECT Event.name, Venue.name AS Venue_Name, Venue.city
FROM Event
JOIN Venue ON Event.venue_id = Venue.venue_id;


SELECT Artist.name, Artist.genre, Performance.starts_at
FROM Artist
JOIN Performance_Artist ON Artist.artist_id = Performance_Artist.artist_id
JOIN Performance ON Performance_Artist.performance_id = Performance.performance_id;


SELECT name, list_price
FROM Ticket_Type
WHERE list_price > (
    SELECT AVG(list_price)
    FROM Ticket_Type
);

SELECT status, SUM(price_paid) AS Total_Amount
FROM Ticket
GROUP BY status
HAVING SUM(price_paid) > 50;

