--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

-- Started on 2025-09-30 12:07:22 EDT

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
-- TOC entry 2991 (class 1262 OID 16385)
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
-- TOC entry 202 (class 1259 OID 16386)
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(30) NOT NULL,
    age_in_million_years integer,
    distance_from_earth integer,
    diameter_in_km numeric(10,1),
    description text,
    has_life boolean,
    is_spherical boolean
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- TOC entry 206 (class 1259 OID 16398)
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
-- TOC entry 2992 (class 0 OID 0)
-- Dependencies: 206
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- TOC entry 211 (class 1259 OID 16463)
-- Name: meteor; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.meteor (
    meteor_id integer NOT NULL,
    name character varying(30) NOT NULL
);


ALTER TABLE public.meteor OWNER TO freecodecamp;

--
-- TOC entry 210 (class 1259 OID 16461)
-- Name: meteor_meteor_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.meteor_meteor_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.meteor_meteor_id_seq OWNER TO freecodecamp;

--
-- TOC entry 2993 (class 0 OID 0)
-- Dependencies: 210
-- Name: meteor_meteor_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.meteor_meteor_id_seq OWNED BY public.meteor.meteor_id;


--
-- TOC entry 205 (class 1259 OID 16395)
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(30) NOT NULL,
    age_in_million_years integer,
    distance_from_earth integer,
    diameter_in_km numeric(10,1),
    description text,
    has_life boolean,
    is_spherical boolean,
    planet_id integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- TOC entry 207 (class 1259 OID 16407)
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
-- TOC entry 2994 (class 0 OID 0)
-- Dependencies: 207
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- TOC entry 204 (class 1259 OID 16392)
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(30) NOT NULL,
    age_in_million_years integer,
    distance_from_earth integer,
    diameter_in_km numeric(10,1),
    description text,
    has_life boolean,
    is_spherical boolean,
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- TOC entry 208 (class 1259 OID 16416)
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
-- TOC entry 2995 (class 0 OID 0)
-- Dependencies: 208
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- TOC entry 203 (class 1259 OID 16389)
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(30) NOT NULL,
    age_in_million_years integer,
    distance_from_earth integer,
    diameter_in_km numeric(10,1),
    description text,
    has_life boolean,
    is_spherical boolean,
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- TOC entry 209 (class 1259 OID 16425)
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
-- TOC entry 2996 (class 0 OID 0)
-- Dependencies: 209
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- TOC entry 2822 (class 2604 OID 16400)
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- TOC entry 2826 (class 2604 OID 16466)
-- Name: meteor meteor_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.meteor ALTER COLUMN meteor_id SET DEFAULT nextval('public.meteor_meteor_id_seq'::regclass);


--
-- TOC entry 2825 (class 2604 OID 16409)
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- TOC entry 2824 (class 2604 OID 16418)
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- TOC entry 2823 (class 2604 OID 16427)
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- TOC entry 2976 (class 0 OID 16386)
-- Dependencies: 202
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 1000, 130, 30.5, 'Test1', true, true);
INSERT INTO public.galaxy VALUES (2, 'Galaxy 2', 2000, 230, 40.5, 'Test2', true, false);
INSERT INTO public.galaxy VALUES (3, 'Galaxy 3', 3000, 330, 50.5, 'Test3', false, false);
INSERT INTO public.galaxy VALUES (4, 'Galaxy 4', 4000, 430, 60.5, 'Test4', false, false);
INSERT INTO public.galaxy VALUES (5, 'Galaxy 5', 5000, 530, 70.5, 'Test5', false, false);
INSERT INTO public.galaxy VALUES (6, 'Galaxy 6', 6000, 630, 60.5, 'Test6', false, false);


--
-- TOC entry 2985 (class 0 OID 16463)
-- Dependencies: 211
-- Data for Name: meteor; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.meteor VALUES (1, 'meteor 1');
INSERT INTO public.meteor VALUES (2, 'meteor 2');
INSERT INTO public.meteor VALUES (3, 'meteor 3');


