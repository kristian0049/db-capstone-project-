--CREATE--
CREATE PROCEDURE LittleLemonDB.AddBooking(IN booking_id INT, IN customer_id INT, IN booking_date DATE, IN tableno INT, IN order_id INT)
BEGIN
	INSERT INTO Bookings (BookingID, CustomerID, Booked_date, Booked_Time, TableNo, OrderID)
	VALUES (booking_id, customer_id, booking_date, '12:00:00', tableno, order_id);
    SELECT 'New booking added' AS Confirmation;
END

--UPDATE--
CREATE PROCEDURE LittleLemonDB.UpdateBooking(IN booking_id INT, IN new_date DATE)
BEGIN
	UPDATE Bookings SET Booked_date = new_date WHERE BookingID = booking_id;
	SELECT CONCAT('Booking ', booking_id, ' updated') AS Confirmation;
END

--DELETE--
CREATE PROCEDURE LittleLemonDB.CancelBooking(IN booking_id INT)
BEGIN
	DELETE FROM Bookings WHERE BookingID = booking_id;
    SELECT CONCAT("Booking ", booking_id, " deleted");
END
