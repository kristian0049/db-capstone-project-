CREATE PROCEDURE LittleLemonDB.CheckBooking(IN in_date DATE, IN in_tableno INT)
BEGIN
	DECLARE res VARCHAR(100);
	DECLARE counter INT;
	SELECT COUNT(BookingID) INTO counter FROM Bookings WHERE Booked_date = in_date && TableNo = in_tableno;
	IF counter > 0
	THEN
		SET res = CONCAT('Table ', in_tableno, ' is already booked');
	ELSE
		SET res = CONCAT('Table ', in_tableno, ' is free');
	END IF;
    SELECT res;
END