--
-- TOC entry 2979 (class 0 OID 16395)
-- Dependencies: 205
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon 1', 100000000, 100000, 1111111.1, 'Test Moon 1 ', true, true, 1);
INSERT INTO public.moon VALUES (2, 'Moon 2', 200000000, 200000, 2111111.1, 'Test Moon 2 ', true, false, 1);
INSERT INTO public.moon VALUES (3, 'Moon 3', 300000000, 300000, 3111111.1, 'Test Moon 3 ', false, false, 1);
INSERT INTO public.moon VALUES (4, 'Moon 4', 300000000, 300000, 3111111.1, 'Test Moon 3 ', false, false, 1);
INSERT INTO public.moon VALUES (5, 'Moon 5', 300000000, 300000, 3111111.1, 'Test Moon 3 ', false, false, 2);
INSERT INTO public.moon VALUES (6, 'Moon 6', 300000000, 300000, 3111111.1, 'Test Moon 3 ', false, false, 2);
INSERT INTO public.moon VALUES (7, 'Moon 7', 300000000, 300000, 3111111.1, 'Test Moon 3 ', false, false, 2);
INSERT INTO public.moon VALUES (8, 'Moon 8', 300000000, 300000, 3111111.1, 'Test Moon 3 ', false, false, 2);
INSERT INTO public.moon VALUES (9, 'Moon 9', 300000000, 300000, 3111111.1, 'Test Moon 3 ', false, false, 3);
INSERT INTO public.moon VALUES (10, 'Moon 10', 300000000, 300000, 3111111.1, 'Test Moon 3 ', false, false, 3);
INSERT INTO public.moon VALUES (11, 'Moon 11', 300000000, 300000, 3111111.1, 'Test Moon 3 ', false, false, 3);
INSERT INTO public.moon VALUES (12, 'Moon 12', 300000000, 300000, 3111111.1, 'Test Moon 3 ', false, false, 3);
INSERT INTO public.moon VALUES (13, 'Moon 13', 300000000, 300000, 3111111.1, 'Test Moon 3 ', false, false, 4);
INSERT INTO public.moon VALUES (14, 'Moon 14', 300000000, 300000, 3111111.1, 'Test Moon 3 ', false, false, 4);
INSERT INTO public.moon VALUES (15, 'Moon 15', 300000000, 300000, 3111111.1, 'Test Moon 3 ', false, false, 4);
INSERT INTO public.moon VALUES (16, 'Moon 16', 300000000, 300000, 3111111.1, 'Test Moon 3 ', false, false, 4);
INSERT INTO public.moon VALUES (17, 'Moon 17', 300000000, 300000, 3111111.1, 'Test Moon 3 ', false, false, 5);
INSERT INTO public.moon VALUES (18, 'Moon 18', 300000000, 300000, 3111111.1, 'Test Moon 3 ', false, false, 5);
INSERT INTO public.moon VALUES (19, 'Moon 19', 300000000, 300000, 3111111.1, 'Test Moon 3 ', false, false, 6);
INSERT INTO public.moon VALUES (20, 'Moon 20', 300000000, 300000, 3111111.1, 'Test Moon 3 ', false, false, 6);


