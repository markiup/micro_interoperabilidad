
-- sc_interoperabilidad.cultivos definition

-- Drop table

-- DROP TABLE sc_interoperabilidad.cultivos;

CREATE TABLE sc_interoperabilidad.cultivos (
	cul_id serial4 NOT NULL, -- Código interno único de cada registro de cultivo.
	cul_nombre varchar(150) NOT NULL, -- Nombre del cultivo o rubro que tiene sembrado el productor.
	cul_superficie numeric(12, 4) DEFAULT 0 NULL, -- Cantidad de superficie sembrada reportada para ese cultivo.
	cul_unidad varchar(30) NULL, -- Unidad de medida de la superficie sembrada.
	cul_asociacion varchar(50) NULL, -- Indica si el cultivo está sembrado solo o asociado con otros cultivos.
	cul_forma varchar(50) NULL, -- Forma o manera en la que está cultivado en el terreno.
	cul_ferti_orga bool DEFAULT false NULL, -- Indica si el productor usó fertilizantes de origen orgánico en este cultivo.
	cul_ferti_quim bool DEFAULT false NULL, -- Indica si el productor usó fertilizantes sintéticos o químicos en este cultivo.
	cul_plag_orga bool DEFAULT false NULL, -- Indica si el control de plagas se hizo con insumos de origen orgánico.
	cul_plag_quim bool DEFAULT false NULL, -- Indica si el control de plagas se hizo con insumos sintéticos o químicos.
	cul_fuente varchar(30) NOT NULL, -- Base de datos de origen de donde se obtuvo el cultivo (INFOCAMPO, AFC o RENAGRO).
	cul_reg_usu int4 DEFAULT 1 NOT NULL, -- Código de la persona o usuario que hace el registro.
	cul_reg_fecha timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL, -- Fecha y hora en que se guarda el registro por primera vez.
	cul_act_usu int4 NULL, -- Código de la persona o usuario que modifica el registro.
	cul_act_fecha timestamp NULL, -- Fecha y hora de la última modificación del registro.
	cul_eliminado bool DEFAULT false NOT NULL, -- Indica si el registro fue eliminado lógicamente o sigue activo.
	cul_estado int4 DEFAULT 11 NOT NULL, -- Código del estado actual del registro (activo o inactivo).
	cul_rie_fuente_agua varchar(100) NULL, -- Fuente de donde obtiene el agua para regar.
	cul_rie_sistema varchar(100) NULL, -- Sistema de riego que utiliza el productor.
	cul_numero_cedula varchar NULL, -- Número de cédula o RUC del productor dueño de este cultivo.
	cul_riego varchar NULL, -- Detalle o condición del riego registrado.
	cul_rie_acceso bool NULL, -- Indica si el productor tiene o no acceso a riego.
	CONSTRAINT pk_cultivos PRIMARY KEY (cul_id)
);
COMMENT ON TABLE sc_interoperabilidad.cultivos IS 'Almacena los cultivos del productor con superficie, asociación, forma e insumos.';

-- Column comments

COMMENT ON COLUMN sc_interoperabilidad.cultivos.cul_id IS 'Código interno único de cada registro de cultivo.';
COMMENT ON COLUMN sc_interoperabilidad.cultivos.cul_nombre IS 'Nombre del cultivo o rubro que tiene sembrado el productor.';
COMMENT ON COLUMN sc_interoperabilidad.cultivos.cul_superficie IS 'Cantidad de superficie sembrada reportada para ese cultivo.';
COMMENT ON COLUMN sc_interoperabilidad.cultivos.cul_unidad IS 'Unidad de medida de la superficie sembrada.';
COMMENT ON COLUMN sc_interoperabilidad.cultivos.cul_asociacion IS 'Indica si el cultivo está sembrado solo o asociado con otros cultivos.';
COMMENT ON COLUMN sc_interoperabilidad.cultivos.cul_forma IS 'Forma o manera en la que está cultivado en el terreno.';
COMMENT ON COLUMN sc_interoperabilidad.cultivos.cul_ferti_orga IS 'Indica si el productor usó fertilizantes de origen orgánico en este cultivo.';
COMMENT ON COLUMN sc_interoperabilidad.cultivos.cul_ferti_quim IS 'Indica si el productor usó fertilizantes sintéticos o químicos en este cultivo.';
COMMENT ON COLUMN sc_interoperabilidad.cultivos.cul_plag_orga IS 'Indica si el control de plagas se hizo con insumos de origen orgánico.';
COMMENT ON COLUMN sc_interoperabilidad.cultivos.cul_plag_quim IS 'Indica si el control de plagas se hizo con insumos sintéticos o químicos.';
COMMENT ON COLUMN sc_interoperabilidad.cultivos.cul_fuente IS 'Base de datos de origen de donde se obtuvo el cultivo (INFOCAMPO, AFC o RENAGRO).';
COMMENT ON COLUMN sc_interoperabilidad.cultivos.cul_reg_usu IS 'Código de la persona o usuario que hace el registro.';
COMMENT ON COLUMN sc_interoperabilidad.cultivos.cul_reg_fecha IS 'Fecha y hora en que se guarda el registro por primera vez.';
COMMENT ON COLUMN sc_interoperabilidad.cultivos.cul_act_usu IS 'Código de la persona o usuario que modifica el registro.';
COMMENT ON COLUMN sc_interoperabilidad.cultivos.cul_act_fecha IS 'Fecha y hora de la última modificación del registro.';
COMMENT ON COLUMN sc_interoperabilidad.cultivos.cul_eliminado IS 'Indica si el registro fue eliminado lógicamente o sigue activo.';
COMMENT ON COLUMN sc_interoperabilidad.cultivos.cul_estado IS 'Código del estado actual del registro (activo o inactivo).';
COMMENT ON COLUMN sc_interoperabilidad.cultivos.cul_rie_fuente_agua IS 'Fuente de donde obtiene el agua para regar.';
COMMENT ON COLUMN sc_interoperabilidad.cultivos.cul_rie_sistema IS 'Sistema de riego que utiliza el productor.';
COMMENT ON COLUMN sc_interoperabilidad.cultivos.cul_numero_cedula IS 'Número de cédula o RUC del productor dueño de este cultivo.';
COMMENT ON COLUMN sc_interoperabilidad.cultivos.cul_riego IS 'Detalle o condición del riego registrado.';
COMMENT ON COLUMN sc_interoperabilidad.cultivos.cul_rie_acceso IS 'Indica si el productor tiene o no acceso a riego.';
