
----------Function to Calculate Discount

CREATE OR REPLACE FUNCTION FN_DISCOUNT(
    p_amount NUMBER
)
RETURN NUMBER
IS
    v_discount NUMBER;
BEGIN
    IF p_amount >= 15000 THEN
        v_discount := p_amount * 0.15;   -- 15%
    ELSIF p_amount >= 5001 THEN
        v_discount := p_amount * 0.10;   -- 10%
    ELSE
        v_discount := p_amount * 0.05;   -- 5%
    END IF;

    RETURN v_discount;
END;
/


---Function to calculate Tax
CREATE OR REPLACE FUNCTION FN_TAX(
    p_amount NUMBER
)
RETURN NUMBER
IS
BEGIN
    RETURN p_amount * 0.05;   -- 5% GST
END;
/
