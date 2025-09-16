-- Generado por Oracle SQL Developer Data Modeler 24.3.1.351.0831
--   en:        2025-09-15 23:49:46 CLST
--   sitio:      Oracle Database 11g
--   tipo:      Oracle Database 11g



DROP TABLE AFP CASCADE CONSTRAINTS 
;

DROP TABLE ATENCION_MEDICA CASCADE CONSTRAINTS 
;

DROP TABLE COMUNA CASCADE CONSTRAINTS 
;

DROP TABLE CONSULTA_MEDICA CASCADE CONSTRAINTS 
;

DROP TABLE ESPECIALIDAD CASCADE CONSTRAINTS 
;

DROP TABLE EXAMENES_LABORATORIO CASCADE CONSTRAINTS 
;

DROP TABLE INSTITUCION_SALUD CASCADE CONSTRAINTS 
;

DROP TABLE MEDICO CASCADE CONSTRAINTS 
;

DROP TABLE PACIENTE CASCADE CONSTRAINTS 
;

DROP TABLE PAGO_ATENCION CASCADE CONSTRAINTS 
;

DROP TABLE REGION CASCADE CONSTRAINTS 
;

DROP TABLE SALUD_MENTAL CASCADE CONSTRAINTS 
;

DROP TABLE TIPO_ATENCION CASCADE CONSTRAINTS 
;

DROP TABLE TIPO_PACIENTE CASCADE CONSTRAINTS 
;

DROP TABLE TIPO_PAGO CASCADE CONSTRAINTS 
;

-- predefined type, no DDL - MDSYS.SDO_GEOMETRY

-- predefined type, no DDL - XMLTYPE

CREATE TABLE AFP 
    ( 
     id_afp     NUMBER (25)  NOT NULL , 
     nombre_afp VARCHAR2 (20 CHAR)  NOT NULL 
    ) 
;

ALTER TABLE AFP 
    ADD CONSTRAINT AFP_PK PRIMARY KEY ( id_afp ) ;

CREATE TABLE ATENCION_MEDICA 
    ( 
     id_aten_med           NUMBER  NOT NULL , 
     fecha_atencion        DATE  NOT NULL , 
     PAC_rut_paciente      NUMBER  NOT NULL , 
     TIPO_ATE_id_tipo_aten NUMBER  NOT NULL , 
     MED_rut_medico        NUMBER (8)  NOT NULL 
    ) 
;

ALTER TABLE ATENCION_MEDICA 
    ADD CONSTRAINT ATENCION_MEDICA_PK PRIMARY KEY ( id_aten_med ) ;

ALTER TABLE ATENCION_MEDICA 
    ADD CONSTRAINT ATEN_MED_id_atencion_medica_UN UNIQUE ( id_aten_med ) ;

CREATE TABLE COMUNA 
    ( 
     id_comuna        NUMBER  NOT NULL , 
     nombre_comuna    VARCHAR2 (20 CHAR)  NOT NULL , 
     REGION_id_region NUMBER  NOT NULL 
    ) 
;

ALTER TABLE COMUNA 
    ADD CONSTRAINT COMUNA_PK PRIMARY KEY ( id_comuna ) ;

ALTER TABLE COMUNA 
    ADD CONSTRAINT COM_nomb_com_UN UNIQUE ( nombre_comuna ) ;

CREATE TABLE CONSULTA_MEDICA 
    ( 
     id_tipo_atencion      NUMBER  NOT NULL , 
     historial_clinico     VARCHAR2 (20 CHAR)  NOT NULL , 
     TIPO_ATE_id_tipo_aten NUMBER  NOT NULL 
    ) 
;

ALTER TABLE CONSULTA_MEDICA 
    ADD CONSTRAINT CONSULTA_MEDICA_PKv1 PRIMARY KEY ( id_tipo_atencion ) ;

ALTER TABLE CONSULTA_MEDICA 
    ADD CONSTRAINT CON_MEDICA_PK UNIQUE ( id_tipo_atencion ) ;

ALTER TABLE CONSULTA_MEDICA 
    ADD CONSTRAINT CON_MEDICA_PKv2 UNIQUE ( TIPO_ATE_id_tipo_aten ) ;

CREATE TABLE ESPECIALIDAD 
    ( 
     id_especialidad   NUMBER (25)  NOT NULL , 
     tipo_especialidad VARCHAR2 (20 CHAR)  NOT NULL 
    ) 
;

