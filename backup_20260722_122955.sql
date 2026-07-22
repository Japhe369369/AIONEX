--
-- PostgreSQL database dump
--

\restrict fRqlmqOHRZbRH7CHQp0GgJdAuFgygWGSVg7bE8u9m5fCr83U5T0m61aE7cMMthA

-- Dumped from database version 15.15
-- Dumped by pg_dump version 15.15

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
-- Name: aionex; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA aionex;


ALTER SCHEMA aionex OWNER TO postgres;

--
-- Name: audit; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA audit;


ALTER SCHEMA audit OWNER TO postgres;

--
-- Name: citext; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS citext WITH SCHEMA public;


--
-- Name: EXTENSION citext; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION citext IS 'data type for case-insensitive character strings';


--
-- Name: hstore; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS hstore WITH SCHEMA public;


--
-- Name: EXTENSION hstore; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION hstore IS 'data type for storing sets of (key, value) pairs';


--
-- Name: ltree; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS ltree WITH SCHEMA public;


--
-- Name: EXTENSION ltree; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION ltree IS 'data type for hierarchical tree-like structures';


--
-- Name: pgcrypto; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pgcrypto WITH SCHEMA public;


--
-- Name: EXTENSION pgcrypto; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION pgcrypto IS 'cryptographic functions';


--
-- Name: uuid-ossp; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS "uuid-ossp" WITH SCHEMA public;


--
-- Name: EXTENSION "uuid-ossp"; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION "uuid-ossp" IS 'generate universally unique identifiers (UUIDs)';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: files; Type: TABLE; Schema: aionex; Owner: postgres
--

CREATE TABLE aionex.files (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    user_id uuid,
    bucket_name character varying(50) NOT NULL,
    object_name character varying(255) NOT NULL,
    file_name character varying(255) NOT NULL,
    file_size bigint,
    mime_type character varying(100),
    checksum character varying(64),
    metadata jsonb DEFAULT '{}'::jsonb,
    is_public boolean DEFAULT false,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    expires_at timestamp with time zone
);


ALTER TABLE aionex.files OWNER TO postgres;

--
-- Name: users; Type: TABLE; Schema: aionex; Owner: postgres
--

CREATE TABLE aionex.users (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    email public.citext NOT NULL,
    username character varying(50) NOT NULL,
    password_hash character varying(255) NOT NULL,
    full_name character varying(100),
    role character varying(20) DEFAULT 'user'::character varying,
    is_active boolean DEFAULT true,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    last_login timestamp with time zone
);


ALTER TABLE aionex.users OWNER TO postgres;

--
-- Name: logs; Type: TABLE; Schema: audit; Owner: postgres
--

