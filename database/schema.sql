--
-- PostgreSQL database dump
--

\restrict sD6dFLPX1qfPk18czM2FeBZTTMiz8o2gbtQC8rxoyJ006Cg1SMHfA0mrBeFlUHS

-- Dumped from database version 18.0
-- Dumped by pg_dump version 18.0

-- Started on 2026-01-20 23:54:29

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 232 (class 1259 OID 25644)
-- Name: candidate_parties; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.candidate_parties (
    candidate_id integer NOT NULL,
    party_id integer NOT NULL
);


ALTER TABLE public.candidate_parties OWNER TO postgres;

--
-- TOC entry 230 (class 1259 OID 25616)
-- Name: candidates; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.candidates (
    candidate_id integer NOT NULL,
    first_name character varying(50) NOT NULL,
    last_name character varying(50) NOT NULL,
    birth_date date NOT NULL,
    party_id integer DEFAULT 1 NOT NULL,
    CONSTRAINT candidates_birth_date_check CHECK ((date_part('year'::text, age((birth_date)::timestamp with time zone)) >= (21)::double precision))
);


ALTER TABLE public.candidates OWNER TO postgres;

--
-- TOC entry 229 (class 1259 OID 25615)
-- Name: candidates_candidate_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.candidates_candidate_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.candidates_candidate_id_seq OWNER TO postgres;

--
-- TOC entry 5031 (class 0 OID 0)
-- Dependencies: 229
-- Name: candidates_candidate_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.candidates_candidate_id_seq OWNED BY public.candidates.candidate_id;


--
-- TOC entry 231 (class 1259 OID 25627)
-- Name: election_candidates; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.election_candidates (
    election_id integer NOT NULL,
    candidate_id integer NOT NULL
);


ALTER TABLE public.election_candidates OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 25593)
-- Name: elections; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.elections (
    election_id integer NOT NULL,
    title character varying(100) NOT NULL,
    election_date date NOT NULL,
    status character varying(15),
    CONSTRAINT elections_status_check CHECK (((status)::text = ANY ((ARRAY['planned'::character varying, 'active'::character varying, 'finished'::character varying])::text[])))
);


ALTER TABLE public.elections OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 25592)
-- Name: elections_election_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.elections_election_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.elections_election_id_seq OWNER TO postgres;

--
-- TOC entry 5032 (class 0 OID 0)
-- Dependencies: 225
-- Name: elections_election_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.elections_election_id_seq OWNED BY public.elections.election_id;


--
-- TOC entry 220 (class 1259 OID 25545)
-- Name: municipalities; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.municipalities (
    municipality_id integer NOT NULL,
    name character varying(100) NOT NULL
);


ALTER TABLE public.municipalities OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 25544)
-- Name: municipalities_municipality_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.municipalities_municipality_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.municipalities_municipality_id_seq OWNER TO postgres;

--
-- TOC entry 5033 (class 0 OID 0)
-- Dependencies: 219
-- Name: municipalities_municipality_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.municipalities_municipality_id_seq OWNED BY public.municipalities.municipality_id;


--
-- TOC entry 228 (class 1259 OID 25604)
-- Name: political_parties; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.political_parties (
    party_id integer NOT NULL,
    name character varying(100) NOT NULL,
    founded_year integer,
    CONSTRAINT political_parties_founded_year_check CHECK ((founded_year > 1900))
);


ALTER TABLE public.political_parties OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 25603)
-- Name: political_parties_party_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.political_parties_party_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.political_parties_party_id_seq OWNER TO postgres;

--
-- TOC entry 5034 (class 0 OID 0)
-- Dependencies: 227
-- Name: political_parties_party_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.political_parties_party_id_seq OWNED BY public.political_parties.party_id;


--
-- TOC entry 222 (class 1259 OID 25556)
-- Name: polling_stations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.polling_stations (
    polling_station_id integer NOT NULL,
    municipality_id integer NOT NULL,
    name character varying(100) NOT NULL,
    capacity integer,
    CONSTRAINT polling_stations_capacity_check CHECK ((capacity > 0))
);


ALTER TABLE public.polling_stations OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 25555)
-- Name: polling_stations_polling_station_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.polling_stations_polling_station_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.polling_stations_polling_station_id_seq OWNER TO postgres;

