##Сгенерированный DDL - скрипт базы данных
CREATE TABLE carrier 
    (
     carrier_id INTEGER NOT NULL AUTO_INCREMENT, 
     company_name VARCHAR (255) NOT NULL , 
     legal_address VARCHAR (500) NOT NULL , 
     inn VARCHAR (12) NOT NULL , 
     owner_fio VARCHAR (255) NOT NULL , 
     phone VARCHAR (20) NOT NULL , 
     email VARCHAR (255) NOT NULL,
     PRIMARY KEY (carrier_id)
    );

CREATE TABLE bus 
    (
     bus_id INTEGER NOT NULL AUTO_INCREMENT, 
     brand VARCHAR (100) NOT NULL , 
     state_registration_number VARCHAR (15) NOT NULL , 
     total_seats INTEGER NOT NULL , 
     carrier_id INTEGER NOT NULL,
     PRIMARY KEY (bus_id),
     CONSTRAINT bus_carrier_FK FOREIGN KEY (carrier_id) REFERENCES carrier(carrier_id)
    );

CREATE TABLE passenger 
    (
     passenger_id INTEGER NOT NULL AUTO_INCREMENT, 
     passenger_fio VARCHAR (255) NOT NULL , 
     citizenship VARCHAR (150) NOT NULL , 
     birth_date DATE NOT NULL , 
     gender VARCHAR (20) NOT NULL , 
     document_type VARCHAR (50) NOT NULL , 
     document_number VARCHAR (22) NOT NULL , 
     phone VARCHAR (20) NOT NULL , 
     email VARCHAR (255) NOT NULL,
     PRIMARY KEY (passenger_id)
    );

CREATE TABLE route 
    (
     route_id INTEGER NOT NULL AUTO_INCREMENT, 
     route_number VARCHAR (20) NOT NULL , 
     departure_station VARCHAR (150) NOT NULL , 
     arrival_station VARCHAR (150) NOT NULL , 
     travel_time INTEGER NOT NULL,
     PRIMARY KEY (route_id)
    );

CREATE TABLE trip 
    (
     trip_id INTEGER NOT NULL AUTO_INCREMENT, 
     trip_date DATE NOT NULL , 
     departure_time TIME NOT NULL , 
     trip_status VARCHAR (50) NOT NULL , 
     base_price DECIMAL (10,2) NOT NULL , 
     bus_id INTEGER NOT NULL , 
     route_id INTEGER NOT NULL,
     PRIMARY KEY (trip_id),
     CONSTRAINT trip_bus_FK FOREIGN KEY (bus_id) REFERENCES bus(bus_id),
     CONSTRAINT trip_route_FK FOREIGN KEY (route_id) REFERENCES route(route_id)
    );

CREATE TABLE ticket 
    (
     ticket_id INTEGER NOT NULL AUTO_INCREMENT, 
     seat_number INTEGER NOT NULL , 
     ticket_status VARCHAR (30) NOT NULL , 
     final_price DECIMAL (10,2) NOT NULL , 
     discount BIT NOT NULL , 
     registration_time TIME NOT NULL , 
     trip_id INTEGER NOT NULL , 
     passenger_id INTEGER NOT NULL,
     PRIMARY KEY (ticket_id),
     CONSTRAINT ticket_passenger_FK FOREIGN KEY (passenger_id) REFERENCES passenger(passenger_id),
     CONSTRAINT ticket_trip_FK FOREIGN KEY (trip_id) REFERENCES trip(trip_id)
    );


SQL код создания таблиц с учетом ограничений
--1. Таблица перевозчиков (добавлена уникальность inn)
CREATE TABLE carrier 
    (
     carrier_id INTEGER NOT NULL AUTO_INCREMENT, 
     company_name VARCHAR(255) NOT NULL, 
     legal_address VARCHAR(500) NOT NULL, 
     inn VARCHAR(12) NOT NULL UNIQUE,  -- Добавлено UNIQUE
     owner_fio VARCHAR(255) NOT NULL, 
     phone VARCHAR(20) NOT NULL, 
     email VARCHAR(255) NOT NULL,
     PRIMARY KEY (carrier_id)
    );
