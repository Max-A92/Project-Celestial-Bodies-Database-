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
-- Name: asteroid; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.asteroid (
    asteroid_id integer NOT NULL,
    name character varying(30) NOT NULL,
    star_id integer NOT NULL,
    diameter_km integer NOT NULL,
    is_potentially_hazardous boolean NOT NULL,
    composition_type text
);


ALTER TABLE public.asteroid OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.asteroid_asteroid_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.asteroid_asteroid_id_seq OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.asteroid_asteroid_id_seq OWNED BY public.asteroid.asteroid_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text,
    galaxy_type character varying(20) NOT NULL,
    distance_from_earth numeric(10,2),
    has_black_hole boolean NOT NULL,
    age_in_millions_of_years integer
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
    name character varying(30) NOT NULL,
    planet_id integer NOT NULL,
    is_spherical boolean NOT NULL,
    has_atmosphere boolean NOT NULL,
    diameter_km integer,
    orbital_period_days numeric(10,2),
    surface_composition text,
    age_in_millions_of_years integer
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
    name character varying(30) NOT NULL,
    star_id integer NOT NULL,
    planet_type character varying(20) NOT NULL,
    has_life boolean NOT NULL,
    is_spherical boolean NOT NULL,
    distance_from_star numeric(12,3),
    diameter_km integer,
    surface_description text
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
    name character varying(30) NOT NULL,
    galaxy_id integer NOT NULL,
    star_type character varying(20) NOT NULL,
    temperature_kelvin integer,
    is_main_sequence boolean NOT NULL,
    mass_solar_units numeric(8,3),
    distance_from_galaxy_center text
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
-- Name: asteroid asteroid_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid ALTER COLUMN asteroid_id SET DEFAULT nextval('public.asteroid_asteroid_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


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
-- Data for Name: asteroid; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.asteroid VALUES (1, 'Ceres', 1, 940, false, 'Rocky and icy');
INSERT INTO public.asteroid VALUES (2, 'Vesta', 1, 525, false, 'Basaltic rock');
INSERT INTO public.asteroid VALUES (3, 'Apophis', 1, 370, true, 'Stony metallic');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Our home galaxy', 'Spiral', 0.00, true, 13600);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Nearest major galaxy', 'Spiral', 2537.00, true, 10000);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Third-largest in Local Group', 'Spiral', 3000.00, false, 12000);
INSERT INTO public.galaxy VALUES (4, 'Whirlpool', 'Face-on spiral galaxy', 'Spiral', 23000.00, true, 400);
INSERT INTO public.galaxy VALUES (5, 'Sombrero', 'Hat-shaped galaxy', 'Elliptical', 29000.00, true, 13250);
INSERT INTO public.galaxy VALUES (6, 'Cartwheel', 'Ring galaxy', 'Ring', 50000.00, false, 200);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Luna', 3, true, false, 3474, 27.32, 'Rocky basalt and regolith', 4500);
INSERT INTO public.moon VALUES (2, 'Phobos', 4, false, false, 22, 0.32, 'Carbon-rich rock', 4500);
INSERT INTO public.moon VALUES (3, 'Deimos', 4, false, false, 12, 1.26, 'Carbon-rich rock', 4500);
INSERT INTO public.moon VALUES (4, 'Sirius b1', 5, true, true, 2100, 15.50, 'Methane ice', 100);
INSERT INTO public.moon VALUES (5, 'Sirius b2', 5, false, false, 800, 8.20, 'Rocky debris', 100);
INSERT INTO public.moon VALUES (6, 'Sirius c1', 6, true, true, 1800, 45.60, 'Nitrogen ice', 100);
INSERT INTO public.moon VALUES (7, 'Proxima Moon', 7, true, false, 1200, 11.20, 'Iron and silicates', 4600);
INSERT INTO public.moon VALUES (8, 'Proxima Asteroid', 7, false, false, 50, 2.10, 'Metal fragments', 4600);
INSERT INTO public.moon VALUES (9, 'Proxima Ring', 8, false, false, 25, 0.80, 'Ice particles', 4600);
INSERT INTO public.moon VALUES (10, 'Proxima Shadow', 8, true, false, 900, 25.40, 'Dark rocky surface', 4600);
INSERT INTO public.moon VALUES (11, 'Betelgeuse Alpha', 9, false, false, 150, 0.50, 'Molten rock', 400);
INSERT INTO public.moon VALUES (12, 'Betelgeuse Beta', 9, true, true, 2200, 3.20, 'Sulfur compounds', 400);
INSERT INTO public.moon VALUES (13, 'Betelgeuse Gamma', 10, true, false, 1600, 12.80, 'Sand and dust', 400);
INSERT INTO public.moon VALUES (14, 'Betelgeuse Delta', 10, false, false, 300, 5.70, 'Crystalline structures', 400);
INSERT INTO public.moon VALUES (15, 'Vega Moon 1', 11, true, true, 2800, 30.20, 'Water ice and organics', 10000);
INSERT INTO public.moon VALUES (16, 'Vega Moon 2', 11, true, true, 2400, 18.90, 'Frozen methane', 10000);
INSERT INTO public.moon VALUES (17, 'Vega Moon 3', 11, false, false, 600, 7.40, 'Rocky core', 10000);
INSERT INTO public.moon VALUES (18, 'Rigel Frost', 12, true, false, 1900, 45.80, 'Frozen water', 400);
INSERT INTO public.moon VALUES (19, 'Rigel Ice', 12, true, false, 1400, 22.30, 'Pure ice crystals', 400);
INSERT INTO public.moon VALUES (20, 'Rigel Snow', 12, false, false, 400, 8.90, 'Snow and ice debris', 400);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 1, 'Terrestrial', false, true, 57.910, 4879, 'Rocky and cratered');
INSERT INTO public.planet VALUES (2, 'Venus', 1, 'Terrestrial', false, true, 108.210, 12104, 'Hot and volcanic');
INSERT INTO public.planet VALUES (3, 'Earth', 1, 'Terrestrial', true, true, 149.600, 12756, 'Blue planet with oceans');
INSERT INTO public.planet VALUES (4, 'Mars', 1, 'Terrestrial', false, true, 227.920, 6792, 'Red desert planet');
INSERT INTO public.planet VALUES (5, 'Sirius b', 2, 'Gas Giant', false, true, 20.000, 71492, 'Hot Jupiter type');
INSERT INTO public.planet VALUES (6, 'Sirius c', 2, 'Ice Giant', false, true, 35.000, 25362, 'Frozen gas giant');
INSERT INTO public.planet VALUES (7, 'Proxima b', 3, 'Terrestrial', true, true, 0.050, 7160, 'Potentially habitable');
INSERT INTO public.planet VALUES (8, 'Proxima c', 3, 'Gas Giant', false, true, 1.490, 49244, 'Cold gas giant');
INSERT INTO public.planet VALUES (9, 'Betelgeuse I', 4, 'Lava World', false, true, 0.100, 8500, 'Molten surface');
INSERT INTO public.planet VALUES (10, 'Betelgeuse II', 4, 'Desert', false, true, 2.500, 6200, 'Dry and barren');
INSERT INTO public.planet VALUES (11, 'Vega Prime', 5, 'Ocean World', true, true, 1.200, 11800, 'Vast alien oceans');
INSERT INTO public.planet VALUES (12, 'Rigel Alpha', 6, 'Ice World', false, true, 5.800, 9400, 'Frozen ice planet');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 'G-type', 5778, true, 1.000, 'Mid spiral arm');
INSERT INTO public.star VALUES (2, 'Sirius', 1, 'A-type', 9940, true, 2.063, 'Orion arm');
INSERT INTO public.star VALUES (3, 'Proxima Centauri', 1, 'M-type', 3042, true, 0.122, 'Alpha Centauri system');
INSERT INTO public.star VALUES (4, 'Betelgeuse', 1, 'M-type', 3500, false, 20.000, 'Orion constellation');
INSERT INTO public.star VALUES (5, 'Vega', 1, 'A-type', 9602, true, 2.135, 'Lyra constellation');
INSERT INTO public.star VALUES (6, 'Rigel', 1, 'B-type', 12100, true, 23.000, 'Orion constellation');


--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.asteroid_asteroid_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: asteroid asteroid_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_name_key UNIQUE (name);


--
-- Name: asteroid asteroid_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_pkey PRIMARY KEY (asteroid_id);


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
-- Name: asteroid asteroid_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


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