--
-- TOC entry 5035 (class 0 OID 0)
-- Dependencies: 221
-- Name: polling_stations_polling_station_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.polling_stations_polling_station_id_seq OWNED BY public.polling_stations.polling_station_id;


--
-- TOC entry 236 (class 1259 OID 25707)
-- Name: roles; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.roles (
    role_id integer NOT NULL,
    role_name character varying(30) NOT NULL
);


ALTER TABLE public.roles OWNER TO postgres;

--
-- TOC entry 235 (class 1259 OID 25706)
-- Name: roles_role_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.roles_role_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.roles_role_id_seq OWNER TO postgres;

--
-- TOC entry 5036 (class 0 OID 0)
-- Dependencies: 235
-- Name: roles_role_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.roles_role_id_seq OWNED BY public.roles.role_id;


--
-- TOC entry 237 (class 1259 OID 25717)
-- Name: user_roles; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.user_roles (
    user_id integer NOT NULL,
    role_id integer NOT NULL
);


ALTER TABLE public.user_roles OWNER TO postgres;

--
-- TOC entry 234 (class 1259 OID 25693)
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(50) NOT NULL,
    password_hash text NOT NULL
);


ALTER TABLE public.users OWNER TO postgres;

--
-- TOC entry 233 (class 1259 OID 25692)
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_user_id_seq OWNER TO postgres;

--
-- TOC entry 5037 (class 0 OID 0)
-- Dependencies: 233
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- TOC entry 224 (class 1259 OID 25572)
-- Name: voters; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.voters (
    voter_id integer NOT NULL,
    personal_number character(10) NOT NULL,
    first_name character varying(50) NOT NULL,
    last_name character varying(50) NOT NULL,
    birth_date date NOT NULL,
    gender character(1),
    municipality_id integer,
    CONSTRAINT voters_birth_date_check CHECK ((date_part('year'::text, age((birth_date)::timestamp with time zone)) >= (18)::double precision)),
    CONSTRAINT voters_gender_check CHECK ((gender = ANY (ARRAY['M'::bpchar, 'F'::bpchar, 'O'::bpchar])))
);


ALTER TABLE public.voters OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 25571)
-- Name: voters_voter_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.voters_voter_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.voters_voter_id_seq OWNER TO postgres;

--
-- TOC entry 5038 (class 0 OID 0)
-- Dependencies: 223
-- Name: voters_voter_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.voters_voter_id_seq OWNED BY public.voters.voter_id;


--
-- TOC entry 239 (class 1259 OID 25754)
-- Name: votes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.votes (
    vote_id integer NOT NULL,
    voter_id integer NOT NULL,
    party_id integer NOT NULL,
    candidate1_id integer NOT NULL,
    candidate2_id integer NOT NULL,
    vote_time timestamp without time zone DEFAULT now() NOT NULL,
    vote_date timestamp without time zone DEFAULT now()
);


ALTER TABLE public.votes OWNER TO postgres;

--
-- TOC entry 238 (class 1259 OID 25753)
-- Name: votes_vote_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.votes_vote_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.votes_vote_id_seq OWNER TO postgres;

--
-- TOC entry 5039 (class 0 OID 0)
-- Dependencies: 238
-- Name: votes_vote_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.votes_vote_id_seq OWNED BY public.votes.vote_id;


--
-- TOC entry 4796 (class 2604 OID 25619)
-- Name: candidates candidate_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.candidates ALTER COLUMN candidate_id SET DEFAULT nextval('public.candidates_candidate_id_seq'::regclass);


--
-- TOC entry 4794 (class 2604 OID 25596)
-- Name: elections election_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.elections ALTER COLUMN election_id SET DEFAULT nextval('public.elections_election_id_seq'::regclass);


--
-- TOC entry 4791 (class 2604 OID 25548)
-- Name: municipalities municipality_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.municipalities ALTER COLUMN municipality_id SET DEFAULT nextval('public.municipalities_municipality_id_seq'::regclass);


--
-- TOC entry 4795 (class 2604 OID 25607)
-- Name: political_parties party_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.political_parties ALTER COLUMN party_id SET DEFAULT nextval('public.political_parties_party_id_seq'::regclass);


--
-- TOC entry 4792 (class 2604 OID 25559)
-- Name: polling_stations polling_station_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.polling_stations ALTER COLUMN polling_station_id SET DEFAULT nextval('public.polling_stations_polling_station_id_seq'::regclass);