ALTER TABLE ESPECIALIDAD 
    ADD CONSTRAINT ESPECIALIDAD_PK PRIMARY KEY ( id_especialidad ) ;

CREATE TABLE EXAMENES_LABORATORIO 
    ( 
     id_tipo_atencion               NUMBER  NOT NULL , 
     id_examenes                    NUMBER  NOT NULL , 
     nombre_examen                  VARCHAR2 (20 CHAR)  NOT NULL , 
     tipo_muestra                   VARCHAR2 (20 CHAR)  NOT NULL , 
     condiciones_preparacion        VARCHAR2 (20 CHAR)  NOT NULL , 
     resultados                     VARCHAR2 (20 CHAR)  NOT NULL , 
     TIPO_ATENCION_id_tipo_atencion NUMBER  NOT NULL 
    ) 
;

ALTER TABLE EXAMENES_LABORATORIO 
    ADD CONSTRAINT EXAM_LAB_PK PRIMARY KEY ( id_tipo_atencion ) ;

ALTER TABLE EXAMENES_LABORATORIO 
    ADD CONSTRAINT EXAMENES_LABORATORIO_PK UNIQUE ( id_examenes , TIPO_ATENCION_id_tipo_atencion ) ;

CREATE TABLE INSTITUCION_SALUD 
    ( 
     id_institucion NUMBER (25)  NOT NULL , 
     nombre_insti   VARCHAR2 (20 CHAR)  NOT NULL 
    ) 
;

ALTER TABLE INSTITUCION_SALUD 
    ADD CONSTRAINT INSTITUCION_SALUD_PK PRIMARY KEY ( id_institucion ) ;

CREATE TABLE MEDICO 
    ( 
     rut_medico           NUMBER (8)  NOT NULL , 
     digito_medico        VARCHAR2 (1 CHAR)  NOT NULL , 
     nombre_completo      VARCHAR2 (20 CHAR)  NOT NULL , 
     fecha_ingreso        DATE  NOT NULL , 
     ESPE_id_espe         NUMBER (25)  NOT NULL , 
     AFP_id_afp           NUMBER (25)  NOT NULL , 
     INSTI_SALUD_id_insti NUMBER (25)  NOT NULL , 
     MEDICO_rut_medico    NUMBER (8) 
    ) 
;

