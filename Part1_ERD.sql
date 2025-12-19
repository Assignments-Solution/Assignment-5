-- جدول الموسيقيين
CREATE TABLE Musician (
    musician_id INT PRIMARY KEY,
    name VARCHAR(100),
    street VARCHAR(100),
    city VARCHAR(50),
    phone VARCHAR(20)
);
/*
Notes:
- كل موسيقي له ID مميز → PK
- فيه معلومات العنوان والتليفون
*/

-- جدول الآلات الموسيقية
CREATE TABLE Instrument (
    instrument_name VARCHAR(50) PRIMARY KEY,
    musical_key VARCHAR(20)
);
/*
Notes:
- كل آلة لها اسم مميز → PK
- musical_key لمعرفة مقام الآلة
*/

-- جدول الألبومات
CREATE TABLE Album (
    album_id INT PRIMARY KEY,
    title VARCHAR(100),
    copyright_date DATE,
    producer_id INT,
    FOREIGN KEY (producer_id) REFERENCES Musician(musician_id)
);
/*
Notes:
- كل ألبوم له ID مميز → PK
- كل ألبوم ليه Producer واحد → FK لMusician
- Producer ممكن يعمل أكتر من ألبوم
*/

-- جدول الأغاني
CREATE TABLE Song (
    title VARCHAR(100) PRIMARY KEY,
    author VARCHAR(100),
    album_id INT,
    FOREIGN KEY (album_id) REFERENCES Album(album_id)
);
/*
Notes:
- كل أغنية لها عنوان مميز → PK
- كل أغنية في ألبوم واحد بس → FK Album
*/

-- جدول وسيط للموسيقيين والآلات (Many-to-Many)
CREATE TABLE Musician_Instrument (
    musician_id INT,
    instrument_name VARCHAR(50),
    PRIMARY KEY (musician_id, instrument_name),
    FOREIGN KEY (musician_id) REFERENCES Musician(musician_id),
    FOREIGN KEY (instrument_name) REFERENCES Instrument(instrument_name)
);
/*
Notes:
- حل مشكلة العلاقة Many-to-Many بين الموسيقيين والآلات
- الاتنين مع بعض بيكونوا PK مركب
*/

-- جدول وسيط للموسيقيين والأغاني (Many-to-Many)
CREATE TABLE Musician_Song (
    musician_id INT,
    song_title VARCHAR(100),
    PRIMARY KEY (musician_id, song_title),
    FOREIGN KEY (musician_id) REFERENCES Musician(musician_id),
    FOREIGN KEY (song_title) REFERENCES Song(title)
);
/*
Notes:
- حل مشكلة العلاقة Many-to-Many بين الموسيقيين والأغاني
- الاتنين مع بعض بيكونوا PK مركب
- الموسيقي ممكن يعزف أكتر من أغنية، والأغنية ممكن يعزفها أكتر من موسيقي
*/