--
-- TOC entry 4799 (class 2604 OID 25710)
-- Name: roles role_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.roles ALTER COLUMN role_id SET DEFAULT nextval('public.roles_role_id_seq'::regclass);


--
-- TOC entry 4798 (class 2604 OID 25696)
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- TOC entry 4793 (class 2604 OID 25575)
-- Name: voters voter_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.voters ALTER COLUMN voter_id SET DEFAULT nextval('public.voters_voter_id_seq'::regclass);


--
-- TOC entry 4800 (class 2604 OID 25757)
-- Name: votes vote_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.votes ALTER COLUMN vote_id SET DEFAULT nextval('public.votes_vote_id_seq'::regclass);


--
-- TOC entry 5018 (class 0 OID 25644)
-- Dependencies: 232
-- Data for Name: candidate_parties; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.candidate_parties (candidate_id, party_id) FROM stdin;
1	1
2	1
3	2
4	2
5	3
6	3
7	4
8	4
9	5
10	5
\.


--
-- TOC entry 5016 (class 0 OID 25616)
-- Dependencies: 230
-- Data for Name: candidates; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.candidates (candidate_id, first_name, last_name, birth_date, party_id) FROM stdin;
1	Arben	Krasniqi	1980-05-12	1
2	Luan	Berisha	1978-03-22	1
3	Driton	Hoxha	1985-07-01	1
4	Valon	Gashi	1982-11-09	1
5	Ilir	Mehmeti	1975-01-15	1
6	Besnik	Rama	1988-09-19	1
7	Mentor	Sadiku	1981-06-30	1
8	Alban	Shala	1984-12-05	1
9	Jeton	Ismaili	1979-08-14	1
10	Endrit	Kelmendi	1986-04-27	1
14	Trimi	Hajra	1996-01-14	8
\.


--
-- TOC entry 5017 (class 0 OID 25627)
-- Dependencies: 231
-- Data for Name: election_candidates; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.election_candidates (election_id, candidate_id) FROM stdin;
1	1
1	2
1	3
1	4
1	5
1	6
1	7
1	8
1	9
1	10
\.


--
-- TOC entry 5012 (class 0 OID 25593)
-- Dependencies: 226
-- Data for Name: elections; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.elections (election_id, title, election_date, status) FROM stdin;
1	Parliamentary Elections	2024-02-14	finished
2	Local Elections	2025-10-10	planned
\.


--
-- TOC entry 5006 (class 0 OID 25545)
-- Dependencies: 220
-- Data for Name: municipalities; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.municipalities (municipality_id, name) FROM stdin;
1	Prishtina
2	Prizreni
3	Peja
4	Gjakova
5	Ferizaj
6	Mitrovica
7	Gjilani
8	Vushtrria
9	Podujeva
10	Suhareka
\.


--
-- TOC entry 5014 (class 0 OID 25604)
-- Dependencies: 228
-- Data for Name: political_parties; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.political_parties (party_id, name, founded_year) FROM stdin;
1	Party A	2001
2	Party B	1999
3	Party C	2005
4	Party D	2010
5	Party E	2015
8	Party G	2023
\.


--
-- TOC entry 5008 (class 0 OID 25556)
-- Dependencies: 222
-- Data for Name: polling_stations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.polling_stations (polling_station_id, municipality_id, name, capacity) FROM stdin;
1	1	PS-01	800
2	1	PS-02	650
3	2	PS-01	700
4	2	PS-02	600
5	3	PS-01	500
6	3	PS-02	550
7	4	PS-01	450
8	4	PS-02	500
9	5	PS-01	600
10	5	PS-02	650
11	6	PS-01	400
12	6	PS-02	450
13	7	PS-01	550
14	7	PS-02	600
15	8	PS-01	350
16	8	PS-02	400
17	9	PS-01	500
18	9	PS-02	550
19	10	PS-01	450
20	10	PS-02	500
\.


--
-- TOC entry 5022 (class 0 OID 25707)
-- Dependencies: 236
-- Data for Name: roles; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.roles (role_id, role_name) FROM stdin;
1	ADMIN
2	OPERATOR
3	OBSERVER
\.


--
-- TOC entry 5023 (class 0 OID 25717)
-- Dependencies: 237
-- Data for Name: user_roles; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.user_roles (user_id, role_id) FROM stdin;
1	1
2	2
3	3
\.