--2. Таблица автобусов ( добавлена уникальность state_registration_number и ограничение мест)
CREATE TABLE bus 
    (
     bus_id INTEGER NOT NULL AUTO_INCREMENT, 
     brand VARCHAR(100) NOT NULL, 
     state_registration_number VARCHAR(15) NOT NULL UNIQUE,  -- Добавлено UNIQUE
     total_seats INTEGER NOT NULL CHECK (total_seats BETWEEN 1 AND 50),  -- Ограничение до 50 мест
     carrier_id INTEGER NOT NULL,
     PRIMARY KEY (bus_id),
     CONSTRAINT bus_carrier_FK FOREIGN KEY (carrier_id) REFERENCES carrier(carrier_id)
    );
-- 3. Таблица пассажиров ( добавлена уникальность document_number)
CREATE TABLE passenger 
    (
     passenger_id INTEGER NOT NULL AUTO_INCREMENT, 
     passenger_fio VARCHAR(255) NOT NULL, 
     citizenship VARCHAR(150) NOT NULL, 
     birth_date DATE NOT NULL, 
     gender ENUM('мужской', 'женский') NOT NULL,
     document_type ENUM('Паспорт', 'Свидетельство о рождении', 'Загранпаспорт') NOT NULL,
     document_number VARCHAR(22) NOT NULL UNIQUE,  -- Добавлено UNIQUE
     phone VARCHAR(20) NOT NULL, 
     email VARCHAR(255) NOT NULL,
     PRIMARY KEY (passenger_id)
    );
-- 4. Таблица маршрутов 
CREATE TABLE route 
    (
     route_id INTEGER NOT NULL AUTO_INCREMENT, 
     route_number VARCHAR(20) NOT NULL, 
     departure_station ENUM(
         'Ярославль', 'Углич', 'Москва', 'Санкт-Петербург', 'Новосибирск',
         'Екатеринбург', 'Казань', 'Нижний Новгород', 'Челябинск', 'Омск',
         'Самара', 'Ростов-на-Дону', 'Уфа', 'Красноярск', 'Воронеж',
         'Пермь', 'Волгоград', 'Кострома', 'Иваново', 'Владимир',
         'Тверь', 'Рыбинск', 'Тутаев', 'Мышкин', 'Переславль-Залесский',
         'Ростов Великий', 'Суздаль', 'Плес', 'Кинешма', 'Гаврилов-Ям'
     ) NOT NULL,
     arrival_station ENUM(
         'Ярославль', 'Углич', 'Москва', 'Санкт-Петербург', 'Новосибирск',
         'Екатеринбург', 'Казань', 'Нижний Новгород', 'Челябинск', 'Омск',
         'Самара', 'Ростов-на-Дону', 'Уфа', 'Красноярск', 'Воронеж',
         'Пермь', 'Волгоград', 'Кострома', 'Иваново', 'Владимир',
         'Тверь', 'Рыбинск', 'Тутаев', 'Мышкин', 'Переславль-Залесский',
         'Ростов Великий', 'Суздаль', 'Плес', 'Кинешма', 'Гаврилов-Ям'
     ) NOT NULL,
     travel_time INTEGER NOT NULL CHECK (travel_time > 0),
     PRIMARY KEY (route_id),
     CONSTRAINT different_stations CHECK (departure_station != arrival_station)
    );
-- 5. Таблица рейсов 
CREATE TABLE trip 
    (
     trip_id INTEGER NOT NULL AUTO_INCREMENT, 
     trip_date DATE NOT NULL, 
     departure_time TIME NOT NULL, 
     trip_status ENUM('Запланирован', 'Посадка', 'Выполнен', 'Отменен') NOT NULL DEFAULT 'Запланирован',
     base_price DECIMAL(10,2) NOT NULL CHECK (base_price >= 0),
     bus_id INTEGER NOT NULL, 
     route_id INTEGER NOT NULL,
     PRIMARY KEY (trip_id),
     CONSTRAINT trip_bus_FK FOREIGN KEY (bus_id) REFERENCES bus(bus_id),
     CONSTRAINT trip_route_FK FOREIGN KEY (route_id) REFERENCES route(route_id)
    );
