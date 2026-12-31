--
-- PostgreSQL database cluster dump
--

\restrict 7xebCDwg5s916fnKyiiqi14QW64Sj2L9PCsaMN9WXTiN1I83RcTfcShdDHzcU1b

SET default_transaction_read_only = off;

SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;

--
-- Roles
--

CREATE ROLE antoine;
ALTER ROLE antoine WITH NOSUPERUSER INHERIT NOCREATEROLE NOCREATEDB LOGIN NOREPLICATION NOBYPASSRLS PASSWORD 'SCRAM-SHA-256$4096:ifXs+OJR0k0xA9DHITpZGQ==$T8ArVqWetWhm0PqK7wf9xUH18a80k+oTNFeq7ZNrsLw=:qTZOHBPIDFJdCOobS928NifzsPUyVAna2ifHd2dQK4M=';
CREATE ROLE cassandra;
ALTER ROLE cassandra WITH NOSUPERUSER INHERIT NOCREATEROLE NOCREATEDB LOGIN NOREPLICATION NOBYPASSRLS PASSWORD 'SCRAM-SHA-256$4096:cBjLJf5S/Gf7ntnBWkNmHg==$B8fdc1H3BntgCyLyuGkdsk7PX0wz1s8Cq6dQ4oerC2g=:WXAXvhvunn5RFThtHwTsq9V0v8lJ21isJ5gKlcX8Ywo=';
CREATE ROLE daniel;
ALTER ROLE daniel WITH SUPERUSER INHERIT CREATEROLE CREATEDB LOGIN REPLICATION BYPASSRLS PASSWORD 'SCRAM-SHA-256$4096:/WHr/7InlS9YeiyroPCBiw==$6VFI88COPR70j9bnk74PHXnhEgsVx3u3UvGBttnMF/0=:poQ744311Oi9mNBN0RKUBCGNP/4OYOCtPUpXbWhGvmQ=';
CREATE ROLE data_analyst;
ALTER ROLE data_analyst WITH NOSUPERUSER INHERIT NOCREATEROLE NOCREATEDB NOLOGIN NOREPLICATION NOBYPASSRLS;
CREATE ROLE data_engineer;
ALTER ROLE data_engineer WITH NOSUPERUSER INHERIT NOCREATEROLE CREATEDB NOLOGIN NOREPLICATION NOBYPASSRLS;
CREATE ROLE nathalie;
ALTER ROLE nathalie WITH SUPERUSER INHERIT NOCREATEROLE NOCREATEDB LOGIN NOREPLICATION NOBYPASSRLS;
CREATE ROLE vincent;
ALTER ROLE vincent WITH NOSUPERUSER INHERIT NOCREATEROLE NOCREATEDB LOGIN NOREPLICATION NOBYPASSRLS PASSWORD 'SCRAM-SHA-256$4096:SS6t+bno5GdGcI+xfRVOcg==$oZ9ZQyNY4P4caR0d9JOStflmd2aiFh7b3qC1HRI+IK4=:2fd/odwETSvvWGS9AfuerXZzgkUcHihcBKgMSxCqfSs=';

--
-- User Configurations
--


--
-- Role memberships
--

GRANT data_analyst TO antoine WITH INHERIT TRUE GRANTED BY daniel;
GRANT data_engineer TO cassandra WITH INHERIT TRUE GRANTED BY daniel;
GRANT data_engineer TO vincent WITH INHERIT TRUE GRANTED BY daniel;






\unrestrict 7xebCDwg5s916fnKyiiqi14QW64Sj2L9PCsaMN9WXTiN1I83RcTfcShdDHzcU1b

--
-- Databases
--

--
-- Database "template1" dump
--

\connect template1

--
-- PostgreSQL database dump
--

\restrict HGCUokrpsN9QkZqjJeXTCxy9DDu9AvmEKiidIPKu7zTxdhmj8pYsigJLZf5uXet

-- Dumped from database version 16.16
-- Dumped by pg_dump version 16.16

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
-- PostgreSQL database dump complete
--

\unrestrict HGCUokrpsN9QkZqjJeXTCxy9DDu9AvmEKiidIPKu7zTxdhmj8pYsigJLZf5uXet

--
-- Database "chenil_v1" dump
--

--
-- PostgreSQL database dump
--

\restrict 9GhnTvc3Kegf9P8JZxG5CajDblR4fILJhUFAPeHLd7SL1h6sljkaS6Wi0k2yZdI

-- Dumped from database version 16.16
-- Dumped by pg_dump version 16.16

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
-- Name: chenil_v1; Type: DATABASE; Schema: -; Owner: daniel
--

CREATE DATABASE chenil_v1 WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'en_US.utf8';


ALTER DATABASE chenil_v1 OWNER TO daniel;

