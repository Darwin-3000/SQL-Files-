USE medico;

-- Query 1: Show all patients
SELECT PatientID, FirstName, LastName, DOB, Gender
FROM patient;

-- Query 2: Show appointments with patient names
SELECT a.AppointmentID, p.FirstName, p.LastName, a.Date, a.Time, a.Reason, a.Status
FROM appointment a
JOIN patient p ON a.PatientID = p.PatientID
ORDER BY a.Date, a.Time;

-- Query 3: Show employees with department names
SELECT e.EmployeeID, e.FirstName, e.LastName, e.Role, d.DepartmentName
FROM employee e
LEFT JOIN department d ON e.DepartmentID = d.DepartmentID
ORDER BY e.EmployeeID;

-- Query 4: Count invoices by status
SELECT Status, COUNT(*) AS TotalInvoices
FROM invoice
GROUP BY Status;

-- Query 5: Show invoice totals with patient names
SELECT i.InvoiceID, p.FirstName, p.LastName, i.DateIssued, i.TotalAmount, i.Status
FROM invoice i
JOIN patient p ON i.PatientID = p.PatientID
ORDER BY i.TotalAmount DESC;
