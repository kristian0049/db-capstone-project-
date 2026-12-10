CREATE DEFINER=`root`@`localhost` PROCEDURE `LittleLemonDB`.`AddValidBooking`(IN in_book_date DATE, IN in_tableno INT, IN in_customer INT, IN in_ord INT)
BEGIN
	DECLARE res VARCHAR(100);
	DECLARE counter INT;
	SELECT COUNT(BookingID) INTO counter FROM Bookings WHERE Booked_date = in_book_date && TableNo = in_tableno;
	START TRANSACTION;
	INSERT INTO Bookings (Booked_date, Booked_Time, TableNo, CustomerID, OrderID) VALUES (in_book_date, '12:15:00', in_tableno, in_customer, in_ord);
	IF counter > 0
	THEN
		SET res = CONCAT('Table ', in_tableno, ' is already booked - booking cancelled');
		ROLLBACK;
	ELSE
		SET res = CONCAT('Table ', in_tableno, ' is booked');
		COMMIT;
	END IF;
    SELECT res;
END