\unrestrict 9GhnTvc3Kegf9P8JZxG5CajDblR4fILJhUFAPeHLd7SL1h6sljkaS6Wi0k2yZdI
\connect chenil_v1
\restrict 9GhnTvc3Kegf9P8JZxG5CajDblR4fILJhUFAPeHLd7SL1h6sljkaS6Wi0k2yZdI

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
-- Name: chiens; Type: TABLE; Schema: public; Owner: daniel
--

CREATE TABLE public.chiens (
    nomchien character varying(255) DEFAULT NULL::character varying,
    racechien character varying(255) DEFAULT NULL::character varying,
    sexechien character varying(10) DEFAULT NULL::character varying,
    tatouechien character varying(3) DEFAULT NULL::character varying,
    numtatouagechien integer,
    datenaissancechien date,
    couleurpelagechien character varying(255) DEFAULT NULL::character varying,
    nomclient character varying(255) DEFAULT NULL::character varying,
    prenomclient character varying(255) DEFAULT NULL::character varying,
    adresseclient text,
    telclient character varying(20) DEFAULT NULL::character varying,
    emailclient character varying(255) DEFAULT NULL::character varying,
    prixvente numeric(10,2) DEFAULT NULL::numeric,
    datevente date
);


ALTER TABLE public.chiens OWNER TO daniel;

--
-- Data for Name: chiens; Type: TABLE DATA; Schema: public; Owner: daniel
--

COPY public.chiens (nomchien, racechien, sexechien, tatouechien, numtatouagechien, datenaissancechien, couleurpelagechien, nomclient, prenomclient, adresseclient, telclient, emailclient, prixvente, datevente) FROM stdin;
Wouf	Dalmatien	male	oui	55260	2021-09-24	Blanc	Moreau	Anne	9 Rue du Cleps, 31000, Toulouse, France	0616273216	anne.moreau@orange.fr	980.00	2023-08-25
Mentalo	Husky	Femelle	non	\N	2017-09-15	Blanc	Mitchell	Eddy	97 Rue de Paris, 75020, Paris, France	0158444288	e.mitchell@hotmail.fr	966.00	2023-10-25
Maggie	Husky	mâle	oui	99279	2014-03-27	Brun	Moreau	William	33 Rue de Crimée, 75020, Paris, France	0163243007	william.moreau@free.fr	883.00	2022-06-27
Whisky	Rottweiler	Maal	oui	35941	2020-03-11	Doré	Moreau	Lucía	20 Rue de la Soif, 75010, Paris, France	0142613306	lucia.moreau@orange.fr	543.00	2023-02-05
Bibi	Huski	mâle	oui	88123	2020-10-10	Beige	\N	\N	\N	\N	\N	894.00	\N
Buddy	Labrador	mâle	non	\N	2019-02-05	Rouge	Johnson	Céline	52 Rue des Pins, 35010, Rennes, France	0618490352	celine.johnson@gmail.com	250.00	2020-01-01
Rasta	Dalmatien	femelle	non	\N	2016-07-01	Doré	Johnson	Céline	52 Impasse du Coiffeur, 69008, Lyon, France	0618490352	celine.johnson@gmail.com	644.00	2022-03-30
Molly	Rottweiler	femele	oui	38281	2018-06-16	Gris	\N	\N	\N	\N	\N	\N	\N
Padbol	Yorkshire	femelle	non	\N	2014-02-27	Blanc et noir						685.00	\N
Buddy	Labrador	mâle	non	\N	2019-02-05	Rouge	Thomas	Nathalie	76 Boulevard des Rousses, 69002, Lyon, France	0748072289	jean.martin@gmail.com	847.00	2023-08-14
Bibi	Poodle	femelle	non	61006	2018-06-30	Noir	Martin	Nathalie	102 Avenue Phoque, 75020, Paris, France	0176091014	emilie.moreau@free.fr	692.00	2022-09-28
Bibi	Poodle	femelle	oui	705423	2010-04-15	Blanc	Gonzalez	Anne	49 Avenue de la Joie, 06118, Nice, France	0703825524	anne.gonzalez@hotmail.com	197.00	2021-02-22
Whisky	Poodle	mâlle	non	\N	2019-09-25	Beige	\N	\N	\N	\N	\N	\N	\N
Rocky	Chihuahua	mâle	non	\N	2019-06-15	Noir	\N	\N	\N	\N	\N	\N	\N
Whisky	Husky	mâle	oui	\N	2018-09-02	Gris	Hernandez	José	26 rue Chivas, 58010, Donzy, France	0612420138	j.hernandez@@gmail.com	449.00	2022-07-28
Duke	Rottweiler	mâle	non	\N	2019-06-13	Noir et blanc	Hernandez	samuel	15 rue des Violettes, 75020, Paris, France	0167531477	youyou@hotmail.fr	300.00	2020-01-13
Buddy	Dalmatien	mâle	non	\N	2015-02-13	Brun	Robert	Sofía	43 Rue Désirée, 69025, Lyon, France	0608507445	sofia.robert@gmail.com	410.00	2023-09-17
Lucy	Fox terrier	femelle	non	56352	2019-10-01	Brun	Moreau	William	88 Boulevard Debouchage, 06000, Nice, France	0629039017	william.moreau@gmail.com	363.00	2022-03-14
Whisky	Boxer	mâle	non	\N	2017-08-03	Noir	Hernandez	José	26 rue de la Modération, 58010, Donzy, France	0713522885	j.hernandez@gmail.com	484.00	2022-12-01
Dora	Dalmatien	femelle	oui	25536	2023-07-01	Blanc	Johnson	Céline	52 rue du sac à dos, 69001, Lyon, France	0618490352	celine.johnson@gmail.com	1000.00	2022-03-30
\.


