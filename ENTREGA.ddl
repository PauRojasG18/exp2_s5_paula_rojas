

CREATE TABLE AFP 
    ( 
     id_afp NUMBER  NOT NULL , 
     codigo UNKNOWN 
                     NOT NULL , 
     nombre UNKNOWN 
                     NOT NULL 
    ) 
;

ALTER TABLE AFP 
    ADD CONSTRAINT AFP_PK PRIMARY KEY ( id_afp ) ;

CREATE TABLE ATENCION 
    ( 
     id_atencion                        NUMBER  NOT NULL , 
     fecha_hora                         UNKNOWN 
                     NOT NULL , 
     tipo_atencion                      UNKNOWN 

                     NOT NULL , 
     modalidad                          UNKNOWN 
                     NOT NULL , 
     diagnostico                        UNKNOWN 
                     NOT NULL , 
     PACIENTE_rut                       VARCHAR2 (12)  NOT NULL , 
     MEDICO_rut                         VARCHAR2 (12)  NOT NULL ,  
     PAGO_ATENCION_ATENCION_id_atencion NUMBER  NOT NULL 
    ) 
;

ALTER TABLE ATENCION 
    ADD 
    CHECK (tipo_atencion IN (general, preventiva, urgencia)) 
;

ALTER TABLE ATENCION 
    ADD 
    CHECK (modalidad IN (presencial, virtual)) 
;


ALTER TABLE ATENCION 
    ADD CONSTRAINT ATENCION_PK PRIMARY KEY ( id_atencion ) ;

CREATE TABLE COMUNA 
    ( 
     id_comuna        NUMBER  NOT NULL , 
     nombre           VARCHAR2 (120)  NOT NULL , 
     REGION_id_region NUMBER  NOT NULL 
    ) 
;

ALTER TABLE COMUNA 
    ADD CONSTRAINT COMUNA_PK PRIMARY KEY ( id_comuna ) ;

CREATE TABLE ESPECIALIDAD 
    ( 
     id_especialidad NUMBER  NOT NULL , 
     nombre          UNKNOWN  
                     NOT NULL 
    ) 
;

ALTER TABLE ESPECIALIDAD 
    ADD CONSTRAINT ESPECIALIDAD_PK PRIMARY KEY ( id_especialidad ) ;

CREATE TABLE ESTUDIANTE 
    ( 
     PACIENTE_rut VARCHAR2 (12)  NOT NULL 
    ) 
;
CREATE UNIQUE INDEX ESTUDIANTE__IDX ON ESTUDIANTE 
    ( 
     PACIENTE_rut ASC 
    ) 
;

CREATE TABLE EXAMEN 
    ( 
     cod_examen              VARCHAR2 (20)  NOT NULL , 
     nombre                  VARCHAR2 (120)  NOT NULL , 
     tipo_muestra            VARCHAR2 (80)  NOT NULL , 
     condiciones_preparacion VARCHAR2 (200)  NOT NULL 
    ) 
;

ALTER TABLE EXAMEN 
    ADD CONSTRAINT EXAMEN_PK PRIMARY KEY ( cod_examen ) ;

CREATE TABLE EXTERNO 
    ( 
     PACIENTE_rut VARCHAR2 (12)  NOT NULL 
    ) 
;
CREATE UNIQUE INDEX EXTERNO__IDX ON EXTERNO 
    ( 
     PACIENTE_rut ASC 
    ) 
;

CREATE TABLE FUNCIONARIO 
    ( 
     PACIENTE_rut VARCHAR2 (12)  NOT NULL 
    ) 
;
CREATE UNIQUE INDEX FUNCIONARIO__IDX ON FUNCIONARIO 
    ( 
     PACIENTE_rut ASC 
    ) 
;

CREATE TABLE INSTITUCION 
    ( 
     id_institucion NUMBER  NOT NULL , 
     nombre         VARCHAR2 (120)  NOT NULL , 
     tipo           VARCHAR2 (10)  NOT NULL 
    ) 
;

ALTER TABLE INSTITUCION 
    ADD 
    CHECK (tipo IN ('FONASA', 'ISAPRE')) 
;

ALTER TABLE INSTITUCION 
    ADD CONSTRAINT INSTITUCION_PK PRIMARY KEY ( id_institucion ) ;