--
-- TOC entry 5020 (class 0 OID 25693)
-- Dependencies: 234
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (user_id, username, password_hash) FROM stdin;
1	admin	hash1
2	operator1	hash2
3	observer	hash3
\.


--
-- TOC entry 5010 (class 0 OID 25572)
-- Dependencies: 224
-- Data for Name: voters; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.voters (voter_id, personal_number, first_name, last_name, birth_date, gender, municipality_id) FROM stdin;
1	1000000001	Arian	Hasani	1990-01-01	M	1
2	1000000002	Blerim	Tahiri	1989-02-02	M	2
3	1000000003	Elira	Rexhepi	1992-03-03	F	3
4	1000000004	Arta	Koci	1991-04-04	F	4
5	1000000005	Gent	Morina	1988-05-05	M	5
6	1000000006	Lira	Zeqiri	1993-06-06	F	6
7	1000000007	Altin	Syla	1990-07-07	M	7
8	1000000008	Rina	Halili	1994-08-08	F	8
9	1000000009	Fisnik	Bajrami	1987-09-09	M	9
10	1000000010	Sara	Kryeziu	1995-10-10	F	10
11	1000000011	Ardit	Leka	1991-01-11	M	1
12	1000000012	Erina	Dema	1992-02-12	F	2
13	1000000013	Florent	Qorri	1989-03-13	M	3
14	1000000014	Lindita	Berani	1990-04-14	F	4
15	1000000015	Bujar	Hoti	1987-05-15	M	5
16	1000000016	Rrezarta	Aliu	1993-06-16	F	6
17	1000000017	Visar	Kastrati	1988-07-17	M	7
18	1000000018	Donika	Gashi	1994-08-18	F	8
19	1000000019	Ilir	Shabani	1986-09-19	M	9
20	1000000020	Teuta	Selimi	1995-10-20	F	10
21	1000000021	Endri	Mustafa	1991-11-21	M	1
22	1000000022	Arta	Halimi	1992-12-22	F	2
23	1000000023	Leart	Sopi	1989-01-23	M	3
24	1000000024	Vlora	Kryeziu	1990-02-24	F	4
25	1000000025	Naim	Rexha	1987-03-25	M	5
26	1000000026	Egzona	Hoxhaj	1993-04-26	F	6
27	1000000027	Blend	Shala	1988-05-27	M	7
28	1000000028	Rina	Zogaj	1994-06-28	F	8
29	1000000029	Faton	Pllana	1986-07-29	M	9
30	1000000030	Era	Imeri	1995-08-30	F	10
31	1000000031	Bleron	Muriqi	1988-09-30	M	1
32	1000000032	Alma	Bajrami	1991-10-12	F	2
33	1000000033	Sokol	Llapashtica	1987-11-13	M	3
34	1000000034	Rita	Dervishi	1990-12-14	F	4
35	1000000035	Ardian	Gasholli	1989-01-15	M	5
36	1000000036	Valbona	Krasniqi	1993-02-16	F	6
37	1000000037	Bujar	Shoshi	1988-03-17	M	7
38	1000000038	Vjollca	Selmani	1994-04-18	F	8
39	1000000039	Edon	Nimani	1987-05-19	M	9
40	1000000040	Aferdita	Hajdari	1995-06-20	F	10
41	0000000000	Leutrim	Hajra	2006-01-13	M	1
\.


--
-- TOC entry 5025 (class 0 OID 25754)
-- Dependencies: 239
-- Data for Name: votes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.votes (vote_id, voter_id, party_id, candidate1_id, candidate2_id, vote_time, vote_date) FROM stdin;
3	1	1	1	2	2026-01-14 00:26:17.585643	2026-01-14 00:26:17.585643
8	33	1	1	1	2026-01-14 01:15:09.828111	2026-01-14 01:15:09.828111
9	4	1	1	2	2026-01-14 02:54:43.895132	2026-01-14 02:54:43.895132
10	30	1	9	5	2026-01-14 03:03:37.026644	2026-01-14 03:03:37.026644
\.


--
-- TOC entry 5040 (class 0 OID 0)
-- Dependencies: 229
-- Name: candidates_candidate_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.candidates_candidate_id_seq', 16, true);


