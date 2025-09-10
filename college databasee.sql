CREATE TABLE college (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    location VARCHAR(100),
    courses_offered INT
);
CREATE TABLE student (
    sid INT PRIMARY KEY,
    name VARCHAR(100),
    c_id INT,
    age INT,
    FOREIGN KEY (c_id) REFERENCES college(id)
);
CREATE TABLE library (
    lib_id INT PRIMARY KEY,
    book_name VARCHAR(100),
    c_id INT,
    author VARCHAR(100),
    FOREIGN KEY (c_id) REFERENCES college(id)
);

INSERT INTO college (id, name, location, courses_offered) VALUES
(1, 'ABC College', 'Mumbai', 25),
(2, 'XYZ Institute', 'Delhi', 18),
(3, 'Sunrise College', 'Pune', 12),
(4, 'Global Tech University', 'Bangalore', 30),
(5, 'Modern College', 'Hyderabad', 20),
(6, 'Future Institute', 'Chennai', 15),
(7, 'Elite Academy', 'Kolkata', 10),
(8, 'National College', 'Jaipur', 22),
(9, 'Bright Future College', 'Nagpur', 14),
(10, 'Heritage Institute', 'Lucknow', 28);


INSERT INTO student (sid, name, c_id, age) VALUES
(101, 'Rahul Sharma', 1, 20),
(102, 'Priya Mehta', 2, 21),
(103, 'Amit Verma', 3, 22),
(104, 'Sneha Patil', 4, 19),
(105, 'Arjun Singh', 5, 20),
(106, 'Neha Gupta', 6, 23),
(107, 'Karan Joshi', 7, 21),
(108, 'Riya Deshmukh', 8, 22),
(109, 'Vikas Yadav', 9, 20),
(110, 'Anjali Nair', 10, 19);

INSERT INTO library (lib_id, book_name, c_id, author) VALUES
(201, 'Data Structures', 1, 'Narasimha Karumanchi'),
(202, 'Operating Systems', 2, 'Silberschatz'),
(203, 'DBMS Concepts', 3, 'Korth'),
(204, 'Artificial Intelligence', 4, 'Stuart Russell'),
(205, 'Machine Learning', 5, 'Tom Mitchell'),
(206, 'Computer Networks', 6, 'Andrew Tanenbaum'),
(207, 'Python Programming', 7, 'Guido van Rossum'),
(208, 'Cloud Computing', 8, 'Rajkumar Buyya'),
(209, 'Cyber Security', 9, 'William Stallings'),
(210, 'Big Data Analytics', 10, 'Seema Acharya');
 select * from college; 
 select * from student;
 select * from library;