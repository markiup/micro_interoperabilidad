-- sc_interoperabilidad.personas definition

-- Drop table

-- DROP TABLE sc_interoperabilidad.personas;

CREATE TABLE sc_interoperabilidad.personas (
	per_id serial4 NOT NULL, -- Código interno único de cada registro de persona.
	per_numero_cedula varchar(20) DEFAULT 'SIN REGISTRO'::character varying NOT NULL, -- Número de cédula o identificación del productor recuperado de las fuentes.
	per_tipo_persona varchar(20) DEFAULT 'SIN REGISTRO'::character varying NOT NULL, -- Tipo de persona del productor (natural o jurídica).
	per_fecha_actualizacion timestamp NOT NULL, -- Fecha en la que se actualizaron por última vez los datos del productor en la fuente.
	per_telefono_fijo varchar(30) DEFAULT 'SIN REGISTRO'::character varying NOT NULL, -- Número de teléfono convencional o fijo del productor.
	per_telefono_celular varchar(30) DEFAULT 'SIN REGISTRO'::character varying NOT NULL, -- Número de teléfono celular principal del productor.
	per_telefono_celular_info varchar(30) DEFAULT 'SIN REGISTRO'::character varying NOT NULL, -- Número de teléfono celular adicional o de referencia.
	per_correo_electronico varchar(150) DEFAULT 'SIN REGISTRO'::character varying NOT NULL, -- Correo electrónico de contacto del productor.
	per_fuente varchar(30) DEFAULT 'SIN REGISTRO'::character varying NOT NULL, -- Base de datos de origen de donde se obtuvo el registro (INFOCAMPO, AFC o RENAGRO).
	per_reg_usu int4 DEFAULT 1 NOT NULL, -- Código de la persona o usuario que hace el registro.
	per_reg_fecha timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL, -- Fecha y hora en que se guarda el registro por primera vez.
	per_act_usu int4 NULL, -- Código de la persona o usuario que modifica el registro.
	per_act_fecha timestamp NULL, -- Fecha y hora de la última modificación del registro.
	per_eliminado bool DEFAULT false NOT NULL, -- Indica si el registro fue eliminado lógicamente o sigue activo.
	per_estado int4 DEFAULT 11 NOT NULL, -- Código del estado actual del registro (activo o inactivo).
	CONSTRAINT pk_personas PRIMARY KEY (per_id)
);
CREATE INDEX idx_per_numero_cedula ON sc_interoperabilidad.personas USING btree (per_numero_cedula);
COMMENT ON TABLE sc_interoperabilidad.personas IS 'Consolida identificación, contacto y resumen de actividad del productor por fuente.';

-- Column comments

COMMENT ON COLUMN sc_interoperabilidad.personas.per_id IS 'Código interno único de cada registro de persona.';
COMMENT ON COLUMN sc_interoperabilidad.personas.per_numero_cedula IS 'Número de cédula o identificación del productor recuperado de las fuentes.';
COMMENT ON COLUMN sc_interoperabilidad.personas.per_tipo_persona IS 'Tipo de persona del productor (natural o jurídica).';
COMMENT ON COLUMN sc_interoperabilidad.personas.per_fecha_actualizacion IS 'Fecha en la que se actualizaron por última vez los datos del productor en la fuente.';
COMMENT ON COLUMN sc_interoperabilidad.personas.per_telefono_fijo IS 'Número de teléfono convencional o fijo del productor.';
COMMENT ON COLUMN sc_interoperabilidad.personas.per_telefono_celular IS 'Número de teléfono celular principal del productor.';
COMMENT ON COLUMN sc_interoperabilidad.personas.per_telefono_celular_info IS 'Número de teléfono celular adicional o de referencia.';
COMMENT ON COLUMN sc_interoperabilidad.personas.per_correo_electronico IS 'Correo electrónico de contacto del productor.';
COMMENT ON COLUMN sc_interoperabilidad.personas.per_fuente IS 'Base de datos de origen de donde se obtuvo el registro (INFOCAMPO, AFC o RENAGRO).';
COMMENT ON COLUMN sc_interoperabilidad.personas.per_reg_usu IS 'Código de la persona o usuario que hace el registro.';
COMMENT ON COLUMN sc_interoperabilidad.personas.per_reg_fecha IS 'Fecha y hora en que se guarda el registro por primera vez.';
COMMENT ON COLUMN sc_interoperabilidad.personas.per_act_usu IS 'Código de la persona o usuario que modifica el registro.';
COMMENT ON COLUMN sc_interoperabilidad.personas.per_act_fecha IS 'Fecha y hora de la última modificación del registro.';
COMMENT ON COLUMN sc_interoperabilidad.personas.per_eliminado IS 'Indica si el registro fue eliminado lógicamente o sigue activo.';
COMMENT ON COLUMN sc_interoperabilidad.personas.per_estado IS 'Código del estado actual del registro (activo o inactivo).';