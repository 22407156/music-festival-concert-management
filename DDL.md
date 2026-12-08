CREATE TABLE Venue (
    venue_id INT PRIMARY KEY,
    name VARCHAR(100),
    city VARCHAR(100),
    address VARCHAR(200)
);

CREATE TABLE Stage (
    stage_id INT PRIMARY KEY,
    venue_id INT REFERENCES Venue(venue_id),
    name VARCHAR(100)
);

CREATE TABLE Event (
    event_id INT PRIMARY KEY,
    venue_id INT REFERENCES Venue(venue_id),
    name VARCHAR(100),
    event_type VARCHAR(100),
    starts_at TIMESTAMP,
    ends_at TIMESTAMP
);

CREATE TABLE Performance (
    performance_id INT PRIMARY KEY,
    event_id INT REFERENCES Event(event_id),
    stage_id INT REFERENCES Stage(stage_id),
    starts_at TIMESTAMP,
    ends_at TIMESTAMP
);

CREATE TABLE Artist (
    artist_id INT PRIMARY KEY,
    name VARCHAR(100),
    genre VARCHAR(100)
);

CREATE TABLE Performance_Artist (
    performance_id INT REFERENCES Performance(performance_id),
    artist_id INT REFERENCES Artist(artist_id),
    PRIMARY KEY (performance_id, artist_id)
);

CREATE TABLE Ticket_Type (
    ticket_type_id INT PRIMARY KEY,
    event_id INT REFERENCES Event(event_id),
    name VARCHAR(100),
    list_price DECIMAL(10,2),
    quantity_limit INT
);

CREATE TABLE Customer (
    customer_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    email VARCHAR(150)
);

CREATE TABLE Ticket (
    ticket_id INT PRIMARY KEY,
    ticket_type_id INT REFERENCES Ticket_Type(ticket_type_id),
    customer_id INT REFERENCES Customer(customer_id),
    purchased_at TIMESTAMP,
    price_paid DECIMAL(10,2),
    status VARCHAR(50)
);