--
-- PostgreSQL database dump complete
--

\unrestrict 9GhnTvc3Kegf9P8JZxG5CajDblR4fILJhUFAPeHLd7SL1h6sljkaS6Wi0k2yZdI

--
-- Database "chenil_v2" dump
--

--
-- PostgreSQL database dump
--

\restrict HSribLUVs8NtLguZcQ0FQbAxpKCZp2xrWl3cxxk8d5zeJrpOZTtgGgJAMn1yKeW

-- Dumped from database version 16.16
-- Dumped by pg_dump version 16.16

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
-- Name: chenil_v2; Type: DATABASE; Schema: -; Owner: daniel
--

CREATE DATABASE chenil_v2 WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'en_US.utf8';


ALTER DATABASE chenil_v2 OWNER TO daniel;

\unrestrict HSribLUVs8NtLguZcQ0FQbAxpKCZp2xrWl3cxxk8d5zeJrpOZTtgGgJAMn1yKeW
\connect chenil_v2
\restrict HSribLUVs8NtLguZcQ0FQbAxpKCZp2xrWl3cxxk8d5zeJrpOZTtgGgJAMn1yKeW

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
-- Name: chiens; Type: TABLE; Schema: public; Owner: daniel
--

CREATE TABLE public.chiens (
    nomchien character varying(255) DEFAULT NULL::character varying,
    racechien character varying(255) DEFAULT NULL::character varying,
    sexechien boolean,
    tatouechien boolean,
    numtatouagechien integer,
    datenaissancechien date,
    couleurpelagechien character varying(255) DEFAULT NULL::character varying,
    nomclient character varying(255) DEFAULT NULL::character varying,
    prenomclient character varying(255) DEFAULT NULL::character varying,
    adresseclient text,
    telclient character varying(20) DEFAULT NULL::character varying,
    emailclient character varying(255) DEFAULT NULL::character varying,
    prixvente numeric(10,2) DEFAULT NULL::numeric,
    datevente date
);


ALTER TABLE public.chiens OWNER TO daniel;

--
-- Data for Name: chiens; Type: TABLE DATA; Schema: public; Owner: daniel
--