-- 6. Таблица билетов 
CREATE TABLE ticket 
    (
     ticket_id INTEGER NOT NULL AUTO_INCREMENT, 
     seat_number INTEGER NOT NULL CHECK (seat_number > 0 AND seat_number <= 50),  -- Ограничение до 50
     ticket_status ENUM('Забронирован', 'Куплен', 'Возврат') NOT NULL DEFAULT 'Забронирован',
     final_price DECIMAL(10,2) NOT NULL CHECK (final_price >= 0),
     has_discount ENUM('да', 'нет') NOT NULL DEFAULT 'нет',
     registration_datetime DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,  -- Изменено на DATETIME
     trip_id INTEGER NOT NULL, 
     passenger_id INTEGER NOT NULL,
     PRIMARY KEY (ticket_id),
     CONSTRAINT ticket_passenger_FK FOREIGN KEY (passenger_id) REFERENCES passenger(passenger_id),
     CONSTRAINT ticket_trip_FK FOREIGN KEY (trip_id) REFERENCES trip(trip_id),
     CONSTRAINT unique_seat_per_trip UNIQUE (trip_id, seat_number)  -- Уникальность места в рейсе
    );
 
ПРИЛОЖЕНИЕ В
1. Триггер автоматического обновления статуса рейса
DELIMITER $$
-- Создаем триггер для автоматического обновления статуса рейса
CREATE TRIGGER update_trip_status_after_departure
BEFORE UPDATE ON trip
FOR EACH ROW
BEGIN
    DECLARE departure_datetime DATETIME;
    -- Создаем полную дату-время отправления
    SET departure_datetime = CONCAT(NEW.trip_date, ' ', NEW.departure_time);
    
    -- Если рейс в статусе "Посадка" и текущее время больше времени отправления
    IF NEW.trip_status = 'Посадка' AND NOW() > departure_datetime THEN
        SET NEW.trip_status = 'Выполнен';
    END IF;
END$$
-- Возвращаем стандартный разделитель
DELIMITER ;

2. Триггер проверки возраста пассажира
DELIMITER $$
-- Создаем триггер проверки возраста от 0 до 120 лет
CREATE TRIGGER check_passenger_age 
BEFORE INSERT ON passenger 
FOR EACH ROW 
BEGIN
    DECLARE age_in_days INT;
    
    -- Вычисляем возраст в днях
    SET age_in_days = DATEDIFF(CURDATE(), NEW.birth_date);
    -- Проверка 1: Возраст не может быть отрицательным (дата рождения в будущем)
    IF age_in_days < 0 THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Ошибка: Дата рождения не может быть в будущем (возраст меньше 0 лет)';
    -- Проверка 2: Возраст не должен превышать 120 лет (43800 дней)
    ELSEIF age_in_days > 43800 THEN  -- 120 лет * 365 дней + 30 високосных дней
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Ошибка: Возраст пассажира не должен превышать 120 лет';
    END IF;
END$$
-- Возвращаем стандартный разделитель
DELIMITER ;

3. Триггер автоматического расчета финальной цены
DELIMITER $$

-- Создаем триггер для автоматического расчета финальной цены
CREATE TRIGGER set_final_price
BEFORE INSERT ON ticket
FOR EACH ROW
BEGIN
    DECLARE base_price DECIMAL(10,2);
    
    -- Получаем базовую цену рейса из таблицы trip
    SELECT t.base_price INTO base_price
    FROM trip t
    WHERE t.trip_id = NEW.trip_id;
    
    -- Рассчитываем финальную цену в зависимости от наличия скидки
    IF NEW.has_discount = 'да' THEN
        SET NEW.final_price = base_price / 2;
    ELSE
        SET NEW.final_price = base_price;
    END IF;
