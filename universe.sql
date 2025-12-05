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
    name character varying(30) NOT NULL,
    age_in_millions_of_years numeric(7,2),
    galaxy_description text,
    galaxy_has_life boolean,
    galaxy_planet_types integer,
    galaxy_star_types integer,
    galaxy_year_discovered integer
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
    moon_radius_in_km numeric(5,2),
    moon_year_discovered integer,
    bigger_than_earths_moon boolean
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
    number_of_moons integer,
    planet_has_life boolean,
    star_id integer NOT NULL,
    planet_radius_in_km numeric(7,2),
    planet_type_id integer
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
-- Name: planet_type; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet_type (
    planet_type_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text
);


ALTER TABLE public.planet_type OWNER TO freecodecamp;

--
-- Name: planet_type_planet_type_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_type_planet_type_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_type_planet_type_id_seq OWNER TO freecodecamp;

--
-- Name: planet_type_planet_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_type_planet_type_id_seq OWNED BY public.planet_type.planet_type_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(30) NOT NULL,
    star_age_in_millions_of_years numeric(8,2),
    star_description text,
    galaxy_id integer NOT NULL,
    star_type character varying(50),
    star_year_discovered integer,
    star_number_of_planets integer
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
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: planet_type planet_type_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_type ALTER COLUMN planet_type_id SET DEFAULT nextval('public.planet_type_planet_type_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Andromeda', NULL, 'This one’s a spiral galaxy, around 2.5 million Light Years from the Earth. The nearest major galaxy to the Milky Way. It is also one of the important galaxies in the list of galaxies.', false, NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES (2, 'Backward', NULL, 'This galaxy appears to rotate backwards!', false, NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES (3, 'Black Eye', NULL, 'The stunning dark band of dust in front of the galaxy’s dark nucleus lends it the nickname ‘Black Eye.’ Black Eye Galaxy is also one of the intriguing galaxies in the list of galaxies.', false, NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES (4, 'Bode’s Galaxy', NULL, 'This one’s named after its inventor, Johann Elert Bode, who discovered it in 1774. It is also one of the oldest known galaxies in the list of galaxies in the universe.', false, NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES (5, 'Cartwheel Galaxy', NULL, 'Cartwheel Galaxy is one of the fun names among galaxy names. The appearance of this galaxy is akin to that of a spiked cartwheel!', false, NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES (6, 'Hoag’s Object', NULL, 'Yet another galaxy, named after its inventor. In this case, Art Hoag. Hoag’s object is also one of the crucial galaxies in the list of galaxies in the universe.', false, NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES (7, 'Fireworks Galaxy', NULL, 'This one derives its name from its bright and spotty appearance. It is one of the most beautiful galaxies among the names of galaxies.', false, NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES (8, 'Milky Way', NULL, 'Its dreamlike appearance from the Earth is that of a Band of Light. These are the names of galaxies.', true, NULL, NULL, NULL);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Luna', 3, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (2, 'Phobos', 4, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (3, 'Deimos', 4, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (4, 'Ganymede', 5, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (5, 'Callisto', 5, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (6, 'Io', 5, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (7, 'Europa', 5, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (8, 'Amalthea', 5, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (9, 'Himalia', 5, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (10, 'Thebe', 5, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (11, 'Elara', 5, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (12, 'Titan', 6, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (13, 'Rhea', 6, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (14, 'Iapetus', 6, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (15, 'Dione', 6, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (16, 'Tethys', 6, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (17, 'Enceladus', 6, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (18, 'Mimas', 6, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (19, 'Hyperion', 6, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (20, 'Phoebe', 6, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (21, 'Janus', 6, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (22, 'Titania', 7, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (23, 'Oberon', 7, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (24, 'Umbriel', 7, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (25, 'Triton', 8, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (26, 'Proteus', 8, NULL, NULL, NULL);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 0, false, 3, NULL, NULL);
INSERT INTO public.planet VALUES (2, 'Venus', 0, false, 3, NULL, NULL);
INSERT INTO public.planet VALUES (3, 'Earth', 1, true, 3, NULL, NULL);
INSERT INTO public.planet VALUES (4, 'Mars', 2, false, 3, NULL, NULL);
INSERT INTO public.planet VALUES (5, 'Jupiter', 92, false, 3, NULL, NULL);
INSERT INTO public.planet VALUES (6, 'Saturn', 145, false, 3, NULL, NULL);
INSERT INTO public.planet VALUES (7, 'Uranus', 27, false, 3, NULL, NULL);
INSERT INTO public.planet VALUES (8, 'Neptune', 14, false, 3, NULL, NULL);
INSERT INTO public.planet VALUES (9, 'Proxima Centauri d', 0, false, 6, NULL, NULL);
INSERT INTO public.planet VALUES (10, 'Proxima Centauri b', 0, false, 6, NULL, NULL);
INSERT INTO public.planet VALUES (11, 'Barnards Star d', NULL, false, 7, NULL, NULL);
INSERT INTO public.planet VALUES (12, 'Barnards Star b', NULL, false, 7, NULL, NULL);


--
-- Data for Name: planet_type; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet_type VALUES (1, 'Sub-Earth', 'A classification of planets "substantially less massive" than Earth and Venus.');
INSERT INTO public.planet_type VALUES (2, 'Super-Earth', 'An extrasolar planet with a mass higher than Earths, but substantially below the mass of the Solar Systems smaller gas giants Uranus and Neptune, which are 14.5 and 17.1 Earth masses respectively.');
INSERT INTO public.planet_type VALUES (3, 'Mega-Earth', 'Proposed neologism for a massive terrestrial exoplanet that is at least ten times the mass of Earth');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Alpheratz', NULL, 'The brightest star in the constellation, it forms part of the "Great Square of Pegasus"', 1, NULL, NULL, 2);
INSERT INTO public.star VALUES (2, 'Mirach', NULL, 'Mirach is a prominent star in the northern constellation of Andromeda. This star is positioned northeast of the Great Square of Pegasus and is potentially visible to all observers north of latitude 54° S. It is commonly used by stargazers to find the Andromeda Galaxy.', 1, NULL, NULL, 0);
INSERT INTO public.star VALUES (3, 'Sun', NULL, 'The Sun is a G-type main-sequence star that makes up about 99.86% of the mass of the Solar System.', 8, NULL, NULL, 8);
INSERT INTO public.star VALUES (4, 'VY Canis Majoris', NULL, 'Is a red hypergiant (RHG) located 4,900 light-years (1.5 kpc) from Earth in the constellation Canis Major. It is the largest known star by radius, and also one of the most luminous.', 8, NULL, NULL, 0);
INSERT INTO public.star VALUES (5, 'NML Cygni', NULL, ' It is one of the largest stars currently known by radius, and is also one of the most luminous and massive cool hypergiants, as well as one of the most luminous stars in the Milky Way.', 8, NULL, NULL, 0);
INSERT INTO public.star VALUES (6, 'Proxima Centauri', NULL, 'Proxima Centauri, the nearest star to Earth after the Sun, is located 4.25 light-years (1.3 parsecs) away in the southern constellation of Centaurus.', 8, NULL, NULL, 3);
INSERT INTO public.star VALUES (7, 'Barnards Star', NULL, 'At 7–12 billion years of age, Barnards Star is considerably older than the Sun, which is 4.5 billion years old, and it might be among the oldest stars in the Milky Way galaxy.', 8, NULL, NULL, 2);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 8, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 26, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: planet_type_planet_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_type_planet_type_id_seq', 3, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 7, true);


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
-- Name: planet_type planet_type_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_type
    ADD CONSTRAINT planet_type_name_key UNIQUE (name);


--
-- Name: planet_type planet_type_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_type
    ADD CONSTRAINT planet_type_pkey PRIMARY KEY (planet_type_id);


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
-- Name: planet planet_planet_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_planet_type_id_fkey FOREIGN KEY (planet_type_id) REFERENCES public.planet_type(planet_type_id);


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

