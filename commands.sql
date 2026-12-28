show DATABASES;

use tierdatabase;

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100) NOT NULL
);

INSERT INTO users (username, password, email) 
VALUES 
('Gulshan', 'Gulshan@467', 'gulshankumar24277@gmail.com'),
('Naresh', 'Naresh#093', 'naresh@example.com'),
('Surya', 'Surya123', 'surya@example.com');

SELECT * FROM users;