END$$
-- Возвращаем стандартный разделитель
DELIMITER ;

4. Триггер проверки доступности места
DELIMITER $$

-- Создаем триггер для проверки доступности места
CREATE TRIGGER check_seat_availability
BEFORE INSERT ON ticket
FOR EACH ROW
BEGIN
    DECLARE total_seats INT;
    DECLARE seat_taken INT;
    
    -- Получаем общее количество мест в автобусе для данного рейса
    SELECT b.total_seats INTO total_seats
    FROM trip t
    JOIN bus b ON t.bus_id = b.bus_id
    WHERE t.trip_id = NEW.trip_id;
    
    -- Проверяем, что номер места не превышает общее количество мест
    IF NEW.seat_number > total_seats THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Номер места превышает количество мест в автобусе';
    END IF;
    
    -- Проверяем, не занято ли уже это место в данном рейсе
    SELECT COUNT(*) INTO seat_taken
    FROM ticket
    WHERE trip_id = NEW.trip_id 
      AND seat_number = NEW.seat_number
      AND ticket_status IN ('Забронирован', 'Куплен');
    
    -- Если место уже занято, вызываем ошибку
    IF seat_taken > 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Место уже занято другим пассажиром';
    END IF;
END$$

-- Возвращаем стандартный разделитель
DELIMITER;
 
ПРИЛОЖЕНИЕ Г
Отчет о проданных билетах за выбранный период
SELECT
    t.trip_date AS 'Дата рейса',
    r.route_number AS 'Номер маршрута',
    r.departure_station AS 'Отправление',
    r.arrival_station AS 'Прибытие',
    COUNT(tk.ticket_id) AS 'Количество проданных билетов',
    SUM(tk.final_price) AS 'Общая выручка',
    AVG(tk.final_price) AS 'Средняя цена билета',
    SUM(CASE WHEN tk.has_discount = 'да' THEN 1 ELSE 0 END) AS 'Билетов со скидкой'
FROM ticket tk
JOIN trip t ON tk.trip_id = t.trip_id
JOIN route r ON t.route_id = r.route_id
WHERE tk.ticket_status = 'Куплен'
    AND t.trip_date BETWEEN '2025-01-01 00:00:00' AND '2025-12-31 23:59:59'  -- Период можно изменить
GROUP BY t.trip_date, r.route_number, r.departure_station, r.arrival_station
ORDER BY t.trip_date DESC, SUM(tk.final_price) DESC;

Отчет о текущих бронированиях
SELECT
    tk.registration_datetime AS 'Дата бронирования',
    CONCAT(p.passenger_fio, ' (', p.document_number, ')') AS 'Пассажир',
    p.phone AS 'Телефон',
    t.trip_date AS 'Дата рейса',
    t.departure_time AS 'Время отправления',
    r.route_number AS 'Номер маршрута',
    CONCAT(r.departure_station, ' → ', r.arrival_station) AS 'Маршрут',
    tk.seat_number AS 'Место',
    tk.final_price AS 'Цена',
    TIMESTAMPDIFF(HOUR, NOW(), CONCAT(t.trip_date, ' ', t.departure_time)) AS 'Часов до отправления'
FROM ticket tk
JOIN passenger p ON tk.passenger_id = p.passenger_id
JOIN trip t ON tk.trip_id = t.trip_id
JOIN route r ON t.route_id = r.route_id
WHERE tk.ticket_status = 'Забронирован'
    AND t.trip_status IN ('Запланирован', 'Посадка')
    AND t.trip_date >= CURDATE()  -- Только будущие рейсы
ORDER BY tk.registration_datetime DESC;

Представление 1 (v_schedule)
CREATE VIEW v_schedule AS
SELECT
    t.trip_id,
    t.trip_date AS 'Дата',
    t.departure_time AS 'Время',
    r.route_number AS 'Маршрут',
    r.departure_station AS 'Откуда',
    r.arrival_station AS 'Куда',
    r.travel_time AS 'Время в пути (мин)',
    b.brand AS 'Автобус',
    b.state_registration_number AS 'Гос. номер',
    t.base_price AS 'Базовая цена',
    t.trip_status AS 'Статус рейса',
    b.total_seats AS 'Всего мест',
    (b.total_seats - COUNT(CASE WHEN tk.ticket_status IN ('Забронирован', 'Куплен') THEN 1 END)) AS 'Свободных мест'
