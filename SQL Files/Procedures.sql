
--------------------Procedure to place order

CREATE OR REPLACE PROCEDURE place_order(
    p_customer_id NUMBER,
    p_product_id  NUMBER,
    p_qty         NUMBER
)
IS
    v_price        NUMBER;
    v_subtotal     NUMBER;
    v_discount     NUMBER;
    v_tax          NUMBER;
    v_total        NUMBER;

    v_order_id     NUMBER;
    v_order_item   NUMBER;
BEGIN
    -- Generate IDs from sequences
    v_order_id   := seq_order_id.NEXTVAL;
    v_order_item := seq_order_item_id.NEXTVAL;

    -- 1. Get product price
    SELECT price INTO v_price
    FROM products
    WHERE product_id = p_product_id;

    -- 2. Calculate totals
    v_subtotal := v_price * p_qty;
    v_discount := fn_discount(v_subtotal);
    v_tax      := fn_tax(v_subtotal - v_discount);
    v_total    := v_subtotal - v_discount + v_tax;

    -- 3. Insert into Orders
    INSERT INTO Orders(order_id, customer_id, order_amount, order_date)
    VALUES (v_order_id, p_customer_id, v_total, SYSTIMESTAMP);

    -- 4. Insert into Order_Items
    INSERT INTO Order_Items(order_item_id, order_id, product_id, quantity)
    VALUES (v_order_item, v_order_id, p_product_id, p_qty);

    -- 5. Output
    DBMS_OUTPUT.PUT_LINE('Order placed successfully!');
    DBMS_OUTPUT.PUT_LINE('Generated Order ID: ' || v_order_id);
    DBMS_OUTPUT.PUT_LINE('Subtotal: ' || v_subtotal);
    DBMS_OUTPUT.PUT_LINE('Discount: ' || v_discount);
    DBMS_OUTPUT.PUT_LINE('Tax: ' || v_tax);
    DBMS_OUTPUT.PUT_LINE('Total Payable: ' || v_total);

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Error: Invalid Customer_ID or Product_ID!');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/

----------------Procedure to Cancel Order

CREATE OR REPLACE PROCEDURE cancel_order(
    p_order_id NUMBER
)
IS
    v_exists NUMBER;
BEGIN
    -- 1. Check if order exists
    SELECT COUNT(*) INTO v_exists
    FROM Orders
    WHERE order_id = p_order_id;

    IF v_exists = 0 THEN
        DBMS_OUTPUT.PUT_LINE('Error: Order ID ' || p_order_id || ' does not exist.');
        RETURN;
    END IF;

    -- 2. Delete order items (stock restore trigger will run automatically)
    DELETE FROM Order_Items
    WHERE order_id = p_order_id;

    -- 3. Delete the order
    DELETE FROM Orders
    WHERE order_id = p_order_id;

    -- 4. Confirmation
    DBMS_OUTPUT.PUT_LINE('Order ' || p_order_id || ' cancelled successfully.');
    DBMS_OUTPUT.PUT_LINE('Stock restored for all items in the order.');

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Unexpected Error: ' || SQLERRM);
END;
/