COPY public.chiens (nomchien, racechien, sexechien, tatouechien, numtatouagechien, datenaissancechien, couleurpelagechien, nomclient, prenomclient, adresseclient, telclient, emailclient, prixvente, datevente) FROM stdin;
Wouf	Dalmatien	t	t	55260	2021-09-24	Blanc	Moreau	Anne	9 Rue du Cleps, 31000, Toulouse, France	0616273216	anne.moreau@orange.fr	980.00	2023-08-25
Mentalo	Husky	f	f	\N	2017-09-15	Blanc	Mitchell	Eddy	97 Rue de Paris, 75020, Paris, France	0158444288	e.mitchell@hotmail.fr	966.00	2023-10-25
Maggie	Husky	t	t	99279	2014-03-27	Brun	Moreau	William	33 Rue de Crimée, 75020, Paris, France	0163243007	william.moreau@free.fr	883.00	2022-06-27
Whisky	Rottweiler	t	t	35941	2020-03-11	Doré	Moreau	Lucía	20 Rue de la Soif, 75010, Paris, France	0142613306	lucia.moreau@orange.fr	543.00	2023-02-05
Bibi	Huski	t	t	88123	2020-10-10	Beige	\N	\N	\N	\N	\N	894.00	\N
Buddy	Labrador	t	f	\N	2019-02-05	Rouge	Johnson	Céline	52 Rue des Pins, 35010, Rennes, France	0618490352	celine.johnson@gmail.com	250.00	2020-01-01
Sophie	Dalmatien	f	f	\N	2016-07-01	Doré	Johnson	Céline	52 Impasse du Coiffeur, 69008, Lyon, France	0618490352	celine.johnson@gmail.com	644.00	2022-03-30
Molly	Rottveiler	f	t	38281	2018-06-16	Gris	\N	\N	\N	\N	\N	\N	\N
Padbol	Yorkshire	f	f	\N	2014-02-27	Blanc et noir	\N	\N	\N	\N	\N	685.00	\N
Buddy	Labrador	t	f	\N	2019-02-05	Rouge	Thomas	Nathalie	76 Boulevard des Rousses, 69002, Lyon, France	0748072289	jean.martin@gmail.com	847.00	2023-08-14
Bibi	Poodle	f	f	61006	2018-06-30	Noir	Martin	Nathalie	102 rue de Paris, 75020, Paris, France	0176091014	emilie.moreau@free.fr	692.00	2022-09-28
Bibi	Poodle	f	t	705423	2010-04-15	Blanc	Gonzalez	Anne	26 rue de la Chance, 58010, Donzy, France	0703825524	anne.gonzalez@hotmail.com	197.00	2021-02-22
Whisky	Poodle	t	f	\N	2019-09-25	Beige	\N	\N	\N	\N	\N	\N	\N
Rocky	Chihuahua	t	f	\N	2019-06-15	Noir	\N	\N	\N	\N	\N	\N	\N
Whisky	Husky	t	t	\N	2018-09-02	Gris	Hernandez	José	26 rue Chivas, 58010, Donzy, France	0713522885	j.hernandez@gmail.com	449.00	2022-07-28
Duke	Rottweiler	t	f	\N	2019-06-13	Noir et blanc	Hernandez	samuel	15 rue des Violettes, 75020, Paris, France	0167531477	youyou@hotmail.fr	300.00	2020-01-13
Buddy	Dalmatien	t	f	\N	2015-02-13	Brun	Robert	Sofía	43 Rue Désirée, 69025, Lyon, France	0608507445	sofia.robert@gmail.com	410.00	2023-09-17
Lucy	Fox Terrier	f	f	56352	2019-10-01	Brun	Moreau	William	88 Boulevard Debouchage, 06000, Nice, France	0629039017	william.moreau@gmail.com	363.00	2022-03-14
Whisky	Boxer	t	f	\N	2017-08-03	Noir	Hernandez	José	26 rue de la Modération, 58010, Donzy, France	0713522885	j.hernandez@gmail.com	484.00	2022-12-01
Dora	Dalmatien	f	t	25536	2023-07-01	Blanc	Johnson	Céline	52 rue du sac à dos, 69001, Lyon, France	0618490352	celine.johnson@gmail.com	1000.00	2022-03-30
\.


--
-- PostgreSQL database dump complete
--

\unrestrict HSribLUVs8NtLguZcQ0FQbAxpKCZp2xrWl3cxxk8d5zeJrpOZTtgGgJAMn1yKeW

--
-- Database "chenil_v3" dump
--

--
-- PostgreSQL database dump
--

\restrict fiPiUEyJqLqKaYIBQzRNUuZIzLuneGcRR6ihHPa9AybPRfmKZIWfRgC4NWL23q6

-- Dumped from database version 16.16
-- Dumped by pg_dump version 16.16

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
-- Name: chenil_v3; Type: DATABASE; Schema: -; Owner: daniel
--

CREATE DATABASE chenil_v3 WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'en_US.utf8';


ALTER DATABASE chenil_v3 OWNER TO daniel;

\unrestrict fiPiUEyJqLqKaYIBQzRNUuZIzLuneGcRR6ihHPa9AybPRfmKZIWfRgC4NWL23q6
\connect chenil_v3
\restrict fiPiUEyJqLqKaYIBQzRNUuZIzLuneGcRR6ihHPa9AybPRfmKZIWfRgC4NWL23q6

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
-- Name: chiens; Type: TABLE; Schema: public; Owner: daniel
--

CREATE TABLE public.chiens (
    idchien integer NOT NULL,
    nomchien character varying(255) DEFAULT NULL::character varying,
    racechien character varying(255) DEFAULT NULL::character varying,
    sexechien boolean,
    tatouechien boolean,
    numtatouagechien integer,
    datenaissancechien date,
    couleurpelagechien character varying(255) DEFAULT NULL::character varying,
    prixvente numeric(10,2) DEFAULT NULL::numeric,
    datevente date,
    idclient integer
);


ALTER TABLE public.chiens OWNER TO daniel;

--
-- Name: chiens_idchien_seq; Type: SEQUENCE; Schema: public; Owner: daniel
--

CREATE SEQUENCE public.chiens_idchien_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.chiens_idchien_seq OWNER TO daniel;

--
-- Name: chiens_idchien_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: daniel
--

ALTER SEQUENCE public.chiens_idchien_seq OWNED BY public.chiens.idchien;


