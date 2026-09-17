SET session_replication_role = replica;

--
-- PostgreSQL database dump
--

-- \restrict 8S2cBBL5WX58eiK1I0hBakqdkDv5f5LglrcqIgUFrWEBhxdIlSp6FKAunVOHgfG

-- Dumped from database version 17.6
-- Dumped by pg_dump version 17.6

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

--
-- Data for Name: audit_log_entries; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."audit_log_entries" ("instance_id", "id", "payload", "created_at", "ip_address") FROM stdin;
\.


--
-- Data for Name: custom_oauth_providers; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."custom_oauth_providers" ("id", "provider_type", "identifier", "name", "client_id", "client_secret", "acceptable_client_ids", "scopes", "pkce_enabled", "attribute_mapping", "authorization_params", "enabled", "email_optional", "issuer", "discovery_url", "skip_nonce_check", "cached_discovery", "discovery_cached_at", "authorization_url", "token_url", "userinfo_url", "jwks_uri", "created_at", "updated_at", "custom_claims_allowlist") FROM stdin;
\.


--
-- Data for Name: flow_state; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."flow_state" ("id", "user_id", "auth_code", "code_challenge_method", "code_challenge", "provider_type", "provider_access_token", "provider_refresh_token", "created_at", "updated_at", "authentication_method", "auth_code_issued_at", "invite_token", "referrer", "oauth_client_state_id", "linking_target_id", "email_optional") FROM stdin;
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."users" ("instance_id", "id", "aud", "role", "email", "encrypted_password", "email_confirmed_at", "invited_at", "confirmation_token", "confirmation_sent_at", "recovery_token", "recovery_sent_at", "email_change_token_new", "email_change", "email_change_sent_at", "last_sign_in_at", "raw_app_meta_data", "raw_user_meta_data", "is_super_admin", "created_at", "updated_at", "phone", "phone_confirmed_at", "phone_change", "phone_change_token", "phone_change_sent_at", "email_change_token_current", "email_change_confirm_status", "banned_until", "reauthentication_token", "reauthentication_sent_at", "is_sso_user", "deleted_at", "is_anonymous") FROM stdin;
00000000-0000-0000-0000-000000000000	8552c3b8-8fe3-4b2e-8151-e7aa2f86debc	authenticated	authenticated	phone.sync.heydarloo@gmail.com	$2a$10$c/x9ydgL54iDG1sF3vFFreHmJmnrVZZpbWqj16QFvx3XATYPY7z7m	2026-09-15 04:54:34.441687+00	\N		\N		\N			\N	2026-09-15 04:57:35.324102+00	{"provider": "email", "providers": ["email"]}	{"email_verified": true}	\N	2026-09-15 04:54:34.422059+00	2026-09-15 04:57:35.346367+00	\N	\N			\N		0	\N		\N	f	\N	f
\.


--
-- Data for Name: identities; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."identities" ("provider_id", "user_id", "identity_data", "provider", "last_sign_in_at", "created_at", "updated_at", "id") FROM stdin;
8552c3b8-8fe3-4b2e-8151-e7aa2f86debc	8552c3b8-8fe3-4b2e-8151-e7aa2f86debc	{"sub": "8552c3b8-8fe3-4b2e-8151-e7aa2f86debc", "email": "phone.sync.heydarloo@gmail.com", "email_verified": false, "phone_verified": false}	email	2026-09-15 04:54:34.435728+00	2026-09-15 04:54:34.435808+00	2026-09-15 04:54:34.435808+00	0563e9e4-7e68-4d1a-a01a-3c94b30d0ec3
\.


--
-- Data for Name: instances; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."instances" ("id", "uuid", "raw_base_config", "created_at", "updated_at") FROM stdin;
\.


--
-- Data for Name: oauth_clients; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."oauth_clients" ("id", "client_secret_hash", "registration_type", "redirect_uris", "grant_types", "client_name", "client_uri", "logo_uri", "created_at", "updated_at", "deleted_at", "client_type", "token_endpoint_auth_method") FROM stdin;
\.


--
-- Data for Name: sessions; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."sessions" ("id", "user_id", "created_at", "updated_at", "factor_id", "aal", "not_after", "refreshed_at", "user_agent", "ip", "tag", "oauth_client_id", "refresh_token_hmac_key", "refresh_token_counter", "scopes") FROM stdin;
45989312-21be-4828-8c99-413e7505f119	8552c3b8-8fe3-4b2e-8151-e7aa2f86debc	2026-09-15 04:57:35.325142+00	2026-09-15 04:57:35.325142+00	\N	aal1	\N	\N	Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36	5.112.132.133	\N	\N	\N	\N	\N
\.


--
-- Data for Name: mfa_amr_claims; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."mfa_amr_claims" ("session_id", "created_at", "updated_at", "authentication_method", "id") FROM stdin;
45989312-21be-4828-8c99-413e7505f119	2026-09-15 04:57:35.347314+00	2026-09-15 04:57:35.347314+00	password	7940bb11-e01f-454c-9b5f-f67351972dd9
\.


--
-- Data for Name: mfa_factors; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."mfa_factors" ("id", "user_id", "friendly_name", "factor_type", "status", "created_at", "updated_at", "secret", "phone", "last_challenged_at", "web_authn_credential", "web_authn_aaguid", "last_webauthn_challenge_data") FROM stdin;
\.


--
-- Data for Name: mfa_challenges; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."mfa_challenges" ("id", "factor_id", "created_at", "verified_at", "ip_address", "otp_code", "web_authn_session_data") FROM stdin;
\.


--
-- Data for Name: mfa_recovery_code_sets; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."mfa_recovery_code_sets" ("id", "user_id", "mfa_factor_id", "failed_verification_count", "verification_locked_until", "created_at", "updated_at") FROM stdin;
\.


--
-- Data for Name: mfa_recovery_codes; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."mfa_recovery_codes" ("id", "mfa_recovery_code_set_id", "code_hash", "consumed_at", "created_at") FROM stdin;
\.


--
-- Data for Name: oauth_authorizations; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."oauth_authorizations" ("id", "authorization_id", "client_id", "user_id", "redirect_uri", "scope", "state", "resource", "code_challenge", "code_challenge_method", "response_type", "status", "authorization_code", "created_at", "expires_at", "approved_at", "nonce") FROM stdin;
\.


--
-- Data for Name: oauth_client_states; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."oauth_client_states" ("id", "provider_type", "code_verifier", "created_at") FROM stdin;
\.


--
-- Data for Name: oauth_consents; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."oauth_consents" ("id", "user_id", "client_id", "scopes", "granted_at", "revoked_at") FROM stdin;
\.


--
-- Data for Name: one_time_tokens; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."one_time_tokens" ("id", "user_id", "token_type", "token_hash", "relates_to", "created_at", "updated_at", "expires_at") FROM stdin;
\.


--
-- Data for Name: refresh_tokens; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."refresh_tokens" ("instance_id", "id", "token", "user_id", "revoked", "created_at", "updated_at", "parent", "session_id") FROM stdin;
00000000-0000-0000-0000-000000000000	1	v2m5c6lwnz5c	8552c3b8-8fe3-4b2e-8151-e7aa2f86debc	f	2026-09-15 04:57:35.335384+00	2026-09-15 04:57:35.335384+00	\N	45989312-21be-4828-8c99-413e7505f119
\.


