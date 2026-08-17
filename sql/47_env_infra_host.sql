-- 47: per-host detail table — env_infra stays the system-grained truth,
-- this child preserves the one-row-per-host split from the v4 workbook.
BEGIN
  EXECUTE IMMEDIATE '
  CREATE TABLE env_infra_host (
    env         VARCHAR2(12)  NOT NULL,
    layer       VARCHAR2(30)  NOT NULL,
    system_name VARCHAR2(60)  NOT NULL,
    host_seq    NUMBER        NOT NULL,
    host        VARCHAR2(200) NOT NULL,
    host_type   VARCHAR2(20),
    CONSTRAINT pk_env_infra_host PRIMARY KEY (env, layer, system_name, host_seq)
  )';
EXCEPTION WHEN OTHERS THEN IF SQLCODE != -955 THEN RAISE; END IF; END;
/
