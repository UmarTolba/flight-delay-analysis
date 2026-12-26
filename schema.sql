
CREATE TABLE airlines (
    airline_code VARCHAR(3) PRIMARY KEY,
    airline_name VARCHAR(100)
);
CREATE TABLE airports (
    airport_code CHAR(3) PRIMARY KEY,
    airport_name VARCHAR(120),
    city VARCHAR(80),
    state CHAR(2)
);
CREATE TABLE routes (
    route_id INTEGER PRIMARY KEY,
    origin_code CHAR(3) NOT NULL REFERENCES airports(airport_code),
    dest_code CHAR(3) NOT NULL REFERENCES airports(airport_code),
    distance_miles INTEGER
);
CREATE TABLE delay_reasons (
    reason_id INTEGER PRIMARY KEY,
    reason_name VARCHAR(50)
);
CREATE TABLE flights (
    flight_id INTEGER PRIMARY KEY,
    airline_code VARCHAR(3) NOT NULL REFERENCES airlines(airline_code),
    route_id INTEGER NOT NULL REFERENCES routes(route_id),
    flight_number VARCHAR(10),
    flight_date DATE,
    scheduled_dep TIME,
    dep_delay_min INTEGER,
    arr_delay_min INTEGER,
    is_cancelled BOOLEAN,
    is_diverted BOOLEAN,
    cancel_reason_id INTEGER REFERENCES delay_reasons(reason_id)
);
CREATE TABLE flight_delays (
    flight_id INTEGER REFERENCES flights(flight_id),
    reason_id INTEGER REFERENCES delay_reasons(reason_id),
    delay_minutes INTEGER,
    PRIMARY KEY (flight_id, reason_id)
);