--
-- Data for Name: sso_providers; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."sso_providers" ("id", "resource_id", "created_at", "updated_at", "disabled") FROM stdin;
\.


--
-- Data for Name: saml_providers; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."saml_providers" ("id", "sso_provider_id", "entity_id", "metadata_xml", "metadata_url", "attribute_mapping", "created_at", "updated_at", "name_id_format") FROM stdin;
\.


--
-- Data for Name: saml_relay_states; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."saml_relay_states" ("id", "sso_provider_id", "request_id", "for_email", "redirect_to", "created_at", "updated_at", "flow_state_id") FROM stdin;
\.


--
-- Data for Name: scim_tokens; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."scim_tokens" ("id", "sso_provider_id", "token_hash", "prefix", "created_at", "expires_at", "revoked_at", "last_used_at") FROM stdin;
\.


--
-- Data for Name: scim_users; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."scim_users" ("id", "sso_provider_id", "user_id", "resource", "created_at", "updated_at", "deleted_at") FROM stdin;
\.


--
-- Data for Name: sso_domains; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."sso_domains" ("id", "sso_provider_id", "domain", "created_at", "updated_at") FROM stdin;
\.


--
-- Data for Name: webauthn_challenges; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."webauthn_challenges" ("id", "user_id", "challenge_type", "session_data", "created_at", "expires_at") FROM stdin;
\.


--
-- Data for Name: webauthn_credentials; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."webauthn_credentials" ("id", "user_id", "credential_id", "public_key", "attestation_type", "aaguid", "sign_count", "transports", "backup_eligible", "backed_up", "friendly_name", "created_at", "updated_at", "last_used_at") FROM stdin;
\.


--
-- Data for Name: profiles; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."profiles" ("id", "user_id", "fullname", "brand_name", "bio", "path_url", "phone", "logo_url", "domain_url", "expire_date", "visit", "change_logo_color", "save_contact", "view_phone_number", "page_type", "fonts", "pass", "created_at") FROM stdin;
9abb01dd-173c-401b-81ea-db90519117c2	8552c3b8-8fe3-4b2e-8151-e7aa2f86debc	miladheydarloo	tmlinks	milad full stack mobile developer	heydarlouam	09013757395		localhost:54756	1405-12-20	1	t	t	t	menu,portfolio,profile,basic,reserve	dm	\N	2026-09-15 04:56:59.292265+00
\.


--
-- Data for Name: api_bucket; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."api_bucket" ("id", "profiles_id", "accesskey", "secretkey", "bucket", "region", "endpoint", "publicurl", "apikeypanel", "bucket_project_name", "created_at") FROM stdin;
\.


--
-- Data for Name: appointments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."appointments" ("id", "profiles_id", "user_fullname", "user_phone", "appointment_date_only", "appointment_time_start", "appointment_time_end", "service_duration", "status", "created_at") FROM stdin;
\.


--
-- Data for Name: bank_cards; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."bank_cards" ("id", "profiles_id", "card_number", "shaba_number", "icon_url", "name_fa", "fullname", "created_at") FROM stdin;
\.


--
-- Data for Name: banners; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."banners" ("id", "profiles_id", "image_url", "is_active", "sort_order", "created_at", "link_url") FROM stdin;
\.