CREATE TABLE MEDICO 
    ( 
     rut                          VARCHAR2 (12)  NOT NULL , 
     nombre_completo              VARCHAR2 (120)  NOT NULL , 
     fecha_ingreso                DATE  NOT NULL , 
     rut_supervisor               VARCHAR2 (12)  NOT NULL , 
     ESPECIALIDAD_id_especialidad NUMBER  NOT NULL , 
     UNIDAD_id_unidad             NUMBER  NOT NULL , 
     AFP_id_afp                   NUMBER  NOT NULL , 
     INSTITUCION_id_institucion   NUMBER  NOT NULL 
    ) 
;

ALTER TABLE MEDICO 
    ADD CONSTRAINT MEDICO_PK PRIMARY KEY ( rut ) ;

CREATE TABLE PACIENTE 
    ( 
     rut              VARCHAR2 (12)  NOT NULL , 
     nombre_completo  VARCHAR2 (120)  NOT NULL , 
     sexo             CHAR (1)  NOT NULL , 
     fecha_nacimiento DATE  NOT NULL , 
     direccion        VARCHAR2 (150)  NOT NULL , 
     telefono         VARCHAR2 (20)  NOT NULL , 
     email            VARCHAR2 (120) , 
     tipo_usuario     CHAR (1)  NOT NULL , 
     COMUNA_id_comuna NUMBER  NOT NULL 
    ) 
;

ALTER TABLE PACIENTE 
    ADD 
    CHECK (sexo IN ('0', 'F', 'M')) 
;

ALTER TABLE PACIENTE 
    ADD 
    CHECK (tipo_usuario IN ('E', 'F', 'X')) 
;

ALTER TABLE PACIENTE 
    ADD CONSTRAINT PACIENTE_PK PRIMARY KEY ( rut ) ;

CREATE TABLE PAGO_ATENCION 
    ( 
     id_pago              NUMBER  NOT NULL , 
     monto                NUMBER (10,1)  NOT NULL , 
     tipo_pago            VARCHAR2 (12)  NOT NULL , 
     ATENCION_id_atencion NUMBER  NOT NULL 
    ) 
;

ALTER TABLE PAGO_ATENCION 
    ADD 
    CHECK (tipo_pago IN ('convenio', 'efectivo', 'tarjeta')) 
;

ALTER TABLE PAGO_ATENCION 
    ADD CONSTRAINT PAGO_ATENCION_PK PRIMARY KEY ( ATENCION_id_atencion ) ;

ALTER TABLE PAGO_ATENCION 
    ADD CONSTRAINT PAGO_ATENCION__UN UNIQUE ( ATENCION_id_atencion ) ;

CREATE TABLE REGION 
    ( 
     id_region NUMBER  NOT NULL , 
     nombre    VARCHAR2 (120)  NOT NULL 
    ) 
;

ALTER TABLE REGION 
    ADD CONSTRAINT REGION_PK PRIMARY KEY ( id_region ) ;

CREATE TABLE RESULTADO_EXAMEN 
    ( 
     id_solicitud                  NUMBER  NOT NULL , 
     fecha_resultado               DATE  NOT NULL , 
     resultado                     VARCHAR2 (4000)  NOT NULL , 
     observaciones                 VARCHAR2 (1000) , 
     SOLICITUD_EXAMEN_id_solicitud NUMBER  NOT NULL 
    ) 
;
CREATE UNIQUE INDEX RESULTADO_EXAMEN__IDX ON RESULTADO_EXAMEN 
    ( 
     SOLICITUD_EXAMEN_id_solicitud ASC 
    ) 
;

ALTER TABLE RESULTADO_EXAMEN 
    ADD CONSTRAINT RESULTADO_EXAMEN_PK PRIMARY KEY ( id_solicitud, SOLICITUD_EXAMEN_id_solicitud ) ;

CREATE TABLE SOLICITUD_EXAMEN 
    ( 
     id_solicitud                       NUMBER  NOT NULL , 
     fecha_solicitud                    DATE  NOT NULL , 
     EXAMEN_cod_examen                  VARCHAR2 (20)  NOT NULL ,  
     PAGO_ATENCION_ATENCION_id_atencion NUMBER  NOT NULL 
    ) 
;

ALTER TABLE SOLICITUD_EXAMEN 
    ADD CONSTRAINT SOLICITUD_EXAMEN_PK PRIMARY KEY ( id_solicitud ) ;

CREATE TABLE UNIDAD 
    ( 
     id_unidad NUMBER  NOT NULL , 
     nombre    VARCHAR2 (120)  NOT NULL 
    ) 
;

