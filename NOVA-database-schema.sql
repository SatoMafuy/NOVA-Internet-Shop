--
-- PostgreSQL database dump
--

-- Dumped from database version 13.7
-- Dumped by pg_dump version 16.0

-- Started on 2026-11-17 14:50:32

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
-- TOC entry 5 (class 2615 OID 2200)
-- Name: public; Type: SCHEMA; Schema: -; Owner: postgres
--

-- *not* creating schema, since initdb creates it



SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 241 (class 1259 OID 441183)
-- Name: Avtorizaciya; Type: TABLE; Schema: public; Owner: 23ip_219
--

CREATE TABLE public."Avtorizaciya" (
    "Avtorizaciya_id" integer NOT NULL,
    login character varying(50) NOT NULL,
    parol character varying(255) NOT NULL,
    izobratenie_profilya character varying(255),
    pokupateli_id integer,
    tip_akkaunta_id integer NOT NULL
);



--
-- TOC entry 240 (class 1259 OID 441181)
-- Name: Avtorizaciya_Avtorizaciya_id_seq; Type: SEQUENCE; Schema: public; Owner: 23ip_219
--

CREATE SEQUENCE public."Avtorizaciya_Avtorizaciya_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--
-- TOC entry 3251 (class 0 OID 0)
-- Dependencies: 240
-- Name: Avtorizaciya_Avtorizaciya_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: 23ip_219
--

ALTER SEQUENCE public."Avtorizaciya_Avtorizaciya_id_seq" OWNED BY public."Avtorizaciya"."Avtorizaciya_id";


--
-- TOC entry 233 (class 1259 OID 441148)
-- Name: Dostavka; Type: TABLE; Schema: public; Owner: 23ip_219
--

CREATE TABLE public."Dostavka" (
    "Dostavka_id" integer NOT NULL,
    adress text NOT NULL,
    data date,
    status_dostavki integer NOT NULL,
    "Zakazi_id" integer
);



--
-- TOC entry 232 (class 1259 OID 441146)
-- Name: Dostavka_Dostavka_id_seq; Type: SEQUENCE; Schema: public; Owner: 23ip_219
--

CREATE SEQUENCE public."Dostavka_Dostavka_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--
-- TOC entry 3252 (class 0 OID 0)
-- Dependencies: 232
-- Name: Dostavka_Dostavka_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: 23ip_219
--

ALTER SEQUENCE public."Dostavka_Dostavka_id_seq" OWNED BY public."Dostavka"."Dostavka_id";


--
-- TOC entry 227 (class 1259 OID 441118)
-- Name: Kategorii; Type: TABLE; Schema: public; Owner: 23ip_219
--

CREATE TABLE public."Kategorii" (
    "Kategorii_id" integer NOT NULL,
    nazvanie character varying(100) NOT NULL,
    opisanie text
);



--
-- TOC entry 226 (class 1259 OID 441116)
-- Name: Kategorii_Kategorii_id_seq; Type: SEQUENCE; Schema: public; Owner: 23ip_219
--

CREATE SEQUENCE public."Kategorii_Kategorii_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--
-- TOC entry 3253 (class 0 OID 0)
-- Dependencies: 226
-- Name: Kategorii_Kategorii_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: 23ip_219
--

ALTER SEQUENCE public."Kategorii_Kategorii_id_seq" OWNED BY public."Kategorii"."Kategorii_id";


--
-- TOC entry 216 (class 1259 OID 433899)
-- Name: Klienti; Type: TABLE; Schema: public; Owner: 23ip_219
--

CREATE TABLE public."Klienti" (
    "ID" integer NOT NULL,
    "Surname" character varying(40) NOT NULL,
    "Name" character varying(40) NOT NULL,
    "Patronymic" character varying(40) NOT NULL,
    "Date_of_birth" date NOT NULL,
    "Telephone" character varying(11) NOT NULL,
    "Address" character varying(100) NOT NULL,
    "Apartment" "char" NOT NULL
);



--
-- TOC entry 219 (class 1259 OID 434080)
-- Name: Klienti_ID_seq; Type: SEQUENCE; Schema: public; Owner: 23ip_219
--

ALTER TABLE public."Klienti" ALTER COLUMN "ID" ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public."Klienti_ID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 231 (class 1259 OID 441140)
-- Name: Oplata; Type: TABLE; Schema: public; Owner: 23ip_219
--

CREATE TABLE public."Oplata" (
    "Oplata_id" integer NOT NULL,
    data_oplaty date,
    summa numeric(10,2) NOT NULL,
    zakaz_id integer NOT NULL,
    atatus_oplati_id integer NOT NULL,
    vid_oplati_id integer NOT NULL
);



--
-- TOC entry 230 (class 1259 OID 441138)
-- Name: Oplata_Oplata_id_seq; Type: SEQUENCE; Schema: public; Owner: 23ip_219
--

CREATE SEQUENCE public."Oplata_Oplata_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--
-- TOC entry 3254 (class 0 OID 0)
-- Dependencies: 230
-- Name: Oplata_Oplata_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: 23ip_219
--

ALTER SEQUENCE public."Oplata_Oplata_id_seq" OWNED BY public."Oplata"."Oplata_id";


--
-- TOC entry 218 (class 1259 OID 433938)
-- Name: Otchet po oplate; Type: TABLE; Schema: public; Owner: 23ip_219
--

CREATE TABLE public."Otchet po oplate" (
    "ID" integer NOT NULL,
    "Client_ID" integer NOT NULL,
    "Period" character varying NOT NULL,
    "Accrued" numeric(6,2) NOT NULL,
    "Pald" numeric(6,2)
);



--
-- TOC entry 217 (class 1259 OID 433936)
-- Name: Otchet po oplate_ID_seq; Type: SEQUENCE; Schema: public; Owner: 23ip_219
--

ALTER TABLE public."Otchet po oplate" ALTER COLUMN "ID" ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public."Otchet po oplate_ID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 221 (class 1259 OID 441091)
-- Name: Pokupateli; Type: TABLE; Schema: public; Owner: 23ip_219
--

CREATE TABLE public."Pokupateli" (
    "Pokupateli_id" integer NOT NULL,
    name character varying(50) NOT NULL,
    familiy character varying(50) NOT NULL,
    otchestvo character varying(50),
    telefon character varying(20) NOT NULL,
    pochta character varying(100) NOT NULL,
    adress text
);



--
-- TOC entry 220 (class 1259 OID 441089)
-- Name: Pokupateli_Pokupateli_id_seq; Type: SEQUENCE; Schema: public; Owner: 23ip_219
--

CREATE SEQUENCE public."Pokupateli_Pokupateli_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--
-- TOC entry 3255 (class 0 OID 0)
-- Dependencies: 220
-- Name: Pokupateli_Pokupateli_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: 23ip_219
--

ALTER SEQUENCE public."Pokupateli_Pokupateli_id_seq" OWNED BY public."Pokupateli"."Pokupateli_id";


--
-- TOC entry 225 (class 1259 OID 441110)
-- Name: Sostav_zakaza; Type: TABLE; Schema: public; Owner: 23ip_219
--

CREATE TABLE public."Sostav_zakaza" (
    "Sostav_zakaza_id" integer NOT NULL,
    kolichestvo integer NOT NULL,
    cena_na_moment_zakaza numeric(10,2) NOT NULL,
    "Zakazi_ id" integer NOT NULL,
    "Tovar_id" integer NOT NULL
);



--
-- TOC entry 224 (class 1259 OID 441108)
-- Name: Sostav_zakaza_Sostav_zakaza_id_seq; Type: SEQUENCE; Schema: public; Owner: 23ip_219
--

CREATE SEQUENCE public."Sostav_zakaza_Sostav_zakaza_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--
-- TOC entry 3256 (class 0 OID 0)
-- Dependencies: 224
-- Name: Sostav_zakaza_Sostav_zakaza_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: 23ip_219
--

ALTER SEQUENCE public."Sostav_zakaza_Sostav_zakaza_id_seq" OWNED BY public."Sostav_zakaza"."Sostav_zakaza_id";


--
-- TOC entry 239 (class 1259 OID 441175)
-- Name: Status_dostavki; Type: TABLE; Schema: public; Owner: 23ip_219
--

CREATE TABLE public."Status_dostavki" (
    "Status_dostavki_id" integer NOT NULL,
    nazvanie character varying(50) NOT NULL
);



--
-- TOC entry 238 (class 1259 OID 441173)
-- Name: Status_dostavki_Status_dostavki_id_seq; Type: SEQUENCE; Schema: public; Owner: 23ip_219
--

CREATE SEQUENCE public."Status_dostavki_Status_dostavki_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--
-- TOC entry 3257 (class 0 OID 0)
-- Dependencies: 238
-- Name: Status_dostavki_Status_dostavki_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: 23ip_219
--

ALTER SEQUENCE public."Status_dostavki_Status_dostavki_id_seq" OWNED BY public."Status_dostavki"."Status_dostavki_id";


--
-- TOC entry 237 (class 1259 OID 441167)
-- Name: Status_oplati; Type: TABLE; Schema: public; Owner: 23ip_219
--

CREATE TABLE public."Status_oplati" (
    "Status_oplati_id" integer NOT NULL,
    nazvanie character varying(50) NOT NULL
);



--
-- TOC entry 236 (class 1259 OID 441165)
-- Name: Status_oplati_Status_oplati_id_seq; Type: SEQUENCE; Schema: public; Owner: 23ip_219
--

CREATE SEQUENCE public."Status_oplati_Status_oplati_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--
-- TOC entry 3258 (class 0 OID 0)
-- Dependencies: 236
-- Name: Status_oplati_Status_oplati_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: 23ip_219
--

ALTER SEQUENCE public."Status_oplati_Status_oplati_id_seq" OWNED BY public."Status_oplati"."Status_oplati_id";


--
-- TOC entry 235 (class 1259 OID 441159)
-- Name: Status_zakazov; Type: TABLE; Schema: public; Owner: 23ip_219
--

CREATE TABLE public."Status_zakazov" (
    "Status_zakazov_id" integer NOT NULL,
    nazvanie character varying(50) NOT NULL
);



--
-- TOC entry 234 (class 1259 OID 441157)
-- Name: Status_zakazov_Status_zakazov_id_seq; Type: SEQUENCE; Schema: public; Owner: 23ip_219
--

CREATE SEQUENCE public."Status_zakazov_Status_zakazov_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--
-- TOC entry 3259 (class 0 OID 0)
-- Dependencies: 234
-- Name: Status_zakazov_Status_zakazov_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: 23ip_219
--

ALTER SEQUENCE public."Status_zakazov_Status_zakazov_id_seq" OWNED BY public."Status_zakazov"."Status_zakazov_id";


--
-- TOC entry 245 (class 1259 OID 441202)
-- Name: Tip_akkaunta; Type: TABLE; Schema: public; Owner: 23ip_219
--

CREATE TABLE public."Tip_akkaunta" (
    "Tip_akkaunta_id" integer NOT NULL,
    nazvanie character varying(50) NOT NULL
);



--
-- TOC entry 244 (class 1259 OID 441200)
-- Name: Tip_akkaunta_Tip_akkaunta_id_seq; Type: SEQUENCE; Schema: public; Owner: 23ip_219
--

CREATE SEQUENCE public."Tip_akkaunta_Tip_akkaunta_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--
-- TOC entry 3260 (class 0 OID 0)
-- Dependencies: 244
-- Name: Tip_akkaunta_Tip_akkaunta_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: 23ip_219
--

ALTER SEQUENCE public."Tip_akkaunta_Tip_akkaunta_id_seq" OWNED BY public."Tip_akkaunta"."Tip_akkaunta_id";


--
-- TOC entry 229 (class 1259 OID 441129)
-- Name: Tovar; Type: TABLE; Schema: public; Owner: 23ip_219
--

CREATE TABLE public."Tovar" (
    "Tovar_id" integer NOT NULL,
    nazvanie character varying(100) NOT NULL,
    cena numeric(10,2) NOT NULL,
    opisanie text,
    kolichestvo_na_sklade integer NOT NULL,
    status integer NOT NULL,
    "Kategorii_id" integer
);



--
-- TOC entry 228 (class 1259 OID 441127)
-- Name: Tovar_Tovar_id_seq; Type: SEQUENCE; Schema: public; Owner: 23ip_219
--

CREATE SEQUENCE public."Tovar_Tovar_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--
-- TOC entry 3261 (class 0 OID 0)
-- Dependencies: 228
-- Name: Tovar_Tovar_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: 23ip_219
--

ALTER SEQUENCE public."Tovar_Tovar_id_seq" OWNED BY public."Tovar"."Tovar_id";


--
-- TOC entry 243 (class 1259 OID 441194)
-- Name: Vid_oplaty; Type: TABLE; Schema: public; Owner: 23ip_219
--

CREATE TABLE public."Vid_oplaty" (
    "Vid_oplaty_id" integer NOT NULL,
    nazvanie character varying(50) NOT NULL
);



--
-- TOC entry 242 (class 1259 OID 441192)
-- Name: Vid_oplaty_Vid_oplaty_id_seq; Type: SEQUENCE; Schema: public; Owner: 23ip_219
--

CREATE SEQUENCE public."Vid_oplaty_Vid_oplaty_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--
-- TOC entry 3262 (class 0 OID 0)
-- Dependencies: 242
-- Name: Vid_oplaty_Vid_oplaty_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: 23ip_219
--

ALTER SEQUENCE public."Vid_oplaty_Vid_oplaty_id_seq" OWNED BY public."Vid_oplaty"."Vid_oplaty_id";


--
-- TOC entry 223 (class 1259 OID 441102)
-- Name: Zakazi; Type: TABLE; Schema: public; Owner: 23ip_219
--

CREATE TABLE public."Zakazi" (
    "Zakazi_id" integer NOT NULL,
    data date NOT NULL,
    obshaya_summa numeric(10,2) NOT NULL,
    "Pokupateli_id" integer NOT NULL,
    status_zakazov_id integer NOT NULL
);



--
-- TOC entry 222 (class 1259 OID 441100)
-- Name: Zakazi_Zakazi_id_seq; Type: SEQUENCE; Schema: public; Owner: 23ip_219
--

CREATE SEQUENCE public."Zakazi_Zakazi_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--
-- TOC entry 3263 (class 0 OID 0)
-- Dependencies: 222
-- Name: Zakazi_Zakazi_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: 23ip_219
--

ALTER SEQUENCE public."Zakazi_Zakazi_id_seq" OWNED BY public."Zakazi"."Zakazi_id";


--
-- TOC entry 203 (class 1259 OID 323842)
-- Name: books; Type: TABLE; Schema: public; Owner: 23ip_219
--

CREATE TABLE public.books (
    book_id integer NOT NULL,
    title character varying(200) NOT NULL,
    author integer,
    genre_id integer,
    publication_year integer,
    isbn character varying(20),
    description text,
    publisher_id integer,
    unit_id integer,
    price numeric
);



--
-- TOC entry 202 (class 1259 OID 323840)
-- Name: books_book_id_seq; Type: SEQUENCE; Schema: public; Owner: 23ip_219
--

ALTER TABLE public.books ALTER COLUMN book_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.books_book_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 201 (class 1259 OID 323833)
-- Name: genres; Type: TABLE; Schema: public; Owner: 23ip_219
--

CREATE TABLE public.genres (
    genre_id integer NOT NULL,
    genre_name character varying(100) NOT NULL
);



--
-- TOC entry 200 (class 1259 OID 323831)
-- Name: genres_genre_id_seq; Type: SEQUENCE; Schema: public; Owner: 23ip_219
--

ALTER TABLE public.genres ALTER COLUMN genre_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.genres_genre_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 215 (class 1259 OID 328618)
-- Name: order_items; Type: TABLE; Schema: public; Owner: 23ip_219
--

CREATE TABLE public.order_items (
    position_id integer NOT NULL,
    amount numeric NOT NULL,
    unit_id integer,
    order_id integer NOT NULL,
    book_id integer NOT NULL
);



--
-- TOC entry 214 (class 1259 OID 328616)
-- Name: order_items_position_id_seq; Type: SEQUENCE; Schema: public; Owner: 23ip_219
--

ALTER TABLE public.order_items ALTER COLUMN position_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.order_items_position_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 213 (class 1259 OID 328531)
-- Name: orders; Type: TABLE; Schema: public; Owner: 23ip_219
--

CREATE TABLE public.orders (
    order_id integer NOT NULL,
    order_date timestamp without time zone NOT NULL,
    status character varying NOT NULL,
    user_id integer
);



--
-- TOC entry 212 (class 1259 OID 328529)
-- Name: orders_order_id_seq; Type: SEQUENCE; Schema: public; Owner: 23ip_219
--

ALTER TABLE public.orders ALTER COLUMN order_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.orders_order_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 209 (class 1259 OID 328414)
-- Name: publishers; Type: TABLE; Schema: public; Owner: 23ip_219
--

CREATE TABLE public.publishers (
    publisher_id integer NOT NULL,
    publisher_name character varying NOT NULL,
    phone character varying,
    address text
);



--
-- TOC entry 208 (class 1259 OID 328412)
-- Name: publishers_publisher_id_seq; Type: SEQUENCE; Schema: public; Owner: 23ip_219
--

ALTER TABLE public.publishers ALTER COLUMN publisher_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.publishers_publisher_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 205 (class 1259 OID 328341)
-- Name: roles; Type: TABLE; Schema: public; Owner: 23ip_219
--

CREATE TABLE public.roles (
    role_id integer NOT NULL,
    role_name character varying NOT NULL
);



--
-- TOC entry 204 (class 1259 OID 328339)
-- Name: roles_role_id_seq; Type: SEQUENCE; Schema: public; Owner: 23ip_219
--

ALTER TABLE public.roles ALTER COLUMN role_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.roles_role_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 207 (class 1259 OID 328379)
-- Name: units; Type: TABLE; Schema: public; Owner: 23ip_219
--

CREATE TABLE public.units (
    unit_id integer NOT NULL,
    unit_name character varying NOT NULL
);



--
-- TOC entry 206 (class 1259 OID 328377)
-- Name: units_unit_id_seq; Type: SEQUENCE; Schema: public; Owner: 23ip_219
--

ALTER TABLE public.units ALTER COLUMN unit_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.units_unit_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 211 (class 1259 OID 328486)
-- Name: users; Type: TABLE; Schema: public; Owner: 23ip_219
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    login character varying NOT NULL,
    password character varying NOT NULL,
    surname character varying,
    first_name character varying,
    patronymic character varying,
    role_id integer
);



--
-- TOC entry 210 (class 1259 OID 328484)
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: 23ip_219
--

ALTER TABLE public.users ALTER COLUMN user_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.users_user_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 2997 (class 2604 OID 441186)
-- Name: Avtorizaciya Avtorizaciya_id; Type: DEFAULT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public."Avtorizaciya" ALTER COLUMN "Avtorizaciya_id" SET DEFAULT nextval('public."Avtorizaciya_Avtorizaciya_id_seq"'::regclass);


--
-- TOC entry 2993 (class 2604 OID 441151)
-- Name: Dostavka Dostavka_id; Type: DEFAULT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public."Dostavka" ALTER COLUMN "Dostavka_id" SET DEFAULT nextval('public."Dostavka_Dostavka_id_seq"'::regclass);


--
-- TOC entry 2990 (class 2604 OID 441121)
-- Name: Kategorii Kategorii_id; Type: DEFAULT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public."Kategorii" ALTER COLUMN "Kategorii_id" SET DEFAULT nextval('public."Kategorii_Kategorii_id_seq"'::regclass);


--
-- TOC entry 2992 (class 2604 OID 441143)
-- Name: Oplata Oplata_id; Type: DEFAULT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public."Oplata" ALTER COLUMN "Oplata_id" SET DEFAULT nextval('public."Oplata_Oplata_id_seq"'::regclass);


--
-- TOC entry 2987 (class 2604 OID 441094)
-- Name: Pokupateli Pokupateli_id; Type: DEFAULT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public."Pokupateli" ALTER COLUMN "Pokupateli_id" SET DEFAULT nextval('public."Pokupateli_Pokupateli_id_seq"'::regclass);


--
-- TOC entry 2989 (class 2604 OID 441113)
-- Name: Sostav_zakaza Sostav_zakaza_id; Type: DEFAULT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public."Sostav_zakaza" ALTER COLUMN "Sostav_zakaza_id" SET DEFAULT nextval('public."Sostav_zakaza_Sostav_zakaza_id_seq"'::regclass);


--
-- TOC entry 2996 (class 2604 OID 441178)
-- Name: Status_dostavki Status_dostavki_id; Type: DEFAULT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public."Status_dostavki" ALTER COLUMN "Status_dostavki_id" SET DEFAULT nextval('public."Status_dostavki_Status_dostavki_id_seq"'::regclass);


--
-- TOC entry 2995 (class 2604 OID 441170)
-- Name: Status_oplati Status_oplati_id; Type: DEFAULT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public."Status_oplati" ALTER COLUMN "Status_oplati_id" SET DEFAULT nextval('public."Status_oplati_Status_oplati_id_seq"'::regclass);


--
-- TOC entry 2994 (class 2604 OID 441162)
-- Name: Status_zakazov Status_zakazov_id; Type: DEFAULT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public."Status_zakazov" ALTER COLUMN "Status_zakazov_id" SET DEFAULT nextval('public."Status_zakazov_Status_zakazov_id_seq"'::regclass);


--
-- TOC entry 2999 (class 2604 OID 441205)
-- Name: Tip_akkaunta Tip_akkaunta_id; Type: DEFAULT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public."Tip_akkaunta" ALTER COLUMN "Tip_akkaunta_id" SET DEFAULT nextval('public."Tip_akkaunta_Tip_akkaunta_id_seq"'::regclass);


--
-- TOC entry 2991 (class 2604 OID 441132)
-- Name: Tovar Tovar_id; Type: DEFAULT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public."Tovar" ALTER COLUMN "Tovar_id" SET DEFAULT nextval('public."Tovar_Tovar_id_seq"'::regclass);


--
-- TOC entry 2998 (class 2604 OID 441197)
-- Name: Vid_oplaty Vid_oplaty_id; Type: DEFAULT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public."Vid_oplaty" ALTER COLUMN "Vid_oplaty_id" SET DEFAULT nextval('public."Vid_oplaty_Vid_oplaty_id_seq"'::regclass);


--
-- TOC entry 2988 (class 2604 OID 441105)
-- Name: Zakazi Zakazi_id; Type: DEFAULT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public."Zakazi" ALTER COLUMN "Zakazi_id" SET DEFAULT nextval('public."Zakazi_Zakazi_id_seq"'::regclass);


--
-- TOC entry 3240 (class 0 OID 441183)
-- Dependencies: 241
-- Data for Name: Avtorizaciya; Type: TABLE DATA; Schema: public; Owner: 23ip_219
--



--
-- TOC entry 3232 (class 0 OID 441148)
-- Dependencies: 233
-- Data for Name: Dostavka; Type: TABLE DATA; Schema: public; Owner: 23ip_219
--



--
-- TOC entry 3226 (class 0 OID 441118)
-- Dependencies: 227
-- Data for Name: Kategorii; Type: TABLE DATA; Schema: public; Owner: 23ip_219
--



--
-- TOC entry 3215 (class 0 OID 433899)
-- Dependencies: 216
-- Data for Name: Klienti; Type: TABLE DATA; Schema: public; Owner: 23ip_219
--



--
-- TOC entry 3230 (class 0 OID 441140)
-- Dependencies: 231
-- Data for Name: Oplata; Type: TABLE DATA; Schema: public; Owner: 23ip_219
--



--
-- TOC entry 3217 (class 0 OID 433938)
-- Dependencies: 218
-- Data for Name: Otchet po oplate; Type: TABLE DATA; Schema: public; Owner: 23ip_219
--



--
-- TOC entry 3220 (class 0 OID 441091)
-- Dependencies: 221
-- Data for Name: Pokupateli; Type: TABLE DATA; Schema: public; Owner: 23ip_219
--



--
-- TOC entry 3224 (class 0 OID 441110)
-- Dependencies: 225
-- Data for Name: Sostav_zakaza; Type: TABLE DATA; Schema: public; Owner: 23ip_219
--



--
-- TOC entry 3238 (class 0 OID 441175)
-- Dependencies: 239
-- Data for Name: Status_dostavki; Type: TABLE DATA; Schema: public; Owner: 23ip_219
--



--
-- TOC entry 3236 (class 0 OID 441167)
-- Dependencies: 237
-- Data for Name: Status_oplati; Type: TABLE DATA; Schema: public; Owner: 23ip_219
--



--
-- TOC entry 3234 (class 0 OID 441159)
-- Dependencies: 235
-- Data for Name: Status_zakazov; Type: TABLE DATA; Schema: public; Owner: 23ip_219
--



--
-- TOC entry 3244 (class 0 OID 441202)
-- Dependencies: 245
-- Data for Name: Tip_akkaunta; Type: TABLE DATA; Schema: public; Owner: 23ip_219
--



--
-- TOC entry 3228 (class 0 OID 441129)
-- Dependencies: 229
-- Data for Name: Tovar; Type: TABLE DATA; Schema: public; Owner: 23ip_219
--



--
-- TOC entry 3242 (class 0 OID 441194)
-- Dependencies: 243
-- Data for Name: Vid_oplaty; Type: TABLE DATA; Schema: public; Owner: 23ip_219
--



--
-- TOC entry 3222 (class 0 OID 441102)
-- Dependencies: 223
-- Data for Name: Zakazi; Type: TABLE DATA; Schema: public; Owner: 23ip_219
--



--
-- TOC entry 3202 (class 0 OID 323842)
-- Dependencies: 203
-- Data for Name: books; Type: TABLE DATA; Schema: public; Owner: 23ip_219
--



--
-- TOC entry 3200 (class 0 OID 323833)
-- Dependencies: 201
-- Data for Name: genres; Type: TABLE DATA; Schema: public; Owner: 23ip_219
--



--
-- TOC entry 3214 (class 0 OID 328618)
-- Dependencies: 215
-- Data for Name: order_items; Type: TABLE DATA; Schema: public; Owner: 23ip_219
--



--
-- TOC entry 3212 (class 0 OID 328531)
-- Dependencies: 213
-- Data for Name: orders; Type: TABLE DATA; Schema: public; Owner: 23ip_219
--



--
-- TOC entry 3208 (class 0 OID 328414)
-- Dependencies: 209
-- Data for Name: publishers; Type: TABLE DATA; Schema: public; Owner: 23ip_219
--



--
-- TOC entry 3204 (class 0 OID 328341)
-- Dependencies: 205
-- Data for Name: roles; Type: TABLE DATA; Schema: public; Owner: 23ip_219
--



--
-- TOC entry 3206 (class 0 OID 328379)
-- Dependencies: 207
-- Data for Name: units; Type: TABLE DATA; Schema: public; Owner: 23ip_219
--



--
-- TOC entry 3210 (class 0 OID 328486)
-- Dependencies: 211
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: 23ip_219
--



--
-- TOC entry 3264 (class 0 OID 0)
-- Dependencies: 240
-- Name: Avtorizaciya_Avtorizaciya_id_seq; Type: SEQUENCE SET; Schema: public; Owner: 23ip_219
--

SELECT pg_catalog.setval('public."Avtorizaciya_Avtorizaciya_id_seq"', 1, false);


--
-- TOC entry 3265 (class 0 OID 0)
-- Dependencies: 232
-- Name: Dostavka_Dostavka_id_seq; Type: SEQUENCE SET; Schema: public; Owner: 23ip_219
--

SELECT pg_catalog.setval('public."Dostavka_Dostavka_id_seq"', 1, true);


--
-- TOC entry 3266 (class 0 OID 0)
-- Dependencies: 226
-- Name: Kategorii_Kategorii_id_seq; Type: SEQUENCE SET; Schema: public; Owner: 23ip_219
--

SELECT pg_catalog.setval('public."Kategorii_Kategorii_id_seq"', 4, true);


--
-- TOC entry 3267 (class 0 OID 0)
-- Dependencies: 219
-- Name: Klienti_ID_seq; Type: SEQUENCE SET; Schema: public; Owner: 23ip_219
--

SELECT pg_catalog.setval('public."Klienti_ID_seq"', 1, false);


--
-- TOC entry 3268 (class 0 OID 0)
-- Dependencies: 230
-- Name: Oplata_Oplata_id_seq; Type: SEQUENCE SET; Schema: public; Owner: 23ip_219
--

SELECT pg_catalog.setval('public."Oplata_Oplata_id_seq"', 1, false);


--
-- TOC entry 3269 (class 0 OID 0)
-- Dependencies: 217
-- Name: Otchet po oplate_ID_seq; Type: SEQUENCE SET; Schema: public; Owner: 23ip_219
--

SELECT pg_catalog.setval('public."Otchet po oplate_ID_seq"', 9, true);


--
-- TOC entry 3270 (class 0 OID 0)
-- Dependencies: 220
-- Name: Pokupateli_Pokupateli_id_seq; Type: SEQUENCE SET; Schema: public; Owner: 23ip_219
--

SELECT pg_catalog.setval('public."Pokupateli_Pokupateli_id_seq"', 3, true);


--
-- TOC entry 3271 (class 0 OID 0)
-- Dependencies: 224
-- Name: Sostav_zakaza_Sostav_zakaza_id_seq; Type: SEQUENCE SET; Schema: public; Owner: 23ip_219
--

