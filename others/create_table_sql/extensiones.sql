-- sc_interoperabilidad.extensiones definition

-- Drop table

-- DROP TABLE sc_interoperabilidad.extensiones;

CREATE TABLE sc_interoperabilidad.extensiones (
	ext_id serial4 NOT NULL, -- Código interno único de cada registro de extensión o asociación.
	ext_servicio_recibido varchar(150) NULL, -- Principal servicio de extensión agropecuaria recibido por el productor.
	ext_institucion varchar(150) NULL, -- Nombre de la institución que brindó el servicio de extensión agropecuaria.
	ext_fuente varchar(30) NOT NULL, -- Base de datos de origen de donde se obtuvo este dato (INFOCAMPO, AFC o RENAGRO).
	ext_reg_usu int4 DEFAULT 1 NOT NULL, -- Código de la persona o usuario que hace el registro.
	ext_reg_fecha timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL, -- Fecha y hora en que se guarda el registro por primera vez.
	ext_act_usu int4 NULL, -- Código de la persona o usuario que modifica el registro.
	ext_act_fecha timestamp NULL, -- Fecha y hora de la última modificación del registro.
	ext_eliminado bool DEFAULT false NOT NULL, -- Indica si el registro fue eliminado lógicamente o sigue activo.
	ext_estado int4 DEFAULT 11 NOT NULL, -- Código del estado actual del registro (activo o inactivo).
	ext_fecha_inicio timestamp NULL, -- Fecha en la que recibió el servicio de extensión o ingresó a la asociación.
	ext_asociacion_nombre varchar NULL, -- Nombre de la asociación o cooperativa agropecuaria a la que pertenece el productor.
	ext_numero_cedula varchar NULL, -- Número de cédula o RUC del productor vinculado a la asociación o servicio.
	CONSTRAINT pk_extensiones PRIMARY KEY (ext_id)
);
COMMENT ON TABLE sc_interoperabilidad.extensiones IS 'Registra el servicio de extensión agrícola recibido y la institución que lo impartió.';

-- Column comments

COMMENT ON COLUMN sc_interoperabilidad.extensiones.ext_id IS 'Código interno único de cada registro de extensión o asociación.';
COMMENT ON COLUMN sc_interoperabilidad.extensiones.ext_servicio_recibido IS 'Principal servicio de extensión agropecuaria recibido por el productor.';
COMMENT ON COLUMN sc_interoperabilidad.extensiones.ext_institucion IS 'Nombre de la institución que brindó el servicio de extensión agropecuaria.';
COMMENT ON COLUMN sc_interoperabilidad.extensiones.ext_fuente IS 'Base de datos de origen de donde se obtuvo este dato (INFOCAMPO, AFC o RENAGRO).';
COMMENT ON COLUMN sc_interoperabilidad.extensiones.ext_reg_usu IS 'Código de la persona o usuario que hace el registro.';
COMMENT ON COLUMN sc_interoperabilidad.extensiones.ext_reg_fecha IS 'Fecha y hora en que se guarda el registro por primera vez.';
COMMENT ON COLUMN sc_interoperabilidad.extensiones.ext_act_usu IS 'Código de la persona o usuario que modifica el registro.';
COMMENT ON COLUMN sc_interoperabilidad.extensiones.ext_act_fecha IS 'Fecha y hora de la última modificación del registro.';
COMMENT ON COLUMN sc_interoperabilidad.extensiones.ext_eliminado IS 'Indica si el registro fue eliminado lógicamente o sigue activo.';
COMMENT ON COLUMN sc_interoperabilidad.extensiones.ext_estado IS 'Código del estado actual del registro (activo o inactivo).';
COMMENT ON COLUMN sc_interoperabilidad.extensiones.ext_fecha_inicio IS 'Fecha en la que recibió el servicio de extensión o ingresó a la asociación.';
COMMENT ON COLUMN sc_interoperabilidad.extensiones.ext_asociacion_nombre IS 'Nombre de la asociación o cooperativa agropecuaria a la que pertenece el productor.';
COMMENT ON COLUMN sc_interoperabilidad.extensiones.ext_numero_cedula IS 'Número de cédula o RUC del productor vinculado a la asociación o servicio.';