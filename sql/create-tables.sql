
BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE student';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/

-- Create student table
CREATE TABLE student (
    id         NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name VARCHAR2(100),
    last_name  VARCHAR2(100),
    email      VARCHAR2(100)
);

-- Insert sample data
INSERT INTO student (first_name, last_name, email) VALUES ('Matin', 'Ahmadi', 'matin@example.com');
INSERT INTO student (first_name, last_name, email) VALUES ('Sara', 'Dupont', 'sara.dupont@example.com');
INSERT INTO student (first_name, last_name, email) VALUES ('Karim', 'Benali', 'karim.benali@example.com');

COMMIT;