FROM trip t
JOIN route r ON t.route_id = r.route_id
JOIN bus b ON t.bus_id = b.bus_id
LEFT JOIN ticket tk ON t.trip_id = tk.trip_id AND tk.ticket_status IN ('Забронирован', 'Куплен')
WHERE t.trip_date BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 7 DAY)  -- На 7 дней вперед
GROUP BY t.trip_id, t.trip_date, t.departure_time, r.route_number, r.departure_station, 
         r.arrival_station, r.travel_time, b.brand, b.state_registration_number, 
         t.base_price, t.trip_status, b.total_seats
ORDER BY t.trip_date, t.departure_time;

Представление 2 (v_trip_details)
CREATE VIEW v_trip_details AS
SELECT
    t.trip_id,
    CONCAT(r.departure_station, ' → ', r.arrival_station) AS 'Маршрут',
    t.trip_date AS 'Дата',
    t.departure_time AS 'Время отправления',
    t.trip_status AS 'Статус',
    c.company_name AS 'Перевозчик',
    b.brand AS 'Марка автобуса',
    b.state_registration_number AS 'Гос. номер',
    b.total_seats AS 'Всего мест',
    (SELECT COUNT(*) FROM ticket tk WHERE tk.trip_id = t.trip_id AND tk.ticket_status IN ('Забронирован', 'Куплен')) AS 'Занято мест'
FROM trip t
JOIN route r ON t.route_id = r.route_id
JOIN bus b ON t.bus_id = b.bus_id
JOIN carrier c ON b.carrier_id = c.carrier_id;

Представление 3 (v_available_seats)
CREATE VIEW v_available_seats AS
SELECT
    t.trip_id,
    t.trip_date,
    t.departure_time,
    r.route_number,
    s.seat_number AS 'Свободное место'
FROM trip t
JOIN route r ON t.route_id = r.route_id
CROSS JOIN (
    SELECT 1 AS seat_number UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION
    SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10 UNION
    SELECT 11 UNION SELECT 12 UNION SELECT 13 UNION SELECT 14 UNION SELECT 15 UNION
    SELECT 16 UNION SELECT 17 UNION SELECT 18 UNION SELECT 19 UNION SELECT 20 UNION
    SELECT 21 UNION SELECT 22 UNION SELECT 23 UNION SELECT 24 UNION SELECT 25 UNION
    SELECT 26 UNION SELECT 27 UNION SELECT 28 UNION SELECT 29 UNION SELECT 30 UNION
    SELECT 31 UNION SELECT 32 UNION SELECT 33 UNION SELECT 34 UNION SELECT 35 UNION
    SELECT 36 UNION SELECT 37 UNION SELECT 38 UNION SELECT 39 UNION SELECT 40 UNION
    SELECT 41 UNION SELECT 42 UNION SELECT 43 UNION SELECT 44 UNION SELECT 45 UNION
    SELECT 46 UNION SELECT 47 UNION SELECT 48 UNION SELECT 49 UNION SELECT 50
) s
LEFT JOIN ticket tk ON t.trip_id = tk.trip_id 
    AND s.seat_number = tk.seat_number 
    AND tk.ticket_status IN ('Забронирован', 'Куплен')
WHERE tk.ticket_id IS NULL
    AND s.seat_number <= (SELECT total_seats FROM bus WHERE bus_id = t.bus_id)
    AND t.trip_status IN ('Запланирован', 'Посадка')
ORDER BY t.trip_id, s.seat_number;
 
