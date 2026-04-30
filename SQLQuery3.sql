use jhospital
CREATE TABLE Department (
    department_id INT PRIMARY KEY,
    department_name NVARCHAR(100)
);

CREATE TABLE Patient (
    patient_id INT PRIMARY KEY,
    patient_name NVARCHAR(100)
);

CREATE TABLE Doctor (
    doctor_id INT PRIMARY KEY,
    doctor_name NVARCHAR(100),
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES Department(department_id)
);

CREATE TABLE Appointment (
    appointment_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    status NVARCHAR(50),
    FOREIGN KEY (patient_id) REFERENCES Patient(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctor(doctor_id)
);

CREATE TABLE Service (
    service_id INT PRIMARY KEY,
    service_name NVARCHAR(100),
    price DECIMAL(10,2),
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES Department(department_id)
);

CREATE TABLE Appointment_Service (
    appointment_id INT,
    service_id INT,
    quantity INT,
    PRIMARY KEY (appointment_id, service_id),
    FOREIGN KEY (appointment_id) REFERENCES Appointment(appointment_id),
    FOREIGN KEY (service_id) REFERENCES Service(service_id)
);