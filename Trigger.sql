USE school_db;

CREATE TABLE grade_history (
    history_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    subject_id INT NOT NULL,
    old_mark DECIMAL(5,2),
    new_mark DECIMAL(5,2)
);
CREATE TRIGGER grade_update_trigger
AFTER UPDATE ON grades
FOR EACH ROW
INSERT INTO grade_history
    (student_id, subject_id, old_mark, new_mark)
VALUES
    (NEW.student_id, NEW.subject_id,
     OLD.mark, NEW.mark);