--
-- TOC entry 5041 (class 0 OID 0)
-- Dependencies: 225
-- Name: elections_election_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.elections_election_id_seq', 2, true);


--
-- TOC entry 5042 (class 0 OID 0)
-- Dependencies: 219
-- Name: municipalities_municipality_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.municipalities_municipality_id_seq', 10, true);


--
-- TOC entry 5043 (class 0 OID 0)
-- Dependencies: 227
-- Name: political_parties_party_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.political_parties_party_id_seq', 9, true);


--
-- TOC entry 5044 (class 0 OID 0)
-- Dependencies: 221
-- Name: polling_stations_polling_station_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.polling_stations_polling_station_id_seq', 20, true);


--
-- TOC entry 5045 (class 0 OID 0)
-- Dependencies: 235
-- Name: roles_role_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.roles_role_id_seq', 3, true);


--
-- TOC entry 5046 (class 0 OID 0)
-- Dependencies: 233
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_user_id_seq', 3, true);


--
-- TOC entry 5047 (class 0 OID 0)
-- Dependencies: 223
-- Name: voters_voter_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.voters_voter_id_seq', 41, true);


--
-- TOC entry 5048 (class 0 OID 0)
-- Dependencies: 238
-- Name: votes_vote_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.votes_vote_id_seq', 10, true);


--
-- TOC entry 4832 (class 2606 OID 25650)
-- Name: candidate_parties candidate_parties_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.candidate_parties
    ADD CONSTRAINT candidate_parties_pkey PRIMARY KEY (candidate_id, party_id);


--
-- TOC entry 4828 (class 2606 OID 25626)
-- Name: candidates candidates_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.candidates
    ADD CONSTRAINT candidates_pkey PRIMARY KEY (candidate_id);


--
-- TOC entry 4830 (class 2606 OID 25633)
-- Name: election_candidates election_candidates_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.election_candidates
    ADD CONSTRAINT election_candidates_pkey PRIMARY KEY (election_id, candidate_id);


--
-- TOC entry 4822 (class 2606 OID 25602)
-- Name: elections elections_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.elections
    ADD CONSTRAINT elections_pkey PRIMARY KEY (election_id);


--
-- TOC entry 4810 (class 2606 OID 25554)
-- Name: municipalities municipalities_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.municipalities
    ADD CONSTRAINT municipalities_name_key UNIQUE (name);


--
-- TOC entry 4812 (class 2606 OID 25552)
-- Name: municipalities municipalities_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.municipalities
    ADD CONSTRAINT municipalities_pkey PRIMARY KEY (municipality_id);


--
-- TOC entry 4824 (class 2606 OID 25614)
-- Name: political_parties political_parties_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.political_parties
    ADD CONSTRAINT political_parties_name_key UNIQUE (name);


--
-- TOC entry 4826 (class 2606 OID 25612)
-- Name: political_parties political_parties_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.political_parties
    ADD CONSTRAINT political_parties_pkey PRIMARY KEY (party_id);


--
-- TOC entry 4815 (class 2606 OID 25565)
-- Name: polling_stations polling_stations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.polling_stations
    ADD CONSTRAINT polling_stations_pkey PRIMARY KEY (polling_station_id);


--
-- TOC entry 4838 (class 2606 OID 25714)
-- Name: roles roles_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_pkey PRIMARY KEY (role_id);


--
-- TOC entry 4840 (class 2606 OID 25716)
-- Name: roles roles_role_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_role_name_key UNIQUE (role_name);


--
-- TOC entry 4842 (class 2606 OID 25723)
-- Name: user_roles user_roles_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_roles
    ADD CONSTRAINT user_roles_pkey PRIMARY KEY (user_id, role_id);


--
-- TOC entry 4834 (class 2606 OID 25703)
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- TOC entry 4836 (class 2606 OID 25705)
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- TOC entry 4818 (class 2606 OID 25586)
-- Name: voters voters_personal_number_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.voters
    ADD CONSTRAINT voters_personal_number_key UNIQUE (personal_number);


--
-- TOC entry 4820 (class 2606 OID 25584)
-- Name: voters voters_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.voters
    ADD CONSTRAINT voters_pkey PRIMARY KEY (voter_id);


--
-- TOC entry 4844 (class 2606 OID 25766)
-- Name: votes votes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.votes
    ADD CONSTRAINT votes_pkey PRIMARY KEY (vote_id);