ALTER TABLE UNIDAD 
    ADD 
    CHECK (nombre IN ('laboratorio clinico', 'medicina general', 'salud mental')) 
;

ALTER TABLE UNIDAD 
    ADD CONSTRAINT UNIDAD_PK PRIMARY KEY ( id_unidad ) ;

ALTER TABLE ATENCION 
    ADD CONSTRAINT ATENCION_MEDICO_FK FOREIGN KEY 
    ( 
     MEDICO_rut
    ) 
    REFERENCES MEDICO 
    ( 
     rut
    ) 
;

ALTER TABLE ATENCION 
    ADD CONSTRAINT ATENCION_PACIENTE_FK FOREIGN KEY 
    ( 
     PACIENTE_rut
    ) 
    REFERENCES PACIENTE 
    ( 
     rut
    ) 
;

ALTER TABLE ATENCION 
    ADD CONSTRAINT ATENCION_PAGO_ATENCION_FK FOREIGN KEY 
    ( 
     PAGO_ATENCION_ATENCION_id_atencion
    ) 
    REFERENCES PAGO_ATENCION 
    ( 
     ATENCION_id_atencion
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

ALTER TABLE ESTUDIANTE 
    ADD CONSTRAINT ESTUDIANTE_PACIENTE_FK FOREIGN KEY 
    ( 
     PACIENTE_rut
    ) 
    REFERENCES PACIENTE 
    ( 
     rut
    ) 
;

ALTER TABLE EXTERNO 
    ADD CONSTRAINT EXTERNO_PACIENTE_FK FOREIGN KEY 
    ( 
     PACIENTE_rut
    ) 
    REFERENCES PACIENTE 
    ( 
     rut
    ) 
;

ALTER TABLE FUNCIONARIO 
    ADD CONSTRAINT FUNCIONARIO_PACIENTE_FK FOREIGN KEY 
    ( 
     PACIENTE_rut
    ) 
    REFERENCES PACIENTE 
    ( 
     rut
    ) 
;

ALTER TABLE MEDICO 
    ADD CONSTRAINT MEDICO_AFP_FK FOREIGN KEY 
    ( 
     AFP_id_afp
    ) 
    REFERENCES AFP 
    ( 
     id_afp
    ) 
;

ALTER TABLE MEDICO 
    ADD CONSTRAINT MEDICO_ESPECIALIDAD_FK FOREIGN KEY 
    ( 
     ESPECIALIDAD_id_especialidad
    ) 
    REFERENCES ESPECIALIDAD 
    ( 
     id_especialidad
    ) 
;

ALTER TABLE MEDICO 
    ADD CONSTRAINT MEDICO_INSTITUCION_FK FOREIGN KEY 
    ( 
     INSTITUCION_id_institucion
    ) 
    REFERENCES INSTITUCION 
    ( 
     id_institucion
    ) 
;

ALTER TABLE MEDICO 
    ADD CONSTRAINT MEDICO_UNIDAD_FK FOREIGN KEY 
    ( 
     UNIDAD_id_unidad
    ) 
    REFERENCES UNIDAD 
    ( 
     id_unidad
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

ALTER TABLE PAGO_ATENCION 
    ADD CONSTRAINT PAGO_ATENCION_ATENCION_FK FOREIGN KEY 
    ( 
     ATENCION_id_atencion
    ) 
    REFERENCES ATENCION 
    ( 
     id_atencion
    ) 
;
 
ALTER TABLE RESULTADO_EXAMEN 
    ADD CONSTRAINT RESULTADO_EXAMEN_SOLICITUD_EXAMEN_FK FOREIGN KEY 
    ( 
     SOLICITUD_EXAMEN_id_solicitud
    ) 
    REFERENCES SOLICITUD_EXAMEN 
    ( 
     id_solicitud
    ) 
;

ALTER TABLE SOLICITUD_EXAMEN 
    ADD CONSTRAINT SOLICITUD_EXAMEN_EXAMEN_FK FOREIGN KEY 
    ( 
     EXAMEN_cod_examen
    ) 
    REFERENCES EXAMEN 
    ( 
     cod_examen
    ) 
;
 
ALTER TABLE SOLICITUD_EXAMEN 
    ADD CONSTRAINT SOLICITUD_EXAMEN_PAGO_ATENCION_FK FOREIGN KEY 
    ( 
     PAGO_ATENCION_ATENCION_id_atencion
    ) 
    REFERENCES PAGO_ATENCION 
    ( 
     ATENCION_id_atencion
    ) 
;
