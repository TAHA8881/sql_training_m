-- ПРАКТИЧЕСКИЕ ЗАДАНИЯ: вписывайте запросы после условий.
-- Сначала выполните sql_practice_postgresql.sql в БД sql_practice.
-- Тема 7: создайте product_reviews прежде чем решать темы 8, 21, 23, 24.

SET search_path TO training_shop, public;


-- ===========================================================================
-- Тема 1. Первое знакомство: `SELECT`, `FROM`, выбор столбцов
-- ===========================================================================

-- 1. Выведите все столбцы таблицы `branches`.
-- Запрос:
SELECT *
FROM branches

-- 2. Выведите только названия и цены товаров из `products`.
-- Запрос:
SELECT product_name, list_price
FROM products

-- 3. Выведите ФИО, email и город всех клиентов.
-- Запрос:
SELECT full_name, email, city
FROM customers

-- 4. Выведите названия и страны поставщиков.
-- Запрос:
SELECT supplier_name, country
FROM suppliers

-- 5. Выведите идентификатор, дату и статус каждого заказа.
-- Запрос:
SELECT order_id, order_date, status
FROM orders

-- 6. Переименуйте в результате `product_name` в `name`, а `list_price` в `price` (с помощью `AS`).
-- Запрос:
SELECT product_name AS name, list_price AS price
FROM products

-- 7. Получите список всех полей таблицы `employees` и объясните, чем `employee_id` отличается от `manager_id`.
-- Запрос:
SELECT *
FROM employees

