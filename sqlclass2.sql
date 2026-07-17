CREATE ROLE 'read_only_role';
CREATE ROLE 'data_entry_role';
CREATE ROLE 'admin_role';

GRANT SELECT ON security_lab.* TO 'read_only_role';
GRANT SELECT, INSERT, UPDATE ON security_lab.* TO 'data_entry_role';
GRANT ALL PRIVILEGES ON security_lab.* TO 'admin_role';
CREATE USER 'alice'@'%' IDENTIFIED BY 'AlicePass!23';
GRANT 'data_entry_role' TO 'alice'@'%';

SET DEFAULT ROLE 'data_entry_role' TO 'alice'@'%';

SET ROLE 'data_entry_role';
-- or activate every role granted to the current user:
SET ROLE ALL;
SHOW GRANTS FOR 'alice'@'%';