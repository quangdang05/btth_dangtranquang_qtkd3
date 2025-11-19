create database khoa_hoc;
use khoa_hoc;
create table student(
student_id varchar(10) primary key,
student_full_name varchar(150) not null,
student_email varchar(255) unique,
student_phone varchar(15)  unique,
student_dob date
);
create table course(
course_id char(10) PRIMARY KEY,
COURSE_NAME varCHAR(100),
CATEGORY varchar(100),
start_date date,
end_date date,
fee int
);

create table enrollment(
enrollment_id int primary key auto_increment,
student_id  varchar(10),
foreign key (student_id) references student(student_id),
course_id char(10),
foreign key(course_id ) references course(course_id),
enroll_date date ,
enrollment_status enum ('confirmed','cancelled','pending') 
);
create table payment(
payment_id int primary key auto_increment,
enrollment_id int not null ,
foreign key (enrollment_id) references enrollment( enrollment_id),
payment_method enum ('credit card', 'bank transfer','cash'), 
payment_amount decimal(10,2),
payment_date date ,
payment_status enum('success','failed','pending')
);
ALTER TABLE student
ADD COLUMN gender ENUM('Nam', 'Nữ', 'Khác');
ALTER TABLE enrollment
ADD COLUMN slot_count INT NOT NULL DEFAULT 1;
drop table payment;
ALTER TABLE payment
MODIFY payment_amount DECIMAL(10,2);

ALTER TABLE payment
ADD CONSTRAINT chk_payment_amount CHECK (payment_amount > 0);

    
INSERT INTO student (student_id, student_full_name, student_email, student_phone, student_dob, gender) VALUES
('S0001', 'Le Hoang Nam', 'nam.le@example.com', '0901001001', '1995-01-01', 'Nam'),
('S0002', 'Nguyen Minh Chau', 'chau.nguyen@example.com', '0902002002', '1996-02-02', 'Nữ'),
('S0003', 'Pham Bao Anh', 'bao.pham@example.com', '0903003003', '1997-03-03', 'Nam'),
('S0004', 'Tran Kim Lien', 'lien.tran@example.com', '0904004004', '1998-04-04', 'Nữ'),
('S0005', 'Hoang Tien Dat', 'dat.hoang@example.com', '0905005005', '1999-05-05', 'Nam'),
('S0006', 'Vo Thi Mai', 'mai.vo@example.com', '0906006006', '2000-06-06', 'Nữ'),
('S0007', 'Doan Minh Tri', 'tri.doan@example.com', '0907007007', '2001-07-07', 'Nam'),
('S0008', 'Nguyen Thanh Ha', 'ha.nguyen@example.com', '0908008008', '2002-08-08', 'Nữ'),
('S0009', 'Trinh Bao Vy', 'vy.trinh@example.com', '0909009009', '2003-09-09', 'Nữ'),
('S0010', 'Bui Hoang Nam', 'nam.bui@example.com', '0910001010', '2004-10-10', 'Nam');
INSERT INTO course (course_id, course_name, category, start_date, end_date, fee) VALUES
('C001', 'Web Development', 'Programming', '2025-07-01', '2025-08-01', 120.0),
('C002', 'Data Analysis', 'Data Science', '2025-07-10', '2025-08-15', 150.0),
('C003', 'Basic Photoshop', 'Design', '2025-07-05', '2025-07-30', 90.0),
('C004', 'Intro to Marketing', 'Marketing', '2025-07-12', '2025-08-20', 110.0);
INSERT INTO enrollment (enrollment_id, student_id, course_id, enroll_date, enrollment_status, slot_count) VALUES
(1, 'S0001', 'C001', '2025-06-01', 'Confirmed', 1),
(2, 'S0002', 'C002', '2025-06-02', 'Pending', 2),
(3, 'S0003', 'C003', '2025-06-03', 'Cancelled', 3),
(4, 'S0004', 'C004', '2025-06-04', 'Confirmed', 1),
(5, 'S0005', 'C001', '2025-06-05', 'Pending', 2),
(6, 'S0006', 'C002', '2025-06-06', 'Cancelled', 3),
(7, 'S0007', 'C003', '2025-06-07', 'Confirmed', 1),
(8, 'S0008', 'C004', '2025-06-08', 'Pending', 2),
(9, 'S0009', 'C001', '2025-06-09', 'Cancelled', 3),
(10, 'S0010', 'C002', '2025-06-10', 'Confirmed', 1),
(11, 'S0001', 'C003', '2025-06-11', 'Pending', 2),
(12, 'S0002', 'C004', '2025-06-12', 'Cancelled', 3),
(13, 'S0003', 'C001', '2025-06-13', 'Confirmed', 1),
(14, 'S0004', 'C002', '2025-06-14', 'Pending', 2),
(15, 'S0005', 'C003', '2025-06-15', 'Cancelled', 3),
(16, 'S0006', 'C004', '2025-06-16', 'Confirmed', 1),
(17, 'S0007', 'C001', '2025-06-17', 'Pending', 2),
(18, 'S0008', 'C002', '2025-06-18', 'Cancelled', 3),
(19, 'S0009', 'C003', '2025-06-19', 'Confirmed', 1),
(20, 'S0010', 'C004', '2025-06-20', 'Pending', 2);
INSERT INTO payment (payment_id, enrollment_id, payment_method, payment_amount, payment_date, payment_status) VALUES
(1, 1, 'Credit Card', 120.0, '2025-06-01', 'Success'),
(2, 2, 'Bank Transfer', 150.0, '2025-06-02', 'Failed'),
(3, 3, 'e-wallet', 90.0, '2025-06-03', 'Pending'),
(4, 4, 'Credit Card', 110.0, '2025-06-04', 'Success'),
(5, 5, 'Cash', 120.0, '2025-06-05', 'Pending'),
(6, 6, 'e-wallet', 150.0, '2025-06-06', 'Success'),
(7, 7, 'Credit Card', 90.0, '2025-06-07', 'Failed'),
(8, 8, 'Bank Transfer', 110.0, '2025-06-08', 'Pending'),
(9, 9, 'Cash', 120.0, '2025-06-09', 'Success'),
(10, 10, 'Credit Card', 150.0, '2025-06-10', 'Pending');
UPDATE payment
SET payment_status = 'Success'
WHERE payment_amount > 0
  AND payment_method = 'Credit Card'
  AND payment_date < CURRENT_DATE;
  








