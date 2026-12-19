-- Q1
SELECT name, event_type, starts_at
FROM Event
WHERE event_type = 'Concert';
-- Q2

SELECT UPPER(name) AS Artist_Name,
       CONCAT(name, ' - ', genre) AS Artist_Info
FROM Artist
ORDER BY name ASC;
-- Q3

SELECT Artist.name, COUNT(Performance_Artist.performance_id) AS Total_Shows 
FROM Artist 
LEFT JOIN Performance_Artist ON Artist.artist_id = Performance_Artist.artist_id 
GROUP BY Artist.artist_id, Artist.name;
-- Q4

SELECT name, address FROM Venue 
WHERE city = 'Nicosia';

-- Q5

SELECT name, list_price FROM Ticket_Type 
WHERE list_price > 60 
ORDER BY list_price DESC;
-- Q6

SELECT full_name, email FROM Customer 
WHERE full_name LIKE '%Ali%'; 
-- Q7

SELECT Event.name, Venue.name AS Venue_Name, Venue.city 
FROM Event 
JOIN Venue ON Event.venue_id = Venue.venue_id; 
-- Q8

SELECT Stage.name AS Stage_Name, Venue.name AS Venue_Name 
FROM Stage 
JOIN Venue ON Stage.venue_id = Venue.venue_id; 
-- Q9
SELECT (SELECT COUNT(*) FROM Ticket) AS Total_Tickets, 
       (SELECT SUM(price_paid) FROM Ticket WHERE status = 'Paid') AS Total_Sales, 
       MAX(list_price) AS Highest_Price, 
       MIN(list_price) AS Lowest_Price 
FROM Ticket_Type; 
-- Q10
SELECT status, COUNT(*) AS Total_Tickets, SUM(price_paid) AS Total_Amount 
FROM Ticket 
GROUP BY status 
HAVING SUM(price_paid) > 50; 
-- Q11
SELECT genre, COUNT(*) AS Total_Artists 
FROM Artist 
GROUP BY genre; 
-- Q12
SELECT name, list_price 
FROM Ticket_Type 
WHERE list_price > ( 
    SELECT AVG(list_price) 
    FROM Ticket_Type 
); 
-- Q13
SELECT full_name 
FROM Customer 
WHERE customer_id IN ( 
    SELECT customer_id 
    FROM Ticket 
    WHERE status = 'Paid' 
); 
-- Q14
SELECT Artist.name, Artist.genre, Performance.starts_at 
FROM Artist 
JOIN Performance_Artist ON Artist.artist_id = Performance_Artist.artist_id 
JOIN Performance ON Performance_Artist.performance_id = Performance.performance_id; 
-- Q15
SELECT Customer.full_name, Event.name AS Event_Name, 
       EXTRACT(DAY FROM Event.starts_at - Ticket.purchased_at) AS Days_Before_Event 
FROM Ticket 
JOIN Customer ON Ticket.customer_id = Customer.customer_id 
JOIN Ticket_Type ON Ticket.ticket_type_id = Ticket_Type.ticket_type_id 
JOIN Event ON Ticket_Type.event_id = Event.event_id; 
-- Q16
SELECT Artist.name, Event.name AS Event_Name, 
       CAST(EXTRACT(EPOCH FROM Performance.ends_at - Performance.starts_at) / 60 AS INT) AS Minutes 
FROM Performance 
JOIN Event ON Performance.event_id = Event.event_id 
JOIN Performance_Artist ON Performance.performance_id = Performance_Artist.performance_id 
JOIN Artist ON Performance_Artist.artist_id = Artist.artist_id; 
-- Q17
SELECT Event.name, COUNT(Ticket.ticket_id) AS Tickets_Sold, 
       SUM(Ticket.price_paid) AS Revenue, 
       ROUND(AVG(Ticket.price_paid), 2) AS Avg_Price 
FROM Event 
JOIN Ticket_Type ON Event.event_id = Ticket_Type.event_id 
JOIN Ticket ON Ticket_Type.ticket_type_id = Ticket.ticket_type_id 
GROUP BY Event.event_id, Event.name 
ORDER BY Revenue DESC; 
-- Q18
SELECT TO_CHAR(starts_at, 'FMMonth YYYY') AS Event_Month, COUNT(*) AS Total_Events 
FROM Event 
GROUP BY TO_CHAR(starts_at, 'FMMonth YYYY');