ALTER TABLE MEDICO 
    ADD 
    CHECK (digito_medico IN ('0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 'K')) 
;

ALTER TABLE MEDICO 
    ADD CONSTRAINT MEDICO_PK PRIMARY KEY ( rut_medico ) ;

CREATE TABLE PACIENTE 
    ( 
     rut_paciente                   NUMBER  NOT NULL , 
     digito_paciente                VARCHAR2 (1 CHAR)  NOT NULL , 
     nombre_completo                VARCHAR2 (20 CHAR)  NOT NULL , 
     genero                         VARCHAR2 (20 CHAR)  NOT NULL , 
     fecha_nacimiento               DATE  NOT NULL , 
     direccion                      VARCHAR2 (20 CHAR)  NOT NULL , 
     ficha_medica                   VARCHAR2 (20 CHAR)  NOT NULL , 
     COMUNA_id_comuna               NUMBER  NOT NULL , 
     TIPO_PACIENTE_id_tipo_paciente NUMBER  NOT NULL 
    ) 
;

ALTER TABLE PACIENTE 
    ADD 
    CHECK (digito_paciente IN ('0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 'K')) 
;

ALTER TABLE PACIENTE 
    ADD CONSTRAINT PACIENTE_PK PRIMARY KEY ( rut_paciente ) ;

CREATE TABLE PAGO_ATENCION 
    ( 
     id_pago                NUMBER  NOT NULL , 
     fecha_pago             DATE  NOT NULL , 
     monto_cancelado        NUMBER  NOT NULL , 
     id_atencion_med        NUMBER  NOT NULL , 
     TIPO_PAGO_id_tipo_pago NUMBER  NOT NULL , 
     id_atencion_medica     NUMBER  NOT NULL 
    ) 
;

ALTER TABLE PAGO_ATENCION 
    ADD CONSTRAINT PAGO_ATENCION_PK PRIMARY KEY ( id_pago ) ;

ALTER TABLE PAGO_ATENCION 
    ADD CONSTRAINT PA_AT_AT_ME_id_at_med_UN UNIQUE ( id_atencion_med ) ;

CREATE TABLE REGION 
    ( 
     id_region     NUMBER  NOT NULL , 
     nombre_region VARCHAR2 (20 CHAR)  NOT NULL 
    ) 
;

ALTER TABLE REGION 
    ADD CONSTRAINT REGION_PK PRIMARY KEY ( id_region ) ;

ALTER TABLE REGION 
    ADD CONSTRAINT REG_nomb_reg_UN UNIQUE ( nombre_region ) ;

CREATE TABLE SALUD_MENTAL 
    ( 
     id_tipo_atencion      NUMBER  NOT NULL , 
     hoja_clinica          VARCHAR2 (20 CHAR)  NOT NULL , 
     TIPO_ATE_id_tipo_aten NUMBER  NOT NULL 
    ) 
;

ALTER TABLE SALUD_MENTAL 
    ADD CONSTRAINT SALUD_MENTAL_PK PRIMARY KEY ( id_tipo_atencion ) ;

ALTER TABLE SALUD_MENTAL 
    ADD CONSTRAINT SALUD_MENTAL_PKv1 UNIQUE ( TIPO_ATE_id_tipo_aten ) ;

CREATE TABLE TIPO_ATENCION 
    ( 
     id_tipo_atencion NUMBER  NOT NULL , 
     tipo_atencion    VARCHAR2 (20 CHAR)  NOT NULL 
    ) 
;

ALTER TABLE TIPO_ATENCION 
    ADD CONSTRAINT TIPO_ATENCION_PK PRIMARY KEY ( id_tipo_atencion ) ;

CREATE TABLE TIPO_PACIENTE 
    ( 
     id_tipo_paciente NUMBER  NOT NULL , 
     tipo_paciente    VARCHAR2 (20 CHAR)  NOT NULL 
    ) 
;

ALTER TABLE TIPO_PACIENTE 
    ADD CONSTRAINT TIPO_PACIENTE_PK PRIMARY KEY ( id_tipo_paciente ) ;

CREATE TABLE TIPO_PAGO 
    ( 
     id_tipo_pago NUMBER  NOT NULL , 
     tipo_pago    VARCHAR2 (20 CHAR)  NOT NULL 
    ) 
;

ALTER TABLE TIPO_PAGO 
    ADD CONSTRAINT TIPO_PAGO_PK PRIMARY KEY ( id_tipo_pago ) ;

ALTER TABLE ATENCION_MEDICA 
    ADD CONSTRAINT ATEN_MED_TIPO_ATENCION_FK FOREIGN KEY 
    ( 
     TIPO_ATE_id_tipo_aten
    ) 
    REFERENCES TIPO_ATENCION 
    ( 
     id_tipo_atencion
    ) 
;

ALTER TABLE ATENCION_MEDICA 
    ADD CONSTRAINT ATENCION_MEDICA_MEDICO_FK FOREIGN KEY 
    ( 
     MED_rut_medico
    ) 
    REFERENCES MEDICO 
    ( 
     rut_medico
    ) 
;

ALTER TABLE ATENCION_MEDICA 
    ADD CONSTRAINT ATENCION_MEDICA_PACIENTE_FK FOREIGN KEY 
    ( 
     PAC_rut_paciente
    ) 
    REFERENCES PACIENTE 
    ( 
     rut_paciente
    ) 
;

ALTER TABLE COMUNA 
    ADD CONSTRAINT COMUNA_REGION_FK FOREIGN KEY 
    ( 
     REGION_id_region
    ) 
    REFERENCES REGION 
    ( 
     id_region
    ) 
;

ALTER TABLE CONSULTA_MEDICA 
    ADD CONSTRAINT CON_MED_TI_AT_FK FOREIGN KEY 
    ( 
     id_tipo_atencion
    ) 
    REFERENCES TIPO_ATENCION 
    ( 
     id_tipo_atencion
    ) 
;

ALTER TABLE CONSULTA_MEDICA 
    ADD CONSTRAINT CON_MED_TIPO_ATE_FK FOREIGN KEY 
    ( 
     TIPO_ATE_id_tipo_aten
    ) 
    REFERENCES TIPO_ATENCION 
    ( 
     id_tipo_atencion
    ) 
;

ALTER TABLE EXAMENES_LABORATORIO 
    ADD CONSTRAINT EXAM_LAB_TIPO_ATENCION_FK FOREIGN KEY 
    ( 
     TIPO_ATENCION_id_tipo_atencion
    ) 
    REFERENCES TIPO_ATENCION 
    ( 
     id_tipo_atencion
    ) 
;

ALTER TABLE MEDICO 
    ADD CONSTRAINT MED_AFP_FK FOREIGN KEY 
    ( 
     AFP_id_afp
    ) 
    REFERENCES AFP 
    ( 
     id_afp
    ) 
;

ALTER TABLE MEDICO 
    ADD CONSTRAINT MED_ESPE_FK FOREIGN KEY 
    ( 
     ESPE_id_espe
    ) 
    REFERENCES ESPECIALIDAD 
    ( 
     id_especialidad
    ) 
;

ALTER TABLE MEDICO 
    ADD CONSTRAINT MED_INSTI_SALUD_FK FOREIGN KEY 
    ( 
     INSTI_SALUD_id_insti
    ) 
    REFERENCES INSTITUCION_SALUD 
    ( 
     id_institucion
    ) 
;

ALTER TABLE MEDICO 
    ADD CONSTRAINT MED_MEDICO_FK FOREIGN KEY 
    ( 
     MEDICO_rut_medico
    ) 
    REFERENCES MEDICO 
    ( 
     rut_medico
    ) 
;

ALTER TABLE PACIENTE 
    ADD CONSTRAINT PACIENTE_COMUNA_FK FOREIGN KEY 
    ( 
     COMUNA_id_comuna
    ) 
    REFERENCES COMUNA 
    ( 
     id_comuna
    ) 
;

ALTER TABLE PACIENTE 
    ADD CONSTRAINT PACIENTE_TIPO_PACIENTE_FK FOREIGN KEY 
    ( 
     TIPO_PACIENTE_id_tipo_paciente
    ) 
    REFERENCES TIPO_PACIENTE 
    ( 
     id_tipo_paciente
    ) 
;

ALTER TABLE PAGO_ATENCION 
    ADD CONSTRAINT PAGO_ATEN_ATEN_MEDICA_FK FOREIGN KEY 
    ( 
     id_atencion_med
    ) 
    REFERENCES ATENCION_MEDICA 
    ( 
     id_aten_med
    ) 
;

ALTER TABLE PAGO_ATENCION 
    ADD CONSTRAINT PAGO_ATENCION_TIPO_PAGO_FK FOREIGN KEY 
    ( 
     TIPO_PAGO_id_tipo_pago
    ) 
    REFERENCES TIPO_PAGO 
    ( 
     id_tipo_pago
    ) 
;

ALTER TABLE SALUD_MENTAL 
    ADD CONSTRAINT SALUD_MENTAL_TIPO_ATENCION_FK FOREIGN KEY 
    ( 
     TIPO_ATE_id_tipo_aten
    ) 
    REFERENCES TIPO_ATENCION 
    ( 
     id_tipo_atencion
    ) 
;



-- Informe de Resumen de Oracle SQL Developer Data Modeler: 
-- 
-- CREATE TABLE                            15
-- CREATE INDEX                             0
-- ALTER TABLE                             41
-- CREATE VIEW                              0
-- ALTER VIEW                               0
-- CREATE PACKAGE                           0
-- CREATE PACKAGE BODY                      0
-- CREATE PROCEDURE                         0
-- CREATE FUNCTION                          0
-- CREATE TRIGGER                           0
-- ALTER TRIGGER                            0
-- CREATE COLLECTION TYPE                   0
-- CREATE STRUCTURED TYPE                   0
-- CREATE STRUCTURED TYPE BODY              0
-- CREATE CLUSTER                           0
-- CREATE CONTEXT                           0
-- CREATE DATABASE                          0
-- CREATE DIMENSION                         0
-- CREATE DIRECTORY                         0
-- CREATE DISK GROUP                        0
-- CREATE ROLE                              0
-- CREATE ROLLBACK SEGMENT                  0
-- CREATE SEQUENCE                          0
-- CREATE MATERIALIZED VIEW                 0
-- CREATE MATERIALIZED VIEW LOG             0
-- CREATE SYNONYM                           0
-- CREATE TABLESPACE                        0
-- CREATE USER                              0
-- 
-- DROP TABLESPACE                          0
-- DROP DATABASE                            0
-- 
-- REDACTION POLICY                         0
-- 
-- ORDS DROP SCHEMA                         0
-- ORDS ENABLE SCHEMA                       0
-- ORDS ENABLE OBJECT                       0
-- 
-- ERRORS                                   0
-- WARNINGS                                 0
