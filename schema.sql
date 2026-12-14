CREATE TABLE doctors(id INTEGER PRIMARY KEY,name TEXT NOT NULL,specialty TEXT NOT NULL);
CREATE TABLE patients(id INTEGER PRIMARY KEY,alias TEXT NOT NULL);
CREATE TABLE appointments(id INTEGER PRIMARY KEY,doctor_id INTEGER NOT NULL REFERENCES doctors(id),patient_id INTEGER NOT NULL REFERENCES patients(id),slot TEXT NOT NULL,status TEXT CHECK(status IN ('booked','completed','cancelled')),UNIQUE(doctor_id,slot));
INSERT INTO doctors VALUES(1,'Doctor A','General'),(2,'Doctor B','Dental');
INSERT INTO patients VALUES(1,'Sample 01'),(2,'Sample 02');
INSERT INTO appointments VALUES(1,1,1,'2026-01-01 09:00','completed'),(2,1,2,'2026-01-02 10:00','booked'),(3,2,1,'2026-01-02 11:00','cancelled');