--
-- TOC entry 4813 (class 1259 OID 25734)
-- Name: idx_polling_municipality; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_polling_municipality ON public.polling_stations USING btree (municipality_id);


--
-- TOC entry 4816 (class 1259 OID 25735)
-- Name: idx_voters_personal_number; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_voters_personal_number ON public.voters USING btree (personal_number);


--
-- TOC entry 4850 (class 2606 OID 25651)
-- Name: candidate_parties candidate_parties_candidate_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.candidate_parties
    ADD CONSTRAINT candidate_parties_candidate_id_fkey FOREIGN KEY (candidate_id) REFERENCES public.candidates(candidate_id) ON DELETE CASCADE;


--
-- TOC entry 4851 (class 2606 OID 25656)
-- Name: candidate_parties candidate_parties_party_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.candidate_parties
    ADD CONSTRAINT candidate_parties_party_id_fkey FOREIGN KEY (party_id) REFERENCES public.political_parties(party_id) ON DELETE CASCADE;


--
-- TOC entry 4848 (class 2606 OID 25639)
-- Name: election_candidates election_candidates_candidate_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.election_candidates
    ADD CONSTRAINT election_candidates_candidate_id_fkey FOREIGN KEY (candidate_id) REFERENCES public.candidates(candidate_id) ON DELETE CASCADE;


--
-- TOC entry 4849 (class 2606 OID 25634)
-- Name: election_candidates election_candidates_election_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.election_candidates
    ADD CONSTRAINT election_candidates_election_id_fkey FOREIGN KEY (election_id) REFERENCES public.elections(election_id) ON DELETE CASCADE;


--
-- TOC entry 4847 (class 2606 OID 32768)
-- Name: candidates fk_candidates_party; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.candidates
    ADD CONSTRAINT fk_candidates_party FOREIGN KEY (party_id) REFERENCES public.political_parties(party_id) ON DELETE CASCADE;


--
-- TOC entry 4845 (class 2606 OID 25566)
-- Name: polling_stations polling_stations_municipality_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.polling_stations
    ADD CONSTRAINT polling_stations_municipality_id_fkey FOREIGN KEY (municipality_id) REFERENCES public.municipalities(municipality_id) ON DELETE CASCADE;


--
-- TOC entry 4852 (class 2606 OID 25729)
-- Name: user_roles user_roles_role_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_roles
    ADD CONSTRAINT user_roles_role_id_fkey FOREIGN KEY (role_id) REFERENCES public.roles(role_id) ON DELETE CASCADE;


--
-- TOC entry 4853 (class 2606 OID 25724)
-- Name: user_roles user_roles_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_roles
    ADD CONSTRAINT user_roles_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id) ON DELETE CASCADE;


--
-- TOC entry 4846 (class 2606 OID 25587)
-- Name: voters voters_municipality_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.voters
    ADD CONSTRAINT voters_municipality_id_fkey FOREIGN KEY (municipality_id) REFERENCES public.municipalities(municipality_id);


--
-- TOC entry 4854 (class 2606 OID 25777)
-- Name: votes votes_candidate1_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.votes
    ADD CONSTRAINT votes_candidate1_id_fkey FOREIGN KEY (candidate1_id) REFERENCES public.candidates(candidate_id);


--
-- TOC entry 4855 (class 2606 OID 25782)
-- Name: votes votes_candidate2_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.votes
    ADD CONSTRAINT votes_candidate2_id_fkey FOREIGN KEY (candidate2_id) REFERENCES public.candidates(candidate_id);


--
-- TOC entry 4856 (class 2606 OID 25772)
-- Name: votes votes_party_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.votes
    ADD CONSTRAINT votes_party_id_fkey FOREIGN KEY (party_id) REFERENCES public.political_parties(party_id);


--
-- TOC entry 4857 (class 2606 OID 25767)
-- Name: votes votes_voter_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.votes
    ADD CONSTRAINT votes_voter_id_fkey FOREIGN KEY (voter_id) REFERENCES public.voters(voter_id);


-- Completed on 2026-01-20 23:54:30

--
-- PostgreSQL database dump complete
--

\unrestrict sD6dFLPX1qfPk18czM2FeBZTTMiz8o2gbtQC8rxoyJ006Cg1SMHfA0mrBeFlUHS

