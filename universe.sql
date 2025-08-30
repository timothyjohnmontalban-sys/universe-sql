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
    name character varying(100) NOT NULL,
    galaxy_type_id integer NOT NULL,
    age_in_millions_of_years integer NOT NULL,
    size_in_light_years integer NOT NULL,
    distance_from_earth numeric(12,2) NOT NULL,
    has_life boolean DEFAULT false NOT NULL,
    description text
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
-- Name: galaxy_type; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy_type (
    galaxy_type_id integer NOT NULL,
    name character varying(50) NOT NULL,
    description text NOT NULL
);


ALTER TABLE public.galaxy_type OWNER TO freecodecamp;

--
-- Name: galaxy_type_galaxy_type_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_type_galaxy_type_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_type_galaxy_type_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_type_galaxy_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_type_galaxy_type_id_seq OWNED BY public.galaxy_type.galaxy_type_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(100) NOT NULL,
    planet_id integer NOT NULL,
    radius_km integer NOT NULL,
    is_spherical boolean DEFAULT true NOT NULL,
    description text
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
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(100) NOT NULL,
    star_id integer NOT NULL,
    diameter_km integer NOT NULL,
    age_in_millions_of_years integer NOT NULL,
    gravity numeric(5,2) NOT NULL,
    has_life boolean DEFAULT false NOT NULL,
    is_spherical boolean DEFAULT true NOT NULL,
    description text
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
    name character varying(100) NOT NULL,
    galaxy_id integer NOT NULL,
    spectral_type character varying(20),
    age_in_millions_of_years integer NOT NULL,
    mass_solar numeric(10,3),
    is_spherical boolean DEFAULT true NOT NULL,
    description text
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
-- Name: galaxy_type galaxy_type_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_type ALTER COLUMN galaxy_type_id SET DEFAULT nextval('public.galaxy_type_galaxy_type_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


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

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 1, 13600, 105000, 0.00, true, 'Our home galaxy.');
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 1, 10000, 220000, 2537000.00, false, 'Nearest large spiral neighbor.');
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 1, 12000, 60000, 3000000.00, false, 'Also known as M33.');
INSERT INTO public.galaxy VALUES (4, 'Whirlpool', 1, 10000, 76000, 23000000.00, false, 'Interacting grand-design spiral (M51).');
INSERT INTO public.galaxy VALUES (5, 'Sombrero', 2, 12000, 50000, 29000000.00, false, 'Bright nucleus (M104).');
INSERT INTO public.galaxy VALUES (6, 'Messier 87', 2, 13000, 98000, 53000000.00, false, 'Giant elliptical with a supermassive BH.');


