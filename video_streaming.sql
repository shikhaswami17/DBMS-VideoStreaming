ymysql> USE video_streaming_db;
Database changed
mysql> CREATE TABLE USER (
    ->     user_id INT PRIMARY KEY AUTO_INCREMENT,
    ->     username VARCHAR(50) NOT NULL UNIQUE,
    ->     email VARCHAR(100) NOT NULL UNIQUE,
    ->     date_of_birth DATE,
    ->     join_date DATE DEFAULT (CURRENT_DATE),
    ->     gender CHAR(1) CHECK (gender IN ('M', 'F', 'O')),
    ->     contact_number VARCHAR(15)
    -> );
Query OK, 0 rows affected (0.05 sec)

mysql> CREATE TABLE CHANNEL (
    ->     channel_id INT PRIMARY KEY AUTO_INCREMENT,
    ->     channel_name VARCHAR(100) NOT NULL,
    ->     user_id INT NOT NULL,
    ->     created_date DATE DEFAULT (CURRENT_DATE),
    ->     description TEXT,
    ->     subscriber_count INT DEFAULT 0,
    ->     FOREIGN KEY (user_id) REFERENCES USER(user_id) ON DELETE CASCADE
    -> );
Query OK, 0 rows affected (0.05 sec)

mysql> CREATE TABLE VIDEO (
    ->     video_id INT PRIMARY KEY AUTO_INCREMENT,
    ->     title VARCHAR(200) NOT NULL,
    ->     channel_id INT NOT NULL,
    ->     upload_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    ->     duration INT NOT NULL, -- Duration in seconds
    ->     views INT DEFAULT 0,
    ->     description TEXT,
    ->     FOREIGN KEY (channel_id) REFERENCES CHANNEL(channel_id) ON DELETE CASCADE
    -> );
Query OK, 0 rows affected (0.06 sec)

mysql> CREATE TABLE LIKES (
    ->     like_id INT PRIMARY KEY AUTO_INCREMENT,
    ->     user_id INT NOT NULL,
    ->     video_id INT NOT NULL,
    ->     liked_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    ->     FOREIGN KEY (user_id) REFERENCES USER(user_id) ON DELETE CASCADE,
    ->     FOREIGN KEY (video_id) REFERENCES VIDEO(video_id) ON DELETE CASCADE,
    ->     UNIQUE(user_id, video_id) -- User can like a video only once
    -> );
Query OK, 0 rows affected (0.06 sec)

mysql> CREATE TABLE COMMENT (
    ->     comment_id INT PRIMARY KEY AUTO_INCREMENT,
    ->     user_id INT NOT NULL,
    ->     video_id INT NOT NULL,
    ->     comment_text TEXT NOT NULL,
    ->     comment_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    ->     FOREIGN KEY (user_id) REFERENCES USER(user_id) ON DELETE CASCADE,
    ->     FOREIGN KEY (video_id) REFERENCES VIDEO(video_id) ON DELETE CASCADE
    -> );
Query OK, 0 rows affected (0.06 sec)

mysql> CREATE TABLE SUBSCRIPTION (
    ->     subscription_id INT PRIMARY KEY AUTO_INCREMENT,
    ->     user_id INT NOT NULL,
    ->     channel_id INT NOT NULL,
    ->     subscribed_date DATE DEFAULT (CURRENT_DATE),
    ->     FOREIGN KEY (user_id) REFERENCES USER(user_id) ON DELETE CASCADE,
    ->     FOREIGN KEY (channel_id) REFERENCES CHANNEL(channel_id) ON DELETE CASCADE,
    ->     UNIQUE(user_id, channel_id) -- User can subscribe to a channel only once
    -> );
Query OK, 0 rows affected (0.05 sec)

mysql> ALTER TABLE VIDEO ADD COLUMN thumbnail_url VARCHAR(255);
Query OK, 0 rows affected (0.10 sec)
Records: 0  Duplicates: 0  Warnings: 0

mysql> ALTER TABLE CHANNEL MODIFY COLUMN description VARCHAR(500);
Query OK, 0 rows affected (0.12 sec)
Records: 0  Duplicates: 0  Warnings: 0

