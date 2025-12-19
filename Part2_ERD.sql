CREATE TABLE User (
    Id INTEGER PRIMARY KEY,
    userName TEXT UNIQUE NOT NULL,
    firstName TEXT,
    lastName TEXT,
    email TEXT,
    phone TEXT,
    password TEXT,
    role TEXT
);

CREATE TABLE Product (
    Id INTEGER PRIMARY KEY,
    name TEXT,
    price REAL,
    stock INTEGER,
    isDeleted BOOLEAN DEFAULT FALSE
);

CREATE TABLE Own (
    userId INTEGER REFERENCES User(Id),
    productId INTEGER REFERENCES Product(Id),
    PRIMARY KEY (userId, productId)
);