--
-- Name: clients; Type: TABLE; Schema: public; Owner: daniel
--

CREATE TABLE public.clients (
    idclient integer NOT NULL,
    nomclient character varying(255) DEFAULT NULL::character varying,
    prenomclient character varying(255) DEFAULT NULL::character varying,
    adresseclient text,
    telclient character varying(20) DEFAULT NULL::character varying,
    emailclient character varying(255) DEFAULT NULL::character varying
);


ALTER TABLE public.clients OWNER TO daniel;

--
-- Name: clients_idclient_seq; Type: SEQUENCE; Schema: public; Owner: daniel
--

CREATE SEQUENCE public.clients_idclient_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.clients_idclient_seq OWNER TO daniel;

--
-- Name: clients_idclient_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: daniel
--

ALTER SEQUENCE public.clients_idclient_seq OWNED BY public.clients.idclient;


--
-- Name: chiens idchien; Type: DEFAULT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.chiens ALTER COLUMN idchien SET DEFAULT nextval('public.chiens_idchien_seq'::regclass);


--
-- Name: clients idclient; Type: DEFAULT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.clients ALTER COLUMN idclient SET DEFAULT nextval('public.clients_idclient_seq'::regclass);


--
-- Data for Name: chiens; Type: TABLE DATA; Schema: public; Owner: daniel
--

COPY public.chiens (idchien, nomchien, racechien, sexechien, tatouechien, numtatouagechien, datenaissancechien, couleurpelagechien, prixvente, datevente, idclient) FROM stdin;
1	Wouf	Dalmatien	t	t	55260	2021-09-24	Blanc	980.00	2023-08-25	1
2	Mentalo	Husky	f	f	\N	2017-09-15	Blanc	966.00	2023-10-25	2
3	Maggie	Husky	t	t	99279	2014-03-27	Brun	883.00	2022-06-27	3
4	Whisky	Rottweiler	t	t	35941	2020-03-11	Doré	543.00	2023-02-05	4
5	Bibi	Huski	t	t	88123	2020-10-10	Beige	894.00	\N	\N
6	Buddy	Labrador	t	f	\N	2019-02-05	Rouge	250.00	2020-01-01	5
7	Sophie	Dalmatien	f	f	\N	2016-07-01	Doré	644.00	2022-03-30	5
8	Molly	Rottveiler	f	t	38281	2018-06-16	Gris	\N	\N	\N
9	Padbol	Yorkshire	f	f	\N	2014-02-27	Blanc et noir	685.00	\N	\N
10	Buddy	Labrador	t	f	\N	2019-02-05	Rouge	847.00	2023-08-14	6
11	Bibi	Poodle	f	f	61006	2018-06-30	Noir	692.00	2022-09-28	7
12	Bibi	Poodle	f	t	705423	2010-04-15	Blanc	197.00	2021-02-22	8
13	Whisky	Poodle	t	f	\N	2019-09-25	Beige	\N	\N	\N
14	Rocky	Chihuahua	t	f	\N	2019-06-15	Noir	\N	\N	\N
15	Whisky	Husky	t	t	\N	2018-09-02	Gris	449.00	2022-07-28	9
16	Duke	Rottweiler	t	f	\N	2019-06-13	Noir et blanc	300.00	2020-01-13	10
17	Buddy	Dalmatien	t	f	\N	2015-02-13	Brun	410.00	2023-09-17	11
18	Lucy	Fox Terrier	f	f	56352	2019-10-01	Brun	363.00	2022-03-14	3
19	Whisky	Boxer	t	f	\N	2017-08-03	Noir	484.00	2023-12-01	12
20	Dora	Dalmatien	f	t	25536	2023-07-01	Blanc	1000.00	2022-03-30	5
21	Shrek	Pitbull	t	f	\N	2018-09-02	Vert	250.00	2022-07-28	12
\.


--
-- Data for Name: clients; Type: TABLE DATA; Schema: public; Owner: daniel
--

COPY public.clients (idclient, nomclient, prenomclient, adresseclient, telclient, emailclient) FROM stdin;
1	Moreau	Anne	9 Rue du Cleps,31000,Toulouse,France	0616273216	anne.moreau@orange.fr
2	Mitchell	Eddy	97 Rue de Paris,75020,Paris,France	0158444288	e.mitchell@hotmail.fr
3	Moreau	William	33 Rue de Crimée,75020,Paris,France	0163243007	william.moreau@free.fr
4	Moreau	Lucia	20 Rue de la soif,75010,Paris,France	0142613306	lucia.moreau@orange.fr
5	Johnson	Céline	52 Rue du sac à dos,69008,Lyon,France	0618490352	celine.johnson@gmail.com
6	Thomas	Nathalie	76 Boulevard des Rousses,69002,Lyon,France 	0748072289	jean.martin@gmail.com
7	Martin	Nathalie	102 Avenue Phoque, Paris,France	0176091014	emilie.moreau@free.fr
8	Gonzalez	Anne	49 Avenue de la joie, 06118, Nice, France	0703825524	anne.gonzalez@hotmail.com
9	Hernandez	José	26 rue Chivas, 58010, Donzy, France	0713522885	j.hernandez@gmail.com
10	Hernandez	Samuel	15 rue des Violettes, 75020, Paris, France	0167531477	youyou@hotmail.fr
11	Rorbert	Sophia	43 Rue Désirée, 69025, Lyon, France	0608507445	sophia.robert@gmail.com
12	Hernandez	José	26 rue de la Modération, 58010, Donzy, France	0614523296	j.hernandez2@gmail.com
\.


