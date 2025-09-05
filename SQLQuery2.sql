CREATE TABLE persons (
	id INT not null,
	person_name VARCHAR(50) not null,
	birth_date DATE,
	phone VARCHAR(15) NOT NULL,
	CONSTRAINT pk_person PRIMARY KEY (id)
)

SELECT * FROM persons