--
-- TOC entry 2978 (class 0 OID 16392)
-- Dependencies: 204
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Planet 1', 10000, 1, 1111.1, 'Test Planet 1', true, true, 1);
INSERT INTO public.planet VALUES (2, 'Planet 2', 20000, 2, 2222.2, 'Test Planet 2', true, false, 1);
INSERT INTO public.planet VALUES (3, 'Planet 3', 30000, 3, 3333.2, 'Test Planet 3', false, false, 2);
INSERT INTO public.planet VALUES (4, 'Planet 4', 30000, 3, 3333.2, 'Test Planet 3', false, false, 2);
INSERT INTO public.planet VALUES (5, 'Planet 5', 30000, 3, 3333.2, 'Test Planet 3', false, false, 3);
INSERT INTO public.planet VALUES (6, 'Planet 6', 30000, 3, 3333.2, 'Test Planet 3', false, false, 3);
INSERT INTO public.planet VALUES (7, 'Planet 7', 30000, 3, 3333.2, 'Test Planet 3', false, false, 4);
INSERT INTO public.planet VALUES (8, 'Planet 8', 30000, 3, 3333.2, 'Test Planet 3', false, false, 4);
INSERT INTO public.planet VALUES (9, 'Planet 9', 30000, 3, 3333.2, 'Test Planet 3', false, false, 5);
INSERT INTO public.planet VALUES (10, 'Planet 10', 30000, 3, 3333.2, 'Test Planet 3', false, false, 5);
INSERT INTO public.planet VALUES (11, 'Planet 11', 30000, 3, 3333.2, 'Test Planet 3', false, false, 6);
INSERT INTO public.planet VALUES (12, 'Planet 12', 30000, 3, 3333.2, 'Test Planet 3', false, false, 6);


--
-- TOC entry 2977 (class 0 OID 16389)
-- Dependencies: 203
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'star 1', 100, 10, 1.1, 'Test Star 1', true, true, 1);
INSERT INTO public.star VALUES (2, 'star 2', 200, 20, 2.1, 'Test Star 2', true, false, 2);
INSERT INTO public.star VALUES (3, 'star 3', 300, 30, 3.1, 'Test Star 3', false, false, 3);
INSERT INTO public.star VALUES (4, 'star 4', 400, 40, 4.1, 'Test Star 4', false, false, 4);
INSERT INTO public.star VALUES (5, 'star 5', 500, 50, 5.1, 'Test Star 5', false, false, 5);
INSERT INTO public.star VALUES (6, 'star 6', 600, 60, 6.1, 'Test Star 6', false, false, 6);


--
-- TOC entry 2997 (class 0 OID 0)
-- Dependencies: 206
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- TOC entry 2998 (class 0 OID 0)
-- Dependencies: 210
-- Name: meteor_meteor_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.meteor_meteor_id_seq', 3, true);


--
-- TOC entry 2999 (class 0 OID 0)
-- Dependencies: 207
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- TOC entry 3000 (class 0 OID 0)
-- Dependencies: 208
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- TOC entry 3001 (class 0 OID 0)
-- Dependencies: 209
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- TOC entry 2828 (class 2606 OID 16402)
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- TOC entry 2844 (class 2606 OID 16468)
-- Name: meteor meteor_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.meteor
    ADD CONSTRAINT meteor_pkey PRIMARY KEY (meteor_id);


--
-- TOC entry 2840 (class 2606 OID 16411)
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- TOC entry 2836 (class 2606 OID 16420)
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- TOC entry 2832 (class 2606 OID 16429)
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- TOC entry 2830 (class 2606 OID 16480)
-- Name: galaxy unique_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT unique_name UNIQUE (name);


--
-- TOC entry 2846 (class 2606 OID 16478)
-- Name: meteor unique_name_meteor; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.meteor
    ADD CONSTRAINT unique_name_meteor UNIQUE (name);


--
-- TOC entry 2842 (class 2606 OID 16510)
-- Name: moon unique_name_moon; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT unique_name_moon UNIQUE (name);


--
-- TOC entry 2838 (class 2606 OID 16500)
-- Name: planet unique_name_planet; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT unique_name_planet UNIQUE (name);


--
-- TOC entry 2834 (class 2606 OID 16490)
-- Name: star unique_name_star; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT unique_name_star UNIQUE (name);


--
-- TOC entry 2849 (class 2606 OID 16456)
-- Name: moon fk_moon_planet; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT fk_moon_planet FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- TOC entry 2848 (class 2606 OID 16451)
-- Name: planet fk_planet_star; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT fk_planet_star FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- TOC entry 2847 (class 2606 OID 16446)
-- Name: star fk_star_galaxy; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT fk_star_galaxy FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


-- Completed on 2025-09-30 12:07:30 EDT

--
-- PostgreSQL database dump complete
--