mysql> INSERT INTO USER (username, email, date_of_birth, gender, contact_number) VALUES
    -> ('tech_guru', 'tech@example.com', '1995-05-15', 'M', '9876543210'),
    -> ('cooking_queen', 'cook@example.com', '1992-08-22', 'F', '9876543211'),
    -> ('fitness_pro', 'fitness@example.com', '1998-03-10', 'M', '9876543212'),
    -> ('music_lover', 'music@example.com', '1990-12-05', 'F', '9876543213'),
    -> ('gamer_xyz', 'gamer@example.com', '2000-07-18', 'M', '9876543214');
Query OK, 5 rows affected (0.01 sec)
Records: 5  Duplicates: 0  Warnings: 0

mysql> INSERT INTO CHANNEL (channel_name, user_id, description) VALUES
    -> ('Tech Tutorials', 1, 'Learn programming and technology'),
    -> ('Delicious Recipes', 2, 'Cooking tutorials and recipes'),
    -> ('Fitness Journey', 3, 'Workout and health tips'),
    -> ('Music World', 4, 'Music covers and original songs'),
    -> ('Gaming Arena', 5, 'Gaming walkthroughs and reviews');
Query OK, 5 rows affected (0.01 sec)
Records: 5  Duplicates: 0  Warnings: 0

mysql> INSERT INTO VIDEO (title, channel_id, duration, description) VALUES
    -> ('Python Basics Tutorial', 1, 1800, 'Learn Python programming from scratch'),
    -> ('Advanced SQL Queries', 1, 2400, 'Master complex SQL queries'),
    -> ('Chocolate Cake Recipe', 2, 900, 'Delicious chocolate cake recipe'),
    -> ('Pasta Making', 2, 1200, 'How to make perfect pasta'),
    -> ('10 Min Home Workout', 3, 600, 'Quick workout routine at home'),
    -> ('Yoga for Beginners', 3, 1500, 'Introduction to yoga'),
    -> ('Guitar Tutorial', 4, 1800, 'Learn to play guitar'),
    -> ('GTA 5 Walkthrough Part 1', 5, 3600, 'Complete game walkthrough');
Query OK, 8 rows affected (0.00 sec)
Records: 8  Duplicates: 0  Warnings: 0

mysql> INSERT INTO LIKES (user_id, video_id) VALUES
    -> (2, 1), (3, 1), (4, 1), (5, 1),
    -> (1, 3), (3, 3), (5, 3),
    -> (1, 5), (2, 5), (4, 5),
    -> (1, 7), (2, 7), (3, 7),
    -> (2, 8), (3, 8), (4, 8);
Query OK, 16 rows affected (0.01 sec)
Records: 16  Duplicates: 0  Warnings: 0

mysql> INSERT INTO COMMENT (user_id, video_id, comment_text) VALUES
    -> (2, 1, 'Great tutorial! Very helpful for beginners.'),
    -> (3, 1, 'Clear explanation. Thanks for sharing!'),
    -> (1, 3, 'This cake looks amazing! Going to try it.'),
    -> (5, 3, 'Perfect recipe. Made it yesterday!'),
    -> (2, 5, 'Just what I needed. Quick and effective!'),
    -> (4, 7, 'Beautiful playing! Keep it up.'),
    -> (3, 8, 'Epic gameplay! Waiting for part 2.');
Query OK, 7 rows affected (0.01 sec)
Records: 7  Duplicates: 0  Warnings: 0

mysql> INSERT INTO SUBSCRIPTION (user_id, channel_id) VALUES
    -> (2, 1), (3, 1), (4, 1), (5, 1),
    -> (1, 2), (3, 2), (5, 2),
    -> (1, 3), (2, 3), (4, 3),
    -> (1, 4), (2, 4), (3, 4),
    -> (1, 5), (2, 5), (3, 5), (4, 5);
Query OK, 17 rows affected (0.01 sec)
Records: 17  Duplicates: 0  Warnings: 0

