set schema 'main';

-- MISC
INSERT INTO main.gmaps_location (id, latitude, longitude, place, address, municipality_id) VALUES (1, 1289312371289318.00, 2392203203902390.00, 'Orahovo', 'Brace Rajt 28', 1);
INSERT INTO main.gmaps_location (id, latitude, longitude, place, address, municipality_id) VALUES (2, 1289312371289318.00, 2392203203902390.00, 'Podgorica', 'Spasoja Raspopovica 29', 1);
INSERT INTO main.gmaps_location (id, latitude, longitude, place, address, municipality_id) VALUES (3, 1289312371289318.00, 2392203203902390.00, 'Niksic', 'Mila Djukanovica 98', 3);
INSERT INTO main.gmaps_location (id, latitude, longitude, place, address, municipality_id) VALUES (4, 1289312371289318.00, 2392203203902390.00, 'Bijelo Polje', 'Seada Mahmutovica 7', 7);
select setval('main.gmaps_location_seq', 5);

INSERT INTO main.address (id, created_date, modified_date, address, place_id) VALUES (1, null, null, 'Adresa iz slobodnog polja', 1);
INSERT INTO main.address (id, created_date, modified_date, address, place_id) VALUES (53, null, null, 'Adresa iz slobodnog polja', 2);
INSERT INTO main.address (id, created_date, modified_date, address, place_id) VALUES (3, null, null, 'Adresa iz slobodnog polja', null);
select setval('main.address_seq', 4);

INSERT INTO main.image (id, created_date, modified_date, main, path, thumbnail_path) VALUES (1, '2020-10-24 11:10:46.009000', '2020-10-24 11:10:46.009000', false, '24102020T111045.jpg', '24102020T111045.jpg');
INSERT INTO main.image (id, created_date, modified_date, main, path, thumbnail_path) VALUES (52, '2020-10-24 19:32:29.954000', '2020-10-24 19:32:29.954000', true, '24102020T193229.jpg', '24102020T193229.jpg');
select setval('main.image_seq', 2);

-- PROFILE MOCK
INSERT INTO main.user_setting (id, username, value, setting_code) VALUES (1, 'pavle.milic@synergysuite.com', 'true', 'SEND_NOTIFICATIONS');
INSERT INTO main.user_setting (id, username, value, setting_code) VALUES (52, 'metak@example.com', 'true', 'SEND_NOTIFICATIONS');
INSERT INTO main.user_setting (id, username, value, setting_code) VALUES (53, 'metak@example.com', '500.00', 'NOTIFICATION_RADIUS');
select setval('main.settings_seq', 3);

INSERT INTO main.deliverer_profile (id, created_date, modified_date, email, name, phone_number, rating, review_count, username, jmbg, legal_entity, address_id, photo_id, id_document_photo_id) VALUES (2, '2020-10-24 11:23:31.972000', '2020-10-24 11:23:31.972000', 'metak@example.com', 'Kurirska sluzba Metak', '+38269122032', null, null, 'metak@example.com', '0407996210025', true, 53, null, null);
INSERT INTO main.deliverer_profile (id, created_date, modified_date, email, name, phone_number, rating, review_count, username, jmbg, legal_entity, address_id, photo_id, id_document_photo_id) VALUES (3, '2020-10-24 11:23:31.972000', '2020-10-24 11:23:31.972000', 'pavle.milic@synergysuite.com', '', '+38269999999', null, null, 'pavle.milic@synergysuite.com', '0407996210025', true, 53, null, null);
select setval('main.deliverer_profile_seq', 3);

INSERT INTO main.deliverer_profile_settings (deliverer_profile_id, settings_id) VALUES (2, 52);
INSERT INTO main.deliverer_profile_settings (deliverer_profile_id, settings_id) VALUES (2, 53);

--INSERT INTO main.tariff (id, created_date, modified_date, max_weight, price, transport_type, weight_category, deliverer_id) VALUES (1, null, null, 5, 1.50, 'INTERCITY', 'LIGHT', null);
--select setval('main.tariff_seq', 1);

INSERT INTO main.user_profile (id, created_date, modified_date, email, name, phone_number, rating, review_count, username, last_name, address_id, photo_id) VALUES (1, '2020-10-24 10:48:40.452000', '2020-10-24 10:48:40.452000', 'rusovic@example.com', 'Goran', '+38269122032', null, null, 'rusovic@example.com', 'Rusovic', 1, 1);
INSERT INTO main.user_profile (id, created_date, modified_date, email, name, phone_number, rating, review_count, username, last_name, address_id, photo_id) VALUES (2, '2020-10-24 19:26:15.000000', '2020-10-24 19:26:17.000000', 'pavle.milic@synergysuite.com', 'Pavle', '+38267661215', null, null, 'pavle.milic@synergysuite.com', 'Milic', 1, null);
--  INSERT INTO main.user_profile (id, created_date, modified_date, email, last_name, name, phone_number, rating, review_count, username, address_id, photo_id) VALUES (3, '2021-06-27 10:44:08.196000', '2021-06-27 10:44:08.196000', 'pavlee43@gmail.com', 'Milić', 'Pavle', '+38269122032', null, null, 'pavlee43@gmail.com', 3, null);
select setval('main.user_profile_seq', 2);

INSERT INTO main.user_profile_settings (user_profile_id, settings_id) VALUES (1, 1);

-- DELIVERY MOCK
INSERT INTO main.delivery (id, created_date, modified_date, deleted, description, price, time_started, time_confirmed, title, views, visible, weight_category, weight, deliverer_id, location_id, target_location_id, user_id, status) VALUES (1, '2020-10-24 19:28:39.459000', null, false, 'Treba mi neko da mi ponese ova 2 dzaka krtole dolje u Podgoricu', 3.00, '2020-10-24 10:00:00.459000', '2020-10-24 15:00:00.459000', '2 dzaka krompira', 0, false, 'MEDIUM', 20.00, 2, 1, 2, 2, 'SUCCESSFUL');
INSERT INTO main.delivery (id, created_date, modified_date, deleted, description, price, time_started, time_confirmed, title, views, visible, weight_category, weight, deliverer_id, location_id, target_location_id, user_id, status) VALUES (2, '2020-10-23 19:28:39.459000', null, false, 'Ves masina da se ponese do Pljevalja', 10.00, null, null, 'Ves masina', 0, false, 'MEDIUM', 90.00, 2, 3, 4, 2, 'SUCCESSFUL');
select setval('main.delivery_seq', 3);

INSERT INTO main.delivery_photo (delivery_id, photo_id) VALUES (1, 52);

-- REVIEW MOCK
INSERT INTO main.review (id, created_date, modified_date, posted_by, review, stars, user_id, review_type) VALUES (1, '2020-10-24 17:42:58.116000', '2020-10-24 17:42:58.116000', 'pavle.milic@synergysuite.com', 'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.', 5, 2, 'DELIVERER');
INSERT INTO main.review (id, created_date, modified_date, posted_by, review, stars, user_id, review_type) VALUES (52, '2020-10-24 17:50:10.437000', '2020-10-24 17:50:10.437000', 'pavle.milic@synergysuite.com', 'Niste toliko brzi kao sto pricate. Prije bih pjeske dosa.', 1, 2, 'USER');
select setval('main.review_seq', 2);