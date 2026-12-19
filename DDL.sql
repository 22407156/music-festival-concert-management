CREATE TABLE Venue (
    venue_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    city VARCHAR(100) NOT NULL,
    address VARCHAR(200) NOT NULL
);

CREATE TABLE Stage (
    stage_id INT PRIMARY KEY,
    venue_id INT NOT NULL,
    name VARCHAR(100) NOT NULL,
    FOREIGN KEY (venue_id) REFERENCES Venue(venue_id)
);

CREATE TABLE Event (
    event_id INT PRIMARY KEY,
    venue_id INT NOT NULL,
    name VARCHAR(100) NOT NULL,
    event_type VARCHAR(100) NOT NULL,
    starts_at DATETIME NOT NULL,
    ends_at DATETIME NOT NULL,
    CHECK (ends_at > starts_at),
    FOREIGN KEY (venue_id) REFERENCES Venue(venue_id)
);

CREATE TABLE Performance (
    performance_id INT PRIMARY KEY,
    event_id INT NOT NULL,
    stage_id INT NOT NULL,
    starts_at DATETIME NOT NULL,
    ends_at DATETIME NOT NULL,
    CHECK (ends_at > starts_at),
    FOREIGN KEY (event_id) REFERENCES Event(event_id),
    FOREIGN KEY (stage_id) REFERENCES Stage(stage_id)
);

CREATE TABLE Artist (
    artist_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    genre VARCHAR(100) NOT NULL
);

CREATE TABLE Performance_Artist (
    performance_id INT NOT NULL,
    artist_id INT NOT NULL,
    PRIMARY KEY (performance_id, artist_id),
    FOREIGN KEY (performance_id) REFERENCES Performance(performance_id),
    FOREIGN KEY (artist_id) REFERENCES Artist(artist_id)
);

CREATE TABLE Ticket_Type (
    ticket_type_id INT PRIMARY KEY,
    event_id INT NOT NULL,
    name VARCHAR(100) NOT NULL,
    list_price DECIMAL(10,2) NOT NULL CHECK (list_price >= 0),
    quantity_limit INT NOT NULL CHECK (quantity_limit > 0),
    FOREIGN KEY (event_id) REFERENCES Event(event_id)
);

CREATE TABLE Customer (
    customer_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE
);

CREATE TABLE Ticket (
    ticket_id INT PRIMARY KEY,
    ticket_type_id INT NOT NULL,
    customer_id INT NOT NULL,
    purchased_at DATETIME NOT NULL,
    price_paid DECIMAL(10,2) NOT NULL CHECK (price_paid >= 0),
    status VARCHAR(50) NOT NULL CHECK (status IN ('Paid', 'Pending', 'Cancelled')),
    FOREIGN KEY (ticket_type_id) REFERENCES Ticket_Type(ticket_type_id),
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id)
);