CREATE TABLE audit.logs (
    id bigint NOT NULL,
    user_id uuid,
    action character varying(50) NOT NULL,
    resource_type character varying(50),
    resource_id character varying(100),
    changes jsonb,
    ip_address inet,
    user_agent text,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE audit.logs OWNER TO postgres;

--
-- Name: logs_id_seq; Type: SEQUENCE; Schema: audit; Owner: postgres
--

CREATE SEQUENCE audit.logs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE audit.logs_id_seq OWNER TO postgres;

--
-- Name: logs_id_seq; Type: SEQUENCE OWNED BY; Schema: audit; Owner: postgres
--

ALTER SEQUENCE audit.logs_id_seq OWNED BY audit.logs.id;


--
-- Name: logs id; Type: DEFAULT; Schema: audit; Owner: postgres
--

ALTER TABLE ONLY audit.logs ALTER COLUMN id SET DEFAULT nextval('audit.logs_id_seq'::regclass);


--
-- Data for Name: files; Type: TABLE DATA; Schema: aionex; Owner: postgres
--

COPY aionex.files (id, user_id, bucket_name, object_name, file_name, file_size, mime_type, checksum, metadata, is_public, created_at, expires_at) FROM stdin;
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: aionex; Owner: postgres
--

COPY aionex.users (id, email, username, password_hash, full_name, role, is_active, created_at, updated_at, last_login) FROM stdin;
8c9c16bb-4600-42a0-819d-7219c09d79ab	admin@aionex.com	admin	$2a$06$2yXL64OzXWpVkWLTkr9GpuTOj0KDlSBkaC6rIfSIld.mRnxKVZiwC	System Administrator	admin	t	2026-07-22 10:21:00.110987+00	2026-07-22 10:21:00.110987+00	\N
\.


--
-- Data for Name: logs; Type: TABLE DATA; Schema: audit; Owner: postgres
--

COPY audit.logs (id, user_id, action, resource_type, resource_id, changes, ip_address, user_agent, created_at) FROM stdin;
\.


--
-- Name: logs_id_seq; Type: SEQUENCE SET; Schema: audit; Owner: postgres
--

SELECT pg_catalog.setval('audit.logs_id_seq', 1, false);


--
-- Name: files files_pkey; Type: CONSTRAINT; Schema: aionex; Owner: postgres
--

ALTER TABLE ONLY aionex.files
    ADD CONSTRAINT files_pkey PRIMARY KEY (id);


--
-- Name: users users_email_key; Type: CONSTRAINT; Schema: aionex; Owner: postgres
--

ALTER TABLE ONLY aionex.users
    ADD CONSTRAINT users_email_key UNIQUE (email);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: aionex; Owner: postgres
--

ALTER TABLE ONLY aionex.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: aionex; Owner: postgres
--

ALTER TABLE ONLY aionex.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- Name: logs logs_pkey; Type: CONSTRAINT; Schema: audit; Owner: postgres
--

ALTER TABLE ONLY audit.logs
    ADD CONSTRAINT logs_pkey PRIMARY KEY (id);


--
-- Name: idx_files_bucket; Type: INDEX; Schema: aionex; Owner: postgres
--

CREATE INDEX idx_files_bucket ON aionex.files USING btree (bucket_name);


--
-- Name: idx_files_created_at; Type: INDEX; Schema: aionex; Owner: postgres
--

CREATE INDEX idx_files_created_at ON aionex.files USING btree (created_at);


--
-- Name: idx_files_user_id; Type: INDEX; Schema: aionex; Owner: postgres
--

CREATE INDEX idx_files_user_id ON aionex.files USING btree (user_id);


--
-- Name: idx_users_created_at; Type: INDEX; Schema: aionex; Owner: postgres
--

CREATE INDEX idx_users_created_at ON aionex.users USING btree (created_at);


--
-- Name: idx_users_email; Type: INDEX; Schema: aionex; Owner: postgres
--

CREATE INDEX idx_users_email ON aionex.users USING btree (email);


--
-- Name: idx_users_username; Type: INDEX; Schema: aionex; Owner: postgres
--

CREATE INDEX idx_users_username ON aionex.users USING btree (username);


--
-- Name: idx_audit_logs_action; Type: INDEX; Schema: audit; Owner: postgres
--

CREATE INDEX idx_audit_logs_action ON audit.logs USING btree (action);


--
-- Name: idx_audit_logs_created_at; Type: INDEX; Schema: audit; Owner: postgres
--

CREATE INDEX idx_audit_logs_created_at ON audit.logs USING btree (created_at);


--
-- Name: idx_audit_logs_user_id; Type: INDEX; Schema: audit; Owner: postgres
--

CREATE INDEX idx_audit_logs_user_id ON audit.logs USING btree (user_id);


--
-- Name: files files_user_id_fkey; Type: FK CONSTRAINT; Schema: aionex; Owner: postgres
--

ALTER TABLE ONLY aionex.files
    ADD CONSTRAINT files_user_id_fkey FOREIGN KEY (user_id) REFERENCES aionex.users(id) ON DELETE SET NULL;


--
-- Name: logs logs_user_id_fkey; Type: FK CONSTRAINT; Schema: audit; Owner: postgres
--

ALTER TABLE ONLY audit.logs
    ADD CONSTRAINT logs_user_id_fkey FOREIGN KEY (user_id) REFERENCES aionex.users(id) ON DELETE SET NULL;


--
-- PostgreSQL database dump complete
--

\unrestrict fRqlmqOHRZbRH7CHQp0GgJdAuFgygWGSVg7bE8u9m5fCr83U5T0m61aE7cMMthA

