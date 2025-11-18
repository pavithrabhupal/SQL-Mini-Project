
---------------Triggers to reduce stock

CREATE OR REPLACE TRIGGER trg_reduce_stock
BEFORE INSERT ON Order_Items
FOR EACH ROW
DECLARE
    v_stock NUMBER;
BEGIN
    -- Get current stock
    SELECT stock INTO v_stock
    FROM Products
    WHERE product_id = :NEW.product_id;

    -- Check if enough stock exists
    IF v_stock < :NEW.quantity THEN
        RAISE_APPLICATION_ERROR(-20001, 'Not enough stock available!');
    END IF;

    -- Reduce stock
    UPDATE Products
    SET stock = stock - :NEW.quantity
    WHERE product_id = :NEW.product_id;
END;
/


---------------Triggers to restore stock

CREATE OR REPLACE TRIGGER trg_restore_stock
AFTER DELETE ON Order_Items
FOR EACH ROW
BEGIN
    -- Add stock back
    UPDATE Products
    SET stock = stock + :OLD.quantity
    WHERE product_id = :OLD.product_id;
END;
/