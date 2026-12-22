CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    class VARCHAR(10),
    section VARCHAR(5)
);

CREATE TABLE attendance (
    attendance_id INT PRIMARY KEY,
    student_id INT,
    date DATE,
    status VARCHAR(10),
    FOREIGN KEY (student_id) REFERENCES students(student_id)
);

CREATE TABLE fees (
    fee_id INT PRIMARY KEY,
    student_id INT,
    amount INT,
    status VARCHAR(10),
    FOREIGN KEY (student_id) REFERENCES students(student_id)
);

INSERT INTO students VALUES (1, 'Ananya', '10', 'A');
INSERT INTO students VALUES (2, 'Rahul', '10', 'A');
INSERT INTO attendance VALUES (1, 1, '2026-12-22', 'Present');
INSERT INTO fees VALUES (1, 1, 5000, 'Paid');
INSERT INTO fees VALUES (2, 2, 5000, 'Pending');

-- Students who have not paid fees
SELECT s.name, f.amount
FROM students s
JOIN fees f ON s.student_id = f.student_id
WHERE f.status = 'Pending';
