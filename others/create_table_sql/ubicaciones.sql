-- sc_interoperabilidad.ubicaciones definition

-- Drop table

-- DROP TABLE sc_interoperabilidad.ubicaciones;

CREATE TABLE sc_interoperabilidad.ubicaciones (
	ubi_id serial4 NOT NULL, -- Código interno único de cada registro de ubicación.
	ubi_bol_id int4 NULL, -- Identificador de la boleta o terreno asociado al productor en la fuente.
	ubi_provincia_registro varchar(100) NULL, -- Provincia donde está ubicado el terreno del productor.
	ubi_canton_registro varchar(100) NULL, -- Cantón donde está ubicado el terreno del productor.
	ubi_parroquia_registro varchar(100) NULL, -- Parroquia donde está ubicado el terreno del productor.
	ubi_provincia_residencia varchar(100) NULL, -- Provincia donde vive actualmente el productor.
	ubi_canton_residencia varchar(100) NULL, -- Cantón donde vive actualmente el productor.
	ubi_parroquia_residencia varchar(100) NULL, -- Parroquia donde vive actualmente el productor.
	ubi_distancia_domicilio numeric(10, 2) NULL, -- Distancia que existe desde la casa del productor hasta su terreno.
	ubi_fuente varchar(30) NOT NULL, -- Fuente de donde proviene el registro.
	ubi_reg_usu int4 DEFAULT 1 NOT NULL, -- Código de la persona o usuario que hace el registro.
	ubi_reg_fecha timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL, -- Fecha y hora en que se guarda el registro por primera vez.
	ubi_act_usu int4 NULL, -- Código de la persona o usuario que modifica el registro.
	ubi_act_fecha timestamp NULL, -- Fecha y hora de la última modificación del registro.
	ubi_eliminado bool DEFAULT false NOT NULL, -- Indica si el registro fue eliminado lógicamente o sigue activo.
	ubi_estado int4 DEFAULT 11 NOT NULL, -- Código del estado actual del registro (activo o inactivo).
	ubi_numero_cedula varchar NULL, -- Número de cédula del productor dueño de esta ubicación.
	CONSTRAINT pk_ubicaciones PRIMARY KEY (ubi_id)
);
COMMENT ON TABLE sc_interoperabilidad.ubicaciones IS 'Almacena ubicación de registro (terreno/boleta), residencia y distancia al domicilio.';

-- Column comments

COMMENT ON COLUMN sc_interoperabilidad.ubicaciones.ubi_id IS 'Código interno único de cada registro de ubicación.';
COMMENT ON COLUMN sc_interoperabilidad.ubicaciones.ubi_bol_id IS 'Identificador de la boleta o terreno asociado al productor en la fuente.';
COMMENT ON COLUMN sc_interoperabilidad.ubicaciones.ubi_provincia_registro IS 'Provincia donde está ubicado el terreno del productor.';
COMMENT ON COLUMN sc_interoperabilidad.ubicaciones.ubi_canton_registro IS 'Cantón donde está ubicado el terreno del productor.';
COMMENT ON COLUMN sc_interoperabilidad.ubicaciones.ubi_parroquia_registro IS 'Parroquia donde está ubicado el terreno del productor.';
COMMENT ON COLUMN sc_interoperabilidad.ubicaciones.ubi_provincia_residencia IS 'Provincia donde vive actualmente el productor.';
COMMENT ON COLUMN sc_interoperabilidad.ubicaciones.ubi_canton_residencia IS 'Cantón donde vive actualmente el productor.';
COMMENT ON COLUMN sc_interoperabilidad.ubicaciones.ubi_parroquia_residencia IS 'Parroquia donde vive actualmente el productor.';
COMMENT ON COLUMN sc_interoperabilidad.ubicaciones.ubi_distancia_domicilio IS 'Distancia que existe desde la casa del productor hasta su terreno.';
COMMENT ON COLUMN sc_interoperabilidad.ubicaciones.ubi_fuente IS 'Fuente de donde proviene el registro.';
COMMENT ON COLUMN sc_interoperabilidad.ubicaciones.ubi_reg_usu IS 'Código de la persona o usuario que hace el registro.';
COMMENT ON COLUMN sc_interoperabilidad.ubicaciones.ubi_reg_fecha IS 'Fecha y hora en que se guarda el registro por primera vez.';
COMMENT ON COLUMN sc_interoperabilidad.ubicaciones.ubi_act_usu IS 'Código de la persona o usuario que modifica el registro.';
COMMENT ON COLUMN sc_interoperabilidad.ubicaciones.ubi_act_fecha IS 'Fecha y hora de la última modificación del registro.';
COMMENT ON COLUMN sc_interoperabilidad.ubicaciones.ubi_eliminado IS 'Indica si el registro fue eliminado lógicamente o sigue activo.';
COMMENT ON COLUMN sc_interoperabilidad.ubicaciones.ubi_estado IS 'Código del estado actual del registro (activo o inactivo).';
COMMENT ON COLUMN sc_interoperabilidad.ubicaciones.ubi_numero_cedula IS 'Número de cédula del productor dueño de esta ubicación.';