mysql> UPDATE CHANNEL SET subscriber_count = 4 WHERE channel_id = 1;
Query OK, 1 row affected (0.00 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql> UPDATE CHANNEL SET subscriber_count = 3 WHERE channel_id = 2;
Query OK, 1 row affected (0.01 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql> UPDATE CHANNEL SET subscriber_count = 3 WHERE channel_id = 3;
Query OK, 1 row affected (0.00 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql> UPDATE CHANNEL SET subscriber_count = 3 WHERE channel_id = 4;
Query OK, 1 row affected (0.01 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql> UPDATE CHANNEL SET subscriber_count = 4 WHERE channel_id = 5;
Query OK, 1 row affected (0.01 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql> UPDATE VIDEO SET views = 1250 WHERE video_id = 1;
Query OK, 1 row affected (0.01 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql> UPDATE VIDEO SET views = 890 WHERE video_id = 2;
Query OK, 1 row affected (0.00 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql> UPDATE VIDEO SET views = 2100 WHERE video_id = 3;
Query OK, 1 row affected (0.01 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql> UPDATE VIDEO SET views = 1560 WHERE video_id = 4;
Query OK, 1 row affected (0.02 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql> UPDATE VIDEO SET views = 3200 WHERE video_id = 5;
Query OK, 1 row affected (0.01 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql> UPDATE VIDEO SET views = 980 WHERE video_id = 6;
Query OK, 1 row affected (0.00 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql> UPDATE VIDEO SET views = 1750 WHERE video_id = 7;
Query OK, 1 row affected (0.01 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql> UPDATE VIDEO SET views = 4500 WHERE video_id = 8;
Query OK, 1 row affected (0.01 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql> SELECT * FROM USER WHERE gender = 'M';
+---------+-------------+---------------------+---------------+------------+--------+----------------+
| user_id | username    | email               | date_of_birth | join_date  | gender | contact_number |
+---------+-------------+---------------------+---------------+------------+--------+----------------+
|       1 | tech_guru   | tech@example.com    | 1995-05-15    | 2025-11-05 | M      | 9876543210     |
|       3 | fitness_pro | fitness@example.com | 1998-03-10    | 2025-11-05 | M      | 9876543212     |
|       5 | gamer_xyz   | gamer@example.com   | 2000-07-18    | 2025-11-05 | M      | 9876543214     |
+---------+-------------+---------------------+---------------+------------+--------+----------------+
3 rows in set (0.00 sec)

mysql> SELECT title, views FROM VIDEO ORDER BY views DESC;
+--------------------------+-------+
| title                    | views |
+--------------------------+-------+
| GTA 5 Walkthrough Part 1 |  4500 |
| 10 Min Home Workout      |  3200 |
| Chocolate Cake Recipe    |  2100 |
| Guitar Tutorial          |  1750 |
| Pasta Making             |  1560 |
| Python Basics Tutorial   |  1250 |
| Yoga for Beginners       |   980 |
| Advanced SQL Queries     |   890 |
+--------------------------+-------+
8 rows in set (0.00 sec)

mysql> SELECT * FROM VIDEO WHERE title LIKE '%Tutorial%';
+----------+------------------------+------------+---------------------+----------+-------+---------------------------------------+---------------+
| video_id | title                  | channel_id | upload_date         | duration | views | description                           | thumbnail_url |
+----------+------------------------+------------+---------------------+----------+-------+---------------------------------------+---------------+
|        1 | Python Basics Tutorial |          1 | 2025-11-05 22:27:20 |     1800 |  1250 | Learn Python programming from scratch | NULL          |
|        7 | Guitar Tutorial        |          4 | 2025-11-05 22:27:20 |     1800 |  1750 | Learn to play guitar                  | NULL          |
+----------+------------------------+------------+---------------------+----------+-------+---------------------------------------+---------------+
2 rows in set (0.00 sec)

mysql> SELECT V.video_id, V.title, V.views, C.channel_name, U.username
     FROM VIDEO V
    INNER JOIN CHANNEL C ON V.channel_id = C.channel_id
    INNER JOIN USER U ON C.user_id = U.user_id;
+----------+--------------------------+-------+-------------------+---------------+
| video_id | title                    | views | channel_name      | username      |
+----------+--------------------------+-------+-------------------+---------------+
|        1 | Python Basics Tutorial   |  1250 | Tech Tutorials    | tech_guru     |
|        2 | Advanced SQL Queries     |   890 | Tech Tutorials    | tech_guru     |
|        3 | Chocolate Cake Recipe    |  2100 | Delicious Recipes | cooking_queen |
|        4 | Pasta Making             |  1560 | Delicious Recipes | cooking_queen |
|        5 | 10 Min Home Workout      |  3200 | Fitness Journey   | fitness_pro   |
|        6 | Yoga for Beginners       |   980 | Fitness Journey   | fitness_pro   |
|        7 | Guitar Tutorial          |  1750 | Music World       | music_lover   |
|        8 | GTA 5 Walkthrough Part 1 |  4500 | Gaming Arena      | gamer_xyz     |
+----------+--------------------------+-------+-------------------+---------------+
8 rows in set (0.00 sec)

mysql> SELECT U.username, C.channel_name
    FROM USER U
    LEFT JOIN CHANNEL C ON U.user_id = C.user_id;
+---------------+-------------------+
| username      | channel_name      |
+---------------+-------------------+
| cooking_queen | Delicious Recipes |
| fitness_pro   | Fitness Journey   |
| gamer_xyz     | Gaming Arena      |
| music_lover   | Music World       |
| tech_guru     | Tech Tutorials    |
+---------------+-------------------+
5 rows in set (0.00 sec)

mysql> SELECT C.channel_name, COUNT(V.video_id) AS total_videos
    -> FROM CHANNEL C
    -> LEFT JOIN VIDEO V ON C.channel_id = V.channel_id
    -> GROUP BY C.channel_id, C.channel_n
    -> SELECT C.channel_name, COUNT(V.video_id) AS total_videos
    -> FROM CHANNEL C
    -> LEFT JOIN VIDEO V ON C.channel_id = V.channel_id
    -> GROUP BY C.channel_id, C.channel_name;
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near 'SELECT C.channel_name, COUNT(V.video_id) AS total_videos
FROM CHANNEL C
LEFT JOI' at line 5
mysql> SELECT C.channel_name, COUNT(V.video_id) AS total_videos
    -> FROM CHANNEL C
    -> LEFT JOIN VIDEO V ON C.channel_id = V.channel_id
    -> GROUP BY C.channel_id, C.channel_name;
+-------------------+--------------+
| channel_name      | total_videos |
+-------------------+--------------+
| Tech Tutorials    |            2 |
| Delicious Recipes |            2 |
| Fitness Journey   |            2 |
| Music World       |            1 |
| Gaming Arena      |            1 |
+-------------------+--------------+
5 rows in set (0.00 sec)

mysql> SELECT C.channel_name, COUNT(V.video_id) AS total_videos
    -> FROM CHANNEL C
    -> INNER JOIN VIDEO V ON C.channel_id = V.channel_id
    -> GROUP BY C.channel_id, C.channel_name
    -> HAVING COUNT(V.video_id) > 1;
+-------------------+--------------+
| channel_name      | total_videos |
+-------------------+--------------+
| Tech Tutorials    |            2 |
| Delicious Recipes |            2 |
| Fitness Journey   |            2 |
+-------------------+--------------+
3 rows in set (0.00 sec)

mysql> SELECT C.channel_name, AVG(V.views) AS avg_views, SUM(V.views) AS total_views
    -> FROM CHANNEL C
    -> INNER JOIN VIDEO V ON C.channel_id = V.channel_id
    -> GROUP BY C.channel_id, C.channel_name
    -> ORDER BY avg_views DESC;
+-------------------+-----------+-------------+
| channel_name      | avg_views | total_views |
+-------------------+-----------+-------------+
| Gaming Arena      | 4500.0000 |        4500 |
| Fitness Journey   | 2090.0000 |        4180 |
| Delicious Recipes | 1830.0000 |        3660 |
| Music World       | 1750.0000 |        1750 |
| Tech Tutorials    | 1070.0000 |        2140 |
+-------------------+-----------+-------------+
5 rows in set (0.00 sec)

mysql> SELECT V.title, COUNT(L.like_id) AS like_count
    -> FROM VIDEO V
    -> LEFT JOIN LIKES L ON V.video_id = L.video_id
    -> GROUP BY V.video_id, V.title
    -> HAVING COUNT(L.like_id) > (
    ->     SELECT AVG(like_count)
    ->     FROM (
    ->         SELECT COUNT(like_id) AS like_count
    ->         FROM LIKES
    ->         GROUP BY video_id
    ->     ) AS avg_likes
    -> );
+------------------------+------------+
| title                  | like_count |
+------------------------+------------+
| Python Basics Tutorial |          4 |
+------------------------+------------+
1 row in set (0.00 sec)

mysql> SELECT V.title, U.username, CM.comment_text, CM.comment_date
    -> FROM VIDEO V
    -> INNER JOIN COMMENT CM ON V.video_id = CM.video_id
    -> INNER JOIN USER U ON CM.user_id = U.user_id
    -> ORDER BY CM.comment_date DESC;
+--------------------------+---------------+---------------------------------------------+---------------------+
| title                    | username      | comment_text                                | comment_date        |
+--------------------------+---------------+---------------------------------------------+---------------------+
| Python Basics Tutorial   | cooking_queen | Great tutorial! Very helpful for beginners. | 2025-11-05 22:27:33 |
| 10 Min Home Workout      | cooking_queen | Just what I needed. Quick and effective!    | 2025-11-05 22:27:33 |
| Python Basics Tutorial   | fitness_pro   | Clear explanation. Thanks for sharing!      | 2025-11-05 22:27:33 |
| GTA 5 Walkthrough Part 1 | fitness_pro   | Epic gameplay! Waiting for part 2.          | 2025-11-05 22:27:33 |
| Chocolate Cake Recipe    | gamer_xyz     | Perfect recipe. Made it yesterday!          | 2025-11-05 22:27:33 |
| Guitar Tutorial          | music_lover   | Beautiful playing! Keep it up.              | 2025-11-05 22:27:33 |
| Chocolate Cake Recipe    | tech_guru     | This cake looks amazing! Going to try it.   | 2025-11-05 22:27:33 |
+--------------------------+---------------+---------------------------------------------+---------------------+
7 rows in set (0.00 sec)

mysql> SELECT V.title, COUNT(L.like_id) AS like_count
    -> FROM VIDEO V
    -> LEFT JOIN LIKES L ON V.video_id = L.video_id
    -> GROUP BY V.video_id, V.title
    -> HAVING COUNT(L.like_id) > (
    ->     SELECT AVG(like_count)
    ->     FROM (
    ->         SELECT COUNT(like_id) AS like_count
    ->         FROM LIKES
    ->         GROUP BY video_id
    ->     ) AS avg_likes
    -> );
+------------------------+------------+
| title                  | like_count |
+------------------------+------------+
| Python Basics Tutorial |          4 |
+------------------------+------------+
1 row in set (0.00 sec)

mysql> SELECT DISTINCT U.username, 'Liked' AS action
    -> FROM USER U
    -> INNER JOIN LIKES L ON U.user_id = L.user_id
    -> WHERE L.video_id = 1
    -> UNION
    -> SELECT DISTINCT U.username, 'Commented' AS action
    -> FROM USER U
    -> INNER JOIN COMMENT C ON U.user_id = C.user_id
    -> WHERE C.video_id = 1;
+---------------+-----------+
| username      | action    |
+---------------+-----------+
| cooking_queen | Liked     |
| fitness_pro   | Liked     |
| music_lover   | Liked     |
| gamer_xyz     | Liked     |
| cooking_queen | Commented |
| fitness_pro   | Commented |
+---------------+-----------+
6 rows in set (0.00 sec)

mysql> SELECT U.username
    -> FROM USER U
    -> INNER JOIN SUBSCRIPTION S ON U.user_id = S.user_id
    -> INNER JOIN CHANNEL C ON S.channel_id = C.channel_id
    -> WHERE C.user_id = 1;
+---------------+
| username      |
+---------------+
| cooking_queen |
| fitness_pro   |
| music_lover   |
| gamer_xyz     |
+---------------+
4 rows in set (0.00 sec)

mysql> Most popular videos (trending)
[1]+  Stopped                 mysql -u root -p
shikha17@fedora:~$ SELECT V.title, V.views, COUNT(L.like_id) AS likes
FROM VIDEO V
LEFT JOIN LIKES L ON V.video_id = L.video_id
GROUP BY V.video_id, V.title, V.views
ORDER BY V.views DESC, likes DESC
LIMIT 5;
bash: syntax error near unexpected token `('
bash: FROM: command not found...
bash: LEFT: command not found...
bash: GROUP: command not found...
bash: ORDER: command not found...
bash: LIMIT: command not found...
shikha17@fedora:~$ mysql -u root -p
Enter password: 
ERROR 1045 (28000): Access denied for user 'root'@'localhost' (using password: YES)
shikha17@fedora:~$ mysql -u root -p
Enter password: 
Welcome to the MySQL monitor.  Commands end with ; or \g.
Your MySQL connection id is 13
Server version: 8.0.42 Source distribution

Copyright (c) 2000, 2025, Oracle and/or its affiliates.

Oracle is a registered trademark of Oracle Corporation and/or its
affiliates. Other names may be trademarks of their respective
owners.

Type 'help;' or '\h' for help. Type '\c' to clear the current input statement.

mysql> SELECT V.title, V.views, COUNT(L.like_id) AS likes
    -> FROM VIDEO V
    -> LEFT JOIN LIKES L ON V.video_id = L.video_id
    -> GROUP BY V.video_id, V.title, V.views
    -> ORDER BY V.views DESC, likes DESC
    -> LIMIT 5;
ERROR 1046 (3D000): No database selected
mysql> USE video_streaming_db;
Reading table information for completion of table and column names
You can turn off this feature to get a quicker startup with -A

Database changed
mysql> SELECT V.title, V.views, COUNT(L.like_id) AS likes FROM VIDEO V LEFT JOIN LIKES L ON V.video_id = L.video_id GROUP BY V.video_id, V.title, V.views ORDER BY V.views
DESC, likes DESC LIMIT 5;
+--------------------------+-------+-------+
| title                    | views | likes |
+--------------------------+-------+-------+
| GTA 5 Walkthrough Part 1 |  4500 |     3 |
| 10 Min Home Workout      |  3200 |     3 |
| Chocolate Cake Recipe    |  2100 |     3 |
| Guitar Tutorial          |  1750 |     3 |
| Pasta Making             |  1560 |     0 |
+--------------------------+-------+-------+
5 rows in set (0.01 sec)

mysql> SELECT V.title, V.views, COUNT(L.like_id) AS likes
    -> FROM VIDEO V
    -> LEFT JOIN LIKES L ON V.video_id = L.video_id
    -> GROUP BY V.video_id, V.title, V.views
    -> ORDER BY V.views DESC, likes DESC
    -> LIMIT 5;
+--------------------------+-------+-------+
| title                    | views | likes |
+--------------------------+-------+-------+
| GTA 5 Walkthrough Part 1 |  4500 |     3 |
| 10 Min Home Workout      |  3200 |     3 |
| Chocolate Cake Recipe    |  2100 |     3 |
| Guitar Tutorial          |  1750 |     3 |
| Pasta Making             |  1560 |     0 |
+--------------------------+-------+-------+
5 rows in set (0.00 sec)

mysql> DELIMITER //
mysql> 
mysql> CREATE PROCEDURE update_video_views(IN vid INT)
    -> BEGIN
    ->     UPDATE VIDEO 
    ->     SET views = views + 1 
    ->     WHERE video_id = vid;
    ->     
    ->     SELECT CONCAT('Views updated for video ID: ', vid) AS message;
    -> END //
Query OK, 0 rows affected (0.01 sec)

mysql> 
mysql> DELIMITER ;
mysql> 
mysql> -- Execute Procedure
mysql> CALL update_video_views(1);
+-------------------------------+
| message                       |
+-------------------------------+
| Views updated for video ID: 1 |
+-------------------------------+
1 row in set (0.01 sec)

Query OK, 0 rows affected (0.01 sec)

mysql> DELIMITER //
mysql> 
mysql> CREATE FUNCTION calculate_channel_rating(cid INT)
    -> RETURNS DECIMAL(5,2)
    -> DETERMINISTIC
    -> BEGIN
    ->     DECLARE avg_views DECIMAL(10,2);
    ->     DECLARE total_likes INT;
    ->     DECLARE rating DECIMAL(5,2);
    ->     
    ->     SELECT AVG(V.views), COUNT(L.like_id)
    ->     INTO avg_views, total_likes
    ->     FROM VIDEO V
    ->     LEFT JOIN LIKES L ON V.video_id = L.video_id
    ->     WHERE V.channel_id = cid;
    ->     
    ->     SET rating = (avg_views / 100) + (total_likes * 0.5);
    ->     
    ->     RETURN IFNULL(rating, 0);
    -> END //
Query OK, 0 rows affected (0.01 sec)

mysql> 
mysql> DELIMITER ;
mysql> 
mysql> -- Use Function
mysql> SELECT channel_name, calculate_channel_rating(channel_id) AS rating
    -> FROM CHANNEL;
+-------------------+--------+
| channel_name      | rating |
+-------------------+--------+
| Tech Tutorials    |  13.79 |
| Delicious Recipes |  21.15 |
| Fitness Journey   |  27.95 |
| Music World       |  19.00 |
| Gaming Arena      |  46.50 |
+-------------------+--------+
5 rows in set (0.00 sec)

mysql> DELIMITER //
mysql> 
mysql> CREATE PROCEDURE display_channel_videos(IN cid INT)
    -> BEGIN
    ->     DECLARE done INT DEFAULT FALSE;
    ->     DECLARE vid INT;
    ->     DECLARE vtitle VARCHAR(200);
    ->     DECLARE vviews INT;
    ->     
    ->     DECLARE video_cursor CURSOR FOR
    ->         SELECT video_id, title, views
    ->         FROM VIDEO
    ->         WHERE channel_id = cid;
    ->     
    ->     DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;
    ->     
    ->     OPEN video_cursor;
    ->     
    ->     read_loop: LOOP
    ->         FETCH video_cursor INTO vid, vtitle, vviews;
    ->         IF done THEN
    ->             LEAVE read_loop;
    ->         END IF;
    ->         SELECT vid AS VideoID, vtitle AS Title, vviews AS Views;
    ->     END LOOP;
    ->     
    ->     CLOSE video_cursor;
    -> END //
Query OK, 0 rows affected (0.02 sec)

mysql> 
mysql> DELIMITER ;
mysql> 
mysql> -- Execute Cursor Procedure
mysql> CALL display_channel_videos(1);
+---------+------------------------+-------+
| VideoID | Title                  | Views |
+---------+------------------------+-------+
|       1 | Python Basics Tutorial |  1251 |
+---------+------------------------+-------+
1 row in set (0.00 sec)

+---------+----------------------+-------+
| VideoID | Title                | Views |
+---------+----------------------+-------+
|       2 | Advanced SQL Queries |   890 |
+---------+----------------------+-------+
1 row in set (0.00 sec)

Query OK, 0 rows affected (0.00 sec)

mysql> DELIMITER //
mysql> 
mysql> CREATE TRIGGER update_subscriber_count_insert
    -> AFTER INSERT ON SUBSCRIPTION
    -> FOR EACH ROW
    -> BEGIN
    ->     UPDATE CHANNEL
    ->     SET subscriber_count = subscriber_count + 1
    ->     WHERE channel_id = NEW.channel_id;
    -> END //
Query OK, 0 rows affected (0.01 sec)

mysql> 
mysql> CREATE TRIGGER update_subscriber_count_delete
    -> AFTER DELETE ON SUBSCRIPTION
    -> FOR EACH ROW
    -> BEGIN
    ->     UPDATE CHANNEL
    ->     SET subscriber_count = subscriber_count - 1
    ->     WHERE channel_id = OLD.channel_id;
    -> END //
Query OK, 0 rows affected (0.02 sec)

mysql> 
mysql> DELIMITER ;
mysql> 
mysql> -- Test Trigger
mysql> INSERT INTO SUBSCRIPTION (user_id, channel_id) VALUES (4, 2);
Query OK, 1 row affected (0.00 sec)

mysql> SELECT subscriber_count FROM CHANNEL WHERE channel_id = 2;
+------------------+
| subscriber_count |
+------------------+
|                4 |
+------------------+
1 row in set (0.00 sec)

mysql> DELIMITER //
mysql> 
mysql> CREATE PROCEDURE add_like_with_exception(IN uid INT, IN vid INT)
    -> BEGIN
    ->     DECLARE EXIT HANDLER FOR SQLEXCEPTION
    ->     BEGIN
    ->         ROLLBACK;
    ->         SELECT 'Error: Unable to add like. User may have already liked this video.' AS error_message;
    ->     END;
    ->     
    ->     START TRANSACTION;
    ->     
    ->     INSERT INTO LIKES (user_id, video_id) VALUES (uid, vid);
    ->     
    ->     COMMIT;
    ->     SELECT 'Like added successfully!' AS success_message;
    -> END //
Query OK, 0 rows affected (0.01 sec)

mysql> 
mysql> DELIMITER ;
mysql> 
mysql> -- Test Exception Handling
mysql> CALL add_like_with_exception(2, 1); -- Should fail as duplicate
+--------------------------------------------------------------------+
| error_message                                                      |
+--------------------------------------------------------------------+
| Error: Unable to add like. User may have already liked this video. |
+--------------------------------------------------------------------+
1 row in set (0.01 sec)

Query OK, 0 rows affected (0.01 sec)

mysql> CALL add_like_with_exception(1, 2); -- Should succeed
+--------------------------+
| success_message          |
+--------------------------+
| Like added successfully! |
+--------------------------+
1 row in set (0.01 sec)

Query OK, 0 rows affected (0.01 sec)

mysql> DELIMITER //
mysql> 
mysql> CREATE PROCEDURE create_channel_with_video(
    ->     IN uid INT,
    ->     IN cname VARCHAR(100),
    ->     IN cdesc TEXT,
    ->     IN vtitle VARCHAR(200),
    ->     IN vduration INT,
    ->     IN vdesc TEXT
    -> )
    -> BEGIN
    ->     DECLARE EXIT HANDLER FOR SQLEXCEPTION
    ->     BEGIN
    ->         ROLLBACK;
    ->         SELECT 'Transaction failed. Changes rolled back.' AS message;
    ->     END;
    ->     
    ->     START TRANSACTION;
    ->     
    ->     -- Create Channel
    ->     INSERT INTO CHANNEL (channel_name, user_id, description)
    ->     VALUES (cname, uid, cdesc);
    ->     
    ->     SAVEPOINT after_channel;
    ->     
    ->     -- Create Video for the channel
    ->     INSERT INTO VIDEO (title, channel_id, duration, description)
    ->     VALUES (vtitle, LAST_INSERT_ID(), vduration, vdesc);
    ->     
    ->     COMMIT;
    ->     SELECT 'Channel and video created successfully!' AS message;
    -> END //
Query OK, 0 rows affected (0.01 sec)

mysql> 
mysql> DELIMITER ;
mysql> 
mysql> -- Test Transaction
mysql> CALL create_channel_with_video(
    ->     1,
    ->     'New Tech Channel',
    ->     'Advanced technology tutorials',
    ->     'Introduction Video',
    ->     300,
    ->     'Welcome to our new channel'
    -> );
+-----------------------------------------+
| message                                 |
+-----------------------------------------+
| Channel and video created successfully! |
+-----------------------------------------+
1 row in set (0.01 sec)

Query OK, 0 rows affected (0.01 sec)

mysql> 

