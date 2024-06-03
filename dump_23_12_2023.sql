--
-- PostgreSQL database cluster dump
--

SET default_transaction_read_only = off;

SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;

--
-- Drop databases (except postgres and template1)
--





--
-- Drop roles
--

DROP ROLE postgres;


--
-- Roles
--

CREATE ROLE postgres;
ALTER ROLE postgres WITH SUPERUSER INHERIT CREATEROLE CREATEDB LOGIN REPLICATION BYPASSRLS;






--
-- Databases
--

--
-- Database "template1" dump
--

--
-- PostgreSQL database dump
--

-- Dumped from database version 13.8 (Debian 13.8-1.pgdg110+1)
-- Dumped by pg_dump version 13.8 (Debian 13.8-1.pgdg110+1)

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

UPDATE pg_catalog.pg_database SET datistemplate = false WHERE datname = 'template1';
DROP DATABASE template1;
--
-- Name: template1; Type: DATABASE; Schema: -; Owner: postgres
--

CREATE DATABASE template1 WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE = 'en_US.utf8';


ALTER DATABASE template1 OWNER TO postgres;

\connect template1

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
-- Name: DATABASE template1; Type: COMMENT; Schema: -; Owner: postgres
--

COMMENT ON DATABASE template1 IS 'default template for new databases';


--
-- Name: template1; Type: DATABASE PROPERTIES; Schema: -; Owner: postgres
--

ALTER DATABASE template1 IS_TEMPLATE = true;


\connect template1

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
-- Name: DATABASE template1; Type: ACL; Schema: -; Owner: postgres
--

REVOKE CONNECT,TEMPORARY ON DATABASE template1 FROM PUBLIC;
GRANT CONNECT ON DATABASE template1 TO PUBLIC;


--
-- PostgreSQL database dump complete
--

--
-- Database "postgres" dump
--

--
-- PostgreSQL database dump
--

-- Dumped from database version 13.8 (Debian 13.8-1.pgdg110+1)
-- Dumped by pg_dump version 13.8 (Debian 13.8-1.pgdg110+1)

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

DROP DATABASE postgres;
--
-- Name: postgres; Type: DATABASE; Schema: -; Owner: postgres
--

CREATE DATABASE postgres WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE = 'en_US.utf8';


ALTER DATABASE postgres OWNER TO postgres;

\connect postgres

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
-- Name: DATABASE postgres; Type: COMMENT; Schema: -; Owner: postgres
--

COMMENT ON DATABASE postgres IS 'default administrative connection database';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: account_emailaddress; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.account_emailaddress (
    id integer NOT NULL,
    email character varying(254) NOT NULL,
    verified boolean NOT NULL,
    "primary" boolean NOT NULL,
    user_id integer NOT NULL
);


ALTER TABLE public.account_emailaddress OWNER TO postgres;

--
-- Name: account_emailaddress_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.account_emailaddress_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.account_emailaddress_id_seq OWNER TO postgres;

--
-- Name: account_emailaddress_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.account_emailaddress_id_seq OWNED BY public.account_emailaddress.id;


--
-- Name: account_emailconfirmation; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.account_emailconfirmation (
    id integer NOT NULL,
    created timestamp with time zone NOT NULL,
    sent timestamp with time zone,
    key character varying(64) NOT NULL,
    email_address_id integer NOT NULL
);


ALTER TABLE public.account_emailconfirmation OWNER TO postgres;

--
-- Name: account_emailconfirmation_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.account_emailconfirmation_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.account_emailconfirmation_id_seq OWNER TO postgres;

--
-- Name: account_emailconfirmation_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.account_emailconfirmation_id_seq OWNED BY public.account_emailconfirmation.id;


--
-- Name: ads_ads; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.ads_ads (
    id bigint NOT NULL,
    image character varying(100) NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL
);


ALTER TABLE public.ads_ads OWNER TO postgres;

--
-- Name: ads_ads_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.ads_ads_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.ads_ads_id_seq OWNER TO postgres;

--
-- Name: ads_ads_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.ads_ads_id_seq OWNED BY public.ads_ads.id;


--
-- Name: api_ownerswipe; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_ownerswipe (
    id bigint NOT NULL,
    created_at timestamp with time zone NOT NULL,
    owner_id bigint NOT NULL,
    pet_id bigint NOT NULL
);


ALTER TABLE public.api_ownerswipe OWNER TO postgres;

--
-- Name: api_ownerswipe_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.api_ownerswipe_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.api_ownerswipe_id_seq OWNER TO postgres;

--
-- Name: api_ownerswipe_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.api_ownerswipe_id_seq OWNED BY public.api_ownerswipe.id;


--
-- Name: api_pet; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_pet (
    id bigint NOT NULL,
    name character varying(50) NOT NULL,
    rescued_at timestamp with time zone NOT NULL,
    bought_at timestamp with time zone,
    is_deleted boolean NOT NULL,
    owner_id integer,
    rescuer_id integer NOT NULL,
    data jsonb,
    video character varying(100),
    adopted boolean NOT NULL,
    pet_type_id bigint
);


ALTER TABLE public.api_pet OWNER TO postgres;

--
-- Name: api_pet_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.api_pet_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.api_pet_id_seq OWNER TO postgres;

--
-- Name: api_pet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.api_pet_id_seq OWNED BY public.api_pet.id;


--
-- Name: api_pet_photo; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_pet_photo (
    id bigint NOT NULL,
    pet_id bigint NOT NULL,
    petimage_id bigint NOT NULL
);


ALTER TABLE public.api_pet_photo OWNER TO postgres;

--
-- Name: api_pet_photo_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.api_pet_photo_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.api_pet_photo_id_seq OWNER TO postgres;

--
-- Name: api_pet_photo_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.api_pet_photo_id_seq OWNED BY public.api_pet_photo.id;


--
-- Name: api_pet_swipes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_pet_swipes (
    id bigint NOT NULL,
    pet_id bigint NOT NULL,
    profile_id bigint NOT NULL
);


ALTER TABLE public.api_pet_swipes OWNER TO postgres;

--
-- Name: api_pet_swipes_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.api_pet_swipes_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.api_pet_swipes_id_seq OWNER TO postgres;

--
-- Name: api_pet_swipes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.api_pet_swipes_id_seq OWNED BY public.api_pet_swipes.id;


--
-- Name: api_petimage; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_petimage (
    id bigint NOT NULL,
    created_at timestamp with time zone NOT NULL,
    image character varying(100)
);


ALTER TABLE public.api_petimage OWNER TO postgres;

--
-- Name: api_petimage_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.api_petimage_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.api_petimage_id_seq OWNER TO postgres;

--
-- Name: api_petimage_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.api_petimage_id_seq OWNED BY public.api_petimage.id;


--
-- Name: api_pettype; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_pettype (
    id bigint NOT NULL,
    name character varying(50) NOT NULL
);


ALTER TABLE public.api_pettype OWNER TO postgres;

--
-- Name: api_pettype_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.api_pettype_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.api_pettype_id_seq OWNER TO postgres;

--
-- Name: api_pettype_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.api_pettype_id_seq OWNED BY public.api_pettype.id;


--
-- Name: api_report; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_report (
    id bigint NOT NULL,
    reason character varying(100) NOT NULL,
    is_deleted boolean NOT NULL,
    reported_id integer NOT NULL,
    reported_by_id integer NOT NULL
);


ALTER TABLE public.api_report OWNER TO postgres;

--
-- Name: api_report_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.api_report_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.api_report_id_seq OWNER TO postgres;

--
-- Name: api_report_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.api_report_id_seq OWNED BY public.api_report.id;


--
-- Name: auth_group; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.auth_group (
    id integer NOT NULL,
    name character varying(150) NOT NULL
);


ALTER TABLE public.auth_group OWNER TO postgres;

--
-- Name: auth_group_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.auth_group_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.auth_group_id_seq OWNER TO postgres;

--
-- Name: auth_group_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.auth_group_id_seq OWNED BY public.auth_group.id;


--
-- Name: auth_group_permissions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.auth_group_permissions (
    id bigint NOT NULL,
    group_id integer NOT NULL,
    permission_id integer NOT NULL
);


ALTER TABLE public.auth_group_permissions OWNER TO postgres;

--
-- Name: auth_group_permissions_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.auth_group_permissions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.auth_group_permissions_id_seq OWNER TO postgres;

--
-- Name: auth_group_permissions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.auth_group_permissions_id_seq OWNED BY public.auth_group_permissions.id;


--
-- Name: auth_permission; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.auth_permission (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    content_type_id integer NOT NULL,
    codename character varying(100) NOT NULL
);


ALTER TABLE public.auth_permission OWNER TO postgres;

--
-- Name: auth_permission_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.auth_permission_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.auth_permission_id_seq OWNER TO postgres;

--
-- Name: auth_permission_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.auth_permission_id_seq OWNED BY public.auth_permission.id;


--
-- Name: auth_user; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.auth_user (
    id integer NOT NULL,
    password character varying(128) NOT NULL,
    last_login timestamp with time zone,
    is_superuser boolean NOT NULL,
    username character varying(150) NOT NULL,
    first_name character varying(150) NOT NULL,
    last_name character varying(150) NOT NULL,
    email character varying(254) NOT NULL,
    is_staff boolean NOT NULL,
    is_active boolean NOT NULL,
    date_joined timestamp with time zone NOT NULL,
    is_admin_seller boolean NOT NULL,
    is_seller boolean NOT NULL
);


ALTER TABLE public.auth_user OWNER TO postgres;

--
-- Name: auth_user_groups; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.auth_user_groups (
    id bigint NOT NULL,
    user_id integer NOT NULL,
    group_id integer NOT NULL
);


ALTER TABLE public.auth_user_groups OWNER TO postgres;

--
-- Name: auth_user_groups_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.auth_user_groups_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.auth_user_groups_id_seq OWNER TO postgres;

--
-- Name: auth_user_groups_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.auth_user_groups_id_seq OWNED BY public.auth_user_groups.id;


--
-- Name: auth_user_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.auth_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.auth_user_id_seq OWNER TO postgres;

--
-- Name: auth_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.auth_user_id_seq OWNED BY public.auth_user.id;


--
-- Name: auth_user_user_permissions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.auth_user_user_permissions (
    id bigint NOT NULL,
    user_id integer NOT NULL,
    permission_id integer NOT NULL
);


ALTER TABLE public.auth_user_user_permissions OWNER TO postgres;

--
-- Name: auth_user_user_permissions_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.auth_user_user_permissions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.auth_user_user_permissions_id_seq OWNER TO postgres;

--
-- Name: auth_user_user_permissions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.auth_user_user_permissions_id_seq OWNED BY public.auth_user_user_permissions.id;


--
-- Name: authtoken_token; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.authtoken_token (
    key character varying(40) NOT NULL,
    created timestamp with time zone NOT NULL,
    user_id integer NOT NULL
);


ALTER TABLE public.authtoken_token OWNER TO postgres;

--
-- Name: chat_chatroom; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.chat_chatroom (
    id bigint NOT NULL,
    static_id uuid NOT NULL,
    created_at timestamp with time zone NOT NULL
);


ALTER TABLE public.chat_chatroom OWNER TO postgres;

--
-- Name: chat_chatroom_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.chat_chatroom_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.chat_chatroom_id_seq OWNER TO postgres;

--
-- Name: chat_chatroom_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.chat_chatroom_id_seq OWNED BY public.chat_chatroom.id;


--
-- Name: chat_chatroom_users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.chat_chatroom_users (
    id bigint NOT NULL,
    chatroom_id bigint NOT NULL,
    user_id integer NOT NULL
);


ALTER TABLE public.chat_chatroom_users OWNER TO postgres;

--
-- Name: chat_chatroom_users_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.chat_chatroom_users_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.chat_chatroom_users_id_seq OWNER TO postgres;

--
-- Name: chat_chatroom_users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.chat_chatroom_users_id_seq OWNED BY public.chat_chatroom_users.id;


--
-- Name: chat_message; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.chat_message (
    id bigint NOT NULL,
    static_id uuid NOT NULL,
    created_at timestamp with time zone NOT NULL,
    text text,
    chatroom_id bigint NOT NULL,
    user_id integer NOT NULL,
    read boolean NOT NULL,
    image character varying(100)
);


ALTER TABLE public.chat_message OWNER TO postgres;

--
-- Name: chat_message_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.chat_message_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.chat_message_id_seq OWNER TO postgres;

--
-- Name: chat_message_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.chat_message_id_seq OWNED BY public.chat_message.id;


--
-- Name: coupons_coupon; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.coupons_coupon (
    id bigint NOT NULL,
    code character varying(64) NOT NULL,
    discount_value numeric(5,2) NOT NULL,
    redeemed_status boolean NOT NULL,
    description text,
    created timestamp with time zone NOT NULL,
    updated timestamp with time zone NOT NULL,
    user_id integer NOT NULL
);


ALTER TABLE public.coupons_coupon OWNER TO postgres;

--
-- Name: coupons_coupon_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.coupons_coupon_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.coupons_coupon_id_seq OWNER TO postgres;

--
-- Name: coupons_coupon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.coupons_coupon_id_seq OWNED BY public.coupons_coupon.id;


--
-- Name: django_admin_log; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.django_admin_log (
    id integer NOT NULL,
    action_time timestamp with time zone NOT NULL,
    object_id text,
    object_repr character varying(200) NOT NULL,
    action_flag smallint NOT NULL,
    change_message text NOT NULL,
    content_type_id integer,
    user_id integer NOT NULL,
    CONSTRAINT django_admin_log_action_flag_check CHECK ((action_flag >= 0))
);


ALTER TABLE public.django_admin_log OWNER TO postgres;

--
-- Name: django_admin_log_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.django_admin_log_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.django_admin_log_id_seq OWNER TO postgres;

--
-- Name: django_admin_log_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.django_admin_log_id_seq OWNED BY public.django_admin_log.id;


--
-- Name: django_content_type; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.django_content_type (
    id integer NOT NULL,
    app_label character varying(100) NOT NULL,
    model character varying(100) NOT NULL
);


ALTER TABLE public.django_content_type OWNER TO postgres;

--
-- Name: django_content_type_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.django_content_type_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.django_content_type_id_seq OWNER TO postgres;

--
-- Name: django_content_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.django_content_type_id_seq OWNED BY public.django_content_type.id;


--
-- Name: django_migrations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.django_migrations (
    id bigint NOT NULL,
    app character varying(255) NOT NULL,
    name character varying(255) NOT NULL,
    applied timestamp with time zone NOT NULL
);


ALTER TABLE public.django_migrations OWNER TO postgres;

--
-- Name: django_migrations_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.django_migrations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.django_migrations_id_seq OWNER TO postgres;

--
-- Name: django_migrations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.django_migrations_id_seq OWNED BY public.django_migrations.id;


--
-- Name: django_session; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.django_session (
    session_key character varying(40) NOT NULL,
    session_data text NOT NULL,
    expire_date timestamp with time zone NOT NULL
);


ALTER TABLE public.django_session OWNER TO postgres;

--
-- Name: marketplace_brand; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.marketplace_brand (
    id bigint NOT NULL,
    name character varying(50) NOT NULL,
    is_deleted boolean NOT NULL
);


ALTER TABLE public.marketplace_brand OWNER TO postgres;

--
-- Name: marketplace_brand_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.marketplace_brand_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.marketplace_brand_id_seq OWNER TO postgres;

--
-- Name: marketplace_brand_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.marketplace_brand_id_seq OWNED BY public.marketplace_brand.id;


--
-- Name: marketplace_category; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.marketplace_category (
    id bigint NOT NULL,
    name character varying(50) NOT NULL,
    description text NOT NULL,
    category_img character varying(100) NOT NULL,
    parent_id bigint
);


ALTER TABLE public.marketplace_category OWNER TO postgres;

--
-- Name: marketplace_category_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.marketplace_category_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.marketplace_category_id_seq OWNER TO postgres;

--
-- Name: marketplace_category_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.marketplace_category_id_seq OWNED BY public.marketplace_category.id;


--
-- Name: marketplace_product; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.marketplace_product (
    id bigint NOT NULL,
    name character varying(100) NOT NULL,
    description text NOT NULL,
    price numeric(6,2) NOT NULL,
    quantity integer NOT NULL,
    weight double precision NOT NULL,
    static_id uuid NOT NULL,
    product_type boolean NOT NULL,
    product_img character varying(100) NOT NULL,
    is_deleted boolean NOT NULL,
    brand_id bigint NOT NULL,
    category_id bigint NOT NULL,
    seller_id integer NOT NULL,
    weight_unit_id bigint NOT NULL
);


ALTER TABLE public.marketplace_product OWNER TO postgres;

--
-- Name: marketplace_product_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.marketplace_product_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.marketplace_product_id_seq OWNER TO postgres;

--
-- Name: marketplace_product_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.marketplace_product_id_seq OWNED BY public.marketplace_product.id;


--
-- Name: marketplace_productimages; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.marketplace_productimages (
    id bigint NOT NULL,
    image character varying(100) NOT NULL,
    product_id bigint NOT NULL
);


ALTER TABLE public.marketplace_productimages OWNER TO postgres;

--
-- Name: marketplace_productimages_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.marketplace_productimages_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.marketplace_productimages_id_seq OWNER TO postgres;

--
-- Name: marketplace_productimages_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.marketplace_productimages_id_seq OWNED BY public.marketplace_productimages.id;


--
-- Name: marketplace_weightunit; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.marketplace_weightunit (
    id bigint NOT NULL,
    name character varying(50) NOT NULL
);


ALTER TABLE public.marketplace_weightunit OWNER TO postgres;

--
-- Name: marketplace_weightunit_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.marketplace_weightunit_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.marketplace_weightunit_id_seq OWNER TO postgres;

--
-- Name: marketplace_weightunit_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.marketplace_weightunit_id_seq OWNED BY public.marketplace_weightunit.id;


--
-- Name: order_deliverycost; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.order_deliverycost (
    id bigint NOT NULL,
    delivery_cost numeric(10,2) NOT NULL,
    description text,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL
);


ALTER TABLE public.order_deliverycost OWNER TO postgres;

--
-- Name: order_deliverycost_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.order_deliverycost_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.order_deliverycost_id_seq OWNER TO postgres;

--
-- Name: order_deliverycost_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.order_deliverycost_id_seq OWNED BY public.order_deliverycost.id;


--
-- Name: order_order; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.order_order (
    id bigint NOT NULL,
    mrp_total numeric(6,2) NOT NULL,
    delivery_cost numeric(6,2) NOT NULL,
    discount_coupon_amount numeric(6,2) NOT NULL,
    payable_amount numeric(6,2) NOT NULL,
    order_status character varying(50) NOT NULL,
    ordered_date timestamp with time zone NOT NULL,
    payment_status character varying(50) NOT NULL,
    coupon_id bigint,
    seller_id integer NOT NULL,
    user_id integer NOT NULL,
    order_id character varying(20) NOT NULL,
    patym_order_uid character varying(100) NOT NULL,
    shipping_address_id bigint
);


ALTER TABLE public.order_order OWNER TO postgres;

--
-- Name: order_order_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.order_order_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.order_order_id_seq OWNER TO postgres;

--
-- Name: order_order_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.order_order_id_seq OWNED BY public.order_order.id;


--
-- Name: order_orderaddress; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.order_orderaddress (
    id bigint NOT NULL,
    fullname character varying(100) NOT NULL,
    house_no character varying(100) NOT NULL,
    address1 character varying(200) NOT NULL,
    address2 character varying(200),
    zip_code character varying(12) NOT NULL,
    mobile_no character varying(10) NOT NULL,
    city character varying(50) NOT NULL,
    state character varying(50) NOT NULL,
    country character varying(50) NOT NULL,
    address_type character varying(1) NOT NULL,
    order_id bigint NOT NULL,
    user_id integer NOT NULL
);


ALTER TABLE public.order_orderaddress OWNER TO postgres;

--
-- Name: order_orderaddress_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.order_orderaddress_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.order_orderaddress_id_seq OWNER TO postgres;

--
-- Name: order_orderaddress_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.order_orderaddress_id_seq OWNED BY public.order_orderaddress.id;


--
-- Name: order_orderitem; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.order_orderitem (
    id bigint NOT NULL,
    product_price numeric(6,2) NOT NULL,
    quantity integer NOT NULL,
    order_amount numeric(6,2) NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    order_id bigint,
    product_id bigint NOT NULL,
    seller_id integer,
    user_id integer NOT NULL
);


ALTER TABLE public.order_orderitem OWNER TO postgres;

--
-- Name: order_orderitem_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.order_orderitem_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.order_orderitem_id_seq OWNER TO postgres;

--
-- Name: order_orderitem_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.order_orderitem_id_seq OWNED BY public.order_orderitem.id;


--
-- Name: payments_paymenttransaction; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.payments_paymenttransaction (
    id bigint NOT NULL,
    static_id uuid NOT NULL,
    made_on timestamp with time zone NOT NULL,
    checksum character varying(1000) NOT NULL,
    payment_status character varying(50) NOT NULL,
    "txnId" character varying(100) NOT NULL,
    patym_order_uid character varying(100) NOT NULL,
    "txnAmount" numeric(6,2) NOT NULL,
    "txnDate" character varying(100) NOT NULL,
    "bankTxnId" character varying(100) NOT NULL,
    "txnType" character varying(100) NOT NULL,
    "gatewayName" character varying(100) NOT NULL,
    "bankName" character varying(100) NOT NULL,
    mid character varying(100) NOT NULL,
    "paymentMode" character varying(100) NOT NULL,
    user_id integer
);


ALTER TABLE public.payments_paymenttransaction OWNER TO postgres;

--
-- Name: payments_paymenttransaction_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.payments_paymenttransaction_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.payments_paymenttransaction_id_seq OWNER TO postgres;

--
-- Name: payments_paymenttransaction_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.payments_paymenttransaction_id_seq OWNED BY public.payments_paymenttransaction.id;


--
-- Name: socialaccount_socialaccount; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.socialaccount_socialaccount (
    id integer NOT NULL,
    provider character varying(30) NOT NULL,
    uid character varying(191) NOT NULL,
    last_login timestamp with time zone NOT NULL,
    date_joined timestamp with time zone NOT NULL,
    extra_data text NOT NULL,
    user_id integer NOT NULL
);


ALTER TABLE public.socialaccount_socialaccount OWNER TO postgres;

--
-- Name: socialaccount_socialaccount_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.socialaccount_socialaccount_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.socialaccount_socialaccount_id_seq OWNER TO postgres;

--
-- Name: socialaccount_socialaccount_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.socialaccount_socialaccount_id_seq OWNED BY public.socialaccount_socialaccount.id;


--
-- Name: socialaccount_socialapp; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.socialaccount_socialapp (
    id integer NOT NULL,
    provider character varying(30) NOT NULL,
    name character varying(40) NOT NULL,
    client_id character varying(191) NOT NULL,
    secret character varying(191) NOT NULL,
    key character varying(191) NOT NULL
);


ALTER TABLE public.socialaccount_socialapp OWNER TO postgres;

--
-- Name: socialaccount_socialapp_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.socialaccount_socialapp_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.socialaccount_socialapp_id_seq OWNER TO postgres;

--
-- Name: socialaccount_socialapp_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.socialaccount_socialapp_id_seq OWNED BY public.socialaccount_socialapp.id;


--
-- Name: socialaccount_socialtoken; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.socialaccount_socialtoken (
    id integer NOT NULL,
    token text NOT NULL,
    token_secret text NOT NULL,
    expires_at timestamp with time zone,
    account_id integer NOT NULL,
    app_id integer NOT NULL
);


ALTER TABLE public.socialaccount_socialtoken OWNER TO postgres;

--
-- Name: socialaccount_socialtoken_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.socialaccount_socialtoken_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.socialaccount_socialtoken_id_seq OWNER TO postgres;

--
-- Name: socialaccount_socialtoken_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.socialaccount_socialtoken_id_seq OWNED BY public.socialaccount_socialtoken.id;


--
-- Name: user_address; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.user_address (
    address1 character varying(200) NOT NULL,
    address2 character varying(200),
    address_type character varying(1) NOT NULL,
    city character varying(50) NOT NULL,
    country character varying(50) NOT NULL,
    fullname character varying(100) NOT NULL,
    house_no character varying(100) NOT NULL,
    state character varying(50) NOT NULL,
    zip_code character varying(12) NOT NULL,
    mobile_no character varying(10) NOT NULL,
    id bigint,
    user_id integer NOT NULL
);


ALTER TABLE public.user_address OWNER TO postgres;

--
-- Name: user_address_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.user_address_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.user_address_id_seq OWNER TO postgres;

--
-- Name: user_address_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.user_address_id_seq OWNED BY public.user_address.id;


--
-- Name: user_profile; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.user_profile (
    id bigint NOT NULL,
    job character varying(50),
    created_at timestamp with time zone NOT NULL,
    user_id integer NOT NULL,
    data jsonb,
    reg_token character varying(260),
    name character varying(50),
    age integer,
    email character varying(100),
    hide boolean NOT NULL,
    bio character varying(500),
    is_deleted boolean NOT NULL
);


ALTER TABLE public.user_profile OWNER TO postgres;

--
-- Name: user_profile_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.user_profile_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.user_profile_id_seq OWNER TO postgres;

--
-- Name: user_profile_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.user_profile_id_seq OWNED BY public.user_profile.id;


--
-- Name: user_profile_photo; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.user_profile_photo (
    id bigint NOT NULL,
    profile_id bigint NOT NULL,
    userimage_id bigint NOT NULL
);


ALTER TABLE public.user_profile_photo OWNER TO postgres;

--
-- Name: user_profile_photo_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.user_profile_photo_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.user_profile_photo_id_seq OWNER TO postgres;

--
-- Name: user_profile_photo_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.user_profile_photo_id_seq OWNED BY public.user_profile_photo.id;


--
-- Name: user_swipes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.user_swipes (
    id bigint NOT NULL,
    profile_id bigint NOT NULL
);


ALTER TABLE public.user_swipes OWNER TO postgres;

--
-- Name: user_swipes_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.user_swipes_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.user_swipes_id_seq OWNER TO postgres;

--
-- Name: user_swipes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.user_swipes_id_seq OWNED BY public.user_swipes.id;


--
-- Name: user_swipes_others; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.user_swipes_others (
    id bigint NOT NULL,
    swipes_id bigint NOT NULL,
    profile_id bigint NOT NULL
);


ALTER TABLE public.user_swipes_others OWNER TO postgres;

--
-- Name: user_swipes_others_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.user_swipes_others_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.user_swipes_others_id_seq OWNER TO postgres;

--
-- Name: user_swipes_others_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.user_swipes_others_id_seq OWNED BY public.user_swipes_others.id;


--
-- Name: user_userimage; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.user_userimage (
    id bigint NOT NULL,
    created_at timestamp with time zone NOT NULL,
    image character varying(100)
);


ALTER TABLE public.user_userimage OWNER TO postgres;

--
-- Name: user_userimage_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.user_userimage_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.user_userimage_id_seq OWNER TO postgres;

--
-- Name: user_userimage_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.user_userimage_id_seq OWNED BY public.user_userimage.id;


--
-- Name: account_emailaddress id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.account_emailaddress ALTER COLUMN id SET DEFAULT nextval('public.account_emailaddress_id_seq'::regclass);


--
-- Name: account_emailconfirmation id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.account_emailconfirmation ALTER COLUMN id SET DEFAULT nextval('public.account_emailconfirmation_id_seq'::regclass);


--
-- Name: ads_ads id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ads_ads ALTER COLUMN id SET DEFAULT nextval('public.ads_ads_id_seq'::regclass);


--
-- Name: api_ownerswipe id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ownerswipe ALTER COLUMN id SET DEFAULT nextval('public.api_ownerswipe_id_seq'::regclass);


--
-- Name: api_pet id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_pet ALTER COLUMN id SET DEFAULT nextval('public.api_pet_id_seq'::regclass);


--
-- Name: api_pet_photo id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_pet_photo ALTER COLUMN id SET DEFAULT nextval('public.api_pet_photo_id_seq'::regclass);


--
-- Name: api_pet_swipes id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_pet_swipes ALTER COLUMN id SET DEFAULT nextval('public.api_pet_swipes_id_seq'::regclass);


--
-- Name: api_petimage id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_petimage ALTER COLUMN id SET DEFAULT nextval('public.api_petimage_id_seq'::regclass);


--
-- Name: api_pettype id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_pettype ALTER COLUMN id SET DEFAULT nextval('public.api_pettype_id_seq'::regclass);


--
-- Name: api_report id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_report ALTER COLUMN id SET DEFAULT nextval('public.api_report_id_seq'::regclass);


--
-- Name: auth_group id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.auth_group ALTER COLUMN id SET DEFAULT nextval('public.auth_group_id_seq'::regclass);


--
-- Name: auth_group_permissions id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.auth_group_permissions ALTER COLUMN id SET DEFAULT nextval('public.auth_group_permissions_id_seq'::regclass);


--
-- Name: auth_permission id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.auth_permission ALTER COLUMN id SET DEFAULT nextval('public.auth_permission_id_seq'::regclass);


--
-- Name: auth_user id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.auth_user ALTER COLUMN id SET DEFAULT nextval('public.auth_user_id_seq'::regclass);


--
-- Name: auth_user_groups id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.auth_user_groups ALTER COLUMN id SET DEFAULT nextval('public.auth_user_groups_id_seq'::regclass);


--
-- Name: auth_user_user_permissions id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.auth_user_user_permissions ALTER COLUMN id SET DEFAULT nextval('public.auth_user_user_permissions_id_seq'::regclass);


--
-- Name: chat_chatroom id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.chat_chatroom ALTER COLUMN id SET DEFAULT nextval('public.chat_chatroom_id_seq'::regclass);


--
-- Name: chat_chatroom_users id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.chat_chatroom_users ALTER COLUMN id SET DEFAULT nextval('public.chat_chatroom_users_id_seq'::regclass);


--
-- Name: chat_message id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.chat_message ALTER COLUMN id SET DEFAULT nextval('public.chat_message_id_seq'::regclass);


--
-- Name: coupons_coupon id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.coupons_coupon ALTER COLUMN id SET DEFAULT nextval('public.coupons_coupon_id_seq'::regclass);


--
-- Name: django_admin_log id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.django_admin_log ALTER COLUMN id SET DEFAULT nextval('public.django_admin_log_id_seq'::regclass);


--
-- Name: django_content_type id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.django_content_type ALTER COLUMN id SET DEFAULT nextval('public.django_content_type_id_seq'::regclass);


--
-- Name: django_migrations id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.django_migrations ALTER COLUMN id SET DEFAULT nextval('public.django_migrations_id_seq'::regclass);


--
-- Name: marketplace_brand id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.marketplace_brand ALTER COLUMN id SET DEFAULT nextval('public.marketplace_brand_id_seq'::regclass);


--
-- Name: marketplace_category id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.marketplace_category ALTER COLUMN id SET DEFAULT nextval('public.marketplace_category_id_seq'::regclass);


--
-- Name: marketplace_product id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.marketplace_product ALTER COLUMN id SET DEFAULT nextval('public.marketplace_product_id_seq'::regclass);


--
-- Name: marketplace_productimages id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.marketplace_productimages ALTER COLUMN id SET DEFAULT nextval('public.marketplace_productimages_id_seq'::regclass);


--
-- Name: marketplace_weightunit id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.marketplace_weightunit ALTER COLUMN id SET DEFAULT nextval('public.marketplace_weightunit_id_seq'::regclass);


--
-- Name: order_deliverycost id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_deliverycost ALTER COLUMN id SET DEFAULT nextval('public.order_deliverycost_id_seq'::regclass);


--
-- Name: order_order id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_order ALTER COLUMN id SET DEFAULT nextval('public.order_order_id_seq'::regclass);


--
-- Name: order_orderaddress id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_orderaddress ALTER COLUMN id SET DEFAULT nextval('public.order_orderaddress_id_seq'::regclass);


--
-- Name: order_orderitem id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_orderitem ALTER COLUMN id SET DEFAULT nextval('public.order_orderitem_id_seq'::regclass);


--
-- Name: payments_paymenttransaction id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payments_paymenttransaction ALTER COLUMN id SET DEFAULT nextval('public.payments_paymenttransaction_id_seq'::regclass);


--
-- Name: socialaccount_socialaccount id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.socialaccount_socialaccount ALTER COLUMN id SET DEFAULT nextval('public.socialaccount_socialaccount_id_seq'::regclass);


--
-- Name: socialaccount_socialapp id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.socialaccount_socialapp ALTER COLUMN id SET DEFAULT nextval('public.socialaccount_socialapp_id_seq'::regclass);


--
-- Name: socialaccount_socialtoken id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.socialaccount_socialtoken ALTER COLUMN id SET DEFAULT nextval('public.socialaccount_socialtoken_id_seq'::regclass);


--
-- Name: user_address id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_address ALTER COLUMN id SET DEFAULT nextval('public.user_address_id_seq'::regclass);


--
-- Name: user_profile id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_profile ALTER COLUMN id SET DEFAULT nextval('public.user_profile_id_seq'::regclass);


--
-- Name: user_profile_photo id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_profile_photo ALTER COLUMN id SET DEFAULT nextval('public.user_profile_photo_id_seq'::regclass);


--
-- Name: user_swipes id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_swipes ALTER COLUMN id SET DEFAULT nextval('public.user_swipes_id_seq'::regclass);


--
-- Name: user_swipes_others id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_swipes_others ALTER COLUMN id SET DEFAULT nextval('public.user_swipes_others_id_seq'::regclass);


--
-- Name: user_userimage id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_userimage ALTER COLUMN id SET DEFAULT nextval('public.user_userimage_id_seq'::regclass);


--
-- Data for Name: account_emailaddress; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.account_emailaddress (id, email, verified, "primary", user_id) FROM stdin;
\.


--
-- Data for Name: account_emailconfirmation; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.account_emailconfirmation (id, created, sent, key, email_address_id) FROM stdin;
\.


--
-- Data for Name: ads_ads; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.ads_ads (id, image, created_at, updated_at) FROM stdin;
1	ads/Mylopaws_App_Ads.png	2023-12-01 08:57:03.004915+00	2023-12-01 08:57:03.004941+00
\.


--
-- Data for Name: api_ownerswipe; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_ownerswipe (id, created_at, owner_id, pet_id) FROM stdin;
51	2023-01-20 13:12:45.709432+00	138	154
52	2023-01-20 13:12:46.405198+00	138	153
53	2023-01-20 13:12:47.309309+00	138	152
54	2023-01-21 06:57:01.000297+00	142	152
55	2023-01-21 07:46:55.12141+00	142	152
56	2023-01-21 07:46:59.362263+00	142	151
57	2023-01-21 07:47:08.306422+00	142	150
58	2023-01-21 08:00:25.657216+00	142	148
59	2023-01-21 08:00:35.857921+00	142	162
60	2023-01-21 10:47:55.502323+00	142	161
61	2023-01-21 10:48:04.556636+00	142	160
62	2023-01-21 10:48:09.392518+00	142	158
63	2023-01-21 10:48:09.59129+00	142	157
64	2023-01-21 10:48:10.221727+00	142	156
65	2023-01-21 10:48:10.406625+00	142	159
66	2023-01-21 10:48:48.866741+00	142	148
67	2023-01-21 12:16:16.236149+00	142	171
68	2023-01-21 12:21:09.402178+00	142	170
69	2023-01-21 13:23:46.527226+00	142	172
70	2023-01-21 13:44:39.585275+00	142	169
71	2023-01-21 17:38:52.32015+00	138	156
72	2023-01-21 17:39:27.919922+00	138	156
73	2023-01-21 17:39:30.270206+00	138	148
74	2023-01-21 17:39:32.260969+00	138	172
75	2023-01-21 17:39:33.529612+00	138	155
76	2023-01-21 17:39:37.329881+00	138	156
77	2023-01-21 17:39:38.360007+00	138	148
78	2023-01-21 17:39:42.230277+00	138	172
79	2023-01-21 17:39:45.134628+00	138	155
80	2023-01-21 17:39:48.639634+00	138	156
81	2023-01-21 17:39:49.349691+00	138	148
82	2023-01-21 17:40:45.235365+00	138	156
83	2023-01-21 17:40:46.645535+00	138	148
84	2023-01-21 17:40:47.17404+00	138	172
85	2023-01-21 17:40:52.505304+00	138	155
86	2023-01-21 17:40:59.254659+00	138	156
87	2023-01-21 17:40:59.86477+00	138	148
88	2023-01-21 17:41:00.644565+00	138	172
89	2023-01-21 17:41:01.585253+00	138	155
90	2023-01-22 05:31:42.167256+00	142	165
91	2023-01-22 05:39:04.520937+00	142	165
92	2023-01-22 05:39:14.126942+00	142	164
93	2023-01-22 05:42:20.176957+00	142	165
94	2023-01-22 05:42:25.226231+00	142	164
95	2023-01-22 05:44:03.51746+00	142	165
96	2023-01-22 05:44:09.457565+00	142	164
97	2023-01-22 05:59:16.207017+00	142	165
98	2023-01-22 05:59:22.88242+00	142	164
99	2023-01-22 06:02:37.51204+00	142	165
100	2023-01-22 06:02:38.651913+00	142	164
101	2023-01-22 06:04:49.802268+00	142	165
102	2023-01-22 06:04:55.660708+00	142	164
103	2023-01-22 06:06:41.722072+00	142	165
104	2023-01-22 06:58:43.076832+00	142	165
105	2023-01-22 07:01:11.671819+00	142	165
106	2023-01-22 07:05:49.982152+00	142	165
107	2023-01-22 09:41:04.783748+00	142	165
108	2023-01-22 09:41:06.225168+00	142	164
109	2023-01-22 09:41:23.139783+00	142	163
110	2023-01-23 06:58:27.693694+00	142	156
111	2023-01-23 07:15:02.007541+00	142	148
112	2023-01-25 09:14:37.281081+00	142	158
113	2023-01-25 11:24:14.916324+00	149	156
114	2023-01-27 11:35:11.583689+00	149	157
115	2023-01-27 11:35:12.967704+00	149	148
116	2023-01-27 11:35:13.787566+00	149	172
117	2023-01-27 11:35:17.977574+00	149	155
118	2023-02-01 14:18:10.51096+00	149	156
119	2023-02-01 14:18:11.828324+00	149	148
120	2023-02-01 14:18:13.181347+00	149	172
121	2023-02-01 14:18:14.78265+00	149	155
122	2023-02-01 20:53:44.91646+00	151	156
123	2023-02-01 20:54:00.468247+00	151	156
124	2023-02-01 20:54:01.349438+00	151	148
125	2023-02-01 20:54:01.801322+00	151	172
126	2023-02-01 20:54:02.841542+00	151	155
127	2023-02-01 20:54:37.51256+00	151	160
128	2023-02-01 20:54:40.468638+00	151	159
129	2023-02-01 20:54:41.664154+00	151	158
130	2023-02-01 20:54:42.308912+00	151	157
131	2023-02-01 20:55:02.397183+00	151	164
132	2023-02-01 20:55:04.29347+00	151	163
133	2023-02-01 20:55:11.43893+00	151	162
134	2023-02-01 20:55:14.636744+00	151	161
135	2023-02-01 20:55:18.639103+00	151	164
136	2023-02-01 20:55:19.723803+00	151	163
137	2023-02-01 20:55:20.551805+00	151	162
138	2023-02-01 20:55:22.205331+00	151	161
139	2023-02-01 20:55:24.375395+00	151	164
140	2023-02-01 20:55:25.060443+00	151	163
141	2023-02-01 20:55:25.548698+00	151	162
142	2023-02-02 04:08:49.001096+00	149	151
143	2023-02-02 04:08:50.791717+00	149	150
144	2023-02-02 04:08:51.939408+00	149	178
145	2023-02-02 08:06:00.184558+00	154	157
146	2023-02-02 08:06:02.042311+00	154	156
147	2023-02-02 08:08:16.72056+00	154	159
148	2023-02-02 08:08:18.682949+00	154	158
149	2023-02-02 08:08:22.066205+00	154	153
150	2023-02-02 08:08:41.751254+00	154	155
151	2023-02-02 08:08:51.305723+00	154	154
152	2023-02-02 08:08:52.706523+00	154	150
153	2023-02-02 08:08:55.516904+00	154	148
154	2023-02-02 08:09:06.898442+00	154	152
155	2023-02-02 08:09:11.903146+00	154	151
156	2023-02-02 11:55:52.6996+00	155	157
157	2023-02-02 11:55:53.311803+00	155	156
158	2023-02-02 11:56:00.698698+00	155	153
159	2023-02-02 11:56:02.478014+00	155	155
160	2023-02-02 11:56:03.98204+00	155	154
161	2023-02-02 11:56:12.540566+00	155	150
162	2023-02-02 11:56:15.424632+00	155	148
163	2023-02-02 11:56:58.133892+00	155	149
164	2023-02-02 11:57:21.976652+00	155	157
165	2023-02-02 11:57:26.860329+00	155	156
166	2023-02-02 11:57:36.392059+00	155	153
167	2023-02-02 11:57:40.431704+00	155	155
168	2023-02-02 11:57:47.597558+00	155	154
169	2023-02-02 11:57:50.766141+00	155	150
170	2023-02-02 11:58:36.998385+00	155	148
171	2023-02-02 11:58:43.494373+00	155	152
172	2023-02-02 11:58:45.406598+00	155	151
173	2023-02-02 12:31:03.185089+00	156	157
174	2023-02-02 12:31:12.124006+00	156	156
175	2023-02-02 12:31:35.204374+00	156	153
176	2023-02-02 12:31:52.474786+00	156	155
177	2023-02-02 12:31:54.454824+00	156	154
178	2023-02-02 12:31:57.564648+00	156	150
179	2023-02-02 12:32:22.6583+00	156	148
180	2023-02-02 12:32:41.219614+00	156	152
181	2023-02-02 12:32:43.069146+00	156	151
182	2023-02-02 12:33:11.850933+00	156	149
183	2023-02-02 15:19:19.810694+00	157	157
184	2023-02-02 15:19:22.805286+00	157	156
185	2023-02-02 15:21:33.565336+00	157	159
186	2023-02-02 15:21:40.97041+00	157	158
187	2023-02-02 15:26:44.688745+00	157	159
188	2023-02-02 15:26:47.33308+00	157	158
189	2023-02-02 15:27:59.791826+00	157	159
190	2023-02-02 15:28:02.722963+00	157	158
191	2023-02-02 15:28:51.804888+00	157	161
192	2023-02-02 15:28:55.031669+00	157	160
193	2023-02-02 15:28:57.459842+00	157	153
194	2023-02-02 15:29:29.812253+00	157	155
195	2023-02-02 15:29:36.633256+00	157	154
196	2023-02-02 15:29:42.136855+00	157	150
197	2023-02-02 16:07:33.117616+00	157	148
198	2023-02-02 16:07:47.35531+00	157	152
199	2023-02-02 16:07:48.940009+00	157	151
200	2023-02-02 16:16:01.970225+00	157	170
201	2023-02-02 16:16:04.136197+00	157	169
202	2023-02-02 16:16:06.001517+00	157	168
203	2023-02-02 19:24:11.284091+00	158	158
204	2023-02-02 19:24:14.270606+00	158	157
205	2023-02-02 19:24:16.002691+00	158	156
206	2023-02-02 19:24:17.797117+00	158	153
207	2023-02-02 19:24:19.648038+00	158	155
208	2023-02-02 19:24:20.96353+00	158	154
209	2023-02-02 19:24:22.235135+00	158	150
210	2023-02-02 19:24:25.132178+00	158	152
211	2023-02-02 19:24:26.015114+00	158	151
212	2023-02-03 01:29:31.101086+00	156	167
213	2023-02-03 01:29:32.783514+00	156	166
214	2023-02-03 01:29:35.254013+00	156	165
215	2023-02-03 01:29:36.259338+00	156	164
216	2023-02-03 01:29:38.995729+00	156	163
217	2023-02-03 01:29:40.856202+00	156	162
218	2023-02-03 01:29:42.636094+00	156	161
219	2023-02-03 01:29:44.19711+00	156	160
220	2023-02-03 01:29:47.597783+00	156	159
221	2023-02-03 01:29:48.861855+00	156	158
222	2023-02-03 01:30:01.380566+00	156	172
223	2023-02-03 01:30:02.647658+00	156	171
224	2023-02-03 01:30:06.360931+00	156	170
225	2023-02-03 01:30:11.195669+00	156	169
226	2023-02-03 01:30:13.174055+00	156	168
227	2023-02-03 08:53:23.666913+00	159	158
228	2023-02-03 08:53:50.226095+00	159	159
229	2023-02-03 08:54:00.974949+00	159	157
230	2023-02-03 08:54:07.319023+00	159	156
231	2023-02-03 08:54:09.229407+00	159	153
232	2023-02-03 08:54:11.915296+00	159	155
233	2023-02-03 08:54:12.879796+00	159	154
234	2023-02-03 08:54:14.010575+00	159	150
235	2023-02-03 08:54:18.874458+00	159	152
236	2023-02-03 08:54:20.00894+00	159	151
237	2023-02-03 08:54:39.399596+00	159	159
238	2023-02-03 08:54:44.20928+00	159	157
239	2023-02-03 11:42:55.56714+00	157	172
240	2023-02-03 11:42:57.795273+00	157	171
241	2023-02-03 11:43:00.147569+00	157	167
242	2023-02-03 11:43:02.279131+00	157	166
243	2023-02-03 11:43:03.301876+00	157	165
244	2023-02-03 11:43:04.656668+00	157	164
245	2023-02-03 11:43:06.910064+00	157	163
246	2023-02-03 11:43:08.787413+00	157	162
247	2023-02-03 13:26:12.621017+00	156	178
248	2023-02-03 13:26:41.724877+00	156	180
249	2023-02-03 13:26:46.056407+00	156	182
250	2023-02-03 13:26:54.486466+00	156	181
251	2023-02-03 13:26:57.747317+00	156	179
252	2023-02-03 16:24:56.952015+00	160	158
253	2023-02-03 16:25:02.823972+00	160	157
254	2023-02-03 16:25:28.881363+00	160	156
255	2023-02-03 16:25:48.086338+00	160	153
256	2023-02-03 16:25:56.843501+00	160	155
257	2023-02-03 16:26:09.045259+00	160	154
258	2023-02-03 16:26:17.102569+00	160	150
259	2023-02-03 16:26:23.231223+00	160	152
260	2023-02-03 16:26:32.792484+00	160	151
261	2023-02-04 05:21:17.10414+00	156	184
262	2023-02-04 05:21:18.238802+00	156	183
263	2023-02-04 06:34:12.350416+00	157	178
264	2023-02-04 07:42:16.128719+00	162	158
265	2023-02-04 07:42:21.805461+00	162	157
266	2023-02-04 07:42:23.284606+00	162	156
267	2023-02-04 07:42:34.048884+00	162	153
268	2023-02-04 07:42:39.358759+00	162	155
269	2023-02-04 07:42:44.101075+00	162	154
270	2023-02-04 07:42:48.354086+00	162	150
271	2023-02-04 07:42:50.276875+00	162	152
272	2023-02-04 07:42:51.675238+00	162	151
273	2023-02-04 18:49:52.955486+00	156	177
274	2023-02-04 18:50:17.723589+00	156	176
275	2023-02-04 18:50:46.245558+00	156	175
276	2023-02-04 18:51:10.705282+00	156	174
277	2023-02-04 18:51:24.168473+00	156	173
278	2023-02-04 20:26:20.216679+00	160	167
279	2023-02-04 20:26:40.294889+00	160	166
280	2023-02-04 20:27:02.641095+00	160	165
281	2023-02-04 20:27:22.249935+00	160	164
282	2023-02-04 20:27:50.637861+00	160	163
283	2023-02-04 20:28:04.972458+00	160	162
284	2023-02-04 20:28:32.642487+00	160	161
285	2023-02-04 20:45:06.458461+00	164	158
286	2023-02-04 20:45:26.46492+00	164	157
287	2023-02-04 20:45:42.530941+00	164	156
288	2023-02-04 20:46:38.299868+00	164	153
289	2023-02-04 20:48:02.040473+00	164	158
290	2023-02-04 20:48:05.088499+00	164	157
291	2023-02-04 20:48:08.099316+00	164	156
292	2023-02-04 20:48:09.708382+00	164	153
293	2023-02-04 20:48:10.933169+00	164	155
294	2023-02-04 20:48:34.814758+00	164	154
295	2023-02-04 20:49:19.20439+00	164	150
296	2023-02-04 20:49:28.591609+00	164	152
297	2023-02-04 20:49:30.54824+00	164	151
298	2023-02-05 21:34:48.698638+00	158	167
299	2023-02-05 21:34:50.248504+00	158	166
300	2023-02-05 21:34:52.276449+00	158	165
301	2023-02-05 21:34:53.436559+00	158	164
302	2023-02-05 21:34:55.330713+00	158	163
303	2023-02-05 21:34:56.477142+00	158	162
304	2023-02-05 21:34:58.029912+00	158	161
305	2023-02-05 21:34:59.237868+00	158	160
306	2023-02-05 21:35:02.008967+00	158	159
307	2023-02-05 21:36:24.399813+00	158	167
308	2023-02-05 21:36:31.790456+00	158	166
309	2023-02-05 21:36:38.921166+00	158	165
310	2023-02-05 21:36:41.47563+00	158	164
311	2023-02-05 21:36:46.419722+00	158	163
312	2023-02-05 21:36:53.46291+00	158	162
313	2023-02-05 21:36:58.623892+00	158	161
314	2023-02-05 21:36:59.741706+00	158	160
315	2023-02-05 21:37:02.491125+00	158	159
316	2023-02-06 06:48:19.31024+00	159	158
317	2023-02-06 06:48:22.459502+00	159	157
318	2023-02-06 19:28:43.169986+00	156	169
319	2023-02-06 19:28:51.463622+00	156	168
320	2023-02-06 19:28:59.413731+00	156	156
321	2023-02-06 19:29:25.065393+00	156	153
322	2023-02-06 19:29:37.098422+00	156	155
323	2023-02-06 19:29:45.518713+00	156	154
324	2023-02-06 19:29:46.915763+00	156	150
325	2023-02-06 19:30:00.640977+00	156	152
326	2023-02-06 19:30:02.809335+00	156	151
327	2023-02-06 19:30:19.105839+00	156	169
328	2023-02-06 19:30:32.503202+00	156	149
329	2023-02-07 14:34:10.315365+00	166	149
330	2023-02-07 14:34:19.228198+00	166	157
331	2023-02-07 14:34:23.973921+00	166	156
332	2023-02-07 14:34:30.950066+00	166	158
333	2023-02-07 14:34:33.832576+00	166	157
334	2023-02-07 14:34:35.219427+00	166	156
335	2023-02-07 14:34:37.40296+00	166	153
336	2023-02-07 14:34:39.689646+00	166	155
337	2023-02-07 14:34:40.51032+00	166	154
338	2023-02-07 14:34:41.824199+00	166	150
339	2023-02-07 14:34:43.023599+00	166	152
340	2023-02-07 14:34:48.29762+00	166	151
341	2023-02-07 15:43:10.89959+00	165	158
342	2023-02-07 15:43:14.609077+00	165	157
343	2023-02-07 15:43:15.723684+00	165	156
344	2023-02-07 15:43:38.041465+00	165	161
345	2023-02-07 15:49:14.541197+00	165	162
346	2023-02-07 15:49:16.660373+00	165	160
347	2023-02-07 15:49:18.054936+00	165	159
348	2023-02-07 15:49:18.677298+00	165	153
349	2023-02-07 15:49:18.874377+00	165	155
350	2023-02-07 15:51:10.148573+00	165	167
351	2023-02-07 15:51:25.116294+00	165	166
352	2023-02-07 15:51:28.628882+00	165	165
353	2023-02-07 16:41:50.154864+00	167	158
354	2023-02-07 16:41:57.693489+00	167	158
355	2023-02-07 16:41:58.682325+00	167	157
356	2023-02-07 16:41:59.384111+00	167	156
357	2023-02-07 16:42:00.08521+00	167	153
358	2023-02-07 16:42:01.10015+00	167	155
359	2023-02-07 16:42:02.998762+00	167	154
360	2023-02-07 16:42:04.139774+00	167	150
361	2023-02-07 16:42:06.678121+00	167	152
362	2023-02-07 16:42:13.594009+00	167	151
363	2023-02-07 16:42:34.282685+00	167	158
364	2023-02-07 17:24:55.404323+00	156	178
365	2023-02-07 17:25:07.95603+00	156	172
366	2023-02-07 17:25:26.705565+00	156	171
367	2023-02-07 17:25:31.743836+00	156	170
368	2023-02-07 18:08:56.951639+00	168	158
369	2023-02-08 02:36:31.564254+00	169	158
370	2023-02-08 02:36:37.863472+00	169	157
371	2023-02-08 02:36:42.000541+00	169	156
372	2023-02-08 02:37:13.475279+00	169	158
373	2023-02-08 02:37:45.420393+00	169	158
374	2023-02-08 02:37:55.807015+00	169	157
375	2023-02-08 02:38:21.153339+00	169	156
376	2023-02-08 02:38:37.905652+00	169	153
377	2023-02-08 02:38:39.181081+00	169	155
378	2023-02-08 02:38:40.30019+00	169	154
379	2023-02-08 02:38:44.368579+00	169	150
380	2023-02-08 02:38:51.421028+00	169	152
381	2023-02-08 02:38:52.903543+00	169	151
382	2023-02-08 02:49:27.185464+00	169	167
383	2023-02-08 03:13:16.527424+00	169	168
384	2023-02-08 03:13:37.686976+00	169	166
385	2023-02-08 13:19:11.053304+00	168	159
386	2023-02-08 13:19:12.660976+00	168	157
387	2023-02-08 13:19:16.809354+00	168	156
388	2023-02-08 13:19:19.169398+00	168	153
389	2023-02-08 13:19:30.447305+00	168	155
390	2023-02-08 13:19:31.598375+00	168	154
391	2023-02-08 13:19:32.486684+00	168	150
392	2023-02-08 13:19:35.984388+00	168	152
393	2023-02-08 13:19:37.266889+00	168	151
394	2023-02-08 15:28:22.846177+00	169	170
395	2023-02-08 15:29:13.39447+00	169	169
396	2023-02-08 15:29:18.169788+00	169	165
397	2023-02-08 15:29:29.999809+00	169	164
398	2023-02-08 18:58:24.306914+00	158	172
399	2023-02-08 18:58:27.067018+00	158	171
400	2023-02-08 18:58:53.317248+00	158	170
401	2023-02-08 18:59:22.47141+00	158	169
402	2023-02-08 18:59:41.019902+00	158	168
403	2023-02-08 18:59:54.960499+00	158	172
404	2023-02-08 18:59:56.766826+00	158	171
405	2023-02-08 18:59:57.69346+00	158	170
406	2023-02-08 18:59:59.564579+00	158	169
407	2023-02-08 19:00:00.655588+00	158	168
408	2023-02-09 13:11:40.750114+00	162	167
409	2023-02-09 13:11:57.759905+00	162	167
410	2023-02-09 13:12:07.914797+00	162	166
411	2023-02-09 13:12:10.63087+00	162	165
412	2023-02-09 13:12:11.675601+00	162	164
413	2023-02-10 11:18:48.33411+00	169	172
414	2023-02-10 11:18:59.664584+00	169	171
415	2023-02-10 11:19:08.68947+00	169	163
416	2023-02-10 11:19:20.089431+00	169	162
417	2023-02-10 11:19:32.724828+00	169	161
418	2023-02-10 11:19:51.954959+00	169	160
419	2023-02-11 12:53:42.40118+00	164	167
420	2023-02-11 12:53:50.178448+00	164	166
421	2023-02-11 12:53:59.492688+00	164	165
422	2023-02-11 12:59:25.335528+00	164	164
423	2023-02-11 12:59:28.63248+00	164	163
424	2023-02-11 12:59:33.45651+00	164	162
425	2023-02-11 12:59:35.132581+00	164	161
426	2023-02-11 12:59:37.484085+00	164	160
427	2023-02-11 12:59:39.056189+00	164	159
428	2023-02-12 07:19:54.850457+00	156	183
429	2023-02-12 18:00:39.638034+00	158	178
430	2023-02-12 18:00:53.769029+00	158	178
431	2023-02-12 18:01:11.256677+00	158	178
432	2023-02-12 19:17:14.42527+00	156	184
433	2023-02-12 19:17:19.564479+00	156	184
434	2023-02-12 19:17:43.377318+00	156	182
435	2023-02-12 19:17:46.054404+00	156	180
436	2023-02-12 19:17:50.260508+00	156	181
437	2023-02-12 19:17:51.549771+00	156	179
438	2023-02-12 19:17:56.200408+00	156	177
439	2023-02-12 19:18:02.045558+00	156	176
440	2023-02-12 19:18:03.979613+00	156	175
441	2023-02-12 19:18:08.774882+00	156	174
442	2023-02-12 19:18:09.479492+00	156	173
443	2023-02-13 09:31:58.770754+00	156	158
444	2023-02-13 10:19:14.311496+00	164	159
445	2023-02-13 10:19:17.769217+00	164	157
446	2023-02-13 10:19:24.226252+00	164	156
447	2023-02-13 10:27:13.099596+00	164	159
448	2023-02-13 10:27:15.668788+00	164	157
449	2023-02-13 10:27:17.125886+00	164	156
450	2023-02-13 10:44:00.085454+00	164	159
451	2023-02-13 10:44:01.500381+00	164	157
452	2023-02-13 10:44:02.557842+00	164	156
453	2023-02-13 11:45:51.027848+00	170	158
454	2023-02-13 11:46:33.140533+00	170	158
455	2023-02-13 11:46:36.581924+00	170	157
456	2023-02-13 11:46:38.096391+00	170	156
457	2023-02-13 11:47:10.080853+00	170	153
458	2023-02-13 11:47:18.694515+00	170	155
459	2023-02-13 11:47:20.51889+00	170	154
460	2023-02-13 11:47:33.919774+00	170	150
461	2023-02-14 05:38:54.819388+00	142	163
462	2023-02-14 05:38:59.737797+00	142	162
463	2023-02-14 05:39:03.707767+00	142	161
464	2023-02-14 05:39:11.332286+00	142	160
465	2023-02-14 05:39:19.588052+00	142	153
466	2023-02-14 05:39:26.298837+00	142	155
467	2023-02-14 05:45:22.339415+00	171	158
468	2023-02-14 05:45:26.351458+00	171	157
469	2023-02-14 05:45:28.053991+00	171	156
470	2023-02-14 05:45:28.877259+00	171	153
471	2023-02-14 05:45:29.245956+00	171	155
472	2023-02-14 05:45:29.783918+00	171	154
473	2023-02-14 05:45:35.553816+00	171	150
474	2023-02-14 05:45:38.183466+00	171	152
475	2023-02-14 05:45:39.290294+00	171	151
476	2023-02-14 05:46:14.724241+00	171	167
477	2023-02-14 05:46:17.919695+00	171	166
478	2023-02-14 05:46:22.452524+00	171	165
479	2023-02-14 05:46:23.710711+00	171	164
480	2023-02-14 05:46:25.417246+00	171	163
481	2023-02-14 05:46:28.582228+00	171	162
482	2023-02-14 05:46:29.084258+00	171	161
483	2023-02-14 05:46:32.479374+00	171	160
484	2023-02-14 05:46:35.035727+00	171	159
485	2023-02-14 05:47:59.487444+00	171	167
486	2023-02-14 05:48:31.081268+00	171	166
487	2023-02-14 09:59:45.572895+00	172	158
488	2023-02-14 09:59:55.503313+00	172	157
489	2023-02-14 09:59:55.941328+00	172	156
490	2023-02-14 09:59:56.514944+00	172	153
491	2023-02-14 09:59:56.771738+00	172	155
492	2023-02-14 09:59:57.090746+00	172	154
493	2023-02-14 09:59:58.132108+00	172	150
494	2023-02-14 09:59:59.723628+00	172	152
495	2023-02-14 10:00:25.696485+00	172	166
496	2023-02-14 10:00:27.495694+00	172	165
497	2023-02-14 14:56:32.66536+00	174	158
498	2023-02-14 14:56:47.110282+00	174	157
499	2023-02-14 14:57:03.110971+00	174	156
500	2023-02-14 14:57:31.837566+00	174	153
501	2023-02-14 14:57:35.292457+00	174	155
502	2023-02-14 14:57:55.14247+00	174	154
503	2023-02-14 14:58:01.651742+00	174	150
504	2023-02-14 14:58:06.099939+00	174	152
505	2023-02-14 14:58:06.81342+00	174	151
506	2023-02-14 14:58:56.760954+00	174	158
507	2023-02-14 14:59:03.757802+00	174	157
508	2023-02-14 14:59:07.805505+00	174	156
509	2023-02-14 14:59:17.232565+00	174	153
510	2023-02-14 14:59:19.971883+00	174	155
511	2023-02-14 15:00:24.821068+00	174	154
512	2023-02-14 15:00:58.120733+00	174	150
513	2023-02-14 15:02:35.945956+00	174	158
514	2023-02-14 20:09:21.2788+00	172	184
515	2023-02-14 20:09:26.830101+00	172	183
516	2023-02-14 20:09:28.013038+00	172	178
517	2023-02-14 20:09:33.726395+00	172	172
518	2023-02-14 20:09:45.074616+00	172	171
519	2023-02-14 20:09:46.4685+00	172	170
520	2023-02-14 20:09:56.113471+00	172	169
521	2023-02-14 20:09:57.217547+00	172	168
522	2023-02-14 20:10:06.635787+00	172	167
523	2023-02-14 20:10:07.544532+00	172	164
524	2023-02-15 03:45:58.250357+00	158	184
525	2023-02-15 03:46:16.256427+00	158	183
526	2023-02-15 05:46:31.179765+00	175	184
527	2023-02-15 05:46:35.71423+00	175	183
528	2023-02-15 05:46:43.355232+00	175	178
529	2023-02-15 05:46:44.399502+00	175	172
530	2023-02-15 05:46:47.390497+00	175	171
531	2023-02-15 05:46:58.398743+00	175	170
532	2023-02-15 05:47:09.776033+00	175	169
533	2023-02-15 05:47:10.838842+00	175	168
534	2023-02-15 05:47:14.981396+00	175	167
535	2023-02-15 05:47:17.901808+00	175	166
536	2023-02-15 05:47:19.063267+00	175	165
537	2023-02-15 05:47:21.930429+00	175	164
538	2023-02-15 05:47:23.535542+00	175	163
539	2023-02-15 05:48:06.661551+00	175	162
540	2023-02-15 05:48:08.316937+00	175	161
541	2023-02-15 05:48:10.090226+00	175	160
542	2023-02-15 05:48:13.184341+00	175	159
543	2023-02-15 05:48:18.092099+00	175	158
544	2023-02-15 05:48:55.06182+00	175	157
545	2023-02-15 05:48:58.835201+00	175	156
546	2023-02-15 06:13:16.215582+00	176	184
547	2023-02-15 06:13:17.481532+00	176	183
548	2023-02-15 06:13:19.638726+00	176	178
549	2023-02-15 06:13:54.822593+00	176	172
550	2023-02-15 06:14:24.053588+00	176	171
551	2023-02-15 06:14:27.546515+00	176	170
552	2023-02-15 06:14:51.501908+00	176	184
553	2023-02-15 06:15:12.208286+00	176	183
554	2023-02-15 06:15:30.890854+00	176	178
555	2023-02-15 06:15:33.478026+00	176	172
556	2023-02-15 06:15:37.415132+00	176	171
557	2023-02-15 06:16:02.34439+00	176	170
558	2023-02-15 06:16:11.622065+00	176	169
559	2023-02-15 06:16:13.678449+00	176	168
560	2023-02-15 06:16:26.703962+00	176	167
561	2023-02-15 06:16:29.638631+00	176	166
562	2023-02-15 06:16:36.423424+00	176	165
563	2023-02-15 06:16:46.418417+00	176	164
564	2023-02-15 06:16:55.852419+00	176	163
565	2023-02-15 06:16:57.138422+00	176	162
566	2023-02-15 07:31:46.668654+00	173	184
567	2023-02-15 07:31:47.588813+00	173	183
568	2023-02-15 07:31:48.435501+00	173	178
569	2023-02-15 07:31:48.876029+00	173	172
570	2023-02-15 07:31:49.422771+00	173	171
571	2023-02-15 12:48:26.199375+00	156	149
572	2023-02-15 12:48:46.700578+00	156	149
573	2023-02-15 16:07:02.827576+00	174	185
574	2023-02-15 16:07:15.267712+00	174	184
575	2023-02-15 16:07:38.363903+00	174	183
576	2023-02-15 16:07:56.765604+00	174	178
577	2023-02-15 16:08:05.447322+00	174	172
578	2023-02-15 16:08:17.670253+00	174	171
579	2023-02-15 16:08:46.151399+00	174	170
580	2023-02-15 16:09:10.083725+00	174	169
581	2023-02-15 16:09:34.007885+00	174	168
582	2023-02-15 16:09:47.452394+00	174	167
583	2023-02-15 16:10:11.449642+00	174	166
584	2023-02-15 16:10:26.677536+00	174	165
585	2023-02-15 16:10:36.221996+00	174	164
586	2023-02-15 16:10:48.473501+00	174	163
587	2023-02-15 16:10:53.409473+00	174	162
588	2023-02-15 16:11:11.918183+00	174	161
589	2023-02-15 16:11:26.373396+00	174	160
590	2023-02-15 16:11:31.460907+00	174	159
591	2023-02-15 17:07:50.767748+00	173	185
592	2023-02-15 17:07:51.927833+00	173	170
593	2023-02-15 17:07:53.283766+00	173	169
594	2023-02-15 17:07:54.31252+00	173	168
595	2023-02-15 17:07:55.482452+00	173	167
596	2023-02-15 17:07:57.601671+00	173	166
597	2023-02-15 17:07:58.566954+00	173	165
598	2023-02-15 17:07:59.826927+00	173	164
599	2023-02-15 17:08:02.017263+00	173	163
600	2023-02-15 17:08:03.071106+00	173	162
601	2023-02-15 18:37:23.294988+00	156	186
602	2023-02-15 18:37:37.675526+00	156	185
603	2023-02-15 18:37:43.435233+00	156	186
604	2023-02-15 18:37:44.395234+00	156	185
605	2023-02-15 18:53:10.155184+00	156	186
606	2023-02-15 18:53:18.105973+00	156	185
607	2023-02-16 10:02:02.55304+00	174	186
608	2023-02-16 19:09:12.170207+00	179	186
609	2023-02-16 19:09:31.755188+00	179	185
610	2023-02-16 19:10:03.991568+00	179	184
611	2023-02-16 19:10:30.95104+00	179	183
612	2023-02-16 19:11:03.115186+00	179	178
613	2023-02-16 19:11:36.700216+00	179	172
614	2023-02-16 19:11:38.391136+00	179	171
615	2023-02-16 19:12:52.820529+00	179	170
616	2023-02-16 19:13:03.950254+00	179	169
617	2023-02-16 19:14:17.770809+00	179	168
618	2023-02-16 19:14:45.935439+00	179	167
619	2023-02-16 19:16:49.065996+00	179	166
620	2023-02-16 19:17:52.260185+00	179	165
621	2023-02-16 19:18:54.860813+00	179	164
622	2023-02-16 19:20:50.260328+00	179	166
623	2023-02-16 19:20:52.42587+00	179	165
624	2023-02-16 19:20:52.930252+00	179	164
625	2023-02-16 19:20:55.490138+00	179	163
626	2023-02-16 19:21:20.23025+00	179	162
627	2023-02-16 19:21:22.190767+00	179	161
628	2023-02-17 05:20:56.843742+00	158	186
629	2023-02-17 05:21:09.654062+00	158	185
630	2023-02-17 05:29:50.588891+00	173	186
631	2023-02-17 14:08:40.835374+00	164	186
632	2023-02-17 14:08:43.414745+00	164	185
633	2023-02-17 14:08:44.791543+00	164	184
634	2023-02-17 14:08:47.066947+00	164	183
635	2023-02-17 14:08:48.809463+00	164	178
636	2023-02-17 14:08:50.593407+00	164	172
637	2023-02-17 14:08:54.309463+00	164	171
638	2023-02-17 14:08:55.153706+00	164	170
639	2023-02-17 14:08:56.737195+00	164	169
640	2023-02-17 14:08:57.697363+00	164	168
641	2023-02-18 07:54:49.232401+00	179	187
642	2023-02-18 07:57:17.349749+00	179	160
643	2023-02-18 07:57:34.43922+00	179	159
644	2023-02-18 07:57:40.684661+00	179	151
645	2023-02-18 07:57:42.940082+00	179	158
646	2023-02-18 07:58:10.594301+00	179	157
647	2023-02-18 07:58:19.30085+00	179	156
648	2023-02-18 07:59:59.434472+00	179	153
649	2023-02-18 08:01:33.736816+00	179	155
650	2023-02-18 08:02:25.735509+00	179	154
651	2023-02-18 08:03:45.648363+00	179	150
652	2023-02-18 08:04:34.495657+00	179	152
653	2023-02-18 15:27:47.855112+00	156	187
654	2023-02-18 15:27:54.21423+00	156	187
655	2023-02-18 17:35:26.414863+00	181	187
656	2023-02-18 17:35:52.930075+00	181	187
657	2023-02-18 17:36:21.364771+00	181	186
658	2023-02-18 17:36:42.679848+00	181	185
659	2023-02-18 17:36:49.744501+00	181	184
660	2023-02-18 17:37:16.964895+00	181	183
661	2023-02-18 17:37:43.764979+00	181	178
662	2023-02-18 17:40:57.869272+00	181	172
663	2023-02-18 17:41:55.516668+00	181	172
664	2023-02-19 03:58:19.14017+00	182	187
665	2023-02-19 03:58:22.630956+00	182	186
666	2023-02-19 03:58:24.544004+00	182	185
667	2023-02-19 03:58:25.775454+00	182	184
668	2023-02-19 03:58:26.704817+00	182	183
669	2023-02-19 03:58:28.31397+00	182	178
670	2023-02-19 03:58:29.492182+00	182	172
671	2023-02-19 03:58:30.288978+00	182	171
672	2023-02-19 03:58:31.330885+00	182	170
673	2023-02-19 03:58:33.516703+00	182	169
674	2023-02-19 03:58:34.902642+00	182	168
675	2023-02-19 03:58:35.828897+00	182	167
676	2023-02-19 03:58:37.516926+00	182	166
677	2023-02-19 03:58:38.376276+00	182	165
678	2023-02-19 03:58:40.439345+00	182	164
679	2023-02-19 03:58:41.436587+00	182	163
680	2023-02-19 03:58:43.337271+00	182	162
681	2023-02-19 03:58:45.309648+00	182	161
682	2023-02-19 03:58:46.122898+00	182	160
683	2023-02-19 03:58:47.902107+00	182	159
684	2023-02-19 05:02:49.914747+00	183	179
685	2023-02-19 05:02:50.10643+00	183	181
686	2023-02-19 05:02:50.296474+00	183	177
687	2023-02-19 05:02:50.502619+00	183	176
688	2023-02-19 05:03:25.606304+00	183	167
689	2023-02-19 05:03:47.340452+00	183	166
690	2023-02-19 05:03:47.847857+00	183	164
691	2023-02-19 05:03:49.325535+00	183	163
692	2023-02-19 05:03:50.770142+00	183	162
693	2023-02-19 09:06:18.935262+00	173	191
694	2023-02-19 09:06:26.898635+00	173	190
695	2023-02-19 09:06:27.890083+00	173	189
696	2023-02-19 09:06:29.974864+00	173	187
697	2023-02-19 09:06:30.839993+00	173	161
698	2023-02-19 09:06:32.568085+00	173	160
699	2023-02-19 09:06:33.345236+00	173	159
700	2023-02-19 09:06:35.841966+00	173	151
701	2023-02-19 09:06:36.871892+00	173	158
702	2023-02-19 09:06:38.092496+00	173	157
703	2023-02-19 09:06:38.971252+00	173	156
704	2023-02-19 09:06:40.618278+00	173	153
705	2023-02-19 09:06:41.491176+00	173	155
706	2023-02-19 09:06:42.780971+00	173	154
707	2023-02-19 09:06:43.645003+00	173	150
708	2023-02-19 09:37:47.715042+00	181	191
709	2023-02-19 09:38:09.449974+00	181	190
710	2023-02-19 09:38:21.753904+00	181	189
711	2023-02-19 09:38:39.484794+00	181	171
712	2023-02-19 09:56:38.490143+00	181	170
713	2023-02-19 11:50:15.619697+00	179	191
714	2023-02-19 12:29:46.099789+00	156	191
715	2023-02-19 12:29:47.238964+00	156	190
716	2023-02-19 12:29:51.870078+00	156	189
717	2023-02-19 12:31:00.480087+00	156	188
718	2023-02-19 12:51:49.980811+00	187	191
719	2023-02-19 12:51:50.63104+00	187	190
720	2023-02-19 12:51:52.320348+00	187	189
721	2023-02-19 12:51:53.053206+00	187	187
722	2023-02-19 12:51:54.41077+00	187	186
723	2023-02-19 12:51:55.280276+00	187	185
724	2023-02-19 12:51:56.090242+00	187	184
725	2023-02-19 12:51:57.030367+00	187	183
726	2023-02-19 12:51:58.010227+00	187	178
727	2023-02-19 12:52:00.028436+00	187	172
728	2023-02-19 12:52:01.286005+00	187	171
729	2023-02-19 12:52:02.660882+00	187	170
730	2023-02-19 12:52:03.420896+00	187	169
731	2023-02-19 12:52:03.705569+00	187	168
732	2023-02-19 12:52:04.030505+00	187	167
733	2023-02-19 12:52:17.553647+00	187	166
734	2023-02-19 12:52:18.078437+00	187	165
735	2023-02-19 12:52:18.430654+00	187	164
736	2023-02-19 12:52:18.72584+00	187	163
737	2023-02-19 12:52:18.917524+00	187	162
738	2023-02-19 13:13:49.698782+00	156	192
739	2023-02-19 14:11:36.585669+00	179	190
740	2023-02-19 14:11:49.6484+00	179	190
741	2023-02-19 14:12:28.942345+00	179	189
742	2023-02-19 14:48:46.042824+00	188	191
743	2023-02-19 14:48:47.757554+00	188	190
744	2023-02-19 14:48:48.697852+00	188	189
745	2023-02-19 14:48:50.848409+00	188	187
746	2023-02-19 14:48:59.157566+00	188	186
747	2023-02-19 14:49:01.568174+00	188	185
748	2023-02-19 14:49:02.627632+00	188	184
749	2023-02-19 14:49:03.84365+00	188	183
750	2023-02-19 14:49:04.788541+00	188	178
751	2023-02-19 14:49:05.576611+00	188	172
752	2023-02-19 14:49:09.881863+00	188	171
753	2023-02-19 14:49:11.004109+00	188	170
754	2023-02-19 14:49:12.475504+00	188	169
755	2023-02-19 14:49:13.458155+00	188	168
756	2023-02-19 14:49:14.218824+00	188	167
757	2023-02-19 14:49:15.153873+00	188	166
758	2023-02-19 14:49:15.865248+00	188	165
759	2023-02-19 14:49:16.837638+00	188	164
760	2023-02-19 14:49:17.719776+00	188	163
761	2023-02-19 14:49:18.427693+00	188	162
762	2023-02-19 15:42:03.83835+00	174	191
763	2023-02-19 15:42:05.608541+00	174	190
764	2023-02-19 15:42:12.075136+00	174	189
765	2023-02-19 15:42:19.796449+00	174	187
766	2023-02-19 17:31:53.780127+00	181	169
767	2023-02-20 00:54:00.080503+00	164	191
768	2023-02-20 00:54:00.977357+00	164	190
769	2023-02-20 00:54:13.845487+00	164	189
770	2023-02-20 00:54:15.874585+00	164	187
771	2023-02-20 00:54:45.465615+00	164	186
772	2023-02-20 00:54:48.48885+00	164	185
773	2023-02-20 00:54:51.134725+00	164	184
774	2023-02-20 00:54:53.448712+00	164	183
775	2023-02-20 00:54:54.516924+00	164	178
776	2023-02-20 00:54:58.836274+00	164	172
777	2023-02-20 00:55:00.082561+00	164	171
778	2023-02-20 00:55:02.590497+00	164	170
779	2023-02-20 00:55:03.799879+00	164	169
780	2023-02-20 00:55:05.455908+00	164	168
781	2023-02-20 00:56:15.371247+00	164	167
782	2023-02-20 00:56:16.027058+00	164	166
783	2023-02-20 00:56:22.101735+00	164	165
784	2023-02-20 00:56:24.970094+00	164	164
785	2023-02-20 00:56:28.813054+00	164	163
786	2023-02-20 05:35:27.928049+00	164	162
787	2023-02-20 06:32:14.587759+00	174	161
788	2023-02-20 06:32:25.116589+00	174	160
789	2023-02-20 06:32:30.210184+00	174	159
790	2023-02-20 06:33:05.590634+00	174	151
791	2023-02-20 06:33:11.157804+00	174	158
792	2023-02-20 06:33:14.997628+00	174	157
793	2023-02-20 06:33:17.518129+00	174	156
794	2023-02-20 06:33:22.97283+00	174	153
795	2023-02-20 06:33:26.551381+00	174	155
796	2023-02-20 06:33:30.85445+00	174	154
797	2023-02-20 06:33:34.799084+00	174	150
798	2023-02-20 06:33:45.222696+00	174	152
799	2023-02-20 09:44:51.966913+00	190	191
800	2023-02-20 09:44:53.056115+00	190	190
801	2023-02-20 09:44:53.959664+00	190	189
802	2023-02-20 09:44:55.664229+00	190	187
803	2023-02-20 09:45:23.889334+00	190	186
804	2023-02-20 09:45:25.857883+00	190	185
805	2023-02-20 09:45:32.682036+00	190	184
806	2023-02-20 09:45:33.306666+00	190	183
807	2023-02-20 09:45:34.500415+00	190	178
808	2023-02-20 09:45:35.857141+00	190	172
809	2023-02-20 09:45:49.167547+00	190	171
810	2023-02-20 09:45:50.527208+00	190	170
811	2023-02-20 09:45:52.698056+00	190	169
812	2023-02-20 09:45:53.857325+00	190	168
813	2023-02-20 09:45:54.050527+00	190	167
814	2023-02-20 09:45:54.504815+00	190	166
815	2023-02-20 09:45:59.255587+00	190	165
816	2023-02-20 09:46:09.091799+00	190	192
817	2023-02-20 09:46:09.321713+00	190	188
818	2023-02-20 09:46:09.336503+00	190	182
819	2023-02-20 09:48:11.297289+00	188	161
820	2023-02-20 09:48:13.315935+00	188	160
821	2023-02-20 09:48:14.695061+00	188	159
822	2023-02-20 09:48:15.668626+00	188	151
823	2023-02-20 09:48:16.575773+00	188	158
824	2023-02-20 09:48:17.742112+00	188	157
825	2023-02-20 09:48:19.53675+00	188	156
826	2023-02-20 09:48:21.907614+00	188	153
827	2023-02-20 09:48:25.540825+00	188	155
828	2023-02-20 09:48:27.052941+00	188	154
829	2023-02-20 09:48:28.31129+00	188	150
830	2023-02-20 09:48:29.578174+00	188	152
831	2023-02-20 18:46:27.886956+00	172	191
832	2023-02-20 18:46:31.697561+00	172	190
833	2023-02-20 18:46:33.206071+00	172	189
834	2023-02-20 18:46:34.646329+00	172	187
835	2023-02-20 18:47:26.817578+00	172	186
836	2023-02-20 18:47:30.457032+00	172	185
837	2023-02-20 18:47:32.550879+00	172	163
838	2023-02-20 18:47:38.366904+00	172	162
839	2023-02-20 18:47:39.666816+00	172	161
840	2023-02-20 18:47:44.797077+00	172	160
841	2023-02-20 18:47:52.016772+00	172	159
842	2023-02-20 18:47:56.992192+00	172	151
843	2023-02-22 02:11:44.716376+00	191	191
844	2023-02-22 02:11:45.625885+00	191	190
845	2023-02-22 02:11:46.342192+00	191	189
846	2023-02-22 02:11:47.468523+00	191	187
847	2023-02-22 02:11:48.423338+00	191	186
848	2023-02-22 02:11:49.975418+00	191	185
849	2023-02-22 02:11:51.356976+00	191	184
850	2023-02-22 02:11:56.746343+00	191	183
851	2023-02-22 02:11:58.501816+00	191	178
852	2023-02-22 02:12:15.972951+00	191	172
853	2023-02-22 02:12:23.540463+00	191	171
854	2023-02-22 02:12:27.910689+00	191	170
855	2023-02-22 02:12:42.269536+00	191	169
856	2023-02-22 02:14:02.47402+00	191	191
857	2023-02-22 02:14:04.144027+00	191	190
858	2023-02-22 02:14:20.552555+00	191	189
859	2023-02-22 02:14:54.492682+00	191	187
860	2023-02-22 20:12:35.562378+00	156	180
861	2023-02-22 20:12:45.03624+00	156	181
862	2023-02-22 20:12:58.391285+00	156	179
863	2023-02-22 20:13:17.387144+00	156	177
864	2023-02-22 20:13:29.129338+00	156	176
865	2023-02-22 20:13:44.438898+00	156	175
866	2023-02-22 20:13:57.209192+00	156	174
867	2023-02-22 20:14:11.627701+00	156	173
868	2023-02-22 20:14:16.268206+00	156	149
869	2023-02-24 05:50:01.288737+00	191	168
870	2023-02-24 05:50:03.786313+00	191	167
871	2023-02-24 05:50:04.635288+00	191	166
872	2023-02-24 05:51:26.623589+00	191	168
873	2023-02-24 05:51:59.823352+00	191	167
874	2023-02-24 05:52:30.082331+00	191	166
875	2023-02-24 05:52:32.960639+00	191	165
876	2023-02-24 05:52:34.560745+00	191	164
877	2023-02-24 05:52:43.122465+00	191	163
878	2023-02-24 05:53:00.91404+00	191	162
879	2023-02-24 05:53:02.725725+00	191	161
880	2023-02-24 05:53:03.841751+00	191	160
881	2023-02-24 05:53:41.227211+00	191	159
882	2023-02-24 05:54:09.082269+00	191	151
883	2023-02-24 05:54:12.001636+00	191	158
884	2023-02-24 05:54:20.500862+00	191	157
885	2023-02-24 05:54:24.00129+00	191	156
886	2023-02-24 05:54:32.757163+00	191	153
887	2023-02-24 05:54:35.277618+00	191	155
888	2023-02-24 05:54:36.650135+00	191	154
889	2023-02-24 17:10:13.6486+00	193	191
890	2023-02-24 17:10:15.026281+00	193	190
891	2023-02-24 17:10:19.316215+00	193	189
892	2023-02-24 17:10:22.580251+00	193	187
893	2023-02-24 17:10:24.645349+00	193	186
894	2023-02-24 17:10:26.011966+00	193	185
895	2023-02-24 17:10:31.201836+00	193	184
896	2023-02-24 17:10:34.974941+00	193	183
897	2023-02-24 17:10:38.845521+00	193	178
898	2023-02-24 17:10:41.111478+00	193	172
899	2023-02-24 17:10:42.671367+00	193	171
900	2023-02-24 17:10:43.886117+00	193	170
901	2023-02-24 17:10:45.759773+00	193	169
902	2023-02-24 17:10:47.235593+00	193	168
903	2023-02-24 17:10:50.088973+00	193	167
904	2023-02-24 17:10:51.389275+00	193	166
905	2023-02-24 17:10:52.663894+00	193	165
906	2023-02-24 17:10:54.776195+00	193	164
907	2023-02-24 17:10:55.698712+00	193	163
908	2023-02-24 17:10:56.751256+00	193	162
909	2023-02-25 03:39:54.98434+00	191	150
910	2023-02-25 03:39:59.929997+00	191	152
911	2023-02-25 03:40:07.210304+00	191	150
912	2023-02-25 03:40:08.284754+00	191	152
913	2023-02-25 05:51:09.2255+00	193	161
914	2023-02-25 05:51:10.905128+00	193	160
915	2023-02-25 05:51:16.230318+00	193	159
916	2023-02-25 05:51:37.517726+00	193	151
917	2023-02-25 05:51:44.348423+00	193	158
918	2023-02-25 05:51:47.581801+00	193	157
919	2023-02-25 05:51:51.280544+00	193	156
920	2023-02-25 05:52:09.015424+00	193	153
921	2023-02-25 05:52:10.456551+00	193	155
922	2023-02-25 05:52:11.656441+00	193	154
923	2023-02-25 05:52:12.632714+00	193	150
924	2023-02-25 05:52:14.922904+00	193	152
925	2023-02-25 10:38:08.824386+00	156	193
926	2023-02-26 15:51:03.759196+00	194	191
927	2023-02-26 15:51:04.608339+00	194	190
928	2023-02-26 15:51:05.818713+00	194	189
929	2023-02-26 15:55:20.993822+00	194	187
930	2023-02-26 15:55:24.32331+00	194	186
931	2023-02-26 15:55:25.379308+00	194	185
932	2023-02-26 15:55:26.40982+00	194	184
933	2023-02-26 15:55:27.649278+00	194	183
934	2023-02-26 15:55:28.599801+00	194	178
935	2023-02-26 15:55:29.603553+00	194	172
936	2023-02-26 15:55:44.768732+00	194	171
937	2023-02-26 15:55:45.639826+00	194	170
938	2023-02-26 15:55:50.191848+00	194	169
939	2023-02-26 15:55:50.754528+00	194	168
940	2023-02-26 15:55:52.976644+00	194	167
941	2023-02-26 15:56:49.108109+00	194	191
942	2023-02-26 15:56:50.053147+00	194	190
943	2023-02-26 15:56:51.308274+00	194	189
944	2023-02-26 15:56:52.343469+00	194	187
945	2023-02-26 15:57:16.512061+00	194	186
946	2023-02-27 03:59:36.16476+00	191	191
947	2023-02-27 05:33:36.348237+00	193	190
948	2023-02-27 05:33:37.670422+00	193	189
949	2023-02-27 05:33:39.259105+00	193	187
950	2023-02-27 05:33:53.008443+00	193	186
951	2023-02-27 05:34:13.713788+00	193	185
952	2023-02-27 05:34:18.832356+00	193	184
953	2023-02-27 05:34:24.89761+00	193	183
954	2023-02-27 05:34:26.236298+00	193	178
955	2023-02-27 05:34:27.788206+00	193	172
956	2023-02-27 05:34:30.015675+00	193	171
957	2023-02-27 05:34:31.592888+00	193	170
958	2023-02-27 05:34:33.224018+00	193	169
959	2023-02-27 05:34:34.449679+00	193	168
960	2023-02-27 05:34:37.677862+00	193	167
961	2023-02-27 05:34:39.56437+00	193	166
962	2023-02-27 05:34:41.2262+00	193	165
963	2023-02-27 05:34:44.153724+00	193	164
964	2023-02-27 05:34:48.589623+00	193	163
965	2023-02-27 05:34:52.545587+00	193	162
966	2023-02-27 05:34:53.612925+00	193	161
967	2023-02-27 17:21:00.92339+00	172	160
968	2023-02-27 17:22:18.01365+00	172	159
969	2023-02-27 17:22:20.852276+00	172	151
970	2023-02-27 17:22:29.086039+00	172	158
971	2023-02-27 17:23:18.853007+00	172	157
972	2023-02-27 17:24:01.383373+00	172	156
973	2023-02-27 17:24:27.089385+00	172	157
974	2023-02-27 17:24:29.196579+00	172	156
975	2023-02-27 17:24:47.543778+00	172	153
976	2023-02-27 17:24:57.816336+00	172	155
977	2023-02-27 17:25:21.21663+00	172	154
978	2023-02-27 17:25:22.400034+00	172	150
979	2023-02-27 17:25:48.88584+00	172	157
980	2023-02-27 17:25:50.458677+00	172	156
981	2023-02-27 17:26:01.60987+00	172	153
982	2023-02-27 17:26:14.008838+00	172	155
983	2023-02-27 17:26:32.905833+00	172	157
984	2023-02-27 17:26:33.478216+00	172	156
985	2023-02-27 17:26:34.741836+00	172	153
986	2023-02-27 17:26:43.39325+00	172	155
987	2023-02-27 18:47:34.481988+00	195	191
988	2023-02-27 18:47:35.505504+00	195	190
989	2023-02-27 18:47:36.392399+00	195	189
990	2023-02-27 18:47:37.501752+00	195	187
991	2023-02-27 18:48:01.848196+00	195	186
992	2023-02-27 18:48:03.310191+00	195	185
993	2023-02-27 18:48:04.307469+00	195	184
994	2023-02-27 18:48:05.53941+00	195	183
995	2023-02-27 18:48:06.349608+00	195	178
996	2023-02-27 18:48:07.784346+00	195	172
997	2023-02-27 18:48:09.075426+00	195	171
998	2023-02-27 18:48:11.667512+00	195	170
999	2023-02-27 18:48:13.089579+00	195	169
1000	2023-02-27 18:48:13.980692+00	195	168
1001	2023-02-27 18:48:17.762385+00	195	167
1002	2023-02-27 18:48:19.730713+00	195	166
1003	2023-02-27 18:48:21.364126+00	195	165
1004	2023-02-27 18:48:24.349296+00	195	164
1005	2023-02-27 18:48:25.684434+00	195	163
1006	2023-02-27 18:48:26.793227+00	195	162
1007	2023-02-28 13:37:06.844799+00	193	152
1008	2023-02-28 17:33:36.354853+00	194	166
1009	2023-02-28 17:33:37.325103+00	194	165
1010	2023-02-28 17:38:07.370035+00	194	166
1011	2023-02-28 17:38:15.238476+00	194	165
1012	2023-03-01 18:06:01.047523+00	197	191
1013	2023-03-01 18:06:02.811497+00	197	190
1014	2023-03-01 18:06:04.074458+00	197	189
1015	2023-03-01 18:06:06.027244+00	197	187
1016	2023-03-01 18:06:14.107251+00	197	186
1017	2023-03-01 18:06:27.319756+00	197	185
1018	2023-03-01 18:06:28.705997+00	197	184
1019	2023-03-01 18:06:31.875427+00	197	183
1020	2023-03-01 18:06:35.492544+00	197	178
1021	2023-03-01 18:06:36.388151+00	197	172
1022	2023-03-01 18:06:39.835173+00	197	171
1023	2023-03-01 18:06:41.074768+00	197	170
1024	2023-03-01 18:06:44.586509+00	197	169
1025	2023-03-01 18:06:46.258632+00	197	168
1026	2023-03-01 18:06:49.954478+00	197	167
1027	2023-03-01 18:06:51.668466+00	197	166
1028	2023-03-01 18:06:55.663396+00	197	165
1029	2023-03-01 18:07:01.262782+00	197	164
1030	2023-03-01 18:07:22.958139+00	197	191
1031	2023-03-01 18:07:24.681194+00	197	190
1032	2023-03-05 13:02:43.182702+00	199	191
1033	2023-03-05 13:02:44.226903+00	199	190
1034	2023-03-05 13:02:45.479967+00	199	189
1035	2023-03-05 13:02:47.081808+00	199	187
1036	2023-03-05 13:03:12.409123+00	199	186
1037	2023-03-05 13:03:13.775127+00	199	185
1038	2023-03-05 13:03:15.020327+00	199	184
1039	2023-03-05 13:03:16.17651+00	199	183
1040	2023-03-05 13:03:17.174617+00	199	178
1041	2023-03-05 13:03:18.163134+00	199	172
1042	2023-03-05 13:03:19.164236+00	199	171
1043	2023-03-05 13:03:20.176328+00	199	170
1044	2023-03-05 13:03:21.215978+00	199	169
1045	2023-03-05 13:03:21.714677+00	199	168
1046	2023-03-05 13:03:22.137115+00	199	167
1047	2023-03-05 13:03:22.509299+00	199	166
1048	2023-03-05 13:03:22.894446+00	199	165
1049	2023-03-05 13:03:23.28379+00	199	164
1050	2023-03-05 13:03:23.871653+00	199	163
1051	2023-03-05 15:06:21.702841+00	158	191
1052	2023-03-05 15:06:22.595898+00	158	190
1053	2023-03-05 15:06:23.55752+00	158	189
1054	2023-03-05 15:06:25.362102+00	158	187
1055	2023-03-06 18:29:40.557406+00	172	191
1056	2023-03-06 18:29:55.636068+00	172	190
1057	2023-03-06 18:29:57.517739+00	172	189
1058	2023-03-06 18:29:59.504053+00	172	187
1059	2023-03-06 18:30:17.011245+00	172	186
1060	2023-03-06 18:30:18.812628+00	172	185
1061	2023-03-06 18:30:20.642776+00	172	184
1062	2023-03-06 18:30:26.595906+00	172	183
1063	2023-03-06 18:30:27.740529+00	172	178
1064	2023-03-06 18:30:40.287125+00	172	172
1065	2023-03-06 18:31:26.328589+00	172	171
1066	2023-03-06 18:32:37.022116+00	172	170
1067	2023-03-06 18:36:29.200338+00	172	169
1068	2023-03-06 18:37:24.566279+00	172	168
1069	2023-03-06 18:37:28.841248+00	172	167
1070	2023-03-06 18:37:47.567674+00	172	168
1071	2023-03-06 18:37:48.283571+00	172	167
1072	2023-03-06 18:37:52.405343+00	172	168
1073	2023-03-06 18:37:57.800117+00	172	167
1074	2023-03-06 18:37:58.778662+00	172	166
1075	2023-03-06 18:38:01.800439+00	172	165
1076	2023-03-06 18:38:03.408454+00	172	164
1077	2023-03-06 18:38:19.308661+00	172	163
1078	2023-03-06 18:38:21.22385+00	172	162
1079	2023-03-07 17:35:24.507147+00	162	191
1080	2023-03-07 17:35:34.981062+00	162	190
1081	2023-03-07 17:35:37.22602+00	162	189
1082	2023-03-07 17:35:38.424438+00	162	187
1083	2023-03-07 17:35:43.694424+00	162	186
1084	2023-03-07 17:35:44.845222+00	162	185
1085	2023-03-07 17:35:46.335517+00	162	184
1086	2023-03-07 17:35:47.474681+00	162	183
1087	2023-03-07 17:35:49.290797+00	162	178
1088	2023-03-07 17:35:51.263753+00	162	172
1089	2023-03-07 17:35:52.981016+00	162	171
1090	2023-03-07 17:35:54.136676+00	162	170
1091	2023-03-07 17:35:56.612863+00	162	169
1092	2023-03-07 17:35:58.621839+00	162	168
1093	2023-03-07 17:35:59.714947+00	162	163
1094	2023-03-07 17:36:00.804867+00	162	162
1095	2023-03-07 17:36:01.986788+00	162	161
1096	2023-03-07 17:36:03.371346+00	162	160
1097	2023-03-07 17:36:04.725204+00	162	159
1098	2023-03-08 07:44:26.552423+00	201	193
1099	2023-03-08 07:44:30.059233+00	201	192
1100	2023-03-08 07:44:31.22148+00	201	188
1101	2023-03-08 07:44:41.614123+00	201	182
1102	2023-03-08 07:44:42.855277+00	201	180
1103	2023-03-08 07:44:48.013777+00	201	181
1104	2023-03-08 07:44:49.458233+00	201	179
1105	2023-03-08 07:44:56.971336+00	201	177
1106	2023-03-08 07:44:58.936088+00	201	176
1107	2023-03-08 07:44:59.872749+00	201	175
1108	2023-03-08 07:45:00.589144+00	201	174
1109	2023-03-08 07:45:01.000437+00	201	173
1110	2023-03-08 07:45:01.78897+00	201	149
1111	2023-03-08 14:35:14.177917+00	172	151
1112	2023-03-08 14:44:03.518607+00	172	158
1113	2023-03-08 14:44:05.038974+00	172	157
1114	2023-03-08 14:44:09.578098+00	172	156
1115	2023-03-08 14:44:10.433331+00	172	153
1116	2023-03-08 14:45:10.29104+00	172	155
1117	2023-03-08 14:45:10.954496+00	172	154
1118	2023-03-09 04:04:19.922214+00	202	191
1119	2023-03-09 04:04:20.902558+00	202	190
1120	2023-03-09 04:04:22.97237+00	202	189
1121	2023-03-09 04:04:55.187863+00	202	187
1122	2023-03-09 04:05:08.253011+00	202	186
1123	2023-03-09 04:05:18.200218+00	202	185
1124	2023-03-09 04:05:29.741829+00	202	184
1125	2023-03-09 04:06:19.813964+00	202	183
1126	2023-03-09 04:09:38.073509+00	202	178
1127	2023-03-09 04:13:07.277956+00	202	191
1128	2023-03-09 04:13:08.290862+00	202	190
1129	2023-03-09 04:13:09.388605+00	202	189
1130	2023-03-09 04:13:10.593842+00	202	187
1131	2023-03-09 04:13:11.505123+00	202	186
1132	2023-03-09 04:13:12.452528+00	202	185
1133	2023-03-09 04:13:13.427513+00	202	184
1134	2023-03-09 04:13:16.633506+00	202	183
1135	2023-03-09 04:13:17.56583+00	202	178
1136	2023-03-09 04:13:20.749342+00	202	172
1137	2023-03-09 04:13:24.122551+00	202	171
1138	2023-03-09 07:16:17.212479+00	194	164
1139	2023-03-09 07:17:01.1884+00	194	163
1140	2023-03-09 07:17:22.497341+00	194	162
1141	2023-03-09 07:17:45.587317+00	194	161
1142	2023-03-09 07:17:47.828277+00	194	160
1143	2023-03-09 07:18:18.257309+00	194	164
1144	2023-03-09 07:22:56.166621+00	204	191
1145	2023-03-09 07:22:57.229832+00	204	190
1146	2023-03-09 07:22:57.876861+00	204	189
1147	2023-03-09 07:23:00.601436+00	204	187
1148	2023-03-09 07:23:04.769389+00	204	186
1149	2023-03-09 07:23:06.560771+00	204	185
1150	2023-03-09 07:23:15.224591+00	204	184
1151	2023-03-09 07:23:55.033391+00	204	183
1152	2023-03-09 07:23:56.86545+00	204	178
1153	2023-03-09 07:23:57.814425+00	204	172
1154	2023-03-09 07:24:02.099183+00	204	171
1155	2023-03-09 07:24:02.978158+00	204	170
1156	2023-03-09 07:24:13.251882+00	204	169
1157	2023-03-09 07:24:18.995427+00	204	168
1158	2023-03-09 07:24:23.659949+00	204	167
1159	2023-03-09 07:24:43.09296+00	204	166
1160	2023-03-09 07:24:49.768895+00	204	165
1161	2023-03-09 07:24:51.18558+00	204	164
1162	2023-03-09 07:25:01.56487+00	204	163
1163	2023-03-09 07:25:08.46933+00	204	162
1164	2023-03-09 10:35:53.688267+00	205	191
1165	2023-03-09 10:35:56.504714+00	205	190
1166	2023-03-09 10:35:59.379948+00	205	189
1167	2023-03-09 10:36:00.308432+00	205	187
1168	2023-03-09 10:36:05.135974+00	205	186
1169	2023-03-09 10:36:07.247651+00	205	185
1170	2023-03-09 10:36:10.214717+00	205	184
1171	2023-03-09 10:36:10.430654+00	205	183
1172	2023-03-09 10:36:10.613442+00	205	178
1173	2023-03-09 10:36:12.721657+00	205	172
1174	2023-03-09 10:36:13.703602+00	205	171
1175	2023-03-09 10:36:16.995224+00	205	170
1176	2023-03-12 05:32:16.562043+00	174	152
1177	2023-03-12 05:32:18.584565+00	174	150
1178	2023-03-12 19:42:08.362066+00	197	163
1179	2023-03-12 19:42:11.543533+00	197	162
1180	2023-03-12 19:42:14.459519+00	197	161
1181	2023-03-12 19:42:16.277037+00	197	160
1182	2023-03-12 19:42:17.132346+00	197	159
1183	2023-03-12 19:42:19.735077+00	197	151
1184	2023-03-12 19:42:20.714952+00	197	158
1185	2023-03-12 19:42:24.304215+00	197	157
1186	2023-03-12 19:42:26.588146+00	197	156
1187	2023-03-12 19:43:04.361203+00	197	153
1188	2023-03-12 19:43:07.632243+00	197	155
1189	2023-03-12 19:43:09.011391+00	197	154
1190	2023-03-12 19:43:16.806276+00	197	150
1191	2023-03-12 19:43:17.71594+00	197	152
1192	2023-03-19 08:23:25.828445+00	162	191
1193	2023-03-19 08:23:26.97929+00	162	190
1194	2023-03-19 08:23:28.084631+00	162	189
1195	2023-03-19 08:23:29.377786+00	162	187
1196	2023-03-19 08:23:33.099881+00	162	186
1197	2023-03-19 08:23:34.857459+00	162	185
1198	2023-03-19 08:23:36.58986+00	162	184
1199	2023-03-19 08:23:38.846288+00	162	183
1200	2023-03-19 08:23:39.80628+00	162	178
1201	2023-03-19 08:23:43.277092+00	162	172
1202	2023-03-19 08:23:45.079163+00	162	171
1203	2023-03-19 08:23:47.070145+00	162	170
1204	2023-03-19 08:23:49.848544+00	162	169
1205	2023-03-19 08:23:50.808999+00	162	168
1206	2023-03-19 08:23:53.095924+00	162	167
1207	2023-03-19 08:23:54.822049+00	162	166
1208	2023-03-19 08:23:55.808185+00	162	165
1209	2023-03-19 08:23:57.419982+00	162	164
1210	2023-03-20 16:14:21.903099+00	194	191
1211	2023-03-20 16:14:22.913237+00	194	190
1212	2023-03-20 16:14:23.92217+00	194	189
1213	2023-03-20 16:14:25.293191+00	194	187
1214	2023-03-20 16:14:45.027046+00	194	186
1215	2023-03-20 16:14:46.573224+00	194	185
1216	2023-03-20 16:14:47.802406+00	194	184
1217	2023-03-20 16:14:50.618054+00	194	183
1218	2023-03-20 16:14:52.267364+00	194	178
1219	2023-03-20 16:15:57.553051+00	194	172
1220	2023-03-20 16:16:05.122723+00	194	171
1221	2023-03-20 16:16:27.397469+00	194	170
1222	2023-03-20 16:17:45.19337+00	194	193
1223	2023-03-21 06:29:57.866145+00	207	191
1224	2023-03-21 06:29:59.448368+00	207	190
1225	2023-03-21 06:30:00.72904+00	207	189
1226	2023-03-21 06:30:01.706248+00	207	187
1227	2023-03-21 06:30:01.968741+00	207	186
1228	2023-03-21 06:30:23.74115+00	207	185
1229	2023-03-21 06:30:28.071768+00	207	184
1230	2023-03-21 06:30:44.624286+00	207	183
1231	2023-03-21 06:31:11.410915+00	207	178
1232	2023-03-21 06:31:19.653216+00	207	172
1233	2023-03-21 06:31:56.274678+00	207	171
1234	2023-03-21 06:31:59.863408+00	207	170
1235	2023-03-21 06:32:04.34683+00	207	168
1236	2023-03-21 06:32:15.602172+00	207	167
1237	2023-03-21 06:32:16.361191+00	207	169
1238	2023-03-21 06:32:17.096822+00	207	166
1239	2023-03-21 06:32:19.879456+00	207	165
1240	2023-03-21 06:32:20.157562+00	207	164
1241	2023-03-21 06:32:28.381501+00	207	163
1242	2023-03-21 06:32:29.97668+00	207	162
1243	2023-03-22 14:02:05.570801+00	194	161
1244	2023-03-22 14:07:46.813285+00	194	161
1245	2023-03-22 14:07:49.276416+00	194	160
1246	2023-03-23 09:30:12.768677+00	208	191
1247	2023-03-23 09:30:13.403471+00	208	190
1248	2023-03-23 09:30:14.279177+00	208	189
1249	2023-03-23 09:30:14.697888+00	208	187
1250	2023-03-23 09:30:15.42762+00	208	186
1251	2023-03-23 09:30:16.007727+00	208	185
1252	2023-03-23 09:30:16.934506+00	208	184
1253	2023-03-23 09:30:18.38705+00	208	183
1254	2023-03-23 09:30:18.895926+00	208	178
1255	2023-03-23 09:30:19.566631+00	208	172
1256	2023-03-23 09:30:20.789787+00	208	171
1257	2023-03-23 09:30:21.805845+00	208	170
1258	2023-03-23 09:30:22.731058+00	208	169
1259	2023-03-25 04:10:36.567621+00	209	191
1260	2023-03-25 04:10:37.787874+00	209	190
1261	2023-03-25 04:10:39.466342+00	209	189
1262	2023-03-25 04:10:41.662298+00	209	187
1263	2023-03-25 04:11:17.664472+00	209	186
1264	2023-03-25 04:11:35.764192+00	209	185
1265	2023-03-25 04:11:45.722392+00	209	184
1266	2023-03-25 04:12:39.810953+00	209	183
1267	2023-03-25 04:13:03.246911+00	209	178
1268	2023-03-25 04:13:04.240629+00	209	172
1269	2023-03-25 04:13:22.982528+00	209	171
1270	2023-03-25 04:13:39.793538+00	209	170
1271	2023-03-25 04:13:49.456093+00	209	169
1272	2023-03-25 04:14:01.831129+00	209	168
1273	2023-03-25 04:14:49.101373+00	209	167
1274	2023-03-25 04:14:59.781+00	209	166
1275	2023-03-25 09:03:52.985087+00	211	191
1276	2023-03-25 09:03:53.765501+00	211	190
1277	2023-03-25 09:03:55.082928+00	211	189
1278	2023-03-25 09:03:55.296848+00	211	187
1279	2023-03-25 09:03:55.74385+00	211	186
1280	2023-03-25 09:03:58.59334+00	211	185
1281	2023-03-25 09:03:59.333024+00	211	184
1282	2023-03-25 09:04:03.591708+00	211	183
1283	2023-03-25 09:04:06.373775+00	211	178
1284	2023-03-25 09:59:03.6662+00	212	191
1285	2023-03-25 10:12:51.08202+00	213	191
1286	2023-03-25 10:12:51.858223+00	213	190
1287	2023-03-25 10:12:52.94389+00	213	189
1288	2023-03-25 10:12:53.548202+00	213	187
1289	2023-03-25 10:12:54.235444+00	213	186
1290	2023-03-25 10:12:54.650561+00	213	185
1291	2023-03-25 10:12:56.235443+00	213	184
1292	2023-03-25 10:12:57.445532+00	213	183
1293	2023-03-25 10:12:58.553298+00	213	178
1294	2023-03-25 10:13:03.057642+00	213	172
1295	2023-03-25 10:13:04.206052+00	213	171
1296	2023-03-25 10:13:05.229733+00	213	170
1297	2023-03-25 10:13:08.131656+00	213	169
1298	2023-03-25 10:13:09.042099+00	213	168
1299	2023-03-25 10:13:10.387837+00	213	167
1300	2023-03-25 10:13:12.252247+00	213	166
1301	2023-03-25 10:13:13.537989+00	213	165
1302	2023-03-25 10:13:17.338627+00	213	164
1303	2023-03-25 10:13:18.328936+00	213	163
1304	2023-03-25 10:13:19.585024+00	213	162
1305	2023-03-25 16:29:05.692506+00	215	194
1306	2023-03-25 16:29:06.863869+00	215	191
1307	2023-03-25 16:29:07.65745+00	215	190
1308	2023-03-25 16:29:08.282966+00	215	189
1309	2023-03-25 16:29:08.904901+00	215	187
1310	2023-03-25 16:29:09.471035+00	215	186
1311	2023-03-25 16:29:10.124875+00	215	185
1312	2023-03-25 16:29:11.376422+00	215	184
1313	2023-03-25 16:29:12.05495+00	215	183
1314	2023-03-25 16:29:50.469284+00	215	194
1315	2023-03-25 16:29:52.630195+00	215	191
1316	2023-03-25 16:29:53.669902+00	215	190
1317	2023-03-30 10:40:22.426146+00	218	195
1318	2023-03-30 10:40:24.579744+00	218	194
1319	2023-03-30 10:40:25.640673+00	218	191
1320	2023-03-30 10:40:26.548857+00	218	190
1321	2023-03-31 19:40:50.171982+00	220	195
1322	2023-04-02 08:35:29.975054+00	221	197
1323	2023-04-02 08:35:31.784134+00	221	196
1324	2023-04-02 08:35:35.374302+00	221	195
1325	2023-04-02 08:36:50.268989+00	221	194
1326	2023-04-02 08:36:51.429734+00	221	191
1327	2023-04-02 08:36:52.285695+00	221	190
1328	2023-04-02 08:36:54.289339+00	221	189
1329	2023-04-02 08:36:55.965504+00	221	187
1330	2023-04-02 08:36:57.059975+00	221	186
1331	2023-04-02 08:36:58.105711+00	221	185
1332	2023-04-02 08:36:59.729994+00	221	184
1333	2023-04-02 08:37:01.089636+00	221	183
1334	2023-04-02 08:37:01.909045+00	221	178
1335	2023-04-02 08:37:03.8141+00	221	172
1336	2023-04-02 08:37:04.774741+00	221	171
1337	2023-04-02 08:37:27.003861+00	221	170
1338	2023-04-02 08:37:33.069991+00	221	169
1339	2023-04-02 08:37:34.464198+00	221	168
1340	2023-04-02 08:37:35.482877+00	221	167
1341	2023-04-02 08:37:47.304516+00	221	166
1342	2023-04-05 03:55:05.138908+00	222	197
1343	2023-04-05 16:14:29.652376+00	221	196
1344	2023-04-05 16:14:53.900587+00	221	195
1345	2023-04-05 16:16:10.633316+00	221	196
1346	2023-04-05 16:16:12.680307+00	221	195
1347	2023-04-05 16:16:51.955378+00	221	196
1348	2023-04-05 16:16:53.445386+00	221	195
1349	2023-04-06 08:30:03.816187+00	223	197
1350	2023-04-06 08:30:04.91722+00	223	196
1351	2023-04-06 08:30:06.718697+00	223	195
1352	2023-04-06 08:30:07.728222+00	223	194
1353	2023-04-06 08:30:08.914856+00	223	191
1354	2023-04-06 08:30:09.72458+00	223	190
1355	2023-04-06 08:30:11.207415+00	223	189
1356	2023-04-06 08:30:12.235155+00	223	187
1357	2023-04-06 16:33:48.882522+00	226	198
1358	2023-04-06 16:33:49.76556+00	226	197
1359	2023-04-06 16:33:51.407455+00	226	196
1360	2023-04-06 16:33:53.053598+00	226	195
1361	2023-04-06 16:33:56.049868+00	226	194
1362	2023-04-06 16:33:57.92161+00	226	191
1363	2023-04-06 16:33:58.73706+00	226	190
1364	2023-04-06 16:34:06.585823+00	226	189
1365	2023-04-06 16:34:07.49459+00	226	187
1366	2023-04-06 16:34:08.697254+00	226	186
1367	2023-04-06 16:34:09.355715+00	226	185
1368	2023-04-06 16:34:10.001624+00	226	184
1369	2023-04-06 16:34:10.689371+00	226	183
1370	2023-04-06 16:34:12.567365+00	226	178
1371	2023-04-06 16:34:13.442315+00	226	172
1372	2023-04-06 16:34:14.432553+00	226	171
1373	2023-04-06 16:34:15.690929+00	226	170
1374	2023-04-06 16:34:16.481659+00	226	169
1375	2023-04-06 16:34:16.921965+00	226	168
1376	2023-04-06 16:34:19.512214+00	226	167
1377	2023-04-07 01:36:25.341962+00	228	198
1378	2023-04-07 01:36:27.441753+00	228	197
1379	2023-04-07 01:36:28.961236+00	228	196
1380	2023-04-07 01:36:30.266796+00	228	195
1381	2023-04-07 01:36:31.608318+00	228	194
1382	2023-04-07 01:36:33.141037+00	228	191
1383	2023-04-07 01:36:33.907686+00	228	190
1384	2023-04-07 01:37:20.273093+00	228	189
1385	2023-04-07 01:37:20.9632+00	228	187
1386	2023-04-07 01:37:22.041655+00	228	186
1387	2023-04-07 01:37:26.647555+00	228	185
1388	2023-04-07 01:37:27.811172+00	228	184
1389	2023-04-07 01:37:29.021392+00	228	183
1390	2023-04-07 01:37:30.3478+00	228	178
1391	2023-04-07 01:37:32.811545+00	228	172
1392	2023-04-07 01:37:33.886365+00	228	171
1393	2023-04-07 01:37:35.241378+00	228	170
1394	2023-04-07 01:37:36.481255+00	228	169
1395	2023-04-07 01:37:37.661344+00	228	168
1396	2023-04-07 01:37:38.76183+00	228	167
1397	2023-04-07 16:22:04.332605+00	230	198
1398	2023-04-07 16:22:09.459724+00	230	197
1399	2023-04-07 16:22:10.529649+00	230	196
1400	2023-04-07 16:22:17.217887+00	230	195
1401	2023-04-07 16:22:20.258746+00	230	194
1402	2023-04-07 16:22:23.509959+00	230	191
1403	2023-04-07 16:22:24.385565+00	230	190
1404	2023-04-08 05:44:01.934827+00	232	198
1405	2023-04-08 15:30:41.83226+00	230	189
1406	2023-04-08 15:30:52.887786+00	230	186
1407	2023-04-08 15:30:55.751907+00	230	185
1408	2023-04-08 15:31:01.537879+00	230	184
1409	2023-04-08 15:31:06.268176+00	230	187
1410	2023-04-08 15:31:07.667507+00	230	183
1411	2023-04-08 15:31:14.542479+00	230	178
1412	2023-04-08 15:31:18.13747+00	230	172
1413	2023-04-08 15:31:24.097405+00	230	171
1414	2023-04-08 15:31:45.377435+00	230	170
1415	2023-04-08 15:31:47.393045+00	230	168
1416	2023-04-08 15:31:50.492744+00	230	169
1417	2023-04-08 15:31:51.902185+00	230	167
1418	2023-04-08 15:31:58.392615+00	230	166
1419	2023-04-08 15:32:05.537149+00	230	165
1420	2023-04-08 15:32:10.192482+00	230	161
1421	2023-04-08 15:32:10.591824+00	230	164
1422	2023-04-08 15:32:10.751671+00	230	160
1423	2023-04-08 15:32:12.172324+00	230	162
1424	2023-04-08 15:55:57.671165+00	234	198
1425	2023-04-08 15:55:59.746886+00	234	197
1426	2023-04-08 15:56:01.100232+00	234	196
1427	2023-04-08 15:56:02.290591+00	234	195
1428	2023-04-08 15:56:04.004502+00	234	194
1429	2023-04-08 15:57:10.347889+00	234	198
1430	2023-04-08 15:57:11.261154+00	234	197
1431	2023-04-08 15:57:11.847668+00	234	196
1432	2023-04-08 15:57:12.587743+00	234	195
1433	2023-04-08 15:57:13.187705+00	234	194
1434	2023-04-08 15:57:14.335072+00	234	191
1435	2023-04-08 15:57:15.015924+00	234	190
1436	2023-04-08 15:57:15.726796+00	234	189
1437	2023-04-08 15:57:18.605485+00	234	187
1438	2023-04-08 15:57:20.907933+00	234	186
1439	2023-04-08 15:57:21.838705+00	234	185
1440	2023-04-08 15:57:22.737277+00	234	184
1441	2023-04-08 15:57:23.521641+00	234	183
1442	2023-04-08 15:57:25.188569+00	234	178
1443	2023-04-08 15:57:30.183044+00	234	172
1444	2023-04-10 05:37:13.250163+00	236	198
1445	2023-04-10 05:37:15.010689+00	236	197
1446	2023-04-10 05:37:16.316195+00	236	196
1447	2023-04-10 05:37:17.810386+00	236	195
1448	2023-04-10 05:37:20.689661+00	236	194
1449	2023-04-10 05:37:22.130027+00	236	191
1450	2023-04-10 05:37:23.116525+00	236	190
1451	2023-04-10 05:37:24.213629+00	236	189
1452	2023-04-10 05:37:25.670395+00	236	187
1453	2023-04-10 05:37:33.490257+00	236	186
1454	2023-04-10 05:37:35.030415+00	236	185
1455	2023-04-10 05:37:36.450548+00	236	184
1456	2023-04-10 05:37:37.367056+00	236	183
1457	2023-04-10 05:37:38.372535+00	236	178
1458	2023-04-10 05:37:39.164633+00	236	172
1459	2023-04-10 05:37:40.354163+00	236	171
1460	2023-04-10 05:37:41.127049+00	236	170
1461	2023-04-10 05:37:42.536901+00	236	169
1462	2023-04-10 05:37:43.205739+00	236	168
1463	2023-04-10 05:38:33.513923+00	236	167
1464	2023-04-10 07:17:27.240723+00	237	198
1465	2023-04-10 07:17:28.8831+00	237	197
1466	2023-04-10 07:17:29.854356+00	237	196
1467	2023-04-10 07:17:30.996488+00	237	195
1468	2023-04-10 07:17:32.435148+00	237	194
1469	2023-04-10 07:17:33.598303+00	237	191
1470	2023-04-10 07:17:34.509437+00	237	190
1471	2023-04-10 07:17:35.702105+00	237	189
1472	2023-04-10 07:17:36.672407+00	237	187
1473	2023-04-10 07:17:39.771798+00	237	186
1474	2023-04-10 07:17:40.853827+00	237	185
1475	2023-04-10 07:17:42.017484+00	237	184
1476	2023-04-15 06:29:57.423496+00	238	198
1477	2023-04-15 06:31:02.167324+00	238	198
1478	2023-04-15 06:31:04.683244+00	238	197
1479	2023-04-15 06:31:06.11197+00	238	196
1480	2023-04-15 06:31:07.113567+00	238	195
1481	2023-04-15 06:31:08.622377+00	238	194
1482	2023-04-15 06:31:10.067514+00	238	191
1483	2023-04-15 06:31:10.99591+00	238	190
1484	2023-04-15 06:31:11.949514+00	238	189
1485	2023-04-15 06:31:13.088888+00	238	187
1486	2023-04-15 06:31:18.085907+00	238	186
1487	2023-04-15 06:31:19.204886+00	238	185
1488	2023-04-15 06:31:20.087382+00	238	184
1489	2023-04-15 06:31:21.8646+00	238	183
1490	2023-04-15 06:31:22.299965+00	238	178
1491	2023-04-15 06:31:24.870313+00	238	172
1492	2023-04-15 06:31:30.85974+00	238	171
1493	2023-04-15 06:31:31.787779+00	238	170
1494	2023-04-16 11:52:21.792223+00	164	198
1495	2023-04-16 11:52:42.688202+00	164	195
1496	2023-04-16 11:56:36.691478+00	164	194
1497	2023-04-16 11:56:54.216474+00	164	197
1498	2023-04-16 11:56:55.781788+00	164	196
1499	2023-04-16 11:56:58.100577+00	164	166
1500	2023-04-16 11:57:00.205422+00	164	165
1501	2023-04-16 11:57:01.904628+00	164	164
1502	2023-04-16 11:57:04.312008+00	164	163
1503	2023-04-16 11:57:07.726636+00	164	162
1504	2023-04-16 11:57:10.236801+00	164	161
1505	2023-04-16 11:57:13.31423+00	164	160
1506	2023-04-16 11:57:16.402007+00	164	159
1507	2023-04-16 11:57:19.021044+00	164	158
1508	2023-04-16 11:57:23.586469+00	164	157
1509	2023-04-16 11:57:25.773435+00	164	156
1510	2023-04-16 11:57:28.382289+00	164	155
1511	2023-04-16 11:57:30.373151+00	164	154
1512	2023-04-16 11:58:31.718515+00	164	153
1513	2023-04-16 11:58:35.920693+00	164	152
1514	2023-04-17 12:17:05.63086+00	164	198
1515	2023-04-17 12:17:11.996548+00	164	195
1516	2023-04-17 12:17:25.851584+00	164	194
1517	2023-04-17 12:17:26.053308+00	164	191
1518	2023-04-17 12:17:26.069424+00	164	190
1519	2023-04-17 12:17:26.085582+00	164	189
1520	2023-04-17 12:18:21.051557+00	164	197
1521	2023-04-17 12:18:22.870826+00	164	196
1522	2023-04-17 12:18:25.713408+00	164	187
1523	2023-04-17 12:18:48.66744+00	164	186
1524	2023-04-17 12:18:50.28375+00	164	185
1525	2023-04-17 12:18:54.392774+00	164	184
1526	2023-04-17 12:19:26.774765+00	164	183
1527	2023-04-17 12:19:32.609126+00	164	178
1528	2023-04-17 12:19:33.391296+00	164	172
1529	2023-04-17 12:19:42.855383+00	164	171
1530	2023-04-17 12:19:53.996671+00	164	170
1531	2023-04-17 12:20:01.88339+00	164	169
1532	2023-04-17 12:20:04.816223+00	164	168
1533	2023-04-17 12:20:38.831565+00	164	167
1534	2023-04-17 19:09:48.218235+00	239	198
1535	2023-04-17 19:09:51.025562+00	239	197
1536	2023-04-17 19:09:52.20112+00	239	196
1537	2023-04-17 19:09:54.80784+00	239	195
1538	2023-04-17 19:09:57.722365+00	239	194
1539	2023-04-17 19:09:59.21588+00	239	191
1540	2023-04-17 19:10:00.013682+00	239	190
1541	2023-04-17 19:10:01.287848+00	239	189
1542	2023-04-17 19:10:02.345796+00	239	187
1543	2023-04-17 19:10:04.065174+00	239	186
1544	2023-04-17 19:10:05.517848+00	239	185
1545	2023-04-17 19:10:06.603044+00	239	184
1546	2023-04-17 19:10:07.484029+00	239	183
1547	2023-04-18 09:40:33.742351+00	240	198
1548	2023-04-18 09:40:42.3008+00	240	195
1549	2023-04-18 09:41:00.841139+00	240	194
1550	2023-04-18 09:41:07.723477+00	240	191
1551	2023-04-18 09:41:12.004989+00	240	190
1552	2023-04-18 09:41:13.639964+00	240	189
1553	2023-04-18 09:41:15.062213+00	240	197
1554	2023-04-18 09:41:15.937921+00	240	196
1555	2023-04-18 09:41:17.049564+00	240	187
1556	2023-04-18 09:41:33.840471+00	240	186
1557	2023-04-18 09:41:39.488366+00	240	185
1558	2023-04-18 09:41:40.657654+00	240	184
1559	2023-04-18 09:41:41.931688+00	240	183
1560	2023-04-18 09:41:42.872452+00	240	178
1561	2023-04-18 09:42:06.681166+00	240	198
1562	2023-04-18 09:42:07.745674+00	240	195
1563	2023-04-18 09:42:08.466107+00	240	194
1564	2023-04-18 09:42:09.057096+00	240	191
1565	2023-04-18 09:42:09.680963+00	240	190
1566	2023-04-18 09:42:10.250433+00	240	189
1567	2023-04-19 11:55:13.726237+00	164	166
1568	2023-04-19 11:55:44.426748+00	164	165
1569	2023-04-19 11:55:55.522038+00	164	164
1570	2023-04-19 11:56:03.272387+00	164	163
1571	2023-04-19 11:56:04.708056+00	164	162
1572	2023-04-19 11:56:13.178923+00	164	161
1573	2023-04-19 11:56:14.85229+00	164	160
1574	2023-04-19 11:56:23.34057+00	164	159
1575	2023-04-19 11:56:26.094207+00	164	158
1576	2023-04-19 11:56:29.712404+00	164	157
1577	2023-04-19 11:56:31.764663+00	164	156
1578	2023-04-19 11:56:32.406041+00	164	155
1579	2023-04-19 11:56:33.492707+00	164	154
1580	2023-04-19 11:56:57.732845+00	164	153
1581	2023-04-19 11:56:59.861213+00	164	152
1582	2023-04-19 11:57:10.488734+00	164	151
1583	2023-04-19 11:57:12.518441+00	164	150
1584	2023-04-22 09:32:08.807048+00	240	172
1585	2023-04-22 09:32:10.149098+00	240	171
1586	2023-04-22 09:32:11.510872+00	240	170
1587	2023-04-22 09:32:13.186274+00	240	169
1588	2023-04-27 21:38:14.598382+00	198	198
1589	2023-04-27 21:38:22.257762+00	198	195
1590	2023-04-27 21:38:26.586592+00	198	194
1591	2023-04-27 21:38:44.185137+00	198	191
1592	2023-04-27 21:38:45.006086+00	198	190
1593	2023-04-27 21:38:46.216494+00	198	189
1594	2023-04-27 21:38:48.102734+00	198	197
1595	2023-04-27 21:38:48.951822+00	198	196
1596	2023-04-27 21:38:50.16044+00	198	187
1597	2023-04-27 21:38:53.422319+00	198	186
1598	2023-04-27 21:39:48.094919+00	198	185
1599	2023-04-27 21:39:49.305456+00	198	184
1600	2023-04-27 21:39:50.323373+00	198	183
1601	2023-04-27 21:39:51.722331+00	198	178
1602	2023-04-27 21:39:53.739707+00	198	172
1603	2023-04-27 21:39:54.569065+00	198	171
1604	2023-04-27 21:39:55.655931+00	198	170
1605	2023-04-27 21:39:57.603261+00	198	169
1606	2023-04-27 21:40:00.229015+00	198	168
1607	2023-04-27 21:40:03.296617+00	198	167
1608	2023-04-28 07:07:12.707853+00	243	198
1609	2023-04-28 07:07:14.353096+00	243	195
1610	2023-04-28 07:07:35.509042+00	243	194
1611	2023-04-28 07:07:37.368434+00	243	191
1612	2023-04-28 07:07:38.18054+00	243	190
1613	2023-04-28 07:07:38.850841+00	243	189
1614	2023-04-28 07:07:40.915466+00	243	197
1615	2023-04-28 07:07:42.437503+00	243	196
1616	2023-04-28 07:07:43.388642+00	243	187
1617	2023-04-28 07:07:46.832109+00	243	186
1618	2023-04-28 07:08:13.164133+00	243	185
1619	2023-04-28 07:08:14.264694+00	243	184
1620	2023-04-28 07:08:16.003195+00	243	183
1621	2023-04-28 07:08:18.267984+00	243	178
1622	2023-04-28 07:08:19.186166+00	243	172
1623	2023-04-28 07:08:21.819437+00	243	171
1624	2023-04-28 07:08:28.820522+00	243	170
1625	2023-04-28 07:08:29.707298+00	243	169
1626	2023-04-28 07:08:36.364469+00	243	168
1627	2023-04-28 07:08:45.397847+00	243	167
1628	2023-04-29 06:23:11.411391+00	164	166
1629	2023-04-29 06:23:13.969721+00	164	165
1630	2023-04-29 06:23:14.91064+00	164	164
1631	2023-04-29 06:23:16.047392+00	164	163
1632	2023-04-29 06:23:17.269012+00	164	162
1633	2023-04-29 06:23:18.287148+00	164	161
1634	2023-04-29 06:23:19.634533+00	164	160
1635	2023-04-29 06:23:20.696149+00	164	159
1636	2023-04-29 06:23:21.864615+00	164	158
1637	2023-04-29 06:23:22.902034+00	164	157
1638	2023-04-29 06:23:23.897421+00	164	156
1639	2023-04-29 06:23:24.994013+00	164	155
1640	2023-04-29 06:23:25.996365+00	164	154
1641	2023-04-29 06:23:41.234205+00	164	153
1642	2023-04-29 06:23:42.675289+00	164	152
1643	2023-04-29 06:23:43.779368+00	164	151
1644	2023-04-29 06:23:44.675895+00	164	150
1645	2023-05-06 13:31:42.461265+00	246	200
1646	2023-05-06 13:31:45.75498+00	246	198
1647	2023-05-06 13:31:57.345609+00	246	195
1648	2023-05-06 13:32:01.725266+00	246	194
1649	2023-05-06 13:32:03.900335+00	246	191
1650	2023-05-06 13:32:04.680084+00	246	190
1651	2023-05-06 13:32:05.767496+00	246	189
1652	2023-05-06 13:32:06.895088+00	246	197
1653	2023-05-06 13:32:07.44013+00	246	196
1654	2023-05-06 13:32:09.521142+00	246	187
1655	2023-05-06 13:32:12.675857+00	246	186
1656	2023-05-06 13:32:13.845092+00	246	185
1657	2023-05-06 13:32:15.564931+00	246	184
1658	2023-05-06 13:32:17.88479+00	246	183
1659	2023-05-06 13:32:20.04058+00	246	178
1660	2023-05-07 03:27:52.842429+00	246	172
1661	2023-05-07 03:27:54.177181+00	246	171
1662	2023-05-07 03:27:55.910193+00	246	170
1663	2023-05-07 03:27:59.874927+00	246	169
1664	2023-05-07 03:28:01.162303+00	246	168
1665	2023-05-07 03:28:02.959194+00	246	167
1666	2023-05-07 03:28:04.5712+00	246	166
1667	2023-05-07 03:28:06.12008+00	246	165
1668	2023-05-07 03:28:07.484226+00	246	164
1669	2023-05-07 03:28:10.793199+00	246	163
1670	2023-05-07 03:28:13.957599+00	246	162
1671	2023-05-07 03:28:16.814327+00	246	161
1672	2023-05-07 03:28:17.957024+00	246	160
1673	2023-05-07 03:28:21.842848+00	246	159
1674	2023-05-07 03:28:23.00725+00	246	158
1675	2023-05-07 03:32:55.88007+00	246	172
1676	2023-05-07 03:33:05.115089+00	246	171
1677	2023-05-07 03:33:08.579606+00	246	170
1678	2023-05-07 03:33:11.99978+00	246	169
1679	2023-05-07 03:33:16.844493+00	246	168
1680	2023-05-07 03:33:20.821553+00	246	167
1681	2023-05-07 03:33:33.074552+00	246	166
1682	2023-05-07 03:33:38.299368+00	246	165
1683	2023-05-07 03:33:41.235188+00	246	164
1684	2023-05-07 03:33:47.434081+00	246	163
1685	2023-05-07 03:33:50.25463+00	246	162
1686	2023-05-07 03:33:58.314687+00	246	161
1687	2023-05-07 03:34:03.599864+00	246	160
1688	2023-05-07 03:34:06.107783+00	246	159
1689	2023-05-07 03:34:11.154743+00	246	158
1690	2023-05-07 03:34:15.094542+00	246	157
1691	2023-05-07 03:34:18.588477+00	246	156
1692	2023-05-07 03:34:20.214543+00	246	155
1693	2023-05-07 03:34:21.449513+00	246	154
1694	2023-05-07 03:35:03.099796+00	246	153
1695	2023-05-08 04:31:23.199833+00	246	200
1696	2023-05-08 04:32:13.484788+00	246	198
1697	2023-05-08 04:32:47.078253+00	246	195
1698	2023-05-08 04:32:55.919839+00	246	194
1699	2023-05-08 04:32:57.684354+00	246	191
1700	2023-05-08 04:32:59.257477+00	246	190
1701	2023-05-08 04:33:03.609976+00	246	189
1702	2023-05-08 04:33:04.899183+00	246	197
1703	2023-05-08 04:33:05.711396+00	246	196
1704	2023-05-08 04:33:07.114795+00	246	187
1705	2023-05-08 04:33:29.789165+00	246	186
1706	2023-05-08 04:33:37.129702+00	246	185
1707	2023-05-08 04:33:38.249125+00	246	184
1708	2023-05-08 04:33:40.545028+00	246	183
1709	2023-05-08 04:33:41.874379+00	246	178
1710	2023-05-08 04:33:43.959538+00	246	172
1711	2023-05-08 04:33:45.499601+00	246	171
1712	2023-05-08 04:33:48.509823+00	246	170
1713	2023-05-08 04:33:50.070942+00	246	169
1714	2023-05-08 04:33:52.118379+00	246	168
1715	2023-05-09 07:49:17.717966+00	246	167
1716	2023-05-09 07:49:21.38121+00	246	166
1717	2023-05-09 07:49:27.237891+00	246	165
1718	2023-05-09 07:49:31.349155+00	246	164
1719	2023-05-09 07:49:34.532835+00	246	163
1720	2023-05-09 07:49:38.288104+00	246	162
1721	2023-05-09 07:49:39.187736+00	246	161
1722	2023-05-09 07:49:47.22304+00	246	160
1723	2023-05-09 07:49:48.002273+00	246	159
1724	2023-05-09 07:49:51.187459+00	246	158
1725	2023-05-09 07:49:52.75271+00	246	157
1726	2023-05-09 07:49:55.038386+00	246	156
1727	2023-05-09 07:49:56.783417+00	246	155
1728	2023-05-09 07:50:00.317558+00	246	154
1729	2023-05-09 07:50:01.692913+00	246	153
1730	2023-05-09 07:50:11.08763+00	246	152
1731	2023-05-09 07:50:11.938567+00	246	151
1732	2023-05-09 07:50:13.257187+00	246	150
1733	2023-05-11 05:06:54.263738+00	247	200
1734	2023-05-13 02:13:53.552971+00	246	199
1735	2023-05-15 06:47:19.948222+00	249	201
1736	2023-05-15 06:47:22.435195+00	249	200
1737	2023-05-15 06:47:25.342978+00	249	198
1738	2023-05-15 06:47:39.648421+00	249	195
1739	2023-05-15 06:47:43.57721+00	249	194
1740	2023-05-15 06:47:45.94442+00	249	191
1741	2023-05-15 06:47:46.733814+00	249	190
1742	2023-05-15 06:47:48.733096+00	249	189
1743	2023-05-15 06:47:49.870073+00	249	197
1744	2023-05-15 06:47:50.656385+00	249	196
1745	2023-05-15 06:47:51.484538+00	249	187
1746	2023-05-15 06:47:52.605262+00	249	186
1747	2023-05-15 06:47:53.623884+00	249	185
1748	2023-05-15 06:47:54.648593+00	249	184
1749	2023-05-15 06:47:55.532667+00	249	183
1750	2023-05-15 06:47:56.360357+00	249	178
1751	2023-05-15 06:47:57.41673+00	249	172
1752	2023-05-15 06:47:58.280199+00	249	171
1753	2023-05-15 06:47:59.274255+00	249	170
1754	2023-05-15 06:48:00.115157+00	249	169
1755	2023-05-17 06:04:42.478219+00	246	201
1756	2023-05-17 06:04:44.703265+00	246	168
1757	2023-05-17 06:04:46.698644+00	246	167
1758	2023-05-17 06:05:16.988264+00	246	166
1759	2023-05-17 06:05:22.612998+00	246	165
1760	2023-05-17 06:05:25.781477+00	246	164
1761	2023-05-17 06:05:29.002612+00	246	163
1762	2023-05-17 06:05:31.387398+00	246	162
1763	2023-05-17 06:05:32.90249+00	246	161
1764	2023-05-17 06:05:34.188024+00	246	160
1765	2023-05-17 06:05:35.387769+00	246	159
1766	2023-05-17 06:05:37.417633+00	246	158
1767	2023-05-17 06:05:40.377383+00	246	157
1768	2023-05-17 06:05:42.94794+00	246	156
1769	2023-05-17 06:05:44.473053+00	246	155
1770	2023-05-17 06:05:46.22329+00	246	154
1771	2023-05-17 06:06:05.462769+00	246	153
1772	2023-05-17 06:06:07.422926+00	246	152
1773	2023-05-17 06:06:09.928174+00	246	151
1774	2023-05-17 06:06:10.843779+00	246	150
1775	2023-05-18 06:07:08.204736+00	164	201
1776	2023-05-18 06:07:11.74065+00	164	200
1777	2023-05-21 11:55:00.34009+00	246	202
1778	2023-05-21 11:55:04.065501+00	246	202
1779	2023-05-21 11:55:05.110125+00	246	202
1780	2023-05-21 11:55:14.965722+00	246	199
1781	2023-05-21 11:55:29.622586+00	246	193
1782	2023-05-21 11:55:30.649593+00	246	192
1783	2023-05-21 11:55:37.840882+00	246	188
1784	2023-05-21 11:55:49.941057+00	246	182
1785	2023-05-21 11:56:00.605975+00	246	174
1786	2023-05-21 11:56:06.985095+00	246	199
1787	2023-05-21 11:56:09.640002+00	246	193
1788	2023-05-21 11:56:10.395173+00	246	192
1789	2023-05-21 11:56:11.510148+00	246	188
1790	2023-05-21 11:56:13.090181+00	246	182
1791	2023-05-21 11:56:15.210663+00	246	181
1792	2023-05-21 11:56:25.025335+00	246	199
1793	2023-05-21 11:56:26.375386+00	246	193
1794	2023-05-21 11:56:28.56617+00	246	192
1795	2023-05-21 11:56:29.485321+00	246	188
1796	2023-05-21 11:56:30.515361+00	246	182
1797	2023-05-22 06:17:37.476574+00	246	202
1798	2023-05-22 06:17:54.086351+00	246	201
1799	2023-05-22 06:18:00.021683+00	246	200
1800	2023-05-22 06:18:11.591319+00	246	198
1801	2023-05-22 06:18:15.797136+00	246	195
1802	2023-05-22 06:18:18.676937+00	246	194
1803	2023-05-22 06:18:19.847278+00	246	191
1804	2023-05-22 06:18:20.736446+00	246	190
1805	2023-05-22 06:18:21.465779+00	246	189
1806	2023-05-22 06:18:22.400627+00	246	197
1807	2023-05-22 06:18:23.116836+00	246	196
1808	2023-05-22 06:18:24.202701+00	246	187
1809	2023-05-22 06:18:26.066269+00	246	186
1810	2023-05-22 06:18:27.111249+00	246	185
1811	2023-05-22 06:18:28.146785+00	246	184
1812	2023-05-22 06:18:30.006099+00	246	183
1813	2023-05-22 06:18:30.485971+00	246	178
1814	2023-05-22 06:18:32.447217+00	246	172
1815	2023-05-22 06:18:33.68147+00	246	171
1816	2023-05-22 06:18:34.482072+00	246	170
1817	2023-05-23 03:00:05.733145+00	251	202
1818	2023-05-23 03:00:09.28549+00	251	201
1819	2023-05-23 03:00:11.818205+00	251	200
1820	2023-05-23 03:00:56.419485+00	251	198
1821	2023-05-23 03:01:07.799244+00	251	195
1822	2023-05-23 03:01:13.291721+00	251	194
1823	2023-05-23 03:01:14.47787+00	251	191
1824	2023-05-23 03:01:15.430687+00	251	190
1825	2023-05-23 03:01:16.434084+00	251	189
1826	2023-05-23 03:01:17.421099+00	251	197
1827	2023-05-23 03:01:19.473793+00	251	196
1828	2023-05-23 03:01:20.447019+00	251	187
1829	2023-05-23 03:01:21.314068+00	251	186
1830	2023-05-23 03:01:22.123432+00	251	185
1831	2023-05-23 03:01:22.95394+00	251	184
1832	2023-05-23 03:01:24.827004+00	251	183
1833	2023-05-23 03:01:34.856709+00	251	178
1834	2023-05-23 03:01:37.841526+00	251	172
1835	2023-05-23 03:01:38.896669+00	251	171
1836	2023-05-23 12:54:37.388007+00	198	202
1837	2023-05-23 12:58:00.15177+00	198	201
1838	2023-05-23 12:58:01.524942+00	198	200
1839	2023-05-23 12:58:05.87475+00	198	169
1840	2023-05-23 12:58:09.56915+00	198	168
1841	2023-05-23 12:58:10.718917+00	198	167
1842	2023-05-23 12:58:12.709677+00	198	166
1843	2023-05-23 12:58:13.826343+00	198	165
1844	2023-05-23 12:58:15.006484+00	198	164
1845	2023-05-23 12:58:17.396288+00	198	163
1846	2023-05-23 12:58:19.246283+00	198	162
1847	2023-05-23 12:58:20.173099+00	198	161
1848	2023-05-23 12:58:23.541657+00	198	160
1849	2023-05-23 12:58:25.380423+00	198	159
1850	2023-05-23 12:58:30.008584+00	198	158
1851	2023-05-23 12:58:32.5401+00	198	157
1852	2023-05-23 12:58:36.6379+00	198	156
1853	2023-05-23 12:58:39.108473+00	198	155
1854	2023-05-23 12:58:39.963708+00	198	154
1855	2023-05-23 12:58:43.049629+00	198	153
1856	2023-05-23 19:10:45.345689+00	164	202
1857	2023-05-23 19:10:50.293036+00	164	152
1858	2023-05-23 19:10:51.924822+00	164	151
1859	2023-05-23 19:10:54.937847+00	164	150
1860	2023-05-25 20:41:24.362572+00	198	152
1861	2023-05-25 20:41:29.067927+00	198	151
1862	2023-05-25 20:41:30.131036+00	198	150
1863	2023-05-25 20:41:57.280789+00	198	152
1864	2023-05-25 20:41:58.372476+00	198	151
1865	2023-05-25 20:42:13.699691+00	198	150
1866	2023-05-27 11:54:15.640719+00	252	202
1867	2023-05-27 11:54:17.447221+00	252	201
1868	2023-05-27 11:55:42.864191+00	252	202
1869	2023-05-27 11:55:44.381651+00	252	201
1870	2023-05-27 11:55:44.857751+00	252	200
1871	2023-05-27 11:55:45.987167+00	252	198
1872	2023-05-27 11:55:47.271949+00	252	195
1873	2023-05-27 11:55:49.139146+00	252	194
1874	2023-05-27 11:55:50.457506+00	252	191
1875	2023-05-27 11:55:51.209836+00	252	190
1876	2023-05-27 11:55:52.259438+00	252	189
1877	2023-05-27 11:55:53.619659+00	252	197
1878	2023-05-27 11:55:54.3811+00	252	196
1879	2023-05-27 11:55:56.617447+00	252	187
1880	2023-05-27 11:56:00.763713+00	252	186
1881	2023-05-27 11:56:01.9909+00	252	185
1882	2023-05-27 11:56:03.142923+00	252	184
1883	2023-05-27 11:56:04.271347+00	252	183
1884	2023-05-27 11:56:05.22208+00	252	178
1885	2023-05-27 11:56:07.259018+00	252	172
1886	2023-06-01 08:02:42.279558+00	255	203
1887	2023-06-01 08:02:46.228045+00	255	202
1888	2023-06-01 08:06:54.022596+00	255	201
1889	2023-06-01 08:07:10.907958+00	255	200
1890	2023-06-01 08:07:12.108147+00	255	198
1891	2023-06-01 08:07:14.631743+00	255	195
1892	2023-06-01 08:07:16.190524+00	255	194
1893	2023-06-01 08:07:17.084986+00	255	191
1894	2023-06-01 08:07:17.705822+00	255	190
1895	2023-06-01 08:07:18.274464+00	255	189
1896	2023-06-01 08:07:19.487238+00	255	197
1897	2023-06-01 08:07:20.06993+00	255	196
1898	2023-06-01 08:07:20.707721+00	255	187
1899	2023-06-01 08:07:21.978169+00	255	186
1900	2023-06-01 08:07:22.802759+00	255	185
1901	2023-06-01 08:07:23.522491+00	255	184
1902	2023-06-01 08:07:24.200387+00	255	183
1903	2023-06-01 08:07:24.92167+00	255	178
1904	2023-06-01 08:07:25.792476+00	255	172
1905	2023-06-01 08:07:26.536996+00	255	171
1906	2023-06-02 17:50:04.372301+00	256	203
1907	2023-06-02 17:50:05.489562+00	256	202
1908	2023-06-02 17:50:30.565346+00	256	203
1909	2023-06-02 17:50:33.539574+00	256	202
1910	2023-06-02 17:50:37.333545+00	256	203
1911	2023-06-02 17:50:38.738499+00	256	202
1912	2023-06-02 17:50:40.881654+00	256	201
1913	2023-06-02 17:50:43.738218+00	256	200
1914	2023-06-02 17:50:45.14286+00	256	198
1915	2023-06-02 17:50:49.225285+00	256	195
1916	2023-06-02 17:50:51.071711+00	256	194
1917	2023-06-02 17:50:52.296285+00	256	191
1918	2023-06-02 17:50:53.195611+00	256	190
1919	2023-06-02 17:50:54.105141+00	256	189
1920	2023-06-02 17:51:03.996428+00	256	197
1921	2023-06-02 17:51:04.753985+00	256	196
1922	2023-06-02 17:51:05.641662+00	256	187
1923	2023-06-02 17:51:07.215297+00	256	186
1924	2023-06-02 17:51:08.361255+00	256	185
1925	2023-06-02 17:51:09.865386+00	256	184
1926	2023-06-02 18:42:25.796616+00	256	183
1927	2023-06-02 18:42:27.065645+00	256	178
1928	2023-06-02 18:42:28.265748+00	256	172
1929	2023-06-02 18:42:29.957319+00	256	171
1930	2023-06-02 18:42:30.793767+00	256	170
1931	2023-06-02 18:42:32.156182+00	256	169
1932	2023-06-02 18:42:40.408531+00	256	168
1933	2023-06-02 18:42:48.360805+00	256	167
1934	2023-06-02 18:42:54.371556+00	256	166
1935	2023-06-02 18:43:09.504727+00	256	165
1936	2023-06-02 18:43:16.486215+00	256	164
1937	2023-06-02 18:43:19.393518+00	256	163
1938	2023-06-02 18:43:35.269652+00	256	162
1939	2023-06-02 18:43:38.12454+00	256	161
1940	2023-06-02 18:43:38.923998+00	256	160
1941	2023-06-02 18:43:42.572523+00	256	159
1942	2023-06-02 18:43:45.790377+00	256	158
1943	2023-06-02 18:43:49.828578+00	256	157
1944	2023-06-02 18:43:53.775351+00	256	156
1945	2023-06-02 18:43:58.073775+00	256	155
1946	2023-06-06 07:07:51.032752+00	258	204
1947	2023-06-06 07:07:51.932263+00	258	203
1948	2023-06-06 12:52:59.853347+00	246	204
1949	2023-06-06 12:53:07.896692+00	246	203
1950	2023-06-06 12:53:49.775352+00	246	202
1951	2023-06-06 12:53:53.196685+00	246	201
1952	2023-06-06 12:53:55.801433+00	246	200
1953	2023-06-06 12:54:04.09644+00	246	198
1954	2023-06-06 12:54:15.150372+00	246	195
1955	2023-06-06 12:54:18.308251+00	246	194
1956	2023-06-06 12:54:19.550694+00	246	191
1957	2023-06-06 12:54:20.31449+00	246	190
1958	2023-06-06 12:54:21.461226+00	246	189
1959	2023-06-06 12:54:22.676208+00	246	197
1960	2023-06-06 12:54:23.506442+00	246	196
1961	2023-06-06 12:54:24.505462+00	246	187
1962	2023-06-06 12:54:26.027137+00	246	186
1963	2023-06-06 12:54:27.945109+00	246	185
1964	2023-06-06 12:54:31.900187+00	246	184
1965	2023-06-06 12:54:33.625834+00	246	183
1966	2023-06-06 12:54:35.386106+00	246	178
1967	2023-06-06 12:54:37.766797+00	246	172
1968	2023-06-07 09:28:47.213726+00	246	171
1969	2023-06-07 09:28:48.276802+00	246	170
1970	2023-06-07 09:28:54.899312+00	246	169
1971	2023-06-07 09:28:55.678345+00	246	168
1972	2023-06-07 09:29:05.416757+00	246	167
1973	2023-06-07 09:29:11.437514+00	246	166
1974	2023-06-07 09:29:15.220779+00	246	165
1975	2023-06-07 09:29:17.320323+00	246	164
1976	2023-06-07 09:29:21.780933+00	246	163
1977	2023-06-07 09:29:22.668788+00	246	162
1978	2023-06-07 09:29:26.506726+00	246	161
1979	2023-06-07 09:29:27.440937+00	246	160
1980	2023-06-07 09:29:37.761179+00	246	159
1981	2023-06-07 09:29:38.425702+00	246	158
1982	2023-06-07 09:29:46.968727+00	246	157
1983	2023-06-07 09:29:49.474627+00	246	156
1984	2023-06-07 09:29:50.520859+00	246	155
1985	2023-06-07 09:29:51.312525+00	246	154
1986	2023-06-07 09:29:59.649592+00	246	153
1987	2023-06-07 09:30:01.797562+00	246	152
1988	2023-06-10 17:19:49.499494+00	260	204
1989	2023-06-10 17:20:17.960461+00	260	203
1990	2023-06-10 17:20:23.493277+00	260	202
1991	2023-06-10 17:20:24.697099+00	260	201
1992	2023-06-10 17:20:27.433027+00	260	200
1993	2023-06-10 17:20:29.552345+00	260	198
1994	2023-06-10 17:20:47.392797+00	260	195
1995	2023-06-10 17:20:51.918151+00	260	194
1996	2023-06-10 17:20:53.338564+00	260	191
1997	2023-06-10 17:20:54.048994+00	260	190
1998	2023-06-10 17:20:54.925091+00	260	189
1999	2023-06-10 17:20:56.277959+00	260	197
2000	2023-06-10 17:20:56.940678+00	260	196
2001	2023-06-10 17:20:57.96624+00	260	187
2002	2023-06-10 17:20:59.69453+00	260	186
2003	2023-06-10 17:21:01.243423+00	260	185
2004	2023-06-10 17:21:02.158446+00	260	184
2005	2023-06-10 17:21:03.171088+00	260	183
2006	2023-06-10 17:21:03.945787+00	260	178
2007	2023-06-10 17:21:04.713913+00	260	172
2008	2023-06-11 09:00:00.799379+00	246	151
2009	2023-06-11 09:00:05.534938+00	246	150
2010	2023-06-11 09:00:35.360142+00	246	175
2011	2023-06-11 09:00:36.343661+00	246	174
2012	2023-06-14 01:46:47.144263+00	263	204
2013	2023-06-14 01:47:24.262092+00	263	203
2014	2023-06-14 01:47:47.058229+00	263	202
2015	2023-06-14 01:47:49.711742+00	263	201
2016	2023-06-14 01:47:52.84486+00	263	200
2017	2023-06-14 01:48:35.010162+00	263	204
2018	2023-06-14 01:48:35.477282+00	263	203
2019	2023-06-14 01:48:36.79461+00	263	202
2020	2023-06-14 01:48:37.575953+00	263	201
2021	2023-06-14 01:48:38.780084+00	263	200
2022	2023-06-14 01:48:39.737988+00	263	198
2023	2023-06-14 01:48:40.899821+00	263	195
2024	2023-06-14 01:48:43.49623+00	263	194
2025	2023-06-14 01:48:44.542909+00	263	191
2026	2023-06-14 01:48:45.225596+00	263	190
2027	2023-06-14 01:48:45.807338+00	263	189
2028	2023-06-14 01:48:46.4909+00	263	197
2029	2023-06-14 01:48:47.382005+00	263	196
2030	2023-06-14 01:48:48.20448+00	263	187
2031	2023-06-14 01:49:01.069717+00	263	186
2032	2023-06-14 04:49:48.19443+00	259	205
2033	2023-06-16 02:59:47.804758+00	265	205
2034	2023-06-16 02:59:52.443683+00	265	204
2035	2023-06-16 02:59:57.438438+00	265	203
2036	2023-06-16 02:59:58.975468+00	265	202
2037	2023-06-16 03:00:00.191836+00	265	201
2038	2023-06-16 03:00:02.234647+00	265	200
2039	2023-06-16 03:00:03.585676+00	265	198
2040	2023-06-16 03:00:04.758483+00	265	195
2041	2023-06-16 03:00:06.263543+00	265	194
2042	2023-06-16 03:00:07.945069+00	265	191
2043	2023-06-16 03:00:08.659612+00	265	190
2044	2023-06-16 03:00:09.636979+00	265	189
2045	2023-06-16 03:00:11.748402+00	265	197
2046	2023-06-16 03:00:12.990139+00	265	196
2047	2023-06-16 03:00:13.996981+00	265	187
2048	2023-06-16 03:00:18.203963+00	265	186
2049	2023-06-16 03:00:21.89767+00	265	185
2050	2023-06-16 03:00:23.066015+00	265	184
2051	2023-06-16 03:00:23.960996+00	265	183
2052	2023-06-16 03:00:25.69171+00	265	178
2053	2023-06-16 09:15:05.382499+00	266	205
2054	2023-06-16 09:15:19.601659+00	266	204
2055	2023-06-16 09:16:01.225973+00	266	203
2056	2023-06-16 09:16:02.195762+00	266	202
2057	2023-06-16 09:16:12.513222+00	266	201
2058	2023-06-16 09:16:23.283837+00	266	200
2059	2023-06-16 09:16:27.154893+00	266	198
2060	2023-06-16 09:16:29.149558+00	266	195
2061	2023-06-16 09:16:30.469293+00	266	194
2062	2023-06-16 09:16:31.385481+00	266	191
2063	2023-06-16 09:16:32.283761+00	266	190
2064	2023-06-16 09:16:33.666706+00	266	189
2065	2023-06-16 09:16:34.566101+00	266	197
2066	2023-06-16 09:16:35.511948+00	266	196
2067	2023-06-16 09:16:36.380473+00	266	187
2068	2023-06-17 12:38:57.662433+00	267	205
2069	2023-06-17 12:38:58.741866+00	267	204
2070	2023-06-17 12:38:59.752653+00	267	203
2071	2023-06-17 12:39:06.883605+00	267	205
2072	2023-06-17 12:39:07.522188+00	267	204
2073	2023-06-17 12:39:10.170146+00	267	203
2074	2023-06-17 12:39:11.201997+00	267	202
2075	2023-06-17 12:39:12.483889+00	267	201
2076	2023-06-17 12:39:12.938749+00	267	200
2077	2023-06-17 12:39:13.34434+00	267	198
2078	2023-06-17 12:39:13.981516+00	267	195
2079	2023-06-17 12:39:14.809298+00	267	194
2080	2023-06-17 12:39:17.099786+00	267	191
2081	2023-06-17 12:39:18.229023+00	267	190
2082	2023-06-17 12:39:19.130048+00	267	189
2083	2023-06-17 12:39:20.138829+00	267	197
2084	2023-06-17 12:39:20.711769+00	267	196
2085	2023-06-17 12:39:22.199883+00	267	187
2086	2023-06-17 12:39:22.833335+00	267	186
2087	2023-06-17 12:39:24.127319+00	267	185
2088	2023-06-18 04:03:23.997812+00	267	184
2089	2023-06-18 04:03:26.342054+00	267	183
2090	2023-06-18 04:03:29.442322+00	267	178
2091	2023-06-18 04:03:32.551964+00	267	172
2092	2023-06-18 04:03:43.432693+00	267	171
2093	2023-06-18 04:03:51.112796+00	267	170
2094	2023-06-18 04:03:51.777304+00	267	169
2095	2023-06-18 04:04:17.556407+00	267	168
2096	2023-06-18 04:04:27.002201+00	267	167
2097	2023-06-18 04:04:37.137624+00	267	166
2098	2023-06-18 04:04:37.38757+00	267	165
2099	2023-06-18 07:53:18.069038+00	268	205
2100	2023-06-18 07:53:20.579506+00	268	204
2101	2023-06-18 07:53:21.838802+00	268	203
2102	2023-06-18 07:53:22.517464+00	268	202
2103	2023-06-18 07:53:23.217064+00	268	201
2104	2023-06-18 07:53:44.838937+00	268	200
2105	2023-06-18 07:53:50.463292+00	268	198
2106	2023-06-18 07:53:55.295813+00	268	195
2107	2023-06-18 07:53:57.615443+00	268	194
2108	2023-06-18 07:53:58.976992+00	268	191
2109	2023-06-18 07:53:59.884474+00	268	190
2110	2023-06-18 07:54:01.085654+00	268	189
2111	2023-06-18 07:54:08.32239+00	268	197
2112	2023-06-18 07:54:09.058778+00	268	196
2113	2023-06-18 07:54:12.282313+00	268	187
2114	2023-06-18 07:54:18.843976+00	268	186
2115	2023-06-18 07:54:21.366371+00	268	185
2116	2023-06-18 07:54:22.560392+00	268	184
2117	2023-06-20 04:36:00.95762+00	269	205
2118	2023-06-20 04:36:02.751315+00	269	204
2119	2023-06-20 04:36:04.257732+00	269	203
2120	2023-06-20 04:36:05.943894+00	269	202
2121	2023-06-20 04:36:09.619486+00	269	201
2122	2023-06-20 04:36:13.727124+00	269	200
2123	2023-06-20 04:36:15.9316+00	269	198
2124	2023-06-20 04:37:50.690521+00	269	205
2125	2023-06-20 04:37:53.165697+00	269	204
2126	2023-06-20 04:37:54.112936+00	269	203
2127	2023-06-20 04:37:55.060582+00	269	202
2128	2023-06-20 04:37:55.754531+00	269	201
2129	2023-06-20 04:37:57.008144+00	269	200
2130	2023-06-20 04:37:57.940229+00	269	198
2131	2023-06-20 04:38:44.687674+00	269	195
2132	2023-06-20 04:38:50.436159+00	269	194
2133	2023-06-20 04:38:52.480648+00	269	191
2134	2023-06-20 04:38:53.316428+00	269	190
2135	2023-06-20 04:38:54.191435+00	269	189
2136	2023-06-20 04:38:55.818482+00	269	197
2137	2023-06-20 19:49:51.479744+00	267	196
2138	2023-06-20 19:49:52.880306+00	267	187
2139	2023-06-20 19:49:57.175353+00	267	186
2140	2023-06-20 19:49:58.660071+00	267	185
2141	2023-06-20 19:49:59.740353+00	267	184
2142	2023-06-20 19:50:01.489327+00	267	183
2143	2023-06-20 19:50:02.5346+00	267	178
2144	2023-06-20 19:50:05.919735+00	267	172
2145	2023-06-20 19:50:11.725114+00	267	171
2146	2023-06-20 19:50:13.914763+00	267	170
2147	2023-06-20 19:50:17.799458+00	267	169
2148	2023-06-20 19:50:19.42932+00	267	168
2149	2023-06-20 19:50:23.504138+00	267	167
2150	2023-06-21 20:10:43.416584+00	198	205
2151	2023-06-21 20:10:46.028757+00	198	204
2152	2023-06-21 20:11:19.628055+00	198	203
2153	2023-06-21 20:11:20.777811+00	198	166
2154	2023-06-21 20:11:21.827394+00	198	165
2155	2023-06-22 08:49:17.894743+00	270	205
2156	2023-06-22 08:49:33.440172+00	270	204
2157	2023-06-22 08:49:37.068817+00	270	203
2158	2023-06-23 00:20:15.183124+00	270	202
2159	2023-06-23 00:20:20.102463+00	270	201
2160	2023-06-23 00:20:21.719969+00	270	200
2161	2023-06-23 00:20:22.587611+00	270	198
2162	2023-06-23 00:20:23.76441+00	270	195
2163	2023-06-23 00:20:43.600539+00	270	194
2164	2023-06-23 00:20:44.877616+00	270	191
2165	2023-06-23 00:20:46.006404+00	270	190
2166	2023-06-23 00:20:50.405251+00	270	189
2167	2023-06-23 00:20:53.087052+00	270	197
2168	2023-06-23 00:20:54.673939+00	270	196
2169	2023-06-23 00:20:56.58557+00	270	187
2170	2023-06-23 00:20:57.878323+00	270	186
2171	2023-06-23 00:21:14.180165+00	270	185
2172	2023-06-23 00:21:16.878606+00	270	184
2173	2023-06-23 00:21:17.649138+00	270	183
2174	2023-06-23 00:21:18.509045+00	270	178
2175	2023-06-23 00:21:19.659719+00	270	172
2176	2023-06-23 00:21:21.942733+00	270	171
2177	2023-06-23 00:21:23.209483+00	270	170
2178	2023-06-23 17:50:24.963302+00	198	206
2179	2023-06-23 17:50:27.949205+00	198	164
2180	2023-06-23 17:50:30.711423+00	198	163
2181	2023-06-23 17:50:32.833965+00	198	162
2182	2023-06-23 17:50:34.482135+00	198	161
2183	2023-06-23 17:50:35.562707+00	198	160
2184	2023-06-23 17:50:36.821619+00	198	159
2185	2023-06-23 17:50:37.914745+00	198	158
2186	2023-06-23 17:50:40.806288+00	198	157
2187	2023-06-23 17:50:43.338433+00	198	156
2188	2023-06-23 17:50:45.685794+00	198	155
2189	2023-06-23 17:50:48.020561+00	198	154
2190	2023-06-23 17:50:49.741536+00	198	153
2191	2023-06-25 03:32:25.514939+00	272	206
2192	2023-06-25 03:32:36.95832+00	272	205
2193	2023-06-25 03:32:39.889813+00	272	204
2194	2023-06-25 03:32:41.167023+00	272	203
2195	2023-06-25 03:32:42.144536+00	272	202
2196	2023-06-25 03:32:43.046444+00	272	201
2197	2023-06-25 03:32:44.100604+00	272	200
2198	2023-06-25 03:32:45.020083+00	272	198
2199	2023-06-25 03:32:45.708102+00	272	195
2200	2023-06-25 03:32:46.94472+00	272	194
2201	2023-06-25 03:32:48.245241+00	272	191
2202	2023-06-25 03:32:48.917776+00	272	190
2203	2023-06-25 03:32:50.331329+00	272	189
2204	2023-06-25 03:32:51.451782+00	272	197
2205	2023-06-25 03:32:53.007088+00	272	196
2206	2023-06-25 03:32:53.991453+00	272	187
2207	2023-06-25 03:32:54.53063+00	272	186
2208	2023-06-25 03:32:55.398277+00	272	185
2209	2023-06-25 03:32:56.740203+00	272	184
2210	2023-06-25 03:32:56.971473+00	272	183
2211	2023-06-25 03:34:48.251286+00	273	206
2212	2023-06-25 03:34:49.151871+00	273	205
2213	2023-06-25 03:34:50.186631+00	273	204
2214	2023-06-25 03:34:51.026387+00	273	203
2215	2023-06-25 03:34:52.980806+00	273	202
2216	2023-06-25 03:34:53.861188+00	273	201
2217	2023-06-25 03:34:54.536116+00	273	200
2218	2023-06-25 03:34:55.306393+00	273	198
2219	2023-06-25 03:34:56.000782+00	273	195
2220	2023-06-25 03:34:56.777306+00	273	194
2221	2023-06-25 03:34:58.390871+00	273	191
2222	2023-06-25 03:34:59.301522+00	273	190
2223	2023-06-25 03:35:00.626016+00	273	189
2224	2023-06-25 03:35:03.576648+00	273	197
2225	2023-06-25 03:35:05.456306+00	273	196
2226	2023-06-25 03:35:06.691581+00	273	187
2227	2023-06-25 03:35:12.556433+00	273	186
2228	2023-06-25 03:35:15.175668+00	273	185
2229	2023-06-25 03:35:16.045742+00	273	184
2230	2023-06-25 03:35:16.785453+00	273	183
2231	2023-06-26 07:47:22.654472+00	274	206
2232	2023-06-26 07:47:44.456091+00	274	205
2233	2023-06-26 07:47:46.39491+00	274	204
2234	2023-06-26 07:47:48.55403+00	274	203
2235	2023-06-26 07:48:02.436913+00	274	202
2236	2023-06-26 07:48:05.010061+00	274	201
2237	2023-06-26 07:48:09.042329+00	274	200
2238	2023-06-26 07:48:11.368016+00	274	198
2239	2023-06-26 07:48:14.752835+00	274	195
2240	2023-06-26 07:48:17.04896+00	274	194
2241	2023-06-26 07:48:19.278575+00	274	191
2242	2023-06-26 07:48:21.241141+00	274	190
2243	2023-06-26 07:48:22.782816+00	274	189
2244	2023-06-26 07:48:24.335304+00	274	197
2245	2023-06-26 07:48:25.17366+00	274	196
2246	2023-06-26 07:48:26.821913+00	274	187
2247	2023-06-26 07:48:28.883258+00	274	186
2248	2023-06-26 07:48:29.962799+00	274	185
2249	2023-06-26 07:48:31.01792+00	274	184
2250	2023-06-26 07:48:40.420541+00	274	183
2251	2023-06-26 19:08:04.581489+00	198	178
2252	2023-06-26 19:08:07.863303+00	198	172
2253	2023-06-26 19:08:10.86649+00	198	171
2254	2023-06-26 19:08:13.53718+00	198	170
2255	2023-06-26 19:08:15.820953+00	198	169
2256	2023-06-26 19:08:17.26749+00	198	168
2257	2023-06-26 19:08:19.480706+00	198	167
2258	2023-06-26 19:08:22.309115+00	198	166
2259	2023-06-26 19:08:23.498238+00	198	165
2260	2023-06-26 19:08:24.962488+00	198	164
2261	2023-06-26 19:08:27.220326+00	198	163
2262	2023-06-26 19:08:28.442037+00	198	162
2263	2023-06-26 19:08:30.313848+00	198	161
2264	2023-06-26 19:08:37.809897+00	198	160
2265	2023-06-26 19:08:42.793009+00	198	159
2266	2023-06-26 19:08:46.384136+00	198	158
2267	2023-06-26 19:08:49.744735+00	198	157
2268	2023-06-26 19:08:52.093813+00	198	156
2269	2023-06-26 19:08:54.151285+00	198	155
2270	2023-06-26 19:08:55.952594+00	198	154
2271	2023-06-29 18:56:08.165684+00	198	153
2272	2023-06-29 18:56:12.406509+00	198	152
2273	2023-06-29 18:56:24.805703+00	198	151
2274	2023-06-29 18:56:35.898553+00	198	150
2720	2023-10-09 01:53:45.632613+00	328	230
2722	2023-10-09 01:53:48.221424+00	328	228
2277	2023-07-07 16:00:02.835617+00	276	206
2278	2023-07-07 16:00:04.115835+00	276	205
2279	2023-07-07 16:00:05.662184+00	276	204
2280	2023-07-07 16:00:07.419145+00	276	203
2281	2023-07-07 16:00:09.521649+00	276	202
2282	2023-07-07 16:00:10.771983+00	276	201
2283	2023-07-07 16:00:13.353696+00	276	200
2724	2023-10-09 01:53:51.892451+00	328	225
2285	2023-07-07 19:03:48.168707+00	277	206
2286	2023-07-07 19:03:56.81388+00	277	205
2287	2023-07-07 19:03:57.854358+00	277	204
2288	2023-07-07 19:03:58.774004+00	277	203
2289	2023-07-07 19:03:59.994665+00	277	202
2290	2023-07-07 19:04:01.229431+00	277	201
2726	2023-10-09 01:53:55.014546+00	328	223
2292	2023-07-07 19:04:47.253747+00	277	206
2293	2023-07-07 19:04:49.835844+00	277	204
2294	2023-07-07 19:04:50.045525+00	277	205
2728	2023-10-09 01:53:59.094829+00	328	206
2296	2023-07-07 19:05:19.303544+00	277	206
2297	2023-07-07 19:05:19.34001+00	277	205
2298	2023-07-07 19:05:19.723111+00	277	204
2299	2023-07-07 19:05:36.318675+00	277	203
2300	2023-07-07 19:05:44.719075+00	277	202
2730	2023-10-09 01:54:04.244803+00	328	204
2302	2023-07-07 19:06:46.929835+00	277	206
2303	2023-07-07 19:06:49.163522+00	277	205
2732	2023-10-09 01:54:12.651436+00	328	202
2305	2023-07-10 08:07:19.372362+00	270	206
2306	2023-07-10 08:07:22.538133+00	270	205
2307	2023-07-10 08:07:26.571285+00	270	204
2308	2023-07-10 08:07:31.586076+00	270	203
2309	2023-07-10 08:07:43.587403+00	270	202
2310	2023-07-10 08:07:49.73224+00	270	201
2311	2023-07-10 08:07:50.720044+00	270	200
2312	2023-07-10 08:07:51.863111+00	270	198
2734	2023-10-09 01:54:15.715628+00	328	200
2314	2023-07-12 02:01:11.368958+00	246	206
2315	2023-07-12 02:01:12.648648+00	246	205
2316	2023-07-12 02:01:14.464224+00	246	195
2317	2023-07-12 02:01:15.903502+00	246	194
2318	2023-07-12 02:01:17.049177+00	246	191
2319	2023-07-12 02:01:17.797721+00	246	190
2320	2023-07-12 02:01:18.429291+00	246	189
2321	2023-07-12 02:01:19.384716+00	246	197
2322	2023-07-12 02:01:20.098503+00	246	196
2323	2023-07-12 02:01:21.066823+00	246	187
2324	2023-07-12 02:01:22.138238+00	246	186
2325	2023-07-12 02:01:23.138811+00	246	185
2326	2023-07-12 02:01:25.158839+00	246	184
2327	2023-07-12 02:01:26.11967+00	246	183
2328	2023-07-12 02:01:27.677118+00	246	178
2329	2023-07-12 02:01:28.908769+00	246	172
2330	2023-07-12 02:01:30.832732+00	246	171
2331	2023-07-12 02:01:31.838279+00	246	170
2332	2023-07-12 02:01:33.137212+00	246	169
2736	2023-10-09 01:54:17.8574+00	328	197
2334	2023-07-12 23:37:20.045533+00	282	206
2335	2023-07-12 23:37:30.018716+00	282	205
2336	2023-07-12 23:37:49.898661+00	282	204
2738	2023-10-09 01:54:19.741358+00	328	195
2338	2023-07-12 23:38:13.360835+00	282	206
2339	2023-07-12 23:38:14.101909+00	282	205
2340	2023-07-12 23:38:15.15867+00	282	204
2341	2023-07-12 23:38:15.938781+00	282	203
2342	2023-07-12 23:38:20.117799+00	282	202
2343	2023-07-12 23:38:21.601628+00	282	201
2344	2023-07-12 23:38:23.749267+00	282	200
2345	2023-07-12 23:38:24.908398+00	282	198
2346	2023-07-12 23:38:40.327998+00	282	197
2347	2023-07-12 23:38:42.32855+00	282	196
2348	2023-07-12 23:38:43.018747+00	282	195
2349	2023-07-12 23:38:44.120998+00	282	194
2350	2023-07-12 23:38:45.040642+00	282	191
2351	2023-07-12 23:38:45.960697+00	282	190
2352	2023-07-12 23:38:46.689426+00	282	189
2353	2023-07-13 04:17:38.947731+00	283	210
2354	2023-07-13 04:18:22.322064+00	283	209
2355	2023-07-13 04:18:30.299207+00	283	208
2356	2023-07-13 04:18:34.359233+00	283	199
2357	2023-07-13 04:19:13.510307+00	283	193
2358	2023-07-13 04:19:25.508971+00	283	192
2359	2023-07-13 04:19:27.320313+00	283	188
2361	2023-07-14 06:36:14.164811+00	283	206
2362	2023-07-14 06:36:15.215564+00	283	205
2363	2023-07-14 06:36:15.892798+00	283	204
2364	2023-07-14 06:36:16.70261+00	283	203
2365	2023-07-14 06:36:17.981776+00	283	202
2366	2023-07-14 06:36:19.903457+00	283	201
2367	2023-07-14 06:36:20.243986+00	283	200
2368	2023-07-14 06:36:20.504558+00	283	198
2369	2023-07-14 06:36:21.197355+00	283	197
2370	2023-07-14 06:36:21.970919+00	283	196
2371	2023-07-14 06:36:23.226597+00	283	195
2372	2023-07-14 06:36:23.919364+00	283	194
2373	2023-07-14 06:36:24.168557+00	283	191
2374	2023-07-14 06:36:38.86811+00	283	212
2376	2023-07-14 09:11:42.216448+00	282	212
2377	2023-07-14 09:11:46.922667+00	282	211
2378	2023-07-14 09:11:49.175368+00	282	210
2379	2023-07-14 09:11:50.103868+00	282	209
2380	2023-07-14 09:11:51.140275+00	282	208
2381	2023-07-14 09:11:53.290915+00	282	199
2382	2023-07-14 09:11:55.531807+00	282	193
2383	2023-07-14 09:12:04.13109+00	282	192
2384	2023-07-14 09:12:05.361009+00	282	188
2385	2023-07-14 09:12:40.99773+00	282	182
2386	2023-07-14 09:12:50.679576+00	282	180
2387	2023-07-14 09:12:56.45033+00	282	181
2388	2023-07-14 09:14:25.345316+00	282	179
2389	2023-07-14 18:23:08.572126+00	282	177
2390	2023-07-14 18:23:18.196545+00	282	176
2391	2023-07-14 18:23:59.054203+00	282	172
2392	2023-07-14 18:24:22.91948+00	282	177
2393	2023-07-14 18:54:27.811391+00	282	175
2394	2023-07-15 01:34:30.069172+00	282	174
2395	2023-07-15 01:34:34.700591+00	282	173
2396	2023-07-15 01:34:40.171674+00	282	149
2398	2023-07-15 06:17:46.401603+00	266	206
2399	2023-07-15 06:17:49.890354+00	266	186
2400	2023-07-15 06:17:51.871198+00	266	185
2401	2023-07-15 06:17:53.941982+00	266	184
2402	2023-07-15 06:17:55.444075+00	266	183
2403	2023-07-15 06:17:56.6958+00	266	178
2404	2023-07-15 06:17:58.237657+00	266	172
2405	2023-07-15 06:18:11.943481+00	266	171
2406	2023-07-15 06:20:24.613415+00	266	206
2407	2023-07-15 06:20:26.40067+00	266	186
2408	2023-07-15 06:20:28.27926+00	266	185
2409	2023-07-15 06:20:28.98804+00	266	184
2410	2023-07-15 06:20:30.744242+00	266	183
2411	2023-07-15 06:20:31.492887+00	266	178
2412	2023-07-15 06:20:33.123369+00	266	172
2413	2023-07-16 15:40:16.265031+00	282	219
2414	2023-07-16 15:40:18.189687+00	282	218
2415	2023-07-16 15:40:19.67634+00	282	217
2416	2023-07-16 15:40:21.175647+00	282	216
2417	2023-07-16 15:40:23.401542+00	282	215
2418	2023-07-16 15:40:24.80612+00	282	214
2419	2023-07-16 15:40:25.738562+00	282	213
2420	2023-07-17 07:34:51.06923+00	288	206
2421	2023-07-17 07:34:52.759459+00	288	205
2422	2023-07-17 07:34:54.045659+00	288	204
2423	2023-07-17 07:34:55.031724+00	288	203
2424	2023-07-17 12:46:44.884125+00	289	206
2425	2023-07-17 12:47:54.156141+00	289	205
2426	2023-07-17 12:47:57.384274+00	289	204
2427	2023-07-17 12:48:00.126741+00	289	203
2428	2023-07-17 12:48:03.168879+00	289	202
2429	2023-07-17 12:48:04.303843+00	289	201
2430	2023-07-17 12:48:08.965241+00	289	200
2431	2023-07-17 12:48:10.50536+00	289	198
2432	2023-07-17 12:48:12.317415+00	289	197
2433	2023-07-17 12:48:13.384071+00	289	196
2434	2023-07-17 12:48:14.705024+00	289	195
2435	2023-07-17 12:48:17.129505+00	289	194
2436	2023-07-17 12:48:21.78936+00	289	191
2437	2023-07-17 12:48:23.156799+00	289	190
2438	2023-07-17 12:48:25.569378+00	289	189
2439	2023-07-17 12:48:28.07765+00	289	187
2440	2023-07-17 12:48:31.39888+00	289	186
2441	2023-07-17 12:48:32.908909+00	289	185
2442	2023-07-17 12:48:34.636963+00	289	184
2443	2023-07-17 12:48:36.202294+00	289	183
2444	2023-07-17 20:00:47.08104+00	290	206
2445	2023-07-17 20:00:48.194712+00	290	205
2446	2023-07-19 16:48:16.211542+00	295	221
2447	2023-07-19 16:48:43.505152+00	295	206
2448	2023-07-19 16:48:47.392195+00	295	205
2449	2023-07-19 16:48:48.243654+00	295	204
2450	2023-07-19 16:48:50.241494+00	295	203
2451	2023-07-19 16:49:09.890768+00	295	202
2452	2023-07-19 16:49:10.95326+00	295	201
2453	2023-07-19 16:49:11.877653+00	295	200
2454	2023-07-19 16:49:12.975583+00	295	198
2455	2023-07-19 16:49:13.775341+00	295	195
2456	2023-07-19 16:49:14.6901+00	295	194
2457	2023-07-19 16:49:16.09255+00	295	191
2458	2023-07-19 16:49:19.845539+00	295	190
2459	2023-07-19 16:49:20.597754+00	295	189
2460	2023-07-19 16:49:21.467304+00	295	197
2461	2023-07-19 16:49:22.289511+00	295	196
2462	2023-07-19 16:49:23.338768+00	295	187
2463	2023-07-19 16:49:24.10037+00	295	186
2464	2023-07-19 16:49:25.31255+00	295	185
2465	2023-07-19 16:49:26.311184+00	295	184
2466	2023-07-19 17:04:42.098572+00	296	221
2467	2023-07-20 07:34:33.52982+00	297	221
2468	2023-07-20 07:34:41.155028+00	297	206
2469	2023-07-20 07:34:44.668202+00	297	205
2470	2023-07-20 07:34:46.847071+00	297	204
2471	2023-07-23 11:09:03.082733+00	301	221
2472	2023-07-23 11:10:56.768199+00	301	221
2473	2023-07-23 11:10:58.643661+00	301	206
2474	2023-07-23 11:11:02.197755+00	301	205
2475	2023-07-23 11:11:08.203178+00	301	204
2476	2023-07-23 11:11:37.059978+00	301	221
2477	2023-07-23 11:11:37.853367+00	301	206
2478	2023-07-23 11:11:38.783161+00	301	205
2479	2023-07-23 11:11:39.549223+00	301	204
2480	2023-07-23 11:11:40.106768+00	301	203
2481	2023-07-23 11:11:42.165523+00	301	202
2482	2023-07-23 11:11:43.785099+00	301	201
2483	2023-07-23 11:11:46.769146+00	301	200
2484	2023-07-23 11:11:48.198938+00	301	198
2485	2023-07-23 11:11:49.283037+00	301	197
2486	2023-07-23 11:11:50.788501+00	301	196
2487	2023-07-23 11:11:53.60402+00	301	195
2488	2023-07-23 11:11:54.588028+00	301	194
2489	2023-07-23 11:11:55.126537+00	301	191
2490	2023-07-23 11:11:55.876708+00	301	190
2491	2023-07-23 11:16:19.886741+00	290	221
2492	2023-07-23 11:16:20.861206+00	290	204
2493	2023-07-23 11:16:29.119144+00	290	203
2494	2023-07-23 11:16:30.191172+00	290	202
2495	2023-07-28 18:52:32.808991+00	303	223
2496	2023-07-28 18:54:38.029045+00	303	223
2497	2023-07-28 18:54:38.979362+00	303	221
2498	2023-07-28 18:54:40.29956+00	303	206
2499	2023-07-28 18:54:41.739088+00	303	205
2500	2023-07-28 18:54:45.979222+00	303	204
2501	2023-07-28 18:54:47.539955+00	303	203
2502	2023-07-28 18:54:49.579773+00	303	202
2503	2023-07-28 18:54:51.979613+00	303	201
2504	2023-07-28 18:54:54.69944+00	303	200
2505	2023-07-28 18:54:55.899376+00	303	198
2506	2023-07-28 18:54:57.019093+00	303	197
2507	2023-07-28 18:54:58.149362+00	303	196
2508	2023-07-28 18:54:59.218944+00	303	195
2509	2023-07-28 18:55:00.339215+00	303	194
2510	2023-07-28 18:55:01.139351+00	303	191
2511	2023-07-28 18:55:01.899822+00	303	190
2512	2023-07-28 18:55:02.459215+00	303	189
2513	2023-07-28 18:55:03.199355+00	303	187
2514	2023-07-28 18:55:03.81961+00	303	186
2515	2023-07-31 10:53:05.537707+00	305	224
2516	2023-07-31 10:53:07.806208+00	305	223
2517	2023-07-31 10:53:09.097613+00	305	221
2518	2023-07-31 10:53:12.089447+00	305	206
2519	2023-07-31 10:53:14.259179+00	305	205
2520	2023-07-31 10:53:15.397132+00	305	204
2521	2023-07-31 10:53:17.778128+00	305	203
2522	2023-07-31 10:53:19.929715+00	305	202
2523	2023-07-31 10:53:20.836643+00	305	201
2524	2023-07-31 10:53:21.598342+00	305	200
2525	2023-07-31 10:53:22.557214+00	305	198
2526	2023-07-31 10:53:23.476815+00	305	197
2527	2023-07-31 10:53:24.119697+00	305	196
2528	2023-07-31 10:53:25.378295+00	305	195
2529	2023-07-31 10:53:26.405886+00	305	194
2530	2023-07-31 10:53:28.141936+00	305	191
2531	2023-07-31 10:53:29.000839+00	305	190
2532	2023-07-31 10:53:29.761298+00	305	189
2533	2023-07-31 10:54:08.380553+00	305	224
2534	2023-07-31 10:54:09.37767+00	305	223
2535	2023-08-12 08:29:06.728812+00	282	222
2536	2023-08-12 08:29:09.105847+00	282	220
2537	2023-08-12 08:29:10.518023+00	282	219
2538	2023-08-12 08:29:11.774738+00	282	218
2539	2023-08-12 08:29:13.635474+00	282	217
2540	2023-08-12 08:29:15.259029+00	282	216
2541	2023-08-12 08:29:17.883388+00	282	215
2542	2023-08-12 08:29:19.436998+00	282	214
2543	2023-08-12 08:29:20.565008+00	282	213
2544	2023-08-12 08:29:21.867728+00	282	208
2545	2023-08-12 08:29:23.876427+00	282	199
2546	2023-08-12 08:29:26.534248+00	282	193
2547	2023-08-12 08:29:28.767174+00	282	192
2548	2023-08-12 08:29:30.668674+00	282	188
2549	2023-08-12 08:30:11.157439+00	282	222
2550	2023-08-12 08:30:11.737312+00	282	220
2551	2023-08-12 08:30:12.556674+00	282	219
2552	2023-08-12 08:30:12.573466+00	282	218
2553	2023-08-12 08:30:12.77579+00	282	217
2554	2023-08-12 08:30:13.268676+00	282	216
2555	2023-08-12 14:53:14.189818+00	309	225
2556	2023-08-12 14:53:34.450068+00	309	222
2557	2023-08-12 14:53:36.239459+00	309	220
2558	2023-08-12 14:53:37.691305+00	309	219
2559	2023-08-12 14:53:45.011788+00	309	218
2560	2023-08-12 14:53:49.316339+00	309	217
2561	2023-08-12 14:53:52.890787+00	309	216
2562	2023-08-12 14:53:59.551669+00	309	215
2563	2023-08-12 14:54:03.372885+00	309	214
2564	2023-08-12 14:54:06.795718+00	309	213
2565	2023-08-12 14:54:09.888761+00	309	208
2566	2023-08-12 14:54:11.449496+00	309	199
2567	2023-08-12 14:54:13.069037+00	309	193
2568	2023-08-12 14:54:20.110774+00	309	192
2569	2023-08-12 14:54:23.029647+00	309	188
2570	2023-08-12 14:57:45.835277+00	309	182
2571	2023-08-13 03:09:50.136326+00	282	225
2572	2023-08-13 08:43:12.699821+00	309	226
2573	2023-08-13 08:43:13.932019+00	309	224
2574	2023-08-13 08:43:16.979713+00	309	223
2575	2023-08-13 08:43:18.509299+00	309	221
2576	2023-08-13 08:43:20.190385+00	309	206
2577	2023-08-13 08:43:21.785103+00	309	205
2578	2023-08-13 08:43:23.138911+00	309	204
2579	2023-08-13 08:43:24.201471+00	309	203
2580	2023-08-13 08:43:25.937211+00	309	202
2581	2023-08-13 08:43:54.042682+00	309	180
2582	2023-08-13 08:43:55.998252+00	309	181
2583	2023-08-13 08:44:19.565491+00	309	175
2584	2023-08-13 08:47:11.607886+00	309	173
2585	2023-08-15 12:20:48.84176+00	314	226
2586	2023-08-15 12:21:06.351937+00	314	225
2587	2023-08-15 12:21:32.350416+00	314	224
2588	2023-08-15 12:21:39.777011+00	314	223
2589	2023-08-15 12:21:41.249031+00	314	221
2590	2023-08-15 12:22:01.215584+00	314	206
2591	2023-08-15 12:22:07.084397+00	314	205
2592	2023-08-15 12:22:15.61287+00	314	204
2593	2023-08-15 12:22:37.460885+00	314	203
2594	2023-08-15 12:22:47.655693+00	314	202
2595	2023-08-15 12:22:49.385668+00	314	201
2596	2023-08-15 12:22:52.547706+00	314	200
2597	2023-08-15 12:22:53.9113+00	314	198
2598	2023-08-15 12:22:55.888037+00	314	197
2599	2023-08-15 12:22:56.924135+00	314	196
2600	2023-08-15 12:22:58.126476+00	314	195
2601	2023-08-15 12:23:00.663461+00	314	194
2602	2023-08-15 12:23:01.751118+00	314	191
2603	2023-08-15 12:23:02.654162+00	314	190
2604	2023-08-15 12:23:03.459739+00	314	189
2605	2023-08-18 06:57:15.686676+00	282	226
2606	2023-08-18 06:57:18.055287+00	282	224
2607	2023-08-18 06:57:19.295668+00	282	223
2608	2023-08-18 06:57:20.653717+00	282	221
2609	2023-08-26 07:07:36.716663+00	317	228
2610	2023-08-26 07:07:49.087866+00	317	226
2611	2023-08-26 07:08:13.763675+00	317	228
2612	2023-08-26 07:08:14.521059+00	317	226
2613	2023-08-26 07:08:22.175461+00	317	225
2614	2023-08-26 07:08:26.886288+00	317	224
2615	2023-08-26 07:08:44.002976+00	317	223
2616	2023-08-26 07:08:47.145099+00	317	221
2617	2023-08-26 07:08:48.205955+00	317	206
2618	2023-08-26 17:12:39.871569+00	246	228
2619	2023-08-26 17:12:51.432605+00	246	226
2620	2023-08-26 17:12:58.867125+00	246	225
2621	2023-08-26 17:13:22.962436+00	246	224
2622	2023-08-26 17:13:31.212366+00	246	223
2623	2023-08-26 17:13:36.906201+00	246	221
2624	2023-08-26 17:14:19.486414+00	246	205
2625	2023-08-26 17:14:58.587395+00	246	228
2626	2023-08-26 17:14:59.651557+00	246	226
2627	2023-08-26 17:15:00.947379+00	246	225
2628	2023-08-26 17:15:02.597267+00	246	224
2629	2023-08-26 17:15:03.707479+00	246	223
2630	2023-08-26 17:15:05.391664+00	246	221
2631	2023-08-26 17:15:07.891657+00	246	205
2632	2023-08-26 17:15:22.361577+00	246	228
2633	2023-08-26 17:15:24.446958+00	246	226
2634	2023-08-26 17:15:25.411552+00	246	225
2635	2023-08-26 17:15:27.09679+00	246	224
2636	2023-08-26 17:15:28.102928+00	246	223
2637	2023-08-26 17:15:29.247693+00	246	221
2638	2023-09-02 09:51:33.843158+00	246	229
2639	2023-09-02 09:51:38.200014+00	246	228
2640	2023-09-02 09:51:45.871985+00	246	226
2641	2023-09-02 09:51:52.694725+00	246	225
2642	2023-09-02 09:51:54.576648+00	246	224
2643	2023-09-02 09:51:58.676792+00	246	223
2644	2023-09-02 09:52:01.947073+00	246	221
2645	2023-09-02 09:52:04.868368+00	246	206
2646	2023-09-02 09:52:10.89693+00	246	205
2647	2023-09-02 09:53:07.105953+00	246	229
2648	2023-09-02 09:53:09.932879+00	246	228
2649	2023-09-02 09:53:11.921818+00	246	226
2650	2023-09-02 09:53:12.83878+00	246	225
2651	2023-09-02 09:53:12.855138+00	246	224
2652	2023-09-02 09:53:12.870939+00	246	223
2653	2023-09-02 09:53:12.941237+00	246	221
2654	2023-09-02 09:53:13.329519+00	246	206
2655	2023-09-02 09:53:14.236924+00	246	205
2656	2023-09-02 09:53:14.541638+00	246	204
2657	2023-09-02 09:53:17.330656+00	246	203
2658	2023-09-09 14:22:55.279092+00	310	230
2659	2023-09-17 13:54:57.31756+00	324	230
2660	2023-09-22 03:50:10.282728+00	246	230
2661	2023-09-22 03:50:13.642666+00	246	229
2662	2023-09-22 03:50:17.27165+00	246	228
2663	2023-09-22 03:50:26.976603+00	246	226
2664	2023-09-22 03:50:28.80706+00	246	225
2665	2023-09-22 03:50:35.177136+00	246	224
2666	2023-09-22 03:50:36.592166+00	246	223
2667	2023-09-22 03:51:00.787883+00	246	221
2668	2023-09-22 03:51:04.517652+00	246	206
2669	2023-09-22 03:51:15.282427+00	246	205
2670	2023-09-22 03:51:22.017929+00	246	204
2671	2023-09-22 03:51:23.715502+00	246	203
2672	2023-09-22 03:51:31.122695+00	246	202
2673	2023-09-22 03:51:35.418319+00	246	201
2674	2023-09-22 03:51:38.097866+00	246	200
2675	2023-09-22 03:51:39.68213+00	246	198
2676	2023-09-22 03:51:50.352201+00	246	197
2677	2023-09-22 03:51:51.231906+00	246	196
2678	2023-09-22 03:51:52.596747+00	246	195
2679	2023-09-22 03:51:57.201622+00	246	194
2680	2023-10-08 08:31:19.916955+00	327	230
2681	2023-10-08 08:31:27.305711+00	327	229
2682	2023-10-08 08:31:29.385832+00	327	228
2683	2023-10-08 08:32:05.855529+00	327	226
2684	2023-10-08 08:32:12.070478+00	327	225
2685	2023-10-08 08:32:16.401274+00	327	224
2686	2023-10-08 08:32:26.230493+00	327	223
2687	2023-10-08 08:32:29.015153+00	327	221
2688	2023-10-08 08:32:53.166179+00	327	206
2689	2023-10-08 08:32:56.081519+00	327	205
2690	2023-10-08 08:32:57.130019+00	327	204
2691	2023-10-08 08:33:19.191056+00	327	203
2692	2023-10-08 08:33:42.268965+00	327	202
2693	2023-10-08 08:33:46.24657+00	327	201
2694	2023-10-08 08:33:50.629937+00	327	200
2695	2023-10-08 08:33:55.156177+00	327	198
2696	2023-10-08 08:33:58.550156+00	327	197
2697	2023-10-08 08:33:59.665592+00	327	196
2698	2023-10-08 08:34:02.691648+00	327	195
2699	2023-10-08 08:34:05.185708+00	327	194
2700	2023-10-08 18:20:32.509885+00	328	230
2701	2023-10-08 18:20:33.860048+00	328	229
2702	2023-10-08 18:24:30.30642+00	328	228
2703	2023-10-08 18:24:36.043336+00	328	226
2704	2023-10-08 18:24:37.12711+00	328	225
2705	2023-10-08 18:24:39.959548+00	328	224
2706	2023-10-08 18:24:42.628234+00	328	223
2707	2023-10-08 18:24:43.920947+00	328	221
2708	2023-10-08 18:24:45.428645+00	328	206
2709	2023-10-08 18:24:47.751548+00	328	205
2710	2023-10-08 18:24:48.897568+00	328	204
2711	2023-10-08 18:24:50.24068+00	328	203
2712	2023-10-08 18:24:51.588123+00	328	202
2713	2023-10-08 18:24:52.76262+00	328	201
2714	2023-10-08 18:24:55.83453+00	328	200
2715	2023-10-08 18:24:57.804339+00	328	198
2716	2023-10-08 18:24:58.849972+00	328	197
2717	2023-10-08 18:24:59.415911+00	328	196
2718	2023-10-08 18:25:01.069502+00	328	195
2719	2023-10-08 18:25:02.935529+00	328	194
2721	2023-10-09 01:53:47.108988+00	328	229
2723	2023-10-09 01:53:49.241434+00	328	226
2725	2023-10-09 01:53:53.32626+00	328	224
2727	2023-10-09 01:53:56.315425+00	328	221
2729	2023-10-09 01:54:03.177379+00	328	205
2731	2023-10-09 01:54:09.409959+00	328	203
2733	2023-10-09 01:54:13.84175+00	328	201
2735	2023-10-09 01:54:16.770199+00	328	198
2737	2023-10-09 01:54:19.461+00	328	196
2739	2023-10-09 01:54:21.82761+00	328	194
2740	2023-10-19 18:04:35.930954+00	329	230
2741	2023-10-19 18:04:36.767813+00	329	229
2742	2023-10-19 18:04:37.843269+00	329	228
2743	2023-10-19 18:04:39.343505+00	329	226
2744	2023-10-19 18:04:40.020759+00	329	225
2745	2023-10-19 18:04:40.970644+00	329	224
2746	2023-10-19 18:04:41.710563+00	329	223
2747	2023-10-22 08:45:19.602206+00	314	230
2748	2023-10-22 08:45:20.86073+00	314	229
2749	2023-10-22 08:45:37.134273+00	314	228
2750	2023-10-22 08:46:11.85746+00	314	221
2751	2023-10-22 08:46:43.537425+00	314	206
2752	2023-10-22 08:47:12.695144+00	314	230
2753	2023-10-22 08:47:27.393392+00	314	229
2754	2023-10-22 08:47:38.687646+00	314	228
2755	2023-10-22 08:47:40.055368+00	314	221
2756	2023-10-22 08:47:42.775332+00	314	206
2757	2023-10-22 08:47:43.851635+00	314	205
2758	2023-10-22 08:48:10.70143+00	314	204
2759	2023-10-22 08:48:37.632329+00	314	203
2760	2023-10-22 08:48:59.024268+00	314	202
2761	2023-10-22 08:49:19.052189+00	314	201
2762	2023-10-22 08:49:58.006898+00	314	198
2763	2023-10-22 08:50:08.240265+00	314	200
2764	2023-10-22 08:50:27.784428+00	314	197
2765	2023-10-22 08:50:28.812651+00	314	196
2766	2023-10-22 08:50:51.342815+00	314	195
\.


--
-- Data for Name: api_pet; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_pet (id, name, rescued_at, bought_at, is_deleted, owner_id, rescuer_id, data, video, adopted, pet_type_id) FROM stdin;
156		2023-01-20 23:39:40.987497+00	\N	f	\N	140	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"Daina\\"}, \\"7\\": {\\"answer\\": \\"5\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Daina is a little white puppy who is always smiling! \\"}, \\"13\\": {\\"answer\\": \\"Yes, very much! \\"}, \\"14\\": {\\"answer\\": \\"Chicken & Rice\\"}, \\"15\\": {\\"answer\\": \\"Yes! \\"}, \\"16\\": {\\"answer\\": \\"Yes! \\"}, \\"17\\": {\\"answer\\": \\"Very independent. \\"}, \\"18\\": {\\"answer\\": \\"She's a bit shy at first but once you've got her trust, she loves to run around and fetch toys\\"}}"		t	\N
152		2023-01-20 10:43:34.835321+00	\N	f	\N	134	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"Gulab Jamun Rambo Zoi Scrapy Rocky Ceaser etc\\"}, \\"7\\": {\\"answer\\": \\"3\\"}, \\"9\\": {\\"answer\\": \\"Yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"They were born on October 12th and lost their mother after a few days \\"}, \\"13\\": {\\"answer\\": \\"Not with cats\\"}, \\"14\\": {\\"answer\\": \\"Pedigree, vegetables, chicken,roti and rice\\"}, \\"15\\": {\\"answer\\": \\"Yes\\"}, \\"16\\": {\\"answer\\": \\"No\\"}, \\"17\\": {\\"answer\\": \\"Yes\\"}, \\"18\\": {\\"answer\\": \\"They are not friendly with cats \\"}}"		f	\N
157		2023-01-20 23:40:15.620212+00	\N	f	\N	140	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"Daina\\"}, \\"7\\": {\\"answer\\": \\"5\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Daina is a little white puppy who is always smiling! \\"}, \\"13\\": {\\"answer\\": \\"Yes, very much! \\"}, \\"14\\": {\\"answer\\": \\"Chicken & Rice\\"}, \\"15\\": {\\"answer\\": \\"Yes! \\"}, \\"16\\": {\\"answer\\": \\"Yes! \\"}, \\"17\\": {\\"answer\\": \\"Very independent. \\"}, \\"18\\": {\\"answer\\": \\"She's a bit shy at first but once you've got her trust, she loves to run around and fetch toys\\"}}"		t	\N
149		2023-01-20 10:20:18.000099+00	\N	f	\N	132	"{\\"5\\": {\\"answer\\": \\"Cat\\"}, \\"6\\": {\\"answer\\": \\"mitsy\\"}, \\"7\\": {\\"answer\\": \\"2\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"No\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"2 female kittens, orphaned... Mother and 3 siblings died... Need immediate permanent place for them\\"}, \\"13\\": {\\"answer\\": \\"friendly with cats\\"}, \\"14\\": {\\"answer\\": \\"fish, chicken\\"}, \\"15\\": {\\"answer\\": \\"yes\\"}, \\"16\\": {\\"answer\\": \\"no\\"}, \\"17\\": {\\"answer\\": \\"dependent\\"}, \\"18\\": {\\"answer\\": \\"nothing special\\"}}"		f	\N
150		2023-01-20 10:32:41.45046+00	\N	f	\N	133	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"buttercup \\"}, \\"7\\": {\\"answer\\": \\"0.3\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"She is a rescued baby, one among  12 puppies, smartest of all,  pee potty trained. loves to cuddle\\"}, \\"13\\": {\\"answer\\": \\"she is friendly with her siblings who all got adopted \\"}, \\"14\\": {\\"answer\\": \\"chicken soup \\"}, \\"15\\": {\\"answer\\": \\"children friendly, rest not tested\\"}, \\"16\\": {\\"answer\\": \\"yes\\"}, \\"17\\": {\\"answer\\": \\"independent \\"}, \\"18\\": {\\"answer\\": \\"timid to heavy loud noise\\"}}"		f	\N
154		2023-01-20 13:09:38.24911+00	\N	f	\N	136	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"Zee and Tee\\"}, \\"7\\": {\\"answer\\": \\"6\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Rescued them from being attacked by 5/6 dogs. They've been with us for about 2 weeks. We're students\\"}, \\"13\\": {\\"answer\\": \\"Don't know much about them, as they've been with us for just 2 weeks. They're active & playful\\"}, \\"14\\": {\\"answer\\": \\"Everything \\"}, \\"15\\": {\\"answer\\": \\"Yes, very comfortable \\"}, \\"16\\": {\\"answer\\": \\"Potty, and walks with a leache, Sit, No, Go\\"}, \\"17\\": {\\"answer\\": \\"Independent , all they need is space to play & eat\\"}, \\"18\\": {\\"answer\\": \\"Tee (brown) is vocal, sensitive, warm&loving, likes lap Zee energetic, eratic, has a poker face.\\"}}"		f	\N
155		2023-01-20 14:29:52.452997+00	\N	f	\N	138	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"Gunda\\"}, \\"7\\": {\\"answer\\": \\"19\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Meet *Undadi Gunda* \\nThe Bouncer Dog 🤭\\nChubby Cute 🦃 Boy\\n18 months\\nLoves his Doggy time Loving\\"}, \\"13\\": {\\"answer\\": \\"No\\"}, \\"14\\": {\\"answer\\": \\"No Food Fussy\\"}, \\"15\\": {\\"answer\\": \\"He's very Friendly Dog\\"}, \\"16\\": {\\"answer\\": \\"Pee Poo Trained, knows Basic Commands\\"}, \\"17\\": {\\"answer\\": \\"will need some time to get accoustomed to new plac\\"}, \\"18\\": {\\"answer\\": \\"Foodie,Loving,Dog Friendly, Loves his Couch,Sweet Potato \\"}}"		f	\N
153		2023-01-20 10:46:21.383787+00	\N	f	\N	135	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"Tyson\\"}, \\"7\\": {\\"answer\\": \\"84\\"}, \\"9\\": {\\"answer\\": \\"Yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"He a lab, very active and energetic. He is healthy and loves chicken. He is our cute Little munchkin\\"}, \\"13\\": {\\"answer\\": \\"Yes\\"}, \\"14\\": {\\"answer\\": \\"Chicken \\"}, \\"15\\": {\\"answer\\": \\"Yes\\"}, \\"16\\": {\\"answer\\": \\"Yes \\"}, \\"17\\": {\\"answer\\": \\"Dependent \\"}, \\"18\\": {\\"answer\\": \\"He is not Aggressive. Needs to be around owner all the time or else gets tensed.\\"}}"		f	\N
158		2023-01-20 23:49:08.292418+00	\N	f	\N	140	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"Sam\\"}, \\"7\\": {\\"answer\\": \\"2.5\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Sam has amazing house manners\\"}, \\"13\\": {\\"answer\\": \\"Yes, very much\\"}, \\"14\\": {\\"answer\\": \\"Chicken & Rice\\"}, \\"15\\": {\\"answer\\": \\"Yes! \\"}, \\"16\\": {\\"answer\\": \\"Yes\\"}, \\"17\\": {\\"answer\\": \\"Very independent and playful\\"}, \\"18\\": {\\"answer\\": \\"Sam loves to play & cuddle. He has a stunning coat and is very adaptable. All she needs is a parent\\"}}"		t	\N
148		2023-01-20 05:58:57.090221+00	\N	f	\N	131	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"Juggi\\"}, \\"7\\": {\\"answer\\": \\"12\\"}, \\"9\\": {\\"answer\\": \\"Yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"She's with a foster now.\\"}, \\"13\\": {\\"answer\\": \\"Yes\\"}, \\"14\\": {\\"answer\\": \\"Chicken and rice\\"}, \\"15\\": {\\"answer\\": \\"Yep\\"}, \\"16\\": {\\"answer\\": \\"Yes\\"}, \\"17\\": {\\"answer\\": \\"Dependent \\"}, \\"18\\": {\\"answer\\": \\"Nope\\"}}"		t	\N
151		2023-01-20 10:33:53.23576+00	\N	f	\N	134	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"Rambo, Zoi, Scrapy, Ceaser, Rocky and Coba \\"}, \\"7\\": {\\"answer\\": \\"3\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"They were born on October 12th and lost their mother a few days later. \\"}, \\"13\\": {\\"answer\\": \\"The puppies are friendly with other strays. \\"}, \\"14\\": {\\"answer\\": \\"Pedigree, roti and rice\\"}, \\"15\\": {\\"answer\\": \\"Yes\\"}, \\"16\\": {\\"answer\\": \\"No\\"}, \\"17\\": {\\"answer\\": \\"Yes\\"}, \\"18\\": {\\"answer\\": \\"They are not friendly with cats.\\"}}"		f	\N
163		2023-01-21 08:04:22.639928+00	\N	f	\N	140	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"Daisy\\"}, \\"7\\": {\\"answer\\": \\"5\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Daisy is a cute,fluffy puppy who has been nothing short of a dramebaz. She loves sleeping on the lap\\"}, \\"13\\": {\\"answer\\": \\"Yep\\"}, \\"14\\": {\\"answer\\": \\"Drools\\"}, \\"15\\": {\\"answer\\": \\"Yes\\"}, \\"16\\": {\\"answer\\": \\"Nope\\"}, \\"17\\": {\\"answer\\": \\"Dependent \\"}, \\"18\\": {\\"answer\\": \\"No\\"}}"		f	\N
164		2023-01-21 08:06:52.940491+00	\N	f	\N	140	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"Sophie \\"}, \\"7\\": {\\"answer\\": \\"4\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Sophie wants to be your friend! She can't wait for a comfy new bed to call her own.\\"}, \\"13\\": {\\"answer\\": \\"Yep\\"}, \\"14\\": {\\"answer\\": \\"Chicken and Vegetables \\"}, \\"15\\": {\\"answer\\": \\"Yep\\"}, \\"16\\": {\\"answer\\": \\"No\\"}, \\"17\\": {\\"answer\\": \\"Dependent \\"}, \\"18\\": {\\"answer\\": \\"Nope\\"}}"		f	\N
165		2023-01-21 08:10:42.634676+00	\N	f	\N	140	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"Stella\\"}, \\"7\\": {\\"answer\\": \\"6\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Check out this adorable pooch! She's ready to cuddle as soon as you take her home.\\"}, \\"13\\": {\\"answer\\": \\"Yep\\"}, \\"14\\": {\\"answer\\": \\"Chicken and Rice\\"}, \\"15\\": {\\"answer\\": \\"Yes\\"}, \\"16\\": {\\"answer\\": \\"Nope\\"}, \\"17\\": {\\"answer\\": \\"Independent \\"}, \\"18\\": {\\"answer\\": \\"No\\"}}"		f	\N
166		2023-01-21 08:17:00.89081+00	\N	f	\N	140	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"Brownie \\"}, \\"7\\": {\\"answer\\": \\"2\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"This ball of love will shower you with kisses, snuggles, and happiness. \\"}, \\"13\\": {\\"answer\\": \\"Yes\\"}, \\"14\\": {\\"answer\\": \\"Meat up treats\\"}, \\"15\\": {\\"answer\\": \\"Yep\\"}, \\"16\\": {\\"answer\\": \\"No\\"}, \\"17\\": {\\"answer\\": \\"dependent \\"}, \\"18\\": {\\"answer\\": \\"Nope\\"}}"		f	\N
167		2023-01-21 08:21:01.559864+00	\N	f	\N	140	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"Roxy\\"}, \\"7\\": {\\"answer\\": \\"4.5\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Roxy is nothing short of a rockstar! Snuggly, friendly, and eager to go home with you!\\"}, \\"13\\": {\\"answer\\": \\"Yep\\"}, \\"14\\": {\\"answer\\": \\"Pedigree puppy dry food\\"}, \\"15\\": {\\"answer\\": \\"Nope\\"}, \\"16\\": {\\"answer\\": \\"Nope\\"}, \\"17\\": {\\"answer\\": \\"Independent \\"}, \\"18\\": {\\"answer\\": \\"No\\"}}"		f	\N
168		2023-01-21 08:25:01.62673+00	\N	f	\N	140	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"Dora\\"}, \\"7\\": {\\"answer\\": \\"3\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Dora the explorer is super affectionate.Will you be the lucky person to step into this pup's life?\\"}, \\"13\\": {\\"answer\\": \\"Yep\\"}, \\"14\\": {\\"answer\\": \\"Chicken rice\\"}, \\"15\\": {\\"answer\\": \\"Yes\\"}, \\"16\\": {\\"answer\\": \\"No\\"}, \\"17\\": {\\"answer\\": \\"Independent \\"}, \\"18\\": {\\"answer\\": \\"Nope\\"}}"		f	\N
169		2023-01-21 08:48:27.901994+00	\N	f	\N	140	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"Sparky\\"}, \\"7\\": {\\"answer\\": \\"2\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Meet Sparky, a lively and charismatic little ball of joy who is in need of a loving forever home. \\"}, \\"13\\": {\\"answer\\": \\"Yes\\"}, \\"14\\": {\\"answer\\": \\"Dry kibble\\"}, \\"15\\": {\\"answer\\": \\"Yes\\"}, \\"16\\": {\\"answer\\": \\"No\\"}, \\"17\\": {\\"answer\\": \\"Dependent \\"}, \\"18\\": {\\"answer\\": \\"No\\"}}"		f	\N
161		2023-01-21 07:56:57.615436+00	\N	f	\N	140	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"Max\\"}, \\"7\\": {\\"answer\\": \\"6\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"He was found wandering the streets alone and has been longing for a loving place.\\"}, \\"13\\": {\\"answer\\": \\"Yes\\"}, \\"14\\": {\\"answer\\": \\"Pedigree wet food\\"}, \\"15\\": {\\"answer\\": \\"Yes\\"}, \\"16\\": {\\"answer\\": \\"No\\"}, \\"17\\": {\\"answer\\": \\"Dependent \\"}, \\"18\\": {\\"answer\\": \\"Nope\\"}}"		t	\N
160		2023-01-21 07:53:54.179339+00	\N	f	\N	140	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"Prince\\"}, \\"7\\": {\\"answer\\": \\"6\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Prince is a cute and cuddly puppy who is searching for a loving forever home. \\"}, \\"13\\": {\\"answer\\": \\"Yes\\"}, \\"14\\": {\\"answer\\": \\"Rice and chicken\\"}, \\"15\\": {\\"answer\\": \\"Yep\\"}, \\"16\\": {\\"answer\\": \\"No\\"}, \\"17\\": {\\"answer\\": \\"Dependent \\"}, \\"18\\": {\\"answer\\": \\"No\\"}}"		t	\N
159		2023-01-20 23:49:31.10268+00	\N	f	\N	140	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"Sam\\"}, \\"7\\": {\\"answer\\": \\"2.5\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Sam has amazing house manners\\"}, \\"13\\": {\\"answer\\": \\"Yes, very much\\"}, \\"14\\": {\\"answer\\": \\"Chicken & Rice\\"}, \\"15\\": {\\"answer\\": \\"Yes! \\"}, \\"16\\": {\\"answer\\": \\"Yes\\"}, \\"17\\": {\\"answer\\": \\"Very independent and playful\\"}, \\"18\\": {\\"answer\\": \\"Sam loves to play & cuddle. He has a stunning coat and is very adaptable. All she needs is a parent\\"}}"		t	\N
162		2023-01-21 07:59:26.237531+00	\N	f	\N	140	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"Jack\\"}, \\"7\\": {\\"answer\\": \\"6\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Meet Jack, the friendly pup who loves people and attention. \\"}, \\"13\\": {\\"answer\\": \\"Yes\\"}, \\"14\\": {\\"answer\\": \\"Chicken \\"}, \\"15\\": {\\"answer\\": \\"Yes\\"}, \\"16\\": {\\"answer\\": \\"Nope\\"}, \\"17\\": {\\"answer\\": \\"Dependent \\"}, \\"18\\": {\\"answer\\": \\"Nope\\"}}"		t	\N
170		2023-01-21 08:52:23.371005+00	\N	f	\N	140	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"Bruno\\"}, \\"7\\": {\\"answer\\": \\"2\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Bruno is always on the go and is eager to explore his surroundings. \\"}, \\"13\\": {\\"answer\\": \\"Yep\\"}, \\"14\\": {\\"answer\\": \\"Dry Pedigree \\"}, \\"15\\": {\\"answer\\": \\"Yes\\"}, \\"16\\": {\\"answer\\": \\"No\\"}, \\"17\\": {\\"answer\\": \\"Dependent \\"}, \\"18\\": {\\"answer\\": \\"Nope\\"}}"		f	\N
171		2023-01-21 08:54:26.021517+00	\N	f	\N	140	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"2\\"}, \\"7\\": {\\"answer\\": \\"2\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"We rescued this sweet girl and find her to be a bundle of pooh! She's looking for her fur-ever home.\\"}, \\"13\\": {\\"answer\\": \\"Yep\\"}, \\"14\\": {\\"answer\\": \\"Dry food\\"}, \\"15\\": {\\"answer\\": \\"Yep\\"}, \\"16\\": {\\"answer\\": \\"No\\"}, \\"17\\": {\\"answer\\": \\"Dependent \\"}, \\"18\\": {\\"answer\\": \\"Nope\\"}}"		f	\N
172		2023-01-21 12:28:07.943021+00	\N	f	\N	142	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"Milo\\"}, \\"7\\": {\\"answer\\": \\"3\\"}, \\"9\\": {\\"answer\\": \\"Yes\\"}, \\"10\\": {\\"answer\\": \\"No\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Milo was found lost/separated from her mother at about 2.5 months of age in electronic city phase 2.\\"}, \\"13\\": {\\"answer\\": \\"EXTREMELY. She loves to play. Has a LOT of energy. \\"}, \\"14\\": {\\"answer\\": \\"Rice+chicken+veggies boiled together.\\"}, \\"15\\": {\\"answer\\": \\"Yes. She loves to make new friends. She always wants new people to play with. She Loves kids. \\"}, \\"16\\": {\\"answer\\": \\"Basic commands\\"}, \\"17\\": {\\"answer\\": \\"dependent\\"}, \\"18\\": {\\"answer\\": \\"Still teething hence biting everything, is not fully potty trained. is leash trained. \\"}}"		f	\N
173		2023-01-21 12:43:10.30807+00	\N	f	\N	143	"{\\"5\\": {\\"answer\\": \\"Cat\\"}, \\"6\\": {\\"answer\\": \\"torti\\"}, \\"7\\": {\\"answer\\": \\"5\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"found on mysore Highway all alone, rescued and now up for adoption \\"}, \\"13\\": {\\"answer\\": \\"yes\\"}, \\"14\\": {\\"answer\\": \\"Matisse dry food\\"}, \\"15\\": {\\"answer\\": \\"yes\\"}, \\"16\\": {\\"answer\\": \\"yes\\"}, \\"17\\": {\\"answer\\": \\"independent \\"}, \\"18\\": {\\"answer\\": \\"very playful \\"}}"		f	\N
175		2023-01-21 16:46:20.196313+00	\N	f	\N	131	"{\\"5\\": {\\"answer\\": \\"Cat\\"}, \\"6\\": {\\"answer\\": \\"Pinky\\"}, \\"7\\": {\\"answer\\": \\"3\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"No\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"The mama gave birth to a litter in our house.\\"}, \\"13\\": {\\"answer\\": \\"Yep\\"}, \\"14\\": {\\"answer\\": \\"Purepet dry kitten food\\"}, \\"15\\": {\\"answer\\": \\"Yes\\"}, \\"16\\": {\\"answer\\": \\"Litter trained \\"}, \\"17\\": {\\"answer\\": \\"Independent \\"}, \\"18\\": {\\"answer\\": \\"No\\"}}"		f	\N
174		2023-01-21 16:43:21.963987+00	\N	f	\N	131	"{\\"5\\": {\\"answer\\": \\"Cat\\"}, \\"6\\": {\\"answer\\": \\"Sardar\\"}, \\"7\\": {\\"answer\\": \\"3\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"No\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"The mama gave birth to a litter in our house.\\"}, \\"13\\": {\\"answer\\": \\"Yep\\"}, \\"14\\": {\\"answer\\": \\"Purepet dry kitten food\\"}, \\"15\\": {\\"answer\\": \\"Yes\\"}, \\"16\\": {\\"answer\\": \\"Litter trained \\"}, \\"17\\": {\\"answer\\": \\"Independent \\"}, \\"18\\": {\\"answer\\": \\"No\\"}}"		t	\N
177		2023-01-21 16:53:11.730755+00	\N	f	\N	131	"{\\"5\\": {\\"answer\\": \\"Cat\\"}, \\"6\\": {\\"answer\\": \\"Pinku\\"}, \\"7\\": {\\"answer\\": \\"10\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"The mama gave birth to a litter in our house.\\"}, \\"13\\": {\\"answer\\": \\"Yep\\"}, \\"14\\": {\\"answer\\": \\"Purepet dry kitten food\\"}, \\"15\\": {\\"answer\\": \\"Yep\\"}, \\"16\\": {\\"answer\\": \\"Litter trained\\"}, \\"17\\": {\\"answer\\": \\"Independent \\"}, \\"18\\": {\\"answer\\": \\"Nope\\"}}"		t	\N
179		2023-01-21 17:36:07.163787+00	\N	f	\N	131	"{\\"5\\": {\\"answer\\": \\"Cat\\"}, \\"6\\": {\\"answer\\": \\"Giselle \\"}, \\"7\\": {\\"answer\\": \\"24\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"She's the calmest ever cat. Super friendly and gets along with everyone. \\"}, \\"13\\": {\\"answer\\": \\"Yes\\"}, \\"14\\": {\\"answer\\": \\"Whiskas wet cat food\\"}, \\"15\\": {\\"answer\\": \\"Yes\\"}, \\"16\\": {\\"answer\\": \\"Yes\\"}, \\"17\\": {\\"answer\\": \\"Independent \\"}, \\"18\\": {\\"answer\\": \\"No\\"}}"		t	\N
178		2023-01-21 17:14:25.702527+00	\N	f	\N	144	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"panda\\"}, \\"7\\": {\\"answer\\": \\"5\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"he is indie puppy, very friendly and active\\"}, \\"13\\": {\\"answer\\": \\"yes\\"}, \\"14\\": {\\"answer\\": \\"dry food, chicken rice, egg rice, curd rice \\"}, \\"15\\": {\\"answer\\": \\"yes\\"}, \\"16\\": {\\"answer\\": \\"yes\\"}, \\"17\\": {\\"answer\\": \\"dependent \\"}, \\"18\\": {\\"answer\\": \\"no\\"}}"		f	\N
181		2023-01-22 17:54:08.656463+00	\N	f	\N	146	"{\\"5\\": {\\"answer\\": \\"Cat\\"}, \\"6\\": {\\"answer\\": \\"ammu\\"}, \\"7\\": {\\"answer\\": \\"1year 4months\\"}, \\"9\\": {\\"answer\\": \\"Yes\\"}, \\"10\\": {\\"answer\\": \\"No\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"we have already 2 adult cats unable to maintain that's why we want give for adoption some one\\"}, \\"13\\": {\\"answer\\": \\"yes and also trained \\"}, \\"14\\": {\\"answer\\": \\"milk and pure pet kitten biscuits \\"}, \\"15\\": {\\"answer\\": \\"child friendly \\"}, \\"16\\": {\\"answer\\": \\"yes\\"}, \\"17\\": {\\"answer\\": \\"depending outdoor also\\"}, \\"18\\": {\\"answer\\": \\"no\\"}}"		f	\N
180		2023-01-22 15:16:54.49432+00	\N	f	\N	145	"{\\"5\\": {\\"answer\\": \\"Cat\\"}, \\"6\\": {\\"answer\\": \\"Bella and Toby\\"}, \\"7\\": {\\"answer\\": \\"7\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Mix breed born in my house I have adopted the mom\\"}, \\"13\\": {\\"answer\\": \\"Yes other cats\\"}, \\"14\\": {\\"answer\\": \\"Me o persian dry food and wet food\\"}, \\"15\\": {\\"answer\\": \\"No very shy. Will take time to adjust have not see much humans other than me, take time to trust\\"}, \\"16\\": {\\"answer\\": \\"Yes\\"}, \\"17\\": {\\"answer\\": \\"indoor outdoor\\"}, \\"18\\": {\\"answer\\": \\"Very playful but shy of humans at the same time, will take time to adjust and trust \\"}}"		f	\N
182		2023-01-28 06:33:54.587653+00	\N	f	\N	149	"{\\"5\\": {\\"answer\\": \\"Cat\\"}, \\"6\\": {\\"answer\\": \\"Coco \\"}, \\"7\\": {\\"answer\\": \\"11\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"He is very calm boy \\"}, \\"13\\": {\\"answer\\": \\"He is friendly with Rabbit, we don't know he is friendly with dogs. Because we're the third owner.\\"}, \\"14\\": {\\"answer\\": \\"Meo and treats\\"}, \\"15\\": {\\"answer\\": \\"Yeah he is\\"}, \\"16\\": {\\"answer\\": \\"Litter trained\\"}, \\"17\\": {\\"answer\\": \\"Dependent\\"}, \\"18\\": {\\"answer\\": \\"No\\"}}"		f	\N
176		2023-01-21 16:49:31.320984+00	\N	f	\N	131	"{\\"5\\": {\\"answer\\": \\"Cat\\"}, \\"6\\": {\\"answer\\": \\"Calypso\\"}, \\"7\\": {\\"answer\\": \\"3\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"No\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"The mama gave birth to a litter in our house.\\"}, \\"13\\": {\\"answer\\": \\"Yep\\"}, \\"14\\": {\\"answer\\": \\"Purepet dry kitten food\\"}, \\"15\\": {\\"answer\\": \\"Yes\\"}, \\"16\\": {\\"answer\\": \\"Litter trained\\"}, \\"17\\": {\\"answer\\": \\"Independent \\"}, \\"18\\": {\\"answer\\": \\"No\\"}}"		t	\N
183		2023-02-02 07:09:52.45879+00	\N	f	\N	152	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"miracle \\"}, \\"7\\": {\\"answer\\": \\"3\\"}, \\"9\\": {\\"answer\\": \\"Yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"abandoned pup with anxiety issues was left on road after accident, was in paid foster \\"}, \\"13\\": {\\"answer\\": \\"yes\\"}, \\"14\\": {\\"answer\\": \\"chicken rice\\"}, \\"15\\": {\\"answer\\": \\"stranger and child friendly. kitten no , dogs she is fine\\"}, \\"16\\": {\\"answer\\": \\"no\\"}, \\"17\\": {\\"answer\\": \\"dependent \\"}, \\"18\\": {\\"answer\\": \\"separation anxiety can't be a stray panicked on the road alone\\"}}"		f	\N
184		2023-02-04 02:49:02.707941+00	\N	f	\N	160	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"Eva\\"}, \\"7\\": {\\"answer\\": \\"3\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"The puppy was on street and attacked by adult dogs. Brought to hospital and treatment given. \\"}, \\"13\\": {\\"answer\\": \\"Yes\\"}, \\"14\\": {\\"answer\\": \\"Chicken and rice, beef, Non veg\\"}, \\"15\\": {\\"answer\\": \\"Yes\\"}, \\"16\\": {\\"answer\\": \\"Yes\\"}, \\"17\\": {\\"answer\\": \\"In beginning dependent\\"}, \\"18\\": {\\"answer\\": \\"It's very friendly and active\\"}}"		f	\N
185		2023-02-15 15:52:06.11282+00	\N	f	\N	176	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"pepper\\"}, \\"7\\": {\\"answer\\": \\"35\\"}, \\"9\\": {\\"answer\\": \\"Yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"nonetheless \\"}, \\"13\\": {\\"answer\\": \\"none \\"}, \\"14\\": {\\"answer\\": \\"none\\"}, \\"15\\": {\\"answer\\": \\"no\\"}, \\"16\\": {\\"answer\\": \\"yes\\"}, \\"17\\": {\\"answer\\": \\"yes\\"}, \\"18\\": {\\"answer\\": \\"ok\\"}}"		f	\N
186		2023-02-15 18:22:41.692664+00	\N	f	\N	177	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"Snoopy, Brownie, Julie , Max ,Tintu Meeku, Cheeru\\"}, \\"7\\": {\\"answer\\": \\"96 ,95 ,91 , 96 , 108 , 4\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"They are all rescued and adopt by me as they found their place in my ♥ Heart\\"}, \\"13\\": {\\"answer\\": \\"yes\\"}, \\"14\\": {\\"answer\\": \\"chicken rice & dry dog food\\"}, \\"15\\": {\\"answer\\": \\"yes\\"}, \\"16\\": {\\"answer\\": \\"no\\"}, \\"17\\": {\\"answer\\": \\"both\\"}, \\"18\\": {\\"answer\\": \\"No\\"}}"		f	\N
187		2023-02-18 04:44:43.674415+00	\N	f	\N	179	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"riva\\"}, \\"7\\": {\\"answer\\": \\"1.5\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"They are born on a very bz street, where people are not friendly,they are all in a dry drain\\"}, \\"13\\": {\\"answer\\": \\"yes absolutely \\"}, \\"14\\": {\\"answer\\": \\"she eats almost everything \\"}, \\"15\\": {\\"answer\\": \\"yes\\"}, \\"16\\": {\\"answer\\": \\"still very young \\"}, \\"17\\": {\\"answer\\": \\"for now dependent, as she is very young\\"}, \\"18\\": {\\"answer\\": \\"nothing \\"}}"		f	\N
188		2023-02-19 06:18:15.29349+00	\N	f	\N	183	"{\\"5\\": {\\"answer\\": \\"Cat\\"}, \\"6\\": {\\"answer\\": \\"no name\\"}, \\"7\\": {\\"answer\\": \\"1\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"No\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"2 days back it was rescued from road side\\"}, \\"13\\": {\\"answer\\": \\"it's 1 month old\\"}, \\"14\\": {\\"answer\\": \\"1 month old.. don't know\\"}, \\"15\\": {\\"answer\\": \\"don't know\\"}, \\"16\\": {\\"answer\\": \\"it's one month old\\"}, \\"17\\": {\\"answer\\": \\"don't know\\"}, \\"18\\": {\\"answer\\": \\"nothing.. very calm, scared\\"}}"		f	\N
189		2023-02-19 08:32:46.641056+00	\N	f	\N	184	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"Coco\\"}, \\"7\\": {\\"answer\\": \\"1.5\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Coco is a very naughty and cheerful puppy \\"}, \\"13\\": {\\"answer\\": \\"yes\\"}, \\"14\\": {\\"answer\\": \\"she loves boiled eggs and her puppy food \\"}, \\"15\\": {\\"answer\\": \\"yes\\"}, \\"16\\": {\\"answer\\": \\"no\\"}, \\"17\\": {\\"answer\\": \\"not sure \\"}, \\"18\\": {\\"answer\\": \\"She is very friendly and loving \\"}}"		f	\N
190		2023-02-19 08:38:20.801476+00	\N	f	\N	184	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"Cola\\"}, \\"7\\": {\\"answer\\": \\"1.5\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Cola is a very friendly and naughty puppy \\"}, \\"13\\": {\\"answer\\": \\"yes\\"}, \\"14\\": {\\"answer\\": \\"he love eating boiled eggs and curd rice \\"}, \\"15\\": {\\"answer\\": \\"yes\\"}, \\"16\\": {\\"answer\\": \\"no\\"}, \\"17\\": {\\"answer\\": \\"dependent \\"}, \\"18\\": {\\"answer\\": \\"Cola will be the best addition to a family. He is very friendly and cheerful.\\"}}"		f	\N
191		2023-02-19 08:39:05.756749+00	\N	f	\N	184	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"Cola\\"}, \\"7\\": {\\"answer\\": \\"1.5\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Cola is a very friendly and naughty puppy \\"}, \\"13\\": {\\"answer\\": \\"yes\\"}, \\"14\\": {\\"answer\\": \\"he love eating boiled eggs and curd rice \\"}, \\"15\\": {\\"answer\\": \\"yes\\"}, \\"16\\": {\\"answer\\": \\"no\\"}, \\"17\\": {\\"answer\\": \\"dependent \\"}, \\"18\\": {\\"answer\\": \\"Cola will be the best addition to a family. He is very friendly and cheerful.\\"}}"		f	\N
192		2023-02-19 12:37:10.1703+00	\N	f	\N	185	"{\\"5\\": {\\"answer\\": \\"Cat\\"}, \\"6\\": {\\"answer\\": \\"Bittu\\"}, \\"7\\": {\\"answer\\": \\"3\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"These cuties were rescued in November as their mother died in an accident.\\"}, \\"13\\": {\\"answer\\": \\"Not known\\"}, \\"14\\": {\\"answer\\": \\"Whiskas dry food\\"}, \\"15\\": {\\"answer\\": \\"Yes\\"}, \\"16\\": {\\"answer\\": \\"It is litter trained\\"}, \\"17\\": {\\"answer\\": \\"Dependent\\"}, \\"18\\": {\\"answer\\": \\"They are very anxious to be seperated from each other. That is main reason to look for a paired adop\\"}}"		f	\N
193		2023-02-24 14:44:36.077508+00	\N	f	\N	191	"{\\"5\\": {\\"answer\\": \\"Cat\\"}, \\"6\\": {\\"answer\\": \\".\\"}, \\"7\\": {\\"answer\\": \\" 0\\"}, \\"9\\": {\\"answer\\": \\"Yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"hbb\\"}, \\"13\\": {\\"answer\\": \\"n.\\"}, \\"14\\": {\\"answer\\": \\".\\"}, \\"15\\": {\\"answer\\": \\"b\\"}, \\"16\\": {\\"answer\\": \\"n\\"}, \\"17\\": {\\"answer\\": \\"m.\\"}, \\"18\\": {\\"answer\\": \\"..\\"}}"		f	\N
194		2023-03-25 10:47:07.298284+00	\N	f	\N	213	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"Caesar\\"}, \\"7\\": {\\"answer\\": \\"10\\"}, \\"9\\": {\\"answer\\": \\"Yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"he is a healthy pup\\"}, \\"13\\": {\\"answer\\": \\"yes\\"}, \\"14\\": {\\"answer\\": \\"carrot, and leafy veggies\\"}, \\"15\\": {\\"answer\\": \\"yes\\"}, \\"16\\": {\\"answer\\": \\"partially\\"}, \\"17\\": {\\"answer\\": \\"no\\"}, \\"18\\": {\\"answer\\": \\"nope\\"}}"		f	\N
195		2023-03-29 17:22:01.277755+00	\N	f	\N	216	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"lucky\\"}, \\"7\\": {\\"answer\\": \\"28\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"two years old, two pets\\"}, \\"13\\": {\\"answer\\": \\"no\\"}, \\"14\\": {\\"answer\\": \\"chicken \\"}, \\"15\\": {\\"answer\\": \\"no\\"}, \\"16\\": {\\"answer\\": \\"yes\\"}, \\"17\\": {\\"answer\\": \\"dependent\\"}, \\"18\\": {\\"answer\\": \\"one is introvert, other is extrovert \\"}}"		f	\N
196		2023-04-02 04:14:04.799087+00	\N	f	\N	179	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"vanilla\\"}, \\"7\\": {\\"answer\\": \\"2.5\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Vanilla is looking for home since a month, she is an active puppy,who loves to explore and play\\"}, \\"13\\": {\\"answer\\": \\"yes\\"}, \\"14\\": {\\"answer\\": \\"chicken rice, curd rice, royal canin, pedigree \\"}, \\"15\\": {\\"answer\\": \\"yes\\"}, \\"16\\": {\\"answer\\": \\"yes\\"}, \\"17\\": {\\"answer\\": \\"she is too young to be independent \\"}, \\"18\\": {\\"answer\\": \\"none, jst she is very active \\"}}"		f	\N
197		2023-04-02 04:21:06.327695+00	\N	f	\N	179	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"vanilla\\"}, \\"7\\": {\\"answer\\": \\"2.5\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Vanilla is looking for home since a month, she is an active puppy,who loves to explore and play\\"}, \\"13\\": {\\"answer\\": \\"yes\\"}, \\"14\\": {\\"answer\\": \\"chicken rice, curd rice, royal canin, pedigree \\"}, \\"15\\": {\\"answer\\": \\"yes\\"}, \\"16\\": {\\"answer\\": \\"yes\\"}, \\"17\\": {\\"answer\\": \\"she is too young to be independent \\"}, \\"18\\": {\\"answer\\": \\"none, jst she is very active \\"}}"		f	\N
198		2023-04-06 13:35:23.218373+00	\N	f	\N	223	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"chow\\"}, \\"7\\": {\\"answer\\": \\"6\\"}, \\"9\\": {\\"answer\\": \\"Yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"nothing \\"}, \\"13\\": {\\"answer\\": \\"yes\\"}, \\"14\\": {\\"answer\\": \\"chicken \\"}, \\"15\\": {\\"answer\\": \\"child friendly \\"}, \\"16\\": {\\"answer\\": \\"yes\\"}, \\"17\\": {\\"answer\\": \\"dependent \\"}, \\"18\\": {\\"answer\\": \\"no\\"}}"		f	\N
199		2023-04-20 10:38:31.196922+00	\N	f	\N	240	"{\\"5\\": {\\"answer\\": \\"Cat\\"}, \\"6\\": {\\"answer\\": \\"Whiskey\\"}, \\"7\\": {\\"answer\\": \\"12\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Rescued when he was 3 months old, Whiskey has been returned twice for no fault of his.\\"}, \\"13\\": {\\"answer\\": \\"He's scared of other cats and dogs. \\"}, \\"14\\": {\\"answer\\": \\"Royal Canin wet food\\"}, \\"15\\": {\\"answer\\": \\"Extremely friendly and social\\"}, \\"16\\": {\\"answer\\": \\"Yes\\"}, \\"17\\": {\\"answer\\": \\"Dependent \\"}, \\"18\\": {\\"answer\\": \\"Has a lot of energy and needs adequate play time. Plays a bit rough.\\"}}"		f	\N
200		2023-05-05 08:03:42.606365+00	\N	f	\N	244	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"oreo and snow\\"}, \\"7\\": {\\"answer\\": \\"24\\"}, \\"9\\": {\\"answer\\": \\"Yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"they are very naughty \\"}, \\"13\\": {\\"answer\\": \\"sometimes..depend on there mood\\"}, \\"14\\": {\\"answer\\": \\"chicken \\"}, \\"15\\": {\\"answer\\": \\"yes\\"}, \\"16\\": {\\"answer\\": \\"yes\\"}, \\"17\\": {\\"answer\\": \\"dependent \\"}, \\"18\\": {\\"answer\\": \\"no\\"}}"		f	\N
201		2023-05-13 07:20:57.158052+00	\N	f	\N	247	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"Danger\\"}, \\"7\\": {\\"answer\\": \\"101\\"}, \\"9\\": {\\"answer\\": \\"Yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"lovely dog\\"}, \\"13\\": {\\"answer\\": \\"yes\\"}, \\"14\\": {\\"answer\\": \\"chicken \\"}, \\"15\\": {\\"answer\\": \\"No\\"}, \\"16\\": {\\"answer\\": \\"no\\"}, \\"17\\": {\\"answer\\": \\"depends on parents \\"}, \\"18\\": {\\"answer\\": \\"no\\"}}"		f	\N
202		2023-05-19 15:24:36.399974+00	\N	f	\N	249	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"Bella\\"}, \\"7\\": {\\"answer\\": \\"24\\"}, \\"9\\": {\\"answer\\": \\"Yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"very well trained and obident \\"}, \\"13\\": {\\"answer\\": \\"yes\\"}, \\"14\\": {\\"answer\\": \\"Egg\\"}, \\"15\\": {\\"answer\\": \\"Yes\\"}, \\"16\\": {\\"answer\\": \\"yes\\"}, \\"17\\": {\\"answer\\": \\"no\\"}, \\"18\\": {\\"answer\\": \\"like to run if unleashed\\"}}"		f	\N
203		2023-05-29 21:46:51.48241+00	\N	f	\N	253	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"Kuttu\\"}, \\"7\\": {\\"answer\\": \\"31\\"}, \\"9\\": {\\"answer\\": \\"Yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Cute and Sweet \\"}, \\"13\\": {\\"answer\\": \\"yes\\"}, \\"14\\": {\\"answer\\": \\"chicken brothel\\"}, \\"15\\": {\\"answer\\": \\"kind off\\"}, \\"16\\": {\\"answer\\": \\"yes\\"}, \\"17\\": {\\"answer\\": \\"dependent\\"}, \\"18\\": {\\"answer\\": \\"no\\"}}"		f	\N
204		2023-06-03 12:24:21.933853+00	\N	f	\N	256	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"Maya\\"}, \\"7\\": {\\"answer\\": \\"14\\"}, \\"9\\": {\\"answer\\": \\"Yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Maya, a sweet lill GSD daughter came into our lives about an year ago. loves to go out on mopeds.\\"}, \\"13\\": {\\"answer\\": \\"yes. absolutely friendly\\"}, \\"14\\": {\\"answer\\": \\"Chicken, rice and dried fish\\"}, \\"15\\": {\\"answer\\": \\"yes. children friendly and loves to play with them. strangers are a pure excitement for her.\\"}, \\"16\\": {\\"answer\\": \\"yes. As a homely sweet dog. pee-potty trained.\\"}, \\"17\\": {\\"answer\\": \\"dependent on parents.\\"}, \\"18\\": {\\"answer\\": \\"gets excited to be petted by strangers. she has some psychological aversion over stray dogs.\\"}}"		f	\N
205		2023-06-14 04:43:58.906337+00	\N	f	\N	263	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"Aura\\"}, \\"7\\": {\\"answer\\": \\"24\\"}, \\"9\\": {\\"answer\\": \\"Yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Happy Dog\\"}, \\"13\\": {\\"answer\\": \\"Yes\\"}, \\"14\\": {\\"answer\\": \\"chicken\\"}, \\"15\\": {\\"answer\\": \\"Yes\\"}, \\"16\\": {\\"answer\\": \\"Yes\\"}, \\"17\\": {\\"answer\\": \\"Dependent\\"}, \\"18\\": {\\"answer\\": \\"if he sees Dupatta or any flying things he tries to catch\\"}}"		f	\N
206		2023-06-23 11:39:02.837435+00	\N	f	\N	270	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"Goldie\\"}, \\"7\\": {\\"answer\\": \\"7\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"golden retriever \\"}, \\"13\\": {\\"answer\\": \\"yes\\"}, \\"14\\": {\\"answer\\": \\"chicken \\"}, \\"15\\": {\\"answer\\": \\"yes\\"}, \\"16\\": {\\"answer\\": \\"yes\\"}, \\"17\\": {\\"answer\\": \\"yes\\"}, \\"18\\": {\\"answer\\": \\"no\\"}}"		f	\N
208		2023-07-08 15:48:30.853755+00	\N	f	\N	277	"{\\"5\\": {\\"answer\\": \\"Cat\\"}, \\"6\\": {\\"answer\\": \\"Miss Spicy Pepper \\"}, \\"7\\": {\\"answer\\": \\"3\\"}, \\"9\\": {\\"answer\\": \\"Yes\\"}, \\"10\\": {\\"answer\\": \\"No\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Pepper is a rescued kitten. I rescued her 2 months back. Very playful and active kitten \\"}, \\"13\\": {\\"answer\\": \\"Yes. She socializes well with other cats. \\"}, \\"14\\": {\\"answer\\": \\"Me-O Kitten Dry (Persian) & Wet (Tuna) Food\\"}, \\"15\\": {\\"answer\\": \\"She will take about a week's time to adjust. But once she does, she'll own your house & your hearts💕\\"}, \\"16\\": {\\"answer\\": \\"Litter trained. Yes\\"}, \\"17\\": {\\"answer\\": \\"Cats should be kept indoors. Always. \\"}, \\"18\\": {\\"answer\\": \\"Just needs time to adjust in her new home. Might need 5-6 days and lots of love and care. \\"}}"		f	\N
209		2023-07-11 06:07:49.766869+00	\N	f	\N	278	"{\\"5\\": {\\"answer\\": \\"Cat\\"}, \\"6\\": {\\"answer\\": \\"Madhurima\\"}, \\"7\\": {\\"answer\\": \\"2\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Very cute kittens available for adoption\\"}, \\"13\\": {\\"answer\\": \\"Yes! \\"}, \\"14\\": {\\"answer\\": \\"Chicken\\"}, \\"15\\": {\\"answer\\": \\"Yes\\"}, \\"16\\": {\\"answer\\": \\"Yes\\"}, \\"17\\": {\\"answer\\": \\"Independent\\"}, \\"18\\": {\\"answer\\": \\"None\\"}}"		t	\N
211		2023-07-13 09:00:44.054741+00	\N	f	\N	278	"{\\"5\\": {\\"answer\\": \\"Cat\\"}, \\"6\\": {\\"answer\\": \\"Sunil\\"}, \\"7\\": {\\"answer\\": \\"2\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"No\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Rescued kittens. Very friendly\\"}, \\"13\\": {\\"answer\\": \\"Not sure. \\"}, \\"14\\": {\\"answer\\": \\"Butter milk and sea food\\"}, \\"15\\": {\\"answer\\": \\"Not sure\\"}, \\"16\\": {\\"answer\\": \\"No\\"}, \\"17\\": {\\"answer\\": \\"Highly indoor oriented pet\\"}, \\"18\\": {\\"answer\\": \\"Very calm and friendly, energetic and clean\\"}}"		t	\N
213		2023-07-15 06:22:14.179687+00	\N	f	\N	284	"{\\"5\\": {\\"answer\\": \\"Cat\\"}, \\"6\\": {\\"answer\\": \\"Leo\\"}, \\"7\\": {\\"answer\\": \\"10\\"}, \\"9\\": {\\"answer\\": \\"Yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Leo is 🥰😍male kitten, he loves food and cuddling. He is friendly with other cats and very playful.\\"}, \\"13\\": {\\"answer\\": \\"Absolutely, he loves playing with others. he is not good in fighting for territory and gets scared.\\"}, \\"14\\": {\\"answer\\": \\"Meow (wet and dry), sheeba, treat, some rice too \\"}, \\"15\\": {\\"answer\\": \\"He will take some time to come around, initially he gets scared but loves talking a lot to everyone \\"}, \\"16\\": {\\"answer\\": \\"yes\\"}, \\"17\\": {\\"answer\\": \\"Didn't take him outside, he gets scared with new\\"}, \\"18\\": {\\"answer\\": \\"He is an adorable kitten, he loves to eat/taste what we are eating. he sleeps next to us all d time\\"}}"		f	\N
214		2023-07-15 06:39:19.437219+00	\N	f	\N	284	"{\\"5\\": {\\"answer\\": \\"Cat\\"}, \\"6\\": {\\"answer\\": \\"Ichigo\\"}, \\"7\\": {\\"answer\\": \\"32\\"}, \\"9\\": {\\"answer\\": \\"Yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Ichigo is a fluffy mixed breed rescued cat, she is adorable and cuddly cat who loves to play fetch.\\"}, \\"13\\": {\\"answer\\": \\"Yes, she is not too cuddly with other cats but preferably a smaller  kitten will be good for playing\\"}, \\"14\\": {\\"answer\\": \\"Sheeba, meow dry food. some roti pieces, treats \\"}, \\"15\\": {\\"answer\\": \\"No, she is scared with new people/strangers.\\"}, \\"16\\": {\\"answer\\": \\"Yes\\"}, \\"17\\": {\\"answer\\": \\"She has not been outdoor, so no. \\"}, \\"18\\": {\\"answer\\": \\"Ichigo is a cat that i rescued 2 yrs back, past few months d other older cat is traumatizing her so \\"}}"		f	\N
215		2023-07-15 06:40:59.486129+00	\N	f	\N	284	"{\\"5\\": {\\"answer\\": \\"Cat\\"}, \\"6\\": {\\"answer\\": \\"Ichigo\\"}, \\"7\\": {\\"answer\\": \\"32\\"}, \\"9\\": {\\"answer\\": \\"Yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Ichigo is a fluffy mixed breed rescued cat, she is adorable and cuddly cat who loves to play fetch.\\"}, \\"13\\": {\\"answer\\": \\"Yes, she is not too cuddly with other cats but preferably a smaller  kitten will be good for playing\\"}, \\"14\\": {\\"answer\\": \\"Sheeba, meow dry food. some roti pieces, treats \\"}, \\"15\\": {\\"answer\\": \\"No, she is scared with new people/strangers.\\"}, \\"16\\": {\\"answer\\": \\"Yes\\"}, \\"17\\": {\\"answer\\": \\"She has not been outdoor, so no. \\"}, \\"18\\": {\\"answer\\": \\"Ichigo is a cat that i rescued 2 yrs back, past few months d other older cat is traumatizing her so \\"}}"		f	\N
216		2023-07-15 15:55:09.005919+00	\N	f	\N	285	"{\\"5\\": {\\"answer\\": \\"Cat\\"}, \\"6\\": {\\"answer\\": \\"Badshah And Begum\\"}, \\"7\\": {\\"answer\\": \\"2\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"No\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Rescuer from the Campus Road, these kittens are currently in foster care. They are extremely healthy\\"}, \\"13\\": {\\"answer\\": \\"yes\\"}, \\"14\\": {\\"answer\\": \\"sheba\\"}, \\"15\\": {\\"answer\\": \\"both\\"}, \\"16\\": {\\"answer\\": \\"yes\\"}, \\"17\\": {\\"answer\\": \\"Can not be kept outdoors. strictly indoors only\\"}, \\"18\\": {\\"answer\\": \\"Very human friendly. Can get adjusted with friendly dogs too.\\"}}"		f	\N
210		2023-07-12 07:10:53.104045+00	\N	f	\N	278	"{\\"5\\": {\\"answer\\": \\"Cat\\"}, \\"6\\": {\\"answer\\": \\"Soni\\"}, \\"7\\": {\\"answer\\": \\"2\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Amazing furball\\"}, \\"13\\": {\\"answer\\": \\"Very friendly\\"}, \\"14\\": {\\"answer\\": \\"Meo Persian Cat food, Boiled Chicken, Whiskas\\"}, \\"15\\": {\\"answer\\": \\"Yes! \\"}, \\"16\\": {\\"answer\\": \\"yes. litter trained and plays fetch\\"}, \\"17\\": {\\"answer\\": \\"Completely indoor furball\\"}, \\"18\\": {\\"answer\\": \\"Very calm and easy going girl\\"}}"		t	\N
217		2023-07-16 08:47:42.827227+00	\N	f	\N	286	"{\\"5\\": {\\"answer\\": \\"Cat\\"}, \\"6\\": {\\"answer\\": \\"Ronaldo \\"}, \\"7\\": {\\"answer\\": \\"2\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"No\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"I have 4 stray rescued  kittens up for adoption. They are around 7 weeks old and eat wet and dryfood\\"}, \\"13\\": {\\"answer\\": \\"The 4 kittens are friendly and playful\\"}, \\"14\\": {\\"answer\\": \\"MeO wet and dry food\\"}, \\"15\\": {\\"answer\\": \\"Not sure. They are too small\\"}, \\"16\\": {\\"answer\\": \\"Too small\\"}, \\"17\\": {\\"answer\\": \\"Cannot survive alone\\"}, \\"18\\": {\\"answer\\": \\"Loves to play with a ball and toys\\"}}"		f	\N
212		2023-07-13 09:04:51.727303+00	\N	f	\N	278	"{\\"5\\": {\\"answer\\": \\"Cat\\"}, \\"6\\": {\\"answer\\": \\"Kiwi\\"}, \\"7\\": {\\"answer\\": \\"2-3\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Found Kiwi when I was walking down the stairs outside my house. Very friendly and tried to climb me\\"}, \\"13\\": {\\"answer\\": \\"No\\"}, \\"14\\": {\\"answer\\": \\"Whiskas Dry Food\\"}, \\"15\\": {\\"answer\\": \\"Very friendly\\"}, \\"16\\": {\\"answer\\": \\"Potty Trained\\"}, \\"17\\": {\\"answer\\": \\"Independent and likes to explore\\"}, \\"18\\": {\\"answer\\": \\"Very playful and has a lot of energy. She also likes to be involved in everything that happens\\"}}"		t	\N
218		2023-07-16 08:56:56.5327+00	\N	f	\N	286	"{\\"5\\": {\\"answer\\": \\"Cat\\"}, \\"6\\": {\\"answer\\": \\"Ronaldo \\"}, \\"7\\": {\\"answer\\": \\"2\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"No\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"4 Stray kittens rescued.Mom to be neutered. looking for homes for all 4 babies. Age abt 7 weeks\\"}, \\"13\\": {\\"answer\\": \\"They are friendly and playful \\"}, \\"14\\": {\\"answer\\": \\"MeO wet and dry food \\"}, \\"15\\": {\\"answer\\": \\"Don't know \\"}, \\"16\\": {\\"answer\\": \\"Too young\\"}, \\"17\\": {\\"answer\\": \\"Completely dependent. Cannot survive outdoors\\"}, \\"18\\": {\\"answer\\": \\"Likes to play with balls and toys\\"}}"		f	\N
219		2023-07-16 09:00:57.777689+00	\N	f	\N	286	"{\\"5\\": {\\"answer\\": \\"Cat\\"}, \\"6\\": {\\"answer\\": \\"Messi\\"}, \\"7\\": {\\"answer\\": \\"2\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"No\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"4 Stray rescued kittens looking for homes. location Koramangala block 4\\"}, \\"13\\": {\\"answer\\": \\"They are friendly \\"}, \\"14\\": {\\"answer\\": \\"MeO wet and dry food \\"}, \\"15\\": {\\"answer\\": \\"They are friendly \\"}, \\"16\\": {\\"answer\\": \\"Too small\\"}, \\"17\\": {\\"answer\\": \\"Dependent, cannot survive outdoors \\"}, \\"18\\": {\\"answer\\": \\"playful \\"}}"		f	\N
220		2023-07-17 17:52:58.213832+00	\N	f	\N	286	"{\\"5\\": {\\"answer\\": \\"Cat\\"}, \\"6\\": {\\"answer\\": \\"Bullet\\"}, \\"7\\": {\\"answer\\": \\"2\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"No\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"\\n4 ADORABLE  PLAYFUL HEALTHY KITTENS. KORAMANGALA BLOCK 4, BANGALORE \\"}, \\"13\\": {\\"answer\\": \\"Don't know \\"}, \\"14\\": {\\"answer\\": \\"MeO wet and dry food \\"}, \\"15\\": {\\"answer\\": \\"They are friendly in general \\"}, \\"16\\": {\\"answer\\": \\"It's a cat not a dog\\"}, \\"17\\": {\\"answer\\": \\"Kittens cannot survive independently \\"}, \\"18\\": {\\"answer\\": \\"Playful and active \\"}}"		f	\N
221		2023-07-17 20:43:08.558924+00	\N	f	\N	290	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"Buzo\\"}, \\"7\\": {\\"answer\\": \\"26\\"}, \\"9\\": {\\"answer\\": \\"Yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"He is perfectly fine and well behaved \\"}, \\"13\\": {\\"answer\\": \\"He is human friendly but not with other animals \\"}, \\"14\\": {\\"answer\\": \\"Cabbage boiled \\"}, \\"15\\": {\\"answer\\": \\"yes\\"}, \\"16\\": {\\"answer\\": \\"yes\\"}, \\"17\\": {\\"answer\\": \\"yes\\"}, \\"18\\": {\\"answer\\": \\"don't touch if he disagree \\"}}"		f	\N
222		2023-07-22 11:02:50.494407+00	\N	f	\N	297	"{\\"5\\": {\\"answer\\": \\"Cat\\"}, \\"6\\": {\\"answer\\": \\"Nemo\\"}, \\"7\\": {\\"answer\\": \\"3\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"No\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Nemo was found by he was 45 days old then and very malnourished.he is litter trained and playful\\"}, \\"13\\": {\\"answer\\": \\"yes as it I have 3 rescue cats whom I have adopted and he has got along well with them\\"}, \\"14\\": {\\"answer\\": \\"boiled chicken, fish, packet food both wet and dry\\"}, \\"15\\": {\\"answer\\": \\"yes\\"}, \\"16\\": {\\"answer\\": \\"yes\\"}, \\"17\\": {\\"answer\\": \\"dependent on pet parents \\"}, \\"18\\": {\\"answer\\": \\"very playful, friendly and loves to see your mobile \\"}}"		f	\N
223		2023-07-27 05:00:44.112563+00	\N	f	\N	301	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"Pluto\\"}, \\"7\\": {\\"answer\\": \\"50\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"he is 5 years old\\"}, \\"13\\": {\\"answer\\": \\"yes\\"}, \\"14\\": {\\"answer\\": \\"Chicken \\"}, \\"15\\": {\\"answer\\": \\"yes\\"}, \\"16\\": {\\"answer\\": \\"yes\\"}, \\"17\\": {\\"answer\\": \\"independent \\"}, \\"18\\": {\\"answer\\": \\"very friendly \\"}}"		f	\N
224		2023-07-30 07:46:23.363912+00	\N	f	\N	303	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"bruno\\"}, \\"7\\": {\\"answer\\": \\"1.2\\"}, \\"9\\": {\\"answer\\": \\"Yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"he is very well behaved around people but growls when there is another dog\\"}, \\"13\\": {\\"answer\\": \\"kind of\\"}, \\"14\\": {\\"answer\\": \\"chicken\\"}, \\"15\\": {\\"answer\\": \\"yes\\"}, \\"16\\": {\\"answer\\": \\"yes\\"}, \\"17\\": {\\"answer\\": \\"both the ways he is fine\\"}, \\"18\\": {\\"answer\\": \\"no\\"}}"		f	\N
225		2023-08-07 11:23:23.962246+00	\N	f	\N	306	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"brunzo\\"}, \\"7\\": {\\"answer\\": \\"120\\"}, \\"9\\": {\\"answer\\": \\"Yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"I have a dog he's been with us from 10 years and is a family member \\"}, \\"13\\": {\\"answer\\": \\"yes\\"}, \\"14\\": {\\"answer\\": \\"pedigree \\"}, \\"15\\": {\\"answer\\": \\"yes\\"}, \\"16\\": {\\"answer\\": \\"yes\\"}, \\"17\\": {\\"answer\\": \\"independent \\"}, \\"18\\": {\\"answer\\": \\"no\\"}}"		f	\N
226		2023-08-13 05:18:17.331692+00	\N	f	\N	310	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"Brudo\\"}, \\"7\\": {\\"answer\\": \\"6\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Brudo/Ellie\\"}, \\"13\\": {\\"answer\\": \\"yes\\"}, \\"14\\": {\\"answer\\": \\"Chicken/Treats\\"}, \\"15\\": {\\"answer\\": \\"yes\\"}, \\"16\\": {\\"answer\\": \\"yes\\"}, \\"17\\": {\\"answer\\": \\"yes\\"}, \\"18\\": {\\"answer\\": \\"they are adorable \\"}}"		f	\N
227		2023-08-17 06:56:58.38444+00	\N	f	\N	314	"{\\"5\\": {\\"answer\\": \\"Cat\\"}, \\"6\\": {\\"answer\\": \\"Milli \\"}, \\"7\\": {\\"answer\\": \\"4\\"}, \\"9\\": {\\"answer\\": \\"Yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"very Affectionate and \\"}, \\"13\\": {\\"answer\\": \\"yes\\"}, \\"14\\": {\\"answer\\": \\"bellato\\"}, \\"15\\": {\\"answer\\": \\"yes\\"}, \\"16\\": {\\"answer\\": \\"no\\"}, \\"17\\": {\\"answer\\": \\"dependent \\"}, \\"18\\": {\\"answer\\": \\"gets excited to see you \\"}}"		f	\N
228		2023-08-19 01:35:10.564819+00	\N	f	\N	315	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"Tiger\\"}, \\"7\\": {\\"answer\\": \\"5\\"}, \\"9\\": {\\"answer\\": \\"Yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"early morning wakeup and having some milk after that Playing with me\\"}, \\"13\\": {\\"answer\\": \\"My kitty very friendly \\"}, \\"14\\": {\\"answer\\": \\"eggs\\"}, \\"15\\": {\\"answer\\": \\"yes\\"}, \\"16\\": {\\"answer\\": \\"not yet\\"}, \\"17\\": {\\"answer\\": \\"yes\\"}, \\"18\\": {\\"answer\\": \\"nothing \\"}}"		f	\N
229		2023-08-27 13:47:46.694514+00	\N	f	\N	317	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"Tony\\"}, \\"7\\": {\\"answer\\": \\"12\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"..\\"}, \\"13\\": {\\"answer\\": \\"yes\\"}, \\"14\\": {\\"answer\\": \\"Chicken \\"}, \\"15\\": {\\"answer\\": \\"..\\"}, \\"16\\": {\\"answer\\": \\"No\\"}, \\"17\\": {\\"answer\\": \\"Dependent \\"}, \\"18\\": {\\"answer\\": \\"..\\"}}"		f	\N
230		2023-09-06 03:05:40.064209+00	\N	f	\N	319	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"bacardi\\"}, \\"7\\": {\\"answer\\": \\"7\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"na\\"}, \\"13\\": {\\"answer\\": \\"yes\\"}, \\"14\\": {\\"answer\\": \\"drools\\"}, \\"15\\": {\\"answer\\": \\"yes\\"}, \\"16\\": {\\"answer\\": \\"no\\"}, \\"17\\": {\\"answer\\": \\"dependent\\"}, \\"18\\": {\\"answer\\": \\"no\\"}}"		f	\N
231	doggy	2023-11-19 14:15:46.424072+00	\N	f	\N	336	\N	videos/image.png	f	\N
233		2023-11-21 14:52:02.946917+00	\N	f	\N	341	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"kevin 123\\"}, \\"7\\": {\\"answer\\": \\"21\\"}, \\"9\\": {\\"answer\\": \\"Yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"asdddasdd.\\"}, \\"13\\": {\\"answer\\": \\"adasd\\"}, \\"14\\": {\\"answer\\": \\"dsdsdd\\"}, \\"15\\": {\\"answer\\": \\"sdsdsdsd\\"}, \\"16\\": {\\"answer\\": \\"sdsdsdd\\"}, \\"17\\": {\\"answer\\": \\"sdsdsd\\"}, \\"18\\": {\\"answer\\": \\"sdsdsddsd\\"}}"		f	\N
232		2023-11-19 14:22:20.600756+00	\N	f	\N	339	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"awdasda\\"}, \\"7\\": {\\"answer\\": \\"23\\"}, \\"9\\": {\\"answer\\": \\"Yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"adsasdadad\\"}, \\"13\\": {\\"answer\\": \\"asdasdadad\\"}, \\"14\\": {\\"answer\\": \\"asdadada\\"}, \\"15\\": {\\"answer\\": \\"asdasdasdad\\"}, \\"16\\": {\\"answer\\": \\"asdasdd\\"}, \\"17\\": {\\"answer\\": \\"asdasd\\"}, \\"18\\": {\\"answer\\": \\"asdasdaddadad\\"}}"		f	\N
234		2023-11-22 13:22:11.589953+00	\N	f	\N	342	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"sin’s pet\\"}, \\"7\\": {\\"answer\\": \\"23\\"}, \\"9\\": {\\"answer\\": \\"Yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"qwertyuioplkjhgfdsazxcvbnm\\"}, \\"13\\": {\\"answer\\": \\"qwEZrxtcyvubinjo\\"}, \\"14\\": {\\"answer\\": \\"sdfdfssd\\"}, \\"15\\": {\\"answer\\": \\"sdfsfsdf\\"}, \\"16\\": {\\"answer\\": \\"yes\\"}, \\"17\\": {\\"answer\\": \\"redsfdfsfs\\"}, \\"18\\": {\\"answer\\": \\"sdsd\\"}}"		f	\N
235		2023-11-22 15:39:37.27258+00	\N	f	\N	343	"{\\"5\\": {\\"answer\\": \\"Cat\\"}, \\"6\\": {\\"answer\\": \\"Jenny\\"}, \\"7\\": {\\"answer\\": \\"2\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"None\\"}, \\"13\\": {\\"answer\\": \\"yes\\"}, \\"14\\": {\\"answer\\": \\"Wet food\\"}, \\"15\\": {\\"answer\\": \\"yes\\"}, \\"16\\": {\\"answer\\": \\"yes\\"}, \\"17\\": {\\"answer\\": \\"no\\"}, \\"18\\": {\\"answer\\": \\"none\\"}}"		f	\N
236		2023-12-08 08:15:09.674059+00	\N	f	\N	351	"{\\"5\\": {\\"answer\\": \\"Dog\\"}, \\"6\\": {\\"answer\\": \\"whisky \\"}, \\"7\\": {\\"answer\\": \\"1.4\\"}, \\"9\\": {\\"answer\\": \\"Yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"friendly \\"}, \\"13\\": {\\"answer\\": \\"no\\"}, \\"14\\": {\\"answer\\": \\"chicken \\"}, \\"15\\": {\\"answer\\": \\"yes\\"}, \\"16\\": {\\"answer\\": \\"yes\\"}, \\"17\\": {\\"answer\\": \\"no\\"}, \\"18\\": {\\"answer\\": \\"very playful \\"}}"		f	\N
237		2023-12-22 02:01:27.192663+00	\N	f	\N	332	"{\\"5\\": {\\"answer\\": \\"Cat\\"}, \\"6\\": {\\"answer\\": \\"ra\\"}, \\"7\\": {\\"answer\\": \\"1\\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"ra\\"}, \\"13\\": {\\"answer\\": \\"ya\\"}, \\"14\\": {\\"answer\\": \\"ra\\"}, \\"15\\": {\\"answer\\": \\"ra\\"}, \\"16\\": {\\"answer\\": \\"ra\\"}, \\"17\\": {\\"answer\\": \\"ra\\"}, \\"18\\": {\\"answer\\": \\"ra\\"}}"		f	\N
\.


--
-- Data for Name: api_pet_photo; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_pet_photo (id, pet_id, petimage_id) FROM stdin;
325	148	320
326	148	321
327	148	322
328	149	323
329	149	324
330	149	325
331	150	328
332	150	329
333	150	326
334	150	327
335	151	330
336	151	331
337	151	332
338	151	333
339	152	336
340	152	337
341	152	334
342	152	335
343	153	338
344	153	339
345	153	340
346	153	341
347	154	344
348	154	345
349	154	342
350	154	343
351	155	346
352	155	347
353	155	348
354	156	349
355	156	350
356	156	351
357	157	352
358	157	353
359	157	354
360	158	355
361	158	356
362	158	357
363	158	358
364	159	360
365	159	361
366	159	362
367	159	359
368	160	363
369	160	364
370	160	365
371	161	368
372	161	369
373	161	366
374	161	367
375	162	370
376	162	371
377	162	372
378	162	373
379	163	376
380	163	374
381	163	375
382	164	377
383	164	378
384	164	379
385	164	380
386	165	384
387	165	381
388	165	382
389	165	383
390	166	385
391	166	386
392	166	387
393	166	388
394	167	392
395	167	389
396	167	390
397	167	391
398	168	393
399	168	394
400	168	395
401	168	396
402	169	397
403	169	398
404	169	399
405	170	400
406	170	401
407	170	402
408	170	403
409	171	404
410	171	405
411	171	406
412	171	407
413	172	408
414	172	409
415	172	410
416	172	411
417	173	412
418	173	413
419	173	414
420	174	416
421	174	417
422	174	415
423	175	418
424	175	419
425	175	420
426	176	421
427	176	422
428	176	423
429	177	424
430	177	425
431	177	426
432	177	427
433	178	428
434	178	429
435	178	430
436	179	432
437	179	433
438	179	431
439	180	434
440	180	435
441	180	436
442	180	437
443	181	440
444	181	441
445	181	438
446	181	439
447	182	442
448	182	443
449	182	444
450	182	445
451	183	448
452	183	449
453	183	446
454	183	447
455	184	450
456	184	451
457	184	452
458	185	453
459	185	454
460	185	455
461	186	456
462	186	457
463	186	458
464	186	459
465	187	460
466	187	461
467	187	462
468	187	463
469	188	464
470	188	465
471	188	466
472	189	467
473	189	468
474	189	469
475	189	470
476	190	472
477	190	473
478	190	471
479	191	474
480	191	475
481	191	476
482	192	480
483	192	477
484	192	478
485	192	479
486	193	481
487	193	482
488	193	483
489	194	484
490	194	485
491	194	486
492	195	488
493	195	489
494	195	487
495	196	490
496	196	491
497	196	492
498	197	493
499	197	494
500	197	495
501	198	496
502	198	497
503	198	498
504	198	499
505	199	500
506	199	501
507	199	502
508	199	503
509	200	504
510	200	505
511	200	506
512	201	507
513	201	508
514	201	509
515	202	512
516	202	510
517	202	511
518	203	513
519	203	514
520	203	515
521	204	516
522	204	517
523	204	518
524	204	519
525	205	520
526	205	521
527	205	522
528	206	523
529	206	524
530	206	525
531	206	526
536	208	531
537	208	532
538	208	533
539	208	534
540	209	536
541	209	537
542	209	538
543	209	535
544	210	539
545	210	540
546	210	541
547	211	544
548	211	545
549	211	542
550	211	543
551	212	546
552	212	547
553	212	548
554	212	549
555	213	552
556	213	553
557	213	550
558	213	551
559	214	554
560	214	555
561	214	556
562	214	557
563	215	560
564	215	561
565	215	558
566	215	559
567	216	562
568	216	563
569	216	564
570	216	565
571	217	568
572	217	566
573	217	567
574	218	569
575	218	570
576	218	571
577	218	572
578	219	576
579	219	573
580	219	574
581	219	575
582	220	577
583	220	578
584	220	579
585	221	580
586	221	581
587	221	582
588	221	583
589	222	584
590	222	585
591	222	586
592	222	587
593	223	588
594	223	589
595	223	590
596	223	591
597	224	592
598	224	593
599	224	594
600	224	595
601	225	596
602	225	597
603	225	598
604	226	600
605	226	601
606	226	599
607	227	602
608	227	603
609	227	604
610	228	608
611	228	605
612	228	606
613	228	607
614	229	609
615	229	610
616	229	611
617	229	612
618	230	616
619	230	613
620	230	614
621	230	615
622	231	617
623	231	618
624	231	619
625	232	620
626	232	621
627	232	622
628	233	624
629	233	625
630	233	623
631	234	626
632	234	627
633	234	628
634	235	629
635	235	630
636	235	631
637	236	632
638	236	633
639	236	634
640	237	635
641	237	636
642	237	637
\.


--
-- Data for Name: api_pet_swipes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_pet_swipes (id, pet_id, profile_id) FROM stdin;
249	152	138
250	152	142
252	151	142
253	150	142
254	148	142
255	162	142
256	161	142
257	160	142
258	158	142
259	157	142
260	156	142
261	159	142
263	171	142
264	170	142
265	172	142
266	169	142
267	156	138
269	148	138
270	172	138
271	155	138
278	165	142
280	164	142
295	156	151
296	159	151
297	158	151
298	157	151
299	161	151
300	156	155
301	149	155
302	151	155
303	156	157
304	153	157
305	153	164
306	158	164
307	157	164
308	156	164
310	155	164
311	154	164
312	150	164
313	152	164
314	151	164
315	166	158
316	157	165
317	156	165
318	161	165
319	157	167
320	153	167
321	157	169
322	172	158
323	171	158
324	167	162
325	178	158
326	184	156
327	174	156
328	173	156
329	159	164
335	153	171
336	155	171
337	154	171
338	164	171
339	163	171
340	158	172
341	157	172
342	156	172
343	153	172
344	155	172
345	154	172
346	150	172
347	152	172
348	166	172
349	165	172
350	151	174
351	184	172
352	183	172
353	178	172
354	172	172
355	171	172
356	170	172
357	169	172
358	168	172
359	167	172
360	164	172
361	183	176
362	178	176
363	172	176
364	170	176
365	178	173
366	172	173
367	171	173
368	149	156
369	186	156
370	185	156
371	185	179
372	178	179
373	170	179
374	169	179
375	168	179
376	165	179
377	166	179
379	164	179
380	162	179
381	186	164
382	187	179
383	153	179
384	154	179
385	150	179
386	152	179
387	187	156
388	179	183
389	181	183
390	177	183
391	176	183
392	167	183
393	166	183
394	164	183
395	163	183
396	162	183
397	155	173
398	191	179
399	189	156
400	166	187
401	165	187
402	164	187
403	163	187
404	162	187
405	190	179
407	189	179
409	167	164
410	187	190
411	184	190
412	178	190
413	171	190
414	170	190
415	169	190
416	168	190
417	192	190
418	182	190
419	191	172
420	163	172
421	162	172
422	161	172
423	160	172
424	159	172
425	187	191
426	186	191
427	167	191
428	166	191
429	164	191
430	185	193
431	150	191
432	152	191
433	168	194
436	151	172
452	186	195
454	186	172
455	185	172
473	180	201
474	181	201
475	179	201
476	177	201
477	176	201
478	175	201
486	186	205
487	185	205
488	184	205
489	183	205
490	178	205
491	172	205
492	171	205
493	170	205
494	189	207
495	187	207
496	186	207
497	170	207
498	168	207
499	167	207
500	169	207
501	166	207
502	165	207
503	164	207
504	162	207
505	190	208
506	185	208
507	184	208
508	187	209
509	178	209
510	185	211
511	184	211
512	183	211
513	178	211
514	185	213
515	184	213
516	183	213
517	178	213
518	195	220
519	185	221
520	184	221
521	171	221
522	167	221
523	186	226
524	185	226
525	184	226
526	183	226
527	178	226
528	172	226
529	171	226
530	170	226
531	169	226
532	168	226
533	189	228
534	187	228
535	185	228
536	184	228
537	183	228
538	178	228
539	172	228
540	171	228
541	170	228
542	169	228
543	168	228
544	167	228
545	187	230
546	166	230
547	198	234
548	197	234
549	196	234
550	195	234
551	194	234
552	191	234
553	190	234
554	189	234
555	187	234
556	186	234
557	185	234
558	184	234
559	183	234
560	178	234
561	172	234
562	185	236
563	184	236
564	183	236
565	178	236
566	172	236
567	171	236
568	170	236
569	169	236
570	168	236
571	198	164
572	195	164
573	194	164
579	198	239
580	197	239
581	196	239
582	195	239
584	167	243
586	198	246
587	195	246
590	199	246
591	201	246
592	153	246
593	202	246
596	182	246
602	201	198
603	200	198
604	169	198
605	202	164
606	152	198
608	151	198
609	150	198
610	202	255
611	202	256
612	201	256
613	200	256
614	198	256
615	195	256
616	194	256
617	191	256
618	190	256
619	189	256
620	197	256
621	196	256
622	187	256
623	186	256
624	184	256
625	168	256
626	167	256
627	166	256
628	160	256
629	203	246
634	204	263
635	203	267
636	202	267
637	195	267
638	187	267
639	169	267
640	165	267
641	205	268
642	204	268
643	204	270
644	201	274
645	159	198
646	206	277
647	204	277
648	205	277
652	206	270
653	194	282
654	191	282
655	209	283
656	208	283
657	193	283
658	192	283
659	188	283
660	196	283
661	195	283
662	194	283
663	191	283
665	186	266
666	206	289
667	205	289
668	204	289
669	203	289
670	202	289
671	201	289
672	200	289
673	198	289
674	197	289
675	196	289
676	195	289
677	194	289
678	191	289
679	190	289
680	189	289
681	187	289
682	186	289
683	185	289
684	184	289
685	183	289
686	221	295
687	206	295
688	205	295
689	204	295
690	203	295
691	202	295
692	201	295
693	200	295
694	198	295
695	195	295
696	194	295
697	191	295
698	190	295
699	189	295
700	197	295
701	196	295
702	187	295
703	186	295
704	185	295
705	184	295
706	206	301
707	205	301
708	204	301
709	203	301
710	202	301
711	201	301
712	200	301
713	198	301
714	197	301
715	196	301
716	195	301
717	223	303
719	221	303
720	206	303
721	205	303
722	204	303
723	203	303
724	202	303
725	201	303
726	200	303
727	198	303
728	197	303
729	196	303
730	195	303
731	194	303
732	191	303
733	190	303
734	189	303
735	187	303
736	186	303
737	224	305
738	223	305
739	175	309
740	195	314
741	194	314
742	191	314
743	190	314
744	189	314
745	226	246
746	224	246
747	205	246
753	225	246
755	206	246
760	223	246
766	228	327
767	229	328
768	226	328
769	225	328
770	224	328
771	223	328
772	206	328
773	203	328
774	195	328
781	202	328
782	198	328
783	197	328
785	229	314
\.


--
-- Data for Name: api_petimage; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_petimage (id, created_at, image) FROM stdin;
297	2023-01-11 15:35:03.407036+00	uploads/image_picker5463968269457157352.jpg
298	2023-01-11 15:35:03.569184+00	uploads/image_picker7174573320175347315.jpg
299	2023-01-11 15:35:03.691204+00	uploads/image_picker3449031533280333674.jpg
300	2023-01-11 15:35:03.790965+00	uploads/image_picker9219163361796368943.jpg
301	2023-01-14 16:03:36.790201+00	uploads/image_picker9173699204875316457.jpg
302	2023-01-14 16:03:37.073008+00	uploads/image_picker8737054746863639068.jpg
303	2023-01-14 16:03:37.155767+00	uploads/image_picker7171882595420377151.jpg
304	2023-01-14 16:03:37.234801+00	uploads/image_picker4669907553176364612.jpg
305	2023-01-14 16:04:31.920295+00	uploads/image_picker6441321512072884657.jpg
306	2023-01-14 16:04:32.005498+00	uploads/image_picker3785199485619376132.jpg
307	2023-01-14 16:04:32.045821+00	uploads/image_picker7095299816018969422.jpg
308	2023-01-14 16:07:52.963187+00	uploads/image_picker7009177558299890418.jpg
309	2023-01-14 16:07:53.058429+00	uploads/image_picker8925437284292864921.jpg
310	2023-01-14 16:07:53.134509+00	uploads/image_picker4666758966109040685.jpg
311	2023-01-14 16:17:44.594354+00	uploads/image_picker6645951254471606178.jpg
312	2023-01-14 16:17:44.74229+00	uploads/image_picker3437464160109265772.jpg
313	2023-01-14 16:17:44.791376+00	uploads/image_picker4936002327590213574.jpg
314	2023-01-14 16:29:54.223699+00	uploads/image_picker165052696767735278.jpg
315	2023-01-14 16:29:54.365633+00	uploads/image_picker9207179550615551519.jpg
316	2023-01-14 16:29:54.445287+00	uploads/image_picker5457076592394011039.jpg
317	2023-01-19 08:57:07.69506+00	uploads/image_picker233871242717078755.jpg
318	2023-01-19 08:57:07.810956+00	uploads/image_picker7957062983020749960.jpg
319	2023-01-19 08:57:07.853577+00	uploads/image_picker8586207853160089362.jpg
320	2023-01-20 05:58:57.093086+00	uploads/image_picker6989058734113343374.jpg
321	2023-01-20 05:58:57.253064+00	uploads/image_picker1316016046110193024.jpg
322	2023-01-20 05:58:57.346273+00	uploads/image_picker6756193921506597906.jpg
323	2023-01-20 10:20:18.003183+00	uploads/image_picker1942948614612549318.jpg
324	2023-01-20 10:20:18.159242+00	uploads/image_picker2133032039263124694.jpg
325	2023-01-20 10:20:18.281626+00	uploads/image_picker8372406855013907978.jpg
326	2023-01-20 10:32:41.453022+00	uploads/image_picker8805958197983365737.jpg
327	2023-01-20 10:32:41.58216+00	uploads/image_picker3120819614314766470.jpg
328	2023-01-20 10:32:41.626746+00	uploads/image_picker4675049919921945810.jpg
329	2023-01-20 10:32:41.692118+00	uploads/image_picker1850743090224667567.jpg
330	2023-01-20 10:33:53.238541+00	uploads/image_picker6601018967907467972.jpg
331	2023-01-20 10:33:53.441122+00	uploads/image_picker5116161674262848349.jpg
332	2023-01-20 10:33:53.485139+00	uploads/image_picker4969552663196413363.jpg
333	2023-01-20 10:33:53.564329+00	uploads/image_picker3228097638813099114.jpg
334	2023-01-20 10:43:34.838219+00	uploads/image_picker3282174650445247013.jpg
335	2023-01-20 10:43:35.000137+00	uploads/image_picker8578799370601880618.jpg
336	2023-01-20 10:43:35.106547+00	uploads/image_picker271168702769927926.jpg
337	2023-01-20 10:43:35.1474+00	uploads/image_picker4041519595840229851.jpg
338	2023-01-20 10:46:21.386465+00	uploads/image_picker706205325117512120.jpg
339	2023-01-20 10:46:21.519366+00	uploads/image_picker8451727305342499498.jpg
340	2023-01-20 10:46:21.602124+00	uploads/image_picker6723318007921761865.jpg
341	2023-01-20 10:46:21.6725+00	uploads/image_picker997610339332583840.jpg
342	2023-01-20 13:09:38.251823+00	uploads/image_picker1308923573707115593.jpg
343	2023-01-20 13:09:38.38154+00	uploads/image_picker6151969470607867071.jpg
344	2023-01-20 13:09:38.421842+00	uploads/image_picker8262346933068308411.jpg
345	2023-01-20 13:09:38.585714+00	uploads/image_picker7287746030148873067.jpg
346	2023-01-20 14:29:52.455926+00	uploads/image_picker6596152814194798386.jpg
347	2023-01-20 14:29:52.544463+00	uploads/image_picker1125631505469799220.jpg
348	2023-01-20 14:29:52.587583+00	uploads/image_picker2947853155762201395.jpg
349	2023-01-20 23:39:40.990649+00	uploads/image_picker2550974179425276318.jpg
350	2023-01-20 23:39:41.185306+00	uploads/image_picker2008304287180665909.jpg
351	2023-01-20 23:39:41.336297+00	uploads/image_picker6248900727790784502.jpg
352	2023-01-20 23:40:15.623085+00	uploads/image_picker2550974179425276318_UOh5CA9.jpg
353	2023-01-20 23:40:15.797753+00	uploads/image_picker2008304287180665909_ovRmRau.jpg
354	2023-01-20 23:40:15.929648+00	uploads/image_picker6248900727790784502_fF5Zguo.jpg
355	2023-01-20 23:49:08.295388+00	uploads/image_picker5741840320279906541.jpg
356	2023-01-20 23:49:08.40642+00	uploads/image_picker8388715880727481867.jpg
357	2023-01-20 23:49:08.496365+00	uploads/image_picker6756530222492962046.jpg
358	2023-01-20 23:49:08.599675+00	uploads/image_picker5237006672692739186.jpg
359	2023-01-20 23:49:31.105538+00	uploads/image_picker5741840320279906541_HrRxgIt.jpg
360	2023-01-20 23:49:31.315778+00	uploads/image_picker8388715880727481867_JkK4dGk.jpg
361	2023-01-20 23:49:31.454398+00	uploads/image_picker6756530222492962046_bl7VZBl.jpg
362	2023-01-20 23:49:31.599102+00	uploads/image_picker5237006672692739186_ibQGBEL.jpg
363	2023-01-21 07:53:54.182014+00	uploads/image_picker5084521063863778616.jpg
364	2023-01-21 07:53:54.323349+00	uploads/image_picker7591377479057726582.jpg
365	2023-01-21 07:53:54.44112+00	uploads/image_picker1891465412260816275.jpg
366	2023-01-21 07:56:57.618384+00	uploads/image_picker375221587896985336.jpg
367	2023-01-21 07:56:57.756008+00	uploads/image_picker6583415335992245856.jpg
368	2023-01-21 07:56:57.821116+00	uploads/image_picker2557123461551010476.jpg
369	2023-01-21 07:56:57.878943+00	uploads/image_picker2777591043709591336.jpg
370	2023-01-21 07:59:26.240096+00	uploads/image_picker4990027164669499540.jpg
371	2023-01-21 07:59:26.40309+00	uploads/image_picker6689693509917426304.jpg
372	2023-01-21 07:59:26.522532+00	uploads/image_picker2132200793705455294.jpg
373	2023-01-21 07:59:26.584221+00	uploads/image_picker952754692181200766.jpg
374	2023-01-21 08:04:22.642622+00	uploads/image_picker5627173304480224175.jpg
375	2023-01-21 08:04:22.805362+00	uploads/image_picker2471033634875364343.jpg
376	2023-01-21 08:04:22.935134+00	uploads/image_picker6546585313347228240.jpg
377	2023-01-21 08:06:52.943411+00	uploads/image_picker5023440049612916703.jpg
378	2023-01-21 08:06:53.078817+00	uploads/image_picker3116205269182022002.jpg
379	2023-01-21 08:06:53.178673+00	uploads/image_picker5336952716805583738.jpg
380	2023-01-21 08:06:53.284759+00	uploads/image_picker4763935609246995500.jpg
381	2023-01-21 08:10:42.637565+00	uploads/image_picker1419433404259090967.jpg
382	2023-01-21 08:10:42.76802+00	uploads/image_picker321571476188874848.jpg
383	2023-01-21 08:10:42.868979+00	uploads/image_picker326662427921040418.jpg
384	2023-01-21 08:10:42.961415+00	uploads/image_picker7884574826194450569.jpg
385	2023-01-21 08:17:00.893933+00	uploads/image_picker5146574515190383026.jpg
386	2023-01-21 08:17:01.060813+00	uploads/image_picker1114613795582532068.jpg
387	2023-01-21 08:17:01.132656+00	uploads/image_picker3212709675209198826.jpg
388	2023-01-21 08:17:01.265504+00	uploads/image_picker3938968600488043226.jpg
389	2023-01-21 08:21:01.562874+00	uploads/image_picker5662577934801928210.jpg
390	2023-01-21 08:21:01.735341+00	uploads/image_picker4212460817165583393.jpg
391	2023-01-21 08:21:01.817148+00	uploads/image_picker7693712297238572082.jpg
392	2023-01-21 08:21:01.931364+00	uploads/image_picker1107094069390269698.jpg
393	2023-01-21 08:25:01.629667+00	uploads/image_picker8207713376614599923.jpg
394	2023-01-21 08:25:01.771217+00	uploads/image_picker3981711917269276154.jpg
395	2023-01-21 08:25:01.891605+00	uploads/image_picker7181325410968592447.jpg
396	2023-01-21 08:25:01.964216+00	uploads/image_picker8363061445385447712.jpg
397	2023-01-21 08:48:27.904979+00	uploads/image_picker7567469414489126414.jpg
398	2023-01-21 08:48:28.077514+00	uploads/image_picker2143250129089292050.jpg
399	2023-01-21 08:48:28.210619+00	uploads/image_picker2214950064242562445.jpg
400	2023-01-21 08:52:23.374649+00	uploads/image_picker4191942119466498791.jpg
401	2023-01-21 08:52:23.513107+00	uploads/image_picker8025160557603098487.jpg
402	2023-01-21 08:52:23.640019+00	uploads/image_picker6293225823199613551.jpg
403	2023-01-21 08:52:23.769925+00	uploads/image_picker6436172566115172251.jpg
404	2023-01-21 08:54:26.024414+00	uploads/image_picker4182704605954542373.jpg
405	2023-01-21 08:54:26.16691+00	uploads/image_picker5766347652930622599.jpg
406	2023-01-21 08:54:26.292381+00	uploads/image_picker3495973775983532918.jpg
407	2023-01-21 08:54:26.399512+00	uploads/image_picker644886408611178658.jpg
408	2023-01-21 12:28:07.945697+00	uploads/image_picker255952510782526519.jpg
409	2023-01-21 12:28:08.09327+00	uploads/image_picker8728484481390797793.jpg
410	2023-01-21 12:28:08.214257+00	uploads/image_picker6162005192254435720.jpg
411	2023-01-21 12:28:08.304426+00	uploads/image_picker182166649630884186.jpg
412	2023-01-21 12:43:10.310827+00	uploads/image_picker8938164288823541948.jpg
413	2023-01-21 12:43:10.47863+00	uploads/image_picker7965524762483861516.jpg
414	2023-01-21 12:43:10.597787+00	uploads/image_picker684023405587984675.jpg
415	2023-01-21 16:43:21.967068+00	uploads/image_picker882410733873029190.jpg
416	2023-01-21 16:43:22.17088+00	uploads/image_picker5494261155256419284.jpg
417	2023-01-21 16:43:22.285431+00	uploads/image_picker718742825238137068.jpg
418	2023-01-21 16:46:20.199255+00	uploads/image_picker2261239606871101943.jpg
419	2023-01-21 16:46:20.376434+00	uploads/image_picker4638878920572312542.jpg
420	2023-01-21 16:46:20.489094+00	uploads/image_picker6839260748419305438.jpg
421	2023-01-21 16:49:31.323898+00	uploads/image_picker5803200170690737131.jpg
422	2023-01-21 16:49:31.49612+00	uploads/image_picker4097063608923600612.jpg
423	2023-01-21 16:49:31.63176+00	uploads/image_picker3524604712001336059.jpg
424	2023-01-21 16:53:11.733721+00	uploads/image_picker8690979737260796951.jpg
425	2023-01-21 16:53:11.95458+00	uploads/image_picker125566451214837531.jpg
426	2023-01-21 16:53:12.061952+00	uploads/image_picker6255955028893757523.jpg
427	2023-01-21 16:53:12.147967+00	uploads/image_picker1373591329893374132.jpg
428	2023-01-21 17:14:25.705474+00	uploads/image_picker5201455457502052320.jpg
429	2023-01-21 17:14:25.80856+00	uploads/image_picker3477238664747900140.jpg
430	2023-01-21 17:14:25.96191+00	uploads/image_picker3470754440670562019.jpg
431	2023-01-21 17:36:07.166629+00	uploads/image_picker7371025788669373310.jpg
432	2023-01-21 17:36:07.279252+00	uploads/image_picker1894983931430414275.jpg
433	2023-01-21 17:36:07.398156+00	uploads/image_picker8862103911242265515.jpg
434	2023-01-22 15:16:54.4973+00	uploads/image_picker2349829813085920020.jpg
435	2023-01-22 15:16:54.644578+00	uploads/image_picker3060036545034511042.jpg
436	2023-01-22 15:16:54.694793+00	uploads/image_picker2585114180185516687.jpg
437	2023-01-22 15:16:54.781105+00	uploads/image_picker1979382384330221214.jpg
438	2023-01-22 17:54:08.659378+00	uploads/image_picker916026663751678414.jpg
439	2023-01-22 17:54:08.785701+00	uploads/image_picker9145831603823091538.jpg
440	2023-01-22 17:54:08.876823+00	uploads/image_picker8522163622479146856.jpg
441	2023-01-22 17:54:08.988588+00	uploads/image_picker8375712240461483253.jpg
442	2023-01-28 06:33:54.590426+00	uploads/image_picker6351065091341295327.jpg
443	2023-01-28 06:33:54.736101+00	uploads/image_picker4632382562396650580.jpg
444	2023-01-28 06:33:54.81088+00	uploads/image_picker2901270469734960677.jpg
445	2023-01-28 06:33:54.915802+00	uploads/image_picker4227459976502650467.jpg
446	2023-02-02 07:09:52.461546+00	uploads/scaled_image_picker1924252931557831285.jpg
447	2023-02-02 07:09:52.648698+00	uploads/scaled_image_picker3037899009933430659.jpg
448	2023-02-02 07:09:52.737816+00	uploads/scaled_image_picker676618317859179359.jpg
449	2023-02-02 07:09:52.777282+00	uploads/scaled_image_picker9198918718289628670.jpg
450	2023-02-04 02:49:02.710485+00	uploads/scaled_image_picker3230228893837166707.jpg
451	2023-02-04 02:49:02.829885+00	uploads/scaled_image_picker7783165547792836985.jpg
452	2023-02-04 02:49:02.918185+00	uploads/scaled_image_picker4767784816627901936.jpg
453	2023-02-15 15:52:06.115266+00	uploads/scaled_image_picker5537189048741187449.jpg
454	2023-02-15 15:52:06.216556+00	uploads/scaled_image_picker8428625374241195559.jpg
455	2023-02-15 15:52:06.310652+00	uploads/scaled_image_picker931065726499947735.jpg
456	2023-02-15 18:22:41.695651+00	uploads/scaled_image_picker6517394450414807210.jpg
457	2023-02-15 18:22:41.861459+00	uploads/scaled_image_picker6585869925303640057.jpg
458	2023-02-15 18:22:41.957515+00	uploads/scaled_image_picker2730124166609036929.jpg
459	2023-02-15 18:22:42.007693+00	uploads/scaled_image_picker8511060251021999660.jpg
460	2023-02-18 04:44:43.677083+00	uploads/scaled_image_picker6570724328390931143.heic
461	2023-02-18 04:44:43.903689+00	uploads/scaled_image_picker7182070982244908080.jpg
462	2023-02-18 04:44:43.939747+00	uploads/scaled_image_picker1595034253566596837.jpg
463	2023-02-18 04:44:43.974313+00	uploads/scaled_image_picker9067439306131856182.jpg
464	2023-02-19 06:18:15.295935+00	uploads/scaled_image_picker7101087982797461159.jpg
465	2023-02-19 06:18:15.428796+00	uploads/scaled_image_picker8589638140703739982.jpg
466	2023-02-19 06:18:15.532363+00	uploads/scaled_image_picker385158833766319792.jpg
467	2023-02-19 08:32:46.643623+00	uploads/scaled_image_picker2644721840149337938.jpg
468	2023-02-19 08:32:46.765309+00	uploads/scaled_image_picker346961052602419891.jpg
469	2023-02-19 08:32:46.847608+00	uploads/scaled_image_picker7604516915683477791.jpg
470	2023-02-19 08:32:46.908361+00	uploads/scaled_image_picker3616432717077881068.jpg
471	2023-02-19 08:38:20.803975+00	uploads/scaled_image_picker657557202153645610.jpg
472	2023-02-19 08:38:20.888304+00	uploads/scaled_image_picker5135349321405361942.jpg
473	2023-02-19 08:38:20.945657+00	uploads/scaled_image_picker3452198498054363471.jpg
474	2023-02-19 08:39:05.759236+00	uploads/scaled_image_picker657557202153645610_DRdkPv3.jpg
475	2023-02-19 08:39:05.843557+00	uploads/scaled_image_picker5135349321405361942_7ySN2YO.jpg
476	2023-02-19 08:39:05.929658+00	uploads/scaled_image_picker3452198498054363471_l58KfEH.jpg
477	2023-02-19 12:37:10.17286+00	uploads/scaled_image_picker3441841607560265597.jpg
478	2023-02-19 12:37:10.333315+00	uploads/scaled_image_picker6147357082880265840.jpg
479	2023-02-19 12:37:10.449849+00	uploads/scaled_image_picker9153535680668197544.jpg
480	2023-02-19 12:37:10.549875+00	uploads/scaled_image_picker986270679025123463.jpg
481	2023-02-24 14:44:36.079998+00	uploads/scaled_image_picker395224430579590727.jpg
482	2023-02-24 14:44:36.259998+00	uploads/scaled_image_picker7000175181636763999.jpg
483	2023-02-24 14:44:36.360334+00	uploads/scaled_image_picker5638094181343739798.jpg
484	2023-03-25 10:47:07.301132+00	uploads/scaled_image_picker4988827064900856063.jpg
485	2023-03-25 10:47:07.411365+00	uploads/scaled_image_picker6811568541154476345.jpg
486	2023-03-25 10:47:07.494806+00	uploads/scaled_image_picker4256059008153149261.jpg
487	2023-03-29 17:22:01.280573+00	uploads/scaled_image_picker7092451291160518335.jpg
488	2023-03-29 17:22:01.4118+00	uploads/scaled_image_picker725971179595814646.jpg
489	2023-03-29 17:22:01.467888+00	uploads/scaled_image_picker8656705400782169559.jpg
490	2023-04-02 04:14:04.801747+00	uploads/scaled_image_picker473146574895835756.jpg
491	2023-04-02 04:14:04.903873+00	uploads/scaled_image_picker4735417449444213299.heic
492	2023-04-02 04:14:04.999481+00	uploads/scaled_image_picker5831641790074524491.heic
493	2023-04-02 04:21:06.330635+00	uploads/scaled_image_picker473146574895835756_xyjR5kU.jpg
494	2023-04-02 04:21:06.465848+00	uploads/scaled_image_picker4735417449444213299_cdoRsDu.heic
495	2023-04-02 04:21:06.595871+00	uploads/scaled_image_picker5831641790074524491_lGctd5Z.heic
496	2023-04-06 13:35:23.220881+00	uploads/scaled_image_picker7323319245573024829.jpg
497	2023-04-06 13:35:23.355116+00	uploads/scaled_image_picker2470054779321634380.jpg
498	2023-04-06 13:35:23.401563+00	uploads/scaled_image_picker8229181010023544042.jpg
499	2023-04-06 13:35:23.471876+00	uploads/scaled_image_picker1437992558042267648.jpg
500	2023-04-20 10:38:31.20039+00	uploads/scaled_image_picker5830148648354700002.jpg
501	2023-04-20 10:38:31.358028+00	uploads/scaled_image_picker8287977085564795907.jpg
502	2023-04-20 10:38:31.40702+00	uploads/scaled_image_picker2793294730701640543.jpg
503	2023-04-20 10:38:31.529205+00	uploads/scaled_image_picker2635717153532054797.jpg
504	2023-05-05 08:03:42.611372+00	uploads/scaled_image_picker5956850896595968843.jpg
505	2023-05-05 08:03:42.889023+00	uploads/scaled_image_picker8894006902342122364.heic
506	2023-05-05 08:03:42.935851+00	uploads/scaled_image_picker662032343202912659.jpg
507	2023-05-13 07:20:57.160604+00	uploads/scaled_image_picker3426136316589576283.jpg
508	2023-05-13 07:20:57.332243+00	uploads/scaled_image_picker612204457205876813.jpg
509	2023-05-13 07:20:57.436866+00	uploads/scaled_image_picker936015052055696077.jpg
510	2023-05-19 15:24:36.402628+00	uploads/scaled_image_picker5392933837593178730.jpg
511	2023-05-19 15:24:36.559386+00	uploads/scaled_image_picker2297016498043990681.jpg
512	2023-05-19 15:24:36.611652+00	uploads/scaled_image_picker1295315336889164758.jpg
513	2023-05-29 21:46:51.485073+00	uploads/scaled_image_picker6493240033828500803.jpg
514	2023-05-29 21:46:51.629151+00	uploads/scaled_image_picker4167035953403995927.jpg
515	2023-05-29 21:46:51.674705+00	uploads/scaled_image_picker4908187852240652073.jpg
516	2023-06-03 12:24:21.936315+00	uploads/scaled_image_picker2365647648842147405.jpg
517	2023-06-03 12:24:22.033037+00	uploads/scaled_image_picker813312899467834778.jpg
518	2023-06-03 12:24:22.116276+00	uploads/scaled_image_picker444785657387968719.jpg
519	2023-06-03 12:24:22.165368+00	uploads/scaled_image_picker6182043270002409891.jpg
520	2023-06-14 04:43:58.909759+00	uploads/scaled_image_picker1921479022679736394.jpg
521	2023-06-14 04:43:59.104138+00	uploads/scaled_image_picker7144232572437198032.jpg
522	2023-06-14 04:43:59.148015+00	uploads/scaled_image_picker5044848064149485631.jpg
523	2023-06-23 11:39:02.840651+00	uploads/scaled_image_picker4523005624305994206.jpg
524	2023-06-23 11:39:03.068515+00	uploads/scaled_image_picker7716638696710250751.jpg
525	2023-06-23 11:39:03.158129+00	uploads/scaled_image_picker818478292232602748.jpg
526	2023-06-23 11:39:03.266895+00	uploads/scaled_image_picker3290213003635944519.jpg
527	2023-07-02 18:11:04.393742+00	uploads/scaled_image_picker397662795754293751.jpg
528	2023-07-02 18:11:04.686397+00	uploads/scaled_image_picker5965134706323048272.jpg
529	2023-07-02 18:11:04.725715+00	uploads/scaled_image_picker1236312983284312100.jpg
530	2023-07-02 18:11:04.842147+00	uploads/scaled_image_picker1593797500242110570.jpg
531	2023-07-08 15:48:30.856369+00	uploads/scaled_image_picker8172230735844909142.jpg
532	2023-07-08 15:48:30.983535+00	uploads/scaled_image_picker1326084974087692456.jpg
533	2023-07-08 15:48:31.0204+00	uploads/scaled_image_picker833111824752458742.jpg
534	2023-07-08 15:48:31.132017+00	uploads/scaled_image_picker3126132560851247621.jpg
535	2023-07-11 06:07:49.769561+00	uploads/scaled_image_picker3392081956692166426.jpg
536	2023-07-11 06:07:49.91661+00	uploads/scaled_image_picker5348895152794305708.jpg
537	2023-07-11 06:07:49.980092+00	uploads/scaled_image_picker7300950240913794029.jpg
538	2023-07-11 06:07:50.048567+00	uploads/scaled_image_picker4272959036456257000.jpg
539	2023-07-12 07:10:53.106843+00	uploads/scaled_image_picker7512137833911343503.jpg
540	2023-07-12 07:10:53.222788+00	uploads/scaled_image_picker1592333667150791875.jpg
541	2023-07-12 07:10:53.287387+00	uploads/scaled_image_picker7440002677240949445.jpg
542	2023-07-13 09:00:44.057324+00	uploads/scaled_image_picker570963199584138144.jpg
543	2023-07-13 09:00:44.230951+00	uploads/scaled_image_picker8505339669526410956.jpg
544	2023-07-13 09:00:44.358788+00	uploads/scaled_image_picker2611495840519606565.jpg
545	2023-07-13 09:00:44.441007+00	uploads/scaled_image_picker7972626397895106325.jpg
546	2023-07-13 09:04:51.729733+00	uploads/scaled_image_picker4817204581967247039.jpg
547	2023-07-13 09:04:51.845064+00	uploads/scaled_image_picker6439131813214983274.jpg
548	2023-07-13 09:04:51.952429+00	uploads/scaled_image_picker2938401863892871970.jpg
549	2023-07-13 09:04:51.991206+00	uploads/scaled_image_picker7216637173559121645.jpg
550	2023-07-15 06:22:14.182615+00	uploads/scaled_image_picker8048689023091532712.jpg
551	2023-07-15 06:22:14.334914+00	uploads/scaled_image_picker9214499688161256824.jpg
552	2023-07-15 06:22:14.550135+00	uploads/scaled_image_picker5618409093574430973.jpg
553	2023-07-15 06:22:14.657275+00	uploads/scaled_image_picker2337847971631167133.jpg
554	2023-07-15 06:39:19.439839+00	uploads/scaled_image_picker6403436495472850409.jpg
555	2023-07-15 06:39:19.544315+00	uploads/scaled_image_picker463698192138320630.jpg
556	2023-07-15 06:39:19.655302+00	uploads/scaled_image_picker5503245684224172681.jpg
557	2023-07-15 06:39:19.764216+00	uploads/scaled_image_picker7910609639331061059.jpg
558	2023-07-15 06:40:59.488686+00	uploads/scaled_image_picker6403436495472850409_5B1RGJJ.jpg
559	2023-07-15 06:40:59.609164+00	uploads/scaled_image_picker463698192138320630_yUKaOat.jpg
560	2023-07-15 06:40:59.760831+00	uploads/scaled_image_picker5503245684224172681_3CxVk7s.jpg
561	2023-07-15 06:40:59.887171+00	uploads/scaled_image_picker7910609639331061059_OKV6G3X.jpg
562	2023-07-15 15:55:09.008734+00	uploads/scaled_image_picker394160685382312240.jpg
563	2023-07-15 15:55:09.12614+00	uploads/scaled_image_picker6528370315183407381.jpg
564	2023-07-15 15:55:09.172724+00	uploads/scaled_image_picker4484821778814010719.jpg
565	2023-07-15 15:55:09.258466+00	uploads/scaled_image_picker3060355022782898434.jpg
566	2023-07-16 08:47:42.829879+00	uploads/scaled_image_picker6478131859035952046.jpg
567	2023-07-16 08:47:42.964559+00	uploads/scaled_image_picker3713415511287395484.jpg
568	2023-07-16 08:47:43.014619+00	uploads/scaled_image_picker3355787773293766165.jpg
569	2023-07-16 08:56:56.535619+00	uploads/scaled_image_picker8245704800471009628.jpg
570	2023-07-16 08:56:56.695963+00	uploads/scaled_image_picker6037823750672168070.jpg
571	2023-07-16 08:56:56.779508+00	uploads/scaled_image_picker4556387476565835094.jpg
572	2023-07-16 08:56:56.877183+00	uploads/scaled_image_picker4690562789808513787.jpg
573	2023-07-16 09:00:57.780404+00	uploads/scaled_image_picker5756536196648207320.jpg
574	2023-07-16 09:00:58.071979+00	uploads/scaled_image_picker2492047274635313607.jpg
575	2023-07-16 09:00:58.122109+00	uploads/scaled_image_picker2833097904224668209.jpg
576	2023-07-16 09:00:58.222868+00	uploads/scaled_image_picker8342410440423009759.jpg
577	2023-07-17 17:52:58.216848+00	uploads/scaled_image_picker5462349860076755741.gif
578	2023-07-17 17:52:58.286563+00	uploads/scaled_image_picker2301324554398100647.jpg
579	2023-07-17 17:52:58.428184+00	uploads/scaled_image_picker4206371455575838118.jpg
580	2023-07-17 20:43:08.561669+00	uploads/scaled_image_picker5939127906941408573.webp
581	2023-07-17 20:43:08.711504+00	uploads/scaled_image_picker7550439065802485382.webp
582	2023-07-17 20:43:08.758145+00	uploads/scaled_image_picker4851298756725693990.webp
583	2023-07-17 20:43:08.838879+00	uploads/scaled_image_picker7451213001662729277.webp
584	2023-07-22 11:02:50.497945+00	uploads/scaled_image_picker4384319954104695843.jpg
585	2023-07-22 11:02:50.681156+00	uploads/scaled_image_picker5312767712451973533.jpg
586	2023-07-22 11:02:50.786531+00	uploads/scaled_image_picker7926352066740892030.jpg
587	2023-07-22 11:02:50.889564+00	uploads/scaled_image_picker6542511234366855625.jpg
588	2023-07-27 05:00:44.11647+00	uploads/scaled_image_picker4051016273733068557.jpg
589	2023-07-27 05:00:44.36349+00	uploads/scaled_image_picker3039153433872394662.jpg
590	2023-07-27 05:00:44.481694+00	uploads/scaled_image_picker5136920363608590801.jpg
591	2023-07-27 05:00:44.593556+00	uploads/scaled_image_picker5437329640873327355.jpg
592	2023-07-30 07:46:23.366669+00	uploads/scaled_image_picker6101071405907211935.jpg
593	2023-07-30 07:46:23.489084+00	uploads/scaled_image_picker5836296487799826441.jpg
594	2023-07-30 07:46:23.550896+00	uploads/scaled_image_picker4045647541990409449.jpg
595	2023-07-30 07:46:23.618253+00	uploads/scaled_image_picker2281693106092131826.jpg
596	2023-08-07 11:23:23.965049+00	uploads/scaled_image_picker6605349989657506532.jpg
597	2023-08-07 11:23:24.130339+00	uploads/scaled_image_picker4599378786469977309.jpg
598	2023-08-07 11:23:24.234183+00	uploads/scaled_image_picker4983881347432485713.jpg
599	2023-08-13 05:18:17.334361+00	uploads/scaled_image_picker503993463705763513.jpg
600	2023-08-13 05:18:17.411534+00	uploads/scaled_image_picker9048109932442870639.jpg
601	2023-08-13 05:18:17.533931+00	uploads/scaled_image_picker4044530597014280179.jpg
602	2023-08-17 06:56:58.387334+00	uploads/scaled_image_picker8761054559193940059.jpg
603	2023-08-17 06:56:58.470396+00	uploads/scaled_image_picker7251509714001639134.jpg
604	2023-08-17 06:56:58.611998+00	uploads/scaled_image_picker2853621125393285494.jpg
605	2023-08-19 01:35:10.578564+00	uploads/scaled_image_picker8724355879267563946.jpg
606	2023-08-19 01:35:10.705547+00	uploads/scaled_image_picker4551959224237332127.jpg
607	2023-08-19 01:35:10.82043+00	uploads/scaled_image_picker2093326609541142877.jpg
608	2023-08-19 01:35:10.945572+00	uploads/scaled_image_picker7818105361086751329.jpg
609	2023-08-27 13:47:46.697225+00	uploads/scaled_image_picker66206693331986979.jpg
610	2023-08-27 13:47:46.770974+00	uploads/scaled_image_picker3588938296427349803.jpg
611	2023-08-27 13:47:46.857923+00	uploads/scaled_image_picker1506754864540983266.jpg
612	2023-08-27 13:47:46.947024+00	uploads/scaled_image_picker4299406116988328933.jpg
613	2023-09-06 03:05:40.066934+00	uploads/scaled_image_picker5923283603693863287.jpg
614	2023-09-06 03:05:40.184642+00	uploads/scaled_image_picker3322199768550097497.jpg
615	2023-09-06 03:05:40.268581+00	uploads/scaled_image_picker430948869047547758.jpg
616	2023-09-06 03:05:40.373183+00	uploads/scaled_image_picker1849354960413147324.jpg
617	2023-11-19 14:15:46.849182+00	uploads/image.png
618	2023-11-19 14:15:46.895475+00	uploads/image_zfkcaGl.png
619	2023-11-19 14:15:46.970543+00	uploads/image_Qx2Oy6e.png
620	2023-11-19 14:22:20.604707+00	uploads/scaled_1000000019_PIV4c9q.png
621	2023-11-19 14:22:20.779736+00	uploads/scaled_1000000019_FT3Kn1S.png
622	2023-11-19 14:22:20.924275+00	uploads/scaled_1000000019_f7DXrDI.png
623	2023-11-21 14:52:02.950138+00	uploads/scaled_1000000019_qKDLev4.png
624	2023-11-21 14:52:03.154708+00	uploads/scaled_1000000019_uB5vTja.png
625	2023-11-21 14:52:03.346492+00	uploads/scaled_1000000019_pWmovqd.png
626	2023-11-22 13:22:11.592648+00	uploads/image_picker_DFAC8C79-1208-4690-A994-F1C61E7D47CF-5736-00000005A7E5FDB0.jpg
627	2023-11-22 13:22:11.782175+00	uploads/image_picker_6E30146E-4597-410E-8B2C-186E00F2047F-5736-00000005A9A03338.png
628	2023-11-22 13:22:11.891952+00	uploads/image_picker_0ED22CD1-1BBE-43D4-B95B-A727BC186A3A-5736-00000005ABEB1CDB.png
629	2023-11-22 15:39:37.275116+00	uploads/scaled_4K8A0084.jpg
630	2023-11-22 15:39:37.431385+00	uploads/scaled_4K8A0088.jpg
631	2023-11-22 15:39:37.492451+00	uploads/scaled_white-logo_4.png
632	2023-12-08 08:15:09.67696+00	uploads/scaled_IMG20230708224232.jpg
633	2023-12-08 08:15:09.84248+00	uploads/scaled_IMG20230402165538.jpg
634	2023-12-08 08:15:09.933312+00	uploads/scaled_IMG20230402165540.jpg
635	2023-12-22 02:01:27.201103+00	uploads/scaled_PXL_20231222_020024421.jpg
636	2023-12-22 02:01:27.48874+00	uploads/scaled_PXL_20231222_020024421_HIfBu3d.jpg
637	2023-12-22 02:01:27.612395+00	uploads/scaled_PXL_20231222_020024421_RT640cY.jpg
\.


--
-- Data for Name: api_pettype; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_pettype (id, name) FROM stdin;
3	Dog
\.


--
-- Data for Name: api_report; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_report (id, reason, is_deleted, reported_id, reported_by_id) FROM stdin;
1	Troll	f	185	192
2	hi	f	225	247
3	7842978454	f	228	247
4	where do you live 	f	224	247
5	what is your dog age	f	204	247
\.


--
-- Data for Name: auth_group; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.auth_group (id, name) FROM stdin;
\.


--
-- Data for Name: auth_group_permissions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.auth_group_permissions (id, group_id, permission_id) FROM stdin;
\.


--
-- Data for Name: auth_permission; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.auth_permission (id, name, content_type_id, codename) FROM stdin;
1	Can add log entry	1	add_logentry
2	Can change log entry	1	change_logentry
3	Can delete log entry	1	delete_logentry
4	Can view log entry	1	view_logentry
5	Can add permission	2	add_permission
6	Can change permission	2	change_permission
7	Can delete permission	2	delete_permission
8	Can view permission	2	view_permission
9	Can add group	3	add_group
10	Can change group	3	change_group
11	Can delete group	3	delete_group
12	Can view group	3	view_group
13	Can add user	4	add_user
14	Can change user	4	change_user
15	Can delete user	4	delete_user
16	Can view user	4	view_user
17	Can add content type	5	add_contenttype
18	Can change content type	5	change_contenttype
19	Can delete content type	5	delete_contenttype
20	Can view content type	5	view_contenttype
21	Can add session	6	add_session
22	Can change session	6	change_session
23	Can delete session	6	delete_session
24	Can view session	6	view_session
25	Can add Token	7	add_token
26	Can change Token	7	change_token
27	Can delete Token	7	delete_token
28	Can view Token	7	view_token
29	Can add token	8	add_tokenproxy
30	Can change token	8	change_tokenproxy
31	Can delete token	8	delete_tokenproxy
32	Can view token	8	view_tokenproxy
33	Can add email address	9	add_emailaddress
34	Can change email address	9	change_emailaddress
35	Can delete email address	9	delete_emailaddress
36	Can view email address	9	view_emailaddress
37	Can add email confirmation	10	add_emailconfirmation
38	Can change email confirmation	10	change_emailconfirmation
39	Can delete email confirmation	10	delete_emailconfirmation
40	Can view email confirmation	10	view_emailconfirmation
41	Can add social account	11	add_socialaccount
42	Can change social account	11	change_socialaccount
43	Can delete social account	11	delete_socialaccount
44	Can view social account	11	view_socialaccount
45	Can add social application	12	add_socialapp
46	Can change social application	12	change_socialapp
47	Can delete social application	12	delete_socialapp
48	Can view social application	12	view_socialapp
49	Can add social application token	13	add_socialtoken
50	Can change social application token	13	change_socialtoken
51	Can delete social application token	13	delete_socialtoken
52	Can view social application token	13	view_socialtoken
53	Can add pet type	14	add_pettype
54	Can change pet type	14	change_pettype
55	Can delete pet type	14	delete_pettype
56	Can view pet type	14	view_pettype
57	Can add pet	15	add_pet
58	Can change pet	15	change_pet
59	Can delete pet	15	delete_pet
60	Can view pet	15	view_pet
61	Can add chatroom	16	add_chatroom
62	Can change chatroom	16	change_chatroom
63	Can delete chatroom	16	delete_chatroom
64	Can view chatroom	16	view_chatroom
65	Can add message	17	add_message
66	Can change message	17	change_message
67	Can delete message	17	delete_message
68	Can view message	17	view_message
69	Can add profile	18	add_profile
70	Can change profile	18	change_profile
71	Can delete profile	18	delete_profile
72	Can view profile	18	view_profile
73	Can add pet image	19	add_petimage
74	Can change pet image	19	change_petimage
75	Can delete pet image	19	delete_petimage
76	Can view pet image	19	view_petimage
77	Can add user image	20	add_userimage
78	Can change user image	20	change_userimage
79	Can delete user image	20	delete_userimage
80	Can view user image	20	view_userimage
81	Can add swipes	21	add_swipes
82	Can change swipes	21	change_swipes
83	Can delete swipes	21	delete_swipes
84	Can view swipes	21	view_swipes
85	Can add owner swipe	22	add_ownerswipe
86	Can change owner swipe	22	change_ownerswipe
87	Can delete owner swipe	22	delete_ownerswipe
88	Can view owner swipe	22	view_ownerswipe
89	Can add report	23	add_report
90	Can change report	23	change_report
91	Can delete report	23	delete_report
92	Can view report	23	view_report
93	Can add Deleted Profile	24	add_deletedprofile
94	Can change Deleted Profile	24	change_deletedprofile
95	Can delete Deleted Profile	24	delete_deletedprofile
96	Can view Deleted Profile	24	view_deletedprofile
97	Can add address	25	add_address
98	Can change address	25	change_address
99	Can delete address	25	delete_address
100	Can view address	25	view_address
101	Can add phone verification	26	add_phoneverification
102	Can change phone verification	26	change_phoneverification
103	Can delete phone verification	26	delete_phoneverification
104	Can view phone verification	26	view_phoneverification
105	Can add category	27	add_category
106	Can change category	27	change_category
107	Can delete category	27	delete_category
108	Can view category	27	view_category
109	Can add brand	28	add_brand
110	Can change brand	28	change_brand
111	Can delete brand	28	delete_brand
112	Can view brand	28	view_brand
113	Can add weight unit	29	add_weightunit
114	Can change weight unit	29	change_weightunit
115	Can delete weight unit	29	delete_weightunit
116	Can view weight unit	29	view_weightunit
117	Can add product	30	add_product
118	Can change product	30	change_product
119	Can delete product	30	delete_product
120	Can view product	30	view_product
121	Can add product images	31	add_productimages
122	Can change product images	31	change_productimages
123	Can delete product images	31	delete_productimages
124	Can view product images	31	view_productimages
125	Can add coupon	32	add_coupon
126	Can change coupon	32	change_coupon
127	Can delete coupon	32	delete_coupon
128	Can view coupon	32	view_coupon
129	Can add order	33	add_order
130	Can change order	33	change_order
131	Can delete order	33	delete_order
132	Can view order	33	view_order
133	Can add order address	34	add_orderaddress
134	Can change order address	34	change_orderaddress
135	Can delete order address	34	delete_orderaddress
136	Can view order address	34	view_orderaddress
137	Can add order item	35	add_orderitem
138	Can change order item	35	change_orderitem
139	Can delete order item	35	delete_orderitem
140	Can view order item	35	view_orderitem
141	Can add delivery cost	36	add_deliverycost
142	Can change delivery cost	36	change_deliverycost
143	Can delete delivery cost	36	delete_deliverycost
144	Can view delivery cost	36	view_deliverycost
145	Can add payment transaction	37	add_paymenttransaction
146	Can change payment transaction	37	change_paymenttransaction
147	Can delete payment transaction	37	delete_paymenttransaction
148	Can view payment transaction	37	view_paymenttransaction
149	Can add ads	38	add_ads
150	Can change ads	38	change_ads
151	Can delete ads	38	delete_ads
152	Can view ads	38	view_ads
\.


--
-- Data for Name: auth_user; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.auth_user (id, password, last_login, is_superuser, username, first_name, last_name, email, is_staff, is_active, date_joined, is_admin_seller, is_seller) FROM stdin;
151	pbkdf2_sha256$320000$NEhedcBvTKidPsWWfrw579$HBS4rv172kQ4IedrpH0BVxLJOu32NGMoQb3RBh2VDyk=	2023-02-02 06:06:56.665915+00	f	+917603947027				f	t	2023-02-02 06:06:56.408536+00	f	f
138	pbkdf2_sha256$320000$Fw38yOs87SAHHO6qU4awiG$O9H05xFb7M97Oi59EtEkjxf8JTiiXarPjt4IOk/SMp4=	2023-01-20 14:29:52.147247+00	f	+919739509193				f	t	2023-01-20 14:29:51.861948+00	f	f
139	pbkdf2_sha256$320000$8bt60qiswd8ju18mIpp5ib$dZykUSKmplCEkY6nl42SA//gXvVz32BSYEnP3AuYUuo=	2023-01-20 18:32:11.234501+00	f	+919036608453				f	t	2023-01-20 18:32:10.950004+00	f	f
152	pbkdf2_sha256$320000$KANZqkA44DsuLciQOtIiNH$ijJ/TIuv5RFEp+Vzk8YnAOGSa7fMqyGuO6+Tsr+cYNk=	2023-02-02 07:09:50.937944+00	f	+919611524687				f	t	2023-02-02 07:09:50.683437+00	f	f
153	pbkdf2_sha256$320000$AR37jgiVgzcLeYNtr4x6Ek$a4Feaftf7vji1ObyHeOQdc+z23Vsr2Szry5K5t8ETRg=	2023-02-02 08:05:26.733629+00	f	+919840283947				f	t	2023-02-02 08:05:26.478034+00	f	f
142	pbkdf2_sha256$320000$OerhXrmx2cWcPVTXbBzIjE$XwpkJ2KmyRWLHrMP/3aAiMoVJO5drhI3JUKsDNFY4vg=	2023-01-21 12:28:06.58288+00	f	+918981409770				f	t	2023-01-21 12:28:06.330191+00	f	f
143	pbkdf2_sha256$320000$ulOGYHFy3ruQIkAinuLGww$mLUwF3vubvkojYRnSQU0sHJ1fSpDz5rWL0Y7mnEfGB4=	2023-01-21 12:43:09.401065+00	f	+919538119334				f	t	2023-01-21 12:43:09.143661+00	f	f
86	pbkdf2_sha256$320000$WfvLGaIVbamqewThnyipgJ$KM9gslGyey0O8luY760gdR/02sBqL4NF1kiaWgP7ofs=	2023-12-22 03:08:09.060183+00	t	pet_admin				t	t	2022-12-31 07:38:42+00	f	f
154	pbkdf2_sha256$320000$trV7lZwkvAUU0DWRfpm8GV$aE34Ak9ozlVyxGMTKcw6T1JIjea2eTjnbCN9Gx1cWRE=	2023-02-02 11:55:46.963432+00	f	+918319884367				f	t	2023-02-02 11:55:46.707723+00	f	f
144	pbkdf2_sha256$320000$NvrbMct5UZtoq4zDPIHdzY$sxf4iZjVzOJT/8eMIhvg3BCH1wunDZbi84+Z+EuSBmQ=	2023-01-21 17:14:23.553594+00	f	+916379916141				f	t	2023-01-21 17:14:23.300921+00	f	f
155	pbkdf2_sha256$320000$OnPn96XTYx1HpR7rg3aJur$Hxcy95mzRh2IM8MB3160aRsbpQCrqSOPU1jnPzjTQHk=	2023-02-02 12:30:50.023347+00	f	+919340778339				f	t	2023-02-02 12:30:49.761177+00	f	f
132	pbkdf2_sha256$320000$vbX4bZqchITPQUrjGHnvis$sFs88UIXb+UAzY1r8I9/2JTF9DyrnGviri4Z7D8TuIg=	2023-01-20 10:20:17.056959+00	f	+919886731132				f	t	2023-01-20 10:20:16.79746+00	f	f
133	pbkdf2_sha256$320000$BDgHj5wq8niP8OfS7h8aqE$LWgdjhib32F4/yLHVDHLcHeMtV5pOoZOK5tFPuUncyA=	2023-01-20 10:32:41.158072+00	f	+917019868590				f	t	2023-01-20 10:32:40.871388+00	f	f
137	pbkdf2_sha256$320000$csel766E646gxflcINyoYH$G9ZCwMwEDxWZTO1YBlqZX/UQp94u5Q7Nsbfi4b4etcM=	2023-01-21 17:38:47.494376+00	f	+918356941547				f	t	2023-01-20 13:12:39.125296+00	f	f
134	pbkdf2_sha256$320000$RuELJFdscN7G2LPdWmItQw$nQzdQhvx6O87x/oaAPiFQHJiARH2bJ4Kf9DAgX/0IFs=	2023-01-20 10:33:14.907871+00	f	+919036289300				f	t	2023-01-20 10:33:14.657426+00	f	f
135	pbkdf2_sha256$320000$fbDsceotvHxJkyZtGovrh9$je2e15H1t8eB6+jlJiBWPDTYR1YuqveHhJyDxmYF6eU=	2023-01-20 10:46:17.330419+00	f	+918169309713				f	t	2023-01-20 10:46:17.046557+00	f	f
136	pbkdf2_sha256$320000$dEwQdH4jAEzpaUIdlDDRDJ$gWx+463ZubymaYZHuXaUwBwPrDxCnomP52Ac50FXkK4=	2023-01-20 13:09:38.019547+00	f	+919632120010				f	t	2023-01-20 13:09:37.761344+00	f	f
145	pbkdf2_sha256$320000$6cxmETyPD2IXSMiUbfVN3L$EihIp9CzwKjeBu3PZGDOcfh7R49N3d6LLcXb+ADcDKo=	2023-01-22 15:16:52.914485+00	f	+917829393337				f	t	2023-01-22 15:16:52.662494+00	f	f
146	pbkdf2_sha256$320000$OoeJM0zFvLYAg5HsyDDF4V$CyFWEfSx/XgR0C3BCSsiPcL03nFYI/8iTrfiJ2WsogY=	2023-01-22 17:54:02.716747+00	f	+918892299296				f	t	2023-01-22 17:54:02.456023+00	f	f
147	pbkdf2_sha256$320000$9ZHRS8ylGRXhaIYoQfa7er$7Poel7bc7aCJvUC0ZjhgMC64ueCPOuEjjJkwh400OGw=	2023-01-24 10:50:18.949476+00	f	+919872161108				f	t	2023-01-24 10:50:18.691175+00	f	f
148	pbkdf2_sha256$320000$BArtotYMKiNKAjZjqDezia$Vkt2KEo6BBpHNX5WkbXuxFiGggbQ52MQfZRUZrbr73E=	2023-01-25 11:24:11.68221+00	f	+919820444042				f	t	2023-01-25 11:24:11.422015+00	f	f
149	pbkdf2_sha256$320000$xbcjpZJudcc2oGBe81gcij$CikDhsdV9YgYxuJLoqIeO3JzqWWIrZueXo0GD45Octc=	2023-01-28 06:33:51.329613+00	f	+917907568032				f	t	2023-01-28 06:33:51.048158+00	f	f
162	pbkdf2_sha256$320000$Ejb09P6HvpKj6HmLam9ikb$sX1k8I3kshCjwOzHa9SivFX2uFp46sqVQ1kZj9vBAas=	2023-02-04 20:27:11.055628+00	f	+919003243959				f	t	2023-02-04 20:27:10.769433+00	f	f
150	pbkdf2_sha256$320000$Mr0iC16i3zDadI6VWfrurf$soHfO1wX8t+nNpMz+RrbPm1+Srm5Qjktr+BLU3/3DeY=	2023-02-01 20:53:30.211432+00	f	+919834322538				f	t	2023-02-01 20:53:29.962776+00	f	f
169	pbkdf2_sha256$320000$nQcaxHOFbb1BO3rNlnCsLU$LFTxw/0PjH0ZRS4opOKQ5/j8fQmMNXEVwFA2hllcXzE=	2023-02-13 11:45:36.922531+00	f	+918668673816				f	t	2023-02-13 11:45:36.659908+00	f	f
156	pbkdf2_sha256$320000$b7P3f4LGg359pRvIj8AlNH$nuO0krgFnlxkSy5XENci+sizMXhUH9irG20fQxTxPp0=	2023-02-02 15:19:13.543969+00	f	+917358370921				f	t	2023-02-02 15:19:13.288674+00	f	f
157	pbkdf2_sha256$320000$h73tCatpVmuFgDms9frgPl$0ODZEx6IAWB/2YKpnYyJLxxNKx0nsVH26JNrYLlh4eo=	2023-02-02 19:24:00.664414+00	f	+918169579541				f	t	2023-02-02 19:24:00.402801+00	f	f
158	pbkdf2_sha256$320000$JuxOSG7SSyRozuHq1qC2Ni$nVWbfty1yPf2l1oW197/eckWClFiZCuAGW7g1Ld5wvM=	2023-02-03 08:53:08.171892+00	f	+917876683284				f	t	2023-02-03 08:53:07.921008+00	f	f
159	pbkdf2_sha256$320000$8E3hny810TNu9U2tYXngfS$GiYgLNHzzMYrILVrNUc3WeSghP0Otug7l+TveZDzs+o=	2023-02-03 16:24:47.166635+00	f	+917899406963				f	t	2023-02-03 16:24:46.913063+00	f	f
141	pbkdf2_sha256$320000$B8V3bto75ZlGQMdHI3v0CR$denEXnNGuEcByra0szpwliFVNBMMAdbuoGewzfxHArc=	2023-02-14 05:38:36.300341+00	f	+919389624117				f	t	2023-01-21 05:16:19.798589+00	f	f
160	pbkdf2_sha256$320000$ZnSWQ4iMiXZBsNf1jmvL4y$t3EUwMIhaHFk3sDSzZY9S31UwfyDHRO/mpKU10Roh9Y=	2023-02-04 02:48:44.090193+00	f	+919591821056				f	t	2023-02-04 02:48:43.834177+00	f	f
161	pbkdf2_sha256$320000$oyJCjRpB6I1KTlV5DtdAxB$nLPmVBdJ5WjvEZvyHnED13Fig3SXNuICRyYp89Guxz8=	2023-02-04 07:41:23.701058+00	f	+919538331617				f	t	2023-02-04 07:41:23.442087+00	f	f
163	pbkdf2_sha256$320000$oYbfYofISB7ZAHweykMuCV$1vUynYbJGnF5lrbgWU7xaEcQ7tjgWIB+ATN/qLq5C5M=	2023-02-04 20:47:56.03239+00	f	+919488877760				f	t	2023-02-04 20:44:56.685782+00	f	f
167	pbkdf2_sha256$320000$X2lzJEuVxVz6saA5nWp7nl$W0ufIHlO51owq562rYizWUY8sqezXZKe11cvTMvgHkg=	2023-02-07 16:59:58.04103+00	f	+918400529491				f	t	2023-02-07 16:59:57.789517+00	f	f
165	pbkdf2_sha256$320000$9nTEky5I60IqMJs6Ts9QXb$kC7ssMfxOJTgvCF7/kDZDYLHh5XYjXZAujsHIuERLWg=	2023-02-07 14:33:41.612719+00	f	+919061484476				f	t	2023-02-07 14:33:41.353666+00	f	f
164	pbkdf2_sha256$320000$obU3XSftYfw8xvWEKCs9Lb$0W19lNMXNaCajNsU6LLhiRgehZpKFAsecd3+kPnVE9g=	2023-02-07 15:41:21.960312+00	f	+919020486161				f	t	2023-02-07 14:24:21.981252+00	f	f
166	pbkdf2_sha256$320000$Og7CkCKn1R6VgDmvzV7bMd$4vOMZ3fSo9LFRN+X1gqmDI632xJJF89ETGyZTMn9mfM=	2023-02-07 16:41:36.395565+00	f	+917985619572				f	t	2023-02-07 16:41:36.104053+00	f	f
168	pbkdf2_sha256$320000$TQptUqs7PobIbkZ8XwGooE$ce1Au1e3JQq+qQweQiU+z3FK7f/ivYEBXQJ4CJaJlNk=	2023-02-08 02:36:19.356809+00	f	+919380316458				f	t	2023-02-08 02:36:19.109626+00	f	f
170	pbkdf2_sha256$320000$DCqCtKd5t1Hzcihb4Ne2lO$JjQNGrcAT0Lk+A/RoyIoG2uJDA5If5KB7IIhtFTzjbo=	2023-02-14 05:44:06.05242+00	f	+919833404740				f	t	2023-02-14 05:44:05.78599+00	f	f
140	pbkdf2_sha256$320000$C3lrn9NKsoxhUQkeaUtopJ$ZrPf3qGonCp2y+Q9BjlHJOt7Bz4o+6hnJTtb5ckGgao=	2023-07-16 13:26:50.815389+00	f	+919887445671				f	t	2023-01-20 23:38:39.152374+00	f	f
172	pbkdf2_sha256$320000$R44NpnMRmf6ul7Xo20mTdQ$w0Qlb3IHWFEYK/830Xm08IZFEmUBLhbmchkrXktHrxw=	2023-02-14 12:45:39.921579+00	f	+918880604044				f	t	2023-02-14 12:45:39.660559+00	f	f
173	pbkdf2_sha256$320000$bFGWQenItC3OvXtTKBfYf7$HTDyKmf34z1D+D3KNG4tmFZZFakmzB1PYoVVXZjKosc=	2023-02-14 14:56:06.426745+00	f	+919060601007				f	t	2023-02-14 14:56:06.171243+00	f	f
174	pbkdf2_sha256$320000$VQGfOLZ0mYq1onhTn8UjEr$/ZkNUyRZx2dIWpx3RR8NpIZZXL8v0RPHU2EcJx0zpeA=	2023-02-15 05:46:22.77495+00	f	+917975859624				f	t	2023-02-15 05:46:22.520672+00	f	f
175	pbkdf2_sha256$320000$ewm0JvgtO7JKE3i8gSwkmZ$5XCIGvhDmN7IK4eEKfPwnMvoaFK9jp18IRLDJKG916g=	2023-02-15 06:12:41.853475+00	f	+917620015596				f	t	2023-02-15 06:12:41.598103+00	f	f
131	pbkdf2_sha256$320000$a3mxosLEvqMZ0x03xoaaQJ$jBSreZR9QQXBoOQWvzH7deMcreIhCnYozUkw4BKa/hM=	2023-07-19 07:15:03.387521+00	f	+917899324542				f	t	2023-01-20 05:58:53.664818+00	f	f
176	pbkdf2_sha256$320000$lkpi8V24p7WAzclyWQIDo1$QHhSPbM4AGl6owcgi1XHH5TVi4Af5ZTfjEaoruPu7Oo=	2023-02-15 15:52:03.431943+00	f	+919718288777				f	t	2023-02-15 15:52:03.174417+00	f	f
171	pbkdf2_sha256$320000$g8rUhYxw35Fc5f3f5YNYrB$oq4ObyOXm0r4vI4P1GQgt6ppD13RsJD2j4re1MlM1fs=	2023-02-26 20:04:54.395879+00	f	+918822463345				f	t	2023-02-14 09:55:41.935948+00	f	f
177	pbkdf2_sha256$320000$LL9jOXTkgRmdz7huZaDsIs$t3tKiYC6X8c2O924EVZ6RXIQfO+iOUwbf0C5YNwDAus=	2023-02-15 18:22:41.21206+00	f	+917829777100				f	t	2023-02-15 18:22:40.957944+00	f	f
178	pbkdf2_sha256$320000$4TYzUViVa0sEFeEktgXhFf$FdzCqBWzulJe3TtbXjDJa4DSBRU4ftrGDK6isHYr3w0=	2023-02-16 11:30:24.473908+00	f	+919739162354				f	t	2023-02-16 11:30:24.223723+00	f	f
179	pbkdf2_sha256$320000$SXTAsgX4tQ2EhQ5e9tTVmf$Tz2HgoNEPaNk8bEvSQ3AtgkGJ6hyz+EWlNLhd1NLb3s=	2023-02-18 04:44:43.318981+00	f	+917003017716				f	t	2023-02-18 04:44:43.039091+00	f	f
180	pbkdf2_sha256$320000$n5A6HaX6q8jvowT8V72t1m$LS6WpThA0phgTL2OV3apcOe/gCgsU+W7+Qrf3zrgzdI=	2023-02-18 17:29:20.560767+00	f	+919360862761				f	t	2023-02-18 17:29:20.306064+00	f	f
181	pbkdf2_sha256$320000$Ay6NHFAHzO2xIhHnH1ZLCD$iyMW/kvk1rrveqNw4iNKNXtMHynQ+94myvDSKa9s5Jk=	2023-02-19 03:57:39.742726+00	f	+918593996512				f	t	2023-02-19 03:57:39.456619+00	f	f
182	pbkdf2_sha256$320000$SMW5bU0GAIpoqedxHsLF24$xlrWunv1CPSfibr6F0V2Uvzma14QQjXs1UlqDHIhHVQ=	2023-02-19 05:00:43.13334+00	f	+918296033538				f	t	2023-02-19 05:00:42.856217+00	f	f
183	pbkdf2_sha256$320000$t8D3mZYB4LXVIBmAohTUfT$Rte45XADL0uOKcAiE/pjuTBLZs/O7y/EFFkoLtDY6ds=	2023-02-19 06:18:14.897642+00	f	+919042362469				f	t	2023-02-19 06:18:14.644043+00	f	f
184	pbkdf2_sha256$320000$utD2YPuRcSUExiELsUgE0O$n6qvx8qW7eBZj+bnSm2NS8gx/HffycznHWByHktT+h0=	2023-02-19 08:32:46.280744+00	f	+916304167940				f	t	2023-02-19 08:32:46.029118+00	f	f
185	pbkdf2_sha256$320000$uqRnOYUt2ytv2R4SsFV9Sx$gjbRWdhqHDUy1+1dNrYVgU+iYXP0KdLvA5HiUaYkHaA=	2023-02-19 12:37:09.630483+00	f	+918310946624				f	t	2023-02-19 12:37:09.350089+00	f	f
186	pbkdf2_sha256$320000$GaP7R3o8tWanuGYcOkdKOo$IMJXKNQYhJdY3s0GTZrPSdYkUTWPnRpuQYkpc5X6NDI=	2023-02-19 12:51:29.197479+00	f	+919945895696				f	t	2023-02-19 12:51:28.919613+00	f	f
187	pbkdf2_sha256$320000$eayuSGSL66iVYNGw4i9o12$QhCfh2DZrgo8wIZ/t6VJvBzQZDSdJvOscuRH51wFaDM=	2023-02-19 14:48:41.649476+00	f	+919886729085				f	t	2023-02-19 14:48:41.368521+00	f	f
188	pbkdf2_sha256$320000$Gd6gnUbTGkyvC9cxr8Ox8T$wvstOCz48G8YR3iJtH7LVc1m8rJ619292q5NA+S4ok4=	2023-02-19 21:01:40.472547+00	f	+917075769531				f	t	2023-02-19 21:01:40.219278+00	f	f
189	pbkdf2_sha256$320000$a00oMWL02Ex9tDR5pUr1HK$voONMOKFa0Q+ibbb++VHoDCJo+F3utBY8HwqmVmIG1Q=	2023-02-20 09:44:20.424836+00	f	+917738416403				f	t	2023-02-20 09:44:20.17338+00	f	f
190	pbkdf2_sha256$320000$QMy119WWHsSLsI3uBqujpt$wilaJwaajeeYT2QZZE9M0v+sEs4T04dyTvcpuVbi0ZM=	2023-02-22 02:11:24.751089+00	f	+919620355574				f	t	2023-02-22 02:11:24.495678+00	f	f
191	pbkdf2_sha256$320000$FvovN5zTtvYhHhQC6ENbbI$DmaJejqOQ5osZICzDyGoaqUWAbrfQG9w9YVieA09YNo=	2023-02-24 14:44:35.528492+00	f	+917410773939				f	t	2023-02-24 14:44:35.275875+00	f	f
192	pbkdf2_sha256$320000$19ZUqpCeQVMWGWQwrWu7VY$hMxE48arv3iAUes5B+u+Kjo3k1oVYWUS/Ht4E/ES8c4=	2023-02-24 15:20:23.88599+00	f	+919900049549				f	t	2023-02-24 15:20:23.635087+00	f	f
193	pbkdf2_sha256$320000$Kik4FN1QlnCAsOMtwcF7ZI$G7fa3fIrnldYI23jYWctbs/45POjnacls9bS3vP1984=	2023-02-26 15:50:59.51592+00	f	+919538504044				f	t	2023-02-26 15:50:59.254764+00	f	f
194	pbkdf2_sha256$320000$Y8PfpPItTu4PQAL3ICHs7R$meQ8wYWZo0iPT17LI/YESmYeqXhs8AOvnDuSrKHxHNk=	2023-02-27 18:47:22.561422+00	f	+918802482640				f	t	2023-02-27 18:47:22.30392+00	f	f
195	pbkdf2_sha256$320000$2aCGPurwLKAV6RLE6vGJ5U$CS2u60p8u78gTiJWs3fspb/nwq6HRjJE74AUQJvG20w=	2023-03-01 10:32:08.029738+00	f	+919599089359				f	t	2023-03-01 10:32:07.753897+00	f	f
196	pbkdf2_sha256$320000$gu8qqIeXfJcjamS6svUbDv$odC3SA1GLQmd6pooU9xi/KdDig4FzgjrSN8Oi2pi8r0=	2023-03-01 18:05:30.9514+00	f	+9108779107375				f	t	2023-03-01 18:05:30.695582+00	f	f
197	pbkdf2_sha256$320000$kK74pzcWGaivsovTfvvXin$gVE/F3fHLhhyMa6036Gu8zFI9SeMyBz1fbg96r1W6yc=	2023-05-27 19:12:51.134109+00	f	+919820019870				f	t	2023-03-02 18:29:27.875808+00	f	f
198	pbkdf2_sha256$320000$jkvlh3Ek3VgXM9aQzeFQJO$evSjvdS0LXdVzM5uCBfY0Cw96N18leaUeaQDear4G9A=	2023-03-05 13:02:39.275117+00	f	+918918646123				f	t	2023-03-05 13:02:39.011415+00	f	f
199	pbkdf2_sha256$320000$yBUBQtp1mbz9kXo47StAoL$jPb2eYBvJfNcZbGmmPtjZ8QME4kc6NXO+SWnDGmIonU=	2023-03-07 15:31:46.38179+00	f	+918291607095				f	t	2023-03-07 15:31:46.125022+00	f	f
200	pbkdf2_sha256$320000$bp8XIEFMOHzHohKef6Rbox$Ul2xD2fQyev1EwO3nA8GvzN5jbKjogmzAph7eodqRNM=	2023-03-08 07:43:13.698701+00	f	+919066413208				f	t	2023-03-08 07:43:13.426238+00	f	f
201	pbkdf2_sha256$320000$fYrneDVdKzjwsnH6uXw4W4$Z8geb/c/XtAD7wtnWG3HIme6jKPFS/hjkmYloajvJLw=	2023-03-09 04:04:04.189713+00	f	+919663918718				f	t	2023-03-09 04:04:03.936933+00	f	f
202	pbkdf2_sha256$320000$r095Ugy2LsuCLuV0o1dT6d$SHgdTMkJ4kMaV3MDgYtrUqJF7YMunud3e+PBBdgq0H0=	2023-03-09 06:59:24.392351+00	f	+917899901106				f	t	2023-03-09 06:59:24.138197+00	f	f
203	pbkdf2_sha256$320000$udyCT9NGgFvU7ROfzw6um2$jNKowH0+yJUDkDEmd1e+659UzMgbPEf0HKlSviBEa48=	2023-03-09 07:22:43.058147+00	f	+919486147471				f	t	2023-03-09 07:22:42.796956+00	f	f
204	pbkdf2_sha256$320000$pnTVs9lJ8HlNQttoiBV6y0$T5yrAGwwHK0pePvMJZUuIX65dxDzPfhnWT5WNl2yAOc=	2023-03-09 10:35:08.067745+00	f	+917099775383				f	t	2023-03-09 10:35:07.808647+00	f	f
205	pbkdf2_sha256$320000$JhPrPcxhgPp6wPyCQ5qNWa$y7OMnqwS3ijM2u9fnsE6C2bj/nVvKb6yZEMR0F/GjhA=	2023-03-10 12:26:11.030803+00	f	+919441959559				f	t	2023-03-10 12:26:10.749112+00	f	f
206	pbkdf2_sha256$320000$DD1n1eCGlLYTphEVm50YRD$X9QygkwPHL6aFi4I7MFsS0trYZ86moRFaogtiFHYk+s=	2023-03-21 06:28:40.19077+00	f	+919606716059				f	t	2023-03-21 06:28:39.903798+00	f	f
207	pbkdf2_sha256$320000$ublukBq5R7A2j5BYAe7lwh$u3nf7HkYH4ltbF+Bc4U5UBmsTnA+8IntwEU3Ce59xAo=	2023-03-23 09:29:25.415318+00	f	+918010884800				f	t	2023-03-23 09:29:25.115488+00	f	f
210	pbkdf2_sha256$320000$m8P1ZrCjOs3uQG7XmlXitv$NBHfd8P4PpLn0keeVaB80m6MpVM0/ey5rjtaT7+aqPQ=	2023-03-25 09:03:45.274386+00	f	+918147590248				f	t	2023-03-25 09:03:45.012694+00	f	f
208	pbkdf2_sha256$320000$FO4LapEeRsqUdJMKHsIQ2e$kshr0HeSrAgdB9L/9zkdbtgTjDxjMYYYGAjJrZSUIAs=	2023-03-25 04:16:05.591886+00	f	+919974066590				f	t	2023-03-25 04:10:13.918945+00	f	f
209	pbkdf2_sha256$320000$rGWcH1btNQH0ljGZbYIrnE$GO3nJQF9qRIYumQAEarp8/Rfk5tSB8JXlINgzxrBVdg=	2023-03-25 07:38:03.305358+00	f	+919606838497				f	t	2023-03-25 07:38:03.053528+00	f	f
211	pbkdf2_sha256$320000$wTshBWoydc3Z2cQ6lL8tw7$6HZXZjBjNew49PHtx1vnPg4maVR8aZeJagkFfGimDHQ=	2023-03-25 09:58:53.701565+00	f	+918547527431				f	t	2023-03-25 09:58:53.415709+00	f	f
212	pbkdf2_sha256$320000$EtddaHHRJelYOPoiyTXzZL$hU5J77hB9HermnnZJjjqC+mi/A7tNJauRPrFeRTd3jY=	2023-03-25 10:12:48.208066+00	f	+918792114497				f	t	2023-03-25 10:12:47.952163+00	f	f
213	pbkdf2_sha256$320000$FFEkWq4uUfKGLfmh4No7YW$aBrkIU13zqLHw2SfEHupkpTHBInLAweyZmoZnCQwrEo=	2023-03-25 10:47:06.692191+00	f	+919740614661				f	t	2023-03-25 10:47:06.431838+00	f	f
214	pbkdf2_sha256$320000$2OqBlHkuB96dEvOYHbXb4z$gQnnjA4P0/eWglSCh9Jw1M9kYUlcGDbliWtHTqRJL00=	2023-03-25 16:28:58.853685+00	f	+919953570882				f	t	2023-03-25 16:28:58.595591+00	f	f
215	pbkdf2_sha256$320000$Sc9uF6HX9dwwkpHiddi9AJ$VRMPis/928zamnszqI05HDXFV9HXVW0Yw/vuitFmnA0=	2023-03-26 08:49:29.397284+00	f	+919830283204				f	t	2023-03-26 08:49:29.144014+00	f	f
216	pbkdf2_sha256$320000$SFHtL7ssXvgkOi1tF4f7Tv$ExbH98W1GxZ4/fz+xalaAxNBImmoVsEtYMCNguSqb1k=	2023-03-29 17:22:00.729841+00	f	+919962179791				f	t	2023-03-29 17:22:00.476266+00	f	f
217	pbkdf2_sha256$320000$8kc8EQbcKv1dm7XyMDxyZS$RI0y2EmInLRuMh7D5F4m8nZc82ph8ZEeg1B0cL6TBQ8=	2023-03-30 10:40:15.245874+00	f	+918950143140				f	t	2023-03-30 10:40:14.989248+00	f	f
218	pbkdf2_sha256$320000$qh2KJBvVF0EJBxZr4zOZzD$cprYtLxIfMb1mFm8R2uEPLFvikYvXqxD7CvhU9oFrsA=	2023-03-31 16:32:32.703991+00	f	+919789992807				f	t	2023-03-31 16:32:32.416227+00	f	f
219	pbkdf2_sha256$320000$7wdXYFCkRYzLRZ02xsOS1E$qEph7aPVrCCmQ5v4GkVY43IitBIPCzGbVKzEoCPM2/Q=	2023-03-31 19:40:16.021372+00	f	+917817022826				f	t	2023-03-31 19:40:15.76779+00	f	f
220	pbkdf2_sha256$320000$zqT7Ppm2U5xBCZHvx8ShHJ$WyAzTjTNf6m9Mybo+EAsHPMo7Ul0KROUpL9QlLSc67U=	2023-04-02 08:35:21.974471+00	f	+919110659362				f	t	2023-04-02 08:35:21.716372+00	f	f
221	pbkdf2_sha256$320000$6dxjboGwTXzXQaCPRsnZNB$M0mURNLg1qNSztObyYwPHqR8Pl/C96Xb4zK9LL2f+Xg=	2023-04-05 03:54:59.18525+00	f	+917980588510				f	t	2023-04-05 03:54:58.907549+00	f	f
222	pbkdf2_sha256$320000$dKaRcxDl8ACHzFrnbdP14H$k89s8caQnkHEJVpRLw/IrvMas2X8fuRQxQxnLpGvHR0=	2023-04-06 08:29:59.599703+00	f	+919108311801				f	t	2023-04-06 08:29:59.332658+00	f	f
223	pbkdf2_sha256$320000$Pn5PQDMsAuW8jwtteRVWsN$qDVlwOotvqo8eiUG6SUI38FsOHulnHeQ43U2KuvVn/0=	2023-04-06 13:37:03.382665+00	f	+916304756025				f	t	2023-04-06 13:35:22.749255+00	f	f
224	pbkdf2_sha256$320000$9y4lTeCr1QhZQuE38F8i9s$x5c7wB82FYk6+r4O/6QRsoEWOgRZkcYCNwQd/NvvemE=	2023-04-06 15:08:47.799893+00	f	+919591893779				f	t	2023-04-06 15:08:47.515403+00	f	f
225	pbkdf2_sha256$320000$VLuM5jeyRWeSVxuCLZZnmz$1WxFEVXpFQ/WTIrwmprw9mEUfT8bS6StzrbYq0mPTnw=	2023-04-06 16:33:44.47979+00	f	+919481884950				f	t	2023-04-06 16:33:44.225765+00	f	f
226	pbkdf2_sha256$320000$YGLjrPEuIl6j8IMPyrh4SW$iyrg2IzezXpZjAqxgLPyhTkYTiHF3uwa8SjLBBHNSAU=	2023-04-06 17:46:01.350439+00	f	+918688781093				f	t	2023-04-06 17:46:01.098203+00	f	f
227	pbkdf2_sha256$320000$SkKLkHcTtZasMBbePOqpxr$x6WpxucZSokKNyxOYvnjyEkdGpshI9cNLvbdjnRP8Lk=	2023-04-07 01:36:15.355434+00	f	+919390234734				f	t	2023-04-07 01:36:15.103837+00	f	f
228	pbkdf2_sha256$320000$OKZzkCDnlROtjSalgABRxd$PLmF5PazWnjHPhNWxLN7hcE/ZLMmulaOcte4dDJnFMU=	2023-04-07 14:29:12.70504+00	f	+919310133213				f	t	2023-04-07 14:29:12.451303+00	f	f
229	pbkdf2_sha256$320000$syVXmzoxMuNAOBYysvXE0Z$i2GRqdJV0aoB5aZ8oEiFQfEoOyXO733IAWC362u5QpE=	2023-04-07 16:21:56.834547+00	f	+917842719903				f	t	2023-04-07 16:21:56.54632+00	f	f
230	pbkdf2_sha256$320000$hczfRnUhFrwpdkiiFHHRrT$Uw+72F7dMSXR/bKFBzTwkFjpx4ug4ZPHzBMX1C9Ut9s=	2023-04-07 21:27:21.044411+00	f	+918660815468				f	t	2023-04-07 21:27:20.788527+00	f	f
231	pbkdf2_sha256$320000$Rra86xrFDg20xSGCSxSMsi$/pqCRrdXZnuEsiQcNYrwT3UKx4R27gpzYI4smFmsEX4=	2023-04-08 05:43:31.484877+00	f	+918838408181				f	t	2023-04-08 05:43:31.202466+00	f	f
232	pbkdf2_sha256$320000$meoyJo968cmyMDM1nwVoA4$W2XFpnZ2czLDCdwdPwykecUjDUl2BgMFK+q/JZ+BWGU=	2023-04-08 12:17:34.045595+00	f	+919008134984				f	t	2023-04-08 12:17:33.788084+00	f	f
233	pbkdf2_sha256$320000$D3zCdpwUuaOYhf7nAnDhTj$yYZGkP4Wf2PDYDmueuaMEx4tCrJqmm+HmpDscvxPF4Y=	2023-04-08 15:55:54.546418+00	f	+917219510888				f	t	2023-04-08 15:55:54.263617+00	f	f
234	pbkdf2_sha256$320000$3dfRyRYyidbDB4QvLepRyR$bu/R7/0cIBDLON7LDCv1ZpgU24Rkt2xhbADFxbr3W+Q=	2023-04-09 13:48:33.394326+00	f	+918095940124				f	t	2023-04-09 13:48:33.140057+00	f	f
235	pbkdf2_sha256$320000$zVIUYr9pnW4MgQ0YSUszHG$Hx+KpvkyhCRH2gsDgZQYNGBnCai9P4h7nLwSmLojIbU=	2023-04-10 05:37:07.821366+00	f	+9108369843873				f	t	2023-04-10 05:37:07.566387+00	f	f
236	pbkdf2_sha256$320000$4WyilsyC9CFByLbHBDIhL9$UVkEkZxSG99577DS3AMw/auwh9gAZzIkF3PUHfEYZ/w=	2023-04-10 07:17:18.607689+00	f	+917013581967				f	t	2023-04-10 07:17:18.341258+00	f	f
237	pbkdf2_sha256$320000$km4SnwUGAMpRdLOVl2XsSU$UnyOppFItkwJ/DY81mEFMmXzHE8VIcR4/nQVImelKIY=	2023-04-15 06:29:23.041462+00	f	+919818083351				f	t	2023-04-15 06:29:22.75884+00	f	f
238	pbkdf2_sha256$320000$faphtqdoxkOjC5xMvEo4ek$Msx/Go3RqFv8auQ0dw8BUXEal+pf5LtqK5x06uuFP8w=	2023-04-17 19:09:41.737314+00	f	+919742772652				f	t	2023-04-17 19:09:41.485489+00	f	f
239	pbkdf2_sha256$320000$3Lc6ZAat25QfsYN9oaoANm$5aui3DETZW2m46JBgTGJ9cPUZNUILf6priXqDNr9Too=	2023-04-18 09:39:58.530156+00	f	+919424028237				f	t	2023-04-18 09:39:58.273227+00	f	f
240	pbkdf2_sha256$320000$zSYgQfLue7IFrqMBW6O8zo$ZPp90cvIHibwOTWEh2LgkREDLAA36hyTYOmzdR86nLo=	2023-04-20 10:38:30.743109+00	f	+919902587345				f	t	2023-04-20 10:38:30.482588+00	f	f
241	pbkdf2_sha256$320000$lh3OAvQZ9ZtE6bBueXY6Pi$y4vvoEnOjqzL4G3m1hw//bNIA1DsvkCuwY1zqqzpBeY=	2023-04-22 10:47:46.805642+00	f	+917749978730				f	t	2023-04-22 10:47:46.516296+00	f	f
242	pbkdf2_sha256$320000$X2NBDAvhj36eXFPUHXlAtv$JZHJRBCwf79/mfZoWc4Ts490LLNTNtPOeuA6u+pUy38=	2023-04-28 07:07:08.833562+00	f	+919902320577				f	t	2023-04-28 07:07:08.57106+00	f	f
243	pbkdf2_sha256$320000$T2JC6jxvaYn7dx5cJxhnH2$8bkUOXzgc/1Uszjq5HsMZILIltZiRWbgCulA0TV2WQk=	2023-04-28 12:46:59.790648+00	f	+919845831621				f	t	2023-04-28 12:46:59.502364+00	f	f
244	pbkdf2_sha256$320000$KOSrweVAeyxFgd2bygFLv0$MQbbmiXOafcnNWMUXs3Z/VAuuPBKdHqZfEwOnm5pE/o=	2023-05-05 08:03:42.23037+00	f	+917406841755				f	t	2023-05-05 08:03:41.952624+00	f	f
246	pbkdf2_sha256$320000$yJIx4e3tCgy1LqmqExG5Db$o+VA9FpXOWYd5nCoGmOJVVIJ4Qn4RFdvEZZyXhaUnFQ=	2023-05-11 05:06:47.077315+00	f	+919810509317				f	t	2023-05-11 05:06:46.813704+00	f	f
245	pbkdf2_sha256$320000$Z4fZYf6hbnsE4zVaCbXM5Z$VfEpsqhDrJeWKIL09eWx210BEiucDeTwskgXqcYehTI=	2023-05-07 03:31:48.29451+00	f	+918438771345				f	t	2023-05-06 13:31:10.734172+00	f	f
247	pbkdf2_sha256$320000$h4xBq1F896Xazqcca2ftWE$h2AwgANZ46yWEh0IL3xR6obd/IlA+O9JBWrgU7/CPxk=	2023-05-13 07:20:56.683714+00	f	+918142945124				f	t	2023-05-13 07:20:56.42507+00	f	f
248	pbkdf2_sha256$320000$Gv3h4qouuPKEI1MeOs6CY8$yZWuKGoob0/ruDHRDIGdZ0Gp5OMD25h80/wo8XiBnNA=	2023-05-15 06:46:57.160034+00	f	+918904363273				f	t	2023-05-15 06:46:56.90043+00	f	f
249	pbkdf2_sha256$320000$6OgGHmWpobPl0jUubFEM8C$ZIogkbpjwA01+kz88pEsE2xzkir+s7rmrckw8ZjmMp0=	2023-05-19 15:24:35.465657+00	f	+918618190733				f	t	2023-05-19 15:24:35.204108+00	f	f
250	pbkdf2_sha256$320000$FN9dnY2VOr13v6dJClJKjw$p6xc+lr+F1wBByH66UXGrzl5AwP42DxOWkNePk+GwZc=	2023-05-23 02:59:59.797674+00	f	+918658403748				f	t	2023-05-23 02:59:59.541671+00	f	f
251	pbkdf2_sha256$320000$p49BYhA8MokQbfQLayRrAp$Vz1t2vMQj3Gggal32oDBWU+5BBYKcyWh8Ri0ghnQkQI=	2023-05-27 11:54:08.337661+00	f	+918420986295				f	t	2023-05-27 11:54:08.07826+00	f	f
252	pbkdf2_sha256$320000$lsocjoXaS0TsSL8PNKoeVe$q0jv6jQtd2CXFPNRpW+jP98RORZOxrITGYY0nVx0JLQ=	2023-05-28 01:12:16.671304+00	f	+919353332501				f	t	2023-05-28 01:12:16.419215+00	f	f
253	pbkdf2_sha256$320000$kpjYmXxgsKLqHlO3zufEfk$RivQMQwt4+80UpjtAjN4hnA7LevxnYY1Z+AnWuGvCeg=	2023-05-29 21:46:51.166003+00	f	+918861607849				f	t	2023-05-29 21:46:50.888671+00	f	f
254	pbkdf2_sha256$320000$VTHuuQabXoq4vxMwqcNkoV$cTBDd0Gq62gaTMlX7IV7+65Z1kX+oBqc++ezX3f5UGg=	2023-06-01 08:02:33.659066+00	f	+919040509137				f	t	2023-06-01 08:02:33.393022+00	f	f
255	pbkdf2_sha256$320000$hXRPqR9WMucqC9BYWuXdE3$uAKo6ltG58p34rPklWXFmEdMCzfoQhvNa+Amz/vtKAo=	2023-06-02 17:49:59.275261+00	f	+916290048180				f	t	2023-06-02 17:49:58.984993+00	f	f
256	pbkdf2_sha256$320000$Y1KIE9Dvmce0YrC0J7EnEM$FdYj8dNYvIpwTKUYb28lQSOreqTH/6C8zV6AryAALAk=	2023-06-03 12:24:21.31946+00	f	+919449555809				f	t	2023-06-03 12:24:21.044075+00	f	f
257	pbkdf2_sha256$320000$vjj5sRVzHcho4bgudZRe8t$J54Erue4Td33DxhTc98xTMXKboZ4sx5gGI6jUyQTJBI=	2023-06-06 07:07:48.384421+00	f	+919137882347				f	t	2023-06-06 07:07:48.120255+00	f	f
258	pbkdf2_sha256$320000$PRDRUxCcWvl6OOH51x3x1Z$SHwBiJfHpPP5p+5BujGPRYg+VF7x1aBUJ3IIrQ3wjPE=	2023-06-09 12:24:06.504054+00	f	+917275987801				f	t	2023-06-09 12:24:06.237301+00	f	f
259	pbkdf2_sha256$320000$mx2JaWys8sF5S6Fp2gZygs$Djrw5ttD84vlVm1e3OrJ0T/IKM2lSxSqw0BB362UgQ0=	2023-06-10 17:19:34.252763+00	f	+918779247209				f	t	2023-06-10 17:19:33.971379+00	f	f
262	pbkdf2_sha256$320000$1kEmieHXzqexKKavwTd1yJ$SQPV+SDBrcVyaDGrCAaqxxGCBdsb/avLTbUi4W49pDQ=	2023-06-14 01:46:26.872746+00	f	+918511963300				f	t	2023-06-14 01:46:26.604717+00	f	f
260	pbkdf2_sha256$320000$BWrTXhsSKGw4Uls7OjBKBx$ROw5aylslJtGddO0R9zVi/M0ZgEWXIVi1sd1E81LVCE=	2023-06-11 21:28:56.61276+00	f	+919711896660				f	t	2023-06-11 21:23:34.080833+00	f	f
261	pbkdf2_sha256$320000$o9PN4cN3epCEaAOGf2VyN4$EQez83Nj0xGNTVKjyZl/EQV0Mmy/QNhGI1ZpaGdDkZE=	2023-06-13 01:15:19.783763+00	f	+919910622853				f	t	2023-06-13 01:15:19.524573+00	f	f
263	pbkdf2_sha256$320000$EwvkjRvzrHIet2MwGLD5Lg$rkLaQLOsYws/vi5jqCQOHDK/7nD9GYgqGjWg1rcyQTU=	2023-06-14 04:43:58.582814+00	f	+917406554966				f	t	2023-06-14 04:43:58.324269+00	f	f
264	pbkdf2_sha256$320000$3EUN1Y30XP4DTqBhQgUKV3$krG3UXUYZYQFVPy2gwBDYfd7brlMxBoYWF9e1DCPSsU=	2023-06-16 02:59:28.485854+00	f	+919633330047				f	t	2023-06-16 02:59:28.232149+00	f	f
265	pbkdf2_sha256$320000$Jq79FlasUP650QOw8vzkgo$k7ZaDDegXIWRPRkGZR+eoGCkTY67p2WdO9NEYwMss2E=	2023-06-16 09:14:14.423388+00	f	+917204000585				f	t	2023-06-16 09:14:14.167187+00	f	f
266	pbkdf2_sha256$320000$xtnUdLJcRWLPwNvgJqBNbE$gbNB6iJJDsPTCj8KpeMwa5PP9djjmXVLbLJ+t4da4Uw=	2023-06-17 12:38:38.952977+00	f	+916361553404				f	t	2023-06-17 12:38:38.695382+00	f	f
267	pbkdf2_sha256$320000$cGyXxY2m2uum3g1VS8R7l8$/fme9QUnGpO17zx8zMm+CYlip1H0AZYLksxoMQBhuNw=	2023-06-18 07:53:07.900902+00	f	+919310335747				f	t	2023-06-18 07:53:07.620252+00	f	f
268	pbkdf2_sha256$320000$qq8YFvSer3mq4s7BOdTin8$naoSJhp0rhwnibVvX9Xslq31ZQi/Lsq6PW2+NuI1k9o=	2023-06-20 04:35:55.828986+00	f	+919920970508				f	t	2023-06-20 04:35:55.569314+00	f	f
269	pbkdf2_sha256$320000$EjszOAzsodYa0TZnZgNkQz$HEMZ0lRAKQivvpmhkdClbh1WhyhQM9jvOXZaGgtdysI=	2023-06-22 08:48:14.23397+00	f	+919763036878				f	t	2023-06-22 08:48:13.976797+00	f	f
270	pbkdf2_sha256$320000$4JH7K1wFTH3kifGMz4ma0t$ImULhwXWTVRRUp/CyUEEH0jHyhFqfxn6UwVRm+MlFi4=	2023-06-23 11:39:02.548646+00	f	+917022294936				f	t	2023-06-23 11:39:02.268803+00	f	f
271	pbkdf2_sha256$320000$zwJxLlRYoRHDjq0bf25S8j$zHZ83+MxdEQvTGTI+xyHsI2Q0kK6ucXSRWtTbOnO3bU=	2023-06-25 03:32:16.606861+00	f	+919515118078				f	t	2023-06-25 03:32:16.351418+00	f	f
272	pbkdf2_sha256$320000$EZtRuNNdhFEsgEwbjJG3CL$v/oazaVAljfMx6Jl47j8hrpb+6yW32U2VY66SVOTCHs=	2023-06-25 03:32:32.468387+00	f	+919535649465				f	t	2023-06-25 03:32:32.169069+00	f	f
284	pbkdf2_sha256$320000$SJzpckN4UAEvv1S36yjRV8$o8f/tC3M3cEbQgc/s4x1uBGH+LKfMEbrlDpuaErNK9w=	2023-07-15 06:22:13.617228+00	f	+919886648823				f	t	2023-07-15 06:22:13.328223+00	f	f
273	pbkdf2_sha256$320000$CQCiAWO2NoepFIYeenAVqX$Y+cEpPMuJmG18U8qWDqVjCmGgbciihG/s11N67oD+ug=	2023-06-26 07:49:36.424162+00	f	+919742257777				f	t	2023-06-26 07:47:16.353471+00	f	f
299	pbkdf2_sha256$320000$0dz4cj33VsV5TEylFrOXkr$+V4DS4ktgesA9nP9UJLf36BXvasOs79ij6+jrfQIGys=	2023-07-23 07:37:31.327788+00	f	+919738557926				f	t	2023-07-23 07:37:31.071289+00	f	f
275	pbkdf2_sha256$320000$yehbYuGQTvtgQVNHtAYA9V$4Xd8ikReRfABhmHtD/NqJ4KGktxOlhtoEDZd9koEMdE=	2023-07-07 15:59:55.434016+00	f	+919845004624				f	t	2023-07-07 15:59:55.176282+00	f	f
276	pbkdf2_sha256$320000$7Oc7H77vLV3ZDfQbqRUxea$fK9xNOh9aHDgR2zhGoFa1gWA4jinum7tNXowmq0QU6A=	2023-07-07 19:03:29.574411+00	f	+918555937315				f	t	2023-07-07 19:03:29.320085+00	f	f
277	pbkdf2_sha256$320000$76YX6TJaTOgGS15fwUfL2V$tGFUE/H1rccLIxAANhp5ELrT6ZP697rCopOIiuX+LtY=	2023-07-08 15:48:30.426342+00	f	+918880710052				f	t	2023-07-08 15:48:30.170453+00	f	f
285	pbkdf2_sha256$320000$EbYH4x6nZundek0Um7pCWP$wD+IrKsQovjhhINZbJBhgdBBhcq9b9SVD20PW4e3qwk=	2023-07-15 15:55:08.596547+00	f	+919873585666				f	t	2023-07-15 15:55:08.341666+00	f	f
278	pbkdf2_sha256$320000$yjs413i88SH8e8mtdpHUU0$hsl+1UGyzM/l/R9W1EVEPFo/k1HTEn66Cqn9i94nkWQ=	2023-07-15 20:56:57.452296+00	f	+919380757116				f	t	2023-07-11 06:07:49.056896+00	f	f
286	pbkdf2_sha256$320000$edkTOrPe6Q5DZgG1XPSq8D$BXcpY8MMzz5on+KXM9YTuNEa/ZEs2yzAb/yNzGxBcbM=	2023-07-16 08:47:41.789484+00	f	+917760737853				f	t	2023-07-16 08:47:41.512792+00	f	f
279	pbkdf2_sha256$320000$8i2tK5T5TsfCoJ451dOlfR$EofQOXLZmbbfxw8LryUwThe8u9wRAob86BzjdSz6qzs=	2023-07-12 18:03:50.980637+00	f	+919686535897				f	t	2023-07-12 18:03:50.724815+00	f	f
280	pbkdf2_sha256$320000$BSI29iebNJBzaBDs3Q3Yhx$RoJ9MekwS7UHzCJ68orSX4Dh5WgpLIHd6hIcpYvnEUI=	2023-07-12 18:08:54.28154+00	f	+918073232017				f	t	2023-07-12 18:08:53.992993+00	f	f
281	pbkdf2_sha256$320000$b0tXDbXAQU6OI7FZiqRXV1$gC8eoBhH2e9HTpGUccw0y/jltUQVPpDoFveqwfM+BtU=	2023-07-12 23:36:44.661446+00	f	+919742643264				f	t	2023-07-12 23:36:44.373245+00	f	f
282	pbkdf2_sha256$320000$wdlsPRE76lGiAceGUFHc56$jeRJK8L3Qsjw4DOrHm9XxMtQIvQdGtCYZlbLstMeOe8=	2023-07-13 04:16:14.199794+00	f	+919886168946				f	t	2023-07-13 04:16:13.917861+00	f	f
287	pbkdf2_sha256$320000$khtOrP1pZmvl40CiM4as9V$rltEEVjQ37J+8HdeCKyHpbQzjFeeagYFW61+bF3m57I=	2023-07-17 07:34:40.831272+00	f	+919880326237				f	t	2023-07-17 07:34:40.573881+00	f	f
288	pbkdf2_sha256$320000$wT81CdFpRUrnBNMlJ0UBxo$X85aLWplGQlJPwEacJjfREXPjmVJvBP2zr39r1c6Sgc=	2023-07-17 12:45:09.735906+00	f	+918805435646				f	t	2023-07-17 12:45:09.484023+00	f	f
289	pbkdf2_sha256$320000$eh4WUADIIbhv2bX2MlntuC$6KwRC+0wfRcnOuS5FUsaYfJOGaqfFIwiHmHddsLD8lc=	2023-07-17 20:00:12.647396+00	f	+919066552688				f	t	2023-07-17 20:00:12.39113+00	f	f
283	pbkdf2_sha256$320000$gSy4Wap7XtqmS8uWJ36jUW$F18S7gATS6IYqVDtyuJCJUn/R29xmpkSA4MFxOC6w+4=	2023-07-13 19:24:41.961629+00	f	+919380002639				f	t	2023-07-13 19:24:41.705069+00	f	f
290	pbkdf2_sha256$320000$UhZzUfJytQ3dn8fZAviS2W$GEeBKKqrWEJkhVaFSe0fWPPY1teC/nNiFcQvsP0Ctp4=	2023-07-17 20:43:05.866665+00	f	+917003817950				f	t	2023-07-17 20:43:05.584155+00	f	f
291	pbkdf2_sha256$320000$aueAZDegFPJHJBZk54vt5V$auKTLsWrO5vIpI7earJxxj4wJYu8n+A6fbZXlKV9hoE=	2023-07-17 22:00:29.00179+00	f	+919535663916				f	t	2023-07-17 22:00:28.7477+00	f	f
292	pbkdf2_sha256$320000$KC5u5plZA9gz5Dz0gSmDNb$6JJ5zWk3phiYPfDKuSWDdSruBEjBUJe0zZFuz8q9TXU=	2023-07-18 05:18:25.606035+00	f	+919606349727				f	t	2023-07-18 05:18:25.349646+00	f	f
293	pbkdf2_sha256$320000$F2eVBfReEVabcyvxEUjLl6$aZJStJe3UylTp8fsd/prCkLx7PI9uJnfT4mPJY2gZbg=	2023-07-19 09:55:55.763839+00	f	+918884211145				f	t	2023-07-19 09:55:55.511278+00	f	f
294	pbkdf2_sha256$320000$vqDzo03esBormo84wf4SMc$58wURZY2HQww5eaIdezvs19bL5TGGANPAcRrvjoQweg=	2023-07-19 16:47:50.869056+00	f	+918431096996				f	t	2023-07-19 16:47:50.612137+00	f	f
295	pbkdf2_sha256$320000$Q726jWKfpINHteYaMsrsVM$UDG9fCZ3toIfb+YYmUF/QVvV2sHw+/gBO8D9OF9XQi4=	2023-07-19 17:01:38.39439+00	f	+918249275341				f	t	2023-07-19 17:01:38.11325+00	f	f
296	pbkdf2_sha256$320000$DmTOsWmgWsk803aYaJEdDa$DY2h+qnkodGeCO3F4Q318Xn8VAfL5cdeHT7GQswnC+I=	2023-07-20 07:33:46.690034+00	f	+917483129304				f	t	2023-07-20 07:33:46.418852+00	f	f
297	pbkdf2_sha256$320000$trtI5VmLILrpiusCBTsZD4$fgyeD+PAJBq81fCaoAuC4R5aB6eC1tHMhIjt825wOaU=	2023-07-22 11:02:50.012884+00	f	+918884003131				f	t	2023-07-22 11:02:49.752605+00	f	f
298	pbkdf2_sha256$320000$8wRwbG2jSmszt0y2rMJ06j$hbo5izia9EAtyCh8n9k0IvxtNJ3CiJzydCeu9O5igqQ=	2023-07-22 15:13:29.614584+00	f	+918100932886				f	t	2023-07-22 15:13:29.358503+00	f	f
300	pbkdf2_sha256$320000$fQx6vx5NdBD2yvcM0WZw48$mh27NI2BUZxLTVKXlo8g6MnZrVlP1qNpRtke7xN+pAc=	2023-07-23 11:08:58.808224+00	f	+918583089997				f	t	2023-07-23 11:08:58.548977+00	f	f
301	pbkdf2_sha256$320000$XVXwzDASAjJVozQTJHfw3n$Y+iiJFWOdBvSzjJL+WJi7V1+b4EW6fCyWOxbHJ9A2lU=	2023-07-27 05:00:43.726318+00	f	+917003032922				f	t	2023-07-27 05:00:43.467495+00	f	f
302	pbkdf2_sha256$320000$1pL6uO2G8nKqEeVI0WwLCc$j1MNWopgVqZ9JZTKhSYglgTsGbXrTJfSWCem6sRdD7k=	2023-07-28 18:52:10.342274+00	f	+917972306067				f	t	2023-07-28 18:52:10.053103+00	f	f
303	pbkdf2_sha256$320000$3kYwsONXcM2ybVFk83accV$tAOUNSpfwgV9wXBStnOuyMS4v1zf5alteVs10iwobD4=	2023-07-30 07:46:23.007106+00	f	+917760479709				f	t	2023-07-30 07:46:22.745282+00	f	f
304	pbkdf2_sha256$320000$8XBZ9TPxVSEA9vMrE503ao$HmPipe9OJyzreNW3LRo6Nrb1seZM+evzyCrbyFlIZuA=	2023-07-31 10:52:55.879911+00	f	+919775682676				f	t	2023-07-31 10:52:55.616537+00	f	f
305	pbkdf2_sha256$320000$kyUHNQlpRlzxYZ3HNiyrAe$//R2FdAJZDxG/FisdBWTl1jT0asgulDvMVebBIkutUA=	2023-08-03 19:29:31.551116+00	f	+916370614387				f	t	2023-08-03 19:29:31.287924+00	f	f
306	pbkdf2_sha256$320000$gae5OPt9DpR2Jyi3s714nt$YbZkjV75ijQgueFJ2a3hK4dt2LK3M05NKe/OsPTy0gs=	2023-08-07 11:23:20.046614+00	f	+918866698611				f	t	2023-08-07 11:23:19.784398+00	f	f
307	pbkdf2_sha256$320000$3p06CexnRze2ymZ3kYaXzB$iVd4Y32CajiagPtVmKC87siqehqBe9nZiQmdgDiimMA=	2023-08-11 06:10:43.606023+00	f	+918826313202				f	t	2023-08-11 06:10:43.343398+00	f	f
308	pbkdf2_sha256$320000$xGUdCXkuWV2S8hocf7eYUT$NqXsi384TsNuA0jHFnn3MBoUdI2yYLCRo+c8MZ4eAdg=	2023-08-12 14:52:33.306537+00	f	+918861717678				f	t	2023-08-12 14:52:33.052377+00	f	f
310	pbkdf2_sha256$320000$yzPBWx83gpnM2tpso2XPXo$HIXZagHjY3YJhrutNZ2Yg9BNleVVriVmPV+INUyOxDM=	2023-08-13 05:18:13.744104+00	f	+917644027816				f	t	2023-08-13 05:18:13.460365+00	f	f
311	pbkdf2_sha256$320000$g7Jy0NKhldwth1WIpcenLv$70DTh6yqzzWgGxm6wXZVLj2uaLWjnYD80+lb6xnd8KQ=	2023-08-13 18:59:02.397838+00	f	+919036825749				f	t	2023-08-13 18:59:02.146454+00	f	f
312	pbkdf2_sha256$320000$8F0MOuyzvrDvdaZUtxcumL$+CtOF6PTDK+2MBv0iuIPrsjRCcbXB1xzfYBatTPSAjU=	2023-08-14 14:21:22.146647+00	f	+917760063329				f	t	2023-08-14 14:21:21.889751+00	f	f
313	pbkdf2_sha256$320000$J89RXIpkuDYjeHG83ppNYf$vfaaHgLqPF5xoCdRW3ChvRMaNxsZhm5vZU3i8p0vsKA=	2023-08-15 12:19:17.211862+00	f	+918197407207				f	t	2023-08-15 12:19:16.926758+00	f	f
314	pbkdf2_sha256$320000$Dp63Zbswb2IgOkSwjyrN8N$m4oFbOLpnwDAEUwLK9JIFyccC3tkSGGQYmc74srNjXU=	2023-08-17 06:56:57.986444+00	f	+918249589637				f	t	2023-08-17 06:56:57.729924+00	f	f
315	pbkdf2_sha256$320000$TwfumzX8ATpa5O8X6gQ1qU$v9l5pllRAieeOb7AR5PSV2aQ7UXzhXX7+SFbAskbICk=	2023-08-19 01:34:59.546434+00	f	+919392774437				f	t	2023-08-19 01:34:59.282147+00	f	f
316	pbkdf2_sha256$320000$BFtIJCa2XLrmCOoW1fVLZe$saHsdrlYFn4DHkzrrbRTpF+o9msmAO71OJGbCr+5jiw=	2023-08-26 07:07:28.439935+00	f	+918553111104				f	t	2023-08-26 07:07:28.15727+00	f	f
317	pbkdf2_sha256$320000$HAxpiAzh4SXVTtdL2iCfAC$L9orHP+VyLXWpwtopXuIwXfUu6ZER/9pK3G2j1xI5bs=	2023-08-27 13:47:45.137942+00	f	+919353566977				f	t	2023-08-27 13:47:44.875288+00	f	f
318	pbkdf2_sha256$320000$JUNHHEAW0tXU6J6WVNkoZ5$pyT9zvQYiUDuKfiM6AXgHIJPofs9UpBb2YpfdvjKlYs=	2023-08-28 18:51:37.221291+00	f	+918792737019				f	t	2023-08-28 18:51:36.938343+00	f	f
309	pbkdf2_sha256$320000$2hzUgCABueicQOsD0ky4I6$MRM48wU4hq6OHrBhIxiwXTmB+43OxldwJz/suUwQtW4=	2023-09-09 14:16:51.289343+00	f	+917303160555				f	t	2023-08-13 02:09:14.360778+00	f	f
319	pbkdf2_sha256$320000$NLTgfldx3zhzHpXyIPU2hs$JYRGE/YjamKewkHy7M0JIFEkbwdTVuX0d7IRiarEwPk=	2023-09-06 03:05:39.525567+00	f	+917994819316				f	t	2023-09-06 03:05:39.240345+00	f	f
320	pbkdf2_sha256$320000$VQt45KPJw5Vbvpq9hOL5Ic$m7FU2uQ5e41WqUYWC6rQ8U9NyFkkDO5wxUX4EiXglLw=	2023-09-06 16:18:16.259621+00	f	+919880129430				f	t	2023-09-06 16:18:15.996339+00	f	f
321	pbkdf2_sha256$320000$PyOzGsfhPs5hWOUme01zsv$zqzwlecre/U+9B32tNsXbZCvGGlY8kKUk8VBM76BaYc=	2023-09-08 07:27:48.667305+00	f	+919538636115				f	t	2023-09-08 07:27:48.380037+00	f	f
322	pbkdf2_sha256$320000$3Zm65mFLnEo8BtIUWowZby$rgPCD22jQoNus5F2DwS0kE0onOUAcJqSLNm0xVEgpSU=	2023-09-09 15:38:43.740392+00	f	+918860749076				f	t	2023-09-09 15:38:43.456911+00	f	f
323	pbkdf2_sha256$320000$hQw1SrIcpd49UpInTVKq0M$ZTp26EfMMyjH16UMUJ0C/FILEjKHwX6lRZdypMFi9EM=	2023-09-17 13:54:35.479853+00	f	+918050657746				f	t	2023-09-17 13:54:35.18629+00	f	f
324	pbkdf2_sha256$320000$aNbDMYzJ2BcH34QsIPqHs9$qWOOvqyJQ+tsQqhSzh0qHinVzF12CWXYcIFSF2hat7U=	2023-09-18 14:26:31.367501+00	f	+917799478811				f	t	2023-09-18 14:26:31.083267+00	f	f
325	pbkdf2_sha256$320000$W1zgCarwrQw4ylDj4gC16C$KStpnjfqr6vg4Psla9KWfpvbwT+JXnaBD/Gw1pfXfEI=	2023-10-03 07:47:22.923561+00	f	+917760584006				f	t	2023-10-03 07:47:22.633678+00	f	f
326	pbkdf2_sha256$320000$ULZjmiuWep8UXbjfGmLCAO$i2B/7eT/jax3IzBpIdmwQS8RDyDhAmQ/RoKjSZVaj6Q=	2023-10-08 08:30:31.722911+00	f	+918329328152				f	t	2023-10-08 08:30:31.453138+00	f	f
327	pbkdf2_sha256$320000$edbgg2y0dhdXHsE6kfAxYm$inDNqpE5JGkiaFn0mI2xfG8cM20b2KW4HsXSomXt39k=	2023-10-08 18:20:28.197468+00	f	+919701407723				f	t	2023-10-08 18:20:27.945245+00	f	f
328	pbkdf2_sha256$320000$J7E65cqg3QlnR8mg2Ohv3j$TSTwtV5UgWA5+w1rI2ys+JRklmmpbB9VoPcVBYIvaSg=	2023-10-19 18:04:31.872941+00	f	+917204493728				f	t	2023-10-19 18:04:31.609001+00	f	f
340	pbkdf2_sha256$320000$jevC3WkKEn70SQed4b9UUR$B1pPuhvVptPKZfstft0QLoL+S/vBthyF5t8Gn/xUv9Q=	2023-11-24 15:19:01.147528+00	f	9695428701				f	t	2023-11-21 14:14:10.975179+00	f	f
351	pbkdf2_sha256$320000$IDAdO7lyNnUPmYq8Ic6s4u$N0rro7AJqRrgWJaGNpyoCDKOKFEM24ieY3WibjebXMI=	2023-12-08 08:15:09.033776+00	f	9916859281				f	t	2023-12-08 08:15:08.778539+00	f	f
338	pbkdf2_sha256$320000$3h24AS2mUKhoutGFkI5jjB$qFSZve/9VaxN4g/euriweaH7n2v9Ja8m+nvd4gYKYRI=	2023-11-19 12:47:27.203678+00	f	9929016320				f	t	2023-11-19 12:47:26.90955+00	f	f
339	pbkdf2_sha256$320000$XleFmoXfisHkbKSWJwCM7x$HoNqQWYcFI4WjSCSaLfoKqku+uh/kkpwKCcCZff7Upk=	2023-11-19 14:22:20.192515+00	f	1234567812				f	t	2023-11-19 14:22:19.877753+00	f	f
354	pbkdf2_sha256$320000$Kxg7Ct74ndMIzCsG9Oc6Aj$z/6C/uYlHCrSSze807gbr54i+E6IdZ5uqUlPpL2oTbU=	2023-12-08 17:18:52.956356+00	f	8904694946				f	t	2023-12-08 17:18:52.695261+00	f	f
352	pbkdf2_sha256$320000$7ktk5L4vktOgW8JX63deB8$bJ/ummiznmXmUkBct5FmcSUMsil1IgM/JwS6G9MOb5A=	2023-12-08 08:30:33.700255+00	f	8779987780				f	t	2023-12-08 08:30:33.405572+00	f	f
348	pbkdf2_sha256$320000$7qPUDFJFhG3MueEiKEeUjr$7/MDXGsDn9xvJDONIGhID+z5LNVMz2E+R9fjZva4t1o=	2023-12-07 09:37:45.459555+00	f	7039656114				t	t	2023-12-07 09:34:55.674246+00	f	t
333	pbkdf2_sha256$320000$oVGSv7vHfGYdmhix49z8Cw$bZQdPBtkEOc+osVKJZP5P37JTlM97YRy87W7PBC3B0s=	2023-11-18 18:11:52.312911+00	f	1234567894				f	t	2023-11-18 18:11:52.057257+00	f	f
334	pbkdf2_sha256$320000$zlLOu9loNnF8O7EXvD3Cuf$nOkvJghhHIKLQ4MTdzButja7ExyWl8YzJjSFpBLkOJU=	2023-11-18 18:28:31.100813+00	f	1234567896				f	t	2023-11-18 18:28:30.812491+00	f	f
335	pbkdf2_sha256$320000$mTjr8Egdgy78lDeHAs03zf$hOVHH5kbADxNj3U91SRPXy2kn5wWRkKKfs9RgBxh8Y8=	2023-11-18 18:33:35.6114+00	f	1234567895				f	t	2023-11-18 18:33:35.320431+00	f	f
336	pbkdf2_sha256$320000$FZn3v3s9ppZQn79mnjjnW0$6mCOqWsZOcrZE+omvjg2p9CQUI0LyxaplT9caz5tbwE=	2023-11-19 11:05:55.084583+00	f	1234567893				f	t	2023-11-19 11:05:54.793842+00	f	f
337	pbkdf2_sha256$320000$GCAyYSJCELEmA5DXHa6GO0$avZaMmM8OR3VGKHdCRsGfHD4zuYWQSkRIoM33k/ywGs=	2023-11-19 11:17:44.919034+00	f	1234567892				f	t	2023-11-19 11:17:44.620006+00	f	f
341	pbkdf2_sha256$320000$0jy4qJrivWvLz8zF4HY8Ii$p/HL0Oqr3q8/UNyvUPQPlGC4/Y8b3aruIqAcQ18V7w8=	2023-11-21 14:51:58.905136+00	f	8401221887				f	t	2023-11-21 14:51:58.645252+00	f	f
331	pbkdf2_sha256$320000$eS0wibeFCC1kgJ1CP68vhS$PeTYdSFN+5AKAB7XdGQCMUYNEsyQ+s2IWdfHGgxlARg=	2023-12-22 03:08:29.31725+00	f	9974372082				f	t	2023-11-18 17:44:25.065059+00	f	f
353	pbkdf2_sha256$320000$yx9eZt2FbUmzza2zfRbRFo$KCWoJpx48ygyHU9zulwKebv1kpplNSlNwhaENBtg/aM=	2023-12-08 08:45:14.92906+00	f	9052393393				f	t	2023-12-08 08:45:14.670548+00	f	f
345	pbkdf2_sha256$320000$XjgAq5PYSfk1AsEu2KkwKR$mvmvBMZ5S63I08Gwr8/IlDT2+q8FcXPXonasr2pa7II=	2023-12-01 13:16:10.232249+00	f	7899324542				f	t	2023-11-24 10:22:51.268599+00	f	f
342	pbkdf2_sha256$320000$iKI2OFPjOTYt1sGqQj5dcd$uWfxM5BOXLgeK3SpelM2+UBdaklI8MO8iQKmp1qdGWg=	2023-11-22 13:22:11.229643+00	f	8320783278				f	t	2023-11-22 13:22:10.936904+00	f	f
344	pbkdf2_sha256$320000$V87M0sloRqTLTK45PhUxoU$ysgqLOvxJGhZlpJmvJIXOXkUDITZiXrNE0qcsglH618=	2023-11-24 07:42:26.431974+00	f	9380757116				f	t	2023-11-23 07:00:18.471418+00	f	f
346	pbkdf2_sha256$320000$4jn2rhiXynLrKr1aEvTS6y$daWkp70v9dhJW4CoCCvQ65IEEiGgwalv3YsBz0cCM1M=	\N	f	7829701385				t	t	2023-12-04 11:48:14.530833+00	f	t
349	pbkdf2_sha256$320000$RlQu8FGcq3GexP0hmQ7HKt$BxqdZEVxcyq3okLC4hmQ7Ob36SQ8BT5M8GgZCxmz4vg=	2023-12-08 05:26:00.703303+00	f	9567553355				f	t	2023-12-08 05:26:00.445584+00	f	f
329	pbkdf2_sha256$320000$WyoXgiECszrKFjtbFcSlYc$gxE0GdR6kn442n9CSWeoZTMlxb86QpRXwIx8SuOZln0=	2023-12-10 04:56:56.281392+00	f	9999999991				t	t	2023-11-16 09:00:37.175015+00	t	t
343	pbkdf2_sha256$320000$snkZNhZDJmjwYQRMLruYZ5$EPNx6H9/1G3MknwegaH9LtpZUU+wUw5Oc9bFZ2Ewpjc=	2023-12-07 14:58:29.789834+00	f	9887445671				f	t	2023-11-22 15:39:36.223971+00	f	f
332	pbkdf2_sha256$320000$MJZYJc6pNR3yMwdskIw5Wz$AV0MkgubLDi7wNi5kctwC24OoSMjzkKVw6NHCPgvzYA=	2023-12-22 01:59:09.649757+00	f	1234567890				f	t	2023-11-18 18:06:38.605438+00	f	f
350	pbkdf2_sha256$320000$TmEceMNLlDiyHsMvittjmX$f+P3Yn+Qu0MwzessGccP2R9rAj8VubhuS2Ly2UUo/Pc=	2023-12-08 07:31:01.820764+00	f	9945019569				f	t	2023-12-08 07:31:01.53657+00	f	f
357	pbkdf2_sha256$320000$hZjR1wPGUSNRzOgaxI2Mf6$AH1o4WWbB8FfRNHn2RbW1EgAuFew6iXUB0Zi0YOl4M8=	2023-12-12 13:40:11.638216+00	f	9971622603				f	t	2023-12-12 13:40:11.382991+00	f	f
355	pbkdf2_sha256$320000$v17dvzfWi1uWD5B3xRlaaD$Oeut07nFxE7tixw4ULJ424JBiNqu2YvSDM9cxP4m7Ac=	2023-12-08 18:49:35.567123+00	f	9538504044				t	t	2023-12-08 18:43:49.389258+00	f	t
347	pbkdf2_sha256$320000$5pokQiUvK2rtMu68ACP6qR$8OmlQCorLHaggMoRzx91nryWQ90vkgsXE2ED+uGi1hg=	2023-12-09 14:42:02.435589+00	f	8147140944				t	t	2023-12-06 06:07:20.656698+00	f	t
330	pbkdf2_sha256$320000$JRAF8BUAaFM5MLWmGrP23Y$SxJLNXQ+tT0lBMhYGhQYbtS8FXV5suOUVM9ht1jDnP4=	2023-12-09 18:46:15.269316+00	f	9036608453				t	t	2023-11-17 06:18:49.810986+00	f	t
356	pbkdf2_sha256$320000$yBlBJgqsqmHCdbv8rzSnMK$aOBuo4dmcjUJrZF1VXDqAm+APjA8p1bsEpot8FD3OwQ=	2023-12-11 18:43:21.799746+00	f	8050651440				f	t	2023-12-11 18:41:18.997282+00	f	f
358	pbkdf2_sha256$320000$iLLLNZEbtYjVNxVVoCKFpj$g0J8wrYH7Ca7EIEVdrDiAzEatSiGWtxP0cmD86Ir1yc=	2023-12-13 05:02:12.390712+00	f	6364420668				t	t	2023-12-13 05:01:49.947467+00	f	t
359	pbkdf2_sha256$320000$FkUUjlJVpSRC4gteD4E1nM$j36Wg45mcbqVo/KMQPRRWzwVHfQG20KOqLf/+WKRG20=	2023-12-14 05:44:33.965694+00	f	9686788523				f	t	2023-12-14 05:44:33.706529+00	f	f
360	pbkdf2_sha256$320000$k5ppYahNn1cl1mrsNZIigq$BGAaB4pQ8bjCMQLcwiFdRvzJdIiYo6rl1800djXfhss=	2023-12-14 05:57:29.990459+00	f	9611813651				f	t	2023-12-14 05:57:29.73268+00	f	f
361	pbkdf2_sha256$320000$ZjuGpCYvmBaTwfBc2Zluzw$ES3YmKFSvhr0xL5KKI/2MHL6lPflhOVAMTxlHXSchnw=	2023-12-14 12:51:26.027725+00	f	9692717907				f	t	2023-12-14 12:51:25.745423+00	f	f
\.


--
-- Data for Name: auth_user_groups; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.auth_user_groups (id, user_id, group_id) FROM stdin;
\.


--
-- Data for Name: auth_user_user_permissions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.auth_user_user_permissions (id, user_id, permission_id) FROM stdin;
1	329	117
2	329	118
3	329	120
4	329	121
5	329	122
6	329	124
7	329	129
8	329	130
9	329	132
10	329	133
11	329	134
12	329	136
13	329	137
14	329	138
15	329	140
16	330	117
17	330	118
18	330	120
19	330	121
20	330	122
21	330	124
22	330	129
23	330	130
24	330	132
25	330	133
26	330	134
27	330	136
28	330	137
29	330	138
30	330	140
31	346	117
32	346	118
33	346	120
34	346	121
35	346	122
36	346	124
37	346	129
38	346	130
39	346	132
40	346	133
41	346	134
42	346	136
43	346	137
44	346	138
45	346	140
46	347	117
47	347	118
48	347	120
49	347	121
50	347	122
51	347	124
52	347	129
53	347	130
54	347	132
55	347	133
56	347	134
57	347	136
58	347	137
59	347	138
60	347	140
61	348	117
62	348	118
63	348	120
64	348	121
65	348	122
66	348	124
67	348	129
68	348	130
69	348	132
70	348	133
71	348	134
72	348	136
73	348	137
74	348	138
75	348	140
76	355	117
77	355	118
78	355	120
79	355	121
80	355	122
81	355	124
82	355	129
83	355	130
84	355	132
85	355	133
86	355	134
87	355	136
88	355	137
89	355	138
90	355	140
91	358	117
92	358	118
93	358	120
94	358	121
95	358	122
96	358	124
97	358	129
98	358	130
99	358	132
100	358	133
101	358	134
102	358	136
103	358	137
104	358	138
105	358	140
\.


--
-- Data for Name: authtoken_token; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.authtoken_token (key, created, user_id) FROM stdin;
42ecaba2cae3cea86f477723d08fc096a0a2e873	2023-01-20 05:58:53.944605+00	131
c0fa8230acebf1811438525e0aea5927514e269e	2023-01-20 10:20:17.046388+00	132
c7a5f53bc27764e340e44228c022a2ad35b83a53	2023-01-20 10:32:41.151717+00	133
8d97a2fc51907d6dc7408a19fbc5e63508bd7003	2023-01-20 10:33:14.902191+00	134
163de74ed7aeb8ec9d76bed0f5eaf09b004767b9	2023-01-20 10:46:17.324508+00	135
cdae55f39645054447a5c6012b1e335a69b20baf	2023-01-20 13:09:38.012401+00	136
e0dd5cae1dff04051a1702e2f9f618d274219c37	2023-01-20 13:12:39.369018+00	137
c0b8592ea14a7638a844339d515580d0f91be9e0	2023-01-20 14:29:52.140583+00	138
6b361fd7015b21c057952a59ff97ae062769d28e	2023-01-20 18:32:11.228875+00	139
bb5d824387a16ac71288bbae15e2ecbeaf14860b	2023-01-20 23:38:39.396044+00	140
417fe9bfcfc3faf710560319831969d1b34371eb	2023-01-21 05:16:20.053817+00	141
522de23785d465438abe7066337e36c09c9fc98b	2023-01-21 12:28:06.576404+00	142
86438d94c53229bade92bfe41f71e72a6433a0c1	2023-01-21 12:43:09.394865+00	143
ba5de356b08a4f3de36f5ca8b7a048d58365ae69	2023-01-21 17:14:23.547661+00	144
37682e0ebe786f0e3871a6558c33850fa7c711a0	2023-01-22 15:16:52.908395+00	145
ed24a7746bdb41babfc7ecc0d4d28630bd02c795	2023-01-22 17:54:02.710869+00	146
cf1c996d046c8c906b65d190ed8f3cfed7af2916	2023-01-24 10:50:18.941197+00	147
b117e82ac5229afb12a07d1c0519292ba32b18d5	2023-01-25 11:24:11.675842+00	148
d30f6155dd4ccc5a3cd24fd08c9fc15c577b5dbd	2023-01-28 06:33:51.319081+00	149
8982369fa48b581d465ffa7c5d358f8708fca79a	2023-02-01 20:53:30.205058+00	150
21e27994aa07b3d06db8fde6cfffa625bff5b11e	2023-02-02 06:06:56.65971+00	151
305a246b15c2139c8c2a0195fb114f2e13d607cd	2023-02-02 07:09:50.931993+00	152
359b6bc93d1bb4e9968ebb675facb5ad68c7bc79	2023-02-02 08:05:26.727597+00	153
41d1460c5ca76ea6545a1fef5e8d56d5e025e359	2023-02-02 11:55:46.957653+00	154
b1d9505167c687c83eba68fbf0c5f3ec9157e3ef	2023-02-02 12:30:50.016398+00	155
0da4d1b588e6362bcc86e29e25cc6fd60f49fc2f	2023-02-02 15:19:13.537449+00	156
f2440a337916e10fcedb593474159afd922472d0	2023-02-02 19:24:00.657812+00	157
6e24628632113cee7c8bc31d9a640ff23f625b1e	2023-02-03 08:53:08.166067+00	158
266bb89ac42dca83d26229782da33da6f71c725f	2023-02-03 16:24:47.159671+00	159
be2ba92e88a05c53d9f652d9f424b4789831384c	2023-02-04 02:48:44.083217+00	160
4f9ae6f07d594609cd0e83b7d459583916f0421b	2023-02-04 07:41:23.691388+00	161
932a488566be83acb01b811c4546667491a0e63a	2023-02-04 20:27:11.04928+00	162
b167b8425041cd477ae686f0104c8cf0187cff70	2023-02-04 20:44:56.934457+00	163
fe066480e0535be4c70d218f3383fabf74651d33	2023-02-07 14:24:22.23022+00	164
f28530f710cb0e6f47589cff81685712ec4d67f3	2023-02-07 14:33:41.604852+00	165
9fdab778061b3c0ca91f691781eeba763224d1f5	2023-02-07 16:41:36.389234+00	166
a9c9605fff362f9fe0932af4865ff16585924b12	2023-02-07 16:59:58.03482+00	167
68b7fb4a7457ad03f64581b49bff921b4316512c	2023-02-08 02:36:19.350534+00	168
42db5b829965a989bfdf92cf8df7194ea839e433	2023-02-13 11:45:36.916636+00	169
9728f9fff45f412d647aa523fa2487bb0d5672f9	2023-02-14 05:44:06.046576+00	170
edf0804ca99d0a6df271eec80dce799dcc9cfed7	2023-02-14 09:55:42.182674+00	171
32e92a4461ea9440eca50fb8d00b127042ad762a	2023-02-14 12:45:39.915623+00	172
f41771b47afbe0f6ee2cf6544c6372375e1e7ea6	2023-02-14 14:56:06.42064+00	173
226abe5f260632fc6ca285409f66065907dbeb70	2023-02-14 17:23:21.568985+00	86
d487eb35d0c87ce6f8927530b0b5e542f867772a	2023-02-15 05:46:22.766664+00	174
c1c70bcc3882b825519448a7d9e6e176d775e19d	2023-02-15 06:12:41.845061+00	175
6abeb34063b8eca258183e7f6bcacd83a3f13d7c	2023-02-15 15:52:03.426051+00	176
a7b24454dabdb0e153ce34e74c091df602879cb0	2023-02-15 18:22:41.206052+00	177
69ba23cabdd87e37afdc51b65f108103be38f83c	2023-02-16 11:30:24.4682+00	178
e6e41fe9f0f162d7ee2534323d5e954b552843b7	2023-02-18 04:44:43.313206+00	179
174220f19b299c109f66015d6ca0428da34a8ad9	2023-02-18 17:29:20.554876+00	180
973838006bc882dbb97a6ba06539cb616043ad64	2023-02-19 03:57:39.73649+00	181
7106eb55ac961bf0623e4c6bc83a528f17863914	2023-02-19 05:00:43.122905+00	182
888d19e3f3ee935157772453338f08aa0015d3c7	2023-02-19 06:18:14.88852+00	183
3c4aac4569e94cbfdb04c132354173b401e37d70	2023-02-19 08:32:46.274712+00	184
3e87ca7c26b83360a05b79772777a411b34f7cea	2023-02-19 12:37:09.624691+00	185
51321bcea3ccbdc30a9a68f43b9250efc322a841	2023-02-19 12:51:29.191593+00	186
a70841045eca7e4623e32b6258a68f2786dca9fc	2023-02-19 14:48:41.643216+00	187
72aed7c30fdecea0646a460bc81a4a67762e54d2	2023-02-19 21:01:40.466662+00	188
04e911f7f4977df9f0480dea7ec83ba64abdf75c	2023-02-20 09:44:20.418384+00	189
b23864d60180dd0e7943ee572edf3896123076ff	2023-02-22 02:11:24.744833+00	190
06aa599c1973d09f42be7b2192c9f03104e2d42f	2023-02-24 14:44:35.521819+00	191
462938dbc8e20f20020652f5e03e18180ae83815	2023-02-24 15:20:23.880207+00	192
cea949a36829ed1393c3303c91ea2a210cfa62a8	2023-02-26 15:50:59.509383+00	193
2d3e60773149e9988d528269b4da6829d1967ddf	2023-02-27 18:47:22.555151+00	194
aa14be44638b882f958c13055d139af40c9b6a53	2023-03-01 10:32:08.023473+00	195
3abcf5f3ec4c81b83ae3515584af17113eb8a9fd	2023-03-01 18:05:30.945474+00	196
4d1d054071ff0f1067c6f35fd9abfcc950ea22eb	2023-03-02 18:29:28.130382+00	197
7941bdcf09c46d5de1e0010d470c942042a97cab	2023-03-05 13:02:39.268379+00	198
d3304ca9fe0d4ffe50d94907a15b22071cf20c08	2023-03-07 15:31:46.372865+00	199
48c321f8231bf736233dabc0e4453d48aebe7e89	2023-03-08 07:43:13.691864+00	200
e503a33433509b26f27da197ed0d14124303269b	2023-03-09 04:04:04.183547+00	201
6a97bd295e6ea4725667508751e0828e9862b76a	2023-03-09 06:59:24.386349+00	202
4ac9874e5fdc5a531350de33c3a290365c3e75f0	2023-03-09 07:22:43.051574+00	203
e7dd424972e104c7251bed806fd0cbb42ed5773c	2023-03-09 10:35:08.061695+00	204
6c3eff926c87705289ce9bf536bb0f8dbdfaf0c8	2023-03-10 12:26:11.024595+00	205
ab3962f37f128578508372f658b2e6694f98eccd	2023-03-21 06:28:40.18036+00	206
04671f9ba9a01ac6d9275e4e87506fe52a1285f2	2023-03-23 09:29:25.403631+00	207
7e568a5f70a5d5b49293428614933f999fc26798	2023-03-25 04:10:14.170688+00	208
104a30adb4f693215867e5ec440583a6d5185c8a	2023-03-25 07:38:03.299074+00	209
c3de7b5585d5fc3732271e6aa919c03467433472	2023-03-25 09:03:45.266969+00	210
fce984995c05acec41aa7663c0fad771d88f4861	2023-03-25 09:58:53.695289+00	211
1f248c5e568b651b647c8215ab0f019c6e1994fa	2023-03-25 10:12:48.201658+00	212
2be6481129e3c289aa6418851a7cd72a35664f72	2023-03-25 10:47:06.686045+00	213
6a7babffa9a7d3fe105a2230ab6565e07c098afc	2023-03-25 16:28:58.847248+00	214
d06852055d02a160b6449c6b73a293c38a0f4b2d	2023-03-26 08:49:29.390808+00	215
80cf40fe1d1a181a9b3ee2cf41d7f1d7b9e8a0d1	2023-03-29 17:22:00.723475+00	216
3aa3861c4a364fdb81f44352fa6b84bcc95abeeb	2023-03-30 10:40:15.239517+00	217
824598ac670aa08030b2386ec1fd8432a97675ba	2023-03-31 16:32:32.697058+00	218
033ad9b7bd1071d3d360cf64b34b5d182bb6c368	2023-03-31 19:40:16.015265+00	219
52a6d29fb40fbc2296b357c917d242ff59e6be4f	2023-04-02 08:35:21.968115+00	220
cff6832fc7f72395a952dcbca398c30b70461919	2023-04-05 03:54:59.174711+00	221
ab1a85e2402e5d53c98659c694711664ac486d30	2023-04-06 08:29:59.586526+00	222
d78c6f0d16002d8939094c47793ab8f97bd7ccb0	2023-04-06 13:35:22.993968+00	223
89c411d12f1fbdd3e64ad0f1fdb63a7afd68f977	2023-04-06 15:08:47.79395+00	224
0811e63945694191dd5fa94330b5bed5041ee215	2023-04-06 16:33:44.473724+00	225
62b22aca6a2a1b56a461fe89299b2a607ce7456e	2023-04-06 17:46:01.344389+00	226
8ae88228f871726942ae5cf56cd37f27afaf4eb6	2023-04-07 01:36:15.349376+00	227
cb4f4e7854dc9151d0b0e7016a37d156ab95d999	2023-04-07 14:29:12.698829+00	228
7bd2491f53c1e62cf26cd2e2a8ba481c47f31887	2023-04-07 16:21:56.828004+00	229
9d7b44632661b20d39b1d61fac929a7b88476e62	2023-04-07 21:27:21.03851+00	230
91a953e1feae4a962a571d298a5cbaddd81936e6	2023-04-08 05:43:31.478739+00	231
66b7d0c46ab5ebb8ac885e947e55dc7861afc0a2	2023-04-08 12:17:34.039196+00	232
17fc48d6e4621da0bddb875f6bb3d7302d3e96b7	2023-04-08 15:55:54.540297+00	233
efde4ae9d4ab6ae9f5e8860d1739da0e5af8d027	2023-04-09 13:48:33.388058+00	234
f17260583ff69503a5250d3f05b50876c27a1cd9	2023-04-10 05:37:07.815025+00	235
3f16b348022c502831436ffabd560a0b175018d0	2023-04-10 07:17:18.601374+00	236
79e45efecc82e54ae1247733ebbb81e7c97a4e89	2023-04-15 06:29:23.034743+00	237
302b017bd74888179bc06c5bd0e1bda4002d4c81	2023-04-17 19:09:41.73119+00	238
60c55969a8265485e876a5446216f54ef28477ae	2023-04-18 09:39:58.524151+00	239
bf48b9a271ab89fc85fbdc59bda2353aa63565e7	2023-04-20 10:38:30.736868+00	240
3c7e31042dc6bcb6f2a03d4766d4a29cdd5099f8	2023-04-22 10:47:46.796758+00	241
3a12fb9572eda15c8a8cbdca603aefdf3575d086	2023-04-28 07:07:08.827629+00	242
2dfaa7e08425108acd0db344dcca2b8bdcb16ce9	2023-04-28 12:46:59.784143+00	243
7b2c8f77896bfa133676d674e6270a790b9fc8c3	2023-05-05 08:03:42.216318+00	244
db739e4150476c3c78c09a8e88e0b44ebd71f206	2023-05-06 13:31:10.979295+00	245
98fea4dfb859086f66fe8f169cd05aef9013f09d	2023-05-11 05:06:47.068616+00	246
dd19288652d6315e31d11f51c6d1af5554d5019f	2023-05-13 07:20:56.676125+00	247
504b2d608e88ec53ac7fb43727220e191050fa80	2023-05-15 06:46:57.153503+00	248
1221543f5563c9b33c1479a57e4d65a5db0a5e2c	2023-05-19 15:24:35.455247+00	249
357c521580adf029b805a4228662860a69b46288	2023-05-23 02:59:59.791396+00	250
bd23d865e8dfbdcb6c0a8264b3a65425b01ad18d	2023-05-27 11:54:08.330669+00	251
074e87ad6a2dbed6bafeb777d3d6e99dfbebcee9	2023-05-28 01:12:16.665417+00	252
7794b94e929d0fe610a6e9747d6c4dc47f3733fc	2023-05-29 21:46:51.159404+00	253
cc2ae1727072bdb707e871e4aaa032f11e9b35f8	2023-06-01 08:02:33.651177+00	254
295971c1e9cc7deb987680203f58dc3eacb93af1	2023-06-02 17:49:59.26781+00	255
47c30d41a897ddc4376a0809b48dc550414919c6	2023-06-03 12:24:21.312916+00	256
d9c653f63222eb0b07082df130e9b74c044aa27a	2023-06-06 07:07:48.378184+00	257
266d8f644d9cf18fc57082dbb1f6c9280d631586	2023-06-09 12:24:06.492081+00	258
5d3e228ac039736affd17838e6e21dc7bd2b8861	2023-06-10 17:19:34.246563+00	259
ce619d77735193d254852f0b1828720d3baf8018	2023-06-11 21:23:34.33242+00	260
42cb5a3c16226a0e6b230466174e05fe8f06b981	2023-06-13 01:15:19.776242+00	261
638c3eab90e27fdfb8d62a705c237257a52c996e	2023-06-14 01:46:26.863175+00	262
9cedfe2a38da7b3824d57f10c19d008c061b67bd	2023-06-14 04:43:58.576162+00	263
66bcfe09f954c5ca395f22731b2e8d0c62baaf82	2023-06-16 02:59:28.477123+00	264
a0b30e3dafaf1f4373dfa6e5cd19ff7a24d20d30	2023-06-16 09:14:14.417046+00	265
2f2bc5d66c7e2f9de92add1f8c3202d76a40ee57	2023-06-17 12:38:38.946715+00	266
39a2ac295ba913c12c5e38af8bfe781a07d0619e	2023-06-18 07:53:07.894649+00	267
35d5434f2ed35bf1495110e5a770142f18bc0f6d	2023-06-20 04:35:55.820781+00	268
bf1d48b69b240f3c1eaa0f0309e710f84854eeb9	2023-06-22 08:48:14.227653+00	269
1a7e71ae1667864d6d7306838c8b9bc737aa4131	2023-06-23 11:39:02.542486+00	270
8310226784b738592e28958d89cb61593469f5fd	2023-06-25 03:32:16.600407+00	271
71c9465d3773636dd6b940d38cc857fad2e29226	2023-06-25 03:32:32.461059+00	272
0164930dacac8b48295998bff3f75116f8bbf672	2023-06-26 07:47:16.609031+00	273
bda658117afec02d6fd6221b10f14b473025ad62	2023-07-07 15:59:55.427268+00	275
7ab33a8c4364a2a0388d03311a1c257febea79d6	2023-07-07 19:03:29.5684+00	276
fe145269b93df2da77a6ce02be31542833fff54a	2023-07-08 15:48:30.420195+00	277
130a951c77806b71d23704b9e4d8341492dd5d39	2023-07-11 06:07:49.31267+00	278
063e304e936138fd7974c89a6774679977ad2472	2023-07-12 18:03:50.97419+00	279
edca6a55d3637be341b92a856445f7af75761ace	2023-07-12 18:08:54.275002+00	280
f63baca1111d1373c09a22089e3218e6f5072667	2023-07-12 23:36:44.655281+00	281
46c815fda8b2f5f56666427defb3fcd2d92f2075	2023-07-13 04:16:14.193778+00	282
130069967c9f26657fae83b90bde352fe6ebd445	2023-07-13 19:24:41.955084+00	283
e53ef629d7a02ecbf947e9bcaf8125fe80b93578	2023-07-15 06:22:13.610747+00	284
feeb35902e1d1bda76cf2772b1a06d2802588e1b	2023-07-15 15:55:08.589798+00	285
4f207aee0ddbcfa5282fe11ee222879fec99b66b	2023-07-16 08:47:41.783019+00	286
5202c4d91a6ffeed2822cc11211b0e0b8c89bd5e	2023-07-17 07:34:40.824499+00	287
c8811562f2ebbbf3eb53e75e965a11ddc91cc11a	2023-07-17 12:45:09.729899+00	288
b839db863f548d29b61dbec8af6406e2dfdf7d85	2023-07-17 20:00:12.640977+00	289
7073dcc3e568bd723a9954589cb6cde8a3dca688	2023-07-17 20:43:05.860571+00	290
02b5a4f2329e40937456e741b1d582ab9dfd7536	2023-07-17 22:00:28.995433+00	291
e26dce12441f581b1ee74b28768978255430f73f	2023-07-18 05:18:25.600018+00	292
f4108bdb9fa25d23a09478614dbb9097cb04952b	2023-07-19 09:55:55.757651+00	293
9327d1172b28179de8b2f8785b7ef3633418669d	2023-07-19 16:47:50.863137+00	294
1ff36c95b74b90b5bd3bb526b85d1fe4156138e3	2023-07-19 17:01:38.388073+00	295
fec62d611489bea0182306d6333f6d255b5d69ee	2023-07-20 07:33:46.679572+00	296
d814b1521f911407515c0cde86a4f56466a63b5f	2023-07-22 11:02:50.006596+00	297
9db18160da3fe18cdb3c3675a1de78f0603f29da	2023-07-22 15:13:29.608444+00	298
e9ee403e6372eff6fdcdb42a97c0fcaba33d3973	2023-07-23 07:37:31.321819+00	299
a048251a5c6d72c1bebf2164b9adfec64fbfa2bd	2023-07-23 11:08:58.80176+00	300
1c04a7cc9e30a16f11083e5b367ecdaa711c8ea1	2023-07-27 05:00:43.717582+00	301
dddeb6c852b7eca3fd8926cd68b9f5053eba6ac5	2023-07-28 18:52:10.334239+00	302
60f7b21e5225aec84fdb038b1571edeedf8375b0	2023-07-30 07:46:23.000783+00	303
85dbe11844229524eda0a971e6822bb8351650aa	2023-07-31 10:52:55.873893+00	304
cf95565d0f5a8d1a2a201582031567ea1666c590	2023-08-03 19:29:31.54463+00	305
b64911dc8bd28ef96bceb116f22ccd1205dd85f1	2023-08-07 11:23:20.040357+00	306
8ad58eb96a6eb28c4d21203e49853847b97497fa	2023-08-11 06:10:43.595102+00	307
afc86b7bf29c9e02944d9a416c7dac5f5ebcb067	2023-08-12 14:52:33.300517+00	308
228174ae5f8032e1cb916d0a08ceda1a45cde866	2023-08-13 02:09:14.633823+00	309
188a86cf07027e0bbd339655ff0a93570f78f39f	2023-08-13 05:18:13.738078+00	310
2e8a295dfdc4e4b29d673809653c12ef146a2332	2023-08-13 18:59:02.391888+00	311
45c313cc3c40680f4d644621edd963e3bd658068	2023-08-14 14:21:22.140547+00	312
753047f0656754460e645e8297d91cd78b1a6cd5	2023-08-15 12:19:17.205535+00	313
aa393f418f41d04e8dc495035fb8ba7eb8918926	2023-08-17 06:56:57.979824+00	314
dc79b49c2a47ab6ac18bebd027cf0311c3503cff	2023-08-19 01:34:59.537197+00	315
7fdfbcac3620dee336bab9d42d1ffeac82f946c3	2023-08-26 07:07:28.419819+00	316
ab4d333ee83cd1e52b7c9f5b6b8a532352fbb021	2023-08-27 13:47:45.129845+00	317
e9d8506c9e03678e030eb6450ababa274a4d286e	2023-08-28 18:51:37.215402+00	318
b2fe96c4577cda1eb207649dcaf0861e7993c1a2	2023-09-06 03:05:39.519405+00	319
90b59e8a2615fa4970bcd2a21efd21af693c6d45	2023-09-06 16:18:16.25073+00	320
2a08e87e1488bc18c39594cc4f6fd3e712737a17	2023-09-08 07:27:48.660963+00	321
f633a2b26c7a660431a79399948ff3b2a2115ca2	2023-09-09 15:38:43.733889+00	322
4272b09769fea0877232b8d42accc367b35e87de	2023-09-17 13:54:35.46132+00	323
dafce5f136e2a7269cbe7f9a2051430e85d22d10	2023-09-18 14:26:31.361323+00	324
81520aef4fac08a7a5c0f50f40f4330665294f93	2023-10-03 07:47:22.904028+00	325
7d68a2450bc565ca56da280383519c0f6065de95	2023-10-08 08:30:31.711945+00	326
34e72006bac30c7d108112178b885ff0a647a166	2023-10-08 18:20:28.191538+00	327
1d01440bdb04a6617c74ba4d3195bccfb4167c16	2023-10-19 18:04:31.862444+00	328
3ef8667a52d85f3d3474498a01e80d21b46e6404	2023-11-16 11:45:32.755052+00	329
3303f6c09bdb35beec1e3566db8364d461b41a53	2023-11-17 06:46:38.508052+00	330
6a1f1e507ed4283be4fa16c65dcfd5a186bb5d47	2023-11-18 17:44:25.314634+00	331
9d1fa19db4da998ebaba7b9b46a2ceac3b8daed0	2023-11-18 18:06:38.855138+00	332
bc4e84a4c0e2e9d2ccd762dd7097f9fb4694e693	2023-11-18 18:11:52.306822+00	333
1496ffa867bed15d6a0f11d7def6c2a3ce00f36a	2023-11-18 18:28:31.091216+00	334
e8b0c2a2023bf81ddb0f028d2c895f7cd38507fd	2023-11-18 18:33:35.603598+00	335
0a2bfd947ea0ecc52a1d62e6bd44d8d49772d9fa	2023-11-19 11:05:55.077369+00	336
51e77d4678cdbc563758baba105558cc457a902f	2023-11-19 11:17:44.899742+00	337
1c8fbc4303490acd45b20465720a24ffd15551c1	2023-11-19 12:47:27.188272+00	338
320e06a9ffb1056e5328252b90b955f261d7dc18	2023-11-19 14:22:20.180498+00	339
04b319d967212a1f4a7d7ea371614f84a921f071	2023-11-21 14:14:11.229497+00	340
64f38de4223f42a99cc331be8ff452e4e4024968	2023-11-21 14:51:58.89687+00	341
0d918d87c7c60f4bc9d4ec17dd066ad0939dd730	2023-11-22 13:22:11.222543+00	342
640972d1c20d34722a561eadb020f054fda2fb26	2023-11-22 15:39:36.478214+00	343
6b69d2006cded8838f0a130f84ea2e0f246713a6	2023-11-23 07:00:18.750565+00	344
57ec751a99cd92507e3f19e04027789855a0376e	2023-11-24 10:22:51.524907+00	345
d26618e6558c8e30c22a108811a33ff0a2769560	2023-12-06 06:10:36.412547+00	347
4825ffe07146500187fcd8430a1e8a6eac3290a4	2023-12-07 09:35:44.327099+00	348
1421cd17c45ad5f4d8288237410045c846742ee8	2023-12-08 05:26:00.696161+00	349
9277325f6796639c18fca6afb1c41aa1f3e49433	2023-12-08 07:31:01.814812+00	350
cd776f842fc4999eebe71c3c379e4006364eaeca	2023-12-08 08:15:09.027692+00	351
688c15f047320c5542662290ee0b4dc02ba3cb52	2023-12-08 08:30:33.687073+00	352
ca72c319ba9934b212800249f8a2bca3ce77fc4f	2023-12-08 08:45:14.922854+00	353
ea477524ff44e8841e35f03cf213f4162b730679	2023-12-08 17:18:52.948455+00	354
c49807a30dc227a9c185999f370a4d45af97aab8	2023-12-11 18:41:19.255269+00	356
8a5bdfa4c20bc6a2f1bf4962666ba3c6096bc6bb	2023-12-12 13:40:11.632425+00	357
44e92383f31f3c34b935708d830c51413be6edc3	2023-12-13 05:02:12.393916+00	358
f0ee535d856e417978d80a1c948af696a03b3e71	2023-12-14 05:44:33.959633+00	359
786fd85c16bf5669e4a8a6e56fefab871d082893	2023-12-14 05:57:29.982486+00	360
6db2dfdc71cef566d801face2768913d890340cb	2023-12-14 12:51:26.018997+00	361
\.


--
-- Data for Name: chat_chatroom; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.chat_chatroom (id, static_id, created_at) FROM stdin;
18	da11b3e0-e32b-42d9-a6a9-2e36ca4fa232	2023-01-10 17:07:03.097511+00
19	cc8b81d6-28a5-477f-891a-7e825567cc39	2023-01-10 17:07:08.630058+00
20	d3175537-415f-42b4-86df-d03da38c7afa	2023-01-14 16:30:03.691208+00
21	f11b2212-b26b-4f9d-85c7-76caa4446e73	2023-01-14 16:32:33.688023+00
22	c3afef62-2197-40d3-b1c2-fb2bb2869804	2023-01-14 16:34:02.762231+00
23	55e855c4-6e42-4a52-9e74-4df3d9bbe2d4	2023-01-14 16:34:23.828272+00
24	857ab1df-438b-4a84-b8ce-ee7e21aec865	2023-01-14 17:25:48.005168+00
25	c64aecc5-60de-46bc-acec-82dcab56a68c	2023-01-14 17:26:08.436259+00
26	08643f5d-adb7-461a-940f-0d7eb5012df4	2023-01-19 09:02:21.927275+00
27	d5623fc2-1a52-44c3-9fe9-b90b91502759	2023-01-21 13:23:46.721612+00
28	ef6911bb-0a48-4dec-8a0d-ca817e9e9918	2023-01-21 17:38:52.521691+00
29	78509048-031f-413d-937c-7b9d6cfd69c3	2023-01-21 17:39:38.543549+00
30	ebdf4302-3e2f-4d7f-af20-325eca5a3e03	2023-01-21 17:39:42.430803+00
31	043f85d2-3503-4968-8cf9-2fcace3a470f	2023-01-22 03:55:14.005423+00
32	78291c96-ab8e-402e-8864-95c70c88cfa2	2023-02-01 20:56:50.105348+00
33	56c9d32c-d9a1-4e6a-90ab-cbd5021af689	2023-02-01 20:57:45.004966+00
34	99eebf31-434b-4dcc-b147-87a6da5ae796	2023-02-02 16:36:15.253949+00
35	60d900a8-10a5-4f71-8b7d-73b3e445d795	2023-02-04 05:19:48.188501+00
36	1231c282-fd94-4fd2-b849-d86b33e8ee7c	2023-02-04 21:39:26.916705+00
37	b8561ff8-d5e4-4aaa-99fa-446b5d9acae3	2023-02-09 13:11:57.991429+00
38	489e046a-0f53-40d8-8608-c465c92614a9	2023-02-12 19:18:09.012347+00
39	860ea2ea-ca1c-439c-9bc3-54105650d216	2023-02-15 16:03:59.018374+00
40	cf06da0c-eaab-4f54-b900-0be3325feb97	2023-02-15 16:04:44.314815+00
41	166dd9f8-1271-40af-a109-c52896745e2f	2023-02-15 16:05:29.571856+00
42	ccb3afd2-821a-481c-8494-6d77c42d9e39	2023-02-15 16:06:09.806265+00
43	d4bddcbb-d9a9-4a08-b67c-a7f5fe751a86	2023-02-15 16:06:15.818001+00
44	87073216-686c-4c56-8237-445cb81f6ccc	2023-02-15 18:37:43.66961+00
45	b9c19ccc-eff5-4dcc-9ecc-915cf44808a9	2023-02-17 05:17:27.240659+00
46	7f79d2ab-2088-42fd-a3b5-58afd9dc1587	2023-02-17 05:19:04.137577+00
47	7787e7b4-e92a-4c73-be27-aa9a1af4f071	2023-02-17 05:19:59.083932+00
48	daa978c6-9ad2-4ea5-b7cc-5613593f0327	2023-02-17 05:20:00.153096+00
49	dc11e45b-1d38-4ab5-9519-50e4f35e7cd6	2023-02-17 05:20:06.218048+00
50	47fb02dc-d657-4784-b1d1-7e4246dd59dd	2023-02-19 11:50:15.822531+00
51	e0a00b74-49f5-426b-a8bf-c1b0da486912	2023-02-19 12:10:13.473544+00
52	d708e299-68bb-443d-b1b7-f6ac6ae9a881	2023-02-19 12:29:52.042097+00
53	25dbef96-68cf-4214-9dbd-b69009a653c2	2023-02-20 17:19:39.705394+00
54	06ea7617-6a05-4cc7-b527-5c179cf4d162	2023-02-20 17:20:48.400555+00
55	28396020-2509-4ed2-b94c-62988a1793a4	2023-02-20 18:46:28.070332+00
56	7d711c79-9a48-4d91-94af-d46be2e5771f	2023-02-24 05:50:03.994315+00
57	abce9547-285e-46ea-bcfb-91c65bc9301f	2023-03-10 04:22:52.699097+00
58	ff8c3e7a-1c73-47b1-967f-185af01c140a	2023-04-02 04:18:32.480776+00
59	03f16f50-5e70-46d6-9e3b-24671eda4649	2023-04-15 10:36:03.698277+00
60	813805be-d464-40ca-9aa7-3c30d78d65da	2023-04-16 11:52:43.072987+00
61	01bf783e-eace-4a0f-9994-2b263d0bbb9f	2023-05-13 05:05:44.217208+00
62	6896b55e-781f-4376-aec8-62e8d879b8c6	2023-06-06 12:53:08.068939+00
63	15ef85c4-2f8a-4514-80cd-c36581228be1	2023-08-26 17:14:19.890378+00
\.


--
-- Data for Name: chat_chatroom_users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.chat_chatroom_users (id, chatroom_id, user_id) FROM stdin;
53	27	141
54	27	142
55	28	137
56	28	140
57	29	137
58	29	131
59	30	137
60	30	142
61	31	131
62	31	141
63	32	140
64	32	141
65	33	140
66	33	150
67	34	154
68	34	140
69	35	156
70	35	140
71	36	133
72	36	141
73	37	161
74	37	140
75	38	155
76	38	131
77	39	170
78	39	140
79	40	164
80	40	140
81	41	168
82	41	140
83	42	171
84	42	140
85	43	140
86	43	175
87	44	177
88	44	155
89	45	178
90	45	140
91	46	172
92	46	140
93	47	140
94	47	166
95	48	140
96	48	157
97	49	163
98	49	140
99	50	184
100	50	178
101	51	140
102	51	182
103	52	184
104	52	155
105	53	140
106	53	189
107	54	186
108	54	140
109	55	184
110	55	171
111	56	140
112	56	190
113	57	204
114	57	140
115	58	208
116	58	179
117	59	235
118	59	140
119	60	216
120	60	163
121	61	240
122	61	245
123	62	253
124	62	245
125	63	245
126	63	263
\.


--
-- Data for Name: chat_message; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.chat_message (id, static_id, created_at, text, chatroom_id, user_id, read, image) FROM stdin;
156	844cbbd9-aa53-434c-9619-4ae6637597b6	2023-01-21 17:40:17.328346+00	Can I start coming for a few weekends to meet the pup in your home? It will help getting the pup familiarised.	29	137	f	
157	a144aed4-5710-40e5-9dcb-1015b6bc1229	2023-01-21 17:40:32.24626+00	Sure	29	131	f	
158	68263d13-d331-4331-90f4-6e178e73243b	2023-01-21 20:08:27.946486+00	hi	30	142	f	
159	4ab357f9-46c7-47c8-a506-3a881a447966	2023-02-01 20:58:16.771399+00	Hi Sahil	33	140	f	
160	faffdc28-e426-4f76-98d1-010ea24d4bb0	2023-02-01 20:59:02.079517+00	Thank You for swiping on our pups. Let us know which pup would you like to adopt from us? 	33	140	f	
161	50f952c7-5a03-4cb4-8ddf-90eef20daf16	2023-02-01 21:00:24.991443+00	You have swiped on multiple pups of ours. So, let us know which one you are interested in. 	33	140	f	
162	b234fa17-781a-4aeb-9e35-8fba8d66ef8b	2023-02-02 16:36:30.676792+00	Hi Twinkle	34	140	f	
163	36c305eb-847e-4e54-a64a-ddbf70df533a	2023-02-02 16:36:35.146955+00	Good Evening. 	34	140	f	
164	415157f3-ade7-49fe-bc16-0e02706bea31	2023-02-02 16:36:54.692508+00	You have swiped on one of our pups. Can you tell me which pup do you like?! 	34	140	f	
165	e9d4719d-0990-451d-a9b4-1373fe82b5a1	2023-02-04 05:19:56.62407+00	Hi Partha	35	140	f	
166	dbeea9af-bceb-40c3-a77f-e31dafe6b92b	2023-02-04 05:20:21.372041+00	You have swiped on one of our pups. Please let me know which pup you want to adopt!? 	35	140	f	
167	8a76b4af-a515-4f92-a32b-0a3330f01977	2023-02-05 13:17:24.105186+00	Hi Twinkle. It seems you have swiped on Daina. Do you want to adopt the little one? 	34	140	f	
168	3a59a51a-6bef-4b96-937a-ef9d1f4a4f28	2023-02-09 13:18:34.727378+00	Hi Mikhail	37	140	f	
169	8888248d-504b-4e3c-a7c8-9c24ab6bf8d4	2023-02-09 13:18:50.447286+00	You have swiped right on our pup Roxy	37	140	f	
170	b2332c41-6926-46be-af4e-c5c168d599ca	2023-02-09 13:19:07.912095+00	Let me know if you want to take the adoption forward	37	140	f	
171	c110a46b-acd0-4099-95d4-eb39d18acb88	2023-02-15 16:04:09.885226+00	HI Parmit	39	140	f	
172	65e5ee99-2464-4027-be52-26dfc3c2efd7	2023-02-15 16:04:21.501325+00	Thank You for swiping right on Sophie and Daisy! 	39	140	f	
173	dba67378-8edd-49e7-afdc-8b2fcbc33133	2023-02-15 16:04:40.939357+00	Please let me know if you want to visit them or get a few more pictures of them	39	140	f	
174	f9d9e8af-3827-496d-9f58-bec10dd7277d	2023-02-15 16:04:54.565056+00	Hello Mam	40	140	f	
175	46e59a7d-2835-4f83-9c2b-e82ea4870392	2023-02-15 16:05:09.965101+00	Thank You for swiping right on Daina & Max	40	140	f	
176	77dbe4a3-9416-4a0d-b577-527364f542ea	2023-02-15 16:05:26.329633+00	Let me know if you want to meet them or want to see more pictures	40	140	f	
177	bfecf4cd-2749-47e7-9b51-a5bde11195c1	2023-02-15 16:05:43.085951+00	Hi Prathyusha	41	140	f	
178	1f9da80f-56d2-45f5-8e89-ded20afbdccf	2023-02-15 16:06:04.212866+00	Thank You for swiping right on Daina. let me know if you want to see more pictures or want to meet her	41	140	f	
179	f828f3a2-3de3-4eef-8fd4-53da69753fd6	2023-02-17 05:17:38.674821+00	Hi Pavitra! 	45	140	f	
180	f7d3cfe3-10e9-4004-bbac-bd155a1dae70	2023-02-17 05:17:57.866926+00	Thank You so much for swiping on Bruno, Sparky, Dora and other pups	45	140	f	
181	ae320891-55cd-43b8-b4a1-3b6a40a01140	2023-02-17 05:18:11.286931+00	Let me know if you need few more pics to conduct the adoption	45	140	f	
182	acf12cec-a1f7-4b38-b6af-062fc45a3be1	2023-02-17 05:18:22.77184+00	Hi Prithvi	43	140	f	
183	1b9447f3-bf80-4e47-a9f9-93d35c5fb11f	2023-02-17 05:18:43.796999+00	Thank You so much for swiping right on Bruno! Let me know if you want to proceed with his adoption	43	140	f	
184	21f4c943-f1e6-4b65-849d-32477f171c9b	2023-02-17 05:19:13.197783+00	Hi Anjali	46	140	f	
185	1a57ee33-2eb9-4f2a-b7ba-04b65846a814	2023-02-17 05:19:35.476709+00	Thank You for swiping on our pups. Let me know if you want more pics to see your selected pup	46	140	f	
186	c4929547-7144-4a16-9f65-041de16f4dc3	2023-02-17 05:55:43.805869+00	Hi, I need help from Mylopaws for an easier adoption process.I am a new pet parent. Can I keep talking to you as I start my pet parent journey?	45	178	f	
187	233d9b5f-d755-4c11-b3aa-d247b031bdc6	2023-02-17 05:55:54.264145+00	I liked Dora puppy a lot	45	178	f	
188	d5abc472-f707-4dcb-b153-9c116626ec7b	2023-02-17 13:32:33.685106+00	Yes Pavitra. Absolutely	45	140	f	
189	01a29483-770e-470d-81fc-89c938e091ee	2023-02-17 13:33:18.556484+00	Let me share a few more pictures of Dora with you so that you can finalise Dora	45	140	f	
190	f8ee36ae-76fb-40e1-9d80-c2cbf0bd2af4	2023-02-17 13:39:33.811224+00	\N	45	140	f	image_picker8014771270282290076.jpg
191	ae6680c4-8299-4212-8e4d-91fea73f2ead	2023-02-17 13:41:08.912528+00	\N	45	140	f	image_picker2256535307573173658.jpg
192	6c52a76c-f1bd-49cf-b398-4a3c4f9e0e52	2023-02-17 13:41:13.210767+00	\N	45	140	f	image_picker1462647922095589302.jpg
193	1aa5deaa-3994-4d2d-b69b-8c94d7c40954	2023-02-17 13:41:38.595289+00	\N	45	140	f	image_picker3128939472550329155.jpg
194	862e7055-8f95-44ba-b843-9dbaaac41d63	2023-02-17 13:41:50.216395+00	Do you want to start coming for a few weekends to meet the pup in similar surroundings? It will help getting the pup familiarised? 	45	140	f	
195	f5f54e6e-2ce4-410c-922b-6eab3fef5a7d	2023-02-17 14:03:10.209929+00	Yeah, thank you so much 	45	178	f	
196	99f0706d-b2d8-481e-bf9f-04259d188776	2023-02-17 14:03:30.888409+00	Where exactly this puppy stays?	45	178	f	
197	a0a25d9a-b9c2-4a74-948e-320e5fdf1abb	2023-02-17 14:05:22.6561+00	The puppy is in our shelter in BTM 4th Stage, the full address is:\n\nNo 1, 6th Cross, Royal Residency Layout, BTM 4th Stage	45	140	f	
198	4400e9f4-4ad9-45d6-adc9-20b9b54a3c9e	2023-02-17 14:06:04.3693+00	If you would like to share your contact info, I can get in touch with you over a call or WhatsApp and take the adoption forward. 	45	140	f	
199	ee35e0c4-9a93-4b59-9a98-ae0f9b5f58ee	2023-02-17 14:06:17.489287+00	okay, how can I contact you	45	178	f	
200	9840670b-4fb3-4f41-b638-3742a10ef8f6	2023-02-17 14:06:46.593927+00	Thank You so much for swiping on our pups Animesh. Please let me know if you would like to take the adoption forward. 	49	140	f	
201	c65906cb-628c-46d4-bb60-0b38a871a890	2023-02-17 14:07:02.229842+00	Thank You so much for swiping on our pups Pankaj. Please let me know if you would like to take the adoption forward. 	48	140	f	
202	3ea7bc45-423d-4085-848b-68c67f0fdd13	2023-02-17 14:07:17.814449+00	Thank You so much for swiping on our pups Atharv. Please let me know if you would like to take the adoption forward. 	47	140	f	
203	a4402bdf-f271-4fd4-aa2f-a820b809093e	2023-02-17 14:07:47.440923+00	I am available at +91-9887445671. You can either call or Whatsapp me	45	140	f	
204	720a5918-292f-4acd-8fff-2808ff9dedbd	2023-02-17 14:08:49.279113+00	Sure, Your good name pls	45	178	f	
205	388c0f97-c413-4eae-ab17-0aa4e46e823f	2023-02-17 14:09:19.486933+00	My name is Kush Gupta. 	45	140	f	
206	49f2b90f-b3ce-4efa-b3d3-5f55e830a14a	2023-02-17 14:09:39.024281+00	I am the Secretary & Trustee of Mylos Rescue	45	140	f	
207	02f726e7-8537-408f-9af6-22fda0682e30	2023-02-17 14:10:49.174383+00	Okay sir, Good to know	45	178	f	
208	134016f0-0c85-4867-9286-8f9033d9af94	2023-02-17 14:11:07.082026+00	I am really looking forward to see Dora and you start a pawfam together	45	140	f	
209	a1aff106-5503-4c86-bafb-56a01f27ffc8	2023-02-17 14:11:35.955471+00	Likewise 	45	178	f	
210	9fc472ff-8f66-44ab-8c3d-d7cd5c97e751	2023-02-17 14:11:38.001207+00	Could you kindly share the adoption process and charges 	45	178	f	
211	29043f42-e619-4482-8276-871fb5063a2f	2023-02-17 14:12:09.330788+00	It is completely free of cost. You will have to fill up an adoption form before the adoption is completed. 	45	140	f	
212	d590f8b7-3850-465a-9cb9-a0068f4a7a60	2023-02-17 14:13:01.967157+00	Okay sir	45	178	f	
213	a7ad4abc-1059-4ab8-81e0-26a03d21478e	2023-02-17 14:13:19.835466+00	How to take care of Dara?	45	178	f	
214	62d0795f-c937-4dea-8e56-492cec439aba	2023-02-17 14:13:44.882405+00	Like she is a puppy and what should be feeded 	45	178	f	
215	44a23c7b-8db4-49f9-a456-b39bc73057df	2023-02-17 14:14:44.379355+00	Currently the diet is basic chicken and rice twice a day. We do add a few vitamins and other basic supplements for a balanced diet	45	140	f	
216	cdee1617-2119-4837-bb01-ca91c1f2b513	2023-02-17 14:15:23.523817+00	You can also purchase a training manual that Mylopaws Team has made. It will help you with handling and management of your pup since you are a first time pet parent	45	140	f	
217	f6d60bfb-63a0-4e65-a018-ce81f4157219	2023-02-17 14:16:17.517177+00	Okay sir, Happy that I can this support from Mylopaws	45	178	f	
218	226812f1-1117-43b8-9dd8-e1ccc40e12ea	2023-02-17 14:16:31.757727+00	Absolutely! 	45	140	f	
219	4ed675c3-b3df-4337-8022-17bb6ba398fe	2023-02-17 14:17:04.312557+00	Let me know if you would like to meet Dora before finalising	45	140	f	
220	9fedf7c3-756d-48fe-8e15-779807b4aa92	2023-02-17 14:17:30.882711+00	We will also help you in getting all the information and support needed to take care of the pup	45	140	f	
221	403170e8-8adf-4584-bc57-c90d7760c596	2023-02-17 14:20:25.193565+00	Okay sir, thank you	45	178	f	
222	479c4fb8-d0a0-4762-80d7-57b634eb2677	2023-02-17 14:21:04.488899+00	Will meet Dora once before I finalize 	45	178	f	
223	9e4c819b-378e-40ce-9eff-9aa79fb9b9d5	2023-02-17 14:21:16.859609+00	Sure. absolutely. 	45	140	f	
224	c6e8234e-788d-4525-9381-aebe3d4500e6	2023-02-17 14:21:49.289571+00	Let me know when you plan to come and meet Dora. 	45	140	f	
225	5ea8a93c-a755-4b06-be7f-d55e7a1c507c	2023-02-17 14:22:17.448069+00	We will arrange the timings and make sure Dora is all ready to meet you as well. 	45	140	f	
226	6c74651a-a669-479d-aaab-8be33d5c39f0	2023-02-17 14:24:02.366293+00	Will inform you within this weekend	45	178	f	
227	6aaee684-aaa4-4aa3-9679-ae5f58c3a84e	2023-02-17 14:24:18.878107+00	Sure. perfect! 	45	140	f	
228	2f689342-d446-4c7c-979a-bd23f50d8da9	2023-02-17 14:24:27.993794+00	Thanks a lot again Pavitra	45	140	f	
229	099a4b21-9834-4388-a93a-9efc682e9610	2023-02-17 16:52:37.130542+00	My Pleasure🤗	45	178	f	
230	ca92abc6-da16-4211-837c-658af51bf5a7	2023-02-19 11:50:34.698668+00	hello 	50	184	f	
231	2dd9e133-5b38-4cd4-b3fe-db00d7feb9d8	2023-02-19 11:50:35.776509+00	Hi,	50	178	f	
232	c5b8bdf0-5f18-46b4-9f1f-6327a5a7ed46	2023-02-19 11:50:40.504094+00	are you looking to adopt? 	50	184	f	
233	acb38cde-1b01-4881-b0a4-a49d349b7841	2023-02-19 11:50:49.15826+00	Can I know more about Cola?	50	178	f	
234	7180c8d7-5265-48cd-b4a2-7376140660bd	2023-02-19 11:50:52.873976+00	sure 	50	184	f	
235	fc0134f2-d7e3-4528-96ae-569a141ec88e	2023-02-19 11:51:12.114276+00	actually we are medical students and we take care of the dogs in our college campus 	50	184	f	
236	49248c3a-4b06-4d14-b391-8e67f5c6f65f	2023-02-19 11:51:49.778324+00	Oh okay	50	178	f	
237	258a5c66-11a5-4b20-b3c5-c676ad582c1c	2023-02-19 11:51:50.087262+00	We have been taking care of Charlie a female dog since many months. She gave birth to 4 puppies. 	50	184	f	
238	84c0dd4c-35ca-44af-bcba-ea2f447a82c2	2023-02-19 11:51:58.939143+00	out of which 2 have gotten adopted and 2 are available 	50	184	f	
239	bb3f7f95-c7f4-44f0-a953-03994a790979	2023-02-19 11:52:13.079063+00	Cola is a male puppy, he is very naughty and active. 	50	184	f	
240	e5939e30-7c2f-4775-b718-1f3ed212fce0	2023-02-19 11:52:34.812077+00	He is around 55 days old. Was born on 23rd December 	50	184	f	
241	4fe038ec-620d-48e4-9bae-70cd21781d3d	2023-02-19 11:52:48.243757+00	we have given the 1 St dose of vaccination and 1st deworming. 	50	184	f	
242	5ec3b65f-087e-47fd-91ec-0c48614756ec	2023-02-19 11:53:21.472242+00	I wish to adopt Cola, Now how can I adopt him	50	178	f	
243	20559988-93dd-4cfa-b957-0461f74b08b0	2023-02-19 11:53:42.19915+00	sure 	50	184	f	
244	c114912f-0c38-4dd1-8066-663804b9fd7d	2023-02-19 11:53:51.584538+00	I think it's better if we continue on WhatsApp 	50	184	f	
245	4d6856f5-ad86-4c2f-92a2-a16e4877a808	2023-02-19 11:53:59.999025+00	you can call me on 6304167940 	50	184	f	
246	fc9c131f-7678-4f4e-8ed6-440110dc2caf	2023-02-19 11:54:22.134207+00	That's good to know	50	178	f	
247	4c1395b2-658f-4d53-a59b-27907a803de7	2023-02-19 11:54:59.535843+00	Sure, thank you!	50	178	f	
248	4a3531aa-8982-45d6-b365-001f054ffcfd	2023-02-19 11:55:33.250667+00	sure 	50	184	f	
249	076e13f8-0a2b-4e60-a878-096d6dd7c538	2023-02-19 12:13:50.29874+00	are you a resident of Hyderabad? 	50	184	f	
250	36cc7274-d551-4386-87e6-18a901b147bd	2023-02-19 12:16:25.063977+00	Hi Nisha. Thank You so much for swiping right on Roxy, Brownie, Sophie & Daisy. Let me know if you would like to take the adoption forward. 	51	140	f	
251	29b85f29-3378-44c0-9b07-111480c58aec	2023-02-19 12:33:48.065897+00	hello	52	184	f	
252	e69d40ff-f561-43ca-91bb-23363b233ebe	2023-02-19 13:14:24.708224+00	share some photos of coco	52	155	f	
253	9206ea91-4710-44fa-b6e0-9b146e83d6b5	2023-02-19 13:15:56.012431+00	sure	52	184	f	
254	c186c841-984d-45b1-a62d-30cd5a3ba45b	2023-02-19 13:16:55.304733+00	\N	52	184	f	image_picker6679776867138570613.jpg
255	f480208d-8565-4f69-ad8c-601a3d3b7bfa	2023-02-19 13:17:01.565211+00	\N	52	184	f	image_picker2071002545051253658.jpg
256	079e30a9-18b0-47ed-b351-3a40284b74cc	2023-02-19 13:17:06.897112+00	\N	52	184	f	image_picker8402186120586835354.jpg
257	d3cbb763-8c63-40f7-972c-97380356ae31	2023-02-19 13:18:19.680686+00	\N	52	184	f	image_picker8687896662859950644.jpg
258	d49060e1-4d32-4571-98d4-f502a7c2fbf6	2023-02-19 13:18:24.509236+00	\N	52	184	f	image_picker3540154250487968455.jpg
259	56cbad31-dddf-403c-a4c8-f603f614ef14	2023-02-19 14:11:17.977813+00	No, I stay in Bangalore 	50	178	f	
260	e9b6d1fd-1162-46a6-8031-364d03389671	2023-02-19 14:15:34.972898+00	oh 	50	184	f	
261	c2f88dba-f379-4604-9b99-a22f69a416de	2023-02-19 14:15:38.024317+00	I'm from Hyderabad 	50	184	f	
262	d1c8d9ca-6bd3-408c-a836-206e82a8bf20	2023-02-20 17:19:49.114808+00	Hi Deepak	53	140	f	
263	1d38908b-5abc-47d6-a3aa-45af7cdcc130	2023-02-20 17:20:34.775162+00	Thank You so much for selecting Bruno, Sparky and other pups. Let me know if you would like to take the adoption forward. 	53	140	f	
264	0d2a006b-d884-4137-8b9b-840c6512cb00	2023-02-20 17:21:26.320677+00	Hi Thejesh. Thank You for selecting Brownie, Stella, Sophie. Let me know if You would like to take the adoption forward	54	140	f	
265	afb3fa59-08db-4ede-995a-343403f5e8b1	2023-02-20 18:52:02.275504+00	hello	55	184	f	
266	43ad7831-c9a9-48ee-9d33-526c23975f6c	2023-02-24 05:07:50.345849+00	Hi Pavitra. Good Morning. Let me know if you want to visit Dora	45	140	f	
267	cb96e93e-b763-47f3-8434-8618788c163f	2023-02-24 14:57:25.984138+00	Hi Liji	56	140	f	
268	b181eaeb-72a8-404c-8c93-7ef198899741	2023-02-24 14:57:44.217748+00	Thank You so much for selecting Roxy, Brownie & Sophie	56	140	f	
269	e071f162-a4fc-4959-90f5-b5b6fe304155	2023-02-24 14:58:10.374442+00	Let me know if you want to meet any of them and then decide to adopt them	56	140	f	
270	8d013ee5-eda8-4375-9292-7efb1650f6e4	2023-03-06 18:36:51.535633+00	Hi Anjan	42	140	f	
271	fbfe55c1-ef5e-49a1-82b4-8978e67ba5ae	2023-03-06 18:37:32.662197+00	Thank You for swiping on Daina, Sam and other pups. Let me know if you would like to take the adoption forward	42	140	f	
272	5bf28212-ded8-4bf9-8de5-ad7d95230fbd	2023-03-10 04:23:44.7462+00	Hi Pompi. Good Morning. Thank You for swiping on Bruno. Let me know if you want to meet him to think about adopting him! 	57	140	f	
273	386da4f2-ec95-4e81-8495-e9a72049da5e	2023-04-02 04:19:00.221342+00	hello 	58	179	f	
274	1cc47724-9a20-441d-8157-baba66f0f38e	2023-04-02 04:19:08.623789+00	r u looking to adopt any puppy	58	179	f	
275	49ea568f-a9cc-4eb0-a2b5-943fedab85dd	2023-04-02 04:20:00.814905+00	7003017716 pls WhatsApp 	58	179	f	
276	4597d1bf-e59b-40cf-8d9b-6872978bf164	2023-04-16 11:52:57.744934+00	hello 	60	163	f	
277	6ea10774-d95a-47d3-948a-73afde2031d8	2023-04-16 13:56:10.792416+00	please let me know the correct time to discuss 	60	163	f	
278	0c23e1a0-9885-470a-a6ef-187787bedd5f	2023-05-13 05:07:19.821209+00	Good morning. Are you looking to adopt Whiskey?	61	240	f	
279	263097fe-1ddc-43d0-8e54-e878898d0ec2	2023-05-13 05:08:24.825336+00	his details	61	245	f	
280	f70444d1-b677-4750-beb4-09e2a4db2d75	2023-05-13 05:10:13.287496+00	Whiskey is a long haired indie. He's a completely indoor cat and is currently on Royal Canin wet and dry food. He is social and gets along easily with people. Having said that, he isn't necessarily cuddly. If he wants you to cuddle him, he'll come to you but if not, he prefers sitting by himself. Also, he has a lot of energy which means he won't sit in one place all the time. He needs to play and expend that energy.	61	240	f	
281	5a96ee54-5496-4f7e-b617-08d338872e5d	2023-05-13 05:11:12.171777+00	ok ma'am	61	245	f	
282	06f6ab68-c51e-443e-bc0e-39f7d3d7458f	2023-05-13 05:11:18.984034+00	I vl let you know	61	245	f	
283	1697519d-0608-4c67-aa1b-3b135dfd86e4	2023-05-13 05:12:11.880441+00	sure 	61	240	f	
284	7d05a9d1-1c5c-432e-b8cc-087546b4bb3d	2023-06-06 12:55:00.972335+00	hi	62	245	f	
285	d24f86d5-4e35-4491-95af-1b931890f63c	2023-07-12 03:48:08.830119+00	Do you want to start coming for a few weekends to meet the pup in similar surroundings? It will help getting the pup familiarised.	31	131	f	
286	515c64b9-9abd-4ebc-9de1-b8f8825b512b	2023-09-02 09:50:52.821225+00	hi	63	245	f	
\.


--
-- Data for Name: coupons_coupon; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.coupons_coupon (id, code, discount_value, redeemed_status, description, created, updated, user_id) FROM stdin;
\.


--
-- Data for Name: django_admin_log; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.django_admin_log (id, action_time, object_id, object_repr, action_flag, change_message, content_type_id, user_id) FROM stdin;
593	2023-02-14 17:23:59.347729+00	87	pet_admin	2	[{"changed": {"fields": ["Job", "Photo"]}}]	18	86
595	2023-11-14 08:19:30.812449+00	1	test	1	[{"added": {}}]	27	86
599	2023-11-14 16:07:58.93499+00	1	test	1	[{"added": {}}]	28	86
601	2023-11-16 11:40:36.689491+00	1	test	1	[{"added": {}}, {"added": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/Screenshot_2023-10-25_053851.png"}}]	30	86
605	2023-11-17 03:56:26.73149+00	3	Dog Experiences	1	[{"added": {}}]	27	86
609	2023-11-17 06:16:13.247294+00	3	Pet Boro	1	[{"added": {}}]	28	86
613	2023-11-17 06:16:54.756519+00	7	Billy's Cat Litter	1	[{"added": {}}]	28	86
617	2023-11-17 06:17:39.265576+00	11	Aruani Petstop	1	[{"added": {}}]	28	86
621	2023-11-17 06:34:04.792582+00	2	gms	1	[{"added": {}}]	29	86
625	2023-11-17 06:43:32.323617+00	3	Hatchback upto 10 km	1	[{"added": {}}]	30	330
629	2023-11-18 06:45:45.046273+00	11	Travel -> Air Travel	1	[{"added": {}}]	27	86
633	2023-11-18 11:48:31.126959+00	13	Dog Boarding -> Koramangala	1	[{"added": {}}]	27	86
637	2023-11-18 11:49:56.067464+00	16	Dog Boarding -> Hormavu	1	[{"added": {}}]	27	86
641	2023-11-18 12:00:18.111682+00	6	Hatchback upto 25 KM	1	[{"added": {}}, {"added": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/4_WL6RqgL.png"}}]	30	330
645	2023-11-18 12:07:00.648415+00	10	SUV upto 15 KM	1	[{"added": {}}, {"added": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/8_zs2pOA1.png"}}]	30	330
649	2023-11-18 12:10:33.117046+00	14	SUV above 30 KM	1	[{"added": {}}, {"added": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/12_VSI2fQ5.png"}}]	30	330
653	2023-11-18 12:21:58.408367+00	18	Handler & Helper	1	[{"added": {}}, {"added": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/14_iliUNl7.png"}}]	30	330
657	2023-11-27 05:23:31.704168+00	1	test	2	[{"changed": {"fields": ["Is deleted"]}}]	30	86
661	2023-11-27 14:13:42.362903+00	14	Simran x Mylopaws	1	[{"added": {}}]	28	86
665	2023-12-01 07:24:56.736315+00	22	Gold Homestay - Large Paw	1	[{"added": {}}, {"added": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/19.png"}}]	30	330
669	2023-12-01 07:26:24.946242+00	23	Platinum Homestay - Small Paw	2	[]	30	330
673	2023-12-01 07:30:57.514434+00	27	Resortstay - Medium Paw	1	[{"added": {}}, {"added": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/24.png"}}]	30	330
677	2023-12-01 07:46:37.019711+00	22	Gold Homestay - Large Paw - Sarjapur	2	[{"changed": {"fields": ["Name"]}}]	30	330
681	2023-12-01 07:47:00.979649+00	26	Resortstay - Small Paw - Sarjapur	2	[{"changed": {"fields": ["Name"]}}]	30	330
685	2023-12-01 08:18:46.485549+00	21	Gold Homestay - Medium Paw - Sarjapur	2	[{"changed": {"fields": ["Description"]}}]	30	330
689	2023-12-01 08:19:25.994246+00	21	Gold Homestay - Medium Paw - Sarjapur	2	[]	30	330
693	2023-12-01 08:20:57.200188+00	24	Platinum Homestay - Medium Paw - Sarjapur	2	[{"changed": {"fields": ["Description"]}}]	30	330
697	2023-12-01 08:22:39.237717+00	20	Gold Homestay - Small Paw	2	[{"changed": {"fields": ["Name"]}}]	30	330
701	2023-12-01 08:23:59.688798+00	24	Platinum Homestay - Medium Paw	2	[{"changed": {"fields": ["Name"]}}]	30	330
705	2023-12-01 08:24:22.577123+00	28	Resortstay - Large Paw	2	[{"changed": {"fields": ["Name"]}}]	30	330
709	2023-12-01 08:25:20.573913+00	28	Resortstay - Large Paw	2	[{"changed": {"fields": ["Description"]}}]	30	330
713	2023-12-01 08:26:02.059913+00	25	Platinum Homestay - Large Paw	2	[]	30	330
717	2023-12-01 08:28:32.282537+00	28	Resortstay - Large Paw	2	[{"changed": {"fields": ["Price"]}}]	30	330
721	2023-12-01 08:29:31.119224+00	26	Resortstay - Small Paw	2	[]	30	330
725	2023-12-01 08:30:32.16721+00	23	Platinum Homestay - Small Paw	2	[{"changed": {"fields": ["Price"]}}]	30	330
729	2023-12-01 08:57:03.007376+00	1	https://adopt-back.s3.amazonaws.com/media/ads/Mylopaws_App_Ads.png	1	[{"added": {}}]	38	86
733	2023-12-05 11:22:39.004914+00	21	Dog Food -> Dehydrated treats	1	[{"added": {}}]	27	86
737	2023-12-05 11:58:18.092566+00	15	Pawtbelly	1	[{"added": {}}]	28	86
741	2023-12-05 12:23:18.061404+00	17	Purrpals Cat Boarding	2	[{"changed": {"fields": ["Is deleted"]}}]	28	86
745	2023-12-05 12:23:49.052137+00	11	Aruani Petstop	2	[{"changed": {"fields": ["Is deleted"]}}]	28	86
749	2023-12-05 12:24:10.319854+00	1	Fluffy Paws Resorts	2	[{"changed": {"fields": ["Is deleted"]}}]	28	86
753	2023-12-05 12:27:09.10027+00	22	Dog Food -> Supplements	2	[{"changed": {"fields": ["Name"]}}]	27	86
757	2023-12-05 13:28:42.501396+00	25	Dog Experiences -> Pharmacy	1	[{"added": {}}]	27	86
761	2023-12-05 13:44:32.881365+00	29	Cat Experiences -> Toys & Accessories	1	[{"added": {}}]	27	86
765	2023-12-05 14:05:20.683527+00	31	Cat Experiences -> Grooming	1	[{"added": {}}]	27	86
769	2023-12-05 14:23:08.905039+00	32	Dog Experiences -> Cleanup	1	[{"added": {}}]	27	86
773	2023-12-08 14:33:04.041929+00	31	Amazing multiprotein Combo	1	[{"added": {}}, {"added": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/Lite_lOO3Lxa.jpeg"}}, {"added": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/chicken_plate_0fcf42fa-b453-4375-8b62-f4391fb5a589_K41Plvf.jpg"}}, {"added": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/chicken_veggie_free_meal_VtdRyDF.jpg"}}, {"added": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/chicken_chunks_meal_plate_wjnJ84K.jpg"}}, {"added": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/grain_free_plate_753301c3-6e84-4334-a8ba-8dfee1cac64f_mLfqPWy.JPG"}}, {"added": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/Gizzardoats_qlcTdsm.jpg"}}, {"added": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/Fish_UPr1Z5h.jpg"}}, {"added": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/lamb_plate_1k5G9ZV.JPG"}}]	30	347
777	2023-12-08 14:40:23.491953+00	31	Bonver	2	[]	30	347
781	2023-12-08 14:57:54.750864+00	31	Bonver	2	[{"changed": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/refrigerate_Q7Q0E28.png", "fields": ["Image"]}}]	30	347
785	2023-12-08 19:06:52.787835+00	32	Bangalore to Outstation	1	[{"added": {}}, {"added": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/Hyundai-Alcazar-suv-interio-top-2-all-1120x600-2.jpg"}}, {"added": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/images_ev4RFrV.jpg"}}]	30	355
594	2023-07-16 08:19:44.902085+00	274	+918147434091	3		4	86
596	2023-11-14 08:19:48.74888+00	1	KG	1	[{"added": {}}]	29	86
600	2023-11-14 16:09:10.501719+00	1	test cat	1	[{"added": {}}]	27	86
602	2023-11-17 03:48:34.743474+00	2	Mylopaws	1	[{"added": {}}]	28	86
606	2023-11-17 04:03:25.99159+00	4	Cat Experiences -> Cat Litter	1	[{"added": {}}]	27	86
610	2023-11-17 06:16:23.077914+00	4	Paws Retreat	1	[{"added": {}}]	28	86
614	2023-11-17 06:17:06.085937+00	8	Pet Chefin	1	[{"added": {}}]	28	86
618	2023-11-17 06:25:10.200342+00	6	Cat Food	1	[{"added": {}}]	27	86
622	2023-11-17 06:34:13.071941+00	1	kg	2	[{"changed": {"fields": ["Name"]}}]	29	86
626	2023-11-17 06:44:17.595171+00	3	Hatchback upto 10 km	2	[]	30	330
630	2023-11-18 06:59:35.634904+00	12	Travel -> Train Travel	1	[{"added": {}}]	27	86
634	2023-11-18 11:48:39.006404+00	7	Dog Boarding -> Whitefield	2	[{"changed": {"fields": ["Category img"]}}]	27	86
638	2023-11-18 11:57:57.088362+00	4	Hatchback upto 15 KM	1	[{"added": {}}, {"added": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/2_gpUEhQT.png"}}]	30	330
642	2023-11-18 12:01:37.701249+00	7	Hatchback upto 30 KM	1	[{"added": {}}, {"added": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/6_VQa4eWz.png"}}]	30	330
646	2023-11-18 12:07:53.642331+00	11	SUV upto 20 KM	1	[{"added": {}}, {"added": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/9_LVirZPv.png"}}]	30	330
650	2023-11-18 12:15:29.736622+00	15	Complete Air Travel	1	[{"added": {}}, {"added": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/Hatchback.png"}}]	30	330
654	2023-11-18 12:23:58.810169+00	19	Complete Train Travel	1	[{"added": {}}, {"added": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/Hatchback_9K3Ka7e.png"}}]	30	330
658	2023-11-27 10:42:35.110628+00	12	Pawtbelly	1	[{"added": {}}]	28	86
662	2023-12-01 07:01:56.574951+00	2	Time4Tuna	2	[{"changed": {"fields": ["Is deleted"]}}]	30	330
666	2023-12-01 07:25:12.994426+00	21	Gold Homestay - Medium Paw	2	[{"changed": {"fields": ["Price"]}}]	30	330
670	2023-12-01 07:27:50.349666+00	24	Platinum Homestay - Medium Paw	1	[{"added": {}}, {"added": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/21.png"}}]	30	330
674	2023-12-01 07:31:42.791673+00	28	Resortstay - Large Paw	1	[{"added": {}}, {"added": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/25.png"}}]	30	330
678	2023-12-01 07:46:42.8436+00	23	Platinum Homestay - Small Paw - Sarjapur	2	[{"changed": {"fields": ["Name"]}}]	30	330
682	2023-12-01 07:47:06.515113+00	27	Resortstay - Medium Paw - Sarjapur	2	[{"changed": {"fields": ["Name"]}}]	30	330
686	2023-12-01 08:19:05.05732+00	22	Gold Homestay - Large Paw - Sarjapur	2	[{"changed": {"fields": ["Description"]}}]	30	330
690	2023-12-01 08:19:31.590637+00	22	Gold Homestay - Large Paw - Sarjapur	2	[]	30	330
694	2023-12-01 08:21:10.910123+00	25	Platinum Homestay - Large Paw - Sarjapur	2	[{"changed": {"fields": ["Description"]}}]	30	330
698	2023-12-01 08:22:45.522378+00	21	Gold Homestay - Medium Paw	2	[{"changed": {"fields": ["Name"]}}]	30	330
702	2023-12-01 08:24:07.764288+00	25	Platinum Homestay - Large Paw	2	[{"changed": {"fields": ["Name"]}}]	30	330
706	2023-12-01 08:24:30.87929+00	25	Platinum Homestay - Large Paw	2	[]	30	330
710	2023-12-01 08:25:38.725851+00	27	Resortstay - Medium Paw	2	[{"changed": {"fields": ["Description"]}}]	30	330
714	2023-12-01 08:28:04.224349+00	26	Resortstay - Small Paw	2	[{"changed": {"fields": ["Description"]}}]	30	330
718	2023-12-01 08:28:59.916477+00	27	Resortstay - Medium Paw	2	[{"changed": {"fields": ["Price"]}}]	30	330
722	2023-12-01 08:29:51.455834+00	25	Platinum Homestay - Large Paw	2	[{"changed": {"fields": ["Description", "Price"]}}]	30	330
726	2023-12-01 08:30:41.827794+00	20	Gold Homestay - Small Paw	2	[{"changed": {"fields": ["Price"]}}]	30	330
730	2023-12-01 15:30:49.18364+00	1	0.00	2	[{"changed": {"fields": ["Delivery cost"]}}]	36	86
734	2023-12-05 11:27:22.949831+00	22	Dog Food -> Supplements for dogs	1	[{"added": {}}]	27	86
738	2023-12-05 12:02:09.886785+00	16	Purrpals Cat Boarding	1	[{"added": {}}]	28	86
742	2023-12-05 12:23:22.057069+00	16	Purrpals Cat Boarding	2	[{"changed": {"fields": ["Is deleted"]}}]	28	86
746	2023-12-05 12:23:53.603146+00	10	Wags n Wonder	2	[{"changed": {"fields": ["Is deleted"]}}]	28	86
750	2023-12-05 12:24:17.05454+00	3	Pet Boro	2	[{"changed": {"fields": ["Is deleted"]}}]	28	86
754	2023-12-05 12:27:14.68026+00	21	Dog Food -> Dehydrated Treats	2	[{"changed": {"fields": ["Name"]}}]	27	86
758	2023-12-05 13:31:29.594909+00	26	Dog Experiences -> Artwork	1	[{"added": {}}]	27	86
762	2023-12-05 13:46:04.234675+00	18	Dog Experiences -> New Paws	2	[]	27	86
766	2023-12-05 14:15:37.16859+00	17	DnD	2	[{"changed": {"fields": ["Name", "Is deleted"]}}]	28	86
770	2023-12-05 14:23:22.298083+00	33	Cat Experiences -> Cleanup	1	[{"added": {}}]	27	86
774	2023-12-08 14:34:13.255541+00	31	Amazing multiprotein Combo	2	[]	30	347
778	2023-12-08 14:50:33.704772+00	30	Amazing multiprotein Combo	2	[{"added": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/ref.png"}}]	30	347
782	2023-12-08 14:58:50.900962+00	31	Bonver	2	[]	30	347
786	2023-12-09 18:48:57.890312+00	33	Training Manual	1	[{"added": {}}, {"added": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/pawprints_flat_lay-100-min.jpg"}}]	30	330
597	2023-11-14 09:50:31.280664+00	4	20.00	2	[{"changed": {"fields": ["Description"]}}]	36	86
603	2023-11-17 03:51:05.818549+00	2	Travel	1	[{"added": {}}]	27	86
607	2023-11-17 06:13:35.779727+00	5	Cat Experiences -> Home Grooming	1	[{"added": {}}]	27	86
611	2023-11-17 06:16:34.446393+00	5	Snuggle Suites	1	[{"added": {}}]	28	86
615	2023-11-17 06:17:18.175647+00	9	Pawfectly Made	1	[{"added": {}}]	28	86
619	2023-11-17 06:27:22.003272+00	7	Dog Experiences -> Dog Boarding	1	[{"added": {}}]	27	86
623	2023-11-17 06:34:26.690603+00	3	# 1	1	[{"added": {}}]	29	86
627	2023-11-18 06:33:28.881322+00	9	Travel -> Intracity - BLR	1	[{"added": {}}]	27	86
631	2023-11-18 11:32:18.722296+00	3	Dog Boarding	2	[{"changed": {"fields": ["Name"]}}]	27	86
635	2023-11-18 11:49:08.421007+00	14	Dog Boarding -> Sarjapur	1	[{"added": {}}]	27	86
639	2023-11-18 11:58:06.340243+00	3	Hatchback upto 10 km	2	[{"added": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/1_9Oau71R.png"}}]	30	330
643	2023-11-18 12:03:16.236624+00	8	Hatchback above 30 KM	1	[{"added": {}}, {"added": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/6_L9DCSOK.png"}}]	30	330
647	2023-11-18 12:08:52.830027+00	12	SUV upto 25 KM	1	[{"added": {}}, {"added": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/10_DMB0hup.png"}}]	30	330
651	2023-11-18 12:17:57.90978+00	16	Handler & Helper	1	[{"added": {}}, {"added": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/14.png"}}]	30	330
655	2023-11-18 17:47:45.133563+00	17	Dog Experiences	1	[{"added": {}}]	27	86
659	2023-11-27 10:48:06.096304+00	19	Dog Food -> Fresh Food	1	[{"added": {}}]	27	86
663	2023-12-01 07:22:21.773149+00	20	Gold Homestay - Small Pup	1	[{"added": {}}, {"added": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/17.png"}}]	30	330
667	2023-12-01 07:26:09.697779+00	23	Platinum Homestay - Small Paw	1	[{"added": {}}, {"added": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/20.png"}}]	30	330
671	2023-12-01 07:28:39.448236+00	25	Platinum Homestay - Large Paw	1	[{"added": {}}, {"added": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/22.png"}}]	30	330
675	2023-12-01 07:46:21.957046+00	20	Gold Homestay - Small Paw - Sarjapur	2	[{"changed": {"fields": ["Name"]}}]	30	330
679	2023-12-01 07:46:48.456424+00	24	Platinum Homestay - Medium Paw - Sarjapur	2	[{"changed": {"fields": ["Name"]}}]	30	330
683	2023-12-01 07:47:21.429317+00	28	Resortstay - Large Paw - Sarjapur	2	[{"changed": {"fields": ["Name"]}}]	30	330
687	2023-12-01 08:19:16.35374+00	20	Gold Homestay - Small Paw - Sarjapur	2	[]	30	330
691	2023-12-01 08:20:41.938361+00	23	Platinum Homestay - Small Paw - Sarjapur	2	[{"changed": {"fields": ["Description"]}}]	30	330
695	2023-12-01 08:21:18.172139+00	24	Platinum Homestay - Medium Paw - Sarjapur	2	[{"changed": {"fields": ["Description"]}}]	30	330
699	2023-12-01 08:22:51.513791+00	22	Gold Homestay - Large Paw	2	[{"changed": {"fields": ["Name"]}}]	30	330
703	2023-12-01 08:24:12.942482+00	26	Resortstay - Small Paw	2	[{"changed": {"fields": ["Name"]}}]	30	330
707	2023-12-01 08:24:52.499509+00	26	Resortstay - Small Paw	2	[{"changed": {"fields": ["Description"]}}]	30	330
711	2023-12-01 08:25:49.714579+00	26	Resortstay - Small Paw	2	[{"changed": {"fields": ["Price"]}}]	30	330
715	2023-12-01 08:28:13.59094+00	27	Resortstay - Medium Paw	2	[{"changed": {"fields": ["Description"]}}]	30	330
719	2023-12-01 08:29:08.403538+00	28	Resortstay - Large Paw	2	[{"changed": {"fields": ["Price"]}}]	30	330
723	2023-12-01 08:30:10.989215+00	25	Platinum Homestay - Large Paw	2	[{"changed": {"fields": ["Description", "Price"]}}]	30	330
727	2023-12-01 08:30:50.581359+00	21	Gold Homestay - Medium Paw	2	[{"changed": {"fields": ["Price"]}}]	30	330
731	2023-12-05 11:04:50.35986+00	8	Dog Food	2	[]	27	86
735	2023-12-05 11:28:26.911748+00	22	Dog Food -> Supplements for dogs	2	[]	27	86
739	2023-12-05 12:02:50.600712+00	17	Purrpals Cat Boarding	1	[{"added": {}}]	28	86
743	2023-12-05 12:23:32.987869+00	15	Pawtbelly	2	[{"changed": {"fields": ["Is deleted"]}}]	28	86
747	2023-12-05 12:23:59.27369+00	5	Snuggle Suites	2	[{"changed": {"fields": ["Is deleted"]}}]	28	86
751	2023-12-05 12:26:58.308722+00	23	Dog Food -> Baked	2	[{"changed": {"fields": ["Name"]}}]	27	86
755	2023-12-05 12:27:21.189329+00	20	Dog Food -> Treats	2	[{"changed": {"fields": ["Name"]}}]	27	86
759	2023-12-05 13:36:08.538343+00	27	Cat Experiences -> Artwork	1	[{"added": {}}]	27	86
763	2023-12-05 14:04:52.044089+00	30	Dog Experiences -> Grooming	1	[{"added": {}}]	27	86
767	2023-12-05 14:16:02.760874+00	16	Bowl & Pet	2	[{"changed": {"fields": ["Name", "Is deleted"]}}]	28	86
771	2023-12-06 08:09:04.115981+00	29	Chicken Meal	1	[{"added": {}}, {"added": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/chicken_plate_0fcf42fa-b453-4375-8b62-f4391fb5a589.jpg"}}, {"added": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/our-delivery-person..png"}}, {"added": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/chicken_pouch.jpg"}}]	30	347
775	2023-12-08 14:38:50.073015+00	31	Bonver	2	[{"changed": {"fields": ["Name", "Description", "Price", "Weight", "Product img"]}}, {"changed": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/new_liver_recipe.jpg", "fields": ["Image"]}}, {"changed": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/IVERICES_.png", "fields": ["Image"]}}, {"changed": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/IVERICES_Ingridents.png", "fields": ["Image"]}}]	30	347
779	2023-12-08 14:54:58.898829+00	30	Amazing multiprotein Combo	2	[{"changed": {"fields": ["Description"]}}]	30	347
783	2023-12-08 16:30:14.518741+00	29	Chicken Meal	2	[{"changed": {"fields": ["Price", "Weight", "Weight unit"]}}]	30	347
514	2023-01-03 14:05:49.814149+00	88	+919481301127	3		4	86
598	2023-11-14 16:07:33.926841+00	1	test	1	[{"added": {}}]	29	86
604	2023-11-17 03:53:40.826019+00	1	Cat Experiences	2	[{"changed": {"fields": ["Name", "Description", "Category img"]}}]	27	86
608	2023-11-17 06:16:00.660776+00	1	Fluffy Paws Resorts	2	[{"changed": {"fields": ["Name"]}}]	28	86
612	2023-11-17 06:16:43.866737+00	6	Pet Crux	1	[{"added": {}}]	28	86
616	2023-11-17 06:17:28.921907+00	10	Wags n Wonder	1	[{"added": {}}]	28	86
620	2023-11-17 06:30:54.839643+00	8	Dog Food	1	[{"added": {}}]	27	86
624	2023-11-17 06:39:04.010737+00	2	Time4Tuna	1	[{"added": {}}, {"added": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/WhatsApp_Image_2023-11-17_at_12.06.02_a9f9ecce.jpg"}}]	30	330
628	2023-11-18 06:35:28.604764+00	10	Travel -> Outstation - BLR	1	[{"added": {}}]	27	86
632	2023-11-18 11:33:04.332475+00	7	Dog Boarding -> Whitefield	2	[{"changed": {"fields": ["Name"]}}]	27	86
636	2023-11-18 11:49:35.125357+00	15	Dog Boarding -> Hobli	1	[{"added": {}}]	27	86
640	2023-11-18 11:59:22.330176+00	5	Hatchback upto 20 KM	1	[{"added": {}}, {"added": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/3_YOquR6i.png"}}]	30	330
644	2023-11-18 12:04:19.207077+00	9	SUV upto 10 KM	1	[{"added": {}}, {"added": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/7_ScIS74r.png"}}]	30	330
648	2023-11-18 12:09:42.838116+00	13	SUV upto 30 KM	1	[{"added": {}}, {"added": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/11_vmq93Ul.png"}}]	30	330
652	2023-11-18 12:21:05.18875+00	17	Cage (on Rent)	1	[{"added": {}}, {"added": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/15.png"}}]	30	330
656	2023-11-18 18:03:14.782564+00	18	Dog Experiences -> New Paws	1	[{"added": {}}]	27	86
660	2023-11-27 14:13:12.936986+00	13	Star Pups	1	[{"added": {}}]	28	86
664	2023-12-01 07:23:29.83258+00	21	Gold Homestay - Medium Paw	1	[{"added": {}}, {"added": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/18.png"}}]	30	330
668	2023-12-01 07:26:18.094521+00	20	Gold Homestay - Small Paw	2	[{"changed": {"fields": ["Name"]}}]	30	330
672	2023-12-01 07:30:02.684839+00	26	Resortstay - Small Paw	1	[{"added": {}}, {"added": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/23.png"}}]	30	330
676	2023-12-01 07:46:30.42495+00	21	Gold Homestay - Medium Paw - Sarjapur	2	[{"changed": {"fields": ["Name"]}}]	30	330
680	2023-12-01 07:46:54.327156+00	25	Platinum Homestay - Large Paw - Sarjapur	2	[{"changed": {"fields": ["Name"]}}]	30	330
684	2023-12-01 08:17:07.070886+00	20	Gold Homestay - Small Paw - Sarjapur	2	[{"changed": {"fields": ["Description"]}}]	30	330
688	2023-12-01 08:19:20.203663+00	24	Platinum Homestay - Medium Paw - Sarjapur	2	[]	30	330
692	2023-12-01 08:20:49.248999+00	23	Platinum Homestay - Small Paw - Sarjapur	2	[]	30	330
696	2023-12-01 08:22:03.205353+00	26	Resortstay - Small Paw - Sarjapur	2	[{"changed": {"fields": ["Description"]}}]	30	330
700	2023-12-01 08:23:53.650659+00	23	Platinum Homestay - Small Paw	2	[{"changed": {"fields": ["Name"]}}]	30	330
704	2023-12-01 08:24:18.19263+00	27	Resortstay - Medium Paw	2	[{"changed": {"fields": ["Name"]}}]	30	330
708	2023-12-01 08:25:04.794212+00	27	Resortstay - Medium Paw	2	[{"changed": {"fields": ["Description"]}}]	30	330
574	2023-01-11 15:32:07.142699+00	118	+917204013355	3		4	86
575	2023-01-11 15:32:07.147228+00	117	+917899324542	3		4	86
576	2023-01-11 15:32:07.148762+00	115	+919389624117	3		4	86
577	2023-01-11 15:32:07.150119+00	116	+919695428701	3		4	86
578	2023-01-11 15:32:07.151757+00	114	+919887445671	3		4	86
579	2023-01-11 15:42:58.747026+00	119	+919695428701	3		4	86
712	2023-12-01 08:25:55.511748+00	27	Resortstay - Medium Paw	2	[]	30	330
716	2023-12-01 08:28:22.697908+00	28	Resortstay - Large Paw	2	[{"changed": {"fields": ["Description"]}}]	30	330
720	2023-12-01 08:29:23.263549+00	26	Resortstay - Small Paw	2	[{"changed": {"fields": ["Price"]}}]	30	330
724	2023-12-01 08:30:23.114507+00	24	Platinum Homestay - Medium Paw	2	[{"changed": {"fields": ["Price"]}}]	30	330
728	2023-12-01 08:30:59.001699+00	22	Gold Homestay - Large Paw	2	[{"changed": {"fields": ["Price"]}}]	30	330
732	2023-12-05 11:11:32.358653+00	20	Dog Food -> Dog treats	1	[{"added": {}}]	27	86
736	2023-12-05 11:47:25.940594+00	23	Dog Food -> Pup Cakes	1	[{"added": {}}]	27	86
740	2023-12-05 12:23:14.329272+00	14	Simran x Mylopaws	2	[{"changed": {"fields": ["Is deleted"]}}]	28	86
744	2023-12-05 12:23:41.170647+00	13	Star Pups	2	[{"changed": {"fields": ["Is deleted"]}}]	28	86
748	2023-12-05 12:24:04.529985+00	4	Paws Retreat	2	[{"changed": {"fields": ["Is deleted"]}}]	28	86
752	2023-12-05 12:26:58.436277+00	23	Dog Food -> Baked	2	[]	27	86
756	2023-12-05 13:22:50.617112+00	24	Dog Food -> Dry Food	1	[{"added": {}}]	27	86
760	2023-12-05 13:42:08.564594+00	28	Dog Experiences -> Toys & Accessories	1	[{"added": {}}]	27	86
764	2023-12-05 14:05:00.420229+00	30	Dog Experiences -> Grooming	2	[]	27	86
768	2023-12-05 14:16:24.487681+00	14	The Barkery	2	[{"changed": {"fields": ["Name", "Is deleted"]}}]	28	86
772	2023-12-08 14:32:57.56893+00	30	Amazing multiprotein Combo	1	[{"added": {}}, {"added": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/Lite.jpeg"}}, {"added": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/chicken_plate_0fcf42fa-b453-4375-8b62-f4391fb5a589_5911PVd.jpg"}}, {"added": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/chicken_veggie_free_meal.jpg"}}, {"added": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/chicken_chunks_meal_plate.jpg"}}, {"added": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/grain_free_plate_753301c3-6e84-4334-a8ba-8dfee1cac64f.JPG"}}, {"added": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/Gizzardoats.jpg"}}, {"added": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/Fish.jpg"}}, {"added": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/lamb_plate.JPG"}}]	30	347
776	2023-12-08 14:40:06.225706+00	31	Bonver	2	[]	30	347
780	2023-12-08 14:56:35.374076+00	29	Chicken Meal	2	[{"changed": {"name": "product images", "object": "https://adopt-back.s3.amazonaws.com/media/products/refrigerate.png", "fields": ["Image"]}}]	30	347
784	2023-12-08 16:31:11.693513+00	29	Chicken Meal	2	[{"changed": {"fields": ["Description"]}}]	30	347
\.


--
-- Data for Name: django_content_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.django_content_type (id, app_label, model) FROM stdin;
1	admin	logentry
2	auth	permission
3	auth	group
4	auth	user
5	contenttypes	contenttype
6	sessions	session
7	authtoken	token
8	authtoken	tokenproxy
9	account	emailaddress
10	account	emailconfirmation
11	socialaccount	socialaccount
12	socialaccount	socialapp
13	socialaccount	socialtoken
14	api	pettype
15	api	pet
16	chat	chatroom
17	chat	message
18	user	profile
19	api	petimage
20	user	userimage
21	user	swipes
22	api	ownerswipe
23	api	report
24	user	deletedprofile
25	user	address
26	user	phoneverification
27	marketplace	category
28	marketplace	brand
29	marketplace	weightunit
30	marketplace	product
31	marketplace	productimages
32	coupons	coupon
33	order	order
34	order	orderaddress
35	order	orderitem
36	order	deliverycost
37	payments	paymenttransaction
38	ads	ads
\.


--
-- Data for Name: django_migrations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.django_migrations (id, app, name, applied) FROM stdin;
1	contenttypes	0001_initial	2022-09-29 17:29:40.52776+00
2	auth	0001_initial	2022-09-29 17:29:40.596354+00
3	account	0001_initial	2022-09-29 17:29:40.631927+00
4	account	0002_email_max_length	2022-09-29 17:29:40.643415+00
5	admin	0001_initial	2022-09-29 17:29:40.666164+00
6	admin	0002_logentry_remove_auto_add	2022-09-29 17:29:40.675866+00
7	admin	0003_logentry_add_action_flag_choices	2022-09-29 17:29:40.685498+00
8	api	0001_initial	2022-09-29 17:29:40.717827+00
9	contenttypes	0002_remove_content_type_name	2022-09-29 17:29:40.738892+00
10	auth	0002_alter_permission_name_max_length	2022-09-29 17:29:40.751812+00
11	auth	0003_alter_user_email_max_length	2022-09-29 17:29:40.763289+00
12	auth	0004_alter_user_username_opts	2022-09-29 17:29:40.775684+00
13	auth	0005_alter_user_last_login_null	2022-09-29 17:29:40.786698+00
14	auth	0006_require_contenttypes_0002	2022-09-29 17:29:40.789213+00
15	auth	0007_alter_validators_add_error_messages	2022-09-29 17:29:40.800236+00
16	auth	0008_alter_user_username_max_length	2022-09-29 17:29:40.814728+00
17	auth	0009_alter_user_last_name_max_length	2022-09-29 17:29:40.826232+00
18	auth	0010_alter_group_name_max_length	2022-09-29 17:29:40.839581+00
19	auth	0011_update_proxy_permissions	2022-09-29 17:29:40.853642+00
20	auth	0012_alter_user_first_name_max_length	2022-09-29 17:29:40.865051+00
21	authtoken	0001_initial	2022-09-29 17:29:40.885662+00
22	authtoken	0002_auto_20160226_1747	2022-09-29 17:29:40.925712+00
23	authtoken	0003_tokenproxy	2022-09-29 17:29:40.929631+00
24	chat	0001_initial	2022-09-29 17:29:40.986162+00
25	sessions	0001_initial	2022-09-29 17:29:40.999063+00
26	socialaccount	0001_initial	2022-09-29 17:29:41.101801+00
27	socialaccount	0002_token_max_lengths	2022-09-29 17:29:41.129229+00
28	socialaccount	0003_extra_data_default_dict	2022-09-29 17:29:41.144019+00
29	user	0001_initial	2022-09-29 17:29:41.168753+00
30	user	0002_remove_profile_phone_number	2022-09-29 17:29:41.184763+00
31	api	0002_remove_pet_image_pet_extra_data_pet_is_dewormed_and_more	2022-09-29 20:54:32.564696+00
32	api	0003_petimage_remove_pet_photo_pet_photo	2022-09-29 20:54:32.615271+00
33	chat	0002_message_read	2022-09-29 20:54:32.632159+00
34	user	0003_profile_age_profile_email_profile_extra_data_and_more	2022-09-29 20:54:32.710305+00
35	user	0004_userimage_profile_photo	2022-09-29 20:54:32.756326+00
36	api	0004_rename_extra_data_pet_data_remove_pet_age_and_more	2022-10-05 11:21:37.024472+00
37	user	0005_profile_video	2022-10-05 11:21:37.048417+00
38	user	0006_remove_profile_video	2022-10-05 11:21:37.070063+00
39	user	0007_rename_extra_data_profile_data_remove_profile_age_and_more	2022-10-05 11:21:37.133457+00
40	api	0005_pet_adopted	2022-10-08 20:39:09.798694+00
41	api	0006_pet_pet_type	2022-10-08 20:39:09.836113+00
42	user	0008_profile_swipes_swipes	2022-10-08 20:39:09.92182+00
43	user	0009_remove_profile_swipes	2022-10-08 20:39:09.947519+00
44	user	0010_alter_swipes_others_alter_swipes_profile	2022-10-08 20:39:09.992442+00
45	api	0007_pet_swipes	2022-10-23 15:05:05.921317+00
46	chat	0003_message_image_alter_message_text	2022-11-14 12:25:27.556125+00
47	user	0011_profile_reg_token	2022-12-08 11:14:09.917159+00
48	user	0012_profile_name	2022-12-08 17:18:50.608166+00
49	api	0008_alter_pet_swipes	2022-12-08 17:18:50.635174+00
50	user	0013_profile_age_profile_email_profile_hide	2022-12-11 05:35:02.968522+00
51	user	0014_profile_bio	2022-12-11 18:24:43.76222+00
52	api	0009_report	2023-01-14 16:26:31.352039+00
53	api	0010_ownerswipe	2023-01-14 16:26:31.395682+00
78	ads	0001_initial	2023-11-14 13:24:07.754376+00
79	auth	0013_user_is_admin_seller_user_is_seller	2023-11-14 13:24:31.279254+00
80	coupons	0001_initial	2023-11-14 13:24:31.318201+00
81	marketplace	0001_initial	2023-11-14 13:24:31.448336+00
82	order	0001_initial	2023-11-14 14:33:17.807464+00
83	payments	0001_initial	2023-11-14 14:36:37.051879+00
84	order	0002_order_order_id_q	2023-11-14 14:41:41.848819+00
85	order	0003_remove_order_order_id_q	2023-11-14 14:46:11.591626+00
86	user	0002_remove_address_fullname	2023-11-14 14:46:11.598645+00
87	user	0003_remove_address_address1_remove_address_address2_and_more	2023-11-14 14:50:05.042761+00
88	user	0004_remove_address_address1_remove_address_address2_and_more	2023-11-14 14:53:45.931918+00
89	user	0005_remove_address_city	2023-11-14 15:05:55.479027+00
90	user	0006_remove_address_address1_remove_address_address2_and_more	2023-11-14 15:07:19.60055+00
91	user	0007_remove_address_fullname	2023-11-14 15:15:54.349794+00
92	user	0008_address_address1_address_address2_and_more	2023-11-14 15:18:14.838573+00
93	user	0009_address_user	2023-11-14 15:22:04.074525+00
94	user	0010_remove_address_mobile_no	2023-11-14 15:59:42.343435+00
95	user	0011_address_mobile_no	2023-11-14 16:02:56.404065+00
96	user	0012_profile_is_deleted	2023-11-14 16:06:16.742395+00
97	user	0013_alter_address_id	2023-11-16 09:42:35.808307+00
98	user	0014_alter_address_user	2023-11-16 09:54:11.098093+00
99	user	0015_remove_address_user_alter_address_id	2023-11-16 09:54:11.150827+00
100	order	0004_order_order_id_order_patym_order_uid	2023-11-16 10:05:29.321462+00
101	user	0016_address_user	2023-11-16 10:14:11.316237+00
102	user	0017_alter_address_user	2023-11-16 10:17:26.619661+00
103	order	0005_remove_orderaddress_order_remove_orderaddress_user	2023-11-16 10:34:12.780418+00
104	user	0018_alter_address_id	2023-11-16 10:48:56.215716+00
105	user	0019_alter_address_id	2023-11-16 10:55:13.538434+00
106	user	0020_alter_address_id_alter_address_zip_code	2023-11-16 10:59:58.354991+00
107	order	0006_orderaddress_order_orderaddress_user	2023-11-16 11:21:20.060875+00
108	order	0007_order_shipping_address	2023-11-16 11:37:15.136238+00
109	user	0021_alter_address_zip_code	2023-11-19 12:30:35.429348+00
110	user	0022_profile_te	2023-11-19 14:07:17.4428+00
111	user	0023_remove_profile_te	2023-11-19 14:08:53.584544+00
112	user	0024_alter_profile_user	2023-11-19 14:14:57.6163+00
\.


--
-- Data for Name: django_session; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.django_session (session_key, session_data, expire_date) FROM stdin;
kk8zs8cgz1bc7307ik8e5rkaue2l7t9v	.eJxVjMsOwiAQRf-FtSHAjMC4dN9vIHQYpGrapI-V8d-1SRe6veec-1Ipb2tL2yJzGoq6KFCn363P_JBxB-Wex9ukeRrXeej1ruiDLrqbijyvh_t30PLSvrVgqVQw-opEDsD46qwUAQqcDRphICZ_Rg5c0bueYgg2ggNBYmvU-wPcZjcz:1ofiUl:LvUQP4Tf6taMO4F0myXFnuoTEmxkxOvDHnRJTwSGW50	2022-10-18 14:02:03.174121+00
z40hlx2io09hnyjxshdpiopmyxsh6z0h	.eJxVjEEOwiAQRe_C2pBpGQRduvcMhGEGqRpISrsy3l2bdKHb_977LxXiupSwdpnDxOqsBnX43Simh9QN8D3WW9Op1WWeSG-K3mnX18byvOzu30GJvXxrQE85WTSJwQw-EnAGY8ajsUzEWQx6F-0IzlrkUxL0mBw4YUYHFtX7A-BhN5c:1ofiWd:3M9D1TgG98vGteTToMBoRiy7lh96oONHbasVwACwolk	2022-10-18 14:03:59.5885+00
73o80eyj0admymjnnfzmjj35g31mjgpd	.eJxVjEEOwiAQRe_C2pBpGQRduvcMhGEGqRpISrsy3l2bdKHb_977LxXiupSwdpnDxOqsBnX43Simh9QN8D3WW9Op1WWeSG-K3mnX18byvOzu30GJvXxrQE85WTSJwQw-EnAGY8ajsUzEWQx6F-0IzlrkUxL0mBw4YUYHFtX7A-BhN5c:1ofiuY:3q4d10nLgAaYVSH2hudTCXUhRW_x3YXJUqUop2XYUC0	2022-10-18 14:28:42.663765+00
mmzibfmtvwdlgmrumng0dsc3z0qejgrh	.eJxVjMsOwiAQRf-FtSHAjMC4dN9vIHQYpGrapI-V8d-1SRe6veec-1Ipb2tL2yJzGoq6KFCn363P_JBxB-Wex9ukeRrXeej1ruiDLrqbijyvh_t30PLSvrVgqVQw-opEDsD46qwUAQqcDRphICZ_Rg5c0bueYgg2ggNBYmvU-wPcZjcz:1ofivX:-7CeLonOrGSAQ1JvS5AfCpiXuPnpvFrV5atf13zQMNw	2022-10-18 14:29:43.979362+00
i10bllmjsyufr1os9b76wjar4g9wt5tu	eyJhY2NvdW50X3ZlcmlmaWVkX2VtYWlsIjpudWxsLCJhY2NvdW50X3VzZXIiOiI0In0:1ofjs6:pYzOIOhmWfgUw95LJA7opCdcOLaT_9vnZECmEeU3liU	2022-10-18 15:30:14.270104+00
ld9u2t3p7zhad406egm1bdpddcyjign8	.eJxljMEOwiAQBf-Fc9MstCDt0bvfQBZYLIqQtMWL8d-1pjExXmfmvQdD50rNq7nTHEMkb-iGMbEx15Sar60LzWxkkjXMYF2nDzDR_zOL7kp5E_6C-VxaV_I6R9tuSbvbpT0VT-m4tz8HEy7Te60lgtLAhYCD5cF6JULHrQzCAWolNQjpnO5570HqDpTgQANHRapTAx_Y8wVJl0fU:1ofjtR:RzyMKHUYqpJ1NuXchSGKRl6PmVCUEN_jD9_EvtUElYo	2022-10-18 15:31:37.855046+00
njavmv60vy1lg7ev0x10zsx7por8fbdq	.eJxVjEEOwiAQRe_C2pBpGQRduvcMhGEGqRpISrsy3l2bdKHb_977LxXiupSwdpnDxOqsBnX43Simh9QN8D3WW9Op1WWeSG-K3mnX18byvOzu30GJvXxrQE85WTSJwQw-EnAGY8ajsUzEWQx6F-0IzlrkUxL0mBw4YUYHFtX7A-BhN5c:1ofjvc:pDlNShiEzEjLfPMSlSZzooQsIy5ndgWahzdydadg-os	2022-10-18 15:33:52.636807+00
pcpk5eo2l4aq1a2e0y3pckjsygwsyfdy	.eJxljMEOwiAQBf-Fc0NoC0V69O43EJZdLIqQtMWL8d-1pjExXmfmvQdz3peaV3unOYZIaOnmYmJjrik1X1sXmtnIBtYw6-o6fYCN-M_A-SvlTeDF5XPhvuR1jsC3hO924aeClI57-3MwuWV6r1vh0cggWtKkNHQBqJcahRdkWqkgqKC8CYDGgQDTBTcoRNVLY_RwAMGeL5SvSgY:1og2WZ:ZlmW3kN-JlqBxomAe5gsPA1cRrmjG0pxLDZ4BCMt2x8	2022-10-19 11:25:15.151793+00
87396cc39vu0ipjmz0k8p8pmp3fm2f8r	.eJxVjMsOwiAQRf-FtSHQ8nBcuu83EIYZpGogKe3K-O_apAvd3nPOfYkQt7WErfMSZhIX4cTpd8OYHlx3QPdYb02mVtdlRrkr8qBdTo34eT3cv4MSe_nWWiUCk5Vmz9bjkJFH40klxaCNxWyzTZCRIKJCGHJ0lsiOBsC7Myrx_gD-djhx:1og2Xw:TnC3B2RhKWgNZuwlbjfNm3aojyb2FmsyGAAC4R25tCc	2022-10-19 11:26:40.856184+00
46zbpugf71b44guhnpwdpv74hbx6zgkr	.eJxVjMsOwiAQRf-FtSHQ8nBcuu83EIYZpGogKe3K-O_apAvd3nPOfYkQt7WErfMSZhIX4cTpd8OYHlx3QPdYb02mVtdlRrkr8qBdTo34eT3cv4MSe_nWWiUCk5Vmz9bjkJFH40klxaCNxWyzTZCRIKJCGHJ0lsiOBsC7Myrx_gD-djhx:1og3RR:QvfiElPlN9AHdl4t7KwXAMpQGqeaJX9immtP9I-3kVY	2022-10-19 12:24:01.576016+00
mhihubku8bs1oqgky6v5h097ng2h7cht	.eJxljEEOwiAURO_CuiHUlgBduvcM5MP_WBQhaUs3xrvbmsbEmMxq3pt5MvC-1LzYlaYYIqGlB8TEhlxTar60zjSxgSnWMAt1GT-FjfjfOfB3yjvAG-Rr4b7kZYqO7wo_6MwvBSmdD_fnYIR53NYdSdS-B4feqBOQ6WWvhFACQktCgjNaCJRO044l-GA6Q1tIyza4jr3eis5J2A:1og3Vd:0W66EJycVihtKltGf2jQ8G7KihwdJLJ3AGf_S7sWNHM	2022-10-19 12:28:21.148696+00
z5cszdvpjjn8r2i344z1dq18by3jdhis	.eJxVjMEOwiAQRP-FsyFbgQAevfsNZGEXqRpISnsy_rsl6UGTOc17M28RcFtL2DovYSZxEVacfruI6cl1AHpgvTeZWl2XOcqhyIN2eWvEr-vh_h0U7GVfKzbkksZIydszstdGWwALmCcGg9E7ADLR8cAGU_bK8x52ZspRic8X8-g4Qg:1og3Vu:Ae-F8GOAm0rxm-63CSOGyjXRoQyzxELmNpEnbweccuA	2022-10-19 12:28:38.088013+00
2gtmmpgems4skq32txifj7qt0z2xoio2	.eJxljMEOgjAQRP-lZ9IU3ELh6N1vaLbdRaq1TYB6Mf67YoiJMZnTvDfzEOh9Lmm1d57DGJgs3zBEMaQSY_WlZeFZDMKISlgs6_QpbKD_zqG_ctoAXTCds_Q5rXNwclPkThd5ysTxuLs_BxMu03sNStU0Yu-UOmjXtgB1C5p950wDGkxfExEeSLGhDkZAUM3oWestXjXi-QJk6Ekw:1og3bm:y0HQmIcEyh9z5iCB6PYlSOFkxpI3He59g46dxfLhRMo	2022-10-19 12:34:42.5567+00
05nno39azxbies60pehxofg2tvqnvq3a	.eJxVjMsOwiAUBf-FdUOg8igu3fsN5AIXiyIkbXFj_Hdb05h0OzPnvAl4X1tZ7AunFBMGi09ImZxLy7n72zbjRM4ESEcstGX8AZvCyjg7Qgf-gWUz4Q7lVqmvZZmSo1tCdzvTaw2YL3t7OBhhHtf1SQBgr3SvEZRwxnDnvPbRGcaF9rJnQQxGcsdAQkQmOOdeRT2AcUqGQD5fzG9J5w:1og6wM:k66uKRvs8yi5u4jf5j42IqNMMSVPLCw0CQWfNff4z8w	2022-10-19 16:08:10.170473+00
f66e86zrmncou3habv4q03ge0gzwet9g	.eJxVjMsOwiAQRf-FtSHQ8nBcuu83EIYZpGogKe3K-O_apAvd3nPOfYkQt7WErfMSZhIX4cTpd8OYHlx3QPdYb02mVtdlRrkr8qBdTo34eT3cv4MSe_nWWiUCk5Vmz9bjkJFH40klxaCNxWyzTZCRIKJCGHJ0lsiOBsC7Myrx_gD-djhx:1og6yQ:eHUTXgM19pNLlhVjbXcVE-hiJoi7RGCVozA9jX2NwLM	2022-10-19 16:10:18.135721+00
a8q5tyh5vfxzn7dhg7bzuesf68iq3odw	.eJxVjEEKwyAQRe_iOoiGqEmW3fcMMqOTxtYqJLGb0rvXlFAIDH_x3v_zZuBcLmmzL1rCFMhbekKIbEwlxuZvy0oLGxmyhlko2_wDNvjKpDxDBPegtBt_h3TL3OW0LQH5XuGHXfk1e4qXo3t6MMM613WHQvZGKtMaUJqER60UUqt0p1FJU6P3vaIJnGlp8OhhokHWEx12QrPPF7OfSZo:1og79G:TZbmFLvUrrXfi8t2gXj6K8FfrHwOaWy2oElZ0woFtV0	2022-10-19 16:21:30.868149+00
dg7gfql1ki9avw6s1v3sxe7b9z9ppagl	.eJxVjMsOwiAQRf-FtSHQ8nBcuu83EIYZpGogKe3K-O_apAvd3nPOfYkQt7WErfMSZhIX4cTpd8OYHlx3QPdYb02mVtdlRrkr8qBdTo34eT3cv4MSe_nWWiUCk5Vmz9bjkJFH40klxaCNxWyzTZCRIKJCGHJ0lsiOBsC7Myrx_gD-djhx:1og7ND:ieULibf-MtW9_HC2mD9jaXGSQQKmVXUhO8BsBcw-MmA	2022-10-19 16:35:55.751493+00
1dugu5snupsdxw52dqw9hqmg6793coxx	.eJxVjMsOgyAURP-FtSEIKOKy-34DuZdHpaWQqHTT9N-rjWnibnLOzLwJWFtqXs3LzzFE74x_QkxkzDWl5m_r4mcyEksaYqCu0w-Y6DbW8jNEsA-fd-PukG-F2pLXOSLdK_SwC70W59Pl6J4OJlimba01x6HvdC-ZYkG6QfbIsROtdgwsY1yCUjb0AVBZbPWghUOhBUjcgubk8wWrI0lr:1og7TW:oCFj-g0houRy3fT-pM6NV9PRcLr4zjhIO0eeplJiQE8	2022-10-19 16:42:26.700801+00
r7pkj4keuj3oxr7hyz2vg19cnlo4ot67	.eJxVjMsOwiAQRf-FtSHQ8nBcuu83EIYZpGogKe3K-O_apAvd3nPOfYkQt7WErfMSZhIX4cTpd8OYHlx3QPdYb02mVtdlRrkr8qBdTo34eT3cv4MSe_nWWiUCk5Vmz9bjkJFH40klxaCNxWyzTZCRIKJCGHJ0lsiOBsC7Myrx_gD-djhx:1og7XG:T1izRKICWT488ulVxiTu2nOKsAYEMl_VpgDT8VIffHc	2022-10-19 16:46:18.475286+00
i3g1117gl0tdgv0jlzowmhez7e6zgsnk	.eJxVjMsOwiAQRf-FtSHQ8nBcuu83EIYZpGogKe3K-O_apAvd3nPOfYkQt7WErfMSZhIX4cTpd8OYHlx3QPdYb02mVtdlRrkr8qBdTo34eT3cv4MSe_nWWiUCk5Vmz9bjkJFH40klxaCNxWyzTZCRIKJCGHJ0lsiOBsC7Myrx_gD-djhx:1ogkw4:3y6zDcuX3oedj36xCn3FJOlVN0DMa38jIYt47hhJO3s	2022-10-21 10:50:32.435517+00
rnzayfklpejot5snj4i2ecfebvr9gl5z	.eJxVjEEOwiAQRe_C2pBpGQRduvcMhGEGqRpISrsy3l2bdKHb_977LxXiupSwdpnDxOqsBnX43Simh9QN8D3WW9Op1WWeSG-K3mnX18byvOzu30GJvXxrQE85WTSJwQw-EnAGY8ajsUzEWQx6F-0IzlrkUxL0mBw4YUYHFtX7A-BhN5c:1ohswS:Tn6a6cN9bNc-KFrgTZQEEFCfGffoBQP97g_ehvEKiwE	2022-10-24 13:35:36.250449+00
5vvuqwcqxvxzbe1hf6yij1uahrbim8jz	.eJxVjMEOgyAQBf-FszEoIOKx934Dwd2l0lJIVHpp-u_VxjTxOjPvvZkDyCWt9kVz8IHQ0tOFyIZUYqz-tiw0s4Ehq5h1ZZ1-wAbcWCPOcHTwoLQbvLt0yzXktM5hrPekPuxSXzNSvBzt6WByy7StyXMiTlIgb1s0RhkFvved7qEhgxI17ww2UnZCkQBl3NhKDUpxITRpZJ8v0rpJgw:1ojGur:YFr7zRRUu_JSs7eUQ0QbOFtgRtRks8tGvhSWA3aA3ks	2022-10-28 09:23:41.091849+00
fuzqk1ojhsrirhqzlaly4rz87d4of3in	.eJxVjE0OwiAYRO_Cumn4h3bp3jMQ-ACLIiRtcWO8u61pTDrL92bmjSxAbWU1rzCnmII34WlTRmNpOXd_25YwoxFF1CFj2zr9gEl-Y0ScobPwCGU3_m7LrfZQyzon1--V_rBLf60-5MvRPR1Mdpm2NWYC20FxKpT1UkiqqAwAnEjsmNKaC6wpKLbFOyogOqI0YUJwGALwiD5fkOBIfA:1ojyUH:2imc_OGjkwxu6FdADqZt68Yqkq20HMVnPFI_3SZ8IpI	2022-10-30 07:55:09.75507+00
ndgssbp2sy2a4avdpe7ehsfd6u21rt6t	.eJxVjEEOwiAQRe_C2pBpGQRduvcMhGEGqRpISrsy3l2bdKHb_977LxXiupSwdpnDxOqsBnX43Simh9QN8D3WW9Op1WWeSG-K3mnX18byvOzu30GJvXxrQE85WTSJwQw-EnAGY8ajsUzEWQx6F-0IzlrkUxL0mBw4YUYHFtX7A-BhN5c:1ol7Kl:T1LCq9cG4sbtj7DeTftPoifzfy7ScJZfB-JLQ0dvjNI	2022-11-02 11:34:03.577965+00
xxmes40labwm3jptk18pr3b5chevah2z	.eJxVjEEOwiAQAP_C2RBkw0I9evcNhGUXqRqalPZk_Lsh6UGvM5N5q5j2rca9yxpnVhd1RnX6hZTyU9ow_Ejtvui8tG2dSY9EH7br28Lyuh7t36CmXsfXmjARgxXjincsmcjaEkzxwSdgiwUE7ISZDWHGIJ4cUwLAYFBAfb4Nyzg6:1olBSO:efAbM9I41DiKJWx4sLMh2wkfJXjwZ_23AinR-KxQUUw	2022-11-02 15:58:12.206371+00
5hjd5o4qcd7rb8fdk940z6akhwkn1hu4	.eJxVjEEOwiAQRe_C2pBpGQRduvcMhGEGqRpISrsy3l2bdKHb_977LxXiupSwdpnDxOqsBnX43Simh9QN8D3WW9Op1WWeSG-K3mnX18byvOzu30GJvXxrQE85WTSJwQw-EnAGY8ajsUzEWQx6F-0IzlrkUxL0mBw4YUYHFtX7A-BhN5c:1omcUM:znVX390VIuhgEyrgJzZ4-wwKGmSPaXh0RI4cSX1p1iA	2022-11-06 15:02:10.147503+00
c72wsiu17ot4s60cqvjtcduvfkldq3c7	.eJxVjEEOwiAQRe_C2hCGMjC4dO8ZyLQDUjVtUtqV8e7apAtd_v9e3ksl3taatpaXNIo6KwR1-j17Hh552oncebrNepindRl7vSv6oE1fZ8nPy-H-BSq3uncDDIVMCYWt91IoEvjvdh4ZRJAtkACiCx1hiF0UMsZBRHHZ9gbV-wPsTTbP:1p4jIp:-4RkrF9SbowskvyCNX9grqdg7CPoKlFG6OgsEn2ckzk	2022-12-26 13:57:07.277442+00
yvrz6jk668o0mnw3olqddm6ok5p2xkbh	.eJxVjEsOAiEQRO_C2hAbG2hcuvcMhE8jowaS-ayMd1eSWWgt672ql_BhW6vfFp79lMVZKCUOv2UM6cFtkHwP7dZl6m2dpyiHIne6yGvP_Lzs7t9BDUsdawYENHAkx0EDquQiRtYFo7YE5PBkoCRSWqtvrAGwZBGJU0GnSbw_2iQ2bQ:1ow0Kt:Ota268cm-zuwCrG13Ygpa93xJI6MM3sfeKHqjqnEkzg	2022-12-02 12:19:11.19363+00
v5ei2jyxc05f4nty1136nxmt9u1omb56	.eJxVjMsOwiAQRf-FdUMQBwpduvcbmgEGiyIkfbgx_rutaUy6Pefc-2bofV3K3L9oTDFR6OmJKbOuLDk3f7tMNLKOVdawHpd5-IE-hZVJOEKH_kFlM-GO5Va5r2Uek-Nbwnc78WsNlC97ezgYcBrWtdKtVGBQoRFa2TO1IpI20Crwyp7QWR2kEDFKAOusAwhmtQbOQjskYp8vokVI0w:1ow3ci:gSE1YIQc3876J1MTZy7BmoPyYHhtxdX8CKjpvItGtBs	2022-12-02 15:49:48.563426+00
3sjq5m51eignwbf4pvlxrp3t9twfvngt	.eJxVjDsOwjAQBe_iGlnGWf8o6TmDtRuvcQDZUpxUiLuTSCmgfTPz3iLiupS4dp7jlMRFaBCn35FwfHLdSXpgvTc5trrME8ldkQft8tYSv66H-3dQsJetNtZpAx4NemVNGNipzNaDMzCacEYKNmmlctYAgQIBJL9RD4OyhMzi8wXTuTcF:1ow3d6:ojDwYNlUX3bIKSVC4lLD4_ikYjKlyjr0C7beRuhmEO8	2022-12-02 15:50:12.515345+00
wdzmspe5rsad1594i26hvsa6lsngjeb0	.eJxVjEEOgjAQRe_StWkKU4bWpXvO0ExnWosaSCisjHcXEha6_e-9_1aBtrWEraYljKKuqgN1-R0j8TNNB5EHTfdZ8zytyxj1oeiTVj3Mkl630_07KFTLXjeQyDP2ue3A9JHFsWnEJgKTEdFxKwbJegZAwB14m8lZb3wbnRWnPl8F6ze0:1p4juE:JAxiLWbR2it-xerv_Y11vhIXm1CX16IIML8iZ_asxm8	2022-12-26 14:35:46.006344+00
zk2hsnfhf9c31fvijbqvxib5hv64tpht	.eJxVjMsOwiAQRf-FtSHlMQVcuvcbyAwDUjU0Ke3K-O_apAvd3nPOfYmI21rj1vMSJxZnAaM4_Y6E6ZHbTviO7TbLNLd1mUjuijxol9eZ8_NyuH8HFXv91jq4ksAAkrMGCjAkLCOxDgasz0Owhoiw2EIZA2nrhmzJe5UUJw5KvD8dpDjP:1p4lUw:NK-ExBp43QzXg9TmxdI10TTdrJXrG1d8PK_RsqUgPgQ	2022-12-26 16:17:46.202916+00
h297u4ypq6wcudnayldum4igx28x58sh	.eJxVjssOgyAURP-FtSHgA9Rl9_0GcrlcKq2FRKWbpv9ebEwTt-fMTObNADHluJkXLcEHcoaeEGY2xjzP1d_mlRY2solVzEDeph8wwRUm9RlawAfF3bg7xFvimOK2BMv3CD_syq_J0Xw5sqeBCdaptFtwtWhJEXpJfTmiEEVhyvqesIcGhKRBN0QCJGHnB-ubTthO19qSGtjnCxNIS0Q:1ovDw7:Tyj-adSMVTEKd_2jJzCdcdYIL36oTRRFUGcjCbd2lLc	2022-11-30 08:38:23.509696+00
hu476r7jry2nvvjo7gek2zif3o8k44xk	.eJxVjDsOwyAQBe9CHSEw5pcyvc-AlmUJTiKQjF1FuXtsyUXSzsx7bxZgW0vYOi1hTuzKpGWXXxgBn1QPkx5Q741jq-syR34k_LSdTy3R63a2fwcFetnXI6RBjGQIsyQHiAZR7MzE7AgdKBCSvFVEAiShzj5mpUXUdrCRjGefL0l-OX0:1ovFfi:OW0rvSEs0a0LaNC-qoVdTMj7ovmAg1kB5WXaXVuibTM	2022-11-30 10:29:34.125102+00
j9w1bb1vyqvnzzvziurgbakvahja3zn5	.eJxVjDsOwyAQBe9CHSEw5pcyvc-AlmUJTiKQjF1FuXtsyUXSzsx7bxZgW0vYOi1hTuzKpGWXXxgBn1QPkx5Q741jq-syR34k_LSdTy3R63a2fwcFetnXI6RBjGQIsyQHiAZR7MzE7AgdKBCSvFVEAiShzj5mpUXUdrCRjGefL0l-OX0:1ovFw6:uGJds43uV0hOWaZ5lduiAUedbpI4S-gH6Ca_uxZb0eo	2022-11-30 10:46:30.497294+00
wgn8ws00s6jm693zmtjfammtcdtxcdh0	.eJxVjDsOwyAQBe9CHSEw5pcyvc-AlmUJTiKQjF1FuXtsyUXSzsx7bxZgW0vYOi1hTuzKpGWXXxgBn1QPkx5Q741jq-syR34k_LSdTy3R63a2fwcFetnXI6RBjGQIsyQHiAZR7MzE7AgdKBCSvFVEAiShzj5mpUXUdrCRjGefL0l-OX0:1ovG60:ntIzfVtYoxoBFG3iwBrYyEXSTkdd9Ci1ITV8ElJcTN0	2022-11-30 10:56:44.522404+00
k6jd66a5aosypeslh0hq1z7jmmhwhujq	.eJxVjMEOgyAQBf-FsyEgbA0ee-83kAWWSqWYqPTS9N-rjWnidWbeezP0fqpltS-aU0wULD0xZdaXmnPzt3WhmfVsZA2zWNfhB2wKG2vFGTr0I5XdhAeW-8T9VNY5Ob4n_LALv02B8vVoTwcDLsO2jiqAMFEGCUYGL5TAFhQ5HQx0iJ5E1Eoa5RQBuFY5wE4gGH2RRndCs88XzFlJJw:1ovbyS:NElpJ6bRHYrn-sX6o2jPZvDAeCZCrzWDE9JcVOjjLOQ	2022-12-01 10:18:24.651105+00
98bxeisl41od2ztz6y3h6284h13apvgy	.eJxVjDsOwjAQBe_iGlnr_5qSPmewbO-CAyiW8qkQd4dIKaB9M_NeIuVtbWlbeE4jibPQSpx-x5Lrg6ed0D1Pty5rn9Z5LHJX5EEXOXTi5-Vw_w5aXtq3xmhYAwJpiyqG4q22UEsNwTv0qDQTgaWI3gBiyFw4agMxOAXu6qp4fwDMyzab:1ovc2a:2goV5LcQR5syMLONvIb-lcnd1_EqhiHEuEVChFnRkuU	2022-12-01 10:22:40.922661+00
cap04xivy3bi72ux5saoaizrnchu7s4m	.eJxVjEEOwiAQRe_C2pCBYSS4dO8ZyMCAVE2blHbVeHdt0oVu_3vvbyryurS49jLHQdRFWVCn3zFxfpZxJ_Lg8T7pPI3LPCS9K_qgXd8mKa_r4f4dNO7tW1cUglCNGApGMiCwJSzJSSDPnAtUhyZgwkKULCZiD0zBnU1wHpx6fwAAlDdd:1ovcDa:9v_sxNVGpeyzDKoFwBYcGgenO-NBValMaeLek1EQIAI	2022-12-01 10:34:02.999679+00
iwqfg24rafqlba6y3oxtt8l62pxuuoiq	.eJxVjMsOgjAQRf-la9KU0gewdO83kOnMINVaEh5ujP8uGGLC9pxz71sA4rjmpXvxFPvI1PETYhJtXlMq_nadeRKteIpCdLAuww90kTam9RkGwAfn3dAd8m2UOOZlikHuiTzsLK8jcboc7elggHnY1oYatK50qgGvyVUKQBOR8lg36HpfmdKCYTC4Jd5DrWxvvdbchICVdeLzBcbySXY:1ovcL9:UTxuWuBFOSG1uWPdq1Baf9aL0Sqn2wh5geLvs9eaFeg	2022-12-01 10:41:51.160578+00
bgpg4jirda4zv6sq0sp317scg51hx6sz	.eJxVjEEOwiAQRe_C2pCBYSS4dO8ZyMCAVE2blHbVeHdt0oVu_3vvbyryurS49jLHQdRFWVCn3zFxfpZxJ_Lg8T7pPI3LPCS9K_qgXd8mKa_r4f4dNO7tW1cUglCNGApGMiCwJSzJSSDPnAtUhyZgwkKULCZiD0zBnU1wHpx6fwAAlDdd:1ovcZ5:aOU-1qzgDvQgNy4_pYe2a6Y4mmWX7ZsCHzvtTrz5gDA	2022-12-01 10:56:15.782319+00
26553cdcjlm3ea80yz2snwqwdj06wd8d	.eJxVjDsOwjAQBe_iGlnr_5qSPmewbO-CAyiW8qkQd4dIKaB9M_NeIuVtbWlbeE4jibPQSpx-x5Lrg6ed0D1Pty5rn9Z5LHJX5EEXOXTi5-Vw_w5aXtq3xmhYAwJpiyqG4q22UEsNwTv0qDQTgaWI3gBiyFw4agMxOAXu6qp4fwDMyzab:1ovdDY:zFQ8kZ7Xo8ULCiqWMLnTkcQ4ybzPiOdM16UEeifOC-4	2022-12-01 11:38:04.504864+00
7utn5ukck3t5rh8k7khhznxyml5wznlz	.eJxVjEEOwiAQRe_C2pCBYSS4dO8ZyMCAVE2blHbVeHdt0oVu_3vvbyryurS49jLHQdRFWVCn3zFxfpZxJ_Lg8T7pPI3LPCS9K_qgXd8mKa_r4f4dNO7tW1cUglCNGApGMiCwJSzJSSDPnAtUhyZgwkKULCZiD0zBnU1wHpx6fwAAlDdd:1oveU1:EzoCPKKj6S6UG8JLr-HJ4JQkLIwts0X-mdlduxuWzss	2022-12-01 12:59:09.358225+00
t5pkm53ipozshgsdcdo6hryx3eb9dhgu	.eJxVjEEOwiAQRe_C2pCBYSS4dO8ZyMCAVE2blHbVeHdt0oVu_3vvbyryurS49jLHQdRFWVCn3zFxfpZxJ_Lg8T7pPI3LPCS9K_qgXd8mKa_r4f4dNO7tW1cUglCNGApGMiCwJSzJSSDPnAtUhyZgwkKULCZiD0zBnU1wHpx6fwAAlDdd:1ovxT9:9BylhBNVRiwvOfypfEoslJO0D7QeP3dDa2qDXAX5Vck	2022-12-02 09:15:31.697434+00
ovgb8vdx07436x7kai9lfrd1456lvx92	.eJxVjEEOwiAQRe_C2pCBYSS4dO8ZyMCAVE2blHbVeHdt0oVu_3vvbyryurS49jLHQdRFWVCn3zFxfpZxJ_Lg8T7pPI3LPCS9K_qgXd8mKa_r4f4dNO7tW1cUglCNGApGMiCwJSzJSSDPnAtUhyZgwkKULCZiD0zBnU1wHpx6fwAAlDdd:1ovxWD:Kf_PkXsBUPX63BDo0-G6r1Hi8QCPcn8aMcVPRqSOus4	2022-12-02 09:18:41.808919+00
u8n5g25v4334trswllp8z88fagks15zc	.eJxVjEEOwiAQRe_C2hBKgSku3fcMZJihUjWQlHZlvLtt0oVu_3vvv0XAbc1ha2kJM4ur0FpcfseI9EzlIPzAcq-SalmXOcpDkSdtcqycXrfT_TvI2PJeG_ZkXeeUR9DseoWomVkBDZ7cBL3pLJqEhnYFAAdlJwtaJx8j9daJzxf5wjeq:1ovxYW:ZKwAfEYhytjjkdo4GmYWuc-OAnNAggvGzPr5e1ADlas	2022-12-02 09:21:04.376163+00
gcijgy0alqja1ic0ad1sls01iodeh8am	.eJxVjMkOgjAURf-la9J0gA4s3fsNTYdXqdY2AerG-O-CISZszzn3vpH1vraymhfMKSYIBp42ZTSWlnP3t22BGY2ooA4Z29bpB0wKG2P8DJ31Dyi7CXdbbhX7WtY5Obwn-LALvtYA-XK0p4PJLtO2VkJFCXEgSot-8NxriMApFwJIlIFaqQUnlOneU-cGIqJzLDBBFWjolUSfL8Y6SWE:1ovzMr:Y_pOSmlv8i6aDmOAOFxGTxwm9dTO7mmpiPqKiLeOwrs	2022-12-02 11:17:09.475361+00
cruc4dltt99gdkbqau1xs9056pl2cldz	.eJxVjEEOwiAQRe_C2hBKgSku3fcMZJihUjWQlHZlvLtt0oVu_3vvv0XAbc1ha2kJM4ur0FpcfseI9EzlIPzAcq-SalmXOcpDkSdtcqycXrfT_TvI2PJeG_ZkXeeUR9DseoWomVkBDZ7cBL3pLJqEhnYFAAdlJwtaJx8j9daJzxf5wjeq:1ovzbc:Zcm86T4gfL4mzhC3MHTfu0EHy-VSZ4nqD5q6nbra21Q	2022-12-02 11:32:24.494719+00
ys4u6t6qhlf21uc4q348iwezrwoncv44	.eJxVjEEOwiAQRe_C2hBKgSku3fcMZJihUjWQlHZlvLtt0oVu_3vvv0XAbc1ha2kJM4ur0FpcfseI9EzlIPzAcq-SalmXOcpDkSdtcqycXrfT_TvI2PJeG_ZkXeeUR9DseoWomVkBDZ7cBL3pLJqEhnYFAAdlJwtaJx8j9daJzxf5wjeq:1ovziJ:8LJXsvfDxdOyGkWDiFtGZBYQ2DR0LzB8y4VEhkD_NRA	2022-12-02 11:39:19.428078+00
rduufci1jrduvyknxv6hrnea3t4ac853	.eJxVjEEOwiAQRe_C2pCBYSS4dO8ZyMCAVE2blHbVeHdt0oVu_3vvbyryurS49jLHQdRFWVCn3zFxfpZxJ_Lg8T7pPI3LPCS9K_qgXd8mKa_r4f4dNO7tW1cUglCNGApGMiCwJSzJSSDPnAtUhyZgwkKULCZiD0zBnU1wHpx6fwAAlDdd:1ow0Bs:2_JAoTZx9ANi-tYEf01_JuZNCXiX20s3gsKuk-3JHaE	2022-12-02 12:09:52.492891+00
0v81u2tf4ejf5incj0v4hlv19fcuza57	.eJxVjEEOwiAQAP_CuWkoLQIevfsGsrCLRRFMW7wY_641jUmvM5N5MfC-1LzYJ00xREJLd4iJHXNNqfnbOtPEjuzBGmahLuMP2IhfJuQeOvA3yqvBK-RLaX3JyxRduybtZuf2XJDSaWt3gxHmcf2C1oMRnRdDUACGO09u8L0KCg89AqF0KEJnegqOO8Ol08ELITUqrrBj7w_xOkqT:1ow3uw:jWkTaOJ-byXx_3wle3mkxs22428Q6SNqGfVghO-GZSY	2022-12-02 16:08:38.213687+00
pdycpz2ff9fs8s7mj8ydedfboo3cfn4a	.eJxVjMsOgyAUBf-FtTHIQ8Rl9_0Gci8PpaWQqHTT9N9bG9PE7cyc8yJgbal5M0-_xBC9M_4BMZEx15Sav62rX8hIuok0xEDd5h8x0X2hZGeIYO8-78bdIE-ltSVvS8R2T9rDru21OJ8uR3s6mGGdv2vVUxACMDDfe-UcqF6iEHoA6RhaJyVHKxTX2EkxaM4CIKeUch14GMCS9wcQckor:1p4jXE:jjEaaVCJV0ttcM22pxfl3JzFa7HxkAoVI2a5zKS93z4	2022-12-26 14:12:00.814959+00
2g7czt94wurrhgli26ufttpy0k2hdlzu	.eJxVjMsOgjAQRf-la0L6oKVl6d5vaIbOIFVsI1A3xn8XDDFxe86598UghFzS6p80xyESerpDnFiXyjRVP1sWmlnHHqxiHso6foGPuDFp_mEP4UZpN3iFdMl1yGmdY1_vSX3YpT5npOl0tH8HIyzjtuZcCCTXW6OV0ECapLGAKhhoGwlW8bZxTiMAolbkuHLOSTtII5QJoWHvD8EFSSE:1ow3zF:hQ_-aLPvnQwfJBnsDIadMqKgO_xaxMSVmKQCOCPckbM	2022-12-02 16:13:05.848573+00
cos9mdarequsca2l8yscv4rt0t8gu4tx	.eJxVjMsOwiAQRf-FtSHIG5fu-w1khgGpGkhKuzL-uzbpQrf3nHNfLMK21riNvMSZ2IUZyU6_I0J65LYTukO7dZ56W5cZ-a7wgw4-dcrP6-H-HVQY9Vs7K0BrwCKzzY4InDWodfBgSGIiYxQm7VTAs9E-KFkAlRBChaKKh8TeHxRKODQ:1p4k6F:d5GZjZsjkN5JmFRm_RzzJntSFd52mfkny4UVTtxrthw	2022-12-26 14:48:11.653539+00
ip2yv4oed8uoy3eh6en8by087czbivi2	.eJxVjMsOwiAQRf-FddMUAQsu3fsNzTAzWCpC0ocb47_bmsak23POvW8BiGXJc_fiMYbI1PETYhKXvKRU_e0y8SguQg6iEh0sc_8jXaQVGnOEHvDBeTM0QL6XGkuex-jrLal3O9W3Qpyue3s46GHq17WVjbRnxxpbo6wNzjrU1nnlHAYngzbcOFIEqHSjwVgfWulBI548MZH4fAHrWkpV:1p4kE5:JVYDUfdV3gN-KhCeq5l7V9r6KnNR6wE506LuVNkCHrY	2022-12-26 14:56:17.017213+00
54nob109cpaa47r6bg4p9vfev08rpanx	.eJxVjMEOgyAQBf-FszEioOKx934D2YWlUikkKr00_ffWxjTxOjPvvRhYm0vazJOW4AM5Qw8IkY2pxFj9bVlpYSPjM6uYgbJNP2KC-0LVnSGCnSntxt0h3XJtc9qWgPWe1Idd62t2FC9HezqYYJ2-61b33iqhAHsplFdOWfAdulYLJQdqtBSICF56JNDYyr4hicPALXfWac7eHxyESso:1p4kFa:ACiPwihIQWuorjnPD_vG__AR0eQhhZ-BCY9m_h46FG0	2022-12-26 14:57:50.224734+00
qzay0onbza22i0epfna50q2q5w5r9ced	.eJxVjMsOwiAQRf-FtSHIG5fu-w1khgGpGkhKuzL-uzbpQrf3nHNfLMK21riNvMSZ2IUZyU6_I0J65LYTukO7dZ56W5cZ-a7wgw4-dcrP6-H-HVQY9Vs7K0BrwCKzzY4InDWodfBgSGIiYxQm7VTAs9E-KFkAlRBChaKKh8TeHxRKODQ:1p4lXF:SgK4jHXiBTHjh0nas4ecsD_qrRPSFfcKSK_I70SivMQ	2022-12-26 16:20:09.845826+00
i657eirb4aj8xk7ujbq0o4ht4exr097o	.eJxVjMsOwiAQRf-FtSHIG5fu-w1khgGpGkhKuzL-uzbpQrf3nHNfLMK21riNvMSZ2IUZyU6_I0J65LYTukO7dZ56W5cZ-a7wgw4-dcrP6-H-HVQY9Vs7K0BrwCKzzY4InDWodfBgSGIiYxQm7VTAs9E-KFkAlRBChaKKh8TeHxRKODQ:1p4lcB:UqIexBdTpuGW714is38V2ixPGYMbq0dcHDZW-h8JEmU	2022-12-26 16:25:15.995148+00
wrrxp03yfg4jpvq290o8y42np81fs08j	.eJxVjMsOwiAQRf-FdUMApaVduvcbmmFmsCiFpA83xn_Xmsak23POvS8BiGXNS__kKYbI1PMIMYkurylVf7vOPIlO6FFUood1GX6kj_SF1h2hB3xw3gzdId-KxJKXKXq5JXK3s7wW4nTZ28PBAPOwrVsFymkHpxPrGtHU5MHouiFtLFHDaBVbagJCowz5QMGalpwCDOZsgnh_ABt9Suc:1p4mqb:qh4R4Qd8p47fTAkqL9gPoz2qX3HC8yF1yD5ZXZDEIk4	2022-12-26 17:44:13.281425+00
o1sgkktma5datnrtcp1j588mb8nosedx	.eJxVjMsOwiAURP-FdUNa4UJx6d5vIMC9tShC0ocb479LTWPS3eScmXkzF0JZ82JfNMUhElp6upjYOa8pNX-7zjSxM-sKa5h16zL-iI1YoWqP0LvwoLwZvLt8KzyUvEzR863Cdzvza0FKl717OBjdPNY16FYZ0-IpBAGd8TI4aUgNxkDN6IWuVvcCNHS9BhCBEIGkROFBKsc-X-ykSWg:1p4n40:HrPY56kxaO060cTX3Z0JciSOKZcd8ltzLmwLtdBcOpc	2022-12-26 17:58:04.987338+00
nbqb62ktqr31p9rmcq01ukho1aruurd2	.eJxVjMEOwiAQBf-Fc9MIlQIevfsNZJcFiyKYtngx_rutaUx6nZn33gycKzXP9uXHGKIn6x8QEzvlmlLzt3XyIzsx_mQNs1Dn4UdspAX2fA8R3N3n1dAN8rW0ruR5jNiuSbvZqb0U8um8tbuDAaZhWYMiLoQ-cq0kgEBlOi2NC4DCkOHYKWlC0OQUaNergBqFwgPvIEjUntjnCwVkSn4:1p4n8f:ESK_RYNrsm2XIL5WKyQEY3T-g-YDYiXtju6HKvyoSlQ	2022-12-26 18:02:53.785737+00
ys7lbuzg0w7df2n4nzp10xe46wlap79i	e30:1p4nDZ:duhKbzgDQw8TBDh8S8CVLm-cOfpaidd-qR5q5kPYDns	2022-12-26 18:07:57.383199+00
zz2vkyh91olrotcb08sy75g2wr9mgqin	.eJxVjMEOwiAQRP-FsyFUWOh69N5vILCLUjWQlPZk_Hdp0oPeJvPezFv4sK3Zby0tfmZxEVaJ028ZAz1T2Qk_QrlXSbWsyxzlrsiDNjlVTq_r4f4d5NByX4NTFlHxmUjDgNFQMJjsDRF65qhdp27U4GAYHYCmxAzJGNYRjA3i8wXrDDdp:1p4nGB:1PE6dS7EPLU4oA_0ljKwJtzZ_BI2KsO_O3L-m7tp2yQ	2022-12-26 18:10:39.887788+00
k6g6sw2nm1wxfq3nctdufr79epmsvm7m	.eJxVjMsOwiAQRf-FddPA2PJw6d5vIDBDLYoQ2-LG-O9a05h0e86598UcYql5sc8wxSEGsuHuYmLHXFNq_rbOYWJHJh6sYdbVZfwRG-kLJeyhd3gLeTV0dflSWix5maJv16Td7NyeC4V02trdwejmcV1jx505aE-D9yANKcE9DEao3hB0IBTXUnRAKniNAKA4170KvRQoBUf2_gD_d0kQ:1p4nIG:tNnFiirf-hwWmfHI0ia2YlmkLrN7hF-cDlowS2sxRT8	2022-12-26 18:12:48.887525+00
gdbabfbvc0bon6z1wdey25fr7cqgieu9	.eJxVjDsOwjAQBe_iGllZG_8o6XMGa73r4ACypTipEHeHSCmgfTPzXiLitpa49bzEmcVFmCBOv2NCeuS6E75jvTVJra7LnOSuyIN2OTbOz-vh_h0U7OVbTz47pSkxWQ7kvU4ZPQCxAYYBHJ-Vm0Jg4GAAk80DeTQ2WEgKHGnx_gAmRjhC:1p4nIU:mq_tMVFRuTdzUMI7W1vVLrt91BB9cgUog1TCSiiIN4w	2022-12-26 18:13:02.626351+00
khq8zd2sjr7naln6gni7h0nq8hbl4b7v	e30:1p4nN4:VNl9ROojIVbgPDF8Uk3QSfRC0UwR6ZaUYlE5E6NGftc	2022-12-26 18:17:46.684928+00
cpy31feun39ohhkicbe1anmc948kclbx	.eJxVjEEOgyAUBe_C2hAFRXDZfc9AvvCptBQSlG6a3r3YmCZuZ968NwFjUombfmH2zqPV-AQfyBRLCM3flhUzmUiXSUM0lG35Ee1thYKf4QzmgXE39g7xlqhJcct-pvuEHnal12QxXI7t6WCBdam1ASaAmdnVhDGBEoUDJnvpAIcK2CCE7AcuoDUW1aiU7Vwre64MH2FU5PMFKcFKHg:1p4nNl:GJgByIDglEvWyEulkehlIpI6KGyhSZQgDEDTO1rVmqE	2022-12-26 18:18:29.547912+00
r41eu8jw0k31n83b3v9g9woo6oon011i	.eJxVjEEOgyAUBe_C2hABFXTZfc9APvCptBQSkW6a3r3amCZuZ-a9NwFrc02rfuESfECn8QkhkinVGJu_rQUXMhFWSEM01HX-ER3cBofuDA3YB6bduDukW6Y2p3UJhu4JPWyh1-wwXo72dDBDmbd1x0fBwCsGzkswRrZoJQclOicH1oJHzhl6MwKMyIXvzaCkVWgEtEz0jHy-JLxKiw:1p4oXm:hRb7baQarC7Qr06Hqee1ktdzFzRa4gcrB1Qao2NozSE	2022-12-26 19:32:54.611418+00
ubv05edrraueqj8s7ct1b1vs12zb3861	.eJxVjMsOgyAUBf-FtSHyENRl934DucC10lJIFLpp-u-tjWnidmbOeRFwLtdUzBPXMAf0Bh8QIhlTjbH527rhSkbCCmmIgVqWHzHBf6HqztCCu2Pajb9BumbqciprsHRP6GE3OmWP8XK0p4MFtmVfOy0H4awWPVjBBQxdz5kSSjMpe6FAda1UGpBzLdFxhkICzJq11nMNnrw_5-RJQg:1p4op7:VpvgLGyD24Hkxdbtd--3Y8hKUjKKNaTqJPAOAR1-BAs	2022-12-26 19:50:49.980575+00
3r9akfpsyn7hfz5ic4habyz1f5h6ugmq	.eJxVjEEOwiAQAP_CuWmAtpR69O4byMIuFkVI2uLF-HfFNCa9zkzmxcC5XNJmnrQEHwgNPSBEdkolxuZvy0oLOzFRWMMMlG3-ERPwC5U6QgvuTqkavEG65tbltC3BtjVpd7u2l4wUz3t7GMywzvXb46RpQtF33A6SRkC0nkuS46i08rKzAHZCNXIpSTshheYeOmH7Gg3s_QERzUnR:1p4orO:Co7SVEYsYPMbP-E2jCSN0u4eD4n1LkqVuIteZVstdpA	2022-12-26 19:53:10.964798+00
3gl7opww8xzc3u6d5x0gwhawc9hkx24o	.eJxVjEEOgyAUBe_C2hhQEHDZfc9APh-otBQSFTdN797amCZuZ-a9FwHEUvNqNj_HEL0z_gkxkTHXlJq_rYufyUjYRhpioK7Tj5jovnCQZ2gBHz7vxt0h30qLJa9ztO2etIdd2mtxPl2O9nQwwTJ919Q5ChYGjTZ0NAyBg0ZBGfOK9UBlj4oFy2zoece1lkqh4MyqIKRAyTl5fwAj5kng:1p4pte:nxmkYwx1Gios-Pcejyen81THOQxuczjDsqvbriD651E	2022-12-26 20:59:34.153924+00
en3142d3tywnc6fqh01e9kj2i5agxnr7	.eJxVjMEOgyAQBf-FszGgLEWPvfcbyAJrpaWQqLSHpv9ebUwTrzPz3puhc7mkxTxpCkMgb-iBIbI-lRirvy0zTaxn4sUqZrAs44-Y4Feo9BFadHdKm_E3TNdcu5yWKdh6S-rdzvUle4rnvT0cjDiP6xqIuENpFTjQJDySFXxlkmtQ4Ds7YNsBgW6tl44a2zRKK3XyEoWAlrPPFzDISjg:1p4q0b:VEycXVbRctzn_NfGiiCwxFuC2lFNJKqHRi_N0Mx_ep8	2022-12-26 21:06:45.703108+00
u9xipe6sxguyv9x1sbkfzxx28rlw43ib	.eJxVjcsKwjAQRf8l61LybKpL935DmGSmNhoTaBsRxH_XShG6Pedw74tBCKXmxT1oikMkdHSHmNgx15Sav60zTezIxJM1zEFdxh9xEb-wO-yhh3CjvBq8Qr6UNpS8TNG3a9Judm7PBSmdtnY3MMI8rmdSCoHgMVj0vPd6MFILIuKeB6N6rgBsr5CsCBotV6g6a63SpKUwhtj7AxuISco:1p4q8z:ucQOVSiHGbLQLaTw__GFyi4Ss_p0FNlwEkId4ib2QPA	2022-12-26 21:15:25.976924+00
iiq2pzyorxy6j9dowyog2mcwdptmyb0z	.eJxVjEEOwiAUBe_CuiEtFAou3XsG8oGPRRGStpgY491tTWPS7cy89ybgXKl5MU-cYojoDT4gJnLKNaXmb-uMEzmR7kUaYqAu44-Y6Fc4tEdowd0xb8bfIF8LdSUvU7R0S-huZ3opHtN5bw8HI8zjutZBy9A50OA6lJpLq1srggLdeyV8L5TkFjnzQcoBIXDGNErOBgueq16Qzxcf-ko0:1p4qFQ:HVSRCK0RMDsdaPWn-BRgHAb1g61hpqsZoAFl1Z0zQIc	2022-12-26 21:22:04.004726+00
50imsohu7c2ezjuavxwsgcnq0tuwai7b	.eJxVjEEOwiAQRe_C2hAoDFKX7nsGMsOMUjUlKe3KeHfbpAvdvvf-f6uE61LS2mROI6uLClGdfiFhfsq0G37gdK8612mZR9J7og_b9FBZXtej_Tso2Mq2BhGT0VOADFEso5A1G_MmQgDu6YauB4HoiH2WjrouxBDO7NFacEZ9vinAODE:1p4qZy:dBou-SYndcAHpSpueOyegj_g1RmsVYjlw3eWkcVl2EU	2022-12-26 21:43:18.251643+00
jfqptgsejsfn5fhas17c4dgzh0f9i4yn	.eJxVjMsOwiAQRf-FtSE8CmVcuu83kIEZpWogKe3K-O_apAvd3nPOfYmI21ri1nmJM4mzMF6cfseE-cF1J3THemsyt7ouc5K7Ig_a5dSIn5fD_Tso2Mu3VkprYkjBO6sdsmPjA5LNHsfBYLBqHAAcIRI5y6AsAJhwNV5bn_Mg3h_xHTdR:1ow4Rd:IZau2CunvIqnuhdKE6z3yO2MpL0Lc40q8Gq6jXPxavo	2022-12-02 16:42:25.348347+00
jsda5f71ms0k0stteafiwr7fb6qv51us	.eJxVjEEOwiAURO_Cumks0FJcuvcM5H8-WBQhocWN8e62pjFpMqv3ZubNwNpc02JergQfHBn3hBDZOdUYm7-tsyvszAprmIG6TD9gAq2MqyNEsA-XNkN3SLfc2pyWErDdKu1u5_aaycXL3j0cTDBP69ppGjn2g9MDKSktdVbIkbAXo1BKi84LFNyfgARoJAkCwWvU2vdcrmGfL954Sew:1ow4eZ:tdSRfjmUZYYxB0OJKtaeFGXutK8SZOgoukzZjFqD5EI	2022-12-02 16:55:47.483803+00
f97rcxq7wh16xvhzaws4mur2yrpquzfu	.eJxVjMsOgjAURP-la0JKXxSW7v0Gctt7K1VsEwpujP8uGGLCcs6ZmTcD7_OaluFFcwyRcKAnxIn1aZ2m6m_XQjPrWWEVG2Bdxh8YIm5M2DN04B-UdoN3SLdc-5yWObp6r9SHLfU1I02Xo3s6GKGM27pB3Vm0hhs0WoIiLRw2vA0dJ2y0EUpqaVsht9DxEKzXxBW4jrdeKWHY5wu2Y0jD:1ow4gV:zKAWGy9RTj_m30J-j3NKglG6N9dKZHfvmRQSxAgNa8k	2022-12-02 16:57:47.833363+00
9evv4pe465r7ikhwnmgjxjprohc19gq8	.eJxVjDsOwyAQBe9CHSHM8nPK9D4DWlgITiKQjF1FuXtsyUXSvpl5b-ZxW4vfelr8TOzKYGCX3zFgfKZ6EHpgvTceW12XOfBD4SftfGqUXrfT_Tso2MteGytQ2UFbkJGSMiDHkA0qpxUEAJFjspHAmQxOGxVGHeVOhQBNUgZiny_lCzdD:1p4kCf:K2NZUPq6gReI4Rxt8BZ0Ox4OcB8riy5xYrH3rUmbdXU	2022-12-26 14:54:49.227271+00
grtjbhpx6ptupagv2ldh36yw12dxoxep	.eJxVjMsOwiAQRf-FtSE8CmVcuu83kIEZpWogKe3K-O_apAvd3nPOfYmI21ri1nmJM4mzMF6cfseE-cF1J3THemsyt7ouc5K7Ig_a5dSIn5fD_Tso2Mu3VkprYkjBO6sdsmPjA5LNHsfBYLBqHAAcIRI5y6AsAJhwNV5bn_Mg3h_xHTdR:1ow4hO:B5L0YTN3LlJdHRJCZ2_uZpyOgAiyjxGXnj_-d80P58A	2022-12-02 16:58:42.787571+00
lfczve9b5wyu2x99hhafyfvro05ugp9m	.eJxVjMsOwiAURP-FtSG8Lg-X7vsNBLggVQNJaVfGf7dNutDlzDkzb-LDtla_jbz4GcmVCEsuv2UM6ZnbQfAR2r3T1Nu6zJEeCj3poFPH_Lqd7t9BDaPua47gLFrNNGqQQWUQETkzxbGMHLRQEqQ1Qu7BsVJsgsxUiI6ZpJTQ5PMF5R828Q:1ow4id:bFXJ8Qg-BDzEIhfQsYXSNkl6iL8H-3LA7Y4KiSa-AKE	2022-12-02 16:59:59.200194+00
dtlxl1brq2f6fcaemclfny105br2rlox	.eJxVjMsOwiAQRf-FtSE8CmVcuu83kIEZpWogKe3K-O_apAvd3nPOfYmI21ri1nmJM4mzMF6cfseE-cF1J3THemsyt7ouc5K7Ig_a5dSIn5fD_Tso2Mu3VkprYkjBO6sdsmPjA5LNHsfBYLBqHAAcIRI5y6AsAJhwNV5bn_Mg3h_xHTdR:1ow4ik:X8coqtRSRAZn8kb-kcKjEBumUtGWvXPrmVwu9c1efPE	2022-12-02 17:00:06.59624+00
ptns1rqggy1eayssu3qczlt94qry6el3	.eJxVjMsOwiAQRf-FtSE8CmVcuu83kIEZpWogKe3K-O_apAvd3nPOfYmI21ri1nmJM4mzMF6cfseE-cF1J3THemsyt7ouc5K7Ig_a5dSIn5fD_Tso2Mu3VkprYkjBO6sdsmPjA5LNHsfBYLBqHAAcIRI5y6AsAJhwNV5bn_Mg3h_xHTdR:1ow4kI:7Ub_9XURR1Uti8au9f80F-kI09YZns9W1CXAaHLXINQ	2022-12-02 17:01:42.965773+00
4jt3u3qytymobw09tot81ppay1itks50	.eJxVjMEOwiAQRP-FsyGWhcJ69O43kF0WbNWUpLQn47_bJj1oMqd5b-atIq3LENeW5ziKuijj1em3ZErPPO1EHjTdq051WuaR9a7ogzZ9q5Jf18P9OxioDds6owTDrs_Yi7c2SZfABmEHAbxH6AowmHImAUIWS8BUkBGLM3aL-nwBDfE4Gw:1ow4vc:Fgd2Cn-5NqJ3Fw7cIB0k3q07dPct0_8UMwyqzyRE7WE	2022-12-02 17:13:24.379837+00
vyegxnsavopla9gsyxkxmrofr893fhsz	.eJxVjEEOwiAUBe_CuiFUsECX7j0Dgc_HoghJC26Md7c1jUm3M_Pem1iA0nI1L5xjiOgNPm1MZMwtpe5v24IzGUklHTG21ekHTPQrO-kjdBYemDfj7zbfCoWS6xwd3RK624Vei8d02dvDwWSXaV0PPSghAmeolUDhvRNMOwnoeAApAVCFwXKBvmcShXR41k5pwRTjAQdFPl_yCEpc:1ow4xe:6I_0iskKd-6WQJeBKj-ixnIkd20DDi-V6DUWAHXGlmQ	2022-12-02 17:15:30.95292+00
qp1io754pqp595su1iatrs7ump43hnye	.eJxVjEEOwiAQRe_CuiFDKEi7dO8ZyAyMFkWatMWN8e62pjHp9r33_1tgCGMti3_xlK6Jo-cnpiz6UnNu_rbOPIleVNEIj3UZfsCnuDINR0gYHlw2E-9YbqMMY1mmRHJL5G5neRkj5_PeHg4GnId1zQYNWXSuJT5FQgtaaWsdQQy6C622oBR0Bhy1bHTQJiqnrGMCYMdKfL7O0Uk3:1ow547:sXOzYfvjXX4-byvVi4ACu5meAfJcX2ezEdVynxfdqzQ	2022-12-02 17:22:11.900359+00
qbjmdhlctio3kix1rd9p2lutzx5khrz0	.eJxVjMsOwiAURP-FtSG8Lg-X7vsNBLggVQNJaVfGf7dNutDlzDkzb-LDtla_jbz4GcmVCEsuv2UM6ZnbQfAR2r3T1Nu6zJEeCj3poFPH_Lqd7t9BDaPua47gLFrNNGqQQWUQETkzxbGMHLRQEqQ1Qu7BsVJsgsxUiI6ZpJTQ5PMF5R828Q:1ow5KW:ZNKvEnfFAma43UvzDNhOs_YnMlFeHqQgZPWZI6c2QfY	2022-12-02 17:39:08.569026+00
5p2por83sfniar5h4fd8jm43cx9xb5ba	.eJxVjDsOwyAQBe9CHSHM8nPK9D4DWlgITiKQjF1FuXtsyUXSvpl5b-ZxW4vfelr8TOzKYGCX3zFgfKZ6EHpgvTceW12XOfBD4SftfGqUXrfT_Tso2MteGytQ2UFbkJGSMiDHkA0qpxUEAJFjspHAmQxOGxVGHeVOhQBNUgZiny_lCzdD:1ow6T3:J2kpuwcU8aDuK6y6wD0z6av5Sz4mYTFLVP3Mx-tpuyI	2022-12-02 18:52:01.221372+00
3mljxpv0noli9ljk83dytazddj9vqgsm	.eJxVjMsOwiAQRf-FdUOm0Ad16d5vaIZhsChC0ocujP9uaxqTbs85974FEuUlzf2Tx-ADu54fGKI4pSXG4m-XiUdxEi9RiB6XefiBPriVaXWEFunOaTPuhumaJeU0j8HKLZG7neQlO47nvT0cDDgN67o0SBoItILSO1AAwITeGza6rRvqTNVSo71mtrYqLdoWqFZQEbHrai0-X9e_Shw:1ow6m4:caKdMb0SLqL50k-xZ_PFDo_r85tPfAmKbKeb2jYrS4c	2022-12-02 19:11:40.716873+00
gmszrxbpgdttgvk52p5ok52cktt3bmhe	.eJxVjEEOgjAQRe_SNSGFESgs3XuGZjozlSqWBKgxMd5dMMSE7Xvv_7dCojHFxT5lCj4IW3lgGFQX0zBkf5tmmVSnXipTFtPS_4ANvDKAI3RId4mb4RvG65jTGJcpuHxL8t3O-WVkGc57ezjoce7XtW65rEoidiVCpVGQq1Jjows07A3UzoFuavKn1RrgomEGT0IteCME6vMF60ZKhg:1ow6s8:bPJeDgEsm1FcukRsOKaPVnyPIjGqwp9cc2g6Mhzw0_s	2022-12-02 19:17:56.0346+00
ub9yhq7fzoywx1rx6wrlizij3cgdvp5p	.eJxVjEEOwiAQRe_C2pCBKYW6dO8ZyDAMUjVtUtqV8e7apAvd_vfef6lI21rj1mSJY1ZnhVadfsdE_JBpJ_lO023WPE_rMia9K_qgTV_nLM_L4f4dVGr1W5tAjMCAFkzJYAFAmEoJEtC7nofQee6xoEhKnUmUPLCz0DFLHhyq9wcD0jhG:1ow7DF:9a9mMJh2YzxNzTjn8rHvCjeYzXQbiszp8vsEgxpAYT8	2022-12-02 19:39:45.057263+00
2llv88xnqyj3h5s242uc0ls5wqzb8yk1	.eJxVjEEOwiAQRe_C2pCBKYW6dO8ZyDAMUjVtUtqV8e7apAvd_vfef6lI21rj1mSJY1ZnhVadfsdE_JBpJ_lO023WPE_rMia9K_qgTV_nLM_L4f4dVGr1W5tAjMCAFkzJYAFAmEoJEtC7nofQee6xoEhKnUmUPLCz0DFLHhyq9wcD0jhG:1ow7O3:ekLQqh2oMoz3VE4xJRYg-q3JxrD-U0w5EUFHBGEP0-g	2022-12-02 19:50:55.144909+00
7ojf1gemxxjqm2gyju6a0qr9x4w0jo9p	.eJxVjEEOwiAQRe_C2hDKSKEu3XsGMswMUjU0Ke3KeHfbpAvd_vfef6uI61Li2mSOI6uLAlCn3zEhPaXuhB9Y75OmqS7zmPSu6IM2fZtYXtfD_Tso2MpWm4Gts0ScLIIzKMjOGvSmw8A5QJ8SGN9TPm80AHeeGTIJDZCDEKjPFxarOK8:1ow8oT:aFuu6QzToLpq6cP3dNRlxfsYRj5oLHghL8hZxR-IMVE	2022-12-02 21:22:17.413918+00
8kouzx2ovd79ewcpvwuol0yowwilswqq	.eJxVjEEOwiAQRe_C2pCBKYW6dO8ZyDAMUjVtUtqV8e7apAvd_vfef6lI21rj1mSJY1ZnhVadfsdE_JBpJ_lO023WPE_rMia9K_qgTV_nLM_L4f4dVGr1W5tAjMCAFkzJYAFAmEoJEtC7nofQee6xoEhKnUmUPLCz0DFLHhyq9wcD0jhG:1ow92f:8_ISALD5-Md5uSxbEvvwvdo4uP5Bq9iePF_Se8sDvKw	2022-12-02 21:36:57.218653+00
ix9ifu7cucs628d7ek2m8jicrn6u8s68	.eJxVjEEOwiAQRe_C2hDKSKEu3XsGMswMUjU0Ke3KeHfbpAvd_vfef6uI61Li2mSOI6uLAlCn3zEhPaXuhB9Y75OmqS7zmPSu6IM2fZtYXtfD_Tso2MpWm4Gts0ScLIIzKMjOGvSmw8A5QJ8SGN9TPm80AHeeGTIJDZCDEKjPFxarOK8:1owd5h:9WQg2bhnz0noO8YrB2E1lul8HeldudC8o_0OUsvq89w	2022-12-04 05:42:05.144667+00
sfqyqet4rlojakne0zhar9ua32hgcco9	.eJxVjEEOwiAQRe_C2hDKSKEu3XsGMswMUjU0Ke3KeHfbpAvd_vfef6uI61Li2mSOI6uLAlCn3zEhPaXuhB9Y75OmqS7zmPSu6IM2fZtYXtfD_Tso2MpWm4Gts0ScLIIzKMjOGvSmw8A5QJ8SGN9TPm80AHeeGTIJDZCDEKjPFxarOK8:1owd8x:jnO9u-umcXly7w3VDBiz1XX5BqxW3cZ0gqQ-rDg2xf4	2022-12-04 05:45:27.216727+00
ay8hcngnnocodxx5x9qd24m8y9j1dm2s	.eJxVjDsOwyAQBe9CHSHM8nPK9D4DWlgITiKQjF1FuXtsyUXSvpl5b-ZxW4vfelr8TOzKYGCX3zFgfKZ6EHpgvTceW12XOfBD4SftfGqUXrfT_Tso2MteGytQ2UFbkJGSMiDHkA0qpxUEAJFjspHAmQxOGxVGHeVOhQBNUgZiny_lCzdD:1ozdF6:sKYGyYtNJ0ZvSEKwh0Tf-yUtShHF7R85_ps3VQL3zSg	2022-12-12 12:28:12.93932+00
1m4xipzc2vit90luk3evykdadq9biq4m	.eJxVjDsOwyAQBe9CHSHM8nPK9D4DWlgITiKQjF1FuXtsyUXSvpl5b-ZxW4vfelr8TOzKYGCX3zFgfKZ6EHpgvTceW12XOfBD4SftfGqUXrfT_Tso2MteGytQ2UFbkJGSMiDHkA0qpxUEAJFjspHAmQxOGxVGHeVOhQBNUgZiny_lCzdD:1ozfTr:Ni-p58YokLjXOXkHXoQMbaBSXudpF0A_sui-plEDxGI	2022-12-12 14:51:35.875793+00
cyi6wtdzml83ccsk5as2eclcx9jtiq0l	.eJxVjEEKgzAURO-StUiSH6267L5nCD_JT02bJqCmUErvXi1SEGb13sy8GVqbS1r0k6bgAzlNDwyRDanEWP1tmWliA3uximksy_gDOriVgTpCg_ZOaTPuhumaa5vTMgVTb5V6t3N9yY7iee8eDkacx3VtwHvo1UnaDtq-F1IgcitJcgccFAKsMVY0hitB2HSkqEHXEjdeUMfZ5wvKl0m3:1ozfja:oOIy5iFPMrMxQZadmieo0mce5dnzJ7t-a-XT8GUcYnk	2022-12-12 15:07:50.179171+00
rqz64aqyzjw6pnlak0u7bfbh6pf2fkya	.eJxVjDsOwyAQBe9CHSHM8nPK9D4DWlgITiKQjF1FuXtsyUXSvpl5b-ZxW4vfelr8TOzKYGCX3zFgfKZ6EHpgvTceW12XOfBD4SftfGqUXrfT_Tso2MteGytQ2UFbkJGSMiDHkA0qpxUEAJFjspHAmQxOGxVGHeVOhQBNUgZiny_lCzdD:1p3Zcj:fynBmPxk18xvCo1YZk60HIChd1THlHua_q536LV-pJk	2022-12-23 09:24:53.410278+00
bxi6dz1grv38r8m1jtvm6le3exrublnj	.eJxVjMsOgjAUBf-la9KUvnHp3m8g7e2tVGtJgLrQ-O-CISZsZ-acN3EAYy1L_8QpxYShx4dLmZxKzbn52zrjRE7kRRrSu7oMP9CnsDKhjtA7uGPZTLi5ch0pjGWZkqdbQnc708sYMJ_39nAwuHlY17rzUbtoZBRaRQDkppO2jV4Hy4wSaLiQggFrOVPSogGlFOPAZTBSCks-X9SaSM8:1p3yOD:17fay0sBeshrhyMleByenp778LlxplSJmBFzJVf5R84	2022-12-24 11:51:33.476433+00
q8ihqhfsaub39vfbo6fmcy43chz7byeo	.eJxVjEEOwiAQRe_C2hAKM0BduvcMBIZBqoYmpV0Z765NutDtf-_9lwhxW2vYOi9hyuIsDIrT75giPbjtJN9ju82S5rYuU5K7Ig_a5XXO_Lwc7t9Bjb1-azumYmNxUIzFQsTajeCHkmz2yqFhpw0YRWrQCsGzI0RUmjRkB2C8eH8A_pQ29g:1p3zBX:ddIwszh2RPIRovo4GWR__BtDu7sz31bD37yHzzMsAS8	2022-12-24 12:42:31.887762+00
n2pna849ghjv7mszr1vlmpkkgts8vor3	.eJxVjEEOwiAQRe_C2hAKM0BduvcMBIZBqoYmpV0Z765NutDtf-_9lwhxW2vYOi9hyuIsDIrT75giPbjtJN9ju82S5rYuU5K7Ig_a5XXO_Lwc7t9Bjb1-azumYmNxUIzFQsTajeCHkmz2yqFhpw0YRWrQCsGzI0RUmjRkB2C8eH8A_pQ29g:1p3zOd:dYUiPyn5iwb4A29ck9Y-W5VG_TxDw1vKEXMAnBMAku4	2022-12-24 12:56:03.627933+00
l04q5f210fs7s8relxi3kqefeai7mjxt	.eJxVjMsOgyAURP-FtSHIFVCX3fcbzAUulZZC4qObpv9ebUwTd5NzZubN0Lmy5mV40RRDJD_QE2NifV5Tqv52nWliPasFq9iA6zL-yBD9BkGfoUX3oLwbf8d8K9yVvEzR8r3CDzvza_GULkf3dDDiPO5rJFBSBiMtkAoSCJqmrcGCsUabLQvfodAaFYH2oROiJnCoWkfaK8k-X9C4SWY:1p3zZc:ikrZvlqKD6kwuoi2YUD7rN2xbc4VOgYrtanamVB5orE	2022-12-24 13:07:24.851489+00
yltidt8mnkx16du7676y2fxqjh83mxww	.eJxVjMsOgjAQRf-la0L6kFJcuvcbmmlnKtXaJkDdGP9dMMSE7Tnn3jcD70vNi33RFEMktPSEmNg515Sav60zTezMhGANs1CX8UdsxBWq_ggd-AflzeAd8q20vuRliq7dkna3c3stSOmyt4eDEeZxXfNO-zDI3kgnpQjKGCFEjwac9Np1RpM3qDVpHLQywaFSHJEcRy5PDoh9vs0ySfw:1p3zlW:O9IxhSsS2CdLFXPDq2y47-MciApNYps0bq76mlvWbkk	2022-12-24 13:19:42.582501+00
r56kbvhvewck22e2398qaemtsu04pdui	.eJxVjcsOwiAUBf-FdUPglpdduvcbyOVRiyIkbXFj_HetaUy6nZmc8yLofW1ltc84pzHFYOMDUyZDaTl3f9uWOJOBcCAdsdjW6UdsCl_YmyN06O-xbCbcsFwr9bWsc3J0S-huF3qpIebz3h4GJlym7Ywp9BgVB9YLro0TIEUQhmnlRwDNIOiRnbiWUqE0EpQQCM4YrwHROPL-AKsTSHA:1p3zxI:kORXeQbo9pBKprEGb4PnWyYIGZIrX9inLdniq2uJF5w	2022-12-24 13:31:52.939185+00
nkppb5s00otj5r7xzxlcqis6t736bu7w	.eJxVjEEOwiAQRe_C2hAKM0BduvcMBIZBqoYmpV0Z765NutDtf-_9lwhxW2vYOi9hyuIsDIrT75giPbjtJN9ju82S5rYuU5K7Ig_a5XXO_Lwc7t9Bjb1-azumYmNxUIzFQsTajeCHkmz2yqFhpw0YRWrQCsGzI0RUmjRkB2C8eH8A_pQ29g:1p404H:gmteAksJJwrLk6xvMgZS9MpWx44aK5fY1hT8eJ3aG8g	2022-12-24 13:39:05.880103+00
pr1jee0wscaqa529kt94pdrne1sqzqb4	.eJxVjDsOwyAQBe9CHSHM8nPK9D4DWlgITiKQjF1FuXtsyUXSvpl5b-ZxW4vfelr8TOzKYGCX3zFgfKZ6EHpgvTceW12XOfBD4SftfGqUXrfT_Tso2MteGytQ2UFbkJGSMiDHkA0qpxUEAJFjspHAmQxOGxVGHeVOhQBNUgZiny_lCzdD:1p40sG:7n8pFfxAUhj5e4p6A9mTpdkUZ1afR5fbQ_zGy0toLH0	2022-12-24 14:30:44.828734+00
aj07ummg8obkjqfq1tn0wsg7h1ie1rhv	.eJxVjEEOgjAQRe_SNSGUSnFYuvcMzbQzlWptE6BujHcXDDFh-977_y3QuVzSYl48BR-YDD8xRDGkEmP1t2XmSQxCKlEJg2UZf8QEWqGCI7ToHpw2Q3dMt1y7nJYp2HpL6t3O9TUTx8veHg5GnMd13QNpRZKsQ6WlVZ7ItZI8NIqAOkcn9NSBU30DnqxGrwHOrIC58S1q8fkCFhtLMw:1p41NS:ZEQwohBMLL-rz1AZKJNiYnQg9tT-vmVcnoXooWulBK4	2022-12-24 15:02:58.019034+00
xnh9mbmlb0r1ex6jv3qw5hl927obim9t	.eJxVjMsOgyAQRf-FtTEgCOKy-34DGZih0lJMfHTT9N-rjWni9pxz75tBCONaFveiKcVE6OgJKbO-rDlXf7vONLGeCcUq5mBdhh9xCTeo-Bl6CA8qu8E7lNtYh7EsU_L1ntSHnevriJQvR3s6GGAetjVvrYoSUVEXo0HeRaOVJI_CNlq11gqjEZBL34LSnDQHiVIgmga9toJ9vt2hSaM:1p41Yl:rbXlLfImbBX7OwOVVldRyXXQgE45WHS2gSWapwdUOyY	2022-12-24 15:14:39.462805+00
5vyxbyttdbppbc7phcorynx65i8ol8jt	.eJxVjMsOwiAUBf-FdUN4Crh07zc0F7hYFGnSFjfGf7c1jUm3M3POm0AIY6tL_8Ipp4yxxyfkQs61ldL9bZtxImfCNelID20ZfqTPcYWKH6GH8MC6mXiHehtpGOsyZU-3hO52ptcxYrns7eFggHlY1-lkTFTMMCuctwm1Ba28k6ABOaKQziETgnEMKJMLUnFpg2PCeobcKPL5AtQqSUI:1p41yH:oNsnqj58CyiEnqOA5dKHtNquK1GimzgPLbXy44STq50	2022-12-24 15:41:01.220316+00
7y7mhcxnt985hwbrykrljjxx2kpjubad	.eJxVjEEOgjAQRe_SNWlgKIWydO8ZmmlnkGotCVA3xrsLhpiwfe_9_xbo_ZTTal88hyEwWX5iiKJPOcbib_PCs-hFpUUhLOZ1_BEbaIMKztChf3DaDd0x3Sbpp7TOwck9kYdd5HUijpejPR2MuIzbGhwwc8XojEZSDFgDlYYYnO4AfaeMGzo_tEitN1o3TlHdMvqqqaEEJT5fGQZKtQ:1p429T:nvjT6tE3mZ323R_VbNqIY32TpcgvC7y89n-7CTzTRt4	2022-12-24 15:52:35.67896+00
qwawh8471zzucw1y18avgadekavxu4pa	.eJxVjMsOwiAUBf-FdUO4YIG6dO83kMvLoghJW9wY_93WNCbdzsw5b4LO1VYW8wpTiil4E56YMjmXlnP3t20OEzkTUKQjBtsy_ohJfoUncYQW3SOUzfg7llulrpZlSpZuCd3tTK_Vh3zZ28PBiPO4rgcWgetBRMs040IqRGQYEYBH2WsvmIIohfLcKg_W99xqAQyGqK0UWpPPF8j2SQE:1p43Gb:oE3Kr3eNpPqOK8ovAxpN3KjBhyqWwevEn33pWW7cPHs	2022-12-24 17:04:01.011943+00
ov0xk9i84xg12cf1zqk5al6f2l1k386s	.eJxVjMEOwiAQBf-Fc9OUgiA9evcbyC4sFkVI2uLF-O-2pjHpdWbeezNwrtS82BdNMUTylp4QExtyTan52zrTxAbGz6xhFuoy_oiNfoVSHiGCe1DejL9DvpXWlbxMEdstaXc7t9fiKV329nAwwjyua9Ub4wUFpzqDWkHgXAN2wgQUHDRyoaQAUJLTCTUZHYwxvdOBKwXgkH2-5KZKCw:1p43Og:sgkRUydSpWPMLVbgRRRq-ARdVHOqo1RQ4LNCPOVz1bY	2022-12-24 17:12:22.098722+00
il6tedkqeqh4403g2m9ydvi92xcaor56	.eJxVjEEOwiAQRe_C2pBScMi4dO8ZyAwMUjWQlHbVeHdt0oVu_3vvbyrQupSwdpnDlNRFOadOvyNTfErdSXpQvTcdW13mifWu6IN2fWtJXtfD_Tso1Mu3hhExWckRBmQPlI3xxIPFzNaQZ2PBWSJwRs7sBX1GxDH6bACIIqv3Bwh_OEM:1p43Xb:4pJj7vPsC3klDFPaaA2xWBfq60CClNXK_hlZ_l2Zp64	2022-12-24 17:21:35.802658+00
1x653ow4j6cklnwc76ublmguaebk7lfc	.eJxVjMsOwiAUBf-FdUOA8rAu3fsN5AIXiyIkbXFj_Hdb05h0OzPnvAl4X1tZ7AunFBMGi09ImZxLy7n72zbjRM6ED6QjFtoy_ohNYYVSHaED_8CymXCHcqvU17JMydEtobud6bUGzJe9PRyMMI_rWnPZMyMlG5TnrmeCeYPaAQolDGc9OOkGxqMxHBSAEEpGo41hcBIaoyefL60mSMI:1p43cT:h_KLPZ0Nqj_6qc0aI87S0SRtfWbTWw0DjsH87MYmglQ	2022-12-24 17:26:37.43919+00
dfd5x4swm2cfzxikppmlh1qwjvc4s28z	.eJxVjMsOwiAQRf-FtSEDBca6dN9vIDM8pGogKe3K-O_apAvd3nPOfQlP21r81tPi5yguwlhx-h2ZwiPVncQ71VuTodV1mVnuijxol1OL6Xk93L-DQr18a6fMAGgMjDYoHkBDwOSYkrYaFQzEhkdQGVGRJdLamowOEeisXcpBvD_QQjb5:1p47CB:d4VF1oRJD2554j_nhdsb1IrNqf02P9F46EBw_OkTZxY	2022-12-24 21:15:43.614209+00
wpxvi2jv70j82spw018fh8vc5qmanb3h	.eJxVjMsOwiAQRf-FtSEDBca6dN9vIDM8pGogKe3K-O_apAvd3nPOfQlP21r81tPi5yguwlhx-h2ZwiPVncQ71VuTodV1mVnuijxol1OL6Xk93L-DQr18a6fMAGgMjDYoHkBDwOSYkrYaFQzEhkdQGVGRJdLamowOEeisXcpBvD_QQjb5:1p4Dag:s8QlYzCl7pIPdjaHd4uarFBghk8KI9XYUINmX4Ivszw	2022-12-25 04:05:26.128573+00
qp5uajvgd78fk2y25kflu2n99mhyh1fm	.eJxVjE0OwiAYBe_C2hAof8Wle89APvpAqgaS0q6Md9cmXej2zcx7sUDbWsLW0xJmsDPTgp1-x0jTI9Wd4E711vjU6rrMke8KP2jn14b0vBzu30GhXr61MF5nBeg05uwgxuysVilC-sFq4710FgShoiFtRbKCFJQE3IBovWTvDwQyN98:1p4DsV:us4pow6NryneUvxD0aJE5_R-G5O2unQd0Dyo74-ec8U	2022-12-25 04:23:51.579521+00
75u43otajuq5790r60dinvorwy49t8ag	.eJxVjMEOgyAQBf-FsyESEcFj7_0GsuxCpaWQqPTS9N-rjWnidWbeezNALDWv9uXnGKIn658QExtzTan527r4mY1MAGuYhbpOP2IjbVCqM3SAD593Q3fIt8Kx5HWOju8JP-zCr4V8uhzt6WCCZdrWSnVBQks9ms5pJOHbEJxzQAoHQKG9HoTUUveKwCBqLTpSW0jCBAPIPl8qsEsu:1p4F1A:r9SdPhCmgSgkRWfEBAge6Ng7ty7JWg7BglfzGF7BDF8	2022-12-25 05:36:52.968983+00
0q9prur3x5vr39e7i54w6tawhprnsfn5	.eJxVjcEOgyAQBf-FszGiIOKx934DWZal0lJIVHpp-u_VxjTxOjN5780AMZe0mhfNwQdyhp4QIhtTibH627LQzEbGLauYgbJOP2KC26BQZ2gBH5R24-6QbrnGnNY52HpP6sMu9TU7ipejPQ1MsEz7Ge-xQe5BKqmsbFEJFINzXG_C2wbJo-w5amiFt72WqIl3qCQ5HITt2OcLDLxKjg:1p4FRf:23aRH24NT_tf2Ytqdc-SSlNCsIlcQZND6c74Ob4YZsE	2022-12-25 06:04:15.181465+00
0705xuc0p75664v239ffldw82h08s44y	.eJxVjEEOwiAUBe_CuiFQqIBL956BAP9jUYSkLW6Md7c1jUm3M2_em7gQaiuLfeGUYkKw-HQpk3NpOXd_22acyJnwQDpiXVvGH7EJVij1EXoXHlg2A3dXbpWGWpYpebpN6G5neq2A-bJvDwejm8e1ZoPRDNErpQRD5g1EfhI6agkqSAguImccpeYSezE4EEqvAUQTIjDTk88XBDBKPg:1p4FZT:6UU2gcbxCm72PeLZJO3HBiUgOE-_gEceglazk6tL4-M	2022-12-25 06:12:19.609015+00
2zq7kdhjjh6p0ncu994smm29i3o63ito	.eJxVjMsOgyAUBf-FdUMkIF667L7fQO4Dim2DiejK9N-riYt2e2bmbCriupS4tjTHUdRVOa8uvyMhv1I9iDyxPibNU13mkfSh6JM2fZ8kvW-n-3dQsJW99t5mh530HCwBi0ldzkSE4nlANpBgMA4c9F4wMAMYK34XxYQckNXnCzKcOT0:1p4FZi:ajBcyF8cDh0pYhmLafwG_NnAynzHcxJH6HsF0AS9eoo	2022-12-25 06:12:34.253294+00
fzxv8wz2c04irv5e4woryq6rx6kl6gm9	.eJxVjMsOgjAUBf-la9NQ6IO6dM83NL2PWtS0CYWV8d-FhIVuz8yctwhxW3PYGi9hJnEV2onL7wgRn1wOQo9Y7lViLesygzwUedImp0r8up3u30GOLe-1UhY7VCkaZxyYHp1GPRIpv4MEHXJCYxX62OsE1hv0rAZ0hglHDYP4fAET-jic:1p4Faj:oCek8ufa2lgmV7j57xrvdldH2rCI0Kwmm0GWGXyvtMU	2022-12-25 06:13:37.842082+00
vqkcsn1jcq09n7jjosjrsigvfr21bu5r	.eJxVjMsOgyAUBf-FdUMkIF667L7fQO4Dim2DiejK9N-riYt2e2bmbCriupS4tjTHUdRVOa8uvyMhv1I9iDyxPibNU13mkfSh6JM2fZ8kvW-n-3dQsJW99t5mh530HCwBi0ldzkSE4nlANpBgMA4c9F4wMAMYK34XxYQckNXnCzKcOT0:1p4Fc9:aoLoCwmX73JSrWPocaDboERyHsO7v0EdKmLOZC16jGw	2022-12-25 06:15:05.35745+00
3jj9w6e6msmagn49fv3xdf3vpupv48eb	.eJxVjUEOgyAUBe_C2hgURHDZfc9APh8otBQSlW6a3r3amCZuZybvvQkglppX_XJz9NFZ7Z4QE5lyTan527q4mUykC6QhGuoafkRHu8GBnaEBfLi8G3uHfCstlrzO0bR70h52aa_FunQ52tNAgCXsZ8yBQjH6fmB0NGgl0s5yB4x6IYTE3lIBXCFjgolNKO5BckVVbyS3kny-AsFJrA:1p4jsJ:KCh61DIlaT0nluL8GG4sZH1lHbQqVi0ZH0y3105Jebo	2022-12-26 14:33:47.848971+00
dojal9ueme2urr7al1km6rkbz6qs5iu1	.eJxVjEEOgyAUBe_C2hBABXHZfc9APnyotBQSlW6a3r3amCZuZ-a9NwHnSs2refk5hujR-CfERMZcU2r-ti5-JiPhSBpioK7Tj5iIG-z0GVpwD593g3fIt0JdyescLd0TetiFXgv6dDna08EEy7StLSqrcRAt4xyDdNhyj6EVndAggmDYa1DIdWf7gVkppQKwCpkTrhfBMfL5AhHWSk4:1p4Fjh:yjd_aS6_hxSphiZA1FifmeicWiH8OuJaaYv5k6uXLO4	2022-12-25 06:22:53.644739+00
lgrhi5td5kb2nudiqzxyc9ad07mc9ecy	.eJxVjMsOwiAQRf-FdUNKKWV06d5vIDAzWBRp0ocb47_bmsak23POvW_hEYelzO7FY4qJyfHTpyzOZcm5-ttl4lGchUqiEs4vc_8jLtEKTXuEweODy2bo7sttkDiUeUxBbonc7SSvA3G-7O3hoPdTv64BMFCrDAIS1EidQgO61uwbsEorZUFb1iYEHRniSVmKpL1hXVuArhGfLwODSbE:1p4kD4:FeLYFr5tiGDw6ARIqu5125331klhAsIBNljOlad717o	2022-12-26 14:55:14.298266+00
e831xnq9m0ges41zjdljpceqaxl8vzzc	.eJxVjMsOgjAUBf-la9NQ6IO6dM83NL2PWtS0CYWV8d-FhIVuz8yctwhxW3PYGi9hJnEV2onL7wgRn1wOQo9Y7lViLesygzwUedImp0r8up3u30GOLe-1UhY7VCkaZxyYHp1GPRIpv4MEHXJCYxX62OsE1hv0rAZ0hglHDYP4fAET-jic:1p4KMb:wefzf0gxND2dqSCK0Gc58i5NsAbzXoavYX9mDvHAgH4	2022-12-25 11:19:21.858785+00
o7bhho0rts8o843uf149icjqjtl0jwia	.eJxVjMsOwiAQRf-FtSHIG5fu-w1khgGpGkhKuzL-uzbpQrf3nHNfLMK21riNvMSZ2IUZyU6_I0J65LYTukO7dZ56W5cZ-a7wgw4-dcrP6-H-HVQY9Vs7K0BrwCKzzY4InDWodfBgSGIiYxQm7VTAs9E-KFkAlRBChaKKh8TeHxRKODQ:1p4kEB:9k5llm0W-8SuRdQJbdkmqb8ece0AV1K1cyeo98gx6iY	2022-12-26 14:56:23.29732+00
rx822eprpiblq0tk5qdlfqo6dok86xhu	.eJxVjMsOwiAUBf-FtSFw20Jx6d5vaO4DpGogKe3K-O_apAvdnpk5LzXhtuZpa3GZZlFn1Qd1-h0J-RHLTuSO5VY117IuM-ld0Qdt-lolPi-H-3eQseVvTeIpyAidsVaSY-lslNRBDwEhgZEhoBcbehpGQ845j0heDAMPkNio9wcXuDha:1p4KfQ:f02aeIemRuNOHdYac0pXizPO9lN6bYmuto1JUe1ggyE	2022-12-25 11:38:48.883311+00
287j3nmg0ybnb0dip0vb05fyxnruihg1	.eJxVjMsOwiAUBf-FtSFw20Jx6d5vaO4DpGogKe3K-O_apAvdnpk5LzXhtuZpa3GZZlFn1Qd1-h0J-RHLTuSO5VY117IuM-ld0Qdt-lolPi-H-3eQseVvTeIpyAidsVaSY-lslNRBDwEhgZEhoBcbehpGQ845j0heDAMPkNio9wcXuDha:1p4Kfd:wq712AImIckq80VNDFAI8aPQ4Lnbu3hSYVi47aqNsiM	2022-12-25 11:39:01.611396+00
wlcvyky0opt8vrc2txe9fx9jtjujw7c2	.eJxVjMsOwiAQRf-FtSHIG5fu-w1khgGpGkhKuzL-uzbpQrf3nHNfLMK21riNvMSZ2IUZyU6_I0J65LYTukO7dZ56W5cZ-a7wgw4-dcrP6-H-HVQY9Vs7K0BrwCKzzY4InDWodfBgSGIiYxQm7VTAs9E-KFkAlRBChaKKh8TeHxRKODQ:1p4kGL:-mUxnt63uzWy08g9J_To6x7YKaR024ttnP5f4dE4ZoI	2022-12-26 14:58:37.337154+00
oq8vs8vd05hbspf1w2kjv3bxcrm3x0p0	.eJxVjMsOgjAUBf-la9NQ6IO6dM83NL2PWtS0CYWV8d-FhIVuz8yctwhxW3PYGi9hJnEV2onL7wgRn1wOQo9Y7lViLesygzwUedImp0r8up3u30GOLe-1UhY7VCkaZxyYHp1GPRIpv4MEHXJCYxX62OsE1hv0rAZ0hglHDYP4fAET-jic:1p4Kgk:AFjdsPGqWZzsK_dQXliGhIkGJFoxDNzYlV-eU1by8dw	2022-12-25 11:40:10.846397+00
fwf27rim4a6gyb1xwf866fqg8b16r124	.eJxVjMsOwiAUBf-FtSFw20Jx6d5vaO4DpGogKe3K-O_apAvdnpk5LzXhtuZpa3GZZlFn1Qd1-h0J-RHLTuSO5VY117IuM-ld0Qdt-lolPi-H-3eQseVvTeIpyAidsVaSY-lslNRBDwEhgZEhoBcbehpGQ845j0heDAMPkNio9wcXuDha:1p4KhO:7SNc26Pxr52mJ-fy-4rsDqIO1Dl_GHikxDQJ3Zskxxg	2022-12-25 11:40:50.337547+00
xcj34spnsx8ukzb3sfwdikofuulyoxvu	.eJxVjMsOwiAQRf-FtSHlMQVcuvcbyAwDUjU0Ke3K-O_apAvd3nPOfYmI21rj1vMSJxZnAaM4_Y6E6ZHbTviO7TbLNLd1mUjuijxol9eZ8_NyuH8HFXv91jq4ksAAkrMGCjAkLCOxDgasz0Owhoiw2EIZA2nrhmzJe5UUJw5KvD8dpDjP:1p4laE:KF4je5wX3O61giCOnUa-rUQGM-MyLg3-sM_8OaQw1BU	2022-12-26 16:23:14.17493+00
uv2znptk66z5r6r6shb5r407myijbx7k	.eJxVjMsOgjAUBf-la9NQ6IO6dM83NL2PWtS0CYWV8d-FhIVuz8yctwhxW3PYGi9hJnEV2onL7wgRn1wOQo9Y7lViLesygzwUedImp0r8up3u30GOLe-1UhY7VCkaZxyYHp1GPRIpv4MEHXJCYxX62OsE1hv0rAZ0hglHDYP4fAET-jic:1p4Kht:PtnMyEVV0cQHFBqQENjTr5zEhs33EhVMuuG-0od-XHA	2022-12-25 11:41:21.625319+00
1fty1cegsgv8wgvvoadr2pyiy62l0tay	.eJxVjMsOwiAUBf-FtSFw20Jx6d5vaO4DpGogKe3K-O_apAvdnpk5LzXhtuZpa3GZZlFn1Qd1-h0J-RHLTuSO5VY117IuM-ld0Qdt-lolPi-H-3eQseVvTeIpyAidsVaSY-lslNRBDwEhgZEhoBcbehpGQ845j0heDAMPkNio9wcXuDha:1p4Km0:Uz54cXOBsHKxxsdz19nIgNRsvF0a2IhypcowtqJUcWY	2022-12-25 11:45:36.418631+00
ryj2ynoveci9iu0a2u4rmmfb0shhbrhn	.eJxVjDsOwyAQBe9CHSHM8nPK9D4DWlgITiKQjF1FuXtsyUXSvpl5b-ZxW4vfelr8TOzKYGCX3zFgfKZ6EHpgvTceW12XOfBD4SftfGqUXrfT_Tso2MteGytQ2UFbkJGSMiDHkA0qpxUEAJFjspHAmQxOGxVGHeVOhQBNUgZiny_lCzdD:1p4m2N:58I_mFZvSRRnNYPPsf-uu9gOWiA9TGjOaTTEQcKeIh8	2022-12-26 16:52:19.297208+00
hex8x9ppbf419decu4pzg72npnog63h1	.eJxVjMsOwiAUBf-FtSFw20Jx6d5vaO4DpGogKe3K-O_apAvdnpk5LzXhtuZpa3GZZlFn1Qd1-h0J-RHLTuSO5VY117IuM-ld0Qdt-lolPi-H-3eQseVvTeIpyAidsVaSY-lslNRBDwEhgZEhoBcbehpGQ845j0heDAMPkNio9wcXuDha:1p4KmB:oxFTMQgmtotR8ICcR0Z1mdgMKCwlb9r28N22_EvLsbo	2022-12-25 11:45:47.275803+00
6rackj3w8qks8jeianxakck53ncapt73	.eJxVjMsOwiAUBf-FtSFw20Jx6d5vaO4DpGogKe3K-O_apAvdnpk5LzXhtuZpa3GZZlFn1Qd1-h0J-RHLTuSO5VY117IuM-ld0Qdt-lolPi-H-3eQseVvTeIpyAidsVaSY-lslNRBDwEhgZEhoBcbehpGQ845j0heDAMPkNio9wcXuDha:1p4hkM:ADRTTrNfvO37fAOc3JCyP0p4ieWX8VCUsMN3ZmtwUWY	2022-12-26 12:17:26.195785+00
s11tpr288a0vlzlg4yrm3hek6rtn1pnr	.eJxVjMsOgyAQRf-FtTEgiI9l9_0GMjBDpaWQqHTT9N-rjWni9pxz75uBc7mk1bxoDj4QGnpCiGxMJcbqb8tCMxuZiKxiBso6_YgJuMG2O0ML7kFpN3iHdMu1y2mdg633pD7sUl8zUrwc7elggmXa1r33XjkvlaQWO1QcBHe2cb1WQqPk2iPCzptBKgGD0Ja4lJY7BY3oPPt8ARyBSh0:1p4mie:ekoIE90tVVMbVMiHAenHR3GmrloEz3OvmG7PFwjT208	2022-12-26 17:36:00.544131+00
3kt37ae9wlyfm7ezyn6r6kflprz8d4l1	.eJxVjMsOgjAUBf-la9NQ6IO6dM83NL2PWtS0CYWV8d-FhIVuz8yctwhxW3PYGi9hJnEV2onL7wgRn1wOQo9Y7lViLesygzwUedImp0r8up3u30GOLe-1UhY7VCkaZxyYHp1GPRIpv4MEHXJCYxX62OsE1hv0rAZ0hglHDYP4fAET-jic:1p4hmM:7sFRv3iVd0sJD-oXTyaJsQPsPlDuJukuptYL8h3vrDw	2022-12-26 12:19:30.134675+00
dnhdzbk87xwbs2q50kvhosmnnejnrgi2	.eJxVjMsOwiAUBf-FtSFw20Jx6d5vaO4DpGogKe3K-O_apAvdnpk5LzXhtuZpa3GZZlFn1Qd1-h0J-RHLTuSO5VY117IuM-ld0Qdt-lolPi-H-3eQseVvTeIpyAidsVaSY-lslNRBDwEhgZEhoBcbehpGQ845j0heDAMPkNio9wcXuDha:1p4iGT:yvgB7jMCBzFMzyF_carjFXlGWz9w2_LyE0sT8f_q4PI	2022-12-26 12:50:37.556516+00
o5fvluticqfbonduid33xqsa5vyau5jh	.eJxVjEsOgkAQBe8ya0JocH4u3XsG0tPdyCgOCTBujHcXDDFhW1XvvRUSjTkt7Uum2EXhVp4YB3VOeRiKv82zTOqsIKlCtZiX_kfayCvU_ggD0kPSZviO6TaWNKZliqHcknK3c3kdWYbL3h4Oepz7dd05sXVDgcmwJ-eaIOgAiDUwVGD5VNvOewb2GjAYqcihNt5AqMFSoz5fJzBKQA:1p4n0E:eiF7txpGabtLeLjEfU3mC8y0_oWiK7I99hxqq9XOGUY	2022-12-26 17:54:10.215392+00
13ju2cs6v852t31g7hhskpsg0vifiinh	.eJxVjMsOwiAUBf-FtSFw20Jx6d5vaO4DpGogKe3K-O_apAvdnpk5LzXhtuZpa3GZZlFn1Qd1-h0J-RHLTuSO5VY117IuM-ld0Qdt-lolPi-H-3eQseVvTeIpyAidsVaSY-lslNRBDwEhgZEhoBcbehpGQ845j0heDAMPkNio9wcXuDha:1p4iGu:PXWxxPkc79zEEBD2EZSBWJI2arF4rrHGJp4RcpnhCN8	2022-12-26 12:51:04.044133+00
kyvj2f2vmvwwt0l6pjmnqbbj3nqkazpa	.eJxVjEEOgyAUBe_C2hBRQHDZfc9APvCptBQSlW6a3r3amCZuZ-a9NwHnSs2reeEcQ0Rv8AkxkTHXlJq_rQvOZCQMSUMM1HX6ERP9BkV7hhbcA_Nu_B3yrVBX8jpHS_eEHnah1-IxXY72dDDBMm1rJTk4rq22qm-d9Ep3IKDzwtqgRM-tR2a1DigUBuZCwCEg8kFLgSg1I58vHkRLGQ:1p4iMZ:dqNzLFL1XHCQNvrDpNvvtjBtqutJk2ADoKtHwSLYkQg	2022-12-26 12:56:55.107735+00
zdiefir0qcq758mgersdg05mzpf5hyuf	e30:1p4nCs:D6nWvjYjI_WNE4VLWzhAAB8cHKUY2sQeLP5aex2D8Hs	2022-12-26 18:07:14.068041+00
bup35wmfe9d0q4wxyzi12xf43okzyle0	.eJxVjEEOgyAUBe_C2hBQEHDZfc9AvnyotBQSlW6a3r3amCYu38zkvQk4V2pe7cvPMUSP1j8hJjLkmlLzt3XxMxkID6QhFuo6_YiNuEHJz3AE9_B5N3iHfCvUlbzOcaR7Qg-70GtBny5HezqYYJn2X8Vd0CyoAG3fY9BG837bopfAESW0XCOXUqhOS2U6g5oxwY1E4duRSfL5AufHSMU:1p4jHz:fkLTIDd74fReJu0sP4ji0jMMH8BAdHKOgHk03f4Skjk	2022-12-26 13:56:15.430956+00
0su3yegg1pirtn46nlen4mxvb5fig7fx	e30:1p4nED:0vM7Oc1R4ICD_9mQ1pASVf9VWXdVz-n5trcPOik8QfM	2022-12-26 18:08:37.028482+00
ndfukxbil7b6ajyyf6j80uvndm0zlt9h	.eJxVjMEOgyAQBf-FszEFFMVj7_0GsrBLpaWQqPTQpv9ebUwTrzPz3puBc7mkxTxpCj4QGnpAiGxIJcbqb8tMExsYf7GKGSjL-CMm4Ao7foQW3J3SZvAG6Zprl9MyBVtvSb3bub5kpHje28PBCPO4rgUIKQTXvbe8Qd7IUysb1M62intLXimtEXrtSWELStrGd4I6ib7nwgnBPl__SEnq:1p56DG:la7TQO47rfuZJ-s8zisBtQXGT3m5RQRSIPgN-NIZKf8	2022-12-27 14:24:54.336608+00
3t17cqrz2k16dbjnkahwc9lvqecsz54k	.eJxVjMsOgjAUBf-la0KgWtrL0r3f0PQ-kCqWBKgb478LhpiwnZlz3ioQjTkt_iVT7KKwl2eIg2pTHobib_Msk2qVrlShfMhL_yM-8gqtPkIM9JC0Gb6HdBtLGtMyRSy3pNztXF5HluGyt4eDPsz9uhbtNIvFmrpKk-kYQZx1VgPVZ2hOAcBYqEhbaxpkRAOOuQtIBiwKqM8X7WRKWQ:1p56Yt:N4CMmquE0yMg3CTYMvAU9OOtGmJsnL7y_pz7PMKnH2w	2022-12-27 14:47:15.262212+00
bf597ewenypjz89ff442jfq7lilqkl4m	.eJxVjMsOwiAQRf-FtSEyvF267zeQgQGpGkhKuzL-uzbpQrf3nHNfLOC21rCNvISZ2IVZwU6_Y8T0yG0ndMd26zz1ti5z5LvCDzr41Ck_r4f7d1Bx1G8NCBJAeFeiUCSUPGupyKeojSgxF2O8J3S-ZEMajYyqWMhWUnECEgB7fwD2Njfg:1p56co:F8EvDZlmaRqdOOYqliOPuxvkPAE3VxDkY17hlIf0ui4	2022-12-27 14:51:18.807668+00
h2irzib3uxp63ij3yb4joyk1wmsqkpxl	.eJxVjUEOgyAQRe_C2hCBjKjL7nsGMwxjpaWQqHTT9O7VxjRxM4v3Xv68BRLlktbhxXMYA_uBnxii6FOJsfrbsvAseqGVqMSAZZ1-ZAh-g9acoUN6cNqNv2O6ZUk5rXNwck_kYRd5zZ7j5WhPAxMu0_7MK6M9GnC1bnwHI7bK2u0CgYEWxtY50IaYVddYqLe0JkaDjjpSzOLzBd27SlI:1p56rq:u8QrkJGIa8wFABrhrNLwjjjZJkn4z4b9J-zMNHRJU9o	2022-12-27 15:06:50.029769+00
seuzzp00yiyv0wdmd7g8mmmm0paqpep1	.eJxVjMsOgjAQRf-la9L0AVRYuucbms50kGptE6BujP8uGGLC9pxz75s5xFzSal80hzGQt_R0IbI-lRirvy0LzaxnSrGKWVfW6Uds8Bs09RmCwwel3fi7S7fMMad1DsD3hB924UP2FK9HezqY3DJt604gyItUQkKjPRikcfRGkgDRAAERdNSZlhQIrUQthdRetrsjjUiGfb74A0pp:1p56uV:LTq1o-75kQfqFHOMfS3JR5Eu2-CSOvx1KQrTEc8Y430	2022-12-27 15:09:35.838653+00
g88o71zigpwkvo93giazc0ikyq28e3ye	.eJxVjMsOwiAQRf-FtSEyvF267zeQgQGpGkhKuzL-uzbpQrf3nHNfLOC21rCNvISZ2IVZwU6_Y8T0yG0ndMd26zz1ti5z5LvCDzr41Ck_r4f7d1Bx1G8NCBJAeFeiUCSUPGupyKeojSgxF2O8J3S-ZEMajYyqWMhWUnECEgB7fwD2Njfg:1p56wO:k_WDwjsu_5GJiv_dlQ8PSvnv-YnKxGkeQ2V42m5MzzY	2022-12-27 15:11:32.149026+00
vuf41s7ilucr9ahoh06rqmdpfeyudbbp	.eJxVjEEOwiAQRe_C2pAZaIu4dN8zEIaZStXQpLQr492VpAvd_vfef6kQ9y2HvcoaZlYX5Tp1-h0ppoeURvgey23RaSnbOpNuij5o1ePC8rwe7t9BjjV_aw-J8IwGkHrL5JJMEzsUIOhJSIS8eDeIIbAGOgS0jENjYlMSp94fH0E4pg:1p57EO:OSyFTkceFyivL4U-CEjyFkHDxKb7-AYeq84oRGTZNHc	2022-12-27 15:30:08.484541+00
lchs7t091ybpatw7m1hch04pru55ksk2	.eJxVjEEOwiAURO_CuiGAEKhL956h-fA_FkVI2uLGeHdb05h0M4v3ZubNIITayjK8aEoxEQ70hJTZubScu79tM03szNSJdWyAtow_MiRcoTVH6CE8qGwG71BulYdalil5vlX4bmd-rUj5sncPByPM47r2WmtrLKGJTpAAt6aJ2vYCsEftjFPKIURjPKEM3knZe6UUSaWljoJ9vt0NSXI:1p58uS:7YJeaRPUEf-i3QtxUYCrXHfKGm-qrKPJqNsgbgYg5Dk	2022-12-27 17:17:40.301746+00
k7mhksd55pvyeoo6rx20qmktlvvt9y4r	.eJxVjMsOgjAQRf-la0JsqX2wdO83NNPpVKrYJkDdGP9dMMSE7Tnn3jcDxFLz4l40pZgoOHpCGlmf6zg2f1tnmljPhGQNc1CX4UdcCivU6gg94IPyZsId8q20WPIyJd9uSbvbub2WQONlbw8HA8zDuiYU1kgVkWuPPgZB4sw9cYWditEKLU0wUitj6aTIcMAudiSCBQApY2CfL__lSqg:1p58yE:kQzmWg1pMm7omTzqGrCNBEdoVXB7nkMqcua643w0hjc	2022-12-27 17:21:34.61755+00
ims7ef9647l5u2a9bip4zpg0ejlsuf5k	.eJxVjMsOgjAQRf-la0JKactj6d5vaGbaGaliSYC6Mf67YIgJ23POvW8B3k85re5Fc-RIwdET4ij6lMex-Nu80Cx6oYwohIO8Dj_iYthg05whgn9Q2k24Q7pNpZ_SOkcs96Q87FJep0Dj5WhPBwMsw7auQsuoWo21rckYaSVCQOx8x7UNprLEmomaoNiw9pWRyrbAWAGqRkotPl_9xUpZ:1p59Cm:iogVDDJilVe54jRVXgw-Kl1SaTxcl8hn4cG33DWmru4	2022-12-27 17:36:36.219963+00
tid6urd2bpl8339d17sq3lamg7mc6yfq	.eJxVjMEOwiAQBf-Fc0MKLYg9evcbyMIuFkVI2uLF-O-2pjHpdWbeezPwvtS82BdNMURCS0-IiQ25ptT8bZ1pYgOTmjXMQl3GH7ERV3gyR-jAPyhvBu-Qb4X7kpcpOr4lfLczvxakdNnbw8EI87iuTWcAAoHHc0DXS0CjhHcdCB1aJ8EooC6YnrRzvhdOKtVKRZoIgyYp2OcLKGtLRA:1p59Fc:UVqVTgC2ubtIYoLadya-QDGdveu3nJde5rjiEF8Egt0	2022-12-27 17:39:32.09747+00
xkmjkgnq5y0a4v81oybuau6b3vmaainn	.eJxVjDsOwjAQBe_iGlm2418o6TmDtevdxQGUSPlUiLtDpBTQvpl5L1VgW1vZFp7LQOqsUlKn3xGhPnjcCd1hvE26TuM6D6h3RR900deJ-Hk53L-DBkv71payoMseu9hxCCYaBELsay9dpGAjixfmRE6C-GqDcTGDoAV0yRiv3h8i-TiT:1p5M3Y:6fOEjmXSeG8rL1ysWLopWM1pbP4KH3H7Z4YLIoeBlmI	2022-12-28 07:19:56.86831+00
97uh23xybnaautixwlv7okutdpzs00q8	.eJxVjDsOwjAQBe_iGlm2418o6TmDtevdxQGUSPlUiLtDpBTQvpl5L1VgW1vZFp7LQOqsUlKn3xGhPnjcCd1hvE26TuM6D6h3RR900deJ-Hk53L-DBkv71payoMseu9hxCCYaBELsay9dpGAjixfmRE6C-GqDcTGDoAV0yRiv3h8i-TiT:1p5MCJ:uyk6ntWwhOKJRr4irewrY5KF5Z73GizvcXqT_opWUCg	2022-12-28 07:28:59.114231+00
rcwt8mrqjbu9pv9qn9xbnwyntngt5ags	.eJxVjEEOwiAQRe_C2pBCAUeX7j0DmWEGqRpISrsy3l2bdKHb_977LxVxXUpcu8xxYnVWR1CH35EwPaRuhO9Yb02nVpd5Ir0peqddXxvL87K7fwcFe_nWMAJiFkx8ykzOIoM3iUY0IQ9kETzKmMFJIErOkPV-sF6CCOcg1qj3B0ziOX0:1p5ORJ:nHLmdDNrkK4Oc7GZM_H4s9mdCQyTEf_cHlIwuHzBlrw	2022-12-28 09:52:37.519766+00
synxt8xjnma6nua0rtkqsrg5amx3esq3	.eJxVjDsOwjAQBe_iGlm2418o6TmDtevdxQGUSPlUiLtDpBTQvpl5L1VgW1vZFp7LQOqsUlKn3xGhPnjcCd1hvE26TuM6D6h3RR900deJ-Hk53L-DBkv71payoMseu9hxCCYaBELsay9dpGAjixfmRE6C-GqDcTGDoAV0yRiv3h8i-TiT:1p5OWn:bDw3kayS2JRdc5QIhU9v1UyrSc9_Sw3tM0iYMr2Cbp8	2022-12-28 09:58:17.167865+00
qgdjc56ktu24chkt1q88fic2c5iljmbl	.eJxVjEEOgjAQRe_SNSFQGFtZuvcMZGbakSq2CVA3xrsLhpiwfe_9_1bInHJc-pefggTvev_EMKou5nEs_jbPflKd0kYVqse8DD_SB7dCcz5CQn74uBl3x3hLJae4TIHKLSl3O5fX5Px42dvDwYDzsK4ZRFrNDuHEQCTCXgSpEtaaGkum5rbWNRgQNgDWSoMOqNEVNVCJVZ8vMMlK7A:1p5Ppi:IySWeHUUrukiXdp51a9QIxTZ83ksFSLME0VnI-r53IE	2022-12-28 11:21:54.362556+00
4zbpaqf4vczzroubls5hqtfpobnysoee	.eJxVjEEOgjAQAP_SMyGFQls9evcNzXZ3kWptE6BejH9XCDHhOjOZtwDEXNLiXjyFITA5fkKI4pxKjNXflpkncRatFZVwUJZxIy7QD1p5hB7wwWk1dId0yzXmtEzB12tS73aur5k4Xvb2MBhhHrevAm7gpPXA6JVkrTsNRpOShGwROmyMIas0WZa-M1IjNr007cDKYy8-X_NFSiw:1p5RlC:iuQLoFq_h8zXADL6NGWWl3bXbaovCSesmZJHtHYK5cQ	2022-12-28 13:25:22.771277+00
3ebsxssq2mbbkpzsr3sc976vi347eb5h	.eJxVjTsOgzAQRO_iGiHMx9iU6XMGa727Dk6ILQFOE-XugQhFopnivdHMWwBiynG1L56DD0yWnxAmMcQ8TcXf5oVnMYjaiEJYyOv4IzbQBrU8Qwf44LgbukO8pRJTXOfgyr1SHnYpr4l4uhzd08AIy7ifOdVVDaLSNToClM5rAJamB0VbkNLeGwO-NqA7QibZN6pte9ZG-UqJzxcR90qx:1p5S08:s7J5aeUh5ePNHgwFZmZdM71tem7rmWd6TTEJjUGbFA8	2022-12-28 13:40:48.110098+00
npno1n0gq0fkgtebc8gv1dxxcutrpv6g	.eJxVjEEOgyAUBe_C2hAQEHDZfc9APh-otBYTlW6a3r3amCZuZ-a9NwHEqZbVveKcU47BxSfkkfSljmPzt3WJM-lJC6QhDuo6_IjLYYOmPUMP-IhlN-EO5TZRnMo6Z0_3hB52odcpxPFytKeDAZZhW0MXBPedtEHqpJiRgiMLKiXTCrTGesHBtiCltzF4BagTKM40sk4hs5p8vvtHSc4:1p5SPg:R5GjSiZGKVlrVkJDN6n2v1Dn1x21u7rK0klUGV2AMgY	2022-12-28 14:07:12.618787+00
l4gpfm8w9jfv488nz6rwyx06l2q5z54v	.eJxVjDsOwjAQBe_iGln-fyjpOYO13rVxADlSnFSIu0OkFNC-mXkvlmBbW9pGWdJE7MyCYqffMQM-St8J3aHfZo5zX5cp813hBx38OlN5Xg7376DBaN8aHGmZnYlkfLUiGC1RkK01KI0xxKwlRAXG5FgoW0BfwUrhUTiLInr2_gACkzfc:1p5SfH:4UN1AvbZBdLUklt6IldMyAObl3e4Xzq-VidMzrThzW8	2022-12-28 14:23:19.471508+00
x1oz1urytlm3hppgbftyuy8pzuq72kys	.eJxVjDsOwjAQBe_iGln-fyjpOYO13rVxADlSnFSIu0OkFNC-mXkvlmBbW9pGWdJE7MyCYqffMQM-St8J3aHfZo5zX5cp813hBx38OlN5Xg7376DBaN8aHGmZnYlkfLUiGC1RkK01KI0xxKwlRAXG5FgoW0BfwUrhUTiLInr2_gACkzfc:1p5SnI:FOlxe-K-fHoPNFC78gUhIaFpLq4wvqZXhrtN-xiGoJA	2022-12-28 14:31:36.570582+00
gky1jkmc91tkj97jr5oc11ctspk3adxc	.eJxVjEEOwiAQRe_C2pBCAUeX7j0DmWEGqRpISrsy3l2bdKHb_977LxVxXUpcu8xxYnVWR1CH35EwPaRuhO9Yb02nVpd5Ir0peqddXxvL87K7fwcFe_nWMAJiFkx8ykzOIoM3iUY0IQ9kETzKmMFJIErOkPV-sF6CCOcg1qj3B0ziOX0:1p5StN:VmCjN6MoxcVYkowS5x3rFSWZFoVq5QgbFHzu4smpMy4	2022-12-28 14:37:53.623836+00
m326u8smogtnmt8iswo0y23cf4olfygf	.eJxVjDsOwjAQBe_iGlm2418o6TmDtevdxQGUSPlUiLtDpBTQvpl5L1VgW1vZFp7LQOqsUlKn3xGhPnjcCd1hvE26TuM6D6h3RR900deJ-Hk53L-DBkv71payoMseu9hxCCYaBELsay9dpGAjixfmRE6C-GqDcTGDoAV0yRiv3h8i-TiT:1p5T1M:jXhqxVIxLaMpQ-6lWZjmddqf5ZrW0hU43GTX5sGSHnk	2022-12-28 14:46:08.573722+00
d4wca9yoraq6g0wwsiczsa4auvvta3as	.eJxVjDsOwyAQBe9CHSHM8nPK9D4DWlgITiKQjF1FuXtsyUXSvpl5b-ZxW4vfelr8TOzKYGCX3zFgfKZ6EHpgvTceW12XOfBD4SftfGqUXrfT_Tso2MteGytQ2UFbkJGSMiDHkA0qpxUEAJFjspHAmQxOGxVGHeVOhQBNUgZiny_lCzdD:1p5TRx:jMz8OWyxWoBuAJagZ3352T7k6uJS1elEzAlXrVmrQxw	2022-12-28 15:13:37.771218+00
5ni9eo4e8cmavqyfr918o8yn77znw9wj	.eJxVjMsOgyAQRf-FtSEIKuCy-36DmYGh0lJIfHTT9N-rjWni9pxz75uBc2XNy_CiKYZIfqAnxMT6vKZU_e0608R6JpFVbIB1GX9kiH6DRp0hgntQ3o2_Q74V7kpepoh8T_hhZ34tntLlaE8HI8zjtgbbYbBd49oGNUoQQnkKxmvbBEF1a5VDBAqu03VnVaOFA2WVtsZKY6Rnny8UTUnr:1p5TY7:CJJJ0iSGD7JvR7QJPO65XU8_u0EaMiWF9YGAlGVOl64	2022-12-28 15:19:59.582752+00
jdv6sfi6ly3bdcksmuoi0gc846q1dyz3	.eJxVjcsOgjAUBf-la9KkILawdO83NLf3IdVaEqBujP-uEGLCdmZyzlsB4ljy4l88RYlMnp8Qk-pzSan62zLzpHrVNKpSHsoybMRH-kFjzJEGwAfnVdEd8m3UOOZlikGvid7trK8jcbrs7WFggHnY3qhzbB04NM5aMRRaEDrVQmA7AGtaF1DIBucM1icjgh3XwFZI5Nyozxc3AEtp:1pEm0h:urXGONahtkLPjY6jAAWxuL-h4qq7xKQkxThDqliWcTc	2023-01-23 06:51:55.823276+00
t8o2foap2058g1bt8an0izg02olaf45j	.eJxVjEEOwiAUBe_CuiFAoUCX7j0DgQ9YFCFpixvj3W1NY9LtzLz3RhagtrKaV5hTTMGb8LQpo7G0nLu_bUuY0YgYoA4Z29bpR0zyG1T8DJ2FRyi78XdbbhVDLeucHN4TfNgFX6sP-XK0p4PJLtO21tFpz2QfY--k0GA5DYwOhAvhpNKgoxCEUOoBmBiEUwRIiNY5GBhXVKLPFwGFSdE:1p5TYQ:R82jwewtFaOtPb561Bbf3iU5kcchYVq3uJS3xqT4OJg	2022-12-28 15:20:18.947961+00
curzwaq7nznsl0obc35a9wis7k4gxtgm	.eJxVjMsOgjAQRf-la9LQB1BYuvcbmnZmKlVsE6BujP8uGGLC9pxz75s5gFzSal80xxAJLT1dnNiQyjRVf1sWmtnAJLKKWVfW8UdsxA2a5gy9gwel3eDdpVvmkNM6R8_3hB924deMNF2O9nQwumXc1qRFh7J3BrCWaJySou6Ulg1oJaRQoW91C40Ho0EKaoL2WHe-9oFML0LPPl_q9kmY:1p5Tiy:vObFtAC_Oy6oQNI57s4MPP_ljkLCJflJrB33S_tXiu4	2022-12-28 15:31:12.16293+00
vzurablxvfkamuc5tjzwfp8jpuw0gzqc	.eJxVjMsOwiAQRf-FtSGUocC4dO83kBkeUjU0Ke3K-O_apAvd3nPOfYlA21rD1vMSpiTOwoM4_Y5M8ZHbTtKd2m2WcW7rMrHcFXnQLq9zys_L4f4dVOr1WxNaLmhNHA071qQUpFx8cmiKysOIEJkpl2jdYBGMU5EAwaFH7b1O4v0BGtw3-A:1p5TmV:oGbX6AqjChOqA65mIcl_x1saZSwP1Ug8zqbso_cLkWM	2022-12-28 15:34:51.799164+00
buoc4243zm19jxi0enhbdu937zl25p8a	.eJxVjMsOwiAQRf-FtSGUocC4dO83kBkeUjU0Ke3K-O_apAvd3nPOfYlA21rD1vMSpiTOwoM4_Y5M8ZHbTtKd2m2WcW7rMrHcFXnQLq9zys_L4f4dVOr1WxNaLmhNHA071qQUpFx8cmiKysOIEJkpl2jdYBGMU5EAwaFH7b1O4v0BGtw3-A:1p5TsV:2HyaZb6CO_atQMN7AWc8oI1p9MzJhnkM6Qk5300Vxns	2022-12-28 15:41:03.629124+00
tk2gw27lqs25npbbutnrx08nmg59ci8v	.eJxVjDsOwyAQBe9CHSHM8nPK9D4DWlgITiKQjF1FuXtsyUXSvpl5b-ZxW4vfelr8TOzKYGCX3zFgfKZ6EHpgvTceW12XOfBD4SftfGqUXrfT_Tso2MteGytQ2UFbkJGSMiDHkA0qpxUEAJFjspHAmQxOGxVGHeVOhQBNUgZiny_lCzdD:1pBWQB:_eZsWt90r_huJJtEAkEDOAREQx4vogJi51X9MsVlPks	2023-01-14 07:36:47.234052+00
a7k3t714zvix6fysb1cjqhzrto9besu1	.eJxVjMEOgyAQBf-FszEKCq7H3vsNZIGl0lJIVHpp-u_VxjTxOjPvvRlam0ta9Yvm4AM5TU8MkY2pxFj9bVloZiPjnlVMY1mnH9HBbXBQZ2jQPijtxt0x3XJtc1rnYOo9qQ-71NfsKF6O9nQw4TJta9sDmVZyQNeBstJ4kK4BoRRIY1sPjep6i04ISYL7diAJyL0TShroOLHPFwnpSfs:1pCg5t:_5MDO3va985rLhIjCuMkDUW1OVN7zgdVTOPDZv5huPU	2023-01-17 12:08:37.970871+00
7icaevntiwoemfsqjhy1ciuwp3aqx2vh	.eJxVjMsOgyAUBf-FtTHyFLrsvt9ALnBVWgqJSjdN_73amCZuZ-acNwHvS82rfeEch4jB4hNiIpdcU2r-ti44kwthI2mIhbpOP2Jj2KDWZ-jAPzDvJtwhj6X1Ja9zdO2etIdd2lsJmK5HezqYYJm2tXMSkAUmuGImGBGYDFwMQg3IBVKqOzVsSUfBd1z5XgKV2qieS4O8N458vgY7SXw:1pChIY:HIYvqqC0XBE2C1j2pzW051hU290jbiiAmJwT3sD8hU4	2023-01-17 13:25:46.190924+00
mq1p2yungyacvttv23qopzvz1p8tzq22	.eJxVjDkOwjAQRe_iGlneF0r6nCEae8Y4gGwpS4W4O4mUAtr_3vtvNsK21nFbaB4nZFcWArv8jgnyk9pB8AHt3nnubZ2nxA-Fn3ThQ0d63U7376DCUvc6JQukUBntVMRoUFnUphhXSBuSMghXdkVIyEK77C1IG6Lz2kbSPib2-QIJZDeE:1pChdD:kHGTRvjQ4rkD3JWOs9Sov4A5JOeHLMzq3TmtfT4mF1k	2023-01-17 13:47:07.207371+00
3loc3ksykirxcqwjgk7vslw71gjarbkn	.eJxVjDsOwjAQBe_iGlmOfzGU9JzB2vWucQDZUpxUiLuTSCmgfTPz3iLCupS4dp7jROIighen3xEhPbnuhB5Q702mVpd5Qrkr8qBd3hrx63q4fwcFetlqBu9tAGVIK1ZOjRZYjYkzgWYEQ6zRBmZFmAef0-DOm-FMdklbdFl8vi6jOUU:1pChv4:H0hsFimgyZt2OxpaoyCL2XcHYsyhqc7xda1jAqlGYw0	2023-01-17 14:05:34.124809+00
8vtjatvs4s0w5gqbf0dfz1s5zkptzcmx	.eJxVjMsOgyAUBf-FtTEK8tBl9_0GAtxLoaWQqHTT9N-rjWnidmbOeRPjXKl51S-co48IGp8mJjLlmlLzt3XBmUyEBtIQbeoafkRH2KAaz9Aa98C8G7ibfCutK3mdo233pD3s0l4LYLoc7ekgmCVsayN4z7hERhVYL3rDFFqwjoKknPZSWe6t6CTjrGMeBskpIKVcccHGbhzI5wv_aEkd:1pCisk:N5dMK9Nu6QHkHvsWI7iPRrSuijbyauwCOAYy0V2M04w	2023-01-17 15:07:14.62361+00
7w6sy5phv1qjou5dtmao8dm6w44lhszu	.eJxVjMsOgjAQRf-la9L0QS24dO83kOl0KtXaJkDdGP9dMMSE7Tnn3jcDxFLzMrxoiiGSH-gJMbFzrik1f1tnmtiZqcgaNkBdxh8Zol9hL47QAT4ob8bfId8Kx5KXKTq-JXy3M78WT-myt4eDEeZxXQNqCApcR0EgGtLGtB0oFYLX1vYSvZdIVrZCkyAbKEhrnGmxQ3dqHbHPFztLS0w:1pCjQB:MS-w2Jgj6qK884cgObQVyTeezIcFf0epvA6idthKEyk	2023-01-17 15:41:47.512324+00
vevipkwpbf3n3qpki8erai8899falfdr	.eJxVjUEOgyAUBe_C2hA_iILL7nsGAnyoWAqJSjdN797amCZuZybvvYhxrtS86adfYogetX-YmMiYa0rN39bVL2QkbCYN0aZu04_oiF-o4AytcXefd4OzybdCXcnbEi3dE3rYlV4L-nQ52tPAZNZpPwuoLPYcZO8ApMGOC9uyfhCOgx8sQAAhlQqsdbwbQDF0wL2VjFlEocj7A_OPSXA:1pClUE:bbBNi54JnJLyDCJk9c8RNYtjC29UzwxgyxjkTXSPB-0	2023-01-17 17:54:06.040664+00
b5m19j3tmg94ey82jm323bgl0koe79jz	.eJxVjMEOwiAQBf-Fc0NqWUR69O43kAUWi0VI2uLF-O-2pjHpdebNezN0rtS8mBdNMUTyhp4YE-tzTan52zrTxHrWjaxhBusy_IiJfoW6O0KLbqS8Gf_AfC_clbxM0fJtwnc781vxlK779nAw4DystYOWPMkAQUtyQbWCLtpJQVYrqQA8CRC6A4sK9En5s9qKIEGh1UDEPl8djUpd:1pCmoZ:GrbWKwi7oFM3mb_z7qpijSqnCYF-3PcINfIUcYea4O8	2023-01-17 19:19:11.062065+00
r5aq0sencv57tna5qgzzz689g2mojm3b	.eJxVjMEOgyAQBf-FszEKiOKx934DWZal0lJIVHpp-u_VxjTxOjPvvRkg5pJW86I5-EDO0BNCZGMqMVZ_Wxaa2ch4ZBUzUNbpR0xwG9TiDC3gg9Ju3B3SLdeY0zoHW-9JfdilvmZH8XK0p4MJlmlbW-1dJ0l6DcLS4HmvVEdgG684Ct1bDardhGyQgwbyNLStUlJzgejlwD5fLvVKsA:1pCn1P:18ECweLPHi_H3izB23fZoSV3YFVNQwaENuI682oL2nE	2023-01-17 19:32:27.178217+00
gsxolbo1252dbnuvaorfz9b5d72ts1ng	.eJxVjDsOwjAQBe_iGlnxJ46Xkj5nsNb2Lg4gR4qTCnF3EikFtG9m3lsE3NYStkZLmLK4CjDi8jtGTE-qB8kPrPdZprmuyxTlociTNjnOmV630_07KNjKXkfg3FuyDGgiedaDcz1h7NjpZGCIgE7twHZJIyAxeaWcs6BNSmy9-HwBLrg4sw:1pCrQy:UFMHny0SdrKOWeltcIFOfavtP2jP3FttA7OUV8bvfZU	2023-01-18 00:15:08.576744+00
gtj2o4ic3avrem88c5biig384l4a3zac	.eJxVjMEOgyAQBf-FsyELRRGPvfcbyAJrpVVIVHpp-u_VxjTxOjPvvRl6n0ta7Yvm2EcKliaMI-tSGcfqb8tCM-uYnFjFLJZ1-BEbwwaNOkOH_klpN-GB6Z65z2mdo-N7wg-78FsONF6P9nQw4DJs60aoGnsyvVdGe9LiIoREBGwlNIYAA25JqEUAcIo0-lZJCOBakhqaC_t8AQnRSbk:1pCrpr:xzPEJdxIA-c530poCr2HtKahh4m2SRnwEwu74Wspg8U	2023-01-18 00:40:51.408015+00
fzh83js8hv3owtgqop5cyr17q7l6jjbg	.eJxVjcsOwiAUBf_lrhsCBVpw6d5vIJeXRRGStrgx_rvWNCbdzkzOeQE6V1tZzTPMKabgTXhgynAqLefub9sSZjhBX6ADg22dfsQk_4VaHqFFdw9lM_6G5VqJq2WdkyVbQna7kEv1IZ_39jAw4TJtZ8w6xqOwgo1-7IVwgknN9Mh9xIgKFUepgrZs0FwzSunAVR8lckVljAO8P_I0SR4:1pCvvS:HgB0g3EXn1uQSLYP6ccloTOg_VHWOsWVuEMqp8XcUdw	2023-01-18 05:02:54.089492+00
hpsy6oa9jbpaw9aul8xv61pein2cr1de	.eJxVjMEOwiAQBf-Fc0OEbov06N1vIMAuFkVI2uLF-O-2pjHpdWbeezPrfal5MS-aYoiEhp42JjbkmlLzt3WmiQ1MFtYwY-sy_oiJuELdH6Gz_kF5M3i3-Va4L3mZouNbwnc782tBSpe9PRyMdh7XtWjBOSelRAzi5KVUQiEAiLNGSxhUB6TB9h1AT16gUz6Ad1rLVbfUss8XETVKlw:1pCwFQ:wbE0Qez6injvyNkxwWJQxdSP8y1TKxbpKa96GuyGCbI	2023-01-18 05:23:32.173677+00
8nv03e9esvunm8lesm27bz6q4lyojaut	.eJxVjEEOgjAQRe_SNWlaHApl6d4zkGlnkGotBqgb490FQ0zYvvf-fwv0fsxp6V48hT4wdfzAEEWbcozF3-aZJ9GK8ikK0WFehh_pAq3Q1kfo0N85bYZumK6j9GNapuDklsjdzvIyEsfz3h4OBpyHdQ1QK4QGVN14U2kmZAsnZywwaQKryTZO8ak0pHRfgQftanRoyCH1RovPF_wHSjk:1pDIqx:8gQ0MkJ3uExTu4mbB1wbNy8MUQhF6THlp9ytRSywN0U	2023-01-19 05:31:47.690453+00
idjgrupwiinjsk4hhqa2k7ytxnc5bycm	.eJxVjM0OwiAQBt-Fc9NQfkrx6N1nIAtsLYoQ2-LF-O5S05j0soeZ-fZNwLlc0mpeOIcxoDf4gBDJKZUYm78tC87kRNiTNMRAWacfMcFXqIcjtODumDbjb5CuuXU5rXOw7Za0u13aS_YYz3t7eDDBMtW1dQo5CKVZxyRQ8MKOzmnhlEUrpbCaU4ROWU81F2yQPddDTeqRoGlPPl8mlEpG:1pDWlj:qB0N-NThUHOsBugRfh4FjYQDiL_eojZjv3nQr93yx9k	2023-01-19 20:23:19.740271+00
40mjvu64h24bmu2x9bgvmekz3bcf4wac	.eJxVjEEOwiAUBe_CuiEUpIBL956BAP_XoggJLW6Md7c1jUm3M_Pem7gQSsuLfWGNY0Sw-HQxkXNuKXV_22as5Ex4JR2xri3Tj9gIKzTmCL0LD8ybgbvLt0JDyUuNnm4J3e1MrwUwXfb2cDC5eVrXUhoRjBLMSc-kYgMMoUdz0sjMwIVhHnvotfFMcMn5KEErEGvlNFMBFPl8AeG7SQI:1pDhIq:8iUquGGDbzW8Bne0zuLKXVGM-XPBKJuBJlG-4NZZWnk	2023-01-20 07:38:12.679583+00
m1m7gljxnng9izufbucjmxbemuxrnaqz	.eJxVjMsOgyAQRf-FtTEgPtBl9_0GMgxDpaWQiHTT9N-rjWni9pxz75sBYipx1S9avPNkNT3BBzbFEkL1tyXTwibWZFYxDWWdf0R7u0HB-ZkawAfFXdk7xFuqMcV18abek_qwub4mS-FytKeDGfK8rZGEaBsJDo2UbSd70yFJq4wbhxEJOxh2NQiUvSUnyXKjQBmhuBm3jH2-ZPlLgw:1pDhtG:H8HE5PmMbBpIOKfMZTPMGq0v8dtYf1DNAbVtliu1EI0	2023-01-20 08:15:50.177642+00
9hz4pndku8pmm0tirupqu5ugh0cl7swc	.eJxVjMEOgyAQBf-FszGCouCx934DWZal0lpIFHpp-u_VxjTxOjPvvRkgphKzedESfCBn6AlhZmMs81z9bVlpYSMTmVXMQMnTj5jgNsgbfqYW8EFxV-4O8ZZqTDEvwdZ7Uh92ra_J0Xw52tPBBOu0rTsSSFwo7RTSMCBvQaJtNFkFimvRt9J2nhOS6KBB3frOgRPce-gl15J9vlTISsY:1pDih4:GgUupWynDP8fDBW4z2zxZ8GFDfW3HLGGblWiiyyszZ4	2023-01-20 09:07:18.680912+00
e0kidp9wq70dudtlk6rhtbwfk0xboe3s	.eJxVjcsOwiAQRf-FddPwKIgu3fsNZBgGiyIkbXFj_HetaUy6Pefk3hcDxNrK4p40pZgoOHpAyuxUWs7d37aZJnZisrGOOWjL-CMuhS8UXO6pB7xTWVW4QbnWHmtZpuT7Nek3O_eXGiift3Y3MMI8rm8iGu6DDzDYA0ajFQa0_mgimWCEVsKiUOC15KgUBzJSWq6N4lHgIIi9P1MoSh8:1pDikn:YMAX7G7MhzALO0hJkTURSbV73qfm6idxKhjwaFidwVI	2023-01-20 09:11:09.006936+00
c6fl26md40mtvwljmb8wr0zezy80vj11	.eJxVjEEOgyAUBe_C2hABFXDZfc9APvCptBQSlW6a3r3amCZuZ-a9NwHnSs2reeEcQ0Rv8AkxkTHXlJq_rQvOZCSiIw0xUNfpR0z0G2SMn6kF98C8K3-HfCvUlbzO0dI9oYdd6LV4TJejPR1MsEzbGnToesmEDq3WHddKtcClQjcIq7kdQpBMepSMW-mFRVDotcSecdFi6JF8vgDtSe4:1pEqnD:bp2x989zPGSztWhOIvd0ljhLLR8HCFrfZNxtqjEE6ic	2023-01-23 11:58:19.399636+00
cnw75ly7a1djykfmvqo38d0poegcnxgg	.eJxVjMsOwiAURP-FdUOgINAu3fsN5JZ7a1GEpK-N8d9tTWPS1STnzMybQQhlybNfaYx9JPT0gphYm5eUqr9dJhpZy-qVVczDMg8_4iNuUAp1ph2EJ-Vd4QPyvfBQ8jzGju8VftiJ3wpSuh7d08EA07Ctne7AoHHBNHBBRGXkFqI3SFZb0I1z1knjAJQgSyQ0opUWOqtrULphny9Qw0pT:1pDkfG:gwBXry5Srt5E5BMGL72GoEaepzSUWScR5ffED40nMWc	2023-01-20 11:13:34.909241+00
7y061c0mf05j6j4b09vz9o6s9fmf4bwj	.eJxVjMEOgyAQBf-FszHAooDH3vsNZF2g0lpMVHpp-u_VxjTxOjPvvRkSTSWv7hXmFFPwLjwxjazLZRyrvy1LmFnHoGEVc1jW4Udc8hsUAs60R3qEvCt_x3ybapryOqe-3pP6sEt9nXwYL0d7OhhwGbY1cdkaGQVYUBoiWB4bhRANGN5bo5VUUTdIMlpJvlUoWhnQUBtAAzfEPl_qZ0kb:1pErOW:Z5pGuz-LCZ1FlMQ2KLCFmlXCYgueIpkaRH0J24pGqtg	2023-01-23 12:36:52.577868+00
5xrw92n2rzpcjcidrvrayq4i1x5axydf	.eJxVjEkOwjAQBP_icxSNlyzOkTtvsOyZgRiMI2WBA-LvJChCyrWqut_CIw5Lnt2Tx3iJTI4fPibR5SWl4m-XiUfRCfUShXB-mfsfcZFWKMEcafB457wpuvl8HUoc8jzGUG5JudupPA_E6bS3h4PeT_26RlthW0NAbmsC66GuCIxRZLWVrKHVhDUQQ6WoMYZQgbVaaZBSN0Gj-HwBMB1JPg:1pDnZL:mzYYGbXyclAhW627UqjCvZC9dvVCHew2g6rmQ_dw9bE	2023-01-20 14:19:39.541812+00
h0jiify5x33wwkzk74y40yz4pfw9zq63	.eJxVjMEOgjAQRP-lZ0KAskU4evcbmm13V6rYJkC9GP9dMMaE2-S9mXkp9D7luNonz0ECk-UHhkkNMU9T8bd54VkNShtVKIt5Hb_EBtpgXbdH6tDfOe6KbhivqfQprnNw5V4pf3YpL4l4Ov-6h4MRl3FbIwMbU0nVADBTA9p3DKI1GnAIUgl0hk5Nv2V2QkCkW3aub6VnEVDvDzeqS2U:1pEwpH:MqmMDJFf3ElyHPSIxyXLWHEG1eDtUOaj7zME3431V1s	2023-01-23 18:24:51.317254+00
5u5eiu40p15yhlncpg5y9imptbyloxqs	.eJxVjMsOwiAUBf-FdUN4tYBL934D4XGxKELSFmNi_Hdb05h0OzPnvJH1vraymCdMKSYIBh42ZXQqLefub9sMEzoh9kIdMrYt44-YFFZISX-kzvo7lE2Fmy3Xin0ty5Qc3hK82xlfaoB83tvDwWjncV0rypiQTAQuJUjNetBOOiJZ5AO12nMNUUTKhfBOEsIZSB5VVHQAzbwS6PMFFohJOA:1pDp0C:-v7WoMlOeN7nWV30jf_gk_bMqqBrmv6HGaXm0tlW1_Q	2023-01-20 15:51:28.999738+00
ckwmwhjjqw2whxm8n1acm63sj656smx1	.eJxVjMEOwiAQRP-FsyEUWGo9evcbyNLdlaqBpLQn47_bJj3obTLvzbxVxHXJcW08x4nURXWdV6ffNuH45LIjemC5Vz3WssxT0ruiD9r0rRK_rof7d5Cx5W2NDByCEWMBmMmCG3sGcQ4DJAQxAn2gsx22zEkIiJznlAYvA4uA-nwBSao5nQ:1pEwwz:Bl2qLvW8IOSKGtiCcDTA635fxKpHsOYCWBjmVgehCug	2023-01-23 18:32:49.089589+00
3lhh0sewpg4n0th1znudf0qzy4n8d62f	.eJxVjMsOwiAURP-FdUOwpTy6dO83kAtcLIqQtMXEGP_d1jQm3U3OmZk3AedKzYt54hRDRG_wATGRIdeUmr-tM05kIO2LNMRAXcYfMdGv8MTEkVpwd8yb8jfI10JdycsULd0qdLczvRSP6bx3DwcjzOO6DgqdEhw5ON0Gy7hQAUXvttjZwEBKxkLfd05I5RFRaq401wot160H8vkCYotKyQ:1pDqah:fOkvCettq5b01CuV1PwvasX7jBklyCUmiwz9PygjQWY	2023-01-20 17:33:15.26323+00
1t2b0zkepgrig4zmzcte72cetsa9kpws	.eJxVjMsOwiAQRf-FdUOglodduvcbyAwDFkVI-nBj_Hdb05h0e865983A-7qU2b3CmGIK5MITUmZ9WXJu_naZwsh6djKsYQ6WefgRl2iFUqojRfCPUDZFdyi3yn0t85iQbwnf7cSvlUK-7O3hYIBpWNfCUhetEMqg1ooEom81AikNAiF2liwZE-ikO5SoEDujPWA8I8k2ILLPFy4MSz4:1pEx1R:kz0I2sSzLAC2VcoKOJqYt3gCTeT4NzXJVTUYxW9FTqQ	2023-01-23 18:37:25.077601+00
7a0e1ttvva4myvjis037sbwuzdeslou9	.eJxVjMsOwiAUBf-FddPwkBa6dO83kAtcLIqQtMWFxn-3NY1JtzNzzpuAc6XmxTxxiiGiN_iAmMiQa0rN39YZJzIQ_iINMVCX8UdM9CtktD9SC-6OeVP-BvlaWlfyMkXbbkm727m9FI_pvLeHgxHmcV0rECyA8E71mmlBLUXRMykh0JML0mJQinEpWGe1Fyi5c1TxoFUHFhAl-XwBQyZKdA:1pDtj1:RHEXUntkSo5WvWMmw6Y403H9TgZ2AYMphxqiDTBcEjA	2023-01-20 20:54:03.347065+00
rgqnb66n3no14ju68d95w477khs2jf7c	.eJxVjMEOwiAQBf-Fc0OK0C716N1vIAsLFkVI2uLF-O-2pjHpdWbeezN0rtS8mJefYoiejH9iTOyca0rN39bZT-zMpGYNM1iX8UdMpBUK0R-pRffweVN0x3wr3JW8TNHyLeG7nfm1kE-XvT0cjDiP61oNViqt9SCCVNRj6IgUgKLO2Q4BZdsGGcAFBOqFdidUGJSQMIB3AC37fAEaqUoW:1pExUX:8AlAFCpo5LZ6WwVm4NOn1aSIJfUu-IZMgcmqGRZvM4s	2023-01-23 19:07:29.303862+00
6rqls88g8xo2fvmw9do9cw7rhgj6nvvf	.eJxVjMsOgyAUBf-FtTE8BNRl9_0GcoFLpaWQqHTT9N-rjWnidmbOeRNwrtS8mhfOMUT0Bp8QExlzTan527rgTEYiKGmIgbpOP2Ki3yCj_ZlacA_Mu_J3yLfSupLXOdp2T9rDLu21eEyXoz0dTLBM27oXOASwEkAKx1BojranVg2dpRikVp4H7Zl2HQel0UtBNeogGGBQ3AH5fAEwJ0q8:1pDuTN:prPJmSWza7Y52ynKlE9HjGasvVoAAg_n0UWKBUlbOTM	2023-01-20 21:41:57.827662+00
v1riage3jv55nmg9xhngl9o4hym0x2yo	.eJxVjsEOgyAQRP-FszEiiuKx934DWZbdSmshUeml6b9XG9PE63uTmXkLQEw5rvZFc-BA3tITwiSGmKep-Nu80CwGoaQohIW8jj9ig9-grMyZOsAHxV35O8RbKjHFdQ6u3CPlYZfymjxNlyN7KhhhGfc1UN4o6ogVNKi4UdToyjhgxxUaVr1re8VIdc0guZVM2Pbkte486u3r5wtCfUso:1pE9oj:hIRDA6zBO9Fp1VuRVVJpW4YWXVpczv5ZKzqVr1d8A3A	2023-01-21 14:05:01.298796+00
n18wl42e3k9hsghf6kaxx9bhvkcvvb69	.eJxVjMEOwiAQBf-Fc9NQKCAevfsNZFkWi1ZI2uLF-O-2pjHpdWbeezNALDUv7kVTiomCoyekkZ1zHcfmb-tMEzszaVnDHNRl-BGXwgq7zhypB3xQ3lS4Q76VFktepuTbLWl3O7fXEmi87O3hYIB5WNfoYwwo0VuBoCJa3UdNQkqQxnJx6jXXHfYmKOTRgA2Kg0RhoyEFQhL7fAFEp0qW:1pExaK:nLWCwuRQ6D2bKhVsktO05nMfmAlfcgwtHzpHHIbyWbA	2023-01-23 19:13:28.296492+00
f000wwi7feulvh1fs14g2gi4g1jfqlf8	.eJxVjEEOwiAURO_Cumn4IC24dO8ZyAd-LYqQtMWN8e62pjHpapL3ZubN0PtS82JfNMUhUrD0xJjYOdeUmr-tM03szKRgDbNYl_FHbAwrBOBH6tA_KG8q3DHfSutLXqbo2q3S7nZuryVQuuzdw8GI87iuVW_IBMERMYAU4L1C3XFF-uRQ9wpgkFwL3pl-TQMCBuNRSse1MkSBfb78xkky:1pECu7:qcKb0ktlhyN8ZfkoXH8gfG4DAQf6uP4Jj-4zDr9wQ5A	2023-01-21 17:22:47.797235+00
68r69ou3vb6l2ecffdzsfbabvqktahuj	.eJxVjMsOwiAQRf-FtSHA8BCX7vsNZBhAqgaS0q6M_65NutDtPefcFwu4rTVsIy9hTuzCpHTs9LtGpEduO0p3bLfOqbd1mSPfFX7Qwaee8vN6uH8HFUf91hRLSQQUvSI0hbzVxWYFgOC8UGdthZWkXTIkikOfjEAg5YvLBhVk9v4AVJo4yw:1pExiI:hpcmBb8rU1NLseCNAfdL2dt5frGI7Rx8xuQQt8-bwWk	2023-01-23 19:21:42.802749+00
2im68kflydhixpb57q1zncpis13iehg5	.eJxVjEsOAiEQBe_C2hCQhmZcup8zkIYGGTWQzGdlvLtOMgvdvqp6LxFoW2vYljyHicVFaO3E6XeNlB657Yjv1G5dpt7WeYpyV-RBFzl2zs_r4f4dVFrqt4YhGvDeD7oYYEfFMgMisE3REpJRqpiCqRCy0z6dCaiANjhgTohKvD8rSzhM:1pFB2W:9IMSG3un2ISflUU1a0rqQmjgA7sePolFivrdZ6V-WNY	2023-01-24 09:35:28.192844+00
adhbd2epfml74800xx3s8zhvwsc42wjm	.eJxVjEEOgjAQRe_SNSG0QBlYuvcMzUw7lSq2CVA3xrsLhpiwfe_9_xZobcpxNS-egw_sDD8xTGKIeZqKv80Lz2IQNYpCGMzr-CMmuA1KCWdKaB8cd-XuGG-ptCmuc6ByT8rDLuU1OZ4uR3s6GHEZt7UGapzutQSEvtNSea9AdY1uuwqVrywrXVHroeVWEdSVRQ_YA6EmkuzE5wsW30oN:1pFHt8:RFCPdss-0RK2qos_xbEqrLWnK_2C_UgflsEAQX2l1BM	2023-01-24 16:54:14.739826+00
pf0ce5dodbdwj2wm1cudlpsufxlegei3	.eJxVjEsOAiEQBe_C2hCQhmZcup8zkIYGGTWQzGdlvLtOMgvdvqp6LxFoW2vYljyHicVFaO3E6XeNlB657Yjv1G5dpt7WeYpyV-RBFzl2zs_r4f4dVFrqt4YhGvDeD7oYYEfFMgMisE3REpJRqpiCqRCy0z6dCaiANjhgTohKvD8rSzhM:1pFd3M:rmdUu8KGex70VCDODFmpTtPA64xD09dc1bduIevnsV0	2023-01-25 15:30:12.993323+00
sa7vl5v4tcynif3wepc1mv4801c9sp0f	.eJxVjMsOgyAUBf-FtSFeUASX3fcbCI9LpaWQqHTT9N-rjWnidmbOeRPjXKl51S-cY4joNT5NTGTMNaXmb-uCMxkJt6Qh2tR1-hEd_QYB1Jla4x6Yd-XvJt8KdSWvc7R0T-hhF3otHtPlaE8Hk1mmbT0Ey4RkOMgOGFcgQUjlVYC240ZxGRgq3yLwjikHCIqhFS70fTDCMi_J5wsNLkmI:1pFd82:ens50k5zsDrsySagIDyBWXHr1nCNh0YCnaavaB36ArI	2023-01-25 15:35:02.8476+00
bnci4q2l0p1ebbqe3r9zemyx7h2gl0eb	.eJxVjMsOgyAQRf-FtTGADxyX3fcbyMBApaWQqHTT9N-rjWni9pxz75uhtbmkVb_cHHxwpN0TQ2RjKjFWf1sWN7ORNZZVTGNZpx_RgTYoJD9Tg_bh0q7ojumWa5vTOgdT70l92KW-ZnLxcrSngwmXaVvbgSvPBYIhbJzvh5YkIplOQm_JyA65cKr1RhnbtUICggClFAfZAPScfb5QcUn8:1pFdCH:F9nQcltRXfoJQhPzLFiMOZ9jZOKzpdhSPplbytfJPVE	2023-01-25 15:39:25.263605+00
3tg34droyfbihywdh480geadeeak4vat	.eJxVjMsOgyAURP-FtSHyUnDZfb-BXLhYaSkkKt00_fdqY5q4m5wzM28C3peaV_sKcxxjQBueEBMZck2p-du6hJkMRCBpiIW6Tj9iI26QcXamDvwj5F3hHfKtUF_yOkdH9wo97EKvBUO6HN3TwQTLtK1NbwzzCM47Jp3oUBmULUchgtEaNBdK9MK0stWwJVCmY1pI7JgaWcc9-XwBHshI6A:1pGJPd:_LWTiZvmuTwqFi5S9ZuNiUbcZsmpa0r5EYEEF3oc7BI	2023-01-27 12:44:01.946009+00
80p8760ff77632f16d6iwwfqimbedpzc	.eJxdjMsOwiAUBf-FddPwKtAu3fsN5AK3FkVI2uLG-O-2pjHR7cyc8yTgfal5tQ-c4xgxWLxDTGTINaXma-uCMxlIJ0hDLNR1-hAbwwaZ-aMO_A3zrsIV8qW0vuR1jq7dk_awS3suAdPpaH8OJlimbS2kAQdq5AbRaSodNZ3mI5eSc66dUlp5pFIxyQSCMkZy1XvGRc-o64Igrzf9Pkis:1pTd1a:XKK57N_snGsQLrkN7saoVh-laLZUA7ZuF2ULOi1TTH0	2023-03-05 06:18:14.908886+00
ca6g6i8yjtgixkedww8oe8c9zrot8492	.eJxVjMEOgyAQBf-FsyHKCmKPvfcbCCxspaWYqPTQpv9ebUwTrzPz3ptZxLHkxTzDFCkGb8LDxsROuaRU_W2Zw8ROTL5YxYwty_AjJvoVikYeqbN4D3lT_mbzdeQ45mWKjm8J3-3ML6MP6by3h4PBzsO6Bte1dZBADrFtrAQRkGqizjvoda-BhGhAktaq1tQ6ZUFJCRqQ0KuuZZ8vUJtKKA:1pgM49:lZHy4VQxLg3tflx_Q8jxQQEYEtav6hcS6S1brUTzJ1g	2023-04-09 08:49:29.40769+00
oeyx96li5vttff28kxp6p2z5pa9q6swu	.eJxVjEEOgyAQAP_C2RhBoOCx976BLOxaaS0kKk2Tpn-vNqaJ15nJvBmEkEta3JOm2EdCRw-II-tSGcfqb8tME-uYfrGKOSjL8CMu4gqFtEfqIdwpbQpvkK65DjktU_T1ltS7netLRhrPe3sYDDAP29hwaUg2wnrOVd-CMQK14pJOpKUOyMk2LVkvbNtbH9ZGoWpAtQgGjWafLyhlSco:1q01y7:zO3BpGcgTBxloR-2cVPO9tBAClIrBb0kV-I89V4SFn8	2023-06-02 15:24:35.477955+00
41qwhhcyqcm7gfzpm6nv4riae3movk36	.eJxVjDkOwjAURO_iGlm2ifNjSnrOYP0tOIAcKUuFuDuJlALKmfdm3ibjupS8zjrlQczFBOjM6bcl5KfWHckD6320PNZlGsjuij3obG-j6Ot6uH8HBeeyraOKU2m4j85Bo-RRgu_P6kG2nIiFUuuY0PtOgFsCxpBAERqJrGw-X1aiOYE:1qJPS9:b9zXov3k9D3RFaQeGoRJDyl9ut6-A6a6zBbEhuwpCtI	2023-07-26 02:19:41.608193+00
cy3twampt18uzh9a6p73mybvkc1tm1oa	.eJxVjDkOwjAURO_iGlm2ifNjSnrOYP0tOIAcKUuFuDuJlALKmfdm3ibjupS8zjrlQczFBOjM6bcl5KfWHckD6320PNZlGsjuij3obG-j6Ot6uH8HBeeyraOKU2m4j85Bo-RRgu_P6kG2nIiFUuuY0PtOgFsCxpBAERqJrGw-X1aiOYE:1qJxrf:-U-HtoPwlu3VcLjlA-J_t7rnwevWqap18SGn_H7rAo4	2023-07-27 15:04:19.547694+00
yyinq1cnd5zpo28nyicvip4gnlxaw3ys	.eJxVjMsOgjAQRf-la0KmL2hZuvcbyLQdpFpLAtSN8d8FQ0zYnnPufTP0fip57V80xyFS6OmJMbEul5Sqvy0LzaxjZmAV67Gs44_0MWxQgjxTh_5BeVfhjvk21X7K6xxdvSf1YZf6OgVKl6M9HYy4jNvag3Lc67YB6yRYbTwgCUlaNVJxA4BGKiG0G6QNDbYQuDUkrFJcY2g0-3wBDvJI1w:1qQ18B:Iky_TkoSxBXQjDeRfBBYVH0agslIUYEL9TU6SJ_XdMA	2023-08-13 07:46:23.017601+00
6gi9fno9ssz2cliqqctk06t5q5x7216w	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IXA:wsZB3FnGwzSyrB5scZ2bz6s0TtXTY6TikyC_kAmvqL4	2023-12-02 10:26:40.546244+00
jx8tnd6vyy6yvsavqgdju8iejwwpzfwo	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IYO:ikw_s__BXF6l__qh42AccQLV6uAAgbX4DK7XNVphV1k	2023-12-02 10:27:56.513481+00
gk6x3alb2o9e3aik104srars48k3khn8	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IYi:tK5EhwUzF_RjlVIO7ZpoYYR5KeTVGlbW4F_mnBSmCik	2023-12-02 10:28:16.284269+00
bsvizm750kxbvx29hggn89eq0ipbn8j9	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IZh:RWJ0VD1yrsHeVgOcplAHuJp8xaEYhjQHcBi3Js0YFTo	2023-12-02 10:29:17.58868+00
g3b5wko5ddqpfi5tc2w7warl3ydoeef5	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IcV:um2DY5VIahZN7QZ2SiJm0pP9GnoZ9j12Zo6wHpla7fo	2023-12-02 10:32:11.493149+00
45acsh0abtm6vk1gelq78eq60kqlud4c	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5tcz:9V5ghknC54SEX4PdNFG9Tql7iXdPLTKoF-ZUixSia2A	2023-12-06 20:15:17.85661+00
wa08vbxqj8tzms257a2abgkteo7laccv	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5thD:5U55G1Sf4e1CsA-jMliM57UBl86x8icIjilnpooN54I	2023-12-06 20:19:39.314116+00
ewtdwdufdlwygsfgthfkd68lvhqz0w75	.eJxVjDEOwjAMRe-SGUWhVuKEkZ0zRK7tkAJqpaadEHenlTrA-t97_20yrUvNa9M5D2IuBsCZ0-_aEz913JE8aLxPlqdxmYfe7oo9aLO3SfR1Pdy_g0qtbjVBUY_CkIoTFiTqGBz64CAEjBuW0kXG5BQLYtRzihB8USHyMbD5fAFDUTi3:1r6Uti:-kovQZSpLM2M1KX7_qVw7a8mJ4zCGOdsD-H1rNLv5w8	2023-12-08 12:03:02.584543+00
0b7ivin64722oaym43zpirdbh8q3efgr	.eJxVjEsOAiEQBe_C2hAQm49L956BNHQjowaSYWZlvLtOMgvdvqp6LxFxXWpcB89xInEWxmhx-F0T5ge3DdEd263L3NsyT0luitzpkNdO_Lzs7t9BxVG_ddAZSqFwtKVk0j4je6s9WQoqOyKCFAjA8ImVQ9aAnAqxsi4x2OLE-wNjMjnU:1rBU7T:bKzrU7Yc6lyUEmRUpHVbCNn0m3CYFifQI7mnsv-iK4I	2023-12-22 06:13:51.824819+00
t1z8zncb25xxa26pnutiyodhoyx1h6qh	.eJxVjMsOgjAQRf-la9L0CYSle7-BTDtTqdY2AerG-O-CISZszzn3vhl4X2pexxfNMUTCkZ4QExtyTan527rQzAamiTVshLpOPzJG3KBU6kwd-AflXeEd8q1wX_I6R8f3hB924deClC5HezqYYJm2NfheK6dEsKSUQo2mk1YaayiQktq0AbXvXdf2FoJFLT0E0sJ2rhUo0LLPFy-hShg:1pGj0K:46sWFKUaqo1TEvl_GkhYANTpCp7PRg6WYlHEOZlQqcQ	2023-01-28 16:03:36.204021+00
idvjkvxht9vvx3vmh5scad8sh7mmelrw	.eJxdjMsOwiAQRf-FdUOg0FK6dO83kJmBWhQh6cON8d9tTWOi23POvU8GRGXNi3uEKQ4xeBfuEBPr85pS9bXrHCbWs0azijlYl_FDXPQblN0fRaBbyLvyV8iXwqnkZYrI94Qfdubn4kM6He3PwQjzuK216RSiCnVjNYGqDQjb-VrgYJUACsqjAWo7ZXQrZWuxNlJb1RJJSV4ge70BDbhJlg:1pTf7m:VnJ2jmZTSLKDkGV6ygWI9vfptzg6hJHAmusAd-IHnQc	2023-03-05 08:32:46.290587+00
2yhi9frs5x7gk7yuoccxb07n967yk90l	.eJxVjDkOwjAURO_iGlm2ifNjSnrOYP0tOIAcKUuFuDuJlALKmfdm3ibjupS8zjrlQczFBOjM6bcl5KfWHckD6320PNZlGsjuij3obG-j6Ot6uH8HBeeyraOKU2m4j85Bo-RRgu_P6kG2nIiFUuuY0PtOgFsCxpBAERqJrGw-X1aiOYE:1qJxwK:nktfps9RD4-pQsdUExWaOQ3pNxGTdey_w1ASF8Gj7sw	2023-07-27 15:09:08.786209+00
hi2gxuceau194h61marqc95eha8ju81d	.eJxVjMsOgyAUBf-FtTG8BHXZfb-BXOBSaSkkKt00_fdqY5q4nZlz3gScKzWv5oVzDBG9wSfERMZcU2r-ti44k5EoShpioK7Tj5joN8iZOlML7oF5V_4O-VZaV_I6R9vuSXvYpb0Wj-lytKeDCZZpW9MhKIsaFe0kZaIXmnMtPPqeKSZUsNopK3knmcQOgFqvEAYQFLUOyAby-QL6e0mc:1phZUm:rrB-jz0B7KLopgBG2UBmdhYndZs68vkCcRALC5pS0Pc	2023-04-12 17:22:00.740823+00
pih685u90ipirul9on2d8v5r2quvdhm8	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IYi:tK5EhwUzF_RjlVIO7ZpoYYR5KeTVGlbW4F_mnBSmCik	2023-12-02 10:28:16.608455+00
pfj0uyb35a5ud1eswse2zsynr4k7fmbe	.eJxVjMEOgyAQBf-FszEIiuKx934DWdil0lJIVJo0Tf-92pgmvc7Mey8GzuWSVvOgOfhAaOgOIbIxlRirny0LzWxk6skqZqCs05eYgBsUHf-nFtyN0q7wCumSa5fTOgdb70l92KU-Z6R4Otq_gwmWaVtLzUn2nsu2Eb4VwImTR62xcVYTWSlspzgM1AslButJN0oKAc76oQVE9v4AScFKzA:1q1IFj:xODIiHtoI-wE4Pk5vFAJ6CKglalYxdf9RR1uNKQRq5s	2023-06-06 02:59:59.808519+00
h8gojhe8wo30eg0vgiug2hh2p12bryuy	.eJxVjEsKgzAUAO-StYR8RV123zOE95Knpk0TUNNN6d1bixTczgzzYuB9qXlzT1riGCk4ekBMbMg1peZv60oLG1g3sYY5qNv8Iy6GL9TCnCmCv1PeVbhBngr3JW9LRL4n_LArv5ZA6XK0p8EM67yPTS-E1iOhtlJ6LxT0SgkcJapOe2uF6oG0UYYIPdo2IEnbGiO7oAAte38AIz5J2Q:1qQQWF:YGTUK9qi5voZPuqHEzyQ3ISm2HvQodMu_AKEihQ3oMQ	2023-08-14 10:52:55.890187+00
el9vbj0lddrdhbnnb2c8wxlsli60r06r	.eJxVjDkOwjAURO_iGlm2ifNjSnrOYP0tOIAcKUuFuDuJlALKmfdm3ibjupS8zjrlQczFBOjM6bcl5KfWHckD6320PNZlGsjuij3obG-j6Ot6uH8HBeeyraOKU2m4j85Bo-RRgu_P6kG2nIiFUuuY0PtOgFsCxpBAERqJrGw-X1aiOYE:1qJPTh:cI-pvj4ddp4QPnsD4CYHJd9UQXrV9irEADFuo_PNYpg	2023-07-26 02:21:17.195977+00
429n8irnx1rsux78br6zx6bb5c9sc1dj	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5thG:zGY3jG_2P3sHCSA4fucReK-jl7WmcqvRBbTxmLBiSeI	2023-12-06 20:19:42.578237+00
hbx23dphil5hlxzzmrwpksa23dxhbwx1	.eJxVjDsOwjAQBe_iGlnExmuHkp4zRM_eXRxAiZRPhbg7REoB7ZuZ9zId1qV26yxT17M5m0Tm8DtmlIcMG-E7httoyzgsU5_tptidzvY6sjwvu_t3UDHXb61E7BthuEahJQaf1QPqCIkbxy1AR4nOI1GIOLkilINEKV41tN68PzuaOSw:1r2nte:kcj9mj4bb-haj2s_eOftsJKDCiMsDOfXMmblgCLbydM	2023-11-28 07:31:42.64693+00
5m5rxzlup91lrqt65z0jwg3vej9veqw3	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IZi:YLqcRuVyC9fhwtP2DCIgvBQyIFQdv5re68-njSbdc_E	2023-12-02 10:29:18.341543+00
hw9fbkkruqfz72om062t996u4zz1g6fd	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r3YQU:9lTL3nXYkml_DyxBpgDVhgA-6fEsqO8VVLZjN5sQ4lo	2023-11-30 09:12:42.327731+00
rd4wzusrpi756m22pdzfbzmfu3hw96wa	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IcW:x4Oc6GxoncwPX4pBrZNOHTKa_JKmEYLEIcqM4F53pVc	2023-12-02 10:32:12.918718+00
1sxsoaf75j8pgkln4tz1amypp88smsw7	.eJxVjDsOwjAQBe_iGllrr3-hpOcM1nq9JgGUSPlUiLtDpBTQvpl5L5VpW_u8LTLnoaqzQgfq9LsW4oeMO6p3Gm-T5mlc56HoXdEHXfR1qvK8HO7fQU9L_61dZfEdSBNwNXljTQkSsbMUnTepOOBEyAzMAa2BYEpsaBGLR2otqfcHJrs38w:1r6XxN:EpbHReVg1FA89dvEUd08_o5d78DpF21680OLl89UUIo	2023-12-08 15:19:01.158017+00
4k8kkbpxld1gb67b06zpbse2egrwcg1i	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IXD:2DrrL4JjCQYPS9wHyNuuPPppfoqDz3oG0tmaTvvie_Y	2023-12-02 10:26:43.654913+00
apsptdrgk2f4suq8fonkyhd0zmqs0npv	.eJxVjEsOAiEQBe_C2hAQm49L956BNHQjowaSYWZlvLtOMgvdvqp6LxFxXWpcB89xInEWxmhx-F0T5ge3DdEd263L3NsyT0luitzpkNdO_Lzs7t9BxVG_ddAZSqFwtKVk0j4je6s9WQoqOyKCFAjA8ImVQ9aAnAqxsi4x2OLE-wNjMjnU:1rBUZ7:Ud1UEndzskl5uQIjvITiMkXfepP3AtSpsKFAtO4e8ZQ	2023-12-22 06:42:25.608047+00
jxag99ebxqo0xjcwdym6inyiqdx54j8w	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IYR:-lU0x3Wz3eirSx22HYKWBLKn5vvD1iBKV3e0ByTvS7M	2023-12-02 10:27:59.820467+00
8lngp8cuovlrc1as6v3qvsvgarcuddwd	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5td2:yg7FfWhbHYDIbVDJhqbVaAztushAO08M8YmzeeHVkb0	2023-12-06 20:15:20.770328+00
jvvy1tiuozjkjkhu2qe4tl11gs79qh32	.eJxVjEEOgjAQRe_SNSGWtiAs3XuGZqadkWptE6BujHcXDDFh-977_y3AuVzSYl80BQ7kLT0hRDGkEmP1t2WmSQxCsaiEhbKMP2KDX6Fs1JEiuAelTfk7pFuuXU7LFLDeknq3c33NnuJlbw8HI8zjuu5Zd-i0kr00ZwBg07JjRnaEUmvuQZpWIaLrfAckG9No07TcI50IEMTnC2dGS6Y:1pGj1D:-TzkjgbW5m2wLIPvpKQ3-YxqeZC4TZMfdIESfxXB-As	2023-01-28 16:04:31.381408+00
folsn96ndfhomxahuxslnrpkiziildf7	.eJxdjMEOgyAQBf-FsyHAiqLH3vsNBNi10lJMVHpp-u_VxjRprzPz3pO5EKaSV_ugOQ6R0NLdxcT6XFKqvrYsNLOeac0qZl1Zxw-xETcozR_1Ltwo7wqvLl8mHqa8ztHzPeGHXfh5Qkqno_05GN0ybuughg6wBd8IDQJReJJCkx9UK4BQmBqEV4C16JTSNchG1dpoAy5IAu3Z6w0ILkj0:1pTiwH:x_qAQFxEkS7VZAknumRZtuZxC9cvWdWHeptvRHRXANM	2023-03-05 12:37:09.64054+00
ytsz8h4dcna1i6myt4cfi8ez9r0y79p7	.eJxVjDkOwjAURO_iGlm2ifNjSnrOYP0tOIAcKUuFuDuJlALKmfdm3ibjupS8zjrlQczFBOjM6bcl5KfWHckD6320PNZlGsjuij3obG-j6Ot6uH8HBeeyraOKU2m4j85Bo-RRgu_P6kG2nIiFUuuY0PtOgFsCxpBAERqJrGw-X1aiOYE:1qJzGL:2TkvfW6Xsmf1vQGx5LNxRqnLkxFadAdvyRnEqiO8e84	2023-07-27 16:33:53.705692+00
ia5lpyboqiyt73zwudp6p87j2zml9gv3	.eJxVjMsOgyAUBf-FtTFeBAGX3fcbyOVVaSkkKt00_fdqY5q4nZlz3gStLTWv-uXnGKJ32j8xJjLmmlLzt3XxMxnJAKQhGus6_YiOboMUxJkatA-fd-XumG-ltSWvczTtnrSHXdprcT5djvZ0MOEybWvR9RJkbw0CpSBRcSMF5RQHo6SRAbwVgMwFHoykvKOMSatADX2gjHtGPl_330kY:1phphX:s8QIpmSMICYMJJxoNKsl0VdiA2ImkO6352DN9KBJmUk	2023-04-13 10:40:15.256233+00
tvuko0jdm9ax7m3grqcwcc1tf3wu4qu5	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IYi:tK5EhwUzF_RjlVIO7ZpoYYR5KeTVGlbW4F_mnBSmCik	2023-12-02 10:28:16.869064+00
bnxl57f2skl9bmdu77zag34bj3hrimb3	.eJxVjsEOgjAQRP-lZ9IAhRY8evcbmu3uVqrYJkA9aPx3wRATru_NTOYtADHluNgnT8EHJssPCKM4xTyOxd_mmSdxEvolCmEhL8OP2EArrNvqSB3gneOm6AbxmiSmuEzByS0idzvLSyIez3v2MDDAPGzDzkOHTpdsGqWVYcNofGt6UiUT9xXWDqltCDzX1Ju-WxuMpeuUNrC--nwBcihLSg:1q2sUq:h4fmnXg-K0xeuBWbvbGy_03h8zZ6gVcH_IDfgkh6mOw	2023-06-10 11:54:08.349127+00
d8a4813ya5zyz2fvkralg5m6w6a41kok	.eJxVjMsOgjAQRf-la9KUKY_C0r3fQGb6sNXaJkDdGP9dMMSE7Tnn3jdDrXNJ6_Syc3DBmsk-MUQ2phJj9bdlsTMbmfKsYhOW1f_IFMwGpWjPlFA_bNqVuWO6Za5zWudAfE_4YRd-zcbGy9GeDjwuflvrDqBXbe9QDVRrIck1siZH4EBYoxAaQuwlApihRSmgBo1SIQFCR459vkYeSps:1qRe0p:_1Jnitv6h3TIUx6VkIAS-wC_EKzx0b0TrJyI99gOieE	2023-08-17 19:29:31.561803+00
5413pdg5r5ajw7isrn8jl06wvm2x2j9y	.eJxVjEEOgjAURO_StWkotP3FpXvPQOa3H0FNm1BYGe-uJCx0O--9eakB2zoNW5VlmJM6K2MbdfpdGfEheUfpjnwrOpa8LjPrXdEHrfpakjwvh_t3MKFO3zr61reBpbHkBWAr0bm-6QkMI2kk6ryBiEGQ0SJx6Im4g0tdoAhS7w9F-Tku:1qJPUy:JOQqwn-euXft6rAlJXYDNztmNkxc6fO030QRfSTkJRk	2023-07-26 02:22:36.590229+00
vimipwkxb5a54nf9lckb1q6f0iocfryc	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5thl:m8EmFX9_0r_emYVxYsvBxJG3uYsxo11Gh03jkORIV7s	2023-12-06 20:20:13.801983+00
hv444nqu9xzm6oykvkltpy43y4neshin	.eJxVjDsOwjAQBe_iGlnExmuHkp4zRM_eXRxAiZRPhbg7REoB7ZuZ9zId1qV26yxT17M5m0Tm8DtmlIcMG-E7httoyzgsU5_tptidzvY6sjwvu_t3UDHXb61E7BthuEahJQaf1QPqCIkbxy1AR4nOI1GIOLkilINEKV41tN68PzuaOSw:1r2oRe:1ujxrtRF_a3VX7blj5-DR9WcsaeeEvr61xGPGEsfyZE	2023-11-28 08:06:50.865404+00
0wzpjbysbguxqpoy2r08ok0h106o9ecb	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IZm:ECoR4ShFH_ghKePHa4fhSk4DX-azUHt02yag4iLt2hU	2023-12-02 10:29:22.436767+00
8k52vzduj64i247qavdip5ccvzsnx6u6	.eJxVjDsOwjAQBe_iGlnExmuHkp4zRM_eXRxAiZRPhbg7REoB7ZuZ9zId1qV26yxT17M5m0Tm8DtmlIcMG-E7httoyzgsU5_tptidzvY6sjwvu_t3UDHXb61E7BthuEahJQaf1QPqCIkbxy1AR4nOI1GIOLkilINEKV41tN68PzuaOSw:1r3bKE:gyBjWzGWDfi3_HS6Zcylrp_VsNfWxhrVhE6j2p5I_GQ	2023-11-30 12:18:26.416743+00
4qmd6t60hrtpd2vh37zwfpmpn2e58o4q	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IXE:rdPlMBN6qb1kRf4PEb5qEfB3IeakJr_qz5Ejqj3Uc3E	2023-12-02 10:26:44.219727+00
a9h35694hl4lxlkbhjstrtvniq5135mp	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4Icq:Itk-ZdLKMy0AwkI2r9Con2jjFPI_18qTDEEo37p_jrw	2023-12-02 10:32:32.072862+00
zjd3fo8n4q8lgi1gt2uuywubt2uvib0t	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IYS:VL8rT7pogEm-lq8GKUc2JnvTDROePWvO4e5gHxbCq-o	2023-12-02 10:28:00.09449+00
owocacnl9692cd8n8wt8wu6lhn07r1cl	.eJxVjEEOwiAQRe_C2hAGChSX7j0DmYFBqoYmpV0Z765NutDtf-_9l4i4rTVunZc4ZXEWZjDi9LsSpge3HeU7ttss09zWZSK5K_KgXV7nzM_L4f4dVOz1W4NX2ltMGpVRNI4lmVCSQqDsfHHEGAJx0D5YBwUBPALmkmkoxA6seH8ANKk47w:1r6aYp:C5sMkeWgyNxSjf1TZf1pB2Z0PKxbFS-crDsdqBDPwOk	2023-12-08 18:05:51.838716+00
3ir8d9uihd5e7uhfdd0sivk8b3hgw14g	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5td5:0Fy9jEPyYxsJ_0OkrFEBNvBiMCKj04KLzDXKCT6aPuo	2023-12-06 20:15:23.985069+00
szar6wrrllu6efao1vj88ru1zvd8pip1	.eJxVjMsOwiAQRf-FddMM5dHH0r3fQIAZLFohtsWN8d9tTWPi9pxz74tZ73NJq3nSHEMkNHS3cWJDKtNU_WxZaGYD6x-sYsaWdfwSE3GDQsE_ddbfKO0KrzZdcu1zWufo6j2pD7vU54w0nY7272C0y7itAyhLvvcN5yjQSkG8E1J7QOgg6ICuwQAoFedatyAdeYe9EFIJ2QYA9v4AUxxKJA:1rBVK9:JNVRZcd9W8gM5Tj32HuumapWanAZyaR8_4BW_ph8VpQ	2023-12-22 07:31:01.831077+00
vhbtxq5liqkqwwytpygrcev2dnsjmxcb	.eJxVjMsOgyAURP-FtSHyFLvsvt9A4HJVWgqJSjdN_73amCYu55yZeRMHUGpe7QvnOEQMFp8uJnLJNaXmb-uCM7kQMZKGWFfX6UdsDBtkXJ6pd_DAvKtwd3ksFEpe5-jpXqGHXeitBEzXo3s6mNwybevO6BaE1igV570PKCSAlEYExpnplZSqY4Z76Dm0zAvlZNBGC9RObHEgny8KkUkP:1pGjF8:GfI8jFXBCEc0VEPCMgzNuDdrbE7XmbwkG9OUpJDdUCI	2023-01-28 16:18:54.26272+00
7hhffzbjizrdm4jljoizj8i2hcgur69u	.eJxdjMEOwiAQBf-Fc9OwUqD16N1vIMsCFkVI2uLF-O-2pjHR68y892RIVGpezMNPMUTvjL9jTOyYa0rN19bZT-zIpGINM1iX8UNMdCuE_o9apJvPm3JXzJfSUsnLFG27Je1u5_ZcnE-nvf05GHEe17UagMuu73jQDslqkMDBIqBDBSAQhNUolRukJQ1ccJSchoPsSZEXIbDXGwRdSbI:1pTjA9:Hhw5N3JZTPz7NviWH8xU1gcUSs-XzVNQfO_ZL5FsRkQ	2023-03-05 12:51:29.207834+00
96f30dn4avcfkm2pwkzd1iz3pu2rlcat	.eJxVjDkOwjAURO_iGlm2ifNjSnrOYP0tOIAcKUuFuDuJlALKmfdm3ibjupS8zjrlQczFBOjM6bcl5KfWHckD6320PNZlGsjuij3obG-j6Ot6uH8HBeeyraOKU2m4j85Bo-RRgu_P6kG2nIiFUuuY0PtOgFsCxpBAERqJrGw-X1aiOYE:1qJzIJ:WG2PLhOjO0Ctbb7mQdRA5UUN-TGj1s3viv6H-Ps9RXE	2023-07-27 16:35:55.148052+00
l3lstd6j2sng5spsz7ta06tpuzq0ub29	.eJxVjMEOwiAQBf-Fc0PKSil49O43EBa2FkVI2uLF-O-2pjHpdWbeezPnfal5sS-a4hApWHq6mNg515Sav60zTezMFLCGWVeX8UdsDCsEoY8UnX9Q3lS4u3wr3Je8TBH5lvDdzvxaAqXL3h4ORjeP67oXaKQhrdtODgKlQ0nQITiSHqRWvdJAYjAAJyTTgxTKCAWt1wjUYsc-XwAsSRU:1piHg0:KsMvw5fpGiBeFVEUQkJud_xMODOaTjrT-MK8RQNCtWc	2023-04-14 16:32:32.714824+00
s2xvgz0czkedqb4dcl6x16zdrkv0rcog	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IYj:vD-yuutSa9VQFdLJsHYxn3EFqDSKxMrbqpAEpBf5hGg	2023-12-02 10:28:17.131267+00
fha71p957xs53tpj9o4ug48er6cq3im5	.eJxVjMsOgjAUBf-la9O0hfZSl-79BnJfFdRAQmFl_HclYaHbMzPnZXrc1qHfqi79KOZsfAZz-l0J-aHTjuSO0222PE_rMpLdFXvQaq-z6PNyuH8HA9bhWweXPaU2SZHis3dAXrsuIUIDTUEHyBqgoagluszeMYJIiUwtE4Vg3h8zcTju:1q2zLP:B913VTxI0hryaTdrJ4bbKsvFHd6uyUjqeO2YMAdHzfI	2023-06-10 19:12:51.144994+00
1ph7pecfcygu96jllzfsdzgrs3oxe9aj	.eJxVjEEOgyAUBe_C2hgQFHDZfc9APnyotBQSlW6a3r3amCZuZ-a9NwHnSs2refk5hujR-CfERMZcU2r-ti5-JiNRkTTEQF2nHzERN8jpcKYW3MPnXeEd8q20ruR1jrbdk_awS3st6NPlaE8HEyzTtpa290LKjkrKmdIhMOqgs0JYycBx0Mi1dmIIimvsGFOgevSWc7SCgeXk8wUq0UoA:1qSyKW:3o-CIH2vee4DG0ENlyKF043Yb2IW8FastP_pBn204x8	2023-08-21 11:23:20.057916+00
otn0u1gqo7ik9uw53doqhqh0mmi74mmf	.eJxVjEEOgjAURO_StWkotP3FpXvPQOa3H0FNm1BYGe-uJCx0O--9eakB2zoNW5VlmJM6K2MbdfpdGfEheUfpjnwrOpa8LjPrXdEHrfpakjwvh_t3MKFO3zr61reBpbHkBWAr0bm-6QkMI2kk6ryBiEGQ0SJx6Im4g0tdoAhS7w9F-Tku:1qJPY3:giejKwNbVagaZSKt_-E2la8n8xTPT98sKTHkSxud75U	2023-07-26 02:25:47.016781+00
aziyzis9bdwg87e0raqzbpe5xhkeljrt	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5thw:dJHLsTvFaTMnVjA-hN-SoI6ro8Imux0gGCml5A7Gjm8	2023-12-06 20:20:24.940983+00
i9u421upc79fkpfn59kg6r5vaefzg55i	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IZm:ECoR4ShFH_ghKePHa4fhSk4DX-azUHt02yag4iLt2hU	2023-12-02 10:29:22.97478+00
y396t910ib510et9rt33g2i1fgujriwv	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IXE:rdPlMBN6qb1kRf4PEb5qEfB3IeakJr_qz5Ejqj3Uc3E	2023-12-02 10:26:44.478604+00
53qtnx48ozs0hea7ryayx19vzmykd0ux	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IYT:j9KEJl1T5_v-n0tvXqv23qZVt6HMknC9bytsSBWP4mQ	2023-12-02 10:28:01.362936+00
0cdboqfxfzld2qq4n3mf58082gngccxx	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4Icr:16AeAAQDoGI9vYa-sTMLbda4ckd3qzuf0uxKtqXvNGs	2023-12-02 10:32:33.780723+00
w9kq0y8szczagk9i0x2jyzfjw15dkc1x	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5td6:BQa0cXgKx0QPJql5N04l8SdEPd6Zr0AFlJniESM5fxo	2023-12-06 20:15:24.841745+00
oam2fjg7r9p0931feuuz8hj68w9i4qqv	.eJxVjEEOwiAQRe_CuiGthQIu3XsGMgxgUYSEFjfGu0tNY9LFbN57f94EEHNNq365EnxwVrsnhEjOqcbY_W1dXCFnogrpiIa6zj-ig21w5MORGsCHS5uyd0i3TDGntQRDt4TudqHXbF287O3hwQzL3NaIRvXCKuU5cgnG9whSsklMTErsveFC4sQMgBdydFaalhmmBt5uPHHy-QJibUpo:1rBW0r:s6uNieqFiTcF7U_y-dxEoVLdHkT9BdBJz7O6pIUcONk	2023-12-22 08:15:09.043725+00
348yusm0ho83u886cjoab1tp02wps07y	.eJxVjMsOwiAQRf-FddNAn0OX7v0GMsAgKELSFjfGf7c1jUm355x73wyNySWt6kVzcIGsoieGyKZUYqz-tiw0s4m1nlVMYVn9j6hgNyia_kw1mgelXdk7pluuTU7rHHS9J_Vhl_qaLcXL0Z4OPC5-Ww8jiU5CK7mWoKEH05jeCQCSw8ix4c6hcBo5AbfcdIYDwNhpJJAATrLPFygSSfs:1pGjFp:VEm3s6lqDwcAsCoAGupQOmA2ZQu2TEfcAj8GUpN-l3k	2023-01-28 16:19:37.563814+00
6l0avwfy04c6kzpgsnv2q0n9n4nidyqc	.eJxdjMsOwiAQRf-FddNIZTrQpXu_gfAYLIqQtMWN8d9tTWOi23POvU9mnCs1L_pBUwyRvKa7iYkNuabUfG2daWIDA2QN06Yu44fo6FfI5R-1xt0ob8pfTb6U1pW8TNG2W9Ludm7PxVM67e3PwWjmcV2H44ECcBS97JQF4kBKSYHgEMl60flOBbSqdyjk1kgg4k4BQiAIwF5vC81JlA:1pTkzZ:k2ZM6p2oiHuadL33HOvmTb85WYjXgtKGqynU-Hyb8Fo	2023-03-05 14:48:41.660002+00
koszw9vb29chvo7b7txmoz2itsuzc9j1	.eJxVjDkOwjAURO_iGlm2ifNjSnrOYP0tOIAcKUuFuDuJlALKmfdm3ibjupS8zjrlQczFBOjM6bcl5KfWHckD6320PNZlGsjuij3obG-j6Ot6uH8HBeeyraOKU2m4j85Bo-RRgu_P6kG2nIiFUuuY0PtOgFsCxpBAERqJrGw-X1aiOYE:1qJzQZ:FnQesH6-acU1tWSenLGbrZKYuyqL0UiEtnQkXsT_9Vs	2023-07-27 16:44:27.28219+00
h0cl9qqve66913lzqter4k0pp92iyiyz	.eJxVjM0OgyAQhN-FsyGw_qx47L3PQBZYK63FRKWXpu9ebUwTb5Pvm5m3IO-nnFb74jn2kYPlJ8VRdCmPY_G3eeFZdKIpRSEs5XX4ERvDBkGbM3XkH5x2Fe6UbpP0U1rn6ORekYdd5HUKPF6O7ulgoGXY14RGcQWIjQZdMqDWyC0CGlJVr0qnXY0EW3TKANTBh-AMtgaoD8qIzxfwNklA:1piKbg:ThN4ujHgD5ASWdk1VpkuQ0FVRRd6-pnDG9eSiFO66m0	2023-04-14 19:40:16.031669+00
d083jz7w9klwqznk4t4911g7ub8gcgkr	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IYj:vD-yuutSa9VQFdLJsHYxn3EFqDSKxMrbqpAEpBf5hGg	2023-12-02 10:28:17.422691+00
rjx91jq0l51i7kd15cayr3k3jg3d6cza	.eJxVjMsOwiAQAP-Fc9PQpZTi0bvfQBZ2sSjSpA8vxn_Xmsak15nJvASGMK5lcU-eUkxMjh-YsjiVNefqb9eZJ3ESRopKOFyX4Udcoi8EDUfqMdy5bIpuWK5jHcayTMnXW1Lvdq4vI3E-7-1hMOA8bGPQjNgo2wdolWVNEHxkbEBq6mQbelCglYzRKwK04DsyJtpI2hhPQbw_FwZKWA:1q34xE:nscwp_-hstp2PD9cIW6QtOqrxpEUrW7tFBqh8-n3aPw	2023-06-11 01:12:16.681385+00
a7hdi50o3jznm8dks4w85npf7jg04yxw	.eJxVjMsOgyAUBf-FtTF4eYnL7vsNBC5QsRQTlW6a_ntrY5q4nZlzXsQizrVs5hmWFFPwJjxsymQoNefmb-saFjKQfiINMbZu44-Y5L-QUXWmzuI9lF35yZbb3OJctiW5dk_aw67tdfYhX472dDDadfyupe6g40ghOhUREaDnwCB6ToWUUSsltJOoHfjoe65dJymLwDQAZQIFeX8AKYVJUQ:1qULMB:-QbhwwnL0Y6lLDt9W7ZOutcuHUIFw89X9J7460-D_ug	2023-08-25 06:10:43.616974+00
lcpn2nh5kb1qhwc7w58it3nxwd0i0db6	.eJxVjEEOgjAURO_StWkotP3FpXvPQOa3H0FNm1BYGe-uJCx0O--9eakB2zoNW5VlmJM6K2MbdfpdGfEheUfpjnwrOpa8LjPrXdEHrfpakjwvh_t3MKFO3zr61reBpbHkBWAr0bm-6QkMI2kk6ryBiEGQ0SJx6Im4g0tdoAhS7w9F-Tku:1qJPb2:IqerEGHzByTEzv6p_e0rNPOEhgeQuNrc9UvHEaLSHOE	2023-07-26 02:28:52.45113+00
kr4sjiftnj2sguvugffov3b58rvnhqna	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5tiH:4NUBe_Tk2cw1N1uawdkx3qR6m285z6GfPE3nr60nVPg	2023-12-06 20:20:45.969249+00
a64wkbl1ye8oaxvhi4xtut0ahidg5sny	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IZp:ZuYbrvxf9eylqkbdafIc7Sm0PnkxKUxzsHZYVKIq-w4	2023-12-02 10:29:25.682923+00
oopdlmrhtdcpjhlxqwvxnn6h7x80fyhl	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IXH:ty-ON-f6XNrIW6APbUFIt5Kjp-4xFbz_pwX7YCaGIMU	2023-12-02 10:26:47.546202+00
jlyfxwe686jnyn4exk6ob8itukbv4iko	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4Ics:697Gef3xHGX4K3D7LSB3xuEk_DEUpyHl3nLk7zTBIjA	2023-12-02 10:32:34.204188+00
ihe1q2xynid9x98y49yb8j3czifd6edh	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IYX:p3chdhuxeU7eKFBA2BmDfu7ovnIZWLlbUSQU20mtdec	2023-12-02 10:28:05.263504+00
ar45alicc561of55uqhyqhx24dir15l9	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5tdD:jKioCkSDJhlXKo9_IGHFdgY3aPu94TA_6_SBHEjQ3do	2023-12-06 20:15:31.410746+00
0bzyu7i92qz0fgd9qw97txfe0oz0vdz3	.eJxVjMEOgyAQBf-FszGKIOKx934DWdml0lJIRHpp-u_VxjTxOjPvvRlYm0pczYsW7zyhoSf4wMZYQqj-tmRa2Mh0ZhUzUNb5R4zHDXaSn-kE9kFxV3iHeEu1TXFd_FTvSX3YXF8TUrgc7elghjxva8tbJBBKKC65sKAVQtc06AbpGhSdbgcSA6ES0NiunyQHTb0gR6RwImSfL0wZSwk:1rBWFl:j2Kcv6t05PlSBZX8wfzqOXZt2UMUTGXI21NqpA9tXE0	2023-12-22 08:30:33.710841+00
ly1nt2aw3080smpttebuafwq1jqf2x4f	.eJxVjDsOwyAQBe9CHSHM8nPK9D4DWlgITiKQjF1FuXtsyUXSvpl5b-ZxW4vfelr8TOzKYGCX3zFgfKZ6EHpgvTceW12XOfBD4SftfGqUXrfT_Tso2MteGytQ2UFbkJGSMiDHkA0qpxUEAJFjspHAmQxOGxVGHeVOhQBNUgZiny_lCzdD:1pGjLH:H_iFQBMKbbjb5Tqbf2iEfCgcTK8oxxehDRIlrvT9MPU	2023-01-28 16:25:15.812146+00
hjsrlmwe9wegb59wpjbdyrb6ubsvzu7f	.eJxdjMsOwiAUBf-FddOAPAou3fsN5AIXiyIkbXFj_Hdb05jodmbOeRLwvray2AdOKSYMFu-QMjmWlnP3tW3GiRyJ1KQjFtoyfohNYYVM_1EH_oZlU-EK5VJ7X8syJddvSb_buT_XgPm0tz8HI8zjugbmUEnNmHCehcCj5JTSMKioQ5Q-Dh6UMYIr7ow7MCq1AYXKCcO9kCyS1xslhknh:1pTqoW:V9q6JH-CKnXwWHtq_m_zg8O-Odx05zPWwmWQ1TZVmYw	2023-03-05 21:01:40.482677+00
72vtftjknh6rz9027eqym5fcnry2if4d	.eJxVjDkOwjAURO_iGlm2ifNjSnrOYP0tOIAcKUuFuDuJlALKmfdm3ibjupS8zjrlQczFBOjM6bcl5KfWHckD6320PNZlGsjuij3obG-j6Ot6uH8HBeeyraOKU2m4j85Bo-RRgu_P6kG2nIiFUuuY0PtOgFsCxpBAERqJrGw-X1aiOYE:1qJzSw:Cy6NhLUTDkECedjA4FCUrSFERxKekSHpZVv3R_mqzMc	2023-07-27 16:46:54.417883+00
i5s55uxdjeqi752f1kdtluzi22gr5w0e	.eJxVjMEOgyAQBf-FszGggOCx936DWdil0lJMVHpp-u_VxjTxOjPvvRl4P5W8Di-aY4iEAz0hJtbnklL1t2WhmfVMS1axAco6_sgQcYNNw8_UgX9Q3hXeId-m2k95naOr96Q-7FJfJ6R0OdrTwQjLuK1JoeWorRJaUxCmNYHblhuhLJpAMpCATZumUx33MoBxSoIU0iuBqB37fAEGFEm5:1pitBJ:lUyPjWXsCKqP_inKGnAZpZBqSaaQxDs6MC-ZaFOr8Cw	2023-04-16 08:35:21.985717+00
834puctv8f0w10k711d91ag9ngfr5vyx	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IYk:1-IYWz6NsBRctVlXmc1qTFb8BIdAn1Aya76leP1NIUo	2023-12-02 10:28:18.161826+00
ii2pt8hipzrbw3kk5bnkcs4ptyxz848k	.eJxVjMEOwiAQBf-Fc0MQ2wI9evcbyC4sFkVI2uLF-O-2pjHpdWbeezNwrtS82BdNMUTylp4QExtyTan52zrTxAamTqxhFuoy_oiNfoWyOx8pgntQ3pS_Q74V7kpepoh8S_huZ34tntJlbw8HI8zjunbtGY1XKEPQGgX0IoRWCTAglUfotXEdBiTfERpBvULUQQQESUYjCPb5Ak3US7c:1q3khX:71MW0JD-9VmucKXfdy1y6LxbOFjTiV2ZXfQagZUQ07I	2023-06-12 21:46:51.183842+00
cpbz0hb3pzc5nybcczat2903fwg5cqbk	.eJxVjMEOgyAQBf-FsyEoINhj7_0GsrhrpVJIVHpp-u_VxjQx7zYzeW8GfZ9LWt2L5jAEQkdPCJFdUomx-tuy0MwuzE6sYg7KOv6IC7hBKeyZeugnSrvCB6R75n1O6xw83xN-2IXfMlK8Hu3pYIRl3I9t7ZUQXQsG0OCAbae1VbUhb2QjtEbfeBTaq26bVcJQrYQEQtl6UpJ9viafSXo:1qUpyj:5pr0ajAetC6a7TOIpMoPtuHD8DuwIy5tJakh3JitLCg	2023-08-26 14:52:33.316664+00
vabf6olavh8o0835ec3ly4o3eeb7u2zg	.eJxVjDkOwjAURO_iGlm2ifNjSnrOYP0tOIAcKUuFuDuJlALKmfdm3ibjupS8zjrlQczFBOjM6bcl5KfWHckD6320PNZlGsjuij3obG-j6Ot6uH8HBeeyraOKU2m4j85Bo-RRgu_P6kG2nIiFUuuY0PtOgFsCxpBAERqJrGw-X1aiOYE:1qJTuu:boTQW5BVkF_dMDMVx4RuZIjl5DS2h0X7VBy8VavPmks	2023-07-26 07:05:40.781736+00
1xc5zrumn1ao11jzz0205ci415mjcwpc	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5tiJ:Ri9EKGNepoIg1jyBWnh5NpeGwnajwQ4fz7MfOWGiS7A	2023-12-06 20:20:47.414691+00
felc0pigh81qfihaw3wuu23s4txavcq3	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IZu:bTzUzg38jlUJNZHbnknVovap67tRRsLOqWVY7PtxjmE	2023-12-02 10:29:30.265942+00
lvar9s7cpm7i08h3gt9npy4u2at035zo	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IXH:ty-ON-f6XNrIW6APbUFIt5Kjp-4xFbz_pwX7YCaGIMU	2023-12-02 10:26:47.94546+00
onehkqwb968l6jqx3sxg9ugegd1jfjpd	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IdD:_QJiYZQILsXtrxpmUVenWh9Hc4Zaw-x7RV_tAOdKTl0	2023-12-02 10:32:55.271788+00
2o78m5yl04aq1261v03ai5zbanbv67ah	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IYY:7Qm6WBEv80G4VB78Z0zl4740jvFHPfL03gYbBfeECPA	2023-12-02 10:28:06.996039+00
10v2eihyyzc4zx2x3xmq02p1fduq14vi	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5tdP:J57lmczbQeAeIYXCnsPi2_GwsgSNHmJVv0ccuH33eyk	2023-12-06 20:15:43.338855+00
hjfih6zfhvx308sc81yhawp6laq7kfrx	.eJxVjM0OwiAQhN-Fc0OkFGg9evcZmmV3sShC0h8vxne3NY1Jb5Pvm5m3AMSy5Ll_8RhDZOr5CTGJc15Sqv52mXgUZ9HNohI9LPPwI32kFWqjj9QDPjhviu6Qb0ViyfMYvdwqcreTvBbidNm7h4MBpmFduxBssNp469tgug4DKiJvAyi1JsNIqDTX1jI5b1xLDnTTaDyh6mpH4vMFfUlLRQ:1rBWTy:0l1ECKTO4TGbfLZli3JVj4SfuzV9kWc0ozKFpQ8Q2Uo	2023-12-22 08:45:14.939172+00
led8ii037iga3r4o24hwd2wbr88qjvax	.eJxVjMEOgyAQBf-FsyGRFVCPvfcbCLBLpaWQqPTS9N-rjWnidebNezPrfal5NS-aY4iEhp42JjbmmlLzt3WhmY0MImuYsXWdfsRE3GAr1Jk66x-Ud4V3m2-F-5LXOTq-T_hhF34tSOlybE8Hk12mrR6cIxSSgtbSaQ9akZAgUWMXQIkBUIWWHDnQBASdtxo8ClCK-n6L2ecLV49K4A:1pGjMM:bhsQ2X1jnSwSHERS_nBcUOO0SC_QoLeiiRpncbL_auY	2023-01-28 16:26:22.818492+00
1jpf2h0i81jn5475q4wqauqca8x4lw86	.eJxdjMEOgyAQBf-FszECKuix934DWZal0lJIVHpp-u_VxjRprzPz3pMBYi5pNQ-agw_kDN0hRDamEmP1tWWhmY2sG1jFDJR1-hAT3Aa5_qMW8EZpV-4K6ZJrzGmdg633pD7sUp-zo3g62p-DCZZpW1PvNQpqtNS-EYpb7L3wXnnXyaZtHHEULe-QD4DSY98SKgFiAIlKkeXs9QY0HUqX:1pU2ia:1n0CYegcLV2LPTvybO1bJcuAFRTeI7t9ZQBMyMU8Z10	2023-03-06 09:44:20.435687+00
1oy580lqxikt3z4dv5tbbhcayil2digl	.eJxVjEEOgyAUBe_C2hhAEHDZfc9APvCttBQSFTdN797amCZuZ-a9FwHvS82r3XCOY8Rg8QkxkSHXlJq_rQvOZCBqIw2xUNfpR2wMX8h1d6YO_APzrsId8q20vuR1jq7dk_awS3stAdPlaE8HEyzTd22UEI4H6ShlII1g0lOtlBLGaMc9AGiHWoGnshv7XivnkCENbISOe6nI-wMyCkoY:1qK1vd:UgMTfR20ztCvCxFt2jTWwZRFWVPbC93X26WFhh34n-Y	2023-07-27 19:24:41.972328+00
bmjwjqaz8c9ilqor120yuvlj8r3l0n3t	.eJxVjMsOwiAURP-FdUOgUPpYuvcbCI97LYqQtMWN8d-lpjHpbnLOzLyJcS6XtOkXLAEDeA1PEyKZUomx-duywkImojrSEG3KNv-IDr7CtuVnao17QNqVv5t0y9TltC3B0r1CD7vSa_YQL0f3dDCbda5rg0455ceuE0oOQw0KnVScwcBRSA-IDHvrhQeLUliGVYlRtcCZ65kiny8vI0pq:1pjuEd:Vwp4Fag1wSMjxdcKLrVUV16ykNrqghg-sCupcriwCNo	2023-04-19 03:54:59.19909+00
1xftln5v17iyrxl45dl0q1rwgdx08b5j	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IYk:1-IYWz6NsBRctVlXmc1qTFb8BIdAn1Aya76leP1NIUo	2023-12-02 10:28:18.673233+00
f0akpe7rc6mnk7iroh0fuhhpp4lz6cc7	.eJxVjMsOgyAUBf-FtSG85OGy-36DgQtUWgqJSjdN_73amCZuZ86cN7IAtZV1fIU5xRT8GJ42ZTSUlnP3t20JMxqQYqhDo23r9CNj8htkvThTZ-ERyq783ZZbxVDLOieH9wk-7IKv1Yd8Obang8ku01Y7BcoJI7m3fVBRERUkAUIIpa53ETxlAgwz2nCuImcExJZIqqXWMTpAny8WnEna:1q4dGT:XPb1-lbBx7eSFjXF2RaNaqR_zwo7D24vnwVmqDXJQD8	2023-06-15 08:02:33.671786+00
eu8v5w885d6z47g1htlu2hejssg1yvv3	.eJxVjMsOgyAUBf-FtTE8BNFl9_0GcoFLpaWQqHTT9N-rjWnidmbOeRNwrtS8mhfOMUT0Bp8QExlzTan527rgTEaiE2mIgbpOP2Ki36Cgw5lacA_Mu_J3yLfSupLXOdp2T9rDLu21eEyXoz0dTLBM27qHbnBKa8WYZZqC5QpAcq0EDZIrSXtUFnnosVOK2SCDCJ31TkjJvNeSfL4oxknj:1qV0Xa:jUOf8uGXiiW_zdAWNSPHb5axOnwyDdfIcIhqm3z334A	2023-08-27 02:09:14.650299+00
5puyidy3z5ez3gkjwfjt46oouvhqq30e	.eJxVjDsOwjAQRO_iGln-O6Gkzxkse3dNAsiW4qRC3B1HSgHdaN6bebMQ920Oe6M1LMiuTGrJLr9tivCkciB8xHKvHGrZ1iXxQ-EnbXyqSK_b6f4dzLHNfU2KAIxI2TvrvDJeY46CBi899Kjz4CxaMYKJprsSE6EkGBCFMqNW7PMFP-Q4yA:1qJXHS:tEf9ktmg7pVj1SOWnnqO4fAVFhBKoR6YRci6d7hrtTo	2023-07-26 10:41:10.622689+00
jsumx0ia8isiybkmdezqosky2awrkn2g	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5til:_p36WtsneCSs09tavh1uKD_RBIt2QaDo5pLnHYyXMYU	2023-12-06 20:21:15.325394+00
glj8e9us83t1ve6rcw0y7r9xq0a7kt7l	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IZu:bTzUzg38jlUJNZHbnknVovap67tRRsLOqWVY7PtxjmE	2023-12-02 10:29:30.523223+00
uzrol7scfdceve3astumetuz9gof6ex3	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IXJ:K1Hmt2WYKtsfSxDyWC2gaOO8ZTfNATckduq7g1MGPS8	2023-12-02 10:26:49.920348+00
0fu4mvyfbdrqf9cgvlkdeyqajypgz9on	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IdE:sMf4aAKw-EDkrNkm1Cn70trCE86ConSP1y2oNcK5-x4	2023-12-02 10:32:56.959727+00
srdzp5oj0a1qheoas9nkbtbpc1e6yzdk	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IYa:mpRZt0Zw9Vch8vdrR2Fi5-GM4GbsEJE9Dqm0WdnrMCM	2023-12-02 10:28:08.277438+00
4fjuvd7m33n3lkli9z1e6yu8xxoa7gcb	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5tdU:ncHNsZkWkY2NXNpxiPw56Uw3P5xb1-niF0Y2Jtf070I	2023-12-06 20:15:48.8133+00
81t8sci7heqr9rsnzzzhlq1g2smxx3zn	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1rBXVd:POSDNcdIYtSd-cJ-kmaFZBABEpW0iJJSEIF885uup-Q	2023-12-22 09:51:01.787763+00
n0sr47at3fful0p3umui7hzsdum7yy6n	.eJxVjDsOwjAQBe_iGln4jynpOYO1a-_iALKlOKkQd4dIKaB9M_NeIsG61LQOmtNUxFkobcThd0XID2obKndoty5zb8s8odwUudMhr73Q87K7fwcVRv3WkW3AbI2Kyp0AgJ3nzIycCZW1HEE5bxAxhxKAlHbaOu05Ih0JEMT7A1h2Oa4:1pGjO3:muTcxNeH4WyJA4ZdFutBfdwZonZmA8DCxZPJBGrwIZM	2023-01-28 16:28:07.229631+00
ipcdu2yeil9z26bbon7emo6drikbd61a	.eJxVjMsOwiAQRf-FtSEyPOvSfb-BAMNI1UBS2pXx35WkC93ec859MR_2rfi959UvyC5MWMFOv2sM6ZHrQHgP9dZ4anVbl8iHwg_a-dwwP6-H-3dQQi_fmoBcMiHFbA0oJAUOz07IDIiKopApGwWk9GSNTCAkaReDthinoRB7fwBIBzkE:1pUBAs:KDtSnI_a-X1hymt2TRpEIAc1VuUUrSVADCl7d6xozHI	2023-03-06 18:46:06.033796+00
g8lnooeg53pzjwie6v47hf8w1n1o6z8r	.eJxVjEEOgjAURO_StWkotP3FpXvPQOa3H0FNm1BYGe-uJCx0O--9eakB2zoNW5VlmJM6K2MbdfpdGfEheUfpjnwrOpa8LjPrXdEHrfpakjwvh_t3MKFO3zr61reBpbHkBWAr0bm-6QkMI2kk6ryBiEGQ0SJx6Im4g0tdoAhS7w9F-Tku:1qK265:9WVTVe7pSVcMp-PYYZwM7xFZGFlS4KmZf-jJTQVXofQ	2023-07-27 19:35:29.754623+00
6ctsvoni1376dkwk8gtgis3ubb6vd60x	.eJxVjEsOwiAUAO_CumnkK7h07xnIew-waIWkLW6Md9eaxqTbmcm8GBDVVhb_jFNOOQYfH5BHdiptHLu_bXOc2IkZwzrmoS3Dj_gcvlAIsacIdI9lVeEG5Vp7qmWZMvZr0m927i81xPG8tbvBAPOwjmVUSMh1sslxgyTCEUEfNBI444JUElTiUnJ0yQgCZaUi7TQqS84G9v4ALJRKNg:1pkL0J:XY8Vm6czwSDHdeJKjAkssmWzytWyVne9f7wJ0LCxGmk	2023-04-20 08:29:59.61254+00
9ed7cveyawki5t1nlyq24nn6uwwr72vv	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IYm:WnpRe5S0Laa5ckNWI9cs05U3fdJgmsiJ7oLqOa7bMoU	2023-12-02 10:28:20.844451+00
h0075n52ar5b5qqcdi3q4p0gyli8u3qo	.eJxVjMEOwiAQBf-Fc0MQ2BR69O43EGAXiyJN2uLF-O-2pjHxOjPvvZiPcWp1dU-ac8qEjh4-FzbUVkr3s22hmQ2sV6xjzrd1_BKXcYMS4J8GH-9Ud4U3X68Tj1Nd5xz4nvDDLvwyIZXz0f4djH4Zt3XQGIQAgT1ZYUGKJFSUlILWJ4iGNApjPVpQAcAgKktWamuSJopKIXt_ABfLShE:1q58uV:H3bC1VLGpQW39sNUJDHqKC65C0YHHO-0frCzhSYnkIM	2023-06-16 17:49:59.286785+00
1gdpnhzdku0rou9mnqnvuzbgg6sxmawn	.eJxVjMEOgyAQBf-FsyGAmi4ee-83kAWWSouQqPTS9N-rjWnidWbeezN0rtS8mhfNMUTyhiaMiQ25ptT8bV1oZgODiTXMYF3HHzHRb7CV4kwtuiflXfkH5nvhruR1jpbvCT_swm_FU7oe7elgxGXc1ioAetQQJHVkbY-SfG9Rtj5oD610Ckgp2QMiBhJCCwUCwF6w0x06zT5fcAlK8A:1qV3UT:RBvEhxLXMaOiV3RlPY5IsKmiqI_bzyel_5z_Hm4HF3Q	2023-08-27 05:18:13.753999+00
wa0ek4u2p1q1ixh6ydeijwcg657t0ndo	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5tj7:stjp7EZLX-pqyjbxm_NtAzkjGjVR9LSUANaNHsVcEf0	2023-12-06 20:21:37.472908+00
8a9ykc73gveivphz0jwwssx3lqivkdwg	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IZx:F1dhSJYEX7FVvOhNsCGhrRdTYMLUfQ0O1zTd1EzbWMc	2023-12-02 10:29:33.54352+00
xcqjk33oidylxztz0hoft6po2izrnwuj	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4Ida:Eapmubrv89lNOwwew942c9kd9rl9lJN15ysOZtJRpNI	2023-12-02 10:33:18.556851+00
krjwxgz2rhiiws40d252qatimh1o7cs7	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IXN:V5oWcks-8Pyc80grXz1QnF4aidcg9Qy2Z3M2ukUrxmM	2023-12-02 10:26:53.693167+00
0jmxdf6fg0b0by6vx17pxp8awsln5tvj	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IYa:mpRZt0Zw9Vch8vdrR2Fi5-GM4GbsEJE9Dqm0WdnrMCM	2023-12-02 10:28:08.794944+00
03c6v3rmkv4fq6dmf11hwqgarwm5gg31	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5tdV:uv03SoDVGLiXaabjNKKcgAANi5iXWS8xViPU6DtWCGU	2023-12-06 20:15:49.073979+00
8bjuwfmaz8ef2j5wu3k3y5irozh8v9fx	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1rBXeu:Bx8PHgZ78pkE51Nd9X6AgUaTUObkEL2vY7SoKqyOgOw	2023-12-22 10:00:36.659123+00
05mc5033chm6w79ynz0zelstvhfi1em8	.eJxVjEEOgjAURO_StWl-K4WpS_ecgfy2vxY1kFBYGe-uJCx0O--9eamBt7UMW5VlGJO6KGOdOv2ugeNDph2lO0-3Wcd5Wpcx6F3RB626n5M8r4f7d1C4lm_ddmIaj7On4BHgEG102QDi247YUs5scmASUKLYRALQNYEFHshevT8X5DgB:1pGjOT:VXpAWSNamBKNblJPyrpWvvMYu-HIUF9BKLHk5nb8HvE	2023-01-28 16:28:33.834076+00
2gtnumhvo0adn0eqjr51ovv92zid9el0	.eJxVjDsOwjAQBe_iGlnExmuHkp4zRM_eXRxAiZRPhbg7REoB7ZuZ9zId1qV26yxT17M5m0Tm8DtmlIcMG-E7httoyzgsU5_tptidzvY6sjwvu_t3UDHXb61E7BthuEahJQaf1QPqCIkbxy1AR4nOI1GIOLkilINEKV41tN68PzuaOSw:1pUR5t:Jav3Ntc36TDXV0QE3GOPJRCnl2R_MR09MsEBMR3ZcrQ	2023-03-07 11:46:01.13132+00
m0zv3v9zch3xbk7ty1c5tf4ulrenmkt8	.eJxVjDkOwjAURO_iGlm2ifNjSnrOYP0tOIAcKUuFuDuJlALKmfdm3ibjupS8zjrlQczFBOjM6bcl5KfWHckD6320PNZlGsjuij3obG-j6Ot6uH8HBeeyraOKU2m4j85Bo-RRgu_P6kG2nIiFUuuY0PtOgFsCxpBAERqJrGw-X1aiOYE:1qKIuv:n7ZBuGX_A-z8j0NNUM3m6cuSID77XyQBLmUq_IdiQog	2023-07-28 13:33:05.155373+00
g7ympt56zrvw1at4g0oqveeru7utgto3	.eJxVjMsOwiAUBf-FdUMEyqMu3fsN5AIXiyIkbXFj_Hdb05h0OzPnvAl4X1tZ7AunFBMGi09ImZxLy7n72zbjRM5EadIRC20Zf8SmsELOxZE68A8smwp3KLdKfS3LlBzdErrbmV5rwHzZ28PBCPO4rgGCGmQflA-9YQGF59FLJnrQeGKGGa2F0E6vlR6Mc4BmcIwpwaXwMUry-QIiFknm:1pkPlr:xLCPk5tShxNSNKJPSYO-qiFYkKqXWfgNh0LomeXZp-c	2023-04-20 13:35:23.010172+00
ttnymeyq80zhhwokkmez21brmho4ghva	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IYn:eUL6VMnSuAqXXZphgpO-hiL8Z4jIAVnNK_Zp3gtJUl8	2023-12-02 10:28:21.737685+00
x59nujaz439nrun0l4p96jq5ew206951	.eJxVjMsOgyAUBf-FtSFyQR4uu-83EJ6VlkKi0k3Tf682ponbmTnnjYxztZVVv8KcYgpeh6dJGY2l5dz9bVvCjEYkGOqQNm2dfkQnv0EY-Jla4x6h7MrfTblV7GpZ52TxnuDDLvhafciXoz0dTGaZtrUjtqeWCQPCARDKA2PGAghQVHlGHYscpJRWyp4LAoMiUQkbo6LOR-Do8wX48Ukk:1q5QIv:HPvN3eatEG3fkit4WZyoXQBP8LCHuxZQR3-y6iaFe3A	2023-06-17 12:24:21.329976+00
t8iwihsdwrroxt5plsf40qncsmkpavqm	.eJxVjMsOwiAQRf-FdUN4lBZduvcbyAAzFkVI-nBj_Hdb05h0e865980ghLqU2b1wTJQwOnxCyuxclpybv10mHNmZ2cIa5mCZhx9xKa5QS3mkHsIDy6biHcqt8lDLPCbPt4TvduLXGjFf9vZwMMA0rGvhO_RojKAe5KnV2GryytooDClFZIUOwlLXCdlLrwJFTwZ02xtohTaBfb5EmUor:1qVGIo:aInsltXoiFLPxXx-ZE18PmQFEKVDZs-C-Pdk9-e8Q-E	2023-08-27 18:59:02.408156+00
x0f4bdewu59rteblv5a5tocmc0hewjg8	.eJxVjDkOwjAURO_iGlm2ifNjSnrOYP0tOIAcKUuFuDuJlALKmfdm3ibjupS8zjrlQczFBOjM6bcl5KfWHckD6320PNZlGsjuij3obG-j6Ot6uH8HBeeyraOKU2m4j85Bo-RRgu_P6kG2nIiFUuuY0PtOgFsCxpBAERqJrGw-X1aiOYE:1qJajR:GRL7knEPBS0JCcOz_5rt5QhLe-MGCb4v-Gzgw0jXuBw	2023-07-26 14:22:17.219913+00
a3trftwf2td9hfuag8jwger06ljutv8a	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5tjV:gxJWajJ9rGTE4XmiTi2YkSLBJGM7s6DLy9VYD72B38U	2023-12-06 20:22:01.730893+00
sbvf2qs5uo4dmu2c5d4qx2t2x669u25e	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4Ia0:gJep-TFcdIPEulaslKnSOgMaKSwM7frHNYqsKivtur4	2023-12-02 10:29:36.028075+00
elnp4i583sladho1brrbyr0j2upygvgh	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IXV:C6hejWuBsquwbNmyDbIFuOj8KljnzAMW42tLjqqlxxM	2023-12-02 10:27:01.886699+00
l4nvn94kz781nraf61xwd1vxic7c1684	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4Idi:rgNAvfABwWiukd1AnOOGJvXA3v1cMQ-llPYZRcJrwhE	2023-12-02 10:33:26.242015+00
opebdq8yzgnrrmqt8avug8eqi32sr2tj	.eJxVjEEOwiAQRe_C2hAGChSX7j0DmYFBqoYmpV0Z765NutDtf-_9l4i4rTVunZc4ZXEWZjDi9LsSpge3HeU7ttss09zWZSK5K_KgXV7nzM_L4f4dVOz1W4NX2ltMGpVRNI4lmVCSQqDsfHHEGAJx0D5YBwUBPALmkmkoxA6seH8ANKk47w:1r8y3E:ae_tl7yFeeQkskoufgnfsoR3pjFzGTYN5y8dSncgSD4	2023-12-15 07:35:04.536213+00
ezyi5m8bfyuy4iyudogm6ev3vrthywrt	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5tdc:9y2EjEJRaIbfJsfVyTrvMQ6teeol_6G0oqQet_UslEY	2023-12-06 20:15:56.216266+00
s8rhictotmge3lmekzwpbefg1ksjijtj	.eJxVjMEOwiAQRP-FsyELUhY8evcbyAKLVA1NSnsy_rvW9KC3ybw38xSB1qWGtfMcxixO4mhQHH7bSOnObUP5Ru06yTS1ZR6j3BS50y4vU-bHeXf_Dir1-lnbTNY6DWCLUwZRFx5MZOsjeKU0DN9IhAwODSZAVqhSyVrllLwVrzcN4zex:1rBbAZ:SULXAl4hXp6lL8w-9EZJ46-PezSWOIQKaxlBCkjU2aE	2023-12-22 13:45:31.497845+00
406s4lwf20vqamuu6956cfieqjjs4pf7	.eJxVjEEOgyAQAP_C2RARg9Bj730DWdilYikkKr00_Xu1MU28zkzmzcD7UvNqXzTHEAktPSEmdsk1peZv60IzuzA5sYZZqOv4IzbiBkU3nKkD_6C8K5wg3wv3Ja9zdHxP-GEXfitI6Xq0p8EIy7iPg3BKeSVa3YoQWtCkekQIRnvdmV4buSEz4NCjlwHIOBGcFIKMcp0h9vkCReFKrw:1pGjQw:ABHxGZqq30yv1UK__CoqxFndG1oFHB77jv5OZS7lh80	2023-01-28 16:31:06.227086+00
l32hf0i8l3sw9328mm83jyb2k5pof3nb	.eJxVjMsOwiAQRf-FtSEyPOvSfb-BAMNI1UBS2pXx35WkC93ec859MR_2rfi959UvyC5MWMFOv2sM6ZHrQHgP9dZ4anVbl8iHwg_a-dwwP6-H-3dQQi_fmoBcMiHFbA0oJAUOz07IDIiKopApGwWk9GSNTCAkaReDthinoRB7fwBIBzkE:1pUaGj:0aN-mp7-daN2d__y3JzR3uwWNUvWHpQbVIgYRZ_YEEc	2023-03-07 21:33:49.485426+00
34r0f4nxs51u6j8hsz5bolb1dc54e4ap	.eJxVjDkOwjAURO_iGlm2ifNjSnrOYP0tOIAcKUuFuDuJlALKmfdm3ibjupS8zjrlQczFBOjM6bcl5KfWHckD6320PNZlGsjuij3obG-j6Ot6uH8HBeeyraOKU2m4j85Bo-RRgu_P6kG2nIiFUuuY0PtOgFsCxpBAERqJrGw-X1aiOYE:1qKIxT:8BVKus5j7QJprgcJNekaVmWqFyCIkxs4LYwY95GyOJM	2023-07-28 13:35:43.371032+00
lmhn59uyko9id3pty9j77mk9dsd5lmp9	.eJxVjMsOwiAQRf-FtSHC8HTp3m8gAwNSNZCUdmX8d9ukC93ec859s4DrUsM68hwmYhcmJbDT7xoxPXPbET2w3TtPvS3zFPmu8IMOfuuUX9fD_TuoOOpWI5LxWpFJpJygDEmWpAUotPksnHDWAthoN8t6FyNm56MQBqSGVIpmny8xVzga:1pkPnT:HFEiTZw6FYUfPtJBYtLRNSQgKqeiVM5xvls8Iw4TwUU	2023-04-20 13:37:03.395823+00
5wcfp0kegzpfe5pw6h0vd76yueb2k51o	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IYo:KA_n0VIHK0VDH86LonJyIVxPlZq6T2kidiX8D36zyGY	2023-12-02 10:28:22.79305+00
dz2dmd9hq04vhj9469mml1ohg4sz1pkr	.eJxVjEEOgjAQRe_SNSHTKaWBpXvPQKadQapYEqBujHcXDDFh-977_60ohCmntXvJHPso3MmT4qjalMex-Nu8yKxa5awqVEd5HX6ki7xBtO5MPYWHpF3xndJtKsOU1jn6ck_Kwy7ldWIZL0d7OhhoGbZ1rY1tgAOia8CgNiBCDOikN5aBtDcEWGGDDLpHzcCmqqUygOyRUX2-855JCg:1q6QnE:-2DlhaEh0y_ovIjCLKlm7avVljoI_KdffqKXrFTHoaM	2023-06-20 07:07:48.394863+00
e0zjaq8is8qh4078zsozl2ayd4077uwb	.eJxVjMEOgjAQRP-lZ0KkhW7x6N1vaHa3Raq1TYB6Mf67YIgJh7m8NzNvgcy5pMW-_BSG4J31TwxRnFOJsfrbMvtJnIXJohIWyzL-iA1uhaqRR0rID5825e6YbrnmnJYpUL1V6t3O9TU7Hy9793Aw4jyu655BOQYgooYlIrBpNbWgFaxpjVSnnrFRzmvPJMF1MFBn2BA0RvMgPl9LGEp_:1qVYRe:XD1-W44Bz0Jv_FXQuHDWRD7e65XAwLfjduofGZQKCqc	2023-08-28 14:21:22.157314+00
xwy7omt3d41y424j51noy7cz0v684tno	.eJxVjMsOwiAUBf-FdUOKPFpcuvcbyAUuFkVIaHFj_Hdb05h0OzPnvAk4V1pezAtrDBG9wSfERM65pdT9bZuxkjMZKumIgbZMP2KiX-Fp0EdqwT0wb8rfId8KdSUvNVq6JXS3M70Wj-myt4eDCeZpXTMdggflhRc2aM64lqy3UgEG1eOIinEhUPUgJBu0Q2HFMFquvNRco9Tk8wVSvkoE:1qJeBq:dIXfWq6w7kboImUCx9M7CTURg6el1C644wMtHsCYI38	2023-07-26 18:03:50.990703+00
0mrdtnu2n4zjkjqf7pgvsb09tqfkj08n	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5tkM:SkZWUzj1OXtsHdvtvBgDC7_n8wG-8dvT9Of1iNJ6HGU	2023-12-06 20:22:54.09861+00
yfengsm3mfnwll3uebjjixs4ntnls4fb	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4Ia0:gJep-TFcdIPEulaslKnSOgMaKSwM7frHNYqsKivtur4	2023-12-02 10:29:36.470862+00
k679tjz4dctj2ju5pjni6dzhpvsa3pco	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IXW:wEC_zCbM_f6c9gngZgY3faaLR7-BtRriwnpRUuuxTgc	2023-12-02 10:27:02.141947+00
wihpibqhxlqp766vltuuj8suwo3vnwk4	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4Idw:uqTtIbqm-keIldsaoeT4ZMitjlJi8uBLSvTEjR3pNdM	2023-12-02 10:33:40.203908+00
8jgaae91kdrljkaaj0ran8z74n4gw84g	.eJxVjDsOwjAQBe_iGlnExmuHkp4zRM_eXRxAiZRPhbg7REoB7ZuZ9zId1qV26yxT17M5m0Tm8DtmlIcMG-E7httoyzgsU5_tptidzvY6sjwvu_t3UDHXb61E7BthuEahJQaf1QPqCIkbxy1AR4nOI1GIOLkilINEKV41tN68PzuaOSw:1r8z32:Gwn8j_wyWpFeBR3AtnN0nCuPkfcIBHsrei2Xsguzk9w	2023-12-15 08:38:56.929593+00
tysjcyi2w560mwe0lmkemd27pt7zlwx5	.eJxVjcsOwiAUBf-FdUNoQR4u3fsNBLgXiyIkbXFj_Hdt05h0OzM5501cCLWVxb5wSjEhWHy6lMm5tJy7v20zTuRMDJCOWNeWcSM2wQ9yro7Uu_DAsiq4u3KrNNSyTMnTNaG7nem1AubL3h4GRjeP2xtzgvVacqFRhEE6DsxLZYzkveYMBlSRB2FYf5IKIlOCCYOIg44InpPPFxVkSYQ:1r4fo8:tqt6A47B5src6ZSuKAUS46dG6jdz6d8w6fUQ5Bd7Eq8	2023-12-03 11:17:44.959788+00
u6yg6ux6d8xym1osfw5uf831rzwopgyz	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4grj:fHrtlZu4c414m7BA2yRywDP_XhSoI_dOLqxjfk-29MU	2023-12-03 12:25:31.856792+00
1kmivbo388b3bzp57g4bkpmhbj1sretl	.eJxVjMEOwiAQRP-FsyELUhY8evcbyAKLVA1NSnsy_rvW9KC3ybw38xSB1qWGtfMcxixO4mhQHH7bSOnObUP5Ru06yTS1ZR6j3BS50y4vU-bHeXf_Dir1-lnbTNY6DWCLUwZRFx5MZOsjeKU0DN9IhAwODSZAVqhSyVrllLwVrzcN4zex:1rBdjM:zFtv1qP8wg92W1yhDe-TH888FmTMNttt-72IMoFOOb4	2023-12-22 16:29:36.006791+00
lg1jptzyaa8qfvzvdl2g5oz2ciuzkd9y	.eJxVjMsOgjAQRf-la9JAgT5YuvcbmqEzlWptE6BujP8uGGLC9pxz75uBc7mk1b5oDj4QWnpCiGxIJcbqb8tCMxuY8axiFso6_YgNuMG2NWc6gntQ2hXeId0ydzmtcxj5nvDDLvyakeLlaE8HEyzTtm6EktA0qheSHHhhtBGN0aPqUUuQNamu1nWvtTAKQfmaepR-7JxEh61Q7PMFGBRJlw:1r4igm:OS0fc8hTu72xe81oKdgfpm_BwyLyKF_yz7kBhOPjlus	2023-12-03 14:22:20.232597+00
mmgakgly0z25xe7y9753whketwr0jt54	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5tdv:9yeOcxv1Dj_9kaAEaAIeeXYqUwEtoxCcXoCE61RJh-M	2023-12-06 20:16:15.01607+00
5iilgahbptjvk9svy188kjjnacwnru54	.eJxVjMEOwiAQRP-FsyEFli149O43EFhWqRpISnsy_rtt0oMeZ96beYsQ16WEtfMcpizOQmkQp982RXpy3VF-xHpvklpd5inJXZEH7fLaMr8uh_t3UGIv23p0OJBBZLBa-5TZABGAM1lp5bwFsKNyOpHXNKhkbISMDg1jNFu8ic8X-wM3Fg:1pGjT4:q7eEVBdjorw2jxI8ktXRw-gUfq5NzH-6OL1VBhJs32s	2023-01-28 16:33:18.167684+00
r39vylfexuz3o5w0r2j45bwjzdo0tvd6	.eJxVjDkOwjAURO_iGlm2ifNjSnrOYP0tOIAcKUuFuDuJlALKmfdm3ibjupS8zjrlQczFBOjM6bcl5KfWHckD6320PNZlGsjuij3obG-j6Ot6uH8HBeeyraOKU2m4j85Bo-RRgu_P6kG2nIiFUuuY0PtOgFsCxpBAERqJrGw-X1aiOYE:1qKIxY:aAyYHW2o8Hz5GTbj9WSQeqCpYruaSYMZKzv-uaGYFvU	2023-07-28 13:35:48.049778+00
ra11b6ymkn348hnulfrkztpaxxht501p	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IYp:W8_YtijVVgixh99C8cRjDpgJw6i9zG25Go3THGeWjig	2023-12-02 10:28:23.30761+00
n0fip48xbsbctw97pwizio7nfefwacc3	.eJxVjMsOwiAURP-FdUN403Tp3m8gF7i1KELSFjfGf7c1jUk3szhnZt4EQqitrO6FcxoTRodPSJkMpeXc_W1bcCYDMT3piIO2Tj_iUtygEOpMPYQHll3FO5RbpaGWdU6e7hV62IVea8R8ObqngwmWaVujl6CZAG45QO-jQM3HfpQyemUVaGMMsBBYED4ay5Q0UoPSnqPdMkry-QIp8koQ:1pkREF:yh4fLKNANNG16LobrMY923KaEHJqgBJP80Ywvy7ikqg	2023-04-20 15:08:47.811054+00
06qoryid46dey7n8gwmi58voucl2ltrl	.eJxVjMsOgjAUBf-la0Logz5cuvcbmt72ItXaGqBujP8uGGLCdmbOeRPnfal5sS-c4hAxWHy4mMgp15Sav60zTuRE9JM0xLq6jD9iY1ghp_xIwfk75k2Fm8vX0vqSlylCuyXtbuf2UgKm894eDkY3j-t6QAXCKBoE18C4ZB0GqRzTxoAQg0HadUqgl9DzALo3ogcUlBnqKYAU5PMFNJ5JuQ:1qVt13:2iQsbovWR8CrmzS1omSBCjxpTYHELwLP8IttbZ1yGcw	2023-08-29 12:19:17.223094+00
m7gy2zv054dab75rn1ds7qel1237wsqb	.eJxVjEEOwiAQAP_CuWmAdqH16N03EFgWiyIkbfFi_LvWNCa9zkzmxSxiqXk1T5pjiOQNPWxM7JRrSs3f1oVmdmJasYYZW9fpR0z0XyhhOFJn8U55U_5m87W0WPI6R9duSbvbpb0UT-m8t4fBZJdpG7vRu14ohX0nBgUIuhNcdmi1HAJHCSMK5UUQvRIUACBwLaUcFXjimtj7A_bHSOY:1q7b9y:JiUHxHBB90re-DmAKCP2Llvewvnlqw-t4_TugmuElks	2023-06-23 12:24:06.517911+00
yqeeuunwhltxbegb7k6lscoub0bu9u1r	.eJxVjEEOwiAQRe_C2pDAMERcuvcMZIYBqRpISrsy3t026UK3_73_3irSutS4jjzHSdRFAVh1-l2Z0jO3HcmD2r3r1NsyT6x3RR906FuX_Loe7l-g0qjbO_gkFrAwObEFCA0DAjkIxvjgTCYGLwFwSyYUzCSCZyxUDCfjUH2-OAg45Q:1r5yud:QxTq3hT-rk0HMh6LK0GonttbafiXeRaBiwXzTI0N7pc	2023-12-07 01:53:51.161334+00
xpxsyjo7b1gcu49rjxs6dnzf18liz6yx	.eJxVjEEOgjAQRe_SNSHTQktl6d4zkOl0KlVsEwpujHdXDDFh-977_yWQKK9pGZ48xxDZD_zAOIk-rdNU_e1aeBa96IqoxIDrMv7IEP0XKgtH6pDunDblb5iuuaacljm6ekvq3Zb6kj1P5709HIxYxm0NHhWQlaa1FiURBCt9wx0AgyHVtacOtA1asTbYcGDXSFbOgDbU2iDeHz5CSgg:1qJeGk:_xTOz2LDhaehE-Kw3nYjlsDqOLbpDOllsHQB0q_Ijy0	2023-07-26 18:08:54.292404+00
g1wf1fx0taqlb4izyskyp4krhenq0exl	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4Ia3:GFtL1fRhx0Lz54wqPJiEjYwrFSdDr8kwj_rIcxgg8t8	2023-12-02 10:29:39.629333+00
mzpsjrgx2ien4ip42spj59xzhsgft332	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IXW:wEC_zCbM_f6c9gngZgY3faaLR7-BtRriwnpRUuuxTgc	2023-12-02 10:27:02.398152+00
t7kg0jsvkazc9bj5g0gv9d1eprv47mib	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4Ie3:orXceKRJXrHKhvzLMihsX3xmPuiPT_zgpUORFMCFHfM	2023-12-02 10:33:47.954484+00
1p9vyptdhfw48osuxezov31muw7zmf10	.eJxVjDsOwjAQBe_iGlnExmuHkp4zRM_eXRxAiZRPhbg7REoB7ZuZ9zId1qV26yxT17M5m0Tm8DtmlIcMG-E7httoyzgsU5_tptidzvY6sjwvu_t3UDHXb61E7BthuEahJQaf1QPqCIkbxy1AR4nOI1GIOLkilINEKV41tN68PzuaOSw:1r8z3G:tw0vKrrntYLotF7Gi1dX5tcNXgKMEKsnlpTdXby1fxE	2023-12-15 08:39:10.895118+00
boc7b2klveafopenxc6aqglwi7afc01d	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4gs6:S6rNaiUSH9-WRAWIhSO0v7Nuu25GBWsIxtP7BhAWI2E	2023-12-03 12:25:54.430118+00
x0y9l2opvbtpqssr5pe9wuukj336fu41	.eJxVjMEOgyAQBf-FszEgoOix934DWZZFaS0kKr00_ffWxjTxOjPvvRgg5pI2-6Qlhkje0gPizIZU5rn627LSwgbWj6xiFso2_YiN_gul4mfqAO-UduVvkMZcY07bEl29J_Vh1_qaPc2Xoz0dTLBO37XySLrnFIgrb7RohGupk30DndLCOMXRgETkiK1sBG-F64JspHRaQgiGvT86Wkny:1r5RVz:N5CtuXCwIgb1Y5HQ3ZcfqqUYeLQa0YJe_0xSlfIc_Vg	2023-12-05 14:14:11.28489+00
arwcuurvj4z5t2qpwtpodf93eztpdaq3	.eJxVjssOgjAURP-la9JAH5TL0r3f0Ny-pFrbBKgb478LhpiwPWdmMm-C1paaV_3ycwzRO-2fGBMZc02p-du6-JmMBCppiMa6Tj-io9sgl-JMDdqHz7tyd8y3Qm3J6xwN3SP0sAu9FufT5cieBiZcpq2tnBQQUDI-MCMsCN8bwW2rlLKD7IKSEgA6wbjoPRjHe9YaNbjtECiDgXy-J0JJTw:1rBeV2:wL_77iojRVYL4JRosyxXtyfSM7ptVmeD9PD_i3MjWtc	2023-12-22 17:18:52.966526+00
0j7vg7z781li2ksl1b0brzntms79w2ko	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5tdw:7-7W7VfNmCs612IOSzuy_VuDtpH5HKI8koUWLCRDwZQ	2023-12-06 20:16:16.931418+00
uqs91b0791m8c2jmifsek0nn3jkp8qko	.eJxVjMEOwiAQRP-FsyEFli149O43EFhWqRpISnsy_rtt0oMeZ96beYsQ16WEtfMcpizOQmkQp982RXpy3VF-xHpvklpd5inJXZEH7fLaMr8uh_t3UGIv23p0OJBBZLBa-5TZABGAM1lp5bwFsKNyOpHXNKhkbISMDg1jNFu8ic8X-wM3Fg:1pGjpd:cnSKqT9HhaUlQaQuC9miDCyUUdiqOMI7tYS5zd_s2I4	2023-01-28 16:56:37.704155+00
pvclchqm9gilfpm3ys4hi23but7xe9pi	.eJxVjMsOwiAQAP-Fc0OW0gf16N1vILsstShC0hYvxn_Xmsak15nJvAQ6l0ta7dPPYQyerX9giOKUSozV35bFz-IkWhSVsFjW6Uds4C9UAxwpobv7tCm-Ybpm6XJa50ByS-RuF3nJ7ON5bw-DCZdpG7sahkZrImIArsF4bjUQOzIAPVHTABgg6hyDUiP1nYFeM7KDkUiJ9wc3SEp8:1pUebM:4gfj5KVZOcHKWiD4PlXcQkSA2TYkGI_VuMw4Hid5NVA	2023-03-08 02:11:24.766113+00
7zz9ebjdfxv80owfwl1t47j05yfat8ch	.eJxVjDkOwjAURO_iGlm2ifNjSnrOYP0tOIAcKUuFuDuJlALKmfdm3ibjupS8zjrlQczFBOjM6bcl5KfWHckD6320PNZlGsjuij3obG-j6Ot6uH8HBeeyraOKU2m4j85Bo-RRgu_P6kG2nIiFUuuY0PtOgFsCxpBAERqJrGw-X1aiOYE:1qKIy3:gXhVHE9paYsskMUxptgB4afCYDLNXX-wp7jhUXM-uMc	2023-07-28 13:36:19.808513+00
98w0tgiwvu7d4zu5jfzfr1ijo6j34sq6	.eJxVjEEOgjAQRe_SNWlkCsVh6d4zNNN2KtVaEqBujHcXDDFh-977_y3IubHkxbx4iiGyN_ykmESfS0rV35aZJ9ELjaIShsoy_IiJfoUA7ZFacg_Om_J3yrdRujEvU7RyS-RuZ3kdPafL3h4OBpqHdY2o0Z5RqwBdjRYDtAE5YMvKY0daOVKWocMmgEaHDWjSbJ06oa5B1eLzBREzSXw:1pkSYS:IO88Mb3z4b73DS347iEQ2zAYI1LaUkTZIrT4ugDPZxs	2023-04-20 16:33:44.489751+00
dutk3vsfqo6z6qvnj6xae0ougk6awgho	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IYv:ozQ4wNScpvdgNVoBgwimU6tWKqjjQtqPbDJtvRuX0VY	2023-12-02 10:28:29.428267+00
5cddyuk2vo35ohqmdcdnditfwuwixwwt	.eJxVjMsOgyAUBf-FtSGKFwGX3fcbyOVVaSkkKt00_fdqY5q4nZlz3gStLTWv-uXnGKJ32j8xJjLmmlLzt3XxMxmJEKQhGus6_YiOboOMqzM1aB8-78rdMd8KtSWvczR0T-hhF3otzqfL0Z4OJlymbQ3SCOgFN1JJCNKp0ELAAJxBH7hjFjveMQQcrAm8b0FJJowYmDHcCc_J5wsRYUm-:1q82FS:z5C22GefH8o9fp42QBvB4t5fWguv2Jf7jvnSCxazjs4	2023-06-24 17:19:34.262818+00
9i5ajp3z9r94q0689ahjam8a4drjmgex	.eJxVjEEOgjAQRe_SNSFDaVPK0r1naKbTqVSxRKBujHdXDDFh-977_yWQaCp5dU-eU0wcHN8xjaLPZRyrvy0Lz6IX3UNUwmFZhx9xKXxh26gj9Ug3zpsKV8yXqaYpr3Py9ZbUu13q8xR4PO3t4WDAZdjWoQVWloCA2Ri02gSvCZQGQovStGQjWK8bAI5WRo6tYg_I1EipO_H-AFwwSsE:1qWWwD:b2OJQkXuQsCF84p2m5hNmtGmO2JF3IO5z1uYoeeW2eU	2023-08-31 06:56:57.997185+00
4o93p8479macc4fzifwubl9ot766i01l	.eJxVjMsOwiAURP-FdUMAK48u3fsN5JYLFkVIWnBj_Hdb05h0NzlnZt4EnCstV_vycwzRo_VPiIkMuaXU_W1b_EwGoirpiIVWpx-xEVcoND_SEdzD503hHfKtUFdyneNItwrd7UKvBX267N3DwQTLtK5PBqTURjlkCoPkmvVaouRKCNE7Ic5i5MJwQBk8Vyf0TLIABkLP18Ad-XwBH19JgA:1qJjO0:4CRbof7ASZ8lvOt3Xd58W3F2jjsBKYpI8m6YgEniQhg	2023-07-26 23:36:44.671906+00
t0uod0kiwl7hlimbm7qt1cjaj9x1qz4q	.eJxVjEEOwiAQRe_C2pDAMERcuvcMZIYBqRpISrsy3t026UK3_73_3irSutS4jjzHSdRFAVh1-l2Z0jO3HcmD2r3r1NsyT6x3RR906FuX_Loe7l-g0qjbO_gkFrAwObEFCA0DAjkIxvjgTCYGLwFwSyYUzCSCZyxUDCfjUH2-OAg45Q:1r5yvU:sJc5cvBFj1jXD9mVM1iqGx5gynPjEL5mF1U2M-yQ-q0	2023-12-07 01:54:44.358212+00
jczz0fj820rmyzt65cieismhvmijp0ym	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4Ia4:gkPDJvfOyYbLGWij46t-n3uFDu_eSQtbRkuj0FuTZ20	2023-12-02 10:29:40.368095+00
b19boi8u1b4908r6oq7a1ry0jlmaonxd	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IXX:_fV3sJFVKfYicSQeQ7PkJghk7O27MKb-Tu0QjllS_8I	2023-12-02 10:27:03.444206+00
3e6o56qb7rgyd78s4eavintvofi5hudd	.eJxVjDsOwjAQBe_iGlle7xonlPScwdr1BwdQIsVJhbg7iZQC2jcz760Cr0sNa8tzGJK6KCSnTr-rcHzmcUfpweN90nEal3kQvSv6oE3fppRf18P9O6jc6laDjQWjFOxREnsg6EViB2KdyVIEIlm2Bc45gfHksCO7yURgGAt69fkCQls4Gg:1r93MY:OSoCgG2ZheWm14ulTw0yEAlwDyxCeuc4Nvc5Jnu62WY	2023-12-15 13:15:22.849387+00
ewr1x53sikcew1jef7udec55t9045gky	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IeT:4HnoKfBL052a-dT3d8ETHyBNc_EtmzQ1tNqehJlDzWY	2023-12-02 10:34:13.479981+00
ha4rodhzyxvdrq09d6o6ownt8qu9s4y0	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4gsb:sIVy3iT1Rd8HbSl2pnlZp40BfxoL8NnUpUk_gOTGBXo	2023-12-03 12:26:25.27023+00
q9ikjkst8zo5bxgdamjcnizcszt5wlly	.eJxVjDsOwjAQBe_iGln-e01JzxmsXX9wADlSnFSIu0OkFNC-mXkvFnFbW9xGWeKU2Zlpa9npdyVMj9J3lO_YbzNPc1-Xifiu8IMOfp1zeV4O9--g4WjfOiQHkLyl4K12PrgqswFZkiaVDGYlQPiqyAsAq4zQRmPW1dSgUBIBe38AEQY3iw:1rBfup:YIqsfFThoGY5O3H2lu2MyzkSdhGQwllP4NG8OHaNcz8	2023-12-22 18:49:35.569528+00
vlhyd2oxtlaz4rshaw7b41t92z744ys1	.eJxVjM0OgyAQhN-FszEqi4LH3vsMZGGXSksx8aeXpu9ebUwTj_N9M_MW6P245sW-eIohMll-Ykyiz2tKxd-uM0-iF2YQhbC4LsOP2EgblFCfqUP_4LwrumO-jaUf8zJFV-6V8rBzeR2J0-Xong4GnIdtDawBDDVgvNGNBqxJsaxQGWyl6UCGRoFyzoRmi4wdAVFovWeuoApafL4mmUon:1r5S6Y:lPI0PPbitWWR08016HaiCrwBHx_vLIc52Ax3OeLPYH8	2023-12-05 14:51:58.915557+00
h1tfrn7b4shy5i34d46qt6adk9vxncx2	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5tdx:NA8_GVwRFkgd7Nx5mNF0vxGSUcoFBv0WNUgofjeOXsc	2023-12-06 20:16:17.385309+00
mtunlkyeeagjmeax35mfi9ajml41zgmh	.eJxVjMsOgyAUBf-FtTE8iqDL7vsN5AKXSqWQqHTT9N-rjWnidmbOeRNwrtS8mhfOMUT0Bp8QExlyTan527rgTAYiJtIQA3Udf8REv0HG9ZlacBPmXfkH5HtpXcnrHG27J-1hl_ZWPKbr0Z4ORljGbe0Co9YpkFQjD6iVBdsz8EAlaslVZ3XgmgnJfQeoe8EoKumpsBfJbU_J5wtXBEou:1pGk4P:DWjLMuvCedCVkRHxnx6mdALdMLuJN8CxClTQOd4kNAI	2023-01-28 17:11:53.250233+00
74e8d9ej0ylw1kipfr6apbjtapjbk1zf	.eJxVjDkOwjAURO_iGlm2ifNjSnrOYP0tOIAcKUuFuDuJlALKmfdm3ibjupS8zjrlQczFBOjM6bcl5KfWHckD6320PNZlGsjuij3obG-j6Ot6uH8HBeeyraOKU2m4j85Bo-RRgu_P6kG2nIiFUuuY0PtOgFsCxpBAERqJrGw-X1aiOYE:1qKX9Y:0Ln_P022SDMsV2TNrBHFK9lDp6brC6m3-BNxzbQUQCI	2023-07-29 04:45:08.998876+00
5rdwz687z64colncknw28ipv066l81uk	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IYv:ozQ4wNScpvdgNVoBgwimU6tWKqjjQtqPbDJtvRuX0VY	2023-12-02 10:28:29.685926+00
bgz2za2trkih313v4we34h1q3q6t273o	.eJxVjEEOgyAQRe_C2pBgcBCX3fcMZmCYSkshUemm6d2rjWni9r33_1ug96XmdXyFOXIMNIYnxiSGXFNq_rYuYRaDABSNGLGu04-MkTbYtnCmDv0j5F3RHfOtSF_yOkcn90QedpHXQiFdjvZ0MOEybWtDqFG1hFabno0BB7pn1thZDqjYagSgPgB0WiEgGyZlGZ3qGJi8-HwBUQ9LQw:1pkTgP:zVNe2pK3Qn2URUll77H1RT20N975oyJcQ1dj2Xp_pC0	2023-04-20 17:46:01.361042+00
lv5yvxs4vubun1no68cfx663rg689mxt	.eJxVjMEOgyAQBf-FsyEioOCx934DWZal0lpMUHtp-u_VxjTxOjPvvRkgTmte3ItKiomCoyekkfV5Hcfqb9eZCuuZKaxiDtZl-BGXwgal0GfqAR-UdxXukG8TxykvJXm-J_ywM79OgcbL0Z4OBpiHba1iNORRxwbR14I0Nd50JoJUEIKGxvraqhBjK4VFS0IZC20jBWpv6o7Y5wt7zEsM:1qXArj:O7KMpUNly7b62Q1jgRDQT45OQBl0mDk9rSIDSLu50LM	2023-09-02 01:34:59.557879+00
a9uv8npc9h097hdvkdttnlianarf0jud	.eJxVjMEOwiAQBf-Fc0MoVlh69O43EFi2FkVI2uLF-O-2pjHpdWbeezOHWGpe7IumOEQKlp4uJtbnmlLzt3WmifVMA2uYdXUZf8TGsEKpxJF6hw_Kmwp3l2-FY8nLFD3fEr7bmV9LoHTZ28PB6OZxXXvvwJ0QzkqAQaE9YhBGD60JamhRoZYAQXhJXdBeS4ldi0RaaDAAJ8M-XzPmSh8:1q8SX8:IeW63bn1CNncUVzH6Vz3D8PqrGRBu4kKATgzGMu_pjI	2023-06-25 21:23:34.349149+00
fsvpsflroq2aprmdnf3169lcaihdulrs	.eJxVjEEOwiAQRe_C2pDAMERcuvcMZIYBqRpISrsy3t026UK3_73_3irSutS4jjzHSdRFAVh1-l2Z0jO3HcmD2r3r1NsyT6x3RR906FuX_Loe7l-g0qjbO_gkFrAwObEFCA0DAjkIxvjgTCYGLwFwSyYUzCSCZyxUDCfjUH2-OAg45Q:1r5yvq:_xiyI3wMANqI0nyHpYtKwMS2KXikAGhS9irHrM9b77U	2023-12-07 01:55:06.075152+00
frxv3xtknbcv3kl5r468ykqejgfleysf	.eJxVjE0OgjAYBe_SNSEWoS0s3XuG5vspUq1tAtSN8e5SQ0zYzsx7bwFEKcfVvtzsR-_Yuif4IIaYQ6j-Ni9uFoPQWVTCQl6nH7GeN9iY5kgR6OFiUXyHeEs1pbjOHuuS1Ltd6mtiFy57eziYYJm2tcKGtOQzg5GIzJJ0qwik0eokXW9ayWTGFhRT1ztE1RkwRXdnLFx8vmH3Stw:1qJnkU:Sr6YgmUFQ7i0dCUso0Jr0Mc5FD1IhAeDNcIxhiR80R8	2023-07-27 04:16:14.210176+00
lu3q0f0lven8dhl0rxlzyiyt2mvacui4	.eJxVjDEOwjAMRe-SGUWhVuKEkZ0zRK7tkAJqpaadEHenlTrA-t97_20yrUvNa9M5D2IuBsCZ0-_aEz913JE8aLxPlqdxmYfe7oo9aLO3SfR1Pdy_g0qtbjVBUY_CkIoTFiTqGBz64CAEjBuW0kXG5BQLYtRzihB8USHyMbD5fAFDUTi3:1r3scg:95saiFSh1YmN65udkmK1b2ZYh37O6LDCIXks_GIvsdk	2023-12-01 06:46:38.510003+00
09xkwu3od4yzr643y4ted55qbwwvukw5	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4Ia7:s768g6ErQBkxpXGuji74N0hxvADVP0VY9cjf54Fbg6A	2023-12-02 10:29:43.309175+00
y2zl9jb2zlmw5ar3z5lzmkgan2y4z9m7	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IXb:7l4GkzmepZDP84AzA6G0wSFfTYmrhdfhVbQTKHvW2Pg	2023-12-02 10:27:07.072356+00
w81rym8o0v9h2oojeu50o804thd0fond	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4Ieb:dHHSlpMqa8Hwwt0meFxxH2DUEDb6FenLrU8AUC-fcYU	2023-12-02 10:34:21.503111+00
mwn47n3ufnf5gkad7vj1woisdxol2h98	.eJxVjDsOwjAQBe_iGlle7xonlPScwdr1BwdQIsVJhbg7iZQC2jcz760Cr0sNa8tzGJK6KCSnTr-rcHzmcUfpweN90nEal3kQvSv6oE3fppRf18P9O6jc6laDjQWjFOxREnsg6EViB2KdyVIEIlm2Bc45gfHksCO7yURgGAt69fkCQls4Gg:1r93NK:VzPOvpfRheyzvalot2i1lXQnzntFAXS1_ZgD-j5B7FM	2023-12-15 13:16:10.242927+00
8id1nemqbxd1hspew099ea58npx1y2wr	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4gsv:vy8JSnht26iSy7g40EhQIaZBrm74OM_So7-_QW6gzao	2023-12-03 12:26:45.923108+00
nqskac4xgke623ci6s36rrxyelvapots	.eJxVjDEOwjAMRe-SGUWhVuKEkZ0zRK7tkAJqpaadEHenlTrA-t97_20yrUvNa9M5D2IuBsCZ0-_aEz913JE8aLxPlqdxmYfe7oo9aLO3SfR1Pdy_g0qtbjVBUY_CkIoTFiTqGBz64CAEjBuW0kXG5BQLYtRzihB8USHyMbD5fAFDUTi3:1r5lRs:Ym96zDqVywrsDobxZUh-E7Asns29b2L4_KF7ltGdPaQ	2023-12-06 11:31:16.03563+00
9hezrbqh0pg7bwp6pigae8mxy4n6ut5h	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5tdz:wEqSVL0WqgcGbIMehaL-SxMzVGQboWPUzBC49WTiVDc	2023-12-06 20:16:19.188493+00
wpllphdrzqd4kmg4c327vvviq6plczbx	.eJxVjMEOwiAQRP-FsyEFli149O43EFhWqRpISnsy_rtt0oMeZ96beYsQ16WEtfMcpizOQmkQp982RXpy3VF-xHpvklpd5inJXZEH7fLaMr8uh_t3UGIv23p0OJBBZLBa-5TZABGAM1lp5bwFsKNyOpHXNKhkbISMDg1jNFu8ic8X-wM3Fg:1pGkBW:CmO6Hv5b26HaoQjgkEHFPqAzxYFfIu2kfluJjKC_MzY	2023-01-28 17:19:14.24926+00
6enq597snhe61gsovewvhum9m7yyxs35	.eJxVjEkOwjAQBP_ic2R5GbJw5M4bLHtmTAzBlrJwQfydBEVIuVZV91t4xLLk2b14TDExOX76NIhzXoah-ttl4lGcxSmISji_zP2PuEQr1J0-0uDxwXlTdPf5ViSWPI8pyC2Ru53ktRAPl709HPR-6te1Ass1sLGtjdjWAF3DGgMDmdZo3WHoaoU1UaM1QKQYFEZSKjYGtAUjPl8pZ0nI:1pVZJL:wQdLeS0GHwRC5yCnPkgvXE9wT1GFPeTMoamMmmiY1ns	2023-03-10 14:44:35.538919+00
ajvq3j7fkdak8p4x5hlbbi509ycmbico	.eJxVjDkOwjAURO_iGlm2ifNjSnrOYP0tOIAcKUuFuDuJlALKmfdm3ibjupS8zjrlQczFBOjM6bcl5KfWHckD6320PNZlGsjuij3obG-j6Ot6uH8HBeeyraOKU2m4j85Bo-RRgu_P6kG2nIiFUuuY0PtOgFsCxpBAERqJrGw-X1aiOYE:1qKXZT:4Vo8lDiFzL-2EVminaczyAQ9IUHLaWxRTdglZtT8bMI	2023-07-29 05:11:55.483381+00
c8ujvlxsxv0lrk9lzzesytdvejhj6ko9	.eJxVjMsOgyAUBf-FtTGg8nLZfb-BcC9QaSkkKt00_fdqY5q4nZlz3sQilppX8_JzDNE74582JjLmmlLzt3XxMxmJANIQY-s6_YiJboNdJ88ULD583pW723wrLZa8zhHaPWkPu7TX4ny6HO3pYLLLtK0D1zAgAljpUHOqOXKOPYPg3OAp14EpDVp2irIgPFOCO65VH4BRkFSQzxdZeUpH:1pkb1T:muKUizTPBLdVLnmADkym2QrCmt8RPgNNUjiPEuiilaQ	2023-04-21 01:36:15.36559+00
rupqk5b8fewvpblppi2gnvsj4n3en07s	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IYw:BThwfHtp00tp9Nep6ZlS1TLfBLhGiR18e1xXNfwXP84	2023-12-02 10:28:30.414145+00
hfxaocqcsxiq8btczj6ibf7iz9jwwg8z	.eJxVjEEOwiAQRe_C2hCglRlcuu8ZCDNDpWpoUtqV8e7apAvd_vfef6mYtrXEreUlTqIuynmjTr8rJX7kuiO5p3qbNc91XSbSu6IP2vQwS35eD_fvoKRWvjVRwtQxnr3BwAaIWUyA0Qbxo2XP4BDFkMu9AIFz3FvOGQxgQOyCen8AQcg4UQ:1q8SaH:a700xMKc-G99isgoyXRZthcp5UKyCVOnApMwzprbQhs	2023-06-25 21:26:49.379878+00
6g1mj8syoi58mor1czo56ys576s4vlxc	.eJxVjUsOgyAURffC2BgERHHYeddAHvCotBQSkU6a7r3amCZOz7mfNwFrc02rfuESfECn8QkhkinVGJu_rQUXMpGxkIZoqOv8Izq4DfJOnqkB-8C0K3eHdMutzWldgmn3SHvY0l6zw3g5sqeBGcq8tTtrUDkJ3SCoNeAE70fFsKfcCsm2Wyk4GmDMAXrPJXoKCj3jg1eOUkY-X1LMSpM:1qZnOK:KhSnHE1DDE0Dl1YDKttacueGrLeMk6xNXKxt9M79TJU	2023-09-09 07:07:28.459448+00
12b2crn401okt624qcmb9103mibvxi7p	.eJxVjDkOwjAURO_iGlm2ifNjSnrOYP0tOIAcKUuFuDuJlALKmfdm3ibjupS8zjrlQczFBOjM6bcl5KfWHckD6320PNZlGsjuij3obG-j6Ot6uH8HBeeyraOKU2m4j85Bo-RRgu_P6kG2nIiFUuuY0PtOgFsCxpBAERqJrGw-X1aiOYE:1qJxqO:xIdkKIrpjlf8VyWJvj7_BPa1zBPs6xgf3VubLX9ddWQ	2023-07-27 15:03:00.128215+00
bpfdbayvhtemei230th7gngve0t19epz	.eJxVjEEOwiAQRe_C2pDAMERcuvcMZIYBqRpISrsy3t026UK3_73_3irSutS4jjzHSdRFAVh1-l2Z0jO3HcmD2r3r1NsyT6x3RR906FuX_Loe7l-g0qjbO_gkFrAwObEFCA0DAjkIxvjgTCYGLwFwSyYUzCSCZyxUDCfjUH2-OAg45Q:1r5yxC:C82VaeVM1mOr61pZN_fe58Bfw0SIZkcLQKlcb89Kg0M	2023-12-07 01:56:30.189206+00
hgpo8dxc7bxkd7ckhmfbcbqrs7ygx4xi	.eJxVjDEOwjAMRe-SGUWhVuKEkZ0zRK7tkAJqpaadEHenlTrA-t97_20yrUvNa9M5D2IuBsCZ0-_aEz913JE8aLxPlqdxmYfe7oo9aLO3SfR1Pdy_g0qtbjVBUY_CkIoTFiTqGBz64CAEjBuW0kXG5BQLYtRzihB8USHyMbD5fAFDUTi3:1r3sd0:4RBGTkKf7xxgz9syjGdTmFXxqmx2o42a7bzxj0yS0vA	2023-12-01 06:46:58.367216+00
78h3s397il1218kyos7i7gutmdpx1tni	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4Ia8:HtDqLqei6DDrT63D8EIOKXK98UzOyhyWjA-atIo2mAY	2023-12-02 10:29:44.541913+00
phbw2n8gie6f7kutv1y3ytvdlm9awwtx	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IXb:7l4GkzmepZDP84AzA6G0wSFfTYmrhdfhVbQTKHvW2Pg	2023-12-02 10:27:07.640446+00
4ah4o07c7pdhthbbw1qsvsjt7p4vg6bl	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4Iex:tUk6EIOt_N4jwqzeMHuuniYr-Gvd_rc_EQtMI54B4ew	2023-12-02 10:34:43.226684+00
4m3tj21ji2d9mxer9cwempown0qy7qsc	.eJxVjEEOwiAQRe_C2hAGChSX7j0DmYFBqoYmpV0Z765NutDtf-_9l4i4rTVunZc4ZXEWZjDi9LsSpge3HeU7ttss09zWZSK5K_KgXV7nzM_L4f4dVOz1W4NX2ltMGpVRNI4lmVCSQqDsfHHEGAJx0D5YBwUBPALmkmkoxA6seH8ANKk47w:1rA0Us:Kq7JBH5v7LJCW8pba4AWo0tgWtpqtx6VO_CYCWttT3Y	2023-12-18 04:23:54.725324+00
z4xsl3ti7l29d9vqzbybn2swpcywi5rr	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4gtU:Ix_MG2LzhwsY4-j87L0ocnr9OpbTwlH1iOs2HTdIeEY	2023-12-03 12:27:20.360736+00
e6yiqnrlavd9p3i52sek83t71saaxwdo	.eJxVjEsOAiEQBe_C2hAQm49L956BNHQjowaSYWZlvLtOMgvdvqp6LxFxXWpcB89xInEWxmhx-F0T5ge3DdEd263L3NsyT0luitzpkNdO_Lzs7t9BxVG_ddAZSqFwtKVk0j4je6s9WQoqOyKCFAjA8ImVQ9aAnAqxsi4x2OLE-wNjMjnU:1r5lXa:uOaAaXOdo0cMi4klB949rC2hVvCcpcadrQsYRZgdFuE	2023-12-06 11:37:10.384099+00
t9ld130srxqvcm6paqmjozvy8yv2zik4	.eJxVjMEOwiAQRP-FsyELUhY8evcbyAKLVA1NSnsy_rvW9KC3ybw38xSB1qWGtfMcxixO4mhQHH7bSOnObUP5Ru06yTS1ZR6j3BS50y4vU-bHeXf_Dir1-lnbTNY6DWCLUwZRFx5MZOsjeKU0DN9IhAwODSZAVqhSyVrllLwVrzcN4zex:1rByWo:TqSwb5_Ldrp4l9m-a7nKby4kjaRFNgLAzoY4QNQ26yw	2023-12-23 14:42:02.438811+00
imb60dt5ijecj6ia5tiumc5xzllnuwk1	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5te6:tD7qTEBDSgVbn4QYfwRKJJkj7qlArqI06gJaBeDjBuo	2023-12-06 20:16:26.364245+00
886riv4x4jo8qzv7g1l8d03d00cfftvn	.eJxVjMsOwiAQRf-FtSFAeXRcuvcbyAwDUjU0Ke3K-O_apAvd3nPOfYmI21rj1vMSJxZnoY0Sp9-VMD1y2xHfsd1mmea2LhPJXZEH7fI6c35eDvfvoGKv3zqNKhSlEYhxyMWPlg0ikzPgE5NxqHQOtlCg5Kw2gKAhhKDADABeifcHQ644Bw:1pGkFg:PMTuYlzsyFa-V6pAYks6EiHCKzSbMTBvvExLfgTZgOM	2023-01-28 17:23:32.45197+00
oep53l011qcm1xk4bfk1ewimoz8bhgmj	.eJxVjMEOgyAQBf-FszGgKOKx934Dgd2l0lJIVHpp-u_VxjTxOjPvvZkFyCWt5kVz8IHQ0NOGyMZUYqz-tiw0s5F1wCpmbFmnHzEBNyh0c6bOwoPSrvBu0y3XkNM6B1fvSX3Ypb5mpHg52tPBZJdpW7vWoycpFXdOOo2qBykaRQNxAtW0AofeAtkWNHrg2CmPhNJ3NGgvgLPPF23bS74:1pVZrz:lA2xTppN94YoVJe7oDlmw2Ny-0lq6iBrGxHH7IyCCpU	2023-03-10 15:20:23.896092+00
ta2fvl3cdr38qitak107yh7l0slf8p3n	.eJxVjDkOwjAURO_iGlm2ifNjSnrOYP0tOIAcKUuFuDuJlALKmfdm3ibjupS8zjrlQczFBOjM6bcl5KfWHckD6320PNZlGsjuij3obG-j6Ot6uH8HBeeyraOKU2m4j85Bo-RRgu_P6kG2nIiFUuuY0PtOgFsCxpBAERqJrGw-X1aiOYE:1qKXaX:9i7cT-bGV460VxnwdAHLYSGhuPVgLFTyTIR_tYvtkxA	2023-07-29 05:13:01.044023+00
38jnv1bdwy0rseu03tuquh02i1c54f1t	.eJxVjMEOwiAQBf-Fc9MArRQ8evcbyLIsFkVI2uLF-O-2pjHpdWbeezNALDUv9kVTDJG8pSfExM65ptT8bZ1pYmemkDXMQl3GH7HRr1BKfaQO8EF5U_4O-VZaLHmZomu3pN3t3F6Lp3TZ28PBCPO4rl0nSWnSQ-gG1B06xZUkEKbH3mhFyEXnnTh5lEiiRxWIwwBkOASjOLLPF0VHSsM:1pkn5U:PLUJgvxBXnELMSD6_IXCt1YbVgZtECP_ZMPTHf7kDN0	2023-04-21 14:29:12.715622+00
u5klsbrjp8q0b1ka5n7msxba08rq6xr6	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IYw:BThwfHtp00tp9Nep6ZlS1TLfBLhGiR18e1xXNfwXP84	2023-12-02 10:28:30.759286+00
7765vxc3nol75mtd8en7tt3yoi42sihy	.eJxVjEEOwiAQRe_C2hCglRlcuu8ZCDNDpWpoUtqV8e7apAvd_vfef6mYtrXEreUlTqIuynmjTr8rJX7kuiO5p3qbNc91XSbSu6IP2vQwS35eD_fvoKRWvjVRwtQxnr3BwAaIWUyA0Qbxo2XP4BDFkMu9AIFz3FvOGQxgQOyCen8AQcg4UQ:1q8ScK:1TKofzJS-jpEcTavQmJycMrZwFh3pbpdj8H_FaC30X8	2023-06-25 21:28:56.623987+00
d69hzxuqcfgy2bfe86w09wcgqoqcpi0i	.eJxVjEEOgjAQRe_SNWkKtFBYuvcMZDozlWotCRQ3xrsLhpiwfe_9_xaAOK0pDy-egw9MAz8hRNGnNcbib9eFZ9ELm0UhBljz-CNDoA3WZXumDvDBaVd0h3SbJE4pz8HJPZGHXeR1Io6Xoz0djLCM27qz2EJFWjWMFRpf2xpQW09klLHaO9RGoWm0dhsjQq0bRR0AOVRNyeLzBWNyS18:1qaG7F:3pvk8V1JDPYrAw9TIuCQ2m-o6tEPQJnnfuCZuxVYcpw	2023-09-10 13:47:45.154837+00
2dnachg2ffwl8zay0otj0tkwxmyc105g	.eJxVjEEOwiAQRe_C2pDAMERcuvcMZIYBqRpISrsy3t026UK3_73_3irSutS4jjzHSdRFAVh1-l2Z0jO3HcmD2r3r1NsyT6x3RR906FuX_Loe7l-g0qjbO_gkFrAwObEFCA0DAjkIxvjgTCYGLwFwSyYUzCSCZyxUDCfjUH2-OAg45Q:1r5yz3:jz1KW26nTMGFJ2Qs5rYkMSsZMIgrIaYi28jJY-OnUqM	2023-12-07 01:58:25.703602+00
z3ep5ipovh6yl9hmv31ev3sag6depv6m	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IaD:NnCa8n1-jtlgAPCw-nI6TLXCIBxjV9XjMlnF_Z6RyUw	2023-12-02 10:29:49.010806+00
daruoehlr9fjqvcmhvb50cekhm7vkk17	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IXb:7l4GkzmepZDP84AzA6G0wSFfTYmrhdfhVbQTKHvW2Pg	2023-12-02 10:27:07.947063+00
pcunqwlb37hmqy7t2coab18skjidf8qz	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IfT:7z34rwdxHB9r4oseW14aDbaR4k_733_QKnMRYp7CVv0	2023-12-02 10:35:15.505885+00
vazix1nhivnwq6nswve1ind9ppsxz0k8	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4gtp:MC7lGNyaovYZppkWARZqb-h2LURB-vvLyFtadowAymA	2023-12-03 12:27:41.007081+00
rq884r0wdv18158nt1kzhidiff5iwtuo	.eJxVjEsOAiEQBe_C2hAQm49L956BNHQjowaSYWZlvLtOMgvdvqp6LxFxXWpcB89xInEWxmhx-F0T5ge3DdEd263L3NsyT0luitzpkNdO_Lzs7t9BxVG_ddAZSqFwtKVk0j4je6s9WQoqOyKCFAjA8ImVQ9aAnAqxsi4x2OLE-wNjMjnU:1r5lt4:GpYjBVmZ1Iv_hSOpmYqDhRXL66gvidBvugGajWTMKoM	2023-12-06 11:59:22.065628+00
zavmkg0w4gmkk4ra7823xrmblcyzdfh4	.eJxVjDEOwjAMRe-SGUWhVuKEkZ0zRK7tkAJqpaadEHenlTrA-t97_20yrUvNa9M5D2IuBsCZ0-_aEz913JE8aLxPlqdxmYfe7oo9aLO3SfR1Pdy_g0qtbjVBUY_CkIoTFiTqGBz64CAEjBuW0kXG5BQLYtRzihB8USHyMbD5fAFDUTi3:1rC2L9:_aF4uF4tU4Uhl7MPkfKuPobtRjhJ5eYjrDPBe_ECObk	2023-12-23 18:46:15.27193+00
ein6nxel9wjuz71xjo1appod1cz58uhr	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5teA:sggJeJ0N4AvvLfYgyb3virHlSzdUzZVpxq-DL3S4hec	2023-12-06 20:16:30.810819+00
bn2jlzheffdjyitz2ucs0hxinqrxlvy4	.eJxVjM0OgjAQBt-lZ0KgP2g5evcZmu12K9XaJkC9GN_dYogJt83MfPtmgJhLWs2L5uADOUNPCJGNqcTY_G1ZaGYjE5E1zEBZpx8xwVXYc32kFvBBaVPuDumWW8xpnYNtt6Td7dJes6N42dvDgwmWqa5RdNYPdNLSdQK0Q7RSn73oHUlUnbeglfeKa6-B254r4tLVdpD1skqzzxdj2ErQ:1pHeKb:EsExXdyWZd1W8O9TaxP_dTrjLDv4hRCMHcrhd-NHpwE	2023-01-31 05:16:21.313019+00
81snzeyl16mf8d8z6by66obm0n5goor7	.eJxVjkEOwiAQRe_CuiF0gFq7dO8ZyDBQiyIkbXFjvLvUNCbN7N77_2feDIlySat5-TmMwTvjnxgiG1KJsfnbsviZDUw-WcMMlnX6ERNcha0UR2qRHj5tyt0x3TKnnNY5WL5F-G4Xfs3Ox8uePQxMuEy1rU4opFYk0HZOOSHREYCVhC0IAeB7QAtjr6medPXXlhSR70CjVmfJPl9EQUqJ:1pIQjK:TK0i3Tq5ichAkXvWy_E8eer4k8o3Oslr_Wd2dgEybOw	2023-02-02 08:57:06.171752+00
554gsoww8eq9hcxnuz7t9cd9hqcga2e0	.eJxVjMsOgjAQRf-la0L64lGW7v0GMp2ZShXbhIcb478LhpiwPefc-xaAmNe09C-eYohMPT8hjqJL6zgWf7vOPIlOVCQK0cO6DD_SR9qgcuZMPeCD067oDumWS8xpmaIv96Q87FxeM_F4OdrTwQDzsK2dM7WxqK1k411rrFfkAmnNWrYUtGoMgKyVbcg7DlSj89hwVUtfAQYSny8q-UqX:1pWJIh:1TN1sOSh33gidnjZ794fmZBJIwbMWXYc5QDDKkwBOVU	2023-03-12 15:50:59.527245+00
qyf8s43zjcgas1k23lnr6eupjd86rwhi	.eJxVjMEOgyAQBf-FszEFUcFj7_0Gsi5LpaWQqLSHpv9ebEwTrzPz3psBYspxNU-avfNkDT3ABzbEHEL1t3mhmQ2sf7GKGcjr9CPG2wKFkkc6At4pbsreIF5TjSmusx_rLal3u9SXZCmc9_ZwMMEylbVUsiXXKUGd0wpPIGSreG-lkz061XHkIznrgLChxhLXBLxggaXWmtjnC1hxSwE:1qKYfV:9eEMJJHXMltBlER86VBUV0HcoZ0w93FX2Ym8Ianxstk	2023-07-29 06:22:13.627251+00
etammdwbddu6ikh7wzxaekqcw79wvoo5	.eJxVjM0OgjAQhN-lZ0JKgfJz9O4zkN3urlSxTYB6Mb67YIgJx_m-mXkrcC6msA4vnr14poGf4CfVhzRN2d-mhWfVK0sqUwOkdfyRwdMGjenOFME9OOyK7hBuMXcxrLPHfK_kh13yaySeLkf3dDDCMm7rjmvR0AhYbaHDstNFU5VSk0VnpCHGoiWUqq22SKUxyCyoLUldsi1Qfb5bF0tW:1pkoqa:hcQjpveWohSocdrMNiODnMHx-Mqym51VFcepM_LYG3M	2023-04-21 16:21:56.845659+00
6cuu3ad3why0inezvq67goludvutld8l	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IZ3:kWq61S7Up7YCMohbHfWB_TTsE4yqNbs_Hl48Xs3xq5E	2023-12-02 10:28:37.988042+00
0wzshkkhlrlh1qx28iqvh7vcwlaw2evv	.eJxVjDsOwjAQBe_iOrLibwwlPWew1us1MRhHyocGcXcSFCGlnZn33gwQh6XO_kVjTpmipyfkws51KaX522WikZ1Zd2IN87DM_Y_4HFcorTjSAPiguql4h3obOA51HnPgW8J3O_HrEKlc9vZw0MPUr2sBbVDorESK0iZHRimVTOq0kxHBOXLYKqFVZ9CgSEGiCxBU0NhZnST7fAEo5Upj:1q8scx:H5d0KoJYl8lzmqrqUoqn1QrHLLQIZAEK0CxUFSR78dw	2023-06-27 01:15:19.794405+00
ufeizyqcylzoqkhbh9d4v6uitbv3lgn6	.eJxVjMEOgyAQBf-FszGAKOqx934DWWC30lJIVHpp-u_VxjTxOjPvvRk4l0tazQvnQAG9wSeEyMZUYqz-tiw4s5H1hVXMQFmnHzHBb7AR_ZlacA9Mu_J3SLdcu5zWOdh6T-rDLvU1e4yXoz0dTLBM21pK5W0DslXkxSCgk4RSD50GNziSnBT2ArlCtEQciTeOt6CdRtsBemKfL1wMS48:1qahKr:RptJewmv5DYamS9bSLBvJpIRlq86wYJ1TNl_0P91QTQ	2023-09-11 18:51:37.231809+00
5b1e62yf4u5ekzhzdnde8lx2ckabf6er	.eJxVjEEOwiAQRe_C2pDAMERcuvcMZIYBqRpISrsy3t026UK3_73_3irSutS4jjzHSdRFAVh1-l2Z0jO3HcmD2r3r1NsyT6x3RR906FuX_Loe7l-g0qjbO_gkFrAwObEFCA0DAjkIxvjgTCYGLwFwSyYUzCSCZyxUDCfjUH2-OAg45Q:1r5z3V:sitLIAJk8uFlbB8IoC_cV9E3QFbeBgar0ibxm74Un5E	2023-12-07 02:03:01.391553+00
ilu0fmp330qxjsajty3objymhvseqvad	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IaP:vpTh83prChV0ihOfm4AoUA98cUjL2Og-fj3dsRXBAes	2023-12-02 10:30:01.74767+00
o71bowbfx67nspvg1qczzp4f5nn8dvny	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IXd:-Whq6oVsRctriu-ROVFykD5zX8f8KO5u0wa3Vbg_Bew	2023-12-02 10:27:09.235935+00
jbe6oz5s8hshj21g8pubfgkn994lq0pu	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4Ifq:eL8CFvPK0gJsfeZoa7ys1LH8to0YB11CuyRL2e6uv-E	2023-12-02 10:35:38.640152+00
j9avgzit2el5swwterx7t0pemwx2386p	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4guL:3NbbU1--p27ra3W549Pq7eBgeCr8q4kciZOzJKFBkLY	2023-12-03 12:28:13.819834+00
kayeq2spng87cb7j1r2uioxksv0j150h	.eJxVjMsOgyAUBf-FtTEgL3XZfb-BXC5QaSkkKt00_fdqY5q4nZlz3gQQS82refk5huid8U-IiYy5ptT8bV38TEYyRNIQA3WdfsREt0EuujO1gA-fd-XukG-lxZLXOdp2T9rDLu21OJ8uR3s6mGCZtrWXlgkhkXaDtb3igXvUHGiQqK1CYFIqq4IIqNnguNsyqpmTUmoFtA_k8wVH1Uo8:1r5nBD:cBBwDukcuYXDNi8T_nTJqbsUbAOeKuHdfIUEAZPSizU	2023-12-06 13:22:11.24005+00
aoxku8tjmk353ucld003tgqhizk41dbb	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1rCBs8:H2Yoj9F8mefGkJAPf3r58p1aAJo5F6C4NPdUf0Gf4mk	2023-12-24 04:56:56.284693+00
oux6zoxuiael7fgy11dxoitoe48p47zi	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5teT:0Hwcx2Y5_ak0lR6A7Z2Ax8eVvt6w2XGEhEpcQ4DD5Tw	2023-12-06 20:16:49.841027+00
360nwrva1qcw6rnp4ntuivr0chpmskdl	.eJxVjMsOwiAQRf-FtSFAeXRcuvcbyAwDUjU0Ke3K-O_apAvd3nPOfYmI21rj1vMSJxZnoY0Sp9-VMD1y2xHfsd1mmea2LhPJXZEH7fI6c35eDvfvoGKv3zqNKhSlEYhxyMWPlg0ikzPgE5NxqHQOtlCg5Kw2gKAhhKDADABeifcHQ644Bw:1pIQmb:NtCu_D3qHseGg0UEgkFZjgUvFmTDBtubtr6kf-XVPDU	2023-02-02 09:00:29.925864+00
jd346kqyjgw6vuony262tutqkomh8le9	.eJxVjMsOwiAQRf-FtSEyPOvSfb-BAMNI1UBS2pXx35WkC93ec859MR_2rfi959UvyC5MWMFOv2sM6ZHrQHgP9dZ4anVbl8iHwg_a-dwwP6-H-3dQQi_fmoBcMiHFbA0oJAUOz07IDIiKopApGwWk9GSNTCAkaReDthinoRB7fwBIBzkE:1pWNGQ:zkx-iNjY0BVIZbpTH7sQKN41EuX_yqLl_IKWz31gwEY	2023-03-12 20:04:54.407306+00
tqvkdmme0uca7cxi3tjhh4x0loksb061	.eJxVjcsOgjAQRf-la0JKhT5YuvcbmmlnkGptE6DGxPjvgiEmbM85uffNwPtc0mKfNIUhEFp6QIisTyXG6m_LTBPrmXqxilkoy_gjNuAKhe6O1IG_U9oU3iBdc-1zWqbg6i2pdzvXl4wUz3t7GBhhHrc3JYVALhw4efItSQdKoR9003EDWskWHEl0SGTkSowXHJqWkzJI2jXs8wVcBEre:1qKhbw:HHsbvn1-6kMHkbnuRBiob4xkfv40ADzGQAV2r3NCoqo	2023-07-29 15:55:08.607664+00
t4ndqr640tjsjexsz4zxtumuv0widr4v	.eJxVjMsOgjAQRf-la0KkT3Dp3m9oOp2pVGubAHVj_HfBEBO255x738x5X2pe7IumGCKhpaeLiZ1zTan52zrTxM5ME2uYdXUZf8RGXCEXpyMF5x-UN4V3l2-l9SUvU4R2S9rdzu21IKXL3h4ORjeP69oEQO0NUQeCoxTeSOAycFReAwVhjBJBYNcrKQbXKzLKcRg0oNcCMLDPF1gkSv0:1pktc9:NNEKWV_WNx6JU_vdYw7LhizY-mtn6LAv6Vy9DYIFf2c	2023-04-21 21:27:21.054458+00
hau5z13vw7h6mojwrmggo4mttw6wiaa4	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IZ4:kFXl4A3Xq99W4uitOnTLv6VqK7Z0Q5az0ZRTGbnCPpA	2023-12-02 10:28:38.281526+00
x7zvsioqopr83ajxlia3w2d3nsbounv6	.eJxVjE0OwiAYBe_CumkKhVZcuvcM5AMeFkVI-uPGeHdb05h0OzPvvRk5V5Y8mxfGGCK8wZNiYue8pFT97TJhZGfWE6uYoWUefsREv0LRiSO15B7Im_J3yrdSu5LnMdp6S-rdTvW1eKTL3h4OBpqGdQ1w4aWWEoo4NNpOW-4IQtsgfWM7WKhTK9AEST1aLkWAgu45F71ygX2-V6FKxQ:1q9Fac:QfUGSez_5Lh9A5AcUo4E5BFp2us1Lf330wA61zrKO6E	2023-06-28 01:46:26.88322+00
epm2clekd50qqkfstcc9276ds27cltqn	.eJxVjDsOwjAQBe_iGlnExmuHkp4zRM_eXRxAiZRPhbg7REoB7ZuZ9zId1qV26yxT17M5m0Tm8DtmlIcMG-E7httoyzgsU5_tptidzvY6sjwvu_t3UDHXb61E7BthuEahJQaf1QPqCIkbxy1AR4nOI1GIOLkilINEKV41tN68PzuaOSw:1qb2Y2:KZpJBSMpGfv_m5PlgZ57s5HqDngvbm1o7G6LxzJCMDs	2023-09-12 17:30:38.687799+00
qx2mei46z40t4tf6pjegqkvhzv5jvzsg	.eJxVjEEOwiAQRe_C2pDAMERcuvcMZIYBqRpISrsy3t026UK3_73_3irSutS4jjzHSdRFAVh1-l2Z0jO3HcmD2r3r1NsyT6x3RR906FuX_Loe7l-g0qjbO_gkFrAwObEFCA0DAjkIxvjgTCYGLwFwSyYUzCSCZyxUDCfjUH2-OAg45Q:1r5zPG:FXSxLQvvW_sTnYhxpPMvVPcFNtBLjtbuoaDpk2KBNfY	2023-12-07 02:25:30.63266+00
h2uh834lpxxxmscjm0lldutl6nu574yi	.eJxVjDEOwjAMRe-SGUWhVuKEkZ0zRK7tkAJqpaadEHenlTrA-t97_20yrUvNa9M5D2IuBsCZ0-_aEz913JE8aLxPlqdxmYfe7oo9aLO3SfR1Pdy_g0qtbjVBUY_CkIoTFiTqGBz64CAEjBuW0kXG5BQLYtRzihB8USHyMbD5fAFDUTi3:1r4APh:DXLd0y9x19fF27VfhENvKibHyZk6_5QwDb19wvP9a3s	2023-12-02 01:46:25.034708+00
ngrrqwj1hy9uln513vsle5dztyyuvite	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IaS:3EZrh0b1mbfRiOxMx0csRVRPx2dCxLH3rKQHDUaoadQ	2023-12-02 10:30:04.515606+00
gks2mu1o0t93wtnpntwt6lr7eew8r80u	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IXd:-Whq6oVsRctriu-ROVFykD5zX8f8KO5u0wa3Vbg_Bew	2023-12-02 10:27:09.711349+00
jd9vxw5l8c5l2q0952hairfp8243zjry	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IgL:XG0wSBIDu-8HXrjuTNBlKC5P1pl0jnNKJeJbHRxi_Xg	2023-12-02 10:36:09.461337+00
agpj0mzz4sxzl1981v0zf4qfqtnqoo7u	.eJxVjMEOwiAQRP-FsyELUhY8evcbyAKLVA1NSnsy_rvW9KC3ybw38xSB1qWGtfMcxixO4mhQHH7bSOnObUP5Ru06yTS1ZR6j3BS50y4vU-bHeXf_Dir1-lnbTNY6DWCLUwZRFx5MZOsjeKU0DN9IhAwODSZAVqhSyVrllLwVrzcN4zex:1rAl4Z:6OpmrvkcqKjk9KdaO3entW2Si3rKZRzjcHcxgvt8my4	2023-12-20 06:07:51.080175+00
dinfsqxews43yiczydd1f0cppen90fm0	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4guj:k2lIxkjyXsb1vWYn00I3OBLo2P_eobk9p6Cu-JpQzo0	2023-12-03 12:28:37.657057+00
6v1bngv502b0qezli6zd2hpg3inclt4n	.eJxVjEsOAiEQBe_C2hAQm49L956BNHQjowaSYWZlvLtOMgvdvqp6LxFxXWpcB89xInEWxmhx-F0T5ge3DdEd263L3NsyT0luitzpkNdO_Lzs7t9BxVG_ddAZSqFwtKVk0j4je6s9WQoqOyKCFAjA8ImVQ9aAnAqxsi4x2OLE-wNjMjnU:1r5nHj:AKpNHlGm-Sov88fYezclg7AZrj9OBL6nRyck3LP6EBs	2023-12-06 13:28:55.758492+00
6hcx02f49u8iu5jf4utmq7cimcm9nov6	.eJxVjMEOwiAQBf-Fc0OghLZ49O43kAV2LYqQtEUPxn-3NY1JrzPz3puB96XmxT5xihQxWHxATOyUa0rN39YZJ3Zi5sUaZqEu44_YGFaodHekDvwd86bCDfK1cF_yMkXHt4TvduaXEjCd9_ZwMMI8rmtHAoXunZOih1YRStkDmACqIyNIDQNpUuRABGOMEhpAkxtQO9kqrwT7fAFmIUrM:1rClDT:P8eOAW1wXCTIPYZdZNf60QheI9wrtbS37GXH0mTp-V8	2023-12-25 18:41:19.28426+00
4r9o6lbdigeexjtx3t0wtp006jh2j9v6	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5teY:pFZNn87me1RJG3fXFulKu5elW3PfVB9pzVqChdnEmyI	2023-12-06 20:16:54.166102+00
ladxzw618fzylqo4cw8tbc8jste8lx6d	.eJxVjLEOwjAMRP8lM4ocOymFkZ1viBw7kAJKpaadEP9OK3UA3Xbv3b1N5GUucWl5ioOas3EE5vDbJpZnrhvSB9f7aGWs8zQkuyl2p81eR82vy-7-HRRuZV37IwMFL8CpU69ArIKYSNghAGLukRPe-iBrSFnEiRfJHQYO_kTm8wUwqDiK:1pIQnu:a7cMEvfnnC8fW_3myxi-gQWB6v7hC3lQSE3Ujc2rETY	2023-02-02 09:01:50.560814+00
0kad9cfejmy501a56c2tpdffcr6zrj1b	.eJxVjMsOwiAURP-FdUMgcCl06d5vILc8LIqQtMWN8d9tTWPS3eScmXkTdK62stpXmFNMwdvwxJTJUFrO3d-2JcxkIBBIRyy2dfoRm_wGuZFnOqJ7hLIrf8dyq9TVss5ppHuFHnah1-pDvhzd08GEy7Ste_AA3HEVkbt-S9q5iEIrxTSI0TOpgUUhpdfBICrgYGSUCJ71ghtBPl8w_0l8:1pWiWw:UPLKSozHHCm941ZpUA5TZJWR1zzIDVjYUQQMD4LnEHI	2023-03-13 18:47:22.572252+00
qxnwmu7e0qn39t6c4863psenolodl32t	.eJxVjDkOwjAURO_iGlm2ifNjSnrOYP0tOIAcKUuFuDuJlALKmfdm3ibjupS8zjrlQczFBOjM6bcl5KfWHckD6320PNZlGsjuij3obG-j6Ot6uH8HBeeyraOKU2m4j85Bo-RRgu_P6kG2nIiFUuuY0PtOgFsCxpBAERqJrGw-X1aiOYE:1qKmK1:RON60KvRmdKETC148nHwV34vVwb1RIq-eJHzVqAMtdU	2023-07-29 20:56:57.469476+00
0grdn7q55namyn61nu6ei5bbcnusskzx	.eJxVjMsOgyAUBf-FtTE8BNFl9_0GAtxLpaWQqHTT9N-rjWnidmbOeRPrfal5NS-cY4gIBp82JjLmmlLzt3XBmYxEBdIQY-s6_YiJsEEu2Jk66x-YdwV3m2-l9SWvc3TtnrSHXdprAUyXoz0dTHaZtrVDUAIssI6jQq0tF95LBCEkUjdQ6ZkDKpXoRU8p6zkbgkapQqe0Hqgnny9MCEnS:1pl1MJ:1Y-QFtEBlwAtgo_LSc41DdRg9w-ax9cjOQJx9unus_Q	2023-04-22 05:43:31.495282+00
gcdll5jc45kwuza0kk32gr4wpim7y78y	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IZ4:kFXl4A3Xq99W4uitOnTLv6VqK7Z0Q5az0ZRTGbnCPpA	2023-12-02 10:28:38.541075+00
rz4qzanjwn765w5ncre40k8lf0cel2ph	.eJxVjMEOgyAQBf-FsyErKqDH3vsNZIG10lJIVHpp-u_VxjTxOjPvvRk6l0tazYvmMAbyhp4YIhtSibH627LQzAamLKuYwbJOP2KC36CQzZladA9Ku_J3TLfMXU7rHCzfE37YhV-zp3g52tPBhMu0rXuBXhM1UgggSRp8JyR0kpwGELUae2FBWz-2Sm60do1yPUoFpDW2AtjnCygUSXg:1q9IMQ:cUGsKapkajxjkNPTNUNAXrjOPu_lOvOmB_14mYlXsRM	2023-06-28 04:43:58.594011+00
ccociowuk5eszr39oov9bbeimbdoqe33	.eJxVjMEOgjAQRP-lZ9JQQFI4evcbmt3urlRrSYByMf67YIgJh7m8NzNvBd6POS1u5SlIYHL8ghBVn3KMxd_mmSfVK7uqQjnIy_AjLtAGa9OdKYJ_ctoVPSDdR-3HtEwB9V7Rh531bSSO16N7OhhgHrY1wkXQtMC-tSVuYSSDUDUiaK2RyoswMhCapurAd9YKIZamZqq9GPX5ApiUTHc:1qdirL:k2F0GmaO9Z4zpHlNvQcsyBjXnZ5MTCW-oUP-YrXo8uM	2023-09-20 03:05:39.536588+00
5adtjniwjpm1j9itbd1tfdzqfx1edom3	.eJxVjEEOwiAQRe_C2hAGChSX7j0DmYFBqoYmpV0Z765NutDtf-_9l4i4rTVunZc4ZXEWZjDi9LsSpge3HeU7ttss09zWZSK5K_KgXV7nzM_L4f4dVOz1W4NX2ltMGpVRNI4lmVCSQqDsfHHEGAJx0D5YBwUBPALmkmkoxA6seH8ANKk47w:1r61qV:VmeRweM3I2BNYKVe4gNPuG3HmM0fztkLgxDdJqPL_H8	2023-12-07 05:01:47.199128+00
7iayklffg4owmrw7mpdjvwlzhic216g0	.eJxVjDEOwjAMRe-SGUWhVuKEkZ0zRK7tkAJqpaadEHenlTrA-t97_20yrUvNa9M5D2IuBsCZ0-_aEz913JE8aLxPlqdxmYfe7oo9aLO3SfR1Pdy_g0qtbjVBUY_CkIoTFiTqGBz64CAEjBuW0kXG5BQLYtRzihB8USHyMbD5fAFDUTi3:1r4EPJ:bi0BiPGDysd8CgKbxE75UlRczUKU7X5nktwDp0yUOVE	2023-12-02 06:02:17.944559+00
2vl1cp9ld0v3a9a7b4i1jzwglxt4h6s0	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IaV:xeXpmhEFs7kmI4RLfDRxiczRr8o1QaNkc0mejEirIhM	2023-12-02 10:30:07.774683+00
yxefo6ewljw8bax6b65zm83s9tauf372	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IXg:uLpOYndJljt792GYJYPoid-hr05bPvqdvHfqFkyxN54	2023-12-02 10:27:12.642098+00
jsz9rzsb151zskf0hgh2v6gdpaaylga1	.eJxVjMEOwiAQRP-FsyELUhY8evcbyAKLVA1NSnsy_rvW9KC3ybw38xSB1qWGtfMcxixO4mhQHH7bSOnObUP5Ru06yTS1ZR6j3BS50y4vU-bHeXf_Dir1-lnbTNY6DWCLUwZRFx5MZOsjeKU0DN9IhAwODSZAVqhSyVrllLwVrzcN4zex:1rAl7E:QOQuxk_4Z6FKjc4hkcEXTF59INc6Sdf9Y7vNxAT0yag	2023-12-20 06:10:36.420696+00
oat32upowy0uqi4vgplx4gjhp2eqi474	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4gvF:xzDAlSHvVkx9e2f27T2bpqfnCKmX0Utgyiqq2h94nFw	2023-12-03 12:29:09.645912+00
tv2zz6iumdbu7x9gi0r9dekmrfdhorkc	.eJxVjEEOwiAQRe_C2pChEwq4dO8ZyAwwUjU0Ke3KeHdt0oVu_3vvv1Skba1x62WJU1ZnhXZUp9-VKT1K21G-U7vNOs1tXSbWu6IP2vV1zuV5Ody_g0q9fmsWKGAdswFHA0oxxhGFTDhKAEHvxQoKE-QQAoIlssK-WDYDJgT1_gBHkji9:1rClFR:gAlqsBfbUgxr_pKBm_IRKgnoA4hHD-2CalHeZ2352bk	2023-12-25 18:43:21.811029+00
74w0jw6lmtx4c5wh7p4h2t2v49f65i9l	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5nUX:RWhbe9nxSuMgsuTs1H4Wo9jX2o49UKG1iy5YHNUOPls	2023-12-06 13:42:09.315503+00
l54vlyy14xli6r27deul83iintglhhum	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5teZ:U6s0ec72RzAM05UQ-bBinFngyYIcCP7SXoikdorUb1w	2023-12-06 20:16:55.40926+00
5z30nwygkcva5iidfmysxpwa57rltzx3	.eJxVjE0OgyAYBe_C2hgB-XPZfc9A4AMqLYVEpZumdy82ponbmXnvjQxAqXnTL7_EEL3T_mliQlOuKXV_W1e_oAmxgDqkTd3mH9HRNYgVO1Nr4OHzrtzd5FvpoeRtibbfk_6wa38tzqfL0Z4OZrPObT0OjgiCncQSizAQBZQHrLgkIxXNEQGCSm6kNVwwKW1rMB2xBTcwxQB9vv_hSLs:1pXJkm:03SeljcChCyWEpnFZzb5CwYGJmXqVAC5onlboS6WlDE	2023-03-15 10:32:08.039484+00
01r2jqt9dr7wx94yytfp8ybk3g93ztf8	.eJxVjDsOwyAQBe9CHSHM8nPK9D4DWlgITiKQjF1FuXtsyUXSvpl5b-ZxW4vfelr8TOzKYGCX3zFgfKZ6EHpgvTceW12XOfBD4SftfGqUXrfT_Tso2MteGytQ2UFbkJGSMiDHkA0qpxUEAJFjspHAmQxOGxVGHeVOhQBNUgZiny_lCzdD:1pIU1W:1aE4XuKg4xbVwc7rKzmjxEGZ0duI1G2caWMaHEuMpl8	2023-02-02 12:28:06.82572+00
wc2gztgc6kr84lhfo5csezwgs1oprzl1	.eJxVjEEOgjAURO_StWkotP3FpXvPQOa3H0FNm1BYGe-uJCx0O--9eakB2zoNW5VlmJM6K2MbdfpdGfEheUfpjnwrOpa8LjPrXdEHrfpakjwvh_t3MKFO3zr61reBpbHkBWAr0bm-6QkMI2kk6ryBiEGQ0SJx6Im4g0tdoAhS7w9F-Tku:1qKvNR:9BVI4pwzwtUfvUok-wk2Y4hipuMNOPks37rC7PvS_eU	2023-07-30 06:37:05.319301+00
0pccqpy9qav08iijyvmcsi4zh68ibgw4	.eJxVjMEOgyAQBf-FszGACuqx934D2YVFaSkkKr00_ffWxjTxOjPvvRhYm0vazJOW4AM5Qw8IkY2pxFj9bVlpYSNTE6uYgbLNP2KC-0LZyDNFsHdKu3I3SFOubU7bErDek_qwa33NjuLlaE8HM6zzd80VKULNCVXrkYQkhw6lE5y6xmoUA3AldTNozqHHVvtWaAtc9rJT5CV7fwBVmEpN:1pl7Ve:WUngChaQi0I_Fw-PzvuXg7mMETcHT84iyOt_QHIy8jY	2023-04-22 12:17:34.05638+00
83r9ojc55p3mlw46k78csy45l8qx7lgh	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IZ4:kFXl4A3Xq99W4uitOnTLv6VqK7Z0Q5az0ZRTGbnCPpA	2023-12-02 10:28:38.798917+00
ahypa3wlnu9irc5j8h869g7m47dup9ch	.eJxVjEEOwiAURO_CuiH020Jx6d4zkM8HLIqQtMWN8e62pjHpLN-bmTdDolLzYl5-iiF6Z_wTY2LnXFNq_rbOfmJnpog1zGBdxh8x0a0QZHekFunh86bcHfOtcCp5maLlW4XvdubX4ny67N3DwYjzuK5lgHboKDgIQerByU57DahJkLVOK7Ke-jUCRAuiRyQJpND1VolTaIF9vlN_So4:1q9zgO:1vEkkr52IEwVEBEeNF-_nO2By4W-Z04K5zQy-f1uihM	2023-06-30 02:59:28.496005+00
tdung9fyj4sbhgt3jn807pyp41c1qxaa	.eJxVjUEOwiAUBe_CuiG0UApduvcM5AMfiyIkbdGF8e5a05h0OzN570XAuVLzah44xxDRG7xDTGTMNaXmb-uCMxmJepKGGKjr9CMm-i_kHTtSC-6GeVP-CvlSqCt5naOlW0J3u9Bz8ZhOe3sYmGCZtjftQAMMwUMXnO25ZZYPvQ5ciiCE0pqzoCS0XjoIiK30DEAIQM74AIq8P2v6SwU:1qdvEO:rK3rrGaAjz7NlKRXBqOMCSp_33nFa4xagzLuT33OZj4	2023-09-20 16:18:16.272474+00
cdz9besgs8hjw4jt4aia4etxucw5adfy	.eJxVjDEOwjAMRe-SGUWhVuKEkZ0zRK7tkAJqpaadEHenlTrA-t97_20yrUvNa9M5D2IuBsCZ0-_aEz913JE8aLxPlqdxmYfe7oo9aLO3SfR1Pdy_g0qtbjVBUY_CkIoTFiTqGBz64CAEjBuW0kXG5BQLYtRzihB8USHyMbD5fAFDUTi3:1r61t1:kcxpJ02036TRh7Mq02gUmkchhfP9qyIxT8c9W4NlYwM	2023-12-07 05:04:23.613115+00
k5keibgtyks9dan76sujeixiy13l98hh	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IVe:z6q-6WCkOgveVOG_CaUlTJ3Hrnh91VoglP1vY01rPpU	2023-12-02 10:25:06.766504+00
tungyihupbcvkrr5xpihbofaagdx1vvj	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IaW:OjqmuSxZ-PP1m0Csv0avECdZX-f0kPlGme58hWCNKks	2023-12-02 10:30:08.043149+00
v9s3llf4m34pde5ws08xn5bfcog8fg79	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IXi:nKKddm-SX4bxa-dvQb9T0WXoHK9lxE5sih2ZS0u7W90	2023-12-02 10:27:14.991874+00
fxqepgu4cujgw3kj546q9rxuhi7lqv1u	.eJxVjMEOwiAQRP-FsyELUhY8evcbyAKLVA1NSnsy_rvW9KC3ybw38xSB1qWGtfMcxixO4mhQHH7bSOnObUP5Ru06yTS1ZR6j3BS50y4vU-bHeXf_Dir1-lnbTNY6DWCLUwZRFx5MZOsjeKU0DN9IhAwODSZAVqhSyVrllLwVrzcN4zex:1rAl9u:pw0mzS0fV5tRmpNSL4BBI72-bIE2KLcntep2KsXU5js	2023-12-20 06:13:22.51222+00
xici1njdz8aqqkhvafzr0vjwo22bwxnm	.eJxVjDsOwjAQBe_iGln-JhtK-pzB2vXaOIAcKU4qxN2RpRTQvpl5bxHw2Es4WtrCwuIqrAVx-V0J4zPVjviB9b7KuNZ9W0h2RZ60yXnl9Lqd7t9BwVZ67cER2ThMSbHhka31OYLRxG7IhlzGPAJ6bfKU0LhIymlWAC575SOIzxdH2Tic:1r4hCx:rjLBCuhhwRcCd5O8WBm-Ek7fN5Jul8QeUstX9YquRwM	2023-12-03 12:47:27.234775+00
h2by4nxqyewwsqtv2fab41d4bd56amqt	.eJxVjEEOgyAUBe_C2hAQBXHZfc9APvCpWAqJSjdN797amCZuZ-a9FwHnSs2beeISQ0Rv8AExkTHXlJq_rSsuZCR6Jg0xULfpR0z0Xyg6caYW3B3zrvwM-VaoK3lboqV7Qg-70mvxmC5HezqYYJ2-a65Yq3pwLTDB7DAEJ3RwDLj1UgVpEbS2qFule8kDcK6Agw_edsGi5D15fwBKVUrx:1r5pKC:XJwq_gtiUfaSLJ71J3vYxkWh8CYWYQcWeiGLM7R49mg	2023-12-06 15:39:36.495538+00
83m98ebxqg7n7wd87q0cspbkmvqih8gi	.eJxVjEEOwiAUBe_CummgQAGX7j1DA5-PRRGSthgT491tTWPS7cy89yYWoNS8DE-cYojoB3zYmMgp15Sav60zTuREzIs0ZLB1GX9kiH6FXKojdRbumDflbzZfSwslL1N07Za0u53bS_GYznt7OBjtPG5rK2RHkfeOcxDaGEad4paajgmFkmnNvJIcVOgM9twJjVSGnoaVSwAgny8mzkmU:1rD2zb:fJQlRHcc1TeLp9khepG-7ktYX-KwIjyLeB2b_YEvvN0	2023-12-26 13:40:11.648268+00
8q1kzv0b2p4ahr3l6lup15pfh4emhvsl	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5tea:apGUVTmvFFJtDEo8wQc2OPC6C1BPUHsq662kqtvKzPQ	2023-12-06 20:16:56.074113+00
rtilh8b2k9yncn1ty02fzzur8785z6me	.eJxVjUEOwiAURO_y1w2RWii4dO8ZyAc-LYqQtMWN8e62pjHpLN-bzLwBnSs1L-ZFUwyRvKEnxgSXXFNq_rbONMEFxAANGKzL-CMm-hVyLY_UontQ3pS_Yx4KcyUvU7Rsq7DdzuxWPKXr3j0MjDiP25sKjksl2zU8cJInrYXURNSKnrxebS-tDoRWYMdRcHvGnrrWC0JUCj5fNPhKfA:1pXQpW:ETzXEjVzsn57wMThg7MC5yunKdNyVXHYnLgEBtUfGj0	2023-03-15 18:05:30.961269+00
jsmm1s4tgk4yf3gcvi6ud5frklkwoilx	.eJxVjDsOwjAQBe_iGlnExmuHkp4zRM_eXRxAiZRPhbg7REoB7ZuZ9zId1qV26yxT17M5m0Tm8DtmlIcMG-E7httoyzgsU5_tptidzvY6sjwvu_t3UDHXb61E7BthuEahJQaf1QPqCIkbxy1AR4nOI1GIOLkilINEKV41tN68PzuaOSw:1qKx9S:Wjitsvgb1Z_rqEg9RsaBh6EKqFakDMEwmU5qHkGdiAQ	2023-07-30 08:30:46.823292+00
oem3rcu3bopsxpudhpbvivtvea54rqta	.eJxVjMsOgjAQRf-la0L6AgpL934Dmem0toptAtSN8d8FQ0zYnnPufTOwNpe0ji83Rx8dje4JcWJDKtNU_W1Z3MwG1gZWsRHKGn5kjLRBqdSZItiHS7uiO6Rbrm1O6xyx3pP6sEt9zeSmy9GeDgIsYVubXnHBNbQohCUptTOIpFEq31hQUmltOs-V8d7wTkirCHsD1DccrURiny8pjkoe:1plAuw:vhTXisiUAvsWLQ9RgrjfjVVp8WO3b8zriJFLF8NQm3M	2023-04-22 15:55:54.556799+00
13c1cwl9p47nnlaw19pi5rty10iic7ty	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IZ5:g8XBFDEuLgRhtW5EVW7UPIylirHmbr1scG6jRXB7Mcw	2023-12-02 10:28:39.05633+00
7c5zlmkr75cfz058ge84762x12oc31zz	.eJxVjEEOgjAQRe_SNSG0WNq6dO8ZyExnkGptE6BujHcXDDFh-977_y3A-1zS0r94CkNg6vkJIYpzKjFWf1tmnsRZGBKV6KEs44_0gVaoOn2kCP7BaVN0h3TLtc9pmQLWW1Lvdq6vmThe9vZwMMI8rmsJDaHRytOgcehabE3ruXNsnWVlG2WJ8MTWSMO60142YHkwGtChNU6KzxdS00qD:1qA5X4:H86SfeK-gDEmeYdv2f4bAgyIKtc-lp5rw3EL4iR6QoY	2023-06-30 09:14:14.43387+00
tvx60p8jtg5aximaij5omf8y269fgqdv	.eJxVjMsKwjAUBf8l6xLyburSvd8QktxbG60JtI0I4r_bShG6nZlz3sTHWGpe3BOn1CcEhw-fRnLKdRybv60zTuRE7Is0xPm6DD_iEqxQCn6kwcc75k3BzedrobHkZUqBbgnd7UwvBXA87-3hYPDzsK61RaPB9kxHxhVjoWOtYUIowzEGKSEo3wG23EDXd8iZDRKEbTGgFooL8vkCLTdJrQ:1qeVu8:u4v8PGs2Xhhu2ZNkbNMBJt_DFB9VPK-3984hp8O__Yg	2023-09-22 07:27:48.680681+00
ykts51pg835aaiegg5hp8nvjgz2yeo9g	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r624N:bbvBoMxvnylr4i52PEVZAeta9wUcOmNiuvAtGyExwzg	2023-12-07 05:16:07.493215+00
5runaxrfmwpmobx8r8nko070fgrunj4v	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IW1:VrBAOmq-ebB0_OeF77IRBVqoe-qw1F8tHsZvuGzTWAE	2023-12-02 10:25:29.079185+00
q4m7twt3hzl0cg247z89mzo6j4ou3lt3	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IaZ:F6HCinwdEndWV_Nx74c9ySQnwaF1OJNAz03L3Mdg7II	2023-12-02 10:30:11.843979+00
0jdsmu72o914un96op6d9ukd3kv8z3aj	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IXj:-GyaIp6xLsjiFD_Fuh4AZGcMW5UTL1vodrJpm2ISBBE	2023-12-02 10:27:15.286157+00
80rqm2lhlgodgf2wkgfhq80epfkbj02q	.eJxVjMEOwiAQRP-FsyELUhY8evcbyAKLVA1NSnsy_rvW9KC3ybw38xSB1qWGtfMcxixO4mhQHH7bSOnObUP5Ru06yTS1ZR6j3BS50y4vU-bHeXf_Dir1-lnbTNY6DWCLUwZRFx5MZOsjeKU0DN9IhAwODSZAVqhSyVrllLwVrzcN4zex:1rAmd3:Yz299jybc2HlhQguBnoicn9Nnw4qwFYmyp7XskT-BA0	2023-12-20 07:47:33.581484+00
tf1coz3788sne70g6brmrt1yooih6ggd	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5pNs:gibQzo7tx0Gq6OIAIhucO7VtNs5Ja15ayQrZAB2Oybk	2023-12-06 15:43:24.611221+00
ewkmgvziya6jl77u2mtwiuodhtkitgjy	.eJxVjEEOwiAQRe_C2hBKB2RcuvcMZIahUjU0Ke3KeHfbpAvd_vfef6tI61Li2vIcR1EX1bugTr8rU3rmuiN5UL1POk11mUfWu6IP2vRtkvy6Hu7fQaFWttpYdkgMnVjxEjixEYYeku9gyGdHg0fKAS31NAAHGzbLMAgieu5Qfb5JOziq:1rDHNs:uUDCRkYU4ThCBflHtPaRMw72cL6nT4ZEia5cXitChH8	2023-12-27 05:02:12.39623+00
auytramvxkt04orsc2ltbvqontbv3di2	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5tea:apGUVTmvFFJtDEo8wQc2OPC6C1BPUHsq662kqtvKzPQ	2023-12-06 20:16:56.86075+00
pngpiql9n7x2zn9ifk1d1e0zxg59obb7	.eJxVjDsOwjAQBe_iGlnExmuHkp4zRM_eXRxAiZRPhbg7REoB7ZuZ9zId1qV26yxT17M5m0Tm8DtmlIcMG-E7httoyzgsU5_tptidzvY6sjwvu_t3UDHXb61E7BthuEahJQaf1QPqCIkbxy1AR4nOI1GIOLkilINEKV41tN68PzuaOSw:1pIUIM:zvlycgelWuAf5LCO5WwkaR8dBmiqbVsJKe-Zb5kGb5g	2023-02-02 12:45:30.434747+00
jedezqr78xyao6ar61ouz8tlwa067we8	.eJxVjDsOwjAQBe_iGlnExmuHkp4zRM_eXRxAiZRPhbg7REoB7ZuZ9zId1qV26yxT17M5m0Tm8DtmlIcMG-E7httoyzgsU5_tptidzvY6sjwvu_t3UDHXb61E7BthuEahJQaf1QPqCIkbxy1AR4nOI1GIOLkilINEKV41tN68PzuaOSw:1pXmUT:oV3ikGokwtI2H1uqS6ZF5rk8VC45fiLROzCOT3ppssE	2023-03-16 17:13:13.288943+00
gnzcic36h7nctttkejji8aeip1813kp1	.eJxVjEsOgzAMBe-SNUL5QYBl9z0DMrYpadNE4tNN1bs3VKgSO2tmnt8CENMW1_7Fsx89U89P8EF0cQuh-Ntt4Vl0wkRRiB62dfqR3lOGyqgzHQAfHHdFd4i3VGKK6-yHck_Kwy7lNRGHy9GeHkywTHnNmhGtHEZXV7XT1hkaQXLjlMN8mrGpK6pkixZsbhUNTIqxIZLatkaLzxdULErI:1pIkQP:BgJ41BXfQUW1m0jkOIorxqL7tRBqdMYfPY-7MMLl7us	2023-02-03 05:58:53.962608+00
cw2559yy6dmss032zzyks7zuwmqnsnc9	.eJxVjDsOwjAQBe_iGlnExmuHkp4zRM_eXRxAiZRPhbg7REoB7ZuZ9zId1qV26yxT17M5m0Tm8DtmlIcMG-E7httoyzgsU5_tptidzvY6sjwvu_t3UDHXb61E7BthuEahJQaf1QPqCIkbxy1AR4nOI1GIOLkilINEKV41tN68PzuaOSw:1qKxAC:ERclRx6wdXulGjBuTD0f8SDd6BMEiRhG6kpMvfNwaSo	2023-07-30 08:31:32.890361+00
pxqcwbibhxhj6ybk8atjfkq146xnphmu	.eJxVjMsOgyAQRf-FtSEIjKjL7vsNZBig0lJMfHTT9N-rjWni9pxz75sh0biWxb7ClGIK3oYnpsz6suZc_e06h4n1rEmsYhbXZfgRm_wGpdJn6pAeoezK37HcRk5jWabk-J7ww878OvqQL0d7OhhwHra1drV3ToQI0RBCQwqVQQRwUoH2pjZaaqE6EhLAtG0EiqYVGjpqhDCefb5G_0mj:1plVPF:7o_SiEX29v2ntYf3Zp8mEMgAGKmRuYUwyKBnKIEOguM	2023-04-23 13:48:33.404444+00
890c32b03flpmfnue1zfdi7vm47zgqnr	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IZ5:g8XBFDEuLgRhtW5EVW7UPIylirHmbr1scG6jRXB7Mcw	2023-12-02 10:28:39.615558+00
ru77cwa0tocqt9ojj5vsodcgoh2y8gu2	.eJxVjMsOgjAQRf-la0Ja6ENZuvcbmmlnKtXaJkDdGP9dMMSE7Tnn3jcD70vNi33RFEMktPSEmNiQa0rN39aZJjYwQ6xhFuoy_oiNuMJO6yN14B-UN4V3yLfS-pKXKbp2S9rdzu21IKXL3h4ORpjHde166kl5oZTQLmjhZTg7zqUQ0hiFqLhxxnEpAU6Bd0DoJamgsdfCUED2-QI8q0qJ:1qAVCQ:HdG8WClfD2L9OQQMV4JlyuE9uP5Qa8zT3nLqK7rM0vM	2023-07-01 12:38:38.963822+00
cb0lr0t4lbaxgedoubk9ai95m4bze64b	.eJxVjDkOwjAQRe_iGlneZuxQ0nMGa8YLDqBYylIh7g6RUkD733v_JSJta4vbUuY4ZnEWVg3i9LsypUeZdpTvNN26TH1a55HlrsiDLvLac3leDvfvoNHSvrUnNyQMAbVmHRSxQSIwAa2qYBCUL8jFVF8couYK1VbHOVkAnXMA8f4AEmw34A:1qeylX:yjDHIUW8mfnEXsABo29yrY2sotPdss4xXyuF8K1Kslc	2023-09-23 14:16:51.300314+00
1mr4t39lwf4qyji212jtb1djlo19wizv	.eJxVjDEOwjAMRe-SGUWhVuKEkZ0zRK7tkAJqpaadEHenlTrA-t97_20yrUvNa9M5D2IuBsCZ0-_aEz913JE8aLxPlqdxmYfe7oo9aLO3SfR1Pdy_g0qtbjVBUY_CkIoTFiTqGBz64CAEjBuW0kXG5BQLYtRzihB8USHyMbD5fAFDUTi3:1r629c:Ap81nesVi5ayL-dy6ACT5-hYUfCv4v5IDKQWtUlE0bw	2023-12-07 05:21:32.963462+00
2w9lbrcrp721ujnjkvl51j4d5ffsqwhc	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IW9:ew5cdAXsYXfFh6D9JHkU4nyZKZNfZA4AhvsYVyvcdLo	2023-12-02 10:25:37.995513+00
2mbffgimq8juolb315cpve4lc5smcp83	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4Iae:HxO02AGFW23196DuRR-K8vwx1z3LJPvTG10lsy1VLFs	2023-12-02 10:30:16.168675+00
csbu5rzk86nbn5p3r6t4bh4h1na01hg0	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IXr:f65-lSxPvdpiSqAgO3aEMvclfWA5C5G26OukwVyf3aY	2023-12-02 10:27:23.040129+00
5tcivxvuyj8pwvqneobz1fju19xncvck	.eJxVjEEOwiAQRe_C2hAGChSX7j0DmYFBqoYmpV0Z765NutDtf-_9l4i4rTVunZc4ZXEWZjDi9LsSpge3HeU7ttss09zWZSK5K_KgXV7nzM_L4f4dVOz1W4NX2ltMGpVRNI4lmVCSQqDsfHHEGAJx0D5YBwUBPALmkmkoxA6seH8ANKk47w:1rAsaM:CDpkpK4HA_CXzm_iPXXSXwDKHg6XHmCl9ljp0AN_kps	2023-12-20 14:09:10.761198+00
evggtr6r2axqcw572fqb8h2h4af7baec	.eJxVjEsOAiEQBe_C2hAQm49L956BNHQjowaSYWZlvLtOMgvdvqp6LxFxXWpcB89xInEWxmhx-F0T5ge3DdEd263L3NsyT0luitzpkNdO_Lzs7t9BxVG_ddAZSqFwtKVk0j4je6s9WQoqOyKCFAjA8ImVQ9aAnAqxsi4x2OLE-wNjMjnU:1r5srt:Fw6ZBuH450qCTYqGv-73048Ny2BecwObxV3vei3dCW0	2023-12-06 19:26:37.830156+00
cr9b1jbq46xauvmcaylhgc0p61q7juem	.eJxVjMEOgyAQBf-FszGgRdBj7_0GsrBLpaWQqPTQpv9ebUwTrzPz3puBc7mkxTxpCj4QGnpAiGxIJcbqb8tMExtY_2IVM1CW8UdMwBW2sj9SC-5OaVN4g3TNtctpmYKtt6Te7VxfMlI87-3hYIR5XNdOeukBHPRcSADdcuCd9LoTUqFFRLKNOKG1jdVK90IQ-QbQq4aQt6jY5wt-TEuS:1rDeWP:-n3o_3bML-QNq6S8GIrjI02gk9lNt6U-EknWC_rStwQ	2023-12-28 05:44:33.977892+00
v36kohw83w5eykamg9cjhd705gzdkf9b	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5ted:EsgnMkqOsy7MJGb3CAEHxP2WGbbrfqCLVbULqByuIfc	2023-12-06 20:16:59.09185+00
8i412fl4zvsonq52dpztbde7patzek4b	.eJxVjDsOwjAQBe_iGlnExmuHkp4zRM_eXRxAiZRPhbg7REoB7ZuZ9zId1qV26yxT17M5m0Tm8DtmlIcMG-E7httoyzgsU5_tptidzvY6sjwvu_t3UDHXb61E7BthuEahJQaf1QPqCIkbxy1AR4nOI1GIOLkilINEKV41tN68PzuaOSw:1pInO4:3BsyOYgrfMjzzmFoh7AcUJZcZ0QznV_kEVCpliZY--g	2023-02-03 09:08:40.190113+00
0j85f1ygkz1s5k1haerkqaxsufmhpmod	.eJxVjMsOgjAQRf-la0IobWlh6d5vIDOdQaq1TXi4Mf67YIgJ23POvW8B3uc1Lf2LpzAEpp6fEKLo0hpj8bfrzJPohMqiED2sy_gjfaANSlWfKYJ_cNoV3SHdculzWqaA5Z6Uh53LayaOl6M9HYwwj9saq8o7JsmMrRlkjdI2aFghWWLTaDtI0lq3zNzU0gGAQ2Osdc6ptqZGfL5duUp9:1pIoVN:QmLze2LwC2arL6s-vbNrWZ17NGRHFT3pRdviRzZqalg	2023-02-03 10:20:17.071845+00
tfsm5s9ibc4itemj65hcx4p5mae3nnme	.eJxVjMEOgyAQBf-FszGAIuKx936DWZal0FJMVHpp-u_VxjTxOjPvvRkgTiWv44vm6CO5kZ4QExtySan627LQzAamAqvYCGUNPzJGt0Fh9JlawAflXbk75NtU45TXOdp6T-rDLvV1cpQuR3s6CLCEbS25EbZrO-edF0ZwbQX1fQegG9144BqQpG6sIq-4QcERtHNeoW3RWinZ5wtE_0rq:1pXngG:lQ5V9DKCpk6jnH27LusH3nUgxHmbC3yHM6-mcQPEAA4	2023-03-16 18:29:28.148351+00
ec86w4kfjdpvyflt2yt9883lr2znpkpn	.eJxVjEEOwiAQAP_CuSELlKb06N03kIUFiyI1bfFi_LvWNCa9zkzmxdD7qZbVPsOcYgpkwx1TZkOpOTd_W5cws4GpB2uYxbqOP2ITfaFQ6kgd-lsom6IrlsvE_VTWOTm-JXy3Cz9PFPJpbw-DEZdxG4veCAMdGueV0dC6XiqNCkALKWI0QIC6i4DkRSCpJLbSowZFggha9v4AETJJdQ:1pIohN:wimvh7EQAU4Bi77XAZdXxAEmgVAS-xNL9uU5Cno0gZs	2023-02-03 10:32:41.168494+00
q4zdj2sixfnggcciagblig4gwxc9a2yo	.eJxVjMEOgyAQBf-FsyEqItRj7_0GsixLpaWQqDRpmv57tTFNvM7Me28GiLmkxTxpCj6QM_SAENmQSozV35aZJjYw9WIVM1CW8UdMcCtsdX-kFvBOaVPuBumaOea0TMHyLeG7nfklO4rnvT0cjDCP61oI2zWiVx69bcCh8K2sW7SyruVJyQYkCaGkJtehVSg70qJR0jtthSMA9vkCTHtKog:1qKxPp:QRLzxKyzxeNhoPWYQQljE18EJ91UwldXPrtcIKyvNyI	2023-07-30 08:47:41.800105+00
x5cu4sgxahn0k0lsrn7kwktdg0z4pb7o	.eJxVjMEOwiAQBf-Fc9NIKSAevfsNZFkWiyLEtngx_rutaUx6nZn33gwQS82zfdEYQyRv6QExsVOuKTV_Wyca2YmJJ2uYhToPP2KjXyAX_Z46wDvlVfkb5GtpseR5jK5dk3azU3spntJ5a3cHA0zDskYkCp3hmkBw6TVHYWTX9UJKTkoETpqMRmcODtTSKuLBO-14UProesM-X1RGSts:1pIohu:HgzZYi69fPuwsXQ282kuFbZKmbAav4Vd6vjvy4J9ERg	2023-02-03 10:33:14.917792+00
1txh0ztqzn8v5c19sbg3q9qn82s9sy7w	.eJxVjMsOgyAUBf-FtTFF5OWy-34DAe6lYikkKt00_fdqY5q4nZlz3sR6X2pezQvnGCKCwaeNiQy5ptT8bV1wJgMRE2mIsXUdf8RE2GDH-Jk66x-YdwWTzffS-pLXObp2T9rDLu2tAKbr0Z4ORruM25oxZ8Er2qEO1EtgQmjOQPGL7BlI6pzU3MleCc49lei3TFDHqNJaBhfI5wszv0nL:1plkDD:hJDobi2eA0tudfEP01Ns0-mha9ChlEp57P11xQjm4HY	2023-04-24 05:37:07.832241+00
1qwy91ed6sp1ubcxmguugznvt91betab	.eJxVjMsOwiAUBf-FdUP64Nmle7-BXC5gUYSkLW6M_25rGpNuZ-acNwHEUvNqXn6OIXpn_BNiImOuKTV_Wxc_k5EMM2mIgbpOP2Ki22A38DO1gA-fd-XukG-FYsnrHC3dE3rYhV6L8-lytKeDCZZpW1uU1gEPTAu0AFKCkKHXLYMQrO6lEp3STAzOKxAs9IIjdgokYgscUJDPF2ngSww:1pIouX:i1cHq2jB94Ev8AGyFjX0P8mG8G4FKV0WtDUFdk69WpE	2023-02-03 10:46:17.340405+00
myokpamiuti6tuos407wqd142oxakcht	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IZ5:g8XBFDEuLgRhtW5EVW7UPIylirHmbr1scG6jRXB7Mcw	2023-12-02 10:28:39.872542+00
1v6cy22zv6bow1gnlejt4zs1njidb52r	.eJxVjEEOgjAQAP_SMyGtpbTL0btvIEt3kSq2CaVejH9XDDHhOjOZl0DvU4lr_-QljIGp5weGWXSxzHP1tyXzIjqhs6hEj2WdfqQP9IVKt0c6oL9z3BTdMF5T7VNclzDUW1LvNteXRDyf9_YwmDBP23hkYAZ0Uis7kvYtMbbWmlYbAGcJHIEZVSPJ-AaMlqTsSWpPDuWAIN4fRj9J_w:1pIr9G:ejZexuJuVVAUk-B6JTxN3im_n4fowGh9wpRuvzt-KiI	2023-02-03 13:09:38.029965+00
u16eg989ke89xmj21xdrah7r4is24gic	.eJxVjMsOwiAURP-FddPwkAIu3fsN5AIXiyIkbXFj_Hdb05h0Nck5M_Mm4H1tZbEvnFJMGCw-IWVyLi3n7m_bjBM5ExVJRyy0ZfwRm8IK-aCO1IF_YNlUuEO51d7XskzJ9Vul3-3cX2vAfNm7h4MR5nFdA0bJJVAnNGPAhaFmDfCOaR-kM8xHQQ3qQUQFcdCcopJOUxapkyeI5PMFRL5KVQ:1qAnDf:wYTQfOGK7W0XjWgLkWohVcPk-bMKYEeeIRSvzOpAELY	2023-07-02 07:53:07.91095+00
ikaai6w7kc9adpjuk2jwna2b7myjshw3	.eJxVjMEOgjAQRP-lZ0JsFyh49O43kO3uVqrYJlC8GP9dMMSE0yTvzcxbIVFaYu5fMgUfhHt5YhjVOS7jWPztMsukzgqyKlSPSx5-pA-8Qg32SB3SQ-Km-I7xlkpKMU_BlVul3O1cXhPLeNm7h4MB52FdG9S69a5as8PGaCAQb7wlAlufuKsYLHhDDXlrLdfksGYDHlrDlUCnPl9Hnkpv:1pIrCB:hjrtORT3zDO2BuY0Dj80o2XYpHSL8KSbGmbtoKd5LgQ	2023-02-03 13:12:39.385279+00
0o7lzz21bbllrkehubh81o15gyetr5f6	.eJxVjEEOwiAUBe_CuiEFCqUu3XsG8oGPRRGStpgY491tTWPS7cy89ybgXKl5MU-cYojoDT4gJnLKNaXmb-uMEzkR_SINMVCX8UdM9CsUnB-pBXfHvCl_g3wt1JW8TNHSLaG7nemleEznvT0cjDCP61oF64Gj7HXnmGZeKgutUiAGLlFI2QvPJNPQ2oC2bzlYQDlopSEwqURHPl9LIkoT:1qf02l:H4b0vEjGiY1Wz_G7AGRJqJjVGWaLm748_GoOGJUOFEk	2023-09-23 15:38:43.750716+00
5wv7w898bwoym88uvrpbow5gi4yc338g	.eJxVjEEOgjAQRe_SNSEtQ6GwdO8ZyDAzSBXbBKgb490FQ0zYvvf-fyskiims3UtmP3jhTp7oJ9WGNE3Z36ZFZtUqSCpTHaZ1_JHO8wYNuDPtkR4SdsV3DLeYUwzr7Pt8T_LDLvk1skyXoz0djLiM27oBsGxKi-QYDRLXpUYuxTggrY11AwKXBFpbKIQa4AqLoag2ilJgrT5fR_JKeg:1pIsOu:zJlFcMETWBADuUmleT857y2eXLPX_nDCjegCdBTsNus	2023-02-03 14:29:52.157803+00
50kmug6rte58ss02y3mf7wnvvp1smwis	.eJxVjEEOwiAQRe_C2hAGChSX7j0DmYFBqoYmpV0Z765NutDtf-_9l4i4rTVunZc4ZXEWZjDi9LsSpge3HeU7ttss09zWZSK5K_KgXV7nzM_L4f4dVOz1W4NX2ltMGpVRNI4lmVCSQqDsfHHEGAJx0D5YBwUBPALmkmkoxA6seH8ANKk47w:1r62Cp:DbQ7T3T5MG-kwT3-Y2-R0w1EdD_YQpi7cBBLInO3xNk	2023-12-07 05:24:51.318786+00
y9okgraxujrwq1z4tdubtu9l0usfhuyo	.eJxVjEsOgyAUAO_C2hi-Ai677xnIA56V1kKi4qbp3Vsb08TtzGReBEIoNa9uwzkNCaPDJ6SJ9LlOU_O3dcGZ9ERspCEO6jr-iEvxC5mwZ-ohPDDvKt4h30obSl7n5Ns9aQ-7tNcScboc7WkwwjLuY8UAUVNhPAVhAbRWig9MaGYUt5bKIA3l2A2RGx-ksp52nhoTULIYOXl_ACU7SX8:1pIwBP:80aBxApxzpmgoAWXD76rOoxHfwvJ0tlU75MmFJQ8UHU	2023-02-03 18:32:11.24444+00
zddwvs1baj9kmu31xnp18aqk4pjshqf2	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IWB:H1Db5V1eOmmpHVr2rHNY9Uy2v_MBB24IdmQ00TFYbOw	2023-12-02 10:25:39.741832+00
xgv9xntvayfrvgit7dsh42a81hcmoifw	.eJxVjMEOgyAQBf-FszEiyGKPvfcbyAJrpaWQqLSHpv9ebUwTrzPz3puhc7mkxTxpCkMgb-iBIbJTKjFWf1tmmtiJiRermMGyjD9igl8hl82RWnR3SpvyN0zXXLuclinYekvq3c71JXuK5709HIw4j-vaqVa12lIjQRGileS6rm96QIuc_AAgFEcijpoGid7qHsAK7LzQ4BDY5wtgaEs3:1pJ0xz:-SwUNCQGMOq8rRAZqZMwyVl6Kx764C0j7HVfQhUDvS4	2023-02-03 23:38:39.412883+00
jcz8uuyag4yttrlsmlbu96vnhyi40646	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4Iaf:FkgawnktrejYftU7sLVOLn8mPErN-1YLXRwMykccbww	2023-12-02 10:30:17.72278+00
bbzpr255i8ueudizqiq72vsnaz15l4hw	.eJxVjEEOwiAURO_CumlAKNAu3XsG8oGPRRGSthgT491tTWPSWb43M28CzpWaF_PEKYaI3uADYiJDrik1f1tnnMhA-Is0xEBdxh8x0a-QCXakFtwd86b8DfK1tK7kZYq23Srtbuf2Ujym8949HIwwj-uaemlVz7rAPCDrO8UBOBWAUoLyWvZ0jedMBq0xWCYkCE1l4Eog4AnJ5ws6lkoL:1pJ6Em:gASg9QXoIGzgSW_IvABuzBwpl3bZ-PLH6c-GsLucgPE	2023-02-04 05:16:20.070281+00
avil7hpcjomcdfmu8p7axhs6zmselqv2	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IXr:f65-lSxPvdpiSqAgO3aEMvclfWA5C5G26OukwVyf3aY	2023-12-02 10:27:23.298857+00
shw3x92w3w0glo0any2l5t8odgop9gub	.eJxVjEsOAiEQBe_C2hAQm49L956BNHQjowaSYWZlvLtOMgvdvqp6LxFxXWpcB89xInEWxmhx-F0T5ge3DdEd263L3NsyT0luitzpkNdO_Lzs7t9BxVG_ddAZSqFwtKVk0j4je6s9WQoqOyKCFAjA8ImVQ9aAnAqxsi4x2OLE-wNjMjnU:1rB74T:WK9CcjMqzEhw3OqHtY9CaquiPh-svoP4ByOXxy9pOdk	2023-12-21 05:37:13.528186+00
yh5imawv8e2j8a310nenvatlvzzfo4xm	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5suQ:5nb82OqYAEDVinFGHnMU90SU6JIbsSRFmoCTX0jm9R4	2023-12-06 19:29:14.706953+00
qdk9oso9alarkpblu5fi7d1xqqrnwcyc	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5tej:XbGN6K-3aFmlEFmVlpDGyeny34TYAF5TUeTP4GnJM1s	2023-12-06 20:17:05.274322+00
58w6hr5xgumopz4hp2yu3lywgjmzmk7j	.eJxVjEEOgjAURO_StWkotP3FpXvPQOa3H0FNm1BYGe-uJCx0O--9eakB2zoNW5VlmJM6K2MbdfpdGfEheUfpjnwrOpa8LjPrXdEHrfpakjwvh_t3MKFO3zr61reBpbHkBWAr0bm-6QkMI2kk6ryBiEGQ0SJx6Im4g0tdoAhS7w9F-Tku:1pJ6It:CHd6eP4TEVhWksCMxe2fB0uOqrbm-NCK7aKqfl_BLRQ	2023-02-04 05:20:35.04078+00
htudtbgj1antdivo85lggsqi8owz269q	.eJxVjEEOwiAURO_CuiG0Ai1duvcM5MP_WBQhaYsb491tjTHpct6bmRcD70vNq33SHEMktPSAmNiYa0rN39aFZjYyFVnDLNR1-hIbcYOtGY7Ugb9T3hXeIF8L9yWvc3R8r_CfXfilIKXzr3s4mGCZtrUgJEOnwWnnhO4kEKlBt52WWiqvtqxAGew9mmCkEwJdR0EHgeC1hJ69P1e6SwM:1pYo0d:T7TubHF8wKPBAx2hTUtT17L2dtT00ZjG6b__o4eDQdY	2023-03-19 13:02:39.287067+00
ysvtwc6bnmgh3jzc15vwlcx4yksqeh0v	.eJxVjEEOgjAURO_StWkotP3FpXvPQOa3H0FNm1BYGe-uJCx0O--9eakB2zoNW5VlmJM6K2MbdfpdGfEheUfpjnwrOpa8LjPrXdEHrfpakjwvh_t3MKFO3zr61reBpbHkBWAr0bm-6QkMI2kk6ryBiEGQ0SJx6Im4g0tdoAhS7w9F-Tku:1qL1ly:6gvy_Z_9JQknnP-GgElZ11Qb6UGszJz8NkZ-RLvulPE	2023-07-30 13:26:50.848698+00
nqgr1alfpwo225aspggzy9bib4v4gxtc	.eJxVjDsOwjAQBe_iOrIs_5OSnjNEa--amBhHyocGcXcIipDSzsx7LwYxTltd-yfNOWXCnh6QC-vqVkrzt9tCM-uYHVnDetjW4Uf6jF8olT3TAHGkuiu8Q71NPE51nXPge8IPu_DrhFQuR3s6GGAZvmuPHqWlFLxQZHSrE2g0Gsib5EAEZ1Do6IJOslUWk5BaRdta6YMw2jr2_gBONEnw:1pllmA:lQrX_ginnbiwI3q2BmteHt_0f6nR6GUEnyKMRzZjV4Y	2023-04-24 07:17:18.618299+00
cf96y08izxoowq5ulussnr65qwyhc59v	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IZ8:xNe01iN4eeLjAOWhPISjgcxIT3EV1VSxxERLeZp0aNE	2023-12-02 10:28:42.903708+00
es0655ryon18z2hxqjoqrvi8hwt35d3p	.eJxVjMsOgyAURP-FtSFCQcRl9_0Gc-FelJZC4qObpv9ebUwTV5OcMzNvBt6XNS_9i6YYImFPT4iJdXlNqfrbdaaJdcwMrGI9rMv4I33EDcqmPVMH_kF5V3iHPBTuS16m6Phe4Yed-a0gpevRPR2MMI_bWnhrnalNE1CA0heBqKnFGlSQKmgLEsCiJEUSfVBWINhgL9JsoVVw7PMFVFRLCg:1qBT5v:kx7-HTK9M1I-EhJOG1irvVcWqOJh3afl5d1RUjD0FoE	2023-07-04 04:35:55.840089+00
2n50sx1g14xnop748ku6r456yrblcx2w	.eJxVjMsOgjAQRf-la0JKR1rK0r3fQKbTqVRrSXi40PjvgiEmbM85974FEg1LnrsnjzFE9h0_MCbR5iWl4m-XiUfRiuYlCtHhMvc_0kW_QlBwpA7pznlT_ob5OpQ05HmMrtyScrdTeRk8p_PeHg56nPp1TeQ9ABipJEhra2usZ4nM2shK08mAqxtSkrEC5AC1RimD9k6F2pFrxOcLPrdKaA:1qhsEN:kOu6wo-E4ICxcr9LvYLRyDGe9oeauh1h-EinkmfyJr0	2023-10-01 13:54:35.494813+00
kuz9gzbd17je1924p20p2hugbsf8i8vn	.eJxVjEsOAiEQBe_C2hAQm49L956BNHQjowaSYWZlvLtOMgvdvqp6LxFxXWpcB89xInEWxmhx-F0T5ge3DdEd263L3NsyT0luitzpkNdO_Lzs7t9BxVG_ddAZSqFwtKVk0j4je6s9WQoqOyKCFAjA8ImVQ9aAnAqxsi4x2OLE-wNjMjnU:1r62F9:zjDi7bGQ34aPTptxcpN27tR268hg4KHKq4wwI14HqKA	2023-12-07 05:27:15.992596+00
8yduqwalveiikh73l20mdz8g59opn992	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IWM:ATHHqYJueu4qL5Y8eoIrOrS_PNcCJyra-YXnbkvxhJ4	2023-12-02 10:25:50.378933+00
oue0dsy3wnb62m2mnknwua94i0nqfeet	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4Iag:1NB4J9py5nGLFRUdUiFgWpUoGAEEwmtXagB3gyfPuzo	2023-12-02 10:30:18.092371+00
lqre6kyxf00lq3lc88imockzd3kjzucg	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IXs:fjiTTuqDAUC1ADi3lIpAppTyGzqAsYwsaHWghpBPLEU	2023-12-02 10:27:24.34734+00
1tg1zrt70jyi3lk01v52ex6trbm6llxb	.eJxVjDsOwjAQBe_iGll21vGHkp4zROvdNQ6gRIqTCnF3iJQC2jcz76UG3NY6bE2WYWR1VuCiOv2uGekh0474jtNt1jRP6zJmvSv6oE1fZ5bn5XD_Diq2-q0lE9kUTYCQ2HUYyPbEnQQLxUsCD32fBQsWyA6DYWDjE3tKJnQ2JvX-ADyQOEk:1rBAnI:6032bm1tAGLQoe0sJCKRbSPCSp7jaj80Xds9VK5uF88	2023-12-21 09:35:44.329171+00
bc9gjlfntzrrintmt0hvs6yb1p0qurak	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5t3c:pQ7IeclQ2tb-Ml_Z6IX9nDhgs1twq-tz9UMP4imL2Jo	2023-12-06 19:38:44.246234+00
wumonuwnit4o4tms63ilnfr02omt5bc1	.eJxdjMsOgjAQRf-la9LQ0idL934DmWkHqdaS8HBj_HfBEBPdnnPufTIIYVzL0j1oSn2i2NEdUmZtWXOuvnadaWItg5pVrIN1GT6kS3GDjfmjCOFGZVfxCuUy8jCWZUrI94QfdubnMVI-He3PwQDzsK2N00pE7yWaupHWGEQLoD0RWue8QYEKZR8NoVRklUMhIvW9lpqsaIC93idZSjo:1rDeiw:eHK_dQC_UNu9MJDPnWBYUH3aCe0rAerXaFtiUOZe6cY	2023-12-28 05:57:30.000934+00
zius9k8m1hnh0bs59i2ocqgeysaj68qx	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5tek:Q9Qn2FubF_2eFxUcp4bfPRSCIj0sIFxluCDhbjUnGhY	2023-12-06 20:17:06.285403+00
fk4fxf5d8qht25rj16mwq6t654eymx7u	.eJxVjDsOwjAQRO_iGln-O6Gkzxkse3dNAsiW4qRC3B1HSgHdaN6bebMQ920Oe6M1LMiuTGrJLr9tivCkciB8xHKvHGrZ1iXxQ-EnbXyqSK_b6f4dzLHNfU2KAIxI2TvrvDJeY46CBi899Kjz4CxaMYKJprsSE6EkGBCFMqNW7PMFP-Q4yA:1pJBQQ:EuErAqSF7T4I8auR-1UzePiPNmHxEqcH_5fs85EURgs	2023-02-04 10:48:42.331008+00
qq51gj7zgvq7k3ur16g9yhatqadd77ln	.eJxVjMEOgyAQBf-FsyFSQNFj7_0GsrBrpaWQqDRpmv57tTFNvM7Me28G3ueSFvukKQyB0NIDQmR9KjFWf1tmmljP5ItVzEJZxh-xAVco1OlIHfg7pU3hDdI1c5_TMgXHt4TvduaXjBTPe3s4GGEe1zUY6CRor6XTQrXaqaZuwAgAMlqgV8bIpibfAQ5SKUTUIJQ0qm6JyDv2-QJD-0qa:1pJCyc:n2TLgIORX8nBcBjAY3-mQU3GdpwFUaH6BJ7JTVC7-Hw	2023-02-04 12:28:06.594771+00
tlqud01e1ouy5svbc8b94cofynf7ge1k	.eJxVjEEOgyAUBe_C2hCEonyX3fcMBPhQsRQSlW6a3r3amCZuZ-a9NzHOlZpX_fJzDNGj9k8TExlyTan527r4mQxETqQh2tR1_BEdcYMtwJla4x4-7wonk--FupLXOVq6J_SwC70V9Ol6tKeD0SzjtgbXI--UsOihVxAYGh4cB7iAcFLJngUAxS1jQoDsWiUBvOOt4dZyDEg-XzW2Sdk:1pZZI2:Zruo5ZYfjQSCoG9KSq9Ag7QfXDyK_8Y5kkETMgvD6qo	2023-03-21 15:31:46.392335+00
ovx7wkk2xo8efu44md1zm8k4l2zwptfj	.eJxVjMEOgjAQRP-lZ9JsKSXA0bvfQLbdrVRrmwD1oPHfBUNMTOb03sy8BDqXS1rHB8_BB6aR7xiiGFKJsfrZsvAsBqGfohIjlnX6kjHQBlWj_6lFd-O0K7piumTpclrnYOVekYdd5DkTx9PR_TuYcJm2NQL0qrZN11LvjQLsudEOiMEjsLLKogEyYLYQt8Zb5zoLulVUo6q1eH8ARb1KPw:1pJDDB:MsjOZ8YhuHd3TcXGr0zHNzHmtT0Lwx-oTGJ2x26gusQ	2023-02-04 12:43:09.411477+00
r71jzv4rp9d08mi5dtj8nmg7jxjnmni3	.eJxVjMsOwiAQRf-FddPQFwMu3fsNBJjBoghJW1xo_Hdb05h0e865982Mc7mkRT9pCj4QanqYENkplRirvy0zTezE4MUqpk1Zxh_RAVfYSjhSa9yd0qbwZtI11y6nZQq23pJ6t3N9yUjxvLeHg9HM47rmPXghqVGgOiUsCO48DAiKy7ZD1TgvEBz3rfK9t7xTsiGnrBVkQOKA7PMFN1FKUg:1qLIki:M4dFBV7bIU_oCT0a2EVdN8D-4G3DM1DRzcdSsMtIZfQ	2023-07-31 07:34:40.842504+00
oy7x2truo5vuhc7g2zces4otx8g5jhgq	.eJxVjDsOwjAQBe_iGlnExmuHkp4zRM_eXRxAiZRPhbg7REoB7ZuZ9zId1qV26yxT17M5m0Tm8DtmlIcMG-E7httoyzgsU5_tptidzvY6sjwvu_t3UDHXb61E7BthuEahJQaf1QPqCIkbxy1AR4nOI1GIOLkilINEKV41tN68PzuaOSw:1pmWmk:IKAGNqad8cfQa3D0wpOZyBwEGxYkwWVZuEpnIKR-5ak	2023-04-26 09:29:02.651622+00
twdreoop0usipsj4zkl9vpfiz523fzud	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IZC:-qI0fwwoXwjq2tIG9IAKQKRq0wIg8El7SE_lBxlpTvY	2023-12-02 10:28:46.424069+00
4j5nkloiopte8bmb2j2po2y3a75vbnt0	.eJxVjcsOwiAUBf-FddPgladL934DubwERUja4sb471rTmHQ7MznnRdC51utinmHKMQdvwgNzIafaSxn-ts9hIiciExmIwb6kHzHZfyEIvacW3T3UVfkb1msbXavLlO24JuNm5_HSfCjnrd0NJJzT-iaVpkoKBowqxyWnUosgNEUbwXGg9CgipyAODEE5ixG8AMXAB1SKI3l_APysSPg:1qCFzC:CCGBD1NJ5E3dXYkDx0L-9DLLENSCOKIRqz5DFFQ4s9A	2023-07-06 08:48:14.244676+00
nuku4faldikvzvb0qb0fgsg19l9xk2dg	.eJxVjMEOgjAQRP-lZ0JgW7Dl6N1vaLbbRaq1TYB6Mf67YIiJp0nem5mXQKJc0mqfPIcxsLf8wBDFkEqM1c-WhWcxCNOISlgs6_QlNvgNSlD_1CHdOe3K3zBdc005rXNw9V6pD7vUl-w5no_u38GEy7StSfYsgRFO1OotWXbkAIDIa98bA6haGpUjZ1gZ7VpogLtGKi0VKQTx_gAutUoc:1qiFCp:FJOKWDWVA9PnyunqX7JyIL0uVLcIvmM24wz-adgWQyE	2023-10-02 14:26:31.377789+00
70vvitt7rl8csq8l6un2ra5jkozznwev	.eJxVjEsOAiEQBe_C2hAQm49L956BNHQjowaSYWZlvLtOMgvdvqp6LxFxXWpcB89xInEWxmhx-F0T5ge3DdEd263L3NsyT0luitzpkNdO_Lzs7t9BxVG_ddAZSqFwtKVk0j4je6s9WQoqOyKCFAjA8ImVQ9aAnAqxsi4x2OLE-wNjMjnU:1r62GA:NIoUmMkl120pIYMmd4JXrAXXzzHrTOU4gVeQb1U9M1Q	2023-12-07 05:28:18.399773+00
159gdg0nuheaziu3j6cx7yo3yvsi3qwg	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IWT:_vr2Q3MYgUGFhGBwyHKANDvSwbqS2qvnePBsp2Y9H6U	2023-12-02 10:25:57.074523+00
n25zvkouqo3n7h76qgws1gdcyxf675gi	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4Iao:RprLBS2p07JhtUJ6R2CRPaBe8WgHKnWthiIeeO51a70	2023-12-02 10:30:26.233142+00
4f9b0vjl8stq6v5v1civq1d7unh7amwj	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IXs:fjiTTuqDAUC1ADi3lIpAppTyGzqAsYwsaHWghpBPLEU	2023-12-02 10:27:24.63884+00
ct2tqjzfpktf7v09inybnljcptdzjxmx	.eJxVjDsOwjAQBe_iGll21vGHkp4zROvdNQ6gRIqTCnF3iJQC2jcz76UG3NY6bE2WYWR1VuCiOv2uGekh0474jtNt1jRP6zJmvSv6oE1fZ5bn5XD_Diq2-q0lE9kUTYCQ2HUYyPbEnQQLxUsCD32fBQsWyA6DYWDjE3tKJnQ2JvX-ADyQOEk:1rBApF:E4l_4iJUofGf-9XHULliVliY11hUVQJazYgvVTF_JaM	2023-12-21 09:37:45.463049+00
x1dxxoz74mdn6grpqc5uj8uibus231zx	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5tar:6Jes5CaaU0ebWNRKVkiLdW7zRd77zrJbxBGol3z8F0w	2023-12-06 20:13:05.002032+00
dd34aj6fhiaejlnlwjf4392m4u5kefum	.eJxdjE0OgjAYBe_SNSHSWgos3XuG5vtTqrVNgLox3l0xxES3M_PeQwFRLmnxd5nCKQh7uUGIakglxupryyyTGhQ0qlIeyjJ-iA_8hqb9owh0lbQqvkA655pyWqaA9ZrUm53rY2aJh639ORhhHtc1tmCsw7ZzJKj1zrGzLEZ0ZzRgb8lKJyDa7lEzGj4hQtMTWiFh7tXzBVnpS9k:1rDlBW:Gm38nLBpA_H68spA-AVORhj6acw0p3J02HbsjRSj3jE	2023-12-28 12:51:26.041804+00
fl36lxhbkvpeeei9zksjhlzshu02flba	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5tf2:UOwUUap99zF4m42aMzwROm2W3peCBvaaVbsikMEK7w4	2023-12-06 20:17:24.350039+00
dd0a8prdnncwcq980i4xbzg1scqki5n5	.eJxVjDsOwjAQRO_iGln-O6Gkzxkse3dNAsiW4qRC3B1HSgHdaN6bebMQ920Oe6M1LMiuTGrJLr9tivCkciB8xHKvHGrZ1iXxQ-EnbXyqSK_b6f4dzLHNfU2KAIxI2TvrvDJeY46CBi899Kjz4CxaMYKJprsSE6EkGBCFMqNW7PMFP-Q4yA:1pJDFd:4-mg9drF33tjWf2XIPkUMs8y4zBQXxvuz7x_JTs31CA	2023-02-04 12:45:41.780104+00
6o68gsxn91vxuj833sk7odi123ynwmui	.eJxVjcsOgyAQRf-FtTH4AMRl9_0GMsxApVJIVLpp-u-tjWni9pyTe18MEHNJm3m6JfjgyLgHhMjGVGKs_rasbmEjEzOrmIGyTT9iAn1hy_mZWsDZpV3RHdIt15jTtgRb70l92LW-ZnLxcrSngQnWaX9D0XmhYeg71ZNCKSV1jeCgrRxICCCnpUPVNKKzGlVriXvSyje4U87eHzDpSkQ:1pZoS9:rL-nCIs6ke-Anyax-BKqms8HaeGfzrfgv9bSIrjIMwY	2023-03-22 07:43:13.709793+00
f3ffro7gfxglo3l07fv8j1e0ja2x6965	.eJxVjMsOgjAQRf-la9LQpsjg0r3f0ExnplLFNuHhxvjvgiEmbM85974VEpUlz_4lY4pJ2MsT06DOeRmG6m-XSUZ1VlCrSnlc5v5HfOIVWoAjDUgPyZviO-Zb0VTyPKagt0TvdtLXwjJc9vZw0OPUr-umgeBQYkTkjilQ5wCwscjsmGuKYqxx2DZWTF0TyamLroUgYK0xFNTnC1-yS0w:1qLNbB:K96jFct2zATji5OHiXR43n4-GpWgXsCfculpzFpcZoo	2023-07-31 12:45:09.74605+00
0v9rvr8ubarbknjah82bt4qsaanjj59n	.eJxVjMsOgjAQRf-la0IY-gKW7v2GZtoZpFpLwsON8d8FQ0zYnnPufQsMYVzz4l48xT4yOX5iTKLLa0rF364zT6ITJolCOFyX4UdcpA3W0p6px_DgvCu6Y76NZRjzMkVf7kl52Lm8jsTpcrSngwHnYVuDDtaAYoUMFqvKtCS5ht6DhRqp1qoh9qCk1I1uyAIoMr1uUVryQEF8vioqSc0:1pnZPX:acplVsCWw65j9It-ywn5IQ55bZ8U3XRq1IdoEOff0-4	2023-04-29 06:29:23.052074+00
00lio57m6v22fw29qxl1lz32zveufc8a	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IZC:-qI0fwwoXwjq2tIG9IAKQKRq0wIg8El7SE_lBxlpTvY	2023-12-02 10:28:46.710464+00
gtjywrzf5asz2i2vsxv01fb1618e846v	.eJxVjMEOgyAQBf-FsyEKGMBj7_0GsyxLpaWQqPTS9N-rjWnidWbeezNALDWv44vmGCL5kZ4QExtyTan527rQzAamI2vYCHWdfmSMfoNCt2fqAB-Ud-XvkG-FY8nrHB3fE37YhV-Lp3Q52tPBBMu0r9sWpQdPypBA3wdLIiBoK5TordUdWpDk0IAGr2DzUktlnHUBO0GGfb5r9Es5:1qCf82:T78eO-IfSrQrPpMgeMuJMyl4C9pu3kYKwtyEHyL372w	2023-07-07 11:39:02.559295+00
032mkmrkpue2cmnxmkwq838b69kk5kzw	.eJxVjMsOgjAQRf-la0I6Sl8s3fsNTZlppVrbBKgb478LhpiwPefc-2YOsdS82JefYoierH-6mFifa0rN39bZT6xnBljDrKvL-CM20grPJ3Gkg8OHz5uiu8u30mLJyxSHdkva3c7ttZBPl709HIxuHte11FKeMQTJvQk6dIZAgiRDSANXmpMIwIELJQ3vguqE0ug5BwcgnQBkny8PkklM:1qna7m:AjoGC5C8lq_m4qsS0LsELShlBkKsgXYP-LhrYg4Vxq8	2023-10-17 07:47:22.941681+00
oh2g6ozphaic1sxbwajsqint7jsyuora	.eJxVjEsOAiEQBe_C2hAQm49L956BNHQjowaSYWZlvLtOMgvdvqp6LxFxXWpcB89xInEWxmhx-F0T5ge3DdEd263L3NsyT0luitzpkNdO_Lzs7t9BxVG_ddAZSqFwtKVk0j4je6s9WQoqOyKCFAjA8ImVQ9aAnAqxsi4x2OLE-wNjMjnU:1r62wf:B65OFxWUIcTUnXdUgK0TQwSmj-kINwdVw26zl4cWWnM	2023-12-07 06:12:13.26055+00
lxeoxtc9edyl3h9fx2k70tbqsdsl142i	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IWT:_vr2Q3MYgUGFhGBwyHKANDvSwbqS2qvnePBsp2Y9H6U	2023-12-02 10:25:57.85922+00
bnmvreym08juk6isubcch66mix3iv4mk	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4Ias:3WhmKqIqwDfZuk4YwcieeMspOCzQYYpgMhfK0Tpah5Q	2023-12-02 10:30:30.270207+00
lwsl3becp9pwgrsjfk0kwyy7psprfsto	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IXs:fjiTTuqDAUC1ADi3lIpAppTyGzqAsYwsaHWghpBPLEU	2023-12-02 10:27:24.897052+00
3xp4iirq7nofdq0wmnqy6bd0ie59658j	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5tbM:xaCGHtlCLXVyE17EtgITfzJHz4wKmKprQPZVpdUshgA	2023-12-06 20:13:36.823751+00
y468h0npyfp8msdq20r7od3hqlas3pd3	.eJxVjDsOwjAQBe_iGlnExmuHkp4zRM_eXRxAiZRPhbg7REoB7ZuZ9zId1qV26yxT17M5m0Tm8DtmlIcMG-E7httoyzgsU5_tptidzvY6sjwvu_t3UDHXb61E7BthuEahJQaf1QPqCIkbxy1AR4nOI1GIOLkilINEKV41tN68PzuaOSw:1rFSYU:jP19Tcqt1DuyECdllwkhq1UwZzmjov7ZOOYzguHpC7A	2024-01-02 05:22:10.485562+00
lmffpg4nzvdzrs5vp40pzt58cg24eb89	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5tfG:qJuWCp3pZ-fyhj9RMSex67UMCEEugMVNF8IOMMqHzFo	2023-12-06 20:17:38.030259+00
3pillwdw30fu6f21sq5mna8476a99p6y	.eJxVjDsOwjAQRO_iGln-O6Gkzxkse3dNAsiW4qRC3B1HSgHdaN6bebMQ920Oe6M1LMiuTGrJLr9tivCkciB8xHKvHGrZ1iXxQ-EnbXyqSK_b6f4dzLHNfU2KAIxI2TvrvDJeY46CBi899Kjz4CxaMYKJprsSE6EkGBCFMqNW7PMFP-Q4yA:1pJEBE:xq8GQJ38Gw1ADy6StfS1jIjS0At5f6HIM7dZMQynlcE	2023-02-04 13:45:12.168975+00
9usfyhj80cqm75uz8ioi9i3i2wfnnova	.eJxVjMsOwiAUBf-FddPwKoJL934DucDFoghJW9wY_93WNCbdzpwzbwLe11YW-8IpxYTB4hNSJufScu7-ts04kTMZMumIhbaMP2JTWCGn7Egd-AeWTYU7lFvtfS3LlFy_Tfrdzv21BsyXfXsIjDCP65sxEIHr4MygmXIqyEEEUGDQgIAoQRrKgWq5Jk8IyjPEyKOgTmvNvSOfL0j8SuY:1pa7Vc:lfDcV1MknHtZCg81SDILVmbzQRkRPKUo4eVYGtzWkcY	2023-03-23 04:04:04.199856+00
13e70dmvfx06338yfyfs9lv2wl0uq2zw	.eJxVjMsOgjAQRf-la0IAqbQs3fsNzcx0Rqq1TXi4Mf67YIgJ23POvW8FRHlJs3vxGCSwd_yEEFWflhiLv10mHlWvTK0K5WCZhx9xwa-wMfZIEejBaVP-DumWS8ppHgOWW1Ludiqv2XO87O3hYIBpWNcslW21tlpL26LxHZ5QPPizRmkAoa2byhhD1hCi1Wy5rqkSEOqEwDTq8wU8Wks5:1qLUOC:WvolRG4VZphZnUVHbmb010B1nWWqxnL5VYr3H6W9OsU	2023-07-31 20:00:12.663902+00
u5cjwl36bj2ur7sdq7871wvxo0uc8tm2	.eJxVjDsOgzAQRO_iGlkYf_iU6XMGtN5dByfESIDTRLl7IEKRqEZ6b2beAhCnnNb-xXMMkannJ8RRdCmPY_G3eeFZdMI9RSF6yOvwI32kDVa6OVMP-OC0K7pDuk0Sp7TO0cu9Ig-7yOtEPF6O7ulggGXY1to4w6zAoq4U2Va3DWGALZ0PylUBjbKWykAGa1TgSlMj-zpQ22iHKD5fRYlKqw:1poUEP:q6EdkIkXPHq5zILT4fGMErMW7pbcSXZ211JC0pOozhM	2023-05-01 19:09:41.747277+00
zo5465sa5rmzorzpj01x1kgltvk85qby	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IZD:OdN_K5wqUgi8tsRlr878h2zqbOgIWMxKgtbjjw0kg4Q	2023-12-02 10:28:47.079423+00
555p8pfdy1tyjmdgtc82q3srn2pprdwl	.eJxVjU0OgyAQRu_C2hhEhNBl9z0DmWHGiqWYqHTT9O7VxjRx-9738xYQwlTy6l88xz4yeX5CTOKSS0rV35aFZ3ERdhSV8FDW4Ud8pA0q25wpQnhw3hWNkO9THaa8zhHrPVIfdqlvE3G6HtnTwADLsLW3c2i5ZXLYUyeb1ujOmZ6laUhJVMAa0TZdRyhZs0UyLjD2LmgHCrT4fAFvOkt7:1qDGU4:P1oXuNNR2evLXzSxCoUG2qsT18leJyjG9UTQ7h7I6yY	2023-07-09 03:32:16.618134+00
1nk64qu0e45m82t6gjiby36n09wk0qcf	.eJxVjEEOgyAUBe_C2hABAXHZfc9APnystBQSlW6a3r3amCZuZ-a9NwHvS82rfYU5jjGgDU-IiQy5ptT8bV3CTAZiOGmIhbpOP2IjblBwdaYO_CPkXeEd8q1QX_I6R0f3hB52odeCIV2O9nQwwTJtayalFGBAMA9958cwohHYGS0V15Kh7pTxbe-0MVJp4ZiE0HLkSuPmQZDPFwc8SSs:1qpPBH:pzpt376J4_9liFAcTJPYsS-Qbo8VVlTa7dN3EY1uN2E	2023-10-22 08:30:31.739614+00
n2ck7psz9gflhmbvdoxc79blextq47ri	.eJxVjEsOAiEQBe_C2hAQm49L956BNHQjowaSYWZlvLtOMgvdvqp6LxFxXWpcB89xInEWxmhx-F0T5ge3DdEd263L3NsyT0luitzpkNdO_Lzs7t9BxVG_ddAZSqFwtKVk0j4je6s9WQoqOyKCFAjA8ImVQ9aAnAqxsi4x2OLE-wNjMjnU:1r62zA:vV_eocmKujNHYkaOEIoSD3B7gBMC1ZIncUe6Ab2oRl8	2023-12-07 06:14:48.273947+00
cxi6igclfy0i15zlxfahrvfznwe0etvl	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IWU:MnCnI9qvQc9shAI-Y0aFcFQ20sD3x4X-QTHJJk6IiSo	2023-12-02 10:25:58.385597+00
1lg0gq3ct0dwrtky6b3q8xv2a037gmrx	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4Iav:n8xByxQgGivlysJP1bXIsyYJJ3xDWAvKFyW95_iJDFQ	2023-12-02 10:30:33.399567+00
ff2qkfo6r0h1vaj4p85et2qzwacsgx2d	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IXw:7ga_jjg7wDjVgMUy43l9W7_OehCfbERGJoDmgSQ1gKI	2023-12-02 10:27:28.258885+00
obxp4re0t82sdgs9c3t2oclnbxfom6p7	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4Kfr:haojNaZT3zf8blrpeZKxHC8E1LfYpTIGOsqDh3FjvSk	2023-12-02 12:43:47.009566+00
ttawo82n3wsk55fkrxk2bn7z58wmf4sv	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5tbd:cxd5pKMDK7eDZYjRpjHrjRTHBp3hUGJWs-oO4Gw1pk8	2023-12-06 20:13:53.449283+00
a4w4n02kfkv1g27sathwfcwo564rzm9x	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5tfG:qJuWCp3pZ-fyhj9RMSex67UMCEEugMVNF8IOMMqHzFo	2023-12-06 20:17:38.998456+00
bdhl8mu1xyrrf5j1tpnadcn5ske88b5w	.eJxVjEsOAiEQBe_C2hAQm49L956BNHQjowaSYWZlvLtOMgvdvqp6LxFxXWpcB89xInEWxmhx-F0T5ge3DdEd263L3NsyT0luitzpkNdO_Lzs7t9BxVG_ddAZSqFwtKVk0j4je6s9WQoqOyKCFAjA8ImVQ9aAnAqxsi4x2OLE-wNjMjnU:1rGIuq:AGsBcBrlDOYZnBsu4mcpaunRY0ChyNluxOQvGFo6s4Y	2024-01-04 13:16:44.744413+00
sw6cw2h37sfszgdc6u2wzkw4sz6jo0i9	.eJxVjEEOgjAURO_StWkotP3FpXvPQOa3H0FNm1BYGe-uJCx0O--9eakB2zoNW5VlmJM6K2MbdfpdGfEheUfpjnwrOpa8LjPrXdEHrfpakjwvh_t3MKFO3zr61reBpbHkBWAr0bm-6QkMI2kk6ryBiEGQ0SJx6Im4g0tdoAhS7w9F-Tku:1pJEvW:U90tg6is-NQBraICMBsPDsoGcqtJ_yEsfJF3iyh9tr0	2023-02-04 14:33:02.025832+00
elq8j3w796hka5j4y3743ymmpzdk2dnt	.eJxVjcsOgjAQRf-la9LQB6W4dO83NNPpINXaJkDdGP9dMcSE7Tkn974YIJaaV_ekOY6RgqMHxMROuabU_G1daGYnplvWMAd1nX7ExfCFQusj9YB3ypsKN8jXwrHkdY6ebwnf7cIvJVA67-1hYIJl2t6UH6TvBZreC8QOpLWkOmOtDwIH7KWxygiCoEBiQKWFpNHAoGw_hlax9wcSv0n_:1pJHRf:s1yY577uB6_lnvFTqvsohx0RBQzSLE6nev7XMaOaaZA	2023-02-04 17:14:23.56346+00
9bnq3u7swvj1c6c46th1uwa3uqrih920	.eJxVjEsOgyAUAO_C2hBE5IHL7nsG8vhVWoVEpZumd29tTBO3M5N5EXSu1LyZZ1hSTMGbMGOayJDrNDV_W9ewkIH0M2mIwbqNP2KS_0LO-JladI-Qd-XvmG-FupK3JVm6J_SwK70WH6bL0Z4GI67jPvYAWvjWWZAsgmPaq4hK8SBa1gnhQEbNreh6hn3LheXQITAtAaN0UpH3ByeWSVI:1paAFI:NmmGrbeS0QDhW4oHnk-WU2Jl4ocsWyNyAsWzwHNQ74M	2023-03-23 06:59:24.403785+00
usali8ay6qlhwllnak7nlzup5oegd7jm	.eJxVjMsOgjAQRf-la0LaUmhh6d5vINOZQaq1TXi4Mf67YIgJ23POvW8BiHlNS__iKQyBqecnhCi6tMZY_O068yQ64bQoRA_rMv5IH2iDupVn6gEfnHZFd0i3XGJOyxR8uSflYefymonj5WhPByPM475WRppKehi4rshzgwoM8sYUWUWNr5UzaC0q7WqwtmVJTjpPTjdSI4jPFyHFSes:1qLV3h:ew4qb5wsRnkT_kR4AhtdVfGEJwp9F2OC--YS1hfKrFI	2023-07-31 20:43:05.876871+00
pxmyux9k6yuf833oud5t9k3ijzpyuosl	.eJxVjMEOwiAQBf-Fc9NQsBQ8evcbCLsLFkVI2uLF-O-2pjHpdWbeezOHWGpe7MtPMURP1j9dTOyca0rN39bZT-zMVGYNs64u44_YSCsU0hwpOHz4vCm6u3wrLZa8TBHaLWl3O7fXQj5d9vZwMLp5XNeGSCHvedBAUhlQDmQnTwMaoQFlZwYQmhC5N1oET0ERyF6TMxKIc2KfL1e3Swg:1pohoc:T0xTG-Kl3H7q6hEKsgp6H4Gmnv3P7-HkL9F0XomIWvM	2023-05-02 09:39:58.550834+00
anmlnm0pra4qq7mws7ouvdvd66yumxem	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IZJ:XAsFxSZRLpY0ef8Zs7X8e1NEF23P06tiaytIj15SCXk	2023-12-02 10:28:53.103294+00
4atnbsl16faey0sq464j1khly20ywve4	.eJxVjMsOgjAQRf-la0JoB1rK0r3fQKbTQSq1TXi4Mf67YogJ23POvS-BRHlLa__kOQyBfc8PDFF0aYux-Ntt4Vl0wkyiED1u6_gjffBfqIw6U4c0cdqVv2O65ZJyWufgyj0pD7uU1-w5Xo72dDDiMn7XIMGwHaiqJMhB6tYbaBVWUAOAbgmcl0rWTlvwtap1Y5pKeSubliwTo3h_AAYFSOI:1qDGUK:JF6pQ-DYZ5Ay1QPGDdDntbF-EEvEb1RaNQzsx-okyOU	2023-07-09 03:32:32.479069+00
efhdgfp927s6csysgyen8c9gv9s049yz	.eJxVjMsOgyAUBf-FtTG8RHTZfb-BXOBSaSkkKt00_fdqY5q4nZlz3gScKzWv5oVzDBG9wSfERMZcU2r-ti44k5EMgjTEQF2nHzHRb1Dw_kwtuAfmXfk75FtpXcnrHG27J-1hl_ZaPKbL0Z4OJlimbd1bSQGY9oo5y2mHzmuvndKDBg5dF1RAxVFYwSyVEtEpECwILRkA9ZR8vjG8Sn0:1qpYOC:xakI7xhUKwf2u9iAhXVDIc9YT6_75KT44qQ7SEqJUu4	2023-10-22 18:20:28.207514+00
wbuwx9bz6runbw9mru5p5bg0hptwrvzi	.eJxVjEsOAiEQBe_C2hAQm49L956BNHQjowaSYWZlvLtOMgvdvqp6LxFxXWpcB89xInEWxmhx-F0T5ge3DdEd263L3NsyT0luitzpkNdO_Lzs7t9BxVG_ddAZSqFwtKVk0j4je6s9WQoqOyKCFAjA8ImVQ9aAnAqxsi4x2OLE-wNjMjnU:1r62zp:Vqx9KrrZLw5e_B3Mo1WnK5XPoh9Ys-ezleb3X8obCNU	2023-12-07 06:15:29.327952+00
m2o9y6ugeb82xvh60nnqazxxt31rmknl	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IWX:5_sscD9zkBBi7vgu8-HbkOco6dX-Nn-H7k6AmhkOY7s	2023-12-02 10:26:01.163481+00
xqaqf3mk2tac4u0evn6xquhmdm6j3qmo	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4Ib1:C2_wWIt1KyqlfkNIusHoEcLoyH2Kq4Yb9q6ALL3R6wk	2023-12-02 10:30:39.386823+00
ddwgp2vjir0mxdfw93fxddobnmo3ozt1	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IXx:cAWzWEWnMtJDEyxHxM51uvoBm6L8zuH6wkCoS_yuZ1w	2023-12-02 10:27:29.570524+00
uroq9yb13ddudcecfcscuklz2dywje7c	.eJxVjUEOwiAQRe_CummKFSgu3XsGMswMFkVI2uLGeHetaUy6fe_l_5cAxFLz4p48xRCZHD8gJnHKNaXmb-vMkzgJa0QjHNRl_BEX6Qv7Xu6pB7xzXhXdIF9LiyUvU_TtmrSbndtLIU7nrd0NjDCP65tEFQLZgw4BSQ4IPGg5kCbboSEi5S0p1fOROwMsFbAPxJ02npUORrw_VgFLow:1r4PMn:3l0Uu5uoJsYqUqmiFWmdQSSaHS5GFVnGqbWXufCy9ZI	2023-12-02 17:44:25.342962+00
o0bkhcxgp8o5ne074bgh9dphxlepmi8u	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5tbh:6W3z7OX1PBlZ4BFOzoOzf4eyILxnqc-rQ0BRBuO5Z_s	2023-12-06 20:13:57.843735+00
ocs1wswbmzpsx5uomyb7a31fwf2c1pld	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5tfS:GrDrHpVoPDOIXMrDh6UgAj8d7wXi5y4g5YdpS-0TVPA	2023-12-06 20:17:50.072241+00
0e952rl8hh0aimcuz2t0ops545pppg8o	.eJxVjEEOwiAQRe_C2pDAMERcuvcMZIYBqRpISrsy3t026UK3_73_3irSutS4jjzHSdRFAVh1-l2Z0jO3HcmD2r3r1NsyT6x3RR906FuX_Loe7l-g0qjbO_gkFrAwObEFCA0DAjkIxvjgTCYGLwFwSyYUzCSCZyxUDCfjUH2-OAg45Q:1rGUof:B1b5vT67gqcAn2JW51X49A_GXjGYY6P0jn3uiOvuBa4	2024-01-05 01:59:09.660364+00
v6lee5f9qapqhrgy2uwluxq3mgni9b23	.eJxVjEsOwjAMRO-SNYqI3dYNS_acIXLshBRQKvWzQtydVuoCViPNezNvE3hdSljnNIVBzcU4JHP6bSPLM9Ud6YPrfbQy1mUaot0Ve9DZ3kZNr-vh_h0Unsu2Bnauz7HZ0nMHDgVThkwiSO1ZfaNImEE6yUSkrURuFTBjD9ok9ObzBS88OGk:1pJHpH:WM3JgyC9UwCS3kLqdXD_SDJL-KKylq5Q_G7mJNuaeLw	2023-02-04 17:38:47.504704+00
ade41md6lulwfsnwe12zqus1cltsicu9	.eJxVjcsOgjAQRf-la0IqhT5Yuvcbmpl2KtXaJkDdGP9dMcSE7Tkn974YOFdqXu2T5hgieUsPiImNuabU_G1daGYjGzJrmIW6Tj9io__CjosjRXB3ypvyN8jX0rqS1zliuyXtbpf2Ujyl894eBiZYpu1NDl4q5U9cgCQIvSOBHDVKIwx60tSD6eXAlUfXoTMEUrsAnUQZlAb2_gBUrEs3:1paAbr:MLkqeBiCzqiL_qkaumGxjh7eXfvLatgO9z10kBVpMXo	2023-03-23 07:22:43.068471+00
xnilvglcjkkuzpk5vn222eul3pba1es8	.eJxVjMsOgjAQRf-la0LoC1qX7v2GZtoZpVrbBKgb478LhpiwPefc-2YQQql5cS-a4jUSOnpCTOyUa0rN39aZJnZiRrKGOajL-CMu4gqF5UfqITwobwrvkG-lDSUvU_TtlrS7ndtLQUrnvT0cjDCP63owUlAQvQYfpJEDl8oPXluLKDwJwICd4KvSnPdkO6O0UF5KJcBgb4l9vg8YSXE:1qLWGb:pE0RjRo-iPICAzpx27Hen0xPaCWe0R-Zgzr_Xrl2G-8	2023-07-31 22:00:29.013049+00
2bywh63k6mmxfi7mby3trusdk77pu55h	.eJxVjMsOwiAUBf-FddNQ3nTp3m9oLhewKELShxvjv9uaxqTbmTnnTQCxrmUZXmFKMQU_hCekTPqy5tz87TqHifREVdKQAdZl_JEh-Q0yQc_UAT5C2ZW_Q7nVFmtZpuTaPWkPO7fX6kO-HO3pYIR53NYRJGiFynDkWlHqKDPa2C46KkB2XHBrWNBOKMmNCIxrlAptRCeBWqvJ5wsc3Ukt:1ppRgM:UGt8tdccW6DP2DMOiLkcDzsy7Lxr97j8l7yJWQnMXDw	2023-05-04 10:38:30.753835+00
xfz9zhewibkysm3btv8bgsvzwisbeh9x	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IZK:qA7bc8gxPo5fvnDO4GPxBxagBSsSzjfCGzjYdVFmX9w	2023-12-02 10:28:54.540154+00
aw7aqsw90wyym7k4lcaj17yutop667fx	.eJxVjDsOwjAQBe_iOrIcf2NKes4QrdcbYjC2lA8N4u4QFCGlnZn3XgwQ61qW_klTGhLFnh6QMjuVNefmb9eZJnZiLrOG9bAu44_0KX6hdOpIA-CdyqbiDcq1cqxlmVLgW8J3O_NLjZTPe3s4GGEet7XSQlgIUXkhpTXOdjCQUcppaIlar6y3Hr00WnYKldECtcHgBYXO4sDeHxmGSVY:1qDgwO:59M6Tbsex4SnUx_Kza5XzkSN0_mH-Oc1tg02Ea5v20Y	2023-07-10 07:47:16.626842+00
xpwe7ugwltag1yzrx7k4zhglfnkidn58	.eJxVjEEOgyAUBe_C2hjgC6jL7nsGAh-otBQSlW6a3r3amCZuZ-a9NzGIpeZVv_wcQ_RO-6eJiYy5ptT8bV38TEYydKQh2tR1-hEd3QaB92dqDT583pW7m3wrLZa8ztG2e9Iedmmvxfl0OdrTwWSWaVszUNIFagxX0voAwCxVzipBe0AAoIIzhnwAr1CG0A2dskCdsIJylD2SzxcLi0ll:1qtXNn:DLtoUHQlFhemcJAgH-c_Bz5fvdWVct7DY7qpo2D_4M4	2023-11-02 18:04:31.88888+00
6h2jm2whqnwbvizqnzdp97ad1425y1qh	.eJxVjEsOAiEQBe_C2hAQm49L956BNHQjowaSYWZlvLtOMgvdvqp6LxFxXWpcB89xInEWxmhx-F0T5ge3DdEd263L3NsyT0luitzpkNdO_Lzs7t9BxVG_ddAZSqFwtKVk0j4je6s9WQoqOyKCFAjA8ImVQ9aAnAqxsi4x2OLE-wNjMjnU:1r63E3:pc-bdxKnYC_BwrRJVXxIdOoUpAvaA5QpcBEEO2o-sJA	2023-12-07 06:30:11.878771+00
i1xcd26ndsybpvewcbb23x39cntuuq8m	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IWZ:3SrPz1wDsu81J4NG185y1HVhDW_ffwA_3N1xp5Jtx2g	2023-12-02 10:26:03.342449+00
ybe3i66si13frowrqcgswghdksw17u63	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4Ib1:C2_wWIt1KyqlfkNIusHoEcLoyH2Kq4Yb9q6ALL3R6wk	2023-12-02 10:30:39.747224+00
ba5fayul72a5pyubqrt6qut09sofhodv	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IXy:MyuXr-TzvgHNdnee5t4hsvqytiJD-QUHc4iiHTwuQq0	2023-12-02 10:27:30.786026+00
fde7lbexjfwstwklr532po0hkew4dyax	.eJxVjUEOgyAQRe_C2pDgMEZcdt8zmIGBSkshUemm6d2rjWni9r2f99-CnCs1r-PLzzFEz6N_UkxiyDWl5m_r4mcxCNOLRoxU1-lHxsgbBGjP1JJ7-LwrvlO-FelKXudo5T6Rh13ktbBPl2N7Cky0TPtb57gFDJY0twEIlQUE0mCU6oxWnix0bAC3pENGT8zYY6CgrFMaxecLK4ZKtQ:1r4PiI:VXxe43y8PhsFtCiAB0DgFwTfq0sZBhbr8bST3PIuASc	2023-12-02 18:06:38.874214+00
120v2742yqzzgq1rtzy6vmec6soam5sz	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5tbq:iy9pdsG9Kne7vyGaEx0DGYfW5i2v8FEDU0pkmSGUz4o	2023-12-06 20:14:06.305478+00
p74pm23itqetx7b5fr8gnotdvoh7agc9	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5tfS:GrDrHpVoPDOIXMrDh6UgAj8d7wXi5y4g5YdpS-0TVPA	2023-12-06 20:17:50.334234+00
qh92fylg6uxw1yvlvws7k7qzvlczuj1p	.eJxVjDsOwjAQBe_iGlnExmuHkp4zRM_eXRxAiZRPhbg7REoB7ZuZ9zId1qV26yxT17M5m0Tm8DtmlIcMG-E7httoyzgsU5_tptidzvY6sjwvu_t3UDHXb61E7BthuEahJQaf1QPqCIkbxy1AR4nOI1GIOLkilINEKV41tN68PzuaOSw:1rGVtR:N7fjNThKAz5RQkam7rRl-U8OW9YSa9cTOh2KwqgWt_8	2024-01-05 03:08:09.062543+00
1dvfgdw4oqt3uu5il2tqi6vngoju1c89	.eJxVjM0OwiAQhN-FsyGs0AU8evcZmqW7SNVA0p-T8d1tkx50jvN9M2_V07qUfp1l6kdWFwUO1Om3TTQ8pe6IH1TvTQ-tLtOY9K7og8761lhe18P9Oyg0l21tGJOP0GVgEoidt0TWOBJE8hwwmi1sAXMIkhM4JBcMZuudkJxFfb4feDgB:1pJSIw:KyMr3YEK2EgWdgG5FdkwGs1xRFemPk7RSjGdSjQUALI	2023-02-05 04:50:06.802551+00
rx8jl77xcsd9qit73qnhartb9kkfnjmr	.eJxVjEEOwiAQRe_CuiGlHSy6dO8ZyDADFkVI2uLGeHetaUy6fe_9_xJIVGpe7NNPMUTP1j8wJnHKNaXmb-vsJ3ESoEQjLNZl_BEb-QsV6D11SHefV8U3zNciqeRlik6uidzsLC-FfTpv7e5gxHlc1xDYKQM6dI6oNQN1wMBD79oetaPOBEMQ8KB7VgE5HJUhbdSgAjgmFO8PO9lLFw:1pJc5U:O1aCTM-P-63MvT_c4DuNagnZuJqbqCxDHr1EAmZyqXc	2023-02-05 15:16:52.924767+00
r7um87q7uy4v5d6zraiemc8lyxcv1odd	.eJxVjkEOgyAURO_C2hhAUXHZfc9APp9PpaWQqHTT9O7VxjRx-97MZN4MEHNJq3nRHHwgZ-gJIbIxlRirvy0LzWxkKrOKGSjr9CMmuA1K3p6pBXxQ2pW7Q7rlGnNa52DrPVIfdqmv2VG8HNnTwATLtLdt0ytFIMlCI0H3ILhH7RohgRC0aLuObw-dEjD4njtFPViUqAf01mn2-QJpMEun:1paDc4:xvLAWqOhx4uFLuo_87pV9qXs-O-NGGmZgKzD0iOq3Jo	2023-03-23 10:35:08.07759+00
5p8kqi5wnxcfrc3b9wg47w6jv0kfxtvq	.eJxVjMsOgjAQRf-la9L0RRtYuvcbyHQ6SLW2CVA3xn8XDDFhe865980AsdS8Di-a4xgpDPSEmFifa0rN39aFZtYzo1jDBqjr9CNDDBuUxp6pB3xQ3lW4Q74VjiWvc_R8T_hhF34tgdLlaE8HEyzTttZBWdUKgXI0jjojpe20JOOEtVJi61sNzo-O0DojxFZKACXAoNKohGGfL9_uSH4:1pJeXa:jI47r4CTHU9BDAMzq5OH4m0I7jxTh3kxgGl7Zi6tlvs	2023-02-05 17:54:02.726755+00
48rchg538ezn5261b405yul5dihlps9b	.eJxVjcsOgyAUBf-FtSHIQ8Rl9_0GAtxrpaWQqHTT9N-rjWnidmZyzpu4EErNq33hHMeIYPHpYiJDrik1f1sXnMlAekkaYl1dpx-xETbIDT9T78ID867g7vKt0FDyOkdP94QedqHXApguR3samNwy7W-dglaEvh2Z1FxoryCoTjAtELxiCiWHnikj5VYyI4RvfeDMGy28MAbI5wvwEki8:1qLd6P:XVx9GoVL2GY5klspUmjpTGe9I_x9vIEYCK1XIWnCkOs	2023-08-01 05:18:25.616346+00
38rrrtcw3bkihxdhk01bkp994u30se2j	.eJxVjMEOwiAQBf-Fc9MshQJ69O43EMouFkVI2uLF-O-2pjHpdWbeezPnfal5sS-aYoiElp4uJnbONaXmb-tMEzszKVjDrKvL-CM24gq51Ec6OP-gvCm8u3wrrS95meLQbkm727m9FqR02dvDwejmcV0HRQRgDICQRgmuDIrOADoF0CN2mkRQioT3gSOeDGiJ0IHUWvcoes4-X_XqSOE:1pKGsc:sB0rqJIxszqUNBmhuMnEWHZQ2A_cPFasyoV0RR9Lg9A	2023-02-07 10:50:18.96118+00
suil09qdg9bh1ozkbrnlbyuei7ld20xe	.eJxVjMsOwiAUBf-FddMAll7o0r3fQC4viyKYtrgx_rutaUy6nZlz3gStLTUv-uWnGKJ32j8wJjLkmlLzt3X2ExlI_yQN0ViX8Ud0dCvkHTtSg_bu86bcDfO1tLbkZYqm3ZJ2t3N7Kc6n894eDkacx3VthPASTpIhtZQGI6DruXBBITAIVkKQXFKhAgMplOmU4oYqAKeAU8MY-XwBJtRJDw:1pqAmQ:_Fqmdg0Gv6F8HVmC5HvrUvVxR2Losk3XhdwStMqeBp8	2023-05-06 10:47:46.817371+00
jidfe7gwpr7rqd9eysebkkg2ipatpx4l	.eJxVjMsOgyAQRf-FtTEODAFddt9vIMyAldZC4qObpv9ebUwTt-ece9_CM5c1L-4Vp9SnGFx8-jSKLq_jWP3tOsdJdAJRVML5dRl-xKWwQUB7puT5EfOuwt3nW6m55GVKVO9Jfdi5vpYQx8vRng4GPw_b2jasDTeEiqWS2CoMrQaAYKwxIANrbhA4IrbQAFhtNRkiAlSSuJfi8wXmNkjK:1pKdsx:Qoyqt8L-OIyYiI9CCUlgkIDg7jNstJXBLkvKMIgFx9E	2023-02-08 11:24:11.692316+00
bwfcmpls8xnq9bub1r7fre2dyzli4uzh	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IZQ:Xww4ZYrqz5nggAmb4DW-cHjO_kr1A3e7euI4mca_UAg	2023-12-02 10:29:00.49789+00
glb72mnnobplujy9930xazpq88n5pr0x	.eJxVjMsOwiAQRf-FdUOKpeB06d5vIMMwWLRC0ocb47_bmsak23POvW-BRGXJs3vxmGLi4PiJaRBdXoah-ttl4lF0QreiEg6Xuf8Rl8IKlYYj9UgPzpsKd8y3IqnkeUxebonc7SSvJfBw2dvDQY9Tv65PypoA58ioGm1tVDVF21jfotKIpLn1BDVENrr2oAxQBGODsUzQAIL4fAEds0oo:1pLemd:WSdwBQgoHut_TcOTF0p2B6T2e1OncyXI4dt1tasxcP0	2023-02-11 06:33:51.340111+00
zzznu89apuj921aevrdyccq5qli1lfs5	.eJxVjDsOwjAQBe_iGlmO119K-pzBWq83OIBsKZ8KcXcUKQW0b2beWyTct5r2lZc0F3EV2oO4_K4Z6cntQOWB7d4l9bYtc5aHIk-6yrEXft1O9--g4lqPGoxSDnOBqLR21ruAE1sAb3BgHiK46CJFbY0OQGCNImMpR8U5OJrE5wsD3DdU:1qDgye:A3FWilkuSnuibFq5lR7Hm8l1Dmn6WfMfCQu9XbIW1Wk	2023-07-10 07:49:36.435483+00
tru9zt13m1fuq0b1d865yrmoyaad05k7	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IWe:WU0J3zUD5roXpgyrOYc5pBtTtRR75LFWgfIZxkcS9uc	2023-12-02 10:26:08.021859+00
1cdzh23tbwqbsn9t848iu9sv5qorny9y	.eJxVjMEOwiAQBf-Fc9NUWAQ8evcbCLtQi0VI2uLF-O-2pjHpdWbeezNHVGpe7CtMsY_B2_B0MbFLrik1f1vnMLELMyNrmHV1GX7ERr9CAXCk6GgMeVP-4fK9tFTyMkVst6Td7dzeig_pureHg8HNw7qWOhjqAZTqjFNnCkCohQctJCr0KLtOcOJcoXaEwvQatDIkOMiT9yjY5wtB3Uod:1r63hC:QVmAwh33PJ0QcEWjxoBFC5XP4uRvSOrnuBW1CW3o2UI	2023-12-07 07:00:18.796579+00
q9c8h83jgdlczz0czcfv154ithzhf4kx	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IXz:ZFgFmU7V3LDZyTCVPN2h4U55x7IIZe0zIQN5atg_Wtc	2023-12-02 10:27:31.350088+00
7iqhpxjulit2mz8c00v1kd208db10zj6	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4Ib4:1Lk-XCQICwuKcwo1yR7qctCPwKHdIZR_njzWNlxxJR0	2023-12-02 10:30:42.795042+00
qwshowlm3xvtd6jztbucps3li0j2h1zq	.eJxVjEEOwiAQRe_C2pDAMERcuvcMZIYBqRpISrsy3t026UK3_73_3irSutS4jjzHSdRFAVh1-l2Z0jO3HcmD2r3r1NsyT6x3RR906FuX_Loe7l-g0qjbO_gkFrAwObEFCA0DAjkIxvjgTCYGLwFwSyYUzCSCZyxUDCfjUH2-OAg45Q:1r4PlG:REgVtoVdHpu2Fxoy7edjDNYlGMViwizjuMxS6VwLudM	2023-12-02 18:09:42.349405+00
rycuquj79re1wbgslhd9lwfsj18xebtp	.eJxVjDEOwjAMRe-SGUWhVuKEkZ0zRK7tkAJqpaadEHenlTrA-t97_20yrUvNa9M5D2IuBsCZ0-_aEz913JE8aLxPlqdxmYfe7oo9aLO3SfR1Pdy_g0qtbjVBUY_CkIoTFiTqGBz64CAEjBuW0kXG5BQLYtRzihB8USHyMbD5fAFDUTi3:1rBFPo:36GG7t0chJVqNATRw53T26DZUHshNJ7GqQZajfJfs38	2023-12-21 14:31:48.422241+00
avxqt4sixgphyvihyh76y0enogvx5n0g	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5tcC:B9FnDsCHduS-xkuaGssPNf92HKJHJDqZSiP_fWW-kjA	2023-12-06 20:14:28.371989+00
kmwf4lbzgkbfghrysrloyse0nmxguv9b	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5tfY:N96ym3B58IiQHj4LcbnexV7GN_2EcIhxyDjkSyEWA1I	2023-12-06 20:17:56.69871+00
jwwn1rewx7ormtax4l5sjdace3lx9erw	.eJxVjEsOAiEQBe_C2hAQm49L956BNHQjowaSYWZlvLtOMgvdvqp6LxFxXWpcB89xInEWxmhx-F0T5ge3DdEd263L3NsyT0luitzpkNdO_Lzs7t9BxVG_ddAZSqFwtKVk0j4je6s9WQoqOyKCFAjA8ImVQ9aAnAqxsi4x2OLE-wNjMjnU:1rGVtl:cGLHr5WcktItsRj3bfdlmFp8DEIIhUJLDeU0dlBzFZQ	2024-01-05 03:08:29.327585+00
hyyfiz4eg578efs6cpz0uzgz4agftb5b	.eJxVjDsOwjAQBe_iGlnExmuHkp4zRM_eXRxAiZRPhbg7REoB7ZuZ9zId1qV26yxT17M5m0Tm8DtmlIcMG-E7httoyzgsU5_tptidzvY6sjwvu_t3UDHXb61E7BthuEahJQaf1QPqCIkbxy1AR4nOI1GIOLkilINEKV41tN68PzuaOSw:1pNFUD:TgnBhCQ63qeih5JFi2i0HTI_iQBbCE960kqXT7encQQ	2023-02-15 15:57:25.794553+00
dmtilosuuve54er7wr8vli071y3ajr9j	.eJxVjMsOgjAQRf-la0KmD6h16d5vaKadQarYJjzcGP9dMMSE7Tnn3rfAGMuSZ__iMXWJyfMT0yDOeRmG6m-XiUdxFqYVlfC4zP2P-EQrlA0cacD44LwpumO-lTqWPI8p1FtS73aqr4V4uOzt4aDHqV_XjQWpWmmCBQPUhoiApC3okyFFjVQuaCB27IhbiI3V3Fkjg9LIAZ0Uny_41Emy:1pNK6k:hol2KdVYUDpJF1KPda0KkybxEFysbL04qDT4wCaiy-k	2023-02-15 20:53:30.221847+00
62ess7itff0ci802ghqlilfnfvoo9x1u	.eJxVjDkOwjAUBe_iOrK8L5T0nCHy8k0MxkZZaBB3J0ERUtqZee-NXAhtqXP_gjGnDLGHh8sFnepSSve3ywQjOiH5RB3q3TIPP9LnuEJG5JF6F-5QNxVvrl4bDq3OY_Z4S_BuJ3xpEcp5bw8Hg5uGdQ1KWyMESYIz8FIyTrXhNgLVTFMuudIRAuFEWCqVVNYL8BaMJckbKhP6fAEF20ja:1pabp5:KJ-ntDy78DX5HJBRa5KKIVjXJhQFXgo86Wv7--SjQxQ	2023-03-24 12:26:11.041513+00
y9k2qoemnwx3avb85z4hjnyhtp3hn4ic	.eJxVjDsOwjAQRO_iGln-O6Gkzxkse3dNAsiW4qRC3B1HSgHdaN6bebMQ920Oe6M1LMiuTGrJLr9tivCkciB8xHKvHGrZ1iXxQ-EnbXyqSK_b6f4dzLHNfU2KAIxI2TvrvDJeY46CBi899Kjz4CxaMYKJprsSE6EkGBCFMqNW7PMFP-Q4yA:1qM1Op:FaRrgw8RoMpWm3jNjXN3WNaS-C6tjbjsqMoYPExHnDw	2023-08-02 07:15:03.407624+00
d5egfym0fm3kt3m1q5hww4h9a56eyeh2	.eJxVjMsOgjAUBf-la9O0hfZSl-79BnJfFdRAQmFl_HclYaHbMzPnZXrc1qHfqi79KOZsfAZz-l0J-aHTjuSO0222PE_rMpLdFXvQaq-z6PNyuH8HA9bhWweXPaU2SZHis3dAXrsuIUIDTUEHyBqgoagluszeMYJIiUwtE4Vg3h8zcTju:1ps9J1:W82TyZqWHddBvHsj6OA4uFE50pXo2z4ncGOffFOSYoE	2023-05-11 21:37:35.628911+00
8fhlk3nikn1q0tml1gjvmt839ouooxea	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IZQ:Xww4ZYrqz5nggAmb4DW-cHjO_kr1A3e7euI4mca_UAg	2023-12-02 10:29:00.758309+00
xpkwv7i4bhkkb652hwlcn326d8ebs859	.eJxVjMsOgjAQRf-la9KUQlvK0r3fQKYzg1ShTXi4Mf67YogJ23POvS8BiHlLa_fkOfaRqeMJ4ijatI1j8bfbwrNohZtEITrY1uFHukhfqF19pgHwwWlXdId0yxJzWucY5J7Iwy7ymonHy9GeDgZYhu-6wd4qUrqsmUxAp5hrS1Y7b6kKqBCIwZTBY0_eQFn5qjGevebGl41n8f4AXuNKuA:1qG1WS:hdtduSJGRFvcxAlvi795XovBTaoqdEtYo30Otl0c_9Q	2023-07-16 18:10:08.976609+00
hozyq0wftn27rpth1day7547rs0vfjca	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IWl:Q-9AeT_6PIfh2AL-z8YSpB53CcQy2knXMWUaoIVfT1Y	2023-12-02 10:26:15.452697+00
34uh32rvu5omkwsz0daz6phyqoof89k4	.eJxVjDEOwjAMRe-SGUWhVuKEkZ0zRK7tkAJqpaadEHenlTrA-t97_20yrUvNa9M5D2IuBsCZ0-_aEz913JE8aLxPlqdxmYfe7oo9aLO3SfR1Pdy_g0qtbjVBUY_CkIoTFiTqGBz64CAEjBuW0kXG5BQLYtRzihB8USHyMbD5fAFDUTi3:1r63kO:f2Y_UH1XK5ueU7Qnfs6_vCZuyToasW3c3Y8SqgMHaQI	2023-12-07 07:03:36.72139+00
yc52rztklwgsk0p4fk5i0udd0vflou72	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IY0:zCkHwrAji2uU4PvOagZW4hhUvYVrFiAcM-ZdnVZCX6I	2023-12-02 10:27:32.179587+00
14m9cyxv38ohvojxdiwz264588gaet9x	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IbJ:IUR_w9vaWXal2u1mElqFoUdrWKz0NZml3XL1DdHx99U	2023-12-02 10:30:57.236382+00
5um1563iekqo5ld2i3o5axsnhi34dva9	.eJxVjMsOgjAQRf-la0L6gEJZuvcbmqEzlWptE6BujP8uGGLC9pxz75uBc7mk1b5oDj4QWnpCiGxIJcbqb8tCMxuYMaxiFso6_YgNuEGl1JmO4B6UdoV3SLdcu5zWOYz1ntSHXeprRoqXoz0dTLBM27pXPQdE4qRNY6TwUuoOyGCLGttGI3nQHg3vPVfUkHBeiFECSGg1dcQ-Xy-iStA:1r4PnM:5Cj8ZKS7OmJTgFq0pAoIqz4HhkWNm7aCYSaqqLqb4EU	2023-12-02 18:11:52.323383+00
gkyfdqaqz0e3xyxz8sj72j09m1lep42f	.eJxVjEEOwiAQRe_C2hAGChSX7j0DmYFBqoYmpV0Z765NutDtf-_9l4i4rTVunZc4ZXEWZjDi9LsSpge3HeU7ttss09zWZSK5K_KgXV7nzM_L4f4dVOz1W4NX2ltMGpVRNI4lmVCSQqDsfHHEGAJx0D5YBwUBPALmkmkoxA6seH8ANKk47w:1rBFpd:omZlae5GYhZzdiZtCYRs0yNsZtt0LSzvRRKVQ6MxBUw	2023-12-21 14:58:29.802367+00
0eo7cucrgbfqkvwngbj3kzsbzf72xozi	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5tcK:cc2TTQB5ZbXN3TZlXp47tAeoEaHW79OQh0PCRL8qsNk	2023-12-06 20:14:36.701686+00
ybddm7elpowy6qm8qdce2v11mz6zjkza	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5tfY:N96ym3B58IiQHj4LcbnexV7GN_2EcIhxyDjkSyEWA1I	2023-12-06 20:17:56.958982+00
i532vithu2und8nmhi823gq348vc6ekw	.eJxVjEEOgjAURO_StWkotP3FpXvPQOa3H0FNm1BYGe-uJCx0O--9eakB2zoNW5VlmJM6K2MbdfpdGfEheUfpjnwrOpa8LjPrXdEHrfpakjwvh_t3MKFO3zr61reBpbHkBWAr0bm-6QkMI2kk6ryBiEGQ0SJx6Im4g0tdoAhS7w9F-Tku:1pNK9h:AzqxkKdxAmJ5FcvtDkeVjmJStu5ZFoGLdVN4f3NesE8	2023-02-15 20:56:33.628693+00
7yli8yl293so3p0pv3sbs2uu7u1h41sb	.eJxVjMEOwiAQBf-Fc9OAsoAevfsNZGHBoghJW7wY_93WNCa9zsx7b4be11Zm-wpjiimQDU9MmZ1Ly7n72zaFkZ2Z1KxjFts8_IhNtEABYk8d-kcoq6I7llvtfS3zmFy_Jv1mp_5aKeTL1u4OBpyGZa0gogTgIImiloqD4sj1kbzTIB2QExSdE5KTke4gjKEYOJ2i4VwpAPb5AhM8Sco:1pNSkK:oF26ueywyvtZ-9679Pq6yLDaEo5CcGbRZ5G06zucY3E	2023-02-16 06:06:56.676342+00
1bwlv6ipsts2ek9h9nk7pw7lgj561gmo	.eJxVjMsOwiAQRf-FddMMFPpauvcbyMAMFq0Q-3Bj_Hdb05i4Pefc-xLofV7TYp88xRCZLN8xjqJP6zgWP7vOPIlemIcohMV1Gb7ERtqggvqfOvQ3TruiK6ZLLn1OyxRduSflYefynInH09H-HQw4D9saaqyCBm6ZQNaovAJoSXcSgNoOZGgk6oYqZ1TwoJiVdm1AIqOq2kAl3h8vB0m4:1peVU8:2uIY9344veiI-rxkE2CvmduvfMnO4G0hK-0prey1gSc	2023-04-04 06:28:40.202978+00
thbwchggm6sfgcy0bu0iagb7tm3i44au	.eJxVjEEOwiAQAP_CuSGAxW49evcNZGG3FkVI2uLF-HetaUx6nZnMS2AIpebFPXmKQ2Ry_MCYxCnXlJq_rTNP4iRaEI1wWJfxR1ykL9TW7KnHcOe8KrphvhYZSl6m6OWayM3O8lKI03lrd4MR53EdK4IAg0YmA95rC8SdB9tb7I661WBQMfWdYTigt6itxaBIDWQRdGjF-wMn6kpX:1pNTjC:CKU6Y7AcHv8jW1ZDlAi98nLJnFk4bN8sTbtWe134IEM	2023-02-16 07:09:50.948805+00
pgaj0rcv2vytg3uy4iuklphxvffihvpf	.eJxVjMEOwiAQBf-Fc0MqLQg9evcbCAu7FkVI2uLF-O-2pjHpdWbeezPnfal5sS-cIkUMFp8uJjbkmlLzt3XGiQ1MS9Yw6-oy_oiNYYXCdEcKzj8wbyrcXb4V7ktepgh8S_huZ34tAdNlbw8Ho5vHdU2yRzICNBKhAwFe9yCEa3sAJb2nYOAESCEYdW5Bdhq08gJJqgDUGfb5Am4qS_c:1qM3uV:s_M8JZ9AmwpZ29Bsxr4jUH6n8tx2biogimSTcCFmvcc	2023-08-02 09:55:55.77436+00
km0jljjvm8kjux4n78ias15m9ttiqk5q	.eJxVjkEOwiAURO_CuiEgSKFL956BwOdjUYSkLW6Md7c1jUm3781M5k0cQG1lsS-cUkwYLD5dymQoLefub9uMExmINKQj1rVl_BGbwgr5WRypd_DAsqlwd-VWKdSyTMnTLUJ3O9NrDZgve_YwMLp5XNuRaclOvI_GoTKe9UIoBkEqIThoQIU985GjCJwj80JpDZyB0V4EkOvXzxcIb0mf:1pNUb0:NsbQtj-mKC9_7Wm6ALZk_morcbQfztXzLUiguquHkKE	2023-02-16 08:05:26.743831+00
vctz7biwpe8rzctki85ipz2gt3fvinwg	.eJxVjMEOwiAQBf-Fc0MKRbAevfsNBHYXiyLEtngx_rutaUx6nZn33swBlJpn-6Ixhkho6eFiYqdcU2r-tk40shPTT9Yw6-o8_IiNuECp5J56B3fKq8Kby9fCoeR5jJ6vCd_sxC8FKZ23dncwuGlY1sFo6GUrjdZKKNQepTKmO5qu9wbRdNKJoAm8RiS_hIcAvRYeAUQwbcs-Xy-xSkE:1psICC:t0My0hTib_lC_SbijprZMYyFCGd3bAJe13PS4XbNtZs	2023-05-12 07:07:08.844431+00
crup1mdg0uhukzg03wo3cuvh8zllli8y	.eJxVjcsOwiAQRf-FdUNsw6N06d5vIAMzWBQhocWN8d-1pjHp9pyTe18MvC8tr_ZJNYZIaOkBMbEpt5S6v20LVTYxAaxjFto6_4iN-IW9FEfqwN8pbwpvkK-F-5LXGh3fEr7bhV8KUjrv7WFghmXe3pQCJcFLBK-MFFoNo3BEAGHQJxhRoZOoDNHoXAjGoCDdexl64QwGzd4fWDtLcA:1pNYBu:L29EzEtDqYvIrce5Xa9YZDu-qag9ZbDba_q8yM1YfQE	2023-02-16 11:55:46.973603+00
4e0gj9qs7kl4vof8zx44aafsbb0nlgj6	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IZT:9x8an5aj2wbZdN7FIEmm4iW0knuTWQ4CDCu3N-vpD0E	2023-12-02 10:29:03.565412+00
m3d08bd9pgxczf8vg3i13l7si5r0nvdt	.eJxVjMsOgyAURP-FtTE8RV12328gcC9UWgqJSjdN_73amCZuZnHOzLyJBSg1r-bl5xiiR-OfNiYy5ppS87d18TMZiXSkIcbWdfoRE3GDTKkzdRYePu8K7zbfSgslr3N07V5pD7u014I-XY7u6WCyy7StwanOCdbRLQQyrpnUHEQvg0QUA5XAQUkeAqM60H5QQbpBsx6pssilIp8vF5xJMg:1pNYjq:p-ICvXoG09Wx4kMx43ESJKlSCPF4yQIJUELJD740y9Q	2023-02-16 12:30:50.033599+00
g8gpqyervtphusqkpmipfaq8n9zyztva	.eJxVjcsOgjAQRf-la0LolBZw6d5vaGY6g1SxTXi4Mf67YogJ23NO7n0pDCGvafFPmWIfhb08MI7qlNZxLP52nWVSJ9UkVSiP6zL8iI_8hdDYIyUMd0mb4humay5DTssUqdyScrdzecks43lvDwMDzsP2ptu-tk2FmthKMGC1YyCnLaIhhsAgoE1bm0oAO3IVdciNAQMuEPbq_QE9I0pK:1qHnsB:UH7dBVLxYkwQUyatT3MuplAD8ueDxsiJKnH3EOxsZQU	2023-07-21 15:59:55.445835+00
uwyxxfn2j0x792ndacnlyudc2j68vlxi	.eJxVjEEOwiAQAP_CuSFtoUA8evcNZNldLIo0aYsX49-1pjHpdWYyLwGIUy2rf_KcYmLy_ICUxanUnJu_rQvP4iQ0ikZ4qOv4Iz7RF3aDOdIAeOeyKbpBuU4Sp7LOKcgtkbtd5GUizue9PQxGWMZt3AcHHdlWq945wwoHZNUDoUXFwKRdZ4GhBWWVc1Zp6igaBTEYchHF-wNDBkrr:1pNbMn:nHLPIjZOM2pxsGrzcW78SeNlFH5y4Z6uAir6cGfS190	2023-02-16 15:19:13.555043+00
hy0yyvlvq04721xxwmqbviwp7g4ds4c7	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IWp:wMKcIHo831oHy7G-7JGI8w_CaOFkGx63mYtofTtYcus	2023-12-02 10:26:19.716588+00
ha7r717dfmfj5zzudfkw075af3d7yyiu	.eJxVjEEOgyAURO_C2hjki2CX3fcMBD7fSkshUemm6d2rxjRxlu_NzIdZxFzSYt40hSGQN_SyIbJLKjFWf1tmmtiFtZ5VzNiyjDsxwa-wkepMncUnpU35h033XGNOyxRcvVXqw871LXuK16N7OhjtPK5rZRuhm7bjAkg4LTqOIDtwWgFySZqkRkQFYtiDUiHvAbhCTb0SwL4_GzZJsQ:1pNfBg:v3UCuzza30rrftCuiI20k7rtKq2v9aY27eK2hmAxjzE	2023-02-16 19:24:00.675153+00
v73z0rgtlfj48nz10kej8t7ybdfdry4n	.eJxVjEEOwiAQRe_C2hBkBgGX7j0DYWaoVA1NSrsy3l2bdKHb_977L5XyutS09jKnUdRZAaI6_K6U-VHahuSe223SPLVlHklvit5p19dJyvOyu38HNff6rV0okQdE703M_sQFmQIIBnDkScgZA5at9RQyE8QhYPCRwaI7ihCo9wcrgjga:1r63mX:prN5Zf-xXjY9lTgsdolSz4M9kIJ6oNHvKmXC9X95SZ0	2023-12-07 07:05:49.990733+00
32laqp1jpgggk6xwazi65kandaz8pbfi	.eJxVjMEOwiAQBf-Fc0NKwRY8evcbyLIsFkVI2uLF-O-2pjHpdWbeezNALDUv9kVTDJG8pSfExM65ptT8bZ1pYmemiDXMQl3GH7HRr1Cc9JE6wAflTfk75FvhWPIyRce3hO925tfiKV329nAwwjyu6wC-lQZxkEZSH7wh0lKTCcppJCO1MKaHXnSt6JzQYEBqROVWrAY5tOzzBVE_Sfk:1pNroi:8VEI1_Y4FmbeMeS6ZwtRiW1WGRtdNDqIwP8qvOMyyuY	2023-02-17 08:53:08.182+00
wdd12pzc9z3b07noey7q1qw2gkwyof8s	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IY1:EPlfOSUrtJT-52Hd_qJvTmfxuOtwj-XBJXsWvfdefMk	2023-12-02 10:27:33.934743+00
erxue99hjsz96ppo1g1weseqqgvu5e2f	.eJxVjMsOgjAQRf-la9KUoU-W7v0GMm2nUsWS8HBj_HfBEBO255x73wxDGNeydC-acsoUO3piHlhb1mGo_nadaWItk4lVrMN16X-ky3GDtXJn6jE8qOwq3rHcRh7GskzZ8z3hh535dYw0XI72dNDj3G9rBbVHIRWB9UppA4BWO-FrB9JZnYJoHJDR0UDjHFpBxltpICRnNBnBPl8JS0jX:1pNyrn:joUeQ5NBkY3eaESBCFhwYXkanzQLLuchcHC8vYxamjw	2023-02-17 16:24:47.176644+00
cmnkzks5qjbr438g9bjsnzk5lxhwz2cq	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IbN:76E3rP4W40H9ASdD0UOavt6tvi0pii9QRIzPBVCaSCg	2023-12-02 10:31:01.848873+00
rony0w74kq3ris10qg3dn74dbfgzwwkh	.eJxVjEEOgyAQRe_C2hhQwOiy-56BDDNDpaWYqHTT9O7VxjRx-977_y0AcSp5dS-eY4hMjp8QkxhySan627LwLAbRg6iEg7KOP-IibbBt9Zl6wAfnXdEd8m2qccrrHH29J_Vhl_o6EafL0Z4ORljGbW20NkEB9kDGN2i86oGBQ2eVpYZJaQ-kQVqSJLG1G6EQjPSI1EmF4vMFag1LvQ:1r4Q3T:nmY63kV4dd1Wi0OhJDyO9zT0pPm1l4Ds86BydoHkdKA	2023-12-02 18:28:31.111102+00
8rs7quegiz4e1smd71w3fq50aqpw1gcc	.eJxVjMEOwiAQRP-FsyELUhY8evcbyAKLVA1NSnsy_rvW9KC3ybw38xSB1qWGtfMcxixO4mhQHH7bSOnObUP5Ru06yTS1ZR6j3BS50y4vU-bHeXf_Dir1-lnbTNY6DWCLUwZRFx5MZOsjeKU0DN9IhAwODSZAVqhSyVrllLwVrzcN4zex:1rBG0L:mheexwbqTPL3pOQyme-uAyLumWGOuhzRykvXN_OB7w0	2023-12-21 15:09:33.851411+00
n40ynw8lmb76dnzzj0g5yq7ke7mpd2gc	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5tcK:cc2TTQB5ZbXN3TZlXp47tAeoEaHW79OQh0PCRL8qsNk	2023-12-06 20:14:36.994748+00
vq3p65v0dtqiypi7rbimenwenya6vz8z	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5tfe:ZXwBLF1TXlVh3M5ZAPUb42PKpyJG-BvvOYc7yV-QFw0	2023-12-06 20:18:02.167217+00
8xmdw0xu2bns157fel0xtrwatrkbeirr	.eJxVjDsOwjAQBe_iGlnExmuHkp4zRM_eXRxAiZRPhbg7REoB7ZuZ9zId1qV26yxT17M5m0Tm8DtmlIcMG-E7httoyzgsU5_tptidzvY6sjwvu_t3UDHXb61E7BthuEahJQaf1QPqCIkbxy1AR4nOI1GIOLkilINEKV41tN68PzuaOSw:1pO2Q5:N2HBAvkHkWZg8DXGFzak4VCARXDUwkENylBCy6y08tk	2023-02-17 20:12:25.052026+00
4teprs7nf4011d957vl6j7hxyvyr7m9t	.eJxVjUEOgyAURO_C2hgFBeyy-56BwP8fpaWQqHTT9O7VxjRxOe9NZt7MAuSSVvOiOfhAaOhpQ2SXVGKs_rYsNLML60ZWMWPLOv2ICbjBVjZn6iw8KO0K7zaNuYac1jm4eq_Uh13qW0aK16N7GpjsMu1vqhGOazVwkEJyBdCp3nlHXT9sUaIcPJJF4Ul6rXmrkTeutVp7QC0k-3wBKMhKJA:1pO8bc:Edk6ubv30TI_TOEJ1mWkWz-FLvm56uL4HTJbYgA1n84	2023-02-18 02:48:44.107987+00
lscs0g0mlyht5bsnelw0zucpm8mquchg	.eJxVjcsOgjAQRf-la0JKW2Bg6d5vaDrTQaq1TXi4Mf67YIgJ23Pu4y0cUV7TYl88hSGwt_x0IYo-rTEWf7vOPIle1JMohHXrMv6IDX6DSrZnio4enHbl7y7dckk5LVPAco-Uh53La_YcL0f2NDC6edzfWEFlNOgKtMFKkZIDdCiJwWuEpgJPIKHVhAg1NtBoZ1ARma3WNSw-Xx9nSYc:1pfHG9:dilXm_jso2qXP3I5WcTaMXy0bCQ4GLlLIj87BjUiktI	2023-04-06 09:29:25.429483+00
0xhgfcl2jit1fztgwwjomev0dp22t24w	.eJxVjkEOwiAURO_CuiGlUECX7j0D-cBHUISkLW6Md7c1jUm3781M5k3AudrKYl44pZDQG3xCyuRcWs7d37YZJ3ImIpKOGGhL_BGT_AqZZEdqwT2wbMrfodwqdbUsU7J0i9DdzvRaPebLnj0MRJjj2nb9oDUI4FKEcJJSKd-HfrQ8cA0wKvRc2ZFJLRUbhASLFlCD12K9BIyTzxc0SEoC:1pODAp:ZBZL65QTTNpGGcaRANvbVhrhM1BtEIejVUiroG0yth8	2023-02-18 07:41:23.712574+00
l259m719yyi5r3glyogc53pv2yuml1d3	.eJxVjMsOwiAQRf-FdUMAKS0u3fsNZJiZWhRp0ocb47_bmsak23POvW8BiMNS5vDiMXWJKfATUhbnsuRc_e0y8SjOonWiEgGWuf-RkGiFxtsjjYAPLpuiO5TbIHEo85ii3BK520leB-J82dvDQQ9Tv661M8ahJ6u1dR3ziWs21pHixkdkQgWNdQYbq6IDr127Qq-RQKmuJis-XyDjSmU:1qMAL8:v-eBmWrUr3rdXyMHHWgT660EQPUcGoUezcl-rfKptnQ	2023-08-02 16:47:50.879864+00
1fkwrk55i7awsx4lcotlvo9bu8f64jhc	.eJxVjMsOwiAQRf-FddNAhQIu3fsNZIYZLFpp0ocb47_bmsak23POvW8BMQ5LmcOLx5wyU-An5F6cy9L31d8uE4_iLHQWlQiwzN2PhEwrVG1zpAjxwWVTdIdyG-o4lHnMWG9Jvdupvg7E_WVvDwcdTN26dgnopBUCY7IW0TReEUkCbROjTGjAeQIF2iVpMLXKeomKtXfRWGXE5wt4w0si:1pOP7v:kPyulNUI0sUuRt_5S7XEkuoyBMS2nCN8FOMhu7QCo8k	2023-02-18 20:27:11.065891+00
doembzwkmkjhjgnqsauedvcnehjmrnqa	.eJxVjEEOwiAUBe_CuiFAaQNduvcM5AMfiyIktLgx3t3WNCbdzsx7bwLOlZZX88IaQ0Rv8AkxkSm3lLq_bQtWMpGxko4YaOv8Iyb6DQrZn6kF98C8K3-HfCvUlbzWaOme0MMu9Fo8psvRng5mWOZtzVVQUogw9kJ7bwXnLCAqjkHx0PsBUAbnOAO0GjSMVgQpXT_wgTHOtCCfL1JlSlo:1psNV5:NwytHAS6UfFleevhZ3XYiAkE3XNJrihXEeSFoEzIgWc	2023-05-12 12:46:59.801471+00
t4c4rhvjdx681maz6fyvnuzcqojfb8yr	.eJxVjMsOgjAUBf-la9LQd2Hp3m8gt-2tFGtJgLox_rtiiAnbmTnnRcD7uZZteOKSYsIw4ANSJn2pOTd_W1dcSE_kRBoyQN3GHxlS-EKmxZk68HcsuwoTlNtM_Vy2JTm6J_SwK73OAfPlaE8HI6zjd20ZA40QUUkuZXDSdEbJVgfwETwKrrkRwnoeGYtGMtt21nSgrJLobAvk_QE21Emw:1pOPP6:ZT8xDZaCek7XZZnlrlLOY-TdEfLMCe6ElkZlNIpxYdM	2023-02-18 20:44:56.950936+00
ave5f2escmixzp3fp22ueqgcytcnz3ow	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IZY:E9PmpJYmGrabpYzxmAx2pURvuOQur28tIbEe4AC0V1s	2023-12-02 10:29:08.507169+00
s9fcn140q02i91twq67ijiud8uovnqsh	.eJxVjEsOwjAMBe-SdRX167Qs2XOGyLEdGgiJ1A8bxN2hqELqdmbeeykkymta7FOm4IOwlQeGqE5pjbH423WWSZ2UyapQFtdl_BEb-AtrA0fqkO6SNsU3TNesKadlCk5vid7trC-ZJZ739nAw4jxua9d0rZdeeChbhE4AmIxBMcxAKJ2rKzN4AgaQqhMqB4-Nb5Cq3oG06v0Ben9Lpw:1qHqjp:pglhh_m4BGPr9Z6Z-BRBNms_Ph7iL8JUKi7HxWOqnUs	2023-07-21 19:03:29.584493+00
yvyzwvdg8vxhsyvt165c58dbigmn8w7r	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IWq:4zxLLw_xb28Qk3BOzKuOggjWpHatZpeLVicalbbfn_s	2023-12-02 10:26:20.079361+00
59vcr6k283z9pe9s643b4p0tl6pnua50	.eJxVjEEOwiAQRe_C2hBkBgGX7j0DYWaoVA1NSrsy3l2bdKHb_977L5XyutS09jKnUdRZAaI6_K6U-VHahuSe223SPLVlHklvit5p19dJyvOyu38HNff6rV0okQdE703M_sQFmQIIBnDkScgZA5at9RQyE8QhYPCRwaI7ihCo9wcrgjga:1r63nQ:OUh6kByxOuGaOcyuTeQrbA1iBxBSkItjroo1c1BEoBU	2023-12-07 07:06:44.734885+00
i8slkgdo9mo4mmclbq0nba3mxddnxfm7	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IY4:7xHwPcUGK8wcw7mpiQhStBlA2XZfplXTyLBwYlGaNv4	2023-12-02 10:27:36.375034+00
r89bdg8rmi6fb0hpy1s64l3rc4cicaam	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IbO:QCW2hSwrpP8qpzIUMF8G6Jo9EwsZ_gX7wveYne5qIJg	2023-12-02 10:31:02.203792+00
skh33rehemcl4ljzn2pvd0beafz9642b	.eJxVjcsOgyAQRf-FtSEGfKDL7vsNZGYYKi2FRKWbpv_eakwTt-ec3PsWQJRLWu2L5-ADO8tPCFGMqcRY_W1ZeBajGFBUwkJZp53Y4H5Q6_ZMEejBaVPuDumWJeW0zgHllsjDLvKaHcfL0Z4GJlim_Y20ZtdoQt91ZIzCXmsyxAMhdQ40KurZ9N4r9goZoK2xbRhrVWPjxOcLdlpL2w:1r4Q8N:BGODmi9mTcRRzoSbpgwWi9XWwZbTemkiDK757-gHioQ	2023-12-02 18:33:35.621965+00
l9v8ajfyx46f4f16bax653yztkdb9407	.eJxVjMEOwiAQRP-FsyELUhY8evcbyAKLVA1NSnsy_rvW9KC3ybw38xSB1qWGtfMcxixO4mhQHH7bSOnObUP5Ru06yTS1ZR6j3BS50y4vU-bHeXf_Dir1-lnbTNY6DWCLUwZRFx5MZOsjeKU0DN9IhAwODSZAVqhSyVrllLwVrzcN4zex:1rBGxE:TNoTMBBDE-8vBKBArB4cY5RqbWz-NVZhFLuc3ErkxkY	2023-12-21 16:10:24.251855+00
sp5jwv3ayzpctoxmjo0rjo6bi9rh2nx9	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5tcM:w5OJ1Q1O0-yDn9BkH13Bp453jG0jBpaxAkPnvmH5q1E	2023-12-06 20:14:38.165938+00
fqiahbxxygn4c3x8wcbq7hwpaogcj7d0	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5tfo:XQXfk9H_BXNTRBxSdC_qDSDFrO_Voi93n9ZRfv0scI4	2023-12-06 20:18:12.730928+00
h0pbbx56z8t1njyp0n0ofj3npwgr6k19	.eJxVjDsOwjAQBe_iGln-rH-U9JzBWttrHECOFCcV4u4QKQW0b2bei0Xc1ha3QUucCjszaTU7_a4J84P6jsod-23mee7rMiW-K_ygg1_nQs_L4f4dNBztW3sp0RJWMqAASgIXnAFhC-aKmbSyymnts6pSVgfSi-BdQOMNUPIC2fsDJJg3sw:1pOPS0:m_jL3KzH5Cg9LM2IXmY9yJ-L3E9cAuDagL_WfTZnkRg	2023-02-18 20:47:56.04425+00
vm31jnis49btfsdmjw5m982ro1sci4yn	.eJxVjMsOgjAQRf-la9IA7dTC0r3fQKadqVRqSXi4Mf67YIgJ23POvW-B3o9rXroXTzFEpo6fGJNo85pS8bfrzJNohR5EITpcl_5HukgbrIw-U4d-4LwremC-j9KPeZmik3siDzvL20icrkd7Ouhx7rd1ba1tjArlxRHohomUt2UwtXZgyCFyyYBUAjVKhxo3D0RYKYCgNGjx-QJJ7Uqb:1pPOtS:Mlh8VttZmwmNtmYO_KZkU7YGhGn3mP74gSbyRmFTyMs	2023-02-21 14:24:22.249714+00
bxx0a6majvcnf685tt9xuhxuzh2woj39	.eJxVjMEOgjAQRP-lZ9KU0tLVo3e_gSzdrVSxTYB6Mf67YIgJp0nem5m3QO9zSUv34imGyNTxE-MozqmMY_W3ZeZJnIWdRSU6LMvwI12kFWoFR9qjf3DaFN0x3bL0OS1T7OVWkbud5TUTj5e9ezgYcB7Wtep1YAZSTasAam2BwNREoQVHa56CsaC9WrkNvkU2YJpaO2ydRdcY8fkCP4xJxg:1pfvEM:DYSPb0P76OvuRYF5TNDUrUifb_zv5wGE6blY98yW9qQ	2023-04-08 04:10:14.187854+00
yevsgrkpnybhpv2v47dx4yj0odv8rtnd	.eJxVjMsOgjAQRf-la9KUPqaUpXu_gUzLINXaJjzcGP9dMMSE7Tnn3jfDEMqal-5FUxwi9R09MSbW5jWl6m_XmSbWMp1YxTpcl_FHuthvsAZzph7Dg_Ku-jvmW-Gh5GWKnu8JP-zMr6WndDna08GI87itDXiqXSAthQRtg9ISzWClCl4MRqIANOAcWadROZJK140BAAHWk2mAfb4iN0j6:1pPP2T:-Mpy5MtolNMQj_C2jEc1ZCPUU0p9ggae8MAJC1vEcfU	2023-02-21 14:33:41.623263+00
jt64r2ffzkiup71oxgnf16ju9w1yfitf	.eJxVjMEOwiAQBf-Fc9MAQt326N1vIAsLFkVI2uLF-O-2pjHpdWbeezN0rtS8mJefYoiejH9iTGzINaXmb-vsJzYwOLOGGazL-CMm0gplr4_Uonv4vCm6Y76V1pW8TNG2W9Ludm6vhXy67O3hYMR5XNcWlCVPXRACA-hOc0sSkUvqhAMleRD8pBQKp_oTJ9AghQAZdA9WBAjs8wUnsEmd:1qMAYU:TfCHYI_X4VfybxvRlxkSB8wtha_B-yZr-_7zkwp1ogk	2023-08-02 17:01:38.404571+00
9cvvzbih3iclpla2qvi9qltvubeva8nt	.eJxVjDsOwjAQRO_iGln-O6Gkzxkse3dNAsiW4qRC3B1HSgHdaN6bebMQ920Oe6M1LMiuTGrJLr9tivCkciB8xHKvHGrZ1iXxQ-EnbXyqSK_b6f4dzLHNfU2KAIxI2TvrvDJeY46CBi899Kjz4CxaMYKJprsSE6EkGBCFMqNW7PMFP-Q4yA:1pttbZ:5jPA7y02oW0otq7T99gWkccuHSqO3Ai3MMZniqqtMqc	2023-05-16 17:15:57.767128+00
86pdtuopimfysjqfopabi8qsphde1bmb	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IZZ:TZaE_gTiuqOdP0nvwu7n2Ms5_BKY4wL6C3zfJVaYcTk	2023-12-02 10:29:09.332113+00
b1oou1u2nmv9eg9vyequxmefmaz8ll75	.eJxVjEsOwiAUAO_CuiEN_3bp3jOQBzwsimDa4sZ4d61pTLqdmcyLgPe1ldU-cU4xYbB4h5TJWFrO3d-2BWcyEv0gHbHQ1ulHbApfyLQ-Ugf-hmVT4QrlUqmvZZ2To1tCd7vQcw2YT3t7GEywTNtYoeMRvWdCcq2NMEZoBoEHoWPvPB-kVz2PUvAQBwExyBg54wqFVhIMeX8AR2FKMA:1qIAAg:odgP889gedfV0LS9HUE0nZsUrNoJ4xdMf8DcBAQLBio	2023-07-22 15:48:30.436566+00
dscsiqacd1mfp2vjhfefksf8drwjn05n	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IWs:0aXGLqKaKlMzpbcmCqppZt4PZUW2FCTiwOkNsnNBRWs	2023-12-02 10:26:22.110369+00
wsxrie31od5ov8ngh196wwnqaei9pa0e	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r63o8:JYvzsx7JBPA659xtvDfDF8phKsFnT5XNMYFAwT-CZXU	2023-12-07 07:07:28.221037+00
2kaihutscz3e054qbrkiyvw4uw2r2735	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IY6:oHLaQTi1rNg9a4_CdRfSoSQatcmKpt3pa1fmiMdwj0Q	2023-12-02 10:27:38.205471+00
l89gltrxaj7g7whnvz9ddsjxrpem706l	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IbS:cyHgo2n9JFirCHgnrvchshToo6E_TUjYPp186HVwzHM	2023-12-02 10:31:06.645675+00
q1f8gd9yjgr3wtm9vvhir5h1gtkfrvck	.eJxVjEEOgyAURO_C2hgRBXHZfc9APp9PpaWQqHTT9O7VxjRxM4v3ZubNADGXtJoXzcEHcoaeECIbU4mx-tuy0MxGppFVzEBZpx8xwW1QCHmmFvBBaVfuDumWa8xpnYOt90p92KW-ZkfxcnRPBxMs07buCay0suddh5K3W7iWo_dq8IMmSeSV7qFRCqUV1AgHvNVgORdaOa4s-3wBS41KbQ:1r4fch:6iOZDLC_lTWcOiX5_qfS3hS-IkUlFXrRMpKHpUjHuiU	2023-12-03 11:05:55.095505+00
vyqd03xt7uyf4t5tbvwehdbpfpswarqh	.eJxVjMEOwiAQRP-FsyELUhY8evcbyAKLVA1NSnsy_rvW9KC3ybw38xSB1qWGtfMcxixO4mhQHH7bSOnObUP5Ru06yTS1ZR6j3BS50y4vU-bHeXf_Dir1-lnbTNY6DWCLUwZRFx5MZOsjeKU0DN9IhAwODSZAVqhSyVrllLwVrzcN4zex:1rBGxX:Ap99Ctxl2roBOwa7XzzSF192wP1NWUUUuv_oV9waWCA	2023-12-21 16:10:43.336825+00
x6mgmbpfmwolzd64b9nin12nayq0g5p5	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5tcU:p36v1PVMG8Xre2fcEg74SUdTjgMnEPbSBsuwT_n1ysk	2023-12-06 20:14:46.760528+00
h5ff2drjot4kav8rwgyg6h5zar4fa0d2	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5tfu:k441keWj2kQhu_XB_MiwGaVNmjelX2fTt4CKchxqomI	2023-12-06 20:18:18.467722+00
fx827wh5j5j0oipbgltiyqr8jdkayz8f	.eJxVjEEOwiAQRe_C2hAKDIJL956BDMwgVUOT0q6Md7dNutDtf-_9t4i4LjWunec4kriIwVlx-l0T5ie3HdED232SeWrLPCa5K_KgXd4m4tf1cP8OKva61dp7H5wp6pwIbGAik70qTtsEjhIiKwYkBRSMLRo3DkQ4GIBiLFjx-QI3Ajid:1pPQ5x:3PnWKNDXC1Wky1S_SqnYO8B6mYNGemkJUW38oXw9WmU	2023-02-21 15:41:21.971427+00
iq43vqn2ntaj8nlklwjepz1st9b04jwc	.eJxVjEEOgyAUBe_C2hBABOqy-56BfPlQaRESlW6a3r3amCZuZ-a9NwHnSs2rffk5hujR-gliIn2uKTV_Wxc_k57IiTTEQl3HH7ERN8iVOtMB3NPnXeED8r1QV_I6x4HuCT3sQm8Ffboe7elghGXc1p3gF-OMabVi4JlumdMoeItcuI5LJiUwoUAJE1ByxoPQqE1nhAyICgby-QIF0kkL:1pPR2G:eN63scgXC7VWqJhHUJ9ua7Bd4BboOc6RSN-F43C85tI	2023-02-21 16:41:36.40585+00
ahlzpimq6ubz9k4yw4ak315f283pkeue	.eJxVjMsOwiAURP-FtSFAeVxduvcbyIULUjWQlHZl_Hdp0oWuJjlzZt7M47YWv_W0-JnYhSkB7PRLA8ZnqntFD6z3xmOr6zIHviv8aDu_NUqv6-H-HRTsZaxFUDklIDFZASCVAQItibIFRyPPWRtQUQxucrSYNOhJKofWGXSTZp8vJnk3vw:1pfvK1:VBzJomyTPAM6pWsMEyK4U38iMlC4cpuDlggWP_XiPmg	2023-04-08 04:16:05.602209+00
hwl7ddabu43ypcnvrlmhkp438fysule4	.eJxVjMsOwiAQRf-FddMUgQ516d5vIMMMWBRp0ocb47_bmsak23POvW-BRMNSZvcKY4opsAtPTFmcy5Jz9bfLFEZxFrqISjhc5v5HXOIVyhaO1CM9QtkU37HchpqGMo_J11tS73aqrwOHfNnbw0GPU7-uURpEKxUpYyIYCQDWs4yg0VJrDZ0gAGotWTN6ZbomWuIODDG1SjXi8wU6WEoZ:1pPRK2:3GGjPpmWtZ6HFxzkRk00L1XptG87QlIU8U-ltDCOroM	2023-02-21 16:59:58.051227+00
0ouvz5tecbmaaqwfe7i6jbk8d1gfvyqn	.eJxVjMsOwiAQRf-FdUNIKa8u3fsNzTADFkVI-nBj_Hdb05h0e865980Asa5lGV5hSjEFGsITUmZ9WXNu_nadw8R6Zi1r2ADrMv7IkGiDrdNn6gEfoeyK7lBulWMty5Q83xN-2JlfK4V8OdrTwQjzuK1NDOiUE0IiKNNaaa0R1IGyqL0nLyMpFAYwQnBdNC11XuuOjJKgozXs8wUv1kqJ:1qMOAU:5aL0bDzlWr70H4xdhCSqhOPpwPNjWJW7OSDw6R6cB70	2023-08-03 07:33:46.705857+00
8a5no78ie7aelyr91h1gqytd72kbd4zk	.eJxVjMsOgjAQRf-la0JK37p07zc0QzsjVWwToG6M_y4YYsL2nHPvm0EIpebFv3BKlDB6fEIa2TnXcWz-ts44sTNThTXMQ12GH_EprrAz7kh7CA_Mm4p3yLfShpKXKfXtlrS7ndtriThe9vZwMMA8rGvdSR1RKA2EwhrHezpZrYDICGVRB-JkuO6ECw65lGSFldKFnjsXO0Ps8wU4FknC:1pPaJn:fz75XjhT5_gEVwNnPXzjfNmHapJbkC5dnYYyIO8gzew	2023-02-22 02:36:19.366905+00
mbstm5nfjl2wwjv7uknpro71kjzv30he	.eJxVjDsOwjAQRO_iGln-O6Gkzxkse3dNAsiW4qRC3B1HSgHdaN6bebMQ920Oe6M1LMiuTGrJLr9tivCkciB8xHKvHGrZ1iXxQ-EnbXyqSK_b6f4dzLHNfU2KAIxI2TvrvDJeY46CBi899Kjz4CxaMYKJprsSE6EkGBCFMqNW7PMFP-Q4yA:1ptuQB:BSmRxyG8HVvc4v-ShNqRpODl7BofCqXF1MeXeS8haa8	2023-05-16 18:08:15.402195+00
envs0gqyp5xsrnruh2rj7hv5494hi7xe	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IZa:Q6fA1TdsM1CO1HQS6DP-LcPAKPAAT477vIrJTg2uBDU	2023-12-02 10:29:10.044015+00
c575ba00xgnnf6pgg56p63n249g5gv40	.eJxVjDsOwjAQRO_iGln-O6Gkzxkse3dNAsiW4qRC3B1HSgHdaN6bebMQ920Oe6M1LMiuTGrJLr9tivCkciB8xHKvHGrZ1iXxQ-EnbXyqSK_b6f4dzLHNfU2KAIxI2TvrvDJeY46CBi899Kjz4CxaMYKJprsSE6EkGBCFMqNW7PMFP-Q4yA:1qIPCi:5j2kUBf3HtQaiPeVMPVyR5ySZj6SkN4_RyILRaiy6Lk	2023-07-23 07:51:36.649011+00
n6k0ovowt86o6m4l8jjnqymakjbyn8y2	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IWs:0aXGLqKaKlMzpbcmCqppZt4PZUW2FCTiwOkNsnNBRWs	2023-12-02 10:26:22.593923+00
oidb5ebjohug0v3q35f4akgjwfi4gn6w	.eJxVjEEOwiAQRe_C2pDAMERcuvcMZIYBqRpISrsy3t026UK3_73_3irSutS4jjzHSdRFAVh1-l2Z0jO3HcmD2r3r1NsyT6x3RR906FuX_Loe7l-g0qjbO_gkFrAwObEFCA0DAjkIxvjgTCYGLwFwSyYUzCSCZyxUDCfjUH2-OAg45Q:1r64aO:5EuVzHTc2qhNUhsB4K1eh9pr_hAALWvLfKEwJ5OPAc8	2023-12-07 07:57:20.505381+00
7iwvzfof5jqj3i4q3f7fkanwgv73u6ap	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IYC:qv5JM3ebGoupB0i9i9nCP1saTQQBMyRzIba0AkSOhmg	2023-12-02 10:27:44.4352+00
lwfwo5dskvxv9nh4r525o7ggg50fl8zo	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4Ibg:Lu_W4d_BCUvpjrh_7mjUKUCUkaEwaKF7QrNwVdQTVdI	2023-12-02 10:31:20.360057+00
wdgwiu4f0d5q8v8yxg135rj0w5ogbzru	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5tcW:GD74F6_A02YfodaOTFzWV2IIPvRxKMzs8NOyArt989A	2023-12-06 20:14:48.390441+00
rcyx3x0w6mw0luw20hg3cidnxxwdla2m	.eJxVjMEOwiAQRP-FsyELUhY8evcbyAKLVA1NSnsy_rvW9KC3ybw38xSB1qWGtfMcxixO4mhQHH7bSOnObUP5Ru06yTS1ZR6j3BS50y4vU-bHeXf_Dir1-lnbTNY6DWCLUwZRFx5MZOsjeKU0DN9IhAwODSZAVqhSyVrllLwVrzcN4zex:1rBHSv:d2AZAz6Sj_lzja5X4eHNfY5Rqh3ToqaGcO7liiEDUxM	2023-12-21 16:43:09.340647+00
uwbiu0138ml0ygkxu3ls7u8054iet6c2	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5tgL:s4j4mxXTcTq80ybL760AfyI9YCRMo4bkBLFjLv3efGg	2023-12-06 20:18:45.022123+00
z7qp9b9qbs7f3gduupabi4kjsrw14ez3	.eJxVjDsOwjAQBe_iGlnExmuHkp4zRM_eXRxAiZRPhbg7REoB7ZuZ9zId1qV26yxT17M5m0Tm8DtmlIcMG-E7httoyzgsU5_tptidzvY6sjwvu_t3UDHXb61E7BthuEahJQaf1QPqCIkbxy1AR4nOI1GIOLkilINEKV41tN68PzuaOSw:1pRSC1:EaFlbtyBlxOsEoZZaB878MXoHmoe4Exj02N7sNDyatA	2023-02-27 06:20:01.253077+00
26r5rzxzf76gf8iss7122cl7a8xeva9p	.eJxVjMsOgjAQRf-la9JMXxRYuvcbmmkZpFpLAtSN8d8FQ0zYnnPufTMMYSp5dS-a4xCpd_TEmFiXS0rV35aFZtYxs7KKOSzr-CMu9huU0J6px_CgvKv-jvk28TDldY6e7wk_7MKvU0_pcrSngxGXcVuD9IasCogGta2NbDTYgbwVDUirNGALjfKtEvUgWzQN1AKEUYTCaq-Ifb4d-Ejf:1pfyTT:fwjI6X1I-XbpmW2mxY4wfXa92qj4ijSPTPerxNIyhHU	2023-04-08 07:38:03.31601+00
9g0zill3nsox70b1cfgan9wim7k4jk00	.eJxVjEsOwiAUAO_CuiHyqS1duvcM5PF4WBQhaYsb4921TWPS7cxk3gwQS82LfdEUQyRv6QkxsSHXlJq_rTNNbGC9YQ2zUJdxIzb6H5SmO1IH-KC8Kn-HfCscS16m6Pia8N3O_Fo8pcveHgYjzOM2dk6oM7XSEPighBEgNJ4UYH_WQopApDtDfWgpyBa9QXCdUEorCkYh-3wBK0RKcw:1qNANu:2uU0yxwoBwJVA-mnoBNY4xZbryFtn-62YP8iox4NVZw	2023-08-05 11:02:50.023886+00
9r3ogti5ccn3vx8q5t5sdns1l05nafj9	.eJxVjMsOgjAQRf-la0Li2MfA0r3fQKadQapYEkrdGP9dMMSE7Tnn3reiEKaSlu4lc-yjcCdPiqNqUxnH6m9Lllm1ymZVqY7KMvxIF3mFoPWRegoPSZviO6XbVIcpLXP09ZbUu831dWIZL3t7OBgoD-s69A6JySL0J6CGGue01iwOrbGGrHE9AKDnxp-NOBbPYDyi1ogIwajPF0pTSg8:1puqPm:39uuuy25k54Avi1R3_LCnPvAK1wqoYvpC4QU4HhaXmI	2023-05-19 08:03:42.249724+00
pf4azbcjaxy96so2e07z8pgdgby6v26p	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IZa:Q6fA1TdsM1CO1HQS6DP-LcPAKPAAT477vIrJTg2uBDU	2023-12-02 10:29:10.336305+00
inxw7zcrom4zzzsfasbqvnsv3vnf5j9i	.eJxVjDsOwjAQRO_iGln-O6Gkzxkse3dNAsiW4qRC3B1HSgHdaN6bebMQ920Oe6M1LMiuTGrJLr9tivCkciB8xHKvHGrZ1iXxQ-EnbXyqSK_b6f4dzLHNfU2KAIxI2TvrvDJeY46CBi899Kjz4CxaMYKJprsSE6EkGBCFMqNW7PMFP-Q4yA:1qIPGd:W9Tlbue3Qe035-yQ-LO6dn2rG1Yas66QRLkLVdG_uYk	2023-07-23 07:55:39.947108+00
4b7anyqsn2n3fjxlo40hy6q6o5sgi8tm	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IWt:sFLNZj40PqY7Qc9M0yy74OjFO2mLWcZnF-X9pbnG7Kc	2023-12-02 10:26:23.976223+00
eqj6icue9ti96zt5gtwl3si4w96v7iu8	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IYF:D0aG8skCBZCiONVOW9Yj1DFljovpiyLk7cELDwO-IU0	2023-12-02 10:27:47.128261+00
qdf398sq430dwfax3ayn7ack1klmfl61	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4Ibl:x786QG7SqMQkJ4JUXJcorlDrBUJw5lFpd7VyjOzD8ho	2023-12-02 10:31:25.590064+00
3jabq9owh420clr8quwo6l28ru72d4kz	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5tcW:GD74F6_A02YfodaOTFzWV2IIPvRxKMzs8NOyArt989A	2023-12-06 20:14:48.655036+00
o1wi7ns5hq8r7titv1j09g6vv8bk5m0e	.eJxVjMEOwiAQRP-FsyELUhY8evcbyAKLVA1NSnsy_rvW9KC3ybw38xSB1qWGtfMcxixO4mhQHH7bSOnObUP5Ru06yTS1ZR6j3BS50y4vU-bHeXf_Dir1-lnbTNY6DWCLUwZRFx5MZOsjeKU0DN9IhAwODSZAVqhSyVrllLwVrzcN4zex:1rBOX8:18iIey7MnGvhDB-cv4Dsh2Znh1ftHtk1ThSwt3beGIE	2023-12-22 00:15:58.430426+00
gbyzxqw79k2278mpa6r9w3fg1659afx8	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5tgO:hU_co9JGqGuItPdFfTCxhmMFtB6f-DexRihsd7TxRPs	2023-12-06 20:18:48.488945+00
s0kri93uqdbpegegtjt7n0t1e1a9b54w	.eJxVjEEOgjAURO_StWkotP3FpXvPQOa3H0FNm1BYGe-uJCx0O--9eakB2zoNW5VlmJM6K2MbdfpdGfEheUfpjnwrOpa8LjPrXdEHrfpakjwvh_t3MKFO3zr61reBpbHkBWAr0bm-6QkMI2kk6ryBiEGQ0SJx6Im4g0tdoAhS7w9F-Tku:1pRWfr:Dh7eTmJ9eTGaROsrq6QtpoXQYGtLPh9omlxMiugSjFA	2023-02-27 11:07:07.791075+00
7v0xshwbtmp2wx4ov8u3pg63ekik3wns	.eJxVjMsOgjAQRf-la0IKfdCydO83NNOZIlVsDVA3xn8XDDFxe86598UAMZe0umeY4xADuXCHOLE-lWmqfrYsYWY9kw9WMQdlHb_ERdpgo-0_9YC3kHZFV0iXXGNO6xx9vSf1YZf6nClMp6P9OxhhGbe11g1HMXhQYtA8oCci6Y0lrxQXXHJtkdAY2XQCQKEN2mvftlIL7Kg17P0BWBZKbA:1pRXH6:4qlGtm1KLdPbD4wblDIAbhsxsr8Vc5H0w4vV4n1EbUE	2023-02-27 11:45:36.936561+00
imt4td0iszwpc50wk6oi95bsk1bwzrm1	.eJxVjcEOwiAQBf-Fc0MoCyX06N1vaGBZLIqQtMWL8d-1pjHxOjN578kcYm1lmx60pJgoTHR3KbOxtJy7n20rLWxkurGOTa5t85dMKXyg7MU_9Q5vVHYVrq5cKsdatiV5vif8sCs_10D5dLR_A7Nb5_1NgzUGQIOU6IUBr8iiBWVjgKhQRh0kDGCicJpIae97MnIQCEqiQPZ6Ax3nSac:1pfzoP:YDif5BmJeBAGBBelfjSWN8ibuLWX8qmPSgmVk91n2Cs	2023-04-08 09:03:45.285133+00
5vwxtw5ox17zkm67e00ivnoj55rmm0ch	.eJxVjMsOgyAURP-FtSHKw4DL7vsN5HK5VFqKiUo3Tf-92pgmZnbnzMybAeJUy-peNKeYKDh6QspsKDXn5m_rQjMbmAHWMAd1HX_EpbBBYc2ZesAHlV2FO5TbxHEq65w83yv8sAu_ToHy5eieDkZYxm1tfQtSCrBgNPg2RtsLVFFoGTphOh2ljVL1kVB7AgWEnUfYQkqh1559vlUoS6M:1qNEIT:pjNOp63CD2Xkm0qTjwmBZEM-WDYl6lmW2eqLx89CXH4	2023-08-05 15:13:29.625315+00
of4xbaioytyonfsebjvvrewt0oejzbfy	.eJxVjcsOgjAUBf-la0KkLeWxdO83NLf3IVUsCVA3xn9XDDFhOzM556UAccpp9U-eo0Qmzw-Io-pTHsfib_PCs-qVW1WhPOR1-BEf6Qu1rY80AN45bYpukK5TiVNa5xjKLSl3u5SXiXg87-1hYIBl2N7QNaESLUHYEKBUGtCKwY40OGwZ6NR2rjIUnJaKTWMNieWuM2LY1er9AYR0S24:1pvI0E:exYbe6G8mrWQa-42mqagDxlwiXIf3u3aA7JbOCKzQDM	2023-05-20 13:31:10.995445+00
tfp6cudswkpjmvqxum2p6tat40bkumvu	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IZa:Q6fA1TdsM1CO1HQS6DP-LcPAKPAAT477vIrJTg2uBDU	2023-12-02 10:29:10.59562+00
bz3oa66xw0mosw4ywa6sckukhujzi64b	.eJxVjEEOgjAURO_StWkotP3FpXvPQOa3H0FNm1BYGe-uJCx0O--9eakB2zoNW5VlmJM6K2MbdfpdGfEheUfpjnwrOpa8LjPrXdEHrfpakjwvh_t3MKFO3zr61reBpbHkBWAr0bm-6QkMI2kk6ryBiEGQ0SJx6Im4g0tdoAhS7w9F-Tku:1qJ5ZK:9guXeS4rotU-PB14-yaBsfZhS3sKZNjPTff_kKbDuoE	2023-07-25 05:05:46.429237+00
6ygdwpzi0gjfmvx7amy0b29gfceyrrbg	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IWv:qlzl-V6f8DW6C9_eXFy8FlZ3ydxKKtTcAap9xxgqx9M	2023-12-02 10:26:25.466899+00
5tngwrd6qr8ilun4cmpg6iiuh33jodmd	.eJxVjEEOwiAQRe_C2hBkBgGX7j0DYWaoVA1NSrsy3l2bdKHb_977L5XyutS09jKnUdRZAaI6_K6U-VHahuSe223SPLVlHklvit5p19dJyvOyu38HNff6rV0okQdE703M_sQFmQIIBnDkScgZA5at9RQyE8QhYPCRwaI7ihCo9wcrgjga:1r6QnY:Os1mgBlRyv7NvOvt6Tpav4s4QI30pUv5no0xq0wl2Dk	2023-12-08 07:40:24.303358+00
29t049x4gnr53sp3ig678kp9llswcqe8	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IYM:aaucSHoNM0z5IcUuqSnlV8uNvEa6C-1LkpIsd2SDsWw	2023-12-02 10:27:54.894987+00
kqkocl6bg35gc4z9ss7pub90mhg3efto	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4Ibm:ks3iqwN2AkBOHbKDkp-MuDY7p-aU1fvol1HYcCvq428	2023-12-02 10:31:26.182094+00
58037wz8fhih1ij2gx7e5a4a9hyctfug	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5tcf:-7Qqtfs1WQi1qGzRffdwQZRaRVxbr3BfqtTvlyb-fkU	2023-12-06 20:14:57.230346+00
r65vslyw5ldo950rzzc7q9usgzxmscwh	.eJxVjMEOwiAQRP-FsyELUhY8evcbyAKLVA1NSnsy_rvW9KC3ybw38xSB1qWGtfMcxixO4mhQHH7bSOnObUP5Ru06yTS1ZR6j3BS50y4vU-bHeXf_Dir1-lnbTNY6DWCLUwZRFx5MZOsjeKU0DN9IhAwODSZAVqhSyVrllLwVrzcN4zex:1rBPza:RNAND3BA4eehHUxHqW8o7QBb6POzETXicEKgsSiUK2Y	2023-12-22 01:49:26.459844+00
g06otifo7kurzym4dokammqdrrk1gii1	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5tgP:OWHN5uQg_o0RwE5t43v1HyIbpHBLSHjU9kdIrqHAVkk	2023-12-06 20:18:49.536828+00
axnqna34f3m2we7937shrxswzgt5dxcn	.eJxVjM0OwiAQhN-FsyGs0AU8evcZmqW7SNVA0p-T8d1tkx50jvN9M2_V07qUfp1l6kdWFwUO1Om3TTQ8pe6IH1TvTQ-tLtOY9K7og8761lhe18P9Oyg0l21tGJOP0GVgEoidt0TWOBJE8hwwmi1sAXMIkhM4JBcMZuudkJxFfb4feDgB:1pRo1U:5P7a3jGriz3vLR6R52t-0GiO1BYm-TlXQ9Bzu2tlRUU	2023-02-28 05:38:36.311045+00
qj1q2w29ei4vvxbcdanbz519g1vyd7i7	.eJxVjMsOwiAURP-FdUMojwIu3fsNhMfFogixLW6M_25rGpPuJufMzBtZ72sri3nBlGKCYOBhU0an0nLu_rbNMKET4k_UIWPbMv6ISWGFvSRH6qy_Q9lUuNlyrdjXskzJ4a2CdzvjSw2Qz3v3cDDaeVzXiupIGBuYjmLQDLYgAwWnHAlCRqU1j0oJ7whRjAruAvAYB2p767QM6PMFJ_BKBw:1pRo6o:xQxphEOASbBriQ_Rcxv24kV9Qmz5CrclEYju_TluxfY	2023-02-28 05:44:06.062606+00
1x6c8fzkwuinwbiu41dochal8umkfpvx	.eJxVjMsOgyAQAP-FsyGsiqjH3vsNZlmWSksh8XVp-u-tjWnidWYyL4FEeU3LsPEUfGA38BNDFH1aYyz-dp15Er3QmyjEgOsy_sgQ3BeWAGdqkR6cduXumG5ZUk7LFKzcE3nYWV6z43g52tNgxHncx6VHj4rrxgC1tiEwrfasaupMCb6qGECrluuOjC-ZwDXWstasFFRkGvH-AEhOSjY:1pg0fl:Plw9gG7Omhb8dnH1kbvj6QauJoClyPrpNKw3M-m0pYM	2023-04-08 09:58:53.712263+00
dimp97zlv8w6kjt8v395uw072uilgoen	.eJxVjMsOgyAUBf-FtTGC8rguu-83EB6XSkshUemm6b9XG9PE7cyc8ybGuVLzql84xxDRa3yamMiYa0rN39YFZzISZUlDtKnr9CM6-g0ygDO1xj0w78rfTb6V1pW8ztG2e9IedmmvxWO6HO3pYDLLtK07BmicANkPVCoBdvCce265VMAs65xC0WEI2EsGziqgg-AgJOW9DRQV-XwBJbBJdw:1qNTel:1Jgc0bzDvR3bnzFoh1OWv-lEz-ZCOdlmdTct5NJv9f0	2023-08-06 07:37:31.338104+00
90bca7use11fbxzehnbc85aozazor5s1	.eJxVjDsOwjAQBe_iGlnY6zgxJX3OEK33gwPIkfKpEHeHSCmgfTPzXmbAbS3Dtsg8jGwuxofGnH7XjPSQuiO-Y71Nlqa6zmO2u2IPuth-YnleD_fvoOBSvnWk2GanXrMKMJI6jxQUKLHHSJ0gn7sUHXCOXp1AG4A1SEqgILEx7w9qAjll:1pvV7k:SUAx9jywkRErhRaGpDCoiNuVSfhvKJ6TbxgMiJ8rjWY	2023-05-21 03:31:48.305174+00
whi1dbdp2trc5vndhjg2iyi9dtyzaf7k	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IZb:J2NpSKwKhQFB9dr4ggsp9UoqNwzI70oyE02GQdruJ2g	2023-12-02 10:29:11.708689+00
gfk55i55qgkj6mq4fif8k5n9ntoc0pj6	.eJxVjEEOgjAURO_StWkotP3FpXvPQOa3H0FNm1BYGe-uJCx0O--9eakB2zoNW5VlmJM6K2MbdfpdGfEheUfpjnwrOpa8LjPrXdEHrfpakjwvh_t3MKFO3zr61reBpbHkBWAr0bm-6QkMI2kk6ryBiEGQ0SJx6Im4g0tdoAhS7w9F-Tku:1qJ5uG:Hsj6QZi5j0IyU8iPnk7OG2x5RJy_M5Y0tc9HCTDgmMQ	2023-07-25 05:27:24.159768+00
vqt7yn7r929fj2hiwglxykeyat1r10l4	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IX1:C4B-8HAAgM6pqLKKw6ZKM65sIzs33_nNNgwFCez1Qts	2023-12-02 10:26:31.958493+00
l107znnpbah5gpmxpjc6sg5ls7a6exn7	.eJxVjEEOwiAQRe_C2hBkBgGX7j0DYWaoVA1NSrsy3l2bdKHb_977L5XyutS09jKnUdRZAaI6_K6U-VHahuSe223SPLVlHklvit5p19dJyvOyu38HNff6rV0okQdE703M_sQFmQIIBnDkScgZA5at9RQyE8QhYPCRwaI7ihCo9wcrgjga:1r6Qow:EersxZenGBBlUJQ3n4xSnfzK_8aFY-0_4Ajjpjy4rl4	2023-12-08 07:41:50.630919+00
l9wibdyxrsmk9rcwb5iydoqod24i82ux	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IYN:knVwR30hQd3USg-Eq45ggfgxuQ6iEsavg-aaM2hfltE	2023-12-02 10:27:55.158327+00
aao69c7qmsocqbuovpw0ynzbya5m2fhr	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4Ibp:XOZ4euzAFJ-JASJR-m_TXqm8G0M4RVXMvfMkl6stFq4	2023-12-02 10:31:29.288679+00
8v1dz2g7hu3ffye2y4in4dk9bo2qrz3u	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5tcp:r_DP2a3hSXLEgsUP9GPNzyv3Yb1_M2te-0WavR4ww2g	2023-12-06 20:15:07.162881+00
2zwh5bbpi0s5cvqhb8zi2mk498780fy0	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1rBQz6:hPh5QROu_zORaa90FvPXdPS0y4RwCGXu_9vEKk9mBSk	2023-12-22 02:53:00.669088+00
ehcfq08nk1wjfcc6uy9ymbcch5d4yp8v	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5tgX:5ccBnNNcPgZbyBzixf80zisvwitiQYk8Z3kpLm0qSa0	2023-12-06 20:18:57.808717+00
bm5gzi6qc82x82sx43yhoenqu0dgdncq	.eJxVjEEOgjAURO_StWkotP3FpXvPQOa3H0FNm1BYGe-uJCx0O--9eakB2zoNW5VlmJM6K2MbdfpdGfEheUfpjnwrOpa8LjPrXdEHrfpakjwvh_t3MKFO3zr61reBpbHkBWAr0bm-6QkMI2kk6ryBiEGQ0SJx6Im4g0tdoAhS7w9F-Tku:1pRoS8:adIenPO9ePR3LK6FMNtv5qDDOUez7KoViEPEtJFMRFs	2023-02-28 06:06:08.984299+00
3psb5q2lwmwtv7o36krmofgi7ok7xxet	.eJxVjMsOwiAUBf-FddPIo0BduvcbCHAvFkVIaHFj_Hdb05h0OzPnvIn1vrS8mBfWGCKCwaeNiZxzS6n72zZjJWciKumIsW2ZfsREWCFV9Eid9Q_Mm4K7zbfS-5KXGl2_Jf1u5_5aANNlbw8Hk52ndR1Y0F5a71BJJiAIpuGkKUcGIIKj3KMULIhhVJJ7RnkYtLODAjduSSCfL1-7Swk:1pRs2I:0aXJ11GxBHcJGF73JqU7dq-8oq-e6QLt10sIj9ugqR4	2023-02-28 09:55:42.200541+00
u96phiwnd80wm9ytkxoiofj8akeo460g	.eJxVjkEOwiAURO_CuiFACy1duvcM5AMfiyIkbdGF8e62pjFx-97MZF4EnCs1r-aBcwwRvcE7xETGXFNqfrYuOJORyCdpiIG6Tl9iot-g4OKfWnA3zLvyV8iXQl3J6xwt3SP0sAs9F4_pdGT_BiZYpq2tebCI2jLWC-ZZAMVa7e2AXctdr61GKwbHZDeowFXnpFJcqABMOh9ge_X-AEpmSjg:1pg0tE:09XuXvtCAXgS113ZKt0FTuBG4i6xcNnlMwpsOFF8rOg	2023-04-08 10:12:48.218862+00
t2cl6gx6b8x5r4eczuexp4vgwf71rdvf	.eJxVjE0OwiAYRO_CuiFQKJQu3XsG8vFnUYSkFDfGu9uaxqS7yXsz80ZgbWl51S-_xBC90_4JMaEpt5S6v23VL2hCvKIOaWjr_CM6ug1S2Z-pAfvweVfuDvlWsC15XaLBewUftuJrcT5dju7pYIY67-thFEQwIYX0I-dBChU44ZQxTpwalQJFBAkWNm2o7dlgBrNlCJ4YRy36fAESlEnI:1pRugl:tmsF-F1upFIL670idKg1n-7amocwtPZ-yuicLT_Fniw	2023-02-28 12:45:39.931709+00
x2nsp0ejsd0rvbiajre0wgvgfcxy738e	.eJxVjMsOgjAQRf-la0IonQq4dO83kJnpVKq1TXi4Mf67YIgJ23POvW-FzHlJc_-SMfggrpcnhqjOaYmx-NtlklGdVcuqUD0u8_AjfXArNFV1pIT8kLQpd8d0yyXnNI-Byi0pdzuV1-wkXvb2cDDgNKxrC1QBWQeAHlAa7Wr2LADWNdaTbzrAlr3RxMBsK2tEk6n1qa6p061Wny9W80p5:1qNWxO:cfb6uXMp3WkPDqlE0NXy8iB5ruIOwXH9Ecg6IntA0KM	2023-08-06 11:08:58.819227+00
ney6iwk2dzstyr73qvor2bjsyd0uc315	.eJxVjMsOgyAURP-FtSHIQ9Fl9_0GA5dLpaWQKHTT9N-rjWnibnLOzLyJAcg1lemFS_AB3YRPEyIZU42x-du64kJGIgtpyGRqmX9kCm6DbS_O1Bp4YNqVu5t0yxRyKkuwdK_Qw670mh3Gy9E9Hcxmnbe1ZRw8U4BcacRWqgGY4qITPfOcS4-i27JEqZkeNHOgjeiHjgstuQXHyOcLKCFJJg:1pRwj0:N7UgEzCQd73jrwgMX2zWsRbp6QffsGpcU3E-HzqjqEQ	2023-02-28 14:56:06.437206+00
efsbs9kd2dscbc7amnayzoj4rbg7x6tg	.eJxVjEEOgjAQRe_SNSFQ2qGwdO8ZmmlnKlUsCVA3xrsLhpiwfe_9_xbo_ZTTal88xxCZLD8xjqJPeRyLv80Lz6IXkEUhLOZ1-BEbaYNSwZk69A9Ou6I7pttU-imtc3TlnpSHXcrrRDxejvZ0MOAybOsWSEMlSQWQHTcqIOjOYKV1zeCgalUwUhtNDVHtAqIn0oYrUIZkCFJ8vjcaSlc:1pwyVr:MM2rPr4WmAxjF0dnn9z78bRZg1fln_eE8m9XChrOAHA	2023-05-25 05:06:47.087838+00
yywsnijtyoict5u7rz7i4tdqw0u59xs0	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IZd:o2mBem6QXCYLK9lKypYqIuEHeVdTTAVE-fPzv-N90dU	2023-12-02 10:29:13.018751+00
cd48t7ion0oxdn4ypvzlptwuf2m0mz58	.eJxVjMEOgjAQRP-lZ9K0CBQ4evcbmu3uItXaRqBejP8uGGLCcd6bmbcAxJTjYl88-cEzWX6AD6KPOYTib_PMk-iFeYpCWMjL-CPW0wpL0x6pA7xz3BTdIF6TxBSXyTu5VeRuZ3lJxOG8dw8HI8zjuq6ZFFOFQ62UqdhpoFIPJ9aG1tw5JNc1Ch1o3ZLBxhmEsjMMpqIaGcXnC2-3S4g:1qJ6XN:jeVZ2pQgulvW3WN_K2x1Zamkd_92PNHLnUgK3oIOZls	2023-07-25 06:07:49.330435+00
r339yrzvy8r0axm3vb9v421kjziylu6u	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IX2:6NwYZrjvaA6CQvGqLBHYs3FsytuxSvINJ1Idlr5xzog	2023-12-02 10:26:32.216088+00
2f844gpyprna0do8rz2vicnevy44z3mt	.eJxVjEEOwiAQRe_C2hBkBgGX7j0DYWaoVA1NSrsy3l2bdKHb_977L5XyutS09jKnUdRZAaI6_K6U-VHahuSe223SPLVlHklvit5p19dJyvOyu38HNff6rV0okQdE703M_sQFmQIIBnDkScgZA5at9RQyE8QhYPCRwaI7ihCo9wcrgjga:1r6QpW:AIl2NJtU3jmuWBDRwfERgCI6enHQ0kUAunv27arE4lU	2023-12-08 07:42:26.442856+00
z2x77xr9etazzjyv2k7qs0q7dyzgadpg	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IYN:knVwR30hQd3USg-Eq45ggfgxuQ6iEsavg-aaM2hfltE	2023-12-02 10:27:55.419926+00
6md8npnbkp6cfmww4kkbyvpnn0i2g57g	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4Ic1:c3Xm3_HcF0XTXU6ELaEhogTxzOflqfzpDgZN0y_0oDI	2023-12-02 10:31:41.949481+00
pgmctje1h4hlxleaiso6jz1xi2qhplni	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5tcr:KgK20VQmwxw3IRAlnf99UypzVfDMGLkss7jxysDNn9Q	2023-12-06 20:15:09.269369+00
p2ljrqveixr84va6092yah1sjfyw62mz	.eJxVjEsOAiEQBe_C2hAQm49L956BNHQjowaSYWZlvLtOMgvdvqp6LxFxXWpcB89xInEWxmhx-F0T5ge3DdEd263L3NsyT0luitzpkNdO_Lzs7t9BxVG_ddAZSqFwtKVk0j4je6s9WQoqOyKCFAjA8ImVQ9aAnAqxsi4x2OLE-wNjMjnU:1rBR7z:B03pvtwrGaGIfV0U4u8q04xNA5-rKux9vFPIaijd0sM	2023-12-22 03:02:11.475954+00
w7ys4ehi4cp7762rrvttv4433xfpndh1	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5tgp:LdcvsBVfioXqB_GntVp6iHPQNI4Vx_jdE8m_5Dw6QNQ	2023-12-06 20:19:15.323184+00
gaw4lxwrvyr4ukc9uwytrlnlaz0ml4yw	.eJxVjDsOwjAQBe_iGlnExmuHkp4zRM_eXRxAiZRPhbg7REoB7ZuZ9zId1qV26yxT17M5m0Tm8DtmlIcMG-E7httoyzgsU5_tptidzvY6sjwvu_t3UDHXb61E7BthuEahJQaf1QPqCIkbxy1AR4nOI1GIOLkilINEKV41tN68PzuaOSw:1pRz1V:6YraESAR0bLC3Cp0wv5x-lKKxnEwyJGsZtTUkJJQkuk	2023-02-28 17:23:21.584698+00
9enhqj4i0373ptlwhqvwsvi9bwhwnrey	.eJxVjEEOgyAUBe_C2hAQBHTZfc9APvCptBYSlW6a3r3amCZuZ-a9NwHvS82rfeGcYsJg8QlpIkOu09T8bV1wJgORlTTEQl3HH7EpbJBreaYO_APzrsId8q1QX_I6J0f3hB52odcScLoc7elghGXc1ppJx7UXUSBjLRjDgSnnRGu8Q3DKGd5hr3vZqWiEbLfYaO2Dir1uOSL5fAE5TEns:1pSAcY:0a3VgXyohSaPjnwdEMkC7ZtssYggI1fWiEekl_OTGCA	2023-03-01 05:46:22.806966+00
jlif0zeduijyax5cyj23w80ff3llfwgy	.eJxVjMsOgjAUBf-la9L0BQWX7v2G5vZxpVrbBKgxMf67YIgJ25k5503AuVLzYp5hihiDN-EBMZFTrik1f1vnMJETaV-kIQbqMv6IiX6FgssjteDuIW_K3yBfC3UlL1O0dEvobmd6KT6k894eDkaYx3VttXVStXLoOwiIHecMrZQD07Z32gEP2nomHCAiHzohhbSATCmFPWoN5PMFWdBKzw:1pg1QQ:joATvKSHU1ax1a92h8NUXE9bFaTlcSDZnqL0bmaaosk	2023-04-08 10:47:06.702379+00
knup2ll7eb0whprmdp3xrk4sicieaedx	.eJxVjMsOgyAURP-FtSGWh4DL7vsNBC-XSkshUXHT9N-rjWnibnLOzLyJAyg1L3bFKYaI3uLLxUT6XFNq_rbOOJGeiJU0xLq6jD9io9_gRckzHRw8Me_KP1y-FwolL1Mc6F6hh53prXhM16N7OhjdPG7rtkMunGESodMCtDDMi4CcSekDC4JxVKB4kIPRIILx2G5RIKgOJARNPl9FGUqe:1pSB21:tVmX3rirJ0YV2KD75iR1C4YOYY1uwHPHUIGINS6FKWM	2023-03-01 06:12:41.865676+00
azwtd941o9bu7i70evetdr102j8ptd2v	.eJxVjEEOgyAUBe_C2hABEXTZfc9AgP-ptBQSlW6a3r3amCZuZ-a9N7Hel5pX88I5hohg8GljImOuKTV_WxecyUg0kIYYW9fpR0yEDYqWnamz_oF5V3C3-VaoL3mdo6N7Qg-70GsBTJejPR1Mdpm2tQoy6FYNSg02KMk59gKc4JyBYE442XcYUPbIAYA7prRCrX3w6IZWdop8vjK4Sk0:1qOt7D:m63qjqpoCnlTbPPLtO5UJmpZ3VtjDWOKn-yuYEtnQR8	2023-08-10 05:00:43.737331+00
4ajwqtx8u9p89jpv3ydlf5hc4qp9cv8r	.eJxVjssOgyAQRf-FtSHyEKTL7vsNZICx0lJIVNw0_fdqY5q4PefO3Psm4H2pebErTnGIGCy-ICZyyTWl5m_rjBO5ELWShlioy_gjNoYNcqnP1IF_Yt5VeEC-F-pLXqbo6B6hh53prQRM1yN7ejDCPG7XKHzrDOs49r3QAFJ3QQXV-yCYFqC0YMNWLpnjrTBMKg4gDBgtjfZiW_X5Ai1qSP8:1pxjYm:kEcLQgYI7sRxHt3Cq6hSQkTljkOdkxp5T8nzUVzT780	2023-05-27 07:20:56.693976+00
xjxqzslgw4kujmlavexmpqebn1piu5zf	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IZe:P8LKSfhHi9CN_E8hWoZTHeVWSe04IzqFVK9GFsdu3FY	2023-12-02 10:29:14.261463+00
8gcj5mec7s4pv02coh1ifnwnl5ioyq48	.eJxVjEEOgjAURO_StWkotP3FpXvPQOa3H0FNm1BYGe-uJCx0O--9eakB2zoNW5VlmJM6K2MbdfpdGfEheUfpjnwrOpa8LjPrXdEHrfpakjwvh_t3MKFO3zr61reBpbHkBWAr0bm-6QkMI2kk6ryBiEGQ0SJx6Im4g0tdoAhS7w9F-Tku:1qJ6jM:yKBUOamJeOUhSZ8hCTwVLmxu5iJEo5gxH8OWy0ivAf4	2023-07-25 06:20:12.072004+00
yeicnlj99frq71nup19hhvdo93vvt64o	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IX7:j13_apo75YxdtBkI-2wnl6pHbABh-V06f_BholFM4r0	2023-12-02 10:26:37.356286+00
zildx3gv471x8efu9mvulfynux4oiauf	.eJxVjEEOwiAQRe_C2hAGChSX7j0DmYFBqoYmpV0Z765NutDtf-_9l4i4rTVunZc4ZXEWZjDi9LsSpge3HeU7ttss09zWZSK5K_KgXV7nzM_L4f4dVOz1W4NX2ltMGpVRNI4lmVCSQqDsfHHEGAJx0D5YBwUBPALmkmkoxA6seH8ANKk47w:1r6QqA:OYzx-YK6i3gObWX3YbOX4sB45EsvGi6gTRBoF0wdToo	2023-12-08 07:43:06.572024+00
j72km1j2f1untut97to10m2gj7kqss4o	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IYN:knVwR30hQd3USg-Eq45ggfgxuQ6iEsavg-aaM2hfltE	2023-12-02 10:27:55.711252+00
xh5lz9nhmi0v4l5cc88cjgsohgsj929o	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IcA:6ch6ouEsy0gd64-uHy5ixlhGZheYwZjug_drHnjvPBQ	2023-12-02 10:31:50.239556+00
lsk5afl8ltdnmr8ivku71jqvfslgnlll	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5tcs:csXNw9xYbyeeB-SmMdA7Iy368GUdUoi0smunXzJyI5k	2023-12-06 20:15:10.690511+00
8e4n1xls10lvsricismnj4yjw85a252z	.eJxVjEsOAiEQBe_C2hAQm49L956BNHQjowaSYWZlvLtOMgvdvqp6LxFxXWpcB89xInEWxmhx-F0T5ge3DdEd263L3NsyT0luitzpkNdO_Lzs7t9BxVG_ddAZSqFwtKVk0j4je6s9WQoqOyKCFAjA8ImVQ9aAnAqxsi4x2OLE-wNjMjnU:1rBR8S:kWTEkjCiP8yurFewuVXcWYvfEMC9p2OboJldSv5-EyE	2023-12-22 03:02:40.234314+00
njhkszxpwqd4irkkyb6l2oxfkzn067as	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5tgq:syURc5irx8OlRPqA191i_wYKbGhcpAE-uiz4cYk5oAI	2023-12-06 20:19:16.326866+00
6ugf63w0u7239ttfkndv58wt8s230uz3	.eJxVjDsOwjAQBe_iGlnExmuHkp4zRM_eXRxAiZRPhbg7REoB7ZuZ9zId1qV26yxT17M5m0Tm8DtmlIcMG-E7httoyzgsU5_tptidzvY6sjwvu_t3UDHXb61E7BthuEahJQaf1QPqCIkbxy1AR4nOI1GIOLkilINEKV41tN68PzuaOSw:1pSJ0c:FRvAJ37UrDfywHoe_tFiAPJ-exZNzGe-XGwDlYwwYhA	2023-03-01 14:43:46.136128+00
wp9hukjylwg625j6kie3ck0hznmn92uf	.eJxVjMsOgjAUBf-la0IofeLSvd_QtLe3Uq1tAlQXxn8XDDFhOzPnvIkFKDUv5olTDBG9wYeNiZxyTan52zrjRE6Ev0hDjK3L-CMm-hVSJY_UWbhj3pS_2XwtLZS8TNG1W9Ludm4vxWM67-3hYLTzuK6ts4EySqnUXkqODjv0jEMQHBTTOFAdgPdac8UQJB9QAAqFou9o70Qgny9VW0pT:1pSK4h:EslX0Z3IEVrH3nvEsrXiciv7_aka2e9U_gh6H3nROjY	2023-03-01 15:52:03.442432+00
an99nbtymvvbgbp6249zfyah7nzjh5m7	.eJxVjEEOgjAQRe_SNWlKpUBZuvcMZGY6lWotCVATY7y7YIgJ2_fe_28BRGNOS__kKfjArucHhCi6lGMs_jbPPIlOmJcoRA95GX6kD26FuqyOFIHunDblbpCuo6QxLVNAuSVyt7O8jI7jeW8PBwPMw7puubGEbPHkFNbgiQhJg7cGrdLNiRzotvTGVy3qWjMoXo1Fp7gxyEZ8volGS8c:1pg6lG:e1AobDJzQZRIFrBiZ_xcsrpRO95vfqY3kwf8yR8Vd5o	2023-04-08 16:28:58.864137+00
dpqqr1pkxj7vnal6ad6hirryz8hr1lnq	.eJxVjUEOgjAQRe_SNSG0DJSydO8ZyLQzlSq2CVBjYry7YogJ2_de_n8JdC7luA4PnoMPTAPfMUyij3mair_NC8-iF_AUhRgwr-OPDIG-UGp9pBbdjeOm6IrxkkqX4joHW25JudulPCfi6bS3h4ERl3F763wFbJVruEKD2EpVQQPotddkrKtJsQQFxmhT60a1YCRZ35BsGajrxPsDSXNJ-g:1pSMQT:ByGUo2wE6UeAaWBEUu5CSf0XCvZt_BGVLW_nRyoo4K4	2023-03-01 18:22:41.223236+00
990bz8sftvokrva2xlq81rfedyym2akw	.eJxVjMsOgjAQRf-la0KYPqCwdO83NEM7lWptE6BujP8uGGLC9pxz75uhtbmk1bxoDj6QM_TEENmQSozV35aFZjYwTaxiBss6_YgJboOi4Wc6on1Q2pW7Y7rl2ua0zmGs96Q-7FJfs6N4OdrTwYTLtK1bjd62EqzGhqPWHDrpFKix76zyvYNWOSkIkJMWGgjAEdcSwTe9skKyzxcsFUmg:1qPSZO:I5o4pPh2K4SsqEyabawo2yQv2cN6mCaNSiBvyuE7DK0	2023-08-11 18:52:10.353174+00
7g7xdrtv90rp0qoz0ytiszl84bqto68h	.eJxVjMsOwiAUBf-FddPwKNC6dO83kAtcLIqQtMXEGP_d1jQm3c7MOW8CzpWaF_PEKYaI3uADYiKnXFNq_rbOOJET6V6kIQbqMv6IiX6FTPdHasHdMW_K3yBfS-tKXqZo2y1pdzu3l-Ixnff2cDDCPK5rlFRQ7jkXvUREBd4zTjUiRaUGRa3SFC2gGoL2VgUumXBKhw4YoLCSfL5OQ0qi:1pScT2:Q4RMZzuorTpOiXhzZeFcMG5pPsXN4R74E4K9qf4weT4	2023-03-02 11:30:24.484047+00
duphu8uhs7wysjcmra0sxlgnz4ffaaan	.eJxVjMsOgjAQRf-la9K0SGlh6d5vINOZqVRrSXjowvjvgiEmbM85974FIA5LnrsnjzFEpo4fEJNo85JS8bfLxKNoRf0Shehgmfsf6SKtsKzckXrAO-dN0Q3ydZA45HmMXm6J3O0kLwNxOu_t4aCHqV_XoXQeyZFu-ITBu8pp5tDo2qEmB8FYRQose1UaT4zaWFIGrToZbYlL8fkCd0xLCw:1pyRyz:W9hSgT2N3fizA05KiQEL58uHjl6-Bj7yWgzYJi_7ZfA	2023-05-29 06:46:57.170675+00
d4gjw0mn6r8gf2811zm3h1szvche746g	.eJxVjEEOgjAQRe_SNSEUS1tYuvcMzXRmKlUsCVAXGu8uGGLC9r33_1sA4pjT4p48xRCZHD8gDqJLeRiKv80zT6IT6iUK4SAv_Y-4SCuUpj1SD3jntCm6QbqOJY5pmaIvt6Tc7VxeRuLhvLeHgx7mfl372hrJlk6NbC3ahtjI2nipraq0rdQJGCVyUOA1tiZYSaFiaisINbHW4vMFQGRKjg:1pTF5X:YFEMa85uznHOOvBiV5UlFz9bUPdITY-zo7113KXWxuk	2023-03-04 04:44:43.32894+00
km43rri5ne6kqc920ivtertyus3pm59d	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IZg:_btDCr43IEC9ItVbeOjWheYfng9uzQbTKgwtLX_jg4U	2023-12-02 10:29:16.334784+00
k09gga8usf0q9o4bc72c6uyijg8tun4d	.eJxdjMsOwiAUBf-FdUO4PErp0r3fQHhaFCFpixvjv9uaxkS3M3POExnnaiurfoQ5xRS8DneTMhpLy7n72raEGY1IENQhbdo6fYhOfoMw_FFr3C2UXfmrKZeKXS3rnCzeE3zYBZ-rD_l0tD8Hk1mmbc2AcACrBgYxUkOIB8m5AunBKT5QIixhXHERlex7x6g3IKMVFGgQNjD0egPXGUia:1pTR1U:Tcjd6rgsv3GbTomUP6NnMlkot5u0c5XkXbTy_-P40bU	2023-03-04 17:29:20.570695+00
82iiinqnh3zovfwjhmvldiaew80eophr	.eJxVjEEOgjAURO_StWkotP3FpXvPQOa3H0FNm1BYGe-uJCx0O--9eakB2zoNW5VlmJM6K2MbdfpdGfEheUfpjnwrOpa8LjPrXdEHrfpakjwvh_t3MKFO3zr61reBpbHkBWAr0bm-6QkMI2kk6ryBiEGQ0SJx6Im4g0tdoAhS7w9F-Tku:1qJPQN:W2Hd8CrYy5bEvZp9hu0yV8jKkay03spxxX1GdXKkNKc	2023-07-26 02:17:51.896465+00
9md4w3c0d5l2rscop4dthn6m2keft5uq	.eJxdjMsOwiAQRf-FdUOgdoC6dO83NAMztShC0ocb47_bmsZEt-ece58CQyhLnrsHj7GPTB3fMSZxzEtK1dcuE4_iKECLSnS4zMOHdJFWqN0f9RhunDdFV8yXIkPJ8xi93BK520meC3E67e3PwYDTsK5Ng1Z7axpWrBw42xqooSWvA0LfK_DO1w4ItDIEqyejDlgray0RMIjXG_ekSSA:1pTapX:7AliPdUKFeWXCItyETJ1BDaBXKvupmQpAbucqjS9qug	2023-03-05 03:57:39.753314+00
mpift4n9lp81pieud6yz42k7copbb7va	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IX9:w2VEf8BkcA1_QnVCdE_ACw54mgW6C9XtUV0gCdCGXCY	2023-12-02 10:26:39.596944+00
2eux3gu6cezcccf3g1zeffngdd2cm4p7	.eJxdjMEOgyAQBf-FsyGLgqLH3vsNZFmg0lpIVHpp-u_VxjRprzPz3pMhUS5pNQ8_xxC9M_6OcWJDKtNUfW1Z_MwGpmpWMYNlHT_ERLdBof-oRbr5tCt3xXTJnHJa52j5nvDDLvycnZ9OR_tzMOIybmvATqJwoutrJYMkT2Sh7xUGBcG31IAAR6gEgcTQQNA1gLCt0B002tXs9QYdbkmp:1pTboZ:splBDza_eNpw3vYwZ7CbUQD8xoSlNuHBtAM6ZYcNiZ0	2023-03-05 05:00:43.149717+00
chlqkzvebwnn3d5um7tnj1ueu11wdlyb	.eJxVjEEOgjAQRe_SNSFMWwRcuvcMzcy0lWptE6BujHcXDDFh-977_y2QOZe0mJebgg_OGvfEEMU5lRirvy2zm8RZDFFUwmBZxh8xwa5Q6fZICfnh0qbsHdMt15zTMgWqt6Te7Vxfs3XxsreHgxHncV2DZK-YvBoUWexAw0DEPZBsG0eegLVE6eHkLDSdblWv5RprDQ0qrzrx-QJZZUoe:1r6TKl:iSJmvqv-r87ynMT9y2Nq0gVCRQtS7g_qtuGpiAzbIBA	2023-12-08 10:22:51.542345+00
5ypljmoz2o37slzqad74f28wna26zfl5	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IYO:ikw_s__BXF6l__qh42AccQLV6uAAgbX4DK7XNVphV1k	2023-12-02 10:27:56.229377+00
librzo3yp5zzgycrc0bh52apaxnmn2gn	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r4IcB:wMBs5RkIVLEhPaVbO4P7kjoYYv_jAplfUQvKVzUXtJs	2023-12-02 10:31:51.812569+00
mpy9de3nln6a22kjyprgs4jijj15khkj	.eJxVjDkOwjAUBe_iGlle4o2SnjNEfwsOoESKkwpxd4iUAto3M--letjW2m9Nln5kdVbeFXX6XRHoIdOO-A7TbdY0T-syot4VfdCmrzPL83K4fwcVWv3WJsQw2BIMOSlIUIBTwk5gQGTM2RUxnbM5shBmSsFDpOSsLz46w0G9P0QoOHE:1r5tcv:WfAqQssUJ4hA7PzEJH68ieB3uFWVDZabhcNgCHKb83c	2023-12-06 20:15:13.17728+00
9jqellivl2h0rrr0nh96nworjvo9yhde	.eJxVjEEOgjAQRe_SNSGFDhZYuvcMZJiZShVbA9SN8e6CISZs33v_vxUSxRSW7iWTd164kwf6UbUhjWP2t2mWSbWqeapMdZiW4Uc6zys00Bxpj3SXsCm-YbjGnGJYJt_nW5Lvds4vkWU87-3hYMB5WNdUO0vgegJNlbUshQCZomBtxGhHbGwB4MyJHRnUZBiJ66YEsKjLvlKfL2ybSvA:1rBTNA:hw-0i-7T5qcS2SnpcCN0Px431LO44Zxz-1_YqK3DJfg	2023-12-22 05:26:00.714703+00
\.


--
-- Data for Name: marketplace_brand; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.marketplace_brand (id, name, is_deleted) FROM stdin;
2	Mylopaws	f
6	Pet Crux	f
7	Billy's Cat Litter	f
8	Pet Chefin	f
9	Pawfectly Made	f
12	Pawtbelly	f
15	Pawtbelly	t
13	Star Pups	t
11	Aruani Petstop	t
10	Wags n Wonder	t
5	Snuggle Suites	t
4	Paws Retreat	t
1	Fluffy Paws Resorts	t
3	Pet Boro	t
17	DnD	f
16	Bowl & Pet	f
14	The Barkery	f
\.


--
-- Data for Name: marketplace_category; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.marketplace_category (id, name, description, category_img, parent_id) FROM stdin;
2	Travel	Now travel seamlessly with your furball. Book your ride on Mylopaws & get ready for a fun ride!	category/1_HG6O0s3.png	\N
1	Cat Experiences	Click on this to shop anything & everything for your cat, from grooming to discounted litters, from boarding to furniture, from fashion to vaccinations. We will take care of all your cat's experiences.	category/11_IhSSDvu.png	\N
4	Cat Litter	Is getting monthly litter supply becoming tedious and expensive? Do you want to save big and get it delivered to your doorstep with ease? Then, think no more. Try a hassle free shopping for your feline furball.	category/2008.i126.003.cat_growth_stages-04.jpg	1
5	Home Grooming	Book a hassle-free and comfortable grooming session for your feline friend with Mylopaws.	category/3_z75fpq8.png	1
6	Cat Food	Shop anything & everything related to your feline furball's diet! At Mylopaws, find a comprehensive & curated set of options to make your cat's meal healthy, nutritious & full of love	category/4_f9kH6VS.png	\N
9	Intracity - BLR	Now travel anywhere and everywhere within Bangalore with our cab partners. We have an amazing set of animal loving cab partners who will be the perfect riding companions for your furball. You can ride with your furball or have your furball travel safely with us alone.\r\n\r\nWe promise extreme love & care for your paw & hence, we will ensure that your paw travels in the cabs exactly like a human travels.\r\n\r\nHappy Riding!	category/6.png	2
10	Outstation - BLR	Now travel anywhere and everywhere across India from Bangalore with Mylopaws. We have an amazing set of animal loving cab partners who will be the perfect riding companions for your furball. We understand that a long trip involves and requires a lot of care & we are ready to provide that to you & your furball. After completing 150+ outstations in just 5 months of our operations, we have the experience to handle your long journey. So, plan with us!\r\n\r\nWe promise extreme love & care for your paw & hence, we will ensure that your paw travels in the cabs exactly like a human travels.\r\n\r\nHappy Riding!	category/9_LZxOY4E.png	2
11	Air Travel	We know the extreme hassle for doing an airline travel with your pet. Its not easy and it requires a great deal of preparation, documents as well as things that are not easy to acquire. So, fear not - Mylopaws brings you an end-to-end solution for you to sit back, relax & let our team plan for you.\r\n\r\nWe will get you the documents, the pee pads, the crate, the vaccination & fit to fly certificates - Everything! Trust us & be prepared to fly comfortably with your pet.\r\n\r\nBook with a nominal amount now to get a call from our team!	category/Air_travel.jpg	2
12	Train Travel	We know the extreme hassle for doing a train travel with your pet. Its not easy and it requires a great deal of preparation, documents as well as things that are not easy to acquire. So, fear not - Mylopaws brings you an end-to-end solution for you to sit back, relax & let our team plan for you.\r\n\r\nWe will get you the documents, the pickup from your home to the train station, a helper, the train tickets & orange pass- Everything! \r\n\r\nTrust us & be prepared to fly comfortably with your pet. Book with a nominal amount now to get a call from our team!	category/pet-in-train-16622267833x2.jpg	2
3	Dog Boarding	Click here to shop anything & everything for your furball. Be it from boarding to grooming, fashion to toys, leashes to vaccinations. We will fill everything that your furball experiences with love & care. Give us a try !	category/2_ctTQv9Y.png	\N
19	Fresh Food	Now, treat your sweet little furball with a dose of fresh food every day with our most curated & crafted brands bringing you the best quality with love & care. Shop on Mylopaws now to get started on a fun filled and happy journey with your furball.	category/download.jpeg	8
13	Koramangala	We bring a cool portfolio of hassle free boarders who will take care of your paws while you are away. Book with your favourite boarding now at Mylopaws	category/5.png	3
7	Whitefield	We bring a cool portfolio of hassle free boarders who will take care of your paws while you are away. Book with your favourite boarding now at Mylopaws	category/2_daNLHQE.png	3
14	Sarjapur	We bring a cool portfolio of hassle free boarders who will take care of your paws while you are away. Book with your favourite boarding now at Mylopaws	category/1_OEA2Dij.png	3
15	Hobli	We bring a cool portfolio of hassle free boarders who will take care of your paws while you are away. Book with your favourite boarding now at Mylopaws	category/4_U8IBcH2.png	3
16	Hormavu	We bring a cool portfolio of hassle free boarders who will take care of your paws while you are away. Book with your favourite boarding now at Mylopaws	category/6_I3vOVwZ.png	3
17	Dog Experiences	Explore a wide range of products and services for your beloved pet by clicking here. Whether it's boarding, grooming, fashion, toys, leashes, or vaccinations, we've got everything to ensure your furball's experiences are filled with love and care. Give us a chance to cater to your pet's needs!	category/dog-2848295_1280.jpg	\N
8	Dog Food	A dog's diet is an art, not a science. We, at Mylopaws know that and hence, we bring you a curated set of options lined up to make your furball's diet balanced & full of love.	category/dog-food-5168940_1280.jpg	\N
20	Treats	Dog treats are snacks designed for dogs, commonly used in training or as rewards. It's crucial to choose treats that match a dog's nutritional needs, and moderation is key to preventing overfeeding. Consulting with a vet ensures the treats are suitable for the dog's health. We at Mylopaws make sure that your furball gets the best quality of treats.	category/dog-treats-6870910_1280.jpg	8
23	Baked	Pup cakes are dog-friendly cupcakes made with safe ingredients like dog-friendly flour, fruits, and vegetables. Popular for celebrating dogs' special occasions, these treats are a creative and indulgent alternative to traditional cakes.	category/pexels-sam-lion-5732443.jpg	8
22	Supplements	Supplements for dogs provide various benefits, including support for joint, skin, and coat health, digestive well-being, immune system strength, weight management, cognitive function, allergy relief, dental health, and overall vitality.	category/pexels-ready-made-3850790.jpg	8
21	Dehydrated Treats	Dehydrated dog treats are beneficial due to nutrient retention, concentrated natural flavors, and suitability for dogs with sensitivities. Their chewy texture promotes dental health, and they offer convenience with a longer shelf life. Ideal for training, these treats often have single, identifiable ingredients, ensuring simplicity and moderation in feeding. Consulting with a veterinarian is recommended for proper integration into a dog's diet.	category/beef-6565724_1280.jpg	8
24	Dry Food	Now complete your furball's diet with a healthy & wholesome list of dry foods	category/dog-food-5168940_1280_fMCFI5c.jpg	8
25	Pharmacy	Now buy your OTC medicines with the click of a button	category/Pharmacy.jpg	17
26	Artwork	Now interact with an array of artists for a fun filled time with your furball	category/StockSnap_KDFVIYEYB2.jpg	17
27	Artwork	Now interact with amazing artists to have a fun filled & memorable moments with your furball	category/StockSnap_KDFVIYEYB2_UshoV79.jpg	1
28	Toys & Accessories	Browse & find cool & innovative solutions for your furball. We will keep bringing great mind stimulating & utility focussed products that will make your furball's life easy, fun & engaging	category/mathew-coulton-ZnHEa8mHOxw-unsplash_1.jpg	17
29	Toys & Accessories	Browse & find cool & innovative solutions for your furball. We will keep bringing great mind stimulating & utility focussed products that will make your furball's life easy, fun & engaging	category/manja-vitolic-PKb5MU9ROe8-unsplash_1.jpg	1
18	New Paws	Do you want to have a pet but are scared and confused since you don't know if you will be able to handle a pet with your current lifestyle? If yes, you have the right book in your hands. Pawprints of Love is a 30-day journey that we go on with you and your pawchild, holding your hand at every step of the way to create a strong and tight bond with your new furry\r\nfamily member. All you have to do is wake up every day, follow this book, and at the end of this journey, we assure you that you will find yourself in a space with your paw family filled with abundant love and happiness, with efficient skills to seamlessly manage and nurture your pet. Let's make your paw family together!	category/pawprints_flat_lay_5_1.png	17
30	Grooming	Now buy new products being launched to keep your furball grooming the best !	category/j-balla-photography-F57xLufncj8-unsplash.jpg	17
31	Grooming	Now buy new products being launched to keep your feline furball grooming the best !	category/reba-spike-PEQIIwnIGdo-unsplash.jpg	1
32	Cleanup	We know that a clean home is a safe home for your pet and we are bringing the best solutions for you to keep it spotless.	category/towfiqu-barbhuiya-ho-p7qLBewk-unsplash_1.jpg	17
33	Cleanup	We know that a clean home is a safe home for your pet and we are bringing the best solutions for you to keep it spotless.	category/towfiqu-barbhuiya-ho-p7qLBewk-unsplash_1_LAxvwq7.jpg	1
\.


--
-- Data for Name: marketplace_product; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.marketplace_product (id, name, description, price, quantity, weight, static_id, product_type, product_img, is_deleted, brand_id, category_id, seller_id, weight_unit_id) FROM stdin;
11	SUV upto 20 KM	Ride with your pet comfortably in a hatchback with an animal loving driver & supplies kept for a seamless journey. At Mylopaws, we do everything to provide love & care to your furball and a peaceful & loving travel is what we aim for here.\r\n\r\nBook this 20 KM package to travel anywhere from your pickup location up to 20 KM. If you want to travel above 20 KM, please book a bigger package.\r\n\r\nOnce you complete the booking, our team will be in touch to manage your booking and help you with your end-to-end travel.\r\n\r\nHappy riding!	500.00	1	1	338d19f9-e49d-4ea1-9e2e-8be53e304279	t	productsList/9_2PZNbvp.png	f	2	9	330	3
4	Hatchback upto 15 KM	Ride with your pet comfortably in a hatchback with an animal loving driver & supplies kept for a seamless journey. At Mylopaws, we do everything to provide love & care to your furball and a peaceful & loving travel is what we aim for here.\r\n\r\nBook this 15 KM package to travel anywhere from your pickup location up to 15 KM. If you want to travel above 15 KM, please book a bigger package.\r\n\r\nOnce you complete the booking, our team will be in touch to manage your booking and help you with your end-to-end travel.\r\n\r\nHappy riding!	500.00	1	1	8587b195-0108-43f7-b4f8-439e0c32d231	t	productsList/2_jRzH5S2.png	f	2	9	330	3
3	Hatchback upto 10 km	Ride with your pet comfortably in a hatchback with an animal loving driver & supplies kept for a seamless journey. At Mylopaws, we do everything to provide love & care to your furball and a peaceful & loving travel is what we aim for here.\r\n\r\nBook this 10 KM package to travel anywhere from your pickup location up to 10 KM. If you want to travel above 10 KM, please book a bigger package.\r\n\r\nOnce you complete the booking, our team will be in touch to manage your booking and help you with your end-to-end travel.\r\n\r\nHappy riding!	250.00	1	1	98664f2d-b0a3-4502-bf66-9fba38bc7e11	t	productsList/1_mcPkUrq.png	f	2	2	330	3
5	Hatchback upto 20 KM	Ride with your pet comfortably in a hatchback with an animal loving driver & supplies kept for a seamless journey. At Mylopaws, we do everything to provide love & care to your furball and a peaceful & loving travel is what we aim for here.\r\n\r\nBook this 20 KM package to travel anywhere from your pickup location up to 20 KM. If you want to travel above 20 KM, please book a bigger package.\r\n\r\nOnce you complete the booking, our team will be in touch to manage your booking and help you with your end-to-end travel.\r\n\r\nHappy riding!	500.00	1	1	acc7872b-e46e-443f-b7fb-bffb5ca9ddae	t	productsList/3_r8BfwA5.png	f	2	9	330	3
6	Hatchback upto 25 KM	Ride with your pet comfortably in a hatchback with an animal loving driver & supplies kept for a seamless journey. At Mylopaws, we do everything to provide love & care to your furball and a peaceful & loving travel is what we aim for here.\r\n\r\nBook this 25 KM package to travel anywhere from your pickup location up to 25 KM. If you want to travel above 25 KM, please book a bigger package.\r\n\r\nOnce you complete the booking, our team will be in touch to manage your booking and help you with your end-to-end travel.\r\n\r\nHappy riding!	500.00	1	1	7824a762-cae7-4e6a-9dc8-0ed72e75e7f0	t	productsList/4_Ofu5Ej7.png	f	2	9	330	3
7	Hatchback upto 30 KM	Ride with your pet comfortably in a hatchback with an animal loving driver & supplies kept for a seamless journey. At Mylopaws, we do everything to provide love & care to your furball and a peaceful & loving travel is what we aim for here.\r\n\r\nBook this 30 KM package to travel anywhere from your pickup location up to 30 KM. If you want to travel above 30 KM, please book a bigger package.\r\n\r\nOnce you complete the booking, our team will be in touch to manage your booking and help you with your end-to-end travel.\r\n\r\nHappy riding!	500.00	1	1	425ea56b-228f-4503-98fd-426b86f01c8a	t	productsList/5.png	f	2	9	330	3
8	Hatchback above 30 KM	Ride with your pet comfortably in a hatchback with an animal loving driver & supplies kept for a seamless journey. At Mylopaws, we do everything to provide love & care to your furball and a peaceful & loving travel is what we aim for here.\r\n\r\nBook this package to travel anywhere from your pickup location above 30 KM.\r\n\r\nOnce you complete the booking, our team will be in touch to manage your booking and help you with your end-to-end travel.\r\n\r\nHappy riding!	750.00	1	1	a7f8a730-a47e-4373-8d86-7685281ed8e1	t	productsList/6_XpoUiZU.png	f	2	9	330	3
9	SUV upto 10 KM	Ride with your pet comfortably in a hatchback with an animal loving driver & supplies kept for a seamless journey. At Mylopaws, we do everything to provide love & care to your furball and a peaceful & loving travel is what we aim for here.\r\n\r\nBook this 10 KM package to travel anywhere from your pickup location up to 10 KM. If you want to travel above 10 KM, please book a bigger package.\r\n\r\nOnce you complete the booking, our team will be in touch to manage your booking and help you with your end-to-end travel.\r\n\r\nHappy riding!	300.00	1	1	e11703e3-cace-41e3-847b-556bf4be3c5c	t	productsList/7_Cn7mbfU.png	f	2	9	330	3
10	SUV upto 15 KM	Ride with your pet comfortably in a hatchback with an animal loving driver & supplies kept for a seamless journey. At Mylopaws, we do everything to provide love & care to your furball and a peaceful & loving travel is what we aim for here.\r\n\r\nBook this 10 KM package to travel anywhere from your pickup location up to 10 KM. If you want to travel above 10 KM, please book a bigger package.\r\n\r\nOnce you complete the booking, our team will be in touch to manage your booking and help you with your end-to-end travel.\r\n\r\nHappy riding!	300.00	1	1	5cac4f67-3f58-4815-ba7b-9ab555936842	t	productsList/8_M304M6Y.png	f	2	9	330	3
12	SUV upto 25 KM	Ride with your pet comfortably in a hatchback with an animal loving driver & supplies kept for a seamless journey. At Mylopaws, we do everything to provide love & care to your furball and a peaceful & loving travel is what we aim for here.\r\n\r\nBook this 25 KM package to travel anywhere from your pickup location up to 25 KM. If you want to travel above 25 KM, please book a bigger package.\r\n\r\nOnce you complete the booking, our team will be in touch to manage your booking and help you with your end-to-end travel.\r\n\r\nHappy riding!	500.00	1	1	4412e20c-4f46-4ea2-aa1d-3ca476006bf6	t	productsList/10_GTOekNA.png	f	2	9	330	3
1	test	test cat	1.00	1	1	a51bdc67-afe9-493e-b15c-db0c19a481ce	t	productsList/Screenshot_2023-10-25_053851.png	t	1	1	329	1
13	SUV upto 30 KM	Ride with your pet comfortably in a hatchback with an animal loving driver & supplies kept for a seamless journey. At Mylopaws, we do everything to provide love & care to your furball and a peaceful & loving travel is what we aim for here.\r\n\r\nBook this 30 KM package to travel anywhere from your pickup location up to 30 KM. If you want to travel above 30 KM, please book a bigger package.\r\n\r\nOnce you complete the booking, our team will be in touch to manage your booking and help you with your end-to-end travel.\r\n\r\nHappy riding!	750.00	1	1	6e913c08-195d-453e-b521-dc6ce105155e	t	productsList/11_MWU1gqv.png	f	2	9	330	3
14	SUV above 30 KM	Ride with your pet comfortably in a hatchback with an animal loving driver & supplies kept for a seamless journey. At Mylopaws, we do everything to provide love & care to your furball and a peaceful & loving travel is what we aim for here.\r\n\r\nBook this 30 KM package to travel anywhere from your pickup location for a travel distance for more than 30 KM.\r\n\r\nOnce you complete the booking, our team will be in touch to manage your booking and help you with your end-to-end travel.\r\n\r\nHappy riding!	750.00	1	1	8cf7df49-b5eb-4a48-9715-54558adcdd31	t	productsList/12_hwQpPqH.png	f	2	9	330	3
15	Complete Air Travel	We know the extreme hassle for doing an airline travel with your pet. Its not easy and it requires a great deal of preparation, documents as well as things that are not easy to acquire. So, fear not - Mylopaws brings you an end-to-end solution for you to sit back, relax & let our team plan for you.\r\n\r\nWe will get you the documents, the pee pads, the crate, the vaccination & fit to fly certificates - Everything! Trust us & be prepared to fly comfortably with your pet.\r\n\r\nBook with a nominal amount now to get a call from our team!	100.00	1	1	daaed9ac-6e75-445a-9aa8-bd03c1aafca3	t	productsList/Hatchback.png	f	2	11	330	3
16	Handler & Helper	We know the extreme hassle for doing an airline travel with your pet. Its not easy and you need a handler & helper who can manage your pet for the entire journey. We have a crew of absolutely amazing animal lovers who can be a great companion for you & your pet on any air travel. \r\n\r\nBook with a nominal amount now to get a call from our team and we will assign a handler/helper for your travel.	500.00	1	1	28fd867e-31e0-4818-87c7-ad24fce79d93	t	productsList/14_AxkR08a.png	f	2	11	330	3
17	Cage (on Rent)	We know the extreme hassle for doing an airline travel with your pet. One of the biggest requirements is a cage which is approved by airlines. We bring a host of options for airline approved cages which you can rent for a per trip charge of Rs 1,000.\r\n\r\nThere will be a security deposit of 5,000 that will be kept with us and we will refund the rest of the amount back to you once you hand over the cage back to us.\r\n\r\nIf there is any material damage to the cage such that it is no longer fit for another travel, we will be forfeiting your deposit made to us.\r\n\r\nRent now to avail the cage	1000.00	1	1	c9359840-7359-41bc-9ff4-b111f16813fc	t	productsList/15.png	f	2	11	330	3
18	Handler & Helper	We know the extreme hassle for doing an train travel with your pet. Its not easy and you need a handler & helper who can manage your pet for the entire journey. We have a crew of absolutely amazing animal lovers who can be a great companion for you & your pet on any train travel. \r\n\r\nBook with a nominal amount now to get a call from our team and we will assign a handler/helper for your travel.	500.00	1	1	33864e23-0eb7-4f04-bd32-e36bfb5cf6e1	t	productsList/14_bt2G2jG.png	f	2	12	330	3
19	Complete Train Travel	We know the extreme hassle for doing a train travel with your pet. Its not easy and it requires a great deal of preparation, documents as well as things that are not easy to acquire. So, fear not - Mylopaws brings you an end-to-end solution for you to sit back, relax & let our team plan for you.\r\n\r\nWe will get you the documents, the pickup from your home to the train station, a helper, the train tickets & orange pass- Everything! \r\n\r\nTrust us & be prepared to fly comfortably with your pet. Book with a nominal amount now to get a call from our team!	500.00	1	1	4018a0bf-505f-4c44-b20b-ac721148f5cf	t	productsList/Hatchback_7K4YZU0.png	f	2	12	330	3
2	Time4Tuna	Purr! Purr! Purr! Its Time4Tuna.\r\n\r\nDid you know that Tuna is also a great source of omega-3 essential fatty acids EPA and DHA, which can contribute to overall skin and coat health and may also help improve inflammatory conditions for your furball. Mylopaws TimeTuna is carefully processed to maintain its natural freshness and flavor along with no added colors and preservatives. Grab Time4Tuna now!	117.00	1	85	3369780a-a3f4-4f91-bdf1-b7d3c5c8963d	f	productsList/WhatsApp_Image_2023-11-17_at_12.06.02_e9eae7a5.jpg	t	2	6	330	2
24	Platinum Homestay - Medium Paw	Hello Pet Parent!\r\n\r\nWe, at Mylopaws are trying our best to make your boardings selection hassle free & easy to navigate. Hence, we bring certain standard amenities for the homestay of your furball in this gold package:\r\n\r\n1. Diet: <To be input>\r\n2. Exercise: <To be input>\r\n3. Checks: <To be input>\r\n4. Aggression Levels acceptable: <To be input>\r\n\r\nThe per day charges for the boarding will be Rs 900 per day for a medium paw and the booking charge paid on Mylopaws platform will be adjusted in the overall charge payble for the boarding.\r\n\r\nHappy Pawparenting!	900.00	1	20	8057d990-3510-468d-baf2-8bccd103dd28	t	productsList/21.png	f	2	14	330	1
26	Resortstay - Small Paw	Hello Pet Parent!\r\n\r\nWe, at Mylopaws are trying our best to make your boardings selection hassle free & easy to navigate. Hence, we bring certain standard amenities for the resortstay of your furball in this gold package:\r\n\r\n1. Diet: <To be input>\r\n2. Exercise: <To be input>\r\n3. Checks: <To be input>\r\n4. Aggression Levels acceptable: <To be input>\r\n\r\nThe per day charges for the boarding will be Rs 800 per day for a small paw and the booking charge paid on Mylopaws platform will be adjusted in the overall charge payble for the boarding.\r\n\r\nHappy Pawparenting!	800.00	1	10	3d129a36-e127-40bd-bbd1-7a2418b859cd	t	productsList/23_HL1kti7.png	f	2	14	330	1
21	Gold Homestay - Medium Paw	Hello Pet Parent!\r\n\r\nWe, at Mylopaws are trying our best to make your boardings selection hassle free & easy to navigate. Hence, we bring certain standard amenities for the homestay of your furball in this gold package:\r\n\r\n1. Diet: Personalised diet based on the daily food habit of your pawsome friend.\r\n2. Exercise: Leash free run in the morning and evening. And 2 times normal walk based on the walk timing of the baby.\r\n3. Checks: Parent inspections allowed with 2 hour prior intimation.\r\n4. Aggression Levels acceptable: Friendly to mild aggressive paws are welcome.\r\n\r\nThe per day charges for the boarding will be Rs 750 per day for a medium paw and the booking charge paid on Mylopaws platform will be adjusted in the overall charge payble for the boarding.\r\n\r\nHappy Pawparenting!	750.00	1	25	228d81a0-2b0e-42ed-b998-ad114151b211	t	productsList/18.png	f	2	14	330	1
28	Resortstay - Large Paw	Hello Pet Parent!\r\n\r\nWe, at Mylopaws are trying our best to make your boardings selection hassle free & easy to navigate. Hence, we bring certain standard amenities for the resortstay of your furball in this gold package:\r\n\r\n1. Diet: <To be input>\r\n2. Exercise: <To be input>\r\n3. Checks: <To be input>\r\n4. Aggression Levels acceptable: <To be input>\r\n\r\nThe per day charges for the boarding will be Rs 900 per day for a large paw and the booking charge paid on Mylopaws platform will be adjusted in the overall charge payble for the boarding.\r\n\r\nHappy Pawparenting!	900.00	1	30	61e0bbf2-fc47-49c3-9369-4793e98757f8	t	productsList/25_B24pR7v.png	f	2	14	330	1
23	Platinum Homestay - Small Paw	Hello Pet Parent!\r\n\r\nWe, at Mylopaws are trying our best to make your boardings selection hassle free & easy to navigate. Hence, we bring certain standard amenities for the homestay of your furball in this gold package:\r\n\r\n1. Diet: <To be input>\r\n2. Exercise: <To be input>\r\n3. Checks: <To be input>\r\n4. Aggression Levels acceptable: <To be input>\r\n\r\nThe per day charges for the boarding will be Rs 750 per day for a small paw and the booking charge paid on Mylopaws platform will be adjusted in the overall charge payble for the boarding.\r\n\r\nHappy Pawparenting!	750.00	1	10	cb27bfb3-ef48-4511-9614-1dde671c0443	t	productsList/20.png	f	2	14	330	1
20	Gold Homestay - Small Paw	Hello Pet Parent!\r\n\r\nWe, at Mylopaws are trying our best to make your boardings selection hassle free & easy to navigate. Hence, we bring certain standard amenities for the homestay of your furball in this gold package:\r\n\r\n1. Diet: Personalised diet based on the daily food habit of your pawsome friend.\r\n2. Exercise: Leash free run in the morning and evening. And 2 times normal walk based on the walk timing of the baby.\r\n3. Checks: Parent inspections allowed with 2 hour prior intimation.\r\n4. Aggression Levels acceptable: Friendly to mild aggressive paws are welcome.\r\n\r\nThe per day charges for the boarding will be Rs 650 per day for a small paw (5-10 Kgs) and the booking charge paid on Mylopaws platform will be adjusted in the overall charge payable for the boarding.\r\n\r\nHappy Pawparenting!	650.00	1	10	01cd9241-cd21-4600-bfcc-8769589210f6	t	productsList/17.png	f	2	14	330	1
22	Gold Homestay - Large Paw	Hello Pet Parent!\r\n\r\nWe, at Mylopaws are trying our best to make your boardings selection hassle free & easy to navigate. Hence, we bring certain standard amenities for the homestay of your furball in this gold package:\r\n\r\n1. Diet: Personalised diet based on the daily food habit of your pawsome friend.\r\n2. Exercise: Leash free run in the morning and evening. And 2 times normal walk based on the walk timing of the baby.\r\n3. Checks: Parent inspections allowed with 2 hour prior intimation.\r\n4. Aggression Levels acceptable: Friendly to mild aggressive paws are welcome.\r\n\r\nThe per day charges for the boarding will be Rs 850 per day for a small paw and the booking charge paid on Mylopaws platform will be adjusted in the overall charge payble for the boarding.\r\n\r\nHappy Pawparenting!	850.00	1	30	10aadfa3-0887-4965-8c1d-e3fdf145827d	t	productsList/19.png	f	2	14	330	1
27	Resortstay - Medium Paw	Hello Pet Parent!\r\n\r\nWe, at Mylopaws are trying our best to make your boardings selection hassle free & easy to navigate. Hence, we bring certain standard amenities for the resortstay of your furball in this gold package:\r\n\r\n1. Diet: <To be input>\r\n2. Exercise: <To be input>\r\n3. Checks: <To be input>\r\n4. Aggression Levels acceptable: <To be input>\r\n\r\nThe per day charges for the boarding will be Rs 850 per day for a medium paw and the booking charge paid on Mylopaws platform will be adjusted in the overall charge payble for the boarding.\r\n\r\nHappy Pawparenting!	850.00	1	20	f5a414c6-1406-4e50-94f9-d7e4d736a807	t	productsList/24_wi8W8LD.png	f	2	14	330	1
25	Platinum Homestay - Large Paw	Hello Pet Parent!\r\n\r\nWe, at Mylopaws are trying our best to make your boardings selection hassle free & easy to navigate. Hence, we bring certain standard amenities for the homestay of your furball in this gold package:\r\n\r\n1. Diet: <To be input>\r\n2. Exercise: <To be input>\r\n3. Checks: <To be input>\r\n4. Aggression Levels acceptable: <To be input>\r\n\r\nThe per day charges for the boarding will be Rs 1000 per day for a large paw and the booking charge paid on Mylopaws platform will be adjusted in the overall charge payble for the boarding.\r\n\r\nHappy Pawparenting!	1000.00	1	30	752130b5-6e43-481b-8885-447f167c9851	t	productsList/22.png	f	2	14	330	1
29	Chicken Meal	This food has un-fussed many fussy eaters. No filler carbs are like soy, wheat, corn are used, hence dogs become leaner, active and their coat shines. Dogs love to eat daily, and parents find poop to reduce half in size and smell. All our products are specially vacuum packaged to retain the taste, freshness, and nutrition!\r\n\r\nThis is a physical pouch 250gm*4 = 1kg.\r\n\r\nNote:- All foods need refrigeration since we do not add any preservatives. But you can serve it hot or cold, depends on your dog's preference.	350.00	1	1	1c62e32a-75b5-4d75-b974-ba1cb42e2672	f	productsList/chicken__ingredients.JPG	f	12	19	347	1
31	Bonver	Pawsome meal for all kind of breads most lovable food for your furries.\r\n\r\nTotal of 4 packs * 250g = 1 KG\r\n\r\nMain ingredients: Human grade Bone less Chicken, Liver, Eggs, Red rice, Turmeric our special Nutri Mix.	490.00	1	1	423c933c-586e-4237-874d-bba1356dda23	f	productsList/new_liver_recipe.jpg	f	12	19	347	1
30	Amazing multiprotein Combo	Here is a combo if your highness wants a taste of all! Try out the combo pack of all our 8 different recipes each pack containing 250gm of PawtBelly LITE, Veggie-Free, Chicken Meal, Chunks Meal, Grain Free Meal, Gizzardoats Meal, Fish Meal, Lamb Meal.\r\n\r\nTotal of 8 packs * 250g = 2KG\r\n\r\nStorage: -\r\n-> Once you receive the package immediately need to be refrigerated below 4° Celsius since we do not add any Chemicals or Preservatives.\r\n-> But you can serve it hot or cold, depends on your dog's preference.\r\n-> Pouches are not microwave - safe, please don't use directly in oven.\r\n-> Once pouches is opened its should be served immediately if any leftover then refrigerate un-used meal and use within 12 hours.\r\n-> Don't use if the pouch is puffed/blotted or leaking.	1001.00	1	2	71c29085-58b5-49d2-ac15-ff56869007a3	f	productsList/multi_protein_trail.jpg	f	12	19	347	1
32	Bangalore to Outstation	Introducing our premium 7-seater pet transportation service – the ultimate solution for pet owners who prioritize comfort, safety, and convenience for their furry companions. Our spacious vehicles ensure that your pets travel in style while enjoying a stress-free journey.\r\n\r\nKey Features:\r\n\r\nAmple Seating Space: Our 7-seater pet vehicles boast generous seating arrangements, allowing your pets to move around comfortably during the journey and ensuring they have sufficient space to sit, lie down, and explore.\r\n\r\nSecure Restraints: Safety is our top priority. Our vehicles are equipped with harnesses and seat belts, ensuring that your pets remain secure and protected throughout the entire ride. These restraints are designed to accommodate pets of various sizes, providing peace of mind for pet owners.\r\n\r\nClimate Control: Our vehicles are equipped with advanced climate control systems to maintain a comfortable temperature for your pets, regardless of external weather conditions. This feature is crucial to ensure your pets stay cool and relaxed, especially during hot summer months or chilly winter days.\r\n\r\nLarge Viewing Windows: Pets love to observe the world around them, and our 7-seater vehicles feature large, pet-friendly windows that allow them to enjoy the scenery during the journey. These windows are designed to provide optimal visibility and natural light, contributing to a positive and enjoyable travel experience for your pets.\r\n\r\nProfessional and Caring Staff: Our dedicated and trained staff members are passionate about providing the best possible experience for your pets. They understand the unique needs of animals during transportation and are committed to ensuring a stress-free and enjoyable journey for every furry passenger.\r\n\r\nCustomizable Amenities: We understand that every pet is unique, and our service is customizable to cater to individual preferences. Whether your pet prefers a cozy blanket, a favorite toy, or specific treats, our team is ready to accommodate special requests to make the journey as personalized and pleasant as possible.\r\n\r\nEmbark on a journey with peace of mind, knowing that your pets are in capable hands with our 6-seater pet transportation service. Experience the difference of traveling with a service that prioritizes the well-being, comfort, and happiness of your beloved pets.	25.00	1	1	2404d665-0832-4cfc-a4d2-a155f4f1158c	f	productsList/962f7f4b-96a5-4eee-8575-518e8723cd4e.jpg	f	2	10	355	3
33	Training Manual	Do you want to have a pet but are scared and confused since you don't know if you will be able to handle a pet with your current lifestyle? \r\n\r\nIf yes, you have the right book in your hands. Pawprints of Love is a 30-day journey that we go on with you and your pawchild, holding your hand at every step of the way to create a strong and tight bond with your new furry family member. All you have to do is wake up every day, follow this book, and at the end of this journey, we assure you that you will find yourself in a space with your paw family filled with abundant love and happiness, with efficient skills to seamlessly manage and nurture your pet. Let's make your paw family together!\r\n\r\nGive us a chance, and you will find your life filled with pure love and joy.	500.00	1	0	70fd2a0d-f8aa-4a7a-9d37-8f515e3e63ed	t	productsList/pawprints_flat_lay-100-min.jpg	f	2	18	330	3
\.


--
-- Data for Name: marketplace_productimages; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.marketplace_productimages (id, image, product_id) FROM stdin;
1	products/Screenshot_2023-10-25_053851.png	1
2	products/WhatsApp_Image_2023-11-17_at_12.06.02_a9f9ecce.jpg	2
3	products/2_gpUEhQT.png	4
4	products/1_9Oau71R.png	3
5	products/3_YOquR6i.png	5
6	products/4_WL6RqgL.png	6
7	products/6_VQa4eWz.png	7
8	products/6_L9DCSOK.png	8
9	products/7_ScIS74r.png	9
10	products/8_zs2pOA1.png	10
11	products/9_LVirZPv.png	11
12	products/10_DMB0hup.png	12
13	products/11_vmq93Ul.png	13
14	products/12_VSI2fQ5.png	14
15	products/Hatchback.png	15
16	products/14.png	16
17	products/15.png	17
18	products/14_iliUNl7.png	18
19	products/Hatchback_9K3Ka7e.png	19
20	products/17.png	20
21	products/18.png	21
22	products/19.png	22
23	products/20.png	23
24	products/21.png	24
25	products/22.png	25
26	products/23.png	26
27	products/24.png	27
28	products/25.png	28
29	products/chicken_plate_0fcf42fa-b453-4375-8b62-f4391fb5a589.jpg	29
31	products/chicken_pouch.jpg	29
32	products/Lite.jpeg	30
33	products/chicken_plate_0fcf42fa-b453-4375-8b62-f4391fb5a589_5911PVd.jpg	30
34	products/chicken_veggie_free_meal.jpg	30
35	products/chicken_chunks_meal_plate.jpg	30
36	products/grain_free_plate_753301c3-6e84-4334-a8ba-8dfee1cac64f.JPG	30
37	products/Gizzardoats.jpg	30
38	products/Fish.jpg	30
39	products/lamb_plate.JPG	30
43	products/chicken_chunks_meal_plate_wjnJ84K.jpg	31
44	products/grain_free_plate_753301c3-6e84-4334-a8ba-8dfee1cac64f_mLfqPWy.JPG	31
45	products/Gizzardoats_qlcTdsm.jpg	31
46	products/Fish_UPr1Z5h.jpg	31
47	products/lamb_plate_1k5G9ZV.JPG	31
40	products/new_liver_recipe.jpg	31
42	products/IVERICES_Ingridents.png	31
48	products/ref.png	30
30	products/refrigerate.png	29
41	products/refrigerate_Q7Q0E28.png	31
49	products/Hyundai-Alcazar-suv-interio-top-2-all-1120x600-2.jpg	32
50	products/images_ev4RFrV.jpg	32
51	products/pawprints_flat_lay-100-min.jpg	33
\.


--
-- Data for Name: marketplace_weightunit; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.marketplace_weightunit (id, name) FROM stdin;
2	gms
1	kg
3	# 1
\.


--
-- Data for Name: order_deliverycost; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.order_deliverycost (id, delivery_cost, description, created_at, updated_at) FROM stdin;
1	0.00	test	2023-11-14 00:00:00+00	2023-12-01 15:30:49.182712+00
\.


--
-- Data for Name: order_order; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.order_order (id, mrp_total, delivery_cost, discount_coupon_amount, payable_amount, order_status, ordered_date, payment_status, coupon_id, seller_id, user_id, order_id, patym_order_uid, shipping_address_id) FROM stdin;
24	1.00	1.00	0.00	2.00	cancelled	2023-11-22 13:30:10.129634+00	Verified	\N	329	331	17006598101	4b547c42e73441f3988815611716fdbb	5
37	750.00	0.00	0.00	750.00	cancelled	2023-12-07 06:11:01.704974+00	pending	\N	330	343	17019294611	1878be565f4b4836811c2606753c7f78	6
30	100.00	1.00	0.00	101.00	cancelled	2023-11-24 08:33:18.763425+00	Verified	\N	330	343	17008147981	c939cd8a5793485f808b6b0c8dc39bdf	6
5	250.00	1.00	0.00	251.00	cancelled	2023-11-20 17:40:15.022919+00	pending	\N	330	339	17005020151	bf8047697a5f43da928e4e470ed268b6	1
6	250.00	1.00	0.00	251.00	cancelled	2023-11-20 17:49:22.267304+00	pending	\N	330	339	17005025621	01b5825c5bf84f1db019ff050e8d9a2e	1
7	250.00	1.00	0.00	251.00	cancelled	2023-11-21 05:16:44.190624+00	pending	\N	330	337	17005438041	acfc7043564146cba184fecc51bcb20c	2
29	100.00	1.00	0.00	101.00	refunded	2023-11-23 07:01:25.476049+00	Verified	\N	330	344	17007228851	2eecbd8c7ed24fffbb87c4a59a6cd215	9
25	1.00	1.00	0.00	2.00	refunded	2023-11-22 15:41:46.076118+00	Verified	\N	329	343	17006677061	4a59ce291d364d248fd057cad99d14bb	6
28	100.00	1.00	0.00	101.00	cancelled	2023-11-23 05:25:18.696504+00	Verified	\N	330	343	17007171181	6dea3b44a7f74c8cac2fcb237c6dfb86	6
31	250.00	1.00	0.00	251.00	cancelled	2023-11-24 10:57:21.941661+00	pending	\N	330	345	17008234411	22aa9dc33d33498faa189e8643adc38b	10
34	500.00	1.00	0.00	501.00	cancelled	2023-12-01 07:38:43.689662+00	pending	\N	330	343	17014163231	e127d55dcef2469b8ee32d4fb22e0f1d	6
1	250.00	1.00	0.00	251.00	cancelled	2023-11-20 13:18:18.490943+00	pending	\N	330	339	17004862981	5bbed9be614d46d6868131f1df73b8b7	1
2	500.00	1.00	0.00	501.00	cancelled	2023-11-20 13:25:56.883578+00	pending	\N	330	339	17004867561	6c76bb9da2c64e92a52fdc8ca7d5a03d	1
33	250.00	1.00	0.00	251.00	cancelled	2023-11-24 12:01:03.316101+00	Verified	\N	330	345	17008272631	816963bd5c3b427894700657955ac58a	10
38	98.00	0.00	0.00	98.00	delivered	2023-12-07 14:59:29.191172+00	Verified	\N	347	343	17019611691	4a582e1fdad248e3b9f176d81e98430a	6
3	250.00	1.00	0.00	251.00	cancelled	2023-11-20 17:38:39.783522+00	pending	\N	330	339	17005019191	ef6a1069b8de4ebebca623065897174a	1
4	250.00	1.00	0.00	251.00	cancelled	2023-11-20 17:39:26.7477+00	pending	\N	330	339	17005019661	63a71e40d62140c89ac75b03202f1349	1
8	250.00	1.00	0.00	251.00	cancelled	2023-11-21 06:21:10.211906+00	pending	\N	330	337	17005476701	0abba6b671cd40329922bbddf8ee681e	2
9	250.00	1.00	0.00	251.00	cancelled	2023-11-21 07:02:27.746935+00	pending	\N	330	339	17005501471	7c6d13596f294c63b9324eb6faedc1f2	1
10	250.00	1.00	0.00	251.00	cancelled	2023-11-21 12:47:27.10927+00	pending	\N	330	337	17005708471	5d699b44a37d438ab06057a213addccf	2
11	500.00	1.00	0.00	501.00	cancelled	2023-11-21 14:16:25.958017+00	pending	\N	330	340	17005761851	af96c735621845ceb6a9677d7363d896	3
13	1.00	1.00	0.00	2.00	cancelled	2023-11-21 14:28:20.616045+00	pending	\N	329	340	17005769001	c81711502dc94337accbbd4e5c33a621	3
41	98.00	0.00	0.00	98.00	cancelled	2023-12-08 08:31:39.652679+00	Verified	\N	347	352	17020242991	e68efe06bcca446f925328cbc22fc108	13
12	1.00	1.00	0.00	2.00	cancelled	2023-11-21 14:24:35.798676+00	pending	\N	329	340	17005766751	3a8f9ff83bd24f6b860c0e8d0d116cb0	3
15	1.00	1.00	0.00	2.00	cancelled	2023-11-22 11:40:46.785938+00	pending	\N	329	331	17006532461	03619b0310194955ba74c0e4e36c267c	5
18	1.00	1.00	0.00	2.00	cancelled	2023-11-22 11:51:12.119551+00	pending	\N	329	331	17006538721	81f7bbd2d56e4c97973661c5b8f40965	5
43	98.00	0.00	0.00	98.00	delivered	2023-12-08 08:48:20.315656+00	Verified	\N	347	353	17020253001	b4f9d88d6b744ce3b4762ffd15c0d82d	14
45	350.00	0.00	0.00	350.00	cancelled	2023-12-09 14:40:36.354108+00	pending	\N	347	350	17021328361	fa62e4a3de82454493f51db92f4ed2f4	15
44	98.00	0.00	0.00	98.00	cancelled	2023-12-08 16:05:55.90678+00	pending	\N	347	343	17020515551	ccd8d1737e324b6894276f44210b91c4	6
16	1.00	1.00	0.00	2.00	cancelled	2023-11-22 11:42:48.085434+00	pending	\N	329	331	17006533681	4be3249636a4469b8092e271a59a1a83	5
17	1.00	1.00	0.00	2.00	cancelled	2023-11-22 11:47:39.0599+00	pending	\N	329	331	17006536591	23c0902960df43eba06aadadbceb16f9	5
19	1.00	1.00	0.00	2.00	cancelled	2023-11-22 11:54:42.164929+00	pending	\N	329	331	17006540821	86ddda6c871742208f3e0c7959b609a9	5
20	1.00	1.00	0.00	2.00	cancelled	2023-11-22 11:57:13.364626+00	pending	\N	329	331	17006542331	57c4da8cc91a4795896601f072208827	5
21	1.00	1.00	0.00	2.00	cancelled	2023-11-22 11:59:38.057288+00	pending	\N	329	331	17006543781	b338718e62ca4b05ba551e4c7a5ec9e6	5
22	1.00	1.00	0.00	2.00	cancelled	2023-11-22 12:04:03.588913+00	pending	\N	329	331	17006546431	400b627e1bc0484b9034e670ac6f23c1	5
23	1.00	1.00	0.00	2.00	cancelled	2023-11-22 12:07:10.283171+00	Verified	\N	329	331	17006548301	fdec7848ad724fd7bfdb8221d67862ad	5
14	1.00	1.00	0.00	2.00	cancelled	2023-11-21 14:53:35.916734+00	pending	\N	329	341	17005784151	e923acd108314d5485e1e724ed17b0b7	4
36	1250.00	0.00	0.00	1250.00	cancelled	2023-12-06 14:10:35.518788+00	pending	\N	330	343	17018718351	2ec52d0194364944bf050cc20fce4530	6
35	1000.00	1.00	0.00	1001.00	cancelled	2023-12-01 13:26:13.411657+00	pending	\N	330	343	17014371731	0fdc1946b24d4e8091bcad5b69b04b74	6
27	500.00	1.00	0.00	501.00	cancelled	2023-11-23 05:15:08.792864+00	pending	\N	330	339	17007165081	cafef0a8e847401f8c7cb788719210eb	7
26	500.00	1.00	0.00	501.00	cancelled	2023-11-23 05:02:06.256614+00	Verified	\N	330	343	17007157261	ff4b38cac7d04f999ee8cfcb5ca4dfa7	6
32	250.00	1.00	0.00	251.00	cancelled	2023-11-24 11:57:45.565612+00	pending	\N	330	345	17008270651	0c7bf18e9c9b442caa5a7be6207c5adf	10
39	250.00	0.00	0.00	250.00	cancelled	2023-12-08 03:03:23.747256+00	pending	\N	330	331	17020046031	a814b0a04a8e47a1b8daebe06130a8c4	5
46	350.00	0.00	0.00	350.00	pending	2023-12-14 06:23:52.071386+00	pending	\N	347	360	17025350321	323deefc777445bba9f33336057d4646	16
40	98.00	0.00	0.00	98.00	delivered	2023-12-08 08:18:50.460217+00	Verified	\N	347	351	17020235301	84543ae9835642f88983d3d50e9d16f3	12
42	98.00	0.00	0.00	98.00	delivered	2023-12-08 08:46:48.341415+00	pending	\N	347	353	17020252081	e4a2e6a8b62d46e7ada6bd3bd7f223e6	14
\.


--
-- Data for Name: order_orderaddress; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.order_orderaddress (id, fullname, house_no, address1, address2, zip_code, mobile_no, city, state, country, address_type, order_id, user_id) FROM stdin;
1	Yogesh Kumar	sinit	nakrani	\N	395006	9845647658	surat	gujrat	india	1	1	339
2	Yogesh Kumar	sinit	nakrani	\N	395006	9845647658	surat	gujrat	india	1	2	339
3	Yogesh Kumar	sinit	nakrani	\N	395006	9845647658	surat	gujrat	india	1	3	339
4	Yogesh Kumar	sinit	nakrani	\N	395006	9845647658	surat	gujrat	india	1	4	339
5	Yogesh Kumar	sinit	nakrani	\N	395006	9845647658	surat	gujrat	india	1	5	339
6	Yogesh Kumar	sinit	nakrani	\N	395006	9845647658	surat	gujrat	india	1	6	339
7	Yogesh Kumar	asadadasdssdefeqrwfs	dfsfs	\N	fdsfsf	9845647658	dfssd	fsfddsf	fsfd	1	7	337
8	Yogesh Kumar	asadadasdssdefeqrwfs	dfsfs	\N	fdsfsf	9845647658	dfssd	fsfddsf	fsfd	1	8	337
9	Yogesh Kumar	sinit	nakrani	\N	395006	9845647658	surat	gujrat	india	1	9	339
10	Yogesh Kumar	asadadasdssdefeqrwfs	dfsfs	\N	fdsfsf	9845647658	dfssd	fsfddsf	fsfd	1	10	337
11	Yogesh Kumar	GD24A101	Godrej 24, Chambenahalli Village	\N	562125	9845647658	Bangalore	Uttar Pradesh	India	1	11	340
12	Yogesh Kumar	GD24A101	Godrej 24, Chambenahalli Village	\N	562125	9845647658	Bangalore	Uttar Pradesh	India	1	12	340
13	Yogesh Kumar	GD24A101	Godrej 24, Chambenahalli Village	\N	562125	9845647658	Bangalore	Uttar Pradesh	India	1	13	340
14	Yogesh Kumar	23	sahjanad	\N	395001	9845647658	surat	gujrat	india	1	14	341
15	Yogesh Kumar	57	surbhi	\N	395101	9845647658	surat	gujrat	india	1	15	331
16	Yogesh Kumar	57	surbhi	\N	395101	9845647658	surat	gujrat	india	1	16	331
17	Yogesh Kumar	57	surbhi	\N	395101	9845647658	surat	gujrat	india	1	17	331
18	Yogesh Kumar	57	surbhi	\N	395101	9845647658	surat	gujrat	india	1	18	331
19	Yogesh Kumar	57	surbhi	\N	395101	9845647658	surat	gujrat	india	1	19	331
20	Yogesh Kumar	57	surbhi	\N	395101	9845647658	surat	gujrat	india	1	20	331
21	Yogesh Kumar	57	surbhi	\N	395101	9845647658	surat	gujrat	india	1	21	331
22	Yogesh Kumar	57	surbhi	\N	395101	9845647658	surat	gujrat	india	1	22	331
23	Yogesh Kumar	57	surbhi	\N	395101	9845647658	surat	gujrat	india	1	23	331
24	Yogesh Kumar	57	surbhi	\N	395101	9845647658	surat	gujrat	india	1	24	331
25	Yogesh Kumar	GD24A101, Godrej 24, Chambenahalli Village	Sarjapur	\N	562125	9845647658	Bangalorr	Karnataka	India	1	25	343
26	Yogesh Kumar	GD24A101, Godrej 24, Chambenahalli Village	Sarjapur	\N	562125	9845647658	Bangalorr	Karnataka	India	1	26	343
27	S.K.	271	Islampur	\N	122018	9929016310	gurgoan	Haryana	india	1	27	339
28	Yogesh Kumar	GD24A101, Godrej 24, Chambenahalli Village	Sarjapur	\N	562125	9845647658	Bangalorr	Karnataka	India	1	28	343
29	Mylopaws	GD24A101, Godrej 24, Chambenahalli Village	Sarjapur	\N	562125	9380757116	Bangalore	Karnataka	India	1	29	344
30	Yogesh Kumar	GD24A101, Godrej 24, Chambenahalli Village	Sarjapur	\N	562125	9845647658	Bangalorr	Karnataka	India	1	30	343
31	Priya	#12 Prarthana	jp nagar	\N	560078	7899324542	Bangalore	Karnataka	India	1	31	345
32	Priya	#12 Prarthana	jp nagar	\N	560078	7899324542	Bangalore	Karnataka	India	1	32	345
33	Priya	#12 Prarthana	jp nagar	\N	560078	7899324542	Bangalore	Karnataka	India	1	33	345
34	Yogesh Kumar	GD24A101, Godrej 24, Chambenahalli Village	Sarjapur	\N	562125	9845647658	Bangalorr	Karnataka	India	1	34	343
35	Yogesh Kumar	GD24A101, Godrej 24, Chambenahalli Village	Sarjapur	\N	562125	9845647658	Bangalorr	Karnataka	India	1	35	343
36	Yogesh Kumar	GD24A101, Godrej 24, Chambenahalli Village	Sarjapur	\N	562125	9845647658	Bangalorr	Karnataka	India	1	36	343
37	Yogesh Kumar	GD24A101, Godrej 24, Chambenahalli Village	Sarjapur	\N	562125	9845647658	Bangalorr	Karnataka	India	1	37	343
38	Yogesh Kumar	GD24A101, Godrej 24, Chambenahalli Village	Sarjapur	\N	562125	9845647658	Bangalorr	Karnataka	India	1	38	343
39	sinit nakrani	57sfcasfadsd	surbhi	\N	395101	9974372082	surat	gujrat	india	1	39	331
40	Anna	1288	jayanagar	\N	560047	9916859281	Bangalore	Karnataka	India	2	40	351
41	Sankaranarayanananarayanan R	F-323	Mathrushree Orchid Homes, Kempapura Main Road, Yemalur	\N	560037	8779987780	Bangalore	Karnataka	India	1	41	352
42	krishnarao	flat No:304	peniel residency apartment	\N	560048	9052393393	Banglore	karnataka	india	1	42	353
43	krishnarao	flat No:304	peniel residency apartment	\N	560048	9052393393	Banglore	karnataka	india	1	43	353
44	Yogesh Kumar	GD24A101, Godrej 24, Chambenahalli Village	Sarjapur	\N	562125	9845647658	Bangalorr	Karnataka	India	1	44	343
45	Prashanth	#402	Parvathi niliya	\N	560012	9945019569	Bangalore	Karnataka	India	1	45	350
46	Maxi	1269/8	Yeshwanthpur	\N	560022	9611813651	Bengaluru	Karnataka	india	1	46	360
\.


--
-- Data for Name: order_orderitem; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.order_orderitem (id, product_price, quantity, order_amount, created_at, updated_at, order_id, product_id, seller_id, user_id) FROM stdin;
1	250.00	1	250.00	2023-11-18 18:10:10.37087+00	2023-11-18 18:10:10.370889+00	\N	3	330	332
61	250.00	1	250.00	2023-12-08 03:03:07.329974+00	2023-12-08 03:03:07.329995+00	39	3	330	331
62	98.00	1	98.00	2023-12-08 05:26:11.535011+00	2023-12-08 05:26:11.53503+00	\N	29	347	349
5	250.00	1	250.00	2023-11-20 13:17:40.636544+00	2023-11-20 13:17:40.636563+00	1	3	330	339
63	98.00	1	98.00	2023-12-08 08:16:42.75748+00	2023-12-08 08:16:42.757499+00	40	29	347	351
6	500.00	1	500.00	2023-11-20 13:25:51.290642+00	2023-11-20 13:25:51.290664+00	2	11	330	339
64	98.00	1	98.00	2023-12-08 08:30:49.09155+00	2023-12-08 08:30:49.091568+00	41	29	347	352
43	100.00	1	100.00	2023-11-24 08:33:08.762312+00	2023-11-24 08:33:08.762331+00	30	15	330	343
65	98.00	1	98.00	2023-12-08 08:45:23.875245+00	2023-12-08 08:45:23.875263+00	42	29	347	353
9	250.00	1	250.00	2023-11-20 17:40:08.483248+00	2023-11-20 17:40:08.483268+00	5	3	330	339
66	98.00	1	98.00	2023-12-08 08:48:10.885094+00	2023-12-08 08:48:10.885113+00	43	29	347	353
10	250.00	1	250.00	2023-11-20 17:49:15.713578+00	2023-11-20 17:49:15.713597+00	6	3	330	339
11	250.00	1	250.00	2023-11-21 05:16:26.455908+00	2023-11-21 05:16:26.455928+00	7	3	330	337
12	250.00	1	250.00	2023-11-21 06:21:03.84899+00	2023-11-21 06:21:03.849009+00	8	3	330	337
68	98.00	1	98.00	2023-12-08 16:05:40.791407+00	2023-12-08 16:05:40.791426+00	44	29	347	343
13	250.00	1	250.00	2023-11-21 07:02:16.223631+00	2023-11-21 07:02:16.223656+00	9	3	330	339
14	250.00	1	250.00	2023-11-21 12:47:21.98115+00	2023-11-21 12:47:21.981169+00	10	3	330	337
17	500.00	1	500.00	2023-11-21 14:14:56.448923+00	2023-11-21 14:14:56.448941+00	11	11	330	340
18	1.00	1	1.00	2023-11-21 14:24:29.120567+00	2023-11-21 14:24:29.120585+00	12	1	329	340
20	1.00	1	1.00	2023-11-21 14:28:13.42694+00	2023-11-21 14:28:13.426961+00	13	1	329	340
73	1001.00	1	1001.00	2023-12-08 17:20:35.149623+00	2023-12-08 17:20:35.149642+00	\N	30	347	354
74	350.00	1	350.00	2023-12-09 14:39:15.512425+00	2023-12-09 14:39:15.512444+00	45	29	347	350
75	500.00	1	500.00	2023-12-11 18:41:55.971778+00	2023-12-11 18:41:55.971796+00	\N	5	330	356
23	1.00	1	1.00	2023-11-21 14:53:01.235392+00	2023-11-21 14:53:04.017477+00	14	1	329	341
76	750.00	1	750.00	2023-12-12 14:10:01.501218+00	2023-12-12 14:10:01.501238+00	\N	14	330	357
77	350.00	1	350.00	2023-12-14 05:44:58.849164+00	2023-12-14 05:44:58.849182+00	\N	29	347	359
78	350.00	1	350.00	2023-12-14 05:57:48.299071+00	2023-12-14 05:57:48.299091+00	46	29	347	360
26	1.00	1	1.00	2023-11-22 11:42:41.884575+00	2023-11-22 11:42:41.884593+00	16	1	329	331
27	1.00	1	1.00	2023-11-22 11:47:33.762339+00	2023-11-22 11:47:33.762359+00	17	1	329	331
28	1.00	1	1.00	2023-11-22 11:50:47.121517+00	2023-11-22 11:50:47.121536+00	18	1	329	331
79	500.00	3	1500.00	2023-12-22 02:02:07.896133+00	2023-12-22 02:02:12.465381+00	\N	18	330	332
29	1.00	1	1.00	2023-11-22 11:54:35.664326+00	2023-11-22 11:54:35.664345+00	19	1	329	331
30	1.00	1	1.00	2023-11-22 11:57:06.08227+00	2023-11-22 11:57:06.082287+00	20	1	329	331
31	1.00	1	1.00	2023-11-22 11:59:32.800851+00	2023-11-22 11:59:32.800871+00	21	1	329	331
32	1.00	1	1.00	2023-11-22 12:03:58.25942+00	2023-11-22 12:03:58.259439+00	22	1	329	331
33	1.00	1	1.00	2023-11-22 12:07:04.979008+00	2023-11-22 12:07:04.979028+00	23	1	329	331
34	1.00	1	1.00	2023-11-22 13:24:07.484537+00	2023-11-22 13:24:07.484557+00	\N	1	329	342
35	1.00	1	1.00	2023-11-22 13:30:06.449778+00	2023-11-22 13:30:06.449797+00	24	1	329	331
36	1.00	1	1.00	2023-11-22 15:40:50.655947+00	2023-11-22 15:40:50.655967+00	25	1	329	343
37	500.00	1	500.00	2023-11-23 05:01:58.208342+00	2023-11-23 05:01:58.208361+00	26	18	330	343
38	500.00	1	500.00	2023-11-23 05:12:36.90481+00	2023-11-23 05:12:36.90483+00	27	19	330	339
39	100.00	1	100.00	2023-11-23 05:25:12.979545+00	2023-11-23 05:25:12.979564+00	28	15	330	343
42	100.00	1	100.00	2023-11-23 07:00:42.040598+00	2023-11-23 07:00:42.040617+00	29	15	330	344
44	250.00	1	250.00	2023-11-24 10:56:37.083945+00	2023-11-24 10:56:37.083965+00	31	3	330	345
45	250.00	1	250.00	2023-11-24 11:57:34.023668+00	2023-11-24 11:57:34.023687+00	32	3	330	345
46	250.00	1	250.00	2023-11-24 12:00:58.203271+00	2023-11-24 12:00:58.20329+00	33	3	330	345
47	500.00	1	500.00	2023-12-01 07:38:02.805617+00	2023-12-01 07:38:02.805635+00	34	20	330	343
50	1000.00	1	1000.00	2023-12-01 13:25:59.904289+00	2023-12-01 13:25:59.904309+00	35	25	330	343
52	250.00	1	250.00	2023-12-03 06:19:43.604408+00	2023-12-03 06:19:43.604425+00	36	3	330	343
53	1000.00	1	1000.00	2023-12-06 14:10:16.612794+00	2023-12-06 14:10:16.612814+00	36	25	330	343
56	750.00	1	750.00	2023-12-07 06:06:24.977981+00	2023-12-07 06:06:24.978+00	37	8	330	343
60	98.00	1	98.00	2023-12-07 14:59:22.001741+00	2023-12-07 14:59:22.001761+00	38	29	347	343
\.


--
-- Data for Name: payments_paymenttransaction; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.payments_paymenttransaction (id, static_id, made_on, checksum, payment_status, "txnId", patym_order_uid, "txnAmount", "txnDate", "bankTxnId", "txnType", "gatewayName", "bankName", mid, "paymentMode", user_id) FROM stdin;
1	cc210005-2104-4d4e-ad90-922b5d7add73	2023-11-22 12:08:05.070782+00	IxDSRRf8NaPwJFG7hO7fG+8Tl102V7zZg4DzwQGazmeWXsY/QGIptLDfu23ukj//rSk+fvod9ZMHpQwvuFYAa6nY1/HrBDDj2T9A8BQWTog=	TXN_SUCCESS	20231122010930000934139578507164160	fdec7848ad724fd7bfdb8221d67862ad	2.00	2023-11-22 17:37:10.0	369222369699	SALE	PPBLC	icici	cPdTTX01741082919677	UPI	331
2	fde7b79d-74b9-43d7-9e2d-7c5587cf63e7	2023-11-22 13:31:27.452619+00	SJryUwPvtw1ckaU+K6CgqSOaK1hXzZbl+hxzonLNIiqe0HjLLDQhKvD8qq4sn4d24i2P9Hhyh7MH5LG0Hdb0zirQmijvYEsHKVa76Tw9MNY=	TXN_SUCCESS	20231122011040000934160464111125414	4b547c42e73441f3988815611716fdbb	2.00	2023-11-22 19:00:10.0	369238791774	SALE	PPBLC	icici	cPdTTX01741082919677	UPI	331
3	16628f2e-1ee4-43cb-baeb-ffaeb3d0ebf5	2023-11-22 15:42:31.679365+00	K4ZVn4D4Th2bAXgO18RUm8+XAummdQ0GqOqNCk7uHidLDJHcE4hO/8zmXEF1RqaP52G0i2O4q82UtGLaIVIRHcYOlct/inQjBcVUPnLs+2w=	TXN_SUCCESS	20231122011070000934193582133554094	4a59ce291d364d248fd057cad99d14bb	2.00	2023-11-22 21:11:46.0	332647739787	SALE	PPBLC	icici	cPdTTX01741082919677	UPI	343
4	9d8bc0ed-89b6-4dae-856b-e698950e6c2b	2023-11-23 05:03:52.597916+00	vXG12TDrrJjP1T+LPV5hdn3VLAPT5B8aVbL+L6/9NXnDihCIaUGERmO3WBc/XPAJQFu+EBeHJEPfhhgmxQfy5Fuc06SjTM0+rVz4Urc5mxs=	TXN_SUCCESS	20231123010980000934394993811384020	ff4b38cac7d04f999ee8cfcb5ca4dfa7	501.00	2023-11-23 10:32:06.0	332711905514	SALE	PPBLC	icici	cPdTTX01741082919677	UPI	343
5	e218df9a-a0e5-4bfb-a6bc-331d6f10c78b	2023-11-23 05:25:55.453034+00	LjQWjPlEzQJif1uJI2JWPLktUqqg0YJgA0LRG62Xtv3RFjkOaI9pcvESDVLsDCUy/byqVyc1bNoD+QB8kY2AMooHFyyv2XiewS+yE8h+eDk=	TXN_SUCCESS	20231123010820000934400833087423939	6dea3b44a7f74c8cac2fcb237c6dfb86	101.00	2023-11-23 10:55:18.0	332713030422	SALE	PPBLC	icici	cPdTTX01741082919677	UPI	343
6	ce7549cc-21fb-4802-9c59-4fbe518253bd	2023-11-23 07:02:05.515498+00	vwhlzj9iG49KIQMwEpEGUH9i7FlYafYSwFf+7vchD57PCGnZQm8fPN9EjHvVcenei/4hE/lDuQn4d67i8Fn7Y9+A8bjksXWaxVLdjjAlECE=	TXN_SUCCESS	20231123010810000934425020683156154	2eecbd8c7ed24fffbb87c4a59a6cd215	101.00	2023-11-23 12:31:25.0	369318241197	SALE	PPBLC	icici	cPdTTX01741082919677	UPI	344
7	4d075abf-0594-4d23-b261-7ae8f30bfc7c	2023-11-24 08:34:52.847714+00	ACrsC2xwLX9jaT2h4dRcUq9hOVEqGlGF+50RAwT8kT990COMoNnTvha7XB14CIx5KnO1x6wz8uxzo+a1bSEKJVnlAcGr4NdgiaSz8MJClEs=	TXN_SUCCESS	20231124010930000934810533457800286	c939cd8a5793485f808b6b0c8dc39bdf	101.00	2023-11-24 14:03:19.0	332825005261	SALE	PPBLC	icici	cPdTTX01741082919677	UPI	343
8	54e4bac1-8bc7-4785-a302-964d77a1131b	2023-11-24 12:02:33.369352+00	YyDkG4uR7/6mTG8C8e6OcTzA8b7uAsxdvPNifJvawBbIDZgBDC+TreaqN5L08G1K6e9GsG99dt5usPFcrfrsCZHMhhKSrL8KE+hDDVzMb6E=	TXN_SUCCESS	20231124011000000934862813443954629	816963bd5c3b427894700657955ac58a	251.00	2023-11-24 17:31:03.0	332822646285	SALE	PPBL	icici	cPdTTX01741082919677	UPI	345
9	61fc9df6-57f1-473d-b811-d8f5da515cb4	2023-12-07 15:00:17.713968+00	FC60ZebetQmMDz0/4/enGrf5u6t5LQgL98ZZ5wloPF5xU8oh3QiIWuL9hXECw2KqA2gZynpQLtTojIPRd4oi9v2TuN3kh1LUhbY7cnVbMgU=	TXN_SUCCESS	20231207011090000939618760473065452	4a582e1fdad248e3b9f176d81e98430a	98.00	2023-12-07 20:29:29.0	334146457809	SALE	PPBLC	icici	cPdTTX01741082919677	UPI	343
10	974ff027-9a46-4d5d-be38-4eba0d2983ba	2023-12-08 08:19:27.032614+00	l5a6ao+jhDoWeYNraeSqbswSSwfROmlnRBX54q3yIkx5EbNjBT3ZR7nh7svL7eXFBT0/7pGC+fe0Dvu6q+sAXshifUXPcTItgb5oR6O99Vc=	TXN_SUCCESS	20231208010950000939880321922132266	84543ae9835642f88983d3d50e9d16f3	98.00	2023-12-08 13:48:50.0	334270520083	SALE	PPBL	icici	cPdTTX01741082919677	UPI	351
11	df2a3af9-21f7-43c2-b8ba-19bfaaf3ccb5	2023-12-08 08:32:57.10666+00	NBrpT47o+82gYquHwxFmhQSEJEifMwwcHX+XLauiulS/BmLtIGHSUAURxt6uvL9zsdK42aQHGoK1bEUsDLglooWsqtJ0HrrcclU1AWRnqO4=	TXN_SUCCESS	20231208010840000939883547790019478	e68efe06bcca446f925328cbc22fc108	98.00	2023-12-08 14:01:39.0	0765123921	SALE	ICICI	icici	cPdTTX01741082919677	NB	352
12	4952404d-9695-4fc1-afed-ea01e190d47e	2023-12-08 08:50:15.318828+00	RXYa+4/S+sD24camrMNP/3YR1yvkZJrABUo1nF4DMCorXi5+p5hydUP85uxPP6Jicf4Vbrur/i1W3ieXHExv8UAq9Q2/MmUZVQqQMgAbSs4=	TXN_SUCCESS	20231208010900000939887745147951108	b4f9d88d6b744ce3b4762ffd15c0d82d	98.00	2023-12-08 14:18:20.0	334227137905	SALE	PPBLC	icici	cPdTTX01741082919677	UPI	353
\.


--
-- Data for Name: socialaccount_socialaccount; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.socialaccount_socialaccount (id, provider, uid, last_login, date_joined, extra_data, user_id) FROM stdin;
\.


--
-- Data for Name: socialaccount_socialapp; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.socialaccount_socialapp (id, provider, name, client_id, secret, key) FROM stdin;
\.


--
-- Data for Name: socialaccount_socialtoken; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.socialaccount_socialtoken (id, token, token_secret, expires_at, account_id, app_id) FROM stdin;
\.


--
-- Data for Name: user_address; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.user_address (address1, address2, address_type, city, country, fullname, house_no, state, zip_code, mobile_no, id, user_id) FROM stdin;
nakrani	\N	1	surat	india	Yogesh Kumar	sinit	gujrat	395006	9845647658	1	339
dfsfs	\N	1	dfssd	fsfd	Yogesh Kumar	asadadasdssdefeqrwfs	fsfddsf	fdsfsf	9845647658	2	337
Godrej 24, Chambenahalli Village	\N	1	Bangalore	India	Yogesh Kumar	GD24A101	Uttar Pradesh	562125	9845647658	3	340
sahjanad	\N	1	surat	india	Yogesh Kumar	23	gujrat	395001	9845647658	4	341
Sarjapur	\N	1	Bangalorr	India	Yogesh Kumar	GD24A101, Godrej 24, Chambenahalli Village	Karnataka	562125	9845647658	6	343
Islampur	\N	1	gurgoan	india	S.K.	271	Haryana	122018	9929016310	7	339
surbhi	\N	1	surat	india	sinit nakrani	57sfcasfadsd	gujrat	395101	9974372082	5	331
dsdsdsd	\N	3	dsdsdds	dsdsdsddsd	sinit nakrani	awdadasds	sdsdsdsds	sd	9974372082	8	331
Sarjapur	\N	1	Bangalore	India	Mylopaws	GD24A101, Godrej 24, Chambenahalli Village	Karnataka	562125	9380757116	9	344
jp nagar	\N	1	Bangalore	India	Priya	#12 Prarthana	Karnataka	560078	7899324542	10	345
AWHO Vasant Vihar, Central telecom society,  Bilamaranahalli	\N	1	Bangalore	India	Anuraag Roychoudhury	Pocket 2, Villa 70	Karnataka	562157	9567553355	11	349
jayanagar	\N	2	Bangalore	India	Anna	1288	Karnataka	560047	9916859281	12	351
Mathrushree Orchid Homes, Kempapura Main Road, Yemalur	\N	1	Bangalore	India	Sankaranarayanananarayanan R	F-323	Karnataka	560037	8779987780	13	352
peniel residency apartment	\N	1	Banglore	india	krishnarao	flat No:304	karnataka	560048	9052393393	14	353
Parvathi niliya	\N	1	Bangalore	India	Prashanth	#402	Karnataka	560012	9945019569	15	350
Yeshwanthpur	\N	1	Bengaluru	india	Maxi	1269/8	Karnataka	560022	9611813651	16	360
\.


--
-- Data for Name: user_profile; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.user_profile (id, job, created_at, user_id, data, reg_token, name, age, email, hide, bio, is_deleted) FROM stdin;
147	Rescuer	2023-01-22 17:54:02.704381+00	146	"{\\"1\\": {\\"answer\\": \\"syed\\"}, \\"2\\": {\\"answer\\": \\"38\\"}, \\"3\\": {\\"answer\\": \\"syeduniversal@gmail.com \\"}}"	dTzdZiG5SnaIm7q_4tM0oe:APA91bG-Fpy7ZXsk8wx9ignnRzTidFfSJIa_bfwYoVAhfInUqVD9N6MF4NEzCrrgsrGs6AUcVkyMVWwSsR1CkfB3MHWeVBT2H3JXhHQ6z9_zDlYvoXIP6fHovy6LPn-x9c47aauOcVts	syed	38	syeduniversal@gmail.com 	f	\N	f
139	Rescuer	2023-01-20 14:29:52.133078+00	138	"{\\"1\\": {\\"answer\\": \\"Ashwini R\\"}, \\"2\\": {\\"answer\\": \\"35\\"}, \\"3\\": {\\"answer\\": \\"ashwini.r1607@gmail.com\\"}}"	doYaPA8uQHqNQaGt2wpX8c:APA91bGeOM82l0NHBvTb73rM-D5zz8CoRT8uYj6Ng0cHFhc08YkdteZqhHp66tFRVTAx8gar8C5aXHM-ItKkQrQdMdp1etVS3UtRBLltioXR9MznKCKbja0lQb0osuR6oKwK4dMVv1zx	Ashwini R	35	ashwini.r1607@gmail.com	f	\N	f
288	Owner	2023-07-17 07:34:40.816627+00	287	"{\\"1\\": {\\"answer\\": \\"Shweta Joshi\\"}, \\"2\\": {\\"answer\\": \\"32\\"}, \\"3\\": {\\"answer\\": \\"joshi.shweta344@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"present pet parent\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoors\\"}, \\"9\\": {\\"answer\\": \\"one of the family members always there to take car\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	e4ywSIQYScudyQJjehW5b6:APA91bH6KNsD3XFOGl9-SaqXPWqEmJa1ya6Qq8PjNzsL4PyLuFq-IDwl4ISgnz1quyebAgqdet5ICh-FhzmXh779ByEaFm-KETAOvZ4nyjErDOM0mxSXE-Ien6sG8iZNPXJcGbhNhZv3	Shweta Joshi	32	joshi.shweta344@gmail.com	f	\N	f
137	Rescuer	2023-01-20 13:09:38.005073+00	136	"{\\"1\\": {\\"answer\\": \\"Latha Bawa \\"}, \\"2\\": {\\"answer\\": \\"48\\"}, \\"3\\": {\\"answer\\": \\"bawa.n3ma@gmail.com\\"}}"	ftnS6-EZTzmR7JMQ-J88dV:APA91bHSY6XRURXh27unriOals1UxfrhCTKkoB7-o1AMuqnjchZzxfEM0Pgc0QEIYa6HrOsYrjKoIuMGY9YdymiVcUNn7xBpH5D6VnSO95_9aIHwk682si4Z7zkqhZq0K2aIOHSPUZwc	Latha Bawa 	48	bawa.n3ma@gmail.com	f	\N	f
133	Rescuer	2023-01-20 10:20:17.039466+00	132	"{\\"1\\": {\\"answer\\": \\"avantika \\"}, \\"2\\": {\\"answer\\": \\"33\\"}, \\"3\\": {\\"answer\\": \\"avantikab86@gmail.com \\"}}"	cEUxE4ssQ8SoWA4zqlMBzu:APA91bG-Z8Wlneqpba4_hZhgPMLglLVlG0gswkMUE9-gmiRkiPQvITAeK9qsaRurA_NXgUKnKP0pg4xQj3k4cd1dvC5CXs_I1e9C_F4Yt2bmIaxVxZzSj3S0bMxiMMn1zmfMDOr-NlIU	avantika 	33	avantikab86@gmail.com 	f	\N	f
146	Rescuer	2023-01-22 15:16:52.901099+00	145	"{\\"1\\": {\\"answer\\": \\"Nida\\"}, \\"2\\": {\\"answer\\": \\"33\\"}, \\"3\\": {\\"answer\\": \\"nida.majeed89@gmail.com \\"}}"	fSJis1QRSSet4qCSJLhysx:APA91bH_XITrc3aw2coiFHLLLrBepeofapLuVxANbzLhW6AISg_oZh3WqNb3q1l-F2JWzfcW_0su1SSTTXOqNzSwdWtRAaFjuaU5ztb-3-GQVFaBXbAL985T5HR3ARGAxJmvU28luSJW	Nida	33	nida.majeed89@gmail.com 	f	\N	f
138	Owner	2023-01-20 13:12:39.361771+00	137	"{\\"1\\": {\\"answer\\": \\"c.vijayalakshmi\\"}, \\"2\\": {\\"answer\\": \\"60\\"}, \\"3\\": {\\"answer\\": \\"c11vijaya@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"both\\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	cTlHi5NXQl63HnjYXK1e92:APA91bE4nQe02eulWe2Pcl3J4aT2xKqXEy8n9QON-6SHPEdONYrP6PKaFH5i1T31-vowzZ_8Wa9IZGN8g5ylRuUXjj3r_-i8emdf6VMdWN51iK_m2XmbGROd2hk85auO38R3tSxJyz8z	c.vijayalakshmi	60	c11vijaya@gmail.com	f	\N	f
210	Owner	2023-03-25 07:38:03.291568+00	209	"{\\"1\\": {\\"answer\\": \\"spandana\\"}, \\"2\\": {\\"answer\\": \\"22\\"}, \\"3\\": {\\"answer\\": \\"chanduspandu727@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"anything is fine\\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	null	spandana	22	chanduspandu727@gmail.com	f	\N	f
145	Rescuer	2023-01-21 17:14:23.540678+00	144	"{\\"1\\": {\\"answer\\": \\"kanishka \\"}, \\"2\\": {\\"answer\\": \\"19\\"}, \\"3\\": {\\"answer\\": \\"chitrajagadesh@gmail.com\\"}}"	d6ZWw5EIQjaH2vBkNsYI3R:APA91bG7UCyRdPJdFAIVZZETVWYkZ3vlBBsaCkP6JiPkKjDpZmb0KByR83ctqDP2ROUGvKsV3qzc9rTu1CE5SKxYpxlz-Asw32tRgkRvaRu3n5m7kqa_xLGo_2t6LIZUucby8FFGcGeT	kanishka 	19	chitrajagadesh@gmail.com	f	\N	f
336	Rescuer	2023-11-18 18:33:35.596563+00	335	\N	null	\N	\N	\N	f	\N	f
347	\N	2023-12-04 11:48:14.773192+00	346	\N	\N	\N	\N	\N	f	\N	f
136	Rescuer	2023-01-20 10:46:17.317472+00	135	"{\\"1\\": {\\"answer\\": \\"Supriya \\"}, \\"2\\": {\\"answer\\": \\"31\\"}, \\"3\\": {\\"answer\\": \\"piyu.d91@gmail.com\\"}}"	fnnWu5Q7T0y_tK9xshdIbA:APA91bE_wUa6YMeEcxgY03h8WwPCnGveLfjuyMaJP8ZUFur6M0kCk5w4Vw5mLKepM2MnbjQOmcR8B6FtJNFtMdUBiACIUPb5NQbyu9pSkcBf1eooeY9wIp_5zlE7gDHlZsh2UYV7AEWh	Supriya	31	piyu.d91@gmail.com	f	\N	f
356	\N	2023-12-08 18:43:49.649651+00	355	\N	\N	\N	\N	\N	f	\N	f
144	Rescuer	2023-01-21 12:43:09.387729+00	143	"{\\"1\\": {\\"answer\\": \\"zainab\\"}, \\"2\\": {\\"answer\\": \\"30\\"}, \\"3\\": {\\"answer\\": \\"zainabruqsar@gmail.com\\"}}"	dCxYIokyTDqjueae9hUF4t:APA91bEaxB4CLKkcmveRqSRvWaiIxU2ESEox5fZI81AI7ZRbEilsITFnWQDDngPQlJ5-6J_zKzuFhN9Li6osHouYt_saGx81ShWFVLXigdru5K5Mgl_Nvz8G5FshTgYDTCu_Dg8Depgn	zainab	30	zainabruqsar@gmail.com	f	\N	f
149	Owner	2023-01-25 11:24:11.668505+00	148	"{\\"1\\": {\\"answer\\": \\"Anuja\\"}, \\"2\\": {\\"answer\\": \\"37\\"}, \\"3\\": {\\"answer\\": \\"parikhanuja@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoors \\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	fa9lm4k8S4efGd-qow2IIF:APA91bE3sPNjLetOTM7Ns87eLfJd4DV4-8Qgxu3YTLkhI08BxnyZSEUUEcTClqMuV3L1qj1Bz3_oSwWl7jNRKwiSvTNteDCfYc1UJjC2IPjMvF2DlGryNWEvnc4cvGoloEHAsLV8dgj5	Anuja	37	parikhanuja@gmail.com	f	\N	f
148	Owner	2023-01-24 10:50:18.932305+00	147	"{\\"1\\": {\\"answer\\": \\"Amit Pandita \\"}, \\"2\\": {\\"answer\\": \\"41\\"}, \\"3\\": {\\"answer\\": \\"amitpandita79@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"no\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"both \\"}, \\"9\\": {\\"answer\\": \\"yes \\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	fyqsgCoQQLSVM9a5rZsAb_:APA91bFlx4VkynWqitJVL98ewDiLHrFQsjIp1o3JXrPOM6bbJzWDVont3dOPab7CIvkGfMiRBDroZb2F0C19pfD_pGXTTpxsDSNTr6PVxBAPzCEedEzYg_e1-W6gi8nFVhP2mByIazN_	Amit Pandita 	41	amitpandita79@gmail.com	f	\N	f
143	Rescuer	2023-01-21 12:28:06.56888+00	142	"{\\"1\\": {\\"answer\\": \\"Ishani \\"}, \\"2\\": {\\"answer\\": \\"26\\"}, \\"3\\": {\\"answer\\": \\"ishani.basu@yahoo.com\\"}}"	fWE3HClIQV2VsvOCkTT4sD:APA91bF07USbd63ddZFR62FWZTBYIU_g4b23SzrRG__87ZkCx3n7UOjEO9K-Q0w-Bbr0avUj8wYP1tyfoXBnivXIETJRDOnkU-C5c9GVEUKRytWl2xtNbwc-EydiDGXSVPU15FIt7bG1	Ishani	26	ishani.basu@yahoo.com	f	\N	f
140	Owner	2023-01-20 18:32:11.221826+00	139	\N	null	\N	\N	\N	f	\N	f
150	Rescuer	2023-01-28 06:33:51.311791+00	149	"{\\"1\\": {\\"answer\\": \\"Aiswarya \\"}, \\"2\\": {\\"answer\\": \\"27\\"}, \\"3\\": {\\"answer\\": \\"aiswaryaajay333@gmail.com\\"}}"	d85j9sqLSSqc-1mghGsBMZ:APA91bHWRGLTmRnm7Nl6XpcM-Iz-hxvc7RkRRO78hkhy5ovMHAn_NHsYqpo-runqbm_GFxW44gl3Zn7VvYUaNQ8-aKQSSGHp5nHmJjRSb3TVh4z5GsCoVU3YINeeSg2FLAHgEZh832Ko	Aiswarya 	27	aiswaryaajay333@gmail.com	f	\N	f
153	Rescuer	2023-02-02 07:09:50.924705+00	152	"{\\"1\\": {\\"answer\\": \\"Prakriti \\"}, \\"2\\": {\\"answer\\": \\"26\\"}, \\"3\\": {\\"answer\\": \\"priyaprakriti552@gmail.com\\"}}"	ezr7kPUpT2SWo--9SwQXgH:APA91bH9ivWdvzHKIcmY9rSuXfcnF8SvoX-PRnjgKndObYypHjrLgobiLCcs0NQ7koMuu2SS_KPXORJI7SdlHpy-fiWnW5LfJLpZHrOGR30-EYcL5NZ7ICWIWvJER4CTsGPxIxLTA3Mf	Prakriti	26	priyaprakriti552@gmail.com	f	\N	f
161	Rescuer	2023-02-04 02:48:44.076354+00	160	"{\\"1\\": {\\"answer\\": \\"Jessy\\"}, \\"2\\": {\\"answer\\": \\"40\\"}, \\"3\\": {\\"answer\\": \\"jcbabitha1982@gmail.com\\"}}"	ezYLfXsQSWa3QY6UzZOwZB:APA91bFWS43XIhvdSIIKmsQJkLTTrunyR_xUaVJvs0DaoF64I1sYIinIH8rCcTOv11UQBXF2IxM9CtTXNEbgE7_5efj566o8oFIkeMw5nAAxYAUj81koabDqJmLJjmZVklrBpDw9dlhd	Jessy	40	jcbabitha1982@gmail.com	f	\N	f
87	Rescuer	2022-12-31 07:38:42.626666+00	86	\N	\N	\N	\N	\N	f	\N	f
200	Owner	2023-03-07 15:31:46.365201+00	199	"{\\"1\\": {\\"answer\\": \\"Shamini \\"}, \\"2\\": {\\"answer\\": \\"25\\"}, \\"3\\": {\\"answer\\": \\"abshamini98@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes \\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoors \\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	drnemWIiQI6U9pvaSVOgfC:APA91bF5XTG2Oq7rex2mYc1ZwI1l58l5X2aJBq-MjCKkPR13DF3xoramwfgYg58o9MiP24tFiYNqNUXa_1Zn3WmDT410gGVDAcMGiLCjF81us1dDRzVlvEyjwM0EzlF2eLhZq9gpo0zi	Shamini 	25	abshamini98@gmail.com	f	\N	f
204	Owner	2023-03-09 07:22:43.044213+00	203	"{\\"1\\": {\\"answer\\": \\"Kishore\\"}, \\"2\\": {\\"answer\\": \\"30\\"}, \\"3\\": {\\"answer\\": \\"mrmjkishore1@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"both depending on the pet's comfort\\"}, \\"9\\": {\\"answer\\": \\"definitely \\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	crIS1NX1QiOKT7Mo0WJbAq:APA91bHah9RAOSyvR1zxMFaY-5z1nzFhqdSMgmjzQdCOWIOBwV3MMFbDe1fMiKtfRSoFp0WR6WYk0SY0BaGgB8wGy4lzVReDjpKA-JiqDX-M1hcJQts74xuWGJtHml3sxrK6bVWxH2-W	Kishore	30	mrmjkishore1@gmail.com	f	\N	f
151	Owner	2023-02-01 20:53:30.19791+00	150	"{\\"1\\": {\\"answer\\": \\"sahil\\"}, \\"2\\": {\\"answer\\": \\"20\\"}, \\"3\\": {\\"answer\\": \\"inavarhsahil@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoor\\"}, \\"9\\": {\\"answer\\": \\"my family members \\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	fBEJhMUjRIe1Jni5yJ00TP:APA91bEY2Gx82QdoyQmkg6mM5H-jY9q8ZBBaU9k4nZS-J1dhtTzlHSk8GuLeCEQQVOZ9a2MANT3196g8divm35XqtW8OB3CUswLlm25T7lDdVt77IDeABijrTNICm_rOVMYrVfcEtGhB	sahil	20	inavarhsahil@gmail.com	f	\N	f
142	Owner	2023-01-21 05:16:20.046957+00	141	"{\\"1\\": {\\"answer\\": \\"Kush Gupta\\"}, \\"2\\": {\\"answer\\": \\"26\\"}, \\"3\\": {\\"answer\\": \\"kushgupta410@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"No\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"Mostly indoors\\"}, \\"9\\": {\\"answer\\": \\"Yes, absolutely\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	eSwmT5oER7itvrWMSSgSlY:APA91bEsNKBPRlEM2QS_-pCSRBgWOCMZltKeroFiTyP0cOBx5kSPpalocv0r7AODr6tgPZH-f4R6oCKEGETkKejWgnAz514v8ScYvEZ8hAUMIBGOXAO02aBksQWMYRUI1OOxQ_YUFYVV	Kush Gupta	26	kushgupta410@gmail.com	f	\N	f
152	Owner	2023-02-02 06:06:56.652592+00	151	"{\\"1\\": {\\"answer\\": \\"ashish\\"}, \\"2\\": {\\"answer\\": \\"20\\"}, \\"3\\": {\\"answer\\": \\"ashish875457@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"both\\"}, \\"9\\": {\\"answer\\": \\"no\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	dmbE7H1JS0W1Box-gtXc9x:APA91bHLWeR4bUxkV2UtIL90S_flIqpm3J60WdeokRJpobxT16YiH1SYwKcDGaHLZZq94kjRbkUM2w6GJg3fwoV-k71SmkTxGVwUKwvNC2AsGEDLelPxAla6b8jJuiOua9r4mZBbRrd2	ashish	20	ashish875457@gmail.com	f	\N	f
199	Owner	2023-03-05 13:02:39.25985+00	198	"{\\"1\\": {\\"answer\\": \\"Sonia Pandey \\"}, \\"2\\": {\\"answer\\": \\"22\\"}, \\"3\\": {\\"answer\\": \\"soniagzb2017@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"Yes\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"Indoors \\"}, \\"9\\": {\\"answer\\": \\"Yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	ewlTdDg8Qxiy1krXEhnc7S:APA91bERw0pFtbzr2mildhydEL9kv-5CFUGbkoQtGDB4Dkex9moTsXVUI1PoHbI8xNtSciGCvSWX_J8JNyT-EPDlo9d8_J3aLXLzE8ClgpDnRi-0yisWfUyA6f4p4Yv9lLbO-UbyOV1q	Sonia Pandey 	22	soniagzb2017@gmail.com	f	\N	f
202	Owner	2023-03-09 04:04:04.176571+00	201	"{\\"1\\": {\\"answer\\": \\"Ritika \\"}, \\"2\\": {\\"answer\\": \\"27\\"}, \\"3\\": {\\"answer\\": \\"geminious20@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"no\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoors during day except for walks in morning and evening \\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	eB_jgEUQS3KvF8xDRz6cNq:APA91bHgox689FsiiBCDPe5xVcjuJrLhMs_eqlP5658oMWoay4sxpwwfEiSR-q-0fB2qFsl8mGhuvqDa-cC5c4Wmr9CoCo4mCSJJQDZnJXNGb6IAc9FabsHuqnnA7ISDxVGd5SOxTa2Z	Ritika 	27	geminious20@gmail.com	f	\N	f
194	Owner	2023-02-26 15:50:59.501923+00	193	"{\\"1\\": {\\"answer\\": \\"bhupati \\"}, \\"2\\": {\\"answer\\": \\"33\\"}, \\"3\\": {\\"answer\\": \\"bhupati.aryan@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoors\\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	dqF98fnnTIe9jNVlUYJQix:APA91bG5We-FPBRn-tLZCtMafxiGLPu6btv6zeNWmcKVQtOjCMqk1X-g2Skf7gYpXm2GY3ctdUUc-AP5FVu_eB91bNpJwM7tgwGsW0mAGjzdB9HUS81ykmy4CCI_pJFfBlvIWcHVbVkq	bhupati 	33	bhupati.aryan@gmail.com	f	\N	f
206	Owner	2023-03-10 12:26:11.017796+00	205	"{\\"1\\": {\\"answer\\": \\"hema\\"}, \\"2\\": {\\"answer\\": \\"50\\"}, \\"3\\": {\\"answer\\": \\"hemalatha.marpuri@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"both. indoor and walking 3 times a Day \\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	c8gcA6RRQL68TOtUPU_RFA:APA91bH34mB1hjcwqRB9k3kgh4pQ0ruC9IUHph4xKwAZpsxyTK_mcg8ymUHpzqgo4-VhjCSyWXU8UDrLrJGHD45jieY9DAi46FTeNbWTcC7NaiQNY3B6y1f6TVlbllDcbBu-6VWYFKQc	hema	50	hemalatha.marpuri@gmail.com	f	\N	f
208	Owner	2023-03-23 09:29:25.395993+00	207	"{\\"1\\": {\\"answer\\": \\"Ashutosh Tiwari \\"}, \\"2\\": {\\"answer\\": \\"32\\"}, \\"3\\": {\\"answer\\": \\"ashutoshtiwari2209@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoor\\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	dvvfngnfT7G0ZjzOsDMX4L:APA91bEKZGr6ZZIWhrhmwvlpW3zMWEyy6dACItQt6RRj4D2IL0UQ_lmFsFLzdyoVbWa6VqWRhNmk31xcEwioYhEOhnjsadQsGLh_1xLCmGCAYMItHFj06WoPO3y1bwR4Xwqv0Nco7-00	Ashutosh Tiwari 	32	ashutoshtiwari2209@gmail.com	f	\N	f
211	Owner	2023-03-25 09:03:45.259059+00	210	"{\\"1\\": {\\"answer\\": \\"pavithra \\"}, \\"2\\": {\\"answer\\": \\"23\\"}, \\"3\\": {\\"answer\\": \\"Pavithrapavee0318@gmail.com \\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoors \\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"No\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	e4vVi1IDTGWPkkgrs_y4Ji:APA91bGuH0zduqGcVQfe7-Y8vf1IOgrWCTr16T9mgHDi37bfTcr-0QSVpSdhBhpu_wLJiXu8vWCDZrSDLfvG2l6YTHGfCdroL8jIWLmqq-hJ5k9bJXvv5pNco-yPIHDAMPt_rqmZDDFg	pavithra 	23	Pavithrapavee0318@gmail.com 	f	\N	f
213	Owner	2023-03-25 10:12:48.19428+00	212	"{\\"1\\": {\\"answer\\": \\"Ashline \\"}, \\"2\\": {\\"answer\\": \\"26\\"}, \\"3\\": {\\"answer\\": \\"ashline.a9717@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoors \\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	eWOFb3_nR0KD1gJrMy0ls3:APA91bFiEbtLjUtVvX3ptMWe8Z738ZIT-cK_nKHqrGhEh2IabGsU5xhuVp3HK6pAAFvXuKxCFDO8_cdPBkNRwKlDijmuNjQMzSUc7jKAhhN_IscqpU3yozYGOQXsHrce1X37bxTv7Aaa	Ashline 	26	ashline.a9717@gmail.com	f	\N	f
252	Owner	2023-05-27 11:54:08.322608+00	251	"{\\"1\\": {\\"answer\\": \\"Oindrila Chakraborty \\"}, \\"2\\": {\\"answer\\": \\"20\\"}, \\"3\\": {\\"answer\\": \\"oindrila.kaustav24@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"mostly indoors\\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	feWTOSRlQsSO6uv_l1nJAe:APA91bEUuTo9IywXavLQ_FsLxWBNpf7jXvWLYdZ1DYLRDjlF4KE1D0-heVeVZYyhcJ4IQGIdf3sd0qMADl-QvC8i4OnEL30EP5nxRMnnIxKwspIa44aV33wqDlsBdCDQipFglJU70jk6	Oindrila Chakraborty 	20	oindrila.kaustav24@gmail.com	f	\N	f
348	\N	2023-12-06 06:07:20.924383+00	347	\N	\N	\N	\N	\N	f	\N	f
337	Rescuer	2023-11-19 11:05:55.070095+00	336	\N	null	\N	\N	\N	f	\N	f
154	Owner	2023-02-02 08:05:26.720353+00	153	"{\\"1\\": {\\"answer\\": \\"Benjamin\\"}, \\"2\\": {\\"answer\\": \\"36\\"}, \\"3\\": {\\"answer\\": \\"benjamingetzy@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes I had Labrador retriever black.\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"I used keep my pet inside house except when walking and natural call e.t.c\\"}, \\"9\\": {\\"answer\\": \\"yes I have family members\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	f6gD4uShS8W4DYCRFoKQnC:APA91bEYKNSW-zVN3OMdWROF3qovSEbed_A0MHZ7ZCFMQd5Ifr8glowE9qXiGqAy1e5wg-Jeuto_YWh7oQkizZCApYiTW31YghKGiNW7cJNixiDH9ZCbG9TajGRd3iRVGpYHw4RHyziR	Benjamin	36	benjamingetzy@gmail.com	f	\N	f
162	Owner	2023-02-04 07:41:23.684391+00	161	"{\\"1\\": {\\"answer\\": \\"Mikhail Martin \\"}, \\"2\\": {\\"answer\\": \\"30\\"}, \\"3\\": {\\"answer\\": \\"46bobgally@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"no\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"it's a gated floor so d balcony is grilled \\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	fRocQWydSU-OkkLdW4RVbl:APA91bHhC7w0HKOxLENeOmVMEQ2WC97HGAUySKLszgHImax03DIFExOBS3uazsPKrQCsD_mbYwTx4f0f02_wrm3c7NlVA80wtzm2tYSYpSPxfrzMotx7VoLGHvwc6QI1D4izxK4DomRj	Mikhail Martin 	30	46bobgally@gmail.com	f	\N	f
155	Owner	2023-02-02 11:55:46.95082+00	154	"{\\"1\\": {\\"answer\\": \\"Twinkle \\"}, \\"2\\": {\\"answer\\": \\"25\\"}, \\"3\\": {\\"answer\\": \\"twinkle.dewangantd@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"Indoors\\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	dIEIWtSlRtaz-hhbVkpVJJ:APA91bG3EPPKASSyPwZAdhsJYPSgzoKL5LXs4xLgeDLEFmSkymNocqcsW_3ljY8m52w5jW_8unP2LaiwQtQ268OZKfFUr9rJhc3Bk-PRokrvheUejMmWjhTJXkDq-g-gwgUMLcUXCAlm	Twinkle 	25	twinkle.dewangantd@gmail.com	f	\N	f
134	Rescuer	2023-01-20 10:32:41.144686+00	133	"{\\"1\\": {\\"answer\\": \\"kripa \\"}, \\"2\\": {\\"answer\\": \\"45\\"}, \\"3\\": {\\"answer\\": \\"kripaswaminathan11@gmail.com\\"}}"	efnk_7gtQDi6PL3XnfWmY7:APA91bHGnX3fhGemaGsOpQc-RiqSs1NC7B_LQQEp0KiTR7xw68P30bYh2vRVWh26W8h_IlXuvKZf6ADYVra-LMjXbFKhbzIlUspDI98CGWA0P5b1drVC-NBZmvfg4Jyr_BnnK2EasqEi	kripa	45	kripaswaminathan11@gmail.com	f	\N	f
195	Owner	2023-02-27 18:47:22.548083+00	194	"{\\"1\\": {\\"answer\\": \\"RODRIGUES \\"}, \\"2\\": {\\"answer\\": \\"30\\"}, \\"3\\": {\\"answer\\": \\"Rodrigues_robert@live.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoors\\"}, \\"9\\": {\\"answer\\": \\"Yes \\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	cngd7_HcSWKkAvUe9aKaxp:APA91bFrwHM18HyxN2lhg6az8rhjpt1UzoYgoKfDhk0Mqo8qMig5CWsipJsiaPiirZ3wnd3keTR7MCwgJGQ7bIrkID-5K60Io1Fdmbb-6bO4a09o1gQq8taVgUaHHjM_7Wp56-SzlWVq	RODRIGUES 	30	Rodrigues_robert@live.com	f	\N	f
157	Owner	2023-02-02 15:19:13.530287+00	156	"{\\"1\\": {\\"answer\\": \\"Partha Pratim Halder\\"}, \\"2\\": {\\"answer\\": \\"43\\"}, \\"3\\": {\\"answer\\": \\"hpiluminati777@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"I have 2 adopted angels one is mongrel the other is a Labrador Retriever. Both of them stay indoors.\\"}, \\"9\\": {\\"answer\\": \\"Yes my wife is always there at home to take care\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	f8qU4AiHRjm-F73AU7-NRD:APA91bG7GNahZlFQbEd8K5QQvvF1PPMiy7VP830EpldSKpoNAhf3tSX4gkV0JMTbQN4qr6OBJYQluFyZ0ksD1rKjgAFKIZIpYzNboQxQnKcqMTKaOyz6kEz8uuj2TM_b4eKnOcXLv1qp	Partha Pratim Halder	43	hpiluminati777@gmail.com	f	null	f
159	Owner	2023-02-03 08:53:08.158771+00	158	"{\\"1\\": {\\"answer\\": \\"Naman Paul\\"}, \\"2\\": {\\"answer\\": \\"19\\"}, \\"3\\": {\\"answer\\": \\"namanpaul007@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoors\\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	cCLXFZjiS8ytcyYVSlK4Q6:APA91bEw2ZpzLZ5TQ28Wk9Xisupx8qmwO9pGpczPLBfPqqEESGpVWSbLmOcm91KKvHWt-N6FcBo9zd8aWtDNKR2i39WC0jyV0BnAQ-qwG24xRCWldCk2T5BKG7RNaoacnm6pQCcfnN-p	Naman Paul	19	namanpaul007@gmail.com	f	\N	f
160	Owner	2023-02-03 16:24:47.152694+00	159	"{\\"1\\": {\\"answer\\": \\"Pratap\\"}, \\"2\\": {\\"answer\\": \\"31\\"}, \\"3\\": {\\"answer\\": \\"1stluckyboy@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"Mostly indoors, only in the time of walking he/she goes outdoor for walk .\\"}, \\"9\\": {\\"answer\\": \\"Yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	cSrWdKjLQHSX2jHOgi1y7M:APA91bEyDWGUi5SrHSDvNEbThJTRobL7yCvCu3Blavy_AMSo24nEe_tRwrAHYIaIp8c8Y9pZaNyB5zZiCizbUEfYOYe4OGGIbvSnrnTgCMctasaChBlkn36ld3bH3hw-rkCKmjXCkLJK	Pratap	31	1stluckyboy@gmail.com	f	\N	f
163	Owner	2023-02-04 20:27:11.04152+00	162	"{\\"1\\": {\\"answer\\": \\"navaneethakrishnan\\"}, \\"2\\": {\\"answer\\": \\"34\\"}, \\"3\\": {\\"answer\\": \\"mnkrishnan88@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes \\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"both \\"}, \\"9\\": {\\"answer\\": \\"yes \\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	ePGPWmQUTtWG4FS_4fHokQ:APA91bGJh0U9ZO74b3Bb8ONf3bp-2iAihlMSZMafcnlAn7HkOw8UDmN-N22h1_QbdGhDZJ8SPZ9VvPY7jj_xmNt388MfNl-8DW8ClmBww6BOaSwUajcQTvBSB6aUydFxlF9qqNEhPUui	navaneethakrishnan	34	mnkrishnan88@gmail.com	f	null	f
214	Rescuer	2023-03-25 10:47:06.678337+00	213	"{\\"1\\": {\\"answer\\": \\"Abhishek VM\\"}, \\"2\\": {\\"answer\\": \\"25\\"}, \\"3\\": {\\"answer\\": \\"abhishek.on.fire.98@gmail.com\\"}}"	cfc35praSG-Y5f_krY65_z:APA91bE5-DzrQSCKxj7YNp7CzcC0C5QpnYIQK0Kivv0ynyeGiJi4NNDNtSpXAB3lkSOV7cDfmXF--ZM2DtZQHjEs0buHgNZbKEhLuoL9beTtJUN744-RRAGP7b8pLhejJktbzz7rnSDt	Abhishek VM	25	abhishek.on.fire.98@gmail.com	f	\N	f
167	Owner	2023-02-07 16:41:36.381917+00	166	"{\\"1\\": {\\"answer\\": \\"atharv \\"}, \\"2\\": {\\"answer\\": \\"19\\"}, \\"3\\": {\\"answer\\": \\"atharvatiwari110@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"Indoor \\"}, \\"9\\": {\\"answer\\": \\"yess my uncle \\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	eWBPdPdUToqngyP6kWplau:APA91bG496Gm2JFgMeDbOKU_eM9GuwLOZf5P9UAMq7CzlYYgKCGk02DB5eQ4vk17_C8N2t-kqRdZLaIVZyESIzz_yf-wiKpu3zkwcFwNr9s6_9S6kOEgNj4-en2DvqhswOmB5L9EpbjG	atharv 	19	atharvatiwari110@gmail.com	f	\N	f
315	Rescuer	2023-08-17 06:56:57.972396+00	314	"{\\"1\\": {\\"answer\\": \\"Arpit Kumar Behera \\"}, \\"2\\": {\\"answer\\": \\"26\\"}, \\"3\\": {\\"answer\\": \\"arpit1ug@gmail.com\\"}}"	cil1ReqgQC2zNYsGZi3Vcf:APA91bF3rNrJRBW0EYVHHlexBqoDgYK8DdGzc5BHBjMvqt1gH2-I3a5PLHD04kGofO1Ltn6JiYlOvXcGg4vS_u-XCytl3p4EQcCpTKRMQQAu-RZ2cDg7lSQez4ca8Ed1vVPGZjCNIDYa	Arpit Kumar Behera 	26	arpit1ug@gmail.com	f	\N	f
189	Owner	2023-02-19 21:01:40.458479+00	188	"{\\"1\\": {\\"answer\\": \\"khizar\\"}, \\"2\\": {\\"answer\\": \\"18\\"}, \\"3\\": {\\"answer\\": \\"khizarkamal24@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoors\\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	e4512d94TXaQ-dhcUSF3GM:APA91bGDilud8vfND7OQa65vJA7W5TJejlB8V7kBeHx_9EEWjCPW0jzHklRdb829iPEgmn_qlylR1MflfLI1EySwSEVW2jeTt9-PJd47FTvsAOSoJLU6TGt8KmwMgZBgZhLs5nnOZ_F_	khizar	18	khizarkamal24@gmail.com	f	\N	f
192	Rescuer	2023-02-24 14:44:35.514681+00	191	"{\\"1\\": {\\"answer\\": \\"fardin\\"}, \\"2\\": {\\"answer\\": \\"23\\"}, \\"3\\": {\\"answer\\": \\"bb.\\"}}"	dTCc024pSuSo1PeVZd2F2j:APA91bG_birBEjUScAnnDPy8iAM9iNhAIpL-XSoeqdtVwNRApIrN9ydtfrV6E-ZxqaF8WnvDrO7UUx4KWf0h81T4NPL5WuwOi_WA45klnafj-TPr_1r1iCk58p_vF9HWqRb895egHl5-	fardin	23	bb.	f	\N	f
166	Owner	2023-02-07 14:33:41.597512+00	165	"{\\"1\\": {\\"answer\\": \\"Akash\\"}, \\"2\\": {\\"answer\\": \\"22\\"}, \\"3\\": {\\"answer\\": \\"akashravikumar18@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"Yes\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"Indoors\\"}, \\"9\\": {\\"answer\\": \\"Yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	fng2XfBfT7qGSyFQf4msEp:APA91bFXbAALH_Pkmh-I1ONybYRdwapPqOVlwS7wqp8Kb6z__bhstvJ4_k90Yb031PDiMmsMxtxTcCbsQpPegeBWILu5YMrVyXOD-dDcqKGRSqrZgZZzETjALsoZUsP18dtpRo_ydNQk	Akash	22	akashravikumar18@gmail.com	f	\N	f
244	Owner	2023-04-28 12:46:59.776849+00	243	"{\\"1\\": {\\"answer\\": \\"arya\\"}, \\"2\\": {\\"answer\\": \\"18\\"}, \\"3\\": {\\"answer\\": \\"sagarikasujil@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"no\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoor \\"}, \\"9\\": {\\"answer\\": \\"yeah \\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	dyuSIJ_ZRUilTkcPyEC5up:APA91bEwCG7pijR1rbFrvYwMNIF_xwSvXUOf3RmpJ9Qp986UqGZWPBZcVdClsKJtz0fV907sqQHafjrKBCW3VWTw6lrLT7_gJkUNepRESOuEt-Cj80Ka_e1JL-TZKn1TCgP6MpUfxGxW	arya	18	sagarikasujil@gmail.com	f	\N	f
169	Owner	2023-02-08 02:36:19.343648+00	168	"{\\"1\\": {\\"answer\\": \\"Prathyusha Muttavarapu \\"}, \\"2\\": {\\"answer\\": \\"31\\"}, \\"3\\": {\\"answer\\": \\"muthavarapu.prathyusha4@gmail.com \\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoor and outdoor they will play \\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	feAYKD_0SJa_9GphNbgtPV:APA91bHWz6KupdQMCZinnRTRAsyDJXO-Xp9El12ceSwIQD-iStOdGuOJlyAPgXM2_T0pKF_pJ3LbfMvA5lVVDFjOyTGvzWJBxiYYudGG0ES9pIN20k85YRBTcoukqkg1GymBL7GqzG67	Prathyusha Muttavarapu 	31	muthavarapu.prathyusha4@gmail.com 	f	\N	f
165	Owner	2023-02-07 14:24:22.221994+00	164	"{\\"1\\": {\\"answer\\": \\"PuNe\\"}, \\"2\\": {\\"answer\\": \\"35\\"}, \\"3\\": {\\"answer\\": \\"nessiesuresh@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"mostly indoors since we work nightshift and it is work from home\\"}, \\"9\\": {\\"answer\\": \\"yes, there is always someone at home\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	fYXoy2SBQ0uLpe4xOVL11w:APA91bHq3Wugs6renvBGDD-y-O-Jw4MBnb9bTPQ7jjih_qIJcBm_FqYDFwiQI2SVldOWOd8LatZOmV-Pp6SB8AMtC5XfL9ol9An98jr6royexT5XPYOAxXOq8ZnmGoRX3pKFjj5E2Fs5	PuNe	35	nessiesuresh@gmail.com	f	\N	f
171	Owner	2023-02-14 05:44:06.039606+00	170	"{\\"1\\": {\\"answer\\": \\"Pramit\\"}, \\"2\\": {\\"answer\\": \\"45\\"}, \\"3\\": {\\"answer\\": \\"pramit.bhat@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"Yes\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"always with our family\\"}, \\"9\\": {\\"answer\\": \\"someone will be there at home\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	f3GB2yToSHqsRnFpKy8kqH:APA91bFZ8YJB8tfZ5Q-AuCkJDB5RdzoXmcLlGeAqyW0GCcdXcssNGuXMHouucDYogwtX8Po2ZV_WPUZysYvIr2hdgA6ZK77usH4WcjIcKQ-NDUoZEu0-yP6MoQfVQ2ISRRWmc4fHkMuO	Pramit	45	pramit.bhat@gmail.com	f	\N	f
349	\N	2023-12-07 09:34:55.920715+00	348	\N	\N	\N	\N	\N	f	\N	f
168	Owner	2023-02-07 16:59:58.027564+00	167	"{\\"1\\": {\\"answer\\": \\"Raunak Rajput \\"}, \\"2\\": {\\"answer\\": \\"23\\"}, \\"3\\": {\\"answer\\": \\"singhraunak137@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"Indore \\"}, \\"9\\": {\\"answer\\": \\"yes my colleague \\"}, \\"10\\": {\\"answer\\": \\"No\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	dEIjdasjQW6E6oDBJ68x8K:APA91bFuaMJPn8vfzBdnZ60T0dn-_WOrRt88Oyg-GolDTDQINTL31IY2duF2Bv8sqf91VeOE-ikFFewJfBoJ5vAJwLoFG9tedNHzb2sQVvTDc0tFTfSuXDnorYrKgdysfHL5VjXro6xJ	Raunak Rajput 	23	singhraunak137@gmail.com	f	\N	f
170	Owner	2023-02-13 11:45:36.909476+00	169	"{\\"1\\": {\\"answer\\": \\"Shivani \\"}, \\"2\\": {\\"answer\\": \\"29\\"}, \\"3\\": {\\"answer\\": \\"shona517patil@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"Indoor and outdoor i hv both kind of place it's own bungalow \\"}, \\"9\\": {\\"answer\\": \\"yes \\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	fiqj8bBFT7S2AUCDSkNfgf:APA91bFeXtSeYZ-8BB0hbm_JwgsKOnBer-ITGMRaBr1qQAMdweO2RIqKYZXTbOsrIN8kvyDc1MbqAGgAztwWE9x4xFaXu67zyhAz4rwD0jO1e1oewtrQ-LmjvsgthQ3MStXGxYBhGuGg	Shivani	29	shona517patil@gmail.com	f	null	f
176	Owner	2023-02-15 06:12:41.838025+00	175	"{\\"1\\": {\\"answer\\": \\"Prithvi\\"}, \\"2\\": {\\"answer\\": \\"38\\"}, \\"3\\": {\\"answer\\": \\"nishikant.sutar22@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"Yes\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"Indoor\\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	flZILTZcQN-CBQJyQzr6sD:APA91bHPluz7WJ5_rUERiB5KVjMvVSq0u4MPk0QZQaV3aKUKnkrB-LZbwGzoWACoHRlDYdSsG_JQMaYkM3fRkP-DmrWrcB2GZPgs5JaaJJvTvpmf7QILduUD1kzIz9D6tng6w4G3JkPi	Prithvi	38	nishikant.sutar22@gmail.com	f	\N	f
174	Owner	2023-02-14 14:56:06.412456+00	173	"{\\"1\\": {\\"answer\\": \\"Karthik\\"}, \\"2\\": {\\"answer\\": \\"37\\"}, \\"3\\": {\\"answer\\": \\"karthik.gd@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"Yes\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"Indoor\\"}, \\"9\\": {\\"answer\\": \\"Yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	e3xheLAbQ8Cb3k-Fwbi0M9:APA91bH36y-BIA7LQFEWGk94mYy2caUQSU4iEySLYtmXcR9jEBLB8VzvaZx0OhwaRuBgBtPzXna0EMWG5w8BzFWoztgGeroySiYgZuYe2-fm1SxoXV3_I8lUEgIjtRXIxxP5-AnhXqIy	Karthik	37	karthik.gd@gmail.com	f	\N	f
184	Rescuer	2023-02-19 06:18:14.881581+00	183	"{\\"1\\": {\\"answer\\": \\"padmaja\\"}, \\"2\\": {\\"answer\\": \\"55\\"}, \\"3\\": {\\"answer\\": \\"Nagapadmaja27@gmail.com\\"}}"	epnJ6z6JTmKhYid1mmxR7a:APA91bFFUD-6CACYWb-6L0TzbF73R1KEWSk7IdsMpiezC4kCMPAx_fMpGKMx1PPzKVp7MiL8dgl2k-4ypDmJZ6rIFAcJzsRX_ez0BUOcJ8L06c9TAomBiaMglOT92tX2FuCbMpMIssWw	padmaja	55	Nagapadmaja27@gmail.com	f	\N	f
178	Rescuer	2023-02-15 18:22:41.199097+00	177	"{\\"1\\": {\\"answer\\": \\"PRIYA DOMINIC\\"}, \\"2\\": {\\"answer\\": \\"52\\"}, \\"3\\": {\\"answer\\": \\"greenhealthnutricare@yahoo.co.in\\"}}"	eP1bC-zjThSc3QBWgnpwQ2:APA91bFt6mnWwREPrIa3f4OStcZICDg_0eMXiGE-TpA_LoKXiAA2dVQOEw_bWd_BAwW0JQxS5fWE8NZ-h3jjPInomYqCfzGY1uYWX0tb7B2q4_xQ5nsu0BdTecUOVoFGFWZQ0fT7CW9D	PRIYA DOMINIC	52	greenhealthnutricare@yahoo.co.in	f	\N	f
175	Owner	2023-02-15 05:46:22.759181+00	174	"{\\"1\\": {\\"answer\\": \\"Karthik\\"}, \\"2\\": {\\"answer\\": \\"43\\"}, \\"3\\": {\\"answer\\": \\"beaver9791@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"No\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoors\\"}, \\"9\\": {\\"answer\\": \\"Yes \\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	c3CFu9HNS4ytulzOIFWN6_:APA91bH-jev_RgBrLTxamb4EEmIsLzYEASDZiN0BZ15pWFFm-3JQ1-SP_fypjYnKRs-X5vDGLi5Tl9SFyzpIeYvM4qq4UAr9OFisaSRzw5AIbgiXBZitKUoPeZW8u2_R7IhXo5929cQO	Karthik	43	beaver9791@gmail.com	f	\N	f
180	Rescuer	2023-02-18 04:44:43.306541+00	179	"{\\"1\\": {\\"answer\\": \\"neha\\"}, \\"2\\": {\\"answer\\": \\"28\\"}, \\"3\\": {\\"answer\\": \\"nehasah18.ns.ns@gmail.com\\"}}"	c3rPgh7aS5662F2yuwBLec:APA91bGCi7UXFMwFDF6wUniPGeL2zUm5vMORUJtk5VI6MwAAIxLpF_3-RirqiRZnX_kbM-4ipuCgZsVSaKIDk5IKfJyJcffN8M0uJjqjoaHki40_JSXNUNxEWSDSFWOhqugReU8tmH1M	neha	28	nehasah18.ns.ns@gmail.com	f	\N	f
215	Owner	2023-03-25 16:28:58.839446+00	214	"{\\"1\\": {\\"answer\\": \\"Neha Middha\\"}, \\"2\\": {\\"answer\\": \\"30\\"}, \\"3\\": {\\"answer\\": \\"middha.neha92@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"No\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"Indoors\\"}, \\"9\\": {\\"answer\\": \\"Pet always have a family member with her\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	f3yAn2qHQVuOe59qQi0TC2:APA91bFAXuCP1djhi-pf5JDNNcWE9N_7O4rO6nCT6yPU5QTKgvzolSaQQGgB9BHEFAGvfXW84UzNW3EgqW2v4Fuwub4AqtPpi6GiMbxAHYRFbETudQ3EGKmfE_Adfw8bCeOsvPOUuDr9	Neha Middha	30	middha.neha92@gmail.com	f	\N	f
182	Owner	2023-02-19 03:57:39.729265+00	181	"{\\"1\\": {\\"answer\\": \\"Aarya\\"}, \\"2\\": {\\"answer\\": \\"24\\"}, \\"3\\": {\\"answer\\": \\"aaryamohan1801@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"Yes\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"Indoors \\"}, \\"9\\": {\\"answer\\": \\"Yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	ckOAN-ZuR8qEr1ljOKKTYQ:APA91bF5vzSw0lusYkJKgagKSQcJy9kD5Jm33RdNQGncfVcV5hkUGmQ6AWfwaIxn0NERdYbx0g837cKnr1tHa977FI_P-b63Y0RSejsME9IFYcuvGxYFsv8wg9NozNDZmFMflo2a3xfm	Aarya	24	aaryamohan1801@gmail.com	f	\N	f
158	Owner	2023-02-02 19:24:00.644989+00	157	"{\\"1\\": {\\"answer\\": \\"Pankaj Agarwal \\"}, \\"2\\": {\\"answer\\": \\"42\\"}, \\"3\\": {\\"answer\\": \\"agarwalpan.1980@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"no\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"50/50\\"}, \\"9\\": {\\"answer\\": \\"wife n kids \\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	dKdFLqrnTRqUO4QRlC41Pv:APA91bGCZTOkyHznQjEpMxEL71QIOQFkILLoXxLJ2_0zL-0P7Yf80Nha4rGsLHqAup7-ofbgvCxGyzH_69qNOW8NF1jnYENokJ-z-w9oUW0W09_GA_SURtuDxuQ9eqE2p9sy3DJk6VYg	Pankaj Agarwal 	42	agarwalpan.1980@gmail.com	f	\N	f
183	Owner	2023-02-19 05:00:43.115506+00	182	"{\\"1\\": {\\"answer\\": \\"Nisha \\"}, \\"2\\": {\\"answer\\": \\"24\\"}, \\"3\\": {\\"answer\\": \\"nishamathew2630@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoor \\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	eh_I4KImQVe2GMsQs3lXKi:APA91bEKX1eFXdX8VHiPKA3HOutE50AjirrUFzRGz9W00bbWV0vaLnhdILr2xDKxPak6WrDOWHxO0II1kISQMjwqPqifsVzjXovwy3flJeaU0nEWABLMyV133t_9SEwTYtvEo5Ok85Yw	Nisha 	24	nishamathew2630@gmail.com	f	\N	f
179	Owner	2023-02-16 11:30:24.461196+00	178	"{\\"1\\": {\\"answer\\": \\"Pavitra Gowda\\"}, \\"2\\": {\\"answer\\": \\"23\\"}, \\"3\\": {\\"answer\\": \\"pavitragowda024@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"No\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoors\\"}, \\"9\\": {\\"answer\\": \\"Yes, My family \\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	dlY0JlqbQnWhlVsQ6AYYP1:APA91bHe5gyQlTnE0zGrOLg0sfWi3uyNl5LuCydQiGUzKunOliKZ1nS2Uw0JJxa_5QQe1UhvezQ-twm1Tcyj0DlnRe81-uNji0_cacO4OwyYU011mYC2BDaWhjASIbrEQI3LXUuhE5EM	Pavitra Gowda	23	pavitragowda024@gmail.com	f	\N	f
188	Owner	2023-02-19 14:48:41.635802+00	187	"{\\"1\\": {\\"answer\\": \\"Rohan\\"}, \\"2\\": {\\"answer\\": \\"40\\"}, \\"3\\": {\\"answer\\": \\"arthurrohan@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoor + large garden space, according to what they like. \\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	cL59feawST27hL8a9pKJIz:APA91bHAIyKBxUTfTF2F2RjU_T-kZmC3OfHhEUaa3FJZNRjgExdnHelHZTEw5ie1_n-K4AXzvtXytFUjl-SDC3dqZc-F0rfXkUBpYHWhYtijYh65UsazxyPXGzzoV6Mwp75mE_UoJs1D	Rohan	40	arthurrohan@gmail.com	f	\N	f
247	Owner	2023-05-11 05:06:47.060823+00	246	"{\\"1\\": {\\"answer\\": \\"Swati \\"}, \\"2\\": {\\"answer\\": \\"28\\"}, \\"3\\": {\\"answer\\": \\"swati22agnihotri@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"no\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoors\\"}, \\"9\\": {\\"answer\\": \\"no\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	ecHrIDl9T52tzZbSig1aa1:APA91bEIPP-gArcVacJeSFoEGc2cF12Fs3FeabxYM3BeM-3ejaL9bD5RNnC0GHc5xzPsxOaLY2bOHbjCwlnZ4Pt7f--v10YlkliXAwnGULy2CM8beDtmszpS_Y5C3W47VX55qBVKkTXn	Swati 	28	swati22agnihotri@gmail.com	f	\N	f
186	Rescuer	2023-02-19 12:37:09.617689+00	185	"{\\"1\\": {\\"answer\\": \\"Pankaj kumar M\\"}, \\"2\\": {\\"answer\\": \\"24\\"}, \\"3\\": {\\"answer\\": \\"pankupankaj92@gmail.com\\"}}"	dYVagJOZSzyDW1SpASsVNC:APA91bFR0YpGs82G4DNBXT_8BYkFX6_Ic0JU93Y5AX2x1oW-vXZpC575vluD1kDK3ssRtjK5GReXT5BFsDSoUvjtjkUWQE-5y7kUiwj2ijJzFwTQ3tvN8W4zaLVTVUIBXu0eecukVtG_	Pankaj kumar M	24	pankupankaj92@gmail.com	f	\N	f
173	Owner	2023-02-14 12:45:39.908261+00	172	"{\\"1\\": {\\"answer\\": \\"Anjali \\"}, \\"2\\": {\\"answer\\": \\"35\\"}, \\"3\\": {\\"answer\\": \\"er.anjali08@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"Yes. Guinea pig \\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"Indorrs as I live in a flat\\"}, \\"9\\": {\\"answer\\": \\"Yes. My parents or boarding \\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	fYooGrX0TiCW-zIKU-q5Db:APA91bEt2AdWEYSa0TXkU_d6BeYW6l_SjR7wjP35Zn_O_Zm17AFmvXrC14Rzg0D4unsqgCUVm_3LYRXyRlgj80Q8HwZOVNGbYR03PsdGadvGEKQpmoAQeGdru7vMyMNPi0baHszalRkH	Anjali 	35	er.anjali08@gmail.com	f	\N	f
187	Owner	2023-02-19 12:51:29.184593+00	186	"{\\"1\\": {\\"answer\\": \\"Thejesh \\"}, \\"2\\": {\\"answer\\": \\"40\\"}, \\"3\\": {\\"answer\\": \\"thejeshsuresh@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"No\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"outdoors\\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"No\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	fEicwvHaS5CzBqmyXlopQ9:APA91bEuIDpTQOqCt7rKHKYyTaBWVOayUgFFRPcuzQbqdKaZuSM7_p7N1oz7kcUXuaEqOxRLOP8ZnmIx63lPmQpKuM5lwi3plL4Uji_5dyAAI3Gaz-mXDH_m9_gT2o8Ga7_WgPcpSeUj	Thejesh 	40	thejeshsuresh@gmail.com	f	\N	f
245	Rescuer	2023-05-05 08:03:42.207819+00	244	"{\\"1\\": {\\"answer\\": \\"Kumar Apoorva \\"}, \\"2\\": {\\"answer\\": \\"31\\"}, \\"3\\": {\\"answer\\": \\"kumarapoorva366@gmail.com\\"}}"	fW9OkB29SLKKDqTCZnK5ew:APA91bFFQiODeZ2y90xsARjHlsNaXRTR4vA883o9_wjfXixQtLqBI6RYYt8296T9dGzzj_VR6GoD1qvTR4n_q6OjOxjTUEiuEMYcPccvLxcTc342lfr3lL1_opy_tPyxSrX2ci1tCsOK	Kumar Apoorva 	31	kumarapoorva366@gmail.com	f	\N	f
181	Owner	2023-02-18 17:29:20.548153+00	180	"{\\"1\\": {\\"answer\\": \\"sele\\"}, \\"2\\": {\\"answer\\": \\"20\\"}, \\"3\\": {\\"answer\\": \\"sarenarai61@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"no\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoor \\"}, \\"9\\": {\\"answer\\": \\"i do my work from home \\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	f4PtiwuCQc-dR2MDkJfgMU:APA91bHe4wx1cPczRa9K5ne624rY1Dxu5gxlPBW_-LqYjADCxgh4nATQd62mUOgFDg-XDEcmS0qL4Y-WqaMOBdhVUTBUH4phmENc3cjBpo8jHEDgzS3QhOkWmMcoESseXW7HBsCsGX-q	sele	20	sarenarai61@gmail.com	f	\N	f
185	Rescuer	2023-02-19 08:32:46.267311+00	184	"{\\"1\\": {\\"answer\\": \\"Sanchi \\"}, \\"2\\": {\\"answer\\": \\"21\\"}, \\"3\\": {\\"answer\\": \\"sanchi.saxena0410@gmail.com\\"}}"	d3yYfJSlSIeijaZQn6I5NO:APA91bGcPamvbFwT61Ln2xnKWWSr7Wa3TcK0WSzNvEgoJ4UfAMUghVkxJhLaWchoneDcetA4Q5teITE5CV7CIV9HWUNFuFQT9rdtg3O61GJhtUvW7-hks6opLz2cLHWzaSBc9f3vFfAO	Sanchi	21	sanchi.saxena0410@gmail.com	f	\N	f
196	Owner	2023-03-01 10:32:08.016538+00	195	"{\\"1\\": {\\"answer\\": \\"Paytm \\"}, \\"2\\": {\\"answer\\": \\"25\\"}, \\"3\\": {\\"answer\\": \\"paytm4509@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"paytm4509@gmail.com\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"hhgh\\"}, \\"9\\": {\\"answer\\": \\"hjk\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	fdm3UVw-SQK72H7NbZwDtK:APA91bGfNjJ4pYGOslh8ZPUps9tzGs7k76eadLQorlHXnwD9JUK5CE_vOf4nUjN5DHM5uTOUCIqoMRyBffvjgpQfV8C4IlZg5P_X-z3mxRXN0kbNgw2R24JwEW7kgMdBNmeU9WJIMSkr	Paytm 	25	paytm4509@gmail.com	f	\N	f
190	Owner	2023-02-20 09:44:20.411103+00	189	"{\\"1\\": {\\"answer\\": \\"Deepak Muniraju \\"}, \\"2\\": {\\"answer\\": \\"41\\"}, \\"3\\": {\\"answer\\": \\"deepak.r.muniraju@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"No\\"}, \\"8\\": {\\"answer\\": \\"indoors\\"}, \\"9\\": {\\"answer\\": \\"ofcourse \\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	eHLdJq80RtCn2glzujAjuJ:APA91bH_2avfo-y4SOsS0bXVH3IGzwcGyXyCTpoWn2ilGY9uM-WNCgJewyhS9UB8_S372-TmPr1nEDS-WddvEu6fFf9otsHQpoIWzr_ymLpqcAXUkLB4pkACmRURHp8o0knV15dIXkiq	Deepak Muniraju	41	deepak.r.muniraju@gmail.com	f	null	f
193	Owner	2023-02-24 15:20:23.873199+00	192	"{\\"1\\": {\\"answer\\": \\"Manu\\"}, \\"2\\": {\\"answer\\": \\"34\\"}, \\"3\\": {\\"answer\\": \\"manu.k.manohar@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"No\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"Mostly Indoors\\"}, \\"9\\": {\\"answer\\": \\"Yes. \\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	dhdtJWSsROS3Oxpqr64mDG:APA91bERKAWA7RDPLfZ6cVceIpkeoieYm-TQfZHj-L8zu5Nyhtak_PrSK5dopWzjgobTzzMQpf7u99_CaQFqnxAqurll5XJzt5MU1Duz-Erq-5FntY3F1mX9V-lOnMeMLqZvXXTniZAu	Manu	34	manu.k.manohar@gmail.com	f	null	f
197	Owner	2023-03-01 18:05:30.938734+00	196	"{\\"1\\": {\\"answer\\": \\"Archie \\"}, \\"2\\": {\\"answer\\": \\"38\\"}, \\"3\\": {\\"answer\\": \\"archie.rege@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"\\"}, \\"9\\": {\\"answer\\": \\"care giver\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	cLymys90SjqJLbPh-ZPBNE:APA91bFK_i6_UpxBESAHI3smyYhnKUUG-gXfKgslS1yRU4g6Licy1jlZ_cEulso8YrE5h2-qV6K_w84v5-H7Po6qVCspTR-VqQL9EkCSUHGX2Myv7ECBVfsUgdGv4IagtiG-stgKADzI	Archie 	38	archie.rege@gmail.com	f	\N	f
201	Owner	2023-03-08 07:43:13.67723+00	200	"{\\"1\\": {\\"answer\\": \\"Jyothi \\"}, \\"2\\": {\\"answer\\": \\"26\\"}, \\"3\\": {\\"answer\\": \\"jyothikumari6143@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoors\\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	e9fN4yK0Qom41-td0vOcWg:APA91bECYZBt1CIEAwI1L4-dHMgx2A-9oZJJqVmVam5V9g15bQ638FgPdAfSf4Qbof0qNhXd0w3nWeClE-zY5SO3CBOgvrFHTM3-Z9M3mV-ZXMpvwxqcM77_cuHm3ecuqi2iXm5hsDCC	Jyothi 	26	jyothikumari6143@gmail.com	f	\N	f
191	Owner	2023-02-22 02:11:24.737258+00	190	"{\\"1\\": {\\"answer\\": \\"Liji\\"}, \\"2\\": {\\"answer\\": \\"43\\"}, \\"3\\": {\\"answer\\": \\"lijihere@hotmail.com\\"}, \\"5\\": {\\"answer\\": \\"Yes\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoors..... apartment \\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	cQ4sOvkQT5WsnC77oKbKhG:APA91bEIy0m7gLELMqsO8nQ8ge-z9j1tcmUTQqjpmjiKDa5ZkUwJSKDYL7QqqYYSVVyC9isAJPzJMybORDTctoHDmRuungNWYXA50Bf3ia2izzRpWCMwbPqL0IWmaERPFRUPCgPaQe22	Liji	43	lijihere@hotmail.com	f	\N	f
212	Owner	2023-03-25 09:58:53.687507+00	211	"{\\"1\\": {\\"answer\\": \\"Shweta Mayooram \\"}, \\"2\\": {\\"answer\\": \\"28\\"}, \\"3\\": {\\"answer\\": \\"swethamundayil@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoors\\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	ctZnw7HbSVWhPn_nW8YXhY:APA91bFVSfAhSGUHbCmENN20DPN9EfciGJeIJVSkHTpd5a2YtYPfqxRJEUCEyZEalU3heqWkppy3eQFJG_rJv2pKjh2-VtqCFPEDalYDVjLv0DT_J8pd5AiBuz_Btc_DKksZEd69dkbb	Shweta Mayooram 	28	swethamundayil@gmail.com	f	\N	f
207	Owner	2023-03-21 06:28:40.172884+00	206	"{\\"1\\": {\\"answer\\": \\"Riju bagh\\"}, \\"2\\": {\\"answer\\": \\"22\\"}, \\"3\\": {\\"answer\\": \\"rijubagh2000@gmail.com \\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"Mostly outdoor \\"}, \\"9\\": {\\"answer\\": \\"yes \\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	ecTcBC55SWeOqKhHfhnuAb:APA91bH3SUnGxnJEb1Ivw20IQmypse_txoiksOLNm7k-EUDu1IDgmnWgM8s_qP61mKBRZ05Y82XA3fmDfgtfrsBVWksGajykoKlAixuPOaHlgUbT1DvBUqGGMTWqMkqEZYC38XLZt0Ye	Riju bagh	22	rijubagh2000@gmail.com 	f	\N	f
156	Owner	2023-02-02 12:30:50.00874+00	155	"{\\"1\\": {\\"answer\\": \\"swag\\"}, \\"2\\": {\\"answer\\": \\"37\\"}, \\"3\\": {\\"answer\\": \\"swagatam.nitdgp@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoors in the balcony\\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	eFfzbpUvS6uNhqgc79bNbF:APA91bHFUY-zzE82WU2qDNbiSjGT4CCwkO0aOh8Q9TdAfz4Wj43meMsLuVcKYMZ_wM78EG3kbBg7FmrWQhFnHtzdwJy_ddBaGBZCQ0yXcRF1wl7Xl-Yi8GjjZHML7074pW-cEYM-Cory	swag	37	swagatam.nitdgp@gmail.com	f	null	f
172	Owner	2023-02-14 09:55:42.175651+00	171	"{\\"1\\": {\\"answer\\": \\"Anjan Das\\"}, \\"2\\": {\\"answer\\": \\"18\\"}, \\"3\\": {\\"answer\\": \\"anjan882246@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"No\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"Outside\\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	de5EG8aJSJaeB8EnHSQci1:APA91bH59vSP-9f8FOdGXgnhmDo3iF0vXBcSHdCih33FVFt4t4tfWfTHP_nynhGZH5EnbFWxc7ZIw0guHz4UsFMW6AtlU4qsIOiFBb5KCWOI3MWh9fm23vbff0UwWM9UOgnWveLDIg8f	Anjan Das	18	anjan882246@gmail.com	f	\N	f
203	Owner	2023-03-09 06:59:24.377989+00	202	"{\\"1\\": {\\"answer\\": \\"Jai Prakash \\"}, \\"2\\": {\\"answer\\": \\"31\\"}, \\"3\\": {\\"answer\\": \\"lkodak73@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"no\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoor \\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	dYs8Ev6YQgGka_0kNvUJuz:APA91bEeEYNhFuwSJr-fxofPoeHS6GSqR6_1xA3q_otmr_WDEL06oXfwz_lcES6hEIvgmUSjtGTeSmeZXQM7TFS2WwSNzKKRwAHgIyWNUHMqUiQG0vqxYnaLpTXKhI6sg9a1It9TWxJx	Jai Prakash 	31	lkodak73@gmail.com	f	\N	f
209	Owner	2023-03-25 04:10:14.163052+00	208	"{\\"1\\": {\\"answer\\": \\"Anunay Khare\\"}, \\"2\\": {\\"answer\\": \\"27\\"}, \\"3\\": {\\"answer\\": \\"anujkhare23@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"I am a pet uncle.\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"He would be mostly indoors but I will take him out for regular walks during the day. \\"}, \\"9\\": {\\"answer\\": \\"Yes , my flatmate and friends.\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	etML4QrCTwmczolx5ObO2E:APA91bGe83dCvl3-Kw8QlCtPhg_SEWvXZWLk9-S6OiPfy6QG3Q_vYqCIm91mTj-BX7atjfHRAuwKeKiUP-xBntFFWlnRzEYVcGQK_E7xNxBK1grmnOe7-PJNCg_VZG3FOpHUQGHXfvc2	Anunay Khare	27	anujkhare23@gmail.com	f	null	f
216	Owner	2023-03-26 08:49:29.383564+00	215	"{\\"1\\": {\\"answer\\": \\"Ujjwal Kumar Bhowmick\\"}, \\"2\\": {\\"answer\\": \\"33\\"}, \\"3\\": {\\"answer\\": \\"ujjwalkumarbhowmick30@outlook.com\\"}, \\"5\\": {\\"answer\\": \\"Yes\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoors only\\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	ed07ICgHSo2_PmMpOEDG3w:APA91bEP66YzofjbEn2Xakdd54s3gY9DnZAODFSEQLM1ije23Zqwt40gIcGvyQG1it0IVnQ6rA2zwqJNGqI4N6I8KKU-meZQ10tyRB4dCqGg1mr5ILhp5MfhWA04KG-b1pwjX05Xuj8m	Ujjwal Kumar Bhowmick	33	ujjwalkumarbhowmick30@outlook.com	f	\N	f
302	Rescuer	2023-07-27 05:00:43.710473+00	301	"{\\"1\\": {\\"answer\\": \\"Debayan Sengupta \\"}, \\"2\\": {\\"answer\\": \\"26\\"}, \\"3\\": {\\"answer\\": \\"debayansengupta09@gmail.com\\"}}"	c41-yfIqSQOQb6w-5seFLb:APA91bGuPdYkZCzXSdCEydXhZu0-DxnEKcXp-PFQRr5SykpG0eHO7hcHqN97OkFdWKGypfT9vAhwZj-Y9RkJ_b3REjfioD2xQnSPaHI7DJZZuDsPL3Vz8LvByzN33uP09Nis--0y6oer	Debayan Sengupta 	26	debayansengupta09@gmail.com	f	\N	f
217	Rescuer	2023-03-29 17:22:00.71596+00	216	"{\\"1\\": {\\"answer\\": \\"pragya\\"}, \\"2\\": {\\"answer\\": \\"30\\"}, \\"3\\": {\\"answer\\": \\"pragya.mishra54@gmail.com\\"}}"	cL9RRyUKSIGtGrdoaxengw:APA91bGSUU4IGtC-dVQAoiFBqwmimdjM1tw6Fuf5TaH8O3OdvRDXYyuS2l0_DIcdpUM0XUQMwvs1Ilxz1Xx0mlFim-VxLKpnh_QsAmfoabt0xxHA7RUJ9VCDMcPNpne7hvKYDbZ7LVBB	pragya	30	pragya.mishra54@gmail.com	f	\N	f
218	Owner	2023-03-30 10:40:15.23209+00	217	"{\\"1\\": {\\"answer\\": \\"Nomika \\"}, \\"2\\": {\\"answer\\": \\"32\\"}, \\"3\\": {\\"answer\\": \\"nomichhabra123@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"Indoors.Rest wherever he loves to.\\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	dp1C6afTThurFZyrtF4UMr:APA91bEXcYzGNfF2-ab86KJMkFaC0wYdf_ZNUCe89SMmqxNXHx2p_4exUVGyiinuXiNNCJHgDCN7FAkPPoGO_kU4Mgygk0lkh35udvOqyiiCErUBix8ZbI3bdzhlHxtt2tZCXoKf82h7	Nomika 	32	nomichhabra123@gmail.com	f	\N	f
219	Owner	2023-03-31 16:32:32.689845+00	218	"{\\"1\\": {\\"answer\\": \\"keerthanasenthil\\"}, \\"2\\": {\\"answer\\": \\"20\\"}, \\"3\\": {\\"answer\\": \\"keerthanasenthil07@gmail.com\\"}, \\"5\\": {\\"answer\\": \\" in current too\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoors\\"}, \\"9\\": {\\"answer\\": \\"most probably we wont leave them \\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	crxWB_utS8axiusjhHWHTF:APA91bGGY4SJhf7Svt5EDni00_nBXL2HIUyROLFcTouzLYBIf298NkfuJ8JPbbtZMN3uafkNDpAY8yugRq9KXgvqjVupcacIXTxyG8_nj-TMjVFUTZ_U6dmcfCyt8-VunoVLalHfPSgK	keerthanasenthil	20	keerthanasenthil07@gmail.com	f	\N	f
220	Owner	2023-03-31 19:40:16.008028+00	219	"{\\"1\\": {\\"answer\\": \\"anjali \\"}, \\"2\\": {\\"answer\\": \\"25\\"}, \\"3\\": {\\"answer\\": \\"ar2553213@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"anywhere he likes\\"}, \\"9\\": {\\"answer\\": \\"yes we do have a pet and we never leave him alone\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	null	anjali 	25	ar2553213@gmail.com	f	\N	f
228	Owner	2023-04-07 01:36:15.342228+00	227	"{\\"1\\": {\\"answer\\": \\"bindu\\"}, \\"2\\": {\\"answer\\": \\"49\\"}, \\"3\\": {\\"answer\\": \\"bindusreekavuru@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"no\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoors\\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"No\\"}}"	coFjLseQQQK96XzHzH6lqh:APA91bEYFR68GlvCM7fBF0PBiYYiDM_ni-3Fc9-lBIpCuwCOOoj4COohoe0d5-2L_QSXamio_SchGQE31RzHYfH_7Vn_wPITxqmux9_lAli9cwfiuGGlVazaGw0n5MYQPhau8CSum00o	bindu	49	bindusreekavuru@gmail.com	f	\N	f
227	Owner	2023-04-06 17:46:01.336932+00	226	"{\\"1\\": {\\"answer\\": \\"K. KUSHAL\\"}, \\"2\\": {\\"answer\\": \\"20\\"}, \\"3\\": {\\"answer\\": \\"kkvrs1302@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"no\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoors\\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	cgIp8GKwTg-QBnZ2_x5zV3:APA91bFWDWhFauRcTjoZQUPDFmT65d3Ws2L3nRdE9yjy0rA6m5nVG8pxLvbzK1q8CYGTom0u5HT0YrriP1eZ3yZsPw-e64t5quH9meuOkXQYFctjh_YG65FmU9EphZCGeDon7l3d3h6V	K. KUSHAL	20	kkvrs1302@gmail.com	f	\N	f
223	Owner	2023-04-06 08:29:59.578976+00	222	"{\\"1\\": {\\"answer\\": \\"Sowmya\\"}, \\"2\\": {\\"answer\\": \\"27\\"}, \\"3\\": {\\"answer\\": \\"bhargavi. shamsundar@gmail.com \\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"he Will be indoor most of the time\\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	dq8gO7dSSbyUZqJJuDJf9V:APA91bEVLTJWNJDjqr9cccslLJ5cMSOEZEXvESd5fBxBUCUwz5G-L7R8uBb8iFYzw6fsAjW1oLzO2qdr0OFP3vYWUbxKIIJ-d-jJSmEx4LwfHQpd1jHBU9-CS8HRUlsZaBQevmF_Mp_h	Sowmya	27	bhargavi. shamsundar@gmail.com 	f	\N	f
222	Owner	2023-04-05 03:54:59.160933+00	221	"{\\"1\\": {\\"answer\\": \\"jyotismita sarkar\\"}, \\"2\\": {\\"answer\\": \\"27\\"}, \\"3\\": {\\"answer\\": \\"jyotismitasarkar330@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoor\\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	cFBpVRAhRpC-CJw-k9U6xz:APA91bGBrGb37BLEOctg0ncIy7FNq-2cgXpqu0InI6CRrp1ybSA556jLmN3oeb0ojTUDttzpoNGYY4Q-l3vVYY2O4aBy5kVcP6zD4WhOgoZQKUcYR1PMR8WsptrsR7ADpioVJlgE_Hxb	jyotismita sarkar	27	jyotismitasarkar330@gmail.com	f	\N	f
224	Rescuer	2023-04-06 13:35:22.98705+00	223	"{\\"1\\": {\\"answer\\": \\"lavanya Chowdary \\"}, \\"2\\": {\\"answer\\": \\"21\\"}, \\"3\\": {\\"answer\\": \\"lavanyavennamaneni05@gmail.com\\"}}"	cvfC3lznQk61CUkgYc3QHs:APA91bGf9HyDBO5ZZm-nsur4GQTFUpFKZUVdL1M4fW2wODZPasvGRz0XXCgO29hBiYRepkYUt2he2Ft9850bCIejpZPQywCupORl4sTVT_aNScm9-l_83ON1mDjmqD05_iDmm2kWE-RK	lavanya Chowdary 	21	lavanyavennamaneni05@gmail.com	f	\N	f
221	Owner	2023-04-02 08:35:21.960616+00	220	"{\\"1\\": {\\"answer\\": \\"unknown \\"}, \\"2\\": {\\"answer\\": \\"20\\"}, \\"3\\": {\\"answer\\": \\"jenkart94@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"both\\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"No\\"}}"	fc1tsPaFQUeKl9Qh16RM7b:APA91bHaI85rBps1Nz9HlZx0kkkph9SFjUyOHoXgQ0alMfPQ0fxQeTOFTT6wNnAYPX2VLer6rL5NN8YdnTbMcolZpc3-yE095Ml_OXnnjF8neK6LXftiVPSR8IPBZCKVJGU-912Xmdcr	unknown 	20	jenkart94@gmail.com	f	\N	f
225	Owner	2023-04-06 15:08:47.786655+00	224	"{\\"1\\": {\\"answer\\": \\"Siri\\"}, \\"2\\": {\\"answer\\": \\"26\\"}, \\"3\\": {\\"answer\\": \\"sirilaxmi28@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"both\\"}, \\"9\\": {\\"answer\\": \\"bit difficult \\"}, \\"10\\": {\\"answer\\": \\"No\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	c-l8mTvzTOukgdMtJveMlz:APA91bF2qJqWNKQixLw6c6Ufwlq0PiG8b74XgbToopWY4pwRgn9rESmXeED_NgW63gB5XJCpb4V1Y8mccXzYOtOe8U2hzeYuJCUUzSNJibMx1io-o-pxXXv8NPxdRbzD5AIiDrvrQiTp	Siri	26	sirilaxmi28@gmail.com	f	\N	f
229	Owner	2023-04-07 14:29:12.691123+00	228	"{\\"1\\": {\\"answer\\": \\"vishakha\\"}, \\"2\\": {\\"answer\\": \\"19\\"}, \\"3\\": {\\"answer\\": \\"sharmavishakha621@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoor\\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	fbogkG_zT_-IasG_kAJnsp:APA91bHE6o1WrcHs8ERBYYiXWccC_1sy9Hum9MYdHKZtFPv8-dq5uqDVkyMuSMGGrRAykup4HyPkR8sPYXQH86aYNISe4H6uvXg3_XapbXIxANbG20NbTUNqXDyxOjS8ETsw7NII77x1	vishakha	19	sharmavishakha621@gmail.com	f	\N	f
226	Owner	2023-04-06 16:33:44.466483+00	225	"{\\"1\\": {\\"answer\\": \\"leena\\"}, \\"2\\": {\\"answer\\": \\"38\\"}, \\"3\\": {\\"answer\\": \\"leena9984@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoor\\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	eisavU4ASRy7Sqme6AYxfx:APA91bFR1GmTOciCqyEHHhspiPu-bC2fc30mYeKkpFT9pYrxEHQ88t9ipT3ayuMjJBdEQ0mtrKDiGNfJ6q5feeQzp5TJtKnpzFPtG3YsgQaEQo30oGCPNqqATbsrfXDClVPbGozCWJW_	leena	38	leena9984@gmail.com	f	\N	f
276	Owner	2023-07-07 15:59:55.41928+00	275	"{\\"1\\": {\\"answer\\": \\"harini\\"}, \\"2\\": {\\"answer\\": \\"45\\"}, \\"3\\": {\\"answer\\": \\"seemasm78@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"no\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"both\\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	fcFFG99PS8Odyz0QqQRsV5:APA91bGOrrXgp4vQZ9FBOSDK3roha91hWmd4_Xbikw68nb1t02ZThVM0iMU_W9eVN-OaGsyBZbiylYN2bonuwXu26p8seCeFDQloXqrep_w1p5n3umR4Nq8zqNeDk2Yya7zUe2WcpFIz	harini	45	seemasm78@gmail.com	f	\N	f
230	Owner	2023-04-07 16:21:56.819384+00	229	"{\\"1\\": {\\"answer\\": \\"kalpana \\"}, \\"2\\": {\\"answer\\": \\"33\\"}, \\"3\\": {\\"answer\\": \\"kalpanakavi03@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoors\\"}, \\"9\\": {\\"answer\\": \\"I won't leave my pet alone \\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	frsSIepLSTGWCqkjL0Eybz:APA91bGiZCBzNi8VdffRuNTyLyM-ndQ5uim6KaU0_rwdOND1eJJElYjuDcHU9gXSJbV5emROihOd-n_vvTqkj4vFIozdrijZ9DmMklEuUC-1ft39CvsbB_ZLuF2vjzjpdB8ch5Y7vrvE	kalpana 	33	kalpanakavi03@gmail.com	f	\N	f
231	Owner	2023-04-07 21:27:21.031533+00	230	"{\\"1\\": {\\"answer\\": \\"Vishal rao\\"}, \\"2\\": {\\"answer\\": \\"33\\"}, \\"3\\": {\\"answer\\": \\"vnetwork29@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"both\\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	esbWWbNyRBOuAuJaYRdACg:APA91bGFsi1s0ZZ4difG-rVeadahhSxyEJhtke26J4DwQm_aQZtPPm4VRAmF3IF27xnEC2_hhDWnd2SN1pJQTrHtdZ-O7w0cgZb7gg7PAJ9IRJYmGtHqTgdK_L8SE7bR4xbbQ36hJfgn	Vishal rao	33	vnetwork29@gmail.com	f	\N	f
232	Owner	2023-04-08 05:43:31.471797+00	231	"{\\"1\\": {\\"answer\\": \\"Esther\\"}, \\"2\\": {\\"answer\\": \\"24\\"}, \\"3\\": {\\"answer\\": \\"thabithabace@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoors \\"}, \\"9\\": {\\"answer\\": \\"yeah\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	d0iGcK8WS6mrvyPGDsjTXA:APA91bGbcgVeifcyx99HTNpwo9CCPwRJQKOL0yEOhRdLLsJnKvvv0cEsVsUdN8MQhaKaeA3QTUC8lkuw5aC_7VMk16VF2uOdKk_KfmH15wwQP6-9VHwA6L6L14c4ohWtbkbT4VjAwaa7	Esther	24	thabithabace@gmail.com	f	\N	f
237	Owner	2023-04-10 07:17:18.593103+00	236	"{\\"1\\": {\\"answer\\": \\"Sanjay Rao\\"}, \\"2\\": {\\"answer\\": \\"26\\"}, \\"3\\": {\\"answer\\": \\"raosanjayrao1997@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoors\\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	fKSWW4lZTbmAC7w5D-iVMw:APA91bGyLNcMM_EhCHKZq21rEZiAw4U_l8ZV2KsI4OleX1Qs-YUHBgFW07qIV52lGxOcI-VX30uKvSjZJFE4VJjRXoeq75SlpEWcdk88wIplwpo1DiVQaU5olvTq1pP1HkZK0ZVauwwC	Sanjay Rao	26	raosanjayrao1997@gmail.com	f	\N	f
234	Owner	2023-04-08 15:55:54.533004+00	233	"{\\"1\\": {\\"answer\\": \\"Akshay Shewale \\"}, \\"2\\": {\\"answer\\": \\"25\\"}, \\"3\\": {\\"answer\\": \\"akkishewale0897@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"Yes\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"Indore all time \\"}, \\"9\\": {\\"answer\\": \\"Yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	dpoWU6CjTXC3Oilbabw9og:APA91bFqEV23ujWGS0uw30cJBkBZecqr3YiHRJuFU0I2TNHla8RvEBMoTCR_Tmlm_1TQJC-6uvFCjA3Q-W5hhQ74qUUfwu5w_h1YxuQh7EijXY06_9AogE0sVLm_6KQMSeG2LaHrdKRz	Akshay Shewale 	25	akkishewale0897@gmail.com	f	\N	f
235	Owner	2023-04-09 13:48:33.380792+00	234	"{\\"1\\": {\\"answer\\": \\"Ashif\\"}, \\"2\\": {\\"answer\\": \\"28\\"}, \\"3\\": {\\"answer\\": \\"ashif.b.salim@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"No\\"}, \\"8\\": {\\"answer\\": \\"indoor\\"}, \\"9\\": {\\"answer\\": \\"sometimes \\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	cuU6zdlYRUmGEgqw-QjEM4:APA91bGaWdzrwpaU2awLz5rJ_DwiQ37QzzvNZP0tXv3tySBKWuOsYYGGkF1GpeShkjcaIoFSOi6Konl0QvCn-tY7E-UMtXIrrTBfQ8_BMSvrebuw4neHO8WR5K5FBAUnxTl_y2EECLz_	Ashif	28	ashif.b.salim@gmail.com	f	\N	f
135	Rescuer	2023-01-20 10:33:14.895391+00	134	"{\\"1\\": {\\"answer\\": \\"Catherine \\"}, \\"2\\": {\\"answer\\": \\"48\\"}, \\"3\\": {\\"answer\\": \\"catherinejohnson10@gmail.com\\"}}"	eMQu_66gQX6QRfdbuyOt_I:APA91bHGGyZ0k7m56IHoFrQq3od1fk95E2kg4Mg_4HAxWXh_kNiiqCUtsKmtH25nnYGqLfIC2fCE4cN93eAdU-B7WbUOtPXjVq4dlFU6kv-UeBu16htR_1bnVK-QfkxW1Hs1OnreOvh9	Catherine	48	catherinejohnson10@gmail.com	f	\N	f
233	Owner	2023-04-08 12:17:34.031773+00	232	"{\\"1\\": {\\"answer\\": \\"Koush\\"}, \\"2\\": {\\"answer\\": \\"29\\"}, \\"3\\": {\\"answer\\": \\"Kowshikhardy@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"no\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoor\\"}, \\"9\\": {\\"answer\\": \\"no\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	eYlea3C8TlupVCV-7uiG7S:APA91bGRUIGTiBjhSAT1MCw-Spc0FF183d-VVANmjKh3Xwnw2mWLVtOVVwE0q5C-OodyMOkjBHBxXUDrQ6d01415ZYflX7M5HEtNVt9YxohnY8FjcvI3R3nn0syDLwlZVM2IlAGSw0kO	Koush	29	Kowshikhardy@gmail.com	f	\N	f
236	Owner	2023-04-10 05:37:07.806774+00	235	"{\\"1\\": {\\"answer\\": \\"savita \\"}, \\"2\\": {\\"answer\\": \\"50\\"}, \\"3\\": {\\"answer\\": \\"shd_1973@hotmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoor\\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	eppELqhQSCCJi8ESSlg9dq:APA91bFn5Ss24cIC0jGWrvjdypzmq4Po_zl68tn1qFS5Q6y1x0qjAPW2O1mlcRNoU4fGOZZHZzKf9iyLmD0ENfrwFuw0KicQBy2zUyF_WRkq6KzorKr1I7AteQZQXlLM0YWtHiZG4oij	savita 	50	shd_1973@hotmail.com	f	\N	f
238	Owner	2023-04-15 06:29:23.027286+00	237	"{\\"1\\": {\\"answer\\": \\"Archita\\"}, \\"2\\": {\\"answer\\": \\"29\\"}, \\"3\\": {\\"answer\\": \\"archita.mal08@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoor\\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	ft_BpFPfSZ-yP124Xa9uAa:APA91bHIpwWeFtMlGvdKFvMySWTUDTTdmSdvZNOVK_YBQH9pum5x0ksgLiy-ez1aNiTFvrCnN0JYKz0YgTQfJSFefp-wLFiifYNj4pTf_q63juJv2CHhWcsPElCsvIlSBiKCEUrZ-kbK	Archita	29	archita.mal08@gmail.com	f	\N	f
141	Rescuer	2023-01-20 23:38:39.38881+00	140	"{\\"1\\": {\\"answer\\": \\"Mylos Rescue\\"}, \\"2\\": {\\"answer\\": \\"26\\"}, \\"3\\": {\\"answer\\": \\"kush@mylosrescue.com\\"}}"	cnIoyo1bSUegqEi3PVM41r:APA91bGQ1IHqsNkaA7R6GT9TEYErSMrgmFaVdHyaw0pvHdr__STGgDXQ5J8v7TMlTT7lHQxwRKTYV61z3H8aEoFfiOxKWSMKCmfqZOKK97KorhWqOjfkMz3id-qXFCpNTWGhQ1lJob7w	Mylos Rescue	26	kush@mylosrescue.com	f	\N	f
239	Owner	2023-04-17 19:09:41.724103+00	238	"{\\"1\\": {\\"answer\\": \\"abhishu \\"}, \\"2\\": {\\"answer\\": \\"29\\"}, \\"3\\": {\\"answer\\": \\"abhishu22.nandy@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoor\\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	eHOaUeRtQ_O9BWZcMbs3Xs:APA91bFW6bIkzEl5pEUwVhNyThr-m5UjmvyjllP27deyKdVWVPbm8CrNQAwSKzVEZ6KoiuYId-FbAYszsGjJi_eWc04WIqr0H8oxfOruf540FaFgwxX_QCXY48_BXqidceN_5f8gzjhN	abhishu 	29	abhishu22.nandy@gmail.com	f	\N	f
240	Owner	2023-04-18 09:39:58.517036+00	239	"{\\"1\\": {\\"answer\\": \\"Pranjal Rathore \\"}, \\"2\\": {\\"answer\\": \\"27\\"}, \\"3\\": {\\"answer\\": \\"pranjalrathore12@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoor\\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	dFU48QUsQtO7UiNcPdJfjb:APA91bHxZrJ2yXUvQ-mIg5PPYLTTiqT00wDFdnwqkG8bbEKWZQhTUBAKxVW4u2HPQTgDsd9eJnAjvYYeJNZvtGrVVIyhjpyrWGxDmCI5JWWBiMs0Av9Mz9hn4CFCcvZsWusEGhl04q82	Pranjal Rathore 	27	pranjalrathore12@gmail.com	f	\N	f
250	Rescuer	2023-05-19 15:24:35.44798+00	249	"{\\"1\\": {\\"answer\\": \\"Raghavendra R\\"}, \\"2\\": {\\"answer\\": \\"40\\"}, \\"3\\": {\\"answer\\": \\"raghavendra.swadhari@gmail.com\\"}}"	eo8dyJ9TT5yp3U1b-YhEGV:APA91bHXuHWrSm6G2gR2RTiBy5HtQ-GH0FoNu7zYWWaiHUXu0xUz0IfKcL9AikRltJ87U3bsSl6oJfbEAsTnhTBhM3Fxb-EQrBD66J6aE76dKYb0KneV_DKuVkrHkSwT-gC76J9sqRKY	Raghavendra R	40	raghavendra.swadhari@gmail.com	f	\N	f
248	Rescuer	2023-05-13 07:20:56.66878+00	247	"{\\"1\\": {\\"answer\\": \\"hari\\"}, \\"2\\": {\\"answer\\": \\"28\\"}, \\"3\\": {\\"answer\\": \\"nammihariteja@gmail.com\\"}}"	eSPDodJ9THGVFRrTBsSTpV:APA91bHTQ3yKayrK5iay3xUJq-z6pyW8QpZ473lz2QrMuXOCevWp7sqDNdDHFtqf_WXzP8qQ8u765hpyXsOEa2K6EDMciNvQZozCuxkHlsotWiNEZvyQ7t-reBXHH1IsUCJALX-CUBtS	hari	28	nammihariteja@gmail.com	f	\N	f
295	Owner	2023-07-19 16:47:50.85589+00	294	"{\\"1\\": {\\"answer\\": \\"Sreelekha \\"}, \\"2\\": {\\"answer\\": \\"23\\"}, \\"3\\": {\\"answer\\": \\"sreelekhasreeram3@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"Indoors\\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	doRXoASwShebNpeQ4Igswm:APA91bErvaHn2lbLTSMZiBa-83K4FCHiDiI-oJfzSlkZAk5qq1BLJRxBOJ0_epOQ2wHHdRPgDyqBgs6S_6g2EJjHaMsAJoe2-l5mvIQaKeyVwxzYDIyfHPKVQhuNHD43sWYHqBxO0HaW	Sreelekha 	23	sreelekhasreeram3@gmail.com	f	\N	f
271	Rescuer	2023-06-23 11:39:02.535163+00	270	"{\\"1\\": {\\"answer\\": \\"kunal\\"}, \\"2\\": {\\"answer\\": \\"40\\"}, \\"3\\": {\\"answer\\": \\"kunalbasu1983@gmail.com\\"}}"	eMZmEBBEQKC61fS_mQcBqr:APA91bGS9E6UjHuiJitq7Tq69dJ-ySvy8NmV89UNLL3tzwEIt0jPTxjA_CfiODHwusxsaybPKSRObDSVzPvYwSgwQMkqvCtsYGXigzfNhpVo_QzfnsAspSxKiIMEAWEdrjUVlq3TI4vs	kunal	40	kunalbasu1983@gmail.com	f	\N	f
254	Rescuer	2023-05-29 21:46:51.148405+00	253	"{\\"1\\": {\\"answer\\": \\"Pruthvini Prakash \\"}, \\"2\\": {\\"answer\\": \\"23\\"}, \\"3\\": {\\"answer\\": \\"pruthvini20@gmail.com \\"}}"	f92dRHVgTAaTwHJ0HvtLEr:APA91bFtL2fUNdwcRAku03ds19E2bOtKVj_avjGEKxsv-htGCxYGAWDaLViu2fiBhQmG1pEPxzfh8UmfY102vo2Uf9ariPPcn_i0fl8jUhTPyvNZlScrlkf7vBhNlTtjL2wD0RCHYO2T	Pruthvini Prakash 	23	pruthvini20@gmail.com 	f	\N	f
242	Owner	2023-04-22 10:47:46.788881+00	241	"{\\"1\\": {\\"answer\\": \\"Rosalin \\"}, \\"2\\": {\\"answer\\": \\"34\\"}, \\"3\\": {\\"answer\\": \\"mishrarossalin@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes \\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"50-50\\"}, \\"9\\": {\\"answer\\": \\"maid and Cook \\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	ci0BIVXJQdWpkw-OMnewNv:APA91bGlLwgeQn9bipBEqkFD5WM5irsrM8xPBdXF37AF4dr52U6rgKcuFHUQst6M-tBEWwlwmx1B6jHRUjj8TMCp60XZzgOhHEyyFNnCB7cpi1HEVlgm3mZPVba8SLvzx34b9fDNeBGL	Rosalin 	34	mishrarossalin@gmail.com	f	\N	f
164	Owner	2023-02-04 20:44:56.927193+00	163	"{\\"1\\": {\\"answer\\": \\"Animesh\\"}, \\"2\\": {\\"answer\\": \\"32\\"}, \\"3\\": {\\"answer\\": \\"animeshp17@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"no\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"depends, on weekdays pet will be indoors during office hours and outdoors after office \\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	fSL_WuMUTBOy1PpUYfF9jr:APA91bFTxw9c9HTzo3XaRlZyevU4znYlhTZXzSysrbalRa2QYKdZ7rkRRGiHbRj5yGioD6tu95Wsto374QfVwoOWH5eKJEGqkQA2YXPM2qz4z-xwAVLnjPp8fM4KHVjKPQnkFlnfTj7j	Animesh	32	animeshp17@gmail.com	f	\N	f
256	Owner	2023-06-02 17:49:59.260369+00	255	"{\\"1\\": {\\"answer\\": \\"Rahul\\"}, \\"2\\": {\\"answer\\": \\"25\\"}, \\"3\\": {\\"answer\\": \\"rahul.kumar.260997@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"Yes\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"Indoors\\"}, \\"9\\": {\\"answer\\": \\"Yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	eCtMQXZPS6S0c8Fo-elFew:APA91bHjK1qRneniZE4HJNVoWMvK4NX_Dg34aG8S-tn6C1c71lM8M_Bltcp7nrQkBvSreGOh8uAGOlymuzXkiDHE7JGRZmVRJhwjwZuv39YV4qjz9930MPpB4ix3QIJWak_AwFecOQBQ	Rahul	25	rahul.kumar.260997@gmail.com	f	\N	f
251	Owner	2023-05-23 02:59:59.784231+00	250	"{\\"1\\": {\\"answer\\": \\"Sritam\\"}, \\"2\\": {\\"answer\\": \\"31\\"}, \\"3\\": {\\"answer\\": \\"sritam09@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"depends \\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	fcozx-62TG-RIZjhDG7iTU:APA91bEWqswIxt1R54cQCfckiqLrKSpt6IS8ztyVAmAeDFLvPBqpw1MPP_u4a1HZYVR-gBHb6dGAP-ncmM-Fl7VHUO61RZRgxEQtqu0qDlgM-bFU6aAsg3geXMkL2x7YKLXW9WpQgO0P	Sritam	31	sritam09@gmail.com	f	\N	f
257	Rescuer	2023-06-03 12:24:21.304403+00	256	"{\\"1\\": {\\"answer\\": \\"Vardhan R\\"}, \\"2\\": {\\"answer\\": \\"30\\"}, \\"3\\": {\\"answer\\": \\"vardhanarajasimha@gmail.com\\"}}"	dDLV8QN3QNWrNMbbK9deQ6:APA91bGN9FxPuhe4OsVSPypemTWvYC86VT4gwrO_vKFGSiEHKVgnFJGjt8G8Q5dFjbpK6WYYHs_NI1I9APZLz99XyNvrUWoYngwwd5YZO8aQ68sFTiUI67h81jZzH_8ajkMBmrfmSJSA	Vardhan R	30	vardhanarajasimha@gmail.com	f	\N	f
253	Owner	2023-05-28 01:12:16.658261+00	252	"{\\"1\\": {\\"answer\\": \\"Triveni Muniraju \\"}, \\"2\\": {\\"answer\\": \\"21\\"}, \\"3\\": {\\"answer\\": \\"trivenimuniraju109@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"Yes\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"Indoors\\"}, \\"9\\": {\\"answer\\": \\"Yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	e8SsQa-dTrqAWgxpS-Uix-:APA91bGfrK4EVGtPoMAsDJBau2_AXS0Bir5rHz-y_LP-VKMGhu40sJ8SBsqxeU_L6_EBYwRslcIR28tll1Z3uLJSFLa44QVtYeuMEhS_qLtLDuO1lhNapUap4diUOvqG2gaCs1J2bYLJ	Triveni Muniraju 	21	trivenimuniraju109@gmail.com	f	\N	f
249	Owner	2023-05-15 06:46:57.14528+00	248	"{\\"1\\": {\\"answer\\": \\"Keshava\\"}, \\"2\\": {\\"answer\\": \\"32\\"}, \\"3\\": {\\"answer\\": \\"m.keshava29@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoors \\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	cGKyu8-FRrihEuFxnqCzwS:APA91bHpSOL5I-AuPlXVkdSqG7HdvEDP0ZUyw2z8eTp-ohRwvF6CGiwshzi2QsVVR0XrtZRQuqwordmUxl5gY9IJT4ofT-JEBk3ktfYODNQXTiGlHxMivBYHchuqQpTZddGIhSLOvL7z	Keshava	32	m.keshava29@gmail.com	f	\N	f
177	Rescuer	2023-02-15 15:52:03.419212+00	176	"{\\"1\\": {\\"answer\\": \\"Anish \\"}, \\"2\\": {\\"answer\\": \\"21\\"}, \\"3\\": {\\"answer\\": \\"yash2830kaushik@gmail.com \\"}}"	c8odvq3PTGGxBwDUgKyJsJ:APA91bEyelXz0i1REvebzmNMxuUrtyZ01JgaDycdGDmt4TELI-RLD8n0Rt14dIKmALqYdj3XAJDvWyQONDi654GSpdz0Zyuws9AXElEiVU9x5SlZ_0VoyD7AgGhUV1hT26bNlm86u1u0	Anish 	21	yash2830kaushik@gmail.com 	f	\N	f
241	Rescuer	2023-04-20 10:38:30.729914+00	240	"{\\"1\\": {\\"answer\\": \\"Harshitha Radhesh\\"}, \\"2\\": {\\"answer\\": \\"30\\"}, \\"3\\": {\\"answer\\": \\"harshitha.radhesh92@gmail.com\\"}}"	dQtuKnDnQ-6PT0_s3Ss94-:APA91bGieJWLoanuN--Rokh7bYZu79j44LsCH-A6lHlRfikR2VXJWTJT37bOzRvb0UMDxGROvlxwSTP-QoW9PbYtkQFuJWOVNdtT2ECgxwcGQM4rPfjFXyRFI1iQ5g4QXJB2mJdlI6bo	Harshitha Radhesh	30	harshitha.radhesh92@gmail.com	f	\N	f
255	Owner	2023-06-01 08:02:33.642031+00	254	"{\\"1\\": {\\"answer\\": \\"Sidharth \\"}, \\"2\\": {\\"answer\\": \\"30\\"}, \\"3\\": {\\"answer\\": \\"sidharthdwibedi@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoors\\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	dA92Mx31SWC1vY_O4ducH5:APA91bE2rY9JTuvdQ0qM3w3y1HKsmL2p57sVXHM97cCyCC6XS5U-uXiz0mI06NYUY8lk1hB0d4F4sGm1PToOFnjTZ3pgOB6FciW8_r5-cRK7rLJakXE3lPSbU_kRuTRQYrWg8w5LeLt5	Sidharth 	30	sidharthdwibedi@gmail.com	f	\N	f
258	Owner	2023-06-06 07:07:48.370074+00	257	"{\\"1\\": {\\"answer\\": \\"siddhi\\"}, \\"2\\": {\\"answer\\": \\"22\\"}, \\"3\\": {\\"answer\\": \\"siddhijagade6@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"no\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"outdoors \\"}, \\"9\\": {\\"answer\\": \\"no.\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"No\\"}}"	flPWhyJwSQu2sHAPQM71n6:APA91bEs3iQt5qxKddbJrFKSyuMKPqUQrr2pNBGN29nXnA1JHWxLK4nEfP-qX5BunH1BdqUkg1z1tRmb3hUyPzdBZZmN0OrsX4ivk63xwgXffcrS1oRec4KXJfCjOHiqv896-9TnLoLu	siddhi	22	siddhijagade6@gmail.com	f	\N	f
264	Rescuer	2023-06-14 04:43:58.568718+00	263	"{\\"1\\": {\\"answer\\": \\"Praneetq\\"}, \\"2\\": {\\"answer\\": \\"30\\"}, \\"3\\": {\\"answer\\": \\"praneetah.93@gmail.com \\"}}"	fTiYMdpwTbe5GaiYf9HI8a:APA91bGNpA85F9n0vMvg7P8kcAKIXyPWLC8IagqJbTb_V0YKLQwP3uJRlyZphz4jnEQTqxRaLwtUVdX4CdUY4NmQqJhDrMUGXAAaNyNSyH2dIsty_z4UHzOXOs9XdJhLaY9xPaXAUrIG	Praneetq	30	praneetah.93@gmail.com 	f	\N	f
277	Owner	2023-07-07 19:03:29.560894+00	276	"{\\"1\\": {\\"answer\\": \\"neelima \\"}, \\"2\\": {\\"answer\\": \\"25\\"}, \\"3\\": {\\"answer\\": \\"neelimaverma16@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"outdoors\\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	dGeSNB7fTeuOU8RKXUItDz:APA91bEZpsTNYrFLp7bQKBw1xZ9e0LnsgOj5dkgl97RZ5vZ1sQfRXlgEuxO4i9ZoEW8GIX5shmppxFwdWlJF4XoAWvEKEG2dZHxml4EBy5E2whKV7LVoA4AG6P9PNSjIy6typQ1wuiW0	mini	1	neelimaverma16@gmail.com	f	null	f
322	Owner	2023-09-08 07:27:48.651541+00	321	"{\\"1\\": {\\"answer\\": \\"Sridhar Raamalingam\\"}, \\"2\\": {\\"answer\\": \\"51\\"}, \\"3\\": {\\"answer\\": \\"shridar.ramalingam@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"Yes\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"Yes\\"}, \\"9\\": {\\"answer\\": \\"Yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	fsSvWZFPQT64v2ZZB4tNFO:APA91bEm6aC-YC6_LPTXdyn3urWwh65sm42tVctL8-9zeXiv9NKs4jnXAri4a9lIyRMxROjdpKxgYEufhrtQetKeSs5eGjpsGe273R7Us7QQIuuvYFmL53_91G-1-4osHXpJIDLeYyCP	Sridhar Raamalingam	51	shridar.ramalingam@gmail.com	f	\N	f
309	Owner	2023-08-12 14:52:33.293379+00	308	"{\\"1\\": {\\"answer\\": \\"mastan Ahmed \\"}, \\"2\\": {\\"answer\\": \\"34\\"}, \\"3\\": {\\"answer\\": \\"mastanahmed78@gmail.com \\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"inside home \\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	dGANJCA7RL66WOrcxiECsi:APA91bF0ges3cqdhQzoC5uVU7kUAYTltKHg82sRCUTUaQq4xXCcPYaLMtBYKtEM-TrWp3cyl6yR0mUD1BbTSoEKP5IceqDzlijkPzcLFauEiNIIskJJ2XQ24nYv0UBAqprdmLvXXxdyb	mastan Ahmed 	34	mastanahmed78@gmail.com 	f	\N	f
316	Rescuer	2023-08-19 01:34:59.528451+00	315	"{\\"1\\": {\\"answer\\": \\"Ashok \\"}, \\"2\\": {\\"answer\\": \\"26\\"}, \\"3\\": {\\"answer\\": \\"bakkirureddepa@gmail.com\\"}}"	eEOL34KgTemxHqF-gE3pL0:APA91bFw-D0WzIZWILgX6sOab3LgeROpNdRhFS8Kr3yG-a8VtrXF0R6UdsOUfzN8u5d8esms-xAU60EoTrwfqT8ECqOnsXxcoHFJWZH5PxzfmgymkhSVi5QCJbZQGBoAkgZRP5YRK6ID	Ashok 	26	bakkirureddepa@gmail.com	f	\N	f
289	Owner	2023-07-17 12:45:09.722819+00	288	"{\\"1\\": {\\"answer\\": \\"Santosh Jadhav\\"}, \\"2\\": {\\"answer\\": \\"44\\"}, \\"3\\": {\\"answer\\": \\"jadhavsantoshvishnu@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoor\\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"No\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"No\\"}}"	fZmTeEBmSPO7TEMSWmu5f5:APA91bGIRQuwJTStuf8iorrO3uy6XEBH97Of1ZrXbIJeh_zRNLRYjqrzcxHfu0Q5CrNOOzTIhlt8mjLyC5pAoB7wsGso5tiNZh5QUnkOm3tAXLjPOB415aqe0ykfXm-vq9bdQJAh9NJl	Santosh Jadhav	44	jadhavsantoshvishnu@gmail.com	f	\N	f
246	Owner	2023-05-06 13:31:10.972169+00	245	"{\\"1\\": {\\"answer\\": \\"prabhu\\"}, \\"2\\": {\\"answer\\": \\"37\\"}, \\"3\\": {\\"answer\\": \\"prabhumuruganr@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indore\\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	fW5OwYnRR-Ox0c0bbqJL32:APA91bFkupIu1zscpZU5jStz0vC28uiM5POoXS4VP5b0ImucvI0fWVpmyDGlW9NU2fvSy2HacL8zaaWLKiw2GilZ5zvp-b5aQqEXyqx07NpaSGno5L8OBjN2Vi_fYYIuBCBAFV3cZj7G	prabhu	37	prabhumuruganr@gmail.com	f	null	f
282	Owner	2023-07-12 23:36:44.64795+00	281	"{\\"1\\": {\\"answer\\": \\"Awais Ahmed \\"}, \\"2\\": {\\"answer\\": \\"19\\"}, \\"3\\": {\\"answer\\": \\"awaisahmed7145@gmail.com \\"}, \\"5\\": {\\"answer\\": \\"yes, I had a doll face Persian cat\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"its gonna be indoor, \\"}, \\"9\\": {\\"answer\\": \\"yess, I have my siblings who actually loves pets\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	eaEUFxcPSHmhTUzlBhPlv3:APA91bGX8zXaVKTZFGQ73oFjmt2OX6-NloDHmp_LOwAE8XBKMr9LNZ0zJS9Bbq1CAMoSHB-0jQojBfJHj5xsN1f9UuZCOnrRUy38H8WirJO3SIH3nOBOpPZFSNQwfJNQGTQPzB1vrmpj	Awais Ahmed 	19	awaisahmed7145@gmail.com 	f	\N	f
296	Owner	2023-07-19 17:01:38.380951+00	295	"{\\"1\\": {\\"answer\\": \\"Alpita\\"}, \\"2\\": {\\"answer\\": \\"25\\"}, \\"3\\": {\\"answer\\": \\"alpitabiswal77@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes \\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"My pet goes out regularly \\"}, \\"9\\": {\\"answer\\": \\"No\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	cuzHP4MWQhWoqYkj6evg-q:APA91bF9mPJCzjLlZzPKPYWQrvv1k_vQd0wOPbqQsmFDdfAD-2xhbs7jlVtrK2RDjpOh1jvnuGnISnlaUCGoOdXCfFD5_THW2gvBASjNA37RnMhI7gxK7a61bcVijS91-2JBdspR6hhW	Alpita	25	alpitabiswal77@gmail.com	f	\N	f
303	Owner	2023-07-28 18:52:10.325827+00	302	"{\\"1\\": {\\"answer\\": \\"Aayush \\"}, \\"2\\": {\\"answer\\": \\"24\\"}, \\"3\\": {\\"answer\\": \\"dewaniaayush001@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"Yes\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoors\\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	ely38mm5TderEqep7829OY:APA91bEGVKKDvPskpb_LXEXZw8dqERNnk6m-_rVmztUDutEt5qFjLgAj_JLjQnlT8IInKJtuMwjyOMELbZfLN0YZ9DE5ZCXVZ-osWjsLrpRkbX5svYGjv1pPtOE9QjEsjw_UYxVX2zd_	Aayush 	24	dewaniaayush001@gmail.com	f	\N	f
328	Owner	2023-10-08 18:20:28.184467+00	327	"{\\"1\\": {\\"answer\\": \\"Sutirtha Ghosh\\"}, \\"2\\": {\\"answer\\": \\"36\\"}, \\"3\\": {\\"answer\\": \\"sutirtha.imaginor@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"No\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"I stay in a gated society. The pet will stay indoor  and then go for regular walks with me/my wife\\"}, \\"9\\": {\\"answer\\": \\"Yes, either me/my wife or my parents\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	dap4K70oRkCVurPEd5Khqc:APA91bFeZysRiq6ETEb3K6716KFfVmztsK0SvYNJo0P43A0_uMmOyd-ekIfy596I0OaxADv_S-3RLZmfj1aARIbWdyVV2mSS43Z_JoUSlKS_0z8BNio6DxRm0Gyy1ErplCLwx8xFJ0E1	Sutirtha Ghosh	36	sutirtha.imaginor@gmail.com	f	\N	f
345	Owner	2023-11-23 07:00:18.743251+00	344	"{\\"1\\": {\\"answer\\": \\"Mylopaws\\"}, \\"2\\": {\\"answer\\": \\"26\\"}, \\"3\\": {\\"answer\\": \\"kush@mylopaws.com\\"}, \\"5\\": {\\"answer\\": \\"No\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"Indoors\\"}, \\"9\\": {\\"answer\\": \\"Yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	flrPNZFbTyibkzrydUUKBl:APA91bGdgdP2A8jSBO2wYbwmd-y8S0oF-hhyUURf5z3RGJP4mPKh7NFuitTwI5BBIZGt0pw__U3JjylTRfnbN2wK11jovE9r2yNe2955AWEOcEUo1a0DExJQOYsuR00rawSMhrtG3TCf	Mylopaws	26	kush@mylopaws.com	f	\N	f
350	Existing	2023-12-08 05:26:00.689097+00	349	"{\\"1\\": {\\"answer\\": \\"Anuraag Roychoudhury \\"}, \\"2\\": {\\"answer\\": \\"36\\"}, \\"3\\": {\\"answer\\": \\"anurag.roychoudhury@gmail.com\\"}}"	cByac0DcQuiLQlzWrpOpTa:APA91bH41gF6ToK9NCxgx6FTJCxlgLoKMKT-zjKmUuTd6Mb7DiwRenUbafPkDQIF1FBWdbxH8AUaA-CcaxJauvqJgi5g3sCm6ZwUC5kyp6E3pYVTs7qm_bEnYZTvupHaGA1Z6UYvwbz2	Anuraag Roychoudhury 	36	anurag.roychoudhury@gmail.com	f	\N	f
353	Existing	2023-12-08 08:30:33.680015+00	352	"{\\"1\\": {\\"answer\\": \\"Sankaranarayanananarayanan R\\"}, \\"2\\": {\\"answer\\": \\"35\\"}, \\"3\\": {\\"answer\\": \\"rshankar1987@yahoo.com\\"}}"	dTud8X7yaEFuoFVMsIKS4x:APA91bEd7nBiQNfsJu1m3g_iSDGZGih2yzg2J3TCSHkTjSyqvzRCSTrNZ_Yl3XJ8KsQ-kUIbLeAFG8SNAyNT7kL7viHWHF1ArUzozo6zhSrTjPA3iXTc3CFutOlOf7_vhjzI6x-U-YAK	Sankaranarayanananarayanan R	35	rshankar1987@yahoo.com	f	\N	f
306	Owner	2023-08-03 19:29:31.537268+00	305	"{\\"1\\": {\\"answer\\": \\"Sushovana Roy\\"}, \\"2\\": {\\"answer\\": \\"50\\"}, \\"3\\": {\\"answer\\": \\"sushovana20@gmail.com \\"}, \\"5\\": {\\"answer\\": \\"Yes\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"Both\\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	c2pTq9wgTVGRhpotnwEFcl:APA91bECq_wLsfYJosdMd4kxQ_CjIF2vf8n8U8A2rq_903D4xTxFgNe71NqQ2ixeEJcu_oBlfg6x64ghY7EJyjKJjynAv-WE2hX4lN9EmgscRRjbrd81qMNgwyQ5Bywws_n-HTZKzyD4	Sushovana Roy	50	sushovana20@gmail.com 	f	\N	f
260	Owner	2023-06-10 17:19:34.23951+00	259	"{\\"1\\": {\\"answer\\": \\"Trupti \\"}, \\"2\\": {\\"answer\\": \\"25\\"}, \\"3\\": {\\"answer\\": \\"jtrupti981@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"no\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"commonly both\\"}, \\"9\\": {\\"answer\\": \\"my parents\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	e2hDRzoYQ3Oo3nsWg16Hl_:APA91bF9fPLnyabEFwb7wtWSZLIIGu7sw52eLKJw-BgJZlReDchA22-0FbxUxcx8MzybwYic1QcNVzAG-BvKgBDphoMTzfvC7hZyrtSgalnLguUrqPytSDFiJ7KGCMKcpebcbaEqDb-1	Trupti 	25	jtrupti981@gmail.com	f	\N	f
261	Owner	2023-06-11 21:23:34.324932+00	260	"{\\"1\\": {\\"answer\\": \\"Pritika Tanwar \\"}, \\"2\\": {\\"answer\\": \\"33\\"}, \\"3\\": {\\"answer\\": \\"pritika.tanwar105@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"both \\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	ct4Huts6QGmY4Tf2K7xHZA:APA91bGtBjVqLAD3eZ8GIO5o11n54qSBgxQNFCYnQLQTeje4pu0dxwe6ny1EKP1MqASL1ppORJu6FTtoftaNsOFGxs69a29rfDB1qSNQYn1Hh7_9SKofyJM5c1cijMI1JTCvxtYJU2-S	Pritika Tanwar	33	pritika.tanwar105@gmail.com	f	null	f
259	Owner	2023-06-09 12:24:06.482173+00	258	"{\\"1\\": {\\"answer\\": \\"Akshata \\"}, \\"2\\": {\\"answer\\": \\"30\\"}, \\"3\\": {\\"answer\\": \\"akshataofficial569@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"lndoor we will take Pet's for walking \\"}, \\"9\\": {\\"answer\\": \\"me or my husband is always there\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	fxWSxT49QkaNUgOEfqpWoT:APA91bGJRzAMErmLeWw-Uo_3tsIsF-UtEoI4HNh2kpsmZJb9seGSZy58P-Gel0ZqyZPTtzjwX2_XRySn7RJLmou2a4nayqKGY80SJYe__n8jt1An7sYYhnVwwtg20NmCxKJp1eG86Xy4	Akshata 	30	akshataofficial569@gmail.com	f	\N	f
323	Owner	2023-09-09 15:38:43.726851+00	322	"{\\"1\\": {\\"answer\\": \\"Kajol Malik \\"}, \\"2\\": {\\"answer\\": \\"23\\"}, \\"3\\": {\\"answer\\": \\"kajol.malik77@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoors \\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	cSWV710gTYeO1JYlb1s8bL:APA91bHqbc_lk-Yc9XVwTrGD5OegUG-8HjUBI0t7sk2NLMzubnOH2Bgq0CSrsZG_y0J61tTr9MQwZ6oXeMBoAc5ZrRWgXBUUQjq_CCXUwaL1YCzgWPqMQVVtMJgk-QTeo2pBDInvBv0n	Kajol Malik 	23	kajol.malik77@gmail.com	f	\N	f
283	Owner	2023-07-13 04:16:14.186731+00	282	"{\\"1\\": {\\"answer\\": \\"Sara\\"}, \\"2\\": {\\"answer\\": \\"19\\"}, \\"3\\": {\\"answer\\": \\"bs9171539@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"No,but have a little experience \\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"Indoors\\"}, \\"9\\": {\\"answer\\": \\"Yes\\"}, \\"10\\": {\\"answer\\": \\"No\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	dCW11Ve5SEW_vlVWrTxKJq:APA91bGl3TjJCj03wZ67uadMCpnmmvKTsByuHEvIIk0YWY1X3uwmYT1pUfL1lhEoQQrdUG_XE93sucCsv8bmx5CtZMMCZTMXgqUCzaGrJmP6fMs7EJcAfFhwd7CZbSV8B4FLmfhv2TnK	Sara	19	bs9171539@gmail.com	f	null	f
304	Rescuer	2023-07-30 07:46:22.992676+00	303	"{\\"1\\": {\\"answer\\": \\"puja\\"}, \\"2\\": {\\"answer\\": \\"30\\"}, \\"3\\": {\\"answer\\": \\"raghavpuja11@gmail.com\\"}}"	fanrZinlR36Hg4NiKauQ70:APA91bEfQHPoZXXfMBsLKc8ryX7Xav3xvCOZ715alauNHtttqHiQuKwU5Qvr2abQxrJVQm5CU4fnVSq_W-c97pFcLs9vTGcsu0OX2bl7JE-NeCn62FAD_uosKLeRmKbjzYlaVqCcNy1Z	puja	30	raghavpuja11@gmail.com	f	\N	f
290	Owner	2023-07-17 20:00:12.6338+00	289	"{\\"1\\": {\\"answer\\": \\"Revanti\\"}, \\"2\\": {\\"answer\\": \\"31\\"}, \\"3\\": {\\"answer\\": \\"ronymondal26@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"no\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoor \\"}, \\"9\\": {\\"answer\\": \\"no\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	eBSgw5m_RV-aT8-DisWsdR:APA91bG1gwzGjsnXTl_y52d5ryW68P-fxt1OOHQbSPBbnVJZAR11pMg-cdiLWrTF0g6T2grCH6O9pxChRjKRrzA7YqKQrDkOPX5ZPmjtfC6tY3pSQ9zm0K46y7GAO6TbvwbSHXERxDuy	Revanti	31	ronymondal26@gmail.com	f	\N	f
278	Rescuer	2023-07-08 15:48:30.412859+00	277	"{\\"1\\": {\\"answer\\": \\"Umme Hajira \\"}, \\"2\\": {\\"answer\\": \\"24\\"}, \\"3\\": {\\"answer\\": \\"ummehajira0799@gmail.com\\"}}"	cqF_LB-tRZquWr6CBpgvXT:APA91bEd5wI175em6JnvHG5batzpGiZNnTRwxIuSr3Spo_Tt52npfWoT8K2VO7NO_7eAN8CxQiXlGKZqB7JywVIEtC7aBjZZ1FzFx8IRipYQb2sj5cacCEzKXpCqg_ocUw7-T6XkQ8jd	Umme Hajira 	24	ummehajira0799@gmail.com	f	\N	f
205	Owner	2023-03-09 10:35:08.054519+00	204	"{\\"1\\": {\\"answer\\": \\"Pompi Borah \\"}, \\"2\\": {\\"answer\\": \\"32\\"}, \\"3\\": {\\"answer\\": \\"pompiborah22@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"mostly indoor with 2 walks a day and a plenty of evening time outside \\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	cX4YN4rKSUOo6g39lUX03u:APA91bGyyw944PDxE9fl-5aL7Ss--GLW0WkdypCL21hrniZ2M27t9SdNq4ziTl3iTRQT_UiUaAtypoy1BjqWVisPxwTxKCzPGfTeOtKPRusJBazLoGewW9mKWH8BLXP2opF1IwXXmAe0	Pompi Borah 	32	pompiborah22@gmail.com	f	\N	f
297	Owner	2023-07-20 07:33:46.667931+00	296	"{\\"1\\": {\\"answer\\": \\"Likitha P\\"}, \\"2\\": {\\"answer\\": \\"22\\"}, \\"3\\": {\\"answer\\": \\"likithap2404@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"both\\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	cTJpNSaqSru83DcuFzdoNf:APA91bHJ1k8LY5IVhepjbUblBEYbVwPSNNO-cqf9b8fmRScVGBEyR94mSmVr4yHRZEVSSwgmgEOW4pGCijZvTvZ2uasf4s9B2Vd6n18WrScJQmngXJ9VsjeiU4OlhCC3k4AP4NmXePxn	Likitha P	22	likithap2404@gmail.com	f	\N	f
330	\N	2023-11-16 09:00:37.434826+00	329	\N	\N	\N	\N	\N	f	\N	f
331	\N	2023-11-17 06:18:50.103568+00	330	\N	\N	\N	\N	\N	f	\N	f
310	Owner	2023-08-13 02:09:14.626264+00	309	"{\\"1\\": {\\"answer\\": \\"S\\"}, \\"2\\": {\\"answer\\": \\"32\\"}, \\"3\\": {\\"answer\\": \\"espy91@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"Yes\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoors\\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	cLgwH4c-QdqoXW708W2Xxt:APA91bHlzom2A_ZbMKeKI94NGFbZQxROf0EY4FiZXX1qJuxRCne-MjsJyKQlfgB3LOF1cnMfrdcnuhZaLNGg0ODEqHzT7rwbwTvGt_fWwkVo60FBaMnEO48AaUL_YIdI_TkU1r9NZKWu	S	32	espy91@gmail.com	f	\N	f
340	Rescuer	2023-11-19 14:22:20.157652+00	339	"{\\"1\\": {\\"answer\\": \\"sinit\\"}, \\"2\\": {\\"answer\\": \\"23\\"}, \\"3\\": {\\"answer\\": \\"sinit@gmail.com\\"}}"	f7LdNDAjS3irVGo-XxF-eA:APA91bEje386G_lRxWiVHpr-HBBwqWmMOnr0JLehuP6Bk1aEpnRsjWuY63E7yGiGdCbqwGyhtdHbYScdw-GlJw7AJMMZHhvMu0dgqbYga0vrsqtLFuAYus_lHuck30iBLz12pBg1HC1N	sinit	23	sinit@gmail.com	f	\N	f
338	Rescuer	2023-11-19 11:17:44.871842+00	337	\N	f_ldlMKOj0NfrPR7kbZ1QQ:APA91bGcZ_EE63_pvaTv06MwqKfIegu7-DdmkHwhbTe6k_32HHDp6COBhVnyJh4OLOjpo5UsNOeismWJoBwiVT_j2E59FCisYFZGjaWKRSSCFAwkbuxhwJp6zgAFK6IMvW1a4cg7Ti8t	sinit	23	sinit@gmail.com	f	\N	f
317	Owner	2023-08-26 07:07:28.404854+00	316	"{\\"1\\": {\\"answer\\": \\"vidhya gurav\\"}, \\"2\\": {\\"answer\\": \\"26\\"}, \\"3\\": {\\"answer\\": \\"vidhyagurav55@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"no\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoors\\"}, \\"9\\": {\\"answer\\": \\"yes we have\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	eYFfvIcGRYSgwf5aMWlfa6:APA91bFmfbSqLGLP-uHEUVOG7ufqex4oaGbnd3CGcQL3zje4e7u6Hb7elftgg5j-Vrgb2wfY2CE_a7e3jpPFilzEg_Zl03K9xmcBXqG9cacCQULmHMsDkkiRZxi4sRqZcVH7BkCjd1l3	vidhya gurav	26	vidhyagurav55@gmail.com	f	\N	f
339	\N	2023-11-19 12:47:27.160766+00	338	\N	\N	\N	\N	\N	f	\N	f
263	Owner	2023-06-14 01:46:26.853662+00	262	"{\\"1\\": {\\"answer\\": \\"Ansh\\"}, \\"2\\": {\\"answer\\": \\"18\\"}, \\"3\\": {\\"answer\\": \\"quantum0205@gmail.com \\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoors\\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	dPGDs2e1TICtgO042g3M0C:APA91bH4k_0oOwo53Ir-24rwk1Fw9VZ1tjFDMrGb_uPsE945TxtSUNaWkT4ywwcQTlw7OnV1riNfuvjBzoRjplP78dmtz5HsgfSSR2o9Ctm486TNa50vjqFXRNVmxQ9amNUiiojBOPLf	Ansh	18	quantum0205@gmail.com 	f	\N	f
265	Owner	2023-06-16 02:59:28.47003+00	264	"{\\"1\\": {\\"answer\\": \\"Neeraja \\"}, \\"2\\": {\\"answer\\": \\"23\\"}, \\"3\\": {\\"answer\\": \\"neeraja13chinnu@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"I'll mostly be indoor \\"}, \\"9\\": {\\"answer\\": \\"for sure \\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	fCNs5HiSRCy-51muSU4RIp:APA91bE6iaNAMM7HRojRswAZG59YOyjXWU22ZTXUCGgk4Bn7Kwydyz7fzJbP16x6ZNC0Trj5QGCrfiD7oqknnhBYOJ2I-TkFatuZPaXhcKPgN5heD-yu8CNTMSO-wwEUwm2XPTt2HFh0	Neeraja 	23	neeraja13chinnu@gmail.com	f	\N	f
262	Owner	2023-06-13 01:15:19.768412+00	261	"{\\"1\\": {\\"answer\\": \\"Abhinav Asthana \\"}, \\"2\\": {\\"answer\\": \\"33\\"}, \\"3\\": {\\"answer\\": \\"liberation.asthana@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoors \\"}, \\"9\\": {\\"answer\\": \\"no\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	c8aKpRkXQi2mnIgz5eGE9J:APA91bGJRRH9Wy8gLTSGu4sv5mjmxjnv93oCDPYwu2fAf3DFZ1Y44gmbgRycp9ihwoCOJAD9KpEih-ViG6YM-kmDLE3TCVDvxMr4IUJM8yFQAeA4QptVwA-LRc1b8PDujKeL_78wfM3m	Abhinav Asthana 	33	liberation.asthana@gmail.com	f	\N	f
298	Rescuer	2023-07-22 11:02:49.99936+00	297	"{\\"1\\": {\\"answer\\": \\"Rahul\\"}, \\"2\\": {\\"answer\\": \\"30\\"}, \\"3\\": {\\"answer\\": \\"erahulnaidu@gmail.com\\"}}"	do6QyDz7QFClKnN7ymVHbe:APA91bHEtOg-vuGHs_UvoM_LBhmRlsG-adSleqS52iEerpYSBXvs_FwYK-BsMDkciWu7RO4QAmF07A9RiblfrfpLlWf2PXoofVE4797DeIIp-_N5N7ZaqV2mLAa8i5UoCUW_Dy_Pe7_M	Rahul	30	erahulnaidu@gmail.com	f	\N	f
291	Rescuer	2023-07-17 20:43:05.853499+00	290	"{\\"1\\": {\\"answer\\": \\"Rakhi \\"}, \\"2\\": {\\"answer\\": \\"30\\"}, \\"3\\": {\\"answer\\": \\"rakhi.das866807@gmail.com\\"}}"	cRqT6yUDQ6CO3sjqlH-ODh:APA91bGqsKpfhePg1seH63V1yS2sHKhXD7HqkYVSreWa28DagKuOY0NAXECU8rjX307OYy69YPsIQtt4JbHqDJmXHpH7OSiG9HVQaFBEAfecN3CaYPw9EDfla41MV58JAnmKV76CAYHt	Rakhi 	30	rakhi.das866807@gmail.com	f	\N	f
266	Owner	2023-06-16 09:14:14.409318+00	265	"{\\"1\\": {\\"answer\\": \\"Sharath Shekar MS\\"}, \\"2\\": {\\"answer\\": \\"37\\"}, \\"3\\": {\\"answer\\": \\"sharathshekar26@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"Yes, I still have 2 indies\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"Indoors\\"}, \\"9\\": {\\"answer\\": \\"Yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	eNiLLg9UQbyUud6TAqNahG:APA91bFYmNB4O4SD5J-kmMH0xLXGXh0tCLL-iSV7tLIxc-lvfBsB2sQsQzMjO3Tt-R0uwahlG5E20PbQa3FQrCxSiLB8i0pYtdyj1ylmQG4jwtKc9xPsgtMY8KB6f7KglxGmh4hMslOW	Sharath Shekar MS	37	sharathshekar26@gmail.com	f	\N	f
324	Owner	2023-09-17 13:54:35.448744+00	323	"{\\"1\\": {\\"answer\\": \\"Nibedita\\"}, \\"2\\": {\\"answer\\": \\"30\\"}, \\"3\\": {\\"answer\\": \\"nibedita612@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"mostly indoors\\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"No\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	c8xMvY3ZTDGqY7LNlotlYa:APA91bGoiqPHs3zfr47DwfcFDjsKXH_jvRVWsc2oM4Afh1YkqbLk2hfk7Zc376DUSNjAc-WpUut9BUBvq_OkMdwfpKDIfZMQFZIz4ewljIEr-Grh7qaxTFwleACY1J3IboqQVV6pOvgQ	Nibedita	30	nibedita612@gmail.com	f	\N	f
132	Rescuer	2023-01-20 05:58:53.937076+00	131	"{\\"1\\": {\\"answer\\": \\"Priya Chandrasekar \\"}, \\"2\\": {\\"answer\\": \\"27\\"}, \\"3\\": {\\"answer\\": \\"priyadchandrasekar@gmail.com \\"}}"	fRZ5IYzZRBOObxRQvB8sD2:APA91bH-Pqyxi1-6SWSJoY9WZJMeP3_rApJBlEZXLtKO0KTaqf01ZU8L3kNFAlOhaEM85fvOKxTMZkjKpFbWm50tuSA04IYT_k9w_mGqo7_3Ya8eEgaIZrWF_wZ91RF3F0CmD25TiJW1	Priya Chandrasekar	27	priyadchandrasekar@gmail.com	f	\N	f
284	Owner	2023-07-13 19:24:41.947572+00	283	"{\\"1\\": {\\"answer\\": \\"najma\\"}, \\"2\\": {\\"answer\\": \\"20\\"}, \\"3\\": {\\"answer\\": \\"najmasameer@gmail.com \\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoors\\"}, \\"9\\": {\\"answer\\": \\"yess\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	crXgzA5ESf6gnRER_HY32U:APA91bHqkoW59d2MqyjF1oi7XIWajbZX0qI7LYCaMttOjpFwXxnsGdj6eznaRK-dLjZu8vNSsnA3BsaEYz4YHzaMtwfQpBJyRN4P_s3SkdBUnfV8dn_S0uUw5upaGFOedJGcdEw2cVae	najma	20	najmasameer@gmail.com 	f	\N	f
305	Owner	2023-07-31 10:52:55.866343+00	304	"{\\"1\\": {\\"answer\\": \\"ujjal mondal\\"}, \\"2\\": {\\"answer\\": \\"23\\"}, \\"3\\": {\\"answer\\": \\"ujjalmondal3080@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"na\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"only indoor \\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	f8eqPZ-uRRSZa4-OnH_GHr:APA91bFRNoq4WE8H0QY-_ASzUBCBwMt-UKq6H9vLswqMcJLAEuhO_cWurXt_f4k2734DjfvPYVTToQNuLIlSHLK1LIlowrVZWtPIMVvoSTTcLsb0KqMCweyEv9wzEAZI8FxpENnZ7z90	ujjal mondal	23	ujjalmondal3080@gmail.com	f	\N	f
318	Rescuer	2023-08-27 13:47:45.121038+00	317	"{\\"1\\": {\\"answer\\": \\"Shalini \\"}, \\"2\\": {\\"answer\\": \\"22\\"}, \\"3\\": {\\"answer\\": \\"rshalini290@gmail.com\\"}}"	cNpg9YPlTBm3DYl1lvlLct:APA91bEVybDQ-qKbjaeA2MbL60H2BfZocHuvs80xpPGxOu8I2aO2-Mgipk38brDgnDdk9Z0oc1rJH5RpjYV1AXuSJ8d1w936wZxx4pT-A1aOfj2nJwVZMR4PYugr7H1uSIYWikZj9AXM	Shalini	22	rshalini290@gmail.com	f	\N	f
311	Rescuer	2023-08-13 05:18:13.731027+00	310	"{\\"1\\": {\\"answer\\": \\"Manyata Shekhar \\"}, \\"2\\": {\\"answer\\": \\"24\\"}, \\"3\\": {\\"answer\\": \\"payalsingh7722@gmail.com\\"}}"	d94j9gUOSo-1SN7xzP8tQg:APA91bEDrC7htVBSvqEymi48TKavGeN7vGJ58tagCBLOk_RmobpimqvZKxgFl33-MUIsoBg9sK_lRQhUeOP7CRDv7DrmLdIv_zpnW7jd_xpIHonS0oY6D4ngc2mdRJ5nesMaf8N8Z05w	Manyata Shekhar 	24	payalsingh7722@gmail.com	f	\N	f
329	Owner	2023-10-19 18:04:31.850705+00	328	"{\\"1\\": {\\"answer\\": \\"varsha\\"}, \\"2\\": {\\"answer\\": \\"21\\"}, \\"3\\": {\\"answer\\": \\"varshaparameshwari@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoor \\"}, \\"9\\": {\\"answer\\": \\"yes \\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"No\\"}}"	cRT0-akeT_ymdNfbWlUcSV:APA91bFQk6AAdieLG68K4y_uFQ8DONXba00FpciOLUXGmdqjS8iw1EUgxzbUERwPp1RfTePhP0fLmH34SqQxKi5CQBGvo0Dy1Z7rwCyv9CMT4R_GsvXHvSIPe7Sr9Z_4IKc0Jv6i9_uG	varsha	21	varshaparameshwari@gmail.com	f	\N	f
332	Rescuer	2023-11-18 17:44:25.307584+00	331	\N	dZRav87sWUBwo0soECyVUm:APA91bE6vf_mSUz4YrElL-JHf4548ZcWJXq0n3AvOTDSF0hA8A5po15Qi5kYFJk04czdqDS1nEx4GK73D4tQWqliz_H3b01HBmI3GL49wGDbEhOFCn9Ttdani-NL2kxvVAQJP3aTkGAF	sinit nakrani	23	sinitnakrani0607@gmail.com	f	\N	f
341	Existing	2023-11-21 14:14:11.220654+00	340	"{\\"1\\": {\\"answer\\": \\"Shikhar\\"}, \\"2\\": {\\"answer\\": \\"22\\"}, \\"3\\": {\\"answer\\": \\"shikhar@mylopaws.com\\"}}"	dAbBg14KRN6bTzEWyswr1M:APA91bFeHI8NR0KA0kcl_9evln_l7BKLY6-IoVvqkOGueB83SsvHkjC8taHwGaqVpeiUCUHx7lDq7bGGwg_hR0PPN6pDhejy6XGmTxaalb7w3VGTvMxOmJWRrGl3b7QN7AD3qVF05FD1	Shikhar	22	shikhar@mylopaws.com	f	\N	f
268	Owner	2023-06-18 07:53:07.887482+00	267	"{\\"1\\": {\\"answer\\": \\"Poulami\\"}, \\"2\\": {\\"answer\\": \\"31\\"}, \\"3\\": {\\"answer\\": \\"poulami13891@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"no\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoor \\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"No\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	fTuBF4HWQPG5DIGzSgmV2w:APA91bFM360del20O1lrGOHzElDpCb0cSJ8wKYT694pSKOwupv1zF0dPUpTaLctmcQZsXdzS0yZWSp_d5Hiiss8BHNGkS6iZIcZkrTqLSlyycfhnLTmbp1HsUONKD7ZhTDeIHuWlOPel	Poulami	31	poulami13891@gmail.com	f	\N	f
267	Owner	2023-06-17 12:38:38.938637+00	266	"{\\"1\\": {\\"answer\\": \\"Sathish \\"}, \\"2\\": {\\"answer\\": \\"23\\"}, \\"3\\": {\\"answer\\": \\"sathishkumar63615@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"lab\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoor \\"}, \\"9\\": {\\"answer\\": \\"yes \\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	djlY10M_SW-Lepg7U2MNlC:APA91bHhrdCA84cFiHrc2JBCI_V72-xgmG5ZQvzDFMhNqYWjPVQ9t_jojTyzSgd37EkBjGFazdTAVpchORWHfqGbd2-0DKKhppXg9YDJFWup0iRuaUSYRLqCa2-K7ATO0C6QvQFecFjq	Sathish 	23	sathishkumar63615@gmail.com	f	\N	f
299	Owner	2023-07-22 15:13:29.601265+00	298	"{\\"1\\": {\\"answer\\": \\"anny\\"}, \\"2\\": {\\"answer\\": \\"36\\"}, \\"3\\": {\\"answer\\": \\"pkb.anjana@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"nope\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoors\\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	emorwxYRT_6gy7kaM5-yXd:APA91bG7RtnuooGgE_8mG0TbEkFvSQKSVJTuALGnVYN8hEIhNEo-cOemTW6NJ-Bk8T8o6qyF0DN2rxDwJf3iRJmI6XLUozXue12kpRo9BHVkh0PIDobDT7pEEYiKtgR__kaY6C-cIaef	anny	36	pkb.anjana@gmail.com	f	\N	f
279	Rescuer	2023-07-11 06:07:49.30461+00	278	"{\\"1\\": {\\"answer\\": \\"Mylopaws Adoptions\\"}, \\"2\\": {\\"answer\\": \\"26\\"}, \\"3\\": {\\"answer\\": \\"customercare@mylopaws.com\\"}}"	cOmsR1FdRvmynTeEbxXHa_:APA91bGOy2FGxXBfeoSgPE6op3o4b90zg_Rqr787DAr2AGn7_4KzCYM6TJUvJTiYcFt4ofbVaZHBeoGCOK7WHM0MnInMtB0UyU0YcOqdOrBjTYbg7uXx78ID25bqm5OiqTLAj2G3nCGR	Mylopaws Adoptions	26	customercare@mylopaws.com	f	\N	f
325	Owner	2023-09-18 14:26:31.353627+00	324	"{\\"1\\": {\\"answer\\": \\"Shweta \\"}, \\"2\\": {\\"answer\\": \\"36\\"}, \\"3\\": {\\"answer\\": \\"shwetajwsl@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoor\\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	dTsJa4vQTPCcoy4LWvzRmZ:APA91bHPcshac1BA5nNhoGSGU2pDII5mfjkRLkUqQrdzMy0Q7wMtcQFWuigPhM9SsGjblt5SP6RZ6ar8iOKC2edT-Zjd19WbpTDTs8Df-aTNl2NW41A55sz6dcx3wUIrJ3geYsyNNUZG	Shweta 	36	shwetajwsl@gmail.com	f	\N	f
292	Owner	2023-07-17 22:00:28.988091+00	291	"{\\"1\\": {\\"answer\\": \\"Lubna\\"}, \\"2\\": {\\"answer\\": \\"31\\"}, \\"3\\": {\\"answer\\": \\"lubnadc@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoors\\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	cJiW3A_WS3-Xj08plGreWH:APA91bGm1OcaCdecvJSSUJPabkXW67Z3zqSBvwJK9m8iN2DU3c5X0AOb3_AyaaTCksgIfBJ4rBPomZC9Jsski-2OzjDT8mz2El9czSPMwzm4zvpDdix9RsqfH1Um7z5xBxo6L_eaZ2TU	Lubna	31	lubnadc@gmail.com	f	\N	f
312	Owner	2023-08-13 18:59:02.384802+00	311	"{\\"1\\": {\\"answer\\": \\"Deepa\\"}, \\"2\\": {\\"answer\\": \\"20\\"}, \\"3\\": {\\"answer\\": \\"naird351@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"no\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoors\\"}, \\"9\\": {\\"answer\\": \\"no\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	eLTx8saJSvexQF14UWdn5g:APA91bFLfArDMl037Crlcs4K8Gbf86_ZqgzWglQ9bh7Mbd7zRiJQJ2oT_OeE4kgek_bhWX3yRxw2DYpMfBO-YNqqAYuouuRYIxyIyx3E43dXBBbsWc4lH2hoSmUtzp4A4NvJVyH5csen	Deepa	20	naird351@gmail.com	f	\N	f
358	Existing	2023-12-12 13:40:11.62553+00	357	"{\\"1\\": {\\"answer\\": \\"Dency Davis\\"}, \\"2\\": {\\"answer\\": \\"42\\"}, \\"3\\": {\\"answer\\": \\"davisdency@gmail.com\\"}}"	fdNpbL7BYkSVtVSyrbg70s:APA91bH5RiAX-cSWIyYfHDcMmGS2VLUm5eWic_bsx7VsGYKb6bMUw0BiqT05JdSrPsOvCWg4wtXmnl92hxIL5E1B8yVfYuy-nPw1SI7wjoekaCS1NLrveZ7Z_gqVEdLIjRNifeXS4nlk	Dency Davis	42	davisdency@gmail.com	f	\N	f
346	Existing	2023-11-24 10:22:51.517427+00	345	"{\\"1\\": {\\"answer\\": \\"Priya \\"}, \\"2\\": {\\"answer\\": \\"28\\"}, \\"3\\": {\\"answer\\": \\"priyadchandrasekar@gmail com\\"}}"	dTkHa9MPQliQdV5wzzi43o:APA91bFxtV7xyBzvPBe0P-kQqMCGKNIcTdNCGtF4sFuMXQqTQPfe4n0w499P6LDAjs8zdWwoOPuOX7TIjwsXL3ql1dJczmpIeJP1GijKsMsGpOaicHOmRgX3lzKZDY8kR6KH89Qz-Gj6	Priya	28	priyadchandrasekar@gmail com	f	\N	f
351	Existing	2023-12-08 07:31:01.807711+00	350	"{\\"1\\": {\\"answer\\": \\"Prashanth \\"}, \\"2\\": {\\"answer\\": \\"28\\"}, \\"3\\": {\\"answer\\": \\"bprashu1996@gmail.com\\"}}"	efb90RLTRHGOWRDATVQ-hr:APA91bFX0_-RZCvfOjkJTbNtueFr_wn9uhzsW3zCAg6rlUD4oLhrnxUalfADl1A9fBt0uY2TBaUNUJ7K1NDGmuu8rPByu1mKNlzIfx6Yp0vybrdeunLLxTo5nOMqFPHcX2tRAOWKAaGp	Prashanth 	28	bprashu1996@gmail.com	f	\N	f
285	Rescuer	2023-07-15 06:22:13.603239+00	284	"{\\"1\\": {\\"answer\\": \\"Santoshi \\"}, \\"2\\": {\\"answer\\": \\"39\\"}, \\"3\\": {\\"answer\\": \\"santoshi.desai@gmail.com\\"}}"	dlrVihNgSnKAgbLF_sO8DA:APA91bH-YpYqhUK0KdUcV1HjxlT6Qm7VMKf3vDGotvdKQ5G-QNLvbh0NyqJTioevs04UzVbib7ftPKBBJM81A2nbawgxV8cZsyAERx35TDEd9TjQnz6Z0uXzJo-iIb3_umV_oW806X3z	Santoshi 	39	santoshi.desai@gmail.com	f	\N	f
319	Owner	2023-08-28 18:51:37.208154+00	318	"{\\"1\\": {\\"answer\\": \\"Bindhya \\"}, \\"2\\": {\\"answer\\": \\"26\\"}, \\"3\\": {\\"answer\\": \\"bindhyaamul@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"na\\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	cSF7SE2PRmKkcJbeXE7ftU:APA91bGpoSsytyJpVxOBAyDQH_J5RCe6sBjobDa-ah4R8d8VWnzMuuJHR-L61iTElaE26mI3hhkGUGK6H3LJRZ93xHp_FdDAOYi7OmEd6b5VhpUBdOz8oxJErJTQylVH_FDM01x8kZKM	Bindhya 	26	bindhyaamul@gmail.com	f	\N	f
357	Existing	2023-12-11 18:41:19.245733+00	356	"{\\"1\\": {\\"answer\\": \\"sowmya\\"}, \\"2\\": {\\"answer\\": \\"34\\"}, \\"3\\": {\\"answer\\": \\"swarna.mvjce@gmail.com\\"}}"	dozbmU0eTcKkmpoLcG99Nl:APA91bGgQI6KZ3Ko6hE1DeLMwMxklOGKVYYF4INHSh6MFScI6VO7iJc6qShKoOfKavA-t7dE6yJI-6RpFG2_detg7QAjjbqcchxAf7AE9gjAfbVb0ibh1VKFwKRPgzEiKsMn__Y8YhqG	sowmya	34	swarna.mvjce@gmail.com	f	\N	f
354	Existing	2023-12-08 08:45:14.915683+00	353	"{\\"1\\": {\\"answer\\": \\"krishnarao\\"}, \\"2\\": {\\"answer\\": \\"33\\"}, \\"3\\": {\\"answer\\": \\"chittidesu@gmail.com\\"}}"	dfZe6RUUIkk2nlskxC1XTf:APA91bFP964NwkWhjwPjgLDqlYNulT5SkQBu7Bk3F9GVuUTtP5Uaot3fiAIeqjXoJ9VSbB_eqL8gQRwy8jhv9X1PP5nP4WGYcXngN5KvL8XwQIg58QD6RuMEALEq59BdIyWYCHS7aVca	krishnarao	33	chittidesu@gmail.com	f	\N	f
342	Rescuer	2023-11-21 14:51:58.888905+00	341	"{\\"1\\": {\\"answer\\": \\"kevin\\"}, \\"2\\": {\\"answer\\": \\"23\\"}, \\"3\\": {\\"answer\\": \\"kevin@gmail.com\\"}}"	dlhU8uCCT3CDydfOpZqgi1:APA91bHER_--FHdM6hSA1LWj8wI2ZzflgZR6cO-jmcxw38LGRmrbuNnzcctJz472sgBvvyf9BZWLp_xPIhOz2TrGC8nAToDsMKK1-KGQFWrKiVTNyho8FfK7-DS9Fd_zQquGWGdY65QI	kevin	23	kevin@gmail.com	f	\N	f
333	Rescuer	2023-11-18 18:06:38.84773+00	332	\N	djs7q9osSKCU1HDjxLFdLn:APA91bGD4IEcho4G14OsYk_UwVgx3B-IYsEHAScBh7QJVg8bsGjhWBtKfryODJN4WIn5scv9158sReSNYTJJfULfulYMBhNSOh8c0qmiH1Bl7nbmsx4WgZAmnMx9wkKNX9g0vr7BUL6_	\N	\N	\N	f	\N	f
272	Owner	2023-06-25 03:32:16.593112+00	271	"{\\"1\\": {\\"answer\\": \\"Varsha Kulkarni \\"}, \\"2\\": {\\"answer\\": \\"48\\"}, \\"3\\": {\\"answer\\": \\"Kulkarnivarsha21@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes \\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoor \\"}, \\"9\\": {\\"answer\\": \\"no\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	ezWPF8gLRFmVl-O6dokcrk:APA91bHOUHn6BCrY4whp8SPlSkk2VMLCOIeGGfgtGyP3x4q59ae0StKdt67UGGUjYHqfdgeLSjCVvL9czmrGMcCwl7sKnqbqTk9Tix4RlxG_A1jjvUy88mPqsUkrBSVnowntutk-Pj_-	Varsha Kulkarni 	48	Kulkarnivarsha21@gmail.com	f	\N	f
269	Owner	2023-06-20 04:35:55.812948+00	268	"{\\"1\\": {\\"answer\\": \\"Abhimanyu Sen\\"}, \\"2\\": {\\"answer\\": \\"38\\"}, \\"3\\": {\\"answer\\": \\"abhidchef@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"i am currently pet parent \\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoors, we take him to outside once in the morning\\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	fighdJcYTX6Ow_9StnDMzB:APA91bHIFJ6Fw85aL_6yAYFQACPRGREdKRTPuMJsZ4aMzgMG7ZFpuddNsMXQrVYkprsZ6RjNxxy8kLugagq8zEOY-CJVlfepSi4Wp-zUDFJXERKlzcNyf6MV1WMFYNwueDB5QYA9u2Cc	Abhimanyu Sen	38	abhidchef@gmail.com	f	null	f
293	Owner	2023-07-18 05:18:25.592629+00	292	"{\\"1\\": {\\"answer\\": \\"Salma\\"}, \\"2\\": {\\"answer\\": \\"23\\"}, \\"3\\": {\\"answer\\": \\"umme4652@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"Yes\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"No\\"}, \\"8\\": {\\"answer\\": \\"outdoor \\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"No\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	deLCLL03T4SJrrJjiHLCMh:APA91bFK2vkQ0kknpDJEPgKuM0cMsYu9ffcepZnmLfa6PD-ztVtaKtwCUzzjrS8XixrfvkN0RO6RjNlz3uYpqqUQO7YCmEvdltd_kkKPdpn6vO_23Cvt1eygdJpj0JIVlbFhvOzdeRw9	scccc	2	umme4652@gmail.com	f	null	f
313	Owner	2023-08-14 14:21:22.133548+00	312	"{\\"1\\": {\\"answer\\": \\"Mamatha R\\"}, \\"2\\": {\\"answer\\": \\"25\\"}, \\"3\\": {\\"answer\\": \\"mamatharaj958@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"Yes \\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoors \\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	d6Z2tmvERtCTvJ2B1DRaqx:APA91bGs46QB-HP8udI3NDwMThh7hX_G3Ktoxn89uNaZ2XTbMzQsonX2d1HQaGZoJOY0ACYvYoMZ5MUEyCKrggII2uhLae8F2TcPW1EGuDBhchoYbUQYt5wxSxtuo7jcMOZKaZzU1-gq	Mamatha R	25	mamatharaj958@gmail.com	f	\N	f
286	Rescuer	2023-07-15 15:55:08.582131+00	285	"{\\"1\\": {\\"answer\\": \\"Akshay Kalra\\"}, \\"2\\": {\\"answer\\": \\"20\\"}, \\"3\\": {\\"answer\\": \\"akshaykalra21@gmail.com\\"}}"	eZFrBHJRTRiW_SBLhW4uEB:APA91bGPanyND0NNxx9zVZcrASctv16-F6QEVyjShvfYwzCPx_f_VsMwgHob4RN0HaD4FIMA7NEaS7h-ypZtDYI_oDOtixMPJrMxAC0w3pvOpJRGcsAC5mLtPYp5tPCCbwbIAT9ZOsW6	Akshay Kalra	20	akshaykalra21@gmail.com	f	\N	f
280	Owner	2023-07-12 18:03:50.966758+00	279	"{\\"1\\": {\\"answer\\": \\"Safura \\"}, \\"2\\": {\\"answer\\": \\"16\\"}, \\"3\\": {\\"answer\\": \\"safura.azam.2007@gmail.com \\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoors\\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	cMkAQduXTHG6feZ5fzsKuB:APA91bHJ5xnjdyQ5TkOuwy22p4K2kb8Lp53jZi18vttzpYXdtuoDYE4wtiQsu1Dda9sCsSmWLEsd8_bD5AyjRJfI3MU7hlycypjeNB8LpWR8CFn3xPt9CoENKXwlO0OaRHURMc4mxuQ7	Safura 	16	safura.azam.2007@gmail.com 	f	\N	f
273	Owner	2023-06-25 03:32:32.446775+00	272	"{\\"1\\": {\\"answer\\": \\"abdul\\"}, \\"2\\": {\\"answer\\": \\"25\\"}, \\"3\\": {\\"answer\\": \\"abdul.roman0509@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoors\\"}, \\"9\\": {\\"answer\\": \\"yes \\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	eo-K_245TrmmfJv9Cd6EVR:APA91bHPlC3PPAM4rqihhNaPUGzNUpSml_MA0RSXAqu6Qay0lps1ij6ZtCxmJEEXyL-HQUsafkh1eFb0c0CrOSVATud56MEPqTGF2gC-EpqIaZr-EzP7a5l5BQ08VqBlrUCU5Te2W3Jd	abdul	25	abdul.roman0509@gmail.com	f	\N	f
270	Owner	2023-06-22 08:48:14.22052+00	269	"{\\"1\\": {\\"answer\\": \\"Ritesh\\"}, \\"2\\": {\\"answer\\": \\"26\\"}, \\"3\\": {\\"answer\\": \\"ritesh.pallod7@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"No\\"}, \\"8\\": {\\"answer\\": \\"indoors\\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	ehwAV_mfTRGmOGM9zjvAsE:APA91bHH9v5j6A5AXbmQLsZlb_S3rV3LE72WmkSmK3maDFQXozIWiP28ivPrVr-5jw-nD5dQRB6RgqGVWLQkr5kuye2_LalYIPyWnsXCe95-n-tyJVAYWuTP0nVuYkfheX4mCU8sw5WN	Ritesh	26	ritesh.pallod7@gmail.com	f	\N	f
198	Owner	2023-03-02 18:29:28.122427+00	197	"{\\"1\\": {\\"answer\\": \\"Mamta Dholakia \\"}, \\"2\\": {\\"answer\\": \\"52\\"}, \\"3\\": {\\"answer\\": \\"Dholakiamamta@gmail.com \\"}, \\"5\\": {\\"answer\\": \\"No\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"Indoors\\"}, \\"9\\": {\\"answer\\": \\"may be\\"}, \\"10\\": {\\"answer\\": \\"No\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	cessrsAKTXifvYjztC5dAt:APA91bGkf0uJCSRUQxfmM0To6AuO0Yd0Dwi2n6nEXPnebO79fMf2ANL_vSXSGqLsHj3wuZeLTIgkcm6I9bhrtWdkrZ9rZ6Gi_H27-CSwCmGxQqS1ffszUwEpoOXXaMjh5-4mtwA3itma	Mamta Dholakia	52	Dholakiamamta@gmail.com	f	null	f
300	Owner	2023-07-23 07:37:31.314483+00	299	"{\\"1\\": {\\"answer\\": \\"Rhea M R \\"}, \\"2\\": {\\"answer\\": \\"23\\"}, \\"3\\": {\\"answer\\": \\"rheababitha@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoors \\"}, \\"9\\": {\\"answer\\": \\"no \\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	fSiSC5f9QAaqys3vq0uers:APA91bHrTYgeSdSYkXNWAlhscConn-jde4StHxFaYTjkySuC3rou2yDIS5s1hImtAlM4eJSsn0I2bmsRMIwSnGdSC0qwxcTv8rx6ub64s3pkz_ovP_bf-a3478MaV0_SOzKRqeoQgPsS	Rhea M R 	23	rheababitha@gmail.com	f	\N	f
307	Rescuer	2023-08-07 11:23:20.032474+00	306	"{\\"1\\": {\\"answer\\": \\"krish kadia \\"}, \\"2\\": {\\"answer\\": \\"20\\"}, \\"3\\": {\\"answer\\": \\"knk12303@gmail.com\\"}}"	dZ92qCOiQDO083VT1Xd4Zp:APA91bGg80zHYo8YiCuD7j088wFH7ycT0PRWzxM_ltlvhRKMwC9sT2YRywPYMZUasMveAYo_m3qF3nqQ0HDmTOZbxtBAUOILVHLHXJoYPWKJxzKvRKlTg_5TgdY0CfD8544bJAYijBlR	krish kadia 	20	knk12303@gmail.com	f	\N	f
334	Rescuer	2023-11-18 18:11:52.299669+00	333	\N	null	\N	\N	\N	f	\N	f
320	Rescuer	2023-09-06 03:05:39.511795+00	319	"{\\"1\\": {\\"answer\\": \\"aiswarya\\"}, \\"2\\": {\\"answer\\": \\"23\\"}, \\"3\\": {\\"answer\\": \\"aiswaryajayaprakash99@gmail.com\\"}}"	cfu_pGtnSs2rt7JHLVL1xW:APA91bGu_4_gubiSzRiBBoxWYvKAfIRfha3DtZqhevUElqrWd8h9KrlSCqYvTItHgG6yUy6uIlVFBMUXs1uDsZu6WZoYw1AhAdMp8tSpznWYnM2sRImIial9bPCCmDClwFkm-fyo4R-l	aiswarya	23	aiswaryajayaprakash99@gmail.com	f	\N	f
326	Owner	2023-10-03 07:47:22.883911+00	325	"{\\"1\\": {\\"answer\\": \\"Yashas \\"}, \\"2\\": {\\"answer\\": \\"20\\"}, \\"3\\": {\\"answer\\": \\"myashas75@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoor \\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	cE9F2zZtRO-YdHXF80V8Kc:APA91bFfzlRzTgf7yeox7h61mBx2ZWNJW4uudKjNDNMFnHgl78PLm-919_A3gXass0_ZQN0E4kfwmy0a4MczE_MeDcIrvAH08vWRq88DfiJncwcB1iSN13YdUObeFZBNAxfgaPCX6wCQ	Yashas 	20	myashas75@gmail.com	f	\N	f
343	Rescuer	2023-11-22 13:22:11.215241+00	342	"{\\"1\\": {\\"answer\\": \\"sinit test\\"}, \\"2\\": {\\"answer\\": \\"23\\"}, \\"3\\": {\\"answer\\": \\"sinit@test.com\\"}}"	dZRav87sWUBwo0soECyVUm:APA91bHo7LutgfCoBgO3mEmigqV-jcI5UibnHaEi-5aQxlZ5NGyNy16SeCK-h2Nx0K-AR_Z2YEk4aSrW1v0is_gI48s2JoLhVIKHio1Dn7qx_ZIAXLR7s0AuHgfe-xBHRWEpxTuJ5F3o	sinit test	23	sinit@test.com	f	\N	f
359	\N	2023-12-13 05:01:50.191282+00	358	\N	\N	\N	\N	\N	f	\N	f
361	Existing	2023-12-14 05:57:29.975747+00	360	"{\\"1\\": {\\"answer\\": \\"Maxi\\"}, \\"2\\": {\\"answer\\": \\"4\\"}, \\"3\\": {\\"answer\\": \\"megha97.10.07@gmail.com\\"}}"	fDwCh1HCCUJfm-Cf_6LJAE:APA91bGRy70RvbI_G9LD6-AR-W0E50jBxZYXhhVaJMdMJfjs6WrIuuzNkMUn06YbWD39nTMZwwkRdoM1epPzp6KUUgT5Tze0slhmGtVTudDFmKdLWCFfF72rREjiJVO5DmXW8R0jGdCp	Maxi	4	megha97.10.07@gmail.com	f	\N	f
308	Owner	2023-08-11 06:10:43.586022+00	307	"{\\"1\\": {\\"answer\\": \\"Ruby Singh\\"}, \\"2\\": {\\"answer\\": \\"49\\"}, \\"3\\": {\\"answer\\": \\"Mailtoruby22@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"Yes\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"Mix of both\\"}, \\"9\\": {\\"answer\\": \\"Yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"Yes\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	e9nPfdhBRn6AdetLboiScH:APA91bG0nDq_zdEro-xKiz2JMwQjsuiB5_hNXBsGYp-S-XwbOMK5NUNtcRgOz1Bq-ZmR_XHXI33BkIILwidNbZHrGzduHC_G6gJNkF-Q71dIZX_43i1x8Waf7OR8BcalUfacrtqQTssR	Ruby Singh	49	Mailtoruby22@gmail.com	f	\N	f
281	Owner	2023-07-12 18:08:54.267373+00	280	"{\\"1\\": {\\"answer\\": \\"Tousif \\"}, \\"2\\": {\\"answer\\": \\"25\\"}, \\"3\\": {\\"answer\\": \\"tousif.baig988@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"both\\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	clcNNtEkRTeHT2rMir9dgj:APA91bHSvNoERxd_Ga3QGwQZiWH1Fm0f5whZFAOQ-UCNH11kOgJa5VsiKTdId4lk6ECD24RiZi30C0_kLbIGHo3WWFEZqkmYdpRfuM7B_9OVZoHUEea7XsXKuj0RC7kncT0Zj1oaw7-L	Tousif 	25	tousif.baig988@gmail.com	f	\N	f
274	Owner	2023-06-26 07:47:16.601632+00	273	"{\\"1\\": {\\"answer\\": \\"krishna Prasad \\"}, \\"2\\": {\\"answer\\": \\"46\\"}, \\"3\\": {\\"answer\\": \\"imkrishnaprasad31@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoor and outdoor \\"}, \\"9\\": {\\"answer\\": \\"s\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	ddXKGQF2R3KeJh2hhrouAs:APA91bG0Gh1IJXeDb4DM41w9w7pZnVNVWUcBy3pJviJA_yJjyQDcCUJg0ymuUQzXO_7RcT16sBg8tV7PAD77tR_R7F-hNS8xAbUstoL2slwHEAGPPTO9R5U-pw8GZh01sNafVBvlJBvV	krishna Prasad	46	imkrishnaprasad31@gmail.com	f	null	f
301	Owner	2023-07-23 11:08:58.794004+00	300	"{\\"1\\": {\\"answer\\": \\"Reeya singh \\"}, \\"2\\": {\\"answer\\": \\"22\\"}, \\"3\\": {\\"answer\\": \\"singhreeya506@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"Yes\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoor\\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	dtcVoWS7R3qO69adXWyGSK:APA91bEUqD-QUxhiyNfqanI5uh0TVOQwVBq0YSVarOYhkQZWb_tlNIgiS20mFBH00O7Y54KEJ77sjfwhBoShCfKMewtdmtzmCnyyXD5vamDJFfg8XbgLOmFxg243v-R4vIE6U_VNineH	Reeya singh 	22	singhreeya506@gmail.com	f	\N	f
327	Owner	2023-10-08 08:30:31.701002+00	326	"{\\"1\\": {\\"answer\\": \\"shubh\\"}, \\"2\\": {\\"answer\\": \\"40\\"}, \\"3\\": {\\"answer\\": \\"spj4492@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoor and outdoor \\"}, \\"9\\": {\\"answer\\": \\"family member or pet day care \\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	csVT57EzT2qLA9yUkD3lYW:APA91bHztLtwHjzh_tYBwK7LQCPr0XEV-ldANJbAP4uZ-0upUKn8DVZk0yOsSR1lb-QpPUa4eBUgYclwtVP0o0ixMNFTMSJrBCecbvD4y28FP0boJSuzX3NVlcrTOXLk2gLYmFGiwETI	shubh	40	spj4492@gmail.com	f	\N	f
314	Owner	2023-08-15 12:19:17.197778+00	313	"{\\"1\\": {\\"answer\\": \\"Vishesikha \\"}, \\"2\\": {\\"answer\\": \\"31\\"}, \\"3\\": {\\"answer\\": \\"vishesikhaverma@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"Yes\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"Indoor \\"}, \\"9\\": {\\"answer\\": \\"Yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	cNS_MdxGRvac2dgRVaHSXt:APA91bH-dADKcyuOaE2hzeNXX6ajAu8Q692iqDoKnytK45xIAwGv0IuuWQ4UuN2IQnnTNmP4_S_8dITo2Ny5dHdbIQ9mPqfqdA1Irv2soFeJ5S2k3w9pB9p4LC2r341jSgv9NIc5_prX	Vishesikha 	31	vishesikhaverma@gmail.com	f	\N	f
287	Rescuer	2023-07-16 08:47:41.775227+00	286	"{\\"1\\": {\\"answer\\": \\"Madhurima Gupta \\"}, \\"2\\": {\\"answer\\": \\"44\\"}, \\"3\\": {\\"answer\\": \\"madhurima.g@gmail.com\\"}}"	eKpEGG_4TUaQX5A6X7gaWI:APA91bFHZ2FnL-sxNeSOQzy7Y_NvO9U7ETea-WMis6FAKKZ9ToEaQ6WGFpKYPDiOETTZAFxrgfFQ56ihi-SyKrV4_G63fTiOcnFi9DTq-E4WqzxBDhv4Y-eBAq0iePeocRccUbsmD7yV	Madhurima Gupta 	44	madhurima.g@gmail.com	f	\N	f
243	Owner	2023-04-28 07:07:08.820659+00	242	"{\\"1\\": {\\"answer\\": \\"Manoj \\"}, \\"2\\": {\\"answer\\": \\"45\\"}, \\"3\\": {\\"answer\\": \\"manojalwani@outlook.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoors\\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	dLOlo_7oR_6642eS51esrm:APA91bEbX_hpTbuhMvIrxM4RG6Vpz4wbbl2x1OG9w_Lg4ne1SpcT8a40NB5oDgfNVMXlK_Rm_9S3qAaZEW2CJysMHOwiEQSBFjE-EwQDo3aU9bXUKk4Cwx0VJtZxo429XyFauVDcg4QV	Manoj 	45	manojalwani@outlook.com	f	\N	f
321	Owner	2023-09-06 16:18:16.241341+00	320	"{\\"1\\": {\\"answer\\": \\"Milo\\"}, \\"2\\": {\\"answer\\": \\"1\\"}, \\"3\\": {\\"answer\\": \\"shubhamanjunath77@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"no\\"}, \\"6\\": {\\"answer\\": \\"Owned\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"indoor \\"}, \\"9\\": {\\"answer\\": \\"no\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	eys1ndW6RBe1qrJptSR-Yp:APA91bFaV9mNWRqsix_4cusTZc3EmSEh6WqIwc9ZeTtj3Dtr9LoKCHuqNSRH82_mUluNpQY6mh4xbQdKaNsptqOw1WIEwrMp9QtvdZ8EXMA7Ep7JjfqqlIT9eKNJogSd9dngDQSH7dyB	Milo	1	shubhamanjunath77@gmail.com	f	\N	f
335	Rescuer	2023-11-18 18:28:31.084046+00	334	\N	f_ldlMKOj0NfrPR7kbZ1QQ:APA91bGcZ_EE63_pvaTv06MwqKfIegu7-DdmkHwhbTe6k_32HHDp6COBhVnyJh4OLOjpo5UsNOeismWJoBwiVT_j2E59FCisYFZGjaWKRSSCFAwkbuxhwJp6zgAFK6IMvW1a4cg7Ti8t	\N	\N	\N	f	\N	f
294	Owner	2023-07-19 09:55:55.750319+00	293	"{\\"1\\": {\\"answer\\": \\"zo\\"}, \\"2\\": {\\"answer\\": \\"2\\"}, \\"3\\": {\\"answer\\": \\"priyadarsani89@gmail.com\\"}, \\"5\\": {\\"answer\\": \\"yes\\"}, \\"6\\": {\\"answer\\": \\"Rented\\"}, \\"7\\": {\\"answer\\": \\"Yes\\"}, \\"8\\": {\\"answer\\": \\"both\\"}, \\"9\\": {\\"answer\\": \\"yes\\"}, \\"10\\": {\\"answer\\": \\"Yes\\"}, \\"11\\": {\\"answer\\": \\"No\\"}, \\"12\\": {\\"answer\\": \\"Yes\\"}}"	eFE78lz1QE2hRgaKhogOBz:APA91bHggObMxrvHLsaGmgVcigpnnPjn38wIY5n8PHUxqmWupZwpFZ7S-h3l10HdkNsKzZlF5vUmelPEe2ZxDHIFwGqSKYDOg21x62M-g0DpyzLiQW0tI_1D4hnwXlHrPmLQMlBOqjib	zo	2	priyadarsani89@gmail.com	f	\N	f
344	Rescuer	2023-11-22 15:39:36.470823+00	343	"{\\"1\\": {\\"answer\\": \\"Kush\\"}, \\"2\\": {\\"answer\\": \\"26\\"}, \\"3\\": {\\"answer\\": \\"kush@mylosrescue.com\\"}}"	dt6xg-BXmUAbvTX9Gi7EA3:APA91bHtoq8jhgw5hqrMgiDzNDfFBGLLd4emFfRA_MjA1lOLfomtrkC53K60eQe2QWsGs06z9ypq_8u2XWzP5z8pqWLg7ZMy5onUpMKmylTk4BwEd_jkx2OYyPDRueratlyLa3eoX3Gm	Kush	26	kush@mylosrescue.com	f	\N	f
352	Rescuer	2023-12-08 08:15:09.019408+00	351	"{\\"1\\": {\\"answer\\": \\"Anna\\"}, \\"2\\": {\\"answer\\": \\"33\\"}, \\"3\\": {\\"answer\\": \\"royalanna624@gmail.com\\"}}"	c2u4LuMPRKaDcKFmHDIubP:APA91bG0CkoTqGptrSKd-M30tnrbSzUTu_uaSIENiIWS79NAIigkQvSf3Z6vsexWU8n7ttfmnya8aEM7mPJw4_5TkyM8gtOo06B776VEDQfGfiLiHkpx0sppAcZ3TfCQRiU4G_cuA5hm	Ana	0	royalanna624@gmail.com	f	\N	f
355	Existing	2023-12-08 17:18:52.941209+00	354	"{\\"1\\": {\\"answer\\": \\"Prakash\\"}, \\"2\\": {\\"answer\\": \\"27\\"}, \\"3\\": {\\"answer\\": \\"prakashrs189@gmail.com\\"}}"	eUGvqyJHSSmOcoTYE_thcJ:APA91bHXiqua3uuOFxFO67X_J6NeGmwFn-mu6QYs_7KDGw2gURBNfYEtj6P6kcmaGhpC5mm7AK02t3ohr3TAtA566vbLr2lMc0h7mzb3xb4m2OYjDeSPIqlYVHlpjOF3PeX6ZXbeNDs6	Prakash	27	prakashrs189@gmail.com	f	\N	f
360	Existing	2023-12-14 05:44:33.952435+00	359	"{\\"1\\": {\\"answer\\": \\"Tiyasa\\"}, \\"2\\": {\\"answer\\": \\"31\\"}, \\"3\\": {\\"answer\\": \\"tiyasag@gmail.com\\"}}"	f_axi1hQM0r7ukKbv27m4u:APA91bGT3udFAAlftNLRcxtIMZM1ECO2APGAsZg70gSJL1c0nBHHng8GPVv0jpwTshlzuojIhVKlRVyWofDQWJT_0fw2IIDmhqoGPYg6exfZyEzh-hnz9fJKg4Sdf0cY0ijOF7Y84Wrc	Tiyasa	31	tiyasag@gmail.com	f	\N	f
362	Existing	2023-12-14 12:51:26.011304+00	361	"{\\"1\\": {\\"answer\\": \\"Manoj Rana\\"}, \\"2\\": {\\"answer\\": \\"26\\"}, \\"3\\": {\\"answer\\": \\"manojudayapur@gmail.com\\"}}"	fatqidVUz006rNJtFdDWHj:APA91bFzPUoqwwi038zcQsymUiBceYSLy9YZ3dQvhR7OqM3nXfnK4xA5y7TIf6Ot5wT_hwJUb2cDM1AJ3YV8VHM8nvk10KtieeiMAaOYfMx5LHVTWOAwTvH9SORe7ed_z56H8A2yMbwn	Manoj Rana	26	manojudayapur@gmail.com	f	\N	f
\.


--
-- Data for Name: user_profile_photo; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.user_profile_photo (id, profile_id, userimage_id) FROM stdin;
223	133	201
226	136	204
227	137	205
228	138	208
229	138	206
230	138	207
231	139	209
233	141	211
234	142	212
235	142	213
236	142	214
237	142	215
238	143	216
239	144	217
240	145	218
241	146	219
242	147	220
243	148	224
244	148	221
245	148	222
246	148	223
247	149	225
248	149	226
249	149	227
250	150	228
251	151	232
252	151	229
253	151	230
254	151	231
255	152	233
256	152	234
257	152	235
258	153	236
259	154	237
260	154	238
261	154	239
262	155	240
263	155	241
264	155	242
265	155	243
266	156	244
267	156	245
268	156	246
269	156	247
270	157	248
271	157	249
272	157	250
273	158	251
274	158	252
275	158	253
276	158	254
277	159	256
278	159	257
279	159	255
280	160	258
281	160	259
282	160	260
283	160	261
284	161	262
285	162	264
286	162	265
287	162	263
288	163	266
289	163	267
290	163	268
291	164	269
292	164	270
293	164	271
294	165	272
295	165	273
296	165	274
297	166	275
298	166	276
299	166	277
300	167	280
301	167	278
302	167	279
303	168	281
304	168	282
305	168	283
306	169	284
307	169	285
308	169	286
309	170	288
310	170	289
311	170	290
312	170	287
313	171	291
314	171	292
315	171	293
316	171	294
317	172	296
318	172	297
319	172	295
320	173	298
321	173	299
322	173	300
323	174	301
324	174	302
325	174	303
326	87	2
327	175	304
328	175	305
329	175	306
330	176	307
331	176	308
332	176	309
333	177	310
334	178	311
335	179	312
336	179	313
337	179	314
338	179	315
339	180	316
340	135	317
341	181	320
342	181	318
343	181	319
344	182	321
345	182	322
346	182	323
347	183	324
348	183	325
349	183	326
350	184	327
351	185	328
352	186	329
353	187	330
354	187	331
355	187	332
356	188	333
357	188	334
358	188	335
359	189	336
360	189	337
361	189	338
362	189	339
367	190	344
368	190	345
369	190	346
370	191	347
371	191	348
372	191	349
373	192	350
377	193	354
378	193	355
379	193	356
380	134	357
381	194	360
382	194	361
383	194	358
384	194	359
385	195	362
386	195	363
387	195	364
388	196	368
389	196	365
390	196	366
391	196	367
392	197	369
393	197	370
394	197	371
399	199	376
400	199	377
401	199	378
402	199	379
403	200	380
404	200	381
405	200	382
406	200	383
407	201	384
408	201	385
409	201	386
410	201	387
411	202	388
412	202	389
413	202	390
414	202	391
415	203	392
416	203	393
417	203	394
418	204	395
419	204	396
420	204	397
421	205	400
422	205	401
423	205	398
424	205	399
425	206	402
426	206	403
427	206	404
428	207	408
429	207	405
430	207	406
431	207	407
432	208	409
433	208	410
434	208	411
435	208	412
436	209	413
437	209	414
438	209	415
439	210	416
440	210	417
441	210	418
442	211	419
443	211	420
444	211	421
445	211	422
446	212	424
447	212	425
448	212	426
449	212	423
450	213	427
451	213	428
452	213	429
453	214	430
454	215	432
455	215	433
456	215	434
457	215	431
458	216	435
459	216	436
460	216	437
461	216	438
462	217	439
463	218	440
464	218	441
465	218	442
466	218	443
467	219	444
468	219	445
469	219	446
470	220	448
471	220	449
472	220	450
473	220	447
474	221	451
475	221	452
476	221	453
477	221	454
478	222	456
479	222	457
480	222	455
481	223	458
482	223	459
483	223	460
484	223	461
485	224	462
486	225	464
487	225	465
488	225	463
489	226	466
490	226	467
491	226	468
492	226	469
493	227	472
494	227	473
495	227	470
496	227	471
497	228	474
498	228	475
499	228	476
500	229	477
501	229	478
502	229	479
503	230	480
504	230	481
505	230	482
506	230	483
507	231	484
508	231	485
509	231	486
510	232	488
511	232	489
512	232	490
513	232	487
514	233	491
515	233	492
516	233	493
517	233	494
518	234	496
519	234	497
520	234	498
521	234	495
522	235	499
523	235	500
524	235	501
525	236	504
526	236	505
527	236	502
528	236	503
529	237	506
530	237	507
531	237	508
532	238	509
533	238	510
534	238	511
535	239	512
536	239	513
537	239	514
538	240	515
539	240	516
540	240	517
541	241	518
542	242	520
543	242	521
544	242	522
545	242	519
546	243	523
547	243	524
548	243	525
549	243	526
550	244	528
551	244	529
552	244	530
553	244	527
554	245	531
555	246	532
556	246	533
557	246	534
558	247	536
559	247	537
560	247	538
561	247	535
562	248	539
563	249	540
564	249	541
565	249	542
566	250	543
567	251	544
568	251	545
569	251	546
570	252	547
571	252	548
572	252	549
573	252	550
574	253	552
575	253	553
576	253	554
577	253	551
578	254	555
579	255	556
580	255	557
581	255	558
582	256	560
583	256	561
584	256	559
585	257	562
586	258	563
587	258	564
588	258	565
589	258	566
590	259	568
591	259	569
592	259	570
593	259	567
594	260	571
595	260	572
596	260	573
613	261	592
614	261	590
615	261	591
616	262	593
617	262	594
618	262	595
619	262	596
620	263	600
621	263	597
622	263	598
623	263	599
624	264	601
625	265	602
626	265	603
627	265	604
628	265	605
629	266	608
630	266	609
631	266	606
632	266	607
633	267	610
634	267	611
635	267	612
636	268	613
637	268	614
638	268	615
639	269	616
640	269	617
641	269	618
642	269	619
643	270	620
644	270	621
645	270	622
646	271	623
647	272	624
648	272	625
649	272	626
650	272	627
651	273	628
652	273	629
653	273	630
654	274	632
655	274	633
656	274	634
657	274	631
658	198	635
659	198	636
660	198	637
661	198	638
662	276	640
663	276	641
664	276	642
665	276	639
666	277	643
667	277	644
668	277	645
669	277	646
670	278	647
671	132	648
672	279	649
673	280	650
674	280	651
675	280	652
676	280	653
677	281	656
678	281	654
679	281	655
680	282	657
681	282	658
682	282	659
683	282	660
687	284	664
688	284	665
689	284	666
690	284	667
691	285	668
692	286	669
693	287	670
694	288	672
695	288	673
696	288	671
697	289	674
698	289	675
699	289	676
700	290	680
701	290	677
702	290	678
703	290	679
704	291	681
705	292	682
706	292	683
707	292	684
712	293	689
713	293	690
714	293	691
715	293	692
716	294	696
717	294	693
718	294	694
719	294	695
720	295	697
721	295	698
722	295	699
723	295	700
724	296	704
725	296	701
726	296	702
727	296	703
728	297	705
729	297	706
730	297	707
731	297	708
732	283	709
733	283	710
734	283	711
735	298	712
736	299	713
737	299	714
738	299	715
739	300	716
740	300	717
741	300	718
742	301	720
743	301	721
744	301	722
745	301	719
746	302	723
747	303	724
748	303	725
749	303	726
750	304	727
751	305	728
752	305	729
753	305	730
754	305	731
755	306	732
756	306	733
757	306	734
758	306	735
759	307	736
760	308	737
761	308	738
762	308	739
763	308	740
764	309	744
765	309	741
766	309	742
767	309	743
768	310	745
769	310	746
770	310	747
771	310	748
772	311	749
773	312	752
774	312	753
775	312	750
776	312	751
777	313	754
778	313	755
779	313	756
780	314	760
781	314	757
782	314	758
783	314	759
784	315	761
785	316	762
786	317	763
787	317	764
788	317	765
790	318	767
791	319	768
792	319	769
793	319	770
794	320	771
795	321	772
796	321	773
797	321	774
798	322	776
799	322	777
800	322	775
801	323	778
802	323	779
803	323	780
804	324	784
805	324	781
806	324	782
807	324	783
808	325	785
809	325	786
810	325	787
811	326	788
812	326	789
813	326	790
814	327	792
815	327	793
816	327	791
817	328	794
818	328	795
819	328	796
820	328	797
821	329	800
822	329	801
823	329	798
824	329	799
825	340	802
826	338	803
827	342	804
828	332	805
829	343	806
830	344	807
831	345	808
832	345	809
833	345	810
834	346	811
835	352	812
\.


--
-- Data for Name: user_swipes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.user_swipes (id, profile_id) FROM stdin;
119	132
120	133
121	134
122	135
123	136
124	137
125	138
126	139
127	140
128	141
74	87
129	142
130	143
131	144
132	145
133	146
134	147
135	148
136	149
137	150
138	151
139	152
140	153
141	154
142	155
143	156
144	157
145	158
146	159
147	160
148	161
149	162
150	163
151	164
152	165
153	166
154	167
155	168
156	169
157	170
158	171
159	172
160	173
161	174
162	175
163	176
164	177
165	178
166	179
167	180
168	181
169	182
170	183
171	184
172	185
173	186
174	187
175	188
176	189
177	190
178	191
179	192
180	193
181	194
182	195
183	196
184	197
185	198
186	199
187	200
188	201
189	202
190	203
191	204
192	205
193	206
194	207
195	208
196	209
197	210
198	211
199	212
200	213
201	214
202	215
203	216
204	217
205	218
206	219
207	220
208	221
209	222
210	223
211	224
212	225
213	226
214	227
215	228
216	229
217	230
218	231
219	232
220	233
221	234
222	235
223	236
224	237
225	238
226	239
227	240
228	241
229	242
230	243
231	244
232	245
233	246
234	247
235	248
236	249
237	250
238	251
239	252
240	253
241	254
242	255
243	256
244	257
245	258
246	259
247	260
248	261
249	262
250	263
251	264
252	265
253	266
254	267
255	268
256	269
257	270
258	271
259	272
260	273
261	274
263	276
264	277
265	278
266	279
267	280
268	281
269	282
270	283
271	284
272	285
273	286
274	287
275	288
276	289
277	290
278	291
279	292
280	293
281	294
282	295
283	296
284	297
285	298
286	299
287	300
288	301
289	302
290	303
291	304
292	305
293	306
294	307
295	308
296	309
297	310
298	311
299	312
300	313
301	314
302	315
303	316
304	317
305	318
306	319
307	320
308	321
309	322
310	323
311	324
312	325
313	326
314	327
315	328
316	329
317	330
318	331
319	332
320	333
321	334
322	335
323	336
324	337
325	338
326	339
327	340
328	341
329	342
330	343
331	344
332	345
333	346
334	347
335	348
336	349
337	350
338	351
339	352
340	353
341	354
342	355
343	356
344	357
345	358
346	359
347	360
348	361
349	362
\.


--
-- Data for Name: user_swipes_others; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.user_swipes_others (id, swipes_id, profile_id) FROM stdin;
215	125	132
217	125	141
220	125	143
221	129	143
222	129	144
223	125	144
227	129	132
229	129	146
232	129	141
235	138	141
236	135	141
237	136	141
238	139	153
239	129	153
240	138	153
241	141	141
242	139	141
243	143	141
244	142	141
250	143	153
252	142	153
253	141	153
257	147	141
258	144	141
262	149	134
263	141	134
264	143	134
265	139	134
266	129	134
267	149	141
293	149	132
294	141	132
295	143	132
296	139	132
298	138	132
299	135	132
300	136	132
354	149	153
385	157	141
386	155	141
387	158	141
388	152	141
389	156	141
390	159	141
391	161	141
392	163	141
393	162	141
398	156	178
399	143	178
400	166	141
403	160	141
416	153	141
417	154	141
418	145	141
419	151	141
420	150	141
422	146	141
436	150	180
437	147	180
438	146	180
439	144	180
440	142	180
441	149	180
442	141	180
443	139	180
444	166	132
445	168	132
447	160	132
449	166	184
450	170	184
451	166	185
452	170	185
453	160	185
454	169	185
455	161	185
456	159	185
457	163	185
458	157	185
459	155	185
460	158	185
461	152	185
462	156	185
463	153	185
464	154	185
465	151	185
470	162	185
479	145	185
481	150	185
482	147	185
483	146	185
484	144	185
485	142	185
486	149	185
487	141	185
488	139	185
489	129	185
490	138	185
491	135	185
492	136	185
493	125	185
499	143	185
555	168	185
630	168	141
635	170	141
637	169	141
742	160	186
743	170	186
744	169	186
745	162	186
746	161	186
747	157	186
748	155	186
749	144	186
750	142	186
751	149	186
752	135	186
753	136	186
754	125	186
756	174	185
864	175	185
994	176	185
1042	177	185
1114	177	141
1118	174	141
1119	152	132
1120	178	141
1122	178	192
1123	177	192
1124	168	192
1125	151	192
1126	174	192
1127	160	192
1128	143	192
1129	169	192
1130	162	192
1139	175	141
1154	176	141
1170	151	132
1171	174	132
1174	175	132
1176	180	141
1217	190	141
1220	184	141
1222	188	141
1224	192	141
1226	183	141
1231	203	217
1232	196	217
1233	190	217
1234	159	217
1235	143	217
1236	194	217
1237	199	217
1238	178	217
1239	188	217
1240	184	217
1241	180	217
1242	192	217
1243	177	217
1244	183	217
1245	168	217
1246	151	217
1247	174	217
1248	160	217
1249	175	217
1250	162	217
1251	161	217
1252	163	217
1253	157	217
1254	158	217
1255	152	217
1256	156	217
1257	153	217
1258	176	217
1259	203	180
1260	196	180
1261	207	180
1262	206	180
1263	225	141
1264	223	141
1265	220	141
1266	227	241
1267	225	241
1268	217	241
1269	213	241
1270	209	241
1271	196	241
1272	178	241
1273	175	241
1274	170	241
1275	169	241
1276	202	241
1277	155	241
1278	176	241
1279	142	241
1280	200	241
1281	198	241
1282	195	241
1283	187	241
1284	125	241
1286	223	241
1289	226	241
1292	224	241
1293	233	241
1295	236	241
1296	238	254
1297	233	254
1298	229	254
1299	248	264
1300	247	264
1301	246	264
1302	233	264
1303	245	264
1304	242	264
1305	185	264
1306	236	264
1309	261	278
1310	260	132
1311	257	132
1313	187	141
1314	261	279
1315	185	279
1316	257	279
1317	260	279
1318	256	279
1319	259	279
1320	254	279
1321	255	279
1322	249	279
1323	253	279
1324	252	279
1325	250	279
1326	246	279
1327	248	279
1328	247	279
1329	233	279
1330	264	279
1331	245	279
1332	242	279
1333	236	279
1334	240	279
1335	238	279
1336	243	279
1337	151	279
1338	229	279
1339	230	279
1340	227	279
1341	226	279
1342	225	279
1343	223	279
1344	220	279
1345	222	279
1346	221	279
1347	224	279
1348	219	279
1349	218	279
1350	217	279
1351	263	279
1352	213	279
1353	216	279
1354	212	279
1355	208	279
1356	209	279
1357	210	279
1358	214	279
1359	215	279
1360	207	279
1361	206	279
1362	205	279
1363	203	279
1364	196	279
1365	190	279
1366	159	279
1367	143	279
1368	194	279
1369	199	279
1370	178	279
1371	188	279
1372	184	279
1395	185	278
1396	257	278
1397	260	278
1398	256	278
1399	259	278
1454	192	279
1455	174	279
1456	175	279
1457	202	279
1458	161	279
1459	157	279
1460	152	279
1461	156	279
1462	231	279
1463	153	279
1464	176	279
1465	197	141
1469	191	141
1474	268	279
1477	256	287
1478	254	287
1479	255	287
1480	249	287
1481	280	285
1482	256	285
1483	259	285
1484	279	285
1485	254	285
1486	255	285
1487	271	285
1488	260	287
1489	267	287
1490	280	287
1492	259	287
1493	288	278
1494	281	344
1495	308	344
1496	301	344
1497	314	344
1498	288	344
1499	261	344
1500	268	344
1501	308	333
1502	314	333
1503	261	333
1511	295	344
1512	313	344
1513	287	344
1514	185	344
1515	257	344
1516	260	344
\.


--
-- Data for Name: user_userimage; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.user_userimage (id, created_at, image) FROM stdin;
1	2022-10-04 15:33:09.387113+00	uploads/1.PNG
2	2022-10-04 15:33:09.908202+00	uploads/2_5HwbFz2.PNG
3	2022-10-05 11:14:59.09812+00	uploads/1_dP3OR5F.PNG
4	2022-10-05 11:14:59.610053+00	uploads/2_9dRP3JD.PNG
5	2022-11-17 10:46:34.251983+00	uploads/image_picker4862793098221217280.jpg
6	2022-11-17 10:46:34.364399+00	uploads/image_picker9106584766102551123.jpg
7	2022-11-17 10:46:34.483955+00	uploads/image_picker6664057811233057365.jpg
8	2022-11-17 10:46:55.15058+00	uploads/image_picker4862793098221217280_bQIOD2d.jpg
9	2022-11-17 10:46:55.263245+00	uploads/image_picker9106584766102551123_GfgZkCB.jpg
10	2022-11-17 10:46:55.36779+00	uploads/image_picker6664057811233057365_jC2qfGB.jpg
11	2022-11-18 16:57:50.278283+00	uploads/image_picker639594503079880208.jpg
12	2022-11-18 16:57:50.378226+00	uploads/image_picker8026002394981651984.jpg
13	2022-11-18 16:57:50.429669+00	uploads/image_picker4153283257696392905.jpg
14	2022-11-18 17:16:29.024616+00	uploads/image_picker8721179312521542888.jpg
15	2022-11-18 17:16:29.125211+00	uploads/image_picker5333450824024511636.jpg
16	2022-11-18 17:16:29.177731+00	uploads/image_picker3110495023085976056.jpg
17	2022-11-18 17:22:59.412101+00	uploads/image_picker1015703186917411375.jpg
18	2022-11-18 17:22:59.508919+00	uploads/image_picker5549469855582481542.jpg
19	2022-11-18 17:22:59.580658+00	uploads/image_picker2215060012598556732.jpg
20	2022-11-18 17:29:16.828653+00	uploads/image_picker9106584766102551123_GfgZkCB_eTVUN4a.jpg
21	2022-11-18 17:29:16.972289+00	uploads/image_picker9106584766102551123_GfgZkCB_lTuYnZN.jpg
22	2022-11-18 17:29:17.061323+00	uploads/image_picker9106584766102551123_GfgZkCB_BXjsOC3.jpg
23	2022-11-18 17:51:17.805185+00	uploads/image_picker9106584766102551123_GfgZkCB_cSYDY1H.jpg
24	2022-11-18 17:51:18.093521+00	uploads/image_picker9106584766102551123_GfgZkCB_PJssX1F.jpg
25	2022-11-18 17:51:18.207132+00	uploads/image_picker9106584766102551123_GfgZkCB_qgQUmYJ.jpg
26	2022-11-18 17:53:44.126529+00	uploads/image_picker9106584766102551123_GfgZkCB_fIScEjl.jpg
27	2022-11-18 17:53:44.229879+00	uploads/image_picker9106584766102551123_GfgZkCB_0Z3ehHg.jpg
28	2022-11-18 17:53:44.328533+00	uploads/image_picker9106584766102551123_GfgZkCB_dc5A4pM.jpg
29	2022-11-18 17:56:26.223664+00	uploads/1_o1DP488.PNG
30	2022-11-18 17:56:26.299626+00	uploads/1_9KLuTyR.PNG
31	2022-11-18 17:57:15.380845+00	uploads/image_picker9106584766102551123_GfgZkCB_OsQUtB2.jpg
32	2022-11-18 17:57:15.494625+00	uploads/image_picker9106584766102551123_GfgZkCB_2yJ2pW2.jpg
33	2022-11-18 17:57:15.63255+00	uploads/image_picker9106584766102551123_GfgZkCB_rPCKlJS.jpg
34	2022-11-18 18:00:54.767465+00	uploads/1_QvzpIAC.PNG
35	2022-11-18 18:00:55.131798+00	uploads/1_LGKlok0.PNG
36	2022-11-18 18:02:38.441503+00	uploads/1_7Mu5RT8.PNG
37	2022-11-18 18:02:38.759619+00	uploads/1_oxbSi6V.PNG
38	2022-11-18 18:03:31.094247+00	uploads/1_60UMdbv.PNG
39	2022-11-18 18:03:31.176416+00	uploads/1_wnX6nRd.PNG
40	2022-11-18 18:29:32.511605+00	uploads/image_picker9106584766102551123_GfgZkCB_Q55623Y.jpg
41	2022-11-18 18:29:32.87609+00	uploads/image_picker9106584766102551123_GfgZkCB_awdfRxy.jpg
42	2022-11-18 18:29:32.978609+00	uploads/image_picker9106584766102551123_GfgZkCB_erC5MrQ.jpg
43	2022-11-18 19:20:39.928448+00	uploads/image_picker6452624657006602887.jpg
44	2022-11-18 19:20:40.09036+00	uploads/image_picker1642806413600322522.jpg
45	2022-11-18 19:20:40.231918+00	uploads/image_picker419005377822436410.jpg
46	2022-12-10 11:53:18.531791+00	uploads/image_picker7696979731518940724.jpg
47	2022-12-10 11:53:19.271296+00	uploads/image_picker4882009945754838076.jpg
48	2022-12-10 11:53:19.31218+00	uploads/image_picker6134150618902959870.jpg
49	2022-12-10 15:15:46.26238+00	uploads/image_picker4211129866157457993.jpg
50	2022-12-10 15:15:46.360749+00	uploads/image_picker9155019263594418078.jpg
51	2022-12-10 15:15:46.402962+00	uploads/image_picker8266191861011230508.jpg
52	2022-12-10 15:15:46.518839+00	uploads/image_picker7458017955012762480.jpg
53	2022-12-10 17:27:59.066386+00	uploads/image_picker7207759196637475988_5EoscSH.jpg
54	2022-12-10 17:27:59.123669+00	uploads/image_picker4273010328747353072_jt14oqk.jpg
55	2022-12-10 17:27:59.197829+00	uploads/image_picker8769107996536292561_WAuta6N.jpg
56	2022-12-10 17:27:59.280301+00	uploads/image_picker5115701444979007671_yGUxNHR.jpg
57	2022-12-11 05:38:28.932787+00	uploads/image_picker6735133957189162369_OrOfQ6y.jpg
58	2022-12-11 05:38:29.016191+00	uploads/image_picker2313851006209319826_5T1Opea.jpg
59	2022-12-11 05:38:29.096822+00	uploads/image_picker2592309989371918440_ayULyFJ.jpg
60	2022-12-11 06:05:15.567751+00	uploads/image_picker6907668662037293158.jpg
61	2022-12-11 06:05:15.704126+00	uploads/image_picker1781650100731853925.jpg
62	2022-12-11 06:05:15.75148+00	uploads/image_picker3866354161105409993.jpg
63	2022-12-11 06:24:05.583033+00	uploads/image_picker3305128591422565188_xiFQt6t.jpg
64	2022-12-11 06:24:05.673546+00	uploads/image_picker3969063022563125345_HhdKKFy.jpg
65	2022-12-11 06:24:05.721028+00	uploads/image_picker7028230598379111933_NiuV4va.jpg
66	2022-12-12 14:30:53.770637+00	uploads/Frame_5_1.png
67	2022-12-12 14:30:54.117373+00	uploads/Frame_5_1_56uH8sL.png
68	2022-12-12 14:30:54.16689+00	uploads/Frame_5_1_YdWi61N.png
69	2022-12-12 14:31:07.085168+00	uploads/image_picker6408759702173761969.jpg
70	2022-12-12 14:31:07.1276+00	uploads/image_picker182499277623418828.jpg
71	2022-12-12 14:31:07.164096+00	uploads/image_picker7909843161630057921.jpg
72	2022-12-12 14:34:46.96451+00	uploads/image_picker2584887738734656451.jpg
73	2022-12-12 14:34:47.051664+00	uploads/image_picker7952729692979215207.jpg
74	2022-12-12 14:34:47.128435+00	uploads/image_picker2699766565211985483.jpg
75	2022-12-12 14:56:03.955226+00	uploads/image_picker7716238377878637624.jpg
76	2022-12-12 14:56:04.088047+00	uploads/image_picker8724922403268270890.jpg
77	2022-12-12 14:56:04.147364+00	uploads/image_picker6366571942715871370.jpg
78	2022-12-12 14:58:28.194404+00	uploads/image_picker1064356381101946488.jpg
79	2022-12-12 14:58:28.276077+00	uploads/image_picker6470776699160532085.jpg
80	2022-12-12 14:58:28.320942+00	uploads/image_picker6408020004539984702.jpg
81	2022-12-12 15:26:40.881993+00	uploads/image_picker5609635689362214747.jpg
82	2022-12-12 15:26:40.967342+00	uploads/image_picker7011596299613616059.jpg
83	2022-12-12 15:26:41.028767+00	uploads/image_picker4193078679784895369.jpg
84	2022-12-12 17:57:32.335713+00	uploads/image_picker6620591616481195458.jpg
85	2022-12-12 17:57:32.545976+00	uploads/image_picker2667687106982397323.jpg
86	2022-12-12 17:57:32.586306+00	uploads/image_picker8627721884320064618.jpg
87	2022-12-12 17:59:05.148086+00	uploads/image_picker776622435039627416.jpg
88	2022-12-12 17:59:05.249143+00	uploads/image_picker8684035485127725478.jpg
89	2022-12-12 17:59:05.293759+00	uploads/image_picker2929129723458059881.jpg
90	2022-12-12 19:46:29.905748+00	uploads/image_picker5139464939308491778.jpg
91	2022-12-12 19:46:29.947341+00	uploads/image_picker1541338978521022574.jpg
92	2022-12-12 19:46:29.98805+00	uploads/image_picker2256313436492786288.jpg
93	2022-12-12 19:56:05.142209+00	uploads/image_picker5490402560070027866.jpg
94	2022-12-12 19:56:05.226657+00	uploads/image_picker1948149519443124119.jpg
95	2022-12-12 19:56:05.281211+00	uploads/image_picker2398339098619711574.jpg
96	2022-12-12 21:08:09.526124+00	uploads/image_picker8527831614793850041.jpg
97	2022-12-12 21:08:09.598255+00	uploads/image_picker1584827922166327655.jpg
98	2022-12-12 21:08:09.638207+00	uploads/image_picker2139470359844309863.jpg
99	2022-12-12 21:08:09.68352+00	uploads/image_picker8983327454120358114.jpg
100	2022-12-13 14:27:16.38744+00	uploads/image_picker8730718128494626181.jpg
101	2022-12-13 14:27:16.56843+00	uploads/image_picker5243683372623686199.jpg
102	2022-12-13 14:27:16.69427+00	uploads/image_picker1402557230051175329.jpg
103	2022-12-13 14:27:16.747423+00	uploads/image_picker6710563933057062657.jpg
104	2022-12-13 14:49:02.539667+00	uploads/image_picker7431259370103813178.jpg
105	2022-12-13 14:49:02.630021+00	uploads/image_picker3108335990834219230.jpg
106	2022-12-13 14:49:02.675844+00	uploads/image_picker6454196295366061511.jpg
107	2022-12-13 15:07:18.918532+00	uploads/Frame_5_1_lttR7Nz.png
108	2022-12-13 15:07:19.048858+00	uploads/Frame_5_1_VaCltxT.png
109	2022-12-13 15:07:19.104923+00	uploads/Frame_5_1_XGjiQ1C.png
110	2022-12-13 15:10:44.173531+00	uploads/image_picker679045872313035202.jpg
111	2022-12-13 15:10:44.245781+00	uploads/image_picker2315218096566672130.jpg
112	2022-12-13 15:10:44.280184+00	uploads/image_picker4703036528695911654.jpg
113	2022-12-13 15:10:44.317624+00	uploads/image_picker522109594419094524.jpg
114	2022-12-13 17:20:17.42186+00	uploads/image_picker779804076623988390.jpg
115	2022-12-13 17:20:17.497765+00	uploads/image_picker5318211477709989578.jpg
116	2022-12-13 17:20:17.584441+00	uploads/image_picker4793912731455139338.jpg
117	2022-12-13 17:20:17.617862+00	uploads/image_picker5294374581363540973.jpg
118	2022-12-13 17:22:29.95768+00	uploads/image_picker1879315722333173385.jpg
119	2022-12-13 17:22:30.070396+00	uploads/image_picker4210025714630878780.jpg
120	2022-12-13 17:22:30.109762+00	uploads/image_picker8629748280450708554.jpg
121	2022-12-13 17:40:04.957158+00	uploads/image_picker8913520046007016151.jpg
122	2022-12-13 17:40:05.045453+00	uploads/image_picker943111751958838304.jpg
123	2022-12-13 17:40:05.144084+00	uploads/image_picker3348868420405974841.jpg
124	2022-12-13 17:42:35.989859+00	uploads/image_picker7082392856253443574.jpg
125	2022-12-13 17:42:36.171764+00	uploads/image_picker8306297780027961390.jpg
126	2022-12-13 17:42:36.246112+00	uploads/image_picker2878209180939310890.jpg
127	2022-12-13 17:42:36.321691+00	uploads/image_picker7671823527737030703.jpg
128	2022-12-14 11:14:27.090623+00	uploads/image_picker7941111272621356132.jpg
129	2022-12-14 11:24:29.485723+00	uploads/image_picker8999576346855174855.jpg
130	2022-12-14 14:10:10.70931+00	uploads/image_picker2651313877875910191.jpg
131	2022-12-14 15:23:48.624847+00	uploads/image_picker120329976954729104.jpg
132	2022-12-14 15:23:48.753515+00	uploads/image_picker6265521847577546816.jpg
133	2022-12-14 15:23:48.814887+00	uploads/image_picker8044323285446448116.jpg
134	2022-12-14 15:23:48.88434+00	uploads/image_picker1287893257465653163.jpg
135	2022-12-14 15:32:39.703989+00	uploads/image_picker465960115232386455.jpg
136	2023-01-03 12:11:55.120931+00	uploads/image_picker7656711065177453418.jpg
137	2023-01-03 19:20:15.795379+00	uploads/image_picker3105491148645017793.jpg
138	2023-01-04 05:05:51.161061+00	uploads/image_picker5993502099819109989.jpg
139	2023-01-04 05:05:51.264733+00	uploads/image_picker6716533039935028935.jpg
140	2023-01-04 05:05:51.305814+00	uploads/image_picker8465343641375581360.jpg
141	2023-01-05 05:33:25.898041+00	uploads/image_picker3872683224134329436.jpg
142	2023-01-05 05:33:26.110769+00	uploads/image_picker9023625038073601418.jpg
143	2023-01-05 05:33:26.159176+00	uploads/image_picker6654686999057639140.jpg
144	2023-01-06 07:40:07.584742+00	uploads/image_picker8043579927441715559.jpg
145	2023-01-06 07:40:07.836567+00	uploads/image_picker8508566016202227032.jpg
146	2023-01-06 07:40:07.948355+00	uploads/image_picker6377668313739037121.jpg
147	2023-01-06 08:19:00.363484+00	uploads/image_picker7442908234723396039.jpg
148	2023-01-06 08:19:00.599502+00	uploads/image_picker5777867282729049758.jpg
149	2023-01-06 08:19:00.759486+00	uploads/image_picker6187054234638150972.jpg
150	2023-01-06 08:19:00.883941+00	uploads/image_picker7996203753925434469.jpg
151	2023-01-07 14:07:50.06175+00	uploads/image_picker5467827161295545880.jpg
152	2023-01-07 14:07:50.161507+00	uploads/image_picker3328369380999279843.jpg
153	2023-01-07 14:07:50.20514+00	uploads/image_picker7236827100307860195.jpg
154	2023-01-07 14:07:50.250322+00	uploads/image_picker4078993577751991199.jpg
155	2023-01-07 17:26:20.342247+00	uploads/image_picker2414246368073149262.jpg
156	2023-01-07 17:26:20.512871+00	uploads/image_picker271833972808536393.jpg
157	2023-01-07 17:26:20.635164+00	uploads/image_picker2843695240515579706.jpg
158	2023-01-07 17:26:20.707509+00	uploads/image_picker4775486196097687164.jpg
159	2023-01-07 17:35:09.937054+00	uploads/image_picker5687434651074625761.jpg
160	2023-01-07 17:35:10.171491+00	uploads/image_picker2869981502289166033.jpg
161	2023-01-07 17:35:10.31892+00	uploads/image_picker2747019576180255440.jpg
162	2023-01-09 12:04:00.38572+00	uploads/image_picker7838688393240656027.jpg
163	2023-01-09 12:04:00.53552+00	uploads/image_picker8961636982810325816.jpg
164	2023-01-09 12:04:00.648866+00	uploads/image_picker5253894859553810920.jpg
165	2023-01-09 19:07:30.509285+00	uploads/image_picker2845044361302318594.jpg
166	2023-01-09 19:07:30.640675+00	uploads/image_picker8035015507904857884.jpg
167	2023-01-09 19:07:30.690092+00	uploads/image_picker8927233389750404807.jpg
168	2023-01-10 16:54:14.946814+00	uploads/image_picker757005787268641507.jpg
169	2023-01-10 16:54:15.098468+00	uploads/image_picker3673973849454547971.jpg
170	2023-01-10 16:54:15.174814+00	uploads/image_picker1749662575312810738.jpg
171	2023-01-11 15:35:04.026697+00	uploads/image_picker8186693334046287319.jpg
172	2023-01-11 15:39:25.544684+00	uploads/image_picker6987441890512030865.jpg
173	2023-01-11 15:39:25.679599+00	uploads/image_picker3648127746429631455.jpg
174	2023-01-11 15:39:25.810203+00	uploads/image_picker560838010380161169.jpg
175	2023-01-14 16:03:37.906249+00	uploads/image_picker882317373891412792.jpg
176	2023-01-14 16:04:32.48508+00	uploads/image_picker8536768408439356736.jpg
177	2023-01-14 16:05:07.978221+00	uploads/image_picker6514928442325065260.jpg
178	2023-01-14 16:18:55.32531+00	uploads/image_picker4271977644316139231.jpg
179	2023-01-14 16:18:55.47309+00	uploads/image_picker247835842381122159.jpg
180	2023-01-14 16:18:55.549537+00	uploads/image_picker1223565789157939496.jpg
181	2023-01-14 16:19:39.409212+00	uploads/image_picker3372670672810753492.jpg
182	2023-01-14 16:19:39.492085+00	uploads/image_picker2170641393184902437.jpg
183	2023-01-14 16:19:39.570369+00	uploads/image_picker1363104992709751750.jpg
184	2023-01-14 16:19:39.648668+00	uploads/image_picker4001971319584238985.jpg
185	2023-01-14 16:26:23.132227+00	uploads/image_picker3935048637714537567.jpg
186	2023-01-14 16:26:23.218898+00	uploads/image_picker2923317634547146117.jpg
187	2023-01-14 16:26:23.272465+00	uploads/image_picker6629000262274448906.jpg
188	2023-01-14 16:31:06.389646+00	uploads/image_picker2268796772898998058.jpg
189	2023-01-14 16:31:06.536627+00	uploads/image_picker5526793304797336994.jpg
190	2023-01-14 16:31:06.582603+00	uploads/image_picker3233573027587782245.jpg
191	2023-01-14 17:11:53.473932+00	uploads/image_picker772741034696093782.jpg
192	2023-01-14 17:11:53.929109+00	uploads/image_picker4260267802354909942.jpg
193	2023-01-14 17:11:53.974654+00	uploads/image_picker3937039495729378464.jpg
194	2023-01-14 17:11:54.065281+00	uploads/image_picker8753961110601017117.jpg
195	2023-01-17 05:16:21.713232+00	uploads/image_picker5134097010006032461.jpg
196	2023-01-17 05:16:21.829331+00	uploads/image_picker2985765396298941143.jpg
197	2023-01-17 05:16:21.918681+00	uploads/image_picker1473458894957028428.jpg
198	2023-01-17 05:16:22.000821+00	uploads/image_picker1608224723462323813.jpg
199	2023-01-19 08:57:08.372591+00	uploads/image_picker7506982013985546998.jpg
200	2023-01-20 05:58:57.891665+00	uploads/image_picker8165407974280637184.jpg
201	2023-01-20 10:20:18.766539+00	uploads/image_picker7355960430747627906.jpg
202	2023-01-20 10:32:41.919159+00	uploads/image_picker3788276022695584679.jpg
203	2023-01-20 10:33:54.474404+00	uploads/image_picker4903515818842758229.jpg
204	2023-01-20 10:46:22.039392+00	uploads/image_picker2709524944364566385.jpg
205	2023-01-20 13:09:39.741056+00	uploads/image_picker1013348736228815256.jpg
206	2023-01-20 13:12:40.001858+00	uploads/image_picker132928516056302242.jpg
207	2023-01-20 13:12:40.094333+00	uploads/image_picker5158671020536758331.jpg
208	2023-01-20 13:12:40.180614+00	uploads/image_picker8062993065060197053.jpg
209	2023-01-20 14:29:52.79186+00	uploads/image_picker751584852928800498.jpg
210	2023-01-20 23:39:44.480586+00	uploads/image_picker2265951104712312123.jpg
211	2023-01-20 23:40:17.368573+00	uploads/image_picker2265951104712312123_OuMQbuu.jpg
212	2023-01-21 05:16:21.461058+00	uploads/image_picker675348346240933324.jpg
213	2023-01-21 05:16:21.585014+00	uploads/image_picker2111759343774851119.jpg
214	2023-01-21 05:16:21.626455+00	uploads/image_picker1605307952985509818.jpg
215	2023-01-21 05:16:21.665762+00	uploads/image_picker1738803597630675801.jpg
216	2023-01-21 12:28:08.708471+00	uploads/image_picker7994157097938923803.jpg
217	2023-01-21 12:43:11.1195+00	uploads/image_picker1322040689071159889.jpg
218	2023-01-21 17:14:26.967147+00	uploads/image_picker7645730557218197314.jpg
219	2023-01-22 15:16:56.484156+00	uploads/image_picker2188783582114586827.jpg
220	2023-01-22 17:54:09.600749+00	uploads/image_picker7349116886968966878.jpg
221	2023-01-24 10:50:21.063661+00	uploads/image_picker4756378034688700607.jpg
222	2023-01-24 10:50:21.196186+00	uploads/image_picker8782558924645537807.jpg
223	2023-01-24 10:50:21.257139+00	uploads/image_picker1067494462749006981.jpg
224	2023-01-24 10:50:21.296014+00	uploads/image_picker5833989983870618934.jpg
225	2023-01-25 11:24:12.085355+00	uploads/image_picker8453190650772414681.jpg
226	2023-01-25 11:24:12.263086+00	uploads/image_picker5122697259651007916.jpg
227	2023-01-25 11:24:12.33848+00	uploads/image_picker3888291852573475508.jpg
228	2023-01-28 06:33:55.194606+00	uploads/image_picker6965510562565553916.jpg
229	2023-02-01 20:53:30.463747+00	uploads/scaled_image_picker84288073826805605.jpg
230	2023-02-01 20:53:30.551914+00	uploads/scaled_image_picker4753982597937104105.jpg
231	2023-02-01 20:53:30.588129+00	uploads/scaled_image_picker7002158479379524213.jpg
232	2023-02-01 20:53:30.622755+00	uploads/scaled_image_picker8793226188852958684.jpg
233	2023-02-02 06:06:56.951539+00	uploads/scaled_image_picker4201853602876043694.jpg
234	2023-02-02 06:06:57.089728+00	uploads/scaled_image_picker7803553882907079306.jpg
235	2023-02-02 06:06:57.135486+00	uploads/scaled_image_picker241355133174929144.jpg
236	2023-02-02 07:09:53.094669+00	uploads/scaled_image_picker8070774796264293636.jpg
237	2023-02-02 08:05:27.479357+00	uploads/scaled_image_picker5616397797133357798.jpg
238	2023-02-02 08:05:27.628184+00	uploads/scaled_image_picker1982102416444056449.jpg
239	2023-02-02 08:05:27.667746+00	uploads/scaled_image_picker1564063098619992596.jpg
240	2023-02-02 11:55:47.429984+00	uploads/scaled_image_picker6944833966585156281.jpg
241	2023-02-02 11:55:47.615844+00	uploads/scaled_image_picker3933100260586557632.jpg
242	2023-02-02 11:55:47.660728+00	uploads/scaled_image_picker3779431041232493305.jpg
243	2023-02-02 11:55:47.697936+00	uploads/scaled_image_picker5890144250020132639.jpg
244	2023-02-02 12:30:50.546973+00	uploads/scaled_image_picker5481821393598372575.jpg
245	2023-02-02 12:30:50.635932+00	uploads/scaled_image_picker6492586450378903040.jpg
246	2023-02-02 12:30:50.69617+00	uploads/scaled_image_picker3688295530898928265.jpg
247	2023-02-02 12:30:50.754631+00	uploads/scaled_image_picker5310484267795587341.jpg
248	2023-02-02 15:19:13.787334+00	uploads/scaled_image_picker1757285085533093078.jpg
249	2023-02-02 15:19:13.93058+00	uploads/scaled_image_picker7549451705494680601.jpg
250	2023-02-02 15:19:13.991277+00	uploads/scaled_image_picker8850583653532940438.jpg
251	2023-02-02 19:24:01.00294+00	uploads/scaled_image_picker6944585180287648477.jpg
252	2023-02-02 19:24:01.143586+00	uploads/scaled_image_picker7105993506507989071.jpg
253	2023-02-02 19:24:01.191416+00	uploads/scaled_image_picker3989621190456000313.jpg
254	2023-02-02 19:24:01.270714+00	uploads/scaled_image_picker6980604889264399066.jpg
255	2023-02-03 08:53:08.916841+00	uploads/scaled_image_picker8905833850304061656.webp
256	2023-02-03 08:53:09.017711+00	uploads/scaled_image_picker4011170903639771558.webp
257	2023-02-03 08:53:09.133376+00	uploads/scaled_image_picker8717708278099264673.webp
258	2023-02-03 16:24:47.756467+00	uploads/scaled_image_picker614391791805865619.jpg
259	2023-02-03 16:24:47.910511+00	uploads/scaled_image_picker8583994873123391072.jpg
260	2023-02-03 16:24:48.01621+00	uploads/scaled_image_picker2736064772428615589.jpg
261	2023-02-03 16:24:48.115406+00	uploads/scaled_image_picker1559626906598929701.jpg
262	2023-02-04 02:49:24.715355+00	uploads/scaled_image_picker6450042464823692945.jpg
263	2023-02-04 07:41:27.284769+00	uploads/scaled_image_picker4154965256993018935.jpg
264	2023-02-04 07:41:27.407691+00	uploads/scaled_image_picker6534078282586777961.jpg
265	2023-02-04 07:41:27.491482+00	uploads/scaled_image_picker1678918407869039998.jpg
266	2023-02-04 20:27:31.999427+00	uploads/scaled_image_picker2414674875139785554.jpg
267	2023-02-04 20:27:32.165634+00	uploads/scaled_image_picker4314862451856002320.jpg
268	2023-02-04 20:27:32.255054+00	uploads/scaled_image_picker542000225693166640.jpg
269	2023-02-04 20:44:57.216605+00	uploads/scaled_image_picker8805445097883671124.jpg
270	2023-02-04 20:44:57.361177+00	uploads/scaled_image_picker2969122788081619549.jpg
271	2023-02-04 20:44:57.441465+00	uploads/scaled_image_picker7133941864982183067.jpg
272	2023-02-07 14:24:29.639428+00	uploads/scaled_image_picker2038537600496223481.jpg
273	2023-02-07 14:24:29.830299+00	uploads/scaled_image_picker7884574938464203165.jpg
274	2023-02-07 14:24:29.908469+00	uploads/scaled_image_picker1409715755501832551.jpg
275	2023-02-07 14:33:42.01741+00	uploads/scaled_image_picker6651180020932442220.jpg
276	2023-02-07 14:33:42.148214+00	uploads/scaled_image_picker1089090196561479150.jpg
277	2023-02-07 14:33:42.209382+00	uploads/scaled_image_picker5101402676035997420.jpg
278	2023-02-07 16:41:36.734828+00	uploads/scaled_image_picker7301303330050922844.jpg
279	2023-02-07 16:41:36.837432+00	uploads/scaled_image_picker1316389644244232954.jpg
280	2023-02-07 16:41:36.894615+00	uploads/scaled_image_picker262847146938279322.jpg
281	2023-02-07 16:59:58.698918+00	uploads/scaled_image_picker7931100724105316432.jpg
282	2023-02-07 16:59:58.81245+00	uploads/scaled_image_picker564122895173243784.jpg
283	2023-02-07 16:59:58.849729+00	uploads/scaled_image_picker5925512428995672274.jpg
284	2023-02-08 02:36:23.47334+00	uploads/scaled_image_picker690856455092957979.jpg
285	2023-02-08 02:36:23.581977+00	uploads/scaled_image_picker4238496684422765479.gif
286	2023-02-08 02:36:23.683625+00	uploads/scaled_image_picker6122459115518516632.jpg
287	2023-02-13 11:45:37.92286+00	uploads/scaled_image_picker6486097931912529483.jpg
288	2023-02-13 11:45:38.098241+00	uploads/scaled_image_picker8442114696079164698.jpg
289	2023-02-13 11:45:38.163756+00	uploads/scaled_image_picker5230034017558238111.jpg
290	2023-02-13 11:45:38.26907+00	uploads/scaled_image_picker8461847477961602027.jpg
291	2023-02-14 05:44:06.163867+00	uploads/scaled_image_picker2365726338267927714.jpg
292	2023-02-14 05:44:06.25111+00	uploads/scaled_image_picker2340655283304984512.png
293	2023-02-14 05:44:06.307751+00	uploads/scaled_image_picker5687679532809851866.jpg
294	2023-02-14 05:44:06.379383+00	uploads/scaled_image_picker6146047673281826409.jpg
295	2023-02-14 09:55:43.080288+00	uploads/scaled_image_picker7993881405157111562.jpg
296	2023-02-14 09:55:43.231303+00	uploads/scaled_image_picker2493037898193081722.webp
297	2023-02-14 09:55:43.269994+00	uploads/scaled_image_picker689402681886337758.jpg
298	2023-02-14 12:45:40.596679+00	uploads/scaled_image_picker2027017955004487972.jpg
299	2023-02-14 12:45:40.762259+00	uploads/scaled_image_picker788389336274855848.jpg
300	2023-02-14 12:45:40.854817+00	uploads/scaled_image_picker4666387760524933326.jpg
301	2023-02-14 14:56:06.679427+00	uploads/scaled_image_picker6003199691768193819.jpg
302	2023-02-14 14:56:06.753686+00	uploads/scaled_image_picker3508463337998110793.jpg
303	2023-02-14 14:56:06.795441+00	uploads/scaled_image_picker6209685800541172695.jpg
304	2023-02-15 05:46:26.704614+00	uploads/scaled_image_picker1900031239508175011.jpg
305	2023-02-15 05:46:26.989407+00	uploads/scaled_image_picker61831058995262549.jpg
306	2023-02-15 05:46:27.056162+00	uploads/scaled_image_picker1575554859564251084.jpg
307	2023-02-15 06:12:42.170854+00	uploads/scaled_image_picker4333636765540445656.png
308	2023-02-15 06:12:42.331481+00	uploads/scaled_image_picker5531682905694330615.jpg
309	2023-02-15 06:12:42.386425+00	uploads/scaled_image_picker39866465890590820.jpg
310	2023-02-15 15:52:15.380456+00	uploads/scaled_image_picker3799161200649840891.jpg
311	2023-02-15 18:22:42.292486+00	uploads/scaled_image_picker6666784144968704397.jpg
312	2023-02-16 11:30:25.08737+00	uploads/scaled_image_picker8825799800172380255.webp
313	2023-02-16 11:30:25.246191+00	uploads/scaled_image_picker373528536672943449.jpg
314	2023-02-16 11:30:25.321604+00	uploads/scaled_image_picker8038020611972548476.jpg
315	2023-02-16 11:30:25.407861+00	uploads/scaled_image_picker5770081507245713884.jpg
316	2023-02-18 04:44:44.505531+00	uploads/scaled_image_picker5724268425620044761.jpg
317	2023-02-18 08:56:21.042581+00	uploads/scaled_image_picker7989234681692399911.jpg
318	2023-02-18 17:29:41.928004+00	uploads/scaled_image_picker5174169471699606331.jpg
319	2023-02-18 17:29:42.033509+00	uploads/scaled_image_picker4840945433329854017.jpg
320	2023-02-18 17:29:42.163032+00	uploads/scaled_image_picker895653003954017155.jpg
321	2023-02-19 03:57:40.170487+00	uploads/scaled_image_picker3925412337958089679.jpg
322	2023-02-19 03:57:40.286743+00	uploads/scaled_image_picker2830997593083109483.jpg
323	2023-02-19 03:57:40.326776+00	uploads/scaled_image_picker8229704608869094354.jpg
324	2023-02-19 05:00:45.902302+00	uploads/scaled_image_picker9086959665270985476.jpg
325	2023-02-19 05:00:45.988127+00	uploads/scaled_image_picker5100078548537872792.jpg
326	2023-02-19 05:00:46.050672+00	uploads/scaled_image_picker8249169456633783746.jpg
327	2023-02-19 06:18:15.793545+00	uploads/scaled_image_picker1481688821041814706.jpg
328	2023-02-19 08:32:47.160138+00	uploads/scaled_image_picker4590334299867328036.jpg
329	2023-02-19 12:37:10.854871+00	uploads/scaled_image_picker8399942969606818037.jpg
330	2023-02-19 12:51:30.289271+00	uploads/scaled_image_picker6658777344340107683.jpg
331	2023-02-19 12:51:30.402619+00	uploads/scaled_image_picker3867020530031636220.jpg
332	2023-02-19 12:51:30.481162+00	uploads/scaled_image_picker4723518018100345941.jpg
333	2023-02-19 14:48:42.27692+00	uploads/scaled_image_picker2965957692307262431.jpg
334	2023-02-19 14:48:42.42434+00	uploads/scaled_image_picker4257018363173508037.jpg
335	2023-02-19 14:48:42.52273+00	uploads/scaled_image_picker8029386099713594171.jpg
336	2023-02-19 21:01:40.806528+00	uploads/scaled_image_picker888542042410601916.jpg
337	2023-02-19 21:01:40.91742+00	uploads/scaled_image_picker230548486702031825.jpg
338	2023-02-19 21:01:40.982303+00	uploads/scaled_image_picker5380037794088024041.jpg
339	2023-02-19 21:01:41.024044+00	uploads/scaled_image_picker3280116000846621071.jpg
340	2023-02-20 09:44:21.258209+00	uploads/scaled_image_picker3144568872072169558.jpg
341	2023-02-20 09:44:21.346463+00	uploads/scaled_image_picker7027307808411370161.jpg
342	2023-02-20 09:44:21.426297+00	uploads/scaled_image_picker6289811917753250301.jpg
343	2023-02-20 09:44:21.463192+00	uploads/scaled_image_picker1940746723976381317.jpg
344	2023-02-20 09:52:04.51145+00	uploads/scaled_image_picker508680133597239310.jpg
345	2023-02-20 09:52:04.587321+00	uploads/scaled_image_picker3439898568378856828.jpg
346	2023-02-20 09:52:04.699134+00	uploads/scaled_image_picker810415687427998095.jpg
347	2023-02-22 02:11:25.15258+00	uploads/scaled_image_picker8414227934966175545.jpg
348	2023-02-22 02:11:25.324631+00	uploads/scaled_image_picker1546236492782469399.jpg
349	2023-02-22 02:11:25.395255+00	uploads/scaled_image_picker1191729178650151387.jpg
350	2023-02-24 14:44:36.675294+00	uploads/scaled_image_picker2463604199813521768.jpg
351	2023-02-24 15:20:24.230942+00	uploads/scaled_image_picker2493896432787945808.heic
352	2023-02-24 15:20:24.355968+00	uploads/scaled_image_picker8717935647013366057.jpg
353	2023-02-24 15:20:24.420571+00	uploads/scaled_image_picker3099861483528853051.jpg
354	2023-02-24 15:22:47.195344+00	uploads/scaled_image_picker3724840527793697136.png
355	2023-02-24 15:22:47.371498+00	uploads/scaled_image_picker7859015237706548383.jpg
356	2023-02-24 15:22:47.459272+00	uploads/scaled_image_picker6591624802113385580.heic
357	2023-02-25 03:40:59.040758+00	uploads/image_picker4922923570613442531.jpg
358	2023-02-26 15:51:00.358708+00	uploads/scaled_image_picker1334936382360355485.jpg
359	2023-02-26 15:51:00.484647+00	uploads/scaled_image_picker1033576770154294958.jpg
360	2023-02-26 15:51:00.521332+00	uploads/scaled_image_picker4053426815869459250.jpg
361	2023-02-26 15:51:00.634441+00	uploads/scaled_image_picker5615068324648495980.jpg
362	2023-02-27 18:47:22.931482+00	uploads/scaled_image_picker1972067578016263737.jpg
363	2023-02-27 18:47:23.109278+00	uploads/scaled_image_picker6691707643029738318.jpg
364	2023-02-27 18:47:23.186255+00	uploads/scaled_image_picker4636649766120780897.jpg
365	2023-03-01 10:32:14.333458+00	uploads/scaled_image_picker1271109168193868815.jpg
366	2023-03-01 10:32:14.483361+00	uploads/scaled_image_picker4235150658897802466.jpg
367	2023-03-01 10:32:14.572288+00	uploads/scaled_image_picker8450059358514760195.jpg
368	2023-03-01 10:32:14.61436+00	uploads/scaled_image_picker5781201988681037209.jpg
369	2023-03-01 18:05:31.151427+00	uploads/scaled_image_picker6501786915577983253.jpg
370	2023-03-01 18:05:31.338964+00	uploads/scaled_image_picker2744848682356475134.heic
371	2023-03-01 18:05:31.482333+00	uploads/scaled_image_picker7009876511251140840.heic
372	2023-03-02 18:29:28.385872+00	uploads/scaled_image_picker9046586059737278604.jpg
373	2023-03-02 18:29:28.529903+00	uploads/scaled_image_picker4933676735133070400.heic
374	2023-03-02 18:29:28.617161+00	uploads/scaled_image_picker397135864763466543.jpg
375	2023-03-02 18:29:28.730319+00	uploads/scaled_image_picker2219027368756808193.heic
376	2023-03-05 13:02:39.486445+00	uploads/scaled_image_picker7352126080732228859.webp
377	2023-03-05 13:02:39.626823+00	uploads/scaled_image_picker802328321046759688.webp
378	2023-03-05 13:02:39.696611+00	uploads/scaled_image_picker2378399607676553886.webp
379	2023-03-05 13:02:39.839902+00	uploads/scaled_image_picker15037908531078520.webp
380	2023-03-07 15:31:46.841473+00	uploads/scaled_image_picker6924745030599666193.heic
381	2023-03-07 15:31:46.998765+00	uploads/scaled_image_picker695826690505706473.jpg
382	2023-03-07 15:31:47.111521+00	uploads/scaled_image_picker4791376845269995725.jpg
383	2023-03-07 15:31:47.346681+00	uploads/scaled_image_picker2770442754486748049.jpg
384	2023-03-08 07:43:14.639467+00	uploads/scaled_image_picker7331431313476607453.jpg
385	2023-03-08 07:43:14.733997+00	uploads/scaled_image_picker2409575273673530746.jpg
386	2023-03-08 07:43:14.836+00	uploads/scaled_image_picker6988308724739588321.jpg
387	2023-03-08 07:43:14.924483+00	uploads/scaled_image_picker5253158892982649146.jpg
388	2023-03-09 04:04:04.586059+00	uploads/scaled_image_picker7882752606082461381.jpg
389	2023-03-09 04:04:04.755821+00	uploads/scaled_image_picker2873409265381255917.jpg
390	2023-03-09 04:04:04.825586+00	uploads/scaled_image_picker7868872739145301344.jpg
391	2023-03-09 04:04:04.89958+00	uploads/scaled_image_picker7432062539969060274.jpg
392	2023-03-09 06:59:25.009183+00	uploads/scaled_image_picker3451372114846712109.jpg
393	2023-03-09 06:59:25.170791+00	uploads/scaled_image_picker907324465344073493.jpg
394	2023-03-09 06:59:25.241051+00	uploads/scaled_image_picker8047280580587868162.jpg
395	2023-03-09 07:22:43.696232+00	uploads/scaled_image_picker8574733319457032468.jpg
396	2023-03-09 07:22:43.821443+00	uploads/scaled_image_picker3955058718696746528.jpg
397	2023-03-09 07:22:43.857573+00	uploads/scaled_image_picker200619649462036347.jpg
398	2023-03-09 10:35:08.750307+00	uploads/scaled_image_picker4396406899182263289.jpg
399	2023-03-09 10:35:08.932357+00	uploads/scaled_image_picker6071682013000354274.jpg
400	2023-03-09 10:35:09.040103+00	uploads/scaled_image_picker7840248350143993049.jpg
401	2023-03-09 10:35:09.145786+00	uploads/scaled_image_picker1351558365609235286.jpg
402	2023-03-10 12:26:11.525224+00	uploads/scaled_image_picker8714124562311610730.jpg
403	2023-03-10 12:26:11.684932+00	uploads/scaled_image_picker4568488123226497662.jpg
404	2023-03-10 12:26:11.759736+00	uploads/scaled_image_picker6244010963520193059.jpg
405	2023-03-21 06:28:51.772087+00	uploads/scaled_image_picker2406489195354487014.jpg
406	2023-03-21 06:28:52.005502+00	uploads/scaled_image_picker8500862548868909497.jpg
407	2023-03-21 06:28:52.092688+00	uploads/scaled_image_picker3661741269448332528.jpg
408	2023-03-21 06:28:52.182534+00	uploads/scaled_image_picker7463896817206537245.jpg
409	2023-03-23 09:29:25.891332+00	uploads/scaled_image_picker3697849299212546326.jpg
410	2023-03-23 09:29:26.07607+00	uploads/scaled_image_picker9123741513990842301.jpg
411	2023-03-23 09:29:26.16916+00	uploads/scaled_image_picker7479439943823707548.jpg
412	2023-03-23 09:29:26.215065+00	uploads/scaled_image_picker3372606202996982265.jpg
413	2023-03-25 04:10:14.633502+00	uploads/scaled_image_picker4804174903375614678.jpg
414	2023-03-25 04:10:14.806774+00	uploads/scaled_image_picker5752649627186055633.jpg
415	2023-03-25 04:10:14.910706+00	uploads/scaled_image_picker4392439354766915168.jpg
416	2023-03-25 07:38:03.829677+00	uploads/scaled_image_picker565967650442720854.jpg
417	2023-03-25 07:38:03.951865+00	uploads/scaled_image_picker5352541778879477103.jpg
418	2023-03-25 07:38:03.9917+00	uploads/scaled_image_picker8115674605653648532.jpg
419	2023-03-25 09:03:45.892757+00	uploads/scaled_image_picker6764137658914412794.jpg
420	2023-03-25 09:03:45.99411+00	uploads/scaled_image_picker7695378752289908926.jpg
421	2023-03-25 09:03:46.047186+00	uploads/scaled_image_picker6113101817148694856.jpg
422	2023-03-25 09:03:46.116362+00	uploads/scaled_image_picker5395044606582643227.jpg
423	2023-03-25 09:58:54.117646+00	uploads/scaled_image_picker7189667535838436862.webp
424	2023-03-25 09:58:54.206697+00	uploads/scaled_image_picker760598266288609874.webp
425	2023-03-25 09:58:54.275158+00	uploads/scaled_image_picker4535866730736131474.webp
426	2023-03-25 09:58:54.3525+00	uploads/scaled_image_picker8390379770398066765.jpg
427	2023-03-25 10:12:48.543884+00	uploads/scaled_image_picker1447831869387464334.jpg
428	2023-03-25 10:12:48.639286+00	uploads/scaled_image_picker5051176880697160481.jpg
429	2023-03-25 10:12:48.683983+00	uploads/scaled_image_picker9048856775286633267.jpg
430	2023-03-25 10:47:07.845214+00	uploads/scaled_image_picker7635832804016806834.jpg
431	2023-03-25 16:28:59.108117+00	uploads/scaled_image_picker8014939496845444457.jpg
432	2023-03-25 16:28:59.226034+00	uploads/scaled_image_picker4145864444197450433.jpg
433	2023-03-25 16:28:59.281825+00	uploads/scaled_image_picker6229411445135573867.jpg
434	2023-03-25 16:28:59.340429+00	uploads/scaled_image_picker6590537870838412610.jpg
435	2023-03-26 08:49:30.147871+00	uploads/scaled_image_picker7825862771773903219.jpg
436	2023-03-26 08:49:30.286436+00	uploads/scaled_image_picker1905907917663266324.jpg
437	2023-03-26 08:49:30.368716+00	uploads/scaled_image_picker8481435251866262502.jpg
438	2023-03-26 08:49:30.470736+00	uploads/scaled_image_picker8519329309130691518.jpg
439	2023-03-29 17:22:01.90348+00	uploads/scaled_image_picker1641781486133291049.jpg
440	2023-03-30 10:40:15.716961+00	uploads/scaled_image_picker4574064650132811605.jpg
441	2023-03-30 10:40:15.839536+00	uploads/scaled_image_picker7898992732623011780.jpg
442	2023-03-30 10:40:15.890282+00	uploads/scaled_image_picker3308952868707160572.jpg
443	2023-03-30 10:40:15.964143+00	uploads/scaled_image_picker6468343408539577387.jpg
444	2023-03-31 16:32:43.876011+00	uploads/scaled_image_picker5110595008539648989.jpg
445	2023-03-31 16:32:44.098046+00	uploads/scaled_image_picker7301756425115053871.jpg
446	2023-03-31 16:32:44.222463+00	uploads/scaled_image_picker6960029384610477568.jpg
447	2023-03-31 19:40:18.342461+00	uploads/scaled_image_picker9006416711003342626.jpg
448	2023-03-31 19:40:18.479312+00	uploads/scaled_image_picker7445195290339264791.jpg
449	2023-03-31 19:40:18.525223+00	uploads/scaled_image_picker3461237616459295508.jpg
450	2023-03-31 19:40:18.577742+00	uploads/scaled_image_picker1491847445669516351.jpg
451	2023-04-02 08:35:25.187369+00	uploads/scaled_image_picker1495260267347216705.jpg
452	2023-04-02 08:35:25.401621+00	uploads/scaled_image_picker4992114604243363438.jpg
453	2023-04-02 08:35:25.488595+00	uploads/scaled_image_picker6816760246529710761.jpg
454	2023-04-02 08:35:25.566564+00	uploads/scaled_image_picker4661001658193748644.jpg
455	2023-04-05 03:55:00.304733+00	uploads/scaled_image_picker6738170329690843108.jpg
456	2023-04-05 03:55:00.438853+00	uploads/scaled_image_picker3858705186959448019.jpg
457	2023-04-05 03:55:00.568374+00	uploads/scaled_image_picker4672108023314917178.jpg
458	2023-04-06 08:30:00.216567+00	uploads/scaled_image_picker1960191199575376200.jpg
459	2023-04-06 08:30:00.465254+00	uploads/scaled_image_picker6939275302131261066.jpg
460	2023-04-06 08:30:00.543219+00	uploads/scaled_image_picker3723527359231234296.jpg
461	2023-04-06 08:30:00.613807+00	uploads/scaled_image_picker4981412728304759294.jpg
462	2023-04-06 13:35:23.737085+00	uploads/scaled_image_picker8072371900543229153.cr2
463	2023-04-06 15:08:48.111444+00	uploads/scaled_image_picker6155764491598720887.jpg
464	2023-04-06 15:08:48.19686+00	uploads/scaled_image_picker6937255571345105430.jpg
465	2023-04-06 15:08:48.266266+00	uploads/scaled_image_picker810909613178661811.jpg
466	2023-04-06 16:33:45.099467+00	uploads/scaled_image_picker9015488487788383204.jpg
467	2023-04-06 16:33:45.203977+00	uploads/scaled_image_picker3315873939621962144.jpg
468	2023-04-06 16:33:45.397265+00	uploads/scaled_image_picker3291342638189754845.jpg
469	2023-04-06 16:33:45.522404+00	uploads/scaled_image_picker5947002667561230141.jpg
470	2023-04-06 17:46:01.708851+00	uploads/scaled_image_picker1517479826565484597.jpg
471	2023-04-06 17:46:01.804398+00	uploads/scaled_image_picker2886881290083379088.jpg
472	2023-04-06 17:46:01.92207+00	uploads/scaled_image_picker3090713681494614898.jpg
473	2023-04-06 17:46:02.009261+00	uploads/scaled_image_picker2644157835337134904.jpg
474	2023-04-07 01:36:21.260036+00	uploads/scaled_image_picker8994882772133378723.jpg
475	2023-04-07 01:36:21.41589+00	uploads/scaled_image_picker6689137248731746239.jpg
476	2023-04-07 01:36:21.531125+00	uploads/scaled_image_picker671061072557017279.jpg
477	2023-04-07 14:29:12.910896+00	uploads/scaled_image_picker5722568788083715460.jpg
478	2023-04-07 14:29:13.023761+00	uploads/scaled_image_picker8131753585912186350.jpg
479	2023-04-07 14:29:13.078562+00	uploads/scaled_image_picker6406239028624039119.jpg
480	2023-04-07 16:21:58.451346+00	uploads/scaled_image_picker5901770805052306545.jpg
481	2023-04-07 16:21:58.581058+00	uploads/scaled_image_picker3274524325727555258.jpg
482	2023-04-07 16:21:58.693251+00	uploads/scaled_image_picker2551727513826714126.jpg
483	2023-04-07 16:21:58.876975+00	uploads/scaled_image_picker2676433587767981597.jpg
484	2023-04-07 21:27:21.404506+00	uploads/scaled_image_picker1349185428214084983.jpg
485	2023-04-07 21:27:21.590186+00	uploads/scaled_image_picker6224388824808269681.jpg
486	2023-04-07 21:27:21.699664+00	uploads/scaled_image_picker5185636510262573522.jpg
487	2023-04-08 05:43:32.278223+00	uploads/scaled_image_picker6662225914445117266.jpg
488	2023-04-08 05:43:32.401561+00	uploads/scaled_image_picker4106705869537382173.jpg
489	2023-04-08 05:43:32.442912+00	uploads/scaled_image_picker2245694448292449733.jpg
490	2023-04-08 05:43:32.488632+00	uploads/scaled_image_picker5197355517092769113.jpg
491	2023-04-08 12:17:34.394132+00	uploads/scaled_image_picker2150197760311195786.jpg
492	2023-04-08 12:17:34.551362+00	uploads/scaled_image_picker8712230164503364897.jpg
493	2023-04-08 12:17:34.607979+00	uploads/scaled_image_picker9187660800562280530.jpg
494	2023-04-08 12:17:34.648743+00	uploads/scaled_image_picker5931858758687260848.jpg
495	2023-04-08 15:55:54.71184+00	uploads/scaled_image_picker5641708110007513000.jpg
496	2023-04-08 15:55:54.866877+00	uploads/scaled_image_picker8557778751618159055.jpg
497	2023-04-08 15:55:54.932508+00	uploads/scaled_image_picker6069385342343667075.jpg
498	2023-04-08 15:55:55.000057+00	uploads/scaled_image_picker7976164333918077263.jpg
499	2023-04-09 13:48:33.838142+00	uploads/scaled_image_picker5361399769467732591.jpg
500	2023-04-09 13:48:33.945807+00	uploads/scaled_image_picker2596172415026675092.jpg
501	2023-04-09 13:48:33.993206+00	uploads/scaled_image_picker8116322676488325656.jpg
502	2023-04-10 05:37:08.830601+00	uploads/scaled_image_picker6005550428713186457.jpg
503	2023-04-10 05:37:08.96536+00	uploads/scaled_image_picker3063821752913150569.jpg
504	2023-04-10 05:37:09.005423+00	uploads/scaled_image_picker5342769159007053473.jpg
505	2023-04-10 05:37:09.045437+00	uploads/scaled_image_picker2897017549500118286.jpg
506	2023-04-10 07:17:19.072608+00	uploads/scaled_image_picker3769611706999762358.jpg
507	2023-04-10 07:17:19.278141+00	uploads/scaled_image_picker7834142694081435026.jpg
508	2023-04-10 07:17:19.388287+00	uploads/scaled_image_picker9024580629794293375.jpg
509	2023-04-15 06:29:23.496445+00	uploads/scaled_image_picker4722727529706890072.jpg
510	2023-04-15 06:29:23.618495+00	uploads/scaled_image_picker7146023076528935795.jpg
511	2023-04-15 06:29:23.659522+00	uploads/scaled_image_picker8960345401946877939.jpg
512	2023-04-17 19:09:41.944715+00	uploads/scaled_image_picker167355385432885370.jpg
513	2023-04-17 19:09:42.174763+00	uploads/scaled_image_picker349187838619926782.jpg
514	2023-04-17 19:09:42.328631+00	uploads/scaled_image_picker275120536177689295.jpg
515	2023-04-18 09:39:58.950869+00	uploads/scaled_image_picker6249769783479460258.jpg
516	2023-04-18 09:39:59.110226+00	uploads/scaled_image_picker5353922795621521987.jpg
517	2023-04-18 09:39:59.211567+00	uploads/scaled_image_picker1239786007866502014.jpg
518	2023-04-20 10:38:31.900518+00	uploads/scaled_image_picker6368571661074042047.jpg
519	2023-04-22 10:47:49.664065+00	uploads/scaled_image_picker2369002687706667304.jpg
520	2023-04-22 10:47:49.867537+00	uploads/scaled_image_picker6603988517686095088.jpg
521	2023-04-22 10:47:49.945238+00	uploads/scaled_image_picker2933320135044779384.jpg
522	2023-04-22 10:47:50.037383+00	uploads/scaled_image_picker8888326986716026932.jpg
523	2023-04-28 07:07:09.163474+00	uploads/scaled_image_picker7959857234085935071.jpg
524	2023-04-28 07:07:09.325348+00	uploads/scaled_image_picker5529981483061927294.jpg
525	2023-04-28 07:07:09.53558+00	uploads/scaled_image_picker5861278515288326161.jpg
526	2023-04-28 07:07:09.674895+00	uploads/scaled_image_picker7396651480375284353.jpg
527	2023-04-28 12:47:10.477634+00	uploads/scaled_image_picker1408105043633101699.jpg
528	2023-04-28 12:47:10.623296+00	uploads/scaled_image_picker1457797985601224739.jpg
529	2023-04-28 12:47:10.695486+00	uploads/scaled_image_picker359058232664815494.jpg
530	2023-04-28 12:47:10.783339+00	uploads/scaled_image_picker2669649922715889381.jpg
531	2023-05-05 08:03:43.073234+00	uploads/scaled_image_picker4843511565545132112.jpg
532	2023-05-06 13:31:13.473173+00	uploads/scaled_image_picker1531172500980742437.jpg
533	2023-05-06 13:31:13.676352+00	uploads/scaled_image_picker1677932887114549255.jpg
534	2023-05-06 13:31:13.795406+00	uploads/scaled_image_picker9185243766287305115.jpg
535	2023-05-11 05:06:47.320751+00	uploads/scaled_image_picker3220485003264167137.jpg
536	2023-05-11 05:06:47.421584+00	uploads/scaled_image_picker7621061517919936707.jpg
537	2023-05-11 05:06:47.477682+00	uploads/scaled_image_picker7949302269418867973.jpg
538	2023-05-11 05:06:47.547871+00	uploads/scaled_image_picker1142934245451448159.jpg
539	2023-05-13 07:20:57.89592+00	uploads/scaled_image_picker8915007450621892530.jpg
540	2023-05-15 06:46:57.419126+00	uploads/scaled_image_picker4172285780585859088.jpg
541	2023-05-15 06:46:57.54005+00	uploads/scaled_image_picker2537354083337300645.jpg
542	2023-05-15 06:46:57.57552+00	uploads/scaled_image_picker1499923725525437674.jpg
543	2023-05-19 15:24:36.813637+00	uploads/scaled_image_picker993448871986493426.jpg
544	2023-05-23 03:00:00.037967+00	uploads/scaled_image_picker201519146343201968.jpg
545	2023-05-23 03:00:00.138273+00	uploads/scaled_image_picker6282376781285759026.jpg
546	2023-05-23 03:00:00.181057+00	uploads/scaled_image_picker6219758522203530877.jpg
547	2023-05-27 11:54:10.918342+00	uploads/scaled_image_picker5112665229522299006.png
548	2023-05-27 11:54:11.111532+00	uploads/scaled_image_picker3207189097888470906.jpg
549	2023-05-27 11:54:11.18133+00	uploads/scaled_image_picker6288183431970617776.jpg
550	2023-05-27 11:54:11.232154+00	uploads/scaled_image_picker5715321561220775106.jpg
551	2023-05-28 01:12:17.030743+00	uploads/scaled_image_picker7929338645407581433.jpg
552	2023-05-28 01:12:17.127829+00	uploads/scaled_image_picker5862136710703416220.jpg
553	2023-05-28 01:12:17.168824+00	uploads/scaled_image_picker416175386737922723.jpg
554	2023-05-28 01:12:17.208393+00	uploads/scaled_image_picker5507331505599987817.jpg
555	2023-05-29 21:46:51.923747+00	uploads/scaled_image_picker6026960705539582490.jpg
556	2023-06-01 08:02:33.920691+00	uploads/scaled_image_picker6164308145050140863.jpg
557	2023-06-01 08:02:34.099267+00	uploads/scaled_image_picker6125387768937479233.jpg
558	2023-06-01 08:02:34.15231+00	uploads/scaled_image_picker3301723620541693800.jpg
559	2023-06-02 17:49:59.738761+00	uploads/scaled_image_picker354268415666990362.jpg
560	2023-06-02 17:49:59.932232+00	uploads/scaled_image_picker6753549733649246270.jpg
561	2023-06-02 17:49:59.995479+00	uploads/scaled_image_picker7175248138325389632.jpg
562	2023-06-03 12:24:22.387668+00	uploads/scaled_image_picker5489186413956449580.jpg
563	2023-06-06 07:07:48.526796+00	uploads/scaled_image_picker6799829363706310993.jpg
564	2023-06-06 07:07:48.710213+00	uploads/scaled_image_picker7134451135317250475.jpg
565	2023-06-06 07:07:48.814189+00	uploads/scaled_image_picker6280247308916055348.jpg
566	2023-06-06 07:07:48.926345+00	uploads/scaled_image_picker1841569333105196134.jpg
567	2023-06-09 12:24:09.487175+00	uploads/scaled_image_picker4230558330043692595.jpg
568	2023-06-09 12:24:09.646532+00	uploads/scaled_image_picker7504186599799972624.jpg
569	2023-06-09 12:24:09.717374+00	uploads/scaled_image_picker3043032190343794500.jpg
570	2023-06-09 12:24:09.861154+00	uploads/scaled_image_picker7340304084542545270.jpg
571	2023-06-10 17:19:34.420252+00	uploads/scaled_image_picker1767447561836458036.jpg
572	2023-06-10 17:19:34.572296+00	uploads/scaled_image_picker3619117180075599788.jpg
573	2023-06-10 17:19:34.614407+00	uploads/scaled_image_picker3774905885217158936.jpg
574	2023-06-11 21:23:34.80246+00	uploads/scaled_image_picker9179266475342157141.jpg
575	2023-06-11 21:23:34.952191+00	uploads/scaled_image_picker8324885254744527754.jpg
576	2023-06-11 21:23:35.086596+00	uploads/scaled_image_picker240043088056115615.jpg
577	2023-06-11 21:24:59.335099+00	uploads/scaled_image_picker2330509189201927684.jpg
578	2023-06-11 21:24:59.431514+00	uploads/scaled_image_picker7974890639457622817.jpg
579	2023-06-11 21:24:59.490202+00	uploads/scaled_image_picker8794732848795174400.jpg
580	2023-06-11 21:24:59.555468+00	uploads/scaled_image_picker450996699359243561.jpg
581	2023-06-11 21:31:59.723997+00	uploads/scaled_image_picker6699471064748992457.jpg
582	2023-06-11 21:31:59.82717+00	uploads/scaled_image_picker7808773067727244151.jpg
583	2023-06-11 21:31:59.944511+00	uploads/scaled_image_picker3263123045892750087.jpg
584	2023-06-11 21:33:06.263639+00	uploads/scaled_image_picker9113603658400926872.jpg
585	2023-06-11 21:33:06.38704+00	uploads/scaled_image_picker5046264725358493818.jpg
586	2023-06-11 21:33:06.502568+00	uploads/scaled_image_picker4471501455845381915.jpg
587	2023-06-11 21:35:12.211443+00	uploads/scaled_image_picker7056964647320953291.jpg
588	2023-06-11 21:35:12.293361+00	uploads/scaled_image_picker4215794268194102397.jpg
589	2023-06-11 21:35:12.331269+00	uploads/scaled_image_picker4839920281297585146.jpg
590	2023-06-11 21:36:16.577343+00	uploads/scaled_image_picker399409193391529167.jpg
591	2023-06-11 21:36:16.677009+00	uploads/scaled_image_picker2918108784924917250.jpg
592	2023-06-11 21:36:16.724245+00	uploads/scaled_image_picker9160783797476725687.jpg
593	2023-06-13 01:15:20.179965+00	uploads/scaled_image_picker5203925996939784208.jpg
594	2023-06-13 01:15:20.277367+00	uploads/scaled_image_picker8795461803986941396.jpg
595	2023-06-13 01:15:20.361074+00	uploads/scaled_image_picker3862780066445918354.jpg
596	2023-06-13 01:15:20.417296+00	uploads/scaled_image_picker960821842361587014.jpg
597	2023-06-14 01:46:27.232541+00	uploads/scaled_image_picker459788414670385164.heic
598	2023-06-14 01:46:27.400951+00	uploads/scaled_image_picker2106422765397567397.heic
599	2023-06-14 01:46:27.472497+00	uploads/scaled_image_picker5409001089151765229.heic
600	2023-06-14 01:46:27.579944+00	uploads/scaled_image_picker5963469858624614715.jpg
601	2023-06-14 04:43:59.394412+00	uploads/scaled_image_picker945547238260670046.jpg
602	2023-06-16 02:59:28.844823+00	uploads/scaled_image_picker6813198177393610676.jpg
603	2023-06-16 02:59:28.97459+00	uploads/scaled_image_picker991459427174721621.jpg
604	2023-06-16 02:59:29.014974+00	uploads/scaled_image_picker3306662396622639892.jpg
605	2023-06-16 02:59:29.053087+00	uploads/scaled_image_picker1288527649531983501.jpg
606	2023-06-16 09:14:18.262565+00	uploads/scaled_image_picker297048611472988130.jpg
607	2023-06-16 09:14:18.468587+00	uploads/scaled_image_picker461635119772900288.jpg
608	2023-06-16 09:14:18.563957+00	uploads/scaled_image_picker2174846518610035666.jpg
609	2023-06-16 09:14:18.677467+00	uploads/scaled_image_picker4774205560250147237.jpg
610	2023-06-17 12:38:39.756986+00	uploads/scaled_image_picker4953826916023922376.jpg
611	2023-06-17 12:38:39.90075+00	uploads/scaled_image_picker5712057300659878133.jpg
612	2023-06-17 12:38:39.953863+00	uploads/scaled_image_picker1022257551056801773.jpg
613	2023-06-18 07:53:08.314314+00	uploads/scaled_image_picker9131696928791292412.jpg
614	2023-06-18 07:53:08.487177+00	uploads/scaled_image_picker162135607524618050.jpg
615	2023-06-18 07:53:08.577803+00	uploads/scaled_image_picker7692946881579997799.jpg
616	2023-06-20 04:35:56.1541+00	uploads/scaled_image_picker8532991509512415334.jpg
617	2023-06-20 04:35:56.293422+00	uploads/scaled_image_picker4163570197261964151.jpg
618	2023-06-20 04:35:56.386898+00	uploads/scaled_image_picker2303335374672145344.jpg
619	2023-06-20 04:35:56.493019+00	uploads/scaled_image_picker6878501385173386928.jpg
620	2023-06-22 08:48:14.568366+00	uploads/scaled_image_picker1373040144825909683.jpg
621	2023-06-22 08:48:14.779763+00	uploads/scaled_image_picker8686767767098109455.jpg
622	2023-06-22 08:48:14.825344+00	uploads/scaled_image_picker3930542603439143904.jpg
623	2023-06-23 11:39:03.521635+00	uploads/scaled_image_picker5818942630870387743.jpg
624	2023-06-25 03:32:17.152061+00	uploads/scaled_image_picker8121885950010371973.jpg
625	2023-06-25 03:32:17.289354+00	uploads/scaled_image_picker3916541796862238918.jpg
626	2023-06-25 03:32:17.349025+00	uploads/scaled_image_picker3007292730642035478.jpg
627	2023-06-25 03:32:17.445169+00	uploads/scaled_image_picker2210869928388790197.jpg
628	2023-06-25 03:32:33.568981+00	uploads/scaled_image_picker2436193889045426092.jpg
629	2023-06-25 03:32:33.669503+00	uploads/scaled_image_picker2036450653186944907.jpg
630	2023-06-25 03:32:33.729559+00	uploads/scaled_image_picker908783686252405937.jpg
631	2023-06-26 07:47:17.037558+00	uploads/scaled_image_picker1562859722081215844.heic
632	2023-06-26 07:47:17.183095+00	uploads/scaled_image_picker5625088511604122287.heic
633	2023-06-26 07:47:17.313772+00	uploads/scaled_image_picker4117844105556190848.heic
634	2023-06-26 07:47:17.433717+00	uploads/scaled_image_picker3473097649780392226.heic
635	2023-06-29 19:23:29.51255+00	uploads/scaled_image_picker7411903745959750788.jpg
636	2023-06-29 19:23:29.726205+00	uploads/scaled_image_picker6412447532939600050.jpg
637	2023-06-29 19:23:29.770929+00	uploads/scaled_image_picker1768000059296370359.jpg
638	2023-06-29 19:23:29.841658+00	uploads/scaled_image_picker1900566711593798833.jpg
639	2023-07-07 15:59:55.808302+00	uploads/scaled_image_picker7141676281202807837.jpg
640	2023-07-07 15:59:55.950131+00	uploads/scaled_image_picker8958489746135253148.jpg
641	2023-07-07 15:59:55.988948+00	uploads/scaled_image_picker8080031512153472113.jpg
642	2023-07-07 15:59:56.088952+00	uploads/scaled_image_picker7425663228300294458.jpg
643	2023-07-07 19:03:36.492612+00	uploads/scaled_image_picker875072490291436038.jpg
644	2023-07-07 19:03:36.644628+00	uploads/scaled_image_picker8272107455930065531.jpg
645	2023-07-07 19:03:36.709183+00	uploads/scaled_image_picker5789366297750018805.jpg
646	2023-07-07 19:03:36.844392+00	uploads/scaled_image_picker116489329614994907.jpg
647	2023-07-08 15:48:31.348357+00	uploads/scaled_image_picker2000884311071972587.jpg
648	2023-07-09 07:55:50.703207+00	uploads/scaled_image_picker381981754298566773.jpg
649	2023-07-11 06:07:50.229658+00	uploads/scaled_image_picker1855937073917847245.jpg
650	2023-07-12 18:03:51.171919+00	uploads/scaled_image_picker1879433256682776276.jpg
651	2023-07-12 18:03:51.288879+00	uploads/scaled_image_picker1614883239672496119.jpg
652	2023-07-12 18:03:51.349613+00	uploads/scaled_image_picker4213656254294359153.jpg
653	2023-07-12 18:03:51.386572+00	uploads/scaled_image_picker8354791634916769997.jpg
654	2023-07-12 18:08:54.752894+00	uploads/scaled_image_picker3333198170533453245.jpg
655	2023-07-12 18:08:54.839599+00	uploads/scaled_image_picker8849719267042870279.jpg
656	2023-07-12 18:08:54.958094+00	uploads/scaled_image_picker2461126504622513443.jpg
657	2023-07-12 23:36:45.79473+00	uploads/scaled_image_picker100443868056040419.jpg
658	2023-07-12 23:36:45.894619+00	uploads/scaled_image_picker1191325270636876744.jpg
659	2023-07-12 23:36:45.94252+00	uploads/scaled_image_picker2306966674293879686.jpg
660	2023-07-12 23:36:46.004348+00	uploads/scaled_image_picker6311954813714425025.jpg
661	2023-07-13 04:16:14.750778+00	uploads/scaled_image_picker510984725080785489.jpg
662	2023-07-13 04:16:14.87695+00	uploads/scaled_image_picker1903990132972565069.jpg
663	2023-07-13 04:16:15.041863+00	uploads/scaled_image_picker6896250030034832334.jpg
664	2023-07-13 19:24:42.436643+00	uploads/scaled_image_picker7037975778189413891.jpg
665	2023-07-13 19:24:42.569751+00	uploads/scaled_image_picker3410825505071007175.jpg
666	2023-07-13 19:24:42.658651+00	uploads/scaled_image_picker4186941562739269286.jpg
667	2023-07-13 19:24:42.711079+00	uploads/scaled_image_picker5967002114097744746.jpg
668	2023-07-15 06:22:15.032887+00	uploads/scaled_image_picker41379290328406590.jpg
669	2023-07-15 15:55:09.558651+00	uploads/scaled_image_picker555067650863993435.jpg
670	2023-07-16 08:47:43.401388+00	uploads/scaled_image_picker7983743603621757294.jpg
671	2023-07-17 07:34:41.126604+00	uploads/scaled_image_picker43870787531276456.jpg
672	2023-07-17 07:34:41.254571+00	uploads/scaled_image_picker4572534999049577749.jpg
673	2023-07-17 07:34:41.324802+00	uploads/scaled_image_picker1573073714893979675.jpg
674	2023-07-17 12:45:11.063454+00	uploads/scaled_image_picker6538277451926956903.jpg
675	2023-07-17 12:45:11.272173+00	uploads/scaled_image_picker8566451094550726581.jpg
676	2023-07-17 12:45:11.342154+00	uploads/scaled_image_picker3657572139253987163.jpg
677	2023-07-17 20:00:13.699384+00	uploads/scaled_image_picker6097518887944562978.jpg
678	2023-07-17 20:00:13.893826+00	uploads/scaled_image_picker1764357609127789900.jpg
679	2023-07-17 20:00:13.955275+00	uploads/scaled_image_picker3918755725781597315.jpg
680	2023-07-17 20:00:14.074336+00	uploads/scaled_image_picker3412942544829051343.jpg
681	2023-07-17 20:43:15.361644+00	uploads/scaled_image_picker7747052104225183806.png
682	2023-07-17 22:00:29.456209+00	uploads/scaled_image_picker4000987759938160943.jpg
683	2023-07-17 22:00:29.633598+00	uploads/scaled_image_picker2918131066544188160.jpg
684	2023-07-17 22:00:29.759283+00	uploads/scaled_image_picker2400836341096240718.jpg
685	2023-07-18 05:18:35.013989+00	uploads/scaled_image_picker5185904768262322687.jpg
686	2023-07-18 05:18:35.12978+00	uploads/scaled_image_picker5893334083761945317.jpg
687	2023-07-18 05:18:35.181255+00	uploads/scaled_image_picker4587193417180935757.jpg
688	2023-07-18 05:18:35.297686+00	uploads/scaled_image_picker6944795654659656150.jpg
689	2023-07-18 20:05:34.823361+00	uploads/scaled_image_picker7056075415336229479.jpg
690	2023-07-18 20:05:34.945216+00	uploads/scaled_image_picker4546404081939034587.jpg
691	2023-07-18 20:05:35.017509+00	uploads/scaled_image_picker3989714189269657581.jpg
692	2023-07-18 20:05:35.060536+00	uploads/scaled_image_picker4450328372535827458.jpg
693	2023-07-19 09:55:56.101735+00	uploads/scaled_image_picker6835034897895775974.jpg
694	2023-07-19 09:55:56.233879+00	uploads/scaled_image_picker110114188103462322.jpg
695	2023-07-19 09:55:56.365074+00	uploads/scaled_image_picker8498773021564975187.jpg
696	2023-07-19 09:55:56.414158+00	uploads/scaled_image_picker1905406404450746231.jpg
697	2023-07-19 16:47:52.231743+00	uploads/scaled_image_picker5704815273511236059.jpg
698	2023-07-19 16:47:52.386926+00	uploads/scaled_image_picker5095079877180198415.jpg
699	2023-07-19 16:47:52.432786+00	uploads/scaled_image_picker6423869667645567984.jpg
700	2023-07-19 16:47:52.502009+00	uploads/scaled_image_picker1931736904187249695.jpg
701	2023-07-19 17:01:38.857552+00	uploads/scaled_image_picker8240114373140151963.jpg
702	2023-07-19 17:01:38.99369+00	uploads/scaled_image_picker3118425421992057204.jpg
703	2023-07-19 17:01:39.135589+00	uploads/scaled_image_picker2212655124659536805.jpg
704	2023-07-19 17:01:39.272695+00	uploads/scaled_image_picker5834083583227152413.jpg
705	2023-07-20 07:34:17.794002+00	uploads/scaled_image_picker5772660598141985025.jpg
706	2023-07-20 07:34:17.908977+00	uploads/scaled_image_picker4722608202072554704.jpg
707	2023-07-20 07:34:18.017338+00	uploads/scaled_image_picker8680030404623335197.jpg
708	2023-07-20 07:34:18.13841+00	uploads/scaled_image_picker592181984812587084.jpg
709	2023-07-21 13:31:15.082212+00	uploads/scaled_image_picker5031443066465755322.jpg
710	2023-07-21 13:31:15.155086+00	uploads/scaled_image_picker6059553299374143956.jpg
711	2023-07-21 13:31:15.243237+00	uploads/scaled_image_picker2834373932821380973.jpg
712	2023-07-22 11:02:51.118324+00	uploads/scaled_image_picker3789095470611512845.jpg
713	2023-07-22 15:13:29.86224+00	uploads/scaled_image_picker7695557889837820485.jpg
714	2023-07-22 15:13:29.99094+00	uploads/scaled_image_picker3309620190192676745.jpg
715	2023-07-22 15:13:30.052723+00	uploads/scaled_image_picker975412710323768896.jpg
716	2023-07-23 07:37:31.628529+00	uploads/scaled_image_picker4199151919105768718.jpg
717	2023-07-23 07:37:31.730377+00	uploads/scaled_image_picker88874540471837583.jpg
718	2023-07-23 07:37:31.804373+00	uploads/scaled_image_picker96912792307586123.jpg
719	2023-07-23 11:08:59.17004+00	uploads/scaled_image_picker2714386907182307413.jpg
720	2023-07-23 11:08:59.277885+00	uploads/scaled_image_picker2973027200651090245.jpg
721	2023-07-23 11:08:59.357025+00	uploads/scaled_image_picker2937664822637847241.jpg
722	2023-07-23 11:08:59.397087+00	uploads/scaled_image_picker1728811306610448696.jpg
723	2023-07-27 05:00:45.05013+00	uploads/scaled_image_picker1738036264450756077.jpg
724	2023-07-28 18:52:13.452665+00	uploads/scaled_image_picker8960465601070948029.jpg
725	2023-07-28 18:52:13.546222+00	uploads/scaled_image_picker2702406139942839293.jpg
726	2023-07-28 18:52:13.679748+00	uploads/scaled_image_picker3026457975376861462.jpg
727	2023-07-30 07:46:23.886651+00	uploads/scaled_image_picker7771828277581903363.jpg
728	2023-07-31 10:52:58.367939+00	uploads/scaled_image_picker1033003764888315337.jpg
729	2023-07-31 10:52:58.443913+00	uploads/scaled_image_picker7610714138659810843.jpg
730	2023-07-31 10:52:58.49249+00	uploads/scaled_image_picker6876819361686502954.jpg
731	2023-07-31 10:52:58.603664+00	uploads/scaled_image_picker7784151349580410947.jpg
732	2023-08-03 19:29:32.592351+00	uploads/scaled_image_picker8286448104326661275.jpg
733	2023-08-03 19:29:32.681124+00	uploads/scaled_image_picker1283357177192955428.jpg
734	2023-08-03 19:29:32.80181+00	uploads/scaled_image_picker5763453309276956500.jpg
735	2023-08-03 19:29:32.931126+00	uploads/scaled_image_picker5522817114251180355.jpg
736	2023-08-07 11:23:27.308617+00	uploads/scaled_image_picker3897297931341735071.jpg
737	2023-08-11 06:10:43.822397+00	uploads/scaled_image_picker2770919537996358518.jpg
738	2023-08-11 06:10:43.996841+00	uploads/scaled_image_picker4566113060781261929.jpg
739	2023-08-11 06:10:44.041677+00	uploads/scaled_image_picker3378512448940102010.jpg
740	2023-08-11 06:10:44.157359+00	uploads/scaled_image_picker7731713608480267610.jpg
741	2023-08-12 14:52:56.133164+00	uploads/scaled_image_picker768547394195682916.jpg
742	2023-08-12 14:52:56.287644+00	uploads/scaled_image_picker4847694789729406489.jpg
743	2023-08-12 14:52:56.41078+00	uploads/scaled_image_picker542943103359974545.jpg
744	2023-08-12 14:52:56.483828+00	uploads/scaled_image_picker7935749263287022517.jpg
745	2023-08-13 02:09:15.047088+00	uploads/scaled_image_picker7905753831802001499.jpg
746	2023-08-13 02:09:15.186367+00	uploads/scaled_image_picker1103359984708511567.jpg
747	2023-08-13 02:09:15.231585+00	uploads/scaled_image_picker6401646484860581756.jpg
748	2023-08-13 02:09:15.315623+00	uploads/scaled_image_picker8913005276387824963.jpg
749	2023-08-13 05:18:18.117076+00	uploads/scaled_image_picker6391394193641333487.jpg
750	2023-08-13 18:59:05.45005+00	uploads/scaled_image_picker6106355826967877107.png
751	2023-08-13 18:59:05.636204+00	uploads/scaled_image_picker4480814897125824474.jpg
752	2023-08-13 18:59:05.681543+00	uploads/scaled_image_picker2931737873771597919.jpg
753	2023-08-13 18:59:05.751709+00	uploads/scaled_image_picker3702284885977928408.png
754	2023-08-14 14:21:22.562848+00	uploads/scaled_image_picker8623173866674233130.jpg
755	2023-08-14 14:21:22.680357+00	uploads/scaled_image_picker3792523831831578659.jpg
756	2023-08-14 14:21:22.779693+00	uploads/scaled_image_picker4190866328482042243.jpg
757	2023-08-15 12:19:17.742508+00	uploads/scaled_image_picker3483926475502197845.png
758	2023-08-15 12:19:17.841959+00	uploads/scaled_image_picker7042212787890800252.jpg
759	2023-08-15 12:19:17.884829+00	uploads/scaled_image_picker1811798752086890917.jpg
760	2023-08-15 12:19:17.922063+00	uploads/scaled_image_picker6511460741647880516.jpg
761	2023-08-17 06:56:58.852441+00	uploads/scaled_image_picker3833018960779223526.jpg
762	2023-08-19 01:35:13.121658+00	uploads/scaled_image_picker3079440551813821903.jpg
763	2023-08-26 07:07:29.135469+00	uploads/scaled_image_picker8740054257004986297.jpg
764	2023-08-26 07:07:29.319156+00	uploads/scaled_image_picker2627871494392362452.jpg
765	2023-08-26 07:07:29.388569+00	uploads/scaled_image_picker937627999515741390.jpg
766	2023-08-27 13:47:47.632753+00	uploads/scaled_image_picker6008743725517423706.jpg
767	2023-08-27 13:50:27.330425+00	uploads/scaled_image_picker5507787827285445610.jpg
768	2023-08-28 18:51:40.283486+00	uploads/scaled_image_picker6413542617330997228.jpg
769	2023-08-28 18:51:40.347653+00	uploads/scaled_image_picker8371153933402361495.jpg
770	2023-08-28 18:51:40.402125+00	uploads/scaled_image_picker6844532728617032160.jpg
771	2023-09-06 03:05:41.689322+00	uploads/scaled_image_picker7028220299256237121.jpg
772	2023-09-06 16:18:16.675334+00	uploads/scaled_image_picker6982853647620765823.jpg
773	2023-09-06 16:18:16.779373+00	uploads/scaled_image_picker8221898693763609443.jpg
774	2023-09-06 16:18:16.836392+00	uploads/scaled_image_picker8410671998575025060.jpg
775	2023-09-08 07:27:49.083336+00	uploads/scaled_image_picker4080289790954250637.jpg
776	2023-09-08 07:27:49.271639+00	uploads/scaled_image_picker4890214581134516920.jpg
777	2023-09-08 07:27:49.409715+00	uploads/scaled_image_picker7372687220028845967.jpg
778	2023-09-09 15:38:45.930351+00	uploads/scaled_image_picker5372648902611677768.jpg
779	2023-09-09 15:38:46.10892+00	uploads/scaled_image_picker7586997645058907677.jpg
780	2023-09-09 15:38:46.200951+00	uploads/scaled_image_picker3819321521863864783.jpg
781	2023-09-17 13:54:36.259396+00	uploads/scaled_image_picker3472263101627395614.jpg
782	2023-09-17 13:54:36.455035+00	uploads/scaled_image_picker690909902758049066.jpg
783	2023-09-17 13:54:36.533969+00	uploads/scaled_image_picker1581847437815571619.jpg
784	2023-09-17 13:54:36.603522+00	uploads/scaled_image_picker7490150741982840648.jpg
785	2023-09-18 14:26:31.734812+00	uploads/scaled_image_picker3972398567628980102.heic
786	2023-09-18 14:26:31.926597+00	uploads/scaled_image_picker6830747089153098205.jpg
787	2023-09-18 14:26:32.032226+00	uploads/scaled_image_picker1680357816919941968.heic
788	2023-10-03 07:47:23.562187+00	uploads/scaled_image_picker1313936024328495383.jpg
789	2023-10-03 07:47:23.831545+00	uploads/scaled_image_picker3452074236590770506.jpg
790	2023-10-03 07:47:23.876753+00	uploads/scaled_image_picker3510039044637908112.jpg
791	2023-10-08 08:30:33.024239+00	uploads/scaled_image_picker8933827285394819114.jpg
792	2023-10-08 08:30:33.269281+00	uploads/scaled_image_picker3457785254872022684.jpg
793	2023-10-08 08:30:33.396792+00	uploads/scaled_image_picker9005833434851012402.jpg
794	2023-10-08 18:20:28.56973+00	uploads/scaled_image_picker5876391985440494460.jpg
795	2023-10-08 18:20:28.686613+00	uploads/scaled_image_picker1570755520012708936.jpg
796	2023-10-08 18:20:28.754439+00	uploads/scaled_image_picker5765100909135854305.jpg
797	2023-10-08 18:20:28.82352+00	uploads/scaled_image_picker4083665547955011186.jpg
798	2023-10-19 18:04:32.575875+00	uploads/scaled_image_picker6699992566080277177.webp
799	2023-10-19 18:04:32.728167+00	uploads/scaled_image_picker1385293417843583403.jpg
800	2023-10-19 18:04:32.79437+00	uploads/scaled_image_picker1243923338844148811.jpg
801	2023-10-19 18:04:32.866615+00	uploads/scaled_image_picker1714801223853973172.jpg
802	2023-11-19 14:22:21.18654+00	uploads/scaled_1000000019_nk32QS2.png
803	2023-11-21 12:49:05.452758+00	uploads/image_picker_93487663-0A8D-4767-9E5F-1F0631FEA173-34862-0000004C0231C53A.jpg
804	2023-11-21 14:52:04.62757+00	uploads/scaled_1000000019_okjDBB9.png
805	2023-11-22 11:37:58.157127+00	uploads/image_picker_01557128-BE26-45B2-88A2-FA4BF9764955-62955-000000A7B88FFFAC.png
806	2023-11-22 13:22:12.058577+00	uploads/image_picker_A3C210AA-D1E4-48DB-9692-FD5FC314275C-5736-000000058F6A0FF9.png
807	2023-11-22 15:39:37.864884+00	uploads/scaled_c0128264-b825-4114-a1cf-b146d4270ef2_28F1is3.jpg
808	2023-11-23 07:00:19.04504+00	uploads/scaled_c0128264-b825-4114-a1cf-b146d4270ef2_skvH57B.jpg
809	2023-11-23 07:00:19.332862+00	uploads/scaled_Copy_of_IMG_0758.jpg
810	2023-11-23 07:00:19.422238+00	uploads/scaled_IMG_0803.jpg
811	2023-12-01 13:52:01.108633+00	uploads/scaled_1000119790.jpg
812	2023-12-08 08:15:10.214279+00	uploads/scaled_IMG20231202141901.jpg
\.


--
-- Name: account_emailaddress_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.account_emailaddress_id_seq', 1, false);


--
-- Name: account_emailconfirmation_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.account_emailconfirmation_id_seq', 1, false);


--
-- Name: ads_ads_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.ads_ads_id_seq', 1, true);


--
-- Name: api_ownerswipe_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_ownerswipe_id_seq', 2766, true);


--
-- Name: api_pet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_pet_id_seq', 237, true);


--
-- Name: api_pet_photo_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_pet_photo_id_seq', 642, true);


--
-- Name: api_pet_swipes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_pet_swipes_id_seq', 785, true);


--
-- Name: api_petimage_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_petimage_id_seq', 637, true);


--
-- Name: api_pettype_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_pettype_id_seq', 3, true);


--
-- Name: api_report_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_report_id_seq', 5, true);


--
-- Name: auth_group_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.auth_group_id_seq', 1, false);


--
-- Name: auth_group_permissions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.auth_group_permissions_id_seq', 1, false);


--
-- Name: auth_permission_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.auth_permission_id_seq', 152, true);


--
-- Name: auth_user_groups_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.auth_user_groups_id_seq', 1, false);


--
-- Name: auth_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.auth_user_id_seq', 361, true);


--
-- Name: auth_user_user_permissions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.auth_user_user_permissions_id_seq', 105, true);


--
-- Name: chat_chatroom_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.chat_chatroom_id_seq', 63, true);


--
-- Name: chat_chatroom_users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.chat_chatroom_users_id_seq', 126, true);


--
-- Name: chat_message_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.chat_message_id_seq', 286, true);


--
-- Name: coupons_coupon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.coupons_coupon_id_seq', 1, false);


--
-- Name: django_admin_log_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.django_admin_log_id_seq', 786, true);


--
-- Name: django_content_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.django_content_type_id_seq', 38, true);


--
-- Name: django_migrations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.django_migrations_id_seq', 112, true);


--
-- Name: marketplace_brand_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.marketplace_brand_id_seq', 17, true);


--
-- Name: marketplace_category_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.marketplace_category_id_seq', 33, true);


--
-- Name: marketplace_product_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.marketplace_product_id_seq', 33, true);


--
-- Name: marketplace_productimages_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.marketplace_productimages_id_seq', 51, true);


--
-- Name: marketplace_weightunit_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.marketplace_weightunit_id_seq', 3, true);


--
-- Name: order_deliverycost_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.order_deliverycost_id_seq', 2, true);


--
-- Name: order_order_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.order_order_id_seq', 46, true);


--
-- Name: order_orderaddress_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.order_orderaddress_id_seq', 46, true);


--
-- Name: order_orderitem_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.order_orderitem_id_seq', 79, true);


--
-- Name: payments_paymenttransaction_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.payments_paymenttransaction_id_seq', 12, true);


--
-- Name: socialaccount_socialaccount_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.socialaccount_socialaccount_id_seq', 1, false);


--
-- Name: socialaccount_socialapp_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.socialaccount_socialapp_id_seq', 1, false);


--
-- Name: socialaccount_socialtoken_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.socialaccount_socialtoken_id_seq', 1, false);


--
-- Name: user_address_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.user_address_id_seq', 16, true);


--
-- Name: user_profile_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.user_profile_id_seq', 362, true);


--
-- Name: user_profile_photo_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.user_profile_photo_id_seq', 835, true);


--
-- Name: user_swipes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.user_swipes_id_seq', 349, true);


--
-- Name: user_swipes_others_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.user_swipes_others_id_seq', 1518, true);


--
-- Name: user_userimage_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.user_userimage_id_seq', 812, true);


--
-- Name: account_emailaddress account_emailaddress_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.account_emailaddress
    ADD CONSTRAINT account_emailaddress_email_key UNIQUE (email);


--
-- Name: account_emailaddress account_emailaddress_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.account_emailaddress
    ADD CONSTRAINT account_emailaddress_pkey PRIMARY KEY (id);


--
-- Name: account_emailconfirmation account_emailconfirmation_key_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.account_emailconfirmation
    ADD CONSTRAINT account_emailconfirmation_key_key UNIQUE (key);


--
-- Name: account_emailconfirmation account_emailconfirmation_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.account_emailconfirmation
    ADD CONSTRAINT account_emailconfirmation_pkey PRIMARY KEY (id);


--
-- Name: ads_ads ads_ads_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ads_ads
    ADD CONSTRAINT ads_ads_pkey PRIMARY KEY (id);


--
-- Name: api_ownerswipe api_ownerswipe_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ownerswipe
    ADD CONSTRAINT api_ownerswipe_pkey PRIMARY KEY (id);


--
-- Name: api_pet_photo api_pet_photo_pet_id_petimage_id_2fb2e2af_uniq; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_pet_photo
    ADD CONSTRAINT api_pet_photo_pet_id_petimage_id_2fb2e2af_uniq UNIQUE (pet_id, petimage_id);


--
-- Name: api_pet_photo api_pet_photo_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_pet_photo
    ADD CONSTRAINT api_pet_photo_pkey PRIMARY KEY (id);


--
-- Name: api_pet api_pet_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_pet
    ADD CONSTRAINT api_pet_pkey PRIMARY KEY (id);


--
-- Name: api_pet_swipes api_pet_swipes_pet_id_profile_id_362ac29d_uniq; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_pet_swipes
    ADD CONSTRAINT api_pet_swipes_pet_id_profile_id_362ac29d_uniq UNIQUE (pet_id, profile_id);


--
-- Name: api_pet_swipes api_pet_swipes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_pet_swipes
    ADD CONSTRAINT api_pet_swipes_pkey PRIMARY KEY (id);


--
-- Name: api_petimage api_petimage_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_petimage
    ADD CONSTRAINT api_petimage_pkey PRIMARY KEY (id);


--
-- Name: api_pettype api_pettype_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_pettype
    ADD CONSTRAINT api_pettype_pkey PRIMARY KEY (id);


--
-- Name: api_report api_report_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_report
    ADD CONSTRAINT api_report_pkey PRIMARY KEY (id);


--
-- Name: auth_group auth_group_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.auth_group
    ADD CONSTRAINT auth_group_name_key UNIQUE (name);


--
-- Name: auth_group_permissions auth_group_permissions_group_id_permission_id_0cd325b0_uniq; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.auth_group_permissions
    ADD CONSTRAINT auth_group_permissions_group_id_permission_id_0cd325b0_uniq UNIQUE (group_id, permission_id);


--
-- Name: auth_group_permissions auth_group_permissions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.auth_group_permissions
    ADD CONSTRAINT auth_group_permissions_pkey PRIMARY KEY (id);


--
-- Name: auth_group auth_group_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.auth_group
    ADD CONSTRAINT auth_group_pkey PRIMARY KEY (id);


--
-- Name: auth_permission auth_permission_content_type_id_codename_01ab375a_uniq; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.auth_permission
    ADD CONSTRAINT auth_permission_content_type_id_codename_01ab375a_uniq UNIQUE (content_type_id, codename);


--
-- Name: auth_permission auth_permission_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.auth_permission
    ADD CONSTRAINT auth_permission_pkey PRIMARY KEY (id);


--
-- Name: auth_user_groups auth_user_groups_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.auth_user_groups
    ADD CONSTRAINT auth_user_groups_pkey PRIMARY KEY (id);


--
-- Name: auth_user_groups auth_user_groups_user_id_group_id_94350c0c_uniq; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.auth_user_groups
    ADD CONSTRAINT auth_user_groups_user_id_group_id_94350c0c_uniq UNIQUE (user_id, group_id);


--
-- Name: auth_user auth_user_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.auth_user
    ADD CONSTRAINT auth_user_pkey PRIMARY KEY (id);


--
-- Name: auth_user_user_permissions auth_user_user_permissions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.auth_user_user_permissions
    ADD CONSTRAINT auth_user_user_permissions_pkey PRIMARY KEY (id);


--
-- Name: auth_user_user_permissions auth_user_user_permissions_user_id_permission_id_14a6b632_uniq; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.auth_user_user_permissions
    ADD CONSTRAINT auth_user_user_permissions_user_id_permission_id_14a6b632_uniq UNIQUE (user_id, permission_id);


--
-- Name: auth_user auth_user_username_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.auth_user
    ADD CONSTRAINT auth_user_username_key UNIQUE (username);


--
-- Name: authtoken_token authtoken_token_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.authtoken_token
    ADD CONSTRAINT authtoken_token_pkey PRIMARY KEY (key);


--
-- Name: authtoken_token authtoken_token_user_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.authtoken_token
    ADD CONSTRAINT authtoken_token_user_id_key UNIQUE (user_id);


--
-- Name: chat_chatroom chat_chatroom_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.chat_chatroom
    ADD CONSTRAINT chat_chatroom_pkey PRIMARY KEY (id);


--
-- Name: chat_chatroom chat_chatroom_static_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.chat_chatroom
    ADD CONSTRAINT chat_chatroom_static_id_key UNIQUE (static_id);


--
-- Name: chat_chatroom_users chat_chatroom_users_chatroom_id_user_id_216eff35_uniq; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.chat_chatroom_users
    ADD CONSTRAINT chat_chatroom_users_chatroom_id_user_id_216eff35_uniq UNIQUE (chatroom_id, user_id);


--
-- Name: chat_chatroom_users chat_chatroom_users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.chat_chatroom_users
    ADD CONSTRAINT chat_chatroom_users_pkey PRIMARY KEY (id);


--
-- Name: chat_message chat_message_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.chat_message
    ADD CONSTRAINT chat_message_pkey PRIMARY KEY (id);


--
-- Name: chat_message chat_message_static_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.chat_message
    ADD CONSTRAINT chat_message_static_id_key UNIQUE (static_id);


--
-- Name: coupons_coupon coupons_coupon_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.coupons_coupon
    ADD CONSTRAINT coupons_coupon_pkey PRIMARY KEY (id);


--
-- Name: django_admin_log django_admin_log_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.django_admin_log
    ADD CONSTRAINT django_admin_log_pkey PRIMARY KEY (id);


--
-- Name: django_content_type django_content_type_app_label_model_76bd3d3b_uniq; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.django_content_type
    ADD CONSTRAINT django_content_type_app_label_model_76bd3d3b_uniq UNIQUE (app_label, model);


--
-- Name: django_content_type django_content_type_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.django_content_type
    ADD CONSTRAINT django_content_type_pkey PRIMARY KEY (id);


--
-- Name: django_migrations django_migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.django_migrations
    ADD CONSTRAINT django_migrations_pkey PRIMARY KEY (id);


--
-- Name: django_session django_session_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.django_session
    ADD CONSTRAINT django_session_pkey PRIMARY KEY (session_key);


--
-- Name: marketplace_brand marketplace_brand_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.marketplace_brand
    ADD CONSTRAINT marketplace_brand_pkey PRIMARY KEY (id);


--
-- Name: marketplace_category marketplace_category_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.marketplace_category
    ADD CONSTRAINT marketplace_category_pkey PRIMARY KEY (id);


--
-- Name: marketplace_product marketplace_product_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.marketplace_product
    ADD CONSTRAINT marketplace_product_pkey PRIMARY KEY (id);


--
-- Name: marketplace_product marketplace_product_static_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.marketplace_product
    ADD CONSTRAINT marketplace_product_static_id_key UNIQUE (static_id);


--
-- Name: marketplace_productimages marketplace_productimages_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.marketplace_productimages
    ADD CONSTRAINT marketplace_productimages_pkey PRIMARY KEY (id);


--
-- Name: marketplace_weightunit marketplace_weightunit_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.marketplace_weightunit
    ADD CONSTRAINT marketplace_weightunit_pkey PRIMARY KEY (id);


--
-- Name: order_deliverycost order_deliverycost_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_deliverycost
    ADD CONSTRAINT order_deliverycost_pkey PRIMARY KEY (id);


--
-- Name: order_order order_order_order_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_order
    ADD CONSTRAINT order_order_order_id_key UNIQUE (order_id);


--
-- Name: order_order order_order_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_order
    ADD CONSTRAINT order_order_pkey PRIMARY KEY (id);


--
-- Name: order_orderaddress order_orderaddress_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_orderaddress
    ADD CONSTRAINT order_orderaddress_pkey PRIMARY KEY (id);


--
-- Name: order_orderitem order_orderitem_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_orderitem
    ADD CONSTRAINT order_orderitem_pkey PRIMARY KEY (id);


--
-- Name: payments_paymenttransaction payments_paymenttransaction_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payments_paymenttransaction
    ADD CONSTRAINT payments_paymenttransaction_pkey PRIMARY KEY (id);


--
-- Name: payments_paymenttransaction payments_paymenttransaction_static_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payments_paymenttransaction
    ADD CONSTRAINT payments_paymenttransaction_static_id_key UNIQUE (static_id);


--
-- Name: socialaccount_socialaccount socialaccount_socialaccount_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.socialaccount_socialaccount
    ADD CONSTRAINT socialaccount_socialaccount_pkey PRIMARY KEY (id);


--
-- Name: socialaccount_socialaccount socialaccount_socialaccount_provider_uid_fc810c6e_uniq; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.socialaccount_socialaccount
    ADD CONSTRAINT socialaccount_socialaccount_provider_uid_fc810c6e_uniq UNIQUE (provider, uid);


--
-- Name: socialaccount_socialapp socialaccount_socialapp_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.socialaccount_socialapp
    ADD CONSTRAINT socialaccount_socialapp_pkey PRIMARY KEY (id);


--
-- Name: socialaccount_socialtoken socialaccount_socialtoken_app_id_account_id_fca4e0ac_uniq; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.socialaccount_socialtoken
    ADD CONSTRAINT socialaccount_socialtoken_app_id_account_id_fca4e0ac_uniq UNIQUE (app_id, account_id);


--
-- Name: socialaccount_socialtoken socialaccount_socialtoken_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.socialaccount_socialtoken
    ADD CONSTRAINT socialaccount_socialtoken_pkey PRIMARY KEY (id);


--
-- Name: user_address user_address_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_address
    ADD CONSTRAINT user_address_id_key UNIQUE (id);


--
-- Name: user_profile_photo user_profile_photo_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_profile_photo
    ADD CONSTRAINT user_profile_photo_pkey PRIMARY KEY (id);


--
-- Name: user_profile_photo user_profile_photo_profile_id_userimage_id_3d7dfe66_uniq; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_profile_photo
    ADD CONSTRAINT user_profile_photo_profile_id_userimage_id_3d7dfe66_uniq UNIQUE (profile_id, userimage_id);


--
-- Name: user_profile user_profile_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_profile
    ADD CONSTRAINT user_profile_pkey PRIMARY KEY (id);


--
-- Name: user_profile user_profile_user_id_8fdce8e2_uniq; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_profile
    ADD CONSTRAINT user_profile_user_id_8fdce8e2_uniq UNIQUE (user_id);


--
-- Name: user_profile user_profile_user_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_profile
    ADD CONSTRAINT user_profile_user_id_key UNIQUE (user_id);


--
-- Name: user_swipes_others user_swipes_others_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_swipes_others
    ADD CONSTRAINT user_swipes_others_pkey PRIMARY KEY (id);


--
-- Name: user_swipes_others user_swipes_others_swipes_id_profile_id_add08d18_uniq; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_swipes_others
    ADD CONSTRAINT user_swipes_others_swipes_id_profile_id_add08d18_uniq UNIQUE (swipes_id, profile_id);


--
-- Name: user_swipes user_swipes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_swipes
    ADD CONSTRAINT user_swipes_pkey PRIMARY KEY (id);


--
-- Name: user_swipes user_swipes_profile_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_swipes
    ADD CONSTRAINT user_swipes_profile_id_key UNIQUE (profile_id);


--
-- Name: user_userimage user_userimage_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_userimage
    ADD CONSTRAINT user_userimage_pkey PRIMARY KEY (id);


--
-- Name: account_emailaddress_email_03be32b2_like; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX account_emailaddress_email_03be32b2_like ON public.account_emailaddress USING btree (email varchar_pattern_ops);


--
-- Name: account_emailaddress_user_id_2c513194; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX account_emailaddress_user_id_2c513194 ON public.account_emailaddress USING btree (user_id);


--
-- Name: account_emailconfirmation_email_address_id_5b7f8c58; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX account_emailconfirmation_email_address_id_5b7f8c58 ON public.account_emailconfirmation USING btree (email_address_id);


--
-- Name: account_emailconfirmation_key_f43612bd_like; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX account_emailconfirmation_key_f43612bd_like ON public.account_emailconfirmation USING btree (key varchar_pattern_ops);


--
-- Name: api_ownerswipe_owner_id_fe2331df; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ownerswipe_owner_id_fe2331df ON public.api_ownerswipe USING btree (owner_id);


--
-- Name: api_ownerswipe_pet_id_9f443bab; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ownerswipe_pet_id_9f443bab ON public.api_ownerswipe USING btree (pet_id);


--
-- Name: api_pet_owner_id_44451362; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_pet_owner_id_44451362 ON public.api_pet USING btree (owner_id);


--
-- Name: api_pet_pet_type_id_b5732b62; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_pet_pet_type_id_b5732b62 ON public.api_pet USING btree (pet_type_id);


--
-- Name: api_pet_photo_pet_id_e714499f; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_pet_photo_pet_id_e714499f ON public.api_pet_photo USING btree (pet_id);


--
-- Name: api_pet_photo_petimage_id_fbda84b1; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_pet_photo_petimage_id_fbda84b1 ON public.api_pet_photo USING btree (petimage_id);


--
-- Name: api_pet_rescuer_id_35aac9f5; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_pet_rescuer_id_35aac9f5 ON public.api_pet USING btree (rescuer_id);


--
-- Name: api_pet_swipes_pet_id_1b31a0f2; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_pet_swipes_pet_id_1b31a0f2 ON public.api_pet_swipes USING btree (pet_id);


--
-- Name: api_pet_swipes_profile_id_9045825b; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_pet_swipes_profile_id_9045825b ON public.api_pet_swipes USING btree (profile_id);


--
-- Name: api_report_reported_by_id_409b03a7; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_report_reported_by_id_409b03a7 ON public.api_report USING btree (reported_by_id);


--
-- Name: api_report_reported_id_7a26abc1; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_report_reported_id_7a26abc1 ON public.api_report USING btree (reported_id);


--
-- Name: auth_group_name_a6ea08ec_like; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX auth_group_name_a6ea08ec_like ON public.auth_group USING btree (name varchar_pattern_ops);


--
-- Name: auth_group_permissions_group_id_b120cbf9; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX auth_group_permissions_group_id_b120cbf9 ON public.auth_group_permissions USING btree (group_id);


--
-- Name: auth_group_permissions_permission_id_84c5c92e; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX auth_group_permissions_permission_id_84c5c92e ON public.auth_group_permissions USING btree (permission_id);


--
-- Name: auth_permission_content_type_id_2f476e4b; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX auth_permission_content_type_id_2f476e4b ON public.auth_permission USING btree (content_type_id);


--
-- Name: auth_user_groups_group_id_97559544; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX auth_user_groups_group_id_97559544 ON public.auth_user_groups USING btree (group_id);


--
-- Name: auth_user_groups_user_id_6a12ed8b; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX auth_user_groups_user_id_6a12ed8b ON public.auth_user_groups USING btree (user_id);


--
-- Name: auth_user_user_permissions_permission_id_1fbb5f2c; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX auth_user_user_permissions_permission_id_1fbb5f2c ON public.auth_user_user_permissions USING btree (permission_id);


--
-- Name: auth_user_user_permissions_user_id_a95ead1b; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX auth_user_user_permissions_user_id_a95ead1b ON public.auth_user_user_permissions USING btree (user_id);


--
-- Name: auth_user_username_6821ab7c_like; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX auth_user_username_6821ab7c_like ON public.auth_user USING btree (username varchar_pattern_ops);


--
-- Name: authtoken_token_key_10f0b77e_like; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX authtoken_token_key_10f0b77e_like ON public.authtoken_token USING btree (key varchar_pattern_ops);


--
-- Name: chat_chatroom_users_chatroom_id_d110978b; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX chat_chatroom_users_chatroom_id_d110978b ON public.chat_chatroom_users USING btree (chatroom_id);


--
-- Name: chat_chatroom_users_user_id_06d44e84; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX chat_chatroom_users_user_id_06d44e84 ON public.chat_chatroom_users USING btree (user_id);


--
-- Name: chat_message_chatroom_id_15b7e6f3; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX chat_message_chatroom_id_15b7e6f3 ON public.chat_message USING btree (chatroom_id);


--
-- Name: chat_message_user_id_a47c01bb; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX chat_message_user_id_a47c01bb ON public.chat_message USING btree (user_id);


--
-- Name: coupons_coupon_user_id_869fbce6; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX coupons_coupon_user_id_869fbce6 ON public.coupons_coupon USING btree (user_id);


--
-- Name: django_admin_log_content_type_id_c4bce8eb; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX django_admin_log_content_type_id_c4bce8eb ON public.django_admin_log USING btree (content_type_id);


--
-- Name: django_admin_log_user_id_c564eba6; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX django_admin_log_user_id_c564eba6 ON public.django_admin_log USING btree (user_id);


--
-- Name: django_session_expire_date_a5c62663; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX django_session_expire_date_a5c62663 ON public.django_session USING btree (expire_date);


--
-- Name: django_session_session_key_c0390e0f_like; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX django_session_session_key_c0390e0f_like ON public.django_session USING btree (session_key varchar_pattern_ops);


--
-- Name: marketplace_category_parent_id_d956816a; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX marketplace_category_parent_id_d956816a ON public.marketplace_category USING btree (parent_id);


--
-- Name: marketplace_product_brand_id_9ae3a6e6; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX marketplace_product_brand_id_9ae3a6e6 ON public.marketplace_product USING btree (brand_id);


--
-- Name: marketplace_product_category_id_2f8b8b50; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX marketplace_product_category_id_2f8b8b50 ON public.marketplace_product USING btree (category_id);


--
-- Name: marketplace_product_seller_id_8e970131; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX marketplace_product_seller_id_8e970131 ON public.marketplace_product USING btree (seller_id);


--
-- Name: marketplace_product_weight_unit_id_016a3105; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX marketplace_product_weight_unit_id_016a3105 ON public.marketplace_product USING btree (weight_unit_id);


--
-- Name: marketplace_productimages_product_id_b083fe29; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX marketplace_productimages_product_id_b083fe29 ON public.marketplace_productimages USING btree (product_id);


--
-- Name: order_order_coupon_id_dc594905; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX order_order_coupon_id_dc594905 ON public.order_order USING btree (coupon_id);


--
-- Name: order_order_order_id_91b4f302_like; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX order_order_order_id_91b4f302_like ON public.order_order USING btree (order_id varchar_pattern_ops);


--
-- Name: order_order_seller_id_003495e4; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX order_order_seller_id_003495e4 ON public.order_order USING btree (seller_id);


--
-- Name: order_order_shipping_address_id_57e64931; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX order_order_shipping_address_id_57e64931 ON public.order_order USING btree (shipping_address_id);


--
-- Name: order_order_user_id_7cf9bc2b; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX order_order_user_id_7cf9bc2b ON public.order_order USING btree (user_id);


--
-- Name: order_orderaddress_order_id_1319f7ef; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX order_orderaddress_order_id_1319f7ef ON public.order_orderaddress USING btree (order_id);


--
-- Name: order_orderaddress_user_id_eca6a247; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX order_orderaddress_user_id_eca6a247 ON public.order_orderaddress USING btree (user_id);


--
-- Name: order_orderitem_order_id_aba34f44; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX order_orderitem_order_id_aba34f44 ON public.order_orderitem USING btree (order_id);


--
-- Name: order_orderitem_product_id_c5c6b07a; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX order_orderitem_product_id_c5c6b07a ON public.order_orderitem USING btree (product_id);


--
-- Name: order_orderitem_seller_id_653486ee; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX order_orderitem_seller_id_653486ee ON public.order_orderitem USING btree (seller_id);


--
-- Name: order_orderitem_user_id_625e0887; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX order_orderitem_user_id_625e0887 ON public.order_orderitem USING btree (user_id);


--
-- Name: payments_paymenttransaction_user_id_9cfbba6e; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX payments_paymenttransaction_user_id_9cfbba6e ON public.payments_paymenttransaction USING btree (user_id);


--
-- Name: socialaccount_socialaccount_user_id_8146e70c; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX socialaccount_socialaccount_user_id_8146e70c ON public.socialaccount_socialaccount USING btree (user_id);


--
-- Name: socialaccount_socialtoken_account_id_951f210e; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX socialaccount_socialtoken_account_id_951f210e ON public.socialaccount_socialtoken USING btree (account_id);


--
-- Name: socialaccount_socialtoken_app_id_636a42d7; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX socialaccount_socialtoken_app_id_636a42d7 ON public.socialaccount_socialtoken USING btree (app_id);


--
-- Name: user_address_user_id_64deb2c7; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX user_address_user_id_64deb2c7 ON public.user_address USING btree (user_id);


--
-- Name: user_profile_photo_profile_id_ee8bc77e; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX user_profile_photo_profile_id_ee8bc77e ON public.user_profile_photo USING btree (profile_id);


--
-- Name: user_profile_photo_userimage_id_c2b80429; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX user_profile_photo_userimage_id_c2b80429 ON public.user_profile_photo USING btree (userimage_id);


--
-- Name: user_swipes_others_profile_id_29cf6c4f; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX user_swipes_others_profile_id_29cf6c4f ON public.user_swipes_others USING btree (profile_id);


--
-- Name: user_swipes_others_swipes_id_99a38c42; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX user_swipes_others_swipes_id_99a38c42 ON public.user_swipes_others USING btree (swipes_id);


--
-- Name: account_emailaddress account_emailaddress_user_id_2c513194_fk_auth_user_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.account_emailaddress
    ADD CONSTRAINT account_emailaddress_user_id_2c513194_fk_auth_user_id FOREIGN KEY (user_id) REFERENCES public.auth_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: account_emailconfirmation account_emailconfirm_email_address_id_5b7f8c58_fk_account_e; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.account_emailconfirmation
    ADD CONSTRAINT account_emailconfirm_email_address_id_5b7f8c58_fk_account_e FOREIGN KEY (email_address_id) REFERENCES public.account_emailaddress(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: api_ownerswipe api_ownerswipe_owner_id_fe2331df_fk_user_profile_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ownerswipe
    ADD CONSTRAINT api_ownerswipe_owner_id_fe2331df_fk_user_profile_id FOREIGN KEY (owner_id) REFERENCES public.user_profile(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: api_ownerswipe api_ownerswipe_pet_id_9f443bab_fk_api_pet_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ownerswipe
    ADD CONSTRAINT api_ownerswipe_pet_id_9f443bab_fk_api_pet_id FOREIGN KEY (pet_id) REFERENCES public.api_pet(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: api_pet api_pet_owner_id_44451362_fk_auth_user_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_pet
    ADD CONSTRAINT api_pet_owner_id_44451362_fk_auth_user_id FOREIGN KEY (owner_id) REFERENCES public.auth_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: api_pet api_pet_pet_type_id_b5732b62_fk_api_pettype_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_pet
    ADD CONSTRAINT api_pet_pet_type_id_b5732b62_fk_api_pettype_id FOREIGN KEY (pet_type_id) REFERENCES public.api_pettype(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: api_pet_photo api_pet_photo_pet_id_e714499f_fk_api_pet_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_pet_photo
    ADD CONSTRAINT api_pet_photo_pet_id_e714499f_fk_api_pet_id FOREIGN KEY (pet_id) REFERENCES public.api_pet(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: api_pet_photo api_pet_photo_petimage_id_fbda84b1_fk_api_petimage_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_pet_photo
    ADD CONSTRAINT api_pet_photo_petimage_id_fbda84b1_fk_api_petimage_id FOREIGN KEY (petimage_id) REFERENCES public.api_petimage(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: api_pet api_pet_rescuer_id_35aac9f5_fk_auth_user_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_pet
    ADD CONSTRAINT api_pet_rescuer_id_35aac9f5_fk_auth_user_id FOREIGN KEY (rescuer_id) REFERENCES public.auth_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: api_pet_swipes api_pet_swipes_pet_id_1b31a0f2_fk_api_pet_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_pet_swipes
    ADD CONSTRAINT api_pet_swipes_pet_id_1b31a0f2_fk_api_pet_id FOREIGN KEY (pet_id) REFERENCES public.api_pet(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: api_pet_swipes api_pet_swipes_profile_id_9045825b_fk_user_profile_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_pet_swipes
    ADD CONSTRAINT api_pet_swipes_profile_id_9045825b_fk_user_profile_id FOREIGN KEY (profile_id) REFERENCES public.user_profile(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: api_report api_report_reported_by_id_409b03a7_fk_auth_user_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_report
    ADD CONSTRAINT api_report_reported_by_id_409b03a7_fk_auth_user_id FOREIGN KEY (reported_by_id) REFERENCES public.auth_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: api_report api_report_reported_id_7a26abc1_fk_auth_user_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_report
    ADD CONSTRAINT api_report_reported_id_7a26abc1_fk_auth_user_id FOREIGN KEY (reported_id) REFERENCES public.auth_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: auth_group_permissions auth_group_permissio_permission_id_84c5c92e_fk_auth_perm; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.auth_group_permissions
    ADD CONSTRAINT auth_group_permissio_permission_id_84c5c92e_fk_auth_perm FOREIGN KEY (permission_id) REFERENCES public.auth_permission(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: auth_group_permissions auth_group_permissions_group_id_b120cbf9_fk_auth_group_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.auth_group_permissions
    ADD CONSTRAINT auth_group_permissions_group_id_b120cbf9_fk_auth_group_id FOREIGN KEY (group_id) REFERENCES public.auth_group(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: auth_permission auth_permission_content_type_id_2f476e4b_fk_django_co; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.auth_permission
    ADD CONSTRAINT auth_permission_content_type_id_2f476e4b_fk_django_co FOREIGN KEY (content_type_id) REFERENCES public.django_content_type(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: auth_user_groups auth_user_groups_group_id_97559544_fk_auth_group_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.auth_user_groups
    ADD CONSTRAINT auth_user_groups_group_id_97559544_fk_auth_group_id FOREIGN KEY (group_id) REFERENCES public.auth_group(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: auth_user_groups auth_user_groups_user_id_6a12ed8b_fk_auth_user_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.auth_user_groups
    ADD CONSTRAINT auth_user_groups_user_id_6a12ed8b_fk_auth_user_id FOREIGN KEY (user_id) REFERENCES public.auth_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: auth_user_user_permissions auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.auth_user_user_permissions
    ADD CONSTRAINT auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm FOREIGN KEY (permission_id) REFERENCES public.auth_permission(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: auth_user_user_permissions auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.auth_user_user_permissions
    ADD CONSTRAINT auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id FOREIGN KEY (user_id) REFERENCES public.auth_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: authtoken_token authtoken_token_user_id_35299eff_fk_auth_user_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.authtoken_token
    ADD CONSTRAINT authtoken_token_user_id_35299eff_fk_auth_user_id FOREIGN KEY (user_id) REFERENCES public.auth_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: chat_chatroom_users chat_chatroom_users_chatroom_id_d110978b_fk_chat_chatroom_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.chat_chatroom_users
    ADD CONSTRAINT chat_chatroom_users_chatroom_id_d110978b_fk_chat_chatroom_id FOREIGN KEY (chatroom_id) REFERENCES public.chat_chatroom(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: chat_chatroom_users chat_chatroom_users_user_id_06d44e84_fk_auth_user_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.chat_chatroom_users
    ADD CONSTRAINT chat_chatroom_users_user_id_06d44e84_fk_auth_user_id FOREIGN KEY (user_id) REFERENCES public.auth_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: chat_message chat_message_chatroom_id_15b7e6f3_fk_chat_chatroom_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.chat_message
    ADD CONSTRAINT chat_message_chatroom_id_15b7e6f3_fk_chat_chatroom_id FOREIGN KEY (chatroom_id) REFERENCES public.chat_chatroom(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: chat_message chat_message_user_id_a47c01bb_fk_auth_user_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.chat_message
    ADD CONSTRAINT chat_message_user_id_a47c01bb_fk_auth_user_id FOREIGN KEY (user_id) REFERENCES public.auth_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: coupons_coupon coupons_coupon_user_id_869fbce6_fk_auth_user_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.coupons_coupon
    ADD CONSTRAINT coupons_coupon_user_id_869fbce6_fk_auth_user_id FOREIGN KEY (user_id) REFERENCES public.auth_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: django_admin_log django_admin_log_content_type_id_c4bce8eb_fk_django_co; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.django_admin_log
    ADD CONSTRAINT django_admin_log_content_type_id_c4bce8eb_fk_django_co FOREIGN KEY (content_type_id) REFERENCES public.django_content_type(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: django_admin_log django_admin_log_user_id_c564eba6_fk_auth_user_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.django_admin_log
    ADD CONSTRAINT django_admin_log_user_id_c564eba6_fk_auth_user_id FOREIGN KEY (user_id) REFERENCES public.auth_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: marketplace_category marketplace_category_parent_id_d956816a_fk_marketpla; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.marketplace_category
    ADD CONSTRAINT marketplace_category_parent_id_d956816a_fk_marketpla FOREIGN KEY (parent_id) REFERENCES public.marketplace_category(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: marketplace_product marketplace_product_brand_id_9ae3a6e6_fk_marketplace_brand_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.marketplace_product
    ADD CONSTRAINT marketplace_product_brand_id_9ae3a6e6_fk_marketplace_brand_id FOREIGN KEY (brand_id) REFERENCES public.marketplace_brand(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: marketplace_product marketplace_product_category_id_2f8b8b50_fk_marketpla; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.marketplace_product
    ADD CONSTRAINT marketplace_product_category_id_2f8b8b50_fk_marketpla FOREIGN KEY (category_id) REFERENCES public.marketplace_category(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: marketplace_product marketplace_product_seller_id_8e970131_fk_auth_user_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.marketplace_product
    ADD CONSTRAINT marketplace_product_seller_id_8e970131_fk_auth_user_id FOREIGN KEY (seller_id) REFERENCES public.auth_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: marketplace_product marketplace_product_weight_unit_id_016a3105_fk_marketpla; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.marketplace_product
    ADD CONSTRAINT marketplace_product_weight_unit_id_016a3105_fk_marketpla FOREIGN KEY (weight_unit_id) REFERENCES public.marketplace_weightunit(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: marketplace_productimages marketplace_producti_product_id_b083fe29_fk_marketpla; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.marketplace_productimages
    ADD CONSTRAINT marketplace_producti_product_id_b083fe29_fk_marketpla FOREIGN KEY (product_id) REFERENCES public.marketplace_product(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: order_order order_order_coupon_id_dc594905_fk_coupons_coupon_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_order
    ADD CONSTRAINT order_order_coupon_id_dc594905_fk_coupons_coupon_id FOREIGN KEY (coupon_id) REFERENCES public.coupons_coupon(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: order_order order_order_seller_id_003495e4_fk_auth_user_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_order
    ADD CONSTRAINT order_order_seller_id_003495e4_fk_auth_user_id FOREIGN KEY (seller_id) REFERENCES public.auth_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: order_order order_order_shipping_address_id_57e64931_fk_user_address_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_order
    ADD CONSTRAINT order_order_shipping_address_id_57e64931_fk_user_address_id FOREIGN KEY (shipping_address_id) REFERENCES public.user_address(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: order_order order_order_user_id_7cf9bc2b_fk_auth_user_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_order
    ADD CONSTRAINT order_order_user_id_7cf9bc2b_fk_auth_user_id FOREIGN KEY (user_id) REFERENCES public.auth_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: order_orderaddress order_orderaddress_order_id_1319f7ef_fk_order_order_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_orderaddress
    ADD CONSTRAINT order_orderaddress_order_id_1319f7ef_fk_order_order_id FOREIGN KEY (order_id) REFERENCES public.order_order(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: order_orderaddress order_orderaddress_user_id_eca6a247_fk_auth_user_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_orderaddress
    ADD CONSTRAINT order_orderaddress_user_id_eca6a247_fk_auth_user_id FOREIGN KEY (user_id) REFERENCES public.auth_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: order_orderitem order_orderitem_order_id_aba34f44_fk_order_order_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_orderitem
    ADD CONSTRAINT order_orderitem_order_id_aba34f44_fk_order_order_id FOREIGN KEY (order_id) REFERENCES public.order_order(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: order_orderitem order_orderitem_product_id_c5c6b07a_fk_marketplace_product_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_orderitem
    ADD CONSTRAINT order_orderitem_product_id_c5c6b07a_fk_marketplace_product_id FOREIGN KEY (product_id) REFERENCES public.marketplace_product(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: order_orderitem order_orderitem_seller_id_653486ee_fk_auth_user_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_orderitem
    ADD CONSTRAINT order_orderitem_seller_id_653486ee_fk_auth_user_id FOREIGN KEY (seller_id) REFERENCES public.auth_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: order_orderitem order_orderitem_user_id_625e0887_fk_auth_user_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_orderitem
    ADD CONSTRAINT order_orderitem_user_id_625e0887_fk_auth_user_id FOREIGN KEY (user_id) REFERENCES public.auth_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: payments_paymenttransaction payments_paymenttransaction_user_id_9cfbba6e_fk_auth_user_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payments_paymenttransaction
    ADD CONSTRAINT payments_paymenttransaction_user_id_9cfbba6e_fk_auth_user_id FOREIGN KEY (user_id) REFERENCES public.auth_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: socialaccount_socialtoken socialaccount_social_account_id_951f210e_fk_socialacc; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.socialaccount_socialtoken
    ADD CONSTRAINT socialaccount_social_account_id_951f210e_fk_socialacc FOREIGN KEY (account_id) REFERENCES public.socialaccount_socialaccount(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: socialaccount_socialtoken socialaccount_social_app_id_636a42d7_fk_socialacc; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.socialaccount_socialtoken
    ADD CONSTRAINT socialaccount_social_app_id_636a42d7_fk_socialacc FOREIGN KEY (app_id) REFERENCES public.socialaccount_socialapp(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: socialaccount_socialaccount socialaccount_socialaccount_user_id_8146e70c_fk_auth_user_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.socialaccount_socialaccount
    ADD CONSTRAINT socialaccount_socialaccount_user_id_8146e70c_fk_auth_user_id FOREIGN KEY (user_id) REFERENCES public.auth_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: user_address user_address_user_id_64deb2c7_fk_auth_user_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_address
    ADD CONSTRAINT user_address_user_id_64deb2c7_fk_auth_user_id FOREIGN KEY (user_id) REFERENCES public.auth_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: user_profile_photo user_profile_photo_profile_id_ee8bc77e_fk_user_profile_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_profile_photo
    ADD CONSTRAINT user_profile_photo_profile_id_ee8bc77e_fk_user_profile_id FOREIGN KEY (profile_id) REFERENCES public.user_profile(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: user_profile_photo user_profile_photo_userimage_id_c2b80429_fk_user_userimage_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_profile_photo
    ADD CONSTRAINT user_profile_photo_userimage_id_c2b80429_fk_user_userimage_id FOREIGN KEY (userimage_id) REFERENCES public.user_userimage(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: user_profile user_profile_user_id_8fdce8e2_fk_auth_user_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_profile
    ADD CONSTRAINT user_profile_user_id_8fdce8e2_fk_auth_user_id FOREIGN KEY (user_id) REFERENCES public.auth_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: user_swipes_others user_swipes_others_profile_id_29cf6c4f_fk_user_profile_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_swipes_others
    ADD CONSTRAINT user_swipes_others_profile_id_29cf6c4f_fk_user_profile_id FOREIGN KEY (profile_id) REFERENCES public.user_profile(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: user_swipes_others user_swipes_others_swipes_id_99a38c42_fk_user_swipes_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_swipes_others
    ADD CONSTRAINT user_swipes_others_swipes_id_99a38c42_fk_user_swipes_id FOREIGN KEY (swipes_id) REFERENCES public.user_swipes(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: user_swipes user_swipes_profile_id_575a050d_fk_user_profile_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_swipes
    ADD CONSTRAINT user_swipes_profile_id_575a050d_fk_user_profile_id FOREIGN KEY (profile_id) REFERENCES public.user_profile(id) DEFERRABLE INITIALLY DEFERRED;


--
-- PostgreSQL database dump complete
--

--
-- PostgreSQL database cluster dump complete
--

