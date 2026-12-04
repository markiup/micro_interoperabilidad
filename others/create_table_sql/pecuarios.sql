-- sc_interoperabilidad.pecuarias definition

-- Drop table

-- DROP TABLE sc_interoperabilidad.pecuarias;

CREATE TABLE sc_interoperabilidad.pecuarias (
	pec_id serial4 NOT NULL, -- Código interno único de cada registro pecuario.
	pec_bovinos bool DEFAULT false NULL, -- Indica si el productor tiene presencia de ganado bovino.
	pec_porcinos bool DEFAULT false NULL, -- Indica si el productor tiene presencia de ganado porcino.
	pec_aves bool DEFAULT false NULL, -- Indica si el productor tiene presencia de aves.
	pec_otras_especies bool DEFAULT false NULL, -- Indica si el productor tiene presencia de otras especies pecuarias.
	pec_fuente varchar(30) NOT NULL, -- Base de datos de origen de donde se obtuvo el dato pecuario (INFOCAMPO, AFC o RENAGRO).
	pec_reg_usu int4 DEFAULT 1 NOT NULL, -- Código de la persona o usuario que hace el registro.
	pec_reg_fecha timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL, -- Fecha y hora en que se guarda el registro por primera vez.
	pec_act_usu int4 NULL, -- Código de la persona o usuario que modifica el registro.
	pec_act_fecha timestamp NULL, -- Fecha y hora de la última modificación del registro.
	pec_eliminado bool DEFAULT false NOT NULL, -- Indica si el registro fue eliminado lógicamente o sigue activo.
	pec_estado int4 DEFAULT 11 NOT NULL, -- Código del estado actual del registro (activo o inactivo).
	pec_numero_cedula varchar NULL, -- Número de cédula o RUC del productor dueño de estos animales.
	CONSTRAINT pk_pecuarias PRIMARY KEY (pec_id)
);
COMMENT ON TABLE sc_interoperabilidad.pecuarias IS 'Registra la presencia de bovinos, porcinos, aves y otras especies pecuarias.';

-- Column comments

COMMENT ON COLUMN sc_interoperabilidad.pecuarias.pec_id IS 'Código interno único de cada registro pecuario.';
COMMENT ON COLUMN sc_interoperabilidad.pecuarias.pec_bovinos IS 'Indica si el productor tiene presencia de ganado bovino.';
COMMENT ON COLUMN sc_interoperabilidad.pecuarias.pec_porcinos IS 'Indica si el productor tiene presencia de ganado porcino.';
COMMENT ON COLUMN sc_interoperabilidad.pecuarias.pec_aves IS 'Indica si el productor tiene presencia de aves.';
COMMENT ON COLUMN sc_interoperabilidad.pecuarias.pec_otras_especies IS 'Indica si el productor tiene presencia de otras especies pecuarias.';
COMMENT ON COLUMN sc_interoperabilidad.pecuarias.pec_fuente IS 'Base de datos de origen de donde se obtuvo el dato pecuario (INFOCAMPO, AFC o RENAGRO).';
COMMENT ON COLUMN sc_interoperabilidad.pecuarias.pec_reg_usu IS 'Código de la persona o usuario que hace el registro.';
COMMENT ON COLUMN sc_interoperabilidad.pecuarias.pec_reg_fecha IS 'Fecha y hora en que se guarda el registro por primera vez.';
COMMENT ON COLUMN sc_interoperabilidad.pecuarias.pec_act_usu IS 'Código de la persona o usuario que modifica el registro.';
COMMENT ON COLUMN sc_interoperabilidad.pecuarias.pec_act_fecha IS 'Fecha y hora de la última modificación del registro.';
COMMENT ON COLUMN sc_interoperabilidad.pecuarias.pec_eliminado IS 'Indica si el registro fue eliminado lógicamente o sigue activo.';
COMMENT ON COLUMN sc_interoperabilidad.pecuarias.pec_estado IS 'Código del estado actual del registro (activo o inactivo).';
COMMENT ON COLUMN sc_interoperabilidad.pecuarias.pec_numero_cedula IS 'Número de cédula o RUC del productor dueño de estos animales.';