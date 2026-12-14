-- Upcoming booked slots
SELECT d.name,a.slot,p.alias FROM appointments a JOIN doctors d ON d.id=a.doctor_id JOIN patients p ON p.id=a.patient_id WHERE a.status='booked' ORDER BY a.slot;

-- Appointment counts
SELECT status,COUNT(*) FROM appointments GROUP BY status ORDER BY status;

-- Doctor completed totals
SELECT d.name,COUNT(a.id) FROM doctors d LEFT JOIN appointments a ON a.doctor_id=d.id AND a.status='completed' GROUP BY d.id ORDER BY d.id;
