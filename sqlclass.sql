CREATE USER user_demo_1 IDENTIFIED BY 'user_pass_1';




GRANT SELECT
ON dbms_demo.student
TO user_demo_1;


use dbms_demo;
select * from student;


select user();


GRANT insert
ON dbms_demo.student
TO user_demo_1 ;


select * from student;



REVOKE SELECT
ON dbms_demo.student
from user_demo_1;