--
-- Data for Name: galaxy_type; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy_type VALUES (1, 'Spiral', 'Disk-shaped galaxies with arms');
INSERT INTO public.galaxy_type VALUES (2, 'Elliptical', 'Elliptical-shaped galaxies');
INSERT INTO public.galaxy_type VALUES (3, 'Irregular', 'No distinct regular shape');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 3, 1737, true, 'Earth’s Moon.');
INSERT INTO public.moon VALUES (2, 'Phobos', 4, 11, false, 'Mars moon.');
INSERT INTO public.moon VALUES (3, 'Deimos', 4, 6, false, 'Mars moon.');
INSERT INTO public.moon VALUES (4, 'Io', 5, 1821, true, 'Jupiter moon.');
INSERT INTO public.moon VALUES (5, 'Europa', 5, 1560, true, 'Jupiter moon.');
INSERT INTO public.moon VALUES (6, 'Ganymede', 5, 2634, true, 'Jupiter moon.');
INSERT INTO public.moon VALUES (7, 'Callisto', 5, 2410, true, 'Jupiter moon.');
INSERT INTO public.moon VALUES (8, 'Amalthea', 5, 83, false, 'Jupiter moon.');
INSERT INTO public.moon VALUES (9, 'Himalia', 5, 85, false, 'Jupiter moon.');
INSERT INTO public.moon VALUES (10, 'Titan', 6, 2575, true, 'Saturn moon.');
INSERT INTO public.moon VALUES (11, 'Rhea', 6, 763, true, 'Saturn moon.');
INSERT INTO public.moon VALUES (12, 'Iapetus', 6, 734, true, 'Saturn moon.');
INSERT INTO public.moon VALUES (13, 'Dione', 6, 561, true, 'Saturn moon.');
INSERT INTO public.moon VALUES (14, 'Tethys', 6, 531, true, 'Saturn moon.');
INSERT INTO public.moon VALUES (15, 'Enceladus', 6, 252, true, 'Saturn moon.');
INSERT INTO public.moon VALUES (16, 'Mimas', 6, 198, true, 'Saturn moon.');
INSERT INTO public.moon VALUES (17, 'Proxima b I', 7, 900, true, 'Exomoon.');
INSERT INTO public.moon VALUES (18, 'Proxima b II', 7, 700, true, 'Exomoon.');
INSERT INTO public.moon VALUES (19, 'Proxima c I', 8, 800, true, 'Exomoon.');
INSERT INTO public.moon VALUES (20, 'Rigel I-a', 9, 1000, true, 'Exomoon.');
INSERT INTO public.moon VALUES (21, 'Rigel I-b', 9, 850, true, 'Exomoon.');
INSERT INTO public.moon VALUES (22, 'Rigel II-a', 10, 950, true, 'Exomoon.');
INSERT INTO public.moon VALUES (23, 'Betel I-a', 11, 1200, true, 'Exomoon.');
INSERT INTO public.moon VALUES (24, 'And-1a I', 12, 650, true, 'Exomoon.');
INSERT INTO public.moon VALUES (25, 'And-1b I', 13, 600, true, 'Exomoon.');
INSERT INTO public.moon VALUES (26, 'Tri-1a I', 14, 700, true, 'Exomoon.');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 1, 4879, 4500, 3.70, false, true, 'Inner planet.');
INSERT INTO public.planet VALUES (2, 'Venus', 1, 12104, 4500, 8.87, false, true, 'Inner planet.');
INSERT INTO public.planet VALUES (3, 'Earth', 1, 12742, 4500, 9.81, true, true, 'Our planet.');
INSERT INTO public.planet VALUES (4, 'Mars', 1, 6779, 4500, 3.71, false, true, 'The red planet.');
INSERT INTO public.planet VALUES (5, 'Jupiter', 1, 139820, 4500, 24.79, false, true, 'Gas giant.');
INSERT INTO public.planet VALUES (6, 'Saturn', 1, 116460, 4500, 10.44, false, true, 'Ringed planet.');
INSERT INTO public.planet VALUES (7, 'Proxima b', 2, 12000, 4800, 11.00, false, true, 'Exoplanet.');
INSERT INTO public.planet VALUES (8, 'Proxima c', 2, 15000, 4800, 10.00, false, true, 'Exoplanet.');
INSERT INTO public.planet VALUES (9, 'Rigel I', 4, 16000, 10000, 12.50, false, true, 'Exoplanet.');
INSERT INTO public.planet VALUES (10, 'Rigel II', 4, 18000, 10000, 13.10, false, true, 'Exoplanet.');
INSERT INTO public.planet VALUES (11, 'Betelgeuse I', 3, 20000, 9000, 14.00, false, true, 'Exoplanet.');
INSERT INTO public.planet VALUES (12, 'Andromeda-1a', 5, 14000, 5000, 9.50, false, true, 'Exoplanet.');
INSERT INTO public.planet VALUES (13, 'Andromeda-1b', 5, 15000, 5000, 9.80, false, true, 'Exoplanet.');
INSERT INTO public.planet VALUES (14, 'Triangulum-1a', 6, 13000, 6000, 9.20, false, true, 'Exoplanet.');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 'G2V', 4600, 1.000, true, 'The Sun.');
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 1, 'M5.5Ve', 4500, 0.123, true, 'Closest known star to the Sun.');
INSERT INTO public.star VALUES (3, 'Betelgeuse', 1, 'M2Iab', 10000, 11.600, false, 'Red supergiant.');
INSERT INTO public.star VALUES (4, 'Rigel', 1, 'B8Ia', 8000, 21.000, true, 'Blue supergiant.');
INSERT INTO public.star VALUES (5, 'Andromeda Star A', 2, 'F5V', 5000, 1.200, true, 'Placeholder star in Andromeda galaxy.');
INSERT INTO public.star VALUES (6, 'Triangulum Star A', 3, 'G0V', 6000, 1.050, true, 'Placeholder star in Triangulum galaxy.');


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: galaxy_type_galaxy_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_type_galaxy_type_id_seq', 3, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 26, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 14, true);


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
-- Name: galaxy_type galaxy_type_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_type
    ADD CONSTRAINT galaxy_type_name_key UNIQUE (name);


--
-- Name: galaxy_type galaxy_type_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_type
    ADD CONSTRAINT galaxy_type_pkey PRIMARY KEY (galaxy_type_id);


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
-- Name: galaxy galaxy_galaxy_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_galaxy_type_id_fkey FOREIGN KEY (galaxy_type_id) REFERENCES public.galaxy_type(galaxy_type_id);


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