--
-- Name: chiens_idchien_seq; Type: SEQUENCE SET; Schema: public; Owner: daniel
--

SELECT pg_catalog.setval('public.chiens_idchien_seq', 21, true);


--
-- Name: clients_idclient_seq; Type: SEQUENCE SET; Schema: public; Owner: daniel
--

SELECT pg_catalog.setval('public.clients_idclient_seq', 12, true);


--
-- Name: chiens chiens_pkey; Type: CONSTRAINT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.chiens
    ADD CONSTRAINT chiens_pkey PRIMARY KEY (idchien);


--
-- Name: clients clients_pkey; Type: CONSTRAINT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.clients
    ADD CONSTRAINT clients_pkey PRIMARY KEY (idclient);


--
-- PostgreSQL database dump complete
--

\unrestrict fiPiUEyJqLqKaYIBQzRNUuZIzLuneGcRR6ihHPa9AybPRfmKZIWfRgC4NWL23q6

--
-- Database "chenil_v4" dump
--

--
-- PostgreSQL database dump
--

\restrict 4UpPAMWRMr6ADPyOs4AsoIe1ODoCHkINxx0gG1jcY0IDZqRzC0UjO2aemVPe6FO

-- Dumped from database version 16.16
-- Dumped by pg_dump version 16.16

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
-- Name: chenil_v4; Type: DATABASE; Schema: -; Owner: daniel
--

CREATE DATABASE chenil_v4 WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'en_US.utf8';


ALTER DATABASE chenil_v4 OWNER TO daniel;

\unrestrict 4UpPAMWRMr6ADPyOs4AsoIe1ODoCHkINxx0gG1jcY0IDZqRzC0UjO2aemVPe6FO
\connect chenil_v4
\restrict 4UpPAMWRMr6ADPyOs4AsoIe1ODoCHkINxx0gG1jcY0IDZqRzC0UjO2aemVPe6FO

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
-- Name: chiens; Type: TABLE; Schema: public; Owner: daniel
--

CREATE TABLE public.chiens (
    idchien integer NOT NULL,
    nomchien character varying(45) NOT NULL,
    idrace integer,
    sexechien boolean,
    numtatouagechien character varying(45) DEFAULT NULL::character varying,
    datenaissancechien date,
    couleurpelagechien character varying(45) DEFAULT NULL::character varying,
    idclient integer,
    prixvente numeric(10,0) DEFAULT NULL::numeric,
    datevente date
);


ALTER TABLE public.chiens OWNER TO daniel;

--
-- Name: chiens_idchien_seq; Type: SEQUENCE; Schema: public; Owner: daniel
--

CREATE SEQUENCE public.chiens_idchien_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.chiens_idchien_seq OWNER TO daniel;

--
-- Name: chiens_idchien_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: daniel
--

ALTER SEQUENCE public.chiens_idchien_seq OWNED BY public.chiens.idchien;


--
-- Name: clients; Type: TABLE; Schema: public; Owner: daniel
--

CREATE TABLE public.clients (
    idclient integer NOT NULL,
    nomclient character varying(45) NOT NULL,
    prenomclient character varying(45) NOT NULL,
    adresseclient character varying(45) NOT NULL,
    cpclient character varying(10) NOT NULL,
    villeclient character varying(60) NOT NULL,
    paysclient character varying(45) NOT NULL,
    telclient character varying(45) DEFAULT NULL::character varying,
    emailclient character varying(45) DEFAULT NULL::character varying
);


ALTER TABLE public.clients OWNER TO daniel;

--
-- Name: clients_idclient_seq; Type: SEQUENCE; Schema: public; Owner: daniel
--

CREATE SEQUENCE public.clients_idclient_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.clients_idclient_seq OWNER TO daniel;

--
-- Name: clients_idclient_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: daniel
--

ALTER SEQUENCE public.clients_idclient_seq OWNED BY public.clients.idclient;


--
-- Name: races; Type: TABLE; Schema: public; Owner: daniel
--

