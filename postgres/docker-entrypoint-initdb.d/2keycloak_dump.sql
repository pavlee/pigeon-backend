--
-- PostgreSQL database dump
--

-- Dumped from database version 13.0
-- Dumped by pg_dump version 13.0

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

\connect keycloak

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
-- Name: admin_event_entity; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.admin_event_entity (
    id character varying(36) NOT NULL,
    admin_event_time bigint,
    realm_id character varying(255),
    operation_type character varying(255),
    auth_realm_id character varying(255),
    auth_client_id character varying(255),
    auth_user_id character varying(255),
    ip_address character varying(255),
    resource_path character varying(2550),
    representation text,
    error character varying(255),
    resource_type character varying(64)
);


ALTER TABLE public.admin_event_entity OWNER TO keycloak;

--
-- Name: associated_policy; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.associated_policy (
    policy_id character varying(36) NOT NULL,
    associated_policy_id character varying(36) NOT NULL
);


ALTER TABLE public.associated_policy OWNER TO keycloak;

--
-- Name: authentication_execution; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.authentication_execution (
    id character varying(36) NOT NULL,
    alias character varying(255),
    authenticator character varying(36),
    realm_id character varying(36),
    flow_id character varying(36),
    requirement integer,
    priority integer,
    authenticator_flow boolean DEFAULT false NOT NULL,
    auth_flow_id character varying(36),
    auth_config character varying(36)
);


ALTER TABLE public.authentication_execution OWNER TO keycloak;

--
-- Name: authentication_flow; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.authentication_flow (
    id character varying(36) NOT NULL,
    alias character varying(255),
    description character varying(255),
    realm_id character varying(36),
    provider_id character varying(36) DEFAULT 'basic-flow'::character varying NOT NULL,
    top_level boolean DEFAULT false NOT NULL,
    built_in boolean DEFAULT false NOT NULL
);


ALTER TABLE public.authentication_flow OWNER TO keycloak;

--
-- Name: authenticator_config; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.authenticator_config (
    id character varying(36) NOT NULL,
    alias character varying(255),
    realm_id character varying(36)
);


ALTER TABLE public.authenticator_config OWNER TO keycloak;

--
-- Name: authenticator_config_entry; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.authenticator_config_entry (
    authenticator_id character varying(36) NOT NULL,
    value text,
    name character varying(255) NOT NULL
);


ALTER TABLE public.authenticator_config_entry OWNER TO keycloak;

--
-- Name: broker_link; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.broker_link (
    identity_provider character varying(255) NOT NULL,
    storage_provider_id character varying(255),
    realm_id character varying(36) NOT NULL,
    broker_user_id character varying(255),
    broker_username character varying(255),
    token text,
    user_id character varying(255) NOT NULL
);


ALTER TABLE public.broker_link OWNER TO keycloak;

--
-- Name: client; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.client (
    id character varying(36) NOT NULL,
    enabled boolean DEFAULT false NOT NULL,
    full_scope_allowed boolean DEFAULT false NOT NULL,
    client_id character varying(255),
    not_before integer,
    public_client boolean DEFAULT false NOT NULL,
    secret character varying(255),
    base_url character varying(255),
    bearer_only boolean DEFAULT false NOT NULL,
    management_url character varying(255),
    surrogate_auth_required boolean DEFAULT false NOT NULL,
    realm_id character varying(36),
    protocol character varying(255),
    node_rereg_timeout integer DEFAULT 0,
    frontchannel_logout boolean DEFAULT false NOT NULL,
    consent_required boolean DEFAULT false NOT NULL,
    name character varying(255),
    service_accounts_enabled boolean DEFAULT false NOT NULL,
    client_authenticator_type character varying(255),
    root_url character varying(255),
    description character varying(255),
    registration_token character varying(255),
    standard_flow_enabled boolean DEFAULT true NOT NULL,
    implicit_flow_enabled boolean DEFAULT false NOT NULL,
    direct_access_grants_enabled boolean DEFAULT false NOT NULL,
    always_display_in_console boolean DEFAULT false NOT NULL
);


ALTER TABLE public.client OWNER TO keycloak;

--
-- Name: client_attributes; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.client_attributes (
    client_id character varying(36) NOT NULL,
    value character varying(4000),
    name character varying(255) NOT NULL
);


ALTER TABLE public.client_attributes OWNER TO keycloak;

--
-- Name: client_auth_flow_bindings; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.client_auth_flow_bindings (
    client_id character varying(36) NOT NULL,
    flow_id character varying(36),
    binding_name character varying(255) NOT NULL
);


ALTER TABLE public.client_auth_flow_bindings OWNER TO keycloak;

--
-- Name: client_default_roles; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.client_default_roles (
    client_id character varying(36) NOT NULL,
    role_id character varying(36) NOT NULL
);


ALTER TABLE public.client_default_roles OWNER TO keycloak;

--
-- Name: client_initial_access; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.client_initial_access (
    id character varying(36) NOT NULL,
    realm_id character varying(36) NOT NULL,
    "timestamp" integer,
    expiration integer,
    count integer,
    remaining_count integer
);


ALTER TABLE public.client_initial_access OWNER TO keycloak;

--
-- Name: client_node_registrations; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.client_node_registrations (
    client_id character varying(36) NOT NULL,
    value integer,
    name character varying(255) NOT NULL
);


ALTER TABLE public.client_node_registrations OWNER TO keycloak;

--
-- Name: client_scope; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.client_scope (
    id character varying(36) NOT NULL,
    name character varying(255),
    realm_id character varying(36),
    description character varying(255),
    protocol character varying(255)
);


ALTER TABLE public.client_scope OWNER TO keycloak;

--
-- Name: client_scope_attributes; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.client_scope_attributes (
    scope_id character varying(36) NOT NULL,
    value character varying(2048),
    name character varying(255) NOT NULL
);


ALTER TABLE public.client_scope_attributes OWNER TO keycloak;

--
-- Name: client_scope_client; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.client_scope_client (
    client_id character varying(36) NOT NULL,
    scope_id character varying(36) NOT NULL,
    default_scope boolean DEFAULT false NOT NULL
);


ALTER TABLE public.client_scope_client OWNER TO keycloak;

--
-- Name: client_scope_role_mapping; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.client_scope_role_mapping (
    scope_id character varying(36) NOT NULL,
    role_id character varying(36) NOT NULL
);


ALTER TABLE public.client_scope_role_mapping OWNER TO keycloak;

--
-- Name: client_session; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.client_session (
    id character varying(36) NOT NULL,
    client_id character varying(36),
    redirect_uri character varying(255),
    state character varying(255),
    "timestamp" integer,
    session_id character varying(36),
    auth_method character varying(255),
    realm_id character varying(255),
    auth_user_id character varying(36),
    current_action character varying(36)
);


ALTER TABLE public.client_session OWNER TO keycloak;

--
-- Name: client_session_auth_status; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.client_session_auth_status (
    authenticator character varying(36) NOT NULL,
    status integer,
    client_session character varying(36) NOT NULL
);


ALTER TABLE public.client_session_auth_status OWNER TO keycloak;

--
-- Name: client_session_note; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.client_session_note (
    name character varying(255) NOT NULL,
    value character varying(255),
    client_session character varying(36) NOT NULL
);


ALTER TABLE public.client_session_note OWNER TO keycloak;

--
-- Name: client_session_prot_mapper; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.client_session_prot_mapper (
    protocol_mapper_id character varying(36) NOT NULL,
    client_session character varying(36) NOT NULL
);


ALTER TABLE public.client_session_prot_mapper OWNER TO keycloak;

--
-- Name: client_session_role; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.client_session_role (
    role_id character varying(255) NOT NULL,
    client_session character varying(36) NOT NULL
);


ALTER TABLE public.client_session_role OWNER TO keycloak;

--
-- Name: client_user_session_note; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.client_user_session_note (
    name character varying(255) NOT NULL,
    value character varying(2048),
    client_session character varying(36) NOT NULL
);


ALTER TABLE public.client_user_session_note OWNER TO keycloak;

--
-- Name: component; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.component (
    id character varying(36) NOT NULL,
    name character varying(255),
    parent_id character varying(36),
    provider_id character varying(36),
    provider_type character varying(255),
    realm_id character varying(36),
    sub_type character varying(255)
);


ALTER TABLE public.component OWNER TO keycloak;

--
-- Name: component_config; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.component_config (
    id character varying(36) NOT NULL,
    component_id character varying(36) NOT NULL,
    name character varying(255) NOT NULL,
    value character varying(4000)
);


ALTER TABLE public.component_config OWNER TO keycloak;

--
-- Name: composite_role; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.composite_role (
    composite character varying(36) NOT NULL,
    child_role character varying(36) NOT NULL
);


ALTER TABLE public.composite_role OWNER TO keycloak;

--
-- Name: credential; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.credential (
    id character varying(36) NOT NULL,
    salt bytea,
    type character varying(255),
    user_id character varying(36),
    created_date bigint,
    user_label character varying(255),
    secret_data text,
    credential_data text,
    priority integer
);


ALTER TABLE public.credential OWNER TO keycloak;

--
-- Name: databasechangelog; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.databasechangelog (
    id character varying(255) NOT NULL,
    author character varying(255) NOT NULL,
    filename character varying(255) NOT NULL,
    dateexecuted timestamp without time zone NOT NULL,
    orderexecuted integer NOT NULL,
    exectype character varying(10) NOT NULL,
    md5sum character varying(35),
    description character varying(255),
    comments character varying(255),
    tag character varying(255),
    liquibase character varying(20),
    contexts character varying(255),
    labels character varying(255),
    deployment_id character varying(10)
);


ALTER TABLE public.databasechangelog OWNER TO keycloak;

--
-- Name: databasechangeloglock; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.databasechangeloglock (
    id integer NOT NULL,
    locked boolean NOT NULL,
    lockgranted timestamp without time zone,
    lockedby character varying(255)
);


ALTER TABLE public.databasechangeloglock OWNER TO keycloak;

--
-- Name: default_client_scope; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.default_client_scope (
    realm_id character varying(36) NOT NULL,
    scope_id character varying(36) NOT NULL,
    default_scope boolean DEFAULT false NOT NULL
);


ALTER TABLE public.default_client_scope OWNER TO keycloak;

--
-- Name: event_entity; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.event_entity (
    id character varying(36) NOT NULL,
    client_id character varying(255),
    details_json character varying(2550),
    error character varying(255),
    ip_address character varying(255),
    realm_id character varying(255),
    session_id character varying(255),
    event_time bigint,
    type character varying(255),
    user_id character varying(255)
);


ALTER TABLE public.event_entity OWNER TO keycloak;

--
-- Name: fed_user_attribute; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.fed_user_attribute (
    id character varying(36) NOT NULL,
    name character varying(255) NOT NULL,
    user_id character varying(255) NOT NULL,
    realm_id character varying(36) NOT NULL,
    storage_provider_id character varying(36),
    value character varying(2024)
);


ALTER TABLE public.fed_user_attribute OWNER TO keycloak;

--
-- Name: fed_user_consent; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.fed_user_consent (
    id character varying(36) NOT NULL,
    client_id character varying(255),
    user_id character varying(255) NOT NULL,
    realm_id character varying(36) NOT NULL,
    storage_provider_id character varying(36),
    created_date bigint,
    last_updated_date bigint,
    client_storage_provider character varying(36),
    external_client_id character varying(255)
);


ALTER TABLE public.fed_user_consent OWNER TO keycloak;

--
-- Name: fed_user_consent_cl_scope; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.fed_user_consent_cl_scope (
    user_consent_id character varying(36) NOT NULL,
    scope_id character varying(36) NOT NULL
);


ALTER TABLE public.fed_user_consent_cl_scope OWNER TO keycloak;

--
-- Name: fed_user_credential; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.fed_user_credential (
    id character varying(36) NOT NULL,
    salt bytea,
    type character varying(255),
    created_date bigint,
    user_id character varying(255) NOT NULL,
    realm_id character varying(36) NOT NULL,
    storage_provider_id character varying(36),
    user_label character varying(255),
    secret_data text,
    credential_data text,
    priority integer
);


ALTER TABLE public.fed_user_credential OWNER TO keycloak;

--
-- Name: fed_user_group_membership; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.fed_user_group_membership (
    group_id character varying(36) NOT NULL,
    user_id character varying(255) NOT NULL,
    realm_id character varying(36) NOT NULL,
    storage_provider_id character varying(36)
);


ALTER TABLE public.fed_user_group_membership OWNER TO keycloak;

--
-- Name: fed_user_required_action; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.fed_user_required_action (
    required_action character varying(255) DEFAULT ' '::character varying NOT NULL,
    user_id character varying(255) NOT NULL,
    realm_id character varying(36) NOT NULL,
    storage_provider_id character varying(36)
);


ALTER TABLE public.fed_user_required_action OWNER TO keycloak;

--
-- Name: fed_user_role_mapping; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.fed_user_role_mapping (
    role_id character varying(36) NOT NULL,
    user_id character varying(255) NOT NULL,
    realm_id character varying(36) NOT NULL,
    storage_provider_id character varying(36)
);


ALTER TABLE public.fed_user_role_mapping OWNER TO keycloak;

--
-- Name: federated_identity; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.federated_identity (
    identity_provider character varying(255) NOT NULL,
    realm_id character varying(36),
    federated_user_id character varying(255),
    federated_username character varying(255),
    token text,
    user_id character varying(36) NOT NULL
);


ALTER TABLE public.federated_identity OWNER TO keycloak;

--
-- Name: federated_user; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.federated_user (
    id character varying(255) NOT NULL,
    storage_provider_id character varying(255),
    realm_id character varying(36) NOT NULL
);


ALTER TABLE public.federated_user OWNER TO keycloak;

--
-- Name: group_attribute; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.group_attribute (
    id character varying(36) DEFAULT 'sybase-needs-something-here'::character varying NOT NULL,
    name character varying(255) NOT NULL,
    value character varying(255),
    group_id character varying(36) NOT NULL
);


ALTER TABLE public.group_attribute OWNER TO keycloak;

--
-- Name: group_role_mapping; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.group_role_mapping (
    role_id character varying(36) NOT NULL,
    group_id character varying(36) NOT NULL
);


ALTER TABLE public.group_role_mapping OWNER TO keycloak;

--
-- Name: identity_provider; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.identity_provider (
    internal_id character varying(36) NOT NULL,
    enabled boolean DEFAULT false NOT NULL,
    provider_alias character varying(255),
    provider_id character varying(255),
    store_token boolean DEFAULT false NOT NULL,
    authenticate_by_default boolean DEFAULT false NOT NULL,
    realm_id character varying(36),
    add_token_role boolean DEFAULT true NOT NULL,
    trust_email boolean DEFAULT false NOT NULL,
    first_broker_login_flow_id character varying(36),
    post_broker_login_flow_id character varying(36),
    provider_display_name character varying(255),
    link_only boolean DEFAULT false NOT NULL
);


ALTER TABLE public.identity_provider OWNER TO keycloak;

--
-- Name: identity_provider_config; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.identity_provider_config (
    identity_provider_id character varying(36) NOT NULL,
    value text,
    name character varying(255) NOT NULL
);


ALTER TABLE public.identity_provider_config OWNER TO keycloak;

--
-- Name: identity_provider_mapper; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.identity_provider_mapper (
    id character varying(36) NOT NULL,
    name character varying(255) NOT NULL,
    idp_alias character varying(255) NOT NULL,
    idp_mapper_name character varying(255) NOT NULL,
    realm_id character varying(36) NOT NULL
);


ALTER TABLE public.identity_provider_mapper OWNER TO keycloak;

--
-- Name: idp_mapper_config; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.idp_mapper_config (
    idp_mapper_id character varying(36) NOT NULL,
    value text,
    name character varying(255) NOT NULL
);


ALTER TABLE public.idp_mapper_config OWNER TO keycloak;

--
-- Name: keycloak_group; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.keycloak_group (
    id character varying(36) NOT NULL,
    name character varying(255),
    parent_group character varying(36) NOT NULL,
    realm_id character varying(36)
);


ALTER TABLE public.keycloak_group OWNER TO keycloak;

--
-- Name: keycloak_role; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.keycloak_role (
    id character varying(36) NOT NULL,
    client_realm_constraint character varying(255),
    client_role boolean DEFAULT false NOT NULL,
    description character varying(255),
    name character varying(255),
    realm_id character varying(255),
    client character varying(36),
    realm character varying(36)
);


ALTER TABLE public.keycloak_role OWNER TO keycloak;

--
-- Name: migration_model; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.migration_model (
    id character varying(36) NOT NULL,
    version character varying(36),
    update_time bigint DEFAULT 0 NOT NULL
);


ALTER TABLE public.migration_model OWNER TO keycloak;

--
-- Name: offline_client_session; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.offline_client_session (
    user_session_id character varying(36) NOT NULL,
    client_id character varying(255) NOT NULL,
    offline_flag character varying(4) NOT NULL,
    "timestamp" integer,
    data text,
    client_storage_provider character varying(36) DEFAULT 'local'::character varying NOT NULL,
    external_client_id character varying(255) DEFAULT 'local'::character varying NOT NULL
);


ALTER TABLE public.offline_client_session OWNER TO keycloak;

--
-- Name: offline_user_session; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.offline_user_session (
    user_session_id character varying(36) NOT NULL,
    user_id character varying(255) NOT NULL,
    realm_id character varying(36) NOT NULL,
    created_on integer NOT NULL,
    offline_flag character varying(4) NOT NULL,
    data text,
    last_session_refresh integer DEFAULT 0 NOT NULL
);


ALTER TABLE public.offline_user_session OWNER TO keycloak;

--
-- Name: policy_config; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.policy_config (
    policy_id character varying(36) NOT NULL,
    name character varying(255) NOT NULL,
    value text
);


ALTER TABLE public.policy_config OWNER TO keycloak;

--
-- Name: protocol_mapper; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.protocol_mapper (
    id character varying(36) NOT NULL,
    name character varying(255) NOT NULL,
    protocol character varying(255) NOT NULL,
    protocol_mapper_name character varying(255) NOT NULL,
    client_id character varying(36),
    client_scope_id character varying(36)
);


ALTER TABLE public.protocol_mapper OWNER TO keycloak;

--
-- Name: protocol_mapper_config; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.protocol_mapper_config (
    protocol_mapper_id character varying(36) NOT NULL,
    value text,
    name character varying(255) NOT NULL
);


ALTER TABLE public.protocol_mapper_config OWNER TO keycloak;

--
-- Name: realm; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.realm (
    id character varying(36) NOT NULL,
    access_code_lifespan integer,
    user_action_lifespan integer,
    access_token_lifespan integer,
    account_theme character varying(255),
    admin_theme character varying(255),
    email_theme character varying(255),
    enabled boolean DEFAULT false NOT NULL,
    events_enabled boolean DEFAULT false NOT NULL,
    events_expiration bigint,
    login_theme character varying(255),
    name character varying(255),
    not_before integer,
    password_policy character varying(2550),
    registration_allowed boolean DEFAULT false NOT NULL,
    remember_me boolean DEFAULT false NOT NULL,
    reset_password_allowed boolean DEFAULT false NOT NULL,
    social boolean DEFAULT false NOT NULL,
    ssl_required character varying(255),
    sso_idle_timeout integer,
    sso_max_lifespan integer,
    update_profile_on_soc_login boolean DEFAULT false NOT NULL,
    verify_email boolean DEFAULT false NOT NULL,
    master_admin_client character varying(36),
    login_lifespan integer,
    internationalization_enabled boolean DEFAULT false NOT NULL,
    default_locale character varying(255),
    reg_email_as_username boolean DEFAULT false NOT NULL,
    admin_events_enabled boolean DEFAULT false NOT NULL,
    admin_events_details_enabled boolean DEFAULT false NOT NULL,
    edit_username_allowed boolean DEFAULT false NOT NULL,
    otp_policy_counter integer DEFAULT 0,
    otp_policy_window integer DEFAULT 1,
    otp_policy_period integer DEFAULT 30,
    otp_policy_digits integer DEFAULT 6,
    otp_policy_alg character varying(36) DEFAULT 'HmacSHA1'::character varying,
    otp_policy_type character varying(36) DEFAULT 'totp'::character varying,
    browser_flow character varying(36),
    registration_flow character varying(36),
    direct_grant_flow character varying(36),
    reset_credentials_flow character varying(36),
    client_auth_flow character varying(36),
    offline_session_idle_timeout integer DEFAULT 0,
    revoke_refresh_token boolean DEFAULT false NOT NULL,
    access_token_life_implicit integer DEFAULT 0,
    login_with_email_allowed boolean DEFAULT true NOT NULL,
    duplicate_emails_allowed boolean DEFAULT false NOT NULL,
    docker_auth_flow character varying(36),
    refresh_token_max_reuse integer DEFAULT 0,
    allow_user_managed_access boolean DEFAULT false NOT NULL,
    sso_max_lifespan_remember_me integer DEFAULT 0 NOT NULL,
    sso_idle_timeout_remember_me integer DEFAULT 0 NOT NULL
);


ALTER TABLE public.realm OWNER TO keycloak;

--
-- Name: realm_attribute; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.realm_attribute (
    name character varying(255) NOT NULL,
    value character varying(255),
    realm_id character varying(36) NOT NULL
);


ALTER TABLE public.realm_attribute OWNER TO keycloak;

--
-- Name: realm_default_groups; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.realm_default_groups (
    realm_id character varying(36) NOT NULL,
    group_id character varying(36) NOT NULL
);


ALTER TABLE public.realm_default_groups OWNER TO keycloak;

--
-- Name: realm_default_roles; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.realm_default_roles (
    realm_id character varying(36) NOT NULL,
    role_id character varying(36) NOT NULL
);


ALTER TABLE public.realm_default_roles OWNER TO keycloak;

--
-- Name: realm_enabled_event_types; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.realm_enabled_event_types (
    realm_id character varying(36) NOT NULL,
    value character varying(255) NOT NULL
);


ALTER TABLE public.realm_enabled_event_types OWNER TO keycloak;

--
-- Name: realm_events_listeners; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.realm_events_listeners (
    realm_id character varying(36) NOT NULL,
    value character varying(255) NOT NULL
);


ALTER TABLE public.realm_events_listeners OWNER TO keycloak;

--
-- Name: realm_required_credential; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.realm_required_credential (
    type character varying(255) NOT NULL,
    form_label character varying(255),
    input boolean DEFAULT false NOT NULL,
    secret boolean DEFAULT false NOT NULL,
    realm_id character varying(36) NOT NULL
);


ALTER TABLE public.realm_required_credential OWNER TO keycloak;

--
-- Name: realm_smtp_config; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.realm_smtp_config (
    realm_id character varying(36) NOT NULL,
    value character varying(255),
    name character varying(255) NOT NULL
);


ALTER TABLE public.realm_smtp_config OWNER TO keycloak;

--
-- Name: realm_supported_locales; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.realm_supported_locales (
    realm_id character varying(36) NOT NULL,
    value character varying(255) NOT NULL
);


ALTER TABLE public.realm_supported_locales OWNER TO keycloak;

--
-- Name: redirect_uris; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.redirect_uris (
    client_id character varying(36) NOT NULL,
    value character varying(255) NOT NULL
);


ALTER TABLE public.redirect_uris OWNER TO keycloak;

--
-- Name: required_action_config; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.required_action_config (
    required_action_id character varying(36) NOT NULL,
    value text,
    name character varying(255) NOT NULL
);


ALTER TABLE public.required_action_config OWNER TO keycloak;

--
-- Name: required_action_provider; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.required_action_provider (
    id character varying(36) NOT NULL,
    alias character varying(255),
    name character varying(255),
    realm_id character varying(36),
    enabled boolean DEFAULT false NOT NULL,
    default_action boolean DEFAULT false NOT NULL,
    provider_id character varying(255),
    priority integer
);


ALTER TABLE public.required_action_provider OWNER TO keycloak;

--
-- Name: resource_attribute; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.resource_attribute (
    id character varying(36) DEFAULT 'sybase-needs-something-here'::character varying NOT NULL,
    name character varying(255) NOT NULL,
    value character varying(255),
    resource_id character varying(36) NOT NULL
);


ALTER TABLE public.resource_attribute OWNER TO keycloak;

--
-- Name: resource_policy; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.resource_policy (
    resource_id character varying(36) NOT NULL,
    policy_id character varying(36) NOT NULL
);


ALTER TABLE public.resource_policy OWNER TO keycloak;

--
-- Name: resource_scope; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.resource_scope (
    resource_id character varying(36) NOT NULL,
    scope_id character varying(36) NOT NULL
);


ALTER TABLE public.resource_scope OWNER TO keycloak;

--
-- Name: resource_server; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.resource_server (
    id character varying(36) NOT NULL,
    allow_rs_remote_mgmt boolean DEFAULT false NOT NULL,
    policy_enforce_mode character varying(15) NOT NULL,
    decision_strategy smallint DEFAULT 1 NOT NULL
);


ALTER TABLE public.resource_server OWNER TO keycloak;

--
-- Name: resource_server_perm_ticket; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.resource_server_perm_ticket (
    id character varying(36) NOT NULL,
    owner character varying(255) NOT NULL,
    requester character varying(255) NOT NULL,
    created_timestamp bigint NOT NULL,
    granted_timestamp bigint,
    resource_id character varying(36) NOT NULL,
    scope_id character varying(36),
    resource_server_id character varying(36) NOT NULL,
    policy_id character varying(36)
);


ALTER TABLE public.resource_server_perm_ticket OWNER TO keycloak;

--
-- Name: resource_server_policy; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.resource_server_policy (
    id character varying(36) NOT NULL,
    name character varying(255) NOT NULL,
    description character varying(255),
    type character varying(255) NOT NULL,
    decision_strategy character varying(20),
    logic character varying(20),
    resource_server_id character varying(36) NOT NULL,
    owner character varying(255)
);


ALTER TABLE public.resource_server_policy OWNER TO keycloak;

--
-- Name: resource_server_resource; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.resource_server_resource (
    id character varying(36) NOT NULL,
    name character varying(255) NOT NULL,
    type character varying(255),
    icon_uri character varying(255),
    owner character varying(255) NOT NULL,
    resource_server_id character varying(36) NOT NULL,
    owner_managed_access boolean DEFAULT false NOT NULL,
    display_name character varying(255)
);


ALTER TABLE public.resource_server_resource OWNER TO keycloak;

--
-- Name: resource_server_scope; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.resource_server_scope (
    id character varying(36) NOT NULL,
    name character varying(255) NOT NULL,
    icon_uri character varying(255),
    resource_server_id character varying(36) NOT NULL,
    display_name character varying(255)
);


ALTER TABLE public.resource_server_scope OWNER TO keycloak;

--
-- Name: resource_uris; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.resource_uris (
    resource_id character varying(36) NOT NULL,
    value character varying(255) NOT NULL
);


ALTER TABLE public.resource_uris OWNER TO keycloak;

--
-- Name: role_attribute; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.role_attribute (
    id character varying(36) NOT NULL,
    role_id character varying(36) NOT NULL,
    name character varying(255) NOT NULL,
    value character varying(255)
);


ALTER TABLE public.role_attribute OWNER TO keycloak;

--
-- Name: scope_mapping; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.scope_mapping (
    client_id character varying(36) NOT NULL,
    role_id character varying(36) NOT NULL
);


ALTER TABLE public.scope_mapping OWNER TO keycloak;

--
-- Name: scope_policy; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.scope_policy (
    scope_id character varying(36) NOT NULL,
    policy_id character varying(36) NOT NULL
);


ALTER TABLE public.scope_policy OWNER TO keycloak;

--
-- Name: user_attribute; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.user_attribute (
    name character varying(255) NOT NULL,
    value character varying(255),
    user_id character varying(36) NOT NULL,
    id character varying(36) DEFAULT 'sybase-needs-something-here'::character varying NOT NULL
);


ALTER TABLE public.user_attribute OWNER TO keycloak;

--
-- Name: user_consent; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.user_consent (
    id character varying(36) NOT NULL,
    client_id character varying(255),
    user_id character varying(36) NOT NULL,
    created_date bigint,
    last_updated_date bigint,
    client_storage_provider character varying(36),
    external_client_id character varying(255)
);


ALTER TABLE public.user_consent OWNER TO keycloak;

--
-- Name: user_consent_client_scope; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.user_consent_client_scope (
    user_consent_id character varying(36) NOT NULL,
    scope_id character varying(36) NOT NULL
);


ALTER TABLE public.user_consent_client_scope OWNER TO keycloak;

--
-- Name: user_entity; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.user_entity (
    id character varying(36) NOT NULL,
    email character varying(255),
    email_constraint character varying(255),
    email_verified boolean DEFAULT false NOT NULL,
    enabled boolean DEFAULT false NOT NULL,
    federation_link character varying(255),
    first_name character varying(255),
    last_name character varying(255),
    realm_id character varying(255),
    username character varying(255),
    created_timestamp bigint,
    service_account_client_link character varying(255),
    not_before integer DEFAULT 0 NOT NULL
);


ALTER TABLE public.user_entity OWNER TO keycloak;

--
-- Name: user_federation_config; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.user_federation_config (
    user_federation_provider_id character varying(36) NOT NULL,
    value character varying(255),
    name character varying(255) NOT NULL
);


ALTER TABLE public.user_federation_config OWNER TO keycloak;

--
-- Name: user_federation_mapper; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.user_federation_mapper (
    id character varying(36) NOT NULL,
    name character varying(255) NOT NULL,
    federation_provider_id character varying(36) NOT NULL,
    federation_mapper_type character varying(255) NOT NULL,
    realm_id character varying(36) NOT NULL
);


ALTER TABLE public.user_federation_mapper OWNER TO keycloak;

--
-- Name: user_federation_mapper_config; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.user_federation_mapper_config (
    user_federation_mapper_id character varying(36) NOT NULL,
    value character varying(255),
    name character varying(255) NOT NULL
);


ALTER TABLE public.user_federation_mapper_config OWNER TO keycloak;

--
-- Name: user_federation_provider; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.user_federation_provider (
    id character varying(36) NOT NULL,
    changed_sync_period integer,
    display_name character varying(255),
    full_sync_period integer,
    last_sync integer,
    priority integer,
    provider_name character varying(255),
    realm_id character varying(36)
);


ALTER TABLE public.user_federation_provider OWNER TO keycloak;

--
-- Name: user_group_membership; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.user_group_membership (
    group_id character varying(36) NOT NULL,
    user_id character varying(36) NOT NULL
);


ALTER TABLE public.user_group_membership OWNER TO keycloak;

--
-- Name: user_required_action; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.user_required_action (
    user_id character varying(36) NOT NULL,
    required_action character varying(255) DEFAULT ' '::character varying NOT NULL
);


ALTER TABLE public.user_required_action OWNER TO keycloak;

--
-- Name: user_role_mapping; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.user_role_mapping (
    role_id character varying(255) NOT NULL,
    user_id character varying(36) NOT NULL
);


ALTER TABLE public.user_role_mapping OWNER TO keycloak;

--
-- Name: user_session; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.user_session (
    id character varying(36) NOT NULL,
    auth_method character varying(255),
    ip_address character varying(255),
    last_session_refresh integer,
    login_username character varying(255),
    realm_id character varying(255),
    remember_me boolean DEFAULT false NOT NULL,
    started integer,
    user_id character varying(255),
    user_session_state integer,
    broker_session_id character varying(255),
    broker_user_id character varying(255)
);


ALTER TABLE public.user_session OWNER TO keycloak;

--
-- Name: user_session_note; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.user_session_note (
    user_session character varying(36) NOT NULL,
    name character varying(255) NOT NULL,
    value character varying(2048)
);


ALTER TABLE public.user_session_note OWNER TO keycloak;

--
-- Name: username_login_failure; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.username_login_failure (
    realm_id character varying(36) NOT NULL,
    username character varying(255) NOT NULL,
    failed_login_not_before integer,
    last_failure bigint,
    last_ip_failure character varying(255),
    num_failures integer
);


ALTER TABLE public.username_login_failure OWNER TO keycloak;

--
-- Name: web_origins; Type: TABLE; Schema: public; Owner: keycloak
--

CREATE TABLE public.web_origins (
    client_id character varying(36) NOT NULL,
    value character varying(255) NOT NULL
);


ALTER TABLE public.web_origins OWNER TO keycloak;

--
-- Data for Name: admin_event_entity; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: associated_policy; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: authentication_execution; Type: TABLE DATA; Schema: public; Owner: keycloak
--

INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('92ac9ba4-7a96-4f7e-bd5f-68d1fb2bb4b9', NULL, 'auth-cookie', 'master', '9592e6e8-6b35-493d-a331-087116f0f669', 2, 10, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('d9ca3755-7d9e-40c3-b986-dbb64afced38', NULL, 'auth-spnego', 'master', '9592e6e8-6b35-493d-a331-087116f0f669', 3, 20, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('77b79a35-9803-4cd5-bea6-9dc7c5c78953', NULL, 'identity-provider-redirector', 'master', '9592e6e8-6b35-493d-a331-087116f0f669', 2, 25, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('bfcb5ca5-7b00-4756-9a1b-727832afdd9f', NULL, NULL, 'master', '9592e6e8-6b35-493d-a331-087116f0f669', 2, 30, true, '975ca291-db98-447a-87da-7c34311169fe', NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('6ee8f27b-e650-45fa-ac9d-ed312f7be055', NULL, 'auth-username-password-form', 'master', '975ca291-db98-447a-87da-7c34311169fe', 0, 10, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('60d2581a-047b-4a2c-a9dc-03e75b6d3e9d', NULL, NULL, 'master', '975ca291-db98-447a-87da-7c34311169fe', 1, 20, true, 'e41f423c-e914-473e-adb5-9f476f7f1fe0', NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('3e85f207-dec0-4a6e-a9c3-69ce4722c54b', NULL, 'conditional-user-configured', 'master', 'e41f423c-e914-473e-adb5-9f476f7f1fe0', 0, 10, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('2e3de94e-4950-4dc3-a15e-403ab800337c', NULL, 'auth-otp-form', 'master', 'e41f423c-e914-473e-adb5-9f476f7f1fe0', 0, 20, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('2218889b-f45a-4e78-8013-0c8d2ec24bec', NULL, 'direct-grant-validate-username', 'master', '0004b595-d10e-4b06-b11d-5a55af79dd63', 0, 10, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('2212af30-012e-45c0-bc55-4eae5f1c4b27', NULL, 'direct-grant-validate-password', 'master', '0004b595-d10e-4b06-b11d-5a55af79dd63', 0, 20, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('b2cfa27a-1a8d-4b97-bbe3-18912209dd4d', NULL, NULL, 'master', '0004b595-d10e-4b06-b11d-5a55af79dd63', 1, 30, true, 'eae7f5f3-a7f4-43b5-9ae5-a6e67ae1e0ca', NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('5eac72a6-851e-4e0c-9a1d-3d3728cfab05', NULL, 'conditional-user-configured', 'master', 'eae7f5f3-a7f4-43b5-9ae5-a6e67ae1e0ca', 0, 10, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('6b4167d5-4a2a-450c-bb7c-778b3245ab57', NULL, 'direct-grant-validate-otp', 'master', 'eae7f5f3-a7f4-43b5-9ae5-a6e67ae1e0ca', 0, 20, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('728ba45f-b672-4ff1-84e9-c8a77f4e9026', NULL, 'registration-page-form', 'master', '75f4f2f5-5133-4a04-be8c-b76e4bcd5d5c', 0, 10, true, 'fc6bba18-ba60-4bed-8657-7bed265b07f0', NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('70ee5276-39d3-4c4a-85cb-d161ef2377ac', NULL, 'registration-user-creation', 'master', 'fc6bba18-ba60-4bed-8657-7bed265b07f0', 0, 20, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('16e363fb-d79f-43c9-8d1d-73f6815b01b7', NULL, 'registration-profile-action', 'master', 'fc6bba18-ba60-4bed-8657-7bed265b07f0', 0, 40, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('2919b515-2849-47cd-9ef3-ebf7d055c4dc', NULL, 'registration-password-action', 'master', 'fc6bba18-ba60-4bed-8657-7bed265b07f0', 0, 50, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('e845c90b-d7cb-4f92-96ec-81a5d683ecbd', NULL, 'registration-recaptcha-action', 'master', 'fc6bba18-ba60-4bed-8657-7bed265b07f0', 3, 60, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('dd8b80b1-af03-4c9c-a7d5-503938143158', NULL, 'reset-credentials-choose-user', 'master', 'add8aa0d-8344-439d-954e-872a5941a62d', 0, 10, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('20a76111-0f3e-4a4f-bd3f-5b7c3c675bb6', NULL, 'reset-credential-email', 'master', 'add8aa0d-8344-439d-954e-872a5941a62d', 0, 20, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('066534f5-bda1-4309-afee-1a82fdd64a82', NULL, 'reset-password', 'master', 'add8aa0d-8344-439d-954e-872a5941a62d', 0, 30, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('72bec233-ff62-450f-bcdb-b50d29117acd', NULL, NULL, 'master', 'add8aa0d-8344-439d-954e-872a5941a62d', 1, 40, true, 'ff5a1653-c79c-42c4-82d4-7ea3b2c62576', NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('94973329-45b8-4b4f-96ed-88a4896fd8e3', NULL, 'conditional-user-configured', 'master', 'ff5a1653-c79c-42c4-82d4-7ea3b2c62576', 0, 10, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('296f4f9c-38bc-42b6-80e1-68c35f5853c7', NULL, 'reset-otp', 'master', 'ff5a1653-c79c-42c4-82d4-7ea3b2c62576', 0, 20, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('2146d1ff-c4e7-4497-b1c6-fdab2869b4b5', NULL, 'client-secret', 'master', 'c35aa6a2-af30-4e39-b556-16a5f2060e33', 2, 10, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('be85de87-079e-4527-ad37-2ef048718490', NULL, 'client-jwt', 'master', 'c35aa6a2-af30-4e39-b556-16a5f2060e33', 2, 20, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('4a01d7af-649c-44de-91ee-3aee6567927b', NULL, 'client-secret-jwt', 'master', 'c35aa6a2-af30-4e39-b556-16a5f2060e33', 2, 30, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('74acf387-a011-48c4-acc6-d6812fa4e772', NULL, 'client-x509', 'master', 'c35aa6a2-af30-4e39-b556-16a5f2060e33', 2, 40, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('89a55456-e60f-4833-a1d9-3238d7f677f9', NULL, 'idp-review-profile', 'master', 'a872f5bd-6729-4126-9618-2fad34b1ffb1', 0, 10, false, NULL, '9717904e-589e-4df7-8bc1-ec4a71f3e000');
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('bb5d6193-13fe-4ed6-b562-8a21e6f31172', NULL, NULL, 'master', 'a872f5bd-6729-4126-9618-2fad34b1ffb1', 0, 20, true, '7db6e625-1e13-44ff-949c-60cbe46d918b', NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('89fc7aef-9b5a-489a-98ba-f4cc0f60171a', NULL, 'idp-create-user-if-unique', 'master', '7db6e625-1e13-44ff-949c-60cbe46d918b', 2, 10, false, NULL, 'a22673a7-d072-4a46-8d21-46b3f794e8a4');
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('8f86af5f-fa0f-48ef-901c-cb8e32f03c45', NULL, NULL, 'master', '7db6e625-1e13-44ff-949c-60cbe46d918b', 2, 20, true, '1f54db43-cea1-4347-8884-ac7a4359666c', NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('b7f098f9-3c76-4b66-b4b3-b8ccca3de9a2', NULL, 'idp-confirm-link', 'master', '1f54db43-cea1-4347-8884-ac7a4359666c', 0, 10, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('d5bbe763-ab48-477e-98b3-ebdaf6db4422', NULL, NULL, 'master', '1f54db43-cea1-4347-8884-ac7a4359666c', 0, 20, true, '38dcc7fb-305b-4e87-b2fd-1db08527ddfc', NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('359a3984-0bf2-4d04-8ca2-072ad4fd16aa', NULL, 'idp-email-verification', 'master', '38dcc7fb-305b-4e87-b2fd-1db08527ddfc', 2, 10, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('b11d68b8-643d-4e1a-92be-d6aabca8670e', NULL, NULL, 'master', '38dcc7fb-305b-4e87-b2fd-1db08527ddfc', 2, 20, true, 'f4ab800d-ad74-4817-8fad-53a5ea011e74', NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('22a5d5a3-9f7e-41ab-a86d-cf45c89fb109', NULL, 'idp-username-password-form', 'master', 'f4ab800d-ad74-4817-8fad-53a5ea011e74', 0, 10, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('f703bf6b-25e3-4064-8f97-dd2cfd2d62c0', NULL, NULL, 'master', 'f4ab800d-ad74-4817-8fad-53a5ea011e74', 1, 20, true, '21085aff-0d77-4842-b8d8-88181bc98d6c', NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('85c045f4-93db-4e2b-9642-4ea37c6e9765', NULL, 'conditional-user-configured', 'master', '21085aff-0d77-4842-b8d8-88181bc98d6c', 0, 10, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('6c944744-6ad2-494f-9ddf-7f8635195ecc', NULL, 'auth-otp-form', 'master', '21085aff-0d77-4842-b8d8-88181bc98d6c', 0, 20, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('212bf128-91b6-41ea-bb0c-37e459a1d25d', NULL, 'http-basic-authenticator', 'master', '84d5b5b9-71cf-4168-825d-8d54415482a3', 0, 10, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('9f6388e8-3b57-4fc0-b23b-667ae91c6d81', NULL, 'docker-http-basic-authenticator', 'master', '77d007f0-61f4-4452-9580-b6fd00902e6d', 0, 10, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('b540b18a-691a-49bd-b512-bb340089fdc3', NULL, 'no-cookie-redirect', 'master', '822910fd-e360-4972-8f47-5aedf739d81a', 0, 10, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('c9b09ec3-e9a1-42ad-8b87-6f0b6ff2c442', NULL, NULL, 'master', '822910fd-e360-4972-8f47-5aedf739d81a', 0, 20, true, 'a2437ff6-7aaf-4a96-8359-ab8d380a93a3', NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('6cdd1a23-ee03-4e07-aad5-691932cfe154', NULL, 'basic-auth', 'master', 'a2437ff6-7aaf-4a96-8359-ab8d380a93a3', 0, 10, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('add2c81c-f89d-41a6-b162-934c2b1c6d9a', NULL, 'basic-auth-otp', 'master', 'a2437ff6-7aaf-4a96-8359-ab8d380a93a3', 3, 20, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('d207a9bf-4e7d-48db-b21f-422b9c1e6b42', NULL, 'auth-spnego', 'master', 'a2437ff6-7aaf-4a96-8359-ab8d380a93a3', 3, 30, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('c5d483a6-8864-44b0-96c9-c05f9cbc806e', NULL, 'auth-cookie', 'Pigeon', '6f3722ea-8a5f-4b7f-84fe-7d3a71c204ee', 2, 10, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('59a51469-a554-420b-b8ba-6044e1d1b272', NULL, 'auth-spnego', 'Pigeon', '6f3722ea-8a5f-4b7f-84fe-7d3a71c204ee', 3, 20, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('46eba25c-b9a4-49fa-b47c-81c7cc4ed257', NULL, 'identity-provider-redirector', 'Pigeon', '6f3722ea-8a5f-4b7f-84fe-7d3a71c204ee', 2, 25, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('7467165f-c8d3-4c3e-bd88-3375b9d74417', NULL, NULL, 'Pigeon', '6f3722ea-8a5f-4b7f-84fe-7d3a71c204ee', 2, 30, true, 'f30c141b-931b-496d-ac98-651749ce4b34', NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('0f6d4c1a-4edc-4dd2-8dfa-011a8c997f2b', NULL, 'auth-username-password-form', 'Pigeon', 'f30c141b-931b-496d-ac98-651749ce4b34', 0, 10, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('aa048042-2f39-4d3f-a48a-5e16c2b69b92', NULL, NULL, 'Pigeon', 'f30c141b-931b-496d-ac98-651749ce4b34', 1, 20, true, 'e13d3964-c605-40d6-b848-a24c0527e381', NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('944c891e-621f-4e23-b67f-18b859d5fba0', NULL, 'conditional-user-configured', 'Pigeon', 'e13d3964-c605-40d6-b848-a24c0527e381', 0, 10, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('e22441f7-158b-4f7e-ae9e-d225088b989c', NULL, 'auth-otp-form', 'Pigeon', 'e13d3964-c605-40d6-b848-a24c0527e381', 0, 20, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('5159a117-81aa-4bd2-a58f-b39ffad29792', NULL, 'direct-grant-validate-username', 'Pigeon', 'ccd9559b-6163-41ba-a65e-ac2ba6937e5b', 0, 10, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('d589c9ff-c345-4bfa-9566-6427df6f4d1e', NULL, 'direct-grant-validate-password', 'Pigeon', 'ccd9559b-6163-41ba-a65e-ac2ba6937e5b', 0, 20, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('a8416604-477a-4fff-b125-9c2237f540dc', NULL, NULL, 'Pigeon', 'ccd9559b-6163-41ba-a65e-ac2ba6937e5b', 1, 30, true, '1ff78c32-52e9-4675-8fa6-445ba24d61b6', NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('2c5e1fa4-5061-41ec-bbba-367a6b9cb975', NULL, 'conditional-user-configured', 'Pigeon', '1ff78c32-52e9-4675-8fa6-445ba24d61b6', 0, 10, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('4db881ce-b748-4c45-9bcb-1a810fdafb41', NULL, 'direct-grant-validate-otp', 'Pigeon', '1ff78c32-52e9-4675-8fa6-445ba24d61b6', 0, 20, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('d4814398-518c-427c-bf20-c5d2e8b589e6', NULL, 'registration-page-form', 'Pigeon', '59046b46-b86d-4d32-9705-a46160b5802f', 0, 10, true, '3eee7482-7402-4ae2-a41f-133e6de5099d', NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('ae812e7a-fccc-4e0b-841b-f7c389a72541', NULL, 'registration-user-creation', 'Pigeon', '3eee7482-7402-4ae2-a41f-133e6de5099d', 0, 20, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('4b6fb340-2be6-438f-97a0-1f974675bd93', NULL, 'registration-profile-action', 'Pigeon', '3eee7482-7402-4ae2-a41f-133e6de5099d', 0, 40, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('34e84e49-d2b2-492d-9d5e-97544a780185', NULL, 'registration-password-action', 'Pigeon', '3eee7482-7402-4ae2-a41f-133e6de5099d', 0, 50, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('660a775e-6500-463b-9356-aefdda8acea9', NULL, 'registration-recaptcha-action', 'Pigeon', '3eee7482-7402-4ae2-a41f-133e6de5099d', 3, 60, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('e14c51cf-12c5-4191-8ddb-2f78a0c6d3f5', NULL, 'reset-credentials-choose-user', 'Pigeon', 'd544770d-0e87-4db7-8ab1-12d7dbdc2cc7', 0, 10, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('28b9feb3-902e-442a-8bc8-ec324b43ad02', NULL, 'reset-credential-email', 'Pigeon', 'd544770d-0e87-4db7-8ab1-12d7dbdc2cc7', 0, 20, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('cf4b49a6-409b-470c-afa0-d664c5384d1a', NULL, 'reset-password', 'Pigeon', 'd544770d-0e87-4db7-8ab1-12d7dbdc2cc7', 0, 30, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('bc228072-7f28-424b-a753-7450aae514e6', NULL, NULL, 'Pigeon', 'd544770d-0e87-4db7-8ab1-12d7dbdc2cc7', 1, 40, true, '3b5dd6d1-ffb0-49fd-9129-22141c6a079d', NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('328a8cb8-b99e-48b5-8c57-1e142eb25323', NULL, 'conditional-user-configured', 'Pigeon', '3b5dd6d1-ffb0-49fd-9129-22141c6a079d', 0, 10, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('fe9a1bd5-264f-48d4-be69-a69196e2a935', NULL, 'reset-otp', 'Pigeon', '3b5dd6d1-ffb0-49fd-9129-22141c6a079d', 0, 20, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('e937f59a-8ad3-4f87-bf9d-b26ffb7bb0ed', NULL, 'client-secret', 'Pigeon', 'f9c0975a-6f37-4ca9-91d4-a9124b64699d', 2, 10, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('cdc6d7bf-8e8e-48bf-bcc9-eebcd1bcea48', NULL, 'client-jwt', 'Pigeon', 'f9c0975a-6f37-4ca9-91d4-a9124b64699d', 2, 20, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('0fef4e7f-c605-457a-8fbc-ed35059f30d5', NULL, 'client-secret-jwt', 'Pigeon', 'f9c0975a-6f37-4ca9-91d4-a9124b64699d', 2, 30, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('fb510298-5b1b-4ced-beb3-1b31b23e5782', NULL, 'client-x509', 'Pigeon', 'f9c0975a-6f37-4ca9-91d4-a9124b64699d', 2, 40, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('0851830c-d06e-4648-9b4a-d25552684b33', NULL, 'idp-review-profile', 'Pigeon', '860b5f51-41f5-432b-adc8-baccc8827f28', 0, 10, false, NULL, '67908aa5-0c0c-47cb-b6fc-165f6543d320');
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('6fec1ed4-3956-405f-bfc3-b8e85df29ddc', NULL, NULL, 'Pigeon', '860b5f51-41f5-432b-adc8-baccc8827f28', 0, 20, true, '414dbdb5-b40b-4c69-9de0-b01439efde63', NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('31fc7c85-c981-4795-8222-7df2b4327872', NULL, 'idp-create-user-if-unique', 'Pigeon', '414dbdb5-b40b-4c69-9de0-b01439efde63', 2, 10, false, NULL, '97423b05-7e69-4da4-a952-ffdf12297746');
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('9356244a-34c9-4de4-9953-597f8ec1237c', NULL, NULL, 'Pigeon', '414dbdb5-b40b-4c69-9de0-b01439efde63', 2, 20, true, '024a446e-e9aa-41e3-9805-ee94ba16416e', NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('639fcc9e-3144-4b6c-880c-3c22c16ef621', NULL, 'idp-confirm-link', 'Pigeon', '024a446e-e9aa-41e3-9805-ee94ba16416e', 0, 10, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('bf5b6849-eca7-4fb7-acdf-921bc8d67e22', NULL, NULL, 'Pigeon', '024a446e-e9aa-41e3-9805-ee94ba16416e', 0, 20, true, 'd9f60cd7-ca75-4e73-b8ba-1d5eb383e894', NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('453970be-9465-432a-a537-7a056152bf19', NULL, 'idp-email-verification', 'Pigeon', 'd9f60cd7-ca75-4e73-b8ba-1d5eb383e894', 2, 10, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('41d2883f-d4b9-4cee-bcd0-d36dc26c354b', NULL, NULL, 'Pigeon', 'd9f60cd7-ca75-4e73-b8ba-1d5eb383e894', 2, 20, true, 'eed05797-8fb6-4888-a0e1-ee6cd26b0528', NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('ff484487-e85b-4552-bddd-0283234a5981', NULL, 'idp-username-password-form', 'Pigeon', 'eed05797-8fb6-4888-a0e1-ee6cd26b0528', 0, 10, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('861b8a2d-91dd-4d1d-9ecf-d91199bf3a8b', NULL, NULL, 'Pigeon', 'eed05797-8fb6-4888-a0e1-ee6cd26b0528', 1, 20, true, 'e8e36b4c-45cc-4f60-bb03-aa38e2ee0e74', NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('ae389dc3-622f-4a35-b402-cb130eadb9b2', NULL, 'conditional-user-configured', 'Pigeon', 'e8e36b4c-45cc-4f60-bb03-aa38e2ee0e74', 0, 10, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('3600f2da-a56c-427d-9eea-ace64a25f82b', NULL, 'auth-otp-form', 'Pigeon', 'e8e36b4c-45cc-4f60-bb03-aa38e2ee0e74', 0, 20, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('2d864a6c-7e0d-4dbc-ad66-9af4955e082b', NULL, 'http-basic-authenticator', 'Pigeon', 'f74698d3-9e9c-4454-9fde-0126c7dd67b0', 0, 10, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('7f235bc1-7bda-4931-945a-b4e4ea031100', NULL, 'docker-http-basic-authenticator', 'Pigeon', 'a319d36a-62e9-42ae-b963-e2203ee7ed9c', 0, 10, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('90efb91b-b9c8-4606-8bb0-a0c38ec77909', NULL, 'no-cookie-redirect', 'Pigeon', 'f32ebff4-5355-4dee-b6e2-1a9f18ce0c59', 0, 10, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('6ba40de2-7d5a-4a00-852d-5b2eb0fe842e', NULL, NULL, 'Pigeon', 'f32ebff4-5355-4dee-b6e2-1a9f18ce0c59', 0, 20, true, 'ff1fda3e-0cc9-472a-925d-1c0d4d1fbaf3', NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('5ef2fe40-aa61-44cc-88e5-ab2dadacc81d', NULL, 'basic-auth', 'Pigeon', 'ff1fda3e-0cc9-472a-925d-1c0d4d1fbaf3', 0, 10, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('0547a9df-2855-4813-a5d7-3f9014b218e3', NULL, 'basic-auth-otp', 'Pigeon', 'ff1fda3e-0cc9-472a-925d-1c0d4d1fbaf3', 3, 20, false, NULL, NULL);
INSERT INTO public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) VALUES ('9ad0c225-f78f-4499-9069-665641a1c87f', NULL, 'auth-spnego', 'Pigeon', 'ff1fda3e-0cc9-472a-925d-1c0d4d1fbaf3', 3, 30, false, NULL, NULL);


--
-- Data for Name: authentication_flow; Type: TABLE DATA; Schema: public; Owner: keycloak
--

INSERT INTO public.authentication_flow (id, alias, description, realm_id, provider_id, top_level, built_in) VALUES ('9592e6e8-6b35-493d-a331-087116f0f669', 'browser', 'browser based authentication', 'master', 'basic-flow', true, true);
INSERT INTO public.authentication_flow (id, alias, description, realm_id, provider_id, top_level, built_in) VALUES ('975ca291-db98-447a-87da-7c34311169fe', 'forms', 'Username, password, otp and other auth forms.', 'master', 'basic-flow', false, true);
INSERT INTO public.authentication_flow (id, alias, description, realm_id, provider_id, top_level, built_in) VALUES ('e41f423c-e914-473e-adb5-9f476f7f1fe0', 'Browser - Conditional OTP', 'Flow to determine if the OTP is required for the authentication', 'master', 'basic-flow', false, true);
INSERT INTO public.authentication_flow (id, alias, description, realm_id, provider_id, top_level, built_in) VALUES ('0004b595-d10e-4b06-b11d-5a55af79dd63', 'direct grant', 'OpenID Connect Resource Owner Grant', 'master', 'basic-flow', true, true);
INSERT INTO public.authentication_flow (id, alias, description, realm_id, provider_id, top_level, built_in) VALUES ('eae7f5f3-a7f4-43b5-9ae5-a6e67ae1e0ca', 'Direct Grant - Conditional OTP', 'Flow to determine if the OTP is required for the authentication', 'master', 'basic-flow', false, true);
INSERT INTO public.authentication_flow (id, alias, description, realm_id, provider_id, top_level, built_in) VALUES ('75f4f2f5-5133-4a04-be8c-b76e4bcd5d5c', 'registration', 'registration flow', 'master', 'basic-flow', true, true);
INSERT INTO public.authentication_flow (id, alias, description, realm_id, provider_id, top_level, built_in) VALUES ('fc6bba18-ba60-4bed-8657-7bed265b07f0', 'registration form', 'registration form', 'master', 'form-flow', false, true);
INSERT INTO public.authentication_flow (id, alias, description, realm_id, provider_id, top_level, built_in) VALUES ('add8aa0d-8344-439d-954e-872a5941a62d', 'reset credentials', 'Reset credentials for a user if they forgot their password or something', 'master', 'basic-flow', true, true);
INSERT INTO public.authentication_flow (id, alias, description, realm_id, provider_id, top_level, built_in) VALUES ('ff5a1653-c79c-42c4-82d4-7ea3b2c62576', 'Reset - Conditional OTP', 'Flow to determine if the OTP should be reset or not. Set to REQUIRED to force.', 'master', 'basic-flow', false, true);
INSERT INTO public.authentication_flow (id, alias, description, realm_id, provider_id, top_level, built_in) VALUES ('c35aa6a2-af30-4e39-b556-16a5f2060e33', 'clients', 'Base authentication for clients', 'master', 'client-flow', true, true);
INSERT INTO public.authentication_flow (id, alias, description, realm_id, provider_id, top_level, built_in) VALUES ('a872f5bd-6729-4126-9618-2fad34b1ffb1', 'first broker login', 'Actions taken after first broker login with identity provider account, which is not yet linked to any Keycloak account', 'master', 'basic-flow', true, true);
INSERT INTO public.authentication_flow (id, alias, description, realm_id, provider_id, top_level, built_in) VALUES ('7db6e625-1e13-44ff-949c-60cbe46d918b', 'User creation or linking', 'Flow for the existing/non-existing user alternatives', 'master', 'basic-flow', false, true);
INSERT INTO public.authentication_flow (id, alias, description, realm_id, provider_id, top_level, built_in) VALUES ('1f54db43-cea1-4347-8884-ac7a4359666c', 'Handle Existing Account', 'Handle what to do if there is existing account with same email/username like authenticated identity provider', 'master', 'basic-flow', false, true);
INSERT INTO public.authentication_flow (id, alias, description, realm_id, provider_id, top_level, built_in) VALUES ('38dcc7fb-305b-4e87-b2fd-1db08527ddfc', 'Account verification options', 'Method with which to verity the existing account', 'master', 'basic-flow', false, true);
INSERT INTO public.authentication_flow (id, alias, description, realm_id, provider_id, top_level, built_in) VALUES ('f4ab800d-ad74-4817-8fad-53a5ea011e74', 'Verify Existing Account by Re-authentication', 'Reauthentication of existing account', 'master', 'basic-flow', false, true);
INSERT INTO public.authentication_flow (id, alias, description, realm_id, provider_id, top_level, built_in) VALUES ('21085aff-0d77-4842-b8d8-88181bc98d6c', 'First broker login - Conditional OTP', 'Flow to determine if the OTP is required for the authentication', 'master', 'basic-flow', false, true);
INSERT INTO public.authentication_flow (id, alias, description, realm_id, provider_id, top_level, built_in) VALUES ('84d5b5b9-71cf-4168-825d-8d54415482a3', 'saml ecp', 'SAML ECP Profile Authentication Flow', 'master', 'basic-flow', true, true);
INSERT INTO public.authentication_flow (id, alias, description, realm_id, provider_id, top_level, built_in) VALUES ('77d007f0-61f4-4452-9580-b6fd00902e6d', 'docker auth', 'Used by Docker clients to authenticate against the IDP', 'master', 'basic-flow', true, true);
INSERT INTO public.authentication_flow (id, alias, description, realm_id, provider_id, top_level, built_in) VALUES ('822910fd-e360-4972-8f47-5aedf739d81a', 'http challenge', 'An authentication flow based on challenge-response HTTP Authentication Schemes', 'master', 'basic-flow', true, true);
INSERT INTO public.authentication_flow (id, alias, description, realm_id, provider_id, top_level, built_in) VALUES ('a2437ff6-7aaf-4a96-8359-ab8d380a93a3', 'Authentication Options', 'Authentication options.', 'master', 'basic-flow', false, true);
INSERT INTO public.authentication_flow (id, alias, description, realm_id, provider_id, top_level, built_in) VALUES ('6f3722ea-8a5f-4b7f-84fe-7d3a71c204ee', 'browser', 'browser based authentication', 'Pigeon', 'basic-flow', true, true);
INSERT INTO public.authentication_flow (id, alias, description, realm_id, provider_id, top_level, built_in) VALUES ('f30c141b-931b-496d-ac98-651749ce4b34', 'forms', 'Username, password, otp and other auth forms.', 'Pigeon', 'basic-flow', false, true);
INSERT INTO public.authentication_flow (id, alias, description, realm_id, provider_id, top_level, built_in) VALUES ('e13d3964-c605-40d6-b848-a24c0527e381', 'Browser - Conditional OTP', 'Flow to determine if the OTP is required for the authentication', 'Pigeon', 'basic-flow', false, true);
INSERT INTO public.authentication_flow (id, alias, description, realm_id, provider_id, top_level, built_in) VALUES ('ccd9559b-6163-41ba-a65e-ac2ba6937e5b', 'direct grant', 'OpenID Connect Resource Owner Grant', 'Pigeon', 'basic-flow', true, true);
INSERT INTO public.authentication_flow (id, alias, description, realm_id, provider_id, top_level, built_in) VALUES ('1ff78c32-52e9-4675-8fa6-445ba24d61b6', 'Direct Grant - Conditional OTP', 'Flow to determine if the OTP is required for the authentication', 'Pigeon', 'basic-flow', false, true);
INSERT INTO public.authentication_flow (id, alias, description, realm_id, provider_id, top_level, built_in) VALUES ('59046b46-b86d-4d32-9705-a46160b5802f', 'registration', 'registration flow', 'Pigeon', 'basic-flow', true, true);
INSERT INTO public.authentication_flow (id, alias, description, realm_id, provider_id, top_level, built_in) VALUES ('3eee7482-7402-4ae2-a41f-133e6de5099d', 'registration form', 'registration form', 'Pigeon', 'form-flow', false, true);
INSERT INTO public.authentication_flow (id, alias, description, realm_id, provider_id, top_level, built_in) VALUES ('d544770d-0e87-4db7-8ab1-12d7dbdc2cc7', 'reset credentials', 'Reset credentials for a user if they forgot their password or something', 'Pigeon', 'basic-flow', true, true);
INSERT INTO public.authentication_flow (id, alias, description, realm_id, provider_id, top_level, built_in) VALUES ('3b5dd6d1-ffb0-49fd-9129-22141c6a079d', 'Reset - Conditional OTP', 'Flow to determine if the OTP should be reset or not. Set to REQUIRED to force.', 'Pigeon', 'basic-flow', false, true);
INSERT INTO public.authentication_flow (id, alias, description, realm_id, provider_id, top_level, built_in) VALUES ('f9c0975a-6f37-4ca9-91d4-a9124b64699d', 'clients', 'Base authentication for clients', 'Pigeon', 'client-flow', true, true);
INSERT INTO public.authentication_flow (id, alias, description, realm_id, provider_id, top_level, built_in) VALUES ('860b5f51-41f5-432b-adc8-baccc8827f28', 'first broker login', 'Actions taken after first broker login with identity provider account, which is not yet linked to any Keycloak account', 'Pigeon', 'basic-flow', true, true);
INSERT INTO public.authentication_flow (id, alias, description, realm_id, provider_id, top_level, built_in) VALUES ('414dbdb5-b40b-4c69-9de0-b01439efde63', 'User creation or linking', 'Flow for the existing/non-existing user alternatives', 'Pigeon', 'basic-flow', false, true);
INSERT INTO public.authentication_flow (id, alias, description, realm_id, provider_id, top_level, built_in) VALUES ('024a446e-e9aa-41e3-9805-ee94ba16416e', 'Handle Existing Account', 'Handle what to do if there is existing account with same email/username like authenticated identity provider', 'Pigeon', 'basic-flow', false, true);
INSERT INTO public.authentication_flow (id, alias, description, realm_id, provider_id, top_level, built_in) VALUES ('d9f60cd7-ca75-4e73-b8ba-1d5eb383e894', 'Account verification options', 'Method with which to verity the existing account', 'Pigeon', 'basic-flow', false, true);
INSERT INTO public.authentication_flow (id, alias, description, realm_id, provider_id, top_level, built_in) VALUES ('eed05797-8fb6-4888-a0e1-ee6cd26b0528', 'Verify Existing Account by Re-authentication', 'Reauthentication of existing account', 'Pigeon', 'basic-flow', false, true);
INSERT INTO public.authentication_flow (id, alias, description, realm_id, provider_id, top_level, built_in) VALUES ('e8e36b4c-45cc-4f60-bb03-aa38e2ee0e74', 'First broker login - Conditional OTP', 'Flow to determine if the OTP is required for the authentication', 'Pigeon', 'basic-flow', false, true);
INSERT INTO public.authentication_flow (id, alias, description, realm_id, provider_id, top_level, built_in) VALUES ('f74698d3-9e9c-4454-9fde-0126c7dd67b0', 'saml ecp', 'SAML ECP Profile Authentication Flow', 'Pigeon', 'basic-flow', true, true);
INSERT INTO public.authentication_flow (id, alias, description, realm_id, provider_id, top_level, built_in) VALUES ('a319d36a-62e9-42ae-b963-e2203ee7ed9c', 'docker auth', 'Used by Docker clients to authenticate against the IDP', 'Pigeon', 'basic-flow', true, true);
INSERT INTO public.authentication_flow (id, alias, description, realm_id, provider_id, top_level, built_in) VALUES ('f32ebff4-5355-4dee-b6e2-1a9f18ce0c59', 'http challenge', 'An authentication flow based on challenge-response HTTP Authentication Schemes', 'Pigeon', 'basic-flow', true, true);
INSERT INTO public.authentication_flow (id, alias, description, realm_id, provider_id, top_level, built_in) VALUES ('ff1fda3e-0cc9-472a-925d-1c0d4d1fbaf3', 'Authentication Options', 'Authentication options.', 'Pigeon', 'basic-flow', false, true);


--
-- Data for Name: authenticator_config; Type: TABLE DATA; Schema: public; Owner: keycloak
--

INSERT INTO public.authenticator_config (id, alias, realm_id) VALUES ('9717904e-589e-4df7-8bc1-ec4a71f3e000', 'review profile config', 'master');
INSERT INTO public.authenticator_config (id, alias, realm_id) VALUES ('a22673a7-d072-4a46-8d21-46b3f794e8a4', 'create unique user config', 'master');
INSERT INTO public.authenticator_config (id, alias, realm_id) VALUES ('67908aa5-0c0c-47cb-b6fc-165f6543d320', 'review profile config', 'Pigeon');
INSERT INTO public.authenticator_config (id, alias, realm_id) VALUES ('97423b05-7e69-4da4-a952-ffdf12297746', 'create unique user config', 'Pigeon');


--
-- Data for Name: authenticator_config_entry; Type: TABLE DATA; Schema: public; Owner: keycloak
--

INSERT INTO public.authenticator_config_entry (authenticator_id, value, name) VALUES ('9717904e-589e-4df7-8bc1-ec4a71f3e000', 'missing', 'update.profile.on.first.login');
INSERT INTO public.authenticator_config_entry (authenticator_id, value, name) VALUES ('a22673a7-d072-4a46-8d21-46b3f794e8a4', 'false', 'require.password.update.after.registration');
INSERT INTO public.authenticator_config_entry (authenticator_id, value, name) VALUES ('67908aa5-0c0c-47cb-b6fc-165f6543d320', 'missing', 'update.profile.on.first.login');
INSERT INTO public.authenticator_config_entry (authenticator_id, value, name) VALUES ('97423b05-7e69-4da4-a952-ffdf12297746', 'false', 'require.password.update.after.registration');


--
-- Data for Name: broker_link; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: client; Type: TABLE DATA; Schema: public; Owner: keycloak
--

INSERT INTO public.client (id, enabled, full_scope_allowed, client_id, not_before, public_client, secret, base_url, bearer_only, management_url, surrogate_auth_required, realm_id, protocol, node_rereg_timeout, frontchannel_logout, consent_required, name, service_accounts_enabled, client_authenticator_type, root_url, description, registration_token, standard_flow_enabled, implicit_flow_enabled, direct_access_grants_enabled, always_display_in_console) VALUES ('cb4f8d2d-4a93-4e80-8abb-0e7ad3d490c3', true, true, 'master-realm', 0, false, '6bec3b7a-1bf5-4865-bd08-7cbe3be0bae1', NULL, true, NULL, false, 'master', NULL, 0, false, false, 'master Realm', false, 'client-secret', NULL, NULL, NULL, true, false, false, false);
INSERT INTO public.client (id, enabled, full_scope_allowed, client_id, not_before, public_client, secret, base_url, bearer_only, management_url, surrogate_auth_required, realm_id, protocol, node_rereg_timeout, frontchannel_logout, consent_required, name, service_accounts_enabled, client_authenticator_type, root_url, description, registration_token, standard_flow_enabled, implicit_flow_enabled, direct_access_grants_enabled, always_display_in_console) VALUES ('28f72ae4-7c66-471d-8b7e-bbc918dda730', true, false, 'account', 0, false, '167c9ac7-7231-41f2-82b4-c56b89a236b9', '/realms/master/account/', false, NULL, false, 'master', 'openid-connect', 0, false, false, '${client_account}', false, 'client-secret', '${authBaseUrl}', NULL, NULL, true, false, false, false);
INSERT INTO public.client (id, enabled, full_scope_allowed, client_id, not_before, public_client, secret, base_url, bearer_only, management_url, surrogate_auth_required, realm_id, protocol, node_rereg_timeout, frontchannel_logout, consent_required, name, service_accounts_enabled, client_authenticator_type, root_url, description, registration_token, standard_flow_enabled, implicit_flow_enabled, direct_access_grants_enabled, always_display_in_console) VALUES ('bf51d400-b187-4020-a7fb-588641e9128f', true, false, 'account-console', 0, true, '91aa7674-13db-45cc-a4f4-627e70d378bf', '/realms/master/account/', false, NULL, false, 'master', 'openid-connect', 0, false, false, '${client_account-console}', false, 'client-secret', '${authBaseUrl}', NULL, NULL, true, false, false, false);
INSERT INTO public.client (id, enabled, full_scope_allowed, client_id, not_before, public_client, secret, base_url, bearer_only, management_url, surrogate_auth_required, realm_id, protocol, node_rereg_timeout, frontchannel_logout, consent_required, name, service_accounts_enabled, client_authenticator_type, root_url, description, registration_token, standard_flow_enabled, implicit_flow_enabled, direct_access_grants_enabled, always_display_in_console) VALUES ('25deb158-90c7-4344-aede-76e0170e6671', true, false, 'broker', 0, false, '6f3d2eb3-531f-4cd5-b222-82873fd3460a', NULL, false, NULL, false, 'master', 'openid-connect', 0, false, false, '${client_broker}', false, 'client-secret', NULL, NULL, NULL, true, false, false, false);
INSERT INTO public.client (id, enabled, full_scope_allowed, client_id, not_before, public_client, secret, base_url, bearer_only, management_url, surrogate_auth_required, realm_id, protocol, node_rereg_timeout, frontchannel_logout, consent_required, name, service_accounts_enabled, client_authenticator_type, root_url, description, registration_token, standard_flow_enabled, implicit_flow_enabled, direct_access_grants_enabled, always_display_in_console) VALUES ('18678e6a-e7be-4021-9287-1f173a26271b', true, false, 'security-admin-console', 0, true, 'ea83ef9f-96ee-49a7-8032-68a0bc72c2d2', '/admin/master/console/', false, NULL, false, 'master', 'openid-connect', 0, false, false, '${client_security-admin-console}', false, 'client-secret', '${authAdminUrl}', NULL, NULL, true, false, false, false);
INSERT INTO public.client (id, enabled, full_scope_allowed, client_id, not_before, public_client, secret, base_url, bearer_only, management_url, surrogate_auth_required, realm_id, protocol, node_rereg_timeout, frontchannel_logout, consent_required, name, service_accounts_enabled, client_authenticator_type, root_url, description, registration_token, standard_flow_enabled, implicit_flow_enabled, direct_access_grants_enabled, always_display_in_console) VALUES ('9319412d-a30e-4c17-87d6-03b80dff2ccd', true, false, 'admin-cli', 0, true, '99e0ab20-5fa4-422e-8ad4-ccda72fa6f2d', NULL, false, NULL, false, 'master', 'openid-connect', 0, false, false, '${client_admin-cli}', false, 'client-secret', NULL, NULL, NULL, false, false, true, false);
INSERT INTO public.client (id, enabled, full_scope_allowed, client_id, not_before, public_client, secret, base_url, bearer_only, management_url, surrogate_auth_required, realm_id, protocol, node_rereg_timeout, frontchannel_logout, consent_required, name, service_accounts_enabled, client_authenticator_type, root_url, description, registration_token, standard_flow_enabled, implicit_flow_enabled, direct_access_grants_enabled, always_display_in_console) VALUES ('1fa12044-615a-4737-ba5e-e10a39858b63', true, true, 'Pigeon-realm', 0, false, '6ae8198e-b818-484a-ad96-bfdc2870850e', NULL, true, NULL, false, 'master', NULL, 0, false, false, 'Pigeon Realm', false, 'client-secret', NULL, NULL, NULL, true, false, false, false);
INSERT INTO public.client (id, enabled, full_scope_allowed, client_id, not_before, public_client, secret, base_url, bearer_only, management_url, surrogate_auth_required, realm_id, protocol, node_rereg_timeout, frontchannel_logout, consent_required, name, service_accounts_enabled, client_authenticator_type, root_url, description, registration_token, standard_flow_enabled, implicit_flow_enabled, direct_access_grants_enabled, always_display_in_console) VALUES ('1d9abed0-0453-4d4f-bdde-693069cb1b65', true, false, 'realm-management', 0, false, '53c91255-88cd-491d-b79f-f34224ae05a2', NULL, true, NULL, false, 'Pigeon', 'openid-connect', 0, false, false, '${client_realm-management}', false, 'client-secret', NULL, NULL, NULL, true, false, false, false);
INSERT INTO public.client (id, enabled, full_scope_allowed, client_id, not_before, public_client, secret, base_url, bearer_only, management_url, surrogate_auth_required, realm_id, protocol, node_rereg_timeout, frontchannel_logout, consent_required, name, service_accounts_enabled, client_authenticator_type, root_url, description, registration_token, standard_flow_enabled, implicit_flow_enabled, direct_access_grants_enabled, always_display_in_console) VALUES ('c90bc19b-2277-43d0-b27a-882fdb8779e3', true, false, 'account', 0, false, '23383e2a-fd54-4a55-a5cf-6d6903ad6487', '/realms/Pigeon/account/', false, NULL, false, 'Pigeon', 'openid-connect', 0, false, false, '${client_account}', false, 'client-secret', '${authBaseUrl}', NULL, NULL, true, false, false, false);
INSERT INTO public.client (id, enabled, full_scope_allowed, client_id, not_before, public_client, secret, base_url, bearer_only, management_url, surrogate_auth_required, realm_id, protocol, node_rereg_timeout, frontchannel_logout, consent_required, name, service_accounts_enabled, client_authenticator_type, root_url, description, registration_token, standard_flow_enabled, implicit_flow_enabled, direct_access_grants_enabled, always_display_in_console) VALUES ('dd4f6499-c3e0-43e9-96cc-1e833a27a1ba', true, false, 'account-console', 0, true, '78a825ff-ad52-4b6b-9534-c3136eaf820d', '/realms/Pigeon/account/', false, NULL, false, 'Pigeon', 'openid-connect', 0, false, false, '${client_account-console}', false, 'client-secret', '${authBaseUrl}', NULL, NULL, true, false, false, false);
INSERT INTO public.client (id, enabled, full_scope_allowed, client_id, not_before, public_client, secret, base_url, bearer_only, management_url, surrogate_auth_required, realm_id, protocol, node_rereg_timeout, frontchannel_logout, consent_required, name, service_accounts_enabled, client_authenticator_type, root_url, description, registration_token, standard_flow_enabled, implicit_flow_enabled, direct_access_grants_enabled, always_display_in_console) VALUES ('918f70c0-ecb3-4ba3-a077-bee815a49fac', true, false, 'broker', 0, false, 'eea54a7e-93a1-4253-9b3d-980e30e42631', NULL, false, NULL, false, 'Pigeon', 'openid-connect', 0, false, false, '${client_broker}', false, 'client-secret', NULL, NULL, NULL, true, false, false, false);
INSERT INTO public.client (id, enabled, full_scope_allowed, client_id, not_before, public_client, secret, base_url, bearer_only, management_url, surrogate_auth_required, realm_id, protocol, node_rereg_timeout, frontchannel_logout, consent_required, name, service_accounts_enabled, client_authenticator_type, root_url, description, registration_token, standard_flow_enabled, implicit_flow_enabled, direct_access_grants_enabled, always_display_in_console) VALUES ('4da87dbe-d327-42f2-a78a-f0599d38bfd9', true, false, 'security-admin-console', 0, true, 'e3244555-42d7-4bed-8b4f-4e6408d210e8', '/admin/Pigeon/console/', false, NULL, false, 'Pigeon', 'openid-connect', 0, false, false, '${client_security-admin-console}', false, 'client-secret', '${authAdminUrl}', NULL, NULL, true, false, false, false);
INSERT INTO public.client (id, enabled, full_scope_allowed, client_id, not_before, public_client, secret, base_url, bearer_only, management_url, surrogate_auth_required, realm_id, protocol, node_rereg_timeout, frontchannel_logout, consent_required, name, service_accounts_enabled, client_authenticator_type, root_url, description, registration_token, standard_flow_enabled, implicit_flow_enabled, direct_access_grants_enabled, always_display_in_console) VALUES ('e2295a8a-b384-43e1-adb1-4bddd23de775', true, false, 'admin-cli', 0, true, 'b73a5a0f-ddb0-42f4-b20f-db7fbe16dce1', NULL, false, NULL, false, 'Pigeon', 'openid-connect', 0, false, false, '${client_admin-cli}', false, 'client-secret', NULL, NULL, NULL, false, false, true, false);
INSERT INTO public.client (id, enabled, full_scope_allowed, client_id, not_before, public_client, secret, base_url, bearer_only, management_url, surrogate_auth_required, realm_id, protocol, node_rereg_timeout, frontchannel_logout, consent_required, name, service_accounts_enabled, client_authenticator_type, root_url, description, registration_token, standard_flow_enabled, implicit_flow_enabled, direct_access_grants_enabled, always_display_in_console) VALUES ('b7f813e1-5e4c-40ae-94f4-405af644943e', true, true, 'pigeon-public', 0, true, 'c54c02d3-78ef-478e-94fc-4a1756a50019', 'http://pigeon-rest/', false, '', false, 'Pigeon', 'openid-connect', -1, false, false, 'Pigeon Public Client', false, 'client-secret', 'http://pigeon-rest/', 'Client which can be used for obtaining access token which is then passed on to the bearer only client on each request', NULL, true, false, true, false);
INSERT INTO public.client (id, enabled, full_scope_allowed, client_id, not_before, public_client, secret, base_url, bearer_only, management_url, surrogate_auth_required, realm_id, protocol, node_rereg_timeout, frontchannel_logout, consent_required, name, service_accounts_enabled, client_authenticator_type, root_url, description, registration_token, standard_flow_enabled, implicit_flow_enabled, direct_access_grants_enabled, always_display_in_console) VALUES ('7705e780-e66a-42e0-b37b-dd00e9db30bc', true, true, 'pigeon-backend', 0, false, 'b6d8925c-5502-40ee-9a45-8230a5c9c337', NULL, true, '', false, 'Pigeon', 'openid-connect', -1, false, false, 'Golub', false, 'client-secret', 'http://localhost:8080/', 'Golube moj golube', NULL, true, false, true, false);


--
-- Data for Name: client_attributes; Type: TABLE DATA; Schema: public; Owner: keycloak
--

INSERT INTO public.client_attributes (client_id, value, name) VALUES ('bf51d400-b187-4020-a7fb-588641e9128f', 'S256', 'pkce.code.challenge.method');
INSERT INTO public.client_attributes (client_id, value, name) VALUES ('18678e6a-e7be-4021-9287-1f173a26271b', 'S256', 'pkce.code.challenge.method');
INSERT INTO public.client_attributes (client_id, value, name) VALUES ('dd4f6499-c3e0-43e9-96cc-1e833a27a1ba', 'S256', 'pkce.code.challenge.method');
INSERT INTO public.client_attributes (client_id, value, name) VALUES ('4da87dbe-d327-42f2-a78a-f0599d38bfd9', 'S256', 'pkce.code.challenge.method');
INSERT INTO public.client_attributes (client_id, value, name) VALUES ('7705e780-e66a-42e0-b37b-dd00e9db30bc', 'false', 'saml.server.signature');
INSERT INTO public.client_attributes (client_id, value, name) VALUES ('7705e780-e66a-42e0-b37b-dd00e9db30bc', 'false', 'saml.server.signature.keyinfo.ext');
INSERT INTO public.client_attributes (client_id, value, name) VALUES ('7705e780-e66a-42e0-b37b-dd00e9db30bc', 'false', 'saml.assertion.signature');
INSERT INTO public.client_attributes (client_id, value, name) VALUES ('7705e780-e66a-42e0-b37b-dd00e9db30bc', 'false', 'saml.client.signature');
INSERT INTO public.client_attributes (client_id, value, name) VALUES ('7705e780-e66a-42e0-b37b-dd00e9db30bc', 'false', 'saml.encrypt');
INSERT INTO public.client_attributes (client_id, value, name) VALUES ('7705e780-e66a-42e0-b37b-dd00e9db30bc', 'false', 'saml.authnstatement');
INSERT INTO public.client_attributes (client_id, value, name) VALUES ('7705e780-e66a-42e0-b37b-dd00e9db30bc', 'false', 'saml.onetimeuse.condition');
INSERT INTO public.client_attributes (client_id, value, name) VALUES ('7705e780-e66a-42e0-b37b-dd00e9db30bc', 'false', 'saml_force_name_id_format');
INSERT INTO public.client_attributes (client_id, value, name) VALUES ('7705e780-e66a-42e0-b37b-dd00e9db30bc', 'false', 'saml.multivalued.roles');
INSERT INTO public.client_attributes (client_id, value, name) VALUES ('7705e780-e66a-42e0-b37b-dd00e9db30bc', 'false', 'saml.force.post.binding');
INSERT INTO public.client_attributes (client_id, value, name) VALUES ('7705e780-e66a-42e0-b37b-dd00e9db30bc', 'false', 'exclude.session.state.from.auth.response');
INSERT INTO public.client_attributes (client_id, value, name) VALUES ('7705e780-e66a-42e0-b37b-dd00e9db30bc', 'false', 'tls.client.certificate.bound.access.tokens');
INSERT INTO public.client_attributes (client_id, value, name) VALUES ('7705e780-e66a-42e0-b37b-dd00e9db30bc', 'false', 'display.on.consent.screen');
INSERT INTO public.client_attributes (client_id, value, name) VALUES ('7705e780-e66a-42e0-b37b-dd00e9db30bc', NULL, 'login_theme');
INSERT INTO public.client_attributes (client_id, value, name) VALUES ('b7f813e1-5e4c-40ae-94f4-405af644943e', 'false', 'saml.server.signature');
INSERT INTO public.client_attributes (client_id, value, name) VALUES ('b7f813e1-5e4c-40ae-94f4-405af644943e', 'false', 'saml.server.signature.keyinfo.ext');
INSERT INTO public.client_attributes (client_id, value, name) VALUES ('b7f813e1-5e4c-40ae-94f4-405af644943e', 'false', 'saml.assertion.signature');
INSERT INTO public.client_attributes (client_id, value, name) VALUES ('b7f813e1-5e4c-40ae-94f4-405af644943e', 'false', 'saml.client.signature');
INSERT INTO public.client_attributes (client_id, value, name) VALUES ('b7f813e1-5e4c-40ae-94f4-405af644943e', 'false', 'saml.encrypt');
INSERT INTO public.client_attributes (client_id, value, name) VALUES ('b7f813e1-5e4c-40ae-94f4-405af644943e', 'false', 'saml.authnstatement');
INSERT INTO public.client_attributes (client_id, value, name) VALUES ('b7f813e1-5e4c-40ae-94f4-405af644943e', 'false', 'saml.onetimeuse.condition');
INSERT INTO public.client_attributes (client_id, value, name) VALUES ('b7f813e1-5e4c-40ae-94f4-405af644943e', 'false', 'saml_force_name_id_format');
INSERT INTO public.client_attributes (client_id, value, name) VALUES ('b7f813e1-5e4c-40ae-94f4-405af644943e', 'false', 'saml.multivalued.roles');
INSERT INTO public.client_attributes (client_id, value, name) VALUES ('b7f813e1-5e4c-40ae-94f4-405af644943e', 'false', 'saml.force.post.binding');
INSERT INTO public.client_attributes (client_id, value, name) VALUES ('b7f813e1-5e4c-40ae-94f4-405af644943e', 'false', 'exclude.session.state.from.auth.response');
INSERT INTO public.client_attributes (client_id, value, name) VALUES ('b7f813e1-5e4c-40ae-94f4-405af644943e', 'false', 'tls.client.certificate.bound.access.tokens');
INSERT INTO public.client_attributes (client_id, value, name) VALUES ('b7f813e1-5e4c-40ae-94f4-405af644943e', 'false', 'display.on.consent.screen');


--
-- Data for Name: client_auth_flow_bindings; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: client_default_roles; Type: TABLE DATA; Schema: public; Owner: keycloak
--

INSERT INTO public.client_default_roles (client_id, role_id) VALUES ('28f72ae4-7c66-471d-8b7e-bbc918dda730', '90d1d12e-f378-4eb5-a7ba-79df4ec52ddc');
INSERT INTO public.client_default_roles (client_id, role_id) VALUES ('28f72ae4-7c66-471d-8b7e-bbc918dda730', '35ec6eb5-a8a9-4b8c-ae10-31616ab33a12');
INSERT INTO public.client_default_roles (client_id, role_id) VALUES ('c90bc19b-2277-43d0-b27a-882fdb8779e3', 'baf67380-aeef-4b2b-9e49-ca81f99221ec');
INSERT INTO public.client_default_roles (client_id, role_id) VALUES ('c90bc19b-2277-43d0-b27a-882fdb8779e3', 'a3491bc1-b992-4a5a-8493-0c9f3b5861c4');


--
-- Data for Name: client_initial_access; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: client_node_registrations; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: client_scope; Type: TABLE DATA; Schema: public; Owner: keycloak
--

INSERT INTO public.client_scope (id, name, realm_id, description, protocol) VALUES ('4035fc15-690d-4c90-b89d-86d01e707f35', 'offline_access', 'master', 'OpenID Connect built-in scope: offline_access', 'openid-connect');
INSERT INTO public.client_scope (id, name, realm_id, description, protocol) VALUES ('2e8cd5e6-27f8-4cc2-895e-c30301a65beb', 'role_list', 'master', 'SAML role list', 'saml');
INSERT INTO public.client_scope (id, name, realm_id, description, protocol) VALUES ('4ca8a7dd-e3f3-41ef-9aa5-a9b8ba4f0530', 'profile', 'master', 'OpenID Connect built-in scope: profile', 'openid-connect');
INSERT INTO public.client_scope (id, name, realm_id, description, protocol) VALUES ('42ccd2ad-5bc2-431c-b6a6-95f7fdbcc81b', 'email', 'master', 'OpenID Connect built-in scope: email', 'openid-connect');
INSERT INTO public.client_scope (id, name, realm_id, description, protocol) VALUES ('e3e1bbcd-c40e-4221-855c-eb3562c6b18e', 'address', 'master', 'OpenID Connect built-in scope: address', 'openid-connect');
INSERT INTO public.client_scope (id, name, realm_id, description, protocol) VALUES ('ef3c3a3a-c8a3-4f99-9596-c4e31bdeb40d', 'phone', 'master', 'OpenID Connect built-in scope: phone', 'openid-connect');
INSERT INTO public.client_scope (id, name, realm_id, description, protocol) VALUES ('7d5439b1-3729-45d7-98dc-1d445941ec66', 'roles', 'master', 'OpenID Connect scope for add user roles to the access token', 'openid-connect');
INSERT INTO public.client_scope (id, name, realm_id, description, protocol) VALUES ('ae057e8c-8740-4458-b6ea-bc95ab61f78f', 'web-origins', 'master', 'OpenID Connect scope for add allowed web origins to the access token', 'openid-connect');
INSERT INTO public.client_scope (id, name, realm_id, description, protocol) VALUES ('a493c620-e1ae-4adb-a717-acb8ef2fc101', 'microprofile-jwt', 'master', 'Microprofile - JWT built-in scope', 'openid-connect');
INSERT INTO public.client_scope (id, name, realm_id, description, protocol) VALUES ('550c6fe9-dcf4-456b-9fc7-8775e4508881', 'offline_access', 'Pigeon', 'OpenID Connect built-in scope: offline_access', 'openid-connect');
INSERT INTO public.client_scope (id, name, realm_id, description, protocol) VALUES ('cf33b05c-c77a-4266-bbde-e819a3335742', 'role_list', 'Pigeon', 'SAML role list', 'saml');
INSERT INTO public.client_scope (id, name, realm_id, description, protocol) VALUES ('e89ebe12-37cd-45f1-98a7-ab0c71a70db1', 'profile', 'Pigeon', 'OpenID Connect built-in scope: profile', 'openid-connect');
INSERT INTO public.client_scope (id, name, realm_id, description, protocol) VALUES ('7708a8c8-6905-4925-bb27-38254d555ec9', 'email', 'Pigeon', 'OpenID Connect built-in scope: email', 'openid-connect');
INSERT INTO public.client_scope (id, name, realm_id, description, protocol) VALUES ('223d68bc-5543-458b-920f-4f1c97cf5862', 'address', 'Pigeon', 'OpenID Connect built-in scope: address', 'openid-connect');
INSERT INTO public.client_scope (id, name, realm_id, description, protocol) VALUES ('5ce90d42-9e1b-421e-a056-49be89e756f3', 'phone', 'Pigeon', 'OpenID Connect built-in scope: phone', 'openid-connect');
INSERT INTO public.client_scope (id, name, realm_id, description, protocol) VALUES ('ed8fd77d-438e-4b08-8588-5a720950bde6', 'roles', 'Pigeon', 'OpenID Connect scope for add user roles to the access token', 'openid-connect');
INSERT INTO public.client_scope (id, name, realm_id, description, protocol) VALUES ('60b1e0fd-e5d0-4e3a-b50f-36af09c7e718', 'web-origins', 'Pigeon', 'OpenID Connect scope for add allowed web origins to the access token', 'openid-connect');
INSERT INTO public.client_scope (id, name, realm_id, description, protocol) VALUES ('936de1ec-a1af-453f-8056-69bce86fa57e', 'microprofile-jwt', 'Pigeon', 'Microprofile - JWT built-in scope', 'openid-connect');


--
-- Data for Name: client_scope_attributes; Type: TABLE DATA; Schema: public; Owner: keycloak
--

INSERT INTO public.client_scope_attributes (scope_id, value, name) VALUES ('4035fc15-690d-4c90-b89d-86d01e707f35', 'true', 'display.on.consent.screen');
INSERT INTO public.client_scope_attributes (scope_id, value, name) VALUES ('4035fc15-690d-4c90-b89d-86d01e707f35', '${offlineAccessScopeConsentText}', 'consent.screen.text');
INSERT INTO public.client_scope_attributes (scope_id, value, name) VALUES ('2e8cd5e6-27f8-4cc2-895e-c30301a65beb', 'true', 'display.on.consent.screen');
INSERT INTO public.client_scope_attributes (scope_id, value, name) VALUES ('2e8cd5e6-27f8-4cc2-895e-c30301a65beb', '${samlRoleListScopeConsentText}', 'consent.screen.text');
INSERT INTO public.client_scope_attributes (scope_id, value, name) VALUES ('4ca8a7dd-e3f3-41ef-9aa5-a9b8ba4f0530', 'true', 'display.on.consent.screen');
INSERT INTO public.client_scope_attributes (scope_id, value, name) VALUES ('4ca8a7dd-e3f3-41ef-9aa5-a9b8ba4f0530', '${profileScopeConsentText}', 'consent.screen.text');
INSERT INTO public.client_scope_attributes (scope_id, value, name) VALUES ('4ca8a7dd-e3f3-41ef-9aa5-a9b8ba4f0530', 'true', 'include.in.token.scope');
INSERT INTO public.client_scope_attributes (scope_id, value, name) VALUES ('42ccd2ad-5bc2-431c-b6a6-95f7fdbcc81b', 'true', 'display.on.consent.screen');
INSERT INTO public.client_scope_attributes (scope_id, value, name) VALUES ('42ccd2ad-5bc2-431c-b6a6-95f7fdbcc81b', '${emailScopeConsentText}', 'consent.screen.text');
INSERT INTO public.client_scope_attributes (scope_id, value, name) VALUES ('42ccd2ad-5bc2-431c-b6a6-95f7fdbcc81b', 'true', 'include.in.token.scope');
INSERT INTO public.client_scope_attributes (scope_id, value, name) VALUES ('e3e1bbcd-c40e-4221-855c-eb3562c6b18e', 'true', 'display.on.consent.screen');
INSERT INTO public.client_scope_attributes (scope_id, value, name) VALUES ('e3e1bbcd-c40e-4221-855c-eb3562c6b18e', '${addressScopeConsentText}', 'consent.screen.text');
INSERT INTO public.client_scope_attributes (scope_id, value, name) VALUES ('e3e1bbcd-c40e-4221-855c-eb3562c6b18e', 'true', 'include.in.token.scope');
INSERT INTO public.client_scope_attributes (scope_id, value, name) VALUES ('ef3c3a3a-c8a3-4f99-9596-c4e31bdeb40d', 'true', 'display.on.consent.screen');
INSERT INTO public.client_scope_attributes (scope_id, value, name) VALUES ('ef3c3a3a-c8a3-4f99-9596-c4e31bdeb40d', '${phoneScopeConsentText}', 'consent.screen.text');
INSERT INTO public.client_scope_attributes (scope_id, value, name) VALUES ('ef3c3a3a-c8a3-4f99-9596-c4e31bdeb40d', 'true', 'include.in.token.scope');
INSERT INTO public.client_scope_attributes (scope_id, value, name) VALUES ('7d5439b1-3729-45d7-98dc-1d445941ec66', 'true', 'display.on.consent.screen');
INSERT INTO public.client_scope_attributes (scope_id, value, name) VALUES ('7d5439b1-3729-45d7-98dc-1d445941ec66', '${rolesScopeConsentText}', 'consent.screen.text');
INSERT INTO public.client_scope_attributes (scope_id, value, name) VALUES ('7d5439b1-3729-45d7-98dc-1d445941ec66', 'false', 'include.in.token.scope');
INSERT INTO public.client_scope_attributes (scope_id, value, name) VALUES ('ae057e8c-8740-4458-b6ea-bc95ab61f78f', 'false', 'display.on.consent.screen');
INSERT INTO public.client_scope_attributes (scope_id, value, name) VALUES ('ae057e8c-8740-4458-b6ea-bc95ab61f78f', '', 'consent.screen.text');
INSERT INTO public.client_scope_attributes (scope_id, value, name) VALUES ('ae057e8c-8740-4458-b6ea-bc95ab61f78f', 'false', 'include.in.token.scope');
INSERT INTO public.client_scope_attributes (scope_id, value, name) VALUES ('a493c620-e1ae-4adb-a717-acb8ef2fc101', 'false', 'display.on.consent.screen');
INSERT INTO public.client_scope_attributes (scope_id, value, name) VALUES ('a493c620-e1ae-4adb-a717-acb8ef2fc101', 'true', 'include.in.token.scope');
INSERT INTO public.client_scope_attributes (scope_id, value, name) VALUES ('550c6fe9-dcf4-456b-9fc7-8775e4508881', 'true', 'display.on.consent.screen');
INSERT INTO public.client_scope_attributes (scope_id, value, name) VALUES ('550c6fe9-dcf4-456b-9fc7-8775e4508881', '${offlineAccessScopeConsentText}', 'consent.screen.text');
INSERT INTO public.client_scope_attributes (scope_id, value, name) VALUES ('cf33b05c-c77a-4266-bbde-e819a3335742', 'true', 'display.on.consent.screen');
INSERT INTO public.client_scope_attributes (scope_id, value, name) VALUES ('cf33b05c-c77a-4266-bbde-e819a3335742', '${samlRoleListScopeConsentText}', 'consent.screen.text');
INSERT INTO public.client_scope_attributes (scope_id, value, name) VALUES ('e89ebe12-37cd-45f1-98a7-ab0c71a70db1', 'true', 'display.on.consent.screen');
INSERT INTO public.client_scope_attributes (scope_id, value, name) VALUES ('e89ebe12-37cd-45f1-98a7-ab0c71a70db1', '${profileScopeConsentText}', 'consent.screen.text');
INSERT INTO public.client_scope_attributes (scope_id, value, name) VALUES ('e89ebe12-37cd-45f1-98a7-ab0c71a70db1', 'true', 'include.in.token.scope');
INSERT INTO public.client_scope_attributes (scope_id, value, name) VALUES ('7708a8c8-6905-4925-bb27-38254d555ec9', 'true', 'display.on.consent.screen');
INSERT INTO public.client_scope_attributes (scope_id, value, name) VALUES ('7708a8c8-6905-4925-bb27-38254d555ec9', '${emailScopeConsentText}', 'consent.screen.text');
INSERT INTO public.client_scope_attributes (scope_id, value, name) VALUES ('7708a8c8-6905-4925-bb27-38254d555ec9', 'true', 'include.in.token.scope');
INSERT INTO public.client_scope_attributes (scope_id, value, name) VALUES ('223d68bc-5543-458b-920f-4f1c97cf5862', 'true', 'display.on.consent.screen');
INSERT INTO public.client_scope_attributes (scope_id, value, name) VALUES ('223d68bc-5543-458b-920f-4f1c97cf5862', '${addressScopeConsentText}', 'consent.screen.text');
INSERT INTO public.client_scope_attributes (scope_id, value, name) VALUES ('223d68bc-5543-458b-920f-4f1c97cf5862', 'true', 'include.in.token.scope');
INSERT INTO public.client_scope_attributes (scope_id, value, name) VALUES ('5ce90d42-9e1b-421e-a056-49be89e756f3', 'true', 'display.on.consent.screen');
INSERT INTO public.client_scope_attributes (scope_id, value, name) VALUES ('5ce90d42-9e1b-421e-a056-49be89e756f3', '${phoneScopeConsentText}', 'consent.screen.text');
INSERT INTO public.client_scope_attributes (scope_id, value, name) VALUES ('5ce90d42-9e1b-421e-a056-49be89e756f3', 'true', 'include.in.token.scope');
INSERT INTO public.client_scope_attributes (scope_id, value, name) VALUES ('ed8fd77d-438e-4b08-8588-5a720950bde6', 'true', 'display.on.consent.screen');
INSERT INTO public.client_scope_attributes (scope_id, value, name) VALUES ('ed8fd77d-438e-4b08-8588-5a720950bde6', '${rolesScopeConsentText}', 'consent.screen.text');
INSERT INTO public.client_scope_attributes (scope_id, value, name) VALUES ('60b1e0fd-e5d0-4e3a-b50f-36af09c7e718', 'false', 'display.on.consent.screen');
INSERT INTO public.client_scope_attributes (scope_id, value, name) VALUES ('60b1e0fd-e5d0-4e3a-b50f-36af09c7e718', '', 'consent.screen.text');
INSERT INTO public.client_scope_attributes (scope_id, value, name) VALUES ('60b1e0fd-e5d0-4e3a-b50f-36af09c7e718', 'false', 'include.in.token.scope');
INSERT INTO public.client_scope_attributes (scope_id, value, name) VALUES ('936de1ec-a1af-453f-8056-69bce86fa57e', 'false', 'display.on.consent.screen');
INSERT INTO public.client_scope_attributes (scope_id, value, name) VALUES ('936de1ec-a1af-453f-8056-69bce86fa57e', 'true', 'include.in.token.scope');
INSERT INTO public.client_scope_attributes (scope_id, value, name) VALUES ('ed8fd77d-438e-4b08-8588-5a720950bde6', 'true', 'include.in.token.scope');


--
-- Data for Name: client_scope_client; Type: TABLE DATA; Schema: public; Owner: keycloak
--

INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('28f72ae4-7c66-471d-8b7e-bbc918dda730', '2e8cd5e6-27f8-4cc2-895e-c30301a65beb', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('bf51d400-b187-4020-a7fb-588641e9128f', '2e8cd5e6-27f8-4cc2-895e-c30301a65beb', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('9319412d-a30e-4c17-87d6-03b80dff2ccd', '2e8cd5e6-27f8-4cc2-895e-c30301a65beb', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('25deb158-90c7-4344-aede-76e0170e6671', '2e8cd5e6-27f8-4cc2-895e-c30301a65beb', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('cb4f8d2d-4a93-4e80-8abb-0e7ad3d490c3', '2e8cd5e6-27f8-4cc2-895e-c30301a65beb', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('18678e6a-e7be-4021-9287-1f173a26271b', '2e8cd5e6-27f8-4cc2-895e-c30301a65beb', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('28f72ae4-7c66-471d-8b7e-bbc918dda730', '4ca8a7dd-e3f3-41ef-9aa5-a9b8ba4f0530', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('28f72ae4-7c66-471d-8b7e-bbc918dda730', '42ccd2ad-5bc2-431c-b6a6-95f7fdbcc81b', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('28f72ae4-7c66-471d-8b7e-bbc918dda730', '7d5439b1-3729-45d7-98dc-1d445941ec66', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('28f72ae4-7c66-471d-8b7e-bbc918dda730', 'ae057e8c-8740-4458-b6ea-bc95ab61f78f', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('bf51d400-b187-4020-a7fb-588641e9128f', '4ca8a7dd-e3f3-41ef-9aa5-a9b8ba4f0530', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('bf51d400-b187-4020-a7fb-588641e9128f', '42ccd2ad-5bc2-431c-b6a6-95f7fdbcc81b', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('bf51d400-b187-4020-a7fb-588641e9128f', '7d5439b1-3729-45d7-98dc-1d445941ec66', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('bf51d400-b187-4020-a7fb-588641e9128f', 'ae057e8c-8740-4458-b6ea-bc95ab61f78f', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('9319412d-a30e-4c17-87d6-03b80dff2ccd', '4ca8a7dd-e3f3-41ef-9aa5-a9b8ba4f0530', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('9319412d-a30e-4c17-87d6-03b80dff2ccd', '42ccd2ad-5bc2-431c-b6a6-95f7fdbcc81b', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('9319412d-a30e-4c17-87d6-03b80dff2ccd', '7d5439b1-3729-45d7-98dc-1d445941ec66', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('9319412d-a30e-4c17-87d6-03b80dff2ccd', 'ae057e8c-8740-4458-b6ea-bc95ab61f78f', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('25deb158-90c7-4344-aede-76e0170e6671', '4ca8a7dd-e3f3-41ef-9aa5-a9b8ba4f0530', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('25deb158-90c7-4344-aede-76e0170e6671', '42ccd2ad-5bc2-431c-b6a6-95f7fdbcc81b', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('25deb158-90c7-4344-aede-76e0170e6671', '7d5439b1-3729-45d7-98dc-1d445941ec66', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('25deb158-90c7-4344-aede-76e0170e6671', 'ae057e8c-8740-4458-b6ea-bc95ab61f78f', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('cb4f8d2d-4a93-4e80-8abb-0e7ad3d490c3', '4ca8a7dd-e3f3-41ef-9aa5-a9b8ba4f0530', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('cb4f8d2d-4a93-4e80-8abb-0e7ad3d490c3', '42ccd2ad-5bc2-431c-b6a6-95f7fdbcc81b', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('cb4f8d2d-4a93-4e80-8abb-0e7ad3d490c3', '7d5439b1-3729-45d7-98dc-1d445941ec66', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('cb4f8d2d-4a93-4e80-8abb-0e7ad3d490c3', 'ae057e8c-8740-4458-b6ea-bc95ab61f78f', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('18678e6a-e7be-4021-9287-1f173a26271b', '4ca8a7dd-e3f3-41ef-9aa5-a9b8ba4f0530', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('18678e6a-e7be-4021-9287-1f173a26271b', '42ccd2ad-5bc2-431c-b6a6-95f7fdbcc81b', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('18678e6a-e7be-4021-9287-1f173a26271b', '7d5439b1-3729-45d7-98dc-1d445941ec66', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('18678e6a-e7be-4021-9287-1f173a26271b', 'ae057e8c-8740-4458-b6ea-bc95ab61f78f', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('28f72ae4-7c66-471d-8b7e-bbc918dda730', 'a493c620-e1ae-4adb-a717-acb8ef2fc101', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('28f72ae4-7c66-471d-8b7e-bbc918dda730', 'ef3c3a3a-c8a3-4f99-9596-c4e31bdeb40d', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('28f72ae4-7c66-471d-8b7e-bbc918dda730', 'e3e1bbcd-c40e-4221-855c-eb3562c6b18e', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('28f72ae4-7c66-471d-8b7e-bbc918dda730', '4035fc15-690d-4c90-b89d-86d01e707f35', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('bf51d400-b187-4020-a7fb-588641e9128f', 'a493c620-e1ae-4adb-a717-acb8ef2fc101', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('bf51d400-b187-4020-a7fb-588641e9128f', 'ef3c3a3a-c8a3-4f99-9596-c4e31bdeb40d', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('bf51d400-b187-4020-a7fb-588641e9128f', 'e3e1bbcd-c40e-4221-855c-eb3562c6b18e', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('bf51d400-b187-4020-a7fb-588641e9128f', '4035fc15-690d-4c90-b89d-86d01e707f35', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('9319412d-a30e-4c17-87d6-03b80dff2ccd', 'a493c620-e1ae-4adb-a717-acb8ef2fc101', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('9319412d-a30e-4c17-87d6-03b80dff2ccd', 'ef3c3a3a-c8a3-4f99-9596-c4e31bdeb40d', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('9319412d-a30e-4c17-87d6-03b80dff2ccd', 'e3e1bbcd-c40e-4221-855c-eb3562c6b18e', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('9319412d-a30e-4c17-87d6-03b80dff2ccd', '4035fc15-690d-4c90-b89d-86d01e707f35', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('25deb158-90c7-4344-aede-76e0170e6671', 'a493c620-e1ae-4adb-a717-acb8ef2fc101', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('25deb158-90c7-4344-aede-76e0170e6671', 'ef3c3a3a-c8a3-4f99-9596-c4e31bdeb40d', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('25deb158-90c7-4344-aede-76e0170e6671', 'e3e1bbcd-c40e-4221-855c-eb3562c6b18e', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('25deb158-90c7-4344-aede-76e0170e6671', '4035fc15-690d-4c90-b89d-86d01e707f35', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('cb4f8d2d-4a93-4e80-8abb-0e7ad3d490c3', 'a493c620-e1ae-4adb-a717-acb8ef2fc101', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('cb4f8d2d-4a93-4e80-8abb-0e7ad3d490c3', 'ef3c3a3a-c8a3-4f99-9596-c4e31bdeb40d', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('cb4f8d2d-4a93-4e80-8abb-0e7ad3d490c3', 'e3e1bbcd-c40e-4221-855c-eb3562c6b18e', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('cb4f8d2d-4a93-4e80-8abb-0e7ad3d490c3', '4035fc15-690d-4c90-b89d-86d01e707f35', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('18678e6a-e7be-4021-9287-1f173a26271b', 'a493c620-e1ae-4adb-a717-acb8ef2fc101', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('18678e6a-e7be-4021-9287-1f173a26271b', 'ef3c3a3a-c8a3-4f99-9596-c4e31bdeb40d', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('18678e6a-e7be-4021-9287-1f173a26271b', 'e3e1bbcd-c40e-4221-855c-eb3562c6b18e', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('18678e6a-e7be-4021-9287-1f173a26271b', '4035fc15-690d-4c90-b89d-86d01e707f35', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('1fa12044-615a-4737-ba5e-e10a39858b63', '2e8cd5e6-27f8-4cc2-895e-c30301a65beb', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('1fa12044-615a-4737-ba5e-e10a39858b63', '4ca8a7dd-e3f3-41ef-9aa5-a9b8ba4f0530', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('1fa12044-615a-4737-ba5e-e10a39858b63', '42ccd2ad-5bc2-431c-b6a6-95f7fdbcc81b', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('1fa12044-615a-4737-ba5e-e10a39858b63', '7d5439b1-3729-45d7-98dc-1d445941ec66', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('1fa12044-615a-4737-ba5e-e10a39858b63', 'ae057e8c-8740-4458-b6ea-bc95ab61f78f', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('1fa12044-615a-4737-ba5e-e10a39858b63', 'a493c620-e1ae-4adb-a717-acb8ef2fc101', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('1fa12044-615a-4737-ba5e-e10a39858b63', 'ef3c3a3a-c8a3-4f99-9596-c4e31bdeb40d', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('1fa12044-615a-4737-ba5e-e10a39858b63', 'e3e1bbcd-c40e-4221-855c-eb3562c6b18e', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('1fa12044-615a-4737-ba5e-e10a39858b63', '4035fc15-690d-4c90-b89d-86d01e707f35', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('c90bc19b-2277-43d0-b27a-882fdb8779e3', 'cf33b05c-c77a-4266-bbde-e819a3335742', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('dd4f6499-c3e0-43e9-96cc-1e833a27a1ba', 'cf33b05c-c77a-4266-bbde-e819a3335742', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('e2295a8a-b384-43e1-adb1-4bddd23de775', 'cf33b05c-c77a-4266-bbde-e819a3335742', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('918f70c0-ecb3-4ba3-a077-bee815a49fac', 'cf33b05c-c77a-4266-bbde-e819a3335742', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('1d9abed0-0453-4d4f-bdde-693069cb1b65', 'cf33b05c-c77a-4266-bbde-e819a3335742', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('4da87dbe-d327-42f2-a78a-f0599d38bfd9', 'cf33b05c-c77a-4266-bbde-e819a3335742', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('c90bc19b-2277-43d0-b27a-882fdb8779e3', '60b1e0fd-e5d0-4e3a-b50f-36af09c7e718', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('c90bc19b-2277-43d0-b27a-882fdb8779e3', 'ed8fd77d-438e-4b08-8588-5a720950bde6', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('c90bc19b-2277-43d0-b27a-882fdb8779e3', '7708a8c8-6905-4925-bb27-38254d555ec9', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('c90bc19b-2277-43d0-b27a-882fdb8779e3', 'e89ebe12-37cd-45f1-98a7-ab0c71a70db1', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('dd4f6499-c3e0-43e9-96cc-1e833a27a1ba', '60b1e0fd-e5d0-4e3a-b50f-36af09c7e718', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('dd4f6499-c3e0-43e9-96cc-1e833a27a1ba', 'ed8fd77d-438e-4b08-8588-5a720950bde6', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('dd4f6499-c3e0-43e9-96cc-1e833a27a1ba', '7708a8c8-6905-4925-bb27-38254d555ec9', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('dd4f6499-c3e0-43e9-96cc-1e833a27a1ba', 'e89ebe12-37cd-45f1-98a7-ab0c71a70db1', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('e2295a8a-b384-43e1-adb1-4bddd23de775', '60b1e0fd-e5d0-4e3a-b50f-36af09c7e718', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('e2295a8a-b384-43e1-adb1-4bddd23de775', 'ed8fd77d-438e-4b08-8588-5a720950bde6', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('e2295a8a-b384-43e1-adb1-4bddd23de775', '7708a8c8-6905-4925-bb27-38254d555ec9', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('e2295a8a-b384-43e1-adb1-4bddd23de775', 'e89ebe12-37cd-45f1-98a7-ab0c71a70db1', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('918f70c0-ecb3-4ba3-a077-bee815a49fac', '60b1e0fd-e5d0-4e3a-b50f-36af09c7e718', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('918f70c0-ecb3-4ba3-a077-bee815a49fac', 'ed8fd77d-438e-4b08-8588-5a720950bde6', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('918f70c0-ecb3-4ba3-a077-bee815a49fac', '7708a8c8-6905-4925-bb27-38254d555ec9', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('918f70c0-ecb3-4ba3-a077-bee815a49fac', 'e89ebe12-37cd-45f1-98a7-ab0c71a70db1', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('1d9abed0-0453-4d4f-bdde-693069cb1b65', '60b1e0fd-e5d0-4e3a-b50f-36af09c7e718', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('1d9abed0-0453-4d4f-bdde-693069cb1b65', 'ed8fd77d-438e-4b08-8588-5a720950bde6', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('1d9abed0-0453-4d4f-bdde-693069cb1b65', '7708a8c8-6905-4925-bb27-38254d555ec9', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('1d9abed0-0453-4d4f-bdde-693069cb1b65', 'e89ebe12-37cd-45f1-98a7-ab0c71a70db1', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('4da87dbe-d327-42f2-a78a-f0599d38bfd9', '60b1e0fd-e5d0-4e3a-b50f-36af09c7e718', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('4da87dbe-d327-42f2-a78a-f0599d38bfd9', 'ed8fd77d-438e-4b08-8588-5a720950bde6', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('4da87dbe-d327-42f2-a78a-f0599d38bfd9', '7708a8c8-6905-4925-bb27-38254d555ec9', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('4da87dbe-d327-42f2-a78a-f0599d38bfd9', 'e89ebe12-37cd-45f1-98a7-ab0c71a70db1', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('c90bc19b-2277-43d0-b27a-882fdb8779e3', '936de1ec-a1af-453f-8056-69bce86fa57e', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('c90bc19b-2277-43d0-b27a-882fdb8779e3', '550c6fe9-dcf4-456b-9fc7-8775e4508881', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('c90bc19b-2277-43d0-b27a-882fdb8779e3', '5ce90d42-9e1b-421e-a056-49be89e756f3', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('c90bc19b-2277-43d0-b27a-882fdb8779e3', '223d68bc-5543-458b-920f-4f1c97cf5862', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('dd4f6499-c3e0-43e9-96cc-1e833a27a1ba', '936de1ec-a1af-453f-8056-69bce86fa57e', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('dd4f6499-c3e0-43e9-96cc-1e833a27a1ba', '550c6fe9-dcf4-456b-9fc7-8775e4508881', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('dd4f6499-c3e0-43e9-96cc-1e833a27a1ba', '5ce90d42-9e1b-421e-a056-49be89e756f3', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('dd4f6499-c3e0-43e9-96cc-1e833a27a1ba', '223d68bc-5543-458b-920f-4f1c97cf5862', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('e2295a8a-b384-43e1-adb1-4bddd23de775', '936de1ec-a1af-453f-8056-69bce86fa57e', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('e2295a8a-b384-43e1-adb1-4bddd23de775', '550c6fe9-dcf4-456b-9fc7-8775e4508881', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('e2295a8a-b384-43e1-adb1-4bddd23de775', '5ce90d42-9e1b-421e-a056-49be89e756f3', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('e2295a8a-b384-43e1-adb1-4bddd23de775', '223d68bc-5543-458b-920f-4f1c97cf5862', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('918f70c0-ecb3-4ba3-a077-bee815a49fac', '936de1ec-a1af-453f-8056-69bce86fa57e', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('918f70c0-ecb3-4ba3-a077-bee815a49fac', '550c6fe9-dcf4-456b-9fc7-8775e4508881', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('918f70c0-ecb3-4ba3-a077-bee815a49fac', '5ce90d42-9e1b-421e-a056-49be89e756f3', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('918f70c0-ecb3-4ba3-a077-bee815a49fac', '223d68bc-5543-458b-920f-4f1c97cf5862', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('1d9abed0-0453-4d4f-bdde-693069cb1b65', '936de1ec-a1af-453f-8056-69bce86fa57e', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('1d9abed0-0453-4d4f-bdde-693069cb1b65', '550c6fe9-dcf4-456b-9fc7-8775e4508881', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('1d9abed0-0453-4d4f-bdde-693069cb1b65', '5ce90d42-9e1b-421e-a056-49be89e756f3', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('1d9abed0-0453-4d4f-bdde-693069cb1b65', '223d68bc-5543-458b-920f-4f1c97cf5862', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('4da87dbe-d327-42f2-a78a-f0599d38bfd9', '936de1ec-a1af-453f-8056-69bce86fa57e', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('4da87dbe-d327-42f2-a78a-f0599d38bfd9', '550c6fe9-dcf4-456b-9fc7-8775e4508881', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('4da87dbe-d327-42f2-a78a-f0599d38bfd9', '5ce90d42-9e1b-421e-a056-49be89e756f3', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('4da87dbe-d327-42f2-a78a-f0599d38bfd9', '223d68bc-5543-458b-920f-4f1c97cf5862', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('7705e780-e66a-42e0-b37b-dd00e9db30bc', 'cf33b05c-c77a-4266-bbde-e819a3335742', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('7705e780-e66a-42e0-b37b-dd00e9db30bc', '60b1e0fd-e5d0-4e3a-b50f-36af09c7e718', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('7705e780-e66a-42e0-b37b-dd00e9db30bc', 'ed8fd77d-438e-4b08-8588-5a720950bde6', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('7705e780-e66a-42e0-b37b-dd00e9db30bc', '7708a8c8-6905-4925-bb27-38254d555ec9', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('7705e780-e66a-42e0-b37b-dd00e9db30bc', 'e89ebe12-37cd-45f1-98a7-ab0c71a70db1', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('7705e780-e66a-42e0-b37b-dd00e9db30bc', '936de1ec-a1af-453f-8056-69bce86fa57e', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('7705e780-e66a-42e0-b37b-dd00e9db30bc', '550c6fe9-dcf4-456b-9fc7-8775e4508881', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('7705e780-e66a-42e0-b37b-dd00e9db30bc', '5ce90d42-9e1b-421e-a056-49be89e756f3', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('7705e780-e66a-42e0-b37b-dd00e9db30bc', '223d68bc-5543-458b-920f-4f1c97cf5862', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('b7f813e1-5e4c-40ae-94f4-405af644943e', 'cf33b05c-c77a-4266-bbde-e819a3335742', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('b7f813e1-5e4c-40ae-94f4-405af644943e', '60b1e0fd-e5d0-4e3a-b50f-36af09c7e718', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('b7f813e1-5e4c-40ae-94f4-405af644943e', 'ed8fd77d-438e-4b08-8588-5a720950bde6', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('b7f813e1-5e4c-40ae-94f4-405af644943e', '7708a8c8-6905-4925-bb27-38254d555ec9', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('b7f813e1-5e4c-40ae-94f4-405af644943e', 'e89ebe12-37cd-45f1-98a7-ab0c71a70db1', true);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('b7f813e1-5e4c-40ae-94f4-405af644943e', '936de1ec-a1af-453f-8056-69bce86fa57e', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('b7f813e1-5e4c-40ae-94f4-405af644943e', '550c6fe9-dcf4-456b-9fc7-8775e4508881', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('b7f813e1-5e4c-40ae-94f4-405af644943e', '5ce90d42-9e1b-421e-a056-49be89e756f3', false);
INSERT INTO public.client_scope_client (client_id, scope_id, default_scope) VALUES ('b7f813e1-5e4c-40ae-94f4-405af644943e', '223d68bc-5543-458b-920f-4f1c97cf5862', false);


--
-- Data for Name: client_scope_role_mapping; Type: TABLE DATA; Schema: public; Owner: keycloak
--

INSERT INTO public.client_scope_role_mapping (scope_id, role_id) VALUES ('4035fc15-690d-4c90-b89d-86d01e707f35', 'f06b8a30-ffea-4f78-9fdb-415af36b8a8c');
INSERT INTO public.client_scope_role_mapping (scope_id, role_id) VALUES ('550c6fe9-dcf4-456b-9fc7-8775e4508881', 'acee9c84-4764-4c5f-81d5-346c06a50590');


--
-- Data for Name: client_session; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: client_session_auth_status; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: client_session_note; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: client_session_prot_mapper; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: client_session_role; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: client_user_session_note; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: component; Type: TABLE DATA; Schema: public; Owner: keycloak
--

INSERT INTO public.component (id, name, parent_id, provider_id, provider_type, realm_id, sub_type) VALUES ('9af8fb4f-acd8-439b-b741-ddf7718b721d', 'Trusted Hosts', 'master', 'trusted-hosts', 'org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy', 'master', 'anonymous');
INSERT INTO public.component (id, name, parent_id, provider_id, provider_type, realm_id, sub_type) VALUES ('07c9853f-6d7f-42af-ae1c-9eed1adc6a29', 'Consent Required', 'master', 'consent-required', 'org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy', 'master', 'anonymous');
INSERT INTO public.component (id, name, parent_id, provider_id, provider_type, realm_id, sub_type) VALUES ('9283df27-6666-418b-88a6-1724e9ec3023', 'Full Scope Disabled', 'master', 'scope', 'org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy', 'master', 'anonymous');
INSERT INTO public.component (id, name, parent_id, provider_id, provider_type, realm_id, sub_type) VALUES ('9f07e69f-d794-47cf-976b-27b1208d6b45', 'Max Clients Limit', 'master', 'max-clients', 'org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy', 'master', 'anonymous');
INSERT INTO public.component (id, name, parent_id, provider_id, provider_type, realm_id, sub_type) VALUES ('c4ccbf30-ec90-4aac-adeb-4ca9b614f20f', 'Allowed Protocol Mapper Types', 'master', 'allowed-protocol-mappers', 'org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy', 'master', 'anonymous');
INSERT INTO public.component (id, name, parent_id, provider_id, provider_type, realm_id, sub_type) VALUES ('357360fd-40c1-425a-9fa6-a4f80ebfadf9', 'Allowed Client Scopes', 'master', 'allowed-client-templates', 'org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy', 'master', 'anonymous');
INSERT INTO public.component (id, name, parent_id, provider_id, provider_type, realm_id, sub_type) VALUES ('b2da7a95-28a9-4242-96cf-845920af1789', 'Allowed Protocol Mapper Types', 'master', 'allowed-protocol-mappers', 'org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy', 'master', 'authenticated');
INSERT INTO public.component (id, name, parent_id, provider_id, provider_type, realm_id, sub_type) VALUES ('ce7d4e29-4014-40b8-bee2-e99fff39d9d8', 'Allowed Client Scopes', 'master', 'allowed-client-templates', 'org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy', 'master', 'authenticated');
INSERT INTO public.component (id, name, parent_id, provider_id, provider_type, realm_id, sub_type) VALUES ('5881528e-30de-4516-a50c-ba304f2f5764', 'fallback-HS256', 'master', 'hmac-generated', 'org.keycloak.keys.KeyProvider', 'master', NULL);
INSERT INTO public.component (id, name, parent_id, provider_id, provider_type, realm_id, sub_type) VALUES ('fcdc4ff7-a208-4c05-adf1-5eaef87c48e7', 'fallback-RS256', 'master', 'rsa-generated', 'org.keycloak.keys.KeyProvider', 'master', NULL);
INSERT INTO public.component (id, name, parent_id, provider_id, provider_type, realm_id, sub_type) VALUES ('3fc765c1-bd5c-43bc-8289-19d8d6929c19', 'rsa-generated', 'Pigeon', 'rsa-generated', 'org.keycloak.keys.KeyProvider', 'Pigeon', NULL);
INSERT INTO public.component (id, name, parent_id, provider_id, provider_type, realm_id, sub_type) VALUES ('4eb5ced3-a702-4e7a-bef7-480296a5b6d4', 'hmac-generated', 'Pigeon', 'hmac-generated', 'org.keycloak.keys.KeyProvider', 'Pigeon', NULL);
INSERT INTO public.component (id, name, parent_id, provider_id, provider_type, realm_id, sub_type) VALUES ('cf60dcde-9d8f-4f87-a716-830aefb6807e', 'aes-generated', 'Pigeon', 'aes-generated', 'org.keycloak.keys.KeyProvider', 'Pigeon', NULL);
INSERT INTO public.component (id, name, parent_id, provider_id, provider_type, realm_id, sub_type) VALUES ('8386f149-2d1b-4b50-86af-9c37499b4774', 'Trusted Hosts', 'Pigeon', 'trusted-hosts', 'org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy', 'Pigeon', 'anonymous');
INSERT INTO public.component (id, name, parent_id, provider_id, provider_type, realm_id, sub_type) VALUES ('7f8ad684-b5db-47dc-8233-fd132b073c27', 'Consent Required', 'Pigeon', 'consent-required', 'org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy', 'Pigeon', 'anonymous');
INSERT INTO public.component (id, name, parent_id, provider_id, provider_type, realm_id, sub_type) VALUES ('3f08bf46-3a1c-4969-a806-facbcd28e435', 'Full Scope Disabled', 'Pigeon', 'scope', 'org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy', 'Pigeon', 'anonymous');
INSERT INTO public.component (id, name, parent_id, provider_id, provider_type, realm_id, sub_type) VALUES ('18ff247c-59dc-4397-ad77-4deb313bab30', 'Max Clients Limit', 'Pigeon', 'max-clients', 'org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy', 'Pigeon', 'anonymous');
INSERT INTO public.component (id, name, parent_id, provider_id, provider_type, realm_id, sub_type) VALUES ('8bc505a9-42ed-4e95-92ce-13ba7bfb761a', 'Allowed Protocol Mapper Types', 'Pigeon', 'allowed-protocol-mappers', 'org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy', 'Pigeon', 'anonymous');
INSERT INTO public.component (id, name, parent_id, provider_id, provider_type, realm_id, sub_type) VALUES ('b7d07922-2fd8-4f19-8643-457abf8512a5', 'Allowed Client Scopes', 'Pigeon', 'allowed-client-templates', 'org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy', 'Pigeon', 'anonymous');
INSERT INTO public.component (id, name, parent_id, provider_id, provider_type, realm_id, sub_type) VALUES ('420615ee-10ea-4c36-b088-af4346d0785e', 'Allowed Protocol Mapper Types', 'Pigeon', 'allowed-protocol-mappers', 'org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy', 'Pigeon', 'authenticated');
INSERT INTO public.component (id, name, parent_id, provider_id, provider_type, realm_id, sub_type) VALUES ('1c861e95-a547-4e97-b047-8d09a975e041', 'Allowed Client Scopes', 'Pigeon', 'allowed-client-templates', 'org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy', 'Pigeon', 'authenticated');


--
-- Data for Name: component_config; Type: TABLE DATA; Schema: public; Owner: keycloak
--

INSERT INTO public.component_config (id, component_id, name, value) VALUES ('55038221-c17b-41fe-a804-bd1ee0b27640', '357360fd-40c1-425a-9fa6-a4f80ebfadf9', 'allow-default-scopes', 'true');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('a01b2d5f-0009-4942-8b14-f532e2b4fdd9', 'b2da7a95-28a9-4242-96cf-845920af1789', 'allowed-protocol-mapper-types', 'oidc-usermodel-attribute-mapper');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('f7089d0e-4ea3-4680-8323-e926e32e9173', 'b2da7a95-28a9-4242-96cf-845920af1789', 'allowed-protocol-mapper-types', 'saml-user-property-mapper');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('8686eb72-ce92-4dfe-8eed-b1bbc6b96c7b', 'b2da7a95-28a9-4242-96cf-845920af1789', 'allowed-protocol-mapper-types', 'saml-user-attribute-mapper');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('34c95017-0502-40be-9c4e-a3ca1615dcbe', 'b2da7a95-28a9-4242-96cf-845920af1789', 'allowed-protocol-mapper-types', 'oidc-address-mapper');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('ba10c26f-28e3-4c8c-a110-f451f786ab81', 'b2da7a95-28a9-4242-96cf-845920af1789', 'allowed-protocol-mapper-types', 'oidc-sha256-pairwise-sub-mapper');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('e2c895fe-da3a-461b-bb7b-3d90906fcd73', 'b2da7a95-28a9-4242-96cf-845920af1789', 'allowed-protocol-mapper-types', 'oidc-usermodel-property-mapper');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('67bc3102-81a9-42f8-bc3f-d40381a2ac15', 'b2da7a95-28a9-4242-96cf-845920af1789', 'allowed-protocol-mapper-types', 'oidc-full-name-mapper');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('1eba6d2e-2232-4aa9-b3e1-abc89f49a24e', 'b2da7a95-28a9-4242-96cf-845920af1789', 'allowed-protocol-mapper-types', 'saml-role-list-mapper');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('e41cca42-fda4-4074-b9d0-2cf71d360b6a', '9af8fb4f-acd8-439b-b741-ddf7718b721d', 'host-sending-registration-request-must-match', 'true');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('01c9af77-6008-440d-bc24-754e123d39c9', '9af8fb4f-acd8-439b-b741-ddf7718b721d', 'client-uris-must-match', 'true');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('c55d3abc-fe70-4d69-bc8d-576ddb0fe54d', 'c4ccbf30-ec90-4aac-adeb-4ca9b614f20f', 'allowed-protocol-mapper-types', 'oidc-full-name-mapper');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('eb274eba-b799-46fa-b7af-1c1469a4b6b3', 'c4ccbf30-ec90-4aac-adeb-4ca9b614f20f', 'allowed-protocol-mapper-types', 'oidc-sha256-pairwise-sub-mapper');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('d1c95138-796e-40f9-b8ae-f8b3eba0681b', 'c4ccbf30-ec90-4aac-adeb-4ca9b614f20f', 'allowed-protocol-mapper-types', 'oidc-usermodel-property-mapper');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('f4c8c072-45d4-4610-a928-fdc7d5e9cdc0', 'c4ccbf30-ec90-4aac-adeb-4ca9b614f20f', 'allowed-protocol-mapper-types', 'saml-user-property-mapper');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('6a400348-6ee2-47fb-8931-9e2c54211811', 'c4ccbf30-ec90-4aac-adeb-4ca9b614f20f', 'allowed-protocol-mapper-types', 'saml-user-attribute-mapper');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('a67fed2b-d603-4df4-9ada-4697866cb760', 'c4ccbf30-ec90-4aac-adeb-4ca9b614f20f', 'allowed-protocol-mapper-types', 'oidc-address-mapper');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('7d79124c-0f2b-46e9-8cda-c55c216e4834', 'c4ccbf30-ec90-4aac-adeb-4ca9b614f20f', 'allowed-protocol-mapper-types', 'saml-role-list-mapper');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('06053597-1a57-4f63-bb49-fb93e4160ede', 'c4ccbf30-ec90-4aac-adeb-4ca9b614f20f', 'allowed-protocol-mapper-types', 'oidc-usermodel-attribute-mapper');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('6ebfe30a-0a37-4560-8bc8-6eb0bd6e8b74', '9f07e69f-d794-47cf-976b-27b1208d6b45', 'max-clients', '200');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('f2bdca0e-20fc-4e88-907f-4511ce39c9e7', 'ce7d4e29-4014-40b8-bee2-e99fff39d9d8', 'allow-default-scopes', 'true');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('e6f6ff31-f56c-4852-a71a-51c011fb19f3', '5881528e-30de-4516-a50c-ba304f2f5764', 'priority', '-100');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('a4973713-a3fe-411f-a005-6ed98b1dd512', '5881528e-30de-4516-a50c-ba304f2f5764', 'algorithm', 'HS256');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('93b6b396-2bd7-4e09-859a-7d1f66648721', '5881528e-30de-4516-a50c-ba304f2f5764', 'secret', '2VzR_fuOEq2X7V5P4BQjCsRaE3cS9XoF4Q3nJ4VZREzGLEOqoEXvYW2k3EiVmCW0q-i5SVpN-yUL2HcN-D6b0g');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('8187f9b4-e0c1-4c4f-af73-477a8eca2d1d', '5881528e-30de-4516-a50c-ba304f2f5764', 'kid', '5a28a77d-bc92-45f2-b35f-0a31655e560e');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('5eb8805b-0a2b-42d7-9926-5a92d29e9657', 'fcdc4ff7-a208-4c05-adf1-5eaef87c48e7', 'certificate', 'MIICmzCCAYMCBgF0ztQo7zANBgkqhkiG9w0BAQsFADARMQ8wDQYDVQQDDAZtYXN0ZXIwHhcNMjAwOTI3MDkwOTA0WhcNMzAwOTI3MDkxMDQ0WjARMQ8wDQYDVQQDDAZtYXN0ZXIwggEiMA0GCSqGSIb3DQEBAQUAA4IBDwAwggEKAoIBAQCtR8WDwVrCJbrfLfbvmjhlyph3Za9NQgsNQwl4c41efQRxzjSIjJ6BBZmGZV9/dv9QKRzW4WJsT5rUKk/IrJjbR98+YWnVOGq8jl+cWbn7FwUvadr/fA3Nt15T3SwnT7AbWiNlR2VmVhGcQxM/kRez+45c0nioXmEKE6AbVmcryIZNZ2b0rA71g/VOiRMdoLWhQkbjdjKGXtHdPeN2Thlo1PLa/14q9I+h7w3vkWrmOPN2WYk61Ih1pCkjoBqWB7lq0uPYlN5SIML7oukn2CugC75tPVxKlssEhflROLWR0bkoRTj9sJYOlZdS7PfIts6oI0t7dxTuCD64Cde3F/dVAgMBAAEwDQYJKoZIhvcNAQELBQADggEBAIwtjA/mUIqtPtYWY4XarE06MkbAFaFxabLMVcpgjD6upyQYzvMdyApOknQbrDZv/5PzEToW5D6KBWRy3faPxObbIePVj3jk6w6LUt4x6TZLdtolV5lS9mj1UPfYrAM88Q4slfoxvF2yLJjH4WSYF6Sdc/SGF95ZDBNsk5D41vrCbOXPJ/hjViB7WR0Nrgd3ekGnl29hD6t/aexeEbJRj2snwpoEuWaRTwXOhaij0+EqB5W80uFroB4fthd83zmRT4RK8mL25lBRfusLkDpnu0BlHt6AFPPApNA/4ZBstn8wrCQLITxvIWvJG72mI7j+RS8EkoEnh/1RK5SGIcoMEiY=');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('f0eca42c-1c6e-4de3-9a39-108489847804', 'fcdc4ff7-a208-4c05-adf1-5eaef87c48e7', 'priority', '-100');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('07c881cb-be79-4067-905c-073fca071ef5', 'fcdc4ff7-a208-4c05-adf1-5eaef87c48e7', 'algorithm', 'RS256');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('6ab3e363-40bd-416c-9b30-7c18474472ec', 'fcdc4ff7-a208-4c05-adf1-5eaef87c48e7', 'privateKey', 'MIIEowIBAAKCAQEArUfFg8FawiW63y3275o4ZcqYd2WvTUILDUMJeHONXn0Ecc40iIyegQWZhmVff3b/UCkc1uFibE+a1CpPyKyY20ffPmFp1ThqvI5fnFm5+xcFL2na/3wNzbdeU90sJ0+wG1ojZUdlZlYRnEMTP5EXs/uOXNJ4qF5hChOgG1ZnK8iGTWdm9KwO9YP1TokTHaC1oUJG43Yyhl7R3T3jdk4ZaNTy2v9eKvSPoe8N75Fq5jjzdlmJOtSIdaQpI6Aalge5atLj2JTeUiDC+6LpJ9groAu+bT1cSpbLBIX5UTi1kdG5KEU4/bCWDpWXUuz3yLbOqCNLe3cU7gg+uAnXtxf3VQIDAQABAoIBACnwcxe+lq7i3uXhhCDd3MSWUmyjidhTIcWl8gbbQN4buBWraP+buUlVB6GFq6V4Mbc/HCHODzpT0g+D5ieVzrFUJe49OZZHv12/v9hhxyfEnJarMjwf1F90ADqgD228Vc1o9aQvsZUhQ8XkXiZGgcwoGH7S2i02GpqLwXacZQAtc/nULzTIaKmYXI5CBFwKzZ9C1zcyeLwGHrxbCiaA4aPDvMkgTXW/OQVNHPocDSajCQHpPKj2S7+wmYXsrfJea8MiudAehnwoEVr+65MU7L0JDPBGzjw+G03jwPjEZ/urmM7zFL8rEnR+VO4NYWCZK5KOUhZgceIRlnDn+MFArIECgYEA6nLV7PPN3BgKAWhtzTqhdJnvlhStcjvyHwDgDoDOiOK5MwDjfind1a0+xI3WdtQkMvXiNy0pUJmBgk8AlprQXM7tVw++GPmTpfiplagTSdwC/5S+tbNUV8/tZqjgaxiTKKGEWp8e0PJMn5JQ4FHxv2WY/mLyqSqIql99g6sdozECgYEAvTV+cqkb9MswteoRSfwwEHsZIW0t6anj7D5/GkzkPRLickXms/nIaBbeiX/MEqjRdQ1K9fW8L2c3pTVLLJY2EYlcan3BAWeuTauXg263z+JY1CDFK7jroOEjpYg0pLkIhdVaY71fvpjmNIbDB1M477IxZWPg9XzArUHAwP+4pWUCgYAubi2lrqb/Rpd8reTI9yqQgAftzgyHig2qTC8TUDkW7OfGjQ+ApePz9Epw/LITeHHu0blKOhxrhOscFm9EZEaNisGAM3LvWUX/YZ6cL9waDYNegGPAclJqzZfzc9B2BTjnnA0tMUQWF1ZLZ9uygSgCQqmo/4mVLQJB04V09Qd6kQKBgEz7u/QZHFfQaIRLtTceFcxO2Z3BF2IwDp1rnDluOZsj2ODX0hM+OS0oyOi3B6g76eUvQGWs0yGSZJCii3CbuWoPMnvdqK7SqZfOjjoazU0W8j91CeRNPAncMK3EKm8vHemeMkXMom0hNuD+R9HuKYdVQEXZiok3dgnIbA3avh0FAoGBANzsBKH03I0i6EPVYcJTuSWtVpAGRiFyMEbLb8j99/7uloSdb+FWb+U4W1YkSdSAM2JClUEwLLF5esDMtXz5gI9bWRxYv6wkjbulZ3FA5e5sXa8eIbVCPqXz5PPwSpFGyUOQaJt71iLKeIA+m3C6Li2WjVRvQfVq7ukKr5P7iytb');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('f618c160-0316-4b3c-82db-afa1ea6f4ca3', 'cf60dcde-9d8f-4f87-a716-830aefb6807e', 'secret', 'UACgsLbSBO0bt6gGZ5ce0A');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('adcad16f-4282-4eac-abfd-d988bc481e26', 'cf60dcde-9d8f-4f87-a716-830aefb6807e', 'kid', '06d02229-cad9-4189-ac51-2620131c3f93');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('305b633b-567d-4119-914e-084f15fa0091', 'cf60dcde-9d8f-4f87-a716-830aefb6807e', 'priority', '100');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('1797eed8-89b4-4c75-bf14-6a7a0241e294', '4eb5ced3-a702-4e7a-bef7-480296a5b6d4', 'priority', '100');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('eefe8d76-a000-4d1a-b58e-16eac3347c1b', '4eb5ced3-a702-4e7a-bef7-480296a5b6d4', 'secret', 'UtacrXzJoloNcOyIg8J_h-6-BvIrnlxS7Vc3ZaAKEfBWPloq86YVdEvhNY0zPRpaidbLMM-nyik_Uk6LG_1z-g');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('8fc96586-64e5-44f6-ab7d-cbe5715566ef', '4eb5ced3-a702-4e7a-bef7-480296a5b6d4', 'algorithm', 'HS256');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('d018e7e1-9224-4607-980c-a5094423e115', '4eb5ced3-a702-4e7a-bef7-480296a5b6d4', 'kid', 'ba788427-5a2d-4405-8cbb-c8fb6632dcee');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('2cf038fb-ef09-45d3-9a07-21891e8b6ecd', '3fc765c1-bd5c-43bc-8289-19d8d6929c19', 'privateKey', 'MIIEpQIBAAKCAQEAlKENtizSv5B2cNgeNkR6B6ERuM1X/DYs7ekoXb7a8HLXNPilbYwb2+wucRs1XaF6Nva1V2t6dBYHM98EHNhpPDmYxpnne4LVZM9nnEVfEvZ6s5joCzjMnD/y4DjMdhpXJxk6750ESVHP58hIYT7nm8qtn8V4wKGDCpLUfgd6tRlNsvXpE/r1Cphyp+5vOWqpLkfgdWh6Cd+J5Mud9oWPuid+1X3Dtdx18X7o48uNp9QPJLPoIRJk8+w6SFOeuB8X3Moqi4r5pSg+VZGh1/8iy+qv8CLuIdUjXBVOG+5R0vx4136C6L7qhXc+qbEh9b+EgHIrekx92j3a2jp0KAU5ZwIDAQABAoIBAFjWz4BV2H7CldkrhRuA4MQQpawlqXLK2x414HfwbaONsU8rVI5fUgOpb7URw1s8+vVBj/E6AA7FX/bEVgv72yMxdj03nyK3eF/yjQbefE60X3Fcc07J25uFqeIWcTgi1Hc9YHn7C6Xbrf7oO0NNO1lm01MN0PirUc2PKE5QoCsAk5YDJRpH4nWg61gRB0C0LhMjzoKm/Y/oMEdP7blauQhdb62aihHWP8PlWeBTQCd1bUrBBwbZmm8GnX4O10ZDnfHYE7fV1b5PbeGFlX+g/q5k3iWhLJx2XfQwofD/S7EOeJBlB9wmgHA86wNfryv1gcmdlfR2HbC0InMWpC7KwAkCgYEA13S4raSKiRB1KpBTC345/0X9cpB+67PcET8dDtDOitQBRdokIrL97KvB/VJYF55TKFr8aCQ8iUEN30rk6jCU0sKy10G2ELQii0VCHlkb4OaZycoSqceDqDNuek3tYs9SQFlNJhN/cESKnJRKg6ToTo7dgwDyfhMeVWt29uJP2zsCgYEAsJkL3XvWGnK9qSiJezUDzTU+EttoMSi1DiQkOUEleskNSnTbJocUPo/idZkxvahG3w/w5+PkrZAvuIJz1vFTIBIp9AopubK90zXTXbBKOqpW7WmYZfwgufbRTgOEpPTDiJ1DbjjE0pwr+56JIHVXZF/2fdaxLt775baJxqb6P8UCgYEAtotYJRaxoWtmOcfJ9ITf0p6UG8q9HipnG92jWvgi5pC0+1/VGekZJrpnQ5/Or0QfJKPiEsIQ4CFUBYnI5Xp/vQnkyGgOP5y/X8wwNtI8wpHeXo9svJgjvhDFW65GoF8TSx3eNZJzeMU5w2wIrfy8LkLw/puA2LyOCMViJ86a5h0CgYEAqN0/zkLbASFUoEsl401XXEMcHxX0NIWTU3lVtfXIa/eSIO9KmzWxMv2M8xxQxuUBF8z7dBGjmh90sj7zm8XY0aLswPFy4qG7CBrBCSZIZH57brt5QZPsi0Yq8ClHDiEKVDjkwKHB+w3gtNLslr/9l/p3De9cL9CDGC4K4ozKYG0CgYEAlUpyPx/5F5m8uUYRKxechziWOUFfw4koLjDLms8a61glpd/2m2ndzWLYUTT2ZQgqaGHjSvp9+7tJp36MFc5Mu6TTMYILAb+Xq5JZwrQuYhVssYbAr9ZUfIUGsygot6YF8agr0gutdLDZ7nBL3V2oHHG/HiUMDd7uzS+I6TNY9Wc=');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('206172a7-51b2-450c-af75-66acbc8421a7', '3fc765c1-bd5c-43bc-8289-19d8d6929c19', 'priority', '100');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('816eaf73-5960-4362-9d8f-04ea6d8f683b', '3fc765c1-bd5c-43bc-8289-19d8d6929c19', 'certificate', 'MIICmzCCAYMCBgF0ztSb/jANBgkqhkiG9w0BAQsFADARMQ8wDQYDVQQDDAZQaWdlb24wHhcNMjAwOTI3MDkwOTM0WhcNMzAwOTI3MDkxMTE0WjARMQ8wDQYDVQQDDAZQaWdlb24wggEiMA0GCSqGSIb3DQEBAQUAA4IBDwAwggEKAoIBAQCUoQ22LNK/kHZw2B42RHoHoRG4zVf8Nizt6Shdvtrwctc0+KVtjBvb7C5xGzVdoXo29rVXa3p0Fgcz3wQc2Gk8OZjGmed7gtVkz2ecRV8S9nqzmOgLOMycP/LgOMx2GlcnGTrvnQRJUc/nyEhhPuebyq2fxXjAoYMKktR+B3q1GU2y9ekT+vUKmHKn7m85aqkuR+B1aHoJ34nky532hY+6J37VfcO13HXxfujjy42n1A8ks+ghEmTz7DpIU564HxfcyiqLivmlKD5VkaHX/yLL6q/wIu4h1SNcFU4b7lHS/HjXfoLovuqFdz6psSH1v4SAcit6TH3aPdraOnQoBTlnAgMBAAEwDQYJKoZIhvcNAQELBQADggEBAIkOa0ro3G4L5OcKRzr6Oflge1iefKNQsnedIdaRokTf9qEdW0LU3GYQI70/biNyRK6rdgA2OvOfd42E/icmbtlD1G+kez1BtYH7jbBGEFNIqQ5H4lrTIyM6hx6C2jPTsYkLj9s1xVYh/4S1gN+QH+3YGNbvIL1h8CN2hN+SGu9U+MYr1d/sVmkJLWyk6XshcKdV3hTZULpSY38dWYPNMZ6CRkwrS7EjZiPZmXus/g5rzuLObOwhac/VhWwuvEEANVUg2vX82YjrUCBiIfer1a9NBEh+9Jl9640lefbhKEpSn8rKb3Fo0M3dqCSk1iuKY9SbifQ3os3ckGFZBWzeYVg=');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('9fce7f0b-772c-4318-b631-4fec36a2ad0f', '1c861e95-a547-4e97-b047-8d09a975e041', 'allow-default-scopes', 'true');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('ccf9142a-94c1-406f-8f91-06f101f48f28', '8bc505a9-42ed-4e95-92ce-13ba7bfb761a', 'allowed-protocol-mapper-types', 'oidc-usermodel-property-mapper');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('b367846e-28e0-499d-954d-a170d0911c7f', '8bc505a9-42ed-4e95-92ce-13ba7bfb761a', 'allowed-protocol-mapper-types', 'saml-role-list-mapper');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('33863787-8d7e-42dc-8f9d-4ea8e45706f8', '8bc505a9-42ed-4e95-92ce-13ba7bfb761a', 'allowed-protocol-mapper-types', 'saml-user-attribute-mapper');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('1e0d7f56-ebd8-4795-905c-19420d29fba5', '8bc505a9-42ed-4e95-92ce-13ba7bfb761a', 'allowed-protocol-mapper-types', 'oidc-address-mapper');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('3601cf0d-806f-4af1-9489-e341097c1e9a', '8bc505a9-42ed-4e95-92ce-13ba7bfb761a', 'allowed-protocol-mapper-types', 'oidc-sha256-pairwise-sub-mapper');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('ea038c40-d409-4b5f-b363-50c71ca0371d', '8bc505a9-42ed-4e95-92ce-13ba7bfb761a', 'allowed-protocol-mapper-types', 'saml-user-property-mapper');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('04e05a6a-0028-4463-b49b-76124d81b8f0', '8bc505a9-42ed-4e95-92ce-13ba7bfb761a', 'allowed-protocol-mapper-types', 'oidc-usermodel-attribute-mapper');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('9695bb19-e408-427f-8011-2f2681614cd7', '8bc505a9-42ed-4e95-92ce-13ba7bfb761a', 'allowed-protocol-mapper-types', 'oidc-full-name-mapper');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('f32ded0c-f0b8-40c7-9d10-95592505d7d4', '420615ee-10ea-4c36-b088-af4346d0785e', 'allowed-protocol-mapper-types', 'oidc-usermodel-property-mapper');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('ef48e725-c4d4-4a01-96fa-71295414eab8', '420615ee-10ea-4c36-b088-af4346d0785e', 'allowed-protocol-mapper-types', 'oidc-address-mapper');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('222a2b5c-f6bd-49f5-b5d6-9ed428bb6816', '420615ee-10ea-4c36-b088-af4346d0785e', 'allowed-protocol-mapper-types', 'saml-user-attribute-mapper');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('2c407e44-6345-4204-b1ca-42351eae55b7', '420615ee-10ea-4c36-b088-af4346d0785e', 'allowed-protocol-mapper-types', 'saml-user-property-mapper');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('4d9dc8cb-23c3-46b6-835c-cbec15723503', '420615ee-10ea-4c36-b088-af4346d0785e', 'allowed-protocol-mapper-types', 'oidc-sha256-pairwise-sub-mapper');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('ca0cdae7-5e36-4da3-8b44-7ef371b0f61b', '420615ee-10ea-4c36-b088-af4346d0785e', 'allowed-protocol-mapper-types', 'oidc-full-name-mapper');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('d9cd3074-d134-4c63-86d5-48c6a4b6a369', '420615ee-10ea-4c36-b088-af4346d0785e', 'allowed-protocol-mapper-types', 'oidc-usermodel-attribute-mapper');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('b0e0aa35-3881-43f8-a6bb-45fe84e770ac', '420615ee-10ea-4c36-b088-af4346d0785e', 'allowed-protocol-mapper-types', 'saml-role-list-mapper');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('58510745-41e0-40af-8617-5e4d6f5b83ae', '18ff247c-59dc-4397-ad77-4deb313bab30', 'max-clients', '200');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('ce2e2038-14de-4fa4-aa4a-95320170697f', '8386f149-2d1b-4b50-86af-9c37499b4774', 'host-sending-registration-request-must-match', 'true');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('0e0e848b-a0d9-465b-af14-28b9303fcee0', '8386f149-2d1b-4b50-86af-9c37499b4774', 'client-uris-must-match', 'true');
INSERT INTO public.component_config (id, component_id, name, value) VALUES ('7b0cb32e-e8ad-49c5-a89a-6e01016b1c28', 'b7d07922-2fd8-4f19-8643-457abf8512a5', 'allow-default-scopes', 'true');


--
-- Data for Name: composite_role; Type: TABLE DATA; Schema: public; Owner: keycloak
--

INSERT INTO public.composite_role (composite, child_role) VALUES ('9e53afad-33eb-4d71-a395-35cf624cc4d2', 'd8cd69ab-c099-4ddd-bf0f-25d68cfd1434');
INSERT INTO public.composite_role (composite, child_role) VALUES ('9e53afad-33eb-4d71-a395-35cf624cc4d2', '7950bc15-24da-4ccc-8dde-bfc8970e59c9');
INSERT INTO public.composite_role (composite, child_role) VALUES ('9e53afad-33eb-4d71-a395-35cf624cc4d2', '8a712323-c3f4-4b9e-a080-64552d00470c');
INSERT INTO public.composite_role (composite, child_role) VALUES ('9e53afad-33eb-4d71-a395-35cf624cc4d2', '34b2a407-8ae9-4a11-b712-eeb6253855a6');
INSERT INTO public.composite_role (composite, child_role) VALUES ('9e53afad-33eb-4d71-a395-35cf624cc4d2', 'fd9ff717-f640-41ef-9e75-e90982e2f6c4');
INSERT INTO public.composite_role (composite, child_role) VALUES ('9e53afad-33eb-4d71-a395-35cf624cc4d2', '499bc0c5-08f8-4a83-ab94-9e102cbfeede');
INSERT INTO public.composite_role (composite, child_role) VALUES ('9e53afad-33eb-4d71-a395-35cf624cc4d2', '34cbb3c1-4f8a-409c-9281-9dd4de29dbd0');
INSERT INTO public.composite_role (composite, child_role) VALUES ('9e53afad-33eb-4d71-a395-35cf624cc4d2', '186ac9d0-fac9-46d0-8dc7-87af8bbc6bb8');
INSERT INTO public.composite_role (composite, child_role) VALUES ('9e53afad-33eb-4d71-a395-35cf624cc4d2', '50df2877-b9f3-4069-a8fb-7ca77704ec08');
INSERT INTO public.composite_role (composite, child_role) VALUES ('9e53afad-33eb-4d71-a395-35cf624cc4d2', '09f8fe0c-80f6-45cd-bc9a-352e86895ab5');
INSERT INTO public.composite_role (composite, child_role) VALUES ('9e53afad-33eb-4d71-a395-35cf624cc4d2', 'aabb0d67-2bab-454a-87f6-a31f7a7d892e');
INSERT INTO public.composite_role (composite, child_role) VALUES ('9e53afad-33eb-4d71-a395-35cf624cc4d2', 'eaa33023-aa86-48d9-92ec-92bffb23855c');
INSERT INTO public.composite_role (composite, child_role) VALUES ('9e53afad-33eb-4d71-a395-35cf624cc4d2', 'b17fa902-910c-4b9f-95e4-aa72d4854ae8');
INSERT INTO public.composite_role (composite, child_role) VALUES ('9e53afad-33eb-4d71-a395-35cf624cc4d2', 'b177f932-a668-46d2-89e8-d1fb0b3fa162');
INSERT INTO public.composite_role (composite, child_role) VALUES ('9e53afad-33eb-4d71-a395-35cf624cc4d2', 'b5c508ec-8403-42d9-b9e8-c32181b386ce');
INSERT INTO public.composite_role (composite, child_role) VALUES ('9e53afad-33eb-4d71-a395-35cf624cc4d2', '0b4e0637-cdb2-4d51-bdd6-64a19f30c13e');
INSERT INTO public.composite_role (composite, child_role) VALUES ('9e53afad-33eb-4d71-a395-35cf624cc4d2', '077e35c5-8747-4e8c-bcd7-22a6ccc17aee');
INSERT INTO public.composite_role (composite, child_role) VALUES ('9e53afad-33eb-4d71-a395-35cf624cc4d2', '38985c66-6663-49db-8f20-3c60758303d6');
INSERT INTO public.composite_role (composite, child_role) VALUES ('fd9ff717-f640-41ef-9e75-e90982e2f6c4', '0b4e0637-cdb2-4d51-bdd6-64a19f30c13e');
INSERT INTO public.composite_role (composite, child_role) VALUES ('34b2a407-8ae9-4a11-b712-eeb6253855a6', 'b5c508ec-8403-42d9-b9e8-c32181b386ce');
INSERT INTO public.composite_role (composite, child_role) VALUES ('34b2a407-8ae9-4a11-b712-eeb6253855a6', '38985c66-6663-49db-8f20-3c60758303d6');
INSERT INTO public.composite_role (composite, child_role) VALUES ('35ec6eb5-a8a9-4b8c-ae10-31616ab33a12', '4ebe9f4b-e14b-4472-9d8f-012f0f5f711b');
INSERT INTO public.composite_role (composite, child_role) VALUES ('3bbe8bc1-2462-4f65-a144-90547f3b8126', '23ba686a-2f46-4021-bae6-10c997afbdc2');
INSERT INTO public.composite_role (composite, child_role) VALUES ('9e53afad-33eb-4d71-a395-35cf624cc4d2', '1ec2d517-a33d-401b-b4f3-9c1575433e3f');
INSERT INTO public.composite_role (composite, child_role) VALUES ('9e53afad-33eb-4d71-a395-35cf624cc4d2', 'e4b19ecf-e42f-453c-803d-f0d7a792fbc9');
INSERT INTO public.composite_role (composite, child_role) VALUES ('9e53afad-33eb-4d71-a395-35cf624cc4d2', 'd8a44421-d1ac-4d59-b1ed-4af01411487e');
INSERT INTO public.composite_role (composite, child_role) VALUES ('9e53afad-33eb-4d71-a395-35cf624cc4d2', 'e59dd444-d4e2-40fe-8467-39303950efda');
INSERT INTO public.composite_role (composite, child_role) VALUES ('9e53afad-33eb-4d71-a395-35cf624cc4d2', '31e7d28b-72a5-444e-bf1d-897741c198ad');
INSERT INTO public.composite_role (composite, child_role) VALUES ('9e53afad-33eb-4d71-a395-35cf624cc4d2', '0d2840c9-4d5e-4e5c-9f6a-3719cd79597f');
INSERT INTO public.composite_role (composite, child_role) VALUES ('9e53afad-33eb-4d71-a395-35cf624cc4d2', '000de222-9a3d-409b-b94a-cb8528e18242');
INSERT INTO public.composite_role (composite, child_role) VALUES ('9e53afad-33eb-4d71-a395-35cf624cc4d2', 'ace11d3d-ac58-41bb-b92a-c1ffe0f1f1f5');
INSERT INTO public.composite_role (composite, child_role) VALUES ('9e53afad-33eb-4d71-a395-35cf624cc4d2', '18701695-8d1f-4442-9c90-67557f0dbba5');
INSERT INTO public.composite_role (composite, child_role) VALUES ('9e53afad-33eb-4d71-a395-35cf624cc4d2', 'daedf9cc-20d6-4c19-aa3c-e25b74e1b3d7');
INSERT INTO public.composite_role (composite, child_role) VALUES ('9e53afad-33eb-4d71-a395-35cf624cc4d2', '0e7b004e-b6a9-49fe-9896-95a35ca63b3a');
INSERT INTO public.composite_role (composite, child_role) VALUES ('9e53afad-33eb-4d71-a395-35cf624cc4d2', '6779702f-381c-497b-ba4b-eb34d47b69cf');
INSERT INTO public.composite_role (composite, child_role) VALUES ('9e53afad-33eb-4d71-a395-35cf624cc4d2', 'd4f98388-c94a-4d1c-b20f-f722037d80c2');
INSERT INTO public.composite_role (composite, child_role) VALUES ('9e53afad-33eb-4d71-a395-35cf624cc4d2', 'c6d95f3f-3f0f-4a5a-a343-bcff9c7323bd');
INSERT INTO public.composite_role (composite, child_role) VALUES ('9e53afad-33eb-4d71-a395-35cf624cc4d2', 'e45918c3-9aa9-46d0-9cfa-5c58af8895d1');
INSERT INTO public.composite_role (composite, child_role) VALUES ('9e53afad-33eb-4d71-a395-35cf624cc4d2', 'eca4143e-98ec-403c-87fa-cc2517673afc');
INSERT INTO public.composite_role (composite, child_role) VALUES ('9e53afad-33eb-4d71-a395-35cf624cc4d2', 'a15a69e1-422c-4162-a15a-1758b2899fdd');
INSERT INTO public.composite_role (composite, child_role) VALUES ('9e53afad-33eb-4d71-a395-35cf624cc4d2', 'e23965ab-c364-471b-a7c5-7586cb96ba47');
INSERT INTO public.composite_role (composite, child_role) VALUES ('31e7d28b-72a5-444e-bf1d-897741c198ad', 'eca4143e-98ec-403c-87fa-cc2517673afc');
INSERT INTO public.composite_role (composite, child_role) VALUES ('e59dd444-d4e2-40fe-8467-39303950efda', 'e45918c3-9aa9-46d0-9cfa-5c58af8895d1');
INSERT INTO public.composite_role (composite, child_role) VALUES ('e59dd444-d4e2-40fe-8467-39303950efda', 'e23965ab-c364-471b-a7c5-7586cb96ba47');
INSERT INTO public.composite_role (composite, child_role) VALUES ('308b5b61-0a61-4576-bdfa-92f8dbe9c5bf', '2144c23a-72d9-4fc3-8cfe-3545c3d981e0');
INSERT INTO public.composite_role (composite, child_role) VALUES ('308b5b61-0a61-4576-bdfa-92f8dbe9c5bf', '02ba9fb3-ad0e-4a91-a109-d4af5b25894a');
INSERT INTO public.composite_role (composite, child_role) VALUES ('308b5b61-0a61-4576-bdfa-92f8dbe9c5bf', 'adefa5d5-abed-420e-9626-36a8c69e8541');
INSERT INTO public.composite_role (composite, child_role) VALUES ('308b5b61-0a61-4576-bdfa-92f8dbe9c5bf', '51ba9c8b-4972-4810-a282-305d339be0ba');
INSERT INTO public.composite_role (composite, child_role) VALUES ('308b5b61-0a61-4576-bdfa-92f8dbe9c5bf', 'e3743b83-e58b-483c-bf0d-5a58b1404d81');
INSERT INTO public.composite_role (composite, child_role) VALUES ('308b5b61-0a61-4576-bdfa-92f8dbe9c5bf', '90b82018-50f4-4f03-9413-2a311bccc67f');
INSERT INTO public.composite_role (composite, child_role) VALUES ('308b5b61-0a61-4576-bdfa-92f8dbe9c5bf', '4d910926-2e68-47e3-885f-e8663b33959f');
INSERT INTO public.composite_role (composite, child_role) VALUES ('308b5b61-0a61-4576-bdfa-92f8dbe9c5bf', 'e56f2f9b-bd92-4446-919b-e1233041f0bf');
INSERT INTO public.composite_role (composite, child_role) VALUES ('308b5b61-0a61-4576-bdfa-92f8dbe9c5bf', 'f0d5c272-ca04-440c-8c82-5cb8e84e0906');
INSERT INTO public.composite_role (composite, child_role) VALUES ('308b5b61-0a61-4576-bdfa-92f8dbe9c5bf', '1ee45053-abbd-4993-8c02-3fc2a5a0a80e');
INSERT INTO public.composite_role (composite, child_role) VALUES ('308b5b61-0a61-4576-bdfa-92f8dbe9c5bf', '1b8989d6-6f0c-44a6-a227-8ed2776bba5f');
INSERT INTO public.composite_role (composite, child_role) VALUES ('308b5b61-0a61-4576-bdfa-92f8dbe9c5bf', '35703468-b367-4bcd-9a49-8e0207c3e9e2');
INSERT INTO public.composite_role (composite, child_role) VALUES ('308b5b61-0a61-4576-bdfa-92f8dbe9c5bf', '572373fc-ec55-4b18-959e-5f568bf9699f');
INSERT INTO public.composite_role (composite, child_role) VALUES ('308b5b61-0a61-4576-bdfa-92f8dbe9c5bf', '0d96b327-8899-4617-b6de-de4d9c0f3db5');
INSERT INTO public.composite_role (composite, child_role) VALUES ('308b5b61-0a61-4576-bdfa-92f8dbe9c5bf', 'd5bf8a6e-6f00-495b-9097-8a94bb72f11e');
INSERT INTO public.composite_role (composite, child_role) VALUES ('308b5b61-0a61-4576-bdfa-92f8dbe9c5bf', 'd5be5a41-2fa2-4c33-bf6d-c0f58489136f');
INSERT INTO public.composite_role (composite, child_role) VALUES ('308b5b61-0a61-4576-bdfa-92f8dbe9c5bf', '5036bbb1-2a32-451d-bcca-22e8fa6ade82');
INSERT INTO public.composite_role (composite, child_role) VALUES ('51ba9c8b-4972-4810-a282-305d339be0ba', 'd5bf8a6e-6f00-495b-9097-8a94bb72f11e');
INSERT INTO public.composite_role (composite, child_role) VALUES ('adefa5d5-abed-420e-9626-36a8c69e8541', '0d96b327-8899-4617-b6de-de4d9c0f3db5');
INSERT INTO public.composite_role (composite, child_role) VALUES ('adefa5d5-abed-420e-9626-36a8c69e8541', '5036bbb1-2a32-451d-bcca-22e8fa6ade82');
INSERT INTO public.composite_role (composite, child_role) VALUES ('a3491bc1-b992-4a5a-8493-0c9f3b5861c4', 'a0a9c980-f707-4b51-9089-b5d824b84b15');
INSERT INTO public.composite_role (composite, child_role) VALUES ('4403bbfa-2e87-4b04-8acb-eaf56946ee6a', '97a5cb2b-58fc-4275-8687-6e2ef8997dbf');
INSERT INTO public.composite_role (composite, child_role) VALUES ('9e53afad-33eb-4d71-a395-35cf624cc4d2', '27417e53-f2a4-4995-be9c-eeecb5aba4fb');
INSERT INTO public.composite_role (composite, child_role) VALUES ('308b5b61-0a61-4576-bdfa-92f8dbe9c5bf', '590f55bb-4649-40ef-8c6c-639213a6be2a');


--
-- Data for Name: credential; Type: TABLE DATA; Schema: public; Owner: keycloak
--

INSERT INTO public.credential (id, salt, type, user_id, created_date, user_label, secret_data, credential_data, priority) VALUES ('5b44aea9-30fa-41b5-9bcc-e33ae029d065', NULL, 'password', 'b74f2153-a82e-4f45-85b4-591f43dce6af', 1601197494368, NULL, '{"value":"BEv8WoIeC6ZU7OxFjKJMeKjQgHR0javRmuXdwGhz8G3Vd7sC4W3Dm8nboIE+DxdprLT/Sa1WM6YqDhgS3p3VrQ==","salt":"l7z9dh+yCGFp2yRdh+JhcA=="}', '{"hashIterations":27500,"algorithm":"pbkdf2-sha256"}', 10);
INSERT INTO public.credential (id, salt, type, user_id, created_date, user_label, secret_data, credential_data, priority) VALUES ('ecd16201-8714-476b-b7d4-1e5e083d9ed7', NULL, 'password', '93a43b32-1deb-4b9f-9ebe-d3096335630c', 1602358154970, NULL, '{"value":"OVL49hir7sU95rfUesMi/tV7wOoLwF1Wt+rjbLHLb2RwaxdUnbblRmmFviW4Po3modS4+t2xbNXxDK2qdaJjVQ==","salt":"KDjztZgrUD2+vSrGHJEPSQ=="}', '{"hashIterations":27500,"algorithm":"pbkdf2-sha256"}', 10);
INSERT INTO public.credential (id, salt, type, user_id, created_date, user_label, secret_data, credential_data, priority) VALUES ('45ceb56f-cc9c-475f-9818-fe506cc28419', NULL, 'password', 'be599e6c-22cb-46cb-81ca-bceac53d598f', 1603529320286, NULL, '{"value":"4vXkVNFnt8UY0FHR2JLw+lsbvImxBqaa+n+OT01CF4KUDSmgtdKgvpvpR50fF7guKXwXfOgymzsWQsiWzMT+Sg==","salt":"E/WISUgLyJr4BmGqMAPdbQ=="}', '{"hashIterations":27500,"algorithm":"pbkdf2-sha256"}', 10);
INSERT INTO public.credential (id, salt, type, user_id, created_date, user_label, secret_data, credential_data, priority) VALUES ('12cf04a1-2e56-4b7e-8b53-3d138919343f', NULL, 'password', 'a3bb77f8-3039-48da-b712-a2a8cfa24beb', 1603531411850, NULL, '{"value":"I7Gw4+SX0QS8WXMWGy/o+YSr+Tt0oosY/2CmIZiZwEkUopZm05J/k+R5Ua17yTpnoRbh1Yj6DZ1Pic9UZtaE8g==","salt":"45L+8l6roCwZ9wjXhEDA9A=="}', '{"hashIterations":27500,"algorithm":"pbkdf2-sha256"}', 10);


--
-- Data for Name: databasechangelog; Type: TABLE DATA; Schema: public; Owner: keycloak
--

INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('1.0.0.Final-KEYCLOAK-5461', 'sthorger@redhat.com', 'META-INF/jpa-changelog-1.0.0.Final.xml', '2020-09-27 09:04:48.888999', 1, 'EXECUTED', '7:4e70412f24a3f382c82183742ec79317', 'createTable tableName=APPLICATION_DEFAULT_ROLES; createTable tableName=CLIENT; createTable tableName=CLIENT_SESSION; createTable tableName=CLIENT_SESSION_ROLE; createTable tableName=COMPOSITE_ROLE; createTable tableName=CREDENTIAL; createTable tab...', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('1.0.0.Final-KEYCLOAK-5461', 'sthorger@redhat.com', 'META-INF/db2-jpa-changelog-1.0.0.Final.xml', '2020-09-27 09:04:48.898227', 2, 'MARK_RAN', '7:cb16724583e9675711801c6875114f28', 'createTable tableName=APPLICATION_DEFAULT_ROLES; createTable tableName=CLIENT; createTable tableName=CLIENT_SESSION; createTable tableName=CLIENT_SESSION_ROLE; createTable tableName=COMPOSITE_ROLE; createTable tableName=CREDENTIAL; createTable tab...', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('1.1.0.Beta1', 'sthorger@redhat.com', 'META-INF/jpa-changelog-1.1.0.Beta1.xml', '2020-09-27 09:04:48.927728', 3, 'EXECUTED', '7:0310eb8ba07cec616460794d42ade0fa', 'delete tableName=CLIENT_SESSION_ROLE; delete tableName=CLIENT_SESSION; delete tableName=USER_SESSION; createTable tableName=CLIENT_ATTRIBUTES; createTable tableName=CLIENT_SESSION_NOTE; createTable tableName=APP_NODE_REGISTRATIONS; addColumn table...', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('1.1.0.Final', 'sthorger@redhat.com', 'META-INF/jpa-changelog-1.1.0.Final.xml', '2020-09-27 09:04:48.931119', 4, 'EXECUTED', '7:5d25857e708c3233ef4439df1f93f012', 'renameColumn newColumnName=EVENT_TIME, oldColumnName=TIME, tableName=EVENT_ENTITY', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('1.2.0.Beta1', 'psilva@redhat.com', 'META-INF/jpa-changelog-1.2.0.Beta1.xml', '2020-09-27 09:04:48.996435', 5, 'EXECUTED', '7:c7a54a1041d58eb3817a4a883b4d4e84', 'delete tableName=CLIENT_SESSION_ROLE; delete tableName=CLIENT_SESSION_NOTE; delete tableName=CLIENT_SESSION; delete tableName=USER_SESSION; createTable tableName=PROTOCOL_MAPPER; createTable tableName=PROTOCOL_MAPPER_CONFIG; createTable tableName=...', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('1.2.0.Beta1', 'psilva@redhat.com', 'META-INF/db2-jpa-changelog-1.2.0.Beta1.xml', '2020-09-27 09:04:48.999696', 6, 'MARK_RAN', '7:2e01012df20974c1c2a605ef8afe25b7', 'delete tableName=CLIENT_SESSION_ROLE; delete tableName=CLIENT_SESSION_NOTE; delete tableName=CLIENT_SESSION; delete tableName=USER_SESSION; createTable tableName=PROTOCOL_MAPPER; createTable tableName=PROTOCOL_MAPPER_CONFIG; createTable tableName=...', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('1.2.0.RC1', 'bburke@redhat.com', 'META-INF/jpa-changelog-1.2.0.CR1.xml', '2020-09-27 09:04:49.058612', 7, 'EXECUTED', '7:0f08df48468428e0f30ee59a8ec01a41', 'delete tableName=CLIENT_SESSION_ROLE; delete tableName=CLIENT_SESSION_NOTE; delete tableName=CLIENT_SESSION; delete tableName=USER_SESSION_NOTE; delete tableName=USER_SESSION; createTable tableName=MIGRATION_MODEL; createTable tableName=IDENTITY_P...', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('1.2.0.RC1', 'bburke@redhat.com', 'META-INF/db2-jpa-changelog-1.2.0.CR1.xml', '2020-09-27 09:04:49.061921', 8, 'MARK_RAN', '7:a77ea2ad226b345e7d689d366f185c8c', 'delete tableName=CLIENT_SESSION_ROLE; delete tableName=CLIENT_SESSION_NOTE; delete tableName=CLIENT_SESSION; delete tableName=USER_SESSION_NOTE; delete tableName=USER_SESSION; createTable tableName=MIGRATION_MODEL; createTable tableName=IDENTITY_P...', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('1.2.0.Final', 'keycloak', 'META-INF/jpa-changelog-1.2.0.Final.xml', '2020-09-27 09:04:49.066947', 9, 'EXECUTED', '7:a3377a2059aefbf3b90ebb4c4cc8e2ab', 'update tableName=CLIENT; update tableName=CLIENT; update tableName=CLIENT', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('1.3.0', 'bburke@redhat.com', 'META-INF/jpa-changelog-1.3.0.xml', '2020-09-27 09:04:49.103421', 10, 'EXECUTED', '7:04c1dbedc2aa3e9756d1a1668e003451', 'delete tableName=CLIENT_SESSION_ROLE; delete tableName=CLIENT_SESSION_PROT_MAPPER; delete tableName=CLIENT_SESSION_NOTE; delete tableName=CLIENT_SESSION; delete tableName=USER_SESSION_NOTE; delete tableName=USER_SESSION; createTable tableName=ADMI...', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('1.4.0', 'bburke@redhat.com', 'META-INF/jpa-changelog-1.4.0.xml', '2020-09-27 09:04:49.13912', 11, 'EXECUTED', '7:36ef39ed560ad07062d956db861042ba', 'delete tableName=CLIENT_SESSION_AUTH_STATUS; delete tableName=CLIENT_SESSION_ROLE; delete tableName=CLIENT_SESSION_PROT_MAPPER; delete tableName=CLIENT_SESSION_NOTE; delete tableName=CLIENT_SESSION; delete tableName=USER_SESSION_NOTE; delete table...', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('1.4.0', 'bburke@redhat.com', 'META-INF/db2-jpa-changelog-1.4.0.xml', '2020-09-27 09:04:49.141317', 12, 'MARK_RAN', '7:d909180b2530479a716d3f9c9eaea3d7', 'delete tableName=CLIENT_SESSION_AUTH_STATUS; delete tableName=CLIENT_SESSION_ROLE; delete tableName=CLIENT_SESSION_PROT_MAPPER; delete tableName=CLIENT_SESSION_NOTE; delete tableName=CLIENT_SESSION; delete tableName=USER_SESSION_NOTE; delete table...', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('1.5.0', 'bburke@redhat.com', 'META-INF/jpa-changelog-1.5.0.xml', '2020-09-27 09:04:49.153267', 13, 'EXECUTED', '7:cf12b04b79bea5152f165eb41f3955f6', 'delete tableName=CLIENT_SESSION_AUTH_STATUS; delete tableName=CLIENT_SESSION_ROLE; delete tableName=CLIENT_SESSION_PROT_MAPPER; delete tableName=CLIENT_SESSION_NOTE; delete tableName=CLIENT_SESSION; delete tableName=USER_SESSION_NOTE; delete table...', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('1.6.1_from15', 'mposolda@redhat.com', 'META-INF/jpa-changelog-1.6.1.xml', '2020-09-27 09:04:49.167145', 14, 'EXECUTED', '7:7e32c8f05c755e8675764e7d5f514509', 'addColumn tableName=REALM; addColumn tableName=KEYCLOAK_ROLE; addColumn tableName=CLIENT; createTable tableName=OFFLINE_USER_SESSION; createTable tableName=OFFLINE_CLIENT_SESSION; addPrimaryKey constraintName=CONSTRAINT_OFFL_US_SES_PK2, tableName=...', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('1.6.1_from16-pre', 'mposolda@redhat.com', 'META-INF/jpa-changelog-1.6.1.xml', '2020-09-27 09:04:49.168776', 15, 'MARK_RAN', '7:980ba23cc0ec39cab731ce903dd01291', 'delete tableName=OFFLINE_CLIENT_SESSION; delete tableName=OFFLINE_USER_SESSION', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('1.6.1_from16', 'mposolda@redhat.com', 'META-INF/jpa-changelog-1.6.1.xml', '2020-09-27 09:04:49.170481', 16, 'MARK_RAN', '7:2fa220758991285312eb84f3b4ff5336', 'dropPrimaryKey constraintName=CONSTRAINT_OFFLINE_US_SES_PK, tableName=OFFLINE_USER_SESSION; dropPrimaryKey constraintName=CONSTRAINT_OFFLINE_CL_SES_PK, tableName=OFFLINE_CLIENT_SESSION; addColumn tableName=OFFLINE_USER_SESSION; update tableName=OF...', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('1.6.1', 'mposolda@redhat.com', 'META-INF/jpa-changelog-1.6.1.xml', '2020-09-27 09:04:49.172083', 17, 'EXECUTED', '7:d41d8cd98f00b204e9800998ecf8427e', 'empty', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('1.7.0', 'bburke@redhat.com', 'META-INF/jpa-changelog-1.7.0.xml', '2020-09-27 09:04:49.213476', 18, 'EXECUTED', '7:91ace540896df890cc00a0490ee52bbc', 'createTable tableName=KEYCLOAK_GROUP; createTable tableName=GROUP_ROLE_MAPPING; createTable tableName=GROUP_ATTRIBUTE; createTable tableName=USER_GROUP_MEMBERSHIP; createTable tableName=REALM_DEFAULT_GROUPS; addColumn tableName=IDENTITY_PROVIDER; ...', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('1.8.0', 'mposolda@redhat.com', 'META-INF/jpa-changelog-1.8.0.xml', '2020-09-27 09:04:49.241347', 19, 'EXECUTED', '7:c31d1646dfa2618a9335c00e07f89f24', 'addColumn tableName=IDENTITY_PROVIDER; createTable tableName=CLIENT_TEMPLATE; createTable tableName=CLIENT_TEMPLATE_ATTRIBUTES; createTable tableName=TEMPLATE_SCOPE_MAPPING; dropNotNullConstraint columnName=CLIENT_ID, tableName=PROTOCOL_MAPPER; ad...', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('1.8.0-2', 'keycloak', 'META-INF/jpa-changelog-1.8.0.xml', '2020-09-27 09:04:49.245328', 20, 'EXECUTED', '7:df8bc21027a4f7cbbb01f6344e89ce07', 'dropDefaultValue columnName=ALGORITHM, tableName=CREDENTIAL; update tableName=CREDENTIAL', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('authz-3.4.0.CR1-resource-server-pk-change-part1', 'glavoie@gmail.com', 'META-INF/jpa-changelog-authz-3.4.0.CR1.xml', '2020-09-27 09:04:49.551338', 45, 'EXECUTED', '7:6a48ce645a3525488a90fbf76adf3bb3', 'addColumn tableName=RESOURCE_SERVER_POLICY; addColumn tableName=RESOURCE_SERVER_RESOURCE; addColumn tableName=RESOURCE_SERVER_SCOPE', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('1.8.0', 'mposolda@redhat.com', 'META-INF/db2-jpa-changelog-1.8.0.xml', '2020-09-27 09:04:49.247172', 21, 'MARK_RAN', '7:f987971fe6b37d963bc95fee2b27f8df', 'addColumn tableName=IDENTITY_PROVIDER; createTable tableName=CLIENT_TEMPLATE; createTable tableName=CLIENT_TEMPLATE_ATTRIBUTES; createTable tableName=TEMPLATE_SCOPE_MAPPING; dropNotNullConstraint columnName=CLIENT_ID, tableName=PROTOCOL_MAPPER; ad...', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('1.8.0-2', 'keycloak', 'META-INF/db2-jpa-changelog-1.8.0.xml', '2020-09-27 09:04:49.24953', 22, 'MARK_RAN', '7:df8bc21027a4f7cbbb01f6344e89ce07', 'dropDefaultValue columnName=ALGORITHM, tableName=CREDENTIAL; update tableName=CREDENTIAL', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('1.9.0', 'mposolda@redhat.com', 'META-INF/jpa-changelog-1.9.0.xml', '2020-09-27 09:04:49.266165', 23, 'EXECUTED', '7:ed2dc7f799d19ac452cbcda56c929e47', 'update tableName=REALM; update tableName=REALM; update tableName=REALM; update tableName=REALM; update tableName=CREDENTIAL; update tableName=CREDENTIAL; update tableName=CREDENTIAL; update tableName=REALM; update tableName=REALM; customChange; dr...', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('1.9.1', 'keycloak', 'META-INF/jpa-changelog-1.9.1.xml', '2020-09-27 09:04:49.270025', 24, 'EXECUTED', '7:80b5db88a5dda36ece5f235be8757615', 'modifyDataType columnName=PRIVATE_KEY, tableName=REALM; modifyDataType columnName=PUBLIC_KEY, tableName=REALM; modifyDataType columnName=CERTIFICATE, tableName=REALM', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('1.9.1', 'keycloak', 'META-INF/db2-jpa-changelog-1.9.1.xml', '2020-09-27 09:04:49.271461', 25, 'MARK_RAN', '7:1437310ed1305a9b93f8848f301726ce', 'modifyDataType columnName=PRIVATE_KEY, tableName=REALM; modifyDataType columnName=CERTIFICATE, tableName=REALM', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('1.9.2', 'keycloak', 'META-INF/jpa-changelog-1.9.2.xml', '2020-09-27 09:04:49.295968', 26, 'EXECUTED', '7:b82ffb34850fa0836be16deefc6a87c4', 'createIndex indexName=IDX_USER_EMAIL, tableName=USER_ENTITY; createIndex indexName=IDX_USER_ROLE_MAPPING, tableName=USER_ROLE_MAPPING; createIndex indexName=IDX_USER_GROUP_MAPPING, tableName=USER_GROUP_MEMBERSHIP; createIndex indexName=IDX_USER_CO...', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('authz-2.0.0', 'psilva@redhat.com', 'META-INF/jpa-changelog-authz-2.0.0.xml', '2020-09-27 09:04:49.354391', 27, 'EXECUTED', '7:9cc98082921330d8d9266decdd4bd658', 'createTable tableName=RESOURCE_SERVER; addPrimaryKey constraintName=CONSTRAINT_FARS, tableName=RESOURCE_SERVER; addUniqueConstraint constraintName=UK_AU8TT6T700S9V50BU18WS5HA6, tableName=RESOURCE_SERVER; createTable tableName=RESOURCE_SERVER_RESOU...', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('authz-2.5.1', 'psilva@redhat.com', 'META-INF/jpa-changelog-authz-2.5.1.xml', '2020-09-27 09:04:49.357115', 28, 'EXECUTED', '7:03d64aeed9cb52b969bd30a7ac0db57e', 'update tableName=RESOURCE_SERVER_POLICY', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('2.1.0-KEYCLOAK-5461', 'bburke@redhat.com', 'META-INF/jpa-changelog-2.1.0.xml', '2020-09-27 09:04:49.396696', 29, 'EXECUTED', '7:f1f9fd8710399d725b780f463c6b21cd', 'createTable tableName=BROKER_LINK; createTable tableName=FED_USER_ATTRIBUTE; createTable tableName=FED_USER_CONSENT; createTable tableName=FED_USER_CONSENT_ROLE; createTable tableName=FED_USER_CONSENT_PROT_MAPPER; createTable tableName=FED_USER_CR...', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('2.2.0', 'bburke@redhat.com', 'META-INF/jpa-changelog-2.2.0.xml', '2020-09-27 09:04:49.406095', 30, 'EXECUTED', '7:53188c3eb1107546e6f765835705b6c1', 'addColumn tableName=ADMIN_EVENT_ENTITY; createTable tableName=CREDENTIAL_ATTRIBUTE; createTable tableName=FED_CREDENTIAL_ATTRIBUTE; modifyDataType columnName=VALUE, tableName=CREDENTIAL; addForeignKeyConstraint baseTableName=FED_CREDENTIAL_ATTRIBU...', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('2.3.0', 'bburke@redhat.com', 'META-INF/jpa-changelog-2.3.0.xml', '2020-09-27 09:04:49.422233', 31, 'EXECUTED', '7:d6e6f3bc57a0c5586737d1351725d4d4', 'createTable tableName=FEDERATED_USER; addPrimaryKey constraintName=CONSTR_FEDERATED_USER, tableName=FEDERATED_USER; dropDefaultValue columnName=TOTP, tableName=USER_ENTITY; dropColumn columnName=TOTP, tableName=USER_ENTITY; addColumn tableName=IDE...', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('2.4.0', 'bburke@redhat.com', 'META-INF/jpa-changelog-2.4.0.xml', '2020-09-27 09:04:49.426007', 32, 'EXECUTED', '7:454d604fbd755d9df3fd9c6329043aa5', 'customChange', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('2.5.0', 'bburke@redhat.com', 'META-INF/jpa-changelog-2.5.0.xml', '2020-09-27 09:04:49.430186', 33, 'EXECUTED', '7:57e98a3077e29caf562f7dbf80c72600', 'customChange; modifyDataType columnName=USER_ID, tableName=OFFLINE_USER_SESSION', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('2.5.0-unicode-oracle', 'hmlnarik@redhat.com', 'META-INF/jpa-changelog-2.5.0.xml', '2020-09-27 09:04:49.431989', 34, 'MARK_RAN', '7:e4c7e8f2256210aee71ddc42f538b57a', 'modifyDataType columnName=DESCRIPTION, tableName=AUTHENTICATION_FLOW; modifyDataType columnName=DESCRIPTION, tableName=CLIENT_TEMPLATE; modifyDataType columnName=DESCRIPTION, tableName=RESOURCE_SERVER_POLICY; modifyDataType columnName=DESCRIPTION,...', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('2.5.0-unicode-other-dbs', 'hmlnarik@redhat.com', 'META-INF/jpa-changelog-2.5.0.xml', '2020-09-27 09:04:49.449955', 35, 'EXECUTED', '7:09a43c97e49bc626460480aa1379b522', 'modifyDataType columnName=DESCRIPTION, tableName=AUTHENTICATION_FLOW; modifyDataType columnName=DESCRIPTION, tableName=CLIENT_TEMPLATE; modifyDataType columnName=DESCRIPTION, tableName=RESOURCE_SERVER_POLICY; modifyDataType columnName=DESCRIPTION,...', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('2.5.0-duplicate-email-support', 'slawomir@dabek.name', 'META-INF/jpa-changelog-2.5.0.xml', '2020-09-27 09:04:49.453571', 36, 'EXECUTED', '7:26bfc7c74fefa9126f2ce702fb775553', 'addColumn tableName=REALM', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('2.5.0-unique-group-names', 'hmlnarik@redhat.com', 'META-INF/jpa-changelog-2.5.0.xml', '2020-09-27 09:04:49.457387', 37, 'EXECUTED', '7:a161e2ae671a9020fff61e996a207377', 'addUniqueConstraint constraintName=SIBLING_NAMES, tableName=KEYCLOAK_GROUP', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('2.5.1', 'bburke@redhat.com', 'META-INF/jpa-changelog-2.5.1.xml', '2020-09-27 09:04:49.460165', 38, 'EXECUTED', '7:37fc1781855ac5388c494f1442b3f717', 'addColumn tableName=FED_USER_CONSENT', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('3.0.0', 'bburke@redhat.com', 'META-INF/jpa-changelog-3.0.0.xml', '2020-09-27 09:04:49.462712', 39, 'EXECUTED', '7:13a27db0dae6049541136adad7261d27', 'addColumn tableName=IDENTITY_PROVIDER', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('3.2.0-fix', 'keycloak', 'META-INF/jpa-changelog-3.2.0.xml', '2020-09-27 09:04:49.464201', 40, 'MARK_RAN', '7:550300617e3b59e8af3a6294df8248a3', 'addNotNullConstraint columnName=REALM_ID, tableName=CLIENT_INITIAL_ACCESS', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('3.2.0-fix-with-keycloak-5416', 'keycloak', 'META-INF/jpa-changelog-3.2.0.xml', '2020-09-27 09:04:49.466316', 41, 'MARK_RAN', '7:e3a9482b8931481dc2772a5c07c44f17', 'dropIndex indexName=IDX_CLIENT_INIT_ACC_REALM, tableName=CLIENT_INITIAL_ACCESS; addNotNullConstraint columnName=REALM_ID, tableName=CLIENT_INITIAL_ACCESS; createIndex indexName=IDX_CLIENT_INIT_ACC_REALM, tableName=CLIENT_INITIAL_ACCESS', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('3.2.0-fix-offline-sessions', 'hmlnarik', 'META-INF/jpa-changelog-3.2.0.xml', '2020-09-27 09:04:49.470387', 42, 'EXECUTED', '7:72b07d85a2677cb257edb02b408f332d', 'customChange', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('3.2.0-fixed', 'keycloak', 'META-INF/jpa-changelog-3.2.0.xml', '2020-09-27 09:04:49.544396', 43, 'EXECUTED', '7:a72a7858967bd414835d19e04d880312', 'addColumn tableName=REALM; dropPrimaryKey constraintName=CONSTRAINT_OFFL_CL_SES_PK2, tableName=OFFLINE_CLIENT_SESSION; dropColumn columnName=CLIENT_SESSION_ID, tableName=OFFLINE_CLIENT_SESSION; addPrimaryKey constraintName=CONSTRAINT_OFFL_CL_SES_P...', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('3.3.0', 'keycloak', 'META-INF/jpa-changelog-3.3.0.xml', '2020-09-27 09:04:49.547902', 44, 'EXECUTED', '7:94edff7cf9ce179e7e85f0cd78a3cf2c', 'addColumn tableName=USER_ENTITY', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('authz-3.4.0.CR1-resource-server-pk-change-part2-KEYCLOAK-6095', 'hmlnarik@redhat.com', 'META-INF/jpa-changelog-authz-3.4.0.CR1.xml', '2020-09-27 09:04:49.555151', 46, 'EXECUTED', '7:e64b5dcea7db06077c6e57d3b9e5ca14', 'customChange', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('authz-3.4.0.CR1-resource-server-pk-change-part3-fixed', 'glavoie@gmail.com', 'META-INF/jpa-changelog-authz-3.4.0.CR1.xml', '2020-09-27 09:04:49.556629', 47, 'MARK_RAN', '7:fd8cf02498f8b1e72496a20afc75178c', 'dropIndex indexName=IDX_RES_SERV_POL_RES_SERV, tableName=RESOURCE_SERVER_POLICY; dropIndex indexName=IDX_RES_SRV_RES_RES_SRV, tableName=RESOURCE_SERVER_RESOURCE; dropIndex indexName=IDX_RES_SRV_SCOPE_RES_SRV, tableName=RESOURCE_SERVER_SCOPE', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('authz-3.4.0.CR1-resource-server-pk-change-part3-fixed-nodropindex', 'glavoie@gmail.com', 'META-INF/jpa-changelog-authz-3.4.0.CR1.xml', '2020-09-27 09:04:49.582041', 48, 'EXECUTED', '7:542794f25aa2b1fbabb7e577d6646319', 'addNotNullConstraint columnName=RESOURCE_SERVER_CLIENT_ID, tableName=RESOURCE_SERVER_POLICY; addNotNullConstraint columnName=RESOURCE_SERVER_CLIENT_ID, tableName=RESOURCE_SERVER_RESOURCE; addNotNullConstraint columnName=RESOURCE_SERVER_CLIENT_ID, ...', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('authn-3.4.0.CR1-refresh-token-max-reuse', 'glavoie@gmail.com', 'META-INF/jpa-changelog-authz-3.4.0.CR1.xml', '2020-09-27 09:04:49.585958', 49, 'EXECUTED', '7:edad604c882df12f74941dac3cc6d650', 'addColumn tableName=REALM', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('3.4.0', 'keycloak', 'META-INF/jpa-changelog-3.4.0.xml', '2020-09-27 09:04:49.612525', 50, 'EXECUTED', '7:0f88b78b7b46480eb92690cbf5e44900', 'addPrimaryKey constraintName=CONSTRAINT_REALM_DEFAULT_ROLES, tableName=REALM_DEFAULT_ROLES; addPrimaryKey constraintName=CONSTRAINT_COMPOSITE_ROLE, tableName=COMPOSITE_ROLE; addPrimaryKey constraintName=CONSTR_REALM_DEFAULT_GROUPS, tableName=REALM...', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('3.4.0-KEYCLOAK-5230', 'hmlnarik@redhat.com', 'META-INF/jpa-changelog-3.4.0.xml', '2020-09-27 09:04:49.631653', 51, 'EXECUTED', '7:d560e43982611d936457c327f872dd59', 'createIndex indexName=IDX_FU_ATTRIBUTE, tableName=FED_USER_ATTRIBUTE; createIndex indexName=IDX_FU_CONSENT, tableName=FED_USER_CONSENT; createIndex indexName=IDX_FU_CONSENT_RU, tableName=FED_USER_CONSENT; createIndex indexName=IDX_FU_CREDENTIAL, t...', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('3.4.1', 'psilva@redhat.com', 'META-INF/jpa-changelog-3.4.1.xml', '2020-09-27 09:04:49.634311', 52, 'EXECUTED', '7:c155566c42b4d14ef07059ec3b3bbd8e', 'modifyDataType columnName=VALUE, tableName=CLIENT_ATTRIBUTES', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('3.4.2', 'keycloak', 'META-INF/jpa-changelog-3.4.2.xml', '2020-09-27 09:04:49.636577', 53, 'EXECUTED', '7:b40376581f12d70f3c89ba8ddf5b7dea', 'update tableName=REALM', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('3.4.2-KEYCLOAK-5172', 'mkanis@redhat.com', 'META-INF/jpa-changelog-3.4.2.xml', '2020-09-27 09:04:49.63894', 54, 'EXECUTED', '7:a1132cc395f7b95b3646146c2e38f168', 'update tableName=CLIENT', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('4.0.0-KEYCLOAK-6335', 'bburke@redhat.com', 'META-INF/jpa-changelog-4.0.0.xml', '2020-09-27 09:04:49.643327', 55, 'EXECUTED', '7:d8dc5d89c789105cfa7ca0e82cba60af', 'createTable tableName=CLIENT_AUTH_FLOW_BINDINGS; addPrimaryKey constraintName=C_CLI_FLOW_BIND, tableName=CLIENT_AUTH_FLOW_BINDINGS', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('4.0.0-CLEANUP-UNUSED-TABLE', 'bburke@redhat.com', 'META-INF/jpa-changelog-4.0.0.xml', '2020-09-27 09:04:49.646894', 56, 'EXECUTED', '7:7822e0165097182e8f653c35517656a3', 'dropTable tableName=CLIENT_IDENTITY_PROV_MAPPING', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('4.0.0-KEYCLOAK-6228', 'bburke@redhat.com', 'META-INF/jpa-changelog-4.0.0.xml', '2020-09-27 09:04:49.660594', 57, 'EXECUTED', '7:c6538c29b9c9a08f9e9ea2de5c2b6375', 'dropUniqueConstraint constraintName=UK_JKUWUVD56ONTGSUHOGM8UEWRT, tableName=USER_CONSENT; dropNotNullConstraint columnName=CLIENT_ID, tableName=USER_CONSENT; addColumn tableName=USER_CONSENT; addUniqueConstraint constraintName=UK_JKUWUVD56ONTGSUHO...', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('4.0.0-KEYCLOAK-5579-fixed', 'mposolda@redhat.com', 'META-INF/jpa-changelog-4.0.0.xml', '2020-09-27 09:04:49.725387', 58, 'EXECUTED', '7:6d4893e36de22369cf73bcb051ded875', 'dropForeignKeyConstraint baseTableName=CLIENT_TEMPLATE_ATTRIBUTES, constraintName=FK_CL_TEMPL_ATTR_TEMPL; renameTable newTableName=CLIENT_SCOPE_ATTRIBUTES, oldTableName=CLIENT_TEMPLATE_ATTRIBUTES; renameColumn newColumnName=SCOPE_ID, oldColumnName...', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('authz-4.0.0.CR1', 'psilva@redhat.com', 'META-INF/jpa-changelog-authz-4.0.0.CR1.xml', '2020-09-27 09:04:49.742325', 59, 'EXECUTED', '7:57960fc0b0f0dd0563ea6f8b2e4a1707', 'createTable tableName=RESOURCE_SERVER_PERM_TICKET; addPrimaryKey constraintName=CONSTRAINT_FAPMT, tableName=RESOURCE_SERVER_PERM_TICKET; addForeignKeyConstraint baseTableName=RESOURCE_SERVER_PERM_TICKET, constraintName=FK_FRSRHO213XCX4WNKOG82SSPMT...', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('authz-4.0.0.Beta3', 'psilva@redhat.com', 'META-INF/jpa-changelog-authz-4.0.0.Beta3.xml', '2020-09-27 09:04:49.746364', 60, 'EXECUTED', '7:2b4b8bff39944c7097977cc18dbceb3b', 'addColumn tableName=RESOURCE_SERVER_POLICY; addColumn tableName=RESOURCE_SERVER_PERM_TICKET; addForeignKeyConstraint baseTableName=RESOURCE_SERVER_PERM_TICKET, constraintName=FK_FRSRPO2128CX4WNKOG82SSRFY, referencedTableName=RESOURCE_SERVER_POLICY', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('authz-4.2.0.Final', 'mhajas@redhat.com', 'META-INF/jpa-changelog-authz-4.2.0.Final.xml', '2020-09-27 09:04:49.751823', 61, 'EXECUTED', '7:2aa42a964c59cd5b8ca9822340ba33a8', 'createTable tableName=RESOURCE_URIS; addForeignKeyConstraint baseTableName=RESOURCE_URIS, constraintName=FK_RESOURCE_SERVER_URIS, referencedTableName=RESOURCE_SERVER_RESOURCE; customChange; dropColumn columnName=URI, tableName=RESOURCE_SERVER_RESO...', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('authz-4.2.0.Final-KEYCLOAK-9944', 'hmlnarik@redhat.com', 'META-INF/jpa-changelog-authz-4.2.0.Final.xml', '2020-09-27 09:04:49.755222', 62, 'EXECUTED', '7:9ac9e58545479929ba23f4a3087a0346', 'addPrimaryKey constraintName=CONSTRAINT_RESOUR_URIS_PK, tableName=RESOURCE_URIS', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('4.2.0-KEYCLOAK-6313', 'wadahiro@gmail.com', 'META-INF/jpa-changelog-4.2.0.xml', '2020-09-27 09:04:49.757623', 63, 'EXECUTED', '7:14d407c35bc4fe1976867756bcea0c36', 'addColumn tableName=REQUIRED_ACTION_PROVIDER', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('4.3.0-KEYCLOAK-7984', 'wadahiro@gmail.com', 'META-INF/jpa-changelog-4.3.0.xml', '2020-09-27 09:04:49.759859', 64, 'EXECUTED', '7:241a8030c748c8548e346adee548fa93', 'update tableName=REQUIRED_ACTION_PROVIDER', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('4.6.0-KEYCLOAK-7950', 'psilva@redhat.com', 'META-INF/jpa-changelog-4.6.0.xml', '2020-09-27 09:04:49.76194', 65, 'EXECUTED', '7:7d3182f65a34fcc61e8d23def037dc3f', 'update tableName=RESOURCE_SERVER_RESOURCE', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('4.6.0-KEYCLOAK-8377', 'keycloak', 'META-INF/jpa-changelog-4.6.0.xml', '2020-09-27 09:04:49.769779', 66, 'EXECUTED', '7:b30039e00a0b9715d430d1b0636728fa', 'createTable tableName=ROLE_ATTRIBUTE; addPrimaryKey constraintName=CONSTRAINT_ROLE_ATTRIBUTE_PK, tableName=ROLE_ATTRIBUTE; addForeignKeyConstraint baseTableName=ROLE_ATTRIBUTE, constraintName=FK_ROLE_ATTRIBUTE_ID, referencedTableName=KEYCLOAK_ROLE...', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('4.6.0-KEYCLOAK-8555', 'gideonray@gmail.com', 'META-INF/jpa-changelog-4.6.0.xml', '2020-09-27 09:04:49.77324', 67, 'EXECUTED', '7:3797315ca61d531780f8e6f82f258159', 'createIndex indexName=IDX_COMPONENT_PROVIDER_TYPE, tableName=COMPONENT', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('4.7.0-KEYCLOAK-1267', 'sguilhen@redhat.com', 'META-INF/jpa-changelog-4.7.0.xml', '2020-09-27 09:04:49.776582', 68, 'EXECUTED', '7:c7aa4c8d9573500c2d347c1941ff0301', 'addColumn tableName=REALM', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('4.7.0-KEYCLOAK-7275', 'keycloak', 'META-INF/jpa-changelog-4.7.0.xml', '2020-09-27 09:04:49.783374', 69, 'EXECUTED', '7:b207faee394fc074a442ecd42185a5dd', 'renameColumn newColumnName=CREATED_ON, oldColumnName=LAST_SESSION_REFRESH, tableName=OFFLINE_USER_SESSION; addNotNullConstraint columnName=CREATED_ON, tableName=OFFLINE_USER_SESSION; addColumn tableName=OFFLINE_USER_SESSION; customChange; createIn...', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('4.8.0-KEYCLOAK-8835', 'sguilhen@redhat.com', 'META-INF/jpa-changelog-4.8.0.xml', '2020-09-27 09:04:49.787381', 70, 'EXECUTED', '7:ab9a9762faaba4ddfa35514b212c4922', 'addNotNullConstraint columnName=SSO_MAX_LIFESPAN_REMEMBER_ME, tableName=REALM; addNotNullConstraint columnName=SSO_IDLE_TIMEOUT_REMEMBER_ME, tableName=REALM', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('authz-7.0.0-KEYCLOAK-10443', 'psilva@redhat.com', 'META-INF/jpa-changelog-authz-7.0.0.xml', '2020-09-27 09:04:49.79013', 71, 'EXECUTED', '7:b9710f74515a6ccb51b72dc0d19df8c4', 'addColumn tableName=RESOURCE_SERVER', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('8.0.0-adding-credential-columns', 'keycloak', 'META-INF/jpa-changelog-8.0.0.xml', '2020-09-27 09:04:49.795149', 72, 'EXECUTED', '7:ec9707ae4d4f0b7452fee20128083879', 'addColumn tableName=CREDENTIAL; addColumn tableName=FED_USER_CREDENTIAL', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('8.0.0-updating-credential-data-not-oracle', 'keycloak', 'META-INF/jpa-changelog-8.0.0.xml', '2020-09-27 09:04:49.799819', 73, 'EXECUTED', '7:03b3f4b264c3c68ba082250a80b74216', 'update tableName=CREDENTIAL; update tableName=CREDENTIAL; update tableName=CREDENTIAL; update tableName=FED_USER_CREDENTIAL; update tableName=FED_USER_CREDENTIAL; update tableName=FED_USER_CREDENTIAL', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('8.0.0-updating-credential-data-oracle', 'keycloak', 'META-INF/jpa-changelog-8.0.0.xml', '2020-09-27 09:04:49.801282', 74, 'MARK_RAN', '7:64c5728f5ca1f5aa4392217701c4fe23', 'update tableName=CREDENTIAL; update tableName=CREDENTIAL; update tableName=CREDENTIAL; update tableName=FED_USER_CREDENTIAL; update tableName=FED_USER_CREDENTIAL; update tableName=FED_USER_CREDENTIAL', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('8.0.0-credential-cleanup-fixed', 'keycloak', 'META-INF/jpa-changelog-8.0.0.xml', '2020-09-27 09:04:49.814238', 75, 'EXECUTED', '7:b48da8c11a3d83ddd6b7d0c8c2219345', 'dropDefaultValue columnName=COUNTER, tableName=CREDENTIAL; dropDefaultValue columnName=DIGITS, tableName=CREDENTIAL; dropDefaultValue columnName=PERIOD, tableName=CREDENTIAL; dropDefaultValue columnName=ALGORITHM, tableName=CREDENTIAL; dropColumn ...', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('8.0.0-resource-tag-support', 'keycloak', 'META-INF/jpa-changelog-8.0.0.xml', '2020-09-27 09:04:49.818704', 76, 'EXECUTED', '7:a73379915c23bfad3e8f5c6d5c0aa4bd', 'addColumn tableName=MIGRATION_MODEL; createIndex indexName=IDX_UPDATE_TIME, tableName=MIGRATION_MODEL', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('9.0.0-always-display-client', 'keycloak', 'META-INF/jpa-changelog-9.0.0.xml', '2020-09-27 09:04:49.821442', 77, 'EXECUTED', '7:39e0073779aba192646291aa2332493d', 'addColumn tableName=CLIENT', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('9.0.0-drop-constraints-for-column-increase', 'keycloak', 'META-INF/jpa-changelog-9.0.0.xml', '2020-09-27 09:04:49.823009', 78, 'MARK_RAN', '7:81f87368f00450799b4bf42ea0b3ec34', 'dropUniqueConstraint constraintName=UK_FRSR6T700S9V50BU18WS5PMT, tableName=RESOURCE_SERVER_PERM_TICKET; dropUniqueConstraint constraintName=UK_FRSR6T700S9V50BU18WS5HA6, tableName=RESOURCE_SERVER_RESOURCE; dropPrimaryKey constraintName=CONSTRAINT_O...', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('9.0.0-increase-column-size-federated-fk', 'keycloak', 'META-INF/jpa-changelog-9.0.0.xml', '2020-09-27 09:04:49.838248', 79, 'EXECUTED', '7:20b37422abb9fb6571c618148f013a15', 'modifyDataType columnName=CLIENT_ID, tableName=FED_USER_CONSENT; modifyDataType columnName=CLIENT_REALM_CONSTRAINT, tableName=KEYCLOAK_ROLE; modifyDataType columnName=OWNER, tableName=RESOURCE_SERVER_POLICY; modifyDataType columnName=CLIENT_ID, ta...', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('9.0.0-recreate-constraints-after-column-increase', 'keycloak', 'META-INF/jpa-changelog-9.0.0.xml', '2020-09-27 09:04:49.840084', 80, 'MARK_RAN', '7:1970bb6cfb5ee800736b95ad3fb3c78a', 'addNotNullConstraint columnName=CLIENT_ID, tableName=OFFLINE_CLIENT_SESSION; addNotNullConstraint columnName=OWNER, tableName=RESOURCE_SERVER_PERM_TICKET; addNotNullConstraint columnName=REQUESTER, tableName=RESOURCE_SERVER_PERM_TICKET; addNotNull...', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('9.0.1-add-index-to-client.client_id', 'keycloak', 'META-INF/jpa-changelog-9.0.1.xml', '2020-09-27 09:04:49.844121', 81, 'EXECUTED', '7:45d9b25fc3b455d522d8dcc10a0f4c80', 'createIndex indexName=IDX_CLIENT_ID, tableName=CLIENT', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('9.0.1-KEYCLOAK-12579-drop-constraints', 'keycloak', 'META-INF/jpa-changelog-9.0.1.xml', '2020-09-27 09:04:49.845749', 82, 'MARK_RAN', '7:890ae73712bc187a66c2813a724d037f', 'dropUniqueConstraint constraintName=SIBLING_NAMES, tableName=KEYCLOAK_GROUP', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('9.0.1-KEYCLOAK-12579-add-not-null-constraint', 'keycloak', 'META-INF/jpa-changelog-9.0.1.xml', '2020-09-27 09:04:49.849013', 83, 'EXECUTED', '7:0a211980d27fafe3ff50d19a3a29b538', 'addNotNullConstraint columnName=PARENT_GROUP, tableName=KEYCLOAK_GROUP', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('9.0.1-KEYCLOAK-12579-recreate-constraints', 'keycloak', 'META-INF/jpa-changelog-9.0.1.xml', '2020-09-27 09:04:49.850814', 84, 'MARK_RAN', '7:a161e2ae671a9020fff61e996a207377', 'addUniqueConstraint constraintName=SIBLING_NAMES, tableName=KEYCLOAK_GROUP', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('9.0.1-add-index-to-events', 'keycloak', 'META-INF/jpa-changelog-9.0.1.xml', '2020-09-27 09:04:49.85479', 85, 'EXECUTED', '7:01c49302201bdf815b0a18d1f98a55dc', 'createIndex indexName=IDX_EVENT_TIME, tableName=EVENT_ENTITY', '', NULL, '3.5.4', NULL, NULL, '1197488654');
INSERT INTO public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) VALUES ('map-remove-ri', 'keycloak', 'META-INF/jpa-changelog-11.0.0.xml', '2020-09-27 09:04:49.85846', 86, 'EXECUTED', '7:3dace6b144c11f53f1ad2c0361279b86', 'dropForeignKeyConstraint baseTableName=REALM, constraintName=FK_TRAF444KK6QRKMS7N56AIWQ5Y; dropForeignKeyConstraint baseTableName=KEYCLOAK_ROLE, constraintName=FK_KJHO5LE2C0RAL09FL8CM9WFW9', '', NULL, '3.5.4', NULL, NULL, '1197488654');


--
-- Data for Name: databasechangeloglock; Type: TABLE DATA; Schema: public; Owner: keycloak
--

INSERT INTO public.databasechangeloglock (id, locked, lockgranted, lockedby) VALUES (1, false, NULL, NULL);
INSERT INTO public.databasechangeloglock (id, locked, lockgranted, lockedby) VALUES (1000, false, NULL, NULL);
INSERT INTO public.databasechangeloglock (id, locked, lockgranted, lockedby) VALUES (1001, false, NULL, NULL);


--
-- Data for Name: default_client_scope; Type: TABLE DATA; Schema: public; Owner: keycloak
--

INSERT INTO public.default_client_scope (realm_id, scope_id, default_scope) VALUES ('master', '4035fc15-690d-4c90-b89d-86d01e707f35', false);
INSERT INTO public.default_client_scope (realm_id, scope_id, default_scope) VALUES ('master', '2e8cd5e6-27f8-4cc2-895e-c30301a65beb', true);
INSERT INTO public.default_client_scope (realm_id, scope_id, default_scope) VALUES ('master', '4ca8a7dd-e3f3-41ef-9aa5-a9b8ba4f0530', true);
INSERT INTO public.default_client_scope (realm_id, scope_id, default_scope) VALUES ('master', '42ccd2ad-5bc2-431c-b6a6-95f7fdbcc81b', true);
INSERT INTO public.default_client_scope (realm_id, scope_id, default_scope) VALUES ('master', 'e3e1bbcd-c40e-4221-855c-eb3562c6b18e', false);
INSERT INTO public.default_client_scope (realm_id, scope_id, default_scope) VALUES ('master', 'ef3c3a3a-c8a3-4f99-9596-c4e31bdeb40d', false);
INSERT INTO public.default_client_scope (realm_id, scope_id, default_scope) VALUES ('master', '7d5439b1-3729-45d7-98dc-1d445941ec66', true);
INSERT INTO public.default_client_scope (realm_id, scope_id, default_scope) VALUES ('master', 'ae057e8c-8740-4458-b6ea-bc95ab61f78f', true);
INSERT INTO public.default_client_scope (realm_id, scope_id, default_scope) VALUES ('master', 'a493c620-e1ae-4adb-a717-acb8ef2fc101', false);
INSERT INTO public.default_client_scope (realm_id, scope_id, default_scope) VALUES ('Pigeon', '550c6fe9-dcf4-456b-9fc7-8775e4508881', false);
INSERT INTO public.default_client_scope (realm_id, scope_id, default_scope) VALUES ('Pigeon', 'cf33b05c-c77a-4266-bbde-e819a3335742', true);
INSERT INTO public.default_client_scope (realm_id, scope_id, default_scope) VALUES ('Pigeon', 'e89ebe12-37cd-45f1-98a7-ab0c71a70db1', true);
INSERT INTO public.default_client_scope (realm_id, scope_id, default_scope) VALUES ('Pigeon', '7708a8c8-6905-4925-bb27-38254d555ec9', true);
INSERT INTO public.default_client_scope (realm_id, scope_id, default_scope) VALUES ('Pigeon', '223d68bc-5543-458b-920f-4f1c97cf5862', false);
INSERT INTO public.default_client_scope (realm_id, scope_id, default_scope) VALUES ('Pigeon', '5ce90d42-9e1b-421e-a056-49be89e756f3', false);
INSERT INTO public.default_client_scope (realm_id, scope_id, default_scope) VALUES ('Pigeon', 'ed8fd77d-438e-4b08-8588-5a720950bde6', true);
INSERT INTO public.default_client_scope (realm_id, scope_id, default_scope) VALUES ('Pigeon', '60b1e0fd-e5d0-4e3a-b50f-36af09c7e718', true);
INSERT INTO public.default_client_scope (realm_id, scope_id, default_scope) VALUES ('Pigeon', '936de1ec-a1af-453f-8056-69bce86fa57e', false);


--
-- Data for Name: event_entity; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: fed_user_attribute; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: fed_user_consent; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: fed_user_consent_cl_scope; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: fed_user_credential; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: fed_user_group_membership; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: fed_user_required_action; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: fed_user_role_mapping; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: federated_identity; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: federated_user; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: group_attribute; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: group_role_mapping; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: identity_provider; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: identity_provider_config; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: identity_provider_mapper; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: idp_mapper_config; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: keycloak_group; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: keycloak_role; Type: TABLE DATA; Schema: public; Owner: keycloak
--

INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('9e53afad-33eb-4d71-a395-35cf624cc4d2', 'master', false, '${role_admin}', 'admin', 'master', NULL, 'master');
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('d8cd69ab-c099-4ddd-bf0f-25d68cfd1434', 'master', false, '${role_create-realm}', 'create-realm', 'master', NULL, 'master');
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('7950bc15-24da-4ccc-8dde-bfc8970e59c9', 'cb4f8d2d-4a93-4e80-8abb-0e7ad3d490c3', true, '${role_create-client}', 'create-client', 'master', 'cb4f8d2d-4a93-4e80-8abb-0e7ad3d490c3', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('8a712323-c3f4-4b9e-a080-64552d00470c', 'cb4f8d2d-4a93-4e80-8abb-0e7ad3d490c3', true, '${role_view-realm}', 'view-realm', 'master', 'cb4f8d2d-4a93-4e80-8abb-0e7ad3d490c3', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('34b2a407-8ae9-4a11-b712-eeb6253855a6', 'cb4f8d2d-4a93-4e80-8abb-0e7ad3d490c3', true, '${role_view-users}', 'view-users', 'master', 'cb4f8d2d-4a93-4e80-8abb-0e7ad3d490c3', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('fd9ff717-f640-41ef-9e75-e90982e2f6c4', 'cb4f8d2d-4a93-4e80-8abb-0e7ad3d490c3', true, '${role_view-clients}', 'view-clients', 'master', 'cb4f8d2d-4a93-4e80-8abb-0e7ad3d490c3', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('499bc0c5-08f8-4a83-ab94-9e102cbfeede', 'cb4f8d2d-4a93-4e80-8abb-0e7ad3d490c3', true, '${role_view-events}', 'view-events', 'master', 'cb4f8d2d-4a93-4e80-8abb-0e7ad3d490c3', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('34cbb3c1-4f8a-409c-9281-9dd4de29dbd0', 'cb4f8d2d-4a93-4e80-8abb-0e7ad3d490c3', true, '${role_view-identity-providers}', 'view-identity-providers', 'master', 'cb4f8d2d-4a93-4e80-8abb-0e7ad3d490c3', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('186ac9d0-fac9-46d0-8dc7-87af8bbc6bb8', 'cb4f8d2d-4a93-4e80-8abb-0e7ad3d490c3', true, '${role_view-authorization}', 'view-authorization', 'master', 'cb4f8d2d-4a93-4e80-8abb-0e7ad3d490c3', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('50df2877-b9f3-4069-a8fb-7ca77704ec08', 'cb4f8d2d-4a93-4e80-8abb-0e7ad3d490c3', true, '${role_manage-realm}', 'manage-realm', 'master', 'cb4f8d2d-4a93-4e80-8abb-0e7ad3d490c3', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('09f8fe0c-80f6-45cd-bc9a-352e86895ab5', 'cb4f8d2d-4a93-4e80-8abb-0e7ad3d490c3', true, '${role_manage-users}', 'manage-users', 'master', 'cb4f8d2d-4a93-4e80-8abb-0e7ad3d490c3', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('aabb0d67-2bab-454a-87f6-a31f7a7d892e', 'cb4f8d2d-4a93-4e80-8abb-0e7ad3d490c3', true, '${role_manage-clients}', 'manage-clients', 'master', 'cb4f8d2d-4a93-4e80-8abb-0e7ad3d490c3', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('eaa33023-aa86-48d9-92ec-92bffb23855c', 'cb4f8d2d-4a93-4e80-8abb-0e7ad3d490c3', true, '${role_manage-events}', 'manage-events', 'master', 'cb4f8d2d-4a93-4e80-8abb-0e7ad3d490c3', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('b17fa902-910c-4b9f-95e4-aa72d4854ae8', 'cb4f8d2d-4a93-4e80-8abb-0e7ad3d490c3', true, '${role_manage-identity-providers}', 'manage-identity-providers', 'master', 'cb4f8d2d-4a93-4e80-8abb-0e7ad3d490c3', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('b177f932-a668-46d2-89e8-d1fb0b3fa162', 'cb4f8d2d-4a93-4e80-8abb-0e7ad3d490c3', true, '${role_manage-authorization}', 'manage-authorization', 'master', 'cb4f8d2d-4a93-4e80-8abb-0e7ad3d490c3', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('b5c508ec-8403-42d9-b9e8-c32181b386ce', 'cb4f8d2d-4a93-4e80-8abb-0e7ad3d490c3', true, '${role_query-users}', 'query-users', 'master', 'cb4f8d2d-4a93-4e80-8abb-0e7ad3d490c3', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('0b4e0637-cdb2-4d51-bdd6-64a19f30c13e', 'cb4f8d2d-4a93-4e80-8abb-0e7ad3d490c3', true, '${role_query-clients}', 'query-clients', 'master', 'cb4f8d2d-4a93-4e80-8abb-0e7ad3d490c3', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('077e35c5-8747-4e8c-bcd7-22a6ccc17aee', 'cb4f8d2d-4a93-4e80-8abb-0e7ad3d490c3', true, '${role_query-realms}', 'query-realms', 'master', 'cb4f8d2d-4a93-4e80-8abb-0e7ad3d490c3', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('38985c66-6663-49db-8f20-3c60758303d6', 'cb4f8d2d-4a93-4e80-8abb-0e7ad3d490c3', true, '${role_query-groups}', 'query-groups', 'master', 'cb4f8d2d-4a93-4e80-8abb-0e7ad3d490c3', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('90d1d12e-f378-4eb5-a7ba-79df4ec52ddc', '28f72ae4-7c66-471d-8b7e-bbc918dda730', true, '${role_view-profile}', 'view-profile', 'master', '28f72ae4-7c66-471d-8b7e-bbc918dda730', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('35ec6eb5-a8a9-4b8c-ae10-31616ab33a12', '28f72ae4-7c66-471d-8b7e-bbc918dda730', true, '${role_manage-account}', 'manage-account', 'master', '28f72ae4-7c66-471d-8b7e-bbc918dda730', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('4ebe9f4b-e14b-4472-9d8f-012f0f5f711b', '28f72ae4-7c66-471d-8b7e-bbc918dda730', true, '${role_manage-account-links}', 'manage-account-links', 'master', '28f72ae4-7c66-471d-8b7e-bbc918dda730', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('f40b3498-1b8e-4649-933a-5e4ada9dff85', '28f72ae4-7c66-471d-8b7e-bbc918dda730', true, '${role_view-applications}', 'view-applications', 'master', '28f72ae4-7c66-471d-8b7e-bbc918dda730', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('23ba686a-2f46-4021-bae6-10c997afbdc2', '28f72ae4-7c66-471d-8b7e-bbc918dda730', true, '${role_view-consent}', 'view-consent', 'master', '28f72ae4-7c66-471d-8b7e-bbc918dda730', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('3bbe8bc1-2462-4f65-a144-90547f3b8126', '28f72ae4-7c66-471d-8b7e-bbc918dda730', true, '${role_manage-consent}', 'manage-consent', 'master', '28f72ae4-7c66-471d-8b7e-bbc918dda730', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('09bef151-7c21-46c3-94bd-53517e89728b', '25deb158-90c7-4344-aede-76e0170e6671', true, '${role_read-token}', 'read-token', 'master', '25deb158-90c7-4344-aede-76e0170e6671', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('1ec2d517-a33d-401b-b4f3-9c1575433e3f', 'cb4f8d2d-4a93-4e80-8abb-0e7ad3d490c3', true, '${role_impersonation}', 'impersonation', 'master', 'cb4f8d2d-4a93-4e80-8abb-0e7ad3d490c3', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('f06b8a30-ffea-4f78-9fdb-415af36b8a8c', 'master', false, '${role_offline-access}', 'offline_access', 'master', NULL, 'master');
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('1a1644c0-efb8-4118-96e6-2388a1a7e45f', 'master', false, '${role_uma_authorization}', 'uma_authorization', 'master', NULL, 'master');
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('e4b19ecf-e42f-453c-803d-f0d7a792fbc9', '1fa12044-615a-4737-ba5e-e10a39858b63', true, '${role_create-client}', 'create-client', 'master', '1fa12044-615a-4737-ba5e-e10a39858b63', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('d8a44421-d1ac-4d59-b1ed-4af01411487e', '1fa12044-615a-4737-ba5e-e10a39858b63', true, '${role_view-realm}', 'view-realm', 'master', '1fa12044-615a-4737-ba5e-e10a39858b63', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('e59dd444-d4e2-40fe-8467-39303950efda', '1fa12044-615a-4737-ba5e-e10a39858b63', true, '${role_view-users}', 'view-users', 'master', '1fa12044-615a-4737-ba5e-e10a39858b63', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('31e7d28b-72a5-444e-bf1d-897741c198ad', '1fa12044-615a-4737-ba5e-e10a39858b63', true, '${role_view-clients}', 'view-clients', 'master', '1fa12044-615a-4737-ba5e-e10a39858b63', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('0d2840c9-4d5e-4e5c-9f6a-3719cd79597f', '1fa12044-615a-4737-ba5e-e10a39858b63', true, '${role_view-events}', 'view-events', 'master', '1fa12044-615a-4737-ba5e-e10a39858b63', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('000de222-9a3d-409b-b94a-cb8528e18242', '1fa12044-615a-4737-ba5e-e10a39858b63', true, '${role_view-identity-providers}', 'view-identity-providers', 'master', '1fa12044-615a-4737-ba5e-e10a39858b63', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('ace11d3d-ac58-41bb-b92a-c1ffe0f1f1f5', '1fa12044-615a-4737-ba5e-e10a39858b63', true, '${role_view-authorization}', 'view-authorization', 'master', '1fa12044-615a-4737-ba5e-e10a39858b63', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('18701695-8d1f-4442-9c90-67557f0dbba5', '1fa12044-615a-4737-ba5e-e10a39858b63', true, '${role_manage-realm}', 'manage-realm', 'master', '1fa12044-615a-4737-ba5e-e10a39858b63', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('daedf9cc-20d6-4c19-aa3c-e25b74e1b3d7', '1fa12044-615a-4737-ba5e-e10a39858b63', true, '${role_manage-users}', 'manage-users', 'master', '1fa12044-615a-4737-ba5e-e10a39858b63', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('0e7b004e-b6a9-49fe-9896-95a35ca63b3a', '1fa12044-615a-4737-ba5e-e10a39858b63', true, '${role_manage-clients}', 'manage-clients', 'master', '1fa12044-615a-4737-ba5e-e10a39858b63', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('6779702f-381c-497b-ba4b-eb34d47b69cf', '1fa12044-615a-4737-ba5e-e10a39858b63', true, '${role_manage-events}', 'manage-events', 'master', '1fa12044-615a-4737-ba5e-e10a39858b63', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('d4f98388-c94a-4d1c-b20f-f722037d80c2', '1fa12044-615a-4737-ba5e-e10a39858b63', true, '${role_manage-identity-providers}', 'manage-identity-providers', 'master', '1fa12044-615a-4737-ba5e-e10a39858b63', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('c6d95f3f-3f0f-4a5a-a343-bcff9c7323bd', '1fa12044-615a-4737-ba5e-e10a39858b63', true, '${role_manage-authorization}', 'manage-authorization', 'master', '1fa12044-615a-4737-ba5e-e10a39858b63', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('e45918c3-9aa9-46d0-9cfa-5c58af8895d1', '1fa12044-615a-4737-ba5e-e10a39858b63', true, '${role_query-users}', 'query-users', 'master', '1fa12044-615a-4737-ba5e-e10a39858b63', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('eca4143e-98ec-403c-87fa-cc2517673afc', '1fa12044-615a-4737-ba5e-e10a39858b63', true, '${role_query-clients}', 'query-clients', 'master', '1fa12044-615a-4737-ba5e-e10a39858b63', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('a15a69e1-422c-4162-a15a-1758b2899fdd', '1fa12044-615a-4737-ba5e-e10a39858b63', true, '${role_query-realms}', 'query-realms', 'master', '1fa12044-615a-4737-ba5e-e10a39858b63', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('e23965ab-c364-471b-a7c5-7586cb96ba47', '1fa12044-615a-4737-ba5e-e10a39858b63', true, '${role_query-groups}', 'query-groups', 'master', '1fa12044-615a-4737-ba5e-e10a39858b63', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('308b5b61-0a61-4576-bdfa-92f8dbe9c5bf', '1d9abed0-0453-4d4f-bdde-693069cb1b65', true, '${role_realm-admin}', 'realm-admin', 'Pigeon', '1d9abed0-0453-4d4f-bdde-693069cb1b65', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('2144c23a-72d9-4fc3-8cfe-3545c3d981e0', '1d9abed0-0453-4d4f-bdde-693069cb1b65', true, '${role_create-client}', 'create-client', 'Pigeon', '1d9abed0-0453-4d4f-bdde-693069cb1b65', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('02ba9fb3-ad0e-4a91-a109-d4af5b25894a', '1d9abed0-0453-4d4f-bdde-693069cb1b65', true, '${role_view-realm}', 'view-realm', 'Pigeon', '1d9abed0-0453-4d4f-bdde-693069cb1b65', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('adefa5d5-abed-420e-9626-36a8c69e8541', '1d9abed0-0453-4d4f-bdde-693069cb1b65', true, '${role_view-users}', 'view-users', 'Pigeon', '1d9abed0-0453-4d4f-bdde-693069cb1b65', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('51ba9c8b-4972-4810-a282-305d339be0ba', '1d9abed0-0453-4d4f-bdde-693069cb1b65', true, '${role_view-clients}', 'view-clients', 'Pigeon', '1d9abed0-0453-4d4f-bdde-693069cb1b65', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('e3743b83-e58b-483c-bf0d-5a58b1404d81', '1d9abed0-0453-4d4f-bdde-693069cb1b65', true, '${role_view-events}', 'view-events', 'Pigeon', '1d9abed0-0453-4d4f-bdde-693069cb1b65', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('90b82018-50f4-4f03-9413-2a311bccc67f', '1d9abed0-0453-4d4f-bdde-693069cb1b65', true, '${role_view-identity-providers}', 'view-identity-providers', 'Pigeon', '1d9abed0-0453-4d4f-bdde-693069cb1b65', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('4d910926-2e68-47e3-885f-e8663b33959f', '1d9abed0-0453-4d4f-bdde-693069cb1b65', true, '${role_view-authorization}', 'view-authorization', 'Pigeon', '1d9abed0-0453-4d4f-bdde-693069cb1b65', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('e56f2f9b-bd92-4446-919b-e1233041f0bf', '1d9abed0-0453-4d4f-bdde-693069cb1b65', true, '${role_manage-realm}', 'manage-realm', 'Pigeon', '1d9abed0-0453-4d4f-bdde-693069cb1b65', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('f0d5c272-ca04-440c-8c82-5cb8e84e0906', '1d9abed0-0453-4d4f-bdde-693069cb1b65', true, '${role_manage-users}', 'manage-users', 'Pigeon', '1d9abed0-0453-4d4f-bdde-693069cb1b65', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('1ee45053-abbd-4993-8c02-3fc2a5a0a80e', '1d9abed0-0453-4d4f-bdde-693069cb1b65', true, '${role_manage-clients}', 'manage-clients', 'Pigeon', '1d9abed0-0453-4d4f-bdde-693069cb1b65', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('1b8989d6-6f0c-44a6-a227-8ed2776bba5f', '1d9abed0-0453-4d4f-bdde-693069cb1b65', true, '${role_manage-events}', 'manage-events', 'Pigeon', '1d9abed0-0453-4d4f-bdde-693069cb1b65', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('35703468-b367-4bcd-9a49-8e0207c3e9e2', '1d9abed0-0453-4d4f-bdde-693069cb1b65', true, '${role_manage-identity-providers}', 'manage-identity-providers', 'Pigeon', '1d9abed0-0453-4d4f-bdde-693069cb1b65', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('572373fc-ec55-4b18-959e-5f568bf9699f', '1d9abed0-0453-4d4f-bdde-693069cb1b65', true, '${role_manage-authorization}', 'manage-authorization', 'Pigeon', '1d9abed0-0453-4d4f-bdde-693069cb1b65', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('0d96b327-8899-4617-b6de-de4d9c0f3db5', '1d9abed0-0453-4d4f-bdde-693069cb1b65', true, '${role_query-users}', 'query-users', 'Pigeon', '1d9abed0-0453-4d4f-bdde-693069cb1b65', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('d5bf8a6e-6f00-495b-9097-8a94bb72f11e', '1d9abed0-0453-4d4f-bdde-693069cb1b65', true, '${role_query-clients}', 'query-clients', 'Pigeon', '1d9abed0-0453-4d4f-bdde-693069cb1b65', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('d5be5a41-2fa2-4c33-bf6d-c0f58489136f', '1d9abed0-0453-4d4f-bdde-693069cb1b65', true, '${role_query-realms}', 'query-realms', 'Pigeon', '1d9abed0-0453-4d4f-bdde-693069cb1b65', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('5036bbb1-2a32-451d-bcca-22e8fa6ade82', '1d9abed0-0453-4d4f-bdde-693069cb1b65', true, '${role_query-groups}', 'query-groups', 'Pigeon', '1d9abed0-0453-4d4f-bdde-693069cb1b65', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('baf67380-aeef-4b2b-9e49-ca81f99221ec', 'c90bc19b-2277-43d0-b27a-882fdb8779e3', true, '${role_view-profile}', 'view-profile', 'Pigeon', 'c90bc19b-2277-43d0-b27a-882fdb8779e3', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('a3491bc1-b992-4a5a-8493-0c9f3b5861c4', 'c90bc19b-2277-43d0-b27a-882fdb8779e3', true, '${role_manage-account}', 'manage-account', 'Pigeon', 'c90bc19b-2277-43d0-b27a-882fdb8779e3', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('a0a9c980-f707-4b51-9089-b5d824b84b15', 'c90bc19b-2277-43d0-b27a-882fdb8779e3', true, '${role_manage-account-links}', 'manage-account-links', 'Pigeon', 'c90bc19b-2277-43d0-b27a-882fdb8779e3', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('ecee8e79-03e5-44fa-9756-6a01553be5c6', 'c90bc19b-2277-43d0-b27a-882fdb8779e3', true, '${role_view-applications}', 'view-applications', 'Pigeon', 'c90bc19b-2277-43d0-b27a-882fdb8779e3', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('97a5cb2b-58fc-4275-8687-6e2ef8997dbf', 'c90bc19b-2277-43d0-b27a-882fdb8779e3', true, '${role_view-consent}', 'view-consent', 'Pigeon', 'c90bc19b-2277-43d0-b27a-882fdb8779e3', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('4403bbfa-2e87-4b04-8acb-eaf56946ee6a', 'c90bc19b-2277-43d0-b27a-882fdb8779e3', true, '${role_manage-consent}', 'manage-consent', 'Pigeon', 'c90bc19b-2277-43d0-b27a-882fdb8779e3', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('27417e53-f2a4-4995-be9c-eeecb5aba4fb', '1fa12044-615a-4737-ba5e-e10a39858b63', true, '${role_impersonation}', 'impersonation', 'master', '1fa12044-615a-4737-ba5e-e10a39858b63', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('590f55bb-4649-40ef-8c6c-639213a6be2a', '1d9abed0-0453-4d4f-bdde-693069cb1b65', true, '${role_impersonation}', 'impersonation', 'Pigeon', '1d9abed0-0453-4d4f-bdde-693069cb1b65', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('d82fd960-cfbb-4023-8210-20badc714fd8', '918f70c0-ecb3-4ba3-a077-bee815a49fac', true, '${role_read-token}', 'read-token', 'Pigeon', '918f70c0-ecb3-4ba3-a077-bee815a49fac', NULL);
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('acee9c84-4764-4c5f-81d5-346c06a50590', 'Pigeon', false, '${role_offline-access}', 'offline_access', 'Pigeon', NULL, 'Pigeon');
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('c2282e31-cef9-4592-99b3-7b80183a6c80', 'Pigeon', false, '${role_uma_authorization}', 'uma_authorization', 'Pigeon', NULL, 'Pigeon');
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('d78e2f57-cbf7-4f3d-a5fa-b156013299c4', 'Pigeon', false, 'Deliverer', 'Deliverer', 'Pigeon', NULL, 'Pigeon');
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('3646bacf-a4c1-4836-9121-7bc0a7ea64b2', 'Pigeon', false, 'User', 'User', 'Pigeon', NULL, 'Pigeon');
INSERT INTO public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) VALUES ('93c03fbf-07ab-408f-8ece-b332c6cdf99e', 'Pigeon', false, 'Administrator', 'Administrator', 'Pigeon', NULL, 'Pigeon');


--
-- Data for Name: migration_model; Type: TABLE DATA; Schema: public; Owner: keycloak
--

INSERT INTO public.migration_model (id, version, update_time) VALUES ('3mmnu', '11.0.0', 1601197493);


--
-- Data for Name: offline_client_session; Type: TABLE DATA; Schema: public; Owner: keycloak
--

INSERT INTO public.offline_client_session (user_session_id, client_id, offline_flag, "timestamp", data, client_storage_provider, external_client_id) VALUES ('8c52288b-f614-4b96-9355-f364878695c1', '9319412d-a30e-4c17-87d6-03b80dff2ccd', '1', 1602344888, '{"authMethod":"openid-connect","notes":{"iss":"http://keycloak.local/auth/realms/master","scope":"profile email address phone offline_access roles web-origins"}}', 'local', 'local');
INSERT INTO public.offline_client_session (user_session_id, client_id, offline_flag, "timestamp", data, client_storage_provider, external_client_id) VALUES ('ff6a9973-88ca-442d-8650-2fe303107a54', '9319412d-a30e-4c17-87d6-03b80dff2ccd', '1', 1602346140, '{"authMethod":"openid-connect","notes":{"iss":"http://keycloak.local/auth/realms/master","scope":"profile email address phone offline_access roles web-origins"}}', 'local', 'local');
INSERT INTO public.offline_client_session (user_session_id, client_id, offline_flag, "timestamp", data, client_storage_provider, external_client_id) VALUES ('880b1c7b-afe5-43d8-92f6-d71bac37350e', '9319412d-a30e-4c17-87d6-03b80dff2ccd', '1', 1602346887, '{"authMethod":"openid-connect","notes":{"iss":"http://keycloak.local/auth/realms/master","scope":"profile email address phone offline_access roles web-origins"}}', 'local', 'local');
INSERT INTO public.offline_client_session (user_session_id, client_id, offline_flag, "timestamp", data, client_storage_provider, external_client_id) VALUES ('549bd50b-c6f1-48fe-a971-922e395a76fe', '9319412d-a30e-4c17-87d6-03b80dff2ccd', '1', 1602346914, '{"authMethod":"openid-connect","notes":{"iss":"http://keycloak.local/auth/realms/master","scope":"profile email address phone offline_access roles web-origins"}}', 'local', 'local');
INSERT INTO public.offline_client_session (user_session_id, client_id, offline_flag, "timestamp", data, client_storage_provider, external_client_id) VALUES ('543b8998-91aa-480f-baf9-d091e6bc1734', '9319412d-a30e-4c17-87d6-03b80dff2ccd', '1', 1602347675, '{"authMethod":"openid-connect","notes":{"iss":"http://keycloak.local/auth/realms/master","scope":"profile email address phone offline_access roles web-origins"}}', 'local', 'local');
INSERT INTO public.offline_client_session (user_session_id, client_id, offline_flag, "timestamp", data, client_storage_provider, external_client_id) VALUES ('903dd88f-50df-4b48-8305-f77e4311163d', '9319412d-a30e-4c17-87d6-03b80dff2ccd', '1', 1602347911, '{"authMethod":"openid-connect","notes":{"iss":"http://keycloak.local/auth/realms/master","scope":"profile email address phone offline_access roles web-origins"}}', 'local', 'local');
INSERT INTO public.offline_client_session (user_session_id, client_id, offline_flag, "timestamp", data, client_storage_provider, external_client_id) VALUES ('afb7b4cb-3842-410f-b788-1b54f3b65d6d', '9319412d-a30e-4c17-87d6-03b80dff2ccd', '1', 1602348309, '{"authMethod":"openid-connect","notes":{"iss":"http://keycloak.local/auth/realms/master","scope":"profile email address phone offline_access roles web-origins"}}', 'local', 'local');
INSERT INTO public.offline_client_session (user_session_id, client_id, offline_flag, "timestamp", data, client_storage_provider, external_client_id) VALUES ('7af63ded-da6e-4bdd-b9fc-d6d3d73f9e5e', '9319412d-a30e-4c17-87d6-03b80dff2ccd', '1', 1602348571, '{"authMethod":"openid-connect","notes":{"iss":"http://keycloak.local/auth/realms/master","scope":"profile email address phone offline_access roles web-origins"}}', 'local', 'local');
INSERT INTO public.offline_client_session (user_session_id, client_id, offline_flag, "timestamp", data, client_storage_provider, external_client_id) VALUES ('a1ec06ee-0c79-4d21-ba93-accc500d31d9', '9319412d-a30e-4c17-87d6-03b80dff2ccd', '1', 1602354178, '{"authMethod":"openid-connect","notes":{"iss":"http://keycloak.local/auth/realms/master","scope":"profile email address phone offline_access roles web-origins microprofile-jwt"}}', 'local', 'local');
INSERT INTO public.offline_client_session (user_session_id, client_id, offline_flag, "timestamp", data, client_storage_provider, external_client_id) VALUES ('bc088d48-a4fb-4a1b-89ba-c7c7c8fd1f8a', '9319412d-a30e-4c17-87d6-03b80dff2ccd', '1', 1602354456, '{"authMethod":"openid-connect","notes":{"iss":"http://keycloak.local/auth/realms/master","scope":"profile email address phone offline_access roles web-origins microprofile-jwt"}}', 'local', 'local');
INSERT INTO public.offline_client_session (user_session_id, client_id, offline_flag, "timestamp", data, client_storage_provider, external_client_id) VALUES ('32471a09-b564-4057-8174-a883c436add8', '9319412d-a30e-4c17-87d6-03b80dff2ccd', '1', 1602354613, '{"authMethod":"openid-connect","notes":{"iss":"http://keycloak.local/auth/realms/master","scope":"profile email address phone offline_access roles web-origins microprofile-jwt"}}', 'local', 'local');
INSERT INTO public.offline_client_session (user_session_id, client_id, offline_flag, "timestamp", data, client_storage_provider, external_client_id) VALUES ('79ff1454-0df3-4e97-8f0e-29694825f060', '9319412d-a30e-4c17-87d6-03b80dff2ccd', '1', 1602354700, '{"authMethod":"openid-connect","notes":{"iss":"http://keycloak.local/auth/realms/master","scope":"profile email address phone offline_access roles web-origins microprofile-jwt"}}', 'local', 'local');
INSERT INTO public.offline_client_session (user_session_id, client_id, offline_flag, "timestamp", data, client_storage_provider, external_client_id) VALUES ('97d4724f-00aa-4aa6-be31-e67866e08a23', '9319412d-a30e-4c17-87d6-03b80dff2ccd', '1', 1602354942, '{"authMethod":"openid-connect","notes":{"iss":"http://keycloak.local/auth/realms/master","scope":"profile email address phone offline_access roles web-origins microprofile-jwt"}}', 'local', 'local');
INSERT INTO public.offline_client_session (user_session_id, client_id, offline_flag, "timestamp", data, client_storage_provider, external_client_id) VALUES ('ae49bdde-5077-4ad9-8aaa-ea14c08c1583', '9319412d-a30e-4c17-87d6-03b80dff2ccd', '1', 1602357513, '{"authMethod":"openid-connect","notes":{"iss":"http://keycloak.local/auth/realms/master","scope":"profile email address phone offline_access roles web-origins microprofile-jwt"}}', 'local', 'local');
INSERT INTO public.offline_client_session (user_session_id, client_id, offline_flag, "timestamp", data, client_storage_provider, external_client_id) VALUES ('c22338e4-625f-44f6-a2cf-05a0f521bf93', '9319412d-a30e-4c17-87d6-03b80dff2ccd', '1', 1602357536, '{"authMethod":"openid-connect","notes":{"iss":"http://keycloak.local/auth/realms/master","scope":"profile email address phone offline_access roles web-origins microprofile-jwt"}}', 'local', 'local');
INSERT INTO public.offline_client_session (user_session_id, client_id, offline_flag, "timestamp", data, client_storage_provider, external_client_id) VALUES ('66f7ab04-060f-4846-b02a-cf12dc195ffe', '9319412d-a30e-4c17-87d6-03b80dff2ccd', '1', 1602358144, '{"authMethod":"openid-connect","notes":{"iss":"http://keycloak.local/auth/realms/master","scope":"profile email address phone offline_access roles web-origins microprofile-jwt"}}', 'local', 'local');
INSERT INTO public.offline_client_session (user_session_id, client_id, offline_flag, "timestamp", data, client_storage_provider, external_client_id) VALUES ('9c7915c4-ba17-4b7a-a2f8-6193c3a747ba', '9319412d-a30e-4c17-87d6-03b80dff2ccd', '1', 1602360562, '{"authMethod":"openid-connect","notes":{"iss":"http://keycloak.local/auth/realms/master","scope":"profile email address phone offline_access roles web-origins microprofile-jwt"}}', 'local', 'local');
INSERT INTO public.offline_client_session (user_session_id, client_id, offline_flag, "timestamp", data, client_storage_provider, external_client_id) VALUES ('110e9f4e-6217-4853-9304-e17d66d534c8', '9319412d-a30e-4c17-87d6-03b80dff2ccd', '1', 1602360781, '{"authMethod":"openid-connect","notes":{"iss":"http://keycloak.local/auth/realms/master","scope":"profile email address phone offline_access roles web-origins microprofile-jwt"}}', 'local', 'local');
INSERT INTO public.offline_client_session (user_session_id, client_id, offline_flag, "timestamp", data, client_storage_provider, external_client_id) VALUES ('e9bfdaef-7b13-4bda-bba1-537f3283261b', 'b7f813e1-5e4c-40ae-94f4-405af644943e', '1', 1603395118, '{"authMethod":"openid-connect","notes":{"iss":"http://keycloak.local/auth/realms/Pigeon","scope":"profile email address phone offline_access roles web-origins microprofile-jwt"}}', 'local', 'local');
INSERT INTO public.offline_client_session (user_session_id, client_id, offline_flag, "timestamp", data, client_storage_provider, external_client_id) VALUES ('b33ebbe5-b71b-4148-ad2b-3c13da0b907b', 'b7f813e1-5e4c-40ae-94f4-405af644943e', '1', 1603486577, '{"authMethod":"openid-connect","notes":{"iss":"http://keycloak.local/auth/realms/Pigeon","scope":"profile email address phone offline_access roles web-origins microprofile-jwt"}}', 'local', 'local');
INSERT INTO public.offline_client_session (user_session_id, client_id, offline_flag, "timestamp", data, client_storage_provider, external_client_id) VALUES ('09c267cf-45b4-4fe1-adbe-bfd3f4774f30', 'b7f813e1-5e4c-40ae-94f4-405af644943e', '1', 1603529674, '{"authMethod":"openid-connect","notes":{"iss":"http://keycloak.local/auth/realms/Pigeon","scope":"profile email address phone offline_access roles web-origins microprofile-jwt"}}', 'local', 'local');
INSERT INTO public.offline_client_session (user_session_id, client_id, offline_flag, "timestamp", data, client_storage_provider, external_client_id) VALUES ('b63c70d1-0417-4eb5-b975-481a08262565', 'b7f813e1-5e4c-40ae-94f4-405af644943e', '1', 1603530184, '{"authMethod":"openid-connect","notes":{"iss":"http://keycloak.local/auth/realms/Pigeon","scope":"profile email address phone offline_access roles web-origins microprofile-jwt"}}', 'local', 'local');
INSERT INTO public.offline_client_session (user_session_id, client_id, offline_flag, "timestamp", data, client_storage_provider, external_client_id) VALUES ('3b779e5f-fc19-4d92-9137-e57af8ad8c2e', 'b7f813e1-5e4c-40ae-94f4-405af644943e', '1', 1603530640, '{"authMethod":"openid-connect","notes":{"iss":"http://keycloak.local/auth/realms/Pigeon","scope":"profile email address phone offline_access roles web-origins microprofile-jwt"}}', 'local', 'local');
INSERT INTO public.offline_client_session (user_session_id, client_id, offline_flag, "timestamp", data, client_storage_provider, external_client_id) VALUES ('0e44eb6a-2434-4038-834d-b0d7af5214c7', 'b7f813e1-5e4c-40ae-94f4-405af644943e', '1', 1603531271, '{"authMethod":"openid-connect","notes":{"iss":"http://keycloak.local/auth/realms/Pigeon","scope":"profile email address phone offline_access roles web-origins microprofile-jwt"}}', 'local', 'local');
INSERT INTO public.offline_client_session (user_session_id, client_id, offline_flag, "timestamp", data, client_storage_provider, external_client_id) VALUES ('59bb574b-f432-4872-97f8-dc9f60fbe911', 'b7f813e1-5e4c-40ae-94f4-405af644943e', '1', 1603532201, '{"authMethod":"openid-connect","notes":{"iss":"http://keycloak.local/auth/realms/Pigeon","scope":"profile email address phone offline_access roles web-origins microprofile-jwt"}}', 'local', 'local');
INSERT INTO public.offline_client_session (user_session_id, client_id, offline_flag, "timestamp", data, client_storage_provider, external_client_id) VALUES ('b80efe47-6603-4449-9a00-7d31f548a060', 'b7f813e1-5e4c-40ae-94f4-405af644943e', '1', 1603532527, '{"authMethod":"openid-connect","notes":{"iss":"http://keycloak.local/auth/realms/Pigeon","scope":"profile email address phone offline_access roles web-origins microprofile-jwt"}}', 'local', 'local');
INSERT INTO public.offline_client_session (user_session_id, client_id, offline_flag, "timestamp", data, client_storage_provider, external_client_id) VALUES ('61327fcb-c040-4cb6-830e-2f729b853351', 'b7f813e1-5e4c-40ae-94f4-405af644943e', '1', 1603532942, '{"authMethod":"openid-connect","notes":{"iss":"http://keycloak.local/auth/realms/Pigeon","scope":"profile email address phone offline_access roles web-origins microprofile-jwt"}}', 'local', 'local');
INSERT INTO public.offline_client_session (user_session_id, client_id, offline_flag, "timestamp", data, client_storage_provider, external_client_id) VALUES ('c943e86c-19c1-4650-a741-fcec3398408d', 'b7f813e1-5e4c-40ae-94f4-405af644943e', '1', 1603533375, '{"authMethod":"openid-connect","notes":{"iss":"http://keycloak.local/auth/realms/Pigeon","scope":"profile email address phone offline_access roles web-origins microprofile-jwt"}}', 'local', 'local');
INSERT INTO public.offline_client_session (user_session_id, client_id, offline_flag, "timestamp", data, client_storage_provider, external_client_id) VALUES ('3f777d1b-cdd6-4883-8f4c-b3ca7e3bfe61', 'b7f813e1-5e4c-40ae-94f4-405af644943e', '1', 1603534073, '{"authMethod":"openid-connect","notes":{"iss":"http://keycloak.local/auth/realms/Pigeon","scope":"profile email address phone offline_access roles web-origins microprofile-jwt"}}', 'local', 'local');
INSERT INTO public.offline_client_session (user_session_id, client_id, offline_flag, "timestamp", data, client_storage_provider, external_client_id) VALUES ('7be63bf6-c9ca-448d-b02d-11d7516a8f53', 'b7f813e1-5e4c-40ae-94f4-405af644943e', '1', 1603534552, '{"authMethod":"openid-connect","notes":{"iss":"http://keycloak.local/auth/realms/Pigeon","scope":"profile email address phone offline_access roles web-origins microprofile-jwt"}}', 'local', 'local');
INSERT INTO public.offline_client_session (user_session_id, client_id, offline_flag, "timestamp", data, client_storage_provider, external_client_id) VALUES ('cc54175a-e7a6-448c-94bc-46f72248e8a8', 'b7f813e1-5e4c-40ae-94f4-405af644943e', '1', 1603535005, '{"authMethod":"openid-connect","notes":{"iss":"http://keycloak.local/auth/realms/Pigeon","scope":"profile email address phone offline_access roles web-origins microprofile-jwt"}}', 'local', 'local');
INSERT INTO public.offline_client_session (user_session_id, client_id, offline_flag, "timestamp", data, client_storage_provider, external_client_id) VALUES ('af451045-4ab2-468b-9289-f451416d2b4c', 'b7f813e1-5e4c-40ae-94f4-405af644943e', '1', 1603535236, '{"authMethod":"openid-connect","notes":{"iss":"http://keycloak.local/auth/realms/Pigeon","scope":"openid profile email address phone offline_access roles web-origins microprofile-jwt"}}', 'local', 'local');
INSERT INTO public.offline_client_session (user_session_id, client_id, offline_flag, "timestamp", data, client_storage_provider, external_client_id) VALUES ('234bcc8f-6b66-4be3-9399-bfd931529bef', 'b7f813e1-5e4c-40ae-94f4-405af644943e', '1', 1603535641, '{"authMethod":"openid-connect","notes":{"iss":"http://keycloak.local/auth/realms/Pigeon","scope":"openid profile email address phone offline_access roles web-origins microprofile-jwt"}}', 'local', 'local');
INSERT INTO public.offline_client_session (user_session_id, client_id, offline_flag, "timestamp", data, client_storage_provider, external_client_id) VALUES ('48c475a3-aaa1-4959-adb8-774ed9327d4e', 'b7f813e1-5e4c-40ae-94f4-405af644943e', '1', 1603535738, '{"authMethod":"openid-connect","notes":{"iss":"http://keycloak.local/auth/realms/Pigeon","scope":"roles profile email address phone offline_access web-origins microprofile-jwt"}}', 'local', 'local');
INSERT INTO public.offline_client_session (user_session_id, client_id, offline_flag, "timestamp", data, client_storage_provider, external_client_id) VALUES ('f00cde5b-6fd0-47fa-a00f-67548eb97dea', 'b7f813e1-5e4c-40ae-94f4-405af644943e', '1', 1603535762, '{"authMethod":"openid-connect","notes":{"iss":"http://keycloak.local/auth/realms/Pigeon","scope":"roles profile email address phone offline_access web-origins microprofile-jwt"}}', 'local', 'local');
INSERT INTO public.offline_client_session (user_session_id, client_id, offline_flag, "timestamp", data, client_storage_provider, external_client_id) VALUES ('41a7a114-550d-41cb-af0e-3a9f4371923f', 'b7f813e1-5e4c-40ae-94f4-405af644943e', '1', 1603535781, '{"authMethod":"openid-connect","notes":{"iss":"http://keycloak.local/auth/realms/Pigeon","scope":"roles profile email address phone offline_access web-origins microprofile-jwt"}}', 'local', 'local');
INSERT INTO public.offline_client_session (user_session_id, client_id, offline_flag, "timestamp", data, client_storage_provider, external_client_id) VALUES ('d7d7e1a4-ddbd-4e22-a96b-81323f837a26', 'b7f813e1-5e4c-40ae-94f4-405af644943e', '1', 1603535853, '{"authMethod":"openid-connect","notes":{"iss":"http://keycloak.local/auth/realms/Pigeon","scope":"roles profile email address phone offline_access web-origins microprofile-jwt"}}', 'local', 'local');


--
-- Data for Name: offline_user_session; Type: TABLE DATA; Schema: public; Owner: keycloak
--

INSERT INTO public.offline_user_session (user_session_id, user_id, realm_id, created_on, offline_flag, data, last_session_refresh) VALUES ('8c52288b-f614-4b96-9355-f364878695c1', 'b74f2153-a82e-4f45-85b4-591f43dce6af', 'master', 1602344888, '1', '{"ipAddress":"172.6.0.1","authMethod":"openid-connect","rememberMe":false,"started":0,"notes":{"KC_DEVICE_NOTE":"eyJpcEFkZHJlc3MiOiIxNzIuNi4wLjEiLCJvcyI6Ik90aGVyIiwib3NWZXJzaW9uIjoiVW5rbm93biIsImJyb3dzZXIiOiJPdGhlci9Vbmtub3duIiwiZGV2aWNlIjoiT3RoZXIiLCJsYXN0QWNjZXNzIjowLCJtb2JpbGUiOmZhbHNlfQ=="},"state":"LOGGED_IN"}', 1602344846);
INSERT INTO public.offline_user_session (user_session_id, user_id, realm_id, created_on, offline_flag, data, last_session_refresh) VALUES ('ff6a9973-88ca-442d-8650-2fe303107a54', 'b74f2153-a82e-4f45-85b4-591f43dce6af', 'master', 1602346140, '1', '{"ipAddress":"172.6.0.1","authMethod":"openid-connect","rememberMe":false,"started":0,"notes":{"KC_DEVICE_NOTE":"eyJpcEFkZHJlc3MiOiIxNzIuNi4wLjEiLCJvcyI6Ik90aGVyIiwib3NWZXJzaW9uIjoiVW5rbm93biIsImJyb3dzZXIiOiJPdGhlci9Vbmtub3duIiwiZGV2aWNlIjoiT3RoZXIiLCJsYXN0QWNjZXNzIjowLCJtb2JpbGUiOmZhbHNlfQ=="},"state":"LOGGED_IN"}', 1602346107);
INSERT INTO public.offline_user_session (user_session_id, user_id, realm_id, created_on, offline_flag, data, last_session_refresh) VALUES ('880b1c7b-afe5-43d8-92f6-d71bac37350e', 'b74f2153-a82e-4f45-85b4-591f43dce6af', 'master', 1602346887, '1', '{"ipAddress":"172.6.0.1","authMethod":"openid-connect","rememberMe":false,"started":0,"notes":{"KC_DEVICE_NOTE":"eyJpcEFkZHJlc3MiOiIxNzIuNi4wLjEiLCJvcyI6Ik90aGVyIiwib3NWZXJzaW9uIjoiVW5rbm93biIsImJyb3dzZXIiOiJPdGhlci9Vbmtub3duIiwiZGV2aWNlIjoiT3RoZXIiLCJsYXN0QWNjZXNzIjowLCJtb2JpbGUiOmZhbHNlfQ=="},"state":"LOGGED_IN"}', 1602346887);
INSERT INTO public.offline_user_session (user_session_id, user_id, realm_id, created_on, offline_flag, data, last_session_refresh) VALUES ('549bd50b-c6f1-48fe-a971-922e395a76fe', 'b74f2153-a82e-4f45-85b4-591f43dce6af', 'master', 1602346914, '1', '{"ipAddress":"172.6.0.1","authMethod":"openid-connect","rememberMe":false,"started":0,"notes":{"KC_DEVICE_NOTE":"eyJpcEFkZHJlc3MiOiIxNzIuNi4wLjEiLCJvcyI6Ik90aGVyIiwib3NWZXJzaW9uIjoiVW5rbm93biIsImJyb3dzZXIiOiJPdGhlci9Vbmtub3duIiwiZGV2aWNlIjoiT3RoZXIiLCJsYXN0QWNjZXNzIjowLCJtb2JpbGUiOmZhbHNlfQ=="},"state":"LOGGED_IN"}', 1602346887);
INSERT INTO public.offline_user_session (user_session_id, user_id, realm_id, created_on, offline_flag, data, last_session_refresh) VALUES ('543b8998-91aa-480f-baf9-d091e6bc1734', 'b74f2153-a82e-4f45-85b4-591f43dce6af', 'master', 1602347675, '1', '{"ipAddress":"172.6.0.1","authMethod":"openid-connect","rememberMe":false,"started":0,"notes":{"KC_DEVICE_NOTE":"eyJpcEFkZHJlc3MiOiIxNzIuNi4wLjEiLCJvcyI6Ik90aGVyIiwib3NWZXJzaW9uIjoiVW5rbm93biIsImJyb3dzZXIiOiJPdGhlci9Vbmtub3duIiwiZGV2aWNlIjoiT3RoZXIiLCJsYXN0QWNjZXNzIjowLCJtb2JpbGUiOmZhbHNlfQ=="},"state":"LOGGED_IN"}', 1602347667);
INSERT INTO public.offline_user_session (user_session_id, user_id, realm_id, created_on, offline_flag, data, last_session_refresh) VALUES ('903dd88f-50df-4b48-8305-f77e4311163d', 'b74f2153-a82e-4f45-85b4-591f43dce6af', 'master', 1602347911, '1', '{"ipAddress":"172.6.0.1","authMethod":"openid-connect","rememberMe":false,"started":0,"notes":{"KC_DEVICE_NOTE":"eyJpcEFkZHJlc3MiOiIxNzIuNi4wLjEiLCJvcyI6Ik90aGVyIiwib3NWZXJzaW9uIjoiVW5rbm93biIsImJyb3dzZXIiOiJPdGhlci9Vbmtub3duIiwiZGV2aWNlIjoiT3RoZXIiLCJsYXN0QWNjZXNzIjowLCJtb2JpbGUiOmZhbHNlfQ=="},"state":"LOGGED_IN"}', 1602347907);
INSERT INTO public.offline_user_session (user_session_id, user_id, realm_id, created_on, offline_flag, data, last_session_refresh) VALUES ('afb7b4cb-3842-410f-b788-1b54f3b65d6d', 'b74f2153-a82e-4f45-85b4-591f43dce6af', 'master', 1602348309, '1', '{"ipAddress":"172.6.0.1","authMethod":"openid-connect","rememberMe":false,"started":0,"notes":{"KC_DEVICE_NOTE":"eyJpcEFkZHJlc3MiOiIxNzIuNi4wLjEiLCJvcyI6Ik90aGVyIiwib3NWZXJzaW9uIjoiVW5rbm93biIsImJyb3dzZXIiOiJPdGhlci9Vbmtub3duIiwiZGV2aWNlIjoiT3RoZXIiLCJsYXN0QWNjZXNzIjowLCJtb2JpbGUiOmZhbHNlfQ=="},"state":"LOGGED_IN"}', 1602348265);
INSERT INTO public.offline_user_session (user_session_id, user_id, realm_id, created_on, offline_flag, data, last_session_refresh) VALUES ('7af63ded-da6e-4bdd-b9fc-d6d3d73f9e5e', 'b74f2153-a82e-4f45-85b4-591f43dce6af', 'master', 1602348571, '1', '{"ipAddress":"172.6.0.1","authMethod":"openid-connect","rememberMe":false,"started":0,"notes":{"KC_DEVICE_NOTE":"eyJpcEFkZHJlc3MiOiIxNzIuNi4wLjEiLCJvcyI6Ik90aGVyIiwib3NWZXJzaW9uIjoiVW5rbm93biIsImJyb3dzZXIiOiJPdGhlci9Vbmtub3duIiwiZGV2aWNlIjoiT3RoZXIiLCJsYXN0QWNjZXNzIjowLCJtb2JpbGUiOmZhbHNlfQ=="},"state":"LOGGED_IN"}', 1602348566);
INSERT INTO public.offline_user_session (user_session_id, user_id, realm_id, created_on, offline_flag, data, last_session_refresh) VALUES ('a1ec06ee-0c79-4d21-ba93-accc500d31d9', 'b74f2153-a82e-4f45-85b4-591f43dce6af', 'master', 1602354178, '1', '{"ipAddress":"172.6.0.1","authMethod":"openid-connect","rememberMe":false,"started":0,"notes":{"KC_DEVICE_NOTE":"eyJpcEFkZHJlc3MiOiIxNzIuNi4wLjEiLCJvcyI6Ik90aGVyIiwib3NWZXJzaW9uIjoiVW5rbm93biIsImJyb3dzZXIiOiJPdGhlci9Vbmtub3duIiwiZGV2aWNlIjoiT3RoZXIiLCJsYXN0QWNjZXNzIjowLCJtb2JpbGUiOmZhbHNlfQ=="},"state":"LOGGED_IN"}', 1602354138);
INSERT INTO public.offline_user_session (user_session_id, user_id, realm_id, created_on, offline_flag, data, last_session_refresh) VALUES ('bc088d48-a4fb-4a1b-89ba-c7c7c8fd1f8a', 'b74f2153-a82e-4f45-85b4-591f43dce6af', 'master', 1602354456, '1', '{"ipAddress":"172.6.0.1","authMethod":"openid-connect","rememberMe":false,"started":0,"notes":{"KC_DEVICE_NOTE":"eyJpcEFkZHJlc3MiOiIxNzIuNi4wLjEiLCJvcyI6Ik90aGVyIiwib3NWZXJzaW9uIjoiVW5rbm93biIsImJyb3dzZXIiOiJPdGhlci9Vbmtub3duIiwiZGV2aWNlIjoiT3RoZXIiLCJsYXN0QWNjZXNzIjowLCJtb2JpbGUiOmZhbHNlfQ=="},"state":"LOGGED_IN"}', 1602354439);
INSERT INTO public.offline_user_session (user_session_id, user_id, realm_id, created_on, offline_flag, data, last_session_refresh) VALUES ('32471a09-b564-4057-8174-a883c436add8', 'b74f2153-a82e-4f45-85b4-591f43dce6af', 'master', 1602354613, '1', '{"ipAddress":"172.6.0.1","authMethod":"openid-connect","rememberMe":false,"started":0,"notes":{"KC_DEVICE_NOTE":"eyJpcEFkZHJlc3MiOiIxNzIuNi4wLjEiLCJvcyI6Ik90aGVyIiwib3NWZXJzaW9uIjoiVW5rbm93biIsImJyb3dzZXIiOiJPdGhlci9Vbmtub3duIiwiZGV2aWNlIjoiT3RoZXIiLCJsYXN0QWNjZXNzIjowLCJtb2JpbGUiOmZhbHNlfQ=="},"state":"LOGGED_IN"}', 1602354559);
INSERT INTO public.offline_user_session (user_session_id, user_id, realm_id, created_on, offline_flag, data, last_session_refresh) VALUES ('79ff1454-0df3-4e97-8f0e-29694825f060', 'b74f2153-a82e-4f45-85b4-591f43dce6af', 'master', 1602354700, '1', '{"ipAddress":"172.6.0.1","authMethod":"openid-connect","rememberMe":false,"started":0,"notes":{"KC_DEVICE_NOTE":"eyJpcEFkZHJlc3MiOiIxNzIuNi4wLjEiLCJvcyI6Ik90aGVyIiwib3NWZXJzaW9uIjoiVW5rbm93biIsImJyb3dzZXIiOiJPdGhlci9Vbmtub3duIiwiZGV2aWNlIjoiT3RoZXIiLCJsYXN0QWNjZXNzIjowLCJtb2JpbGUiOmZhbHNlfQ=="},"state":"LOGGED_IN"}', 1602354679);
INSERT INTO public.offline_user_session (user_session_id, user_id, realm_id, created_on, offline_flag, data, last_session_refresh) VALUES ('97d4724f-00aa-4aa6-be31-e67866e08a23', 'b74f2153-a82e-4f45-85b4-591f43dce6af', 'master', 1602354942, '1', '{"ipAddress":"172.6.0.1","authMethod":"openid-connect","rememberMe":false,"started":0,"notes":{"KC_DEVICE_NOTE":"eyJpcEFkZHJlc3MiOiIxNzIuNi4wLjEiLCJvcyI6Ik90aGVyIiwib3NWZXJzaW9uIjoiVW5rbm93biIsImJyb3dzZXIiOiJPdGhlci9Vbmtub3duIiwiZGV2aWNlIjoiT3RoZXIiLCJsYXN0QWNjZXNzIjowLCJtb2JpbGUiOmZhbHNlfQ=="},"state":"LOGGED_IN"}', 1602354919);
INSERT INTO public.offline_user_session (user_session_id, user_id, realm_id, created_on, offline_flag, data, last_session_refresh) VALUES ('ae49bdde-5077-4ad9-8aaa-ea14c08c1583', 'b74f2153-a82e-4f45-85b4-591f43dce6af', 'master', 1602357513, '1', '{"ipAddress":"172.6.0.1","authMethod":"openid-connect","rememberMe":false,"started":0,"notes":{"KC_DEVICE_NOTE":"eyJpcEFkZHJlc3MiOiIxNzIuNi4wLjEiLCJvcyI6Ik90aGVyIiwib3NWZXJzaW9uIjoiVW5rbm93biIsImJyb3dzZXIiOiJPdGhlci9Vbmtub3duIiwiZGV2aWNlIjoiT3RoZXIiLCJsYXN0QWNjZXNzIjowLCJtb2JpbGUiOmZhbHNlfQ=="},"state":"LOGGED_IN"}', 1602357500);
INSERT INTO public.offline_user_session (user_session_id, user_id, realm_id, created_on, offline_flag, data, last_session_refresh) VALUES ('c22338e4-625f-44f6-a2cf-05a0f521bf93', 'b74f2153-a82e-4f45-85b4-591f43dce6af', 'master', 1602357536, '1', '{"ipAddress":"172.6.0.1","authMethod":"openid-connect","rememberMe":false,"started":0,"notes":{"KC_DEVICE_NOTE":"eyJpcEFkZHJlc3MiOiIxNzIuNi4wLjEiLCJvcyI6Ik90aGVyIiwib3NWZXJzaW9uIjoiVW5rbm93biIsImJyb3dzZXIiOiJPdGhlci9Vbmtub3duIiwiZGV2aWNlIjoiT3RoZXIiLCJsYXN0QWNjZXNzIjowLCJtb2JpbGUiOmZhbHNlfQ=="},"state":"LOGGED_IN"}', 1602357500);
INSERT INTO public.offline_user_session (user_session_id, user_id, realm_id, created_on, offline_flag, data, last_session_refresh) VALUES ('66f7ab04-060f-4846-b02a-cf12dc195ffe', 'b74f2153-a82e-4f45-85b4-591f43dce6af', 'master', 1602358144, '1', '{"ipAddress":"172.6.0.1","authMethod":"openid-connect","rememberMe":false,"started":0,"notes":{"KC_DEVICE_NOTE":"eyJpcEFkZHJlc3MiOiIxNzIuNi4wLjEiLCJvcyI6Ik90aGVyIiwib3NWZXJzaW9uIjoiVW5rbm93biIsImJyb3dzZXIiOiJPdGhlci9Vbmtub3duIiwiZGV2aWNlIjoiT3RoZXIiLCJsYXN0QWNjZXNzIjowLCJtb2JpbGUiOmZhbHNlfQ=="},"state":"LOGGED_IN"}', 1602358100);
INSERT INTO public.offline_user_session (user_session_id, user_id, realm_id, created_on, offline_flag, data, last_session_refresh) VALUES ('9c7915c4-ba17-4b7a-a2f8-6193c3a747ba', 'b74f2153-a82e-4f45-85b4-591f43dce6af', 'master', 1602360562, '1', '{"ipAddress":"172.6.0.1","authMethod":"openid-connect","rememberMe":false,"started":0,"notes":{"KC_DEVICE_NOTE":"eyJpcEFkZHJlc3MiOiIxNzIuNi4wLjEiLCJvcyI6Ik90aGVyIiwib3NWZXJzaW9uIjoiVW5rbm93biIsImJyb3dzZXIiOiJPdGhlci9Vbmtub3duIiwiZGV2aWNlIjoiT3RoZXIiLCJsYXN0QWNjZXNzIjowLCJtb2JpbGUiOmZhbHNlfQ=="},"state":"LOGGED_IN"}', 1602360561);
INSERT INTO public.offline_user_session (user_session_id, user_id, realm_id, created_on, offline_flag, data, last_session_refresh) VALUES ('110e9f4e-6217-4853-9304-e17d66d534c8', 'b74f2153-a82e-4f45-85b4-591f43dce6af', 'master', 1602360781, '1', '{"ipAddress":"172.6.0.1","authMethod":"openid-connect","rememberMe":false,"started":0,"notes":{"KC_DEVICE_NOTE":"eyJpcEFkZHJlc3MiOiIxNzIuNi4wLjEiLCJvcyI6Ik90aGVyIiwib3NWZXJzaW9uIjoiVW5rbm93biIsImJyb3dzZXIiOiJPdGhlci9Vbmtub3duIiwiZGV2aWNlIjoiT3RoZXIiLCJsYXN0QWNjZXNzIjowLCJtb2JpbGUiOmZhbHNlfQ=="},"state":"LOGGED_IN"}', 1602360741);
INSERT INTO public.offline_user_session (user_session_id, user_id, realm_id, created_on, offline_flag, data, last_session_refresh) VALUES ('e9bfdaef-7b13-4bda-bba1-537f3283261b', '93a43b32-1deb-4b9f-9ebe-d3096335630c', 'Pigeon', 1603395118, '1', '{"ipAddress":"172.6.0.1","authMethod":"openid-connect","rememberMe":false,"started":0,"notes":{"KC_DEVICE_NOTE":"eyJpcEFkZHJlc3MiOiIxNzIuNi4wLjEiLCJvcyI6Ik90aGVyIiwib3NWZXJzaW9uIjoiVW5rbm93biIsImJyb3dzZXIiOiJPdGhlci9Vbmtub3duIiwiZGV2aWNlIjoiT3RoZXIiLCJsYXN0QWNjZXNzIjowLCJtb2JpbGUiOmZhbHNlfQ=="},"state":"LOGGED_IN"}', 1603395075);
INSERT INTO public.offline_user_session (user_session_id, user_id, realm_id, created_on, offline_flag, data, last_session_refresh) VALUES ('b33ebbe5-b71b-4148-ad2b-3c13da0b907b', '93a43b32-1deb-4b9f-9ebe-d3096335630c', 'Pigeon', 1603486577, '1', '{"ipAddress":"172.6.0.1","authMethod":"openid-connect","rememberMe":false,"started":0,"notes":{"KC_DEVICE_NOTE":"eyJpcEFkZHJlc3MiOiIxNzIuNi4wLjEiLCJvcyI6Ik90aGVyIiwib3NWZXJzaW9uIjoiVW5rbm93biIsImJyb3dzZXIiOiJPdGhlci9Vbmtub3duIiwiZGV2aWNlIjoiT3RoZXIiLCJsYXN0QWNjZXNzIjowLCJtb2JpbGUiOmZhbHNlfQ=="},"state":"LOGGED_IN"}', 1603486557);
INSERT INTO public.offline_user_session (user_session_id, user_id, realm_id, created_on, offline_flag, data, last_session_refresh) VALUES ('09c267cf-45b4-4fe1-adbe-bfd3f4774f30', '93a43b32-1deb-4b9f-9ebe-d3096335630c', 'Pigeon', 1603529674, '1', '{"ipAddress":"172.6.0.1","authMethod":"openid-connect","rememberMe":false,"started":0,"notes":{"KC_DEVICE_NOTE":"eyJpcEFkZHJlc3MiOiIxNzIuNi4wLjEiLCJvcyI6Ik90aGVyIiwib3NWZXJzaW9uIjoiVW5rbm93biIsImJyb3dzZXIiOiJPdGhlci9Vbmtub3duIiwiZGV2aWNlIjoiT3RoZXIiLCJsYXN0QWNjZXNzIjowLCJtb2JpbGUiOmZhbHNlfQ=="},"state":"LOGGED_IN"}', 1603529647);
INSERT INTO public.offline_user_session (user_session_id, user_id, realm_id, created_on, offline_flag, data, last_session_refresh) VALUES ('b63c70d1-0417-4eb5-b975-481a08262565', '93a43b32-1deb-4b9f-9ebe-d3096335630c', 'Pigeon', 1603530184, '1', '{"ipAddress":"172.6.0.1","authMethod":"openid-connect","rememberMe":false,"started":0,"notes":{"KC_DEVICE_NOTE":"eyJpcEFkZHJlc3MiOiIxNzIuNi4wLjEiLCJvcyI6Ik90aGVyIiwib3NWZXJzaW9uIjoiVW5rbm93biIsImJyb3dzZXIiOiJPdGhlci9Vbmtub3duIiwiZGV2aWNlIjoiT3RoZXIiLCJsYXN0QWNjZXNzIjowLCJtb2JpbGUiOmZhbHNlfQ=="},"state":"LOGGED_IN"}', 1603530127);
INSERT INTO public.offline_user_session (user_session_id, user_id, realm_id, created_on, offline_flag, data, last_session_refresh) VALUES ('3b779e5f-fc19-4d92-9137-e57af8ad8c2e', '93a43b32-1deb-4b9f-9ebe-d3096335630c', 'Pigeon', 1603530640, '1', '{"ipAddress":"172.6.0.1","authMethod":"openid-connect","rememberMe":false,"started":0,"notes":{"KC_DEVICE_NOTE":"eyJpcEFkZHJlc3MiOiIxNzIuNi4wLjEiLCJvcyI6Ik90aGVyIiwib3NWZXJzaW9uIjoiVW5rbm93biIsImJyb3dzZXIiOiJPdGhlci9Vbmtub3duIiwiZGV2aWNlIjoiT3RoZXIiLCJsYXN0QWNjZXNzIjowLCJtb2JpbGUiOmZhbHNlfQ=="},"state":"LOGGED_IN"}', 1603530607);
INSERT INTO public.offline_user_session (user_session_id, user_id, realm_id, created_on, offline_flag, data, last_session_refresh) VALUES ('0e44eb6a-2434-4038-834d-b0d7af5214c7', '93a43b32-1deb-4b9f-9ebe-d3096335630c', 'Pigeon', 1603531271, '1', '{"ipAddress":"172.6.0.1","authMethod":"openid-connect","rememberMe":false,"started":0,"notes":{"KC_DEVICE_NOTE":"eyJpcEFkZHJlc3MiOiIxNzIuNi4wLjEiLCJvcyI6Ik90aGVyIiwib3NWZXJzaW9uIjoiVW5rbm93biIsImJyb3dzZXIiOiJPdGhlci9Vbmtub3duIiwiZGV2aWNlIjoiT3RoZXIiLCJsYXN0QWNjZXNzIjowLCJtb2JpbGUiOmZhbHNlfQ=="},"state":"LOGGED_IN"}', 1603531267);
INSERT INTO public.offline_user_session (user_session_id, user_id, realm_id, created_on, offline_flag, data, last_session_refresh) VALUES ('59bb574b-f432-4872-97f8-dc9f60fbe911', '93a43b32-1deb-4b9f-9ebe-d3096335630c', 'Pigeon', 1603532201, '1', '{"ipAddress":"172.6.0.1","authMethod":"openid-connect","rememberMe":false,"started":0,"notes":{"KC_DEVICE_NOTE":"eyJpcEFkZHJlc3MiOiIxNzIuNi4wLjEiLCJvcyI6Ik90aGVyIiwib3NWZXJzaW9uIjoiVW5rbm93biIsImJyb3dzZXIiOiJPdGhlci9Vbmtub3duIiwiZGV2aWNlIjoiT3RoZXIiLCJsYXN0QWNjZXNzIjowLCJtb2JpbGUiOmZhbHNlfQ=="},"state":"LOGGED_IN"}', 1603532168);
INSERT INTO public.offline_user_session (user_session_id, user_id, realm_id, created_on, offline_flag, data, last_session_refresh) VALUES ('b80efe47-6603-4449-9a00-7d31f548a060', '93a43b32-1deb-4b9f-9ebe-d3096335630c', 'Pigeon', 1603532527, '1', '{"ipAddress":"172.6.0.1","authMethod":"openid-connect","rememberMe":false,"started":0,"notes":{"KC_DEVICE_NOTE":"eyJpcEFkZHJlc3MiOiIxNzIuNi4wLjEiLCJvcyI6Ik90aGVyIiwib3NWZXJzaW9uIjoiVW5rbm93biIsImJyb3dzZXIiOiJPdGhlci9Vbmtub3duIiwiZGV2aWNlIjoiT3RoZXIiLCJsYXN0QWNjZXNzIjowLCJtb2JpbGUiOmZhbHNlfQ=="},"state":"LOGGED_IN"}', 1603532468);
INSERT INTO public.offline_user_session (user_session_id, user_id, realm_id, created_on, offline_flag, data, last_session_refresh) VALUES ('61327fcb-c040-4cb6-830e-2f729b853351', '93a43b32-1deb-4b9f-9ebe-d3096335630c', 'Pigeon', 1603532942, '1', '{"ipAddress":"172.6.0.1","authMethod":"openid-connect","rememberMe":false,"started":0,"notes":{"KC_DEVICE_NOTE":"eyJpcEFkZHJlc3MiOiIxNzIuNi4wLjEiLCJvcyI6Ik90aGVyIiwib3NWZXJzaW9uIjoiVW5rbm93biIsImJyb3dzZXIiOiJPdGhlci9Vbmtub3duIiwiZGV2aWNlIjoiT3RoZXIiLCJsYXN0QWNjZXNzIjowLCJtb2JpbGUiOmZhbHNlfQ=="},"state":"LOGGED_IN"}', 1603532888);
INSERT INTO public.offline_user_session (user_session_id, user_id, realm_id, created_on, offline_flag, data, last_session_refresh) VALUES ('c943e86c-19c1-4650-a741-fcec3398408d', '93a43b32-1deb-4b9f-9ebe-d3096335630c', 'Pigeon', 1603533375, '1', '{"ipAddress":"172.6.0.1","authMethod":"openid-connect","rememberMe":false,"started":0,"notes":{"KC_DEVICE_NOTE":"eyJpcEFkZHJlc3MiOiIxNzIuNi4wLjEiLCJvcyI6Ik90aGVyIiwib3NWZXJzaW9uIjoiVW5rbm93biIsImJyb3dzZXIiOiJPdGhlci9Vbmtub3duIiwiZGV2aWNlIjoiT3RoZXIiLCJsYXN0QWNjZXNzIjowLCJtb2JpbGUiOmZhbHNlfQ=="},"state":"LOGGED_IN"}', 1603533368);
INSERT INTO public.offline_user_session (user_session_id, user_id, realm_id, created_on, offline_flag, data, last_session_refresh) VALUES ('3f777d1b-cdd6-4883-8f4c-b3ca7e3bfe61', '93a43b32-1deb-4b9f-9ebe-d3096335630c', 'Pigeon', 1603534073, '1', '{"ipAddress":"172.6.0.1","authMethod":"openid-connect","rememberMe":false,"started":0,"notes":{"KC_DEVICE_NOTE":"eyJpcEFkZHJlc3MiOiIxNzIuNi4wLjEiLCJvcyI6Ik90aGVyIiwib3NWZXJzaW9uIjoiVW5rbm93biIsImJyb3dzZXIiOiJPdGhlci9Vbmtub3duIiwiZGV2aWNlIjoiT3RoZXIiLCJsYXN0QWNjZXNzIjowLCJtb2JpbGUiOmZhbHNlfQ=="},"state":"LOGGED_IN"}', 1603534028);
INSERT INTO public.offline_user_session (user_session_id, user_id, realm_id, created_on, offline_flag, data, last_session_refresh) VALUES ('7be63bf6-c9ca-448d-b02d-11d7516a8f53', '93a43b32-1deb-4b9f-9ebe-d3096335630c', 'Pigeon', 1603534552, '1', '{"ipAddress":"172.6.0.1","authMethod":"openid-connect","rememberMe":false,"started":0,"notes":{"KC_DEVICE_NOTE":"eyJpcEFkZHJlc3MiOiIxNzIuNi4wLjEiLCJvcyI6Ik90aGVyIiwib3NWZXJzaW9uIjoiVW5rbm93biIsImJyb3dzZXIiOiJPdGhlci9Vbmtub3duIiwiZGV2aWNlIjoiT3RoZXIiLCJsYXN0QWNjZXNzIjowLCJtb2JpbGUiOmZhbHNlfQ=="},"state":"LOGGED_IN"}', 1603534508);
INSERT INTO public.offline_user_session (user_session_id, user_id, realm_id, created_on, offline_flag, data, last_session_refresh) VALUES ('cc54175a-e7a6-448c-94bc-46f72248e8a8', '93a43b32-1deb-4b9f-9ebe-d3096335630c', 'Pigeon', 1603535005, '1', '{"ipAddress":"172.6.0.1","authMethod":"openid-connect","rememberMe":false,"started":0,"notes":{"KC_DEVICE_NOTE":"eyJpcEFkZHJlc3MiOiIxNzIuNi4wLjEiLCJvcyI6Ik90aGVyIiwib3NWZXJzaW9uIjoiVW5rbm93biIsImJyb3dzZXIiOiJPdGhlci9Vbmtub3duIiwiZGV2aWNlIjoiT3RoZXIiLCJsYXN0QWNjZXNzIjowLCJtb2JpbGUiOmZhbHNlfQ=="},"state":"LOGGED_IN"}', 1603534988);
INSERT INTO public.offline_user_session (user_session_id, user_id, realm_id, created_on, offline_flag, data, last_session_refresh) VALUES ('af451045-4ab2-468b-9289-f451416d2b4c', '93a43b32-1deb-4b9f-9ebe-d3096335630c', 'Pigeon', 1603535236, '1', '{"ipAddress":"172.6.0.1","authMethod":"openid-connect","rememberMe":false,"started":0,"notes":{"KC_DEVICE_NOTE":"eyJpcEFkZHJlc3MiOiIxNzIuNi4wLjEiLCJvcyI6Ik90aGVyIiwib3NWZXJzaW9uIjoiVW5rbm93biIsImJyb3dzZXIiOiJPdGhlci9Vbmtub3duIiwiZGV2aWNlIjoiT3RoZXIiLCJsYXN0QWNjZXNzIjowLCJtb2JpbGUiOmZhbHNlfQ=="},"state":"LOGGED_IN"}', 1603535228);
INSERT INTO public.offline_user_session (user_session_id, user_id, realm_id, created_on, offline_flag, data, last_session_refresh) VALUES ('234bcc8f-6b66-4be3-9399-bfd931529bef', '93a43b32-1deb-4b9f-9ebe-d3096335630c', 'Pigeon', 1603535641, '1', '{"ipAddress":"172.6.0.1","authMethod":"openid-connect","rememberMe":false,"started":0,"notes":{"KC_DEVICE_NOTE":"eyJpcEFkZHJlc3MiOiIxNzIuNi4wLjEiLCJvcyI6Ik90aGVyIiwib3NWZXJzaW9uIjoiVW5rbm93biIsImJyb3dzZXIiOiJPdGhlci9Vbmtub3duIiwiZGV2aWNlIjoiT3RoZXIiLCJsYXN0QWNjZXNzIjowLCJtb2JpbGUiOmZhbHNlfQ=="},"state":"LOGGED_IN"}', 1603535588);
INSERT INTO public.offline_user_session (user_session_id, user_id, realm_id, created_on, offline_flag, data, last_session_refresh) VALUES ('48c475a3-aaa1-4959-adb8-774ed9327d4e', '93a43b32-1deb-4b9f-9ebe-d3096335630c', 'Pigeon', 1603535738, '1', '{"ipAddress":"172.6.0.1","authMethod":"openid-connect","rememberMe":false,"started":0,"notes":{"KC_DEVICE_NOTE":"eyJpcEFkZHJlc3MiOiIxNzIuNi4wLjEiLCJvcyI6Ik90aGVyIiwib3NWZXJzaW9uIjoiVW5rbm93biIsImJyb3dzZXIiOiJPdGhlci9Vbmtub3duIiwiZGV2aWNlIjoiT3RoZXIiLCJsYXN0QWNjZXNzIjowLCJtb2JpbGUiOmZhbHNlfQ=="},"state":"LOGGED_IN"}', 1603535708);
INSERT INTO public.offline_user_session (user_session_id, user_id, realm_id, created_on, offline_flag, data, last_session_refresh) VALUES ('41a7a114-550d-41cb-af0e-3a9f4371923f', '93a43b32-1deb-4b9f-9ebe-d3096335630c', 'Pigeon', 1603535781, '1', '{"ipAddress":"172.6.0.1","authMethod":"openid-connect","rememberMe":false,"started":0,"notes":{"KC_DEVICE_NOTE":"eyJpcEFkZHJlc3MiOiIxNzIuNi4wLjEiLCJvcyI6Ik90aGVyIiwib3NWZXJzaW9uIjoiVW5rbm93biIsImJyb3dzZXIiOiJPdGhlci9Vbmtub3duIiwiZGV2aWNlIjoiT3RoZXIiLCJsYXN0QWNjZXNzIjowLCJtb2JpbGUiOmZhbHNlfQ=="},"state":"LOGGED_IN"}', 1603535768);
INSERT INTO public.offline_user_session (user_session_id, user_id, realm_id, created_on, offline_flag, data, last_session_refresh) VALUES ('f00cde5b-6fd0-47fa-a00f-67548eb97dea', '93a43b32-1deb-4b9f-9ebe-d3096335630c', 'Pigeon', 1603535762, '1', '{"ipAddress":"172.6.0.1","authMethod":"openid-connect","rememberMe":false,"started":0,"notes":{"KC_DEVICE_NOTE":"eyJpcEFkZHJlc3MiOiIxNzIuNi4wLjEiLCJvcyI6Ik90aGVyIiwib3NWZXJzaW9uIjoiVW5rbm93biIsImJyb3dzZXIiOiJPdGhlci9Vbmtub3duIiwiZGV2aWNlIjoiT3RoZXIiLCJsYXN0QWNjZXNzIjowLCJtb2JpbGUiOmZhbHNlfQ=="},"state":"LOGGED_IN"}', 1603535708);
INSERT INTO public.offline_user_session (user_session_id, user_id, realm_id, created_on, offline_flag, data, last_session_refresh) VALUES ('d7d7e1a4-ddbd-4e22-a96b-81323f837a26', '93a43b32-1deb-4b9f-9ebe-d3096335630c', 'Pigeon', 1603535853, '1', '{"ipAddress":"172.6.0.1","authMethod":"openid-connect","rememberMe":false,"started":0,"notes":{"KC_DEVICE_NOTE":"eyJpcEFkZHJlc3MiOiIxNzIuNi4wLjEiLCJvcyI6Ik90aGVyIiwib3NWZXJzaW9uIjoiVW5rbm93biIsImJyb3dzZXIiOiJPdGhlci9Vbmtub3duIiwiZGV2aWNlIjoiT3RoZXIiLCJsYXN0QWNjZXNzIjowLCJtb2JpbGUiOmZhbHNlfQ=="},"state":"LOGGED_IN"}', 1603535828);


--
-- Data for Name: policy_config; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: protocol_mapper; Type: TABLE DATA; Schema: public; Owner: keycloak
--

INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('fc5c8dc0-bf55-4321-8aca-fdef1857ff66', 'audience resolve', 'openid-connect', 'oidc-audience-resolve-mapper', 'bf51d400-b187-4020-a7fb-588641e9128f', NULL);
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('31788d73-016f-4ad6-a3d7-89af6be46357', 'locale', 'openid-connect', 'oidc-usermodel-attribute-mapper', '18678e6a-e7be-4021-9287-1f173a26271b', NULL);
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('e21aadb7-ebc4-47cf-a1b1-6b76c6dbaaf3', 'role list', 'saml', 'saml-role-list-mapper', NULL, '2e8cd5e6-27f8-4cc2-895e-c30301a65beb');
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('04adb4da-fd16-4112-9c0f-3320f1a4bcaa', 'full name', 'openid-connect', 'oidc-full-name-mapper', NULL, '4ca8a7dd-e3f3-41ef-9aa5-a9b8ba4f0530');
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('0ed7ca09-e769-472d-be57-6ae8a46ab47c', 'family name', 'openid-connect', 'oidc-usermodel-property-mapper', NULL, '4ca8a7dd-e3f3-41ef-9aa5-a9b8ba4f0530');
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('1926377a-6ef2-4306-93ba-3a327f87306b', 'given name', 'openid-connect', 'oidc-usermodel-property-mapper', NULL, '4ca8a7dd-e3f3-41ef-9aa5-a9b8ba4f0530');
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('dd0ec99e-6fb0-4d1b-a2f4-772944de5a5c', 'middle name', 'openid-connect', 'oidc-usermodel-attribute-mapper', NULL, '4ca8a7dd-e3f3-41ef-9aa5-a9b8ba4f0530');
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('7254c4ab-8842-495e-8662-4d702e0d973b', 'nickname', 'openid-connect', 'oidc-usermodel-attribute-mapper', NULL, '4ca8a7dd-e3f3-41ef-9aa5-a9b8ba4f0530');
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('7675edc7-c673-4278-a73f-ca5aa32a448c', 'username', 'openid-connect', 'oidc-usermodel-property-mapper', NULL, '4ca8a7dd-e3f3-41ef-9aa5-a9b8ba4f0530');
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('a86dddc4-97ad-4e17-ac66-c06eb7aa381a', 'profile', 'openid-connect', 'oidc-usermodel-attribute-mapper', NULL, '4ca8a7dd-e3f3-41ef-9aa5-a9b8ba4f0530');
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('c79f1e46-3767-4ca6-b128-a0aaf2936aad', 'picture', 'openid-connect', 'oidc-usermodel-attribute-mapper', NULL, '4ca8a7dd-e3f3-41ef-9aa5-a9b8ba4f0530');
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('75ef0216-57f5-42f3-9caa-25b2dcbc8685', 'website', 'openid-connect', 'oidc-usermodel-attribute-mapper', NULL, '4ca8a7dd-e3f3-41ef-9aa5-a9b8ba4f0530');
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('eeb17527-3287-495f-8aea-e941cd3999ac', 'gender', 'openid-connect', 'oidc-usermodel-attribute-mapper', NULL, '4ca8a7dd-e3f3-41ef-9aa5-a9b8ba4f0530');
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('e91e8d19-37e7-4e5d-b266-d27a9d1ef73a', 'birthdate', 'openid-connect', 'oidc-usermodel-attribute-mapper', NULL, '4ca8a7dd-e3f3-41ef-9aa5-a9b8ba4f0530');
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('348ce3f3-f6ea-4af3-8a56-ff50435b2772', 'zoneinfo', 'openid-connect', 'oidc-usermodel-attribute-mapper', NULL, '4ca8a7dd-e3f3-41ef-9aa5-a9b8ba4f0530');
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('b651d2db-753c-41dd-9347-74b2050f79b1', 'locale', 'openid-connect', 'oidc-usermodel-attribute-mapper', NULL, '4ca8a7dd-e3f3-41ef-9aa5-a9b8ba4f0530');
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('0a69dc0a-fe31-4cfc-800b-096702a39f79', 'updated at', 'openid-connect', 'oidc-usermodel-attribute-mapper', NULL, '4ca8a7dd-e3f3-41ef-9aa5-a9b8ba4f0530');
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('29264889-4ead-4575-b382-521e46a26d4e', 'email', 'openid-connect', 'oidc-usermodel-property-mapper', NULL, '42ccd2ad-5bc2-431c-b6a6-95f7fdbcc81b');
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('f1638677-e771-4f7a-9b96-67e32bcd9801', 'email verified', 'openid-connect', 'oidc-usermodel-property-mapper', NULL, '42ccd2ad-5bc2-431c-b6a6-95f7fdbcc81b');
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('eb785604-db87-4717-942e-7ac7f0abd586', 'address', 'openid-connect', 'oidc-address-mapper', NULL, 'e3e1bbcd-c40e-4221-855c-eb3562c6b18e');
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('f152895b-48b9-422d-bb90-5c5421cc54fa', 'phone number', 'openid-connect', 'oidc-usermodel-attribute-mapper', NULL, 'ef3c3a3a-c8a3-4f99-9596-c4e31bdeb40d');
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('0b7a767b-c868-4ae2-a08e-750309ea217e', 'phone number verified', 'openid-connect', 'oidc-usermodel-attribute-mapper', NULL, 'ef3c3a3a-c8a3-4f99-9596-c4e31bdeb40d');
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('7b13a0ad-387f-4def-aba6-254ac6b8bd56', 'realm roles', 'openid-connect', 'oidc-usermodel-realm-role-mapper', NULL, '7d5439b1-3729-45d7-98dc-1d445941ec66');
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('65c9a395-1942-4858-b2e1-af7d5da3d848', 'client roles', 'openid-connect', 'oidc-usermodel-client-role-mapper', NULL, '7d5439b1-3729-45d7-98dc-1d445941ec66');
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('a33d4fe3-85da-409d-a64e-f23f09e244c5', 'audience resolve', 'openid-connect', 'oidc-audience-resolve-mapper', NULL, '7d5439b1-3729-45d7-98dc-1d445941ec66');
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('0ff70ae2-696b-46be-894d-936732d0c858', 'allowed web origins', 'openid-connect', 'oidc-allowed-origins-mapper', NULL, 'ae057e8c-8740-4458-b6ea-bc95ab61f78f');
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('27236e9f-28bd-4d61-a369-a9246fcc834c', 'upn', 'openid-connect', 'oidc-usermodel-property-mapper', NULL, 'a493c620-e1ae-4adb-a717-acb8ef2fc101');
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('c93d168e-1f80-43e1-a0ca-7e45367df7a4', 'groups', 'openid-connect', 'oidc-usermodel-realm-role-mapper', NULL, 'a493c620-e1ae-4adb-a717-acb8ef2fc101');
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('c8157b79-463b-4a0d-8dc2-424d42fc73c4', 'audience resolve', 'openid-connect', 'oidc-audience-resolve-mapper', 'dd4f6499-c3e0-43e9-96cc-1e833a27a1ba', NULL);
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('21961223-040e-46bf-889e-d6fe4ae118da', 'role list', 'saml', 'saml-role-list-mapper', NULL, 'cf33b05c-c77a-4266-bbde-e819a3335742');
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('09ccba92-01f2-4fda-ba0c-3231d3251e7d', 'full name', 'openid-connect', 'oidc-full-name-mapper', NULL, 'e89ebe12-37cd-45f1-98a7-ab0c71a70db1');
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('643ccf9f-565a-462c-950b-060a669c29bc', 'family name', 'openid-connect', 'oidc-usermodel-property-mapper', NULL, 'e89ebe12-37cd-45f1-98a7-ab0c71a70db1');
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('1af6a0d9-02bd-4e6e-b122-e5f09ac3417b', 'given name', 'openid-connect', 'oidc-usermodel-property-mapper', NULL, 'e89ebe12-37cd-45f1-98a7-ab0c71a70db1');
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('3d3a489c-42bc-4c07-95e1-3130222fe36d', 'middle name', 'openid-connect', 'oidc-usermodel-attribute-mapper', NULL, 'e89ebe12-37cd-45f1-98a7-ab0c71a70db1');
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('b65b71ea-1f41-4cd7-b7f0-81a1b5af42d1', 'nickname', 'openid-connect', 'oidc-usermodel-attribute-mapper', NULL, 'e89ebe12-37cd-45f1-98a7-ab0c71a70db1');
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('4aa2e2ea-75dc-4b15-a1bf-3cd710f2d1d1', 'username', 'openid-connect', 'oidc-usermodel-property-mapper', NULL, 'e89ebe12-37cd-45f1-98a7-ab0c71a70db1');
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('7b72a45d-9851-48ad-915d-83632419d5d5', 'profile', 'openid-connect', 'oidc-usermodel-attribute-mapper', NULL, 'e89ebe12-37cd-45f1-98a7-ab0c71a70db1');
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('eefe93d6-24e1-4c82-accf-127a42219ace', 'picture', 'openid-connect', 'oidc-usermodel-attribute-mapper', NULL, 'e89ebe12-37cd-45f1-98a7-ab0c71a70db1');
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('a9234d6f-d9b7-4f37-a2e4-2173eeaaee44', 'website', 'openid-connect', 'oidc-usermodel-attribute-mapper', NULL, 'e89ebe12-37cd-45f1-98a7-ab0c71a70db1');
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('b810202a-8e73-4577-a16a-bea7c2350c9a', 'gender', 'openid-connect', 'oidc-usermodel-attribute-mapper', NULL, 'e89ebe12-37cd-45f1-98a7-ab0c71a70db1');
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('d14dd192-4012-46e7-bfa3-68859af99d6b', 'birthdate', 'openid-connect', 'oidc-usermodel-attribute-mapper', NULL, 'e89ebe12-37cd-45f1-98a7-ab0c71a70db1');
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('303551d4-f9fa-44f3-abdc-77903785b5a6', 'zoneinfo', 'openid-connect', 'oidc-usermodel-attribute-mapper', NULL, 'e89ebe12-37cd-45f1-98a7-ab0c71a70db1');
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('c33f31b8-d1b9-4505-952a-ecedf490c914', 'locale', 'openid-connect', 'oidc-usermodel-attribute-mapper', NULL, 'e89ebe12-37cd-45f1-98a7-ab0c71a70db1');
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('7ed2a943-03bb-4b0d-a55d-864e23790f18', 'updated at', 'openid-connect', 'oidc-usermodel-attribute-mapper', NULL, 'e89ebe12-37cd-45f1-98a7-ab0c71a70db1');
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('9f640a7a-626f-4298-b19c-a79f59b3d9e6', 'email', 'openid-connect', 'oidc-usermodel-property-mapper', NULL, '7708a8c8-6905-4925-bb27-38254d555ec9');
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('e181318b-7724-4fa3-b31a-dac6bca09ddc', 'email verified', 'openid-connect', 'oidc-usermodel-property-mapper', NULL, '7708a8c8-6905-4925-bb27-38254d555ec9');
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('7bb12cd9-62f6-400f-b035-1b55f2b4bd86', 'address', 'openid-connect', 'oidc-address-mapper', NULL, '223d68bc-5543-458b-920f-4f1c97cf5862');
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('c020e636-4203-4017-a368-32e6435db648', 'phone number', 'openid-connect', 'oidc-usermodel-attribute-mapper', NULL, '5ce90d42-9e1b-421e-a056-49be89e756f3');
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('05544a59-2008-474b-a78f-0998abe09e45', 'phone number verified', 'openid-connect', 'oidc-usermodel-attribute-mapper', NULL, '5ce90d42-9e1b-421e-a056-49be89e756f3');
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('a8a4c5c0-27d6-4cf5-b4b7-992f4e2db52a', 'realm roles', 'openid-connect', 'oidc-usermodel-realm-role-mapper', NULL, 'ed8fd77d-438e-4b08-8588-5a720950bde6');
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('e8399481-f755-4f32-bba0-4cd692645756', 'client roles', 'openid-connect', 'oidc-usermodel-client-role-mapper', NULL, 'ed8fd77d-438e-4b08-8588-5a720950bde6');
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('a75898b7-31cb-48cc-a6d2-9e90e17eeead', 'audience resolve', 'openid-connect', 'oidc-audience-resolve-mapper', NULL, 'ed8fd77d-438e-4b08-8588-5a720950bde6');
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('46c59e94-3573-42fa-b58c-0d9b8bf9cea3', 'allowed web origins', 'openid-connect', 'oidc-allowed-origins-mapper', NULL, '60b1e0fd-e5d0-4e3a-b50f-36af09c7e718');
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('df41e0e3-bb54-4682-a218-0438efb4cca2', 'upn', 'openid-connect', 'oidc-usermodel-property-mapper', NULL, '936de1ec-a1af-453f-8056-69bce86fa57e');
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('e226205b-51ef-4406-abb2-455545943e43', 'groups', 'openid-connect', 'oidc-usermodel-realm-role-mapper', NULL, '936de1ec-a1af-453f-8056-69bce86fa57e');
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('2e51ac09-052f-4a68-a61b-3d63ac9bd672', 'locale', 'openid-connect', 'oidc-usermodel-attribute-mapper', '4da87dbe-d327-42f2-a78a-f0599d38bfd9', NULL);
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('c8eaf6c0-f99f-4c64-83d1-cae8617a93dd', 'realm roles', 'openid-connect', 'oidc-usermodel-realm-role-mapper', 'b7f813e1-5e4c-40ae-94f4-405af644943e', NULL);
INSERT INTO public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) VALUES ('95ef66a0-5544-489a-8ed8-d2f637c13b70', 'client roles', 'openid-connect', 'oidc-usermodel-client-role-mapper', 'b7f813e1-5e4c-40ae-94f4-405af644943e', NULL);


--
-- Data for Name: protocol_mapper_config; Type: TABLE DATA; Schema: public; Owner: keycloak
--

INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('31788d73-016f-4ad6-a3d7-89af6be46357', 'true', 'userinfo.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('31788d73-016f-4ad6-a3d7-89af6be46357', 'locale', 'user.attribute');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('31788d73-016f-4ad6-a3d7-89af6be46357', 'true', 'id.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('31788d73-016f-4ad6-a3d7-89af6be46357', 'true', 'access.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('31788d73-016f-4ad6-a3d7-89af6be46357', 'locale', 'claim.name');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('31788d73-016f-4ad6-a3d7-89af6be46357', 'String', 'jsonType.label');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('e21aadb7-ebc4-47cf-a1b1-6b76c6dbaaf3', 'false', 'single');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('e21aadb7-ebc4-47cf-a1b1-6b76c6dbaaf3', 'Basic', 'attribute.nameformat');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('e21aadb7-ebc4-47cf-a1b1-6b76c6dbaaf3', 'Role', 'attribute.name');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('04adb4da-fd16-4112-9c0f-3320f1a4bcaa', 'true', 'userinfo.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('04adb4da-fd16-4112-9c0f-3320f1a4bcaa', 'true', 'id.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('04adb4da-fd16-4112-9c0f-3320f1a4bcaa', 'true', 'access.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('0ed7ca09-e769-472d-be57-6ae8a46ab47c', 'true', 'userinfo.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('0ed7ca09-e769-472d-be57-6ae8a46ab47c', 'lastName', 'user.attribute');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('0ed7ca09-e769-472d-be57-6ae8a46ab47c', 'true', 'id.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('0ed7ca09-e769-472d-be57-6ae8a46ab47c', 'true', 'access.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('0ed7ca09-e769-472d-be57-6ae8a46ab47c', 'family_name', 'claim.name');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('0ed7ca09-e769-472d-be57-6ae8a46ab47c', 'String', 'jsonType.label');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('1926377a-6ef2-4306-93ba-3a327f87306b', 'true', 'userinfo.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('1926377a-6ef2-4306-93ba-3a327f87306b', 'firstName', 'user.attribute');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('1926377a-6ef2-4306-93ba-3a327f87306b', 'true', 'id.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('1926377a-6ef2-4306-93ba-3a327f87306b', 'true', 'access.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('1926377a-6ef2-4306-93ba-3a327f87306b', 'given_name', 'claim.name');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('1926377a-6ef2-4306-93ba-3a327f87306b', 'String', 'jsonType.label');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('dd0ec99e-6fb0-4d1b-a2f4-772944de5a5c', 'true', 'userinfo.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('dd0ec99e-6fb0-4d1b-a2f4-772944de5a5c', 'middleName', 'user.attribute');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('dd0ec99e-6fb0-4d1b-a2f4-772944de5a5c', 'true', 'id.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('dd0ec99e-6fb0-4d1b-a2f4-772944de5a5c', 'true', 'access.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('dd0ec99e-6fb0-4d1b-a2f4-772944de5a5c', 'middle_name', 'claim.name');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('dd0ec99e-6fb0-4d1b-a2f4-772944de5a5c', 'String', 'jsonType.label');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('7254c4ab-8842-495e-8662-4d702e0d973b', 'true', 'userinfo.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('7254c4ab-8842-495e-8662-4d702e0d973b', 'nickname', 'user.attribute');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('7254c4ab-8842-495e-8662-4d702e0d973b', 'true', 'id.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('7254c4ab-8842-495e-8662-4d702e0d973b', 'true', 'access.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('7254c4ab-8842-495e-8662-4d702e0d973b', 'nickname', 'claim.name');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('7254c4ab-8842-495e-8662-4d702e0d973b', 'String', 'jsonType.label');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('7675edc7-c673-4278-a73f-ca5aa32a448c', 'true', 'userinfo.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('7675edc7-c673-4278-a73f-ca5aa32a448c', 'username', 'user.attribute');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('7675edc7-c673-4278-a73f-ca5aa32a448c', 'true', 'id.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('7675edc7-c673-4278-a73f-ca5aa32a448c', 'true', 'access.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('7675edc7-c673-4278-a73f-ca5aa32a448c', 'preferred_username', 'claim.name');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('7675edc7-c673-4278-a73f-ca5aa32a448c', 'String', 'jsonType.label');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('a86dddc4-97ad-4e17-ac66-c06eb7aa381a', 'true', 'userinfo.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('a86dddc4-97ad-4e17-ac66-c06eb7aa381a', 'profile', 'user.attribute');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('a86dddc4-97ad-4e17-ac66-c06eb7aa381a', 'true', 'id.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('a86dddc4-97ad-4e17-ac66-c06eb7aa381a', 'true', 'access.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('a86dddc4-97ad-4e17-ac66-c06eb7aa381a', 'profile', 'claim.name');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('a86dddc4-97ad-4e17-ac66-c06eb7aa381a', 'String', 'jsonType.label');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('c79f1e46-3767-4ca6-b128-a0aaf2936aad', 'true', 'userinfo.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('c79f1e46-3767-4ca6-b128-a0aaf2936aad', 'picture', 'user.attribute');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('c79f1e46-3767-4ca6-b128-a0aaf2936aad', 'true', 'id.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('c79f1e46-3767-4ca6-b128-a0aaf2936aad', 'true', 'access.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('c79f1e46-3767-4ca6-b128-a0aaf2936aad', 'picture', 'claim.name');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('c79f1e46-3767-4ca6-b128-a0aaf2936aad', 'String', 'jsonType.label');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('75ef0216-57f5-42f3-9caa-25b2dcbc8685', 'true', 'userinfo.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('75ef0216-57f5-42f3-9caa-25b2dcbc8685', 'website', 'user.attribute');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('75ef0216-57f5-42f3-9caa-25b2dcbc8685', 'true', 'id.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('75ef0216-57f5-42f3-9caa-25b2dcbc8685', 'true', 'access.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('75ef0216-57f5-42f3-9caa-25b2dcbc8685', 'website', 'claim.name');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('75ef0216-57f5-42f3-9caa-25b2dcbc8685', 'String', 'jsonType.label');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('eeb17527-3287-495f-8aea-e941cd3999ac', 'true', 'userinfo.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('eeb17527-3287-495f-8aea-e941cd3999ac', 'gender', 'user.attribute');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('eeb17527-3287-495f-8aea-e941cd3999ac', 'true', 'id.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('eeb17527-3287-495f-8aea-e941cd3999ac', 'true', 'access.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('eeb17527-3287-495f-8aea-e941cd3999ac', 'gender', 'claim.name');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('eeb17527-3287-495f-8aea-e941cd3999ac', 'String', 'jsonType.label');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('e91e8d19-37e7-4e5d-b266-d27a9d1ef73a', 'true', 'userinfo.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('e91e8d19-37e7-4e5d-b266-d27a9d1ef73a', 'birthdate', 'user.attribute');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('e91e8d19-37e7-4e5d-b266-d27a9d1ef73a', 'true', 'id.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('e91e8d19-37e7-4e5d-b266-d27a9d1ef73a', 'true', 'access.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('e91e8d19-37e7-4e5d-b266-d27a9d1ef73a', 'birthdate', 'claim.name');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('e91e8d19-37e7-4e5d-b266-d27a9d1ef73a', 'String', 'jsonType.label');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('348ce3f3-f6ea-4af3-8a56-ff50435b2772', 'true', 'userinfo.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('348ce3f3-f6ea-4af3-8a56-ff50435b2772', 'zoneinfo', 'user.attribute');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('348ce3f3-f6ea-4af3-8a56-ff50435b2772', 'true', 'id.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('348ce3f3-f6ea-4af3-8a56-ff50435b2772', 'true', 'access.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('348ce3f3-f6ea-4af3-8a56-ff50435b2772', 'zoneinfo', 'claim.name');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('348ce3f3-f6ea-4af3-8a56-ff50435b2772', 'String', 'jsonType.label');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('b651d2db-753c-41dd-9347-74b2050f79b1', 'true', 'userinfo.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('b651d2db-753c-41dd-9347-74b2050f79b1', 'locale', 'user.attribute');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('b651d2db-753c-41dd-9347-74b2050f79b1', 'true', 'id.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('b651d2db-753c-41dd-9347-74b2050f79b1', 'true', 'access.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('b651d2db-753c-41dd-9347-74b2050f79b1', 'locale', 'claim.name');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('b651d2db-753c-41dd-9347-74b2050f79b1', 'String', 'jsonType.label');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('0a69dc0a-fe31-4cfc-800b-096702a39f79', 'true', 'userinfo.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('0a69dc0a-fe31-4cfc-800b-096702a39f79', 'updatedAt', 'user.attribute');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('0a69dc0a-fe31-4cfc-800b-096702a39f79', 'true', 'id.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('0a69dc0a-fe31-4cfc-800b-096702a39f79', 'true', 'access.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('0a69dc0a-fe31-4cfc-800b-096702a39f79', 'updated_at', 'claim.name');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('0a69dc0a-fe31-4cfc-800b-096702a39f79', 'String', 'jsonType.label');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('29264889-4ead-4575-b382-521e46a26d4e', 'true', 'userinfo.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('29264889-4ead-4575-b382-521e46a26d4e', 'email', 'user.attribute');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('29264889-4ead-4575-b382-521e46a26d4e', 'true', 'id.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('29264889-4ead-4575-b382-521e46a26d4e', 'true', 'access.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('29264889-4ead-4575-b382-521e46a26d4e', 'email', 'claim.name');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('29264889-4ead-4575-b382-521e46a26d4e', 'String', 'jsonType.label');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('f1638677-e771-4f7a-9b96-67e32bcd9801', 'true', 'userinfo.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('f1638677-e771-4f7a-9b96-67e32bcd9801', 'emailVerified', 'user.attribute');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('f1638677-e771-4f7a-9b96-67e32bcd9801', 'true', 'id.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('f1638677-e771-4f7a-9b96-67e32bcd9801', 'true', 'access.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('f1638677-e771-4f7a-9b96-67e32bcd9801', 'email_verified', 'claim.name');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('f1638677-e771-4f7a-9b96-67e32bcd9801', 'boolean', 'jsonType.label');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('eb785604-db87-4717-942e-7ac7f0abd586', 'formatted', 'user.attribute.formatted');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('eb785604-db87-4717-942e-7ac7f0abd586', 'country', 'user.attribute.country');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('eb785604-db87-4717-942e-7ac7f0abd586', 'postal_code', 'user.attribute.postal_code');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('eb785604-db87-4717-942e-7ac7f0abd586', 'true', 'userinfo.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('eb785604-db87-4717-942e-7ac7f0abd586', 'street', 'user.attribute.street');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('eb785604-db87-4717-942e-7ac7f0abd586', 'true', 'id.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('eb785604-db87-4717-942e-7ac7f0abd586', 'region', 'user.attribute.region');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('eb785604-db87-4717-942e-7ac7f0abd586', 'true', 'access.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('eb785604-db87-4717-942e-7ac7f0abd586', 'locality', 'user.attribute.locality');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('f152895b-48b9-422d-bb90-5c5421cc54fa', 'true', 'userinfo.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('f152895b-48b9-422d-bb90-5c5421cc54fa', 'phoneNumber', 'user.attribute');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('f152895b-48b9-422d-bb90-5c5421cc54fa', 'true', 'id.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('f152895b-48b9-422d-bb90-5c5421cc54fa', 'true', 'access.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('f152895b-48b9-422d-bb90-5c5421cc54fa', 'phone_number', 'claim.name');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('f152895b-48b9-422d-bb90-5c5421cc54fa', 'String', 'jsonType.label');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('0b7a767b-c868-4ae2-a08e-750309ea217e', 'true', 'userinfo.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('0b7a767b-c868-4ae2-a08e-750309ea217e', 'phoneNumberVerified', 'user.attribute');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('0b7a767b-c868-4ae2-a08e-750309ea217e', 'true', 'id.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('0b7a767b-c868-4ae2-a08e-750309ea217e', 'true', 'access.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('0b7a767b-c868-4ae2-a08e-750309ea217e', 'phone_number_verified', 'claim.name');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('0b7a767b-c868-4ae2-a08e-750309ea217e', 'boolean', 'jsonType.label');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('7b13a0ad-387f-4def-aba6-254ac6b8bd56', 'true', 'multivalued');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('7b13a0ad-387f-4def-aba6-254ac6b8bd56', 'foo', 'user.attribute');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('7b13a0ad-387f-4def-aba6-254ac6b8bd56', 'true', 'access.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('7b13a0ad-387f-4def-aba6-254ac6b8bd56', 'realm_access.roles', 'claim.name');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('7b13a0ad-387f-4def-aba6-254ac6b8bd56', 'String', 'jsonType.label');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('65c9a395-1942-4858-b2e1-af7d5da3d848', 'true', 'multivalued');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('65c9a395-1942-4858-b2e1-af7d5da3d848', 'foo', 'user.attribute');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('65c9a395-1942-4858-b2e1-af7d5da3d848', 'true', 'access.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('65c9a395-1942-4858-b2e1-af7d5da3d848', 'resource_access.${client_id}.roles', 'claim.name');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('65c9a395-1942-4858-b2e1-af7d5da3d848', 'String', 'jsonType.label');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('27236e9f-28bd-4d61-a369-a9246fcc834c', 'true', 'userinfo.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('27236e9f-28bd-4d61-a369-a9246fcc834c', 'username', 'user.attribute');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('27236e9f-28bd-4d61-a369-a9246fcc834c', 'true', 'id.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('27236e9f-28bd-4d61-a369-a9246fcc834c', 'true', 'access.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('27236e9f-28bd-4d61-a369-a9246fcc834c', 'upn', 'claim.name');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('27236e9f-28bd-4d61-a369-a9246fcc834c', 'String', 'jsonType.label');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('c93d168e-1f80-43e1-a0ca-7e45367df7a4', 'true', 'multivalued');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('c93d168e-1f80-43e1-a0ca-7e45367df7a4', 'foo', 'user.attribute');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('c93d168e-1f80-43e1-a0ca-7e45367df7a4', 'true', 'id.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('c93d168e-1f80-43e1-a0ca-7e45367df7a4', 'true', 'access.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('c93d168e-1f80-43e1-a0ca-7e45367df7a4', 'groups', 'claim.name');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('c93d168e-1f80-43e1-a0ca-7e45367df7a4', 'String', 'jsonType.label');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('21961223-040e-46bf-889e-d6fe4ae118da', 'false', 'single');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('21961223-040e-46bf-889e-d6fe4ae118da', 'Basic', 'attribute.nameformat');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('21961223-040e-46bf-889e-d6fe4ae118da', 'Role', 'attribute.name');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('09ccba92-01f2-4fda-ba0c-3231d3251e7d', 'true', 'userinfo.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('09ccba92-01f2-4fda-ba0c-3231d3251e7d', 'true', 'id.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('09ccba92-01f2-4fda-ba0c-3231d3251e7d', 'true', 'access.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('643ccf9f-565a-462c-950b-060a669c29bc', 'true', 'userinfo.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('643ccf9f-565a-462c-950b-060a669c29bc', 'lastName', 'user.attribute');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('643ccf9f-565a-462c-950b-060a669c29bc', 'true', 'id.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('643ccf9f-565a-462c-950b-060a669c29bc', 'true', 'access.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('643ccf9f-565a-462c-950b-060a669c29bc', 'family_name', 'claim.name');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('643ccf9f-565a-462c-950b-060a669c29bc', 'String', 'jsonType.label');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('1af6a0d9-02bd-4e6e-b122-e5f09ac3417b', 'true', 'userinfo.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('1af6a0d9-02bd-4e6e-b122-e5f09ac3417b', 'firstName', 'user.attribute');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('1af6a0d9-02bd-4e6e-b122-e5f09ac3417b', 'true', 'id.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('1af6a0d9-02bd-4e6e-b122-e5f09ac3417b', 'true', 'access.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('1af6a0d9-02bd-4e6e-b122-e5f09ac3417b', 'given_name', 'claim.name');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('1af6a0d9-02bd-4e6e-b122-e5f09ac3417b', 'String', 'jsonType.label');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('3d3a489c-42bc-4c07-95e1-3130222fe36d', 'true', 'userinfo.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('3d3a489c-42bc-4c07-95e1-3130222fe36d', 'middleName', 'user.attribute');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('3d3a489c-42bc-4c07-95e1-3130222fe36d', 'true', 'id.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('3d3a489c-42bc-4c07-95e1-3130222fe36d', 'true', 'access.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('3d3a489c-42bc-4c07-95e1-3130222fe36d', 'middle_name', 'claim.name');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('3d3a489c-42bc-4c07-95e1-3130222fe36d', 'String', 'jsonType.label');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('b65b71ea-1f41-4cd7-b7f0-81a1b5af42d1', 'true', 'userinfo.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('b65b71ea-1f41-4cd7-b7f0-81a1b5af42d1', 'nickname', 'user.attribute');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('b65b71ea-1f41-4cd7-b7f0-81a1b5af42d1', 'true', 'id.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('b65b71ea-1f41-4cd7-b7f0-81a1b5af42d1', 'true', 'access.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('b65b71ea-1f41-4cd7-b7f0-81a1b5af42d1', 'nickname', 'claim.name');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('b65b71ea-1f41-4cd7-b7f0-81a1b5af42d1', 'String', 'jsonType.label');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('4aa2e2ea-75dc-4b15-a1bf-3cd710f2d1d1', 'true', 'userinfo.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('4aa2e2ea-75dc-4b15-a1bf-3cd710f2d1d1', 'username', 'user.attribute');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('4aa2e2ea-75dc-4b15-a1bf-3cd710f2d1d1', 'true', 'id.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('4aa2e2ea-75dc-4b15-a1bf-3cd710f2d1d1', 'true', 'access.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('4aa2e2ea-75dc-4b15-a1bf-3cd710f2d1d1', 'preferred_username', 'claim.name');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('4aa2e2ea-75dc-4b15-a1bf-3cd710f2d1d1', 'String', 'jsonType.label');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('7b72a45d-9851-48ad-915d-83632419d5d5', 'true', 'userinfo.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('7b72a45d-9851-48ad-915d-83632419d5d5', 'profile', 'user.attribute');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('7b72a45d-9851-48ad-915d-83632419d5d5', 'true', 'id.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('7b72a45d-9851-48ad-915d-83632419d5d5', 'true', 'access.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('7b72a45d-9851-48ad-915d-83632419d5d5', 'profile', 'claim.name');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('7b72a45d-9851-48ad-915d-83632419d5d5', 'String', 'jsonType.label');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('eefe93d6-24e1-4c82-accf-127a42219ace', 'true', 'userinfo.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('eefe93d6-24e1-4c82-accf-127a42219ace', 'picture', 'user.attribute');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('eefe93d6-24e1-4c82-accf-127a42219ace', 'true', 'id.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('eefe93d6-24e1-4c82-accf-127a42219ace', 'true', 'access.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('eefe93d6-24e1-4c82-accf-127a42219ace', 'picture', 'claim.name');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('eefe93d6-24e1-4c82-accf-127a42219ace', 'String', 'jsonType.label');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('a9234d6f-d9b7-4f37-a2e4-2173eeaaee44', 'true', 'userinfo.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('a9234d6f-d9b7-4f37-a2e4-2173eeaaee44', 'website', 'user.attribute');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('a9234d6f-d9b7-4f37-a2e4-2173eeaaee44', 'true', 'id.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('a9234d6f-d9b7-4f37-a2e4-2173eeaaee44', 'true', 'access.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('a9234d6f-d9b7-4f37-a2e4-2173eeaaee44', 'website', 'claim.name');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('a9234d6f-d9b7-4f37-a2e4-2173eeaaee44', 'String', 'jsonType.label');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('b810202a-8e73-4577-a16a-bea7c2350c9a', 'true', 'userinfo.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('b810202a-8e73-4577-a16a-bea7c2350c9a', 'gender', 'user.attribute');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('b810202a-8e73-4577-a16a-bea7c2350c9a', 'true', 'id.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('b810202a-8e73-4577-a16a-bea7c2350c9a', 'true', 'access.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('b810202a-8e73-4577-a16a-bea7c2350c9a', 'gender', 'claim.name');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('b810202a-8e73-4577-a16a-bea7c2350c9a', 'String', 'jsonType.label');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('d14dd192-4012-46e7-bfa3-68859af99d6b', 'true', 'userinfo.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('d14dd192-4012-46e7-bfa3-68859af99d6b', 'birthdate', 'user.attribute');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('d14dd192-4012-46e7-bfa3-68859af99d6b', 'true', 'id.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('d14dd192-4012-46e7-bfa3-68859af99d6b', 'true', 'access.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('d14dd192-4012-46e7-bfa3-68859af99d6b', 'birthdate', 'claim.name');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('d14dd192-4012-46e7-bfa3-68859af99d6b', 'String', 'jsonType.label');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('303551d4-f9fa-44f3-abdc-77903785b5a6', 'true', 'userinfo.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('303551d4-f9fa-44f3-abdc-77903785b5a6', 'zoneinfo', 'user.attribute');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('303551d4-f9fa-44f3-abdc-77903785b5a6', 'true', 'id.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('303551d4-f9fa-44f3-abdc-77903785b5a6', 'true', 'access.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('303551d4-f9fa-44f3-abdc-77903785b5a6', 'zoneinfo', 'claim.name');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('303551d4-f9fa-44f3-abdc-77903785b5a6', 'String', 'jsonType.label');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('c33f31b8-d1b9-4505-952a-ecedf490c914', 'true', 'userinfo.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('c33f31b8-d1b9-4505-952a-ecedf490c914', 'locale', 'user.attribute');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('c33f31b8-d1b9-4505-952a-ecedf490c914', 'true', 'id.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('c33f31b8-d1b9-4505-952a-ecedf490c914', 'true', 'access.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('c33f31b8-d1b9-4505-952a-ecedf490c914', 'locale', 'claim.name');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('c33f31b8-d1b9-4505-952a-ecedf490c914', 'String', 'jsonType.label');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('7ed2a943-03bb-4b0d-a55d-864e23790f18', 'true', 'userinfo.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('7ed2a943-03bb-4b0d-a55d-864e23790f18', 'updatedAt', 'user.attribute');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('7ed2a943-03bb-4b0d-a55d-864e23790f18', 'true', 'id.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('7ed2a943-03bb-4b0d-a55d-864e23790f18', 'true', 'access.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('7ed2a943-03bb-4b0d-a55d-864e23790f18', 'updated_at', 'claim.name');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('7ed2a943-03bb-4b0d-a55d-864e23790f18', 'String', 'jsonType.label');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('9f640a7a-626f-4298-b19c-a79f59b3d9e6', 'true', 'userinfo.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('9f640a7a-626f-4298-b19c-a79f59b3d9e6', 'email', 'user.attribute');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('9f640a7a-626f-4298-b19c-a79f59b3d9e6', 'true', 'id.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('9f640a7a-626f-4298-b19c-a79f59b3d9e6', 'true', 'access.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('9f640a7a-626f-4298-b19c-a79f59b3d9e6', 'email', 'claim.name');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('9f640a7a-626f-4298-b19c-a79f59b3d9e6', 'String', 'jsonType.label');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('e181318b-7724-4fa3-b31a-dac6bca09ddc', 'true', 'userinfo.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('e181318b-7724-4fa3-b31a-dac6bca09ddc', 'emailVerified', 'user.attribute');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('e181318b-7724-4fa3-b31a-dac6bca09ddc', 'true', 'id.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('e181318b-7724-4fa3-b31a-dac6bca09ddc', 'true', 'access.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('e181318b-7724-4fa3-b31a-dac6bca09ddc', 'email_verified', 'claim.name');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('e181318b-7724-4fa3-b31a-dac6bca09ddc', 'boolean', 'jsonType.label');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('7bb12cd9-62f6-400f-b035-1b55f2b4bd86', 'formatted', 'user.attribute.formatted');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('7bb12cd9-62f6-400f-b035-1b55f2b4bd86', 'country', 'user.attribute.country');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('7bb12cd9-62f6-400f-b035-1b55f2b4bd86', 'postal_code', 'user.attribute.postal_code');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('7bb12cd9-62f6-400f-b035-1b55f2b4bd86', 'true', 'userinfo.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('7bb12cd9-62f6-400f-b035-1b55f2b4bd86', 'street', 'user.attribute.street');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('7bb12cd9-62f6-400f-b035-1b55f2b4bd86', 'true', 'id.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('7bb12cd9-62f6-400f-b035-1b55f2b4bd86', 'region', 'user.attribute.region');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('7bb12cd9-62f6-400f-b035-1b55f2b4bd86', 'true', 'access.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('7bb12cd9-62f6-400f-b035-1b55f2b4bd86', 'locality', 'user.attribute.locality');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('c020e636-4203-4017-a368-32e6435db648', 'true', 'userinfo.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('c020e636-4203-4017-a368-32e6435db648', 'phoneNumber', 'user.attribute');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('c020e636-4203-4017-a368-32e6435db648', 'true', 'id.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('c020e636-4203-4017-a368-32e6435db648', 'true', 'access.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('c020e636-4203-4017-a368-32e6435db648', 'phone_number', 'claim.name');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('c020e636-4203-4017-a368-32e6435db648', 'String', 'jsonType.label');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('05544a59-2008-474b-a78f-0998abe09e45', 'true', 'userinfo.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('05544a59-2008-474b-a78f-0998abe09e45', 'phoneNumberVerified', 'user.attribute');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('05544a59-2008-474b-a78f-0998abe09e45', 'true', 'id.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('05544a59-2008-474b-a78f-0998abe09e45', 'true', 'access.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('05544a59-2008-474b-a78f-0998abe09e45', 'phone_number_verified', 'claim.name');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('05544a59-2008-474b-a78f-0998abe09e45', 'boolean', 'jsonType.label');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('a8a4c5c0-27d6-4cf5-b4b7-992f4e2db52a', 'true', 'multivalued');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('a8a4c5c0-27d6-4cf5-b4b7-992f4e2db52a', 'foo', 'user.attribute');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('a8a4c5c0-27d6-4cf5-b4b7-992f4e2db52a', 'true', 'access.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('a8a4c5c0-27d6-4cf5-b4b7-992f4e2db52a', 'realm_access.roles', 'claim.name');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('a8a4c5c0-27d6-4cf5-b4b7-992f4e2db52a', 'String', 'jsonType.label');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('e8399481-f755-4f32-bba0-4cd692645756', 'true', 'multivalued');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('e8399481-f755-4f32-bba0-4cd692645756', 'foo', 'user.attribute');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('e8399481-f755-4f32-bba0-4cd692645756', 'true', 'access.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('e8399481-f755-4f32-bba0-4cd692645756', 'resource_access.${client_id}.roles', 'claim.name');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('e8399481-f755-4f32-bba0-4cd692645756', 'String', 'jsonType.label');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('df41e0e3-bb54-4682-a218-0438efb4cca2', 'true', 'userinfo.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('df41e0e3-bb54-4682-a218-0438efb4cca2', 'username', 'user.attribute');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('df41e0e3-bb54-4682-a218-0438efb4cca2', 'true', 'id.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('df41e0e3-bb54-4682-a218-0438efb4cca2', 'true', 'access.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('df41e0e3-bb54-4682-a218-0438efb4cca2', 'upn', 'claim.name');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('df41e0e3-bb54-4682-a218-0438efb4cca2', 'String', 'jsonType.label');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('e226205b-51ef-4406-abb2-455545943e43', 'true', 'multivalued');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('e226205b-51ef-4406-abb2-455545943e43', 'foo', 'user.attribute');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('e226205b-51ef-4406-abb2-455545943e43', 'true', 'id.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('e226205b-51ef-4406-abb2-455545943e43', 'true', 'access.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('e226205b-51ef-4406-abb2-455545943e43', 'groups', 'claim.name');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('e226205b-51ef-4406-abb2-455545943e43', 'String', 'jsonType.label');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('2e51ac09-052f-4a68-a61b-3d63ac9bd672', 'true', 'userinfo.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('2e51ac09-052f-4a68-a61b-3d63ac9bd672', 'locale', 'user.attribute');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('2e51ac09-052f-4a68-a61b-3d63ac9bd672', 'true', 'id.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('2e51ac09-052f-4a68-a61b-3d63ac9bd672', 'true', 'access.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('2e51ac09-052f-4a68-a61b-3d63ac9bd672', 'locale', 'claim.name');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('2e51ac09-052f-4a68-a61b-3d63ac9bd672', 'String', 'jsonType.label');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('c8eaf6c0-f99f-4c64-83d1-cae8617a93dd', 'foo', 'user.attribute');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('c8eaf6c0-f99f-4c64-83d1-cae8617a93dd', 'true', 'access.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('c8eaf6c0-f99f-4c64-83d1-cae8617a93dd', 'realm_access.roles', 'claim.name');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('c8eaf6c0-f99f-4c64-83d1-cae8617a93dd', 'String', 'jsonType.label');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('c8eaf6c0-f99f-4c64-83d1-cae8617a93dd', 'true', 'multivalued');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('95ef66a0-5544-489a-8ed8-d2f637c13b70', 'foo', 'user.attribute');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('95ef66a0-5544-489a-8ed8-d2f637c13b70', 'true', 'access.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('95ef66a0-5544-489a-8ed8-d2f637c13b70', 'resource_access.${client_id}.roles', 'claim.name');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('95ef66a0-5544-489a-8ed8-d2f637c13b70', 'String', 'jsonType.label');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('95ef66a0-5544-489a-8ed8-d2f637c13b70', 'true', 'multivalued');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('a8a4c5c0-27d6-4cf5-b4b7-992f4e2db52a', 'true', 'id.token.claim');
INSERT INTO public.protocol_mapper_config (protocol_mapper_id, value, name) VALUES ('e8399481-f755-4f32-bba0-4cd692645756', 'true', 'id.token.claim');


--
-- Data for Name: realm; Type: TABLE DATA; Schema: public; Owner: keycloak
--

INSERT INTO public.realm (id, access_code_lifespan, user_action_lifespan, access_token_lifespan, account_theme, admin_theme, email_theme, enabled, events_enabled, events_expiration, login_theme, name, not_before, password_policy, registration_allowed, remember_me, reset_password_allowed, social, ssl_required, sso_idle_timeout, sso_max_lifespan, update_profile_on_soc_login, verify_email, master_admin_client, login_lifespan, internationalization_enabled, default_locale, reg_email_as_username, admin_events_enabled, admin_events_details_enabled, edit_username_allowed, otp_policy_counter, otp_policy_window, otp_policy_period, otp_policy_digits, otp_policy_alg, otp_policy_type, browser_flow, registration_flow, direct_grant_flow, reset_credentials_flow, client_auth_flow, offline_session_idle_timeout, revoke_refresh_token, access_token_life_implicit, login_with_email_allowed, duplicate_emails_allowed, docker_auth_flow, refresh_token_max_reuse, allow_user_managed_access, sso_max_lifespan_remember_me, sso_idle_timeout_remember_me) VALUES ('master', 60, 300, 60, NULL, NULL, NULL, true, false, 0, NULL, 'master', 0, NULL, false, false, false, false, 'NONE', 1800, 36000, false, false, 'cb4f8d2d-4a93-4e80-8abb-0e7ad3d490c3', 1800, false, NULL, false, false, false, false, 0, 1, 30, 6, 'HmacSHA1', 'totp', '9592e6e8-6b35-493d-a331-087116f0f669', '75f4f2f5-5133-4a04-be8c-b76e4bcd5d5c', '0004b595-d10e-4b06-b11d-5a55af79dd63', 'add8aa0d-8344-439d-954e-872a5941a62d', 'c35aa6a2-af30-4e39-b556-16a5f2060e33', 2592000, false, 900, true, false, '77d007f0-61f4-4452-9580-b6fd00902e6d', 0, false, 0, 0);
INSERT INTO public.realm (id, access_code_lifespan, user_action_lifespan, access_token_lifespan, account_theme, admin_theme, email_theme, enabled, events_enabled, events_expiration, login_theme, name, not_before, password_policy, registration_allowed, remember_me, reset_password_allowed, social, ssl_required, sso_idle_timeout, sso_max_lifespan, update_profile_on_soc_login, verify_email, master_admin_client, login_lifespan, internationalization_enabled, default_locale, reg_email_as_username, admin_events_enabled, admin_events_details_enabled, edit_username_allowed, otp_policy_counter, otp_policy_window, otp_policy_period, otp_policy_digits, otp_policy_alg, otp_policy_type, browser_flow, registration_flow, direct_grant_flow, reset_credentials_flow, client_auth_flow, offline_session_idle_timeout, revoke_refresh_token, access_token_life_implicit, login_with_email_allowed, duplicate_emails_allowed, docker_auth_flow, refresh_token_max_reuse, allow_user_managed_access, sso_max_lifespan_remember_me, sso_idle_timeout_remember_me) VALUES ('Pigeon', 60, 300, 300, 'keycloak', 'keycloak', 'keycloak', true, false, 0, 'keycloak', 'Pigeon', 0, NULL, true, false, true, false, 'NONE', 1800, 36000, false, true, '1fa12044-615a-4737-ba5e-e10a39858b63', 1800, false, NULL, true, false, false, false, 0, 1, 30, 6, 'HmacSHA1', 'totp', '6f3722ea-8a5f-4b7f-84fe-7d3a71c204ee', '59046b46-b86d-4d32-9705-a46160b5802f', 'ccd9559b-6163-41ba-a65e-ac2ba6937e5b', 'd544770d-0e87-4db7-8ab1-12d7dbdc2cc7', 'f9c0975a-6f37-4ca9-91d4-a9124b64699d', 2592000, false, 900, true, false, 'a319d36a-62e9-42ae-b963-e2203ee7ed9c', 0, false, 0, 0);


--
-- Data for Name: realm_attribute; Type: TABLE DATA; Schema: public; Owner: keycloak
--

INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('_browser_header.contentSecurityPolicyReportOnly', '', 'master');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('_browser_header.xContentTypeOptions', 'nosniff', 'master');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('_browser_header.xRobotsTag', 'none', 'master');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('_browser_header.xFrameOptions', 'SAMEORIGIN', 'master');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('_browser_header.contentSecurityPolicy', 'frame-src ''self''; frame-ancestors ''self''; object-src ''none'';', 'master');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('_browser_header.xXSSProtection', '1; mode=block', 'master');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('_browser_header.strictTransportSecurity', 'max-age=31536000; includeSubDomains', 'master');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('bruteForceProtected', 'false', 'master');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('permanentLockout', 'false', 'master');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('maxFailureWaitSeconds', '900', 'master');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('minimumQuickLoginWaitSeconds', '60', 'master');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('waitIncrementSeconds', '60', 'master');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('quickLoginCheckMilliSeconds', '1000', 'master');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('maxDeltaTimeSeconds', '43200', 'master');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('failureFactor', '30', 'master');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('displayName', 'Keycloak', 'master');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('displayNameHtml', '<div class="kc-logo-text"><span>Keycloak</span></div>', 'master');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('offlineSessionMaxLifespanEnabled', 'false', 'master');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('offlineSessionMaxLifespan', '5184000', 'master');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('frontendUrl', '', 'Pigeon');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('displayName', 'Pigeon', 'Pigeon');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('displayNameHtml', '', 'Pigeon');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('bruteForceProtected', 'false', 'Pigeon');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('permanentLockout', 'false', 'Pigeon');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('maxFailureWaitSeconds', '900', 'Pigeon');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('minimumQuickLoginWaitSeconds', '60', 'Pigeon');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('waitIncrementSeconds', '60', 'Pigeon');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('quickLoginCheckMilliSeconds', '1000', 'Pigeon');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('maxDeltaTimeSeconds', '43200', 'Pigeon');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('failureFactor', '30', 'Pigeon');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('clientSessionIdleTimeout', '0', 'Pigeon');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('clientSessionMaxLifespan', '0', 'Pigeon');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('clientOfflineSessionIdleTimeout', '0', 'Pigeon');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('clientOfflineSessionMaxLifespan', '0', 'Pigeon');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('actionTokenGeneratedByAdminLifespan', '43200', 'Pigeon');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('actionTokenGeneratedByUserLifespan', '300', 'Pigeon');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('offlineSessionMaxLifespanEnabled', 'false', 'Pigeon');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('offlineSessionMaxLifespan', '5184000', 'Pigeon');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('webAuthnPolicyRpEntityName', 'keycloak', 'Pigeon');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('webAuthnPolicySignatureAlgorithms', 'ES256', 'Pigeon');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('webAuthnPolicyRpId', '', 'Pigeon');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('webAuthnPolicyAttestationConveyancePreference', 'not specified', 'Pigeon');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('webAuthnPolicyAuthenticatorAttachment', 'not specified', 'Pigeon');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('webAuthnPolicyRequireResidentKey', 'not specified', 'Pigeon');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('webAuthnPolicyUserVerificationRequirement', 'not specified', 'Pigeon');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('webAuthnPolicyCreateTimeout', '0', 'Pigeon');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('webAuthnPolicyAvoidSameAuthenticatorRegister', 'false', 'Pigeon');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('webAuthnPolicyRpEntityNamePasswordless', 'keycloak', 'Pigeon');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('webAuthnPolicySignatureAlgorithmsPasswordless', 'ES256', 'Pigeon');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('webAuthnPolicyRpIdPasswordless', '', 'Pigeon');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('webAuthnPolicyAttestationConveyancePreferencePasswordless', 'not specified', 'Pigeon');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('webAuthnPolicyAuthenticatorAttachmentPasswordless', 'not specified', 'Pigeon');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('webAuthnPolicyRequireResidentKeyPasswordless', 'not specified', 'Pigeon');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('webAuthnPolicyUserVerificationRequirementPasswordless', 'not specified', 'Pigeon');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('webAuthnPolicyCreateTimeoutPasswordless', '0', 'Pigeon');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('webAuthnPolicyAvoidSameAuthenticatorRegisterPasswordless', 'false', 'Pigeon');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('_browser_header.contentSecurityPolicyReportOnly', '', 'Pigeon');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('_browser_header.xContentTypeOptions', 'nosniff', 'Pigeon');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('_browser_header.xRobotsTag', 'none', 'Pigeon');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('_browser_header.xFrameOptions', 'SAMEORIGIN', 'Pigeon');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('_browser_header.contentSecurityPolicy', 'frame-src ''self''; frame-ancestors ''self''; object-src ''none'';', 'Pigeon');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('_browser_header.xXSSProtection', '1; mode=block', 'Pigeon');
INSERT INTO public.realm_attribute (name, value, realm_id) VALUES ('_browser_header.strictTransportSecurity', 'max-age=31536000; includeSubDomains', 'Pigeon');


--
-- Data for Name: realm_default_groups; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: realm_default_roles; Type: TABLE DATA; Schema: public; Owner: keycloak
--

INSERT INTO public.realm_default_roles (realm_id, role_id) VALUES ('master', 'f06b8a30-ffea-4f78-9fdb-415af36b8a8c');
INSERT INTO public.realm_default_roles (realm_id, role_id) VALUES ('master', '1a1644c0-efb8-4118-96e6-2388a1a7e45f');
INSERT INTO public.realm_default_roles (realm_id, role_id) VALUES ('Pigeon', 'acee9c84-4764-4c5f-81d5-346c06a50590');
INSERT INTO public.realm_default_roles (realm_id, role_id) VALUES ('Pigeon', 'c2282e31-cef9-4592-99b3-7b80183a6c80');


--
-- Data for Name: realm_enabled_event_types; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: realm_events_listeners; Type: TABLE DATA; Schema: public; Owner: keycloak
--

INSERT INTO public.realm_events_listeners (realm_id, value) VALUES ('master', 'jboss-logging');
INSERT INTO public.realm_events_listeners (realm_id, value) VALUES ('Pigeon', 'jboss-logging');


--
-- Data for Name: realm_required_credential; Type: TABLE DATA; Schema: public; Owner: keycloak
--

INSERT INTO public.realm_required_credential (type, form_label, input, secret, realm_id) VALUES ('password', 'password', true, true, 'master');
INSERT INTO public.realm_required_credential (type, form_label, input, secret, realm_id) VALUES ('password', 'password', true, true, 'Pigeon');


--
-- Data for Name: realm_smtp_config; Type: TABLE DATA; Schema: public; Owner: keycloak
--

INSERT INTO public.realm_smtp_config (realm_id, value, name) VALUES ('Pigeon', '4819149p', 'password');
INSERT INTO public.realm_smtp_config (realm_id, value, name) VALUES ('Pigeon', 'Golub.me', 'replyToDisplayName');
INSERT INTO public.realm_smtp_config (realm_id, value, name) VALUES ('Pigeon', '', 'starttls');
INSERT INTO public.realm_smtp_config (realm_id, value, name) VALUES ('Pigeon', 'true', 'auth');
INSERT INTO public.realm_smtp_config (realm_id, value, name) VALUES ('Pigeon', '465', 'port');
INSERT INTO public.realm_smtp_config (realm_id, value, name) VALUES ('Pigeon', 'smtp.gmail.com', 'host');
INSERT INTO public.realm_smtp_config (realm_id, value, name) VALUES ('Pigeon', 'pavlee43@gmail.com', 'replyTo');
INSERT INTO public.realm_smtp_config (realm_id, value, name) VALUES ('Pigeon', 'pavlee43@gmail.com', 'from');
INSERT INTO public.realm_smtp_config (realm_id, value, name) VALUES ('Pigeon', 'Golub.me', 'fromDisplayName');
INSERT INTO public.realm_smtp_config (realm_id, value, name) VALUES ('Pigeon', 'true', 'ssl');
INSERT INTO public.realm_smtp_config (realm_id, value, name) VALUES ('Pigeon', 'pavlee43@gmail.com', 'user');


--
-- Data for Name: realm_supported_locales; Type: TABLE DATA; Schema: public; Owner: keycloak
--

INSERT INTO public.realm_supported_locales (realm_id, value) VALUES ('Pigeon', '');


--
-- Data for Name: redirect_uris; Type: TABLE DATA; Schema: public; Owner: keycloak
--

INSERT INTO public.redirect_uris (client_id, value) VALUES ('28f72ae4-7c66-471d-8b7e-bbc918dda730', '/realms/master/account/*');
INSERT INTO public.redirect_uris (client_id, value) VALUES ('bf51d400-b187-4020-a7fb-588641e9128f', '/realms/master/account/*');
INSERT INTO public.redirect_uris (client_id, value) VALUES ('18678e6a-e7be-4021-9287-1f173a26271b', '/admin/master/console/*');
INSERT INTO public.redirect_uris (client_id, value) VALUES ('c90bc19b-2277-43d0-b27a-882fdb8779e3', '/realms/Pigeon/account/*');
INSERT INTO public.redirect_uris (client_id, value) VALUES ('dd4f6499-c3e0-43e9-96cc-1e833a27a1ba', '/realms/Pigeon/account/*');
INSERT INTO public.redirect_uris (client_id, value) VALUES ('4da87dbe-d327-42f2-a78a-f0599d38bfd9', '/admin/Pigeon/console/*');
INSERT INTO public.redirect_uris (client_id, value) VALUES ('b7f813e1-5e4c-40ae-94f4-405af644943e', 'http://pigeon-rest/*');
INSERT INTO public.redirect_uris (client_id, value) VALUES ('7705e780-e66a-42e0-b37b-dd00e9db30bc', 'http://localhost:8080/*');


--
-- Data for Name: required_action_config; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: required_action_provider; Type: TABLE DATA; Schema: public; Owner: keycloak
--

INSERT INTO public.required_action_provider (id, alias, name, realm_id, enabled, default_action, provider_id, priority) VALUES ('402d0dbe-a10c-4eab-9e27-f4e752e02ad8', 'VERIFY_EMAIL', 'Verify Email', 'master', true, false, 'VERIFY_EMAIL', 50);
INSERT INTO public.required_action_provider (id, alias, name, realm_id, enabled, default_action, provider_id, priority) VALUES ('6710a005-6d26-4678-9b5b-b2f9559287c6', 'UPDATE_PROFILE', 'Update Profile', 'master', true, false, 'UPDATE_PROFILE', 40);
INSERT INTO public.required_action_provider (id, alias, name, realm_id, enabled, default_action, provider_id, priority) VALUES ('3d4a858c-32ad-4129-9aaf-827fd31fc8b9', 'CONFIGURE_TOTP', 'Configure OTP', 'master', true, false, 'CONFIGURE_TOTP', 10);
INSERT INTO public.required_action_provider (id, alias, name, realm_id, enabled, default_action, provider_id, priority) VALUES ('c1666eb8-5901-4431-80ba-ba9114d1fd3a', 'UPDATE_PASSWORD', 'Update Password', 'master', true, false, 'UPDATE_PASSWORD', 30);
INSERT INTO public.required_action_provider (id, alias, name, realm_id, enabled, default_action, provider_id, priority) VALUES ('e3094d36-57e7-42cc-b142-9c264604e112', 'terms_and_conditions', 'Terms and Conditions', 'master', false, false, 'terms_and_conditions', 20);
INSERT INTO public.required_action_provider (id, alias, name, realm_id, enabled, default_action, provider_id, priority) VALUES ('a613662a-4258-4290-aad4-a845c9150f1b', 'update_user_locale', 'Update User Locale', 'master', true, false, 'update_user_locale', 1000);
INSERT INTO public.required_action_provider (id, alias, name, realm_id, enabled, default_action, provider_id, priority) VALUES ('15858a4d-bfb6-413b-8110-eebfe96d6763', 'update_user_locale', 'Update User Locale', 'Pigeon', true, false, 'update_user_locale', 1000);
INSERT INTO public.required_action_provider (id, alias, name, realm_id, enabled, default_action, provider_id, priority) VALUES ('d036b159-ae7c-4e9b-8e32-6c237142336b', 'UPDATE_PROFILE', 'Update Profile', 'Pigeon', true, false, 'UPDATE_PROFILE', 50);
INSERT INTO public.required_action_provider (id, alias, name, realm_id, enabled, default_action, provider_id, priority) VALUES ('697860d6-0d2a-45d4-9981-d31eb595d856', 'UPDATE_PASSWORD', 'Update Password', 'Pigeon', true, false, 'UPDATE_PASSWORD', 40);
INSERT INTO public.required_action_provider (id, alias, name, realm_id, enabled, default_action, provider_id, priority) VALUES ('3320669c-57c5-4822-820c-a908ee8fa382', 'terms_and_conditions', 'Terms and Conditions', 'Pigeon', false, false, 'terms_and_conditions', 30);
INSERT INTO public.required_action_provider (id, alias, name, realm_id, enabled, default_action, provider_id, priority) VALUES ('1a39afb7-1010-40bd-8628-d9a8372ca86f', 'CONFIGURE_TOTP', 'Configure OTP', 'Pigeon', true, false, 'CONFIGURE_TOTP', 20);
INSERT INTO public.required_action_provider (id, alias, name, realm_id, enabled, default_action, provider_id, priority) VALUES ('073085c3-bee0-44fc-be59-0d65d09950bd', 'VERIFY_EMAIL', 'Verify Email', 'Pigeon', true, true, 'VERIFY_EMAIL', 10);


--
-- Data for Name: resource_attribute; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: resource_policy; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: resource_scope; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: resource_server; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: resource_server_perm_ticket; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: resource_server_policy; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: resource_server_resource; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: resource_server_scope; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: resource_uris; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: role_attribute; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: scope_mapping; Type: TABLE DATA; Schema: public; Owner: keycloak
--

INSERT INTO public.scope_mapping (client_id, role_id) VALUES ('bf51d400-b187-4020-a7fb-588641e9128f', '35ec6eb5-a8a9-4b8c-ae10-31616ab33a12');
INSERT INTO public.scope_mapping (client_id, role_id) VALUES ('dd4f6499-c3e0-43e9-96cc-1e833a27a1ba', 'a3491bc1-b992-4a5a-8493-0c9f3b5861c4');


--
-- Data for Name: scope_policy; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: user_attribute; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: user_consent; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: user_consent_client_scope; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: user_entity; Type: TABLE DATA; Schema: public; Owner: keycloak
--

INSERT INTO public.user_entity (id, email, email_constraint, email_verified, enabled, federation_link, first_name, last_name, realm_id, username, created_timestamp, service_account_client_link, not_before) VALUES ('b74f2153-a82e-4f45-85b4-591f43dce6af', 'pavlee43@gmail.com', 'pavlee43@gmail.com', false, true, NULL, 'Pavle', 'Milic', 'master', 'keycloak', 1601197494214, NULL, 0);
INSERT INTO public.user_entity (id, email, email_constraint, email_verified, enabled, federation_link, first_name, last_name, realm_id, username, created_timestamp, service_account_client_link, not_before) VALUES ('93a43b32-1deb-4b9f-9ebe-d3096335630c', 'pavle.milic@synergysuite.com', 'pavle.milic@synergysuite.com', true, true, NULL, 'Pavle', 'Milic', 'Pigeon', 'pavle.milic@synergysuite.com', 1602358154891, NULL, 0);
INSERT INTO public.user_entity (id, email, email_constraint, email_verified, enabled, federation_link, first_name, last_name, realm_id, username, created_timestamp, service_account_client_link, not_before) VALUES ('be599e6c-22cb-46cb-81ca-bceac53d598f', 'rusovic@example.com', 'rusovic@example.com', false, true, NULL, 'Goran', 'Rusovic', 'Pigeon', 'rusovic@example.com', 1603529320207, NULL, 0);
INSERT INTO public.user_entity (id, email, email_constraint, email_verified, enabled, federation_link, first_name, last_name, realm_id, username, created_timestamp, service_account_client_link, not_before) VALUES ('a3bb77f8-3039-48da-b712-a2a8cfa24beb', 'metak@example.com', 'metak@example.com', false, true, NULL, 'Kurirska sluzba Metak', NULL, 'Pigeon', 'metak@example.com', 1603531411777, NULL, 0);


--
-- Data for Name: user_federation_config; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: user_federation_mapper; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: user_federation_mapper_config; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: user_federation_provider; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: user_group_membership; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: user_required_action; Type: TABLE DATA; Schema: public; Owner: keycloak
--

INSERT INTO public.user_required_action (user_id, required_action) VALUES ('be599e6c-22cb-46cb-81ca-bceac53d598f', 'VERIFY_EMAIL');
INSERT INTO public.user_required_action (user_id, required_action) VALUES ('a3bb77f8-3039-48da-b712-a2a8cfa24beb', 'VERIFY_EMAIL');


--
-- Data for Name: user_role_mapping; Type: TABLE DATA; Schema: public; Owner: keycloak
--

INSERT INTO public.user_role_mapping (role_id, user_id) VALUES ('90d1d12e-f378-4eb5-a7ba-79df4ec52ddc', 'b74f2153-a82e-4f45-85b4-591f43dce6af');
INSERT INTO public.user_role_mapping (role_id, user_id) VALUES ('f06b8a30-ffea-4f78-9fdb-415af36b8a8c', 'b74f2153-a82e-4f45-85b4-591f43dce6af');
INSERT INTO public.user_role_mapping (role_id, user_id) VALUES ('1a1644c0-efb8-4118-96e6-2388a1a7e45f', 'b74f2153-a82e-4f45-85b4-591f43dce6af');
INSERT INTO public.user_role_mapping (role_id, user_id) VALUES ('35ec6eb5-a8a9-4b8c-ae10-31616ab33a12', 'b74f2153-a82e-4f45-85b4-591f43dce6af');
INSERT INTO public.user_role_mapping (role_id, user_id) VALUES ('9e53afad-33eb-4d71-a395-35cf624cc4d2', 'b74f2153-a82e-4f45-85b4-591f43dce6af');
INSERT INTO public.user_role_mapping (role_id, user_id) VALUES ('a3491bc1-b992-4a5a-8493-0c9f3b5861c4', 'be599e6c-22cb-46cb-81ca-bceac53d598f');
INSERT INTO public.user_role_mapping (role_id, user_id) VALUES ('acee9c84-4764-4c5f-81d5-346c06a50590', 'be599e6c-22cb-46cb-81ca-bceac53d598f');
INSERT INTO public.user_role_mapping (role_id, user_id) VALUES ('baf67380-aeef-4b2b-9e49-ca81f99221ec', 'be599e6c-22cb-46cb-81ca-bceac53d598f');
INSERT INTO public.user_role_mapping (role_id, user_id) VALUES ('c2282e31-cef9-4592-99b3-7b80183a6c80', 'be599e6c-22cb-46cb-81ca-bceac53d598f');
INSERT INTO public.user_role_mapping (role_id, user_id) VALUES ('3646bacf-a4c1-4836-9121-7bc0a7ea64b2', 'be599e6c-22cb-46cb-81ca-bceac53d598f');
INSERT INTO public.user_role_mapping (role_id, user_id) VALUES ('a3491bc1-b992-4a5a-8493-0c9f3b5861c4', 'a3bb77f8-3039-48da-b712-a2a8cfa24beb');
INSERT INTO public.user_role_mapping (role_id, user_id) VALUES ('acee9c84-4764-4c5f-81d5-346c06a50590', 'a3bb77f8-3039-48da-b712-a2a8cfa24beb');
INSERT INTO public.user_role_mapping (role_id, user_id) VALUES ('baf67380-aeef-4b2b-9e49-ca81f99221ec', 'a3bb77f8-3039-48da-b712-a2a8cfa24beb');
INSERT INTO public.user_role_mapping (role_id, user_id) VALUES ('c2282e31-cef9-4592-99b3-7b80183a6c80', 'a3bb77f8-3039-48da-b712-a2a8cfa24beb');
INSERT INTO public.user_role_mapping (role_id, user_id) VALUES ('d78e2f57-cbf7-4f3d-a5fa-b156013299c4', 'a3bb77f8-3039-48da-b712-a2a8cfa24beb');
INSERT INTO public.user_role_mapping (role_id, user_id) VALUES ('93c03fbf-07ab-408f-8ece-b332c6cdf99e', '93a43b32-1deb-4b9f-9ebe-d3096335630c');
INSERT INTO public.user_role_mapping (role_id, user_id) VALUES ('d78e2f57-cbf7-4f3d-a5fa-b156013299c4', '93a43b32-1deb-4b9f-9ebe-d3096335630c');
INSERT INTO public.user_role_mapping (role_id, user_id) VALUES ('3646bacf-a4c1-4836-9121-7bc0a7ea64b2', '93a43b32-1deb-4b9f-9ebe-d3096335630c');
INSERT INTO public.user_role_mapping (role_id, user_id) VALUES ('a3491bc1-b992-4a5a-8493-0c9f3b5861c4', '93a43b32-1deb-4b9f-9ebe-d3096335630c');
INSERT INTO public.user_role_mapping (role_id, user_id) VALUES ('acee9c84-4764-4c5f-81d5-346c06a50590', '93a43b32-1deb-4b9f-9ebe-d3096335630c');
INSERT INTO public.user_role_mapping (role_id, user_id) VALUES ('baf67380-aeef-4b2b-9e49-ca81f99221ec', '93a43b32-1deb-4b9f-9ebe-d3096335630c');
INSERT INTO public.user_role_mapping (role_id, user_id) VALUES ('c2282e31-cef9-4592-99b3-7b80183a6c80', '93a43b32-1deb-4b9f-9ebe-d3096335630c');


--
-- Data for Name: user_session; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: user_session_note; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: username_login_failure; Type: TABLE DATA; Schema: public; Owner: keycloak
--



--
-- Data for Name: web_origins; Type: TABLE DATA; Schema: public; Owner: keycloak
--

INSERT INTO public.web_origins (client_id, value) VALUES ('18678e6a-e7be-4021-9287-1f173a26271b', '+');
INSERT INTO public.web_origins (client_id, value) VALUES ('4da87dbe-d327-42f2-a78a-f0599d38bfd9', '+');
INSERT INTO public.web_origins (client_id, value) VALUES ('b7f813e1-5e4c-40ae-94f4-405af644943e', '*');
INSERT INTO public.web_origins (client_id, value) VALUES ('7705e780-e66a-42e0-b37b-dd00e9db30bc', 'http://localhost:8080');


--
-- Name: username_login_failure CONSTRAINT_17-2; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.username_login_failure
    ADD CONSTRAINT "CONSTRAINT_17-2" PRIMARY KEY (realm_id, username);


--
-- Name: keycloak_role UK_J3RWUVD56ONTGSUHOGM184WW2-2; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.keycloak_role
    ADD CONSTRAINT "UK_J3RWUVD56ONTGSUHOGM184WW2-2" UNIQUE (name, client_realm_constraint);


--
-- Name: client_auth_flow_bindings c_cli_flow_bind; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.client_auth_flow_bindings
    ADD CONSTRAINT c_cli_flow_bind PRIMARY KEY (client_id, binding_name);


--
-- Name: client_scope_client c_cli_scope_bind; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.client_scope_client
    ADD CONSTRAINT c_cli_scope_bind PRIMARY KEY (client_id, scope_id);


--
-- Name: client_initial_access cnstr_client_init_acc_pk; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.client_initial_access
    ADD CONSTRAINT cnstr_client_init_acc_pk PRIMARY KEY (id);


--
-- Name: realm_default_groups con_group_id_def_groups; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.realm_default_groups
    ADD CONSTRAINT con_group_id_def_groups UNIQUE (group_id);


--
-- Name: broker_link constr_broker_link_pk; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.broker_link
    ADD CONSTRAINT constr_broker_link_pk PRIMARY KEY (identity_provider, user_id);


--
-- Name: client_user_session_note constr_cl_usr_ses_note; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.client_user_session_note
    ADD CONSTRAINT constr_cl_usr_ses_note PRIMARY KEY (client_session, name);


--
-- Name: client_default_roles constr_client_default_roles; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.client_default_roles
    ADD CONSTRAINT constr_client_default_roles PRIMARY KEY (client_id, role_id);


--
-- Name: component_config constr_component_config_pk; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.component_config
    ADD CONSTRAINT constr_component_config_pk PRIMARY KEY (id);


--
-- Name: component constr_component_pk; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.component
    ADD CONSTRAINT constr_component_pk PRIMARY KEY (id);


--
-- Name: fed_user_required_action constr_fed_required_action; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.fed_user_required_action
    ADD CONSTRAINT constr_fed_required_action PRIMARY KEY (required_action, user_id);


--
-- Name: fed_user_attribute constr_fed_user_attr_pk; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.fed_user_attribute
    ADD CONSTRAINT constr_fed_user_attr_pk PRIMARY KEY (id);


--
-- Name: fed_user_consent constr_fed_user_consent_pk; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.fed_user_consent
    ADD CONSTRAINT constr_fed_user_consent_pk PRIMARY KEY (id);


--
-- Name: fed_user_credential constr_fed_user_cred_pk; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.fed_user_credential
    ADD CONSTRAINT constr_fed_user_cred_pk PRIMARY KEY (id);


--
-- Name: fed_user_group_membership constr_fed_user_group; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.fed_user_group_membership
    ADD CONSTRAINT constr_fed_user_group PRIMARY KEY (group_id, user_id);


--
-- Name: fed_user_role_mapping constr_fed_user_role; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.fed_user_role_mapping
    ADD CONSTRAINT constr_fed_user_role PRIMARY KEY (role_id, user_id);


--
-- Name: federated_user constr_federated_user; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.federated_user
    ADD CONSTRAINT constr_federated_user PRIMARY KEY (id);


--
-- Name: realm_default_groups constr_realm_default_groups; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.realm_default_groups
    ADD CONSTRAINT constr_realm_default_groups PRIMARY KEY (realm_id, group_id);


--
-- Name: realm_enabled_event_types constr_realm_enabl_event_types; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.realm_enabled_event_types
    ADD CONSTRAINT constr_realm_enabl_event_types PRIMARY KEY (realm_id, value);


--
-- Name: realm_events_listeners constr_realm_events_listeners; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.realm_events_listeners
    ADD CONSTRAINT constr_realm_events_listeners PRIMARY KEY (realm_id, value);


--
-- Name: realm_supported_locales constr_realm_supported_locales; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.realm_supported_locales
    ADD CONSTRAINT constr_realm_supported_locales PRIMARY KEY (realm_id, value);


--
-- Name: identity_provider constraint_2b; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.identity_provider
    ADD CONSTRAINT constraint_2b PRIMARY KEY (internal_id);


--
-- Name: client_attributes constraint_3c; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.client_attributes
    ADD CONSTRAINT constraint_3c PRIMARY KEY (client_id, name);


--
-- Name: event_entity constraint_4; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.event_entity
    ADD CONSTRAINT constraint_4 PRIMARY KEY (id);


--
-- Name: federated_identity constraint_40; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.federated_identity
    ADD CONSTRAINT constraint_40 PRIMARY KEY (identity_provider, user_id);


--
-- Name: realm constraint_4a; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.realm
    ADD CONSTRAINT constraint_4a PRIMARY KEY (id);


--
-- Name: client_session_role constraint_5; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.client_session_role
    ADD CONSTRAINT constraint_5 PRIMARY KEY (client_session, role_id);


--
-- Name: user_session constraint_57; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.user_session
    ADD CONSTRAINT constraint_57 PRIMARY KEY (id);


--
-- Name: user_federation_provider constraint_5c; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.user_federation_provider
    ADD CONSTRAINT constraint_5c PRIMARY KEY (id);


--
-- Name: client_session_note constraint_5e; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.client_session_note
    ADD CONSTRAINT constraint_5e PRIMARY KEY (client_session, name);


--
-- Name: client constraint_7; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.client
    ADD CONSTRAINT constraint_7 PRIMARY KEY (id);


--
-- Name: client_session constraint_8; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.client_session
    ADD CONSTRAINT constraint_8 PRIMARY KEY (id);


--
-- Name: scope_mapping constraint_81; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.scope_mapping
    ADD CONSTRAINT constraint_81 PRIMARY KEY (client_id, role_id);


--
-- Name: client_node_registrations constraint_84; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.client_node_registrations
    ADD CONSTRAINT constraint_84 PRIMARY KEY (client_id, name);


--
-- Name: realm_attribute constraint_9; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.realm_attribute
    ADD CONSTRAINT constraint_9 PRIMARY KEY (name, realm_id);


--
-- Name: realm_required_credential constraint_92; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.realm_required_credential
    ADD CONSTRAINT constraint_92 PRIMARY KEY (realm_id, type);


--
-- Name: keycloak_role constraint_a; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.keycloak_role
    ADD CONSTRAINT constraint_a PRIMARY KEY (id);


--
-- Name: admin_event_entity constraint_admin_event_entity; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.admin_event_entity
    ADD CONSTRAINT constraint_admin_event_entity PRIMARY KEY (id);


--
-- Name: authenticator_config_entry constraint_auth_cfg_pk; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.authenticator_config_entry
    ADD CONSTRAINT constraint_auth_cfg_pk PRIMARY KEY (authenticator_id, name);


--
-- Name: authentication_execution constraint_auth_exec_pk; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.authentication_execution
    ADD CONSTRAINT constraint_auth_exec_pk PRIMARY KEY (id);


--
-- Name: authentication_flow constraint_auth_flow_pk; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.authentication_flow
    ADD CONSTRAINT constraint_auth_flow_pk PRIMARY KEY (id);


--
-- Name: authenticator_config constraint_auth_pk; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.authenticator_config
    ADD CONSTRAINT constraint_auth_pk PRIMARY KEY (id);


--
-- Name: client_session_auth_status constraint_auth_status_pk; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.client_session_auth_status
    ADD CONSTRAINT constraint_auth_status_pk PRIMARY KEY (client_session, authenticator);


--
-- Name: user_role_mapping constraint_c; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.user_role_mapping
    ADD CONSTRAINT constraint_c PRIMARY KEY (role_id, user_id);


--
-- Name: composite_role constraint_composite_role; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.composite_role
    ADD CONSTRAINT constraint_composite_role PRIMARY KEY (composite, child_role);


--
-- Name: client_session_prot_mapper constraint_cs_pmp_pk; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.client_session_prot_mapper
    ADD CONSTRAINT constraint_cs_pmp_pk PRIMARY KEY (client_session, protocol_mapper_id);


--
-- Name: identity_provider_config constraint_d; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.identity_provider_config
    ADD CONSTRAINT constraint_d PRIMARY KEY (identity_provider_id, name);


--
-- Name: policy_config constraint_dpc; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.policy_config
    ADD CONSTRAINT constraint_dpc PRIMARY KEY (policy_id, name);


--
-- Name: realm_smtp_config constraint_e; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.realm_smtp_config
    ADD CONSTRAINT constraint_e PRIMARY KEY (realm_id, name);


--
-- Name: credential constraint_f; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.credential
    ADD CONSTRAINT constraint_f PRIMARY KEY (id);


--
-- Name: user_federation_config constraint_f9; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.user_federation_config
    ADD CONSTRAINT constraint_f9 PRIMARY KEY (user_federation_provider_id, name);


--
-- Name: resource_server_perm_ticket constraint_fapmt; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.resource_server_perm_ticket
    ADD CONSTRAINT constraint_fapmt PRIMARY KEY (id);


--
-- Name: resource_server_resource constraint_farsr; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.resource_server_resource
    ADD CONSTRAINT constraint_farsr PRIMARY KEY (id);


--
-- Name: resource_server_policy constraint_farsrp; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.resource_server_policy
    ADD CONSTRAINT constraint_farsrp PRIMARY KEY (id);


--
-- Name: associated_policy constraint_farsrpap; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.associated_policy
    ADD CONSTRAINT constraint_farsrpap PRIMARY KEY (policy_id, associated_policy_id);


--
-- Name: resource_policy constraint_farsrpp; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.resource_policy
    ADD CONSTRAINT constraint_farsrpp PRIMARY KEY (resource_id, policy_id);


--
-- Name: resource_server_scope constraint_farsrs; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.resource_server_scope
    ADD CONSTRAINT constraint_farsrs PRIMARY KEY (id);


--
-- Name: resource_scope constraint_farsrsp; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.resource_scope
    ADD CONSTRAINT constraint_farsrsp PRIMARY KEY (resource_id, scope_id);


--
-- Name: scope_policy constraint_farsrsps; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.scope_policy
    ADD CONSTRAINT constraint_farsrsps PRIMARY KEY (scope_id, policy_id);


--
-- Name: user_entity constraint_fb; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.user_entity
    ADD CONSTRAINT constraint_fb PRIMARY KEY (id);


--
-- Name: user_federation_mapper_config constraint_fedmapper_cfg_pm; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.user_federation_mapper_config
    ADD CONSTRAINT constraint_fedmapper_cfg_pm PRIMARY KEY (user_federation_mapper_id, name);


--
-- Name: user_federation_mapper constraint_fedmapperpm; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.user_federation_mapper
    ADD CONSTRAINT constraint_fedmapperpm PRIMARY KEY (id);


--
-- Name: fed_user_consent_cl_scope constraint_fgrntcsnt_clsc_pm; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.fed_user_consent_cl_scope
    ADD CONSTRAINT constraint_fgrntcsnt_clsc_pm PRIMARY KEY (user_consent_id, scope_id);


--
-- Name: user_consent_client_scope constraint_grntcsnt_clsc_pm; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.user_consent_client_scope
    ADD CONSTRAINT constraint_grntcsnt_clsc_pm PRIMARY KEY (user_consent_id, scope_id);


--
-- Name: user_consent constraint_grntcsnt_pm; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.user_consent
    ADD CONSTRAINT constraint_grntcsnt_pm PRIMARY KEY (id);


--
-- Name: keycloak_group constraint_group; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.keycloak_group
    ADD CONSTRAINT constraint_group PRIMARY KEY (id);


--
-- Name: group_attribute constraint_group_attribute_pk; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.group_attribute
    ADD CONSTRAINT constraint_group_attribute_pk PRIMARY KEY (id);


--
-- Name: group_role_mapping constraint_group_role; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.group_role_mapping
    ADD CONSTRAINT constraint_group_role PRIMARY KEY (role_id, group_id);


--
-- Name: identity_provider_mapper constraint_idpm; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.identity_provider_mapper
    ADD CONSTRAINT constraint_idpm PRIMARY KEY (id);


--
-- Name: idp_mapper_config constraint_idpmconfig; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.idp_mapper_config
    ADD CONSTRAINT constraint_idpmconfig PRIMARY KEY (idp_mapper_id, name);


--
-- Name: migration_model constraint_migmod; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.migration_model
    ADD CONSTRAINT constraint_migmod PRIMARY KEY (id);


--
-- Name: offline_client_session constraint_offl_cl_ses_pk3; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.offline_client_session
    ADD CONSTRAINT constraint_offl_cl_ses_pk3 PRIMARY KEY (user_session_id, client_id, client_storage_provider, external_client_id, offline_flag);


--
-- Name: offline_user_session constraint_offl_us_ses_pk2; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.offline_user_session
    ADD CONSTRAINT constraint_offl_us_ses_pk2 PRIMARY KEY (user_session_id, offline_flag);


--
-- Name: protocol_mapper constraint_pcm; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.protocol_mapper
    ADD CONSTRAINT constraint_pcm PRIMARY KEY (id);


--
-- Name: protocol_mapper_config constraint_pmconfig; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.protocol_mapper_config
    ADD CONSTRAINT constraint_pmconfig PRIMARY KEY (protocol_mapper_id, name);


--
-- Name: realm_default_roles constraint_realm_default_roles; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.realm_default_roles
    ADD CONSTRAINT constraint_realm_default_roles PRIMARY KEY (realm_id, role_id);


--
-- Name: redirect_uris constraint_redirect_uris; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.redirect_uris
    ADD CONSTRAINT constraint_redirect_uris PRIMARY KEY (client_id, value);


--
-- Name: required_action_config constraint_req_act_cfg_pk; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.required_action_config
    ADD CONSTRAINT constraint_req_act_cfg_pk PRIMARY KEY (required_action_id, name);


--
-- Name: required_action_provider constraint_req_act_prv_pk; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.required_action_provider
    ADD CONSTRAINT constraint_req_act_prv_pk PRIMARY KEY (id);


--
-- Name: user_required_action constraint_required_action; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.user_required_action
    ADD CONSTRAINT constraint_required_action PRIMARY KEY (required_action, user_id);


--
-- Name: resource_uris constraint_resour_uris_pk; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.resource_uris
    ADD CONSTRAINT constraint_resour_uris_pk PRIMARY KEY (resource_id, value);


--
-- Name: role_attribute constraint_role_attribute_pk; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.role_attribute
    ADD CONSTRAINT constraint_role_attribute_pk PRIMARY KEY (id);


--
-- Name: user_attribute constraint_user_attribute_pk; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.user_attribute
    ADD CONSTRAINT constraint_user_attribute_pk PRIMARY KEY (id);


--
-- Name: user_group_membership constraint_user_group; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.user_group_membership
    ADD CONSTRAINT constraint_user_group PRIMARY KEY (group_id, user_id);


--
-- Name: user_session_note constraint_usn_pk; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.user_session_note
    ADD CONSTRAINT constraint_usn_pk PRIMARY KEY (user_session, name);


--
-- Name: web_origins constraint_web_origins; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.web_origins
    ADD CONSTRAINT constraint_web_origins PRIMARY KEY (client_id, value);


--
-- Name: client_scope_attributes pk_cl_tmpl_attr; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.client_scope_attributes
    ADD CONSTRAINT pk_cl_tmpl_attr PRIMARY KEY (scope_id, name);


--
-- Name: client_scope pk_cli_template; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.client_scope
    ADD CONSTRAINT pk_cli_template PRIMARY KEY (id);


--
-- Name: databasechangeloglock pk_databasechangeloglock; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.databasechangeloglock
    ADD CONSTRAINT pk_databasechangeloglock PRIMARY KEY (id);


--
-- Name: resource_server pk_resource_server; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.resource_server
    ADD CONSTRAINT pk_resource_server PRIMARY KEY (id);


--
-- Name: client_scope_role_mapping pk_template_scope; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.client_scope_role_mapping
    ADD CONSTRAINT pk_template_scope PRIMARY KEY (scope_id, role_id);


--
-- Name: default_client_scope r_def_cli_scope_bind; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.default_client_scope
    ADD CONSTRAINT r_def_cli_scope_bind PRIMARY KEY (realm_id, scope_id);


--
-- Name: resource_attribute res_attr_pk; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.resource_attribute
    ADD CONSTRAINT res_attr_pk PRIMARY KEY (id);


--
-- Name: keycloak_group sibling_names; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.keycloak_group
    ADD CONSTRAINT sibling_names UNIQUE (realm_id, parent_group, name);


--
-- Name: identity_provider uk_2daelwnibji49avxsrtuf6xj33; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.identity_provider
    ADD CONSTRAINT uk_2daelwnibji49avxsrtuf6xj33 UNIQUE (provider_alias, realm_id);


--
-- Name: client_default_roles uk_8aelwnibji49avxsrtuf6xjow; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.client_default_roles
    ADD CONSTRAINT uk_8aelwnibji49avxsrtuf6xjow UNIQUE (role_id);


--
-- Name: client uk_b71cjlbenv945rb6gcon438at; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.client
    ADD CONSTRAINT uk_b71cjlbenv945rb6gcon438at UNIQUE (realm_id, client_id);


--
-- Name: client_scope uk_cli_scope; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.client_scope
    ADD CONSTRAINT uk_cli_scope UNIQUE (realm_id, name);


--
-- Name: user_entity uk_dykn684sl8up1crfei6eckhd7; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.user_entity
    ADD CONSTRAINT uk_dykn684sl8up1crfei6eckhd7 UNIQUE (realm_id, email_constraint);


--
-- Name: resource_server_resource uk_frsr6t700s9v50bu18ws5ha6; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.resource_server_resource
    ADD CONSTRAINT uk_frsr6t700s9v50bu18ws5ha6 UNIQUE (name, owner, resource_server_id);


--
-- Name: resource_server_perm_ticket uk_frsr6t700s9v50bu18ws5pmt; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.resource_server_perm_ticket
    ADD CONSTRAINT uk_frsr6t700s9v50bu18ws5pmt UNIQUE (owner, requester, resource_server_id, resource_id, scope_id);


--
-- Name: resource_server_policy uk_frsrpt700s9v50bu18ws5ha6; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.resource_server_policy
    ADD CONSTRAINT uk_frsrpt700s9v50bu18ws5ha6 UNIQUE (name, resource_server_id);


--
-- Name: resource_server_scope uk_frsrst700s9v50bu18ws5ha6; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.resource_server_scope
    ADD CONSTRAINT uk_frsrst700s9v50bu18ws5ha6 UNIQUE (name, resource_server_id);


--
-- Name: realm_default_roles uk_h4wpd7w4hsoolni3h0sw7btje; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.realm_default_roles
    ADD CONSTRAINT uk_h4wpd7w4hsoolni3h0sw7btje UNIQUE (role_id);


--
-- Name: user_consent uk_jkuwuvd56ontgsuhogm8uewrt; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.user_consent
    ADD CONSTRAINT uk_jkuwuvd56ontgsuhogm8uewrt UNIQUE (client_id, client_storage_provider, external_client_id, user_id);


--
-- Name: realm uk_orvsdmla56612eaefiq6wl5oi; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.realm
    ADD CONSTRAINT uk_orvsdmla56612eaefiq6wl5oi UNIQUE (name);


--
-- Name: user_entity uk_ru8tt6t700s9v50bu18ws5ha6; Type: CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.user_entity
    ADD CONSTRAINT uk_ru8tt6t700s9v50bu18ws5ha6 UNIQUE (realm_id, username);


--
-- Name: idx_assoc_pol_assoc_pol_id; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_assoc_pol_assoc_pol_id ON public.associated_policy USING btree (associated_policy_id);


--
-- Name: idx_auth_config_realm; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_auth_config_realm ON public.authenticator_config USING btree (realm_id);


--
-- Name: idx_auth_exec_flow; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_auth_exec_flow ON public.authentication_execution USING btree (flow_id);


--
-- Name: idx_auth_exec_realm_flow; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_auth_exec_realm_flow ON public.authentication_execution USING btree (realm_id, flow_id);


--
-- Name: idx_auth_flow_realm; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_auth_flow_realm ON public.authentication_flow USING btree (realm_id);


--
-- Name: idx_cl_clscope; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_cl_clscope ON public.client_scope_client USING btree (scope_id);


--
-- Name: idx_client_def_roles_client; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_client_def_roles_client ON public.client_default_roles USING btree (client_id);


--
-- Name: idx_client_id; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_client_id ON public.client USING btree (client_id);


--
-- Name: idx_client_init_acc_realm; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_client_init_acc_realm ON public.client_initial_access USING btree (realm_id);


--
-- Name: idx_client_session_session; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_client_session_session ON public.client_session USING btree (session_id);


--
-- Name: idx_clscope_attrs; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_clscope_attrs ON public.client_scope_attributes USING btree (scope_id);


--
-- Name: idx_clscope_cl; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_clscope_cl ON public.client_scope_client USING btree (client_id);


--
-- Name: idx_clscope_protmap; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_clscope_protmap ON public.protocol_mapper USING btree (client_scope_id);


--
-- Name: idx_clscope_role; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_clscope_role ON public.client_scope_role_mapping USING btree (scope_id);


--
-- Name: idx_compo_config_compo; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_compo_config_compo ON public.component_config USING btree (component_id);


--
-- Name: idx_component_provider_type; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_component_provider_type ON public.component USING btree (provider_type);


--
-- Name: idx_component_realm; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_component_realm ON public.component USING btree (realm_id);


--
-- Name: idx_composite; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_composite ON public.composite_role USING btree (composite);


--
-- Name: idx_composite_child; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_composite_child ON public.composite_role USING btree (child_role);


--
-- Name: idx_defcls_realm; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_defcls_realm ON public.default_client_scope USING btree (realm_id);


--
-- Name: idx_defcls_scope; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_defcls_scope ON public.default_client_scope USING btree (scope_id);


--
-- Name: idx_event_time; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_event_time ON public.event_entity USING btree (realm_id, event_time);


--
-- Name: idx_fedidentity_feduser; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_fedidentity_feduser ON public.federated_identity USING btree (federated_user_id);


--
-- Name: idx_fedidentity_user; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_fedidentity_user ON public.federated_identity USING btree (user_id);


--
-- Name: idx_fu_attribute; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_fu_attribute ON public.fed_user_attribute USING btree (user_id, realm_id, name);


--
-- Name: idx_fu_cnsnt_ext; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_fu_cnsnt_ext ON public.fed_user_consent USING btree (user_id, client_storage_provider, external_client_id);


--
-- Name: idx_fu_consent; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_fu_consent ON public.fed_user_consent USING btree (user_id, client_id);


--
-- Name: idx_fu_consent_ru; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_fu_consent_ru ON public.fed_user_consent USING btree (realm_id, user_id);


--
-- Name: idx_fu_credential; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_fu_credential ON public.fed_user_credential USING btree (user_id, type);


--
-- Name: idx_fu_credential_ru; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_fu_credential_ru ON public.fed_user_credential USING btree (realm_id, user_id);


--
-- Name: idx_fu_group_membership; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_fu_group_membership ON public.fed_user_group_membership USING btree (user_id, group_id);


--
-- Name: idx_fu_group_membership_ru; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_fu_group_membership_ru ON public.fed_user_group_membership USING btree (realm_id, user_id);


--
-- Name: idx_fu_required_action; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_fu_required_action ON public.fed_user_required_action USING btree (user_id, required_action);


--
-- Name: idx_fu_required_action_ru; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_fu_required_action_ru ON public.fed_user_required_action USING btree (realm_id, user_id);


--
-- Name: idx_fu_role_mapping; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_fu_role_mapping ON public.fed_user_role_mapping USING btree (user_id, role_id);


--
-- Name: idx_fu_role_mapping_ru; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_fu_role_mapping_ru ON public.fed_user_role_mapping USING btree (realm_id, user_id);


--
-- Name: idx_group_attr_group; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_group_attr_group ON public.group_attribute USING btree (group_id);


--
-- Name: idx_group_role_mapp_group; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_group_role_mapp_group ON public.group_role_mapping USING btree (group_id);


--
-- Name: idx_id_prov_mapp_realm; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_id_prov_mapp_realm ON public.identity_provider_mapper USING btree (realm_id);


--
-- Name: idx_ident_prov_realm; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_ident_prov_realm ON public.identity_provider USING btree (realm_id);


--
-- Name: idx_keycloak_role_client; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_keycloak_role_client ON public.keycloak_role USING btree (client);


--
-- Name: idx_keycloak_role_realm; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_keycloak_role_realm ON public.keycloak_role USING btree (realm);


--
-- Name: idx_offline_uss_createdon; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_offline_uss_createdon ON public.offline_user_session USING btree (created_on);


--
-- Name: idx_protocol_mapper_client; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_protocol_mapper_client ON public.protocol_mapper USING btree (client_id);


--
-- Name: idx_realm_attr_realm; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_realm_attr_realm ON public.realm_attribute USING btree (realm_id);


--
-- Name: idx_realm_clscope; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_realm_clscope ON public.client_scope USING btree (realm_id);


--
-- Name: idx_realm_def_grp_realm; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_realm_def_grp_realm ON public.realm_default_groups USING btree (realm_id);


--
-- Name: idx_realm_def_roles_realm; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_realm_def_roles_realm ON public.realm_default_roles USING btree (realm_id);


--
-- Name: idx_realm_evt_list_realm; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_realm_evt_list_realm ON public.realm_events_listeners USING btree (realm_id);


--
-- Name: idx_realm_evt_types_realm; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_realm_evt_types_realm ON public.realm_enabled_event_types USING btree (realm_id);


--
-- Name: idx_realm_master_adm_cli; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_realm_master_adm_cli ON public.realm USING btree (master_admin_client);


--
-- Name: idx_realm_supp_local_realm; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_realm_supp_local_realm ON public.realm_supported_locales USING btree (realm_id);


--
-- Name: idx_redir_uri_client; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_redir_uri_client ON public.redirect_uris USING btree (client_id);


--
-- Name: idx_req_act_prov_realm; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_req_act_prov_realm ON public.required_action_provider USING btree (realm_id);


--
-- Name: idx_res_policy_policy; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_res_policy_policy ON public.resource_policy USING btree (policy_id);


--
-- Name: idx_res_scope_scope; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_res_scope_scope ON public.resource_scope USING btree (scope_id);


--
-- Name: idx_res_serv_pol_res_serv; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_res_serv_pol_res_serv ON public.resource_server_policy USING btree (resource_server_id);


--
-- Name: idx_res_srv_res_res_srv; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_res_srv_res_res_srv ON public.resource_server_resource USING btree (resource_server_id);


--
-- Name: idx_res_srv_scope_res_srv; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_res_srv_scope_res_srv ON public.resource_server_scope USING btree (resource_server_id);


--
-- Name: idx_role_attribute; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_role_attribute ON public.role_attribute USING btree (role_id);


--
-- Name: idx_role_clscope; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_role_clscope ON public.client_scope_role_mapping USING btree (role_id);


--
-- Name: idx_scope_mapping_role; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_scope_mapping_role ON public.scope_mapping USING btree (role_id);


--
-- Name: idx_scope_policy_policy; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_scope_policy_policy ON public.scope_policy USING btree (policy_id);


--
-- Name: idx_update_time; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_update_time ON public.migration_model USING btree (update_time);


--
-- Name: idx_us_sess_id_on_cl_sess; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_us_sess_id_on_cl_sess ON public.offline_client_session USING btree (user_session_id);


--
-- Name: idx_usconsent_clscope; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_usconsent_clscope ON public.user_consent_client_scope USING btree (user_consent_id);


--
-- Name: idx_user_attribute; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_user_attribute ON public.user_attribute USING btree (user_id);


--
-- Name: idx_user_consent; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_user_consent ON public.user_consent USING btree (user_id);


--
-- Name: idx_user_credential; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_user_credential ON public.credential USING btree (user_id);


--
-- Name: idx_user_email; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_user_email ON public.user_entity USING btree (email);


--
-- Name: idx_user_group_mapping; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_user_group_mapping ON public.user_group_membership USING btree (user_id);


--
-- Name: idx_user_reqactions; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_user_reqactions ON public.user_required_action USING btree (user_id);


--
-- Name: idx_user_role_mapping; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_user_role_mapping ON public.user_role_mapping USING btree (user_id);


--
-- Name: idx_usr_fed_map_fed_prv; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_usr_fed_map_fed_prv ON public.user_federation_mapper USING btree (federation_provider_id);


--
-- Name: idx_usr_fed_map_realm; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_usr_fed_map_realm ON public.user_federation_mapper USING btree (realm_id);


--
-- Name: idx_usr_fed_prv_realm; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_usr_fed_prv_realm ON public.user_federation_provider USING btree (realm_id);


--
-- Name: idx_web_orig_client; Type: INDEX; Schema: public; Owner: keycloak
--

CREATE INDEX idx_web_orig_client ON public.web_origins USING btree (client_id);


--
-- Name: client_session_auth_status auth_status_constraint; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.client_session_auth_status
    ADD CONSTRAINT auth_status_constraint FOREIGN KEY (client_session) REFERENCES public.client_session(id);


--
-- Name: identity_provider fk2b4ebc52ae5c3b34; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.identity_provider
    ADD CONSTRAINT fk2b4ebc52ae5c3b34 FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: client_attributes fk3c47c64beacca966; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.client_attributes
    ADD CONSTRAINT fk3c47c64beacca966 FOREIGN KEY (client_id) REFERENCES public.client(id);


--
-- Name: federated_identity fk404288b92ef007a6; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.federated_identity
    ADD CONSTRAINT fk404288b92ef007a6 FOREIGN KEY (user_id) REFERENCES public.user_entity(id);


--
-- Name: client_node_registrations fk4129723ba992f594; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.client_node_registrations
    ADD CONSTRAINT fk4129723ba992f594 FOREIGN KEY (client_id) REFERENCES public.client(id);


--
-- Name: client_session_note fk5edfb00ff51c2736; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.client_session_note
    ADD CONSTRAINT fk5edfb00ff51c2736 FOREIGN KEY (client_session) REFERENCES public.client_session(id);


--
-- Name: user_session_note fk5edfb00ff51d3472; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.user_session_note
    ADD CONSTRAINT fk5edfb00ff51d3472 FOREIGN KEY (user_session) REFERENCES public.user_session(id);


--
-- Name: client_session_role fk_11b7sgqw18i532811v7o2dv76; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.client_session_role
    ADD CONSTRAINT fk_11b7sgqw18i532811v7o2dv76 FOREIGN KEY (client_session) REFERENCES public.client_session(id);


--
-- Name: redirect_uris fk_1burs8pb4ouj97h5wuppahv9f; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.redirect_uris
    ADD CONSTRAINT fk_1burs8pb4ouj97h5wuppahv9f FOREIGN KEY (client_id) REFERENCES public.client(id);


--
-- Name: user_federation_provider fk_1fj32f6ptolw2qy60cd8n01e8; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.user_federation_provider
    ADD CONSTRAINT fk_1fj32f6ptolw2qy60cd8n01e8 FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: client_session_prot_mapper fk_33a8sgqw18i532811v7o2dk89; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.client_session_prot_mapper
    ADD CONSTRAINT fk_33a8sgqw18i532811v7o2dk89 FOREIGN KEY (client_session) REFERENCES public.client_session(id);


--
-- Name: realm_required_credential fk_5hg65lybevavkqfki3kponh9v; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.realm_required_credential
    ADD CONSTRAINT fk_5hg65lybevavkqfki3kponh9v FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: resource_attribute fk_5hrm2vlf9ql5fu022kqepovbr; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.resource_attribute
    ADD CONSTRAINT fk_5hrm2vlf9ql5fu022kqepovbr FOREIGN KEY (resource_id) REFERENCES public.resource_server_resource(id);


--
-- Name: user_attribute fk_5hrm2vlf9ql5fu043kqepovbr; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.user_attribute
    ADD CONSTRAINT fk_5hrm2vlf9ql5fu043kqepovbr FOREIGN KEY (user_id) REFERENCES public.user_entity(id);


--
-- Name: user_required_action fk_6qj3w1jw9cvafhe19bwsiuvmd; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.user_required_action
    ADD CONSTRAINT fk_6qj3w1jw9cvafhe19bwsiuvmd FOREIGN KEY (user_id) REFERENCES public.user_entity(id);


--
-- Name: keycloak_role fk_6vyqfe4cn4wlq8r6kt5vdsj5c; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.keycloak_role
    ADD CONSTRAINT fk_6vyqfe4cn4wlq8r6kt5vdsj5c FOREIGN KEY (realm) REFERENCES public.realm(id);


--
-- Name: realm_smtp_config fk_70ej8xdxgxd0b9hh6180irr0o; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.realm_smtp_config
    ADD CONSTRAINT fk_70ej8xdxgxd0b9hh6180irr0o FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: client_default_roles fk_8aelwnibji49avxsrtuf6xjow; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.client_default_roles
    ADD CONSTRAINT fk_8aelwnibji49avxsrtuf6xjow FOREIGN KEY (role_id) REFERENCES public.keycloak_role(id);


--
-- Name: realm_attribute fk_8shxd6l3e9atqukacxgpffptw; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.realm_attribute
    ADD CONSTRAINT fk_8shxd6l3e9atqukacxgpffptw FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: composite_role fk_a63wvekftu8jo1pnj81e7mce2; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.composite_role
    ADD CONSTRAINT fk_a63wvekftu8jo1pnj81e7mce2 FOREIGN KEY (composite) REFERENCES public.keycloak_role(id);


--
-- Name: authentication_execution fk_auth_exec_flow; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.authentication_execution
    ADD CONSTRAINT fk_auth_exec_flow FOREIGN KEY (flow_id) REFERENCES public.authentication_flow(id);


--
-- Name: authentication_execution fk_auth_exec_realm; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.authentication_execution
    ADD CONSTRAINT fk_auth_exec_realm FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: authentication_flow fk_auth_flow_realm; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.authentication_flow
    ADD CONSTRAINT fk_auth_flow_realm FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: authenticator_config fk_auth_realm; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.authenticator_config
    ADD CONSTRAINT fk_auth_realm FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: client_session fk_b4ao2vcvat6ukau74wbwtfqo1; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.client_session
    ADD CONSTRAINT fk_b4ao2vcvat6ukau74wbwtfqo1 FOREIGN KEY (session_id) REFERENCES public.user_session(id);


--
-- Name: user_role_mapping fk_c4fqv34p1mbylloxang7b1q3l; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.user_role_mapping
    ADD CONSTRAINT fk_c4fqv34p1mbylloxang7b1q3l FOREIGN KEY (user_id) REFERENCES public.user_entity(id);


--
-- Name: client_scope_client fk_c_cli_scope_client; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.client_scope_client
    ADD CONSTRAINT fk_c_cli_scope_client FOREIGN KEY (client_id) REFERENCES public.client(id);


--
-- Name: client_scope_client fk_c_cli_scope_scope; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.client_scope_client
    ADD CONSTRAINT fk_c_cli_scope_scope FOREIGN KEY (scope_id) REFERENCES public.client_scope(id);


--
-- Name: client_scope_attributes fk_cl_scope_attr_scope; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.client_scope_attributes
    ADD CONSTRAINT fk_cl_scope_attr_scope FOREIGN KEY (scope_id) REFERENCES public.client_scope(id);


--
-- Name: client_scope_role_mapping fk_cl_scope_rm_role; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.client_scope_role_mapping
    ADD CONSTRAINT fk_cl_scope_rm_role FOREIGN KEY (role_id) REFERENCES public.keycloak_role(id);


--
-- Name: client_scope_role_mapping fk_cl_scope_rm_scope; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.client_scope_role_mapping
    ADD CONSTRAINT fk_cl_scope_rm_scope FOREIGN KEY (scope_id) REFERENCES public.client_scope(id);


--
-- Name: client_user_session_note fk_cl_usr_ses_note; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.client_user_session_note
    ADD CONSTRAINT fk_cl_usr_ses_note FOREIGN KEY (client_session) REFERENCES public.client_session(id);


--
-- Name: protocol_mapper fk_cli_scope_mapper; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.protocol_mapper
    ADD CONSTRAINT fk_cli_scope_mapper FOREIGN KEY (client_scope_id) REFERENCES public.client_scope(id);


--
-- Name: client_initial_access fk_client_init_acc_realm; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.client_initial_access
    ADD CONSTRAINT fk_client_init_acc_realm FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: component_config fk_component_config; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.component_config
    ADD CONSTRAINT fk_component_config FOREIGN KEY (component_id) REFERENCES public.component(id);


--
-- Name: component fk_component_realm; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.component
    ADD CONSTRAINT fk_component_realm FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: realm_default_groups fk_def_groups_group; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.realm_default_groups
    ADD CONSTRAINT fk_def_groups_group FOREIGN KEY (group_id) REFERENCES public.keycloak_group(id);


--
-- Name: realm_default_groups fk_def_groups_realm; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.realm_default_groups
    ADD CONSTRAINT fk_def_groups_realm FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: realm_default_roles fk_evudb1ppw84oxfax2drs03icc; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.realm_default_roles
    ADD CONSTRAINT fk_evudb1ppw84oxfax2drs03icc FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: user_federation_mapper_config fk_fedmapper_cfg; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.user_federation_mapper_config
    ADD CONSTRAINT fk_fedmapper_cfg FOREIGN KEY (user_federation_mapper_id) REFERENCES public.user_federation_mapper(id);


--
-- Name: user_federation_mapper fk_fedmapperpm_fedprv; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.user_federation_mapper
    ADD CONSTRAINT fk_fedmapperpm_fedprv FOREIGN KEY (federation_provider_id) REFERENCES public.user_federation_provider(id);


--
-- Name: user_federation_mapper fk_fedmapperpm_realm; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.user_federation_mapper
    ADD CONSTRAINT fk_fedmapperpm_realm FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: associated_policy fk_frsr5s213xcx4wnkog82ssrfy; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.associated_policy
    ADD CONSTRAINT fk_frsr5s213xcx4wnkog82ssrfy FOREIGN KEY (associated_policy_id) REFERENCES public.resource_server_policy(id);


--
-- Name: scope_policy fk_frsrasp13xcx4wnkog82ssrfy; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.scope_policy
    ADD CONSTRAINT fk_frsrasp13xcx4wnkog82ssrfy FOREIGN KEY (policy_id) REFERENCES public.resource_server_policy(id);


--
-- Name: resource_server_perm_ticket fk_frsrho213xcx4wnkog82sspmt; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.resource_server_perm_ticket
    ADD CONSTRAINT fk_frsrho213xcx4wnkog82sspmt FOREIGN KEY (resource_server_id) REFERENCES public.resource_server(id);


--
-- Name: resource_server_resource fk_frsrho213xcx4wnkog82ssrfy; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.resource_server_resource
    ADD CONSTRAINT fk_frsrho213xcx4wnkog82ssrfy FOREIGN KEY (resource_server_id) REFERENCES public.resource_server(id);


--
-- Name: resource_server_perm_ticket fk_frsrho213xcx4wnkog83sspmt; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.resource_server_perm_ticket
    ADD CONSTRAINT fk_frsrho213xcx4wnkog83sspmt FOREIGN KEY (resource_id) REFERENCES public.resource_server_resource(id);


--
-- Name: resource_server_perm_ticket fk_frsrho213xcx4wnkog84sspmt; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.resource_server_perm_ticket
    ADD CONSTRAINT fk_frsrho213xcx4wnkog84sspmt FOREIGN KEY (scope_id) REFERENCES public.resource_server_scope(id);


--
-- Name: associated_policy fk_frsrpas14xcx4wnkog82ssrfy; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.associated_policy
    ADD CONSTRAINT fk_frsrpas14xcx4wnkog82ssrfy FOREIGN KEY (policy_id) REFERENCES public.resource_server_policy(id);


--
-- Name: scope_policy fk_frsrpass3xcx4wnkog82ssrfy; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.scope_policy
    ADD CONSTRAINT fk_frsrpass3xcx4wnkog82ssrfy FOREIGN KEY (scope_id) REFERENCES public.resource_server_scope(id);


--
-- Name: resource_server_perm_ticket fk_frsrpo2128cx4wnkog82ssrfy; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.resource_server_perm_ticket
    ADD CONSTRAINT fk_frsrpo2128cx4wnkog82ssrfy FOREIGN KEY (policy_id) REFERENCES public.resource_server_policy(id);


--
-- Name: resource_server_policy fk_frsrpo213xcx4wnkog82ssrfy; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.resource_server_policy
    ADD CONSTRAINT fk_frsrpo213xcx4wnkog82ssrfy FOREIGN KEY (resource_server_id) REFERENCES public.resource_server(id);


--
-- Name: resource_scope fk_frsrpos13xcx4wnkog82ssrfy; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.resource_scope
    ADD CONSTRAINT fk_frsrpos13xcx4wnkog82ssrfy FOREIGN KEY (resource_id) REFERENCES public.resource_server_resource(id);


--
-- Name: resource_policy fk_frsrpos53xcx4wnkog82ssrfy; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.resource_policy
    ADD CONSTRAINT fk_frsrpos53xcx4wnkog82ssrfy FOREIGN KEY (resource_id) REFERENCES public.resource_server_resource(id);


--
-- Name: resource_policy fk_frsrpp213xcx4wnkog82ssrfy; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.resource_policy
    ADD CONSTRAINT fk_frsrpp213xcx4wnkog82ssrfy FOREIGN KEY (policy_id) REFERENCES public.resource_server_policy(id);


--
-- Name: resource_scope fk_frsrps213xcx4wnkog82ssrfy; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.resource_scope
    ADD CONSTRAINT fk_frsrps213xcx4wnkog82ssrfy FOREIGN KEY (scope_id) REFERENCES public.resource_server_scope(id);


--
-- Name: resource_server_scope fk_frsrso213xcx4wnkog82ssrfy; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.resource_server_scope
    ADD CONSTRAINT fk_frsrso213xcx4wnkog82ssrfy FOREIGN KEY (resource_server_id) REFERENCES public.resource_server(id);


--
-- Name: composite_role fk_gr7thllb9lu8q4vqa4524jjy8; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.composite_role
    ADD CONSTRAINT fk_gr7thllb9lu8q4vqa4524jjy8 FOREIGN KEY (child_role) REFERENCES public.keycloak_role(id);


--
-- Name: user_consent_client_scope fk_grntcsnt_clsc_usc; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.user_consent_client_scope
    ADD CONSTRAINT fk_grntcsnt_clsc_usc FOREIGN KEY (user_consent_id) REFERENCES public.user_consent(id);


--
-- Name: user_consent fk_grntcsnt_user; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.user_consent
    ADD CONSTRAINT fk_grntcsnt_user FOREIGN KEY (user_id) REFERENCES public.user_entity(id);


--
-- Name: group_attribute fk_group_attribute_group; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.group_attribute
    ADD CONSTRAINT fk_group_attribute_group FOREIGN KEY (group_id) REFERENCES public.keycloak_group(id);


--
-- Name: keycloak_group fk_group_realm; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.keycloak_group
    ADD CONSTRAINT fk_group_realm FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: group_role_mapping fk_group_role_group; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.group_role_mapping
    ADD CONSTRAINT fk_group_role_group FOREIGN KEY (group_id) REFERENCES public.keycloak_group(id);


--
-- Name: group_role_mapping fk_group_role_role; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.group_role_mapping
    ADD CONSTRAINT fk_group_role_role FOREIGN KEY (role_id) REFERENCES public.keycloak_role(id);


--
-- Name: realm_default_roles fk_h4wpd7w4hsoolni3h0sw7btje; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.realm_default_roles
    ADD CONSTRAINT fk_h4wpd7w4hsoolni3h0sw7btje FOREIGN KEY (role_id) REFERENCES public.keycloak_role(id);


--
-- Name: realm_enabled_event_types fk_h846o4h0w8epx5nwedrf5y69j; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.realm_enabled_event_types
    ADD CONSTRAINT fk_h846o4h0w8epx5nwedrf5y69j FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: realm_events_listeners fk_h846o4h0w8epx5nxev9f5y69j; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.realm_events_listeners
    ADD CONSTRAINT fk_h846o4h0w8epx5nxev9f5y69j FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: identity_provider_mapper fk_idpm_realm; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.identity_provider_mapper
    ADD CONSTRAINT fk_idpm_realm FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: idp_mapper_config fk_idpmconfig; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.idp_mapper_config
    ADD CONSTRAINT fk_idpmconfig FOREIGN KEY (idp_mapper_id) REFERENCES public.identity_provider_mapper(id);


--
-- Name: web_origins fk_lojpho213xcx4wnkog82ssrfy; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.web_origins
    ADD CONSTRAINT fk_lojpho213xcx4wnkog82ssrfy FOREIGN KEY (client_id) REFERENCES public.client(id);


--
-- Name: client_default_roles fk_nuilts7klwqw2h8m2b5joytky; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.client_default_roles
    ADD CONSTRAINT fk_nuilts7klwqw2h8m2b5joytky FOREIGN KEY (client_id) REFERENCES public.client(id);


--
-- Name: scope_mapping fk_ouse064plmlr732lxjcn1q5f1; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.scope_mapping
    ADD CONSTRAINT fk_ouse064plmlr732lxjcn1q5f1 FOREIGN KEY (client_id) REFERENCES public.client(id);


--
-- Name: scope_mapping fk_p3rh9grku11kqfrs4fltt7rnq; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.scope_mapping
    ADD CONSTRAINT fk_p3rh9grku11kqfrs4fltt7rnq FOREIGN KEY (role_id) REFERENCES public.keycloak_role(id);


--
-- Name: client fk_p56ctinxxb9gsk57fo49f9tac; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.client
    ADD CONSTRAINT fk_p56ctinxxb9gsk57fo49f9tac FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: protocol_mapper fk_pcm_realm; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.protocol_mapper
    ADD CONSTRAINT fk_pcm_realm FOREIGN KEY (client_id) REFERENCES public.client(id);


--
-- Name: credential fk_pfyr0glasqyl0dei3kl69r6v0; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.credential
    ADD CONSTRAINT fk_pfyr0glasqyl0dei3kl69r6v0 FOREIGN KEY (user_id) REFERENCES public.user_entity(id);


--
-- Name: protocol_mapper_config fk_pmconfig; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.protocol_mapper_config
    ADD CONSTRAINT fk_pmconfig FOREIGN KEY (protocol_mapper_id) REFERENCES public.protocol_mapper(id);


--
-- Name: default_client_scope fk_r_def_cli_scope_realm; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.default_client_scope
    ADD CONSTRAINT fk_r_def_cli_scope_realm FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: default_client_scope fk_r_def_cli_scope_scope; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.default_client_scope
    ADD CONSTRAINT fk_r_def_cli_scope_scope FOREIGN KEY (scope_id) REFERENCES public.client_scope(id);


--
-- Name: client_scope fk_realm_cli_scope; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.client_scope
    ADD CONSTRAINT fk_realm_cli_scope FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: required_action_provider fk_req_act_realm; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.required_action_provider
    ADD CONSTRAINT fk_req_act_realm FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: resource_uris fk_resource_server_uris; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.resource_uris
    ADD CONSTRAINT fk_resource_server_uris FOREIGN KEY (resource_id) REFERENCES public.resource_server_resource(id);


--
-- Name: role_attribute fk_role_attribute_id; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.role_attribute
    ADD CONSTRAINT fk_role_attribute_id FOREIGN KEY (role_id) REFERENCES public.keycloak_role(id);


--
-- Name: realm_supported_locales fk_supported_locales_realm; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.realm_supported_locales
    ADD CONSTRAINT fk_supported_locales_realm FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: user_federation_config fk_t13hpu1j94r2ebpekr39x5eu5; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.user_federation_config
    ADD CONSTRAINT fk_t13hpu1j94r2ebpekr39x5eu5 FOREIGN KEY (user_federation_provider_id) REFERENCES public.user_federation_provider(id);


--
-- Name: user_group_membership fk_user_group_user; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.user_group_membership
    ADD CONSTRAINT fk_user_group_user FOREIGN KEY (user_id) REFERENCES public.user_entity(id);


--
-- Name: policy_config fkdc34197cf864c4e43; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.policy_config
    ADD CONSTRAINT fkdc34197cf864c4e43 FOREIGN KEY (policy_id) REFERENCES public.resource_server_policy(id);


--
-- Name: identity_provider_config fkdc4897cf864c4e43; Type: FK CONSTRAINT; Schema: public; Owner: keycloak
--

ALTER TABLE ONLY public.identity_provider_config
    ADD CONSTRAINT fkdc4897cf864c4e43 FOREIGN KEY (identity_provider_id) REFERENCES public.identity_provider(internal_id);


--
-- PostgreSQL database dump complete
--