--
-- Data for Name: categories_link; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."categories_link" ("id", "type", "name_fa", "icon_url") FROM stdin;
02b5596f-69f1-404f-86be-6fc2ef99ef35	card	بانک شهر	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/shahr-300-wc.png
03dd384b-c57d-420a-a26b-af529eb06d1d	custom	جیمیل	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/icon_links_gmail.png
0a2432b4-1236-4e9f-9ec1-3461d3275b04	social	فیسبوک	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/facebook.png
0eee4ee7-3ed0-41f6-b733-04f157d5d80f	audio	اسپاتیفای	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/spotyfy.png
16ad6fc1-2c98-4d7c-a2ff-6d56c1a93081	card	بانک کارآفرین	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/kar-300-wc.png
19ea53d4-b122-4370-84b1-8391f10daf62	address	مکان یاب بلد	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/Group%2043.png
1a3f968c-2124-4382-a885-b18bf593fd51	card	بانک قوامین	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/ghbi-300-wc.png
1f9c9222-e7bd-4454-bd38-ac3f6246a61f	card	بانک آینده	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/ba-300-wc.png
22c2f8f3-7f96-470b-84ba-a52aa651dcf1	card	بانک سپه	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/sepah-300-wc.png
27f95e36-7aed-4484-89f8-940d5363fb89	card	بانک پارسیان	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/parsian-300-wc.png
28e856d5-9718-4ee8-90e6-8a0c898d6357	address	مکان یاب گوگل مپ	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/Group%2041.png
29caa3aa-0572-4924-aeb1-7ec1697a97a5	messenger	واتساپ	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/Group%2037.png
2aad0325-c6ac-48da-ba75-042566befe65	card	بانک توسعه صادرات	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/edbi-300-wc.png
2c9e3129-021c-4921-a5a0-073d0857dccf	card	بانک دی	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/day-300-wc.png
3930083b-4795-4e08-85ac-86af6e2f1130	card	بانک مسکن	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/maskan-300-wc.png
39938387-9a4f-4103-b628-efd77866e8a5	audio	سانکلود	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/Group%2035.png
3cf8b267-a8be-438f-b788-46ec48e6eae3	address	مکان یاب نشان	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/Group%2015.png
41fc4db6-0769-4f22-b0ad-d87e3a690a0c	card	ارز دیجیتال تتر	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/icon_bank_ttr.png
4e218740-6ed8-4bdf-adf5-ebd44598f4b8	address	مکان یاب ویز	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/Group%2011.png
4f55cd7e-1c9a-4ed5-bba6-424fd50a39c7	card	بانک انصار	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/ansar-300-wc.png
53caab4b-a70d-452b-8448-18d570fbdfce	card	بانک مهرایران	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/mehriran-300-wc.png
54168fcd-2927-47a3-8429-4a86fce5cc5c	card	بانک سینا	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/sina-300-wc.png
54a67f84-47dd-4254-8f10-dcc871e817b1	card	بانک خاورمیانه	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/me-300-wc.png
5741f37a-e1b4-4967-b979-0be9a756d4e1	custom	گیت هاب	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/Group%206.png
57a8173c-ffb9-4dfb-ad43-822a1a2bb6bd	messenger	ایتا	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/Group%2049.png
5b204580-074b-4367-93a4-21f4cce90b70	messenger	بله	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/Group%2040.png
5bb356f6-1577-4e44-a252-fe06d0c8112b	custom	وب سایت	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/Group%2069.png
6b41e5d5-7605-4e0c-acba-f74d73c56563	card	بانک سرمایه	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/sarmayeh-300-wc.png
6d6367b4-799f-41f3-b88a-4218dd1d685c	social	لینکدین	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/Group%204.png
72934021-0548-49db-b10d-4450d2310693	card	بانک کشاورزی	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/bki-300-wc.png
776d5cc8-283b-4753-95ca-13d168d23b79	card	بلو بانک	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/blu_bank.jpg
7927def5-1d23-4a2e-9e79-2480a48e2df8	card	موسسه اعتباری ملل	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/melal-300-wc.png
80202fe3-9f67-4cc0-aa82-e857a1c5aec7	social	انیستاگرام	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/Group%205.png
80c85fd3-c66b-4d4e-9979-3870eba4bf48	video	تیک تاک	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/tiktok.png
8b18ca14-2604-45eb-95c5-ab7312117a4a	card	بانک رفاه کارگران	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/rb_300_wc.png
8be44faa-2caa-4f9d-aabd-17ee4f852bdd	card	بانک صادرات	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/bsi-300-wc.png
8cdac4a9-035d-482b-b9f1-e0bbf6aceff6	card	بانک صنعت و معدن	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/bim-300-wc.png
8f25753c-9466-48ff-9674-558887cf4cd3	card	بانک اقتصاد نوین	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/en-300-wc.png
98da57d6-6b5e-427b-bfbf-618309597b8c	messenger	گپ	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/Group%2051.png
a1cce842-fe86-4a4f-bd48-34d04567ffd7	social	پینترست	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/piterest.png
a5b1572c-5de3-4885-9be0-b71a49c334c2	messenger	روبیکا	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/Group%2039.png
ad222f12-ca75-4952-ab6c-78bf028817d0	messenger	تلگرام	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/Group%2038.png
b0519589-b2f0-46b0-9faf-ba1e47dda300	custom	فروشگاه اپلیکیشن مایکت	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/icon_links_myket.png
b32ed86f-3473-44cc-8b8f-e031c5bb33b0	card	بانک تجارت	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/tejarat-300-wc.png
c16f258c-9c48-40d8-be05-002078792c7f	card	بانک پاسارگاد	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/bpi-300-wc.png
c844179b-dacf-42f4-96f1-584df89ce86c	social	تردز	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/Group%209.png
c9efc3d9-95bd-4db0-998d-dd098b57550b	card	بانک گردشگری	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/tourism-300-wc.png
c9f1a6da-03af-4b91-b23a-d60f138db5a3	social	شاد	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/Group%2027.png
d0562f5a-19d2-44b3-a992-3db14dc8ce7c	card	پست بانک ایران	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/post-300-wc.png
d47ce687-f866-4950-88c7-146a0d6045e0	card	بانک ملی	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/bmi-300-wc.png
d71235d5-6c58-4763-8bb7-64cb9ecee3a6	card	بانک حکمت ایرانیان	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/hi-300-wc.png
db014c1d-284b-40b0-924a-fa538373cd86	video	یوتیوب	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/Group%2047.png
ddca1934-d4f2-44ff-ba90-b43a16ae7d5a	social	سوروش	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/Group%2024.png
de373e6b-0964-4b34-821c-fda91f12fd59	card	بانک ملت	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/mellat_300_wc.png
eaa801a4-6fc3-4329-af46-ca8e0ec67b89	card	بانک توسعه تعاون	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/tt_300_wc.png
ec3d61eb-b4b2-4383-bc30-15a7d4592de7	social	دیسکورد	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/Group%2064.png
f0e2fe69-4caf-4d74-bd5f-04dfd26e5a52	social	دریبل	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/drible.png
f3af351e-3f07-483e-8c05-a1294288dff0	card	بانک سامان	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/sb-300-wc.png
f71872ba-d893-4c44-809d-e64d47770e66	card	بانک مشترک ایران و ونزوئلا	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/ivbb-300-wc.png
f78ba921-ccef-4bd8-b84d-190319420fa2	social	اسنپ چت	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/snapchat.png
f898242f-cb47-41e8-93be-2d44f4fe92a1	custom	وب لاگ	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/Group%2044.png
f89b8cc1-08d5-4e0f-a40d-b3c8a8690eb3	card	بانک رفاه	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/rb2-300-wc.png
fb23124b-d704-4265-be6a-8ea93dcc8c48	card	بانک قرض الحسنه رسالت	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/resalat-300-wc.png
fe455c0a-42a8-4553-b20a-473efbeb9977	card	بانک ایران زمین	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/iz-300-wc.png
\.


--
-- Data for Name: profile_categories; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."profile_categories" ("id", "profiles_id", "name_fa", "type", "is_active", "created_at") FROM stdin;
\.


--
-- Data for Name: category_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."category_items" ("id", "profile_categories_id", "title", "description", "image_url", "price", "click_url", "is_active", "created_at") FROM stdin;
\.


--
-- Data for Name: certificates; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."certificates" ("id", "profiles_id", "image_url", "name_fa", "link_url", "is_active", "created_at") FROM stdin;
\.


--
-- Data for Name: profile_links; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."profile_links" ("id", "profiles_id", "icon_url", "name_fa", "link_url", "type", "visit", "created_at") FROM stdin;
74cddfba-84c8-4786-868f-9bac6cbacc1e	9abb01dd-173c-401b-81ea-db90519117c2	https://fuhusqcdnrgjbmoxmrso.supabase.co/storage/v1/object/public/images/facebook.png	فیسبوکم	https://biamusic.ir/album/bahram-heech	social	1	2026-09-15 05:06:24.710213+00
\.


--
-- Data for Name: seo_profiles; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."seo_profiles" ("id", "profiles_id", "displayname", "brandname", "jobtitle", "description", "location", "profileurl", "seotitle", "seodescription", "canonicalurl", "alternatenames", "searchterms", "knowsabout", "launchericon", "splashlogolight", "splashlogodark", "pwaenabled", "google_verification_url", "robots_url", "sitemap_url", "created_at") FROM stdin;
\.


--
-- Data for Name: tickets; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."tickets" ("id", "profiles_id", "fullname", "phone", "path_url", "requested_type", "status", "message", "created_at") FROM stdin;
\.


--
-- Data for Name: working_hours; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."working_hours" ("id", "profiles_id", "day_of_week", "start_time", "end_time", "is_active", "lunch_break", "break_duration", "slot_duration", "slot_gap", "break_after_slots", "created_at") FROM stdin;
\.


--
-- Data for Name: buckets; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY "storage"."buckets" ("id", "name", "owner", "created_at", "updated_at", "public", "avif_autodetection", "file_size_limit", "allowed_mime_types", "owner_id", "type", "versioning_status") FROM stdin;
images	images	\N	2026-09-15 04:36:19.79069+00	2026-09-15 04:36:19.79069+00	t	f	52428800	{image/png,image/jpeg,image/svg+xml,image/webp,image/heic,image/heif}	\N	STANDARD	DISABLED
\.


--
-- Data for Name: buckets_analytics; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY "storage"."buckets_analytics" ("name", "type", "format", "created_at", "updated_at", "id", "deleted_at") FROM stdin;
\.


--
-- Data for Name: buckets_vectors; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY "storage"."buckets_vectors" ("id", "type", "created_at", "updated_at") FROM stdin;
\.