CREATE TABLE public.races (
    idrace integer NOT NULL,
    nomrace character varying(45) NOT NULL
);


ALTER TABLE public.races OWNER TO daniel;

--
-- Name: races_idrace_seq; Type: SEQUENCE; Schema: public; Owner: daniel
--

CREATE SEQUENCE public.races_idrace_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.races_idrace_seq OWNER TO daniel;

--
-- Name: races_idrace_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: daniel
--

ALTER SEQUENCE public.races_idrace_seq OWNED BY public.races.idrace;


--
-- Name: chiens idchien; Type: DEFAULT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.chiens ALTER COLUMN idchien SET DEFAULT nextval('public.chiens_idchien_seq'::regclass);


--
-- Name: clients idclient; Type: DEFAULT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.clients ALTER COLUMN idclient SET DEFAULT nextval('public.clients_idclient_seq'::regclass);


--
-- Name: races idrace; Type: DEFAULT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.races ALTER COLUMN idrace SET DEFAULT nextval('public.races_idrace_seq'::regclass);


--
-- Data for Name: chiens; Type: TABLE DATA; Schema: public; Owner: daniel
--

COPY public.chiens (idchien, nomchien, idrace, sexechien, numtatouagechien, datenaissancechien, couleurpelagechien, idclient, prixvente, datevente) FROM stdin;
1	Wouf	5	t	55260	2021-09-24	Blanc	1	980	2023-08-25
2	Mentalo	6	f	\N	2017-09-15	Blanc	2	966	2023-10-25
3	Maggie	6	t	99279	2014-03-27	Brun	3	883	2022-06-27
4	Whisky	2	t	35941	2020-03-11	Doré	4	543	2023-02-05
5	Bibi	6	t	88123	2020-10-10	Beige	\N	894	\N
6	Buddy	4	t	\N	2019-02-05	Rouge	5	250	2020-01-01
7	Sophie	5	f	\N	2016-07-01	Doré	5	644	2022-03-30
8	Molly	2	f	38281	2018-06-16	Gris	\N	\N	\N
9	Padbol	7	f	\N	2014-02-27	Blanc et noir	\N	685	\N
10	Buddy	4	t	\N	2019-02-05	Rouge	6	847	2023-08-14
11	Bibi	8	f	61006	2018-06-30	Noir	7	692	2022-09-28
12	Bibi	8	f	705423	2010-04-15	Blanc	8	197	2021-02-22
13	Whisky	8	t	\N	2019-09-25	Beige	\N	\N	\N
14	Rocky	3	t	\N	2019-06-15	Noir	\N	\N	\N
15	Whisky	6	t	\N	2018-09-02	Gris	9	449	2022-07-28
16	Duke	2	t	\N	2019-06-13	Noir et blanc	10	300	2020-01-13
17	Buddy	5	t	\N	2015-02-13	Brun	11	410	2023-09-17
18	Lucy	9	f	56352	2019-10-01	Brun	3	363	2022-03-14
19	Whisky	10	t	\N	2017-08-03	Noir	12	484	2023-12-01
20	Dora	5	f	25536	2023-07-01	Blanc	5	1000	2022-03-30
21	Shrek	1	t	\N	2018-09-02	Vert	12	250	2022-07-28
\.


--
-- Data for Name: clients; Type: TABLE DATA; Schema: public; Owner: daniel
--

COPY public.clients (idclient, nomclient, prenomclient, adresseclient, cpclient, villeclient, paysclient, telclient, emailclient) FROM stdin;
1	Moreau	Anne	9 Rue du Cleps	31000	Toulouse	France	0616273216	anne.moreau@orange.fr
2	Mitchell	Eddy	97 Rue de Paris	75020	Paris	France	0158444288	e.mitchell@hotmail.fr
3	Moreau	William	33 Rue de Crimée	75020	Paris	France	0163243007	william.moreau@free.fr
4	Moreau	Lucia	20 Rue de la soif	75010	Paris	France	0142613306	lucia.moreau@orange.fr
5	Johnson	Céline	52 Rue du sac à dos	69008	Lyon	France	0618490352	celine.johnson@gmail.com
6	Thomas	Nathalie	76 Boulevard des Rousses	69002	Lyon	France 	0748072289	jean.martin@gmail.com
7	Martin	Nathalie	102 Avenue Phoque	70010	Paris	France	0176091014	emilie.moreau@free.fr
8	Gonzalez	Anne	49 Avenue de la joie	06118	Nice	France	0703825524	anne.gonzalez@hotmail.com
9	Hernandez	José	26 rue Chivas	58010	Donzy	France	0713522885	j.hernandez@gmail.com
10	Hernandez	Samuel	15 rue des Violettes	75020	Paris	France	0167531477	youyou@hotmail.fr
11	Rorbert	Sophia	43 Rue Désirée	69025	Lyon	France	0608507445	sophia.robert@gmail.com
12	Hernandez	José	26 rue de la Modération	58010	Donzy	France	0614523296	j.hernandez2@gmail.com
13	Drier	Vincent	10 impasse des Pigeons	58000	Mesvre	France	\N	\N
\.


