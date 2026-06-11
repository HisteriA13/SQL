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
-- Name: alien_species; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.alien_species (
    alien_species_id integer NOT NULL,
    name character varying(50) NOT NULL,
    intelligence_level integer NOT NULL,
    friendly boolean NOT NULL,
    home_planet character varying(50) NOT NULL,
    description text
);


ALTER TABLE public.alien_species OWNER TO freecodecamp;

--
-- Name: alien_species_alien_species_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.alien_species_alien_species_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.alien_species_alien_species_id_seq OWNER TO freecodecamp;

--
-- Name: alien_species_alien_species_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.alien_species_alien_species_id_seq OWNED BY public.alien_species.alien_species_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(50) NOT NULL,
    age_billions integer NOT NULL,
    diameter_lightyears integer,
    has_black_hole boolean NOT NULL,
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
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(50) NOT NULL,
    radius_km integer,
    has_base boolean NOT NULL,
    resource text,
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
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(50) NOT NULL,
    population_billions integer,
    gravity_factor numeric(4,2),
    habitable boolean NOT NULL,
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
    name character varying(50) NOT NULL,
    temperature integer NOT NULL,
    mass_factor numeric(5,2),
    is_binary boolean NOT NULL,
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
-- Name: alien_species alien_species_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.alien_species ALTER COLUMN alien_species_id SET DEFAULT nextval('public.alien_species_alien_species_id_seq'::regclass);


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
-- Data for Name: alien_species; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.alien_species VALUES (1, 'Zorgons', 180, false, 'Krypton-X', 'Aggressive warriors');
INSERT INTO public.alien_species VALUES (2, 'Pixelians', 210, true, 'Pixelon', 'Digital lifeforms');
INSERT INTO public.alien_species VALUES (3, 'Mechanoids', 250, true, 'Mecha World', 'Sentient machines');
INSERT INTO public.alien_species VALUES (4, 'Quantum Elves', 220, true, 'Arcadia', 'Masters of quantum magic');
INSERT INTO public.alien_species VALUES (5, 'Void Walkers', 300, false, 'Void Pearl', 'Interdimensional beings');
INSERT INTO public.alien_species VALUES (6, 'Nano Swarm', 170, true, 'Nano Moon', 'Collective intelligence');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 13, 100000, true, 'Home galaxy');
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 10, 220000, true, 'Nearest major galaxy');
INSERT INTO public.galaxy VALUES (3, 'Cyber Nexus', 7, 150000, false, 'Galaxy of AI civilizations');
INSERT INTO public.galaxy VALUES (4, 'Omega Sector', 9, 175000, true, 'Military stronghold galaxy');
INSERT INTO public.galaxy VALUES (5, 'Quantum Spiral', 11, 210000, false, 'Quantum anomaly region');
INSERT INTO public.galaxy VALUES (6, 'Nebula Prime', 8, 120000, true, 'Nebula-rich galaxy');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Luna-X', 1700, true, 'Helium-3', 1);
INSERT INTO public.moon VALUES (2, 'Bitrock', 900, false, 'Iron', 1);
INSERT INTO public.moon VALUES (3, 'Data Moon', 1200, true, 'Silicon', 2);
INSERT INTO public.moon VALUES (4, 'AI-01', 800, true, 'Quantum Chips', 2);
INSERT INTO public.moon VALUES (5, 'Gamma Dust', 600, false, 'Titanium', 3);
INSERT INTO public.moon VALUES (6, 'Shadow Orb', 1100, true, 'Dark Matter', 3);
INSERT INTO public.moon VALUES (7, 'Titan Minor', 1500, false, 'Nickel', 4);
INSERT INTO public.moon VALUES (8, 'Quantum Rock', 1300, true, 'Quantum Crystal', 4);
INSERT INTO public.moon VALUES (9, 'Nova Echo', 700, false, 'Gold', 5);
INSERT INTO public.moon VALUES (10, 'Crystal-7', 1000, true, 'Crystal', 5);
INSERT INTO public.moon VALUES (11, 'Cyber Dust', 500, false, 'Lithium', 6);
INSERT INTO public.moon VALUES (12, 'Iron Halo', 900, true, 'Iron', 6);
INSERT INTO public.moon VALUES (13, 'Dark Byte', 750, true, 'Rare Metals', 7);
INSERT INTO public.moon VALUES (14, 'Neon Orb', 1200, false, 'Neon Gas', 8);
INSERT INTO public.moon VALUES (15, 'Astro Mine', 1400, true, 'Uranium', 8);
INSERT INTO public.moon VALUES (16, 'Eclipse Core', 1600, true, 'Dark Energy', 9);
INSERT INTO public.moon VALUES (17, 'Nano Moon', 850, false, 'Nanites', 10);
INSERT INTO public.moon VALUES (18, 'Plasma Ring', 1300, true, 'Plasma', 10);
INSERT INTO public.moon VALUES (19, 'Omega Rock', 1000, false, 'Cobalt', 11);
INSERT INTO public.moon VALUES (20, 'Void Pearl', 1700, true, 'Void Crystal', 12);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth-404', 8, 1.00, true, 1);
INSERT INTO public.planet VALUES (2, 'Neo Terra', 15, 1.20, true, 1);
INSERT INTO public.planet VALUES (3, 'Cyberia', 20, 0.90, true, 2);
INSERT INTO public.planet VALUES (4, 'Krypton-X', 5, 2.10, true, 2);
INSERT INTO public.planet VALUES (5, 'Pandora Prime', 3, 0.80, true, 3);
INSERT INTO public.planet VALUES (6, 'Vulcanis', 0, 1.70, false, 3);
INSERT INTO public.planet VALUES (7, 'Nexus-7', 12, 1.10, true, 4);
INSERT INTO public.planet VALUES (8, 'Titan Forge', 7, 1.50, true, 4);
INSERT INTO public.planet VALUES (9, 'Arcadia', 18, 0.95, true, 5);
INSERT INTO public.planet VALUES (10, 'Pixelon', 25, 0.70, true, 5);
INSERT INTO public.planet VALUES (11, 'Solaris IX', 2, 1.30, false, 6);
INSERT INTO public.planet VALUES (12, 'Mecha World', 30, 1.40, true, 6);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sol-X', 5800, 1.00, false, 1);
INSERT INTO public.star VALUES (2, 'Vega Prime', 9600, 2.10, false, 2);
INSERT INTO public.star VALUES (3, 'Hyperion', 12000, 3.50, true, 3);
INSERT INTO public.star VALUES (4, 'Red Titan', 4300, 1.70, false, 4);
INSERT INTO public.star VALUES (5, 'Photon Core', 15000, 4.20, true, 5);
INSERT INTO public.star VALUES (6, 'Zenith-9', 8000, 2.80, false, 6);


--
-- Name: alien_species_alien_species_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.alien_species_alien_species_id_seq', 6, true);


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
-- Name: alien_species alien_species_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.alien_species
    ADD CONSTRAINT alien_species_name_key UNIQUE (name);


--
-- Name: alien_species alien_species_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.alien_species
    ADD CONSTRAINT alien_species_pkey PRIMARY KEY (alien_species_id);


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

