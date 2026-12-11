INSERT INTO Guests (FirstName, LastName, Email, Phone, Address)
VALUES 
('Yousef', 'Ali', 'youssef.ali@mail.com', '01011122334', 'Cairo'),
('Mariam', 'Khalid', 'maryam.khalid@mail.com', '01255667788', 'Alex'),
('Ahmed', 'Hassan', 'ahmed.hassan@mail.com', '01199887766', 'Dubi');
INSERT INTO StaffTable (FirstName, LastName, Position, HireDate)
VALUES
('Maged', 'Reda', 'Manager', '2023-05-15'), 
('Sara', 'Fouad', 'Receptionist', '2024-01-20'), 
('Kareem', 'Sabry', 'Housekeeping', '2023-11-01');
INSERT INTO Rooms (RoomNumber, RoomType, Capacity, PricePerNight, Status)
VALUES 
('101', 'Single', 1, 950.00, 'Available'),  
('205', 'Double', 2, 1800.00, 'Available'), 
('301', 'Suite', 4, 4500.00, 'Available'),  
('302', 'Double', 2, 1500.00, 'Available');
INSERT INTO Bookings (GuestID,  RoomID,  CheckInDate,  CheckOutDate,  BookingDate,  TotalPrice,  Status)
VALUES 
(1, 1, '2025-02-17', '2025-02-22', '2025-01-10', 5000.00, 'Confirmed'),  
(2, 2, '2025-05-10', '2025-05-20','2025-04-01', 9764.00, 'Confirmed'), 
(3, 3, '2025-07-01', '2025-07-07', '2025-06-15', 7986.00, 'Confirmed'),  