--
-- Data for Name: objects; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY "storage"."objects" ("id", "bucket_id", "name", "owner", "created_at", "updated_at", "last_accessed_at", "metadata", "version", "owner_id", "user_metadata", "archived_at", "is_delete_marker", "is_versioned") FROM stdin;
35d73f26-97a5-41ee-8b6d-5491c6d3ecc6	images	Group 11.png	\N	2026-09-15 04:36:33.888771+00	2026-09-15 04:36:33.888771+00	2026-09-15 04:36:33.888771+00	{"eTag": "\\"b48d57a733376f57f73c5a8cf96408f9\\"", "size": 83108, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:36:34.000Z", "contentLength": 83108, "httpStatusCode": 200}	52c31ace-393b-47fc-8e2d-307798b5c69e	\N	{}	\N	f	f
1403f39b-49f2-4e18-9d6e-fabffe880ba9	images	Group 15.png	\N	2026-09-15 04:36:35.208489+00	2026-09-15 04:36:35.208489+00	2026-09-15 04:36:35.208489+00	{"eTag": "\\"1d99b2d66c71470383a7bde41417d7c2\\"", "size": 136545, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:36:36.000Z", "contentLength": 136545, "httpStatusCode": 200}	7b69fc86-d96c-4a94-9436-a38894c47b29	\N	{}	\N	f	f
ee323378-806d-4ddb-a9a3-a9620175b0ae	images	Group 24.png	\N	2026-09-15 04:36:36.076898+00	2026-09-15 04:36:36.076898+00	2026-09-15 04:36:36.076898+00	{"eTag": "\\"729ce203a1ace6c8c3035cc6f3db3c85\\"", "size": 159488, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:36:37.000Z", "contentLength": 159488, "httpStatusCode": 200}	3bf91792-2937-4366-bb75-8b135d33f88e	\N	{}	\N	f	f
16cca6b4-6174-4b68-8368-204b7ff90c39	images	Group 25.png	\N	2026-09-15 04:36:37.466463+00	2026-09-15 04:36:37.466463+00	2026-09-15 04:36:37.466463+00	{"eTag": "\\"93b4f5c4b4028e8670f0869f6255c500\\"", "size": 216341, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:36:38.000Z", "contentLength": 216341, "httpStatusCode": 200}	1eed8e86-de19-472f-84d3-6dec0e16c236	\N	{}	\N	f	f
6b984c85-9515-4a00-8184-e910a2e3fab7	images	Group 27.png	\N	2026-09-15 04:36:38.980433+00	2026-09-15 04:36:38.980433+00	2026-09-15 04:36:38.980433+00	{"eTag": "\\"3e1de044aa0560408ae707469eb26ac1\\"", "size": 340181, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:36:39.000Z", "contentLength": 340181, "httpStatusCode": 200}	3e969086-b2ab-4cf0-ae3a-e26309c5bb44	\N	{}	\N	f	f
dd8d26f1-8447-467e-b707-af587eb61e83	images	Group 35.png	\N	2026-09-15 04:36:39.865644+00	2026-09-15 04:36:39.865644+00	2026-09-15 04:36:39.865644+00	{"eTag": "\\"ec784d1b10a9653be57eeb2a27200eb1\\"", "size": 90920, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:36:40.000Z", "contentLength": 90920, "httpStatusCode": 200}	21aaf6a6-fe0c-449c-bcc9-901cff5c2b1e	\N	{}	\N	f	f
4a3ec51a-aab8-4bac-8625-9a5c1125163e	images	Group 37.png	\N	2026-09-15 04:36:40.736062+00	2026-09-15 04:36:40.736062+00	2026-09-15 04:36:40.736062+00	{"eTag": "\\"48439d30999ce7fe1bb521dd20ee1daf\\"", "size": 169326, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:36:41.000Z", "contentLength": 169326, "httpStatusCode": 200}	c03e96b6-295d-46fb-9d2b-625049495200	\N	{}	\N	f	f
1adb0a69-4ee8-4d88-bbcb-ad75ba071332	images	Group 38.png	\N	2026-09-15 04:36:41.993365+00	2026-09-15 04:36:41.993365+00	2026-09-15 04:36:41.993365+00	{"eTag": "\\"7d22c3285954471b98174264f217f749\\"", "size": 50897, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:36:42.000Z", "contentLength": 50897, "httpStatusCode": 200}	08c584fd-31d9-4614-aa52-cdf7f533b7b6	\N	{}	\N	f	f
9026667b-2f7b-49ff-be41-098a60cf23c3	images	Group 39.png	\N	2026-09-15 04:36:43.298975+00	2026-09-15 04:36:43.298975+00	2026-09-15 04:36:43.298975+00	{"eTag": "\\"6c29f4dcc5647fca93ed98978af6db40\\"", "size": 176852, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:36:44.000Z", "contentLength": 176852, "httpStatusCode": 200}	7a3720d6-bcb7-4371-ab8c-d18afb80cd83	\N	{}	\N	f	f
ba5bdefa-480a-484e-b869-459c50f51091	images	Group 4.png	\N	2026-09-15 04:36:43.967878+00	2026-09-15 04:36:43.967878+00	2026-09-15 04:36:43.967878+00	{"eTag": "\\"3e71abe1dd27e6920f28016a795870cf\\"", "size": 17677, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:36:44.000Z", "contentLength": 17677, "httpStatusCode": 200}	93ab8ebe-e60e-45e8-b421-5484eca8b006	\N	{}	\N	f	f
af6b9cea-6d5c-4737-a256-b77c8b676b78	images	Group 40.png	\N	2026-09-15 04:36:45.149041+00	2026-09-15 04:36:45.149041+00	2026-09-15 04:36:45.149041+00	{"eTag": "\\"36f1dcc8253fd8107e994d945b1fe799\\"", "size": 112042, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:36:46.000Z", "contentLength": 112042, "httpStatusCode": 200}	7e1a1473-3edc-4e07-a1cc-afe689d43b6b	\N	{}	\N	f	f
fb08ce89-e66d-4910-8214-90f352336876	images	Group 41.png	\N	2026-09-15 04:36:45.9914+00	2026-09-15 04:36:45.9914+00	2026-09-15 04:36:45.9914+00	{"eTag": "\\"b4e2c55d68598f93504128e90c902a90\\"", "size": 77165, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:36:46.000Z", "contentLength": 77165, "httpStatusCode": 200}	fa2c9556-708c-48b6-bf1a-41471ea58f03	\N	{}	\N	f	f
ec4325fb-225d-482e-8511-044010f71591	images	Group 43.png	\N	2026-09-15 04:36:46.636478+00	2026-09-15 04:36:46.636478+00	2026-09-15 04:36:46.636478+00	{"eTag": "\\"5b4f234c5f6491491c5357b825161a3c\\"", "size": 24123, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:36:47.000Z", "contentLength": 24123, "httpStatusCode": 200}	b80d14be-289a-4d36-a747-34df587d1157	\N	{}	\N	f	f
05ef005c-f9d7-46f6-b42c-93c0100a6faa	images	Group 44.png	\N	2026-09-15 04:36:47.277247+00	2026-09-15 04:36:47.277247+00	2026-09-15 04:36:47.277247+00	{"eTag": "\\"432d4fad5fb62ba22a51f280f7c22efa\\"", "size": 22669, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:36:48.000Z", "contentLength": 22669, "httpStatusCode": 200}	2eb2e3be-cb66-4da3-8cb2-3c730672fb88	\N	{}	\N	f	f
4c299e55-a06c-4330-ad01-253be79b244e	images	Group 47.png	\N	2026-09-15 04:36:47.974929+00	2026-09-15 04:36:47.974929+00	2026-09-15 04:36:47.974929+00	{"eTag": "\\"05e0589068c2e17bae556854b7ed15d4\\"", "size": 17172, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:36:48.000Z", "contentLength": 17172, "httpStatusCode": 200}	8e6f3c83-e221-466f-a50d-8c4ae72d0c41	\N	{}	\N	f	f
85ab9a72-8fd0-4a07-b748-63ef76a149d0	images	Group 49.png	\N	2026-09-15 04:36:48.904731+00	2026-09-15 04:36:48.904731+00	2026-09-15 04:36:48.904731+00	{"eTag": "\\"157824020c4426cc1c868c9a6c9cc013\\"", "size": 174780, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:36:49.000Z", "contentLength": 174780, "httpStatusCode": 200}	ef684d64-07ff-49fb-aeb0-7542bfcd9d2e	\N	{}	\N	f	f
c3c34de5-9f54-485f-9d66-69e8b09beedc	images	Group 5.png	\N	2026-09-15 04:36:49.898011+00	2026-09-15 04:36:49.898011+00	2026-09-15 04:36:49.898011+00	{"eTag": "\\"d3602bc772fb4474c3e57e099d620b3f\\"", "size": 213098, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:36:50.000Z", "contentLength": 213098, "httpStatusCode": 200}	27fb503d-09e0-4d6b-a36c-effa8ab7c192	\N	{}	\N	f	f
75ab4d39-c933-47c0-bca3-be11838c25bf	images	Group 51.png	\N	2026-09-15 04:36:50.791265+00	2026-09-15 04:36:50.791265+00	2026-09-15 04:36:50.791265+00	{"eTag": "\\"2fffe4933bf392091232f3df1ddd0bb1\\"", "size": 177633, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:36:51.000Z", "contentLength": 177633, "httpStatusCode": 200}	63523a06-0929-4a6e-b8e8-0cd40579530b	\N	{}	\N	f	f
a4e31727-3305-4f5d-a9c2-23e3437874b9	images	Group 6.png	\N	2026-09-15 04:36:51.442317+00	2026-09-15 04:36:51.442317+00	2026-09-15 04:36:51.442317+00	{"eTag": "\\"b721c67466c24e978442ccd897de97e1\\"", "size": 29721, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:36:52.000Z", "contentLength": 29721, "httpStatusCode": 200}	82ec205a-9600-4c91-9d47-03bc997d71b8	\N	{}	\N	f	f
2c7b6803-ff8b-41d1-a83a-4e41cefe4b7b	images	Group 64.png	\N	2026-09-15 04:36:52.076839+00	2026-09-15 04:36:52.076839+00	2026-09-15 04:36:52.076839+00	{"eTag": "\\"d4236dec7a75f6391e42a9cef2b8ed2e\\"", "size": 26140, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:36:53.000Z", "contentLength": 26140, "httpStatusCode": 200}	f99d8179-8094-474a-8761-31a3ca0587a7	\N	{}	\N	f	f
f173fd21-6c03-452c-bec0-0c31089ebf82	images	Group 69.png	\N	2026-09-15 04:36:53.363757+00	2026-09-15 04:36:53.363757+00	2026-09-15 04:36:53.363757+00	{"eTag": "\\"cb67d67607f148802d8c2f0581dc8bfa\\"", "size": 122866, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:36:54.000Z", "contentLength": 122866, "httpStatusCode": 200}	1c7d66f1-7b53-4026-8041-b28cb2f1c3dd	\N	{}	\N	f	f
2b873f17-62fd-4dc4-aea1-5997bac1f995	images	Group 9.png	\N	2026-09-15 04:36:53.989227+00	2026-09-15 04:36:53.989227+00	2026-09-15 04:36:53.989227+00	{"eTag": "\\"f585b80c98820175abb6663b0c631a16\\"", "size": 27841, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:36:54.000Z", "contentLength": 27841, "httpStatusCode": 200}	572f06ae-f604-4028-81b0-a1d99b0101ed	\N	{}	\N	f	f
5bb648ad-979f-4477-9d88-b41664471468	images	ansar-300-wc.png	\N	2026-09-15 04:36:54.62981+00	2026-09-15 04:36:54.62981+00	2026-09-15 04:36:54.62981+00	{"eTag": "\\"e8fd1970940916f0073b56802a48974d\\"", "size": 10441, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:36:55.000Z", "contentLength": 10441, "httpStatusCode": 200}	2187d447-704b-43aa-b4a8-f0df1910fe27	\N	{}	\N	f	f
1d38e1ef-bf0e-431b-aac0-d4f6ee665f15	images	ba-300-wc.png	\N	2026-09-15 04:36:55.290285+00	2026-09-15 04:36:55.290285+00	2026-09-15 04:36:55.290285+00	{"eTag": "\\"1ea3282e6530f786e3be4feaea6affc1\\"", "size": 13478, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:36:56.000Z", "contentLength": 13478, "httpStatusCode": 200}	c1f2f0f0-268e-4352-a683-4c72b03051aa	\N	{}	\N	f	f
79f044f8-1f46-4875-87c0-dd66fafcc213	images	bim-300-wc.png	\N	2026-09-15 04:36:55.965011+00	2026-09-15 04:36:55.965011+00	2026-09-15 04:36:55.965011+00	{"eTag": "\\"956f81520f6a640dd96ada1ad62d2b18\\"", "size": 17606, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:36:56.000Z", "contentLength": 17606, "httpStatusCode": 200}	6fa21bb4-7505-4edb-a49f-951b661ced79	\N	{}	\N	f	f
8c981f89-555d-48d1-8c59-ad687fb1654c	images	bki-300-wc.png	\N	2026-09-15 04:36:57.003138+00	2026-09-15 04:36:57.003138+00	2026-09-15 04:36:57.003138+00	{"eTag": "\\"0e161814bdcf52dd2065a463d6c9cccb\\"", "size": 10770, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:36:57.000Z", "contentLength": 10770, "httpStatusCode": 200}	8793d139-6c1e-4350-ae4a-900d513153c7	\N	{}	\N	f	f
db822a80-f5af-49d4-9ef4-c50e608305a8	images	blu_bank.jpg	\N	2026-09-15 04:36:57.678336+00	2026-09-15 04:36:57.678336+00	2026-09-15 04:36:57.678336+00	{"eTag": "\\"588791fa20ce136e72e997b967f2ea28\\"", "size": 46592, "mimetype": "image/jpeg", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:36:58.000Z", "contentLength": 46592, "httpStatusCode": 200}	5b22708e-ae2d-4dfe-83a3-ebfb5cf41e33	\N	{}	\N	f	f
2ca65e24-6f38-4354-bff1-31176dbd55ad	images	bmi-300-wc.png	\N	2026-09-15 04:36:58.429708+00	2026-09-15 04:36:58.429708+00	2026-09-15 04:36:58.429708+00	{"eTag": "\\"210c9bce3ca2deb4d2e1bce9b91d38f5\\"", "size": 43908, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:36:59.000Z", "contentLength": 43908, "httpStatusCode": 200}	c42c3dc2-73a3-4270-b2e5-805e8c0c85dd	\N	{}	\N	f	f
b02b4a00-9f66-4609-b5ad-9d0699635b13	images	bpi-300-wc.png	\N	2026-09-15 04:36:59.093445+00	2026-09-15 04:36:59.093445+00	2026-09-15 04:36:59.093445+00	{"eTag": "\\"abb77459d1545433870a654bf8e2c7c6\\"", "size": 21714, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:37:00.000Z", "contentLength": 21714, "httpStatusCode": 200}	20cbc773-29d3-4a78-ac9e-e2b54976a52d	\N	{}	\N	f	f
c782dfec-87b9-4371-a1a8-16bf858738fe	images	bsi-300-wc.png	\N	2026-09-15 04:36:59.706039+00	2026-09-15 04:36:59.706039+00	2026-09-15 04:36:59.706039+00	{"eTag": "\\"91871a11d5e87d5c31830d561ffde7bb\\"", "size": 7687, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:37:00.000Z", "contentLength": 7687, "httpStatusCode": 200}	c709cb50-1dd8-436c-9777-f8978594401f	\N	{}	\N	f	f
b8a362ee-bee1-4623-aa96-4e79ccfd4e10	images	day-300-wc.png	\N	2026-09-15 04:37:00.743838+00	2026-09-15 04:37:00.743838+00	2026-09-15 04:37:00.743838+00	{"eTag": "\\"a8b28191b6d6c3d553ea5585e1af4eea\\"", "size": 11987, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:37:01.000Z", "contentLength": 11987, "httpStatusCode": 200}	3f24626b-72fb-4dee-a9bd-0d83dc39a83e	\N	{}	\N	f	f
d7a6c47d-9604-4eda-9013-b51d5f6e4dbe	images	drible.png	\N	2026-09-15 04:37:01.827079+00	2026-09-15 04:37:01.827079+00	2026-09-15 04:37:01.827079+00	{"eTag": "\\"129cc1765dcbb739c43c455c55469243\\"", "size": 41827, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:37:02.000Z", "contentLength": 41827, "httpStatusCode": 200}	c5810aed-6c1d-4c1c-b790-b4c07a729032	\N	{}	\N	f	f
86ab398b-6cbd-4e13-92ab-b7c91adc539b	images	edbi-300-wc.png	\N	2026-09-15 04:37:02.493279+00	2026-09-15 04:37:02.493279+00	2026-09-15 04:37:02.493279+00	{"eTag": "\\"713190f1dad555f160546f5290a288cf\\"", "size": 20005, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:37:03.000Z", "contentLength": 20005, "httpStatusCode": 200}	317f890c-9aa0-4b42-81da-67b6d4bed20a	\N	{}	\N	f	f
0acc7fc7-0983-4e21-9450-61793f584fdf	images	en-300-wc.png	\N	2026-09-15 04:37:03.435319+00	2026-09-15 04:37:03.435319+00	2026-09-15 04:37:03.435319+00	{"eTag": "\\"c24966415e278f928c9732fa966f97d7\\"", "size": 14124, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:37:04.000Z", "contentLength": 14124, "httpStatusCode": 200}	377d3a8f-0192-4744-97c9-7a0ad12f2d13	\N	{}	\N	f	f
f254242f-8648-4bcd-bb9c-ec80c883fc58	images	facebook.png	\N	2026-09-15 04:37:04.057755+00	2026-09-15 04:37:04.057755+00	2026-09-15 04:37:04.057755+00	{"eTag": "\\"4290ffe732d013d859aa123e33355423\\"", "size": 23092, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:37:05.000Z", "contentLength": 23092, "httpStatusCode": 200}	41e287be-6994-4ca3-a372-42057bbc5693	\N	{}	\N	f	f
d000a8ad-b171-4901-90d2-1921bf29fbd2	images	ghbi-300-wc.png	\N	2026-09-15 04:37:04.709377+00	2026-09-15 04:37:04.709377+00	2026-09-15 04:37:04.709377+00	{"eTag": "\\"69a47a3d68a5bd9f11b4225fd7cbfbaa\\"", "size": 12222, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:37:05.000Z", "contentLength": 12222, "httpStatusCode": 200}	1ad1b403-bc5d-4e0f-8ad0-aa406491e794	\N	{}	\N	f	f
37ab3c39-cc38-441a-ac22-6b3a797528ae	images	hi-300-wc.png	\N	2026-09-15 04:37:05.352664+00	2026-09-15 04:37:05.352664+00	2026-09-15 04:37:05.352664+00	{"eTag": "\\"3248ea2ed94911855dabf8ae665085fa\\"", "size": 14126, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:37:06.000Z", "contentLength": 14126, "httpStatusCode": 200}	0d664001-df72-4dd7-9dce-a179bd74ece2	\N	{}	\N	f	f
90fd45f3-fe3f-4683-9339-54b8f26295b2	images	icon_bank_ttr.png	\N	2026-09-15 04:37:06.013829+00	2026-09-15 04:37:06.013829+00	2026-09-15 04:37:06.013829+00	{"eTag": "\\"0c9f45e5011ba65f4a19ac7702365ec6\\"", "size": 24253, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:37:06.000Z", "contentLength": 24253, "httpStatusCode": 200}	9703b3c1-f43b-4c64-a6f6-6d612883c1e9	\N	{}	\N	f	f
3728a489-9f1f-47b4-9a41-eaefe2fa003b	images	icon_links_gmail.png	\N	2026-09-15 04:37:06.700097+00	2026-09-15 04:37:06.700097+00	2026-09-15 04:37:06.700097+00	{"eTag": "\\"1ce4fff165828d84d897fbd7cb3c5418\\"", "size": 40406, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:37:07.000Z", "contentLength": 40406, "httpStatusCode": 200}	b25c4cba-9347-4cff-9d16-3701caeb712f	\N	{}	\N	f	f
a74ea2da-e884-4246-b9e4-3e3d0dbda121	images	icon_links_myket.png	\N	2026-09-15 04:37:07.381819+00	2026-09-15 04:37:07.381819+00	2026-09-15 04:37:07.381819+00	{"eTag": "\\"5fe4246dea4cdd1db306c77e272b4d8f\\"", "size": 63890, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:37:08.000Z", "contentLength": 63890, "httpStatusCode": 200}	79a55e86-3e0c-44cd-8721-979f92d0c8a0	\N	{}	\N	f	f
e676bc47-c8d8-43ad-9b4e-27437dc2c192	images	ivbb-300-wc.png	\N	2026-09-15 04:37:08.028945+00	2026-09-15 04:37:08.028945+00	2026-09-15 04:37:08.028945+00	{"eTag": "\\"8dd2fe177cbe84f31460070104518bf5\\"", "size": 13205, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:37:08.000Z", "contentLength": 13205, "httpStatusCode": 200}	057c542f-0c01-4cbd-9f53-7d30401fefac	\N	{}	\N	f	f
59d3c552-f9c1-48ed-9654-46e3f3042acd	images	iz-300-wc.png	\N	2026-09-15 04:37:08.72037+00	2026-09-15 04:37:08.72037+00	2026-09-15 04:37:08.72037+00	{"eTag": "\\"30209badab033248cdb975cd6f56c6e6\\"", "size": 18779, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:37:09.000Z", "contentLength": 18779, "httpStatusCode": 200}	fd9eaf02-8f01-42a2-8f82-e9509d4e9447	\N	{}	\N	f	f
179c34fa-f08e-4a73-b2f7-8b4c4ffc2502	images	kar-300-wc.png	\N	2026-09-15 04:37:09.379426+00	2026-09-15 04:37:09.379426+00	2026-09-15 04:37:09.379426+00	{"eTag": "\\"4873d19fb19295debedd9ffd8b997fcc\\"", "size": 18765, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:37:10.000Z", "contentLength": 18765, "httpStatusCode": 200}	cc633cf7-d5a6-479c-aa97-720d97c97061	\N	{}	\N	f	f
aec7c41b-c17c-497d-ae0a-123ff8235f58	images	maskan-300-wc.png	\N	2026-09-15 04:37:10.354159+00	2026-09-15 04:37:10.354159+00	2026-09-15 04:37:10.354159+00	{"eTag": "\\"0637a8f5ff18efcca7ea4628e79ffb87\\"", "size": 5073, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:37:11.000Z", "contentLength": 5073, "httpStatusCode": 200}	cfc0820f-55a7-4f10-ac9c-794e8f1aba5d	\N	{}	\N	f	f
bc919a25-b220-45f8-a866-b8f61cb4d45c	images	me-300-wc.png	\N	2026-09-15 04:37:11.088104+00	2026-09-15 04:37:11.088104+00	2026-09-15 04:37:11.088104+00	{"eTag": "\\"c1c41611f57baf1876a72a0d4ebb1132\\"", "size": 22129, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:37:12.000Z", "contentLength": 22129, "httpStatusCode": 200}	fddaf1fb-e653-4225-b0f5-3ec14cb15ea7	\N	{}	\N	f	f
4121e141-3939-441e-aab6-467b82f5260f	images	mehriran-300-wc.png	\N	2026-09-15 04:37:11.771619+00	2026-09-15 04:37:11.771619+00	2026-09-15 04:37:11.771619+00	{"eTag": "\\"e34009c550e79094823d4f9305fd2a2b\\"", "size": 10262, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:37:12.000Z", "contentLength": 10262, "httpStatusCode": 200}	a49d421b-def1-4aae-a153-a96443b20fc9	\N	{}	\N	f	f
7bafbac7-7b6f-4827-96a5-03a4051743ed	images	melal-300-wc.png	\N	2026-09-15 04:37:12.412336+00	2026-09-15 04:37:12.412336+00	2026-09-15 04:37:12.412336+00	{"eTag": "\\"ab6a6639a83883f5d602b77967967439\\"", "size": 18031, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:37:13.000Z", "contentLength": 18031, "httpStatusCode": 200}	38a5e5d7-7919-4a68-836d-5dffeb0417e8	\N	{}	\N	f	f
806485e2-b299-459a-abe8-7db33bbdd950	images	mellat_300_wc.png	\N	2026-09-15 04:37:13.092197+00	2026-09-15 04:37:13.092197+00	2026-09-15 04:37:13.092197+00	{"eTag": "\\"2f1000a9fbe6c7556759f6175d8bc8a1\\"", "size": 31753, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:37:14.000Z", "contentLength": 31753, "httpStatusCode": 200}	c51e80d8-e490-4d50-88f4-a8104907afb9	\N	{}	\N	f	f
ead2aa72-f876-4abf-9931-468e182a5e38	images	parsian-300-wc.png	\N	2026-09-15 04:37:13.766739+00	2026-09-15 04:37:13.766739+00	2026-09-15 04:37:13.766739+00	{"eTag": "\\"d5dd01f30a1c67f4f8ff8508651f3748\\"", "size": 12859, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:37:14.000Z", "contentLength": 12859, "httpStatusCode": 200}	2e8265f0-c4ca-4f83-ae0b-2e7fb30bd76c	\N	{}	\N	f	f
57f2f844-e969-456e-988c-63676be356cc	images	piterest.png	\N	2026-09-15 04:37:14.441857+00	2026-09-15 04:37:14.441857+00	2026-09-15 04:37:14.441857+00	{"eTag": "\\"fe328373019dad027b58bf1948000f99\\"", "size": 35349, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:37:15.000Z", "contentLength": 35349, "httpStatusCode": 200}	33ed9c96-12ed-4913-a1ef-c0841af3a517	\N	{}	\N	f	f
73436e60-29e0-4099-a3f5-4b9945cc91ec	images	post-300-wc.png	\N	2026-09-15 04:37:15.124696+00	2026-09-15 04:37:15.124696+00	2026-09-15 04:37:15.124696+00	{"eTag": "\\"e2c35b9f6bc1693e3aac340b641cd640\\"", "size": 17478, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:37:16.000Z", "contentLength": 17478, "httpStatusCode": 200}	c324801e-0985-4ca1-9d6e-5dc59f9a797c	\N	{}	\N	f	f
f205ed40-7252-45ea-a072-b5702b1d922d	images	rb2-300-wc.png	\N	2026-09-15 04:37:15.818656+00	2026-09-15 04:37:15.818656+00	2026-09-15 04:37:15.818656+00	{"eTag": "\\"92b492bc479747e46118574fe8c48040\\"", "size": 18358, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:37:16.000Z", "contentLength": 18358, "httpStatusCode": 200}	85537fd0-a8b0-40ca-9db3-97d335bd46c8	\N	{}	\N	f	f
e525f0f2-2209-4e76-a949-2d50338e0e31	images	rb_300_wc.png	\N	2026-09-15 04:37:16.456906+00	2026-09-15 04:37:16.456906+00	2026-09-15 04:37:16.456906+00	{"eTag": "\\"a2e293bc30b96bb08e16e0a0069de29c\\"", "size": 21200, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:37:17.000Z", "contentLength": 21200, "httpStatusCode": 200}	28062c81-5703-4732-9de6-2481c60a52a3	\N	{}	\N	f	f
d483094e-365d-487f-a27d-d061dc3c0998	images	resalat-300-wc.png	\N	2026-09-15 04:37:17.092449+00	2026-09-15 04:37:17.092449+00	2026-09-15 04:37:17.092449+00	{"eTag": "\\"ec50d657e4c01172fc602e462d620c70\\"", "size": 7588, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:37:18.000Z", "contentLength": 7588, "httpStatusCode": 200}	99be8e64-0dcf-4a3c-82e6-1f2191d8e14e	\N	{}	\N	f	f
9ab6ec66-232a-4eb9-a8bf-62c0c4fce279	images	sarmayeh-300-wc.png	\N	2026-09-15 04:37:17.757738+00	2026-09-15 04:37:17.757738+00	2026-09-15 04:37:17.757738+00	{"eTag": "\\"861caaca957bb39679f8cd27ded9f2a0\\"", "size": 12214, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:37:18.000Z", "contentLength": 12214, "httpStatusCode": 200}	967ee7a2-28eb-4239-ad21-e932b597f99a	\N	{}	\N	f	f
ff9eeaad-6d12-47f8-88c0-346d3db1b84a	images	sb-300-wc.png	\N	2026-09-15 04:37:18.450774+00	2026-09-15 04:37:18.450774+00	2026-09-15 04:37:18.450774+00	{"eTag": "\\"b990c7dd86b232ec5804e10d7485d356\\"", "size": 34149, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:37:19.000Z", "contentLength": 34149, "httpStatusCode": 200}	1b8db1c9-30b9-4463-ba76-fce33ec3d6b4	\N	{}	\N	f	f
b56dbc4f-4a6c-48fc-a55c-24816fc05d2d	images	sepah-300-wc.png	\N	2026-09-15 04:37:19.142863+00	2026-09-15 04:37:19.142863+00	2026-09-15 04:37:19.142863+00	{"eTag": "\\"8b08c7d87094a4f71dd26d277fb28c8e\\"", "size": 36982, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:37:20.000Z", "contentLength": 36982, "httpStatusCode": 200}	b813e611-f43a-4277-a293-17c054517066	\N	{}	\N	f	f
712a7844-85e8-472f-b239-c04b79071b53	images	shahr-300-wc.png	\N	2026-09-15 04:37:19.769368+00	2026-09-15 04:37:19.769368+00	2026-09-15 04:37:19.769368+00	{"eTag": "\\"4a34affae18247ccd54c77296131c808\\"", "size": 14331, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:37:20.000Z", "contentLength": 14331, "httpStatusCode": 200}	46ce88fa-fdb5-4e08-9a7b-a4689ec3e08d	\N	{}	\N	f	f
8e638cc0-f03b-4eb5-a4b0-095799012ab1	images	sina-300-wc.png	\N	2026-09-15 04:37:20.409491+00	2026-09-15 04:37:20.409491+00	2026-09-15 04:37:20.409491+00	{"eTag": "\\"dcf4bc58d8363ef5f6acf28337d5d1fa\\"", "size": 14509, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:37:21.000Z", "contentLength": 14509, "httpStatusCode": 200}	83636571-364a-478d-8faa-58348d62aeda	\N	{}	\N	f	f
46808c84-5f13-4903-9633-eb6b17f79d2d	images	snapchat.png	\N	2026-09-15 04:37:21.071145+00	2026-09-15 04:37:21.071145+00	2026-09-15 04:37:21.071145+00	{"eTag": "\\"881e997c9194b666166ac9e9042ff45e\\"", "size": 29301, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:37:22.000Z", "contentLength": 29301, "httpStatusCode": 200}	37644ce5-b8b6-4649-a4bc-b33e4d423943	\N	{}	\N	f	f
c0570281-1c5f-478b-8bdc-5f60e7e94561	images	spotyfy.png	\N	2026-09-15 04:37:21.732733+00	2026-09-15 04:37:21.732733+00	2026-09-15 04:37:21.732733+00	{"eTag": "\\"e29fa8536edbd82d517f8ee181f1f3ef\\"", "size": 30124, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:37:22.000Z", "contentLength": 30124, "httpStatusCode": 200}	1e914320-d4f4-4887-871e-6097c11825eb	\N	{}	\N	f	f
3f0d5ec4-0ab3-4404-bc6e-670dc011086b	images	tejarat-300-wc.png	\N	2026-09-15 04:37:22.797143+00	2026-09-15 04:37:22.797143+00	2026-09-15 04:37:22.797143+00	{"eTag": "\\"3cf81bd62d4d44a2743f2612997cfc8a\\"", "size": 37587, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:37:23.000Z", "contentLength": 37587, "httpStatusCode": 200}	1752eb9b-9fa6-44ee-8756-26a334dce4b2	\N	{}	\N	f	f
fadc097d-cb36-4463-ad1b-8e59f8016ef8	images	tiktok.png	\N	2026-09-15 04:37:23.454473+00	2026-09-15 04:37:23.454473+00	2026-09-15 04:37:23.454473+00	{"eTag": "\\"0d149a9483d75f37afa17d45a2874b5f\\"", "size": 28688, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:37:24.000Z", "contentLength": 28688, "httpStatusCode": 200}	f2b532c0-5123-4946-a150-bae61f4ace8c	\N	{}	\N	f	f
b9053df8-1b98-43a1-a90a-9a533c00baff	images	tourism-300-wc.png	\N	2026-09-15 04:37:24.130356+00	2026-09-15 04:37:24.130356+00	2026-09-15 04:37:24.130356+00	{"eTag": "\\"94ca08337c7b791af110f1311365f26d\\"", "size": 26207, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:37:25.000Z", "contentLength": 26207, "httpStatusCode": 200}	5042a093-f44d-4fe7-b9ca-25d2b97b30b0	\N	{}	\N	f	f
f242d9fb-3ecb-4946-8997-e40f16a06e7b	images	tt_300_wc.png	\N	2026-09-15 04:37:24.769489+00	2026-09-15 04:37:24.769489+00	2026-09-15 04:37:24.769489+00	{"eTag": "\\"7b9b8070b92531ec586fff6ef4efaa6b\\"", "size": 15568, "mimetype": "image/png", "cacheControl": "no-cache", "lastModified": "2026-09-15T04:37:25.000Z", "contentLength": 15568, "httpStatusCode": 200}	415e6270-5e59-4cb4-8255-f797fb108dfc	\N	{}	\N	f	f
\.


--
-- Data for Name: s3_multipart_uploads; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY "storage"."s3_multipart_uploads" ("id", "in_progress_size", "upload_signature", "bucket_id", "key", "version", "owner_id", "created_at", "user_metadata", "metadata") FROM stdin;
\.


--
-- Data for Name: s3_multipart_uploads_parts; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY "storage"."s3_multipart_uploads_parts" ("id", "upload_id", "size", "part_number", "bucket_id", "key", "etag", "owner_id", "version", "created_at") FROM stdin;
\.


--
-- Data for Name: vector_indexes; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY "storage"."vector_indexes" ("id", "name", "bucket_id", "data_type", "dimension", "distance_metric", "metadata_configuration", "created_at", "updated_at") FROM stdin;
\.


--
-- Name: refresh_tokens_id_seq; Type: SEQUENCE SET; Schema: auth; Owner: supabase_auth_admin
--

SELECT pg_catalog.setval('"auth"."refresh_tokens_id_seq"', 1, true);


--
-- PostgreSQL database dump complete
--

-- \unrestrict 8S2cBBL5WX58eiK1I0hBakqdkDv5f5LglrcqIgUFrWEBhxdIlSp6FKAunVOHgfG

RESET ALL;
