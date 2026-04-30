use jhospital
SELECT p.patient_name, a.appointment_date
FROM Patient p
JOIN Appointment a ON p.patient_id = a.patient_id;


SELECT d.doctor_name, dep.department_name
FROM Doctor d
JOIN Department dep ON d.department_id = dep.department_id;


SELECT a.appointment_id, a.status, p.patient_name
FROM Appointment a
JOIN Patient p ON a.patient_id = p.patient_id;


SELECT a.appointment_id, d.doctor_name, a.status
FROM Appointment a
JOIN Doctor d ON a.doctor_id = d.doctor_id;


SELECT s.service_name, s.price, dep.department_name
FROM Service s
JOIN Department dep ON s.department_id = dep.department_id;


SELECT p.patient_name, a.appointment_date, a.status
FROM Appointment a
JOIN Patient p ON a.patient_id = p.patient_id
WHERE a.status = 'Completed';


SELECT d.doctor_name, dep.department_name
FROM Doctor d
JOIN Department dep ON d.department_id = dep.department_id
WHERE dep.department_name = 'Cardiology';


SELECT s.service_name, s.price
FROM Service s
WHERE s.price > 20;


SELECT p.patient_name, d.doctor_name, a.appointment_date
FROM Patient p
JOIN Appointment a ON p.patient_id = a.patient_id
JOIN Doctor d ON a.doctor_id = d.doctor_id;


SELECT p.patient_name, a.status, dep.department_name
FROM Patient p
JOIN Appointment a ON p.patient_id = a.patient_id
JOIN Doctor d ON a.doctor_id = d.doctor_id
JOIN Department dep ON d.department_id = dep.department_id;


SELECT p.patient_name, s.service_name, aps.quantity
FROM Patient p
JOIN Appointment a ON p.patient_id = a.patient_id
JOIN Appointment_Service aps ON a.appointment_id = aps.appointment_id
JOIN Service s ON aps.service_id = s.service_id;


SELECT p.patient_name, d.doctor_name, s.service_name, a.appointment_date
FROM Patient p
JOIN Appointment a ON p.patient_id = a.patient_id
JOIN Doctor d ON a.doctor_id = d.doctor_id
JOIN Appointment_Service aps ON a.appointment_id = aps.appointment_id
JOIN Service s ON aps.service_id = s.service_id;