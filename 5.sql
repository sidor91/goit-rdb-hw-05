-- Спочатку видаляємо функцію, якщо вона існує
DROP FUNCTION IF EXISTS divide_numbers;

-- Створюємо функцію
CREATE FUNCTION divide_numbers(a FLOAT, b FLOAT)
RETURNS FLOAT
AS $$
BEGIN
    -- Перевірка на ділення на нуль
    IF b = 0 THEN
        RETURN NULL;
    END IF;
    RETURN a / b;
END;
$$ LANGUAGE plpgsql;

-- Використання функції на таблиці order_details
SELECT
    id,
    quantity,
    divide_numbers(quantity, 2.5) AS divided_quantity
FROM order_details;