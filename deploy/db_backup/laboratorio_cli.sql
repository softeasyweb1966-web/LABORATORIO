--
-- PostgreSQL database dump
--

\restrict gype6dx2WxRmN1sRIeRJLdfFsBtc3vkbchZZ7L0gVI9FX5HiTZ8fANOIls7s8cb

-- Dumped from database version 16.13
-- Dumped by pg_dump version 16.13

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: atenciones_detalle; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.atenciones_detalle (
    id integer NOT NULL,
    nro_consecutivo character varying(20) NOT NULL,
    secuencia integer NOT NULL,
    cups_codigo character varying(10) NOT NULL,
    valor numeric(12,2) NOT NULL
);


ALTER TABLE public.atenciones_detalle OWNER TO postgres;

--
-- Name: atenciones_detalle_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.atenciones_detalle_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.atenciones_detalle_id_seq OWNER TO postgres;

--
-- Name: atenciones_detalle_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.atenciones_detalle_id_seq OWNED BY public.atenciones_detalle.id;


--
-- Name: atenciones_encabezado; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.atenciones_encabezado (
    nro_consecutivo character varying(20) NOT NULL,
    cliente_id integer NOT NULL,
    paciente_id character varying(20) NOT NULL,
    fecha_atencion date NOT NULL,
    autorizacion character varying(50),
    autorizacion_transporte character varying(50),
    forma_pago_id integer,
    abono_cliente numeric(12,2),
    forma_abono_id integer,
    saldo_empresa numeric(12,2),
    estado character varying(20),
    fecha_hora_ingreso timestamp without time zone,
    usuario_ingresa_id integer,
    persona_atiende_id integer
);


ALTER TABLE public.atenciones_encabezado OWNER TO postgres;

--
-- Name: clientes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.clientes (
    id integer NOT NULL,
    codigo character varying(20) NOT NULL,
    nombre character varying(150) NOT NULL,
    tipo_identificacion character varying(5),
    nro_identificacion character varying(20),
    pais_id integer,
    municipio_id integer,
    direccion character varying(200),
    telefono character varying(20),
    email character varying(120),
    contacto_facturacion character varying(100),
    dir_facturacion character varying(200),
    tel_facturacion character varying(20),
    email_facturacion character varying(120),
    contacto_administrativo character varying(100),
    dir_administrativo character varying(200),
    tel_administrativo character varying(20),
    email_administrativo character varying(120),
    porcentaje_iva numeric(5,2),
    porcentaje_retfte numeric(5,2),
    estado boolean,
    fecha_creacion timestamp without time zone,
    usuario_crea_id integer,
    codigo_tarifa character varying(50),
    lista_precio_id integer,
    tipo_usuario_rips character varying(5) DEFAULT '12'::character varying
);


ALTER TABLE public.clientes OWNER TO postgres;

--
-- Name: clientes_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.clientes_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.clientes_id_seq OWNER TO postgres;

--
-- Name: clientes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.clientes_id_seq OWNED BY public.clientes.id;


--
-- Name: config_rips; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.config_rips (
    id integer NOT NULL,
    nit_facturador character varying(20),
    razon_social character varying(150),
    codigo_habilitacion character varying(20),
    cups_transporte character varying(10),
    tipo_usuario_rips character varying(5),
    modalidad_atencion character varying(5),
    ambito_atencion character varying(5),
    via_ingreso character varying(5) DEFAULT 2,
    grupo_servicios character varying(5) DEFAULT 2,
    cod_servicio character varying(10) DEFAULT 739,
    finalidad_tecnologia character varying(5) DEFAULT 15,
    concepto_recaudo character varying(5) DEFAULT 5,
    zona_territorial character varying(5) DEFAULT 2,
    num_doc_prestador character varying(20),
    tipo_doc_prestador character varying(5) DEFAULT 'CC'::character varying,
    cod_diagnostico_principal character varying(10) DEFAULT 'Z000'::character varying
);


ALTER TABLE public.config_rips OWNER TO postgres;

--
-- Name: config_rips_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.config_rips_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.config_rips_id_seq OWNER TO postgres;

--
-- Name: config_rips_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.config_rips_id_seq OWNED BY public.config_rips.id;


--
-- Name: cups; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cups (
    codigo character varying(10) NOT NULL,
    descripcion character varying(300) NOT NULL,
    valor numeric(12,2) NOT NULL,
    es_transporte boolean,
    estado boolean
);


ALTER TABLE public.cups OWNER TO postgres;

--
-- Name: departamentos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.departamentos (
    id integer NOT NULL,
    codigo character varying(10) NOT NULL,
    nombre character varying(100) NOT NULL,
    pais_id integer NOT NULL,
    estado boolean
);


ALTER TABLE public.departamentos OWNER TO postgres;

--
-- Name: departamentos_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.departamentos_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.departamentos_id_seq OWNER TO postgres;

--
-- Name: departamentos_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.departamentos_id_seq OWNED BY public.departamentos.id;


--
-- Name: formas_pago; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.formas_pago (
    id integer NOT NULL,
    codigo character varying(5) NOT NULL,
    nombre character varying(50) NOT NULL,
    estado boolean
);


ALTER TABLE public.formas_pago OWNER TO postgres;

--
-- Name: formas_pago_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.formas_pago_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.formas_pago_id_seq OWNER TO postgres;

--
-- Name: formas_pago_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.formas_pago_id_seq OWNED BY public.formas_pago.id;


--
-- Name: listas_precios; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.listas_precios (
    id integer NOT NULL,
    codigo character varying(20) NOT NULL,
    nombre character varying(100) NOT NULL,
    descripcion character varying(200),
    estado boolean,
    fecha_creacion timestamp without time zone
);


ALTER TABLE public.listas_precios OWNER TO postgres;

--
-- Name: listas_precios_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.listas_precios_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.listas_precios_id_seq OWNER TO postgres;

--
-- Name: listas_precios_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.listas_precios_id_seq OWNED BY public.listas_precios.id;


--
-- Name: listas_precios_items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.listas_precios_items (
    id integer NOT NULL,
    lista_id integer NOT NULL,
    cups_codigo character varying(10) NOT NULL,
    valor numeric(12,2) NOT NULL
);


ALTER TABLE public.listas_precios_items OWNER TO postgres;

--
-- Name: listas_precios_items_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.listas_precios_items_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.listas_precios_items_id_seq OWNER TO postgres;

--
-- Name: listas_precios_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.listas_precios_items_id_seq OWNED BY public.listas_precios_items.id;


--
-- Name: modulos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.modulos (
    id integer NOT NULL,
    codigo character varying(50) NOT NULL,
    nombre character varying(100) NOT NULL,
    icono character varying(50),
    url character varying(200),
    padre_id integer,
    orden integer,
    activo boolean
);


ALTER TABLE public.modulos OWNER TO postgres;

--
-- Name: modulos_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.modulos_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.modulos_id_seq OWNER TO postgres;

--
-- Name: modulos_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.modulos_id_seq OWNED BY public.modulos.id;


--
-- Name: municipios; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.municipios (
    id integer NOT NULL,
    codigo character varying(10) NOT NULL,
    nombre character varying(100) NOT NULL,
    departamento_id integer NOT NULL,
    es_localidad boolean,
    estado boolean
);


ALTER TABLE public.municipios OWNER TO postgres;

--
-- Name: municipios_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.municipios_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.municipios_id_seq OWNER TO postgres;

--
-- Name: municipios_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.municipios_id_seq OWNED BY public.municipios.id;


--
-- Name: numeracion_inicial; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.numeracion_inicial (
    id integer NOT NULL,
    anio integer NOT NULL,
    prefijo_atencion character varying(10),
    consecutivo_atencion integer,
    prefijo_prefactura character varying(10),
    consecutivo_prefactura integer,
    prefijo_recibo character varying(10),
    consecutivo_recibo integer
);


ALTER TABLE public.numeracion_inicial OWNER TO postgres;

--
-- Name: numeracion_inicial_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.numeracion_inicial_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.numeracion_inicial_id_seq OWNER TO postgres;

--
-- Name: numeracion_inicial_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.numeracion_inicial_id_seq OWNED BY public.numeracion_inicial.id;


--
-- Name: pacientes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.pacientes (
    identificacion character varying(20) NOT NULL,
    tipo_id_id integer NOT NULL,
    nombres character varying(100) NOT NULL,
    apellidos character varying(100) NOT NULL,
    fecha_nacimiento date NOT NULL,
    sexo_id integer NOT NULL,
    tipo_usuario_id integer,
    pais_nacimiento_id integer,
    pais_residencia_id integer,
    departamento_id integer,
    municipio_id integer,
    direccion character varying(200),
    telefono character varying(20),
    celular character varying(20),
    email character varying(120),
    estado boolean,
    fecha_creacion timestamp without time zone,
    usuario_crea_id integer
);


ALTER TABLE public.pacientes OWNER TO postgres;

--
-- Name: paises; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.paises (
    id integer NOT NULL,
    codigo character varying(5) NOT NULL,
    nombre character varying(100) NOT NULL,
    estado boolean
);


ALTER TABLE public.paises OWNER TO postgres;

--
-- Name: paises_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.paises_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.paises_id_seq OWNER TO postgres;

--
-- Name: paises_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.paises_id_seq OWNED BY public.paises.id;


--
-- Name: personas_atienden; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.personas_atienden (
    id integer NOT NULL,
    tipo_identificacion character varying(5),
    identificacion character varying(20) NOT NULL,
    nombres character varying(100) NOT NULL,
    apellidos character varying(100) NOT NULL,
    cargo character varying(80),
    celular character varying(20),
    estado boolean
);


ALTER TABLE public.personas_atienden OWNER TO postgres;

--
-- Name: personas_atienden_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.personas_atienden_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.personas_atienden_id_seq OWNER TO postgres;

--
-- Name: personas_atienden_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.personas_atienden_id_seq OWNED BY public.personas_atienden.id;


--
-- Name: prefacturas; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.prefacturas (
    id integer NOT NULL,
    nro_prefactura character varying(20) NOT NULL,
    cliente_id integer NOT NULL,
    fecha_generacion timestamp without time zone,
    fecha_desde date,
    fecha_hasta date,
    valor_total numeric(14,2),
    estado character varying(20),
    usuario_genera_id integer
);


ALTER TABLE public.prefacturas OWNER TO postgres;

--
-- Name: prefacturas_detalle; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.prefacturas_detalle (
    id integer NOT NULL,
    prefactura_id integer NOT NULL,
    nro_consecutivo character varying(20) NOT NULL
);


ALTER TABLE public.prefacturas_detalle OWNER TO postgres;

--
-- Name: prefacturas_detalle_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.prefacturas_detalle_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.prefacturas_detalle_id_seq OWNER TO postgres;

--
-- Name: prefacturas_detalle_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.prefacturas_detalle_id_seq OWNED BY public.prefacturas_detalle.id;


--
-- Name: prefacturas_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.prefacturas_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.prefacturas_id_seq OWNER TO postgres;

--
-- Name: prefacturas_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.prefacturas_id_seq OWNED BY public.prefacturas.id;


--
-- Name: recibos_caja; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.recibos_caja (
    id integer NOT NULL,
    nro_recibo character varying(20) NOT NULL,
    prefactura_id integer NOT NULL,
    cliente_id integer NOT NULL,
    fecha_pago timestamp without time zone,
    valor_pagado numeric(14,2) NOT NULL,
    forma_pago_id integer,
    observaciones character varying(300),
    usuario_registra_id integer
);


ALTER TABLE public.recibos_caja OWNER TO postgres;

--
-- Name: recibos_caja_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.recibos_caja_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.recibos_caja_id_seq OWNER TO postgres;

--
-- Name: recibos_caja_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.recibos_caja_id_seq OWNED BY public.recibos_caja.id;


--
-- Name: sexos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.sexos (
    id integer NOT NULL,
    codigo character varying(2) NOT NULL,
    nombre character varying(20) NOT NULL
);


ALTER TABLE public.sexos OWNER TO postgres;

--
-- Name: sexos_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.sexos_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.sexos_id_seq OWNER TO postgres;

--
-- Name: sexos_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.sexos_id_seq OWNED BY public.sexos.id;


--
-- Name: tarifas_clientes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tarifas_clientes (
    id integer NOT NULL,
    cliente_id integer NOT NULL,
    cups_codigo character varying(10) NOT NULL,
    valor numeric(12,2) NOT NULL
);


ALTER TABLE public.tarifas_clientes OWNER TO postgres;

--
-- Name: tarifas_clientes_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tarifas_clientes_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tarifas_clientes_id_seq OWNER TO postgres;

--
-- Name: tarifas_clientes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tarifas_clientes_id_seq OWNED BY public.tarifas_clientes.id;


--
-- Name: tipos_identificacion; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tipos_identificacion (
    id integer NOT NULL,
    codigo character varying(5) NOT NULL,
    nombre character varying(50) NOT NULL,
    estado boolean
);


ALTER TABLE public.tipos_identificacion OWNER TO postgres;

--
-- Name: tipos_identificacion_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tipos_identificacion_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tipos_identificacion_id_seq OWNER TO postgres;

--
-- Name: tipos_identificacion_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tipos_identificacion_id_seq OWNED BY public.tipos_identificacion.id;


--
-- Name: tipos_usuario_paciente; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tipos_usuario_paciente (
    id integer NOT NULL,
    codigo character varying(5) NOT NULL,
    nombre character varying(80) NOT NULL,
    estado boolean
);


ALTER TABLE public.tipos_usuario_paciente OWNER TO postgres;

--
-- Name: tipos_usuario_paciente_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tipos_usuario_paciente_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tipos_usuario_paciente_id_seq OWNER TO postgres;

--
-- Name: tipos_usuario_paciente_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tipos_usuario_paciente_id_seq OWNED BY public.tipos_usuario_paciente.id;


--
-- Name: usuario_modulos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.usuario_modulos (
    usuario_id integer NOT NULL,
    modulo_id integer NOT NULL
);


ALTER TABLE public.usuario_modulos OWNER TO postgres;

--
-- Name: usuarios; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.usuarios (
    id integer NOT NULL,
    username character varying(50) NOT NULL,
    nombre character varying(100) NOT NULL,
    email character varying(120) NOT NULL,
    password_hash character varying(256) NOT NULL,
    rol character varying(20),
    activo boolean,
    fecha_creacion timestamp without time zone,
    ultimo_acceso timestamp without time zone
);


ALTER TABLE public.usuarios OWNER TO postgres;

--
-- Name: usuarios_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.usuarios_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.usuarios_id_seq OWNER TO postgres;

--
-- Name: usuarios_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.usuarios_id_seq OWNED BY public.usuarios.id;


--
-- Name: atenciones_detalle id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.atenciones_detalle ALTER COLUMN id SET DEFAULT nextval('public.atenciones_detalle_id_seq'::regclass);


--
-- Name: clientes id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.clientes ALTER COLUMN id SET DEFAULT nextval('public.clientes_id_seq'::regclass);


--
-- Name: config_rips id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.config_rips ALTER COLUMN id SET DEFAULT nextval('public.config_rips_id_seq'::regclass);


--
-- Name: departamentos id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.departamentos ALTER COLUMN id SET DEFAULT nextval('public.departamentos_id_seq'::regclass);


--
-- Name: formas_pago id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.formas_pago ALTER COLUMN id SET DEFAULT nextval('public.formas_pago_id_seq'::regclass);


--
-- Name: listas_precios id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.listas_precios ALTER COLUMN id SET DEFAULT nextval('public.listas_precios_id_seq'::regclass);


--
-- Name: listas_precios_items id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.listas_precios_items ALTER COLUMN id SET DEFAULT nextval('public.listas_precios_items_id_seq'::regclass);


--
-- Name: modulos id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.modulos ALTER COLUMN id SET DEFAULT nextval('public.modulos_id_seq'::regclass);


--
-- Name: municipios id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.municipios ALTER COLUMN id SET DEFAULT nextval('public.municipios_id_seq'::regclass);


--
-- Name: numeracion_inicial id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.numeracion_inicial ALTER COLUMN id SET DEFAULT nextval('public.numeracion_inicial_id_seq'::regclass);


--
-- Name: paises id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.paises ALTER COLUMN id SET DEFAULT nextval('public.paises_id_seq'::regclass);


--
-- Name: personas_atienden id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.personas_atienden ALTER COLUMN id SET DEFAULT nextval('public.personas_atienden_id_seq'::regclass);


--
-- Name: prefacturas id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.prefacturas ALTER COLUMN id SET DEFAULT nextval('public.prefacturas_id_seq'::regclass);


--
-- Name: prefacturas_detalle id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.prefacturas_detalle ALTER COLUMN id SET DEFAULT nextval('public.prefacturas_detalle_id_seq'::regclass);


--
-- Name: recibos_caja id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.recibos_caja ALTER COLUMN id SET DEFAULT nextval('public.recibos_caja_id_seq'::regclass);


--
-- Name: sexos id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sexos ALTER COLUMN id SET DEFAULT nextval('public.sexos_id_seq'::regclass);


--
-- Name: tarifas_clientes id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tarifas_clientes ALTER COLUMN id SET DEFAULT nextval('public.tarifas_clientes_id_seq'::regclass);


--
-- Name: tipos_identificacion id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tipos_identificacion ALTER COLUMN id SET DEFAULT nextval('public.tipos_identificacion_id_seq'::regclass);


--
-- Name: tipos_usuario_paciente id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tipos_usuario_paciente ALTER COLUMN id SET DEFAULT nextval('public.tipos_usuario_paciente_id_seq'::regclass);


--
-- Name: usuarios id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuarios ALTER COLUMN id SET DEFAULT nextval('public.usuarios_id_seq'::regclass);


--
-- Data for Name: atenciones_detalle; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.atenciones_detalle (id, nro_consecutivo, secuencia, cups_codigo, valor) FROM stdin;
1	2026000001	1	903841	3744.00
2	2026000001	2	903426	25050.00
3	2026000001	3	903856	4368.00
4	2026000001	4	903867	5304.00
5	2026000001	5	890105	90000.00
6	2026000002	1	903833	4524.00
7	2026000002	2	903895	3744.00
8	2026000002	3	903838	9516.00
9	2026000002	4	903868	5304.00
10	2026000002	5	903841	3744.00
11	2026000002	6	903815	4524.00
12	2026000002	7	903818	4524.00
13	2026000002	8	890105	90000.00
14	2026000003	1	902210	8580.00
15	2026000003	2	903801	5772.00
16	2026000003	3	890105	90000.00
17	2026000003	4	907106	5616.00
18	2026000004	1	902210	8580.00
19	2026000004	2	903895	3744.00
20	2026000004	3	890105	90000.00
21	2026000004	4	903815	4524.00
22	2026000004	5	903868	5304.00
23	2026000004	6	903809	6084.00
24	2026000005	1	903426	25050.00
25	2026000005	2	903876	3744.00
26	2026000005	3	903051	127171.00
27	2026000005	4	907106	5616.00
28	2026000005	5	890105	90000.00
29	2026000006	1	904508	12480.00
30	2026000006	2	906915	7332.00
31	2026000006	3	902210	8580.00
32	2026000006	4	903101	104988.00
33	2026000006	5	903809	6084.00
34	2026000006	6	890125	39000.00
35	2026000006	7	890105	90000.00
36	2026000007	1	903809	6084.00
37	2026000007	2	907106	5616.00
38	2026000007	3	902210	8580.00
39	2026000007	4	903838	9516.00
40	2026000007	5	903830	35568.00
41	2026000007	6	908441	275184.00
42	2026000007	7	890105	90000.00
43	2026000008	1	908441	275184.00
44	2026000008	2	905201	54750.00
45	2026000008	3	890105	90000.00
46	2026000009	1	908441	275184.00
47	2026000009	2	907107	64272.00
48	2026000009	3	890105	90000.00
\.


--
-- Data for Name: atenciones_encabezado; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.atenciones_encabezado (nro_consecutivo, cliente_id, paciente_id, fecha_atencion, autorizacion, autorizacion_transporte, forma_pago_id, abono_cliente, forma_abono_id, saldo_empresa, estado, fecha_hora_ingreso, usuario_ingresa_id, persona_atiende_id) FROM stdin;
2026000001	9	79100100	2026-07-14	1256	9170	1	18466.00	1	110000.00	Prefacturado	2026-07-14 06:58:45.927921	1	\N
2026000002	9	51100100	2026-07-14	1257	9171	\N	25880.00	1	100000.00	Prefacturado	2026-07-14 07:02:53.460998	1	\N
2026000003	9	79100100	2026-07-14	1258	9172	\N	9968.00	1	100000.00	Prefacturado	2026-07-14 07:14:48.973937	1	\N
2026000004	9	1014202951	2026-07-21	1234	0987	2	50000.00	2	68236.00	Prefacturado	2026-07-21 17:03:36.496622	1	\N
2026000005	9	79100100	2026-07-21	1245	0976	\N	0.00	\N	251581.00	Prefacturado	2026-07-21 17:05:43.185707	1	\N
2026000006	9	51100100	2026-07-21	1267	0954	2	70000.00	2	198464.00	Prefacturado	2026-07-21 17:11:47.000051	1	\N
2026000007	9	79100100	2026-07-22	012345	67890	2	90000.00	2	340548.00	Prefacturado	2026-07-22 03:59:01.122463	1	2
2026000008	9	51100100	2026-07-22			2	0.00	2	419934.00	Prefacturado	2026-07-22 04:00:00.36451	1	2
2026000009	9	1014202951	2026-07-22	15975	35715	2	50000.00	2	379456.00	Prefacturado	2026-07-22 04:01:26.22822	1	1
\.


--
-- Data for Name: clientes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.clientes (id, codigo, nombre, tipo_identificacion, nro_identificacion, pais_id, municipio_id, direccion, telefono, email, contacto_facturacion, dir_facturacion, tel_facturacion, email_facturacion, contacto_administrativo, dir_administrativo, tel_administrativo, email_administrativo, porcentaje_iva, porcentaje_retfte, estado, fecha_creacion, usuario_crea_id, codigo_tarifa, lista_precio_id, tipo_usuario_rips) FROM stdin;
2	COLSAN	COLSANITAS	NIT	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0.00	0.00	t	2026-07-14 06:34:29.875205	\N	COLSANITAS	2	12
3	COLMEN	COLMENA	NIT	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0.00	0.00	t	2026-07-14 06:34:29.940369	\N	COLMENA	3	12
4	MAPFRE	MAPFRE	NIT	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0.00	0.00	t	2026-07-14 06:34:29.955548	\N	MAPHRE	4	12
5	CREDIT	CRÉDITO BOLÍVAR	NIT	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0.00	0.00	t	2026-07-14 06:34:30.006353	\N	CREDITO BOLIVAR	5	12
6	PARTIC	PARTICULAR	NIT	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0.00	0.00	t	2026-07-14 06:34:30.092766	\N	TARIFA PARTICULAR	6	12
7	PVL	PVL	NIT	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0.00	0.00	t	2026-07-14 06:34:32.766368	\N	TARIFA PVL	7	12
8	SUPORT	SUPORT AN SERVICE	NIT	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0.00	0.00	t	2026-07-14 06:34:35.717719	\N	TARIFA SUPORT AN SERVICE	8	12
1	ALFA	AFA	NIT	None	\N	\N	None	None	None	None	None	None	None	None	None	None	None	0.00	0.00	t	2026-07-14 06:34:29.787517	\N	tarifa afa	1	12
9	BOLIVA	BOLÍVAR PÓLIZA	NIT	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0.00	0.00	t	2026-07-14 06:34:36.029896	\N	TARIFA BOLIVAR POLIZA	9	11
\.


--
-- Data for Name: config_rips; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.config_rips (id, nit_facturador, razon_social, codigo_habilitacion, cups_transporte, tipo_usuario_rips, modalidad_atencion, ambito_atencion, via_ingreso, grupo_servicios, cod_servicio, finalidad_tecnologia, concepto_recaudo, zona_territorial, num_doc_prestador, tipo_doc_prestador, cod_diagnostico_principal) FROM stdin;
1	901006497	ZERBIT S.A.S.	110013078603	890105	11	01	1	02	02	739	15	05	02	1014207688	CC	Z000
\.


