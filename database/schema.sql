--
-- PostgreSQL database dump
--

\restrict e0CrOaScX4SUDy53GgFP9Nkv5Z0mzw4B2GjeJwutDa6h8cNgnbdOm3Suec9hShu

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg12+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg12+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: vector; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS vector WITH SCHEMA public;


--
-- Name: EXTENSION vector; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON EXTENSION vector IS 'vector data type and ivfflat and hnsw access methods';


--
-- Name: match_documents(public.vector, integer, jsonb); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.match_documents(query_embedding public.vector, match_count integer DEFAULT 4, filter jsonb DEFAULT '{}'::jsonb) RETURNS TABLE(id character varying, content text, metadata jsonb, similarity double precision)
    LANGUAGE plpgsql
    AS $$
BEGIN
  RETURN QUERY
  SELECT
    kb.id,
    kb.content,
    kb.metadata,
    1 - (kb.embedding <=> query_embedding) AS similarity
  FROM public.knowledge_base kb
  WHERE kb.metadata @> filter
  ORDER BY kb.embedding <=> query_embedding
  LIMIT match_count;
END;
$$;


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: knowledge_base; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.knowledge_base (
    id character varying(20) NOT NULL,
    category character varying(50) NOT NULL,
    sub_topic character varying(150) NOT NULL,
    language character varying(10) NOT NULL,
    question text NOT NULL,
    answer text NOT NULL,
    embedding public.vector(3072),
    content text GENERATED ALWAYS AS (((('Pertanyaan: '::text || question) || '
Jawaban: '::text) || answer)) STORED,
    metadata jsonb GENERATED ALWAYS AS (((((((((('{"id":"'::text || replace(replace((id)::text, '\'::text, '\\'::text), '"'::text, '\"'::text)) || '","category":"'::text) || replace(replace((category)::text, '\'::text, '\\'::text), '"'::text, '\"'::text)) || '","sub_topic":"'::text) || replace(replace((sub_topic)::text, '\'::text, '\\'::text), '"'::text, '\"'::text)) || '","language":"'::text) || replace(replace((language)::text, '\'::text, '\\'::text), '"'::text, '\"'::text)) || '"}'::text))::jsonb) STORED
);


--
-- Name: knowledge_base knowledge_base_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.knowledge_base
    ADD CONSTRAINT knowledge_base_pkey PRIMARY KEY (id);


--
-- PostgreSQL database dump complete
--

\unrestrict e0CrOaScX4SUDy53GgFP9Nkv5Z0mzw4B2GjeJwutDa6h8cNgnbdOm3Suec9hShu

