-- Create Tables
CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(100),
    class VARCHAR(50)
);

CREATE TABLE Marks (
    mark_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    subject VARCHAR(50),
    score INT,
    exam_date DATE,
    FOREIGN KEY (student_id) REFERENCES Students(student_id)
);

CREATE TABLE Attendance (
    attendance_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    attendance_date DATE,
    status VARCHAR(10),
    FOREIGN KEY (student_id) REFERENCES Students(student_id)
);

-- Insert Data
INSERT INTO Students (student_id, name, class) VALUES
(1, 'Aarav Sharma', '10A'),
(2, 'Priya Patel', '10A'),
(3, 'Rohit Verma', '10A'),
(4, 'Sneha Reddy', '10B'),
(5, 'Ananya Gupta', '10B');

INSERT INTO Marks (student_id, subject, score, exam_date) VALUES
(1, 'Math', 85, '2025-01-10'),
(1, 'Science', 78, '2025-01-12'),
(1, 'English', 80, '2025-01-14'),
(2, 'Math', 65, '2025-01-10'),
(2, 'Science', 70, '2025-01-12'),
(2, 'English', 55, '2025-01-14'),
(3, 'Math', 40, '2025-01-10'),
(3, 'Science', 50, '2025-01-12'),
(3, 'English', 45, '2025-01-14'),
(4, 'Math', 90, '2025-01-10'),
(4, 'Science', 88, '2025-01-12'),
(4, 'English', 92, '2025-01-14'),
(5, 'Math', 72, '2025-01-10'),
(5, 'Science', 75, '2025-01-12'),
(5, 'English', 70, '2025-01-14');

INSERT INTO Attendance (student_id, attendance_date, status) VALUES
(1, '2025-01-01', 'Present'),
(1, '2025-01-02', 'Absent'),
(1, '2025-01-03', 'Present'),
(1, '2025-01-04', 'Present'),
(2, '2025-01-01', 'Present'),
(2, '2025-01-02', 'Present'),
(2, '2025-01-03', 'Absent'),
(2, '2025-01-04', 'Absent'),
(3, '2025-01-01', 'Absent'),
(3, '2025-01-02', 'Absent'),
(3, '2025-01-03', 'Present'),
(3, '2025-01-04', 'Absent'),
(4, '2025-01-01', 'Present'),
(4, '2025-01-02', 'Present'),
(4, '2025-01-03', 'Present'),
(4, '2025-01-04', 'Present'),
(5, '2025-01-01', 'Present'),
(5, '2025-01-02', 'Present'),
(5, '2025-01-03', 'Present'),
(5, '2025-01-04', 'Absent');

-- Student Performance View
CREATE OR REPLACE VIEW Student_Performance AS
SELECT 
    s.student_id,
    s.name,
    s.class,
    AVG(m.score) AS avg_score,
    CASE
        WHEN AVG(m.score) >= 75 THEN 'Excellent'
        WHEN AVG(m.score) BETWEEN 50 AND 74 THEN 'Good'
        ELSE 'Needs Improvement'
    END AS performance_category
FROM Students s
JOIN Marks m ON s.student_id = m.student_id
GROUP BY s.student_id, s.name, s.class;

-- Attendance View
CREATE OR REPLACE VIEW Student_Attendance AS
SELECT
    s.student_id,
    s.name,
    s.class,
    COUNT(CASE WHEN a.status = 'Present' THEN 1 END) AS total_present,
    COUNT(CASE WHEN a.status = 'Absent' THEN 1 END) AS total_absent,
    ROUND(
        (COUNT(CASE WHEN a.status = 'Present' THEN 1 END) * 100.0) / COUNT(*), 2
    ) AS attendance_percentage
FROM Students s
JOIN Attendance a ON s.student_id = a.student_id
GROUP BY s.student_id, s.name, s.class;

-- Final Consolidated View
CREATE OR REPLACE VIEW Final_Student_Report AS
SELECT
    p.student_id,
    p.name,
    p.class,
    p.avg_score,
    p.performance_category,
    a.attendance_percentage
FROM Student_Performance p
JOIN Student_Attendance a ON p.student_id = a.student_id;

-- Extract Final Report
SELECT * FROM Final_Student_Report;