--
-- Data for Name: cups; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.cups (codigo, descripcion, valor, es_transporte, estado) FROM stdin;
903841	Glucosa en suero u otro fluido diferente a orina	7700.00	f	t
903426	Hemoglobina glicosilada automatizada	35125.00	f	t
903856	BUN (NITROGENO UREICO)	7700.00	f	t
903895	Creatinina en suero u otros fluidos	7700.00	f	t
903833	Fosfatasa Alcalina	8000.00	f	t
903867	Transaminasa glutamico oxalacetica [aspartato amino transferasa]	8141.25	f	t
903866	Transaminasa glutamico-piruvica [alanino amino transferasa]	8141.25	f	t
903838	Gamma Glutamil Transpeptidasa GGT	18000.00	f	t
903861	Proteinas diferenciadas [albumina-globulina]	14550.00	f	t
903809	Bilirrubinas total y directa	12600.00	f	t
903815	Colesterol de alta densidad	10000.00	f	t
903817	Colesterol de baja densidad [ldl] automatizado	11544.00	f	t
903818	Colesterol Total	8000.00	f	t
903868	TRIGLICERIDOS	10000.00	f	t
906249	Virus de inmunodeficiencia humana 1 y 2 anticuerpos	42516.25	f	t
907106	Examen de Orina - Examen Citoquímico	10000.00	f	t
905726	COCAINA O METABOLITOS AUTOMATIZADO	94551.25	f	t
890105	DOMICILIO DE EXAMNES FUERA DE BOGOTA	180000.00	t	t
903801	Acido urico en suero u otros fluidos	5953.75	f	t
903816	Colesterol de baja densidad semiautomatizado	9906.25	f	t
902210	Hemograma iv (hemoglobina hematocrito recuento de eritrocitos indices eritrocitarios leucograma recuento de plaquetas indices plaquetarios y morfologia electronica e histograma) automatizado	19172.50	f	t
906610	Antigeno especifico de prostata semiautomatizado o automatizado	35937.50	f	t
906225	Hepatitis c anticuerpo semiautomatizado o automatizado	64891.25	f	t
906223	Hepatitis b anticuerpos s [anti-hbs] semiautomatizado o automatizado	45093.75	f	t
903065	PRO PEPTIDO ATRIAL NATRIURETICO [PRO-BNP] PEPTIDO CEREBRAL NATRIURETICO	101562.50	f	t
906915	Prueba no treponemica manual	8000.00	f	t
903026	Microalbuminuria automatizada en orina parcial	33368.65	f	t
903830	FOSFATASA ACIDA	35568.00	f	t
905201	Acido valproico automatizado	54750.00	f	t
903021	Haptoglobina automatizada	47892.00	f	t
904501	Androstenediona	46187.50	f	t
906482	Beta 2 glicoproteina i ig m semiautomatizado o automatizado	60625.00	f	t
903820	Creatin quinasa (fraccion mb) automatizada	24016.25	f	t
903862	Proteinas en orina de 24 horas	11250.00	f	t
904801	Aldosterona	59297.50	f	t
904004	Renina total	91641.25	f	t
908441	Factor V Mutación G1691A (Leiden) (PCR Tiempo Real)	350781.25	f	t
906219	Hepatitis a anticuerpos totales semiautomatizado o automatizado	42485.00	f	t
904805	Cortisol diferentes muestras	156998.40	f	t
903034	Osmolaridad en suero	67548.00	f	t
902004	Anticoagulante lupico	27703.75	f	t
902104	Dimero d automatizado	75468.75	f	t
904006	Leptina	91104.00	f	t
904904	Hormona estimulante del tiroides ultrasensible	25156.25	f	t
907107	Urobilinogeno en orina parcial	64272.00	f	t
904921	Tiroxina libre	28641.25	f	t
902205	Eritrosedimentacion [velocidad sedimentacion globular - vsg] automatizada	5972.40	f	t
903706	Vitamina d 25 hidroxi total [d2-d3] [calciferol]	113360.00	f	t
901236	Urocultivo (antibiograma concentracion minima inhibitoria automatizado)	60078.75	f	t
906913	Proteina c reactiva alta precision automatizado	28950.00	f	t
902045	Tiempo de protrombina [tp]	13500.00	f	t
902049	TIEMPO DE TROMBOPLASTINA PARCIAL [TTP]	16922.50	f	t
903864	Sodio en suero u otros fluidos	15000.00	f	t
903016	Ferritina	29016.25	f	t
903843	Glucosa pre y post prandial	18119.12	f	t
903603	Calcio semiautomatizado	22047.50	f	t
906441	Anticuerpos antinucleares manual	45891.25	f	t
906317	Hepatitis b antigeno de superficie [ag hbs]	43891.25	f	t
904704	Insulina (cada muestra)	44125.00	f	t
904922	Tiroxina total	29297.50	f	t
904109	Prolactina (mezcla de tres muestras)	47187.50	f	t
904105	Hormona foliculo estimulante	32343.75	f	t
903842	Glucosa pre y post carga de glucosa	24300.00	f	t
904925	Triyodotironina total	33828.75	f	t
904503	Estradiol	44281.25	f	t
904107	Hormona luteinizante	32343.75	f	t
906129	Toxoplasma gondii anticuerpos ig m automatizado	48968.75	f	t
906127	Toxoplasma gondii anticuerpos ig g automatizado	44468.75	f	t
906910	Factor reumatoideo semiautomatizado o automatizado	28343.75	f	t
903703	Vitamina b12 [cianocobalamina]	55235.00	f	t
907002	Coprologico	5360.00	f	t
904702	Insulina pre y post glucosa	90406.25	f	t
906605	Antigeno de cancer de ovario [ca 125] semiautomatizado o automatizado	46718.75	f	t
904602	Testosterona total	41328.75	f	t
905701	Acetaminofen automatizado	131040.00	f	t
906469	Acetilcolina receptores anticuerpos moduladores semiautomatizado o automatizado	463632.00	f	t
903103	Acido 5 hidroxi indolacetico en orina de 24 horas	61776.00	f	t
903105	Acido folico [folatos] en suero	41656.25	f	t
903109	Acido homovalinico en orina de 24 horas	111820.80	f	t
903111	Acido lactico [l-lactato] automatizado	46488.00	f	t
903112	Acido piruvico [piruvato]	313248.00	f	t
903802	Acido urico en orina de 24 horas	11850.00	f	t
903113	Acido vanilmandelico [vma] en orina de 24 horas	57876.00	f	t
904103	Hormona adrenocorticotropica	63917.88	f	t
907104	Recuento de addis	14500.00	f	t
903803	Albumina en suero u otros fluidos	5360.00	f	t
907103	Proteinas de bence jones manual	53040.00	f	t
903406	Alfa 1 antitripsina automatizada	52016.25	f	t
906602	Alfa fetoproteina semiautomatizado o automatizado	68437.50	f	t
903002	Alfa fetoproteina [afp] en liquido amniotico	69718.75	f	t
903611	Aluminio en suero	101587.20	f	t
905401	Amikacina automatizado	142521.60	f	t
903805	Amilasa en suero u otros fluidos	12844.50	f	t
908309	Aminoacidos cualitativos	651965.60	f	t
903602	Amonio	37908.00	f	t
904001	Angiotensina ii	623136.80	f	t
902005	Prueba confirmatoria tiempo veneno de vibora de russell	89843.75	f	t
906408	Cardiolipina anticuerpos ig g semiautomatizado o automatizado	57906.25	f	t
906409	Cardiolipina anticuerpos ig m semiautomatizado o automatizado	58016.25	f	t
906411	Celulas parietales anticuerpos semiautomatizado o automatizado	64200.00	f	t
906412	Cemento intercelular anticuerpos semiautomatizado o automatizado	65047.50	f	t
906415	Citoplasma de neutrofilos anticuerpos totales [c anca o p anca] automatizado	111769.20	f	t
906417	Dna n anticuerpos semiautomatizado o automatizado	49920.00	f	t
906422	Fosfolípidos, Anticuerpos IgG incluye (Etanolamina, Fosfatidil Serina, Acido Fosfatídico, Inositol)	207206.25	f	t
906423	Fosfolípidos, Anticuerpos IgM incluye (Etanolamina, Fosfatidil Serina, Acido Fosfatídico, Inositol)	207206.25	f	t
906425	Insulina anticuerpos semiautomatizado o automatizado	127578.75	f	t
906426	Insulina anticuerpos islotes semiautomatizado o automatizado	203547.50	f	t
906429	Jo1 anticuerpos semiautomatizado o automatizado	108420.00	f	t
906432	Mitocondria anticuerpos automatizado	55380.00	f	t
906238	Parotiditis anticuerpos ig g semiautomatizado o automatizado	97718.40	f	t
906444	Anticuerpos plaquetarios deteccion automatizado	254217.60	f	t
906450	Proteina ribosomal p anticuerpos semiautomatizado o automatizado	97219.20	f	t
906453	Rnp anticuerpos semiautomatizado o automatizado	60078.75	f	t
906456	Sm anticuerpos semiautomatizado o automatizado	49812.50	f	t
906454	Ssa [ro] anticuerpos semiautomatizado o automatizado	54718.75	f	t
906430	Ssb [la] anticuerpos ig g semiautomatizado o automatizado	54718.75	f	t
906458	Tiroideos microsomales anticuerpos (tiroideos peroxidasa anticuerpos) automatizado	58718.75	f	t
906463	Tiroideos tiroglobulinicos anticuerpos automatizado	63766.25	f	t
906001	Antiestreptolisina automatizado	19968.75	f	t
906603	Antigeno carcinoembrionario semiautomatizado o automatizado	48906.25	f	t
906611	Antigeno especifico de prostata fraccion libre semiautomatizado o automatizado	62468.75	f	t
906304	Antigenos febriles manual o semiautomatizado	45240.00	f	t
902006	Antigeno antitrombina iii (concentracion) automatizada	57812.50	f	t
903411	Apolipoproteinas a1 automatizada	59280.00	f	t
903412	Apolipoproteinas b automatizada	57812.50	f	t
907001	Azucares reductores en heces	10781.25	f	t
907101	Azucares reductores en orina	10781.25	f	t
901111	Baciloscopia coloracion acido alcohol resistente [zielh-neelsen] lectura seriada tres muestras	36391.25	f	t
906604	Antigeno de cancer de mama [ca 15-3] semiautomatizado o automatizado	63874.20	f	t
905736	Metales pesados cada uno semiautomatizado	87500.00	f	t
903604	Calcio ionico	38641.25	f	t
906621	Calcitonina semiautomatizado o automatizado	89843.75	f	t
906014	Campylobacter jejuni anticuerpos ig g semiautomatizado o automatizado	179836.80	f	t
906015	Campylobacter jejuni anticuerpos ig m semiautomatizado o automatizado	48468.75	f	t
903812	Capacidad de combinacion del hierro	25050.00	f	t
905206	Carbamazepina cuantitativa automatizada	50700.00	f	t
903006	Carotenos	32292.00	f	t
903008	Catecolaminas fraccionadas o diferenciadas (adrenalina [epinefrina] y noradrenalina [norepinefrina]) en plasma	98966.40	f	t
903007	Catecolaminas fraccionadas o diferenciadas (adrenalina [epinefrina] y noradrenalina [norepinefrina]) en orina de 24 h	113318.40	f	t
902121	Prueba de ciclaje [celulas falciformes o drepanocitos]	46644.00	f	t
902101	Celulas l.e.	20748.00	f	t
903417	Ceruloplasmina automatizada	64701.00	f	t
904804	Cetoesteroides 17	113068.80	f	t
906019	Chlamydia trachomatis anticuerpos ig g semiautomatizado o automatizado	68266.25	f	t
906020	Chlamydia trachomatis anticuerpos ig m semiautomatizado o automatizado	70650.00	f	t
906307	Chlamydia trachomatis antigeno semiautomatizado o automatizado	73476.00	f	t
906205	Citomegalovirus anticuerpos ig g semiautomatizado o automatizado	53201.29	f	t
906206	Citomegalovirus anticuerpos ig m semiautomatizado o automatizado	35850.00	f	t
903821	Creatin quinasa total [ck-cpk]	16172.50	f	t
903813	Cloro	11550.00	f	t
903420	Colinesterasa serica	59124.00	f	t
901107	Coloracion gram y lectura para cualquier muestra	5360.00	f	t
906906	Complemento serico c3 automatizado	28750.00	f	t
906908	Complemento serico c4 automatizado	28750.00	f	t
906904	Complemento hemolitico al 50% [ch 50] manual o semiautomatizado	73632.00	f	t
901206	Coprocultivo	49608.00	f	t
907013	Coprologico seriado tres muestras	20141.25	f	t
903422	Coproporfirinas en orina de 24 horas automatizada	66125.00	f	t
907004	Coproscopico	25156.25	f	t
904807	Cortisol libre en orina de 24 horas	56628.00	f	t
904812	Cortisol am	40811.40	f	t
904806	Cortisol (dos muestras am-pm)	110297.50	f	t
904813	Cortisol pm	42120.00	f	t
903876	Creatinina en orina parcial	5610.00	f	t
906901	Aglutininas al frio	102422.50	f	t
906112	Cryptococcus neoformans anticuerpos manual	550836.00	f	t
902207	Hemograma i (hemoglobina hematocrito y leucograma) manual	9187.50	f	t
903827	Cuerpos cetonicos o cetonas en sangre	47892.00	f	t
903844	Glucosa curva de tolerancia	55235.00	f	t
906207	Dengue anticuerpos ig g	54150.00	f	t
906208	Dengue anticuerpos ig m	54150.00	f	t
904809	Dehidroepinandrosterona sulfato [epinandrosterona - dhea-so4] cada muestra	60235.00	f	t
904808	Dehidroepinandrosterona	73422.50	f	t
903828	Deshidrogenasa lactica	10328.75	f	t
905603	Digoxina automatizado	131040.00	f	t
906810	Electroforesis de lipoproteinas semiautomatizado y automatizado	103306.94	f	t
906811	Electroforesis de proteinas de liquido cefalorraquideo [deteccion de bandas oligoclonales] semiautomatizado y automatizado	106828.80	f	t
906812	Electroforesis de proteinas semiautomatizado y automatizado	86976.63	f	t
903606	Electrolitos en sudor [iontoforesis]	106281.25	f	t
904508	Gonadotropina corionica subunidad beta cualitativa prueba de embarazo en orina o suero	22047.50	f	t
902106	Eritropoyetina	127420.80	f	t
905710	Atropinicos automatizado	137047.50	f	t
901101	Baciloscopia coloracion acido alcohol-resistente [ziehl-neelsen]	10250.00	f	t
901230	Mycobacterium tuberculosis cultivo	96078.75	f	t
904506	Estrogenos (estradiol 17 beta)	110604.00	f	t
902017	Factor vii de la coagulacion [estable o proconvertina]	170102.40	f	t
902014	Factor ix de la coagulacion [christmas o ptc]	82610.00	f	t
902020	Factor x [stuart prower]	154560.00	f	t
902021	Factor xi [pta]	106953.60	f	t
902023	Factor xiii [fsf factor estabilizante de la fibrina o tiempo de lisis coagulo]	199929.60	f	t
902019	Antigeno del factor von willebrand	119850.00	f	t
902071	Factor von willebrand proteasa de clivaje	864953.75	f	t
905210	Fenitoina libre automatizada	276182.40	f	t
905213	Fenitoina total automatizada	56940.00	f	t
905214	Fenobarbital niveles sericos automatizado	52104.00	f	t
905309	Fenotiazinas automatizado	101343.75	f	t
902024	Fibrinogeno	22531.25	f	t
903832	Fosfatasa acida fraccion prostatica automatizada	57876.00	f	t
903875	Fosforo en orina parcial	9828.75	f	t
902107	Fragilidad osmotica de eritrocitos	93132.00	f	t
907005	Frotis rectal (identificacion de trofozoitos)	5610.00	f	t
902206	Extendido de sangre periferica estudio de morfologia	6250.00	f	t
903425	Fructosamina	60996.00	f	t
906039	Treponema pallidum anticuerpos (prueba treponemica) manual o semiautomatizada o automatizada	36875.00	f	t
906624	Gastrina semiautomatizado o automatizado	62891.25	f	t
905404	Gentamicina automatizada	91641.25	f	t
903840	Glucosa en orina	11400.00	f	t
906625	Gonadotropina corionica subunidad beta semiautomatizado o automatizado	30547.50	f	t
902214	Hemoparasitos extendido de gota gruesa	11544.00	f	t
902115	Hemolisis acida [prueba de ham]	39047.50	f	t
907105	Recuento hamburguer	43524.00	f	t
901007	Mycobacterium pruebas de sensibilidad	294652.80	f	t
902211	Hematocrito	14735.00	f	t
901221	Hemocultivo aerobio automatizado cada muestra	102804.00	f	t
901223	Hemocultivo anaerobio automatizado cada muestra	290284.80	f	t
902213	Hemoglobina	9828.00	f	t
902112	Hemoglobina fetal automatizada	101587.20	f	t
903428	Hemosiderina en orina	60996.00	f	t
902050	Heparina cofactor ii	105828.75	f	t
906218	Hepatitis a anticuerpos ig m semiautomatizado o automatizado	64050.00	f	t
906220	Hepatitis B ANTICUERPOS CENTRAL Ig M [ANTI-CORE HBC-M] SEMIAUTOMATIZADO O AUTOMATIZADO	64050.00	f	t
906221	Hepatitis b anticuerpos central totales [anti-core hbc] semiautomatizado o automatizado	46593.75	f	t
906228	Herpes I ANTICUERPOS Ig G MANUAL SEMIAUTOMATIZADO O AUTOMATIZADO	38281.25	f	t
906229	Herpes I ANTICUERPOS Ig M MANUAL SEMIAUTOMATIZADO O AUTOMATIZADO	42922.50	f	t
906230	Herpes II ANTICUERPOS Ig G MANUAL SEMIAUTOMATIZADO O AUTOMATIZADO	42750.00	f	t
906231	Herpes II ANTICUERPOS Ig M MANUAL SEMIAUTOMATIZADO O AUTOMATIZADO	48468.75	f	t
904811	Hidroxicorticosteroides 17	113068.80	f	t
904509	Hidroxiprogesterona 17 alfa	49312.50	f	t
903846	Hierro total	23672.50	f	t
906118	Histoplasma capsulatum anticuerpos semiautomatizado o automatizado	131040.00	f	t
901305	Examen directo para hongos (koh)	12578.75	f	t
901213	Cultivo para hongos micosis superficial	114192.00	f	t
904104	Hormona de crecimiento [somatotropica]	49687.50	f	t
904911	Hormona paratiroidea c terminal	66172.50	f	t
904913	Hormona paratiroidea molecula media	66172.50	f	t
904914	Hormona paratiroidea n terminal	66172.50	f	t
906467	Hormona paratiroidea anticuerpos semiautomatizado o automatizado	60703.75	f	t
906232	Htlv-i y ii anticuerpos totales semiautomatizado o automatizado	79404.00	f	t
906233	Htlv-i y ii anticuerpos totales confirmatorio semiautomatizado o automatizado	402750.00	f	t
906837	INMUNOGLOBULINAS CADENAS LIVIANAS KAPPA Y\nLAMBDA, CUANTITATIVA POR NEFELOMETRÍA PARA\nCUALQUIER MUESTRA +	104218.75	f	t
906827	Inmunoglobulina a [ig a] automatizado	35422.50	f	t
906833	Inmunoglobulina d [ig d] semiautomatizado o automatizado	75468.75	f	t
906836	Inmunoglobulina e [ig e] automatizado	34800.00	f	t
906829	Inmunoglobulina g [ig g] automatizado	35422.50	f	t
906832	Inmunoglobulina m [ig m] automatizado	35422.50	f	t
904705	Insulina libre	93718.75	f	t
901102	Coloracion acido alcohol resistente modificada y lectura	23360.00	f	t
901326	Leishmania examen directo	24011.52	f	t
901309	Leishmania anticuerpos automatizado	55078.75	f	t
906712	Linfocitos t cd3 semiautomatizado o automatizado	227610.00	f	t
906714	Linfocitos t cd4 semiautomatizado o automatizado	98828.75	f	t
906720	Linfocitos t cd8 semiautomatizado o automatizado	110297.50	f	t
906744	Linfocitos t cuantificacion cd3 cd4 cd8 semiautomatizado o automatizado	248224.32	f	t
906711	Linfocitos b (cd19 y cd20) semiautomatizado o automatizado	558480.00	f	t
903847	Lipasa	22500.00	f	t
903431	Lipoproteina a	66500.00	f	t
907203	Liquido prostatico (examen microscopico)	30547.50	f	t
905313	Litio semiautomatizado	21625.00	f	t
903850	Liquido cefalorraquideo (lcr examen fisico y citoquimico con glucosa proteinas morfologia de eritrocitos y diferencial de leucocitos)	75943.92	f	t
903860	Potasio en orina de 24 horas	35568.00	f	t
906122	Plasmodium anticuerpos manual o semiautomatizado	63110.00	f	t
905731	Mercurio automatizado	106454.40	f	t
905504	Metotrexato semiautomatizado o automatizado	171724.80	f	t
903857	Nitrogeno ureico en orina de 24 horas	8580.00	f	t
905741	Organoclorados semiautomatizado	138953.75	f	t
905742	Organofosforados semiautomatizado	295276.80	f	t
903035	Osteocalcina	92110.00	f	t
905727	PESQUISA DE ORINA MARIHUANA	133642.50	f	t
906258	Parotiditis anticuerpos ig m semiautomatizado o automatizado	102960.00	f	t
906903	Anticuerpos heterofilos manual semiautomatizado o automatizado	19500.00	f	t
904706	Peptido c	84062.50	f	t
903037	Piridinolina en orina	269672.50	f	t
902220	Recuento de plaquetas automatizado	9625.00	f	t
902028	Plasmina [fibrinolisina]	60078.75	f	t
902029	Plasminogeno	118560.00	f	t
905749	Primidona semiautomatizado o automatizado	127703.75	f	t
902031	Productos de degradacion de fibrinogeno	116563.20	f	t
904510	Progesterona	44843.75	f	t
904108	Prolactina	40812.50	f	t
903874	Proteinas totales en orina parcial	9900.00	f	t
903845	Glucosa test o’ sullivan	23550.00	f	t
903884	Test de o'sullivan confirmatorio (cuatro muestras)	38235.00	f	t
902218	Recuento de eosinofilo en cualquier muestra	4156.25	f	t
902219	Eosinofilos en moco nasal	8424.00	f	t
902224	Recuento de reticulocitos automatizado	8516.25	f	t
902041	Retraccion de coagulo	7176.00	f	t
906326	Rotavirus antigenos semiautomatizado o automatizado	40093.75	f	t
906241	Rubeola anticuerpos ig g automatizado	49593.75	f	t
906243	Rubeola anticuerpos ig m automatizado	52985.00	f	t
907008	Sangre oculta en materia fecal [guayaco o equivalente]	10968.75	f	t
906246	Sarampion anticuerpos ig m semiautomatizado o automatizado	85488.00	f	t
901304	Examen directo fresco de cualquier muestra	16766.25	f	t
901217	Cultivo para microorganismos en cualquier muestra diferente a medula osea orina y heces	57500.00	f	t
903434	Serotonina-5 hidroxi-triptamina	184704.00	f	t
903872	Sodio en orina parcial	15926.40	f	t
904101	Somatomedina c [factor i de crecimiento similar a la insulina o igf-1]	65100.00	f	t
904708	Somatostatina	209656.25	f	t
901321	Streptococcus beta hemolitico grupo a (prueba rapida o directa)	29468.75	f	t
902226	Prueba de sucrosa en eritrocitos [test de hartman]	20766.25	f	t
907006	Grasas neutras en heces [sudan iii]	13200.00	f	t
905760	Talio semiautomatizado	90012.00	f	t
905608	Teofilina automatizado	96564.00	f	t
907007	Oxiuros identificacion perianal [cinta adhesiva o prueba de graham]	18720.00	f	t
904601	Testosterona libre	44922.50	f	t
902043	Tiempo de coagulacion	5641.25	f	t
902047	Tiempo de sangria estandarizado	16593.75	f	t
904920	Tiroglobulina	43125.00	f	t
903046	Transferrina automatizada	30547.50	f	t
904924	Triyodotironina libre	31406.25	f	t
904903	Hormona estimulante del tiroides neonatal	40391.25	f	t
904906	Hormona estimulante del tiroides pre y post estimulacion ultrasensible}	294203.75	f	t
907011	Urobilinogeno en materia fecal cuantitativo	7406.25	f	t
901235	Urocultivo (antibiograma de disco)	47755.44	f	t
903038	Porfirinas cuantitativas en orina 24 horas	215625.00	f	t
905410	Vancomicina automatizado	159619.20	f	t
906247	Varicela zoster anticuerpos ig g semiautomatizado o automatizado	59400.00	f	t
906248	Varicela zoster anticuerpos ig m semiautomatizado o automatizado	59400.00	f	t
903709	Vitamina c [acido ascorbico]	128294.40	f	t
903707	Vitamina d 125 dihidroxi [d2-d3] [calcifidol]	371906.25	f	t
903608	Zinc	72072.00	f	t
911009	Coombs directo cualitativo por microtecnica	18843.75	f	t
911003	Anticuerpos irregulares deteccion (coombs indirecto, rastreo anticuerpos irregulares, prueba de antiglobulina indirecta escrutinio de anticuerpos irregulares) por microtecnica	91485.00	f	t
911018	Hemoclasificacion sistema abo directa [hemoclasificacion globular] por microtecnica	8218.75	f	t
906477	Transglutaminasa anticuerpos ig a semiautomatizado o automatizado	132968.75	f	t
906478	Transglutaminasa anticuerpos ig g semiautomatizado o automatizado	132968.75	f	t
906471	Endomisio anticuerpos ig a semiautomatizado o automatizado	91104.00	f	t
906472	Endomisio anticuerpos ig g semiautomatizado o automatizado	115128.00	f	t
906468	Acetilcolina receptores anticuerpos fijadores semiautomatizado o automatizado	380515.20	f	t
906336	Giardia lamblia antigeno semiautomatizado o automatizado	78531.25	f	t
906627	Cromogranina a semiautomatizado o automatizado	197148.75	f	t
906131	Trypanosoma cruzi anticuerpos ig g semiautomatizado o automatizado	128172.50	f	t
906825	Inmunofijacion automatizada	221500.00	f	t
906484	Microsomales higado y riñon anticuerpos semiautomatizado o automatizado	131735.00	f	t
906474	Gliadina anticuerpos ig a semiautomatizado o automatizado	106204.80	f	t
906475	Gliadina anticuerpos ig g semiautomatizado o automatizado	125673.60	f	t
901232	Neisseria gonorrhoeae cultivo	56391.25	f	t
906250	Virus de inmunodeficiencia humana prueba confirmatoria	269500.00	f	t
906509	Anticuerpos citotoxicos anti hla	682812.50	f	t
906438	Musculo liso anticuerpos semiautomatizado	64437.50	f	t
903013	Espermograma completo	141953.75	f	t
906226	Hepatitis delta anticuerpos semiautomatizado o automatizado	133536.00	f	t
908832	Virus de inmunodeficiencia humana carga viral	342600.00	f	t
903048	Proteina plasmatica asociada al embarazo [pappa-a]	96406.25	f	t
903049	Proteina plasmatica asociada al embarazo [pappa-a] y betagonadotropina corionica libre [bhcg libre] doble marcador	269570.00	f	t
901502	Clostridium toxina	230000.00	f	t
906912	Prealbumina semiautomatizado o automatizado	50312.50	f	t
906113	Entamoeba histolitica anticuerpos semiautomatizado o automatizado	120391.25	f	t
905737	Monoxido de carbono [carboxihemoglobina] semiautomatizado	95235.00	f	t
908436	Deteccion virus del papiloma humano pruebas de adn	155735.00	f	t
903003	Bicarbonato	110448.00	f	t
906492	Anticuerpos anti receptor de tsh semiautomatizado o automatizado	181235.00	f	t
903705	Vitamina b6 [piridoxina]	125781.25	f	t
906413	Centromero anticuerpos semiautomatizado o automatizado	69450.00	f	t
903708	Vitamina e [tocoferol]	98828.75	f	t
904302	Cortisol pre y postsupresion con dexametasona	76516.25	f	t
904710	Proteina transportadora de la somatomedina c	128906.25	f	t
904927	Triyodotironina reversa	122187.50	f	t
903437	Troponina i cuantitativa	110100.00	f	t
903005	Calculo renal analisis fisico-quimico cuantitativo	107827.20	f	t
906134	Test de avidez anticuerpos ig g toxoplasma semiautomatizado o automatizado	180000.00	f	t
860209	Trypanosoma cruzi prueba [de machado guerreiro]	33172.50	f	t
903040	Porfobilinogeno cualitativo en orina parcial	70668.00	f	t
906406	Anticuerpos nucleares extractables totales [ena] ss-a [ro] ss-b [la] rnp y sm semiautomatizado o automatizado	130665.60	f	t
904511	Hormona antimulleriana	321641.25	f	t
906329	Virus sincitial respiratorio antigeno	77064.00	f	t
906606	ANTIGENO DE CANCER DE TUBO DIGESTIVO [CA 19-9] SEMIAUTOMATIZADO O AUTOMATIZADO	56328.75	f	t
903044	SATURACION DE TRANSFERRINA	27812.50	f	t
905503	TACROLIMUS SEMIAUTOMATIZADO O AUTOMATIZADO	501953.75	f	t
903054	C TELOPEPTIDO	144843.75	f	t
906620	BETA 2 MICROGLOBULINA SEMIAUTOMATIZADO O AUTOMATIZADO	83187.00	f	t
902079	ESTUDIO DE ANTICOAGULANTE LUPICO	106329.60	f	t
906846	TOXOIDE TETANICO ANTICUERPOS Ig G	193125.00	f	t
906245	SarampiOn ANTICUERPOS Ig G SEMIAUTOMATIZADO O AUTOMATIZADO	80808.00	f	t
906481	BETA 2 GLICOPROTEINA I Ig G SEMIAUTOMATIZADO O AUTOMATIZADO	60625.00	f	t
906517	TIPIFICACION ANTIGENO LEUCOCITARIO HUMANO LOCUS B27	200976.25	f	t
906256	HELICOBACTER PYLORI ANTIGENO MATERIA FECAL	80468.75	f	t
903059	Metanefrinas Fraccionadas en Orina de 24 Horas INCLUYE Metanefrina (3-Metoxiadrenalina) Y Normetranefrina (3-Metoxinoradrenalina)	224610.00	f	t
908427	F2 FACTOR II O PROTROMBINA MUTACION G20210A	448156.80	f	t
908426	Metilentetrahidrofolato Reductasa (MTHFR) - Mutación C677T	346016.25	f	t
906834	INMUNOGLOBULINA E [Ig E] ESPECIFICA DOSIFICACION CADA ALERGENO SEMIAUTOMATIZADO O AUTOMATIZADO	567305.00	f	t
906470	Neuromielitis Óptica (NMO) - Aquaporina 4 IgG	1103125.00	f	t
906851	CALPROTECTINA SEMIAUTOMATIZADO O AUTOMATIZADO	209218.75	f	t
904720	ELASTASA PANCREATICA	711687.50	f	t
903022	HOMOCISTEINA	130860.00	f	t
903052	CITRATO EN ORINA DE 24 HORAS	88516.25	f	t
903011	DEOXIPIRIDINOLINA	203203.75	f	t
902039	RESISTENCIA A LA PROTEINA C ACTIVADA ASOCIADA A FACTOR V	193939.20	f	t
906813	FACTOR INTRINSECO ANTICUERPOS SEMIAUTOMATIZADO Y AUTOMATIZADO	207206.25	f	t
906023	Helicobacter pylori ANTICUERPOS Ig G SEMIAUTOMATIZADO O AUTOMATIZADO	52260.00	f	t
906024	Helicobacter pylori ANTICUERPOS Ig M SEMIAUTOMATIZADO O AUTOMATIZADO	88296.00	f	t
903881	CREATININA EN ORINA DE 24 HORAS	21875.00	f	t
908350	OTROS METABOLITOS DETERMINACION ESPECIFICO	785000.00	f	t
906822	Histamina semiautomatizado o automatizado	215625.00	f	t
906447	PM/SCL ANTICUERPOS SEMIAUTOMATIZADO O AUTOMATIZADO	184375.00	f	t
297412	Citomegalovirus Avidez, Anticuerpos IgG	464706.25	f	t
903068	METANEFRINAS FRACCIONADAS EN PLASMA SEMIAUTOMATIZADO O AUTOMATIZADO	402343.75	f	t
906854	Factor de Crecimiento Placentario, Niveles Sericos	333437.50	f	t
902018	FACTOR VIII DE LA COAGULACION	56250.00	f	t
908806	Hepatitis B, DNA Carga Viral PCR	492480.00	f	t
906133	Trypanosoma Cruzi (Chagas), Anticuerpos IgM	144218.75	f	t
906407	CARDIOLIPINA ANTICUERPOS Ig A SEMIAUTOMATIZADO O AUTOMATIZADO	89700.00	f	t
906332	Hepatitis B [HBsAg] ANTIGENO DE SUPERFICIE PRUEBA DE NEUTRALIZACION AUTOMATIZADA	87516.00	f	t
906806	COMPLEMENTO C1Q SEMIAUTOMATIZADO O AUTOMATIZADO	140820.00	f	t
903407	ALFA 1 GLICOPROTEINA ACIDA U OROMUCOIDE	136250.00	f	t
903036	Oxalatos (Ácido Oxálico) en Orina de 24 Horas	98716.80	f	t
906466	CITRULINA ANTICUERPOS [ANTI PEPTIDO CICLICO CITRULINADO] SEMIAUTOMATIZADO O AUTOMATIZADO	112235.00	f	t
906830	INMUNOGLOBULINA G [Ig G] SUBCLASES 1 2 3 4 SEMIAUTOMATIZADO O AUTOMATIZADO	577200.00	f	t
903423	D- XILOSA PRUEBA DE ABSORCION	75816.00	f	t
904701	Glucagón, Plasma	203182.50	f	t
90450617	Beta Estradiol, Saliva	64375.00	f	t
903039	Porfirinas Totales en Plasma / Suero	556250.00	f	t
905305	BENZODIACEPINAS CUANTITATIVAS AUTOMATIZADO	238867.20	f	t
905717	Tetrahidrocannabinol (Cannabis) en Orina (EIA) Cualitativo	38222.50	f	t
903701	Vitamina A (Retinol)	155000.00	f	t
905301	ANFETAMINAS Y METANFETAMINAS CUANTITATIVAS AUTOMATIZADO	154902.50	f	t
905716	MARIHUANA (CANABINOIDES) CUANTITATIVA EN ORINA, PRUEBA CONFIRMATORIA	162110.00	f	t
906917	CRIOGLOBULINAS	111328.75	f	t
904504	Estriol Total	42245.00	f	t
908872	Herpes simplex I y II IDENTIFICACION POR PRUEBAS MOLECULARES ESPECIFICO	461280.00	f	t
898002	ESTUDIO ANATOMOPATOLOGICO BASICO EN LIQUIDO CORPORAL O SECRECION	91797.50	f	t
906222	Hepatitis B ANTICUERPOS E [ANTI-HBe] SEMIAUTOMATIZADO O AUTOMATIZADO	63847.80	f	t
906318	Hepatitis B ANTIGENO e [Ag HBe] SEMIAUTOMATIZADO O AUTOMATIZADO	64950.00	f	t
906497	ANTICUERPOS ANTIFOSFOLIPASA A2	942770.40	f	t
906041	Treponema pallidum ANTICUERPOS Ig M SEMIAUTOMATIZADO O AUTOMATIZADO	138125.00	f	t
906626	GONADOTROPINA CORIONICA SUBUNIDAD BETA FRACCION LIBRE SEMIAUTOMATIZADO O AUTOMATIZADO	161562.50	f	t
903854	Magnesio en suero u otros fluidos	13406.25	f	t
902113	HEMOGLOBINA PLASMATICA	55536.00	f	t
902063	Protrombina Fragmento 1.2	488281.25	f	t
902072	Cofactor de Ristocetina (Factor Von Willebrand Funcion	196934.40	f	t
906809	Electroforesis de Hemoglobina (Capilar) (Detecta cada	78125.00	f	t
902022	FACTOR XII [FACTOR DE HAGEMAN]	192500.00	f	t
906455	SCL-70 ANTICUERPOS SEMIAUTOMATIZADO O AUTOMATIZADO	60000.00	f	t
903702	Vitamina B1 (Tiamina) en Sangre Total	171875.00	f	t
898001	CITOLOGIA VAGINAL	52475.04	f	t
905798	PESQUISA DE ORINA NICOTINA	219072.60	f	t
903863	PROTEINAS TOTALES EN SUERO Y OTROS FLUIDOS	8980.20	f	t
903869	UREA	5229.36	f	t
902204	VSG	2049.84	f	t
907109	DENSIDAD URINARIA	4212.00	f	t
903835	FOSFORO EN SUERO U OTROS FLUIDOS	4368.00	f	t
911015	HEMOCLASIFICACION SISTEMA Rh [ANTIGENO Rh D] POR MICROTECNICA	5460.00	f	t
902042	TIEMPO ACTIVADO DE COAGULACION	5772.00	f	t
902223	RECUENTO DE RETICULOCITOS METODO MANUAL	6240.00	f	t
903873	CALCIO EN ORINA PARCIAL	7500.00	f	t
903877	ACIDO URICO EN ORINA PARCIAL	8250.00	f	t
903859	POTASIO EN SUERO U OTROS FLUIDOS	8736.00	f	t
903836	FOSFORO EN ORINA DE 24 HORAS	8892.00	f	t
903811	CALCIO AUTOMATIZADO EN ORINA DE 24 HORAS	9048.00	f	t
903824	CREATININA EN ORINA DE 24 HORAS	9300.00	f	t
907009	SANGRE OCULTA EN MATERIA FECAL DETERMINACION DE HEMOGLOBINA HUMANA ESPECIFICA	11100.00	f	t
903878	POTASIO EN ORINA PARCIAL	11856.00	f	t
906914	PROTEINA C REACTIVA MANUAL O SEMIAUTOMATIZADO	12150.00	f	t
903806	AMILASA EN ORINA DE 24 HORAS	14508.00	f	t
903865	SODIO EN ORINA DE 24 HORAS	15600.00	f	t
905312	LITIO AUTOMATIZADO	16350.00	f	t
903823	CREATININA DEPURACION	19407.46	f	t
904923	TRIYODOTIRONINA CAPTACION	19656.00	f	t
898016	ESTUDIO ANATOMOPATOLOGICO BASICO EN CITOLOGIA CERVICOVAGINAL SEMIAUTOMATIZADO O AUTOMATIZADO	19812.00	f	t
892901	TOMA NO QUIRURGICA DE MUESTRA O TEJIDO CERVICOVAGINAL PARA ESTUDIO CITOLOGICO	20217.60	f	t
906440	ANTICUERPOS ANTINUCLEARES AUTOMATIZADO	20904.00	f	t
907108	GLOBULOS ROJOS MORFOLOGIA EN ORINA	21687.12	f	t
903887	PRUEBA DE TOLERANCIA A LA GLUCOSA POR 2 HORAS 4 MUESTRAS: 0 30 60 Y 120 MINUTOS	21840.00	f	t
907014	COPROSCOPICO SERIADO TRES MUESTRAS	23400.00	f	t
906905	COMPLEMENTO SERICO C3 SEMIAUTOMATIZADO	23463.00	f	t
906907	COMPLEMENTO SERICO C4 SEMIAUTOMATIZADO	23463.00	f	t
911004	ANTICUERPOS IRREGULARES DETECCION COOMBS INDIRECTO RASTREO ANTICUERPOS IRREGULARES PRUEBA DE ANTIGLOBULINA INDIRECTA ESCRUTINIO DE ANTICUERPOS IRREGULARES EN TUBO	25272.00	f	t
907201	ESPERMOGRAMA BASICO	25428.00	f	t
907003	COPROLOGICO POR CONCENTRACION	25738.20	f	t
903879	MAGNESIO EN ORINA PARCIAL	26535.60	f	t
903886	PRUEBA DE TOLERANCIA A LA GLUCOSA POR 2 HORAS 3 MUESTRAS: 0 60 Y 120 MINUTOS	29400.00	f	t
903880	CLORO EN ORINA PARCIAL	29640.00	f	t
904902	HORMONA ESTIMULANTE DEL TIROIDES	30108.00	f	t
906462	TIROIDEOS PEROXIDASA ANTICUERPOS	30300.00	f	t
903855	MAGNESIO EN ORINA DE 24 HORAS	31200.00	f	t
905204	BARBITURICOS SEMICUANTITATIVO MANUAL O SEMIAUTOMATIZADO	31200.00	f	t
905306	BENZODIACEPINAS SEMICUANTITATIVO MANUAL O SEMIAUTOMATIZADO	31200.00	f	t
911017	HEMOCLASIFICACION SISTEMA ABO DIRECTA [HEMOCLASIFICACION GLOBULAR] POR MICROTECNICA	32916.00	f	t
903814	CLORO EN ORINA DE 24 HORAS	33696.00	f	t
903027	MICROALBUMINURIA AUTOMATIZADA EN ORINA DE 24 HORAS	36606.96	f	t
905302	ANFETAMINAS Y METANFETAMINAS SEMICUANTITATIVA MANUAL O SEMIAUTOMATIZADO	37851.84	f	t
902048	TIEMPO DE TROMBINA	38064.00	f	t
890125	ATENCION VISITA AL SITIO DE TRABAJO POR EQUIPO INTERDISCIPLINARIO	39000.00	f	t
903042	PROTEINA TRANSPORTADORA DE HORMONAS SEXUALES [PTHS]	39165.36	f	t
901109	COLORACION TINTA CHINA Y LECTURA	41184.00	f	t
903826	CUERPOS CETONICOS O CETONAS EN ORINA	42120.00	f	t
904912	HORMONA PARATIROIDEA MOLECULA INTACTA	43220.27	f	t
903033	OSMOLARIDAD EN ORINA	44304.00	f	t
903889	PRUEBA DE TOLERANCIA A LA GLUCOSA POR 3 HORAS 5 MUESTRAS: 0 30 60 120 Y 180 MINUTOS	48360.00	f	t
901302	Demodex EXAMEN DIRECTO	49296.00	f	t
903402	ALDOLASA	49296.00	f	t
903837	FRACCION EXCRETADA DE SODIO	51012.00	f	t
906215	Epstein-Barr ANTICUERPOS Ig M CAPSULA EB-VCA-M SEMIAUTOMATIZADO O AUTOMATIZADO	51636.00	f	t
901210	CULTIVO ESPECIAL PARA OTROS MICROORGANISMOS EN CUALQUIER MUESTRA	53508.00	f	t
904405	MACROPROLACTINA	56316.00	f	t
905705	ALCOHOL ETILICO AUTOMATIZADO	57408.00	f	t
906212	Epstein-Barr ANTICUERPOS Ig G CAPSULA EB-VCA-G SEMIAUTOMATIZADO O AUTOMATIZADO	58500.00	f	t
906436	MUSCULO LISO ANTICUERPOS AUTOMATIZADO	59748.00	f	t
902011	PRUEBA DE MEZCLAS DEL TIEMPO DE TROMBOPLASTINA PARCIAL	59850.00	f	t
906428	ISOLEUCOAGLUTININAS	60216.00	f	t
903030	MIOGLOBINA CARDIACA	61620.00	f	t
902016	FACTOR V DE LA COAGULACION [LABIL O PROACELERINA]	62712.00	f	t
903419	COLINESTERASA EN ERITROCITOS [ACETILCOLINESTERASA]	62712.00	f	t
907015	ESTEATOCRITO ACIDO	63492.00	f	t
904926	TIROXINA NORMALIZADA	64159.68	f	t
904505	ESTRIOL LIBRE	67704.00	f	t
906034	Mycoplasma pneumoniae ANTICUERPOS Ig G SEMIAUTOMATIZADO O AUTOMATIZADO	68796.00	f	t
903401	ADENOSIN DEAMINASA [ADA]	69108.00	f	t
906268	TEST DE AVIDEZ ANTICUERPOS Ig G Rubeola SEMIAUTOMATIZADO O AUTOMATIZADO	69264.00	f	t
906036	Mycoplasma pneumoniae ANTICUERPOS Ig M SEMIAUTOMATIZADO O AUTOMATIZADO	71136.00	f	t
906823	INHIBIDOR C1 ESTERASA CONCENTRACION O FUNCIONAL SEMIAUTOMATIZADO O AUTOMATIZADO	72384.00	f	t
903421	COPROPORFIRINAS EN ORINA DE 24 HORAS	72696.00	f	t
906013	Brucella spp ANTICUERPOS MANUAL	72696.00	f	t
903031	MIOGLOBINA EN ORINA O EN SUERO	72696.00	f	t
903890	PRUEBA DE TOLERANCIA A LA GLUCOSA POR 4 HORAS 6 MUESTRAS: 0 30 60 120 180 Y 240 MINUTOS	73192.08	f	t
904005	RENINA ACTIVIDAD PLASMATICA	74100.00	f	t
902007	ANTITROMBINA III FUNCIONAL AUTOMATIZADA	74724.00	f	t
903070	IDENTIFICACION DE OTRA PROTEINA ESPECIFICA	76128.00	f	t
898003	ESTUDIO ANATOMOPATOLOGICO BASICO EN CITOLOGIA POR ASPIRACION CON AGUJA FINA [ACAF] DE CUALQUIER TEJIDO U ORGANO	76350.00	f	t
908856	IDENTIFICACION DE OTRO VIRUS ESPECIFICA POR PRUEBAS MOLECULARES	76350.00	f	t
906301	Adenovirus ANTIGENO	77064.00	f	t
890405	INTERCONSULTA POR ENFERMERIA	77844.00	f	t
902217	PRUEBA DE TORNIQUETE [FRAGILIDAD CAPILAR]	78780.00	f	t
903432	NUCLEOTIDASA 5	81120.00	f	t
906126	Toxoplasma gondii ANTICUERPOS Ig A SEMIAUTOMATIZADO O AUTOMATIZADO	84150.00	f	t
905734	METADONA SEMIAUTOMATIZADO O AUTOMATIZADO	84552.00	f	t
906125	Toxocara canis ANTICUERPOS SEMIAUTOMATIZADO O AUTOMATIZADO	88296.00	f	t
906319	Hepatitis delta ANTIGENO [Ag HVD] SEMIAUTOMATIZADO O AUTOMATIZADO	89544.00	f	t
903853	LIQUIDO SINOVIAL EXAMEN FISICO Y CITOQUIMICO CON RECUENTO Y MORFOLOGIA DE ERITROCITOS Y LEUCOCITOS GLUCOSA PROTEINAS Y TEST DE MUCINA	90480.00	f	t
904711	INSULINA CURVA DE 2 HORAS 3 MUESTRAS: 0 60 Y 120 MINUTOS	91800.00	f	t
906340	SARS CoV 2 [COVID-19] ANTIGENO	92572.20	f	t
905303	ANTIDEPRESIVOS TRICICLICOS CUANTITATIVO AUTOMATIZADO	92820.00	f	t
905739	OPIACEOS SEMIAUTOMATIZADO O AUTOMATIZADO	92976.00	f	t
906853	INTERLEUQUINA 6	93132.00	f	t
906498	IDENTIFICACION DE OTROS ANTICUERPOS ESPECIFICO SEMIAUTOMATIZADO O AUTOMATIZADO	94692.00	f	t
903892	PRUEBA DE TOLERANCIA A LA GLUCOSA POR 5 HORAS 7 MUESTRAS: 0 30 60 120 180 240 Y 300 MINUTOS	95150.64	f	t
906843	INMUNOGLOBULINAS CADENAS LIVIANAS LIBRES LAMBDA SEMIAUTOMATIZADO O AUTOMATIZADO	95250.00	f	t
906431	MEMBRANA BASAL DEL GLOMERULO ANTICUERPOS Ig G SEMIAUTOMATIZADO O AUTOMATIZADO	95472.00	f	t
903102	ACIDO CITRICO EN ORINA DE 24 HORAS	97593.60	f	t
903601	ALUMINIO EN ORINA DE 24 HORAS	97593.60	f	t
904507	ESTRONA SEMIAUTOMATIZADO O AUTOMATIZADO	97593.60	f	t
904810	DEOXICORTISOL 11	97593.60	f	t
904901	GLOBULINA TRANSPORTADORA DE TIROXINA	96096.00	f	t
903822	CREATINA	98342.40	f	t
902010	PRUEBA DE MEZCLAS DEL TIEMPO DE PROTOMBINA	97032.00	f	t
911007	COOMBS DIRECTO FRACCIONADO MONOESPECIFICO INMUNOGLOBULINAS Y FRACCIONES DEL COMPLEMENTO POR MICROTECNICA	98966.40	f	t
903834	FOSFATASA ALCALINA ESPECIFICA DE HUESO	97656.00	f	t
904201	HORMONA DE CRECIMIENTO [SOMATOTROPICA] PRE Y POST ESTIMULACION CADA MUESTRA	97812.00	f	t
860205	TUBERCULINA PRUEBA [DE MANTOUX]	98124.00	f	t
904301	CORTISOL PRE Y POST ESTIMULACION 2 MUESTRAS	98563.92	f	t
904202	HORMONA DEL CRECIMIENTO [SOMATOTROPICA] PRE Y POST EJERCICIO CADA MUESTRA	100838.40	f	t
904802	ALDOSTERONA EN ORINA	102710.40	f	t
905308	FENCICLIDINA	102710.40	f	t
902033	PROTEINA C DE LA COAGULACION ACTIVIDAD	101100.00	f	t
903610	ALUMINIO EN ORINA PARCIAL	101244.00	f	t
906234	Influenza TIPO A ANTICUERPOS Ig G	101244.00	f	t
906235	Influenza TIPO A ANTICUERPOS Ig M	101244.00	f	t
906473	ENDOMISIO ANTICUERPOS Ig M SEMIAUTOMATIZADO O AUTOMATIZADO	101244.00	f	t
905502	CICLOSPORINA A O METABOLITOS SEMIAUTOMATIZADO O AUTOMATIZADO	103084.80	f	t
908892	Virus del Papiloma Humano VPH GENOTIPO	103584.00	f	t
903066	PEPTIDO ATRIAL NATRIURETICO [BNP] [PEPTIDO CEREBRAL NATRIURETICO]	102668.40	f	t
906029	Leptospira ANTICUERPOS Ig G SEMIAUTOMATIZADO O AUTOMATIZADO	102804.00	f	t
906030	Leptospira ANTICUERPOS Ig M SEMIAUTOMATIZADO O AUTOMATIZADO	102804.00	f	t
906201	Adenovirus ANTICUERPOS Ig G SEMIAUTOMATIZADO O AUTOMATIZADO	103116.00	f	t
904111	HORMONA ADRENOCORTICOTROPICA PRE Y POST CADA MUESTRA	105081.60	f	t
903053	CITRATOS EN ORINA PARCIAL	104208.00	f	t
906266	Hepatitis E ANTICUERPOS Ig G SEMIAUTOMATIZADO O AUTOMATIZADO	104364.00	f	t
903001	ALFA 2 MACROGLOBULINA	106204.80	f	t
906203	Adenovirus ANTICUERPOS Ig M SEMIAUTOMATIZADO O AUTOMATIZADO	106704.00	f	t
903101	ACIDOS BILIARES TOTALES	104988.00	f	t
902119	PRUEBA DE NEUTRALIZACION PLAQUETARIA	105456.00	f	t
901218	CULTIVO PARA MICROORGANISMOS ANAEROBIOS DE CUALQUIER MUESTRA DIFERENTE A MEDULAOSEA	107520.00	f	t
904207	HORMONA DEL CRECIMIENTO [SOMATOTROPICA] PRE Y POST ESTIMULO GLUCOSA CADA MUESTRA	107952.00	f	t
906842	INMUNOGLOBULINAS CADENAS LIVIANAS LIBRES KAPPA SEMIAUTOMATIZADO O AUTOMATIZADO	108201.60	f	t
904703	INSULINA CURVA CINCO MUESTRAS	108201.60	f	t
906267	Hepatitis E ANTICUERPOS Ig M SEMIAUTOMATIZADO O AUTOMATIZADO	108451.20	f	t
906314	Cryptococcus neoformans ANTIGENO	108720.00	f	t
904002	ENZIMA CONVERTIDORA DE ANGIOTENSINA	109200.00	f	t
871121	RADIOGRAFIA DE TORAX P.A. O A.P. Y LATERAL DECUBITO LATERAL OBLICUAS O LATERAL	109574.40	f	t
906018	Chlamydia trachomatis ANTICUERPOS Ig A SEMIAUTOMATIZADO O AUTOMATIZADO	108108.00	f	t
908314	CISTINA CUANTITATIVA	108108.00	f	t
902054	INHIBIDOR DE TROMBOPLASTINA TISULAR	110448.00	f	t
906419	ESPERMATOZOIDES ANTICUERPOS AUTOMATIZADO	110448.00	f	t
904205	HORMONA DEL CRECIMIENTO [SOMATOTROPICA] PRE Y POST ESTIMULO CLONIDINA CADA MUESTRA	108618.05	f	t
906485	MIELOPEROXIDASA ANTICUERPOS SEMIAUTOMATIZADO O AUTOMATIZADO	108925.20	f	t
903025	METANEFRINAS TOTALES EN ORINA DE 24 HORAS	110947.20	f	t
906321	Influenza ANTIGENO	109512.00	f	t
903023	HIDROXIPROLINA EN ORINA	111820.80	f	t
906480	BETA 2 GLICOPROTEINA I Ig A SEMIAUTOMATIZADO O AUTOMATIZADO	110448.00	f	t
906848	INTERFERON GAMMA [GAMMAINTERFERON]	110448.00	f	t
904712	INSULINA CURVA DE 2 HORAS 4 MUESTRAS: 0 30 60 Y 120 MINUTOS	112694.40	f	t
906008	Borrelia burgdorferi ANTICUERPOS Ig G SEMIAUTOMATIZADO O AUTOMATIZADO	111228.00	f	t
903894	PRUEBA DE TOLERANCIA A LA GLUCOSA POR 6 HORAS 8 MUESTRAS: 0 30 60 120 180 240 300 Y 360	111702.24	f	t
906486	PROTEINASA 3 ANTICUERPOS SEMIAUTOMATIZADO O AUTOMATIZADO	113706.53	f	t
903106	ACIDO FOLICO EN ERITROCITOS	113568.00	f	t
906216	Epstein-Barr ANTICUERPOS Ig M NUCLEARES EBNA-M SEMIAUTOMATIZADO O AUTOMATIZADO	116188.80	f	t
903439	TROPONINA T CUANTITATIVA	115350.00	f	t
898101	ESTUDIO DE COLORACION BASICA EN BIOPSIA	118185.60	f	t
902037	PROTEINA S DE LA COAGULACION ANTIGENO LIBRE	116220.00	f	t
906138	Saccharomyces cerevisiae ANTICUERPOS Ig A SEMIAUTOMATIZADO O AUTOMATIZADO	118560.00	f	t
906009	Borrelia burgdorferi ANTICUERPOS Ig M SEMIAUTOMATIZADO O AUTOMATIZADO	116844.00	f	t
898201	ESTUDIO DE COLORACION BASICA EN ESPECIMEN DE RECONOCIMIENTO	119880.00	f	t
902035	PROTEINA S DE LA COAGULACION ACTIVIDAD	120360.00	f	t
903104	ACIDO DELTA AMINOLEVULINICO [ALA] EN ORINA DE 24 HORAS	122054.40	f	t
901212	CULTIVO PARA HONGOS MICOSIS PROFUNDA	123302.40	f	t
905738	MONOXIDO DE CARBONO [CARBOXIHEMOGLOBINA] AUTOMATIZADO	124675.20	f	t
903017	FOSFATASA ALCALINA ISOENZIMA	125673.60	f	t
898018	ESTUDIO ANATOMOPATOLOGICO EN CITOLOGIA O MIELOGRAMA POR INMUNOHISTOQUIMICA MARCADOR ESPECIFICO	125673.60	f	t
903433	PROTOPORFIRINA ZINC ERITROCITARIA	126048.00	f	t
901009	DETECCION DE CARBAPENEMASAS EDTA TEST DE HODGE MODIFICADO ACIDO BORONICO	127171.20	f	t
903051	UROPORFIRINAS CUALITATIVAS	127171.20	f	t
954626	POTENCIALES EVOCADOS AUDITIVOS DE CORTA LATENCIA MEDICION DE INTEGRIDAD	129168.00	f	t
905722	HIDROCARBUROS AUTOMATIZADO	129792.00	f	t
906214	Epstein-Barr ANTICUERPOS Ig G TEMPRANOS G SEMIAUTOMATIZADO O AUTOMATIZADO	130915.20	f	t
906007	Bordetella pertussi ANTICUERPOS Ig M AUTOMATIZADO	131040.00	f	t
911011	FENOTIPO ERITROCITARIO EXTENDIDO POR MICROTECNICA CUALQUIER ANTIGENO	132412.80	f	t
908420	ESTUDIOS MOLECULARES DE GENES ESPECIFICOS	132537.60	f	t
904605	DIHIDROTESTOSTERONA	133536.00	f	t
906139	Saccharomyces cerevisiae ANTICUERPOS Ig G SEMIAUTOMATIZADO O AUTOMATIZADO	134908.80	f	t
898004	ESTUDIO ANATOMOPATOLOGICO BASICO EN ASPIRADO DE MEDULA OSEA MIELOGRAMA	135840.00	f	t
904401	ESTRADIOL PRE Y POST GONADOTROPINA CORIONICA CADA MUESTRA	137529.60	f	t
871040	RADIOGRAFIA DE COLUMNA LUMBOSACRA	137760.00	f	t
906410	CELULAS DE PURKINGE ANTICUERPOS SEMIAUTOMATIZADO O AUTOMATIZADO	138278.40	f	t
905759	SUSTANCIAS ALUCINOGENAS	138652.80	f	t
904102	HORMONA ANTIDIURETICA	139276.80	f	t
906213	Epstein-Barr ANTICUERPOS Ig G NUCLEARES EBNA-G SEMIAUTOMATIZADO O AUTOMATIZADO	140025.60	f	t
904707	PROINSULINA	140649.60	f	t
902002	AGREGACION PLAQUETARIA CON RISTOCETINA 2 DILUCIONES [RIPA]	140774.40	f	t
903440	TRIPTASA NIVELES SEMIAUTOMATIZADO O AUTOMATIZADO	141772.80	f	t
905106	NIVEL DE INHIBIDORES INDIRECTOS DEL FACTOR Xa HEPARINA DE BAJO PESO MOLECULAR	142022.40	f	t
905762	ACIDO HIPURICO SEMIAUTOMATIZADO	142272.00	f	t
903058	METANEFRINAS EN ORINA PARCIAL	142646.40	f	t
906227	Hepatitis delta ANTICUERPOS Ig M SEMIAUTOMATIZADO O AUTOMATIZADO	144892.80	f	t
903435	SEROTONINA-5 HIDROXI-TRIPTAMINA EN ORINA DE 24HORAS	145142.40	f	t
904208	HORMONA DEL CRECIMIENTO [SOMATOTROPICA] PRE Y POST ESTIMULO INSULINA CADA MUESTRA	146390.40	f	t
906105	CAndida albicans ANTICUERPOS Ig G SEMIAUTOMATIZADO O AUTOMATIZADO	146889.60	f	t
908338	AMINOACIDOS CUANTITATIVOS	148262.40	f	t
902012	FACTOR II DE LA COAGULACION CUANTIFICACION [PROTROMBINA]	148512.00	f	t
903004	CALCULO BILIAR ANALISIS FISICO-QUIMICO CUANTITATIVO	149011.20	f	t
906032	Mycobacterium tuberculosis ANTICUERPOS SEMIAUTOMATIZADO O AUTOMATIZADO	151257.60	f	t
906259	Parvovirus B19 ANTICUERPOS SEMIAUTOMATIZADO O AUTOMATIZADO	152380.80	f	t
906045	Bartonella henselae ANTICUERPOS Ig G SEMIAUTOMATIZADO O AUTOMATIZADO	152505.60	f	t
906022	Helicobacter pylori ANTICUERPOS Ig A SEMIAUTOMATIZADO O AUTOMATIZADO	154377.60	f	t
902109	GLUCOSA 6 FOSFATO DESHIDROGENASA CUANTITATIVA	155625.60	f	t
906116	Giardia lamblia ANTICUERPO Ig G SEMIAUTOMATIZADO O AUTOMATIZADO	157497.60	f	t
904713	INSULINA CURVA DE 3 HORAS 6 MUESTRAS: 0 30 60 90 120 Y 180 MINUTOS	161241.60	f	t
905758	SOLVENTES O METABOLITOS AUTOMATIZADO	161241.60	f	t
906483	ACIDO GLUTAMICO DECARBOXILASA ANTICUERPO SEMIAUTOMATIZADO O AUTOMATIZADO	161491.20	f	t
906017	Chlamydia psittaci ANTICUERPOS Ig M SEMIAUTOMATIZADO O AUTOMATIZADO	162240.00	f	t
904803	ANDROSTENEDIOL GLUCURONIDO 3 ALFA	163113.60	f	t
906005	Bordetella pertussi ANTICUERPOS Ig G AUTOMATIZADO	163113.60	f	t
906110	Echinococcus ANTICUERPOS	163113.60	f	t
906405	ADRENAL AUTOANTICUERPOS SEMIAUTOMATIZADA O AUTOMATIZADA	163113.60	f	t
904714	INSULINA CURVA DE 4 HORAS 6 MUESTRAS: 0 30 60 120 180 Y 240 MINUTOS	164860.80	f	t
906269	TEST DE AVIDEZ ANTICUERPOS Ig G Citomegalovirus SEMIAUTOMATIZADO O AUTOMATIZADO	165110.40	f	t
906046	Bartonella henselae ANTICUERPOS Ig M SEMIAUTOMATIZADO O AUTOMATIZADO	165734.40	f	t
903062	MEDICION DE GASES EN SANGRE VENOSA	169729.92	f	t
903424	DESHIDROGENASA HIDROXIBUTIRICA	171974.40	f	t
905709	ARSENICO SEMIAUTOMATIZADO	172099.20	f	t
906622	ENOLASA NEURONAL ESPECIFICA SEMIAUTOMATIZADO O AUTOMATIZADO	173347.20	f	t
905755	SALICILATOS AUTOMATIZADO	173721.60	f	t
906841	PROCALCITONINA SEMIAUTOMATIZADO O AUTOMATIZADO	176841.60	f	t
904721	PEPTIDO INTESTINAL VASOACTIVO	178588.80	f	t
905761	FENOL SEMIAUTOMATIZADO	179088.00	f	t
903032	N-TELOPEPTIDO	182208.00	f	t
908355	BIOTINIDASA ACTIVIDAD	182332.80	f	t
902052	CRIOFIBRINOGENO	183331.20	f	t
904403	INHIBINA A	185827.20	f	t
906011	Brucella abortus ANTICUERPOS Ig M SEMIAUTOMATIZADA O AUTOMATIZADO	187324.80	f	t
905801	NIVEL DE SUSTANCIA TERAPEUTICA ESPECIFICA	188822.40	f	t
902003	AGREGACION PLAQUETARIA CURVA	190320.00	f	t
904716	INSULINA CURVA DE 5 HORAS 7 MUESTRAS: 0 30 60 120 180 240 Y 300 MINUTOS	195187.20	f	t
905202	ACIDO VALPROICO LIBRE AUTOMATIZADO	196560.00	f	t
901220	Helicobacter pylori CULTIVO	201676.80	f	t
902110	HEMOGLOBINA A 2	201676.80	f	t
903107	ACIDO FORMICO EN ORINA	201676.80	f	t
906435	MUSCULO ESTRIADO ANTICUERPOS	201676.80	f	t
906845	TOXOIDE DIFTERICO ANTICUERPOS Ig G	202924.80	f	t
902059	INHIBIDOR DE FACTOR VIII	203424.00	f	t
908340	CARBOHIDRATOS CUANTITATIVOS	208041.60	f	t
902001	ADHESIVIDAD PLAQUETARIA	209414.40	f	t
902056	INHIBIDOR DE FACTOR IX	212534.40	f	t
902057	INHIBIDOR DE FACTOR V	215779.20	f	t
903704	VITAMINA B2 [RIBOFLAVINA]	221640.00	f	t
908890	DETECCION Virus del Papiloma Humano POR PRUEBAS MOLECULARES ESPECIFICO	222393.60	f	t
903050	ALFAFETOPROTEINA [AFP] BETAGONADOTROPINA CORIONICA LIBRE [BHCG LIBRE] Y ESTRIOL TRIPLE MARCADOR	225513.60	f	t
904303	CORTISOL Y GLUCOSA PRE Y POST INSULINA HASTA 4 MUESTRAS	230755.20	f	t
903024	LACTOGENO PLACENTARIO	238867.20	f	t
906416	DEOXIRRIBONUCLEASA B AUTOANTICUERPOS [ANTI ADN B] AUTOMATIZADO	238867.20	f	t
904715	INSULINA CURVA DE 4 HORAS 7 MUESTRAS: 0 30 60 90 120 180 Y 240 MINUTOS	241600.32	f	t
908330	ARILSULFATASA A ACTIVIDAD	245606.40	f	t
906312	Coxsackie B ANTIGENO SEMIAUTOMATIZADO O AUTOMATIZADO	245980.80	f	t
908305	PIRUVATOCINASA ACTIVIDAD	247852.80	f	t
902061	INHIBIDOR DE FACTOR XI	250224.00	f	t
902062	INHIBIDOR DE FACTOR XII	250224.00	f	t
903839	GASES ARTERIALES EN REPOSO O EN EJERCICIO	250954.56	f	t
906107	Cisticerco ANTICUERPOS Ig G SEMIAUTOMATIZADO O AUTOMATIZADO	254217.60	f	t
904404	INHIBINA B	254467.20	f	t
903047	TRIPSINA EN SUERO O EN MATERIA FECAL	258211.20	f	t
903829	DESHIDROGENASA LACTICA ISOENZIMAS	258211.20	f	t
906339	Clostridium difficile ANTIGENO A Y B	273936.00	f	t
906424	HISTONA ANTICUERPOS SEMIAUTOMATIZADO O AUTOMATIZADO	276182.40	f	t
908858	IDENTIFICACION DE OTRO HONGO ESPECIFICO POR PRUEBAS MOLECULARES	283171.20	f	t
906120	HONGOS ANTICUERPOS TOTALES SEMIAUTOMATIZADO O AUTOMATIZADO	285043.20	f	t
901311	Leptospira SEROTIPIFICACION	286416.00	f	t
906333	Aspergillus spp ANTIGENO GALACTOMANAN SEMIAUTOMATIZADO O AUTOMATIZADO	286416.00	f	t
938501	REHABILITACION PROFESIONAL VOCACIONAL FAMILIAR ESCOLAR O LABORAL	286416.00	f	t
906135	Aspergillus ANTICUERPOS Ig G SEMIAUTOMATIZADO O AUTOMATIZADO	288412.80	f	t
898221	ESTUDIO DE COLORACION BASICA EN ESPECIMEN CON MULTIPLE MUESTREO	289036.80	f	t
903064	HEMOPEXINA	295276.80	f	t
903711	VITAMINA K	295276.80	f	t
906236	Influenza TIPO B ANTICUERPOS Ig G	295276.80	f	t
906801	BETA 2 GLICOPROTEINA I SEMIAUTOMATIZADO O AUTOMATIZADO	295276.80	f	t
906487	NEURONALES ANTICUERPOS ANTI-Hu Yo Ri Fifisina CV2 Ma2 SEMIAUTOMATIZADO O AUTOMATIZADO	295276.80	f	t
903043	PRUEBA DE ALIENTO [13 C UREA] PARA Helicobacter pilory	305040.00	f	t
930105	EVALUACION DEL DESEMPEÑO OCUPACIONAL	317241.60	f	t
902058	INHIBIDOR DE FACTOR VII	319737.60	f	t
906322	Legionella spp ANTIGENO	320985.60	f	t
908332	HEXOSAMINIDASA A Y B ACTIVIDAD	332592.00	f	t
905505	EVEROLIMUS SEMIAUTOMATIZADO O AUTOMATIZADO	338956.80	f	t
903612	ELECTROLITOS EN SUDOR [IONTOFORESIS] MEDICION DIRECTA	345321.60	f	t
906628	PROTEINA EPIDIDIMAL HUMANA 4 HE-4 SEMIAUTOMATIZADO O AUTOMATIZADO	352809.60	f	t
906048	Coxiella burnetii ANTICUERPOS Ig G SEMIAUTOMATIZADO O AUTOMATIZADO	356928.00	f	t
906310	Coxsackie A ANTIGENO POR NEUTRALIZACION SEMIAUTOMATIZADO O AUTOMATIZADO	356928.00	f	t
901004	HONGOS PRUEBAS DE SENSIBILIDAD	362793.60	f	t
908316	FENILALANINA CUANTITATIVA	373152.00	f	t
906839	RECEPTORES DE INTERLEUQUINA 2 CD25 POR INMUNOHISTOQUIMICA	376272.00	f	t
908876	Leishmania IDENTIFICACION POR PRUEBAS MOLECULARES ESPECIFICO	376272.00	f	t
904206	HORMONA DEL CRECIMIENTO [SOMATOTROPICA] PRE Y POST ESTIMULO GLUCAGON CADA MUESTRA	376272.00	f	t
904719	PEPTIDO C PRE Y POST GLUCAGON	377769.60	f	t
906503	TIPIFICACION ANTIGENO LEUCOCITARIO HUMANO LOCUS B	380140.80	f	t
906401	ACETILCOLINA RECEPTORES ANTICUERPOS BLOQUEADORES AUTOMATIZADO	380515.20	f	t
903441	IDENTIFICACION DE OTRA ENZIMA ESPECIFICA	384009.60	f	t
908324	ARILSULFATASA B ACTIVIDAD	389126.40	f	t
906706	LEUCOCITOS CD34 CELULAS PROGENITORAS SEMIAUTOMATIZADO O AUTOMATIZADO	395865.60	f	t
908807	Hepatitis C CARGA VIRAL	402840.00	f	t
906302	ANTIGENO P 24 Virus de Inmunodeficiencia Humana 1	404102.40	f	t
908805	Citomegalovirus CARGA VIRAL	405600.00	f	t
904709	ADIPONECTINA	405724.80	f	t
908328	GLICOSAMINOGLICANOS [MUCOPOLISACARIDOS] CUALITATIVOS	413640.00	f	t
908349	OTRAS ENZIMAS ACTIVIDAD ESPECIFICO	414835.20	f	t
906818	Hepatitis C PRUEBA CONFIRMATORIA SEMIAUTOMATIZADO O AUTOMATIZADO	416083.20	f	t
906494	21 HIDROXILASA ANTICUERPOS SEMIAUTOMATIZADO O AUTOMATIZADO	418579.20	f	t
902027	INHIBIDOR DEL ACTIVADOR DE PLASMINOGENO [PAI 1]	432806.40	f	t
906738	LINFOCITOS CD56 LINFOCITOS NK SEMIAUTOMATIZADO O AUTOMATIZADO	432806.40	f	t
908857	IDENTIFICACION DE OTRO PARASITO ESPECIFICO POR PRUEBAS MOLECULARES	432806.40	f	t
908871	Hepatitis C IDENTIFICACION POR PRUEBAS MOLECULARES ESPECIFICO	432806.40	f	t
908862	Citomegalovirus IDENTIFICACION POR PRUEBAS MOLECULARES ESPECIFICO	432806.40	f	t
902069	MULTIMEROS DEL FACTOR DE VON WILLEBRAND: VWF:MA	439420.80	f	t
905416	ITRACONAZOLE AUTOMATIZADO	458390.40	f	t
906514	TIPIFICACION DE ANTIGENO LEUCOCITARIO HUMANO LOCUS DQ	463632.00	f	t
908337	RELACION LACTATO/PIRUVATO	475238.40	f	t
908873	Mycobacterium tuberculosis IDENTIFICACION POR PRUEBAS MOLECULARES ESPECIFICO	477609.60	f	t
908888	Chlamydia IDENTIFICACION POR PRUEBAS MOLECULARES ESPECIFICO	514924.80	f	t
906136	Aspergillus ANTICUERPOS Ig M SEMIAUTOMATIZADO O AUTOMATIZADO	518668.80	f	t
908889	Neisseria gonorrhoeae IDENTIFICACION POR PRUEBAS MOLECULARES ESPECIFICO	518668.80	f	t
908327	GALACTOSA 6 SULFATO SULFATASA ACTIVIDAD	521289.60	f	t
906852	INTERLEUQUINA 1	552115.20	f	t
908875	Mycobacterium leprae IDENTIFICACION POR PRUEBAS MOLECULARES ESPECIFICO	554112.00	f	t
906239	Poliovirus ANTICUERPOS SEMIAUTOMATIZADO O AUTOMATIZADO	558604.80	f	t
908866	Hepatitis B IDENTIFICACION POR PRUEBAS MOLECULARES ESPECIFICO	558604.80	f	t
908865	Virus de Inmunodeficiencia Humana 1 IDENTIFICACION POR PRUEBAS MOLECULARES ESPECIFICO	559873.60	f	t
908331	BETA GLUCORONIDASA ACTIVIDAD	562504.80	f	t
908868	Toxoplasma gondii IDENTIFICACION POR PRUEBAS MOLECULARES ESPECIFICO	562504.80	f	t
906490	ANTIGENO SOLUBLE DE HIGADO ANTICUERPOS SEMIAUTOMATIZADO O AUTOMATIZADO	565593.60	f	t
903067	METANEFRINAS LIBRES EN PLASMA SEMIAUTOMATIZADO O AUTOMATIZADO	566966.40	f	t
908335	ALFA GLUCOSIDASA ACTIVIDAD	569826.40	f	t
908885	Mycobacterium tuberculosis PRUEBAS DE SENSIBILIDAD POR PRUEBAS MOLECULARES ESPECIFICO	571209.60	f	t
902074	ANTIGENO DE FACTOR VON WILLEBRAND PRE Y POST ESTIMULO ESPECIFICO HASTA 6 MUESTRAS	575702.40	f	t
906623	FACTOR ALFA DE NECROSIS TUMORAL SEMIAUTOMATIZADO O AUTOMATIZADO	575827.20	f	t
906489	GANGLIOSIDOS ANTICUERPOS Ig M SEMIAUTOMATIZADO O AUTOMATIZADO	580236.80	f	t
906527	PRUEBA DE QUIMERISMO	586310.40	f	t
908874	Mycobacterium no tuberculoso IDENTIFICACION POR PRUEBAS MOLECULARES ESPECIFICO	600256.80	f	t
893824	PRUEBA DE HIDROGENO ESPIRADO	604947.20	f	t
902075	ACTIVIDAD DE FACTOR VON WILLEBRAND PRE Y POST ESTIMULO ESPECIFICO HASTA 6 MUESTRAS	605976.80	f	t
908439	CARIOTIPO CON FRAGILIDAD CROMOSOMICA	605976.80	f	t
908886	Adenovirus IDENTIFICACION POR PRUEBAS MOLECULARES ESPECIFICO	612040.00	f	t
906857	FACTOR DE CRECIMIENTO ENDOTELIAL	614328.00	f	t
908877	Clostridium difficile IDENTIFICACION POR PRUEBAS MOLECULARES ESPECIFICO	614328.00	f	t
906488	GANGLIOSIDOS ANTICUERPOS Ig G SEMIAUTOMATIZADO O AUTOMATIZADO	614328.00	f	t
908855	IDENTIFICACION DE OTRA BACTERIA ESPECIFICA POR PRUEBAS MOLECULARES	614328.00	f	t
906783	LINFOCITOS T DOBLEMENTE NEGATIVOS TCR ALFA-BETA	616730.40	f	t
908411	CARIOTIPO PARA ESTADOS LEUCEMICOS	616730.40	f	t
908329	ACIDOS GRASOS DE CADENA MUY LARGA CUANTITATIVO	617988.80	f	t
903408	ALFA 2 ANTIPLASMINA FUNCIONAL	647732.80	f	t
908428	HFE HEMOCROMATOSIS	656427.20	f	t
906838	PLAQUETAS FACTOR 4 SEMIAUTOMATIZADO O AUTOMATIZADO	668439.20	f	t
908418	ESTUDIOS GENETICOS DE CROMOSOMAS ESPECIFICOS	682624.80	f	t
906012	Brucella spp ANTICUERPOS SEMIAUTOMATIZADO	683883.20	f	t
906718	LINFOCITOS CD7 LINFOCITOS T Y NK SEMIAUTOMATIZADO O AUTOMATIZADO	686285.60	f	t
903301	GALACTOSA CUANTITATIVA	708479.20	f	t
908334	ALFA GALACTOSIDASA ACTIVIDAD	730901.60	f	t
908424	ESTUDIO MOLECULAR DE MUTACIONES ESPECIFICAS	732045.60	f	t
906052	Streptococcus pneumoniae SEROTIPOS ESPECIFICOS ANTICUERPOS Ig G SEMIAUTOMATIZADO O AUTOMATIZADO	751836.80	f	t
908887	Histoplasma IDENTIFICACION POR PRUEBAS MOLECULARES ESPECIFICO	752065.60	f	t
902067	UNION DE VON WILLEBRAND A COLAGENO: VWF:CB	763848.80	f	t
908356	ACIDOS ORGANICOS DE CADENA CORTA Y MEDIA CUALITATIVO	772085.60	f	t
902068	UNION DE VON WILLEBRAND A FACTOR VIII: VWF:FVIIIB	779064.00	f	t
906337	Histoplasma capsulatum ANTIGENO SEMIAUTOMATIZADO O AUTOMATIZADO	796338.40	f	t
908320	GALACTOSA 1 - FOSFATO URIDIL TRANSFERASA ACTIVIDAD	803888.80	f	t
903114	ACIDOS BILIARES FRACCIONADOS	808464.80	f	t
908808	Herpes simplex CARGA VIRAL	859601.60	f	t
904402	HIDROXIPROGESTERONA 17 ALFA PRE Y POST HORMONA ADRENOCORTICOTROPICA CADA MUESTRA	872071.20	f	t
904603	TESTOSTERONA TOTAL PRE Y POST HORMONA ADRENOCORTICOTROPICA CADA MUESTRA	874702.40	f	t
908869	Varicela zoster IDENTIFICACION POR PRUEBAS MOLECULARES ESPECIFICO	905933.60	f	t
908870	Epstein Barr IDENTIFICACION POR PRUEBAS MOLECULARES ESPECIFICO	905933.60	f	t
906513	TIPIFICACION DE ANTIGENO LEUCOCITARIO HUMANO LOCUS DR ALTA RESOLUCION	917945.60	f	t
998703	MAPEO CORPORAL AUTOMATIZADO	980408.00	f	t
902124	MICROSCOPIA ELECTRONICA PLAQUETARIA	987386.40	f	t
893911	MONITORIZACION CONTINUA DE GLUCOSA	1031544.80	f	t
908333	OLIGOSACARIDOS CUALITATIVOS	1066208.00	f	t
908810	JC POLIOMAVIRUS CARGA VIRAL	1072156.80	f	t
908308	ACIDO OROTICO	1081537.60	f	t
906776	LINFOPROLIFERACION A ANTI-CD3+ ANTI-CD28	1090117.60	f	t
908811	Epstein-Barr CARGA VIRAL	1094693.60	f	t
890100	ATENCION DOMICILIARIA POR ENFERMERIA	41000.00	f	f
890199	DOMICILIO PRE Y POST BOGOTA|	82000.00	f	f
\.


--
-- Data for Name: departamentos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.departamentos (id, codigo, nombre, pais_id, estado) FROM stdin;
1	11	Bogotá D.C.	1	t
2	05	Antioquia	1	t
3	76	Valle del Cauca	1	t
4	08	Atlántico	1	t
5	17	Caldas	1	t
6	63	Quindío	1	t
7	66	Risaralda	1	t
8	19	Cauca	1	t
9	52	Nariño	1	t
10	54	Norte de Santander	1	t
11	68	Santander	1	t
12	25	Cundinamarca	1	t
13	15	Boyacá	1	t
14	73	Tolima	1	t
15	41	Huila	1	t
\.


--
-- Data for Name: formas_pago; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.formas_pago (id, codigo, nombre, estado) FROM stdin;
1	EFE	Efectivo	t
2	TRAN	Transferencia Bancaria	t
3	TAR	Tarjeta Crédito/Débito	t
4	CHE	Cheque	t
5	CRED	Crédito / Empresa	t
\.


--
-- Data for Name: listas_precios; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.listas_precios (id, codigo, nombre, descripcion, estado, fecha_creacion) FROM stdin;
1	ALFA	tarifa afa	Lista importada desde tarifa afa	t	2026-07-14 06:43:29.586445
2	COLSAN	COLSANITAS	Lista importada desde COLSANITAS	t	2026-07-14 06:43:29.934151
3	COLMEN	COLMENA	Lista importada desde COLMENA	t	2026-07-14 06:43:30.160689
4	MAPFRE	MAPHRE	Lista importada desde MAPHRE	t	2026-07-14 06:43:30.218918
5	CREDIT	CREDITO BOLIVAR	Lista importada desde CREDITO BOLIVAR	t	2026-07-14 06:43:30.404645
6	PARTIC	TARIFA PARTICULAR	Lista importada desde TARIFA PARTICULAR	t	2026-07-14 06:43:30.653944
7	PVL	TARIFA PVL	Lista importada desde TARIFA PVL	t	2026-07-14 06:43:34.591426
8	SUPORT	TARIFA SUPORT AN SERVICE	Lista importada desde TARIFA SUPORT AN SERVICE	t	2026-07-14 06:43:37.602581
9	BOLIVA	TARIFA BOLIVAR POLIZA	Lista importada desde TARIFA BOLIVAR POLIZA	t	2026-07-14 06:43:37.783424
\.


--
-- Data for Name: listas_precios_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.listas_precios_items (id, lista_id, cups_codigo, valor) FROM stdin;
1	1	903841	7700.00
2	1	903426	35000.00
3	1	903856	7700.00
4	1	903895	7700.00
5	1	903833	8000.00
6	1	903867	7700.00
7	1	903866	7700.00
8	1	903838	18000.00
9	1	903861	12600.00
10	1	903809	12600.00
11	1	903815	10000.00
12	1	903817	10000.00
13	1	903818	8000.00
14	1	903868	10000.00
15	1	906249	40000.00
16	1	907106	10000.00
17	1	905726	90000.00
18	1	890105	35000.00
19	2	903801	4733.00
20	2	903867	6471.00
21	2	903866	6471.00
22	2	903815	7874.00
23	2	903816	7874.00
24	2	903818	6309.00
25	2	903895	4422.00
26	2	902210	15240.00
27	2	907106	5403.00
28	2	903426	27920.00
29	2	906249	33975.00
30	2	903868	7390.00
31	2	906610	29187.00
32	2	890105	34000.00
33	3	907106	5403.00
34	3	890105	34000.00
35	4	903801	4733.00
36	4	903867	6471.00
37	4	903866	6471.00
38	4	903815	7874.00
39	4	903816	7874.00
40	4	903818	6309.00
41	4	903895	4422.00
42	4	902210	15240.00
43	4	907106	5403.00
44	4	903841	4422.00
45	4	903868	7390.00
46	4	890105	34000.00
47	5	906225	51581.00
48	5	906223	40428.00
49	5	903815	9114.00
50	5	903816	9114.00
51	5	903818	7303.00
52	5	903895	5118.00
53	5	902210	17639.00
54	5	907106	6254.00
55	5	903841	5118.00
56	5	906249	39115.00
57	5	903867	7490.00
58	5	903866	7490.00
59	5	903868	8554.00
60	5	903838	13935.00
61	5	906610	35000.00
62	5	903065	82000.00
63	5	906915	8000.00
64	5	903026	24000.00
65	5	903830	6000.00
66	5	903833	6000.00
67	5	890105	32000.00
68	6	890105	32000.00
69	6	905201	35110.00
70	6	903021	37735.00
71	6	904501	46187.50
72	6	906482	60625.00
73	6	903820	24016.25
74	6	903862	5562.50
75	6	904801	59297.50
76	6	904004	91641.25
77	6	908441	322718.75
78	6	906219	42485.00
79	6	904805	83860.00
80	6	903034	27468.75
81	6	902004	27703.75
82	6	902104	75468.75
83	6	904006	89750.00
84	6	902210	19172.50
85	6	904904	25156.25
86	6	903841	5562.50
87	6	903818	7937.50
88	6	903895	5562.50
89	6	907107	34297.50
90	6	903815	9906.25
91	6	903816	9906.25
92	6	903866	8141.25
93	6	903867	8141.25
94	6	904921	28641.25
95	6	903801	5953.75
96	6	903856	6578.75
97	6	903426	35125.00
98	6	902205	2578.75
99	6	903706	113360.00
100	6	901236	60078.75
101	6	903833	6843.75
102	6	906610	35937.50
103	6	906913	27703.75
104	6	902045	13500.00
105	6	906915	7875.00
106	6	902049	16922.50
107	6	903864	10703.75
108	6	906249	42516.25
109	6	903809	9031.25
110	6	903016	29016.25
111	6	903843	15406.25
112	6	903603	22047.50
113	6	906441	45891.25
114	6	906317	43891.25
115	6	904704	44125.00
116	6	904922	29297.50
117	6	904109	47187.50
118	6	904105	32343.75
119	6	903842	22047.50
120	6	904925	33828.75
121	6	903838	17531.25
122	6	904503	44281.25
123	6	904107	32343.75
124	6	906129	48968.75
125	6	906127	44468.75
126	6	906910	28343.75
127	6	903703	55235.00
128	6	907002	5360.00
129	6	904702	90406.25
130	6	906605	46718.75
131	6	904602	41328.75
132	6	905701	67468.75
133	6	906469	371906.25
134	6	903103	58875.00
135	6	903105	41656.25
136	6	903109	88172.50
137	6	903111	33156.25
138	6	903112	121906.25
139	6	903802	6016.25
140	6	903113	56203.75
141	6	904103	48516.25
142	6	907104	14500.00
143	6	903803	5360.00
144	6	907103	14610.00
145	6	903406	52016.25
146	6	906602	68437.50
147	6	903002	69718.75
148	6	903611	84453.75
149	6	905401	95235.00
150	6	903805	11125.00
151	6	908309	600875.00
152	6	903602	34141.25
153	6	904001	368360.00
154	6	902005	89843.75
155	6	906408	57906.25
156	6	906409	58016.25
157	6	906411	52110.00
158	6	906412	65047.50
159	6	906415	79391.25
160	6	906417	45891.25
161	6	906422	135110.00
162	6	906423	135110.00
163	6	906425	127578.75
164	6	906426	203547.50
165	6	906429	53953.75
166	6	906432	53953.75
167	6	906238	79062.50
168	6	906444	88250.00
169	6	906450	68281.25
170	6	906453	60078.75
171	6	906456	49812.50
172	6	906454	54718.75
173	6	906430	54718.75
174	6	906458	58718.75
175	6	906463	63766.25
176	6	906001	19968.75
177	6	906603	48906.25
178	6	906611	62468.75
179	6	906304	28843.75
180	6	902006	57812.50
181	6	903411	57812.50
182	6	903412	57812.50
183	6	907001	10781.25
184	6	907101	10781.25
185	6	901111	36391.25
186	6	906604	60235.00
187	6	905736	60860.00
188	6	903604	38641.25
189	6	906621	89843.75
190	6	906014	48468.75
191	6	906015	48468.75
192	6	903812	23735.00
193	6	905206	36843.75
194	6	903006	28750.00
195	6	903008	83016.25
196	6	903007	83016.25
197	6	902121	9343.75
198	6	902101	10422.50
199	6	903417	60078.75
200	6	904804	72203.75
201	6	906019	68266.25
202	6	906020	68266.25
203	6	906307	71656.25
204	6	906205	30547.50
205	6	906206	31703.75
206	6	903821	16172.50
207	6	903813	5156.25
208	6	903420	25437.50
209	6	901107	5360.00
210	6	906906	28750.00
211	6	906908	28750.00
212	6	906904	55235.00
213	6	901206	48468.75
214	6	907013	20141.25
215	6	903422	66125.00
216	6	907004	25156.25
217	6	904807	55235.00
218	6	904812	38281.25
219	6	904806	110297.50
220	6	904813	38281.25
221	6	903876	5610.00
222	6	906901	102422.50
223	6	906112	209656.25
224	6	902207	9187.50
225	6	903827	13531.25
226	6	903844	55235.00
227	6	906207	53860.00
228	6	906208	53860.00
229	6	904809	60235.00
230	6	904808	73422.50
231	6	903828	10328.75
232	6	905603	55235.00
233	6	906810	53312.50
234	6	906811	66016.25
235	6	906812	46562.50
236	6	903606	106281.25
237	6	904508	22047.50
238	6	902106	64687.50
239	6	905710	137047.50
240	6	901101	10250.00
241	6	901230	96078.75
242	6	904506	67468.75
243	6	902017	88406.25
244	6	902014	82610.00
245	6	902020	99360.00
246	6	902021	79391.25
247	6	902023	118187.50
248	6	902019	104985.00
249	6	902071	864953.75
250	6	905210	102422.50
251	6	905213	46718.75
252	6	905214	50312.50
253	6	905309	101343.75
254	6	902024	22531.25
255	6	903832	30172.50
256	6	903830	7062.50
257	6	903875	9828.75
258	6	902107	61093.75
259	6	907005	5610.00
260	6	902206	6250.00
261	6	903425	23187.50
262	6	906039	36875.00
263	6	906624	62891.25
264	6	905404	91641.25
265	6	903840	5610.00
266	6	906625	30547.50
267	6	902214	11328.75
268	6	902115	39047.50
269	6	907105	24672.50
270	6	901007	18843.75
271	6	902211	14735.00
272	6	901221	36875.00
273	6	901223	55235.00
274	6	902213	8047.50
275	6	902112	28937.50
276	6	903428	28672.50
277	6	902050	105828.75
278	6	906218	47766.25
279	6	906220	50860.00
280	6	906221	46593.75
281	6	906225	64891.25
282	6	906223	45093.75
283	6	906228	38281.25
284	6	906229	42922.50
285	6	906230	38281.25
286	6	906231	48468.75
287	6	904811	70843.75
288	6	904509	49312.50
289	6	903846	23672.50
290	6	906118	71328.75
291	6	901305	12578.75
292	6	901213	56687.50
293	6	904104	49687.50
294	6	904911	66172.50
295	6	904913	66172.50
296	6	904914	66172.50
297	6	906467	60703.75
298	6	906232	60703.75
299	6	906233	402750.00
300	6	906837	104218.75
301	6	906827	35422.50
302	6	906833	75468.75
303	6	906836	34235.00
304	6	906829	35422.50
305	6	906832	35422.50
306	6	904705	93718.75
307	6	901102	23360.00
308	6	901326	16922.50
309	6	901309	55078.75
310	6	906712	227610.00
311	6	906714	98828.75
312	6	906720	110297.50
313	6	906744	179687.50
314	6	906711	176016.25
315	6	903847	21562.50
316	6	903431	66500.00
317	6	907203	30547.50
318	6	905313	21625.00
319	6	903850	21735.00
320	6	903860	15312.50
321	6	906122	63110.00
322	6	905731	66016.25
323	6	905504	68750.00
324	6	903026	24578.75
325	6	903857	6578.75
326	6	905741	138953.75
327	6	905742	138953.75
328	6	907106	6797.50
329	6	903035	92110.00
330	6	906258	79062.50
331	6	906903	17781.25
332	6	904706	84062.50
333	6	903037	269672.50
334	6	902220	9625.00
335	6	902028	60078.75
336	6	902029	99047.50
337	6	905749	127703.75
338	6	902031	89843.75
339	6	904510	44843.75
340	6	904108	40812.50
341	6	903861	11297.50
342	6	903874	5437.50
343	6	903845	9562.50
344	6	903884	38235.00
345	6	902218	4156.25
346	6	902219	4203.75
347	6	902224	8516.25
348	6	902041	5485.00
349	6	906326	40093.75
350	6	906241	49593.75
351	6	906243	52985.00
352	6	907008	10968.75
353	6	906246	71875.00
354	6	901304	16766.25
355	6	901217	57500.00
356	6	903434	85985.00
357	6	903872	10266.25
358	6	904101	61093.75
359	6	904708	209656.25
360	6	901321	29468.75
361	6	902226	20766.25
362	6	907006	8860.00
363	6	905760	79062.50
364	6	905608	61093.75
365	6	907007	6578.75
366	6	904601	44922.50
367	6	902043	5641.25
368	6	902047	16593.75
369	6	904920	43125.00
370	6	903046	30547.50
371	6	904924	31406.25
372	6	904903	40391.25
373	6	904906	294203.75
374	6	907011	7406.25
375	6	901235	43672.50
376	6	903038	215625.00
377	6	905410	66656.25
378	6	906247	52110.00
379	6	906248	57500.00
380	6	903709	54500.00
381	6	903707	371906.25
382	6	903608	60703.75
383	6	911009	18843.75
384	6	911003	91485.00
385	6	911018	8218.75
386	6	906477	132968.75
387	6	906478	132968.75
388	6	906471	81031.25
389	6	906472	79062.50
390	6	906468	348593.75
391	6	906336	78531.25
392	6	906627	188672.50
393	6	906131	128172.50
394	6	906825	221500.00
395	6	906484	123985.00
396	6	906474	95047.50
397	6	906475	95047.50
398	6	901232	56391.25
399	6	906250	269500.00
400	6	906509	682812.50
401	6	906438	64437.50
402	6	903013	141953.75
403	6	906226	98828.75
404	6	908832	273125.00
405	6	903048	90610.00
406	6	903049	125781.25
407	6	903817	9906.25
408	6	901502	230000.00
409	6	906912	50312.50
410	6	906113	120391.25
411	6	905737	95235.00
412	6	908436	155735.00
413	6	903003	76516.25
414	6	906492	181235.00
415	6	903705	125781.25
416	6	906413	44297.50
417	6	903708	98828.75
418	6	904302	76516.25
419	6	905727	127578.75
420	6	904710	128906.25
421	6	904927	122187.50
422	6	903437	100625.00
423	6	903005	88610.00
424	6	906134	174297.50
425	6	860209	33172.50
426	6	903040	42516.25
427	6	906406	91656.25
428	6	904511	321641.25
429	6	906329	52110.00
430	6	906606	56328.75
431	6	903044	27812.50
432	6	905503	501953.75
433	6	903054	144843.75
434	6	906620	58593.75
435	6	902079	27703.75
436	6	906846	193125.00
437	6	906245	71875.00
438	6	906481	60625.00
439	6	906517	200976.25
440	6	906256	80468.75
441	6	903059	118163.75
442	6	908427	337812.50
443	6	908426	346016.25
444	6	906834	567305.00
445	6	906470	1103125.00
446	6	906851	209218.75
447	6	904720	711687.50
448	6	903022	130860.00
449	6	903052	88516.25
450	6	903011	203203.75
451	6	902039	151562.50
452	6	906813	207206.25
453	6	906023	42968.75
454	6	906024	70312.50
455	6	903881	21875.00
456	6	908350	240625.00
457	6	906822	215625.00
458	6	906447	184375.00
459	6	297412	464706.25
460	6	903068	402343.75
461	6	906854	333437.50
462	6	902018	56250.00
463	6	908806	384237.50
464	6	906133	144218.75
465	6	903065	101562.50
466	6	906407	76445.00
467	6	906332	43750.00
468	6	906806	140820.00
469	6	903407	136250.00
470	6	903036	92538.75
471	6	906466	112235.00
472	6	906830	563281.25
473	6	903423	73437.50
474	6	904701	203182.50
475	6	90450617	64375.00
476	6	903039	556250.00
477	6	905305	100578.75
478	6	905717	38222.50
479	6	903701	155000.00
480	6	905726	94551.25
481	6	905301	154902.50
482	6	905716	162110.00
483	6	906917	111328.75
484	6	904504	42245.00
485	6	908872	402500.00
486	6	898002	91797.50
487	6	906222	45312.50
488	6	906318	44257.50
489	6	906497	853125.00
490	6	906041	138125.00
491	6	906626	161562.50
492	6	903854	13406.25
493	6	902113	50312.50
494	6	902063	488281.25
495	6	902072	185000.00
496	6	906809	78125.00
497	6	902022	192500.00
498	6	906455	38593.75
499	6	903702	171875.00
500	7	905201	35110.00
501	7	903021	37735.00
502	7	904501	46187.50
503	7	906482	60625.00
504	7	903820	24016.25
505	7	903862	5562.50
506	7	904801	59297.50
507	7	904004	91641.25
508	7	908441	322718.75
509	7	906219	42485.00
510	7	904805	83860.00
511	7	903034	27468.75
512	7	902004	27703.75
513	7	902104	75468.75
514	7	904006	89750.00
515	7	902210	19172.50
516	7	904904	25156.25
517	7	903841	5562.50
518	7	903818	7937.50
519	7	903895	5562.50
520	7	907107	34297.50
521	7	903815	9906.25
522	7	903816	9906.25
523	7	903866	8141.25
524	7	903867	8141.25
525	7	904921	28641.25
526	7	903801	5953.75
527	7	903856	6578.75
528	7	903426	35125.00
529	7	902205	2578.75
530	7	903706	113360.00
531	7	901236	60078.75
532	7	903833	6843.75
533	7	906610	35937.50
534	7	906913	27703.75
535	7	902045	13500.00
536	7	906915	7875.00
537	7	902049	16922.50
538	7	903864	10703.75
539	7	906249	42516.25
540	7	903809	9031.25
541	7	903016	29016.25
542	7	903843	15406.25
543	7	903603	22047.50
544	7	906441	45891.25
545	7	906317	43891.25
546	7	904704	44125.00
547	7	904922	29297.50
548	7	904109	47187.50
549	7	904105	32343.75
550	7	903842	22047.50
551	7	904925	33828.75
552	7	903838	17531.25
553	7	904503	44281.25
554	7	904107	32343.75
555	7	906129	48968.75
556	7	906127	44468.75
557	7	906910	28343.75
558	7	903703	55235.00
559	7	907002	5360.00
560	7	904702	90406.25
561	7	906605	46718.75
562	7	904602	41328.75
563	7	905701	67468.75
564	7	906469	371906.25
565	7	903103	58875.00
566	7	903105	41656.25
567	7	903109	88172.50
568	7	903111	33156.25
569	7	903112	121906.25
570	7	903802	6016.25
571	7	903113	56203.75
572	7	904103	48516.25
573	7	907104	14500.00
574	7	903803	5360.00
575	7	907103	14610.00
576	7	903406	52016.25
577	7	906602	68437.50
578	7	903002	69718.75
579	7	903611	84453.75
580	7	905401	95235.00
581	7	903805	11125.00
582	7	908309	600875.00
583	7	903602	34141.25
584	7	904001	368360.00
585	7	902005	89843.75
586	7	906408	57906.25
587	7	906409	58016.25
588	7	906411	52110.00
589	7	906412	65047.50
590	7	906415	79391.25
591	7	906417	45891.25
592	7	906422	135110.00
593	7	906423	135110.00
594	7	906425	127578.75
595	7	906426	203547.50
596	7	906429	53953.75
597	7	906432	53953.75
598	7	906238	79062.50
599	7	906444	88250.00
600	7	906450	68281.25
601	7	906453	60078.75
602	7	906456	49812.50
603	7	906454	54718.75
604	7	906430	54718.75
605	7	906458	58718.75
606	7	906463	63766.25
607	7	906001	19968.75
608	7	906603	48906.25
609	7	906611	62468.75
610	7	906304	28843.75
611	7	902006	57812.50
612	7	903411	57812.50
613	7	903412	57812.50
614	7	907001	10781.25
615	7	907101	10781.25
616	7	901111	36391.25
617	7	906604	60235.00
618	7	905736	60860.00
619	7	903604	38641.25
620	7	906621	89843.75
621	7	906014	48468.75
622	7	906015	48468.75
623	7	903812	23735.00
624	7	905206	36843.75
625	7	903006	28750.00
626	7	903008	83016.25
627	7	903007	83016.25
628	7	902121	9343.75
629	7	902101	10422.50
630	7	903417	60078.75
631	7	904804	72203.75
632	7	906019	68266.25
633	7	906020	68266.25
634	7	906307	71656.25
635	7	906205	30547.50
636	7	906206	31703.75
637	7	903821	16172.50
638	7	903813	5156.25
639	7	903420	25437.50
640	7	901107	5360.00
641	7	906906	28750.00
642	7	906908	28750.00
643	7	906904	55235.00
644	7	901206	48468.75
645	7	907013	20141.25
646	7	903422	66125.00
647	7	907004	25156.25
648	7	904807	55235.00
649	7	904812	38281.25
650	7	904806	110297.50
651	7	904813	38281.25
652	7	903876	5610.00
653	7	906901	102422.50
654	7	906112	209656.25
655	7	902207	9187.50
656	7	903827	13531.25
657	7	903844	55235.00
658	7	906207	53860.00
659	7	906208	53860.00
660	7	904809	60235.00
661	7	904808	73422.50
662	7	903828	10328.75
663	7	905603	55235.00
664	7	906810	53312.50
665	7	906811	66016.25
666	7	906812	46562.50
667	7	903606	106281.25
668	7	904508	22047.50
669	7	902106	64687.50
670	7	905710	137047.50
671	7	901101	10250.00
672	7	901230	96078.75
673	7	904506	67468.75
674	7	902017	88406.25
675	7	902014	82610.00
676	7	902020	99360.00
677	7	902021	79391.25
678	7	902023	118187.50
679	7	902019	104985.00
680	7	902071	864953.75
681	7	905210	102422.50
682	7	905213	46718.75
683	7	905214	50312.50
684	7	905309	101343.75
685	7	902024	22531.25
686	7	903832	30172.50
687	7	903830	7062.50
688	7	903875	9828.75
689	7	902107	61093.75
690	7	907005	5610.00
691	7	902206	6250.00
692	7	903425	23187.50
693	7	906039	36875.00
694	7	906624	62891.25
695	7	905404	91641.25
696	7	903840	5610.00
697	7	906625	30547.50
698	7	902214	11328.75
699	7	902115	39047.50
700	7	907105	24672.50
701	7	901007	18843.75
702	7	902211	14735.00
703	7	901221	36875.00
704	7	901223	55235.00
705	7	902213	8047.50
706	7	902112	28937.50
707	7	903428	28672.50
708	7	902050	105828.75
709	7	906218	47766.25
710	7	906220	50860.00
711	7	906221	46593.75
712	7	906225	64891.25
713	7	906223	45093.75
714	7	906228	38281.25
715	7	906229	42922.50
716	7	906230	38281.25
717	7	906231	48468.75
718	7	904811	70843.75
719	7	904509	49312.50
720	7	903846	23672.50
721	7	906118	71328.75
722	7	901305	12578.75
723	7	901213	56687.50
724	7	904104	49687.50
725	7	904911	66172.50
726	7	904913	66172.50
727	7	904914	66172.50
728	7	906467	60703.75
729	7	906232	60703.75
730	7	906233	402750.00
731	7	906837	104218.75
732	7	906827	35422.50
733	7	906833	75468.75
734	7	906836	34235.00
735	7	906829	35422.50
736	7	906832	35422.50
737	7	904705	93718.75
738	7	901102	23360.00
739	7	901326	16922.50
740	7	901309	55078.75
741	7	906712	227610.00
742	7	906714	98828.75
743	7	906720	110297.50
744	7	906744	179687.50
745	7	906711	176016.25
746	7	903847	21562.50
747	7	903431	66500.00
748	7	907203	30547.50
749	7	905313	21625.00
750	7	903850	21735.00
751	7	903860	15312.50
752	7	906122	63110.00
753	7	905731	66016.25
754	7	905504	68750.00
755	7	903026	24578.75
756	7	903857	6578.75
757	7	905741	138953.75
758	7	905742	138953.75
759	7	907106	6797.50
760	7	903035	92110.00
761	7	906258	79062.50
762	7	906903	17781.25
763	7	904706	84062.50
764	7	903037	269672.50
765	7	902220	9625.00
766	7	902028	60078.75
767	7	902029	99047.50
768	7	905749	127703.75
769	7	902031	89843.75
770	7	904510	44843.75
771	7	904108	40812.50
772	7	903861	11297.50
773	7	903874	5437.50
774	7	903845	9562.50
775	7	903884	38235.00
776	7	902218	4156.25
777	7	902219	4203.75
778	7	902224	8516.25
779	7	902041	5485.00
780	7	906326	40093.75
781	7	906241	49593.75
782	7	906243	52985.00
783	7	907008	10968.75
784	7	906246	71875.00
785	7	901304	16766.25
786	7	901217	57500.00
787	7	903434	85985.00
788	7	903872	10266.25
789	7	904101	61093.75
790	7	904708	209656.25
791	7	901321	29468.75
792	7	902226	20766.25
793	7	907006	8860.00
794	7	905760	79062.50
795	7	905608	61093.75
796	7	907007	6578.75
797	7	904601	44922.50
798	7	902043	5641.25
799	7	902047	16593.75
800	7	904920	43125.00
801	7	903046	30547.50
802	7	904924	31406.25
803	7	904903	40391.25
804	7	904906	294203.75
805	7	907011	7406.25
806	7	901235	43672.50
807	7	903038	215625.00
808	7	905410	66656.25
809	7	906247	52110.00
810	7	906248	57500.00
811	7	903709	54500.00
812	7	903707	371906.25
813	7	903608	60703.75
814	7	911009	18843.75
815	7	911003	91485.00
816	7	911018	8218.75
817	7	906477	132968.75
818	7	906478	132968.75
819	7	906471	81031.25
820	7	906472	79062.50
821	7	906468	348593.75
822	7	906336	78531.25
823	7	906627	188672.50
824	7	906131	128172.50
825	7	906825	221500.00
826	7	906484	123985.00
827	7	906474	95047.50
828	7	906475	95047.50
829	7	901232	56391.25
830	7	906250	269500.00
831	7	906509	682812.50
832	7	906438	64437.50
833	7	903013	141953.75
834	7	906226	98828.75
835	7	908832	273125.00
836	7	903048	90610.00
837	7	903049	125781.25
838	7	903817	9906.25
839	7	901502	230000.00
840	7	906912	50312.50
841	7	906113	120391.25
842	7	905737	95235.00
843	7	908436	155735.00
844	7	903003	76516.25
845	7	906492	181235.00
846	7	903705	125781.25
847	7	906413	44297.50
848	7	903708	98828.75
849	7	904302	76516.25
850	7	905727	127578.75
851	7	904710	128906.25
852	7	904927	122187.50
853	7	903437	100625.00
854	7	903005	88610.00
855	7	906134	174297.50
856	7	860209	33172.50
857	7	903040	42516.25
858	7	906406	91656.25
859	7	904511	321641.25
860	7	906329	52110.00
861	7	906606	56328.75
862	7	903044	27812.50
863	7	905503	501953.75
864	7	903054	144843.75
865	7	906620	58593.75
866	7	902079	27703.75
867	7	906846	193125.00
868	7	906245	71875.00
869	7	906481	60625.00
870	7	906517	200976.25
871	7	906256	80468.75
872	7	903059	118163.75
873	7	908427	337812.50
874	7	908426	346016.25
875	7	906834	567305.00
876	7	906470	1103125.00
877	7	906851	209218.75
878	7	904720	711687.50
879	7	903022	130860.00
880	7	903052	88516.25
881	7	903011	203203.75
882	7	902039	151562.50
883	7	906813	207206.25
884	7	906023	42968.75
885	7	906024	70312.50
886	7	903881	21875.00
887	7	908350	240625.00
888	7	906822	215625.00
889	7	906447	184375.00
890	7	297412	464706.25
891	7	903068	402343.75
892	7	906854	333437.50
893	7	902018	56250.00
894	7	908806	384237.50
895	7	906133	144218.75
896	7	903065	101562.50
897	7	906407	76445.00
898	7	906332	43750.00
899	7	906806	140820.00
900	7	903407	136250.00
901	7	903036	92538.75
902	7	906466	112235.00
903	7	906830	563281.25
904	7	903423	73437.50
905	7	904701	203182.50
906	7	90450617	64375.00
907	7	903039	556250.00
908	7	905305	100578.75
909	7	905717	38222.50
910	7	903701	155000.00
911	7	905726	94551.25
912	7	905301	154902.50
913	7	905716	162110.00
914	7	906917	111328.75
915	7	904504	42245.00
916	7	908872	402500.00
917	7	898002	91797.50
918	7	906222	45312.50
919	7	906318	44257.50
920	7	906497	853125.00
921	7	906041	138125.00
922	7	906626	161562.50
923	7	903854	13406.25
924	7	902113	50312.50
925	7	902063	488281.25
926	7	902072	185000.00
927	7	906809	78125.00
928	7	902022	192500.00
929	7	906455	38593.75
930	7	903702	171875.00
931	7	890105	32000.00
932	8	903801	4732.56
933	8	903803	4260.60
934	8	903809	7178.76
935	8	903856	5279.04
936	8	898001	52475.04
937	8	903815	7874.28
938	8	903816	7874.28
939	8	903818	6309.36
940	8	903895	4421.52
941	8	902210	15239.88
942	8	901235	47755.44
943	8	903830	5613.84
944	8	903833	5439.96
945	8	903838	13935.24
946	8	903841	4421.52
947	8	903861	8980.20
948	8	903426	27920.16
949	8	906223	40427.64
950	8	906225	51580.80
951	8	906249	33795.36
952	8	903065	84456.00
953	8	907106	5403.24
954	8	905798	219072.60
955	8	905727	132722.28
956	8	903863	8980.20
957	8	906610	29187.00
958	8	903867	6471.36
959	8	903866	6471.36
960	8	903868	7390.44
961	8	903869	5229.36
962	8	902204	2049.84
963	8	890105	34000.00
964	9	902047	2340.00
965	9	902218	2808.00
966	9	901107	3588.00
967	9	903803	3588.00
968	9	902224	3588.00
969	9	907002	3588.00
970	9	903876	3744.00
971	9	903895	3744.00
972	9	907005	3744.00
973	9	901305	3744.00
974	9	903841	3744.00
975	9	902206	4056.00
976	9	903603	4056.00
977	9	907109	4212.00
978	9	901102	4212.00
979	9	903835	4368.00
980	9	903856	4368.00
981	9	903815	4524.00
982	9	903818	4524.00
983	9	903833	4524.00
984	9	903866	5304.00
985	9	903867	5304.00
986	9	903868	5304.00
987	9	911015	5460.00
988	9	903828	5616.00
989	9	907106	5616.00
990	9	902042	5772.00
991	9	903801	5772.00
992	9	901101	5928.00
993	9	902205	5972.40
994	9	903809	6084.00
995	9	902223	6240.00
996	9	903863	6396.00
997	9	901304	6552.00
998	9	902041	7176.00
999	9	903854	7332.00
1000	9	906915	7332.00
1001	9	903821	7332.00
1002	9	903873	7500.00
1003	9	902045	7644.00
1004	9	902220	8250.00
1005	9	903877	8250.00
1006	9	902219	8424.00
1007	9	902210	8580.00
1008	9	903857	8580.00
1009	9	907004	8580.00
1010	9	903859	8736.00
1011	9	903836	8892.00
1012	9	903875	9000.00
1013	9	903811	9048.00
1014	9	907001	9204.00
1015	9	903824	9300.00
1016	9	902049	9516.00
1017	9	903838	9516.00
1018	9	902213	9828.00
1019	9	903874	9900.00
1020	9	902211	10140.00
1021	9	907009	11100.00
1022	9	903862	11250.00
1023	9	903840	11400.00
1024	9	902214	11544.00
1025	9	903817	11544.00
1026	9	903813	11550.00
1027	9	903802	11850.00
1028	9	903878	11856.00
1029	9	906914	12150.00
1030	9	904508	12480.00
1031	9	903846	12792.00
1032	9	903805	12844.50
1033	9	907006	13200.00
1034	9	905716	14040.00
1035	9	903806	14508.00
1036	9	903861	14550.00
1037	9	903864	15000.00
1038	9	907203	15163.20
1039	9	904921	15444.00
1040	9	901321	15450.00
1041	9	903865	15600.00
1042	9	906001	15600.00
1043	9	904922	15756.00
1044	9	903872	15926.40
1045	9	901111	16333.20
1046	9	902024	16350.00
1047	9	905312	16350.00
1048	9	904924	16848.00
1049	9	904925	17550.00
1050	9	911009	17628.00
1051	9	903016	17940.00
1052	9	903843	18119.12
1053	9	907013	18408.00
1054	9	906625	18600.00
1055	9	907007	18720.00
1056	9	898002	18720.00
1057	9	903823	19407.46
1058	9	906903	19500.00
1059	9	904923	19656.00
1060	9	898016	19812.00
1061	9	892901	20217.60
1062	9	903604	20280.00
1063	9	906910	20280.00
1064	9	902101	20748.00
1065	9	906440	20904.00
1066	9	904904	21000.00
1067	9	904108	21150.00
1068	9	906829	21664.17
1069	9	906827	21664.17
1070	9	907108	21687.12
1071	9	903887	21840.00
1072	9	903046	21996.00
1073	9	903847	22500.00
1074	9	906317	22650.00
1075	9	904503	22950.00
1076	9	904510	23250.00
1077	9	907014	23400.00
1078	9	906832	23463.00
1079	9	906905	23463.00
1080	9	906907	23463.00
1081	9	903845	23550.00
1082	9	903820	23712.00
1083	9	901326	24011.52
1084	9	903842	24300.00
1085	9	903044	24450.00
1086	9	906901	24492.00
1087	9	903105	24900.00
1088	9	905726	24960.00
1089	9	903426	25050.00
1090	9	903812	25050.00
1091	9	911004	25272.00
1092	9	906221	25350.00
1093	9	906129	25350.00
1094	9	907201	25428.00
1095	9	906223	25500.00
1096	9	904105	25650.00
1097	9	907003	25738.20
1098	9	906603	26364.00
1099	9	903879	26535.60
1100	9	906127	26550.00
1101	9	906131	26676.00
1102	9	904704	26676.00
1103	9	906241	26700.00
1104	9	904107	26700.00
1105	9	906039	26832.00
1106	9	904809	26850.00
1107	9	906219	27750.00
1108	9	904109	27924.00
1109	9	906610	27924.00
1110	9	906913	28950.00
1111	9	904104	29250.00
1112	9	902104	29328.00
1113	9	903886	29400.00
1114	9	903880	29640.00
1115	9	906456	29700.00
1116	9	904602	29700.00
1117	9	906408	30000.00
1118	9	906409	30000.00
1119	9	904902	30108.00
1120	9	904801	30264.00
1121	9	903703	30300.00
1122	9	906462	30300.00
1123	9	903022	30576.00
1124	9	902018	31044.00
1125	9	906243	31050.00
1126	9	903855	31200.00
1127	9	905204	31200.00
1128	9	905306	31200.00
1129	9	904601	31650.00
1130	9	906425	31824.00
1131	9	906453	31950.00
1132	9	903006	32292.00
1133	9	906430	32700.00
1134	9	906454	32700.00
1135	9	911017	32916.00
1136	9	904920	33000.00
1137	9	903026	33368.65
1138	9	904509	33450.00
1139	9	903814	33696.00
1140	9	906225	33900.00
1141	9	906463	33900.00
1142	9	906228	34164.00
1143	9	902014	34320.00
1144	9	906256	34632.00
1145	9	906836	34800.00
1146	9	903830	35568.00
1147	9	903860	35568.00
1148	9	906249	35850.00
1149	9	906206	35850.00
1150	9	906605	36350.59
1151	9	906606	36350.59
1152	9	903027	36606.96
1153	9	903431	36660.00
1154	9	906019	37050.00
1155	9	906602	37540.80
1156	9	905302	37851.84
1157	9	903602	37908.00
1158	9	902048	38064.00
1159	9	890125	39000.00
1160	9	903042	39165.36
1161	9	906229	39468.00
1162	9	903706	40100.40
1163	9	901236	40560.00
1164	9	906917	40560.00
1165	9	904812	40811.40
1166	9	901109	41184.00
1167	9	906912	41496.00
1168	9	904501	41496.00
1169	9	906611	41550.00
1170	9	903826	42120.00
1171	9	904813	42120.00
1172	9	901230	42588.00
1173	9	906230	42750.00
1174	9	906231	42750.00
1175	9	904912	43220.27
1176	9	907105	43524.00
1177	9	903033	44304.00
1178	9	904808	44928.00
1179	9	906304	45240.00
1180	9	903111	46488.00
1181	9	902121	46644.00
1182	9	906422	47112.00
1183	9	906834	47424.00
1184	9	901217	47736.00
1185	9	903021	47892.00
1186	9	903827	47892.00
1187	9	903889	48360.00
1188	9	903406	48984.00
1189	9	901302	49296.00
1190	9	903402	49296.00
1191	9	901206	49608.00
1192	9	906417	49920.00
1193	9	903035	50076.00
1194	9	905206	50700.00
1195	9	904702	50856.00
1196	9	903837	51012.00
1197	9	906215	51636.00
1198	9	905214	52104.00
1199	9	906023	52260.00
1200	9	904706	52306.80
1201	9	907103	53040.00
1202	9	904302	53040.00
1203	9	906205	53201.29
1204	9	901210	53508.00
1205	9	903412	53976.00
1206	9	906207	54150.00
1207	9	906208	54150.00
1208	9	905201	54750.00
1209	9	901232	55350.00
1210	9	906432	55380.00
1211	9	902113	55536.00
1212	9	904405	56316.00
1213	9	904807	56628.00
1214	9	905213	56940.00
1215	9	905705	57408.00
1216	9	903113	57876.00
1217	9	903832	57876.00
1218	9	906212	58500.00
1219	9	903420	59124.00
1220	9	903411	59280.00
1221	9	906247	59400.00
1222	9	906248	59400.00
1223	9	906436	59748.00
1224	9	902011	59850.00
1225	9	904806	60000.00
1226	9	906455	60000.00
1227	9	906624	60060.00
1228	9	906428	60216.00
1229	9	906481	60372.00
1230	9	906482	60372.00
1231	9	903425	60996.00
1232	9	903428	60996.00
1233	9	903030	61620.00
1234	9	903103	61776.00
1235	9	902016	62712.00
1236	9	903419	62712.00
1237	9	906466	62912.12
1238	9	906477	63300.00
1239	9	907015	63492.00
1240	9	906478	63804.00
1241	9	906222	63847.80
1242	9	906604	63874.20
1243	9	904103	63917.88
1244	9	906218	64050.00
1245	9	906220	64050.00
1246	9	904926	64159.68
1247	9	906411	64200.00
1248	9	906423	64272.00
1249	9	907107	64272.00
1250	9	903417	64701.00
1251	9	906318	64950.00
1252	9	904101	65100.00
1253	9	906833	66144.00
1254	9	903034	67548.00
1255	9	904505	67704.00
1256	9	906034	68796.00
1257	9	903401	69108.00
1258	9	906336	69108.00
1259	9	906268	69264.00
1260	9	906413	69450.00
1261	9	906020	70650.00
1262	9	903040	70668.00
1263	9	906036	71136.00
1264	9	903608	72072.00
1265	9	906823	72384.00
1266	9	905736	72384.00
1267	9	903421	72696.00
1268	9	906013	72696.00
1269	9	903031	72696.00
1270	9	903890	73192.08
1271	9	906307	73476.00
1272	9	906904	73632.00
1273	9	904005	74100.00
1274	9	904004	74568.00
1275	9	902007	74724.00
1276	9	903423	75816.00
1277	9	903850	75943.92
1278	9	903070	76128.00
1279	9	898003	76350.00
1280	9	908856	76350.00
1281	9	906301	77064.00
1282	9	906329	77064.00
1283	9	890405	77844.00
1284	9	902217	78780.00
1285	9	906232	79404.00
1286	9	906245	80808.00
1287	9	903432	81120.00
1288	9	906041	82368.00
1289	9	906620	83187.00
1290	9	906126	84150.00
1291	9	906621	84396.00
1292	9	905734	84552.00
1293	9	906246	85488.00
1294	9	905727	85488.00
1295	9	906714	85956.00
1296	9	904705	86112.00
1297	9	906812	86976.63
1298	9	906332	87516.00
1299	9	906024	88296.00
1300	9	906125	88296.00
1301	9	905309	88920.00
1302	9	903701	89544.00
1303	9	903708	89544.00
1304	9	906319	89544.00
1305	9	906407	89700.00
1306	9	905760	90012.00
1307	9	906484	90324.00
1308	9	903853	90480.00
1309	9	904006	91104.00
1310	9	906471	91104.00
1311	9	904711	91800.00
1312	9	903054	91884.00
1313	9	906340	92572.20
1314	9	905303	92820.00
1315	9	905739	92976.00
1316	9	902107	93132.00
1317	9	906853	93132.00
1318	9	906498	94692.00
1319	9	903048	95004.00
1320	9	906626	95004.00
1321	9	903892	95150.64
1322	9	906843	95250.00
1323	9	906431	95472.00
1324	9	906450	97219.20
1325	9	903102	97593.60
1326	9	903601	97593.60
1327	9	904507	97593.60
1328	9	904810	97593.60
1329	9	903065	95985.00
1330	9	904927	97718.40
1331	9	906238	97718.40
1332	9	904901	96096.00
1333	9	905608	96564.00
1334	9	903822	98342.40
1335	9	902010	97032.00
1336	9	903036	98716.80
1337	9	911007	98966.40
1338	9	903008	98966.40
1339	9	903834	97656.00
1340	9	904201	97812.00
1341	9	860205	98124.00
1342	9	904301	98563.92
1343	9	906837	99060.00
1344	9	904202	100838.40
1345	9	902112	101587.20
1346	9	903611	101587.20
1347	9	904802	102710.40
1348	9	905308	102710.40
1349	9	902033	101100.00
1350	9	903610	101244.00
1351	9	906234	101244.00
1352	9	906235	101244.00
1353	9	906258	102960.00
1354	9	906473	101244.00
1355	9	905502	103084.80
1356	9	906810	103306.94
1357	9	908892	103584.00
1358	9	906806	104083.20
1359	9	903066	102668.40
1360	9	901221	102804.00
1361	9	906029	102804.00
1362	9	906030	102804.00
1363	9	906201	103116.00
1364	9	904111	105081.60
1365	9	903053	104208.00
1366	9	906266	104364.00
1367	9	903001	106204.80
1368	9	906474	106204.80
1369	9	902079	106329.60
1370	9	905731	106454.40
1371	9	906203	106704.00
1372	9	903101	104988.00
1373	9	906811	106828.80
1374	9	902021	106953.60
1375	9	902119	105456.00
1376	9	901218	107520.00
1377	9	906813	105768.00
1378	9	903005	107827.20
1379	9	904207	107952.00
1380	9	906842	108201.60
1381	9	904703	108201.60
1382	9	906426	108326.40
1383	9	906267	108451.20
1384	9	906314	108720.00
1385	9	904002	109200.00
1386	9	871121	109574.40
1387	9	906018	108108.00
1388	9	908314	108108.00
1389	9	906429	108420.00
1390	9	902054	110448.00
1391	9	906419	110448.00
1392	9	908350	110448.00
1393	9	904205	108618.05
1394	9	906485	108925.20
1395	9	903013	110822.40
1396	9	903011	109044.00
1397	9	903037	109044.00
1398	9	903025	110947.20
1399	9	906321	109512.00
1400	9	905301	109668.00
1401	9	903023	111820.80
1402	9	903109	111820.80
1403	9	903437	110100.00
1404	9	906480	110448.00
1405	9	906848	110448.00
1406	9	903003	110448.00
1407	9	904506	110604.00
1408	9	904712	112694.40
1409	9	904804	113068.80
1410	9	904811	113068.80
1411	9	906008	111228.00
1412	9	903007	113318.40
1413	9	903894	111702.24
1414	9	906415	111769.20
1415	9	906486	113706.53
1416	9	903106	113568.00
1417	9	901213	114192.00
1418	9	906216	116188.80
1419	9	903705	116400.00
1420	9	904710	114504.00
1421	9	902031	116563.20
1422	9	906472	115128.00
1423	9	903439	115350.00
1424	9	898101	118185.60
1425	9	902037	116220.00
1426	9	902029	118560.00
1427	9	906138	118560.00
1428	9	906009	116844.00
1429	9	898201	119880.00
1430	9	904701	120307.20
1431	9	902035	120360.00
1432	9	902022	120556.80
1433	9	906851	121680.00
1434	9	902019	119850.00
1435	9	903104	122054.40
1436	9	904511	123202.08
1437	9	901212	123302.40
1438	9	905710	124425.60
1439	9	905738	124675.20
1440	9	903017	125673.60
1441	9	906475	125673.60
1442	9	898018	125673.60
1443	9	903433	126048.00
1444	9	906492	126547.20
1445	9	901009	127171.20
1446	9	903051	127171.20
1447	9	902106	127420.80
1448	9	903709	128294.40
1449	9	954626	129168.00
1450	9	905722	129792.00
1451	9	906406	130665.60
1452	9	906214	130915.20
1453	9	903407	131040.00
1454	9	905603	131040.00
1455	9	905701	131040.00
1456	9	906007	131040.00
1457	9	906118	131040.00
1458	9	911011	132412.80
1459	9	906627	132537.60
1460	9	908420	132537.60
1461	9	904605	133536.00
1462	9	906226	133536.00
1463	9	906139	134908.80
1464	9	898004	135840.00
1465	9	904401	137529.60
1466	9	871040	137760.00
1467	9	906410	138278.40
1468	9	905759	138652.80
1469	9	904102	139276.80
1470	9	906213	140025.60
1471	9	904707	140649.60
1472	9	902002	140774.40
1473	9	903440	141772.80
1474	9	905106	142022.40
1475	9	905762	142272.00
1476	9	905401	142521.60
1477	9	903058	142646.40
1478	9	906227	144892.80
1479	9	903435	145142.40
1480	9	904208	146390.40
1481	9	903702	146750.40
1482	9	906105	146889.60
1483	9	908338	148262.40
1484	9	902012	148512.00
1485	9	903004	149011.20
1486	9	906032	151257.60
1487	9	903059	151507.20
1488	9	906259	152380.80
1489	9	906045	152505.60
1490	9	906022	154377.60
1491	9	902020	154560.00
1492	9	906447	155001.60
1493	9	902109	155625.60
1494	9	904805	156998.40
1495	9	906116	157497.60
1496	9	905410	159619.20
1497	9	904713	161241.60
1498	9	905758	161241.60
1499	9	906483	161491.20
1500	9	906017	162240.00
1501	9	904803	163113.60
1502	9	906005	163113.60
1503	9	906110	163113.60
1504	9	906405	163113.60
1505	9	906846	163113.60
1506	9	904714	164860.80
1507	9	906269	165110.40
1508	9	906046	165734.40
1509	9	903062	169729.92
1510	9	902017	170102.40
1511	9	905504	171724.80
1512	9	903424	171974.40
1513	9	905709	172099.20
1514	9	903707	172972.80
1515	9	906622	173347.20
1516	9	905755	173721.60
1517	9	906825	176160.00
1518	9	906841	176841.60
1519	9	903068	178588.80
1520	9	904721	178588.80
1521	9	905761	179088.00
1522	9	906014	179836.80
1523	9	906134	180000.00
1524	9	903032	182208.00
1525	9	908355	182332.80
1526	9	902052	183331.20
1527	9	903434	184704.00
1528	9	904403	185827.20
1529	9	903038	185952.00
1530	9	906011	187324.80
1531	9	904708	188822.40
1532	9	905801	188822.40
1533	9	902003	190320.00
1534	9	902039	193939.20
1535	9	904716	195187.20
1536	9	905202	196560.00
1537	9	902072	196934.40
1538	9	906517	197808.00
1539	9	902023	199929.60
1540	9	901220	201676.80
1541	9	902110	201676.80
1542	9	903107	201676.80
1543	9	906435	201676.80
1544	9	906845	202924.80
1545	9	902059	203424.00
1546	9	908340	208041.60
1547	9	902001	209414.40
1548	9	902056	212534.40
1549	9	906822	213408.00
1550	9	902057	215779.20
1551	9	903704	221640.00
1552	9	908890	222393.60
1553	9	903050	225513.60
1554	9	904303	230755.20
1555	9	903024	238867.20
1556	9	905305	238867.20
1557	9	906416	238867.20
1558	9	904715	241600.32
1559	9	908330	245606.40
1560	9	906312	245980.80
1561	9	908305	247852.80
1562	9	906744	248224.32
1563	9	902061	250224.00
1564	9	902062	250224.00
1565	9	903839	250954.56
1566	9	906107	254217.60
1567	9	906444	254217.60
1568	9	904404	254467.20
1569	9	906854	255715.20
1570	9	903047	258211.20
1571	9	903829	258211.20
1572	9	904720	260083.20
1573	9	906250	263328.00
1574	9	906339	273936.00
1575	9	908441	275184.00
1576	9	905210	276182.40
1577	9	906424	276182.40
1578	9	908858	283171.20
1579	9	906120	285043.20
1580	9	901311	286416.00
1581	9	906333	286416.00
1582	9	938501	286416.00
1583	9	906135	288412.80
1584	9	898221	289036.80
1585	9	901223	290284.80
1586	9	901007	294652.80
1587	9	903064	295276.80
1588	9	903711	295276.80
1589	9	906236	295276.80
1590	9	906801	295276.80
1591	9	905742	295276.80
1592	9	906487	295276.80
1593	9	903043	305040.00
1594	9	903112	313248.00
1595	9	930105	317241.60
1596	9	902058	319737.60
1597	9	906322	320985.60
1598	9	908426	324480.00
1599	9	908332	332592.00
1600	9	905505	338956.80
1601	9	908832	342600.00
1602	9	903612	345321.60
1603	9	905503	351811.20
1604	9	906628	352809.60
1605	9	906048	356928.00
1606	9	906310	356928.00
1607	9	901004	362793.60
1608	9	908316	373152.00
1609	9	906839	376272.00
1610	9	908876	376272.00
1611	9	904206	376272.00
1612	9	904719	377769.60
1613	9	906503	380140.80
1614	9	906401	380515.20
1615	9	906468	380515.20
1616	9	903441	384009.60
1617	9	908324	389126.40
1618	9	906706	395865.60
1619	9	906233	400233.60
1620	9	908807	402840.00
1621	9	906302	404102.40
1622	9	908805	405600.00
1623	9	904709	405724.80
1624	9	908328	413640.00
1625	9	908349	414835.20
1626	9	906818	416083.20
1627	9	906494	418579.20
1628	9	902027	432806.40
1629	9	906738	432806.40
1630	9	908857	432806.40
1631	9	908871	432806.40
1632	9	908862	432806.40
1633	9	902069	439420.80
1634	9	908427	448156.80
1635	9	905416	458390.40
1636	9	908872	461280.00
1637	9	906469	463632.00
1638	9	906514	463632.00
1639	9	903039	474240.00
1640	9	908337	475238.40
1641	9	908873	477609.60
1642	9	908806	492480.00
1643	9	908888	514924.80
1644	9	906136	518668.80
1645	9	908889	518668.80
1646	9	908327	521289.60
1647	9	906509	536640.00
1648	9	906112	550836.00
1649	9	906852	552115.20
1650	9	908875	554112.00
1651	9	906711	558480.00
1652	9	906239	558604.80
1653	9	908866	558604.80
1654	9	908865	559873.60
1655	9	908331	562504.80
1656	9	908868	562504.80
1657	9	906490	565593.60
1658	9	903067	566966.40
1659	9	908335	569826.40
1660	9	908885	571209.60
1661	9	902074	575702.40
1662	9	906623	575827.20
1663	9	906830	577200.00
1664	9	906489	580236.80
1665	9	906527	586310.40
1666	9	908874	600256.80
1667	9	893824	604947.20
1668	9	902075	605976.80
1669	9	908439	605976.80
1670	9	908886	612040.00
1671	9	906857	614328.00
1672	9	908877	614328.00
1673	9	906488	614328.00
1674	9	908855	614328.00
1675	9	906783	616730.40
1676	9	908411	616730.40
1677	9	908329	617988.80
1678	9	904001	623136.80
1679	9	903408	647732.80
1680	9	908309	651965.60
1681	9	908428	656427.20
1682	9	906838	668439.20
1683	9	908418	682624.80
1684	9	906012	683883.20
1685	9	906718	686285.60
1686	9	903301	708479.20
1687	9	908334	730901.60
1688	9	908424	732045.60
1689	9	906052	751836.80
1690	9	908887	752065.60
1691	9	902067	763848.80
1692	9	908356	772085.60
1693	9	902068	779064.00
1694	9	906337	796338.40
1695	9	908320	803888.80
1696	9	903114	808464.80
1697	9	908808	859601.60
1698	9	904402	872071.20
1699	9	904603	874702.40
1700	9	908869	905933.60
1701	9	908870	905933.60
1702	9	906513	917945.60
1703	9	906497	942770.40
1704	9	998703	980408.00
1705	9	902124	987386.40
1706	9	893911	1031544.80
1707	9	908333	1066208.00
1708	9	908810	1072156.80
1709	9	908308	1081537.60
1710	9	906776	1090117.60
1711	9	908811	1094693.60
1712	9	890105	90000.00
\.


--
-- Data for Name: modulos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.modulos (id, codigo, nombre, icono, url, padre_id, orden, activo) FROM stdin;
1	admin	Administrador	bi-gear	/admin	\N	1	t
2	pacientes	Pacientes	bi-person-heart	/pacientes	\N	2	t
3	clientes	Clientes	bi-building	/clientes	\N	3	t
4	cups	CUPS/Servicios	bi-clipboard2-pulse	/cups	\N	4	t
5	atenciones	Atenciones	bi-clipboard-plus	/atenciones	\N	5	t
6	cartera	Cartera	bi-receipt	/cartera	\N	6	t
7	rips	RIPS	bi-filetype-json	/rips	\N	7	t
8	informes	Informes	bi-graph-up	/informes	\N	8	t
9	listas	Listas de Precios	bi-tags	/listas	\N	35	t
\.


--
-- Data for Name: municipios; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.municipios (id, codigo, nombre, departamento_id, es_localidad, estado) FROM stdin;
1	11001	Usaquén	1	t	t
2	11002	Chapinero	1	t	t
3	11003	Santa Fe	1	t	t
4	11004	San Cristóbal	1	t	t
5	11005	Usme	1	t	t
6	11006	Tunjuelito	1	t	t
7	11007	Bosa	1	t	t
8	11008	Kennedy	1	t	t
9	11009	Fontibón	1	t	t
10	11010	Engativá	1	t	t
11	11011	Suba	1	t	t
12	11012	Barrios Unidos	1	t	t
13	11013	Teusaquillo	1	t	t
14	11014	Mártires	1	t	t
15	11015	Antonio Nariño	1	t	t
16	11016	Puente Aranda	1	t	t
17	11017	Candelaria	1	t	t
18	11018	Rafael Uribe	1	t	t
19	11019	Ciudad Bolívar	1	t	t
20	11020	Sumapaz	1	t	t
21	05001	Medellín	2	f	t
22	76001	Cali	3	f	t
23	08001	Barranquilla	4	f	t
24	17001	Manizales	5	f	t
25	63001	Armenia	6	f	t
26	66001	Pereira	7	f	t
27	54001	Cúcuta	10	f	t
28	68001	Bucaramanga	11	f	t
29	52001	Pasto	9	f	t
30	41001	Neiva	15	f	t
31	73001	Ibagué	14	f	t
32	15001	Tunja	13	f	t
\.


--
-- Data for Name: numeracion_inicial; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.numeracion_inicial (id, anio, prefijo_atencion, consecutivo_atencion, prefijo_prefactura, consecutivo_prefactura, prefijo_recibo, consecutivo_recibo) FROM stdin;
1	2026		10	PF	4	RC	2
\.


--
-- Data for Name: pacientes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.pacientes (identificacion, tipo_id_id, nombres, apellidos, fecha_nacimiento, sexo_id, tipo_usuario_id, pais_nacimiento_id, pais_residencia_id, departamento_id, municipio_id, direccion, telefono, celular, email, estado, fecha_creacion, usuario_crea_id) FROM stdin;
79100100	1	PACIENTE PRUEBAS	LABORATORIO ZERBIT	1991-02-14	1	4	1	1	1	10	CRA 100 No 100 - 100	601 2100100	321 2100100	primerpacientedemo@gmail.com	t	2026-07-14 06:16:47.557556	1
51100100	1	PACIENTE FEMENINO	PRUEBAS LABORATORIO	1967-07-06	2	4	1	1	1	10	None	None	312252525	SIN	t	2026-07-14 07:00:46.924475	1
0323	4	jacques	truaj	1979-12-28	2	4	72	1	1	11	None	None	none		t	2026-07-16 03:17:45.429761	1
1014202951	1	ANGELA MARCELA	HUERTAS PEREZ	1989-08-17	2	1	1	1	1	10	CALLE 83 No 102 79		3178956464	marcehuerper@gmail.com	t	2026-07-21 17:00:25.353743	1
\.


--
-- Data for Name: paises; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.paises (id, codigo, nombre, estado) FROM stdin;
2	004	AFGANISTÁN	t
3	248	ALAND	t
4	008	ALBANIA	t
5	276	ALEMANIA	t
6	020	ANDORRA	t
7	024	ANGOLA	t
8	660	ANGUILA	t
9	010	ANTÁRTIDA	t
10	028	ANTIGUA Y BARBUDA	t
11	682	ARABIA SAUDITA	t
12	012	ARGELIA	t
13	032	ARGENTINA	t
14	051	ARMENIA	t
15	533	ARUBA	t
16	036	AUSTRALIA	t
17	040	AUSTRIA	t
18	031	AZERBAIYÁN	t
19	044	BAHAMAS	t
20	050	BANGLADÉS	t
21	052	BARBADOS	t
22	048	BARÉIN	t
23	056	BÉLGICA	t
24	084	BELICE	t
25	204	BENIN	t
26	060	BERMUDA	t
27	112	BIELORRUSIA	t
28	068	BOLIVIA	t
29	535	BONAIRE, SAN EUSTAQUIO Y SABA	t
30	070	BOSNIA-HERZEGOVINA	t
31	072	BOTSUANA	t
32	076	BRAZIL	t
33	096	BRUNÉI	t
34	100	BULGARIA	t
35	854	BURKINA FASO	t
36	108	BURUNDI	t
37	064	BUTÁN	t
38	132	CABO VERDE	t
39	116	CAMBOYA	t
40	120	CAMERÚN	t
41	124	CANADÁ	t
42	634	CATAR	t
43	148	CHAD	t
44	152	CHILE	t
45	156	CHINA	t
46	196	CHIPRE	t
1	170	COLOMBIA	t
47	174	COMORAS	t
48	178	CONGO	t
49	408	COREA DEL NORTE	t
50	410	COREA DEL SUR	t
51	384	COSTA DE MARFIL	t
52	188	COSTA RICA	t
53	191	CROACIA	t
54	192	CUBA	t
55	531	CURAZAO	t
56	208	DINAMARCA	t
57	212	DOMINICA	t
58	218	ECUADOR	t
59	818	EGIPTO	t
60	222	EL SALVADOR	t
61	784	EMIRATOS ÁRABES UNIDOS	t
62	232	ERITREA	t
63	703	ESLOVAQUIA	t
64	705	ESLOVENIA	t
65	724	ESPAÑA	t
66	840	ESTADOS UNIDOS	t
67	233	ESTONIA	t
68	231	ETIOPIA	t
69	608	FILIPINAS	t
70	246	FINLANDIA	t
71	242	FIYI	t
72	250	FRANCIA	t
73	266	GABON	t
74	270	GAMBIA	t
75	268	GEORGIA	t
76	288	GHANA	t
77	292	GIBRALTAR	t
78	308	GRANADA	t
79	300	GRECIA	t
80	304	GROENLANDIA	t
81	312	GUADALUOE	t
82	316	GUAM	t
83	320	GUATEMALA	t
84	254	GUAYANA FRANCESA	t
85	831	GUERNSEY	t
86	324	GUINEA	t
87	226	GUINEA ECUATORIAL	t
88	624	GUINEA-BISÁU	t
89	328	GUYANA	t
90	332	HAITI	t
91	340	HONDURAS	t
92	344	HONG KONG	t
93	348	HUNGRÍA	t
94	356	INDIA	t
95	360	INDONESIA	t
96	364	IRÁN	t
97	368	IRAQ	t
98	372	IRLANDA	t
99	074	ISLA BOUVET	t
100	833	ISLA DE MAN	t
101	162	ISLA DE NAVIDAD	t
102	334	ISLA HEARD Y MCDONALD	t
103	574	ISLA NORFOLK	t
104	352	ISLANDIA	t
105	136	ISLAS CAIMÁN	t
106	166	ISLAS COCOS	t
107	184	ISLAS COOK	t
108	234	ISLAS FEROE	t
109	239	ISLAS GEORGIAS DEL SUR Y SANDWICH DEL SUR	t
110	238	ISLAS MALVINAS	t
111	580	ISLAS MARIANAS DEL NORTE	t
112	584	ISLAS MARSHALL	t
113	090	ISLAS SOLOMON	t
114	796	ISLAS TURCAS Y CAICOS	t
115	581	ISLAS ULTRAMARINAS MENORES DE ESTADOS UNIDOS	t
116	092	ISLAS VÍRGENES BRITÁNICAS	t
117	850	ISLAS VÍRGENES DE LOS ESTADOS UNIDOS	t
118	376	ISRAEL	t
119	380	ITALIA	t
120	388	JAMAICA	t
121	392	JAPÓN	t
122	832	JERSEY	t
123	400	JORDANIA	t
124	398	KAZAJISTÁN	t
125	404	KENYA	t
126	417	KIRGUISTÁN	t
127	296	KIRIBATI	t
128	414	KUWAIT	t
129	418	LAOS	t
130	426	LESOTO	t
131	428	LETONIA	t
132	422	LÍBANO	t
133	430	LIBERIA	t
134	434	LIBIA	t
135	438	LIECHTENSTEIN	t
136	440	LITUANIA	t
137	442	LUXEMBURGO	t
138	446	MACAO	t
139	807	MACEDONIA	t
140	450	MADAGASCAR	t
141	458	MALASIA	t
142	454	MALAUI	t
143	462	MALDIVAS	t
144	466	MALI	t
145	470	MALTA	t
146	504	MARRUECOS	t
147	474	MARTINICA	t
148	480	MAURICIO	t
149	478	MAURITANIA	t
150	175	MAYOTTE	t
151	484	MÉXICO	t
152	583	MICRONESIA	t
153	498	MOLDAVIA	t
154	492	MÓNACO	t
155	496	MONGOLIA	t
156	499	MONTENEGRO	t
157	500	MONTSERRAT	t
158	508	MOZAMBIQUE	t
159	104	MYANMAR (FORMER BURMA)	t
160	516	NAMIBIA	t
161	520	NAURU	t
162	524	NEPAL	t
163	558	NICARAGUA	t
164	562	NIGER	t
165	566	NIGERIA	t
166	570	NIUE	t
167	578	NORUEGA	t
168	540	NUEVA CALEDONIA	t
169	554	NUEVA ZELANDA	t
170	512	OMÁN	t
171	528	PAÍSES BAJOS	t
172	585	PALAOS	t
173	275	PALESTINA	t
174	591	PANAMÁ	t
175	598	PAPUA NUEVA GUINEA	t
176	586	PAQUISTAN	t
177	600	PARAGUAY	t
178	604	PERÚ	t
179	612	PITCAIRN	t
180	258	POLINESIA FRANCESA	t
181	616	POLONIA	t
182	620	PORTUGAL	t
183	630	PUERTO RICO	t
184	826	REINO UNIDO	t
185	140	REPÚBLICA CENTROAFRICANA	t
186	203	REPÚBLICA CHECA	t
187	180	REPÚBLICA DEMOCRÁTICA DEL CONGO	t
188	214	REPÚBLICA DOMINICANA	t
189	638	REUNION	t
190	646	RUANDA	t
191	642	RUMANIA	t
192	643	RUSIA	t
193	732	SAHARA OCCIDENTAL	t
194	882	SAMOA	t
195	016	SAMOA AMERICANA	t
196	652	SAN BARTOLOMÉ	t
197	659	SAN CRISTÓBAL Y NIEVES	t
198	674	SAN MARINO	t
199	663	SAN MARTÍN (parte francesa)	t
200	534	SAN MARTÍN (parte holandesa)	t
201	666	SAN PEDRO Y MIQUELON	t
202	670	SAN VICENTE Y LAS GRANADINAS	t
203	654	SANTA HELENA, ASCENSIÓN Y TRISTÁN DE ACUÑA	t
204	662	SANTA LUCIA	t
205	336	SANTA SEDE	t
206	678	SANTO TOME Y PRINCIPE	t
207	686	SENEGAL	t
208	688	SERBIA	t
209	690	SEYCHELLES	t
210	694	SIERRA LEONA	t
211	702	SINGAPUR	t
212	760	SIRIA	t
213	706	SOMALIA	t
214	144	SRI LANKA	t
215	748	SUAZILANDIA	t
216	710	SUDÁFRICA	t
217	729	SUDÁN	t
218	728	SUDÁN DEL SUR	t
219	752	SUECIA	t
220	756	SUIZA	t
221	740	SURINAM	t
222	744	SVALBARD Y JAN MAYEN	t
223	764	TAILANDIA	t
224	158	TAIWAN	t
225	834	TANZANIA	t
226	762	TAYIKISTÁN	t
227	086	TERRITORIO BRITÁNICO DEL OCÉANO ÍNDICO	t
228	260	TIERRAS AUSTRALES Y ANTÁRTICAS FRANCESAS	t
229	626	TIMOR ORIENTAL	t
230	768	TOGO	t
231	772	TOKELAU	t
232	776	TONGA	t
233	780	TRINIDAD Y TOBAGO	t
234	788	TÚNEZ	t
235	795	TURKMENISTAN	t
236	792	TURQUÍA	t
237	798	TUVALU	t
238	804	UCRANIA	t
239	800	UGANDA	t
240	858	URUGUAY	t
241	860	UZBEKISTAN	t
242	548	VANUATU	t
243	862	VENEZUELA	t
244	704	VIETNAM	t
245	876	WALLIS Y FUTUNA	t
246	887	YEMEN	t
247	262	YIBUTI	t
248	894	ZAMBIA	t
249	716	ZIMBABUE	t
\.


--
-- Data for Name: personas_atienden; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.personas_atienden (id, tipo_identificacion, identificacion, nombres, apellidos, cargo, celular, estado) FROM stdin;
1	CC	100	wilmer	peña			t
2	CC	200	Zulma	Farfan			t
\.


--
-- Data for Name: prefacturas; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.prefacturas (id, nro_prefactura, cliente_id, fecha_generacion, fecha_desde, fecha_hasta, valor_total, estado, usuario_genera_id) FROM stdin;
1	PF202600001	9	2026-07-14 07:15:40.771429	\N	\N	364314.00	Pagada	1
2	PF202600002	9	2026-07-21 17:12:05.138035	\N	\N	638281.00	Pendiente	1
3	PF202600003	9	2026-07-22 04:03:46.57733	2026-07-22	2026-07-22	1279938.00	Pendiente	1
\.


--
-- Data for Name: prefacturas_detalle; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.prefacturas_detalle (id, prefactura_id, nro_consecutivo) FROM stdin;
1	1	2026000001
2	1	2026000002
3	1	2026000003
4	2	2026000004
5	2	2026000005
6	2	2026000006
7	3	2026000007
8	3	2026000008
9	3	2026000009
\.


--
-- Data for Name: recibos_caja; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.recibos_caja (id, nro_recibo, prefactura_id, cliente_id, fecha_pago, valor_pagado, forma_pago_id, observaciones, usuario_registra_id) FROM stdin;
1	RC202600001	1	9	2026-07-14 07:17:48.228255	300000.00	2	BANCOLOMBIA	1
\.


--
-- Data for Name: sexos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.sexos (id, codigo, nombre) FROM stdin;
1	M	Masculino
2	F	Femenino
3	I	Indeterminado
\.


--
-- Data for Name: tarifas_clientes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tarifas_clientes (id, cliente_id, cups_codigo, valor) FROM stdin;
1	1	903841	7700.00
2	1	903426	35000.00
3	1	903856	7700.00
4	1	903895	7700.00
5	1	903833	8000.00
6	1	903867	7700.00
7	1	903866	7700.00
8	1	903838	18000.00
9	1	903861	12600.00
10	1	903809	12600.00
11	1	903815	10000.00
12	1	903817	10000.00
13	1	903818	8000.00
14	1	903868	10000.00
15	1	906249	40000.00
16	1	907106	10000.00
17	1	905726	90000.00
18	1	890105	35000.00
19	2	903801	4733.00
20	2	903867	6471.00
21	2	903866	6471.00
22	2	903815	7874.00
23	2	903816	7874.00
24	2	903818	6309.00
25	2	903895	4422.00
26	2	902210	15240.00
27	2	907106	5403.00
28	2	903426	27920.00
29	2	906249	33975.00
30	2	903868	7390.00
31	2	906610	29187.00
32	2	890105	34000.00
33	3	907106	5403.00
34	3	890105	34000.00
35	4	903801	4733.00
36	4	903867	6471.00
37	4	903866	6471.00
38	4	903815	7874.00
39	4	903816	7874.00
40	4	903818	6309.00
41	4	903895	4422.00
42	4	902210	15240.00
43	4	907106	5403.00
44	4	903841	4422.00
45	4	903868	7390.00
46	4	890105	34000.00
47	5	906225	51581.00
48	5	906223	40428.00
49	5	903815	9114.00
50	5	903816	9114.00
51	5	903818	7303.00
52	5	903895	5118.00
53	5	902210	17639.00
54	5	907106	6254.00
55	5	903841	5118.00
56	5	906249	39115.00
57	5	903867	7490.00
58	5	903866	7490.00
59	5	903868	8554.00
60	5	903838	13935.00
61	5	906610	35000.00
62	5	903065	82000.00
63	5	906915	8000.00
64	5	903026	24000.00
65	5	903830	6000.00
66	5	903833	6000.00
67	5	890105	32000.00
68	6	890105	32000.00
69	6	905201	35110.00
70	6	903021	37735.00
71	6	904501	46187.50
72	6	906482	60625.00
73	6	903820	24016.25
74	6	903862	5562.50
75	6	904801	59297.50
76	6	904004	91641.25
77	6	908441	322718.75
78	6	906219	42485.00
79	6	904805	83860.00
80	6	903034	27468.75
81	6	902004	27703.75
82	6	902104	75468.75
83	6	904006	89750.00
84	6	902210	19172.50
85	6	904904	25156.25
86	6	903841	5562.50
87	6	903818	7937.50
88	6	903895	5562.50
89	6	907107	34297.50
90	6	903815	9906.25
91	6	903816	9906.25
92	6	903866	8141.25
93	6	903867	8141.25
94	6	904921	28641.25
95	6	903801	5953.75
96	6	903856	6578.75
97	6	903426	35125.00
98	6	902205	2578.75
99	6	903706	113360.00
100	6	901236	60078.75
101	6	903833	6843.75
102	6	906610	35937.50
103	6	906913	27703.75
104	6	902045	13500.00
105	6	906915	7875.00
106	6	902049	16922.50
107	6	903864	10703.75
108	6	906249	42516.25
109	6	903809	9031.25
110	6	903016	29016.25
111	6	903843	15406.25
112	6	903603	22047.50
113	6	906441	45891.25
114	6	906317	43891.25
115	6	904704	44125.00
116	6	904922	29297.50
117	6	904109	47187.50
118	6	904105	32343.75
119	6	903842	22047.50
120	6	904925	33828.75
121	6	903838	17531.25
122	6	904503	44281.25
123	6	904107	32343.75
124	6	906129	48968.75
125	6	906127	44468.75
126	6	906910	28343.75
127	6	903703	55235.00
128	6	907002	5360.00
129	6	904702	90406.25
130	6	906605	46718.75
131	6	904602	41328.75
132	6	905701	67468.75
133	6	906469	371906.25
134	6	903103	58875.00
135	6	903105	41656.25
136	6	903109	88172.50
137	6	903111	33156.25
138	6	903112	121906.25
139	6	903802	6016.25
140	6	903113	56203.75
141	6	904103	48516.25
142	6	907104	14500.00
143	6	903803	5360.00
144	6	907103	14610.00
145	6	903406	52016.25
146	6	906602	68437.50
147	6	903002	69718.75
148	6	903611	84453.75
149	6	905401	95235.00
150	6	903805	11125.00
151	6	908309	600875.00
152	6	903602	34141.25
153	6	904001	368360.00
154	6	902005	89843.75
155	6	906408	57906.25
156	6	906409	58016.25
157	6	906411	52110.00
158	6	906412	65047.50
159	6	906415	79391.25
160	6	906417	45891.25
161	6	906422	135110.00
162	6	906423	135110.00
163	6	906425	127578.75
164	6	906426	203547.50
165	6	906429	53953.75
166	6	906432	53953.75
167	6	906238	79062.50
168	6	906444	88250.00
169	6	906450	68281.25
170	6	906453	60078.75
171	6	906456	49812.50
172	6	906454	54718.75
173	6	906430	54718.75
174	6	906458	58718.75
175	6	906463	63766.25
176	6	906001	19968.75
177	6	906603	48906.25
178	6	906611	62468.75
179	6	906304	28843.75
180	6	902006	57812.50
181	6	903411	57812.50
182	6	903412	57812.50
183	6	907001	10781.25
184	6	907101	10781.25
185	6	901111	36391.25
186	6	906604	60235.00
187	6	905736	60860.00
188	6	903604	38641.25
189	6	906621	89843.75
190	6	906014	48468.75
191	6	906015	48468.75
192	6	903812	23735.00
193	6	905206	36843.75
194	6	903006	28750.00
195	6	903008	83016.25
196	6	903007	83016.25
197	6	902121	9343.75
198	6	902101	10422.50
199	6	903417	60078.75
200	6	904804	72203.75
201	6	906019	68266.25
202	6	906020	68266.25
203	6	906307	71656.25
204	6	906205	30547.50
205	6	906206	31703.75
206	6	903821	16172.50
207	6	903813	5156.25
208	6	903420	25437.50
209	6	901107	5360.00
210	6	906906	28750.00
211	6	906908	28750.00
212	6	906904	55235.00
213	6	901206	48468.75
214	6	907013	20141.25
215	6	903422	66125.00
216	6	907004	25156.25
217	6	904807	55235.00
218	6	904812	38281.25
219	6	904806	110297.50
220	6	904813	38281.25
221	6	903876	5610.00
222	6	906901	102422.50
223	6	906112	209656.25
224	6	902207	9187.50
225	6	903827	13531.25
226	6	903844	55235.00
227	6	906207	53860.00
228	6	906208	53860.00
229	6	904809	60235.00
230	6	904808	73422.50
231	6	903828	10328.75
232	6	905603	55235.00
233	6	906810	53312.50
234	6	906811	66016.25
235	6	906812	46562.50
236	6	903606	106281.25
237	6	904508	22047.50
238	6	902106	64687.50
239	6	905710	137047.50
240	6	901101	10250.00
241	6	901230	96078.75
242	6	904506	67468.75
243	6	902017	88406.25
244	6	902014	82610.00
245	6	902020	99360.00
246	6	902021	79391.25
247	6	902023	118187.50
248	6	902019	104985.00
249	6	902071	864953.75
250	6	905210	102422.50
251	6	905213	46718.75
252	6	905214	50312.50
253	6	905309	101343.75
254	6	902024	22531.25
255	6	903832	30172.50
256	6	903830	7062.50
257	6	903875	9828.75
258	6	902107	61093.75
259	6	907005	5610.00
260	6	902206	6250.00
261	6	903425	23187.50
262	6	906039	36875.00
263	6	906624	62891.25
264	6	905404	91641.25
265	6	903840	5610.00
266	6	906625	30547.50
267	6	902214	11328.75
268	6	902115	39047.50
269	6	907105	24672.50
270	6	901007	18843.75
271	6	902211	14735.00
272	6	901221	36875.00
273	6	901223	55235.00
274	6	902213	8047.50
275	6	902112	28937.50
276	6	903428	28672.50
277	6	902050	105828.75
278	6	906218	47766.25
279	6	906220	50860.00
280	6	906221	46593.75
281	6	906225	64891.25
282	6	906223	45093.75
283	6	906228	38281.25
284	6	906229	42922.50
285	6	906230	38281.25
286	6	906231	48468.75
287	6	904811	70843.75
288	6	904509	49312.50
289	6	903846	23672.50
290	6	906118	71328.75
291	6	901305	12578.75
292	6	901213	56687.50
293	6	904104	49687.50
294	6	904911	66172.50
295	6	904913	66172.50
296	6	904914	66172.50
297	6	906467	60703.75
298	6	906232	60703.75
299	6	906233	402750.00
300	6	906837	104218.75
301	6	906827	35422.50
302	6	906833	75468.75
303	6	906836	34235.00
304	6	906829	35422.50
305	6	906832	35422.50
306	6	904705	93718.75
307	6	901102	23360.00
308	6	901326	16922.50
309	6	901309	55078.75
310	6	906712	227610.00
311	6	906714	98828.75
312	6	906720	110297.50
313	6	906744	179687.50
314	6	906711	176016.25
315	6	903847	21562.50
316	6	903431	66500.00
317	6	907203	30547.50
318	6	905313	21625.00
319	6	903850	21735.00
320	6	903860	15312.50
321	6	906122	63110.00
322	6	905731	66016.25
323	6	905504	68750.00
324	6	903026	24578.75
325	6	903857	6578.75
326	6	905741	138953.75
327	6	905742	138953.75
328	6	907106	6797.50
329	6	903035	92110.00
330	6	906258	79062.50
331	6	906903	17781.25
332	6	904706	84062.50
333	6	903037	269672.50
334	6	902220	9625.00
335	6	902028	60078.75
336	6	902029	99047.50
337	6	905749	127703.75
338	6	902031	89843.75
339	6	904510	44843.75
340	6	904108	40812.50
341	6	903861	11297.50
342	6	903874	5437.50
343	6	903845	9562.50
344	6	903884	38235.00
345	6	902218	4156.25
346	6	902219	4203.75
347	6	902224	8516.25
348	6	902041	5485.00
349	6	906326	40093.75
350	6	906241	49593.75
351	6	906243	52985.00
352	6	907008	10968.75
353	6	906246	71875.00
354	6	901304	16766.25
355	6	901217	57500.00
356	6	903434	85985.00
357	6	903872	10266.25
358	6	904101	61093.75
359	6	904708	209656.25
360	6	901321	29468.75
361	6	902226	20766.25
362	6	907006	8860.00
363	6	905760	79062.50
364	6	905608	61093.75
365	6	907007	6578.75
366	6	904601	44922.50
367	6	902043	5641.25
368	6	902047	16593.75
369	6	904920	43125.00
370	6	903046	30547.50
371	6	904924	31406.25
372	6	904903	40391.25
373	6	904906	294203.75
374	6	907011	7406.25
375	6	901235	43672.50
376	6	903038	215625.00
377	6	905410	66656.25
378	6	906247	52110.00
379	6	906248	57500.00
380	6	903709	54500.00
381	6	903707	371906.25
382	6	903608	60703.75
383	6	911009	18843.75
384	6	911003	91485.00
385	6	911018	8218.75
386	6	906477	132968.75
387	6	906478	132968.75
388	6	906471	81031.25
389	6	906472	79062.50
390	6	906468	348593.75
391	6	906336	78531.25
392	6	906627	188672.50
393	6	906131	128172.50
394	6	906825	221500.00
395	6	906484	123985.00
396	6	906474	95047.50
397	6	906475	95047.50
398	6	901232	56391.25
399	6	906250	269500.00
400	6	906509	682812.50
401	6	906438	64437.50
402	6	903013	141953.75
403	6	906226	98828.75
404	6	908832	273125.00
405	6	903048	90610.00
406	6	903049	125781.25
407	6	903817	9906.25
408	6	901502	230000.00
409	6	906912	50312.50
410	6	906113	120391.25
411	6	905737	95235.00
412	6	908436	155735.00
413	6	903003	76516.25
414	6	906492	181235.00
415	6	903705	125781.25
416	6	906413	44297.50
417	6	903708	98828.75
418	6	904302	76516.25
419	6	905727	127578.75
420	6	904710	128906.25
421	6	904927	122187.50
422	6	903437	100625.00
423	6	903005	88610.00
424	6	906134	174297.50
425	6	860209	33172.50
426	6	903040	42516.25
427	6	906406	91656.25
428	6	904511	321641.25
429	6	906329	52110.00
430	6	906606	56328.75
431	6	903044	27812.50
432	6	905503	501953.75
433	6	903054	144843.75
434	6	906620	58593.75
435	6	902079	27703.75
436	6	906846	193125.00
437	6	906245	71875.00
438	6	906481	60625.00
439	6	906517	200976.25
440	6	906256	80468.75
441	6	903059	118163.75
442	6	908427	337812.50
443	6	908426	346016.25
444	6	906834	567305.00
445	6	906470	1103125.00
446	6	906851	209218.75
447	6	904720	711687.50
448	6	903022	130860.00
449	6	903052	88516.25
450	6	903011	203203.75
451	6	902039	151562.50
452	6	906813	207206.25
453	6	906023	42968.75
454	6	906024	70312.50
455	6	903881	21875.00
456	6	908350	240625.00
457	6	906822	215625.00
458	6	906447	184375.00
459	6	297412	464706.25
460	6	903068	402343.75
461	6	906854	333437.50
462	6	902018	56250.00
463	6	908806	384237.50
464	6	906133	144218.75
465	6	903065	101562.50
466	6	906407	76445.00
467	6	906332	43750.00
468	6	906806	140820.00
469	6	903407	136250.00
470	6	903036	92538.75
471	6	906466	112235.00
472	6	906830	563281.25
473	6	903423	73437.50
474	6	904701	203182.50
475	6	90450617	64375.00
476	6	903039	556250.00
477	6	905305	100578.75
478	6	905717	38222.50
479	6	903701	155000.00
480	6	905726	94551.25
481	6	905301	154902.50
482	6	905716	162110.00
483	6	906917	111328.75
484	6	904504	42245.00
485	6	908872	402500.00
486	6	898002	91797.50
487	6	906222	45312.50
488	6	906318	44257.50
489	6	906497	853125.00
490	6	906041	138125.00
491	6	906626	161562.50
492	6	903854	13406.25
493	6	902113	50312.50
494	6	902063	488281.25
495	6	902072	185000.00
496	6	906809	78125.00
497	6	902022	192500.00
498	6	906455	38593.75
499	6	903702	171875.00
500	7	905201	35110.00
501	7	903021	37735.00
502	7	904501	46187.50
503	7	906482	60625.00
504	7	903820	24016.25
505	7	903862	5562.50
506	7	904801	59297.50
507	7	904004	91641.25
508	7	908441	322718.75
509	7	906219	42485.00
510	7	904805	83860.00
511	7	903034	27468.75
512	7	902004	27703.75
513	7	902104	75468.75
514	7	904006	89750.00
515	7	902210	19172.50
516	7	904904	25156.25
517	7	903841	5562.50
518	7	903818	7937.50
519	7	903895	5562.50
520	7	907107	34297.50
521	7	903815	9906.25
522	7	903816	9906.25
523	7	903866	8141.25
524	7	903867	8141.25
525	7	904921	28641.25
526	7	903801	5953.75
527	7	903856	6578.75
528	7	903426	35125.00
529	7	902205	2578.75
530	7	903706	113360.00
531	7	901236	60078.75
532	7	903833	6843.75
533	7	906610	35937.50
534	7	906913	27703.75
535	7	902045	13500.00
536	7	906915	7875.00
537	7	902049	16922.50
538	7	903864	10703.75
539	7	906249	42516.25
540	7	903809	9031.25
541	7	903016	29016.25
542	7	903843	15406.25
543	7	903603	22047.50
544	7	906441	45891.25
545	7	906317	43891.25
546	7	904704	44125.00
547	7	904922	29297.50
548	7	904109	47187.50
549	7	904105	32343.75
550	7	903842	22047.50
551	7	904925	33828.75
552	7	903838	17531.25
553	7	904503	44281.25
554	7	904107	32343.75
555	7	906129	48968.75
556	7	906127	44468.75
557	7	906910	28343.75
558	7	903703	55235.00
559	7	907002	5360.00
560	7	904702	90406.25
561	7	906605	46718.75
562	7	904602	41328.75
563	7	905701	67468.75
564	7	906469	371906.25
565	7	903103	58875.00
566	7	903105	41656.25
567	7	903109	88172.50
568	7	903111	33156.25
569	7	903112	121906.25
570	7	903802	6016.25
571	7	903113	56203.75
572	7	904103	48516.25
573	7	907104	14500.00
574	7	903803	5360.00
575	7	907103	14610.00
576	7	903406	52016.25
577	7	906602	68437.50
578	7	903002	69718.75
579	7	903611	84453.75
580	7	905401	95235.00
581	7	903805	11125.00
582	7	908309	600875.00
583	7	903602	34141.25
584	7	904001	368360.00
585	7	902005	89843.75
586	7	906408	57906.25
587	7	906409	58016.25
588	7	906411	52110.00
589	7	906412	65047.50
590	7	906415	79391.25
591	7	906417	45891.25
592	7	906422	135110.00
593	7	906423	135110.00
594	7	906425	127578.75
595	7	906426	203547.50
596	7	906429	53953.75
597	7	906432	53953.75
598	7	906238	79062.50
599	7	906444	88250.00
600	7	906450	68281.25
601	7	906453	60078.75
602	7	906456	49812.50
603	7	906454	54718.75
604	7	906430	54718.75
605	7	906458	58718.75
606	7	906463	63766.25
607	7	906001	19968.75
608	7	906603	48906.25
609	7	906611	62468.75
610	7	906304	28843.75
611	7	902006	57812.50
612	7	903411	57812.50
613	7	903412	57812.50
614	7	907001	10781.25
615	7	907101	10781.25
616	7	901111	36391.25
617	7	906604	60235.00
618	7	905736	60860.00
619	7	903604	38641.25
620	7	906621	89843.75
621	7	906014	48468.75
622	7	906015	48468.75
623	7	903812	23735.00
624	7	905206	36843.75
625	7	903006	28750.00
626	7	903008	83016.25
627	7	903007	83016.25
628	7	902121	9343.75
629	7	902101	10422.50
630	7	903417	60078.75
631	7	904804	72203.75
632	7	906019	68266.25
633	7	906020	68266.25
634	7	906307	71656.25
635	7	906205	30547.50
636	7	906206	31703.75
637	7	903821	16172.50
638	7	903813	5156.25
639	7	903420	25437.50
640	7	901107	5360.00
641	7	906906	28750.00
642	7	906908	28750.00
643	7	906904	55235.00
644	7	901206	48468.75
645	7	907013	20141.25
646	7	903422	66125.00
647	7	907004	25156.25
648	7	904807	55235.00
649	7	904812	38281.25
650	7	904806	110297.50
651	7	904813	38281.25
652	7	903876	5610.00
653	7	906901	102422.50
654	7	906112	209656.25
655	7	902207	9187.50
656	7	903827	13531.25
657	7	903844	55235.00
658	7	906207	53860.00
659	7	906208	53860.00
660	7	904809	60235.00
661	7	904808	73422.50
662	7	903828	10328.75
663	7	905603	55235.00
664	7	906810	53312.50
665	7	906811	66016.25
666	7	906812	46562.50
667	7	903606	106281.25
668	7	904508	22047.50
669	7	902106	64687.50
670	7	905710	137047.50
671	7	901101	10250.00
672	7	901230	96078.75
673	7	904506	67468.75
674	7	902017	88406.25
675	7	902014	82610.00
676	7	902020	99360.00
677	7	902021	79391.25
678	7	902023	118187.50
679	7	902019	104985.00
680	7	902071	864953.75
681	7	905210	102422.50
682	7	905213	46718.75
683	7	905214	50312.50
684	7	905309	101343.75
685	7	902024	22531.25
686	7	903832	30172.50
687	7	903830	7062.50
688	7	903875	9828.75
689	7	902107	61093.75
690	7	907005	5610.00
691	7	902206	6250.00
692	7	903425	23187.50
693	7	906039	36875.00
694	7	906624	62891.25
695	7	905404	91641.25
696	7	903840	5610.00
697	7	906625	30547.50
698	7	902214	11328.75
699	7	902115	39047.50
700	7	907105	24672.50
701	7	901007	18843.75
702	7	902211	14735.00
703	7	901221	36875.00
704	7	901223	55235.00
705	7	902213	8047.50
706	7	902112	28937.50
707	7	903428	28672.50
708	7	902050	105828.75
709	7	906218	47766.25
710	7	906220	50860.00
711	7	906221	46593.75
712	7	906225	64891.25
713	7	906223	45093.75
714	7	906228	38281.25
715	7	906229	42922.50
716	7	906230	38281.25
717	7	906231	48468.75
718	7	904811	70843.75
719	7	904509	49312.50
720	7	903846	23672.50
721	7	906118	71328.75
722	7	901305	12578.75
723	7	901213	56687.50
724	7	904104	49687.50
725	7	904911	66172.50
726	7	904913	66172.50
727	7	904914	66172.50
728	7	906467	60703.75
729	7	906232	60703.75
730	7	906233	402750.00
731	7	906837	104218.75
732	7	906827	35422.50
733	7	906833	75468.75
734	7	906836	34235.00
735	7	906829	35422.50
736	7	906832	35422.50
737	7	904705	93718.75
738	7	901102	23360.00
739	7	901326	16922.50
740	7	901309	55078.75
741	7	906712	227610.00
742	7	906714	98828.75
743	7	906720	110297.50
744	7	906744	179687.50
745	7	906711	176016.25
746	7	903847	21562.50
747	7	903431	66500.00
748	7	907203	30547.50
749	7	905313	21625.00
750	7	903850	21735.00
751	7	903860	15312.50
752	7	906122	63110.00
753	7	905731	66016.25
754	7	905504	68750.00
755	7	903026	24578.75
756	7	903857	6578.75
757	7	905741	138953.75
758	7	905742	138953.75
759	7	907106	6797.50
760	7	903035	92110.00
761	7	906258	79062.50
762	7	906903	17781.25
763	7	904706	84062.50
764	7	903037	269672.50
765	7	902220	9625.00
766	7	902028	60078.75
767	7	902029	99047.50
768	7	905749	127703.75
769	7	902031	89843.75
770	7	904510	44843.75
771	7	904108	40812.50
772	7	903861	11297.50
773	7	903874	5437.50
774	7	903845	9562.50
775	7	903884	38235.00
776	7	902218	4156.25
777	7	902219	4203.75
778	7	902224	8516.25
779	7	902041	5485.00
780	7	906326	40093.75
781	7	906241	49593.75
782	7	906243	52985.00
783	7	907008	10968.75
784	7	906246	71875.00
785	7	901304	16766.25
786	7	901217	57500.00
787	7	903434	85985.00
788	7	903872	10266.25
789	7	904101	61093.75
790	7	904708	209656.25
791	7	901321	29468.75
792	7	902226	20766.25
793	7	907006	8860.00
794	7	905760	79062.50
795	7	905608	61093.75
796	7	907007	6578.75
797	7	904601	44922.50
798	7	902043	5641.25
799	7	902047	16593.75
800	7	904920	43125.00
801	7	903046	30547.50
802	7	904924	31406.25
803	7	904903	40391.25
804	7	904906	294203.75
805	7	907011	7406.25
806	7	901235	43672.50
807	7	903038	215625.00
808	7	905410	66656.25
809	7	906247	52110.00
810	7	906248	57500.00
811	7	903709	54500.00
812	7	903707	371906.25
813	7	903608	60703.75
814	7	911009	18843.75
815	7	911003	91485.00
816	7	911018	8218.75
817	7	906477	132968.75
818	7	906478	132968.75
819	7	906471	81031.25
820	7	906472	79062.50
821	7	906468	348593.75
822	7	906336	78531.25
823	7	906627	188672.50
824	7	906131	128172.50
825	7	906825	221500.00
826	7	906484	123985.00
827	7	906474	95047.50
828	7	906475	95047.50
829	7	901232	56391.25
830	7	906250	269500.00
831	7	906509	682812.50
832	7	906438	64437.50
833	7	903013	141953.75
834	7	906226	98828.75
835	7	908832	273125.00
836	7	903048	90610.00
837	7	903049	125781.25
838	7	903817	9906.25
839	7	901502	230000.00
840	7	906912	50312.50
841	7	906113	120391.25
842	7	905737	95235.00
843	7	908436	155735.00
844	7	903003	76516.25
845	7	906492	181235.00
846	7	903705	125781.25
847	7	906413	44297.50
848	7	903708	98828.75
849	7	904302	76516.25
850	7	905727	127578.75
851	7	904710	128906.25
852	7	904927	122187.50
853	7	903437	100625.00
854	7	903005	88610.00
855	7	906134	174297.50
856	7	860209	33172.50
857	7	903040	42516.25
858	7	906406	91656.25
859	7	904511	321641.25
860	7	906329	52110.00
861	7	906606	56328.75
862	7	903044	27812.50
863	7	905503	501953.75
864	7	903054	144843.75
865	7	906620	58593.75
866	7	902079	27703.75
867	7	906846	193125.00
868	7	906245	71875.00
869	7	906481	60625.00
870	7	906517	200976.25
871	7	906256	80468.75
872	7	903059	118163.75
873	7	908427	337812.50
874	7	908426	346016.25
875	7	906834	567305.00
876	7	906470	1103125.00
877	7	906851	209218.75
878	7	904720	711687.50
879	7	903022	130860.00
880	7	903052	88516.25
881	7	903011	203203.75
882	7	902039	151562.50
883	7	906813	207206.25
884	7	906023	42968.75
885	7	906024	70312.50
886	7	903881	21875.00
887	7	908350	240625.00
888	7	906822	215625.00
889	7	906447	184375.00
890	7	297412	464706.25
891	7	903068	402343.75
892	7	906854	333437.50
893	7	902018	56250.00
894	7	908806	384237.50
895	7	906133	144218.75
896	7	903065	101562.50
897	7	906407	76445.00
898	7	906332	43750.00
899	7	906806	140820.00
900	7	903407	136250.00
901	7	903036	92538.75
902	7	906466	112235.00
903	7	906830	563281.25
904	7	903423	73437.50
905	7	904701	203182.50
906	7	90450617	64375.00
907	7	903039	556250.00
908	7	905305	100578.75
909	7	905717	38222.50
910	7	903701	155000.00
911	7	905726	94551.25
912	7	905301	154902.50
913	7	905716	162110.00
914	7	906917	111328.75
915	7	904504	42245.00
916	7	908872	402500.00
917	7	898002	91797.50
918	7	906222	45312.50
919	7	906318	44257.50
920	7	906497	853125.00
921	7	906041	138125.00
922	7	906626	161562.50
923	7	903854	13406.25
924	7	902113	50312.50
925	7	902063	488281.25
926	7	902072	185000.00
927	7	906809	78125.00
928	7	902022	192500.00
929	7	906455	38593.75
930	7	903702	171875.00
931	7	890105	32000.00
932	8	903801	4732.56
933	8	903803	4260.60
934	8	903809	7178.76
935	8	903856	5279.04
936	8	898001	52475.04
937	8	903815	7874.28
938	8	903816	7874.28
939	8	903818	6309.36
940	8	903895	4421.52
941	8	902210	15239.88
942	8	901235	47755.44
943	8	903830	5613.84
944	8	903833	5439.96
945	8	903838	13935.24
946	8	903841	4421.52
947	8	903861	8980.20
948	8	903426	27920.16
949	8	906223	40427.64
950	8	906225	51580.80
951	8	906249	33795.36
952	8	903065	84456.00
953	8	907106	5403.24
954	8	905798	219072.60
955	8	905727	132722.28
956	8	903863	8980.20
957	8	906610	29187.00
958	8	903867	6471.36
959	8	903866	6471.36
960	8	903868	7390.44
961	8	903869	5229.36
962	8	902204	2049.84
963	8	890105	34000.00
964	9	902047	2340.00
965	9	902218	2808.00
966	9	901107	3588.00
967	9	903803	3588.00
968	9	902224	3588.00
969	9	907002	3588.00
970	9	903876	3744.00
971	9	903895	3744.00
972	9	907005	3744.00
973	9	901305	3744.00
974	9	903841	3744.00
975	9	902206	4056.00
976	9	903603	4056.00
977	9	907109	4212.00
978	9	901102	4212.00
979	9	903835	4368.00
980	9	903856	4368.00
981	9	903815	4524.00
982	9	903818	4524.00
983	9	903833	4524.00
984	9	903866	5304.00
985	9	903867	5304.00
986	9	903868	5304.00
987	9	911015	5460.00
988	9	903828	5616.00
989	9	907106	5616.00
990	9	902042	5772.00
991	9	903801	5772.00
992	9	901101	5928.00
993	9	902205	5972.40
994	9	903809	6084.00
995	9	902223	6240.00
996	9	903863	6396.00
997	9	901304	6552.00
998	9	902041	7176.00
999	9	903854	7332.00
1000	9	906915	7332.00
1001	9	903821	7332.00
1002	9	903873	7500.00
1003	9	902045	7644.00
1004	9	902220	8250.00
1005	9	903877	8250.00
1006	9	902219	8424.00
1007	9	902210	8580.00
1008	9	903857	8580.00
1009	9	907004	8580.00
1010	9	903859	8736.00
1011	9	903836	8892.00
1012	9	903875	9000.00
1013	9	903811	9048.00
1014	9	907001	9204.00
1015	9	903824	9300.00
1016	9	902049	9516.00
1017	9	903838	9516.00
1018	9	902213	9828.00
1019	9	903874	9900.00
1020	9	902211	10140.00
1021	9	907009	11100.00
1022	9	903862	11250.00
1023	9	903840	11400.00
1024	9	902214	11544.00
1025	9	903817	11544.00
1026	9	903813	11550.00
1027	9	903802	11850.00
1028	9	903878	11856.00
1029	9	906914	12150.00
1030	9	904508	12480.00
1031	9	903846	12792.00
1032	9	903805	12844.50
1033	9	907006	13200.00
1034	9	905716	14040.00
1035	9	903806	14508.00
1036	9	903861	14550.00
1037	9	903864	15000.00
1038	9	907203	15163.20
1039	9	904921	15444.00
1040	9	901321	15450.00
1041	9	903865	15600.00
1042	9	906001	15600.00
1043	9	904922	15756.00
1044	9	903872	15926.40
1045	9	901111	16333.20
1046	9	902024	16350.00
1047	9	905312	16350.00
1048	9	904924	16848.00
1049	9	904925	17550.00
1050	9	911009	17628.00
1051	9	903016	17940.00
1052	9	903843	18119.12
1053	9	907013	18408.00
1054	9	906625	18600.00
1055	9	907007	18720.00
1056	9	898002	18720.00
1057	9	903823	19407.46
1058	9	906903	19500.00
1059	9	904923	19656.00
1060	9	898016	19812.00
1061	9	892901	20217.60
1062	9	903604	20280.00
1063	9	906910	20280.00
1064	9	902101	20748.00
1065	9	906440	20904.00
1066	9	904904	21000.00
1067	9	904108	21150.00
1068	9	906829	21664.17
1069	9	906827	21664.17
1070	9	907108	21687.12
1071	9	903887	21840.00
1072	9	903046	21996.00
1073	9	903847	22500.00
1074	9	906317	22650.00
1075	9	904503	22950.00
1076	9	904510	23250.00
1077	9	907014	23400.00
1078	9	906832	23463.00
1079	9	906905	23463.00
1080	9	906907	23463.00
1081	9	903845	23550.00
1082	9	903820	23712.00
1083	9	901326	24011.52
1084	9	903842	24300.00
1085	9	903044	24450.00
1086	9	906901	24492.00
1087	9	903105	24900.00
1088	9	905726	24960.00
1089	9	903426	25050.00
1090	9	903812	25050.00
1091	9	911004	25272.00
1092	9	906221	25350.00
1093	9	906129	25350.00
1094	9	907201	25428.00
1095	9	906223	25500.00
1096	9	904105	25650.00
1097	9	907003	25738.20
1098	9	906603	26364.00
1099	9	903879	26535.60
1100	9	906127	26550.00
1101	9	906131	26676.00
1102	9	904704	26676.00
1103	9	906241	26700.00
1104	9	904107	26700.00
1105	9	906039	26832.00
1106	9	904809	26850.00
1107	9	906219	27750.00
1108	9	904109	27924.00
1109	9	906610	27924.00
1110	9	906913	28950.00
1111	9	904104	29250.00
1112	9	902104	29328.00
1113	9	903886	29400.00
1114	9	903880	29640.00
1115	9	906456	29700.00
1116	9	904602	29700.00
1117	9	906408	30000.00
1118	9	906409	30000.00
1119	9	904902	30108.00
1120	9	904801	30264.00
1121	9	903703	30300.00
1122	9	906462	30300.00
1123	9	903022	30576.00
1124	9	902018	31044.00
1125	9	906243	31050.00
1126	9	903855	31200.00
1127	9	905204	31200.00
1128	9	905306	31200.00
1129	9	904601	31650.00
1130	9	906425	31824.00
1131	9	906453	31950.00
1132	9	903006	32292.00
1133	9	906430	32700.00
1134	9	906454	32700.00
1135	9	911017	32916.00
1136	9	904920	33000.00
1137	9	903026	33368.65
1138	9	904509	33450.00
1139	9	903814	33696.00
1140	9	906225	33900.00
1141	9	906463	33900.00
1142	9	906228	34164.00
1143	9	902014	34320.00
1144	9	906256	34632.00
1145	9	906836	34800.00
1146	9	903830	35568.00
1147	9	903860	35568.00
1148	9	906249	35850.00
1149	9	906206	35850.00
1150	9	906605	36350.59
1151	9	906606	36350.59
1152	9	903027	36606.96
1153	9	903431	36660.00
1154	9	906019	37050.00
1155	9	906602	37540.80
1156	9	905302	37851.84
1157	9	903602	37908.00
1158	9	902048	38064.00
1159	9	890125	39000.00
1160	9	903042	39165.36
1161	9	906229	39468.00
1162	9	903706	40100.40
1163	9	901236	40560.00
1164	9	906917	40560.00
1165	9	904812	40811.40
1166	9	901109	41184.00
1167	9	906912	41496.00
1168	9	904501	41496.00
1169	9	906611	41550.00
1170	9	903826	42120.00
1171	9	904813	42120.00
1172	9	901230	42588.00
1173	9	906230	42750.00
1174	9	906231	42750.00
1175	9	904912	43220.27
1176	9	907105	43524.00
1177	9	903033	44304.00
1178	9	904808	44928.00
1179	9	906304	45240.00
1180	9	903111	46488.00
1181	9	902121	46644.00
1182	9	906422	47112.00
1183	9	906834	47424.00
1184	9	901217	47736.00
1185	9	903021	47892.00
1186	9	903827	47892.00
1187	9	903889	48360.00
1188	9	903406	48984.00
1189	9	901302	49296.00
1190	9	903402	49296.00
1191	9	901206	49608.00
1192	9	906417	49920.00
1193	9	903035	50076.00
1194	9	905206	50700.00
1195	9	904702	50856.00
1196	9	903837	51012.00
1197	9	906215	51636.00
1198	9	905214	52104.00
1199	9	906023	52260.00
1200	9	904706	52306.80
1201	9	907103	53040.00
1202	9	904302	53040.00
1203	9	906205	53201.29
1204	9	901210	53508.00
1205	9	903412	53976.00
1206	9	906207	54150.00
1207	9	906208	54150.00
1208	9	905201	54750.00
1209	9	901232	55350.00
1210	9	906432	55380.00
1211	9	902113	55536.00
1212	9	904405	56316.00
1213	9	904807	56628.00
1214	9	905213	56940.00
1215	9	905705	57408.00
1216	9	903113	57876.00
1217	9	903832	57876.00
1218	9	906212	58500.00
1219	9	903420	59124.00
1220	9	903411	59280.00
1221	9	906247	59400.00
1222	9	906248	59400.00
1223	9	906436	59748.00
1224	9	902011	59850.00
1225	9	904806	60000.00
1226	9	906455	60000.00
1227	9	906624	60060.00
1228	9	906428	60216.00
1229	9	906481	60372.00
1230	9	906482	60372.00
1231	9	903425	60996.00
1232	9	903428	60996.00
1233	9	903030	61620.00
1234	9	903103	61776.00
1235	9	902016	62712.00
1236	9	903419	62712.00
1237	9	906466	62912.12
1238	9	906477	63300.00
1239	9	907015	63492.00
1240	9	906478	63804.00
1241	9	906222	63847.80
1242	9	906604	63874.20
1243	9	904103	63917.88
1244	9	906218	64050.00
1245	9	906220	64050.00
1246	9	904926	64159.68
1247	9	906411	64200.00
1248	9	906423	64272.00
1249	9	907107	64272.00
1250	9	903417	64701.00
1251	9	906318	64950.00
1252	9	904101	65100.00
1253	9	906833	66144.00
1254	9	903034	67548.00
1255	9	904505	67704.00
1256	9	906034	68796.00
1257	9	903401	69108.00
1258	9	906336	69108.00
1259	9	906268	69264.00
1260	9	906413	69450.00
1261	9	906020	70650.00
1262	9	903040	70668.00
1263	9	906036	71136.00
1264	9	903608	72072.00
1265	9	906823	72384.00
1266	9	905736	72384.00
1267	9	903421	72696.00
1268	9	906013	72696.00
1269	9	903031	72696.00
1270	9	903890	73192.08
1271	9	906307	73476.00
1272	9	906904	73632.00
1273	9	904005	74100.00
1274	9	904004	74568.00
1275	9	902007	74724.00
1276	9	903423	75816.00
1277	9	903850	75943.92
1278	9	903070	76128.00
1279	9	898003	76350.00
1280	9	908856	76350.00
1281	9	906301	77064.00
1282	9	906329	77064.00
1283	9	890405	77844.00
1284	9	902217	78780.00
1285	9	906232	79404.00
1286	9	906245	80808.00
1287	9	903432	81120.00
1288	9	906041	82368.00
1289	9	906620	83187.00
1290	9	906126	84150.00
1291	9	906621	84396.00
1292	9	905734	84552.00
1293	9	906246	85488.00
1294	9	905727	85488.00
1295	9	906714	85956.00
1296	9	904705	86112.00
1297	9	906812	86976.63
1298	9	906332	87516.00
1299	9	906024	88296.00
1300	9	906125	88296.00
1301	9	905309	88920.00
1302	9	903701	89544.00
1303	9	903708	89544.00
1304	9	906319	89544.00
1305	9	906407	89700.00
1306	9	905760	90012.00
1307	9	906484	90324.00
1308	9	903853	90480.00
1309	9	904006	91104.00
1310	9	906471	91104.00
1311	9	904711	91800.00
1312	9	903054	91884.00
1313	9	906340	92572.20
1314	9	905303	92820.00
1315	9	905739	92976.00
1316	9	902107	93132.00
1317	9	906853	93132.00
1318	9	906498	94692.00
1319	9	903048	95004.00
1320	9	906626	95004.00
1321	9	903892	95150.64
1322	9	906843	95250.00
1323	9	906431	95472.00
1324	9	906450	97219.20
1325	9	903102	97593.60
1326	9	903601	97593.60
1327	9	904507	97593.60
1328	9	904810	97593.60
1329	9	903065	95985.00
1330	9	904927	97718.40
1331	9	906238	97718.40
1332	9	904901	96096.00
1333	9	905608	96564.00
1334	9	903822	98342.40
1335	9	902010	97032.00
1336	9	903036	98716.80
1337	9	911007	98966.40
1338	9	903008	98966.40
1339	9	903834	97656.00
1340	9	904201	97812.00
1341	9	860205	98124.00
1342	9	904301	98563.92
1343	9	906837	99060.00
1344	9	904202	100838.40
1345	9	902112	101587.20
1346	9	903611	101587.20
1347	9	904802	102710.40
1348	9	905308	102710.40
1349	9	902033	101100.00
1350	9	903610	101244.00
1351	9	906234	101244.00
1352	9	906235	101244.00
1353	9	906258	102960.00
1354	9	906473	101244.00
1355	9	905502	103084.80
1356	9	906810	103306.94
1357	9	908892	103584.00
1358	9	906806	104083.20
1359	9	903066	102668.40
1360	9	901221	102804.00
1361	9	906029	102804.00
1362	9	906030	102804.00
1363	9	906201	103116.00
1364	9	904111	105081.60
1365	9	903053	104208.00
1366	9	906266	104364.00
1367	9	903001	106204.80
1368	9	906474	106204.80
1369	9	902079	106329.60
1370	9	905731	106454.40
1371	9	906203	106704.00
1372	9	903101	104988.00
1373	9	906811	106828.80
1374	9	902021	106953.60
1375	9	902119	105456.00
1376	9	901218	107520.00
1377	9	906813	105768.00
1378	9	903005	107827.20
1379	9	904207	107952.00
1380	9	906842	108201.60
1381	9	904703	108201.60
1382	9	906426	108326.40
1383	9	906267	108451.20
1384	9	906314	108720.00
1385	9	904002	109200.00
1386	9	871121	109574.40
1387	9	906018	108108.00
1388	9	908314	108108.00
1389	9	906429	108420.00
1390	9	902054	110448.00
1391	9	906419	110448.00
1392	9	908350	110448.00
1393	9	904205	108618.05
1394	9	906485	108925.20
1395	9	903013	110822.40
1396	9	903011	109044.00
1397	9	903037	109044.00
1398	9	903025	110947.20
1399	9	906321	109512.00
1400	9	905301	109668.00
1401	9	903023	111820.80
1402	9	903109	111820.80
1403	9	903437	110100.00
1404	9	906480	110448.00
1405	9	906848	110448.00
1406	9	903003	110448.00
1407	9	904506	110604.00
1408	9	904712	112694.40
1409	9	904804	113068.80
1410	9	904811	113068.80
1411	9	906008	111228.00
1412	9	903007	113318.40
1413	9	903894	111702.24
1414	9	906415	111769.20
1415	9	906486	113706.53
1416	9	903106	113568.00
1417	9	901213	114192.00
1418	9	906216	116188.80
1419	9	903705	116400.00
1420	9	904710	114504.00
1421	9	902031	116563.20
1422	9	906472	115128.00
1423	9	903439	115350.00
1424	9	898101	118185.60
1425	9	902037	116220.00
1426	9	902029	118560.00
1427	9	906138	118560.00
1428	9	906009	116844.00
1429	9	898201	119880.00
1430	9	904701	120307.20
1431	9	902035	120360.00
1432	9	902022	120556.80
1433	9	906851	121680.00
1434	9	902019	119850.00
1435	9	903104	122054.40
1436	9	904511	123202.08
1437	9	901212	123302.40
1438	9	905710	124425.60
1439	9	905738	124675.20
1440	9	903017	125673.60
1441	9	906475	125673.60
1442	9	898018	125673.60
1443	9	903433	126048.00
1444	9	906492	126547.20
1445	9	901009	127171.20
1446	9	903051	127171.20
1447	9	902106	127420.80
1448	9	903709	128294.40
1449	9	954626	129168.00
1450	9	905722	129792.00
1451	9	906406	130665.60
1452	9	906214	130915.20
1453	9	903407	131040.00
1454	9	905603	131040.00
1455	9	905701	131040.00
1456	9	906007	131040.00
1457	9	906118	131040.00
1458	9	911011	132412.80
1459	9	906627	132537.60
1460	9	908420	132537.60
1461	9	904605	133536.00
1462	9	906226	133536.00
1463	9	906139	134908.80
1464	9	898004	135840.00
1465	9	904401	137529.60
1466	9	871040	137760.00
1467	9	906410	138278.40
1468	9	905759	138652.80
1469	9	904102	139276.80
1470	9	906213	140025.60
1471	9	904707	140649.60
1472	9	902002	140774.40
1473	9	903440	141772.80
1474	9	905106	142022.40
1475	9	905762	142272.00
1476	9	905401	142521.60
1477	9	903058	142646.40
1478	9	906227	144892.80
1479	9	903435	145142.40
1480	9	904208	146390.40
1481	9	903702	146750.40
1482	9	906105	146889.60
1483	9	908338	148262.40
1484	9	902012	148512.00
1485	9	903004	149011.20
1486	9	906032	151257.60
1487	9	903059	151507.20
1488	9	906259	152380.80
1489	9	906045	152505.60
1490	9	906022	154377.60
1491	9	902020	154560.00
1492	9	906447	155001.60
1493	9	902109	155625.60
1494	9	904805	156998.40
1495	9	906116	157497.60
1496	9	905410	159619.20
1497	9	904713	161241.60
1498	9	905758	161241.60
1499	9	906483	161491.20
1500	9	906017	162240.00
1501	9	904803	163113.60
1502	9	906005	163113.60
1503	9	906110	163113.60
1504	9	906405	163113.60
1505	9	906846	163113.60
1506	9	904714	164860.80
1507	9	906269	165110.40
1508	9	906046	165734.40
1509	9	903062	169729.92
1510	9	902017	170102.40
1511	9	905504	171724.80
1512	9	903424	171974.40
1513	9	905709	172099.20
1514	9	903707	172972.80
1515	9	906622	173347.20
1516	9	905755	173721.60
1517	9	906825	176160.00
1518	9	906841	176841.60
1519	9	903068	178588.80
1520	9	904721	178588.80
1521	9	905761	179088.00
1522	9	906014	179836.80
1523	9	906134	180000.00
1524	9	903032	182208.00
1525	9	908355	182332.80
1526	9	902052	183331.20
1527	9	903434	184704.00
1528	9	904403	185827.20
1529	9	903038	185952.00
1530	9	906011	187324.80
1531	9	904708	188822.40
1532	9	905801	188822.40
1533	9	902003	190320.00
1534	9	902039	193939.20
1535	9	904716	195187.20
1536	9	905202	196560.00
1537	9	902072	196934.40
1538	9	906517	197808.00
1539	9	902023	199929.60
1540	9	901220	201676.80
1541	9	902110	201676.80
1542	9	903107	201676.80
1543	9	906435	201676.80
1544	9	906845	202924.80
1545	9	902059	203424.00
1546	9	908340	208041.60
1547	9	902001	209414.40
1548	9	902056	212534.40
1549	9	906822	213408.00
1550	9	902057	215779.20
1551	9	903704	221640.00
1552	9	908890	222393.60
1553	9	903050	225513.60
1554	9	904303	230755.20
1555	9	903024	238867.20
1556	9	905305	238867.20
1557	9	906416	238867.20
1558	9	904715	241600.32
1559	9	908330	245606.40
1560	9	906312	245980.80
1561	9	908305	247852.80
1562	9	906744	248224.32
1563	9	902061	250224.00
1564	9	902062	250224.00
1565	9	903839	250954.56
1566	9	906107	254217.60
1567	9	906444	254217.60
1568	9	904404	254467.20
1569	9	906854	255715.20
1570	9	903047	258211.20
1571	9	903829	258211.20
1572	9	904720	260083.20
1573	9	906250	263328.00
1574	9	906339	273936.00
1575	9	908441	275184.00
1576	9	905210	276182.40
1577	9	906424	276182.40
1578	9	908858	283171.20
1579	9	906120	285043.20
1580	9	901311	286416.00
1581	9	906333	286416.00
1582	9	938501	286416.00
1583	9	906135	288412.80
1584	9	898221	289036.80
1585	9	901223	290284.80
1586	9	901007	294652.80
1587	9	903064	295276.80
1588	9	903711	295276.80
1589	9	906236	295276.80
1590	9	906801	295276.80
1591	9	905742	295276.80
1592	9	906487	295276.80
1593	9	903043	305040.00
1594	9	903112	313248.00
1595	9	930105	317241.60
1596	9	902058	319737.60
1597	9	906322	320985.60
1598	9	908426	324480.00
1599	9	908332	332592.00
1600	9	905505	338956.80
1601	9	908832	342600.00
1602	9	903612	345321.60
1603	9	905503	351811.20
1604	9	906628	352809.60
1605	9	906048	356928.00
1606	9	906310	356928.00
1607	9	901004	362793.60
1608	9	908316	373152.00
1609	9	906839	376272.00
1610	9	908876	376272.00
1611	9	904206	376272.00
1612	9	904719	377769.60
1613	9	906503	380140.80
1614	9	906401	380515.20
1615	9	906468	380515.20
1616	9	903441	384009.60
1617	9	908324	389126.40
1618	9	906706	395865.60
1619	9	906233	400233.60
1620	9	908807	402840.00
1621	9	906302	404102.40
1622	9	908805	405600.00
1623	9	904709	405724.80
1624	9	908328	413640.00
1625	9	908349	414835.20
1626	9	906818	416083.20
1627	9	906494	418579.20
1628	9	902027	432806.40
1629	9	906738	432806.40
1630	9	908857	432806.40
1631	9	908871	432806.40
1632	9	908862	432806.40
1633	9	902069	439420.80
1634	9	908427	448156.80
1635	9	905416	458390.40
1636	9	908872	461280.00
1637	9	906469	463632.00
1638	9	906514	463632.00
1639	9	903039	474240.00
1640	9	908337	475238.40
1641	9	908873	477609.60
1642	9	908806	492480.00
1643	9	908888	514924.80
1644	9	906136	518668.80
1645	9	908889	518668.80
1646	9	908327	521289.60
1647	9	906509	536640.00
1648	9	906112	550836.00
1649	9	906852	552115.20
1650	9	908875	554112.00
1651	9	906711	558480.00
1652	9	906239	558604.80
1653	9	908866	558604.80
1654	9	908865	559873.60
1655	9	908331	562504.80
1656	9	908868	562504.80
1657	9	906490	565593.60
1658	9	903067	566966.40
1659	9	908335	569826.40
1660	9	908885	571209.60
1661	9	902074	575702.40
1662	9	906623	575827.20
1663	9	906830	577200.00
1664	9	906489	580236.80
1665	9	906527	586310.40
1666	9	908874	600256.80
1667	9	893824	604947.20
1668	9	902075	605976.80
1669	9	908439	605976.80
1670	9	908886	612040.00
1671	9	906857	614328.00
1672	9	908877	614328.00
1673	9	906488	614328.00
1674	9	908855	614328.00
1675	9	906783	616730.40
1676	9	908411	616730.40
1677	9	908329	617988.80
1678	9	904001	623136.80
1679	9	903408	647732.80
1680	9	908309	651965.60
1681	9	908428	656427.20
1682	9	906838	668439.20
1683	9	908418	682624.80
1684	9	906012	683883.20
1685	9	906718	686285.60
1686	9	903301	708479.20
1687	9	908334	730901.60
1688	9	908424	732045.60
1689	9	906052	751836.80
1690	9	908887	752065.60
1691	9	902067	763848.80
1692	9	908356	772085.60
1693	9	902068	779064.00
1694	9	906337	796338.40
1695	9	908320	803888.80
1696	9	903114	808464.80
1697	9	908808	859601.60
1698	9	904402	872071.20
1699	9	904603	874702.40
1700	9	908869	905933.60
1701	9	908870	905933.60
1702	9	906513	917945.60
1703	9	906497	942770.40
1704	9	998703	980408.00
1705	9	902124	987386.40
1706	9	893911	1031544.80
1707	9	908333	1066208.00
1708	9	908810	1072156.80
1709	9	908308	1081537.60
1710	9	906776	1090117.60
1711	9	908811	1094693.60
1712	9	890105	90000.00
\.


--
-- Data for Name: tipos_identificacion; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tipos_identificacion (id, codigo, nombre, estado) FROM stdin;
1	CC	Cédula de Ciudadanía	t
2	TI	Tarjeta de Identidad	t
3	RC	Registro Civil	t
4	CE	Cédula de Extranjería	t
5	PA	Pasaporte	t
6	MS	Menor sin identificación	t
7	AS	Adulto sin identificación	t
8	NIT	NIT	t
\.


--
-- Data for Name: tipos_usuario_paciente; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tipos_usuario_paciente (id, codigo, nombre, estado) FROM stdin;
1	01	Contributivo	t
2	02	Subsidiado	t
3	03	Vinculado	t
4	04	Particular	t
5	05	Otro	t
\.


--
-- Data for Name: usuario_modulos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.usuario_modulos (usuario_id, modulo_id) FROM stdin;
\.


--
-- Data for Name: usuarios; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.usuarios (id, username, nombre, email, password_hash, rol, activo, fecha_creacion, ultimo_acceso) FROM stdin;
1	admin	Administrador	admin@laboratorio.local	scrypt:32768:8:1$Ccng0AgOn5aS04Ib$2a44abf9b8e8f65ca2aab4dd1ed28fa6b5b325352020e2fbc6f97e3622341d43e9cfa847149e92dab75e767109799a2603b2e7d64a869ec3788452f7ca65d3f4	admin	t	2026-07-14 05:38:51.364812	2026-07-22 23:59:39.666213
\.


--
-- Name: atenciones_detalle_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.atenciones_detalle_id_seq', 48, true);


--
-- Name: clientes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.clientes_id_seq', 9, true);


--
-- Name: config_rips_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.config_rips_id_seq', 1, true);


--
-- Name: departamentos_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.departamentos_id_seq', 15, true);


--
-- Name: formas_pago_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.formas_pago_id_seq', 5, true);


--
-- Name: listas_precios_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.listas_precios_id_seq', 9, true);


--
-- Name: listas_precios_items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.listas_precios_items_id_seq', 1712, true);


--
-- Name: modulos_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.modulos_id_seq', 9, true);


--
-- Name: municipios_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.municipios_id_seq', 32, true);


--
-- Name: numeracion_inicial_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.numeracion_inicial_id_seq', 1, true);


--
-- Name: paises_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.paises_id_seq', 249, true);


--
-- Name: personas_atienden_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.personas_atienden_id_seq', 2, true);


--
-- Name: prefacturas_detalle_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.prefacturas_detalle_id_seq', 9, true);


--
-- Name: prefacturas_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.prefacturas_id_seq', 3, true);


--
-- Name: recibos_caja_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.recibos_caja_id_seq', 1, true);


--
-- Name: sexos_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.sexos_id_seq', 3, true);


--
-- Name: tarifas_clientes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tarifas_clientes_id_seq', 1712, true);


--
-- Name: tipos_identificacion_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tipos_identificacion_id_seq', 8, true);


--
-- Name: tipos_usuario_paciente_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tipos_usuario_paciente_id_seq', 5, true);


--
-- Name: usuarios_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.usuarios_id_seq', 1, true);


--
-- Name: atenciones_detalle atenciones_detalle_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.atenciones_detalle
    ADD CONSTRAINT atenciones_detalle_pkey PRIMARY KEY (id);


--
-- Name: atenciones_encabezado atenciones_encabezado_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.atenciones_encabezado
    ADD CONSTRAINT atenciones_encabezado_pkey PRIMARY KEY (nro_consecutivo);


--
-- Name: clientes clientes_codigo_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.clientes
    ADD CONSTRAINT clientes_codigo_key UNIQUE (codigo);


--
-- Name: clientes clientes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.clientes
    ADD CONSTRAINT clientes_pkey PRIMARY KEY (id);


--
-- Name: config_rips config_rips_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.config_rips
    ADD CONSTRAINT config_rips_pkey PRIMARY KEY (id);


--
-- Name: cups cups_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cups
    ADD CONSTRAINT cups_pkey PRIMARY KEY (codigo);


--
-- Name: departamentos departamentos_codigo_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.departamentos
    ADD CONSTRAINT departamentos_codigo_key UNIQUE (codigo);


--
-- Name: departamentos departamentos_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.departamentos
    ADD CONSTRAINT departamentos_pkey PRIMARY KEY (id);


--
-- Name: formas_pago formas_pago_codigo_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.formas_pago
    ADD CONSTRAINT formas_pago_codigo_key UNIQUE (codigo);


--
-- Name: formas_pago formas_pago_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.formas_pago
    ADD CONSTRAINT formas_pago_pkey PRIMARY KEY (id);


--
-- Name: listas_precios listas_precios_codigo_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.listas_precios
    ADD CONSTRAINT listas_precios_codigo_key UNIQUE (codigo);


--
-- Name: listas_precios_items listas_precios_items_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.listas_precios_items
    ADD CONSTRAINT listas_precios_items_pkey PRIMARY KEY (id);


--
-- Name: listas_precios listas_precios_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.listas_precios
    ADD CONSTRAINT listas_precios_pkey PRIMARY KEY (id);


--
-- Name: modulos modulos_codigo_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.modulos
    ADD CONSTRAINT modulos_codigo_key UNIQUE (codigo);


--
-- Name: modulos modulos_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.modulos
    ADD CONSTRAINT modulos_pkey PRIMARY KEY (id);


--
-- Name: municipios municipios_codigo_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.municipios
    ADD CONSTRAINT municipios_codigo_key UNIQUE (codigo);


--
-- Name: municipios municipios_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.municipios
    ADD CONSTRAINT municipios_pkey PRIMARY KEY (id);


--
-- Name: numeracion_inicial numeracion_inicial_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.numeracion_inicial
    ADD CONSTRAINT numeracion_inicial_pkey PRIMARY KEY (id);


--
-- Name: pacientes pacientes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pacientes
    ADD CONSTRAINT pacientes_pkey PRIMARY KEY (identificacion);


--
-- Name: paises paises_codigo_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.paises
    ADD CONSTRAINT paises_codigo_key UNIQUE (codigo);


--
-- Name: paises paises_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.paises
    ADD CONSTRAINT paises_pkey PRIMARY KEY (id);


--
-- Name: personas_atienden personas_atienden_identificacion_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.personas_atienden
    ADD CONSTRAINT personas_atienden_identificacion_key UNIQUE (identificacion);


--
-- Name: personas_atienden personas_atienden_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.personas_atienden
    ADD CONSTRAINT personas_atienden_pkey PRIMARY KEY (id);


--
-- Name: prefacturas_detalle prefacturas_detalle_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.prefacturas_detalle
    ADD CONSTRAINT prefacturas_detalle_pkey PRIMARY KEY (id);


--
-- Name: prefacturas prefacturas_nro_prefactura_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.prefacturas
    ADD CONSTRAINT prefacturas_nro_prefactura_key UNIQUE (nro_prefactura);


--
-- Name: prefacturas prefacturas_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.prefacturas
    ADD CONSTRAINT prefacturas_pkey PRIMARY KEY (id);


--
-- Name: recibos_caja recibos_caja_nro_recibo_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.recibos_caja
    ADD CONSTRAINT recibos_caja_nro_recibo_key UNIQUE (nro_recibo);


--
-- Name: recibos_caja recibos_caja_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.recibos_caja
    ADD CONSTRAINT recibos_caja_pkey PRIMARY KEY (id);


--
-- Name: sexos sexos_codigo_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sexos
    ADD CONSTRAINT sexos_codigo_key UNIQUE (codigo);


--
-- Name: sexos sexos_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sexos
    ADD CONSTRAINT sexos_pkey PRIMARY KEY (id);


--
-- Name: tarifas_clientes tarifas_clientes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tarifas_clientes
    ADD CONSTRAINT tarifas_clientes_pkey PRIMARY KEY (id);


--
-- Name: tipos_identificacion tipos_identificacion_codigo_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tipos_identificacion
    ADD CONSTRAINT tipos_identificacion_codigo_key UNIQUE (codigo);


--
-- Name: tipos_identificacion tipos_identificacion_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tipos_identificacion
    ADD CONSTRAINT tipos_identificacion_pkey PRIMARY KEY (id);


--
-- Name: tipos_usuario_paciente tipos_usuario_paciente_codigo_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tipos_usuario_paciente
    ADD CONSTRAINT tipos_usuario_paciente_codigo_key UNIQUE (codigo);


--
-- Name: tipos_usuario_paciente tipos_usuario_paciente_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tipos_usuario_paciente
    ADD CONSTRAINT tipos_usuario_paciente_pkey PRIMARY KEY (id);


--
-- Name: atenciones_detalle uq_detalle_consec_seq; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.atenciones_detalle
    ADD CONSTRAINT uq_detalle_consec_seq UNIQUE (nro_consecutivo, secuencia);


--
-- Name: listas_precios_items uq_lista_cups; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.listas_precios_items
    ADD CONSTRAINT uq_lista_cups UNIQUE (lista_id, cups_codigo);


--
-- Name: numeracion_inicial uq_numeracion_anio; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.numeracion_inicial
    ADD CONSTRAINT uq_numeracion_anio UNIQUE (anio);


--
-- Name: tarifas_clientes uq_tarifa_cliente_cups; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tarifas_clientes
    ADD CONSTRAINT uq_tarifa_cliente_cups UNIQUE (cliente_id, cups_codigo);


--
-- Name: usuario_modulos usuario_modulos_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuario_modulos
    ADD CONSTRAINT usuario_modulos_pkey PRIMARY KEY (usuario_id, modulo_id);


--
-- Name: usuarios usuarios_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuarios
    ADD CONSTRAINT usuarios_email_key UNIQUE (email);


--
-- Name: usuarios usuarios_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuarios
    ADD CONSTRAINT usuarios_pkey PRIMARY KEY (id);


--
-- Name: usuarios usuarios_username_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuarios
    ADD CONSTRAINT usuarios_username_key UNIQUE (username);


--
-- Name: atenciones_detalle atenciones_detalle_cups_codigo_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.atenciones_detalle
    ADD CONSTRAINT atenciones_detalle_cups_codigo_fkey FOREIGN KEY (cups_codigo) REFERENCES public.cups(codigo);


--
-- Name: atenciones_detalle atenciones_detalle_nro_consecutivo_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.atenciones_detalle
    ADD CONSTRAINT atenciones_detalle_nro_consecutivo_fkey FOREIGN KEY (nro_consecutivo) REFERENCES public.atenciones_encabezado(nro_consecutivo);


--
-- Name: atenciones_encabezado atenciones_encabezado_cliente_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.atenciones_encabezado
    ADD CONSTRAINT atenciones_encabezado_cliente_id_fkey FOREIGN KEY (cliente_id) REFERENCES public.clientes(id);


--
-- Name: atenciones_encabezado atenciones_encabezado_forma_abono_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.atenciones_encabezado
    ADD CONSTRAINT atenciones_encabezado_forma_abono_id_fkey FOREIGN KEY (forma_abono_id) REFERENCES public.formas_pago(id);


--
-- Name: atenciones_encabezado atenciones_encabezado_forma_pago_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.atenciones_encabezado
    ADD CONSTRAINT atenciones_encabezado_forma_pago_id_fkey FOREIGN KEY (forma_pago_id) REFERENCES public.formas_pago(id);


--
-- Name: atenciones_encabezado atenciones_encabezado_paciente_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.atenciones_encabezado
    ADD CONSTRAINT atenciones_encabezado_paciente_id_fkey FOREIGN KEY (paciente_id) REFERENCES public.pacientes(identificacion);


--
-- Name: atenciones_encabezado atenciones_encabezado_persona_atiende_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.atenciones_encabezado
    ADD CONSTRAINT atenciones_encabezado_persona_atiende_id_fkey FOREIGN KEY (persona_atiende_id) REFERENCES public.personas_atienden(id);


--
-- Name: atenciones_encabezado atenciones_encabezado_usuario_ingresa_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.atenciones_encabezado
    ADD CONSTRAINT atenciones_encabezado_usuario_ingresa_id_fkey FOREIGN KEY (usuario_ingresa_id) REFERENCES public.usuarios(id);


--
-- Name: clientes clientes_lista_precio_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.clientes
    ADD CONSTRAINT clientes_lista_precio_id_fkey FOREIGN KEY (lista_precio_id) REFERENCES public.listas_precios(id);


--
-- Name: clientes clientes_municipio_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.clientes
    ADD CONSTRAINT clientes_municipio_id_fkey FOREIGN KEY (municipio_id) REFERENCES public.municipios(id);


--
-- Name: clientes clientes_pais_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.clientes
    ADD CONSTRAINT clientes_pais_id_fkey FOREIGN KEY (pais_id) REFERENCES public.paises(id);


--
-- Name: clientes clientes_usuario_crea_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.clientes
    ADD CONSTRAINT clientes_usuario_crea_id_fkey FOREIGN KEY (usuario_crea_id) REFERENCES public.usuarios(id);


--
-- Name: config_rips config_rips_cups_transporte_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.config_rips
    ADD CONSTRAINT config_rips_cups_transporte_fkey FOREIGN KEY (cups_transporte) REFERENCES public.cups(codigo);


--
-- Name: departamentos departamentos_pais_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.departamentos
    ADD CONSTRAINT departamentos_pais_id_fkey FOREIGN KEY (pais_id) REFERENCES public.paises(id);


--
-- Name: listas_precios_items listas_precios_items_cups_codigo_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.listas_precios_items
    ADD CONSTRAINT listas_precios_items_cups_codigo_fkey FOREIGN KEY (cups_codigo) REFERENCES public.cups(codigo);


--
-- Name: listas_precios_items listas_precios_items_lista_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.listas_precios_items
    ADD CONSTRAINT listas_precios_items_lista_id_fkey FOREIGN KEY (lista_id) REFERENCES public.listas_precios(id);


--
-- Name: modulos modulos_padre_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.modulos
    ADD CONSTRAINT modulos_padre_id_fkey FOREIGN KEY (padre_id) REFERENCES public.modulos(id);


--
-- Name: municipios municipios_departamento_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.municipios
    ADD CONSTRAINT municipios_departamento_id_fkey FOREIGN KEY (departamento_id) REFERENCES public.departamentos(id);


--
-- Name: pacientes pacientes_departamento_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pacientes
    ADD CONSTRAINT pacientes_departamento_id_fkey FOREIGN KEY (departamento_id) REFERENCES public.departamentos(id);


--
-- Name: pacientes pacientes_municipio_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pacientes
    ADD CONSTRAINT pacientes_municipio_id_fkey FOREIGN KEY (municipio_id) REFERENCES public.municipios(id);


--
-- Name: pacientes pacientes_pais_nacimiento_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pacientes
    ADD CONSTRAINT pacientes_pais_nacimiento_id_fkey FOREIGN KEY (pais_nacimiento_id) REFERENCES public.paises(id);


--
-- Name: pacientes pacientes_pais_residencia_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pacientes
    ADD CONSTRAINT pacientes_pais_residencia_id_fkey FOREIGN KEY (pais_residencia_id) REFERENCES public.paises(id);


--
-- Name: pacientes pacientes_sexo_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pacientes
    ADD CONSTRAINT pacientes_sexo_id_fkey FOREIGN KEY (sexo_id) REFERENCES public.sexos(id);


--
-- Name: pacientes pacientes_tipo_id_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pacientes
    ADD CONSTRAINT pacientes_tipo_id_id_fkey FOREIGN KEY (tipo_id_id) REFERENCES public.tipos_identificacion(id);


--
-- Name: pacientes pacientes_tipo_usuario_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pacientes
    ADD CONSTRAINT pacientes_tipo_usuario_id_fkey FOREIGN KEY (tipo_usuario_id) REFERENCES public.tipos_usuario_paciente(id);


--
-- Name: pacientes pacientes_usuario_crea_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pacientes
    ADD CONSTRAINT pacientes_usuario_crea_id_fkey FOREIGN KEY (usuario_crea_id) REFERENCES public.usuarios(id);


--
-- Name: prefacturas prefacturas_cliente_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.prefacturas
    ADD CONSTRAINT prefacturas_cliente_id_fkey FOREIGN KEY (cliente_id) REFERENCES public.clientes(id);


--
-- Name: prefacturas_detalle prefacturas_detalle_nro_consecutivo_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.prefacturas_detalle
    ADD CONSTRAINT prefacturas_detalle_nro_consecutivo_fkey FOREIGN KEY (nro_consecutivo) REFERENCES public.atenciones_encabezado(nro_consecutivo);


--
-- Name: prefacturas_detalle prefacturas_detalle_prefactura_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.prefacturas_detalle
    ADD CONSTRAINT prefacturas_detalle_prefactura_id_fkey FOREIGN KEY (prefactura_id) REFERENCES public.prefacturas(id);


--
-- Name: prefacturas prefacturas_usuario_genera_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.prefacturas
    ADD CONSTRAINT prefacturas_usuario_genera_id_fkey FOREIGN KEY (usuario_genera_id) REFERENCES public.usuarios(id);


--
-- Name: recibos_caja recibos_caja_cliente_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.recibos_caja
    ADD CONSTRAINT recibos_caja_cliente_id_fkey FOREIGN KEY (cliente_id) REFERENCES public.clientes(id);


--
-- Name: recibos_caja recibos_caja_forma_pago_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.recibos_caja
    ADD CONSTRAINT recibos_caja_forma_pago_id_fkey FOREIGN KEY (forma_pago_id) REFERENCES public.formas_pago(id);


--
-- Name: recibos_caja recibos_caja_prefactura_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.recibos_caja
    ADD CONSTRAINT recibos_caja_prefactura_id_fkey FOREIGN KEY (prefactura_id) REFERENCES public.prefacturas(id);


--
-- Name: recibos_caja recibos_caja_usuario_registra_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.recibos_caja
    ADD CONSTRAINT recibos_caja_usuario_registra_id_fkey FOREIGN KEY (usuario_registra_id) REFERENCES public.usuarios(id);


--
-- Name: tarifas_clientes tarifas_clientes_cliente_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tarifas_clientes
    ADD CONSTRAINT tarifas_clientes_cliente_id_fkey FOREIGN KEY (cliente_id) REFERENCES public.clientes(id);


--
-- Name: tarifas_clientes tarifas_clientes_cups_codigo_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tarifas_clientes
    ADD CONSTRAINT tarifas_clientes_cups_codigo_fkey FOREIGN KEY (cups_codigo) REFERENCES public.cups(codigo);


--
-- Name: usuario_modulos usuario_modulos_modulo_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuario_modulos
    ADD CONSTRAINT usuario_modulos_modulo_id_fkey FOREIGN KEY (modulo_id) REFERENCES public.modulos(id);


--
-- Name: usuario_modulos usuario_modulos_usuario_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuario_modulos
    ADD CONSTRAINT usuario_modulos_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES public.usuarios(id);


--
-- PostgreSQL database dump complete
--

\unrestrict gype6dx2WxRmN1sRIeRJLdfFsBtc3vkbchZZ7L0gVI9FX5HiTZ8fANOIls7s8cb