---employee_id` - id сотрудника отличается от `manager_id` id мэнэджера

-- ===========================================================================+
-- Тема 2. Фильтрация: `WHERE`, сравнения, `AND`, `OR`, `NOT`
-- ===========================================================================

-- 1. Найдите товары дороже 20 000 рублей.
-- Запрос:
SELECT *
FROM products
WHERE list_price > 20000

-- 2. Найдите клиентов из Москвы.
-- Запрос:
SELECT *
FROM customers
WHERE city = 'Москва'

-- 3. Найдите все заказы со статусом `cancelled`.
-- Запрос:
SELECT *
FROM orders
WHERE status = 'cancelled'

-- 4. Найдите товары с ценой от 1 000 до 5 000 рублей включительно, используя `BETWEEN`.
-- Запрос:
SELECT *
FROM products
WHERE  list_price BETWEEN 1000 AND 5000

-- 5. Найдите заказы со статусами `new`, `paid` или `shipped` через `IN`.
-- Запрос:
SELECT *
FROM orders
WHERE  status IN ('new', 'paid', 'shipped')

-- 6. Найдите товары, в названии которых есть `Ноутбуки` (`LIKE` / `ILIKE`).
-- Запрос:
SELECT *
FROM products
WHERE product_name LIKE 'Ноутбуки'

-- 7. Найдите клиентов, у которых отсутствует телефон.
-- Запрос:
SELECT *
FROM customers
WHERE phone IS NULL

-- 8. Найдите активных сотрудников с зарплатой больше 70 000 рублей./
-- Запрос:
SELECT *
FROM employees
WHERE salary > 70000 AND is_active = 'true'

-- 9. Найдите заказы с курьерской доставкой и без промокода.
-- Запрос:
SELECT *
FROM orders
WHERE delivery_type = 'courier' AND coupon_code IS NULL

-- 10. Найдите клиентов из Москвы или Казани, исключив неактивные аккаунты. Правильно расставьте скобки в условии.
-- Запрос:
SELECT *
FROM customers
WHERE city = 'Москва' OR city = 'Казань' AND NOT is_active = 'true'

-- ===========================================================================
-- Тема 3. Уникальные значения, сортировка, первые строки: `DISTINCT`, `ORDER BY`, `LIMIT`, `OFFSET`
-- ===========================================================================

-- 1. Получите список уникальных городов клиентов, без пустых значений.
-- Запрос:
SELECT DISTINCT city
FROM customers
WHERE city IS NOT NULL

-- 2. Выведите 10 самых дорогих товаров.
-- Запрос:
SELECT *
FROM products
ORDER BY list_price DESC
LIMIT 10

-- 3. Выведите 10 самых дешёвых товаров, сначала более дешёвые; при равной цене сортируйте по названию.
-- Запрос:
SELECT *
FROM products
ORDER BY list_price ASC, product_name ASC
LIMIT 10

-- 4. Выведите 5 последних заказов по `order_date`.
-- Запрос:
SELECT *
FROM orders
ORDER BY order_date DESC
LIMIT 5 

-- 5. Получите 10 клиентов, зарегистрированных раньше остальных.
-- Запрос:
SELECT *
FROM customers
ORDER BY registered_at ASC
LIMIT 10

-- 6. Выведите вторую страницу каталога товаров: 10 товаров на странице; порядок по `product_id`.
-- Запрос:
SELECT *
FROM products
ORDER BY product_id ASC
LIMIT 10 OFFSET 10

-- 7. Получите уникальные пары «статус заказа — тип доставки».
-- Запрос:
SELECT DISTINCT status, delivery_type
FROM orders

-- 8. Выведите поставщиков по убыванию рейтинга, размещая `NULL` в конце (`NULLS LAST`).
-- Запрос:
SELECT supplier_name, rating
FROM suppliers
ORDER BY rating

-- ===========================================================================
-- Тема 4. Вычисляемые столбцы, типы и арифметика
-- ===========================================================================

-- 1. Выведите название товара и цену после гипотетической скидки 10% (`discounted_price`).
-- Запрос:
SELECT product_name, list_price*0.9 AS discounted_price
FROM products

-- 2. Выведите название, цену, себестоимость и разницу между ними (`margin_amount`).
-- Запрос:
SELECT product_name, list_price, cost_price, list_price-cost_price AS margin_amount
FROM products

-- 3. Рассчитайте процент наценки относительно себестоимости. Округлите до двух знаков (`ROUND`).
-- Запрос:
SELECT product_name, list_price, cost_price, ROUND((list_price-cost_price)/cost_price*100) AS amount
FROM products

-- 4. Выведите `order_id`, `quantity`, `unit_price` и сумму строки заказа **до** скидки.
-- Запрос:
SELECT order_id, quantity, unit_price,(quantity*unit_price) AS total_price
FROM order_items

-- 5. Рассчитайте сумму строки заказа **после** скидки в `order_items`.
-- Запрос:
SELECT (unit_price*quantity*(1-discount_pct/100)) AS after_discount_price
FROM order_items

-- 6. Выведите сотрудника и его годовой оклад (`salary * 12`).
-- Запрос:
SELECT *, salary * 12 AS oclad
FROM employees

-- 7. Получите свободный для продажи остаток: `quantity - reserved_qty`.
-- Запрос:
SELECT quantity - reserved_qty AS leftovers
FROM stocks


-- 8. Продемонстрируйте разницу между целочисленным делением и делением с десятичной дробью на одном примере.
-- Запрос:
SELECT 6/2 AS first_count
------------------------
SELECT 6/2.0 AS first_count

-- ===========================================================================
-- Тема 5. Агрегатные функции: `COUNT`, `SUM`, `AVG`, `MIN`, `MAX`
-- ===========================================================================

-- 1. Посчитайте общее количество клиентов.
-- Запрос:
SELECT COUNT(customer_id) AS count_customer
FROM customers

-- 2. Посчитайте число активных товаров.
-- Запрос:
SELECT COUNT(is_active) AS count_active
FROM products
WHERE is_active = 'true'

-- 3. Найдите минимальную, максимальную и среднюю цену товара в одном запросе.
-- Запрос:
SELECT
MIN(list_price) AS min_count,
MAX(list_price) AS max_count,
AVG(list_price) AS avg_count
FROM products

-- 4. Найдите общую сумму `quantity` на всех складских остатках.
-- Запрос:
SELECT
SUM(quantity) AS quantity_count
FROM stocks

-- 5. Найдите количество заказов со статусом `completed`.
-- Запрос:
SELECT
COUNT(*) AS orders_count
FROM orders
WHERE status = 'completed'

-- 6. Вычислите среднюю зарплату сотрудников.
-- Запрос:
SELECT
ROUND(AVG(salary), 2) AS salary_count
FROM employees

-- 7. Сравните `COUNT(*)` и `COUNT(phone)` для `customers`. Почему значения различаются?
-- Запрос:
SELECT
COUNT(*) AS customers_count,
COUNT(phone) AS phone_count
FROM customers

#одно считает все строчки, другое заполненные строчки

-- 8. Вычислите общую сумму **успешных** платежей, исключив `failed` и `refunded`.
-- Запрос:
SELECT
SUM(amount) AS customers_count
FROM payments
WHERE status <> 'failed' OR status <>'refunded'

-- ===========================================================================
-- Тема 6. Группировка: `GROUP BY`, `HAVING`, `FILTER`
-- ===========================================================================

-- 1. Подсчитайте количество клиентов по городам; отдельно подумайте, куда попадает `NULL`.
-- Запрос:
SELECT city, COUNT(full_name) AS full_name_count
FROM customers
GROUP BY city

-- 2. Подсчитайте заказы по каждому статусу.
-- Запрос:
SELECT status, COUNT(status) AS status_count
FROM orders
GROUP BY status

-- 3. Найдите число товаров в каждой категории по `category_id`.
-- Запрос:
SELECT category_id, COUNT(product_name) AS product_name_count
FROM products
GROUP BY category_id

-- 4. Найдите среднюю зарплату по `branch_id`.
-- Запрос:
SELECT branch_id, AVG(salary) AS salary_count
FROM employees
GROUP BY branch_id

-- 5. Найдите филиалы, в которых работает более 5 сотрудников (`HAVING`).
-- Запрос:
SELECT branch_id
FROM employees
GROUP BY branch_id
HAVING COUNT(first_name)>5

-- 6. Выведите количество заказов по каждому месяцу (`date_trunc('month', order_date)`).
-- Запрос:
SELECT DATE_TRUNC('month', order_date), COUNT(*)
FROM orders
GROUP BY DATE_TRUNC('month', order_date)
ORDER BY DATE_TRUNC('month', order_date)

-- 7. Найдите клиентов, у которых более 10 заказов.
-- Запрос:
SELECT customer_id, COUNT(order_id)>10 AS count_order_id
FROM orders
GROUP BY customer_id
ORDER BY count_order_id

-- 8. Выведите по каждому `order_id` количество различных товаров и суммарное количество единиц товаров.
-- Запрос:
SELECT order_id, COUNT(product_id) AS count_product_id, COUNT(quantity) AS count_quantity
FROM order_items
GROUP BY order_id
ORDER BY order_id

-- 9. Подсчитайте для каждого способа оплаты число успешных и неуспешных платежей в отдельных столбцах (`COUNT(*) FILTER (WHERE ...)`).
-- Запрос:
SELECT method,
COUNT(*) FILTER (WHERE status='succeeded') AS count_succeeded,
COUNT(*) FILTER (WHERE status='failed') AS count_failed
FROM payments
GROUP BY method
ORDER BY method

-- ===========================================================================
-- Тема 7. Проектирование таблиц: `CREATE TABLE`, `ALTER TABLE`, ограничения
-- ===========================================================================

-- 1. Создайте `product_reviews` с полями: `review_id` (тип `BIGINT`, автоматически увеличивается, первичный ключ), `customer_id` (`INTEGER`), `product_id` (`INTEGER`), `rating` (`SMALLINT`), `review_text` (`TEXT`), `created_at` (`TIMESTAMP`). Пока не добавляйте внешние ключи, `UNIQUE` и `CHECK`.
-- Запрос:
CREATE TABLE product_reviews (
review_id BIGINT GENERATED BY DEFAULT AS IDENTITY PRIMARY KEY,
customer_id INTEGER,
product_id INTEGER,
rating SMALLINT,
review_text TEXT,
created_at TIMESTAMP
);

-- 2. Через `ALTER TABLE` задайте `NOT NULL` для `customer_id`, `product_id`, `rating`, `created_at`.
-- Запрос:
ALTER TABLE product_reviews
ALTER COLUMN customer_id SET NOT NULL,
ALTER COLUMN product_id SET NOT NULL,
ALTER COLUMN rating SET NOT NULL,
ALTER COLUMN created_at SET NOT NULL;

-- 3. Установите значение по умолчанию `CURRENT_TIMESTAMP` для `created_at`.
-- Запрос:
ALTER TABLE product_reviews
ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;

-- 4. Добавьте поле `is_published BOOLEAN NOT NULL DEFAULT TRUE`.
-- Запрос:
ALTER TABLE product_reviews
ADD COLUMN is_published BOOLEAN NOT NULL DEFAULT TRUE;

-- 5. Добавьте **два внешних ключа**: `customer_id → customers(customer_id)` и `product_id → products(product_id)`.
-- Запрос:
ALTER TABLE product_reviews
ADD CONSTRAINT fk_customer_id FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
ADD CONSTRAINT fk_product_id FOREIGN KEY (product_id) REFERENCES products(product_id);


-- 6. Добавьте ограничение `CHECK`, разрешающее рейтинг только от 1 до 5 включительно.
-- Запрос:
ALTER TABLE product_reviews
ADD CONSTRAINT rating CHECK (rating BETWEEN 1 AND 5)

-- 7. Добавьте составное ограничение `UNIQUE(customer_id, product_id)`: один клиент — не более одного отзыва на конкретный товар.
-- Запрос:
ALTER TABLE product_reviews
ADD CONSTRAINT unique_customer_product UNIQUE(customer_id, product_id)

-- 8. Переименуйте столбец `review_text` в **`comment_text`**.
-- Запрос:
ALTER TABLE product_reviews
RENAME COLUMN review_text TO comment_text

-- 9. Добавьте проверку: если `comment_text` не `NULL`, его длина **после `TRIM`** не меньше 10 символов.
-- Запрос:
ALTER TABLE product_reviews
ADD CONSTRAINT chk_comment_text CHECK (comment_text IS NULL OR LENGTH(TRIM(comment_text)) >= 10);

-- 10. Найдите в системных представлениях PostgreSQL ограничения и столбцы созданной таблицы. Укажите, какие ограничения защищают данные, а какие связывают таблицы.
-- Запрос:
SELECT 
    conname,
    contype,
    pg_get_constraintdef (oid)
FROM 
    pg_constraint
WHERE 
    conrelid = 'product_reviews'::regclass;

-- 11. Создайте временную тренировочную таблицу `ddl_sandbox` с двумя полями; добавьте поле, 
-- измените его тип, удалите одно поле, переименуйте таблицу и удалите её. Основную `product_reviews` не удаляйте.
-- Запрос:
CREATE TEMPORARY TABLE ddl_sandbox (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50)
);

ALTER TABLE ddl_sandbox
ADD COLUMN last_name TEXT;

ALTER TABLE ddl_sandbox
ALTER COLUMN last_name TYPE VARCHAR(50);

ALTER TABLE ddl_sandbox
DROP COLUMN last_name;

ALTER TABLE ddl_sandbox RENAME TO ddl_sandbox_2;

DROP TABLE ddl_sandbox_2;

-- ===========================================================================
-- Тема 8. Изменение данных: `INSERT`, `UPDATE`, `DELETE`, `RETURNING`
-- ===========================================================================

-- 1. Добавьте один отзыв: клиент 1, товар 1, рейтинг 5, комментарий «Отличное качество товара».
-- Запрос:
INSERT INTO product_reviews(customer_id, product_id, rating, comment_text)
VALUES (1, 1, 5, 'Отличное качество товара')

-- 2. Добавьте одной командой ещё 7 отзывов от клиентов 2–8 на товары 2–8 соответственно. Используйте разные оценки от 1 до 5.
-- Запрос:
INSERT INTO product_reviews(customer_id, product_id, rating, comment_text)
VALUES
(2, 2, 1, 'Плохое качество товара'),
(3, 3, 3, 'Нормальное качество товара'),
(4, 4, 5, 'Отличное качество товара'),
(5, 5, 4, 'Хорошее качество товара'),
(6, 6, 5, 'Отличное качество товара'),
(7, 7, 5, 'Отличное качество товара'),
(8, 8, 5, 'Отличное качество товара')

-- 3. Добавьте отзыв без `created_at` и `is_published` и проверьте значения по умолчанию (используйте новую пару клиент–товар).
-- Запрос:
--created_at по умолчанию время, в которое он был записан, is_published по умолчанию true

-- 4. Измените рейтинг отзыва клиента 1 на 4.
-- Запрос:
UPDATE product_reviews 
SET rating = 4
WHERE rating = 1;

-- 5. Сделайте отзыв клиента 2 неопубликованным (`is_published = FALSE`).
-- Запрос:
UPDATE product_reviews 
SET is_published = FALSE
WHERE customer_id = 2;

-- 6. Обновите сразу несколько отзывов: увеличьте рейтинг на 1 только там, где рейтинг меньше 5.
-- Запрос:
UPDATE product_reviews 
SET rating = rating + 1
WHERE rating < 5;

-- 7. Удалите отзыв клиента 8; выведите удалённую запись с помощью `RETURNING`.
-- Запрос:
DELETE FROM product_reviews
WHERE customer_id = 8
RETURNING *;

-- 8. Попробуйте вставить рейтинг 6 и объясните причину ошибки.
-- Запрос:
INSERT INTO product_reviews(rating)
VALUES (6)

Ошибочная строка содержит (10, null, null, 6, null, 2026-11-10 13:52:19.559792, t). 

ОШИБКА:  значение NULL в столбце "customer_id" отношения "product_reviews" нарушает ограничение NOT NULL
SQL state: 23502
Detail: Ошибочная строка содержит (10, null, null, 6, null, 2026-11-10 13:52:19.559792, t).

-- 9. Попробуйте повторно добавить отзыв клиента 1 на товар 1 и объясните работу `UNIQUE`.
-- Запрос:
INSERT INTO product_reviews(customer_id, product_id)
VALUES (1, 1)

ERROR:  значение NULL в столбце "rating" отношения "product_reviews" нарушает ограничение NOT NULL
Ошибочная строка содержит (11, 1, 1, null, null, 2026-11-10 13:54:02.321707, t). 

ОШИБКА:  значение NULL в столбце "rating" отношения "product_reviews" нарушает ограничение NOT NULL
SQL state: 23502
Detail: Ошибочная строка содержит (11, 1, 1, null, null, 2026-11-10 13:54:02.321707, t).

-- 10. Попробуйте сослаться на несуществующий товар и объясните работу внешнего ключа.
-- Запрос:

SET search_path TO training_shop, public;

INSERT INTO product_reviews(customer_id, product_id, rating, comment_text)
VALUES
(2, 0, 1, 'Плохое качество товара')

ERROR:  INSERT или UPDATE в таблице "product_reviews" нарушает ограничение внешнего ключа "fk_product_id"
Ключ (product_id)=(0) отсутствует в таблице "products". 

ОШИБКА:  INSERT или UPDATE в таблице "product_reviews" нарушает ограничение внешнего ключа "fk_product_id"
SQL state: 23503
Detail: Ключ (product_id)=(0) отсутствует в таблице "products".

-- ===========================================================================
-- Тема 9. Соединение двух таблиц: `INNER JOIN`, `LEFT JOIN`
-- ===========================================================================

-- 1. Выведите заказ и ФИО клиента, который его оформил.
-- Запрос:
SELECT customers.full_name, orders.order_id 
FROM customers
INNER JOIN orders ON customers.customer_id = orders.customer_id

-- 2. Выведите товар и название его категории.
-- Запрос:
SELECT products.product_id, categories.category_name
FROM products
LEFT JOIN categories ON products.category_id = categories.category_id

-- 3. Выведите сотрудника и название его филиала.
-- Запрос:
SELECT employees.employee_id, branches.branch_name
FROM employees
LEFT JOIN branches ON employees.branch_id = branches.branch_id

-- 4. Выведите заказ и сумму каждого связанного с ним платежа; учитывайте, что платежей может быть больше одного.
-- Запрос:
SELECT orders.order_id, payments.amount
FROM orders
LEFT JOIN payments ON orders.order_id = payments.order_id

-- 5. Выведите **всех** клиентов и число их заказов, включая клиентов с нулём заказов.
-- Запрос:
SELECT customers.customer_id, customers.full_name, COUNT(orders.order_id) AS order_count
FROM customers
LEFT JOIN orders ON customers.customer_id = orders.customer_id
GROUP BY customers.customer_id, customers.full_name
ORDER BY order_count DESC;

-- 6. Найдите клиентов, которые ни разу не оформляли заказ (`LEFT JOIN ... IS NULL`).
-- Запрос:
SELECT customers.customer_id, orders.order_id
FROM customers
LEFT JOIN orders ON customers.customer_id = orders.customer_id
WHERE orders.order_id IS NULL

-- 7. Выведите **все** товары и имеющиеся остатки в филиале 1, включая товары без записи об остатке в этом филиале.
-- Запрос:
SELECT stocks.product_id, branches.branch_id
FROM stocks
LEFT JOIN branches ON stocks.branch_id = branches.branch_id
WHERE branches.branch_id = 1 OR branches.branch_id IS NULL
ORDER BY stocks.product_id ASC

-- 8. Выведите **все** заказы и номера отправлений, включая заказы без отправлений.
-- Запрос:
SELECT orders.order_id, shipments.tracking_number
FROM orders
LEFT JOIN shipments ON orders.order_id = shipments.order_id

-- 9. Покажите все категории, в том числе категории без товаров непосредственно в этой категории.
-- Запрос:
SELECT categories.category_id, products.product_id
FROM categories
LEFT JOIN products ON categories.category_id = products.category_id


-- ===========================================================================
-- Тема 10. Несколько `JOIN`, составные ключи и связи с самой собой
-- ===========================================================================

-- 1. Выведите заказ, клиента, филиал и ответственного сотрудника. Сохраните заказы без сотрудника.
-- Запрос:
SELECT o.order_id, c.full_name, b.branch_name, e.first_name
FROM orders o
LEFT JOIN customers c ON o.customer_id = c.customer_id
LEFT JOIN branches b ON o.branch_id = b.branch_id
LEFT JOIN employees e ON o.employee_id = e.employee_id
WHERE e.employee_id IS NULL

-- 2. Выведите товар, его категорию и поставщика.
-- Запрос:
SELECT p.product_name, c.category_name, s.supplier_name
FROM products p
LEFT JOIN categories c ON c.category_id = p.category_id
LEFT JOIN suppliers s ON p.supplier_id = s.supplier_id

-- 3. Выведите каждую позицию заказа с названием товара, количеством, ценой и ФИО клиента.
-- Запрос:
SELECT oi.product_id, p.product_name, oi.quantity, oi.unit_price, c.full_name
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN orders o ON o.order_id = o.order_id
JOIN customers c ON o.customer_id = c.customer_id

-- 4. Покажите товар, филиал и свободный остаток для всех реально существующих складских записей.
-- Запрос:

SELECT p.product_name, b.branch_name, s.quantity
FROM stocks s
LEFT JOIN products p ON p.product_id = s.product_id
LEFT JOIN branches b ON s.branch_id = b.branch_id
WHERE s.quantity > 0
ORDER by s.quantity ASC

-- 5. Выведите каждого сотрудника и ФИО его руководителя (включая руководителей филиалов без начальника).
-- Запрос:
SELECT e.first_name, e.last_name, m.first_name, m.last_name
FROM employees e
LEFT JOIN employees m ON m.employee_id = e.manager_id
ORDER BY e.first_name

-- 6. Выведите клиента и имя пригласившего его клиента, когда `referred_by` заполнено.
-- Запрос:
SELECT c.full_name, r.full_name
FROM customers c
LEFT JOIN customers r ON r.referred_by  = c.customer_id
WHERE r.full_name is not NULL
ORDER BY c.full_name

-- 7. Соедините `returns` с `order_items` **по двум полям** (`order_id`, `product_id`). Выведите цену возвращённой позиции.
-- Запрос:
SELECT r.product_id, oi.unit_price
FROM returns r
INNER JOIN order_items oi ON r.order_id = oi.order_id AND r.product_id = oi.product_id

-- 8. Найдите по каждому филиалу суммарное число проданных единиц товара по завершённым заказам.
-- Запрос:
SELECT b.branch_id, SUM(oi.quantity) AS total_quantity
FROM branches b
INNER JOIN orders o ON b.branch_id = o.branch_id
INNER JOIN order_items oi ON oi.order_id = o.order_id
WHERE o.order_id IN (
    SELECT order_id
    FROM orders
    GROUP BY order_id
)
GROUP BY b.branch_id
ORDER BY b.branch_id

-- 9. Проверьте, почему соединение заказов с `order_items` **и** `payments` без предварительной агрегации может завышать суммы. Продемонстрируйте и исправьте ошибку.
-- Запрос:

SELECT b.branch_id, SUM(oi.quantity)
FROM branches b
INNER JOIN orders o ON b.branch_id = o.branch_id
INNER JOIN order_items oi ON oi.order_id = o.order_id
GROUP by b.branch_id
ORDER BY b.branch_id
--когда агрегатная функция (SUM) применяется к данным, уже прошедшим через JOIN, результат может оказаться завышенным

-- ===========================================================================
-- Тема 11. Подзапросы: скалярные, `IN`, `EXISTS`, коррелированные
-- ===========================================================================

-- 1. Найдите товары дороже средней цены по всему каталогу.
-- Запрос:
SELECT product_name, list_price
FROM products
WHERE list_price > (SELECT AVG(list_price) FROM products)

-- 2. Найдите сотрудников с зарплатой выше средней по компании.
-- Запрос:
SELECT first_name, last_name, salary
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees)

-- 3. Найдите товары самого дорогого ценового сегмента: цена равна максимальной цене.
-- Запрос:
SELECT product_name, list_price
FROM products
WHERE list_price = (SELECT MAX(list_price) FROM products)

-- 4. Найдите покупателей, совершивших хотя бы один `completed`-заказ (`EXISTS`).
-- Запрос:
SELECT DISTINCT customer_id
FROM customers c
WHERE EXISTS (
    SELECT 1
    FROM orders o
    WHERE o.customer_id = c.customer_id AND o.status = 'completed'
)
ORDER BY customer_id

-- 5. Найдите покупателей, у которых нет заказов (`NOT EXISTS`).
-- Запрос:
SELECT c.customer_id
FROM customers c
WHERE NOT EXISTS (
    SELECT 1 
    FROM orders o 
    WHERE o.customer_id = c.customer_id
)
ORDER BY c.customer_id

-- 6. Найдите товары, которые ни разу не встречались в `order_items`.
-- Запрос:
SELECT p.product_id
FROM products p
WHERE NOT EXISTS (
    SELECT 1 
    FROM order_items oi 
    WHERE oi.product_id = p.product_id
)
ORDER BY p.product_id

-- 7. Найдите заказы, у которых сумма строк выше средней суммы строк **по всем заказам**.
-- Запрос:
WITH order_sums AS (
    SELECT order_id, SUM(quantity) AS total_quantity
    FROM order_items
    GROUP BY order_id
)
SELECT *
FROM orders o
JOIN order_sums os ON o.order_id = os.order_id
WHERE os.total_quantity > (SELECT AVG(total_quantity) FROM order_sums)

-- 8. Найдите сотрудников, чья зарплата выше средней **в их филиале** (коррелированный подзапрос).
-- Запрос:

SELECT e.first_name, e.salary, e.branch_id
FROM employees e
WHERE e.salary > (
    SELECT AVG(e2.salary)
    FROM employees e2
    WHERE e2.branch_id = e.branch_id
)

-- 9. Получите по каждому товару цену, а также цену наиболее дорогого товара той же категории, не используя оконные функции.
-- Запрос:
SELECT p.product_id, p.list_price, max_p.max_price
FROM products p
CROSS JOIN (
	SELECT category_id, MAX(list_price) AS max_price
	FROM products
	GROUP BY category_id) max_p
WHERE p.category_id = max_p.category_id


-- ===========================================================================
-- Тема 12. Условия в результатах: `CASE`, `COALESCE`, `NULLIF`
-- ===========================================================================

-- 1. Для каждого товара добавьте категорию цены: `бюджетный` (до 2 000), `средний` (от 2 000 до 20 000 включительно), `премиум` (выше 20 000).
-- Запрос:
SELECT product_id, product_name, list_price,
    CASE 
        WHEN list_price < 2000 THEN 'бюджетный'
        WHEN list_price BETWEEN 2000 AND 20000 THEN 'средний'
        ELSE 'премиум'
    END AS price_category
FROM products

-- 2. Замените отсутствующий номер телефона покупателя текстом `Не указан` (`COALESCE`).
-- Запрос:
SELECT customer_id, full_name,
    COALESCE(phone, 'Не указан') AS phone_display
FROM customers

-- 3. Выведите на русском понятные названия статусов заказов, используя `CASE`.
-- Запрос:
SELECT order_id, customer_id, status,
    CASE
        WHEN status = 'new' THEN 'Новый заказ'
        WHEN status = 'paid' THEN 'Оплачен'
        WHEN status = 'shipped' THEN 'Отправлен'
        WHEN status = 'completed' THEN 'Выполнен'
        WHEN status = 'returned' THEN 'Возвращён'
        WHEN status = 'cancelled' THEN 'Отменён'
        ELSE 'Статус неизвестен'
    END AS status_ru
FROM orders

-- 4. Добавьте к остаткам признак: `нет в наличии`, `мало` (свободно меньше 5), `достаточно`.
-- Запрос:
SELECT product_id, quantity,
    CASE
        WHEN quantity IS NULL OR quantity = 0 THEN 'нет в наличии'
        WHEN quantity < 5 THEN 'мало'
        ELSE 'достаточно'
    END AS stock_status
FROM stocks

-- 5. Вычислите долю зарезервированного товара от общего количества. Избегайте деления на ноль через `NULLIF`.
-- Запрос:
SELECT product_id, reserved_qty, quantity,
    reserved_qty::numeric / NULLIF(quantity, 0) AS reserved_share
FROM stocks

-- 6. Найдите для каждой ветки магазина долю завершённых заказов от всех её заказов в процентах.
-- Запрос:
SELECT branch_id,
    COUNT(*) AS total_orders,
    COUNT(*) FILTER (WHERE status = 'completed') AS completed_orders,
    ROUND((COUNT(*) FILTER (WHERE status = 'completed')::numeric * 100)/ NULLIF(COUNT(*), 0), 2) AS completed_percent
FROM orders
GROUP BY branch_id
ORDER BY branch_id

-- 7. Рассчитайте рейтинг клиента по количеству заказов: 0 — `новый`, 1–5 — `обычный`, 6–15 — `постоянный`, 16+ — `VIP`.
-- Запрос:
SELECT customer_id,
    COUNT(*) AS total_orders,
    CASE
        WHEN COUNT(*) = 0 THEN 'новый'
        WHEN COUNT(*) BETWEEN 1 AND 5 THEN 'обычный'
        WHEN COUNT(*) BETWEEN 6 AND 15 THEN 'постоянный'
        ELSE 'VIP'
    END AS customer_rating
FROM orders
GROUP BY customer_id
ORDER BY total_orders DESC


-- ===========================================================================
-- Тема 13. Операции над наборами: `UNION`, `UNION ALL`, `INTERSECT`, `EXCEPT`
-- ===========================================================================

-- 1. Получите единый список городов из `customers` и `branches` без повторений.
-- Запрос:
SELECT city
FROM customers
UNION
SELECT city
FROM branches
ORDER BY city

-- 2. Сделайте тот же список, но сохраните повторения (`UNION ALL`); сравните количество строк.
-- Запрос:
SELECT city
FROM customers
UNION ALL
SELECT city
FROM branches
ORDER BY city
-- 326 строки, до этого было 9

-- 3. Найдите города, которые есть и у клиентов, и у филиалов (`INTERSECT`).
-- Запрос:
SELECT city
FROM customers
INTERSECT
SELECT city
FROM branches
ORDER BY city

-- 4. Найдите города клиентов, в которых нет филиалов (`EXCEPT`).
-- Запрос:
SELECT city
FROM customers
EXCEPT
SELECT city
FROM branches
ORDER BY city

-- 5. Составьте единый список email клиентов и сотрудников с добавленным столбцом `source_type` (`customer` / `employee`).
-- Запрос:
SELECT email, 'customer' AS source_type
FROM customers
UNION ALL
SELECT email, 'employee' AS source_type
FROM employees
ORDER BY source_type, email

-- 6. Получите IDs товаров, продававшихся в завершённых заказах, но отсутствующих в текущих складских остатках филиала 1.
-- Запрос:
SELECT product_id
FROM order_items oi
JOIN orders o ON o.order_id = oi.order_id
WHERE o.status = 'completed'
EXCEPT
SELECT product_id
FROM stocks
WHERE branch_id = 1


-- ===========================================================================
-- Тема 14. Строки, даты и интервалы
-- ===========================================================================

-- 1. Выведите фамилию и имя сотрудника одной строкой (`CONCAT` или `||`).
-- Запрос:
SELECT last_name || ' ' || first_name AS full_name
FROM employees
--или 
SELECT CONCAT(last_name, ' ', first_name) AS full_name
FROM employees

-- 2. Получите доменную часть email покупателей (`SPLIT_PART`).
-- Запрос:
SELECT email, SPLIT_PART(email, '@', 2) AS domain
FROM customers

-- 3. Найдите клиентов, чьё имя содержит подстроку `Мар` без учёта регистра.
-- Запрос:
SELECT customer_id, full_name
FROM customers
WHERE full_name ILIKE '%Мар%'

-- 4. Сформируйте метку заказа вида `ORDER-000123` (`LPAD`).
-- Запрос:
SELECT order_id,
    'ORDER-' || LPAD(order_id::text, 6, '0') AS order_label
FROM orders

-- 5. Выведите дату заказа отдельно от времени.
-- Запрос:
SELECT order_id,
    TO_CHAR(order_date, 'YYYY-MM-DD') AS order_date_str,
    TO_CHAR(order_date, 'HH24:MI:SS') AS order_time_str
FROM orders

-- 6. Подсчитайте заказы по годам и месяцам через `EXTRACT`.
-- Запрос:
SELECT
    EXTRACT(YEAR FROM order_date) AS year,
    EXTRACT(MONTH FROM order_date) AS month,
    COUNT(*) AS orders_count
FROM orders
GROUP BY
    EXTRACT(YEAR FROM order_date),
    EXTRACT(MONTH FROM order_date)
ORDER BY year, month

-- 7. Найдите заказы за 2025 год включительно, не приводя `order_date` к строке.
-- Запрос:
SELECT *
FROM orders
WHERE order_date >= '2025-01-01' AND order_date <  '2026-01-01'

-- 8. Выведите длительность доставки в днях (`delivered_at - shipped_at`).
-- Запрос:
SELECT order_id, shipped_at, delivered_at, (delivered_at::date - shipped_at::date) AS delivery_days
FROM shipments
WHERE delivered_at IS NOT NULL AND shipped_at IS NOT NULL

-- 9. Найдите обращения, которые закрывали дольше трёх дней.
-- Запрос:
SELECT ticket_id, created_at, closed_at, (closed_at::date - created_at::date) AS days_to_close
FROM support_tickets
WHERE closed_at IS NOT NULL AND created_at IS NOT NULL AND (closed_at::date - created_at::date)

-- 10. Выведите для каждого клиента полный возраст **на фиксированную дату `2026-11-01`** по `birth_date` (`AGE`).
-- Запрос:
SELECT customer_id, full_name, birth_date,
    AGE(DATE '2026-11-01', birth_date) AS full_age
FROM customers
WHERE birth_date IS NOT NULL


-- ===========================================================================
-- Тема 15. Общие табличные выражения: `WITH` (CTE)
-- ===========================================================================

-- 1. Используя CTE, сначала подсчитайте количество заказов по клиентам, затем выберите клиентов с более чем 10 заказами.
-- Запрос:
WITH orders_per_customer AS (
    SELECT customer_id, COUNT(*) AS total_orders
    FROM orders
    GROUP BY customer_id
)
SELECT c.customer_id, c.full_name, opc.total_orders
FROM customers c
JOIN orders_per_customer opc ON c.customer_id = opc.customer_id
WHERE opc.total_orders > 10
ORDER BY opc.total_orders DESC

-- 2. В CTE рассчитайте стоимость строк каждого заказа, затем получите 20 самых дорогих заказов.
-- Запрос:
WITH order_totals AS (
    SELECT order_id, SUM(quantity * discount_pct) AS total_order_value
    FROM order_items
    GROUP BY order_id
)
SELECT o.order_id, o.order_date, ot.total_order_value
FROM orders o
JOIN order_totals ot ON o.order_id = ot.order_id
ORDER BY ot.total_order_value DESC
LIMIT 20

-- 3. Рассчитайте выручку завершённых заказов по месяцам. Учтите скидку **на заказ** и стоимость доставки; используйте минимум два CTE.
-- Запрос:
WITH order_items_total AS (
    SELECT order_id, SUM(quantity * unit_price) AS items_subtotal
    FROM order_items
    GROUP BY order_id
),
order_final_value AS (
    SELECT o.order_id, o.order_date, oit.items_subtotal, o.discount_amount, o.delivery_fee,
        (oit.items_subtotal - o.discount_amount + o.delivery_fee) AS final_revenue
    FROM orders o
    JOIN order_items_total oit ON o.order_id = oit.order_id
    WHERE o.status = 'completed'
)
SELECT
    EXTRACT(YEAR FROM order_date)   AS year,
    EXTRACT(MONTH FROM order_date) AS month,
    TO_CHAR(order_date, 'YYYY-MM')  AS year_month,
    COUNT(*)                        AS completed_orders,
    SUM(final_revenue)              AS total_revenue,
    AVG(final_revenue)              AS avg_order_value
FROM order_final_value
GROUP BY
    EXTRACT(YEAR FROM order_date),
    EXTRACT(MONTH FROM order_date),
    TO_CHAR(order_date, 'YYYY-MM')
ORDER BY year, month

-- 4. Сначала рассчитайте продажи по `product_id`, затем присоедините названия товаров и выведите топ-10.
-- Запрос:
WITH product_sales AS (
    SELECT product_id, SUM(quantity) AS total_qty, SUM(quantity * unit_price) AS total_revenue
    FROM order_items
    GROUP BY product_id
)
SELECT ps.product_id, p.product_name, ps.total_qty, ps.total_revenue
FROM product_sales ps
JOIN products p ON ps.product_id = p.product_id
ORDER BY ps.total_revenue DESC
LIMIT 10

-- 5. Создайте CTE с клиентами без заказов и получите распределение этих клиентов по городам.
-- Запрос:
WITH customers_without_orders AS (
    SELECT c.customer_id, c.city
    FROM customers c
    LEFT JOIN orders o ON c.customer_id = o.customer_id
    WHERE o.order_id IS NULL
)
SELECT city, COUNT(*) AS customers_count
FROM customers_without_orders
GROUP BY city
ORDER BY customers_count DESC

-- 6. В одном запросе сравните плановую стоимость заказа и успешные платежи по нему; для многострочных оплат примените **раздельную предварительную агрегацию**, чтобы избежать задвоения.
-- Запрос:
WITH order_planned_cost AS (
    SELECT o.order_id,
        COALESCE(SUM(oi.quantity * oi.unit_price), 0) - COALESCE(o.discount_amount, 0) + COALESCE(o.delivery_fee, 0) AS planned_cost
    FROM orders o
    LEFT JOIN order_items oi ON oi.order_id = o.order_id
    GROUP BY o.order_id, o.discount_amount, o.delivery_fee
),
payments_per_order AS (
    SELECT order_id, SUM(amount) AS paid_amount, COUNT(*) AS payments_count
    FROM payments
    WHERE status = 'succeeded'
    GROUP BY order_id
)
SELECT opc.order_id, opc.planned_cost, ppo.paid_amount, ppo.payments_count, ppo.paid_amount - opc.planned_cost AS difference,
    CASE
        WHEN ppo.paid_amount >= opc.planned_cost THEN 'Оплачен полностью'
        WHEN ppo.paid_amount > 0 THEN 'Оплачен частично'
        ELSE 'Не оплачен'
    END AS payment_status
FROM order_planned_cost opc
LEFT JOIN payments_per_order ppo ON opc.order_id = ppo.order_id
ORDER BY ABS(ppo.paid_amount - opc.planned_cost) DESC NULLS LAST

-- 7. С помощью нескольких CTE найдите филиал, где самая большая доля заказов со статусом `cancelled`.
-- Запрос:
WITH orders_per_branch AS (
    SELECT branch_id, COUNT(*) AS total_orders
    FROM orders
    GROUP BY branch_id
),
cancelled_per_branch AS (
    SELECT branch_id, COUNT(*) AS cancelled_orders
    FROM orders
    WHERE status = 'cancelled'
    GROUP BY branch_id
),
branch_cancellation_share AS (
    SELECT opb.branch_id, opb.total_orders,  COALESCE(cpb.cancelled_orders, 0) AS cancelled_orders,
        ROUND(COALESCE(cpb.cancelled_orders, 0) * 100.0 / opb.total_orders, 2) AS cancellation_share_percent
    FROM orders_per_branch opb
    LEFT JOIN cancelled_per_branch cpb ON opb.branch_id = cpb.branch_id
)

SELECT b.branch_id, b.branch_name, bcs.total_orders, bcs.cancelled_orders, bcs.cancellation_share_percent
FROM branch_cancellation_share bcs
JOIN branches b ON bcs.branch_id = b.branch_id
ORDER BY bcs.cancellation_share_percent DESC
LIMIT 1


-- ===========================================================================
-- Тема 16. Оконные функции
-- ===========================================================================

-- 1. Пронумеруйте товары в порядке убывания цены (`ROW_NUMBER`).
-- Запрос:
SELECT product_id, product_name, list_price,
    ROW_NUMBER() OVER (ORDER BY list_price DESC NULLS LAST) AS price_rank
FROM products
ORDER BY price_rank

-- 2. Пронумеруйте заказы каждого клиента по дате, отдельно в пределах каждого клиента.
-- Запрос:
SELECT customer_id, order_id, order_date,
    ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY order_date ASC NULLS LAST) AS customer_order_seq
FROM orders
ORDER BY customer_id, order_date

-- 3. Для каждого филиала составьте рейтинг сотрудников по зарплате (`RANK` и `DENSE_RANK`). Сравните поведение функций при равных зарплатах.
-- Запрос:
SELECT e.branch_id, b.branch_name, e.employee_id, e.first_name, e.last_name, e.salary,
    RANK() OVER (PARTITION BY e.branch_id ORDER BY e.salary DESC) AS salary_rank,
    DENSE_RANK() OVER (PARTITION BY e.branch_id ORDER BY e.salary DESC) AS salary_dense_rank
FROM employees e
JOIN branches b ON e.branch_id = b.branch_id
ORDER BY b.branch_name, salary_rank

-- 4. Найдите **первый** заказ каждого клиента, сохранив дату и идентификатор заказа.
-- Запрос:
WITH ranked_orders AS (
    SELECT customer_id, order_id, order_date,
        ROW_NUMBER() OVER (
            PARTITION BY customer_id
            ORDER BY order_date ASC NULLS LAST
        ) AS rn
    FROM orders
)
SELECT customer_id, order_id, order_date
FROM ranked_orders
WHERE rn = 1
ORDER BY customer_id

-- 5. Выведите дату текущего и предыдущего заказа клиента (`LAG`), затем интервал между ними.
-- Запрос:
SELECT customer_id, order_id, order_date,
    LAG(order_date) OVER (
        PARTITION BY customer_id
        ORDER BY order_date ASC, order_id ASC
    ) AS prev_order_date,
    order_date - LAG(order_date) OVER (
        PARTITION BY customer_id
        ORDER BY order_date ASC, order_id ASC
    ) AS days_since_prev
FROM orders
ORDER BY customer_id, order_date

-- 6. Для каждого филиала получите долю зарплаты сотрудника в общем фонде зарплаты филиала.
-- Запрос:
SELECT e.branch_id, b.branch_name, e.employee_id, e.employee_id, e.first_name, e.salary,
    SUM(e.salary) OVER (PARTITION BY e.branch_id) AS branch_total_salary,
    ROUND( e.salary * 100.0 / SUM(e.salary) OVER (PARTITION BY e.branch_id), 2) AS salary_share_percent
FROM employees e
JOIN branches b ON e.branch_id = b.branch_id
ORDER BY b.branch_name, salary_share_percent DESC

-- 7. Рассчитайте накопительную выручку **по месяцам** с начала 2024 года для завершённых заказов.
-- Запрос:
WITH monthly_revenue AS (
    SELECT
        DATE_TRUNC('month', order_date) AS month,
        SUM(discount_amount) AS monthly_revenue
    FROM orders
    WHERE order_date >= '2024-01-01' AND status = 'completed'
    GROUP BY DATE_TRUNC('month', order_date)
)
SELECT month, monthly_revenue, SUM(monthly_revenue) OVER (ORDER BY month) AS cumulative_revenue
FROM monthly_revenue
ORDER BY month

-- 8. Рассчитайте скользящее среднее выручки за три месяца на основе агрегированных месячных данных.
-- Запрос:
WITH monthly_revenue AS (
    SELECT
        DATE_TRUNC('month', order_date) AS month,
        SUM(discount_amount) AS monthly_revenue
    FROM orders
    WHERE status = 'completed'
    GROUP BY DATE_TRUNC('month', order_date)
)
SELECT
    month,
    monthly_revenue,
    ROUND(
        AVG(monthly_revenue) OVER (
            ORDER BY month
            ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
        ), 2) AS rolling_avg_3m
FROM monthly_revenue
ORDER BY month

-- 9. Найдите два самых дорогих товара в **каждой** категории (с детерминированной сортировкой при равенстве цен).
-- Запрос:
SELECT
    category_id,
    product_id,
    product_name,
    list_price
FROM (
    SELECT p.*,
        ROW_NUMBER() OVER (
            PARTITION BY p.category_id
            ORDER BY p.list_price DESC NULLS LAST, p.product_id ASC
        ) AS rn
    FROM products p
) t
WHERE rn <= 2
ORDER BY category_id, rn

-- 10. Для каждого клиента сравните стоимость его заказа со средней стоимостью заказов этого же клиента.
-- Запрос:
SELECT
    customer_id,
    order_id,
    discount_amount,
    ROUND(AVG(discount_amount) OVER (PARTITION BY customer_id), 2) AS avg_customer_amount,
    ROUND(discount_amount - AVG(discount_amount) OVER (PARTITION BY customer_id), 2) AS diff_from_avg,
    CASE
        WHEN discount_amount > AVG(discount_amount) OVER (PARTITION BY customer_id) THEN 'Выше среднего'
        WHEN discount_amount < AVG(discount_amount) OVER (PARTITION BY customer_id) THEN 'Ниже среднего'
        ELSE 'Равно среднему'
    END AS comparison
FROM orders
ORDER BY customer_id, order_id


-- ===========================================================================
-- Тема 17. Рекурсивные запросы: `WITH RECURSIVE`
-- ===========================================================================

-- 1. Получите дерево всех товарных категорий: идентификатор, название и глубину относительно корня.
-- Запрос:
WITH RECURSIVE category_tree AS (
    SELECT
        category_id,
        category_name,
        parent_id,
        0 AS depth
    FROM categories
    WHERE parent_id IS NULL

    UNION ALL

    SELECT
        c.category_id,
        c.category_name,
        c.parent_id,
        ct.depth + 1
    FROM categories c
    JOIN category_tree ct
        ON c.parent_id = ct.category_id
)
SELECT
    category_id,
    category_name,
    parent_id,
    depth
FROM category_tree
ORDER BY depth, category_name

-- 2. Сформируйте полный путь категории, например `Электроника / Ноутбуки`.
-- Запрос:
WITH RECURSIVE category_tree AS (
    SELECT category_id, category_name, parent_id, 0 AS depth, category_name::text AS full_path
    FROM categories
    WHERE parent_id IS NULL

    UNION ALL

    SELECT c.category_id, c.category_name, c.parent_id, ct.depth + 1, ct.full_path || ' / ' || c.category_name
    FROM categories c
    JOIN category_tree ct ON c.parent_id = ct.category_id
)
SELECT
    category_id,
    category_name,
    depth,
    full_path
FROM category_tree
ORDER BY full_path

-- 3. Покажите список подчинённых выбранного руководителя филиала, начиная с `employee_id = 1`.
-- Запрос:
WITH RECURSIVE subordinates AS (
    SELECT e.employee_id, e.first_name, e.manager_id, 1 AS level,
        ARRAY[e.employee_id] AS visited
    FROM employees e
    WHERE e.employee_id = 1

    UNION ALL

    SELECT e.employee_id, e.first_name, e.manager_id, s.level + 1, s.visited || e.employee_id
    FROM employees e
    JOIN subordinates s
        ON e.manager_id = s.employee_id
        AND NOT e.employee_id = ANY(s.visited)
)
SELECT employee_id, first_name, manager_id, level
FROM subordinates
WHERE employee_id <> 1
ORDER BY level, first_name

-- 4. Выведите сотрудников в иерархическом порядке и подпишите уровень вложенности.
-- Запрос:
WITH RECURSIVE employee_tree AS (
    SELECT e.employee_id, e.first_name, e.manager_id, 0 AS level, e.first_name::text AS display_name,
        ARRAY[e.employee_id] AS visited
    FROM employees e
    WHERE e.manager_id IS NULL

    UNION ALL

    SELECT e.employee_id, e.first_name, e.manager_id, s.level + 1, s.display_name || ' → ' || e.first_name, s.visited || e.employee_id
    FROM employees e
    JOIN employee_tree s
        ON e.manager_id = s.employee_id
        AND NOT e.employee_id = ANY(s.visited)
)
SELECT employee_id, manager_id, level,
    REPEAT('    ', level) || first_name AS employee_indent
FROM employee_tree

-- 5. Рассчитайте количество товаров во **всём дереве** каждой корневой категории, включая все вложенные категории.
-- Запрос:
WITH RECURSIVE category_tree AS (
    SELECT
        category_id,
        parent_id,
        category_id AS root_id
    FROM categories
    WHERE parent_id IS NULL

    UNION ALL

    SELECT
        c.category_id,
        c.parent_id,
        ct.root_id
    FROM categories c
    JOIN category_tree ct ON c.parent_id = ct.category_id
)
SELECT r.category_id  AS root_category_id, r.category_name,
    COUNT(p.product_id) AS total_products
FROM category_tree ct
JOIN categories r ON r.category_id = ct.root_id 
LEFT JOIN products p ON p.category_id = ct.category_id
GROUP BY r.category_id, r.category_name
ORDER BY total_products DESC

-- 6. Напишите рекурсивный запрос для последовательности дат от `2026-10-01` до `2026-10-31` и соедините её с количеством заказов на каждую дату, чтобы показать даже дни с нулём заказов.
-- Запрос:
WITH RECURSIVE date_series AS (
    SELECT '2026-10-01'::timestamp AS order_date

    UNION ALL

    SELECT order_date + INTERVAL '1 day'
    FROM date_series
    WHERE order_date < '2026-10-31'::timestamp
)
SELECT
    ds.order_date::date AS order_date,
    COALESCE(COUNT(o.order_id), 0) AS orders_count
FROM date_series ds
LEFT JOIN orders o
    ON ds.order_date::date = o.order_date::date
GROUP BY ds.order_date
ORDER BY ds.order_date


-- ===========================================================================
-- Тема 18. PostgreSQL: `JSONB`, массивы и специальные операторы
-- ===========================================================================

-- 1. Выведите `product_name` и значение `brand` из `products.attributes`.
-- Запрос:
SELECT product_name, attributes->>'brand' AS brand
FROM products

-- 2. Найдите все товары с цветом `black` через `attributes ->> 'color'`.
-- Запрос:
SELECT product_name, attributes->>'color' AS color
FROM products
WHERE attributes->>'color' = 'black'

-- 3. Найдите товары, у которых гарантия составляет 24 месяца; корректно преобразуйте значение из JSONB к числу.
-- Запрос:
SELECT
    product_name,
    (attributes->>'warranty_months')::int AS warranty_months
FROM products
WHERE (attributes->>'warranty_months')::int = 24

-- 4. Найдите восстановленные товары (`attributes.refurbished = true`).
-- Запрос:
SELECT product_name, attributes->>'refurbished' AS refurbished_text,
    (attributes->>'refurbished')::boolean AS refurbished_bool
FROM products
WHERE attributes->>'refurbished' = 'true'

-- 5. Найдите товары с тегом `sale` через `ANY(tags)`.
-- Запрос:
SELECT product_name, tags
FROM products
WHERE 'sale' = ANY(tags)

-- 6. Выполните тот же поиск с оператором массива `@>`.
-- Запрос:
SELECT product_name, tags
FROM products
WHERE attributes @> '{"tags": ["sale"]}'

-- 7. Сгруппируйте товары по `brand`, извлечённому из JSONB, и посчитайте их количество.
-- Запрос:
SELECT attributes->>'brand' AS brand, COUNT(*) AS products_count
FROM products
WHERE attributes ? 'brand'
GROUP BY attributes->>'brand'
ORDER BY products_count DESC

-- 8. Сформируйте JSON-объект с полями `product_id`, `name`, `price` для каждого товара (`jsonb_build_object`).
-- Запрос:
SELECT
    jsonb_build_object(
        'product_id', product_id,
        'name', product_name,
        'price', list_price
    ) AS product_json
FROM products


-- ===========================================================================
-- Тема 19. Продвинутая агрегация: `ROLLUP`, `GROUPING SETS`, статистика
-- ===========================================================================

-- 1. Сгруппируйте завершённые заказы по филиалам и годам; покажите количество заказов.
-- Запрос:
SELECT o.branch_id,
    EXTRACT(YEAR FROM o.order_date) AS year,
    COUNT(*) AS orders_count
FROM orders o
WHERE o.status = 'completed'
GROUP BY ROLLUP (o.branch_id, EXTRACT(YEAR FROM o.order_date))
ORDER BY GROUPING(o.branch_id), o.branch_id, GROUPING(EXTRACT(YEAR FROM o.order_date)),
    EXTRACT(YEAR FROM o.order_date)

-- 2. С помощью `ROLLUP` добавьте итоги по филиалам и общий итог по компании.
-- Запрос:
SELECT
    CASE
        WHEN GROUPING(b.branch_name) = 0 AND GROUPING(EXTRACT(YEAR FROM o.order_date)) = 0 THEN b.branch_name
        WHEN GROUPING(b.branch_name) = 0 AND GROUPING(EXTRACT(YEAR FROM o.order_date)) = 1 THEN b.branch_name || ' (Итого по филиалу)'
        ELSE 'ВСЕГО ПО КОМПАНИИ'
    END AS branch_label,
    CASE
        WHEN GROUPING(EXTRACT(YEAR FROM o.order_date)) = 0 THEN EXTRACT(YEAR FROM o.order_date)::int
        ELSE NULL
    END AS year,
    COUNT(*) AS orders_count,
    ROUND(COALESCE(SUM(o.discount_amount), 0), 2) AS total_discounts,
    ROUND(COALESCE(SUM(o.delivery_fee), 0), 2) AS total_delivery_fees
FROM orders o
JOIN branches b ON o.branch_id = b.branch_id
WHERE o.status = 'completed'
GROUP BY ROLLUP (b.branch_name, EXTRACT(YEAR FROM o.order_date))
ORDER BY
    GROUPING(b.branch_name),
    b.branch_name,
    GROUPING(EXTRACT(YEAR FROM o.order_date)),
    EXTRACT(YEAR FROM o.order_date)

-- 3. Через `GROUPING SETS` одновременно получите количество заказов по годам, по филиалам и по всей компании.
-- Запрос:
SELECT
    CASE
        WHEN GROUPING(b.branch_name) = 0 AND GROUPING(EXTRACT(YEAR FROM o.order_date)) = 0 THEN b.branch_name
        WHEN GROUPING(b.branch_name) = 0 AND GROUPING(EXTRACT(YEAR FROM o.order_date)) = 1 THEN b.branch_name || ' (Итого по филиалу)'
        WHEN GROUPING(b.branch_name) = 1 AND GROUPING(EXTRACT(YEAR FROM o.order_date)) = 0 THEN 'ВСЕГО ПО ГОДУ: ' || EXTRACT(YEAR FROM o.order_date)::text
        ELSE 'ВСЕГО ПО КОМПАНИИ'
    END AS branch_label,
    CASE
        WHEN GROUPING(EXTRACT(YEAR FROM o.order_date)) = 0 THEN EXTRACT(YEAR FROM o.order_date)::int
        ELSE NULL
    END AS year,
    COUNT(*) AS orders_count,
    ROUND(COALESCE(SUM(o.discount_amount), 0), 2) AS total_discounts,
    ROUND(COALESCE(SUM(o.delivery_fee), 0), 2) AS total_delivery_fees
FROM orders o
JOIN branches b ON o.branch_id = b.branch_id
WHERE o.status = 'completed'
GROUP BY GROUPING SETS (
    (b.branch_name, EXTRACT(YEAR FROM o.order_date)),
    (b.branch_name),
    (EXTRACT(YEAR FROM o.order_date)),
    ()
)
ORDER BY
    GROUPING(b.branch_name),
    b.branch_name,
    GROUPING(EXTRACT(YEAR FROM o.order_date)),
    EXTRACT(YEAR FROM o.order_date)

-- 4. Рассчитайте медианную цену всех товаров (`percentile_cont`). Сравните её со средней.
-- Запрос:
SELECT 
    ROUND(AVG(oi.unit_price), 2) AS avg_price,
    ROUND(CAST(PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY oi.unit_price) AS numeric), 2) AS median_price,
    ROUND(
        (AVG(oi.unit_price) - CAST(PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY oi.unit_price) AS numeric)) 
        / NULLIF(CAST(PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY oi.unit_price) AS numeric), 0) 
        * 100, 2
    ) AS diff_percent
FROM order_items oi

-- 5. Постройте сводную таблицу: строки — филиалы, столбцы — статусы заказов, значения — число заказов (`FILTER`).
-- Запрос:
SELECT
    b.branch_name,
    COUNT(*) FILTER (WHERE o.status = 'completed') AS completed,
    COUNT(*) FILTER (WHERE o.status = 'pending') AS pending,
    COUNT(*) FILTER (WHERE o.status = 'cancelled') AS cancelled,
    COUNT(*) FILTER (WHERE o.status = 'shipped') AS shipped,
    COUNT(*) AS total_orders
FROM orders o
JOIN branches b ON o.branch_id = b.branch_id
GROUP BY b.branch_name
ORDER BY b.branch_name

-- 6. Рассчитайте вклад каждого товара в выручку завершённых заказов, затем определите товары, которые в сумме дают первые 80% общей выручки (ABC/Pareto-анализ с оконной суммой).
-- Запрос:
WITH product_revenue AS (
    SELECT
        oi.product_id,
        SUM(oi.unit_price * oi.quantity) AS revenue
    FROM order_items oi
    JOIN orders o ON oi.order_id = o.order_id
    WHERE o.status = 'completed'
    GROUP BY oi.product_id
),
ranked_products AS (
    SELECT product_id, revenue,
        SUM(revenue) OVER (ORDER BY revenue DESC) AS cum_revenue,
        SUM(revenue) OVER () AS total_revenue
    FROM product_revenue
),
shares AS (
    SELECT product_id, revenue,
 ROUND(100.0 * revenue / total_revenue, 2) AS revenue_share_pct,
        ROUND(100.0 * cum_revenue / total_revenue, 2) AS cum_share_pct
    FROM ranked_products
)
SELECT product_id, revenue, revenue_share_pct, cum_share_pct
FROM shares
WHERE cum_share_pct <= 80
ORDER BY revenue DESC

-- 7. Постройте таблицу «месяц регистрации — число зарегистрировавшихся — число из них с хотя бы одним завершённым заказом». Избегайте задвоения клиентов.
-- Запрос:

WITH monthly_reg AS (
    SELECT
        customer_id,
        DATE_TRUNC('month', registered_at)::date AS reg_month
    FROM customers
),
completed_orders AS (
    SELECT DISTINCT
        customer_id
    FROM orders
    WHERE status = 'completed'
)
SELECT
    mr.reg_month,
    COUNT(mr.customer_id) AS registered_count,
    COUNT(co.customer_id) AS with_completed_order
FROM monthly_reg mr
LEFT JOIN completed_orders co
    ON mr.customer_id = co.customer_id
GROUP BY mr.reg_month
ORDER BY mr.reg_month

-- ===========================================================================
-- Тема 20. Представления: `VIEW` и `MATERIALIZED VIEW`
-- ===========================================================================

-- 1. Создайте `v_product_catalog`, показывающее ID товара, название, категорию, поставщика, цену и активность.
-- Запрос:
CREATE OR REPLACE VIEW v_product_catalog AS
SELECT
    p.product_id,
    p.product_name,
    c.category_name,
    s.supplier_name,
    p.list_price,
    p.is_active
FROM products p
JOIN categories c ON p.category_id = c.category_id
JOIN suppliers s ON p.supplier_id = s.supplier_id

-- 2. Создайте `v_order_totals` с полями `order_id`, `customer_id`, `order_date`, `status`, `total_amount`. Учтите обе скидки и доставку.
-- Запрос:
CREATE OR REPLACE VIEW v_order_totals AS
SELECT
    o.order_id,
    o.customer_id,
    o.order_date,
    o.status,
    SUM(oi.quantity * oi.unit_price * (1 - COALESCE(oi.discount_pct, 0)) * (1 - COALESCE(o.discount_amount, 0))) + COALESCE(o.delivery_fee, 0) AS total_amount
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY
    o.order_id,
    o.customer_id,
    o.order_date,
    o.status,
    o.discount_amount,
    o.delivery_fee

-- 3. Используя `v_order_totals`, найдите 10 клиентов с наибольшей суммой завершённых заказов.
-- Запрос:
SELECT customer_id, SUM(total_amount) AS total_spent
FROM v_order_totals
WHERE status = 'completed'
GROUP BY customer_id
ORDER BY total_spent DESC
LIMIT 10

-- 4. Создайте `v_customer_stats`: количество заказов, дата первого заказа и сумма завершённых заказов по каждому клиенту. Включите клиентов без заказов.
-- Запрос:
CREATE OR REPLACE VIEW v_customer_stats AS
SELECT c.customer_id,
    COUNT(o.order_id) AS orders_count,
    MIN(o.order_date) AS first_order_date,
    COALESCE(SUM(CASE WHEN o.status = 'completed' THEN tot.total_amount ELSE 0 END), 0) AS completed_orders_total
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
LEFT JOIN v_order_totals tot ON o.order_id = tot.order_id
GROUP BY c.customer_id

-- 5. Создайте материализованное представление `mv_monthly_sales` с выручкой завершённых заказов по месяцам.
-- Запрос:
CREATE MATERIALIZED VIEW mv_monthly_sales AS
SELECT DATE_TRUNC('month', o.order_date)::date AS month,
    SUM(tot.total_amount) AS revenue
FROM orders o
JOIN v_order_totals tot ON o.order_id = tot.order_id
WHERE o.status = 'completed'
GROUP BY DATE_TRUNC('month', o.order_date)
ORDER BY month

-- 6. Объясните и проверьте экспериментом, в чём разница между `VIEW` и `MATERIALIZED VIEW`, и обновите второе через `REFRESH MATERIALIZED VIEW`.
-- Запрос:
--VIEW — это «окно» в данные, которое каждый раз заново смотрит в таблицы. MATERIALIZED VIEW — это «копия» данных, которую периодически обновляешь.
CREATE TABLE IF NOT EXISTS orders_test (
    order_id SERIAL PRIMARY KEY,
    order_date DATE NOT NULL,
    status VARCHAR(50) NOT NULL,
    total_amount NUMERIC(10, 2) NOT NULL
);

INSERT INTO orders_test (order_date, status, total_amount) VALUES
('2024-01-05', 'completed', 1000),
('2024-01-15', 'completed', 2000),
('2024-02-03', 'completed', 1500),
('2024-02-20', 'pending', 300);

CREATE OR REPLACE VIEW v_monthly_sales_test AS
SELECT
    DATE_TRUNC('month', order_date)::date AS month,
    SUM(total_amount) AS revenue
FROM orders_test
WHERE status = 'completed'
GROUP BY DATE_TRUNC('month', order_date);

CREATE MATERIALIZED VIEW mv_monthly_sales_test AS
SELECT
    DATE_TRUNC('month', order_date)::date AS month,
    SUM(total_amount) AS revenue
FROM orders_test
WHERE status = 'completed'
GROUP BY DATE_TRUNC('month', order_date)

SELECT * FROM v_monthly_sales_test ORDER BY month;
SELECT * FROM mv_monthly_sales_test ORDER BY month;

INSERT INTO orders_test (order_date, status, total_amount)
VALUES ('2024-01-25', 'completed', 500);

SELECT * FROM v_monthly_sales_test ORDER BY month;
SELECT * FROM mv_monthly_sales_test ORDER BY month;


REFRESH MATERIALIZED VIEW mv_monthly_sales_test;

SELECT * FROM mv_monthly_sales_test ORDER BY month


-- 7. Просмотрите определение представления и удалите экспериментальное представление, которое больше не используется.
-- Запрос:
DROP VIEW IF EXISTS v_monthly_sales_test;
DROP MATERIALIZED VIEW IF EXISTS mv_monthly_sales_test;


-- ===========================================================================
-- Тема 21. Транзакции и согласованность данных
-- ===========================================================================

-- 1. Начните транзакцию, добавьте отзыв (новую пару клиент–товар), проверьте наличие и выполните `ROLLBACK`. Убедитесь, что строка исчезла.
-- Запрос:
CREATE TABLE reviews (
    review_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    product_id INT NOT NULL,
    rating INT CHECK (rating BETWEEN 1 AND 5),
    comment TEXT,
    created_at TIMESTAMP DEFAULT NOW()
)

BEGIN;

INSERT INTO reviews (customer_id, product_id, rating, comment)
VALUES (123, 456, 5, 'Отличный товар, всё работает!');

SELECT * FROM reviews
WHERE customer_id = 123 AND product_id = 456;


ROLLBACK;

-- 2. Повторите вставку с `COMMIT`. Убедитесь, что отзыв сохранился.
-- Запрос:
BEGIN;

INSERT INTO reviews (customer_id, product_id, rating, comment)
VALUES (123, 456, 5, 'Отличный товар, всё работает!');

SELECT * FROM reviews
WHERE customer_id = 123 AND product_id = 456;

COMMIT;

SELECT * FROM reviews
WHERE customer_id = 123 AND product_id = 456;

-- 3. Начните транзакцию и измените два отзыва; примените `SAVEPOINT`, измените ещё один, выполните `ROLLBACK TO SAVEPOINT` и зафиксируйте оставшиеся изменения.
-- Запрос:
BEGIN; 

UPDATE reviews
SET rating = 4, comment = 'Хороший товар, но есть нюансы'
WHERE review_id = 101;

UPDATE reviews
SET rating = 5, comment = 'Всё отлично, рекомендую'
WHERE review_id = 102;

SAVEPOINT sp_after_two_updates;

UPDATE reviews
SET rating = 2, comment = 'Разочарован, не советую'
WHERE review_id = 103;

ROLLBACK TO SAVEPOINT sp_after_two_updates;

COMMIT;

-- 4. Создайте сохранение (savepoint) перед попыткой вставить запрещённый рейтинг 10. После ошибки откатитесь к savepoint и продолжите транзакцию.
-- Запрос:
BEGIN;

UPDATE reviews
SET comment = 'Проверяем работу savepoint'
WHERE review_id = 101;

SAVEPOINT sp_before_invalid_insert;

INSERT INTO reviews (customer_id, product_id, rating, comment)
VALUES (999, 888, 10, 'Этот отзыв не должен сохраниться');

ROLLBACK TO SAVEPOINT sp_before_invalid_insert;

INSERT INTO reviews (customer_id, product_id, rating, comment)
VALUES (999, 888, 4, 'А этот отзыв уже с правильным рейтингом и сохранится');

SELECT * FROM reviews
WHERE customer_id = 999 AND product_id = 888;

COMMIT;

-- 5. В двух отдельных подключениях посмотрите, когда становится видна запись, вставленная в незавершённой транзакции другого подключения (`READ COMMITTED`).
-- Запрос:
BEGIN;

INSERT INTO reviews (customer_id, product_id, rating, comment)
VALUES (555, 777, 5, 'Тест изоляции: строка ещё не видна другим');


SELECT * FROM reviews
WHERE customer_id = 555 AND product_id = 777;


COMMIT;


SELECT * FROM reviews
WHERE customer_id = 555 AND product_id = 777;


-- 6. В двух подключениях исследуйте блокировку строки через `SELECT ... FOR UPDATE` на конкретном `product_reviews.review_id`; затем завершите транзакцию, снимая блокировку.
-- Запрос:
INSERT INTO product_reviews (customer_id, product_id, rating, comment)
VALUES (1, 1, 4, 'Тест блокировки')
RETURNING review_id;

BEGIN;

SELECT *
FROM product_reviews
WHERE review_id = 101
FOR UPDATE;

UPDATE product_reviews
SET rating = 5
WHERE review_id = 101;

COMMIT;

SELECT review_id, rating, comment
FROM product_reviews
WHERE review_id = 101;


-- 7. Объясните, почему транзакция важна при списании остатков и создании заказа, даже если обе команды сами по себе корректны.
-- Запрос:
-- Транзакция нужна, чтобы списание остатков и создание заказа выполнялись как единое действие:
-- при любой ошибке всё откатится, а при успехе база останется в согласованном состоянии
-- и будет защищена от конфликтов при параллельной работе.


-- ===========================================================================
-- Тема 22. Индексы, производительность и `EXPLAIN`
-- ===========================================================================

-- 1. Выполните `EXPLAIN` для поиска заказов клиента по `customer_id` и дате.
-- Запрос:
EXPLAIN
SELECT *
FROM orders
WHERE customer_id = 123 AND order_date BETWEEN '2024-01-01' AND '2024-01-31';

-- 2. Создайте составной индекс на `orders(customer_id, order_date DESC)`; повторите `EXPLAIN (ANALYZE, BUFFERS)`.
-- Запрос:
CREATE INDEX IF NOT EXISTS idx_orders_customer_date_desc 
ON orders (customer_id, order_date DESC);

EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM orders
WHERE customer_id = 123 AND order_date BETWEEN '2024-01-01' AND '2024-01-31'
ORDER BY order_date DESC;

-- 3. Создайте частичный индекс на `orders(order_date)` только для `status = 'completed'` и сравните планы подходящих запросов.
-- Запрос:
CREATE INDEX IF NOT EXISTS idx_orders_completed_date 
ON orders (order_date)
WHERE status = 'completed'


EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM orders
WHERE status = 'completed'
  AND order_date BETWEEN '2024-01-01' AND '2024-01-31'
ORDER BY order_date DESC;

EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM orders
WHERE order_date BETWEEN '2024-01-01' AND '2024-01-31'
ORDER BY order_date DESC;

EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM orders
WHERE customer_id = 123
  AND status = 'completed'
  AND order_date BETWEEN '2024-01-01' AND '2024-01-31'
ORDER BY order_date DESC;

-- 4. Сравните поведение индекса при фильтрации по первому полю составного индекса и по второму отдельно.
-- Запрос:
CREATE INDEX idx_orders_customer_date_desc 
ON orders (customer_id, order_date DESC)


EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM orders
WHERE customer_id = 123;

EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM orders
WHERE order_date BETWEEN '2024-01-01' AND '2024-01-31';

-- 5. Создайте индекс на `LOWER(customer_email)` — **не выполняйте это задание буквально**: сначала убедитесь, что в таблице поле называется `email`, и исправьте выражение. Проверьте поиск без учёта регистра.
-- Запрос:

SELECT column_name, data_type
FROM information_schema.columns
WHERE table_name = 'orders' AND column_name LIKE '%email%';


CREATE INDEX IF NOT EXISTS idx_orders_email_lower
ON orders (LOWER(customer_email));

-- 6. Создайте индекс `GIN` на `products(attributes)` и исследуйте запрос с оператором JSONB `@>`.
-- Запрос:
CREATE INDEX IF NOT EXISTS idx_products_attributes_gin
ON products USING GIN (attributes);

INSERT INTO products (product_name, category_id, supplier_id, sku, list_price, cost_price, created_at, attributes)
VALUES
  ('Ноутбук Pro', 1, 10, 'NB-PRO-SILVER', 1299.99, 950.00, NOW(), '{"color": "silver", "ram": "16GB", "cpu": "i7"}'),
  ('Ноутбук Base', 1, 10, 'NB-BASE-BLK',   899.99,  620.00, NOW(), '{"color": "black", "ram": "8GB", "cpu": "i5"}'),
  ('Монитор 27"',  1, 10, 'MON-27-4K',    349.99,  210.00, NOW(), '{"color": "black", "resolution": "4K", "refresh": "144Hz"}');

EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM products
WHERE attributes @> '{"ram": "16GB", "cpu": "i7"}';


EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM products
WHERE attributes @> '{"color": "black"}';

-- 7. Посмотрите, какие индексы уже созданы автоматически из `PRIMARY KEY` и `UNIQUE`.
-- Запрос:
SELECT indexname, indexdef
FROM pg_indexes
WHERE tablename = 'products'
ORDER BY indexname

-- 8. Удалите индексы, созданные в упражнениях, и объясните компромисс между ускорением чтения и стоимостью вставок/обновлений.
-- Запрос:
DROP INDEX IF EXISTS idx_products_attributes_gin;


-- ===========================================================================
-- Тема 23. Пользовательские функции и процедуры: `PL/pgSQL`
-- ===========================================================================

-- 1. Создайте SQL-функцию `fn_line_total(qty, price, discount_pct)`, возвращающую стоимость строки после скидки.
-- Запрос:
CREATE OR REPLACE FUNCTION fn_line_total(
    qty numeric,
    price numeric,
    discount_pct numeric
)
RETURNS numeric AS $$
DECLARE
    total_before_discount numeric;
    discount_amount numeric;
BEGIN
    total_before_discount := qty * price;
    discount_amount := total_before_discount * discount_pct / 100.0;
    RETURN total_before_discount - discount_amount;
END;
$$ LANGUAGE plpgsql IMMUTABLE;

-- 2. Создайте `fn_order_total(p_order_id INTEGER)`, рассчитывающую сумму заказа по всем его позициям, заказной скидке и доставке. Для несуществующего заказа предусмотрите понятное поведение.
-- Запрос:
CREATE OR REPLACE FUNCTION fn_order_total(p_order_id INTEGER)
RETURNS numeric AS $$
DECLARE
    v_items_sum numeric;
    v_order_discount numeric;
    v_shipping_cost numeric;
BEGIN
    SELECT COALESCE(SUM(fn_line_total(qty, unit_price, discount_pct)), 0)
    INTO v_items_sum
    FROM order_items
    WHERE order_id = p_order_id;

    IF v_items_sum = 0 THEN
        IF NOT EXISTS (SELECT 1 FROM orders WHERE order_id = p_order_id) THEN
            RETURN NULL;
        END IF;
    END IF;

    SELECT discount_pct, shipping_cost
    INTO v_order_discount, v_shipping_cost
    FROM orders
    WHERE order_id = p_order_id;

    v_order_discount := COALESCE(v_order_discount, 0);
    v_shipping_cost := COALESCE(v_shipping_cost, 0);

    RETURN (v_items_sum * (100 - v_order_discount) / 100.0) + v_shipping_cost;
END;
$$ LANGUAGE plpgsql STABLE;

-- 3. Напишите `fn_customer_order_count(p_customer_id INTEGER)`, возвращающую число заказов клиента.
-- Запрос:
CREATE OR REPLACE FUNCTION fn_customer_order_count(p_customer_id INTEGER)
RETURNS BIGINT AS $$
BEGIN
    RETURN (
        SELECT COUNT(*)
        FROM orders
        WHERE customer_id = p_customer_id
    );
END;
$$ LANGUAGE plpgsql STABLE;

-- 4. Создайте функцию, возвращающую таблицу из пяти самых дорогих товаров заданной категории (`RETURNS TABLE`).
-- Запрос:
CREATE OR REPLACE FUNCTION fn_top_5_expensive_products(p_category_id INTEGER)
RETURNS TABLE (
    product_id      INTEGER,
    product_name    VARCHAR,
    list_price      NUMERIC,
    category_id     INTEGER,
    sku             VARCHAR
) AS $$
BEGIN
    RETURN QUERY
    SELECT
        p.product_id,
        p.product_name,
        p.list_price,
        p.category_id,
        p.sku
    FROM products p
    WHERE p.category_id = p_category_id
      AND p.list_price IS NOT NULL
    ORDER BY p.list_price DESC
    LIMIT 5;
END;
$$ LANGUAGE plpgsql STABLE;

-- 5. Напишите функцию, которая по цене возвращает текстовую метку `бюджетный`, `средний` или `премиум`.
-- Запрос:
CREATE OR REPLACE FUNCTION fn_price_tier(p_list_price NUMERIC)
RETURNS VARCHAR AS $$
BEGIN
    IF p_list_price IS NULL OR p_list_price < 0 THEN
        RETURN NULL;
    END IF;
    IF p_list_price <= 500 THEN
        RETURN 'бюджетный';
    ELSIF p_list_price <= 2000 THEN
        RETURN 'средний';
    ELSE
        RETURN 'премиум';
    END IF;
END;
$$ LANGUAGE plpgsql IMMUTABLE;

-- 6. Создайте процедуру `sp_hide_review(p_review_id BIGINT)`, которая меняет `is_published` на `FALSE`.
-- Запрос:

CREATE OR REPLACE PROCEDURE sp_hide_review(p_review_id BIGINT)
LANGUAGE plpgsql
AS $$
BEGIN
    UPDATE reviews
    SET is_published = FALSE
    WHERE review_id = p_review_id;
    IF NOT FOUND THEN
        RAISE NOTICE 'Отзыв с ID % не найден — изменений нет.', p_review_id;
    END IF;
END;
$$;

-- 7. Доработайте процедуру: если отзыв не найден, выдавайте понятную ошибку (`RAISE EXCEPTION`).
-- Запрос:
CREATE OR REPLACE PROCEDURE sp_hide_review(p_review_id BIGINT)
LANGUAGE plpgsql
AS $$
DECLARE
    v_rows_affected INTEGER;
BEGIN
    UPDATE reviews
    SET is_published = FALSE
    WHERE review_id = p_review_id;

    GET DIAGNOSTICS v_rows_affected = ROW_COUNT;

    IF v_rows_affected = 0 THEN
        RAISE EXCEPTION 'Отзыв с ID % не найден. Невозможно скрыть публикацию.', p_review_id
            USING ERRCODE = 'P0001'; 
    END IF;
END;
$$;

-- 8. Сравните вызовы `SELECT fn_...(...)` и `CALL sp_...(...)`. Объясните, чем функция отличается от процедуры.
-- Запрос:

--Функции (вызываются через SELECT, всегда возвращают значение, подходят для вычислений и встраиваются
--в запросы, могут быть IMMUTABLE/STABLE и участвовать в оптимизации) используют,
--когда нужно посчитать или получить данные.
--Процедуры (вызываются через CALL, не возвращают результат как функции, зато могут менять данные и
--управлять транзакциями) нужны для действий вроде обновления записей — как sp_hide_review,
--которая ставит is_published = FALSE и при отсутствии отзыва выбрасывает понятную ошибку.

-- ===========================================================================
-- Тема 24. Триггеры и автоматическая проверка данных
-- ===========================================================================

-- 1. Добавьте в `product_reviews` поле `updated_at TIMESTAMP`, допускающее `NULL`.
-- Запрос:

--CREATE TABLE product_reviews (
--review_id BIGINT GENERATED BY DEFAULT AS IDENTITY PRIMARY KEY,
--customer_id INTEGER,
--product_id INTEGER,
--rating SMALLINT,
--review_text TEXT,
--created_at TIMESTAMP
--);

ALTER TABLE product_reviews
ADD COLUMN updated_at TIMESTAMP NULL;

-- 2. Создайте триггерную функцию, автоматически обновляющую `updated_at` при изменении отзыва.
-- Запрос:
CREATE OR REPLACE FUNCTION set_updated_at()
RETURNS trigger
LANGUAGE plpgsql
AS $$
BEGIN
    NEW.updated_at := now();
    RETURN NEW;
END;
$$;

-- 3. Создайте `BEFORE UPDATE`-триггер на `product_reviews`, использующий эту функцию.
-- Запрос:

CREATE TRIGGER trg_product_reviews_updated_at
BEFORE UPDATE ON product_reviews
FOR EACH ROW
EXECUTE FUNCTION set_updated_at();

-- 4. Проверьте триггер двумя командами `UPDATE` и сравните даты изменения.
-- Запрос:
SELECT review_id, comment_text, created_at
FROM training_shop.product_reviews
WHERE review_id = 1;

UPDATE product_reviews
SET review_text = 'Отличный товар, рекомендую!'
WHERE review_id = 1;

SELECT review_id, comment_text, created_at
FROM training_shop.product_reviews
WHERE review_id = 1;

UPDATE training_shop.product_reviews
SET rating = 5
WHERE review_id = 1;

SELECT review_id, updated_at,
       round(extract(epoch FROM now() - updated_at)) AS seconds_since_update
FROM training_shop.product_reviews
WHERE review_id = 1;

-- 5. Создайте триггерную функцию, запрещающую отзыв о товаре, которого клиент **никогда не покупал**. Проверяйте наличие строки в `orders` и `order_items` со статусом заказа `completed`.
-- Запрос:

-- 6. Подключите проверку через `BEFORE INSERT`-триггер; протестируйте разрешённый и запрещённый случаи, выбирая пары клиент–товар на основе имеющихся данных.
-- Запрос:

-- 7. Объясните, чем `CHECK` отличается от триггера и почему условие о покупке нельзя реализовать обычным `CHECK`, обращающимся к другой таблице.
-- Запрос:

-- 8. Удалите созданный триггер проверки покупки (но не триггер `updated_at`) и объясните, зачем иногда отключают или заменяют бизнес-правила.
-- Запрос:


-- ===========================================================================
-- Тема 25. Итоговые задачи: аналитика уровня реального проекта
-- ===========================================================================

-- 1. **Выручка филиалов.** Для каждого филиала рассчитайте число завершённых заказов, число уникальных покупателей, общую выручку, средний чек и долю в выручке компании. Формула чека включает скидки и доставку.
-- Запрос:

-- 2. **Топ товаров.** Для каждого года найдите топ-3 товара по сумме продаж в завершённых заказах; покажите год, название, количество единиц, выручку и место в рейтинге.
-- Запрос:

-- 3. **Клиенты без активности.** Найдите клиентов, которые совершали заказы в 2024 или 2025 году, но не совершали ни одного заказа в 2026 году. Не путайте отсутствие заказов с отсутствием завершённых заказов.
-- Запрос:

-- 4. **Эффективность менеджеров.** Выведите для сотрудников количество обслуженных завершённых заказов и их суммарную стоимость. Сохраните сотрудников с нулевым результатом.
-- Запрос:

-- 5. **Качество доставки.** Для каждого перевозчика посчитайте число отправлений, среднюю продолжительность доставки по доставленным посылкам и долю отправлений, которые ещё в пути.
-- Запрос:

-- 6. **Возвраты.** Найдите 10 товаров с наибольшей долей возвращённых единиц относительно проданных единиц. Отдельно укажите, по каким статусам заказов вы считаете проданные позиции и почему.
-- Запрос:

-- 7. **Клиентская когорта.** Сгруппируйте клиентов по месяцу их первого завершённого заказа и посчитайте, сколько из них совершили повторный завершённый заказ в следующие 90 дней.
-- Запрос:

-- 8. **Сложный комплексный отчёт.** Для каждой корневой категории покажите оборот завершённых заказов за 2025 год, число уникальных покупателей, число возвращённых единиц и количество товаров с нулевым остатком во всех филиалах. Учитывайте вложенные категории и не допускайте умножения строк при соединении нескольких таблиц.
-- Запрос:

