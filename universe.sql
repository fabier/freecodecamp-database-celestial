--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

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

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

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
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(64) NOT NULL,
    size_km integer,
    description text,
    datelastupdate date DEFAULT now() NOT NULL
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(64) NOT NULL,
    size_km integer,
    radius_km numeric(14,0),
    description text,
    has_water boolean,
    datelastupdate date DEFAULT now() NOT NULL,
    planet_id integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: other; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.other (
    other_id integer NOT NULL,
    name character varying(64) NOT NULL,
    datelastupdate date DEFAULT now() NOT NULL
);


ALTER TABLE public.other OWNER TO freecodecamp;

--
-- Name: other_other_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.other_other_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.other_other_id_seq OWNER TO freecodecamp;

--
-- Name: other_other_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.other_other_id_seq OWNED BY public.other.other_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(64) NOT NULL,
    size_km integer,
    radius_km numeric(14,0),
    description text,
    has_water boolean,
    datelastupdate date DEFAULT now() NOT NULL,
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(64) NOT NULL,
    size_km integer,
    description text,
    datelastupdate date DEFAULT now() NOT NULL,
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: other other_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.other ALTER COLUMN other_id SET DEFAULT nextval('public.other_other_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'alpha', NULL, NULL, '2026-03-25');
INSERT INTO public.galaxy VALUES (2, 'beta', NULL, NULL, '2026-03-25');
INSERT INTO public.galaxy VALUES (3, 'gamma', NULL, NULL, '2026-03-25');
INSERT INTO public.galaxy VALUES (4, 'eta', NULL, NULL, '2026-03-25');
INSERT INTO public.galaxy VALUES (5, 'epsilon', NULL, NULL, '2026-03-25');
INSERT INTO public.galaxy VALUES (6, 'psi', NULL, NULL, '2026-03-25');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'un', NULL, NULL, NULL, NULL, '2026-03-25', 3);
INSERT INTO public.moon VALUES (2, 'deux', NULL, NULL, NULL, NULL, '2026-03-25', 3);
INSERT INTO public.moon VALUES (3, 'trois', NULL, NULL, NULL, NULL, '2026-03-25', 3);
INSERT INTO public.moon VALUES (4, 'quatre', NULL, NULL, NULL, NULL, '2026-03-25', 3);
INSERT INTO public.moon VALUES (5, 'cinq', NULL, NULL, NULL, NULL, '2026-03-25', 3);
INSERT INTO public.moon VALUES (6, 'six', NULL, NULL, NULL, NULL, '2026-03-25', 3);
INSERT INTO public.moon VALUES (7, 'sept', NULL, NULL, NULL, NULL, '2026-03-25', 3);
INSERT INTO public.moon VALUES (8, 'huit', NULL, NULL, NULL, NULL, '2026-03-25', 3);
INSERT INTO public.moon VALUES (9, 'neuf', NULL, NULL, NULL, NULL, '2026-03-25', 3);
INSERT INTO public.moon VALUES (10, 'dix', NULL, NULL, NULL, NULL, '2026-03-25', 3);
INSERT INTO public.moon VALUES (11, 'onze', NULL, NULL, NULL, NULL, '2026-03-25', 3);
INSERT INTO public.moon VALUES (12, 'douze', NULL, NULL, NULL, NULL, '2026-03-25', 3);
INSERT INTO public.moon VALUES (13, 'treize', NULL, NULL, NULL, NULL, '2026-03-25', 3);
INSERT INTO public.moon VALUES (14, 'quatorze', NULL, NULL, NULL, NULL, '2026-03-25', 3);
INSERT INTO public.moon VALUES (15, 'quinze', NULL, NULL, NULL, NULL, '2026-03-25', 3);
INSERT INTO public.moon VALUES (16, 'seize', NULL, NULL, NULL, NULL, '2026-03-25', 3);
INSERT INTO public.moon VALUES (17, 'dix-sept', NULL, NULL, NULL, NULL, '2026-03-25', 3);
INSERT INTO public.moon VALUES (18, 'dix-huit', NULL, NULL, NULL, NULL, '2026-03-25', 3);
INSERT INTO public.moon VALUES (19, 'dix-neuf', NULL, NULL, NULL, NULL, '2026-03-25', 3);
INSERT INTO public.moon VALUES (20, 'vingt', NULL, NULL, NULL, NULL, '2026-03-25', 3);


--
-- Data for Name: other; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.other VALUES (1, 'user1', '2026-03-25');
INSERT INTO public.other VALUES (2, 'user2', '2026-03-25');
INSERT INTO public.other VALUES (3, 'user3', '2026-03-25');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'uno', NULL, NULL, NULL, NULL, '2026-03-25', 1);
INSERT INTO public.planet VALUES (2, 'due', NULL, NULL, NULL, NULL, '2026-03-25', 1);
INSERT INTO public.planet VALUES (3, 'tre', NULL, NULL, NULL, NULL, '2026-03-25', 3);
INSERT INTO public.planet VALUES (4, 'quattro', NULL, NULL, NULL, NULL, '2026-03-25', 3);
INSERT INTO public.planet VALUES (5, 'cinque', NULL, NULL, NULL, NULL, '2026-03-25', 2);
INSERT INTO public.planet VALUES (6, 'sei', NULL, NULL, NULL, NULL, '2026-03-25', 2);
INSERT INTO public.planet VALUES (7, 'sette', NULL, NULL, NULL, NULL, '2026-03-25', 2);
INSERT INTO public.planet VALUES (8, 'otto', NULL, NULL, NULL, NULL, '2026-03-25', 2);
INSERT INTO public.planet VALUES (9, 'nove', NULL, NULL, NULL, NULL, '2026-03-25', 2);
INSERT INTO public.planet VALUES (10, 'dieci', NULL, NULL, NULL, NULL, '2026-03-25', 2);
INSERT INTO public.planet VALUES (11, 'undici', NULL, NULL, NULL, NULL, '2026-03-25', 2);
INSERT INTO public.planet VALUES (12, 'dodici', NULL, NULL, NULL, NULL, '2026-03-25', 2);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'one', NULL, NULL, '2026-03-25', 1);
INSERT INTO public.star VALUES (2, 'two', NULL, NULL, '2026-03-25', 1);
INSERT INTO public.star VALUES (3, 'three', NULL, NULL, '2026-03-25', 1);
INSERT INTO public.star VALUES (4, 'four', NULL, NULL, '2026-03-25', 2);
INSERT INTO public.star VALUES (5, 'five', NULL, NULL, '2026-03-25', 2);
INSERT INTO public.star VALUES (6, 'six', NULL, NULL, '2026-03-25', 2);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: other_other_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.other_other_id_seq', 3, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: other other_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.other
    ADD CONSTRAINT other_name_key UNIQUE (name);


--
-- Name: other other_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.other
    ADD CONSTRAINT other_pkey PRIMARY KEY (other_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

