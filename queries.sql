
SELECT name, event_type, starts_at
FROM Event
WHERE event_type = 'Concert';


SELECT name, list_price, quantity_limit
FROM Ticket_Type
ORDER BY list_price DESC;


SELECT UPPER(name) AS Artist_Name,
       CONCAT(name, ' - ', genre) AS Artist_Info
FROM Artist;


SELECT name,
       YEAR(starts_at) AS Event_Year,
       MONTH(starts_at) AS Event_Month
FROM Event;


SELECT name,
       STRFTIME('%Y', starts_at) AS Event_Year,
       STRFTIME('%m', starts_at) AS Event_Month
FROM Event;


SELECT Event.name, Venue.name AS Venue_Name, Venue.city
FROM Event
JOIN Venue ON Event.venue_id = Venue.venue_id;


SELECT Artist.name, Artist.genre, Performance.starts_at
FROM Artist
JOIN Performance_Artist ON Artist.artist_id = Performance_Artist.artist_id
JOIN Performance ON Performance_Artist.performance_id = Performance.performance_id;


SELECT Artist.name, COUNT(Performance_Artist.performance_id) AS Total_Shows
FROM Artist
LEFT JOIN Performance_Artist ON Artist.artist_id = Performance_Artist.artist_id
GROUP BY Artist.name;


SELECT COUNT(*) AS Total_Tickets
FROM Ticket;


SELECT SUM(price_paid) AS Total_Sales
FROM Ticket
WHERE status = 'Paid';


SELECT ROUND(AVG(list_price), 2) AS Average_Price
FROM Ticket_Type;


SELECT status, COUNT(*) AS Total_Tickets, SUM(price_paid) AS Total_Amount
FROM Ticket
GROUP BY status
HAVING COUNT(*) >= 1;


SELECT name, list_price
FROM Ticket_Type
WHERE list_price > (
    SELECT AVG(list_price)
    FROM Ticket_Type
);


SELECT full_name, email
FROM Customer
WHERE customer_id IN (
    SELECT customer_id
    FROM Ticket
    WHERE status = 'Paid'
);


SELECT name, 'Venue' AS Category FROM Venue
UNION
SELECT name, 'Event' AS Category FROM Event;