SELECT pg_catalog.setval('public."Sostav_zakaza_Sostav_zakaza_id_seq"', 1, false);


--
-- TOC entry 3272 (class 0 OID 0)
-- Dependencies: 238
-- Name: Status_dostavki_Status_dostavki_id_seq; Type: SEQUENCE SET; Schema: public; Owner: 23ip_219
--

SELECT pg_catalog.setval('public."Status_dostavki_Status_dostavki_id_seq"', 7, true);


--
-- TOC entry 3273 (class 0 OID 0)
-- Dependencies: 236
-- Name: Status_oplati_Status_oplati_id_seq; Type: SEQUENCE SET; Schema: public; Owner: 23ip_219
--

SELECT pg_catalog.setval('public."Status_oplati_Status_oplati_id_seq"', 5, true);


--
-- TOC entry 3274 (class 0 OID 0)
-- Dependencies: 234
-- Name: Status_zakazov_Status_zakazov_id_seq; Type: SEQUENCE SET; Schema: public; Owner: 23ip_219
--

SELECT pg_catalog.setval('public."Status_zakazov_Status_zakazov_id_seq"', 5, true);


--
-- TOC entry 3275 (class 0 OID 0)
-- Dependencies: 244
-- Name: Tip_akkaunta_Tip_akkaunta_id_seq; Type: SEQUENCE SET; Schema: public; Owner: 23ip_219
--

SELECT pg_catalog.setval('public."Tip_akkaunta_Tip_akkaunta_id_seq"', 3, true);


--
-- TOC entry 3276 (class 0 OID 0)
-- Dependencies: 228
-- Name: Tovar_Tovar_id_seq; Type: SEQUENCE SET; Schema: public; Owner: 23ip_219
--

SELECT pg_catalog.setval('public."Tovar_Tovar_id_seq"', 4, true);


--
-- TOC entry 3277 (class 0 OID 0)
-- Dependencies: 242
-- Name: Vid_oplaty_Vid_oplaty_id_seq; Type: SEQUENCE SET; Schema: public; Owner: 23ip_219
--

SELECT pg_catalog.setval('public."Vid_oplaty_Vid_oplaty_id_seq"', 4, true);


--
-- TOC entry 3278 (class 0 OID 0)
-- Dependencies: 222
-- Name: Zakazi_Zakazi_id_seq; Type: SEQUENCE SET; Schema: public; Owner: 23ip_219
--

SELECT pg_catalog.setval('public."Zakazi_Zakazi_id_seq"', 3, true);


--
-- TOC entry 3279 (class 0 OID 0)
-- Dependencies: 202
-- Name: books_book_id_seq; Type: SEQUENCE SET; Schema: public; Owner: 23ip_219
--

SELECT pg_catalog.setval('public.books_book_id_seq', 1, false);


--
-- TOC entry 3280 (class 0 OID 0)
-- Dependencies: 200
-- Name: genres_genre_id_seq; Type: SEQUENCE SET; Schema: public; Owner: 23ip_219
--

SELECT pg_catalog.setval('public.genres_genre_id_seq', 1, false);


--
-- TOC entry 3281 (class 0 OID 0)
-- Dependencies: 214
-- Name: order_items_position_id_seq; Type: SEQUENCE SET; Schema: public; Owner: 23ip_219
--

SELECT pg_catalog.setval('public.order_items_position_id_seq', 1, false);


--
-- TOC entry 3282 (class 0 OID 0)
-- Dependencies: 212
-- Name: orders_order_id_seq; Type: SEQUENCE SET; Schema: public; Owner: 23ip_219
--

SELECT pg_catalog.setval('public.orders_order_id_seq', 1, false);


--
-- TOC entry 3283 (class 0 OID 0)
-- Dependencies: 208
-- Name: publishers_publisher_id_seq; Type: SEQUENCE SET; Schema: public; Owner: 23ip_219
--

SELECT pg_catalog.setval('public.publishers_publisher_id_seq', 1, true);


--
-- TOC entry 3284 (class 0 OID 0)
-- Dependencies: 204
-- Name: roles_role_id_seq; Type: SEQUENCE SET; Schema: public; Owner: 23ip_219
--

SELECT pg_catalog.setval('public.roles_role_id_seq', 2, true);


--
-- TOC entry 3285 (class 0 OID 0)
-- Dependencies: 206
-- Name: units_unit_id_seq; Type: SEQUENCE SET; Schema: public; Owner: 23ip_219
--

SELECT pg_catalog.setval('public.units_unit_id_seq', 1, true);


--
-- TOC entry 3286 (class 0 OID 0)
-- Dependencies: 210
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: 23ip_219
--

SELECT pg_catalog.setval('public.users_user_id_seq', 1, false);


--
-- TOC entry 3043 (class 2606 OID 441191)
-- Name: Avtorizaciya Avtorizaciya_pkey; Type: CONSTRAINT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public."Avtorizaciya"
    ADD CONSTRAINT "Avtorizaciya_pkey" PRIMARY KEY ("Avtorizaciya_id");


--
-- TOC entry 3035 (class 2606 OID 441156)
-- Name: Dostavka Dostavka_pkey; Type: CONSTRAINT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public."Dostavka"
    ADD CONSTRAINT "Dostavka_pkey" PRIMARY KEY ("Dostavka_id");


--
-- TOC entry 3029 (class 2606 OID 441126)
-- Name: Kategorii Kategorii_pkey; Type: CONSTRAINT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public."Kategorii"
    ADD CONSTRAINT "Kategorii_pkey" PRIMARY KEY ("Kategorii_id");


--
-- TOC entry 3019 (class 2606 OID 433903)
-- Name: Klienti Klienti_pkey; Type: CONSTRAINT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public."Klienti"
    ADD CONSTRAINT "Klienti_pkey" PRIMARY KEY ("ID");


--
-- TOC entry 3033 (class 2606 OID 441145)
-- Name: Oplata Oplata_pkey; Type: CONSTRAINT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public."Oplata"
    ADD CONSTRAINT "Oplata_pkey" PRIMARY KEY ("Oplata_id");