ПРИЛОЖЕНИЕ Д
Индексы
-- Индексы для таблицы ticket
CREATE INDEX idx_ticket_registration ON ticket(registration_datetime); -- по дате регистрации (отчетность по датам)
CREATE INDEX idx_ticket_status ON ticket(ticket_status);
CREATE INDEX idx_ticket_passenger ON ticket(passenger_id);
CREATE INDEX idx_ticket_trip ON ticket(trip_id);

-- Индексы для таблицы trip
CREATE INDEX idx_trip_date_status ON trip (trip_date, trip_status);
CREATE INDEX idx_trip_bus ON trip(bus_id);
CREATE INDEX idx_trip_route ON trip(route_id);

-- Индексы для таблицы bus
CREATE INDEX idx_bus_carrier ON bus(carrier_id);

-- Индексы для таблицы passenger
CREATE INDEX idx_passenger_fio ON passenger(passenger_fio(100));

-- Индексы для таблицы route
CREATE INDEX idx_route_stations ON route(departure_station, arrival_station);
 
ПРИЛОЖЕНИЕ Е
ТРАНЗАКЦИЯ БРОНИРОВАНИЯ
DELIMITER $$

CREATE PROCEDURE reserve_ticket(
    IN p_trip_id INT,
    IN p_passenger_id INT,
    IN p_seat_number INT,
    IN p_has_discount VARCHAR(3)
)
BEGIN
    DECLARE v_base_price DECIMAL(10,2);
    DECLARE v_final_price DECIMAL(10,2);
    DECLARE v_total_seats INT;
    DECLARE v_seat_taken INT;
    DECLARE v_error_message VARCHAR(255);
    
    -- Начало транзакции (БЕЗ SET TRANSACTION!)
    START TRANSACTION;
    
    -- ШАГ 1: Получение данных рейса
    SELECT t.base_price, b.total_seats
    INTO v_base_price, v_total_seats
    FROM trip t
    JOIN bus b ON t.bus_id = b.bus_id
    WHERE t.trip_id = p_trip_id
      AND t.trip_status IN ('Запланирован', 'Посадка')
    FOR UPDATE;
    
    IF v_base_price IS NULL THEN
        ROLLBACK;
        SET v_error_message = 'Ошибка: Рейс не найден или отменен';
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = v_error_message;
    END IF;
    
    -- ШАГ 2: Валидация номера места
    IF p_seat_number > v_total_seats OR p_seat_number < 1 THEN
        ROLLBACK;
        SET v_error_message = CONCAT('Ошибка: Место №', p_seat_number,
                                     ' не существует (мест: ', v_total_seats, ')');
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = v_error_message;
    END IF;
    
    -- ШАГ 3: Проверка занятости места
    SELECT COUNT(*) INTO v_seat_taken
    FROM ticket
    WHERE trip_id = p_trip_id
      AND seat_number = p_seat_number
      AND ticket_status IN ('Забронирован', 'Куплен')
    FOR UPDATE;
    
    IF v_seat_taken > 0 THEN
        ROLLBACK;
        SET v_error_message = CONCAT('Ошибка: Место №', p_seat_number,
                                     ' уже занято другим пассажиром');
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = v_error_message;
    END IF;
    
    -- ШАГ 4: Расчет цены
    IF p_has_discount = 'да' THEN
        SET v_final_price = v_base_price / 2;
    ELSE
        SET v_final_price = v_base_price;
    END IF;
    
    -- ШАГ 5: Вставка билета
    INSERT INTO ticket (trip_id, passenger_id, seat_number, ticket_status,
                        final_price, has_discount, registration_datetime)
    VALUES (p_trip_id, p_passenger_id, p_seat_number, 'Забронирован',
            v_final_price, p_has_discount, NOW());
    
    IF ROW_COUNT() = 0 THEN
        ROLLBACK;
        SET v_error_message = 'Ошибка: Не удалось создать билет';
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = v_error_message;
    END IF;
    
    -- Успех
    COMMIT;
    SELECT 'Успех: Билет успешно забронирован!' AS результат,
           p_trip_id AS reyid,
           p_seat_number AS mesto,
           v_final_price AS cena;

END$$

DELIMITER ;