--
-- Data for Name: races; Type: TABLE DATA; Schema: public; Owner: daniel
--

COPY public.races (idrace, nomrace) FROM stdin;
1	Pitbull
2	Rottweiler
3	Chiwawa
4	Labrador
5	Dalmatien
6	Husky
7	Yorkshire
8	Poodle
9	Fox Terrier
10	Boxer
\.


--
-- Name: chiens_idchien_seq; Type: SEQUENCE SET; Schema: public; Owner: daniel
--

SELECT pg_catalog.setval('public.chiens_idchien_seq', 21, true);


--
-- Name: clients_idclient_seq; Type: SEQUENCE SET; Schema: public; Owner: daniel
--

SELECT pg_catalog.setval('public.clients_idclient_seq', 13, true);


--
-- Name: races_idrace_seq; Type: SEQUENCE SET; Schema: public; Owner: daniel
--

SELECT pg_catalog.setval('public.races_idrace_seq', 10, true);


--
-- Name: chiens chiens_pkey; Type: CONSTRAINT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.chiens
    ADD CONSTRAINT chiens_pkey PRIMARY KEY (idchien);


--
-- Name: clients clients_pkey; Type: CONSTRAINT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.clients
    ADD CONSTRAINT clients_pkey PRIMARY KEY (idclient);


--
-- Name: races races_pkey; Type: CONSTRAINT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.races
    ADD CONSTRAINT races_pkey PRIMARY KEY (idrace);


--
-- Name: TABLE chiens; Type: ACL; Schema: public; Owner: daniel
--

GRANT SELECT ON TABLE public.chiens TO data_analyst;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.chiens TO data_engineer;


--
-- Name: SEQUENCE chiens_idchien_seq; Type: ACL; Schema: public; Owner: daniel
--

GRANT ALL ON SEQUENCE public.chiens_idchien_seq TO data_engineer;


--
-- Name: TABLE clients; Type: ACL; Schema: public; Owner: daniel
--

GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.clients TO data_engineer;


--
-- Name: SEQUENCE clients_idclient_seq; Type: ACL; Schema: public; Owner: daniel
--

GRANT ALL ON SEQUENCE public.clients_idclient_seq TO data_engineer;


--
-- Name: TABLE races; Type: ACL; Schema: public; Owner: daniel
--

GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.races TO data_engineer;


--
-- Name: SEQUENCE races_idrace_seq; Type: ACL; Schema: public; Owner: daniel
--

GRANT ALL ON SEQUENCE public.races_idrace_seq TO data_engineer;


--
-- PostgreSQL database dump complete
--

\unrestrict 4UpPAMWRMr6ADPyOs4AsoIe1ODoCHkINxx0gG1jcY0IDZqRzC0UjO2aemVPe6FO

--
-- Database "dst_db" dump
--

--
-- PostgreSQL database dump
--

\restrict 7ruNy1vo3goujZ6X39L1yGFuys6WNAlQeYYKSCYX3t2K2aB2wBnrxZ1l36mdmOX

-- Dumped from database version 16.16
-- Dumped by pg_dump version 16.16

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
-- Name: dst_db; Type: DATABASE; Schema: -; Owner: daniel
--

CREATE DATABASE dst_db WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'en_US.utf8';


ALTER DATABASE dst_db OWNER TO daniel;

\unrestrict 7ruNy1vo3goujZ6X39L1yGFuys6WNAlQeYYKSCYX3t2K2aB2wBnrxZ1l36mdmOX
\connect dst_db
\restrict 7ruNy1vo3goujZ6X39L1yGFuys6WNAlQeYYKSCYX3t2K2aB2wBnrxZ1l36mdmOX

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
-- PostgreSQL database dump complete
--

\unrestrict 7ruNy1vo3goujZ6X39L1yGFuys6WNAlQeYYKSCYX3t2K2aB2wBnrxZ1l36mdmOX

--
-- Database "postgres" dump
--

\connect postgres

--
-- PostgreSQL database dump
--

\restrict B7mSis82Fc7eZC4I4PJVD4F3wwNM8pWvuumuUacfFpPxIzwkaihN20QRocJnRmW

-- Dumped from database version 16.16
-- Dumped by pg_dump version 16.16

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
-- PostgreSQL database dump complete
--

\unrestrict B7mSis82Fc7eZC4I4PJVD4F3wwNM8pWvuumuUacfFpPxIzwkaihN20QRocJnRmW

--
-- PostgreSQL database cluster dump complete
--

