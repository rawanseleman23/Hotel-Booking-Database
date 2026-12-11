--View available rooms 
SELECT RoomID, RoomNumber, RoomType, PricePerNight, Capacity
FROM Rooms
WHERE Status = 'Available';
--View booking details 
SELECT
    B.BookingID,
    G.FirstName + ' ' + G.LastName AS GuestName, 
    R.RoomNumber,
    R.RoomType,
    B.BookingDate,
    B.CheckInDate,
    B.CheckOutDate,
    B.TotalPrice,
    B.Status
FROM
    Bookings B
JOIN
    Guests G ON B.GuestID = G.GuestID 
JOIN
    Rooms R ON B.RoomID = R.RoomID     
WHERE
    B.Status = 'Confirmed' 
ORDER BY
    B.CheckInDate;
--View total booking revenue 
SELECT 
    SUM(TotalPrice) AS TotalRevenue,
    COUNT(*)AS TotalBookings,
    AVG(DATEDIFF(DAY, BookingDate, CheckInDate)) AS AvgAdvanceDays 
FROM 
    Bookings
WHERE 
    Status IN ('Confirmed', 'Paid'); 

--View most requested rooms.
SELECT 
    R.RoomNumber,
    R.RoomType,
    COUNT(B.BookingID) AS TotalBookings,
    SUM(B.TotalPrice) AS TotalRevenue
FROM 
    Bookings B
JOIN 
    Rooms R ON B.RoomID = R.RoomID
GROUP BY 
    R.RoomNumber, R.RoomType 
ORDER BY
    TotalBookings DESC; 


--View staff by seniority 
SELECT FirstName + ' '+ LastName AS StaffName, Position, HireDate
FROM StaffTable
ORDER BY HireDate; 


--Check available rooms 
SELECT 
    R.RoomID,
    R.RoomNumber,
    R.PricePerNight,
    R.RoomType,
   R.Status
FROM 
    Rooms R
WHERE 
    R.Status = 'Available'
    AND R.RoomID NOT IN (    
        SELECT RoomID
        FROM Bookings  
        WHERE Status IN ('Confirmed', 'Paid')
        AND '2026-07-05'BETWEEN CheckInDate AND CheckOutDate 
            
    );