--
-- TOC entry 3021 (class 2606 OID 433945)
-- Name: Otchet po oplate Otchet po oplate_pkey; Type: CONSTRAINT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public."Otchet po oplate"
    ADD CONSTRAINT "Otchet po oplate_pkey" PRIMARY KEY ("ID");


--
-- TOC entry 3023 (class 2606 OID 441099)
-- Name: Pokupateli Pokupateli_pkey; Type: CONSTRAINT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public."Pokupateli"
    ADD CONSTRAINT "Pokupateli_pkey" PRIMARY KEY ("Pokupateli_id");


--
-- TOC entry 3027 (class 2606 OID 441115)
-- Name: Sostav_zakaza Sostav_zakaza_pkey; Type: CONSTRAINT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public."Sostav_zakaza"
    ADD CONSTRAINT "Sostav_zakaza_pkey" PRIMARY KEY ("Sostav_zakaza_id");


--
-- TOC entry 3041 (class 2606 OID 441180)
-- Name: Status_dostavki Status_dostavki_pkey; Type: CONSTRAINT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public."Status_dostavki"
    ADD CONSTRAINT "Status_dostavki_pkey" PRIMARY KEY ("Status_dostavki_id");


--
-- TOC entry 3039 (class 2606 OID 441172)
-- Name: Status_oplati Status_oplati_pkey; Type: CONSTRAINT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public."Status_oplati"
    ADD CONSTRAINT "Status_oplati_pkey" PRIMARY KEY ("Status_oplati_id");


--
-- TOC entry 3037 (class 2606 OID 441164)
-- Name: Status_zakazov Status_zakazov_pkey; Type: CONSTRAINT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public."Status_zakazov"
    ADD CONSTRAINT "Status_zakazov_pkey" PRIMARY KEY ("Status_zakazov_id");


--
-- TOC entry 3047 (class 2606 OID 441207)
-- Name: Tip_akkaunta Tip_akkaunta_pkey; Type: CONSTRAINT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public."Tip_akkaunta"
    ADD CONSTRAINT "Tip_akkaunta_pkey" PRIMARY KEY ("Tip_akkaunta_id");


--
-- TOC entry 3031 (class 2606 OID 441137)
-- Name: Tovar Tovar_pkey; Type: CONSTRAINT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public."Tovar"
    ADD CONSTRAINT "Tovar_pkey" PRIMARY KEY ("Tovar_id");


--
-- TOC entry 3045 (class 2606 OID 441199)
-- Name: Vid_oplaty Vid_oplaty_pkey; Type: CONSTRAINT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public."Vid_oplaty"
    ADD CONSTRAINT "Vid_oplaty_pkey" PRIMARY KEY ("Vid_oplaty_id");


--
-- TOC entry 3025 (class 2606 OID 441107)
-- Name: Zakazi Zakazi_pkey; Type: CONSTRAINT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public."Zakazi"
    ADD CONSTRAINT "Zakazi_pkey" PRIMARY KEY ("Zakazi_id");


--
-- TOC entry 3005 (class 2606 OID 323849)
-- Name: books books_pkey; Type: CONSTRAINT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public.books
    ADD CONSTRAINT books_pkey PRIMARY KEY (book_id);


--
-- TOC entry 3001 (class 2606 OID 323839)
-- Name: genres genres_genre_name_key; Type: CONSTRAINT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public.genres
    ADD CONSTRAINT genres_genre_name_key UNIQUE (genre_name);


--
-- TOC entry 3003 (class 2606 OID 323837)
-- Name: genres genres_pkey; Type: CONSTRAINT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public.genres
    ADD CONSTRAINT genres_pkey PRIMARY KEY (genre_id);


--
-- TOC entry 3017 (class 2606 OID 328625)
-- Name: order_items order_items_pkey; Type: CONSTRAINT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_pkey PRIMARY KEY (position_id);


--
-- TOC entry 3015 (class 2606 OID 328538)
-- Name: orders orders_pkey; Type: CONSTRAINT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_pkey PRIMARY KEY (order_id);


--
-- TOC entry 3011 (class 2606 OID 328421)
-- Name: publishers publishers_pkey; Type: CONSTRAINT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public.publishers
    ADD CONSTRAINT publishers_pkey PRIMARY KEY (publisher_id);


--
-- TOC entry 3007 (class 2606 OID 328348)
-- Name: roles roles_pkey; Type: CONSTRAINT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_pkey PRIMARY KEY (role_id);


--
-- TOC entry 3009 (class 2606 OID 328386)
-- Name: units units_pkey; Type: CONSTRAINT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public.units
    ADD CONSTRAINT units_pkey PRIMARY KEY (unit_id);


--
-- TOC entry 3013 (class 2606 OID 328493)
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- TOC entry 3067 (class 2606 OID 442398)
-- Name: Avtorizaciya Avtorizaciya_pokupateli_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public."Avtorizaciya"
    ADD CONSTRAINT "Avtorizaciya_pokupateli_id_fkey" FOREIGN KEY (pokupateli_id) REFERENCES public."Pokupateli"("Pokupateli_id") NOT VALID;


--
-- TOC entry 3068 (class 2606 OID 442403)
-- Name: Avtorizaciya Avtorizaciya_tip_akkaunta_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public."Avtorizaciya"
    ADD CONSTRAINT "Avtorizaciya_tip_akkaunta_id_fkey" FOREIGN KEY (tip_akkaunta_id) REFERENCES public."Tip_akkaunta"("Tip_akkaunta_id") NOT VALID;


--
-- TOC entry 3065 (class 2606 OID 442388)
-- Name: Dostavka Dostavka_Zakazi_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public."Dostavka"
    ADD CONSTRAINT "Dostavka_Zakazi_id_fkey" FOREIGN KEY ("Zakazi_id") REFERENCES public."Zakazi"("Zakazi_id") NOT VALID;


