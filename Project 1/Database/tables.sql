CREATE TABLE ces.students (
    student_id SERIAL PRIMARY KEY,
    index_number VARCHAR(20) UNIQUE NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    gender VARCHAR(10),
    date_of_birth DATE,
    phone_number VARCHAR(20),
    email VARCHAR(100) UNIQUE,
    address TEXT,
    level VARCHAR(10),
    programme VARCHAR(100)
);

CREATE TABLE ces.fees (
    fee_id SERIAL PRIMARY KEY,
    academic_year VARCHAR(20),
    semester VARCHAR(20),
    total_fee NUMERIC(10,2) NOT NULL
);

CREATE TABLE ces.student_fee_payments (
    payment_id SERIAL PRIMARY KEY,
    student_id INT NOT NULL,
    fee_id INT NOT NULL,
    amount_paid NUMERIC(10,2) NOT NULL,
    payment_date DATE,

    CONSTRAINT fk_student_payment
        FOREIGN KEY(student_id)
        REFERENCES ces.students(student_id),

    CONSTRAINT fk_fee_payment
        FOREIGN KEY(fee_id)
        REFERENCES ces.fees(fee_id)
);

CREATE TABLE ces.courses (
    course_id SERIAL PRIMARY KEY,
    course_code VARCHAR(20) UNIQUE NOT NULL,
    course_name VARCHAR(100) NOT NULL,
    credit_hours INT
);

CREATE TABLE ces.course_enrollment (
    enrollment_id SERIAL PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    academic_year VARCHAR(20),
    semester VARCHAR(20),

    CONSTRAINT fk_student_enrollment
        FOREIGN KEY(student_id)
        REFERENCES ces.students(student_id),

    CONSTRAINT fk_course_enrollment
        FOREIGN KEY(course_id)
        REFERENCES ces.courses(course_id)
);

CREATE TABLE ces.lecturers (
    lecturer_id SERIAL PRIMARY KEY,
    lecturer_name VARCHAR(100) NOT NULL,
    title VARCHAR(20)
);

CREATE TABLE ces.teaching_assistants (
    ta_id SERIAL PRIMARY KEY,
    ta_name VARCHAR(100) NOT NULL
);

CREATE TABLE ces.lecturer_course_assignment (
    assignment_id SERIAL PRIMARY KEY,
    lecturer_id INT NOT NULL,
    course_id INT NOT NULL,

    CONSTRAINT fk_assignment_lecturer
        FOREIGN KEY(lecturer_id)
        REFERENCES ces.lecturers(lecturer_id),

    CONSTRAINT fk_assignment_course
        FOREIGN KEY(course_id)
        REFERENCES ces.courses(course_id)
);

CREATE TABLE ces.lecturer_ta_assignment (
    assignment_id SERIAL PRIMARY KEY,
    lecturer_id INT NOT NULL,
    ta_id INT NOT NULL,

    CONSTRAINT fk_ta_lecturer
        FOREIGN KEY(lecturer_id)
        REFERENCES ces.lecturers(lecturer_id),

    CONSTRAINT fk_ta_assignment
        FOREIGN KEY(ta_id)
        REFERENCES ces.teaching_assistants(ta_id)
);