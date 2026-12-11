-- LacakIn Consolidated Schema and Security Hardening (PostgreSQL 16)

--
-- PostgreSQL database dump
--



-- Dumped from database version 16.15
-- Dumped by pg_dump version 16.15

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

--
-- Name: postgres_fdw; Type: EXTENSION; Schema: -; Owner: -
--




--
-- Name: EXTENSION postgres_fdw; Type: COMMENT; Schema: -; Owner: -
--




--
-- Name: audit_log_immutable(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.audit_log_immutable() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
  RAISE EXCEPTION 'audit_log bersifat append-only dan tidak dapat diubah atau dihapus';
END;
$$;


--
-- Name: fn_auto_route_event_shard(); Type: FUNCTION; Schema: public; Owner: -
--




--
-- Name: fn_auto_route_shipment_shard(); Type: FUNCTION; Schema: public; Owner: -
--




--
-- Name: shard_node_1; Type: SERVER; Schema: -; Owner: -
--




--
-- Name: USER MAPPING public SERVER shard_node_1; Type: USER MAPPING; Schema: -; Owner: -
--




--
-- Name: shard_node_2; Type: SERVER; Schema: -; Owner: -
--




--
-- Name: USER MAPPING public SERVER shard_node_2; Type: USER MAPPING; Schema: -; Owner: -
--




--
-- Name: shard_node_3; Type: SERVER; Schema: -; Owner: -
--




--
-- Name: USER MAPPING public SERVER shard_node_3; Type: USER MAPPING; Schema: -; Owner: -
--




SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: allowed_transitions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.allowed_transitions (
    from_status text NOT NULL,
    to_status text NOT NULL,
    allowed_roles text[] NOT NULL,
    requires_proof boolean DEFAULT false NOT NULL
);


--
-- Name: audit_log; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.audit_log (
    id bigint NOT NULL,
    actor_id integer,
    action text NOT NULL,
    target_type text NOT NULL,
    target_id text NOT NULL,
    before_data jsonb,
    after_data jsonb,
    request_id text,
    ip_address text,
    created_at timestamp with time zone DEFAULT clock_timestamp() NOT NULL
);


--
-- Name: audit_log_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.audit_log_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: audit_log_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.audit_log_id_seq OWNED BY public.audit_log.id;


--
-- Name: cities; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.cities (
    id integer NOT NULL,
    province_id smallint NOT NULL,
    zone_id smallint NOT NULL,
    code text NOT NULL,
    name text NOT NULL,
    type text NOT NULL,
    CONSTRAINT cities_type_check CHECK ((type = ANY (ARRAY['KABUPATEN'::text, 'KOTA'::text])))
);


--
-- Name: cities_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.cities_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: cities_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.cities_id_seq OWNED BY public.cities.id;


--
-- Name: districts; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.districts (
    id integer NOT NULL,
    city_id integer NOT NULL,
    code text NOT NULL,
    name text NOT NULL
);


--
-- Name: districts_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.districts_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: districts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.districts_id_seq OWNED BY public.districts.id;


--
-- Name: emp_seq_adm; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.emp_seq_adm
    START WITH 100
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: emp_seq_kur; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.emp_seq_kur
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: emp_seq_opr; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.emp_seq_opr
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: emp_seq_spv; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.emp_seq_spv
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: hub_coverage; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.hub_coverage (
    city_id integer NOT NULL,
    hub_id integer NOT NULL
);


--
-- Name: hubs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.hubs (
    id integer NOT NULL,
    code text NOT NULL,
    name text NOT NULL,
    kind text NOT NULL,
    city_id integer NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    CONSTRAINT hubs_kind_check CHECK ((kind = ANY (ARRAY['GUDANG_UTAMA'::text, 'HUB_REGIONAL'::text, 'HUB_TRANSIT'::text, 'TERMINAL_KARGO'::text, 'LOKET'::text, 'LASTMILE'::text])))
);


--
-- Name: hubs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.hubs_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: hubs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.hubs_id_seq OWNED BY public.hubs.id;


--
-- Name: idempotency_keys; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.idempotency_keys (
    key text NOT NULL,
    user_id integer,
    endpoint text NOT NULL,
    request_hash text NOT NULL,
    status_code smallint NOT NULL,
    response_json jsonb NOT NULL,
    created_at timestamp with time zone DEFAULT clock_timestamp() NOT NULL,
    expires_at timestamp with time zone DEFAULT (clock_timestamp() + '24:00:00'::interval) NOT NULL
);


--
-- Name: proofs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.proofs (
    id bigint NOT NULL,
    shipment_code text NOT NULL,
    event_id bigint,
    object_key text NOT NULL,
    sha256 text NOT NULL,
    mime_type text NOT NULL,
    size_bytes integer NOT NULL,
    uploaded_by integer,
    taken_at timestamp with time zone DEFAULT clock_timestamp() NOT NULL,
    created_at timestamp with time zone DEFAULT clock_timestamp() NOT NULL,
    deleted_at timestamp with time zone,
    CONSTRAINT proofs_size_bytes_check CHECK (((size_bytes > 0) AND (size_bytes <= 5242880)))
);


--
-- Name: proofs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.proofs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: proofs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.proofs_id_seq OWNED BY public.proofs.id;


--
-- Name: provinces; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.provinces (
    id smallint NOT NULL,
    code text NOT NULL,
    name text NOT NULL
);


--
-- Name: services; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.services (
    code text NOT NULL,
    name text NOT NULL,
    volumetric_divisor integer NOT NULL,
    insurance_rate numeric(6,4) NOT NULL,
    max_weight_kg integer NOT NULL
);


--
-- Name: shipment_statuses; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.shipment_statuses (
    code text NOT NULL,
    label text NOT NULL,
    sort_order smallint NOT NULL,
    is_terminal boolean DEFAULT false NOT NULL
);


--
-- Name: shipments; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.shipments (
    code text NOT NULL,
    current_status text NOT NULL,
    current_location text NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    sender_name text,
    sender_phone text,
    sender_address text,
    origin_city_id integer,
    origin_hub_id integer,
    receiver_name text,
    receiver_phone text,
    receiver_address text,
    dest_city_id integer,
    dest_hub_id integer,
    service_code text,
    weight_kg numeric(8,2) DEFAULT 1.00,
    length_cm numeric(8,2) DEFAULT 0,
    width_cm numeric(8,2) DEFAULT 0,
    height_cm numeric(8,2) DEFAULT 0,
    chargeable_weight_kg integer DEFAULT 1,
    declared_value integer DEFAULT 0 NOT NULL,
    shipping_cost integer DEFAULT 0 NOT NULL,
    insurance_cost integer DEFAULT 0 NOT NULL,
    total_cost integer DEFAULT 0 NOT NULL,
    payment_status text DEFAULT 'UNPAID'::text NOT NULL,
    channel text DEFAULT 'LOKET'::text NOT NULL,
    created_by integer,
    created_at timestamp with time zone DEFAULT clock_timestamp() NOT NULL,
    version integer DEFAULT 1 NOT NULL,
    deleted_at timestamp with time zone,
    deleted_by integer,
    origin_district_id integer,
    origin_village_id integer,
    origin_rt character varying(5),
    origin_rw character varying(5),
    origin_postal_code character varying(10),
    dest_district_id integer,
    dest_village_id integer,
    dest_rt character varying(5),
    dest_rw character varying(5),
    dest_postal_code character varying(10),
    package_type text DEFAULT 'Umum'::text NOT NULL,
    CONSTRAINT chk_shipments_channel CHECK ((channel = ANY (ARRAY['ONLINE'::text, 'LOKET'::text, 'API'::text]))),
    CONSTRAINT chk_shipments_package_type CHECK ((package_type = ANY (ARRAY['Umum'::text, 'Dokumen'::text, 'Elektronik'::text, 'Pakaian'::text, 'Makanan'::text, 'Pecah Belah'::text]))),
    CONSTRAINT chk_shipments_payment_status CHECK ((payment_status = ANY (ARRAY['UNPAID'::text, 'PAID'::text, 'COD'::text, 'REFUNDED'::text])))
);


--
-- Name: public_tracking_view; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.public_tracking_view AS
 SELECT s.code,
    s.current_status,
    ss.label AS status_label,
    s.current_location,
    s.service_code,
    sv.name AS service_name,
    oc.name AS origin_city,
    dc.name AS dest_city,
    s.updated_at,
    s.package_type
   FROM ((((public.shipments s
     JOIN public.shipment_statuses ss ON ((ss.code = s.current_status)))
     LEFT JOIN public.services sv ON ((sv.code = s.service_code)))
     LEFT JOIN public.cities oc ON ((oc.id = s.origin_city_id)))
     LEFT JOIN public.cities dc ON ((dc.id = s.dest_city_id)))
  WHERE (s.deleted_at IS NULL);


--
-- Name: resi_counters; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.resi_counters (
    hub_code text NOT NULL,
    resi_date date NOT NULL,
    last_seq integer DEFAULT 0 NOT NULL
);


--
-- Name: shipment_assignments; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.shipment_assignments (
    id bigint NOT NULL,
    shipment_code text NOT NULL,
    courier_id integer NOT NULL,
    hub_id integer,
    assigned_by integer,
    assigned_at timestamp with time zone DEFAULT clock_timestamp() NOT NULL,
    unassigned_at timestamp with time zone,
    is_active boolean DEFAULT true NOT NULL
);


--
-- Name: shipment_assignments_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.shipment_assignments_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: shipment_assignments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.shipment_assignments_id_seq OWNED BY public.shipment_assignments.id;


--
-- Name: system_settings; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.system_settings (
    key text NOT NULL,
    enabled boolean DEFAULT true NOT NULL,
    label text NOT NULL,
    description text NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: tariffs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.tariffs (
    origin_zone_id smallint NOT NULL,
    dest_zone_id smallint NOT NULL,
    service_code text NOT NULL,
    base_price integer NOT NULL,
    per_kg integer NOT NULL,
    eta_min_days smallint NOT NULL,
    eta_max_days smallint NOT NULL
);


--
-- Name: tracking_events; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.tracking_events (
    id bigint NOT NULL,
    shipment_code text NOT NULL,
    status text NOT NULL,
    location text NOT NULL,
    recorded_at timestamp with time zone DEFAULT clock_timestamp() NOT NULL,
    actor_id integer,
    hub_id integer,
    occurred_at timestamp with time zone DEFAULT clock_timestamp() NOT NULL,
    proof_status text DEFAULT 'NONE'::text NOT NULL,
    notes text,
    CONSTRAINT chk_events_proof_status CHECK ((proof_status = ANY (ARRAY['NONE'::text, 'PENDING'::text, 'VERIFIED'::text])))
);


--
-- Name: tracking_events_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.tracking_events_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: tracking_events_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.tracking_events_id_seq OWNED BY public.tracking_events.id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.users (
    id integer NOT NULL,
    employee_code text NOT NULL,
    username text NOT NULL,
    password_hash text NOT NULL,
    full_name text NOT NULL,
    nik text NOT NULL,
    phone text,
    email text,
    station text,
    role text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    avatar_url text,
    hub_id integer,
    token_version integer DEFAULT 1 NOT NULL,
    failed_attempts integer DEFAULT 0 NOT NULL,
    locked_until timestamp with time zone,
    city_id integer,
    district_id integer,
    village_id integer,
    street_address text,
    rt character varying(5),
    rw character varying(5),
    postal_code character varying(10),
    vehicle_type text,
    vehicle_model_id integer,
    vehicle_year smallint,
    plate_number text,
    sim_number text,
    doc_ktp_url text,
    doc_sim_url text,
    doc_stnk_url text,
    doc_selfie_url text,
    review_status text DEFAULT 'pending'::text NOT NULL,
    review_note text,
    reviewed_by integer,
    reviewed_at timestamp with time zone,
    birth_place text,
    birth_date date,
    gender text,
    address_domicile text,
    department text,
    job_title text,
    employment_status text DEFAULT 'PKWTT'::text NOT NULL,
    join_date date,
    contract_end_date date,
    education_last text,
    emergency_contact_name text,
    emergency_contact_relation text,
    emergency_contact_phone text,
    npwp text,
    bpjs_kes text,
    bpjs_tk text,
    bank_name text,
    bank_account text,
    bank_holder text,
    doc_ijazah_url text,
    doc_skck_url text,
    doc_contract_url text,
    doc_bank_book_url text,
    CONSTRAINT chk_users_emp_status CHECK ((employment_status = ANY (ARRAY['PKWTT'::text, 'PKWT'::text, 'MAGANG'::text]))),
    CONSTRAINT chk_users_gender CHECK (((gender IS NULL) OR (gender = ANY (ARRAY['L'::text, 'P'::text])))),
    CONSTRAINT chk_users_review_status CHECK ((review_status = ANY (ARRAY['pending'::text, 'approved'::text, 'revision'::text, 'rejected'::text]))),
    CONSTRAINT users_role_check CHECK ((role = ANY (ARRAY['superadmin'::text, 'admin'::text, 'supervisor'::text, 'operator'::text, 'kurir'::text])))
);


--
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- Name: vehicle_models; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.vehicle_models (
    id integer NOT NULL,
    vehicle_type text NOT NULL,
    brand text NOT NULL,
    model text NOT NULL,
    min_year smallint DEFAULT 2016 NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    CONSTRAINT vehicle_models_vehicle_type_check CHECK ((vehicle_type = ANY (ARRAY['Sepeda Motor'::text, 'Mobil Van / Blind Van'::text, 'Pick Up / Box'::text])))
);


--
-- Name: vehicle_models_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.vehicle_models_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: vehicle_models_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.vehicle_models_id_seq OWNED BY public.vehicle_models.id;


--
-- Name: villages; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.villages (
    id integer NOT NULL,
    district_id integer NOT NULL,
    code text NOT NULL,
    name text NOT NULL,
    type text DEFAULT 'DESA'::text NOT NULL,
    postal_code text,
    CONSTRAINT villages_type_check CHECK ((type = ANY (ARRAY['KELURAHAN'::text, 'DESA'::text])))
);


--
-- Name: villages_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.villages_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: villages_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.villages_id_seq OWNED BY public.villages.id;


--
-- Name: zones; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.zones (
    id smallint NOT NULL,
    code text NOT NULL,
    name text NOT NULL,
    description text
);


--
-- Name: audit_log id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.audit_log ALTER COLUMN id SET DEFAULT nextval('public.audit_log_id_seq'::regclass);


--
-- Name: cities id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cities ALTER COLUMN id SET DEFAULT nextval('public.cities_id_seq'::regclass);


--
-- Name: districts id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.districts ALTER COLUMN id SET DEFAULT nextval('public.districts_id_seq'::regclass);


--
-- Name: hubs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.hubs ALTER COLUMN id SET DEFAULT nextval('public.hubs_id_seq'::regclass);


--
-- Name: proofs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.proofs ALTER COLUMN id SET DEFAULT nextval('public.proofs_id_seq'::regclass);


--
-- Name: shipment_assignments id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shipment_assignments ALTER COLUMN id SET DEFAULT nextval('public.shipment_assignments_id_seq'::regclass);


--
-- Name: tracking_events id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tracking_events ALTER COLUMN id SET DEFAULT nextval('public.tracking_events_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Name: vehicle_models id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.vehicle_models ALTER COLUMN id SET DEFAULT nextval('public.vehicle_models_id_seq'::regclass);


--
-- Name: villages id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.villages ALTER COLUMN id SET DEFAULT nextval('public.villages_id_seq'::regclass);


--
-- Name: allowed_transitions allowed_transitions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.allowed_transitions
    ADD CONSTRAINT allowed_transitions_pkey PRIMARY KEY (from_status, to_status);


--
-- Name: audit_log audit_log_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.audit_log
    ADD CONSTRAINT audit_log_pkey PRIMARY KEY (id);


--
-- Name: cities cities_code_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cities
    ADD CONSTRAINT cities_code_key UNIQUE (code);


--
-- Name: cities cities_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cities
    ADD CONSTRAINT cities_pkey PRIMARY KEY (id);


--
-- Name: districts districts_code_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.districts
    ADD CONSTRAINT districts_code_key UNIQUE (code);


--
-- Name: districts districts_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.districts
    ADD CONSTRAINT districts_pkey PRIMARY KEY (id);


--
-- Name: hub_coverage hub_coverage_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.hub_coverage
    ADD CONSTRAINT hub_coverage_pkey PRIMARY KEY (city_id);


--
-- Name: hubs hubs_code_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.hubs
    ADD CONSTRAINT hubs_code_key UNIQUE (code);


--
-- Name: hubs hubs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.hubs
    ADD CONSTRAINT hubs_pkey PRIMARY KEY (id);


--
-- Name: idempotency_keys idempotency_keys_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.idempotency_keys
    ADD CONSTRAINT idempotency_keys_pkey PRIMARY KEY (key);


--
-- Name: proofs proofs_object_key_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.proofs
    ADD CONSTRAINT proofs_object_key_key UNIQUE (object_key);


--
-- Name: proofs proofs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.proofs
    ADD CONSTRAINT proofs_pkey PRIMARY KEY (id);


--
-- Name: provinces provinces_code_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.provinces
    ADD CONSTRAINT provinces_code_key UNIQUE (code);


--
-- Name: provinces provinces_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.provinces
    ADD CONSTRAINT provinces_pkey PRIMARY KEY (id);


--
-- Name: resi_counters resi_counters_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resi_counters
    ADD CONSTRAINT resi_counters_pkey PRIMARY KEY (hub_code, resi_date);


--
-- Name: services services_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.services
    ADD CONSTRAINT services_pkey PRIMARY KEY (code);


--
-- Name: shipment_assignments shipment_assignments_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shipment_assignments
    ADD CONSTRAINT shipment_assignments_pkey PRIMARY KEY (id);


--
-- Name: shipment_statuses shipment_statuses_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shipment_statuses
    ADD CONSTRAINT shipment_statuses_pkey PRIMARY KEY (code);


--
-- Name: shipments shipments_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shipments
    ADD CONSTRAINT shipments_pkey PRIMARY KEY (code);


--
-- Name: system_settings system_settings_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.system_settings
    ADD CONSTRAINT system_settings_pkey PRIMARY KEY (key);


--
-- Name: tariffs tariffs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tariffs
    ADD CONSTRAINT tariffs_pkey PRIMARY KEY (origin_zone_id, dest_zone_id, service_code);


--
-- Name: tracking_events tracking_events_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tracking_events
    ADD CONSTRAINT tracking_events_pkey PRIMARY KEY (id);


--
-- Name: users users_employee_code_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_employee_code_key UNIQUE (employee_code);


--
-- Name: users users_nik_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_nik_key UNIQUE (nik);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- Name: vehicle_models vehicle_models_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.vehicle_models
    ADD CONSTRAINT vehicle_models_pkey PRIMARY KEY (id);


--
-- Name: vehicle_models vehicle_models_vehicle_type_brand_model_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.vehicle_models
    ADD CONSTRAINT vehicle_models_vehicle_type_brand_model_key UNIQUE (vehicle_type, brand, model);


--
-- Name: villages villages_code_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.villages
    ADD CONSTRAINT villages_code_key UNIQUE (code);


--
-- Name: villages villages_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.villages
    ADD CONSTRAINT villages_pkey PRIMARY KEY (id);


--
-- Name: zones zones_code_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.zones
    ADD CONSTRAINT zones_code_key UNIQUE (code);


--
-- Name: zones zones_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.zones
    ADD CONSTRAINT zones_pkey PRIMARY KEY (id);


--
-- Name: idx_assignments_active_shipment; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX idx_assignments_active_shipment ON public.shipment_assignments USING btree (shipment_code) WHERE (is_active = true);


--
-- Name: idx_assignments_courier; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_assignments_courier ON public.shipment_assignments USING btree (courier_id) WHERE (is_active = true);


--
-- Name: idx_audit_created; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_audit_created ON public.audit_log USING btree (created_at DESC);


--
-- Name: idx_audit_target; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_audit_target ON public.audit_log USING btree (target_type, target_id);


--
-- Name: idx_cities_zone; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_cities_zone ON public.cities USING btree (zone_id);


--
-- Name: idx_districts_city; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_districts_city ON public.districts USING btree (city_id);


--
-- Name: idx_events_actor; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_events_actor ON public.tracking_events USING btree (actor_id);


--
-- Name: idx_events_shipment; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_events_shipment ON public.tracking_events USING btree (shipment_code, recorded_at DESC);


--
-- Name: idx_events_shipment_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_events_shipment_id ON public.tracking_events USING btree (shipment_code, id DESC);


--
-- Name: idx_events_time; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_events_time ON public.tracking_events USING btree (recorded_at DESC);


--
-- Name: idx_hubs_city; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_hubs_city ON public.hubs USING btree (city_id);


--
-- Name: idx_hubs_kind; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_hubs_kind ON public.hubs USING btree (kind);


--
-- Name: idx_idempotency_expires; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_idempotency_expires ON public.idempotency_keys USING btree (expires_at);


--
-- Name: idx_proofs_event; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_proofs_event ON public.proofs USING btree (event_id) WHERE (deleted_at IS NULL);


--
-- Name: idx_proofs_shipment; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_proofs_shipment ON public.proofs USING btree (shipment_code, created_at DESC) WHERE (deleted_at IS NULL);


--
-- Name: idx_shipment_assignments_hub; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_shipment_assignments_hub ON public.shipment_assignments USING btree (hub_id);


--
-- Name: idx_shipments_dest_hub; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_shipments_dest_hub ON public.shipments USING btree (dest_hub_id) WHERE (deleted_at IS NULL);


--
-- Name: idx_shipments_origin_hub; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_shipments_origin_hub ON public.shipments USING btree (origin_hub_id);


--
-- Name: idx_shipments_status_updated; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_shipments_status_updated ON public.shipments USING btree (current_status, updated_at DESC, code DESC) WHERE (deleted_at IS NULL);


--
-- Name: idx_shipments_updated_code; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_shipments_updated_code ON public.shipments USING btree (updated_at DESC, code DESC) WHERE (deleted_at IS NULL);


--
-- Name: idx_tracking_events_hub; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_tracking_events_hub ON public.tracking_events USING btree (hub_id);


--
-- Name: idx_users_employee_code; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX idx_users_employee_code ON public.users USING btree (employee_code);


--
-- Name: idx_users_hub_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_users_hub_id ON public.users USING btree (hub_id);


--
-- Name: idx_users_lower_email; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX idx_users_lower_email ON public.users USING btree (lower(email)) WHERE (email IS NOT NULL);


--
-- Name: idx_users_lower_username; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX idx_users_lower_username ON public.users USING btree (lower(username));


--
-- Name: idx_users_nik; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX idx_users_nik ON public.users USING btree (nik);


--
-- Name: idx_users_upper_emp_code; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_users_upper_emp_code ON public.users USING btree (upper(employee_code));


--
-- Name: idx_vehicle_models_type; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_vehicle_models_type ON public.vehicle_models USING btree (vehicle_type);


--
-- Name: idx_villages_district; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_villages_district ON public.villages USING btree (district_id);


--
-- Name: idx_villages_postal; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_villages_postal ON public.villages USING btree (postal_code);


--
-- Name: audit_log trg_audit_immutable; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_audit_immutable BEFORE DELETE OR UPDATE ON public.audit_log FOR EACH ROW EXECUTE FUNCTION public.audit_log_immutable();


--
-- Name: tracking_events trg_auto_shard_events; Type: TRIGGER; Schema: public; Owner: -
--




--
-- Name: shipments trg_auto_shard_shipments; Type: TRIGGER; Schema: public; Owner: -
--




--
-- Name: allowed_transitions allowed_transitions_from_status_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.allowed_transitions
    ADD CONSTRAINT allowed_transitions_from_status_fkey FOREIGN KEY (from_status) REFERENCES public.shipment_statuses(code);


--
-- Name: allowed_transitions allowed_transitions_to_status_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.allowed_transitions
    ADD CONSTRAINT allowed_transitions_to_status_fkey FOREIGN KEY (to_status) REFERENCES public.shipment_statuses(code);


--
-- Name: audit_log audit_log_actor_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.audit_log
    ADD CONSTRAINT audit_log_actor_id_fkey FOREIGN KEY (actor_id) REFERENCES public.users(id);


--
-- Name: cities cities_province_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cities
    ADD CONSTRAINT cities_province_id_fkey FOREIGN KEY (province_id) REFERENCES public.provinces(id);


--
-- Name: cities cities_zone_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cities
    ADD CONSTRAINT cities_zone_id_fkey FOREIGN KEY (zone_id) REFERENCES public.zones(id);


--
-- Name: districts districts_city_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.districts
    ADD CONSTRAINT districts_city_id_fkey FOREIGN KEY (city_id) REFERENCES public.cities(id) ON DELETE CASCADE;


--
-- Name: tracking_events fk_events_status; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tracking_events
    ADD CONSTRAINT fk_events_status FOREIGN KEY (status) REFERENCES public.shipment_statuses(code);


--
-- Name: shipments fk_shipments_status; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shipments
    ADD CONSTRAINT fk_shipments_status FOREIGN KEY (current_status) REFERENCES public.shipment_statuses(code);


--
-- Name: hub_coverage hub_coverage_city_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.hub_coverage
    ADD CONSTRAINT hub_coverage_city_id_fkey FOREIGN KEY (city_id) REFERENCES public.cities(id);


--
-- Name: hub_coverage hub_coverage_hub_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.hub_coverage
    ADD CONSTRAINT hub_coverage_hub_id_fkey FOREIGN KEY (hub_id) REFERENCES public.hubs(id);


--
-- Name: hubs hubs_city_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.hubs
    ADD CONSTRAINT hubs_city_id_fkey FOREIGN KEY (city_id) REFERENCES public.cities(id);


--
-- Name: idempotency_keys idempotency_keys_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.idempotency_keys
    ADD CONSTRAINT idempotency_keys_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- Name: proofs proofs_event_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.proofs
    ADD CONSTRAINT proofs_event_id_fkey FOREIGN KEY (event_id) REFERENCES public.tracking_events(id);


--
-- Name: proofs proofs_shipment_code_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.proofs
    ADD CONSTRAINT proofs_shipment_code_fkey FOREIGN KEY (shipment_code) REFERENCES public.shipments(code);


--
-- Name: proofs proofs_uploaded_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.proofs
    ADD CONSTRAINT proofs_uploaded_by_fkey FOREIGN KEY (uploaded_by) REFERENCES public.users(id);


--
-- Name: shipment_assignments shipment_assignments_assigned_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shipment_assignments
    ADD CONSTRAINT shipment_assignments_assigned_by_fkey FOREIGN KEY (assigned_by) REFERENCES public.users(id);


--
-- Name: shipment_assignments shipment_assignments_courier_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shipment_assignments
    ADD CONSTRAINT shipment_assignments_courier_id_fkey FOREIGN KEY (courier_id) REFERENCES public.users(id);


--
-- Name: shipment_assignments shipment_assignments_hub_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shipment_assignments
    ADD CONSTRAINT shipment_assignments_hub_id_fkey FOREIGN KEY (hub_id) REFERENCES public.hubs(id);


--
-- Name: shipment_assignments shipment_assignments_shipment_code_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shipment_assignments
    ADD CONSTRAINT shipment_assignments_shipment_code_fkey FOREIGN KEY (shipment_code) REFERENCES public.shipments(code);


--
-- Name: shipments shipments_created_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shipments
    ADD CONSTRAINT shipments_created_by_fkey FOREIGN KEY (created_by) REFERENCES public.users(id);


--
-- Name: shipments shipments_deleted_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shipments
    ADD CONSTRAINT shipments_deleted_by_fkey FOREIGN KEY (deleted_by) REFERENCES public.users(id);


--
-- Name: shipments shipments_dest_city_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shipments
    ADD CONSTRAINT shipments_dest_city_id_fkey FOREIGN KEY (dest_city_id) REFERENCES public.cities(id);


--
-- Name: shipments shipments_dest_district_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shipments
    ADD CONSTRAINT shipments_dest_district_id_fkey FOREIGN KEY (dest_district_id) REFERENCES public.districts(id);


--
-- Name: shipments shipments_dest_hub_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shipments
    ADD CONSTRAINT shipments_dest_hub_id_fkey FOREIGN KEY (dest_hub_id) REFERENCES public.hubs(id);


--
-- Name: shipments shipments_dest_village_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shipments
    ADD CONSTRAINT shipments_dest_village_id_fkey FOREIGN KEY (dest_village_id) REFERENCES public.villages(id);


--
-- Name: shipments shipments_origin_city_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shipments
    ADD CONSTRAINT shipments_origin_city_id_fkey FOREIGN KEY (origin_city_id) REFERENCES public.cities(id);


--
-- Name: shipments shipments_origin_district_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shipments
    ADD CONSTRAINT shipments_origin_district_id_fkey FOREIGN KEY (origin_district_id) REFERENCES public.districts(id);


--
-- Name: shipments shipments_origin_hub_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shipments
    ADD CONSTRAINT shipments_origin_hub_id_fkey FOREIGN KEY (origin_hub_id) REFERENCES public.hubs(id);


--
-- Name: shipments shipments_origin_village_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shipments
    ADD CONSTRAINT shipments_origin_village_id_fkey FOREIGN KEY (origin_village_id) REFERENCES public.villages(id);


--
-- Name: shipments shipments_service_code_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shipments
    ADD CONSTRAINT shipments_service_code_fkey FOREIGN KEY (service_code) REFERENCES public.services(code);


--
-- Name: tariffs tariffs_dest_zone_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tariffs
    ADD CONSTRAINT tariffs_dest_zone_id_fkey FOREIGN KEY (dest_zone_id) REFERENCES public.zones(id);


--
-- Name: tariffs tariffs_origin_zone_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tariffs
    ADD CONSTRAINT tariffs_origin_zone_id_fkey FOREIGN KEY (origin_zone_id) REFERENCES public.zones(id);


--
-- Name: tariffs tariffs_service_code_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tariffs
    ADD CONSTRAINT tariffs_service_code_fkey FOREIGN KEY (service_code) REFERENCES public.services(code);


--
-- Name: tracking_events tracking_events_actor_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tracking_events
    ADD CONSTRAINT tracking_events_actor_id_fkey FOREIGN KEY (actor_id) REFERENCES public.users(id);


--
-- Name: tracking_events tracking_events_hub_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tracking_events
    ADD CONSTRAINT tracking_events_hub_id_fkey FOREIGN KEY (hub_id) REFERENCES public.hubs(id);


--
-- Name: tracking_events tracking_events_shipment_code_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tracking_events
    ADD CONSTRAINT tracking_events_shipment_code_fkey FOREIGN KEY (shipment_code) REFERENCES public.shipments(code);


--
-- Name: users users_city_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_city_id_fkey FOREIGN KEY (city_id) REFERENCES public.cities(id);


--
-- Name: users users_district_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_district_id_fkey FOREIGN KEY (district_id) REFERENCES public.districts(id);


--
-- Name: users users_hub_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_hub_id_fkey FOREIGN KEY (hub_id) REFERENCES public.hubs(id);


--
-- Name: users users_reviewed_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_reviewed_by_fkey FOREIGN KEY (reviewed_by) REFERENCES public.users(id);


--
-- Name: users users_vehicle_model_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_vehicle_model_id_fkey FOREIGN KEY (vehicle_model_id) REFERENCES public.vehicle_models(id);


--
-- Name: users users_village_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_village_id_fkey FOREIGN KEY (village_id) REFERENCES public.villages(id);


--
-- Name: villages villages_district_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.villages
    ADD CONSTRAINT villages_district_id_fkey FOREIGN KEY (district_id) REFERENCES public.districts(id) ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

-- Least-privilege role and append-only audit_log hardening
SET search_path = public;
DO $$ BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'lacakin_app') THEN
    CREATE ROLE lacakin_app LOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOINHERIT;
  END IF;
END $$;

GRANT CONNECT ON DATABASE logistik TO lacakin_app;
GRANT USAGE ON SCHEMA public TO lacakin_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO lacakin_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO lacakin_app;
ALTER DEFAULT PRIVILEGES IN SCHEMA public
  GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO lacakin_app;
ALTER DEFAULT PRIVILEGES IN SCHEMA public
  GRANT USAGE, SELECT ON SEQUENCES TO lacakin_app;

-- Enforce append-only audit_log at privilege level too
REVOKE UPDATE, DELETE, TRUNCATE ON audit_log FROM lacakin_app;