--
-- TOC entry 3066 (class 2606 OID 442393)
-- Name: Dostavka Dostavka_status_dostavki_fkey; Type: FK CONSTRAINT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public."Dostavka"
    ADD CONSTRAINT "Dostavka_status_dostavki_fkey" FOREIGN KEY (status_dostavki) REFERENCES public."Status_dostavki"("Status_dostavki_id") NOT VALID;


--
-- TOC entry 3062 (class 2606 OID 442378)
-- Name: Oplata Oplata_atatus_oplati_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public."Oplata"
    ADD CONSTRAINT "Oplata_atatus_oplati_id_fkey" FOREIGN KEY (atatus_oplati_id) REFERENCES public."Status_oplati"("Status_oplati_id") NOT VALID;


--
-- TOC entry 3063 (class 2606 OID 442383)
-- Name: Oplata Oplata_vid_oplati_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public."Oplata"
    ADD CONSTRAINT "Oplata_vid_oplati_id_fkey" FOREIGN KEY (vid_oplati_id) REFERENCES public."Vid_oplaty"("Vid_oplaty_id") NOT VALID;


--
-- TOC entry 3064 (class 2606 OID 442373)
-- Name: Oplata Oplata_zakaz_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public."Oplata"
    ADD CONSTRAINT "Oplata_zakaz_id_fkey" FOREIGN KEY (zakaz_id) REFERENCES public."Zakazi"("Zakazi_id") NOT VALID;


--
-- TOC entry 3059 (class 2606 OID 442368)
-- Name: Sostav_zakaza Sostav_zakaza_Tovar_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public."Sostav_zakaza"
    ADD CONSTRAINT "Sostav_zakaza_Tovar_id_fkey" FOREIGN KEY ("Tovar_id") REFERENCES public."Tovar"("Tovar_id") NOT VALID;


--
-- TOC entry 3060 (class 2606 OID 442363)
-- Name: Sostav_zakaza Sostav_zakaza_Zakazi_ id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public."Sostav_zakaza"
    ADD CONSTRAINT "Sostav_zakaza_Zakazi_ id_fkey" FOREIGN KEY ("Zakazi_ id") REFERENCES public."Zakazi"("Zakazi_id") NOT VALID;


--
-- TOC entry 3061 (class 2606 OID 442358)
-- Name: Tovar Tovar_Kategorii_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public."Tovar"
    ADD CONSTRAINT "Tovar_Kategorii_id_fkey" FOREIGN KEY ("Kategorii_id") REFERENCES public."Kategorii"("Kategorii_id") NOT VALID;


--
-- TOC entry 3057 (class 2606 OID 442348)
-- Name: Zakazi Zakazi_Pokupateli_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public."Zakazi"
    ADD CONSTRAINT "Zakazi_Pokupateli_id_fkey" FOREIGN KEY ("Pokupateli_id") REFERENCES public."Pokupateli"("Pokupateli_id") NOT VALID;


--
-- TOC entry 3058 (class 2606 OID 442353)
-- Name: Zakazi Zakazi_status_zakazov_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public."Zakazi"
    ADD CONSTRAINT "Zakazi_status_zakazov_id_fkey" FOREIGN KEY (status_zakazov_id) REFERENCES public."Status_zakazov"("Status_zakazov_id") NOT VALID;


--
-- TOC entry 3048 (class 2606 OID 323855)
-- Name: books books_genre_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public.books
    ADD CONSTRAINT books_genre_id_fkey FOREIGN KEY (genre_id) REFERENCES public.genres(genre_id);


--
-- TOC entry 3056 (class 2606 OID 433946)
-- Name: Otchet po oplate fk_Client_ID; Type: FK CONSTRAINT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public."Otchet po oplate"
    ADD CONSTRAINT "fk_Client_ID" FOREIGN KEY ("Client_ID") REFERENCES public."Klienti"("ID") NOT VALID;


--
-- TOC entry 3049 (class 2606 OID 329093)
-- Name: books fk_books_publisher; Type: FK CONSTRAINT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public.books
    ADD CONSTRAINT fk_books_publisher FOREIGN KEY (publisher_id) REFERENCES public.publishers(publisher_id) NOT VALID;


--
-- TOC entry 3050 (class 2606 OID 329098)
-- Name: books fk_books_units; Type: FK CONSTRAINT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public.books
    ADD CONSTRAINT fk_books_units FOREIGN KEY (unit_id) REFERENCES public.units(unit_id) NOT VALID;


--
-- TOC entry 3053 (class 2606 OID 328926)
-- Name: order_items fk_order_items_books; Type: FK CONSTRAINT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT fk_order_items_books FOREIGN KEY (book_id) REFERENCES public.books(book_id) NOT VALID;


--
-- TOC entry 3054 (class 2606 OID 328921)
-- Name: order_items fk_order_items_orders; Type: FK CONSTRAINT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT fk_order_items_orders FOREIGN KEY (order_id) REFERENCES public.orders(order_id) NOT VALID;


--
-- TOC entry 3055 (class 2606 OID 329103)
-- Name: order_items fk_order_items_units; Type: FK CONSTRAINT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT fk_order_items_units FOREIGN KEY (unit_id) REFERENCES public.units(unit_id) NOT VALID;


--
-- TOC entry 3052 (class 2606 OID 328834)
-- Name: orders fk_orders_users; Type: FK CONSTRAINT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT fk_orders_users FOREIGN KEY (user_id) REFERENCES public.users(user_id) NOT VALID;


--
-- TOC entry 3051 (class 2606 OID 328793)
-- Name: users fk_users_roles; Type: FK CONSTRAINT; Schema: public; Owner: 23ip_219
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT fk_users_roles FOREIGN KEY (role_id) REFERENCES public.roles(role_id) NOT VALID;


--
-- TOC entry 3250 (class 0 OID 0)
-- Dependencies: 5
-- Name: SCHEMA public; Type: ACL; Schema: -; Owner: postgres
--

REVOKE USAGE ON SCHEMA public FROM PUBLIC;
GRANT ALL ON SCHEMA public TO PUBLIC;


-- Completed on 2026-11-17 14:50:33

--
-- PostgreSQL database dump complete
--

